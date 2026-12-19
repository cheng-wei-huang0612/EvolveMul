"""Test and time a full-width AArch64 archive on native Apple M4 macOS."""

import argparse
import hashlib
import os
from pathlib import Path
import platform
import re
import subprocess
import sys
import tempfile


CC = "/usr/bin/cc"
FLAGS = ["-arch", "arm64", "-mcpu=apple-m4", "-O3", "-std=c11", "-Wall", "-Wextra", "-Werror"]
POLICY = {"pcore": ["-l", "0", "-t", "0"], "ecore": ["-c", "background"]}
CALLS = {
    256: 65536, 512: 65536, 768: 32768, 1024: 32768, 2048: 16384, 4096: 4096,
    6144: 2048, 8192: 2048, 12288: 1024, 16384: 1024, 24576: 512, 32768: 512,
    65536: 256, 131072: 256,
}


def run(command, build):
    subprocess.run(command, cwd=build, check=True)


def verify_image(executable, expected):
    """Compare linked bytes and ensure the original ADRP page offsets still apply."""
    listing = subprocess.check_output(["otool", "-l", executable], text=True)
    section = re.search(
        r"sectname __mull\s+segname __TEXT\s+addr (0x\w+)\s+size (0x\w+)\s+offset (\d+)",
        listing,
    )
    if not section:
        raise ValueError(f"Missing kernel section in {executable}")
    address, size, offset = (int(value, 0) for value in section.groups())
    with executable.open("rb") as image:
        image.seek(offset)
        if address % 4096 or size != len(expected) or image.read(size) != expected:
            raise ValueError(f"Kernel image verification failed for {executable}")


def check_registers(code):
    """Check only the multiplication kernel, before linking it into an executable."""
    if re.search(rb"\b[wx]18\b", code, re.I):
        raise ValueError("Register x18 is reserved on Apple platforms")
    if re.search(rb"\b(?:[wx]29|fp)\b", code, re.I):
        raise ValueError("Apple M4 kernels must leave the frame pointer x29 (w29, fp) unused")


def prepare_kernel(artifact, build, bits, pinned):
    content = artifact.read_bytes()
    digest = hashlib.sha256(content).hexdigest()
    name = re.fullmatch(r"__\d+\.opt\.([0-9a-f]{16,64})\.s", artifact.name)
    if not name or not digest.startswith(name[1]) or (pinned and digest != pinned):
        raise ValueError(f"Archive digest mismatch for {artifact}")
    code = re.sub(rb"//[^\n]*|/\*.*?\*/", b" ", content, flags=re.S)
    symbol = f"mul{bits}"
    if re.findall(rb"(?m)^\s*\.(?:global|globl)\s+(\w+)\s*$", code) != [symbol.encode()]:
        raise ValueError(f"Expected one entry point named {symbol}")
    check_registers(code)
    print(f"{artifact.name} SHA-256 {digest}", flush=True)

    # Assemble the verified snapshot. Keep the ELF text and literal tables together.
    (build / "code.s").write_bytes(content)
    (build / "layout.ld").write_text(
        "SECTIONS { . = 0; .kernel : { *(.text) *(.rodata) } }\n"
        f'ASSERT({symbol} == ADDR(.kernel), "entry is not at offset zero")\n'
    )
    run([CC, "-target", "aarch64-linux-gnu", "-mcpu=apple-m4", "-c",
         "code.s", "-o", "code.o"], build)
    # Check expanded instructions too, including macros and .inst encodings.
    instructions = subprocess.check_output(
        ["llvm-objdump", "-d", "--no-show-raw-insn", "code.o"], cwd=build)
    check_registers(instructions)
    run(["ld.lld", "-m", "aarch64elf", "--no-relax", "-T", "layout.ld",
         "-e", symbol, "code.o", "-o", "linked.elf"], build)
    run(["llvm-objcopy", "--only-section=.kernel", "-O", "binary",
         "linked.elf", "kernel.bin"], build)
    (build / "entry.s").write_text(
        ".section __TEXT,__mull,regular,pure_instructions\n.p2align 12\n"
        f".globl _{symbol}\n_{symbol}:\n" + '.incbin "kernel.bin"\n'
    )
    run([CC, "-arch", "arm64", "-c", "entry.s", "-o", "entry.o"], build)
    kernel = (build / "kernel.bin").read_bytes()
    print("Resolved image SHA-256", hashlib.sha256(kernel).hexdigest(), flush=True)
    return kernel


def execute(args, build):
    m4 = Path(__file__).resolve().parent
    common = m4.parent
    bits = args.bits
    defines = [f"-DBITS={bits}", f"-DFUNCTION=mul{bits}"]
    expected = prepare_kernel(args.artifact, build, bits, args.sha256)
    policy = ["/usr/sbin/taskpolicy", *POLICY[args.core]]
    checks = [("test", ["test.c", "baseline.c"]), ("vector_abi", ["vector_abi.c"])]
    if (common / "check_fp_state.c").is_file():
        checks.append(("fp_state", ["check_fp_state.c", "baseline.c"]))
    for name, sources in checks:
        flags = defines if bits >= 4096 or name == "vector_abi" else []
        run([CC, *FLAGS, "-D_DARWIN_C_SOURCE", *flags, *(common / src for src in sources),
             "entry.o", "-o", name], build)
        verify_image(build / name, expected)
        run([*policy, build / name], build)
    if os.environ.get("TEST_ONLY") == "1":
        return

    flags = ["-DM4_E_CORE"] if args.core == "ecore" else []
    run([CC, *FLAGS, *flags, *defines, f"-DDEFAULT_CALLS={CALLS[bits]}",
         "-c", m4 / "benchmark_m4.c", "-o", "speed.o"], build)
    run([CC, "-arch", "arm64", "speed.o", "entry.o", "-o", "speed"], build)
    verify_image(build / "speed", expected)
    for _ in range(4):
        result = subprocess.run([*policy, build / "speed"], cwd=build, capture_output=True, text=True)
        if result.returncode != 75:
            sys.stderr.write(result.stderr)
            result.check_returncode()
            sys.stdout.write(result.stdout)
            return
    raise RuntimeError(f"Could not collect a complete {args.core} PMU panel: {result.stderr.strip()}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--bits", type=int, required=True, choices=CALLS)
    parser.add_argument("--core", required=True, choices=POLICY)
    parser.add_argument("--sha256")
    parser.add_argument("artifact", type=Path)
    args = parser.parse_args()
    if (platform.system(), platform.machine()) != ("Darwin", "arm64"):
        parser.error("Run on native Apple M4 macOS.")
    try:
        with tempfile.TemporaryDirectory(prefix="mull-m4-") as tmp:
            execute(args, Path(tmp))
    except (OSError, ValueError, RuntimeError, subprocess.CalledProcessError) as error:
        sys.exit(str(error))


if __name__ == "__main__":
    main()
