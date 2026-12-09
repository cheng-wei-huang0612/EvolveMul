"""Validate an exact AArch64 ELF archive and optionally time it on Apple M4."""

import argparse
import hashlib
import os
from pathlib import Path
import platform
import re
import subprocess
import tempfile


CC = "/usr/bin/cc"
NATIVE_FLAGS = ["-arch", "arm64", "-mcpu=apple-m4", "-O3", "-std=c11", "-Wall",
                "-Wextra", "-Werror"]


def native_flags(core):
    return [*NATIVE_FLAGS, "-DM4_E_CORE"] if core == "ecore" else NATIVE_FLAGS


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


def prepare_kernel(artifact, directory):
    """Assemble the archive and retain the resolved instruction bytes."""
    artifact = artifact.resolve()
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
    return digest, symbol, expected


def build_test(package, directory, expected, core):
    executable = directory / "test"
    subprocess.run([CC, *native_flags(core), "-DM4_VALIDATE_CORE", package / "test.c",
                    "entry.o", "-o", executable], cwd=directory, check=True)
    verify_image(executable, expected)
    return executable


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("artifact", type=Path)
    parser.add_argument("--core", choices=("pcore", "ecore"), default="pcore")
    parser.add_argument("--benchmark", action="store_true")
    args = parser.parse_args()
    if (platform.system(), platform.machine()) != ("Darwin", "arm64"):
        parser.error("Run this on the native arm64 macOS host.")

    package = Path(__file__).resolve().parent
    with tempfile.TemporaryDirectory(prefix="fp2-m4-test-") as tmp:
        directory = Path(tmp)
        digest, symbol, expected = prepare_kernel(args.artifact, directory)
        test = build_test(package, directory, expected, args.core)
        print(f"{args.artifact.name} SHA-256 {digest}", flush=True)
        env = {"RANDOM_CASES": "2000000", **os.environ}
        for _ in range(4):
            result = subprocess.run([test], env=env, check=False)
            if result.returncode != 75:
                result.check_returncode()
                break
        else:
            raise SystemExit(f"Apple M4 {args.core} validation could not complete without migration")

        if args.benchmark:
            speed = directory / "speed"
            subprocess.run([CC, *native_flags(args.core), f"-DM4_TARGET={symbol}",
                            package / "benchmark_m4.c", "entry.o", "-o", speed],
                           cwd=directory, check=True)
            verify_image(speed, expected)
            calls = "32768" if args.core == "pcore" else "65536"
            env = {"REPS": "51", "CALLS": calls, "FEEDBACK": "0", **os.environ}
            subprocess.run([speed], env=env, check=True)


if __name__ == "__main__":
    main()
