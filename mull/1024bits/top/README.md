# Standalone 1024-bit multiplication

Run `./do` on AArch64 Linux. It builds, runs correctness tests, and benchmarks
only after those tests pass. Failures return nonzero and temporary executables
are removed. Dependencies: an AArch64 GNU-compatible C compiler/assembler,
Linux development headers, POSIX shell, and `sha256sum`. No parent files,
SLOTHY, Python, custom header files, or optimization rerun are required.

## Selected artifact

| Actual test CPU | Runner | Selected artifact | Full SHA-256 |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__31.opt.4d092e03796b4b8d.s`](cortex-a76/__31.opt.4d092e03796b4b8d.s) | `4d092e03796b4b8dfa669affd4618efabff555d99a573e5b84bab2101005b9ac` |

The root [`./do`](do) selects Cortex-A76 on AArch64 Linux.


The artifact is copied byte-for-byte from the immutable saved output. Its
header records source/model digests, pass scopes, and generation settings.

```c
void mul1024(uint64_t out[32], const uint64_t a[16], const uint64_t b[16]);
```

Unsigned little-endian 64-bit limbs, full 2048-bit result, all output limbs
written. Buffers are disjoint and eight-byte aligned; inputs are preserved.
The kernel packs thirty-six centered radix-2^29 digits per operand. One
parity split computes both diagonal evaluations in two NEON lanes and the
summed evaluation on the scalar widening multiplier. Two columns at a
time feed the signed carry pass. The fixed workspace occupies 448 bytes,
and the D8-D15 save area occupies 64 bytes. The shared audit verifies
fixed buffer offsets, workspace initialization and complete output coverage.

## Tests and measurement

The independent radix-2^32 reference covers zero, all-ones, one-limb, sparse,
alternating and carry-heavy operands, all 1,048,576 pairs of single-bit positions,
deterministic random cases, commuted operands, guards, input preservation and
x19-x28 ABI state. Default scope: 1,252,940 cases. The runner additionally
builds `common/vector_abi.c` and verifies D8-D15 preservation before benchmarking.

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
**3,052,940 correctness cases** passed:

| Target | Min cycles | Median cycles | p90 cycles | Median ns/call |
| --- | ---: | ---: | ---: | ---: |
| Selected `__8` | 822.077 | 823.928 | 824.893 | 343.486 |
| C schoolbook | 1837.869 | 1838.009 | 1838.089 | 766.215 |
| Empty call | 3.000 | 3.000 | 3.000 | 1.250 |

The preceding complete-INS variant, `__7`, measured 827.101 cycles under the
same longer protocol. The preserved Comba baseline measured 1792.012 under
the campaign's 31x200,000-call protocol. Selection uses measured hardware cycles
rather than SLOTHY estimates.

The exact package was copied outside the repository to a fresh Pi directory
and run without parent files. The unchanged suite passed **3,052,940 cases**;
51x1,000,000-call hardware measurements were min **823.767**, median **825.219**,
p90 **825.723** cycles/call and median **343.993 ns/call**. C median was 1838.134;
empty median 3.000. The copied artifact's complete digest matched. This
independently validates the selected standalone package without SLOTHY or the
repository. Temporary copies and build products are removed at completion.


## Earlier __11 selection after renewed search

The exact selected __11 passed **3,052,940 unchanged correctness cases** and
explicit D8-D15 preservation, then ran 51x1,000,000 calls on the same CPU 1
pinned unscaled user hardware-cycle backend, workload and build settings.
The preservation wrapper is included in every timed call.

| Exact artifact | Min cycles | Median cycles | p90 cycles | Median ns/call |
| --- | ---: | ---: | ---: | ---: |
| Selected `__11.opt.41995cbf2cf0fc94.s` | 802.344 | 802.810 | 803.140 | 334.652 |
| Former `__8.opt.2ac21db5a03961cd.s` | 821.576 | 825.215 | 826.351 | 344.053 |

This is **2.72% fewer hardware cycles** than the starting selected best.
New-run C median was 1838.060, empty 3.000; no overhead subtraction, scaling
or ADD fallback was used. Updated-package verification outside the repository
is recorded after its copied runner passes both correctness and vector ABI.


The updated __11 package was independently copied outside the repository on Pi 5. Its default runner passed D8-D15 preservation and **3,052,940 unchanged correctness cases**, then ran 51x1,000,000 calls: min **802.393**, median **802.836**, p90 **803.040** hardware cycles/call; median **334.656 ns/call**. C median 1838.028, empty 3.000; no scaling/subtraction/fallback. The selected full digest matched and the copy/build products were removed.

## Earlier __12 selection

The exact artifact passed **3,052,940 independent correctness cases**
and D8-D15 preservation before both timing runs. Its 64-byte ABI wrapper is
included, with no computational spills. On Pi 5 CPU 1 at 51x1,000,000 calls,
pinned unscaled user hardware cycles were min **750.270**, median **750.683**,
p90 **750.817**; median **312.923 ns/call**. C median 1838.093, empty 3.000.
No overhead subtraction, counter scaling or ADD fallback was used.

This is **9.03% fewer cycles** than starting selected __8 (825.215), and
**6.49%** below parent __11 (802.810). The owning README records all source,
model and allocation-extension hashes. Independent package verification follows.

The fresh outside-repository Pi 5 copy passed **3,052,940 cases** and D8-D15
preservation. At 51x1,000,000 calls, min/median/p90 were **750.406 / 750.718 /
750.848** hardware cycles, median **312.961 ns/call**; C 1838.066, empty 3.000.
Full selected digest matched; the copy and build products were removed.

## Selected `__31` measurement

The independent package measured **612.764 cycles/call** on Pi 5 CPU 1 at
51 samples of 1,000,000 calls. Minimum and p90 were 612.368 and 612.967.
The matched A/B/A median was 612.902 with the previous `__30` schedule
at 626.474 and 626.560 cycles/call. All runs used pinned unscaled
hardware cycles.

ARM64 Docker and native Pi 5 each passed 3,052,940 reference cases and the
D8-D15 check. Pi 5 Memcheck passed 1,252,940 reference cases and the vector
ABI check with zero errors.
[Archived assembly cycle counts](../README.md#archived-assembly-cycle-counts)
