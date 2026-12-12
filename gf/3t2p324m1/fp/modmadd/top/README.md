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

## Selected assembly

| Architecture | Runner | Selected assembly | Full SHA-256 |
| --- | --- | --- | --- |
| `cortex-a76` | [`cortex-a76/do`](cortex-a76/do) | [`__10.opt.f234d0cd6b3402de.s`](cortex-a76/__10.opt.f234d0cd6b3402de.s) | `f234d0cd6b3402def4d40a256bddefba7c3fc95e7f234b06e63f7dcec877d1a0` |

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

[`common/run_checktools.c`](common/run_checktools.c) makes 25,104 calls per mode
across all legal exact aliases and both eight-byte alignments modulo 16.
The `--memcheck` pass guards buffer boundaries and checks that every
output bit is defined. The `--ctgrind` pass marks the inputs secret to
detect secret-dependent branches and memory addresses on the paths exercised.
All three field inputs are secret. The checks cover all 15 alias patterns.

## Verification and benchmarks

The selected package passed **2,161,412 correctness cases** on Pi 5
using Debian GCC 14.2.0-19, GNU Assembler 2.44, glibc 2.41 and Linux
`6.18.39+rpt-rpi-2712`. The independent reference uses radix-2^32
arithmetic. Tests cover boundary cases, aliasing, output guards and
callee-saved registers.

An arm64 Docker correctness run passed 361,412 cases with
GCC 13.3.0, GNU Assembler 2.42, glibc 2.39 and `-march=armv8-a`.

The Pi 5 comparison bracketed the selected assembly with baseline runs.
Each run used 51 samples of 1,000,000 calls on CPU 1.
Pi 5 timings use pinned, unscaled user-mode hardware cycles from `perf_event_open`
and include call and loop overhead. If the hardware counter cannot open, the
runner labels its dependent-ADD cycle estimates separately.

| Exact artifact or benchmark target | Min hardware cycles/call | Median hardware cycles/call | p90 hardware cycles/call | Median ns/call |
| --- | ---: | ---: | ---: | ---: |
| `__10.opt.f234d0cd6b3402de.s` | 156.772 | 157.630 | 158.093 | 65.701 |
| Empty call, selected run | 4.000 | 4.000 | 4.000 | 1.667 |
