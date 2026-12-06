# Standalone fe3t2p324m1_madd

The kernel computes `(AB + C) mod p` for `p = 3 * 2^324 - 1`.
On AArch64 Linux, run `./do` from this directory. The runner prints the
assembly digest, builds the correctness test and runs the benchmark
after the test passes. A failure exits nonzero.

```c
void fe3t2p324m1_madd(uint64_t out[6], const uint64_t a[6], const uint64_t b[6],
                      const uint64_t c[6]);
```

A, B and C are canonical field elements. The caller supplies canonical unsigned field elements in
`[0, p)`. A field element is six little-endian 64-bit limbs at an
8-byte-aligned address. Each input buffer and the output buffer may be
identical or disjoint. The result written to `out` is canonical.

## Selected artifact

| Actual test CPU | Runner | Selected artifact | Full SHA-256 |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__10.opt.f234d0cd6b3402de.s`](cortex-a76/__10.opt.f234d0cd6b3402de.s) | `f234d0cd6b3402def4d40a256bddefba7c3fc95e7f234b06e63f7dcec877d1a0` |

The root [`./do`](do) selects Cortex-A76 on AArch64 Linux.

The selected assembly requires AArch64 with Advanced SIMD. The test also
uses Advanced SIMD to check ABI-preserved D registers. The package builds with a
GNU-compatible C compiler and assembler, Linux development headers,
a POSIX shell, and `sha256sum`.

The runner defaults to `-mcpu=cortex-a76` and builds with
`-O3 -std=c11 -Wall -Wextra -Werror`. `CC` and `CPU_FLAGS` override the
compiler and CPU flags. An explicit assembly path can be passed to `do`.

## Benchmark settings

```sh
./do
CPU=1 REPS=51 CALLS=1000000 RANDOM_CASES=2000000 ./do
```

The defaults are CPU 1, 31 samples of 200,000 calls and 200,000 random
correctness inputs, plus deterministic cases. `REPS` accepts 3–101 and
`CALLS` accepts at least 1,000.

The Linux benchmark uses pinned, unscaled user-space hardware cycles via
`perf_event_open`. If opening the event fails, the runner reports the reason
and labels its ADD-calibrated cycle estimates. An invalid hardware sample
ends the run with an error.

## Measurements

The selected package passed **2,161,412 correctness cases** on Pi 5
using Debian GCC 14.2.0-19, GNU Assembler 2.44, glibc 2.41 and Linux
`6.18.39+rpt-rpi-2712`. The independent reference uses radix-2^32
arithmetic. Tests cover boundary cases, aliasing, output guards and
callee-saved registers.

An arm64 Docker correctness run passed 361,412 cases with
GCC 13.3.0, GNU Assembler 2.42, glibc 2.39 and `-march=armv8-a`.

The Pi 5 benchmark used CPU 1 and 51 samples of 1,000,000 calls.
Results include call, loop and store costs.

| Exact artifact or benchmark target | Min hardware cycles/call | Median hardware cycles/call | p90 hardware cycles/call | Median ns/call |
| --- | ---: | ---: | ---: | ---: |
| `__10.opt.f234d0cd6b3402de.s` | 156.772 | 157.630 | 158.093 | 65.701 |
| Empty call, selected run | 4.000 | 4.000 | 4.000 | 1.667 |
