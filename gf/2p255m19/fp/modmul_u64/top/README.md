# Standalone fe25519_mul_u64

This AArch64 Linux package computes `AB mod p` for `p = 2^255 - 19`.
Run `./do` from this directory. It prints the assembly digest, builds
and runs the correctness suite, then builds and runs the benchmark after
the suite passes. A failed build or test exits nonzero.

```c
void fe25519_mul_u64(uint64_t out[4], const uint64_t a[4], uint64_t b);
```

A is a canonical field element. B accepts every uint64_t, including UINT64_MAX. The entry registers x0 and x1 carry out and a. The value of b is in x2.

The caller supplies field elements in `[0, p)`. The result in `out` is also
in `[0, p)`. A field element occupies 32 bytes in four little-endian
64-bit limbs at an 8-byte-aligned address. Each input buffer and the output
buffer may be identical or disjoint. Input values come from the state at
function entry, including for an in-place call.

## Selected artifact

| Actual test CPU | Runner | Selected artifact | Full SHA-256 |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__2.opt.de1553bdce85a9e2.s`](cortex-a76/__2.opt.de1553bdce85a9e2.s) | `de1553bdce85a9e26bbebb1df5626d0ce3443be1da1f903a59972744afc282cf` |

The root [`./do`](do) selects Cortex-A76 on AArch64 Linux.

The selected artifact uses AArch64 integer and ASIMD instructions. The harness needs ASIMD for
the ABI test, a GNU-compatible C compiler and assembler, Linux
development headers, a POSIX shell, and `sha256sum`. The runner defaults
to `-mcpu=cortex-a76` and uses `-O3 -std=c11 -Wall -Wextra -Werror`.
`CC` and `CPU_FLAGS` can override the compiler and CPU flags. An explicit
assembly path can be supplied as the first argument to `do`.

## Original __0 standalone run

The original `__0` package was copied to a fresh directory on Pi 5 and passed **217,806**
checks with Debian GCC 14.2.0-19, GNU Assembler 2.44 and glibc 2.41 under
Linux `6.18.39+rpt-rpi-2712`. The reference uses a radix-2^32 product and
bitwise division by p. Tests cover boundary residues, bit positions,
200,000 deterministic random cases, same-address inputs and outputs,
guards, and preservation of x19–x28 and D8–D15. That original artifact passed
the functional suite in the `cesare_ce_dev:arm64` container.

The Pi 5 run pinned CPU 1, warmed each target for 20,000 calls and took
31 samples of 200,000 calls over 256 operand sets. Hardware cycles came
from the pinned, unscaled user-mode Linux `perf_event_open` CPU-cycle
event. Elapsed time used `CLOCK_MONOTONIC_RAW`. Call, loop, argument
traversal and stores are included in the reported cycles.

| Target | Min cycles/call | Median cycles/call | p90 cycles/call | Median ns/call |
| --- | ---: | ---: | ---: | ---: |
| `fe25519_mul_u64` | 43.890 | 44.387 | 44.518 | 18.507 |
| Empty call | 4.001 | 4.001 | 4.002 | 1.667 |

`CPU`, `REPS`, `CALLS`, and `RANDOM_CASES` set the CPU, sample count,
calls per sample, and number of random cases. If opening the PMU event
fails, `cortex-a76/speed.c` prints the reason and estimates cycles using the
convention of one cycle per dependent ADD. It also prints the measured
ADD ns/op and elapsed ns/call. An invalid PMU sample ends the run with
an error.

## Current standalone verification

The independent `top/` package ran on Pi 5 from 2026-11-20T03:34:59Z to
2026-11-20T03:35:25Z in the four-kernel batch. The default `do` selected
`__2.opt.de1553bdce85a9e2.s`, which has full SHA-256 `de1553bdce85a9e26bbebb1df5626d0ce3443be1da1f903a59972744afc282cf` and matches the
`opt/` copy. It passed **2,017,806** cases with `RANDOM_CASES=2000000`,
then timed 51 samples of 1,000,000 calls on CPU 1. It used the pinned
unscaled hardware-event backend with call, loop, and store costs included.
The batch started at 57.1 °C and finished at 60.9 °C with
`throttled=0x0` at both ends.
The same exact artifact passed 217,806 cases with
`-march=armv8-a` in `cesare_ce_dev:arm64`, GCC 13.3.0, GNU Assembler 2.42,
and glibc 2.39 under AArch64 LinuxKit 6.10.14.

| Run | Artifact | Min cycles/call | Median cycles/call | p90 cycles/call | Median ns/call |
| --- | --- | ---: | ---: | ---: | ---: |
| Selected | `__2.opt.de1553bdce85a9e2.s` | 29.884 | 29.961 | 30.011 | 12.488 |
| Empty call | | 4.000 | 4.000 | 4.000 | 1.667 |
