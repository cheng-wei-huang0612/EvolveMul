# Standalone fe17t2p664m1_xp2a1_montmul_ulazy2p_ucano

Run `./do` on AArch64 Linux with Advanced SIMD, a GCC-compatible C
compiler, GNU assembler, and `sha256sum`. The script builds and runs
the correctness test before starting the benchmark. Pass an assembly
path to test another artifact exporting the same symbol.

```c
void fe17t2p664m1_xp2a1_montmul_ulazy2p_ucano(
    uint64_t out[22], const uint64_t a[22], const uint64_t b[22]);
```

The field is $\mathbb F_p[X]/(X^2+1)$ with $p=17\cdot 2^{664}-1$ and
$R=2^{704}$. Each 176-byte buffer is aligned to eight bytes. The constant
coefficient precedes the coefficient of $i$, with 11 little-endian
`uint64_t` limbs each. Each input coefficient is a Montgomery residue in
$[0,2p)$. The product has Montgomery coefficients in $[0,p)$. Buffers
may have identical starts or be disjoint.

| Actual test CPU | Runner | Selected artifact | Full SHA-256 |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__23.opt.4c7826098b52f3d0.s`](cortex-a76/__23.opt.4c7826098b52f3d0.s) | `4c7826098b52f3d06052e0de17bee08d674b17cacdeeba8a7466f47baf261388` |
| Apple M4 P-core | [`apple-m4-pcore/do`](apple-m4-pcore/do) | [`__24.opt.2b962bb61d413dc9.s`](apple-m4-pcore/__24.opt.2b962bb61d413dc9.s) | `2b962bb61d413dc902446895dd2f3c4687b8cbbaea6fcdc0a1b621c1e1451eb7` |

The root [`./do`](do) selects Cortex-A76 on AArch64 Linux.
On native Apple M4 it selects P-core.

The kernel computes $C=a_0b_0$, $D=a_1b_1$ and
$E=(a_0+a_1)(b_0+b_1)$. Each base-field product splits at $Y=2^{320}$.
Two radix-30 SIMD diagonals run alongside the native product of the
half sums. The fold uses $K=17\cdot2^{24}$ and $KY^2=p+1$.
Multiplication by $K$ followed by division by $2^{64}$ in the field
accounts for the Montgomery factor $2^{-704}$. Let $F$ be the folded
product. The kernel forms $S=2^{32}p+2^{64}-F(D)$ once. Both $F(C)+S$
and $F(E)-F(C)+S$ are positive for the full lazy input range. The
$2^{64}$ term provides the unit bias needed after division by one word.
This removes two sign corrections and 13 instructions. Each three-word
native leaf retains the second Karatsuba split on its low 128 bits.
The function has 2,087 instructions.

On the Pi 5, Debian GCC 14.2.0-19 and GNU Assembler 2.44 built with
`-mcpu=cortex-a76` on Linux `6.18.39+rpt-rpi-2712`, glibc 2.41.
The Docker build used Ubuntu GCC 13.3.0 and GNU Assembler 2.42 with
`-march=armv8-a` in `cesare_ce_dev:arm64` (LinuxKit 6.10.14, glibc
2.39). Both builds used `-O3 -std=c11 -Wall -Wextra -Werror` and passed
2,473,478 cases, covering an independent schoolbook and limb-REDC oracle,
endpoints, single-bit and random inputs, exact aliases, buffer guards,
and AAPCS64 callee-saved register preservation.

```sh
CPU=1 REPS=51 CALLS=1000000 RANDOM_CASES=2000000 ./do
```

On November 22, 2026, a matched comparison held the CPU 1 lock on the
Pi 5 from 12:36:21 to 12:37:29 UTC. The performance governor held 2.4 GHz
and the throttle flag was zero at both endpoints. Temperatures were
60.9 °C and 62.0 °C.

| Schedule | Min cycles/call | Median cycles/call | p90 cycles/call | Median ns/call |
| --- | ---: | ---: | ---: | ---: |
| Previous `__21`, first run | 959.309 | 959.397 | 959.442 | 399.943 |
| Selected `__23` | 952.148 | **952.346** | 952.416 | 396.992 |
| Previous `__21`, second run | 959.324 | 959.383 | 959.425 | 399.928 |

The benchmark uses the pinned, unscaled user-mode hardware CPU-cycle event
and `CLOCK_MONOTONIC_RAW`. Each run took 51 samples of one million calls
over 256 deterministic operand pairs after 20,000 warm-up calls. The result
includes argument traversal, loop, call, wrapper and stores. The empty
call paired with the selected artifact measured 3.293 median cycles.
The shared complement saved 7.044 cycles per product, or 0.73%,
relative to the mean of the two `__21` medians. The direct comparison
with the opening `__8` measured 1018.656 / 952.325 / 1018.634 cycles
per call, a reduction of 6.51%.

Isolated copies running the default `./do` passed all 2,473,478 cases
in both environments. The independent Pi run measured 952.124 /
952.290 / 952.430 min/median/p90 cycles and 396.972 median ns per call.

Override `CC` or `CPU_FLAGS` for another AArch64 Linux build. If the
hardware cycle event cannot open, `cortex-a76/speed.c` reports elapsed time and
an estimated cycle count calibrated by a dependent ADD chain.

## Apple M4 P-core selection

On native arm64 macOS, `./do` selects
[__24.opt.2b962bb61d413dc9.s](apple-m4-pcore/__24.opt.2b962bb61d413dc9.s) with full SHA-256
`2b962bb61d413dc902446895dd2f3c4687b8cbbaea6fcdc0a1b621c1e1451eb7`.
It passed 2,473,478 native correctness cases, including the existing
alias, guard-word, and AAPCS64 register tests. The matched PMU panels
measured 344.629 and 344.584 cycles per call. Their geometric mean was
**344.606 cycles per call**, saving 11.348% against the opening archive.
[Archived assembly cycle counts](../README.md#archived-assembly-cycle-counts)

The native runner needs Python 3, Apple Clang with `-mcpu=apple-m4`,
`otool`, `ld.lld`, and `llvm-objcopy`. It verifies the exact linked kernel
bytes in the native test and benchmark, then times accepted P-core
intervals after correctness passes.

```sh
REPS=51 CALLS=32768 ./do
```

The optional
assembly path selects a different archive with the same entry point.
`RANDOM_CASES`, `REPS`, and `CALLS` configure the test and timing.
Set `FEEDBACK=1` to feed each output into the next call in place.
[PMU method](../../../../../../README.md#apple-m4-p-core-pmu-method)
