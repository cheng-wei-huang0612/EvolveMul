# Standalone Fp2 batch4 Montgomery multiplication

The modulus is $p=3\cdot 2^{324}-1$ and the Montgomery radix is $R=2^{384}$.
Each call multiplies four corresponding pairs in $\mathbb F_p[X]/(X^2+1)$.
Input coefficients are in $[0,2p)$ and results use $[0,p)$. Each eight-byte-aligned buffer
holds four consecutive Fp2 elements (384 bytes total). Each element
stores the real coefficient before the imaginary coefficient, with 6 little-endian
64-bit words per coefficient. Each pair of buffers may be disjoint or share
the same start. The AAPCS64 entry is
`fe3t2p324m1_xp2a1_montmul4_ulazy2p_ucano`.

| Actual test CPU | Runner | Selected artifact | Full SHA-256 |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__15.opt.21c85092e4a203a2.s`](cortex-a76/__15.opt.21c85092e4a203a2.s) | `21c85092e4a203a25e95a336b7ba7ed81faea1811402479d59cec2f797ec6d7f` |
| Apple M4 P-core | [`apple-m4-pcore/do`](apple-m4-pcore/do) | [`__9.opt.8d656f3dc757e98b.s`](apple-m4-pcore/__9.opt.8d656f3dc757e98b.s) | `8d656f3dc757e98b8d8f3902634d2b196fd1b00bf54153ee19426d0ad5181dc3` |

The root [`./do`](do) selects Cortex-A76 on AArch64 Linux.
On native Apple M4 it selects P-core.

The function computes all four products in straight-line assembly.
At each of the three transitions it decodes the next left operand and
the real coefficient of the next right operand during the current product's
final rotation. Nine vector registers carry the digits across the boundary.
Three held right-input vectors are later reused for swapped Gauss factors.
The integer multiplication uses the nested three-word Karatsuba leaves from
single `__21`. Saving the link register makes room for one interpolation
correction. The common product splits into $L+2^{320}H$. Each slot
forms $3L$ by shift and add, shifts the result left by four bits, and
adds $H$. The four folds use 40 fewer native multiply-family instructions
than the multiply-based version. To obtain late digit windows, six
LDP instructions load Q-register pairs at whole-limb offsets. This
replaces twelve separate Q loads and five address additions. Twelve
EXT instructions select the required bytes.
The function has 2,435 instructions and a 160-byte frame.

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
preservation. Each environment passed 536,031 batches (2,144,124 products).

The Pi 5 comparison held the shared CPU 1 lock from 13:38:19 to
13:39:25 UTC on November 22, 2026. The endpoint temperatures were
60.4 °C and 63.1 °C.
At both endpoints the governor was `performance`, the frequency was
2.4 GHz and the throttle status was `0x0`. Linux `perf_event_open` measured pinned, unscaled user-mode
`PERF_COUNT_HW_CPU_CYCLES` in 51 samples of one million calls after 20,000
warm-up calls. The workload cycles through 256 deterministic batches of four
and includes loop, call, and register-save overhead. Wall time uses
`CLOCK_MONOTONIC_RAW`.

| Target | Min cycles/batch | Median cycles/batch | p90 cycles/batch | Median ns/batch |
| --- | ---: | ---: | ---: | ---: |
| Previous `__14`, first run | 990.034 | 990.815 | 991.303 | 413.042 |
| Selected `__15` | 989.467 | **989.600** | 989.661 | 412.538 |
| Previous `__14`, second run | 990.402 | 990.817 | 991.117 | 413.036 |
| Empty call paired with `__15` | 3.250 | 3.282 | 3.357 | 1.369 |

The median was **247.400 cycles per Fp2 product**. Both schedules use
the same recursive leaves, shift/add fold and three early coefficient
decodes per slot transition. The new loads and extracts saved 1.216
cycles per batch against the mean of the control medians. A second
comparison measured 990.727 / 989.576 / 990.871 cycles per batch,
saving 1.223 cycles. The candidate's p90 was below both control minima
in each comparison.

Against the opening `__0`, the medians were 1319.724 / 989.706 /
1319.202 cycles per batch. This is **247.427 cycles per product**
and a 24.99% reduction against the mean of the two opening medians.

The standalone default passed all 536,031 batches independently on
each platform. Its separate Pi 5 run measured 989.381 / 989.489 /
989.557 min/median/p90 cycles per batch and 412.491 median ns.

The Docker correctness run used `CPU_FLAGS=-march=armv8-a`. When the
hardware counter is unavailable, the package runner reports elapsed time
and an estimate calibrated by a dependent integer ADD chain.

## Apple M4 P-core selection

On native arm64 macOS, `./do` selects
[__9.opt.8d656f3dc757e98b.s](apple-m4-pcore/__9.opt.8d656f3dc757e98b.s) with full SHA-256
`8d656f3dc757e98b8d8f3902634d2b196fd1b00bf54153ee19426d0ad5181dc3`.
The native test passed all 536,031 batches, including exact aliases,
guard words, and AAPCS64 register preservation. The finalist panels
measured 349.618, 348.347, 350.176 PMU cycles per batch. The
geometric mean was **349.380 cycles per batch**, or **87.345 cycles per product**.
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
