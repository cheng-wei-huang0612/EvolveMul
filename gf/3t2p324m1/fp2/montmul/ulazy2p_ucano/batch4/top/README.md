# Standalone Fp2 batch4 Montgomery multiplication

The modulus is $p=3\cdot 2^{324}-1$ and the Montgomery radix is $R=2^{384}$.
Each call multiplies four corresponding pairs in $\mathbb F_p[X]/(X^2+1)$.
Input coefficients are in $[0,2p)$ and results use $[0,p)$. Each eight-byte-aligned buffer
holds four consecutive Fp2 elements (384 bytes total). Each element
stores the real coefficient before the imaginary coefficient, with 6 little-endian
64-bit words per coefficient. Each pair of buffers may be disjoint or share
the same start. The AAPCS64 entry is
`fe3t2p324m1_xp2a1_montmul4_ulazy2p_ucano`.

## Selected artifact

| Actual test CPU | Runner | Selected artifact | Full SHA-256 |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__15.opt.21c85092e4a203a2.s`](cortex-a76/__15.opt.21c85092e4a203a2.s) | `21c85092e4a203a25e95a336b7ba7ed81faea1811402479d59cec2f797ec6d7f` |
| Apple M4 P-core | [`apple-m4-pcore/do`](apple-m4-pcore/do) | [`__9.opt.8d656f3dc757e98b.s`](apple-m4-pcore/__9.opt.8d656f3dc757e98b.s) | `8d656f3dc757e98b8d8f3902634d2b196fd1b00bf54153ee19426d0ad5181dc3` |

## Run

On AArch64 Linux, run `./do` in this directory. It builds and runs the
correctness suite before timing the selected assembly. It requires Advanced
SIMD, a GNU-compatible C compiler and assembler, Linux development headers,
a POSIX shell, and `sha256sum`. The default target is `-mcpu=cortex-a76`.

`CC` and `CPU_FLAGS` override build settings. `CPU`, `RANDOM_CASES`, `REPS`
and `CALLS` control the validation and benchmark. An optional assembly path
selects an artifact with the same symbol and arithmetic contract.

```sh
CPU=1 RANDOM_CASES=500000 REPS=51 CALLS=1000000 ./do
```

On arm64 Linux without a Cortex-A76, set `CPU_FLAGS=-march=armv8-a`
for the Docker build.

## Apple M4 P-core selection

On native Apple M4, `./do` tests and benchmarks the Apple M4 P-core
artifact. It needs Python 3, Apple Clang with `-mcpu=apple-m4`, `otool`,
`ld.lld` and `llvm-objcopy`. The runner verifies the linked instructions
and validates correctness before reading P-core cycles with `thread_selfcounts`.

```sh
RANDOM_CASES=500000 REPS=51 CALLS=16384 ./do
```

Set `FEEDBACK=1` on Apple M4 to feed each output into the next call.

## Validation and hardware cycle measurements

Pi 5 Cortex-A76 measured **989.600 hardware cycles/batch** over 51 samples of
1,000,000 four-product batches each on CPU 1. The benchmark uses unscaled user-mode cycles
from Linux `perf_event_open` and includes call and loop overhead. When the
counter cannot be opened, the runner labels its ADD-based estimates separately.

The Pi 5 build passed 536,031 batches with GCC 14.2.0 and GNU Assembler 2.44.

Arm64 Docker passed 536,031 batches with GCC 13.3.0, GNU Assembler
2.42 and `-march=armv8-a`.

Apple M4 P-core measured **349.380 hardware cycles/batch** with independent
inputs, timing 65,536 or 32,768 batches at a time. The native build passed
536,031 batches with Apple Clang 21.0.0.
