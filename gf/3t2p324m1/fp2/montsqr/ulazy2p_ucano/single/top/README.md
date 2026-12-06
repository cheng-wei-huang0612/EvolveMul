# Selected Fp2 Montgomery square for the 326-bit field

The AAPCS64 symbol is `fe3t2p324m1_xp2a1_montsqr_ulazy2p_ucano`.
It takes `out` in `x0` and `a` in `x1` and returns `void`.
Each eight-byte-aligned buffer has six little-endian 64-bit limbs per
coefficient, the real coefficient first. Buffers may be disjoint or
identical. Each input coefficient is in $[0,2p)$ and each output coefficient
is in $[0,p)$, with Montgomery radix $R=2^{384}$.

## Selected artifact

| Actual test CPU | Runner | Selected artifact | Full SHA-256 |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__7.opt.f3d4af1d550467e8.s`](cortex-a76/__7.opt.f3d4af1d550467e8.s) | `f3d4af1d550467e81695c18a43cc4d50df35b1a8dcb8d96173742aeece47bc17` |
| Apple M4 P-core | [`apple-m4-pcore/do`](apple-m4-pcore/do) | [`__13.opt.110b8ec77529de5e.s`](apple-m4-pcore/__13.opt.110b8ec77529de5e.s) | `110b8ec77529de5e17b77bc1f3fd0e67ceb0488bb370c4d6fe282d5a212a6fb3` |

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

## Apple M4 P-core selection

On native Apple M4, `./do` tests and benchmarks the Apple M4 P-core
artifact. It needs Python 3, Apple Clang with `-mcpu=apple-m4`, `otool`,
`ld.lld` and `llvm-objcopy`. The runner verifies the linked instructions
and validates correctness before reading P-core cycles with `thread_selfcounts`.

```sh
RANDOM_CASES=2000000 REPS=51 CALLS=32768 ./do
```

Set `FEEDBACK=1` on Apple M4 to feed each output into the next call.

## Raspberry Pi 5

Pi 5 Cortex-A76 measured **230.786 hardware cycles/call** over 31 samples of
200,000 calls each on CPU 1. The benchmark uses unscaled user-mode cycles
from Linux `perf_event_open` and includes call and loop overhead. When the
counter cannot be opened, the runner labels its ADD-based estimates separately.

The Pi 5 build passed 2,000,775 cases with GCC 14.2.0 and GNU Assembler 2.44.

Arm64 Docker passed 2,000,775 cases.

Apple M4 P-core measured **71.916 hardware cycles/call** with independent
inputs, timing 131,072 calls at a time. The native build passed 2,000,775 cases
with Apple Clang 21.0.0.
