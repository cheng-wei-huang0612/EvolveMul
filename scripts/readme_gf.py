"""Render the portable run and verification instructions for field packages."""

from pathlib import Path
import re
from textwrap import fill


PI5 = "cortex-a76"
PCORE = "apple-m4-pcore"
ECORE = "apple-m4-ecore"

# Directed cases in the hand-written test.c suites, before random inputs and
# their alias checks. The common canonical Montgomery suite is calculated below.
# Columns follow the operation order in _FP and _FP2, respectively.
_FP = ("modmadd", "modmul", "modmul_u64", "modsqr")
_FP_CASES = {
    "2p255m19": (74454, 65550, 16782, 297),
    "3t2p324m1": (153220, 107716, 22196, 398),
    "27t2p500m1": (267535, 310150, 43450, 11635),
    "17t2p664m1": (455271, 454446, 49458, 7311),
}
_FP2 = ("modmul/single", "modmul/batch4", "montmul/ucano_ucano/single",
        "montmul/ulazy2p_ucano/single", "montmul/ulazy2p_ucano/batch4",
        "montmul/ulazy2p_ulazy2p/single", "montsqr/ulazy2p_ucano/single",
        "montsqr/ulazy2p_ulazy2p/single")
_FP2_CASES = {
    "3t2p324m1": (111397, 110482, 111401, 124060, 31935, 124572, 775, 1287),
    "27t2p500m1": (310151, 310151, 256307, 276518, 69383, 277030, 1133, 1645),
    "17t2p664m1": (454447, 454447, 448843, 469382, 117681, 469894, 1461, 1973),
}

# Independent verification runs, keyed by the digest from the archive name.
# These are separate from the correctness cases measured alongside a benchmark.
_DOCKER_CASES = {
    "dd784436c193da19": 2_469_607, "972c22a8262d11a2": 2_458_542,
    "e8ad37a6cbeef666": 2_050_482, "6cf0d9d4f8f9fd63": 2_008_335,
    "13061794297bdad2": 2_458_543, "323ce1dfb57cb762": 2_458_543,
    "be5ba43a91fe4f40": 2_452_939, "0b365bb5efbfb2e1": 2_473_478,
    "1e3f3f6f49ae9776": 2_281_871, "6ef0e0c8ae124191": 2_044_474,
    "f86c9c13400ca37f": 2_012_659, "fec9b3f96c403517": 514_247,
    "e5d8b0cc8964e612": 514_247, "1d82a2c6d542bff7": 2_260_403,
    "f234d0cd6b3402de": 361_412, "936176690c33b205": 311_812,
    "b7f548999cb5bbb1": 223_220, "547f8ea8dd9091a6": 201_422,
    "3b4155442443251b": 314_578, "a3cf9ddc882792b7": 2_115_493,
    "5a8274e0215104ea": 2_115_497, "b1dd7a8ce7c25e8a": 2_260_358,
}
_DOCKER_AND_PI5 = {
    "e17e9bf63b64bfbd", "9b1d3c4ef6783651", "604861a586eb96ac", "9f827029ca1c3545",
    "41aa25b89029c466", "1c67f2acadd8c9d8", "a3ba29e6250a6fa0", "1a76060e4b208fcb",
    "67bf47a876b37ab3", "7c742de0e0a096e4",
}
_SQUARE_CASES = {
    "e865cb0ee4010ea7": 2_001_133, "1a29672d2de322fc": 2_001_645,
    "1f39881a2024d3c7": 2_000_775, "28f3b676ba1be752": 2_001_287,
}


def _case_counts(key, common, test):
    """Return directed cases and extra checks per alias-tested random input."""
    prime, field, operation, *variant = key.parts
    if (common / "abi.S").is_file():
        # Mirror identities(), check_edges() and check_pair() in the shared
        # Montgomery tests. The tower tests also exercise each basis product.
        header = (common / "field.h").read_text()
        bits = re.search(r"\bFIELD_BITS\s*=\s*(\d+)", header)
        limbs = re.search(r"\bFIELD_LIMBS\s*=\s*(\d+)", header)
        initial = re.search(r"unsigned count = (\d+);", test)
        if not (bits and limbs and initial):
            raise ValueError(f"Unknown Montgomery test layout in {key}")
        degree = int(field[2:] or 1)
        square = operation == "montsqr"
        layouts = 2 if square else 5
        edges = int(initial[1]) + 3 * (int(limbs[1]) - 1)
        directed = 1 + (0 if square else 2) + degree * int(bits[1])
        directed += layouts * (edges if square and degree == 1 else edges**2)
        if degree >= 2:
            directed += 2 + 3 * layouts
        if degree >= 6:
            directed += 2 + (1 + degree**2) * layouts
        if degree == 12:
            directed += 2
        return directed, layouts - 1

    if field == "fp" and prime in _FP_CASES and operation in _FP:
        madd = 14 if "b_slot <= 2" in test else 8
        index = _FP.index(operation)
        return _FP_CASES[prime][index], (madd, 4, 1, 1)[index]
    if key.as_posix() == "3t2p324m1/fp2/montmul/ulazy384_ucano/single":
        return 256262, 4
    name = "/".join((operation, *variant))
    if field == "fp2" and prime in _FP2_CASES and name in _FP2:
        return _FP2_CASES[prime][_FP2.index(name)], 0 if operation == "montsqr" else 4
    raise ValueError(f"No native test case counts for {key}")


def _random_cases(total, directed, aliases):
    # The first 1,024 random inputs get extra checks. The CSV stores the count
    # of all tests, not the value of RANDOM_CASES passed to the native runner.
    remaining = int(total) - directed
    if remaining >= 1024 * (aliases + 1):
        return remaining - 1024 * aliases
    if remaining < 0 or remaining % (aliases + 1):
        raise ValueError(f"Cannot reproduce {total} cases with {directed} directed tests")
    return remaining // (aliases + 1)


def _workload(record, counts):
    args = []
    if record.get("correctness_cases") is not None:
        args.append(f"RANDOM_CASES={_random_cases(record['correctness_cases'], *counts)}")
    for name, field in (("REPS", "repetitions"), ("CALLS", "calls")):
        if record.get(field) is not None:
            args.append(f"{name}={int(record[field])}")
    return " ".join(args)


def _shell(*commands):
    return "\n".join(("```sh", *commands, "```"))


def _linux(native, test, asm, record, counts):
    dot = re.search(r"^[ \t]*([us]dot)\s", asm, re.I | re.M)
    requirements = ("Use AArch64 Linux with Advanced SIMD, a POSIX shell, a GNU-compatible "
                    "C11 compiler and assembler, Linux development headers, `awk` and `sha256sum`.")
    if dot:
        requirements += (f" The selected assembly requires the Arm dot product extension "
                         f"(`FEAT_DotProd`) for `{dot[1].upper()}`.")
    yield "### AArch64 Linux"
    yield requirements
    yield ("The native build uses `-O3 -std=c11 -Wall -Wextra -Werror -mcpu=cortex-a76`. "
           "Set `CC` or `CPU_FLAGS` to override the compiler or CPU flags.")
    if "RANDOM_CASES=${RANDOM_CASES:-2000000}" in native:
        random, reps, calls = 2_000_000, 51, 1_000_000
    else:
        default = re.search(r'(?:setting\("RANDOM_CASES", |strtoul\(setting, NULL, 10\) : )(\d+)', test)
        if not default:
            raise ValueError("Missing RANDOM_CASES default in common/test.c")
        random = int(default[1])
        reps, calls = 31, 200_000
    yield (f"By default the runner tests {random:,} random inputs and times {reps} samples "
           f"of {calls:,} calls on CPU 1. Set `CPU` to change the CPU affinity.")
    if "full SHA-256" in native:
        yield ("For alternate files, use `__NUMBER.opt.DIGEST.s` with 16 to 64 lowercase "
               "hexadecimal digits from the start of the SHA-256. The runner checks the "
               "full digest of the packaged file.")
    elif "prefix length" in native:
        yield ("Use `__NUMBER.opt.DIGEST.s` with a lowercase hexadecimal SHA-256 prefix "
               "of 16 to 64 digits in multiples of eight.")
    elif "hash-named" in native:
        yield ("For alternate files, use `__NUMBER.opt.DIGEST.s` with a matching "
               "SHA-256 prefix, such as the first 16 lowercase hexadecimal digits.")
    if "TEST_ONLY" in native:
        instruction = "Use `TEST_ONLY=1 ./do` to run the checks without native timing."
        if not dot:
            instruction += " In arm64 Docker, use `TEST_ONLY=1 CPU_FLAGS=-march=armv8-a+simd ./do`."
        yield instruction
    elif not dot:
        yield "For a generic arm64 Linux build, set `CPU_FLAGS=-march=armv8-a`."
    workload = _workload(record, counts)
    if workload:
        cpu = record.get("cpu")
        yield "To repeat the recorded Pi 5 workload, run"
        yield _shell(f"CPU={int(cpu) if cpu is not None else 1} {workload} ./do")
    yield ("When Valgrind and `valgrind/memcheck.h` are available, `./do` runs both checks "
           "before native tests and timing. Otherwise it reports `SKIP` and continues. "
           "The following Linux commands require Valgrind and run only the requested checks.")
    yield _shell("./do --checktools", "./do --memcheck", "./do --ctgrind")


def _apple(common, packages, measurements, counts, batch):
    benchmark = (common / "benchmark_m4.py").is_file()
    python = "3.9" if benchmark else "3.7"
    yield "### Apple M4 macOS"
    yield (f"Use native arm64 macOS with Python {python} or newer, Apple Clang "
           "(`/usr/bin/cc`) with `-mcpu=apple-m4` support, `taskpolicy`, `awk`, `shasum`, "
           "`ld.lld`, `llvm-objcopy` and `otool`.")
    if benchmark:
        random = 500_000 if batch else 2_000_000
        yield (f"By default the runner tests {random:,} random inputs and times 31 samples "
               "of 200,000 calls.")
    else:
        yield ("By default the runner tests 2,000,000 random inputs and times 51 samples "
               "of 32,768 calls on the P-core or 65,536 on the E-core.")
    yield _shell("CORE=pcore ./do", "CORE=ecore ./do") if ECORE in packages else _shell("CORE=pcore ./do")
    yield ("For an alternate assembly, use AArch64 ELF source named `__NUMBER.opt.DIGEST.s`. "
           "Use the leading lowercase hexadecimal digits of the file’s SHA-256. The prefix "
           "length must be a multiple of eight from 16 to 64. The source must have one "
           "`.global` entry at offset zero and leave `x18` and `w18` unused. The runner "
           "verifies the linked instruction bytes.")
    commands = []
    for core, policy in (("pcore", "-l 0 -t 0"), ("ecore", "-c background")):
        arch = f"apple-m4-{core}"
        args = _workload(measurements.get(arch) or {}, counts)
        if arch in packages and args:
            commands.append(f"taskpolicy {policy} env CORE={core} FEEDBACK=0 {args} ./do")
    if commands:
        yield "To repeat the recorded Apple M4 workload for each measured core, run"
        yield _shell(*commands)
    yield "`FEEDBACK=0` uses independent calls. `FEEDBACK=1` measures a dependent chain."
    if (common / "m4_kernel_image.py").is_file():
        yield "To check the selected P-core archive without timing, run"
        yield _shell(f"python3 -B common/m4_kernel_image.py {PCORE}/{packages[PCORE].artifact.name}")


def _correctness(key, test, asm, packages):
    yield "### Correctness"
    if "radix_constants();" in test:
        frame = re.search(r"^[ \t]*sub\s+sp,\s*sp,\s*#(\d+)", asm, re.M)
        if frame:
            yield f"The selected Cortex-A76 kernel uses a fixed stack frame of {int(frame[1]):,} bytes."
        elif not re.search(r"\bsp\b", asm):
            yield "The selected Cortex-A76 kernel uses no stack space."
        reference = ("The independent reference uses radix-$2^{32}$ schoolbook multiplication, "
                     "ordinary modular reduction and the inverse of the Montgomery radix.")
        registers = "The ABI check covers X19–X29 and D8–D15."
    else:
        if "reference_mul(" in test and "inverse_radix" not in test:
            reference = ("The independent reference uses schoolbook multiplication and "
                         "limb-by-limb Montgomery reduction.")
        else:
            radix = "`__uint128_t`" if "uint128 schoolbook" in test else "radix-$2^{32}$"
            reference = f"The independent reference uses {radix} products and bitwise modular reduction."
            if "inverse_radix" in test:
                reference += " It applies the inverse of the Montgomery radix."
        registers = "The ABI check covers callee-saved general-purpose and D registers."
    yield (reference + " [`common/test.c`](common/test.c) checks boundary and deterministic "
           "random inputs, exact aliases, buffer guards and input preservation. " + registers)
    digest = packages[PI5].sha256[:16]
    if digest in _DOCKER_CASES:
        yield f"The Cortex-A76 archive passed {_DOCKER_CASES[digest]:,} cases in arm64 Docker."
    elif digest in _DOCKER_AND_PI5:
        yield ("The Cortex-A76 archive passed the native and ABI tests on Pi 5 and in arm64 "
               "Docker. Both Valgrind checks passed on Pi 5 with Valgrind 3.24.0.")
    elif digest in _SQUARE_CASES:
        platforms = "on Pi 5 and in arm64 Docker"
        if digest in ("1a29672d2de322fc", "28f3b676ba1be752"):
            platforms = "on Pi 5, in arm64 Docker and on an Apple M4 P-core"
        yield (f"The Cortex-A76 archive passed {_SQUARE_CASES[digest]:,} cases {platforms}. "
               "Both Valgrind checks passed on Pi 5.")
    if PCORE in packages and packages[PCORE].sha256.startswith("2b962bb61d413dc9"):
        yield "The Apple M4 P-core archive also passed 2,473,478 cases on native hardware."
    if key.as_posix() == "27t2p500m1/fp2/montmul/ulazy2p_ucano/single":
        yield '<a id="standalone-verification"></a>'
        yield ("The original standalone verification passed 2,280,614 cases on each of "
               "the Pi 5 Cortex-A76, Apple M4 P-core and Apple M4 E-core. The original "
               "Cortex-A76 archive also passed in arm64 Docker.")


def _valgrind(key):
    _, _, operation, *variant = key.parts
    domain = variant[0] if variant else ""
    edges = 12 if domain == "ulazy384_ucano" else 11 if domain.startswith("ulazy2p_") else 8
    scalar = operation == "modmul_u64"
    # run_checktools.c enumerates partitions of pointer inputs, output slots
    # and the two alignments of each distinct buffer, with 16 random tuples.
    groups = (1,) if scalar or operation in ("modsqr", "montsqr") else (1, 2)
    if operation == "modmadd":
        groups = (1, 2, 2, 2, 3)
    calls = sum((edges**(n + scalar) + 16) * (n + 2) * 2**n for n in groups)
    yield "### Valgrind checks"
    patterns = "both" if len(groups) == 1 else f"all {sum(n + 1 for n in groups)}"
    yield (f"[`common/run_checktools.c`](common/run_checktools.c) makes {calls:,} calls per mode. "
           f"It tests {patterns} alias patterns and both eight-byte alignments "
           "modulo 16 for each distinct buffer.")
    result = ""
    if domain == "ulazy384_ucano":
        result = "Tests include the full 384-bit range up to $2^{384}-1$. "
    elif domain.startswith("ulazy2p_"):
        result = "Inputs reach $2p-1$. "
    bound = "2p" if domain.endswith("_ulazy2p") else "p"
    result += f"Each output coefficient must be below ${bound}$ and match the reference modulo $p$."
    if key.name == "batch4":
        result += " The checks cover all four products separately."
    yield result
    inputs = "the field input and all 64 bits of the scalar in `x2`" if scalar else "all inputs"
    yield ("`--memcheck` checks buffer bounds and output initialization. "
           f"`--ctgrind` marks {inputs} secret to detect secret-dependent branches "
           "and memory addresses on the paths exercised. Valgrind errors return exit status 99.")


def _protocol(key, speed, apple, comparison):
    yield "### Benchmark protocol"
    counter = ("The Pi 5 benchmark counts pinned, unscaled user-mode hardware cycles with "
               "`perf_event_open`. It includes call and loop overhead.")
    if "ADD-calibrated" in speed:
        counter += " If the counter cannot open, the runner labels estimates from a dependent ADD chain separately."
    else:
        counter += " Timing requires access to the hardware counter."
    yield counter
    yield ("The Pi 5 runner warms up each target with 20,000 calls and cycles through 256 "
           "deterministic operand sets with disjoint input and output buffers. It reports "
           "empty-call overhead separately.")
    if apple:
        yield ("Apple M4 uses `thread_selfcounts` and filters samples by core residency and "
               "retired instruction count. The reported measurements use independent calls.")
    if key.name == "batch4":
        yield "One call processes four independent products. All cycle counts are per batch."
    if comparison == "balanced-five":
        yield ("The Pi 5 result is the median of five run medians from a balanced comparison. "
               "The command above repeats the workload for one run.")
    elif comparison == "bracketed":
        yield ("The Pi 5 result is the candidate median from a bracketed comparison. "
               "The command above repeats the candidate workload.")
    elif comparison == "first-candidate":
        yield "The Pi 5 result is the first candidate median from the final comparison."
    yield ("`REPS` sets the sample count (3–101) and `CALLS` sets the calls per sample "
           "(at least 1,000). "
           "`RANDOM_CASES` controls the random part of the correctness suite.")


def sections(implementation: Path, packages: dict, measurements: dict) -> str:
    """Build the standalone instructions without reading any existing README."""
    key = implementation.relative_to(next(p for p in implementation.parents if p.name == "gf"))
    common = implementation / "top/common"
    native = packages[PI5].runner
    test = (common / "test.c").read_text()
    speed = (native.parent / "speed.c").read_text()
    asm = re.sub(r"//[^\n]*", "", packages[PI5].artifact.read_text())
    counts = _case_counts(key, common, test)
    apple = PCORE in packages
    linux = measurements.get(PI5) or {}
    selection = "Cortex-A76 on AArch64 Linux" + (" and the P-core on native Apple M4" if apple else "")
    blocks = [
        "## Run",
        "Copy `top/` to use this package on its own. Run the commands from that "
        f"directory. [`./do`](do) selects {selection}. With no assembly path, it "
        "checks the selected archive against [`SHA256SUMS`](SHA256SUMS) before running "
        "correctness and ABI checks and timing the kernel.",
        _shell("./do --help", "./do"),
        "To test another assembly with the same ABI and arithmetic contract, pass its "
        "path as the last argument. Relative paths start in this directory.",
        *_linux(native.read_text(), test, asm, linux, counts),
    ]
    if apple:
        blocks.extend(_apple(common, packages, measurements, counts, key.name == "batch4"))
    blocks.extend(["## Verification", *_correctness(key, test, asm, packages), *_valgrind(key),
                   *_protocol(key, speed, apple, linux.get("comparison"))])
    return "\n\n".join(block if block.startswith("```") else
                       fill(block, width=79, break_long_words=False, break_on_hyphens=False)
                       for block in blocks)
