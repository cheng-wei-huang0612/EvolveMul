# Selected Fp2 Montgomery square for the 669-bit field

| Actual test CPU | Runner | Selected artifact | Full SHA-256 |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__7.opt.a8d4cde348230330.s`](cortex-a76/__7.opt.a8d4cde348230330.s) | `a8d4cde348230330eff568deb73c3243822b2845d9d302486b2fb8eaebe721fd` |
| Apple M4 P-core | [`apple-m4-pcore/do`](apple-m4-pcore/do) | [`__13.opt.c0c2602b2a1b4f2f.s`](apple-m4-pcore/__13.opt.c0c2602b2a1b4f2f.s) | `c0c2602b2a1b4f2faecf779c1428b6d4e37fb3317c4693f4e6f5573c7d710fe9` |

The root [`./do`](do) selects Cortex-A76 on AArch64 Linux.
On native Apple M4 it selects P-core.

The Cortex-A76 archive also passed correctness in arm64 Docker.

The AAPCS64 symbol is `fe17t2p664m1_xp2a1_montsqr_ulazy2p_ucano`.
It takes `out` in `x0` and `a` in `x1` and returns `void`.
Each eight-byte-aligned buffer has eleven little-endian 64-bit limbs per
coefficient, the real coefficient first. Buffers may be disjoint or
identical. Each input coefficient is in $[0,2p)$ and each output coefficient
is in $[0,p)$, with Montgomery radix $R=2^{704}$.

Run `./do` on AArch64 Linux to compile, test and measure the selected artifact.
The package uses a C11 compiler, GNU-compatible AArch64 ELF assembly,
Advanced SIMD, POSIX shell utilities and Linux `perf_event_open`. It uses
an ADD-calibrated timing estimate if the PMU event is unavailable.
`CC`, `CPU_FLAGS`, `CPU`, `RANDOM_CASES`, `REPS` and `CALLS` are configurable.
The default compiler flags include `-mcpu=cortex-a76`. The arm64 Docker
validation used `CPU_FLAGS=-march=armv8-a`.

Isolated copies of this package passed 2,001,461 cases each on the Pi 5 and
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
| [Square `__0`](../opt/__0.opt.553b7486ea1f0db4.s) before | 957.895 | 958.135 |
| Selected square `__7` | 616.000 | 616.107 |
| [Native-window square `__6`](../sym/__6.sym.s) | 625.792 | 625.909 |
| Square `__0` after | 957.871 | 958.108 |

The [selected multiplication schedule](../../../../montmul/ulazy2p_ucano/single/top/README.md)
used 951.291 and 951.327 cycles per call before and after the selected square
at 615.064 cycles per call. Both used the same `mov x2, x1` and tail-branch
adapter in this separate matched comparison.

## Apple M4 P-core selection

On native arm64 macOS, `./do` selects
[__13.opt.c0c2602b2a1b4f2f.s](apple-m4-pcore/__13.opt.c0c2602b2a1b4f2f.s) with full SHA-256
`c0c2602b2a1b4f2faecf779c1428b6d4e37fb3317c4693f4e6f5573c7d710fe9`.
The native test passed all 2,001,461 cases, including exact aliases,
guard words, and AAPCS64 register preservation. The matched PMU
geometric means were **208.864 cycles per independent call** and
**223.068 cycles per dependent call**. These are 5.65% and 3.56%
below the previous `__12` selection in the same panels.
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
