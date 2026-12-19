"""Test and time one archived lazy Fp2 Montgomery kernel natively on Apple M4."""

import argparse
import hashlib
import os
from pathlib import Path
import platform
import re
from statistics import median
import subprocess
import sys
import tempfile
from typing import NamedTuple


SPEED = Path(__file__).with_suffix(".c")
CC = "/usr/bin/cc"
NATIVE_FLAGS = ["-arch", "arm64", "-mcpu=apple-m4", "-O3", "-std=c11", "-Wall",
                "-Wextra", "-Werror"]


def native_flags(core):
    return [*NATIVE_FLAGS, "-DM4_E_CORE"] if core == "ecore" else NATIVE_FLAGS


def packaged_sources(kernel):
    package = kernel / "top"
    common = package / "common"
    return common if (common / "test.c").is_file() else package


class PmuSample(NamedTuple):
    cycles: tuple[float, float, float]
    elapsed: tuple[float, float, float]
    instructions: int


def verify_image(executable, expected):
    """Check the final executable's section alignment, size and exact linked bytes."""
    listing = subprocess.check_output(["otool", "-l", executable], text=True)
    section = re.search(
        r"sectname __montmul\s+segname __TEXT\s+addr (0x\w+)\s+size (0x\w+)\s+offset (\d+)",
        listing,
    )
    if not section:
        raise ValueError(f"Missing kernel section in {executable}")
    address, size, offset = (int(value, 0) for value in section.groups())
    with executable.open("rb") as image:
        image.seek(offset)
        if address % 4096 or size != len(expected) or image.read(size) != expected:
            raise ValueError(f"Kernel image verification failed for {executable}")


def build(artifact, directory, *, package_dir=None, core="pcore"):
    artifact = artifact.resolve()
    if package_dir is None:
        kernel = artifact.parent.parent
        operation = kernel.parent.parent.name
        shapes = {"montmul": {"single", "batch4"}, "montsqr": {"single"}}
        if (artifact.parent.name != "opt" or kernel.name not in shapes.get(operation, ())
                or kernel.parent.name != "ulazy2p_ucano"):
            raise ValueError(f"Expected an archived ulazy2p_ucano Montgomery kernel: {artifact}")
        package_dir = packaged_sources(kernel)
    content = artifact.read_bytes()
    digest = hashlib.sha256(content).hexdigest()
    name = re.fullmatch(r"__\d+\.opt\.([0-9a-f]{16,64})\.s", artifact.name)
    if not name or len(name[1]) % 8 or not digest.startswith(name[1]):
        raise ValueError(f"Archive digest mismatch: {artifact}")
    code = "\n".join(line.partition("//")[0] for line in content.decode().splitlines())
    symbols = re.findall(r"^\s*\.global\s+(\w+)\s*$", code, re.MULTILINE)
    if len(symbols) != 1 or re.search(r"\b[wx]18\b", code, re.IGNORECASE):
        raise ValueError(f"Expected one entry point and no Darwin-reserved x18 use: {artifact}")
    symbol = symbols[0]

    # Resolve the original ELF relocations without relaxing any instruction.
    # A page-aligned Mach-O address preserves all resolved ADRP page differences.
    (directory / "layout.ld").write_text(
        "SECTIONS { . = 0; .kernel : { *(.text) *(.rodata) } }\n"
        f'ASSERT({symbol} == ADDR(.kernel), "entry is not at offset zero")\n'
    )
    subprocess.run([CC, "-target", "aarch64-linux-gnu", "-mcpu=apple-m4", "-c",
                    artifact, "-o", "code.o"], cwd=directory, check=True)
    subprocess.run(["ld.lld", "-m", "aarch64elf", "--no-relax", "-T", "layout.ld",
                    "-e", symbol, "code.o", "-o", "linked.elf"], cwd=directory, check=True)
    subprocess.run(["llvm-objcopy", "--only-section=.kernel", "-O", "binary",
                    "linked.elf", "kernel.bin"], cwd=directory, check=True)
    (directory / "entry.s").write_text(
        ".section __TEXT,__montmul,regular,pure_instructions\n.p2align 12\n"
        f".globl _{symbol}\n_{symbol}:\n" + '.incbin "kernel.bin"\n'
    )
    subprocess.run([CC, "-arch", "arm64", "-c", "entry.s", "-o", "entry.o"],
                   cwd=directory, check=True)
    expected = (directory / "kernel.bin").read_bytes()
    for source, name in [(package_dir / "test.c", "test"), (SPEED, "speed")]:
        subprocess.run([CC, *native_flags(core), "-I", package_dir, f"-DM4_TARGET={symbol}",
                        source, "entry.o", "-o", name], cwd=directory, check=True)
        verify_image(directory / name, expected)
    return digest


def build_matched(images, reference, directory, *, package_dir=None, core="pcore"):
    """Link the same tested images into one executable, each at a 4 KiB boundary."""
    if package_dir is None:
        package_dir = packaged_sources(reference.parent.parent)
    field_header = (package_dir / "field.h").read_text()
    unary = bool(re.search(r"^\s*#define\s+SQUARE\s+", field_header, re.MULTILINE))
    operands = "uint64_t *, const uint64_t *"
    if not unary:
        operands += ", const uint64_t *"
    declarations = []
    entries = []
    assembly = [".section __TEXT,__montmul,regular,pure_instructions"]
    expected = bytearray()
    for number, (artifact, blob) in enumerate(images.items()):
        name = f"m4_variant_{number}"
        digest = artifact.name.split(".")[-2]
        declarations.append(f"extern void {name}({operands});")
        entries.append(f'    {{"{digest}", {name}}},')
        # Temporary filenames are generated locally and contain only the archive digest.
        local_name = digest + ".bin"
        data = blob.read_bytes()
        (directory / local_name).write_bytes(data)
        assembly.extend([".p2align 12,0", f".globl _{name}", f"_{name}:", f'.incbin "{local_name}"'])
        expected.extend(bytes(-len(expected) % 4096))
        expected.extend(data)
    reference_index = list(images).index(reference)
    (directory / "m4_entries.h").write_text("\n".join([
        *declarations, f"enum {{ REFERENCE_INDEX = {reference_index} }};",
        "static const struct { const char *hash; kernel_function function; } entries[] = {",
        *entries, "};", "",
    ]))
    (directory / "entries.s").write_text("\n".join(assembly) + "\n")
    subprocess.run([CC, *native_flags(core), "-I", package_dir, "-I", ".",
                    "-DM4_MATCHED", SPEED, "entries.s", "-o", "matched"],
                   cwd=directory, check=True)
    executable = directory / "matched"
    verify_image(executable, expected)
    return executable


def require_rounds(rows, env):
    rounds = set(range(int(env["REPS"])))
    if not rows or any(set(samples) != rounds for samples in rows.values()):
        raise ValueError("Incomplete paired comparison")


def pmu_samples(executable, env):
    """Read complete PMU brackets, including the elapsed-time controls."""
    output = subprocess.check_output([executable], text=True, env=env)
    rows = {}
    rejected = None
    for line in output.splitlines():
        if line.startswith("pmu-sample "):
            _, index, digest, *fields = line.split()
            c0, c1, c2, n0, n1, n2 = map(float, fields[:-1])
            sample = PmuSample((c0, c1, c2), (n0, n1, n2), int(fields[-1]))
            samples = rows.setdefault(digest, {})
            if int(index) in samples or min(sample.cycles) <= 0 or sample.instructions <= 0:
                raise ValueError(f"Invalid PMU bracket for {digest} in round {index}")
            samples[int(index)] = sample
        elif line.startswith("rejected-intervals="):
            rejected = int(line.split("=", 1)[1])
    require_rounds(rows, env)
    if rejected is None:
        raise ValueError("Missing PMU interval counts")
    return rows, rejected


def matched_samples(executable, env):
    raw, _ = pmu_samples(executable, env)
    calls = int(env["CALLS"])
    rows = {}
    control_costs = []
    for digest, samples in raw.items():
        rows[digest] = {}
        for index, sample in samples.items():
            first, candidate, last = sample.cycles
            control = (first + last) / 2
            control_costs.append(control)
            rows[digest][index] = (candidate / control, sample.elapsed[1],
                                   sample.instructions / calls)
    return median(control_costs), rows


def validate(artifact, directory, *, standalone=None, core="pcore"):
    package_dir = SPEED.parent if standalone else None
    digest = build(artifact, directory, package_dir=package_dir, core=core)
    print(f"{artifact.name} SHA-256 {digest}", flush=True)
    shape = standalone or artifact.parent.parent.name
    random_cases = "500000" if shape == "batch4" else "2000000"
    subprocess.run([directory / "test"], env={"RANDOM_CASES": random_cases, **os.environ},
                   check=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("artifact", type=Path)
    parser.add_argument("--core", choices=("pcore", "ecore"), default="pcore",
                        help="Measure the performance or efficiency core.")
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--compare-all", action="store_true",
                      help="Compare every archive in the same opt/ directory with this reference.")
    mode.add_argument("--standalone", choices=("single", "batch4"),
                      help="Use the test.c and field.h in the package's common/ directory.")
    args = parser.parse_args()
    if (platform.system(), platform.machine()) != ("Darwin", "arm64"):
        parser.error("Run this on the native arm64 macOS host.")
    with tempfile.TemporaryDirectory(prefix="montmul-m4-") as tmp:
        build_dir = Path(tmp)
        reference = args.artifact.resolve()
        if not args.compare_all:
            validate(reference, build_dir, standalone=args.standalone, core=args.core)
            subprocess.run([build_dir / "speed"], check=True)
            return
        images = {}
        errors = []
        for artifact in sorted(reference.parent.glob("*.opt.*.s")):
            work = build_dir / artifact.stem
            work.mkdir()
            try:
                validate(artifact, work, core=args.core)
            except (subprocess.CalledProcessError, ValueError) as exc:
                print(f"{artifact.name}: {exc}", file=sys.stderr)
                errors.append(artifact)
                continue
            images[artifact] = work / "kernel.bin"
        if reference not in images:
            raise SystemExit(f"The reference must pass native validation: {reference}")
        executable = build_matched(images, reference, build_dir, core=args.core)
        env = {"REPS": "51", "CALLS": "50000", **os.environ}
        control, rows = matched_samples(executable, env)
        archives = {path.name.split(".")[-2]: path.name for path in images}
        if set(rows) != set(archives):
            raise ValueError("Missing archive in the paired measurements")
        print(f"Reference {reference.name}, pooled control PMU cycles/call={control:.6f}")
        print(f"{'archive':32} {'matched PMU cycles/call':>23} {'ns/call':>11} {'insns/call':>11}")
        summaries = []
        for digest, samples in rows.items():
            ratio, ns, extra = map(median, zip(*samples.values()))
            summaries.append((ratio * control, archives[digest], ns, extra))
        for score, name, ns, extra in sorted(summaries):
            print(f"{name:32} {score:23.6f} {ns:11.6f} {extra:11.6f}")
        if errors:
            raise SystemExit(f"{len(errors)} archives failed native build or validation.")


if __name__ == "__main__":
    main()
