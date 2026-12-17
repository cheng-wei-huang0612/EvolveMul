"""Parse, reorder and verify straight-line symbolic assembly regions."""

from dataclasses import dataclass, replace
from hashlib import sha256
import re

from .aarch64 import REG, audit, decode, dependencies, versioned
from .order import Options, schedule


LABEL = re.compile(r"^[ \t]*slothy_zone(\d+)_(begin|end):[ \t]*(?://[^\n]*)?$", re.M)
MACRO = re.compile(
    r"^[ \t]*\.macro[ \t]+(\w+)[ \t]+([^\n]+)\n(.*?)^[ \t]*\.endm[ \t]*(?://[^\n]*)?$", re.S | re.M
)


def regions(text):
    """Names need not start at zero, and lexical order determines execution layout."""
    seen = set()
    markers = list(LABEL.finditer(text))
    possible = re.findall(r"^[ \t]*slothy_zone\w*:", text, re.M)
    if not markers or len(markers) % 2 or len(markers) != len(possible):
        raise ValueError("Expected explicit, paired slothy_zone labels")
    for start, end in zip(markers[::2], markers[1::2]):
        number = int(start[1])
        if (start[2], end[2]) != ("begin", "end") or start[1] != end[1] or number in seen:
            raise ValueError(f"Duplicate, nested or mismatched region {start[0]}")
        seen.add(number)
        yield number, start.end() + 1, end.start()


def definitions(text):
    """Only positional, non-nested, straight-line allocation macros are supported."""
    macros = {}
    for m in MACRO.finditer(text):
        name, signature, body = m.groups()
        params = [v.strip() for v in signature.split("//")[0].split(",")]
        if (
            name in macros
            or not all(re.fullmatch(r"\w+", v) for v in params)
            or len(set(params)) != len(params)
            or ".macro" in body
        ):
            raise ValueError(f"Invalid or unsupported macro {name}")
        macros[name] = (params, body)
    if len(macros) != len(re.findall(r"^[ \t]*\.(?:macro)\b", text, re.M)):
        raise ValueError("Malformed macro definitions")
    return macros


def expand(line, macros):
    raw, _, comment = line.partition("//")
    parts = raw.split(None, 1)
    if not parts or parts[0] not in macros:
        yield line
        return
    name = parts[0]
    params, body = macros[name]
    if len(parts) != 2 or "@" in comment:
        raise ValueError(f"Unsupported macro invocation: {line}")
    values = [v.strip() for v in parts[1].split(",")]
    if len(params) != len(values) or not all(re.fullmatch(r"[\w<>#-]+", v) for v in values):
        raise ValueError(f"Invalid arguments to {name}")
    args = dict(zip(params, values))
    if comment:
        yield "    //" + comment

    def replace(m):
        if m[1] not in args:
            raise ValueError(f"Unbound parameter {m[1]} in {name}")
        return args[m[1]]

    yield from re.sub(r"\\(\w+)", replace, body).splitlines()


def scatter_access(ins):
    """Carry output word dependencies through allocation and every WHOPT window."""
    if not ins.width or ins.regs[-1] != "x0":
        return ins
    if ins.offset < 0 or ins.offset % 8 or ins.width % 8:
        raise ValueError(f"Expected whole output words in a scatter: {ins.line}")
    names = tuple(f"out_word_{i // 8}" for i in range(ins.offset, ins.offset + ins.width, 8))
    kind = "writes" if ins.store else "reads"
    if ins.tags_in or ins.tags_out:
        expected = ((), names) if ins.store else (names, ())
        if (ins.tags_in, ins.tags_out) != expected or f"@slothy:{kind}=" not in ins.line:
            raise ValueError(f"Conflicting output dependency tags: {ins.line}")
        return ins
    separator = " " if "//" in ins.line else " // "
    return decode(f"{ins.line}{separator}@slothy:{kind}=[{','.join(names)}]")


@dataclass(frozen=True)
class Zone:
    number: int
    order: tuple[int, ...]
    guarded: bool
    original_peak: dict[str, int]
    scheduled_peak: dict[str, int]
    iterations: int

    @property
    def moved(self):
        return sum(i != node for i, node in enumerate(self.order))


def _parse(body, macros, scatter, literals):
    instructions, prefixes, comments = [], [], []
    for raw in body.splitlines():
        for line in expand(raw, macros):
            if not line.partition("//")[0].strip():
                if any(tag in line for tag in ("@slothy:", "@reads=", "@writes=")):
                    raise ValueError("Scheduling annotations must be on the instruction")
                comments.append(line)
                continue
            prefixes.append(comments)
            comments = []
            ins = decode(line)
            if ins.op == "ldr" and not ins.width:
                label = line.partition("//")[0].split(",")[-1].strip()
                if label not in literals:
                    raise ValueError(f"Expected an immutable four-word literal at {label}")
            instructions.append(scatter_access(ins) if scatter else ins)
    if not instructions:
        raise ValueError("Empty scheduling region")

    return instructions, prefixes, comments


def _order(parsed, options, number, reserved):
    instructions, prefixes, comments = parsed
    renamed = versioned(instructions, reserved)
    parents, reads, defs, banks, data = dependencies(renamed)
    extra = None
    if options.modeled and options.iterations:
        from .model import IssueModel

        extra = IssueModel(renamed, data, options)
    order, guarded, peak, now = schedule(parents, reads, defs, banks, data, options, extra)
    output = []
    for i in order:
        output.extend(prefixes[i])
        output.append(renamed[i].line)
    output.extend(comments)
    emitted = [decode(line) for line in output if line.partition("//")[0].strip()]
    audit(instructions, emitted, order)
    report = Zone(number, tuple(order), guarded, peak, now, options.iterations)
    return "\n".join(output), report


def _check_input(text, options):
    if "\r" in text:
        raise ValueError("Use LF line endings")
    if "// CFGpreprocessor " in text or "// DAG preorder " in text:
        raise ValueError("Use the original input for each trial")
    if options.modeled and not options.iterations:
        raise ValueError("Model options require a nonzero annealing budget")


def reorder_block(body: str, options: Options = Options()) -> tuple[str, Zone]:
    """Reorder a single straight-line body without labels or control flow."""
    _check_input(body, options)
    ordered, zone = _order(_parse(body, {}, False, set()), options, 0, set())
    return ordered + ("\n" if body.endswith("\n") else ""), zone


def _literals(text):
    """Recognize local, immutable Q-register constants in the input file."""
    labels = set()
    rodata = False
    pending = None
    for line in text.splitlines():
        code = line.partition("//")[0].strip()
        if not code:
            continue
        if code.startswith((".section", ".text", ".data", ".rodata")):
            rodata = bool(re.fullmatch(r"(?:\.section\s+)?\.rodata(?:,.*)?", code))
        if rodata and pending and code.startswith(".word "):
            values = code[6:].split(",")
            if len(values) == 4 and all(
                re.fullmatch(r"\s*-?(?:0x[\da-fA-F]+|\d+)\s*", v) for v in values
            ):
                labels.add(pending)
        pending = code[:-1] if re.fullmatch(r"\.L\w+:", code) else None
    return labels


def preprocess(text: str, options: Options = Options()) -> tuple[str, list[Zone]]:
    """Reorder each marked body independently, preserving all wrappers."""
    _check_input(text, options)
    macros = definitions(text)
    literals = _literals(text)
    scatter = bool(re.search(r"^// @tags: .*\bscatter-output\b", text, re.M))
    # Do not invent an intermediate name that is live across this block.
    reserved = {reg[2:-1] for reg in REG.findall(text) if "<" in reg}
    zones = []
    for number, start, end in regions(text):
        try:
            block = _parse(text[start:end], macros, scatter, literals)
        except ValueError as exc:
            raise ValueError(f"slothy_zone{number}: {exc}") from exc
        zones.append((number, start, end, block))
    result, reports = [], []
    pos = seen = used = 0
    total = sum(len(block[0]) for _, _, _, block in zones)
    for number, start, end, block in zones:
        # Divide the proposal budget by instruction count after expansion.
        seen += len(block[0])
        share = seen * options.iterations // total
        try:
            body, report = _order(
                block, replace(options, iterations=share - used), number, reserved
            )
        except ValueError as exc:
            raise ValueError(f"slothy_zone{number}: {exc}") from exc
        used = share
        result.append(text[pos:start])
        if not reports:
            digest = sha256(text.encode()).hexdigest()
            result.append(
                f"// CFGpreprocessor v1 input={digest} preset={options.preset} "
                f"seed={options.seed} iterations={options.iterations} "
                f"latency={int(options.latency)} contention={int(options.contention)} "
                f"ooo={int(options.ooo)} rob={options.rob or 'off'}\n"
            )
        result.append(body + "\n")
        reports.append(report)
        pos = end
    result.append(text[pos:])
    return "".join(result), reports
