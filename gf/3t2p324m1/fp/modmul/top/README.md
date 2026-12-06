# Standalone fe3t2p324m1_mul

The kernel computes `AB mod p` for `p = 3 * 2^324 - 1`.
On AArch64 Linux, run `./do` from this directory. The runner prints the
assembly digest, builds the correctness test and runs the benchmark
after the test passes. A failure exits nonzero.

```c
void fe3t2p324m1_mul(uint64_t out[6], const uint64_t a[6], const uint64_t b[6]);
```

A and B are canonical field elements. The caller supplies canonical unsigned field elements in
`[0, p)`. A field element is six little-endian 64-bit limbs at an
8-byte-aligned address. Each input buffer and the output buffer may be
identical or disjoint. The result written to `out` is canonical.

## Selected artifact

| Actual test CPU | Runner | Selected artifact | Full SHA-256 |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__9.opt.936176690c33b205.s`](cortex-a76/__9.opt.936176690c33b205.s) | `936176690c33b20515110af12c5c42bea8cea2e95f044ac2304465289a317950` |

The root [`./do`](do) selects Cortex-A76 on AArch64 Linux.

The selected assembly requires AArch64 with Advanced SIMD. The test also
uses Advanced SIMD to check ABI-preserved D registers. The package builds with a
GNU-compatible C compiler and assembler, Linux development headers,
a POSIX shell, and `sha256sum`.

The runner defaults to `-mcpu=cortex-a76` and builds with
`-O3 -std=c11 -Wall -Wextra -Werror`. `CC` and `CPU_FLAGS` override the
compiler and CPU flags. An explicit assembly path can be passed to `do`.

## Measurements

The isolated package passed 2,111,812 correctness cases on Pi 5
with Debian GCC 14.2.0-19, GNU Assembler 2.44, and glibc 2.41 under
Linux `6.18.39+rpt-rpi-2712`. The run used the independent radix-2^32
reference, in-place and canonical boundary inputs, guards, ABI checks,
and `RANDOM_CASES=2000000`. The same artifact passed 311,812 cases in
`cesare_ce_dev:arm64` under LinuxKit 6.10.14 using GCC 13.3.0, GNU Assembler
2.42, glibc 2.39, and `-march=armv8-a`.

The 2026-11-20T13:47:32Z to 2026-11-20T13:48:57Z Pi 5 batch used CPU 1,
the performance governor, and 51 samples of 1,000,000 calls. It used
the pinned, unscaled user-mode Linux `perf_event_open` CPU-cycle event
and `CLOCK_MONOTONIC_RAW`. Temperature was 56.5 to 57.1 °C
and the throttling indicator was `0x0` at both ends. Call, loop, argument
traversal, stores, arithmetic, and ABI wrapper costs are included.

| Exact artifact or benchmark target | Min cycles/call | Median cycles/call | p90 cycles/call | Median ns/call |
| --- | ---: | ---: | ---: | ---: |
| `__0.opt.e097b375ab77c48c.s` before | 301.903 | 302.151 | 302.250 | 125.956 |
| `__9.opt.936176690c33b205.s` | 157.647 | 158.217 | 158.585 | 65.948 |
| `__0.opt.e097b375ab77c48c.s` after | 301.754 | 302.058 | 302.206 | 125.917 |
| Empty call, selected run | 3.250 | 3.326 | 3.359 | 1.387 |

`CPU`, `REPS`, `CALLS`, and `RANDOM_CASES` configure a run. If the PMU
event cannot be opened, the benchmark reports the reason and estimates
cycles from a chain of dependent ADDs using the one-cycle-per-ADD convention.
An invalid hardware sample ends the run with an error.
