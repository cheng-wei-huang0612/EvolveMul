# Standalone fe3t2p324m1_xp2a1_mul

Multiply in $\mathbb F_p[X]/(X^2+1)$ for $p=3\cdot2^{324}-1$.

```c
void fe3t2p324m1_xp2a1_mul(uint64_t out[12],
                          const uint64_t a[12], const uint64_t b[12]);
```

Each 96-byte buffer is aligned to eight bytes. Six little-endian limbs
hold the constant coefficient, followed by six limbs for the coefficient
of $X$. The caller provides canonical unsigned coefficients in `[0,p)`
and the result has the same range. Buffers may be disjoint or have identical
starts, including three equal pointers.

## Selected artifact

| Actual test CPU | Runner | Selected artifact | Full SHA-256 |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__15.opt.a3cf9ddc882792b7.s`](cortex-a76/__15.opt.a3cf9ddc882792b7.s) | `a3cf9ddc882792b715735ca483e64b02bf3a92dbca9912c14b616efd495cce11` |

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

Pi 5 Cortex-A76 measured **372.256 hardware cycles/call** over 51 samples of
1,000,000 calls each on CPU 1. The benchmark uses unscaled user-mode cycles
from Linux `perf_event_open` and includes call and loop overhead. When the
counter cannot be opened, the runner labels its ADD-based estimates separately.

The Pi 5 build passed 2,115,493 cases with GCC 14.2.0 and GNU Assembler 2.44.

Arm64 Docker passed 2,115,493 cases with GCC 13.3.0, GNU Assembler
2.42 and `-march=armv8-a`.
