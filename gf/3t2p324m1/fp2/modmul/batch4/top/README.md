# Standalone fe3t2p324m1_xp2a1_mul4

Multiply four independent pairs in $\mathbb F_p[X]/(X^2+1)$ for $p=3\cdot 2^{324}-1$. Output slot $j$ holds the product of input slots $j$ for $0\le j<4$.

```c
void fe3t2p324m1_xp2a1_mul4(uint64_t out[48],
    const uint64_t a[48], const uint64_t b[48]);
```

Each 384-byte buffer holds four consecutive 96-byte Fp2 elements. Each element begins with six little-endian `uint64_t` limbs for the constant coefficient, followed by six limbs for the coefficient of $i$. Under AAPCS64, `x0`, `x1`, and `x2` point to
`out`, `a`, and `b`. Each input coefficient is in $[0,p)$,
each pointer is 8-byte aligned, and each pair of buffers has identical
starts or is disjoint. Inputs are readable and the output buffer is writable.
The kernel uses the original inputs for all alias patterns and writes a
canonical result to the entire output buffer. Control flow and memory
offsets are independent of the coefficient values.

## Selected artifact

| Actual test CPU | Runner | Selected artifact | Full SHA-256 |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__15.opt.3b4155442443251b.s`](cortex-a76/__15.opt.3b4155442443251b.s) | `3b4155442443251bfa1eb78ae298fe5c5225bd5ab1ec82e2bcb73ea381f1db8f` |

## Run

On AArch64 Linux, run `./do` in this directory. It builds and runs the
correctness suite before timing the selected assembly. It requires Advanced
SIMD, a GNU-compatible C compiler and assembler, Linux development headers,
a POSIX shell, and `sha256sum`. The default target is `-mcpu=cortex-a76`.

`CC` and `CPU_FLAGS` override build settings. `CPU`, `RANDOM_CASES`, `REPS`
and `CALLS` control the validation and benchmark. An optional assembly path
selects an artifact with the same symbol and arithmetic contract.

```sh
CPU=1 RANDOM_CASES=2000000 REPS=31 CALLS=200000 ./do
```

On arm64 Linux without a Cortex-A76, set `CPU_FLAGS=-march=armv8-a`
for the Docker build.

## Pi 5 measurement

Pi 5 Cortex-A76 measured **1,373.118 hardware cycles/batch**. Each run used
31 samples of 200,000 four-product batches on CPU 1. The benchmark uses unscaled user-mode cycles
from Linux `perf_event_open` and includes call and loop overhead. When the
counter cannot be opened, the runner labels its ADD-based estimates separately.

The Pi 5 build passed 2,114,578 batches with GCC 14.2.0 and GNU Assembler 2.44.

Arm64 Docker passed 314,578 batches.
