# Selected Fp2 Montgomery square for the 326-bit field

| Actual test CPU | Runner | Selected artifact | Full SHA-256 |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__7.opt.f3d4af1d550467e8.s`](cortex-a76/__7.opt.f3d4af1d550467e8.s) | `f3d4af1d550467e81695c18a43cc4d50df35b1a8dcb8d96173742aeece47bc17` |
| Apple M4 P-core | [`apple-m4-pcore/do`](apple-m4-pcore/do) | [`__13.opt.110b8ec77529de5e.s`](apple-m4-pcore/__13.opt.110b8ec77529de5e.s) | `110b8ec77529de5e17b77bc1f3fd0e67ceb0488bb370c4d6fe282d5a212a6fb3` |

The root [`./do`](do) selects Cortex-A76 on AArch64 Linux.
On native Apple M4 it selects P-core.

The Cortex-A76 archive also passed correctness in arm64 Docker.

The AAPCS64 symbol is `fe3t2p324m1_xp2a1_montsqr_ulazy2p_ucano`.
It takes `out` in `x0` and `a` in `x1` and returns `void`.
Each eight-byte-aligned buffer has six little-endian 64-bit limbs per
coefficient, the real coefficient first. Buffers may be disjoint or
identical. Each input coefficient is in $[0,2p)$ and each output coefficient
is in $[0,p)$, with Montgomery radix $R=2^{384}$.

Run `./do` on AArch64 Linux to compile, test and measure the selected artifact.
The package uses a C11 compiler, GNU-compatible AArch64 ELF assembly,
Advanced SIMD, POSIX shell utilities and Linux `perf_event_open`. It uses
an ADD-calibrated timing estimate if the PMU event is unavailable.
`CC`, `CPU_FLAGS`, `CPU`, `RANDOM_CASES`, `REPS` and `CALLS` are configurable.
The default compiler flags include `-mcpu=cortex-a76`. The arm64 Docker
validation used `CPU_FLAGS=-march=armv8-a`.

Isolated copies of this package passed 2,000,775 cases each on the Pi 5 and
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
| [Square `__0`](../opt/__0.opt.5bdf2cff528628eb.s) before | 325.082 | 325.258 |
| Selected square `__7` | 230.646 | 230.677 |
| [Smaller-frame square `__9`](../sym/__9.sym.s) | 231.070 | 231.079 |
| Square `__0` after | 325.082 | 325.192 |

The [selected multiplication schedule](../../../../montmul/ulazy2p_ucano/single/top/README.md)
used 253.682 and 253.687 cycles per call before and after the selected square
at 231.354 cycles per call. Both used the same `mov x2, x1` and tail-branch
adapter in this separate matched comparison.

## Apple M4 P-core selection

On native arm64 macOS, `./do` selects
[__13.opt.110b8ec77529de5e.s](apple-m4-pcore/__13.opt.110b8ec77529de5e.s) with full SHA-256
`110b8ec77529de5e17b77bc1f3fd0e67ceb0488bb370c4d6fe282d5a212a6fb3`.
The native test passed all 2,000,775 cases, including exact aliases,
guard words, and AAPCS64 register preservation. The matched PMU panels
measured 71.919 and 71.912 cycles per call. Their geometric mean was
**71.916 cycles per call**, saving 0.600% against the opening archive.
[Archived assembly cycle counts](../README.md#archived-assembly-cycle-counts)

For in-place squaring with output fed into the next call, the scalar
archive measured **95.585 PMU cycles per call** against 119.909 for
the default in the same panels.
[Archived assembly cycle counts](../README.md#archived-assembly-cycle-counts)

```sh
FEEDBACK=1 REPS=71 CALLS=32768 ./do ../opt/__14.opt.c9bf3f3fdd4f5f2c.s
```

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
