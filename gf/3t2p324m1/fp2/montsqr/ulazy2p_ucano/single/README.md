# fe3t2p324m1_xp2a1_montsqr_ulazy2p_ucano

## ABI

Registers `x0` (`out`), `x1` (`a`) carry the arguments in order under AAPCS64. All
arguments are buffer pointers.

```c
void fe3t2p324m1_xp2a1_montsqr_ulazy2p_ucano(uint64_t out[12], const uint64_t a[12]);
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
  $[0,p)$. The result uses the input values at entry, including for exact aliases.
- The function writes the full output buffer. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__16.opt.fc5a1dd9707ada6e.s`](opt/__16.opt.fc5a1dd9707ada6e.s) | **215.007** |
| Apple M4 P-core | [`__16.opt.fc5a1dd9707ada6e.s`](opt/__16.opt.fc5a1dd9707ada6e.s) | **71.140** |
| Apple M4 E-core | [`__15.opt.bc65cc6880054d5f.s`](opt/__15.opt.bc65cc6880054d5f.s) | **127.015** |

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
| [`__0.opt.6e9079eea6367a06.s`](opt/__0.opt.6e9079eea6367a06.s) | 329.078 | 128.520 | 259.576 |
| [`__0.opt.5bdf2cff528628eb.s`](opt/__0.opt.5bdf2cff528628eb.s) | 325.347 | 129.228 | 263.630 |
| [`__1.opt.9f2ed9d2aa7347e5.s`](opt/__1.opt.9f2ed9d2aa7347e5.s) | 293.167 | 79.154 | 171.679 |
| [`__1.opt.fbd7108cbc0f9622.s`](opt/__1.opt.fbd7108cbc0f9622.s) | 290.145 | 77.839 | 171.761 |
| [`__2.opt.fddddd044a6a98db.s`](opt/__2.opt.fddddd044a6a98db.s) | 306.725 | 78.549 | 176.328 |
| [`__2.opt.3cd8d4839305aec6.s`](opt/__2.opt.3cd8d4839305aec6.s) | 300.512 | 78.508 | 175.379 |
| [`__3.opt.34f7649b172704ce.s`](opt/__3.opt.34f7649b172704ce.s) | 306.782 | 103.716 | 203.686 |
| [`__3.opt.ab796835c4a02300.s`](opt/__3.opt.ab796835c4a02300.s) | 297.270 | 103.033 | 202.187 |
| [`__4.opt.1fee9711e7d12554.s`](opt/__4.opt.1fee9711e7d12554.s) | 255.857 | 82.605 | 158.550 |
| [`__4.opt.eece76b3d4c66fa7.s`](opt/__4.opt.eece76b3d4c66fa7.s) | 255.586 | 80.761 | 158.239 |
| [`__5.opt.5fd22b0c0e5d44cd.s`](opt/__5.opt.5fd22b0c0e5d44cd.s) | 257.924 | 79.196 | 157.337 |
| [`__5.opt.16080a6e1af8460b.s`](opt/__5.opt.16080a6e1af8460b.s) | 252.384 | 77.398 | 156.942 |
| [`__6.opt.eb04923b0d1fb68d.s`](opt/__6.opt.eb04923b0d1fb68d.s) | 239.291 | 75.405 | 141.022 |
| [`__6.opt.754ed9862201ddf6.s`](opt/__6.opt.754ed9862201ddf6.s) | 236.515 | 75.701 | 141.052 |
| [`__7.opt.f3d4af1d550467e8.s`](opt/__7.opt.f3d4af1d550467e8.s) | 230.676 | 73.614 | 138.819 |
| [`__7.opt.fe4fa5bdc0fd788c.s`](opt/__7.opt.fe4fa5bdc0fd788c.s) | 238.086 | 74.264 | 138.763 |
| [`__8.opt.aed4560f91190dba.s`](opt/__8.opt.aed4560f91190dba.s) | 246.513 | 86.600 | 154.097 |
| [`__8.opt.faa8aa3fa5ed0bbe.s`](opt/__8.opt.faa8aa3fa5ed0bbe.s) | 241.765 | 86.108 | 150.443 |
| [`__9.opt.e441a0dd254b6da9.s`](opt/__9.opt.e441a0dd254b6da9.s) | 231.056 | 73.326 | 136.549 |
| [`__9.opt.0b5e8038e678166c.s`](opt/__9.opt.0b5e8038e678166c.s) | 237.785 | 73.727 | 138.905 |
| [`__10.opt.7b557da0d0037c1e.s`](opt/__10.opt.7b557da0d0037c1e.s) | 275.920 | 97.956 | 180.898 |
| [`__10.opt.ffb18af9dedd0738.s`](opt/__10.opt.ffb18af9dedd0738.s) | 276.021 | 98.091 | 182.326 |
| [`__11.opt.5a2dd7f10ea02d09.s`](opt/__11.opt.5a2dd7f10ea02d09.s) | 237.767 | 75.508 | 138.525 |
| [`__11.opt.92170cef8e0b4f7c.s`](opt/__11.opt.92170cef8e0b4f7c.s) | 235.373 | 74.969 | 136.516 |
| [`__12.opt.56c6e0759365984f.s`](opt/__12.opt.56c6e0759365984f.s) | 236.404 | 72.876 | 134.944 |
| [`__12.opt.011803990305a443.s`](opt/__12.opt.011803990305a443.s) | 234.883 | 74.451 | 137.960 |
| [`__13.opt.110b8ec77529de5e.s`](opt/__13.opt.110b8ec77529de5e.s) | 233.026 | 71.796 | 132.934 |
| [`__14.opt.c9bf3f3fdd4f5f2c.s`](opt/__14.opt.c9bf3f3fdd4f5f2c.s) | 615.413 | 79.969 | 214.075 |
| [`__15.opt.bc65cc6880054d5f.s`](opt/__15.opt.bc65cc6880054d5f.s) | 223.013 | 85.201 | 127.015 |
| [`__16.opt.fc5a1dd9707ada6e.s`](opt/__16.opt.fc5a1dd9707ada6e.s) | 215.007 | 71.140 | 141.313 |

<!-- END genReadme:archive-cycles -->
