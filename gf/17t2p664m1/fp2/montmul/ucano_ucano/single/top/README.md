# Standalone fe17t2p664m1_xp2a1_montmul

Run `./do` on AArch64 Linux with Advanced SIMD, a GCC-compatible C
compiler, GNU assembler, and `sha256sum`. The script builds and runs
the correctness test before starting the benchmark. Pass an assembly
path to test another artifact exporting the same symbol.

```c
void fe17t2p664m1_xp2a1_montmul(
    uint64_t out[22], const uint64_t a[22], const uint64_t b[22]);
```

The field is $\mathbb F_p[X]/(X^2+1)$ with $p=17\cdot 2^{664}-1$ and
$R=2^{704}$. Each 176-byte buffer is aligned to eight bytes. The constant
coefficient precedes the coefficient of $i$, with 11 little-endian
`uint64_t` limbs each. Each input coefficient is a Montgomery residue in
$[0,p)$. The product has Montgomery coefficients in $[0,p)$. Buffers
may have identical starts or be disjoint.

| Actual test CPU | Runner | Selected artifact | Full SHA-256 |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__0.opt.be5ba43a91fe4f40.s`](cortex-a76/__0.opt.be5ba43a91fe4f40.s) | `be5ba43a91fe4f40aa541055eca890d0c4214f7b4339d6d266c13c34a0147ff1` |

The root [`./do`](do) selects Cortex-A76 on AArch64 Linux.

On the Pi 5, Debian GCC 14.2.0-19 and GNU Assembler 2.44 built with
`-mcpu=cortex-a76` on Linux `6.18.39+rpt-rpi-2712`, glibc 2.41.
The Docker build used Ubuntu GCC 13.3.0 and GNU Assembler 2.42 with
`-march=armv8-a` in `cesare_ce_dev:arm64` (LinuxKit 6.10.14, glibc
2.39). Both builds used `-O3 -std=c11 -Wall -Wextra -Werror` and passed
2,452,939 cases, covering an independent schoolbook and limb-REDC oracle,
endpoints, single-bit and random inputs, exact aliases, buffer guards,
and AAPCS64 callee-saved register preservation.

```sh
CPU=1 REPS=51 CALLS=1000000 RANDOM_CASES=2000000 ./do
```

The isolated run on the Pi 5 pinned the benchmark to CPU 1 with the
performance governor. It measured **1417.278 median cycles/call**
(1416.583 min, 1417.528 p90) and 590.803 median ns/call. It used the pinned,
unscaled user-mode hardware CPU-cycle event and `CLOCK_MONOTONIC_RAW`.
There were 51 samples of one million calls over 256 deterministic operand
pairs, after 20,000 warm-up calls. The result includes argument traversal,
loop, call, wrapper and stores. The empty call had a median of 3.330 cycles.

Override `CC` or `CPU_FLAGS` for another AArch64 Linux build. If the
hardware cycle event cannot open, `cortex-a76/speed.c` reports elapsed time and
an estimated cycle count calibrated by a dependent ADD chain.
