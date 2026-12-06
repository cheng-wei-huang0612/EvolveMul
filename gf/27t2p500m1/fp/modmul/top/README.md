# Standalone fe27t2p500m1_mul

Multiply two canonical residues modulo the 505-bit prime $q=27\cdot 2^{500}-1$.

```c
void fe27t2p500m1_mul(uint64_t out[8],
    const uint64_t a[8], const uint64_t b[8]);
```

Each 64-byte buffer consists of eight little-endian `uint64_t` limbs. Under AAPCS64, `x0`, `x1`, and `x2` point to
`out`, `a`, and `b`. Each input coefficient is in $[0,q)$,
each pointer is 8-byte aligned, and each pair of buffers has identical
starts or is disjoint. Inputs are readable and the output buffer is writable.
The kernel uses the original inputs for all alias patterns and writes a
canonical result to the entire output buffer. Control flow and memory
offsets are independent of the coefficient values.

## Artifact and build

| Actual test CPU | Runner | Selected artifact | Full SHA-256 |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__13.opt.6ad22c457f887f3a.s`](cortex-a76/__13.opt.6ad22c457f887f3a.s) | `6ad22c457f887f3a2096666f630b18dda9acac6c9348f734012096398fb809ba` |

The root [`./do`](do) selects Cortex-A76 on AArch64 Linux.

On AArch64 Linux, run `./do` from this directory. It prints the selected
artifact digest, builds and runs `common/test.c`, then benchmarks the same
assembly with `cortex-a76/speed.c` after the tests pass. The package needs an
AArch64 GNU-compatible C compiler and assembler, Linux development
headers, a POSIX shell, `sha256sum`, and Advanced SIMD. It builds with
`-O3 -std=c11 -Wall -Wextra -Werror -mcpu=cortex-a76` by default.
`CC` and `CPU_FLAGS` override the compiler and target flags. An explicit
assembly path can be passed to `do`.

`CPU`, `REPS`, `CALLS`, and `RANDOM_CASES` configure the run.
If opening the hardware event fails, the runner prints the reason and
estimates cycles from the elapsed time of a dependent integer ADD chain
using the one-cycle-per-ADD assumption. An invalid hardware sample ends
the run with an error.

## Verified on Pi 5

The isolated package passed 2,314,246 calls (2,314,246 products)
on Pi 5 Cortex-A76 r4p1, Linux `6.18.39+rpt-rpi-2712`, glibc 2.41, GCC 14.2.0-19 and GNU Assembler 2.44. The independent C oracle uses radix-$2^{32}$ schoolbook products and
bitwise remainders. Tests cover canonical boundaries, sparse inputs,
carry-heavy and deterministic random inputs, every exact-alias pattern,
guards, 8-byte alignment, and AAPCS64 preservation of x19-x28 and D8-D15.

To reproduce the extended verification and benchmark, use

```sh
CPU=1 REPS=51 CALLS=1000000 RANDOM_CASES=2000000 ./do
```

Each target warmed up for 20,000 calls and then ran 51 samples of 1,000,000
calls over 256 deterministic operand sets. The Linux `perf_event_open`
`PERF_COUNT_HW_CPU_CYCLES` event counted pinned, unscaled user-mode CPU cycles.
Elapsed time used `CLOCK_MONOTONIC_RAW`. Loops, argument traversal, call,
wrapper and stores are included. The empty call is measured separately.

An isolated copy of this directory ran the command above on Pi 5 CPU 1
from 17:26:48 to 17:27:09 UTC on 2026-11-20. The performance governor was
active. Temperature rose from 56.5 to 60.9 °C and both throttle checks
returned `0x0`.

| Target | Minimum cycles/call | Median cycles/call | p90 cycles/call | Median ns/call |
| --- | ---: | ---: | ---: | ---: |
| `__13.opt.6ad22c457f887f3a.s` | 238.756 | **238.856** | 238.906 | **99.565** |
| Empty call | 4.000 | 4.000 | 4.000 | 1.667 |
