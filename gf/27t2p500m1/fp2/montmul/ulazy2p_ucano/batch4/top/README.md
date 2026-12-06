# Standalone Fp2 batch4 Montgomery multiplication

The modulus is $p=27\cdot 2^{500}-1$ and the Montgomery radix is $R=2^{512}$.
Each call multiplies four corresponding pairs in $\mathbb F_p[X]/(X^2+1)$.
Input coefficients are in $[0,2p)$ and results use $[0,p)$. Each eight-byte-aligned buffer
holds four consecutive Fp2 elements (512 bytes total). Each element
stores the real coefficient before the imaginary coefficient, with 8 little-endian
64-bit words per coefficient. Each pair of buffers may be disjoint or share
the same start. The AAPCS64 entry is
`fe27t2p500m1_xp2a1_montmul4_ulazy2p_ucano`.

| Actual test CPU | Runner | Selected artifact | Full SHA-256 |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__2.opt.774a72ca7e55c076.s`](cortex-a76/__2.opt.774a72ca7e55c076.s) | `774a72ca7e55c076bb8a686da8420ebde35de9886aee7f9949db11a5175f3eeb` |
| Apple M4 P-core | [`apple-m4-pcore/do`](apple-m4-pcore/do) | [`__2.opt.d22c79deb3a7b7b3.s`](apple-m4-pcore/__2.opt.d22c79deb3a7b7b3.s) | `d22c79deb3a7b7b329f9135b5ded1a76fb3459ec89e116e18dad0e943a1d5aa6` |

The root [`./do`](do) selects Cortex-A76 on AArch64 Linux.
On native Apple M4 it selects P-core.

## Run

On AArch64 Linux with Advanced SIMD, use a GNU-compatible C compiler and
assembler, `sha256sum`, and a POSIX shell. On native Apple M4, use Python 3,
Apple Clang, `otool`, `ld.lld`, and `llvm-objcopy`. Each runner tests the selected
assembly before timing it. An assembly path can select another archive
with the same ABI.

```sh
# Raspberry Pi 5
CPU=1 RANDOM_CASES=500000 REPS=51 CALLS=1000000 ./cortex-a76/do

# Apple M4 P-core
REPS=51 CALLS=16384 ./apple-m4-pcore/do
```

## Correctness and benchmark

The selected packages passed 573,479 four-product batches on Pi 5,
arm64 Docker, and native Apple M4. The tests cover Montgomery residues,
exact aliases, buffer guards, and register preservation.

| CPU | Hardware cycles/batch | Hardware cycles/product |
| --- | ---: | ---: |
| Raspberry Pi 5 Cortex-A76 | 2,221.488 | 555.372 |
| Apple M4 P-core | 744.472 | 186.118 |

Linux uses pinned, unscaled hardware cycles when the counter is available
and labels its elapsed-time estimate if the counter cannot be opened.
The macOS runner measures PMU cycles on the requested core.
