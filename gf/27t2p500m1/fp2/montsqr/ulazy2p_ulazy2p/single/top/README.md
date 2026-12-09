# Standalone Fp2 Montgomery square

The [kernel contract](../README.md) describes the AAPCS64 entry point,
the 128-byte coefficient-pair layout and the input and output
range of `[0, 2p)`.

| Actual test CPU | Runner | Selected artifact | Full SHA-256 |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__15.opt.fef7a6191c0b62dd.s`](common/artifacts/__15.opt.fef7a6191c0b62dd.s) | `fef7a6191c0b62dd5e2f87dd61d7a3c5a0c44f95cabef113c45e7f75adddc70e` |
| Apple M4 P-core | [`apple-m4-pcore/do`](apple-m4-pcore/do) | [`__17.opt.221a126d60f7d6aa.s`](apple-m4-pcore/__17.opt.221a126d60f7d6aa.s) | `221a126d60f7d6aade83fdc0f4abfb1d70738e538221814b2afbce7b44dfe809` |
| Apple M4 E-core | [`apple-m4-ecore/do`](apple-m4-ecore/do) | [`__18.opt.1a29672d2de322fc.s`](apple-m4-ecore/__18.opt.1a29672d2de322fc.s) | `1a29672d2de322fc8a10f65ab77775b2b4db9ee5dd40d98732600ecad6443709` |

The root [`./do`](do) selects Cortex-A76 on AArch64 Linux.
On native Apple M4, the root runner selects P-core.

Run `./do` inside this directory. It uses the archive selected for the host.
An optional argument selects another hash-named archive with the same ABI.

- **Pi 5** uses an AArch64 GNU-compatible compiler, assembler, POSIX shell
  and `sha256sum`. The runner defaults to `-mcpu=cortex-a76`. It builds
  and runs `common/test.c` before building and running `cortex-a76/speed.c`. A build or
  correctness failure exits nonzero. `CPU`, `REPS` and `CALLS` default to
  1, 51 and 1,000,000. It reports pinned, unscaled user hardware cycles per
  call via `perf_event_open`. When the counter is unavailable, the
  reported ADD-calibrated cycle estimate uses one dependent ADD per
  cycle and includes the elapsed ns/call and ADD ns/op.
- **arm64 Docker** can run the same correctness suite with
  `TEST_ONLY=1 CPU_FLAGS=-march=armv8-a+simd ./do`.
- **Cortex-A76 archive on Apple M4** can be checked with
  `python3 -B common/m4_kernel_image.py common/artifacts/__15.opt.fef7a6191c0b62dd.s`.
  The native correctness check uses the shared
  ELF-to-Mach-O loader. The loader needs Python 3, Apple Clang with
  `-mcpu=apple-m4`, `ld.lld`, `llvm-objcopy` and `otool`. It verifies
  the exact linked instruction bytes. The suite verifies P-core residency
  for each correctness block and replays that block with the same inputs
  if the thread migrates.

Each platform uses 2,000,000 deterministic random inputs by default
(`RANDOM_CASES`), plus edge, alias, register and feedback exercises.
The package uses temporary build directories.

## Standalone verification

| Actual CPU | Correctness cases | Median hardware cycles/call |
| --- | ---: | ---: |
| Pi 5 Cortex-A76 | 2,001,645 | 423.303 |
| Apple M4 P-core | 2,001,645 | 111.590 |
| Apple M4 E-core | 2,001,645 | 227.982 |

The Cortex-A76 archive passed 2,001,645 correctness cases on Pi 5,
in arm64 Docker, and on native Apple M4.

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
| Apple M4 P-core | 124.359 | 124.526 | 32,768 | 2,001,645 |
| Apple M4 E-core | 237.993 | 237.939 | 65,536 | 2,001,645 |

The standalone package measurements use 51 PMU samples over 256
deterministic inputs with independent calls. Select `FEEDBACK=1` to
measure dependent calls. `RANDOM_CASES`, `REPS`, and `CALLS` control
the run. An optional assembly path selects a compatible archive.

[Archive comparison and validation](../README.md#apple-m4-core-selections-2026-12-07)

## Apple M4 P-core research selection 16 ab932da9, 2026-12-08

The P-core runner selects the EXTR-doubled CIOS square. On native Apple M4
it measured **115.488 PMU cycles/call** in the paired comparison,
7.08% below the frozen December 7 selection. The standalone
package passed 2,001,645 cases and measured
114.824 PMU cycles/call with 51 samples of 32,768
independent calls.

For P-core, launch with `taskpolicy -l 0 -t 0 ./do`. For E-core, use
`taskpolicy -c background ./apple-m4-ecore/do`. The native benchmark
warms the requested core and admits timing only after residency and
retired-instruction filtering. The measurement covers the entire call
and benchmark loop.

[Paired comparison and artifact provenance](../README.md#apple-m4-p-core-research-selection-16-ab932da9-2026-12-08)

## Apple M4 P-core research selection 17 221a126d, 2026-12-08

The selected archive measured **111.359 PMU cycles/call** in the paired
comparison, 3.58% below the frozen incumbent. Its standalone
package passed 2,001,645 correctness cases and measured 111.590 PMU
cycles/call with 51 samples of 32,768 independent calls.

Run `taskpolicy -l 0 -t 0 ./do` for P-core and
`taskpolicy -c background ./apple-m4-ecore/do` for E-core. The
benchmark warms and verifies thread residency before collecting samples
and filters retired-instruction counts against a calibrated reference.
The measurement includes the entire kernel, call and loop.

[Paired results and provenance](../README.md#apple-m4-p-core-research-selection-17-221a126d-2026-12-08)

## Apple M4 E-core research selection 18 1a29672d, 2026-12-08

The selected archive measured **227.119 PMU cycles/call** in the paired
comparison, 4.57% below the previous selection. Its standalone
package passed 2,001,645 correctness cases and measured 227.982 PMU
cycles/call with 51 samples of 65,536 independent calls.

Run `taskpolicy -l 0 -t 0 ./do` for P-core and
`taskpolicy -c background ./apple-m4-ecore/do` for E-core. The
benchmark warms and verifies thread residency before collecting samples
and filters retired-instruction counts against a calibrated reference.
The measurement includes the entire kernel, call and loop.

[Paired results and provenance](../README.md#apple-m4-e-core-research-selection-18-1a29672d-2026-12-08)
