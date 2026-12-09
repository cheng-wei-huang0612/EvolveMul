# Standalone Fp2 Montgomery square

The [kernel contract](../README.md) describes the AAPCS64 entry point,
the 96-byte coefficient-pair layout and the input and output
range of `[0, 2p)`.

## Selected artifact

| Actual test CPU | Runner | Selected artifact | Full SHA-256 |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__9.opt.0ecb9a403b601909.s`](cortex-a76/__9.opt.0ecb9a403b601909.s) | `0ecb9a403b60190985ccc57e25e9a0beab19b74c1aa5df45ee998315a0c6ef5e` |
| Apple M4 P-core | [`apple-m4-pcore/do`](apple-m4-pcore/do) | [`__20.opt.7f295b6d651e0388.s`](apple-m4-pcore/__20.opt.7f295b6d651e0388.s) | `7f295b6d651e0388086ac7d9efea24157e046080fc67910c8729e6a13ecf9679` |
| Apple M4 E-core | [`apple-m4-ecore/do`](apple-m4-ecore/do) | [`__21.opt.28f3b676ba1be752.s`](apple-m4-ecore/__21.opt.28f3b676ba1be752.s) | `28f3b676ba1be75247d8a4acd8f1633583aae8d1027bc931e8d1198af2d019c1` |

## Run

On AArch64 Linux, run `./do` in this directory. It builds and runs the
correctness suite before timing the selected assembly. It requires Advanced
SIMD, a GNU-compatible C compiler and assembler, Linux development headers,
a POSIX shell, and `sha256sum`. The default target is `-mcpu=cortex-a76`.

`CC` and `CPU_FLAGS` override build settings. `CPU`, `RANDOM_CASES`, `REPS`
and `CALLS` control the validation and benchmark. An optional assembly path
selects an artifact with the same symbol and arithmetic contract.

```sh
CPU=1 RANDOM_CASES=2000000 REPS=51 CALLS=1000000 ./do
```

For correctness only on arm64 Linux, use `TEST_ONLY=1`. The same test runs
in an arm64 Docker container with an AArch64 compiler and toolchain.

```sh
TEST_ONLY=1 CPU_FLAGS=-march=armv8-a+simd ./do
```

On native Apple M4, the root runner selects P-core. Use
`./apple-m4-ecore/do` for E-core. To repeat the native correctness check
of the Cortex-A76 archive on P-core, run
`python3 -B common/m4_kernel_image.py cortex-a76/__9.opt.0ecb9a403b601909.s`.

## Standalone verification

| Actual CPU | Correctness cases | Median hardware cycles/call |
| --- | ---: | ---: |
| Pi 5 Cortex-A76 | 2,001,287 | 215.580 |
| Apple M4 P-core | 2,001,287 | 69.746 |
| Apple M4 E-core | 2,001,287 | 113.939 |

Pi 5 Cortex-A76 used 51 samples of 1,000,000 calls each on CPU 1.
The benchmark uses unscaled user-mode cycles
from Linux `perf_event_open` and includes call and loop overhead. When the
counter cannot be opened, the runner labels its ADD-based estimates separately.

The Pi 5 build passed 2,001,287 cases with GCC 14.2.0 and GNU Assembler 2.44.

Arm64 Docker and native Apple M4 each passed 2,001,287 cases.
That earlier M4 run checked correctness.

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
| Apple M4 P-core | 71.631 | 71.800 | 32,768 | 2,001,287 |
| Apple M4 E-core | 123.547 | 123.442 | 65,536 | 2,001,287 |

The standalone package measurements use 51 PMU samples over 256
deterministic inputs with independent calls. Select `FEEDBACK=1` to
measure dependent calls. `RANDOM_CASES`, `REPS`, and `CALLS` control
the run. An optional assembly path selects a compatible archive.

[Archive comparison and validation](../README.md#apple-m4-core-selections-2026-12-07)

## Apple M4 E-core research selection 16 fe5365db, 2026-12-08

The selected archive measured **122.276 PMU cycles/call** in the paired
comparison, 1.04% below the frozen incumbent. Its standalone
package passed 2,001,287 correctness cases and measured 122.476 PMU
cycles/call with 51 samples of 65,536 independent calls.

Run `taskpolicy -l 0 -t 0 ./do` for P-core and
`taskpolicy -c background ./apple-m4-ecore/do` for E-core. The
benchmark warms and verifies thread residency before collecting samples
and filters retired-instruction counts against a calibrated reference.
The measurement includes the entire kernel, call and loop.

[Paired results and provenance](../README.md#apple-m4-e-core-research-selection-16-fe5365db-2026-12-08)

## Apple M4 P-core research selection 17 c3974160, 2026-12-08

The selected archive measured **71.148 PMU cycles/call** in the paired
comparison, 0.67% below the frozen incumbent. Its standalone
package passed 2,001,287 correctness cases and measured 70.844 PMU
cycles/call with 51 samples of 32,768 independent calls.

Run `taskpolicy -l 0 -t 0 ./do` for P-core and
`taskpolicy -c background ./apple-m4-ecore/do` for E-core. The
benchmark warms and verifies thread residency before collecting samples
and filters retired-instruction counts against a calibrated reference.
The measurement includes the entire kernel, call and loop.

[Paired results and provenance](../README.md#apple-m4-p-core-research-selection-17-c3974160-2026-12-08)

## Apple M4 E-core research selection 18 b37d8c6c, 2026-12-08

The selected archive measured **119.143 PMU cycles/call** in the paired
comparison, 2.56% below the frozen incumbent. Its standalone
package passed 2,001,287 correctness cases and measured 119.329 PMU
cycles/call with 51 samples of 65,536 independent calls.

Run `taskpolicy -l 0 -t 0 ./do` for P-core and
`taskpolicy -c background ./apple-m4-ecore/do` for E-core. The
benchmark warms and verifies thread residency before collecting samples
and filters retired-instruction counts against a calibrated reference.
The measurement includes the entire kernel, call and loop.

[Paired results and provenance](../README.md#apple-m4-e-core-research-selection-18-b37d8c6c-2026-12-08)

## Apple M4 E-core research selection 19 045730b8, 2026-12-08

The selected archive measured **115.418 PMU cycles/call** in the paired
comparison, 3.24% below the frozen incumbent. Its standalone
package passed 2,001,287 correctness cases and measured 115.946 PMU
cycles/call with 51 samples of 65,536 independent calls.

Run `taskpolicy -l 0 -t 0 ./do` for P-core and
`taskpolicy -c background ./apple-m4-ecore/do` for E-core. The
benchmark warms and verifies thread residency before collecting samples
and filters retired-instruction counts against a calibrated reference.
The measurement includes the entire kernel, call and loop.

[Paired results and provenance](../README.md#apple-m4-e-core-research-selection-19-045730b8-2026-12-08)

## Apple M4 P-core research selection 20 7f295b6d, 2026-12-08

The selected archive measured **69.298 PMU cycles/call** in the paired
comparison, 2.60% below the previous selection. Its standalone
package passed 2,001,287 correctness cases and measured 69.746 PMU
cycles/call with 51 samples of 32,768 independent calls.

Run `taskpolicy -l 0 -t 0 ./do` for P-core and
`taskpolicy -c background ./apple-m4-ecore/do` for E-core. The
benchmark warms and verifies thread residency before collecting samples
and filters retired-instruction counts against a calibrated reference.
The measurement includes the entire kernel, call and loop.

[Paired results and provenance](../README.md#apple-m4-p-core-research-selection-20-7f295b6d-2026-12-08)

## Apple M4 E-core research selection 21 28f3b676, 2026-12-08

The selected archive measured **113.460 PMU cycles/call** in the paired
comparison, 1.25% below the previous selection. Its standalone
package passed 2,001,287 correctness cases and measured 113.939 PMU
cycles/call with 51 samples of 65,536 independent calls.

Run `taskpolicy -l 0 -t 0 ./do` for P-core and
`taskpolicy -c background ./apple-m4-ecore/do` for E-core. The
benchmark warms and verifies thread residency before collecting samples
and filters retired-instruction counts against a calibrated reference.
The measurement includes the entire kernel, call and loop.

[Paired results and provenance](../README.md#apple-m4-e-core-research-selection-21-28f3b676-2026-12-08)
