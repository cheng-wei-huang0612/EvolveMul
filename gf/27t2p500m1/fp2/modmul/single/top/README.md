# Standalone fe27t2p500m1_xp2a1_mul

Multiply in $\mathbb F_q[X]/(X^2+1)$ for $q=27\cdot 2^{500}-1$. For $a=a_0+a_1i$ and $b=b_0+b_1i$, the two canonical output coefficients are $a_0b_0-a_1b_1$ and $a_0b_1+a_1b_0$ modulo $q$.

```c
void fe27t2p500m1_xp2a1_mul(uint64_t out[16],
    const uint64_t a[16], const uint64_t b[16]);
```

Each 128-byte buffer holds the eight little-endian `uint64_t` limbs of the constant coefficient, followed by the eight limbs of the coefficient of $i$. Under AAPCS64, `x0`, `x1`, and `x2` point to
`out`, `a`, and `b`. Each input coefficient is in $[0,q)$,
each pointer is 8-byte aligned, and each pair of buffers has identical
starts or is disjoint. Inputs are readable and the output buffer is writable.
The kernel uses the original inputs for all alias patterns and writes a
canonical result to the entire output buffer. Control flow and memory
offsets are independent of the coefficient values.

## Artifact and build

| Actual test CPU | Runner | Selected artifact | Full SHA-256 |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__12.opt.e5d8b0cc8964e612.s`](cortex-a76/__12.opt.e5d8b0cc8964e612.s) | `e5d8b0cc8964e61213c2141af50704498d4e986ede1fb91d6d12730d1e564cec` |

The root [`./do`](do) selects Cortex-A76 on AArch64 Linux.

On AArch64 Linux, run `./do` from this directory. It prints the selected
artifact digest, builds and runs `common/test.c`, then benchmarks the same
assembly with `cortex-a76/speed.c` after the tests pass. The package needs an
AArch64 GNU-compatible C compiler and assembler, Linux development
headers, a POSIX shell, `sha256sum`, and Advanced SIMD. It builds with
`-O3 -std=c11 -Wall -Wextra -Werror -mcpu=cortex-a76` by default.
`CC` and `CPU_FLAGS` override the compiler and target flags. An explicit
assembly path can be passed to `do`.

`CPU`, `REPS`, `CALLS`, and `RANDOM_CASES` configure the run.
If opening the hardware event fails, the runner prints the reason and
estimates cycles from the elapsed time of a dependent integer ADD chain
using the one-cycle-per-ADD assumption. An invalid hardware sample ends
the run with an error.

## Correctness and benchmark

The selected assembly passed 2,314,247 calls on Raspberry Pi 5 and
514,247 calls in arm64 Docker. The independent reference checks boundary
and random inputs, exact aliases, buffer guards, and AAPCS64 register
preservation.

The recorded Raspberry Pi 5 result is **708.102 hardware cycles/call**.
The benchmark uses pinned, unscaled user-mode cycles and includes call and
loop overhead. These settings run the expanded test suite and a 51-sample
benchmark.

```sh
RANDOM_CASES=2000000 CPU=1 REPS=51 CALLS=1000000 ./do
```
