# Standalone full-width unsigned-input Fp2 Montgomery multiplier

Run `./do` on AArch64 Linux with a GNU-compatible C compiler, assembler,
`sha256sum`, and a POSIX shell. The runner prints the selected artifact digest,
tests the exact file, and benchmarks it after the tests pass.
Build products are temporary.

| Actual test CPU | Runner | Selected artifact | Full SHA-256 |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__0.opt.b1dd7a8ce7c25e8a.s`](cortex-a76/__0.opt.b1dd7a8ce7c25e8a.s) | `b1dd7a8ce7c25e8aded9e6264bc6aaf918cbfec4d6dbef8052fd122cbb52a5d2` |

The root [`./do`](do) selects Cortex-A76 on AArch64 Linux.


## Contract

The symbol `fe3t2p324m1_xp2a1_montmul_ulazy_ucano` multiplies two Fp2 elements
in Montgomery form with $R=2^{384}$, $p=3\cdot 2^{324}-1$, and $i^2=-1$.
Each input coefficient is any unsigned value in $[0,R)$, including $R-1$.
The result has two canonical Montgomery coefficients in $[0,p)$. Each
96-byte buffer contains six little-endian `uint64_t` words for the constant
coefficient followed by six words for the coefficient of $i$. Buffers are
eight-byte aligned and may have identical starts or be disjoint.

## Correctness and benchmark

The Pi 5 ran Linux `6.18.39+rpt-rpi-2712` with glibc 2.41, Debian GCC 14.2.0-19,
and GNU Assembler 2.44. The kernel uses AArch64 with Advanced SIMD. The flags
were `-O3 -std=c11 -Wall -Wextra -Werror -mcpu=cortex-a76`.

The reference uses independent radix-$2^{32}$ products, bitwise remainder,
and modular halving for the Montgomery inverse. It handles 769-bit sums
of products. The suite covers $R-1$, large multiples of $p$, single-bit
and deterministic random inputs, exact aliases, guards, and AAPCS64
register preservation. The selected artifact passed 2,260,358 cases on
the Pi 5 and again in the installed arm64 Docker environment.

```sh
CPU=1 REPS=51 CALLS=1000000 RANDOM_CASES=2000000 ./do
```

The Pi 5 used CPU 1 with the performance governor and throttle readings
of `0x0`. Each target warmed up for 20,000 calls and ran 51 samples of
1,000,000 calls over 256 deterministic full-width operand pairs. The pinned,
unscaled user-mode `perf_event_open` event counts hardware cycles with
wrapper, argument traversal, call, stores, and loop costs included.
`CLOCK_MONOTONIC_RAW` measures elapsed time.

| Target | Min cycles/call | Median cycles/call | p90 cycles/call | Median ns/call |
| --- | ---: | ---: | ---: | ---: |
| Selected assembly | 372.239 | **372.739** | 372.880 | 155.375 |
| Empty call | 3.250 | 3.282 | 3.354 | 1.367 |

If the hardware counter is unavailable, the runner reports the reason and
estimates cycles from the elapsed time of a dependent ADD chain using one
cycle per ADD as the calibration convention. The Pi 5 result above used
hardware cycles.
