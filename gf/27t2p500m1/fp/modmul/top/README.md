# Standalone fe27t2p500m1_mul

Multiply two canonical residues modulo the 505-bit prime $q=27\cdot 2^{500}-1$.

```c
void fe27t2p500m1_mul(uint64_t out[8],
    const uint64_t a[8], const uint64_t b[8]);
```

Each 64-byte buffer consists of eight little-endian `uint64_t` limbs. Under AAPCS64, `x0`, `x1`, and `x2` point to
`out`, `a`, and `b`. Each input coefficient is in $[0,q)$,
each pointer is 8-byte aligned, and each pair of buffers has identical
starts or is disjoint. Inputs are readable and the output buffer is writable.
The kernel uses the original inputs for all alias patterns and writes a
canonical result to the entire output buffer. Control flow and memory
offsets are independent of the coefficient values.

## Selected artifact

| Actual test CPU | Runner | Selected artifact | Full SHA-256 |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__13.opt.6ad22c457f887f3a.s`](cortex-a76/__13.opt.6ad22c457f887f3a.s) | `6ad22c457f887f3a2096666f630b18dda9acac6c9348f734012096398fb809ba` |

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

## Verified on Pi 5

Pi 5 Cortex-A76 measured **238.856 hardware cycles/call** over 51 samples of
1,000,000 calls each on CPU 1. The benchmark uses unscaled user-mode cycles
from Linux `perf_event_open` and includes call and loop overhead. When the
counter cannot be opened, the runner labels its ADD-based estimates separately.

The Pi 5 build passed 2,314,246 cases with GCC 14.2.0 and GNU Assembler 2.44.
