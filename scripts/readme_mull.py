"""Render the runner and verification instructions for a standalone mulN package."""

import ast
from pathlib import Path
import re


# Match the Linux harness selected by generate_checktools.py.
GMP_MIN_BITS = 262144


def manifest_name(bits: int) -> str:
    return "common/SHA256SUMS" if bits >= GMP_MIN_BITS else "SHA256SUMS"


# Historical Pi 5 and ARM64 Docker checks belong to the exact Cortex-A76
# archive. A new selection must never inherit a previous kernel's results.
# Keys are the SHA-256 prefixes from the archive names.
VERIFIED_CASES = {
    "e4b63c3bce94e083": 2_067_020,  # 256
    "e02775c083006892": 2_264_300,  # 512
    "42cbc21e06284b16": 2_592_940,  # 768
    "6c76193c2f5d4851": 3_052_940,  # 1024
    "8e8e951e5fdb65dd": 6_206_540,  # 2048
    "8c47c714456c786e": 37_492,     # 4096
    "610f2b55ad16ee83": 45_728,     # 6144
    "9934f295bd350ece": 233_972,    # 8192
    "a033f48010d1dcae": 70_484,     # 12288
    "5e3de06faed6ee3d": 87_028,     # 16384
    "fc09a2fa59aa87e9": 120_212,    # 24576
    "cc30fb9f83354636": 153_524,    # 32768
    "03f232018a09fa16": 288_052,    # 65536
    "861305d975e713d1": 19_225,     # 131072
}

ALGORITHMS = {
    "610f2b55ad16ee83": """The Cortex-A76 kernel combines 17 Short9 products and one direct product.
It packs each operand pair together, combines the last input loads and
merges overlapping columns before the final carry pass.""",
    "a033f48010d1dcae": """The Cortex-A76 kernel splits each operand into three 4096-bit chunks.
Balanced Toom-3 computes five signed products and carries each signed
extension through reconstruction.""",
    "fc09a2fa59aa87e9": """The Cortex-A76 kernel uses balanced Toom-3 with five 8192-bit products.
Each signed evaluation guard shares the highest 57-bit digit pair with
the leading input bits.""",
}


def m4_calls(common: Path, bits: int) -> int:
    """Read the packaged defaults without executing the runner."""
    source = common / "m4/m4_kernel_image.py"
    for node in ast.parse(source.read_text(), filename=str(source)).body:
        if isinstance(node, ast.Assign) and any(
            isinstance(target, ast.Name) and target.id == "CALLS" for target in node.targets
        ):
            return ast.literal_eval(node.value)[bits]
    raise ValueError(f"Missing CALLS defaults in {source}")


def extended_cases(bits: int) -> int | None:
    """Return the random input count for the historical extended runs."""
    if bits <= 2048:
        return 2_000_000
    if bits == 8192:
        return 200_000
    return None


def linux_run(bits: int, assembly, measurement: dict) -> str:
    wide = bits >= 4096
    calls = 67_108_864 // bits if wide else 200_000
    minimum = 256 if bits == 131072 else 1000
    requirements = ""
    if bits >= GMP_MIN_BITS:
        calls = minimum = 256
        requirements = """
The test and benchmark programs also need GMP development headers and
a 64-bit limb build of GMP (`-lgmp`). The assembly itself is self-contained."""
    dotprod = ""
    dot = re.search(rb"(?im)^[ \t]*([us]dot)\b", assembly.artifact.read_bytes())
    if dot:
        dotprod = f"\nThe selected kernel requires Arm `FEAT_DotProd` for `{dot[1].decode().upper()}`."

    if wide:
        selection = """The native runner accepts only the packaged assembly. Use the Valgrind
commands to check another assembly file with the same ABI. `TEST_ONLY=1`
skips native timing."""
    else:
        selection = """The native runner prints the assembly SHA-256. To test and time another
assembly file with the same ABI, run `./do path/to/assembly.s`."""

    # The 256- and 512-bit timing records use the default correctness suite.
    # Preserve the standalone extended commands as separate examples.
    cpu = int(measurement["cpu"]) if measurement.get("cpu") is not None else 1
    reps = int(measurement.get("repetitions", 31))
    sample = int(measurement.get("calls", calls))
    command = f"CPU={cpu} REPS={reps} CALLS={sample}"
    count = extended_cases(bits)
    tested = int(measurement.get("correctness_cases") or 0)
    if count and tested == VERIFIED_CASES.get(assembly.sha256[:16]):
        command += f" RANDOM_CASES={count} ./do"
    else:
        command += " ./do"
        if count:
            extended_calls = 32_768 if wide else 1_000_000
            command += f"\nCPU={cpu} REPS=51 CALLS={extended_calls} RANDOM_CASES={count} ./do"
    if wide:
        command += "\nTEST_ONLY=1 CPU_FLAGS=-march=armv8-a+simd ./do"

    return f"""### AArch64 Linux

Use a POSIX shell, `awk`, `sha256sum`, Linux development headers and a
GNU-compatible AArch64 C11 compiler with an assembler, Advanced SIMD
and `__uint128_t` support.{dotprod}{requirements}

{selection}

```sh
{command}
```

`CC` and `CPU_FLAGS` default to `cc` and `-mcpu=cortex-a76`. The native build
uses `-O3 -std=c11 -Wall -Wextra -Werror`. `CPU` pins the benchmark to a
Linux CPU (default 1). `REPS` defaults to 31 and `CALLS` defaults to
{calls:,} per sample (minimum {minimum:,}).

When Valgrind and `valgrind/memcheck.h` are available, `./do` runs both
Valgrind checks before the native tests. Otherwise it reports `SKIP` and
continues. The following commands require Valgrind and run only the
requested checks. Each accepts an optional assembly path.

```sh
./do --checktools
./do --memcheck
./do --ctgrind
```"""


def apple_run(common: Path, bits: int) -> str:
    return f"""### Apple M4 macOS

Use native arm64 Python 3.7 or newer, Apple Clang (`/usr/bin/cc` with
`-mcpu=apple-m4`), `awk`, `shasum`, `taskpolicy`, `otool`, `ld.lld`, `llvm-objdump` and
`llvm-objcopy`. The runner defaults to the P-core. `TEST_ONLY=1` skips
timing. `REPS` defaults to 51 and `CALLS` defaults to {m4_calls(common, bits):,} per sample
(range 256–1,000,000,000).

```sh
CORE=pcore ./do
CORE=ecore ./do
```

To test another kernel, pass an ELF assembly file named
`__NUMBER.opt.DIGEST.s` with a decimal number and 16–64 lowercase hex digits
from the start of its SHA-256. Export only `mul{bits}` at offset zero and
leave `x18` and `x29` unused. The [loader](common/m4/m4_kernel_image.py) checks
the digest and register use, links code and constants without relaxation and verifies the
resulting bytes in each Mach-O executable."""


def correctness(common: Path, bits: int, digest: str) -> str:
    if bits >= GMP_MIN_BITS:
        # Eight fill patterns, one quarter-width pattern and two masks per split.
        limbs = bits // 64
        boundaries = (9 + 2 * (limbs // 256 - 1)) ** 2
        return f"""### Correctness

[`common/test.c`](common/test.c) compares full products against GMP
`mpn_mul_n`. It cross-checks one dense pair with independent radix-$2^{{32}}$
and radix-$2^{{64}}$ schoolbook implementations. For two single-bit inputs,
the expected product has one bit at the sum of the input positions.

The suite covers {boundaries:,} carry and boundary pairs, {8 * limbs:,}
sparse products using both end bits of every limb in four pairings, and
eight guard-page placements with read-only inputs. By default it adds
2,048 deterministic random pairs and swaps the operands of the first 256.
The tests check input preservation, output guards and registers X19–X28.
[`common/vector_abi.c`](common/vector_abi.c) checks D8–D15."""
    if bits <= 2048:
        suite = f"""The directed suite covers all {bits * bits:,} pairs of single-bit positions.
By default the test adds 200,000 random pairs and checks the first
1,000 again with the inputs swapped."""
    elif bits == 131072:
        suite = """The suite covers 529 carry and boundary pairs, both end bits of every
limb in four sparse pairings, and eight guard-page placements with
read-only inputs. By default it adds 2,048 random pairs and checks the
first 256 again with the inputs swapped."""
    else:
        suite = """The suite covers every single-bit position in four pairings and eight
guard-page placements with read-only inputs. By default it adds 20,000
random pairs and checks the first 1,000 again with the inputs swapped."""
    if (common / "check_fp_state.c").is_file():
        suite += """
[`common/check_fp_state.c`](common/check_fp_state.c) checks 16 additional
products and preservation of FPCR and FPSR across all four rounding modes."""

    parts = ["""### Correctness

[`common/test.c`](common/test.c) checks the assembly and the C schoolbook
baseline against an independent radix-$2^{32}$ reference. It also checks
input preservation, output guards and registers X19–X28.
[`common/vector_abi.c`](common/vector_abi.c) checks D8–D15.""", suite]
    if digest in ALGORITHMS:
        parts.append(ALGORITHMS[digest])
    if digest in VERIFIED_CASES:
        cases = f"{VERIFIED_CASES[digest]:,}"
        result = f"{cases} reference cases."
        if count := extended_cases(bits):
            result = f"{cases} reference cases with `RANDOM_CASES={count}`."
        if bits == 512:
            result = f"464,300 default cases and\n{result}"
        parts.append(f"""On Raspberry Pi 5 and in ARM64 Docker, the Cortex-A76 assembly passed
the ABI checks and {result}
On Pi 5 it also passed all 416 calls in each Valgrind mode.""")
    return "\n\n".join(parts)


VALGRIND = """### Valgrind checks

[`common/run_checktools.c`](common/run_checktools.c) tests 36 boundary
pairs and 16 deterministic random pairs at all eight combinations of
buffer alignment modulo 16. Both modes guard the buffers, check input
preservation and compare the full product with {reference}.

- `--memcheck` checks that the kernel defines every output bit.
- `--ctgrind` marks both operands secret and checks for secret-dependent
  branches and memory addresses on the paths exercised.
- `--checktools` runs both modes. Valgrind errors return exit status 99."""


def sections(implementation: Path, packages: dict, measurements: dict) -> str:
    """Return the standalone Run and Verification sections, without timing tables."""
    bits = int(implementation.name.removesuffix("bits"))
    common = implementation / "top/common"
    linux = packages["cortex-a76"]
    pi5 = measurements.get("cortex-a76") or {}
    apple = "apple-m4-pcore" in packages
    manifest = manifest_name(bits)
    verify = f"sha256sum -c {manifest}\n" if bits >= GMP_MIN_BITS else ""
    run = [f"""## Run

Copy `top/` to use this package on its own. Run the commands from that
directory. [`./do`](do) verifies the default assembly against
[`{manifest}`]({manifest}), runs correctness and ABI checks, then times
the selected kernel. Relative paths start here. `RANDOM_CASES` changes
the random input count while keeping the directed tests. `REPS` accepts
3–101 samples.

```sh
./do --help
{verify}./do
```""", linux_run(bits, linux, pi5)]
    if apple:
        run.append(apple_run(common, bits))

    warmup = 1024 if bits >= 131072 else 20_000
    protocol = f"""### Benchmark protocol

Each sample cycles through 256 deterministic input pairs. Independent
calls include loop overhead, the indirect call and output stores.
The benchmark reports empty-call overhead separately.

The [Linux harness](cortex-a76/speed.c) warms up each target with
{warmup:,} calls. A pinned `perf_event_open` event counts unscaled user-mode
cycles. The harness rejects multiplexed samples and samples with zero
running time. If the event cannot open, it labels estimates calibrated
at one dependent ADD per cycle."""
    reference = "the C baseline"
    if bits >= GMP_MIN_BITS:
        reference = "GMP `mpn_mul_n`"
        protocol += """

The pinned event is `PERF_COUNT_HW_CPU_CYCLES`. The median includes
overhead without subtraction. The benchmark also times GMP `mpn_mul_n`
on the same input pairs as a separate control."""
        if {"platform", "kernel", "compiler", "cpu_flags"} <= pi5.keys():
            protocol += f"""

The recorded run used {pi5['platform']} with Linux `{pi5['kernel']}`,
`{pi5['compiler']}` and `{pi5['cpu_flags']}`."""
    if linux.sha256.startswith("42cbc21e06284b16") and pi5 and "sha256" not in pi5:
        protocol += """

The archived Pi 5 result uses the higher of two standalone run medians.
Both copies ran on CPU 1 at 2.4 GHz with the performance governor."""
    if apple:
        protocol += """

The [Apple M4 harness](common/m4/benchmark_m4.c) requests the target
core type through QoS. It warms up with `min(CALLS, 20000)` calls and
uses nine initial samples to establish the median instruction count.
Each accepted sample has positive `thread_selfcounts` cycle and instruction
deltas on that core type and zero activity on the other. The harness
rejects anomalous instruction counts and never substitutes elapsed time
for PMU cycles.

Archive selection used the median of repeated panel medians for each
finalist. Each reported M4 result represents one panel."""
    return "\n\n".join([
        *run, "## Verification", correctness(common, bits, linux.sha256[:16]),
        VALGRIND.format(reference=reference), protocol,
    ])
