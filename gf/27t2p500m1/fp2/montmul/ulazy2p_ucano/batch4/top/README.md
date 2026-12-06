# Standalone Fp2 batch4 Montgomery multiplication

The modulus is $p=27\cdot 2^{500}-1$ and the Montgomery radix is $R=2^{512}$.
Each call multiplies four corresponding pairs in $\mathbb F_p[X]/(X^2+1)$.
Input coefficients are in $[0,2p)$ and results use $[0,p)$. Each eight-byte-aligned buffer
holds four consecutive Fp2 elements (512 bytes total). Each element
stores the real coefficient before the imaginary coefficient, with 8 little-endian
64-bit words per coefficient. Each pair of buffers may be disjoint or share
the same start. The AAPCS64 entry is
`fe27t2p500m1_xp2a1_montmul4_ulazy2p_ucano`.

| Actual test CPU | Runner | Selected artifact | Full SHA-256 |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__2.opt.774a72ca7e55c076.s`](cortex-a76/__2.opt.774a72ca7e55c076.s) | `774a72ca7e55c076bb8a686da8420ebde35de9886aee7f9949db11a5175f3eeb` |
| Apple M4 P-core | [`apple-m4-pcore/do`](apple-m4-pcore/do) | [`__2.opt.d22c79deb3a7b7b3.s`](apple-m4-pcore/__2.opt.d22c79deb3a7b7b3.s) | `d22c79deb3a7b7b329f9135b5ded1a76fb3459ec89e116e18dad0e943a1d5aa6` |

The root [`./do`](do) selects Cortex-A76 on AArch64 Linux.
On native Apple M4 it selects P-core.

The four public iterations share one ABI frame. Each iteration uses the
radix-30 convolution and bit-480 Montgomery fold. Paired integer loads
supply the scalar Gauss factors directly, as in single `__5`.

## Run

The package needs an AArch64 Linux target with Advanced SIMD, a C compiler
with 128-bit integer support, a GNU-compatible assembler, `sha256sum`, and
a POSIX shell. The runner tests the linked assembly before timing it.
Reproduce the Pi 5 workload with the following command.

~~~sh
CPU=1 CPU_FLAGS=-mcpu=cortex-a76 RANDOM_CASES=500000 REPS=51 CALLS=1000000 ./do
~~~

## Validation and hardware cycle measurements

| Environment | Compiler and assembler | CPU flags | Result |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76, Linux 6.18.39+rpt-rpi-2712, glibc 2.41 | GCC 14.2.0-19, GNU Assembler 2.44 | `-mcpu=cortex-a76` | Passed |
| `cesare_ce_dev:arm64`, Ubuntu 24.04 with glibc 2.39 | GCC 13.3.0, GNU Assembler 2.42 | `-march=armv8-a` | Passed |

The independent C oracle uses four schoolbook products with limb-by-limb
Montgomery reduction per Fp2 product. It checks Montgomery identities,
lazy endpoints, sparse bits, deterministic random and carry-heavy inputs,
output bounds, every exact buffer alias, guard words and AAPCS64 register
preservation. Each environment passed 573,479 batches (2,293,916 products).
An isolated copy of this package also passed the full suite with the default
`./do` on both systems, then exercised three timing samples of 1,000 calls.
A separate default Pi run measured 2221.519 / 2221.558 / 2221.583
min/median/p90 cycles per batch and 926.095 median ns over 51 samples of
one million calls.

The Pi 5 comparison held the shared CPU 1 lock from `2026-11-22T09:03:02Z` to
`2026-11-22T09:05:32Z`. At both endpoints the governor was `performance`,
the frequency was 2.4 GHz, the temperature was 60.4 °C and the throttle
status was `0x0`. Linux `perf_event_open` measured pinned, unscaled user-mode
`PERF_COUNT_HW_CPU_CYCLES` in 51 samples of one million calls after 20,000
warm-up calls. The workload cycles through 256 deterministic batches of four
and includes loop, call, and register-save overhead. Wall time uses
`CLOCK_MONOTONIC_RAW`.

| Target | Min cycles/batch | Median cycles/batch | p90 cycles/batch | Median ns/batch |
| --- | ---: | ---: | ---: | ---: |
| Selected assembly | 2221.462 | **2221.488** | 2221.505 | 926.073 |
| Empty call | 4.000 | 4.000 | 4.000 | 1.667 |

The median cost was **555.372 cycles per Fp2 product**. The previous
`__1.opt.db3bb2d2694808ef.s` measured 2324.421 and 2324.460 cycles
per batch immediately before and after the selected artifact.

A separate comparison with the campaign's opening `__0` measured
3389.384 / 2221.507 / 3388.731 cycles per batch for `__0` / `__2` /
`__0`. The selected version took **555.377 cycles per product**, a
34.45% reduction against the mean of the two opening control medians.

The closing comparison repeated the same three files on CPU 1 from
16:44:50 to 16:48:02 UTC. The medians were 3389.047 / **2221.474** /
3388.701 cycles per batch. The selected `__2` took 555.369 cycles per
product and again reduced cycles by 34.45%. Both endpoints reported the
performance governor at 2.4 GHz with throttle flags `0x0`.

The Docker correctness run used `CPU_FLAGS=-march=armv8-a`. When the
hardware counter is unavailable, the package runner reports elapsed time
and an estimate calibrated by a dependent integer ADD chain.

## Apple M4 P-core selection

On native arm64 macOS, `./do` selects
[__2.opt.d22c79deb3a7b7b3.s](apple-m4-pcore/__2.opt.d22c79deb3a7b7b3.s) with full SHA-256
`d22c79deb3a7b7b329f9135b5ded1a76fb3459ec89e116e18dad0e943a1d5aa6`.
The native test passed all 573,479 batches, including exact aliases,
guard words, and AAPCS64 register preservation. The finalist panels
measured 744.209, 743.740, 745.467 PMU cycles per batch. The
geometric mean was **744.472 cycles per batch**, or **186.118 cycles per product**.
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
