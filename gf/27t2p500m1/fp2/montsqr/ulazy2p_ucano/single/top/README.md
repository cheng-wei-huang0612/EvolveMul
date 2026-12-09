# Selected Fp2 Montgomery square for the 505-bit field

| Actual test CPU | Runner | Selected artifact | Full SHA-256 |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__10.opt.68b59c2da48cb244.s`](cortex-a76/__10.opt.68b59c2da48cb244.s) | `68b59c2da48cb244421e8eadc84909a03aa5e9d49e61599e57f6d0d32e1629fd` |
| Apple M4 P-core | [`apple-m4-pcore/do`](apple-m4-pcore/do) | [`__19.opt.5958257a629795dd.s`](apple-m4-pcore/__19.opt.5958257a629795dd.s) | `5958257a629795dd4d9ca6bd0e07ed1261130a4692f5368d841e998f99739b13` |
| Apple M4 E-core | [`apple-m4-ecore/do`](apple-m4-ecore/do) | [`__20.opt.8f4258098f7adcd8.s`](apple-m4-ecore/__20.opt.8f4258098f7adcd8.s) | `8f4258098f7adcd83039c214ed56b98cac526100c86883df9e67f5866207e317` |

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

## Run on Apple M4

The native runner needs Python 3, Apple Clang with `-mcpu=apple-m4`,
`otool`, `ld.lld`, and `llvm-objcopy`. It verifies the linked instruction bytes
and runs the native correctness suite before timing.

```sh
REPS=51 CALLS=32768 ./apple-m4-pcore/do
REPS=51 CALLS=65536 ./apple-m4-ecore/do
```

An assembly path selects a different archive with the same entry point.
`RANDOM_CASES`, `REPS`, and `CALLS` configure the run. `FEEDBACK=1` measures
dependent calls.

## Standalone verification

| Actual CPU | Correctness cases | Median hardware cycles/call |
| --- | ---: | ---: |
| Pi 5 Cortex-A76 | 2,001,133 | 461.607 |
| Apple M4 P-core | 2,001,133 | 116.249 |
| Apple M4 E-core | 2,001,133 | 234.226 |

The figures are for independent calls using hardware cycle counters.
On Pi 5, the benchmark uses 51 samples of 1,000,000 calls and includes
call and loop overhead.

## Hardware cycle results

| CPU | Hardware cycles/call |
| --- | ---: |
| Earlier Apple M4 P-core `__17.opt.730043136f1690c6.s` | 121.600 |

The earlier Apple M4 archive passed the same 2,001,133-case native test suite.

## Apple M4 core selections, 2026-12-07

Run `./do` or [`./apple-m4-pcore/do`](apple-m4-pcore/do) on native Apple M4.
Use [`./apple-m4-ecore/do`](apple-m4-ecore/do) for E-core.
On AArch64 Linux, `./do` dispatches to the Cortex-A76 runner.
Both M4 runners use Python 3, Apple Clang with `-mcpu=apple-m4`,
`ld.lld`, `llvm-objcopy`, and `otool`. They verify the linked bytes and
run the packaged correctness suite before timing.

The table records the initial selections from December 7.

| Target | Matched PMU cycles/call | Standalone PMU cycles/call | Calls per sample | Correctness cases |
| --- | ---: | ---: | ---: | ---: |
| Apple M4 P-core | 121.869 | 121.605 | 32,768 | 2,001,133 |
| Apple M4 E-core | 250.678 | 250.411 | 65,536 | 2,001,133 |

The standalone package measurements use 51 PMU samples over 256
deterministic inputs with independent calls. Select `FEEDBACK=1` to
measure dependent calls. `RANDOM_CASES`, `REPS`, and `CALLS` control
the run. An optional assembly path selects a compatible archive.

[Archive comparison and validation](../README.md#apple-m4-core-selections-2026-12-07)

## Apple M4 P-core research selection 18 b08fd2f2, 2026-12-08

The P-core runner selects the EXTR-doubled CIOS square. On native Apple M4
it measured **119.769 PMU cycles/call** in the paired comparison,
1.71% below the frozen December 7 selection. The standalone
package passed 2,001,133 cases and measured
118.574 PMU cycles/call with 51 samples of 32,768
independent calls.

For P-core, launch with `taskpolicy -l 0 -t 0 ./do`. For E-core, use
`taskpolicy -c background ./apple-m4-ecore/do`. The native benchmark
warms the requested core and admits timing only after residency and
retired-instruction filtering. The measurement covers the entire call
and benchmark loop.

[Paired comparison and artifact provenance](../README.md#apple-m4-p-core-research-selection-18-b08fd2f2-2026-12-08)

## Apple M4 P-core research selection 19 5958257a, 2026-12-08

The selected archive measured **116.217 PMU cycles/call** in the paired
comparison, 2.97% below the frozen incumbent. Its standalone
package passed 2,001,133 correctness cases and measured 116.249 PMU
cycles/call with 51 samples of 32,768 independent calls.

Run `taskpolicy -l 0 -t 0 ./do` for P-core and
`taskpolicy -c background ./apple-m4-ecore/do` for E-core. The
benchmark warms and verifies thread residency before collecting samples
and filters retired-instruction counts against a calibrated reference.
The measurement includes the entire kernel, call and loop.

[Paired results and provenance](../README.md#apple-m4-p-core-research-selection-19-5958257a-2026-12-08)

## Apple M4 E-core research selection 20 8f425809, 2026-12-08

The selected archive measured **233.336 PMU cycles/call** in the paired
comparison, 6.90% below the previous selection. Its standalone
package passed 2,001,133 correctness cases and measured 234.226 PMU
cycles/call with 51 samples of 65,536 independent calls.

Run `taskpolicy -l 0 -t 0 ./do` for P-core and
`taskpolicy -c background ./apple-m4-ecore/do` for E-core. The
benchmark warms and verifies thread residency before collecting samples
and filters retired-instruction counts against a calibrated reference.
The measurement includes the entire kernel, call and loop.

[Paired results and provenance](../README.md#apple-m4-e-core-research-selection-20-8f425809-2026-12-08)
