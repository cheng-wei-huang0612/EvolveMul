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

The Pi 5 build used Linux 6.18.39+rpt-rpi-2712, glibc 2.41, GCC 14.2.0
and GNU Assembler 2.44. The second correctness build used the existing
AArch64 Docker image on the Apple-hosted LinuxKit 6.10.14 VM (CPU implementer
`0x61`, guest part `0x000`), with glibc 2.39, GCC 13.3.0, GNU Assembler
2.42 and `CPU_FLAGS=-march=armv8-a`.

`CPU`, `REPS`, `CALLS` and `RANDOM_CASES` configure the run. If the
hardware event cannot be opened, the runner reports the reason and
estimates cycles using a dependent integer ADD chain with the
one-cycle-per-ADD assumption. An invalid hardware sample ends the run
with an error.

## Pi 5 verification and benchmark

The isolated package passed **2,314,247 four-product batches (9,256,988
products)** on Raspberry Pi 5 Cortex-A76 r4p1. The same assembly also
passed 514,247 batches (2,056,988 products) in AArch64 Docker. The independent
radix-2^32 schoolbook reference and bitwise remainders cover canonical, sparse,
carry-heavy and random inputs, all exact aliases, memory guards, 8-byte alignment
and AAPCS64 preservation of x19–x28 and D8–D15.

On Pi 5 CPU 1, the performance governor and pinned, unscaled user-mode
hardware cycle counter gave the following results from 19:16:48 to
19:19:25 UTC on 2026-11-20. The benchmark includes each call, wrapper, public loop and
traversal of 256 deterministic input sets. Each target warmed up for 20,000
calls and ran 31 samples of 200,000 calls. The runner measures elapsed time
with `CLOCK_MONOTONIC_RAW`. Temperature rose from 57.1 to 60.4 °C.
Both throttle readings were zero.

| Assembly | Minimum cycles/batch | Median cycles/batch | p90 cycles/batch | Median ns/batch |
| --- | ---: | ---: | ---: | ---: |
| Selected standalone `__15` | 2745.095 | **2747.655** | 2748.008 | 1145.403 |
| Original `__0` | 4072.797 | **4073.098** | 4073.279 | 1697.969 |
| Selected `__15`, repeated | 2746.051 | **2747.797** | 2748.139 | 1145.463 |

The standalone median is **686.914 cycles per Fp2 product**, a **32.54%**
cycle reduction relative to the original baseline. The table reports the
complete four-product call cost. The separate empty-call median was 4.001 cycles.
