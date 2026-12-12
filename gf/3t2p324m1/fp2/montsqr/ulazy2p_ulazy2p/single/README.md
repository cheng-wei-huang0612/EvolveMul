# fe3t2p324m1_xp2a1_montsqr_ulazy2p_ulazy2p

## ABI

Registers `x0` (`out`), `x1` (`a`) carry the arguments in order under AAPCS64. All
arguments are buffer pointers.

```c
void fe3t2p324m1_xp2a1_montsqr_ulazy2p_ulazy2p(
    uint64_t out[12],
    const uint64_t a[12]);
```

Work in $\mathbb F_p[i]$ with $p=3\cdot 2^{324} - 1$ and $i^2=-1$. An Fp2 element stores
the real coefficient followed by the coefficient of $i$, with 6 little-endian 64-bit
limbs each. The Montgomery radix is $R=2^{384}$.

### Preconditions

- Each pointer covers 96 valid bytes, readable for input and writable for output, with
  eight-byte alignment. Buffer pairs may have identical start addresses or be disjoint.
- Each input coefficient is an unsigned integer in $[0,2p)$.

### Postconditions

- The output is congruent to $A^2R^{-1}$ modulo $p$, with each output coefficient in
  $[0,2p)$. The result uses the input values at entry, including for exact aliases.
- The function writes the full output buffer. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__21.opt.28f3b676ba1be752.s`](opt/__21.opt.28f3b676ba1be752.s) | **193.502** |
| Apple M4 P-core | [`__20.opt.7f295b6d651e0388.s`](opt/__20.opt.7f295b6d651e0388.s) | **69.482** |
| Apple M4 E-core | [`__21.opt.28f3b676ba1be752.s`](opt/__21.opt.28f3b676ba1be752.s) | **114.538** |

The Pi 5 comparison used 31 samples of 32,768 calls per archive. The archive
with the lowest median became the default. The Pi 5 value above comes from a
separate run of 51 samples of 1,000,000 calls. The Apple M4 selections used
paired PMU comparisons.

## Archived assembly cycle counts

Each column reports median hardware cycles per call on the indicated CPU.
The benchmark uses independent inputs and includes call and loop overhead.

<!-- BEGIN genReadme:archive-cycles -->

| Archived assembly | Cortex-A76 hardware cycles/call | Apple M4 P-core PMU cycles/call | Apple M4 E-core PMU cycles/call |
| --- | ---: | ---: | ---: |
| [`__0.opt.ab440e798c91ebc4.s`](opt/__0.opt.ab440e798c91ebc4.s) | 318.129 | 120.215 | 254.336 |
| [`__1.opt.74bd95668629d218.s`](opt/__1.opt.74bd95668629d218.s) | 231.306 | 73.366 | 133.977 |
| [`__2.opt.15a45f0054da833a.s`](opt/__2.opt.15a45f0054da833a.s) | 229.342 | 85.730 | 130.171 |
| [`__3.opt.420c3662eaa5a9b3.s`](opt/__3.opt.420c3662eaa5a9b3.s) | 261.409 | 98.669 | 163.331 |
| [`__4.opt.d5b907b405878220.s`](opt/__4.opt.d5b907b405878220.s) | 231.235 | 89.119 | 131.388 |
| [`__5.opt.cc79f29abab8aa44.s`](opt/__5.opt.cc79f29abab8aa44.s) | 616.268 | 77.265 | 189.847 |
| [`__6.opt.51b30a86a7fbcfc9.s`](opt/__6.opt.51b30a86a7fbcfc9.s) | 233.564 | 74.764 | 134.526 |
| [`__7.opt.43b19ea6d4cfdcb6.s`](opt/__7.opt.43b19ea6d4cfdcb6.s) | 231.345 | 71.621 | 129.396 |
| [`__8.opt.a333d2482a2683db.s`](opt/__8.opt.a333d2482a2683db.s) | 219.763 | 86.601 | 125.711 |
| [`__9.opt.0ecb9a403b601909.s`](opt/__9.opt.0ecb9a403b601909.s) | 217.452 | 85.901 | 126.443 |
| [`__10.opt.d5884a05bef1fdd2.s`](opt/__10.opt.d5884a05bef1fdd2.s) | 218.017 | 87.574 | 127.980 |
| [`__11.opt.e5a83eb3a3a88037.s`](opt/__11.opt.e5a83eb3a3a88037.s) | 281.616 | 83.961 | 156.786 |
| [`__12.opt.afe69e932a94c024.s`](opt/__12.opt.afe69e932a94c024.s) | 224.265 | 87.910 | 126.643 |
| [`__13.opt.4f66589aa9e7164f.s`](opt/__13.opt.4f66589aa9e7164f.s) | 220.909 | 87.657 | 123.790 |
| [`__14.opt.0c63706224d21d12.s`](opt/__14.opt.0c63706224d21d12.s) | 217.513 | 86.124 | 124.421 |
| [`__15.opt.788dee6e8ab96357.s`](opt/__15.opt.788dee6e8ab96357.s) | 226.811 | 90.458 | 130.422 |
| [`__16.opt.fe5365db04741387.s`](opt/__16.opt.fe5365db04741387.s) | 221.499 | 85.105 | 122.616 |
| [`__17.opt.c3974160a6112dc4.s`](opt/__17.opt.c3974160a6112dc4.s) | 368.165 | 71.482 | 144.186 |
| [`__18.opt.b37d8c6c30af16cc.s`](opt/__18.opt.b37d8c6c30af16cc.s) | 211.518 | 76.074 | 120.122 |
| [`__19.opt.045730b8fd71736b.s`](opt/__19.opt.045730b8fd71736b.s) | 195.282 | 72.847 | 115.480 |
| [`__20.opt.7f295b6d651e0388.s`](opt/__20.opt.7f295b6d651e0388.s) | 199.553 | 69.482 | 113.984 |
| [`__21.opt.28f3b676ba1be752.s`](opt/__21.opt.28f3b676ba1be752.s) | 193.502 | 70.674 | 114.538 |

<!-- END genReadme:archive-cycles -->
