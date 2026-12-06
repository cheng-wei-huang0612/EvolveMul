# Standalone fe3t2p324m1_xp2a1_montmul

```c
void fe3t2p324m1_xp2a1_montmul(uint64_t out[12],
                              const uint64_t a[12], const uint64_t b[12]);
```

The function multiplies two elements of $\mathbb F_p[X]/(X^2+1)$ with
$p=3\cdot 2^{324}-1$ and $R=2^{384}$. Each 96-byte buffer is aligned to
eight bytes. Six little-endian words hold the constant coefficient and six
hold the coefficient of $i$. Every coefficient is a canonical Montgomery
residue in $[0,p)$. The output coefficients are the two results of the
ordinary extension product multiplied by $R^{-1}$ modulo $p$. Buffer
pairs may have identical starts or be disjoint.

## Selected artifact

| Actual test CPU | Runner | Selected artifact | Full SHA-256 |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__15.opt.5a8274e0215104ea.s`](cortex-a76/__15.opt.5a8274e0215104ea.s) | `5a8274e0215104eae47a6f5d13e2ae8923454a3d6a6fef46e9800a8e5dcfb9ab` |

## Run

On AArch64 Linux, run `./do` in this directory. It builds and runs the
correctness suite before timing the selected assembly. It requires Advanced
SIMD, a GNU-compatible C compiler and assembler, Linux development headers,
a POSIX shell, and `sha256sum`. The default target is `-mcpu=cortex-a76`.

`CC` and `CPU_FLAGS` override build settings. `CPU`, `RANDOM_CASES`, `REPS`
and `CALLS` control the validation and benchmark. An optional assembly path
selects an artifact with the same symbol and arithmetic contract.

```sh
CPU=1 RANDOM_CASES=2000000 REPS=51 CALLS=1000000 ./do
```

On arm64 Linux without a Cortex-A76, set `CPU_FLAGS=-march=armv8-a`
for the Docker build.

## Recorded validation and speed

Pi 5 Cortex-A76 measured **288.440 hardware cycles/call** over 51 samples of
1,000,000 calls each on CPU 1. The benchmark uses unscaled user-mode cycles
from Linux `perf_event_open` and includes call and loop overhead. When the
counter cannot be opened, the runner labels its ADD-based estimates separately.

The Pi 5 build passed 2,115,497 cases with GCC 14.2.0 and GNU Assembler 2.44.

Arm64 Docker passed 2,115,497 cases with GCC 13.3.0, GNU Assembler
2.42 and `-march=armv8-a`.
