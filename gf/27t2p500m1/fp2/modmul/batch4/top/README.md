# Standalone fe27t2p500m1_xp2a1_mul4

Multiply four independent pairs in $\mathbb F_q[X]/(X^2+1)$ for
$q=27\cdot 2^{500}-1$.

```c
void fe27t2p500m1_xp2a1_mul4(uint64_t out[64],
    const uint64_t a[64], const uint64_t b[64]);
```

Each 8-byte-aligned, 512-byte buffer contains four consecutive Fp2 elements.
Each element holds two canonical residues in $[0,q)$ with eight little-endian
`uint64_t` limbs each. The constant coefficient comes first. Each pair of
buffers has identical starts or is disjoint. The function writes four
canonical products in input order and supports exact in-place calls.
Under AAPCS64, `x0`, `x1` and `x2` carry `out`, `a` and `b`.

## Artifact and build

| Actual test CPU | Runner | Selected artifact | Full SHA-256 |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__15.opt.fec9b3f96c403517.s`](cortex-a76/__15.opt.fec9b3f96c403517.s) | `fec9b3f96c403517f653ef610fea1f8127c4c6b7f596c8eac77212bde7ce8b0a` |

The root [`./do`](do) selects Cortex-A76 on AArch64 Linux.

Run `./do` on AArch64 Linux with Advanced SIMD. It prints the selected
artifact's digest, builds and runs `common/test.c`, and runs `cortex-a76/speed.c` after that
test passes. The runner uses a GNU-compatible C compiler and assembler,
Linux development headers, a POSIX shell and `sha256sum`. It defaults to
`-O3 -std=c11 -Wall -Wextra -Werror -mcpu=cortex-a76`. `CC` and `CPU_FLAGS`
override the compiler and target flags. An explicit assembly path can be
passed to `do`.

`CPU`, `REPS`, `CALLS` and `RANDOM_CASES` configure the run. If the
hardware event cannot be opened, the runner reports the reason and
estimates cycles using a dependent integer ADD chain with the
one-cycle-per-ADD assumption. An invalid hardware sample ends the run
with an error.

## Correctness and benchmark

The selected assembly passed 2,314,247 four-product batches on Raspberry
Pi 5 and 514,247 batches in arm64 Docker. The independent reference checks
canonical and random inputs, exact aliases, buffer guards, alignment, and
AAPCS64 register preservation.

The Pi 5 result is **2,747.655 hardware cycles/batch**, or **686.914
cycles/product**. It uses pinned, unscaled user-mode hardware cycles and
includes the call and loop overhead. Use these settings for the recorded
test size and benchmark workload.

```sh
RANDOM_CASES=2000000 CPU=1 REPS=31 CALLS=200000 ./do
```
