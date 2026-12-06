# Standalone unsigned lazy-input Fp2 Montgomery multiplier

## Contract

The public symbol is `fe3t2p324m1_xp2a1_montmul_ulazy_ucano`. It multiplies
two Fp2 elements in Montgomery form with $R=2^{384}$, $p=3\cdot 2^{324}-1$,
and $i^2=-1$. Every input coefficient is an unsigned integer in $[0,2p)$.
The result contains canonical coefficients in $[0,p)$, still in Montgomery
form. Each 96-byte buffer has six little-endian `uint64_t` words for the
constant coefficient followed by six words for the coefficient of $i$.
Buffers are eight-byte aligned and may have identical starts or be disjoint.

## Selected artifact

| Actual test CPU | Runner | Selected artifact | Full SHA-256 |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__25.opt.ef1c39b050bc0ff7.s`](cortex-a76/__25.opt.ef1c39b050bc0ff7.s) | `ef1c39b050bc0ff737a4c7d441a5d5f8e0af387d0b6d75ad24465e7c45e6762a` |
| Apple M4 P-core | [`apple-m4-pcore/do`](apple-m4-pcore/do) | [`__26.opt.889788493107889a.s`](apple-m4-pcore/__26.opt.889788493107889a.s) | `889788493107889a80a9fc6a4fdcdad3cda42b6ac463d5634cb0cbfad069dfb0` |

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

## Apple M4 P-core selection

On native Apple M4, `./do` tests and benchmarks the Apple M4 P-core
artifact. It needs Python 3, Apple Clang with `-mcpu=apple-m4`, `otool`,
`ld.lld` and `llvm-objcopy`. The runner verifies the linked instructions
and validates correctness before reading P-core cycles with `thread_selfcounts`.

```sh
RANDOM_CASES=2000000 REPS=51 CALLS=32768 ./do
```

Set `FEEDBACK=1` on Apple M4 to feed each output into the next call.

## Correctness and benchmark

Pi 5 Cortex-A76 measured **255.079 hardware cycles/call** over 51 samples of
1,000,000 calls each on CPU 1. The benchmark uses unscaled user-mode cycles
from Linux `perf_event_open` and includes call and loop overhead. When the
counter cannot be opened, the runner labels its ADD-based estimates separately.

The Pi 5 build passed 2,128,156 cases with GCC 14.2.0 and GNU Assembler 2.44.

Arm64 Docker passed 2,128,156 cases.

Apple M4 P-core measured **86.989 hardware cycles/call** with independent
inputs, timing 131,072 calls at a time. The native build passed 2,128,156 cases
with Apple Clang 21.0.0.
