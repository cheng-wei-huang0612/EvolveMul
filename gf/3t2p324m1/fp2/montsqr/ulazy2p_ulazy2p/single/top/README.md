# Standalone fe3t2p324m1_xp2a1_montsqr_ulazy2p_ulazy2p

## ABI

Registers `x0` (`out`), `x1` (`a`) carry the arguments in order under AAPCS64. All
arguments are buffer pointers.

```c
void fe3t2p324m1_xp2a1_montsqr_ulazy2p_ulazy2p(
    uint64_t out[12],
    const uint64_t a[12]);
```

Work in $\mathbb F_p[i]$ with $p=3\cdot 2^{324} - 1$ and $i^2=-1$. An Fp2 element stores
the real coefficient followed by the coefficient of $i$, with 6 little-endian 64-bit
limbs each. The Montgomery radix is $R=2^{384}$.

### Preconditions

- Each pointer covers 96 valid bytes, readable for input and writable for output, with
  eight-byte alignment. Buffer pairs may have identical start addresses or be disjoint.
- Each input coefficient is an unsigned integer in $[0,2p)$.

### Postconditions

- The output is congruent to $A^2R^{-1}$ modulo $p$, with each output coefficient in
  $[0,2p)$. The result uses the input values at entry, including for exact aliases.
- The function writes the full output buffer. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Selected assembly and benchmarks

| CPU | Runner | Selected assembly | Median cycles/call |
| --- | --- | --- | ---: |
| Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__21.opt.28f3b676ba1be752.s`](cortex-a76/__21.opt.28f3b676ba1be752.s) | **193.502** |
| Apple M4 P-core | [`apple-m4-pcore/do`](apple-m4-pcore/do) | [`__20.opt.7f295b6d651e0388.s`](apple-m4-pcore/__20.opt.7f295b6d651e0388.s) | **69.482** |
| Apple M4 E-core | [`apple-m4-ecore/do`](apple-m4-ecore/do) | [`__21.opt.28f3b676ba1be752.s`](apple-m4-ecore/__21.opt.28f3b676ba1be752.s) | **114.538** |

## Run

Copy `top/` to use this package on its own. Run the commands from that
directory. [`./do`](do) selects Cortex-A76 on AArch64 Linux and the P-core on
native Apple M4. With no assembly path, it checks the selected archive against
[`SHA256SUMS`](SHA256SUMS) before running correctness and ABI checks and timing
the kernel.

```sh
./do --help
./do
```

To test another assembly with the same ABI and arithmetic contract, pass its
path as the last argument. Relative paths start in this directory.

### AArch64 Linux

Use AArch64 Linux with Advanced SIMD, a POSIX shell, a GNU-compatible C11
compiler and assembler, Linux development headers, `awk` and `sha256sum`.

The native build uses `-O3 -std=c11 -Wall -Wextra -Werror -mcpu=cortex-a76`.
Set `CC` or `CPU_FLAGS` to override the compiler or CPU flags.

By default the runner tests 2,000,000 random inputs and times 51 samples of
1,000,000 calls on CPU 1. Set `CPU` to change the CPU affinity.

For alternate files, use `__NUMBER.opt.DIGEST.s` with a matching SHA-256
prefix, such as the first 16 lowercase hexadecimal digits.

Use `TEST_ONLY=1 ./do` to run the checks without native timing. In arm64
Docker, use `TEST_ONLY=1 CPU_FLAGS=-march=armv8-a+simd ./do`.

To repeat the recorded Pi 5 workload, run

```sh
CPU=1 RANDOM_CASES=2000000 REPS=51 CALLS=1000000 ./do
```

When Valgrind and `valgrind/memcheck.h` are available, `./do` runs both checks
before native tests and timing. Otherwise it reports `SKIP` and continues. The
following Linux commands require Valgrind and run only the requested checks.

```sh
./do --checktools
./do --memcheck
./do --ctgrind
```

### Apple M4 macOS

Use native arm64 macOS with Python 3.9 or newer, Apple Clang (`/usr/bin/cc`)
with `-mcpu=apple-m4` support, `taskpolicy`, `awk`, `shasum`, `ld.lld`,
`llvm-objcopy` and `otool`.

By default the runner tests 2,000,000 random inputs and times 31 samples of
200,000 calls.

```sh
CORE=pcore ./do
CORE=ecore ./do
```

For an alternate assembly, use AArch64 ELF source named
`__NUMBER.opt.DIGEST.s`. Use the leading lowercase hexadecimal digits of the
file’s SHA-256. The prefix length must be a multiple of eight from 16 to 64.
The source must have one `.global` entry at offset zero and leave `x18` and
`w18` unused. The runner verifies the linked instruction bytes.

To repeat the recorded Apple M4 workload for each measured core, run

```sh
taskpolicy -l 0 -t 0 env CORE=pcore FEEDBACK=0 RANDOM_CASES=16384 REPS=51 CALLS=32768 ./do
taskpolicy -c background env CORE=ecore FEEDBACK=0 RANDOM_CASES=16384 REPS=51 CALLS=65536 ./do
```

`FEEDBACK=0` uses independent calls. `FEEDBACK=1` measures a dependent chain.

To check the selected P-core archive without timing, run

```sh
python3 -B common/m4_kernel_image.py apple-m4-pcore/__20.opt.7f295b6d651e0388.s
```

## Verification

### Correctness

The independent reference uses radix-$2^{32}$ products and bitwise modular
reduction. It applies the inverse of the Montgomery radix.
[`common/test.c`](common/test.c) checks boundary and deterministic random
inputs, exact aliases, buffer guards and input preservation. The ABI check
covers callee-saved general-purpose and D registers.

The Cortex-A76 archive passed 2,001,287 cases on Pi 5, in arm64 Docker and on
an Apple M4 P-core. Both Valgrind checks passed on Pi 5.

### Valgrind checks

[`common/run_checktools.c`](common/run_checktools.c) makes 162 calls per mode.
It tests both alias patterns and both eight-byte alignments modulo 16 for each
distinct buffer.

Inputs reach $2p-1$. Each output coefficient must be below $2p$ and match the
reference modulo $p$.

`--memcheck` checks buffer bounds and output initialization. `--ctgrind` marks
all inputs secret to detect secret-dependent branches and memory addresses on
the paths exercised. Valgrind errors return exit status 99.

### Benchmark protocol

The Pi 5 benchmark counts pinned, unscaled user-mode hardware cycles with
`perf_event_open`. It includes call and loop overhead. If the counter cannot
open, the runner labels estimates from a dependent ADD chain separately.

The Pi 5 runner warms up each target with 20,000 calls and cycles through 256
deterministic operand sets with disjoint input and output buffers. It reports
empty-call overhead separately.

Apple M4 uses `thread_selfcounts` and filters samples by core residency and
retired instruction count. The reported measurements use independent calls.

`REPS` sets the sample count (3–101) and `CALLS` sets the calls per sample (at
least 1,000). `RANDOM_CASES` controls the random part of the correctness suite.

| CPU | Samples | Calls per sample | Correctness cases |
| --- | ---: | ---: | ---: |
| Pi 5 Cortex-A76 (CPU 1) | 51 | 1,000,000 | 2,001,287 |
| Apple M4 P-core | 51 | 32,768 | 17,671 |
| Apple M4 E-core | 51 | 65,536 | 17,671 |
