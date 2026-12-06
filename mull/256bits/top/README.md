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

The assembly is copied byte-for-byte from the archived output. A two-level
Karatsuba implementation computes two complete diagonal products in NEON
lanes. Each reconstruction reuses the sum of the overlapping diagonal limbs.
The kernel preserves x19-x24 in a 48-byte ABI frame and uses fixed memory
addresses and branch-free arithmetic.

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

## Selected `__23` measurement

The selected package ran on Pi 5 CPU 1 with 51 samples of 1,000,000 calls
and pinned, unscaled hardware cycles. The median was **55.553 cycles/call**,
with a minimum of 55.397 and a 90th percentile of 55.614.

Pi 5 and arm64 Docker each passed 2,067,020 reference cases and the
D8-D15 preservation check. Both Pi 5 Memcheck tests reported zero errors.
