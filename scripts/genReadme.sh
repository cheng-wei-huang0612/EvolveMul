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


# Archive discovery and Pi 5 measurements

ARCHIVE_NAME = re.compile(r"__(\d+)\.opt\.([0-9a-f]{16,64})\.s")
RUNNER_DEFAULT = re.compile(
    r'^[ \t]*artifact=(?:"\$runner_dir/(?P<fixed>[^"$`\\\r\n]+)"'
    r'|\$\{1:-"\$runner_dir/(?P<optional>[^"$`\\\r\n]+)"\})[ \t]*$',
    re.MULTILINE,
)
RUNNER_DIRECTORY = Path("top/cortex-a76")
LOCK = Path("/tmp/evolvemul-wide-pi5.lock")
HARDWARE_BACKEND = "backend=Linux perf_event_open PERF_COUNT_HW_CPU_CYCLES user-only pinned unscaled"
TIMING = (
    r"hardware_cycles/call min=(\d+\.\d+) median=(\d+\.\d+) "
    r"p90=(\d+\.\d+) ns/call=(\d+\.\d+) reps=(\d+) calls=(\d+)"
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


def _packaged_assembly(implementation: Path, directory: Path) -> PackagedAssembly | None:
    copies = [path for path in directory.glob("*.opt.*.s")
              if path.is_file() and ARCHIVE_NAME.fullmatch(path.name)]
    runner = directory / "do"
    if not runner.is_file():
        runner = None
    if not copies and runner is None:
        return None

    package = (implementation / "top").resolve()
    defaults = []
    if runner is not None:
        if not runner.resolve().is_relative_to(package):
            raise ValueError(f"Standalone runner is outside its top directory: {runner}")
        defaults = [match["fixed"] or match["optional"]
                    for match in RUNNER_DEFAULT.finditer(runner.read_text())]
    if len(defaults) > 1 or (not defaults and len(copies) != 1):
        raise ValueError(f"Expected one selected assembly under {directory}")
    artifact = directory / defaults[0] if defaults else copies[0]
    parent = artifact.parent.resolve()
    if not parent.is_relative_to(package) or not artifact.resolve().is_relative_to(package):
        raise ValueError(f"Standalone assembly is outside its top directory: {artifact}")
    artifact = implementation / "top" / parent.relative_to(package) / artifact.name
    if not artifact.is_file():
        raise ValueError(f"Missing selected standalone assembly: {artifact}")

    archive = implementation / "opt" / artifact.name
    digest = artifact_digest(artifact)
    if not archive.is_file() or digest != artifact_digest(archive):
        raise ValueError(f"Standalone assembly does not match opt/{artifact.name}: {implementation}")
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
    # The standalone Valgrind executable is built separately by top/do.
    sources.extend(path for directory in (runner_dir, package / "common")
                   for path in directory.rglob("*")
                   if path.is_file() and path.suffix.lower() in {".c", ".h", ".inc", ".s"}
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


def one(pattern: str, output: str, description: str) -> tuple[str, ...]:
    matches = list(re.finditer(pattern, output, re.MULTILINE))
    if len(matches) != 1:
        raise RuntimeError(f"Expected one {description} in the standalone benchmark output")
    return matches[0].groups()


def parse_output(output: str, filename: str, digest: str, cpu: int,
                 repetitions: int | None, calls: int | None) -> dict:
    reported_digest, = one(r"^([0-9a-f]{64}) [ *].*$", output, "archive digest")
    reported_file, = one(r"^artifact=(\S+) workload=.*$", output, "timed artifact")
    reported_cpu, = one(r"^CPU=(\d+)$", output, "pinned CPU")
    if (reported_digest, reported_file, int(reported_cpu)) != (digest, filename, cpu):
        raise RuntimeError("The standalone runner measured an unexpected archive or CPU")
    cases, = one(r"^PASS ([1-9]\d*) (?:cases|calls|batches|squares)\b.*$", output, "correctness case count")
    if HARDWARE_BACKEND not in output.splitlines():
        raise RuntimeError("The standalone runner requires pinned hardware cycles via perf_event_open")
    minimum, median, p90, ns, reps, count = one(
        rf"^candidate {TIMING}$", output, "candidate hardware cycle report"
    )
    _, empty_median, _, _, empty_reps, empty_calls = one(
        rf"^empty {TIMING}$", output, "empty-call hardware cycle report"
    )
    if ((reps, count) != (empty_reps, empty_calls)
            or repetitions is not None and int(reps) != repetitions
            or calls is not None and int(count) != calls):
        raise RuntimeError("The standalone runner reported an unexpected benchmark workload")
    minimum, median, p90 = map(float, (minimum, median, p90))
    if not 0 < minimum <= median <= p90:
        raise RuntimeError("The standalone runner reported invalid hardware cycle statistics")
    return {
        "sha256": digest, "cpu": cpu, "backend": "perf_event_open",
        "min_cycles": minimum, "median_cycles": median, "p90_cycles": p90,
        "median_ns": float(ns), "empty_median_cycles": float(empty_median),
        "repetitions": int(reps), "calls": int(count), "correctness_cases": int(cases),
    }


@contextmanager
def benchmark_lock():
    with LOCK.open("a") as lock:
        try:
            fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
        except BlockingIOError:
            print("Waiting for the shared Pi 5 benchmark lock", file=sys.stderr, flush=True)
            fcntl.flock(lock, fcntl.LOCK_EX)
        yield


@contextmanager
def benchmark_session():
    if platform.system() != "Linux" or platform.machine() != "aarch64":
        raise RuntimeError("Run native benchmark mode on Raspberry Pi 5 with 64-bit Linux")
    model_path = Path("/proc/device-tree/model")
    model = model_path.read_bytes().rstrip(b"\0").decode() if model_path.is_file() else ""
    if not model.startswith("Raspberry Pi 5"):
        raise RuntimeError("Run native benchmark mode on Raspberry Pi 5")
    with benchmark_lock():
        yield model


def measure(root: Path, implementation: Path, archive: Path, *, model: str,
            repetitions: int | None, calls: int | None) -> dict:
    if archive.parent != implementation / "opt" or not archive.is_file():
        raise ValueError(f"Expected a file in {implementation / 'opt'}: {archive}")

    environment = {**os.environ, "LC_ALL": "C", "TEST_ONLY": "0"}
    for name, override in (("REPS", repetitions), ("CALLS", calls), ("CPU", None),
                           ("RANDOM_CASES", None)):
        if override is not None:
            environment[name] = str(override)
        if name in environment and not re.fullmatch(r"[0-9]+", environment[name]):
            raise ValueError(f"{name} must be a nonnegative integer")
    cpu = int(environment.setdefault("CPU", "1"))
    if cpu not in os.sched_getaffinity(0):
        raise ValueError(f"CPU {cpu} is unavailable")

    runner_dir = implementation / RUNNER_DIRECTORY
    runner = runner_dir / "do"
    if not runner.is_file():
        raise ValueError(f"Missing Cortex-A76 standalone benchmark runner: {runner}")
    digest = artifact_digest(archive)
    default = _packaged_assembly(implementation, runner_dir)
    uses_package = default is not None and default.archive == archive
    if uses_package and default.sha256 != digest:
        raise ValueError(f"Standalone assembly does not match {archive}")
    harness = harness_digest(runner_dir)
    audit = root / "tools" / "audit.py"
    compiler = environment.get("CC", "").split() or ["cc"]
    frequency_dir = Path(f"/sys/devices/system/cpu/cpu{cpu}/cpufreq")
    governor_path = frequency_dir / "scaling_governor"
    frequency_path = frequency_dir / "scaling_cur_freq"
    with TemporaryDirectory(prefix="evolvemul-genreadme-") as directory:
        snapshot = Path(directory) / archive.name
        snapshot.write_bytes(archive.read_bytes())
        if artifact_digest(snapshot) != digest:
            raise RuntimeError(f"The archive changed while preparing the benchmark: {archive}")
        if audit.is_file():
            audit_output = checked([sys.executable, "-B", str(audit), str(snapshot)], cwd=root, env=environment)
            if f"sha256={digest}" not in audit_output:
                raise RuntimeError(f"The static audit did not report the expected archive digest: {archive}")
        compiler_id = checked([*compiler, "--version"], env=environment).splitlines()[0]
        command = ["/bin/sh", str(runner)]
        if not uses_package:
            command.append(str(snapshot))

        governor = governor_path.read_text().strip() if governor_path.is_file() else "unknown"
        frequency_khz = int(frequency_path.read_text().strip()) if frequency_path.is_file() else None
        output = checked(command, cwd=runner_dir, env=environment)
        result = parse_output(output, archive.name, digest, cpu,
                              int(environment["REPS"]) if "REPS" in environment else None,
                              int(environment["CALLS"]) if "CALLS" in environment else None)

    if artifact_digest(archive) != digest or (uses_package and artifact_digest(default.artifact) != digest):
        raise RuntimeError(f"The archive changed during the benchmark: {archive}")
    if harness_digest(runner_dir) != harness:
        raise RuntimeError(f"The standalone harness changed during the benchmark: {runner_dir}")
    return {
        **result, "platform": model, "core": "Cortex-A76", "kernel": platform.release(),
        "governor": governor, "frequency_khz": frequency_khz,
        "harness_sha256": harness,
        "compiler": compiler_id, "cpu_flags": environment.get("CPU_FLAGS") or "-mcpu=cortex-a76",
        "measured_at": datetime.now(timezone.utc).isoformat(timespec="seconds"),
    }


# Single-archive benchmarking for the implementation Makefiles

M4_POLICIES = {"pcore": ["-l", "0", "-t", "0"], "ecore": ["-c", "background"]}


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

ARCHIVE_HEADING = "## Archived assembly cycle counts"
LATEST_COLUMN = "Latest Cortex-A76 median cycles/call"
ARCHITECTURE_LABELS = {
    "cortex-a76": "Cortex-A76",
    "apple-m4-pcore": "Apple M4 P-core",
    "apple-m4-ecore": "Apple M4 E-core",
}
ARCHIVE_CELL = re.compile(
    r"^\[[^\]]+\]\(opt/(?P<name>[^)/]+\.s)\)|^`(?P<removed>[^`]+\.s)` \(removed archive\)"
)
CYCLE_LINK = re.compile(r"\[(\d[\d,]*(?:\.\d+)?)\]\([^)]+\)")
TOP_HEADINGS = ("ABI", "Selected assembly", "Run", "Verification and benchmarks")


def markdown_table(headers, rows):
    separators = ["---:" if header.endswith(("/call", "cases")) else "---" for header in headers]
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


def archive_columns(packages):
    columns = {}
    for architecture in dict.fromkeys((*ARCHITECTURE_LABELS, *packages)):
        if architecture in packages:
            label = ARCHITECTURE_LABELS.get(architecture, architecture)
            counter = "PMU" if architecture.startswith("apple-m4-") else "hardware"
            columns[architecture] = f"{label} {counter} cycles/call"
    return columns


def selected_m4_measurements(document, packages):
    summary = table_in_section(document, r"## Fastest measured assembly")
    if summary is None:
        return {}
    by_label = {ARCHITECTURE_LABELS[name]: name for name in ("apple-m4-pcore", "apple-m4-ecore")}
    measurements = {}
    for row in table_rows(summary[0])[2:]:
        if len(row) != 3 or row[0] not in by_label:
            continue
        architecture = by_label[row[0]]
        package = packages.get(architecture)
        artifact = ARCHIVE_CELL.match(row[1])
        if package and artifact and artifact["name"] == package.archive.name:
            measurements[architecture] = CYCLE_LINK.sub(r"\1", row[2]).strip("*")
    return measurements


def render_implementation(root, readme, document, implementation, records, selection, packages):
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
                          if header.endswith((" hardware cycles/call", " PMU cycles/call"))
                          and header not in columns.values()}
    discarded = {LATEST_COLUMN} | (historical_columns - measured)
    retained = [index for index, header in enumerate(original_headers) if header not in discarded]
    headers = [original_headers[index] for index in retained]
    headers.extend(column for column in columns.values() if column not in headers)
    column_index = {architecture: headers.index(column) for architecture, column in columns.items()}
    selected_m4 = selected_m4_measurements(document, packages)
    archived_rows = {}
    extra_rows = []
    for original_row in parsed[2:]:
        row = [original_row[index] if index < len(original_row) else "—" for index in retained]
        row[1:] = [CYCLE_LINK.sub(r"\1", cell) for cell in row[1:]]
        artifact = ARCHIVE_CELL.match(row[0])
        if artifact:
            name = artifact["name"] or artifact["removed"]
            if name in archived_rows:
                raise ValueError(f"Duplicate archived assembly row for {name} in {readme}")
            archived_rows[name] = (row, artifact)
        else:
            extra_rows.append(row)

    by_name = {archive.name: archive for archive in archives(implementation)}
    inline_selection = not re.search(r"(?m)^## (?:Fastest measured|Selected) assembly$", document)
    # Keep the existing row order and archive annotations.
    rows = []
    for name in dict.fromkeys((*archived_rows, *by_name)):
        archive = by_name.get(name)
        existing = archived_rows.get(name)
        if existing is None:
            row = [relative_link(archive, readme)]
        else:
            row, artifact = existing
            if archive is None and artifact["name"]:
                row[0] = f"`{name}` (removed archive)" + row[0][artifact.end():]
            elif archive is not None and artifact["removed"]:
                row[0] = relative_link(archive, readme) + row[0][artifact.end():]
        if inline_selection:
            row[0] = row[0].removesuffix(" (selected)")
            if archive is not None and archive == selection:
                row[0] += " (selected)"
        row.extend(["—"] * (len(headers) - len(row)))
        if archive is not None and "cortex-a76" in column_index:
            record = matching_record(root, implementation, archive, records)
            if record is not None:
                row[column_index["cortex-a76"]] = format_cycles(record["median_cycles"])
        for architecture, cycles in selected_m4.items():
            index = column_index[architecture]
            if archive == packages[architecture].archive and row[index] == "—":
                row[index] = cycles
        rows.append(row)
    for row in extra_rows:
        rows.append(row + ["—"] * (len(headers) - len(row)))

    table = markdown_table(headers, rows)
    if parsed and headers == original_headers and parsed[2:] == rows:
        table = "\n".join(line for line in source.splitlines() if line.startswith("| "))

    if block:
        heading = f"{ARCHIVE_HEADING}\n\n" if ARCHIVE_HEADING in source else ""
        return replace_block(document, key, heading + table)
    return replace_section_table(document, ARCHIVE_HEADING, table)


def measurement_settings(record):
    repetitions = format_count(record["repetitions"])
    calls = format_count(record["calls"])
    return f"CPU {record['cpu']}, {repetitions} samples of {calls} calls"


def top_assembly_table(readme, packages):
    rows = []
    for architecture, package in packages.items():
        runner = relative_link(package.runner, readme, f"`{architecture}/do`") if package.runner else "—"
        rows.append([
            f"`{architecture}`", runner, relative_link(package.artifact, readme), f"`{package.sha256}`",
        ])
    return markdown_table(["Architecture", "Runner", "Selected assembly", "Full SHA-256"], rows)


def render_top(root, readme, document, implementation, records, archive, packages):
    headings = tuple(re.findall(r"(?m)^## (.+)$", document))
    if headings != TOP_HEADINGS:
        raise ValueError(f"{readme.relative_to(root)} must use these sections in order: {', '.join(TOP_HEADINGS)}")
    document = replace_section_table(document, "## Selected assembly", top_assembly_table(readme, packages))

    key = "selected-benchmark"
    record = matching_record(root, implementation, archive, records) if archive else None
    if record is None:
        return replace_block(document, key, "")
    table = markdown_table(
        ["Min hardware cycles/call", "Median hardware cycles/call", "p90 hardware cycles/call", "Correctness cases"],
        [[format_cycles(record[metric]) for metric in ("min_cycles", "median_cycles", "p90_cycles")]
         + [format_count(record["correctness_cases"])]],
    )
    description = (
        f"Standalone hardware cycle measurements on Pi 5 Cortex-A76, {measurement_settings(record)}.\n"
        f"Assembly SHA-256 `{record['sha256']}`."
    )
    return replace_block(document, key, f"### Latest package benchmark\n\n{description}\n\n{table}")


def render(root, readme, kind, implementations, records, selected, packages, *, document):
    if kind == "aggregate":
        return render_group(readme, document, implementations)
    implementation, = implementations
    selection = selected.get(implementation)
    if kind == "implementation":
        return render_implementation(root, readme, document, implementation, records, selection, packages[implementation])
    if kind == "top":
        return render_top(root, readme, document, implementation, records, selection, packages[implementation])
    raise ValueError(f"Unsupported README kind: {kind}")


# README targets and publishing

ROOT = Path(sys.argv.pop(1)).resolve().parent
FIELD = ROOT / "gf/2p255m19"
PILOT = (ROOT / "mull/256bits", ROOT / "mull/512bits", FIELD, ROOT / "gf/3t2p324m1/fp2")
RECORDS = ROOT / "docs/benchmarks/gen-readme-pi5.csv"
FIELDS = (
    "implementation", "archive", "sha256", "cpu", "min_cycles", "median_cycles",
    "p90_cycles", "repetitions", "calls", "correctness_cases", "measured_at",
    "harness_sha256", "platform", "core", "kernel", "compiler", "cpu_flags",
    "governor", "frequency_khz", "backend", "median_ns", "empty_median_cycles",
)


def is_implementation(directory):
    return all((directory / folder).is_dir() for folder in ("sym", "opt", "top"))


def implementation_directories(directory):
    implementations = []
    for name, children, _ in os.walk(directory):
        path = Path(name)
        if is_implementation(path):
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
    return path.resolve()


def resolve_readme(argument):
    path = resolve_path(argument)
    if path.is_dir():
        path = (path / "README.md").resolve()
    if not path.is_relative_to(ROOT) or path.name != "README.md" or not path.is_file():
        raise ValueError(f"Expected an existing README.md or its directory within {ROOT}: {argument}")
    return path


def targets(arguments, recursive):
    descend = recursive or not arguments
    result = {}
    for argument in arguments or PILOT:
        path = resolve_path(argument)
        if (descend and path.is_dir() and path.is_relative_to(ROOT)
                and (path == ROOT or not (path / "README.md").is_file())):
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
            for filename in ("README.md", "top/README.md"):
                readme = resolve_readme(implementation / filename)
                result[readme] = classify(readme)
            for group in implementation.parents:
                group_readme = group / "README.md"
                if group != ROOT and group.is_relative_to(directory) and group_readme.is_file():
                    if group_readme not in result:
                        result[group_readme] = classify(group_readme)
    return result


def read_records(content):
    if content is None:
        return {}
    reader = csv.DictReader(io.StringIO(content))
    if tuple(reader.fieldnames or ()) != FIELDS:
        raise ValueError(f"Unexpected benchmark record columns in {RECORDS}")
    records = {}
    for entry in reader:
        try:
            if None in entry or any(entry[field] is None for field in FIELDS):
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
                entry[field] = int(entry[field])
                if entry[field] < (0 if field == "cpu" else 1):
                    raise ValueError("Invalid CPU or workload")
            if entry["backend"] != "perf_event_open" or entry["core"] != "Cortex-A76":
                raise ValueError("Unexpected benchmark backend or CPU core")
        except ValueError as error:
            raise ValueError(f"Invalid measurement at line {reader.line_num} in {RECORDS}: {error}") from error
        digest = entry["sha256"]
        if digest in records:
            raise ValueError(f"Duplicate assembly digest in {RECORDS}: {digest}")
        records[digest] = entry
    return records


def serialize_records(records):
    output = io.StringIO()
    writer = csv.DictWriter(output, fieldnames=FIELDS, extrasaction="ignore", lineterminator="\n")
    writer.writeheader()
    writer.writerows(sorted(records.values(), key=lambda row: (row["implementation"], row["archive"])))
    return output.getvalue()


def read_optional(path):
    return path.read_text() if path.exists() else None


def publish(changes, snapshots, packages, harnesses):
    directory = os.open(ROOT, os.O_RDONLY)
    staged = {}
    try:
        fcntl.flock(directory, fcntl.LOCK_EX)
        for path, previous in snapshots.items():
            if read_optional(path) != previous:
                raise ValueError(f"Changed during this run: {path.relative_to(ROOT)}")
        for implementation, previous in packages.items():
            if packaged_assemblies(implementation) != previous:
                raise ValueError(f"Packaged assembly changed during this run: {implementation.relative_to(ROOT)}")
        for implementation, previous in harnesses.items():
            if harness_digest(implementation / RUNNER_DIRECTORY) != previous:
                raise ValueError(f"Benchmark harness changed during this run: {implementation.relative_to(ROOT)}")
        for path, content in changes.items():
            mode = stat.S_IMODE(path.stat().st_mode) if path.exists() else 0o644
            with NamedTemporaryFile(mode="w", dir=path.parent, delete=False) as stream:
                staged[path] = Path(stream.name)
                stream.write(content)
                os.fchmod(stream.fileno(), mode)
        for path, temporary in staged.items():
            os.replace(temporary, path)
    finally:
        for temporary in staged.values():
            temporary.unlink(missing_ok=True)
        os.close(directory)


def run(args):
    requested = targets(args.dir, args.recursive)
    if args.list:
        for path, (kind, _) in requested.items():
            print(f"{kind}\t{path.relative_to(ROOT)}")
        return 0

    snapshots = {path: read_optional(path) for path in requested}
    snapshots[RECORDS] = read_optional(RECORDS)
    records = read_records(snapshots[RECORDS])
    implementations = sorted({item for kind, children in requested.values()
                              if args.bench or kind != "aggregate" for item in children})
    packages = {implementation: packaged_assemblies(implementation) for implementation in implementations}
    chosen = {implementation: variants[RUNNER_DIRECTORY.name].archive
              for implementation, variants in packages.items() if RUNNER_DIRECTORY.name in variants}
    harnesses = {implementation: harness_digest(implementation / RUNNER_DIRECTORY)
                 for implementation in implementations if (implementation / RUNNER_DIRECTORY / "do").is_file()}
    if args.bench:
        for implementation in implementations:
            if implementation not in chosen or implementation not in harnesses:
                raise ValueError(f"Missing Cortex-A76 benchmark runner or selection: {implementation.relative_to(ROOT)}")
        with benchmark_session() as model:
            for implementation in implementations:
                candidates = archives(implementation) if args.all_archives else [chosen[implementation]]
                for archive in candidates:
                    print(f"Benchmarking {archive.relative_to(ROOT)}", file=sys.stderr, flush=True)
                    result = measure(ROOT, implementation, archive, model=model,
                                     repetitions=args.reps, calls=args.calls)
                    if artifact_digest(archive) != result["sha256"]:
                        raise ValueError(f"Archive changed after measurement: {archive.relative_to(ROOT)}")
                    if harnesses[implementation] != result["harness_sha256"]:
                        raise ValueError(f"Benchmark harness changed during this run: {implementation.relative_to(ROOT)}")
                    result.update(implementation=implementation.relative_to(ROOT).as_posix(), archive=archive.name)
                    records[result["sha256"]] = result

    current_harnesses = {path.relative_to(ROOT).as_posix(): digest for path, digest in harnesses.items()}
    current_records = {key: record for key, record in records.items()
                       if record["harness_sha256"] == current_harnesses.get(record["implementation"])}
    outputs = {}
    if args.bench:
        outputs[RECORDS] = serialize_records(records)
    for path, (kind, children) in requested.items():
        outputs[path] = render(ROOT, path, kind, children, current_records, chosen, packages, document=snapshots[path])
    changes = {path: content for path, content in outputs.items() if content != snapshots[path]}
    if args.write:
        publish(changes, snapshots, packages, harnesses)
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
    parser.add_argument("--bench", action="store_true", help="Validate and measure on native Pi 5")
    parser.add_argument("--all-archives", action="store_true", help="Benchmark every opt archive")
    parser.add_argument("--reps", type=int, help="Override the runner's sample count")
    parser.add_argument("--calls", type=int, help="Override calls per sample")
    actions = parser.add_mutually_exclusive_group()
    actions.add_argument("--write", action="store_true", help="Write the generated changes")
    actions.add_argument("--check", action="store_true", help="Exit 1 when generated content would change")
    args = parser.parse_args()
    if not args.bench and (args.all_archives or args.reps is not None or args.calls is not None):
        parser.error("--all-archives, --reps, and --calls require --bench")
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
