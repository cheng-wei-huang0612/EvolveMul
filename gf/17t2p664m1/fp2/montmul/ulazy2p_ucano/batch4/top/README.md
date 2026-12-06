# Standalone Fp2 batch4 Montgomery multiplication

The modulus is $p=17\cdot2^{664}-1$, the Montgomery radix is $R=2^{704}$, and
the extension uses $X^2+1$. Each call computes four independent products
$ABR^{-1}$. Each input coefficient is in $[0,2p)$ and each output coefficient
is in $[0,p)$. Each eight-byte-aligned buffer holds four consecutive Fp2
elements, 704 bytes in total. Each element stores the real coefficient first,
with eleven little-endian 64-bit words per coefficient. Buffers may be disjoint
or share the same start. The AAPCS64 entry is
`fe17t2p664m1_xp2a1_montmul4_ulazy2p_ucano`.

| Actual test CPU | Runner | Selected artifact | Full SHA-256 |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__15.opt.8b71fb5edbbaab6f.s`](cortex-a76/__15.opt.8b71fb5edbbaab6f.s) | `8b71fb5edbbaab6fa145b3876701e85e10aa79755b001c478b2127143997b95d` |
| Apple M4 P-core | [`apple-m4-pcore/do`](apple-m4-pcore/do) | [`__14.opt.07029129cce5de93.s`](apple-m4-pcore/__14.opt.07029129cce5de93.s) | `07029129cce5de939513d4a536d5087c3a3be9860df7b90a678afe1022a9fab0` |

The root [`./do`](do) selects Cortex-A76 on AArch64 Linux.
On native Apple M4 it selects P-core.

All four products are expanded into one straight-line function with a
144-byte stack frame. It uses classic Gauss multiplication and splits each
coefficient at bit 320. With $Y=2^{320}$ and $K=17\cdot2^{24}$, the identity
$KY^2=p+1$ folds the high diagonal. A final modular division by $2^{64}$
completes the Montgomery factor. Let $C$, $D$ and $E$ be the folded real
diagonal, imaginary diagonal and sum product. With $B=2^{32}p+2^{64}$,
the kernel forms $B-D$ once and reuses it in the two positive numerators
$C+(B-D)$ and $E+(B-D-C)$. The three-word integer leaves compute their
low two-word multiplication with three products.

At each of the three slot boundaries, twelve paired SIMD digit vectors
and two three-vector native half sums carry the next real diagonal's
operands into the following slot. Pairing adjacent radix-30 digits allows
three widening products to supply the four terms of each pair. `ADDP`
forms the input sums. Subtracting both diagonal sums modulo $2^{64}$
recovers the bounded cross term even when the sum-product accumulator
wraps. Both this function and `__14` execute 564 integer multiplications
or multiply-adds per batch. The selected function uses 1,296 SIMD widening
operations and 72 `ADDP` instructions. Its parent uses 1,728 widening
operations. Their load and store counts match. The selected function
occupies 33,864 bytes and executes 8,466 instructions.

## Run

The package needs AArch64 Linux with Advanced SIMD, a C compiler with
128-bit integer support, a GNU-compatible assembler, `sha256sum` and a
POSIX shell. The following command tests the linked assembly and runs
the Pi 5 benchmark.

~~~sh
CPU=1 CPU_FLAGS=-mcpu=cortex-a76 RANDOM_CASES=500000 REPS=51 CALLS=1000000 ./do
~~~

## Validation and hardware cycle measurements

| Environment | Compiler and assembler | CPU flags | Result |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76, Linux 6.18.39+rpt-rpi-2712, glibc 2.41 | GCC 14.2.0-19, GNU Assembler 2.44 | `-mcpu=cortex-a76` | Passed |
| `cesare_ce_dev:arm64`, Ubuntu 24.04 with glibc 2.39 | GCC 13.3.0, GNU Assembler 2.42 | `-march=armv8-a` | Passed |

The independent C oracle uses four schoolbook products and limb-by-limb
Montgomery reduction per Fp2 product. It checks identities, lazy endpoints,
sparse bits, random and carry-heavy inputs, canonical output, all exact
buffer aliases, guard words and AAPCS64 register preservation. Each
environment passed 621,777 batches, or 2,487,108 individual products.

The direct Pi comparison held the shared CPU 1 lock from
`2026-11-22T15:19:17Z` to `2026-11-22T15:23:25Z`. Both endpoints
reported the performance governor, 2.4 GHz and throttle flags `0x0`.
The endpoint temperatures were 60.9 °C and 61.5 °C. Linux
`perf_event_open` measured pinned, unscaled user-mode hardware cycles.
Each pass used 20,000 warm-up calls followed by 51 samples of one
million calls over 256 deterministic batches. The cycle counts include
the benchmark loop, function call and register saves. Elapsed times use
`CLOCK_MONOTONIC_RAW`.

| Target | Min cycles/batch | Median cycles/batch | p90 cycles/batch | Median ns/batch |
| --- | ---: | ---: | ---: | ---: |
| Previous `__14`, first run | 3778.985 | 3779.434 | 3779.771 | 1575.665 |
| Selected `__15` | 3721.654 | **3721.862** | 3722.013 | 1551.663 |
| Previous `__14`, second run | 3777.618 | 3778.058 | 3778.373 | 1575.071 |
| Empty call paired with `__15` | 3.250 | 3.326 | 3.360 | 1.386 |

The selected median was **930.466 cycles per product**, saving 56.884
cycles per batch (1.51%) against the mean of the two control medians.
A second locked comparison measured 3778.446 / 3723.656 / 3780.434
cycles per batch for `__14` / `__15` / `__14`. In both comparisons,
the selected p90 was below both control minima.
The family README records the exact control and the other implementations.
[Mutation results](../README.md)

Against the opening `__0`, the same selected assembly measured 5658.947 /
3721.433 / 5660.144 cycles per batch for `__0` / `__15` / `__0`.
The selected median was **930.358 cycles per product**, a 34.25% reduction
against the mean of the two opening medians.

The standalone default passed all 621,777 batches in an isolated package
on each platform. Its separate Pi run measured 3725.254 / 3725.928 /
3726.124 min/median/p90 cycles per batch and 1553.326 median ns.

The Docker run used `CPU_FLAGS=-march=armv8-a`. When the hardware counter
is unavailable, the runner reports elapsed time and an estimate calibrated
by a dependent integer ADD chain.

## Apple M4 P-core selection

On native arm64 macOS, `./do` selects
[__14.opt.07029129cce5de93.s](apple-m4-pcore/__14.opt.07029129cce5de93.s) with full SHA-256
`07029129cce5de939513d4a536d5087c3a3be9860df7b90a678afe1022a9fab0`.
The native test passed all 621,777 batches, including exact aliases,
guard words, and AAPCS64 register preservation. The two finalist panels
measured 1493.421 and 1494.254 PMU cycles per batch. Their geometric mean
was **1493.837 cycles per batch**, or **373.459 cycles per product**.
[Full archive comparison](../README.md#archived-assembly-cycle-counts)

The native runner needs Python 3, Apple Clang with `-mcpu=apple-m4`,
`otool`, `ld.lld`, and `llvm-objcopy`. It verifies the exact linked image
and runs the native correctness suite before timing.

```sh
REPS=51 CALLS=16384 ./do
```

An optional
assembly path selects a different archive with the same entry point.
`RANDOM_CASES`, `REPS`, and `CALLS` configure the test and timing.
Set `FEEDBACK=1` to feed each output into the next call in place.
[PMU method](../../../../../../README.md#apple-m4-p-core-pmu-method)
