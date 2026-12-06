# Standalone unsigned lazy-input Fp2 Montgomery multiplier

Run `./do` on AArch64 Linux with a GNU-compatible C compiler, assembler,
`sha256sum`, and a POSIX shell. The runner prints the artifact digest,
builds and runs the correctness suite, and then compiles and runs the
benchmark if correctness passes. Build products are temporary.

| Actual test CPU | Runner | Selected artifact | Full SHA-256 |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__25.opt.ef1c39b050bc0ff7.s`](cortex-a76/__25.opt.ef1c39b050bc0ff7.s) | `ef1c39b050bc0ff737a4c7d441a5d5f8e0af387d0b6d75ad24465e7c45e6762a` |
| Apple M4 P-core | [`apple-m4-pcore/do`](apple-m4-pcore/do) | [`__26.opt.889788493107889a.s`](apple-m4-pcore/__26.opt.889788493107889a.s) | `889788493107889a80a9fc6a4fdcdad3cda42b6ac463d5634cb0cbfad069dfb0` |

The root [`./do`](do) selects Cortex-A76 on AArch64 Linux.
On native Apple M4 it selects P-core.


This schedule folds the common product and both SIMD diagonals during
convolution. Each of the three scalar leaves applies subtractive Karatsuba
to its two low words and adds the terms involving the third word. For
the biased common product $C=L+2^{320}H$, the fold first forms $3L$
and then adds $(3L)2^4$ to $H$. In the nine longest radix-28 SIMD columns,
two independent accumulators collect the widening products. One vector
ADD joins each pair before its carry is consumed. The function has 633
instructions, including 51 native multiply-family operations, and a
128-byte ABI frame.

## Contract

The public symbol is `fe3t2p324m1_xp2a1_montmul_ulazy_ucano`. It multiplies
two Fp2 elements in Montgomery form with $R=2^{384}$, $p=3\cdot 2^{324}-1$,
and $i^2=-1$. Every input coefficient is an unsigned integer in $[0,2p)$.
The result contains canonical coefficients in $[0,p)$, still in Montgomery
form. Each 96-byte buffer has six little-endian `uint64_t` words for the
constant coefficient followed by six words for the coefficient of $i$.
Buffers are eight-byte aligned and may have identical starts or be disjoint.

## Correctness and benchmark

The Pi 5 run used AArch64 with Advanced SIMD, Linux `6.18.39+rpt-rpi-2712`,
glibc 2.41, Debian GCC 14.2.0-19, and GNU Assembler 2.44.
The build flags were `-O3 -std=c11 -Wall -Wextra -Werror -mcpu=cortex-a76`.

The reference uses an independent radix-$2^{32}$ product, bitwise remainder,
and modular halving to obtain the Montgomery inverse. The suite covers
canonical and lifted representatives, endpoints through $2p-1$, single-bit
and deterministic random inputs, aliases, guard words, and AAPCS64
register preservation. The selected assembly passed 2,128,156 cases on
the Pi 5 and again in the installed arm64 Docker environment.

```sh
CPU=1 REPS=51 CALLS=1000000 RANDOM_CASES=2000000 ./do
```

The repeated native comparison ran on 2026-11-22 from 12:36:04 to 12:36:20 UTC.
CPU 1 used the performance governor at 2.4 GHz. The temperature went from
60.9 °C to 62.0 °C, with throttle readings of `0x0`. Each target warmed up for
20,000 calls and ran 51 samples of
1,000,000 calls across 256 deterministic pairs with independently lifted
coefficients. The Linux `perf_event_open` event counted pinned, unscaled
user-mode hardware cycles including the wrapper, call, argument traversal,
stores, and loop. `CLOCK_MONOTONIC_RAW` measured elapsed time.

| Target | Min cycles/call | Median cycles/call | p90 cycles/call | Median ns/call |
| --- | ---: | ---: | ---: | ---: |
| Previous `__24`, first run | 255.799 | 256.036 | 256.170 | 106.736 |
| Selected `__25` | 255.010 | **255.199** | 255.253 | 106.374 |
| Previous `__24`, second run | 255.770 | 256.039 | 256.164 | 106.729 |

The parallel accumulation saved 0.84 cycles per product against the mean
of the two control medians. The first matched bracket measured 255.946 /
255.079 / 255.999. In both comparisons the new schedule's p90 was below
both control minima. The paired empty-call median in the repeated run was
3.282 cycles. Against the opening `__9` the medians were 267.114 /
255.317 / 266.572 cycles per call, a reduction of 4.32%.

The isolated default passed all 2,128,156 tests on the Pi 5 and in
arm64 Docker. Its independent 51-sample Pi run measured 254.894 /
255.174 / 255.338 min/median/p90 cycles and 106.373 median ns per call.

If the hardware counter is unavailable, `cortex-a76/speed.c` reports the reason and
estimates cycles using the elapsed time of a dependent ADD chain, assuming
one cycle per ADD. The Pi 5 result above used hardware cycles.

## Apple M4 P-core selection

On native arm64 macOS, `./do` selects
[__26.opt.889788493107889a.s](apple-m4-pcore/__26.opt.889788493107889a.s) with full SHA-256
`889788493107889a80a9fc6a4fdcdad3cda42b6ac463d5634cb0cbfad069dfb0`.
The native test passed all 2,128,156 cases, including exact aliases,
guard words, and AAPCS64 register preservation. The matched PMU panels
measured 86.963 and 87.015 cycles per call. Their geometric mean was
**86.989 cycles per call**, saving 0.310% against the opening archive.
[Archived assembly cycle counts](../README.md#archived-assembly-cycle-counts)

The native runner needs Python 3, Apple Clang with `-mcpu=apple-m4`,
`otool`, `ld.lld`, and `llvm-objcopy`. It verifies the exact linked image
and runs the native correctness suite before timing.

```sh
REPS=51 CALLS=32768 ./do
```

An optional
assembly path selects a different archive with the same entry point.
`RANDOM_CASES`, `REPS`, and `CALLS` configure the test and timing.
Set `FEEDBACK=1` to feed each output into the next call in place.
[PMU method](../../../../../../README.md#apple-m4-p-core-pmu-method)
