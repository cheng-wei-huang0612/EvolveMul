# Standalone fe3t2p324m1_sqr

## ABI

Registers `x0` (`out`), `x1` (`a`) carry the arguments in order under AAPCS64. All
arguments are buffer pointers.

```c
void fe3t2p324m1_sqr(uint64_t out[6], const uint64_t a[6]);
```

Work modulo $p=3\cdot 2^{324} - 1$. A field element uses 6 little-endian 64-bit limbs.

### Preconditions

- Each pointer covers 48 valid bytes, readable for input and writable for output, with
  eight-byte alignment. Buffer pairs may have identical start addresses or be disjoint.
- Each field-element input is an unsigned integer in $[0,p)$.

### Postconditions

- The output is congruent to $A^2$ modulo $p$, with each output field element in
  $[0,p)$. The result uses the input values at entry, including for exact aliases.
- The function writes the full output buffer. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Selected assembly

| Architecture | Runner | Selected assembly | Full SHA-256 |
| --- | --- | --- | --- |
| `cortex-a76` | [`cortex-a76/do`](cortex-a76/do) | [`__8.opt.547f8ea8dd9091a6.s`](cortex-a76/__8.opt.547f8ea8dd9091a6.s) | `547f8ea8dd9091a6718b69fef7c46148c5eccf18affec28adf364921ab75023e` |

## Run

Run from this package directory on AArch64 Linux.

```sh
CPU=1 RANDOM_CASES=2000000 REPS=51 CALLS=1000000 ./do
```

The Linux runner requires an AArch64 system with Advanced SIMD, a GNU-compatible C
compiler and assembler, Linux development headers, a POSIX shell, and `sha256sum`.
`CC` and `CPU_FLAGS` override the compiler and target flags. An optional assembly
path selects an archive with the same ABI.

With no overrides, the runner uses CPU 1, 31 samples of 200,000 calls,
and 200,000 random inputs plus deterministic cases.

### Valgrind checks

On AArch64 Linux, `./do` runs both checks before native tests when Valgrind
and `valgrind/memcheck.h` are available. Otherwise it reports `SKIP` and
continues natively. To require the checks and skip timing, use
`./do --checktools [assembly-file]` or run one mode with `./do --memcheck`
or `./do --ctgrind`. See `./do --help` for archive requirements.

[`common/run_checktools.c`](common/run_checktools.c) makes 144 calls per mode
across all legal exact aliases and both eight-byte alignments modulo 16.
The `--memcheck` pass guards buffer boundaries and checks that every
output bit is defined. The `--ctgrind` pass marks the inputs secret to
detect secret-dependent branches and memory addresses on the paths exercised.
The result must match the canonical field reference.

## Verification and benchmarks

The selected package passed **2,001,422 correctness cases** on Pi 5
using Debian GCC 14.2.0-19, GNU Assembler 2.44, glibc 2.41 and Linux
`6.18.39+rpt-rpi-2712`. The independent reference uses radix-2^32
arithmetic. Tests cover boundary cases, aliasing, output guards and
callee-saved registers.

An arm64 Docker correctness run passed 201,422 cases with
GCC 13.3.0, GNU Assembler 2.42, glibc 2.39 and `-march=armv8-a`.

The Pi 5 comparison bracketed the selected assembly with baseline runs.
Each run used 51 samples of 1,000,000 calls on CPU 1.
Pi 5 timings use pinned, unscaled user-mode hardware cycles from `perf_event_open`
and include call and loop overhead. If the hardware counter cannot open, the
runner labels its dependent-ADD cycle estimates separately.

| Exact artifact or benchmark target | Min hardware cycles/call | Median hardware cycles/call | p90 hardware cycles/call | Median ns/call |
| --- | ---: | ---: | ---: | ---: |
| `__8.opt.547f8ea8dd9091a6.s` | 130.810 | 131.148 | 131.320 | 54.667 |
| Empty call, selected run | 3.000 | 3.000 | 3.000 | 1.250 |
