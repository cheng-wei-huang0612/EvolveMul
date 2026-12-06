# Standalone full-width unsigned-input Fp2 Montgomery multiplier

## Contract

The symbol `fe3t2p324m1_xp2a1_montmul_ulazy_ucano` multiplies two Fp2 elements
in Montgomery form with $R=2^{384}$, $p=3\cdot 2^{324}-1$, and $i^2=-1$.
Each input coefficient is any unsigned value in $[0,R)$, including $R-1$.
The result has two canonical Montgomery coefficients in $[0,p)$. Each
96-byte buffer contains six little-endian `uint64_t` words for the constant
coefficient followed by six words for the coefficient of $i$. Buffers are
eight-byte aligned and may have identical starts or be disjoint.

## Selected artifact

| Actual test CPU | Runner | Selected artifact | Full SHA-256 |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__0.opt.b1dd7a8ce7c25e8a.s`](cortex-a76/__0.opt.b1dd7a8ce7c25e8a.s) | `b1dd7a8ce7c25e8aded9e6264bc6aaf918cbfec4d6dbef8052fd122cbb52a5d2` |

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

## Correctness and benchmark

Pi 5 Cortex-A76 measured **372.739 hardware cycles/call** over 51 samples of
1,000,000 calls each on CPU 1. The benchmark uses unscaled user-mode cycles
from Linux `perf_event_open` and includes call and loop overhead. When the
counter cannot be opened, the runner labels its ADD-based estimates separately.

The Pi 5 build passed 2,260,358 cases with GCC 14.2.0 and GNU Assembler 2.44.

Arm64 Docker passed 2,260,358 cases.
