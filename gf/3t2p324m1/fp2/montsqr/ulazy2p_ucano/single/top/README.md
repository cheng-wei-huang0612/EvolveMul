# Selected Fp2 Montgomery square for the 326-bit field

The AAPCS64 symbol is `fe3t2p324m1_xp2a1_montsqr_ulazy2p_ucano`.
It takes `out` in `x0` and `a` in `x1` and returns `void`.
Each eight-byte-aligned buffer has six little-endian 64-bit limbs per
coefficient, the real coefficient first. Buffers may be disjoint or
identical. Each input coefficient is in $[0,2p)$ and each output coefficient
is in $[0,p)$, with Montgomery radix $R=2^{384}$.

## Selected artifact

| Actual test CPU | Runner | Selected artifact | Full SHA-256 |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__7.opt.f3d4af1d550467e8.s`](cortex-a76/__7.opt.f3d4af1d550467e8.s) | `f3d4af1d550467e81695c18a43cc4d50df35b1a8dcb8d96173742aeece47bc17` |
| Apple M4 P-core | [`apple-m4-pcore/do`](apple-m4-pcore/do) | [`__16.opt.fc5a1dd9707ada6e.s`](apple-m4-pcore/__16.opt.fc5a1dd9707ada6e.s) | `fc5a1dd9707ada6ee79af4e5a9e78dd20d12fb8646880e4b7c7e03883ec80cb5` |
| Apple M4 E-core | [`apple-m4-ecore/do`](apple-m4-ecore/do) | [`__15.opt.bc65cc6880054d5f.s`](apple-m4-ecore/__15.opt.bc65cc6880054d5f.s) | `bc65cc6880054d5f86a1db2a9a5fbf0971f360f5bf011c91a21578545d9d2302` |

## Run

On AArch64 Linux, run `./do` in this directory. It builds and runs the
correctness suite before timing the selected assembly. It requires Advanced
SIMD, a GNU-compatible C compiler and assembler, Linux development headers,
a POSIX shell, and `sha256sum`. The default target is `-mcpu=cortex-a76`.

`CC` and `CPU_FLAGS` override build settings. `CPU`, `RANDOM_CASES`, `REPS`
and `CALLS` control the validation and benchmark. An optional assembly path
selects an artifact with the same symbol and arithmetic contract.

```sh
CPU=1 RANDOM_CASES=2000000 REPS=31 CALLS=200000 ./do
```

On arm64 Linux without a Cortex-A76, set `CPU_FLAGS=-march=armv8-a`
for the Docker build.

## Run on Apple M4

On native Apple M4, `./do` tests and benchmarks the Apple M4 P-core
archive. Use `./apple-m4-ecore/do` for E-core. The runners need Python 3,
Apple Clang with `-mcpu=apple-m4`, `otool`, `ld.lld`, and `llvm-objcopy`.
They verify the linked instructions and validate correctness before reading
the selected core's cycles with `thread_selfcounts`.

```sh
RANDOM_CASES=2000000 REPS=51 CALLS=32768 ./do
RANDOM_CASES=2000000 REPS=51 CALLS=65536 ./apple-m4-ecore/do
```

Set `FEEDBACK=1` on Apple M4 to feed each output into the next call.

## Standalone verification

| Actual CPU | Correctness cases | Median hardware cycles/call |
| --- | ---: | ---: |
| Pi 5 Cortex-A76 | 2,000,775 | 230.786 |
| Apple M4 P-core | 2,000,775 | 71.177 |
| Apple M4 E-core | 2,000,775 | 126.472 |

The Apple M4 medians use 51 samples of independent calls with 256
deterministic inputs. They include call and loop overhead.

## Raspberry Pi 5

Pi 5 Cortex-A76 used 31 samples of 200,000 calls each on CPU 1.
The benchmark uses unscaled user-mode cycles
from Linux `perf_event_open` and includes call and loop overhead. When the
counter cannot be opened, the runner labels its ADD-based estimates separately.

The Pi 5 build passed 2,000,775 cases with GCC 14.2.0 and GNU Assembler 2.44.

Arm64 Docker passed 2,000,775 cases.

The earlier Apple M4 P-core archive `__13.opt.110b8ec77529de5e.s` measured **71.916 hardware cycles/call** with independent
inputs, timing 131,072 calls at a time. The native build passed 2,000,775 cases
with Apple Clang 21.0.0.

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
| Apple M4 P-core | 71.857 | 71.877 | 32,768 | 2,000,775 |
| Apple M4 E-core | 131.267 | 131.132 | 65,536 | 2,000,775 |

The standalone package measurements use 51 PMU samples over 256
deterministic inputs with independent calls. Select `FEEDBACK=1` to
measure dependent calls. `RANDOM_CASES`, `REPS`, and `CALLS` control
the run. An optional assembly path selects a compatible archive.

[Archive comparison and validation](../README.md#apple-m4-core-selections-2026-12-07)

## Apple M4 E-core research selection 15 bc65cc68, 2026-12-08

The selected archive measured **126.529 PMU cycles/call** in the paired
comparison, 3.57% below the frozen incumbent. Its standalone
package passed 2,000,775 correctness cases and measured 126.472 PMU
cycles/call with 51 samples of 65,536 independent calls.

Run `taskpolicy -l 0 -t 0 ./do` for P-core and
`taskpolicy -c background ./apple-m4-ecore/do` for E-core. The
benchmark warms and verifies thread residency before collecting samples
and filters retired-instruction counts against a calibrated reference.
The measurement includes the entire kernel, call and loop.

[Paired results and provenance](../README.md#apple-m4-e-core-research-selection-15-bc65cc68-2026-12-08)

## Apple M4 P-core research selection 16 fc5a1dd9, 2026-12-08

The selected archive measured **71.165 PMU cycles/call** in the paired
comparison, 1.06% below the frozen incumbent. Its standalone
package passed 2,000,775 correctness cases and measured 71.177 PMU
cycles/call with 51 samples of 32,768 independent calls.

Run `taskpolicy -l 0 -t 0 ./do` for P-core and
`taskpolicy -c background ./apple-m4-ecore/do` for E-core. The
benchmark warms and verifies thread residency before collecting samples
and filters retired-instruction counts against a calibrated reference.
The measurement includes the entire kernel, call and loop.

[Paired results and provenance](../README.md#apple-m4-p-core-research-selection-16-fc5a1dd9-2026-12-08)
