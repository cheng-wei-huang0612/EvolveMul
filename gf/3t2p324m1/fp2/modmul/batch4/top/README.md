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

## Artifact and build

| Actual test CPU | Runner | Selected artifact | Full SHA-256 |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__15.opt.3b4155442443251b.s`](cortex-a76/__15.opt.3b4155442443251b.s) | `3b4155442443251bfa1eb78ae298fe5c5225bd5ab1ec82e2bcb73ea381f1db8f` |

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

## Pi 5 measurement

The four products are fully unrolled. Input decoding for each of the last three slots overlaps its predecessor's two reductions.

The original batch control was `__0.opt.d8324910b2ee7de0.s`, SHA-256 `d8324910b2ee7de0a36da540e934bff5b72f6b6fa27905765c9676ab0a1bb9b6`. The four-call control passed the same 314,578-call oracle and invoked `__15.opt.a3cf9ddc882792b7.s`, SHA-256 `a3cf9ddc882792b715735ca483e64b02bf3a92dbca9912c14b616efd495cce11`, at four consecutive Fp2 offsets through a separately compiled C loop.

The portable package was copied into a fresh directory on the Pi. Its default `./do` built and verified the selected assembly before benchmarking. It passed 2,114,578 batch calls (8,458,312 products) against the independent radix-$2^{32}$ reference, including bitwise remainders, guard words, exact-buffer aliases, 8-byte alignment and AAPCS64 preservation. The same assembly passed the 314,578-call standard suite in the AArch64 Docker environment. Both environments passed another 41,061 structured batch calls with this artifact.

The Pi 5 Cortex-A76 r4p1 ran on CPU 1 with the performance governor from `2026-11-20T18:35:50Z` to `2026-11-20T18:38:08Z`. The temperatures at the two endpoints were 63.1 and 59.3 °C. Both throttle readings were `0x0`. The host ran Linux 6.18.39+rpt-rpi-2712, glibc 2.41, GCC 14.2.0-19 and GNU Assembler 2.44.

Each timed target warmed up for 20,000 calls and ran 51 samples of 300,000 four-product calls over 256 deterministic operand sets. The pinned, unscaled, user-mode Linux CPU-cycles event supplied the cycle counts. The measurement includes argument traversal, function calls, register saves and restores, the arithmetic, and result stores. The empty measurement is reported separately. Wall time uses CLOCK_MONOTONIC_RAW.

| Target in run order | Min cycles/batch | Median cycles/batch | p90 cycles/batch | Median ns/batch |
| --- | ---: | ---: | ---: | ---: |
| Original batch, before | 2,121.787 | 2,128.877 | 2,132.844 | 887.587 |
| Four single calls, before | 1,497.245 | 1,497.793 | 1,498.092 | 624.404 |
| Selected `__15.opt.3b4155442443251b.s` | 1,373.315 | 1,373.795 | 1,373.992 | 572.678 |
| Four single calls, after | 1,497.853 | 1,498.356 | 1,498.653 | 624.634 |
| Original batch, after | 2,114.880 | 2,130.170 | 2,135.090 | 888.116 |
| Empty call paired with the selected measurement | 3.251 | 3.326 | 3.367 | 1.389 |

Using the mean of the two surrounding control medians, the selected batch uses **35.49% fewer cycles** than the original batch (1.550× throughput) and **8.30% fewer cycles** than four sequential calls to the selected single-product assembly (1.090× throughput). Its amortized cost is **343.449 cycles per Fp2 product**. A single API invocation always computes four products.
