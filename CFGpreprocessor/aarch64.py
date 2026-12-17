"""SLOTHY-independent dependency analysis for straight-line AArch64 regions.

Only ordinary integer, NEON and fixed-offset memory operations are accepted.
All physical registers and flags are observable at exit. The final value of
each symbolic name retains its spelling. Input pointers may alias.
"""

from collections import defaultdict
from dataclasses import dataclass
import re


# The first operand is a full definition unless the opcode says otherwise.
FULL = set(
    """
adc adcs add adds addp and ands asr cmeq cneg csel cset csetm dup eon eor ext extr
fmov lsl lsr madd mneg mov movi movn movz msub mul neg orr sbc sbcs shl shsub
smaddl smsubl smulh smull smull2 sqdmulh sqrdmulh srshr sshr sub subs trn1 trn2 ubfx
umov umulh umull umull2 ushl ushr uxtl uzp1 uzp2 zip1 zip2
cmhi mvni rev64 sbfiz sbfx shadd smov sshl ssubl ssubl2 tbl uaddlp ubfiz
umaddl umsubl urshl urshr
""".split()
)
TIED = set(
    """bfi bfxil bit bsl ins mla mls movk sli smlal smlal2 smlsl smlsl2
sri srsra ssra udot umlal umlal2 umlsl umlsl2 usra""".split()
)
TEST = {"cmp", "cmn", "tst", "ccmp"}
FLAG_IN = set("adc adcs ccmp cneg csel cset csetm sbc sbcs".split())
FLAG_OUT = TEST | {"adds", "subs", "adcs", "sbcs", "ands"}
ARITHMETIC = FULL | TIED | TEST
WIDTH = {"x": 8, "w": 4, "q": 16, "d": 8, "s": 4, "h": 2, "b": 1}
MEM = {
    "ldr": 1,
    "str": 1,
    "strb": 1,
    "strh": 1,
    "ldp": 2,
    "ldpsw": 2,
    "stp": 2,
    "ld2": 2,
    "ld4": 4,
    "st4": 4,
}
REG = re.compile(
    r"(?<![\w.])(?:[wx](?:zr|[12]?\d|30|<\w+>)|w?sp|[vqdshb](?:[12]?\d|3[01]|<\w+>))(?!\w)"
)
ADDRESS = re.compile(r"\[(x(?:[12]?\d|30|<\w+>)|sp)(?:,\s*#(-?(?:0x[\da-fA-F]+|\d+)))?\]$")
TAG = re.compile(r"@(?:slothy:)?(reads|writes)=(?:\[([\w ,]+)\]|(\w+))(?=\s|$)")
# No implicit aliases (.req, lr, fp), labels or assembler expressions. A
# missed source register would silently remove a required dependency.
OPERAND = re.compile(
    r"(?:" + REG.pattern + r")(?:\.\d*[bhsdBHSD](?:\[\d+\])?)?"
    r"|(?:(?:lsl|lsr|asr|ror)\s+)?#-?(?:\d+|0x[\da-fA-F]+)"
    r"|eq|ne|cs|hs|cc|lo|mi|pl|vs|vc|hi|ls|ge|lt|gt|le|al|nv"
)
ZERO = "xzr"
FLAGS = "nzcv"


def canonical(name):
    """Unify the views of a physical or symbolic register."""
    if name in ("sp", "wsp"):
        return "sp"
    return ("x" if name[0] in "wx" else "v") + name[1:]


@dataclass(frozen=True)
class Instruction:
    line: str
    op: str
    regs: tuple
    outputs: int
    offset: int = 0
    width: int = 0
    tags_in: tuple = ()
    tags_out: tuple = ()

    @property
    def written(self):
        return self.regs[: self.outputs]

    @property
    def read(self):
        return self.regs[0 if self.op in TIED else self.outputs :]

    @property
    def store(self):
        return self.op in MEM and self.op.startswith("st")


def decode(line):
    """Reject unmodeled instructions, implicit control flow and writeback."""
    raw, _, comment = line.partition("//")
    code = raw.strip()
    words = code.split(None, 1)
    if len(words) != 2 or any(c in code for c in (";", ":", "\\", "/*", "\n")):
        raise ValueError(f"Expected a single straight-line instruction: {line}")
    op, args = words
    op = op.lower()
    regs = REG.findall(args)
    if not regs:
        raise ValueError(f"Unrecognized registers: {line}")
    reads, writes = [], []
    for tag in TAG.finditer(comment):
        names = [name.strip() for name in (tag[2] or tag[3]).split(",")]
        if not all(re.fullmatch(r"\w+", name) for name in names):
            raise ValueError(f"Invalid memory tag: {line}")
        (reads if tag[1] == "reads" else writes).extend(names)
    if re.search(r"@(?:slothy:|reads|writes)", TAG.sub("", comment)):
        raise ValueError(f"Unsupported scheduling tag: {line}")
    offset = width = 0
    if op == "ldr" and re.fullmatch(r"q(?:\d+|<\w+>),\s*\.L\w+", args):
        # The caller checks that the literal is immutable .rodata. It has
        # no address register and cannot alias the writable buffers.
        outputs = 1
    elif op in MEM:
        address = ADDRESS.search(args)
        count = MEM[op]
        if not address or len(regs) != count + 1 or regs[-1] != address[1]:
            raise ValueError(f"Expected a fixed byte offset without writeback: {line}")
        offset = int(address[2] or "0", 0)
        if op in ("ld2", "ld4", "st4"):
            vector_list = "{" + ",".join(r + ".4s" for r in regs[:-1]) + "},"
            if (
                any(r[0] != "v" for r in regs[:-1])
                or address[2] is not None
                or "".join(args[: address.start()].split()) != vector_list
            ):
                raise ValueError(f"Expected {count} complete 4s vectors: {line}")
            width = 16 * count
        else:
            kind = regs[0][0]
            if (
                kind not in WIDTH
                or any(r[0] != kind for r in regs[:-1])
                or "".join(args[: address.start()].split()) != ",".join(regs[:-1]) + ","
            ):
                raise ValueError(f"Unknown transfer width: {line}")
            width = WIDTH[kind] * count
            if op == "ldpsw":
                if kind != "x" or regs[0] == regs[1] or offset % 4 or not -256 <= offset <= 252:
                    raise ValueError(f"Invalid signed word pair: {line}")
                width = 8
            if op in ("strb", "strh"):
                width = WIDTH[op[-1]]
                if kind != "w" or not (
                    -256 <= offset <= 255 or 0 <= offset <= 4095 * width and offset % width == 0
                ):
                    raise ValueError(f"Invalid narrow store: {line}")
        outputs = count if op.startswith("ld") else 0
    elif op in ARITHMETIC:
        if op == "tbl":
            # Every table member must be explicit for dependency tracking.
            vec = r"v(?:\d+|<\w+>)\.16b"
            table = rf"\{{\s*({vec}(?:\s*,\s*{vec}){{0,3}})\s*\}}"
            if not re.fullmatch(rf"{vec},\s*{table},\s*{vec}", args):
                raise ValueError(f"Expected a list of one to four TBL vectors: {line}")
            args = args.replace("{", "").replace("}", "")
        if not all(OPERAND.fullmatch(s.strip()) for s in args.split(",")):
            raise ValueError(f"Unmodeled operand: {line}")
        outputs = int(op not in TEST)
        if not REG.match(args) or ("[" in args.split(",")[0] and op != "ins"):
            raise ValueError(f"Unsupported destination: {line}")
        if op in ("cmeq", "bit", "bsl"):
            shapes = ("4s", "2d") if op == "cmeq" else ("16b",)
            vr = r"v(?:[0-9]|[12][0-9]|3[01]|<\w+>)\."
            if len(regs) != 3 or not any(
                all(re.fullmatch(vr + fmt, part.strip(), re.I) for part in args.split(","))
                for fmt in shapes
            ):
                raise ValueError(f"Unmodeled comparison or mask: {line}")
        if op == "fmov" and regs[0][0] not in "xwds":
            raise ValueError(f"Unsupported FMOV: {line}")
        # Vector ORR with an immediate reads its destination.
        if op == "orr" and regs[0].startswith("v") and len(regs) == 1:
            raise ValueError(f"Unsupported partial ORR: {line}")
    else:
        raise ValueError(f"Unmodeled opcode {op}: {line}")
    names = tuple(map(canonical, regs))
    if outputs > 1 and len(set(names[:outputs])) != outputs:
        raise ValueError(f"Repeated load destination: {line}")
    return Instruction(line, op, names, outputs, offset, width, tuple(reads), tuple(writes))


def versioned(original, reserved=()):
    """Remove false dependencies between unrelated symbolic definitions.

    A read in an instruction like 'add x<t>, x<t>, x<b>' sees the old
    definition. An accumulator or partial update keeps its storage identity.
    """
    last = {
        r: i
        for i, ins in enumerate(original)
        if ins.op not in TIED
        for r in ins.written
        if "<" in r
    }
    taken = {r[2:-1] for ins in original for r in ins.regs if "<" in r}
    current = {}
    result = []
    for i, ins in enumerate(original):
        regs = [current.get(r, r) for r in ins.regs]
        if ins.op not in TIED:
            for k, r in enumerate(ins.written):
                if "<" not in r:
                    continue
                name = r
                if i != last[r]:
                    stem = f"{r[2:-1]}_dag{i}"
                    while stem in taken or stem in reserved:
                        stem += "_"
                    taken.add(stem)
                    name = f"{r[0]}<{stem}>"
                regs[k] = current[r] = name
        if tuple(regs) == ins.regs:
            result.append(ins)
            continue
        it = iter(regs)
        raw, sep, comment = ins.line.partition("//")

        def rename(m):
            name = next(it)
            return m[0][0] + name[1:] if "<" in name else m[0]

        text = REG.sub(rename, raw) + sep + comment
        result.append(decode(text))
    return result


class Hazards:
    """Order reads after definitions and writes after conflicting accesses."""

    def __init__(self):
        self.writer = {}
        self.readers = defaultdict(set)

    def access(self, i, reads, writes, parents):
        data = set()
        for resource in reads:
            if resource in self.writer:
                data.add(self.writer[resource])
            self.readers[resource].add(i)
        parents.update(data)
        for resource in writes:
            if resource in self.writer:
                parents.add(self.writer[resource])
            parents.update(self.readers.pop(resource, ()))
            self.writer[resource] = i
        parents.discard(i)
        return data


def dependencies(instructions):
    hazards = Hazards()
    parents, reads, defs, banks, data = {}, {}, {}, {}, {}
    roots = {}
    loads, stores = defaultdict(set), defaultdict(set)
    for i, ins in enumerate(instructions):
        pred = parents[i] = set()
        inputs = set(ins.read) - {ZERO}
        outputs = set(ins.written) - {ZERO}
        # Count symbolic lifetimes only. The fixed bank and region interface
        # remain reserved by the caller. Tied updates do not allocate twice.
        reads[i] = {roots.get(r, (-1, r)) for r in inputs if "<" in r}
        defs[i] = []
        if ins.op not in TIED:
            for r in ins.written:
                if "<" in r:
                    roots[r] = (i, r)
                    defs[i].append(roots[r])
        for v in (*reads[i], *defs[i]):
            banks[v] = v[1][0]
        if ins.op in FLAG_IN:
            inputs.add(FLAGS)
        if ins.op in FLAG_OUT:
            outputs.add(FLAGS)
        inputs.update(("tag", key) for key in ins.tags_in)
        outputs.update(("tag", key) for key in ins.tags_out)
        if ins.width:
            r = ins.regs[-1]
            base = (r, hazards.writer.get(r))
            # Different pointer definitions might alias, even across different
            # registers. Within a definition use actual byte intersections.
            for other, writers in stores.items():
                if other != base:
                    pred.update(writers)
            if ins.store:
                for other, readers in loads.items():
                    if other != base:
                        pred.update(readers)
            (stores if ins.store else loads)[base].add(i)
            (outputs if ins.store else inputs).update(
                (base, k) for k in range(ins.offset, ins.offset + ins.width)
            )
        data[i] = hazards.access(i, inputs, outputs, pred)
    return parents, reads, defs, banks, data


def trace(instructions, ids):
    """Replay identities, independently of the scheduler's edges and liveness."""
    state, sources, accesses = {}, {}, {}
    for ins, i in zip(instructions, ids, strict=True):

        def value(key):
            return state.get(key, ("in", key))

        operands = [value(r) for r in ins.read]
        if ins.op in FLAG_IN:
            operands.append(value(FLAGS))
        operands.extend(value(("tag", t)) for t in ins.tags_in)
        if ins.width:
            base = value(ins.regs[-1])
            lo, hi = ins.offset, ins.offset + ins.width
            accesses[i] = (base, lo, hi, ins.store)
            for offset in range(lo, hi):
                key = (base, offset)
                if ins.store:
                    state[key] = (i, offset - lo)
                else:
                    operands.append(value(key))
        sources[i] = operands
        for k, r in enumerate(ins.written):
            if r != ZERO:
                state[r] = (i, k)
        if ins.op in FLAG_OUT:
            state[FLAGS] = (i, FLAGS)
        for t in ins.tags_out:
            state["tag", t] = (i, t)
    return sources, state, accesses


def audit(original, emitted, order):
    """Compare every read and final write, including all original symbol names."""
    indices = range(len(original))
    if sorted(order) != list(indices) or len(emitted) != len(original):
        raise ValueError("Expected a permutation of the input instructions")
    for i, ins in zip(order, emitted):
        # Only the names inside angle brackets can change.
        if re.sub(r"<\w+>", "<>", original[i].line) != re.sub(r"<\w+>", "<>", ins.line):
            raise ValueError(f"Changed instruction {i}")
    before, expected, mem = trace(original, indices)
    after, actual, accesses = trace(emitted, order)
    if before != after or mem != accesses:
        raise ValueError("A source operand, address, flag or reload changed producer")
    if any(actual.get(key) != v for key, v in expected.items()):
        raise ValueError("Final register, flag, tag or memory state changed")
    # Producer equality alone cannot prove independence across unknown bases.
    position = {i: k for k, i in enumerate(order)}
    previous = defaultdict(list)
    for i, (base, _, _, store) in mem.items():
        for other, events in previous.items():
            if other != base and any(
                (store or write) and position[j] > position[i] for j, write in events
            ):
                raise ValueError("Reordered possibly aliasing pointer accesses")
        previous[base].append((i, store))
