# Standalone fe3t2p324m1_madd

## ABI

Registers `x0` (`out`), `x1` (`a`), `x2` (`b`), `x3` (`c`) carry the arguments in order
under AAPCS64. All arguments are buffer pointers.

```c
void fe3t2p324m1_madd(
    uint64_t out[6],
    const uint64_t a[6],
    const uint64_t b[6],
    const uint64_t c[6]);
```

Work modulo $p=3\cdot 2^{324} - 1$. A field element uses 6 little-endian 64-bit limbs.

### Preconditions

- Each pointer covers 48 valid bytes, readable for input and writable for output, with
  eight-byte alignment. Buffer pairs may have identical start addresses or be disjoint.
- Each field-element input is an unsigned integer in $[0,p)$.

### Postconditions

- The output is congruent to $AB+C$ modulo $p$, with each output field element in
  $[0,p)$. The result uses the input values at entry, including for exact aliases.
- The function writes the full output buffer. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Selected assembly and benchmarks

| CPU | Runner | Selected assembly | Median cycles/call |
| --- | --- | --- | ---: |
| Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__10.opt.f234d0cd6b3402de.s`](cortex-a76/__10.opt.f234d0cd6b3402de.s) | **157.630** |

## Run

Copy `top/` to use this package on its own. Run the commands from that
directory. [`./do`](do) selects Cortex-A76 on AArch64 Linux. With no assembly
path, it checks the selected archive against [`SHA256SUMS`](SHA256SUMS) before
running correctness and ABI checks and timing the kernel.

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

By default the runner tests 200,000 random inputs and times 31 samples of
200,000 calls on CPU 1. Set `CPU` to change the CPU affinity.

For a generic arm64 Linux build, set `CPU_FLAGS=-march=armv8-a`.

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

## Verification

### Correctness

The independent reference uses radix-$2^{32}$ products and bitwise modular
reduction. [`common/test.c`](common/test.c) checks boundary and deterministic
random inputs, exact aliases, buffer guards and input preservation. The ABI
check covers callee-saved general-purpose and D registers.

The Cortex-A76 archive passed 361,412 cases in arm64 Docker.

### Valgrind checks

[`common/run_checktools.c`](common/run_checktools.c) makes 25,104 calls per
mode. It tests all 15 alias patterns and both eight-byte alignments modulo 16
for each distinct buffer.

Each output coefficient must be below $p$ and match the reference modulo $p$.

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

The Pi 5 result is the candidate median from a bracketed comparison. The
command above repeats the candidate workload.

`REPS` sets the sample count (3–101) and `CALLS` sets the calls per sample (at
least 1,000). `RANDOM_CASES` controls the random part of the correctness suite.

| CPU | Samples | Calls per sample | Correctness cases |
| --- | ---: | ---: | ---: |
| Pi 5 Cortex-A76 (CPU 1) | 51 | 1,000,000 | 2,161,412 |
