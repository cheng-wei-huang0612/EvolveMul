# Standalone fe17t2p664m1_xp2a1_montmul

Run `./do` on AArch64 Linux with Advanced SIMD, a GCC-compatible C
compiler, GNU assembler, and `sha256sum`. The script builds and runs
the correctness test before starting the benchmark. Pass an assembly
path to test another artifact exporting the same symbol.

```c
void fe17t2p664m1_xp2a1_montmul(
    uint64_t out[22], const uint64_t a[22], const uint64_t b[22]);
```

The field is $\mathbb F_p[X]/(X^2+1)$ with $p=17\cdot 2^{664}-1$ and
$R=2^{704}$. Each 176-byte buffer is aligned to eight bytes. The constant
coefficient precedes the coefficient of $i$, with 11 little-endian
`uint64_t` limbs each. Each input coefficient is a Montgomery residue in
$[0,p)$. The product has Montgomery coefficients in $[0,p)$. Buffers
may have identical starts or be disjoint.

| Actual test CPU | Runner | Selected artifact | Full SHA-256 |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__0.opt.be5ba43a91fe4f40.s`](cortex-a76/__0.opt.be5ba43a91fe4f40.s) | `be5ba43a91fe4f40aa541055eca890d0c4214f7b4339d6d266c13c34a0147ff1` |

The root [`./do`](do) selects Cortex-A76 on AArch64 Linux.

## Validation and performance

The Pi 5 and arm64 Docker each passed 2,452,939 cases against the
independent schoolbook and limb-REDC references. Tests cover boundary
and random inputs, exact aliases, buffer guards, and AAPCS64 register
preservation.

```sh
CPU=1 REPS=51 CALLS=1000000 RANDOM_CASES=2000000 ./do
```

The Pi 5 timings use pinned, unscaled user-mode hardware cycles from
Linux `perf_event_open`. When the counter cannot open, the runner labels
estimated cycles separately.

The benchmark used 51 samples of one million calls over 256 deterministic
operand pairs, after 20,000 warm-up calls. Call and loop overhead is included.

| CPU | Hardware cycles/call |
| --- | ---: |
| Cortex-A76 | **1417.278** |

Set `CC` or `CPU_FLAGS` to override the compiler or CPU flags.
The arm64 Docker validation used `CPU_FLAGS=-march=armv8-a`.
