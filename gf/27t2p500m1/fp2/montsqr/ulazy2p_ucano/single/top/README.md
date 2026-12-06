# Selected Fp2 Montgomery square for the 505-bit field

| Actual test CPU | Runner | Selected artifact | Full SHA-256 |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__10.opt.68b59c2da48cb244.s`](cortex-a76/__10.opt.68b59c2da48cb244.s) | `68b59c2da48cb244421e8eadc84909a03aa5e9d49e61599e57f6d0d32e1629fd` |
| Apple M4 P-core | [`apple-m4-pcore/do`](apple-m4-pcore/do) | [`__17.opt.730043136f1690c6.s`](apple-m4-pcore/__17.opt.730043136f1690c6.s) | `730043136f1690c6ddb843aa5e2bb9b6fb12fe67e9920dea3dd17e85e49b5d34` |

The root [`./do`](do) selects Cortex-A76 on AArch64 Linux.
On native Apple M4 it selects P-core.

The Cortex-A76 archive also passed correctness in arm64 Docker.

The AAPCS64 symbol is `fe27t2p500m1_xp2a1_montsqr_ulazy2p_ucano`.
It takes `out` in `x0` and `a` in `x1` and returns `void`.
Each eight-byte-aligned buffer has eight little-endian 64-bit limbs per
coefficient, the real coefficient first. Buffers may be disjoint or
identical. Each input coefficient is in $[0,2p)$ and each output coefficient
is in $[0,p)$, with Montgomery radix $R=2^{512}$.

Run `./do` on AArch64 Linux to compile, test and measure the selected artifact.
The package uses a C11 compiler, GNU-compatible AArch64 ELF assembly,
Advanced SIMD, POSIX shell utilities and Linux `perf_event_open`. It uses
an ADD-calibrated timing estimate if the PMU event is unavailable.
`CC`, `CPU_FLAGS`, `CPU`, `RANDOM_CASES`, `REPS` and `CALLS` are configurable.
The default compiler flags include `-mcpu=cortex-a76`. The arm64 Docker
validation used `CPU_FLAGS=-march=armv8-a`.

Isolated copies of this package passed 2,001,133 cases each on the Pi 5 and
in arm64 Docker. The independent schoolbook and Montgomery reference covers
boundary pairs, sparse bits and 2,000,000 deterministic random inputs.
Every vector checks separate and in-place buffers and guard words. The test
also checks callee-saved registers.

## Matched Pi 5 results

CPU 1 at the performance governor used unscaled user-only hardware cycle
counters. Each schedule ran for 51 samples of 1,000,000 calls on the same 256
deterministic lazy inputs. Reported cycles include the call and loop overhead.

| Unary call | Median cycles/call | p90 cycles/call |
| --- | ---: | ---: |
| [Square `__0`](../opt/__0.opt.ff1819199a4f16a4.s) before | 597.889 | 598.360 |
| Selected square `__10` | 461.701 | 462.158 |
| [Two-column radix-30 square `__9`](../sym/__9.sym.s) | 466.477 | 466.553 |
| Square `__0` after | 597.947 | 598.269 |

The [selected multiplication schedule](../../../../montmul/ulazy2p_ucano/single/top/README.md)
used 564.259 and 564.270 cycles per call before and after the selected square
at 463.199 cycles per call. Both used the same `mov x2, x1` and tail-branch
adapter in this separate matched comparison.

## Apple M4 P-core selection

On native arm64 macOS, `./do` selects
[__17.opt.730043136f1690c6.s](apple-m4-pcore/__17.opt.730043136f1690c6.s) with full SHA-256
`730043136f1690c6ddb843aa5e2bb9b6fb12fe67e9920dea3dd17e85e49b5d34`.
The native test passed all 2,001,133 cases, including exact aliases,
guard words, and AAPCS64 register preservation. The matched PMU
geometric means were **121.600 cycles per independent call** and
**137.656 cycles per dependent call**. These are 3.79% and 15.11%
below the previous `__16` selection in the same panels.
[Archived assembly cycle counts](../README.md#archived-assembly-cycle-counts)

The native runner needs Python 3, Apple Clang with `-mcpu=apple-m4`,
`otool`, `ld.lld`, and `llvm-objcopy`. It verifies the exact linked image
and runs the native correctness suite before timing.

```sh
REPS=51 CALLS=32768 ./do
```

An optional
assembly path selects a different archive with the same entry point.
`RANDOM_CASES`, `REPS`, and `CALLS` configure the test and timing.
Set `FEEDBACK=1` to feed each output into the next call in place.
[PMU method](../../../../../../README.md#apple-m4-p-core-pmu-method)
