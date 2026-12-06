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

The assembly is copied byte-for-byte from the archived output.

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

## Selected `__31` measurement

The selected package ran on Pi 5 CPU 1 with 51 samples of 1,000,000 calls
and pinned, unscaled hardware cycles. The median was **612.764 cycles/call**,
with a minimum of 612.368 and a 90th percentile of 612.967.

Pi 5 and arm64 Docker each passed 3,052,940 reference cases and the
D8-D15 preservation check. Pi 5 Memcheck passed 1,252,940 reference cases and the vector ABI test with zero errors.
