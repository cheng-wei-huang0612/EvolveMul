#!/bin/sh
set -eu

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
exec python3 -B - "$script_dir" "$@" 9<&0 <<'PYTHON'
"""Measure immutable assembly archives and render the corresponding READMEs."""

import argparse
from contextlib import contextmanager, nullcontext
import csv
from dataclasses import dataclass
from datetime import datetime, timezone
import difflib
import fcntl
from hashlib import sha256
import io
import math
import os
from pathlib import Path
import platform
import re
import stat
import subprocess
import sys
from tempfile import NamedTemporaryFile, TemporaryDirectory


# Archive discovery and native measurements

AARCH64 = Path("aarch64")
MULL = AARCH64 / "mull"
GF = AARCH64 / "gf"

ARCHIVE_NAME = re.compile(r"__(\d+)\.opt\.([0-9a-f]{16,64})\.s")
RUNNER_DEFAULT = re.compile(
    r'^[ \t]*artifact=(?:"\$runner_dir/(?P<fixed>[^"$`\\\r\n]+)"'
    r'|\$\{1:-"\$runner_dir/(?P<optional>[^"$`\\\r\n]+)"\})[ \t]*$',
    re.MULTILINE,
)
PI5 = "cortex-a76"
ARCHITECTURE_LABELS = {
    PI5: "Cortex-A76",
    "apple-m4-pcore": "Apple M4 P-core",
    "apple-m4-ecore": "Apple M4 E-core",
}
M4_POLICIES = {"pcore": ["-l", "0", "-t", "0"], "ecore": ["-c", "background"]}
HARDWARE_BACKEND = "backend=Linux perf_event_open PERF_COUNT_HW_CPU_CYCLES user-only pinned unscaled"
TIMING = (
    r"min=(\d+\.\d+) median=(\d+\.\d+) p90=(\d+\.\d+) ns/call=(\d+\.\d+)"
)


@dataclass(frozen=True)
class PackagedAssembly:
    artifact: Path
    archive: Path
    sha256: str
    runner: Path | None


def artifact_digest(path: Path) -> str:
    match = ARCHIVE_NAME.fullmatch(path.name)
    if not match:
        raise ValueError(f"Invalid hashed assembly archive name: {path}")
    digest = sha256(path.read_bytes()).hexdigest()
    if not digest.startswith(match[2]):
        raise ValueError(f"SHA-256 does not match the filename: {path}")
    return digest


def archives(implementation: Path) -> list[Path]:
    paths = [path for path in (implementation / "opt").glob("*.opt.*.s") if path.is_file()]
    for path in paths:
        artifact_digest(path)
    return sorted(paths, key=lambda path: (int(path.name[2:].split(".", 1)[0]), path.name))


def check_runner_pin(path, source, artifact, digest):
    """Check the three runner templates that embed a default assembly digest."""
    if 'digest=${archive_hash%% *}' in source:
        # The field runner applies its digest check only to the named archive.
        pins = re.findall(r"""^if \[ "\$name" = '([^']*)' \] && \[ "\$digest" != '([^']*)' \]; then$""",
                          source, re.M)
        valid = pins == [(artifact.name, digest)]
    elif "/common/m4/m4_kernel_image.py" in source:
        valid = re.findall(r"^[ \t]*set -- --sha256 (\S+)$", source, re.M) == [digest]
    elif '"$digest" "$artifact" | sha256sum --check' in source:
        valid = re.findall(r"^digest=(\S+)$", source, re.M) == [digest]
    else:
        return
    if not valid:
        raise ValueError(f"Invalid default assembly SHA-256 in {path} for {artifact.name}")


def _packaged_assembly(implementation: Path, directory: Path) -> PackagedAssembly | None:
    runner = directory / "do"
    if not runner.is_file():
        runner = None

    package = (implementation / "top").resolve()
    defaults = []
    archive_dir = directory
    if runner is not None:
        if not runner.resolve().is_relative_to(package):
            raise ValueError(f"Standalone runner is outside its top directory: {runner}")
        source = runner.read_text()
        defaults = [match["fixed"] or match["optional"] for match in RUNNER_DEFAULT.finditer(source)]
        # Match the shared Linux layout supported by generate_checktools.py.
        if directory.name == PI5 and "$runner_dir/../common/artifacts/" in source:
            archive_dir = implementation / "top/common/artifacts"
        if "shasum -a 256 -c SHA256 " in source and not (directory / "SHA256").is_file():
            raise ValueError(f"Missing default assembly digest in {directory}")

    # top/do expands this shell glob before the CPU runner sees its default.
    # Even a malformed backup matches, while a leading dot hides the entry.
    copies = [path for path in archive_dir.glob("*.opt.*.s") if not path.name.startswith(".")]
    if not copies and runner is None:
        return None
    if len(defaults) > 1 or len(copies) != 1:
        raise ValueError(f"Expected one selected assembly under {archive_dir}")
    artifact = directory / defaults[0] if defaults else copies[0]
    parent = artifact.parent.resolve()
    if not parent.is_relative_to(package) or not artifact.resolve().is_relative_to(package):
        raise ValueError(f"Standalone assembly is outside its top directory: {artifact}")
    artifact = implementation / "top" / parent.relative_to(package) / artifact.name
    if not artifact.is_file():
        raise ValueError(f"Missing selected standalone assembly: {artifact}")
    if artifact != copies[0]:
        raise ValueError(f"Runner default {artifact} differs from the packaged assembly {copies[0]}")

    archive = implementation / "opt" / artifact.name
    digest = artifact_digest(artifact)
    if not archive.is_file() or digest != artifact_digest(archive):
        raise ValueError(f"Standalone assembly does not match opt/{artifact.name}: {implementation}")
    if runner is not None:
        check_runner_pin(runner, source, artifact, digest)
    # The generated entry point repeats the field runner's check for Valgrind.
    entry = package / "do"
    if directory.name == PI5 and entry.is_file():
        check_runner_pin(entry, entry.read_text(), artifact, digest)
    manifest = directory / "SHA256"
    if manifest.is_file() and manifest.read_text() != f"{digest}  {artifact.name}\n":
        raise ValueError(f"Invalid default assembly digest in {manifest}")
    return PackagedAssembly(artifact, archive, digest, runner)


def packaged_assemblies(implementation: Path) -> dict[str, PackagedAssembly]:
    package = implementation / "top"
    assemblies = {}
    for directory in sorted(package.iterdir()):
        if directory.name != "common" and directory.is_dir():
            assembly = _packaged_assembly(implementation, directory)
            if assembly is not None:
                assemblies[directory.name] = assembly
    return assemblies


def harness_digest(runner_dir: Path) -> str:
    package = runner_dir.parent
    sources = [runner_dir / "do"]
    extensions = {".c", ".h", ".inc", ".s"}
    if runner_dir.name.startswith("apple-m4-"):
        extensions.add(".py")
    # The standalone Valgrind executable is built separately by top/do.
    sources.extend(path for directory in (runner_dir, package / "common")
                   for path in directory.rglob("*")
                   if path.is_file() and path.suffix.lower() in extensions
                   and not (runner_dir.name == PI5 and path.is_relative_to(package / "common/m4"))
                   and path != package / "common/run_checktools.c"
                   and ".opt." not in path.name)
    digest = sha256()
    for source in sorted(sources):
        digest.update(source.relative_to(package).as_posix().encode() + b"\0")
        digest.update(sha256(source.read_bytes()).digest())
    return digest.hexdigest()


def checked(command, **options) -> str:
    result = subprocess.run(command, capture_output=True, text=True, **options)
    if result.returncode:
        diagnostic = (result.stdout + result.stderr).strip()
        raise RuntimeError(f"{command[0]} exited {result.returncode}: {diagnostic}")
    return result.stdout


def benchmark_output(command, architecture, **options):
    # A noisy first set of intervals can invalidate an entire PMU run. Keep
    # the workload and filters unchanged and never retry a failed test.
    for attempt in range(3):
        try:
            return checked(command, **options)
        except RuntimeError as error:
            rejected = re.search(r"(?m)^E-core timing failed after \d+ attempts, .*rejected retired=\d+$",
                                 str(error))
            if architecture != "apple-m4-ecore" or not rejected or attempt == 2:
                raise
            print(f"{rejected[0]}. Repeating the complete E-core run.", file=sys.stderr, flush=True)


def one(pattern: str, output: str, description: str) -> tuple[str, ...]:
    matches = list(re.finditer(pattern, output, re.MULTILINE))
    if len(matches) != 1:
        raise RuntimeError(f"Expected one {description} in the standalone benchmark output")
    return matches[0].groups()


def parse_output(output: str, filename: str, digest: str, cpu: int | None,
                 repetitions: int | None, calls: int | None, architecture: str = PI5) -> dict:
    if architecture == PI5:
        reported_digest, = one(r"^([0-9a-f]{64}) [ *].*$", output, "archive digest")
        reported_file, = one(r"^artifact=(\S+) workload=.*$", output, "timed artifact")
        reported_cpu, = one(r"^CPU=(\d+)$", output, "pinned CPU")
        if int(reported_cpu) != cpu:
            raise RuntimeError("The standalone runner measured an unexpected CPU")
        backend = HARDWARE_BACKEND
        timing = rf"hardware_cycles/call {TIMING}"
    else:
        reported_file, reported_digest = one(r"^(\S+) SHA-256 ([0-9a-f]{64})$", output, "archive digest")
        core = ARCHITECTURE_LABELS[architecture].removeprefix("Apple M4 ")
        backend = f"backend={core} PMU (thread_selfcounts), elapsed=CLOCK_MONOTONIC_RAW"
        timing = rf"PMU-cycles/call {TIMING} instructions/call=\d+\.\d+"
        if "workload=in-place feedback" in output:
            raise RuntimeError("Expected independent calls for the Apple M4 benchmark")
    if (reported_digest, reported_file) != (digest, filename):
        raise RuntimeError("The standalone runner measured an unexpected archive")
    if one(r"^(backend=.*)$", output, "hardware counter backend") != (backend,):
        raise RuntimeError(f"Expected {backend}")
    cases, = one(r"^PASS ([1-9]\d*) (?:cases|calls|batches|squares)\b.*$", output, "correctness case count")
    timing += r" reps=(\d+) calls=(\d+)"
    minimum, median, p90, ns, reps, count = one(
        rf"^candidate {timing}$", output, "candidate hardware cycle report"
    )
    _, empty_median, _, _, empty_reps, empty_calls = one(
        rf"^empty {timing}$", output, "empty-call hardware cycle report"
    )
    if ((reps, count) != (empty_reps, empty_calls)
            or repetitions is not None and int(reps) != repetitions
            or calls is not None and int(count) != calls):
        raise RuntimeError("The standalone runner reported an unexpected benchmark workload")
    minimum, median, p90 = map(float, (minimum, median, p90))
    if not 0 < minimum <= median <= p90:
        raise RuntimeError("The standalone runner reported invalid hardware cycle statistics")
    return {
        "sha256": digest, "cpu": cpu, "backend": "perf_event_open" if architecture == PI5 else "thread_selfcounts",
        "min_cycles": minimum, "median_cycles": median, "p90_cycles": p90,
        "median_ns": float(ns), "empty_median_cycles": float(empty_median),
        "repetitions": int(reps), "calls": int(count), "correctness_cases": int(cases),
    }


@contextmanager
def benchmark_lock(architecture=PI5):
    host = "pi5" if architecture == PI5 else "m4"
    with Path(f"/tmp/evolvemul-wide-{host}.lock").open("a") as lock:
        try:
            fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
        except BlockingIOError:
            print(f"Waiting for the shared {host} benchmark lock", file=sys.stderr, flush=True)
            fcntl.flock(lock, fcntl.LOCK_EX)
        yield


@contextmanager
def benchmark_session(architecture):
    system = platform.system(), platform.machine()
    if architecture == PI5:
        model_path = Path("/proc/device-tree/model")
        model = model_path.read_bytes().rstrip(b"\0").decode() if model_path.is_file() else ""
        if system != ("Linux", "aarch64") or not model.startswith("Raspberry Pi 5"):
            raise RuntimeError("Run --cpu=cortex-a76 on a Raspberry Pi 5 with 64-bit Linux")
    else:
        if system != ("Darwin", "arm64"):
            raise RuntimeError(f"Run --cpu={architecture} on an Apple M4 with native arm64 macOS")
        model = checked(["/usr/sbin/sysctl", "-n", "machdep.cpu.brand_string"]).strip()
        if not re.fullmatch(r"Apple M4(?: .+)?", model):
            raise RuntimeError(f"Expected an Apple M4 processor, found {model}")
    with benchmark_lock(architecture):
        yield model


def measure(root: Path, implementation: Path, archive: Path, *, model: str, architecture: str,
            repetitions: int | None, calls: int | None, audit: bool = False) -> dict:
    if archive.parent != implementation / "opt" or not archive.is_file():
        raise ValueError(f"Expected a file in {implementation / 'opt'}: {archive}")

    environment = {**os.environ, "LC_ALL": "C", "TEST_ONLY": "0"}
    for name, override in (("REPS", repetitions), ("CALLS", calls), ("RANDOM_CASES", None)):
        if override is not None:
            environment[name] = str(override)
        if name in environment and not re.fullmatch(r"[0-9]+", environment[name]):
            raise ValueError(f"{name} must be a nonnegative integer")
    runner_dir = implementation / "top" / architecture
    runner = runner_dir / "do"
    if not runner.is_file():
        raise ValueError(f"Missing standalone benchmark runner: {runner}")
    digest = artifact_digest(archive)
    default = _packaged_assembly(implementation, runner_dir)
    uses_package = default is not None and default.archive == archive
    if uses_package and default.sha256 != digest:
        raise ValueError(f"Standalone assembly does not match {archive}")
    harness = harness_digest(runner_dir)
    auditor = root / "tools" / "audit.py"
    cpu = None
    settings = {}
    if architecture == PI5:
        cpu = int(environment.setdefault("CPU", "1"))
        if cpu not in os.sched_getaffinity(0):
            raise ValueError(f"CPU {cpu} is unavailable")
        compiler = environment.get("CC", "").split() or ["cc"]
        cpu_flags = environment.get("CPU_FLAGS") or "-mcpu=cortex-a76"
        command = ["/bin/sh", str(runner)]
    else:
        environment["FEEDBACK"] = "0"
        compiler = ["/usr/bin/cc"]
        cpu_flags = "-arch arm64 -mcpu=apple-m4"
        core = architecture.removeprefix("apple-m4-")
        command = native_runner(implementation, platform.system(), platform.machine(), core)
    with TemporaryDirectory(prefix="evolvemul-genreadme-") as directory:
        snapshot = Path(directory) / archive.name
        snapshot.write_bytes(archive.read_bytes())
        if artifact_digest(snapshot) != digest:
            raise RuntimeError(f"The archive changed while preparing the benchmark: {archive}")
        if audit:
            if not auditor.is_file():
                raise ValueError("--audit requires the local tools/audit.py")
            audit_output = checked([sys.executable, "-B", str(auditor), str(snapshot)], cwd=root, env=environment)
            if f"sha256={digest}" not in audit_output:
                raise RuntimeError(f"The static audit did not report the expected archive digest: {archive}")
        compiler_id = checked([*compiler, "--version"], env=environment).splitlines()[0]
        if not uses_package:
            command.append(str(snapshot))
        if architecture == PI5:
            frequency_dir = Path(f"/sys/devices/system/cpu/cpu{cpu}/cpufreq")
            governor_path = frequency_dir / "scaling_governor"
            frequency_path = frequency_dir / "scaling_cur_freq"
            settings["governor"] = governor_path.read_text().strip() if governor_path.is_file() else "unknown"
            settings["frequency_khz"] = int(frequency_path.read_text().strip()) if frequency_path.is_file() else None
        output = benchmark_output(command, architecture, cwd=runner_dir, env=environment)
        result = parse_output(output, archive.name, digest, cpu,
                              int(environment["REPS"]) if "REPS" in environment else None,
                              int(environment["CALLS"]) if "CALLS" in environment else None, architecture)

    if artifact_digest(archive) != digest or (uses_package and artifact_digest(default.artifact) != digest):
        raise RuntimeError(f"The archive changed during the benchmark: {archive}")
    if harness_digest(runner_dir) != harness:
        raise RuntimeError(f"The standalone harness changed during the benchmark: {runner_dir}")
    return {
        **result, **settings, "platform": model, "core": ARCHITECTURE_LABELS[architecture], "kernel": platform.release(),
        "harness_sha256": harness,
        "compiler": compiler_id, "cpu_flags": cpu_flags,
        "measured_at": datetime.now(timezone.utc).isoformat(timespec="seconds"),
    }


# Single-archive benchmarking for the implementation Makefiles

def find_archive(implementation, requested):
    requested = requested.lower()
    if not re.fullmatch(r"[0-9a-f]{1,64}", requested):
        raise ValueError("Expected a hexadecimal archive hash or a unique prefix")

    matches = []
    for path in sorted((implementation / "opt").glob("__*.opt.*.s")):
        name = ARCHIVE_NAME.fullmatch(path.name)
        if not name or not path.is_file():
            continue
        suffix = name[2]
        if suffix.startswith(requested) or requested.startswith(suffix):
            digest = artifact_digest(path)
            if digest.startswith(requested):
                matches.append((path, digest))
    if not matches:
        raise ValueError(f"No opt/ archive matches {requested}")
    if len(matches) > 1:
        names = ", ".join(path.name for path, _ in matches)
        raise ValueError(f"Ambiguous archive hash {requested}: {names}")
    return matches[0]


def native_runner(implementation, system, machine, core):
    top = implementation / "top"
    if system == "Linux" and machine in {"aarch64", "arm64"}:
        if core:
            raise ValueError("CORE selects an Apple M4 core on native arm64 macOS")
        runner = top / "do"
        if not runner.is_file():
            raise ValueError(f"Missing standalone runner: {runner}")
        return [str(runner)]

    if (system, machine) == ("Darwin", "arm64"):
        if core and core not in M4_POLICIES:
            raise ValueError("Use CORE=pcore or CORE=ecore")
        runners = {name: top / f"apple-m4-{name}/do" for name in M4_POLICIES}
        requested = (core,) if core else tuple(runners)
        for name in requested:
            if runners[name].is_file():
                return ["taskpolicy", *M4_POLICIES[name], str(runners[name])]
        available = ", ".join(name for name, runner in runners.items() if runner.is_file())
        if available:
            raise ValueError(f"This package has no Apple M4 {core} runner. Available: {available}")
        raise ValueError("This package has no Apple M4 runner. Use its AArch64 Linux runner.")

    raise ValueError(f"Native archive benchmarks require AArch64 Linux or arm64 macOS (host: {system} {machine})")


def bench_archive(requested):
    implementation = Path.cwd()
    archive, digest = find_archive(implementation, requested)
    system = platform.system()
    core = os.environ.get("CORE", "").lower()
    command = native_runner(implementation, system, platform.machine(), core)
    lock = benchmark_lock() if system == "Linux" else nullcontext()
    with lock, TemporaryDirectory(prefix="evolvemul-bench-archive-") as directory:
        snapshot = Path(directory).resolve() / archive.name
        snapshot.write_bytes(archive.read_bytes())
        if artifact_digest(snapshot) != digest:
            raise ValueError(f"Archive changed while preparing the benchmark: {archive}")
        return subprocess.run([*command, str(snapshot)]).returncode


# Markdown rendering

SELECTION_HEADING = "## Selected assembly"
ARCHIVE_HEADING = "## Archived assembly cycle counts"
IMPLEMENTATION_HEADINGS = (
    "## ABI", "### Preconditions", "### Postconditions", SELECTION_HEADING, ARCHIVE_HEADING,
)
LATEST_COLUMN = "Latest Cortex-A76 median cycles/call"
CYCLE_COLUMN_SUFFIXES = (" hardware cycles/call", " PMU cycles/call")
ARCHIVE_CELL = re.compile(
    r"^\[(?P<label>[^\]]*)\]\((?:opt/(?P<name>[^)/]+\.s)|[^)]*)\)"
    r"|^`(?P<removed>[^`]+\.s)` \(removed archive\)"
)
CYCLE_LINK = re.compile(r"\[(\d[\d,]*(?:\.\d+)?)\]\([^)]+\)")


def markdown_table(headers, rows):
    separators = ["---:" if header.endswith(("/call", "cases", "sample", "Samples")) else "---" for header in headers]
    return "\n".join(f"| {' | '.join(row)} |" for row in (headers, separators, *rows))


def table_rows(table):
    return [[cell.strip() for cell in re.split(r"(?<!\\)\|", line.strip()[1:-1])]
            for line in table.splitlines() if line.startswith("| ")]


def table_in_section(document, heading_pattern):
    heading = re.search(rf"(?m)^{heading_pattern}$", document)
    if heading is None:
        return None
    end = re.search(r"(?m)^#{1,2} ", document[heading.end():])
    section_end = heading.end() + end.start() if end else len(document)
    return re.compile(r"(?m)^\| [^\n]*(?:\n\| [^\n]*)+").search(document, heading.end(), section_end)


def replace_section_table(document, heading, table):
    previous = table_in_section(document, re.escape(heading))
    if previous:
        return document[:previous.start()] + table + document[previous.end():]
    heading_match = re.search(rf"(?m)^{re.escape(heading)}$", document)
    if heading_match:
        rest = document[heading_match.end():].lstrip("\n")
        tail = "\n" + rest if rest else ""
        return f"{document[:heading_match.end()]}\n\n{table}\n{tail}"
    return f"{document.rstrip()}\n\n{heading}\n\n{table}\n"


def managed_block(document, key):
    begin = f"<!-- BEGIN genReadme:{key} -->"
    end = f"<!-- END genReadme:{key} -->"
    if document.count(begin) != document.count(end) or document.count(begin) > 1:
        raise ValueError(f"Invalid genReadme markers for {key}")
    block = re.search(rf"(?ms)^{re.escape(begin)}\n(.*?)\n{re.escape(end)}$", document)
    if begin in document and block is None:
        raise ValueError(f"Invalid genReadme block for {key}")
    return block


def replace_block(document, key, body):
    target = managed_block(document, key)
    wrapped = f"<!-- BEGIN genReadme:{key} -->\n\n{body}\n\n<!-- END genReadme:{key} -->"
    if target is not None:
        if body:
            return document[:target.start()] + wrapped + document[target.end():]
        return document[:target.start()].rstrip() + document[target.end():]
    return f"{document.rstrip()}\n\n{wrapped}\n" if body else document


def relative_link(path, readme, label=None):
    destination = Path(os.path.relpath(path, readme.parent)).as_posix()
    return f"[{label or f'`{path.name}`'}]({destination})"


def render_group(readme, document, implementations):
    directory = readme.parent
    children = sorted({directory / implementation.relative_to(directory).parts[0]
                       for implementation in implementations})
    if directory == ROOT / MULL:
        children.sort(key=lambda child: int(child.name.removesuffix("bits")))
    elif all(re.fullmatch(r"fp[0-9]*", child.name) for child in children):
        children.sort(key=lambda child: int(child.name[2:] or "1"))
    options = []
    for child in children:
        child_readme = child / "README.md"
        target = child_readme if child_readme.is_file() else child
        options.append(f"- {relative_link(target, readme, f'`{child.name}`')}")
    result = replace_block(document, "aggregate-children", "## Options\n\n" + "\n".join(options))
    if re.findall(r"(?m)^## (.+)$", result) != ["Options"]:
        raise ValueError(f"{readme.relative_to(ROOT)} must use a single Options section")
    return result


def format_cycles(value):
    return f"{float(value):,.3f}"


def format_count(value):
    return f"{int(value):,}"


def matching_record(root, implementation, archive, records):
    if not records:
        return None
    digest = artifact_digest(archive)
    record = records.get(digest)
    if record is None or record["sha256"] != digest:
        return None
    owner = implementation.relative_to(root).as_posix()
    if record.get("implementation", owner) != owner or record.get("archive", archive.name) != archive.name:
        return None
    return record


def selection_record(root, implementation, architecture, package, records):
    """Use only the active harness or an explicitly documented selection."""
    from readme_measurements import archived_measurement

    record = matching_record(root, implementation, package.archive, records.get(architecture))
    if record is not None:
        return record
    return archived_measurement(implementation.relative_to(root), architecture, package.sha256)


def archive_columns(packages):
    columns = {}
    for architecture in dict.fromkeys((*ARCHITECTURE_LABELS, *packages)):
        if architecture in packages:
            label = ARCHITECTURE_LABELS.get(architecture, architecture)
            counter = "PMU" if architecture.startswith("apple-m4-") else "hardware"
            columns[architecture] = f"{label} {counter} cycles/call"
    return columns


OLD_M4_NOTE = (
    r"\* Marked M4 results use kernels that temporarily repurpose `x29` and restore it on return. "
    "This violates the [Apple frame-pointer rule]"
    "(https://developer.apple.com/documentation/xcode/writing-arm64-code-for-apple-platforms) "
    "and can break stack unwinding during the call. These M4 results are for benchmarking only."
)
M4_NOTE = (
    r"\* Historical M4 measurements used `x29` as scratch. The current M4 runner rejects "
    "these kernels to preserve the [Apple frame pointer]"
    "(https://developer.apple.com/documentation/xcode/writing-arm64-code-for-apple-platforms)."
)


def mull_m4_candidates(implementation, candidates):
    """Keep rejected archives in the historical table and out of batch runs."""
    eligible = []
    for path in candidates:
        code = re.sub(rb"//[^\n]*|/\*.*?\*/", b" ", path.read_bytes(), flags=re.S)
        if re.search(rb"\b(?:[wx](?:18|29)|fp)\b", code, re.I):
            print(f"Skipping {path.name} on Apple M4 (reserved register)", file=sys.stderr)
        else:
            eligible.append(path)
    if not eligible:
        raise ValueError(f"No eligible Apple M4 archives in {implementation}")
    return eligible


def mull_uses_frame_scratch(archive):
    """Ignore comments and the ordinary frame-record save and restore."""
    code = re.sub(rb"//[^\n]*", b"", archive.read_bytes())
    if not re.search(rb"\b[wx]29\b", code, re.I):
        return False
    return any(re.search(rb"\b[wx]29\b", line, re.I)
               and not re.match(rb"\s*(?:stp|ldp)\s+x29,\s*x30,\s*\[sp\b", line, re.I)
               for line in code.splitlines())


def selection_cycles(record):
    return f"**{format_cycles(record['median_cycles'])}**" if record is not None else "—"


def archive_row_name(match, available, readme):
    """Resolve a damaged label or destination only when one archive fits the row."""
    if match is None:
        return None
    if match["removed"]:
        return match["removed"]
    label, target = match["label"].strip("`"), match["name"]
    if label == target:
        return target
    if not target and not ARCHIVE_NAME.fullmatch(label):
        return None
    candidates = {label, target} & available
    if len(candidates) != 1:
        raise ValueError(f"Cannot resolve archive link {match[0]} in {readme}")
    return candidates.pop()


def render_implementation(root, readme, document, implementation, records, packages, *, history=None):
    from readme_measurements import archived_measurement

    symbol = re.search(r"(?m)^void (\w+)\(", document)
    if symbol is None or not document.startswith(f"# {symbol[1]}\n"):
        raise ValueError(f"{readme.relative_to(root)} must use the kernel's C function name as its title")
    if not packages:
        raise ValueError(f"Missing standalone assembly in {implementation.relative_to(root)}/top")
    document = re.sub(r"(?m)^## Fastest (?:measured|retained) assembly$", SELECTION_HEADING, document)
    key = "archive-cycles"
    previous = table_in_section(document, re.escape(ARCHIVE_HEADING))
    block = managed_block(document, key)
    source = block[1].strip("\n") if block else previous[0] if previous else ""
    parsed = table_rows(source)
    original_headers = parsed[0] if parsed else ["Archived assembly"]
    columns = archive_columns(packages)
    measured = {header for index, header in enumerate(original_headers)
                if any(len(row) > index and row[index] not in ("", "—") for row in parsed[2:])}
    historical_columns = {header for header in original_headers
                          if header.endswith(CYCLE_COLUMN_SUFFIXES)
                          and header not in columns.values()}
    discarded = {LATEST_COLUMN} | (historical_columns - measured)
    retained = [index for index, header in enumerate(original_headers) if header not in discarded]
    headers = [original_headers[index] for index in retained]
    headers.extend(column for column in columns.values() if column not in headers)
    column_index = {architecture: headers.index(column) for architecture, column in columns.items()}
    m4_indices = [index for name, index in column_index.items() if name.startswith("apple-m4-")]
    annotate = implementation.parent == root / MULL and bool(m4_indices)
    any_marked = False
    archived_rows = {}
    extra_rows = []
    by_name = {archive.name: archive for archive in archives(implementation)}
    # Reserve intact links first, regardless of whether they precede a damaged row.
    available = set(by_name)
    for original in parsed[2:]:
        match = ARCHIVE_CELL.match(original[0])
        if match and match["name"] and match["name"] == match["label"].strip("`"):
            available.discard(match["name"])
    for original_row in parsed[2:]:
        row = [original_row[index] if index < len(original_row) else "—" for index in retained]
        row[1:] = [CYCLE_LINK.sub(r"\1", cell) for cell in row[1:]]
        artifact = ARCHIVE_CELL.match(row[0])
        name = archive_row_name(artifact, available, readme)
        if name is None and re.search(r"__\d+\.opt\.", row[0]):
            raise ValueError(f"Cannot resolve archive link {row[0]} in {readme}")
        if name is not None:
            if name in archived_rows:
                raise ValueError(f"Duplicate archived assembly row for {name} in {readme}")
            archived_rows[name] = (row, artifact)
        else:
            extra_rows.append(row)

    owner = implementation.relative_to(root).as_posix()
    # Local callers may supply only the measurements from a single run.
    full_history = history is not None
    if not full_history:
        history = archive_scores(records)
    # Keep the existing row order and archive annotations.
    rows = []
    for name in dict.fromkeys((*archived_rows, *by_name)):
        archive = by_name.get(name)
        existing = archived_rows.get(name)
        if existing is None:
            row = [relative_link(archive, readme)]
        else:
            row, artifact = existing
            link = relative_link(archive, readme) if archive else f"`{name}` (removed archive)"
            row[0] = link + row[0][artifact.end():]
        row[0] = row[0].removesuffix(" (selected)")
        row.extend(["—"] * (len(headers) - len(row)))
        if archive is not None:
            digest = artifact_digest(archive)
            for architecture, index in column_index.items():
                score = history.get((owner, architecture, name, digest))
                if score is None:
                    # A documented score still belongs to the archive after reselection.
                    record = archived_measurement(implementation.relative_to(root), architecture, digest)
                    score = record["median_cycles"] if record is not None else None
                if score is not None:
                    row[index] = format_cycles(score)
                elif full_history and row[index] not in ("", "—"):
                    raise ValueError(f"No saved measurement for {owner}/opt/{name} on {architecture}")
            if annotate:
                marked = mull_uses_frame_scratch(archive)
                for index in m4_indices:
                    row[index] = row[index].rstrip("*")
                    if marked and row[index] not in ("", "—"):
                        row[index] += "*"
                        any_marked = True
        rows.append(row)
    for row in extra_rows:
        rows.append(row + ["—"] * (len(headers) - len(row)))

    # Group historical scores without rounding them or changing annotations.
    for index, header in enumerate(headers):
        if header.endswith(CYCLE_COLUMN_SUFFIXES):
            for row in rows:
                if re.fullmatch(r"\d{4,}\.\d{3}\*?", row[index]):
                    row[index] = re.sub(r"(?<=\d)(?=(?:\d{3})+\.)", ",", row[index])

    table = markdown_table(headers, rows)
    if parsed and headers == original_headers and parsed[2:] == rows:
        table = "\n".join(line for line in source.splitlines() if line.startswith("| "))

    anchor = ARCHIVE_HEADING
    if block:
        heading = f"{ARCHIVE_HEADING}\n\n" if ARCHIVE_HEADING in source else ""
        document = replace_block(document, key, heading + table)
        if heading:
            # Keep the selection outside blocks that also own the archive heading.
            anchor = f"<!-- BEGIN genReadme:{key} -->"
    else:
        document = replace_section_table(document, ARCHIVE_HEADING, table)

    if SELECTION_HEADING not in document:
        document = document.replace(anchor, f"{SELECTION_HEADING}\n\n{anchor}", 1)
    if tuple(re.findall(r"(?m)^#{2,3} .+$", document)) != IMPLEMENTATION_HEADINGS:
        raise ValueError(f"{readme.relative_to(root)} must use these sections in order: "
                         + ", ".join(IMPLEMENTATION_HEADINGS))

    document = render_selection(root, readme, document, implementation, packages, records)
    for note in (OLD_M4_NOTE, M4_NOTE):
        document = document.replace(note + "\n\n", "")
    if any_marked:
        document = document.replace(ARCHIVE_HEADING, M4_NOTE + "\n\n" + ARCHIVE_HEADING, 1)
    return document


def render_selection(root, readme, document, implementation, packages, records):
    # Both selection tables require the same evidence, even when an older
    # measurement is still available for the archive.
    selected_rows = []
    for architecture, label in ARCHITECTURE_LABELS.items():
        package = packages.get(architecture)
        if package is None:
            continue
        record = selection_record(root, implementation, architecture, package, records)
        cycles = selection_cycles(record)
        if (record and implementation.parent == root / MULL and architecture != PI5
                and mull_uses_frame_scratch(package.archive)):
            cycles += r"\*"
        selected_rows.append([label, relative_link(package.archive, readme), cycles])
    summary = markdown_table(["CPU", "Archived assembly", "Hardware cycles/call"], selected_rows)
    link = relative_link(implementation / "top/README.md", readme, "Standalone package")
    document = re.sub(rf"(?m)^({re.escape(SELECTION_HEADING)}\n+)\[Standalone package\]\([^\n]*\)\n+",
                      r"\1", document, count=1)
    document = replace_section_table(document, SELECTION_HEADING, summary)
    return document.replace(f"{SELECTION_HEADING}\n", f"{SELECTION_HEADING}\n\n{link}\n", 1)


def manifest_path(implementation):
    package = implementation / "top"
    if implementation.parent == ROOT / MULL:
        from readme_mull import manifest_name
        return package / manifest_name(int(implementation.name.removesuffix("bits")))
    return package / "SHA256SUMS"


def package_manifest(readme, packages):
    """Pin the default copies independently of their abbreviated archive names."""
    return "".join(
        f"{package.sha256}  {package.artifact.relative_to(readme.parent).as_posix()}\n"
        for _, package in sorted(packages.items())
    )


def render_top(root, readme, source, implementation, records, packages):
    """Derive the whole standalone README from the contract, runners and results."""
    if implementation.parent == root / MULL:
        from readme_mull import sections
    else:
        from readme_gf import sections

    symbol = re.search(r"(?m)^void (\w+)\(", source)
    headings = tuple(re.findall(r"(?m)^#{2,3} .+$", source))
    if not symbol or not source.startswith(f"# {symbol[1]}\n") or headings != IMPLEMENTATION_HEADINGS:
        raise ValueError(f"Invalid implementation contract: {implementation.relative_to(root)}/README.md")
    contract = source[source.index("## ABI"):source.index(SELECTION_HEADING)].strip()
    if not packages or not packages.keys() <= ARCHITECTURE_LABELS.keys():
        raise ValueError(f"Missing or unknown targets in {readme.relative_to(root)}")

    results = {}
    rows = []
    workloads = []
    warnings = []
    for arch, label in ARCHITECTURE_LABELS.items():
        package = packages.get(arch)
        if package is None:
            continue
        record = selection_record(root, implementation, arch, package, records)
        cycles = selection_cycles(record)
        if record:
            results[arch] = record
            target = f"Pi 5 Cortex-A76 (CPU {record['cpu']})" if arch == PI5 else label
            workloads.append([target, format_count(record["repetitions"]),
                              format_count(record["calls"]), format_count(record["correctness_cases"])])
        runner = relative_link(package.runner, readme, f"`{arch}/do`") if package.runner else "—"
        rows.append([label, runner, relative_link(package.artifact, readme), cycles])
        if implementation.parent == root / MULL and arch != PI5 and mull_uses_frame_scratch(package.archive):
            warnings.append(label.removeprefix("Apple M4 "))

    blocks = [f"# Standalone {symbol[1]}", contract, "## Selected assembly and benchmarks",
              markdown_table(["CPU", "Runner", "Selected assembly", "Median cycles/call"], rows)]
    if warnings:
        blocks.append("**Apple frame pointer warning.** The M4 code selected for the "
                      + " and ".join(warnings) + " temporarily repurposes `x29`, which can break stack "
                      "unwinding during the call. The M4 runner rejects this historical selection.")
    blocks.append(sections(implementation, packages, results))
    if workloads:
        blocks.append(markdown_table(
            ["CPU", "Samples", "Calls per sample", "Correctness cases"], workloads))
    return "\n\n".join(blocks) + "\n"


def render(root, readme, kind, implementations, records, packages, *, document, history=None):
    if kind == "aggregate":
        return render_group(readme, document, implementations)
    implementation, = implementations
    if kind == "implementation":
        return render_implementation(root, readme, document, implementation, records, packages[implementation],
                                     history=history)
    if kind == "top":
        return render_top(root, readme, document, implementation, records, packages[implementation])
    raise ValueError(f"Unsupported README kind: {kind}")


# README targets and publishing

ROOT = Path(sys.argv.pop(1)).resolve().parent
sys.path.insert(0, str(ROOT / "scripts"))
PILOT = (ROOT / MULL / "256bits", ROOT / MULL / "512bits",
         ROOT / GF / "2p255m19", ROOT / GF / "3t2p324m1/fp2")
BENCHMARKS = ROOT / "docs/benchmarks"
LEGACY_SCORES = BENCHMARKS / "gen-readme-pi5-legacy.csv"
RECORDS = {
    PI5: BENCHMARKS / "gen-readme-pi5.csv",
    "apple-m4-pcore": BENCHMARKS / "gen-readme-apple-m4-pcore.csv",
    "apple-m4-ecore": BENCHMARKS / "gen-readme-apple-m4-ecore.csv",
}
FIELDS = (
    "implementation", "archive", "sha256", "cpu", "min_cycles", "median_cycles",
    "p90_cycles", "repetitions", "calls", "correctness_cases", "measured_at",
    "harness_sha256", "platform", "core", "kernel", "compiler", "cpu_flags",
    "governor", "frequency_khz", "backend", "median_ns", "empty_median_cycles",
)
# macOS reports per-core-class counters instead of a pinned Linux CPU.
M4_FIELDS = tuple(field for field in FIELDS if field not in {"cpu", "governor", "frequency_khz"})


def is_implementation(directory):
    return all((directory / folder).is_dir() for folder in ("sym", "opt", "top"))


def implementation_directories(directory):
    implementations = []
    for name, children, files in os.walk(directory):
        path = Path(name)
        # A Makefile alone reserves a variant in Options before it has a package.
        reserved = (path.name in {"single", "batch4"} and not children
                    and set(files) - {".DS_Store"} == {"Makefile"})
        if reserved or is_implementation(path):
            implementations.append(path)
            children.clear()
    return sorted(implementations)


def classify(readme):
    directory = readme.parent
    if is_implementation(directory):
        return "implementation", [directory]
    if directory.name == "top" and is_implementation(directory.parent):
        return "top", [directory.parent]
    children = implementation_directories(directory) if directory != ROOT else []
    if children:
        return "aggregate", children
    raise ValueError(f"No implementation layout found for {readme.relative_to(ROOT)}")


def resolve_path(argument):
    path = Path(argument)
    if not path.is_absolute() and not path.exists():
        path = ROOT / path
    path = path.resolve()
    if path.is_relative_to(ROOT):
        relative = path.relative_to(ROOT)
        if relative.parts and relative.parts[0] in (MULL.name, GF.name):
            raise ValueError(f"{relative} has moved. Use --dir={AARCH64 / relative} instead.")
    return path


def resolve_readme(argument):
    path = resolve_path(argument)
    if path.is_dir():
        path = (path / "README.md").resolve()
    generated = path.parent.name == "top" and is_implementation(path.parent.parent)
    if (not path.is_relative_to(ROOT) or path.name != "README.md"
            or not (path.is_file() or (generated and not path.exists()))):
        raise ValueError(f"Expected an existing README.md or its directory within {ROOT}: {argument}")
    return path


def targets(arguments, recursive):
    descend = recursive or not arguments
    result = {}
    for argument in arguments or PILOT:
        path = resolve_path(argument)
        if descend and path == ROOT:
            # Avoid discovering private experiments or other worktrees.
            path = ROOT / AARCH64
        if (descend and path.is_dir() and path.is_relative_to(ROOT)
                and not (path / "README.md").is_file()
                and not (path.name == "top" and is_implementation(path.parent))):
            directory = path
            implementations = implementation_directories(directory)
            if not implementations:
                raise ValueError(f"No implementation layout found under {directory.relative_to(ROOT)}")
        else:
            readme = resolve_readme(path)
            directory = readme.parent
            kind, implementations = classify(readme)
            result[readme] = (kind, implementations)
            if not descend or kind == "top":
                continue
        for implementation in implementations:
            if is_implementation(implementation):
                for filename in ("README.md", "top/README.md"):
                    readme = resolve_readme(implementation / filename)
                    result[readme] = classify(readme)
            for group in implementation.parents:
                group_readme = group / "README.md"
                if group != ROOT and group.is_relative_to(directory) and group_readme.is_file():
                    if group_readme not in result:
                        result[group_readme] = classify(group_readme)
    return result


def read_records(content, architecture):
    if content is None:
        return {}
    path = RECORDS[architecture]
    fields = FIELDS if architecture == PI5 else M4_FIELDS
    reader = csv.DictReader(io.StringIO(content))
    if tuple(reader.fieldnames or ()) != fields:
        raise ValueError(f"Unexpected benchmark record columns in {path}")
    records = {}
    for entry in reader:
        try:
            if None in entry or any(entry[field] is None for field in fields):
                raise ValueError("Wrong number of columns")
            for field in ("sha256", "harness_sha256"):
                digest = entry[field]
                if len(digest) != 64 or any(char not in "0123456789abcdef" for char in digest):
                    raise ValueError("Invalid SHA-256")
            for field in ("min_cycles", "median_cycles", "p90_cycles", "median_ns", "empty_median_cycles"):
                entry[field] = float(entry[field])
                if not math.isfinite(entry[field]) or entry[field] < 0:
                    raise ValueError("Invalid cycle or time measurement")
            if not 0 < entry["min_cycles"] <= entry["median_cycles"] <= entry["p90_cycles"]:
                raise ValueError("Invalid cycle order")
            for field in ("cpu", "repetitions", "calls", "correctness_cases"):
                if field not in fields:
                    continue
                entry[field] = int(entry[field])
                if entry[field] < (0 if field == "cpu" else 1):
                    raise ValueError("Invalid CPU or workload")
            backend = "perf_event_open" if architecture == PI5 else "thread_selfcounts"
            if entry["backend"] != backend or entry["core"] != ARCHITECTURE_LABELS[architecture]:
                raise ValueError("Unexpected benchmark backend or CPU core")
        except ValueError as error:
            raise ValueError(f"Invalid measurement at line {reader.line_num} in {path}: {error}") from error
        digest = entry["sha256"]
        if digest in records:
            raise ValueError(f"Duplicate assembly digest in {path}: {digest}")
        records[digest] = entry
    return records


def archive_scores(records, legacy=None):
    """Index display values by exact archive identity, independently of the current runner."""
    scores = {}
    if legacy is not None:
        # These Pi 5 rows in 74ff121 predate the standalone records. Some are
        # paired comparisons. They supply no runner identity or workload.
        reader = csv.reader(io.StringIO(legacy))
        if next(reader, None) != ["implementation", "archive", "sha256", "cycles_per_call"]:
            raise ValueError(f"Unexpected archive score columns in {LEGACY_SCORES}")
        for row in reader:
            try:
                owner, name, digest, cycles = row
                match = ARCHIVE_NAME.fullmatch(name)
                if (not owner or not match or not re.fullmatch(r"[0-9a-f]{64}", digest)
                        or not digest.startswith(match[2])):
                    raise ValueError("Invalid archive identity")
                score = float(cycles)
                if not math.isfinite(score) or score <= 0:
                    raise ValueError("Invalid cycle count")
                key = (owner, PI5, name, digest)
                if key in scores:
                    raise ValueError("Duplicate archive score")
                scores[key] = score
            except ValueError as error:
                raise ValueError(f"{LEGACY_SCORES}:{reader.line_num}: {error}") from error

    # A measured record supersedes a legacy score for the same archive and CPU.
    for architecture, entries in records.items():
        for digest, row in entries.items():
            key = (row["implementation"], architecture, row["archive"], digest)
            scores[key] = row["median_cycles"]
    return scores


def serialize_records(records, architecture):
    output = io.StringIO()
    fields = FIELDS if architecture == PI5 else M4_FIELDS
    writer = csv.DictWriter(output, fieldnames=fields, extrasaction="ignore", lineterminator="\n")
    writer.writeheader()
    writer.writerows(sorted(records.values(), key=lambda row: (row["implementation"], row["archive"])))
    return output.getvalue()


def read_optional(path):
    if not path.exists():
        return None
    return path.read_bytes() if path.suffix == ".s" else path.read_text()


def publish(changes, snapshots, packages, harnesses):
    directory = os.open(ROOT, os.O_RDONLY)
    staged = {}
    backups = {}
    installed = []
    try:
        fcntl.flock(directory, fcntl.LOCK_EX)
        for path, previous in snapshots.items():
            if read_optional(path) != previous:
                raise ValueError(f"Changed during this run: {path.relative_to(ROOT)}")
        screened = {}
        for path in snapshots:
            if path.parent.name == "opt" and path.suffix == ".s":
                screened.setdefault(path.parent.parent, set()).add(path)
        for implementation, candidates in screened.items():
            if set(archives(implementation)) != candidates:
                raise ValueError(f"Candidate list changed during selection: {implementation}")
        for implementation, previous in packages.items():
            if packaged_assemblies(implementation) != previous:
                raise ValueError(f"Packaged assembly changed during this run: {implementation.relative_to(ROOT)}")
        for runner_dir, previous in harnesses.items():
            if harness_digest(runner_dir) != previous:
                raise ValueError(f"Benchmark harness changed during this run: {runner_dir.relative_to(ROOT)}")
        if any(path in changes for path in RECORDS.values()):
            BENCHMARKS.mkdir(parents=True, exist_ok=True)
        for path, content in changes.items():
            if path.is_symlink():
                raise ValueError(f"Refusing to replace a symlink: {path}")
            if path.exists():
                with NamedTemporaryFile(dir=path.parent, delete=False) as backup:
                    backups[path] = Path(backup.name)
                    backup.write(path.read_bytes())
                    os.fchmod(backup.fileno(), stat.S_IMODE(path.stat().st_mode))
            if content is None:
                continue
            if path.parent.name == "apple-m4-ecore":
                path.parent.mkdir(exist_ok=True)
            mode = stat.S_IMODE(path.stat().st_mode) if path.exists() else 0o644
            if path.name == "do":
                mode = 0o755
            with NamedTemporaryFile(mode="wb", dir=path.parent, delete=False) as stream:
                staged[path] = Path(stream.name)
                stream.write(content if isinstance(content, bytes) else content.encode())
                os.fchmod(stream.fileno(), mode)
        try:
            for path, temporary in staged.items():
                os.replace(temporary, path)
                installed.append(path)
            for path, content in changes.items():
                if content is None:
                    path.unlink()
                    installed.append(path)
        except BaseException:
            # A selection changes several files, including the previous default.
            # Roll back any earlier replacements if a later one fails.
            for path in reversed(installed):
                if path in backups:
                    os.replace(backups.pop(path), path)
                else:
                    path.unlink(missing_ok=True)
            raise
    finally:
        for temporary in (*staged.values(), *backups.values()):
            temporary.unlink(missing_ok=True)
        os.close(directory)


def select_package(implementation, seed, args, model, variants, records, outputs, snapshots):
    """Propose a complete, verified E-core package before publishing any files."""
    from select_ecore import ECORE, manifest, runner_source, select

    target = implementation / "top" / ECORE
    previous = variants.get(ECORE)
    if target.is_symlink() or (previous and previous.artifact.parent != target):
        raise ValueError(f"Cannot replace a shared assembly or linked directory: {target}")
    if set(target.glob("*.opt.*.s")) != ({previous.artifact} if previous else set()):
        raise ValueError(f"Unexpected additional assembly under {target}")
    candidates = archives(implementation)
    for archive in candidates:
        snapshots[archive] = archive.read_bytes()
    for name in ("do", "SHA256"):
        snapshots[target / name] = read_optional(target / name)
    if previous:
        snapshots[previous.artifact] = previous.artifact.read_bytes()

    def trial(work, archive):
        return measure(ROOT, work, archive, model=model, architecture=ECORE,
                       repetitions=args.reps, calls=args.calls, audit=args.audit)

    winner, scores, _, check = select(implementation, seed, candidates, trial)
    if sha256(snapshots[winner]).hexdigest() != check["sha256"]:
        raise ValueError(f"Winner changed during selection: {winner}")
    for archive, row in scores.items():
        row.update(implementation=implementation.relative_to(ROOT).as_posix(), archive=archive.name)
        records[row["sha256"]] = row
    artifact = target / winner.name
    if previous and previous.artifact != artifact:
        # Only retire the old packaged copy. Its immutable opt/ archive stays intact.
        outputs[previous.artifact] = None
    if not previous or previous.artifact != artifact:
        if artifact.exists():
            raise ValueError(f"Unexpected file at the new selection path: {artifact}")
        snapshots[artifact] = None
    outputs[artifact] = snapshots[winner]
    outputs[target / "do"] = runner_source(implementation)
    outputs[target / "SHA256"] = manifest(winner)
    variants[ECORE] = PackagedAssembly(artifact, winner, check["sha256"], target / "do")
    return check["harness_sha256"]


def run(args):
    requested = targets(args.dir, args.recursive)
    if args.list:
        for path, (kind, _) in requested.items():
            print(f"{kind}\t{path.relative_to(ROOT)}")
        return 0

    if args.bench:
        # Keep both views of the selected assembly in sync after measurement.
        for _, children in list(requested.values()):
            for impl in children:
                if is_implementation(impl):
                    for name in ("README.md", "top/README.md"):
                        requested[impl / name] = classify(impl / name)
    snapshots = {path: read_optional(path) for path in requested}
    for path, (kind, children) in requested.items():
        if kind == "top":
            source = children[0] / "README.md"
            snapshots[source] = source.read_text()
            manifest = manifest_path(children[0])
            snapshots[manifest] = read_optional(manifest)
    snapshots.update({path: read_optional(path) for path in RECORDS.values()})
    if any(kind == "implementation" for kind, _ in requested.values()):
        # Do not quietly drop verification of a whole set of archive cells.
        snapshots[LEGACY_SCORES] = LEGACY_SCORES.read_text()
    records = {arch: read_records(snapshots[path], arch) for arch, path in RECORDS.items()}
    implementations = sorted({item for kind, children in requested.values()
                              if args.bench or kind != "aggregate" for item in children
                              if is_implementation(item)})
    packages = {implementation: packaged_assemblies(implementation) for implementation in implementations}
    harnesses = {package.runner.parent: harness_digest(package.runner.parent)
                 for variants in packages.values() for package in variants.values() if package.runner}
    originals = {impl: variants.copy() for impl, variants in packages.items()}
    expected_harnesses = harnesses.copy()
    outputs = {}
    if args.bench:
        architecture = args.cpu
        chosen = {}
        for implementation in implementations:
            package = packages[implementation].get(architecture)
            if args.select_ecore:
                if not implementation.is_relative_to(ROOT / GF):
                    raise ValueError("--select-ecore is for aarch64/gf/ packages with M4 support")
                if package is None:
                    package = packages[implementation].get("apple-m4-pcore")
            if package is None and architecture != PI5:
                continue
            if package is None or (package.runner is None and not args.select_ecore):
                raise ValueError(f"Missing {architecture} runner or selection: {implementation.relative_to(ROOT)}")
            chosen[implementation] = package.archive
        if not chosen:
            raise ValueError(f"No requested package has a {architecture} runner")
        skipped = len(implementations) - len(chosen)
        if skipped:
            print(f"Skipping {skipped} packages without a {architecture} runner", file=sys.stderr)
        with benchmark_session(architecture) as model:
            for implementation, selection in chosen.items():
                if args.select_ecore:
                    harnesses[implementation / "top" / architecture] = select_package(
                        implementation, selection, args, model, packages[implementation],
                        records[architecture], outputs, snapshots)
                    continue
                candidates = archives(implementation) if args.all_archives else [selection]
                if args.all_archives and architecture != PI5 and implementation.parent == ROOT / MULL:
                    candidates = mull_m4_candidates(implementation, candidates)
                for archive in candidates:
                    print(f"Benchmarking {archive.relative_to(ROOT)} on {architecture}", file=sys.stderr, flush=True)
                    result = measure(ROOT, implementation, archive, model=model, architecture=architecture,
                                     repetitions=args.reps, calls=args.calls, audit=args.audit)
                    if artifact_digest(archive) != result["sha256"]:
                        raise ValueError(f"Archive changed after measurement: {archive.relative_to(ROOT)}")
                    if harnesses[implementation / "top" / architecture] != result["harness_sha256"]:
                        raise ValueError(f"Benchmark harness changed during this run: {implementation.relative_to(ROOT)}")
                    result.update(implementation=implementation.relative_to(ROOT).as_posix(), archive=archive.name)
                    records[architecture][result["sha256"]] = result

    # Historical scores can repair non-selected archive cells, but must never
    # supply the selection, standalone workload or evidence for a new run.
    history = archive_scores(records, snapshots.get(LEGACY_SCORES))
    current_records = {
        arch: {key: row for key, row in entries.items()
               if row["harness_sha256"] == harnesses.get(ROOT / row["implementation"] / "top" / arch)}
        for arch, entries in records.items()
    }
    if args.bench:
        outputs[RECORDS[args.cpu]] = serialize_records(records[args.cpu], args.cpu)
    for path, (kind, children) in requested.items():
        source = path
        if kind == "top":
            source = children[0] / "README.md"
            outputs[manifest_path(children[0])] = package_manifest(path, packages[children[0]])
        outputs[path] = render(ROOT, path, kind, children, current_records, packages,
                               document=snapshots[source], history=history)
    changes = {path: content for path, content in outputs.items()
               if content != snapshots[path] or (path.name == "do" and not os.access(path, os.X_OK))}
    if args.write:
        publish(changes, snapshots, originals, expected_harnesses)
        for path in changes:
            print(f"Updated {path.relative_to(ROOT)}")
    else:
        for path, content in changes.items():
            relative = path.relative_to(ROOT)
            previous = snapshots[path]
            sys.stdout.writelines(difflib.unified_diff(
                (previous or "").splitlines(keepends=True), content.splitlines(keepends=True),
                fromfile=f"a/{relative}" if previous is not None else "/dev/null", tofile=f"b/{relative}",
            ))
    return int(args.check and bool(changes))


def main():
    if sys.argv[1:2] == ["--archive-bench"]:
        if len(sys.argv) != 3:
            sys.exit("Usage: make bench <hash>")
        try:
            return bench_archive(sys.argv[2])
        except (OSError, ValueError) as error:
            print(f"make bench: {error}", file=sys.stderr)
            return 1

    parser = argparse.ArgumentParser(prog="genReadme.sh", description=__doc__)
    parser.add_argument("-d", "--dir", action="append", metavar="PATH",
                        help="README.md path or its directory (default: all pilot READMEs)")
    parser.add_argument("--recursive", action="store_true", help="Include subordinate package READMEs")
    parser.add_argument("--list", action="store_true", help="List targets and their detected types")
    parser.add_argument("--bench", action="store_true",
                        help="Validate and measure locally.")
    parser.add_argument("--audit", action="store_true",
                        help="Also require the local tools/audit.py to pass before each benchmark (default: off)")
    parser.add_argument("--cpu", choices=tuple(ARCHITECTURE_LABELS),
                        help="Local benchmark target (default: cortex-a76 on Raspberry Pi 5)")
    parser.add_argument("--all-archives", action="store_true", help="Benchmark every eligible opt archive")
    parser.add_argument("--select-ecore", action="store_true",
                        help="Screen all aarch64/gf/ archives, recheck close E-core results and package the winner")
    parser.add_argument("--reps", type=int, help="Override the runner's sample count")
    parser.add_argument("--calls", type=int, help="Override calls per sample")
    actions = parser.add_mutually_exclusive_group()
    actions.add_argument("--write", action="store_true", help="Write the generated changes")
    actions.add_argument("--check", action="store_true", help="Exit 1 when generated content would change")
    args = parser.parse_args()
    if args.select_ecore:
        if not args.dir:
            parser.error("--select-ecore requires --dir for the target field package or subtree")
        if not args.bench or not args.write or args.cpu not in (None, "apple-m4-ecore"):
            parser.error("--select-ecore requires --bench --write and targets apple-m4-ecore only")
        args.cpu = "apple-m4-ecore"
        args.reps = args.reps if args.reps is not None else 51
        args.calls = args.calls if args.calls is not None else 65536
        os.environ.setdefault("RANDOM_CASES", "16384")
    if not args.bench and (args.audit or args.cpu or args.all_archives or args.reps is not None or args.calls is not None):
        parser.error("--audit, --cpu, --all-archives, --reps, and --calls require --bench")
    if args.cpu is None:
        args.cpu = PI5
    if args.list and (args.bench or args.write or args.check):
        parser.error("--list cannot be combined with measurement or publishing")
    if args.bench and args.check:
        parser.error("--check compares README content to saved measurements")
    try:
        return run(args)
    except (OSError, ValueError, RuntimeError) as error:
        print(f"genReadme.sh: {error}", file=sys.stderr)
        return 1


if __name__ == "__main__":
    # Restore the caller's stdin for standalone runners after parsing this heredoc.
    os.dup2(9, 0)
    os.close(9)
    sys.exit(main())
PYTHON
