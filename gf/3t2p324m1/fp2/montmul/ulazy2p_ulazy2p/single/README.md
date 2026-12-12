# fe3t2p324m1_xp2a1_montmul_ulazy2p_ulazy2p

## ABI

Registers `x0` (`out`), `x1` (`a`), `x2` (`b`) carry the arguments in order under
AAPCS64. All arguments are buffer pointers.

```c
void fe3t2p324m1_xp2a1_montmul_ulazy2p_ulazy2p(
    uint64_t out[12],
    const uint64_t a[12],
    const uint64_t b[12]);
```

Work in $\mathbb F_p[i]$ with $p=3\cdot 2^{324} - 1$ and $i^2=-1$. An Fp2 element stores
the real coefficient followed by the coefficient of $i$, with 6 little-endian 64-bit
limbs each. The Montgomery radix is $R=2^{384}$.

### Preconditions

- Each pointer covers 96 valid bytes, readable for input and writable for output, with
  eight-byte alignment. Buffer pairs may have identical start addresses or be disjoint.
- Each input coefficient is an unsigned integer in $[0,2p)$.

### Postconditions

- The output is congruent to $ABR^{-1}$ modulo $p$, with each output coefficient in
  $[0,2p)$. The result uses the input values at entry, including for exact aliases.
- The function writes the full output buffer. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__18.opt.a19c46c0f8923679.s`](opt/__18.opt.a19c46c0f8923679.s) | **224.936** |
| Apple M4 P-core | [`__15.opt.10bd2ddb2b83188a.s`](opt/__15.opt.10bd2ddb2b83188a.s) | **87.071** |
| Apple M4 E-core | [`__3.opt.0f766c22ab122f83.s`](opt/__3.opt.0f766c22ab122f83.s) | **149.188** |

The Pi 5 selection used a standalone median. The Apple M4 selections used
paired PMU scores.

## Archived assembly cycle counts

Each column reports median hardware cycles per call on the indicated CPU.
The benchmark uses independent inputs and includes call and loop overhead.

<!-- BEGIN genReadme:archive-cycles -->

| Archived assembly | Cortex-A76 hardware cycles/call | Apple M4 P-core PMU cycles/call | Apple M4 E-core PMU cycles/call |
| --- | ---: | ---: | ---: |
| [`__0.opt.0c3ccafe862b09ac.s`](opt/__0.opt.0c3ccafe862b09ac.s) | 344.389 | 99.331 | 199.800 |
| [`__1.opt.6e540923d530b58e.s`](opt/__1.opt.6e540923d530b58e.s) | 258.001 | 89.584 | 154.645 |
| [`__2.opt.c46028770a1b931d.s`](opt/__2.opt.c46028770a1b931d.s) | 284.810 | 94.110 | 156.234 |
| [`__3.opt.0f766c22ab122f83.s`](opt/__3.opt.0f766c22ab122f83.s) | 255.568 | 89.607 | 149.188 |
| [`__4.opt.c39e43966152ca2a.s`](opt/__4.opt.c39e43966152ca2a.s) | 272.329 | 99.970 | 157.187 |
| [`__5.opt.37d88f2a885b0d95.s`](opt/__5.opt.37d88f2a885b0d95.s) | 254.691 | 87.924 | 152.658 |
| [`__5.opt.d5ddc32c1416a8f4.s`](opt/__5.opt.d5ddc32c1416a8f4.s) | 252.966 | 88.252 | 153.126 |
| [`__6.opt.ee072fe623fffb0f.s`](opt/__6.opt.ee072fe623fffb0f.s) | 275.511 | 89.762 | 160.509 |
| [`__7.opt.efc3d7e65b4cb031.s`](opt/__7.opt.efc3d7e65b4cb031.s) | 271.961 | 88.672 | 155.672 |
| [`__8.opt.64d4b6f03d7249d2.s`](opt/__8.opt.64d4b6f03d7249d2.s) | 290.970 | 89.469 | 163.401 |
| [`__9.opt.787fd4b756d07239.s`](opt/__9.opt.787fd4b756d07239.s) | 252.745 | 87.633 | 150.709 |
| [`__10.opt.d78dc04c2b593278.s`](opt/__10.opt.d78dc04c2b593278.s) | 311.141 | 93.782 | 188.016 |
| [`__11.opt.5f233c150354457b.s`](opt/__11.opt.5f233c150354457b.s) | 324.308 | 87.809 | 162.793 |
| [`__12.opt.14d164506c4e9293.s`](opt/__12.opt.14d164506c4e9293.s) | 280.168 | 88.665 | 175.639 |
| [`__13.opt.489971c0ee312546.s`](opt/__13.opt.489971c0ee312546.s) | 276.953 | 87.439 | 158.852 |
| [`__14.opt.3577006afcb977e1.s`](opt/__14.opt.3577006afcb977e1.s) | 256.720 | 89.178 | 160.780 |
| [`__15.opt.10bd2ddb2b83188a.s`](opt/__15.opt.10bd2ddb2b83188a.s) | 277.242 | 87.071 | 158.053 |
| [`__16.opt.2270b2cd83792671.s`](opt/__16.opt.2270b2cd83792671.s) | 243.204 | 109.157 | 206.010 |
| [`__17.opt.219f5f23e96ef30d.s`](opt/__17.opt.219f5f23e96ef30d.s) | 229.204 | 106.780 | 199.143 |
| [`__17.opt.250adf8f2d05e310.s`](opt/__17.opt.250adf8f2d05e310.s) | 235.238 | 107.394 | 197.779 |
| [`__17.opt.26e944b3c581d120.s`](opt/__17.opt.26e944b3c581d120.s) | 228.143 | 106.881 | 200.360 |
| [`__18.opt.a19c46c0f8923679.s`](opt/__18.opt.a19c46c0f8923679.s) | 224.936 | 104.342 | 193.268 |

<!-- END genReadme:archive-cycles -->
