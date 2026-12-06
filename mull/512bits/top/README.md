# Standalone 512-bit multiplication

Run `./do` on AArch64 Linux. It builds, runs correctness tests, and benchmarks
only after those tests pass. Failures return nonzero and temporary executables
are removed. Dependencies: an AArch64 GNU-compatible C compiler/assembler,
Linux development headers, POSIX shell, and `sha256sum`. No parent files,
SLOTHY, Python, custom header files, or optimization rerun are required.

## Selected artifact

| Actual test CPU | Runner | Selected artifact | Full SHA-256 |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__15.opt.afd8aa31c08e2498.s`](cortex-a76/__15.opt.afd8aa31c08e2498.s) | `afd8aa31c08e249887eca5fd397892ae817bdd376f53c4fb53bc9844b1358cb4` |

The root [`./do`](do) selects Cortex-A76 on AArch64 Linux.


The artifact is copied byte-for-byte from the immutable saved output. Its
header records source/model digests, pass scopes, and generation settings.

```c
void mul512(uint64_t out[16], const uint64_t a[8], const uint64_t b[8]);
```

Unsigned little-endian 64-bit limbs, full 1024-bit result, all output limbs
written. Buffers are disjoint and eight-byte aligned; inputs are preserved.
The kernel decodes five groups of centered radix-2^30 digits with overlapping
vector windows and arithmetic rounding shifts. Two parity splits distribute
the multiplication between the NEON and scalar widening instructions.
Integer registers hold row and carry state. The function uses fixed addresses
and a 144-byte save area for x19-x28 and D8-D15.

## Tests and measurement

The independent radix-2^32 reference covers zero, all-ones, one-limb, sparse,
alternating and carry-heavy operands, all 262,144 pairs of single-bit positions,
deterministic random cases, commuted operands, guards, input preservation and
x19-x28 ABI state. Default scope: 464,300 cases. The runner also builds
`common/vector_abi.c` to test D8-D15 preservation.

Validated with Debian GCC 14.2.0-19, GNU Binutils 2.44, glibc 2.41 on Pi 5,
Linux `6.18.39+rpt-rpi-2712`. Flags:
`-O3 -std=c11 -Wall -Wextra -Werror -mcpu=cortex-a76`.
The kernel requires AArch64 with FP/AdvSIMD, including register FMOV and INS.
Those features are present on the tested CPU; the build flags enable them.

The default workload pins CPU 1, warms each target with 20,000 calls, and runs
31 samples of 200,000 calls through 256 deterministic input pairs. A common
register-held indirect call prevents compiler specialization. Calls, loop and
stores are included. Empty overhead is measured separately without subtraction.

The primary backend is a pinned, thread-scoped Linux perf CPU-cycle event:
`PERF_COUNT_HW_CPU_CYCLES`, user space only, excluding kernel/hypervisor.
Multiplexing or zero running time causes an error; no scaling is performed.
Wall-clock ns/call uses `CLOCK_MONOTONIC_RAW` and is reported separately.

Only if opening the hardware event fails does the program state the reason
and use ADD calibration: 15 samples, 20,000 loops of 256 dependent ADDs, assuming
one dependent ADD per cycle. It prints ADD ns/op, ns/call, and **estimated**
cycles/call. Invalid hardware samples do not silently trigger a fallback.
Actual Pi 5 tests used hardware cycles without ADD calibration.

```sh
./do
CPU=1 REPS=51 CALLS=1000000 RANDOM_CASES=2000000 ./do
CC=cc CPU_FLAGS='-mcpu=cortex-a76' ./do
```

`REPS` must be 3-101 and `CALLS` at least 1,000. `RANDOM_CASES` changes only
the random portion, retaining deterministic coverage. An explicit saved
assembly path may be passed as the first argument.

## Earlier __8 result and standalone verification

2026-11-12, CPU 1, performance governor, 2.4 GHz, no throttling. Normal services
remain active. Longer confirmation used 51 samples of 1,000,000 calls after
**2,264,300 correctness cases** passed:

| Target | Min cycles | Median cycles | p90 cycles | Median ns/call |
| --- | ---: | ---: | ---: | ---: |
| Selected `__8` | 244.571 | 245.414 | 245.779 | 102.290 |
| C schoolbook | 452.741 | 452.931 | 453.080 | 188.786 |
| Empty call | 3.000 | 3.000 | 3.000 | 1.250 |

The closest earlier whole-width NEON variant, `__6`, measured 248.987 cycles
under the same longer protocol. The preserved Comba baseline measured 448.003
under the campaign's 31x200,000-call protocol. Selection uses actual hardware
cycles rather than SLOTHY estimates.

After network maintenance, the exact package was copied outside the repository
to a fresh Pi directory and run without parent files. The unchanged suite passed
**2,264,300 cases**; 51x1,000,000-call hardware measurements were min **244.939**,
median **245.457**, p90 **245.778** cycles/call and median **102.322 ns/call**.
C median was 453.069; empty median 3.000. The artifact's complete digest matched.
This validates the selected standalone package independently of SLOTHY and the
repository. Temporary copies and build products are removed at completion.


## Earlier __11 selection after renewed search

The exact selected `__11` passed **2,264,300 correctness cases** and explicit
D8-D15 preservation, then completed 51x1,000,000 calls on the same CPU 1
hardware-cycle backend, workload and build settings. It has no stack or
computational spills. The former __8 remains preserved in the owning artifact
index and is excluded from this small selected-only package.

| Exact artifact | Min cycles | Median cycles | p90 cycles | Median ns/call |
| --- | ---: | ---: | ---: | ---: |
| Selected `__11.opt.63e4b21085335afd.s` | 227.960 | 228.406 | 228.666 | 95.215 |
| Former `__8.opt.05714f34efdc36aa.s` | 244.830 | 245.240 | 245.503 | 102.231 |

This is **6.86% fewer hardware cycles** than the starting selected best,
including the same call/loop/store costs, with no subtraction or counter scaling.
New-run C median was 453.025 cycles and empty median 3.000. Updated-package
verification outside the repository is recorded after its copied runner passes.


The updated __11 standalone package was copied outside the repository on Pi 5. Its default runner passed **2,264,300 cases**, then ran 51x1,000,000 calls using the same hardware backend: min **228.040**, median **228.371**, p90 **228.648** cycles/call; median **95.195 ns/call**. C median 453.046, empty 3.000. Full selected digest matched; the independent copy and executables were removed.

## Earlier __13 selection

The exact artifact passed 2,264,300 independent correctness cases and
D8-D15 preservation before timing on Pi 5 CPU 1. It uses no stack or spills.
At 51x1,000,000 calls, pinned unscaled user hardware cycles were min **216.487**,
median **218.102**, p90 **219.063**; median **90.930 ns/call**. C median was
453.034, empty 3.000. No overhead subtraction or fallback was used.

This is **11.07% fewer cycles** than the exact starting selected __8 (245.240)
and 0.99% below the longer __12 result (220.289). The owning README records
all source/extension hashes and intermediate retained results.

The updated package passed **2,264,300 cases** from a fresh outside-repository
Pi 5 copy. With the same 51x1,000,000-call protocol: min **216.421**, median
**217.778**, p90 **219.158** hardware cycles, median **90.819 ns/call**.
C median 452.981, empty 3.000. The complete selected digest matched; temporary
copy and executables were removed.

## Earlier `__14` measurement

With 51 samples of 1,000,000 calls on Pi 5 CPU 1, the independent package
measured **207.513 cycles/call**. Minimum and p90 were 207.491 and 207.519
cycles/call. Median wall time was 86.494 ns/call. The matched A/B/A median
was 207.517 cycles/call with `__13` controls at 217.907 and 217.931.

Pi 5 and ARM64 Docker each passed 2,264,300 reference cases and D8-D15
preservation. Pi 5 Memcheck covered 464,300 reference cases and the
vector ABI test. Both reported zero errors.
[Archived assembly cycle counts](../README.md#archived-assembly-cycle-counts)

## Selected `__15` measurement

The independent Pi 5 package measured **201.670 cycles/call** at 51 samples
of 1,000,000 calls. Minimum and p90 were 200.647 and 202.050, and median
wall time was 84.072 ns/call. The matched A/B/A median was 201.932 with
`__14` controls at 207.514 and 207.513.

Native Pi 5 and ARM64 Docker each passed 2,264,300 reference cases and
D8-D15 preservation. Pi 5 Valgrind 3.24.0 Memcheck reported zero errors
for both the reference and vector ABI tests.
[Archived assembly cycle counts](../README.md#archived-assembly-cycle-counts)
