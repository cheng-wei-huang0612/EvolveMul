# Standalone unsigned 256-bit multiplication

Run `./do` on AArch64 Linux. It prints the selected assembly SHA-256, builds and
runs correctness tests, then builds and runs the benchmark only after tests
pass. Build/test failure returns nonzero. Build products are temporary and
removed automatically. Dependencies are an AArch64 GNU-compatible C compiler,
assembler, Linux development headers, a POSIX shell, and `sha256sum`. The package
requires no parent files, SLOTHY, Python, or custom header files.

## Selected implementation

| Actual test CPU | Runner | Selected artifact | Full SHA-256 |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__23.opt.3c6fdadabdcf07aa.s`](cortex-a76/__23.opt.3c6fdadabdcf07aa.s) | `3c6fdadabdcf07aaee7bf90b0185b8078f82055b4658f467e29ce22e326c120d` |

The root [`./do`](do) selects Cortex-A76 on AArch64 Linux.


This file is copied byte-for-byte from the immutable optimized output. Its
header records actual source/model hashes and generation settings. The source
is `mull_256bits__23`, a two-level Karatsuba implementation that computes
two complete diagonal products in NEON lanes. Each reconstruction reuses the sum of the
overlapping diagonal limbs. The kernel preserves x19-x24 in a 48-byte ABI
frame and uses fixed memory addresses and branch-free arithmetic.

```c
void mul256(uint64_t out[8], const uint64_t a[4], const uint64_t b[4]);
```

Inputs are unsigned 256-bit integers in four little-endian 64-bit limbs. The
complete unsigned 512-bit result occupies all eight output limbs. Buffers must
be disjoint and eight-byte aligned. Inputs are preserved.

## Correctness and benchmark

`common/test.c` uses an independent radix-2^32 reference. The default 267,020 cases
cover zero, one-limb, sparse, all-ones, alternating patterns, carry-heavy values,
all 65,536 pairs of single-bit operands, deterministic random inputs, and
commuted operands. Input preservation, output guards, and x19-x28 ABI state are
checked. The runner also builds `common/vector_abi.c` to test D8-D15 preservation.
The selected exact artifact passed 2,067,020 cases in each confirmation run.

Test machine: Pi 5 Cortex-A76 r4p1, Linux `6.18.39+rpt-rpi-2712`, Debian GCC
14.2.0-19 (14.2.0), GNU Binutils 2.44, glibc 2.41. Test and speed build flags:
`-O3 -std=c11 -Wall -Wextra -Werror -mcpu=cortex-a76`. The selected kernel
uses AArch64 integer and AdvSIMD instructions.

The default benchmark pins CPU 1, warms each target with 20,000 calls, and runs
31 samples of 200,000 calls over 256 deterministic input pairs. A common
register-held indirect-call loop is protected against compiler specialization.
Call, loop, output-store and wrapper costs are included. Minimum, median and
p90 are reported; empty-call overhead is measured separately without subtraction.

The primary backend is `perf_event_open`, `PERF_COUNT_HW_CPU_CYCLES`, using a
pinned calling-thread event excluding kernel/hypervisor execution. Counts are
unscaled. Zero running time or differing enabled/running times cause an error.
Wall-clock ns/call uses `CLOCK_MONOTONIC_RAW` and may include descheduling.

If opening the PMU event fails, the harness states why and runs 15 calibrations
of 20,000 loops containing 256 dependent ADDs. The explicit convention is one
dependent ADD per cycle. ADD ns/op, ns/call, and **estimated** cycles/call are
printed. Invalid hardware samples do not trigger a silent fallback. The tested
Pi 5 used hardware cycles; no ADD calibration was needed.

```sh
./do
CPU=1 REPS=51 CALLS=1000000 RANDOM_CASES=2000000 ./do
CC=cc CPU_FLAGS='-mcpu=cortex-a76' ./do
```

`REPS` must be 3-101; `CALLS` must be at least 1,000. `RANDOM_CASES` changes
only the random portion, retaining deterministic edge/bit-position coverage.
An explicit assembly path may be supplied as the first argument to `do`.

## Earlier __7 measurements, 2026-11-12

CPU 1, performance governor at 2.4 GHz, throttling `0x0`, approximately
67.5-68.6 degrees C. Normal services and other workloads remained active.
Hardware CPU cycles, 51 samples of one million calls:

| Run | Min cycles | Median cycles | p90 cycles | Median ns/call |
| --- | ---: | ---: | ---: | ---: |
| Selected confirmation 1 | 72.234 | 72.412 | 72.509 | 30.185 |
| Selected confirmation 2 | 72.235 | 72.427 | 72.640 | 30.188 |
| C schoolbook in confirmation 2 | 112.708 | 112.751 | 112.754 | 46.996 |

The selected output uses about 35.8% fewer cycles than this C baseline
(about 1.56x throughput). It is the best measured among nine newly rebuilt
original outputs. The owning kernel README contains the complete comparison and artifact
index. Standalone verification is recorded below.

## Earlier __7 standalone verification

This exact directory was copied outside the original repository to a fresh
directory on the Pi 5. Its default runner passed **2,067,020 cases**, then ran
51 samples of one million calls using hardware cycles: minimum **72.211**,
median **72.362**, p90 **72.451** cycles/call; median **30.169 ns/call**.
The C baseline median was **112.751** cycles/call. The copied artifact digest
matched the original. The temporary directory and build products were removed.

The artifact basename was shortened without changing its bytes or full digest.
The symbolic input is [__7.sym.s](../sym/__7.sym.s).

The compact-name package was independently copied outside the repository and
rerun on Pi 5: all 267,020 default cases passed, followed by 31x200,000 calls.
Hardware cycles/call were min 72.209, median 72.382, p90 72.641; median
30.168 ns/call. The C baseline median was 112.751 cycles/call. Its copied digest
matched, and the temporary package and build files were removed.

## Confirmation after ten new source variants, 2026-11-13 Taipei

The subsequent campaign qualified ten additions, `__9` through `__18`, with
2,067,020 cases for every exact accepted output. The original selected `__7`
was still fastest then; the strongest new additive schedule confirmed at 73.429
cycles/call. At that time the package retained the same selected assembly, test/reference,
benchmark and runner bytes, with no SLOTHY or parent-file dependency.

A new outside-repository copy passed **2,067,020 cases** and ran 51 samples of
1,000,000 calls, CPU 1, the same pinned unscaled user hardware-cycle backend,
workload/build flags and included overhead. Its full digest matched above.

| Target | Min cycles | Median cycles | p90 cycles | Median ns/call |
| --- | ---: | ---: | ---: | ---: |
| Selected `__7.opt.dead406418478d1e.s` | 72.221 | 72.391 | 72.486 | 30.179 |
| C schoolbook | 112.701 | 112.751 | 112.752 | 46.995 |
| Empty call | 3.000 | 3.000 | 3.000 | 1.250 |

No counter scaling, overhead subtraction or ADD calibration was used. The
temporary copy and build products were removed. The owning kernel README
keeps separate hashes, protocols and research-retention reasons for all trials.

## Earlier __19 after renewed performance search

The exact __19 output passed **2,067,020 independent correctness cases**,
guards, preserved inputs, x19-x28 ABI checks and an explicit D8-D15 check.
Its 130 text instructions include the complete 64-byte ABI wrapper and RET;
there is no computational spilling. The symbolic input is [__19.sym.s](../sym/__19.sym.s).

On Pi 5 CPU 1, pinned unscaled user hardware cycles, same workload/build flags,
51x1,000,000 calls:

| Exact output | Min cycles | Median cycles | p90 cycles | Median ns/call |
| --- | ---: | ---: | ---: | ---: |
| Selected `__19.opt.f7849ef3eb77997d.s` | 69.959 | 70.264 | 70.585 | 29.296 |
| Starting selected `__7.opt.dead406418478d1e.s` | 72.217 | 72.359 | 72.470 | 30.161 |

The confirmed reduction is **2.90%** against the exact starting best. Both
passed the same expanded suite; C median 112.751 and empty 3.000 in both runs.
Call, loop, stores and all ABI costs remain included, with no subtraction,
scaling or ADD fallback. The current package's independent copy is checked next.

The new independent outside-repository Pi 5 copy passed **2,067,020 cases** and
51x1,000,000 calls. Min/median/p90 were **70.549 / 70.668 / 70.695** hardware
cycles, median **29.457 ns/call**; C 112.751, empty 3.000. The full selected
digest matched. Both new long-run medians beat the fresh original __7 result;
the independent-copy value is reported separately. Temporary copy/builds were
removed.

## Earlier __20 selection

The exact assembly passed 2,067,020 reference cases and D8-D15 preservation
on the Pi 5 and in the ARM64 compatibility container. Pi 5 Memcheck 3.24.0
reported zero errors on 267,020 reference cases and on a separate D8-D15
check.

| Pi 5 run, 51 samples of 1,000,000 calls | Min cycles/call | Median cycles/call | p90 cycles/call | Median ns/call |
| --- | ---: | ---: | ---: | ---: |
| Prior __19, first matched run | 69.972 | 70.152 | 70.389 | 29.242 |
| Selected __20, matched run | 64.360 | 64.367 | 64.371 | 26.829 |
| Prior __19, second matched run | 69.941 | 70.178 | 70.457 | 29.258 |
| Selected __20, independent package copy | 64.356 | 64.363 | 64.368 | 26.828 |

The benchmark used pinned unscaled user-mode cycle counts on CPU 1 at 2.4 GHz
with the performance governor and throttling at 0x0. The results include
the complete function and the benchmark's indirect call and loop.

## Earlier `__21` measurement

The independent package measured **64.248 cycles/call** on Pi 5 CPU 1.
Minimum and p90 were 64.237 and 64.251. In the matched long run, the
candidate measured 64.248 with `__20` controls at 64.365 and 64.366
cycles/call. All four runs used 51 samples of 1,000,000 calls.

Pi 5 and ARM64 Docker each passed 2,067,020 reference cases and D8-D15
preservation. Pi 5 Memcheck reported zero errors on the 267,020-case
reference test and the separate vector ABI test.
[Archived assembly cycle counts](../README.md#archived-assembly-cycle-counts)

## Earlier `__22` measurement

The independent package measured **57.717 cycles/call** on Pi 5 CPU 1.
Minimum and p90 were 57.700 and 57.726. The matched A/B/A median was
57.719 with `__21` controls at 64.249 and 64.248. The runs used 51 samples
of 1,000,000 calls and pinned unscaled hardware cycles.

Native Pi 5 and ARM64 Docker each passed 2,067,020 independent cases
and D8-D15 preservation. Both Pi 5 Memcheck tests reported zero errors.
[Archived assembly cycle counts](../README.md#archived-assembly-cycle-counts)

## Selected `__23` measurement

The independent package measured **55.553 cycles/call** on Pi 5 CPU 1.
Minimum and p90 were 55.397 and 55.614. The matched A/B/A median was
55.554 with `__22` controls at 57.718 and 57.722. The runs used 51 samples
of 1,000,000 full calls and pinned unscaled hardware cycles.

Native Pi 5 and ARM64 Docker each passed 2,067,020 reference cases and
D8-D15 preservation. Both Pi 5 Memcheck tests reported zero errors.
[Archived assembly cycle counts](../README.md#archived-assembly-cycle-counts)
