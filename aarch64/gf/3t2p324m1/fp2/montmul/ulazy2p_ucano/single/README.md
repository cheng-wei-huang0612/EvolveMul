# fe3t2p324m1_xp2a1_montmul_ulazy_ucano

## ABI

Registers `x0` (`out`), `x1` (`a`), `x2` (`b`) carry the arguments in order under
AAPCS64. All arguments are buffer pointers.

```c
void fe3t2p324m1_xp2a1_montmul_ulazy_ucano(
    uint64_t out[12],
    const uint64_t a[12],
    const uint64_t b[12]);
```

Work in $\mathbb F_p[i]$ with $p=3\cdot 2^{324} - 1$ and $i^2=-1$. An Fp2 element stores
the real coefficient followed by the coefficient of $i$, with 6 little-endian 64-bit
limbs each. The Montgomery radix is $R=2^{384}$.

The `ulazy2p_ucano` and `ulazy384_ucano` variants export the same symbol. Link only
one. Use `ulazy2p_ucano` for coefficients in $[0,2p)$ and `ulazy384_ucano` for
arbitrary unsigned 384-bit coefficients.

### Preconditions

- Each pointer covers 96 valid bytes, readable for input and writable for output, with
  eight-byte alignment. Buffer pairs may have identical start addresses or be disjoint.
- Each input coefficient is an unsigned integer in $[0,2p)$.

### Postconditions

- The output is congruent to $ABR^{-1}$ modulo $p$, with each output coefficient in
  $[0,p)$. The result uses the input values at entry, including for exact aliases.
- The function writes the full output buffer. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__25.opt.ef1c39b050bc0ff7.s`](opt/__25.opt.ef1c39b050bc0ff7.s) | **255.016** |
| Apple M4 P-core | [`__26.opt.889788493107889a.s`](opt/__26.opt.889788493107889a.s) | **86.886** |
| Apple M4 E-core | [`__23.opt.34452a8048b03c40.s`](opt/__23.opt.34452a8048b03c40.s) | **157.668** |

## Archived assembly cycle counts

Each entry gives the median number of hardware cycles per independent call,
including call and loop overhead.

<!-- BEGIN genReadme:archive-cycles -->

| Archived assembly | Cortex-A76 hardware cycles/call | Apple M4 P-core PMU cycles/call | Apple M4 E-core PMU cycles/call |
| --- | ---: | ---: | ---: |
| [`__0.opt.65ed19a0831456c3.s`](opt/__0.opt.65ed19a0831456c3.s) | 344.064 | 101.363 | 206.761 |
| [`__0.opt.ef17b8006ecb5ed6.s`](opt/__0.opt.ef17b8006ecb5ed6.s) | 358.037 | 100.830 | 210.140 |
| [`__1.opt.7820e1f1eb4e9130.s`](opt/__1.opt.7820e1f1eb4e9130.s) | 326.415 | 98.910 | 197.912 |
| [`__1.opt.befff0971283ec5b.s`](opt/__1.opt.befff0971283ec5b.s) | 329.745 | 99.016 | 197.194 |
| [`__1.opt.9ad55fe560f14903.s`](opt/__1.opt.9ad55fe560f14903.s) | 340.755 | 99.929 | 197.684 |
| [`__2.opt.f2091df8208a5407.s`](opt/__2.opt.f2091df8208a5407.s) | 297.268 | 101.749 | 195.234 |
| [`__2.opt.2ccffdb8e26dda3b.s`](opt/__2.opt.2ccffdb8e26dda3b.s) | 315.521 | 100.280 | 182.249 |
| [`__2.opt.8662be58e53f264b.s`](opt/__2.opt.8662be58e53f264b.s) | 293.615 | 98.973 | 184.339 |
| [`__3.opt.59ad1047ae63ab28.s`](opt/__3.opt.59ad1047ae63ab28.s) | 289.922 | 99.501 | 184.599 |
| [`__3.opt.7cad313e13f517c3.s`](opt/__3.opt.7cad313e13f517c3.s) | 319.355 | 102.019 | 185.413 |
| [`__3.opt.678f4b6fb08a40f3.s`](opt/__3.opt.678f4b6fb08a40f3.s) | 287.203 | 100.829 | 181.632 |
| [`__4.opt.b5a55fb4febde366.s`](opt/__4.opt.b5a55fb4febde366.s) | 277.846 | 91.676 | 170.254 |
| [`__4.opt.e64fadb99193d99a.s`](opt/__4.opt.e64fadb99193d99a.s) | 322.672 | 91.640 | 164.287 |
| [`__4.opt.54d68456d1bc889d.s`](opt/__4.opt.54d68456d1bc889d.s) | 274.603 | 91.926 | 163.561 |
| [`__4.opt.94dbdcdca64a7435.s`](opt/__4.opt.94dbdcdca64a7435.s) | 284.109 | 91.262 | 168.134 |
| [`__5.opt.79c2f083ed68c6e4.s`](opt/__5.opt.79c2f083ed68c6e4.s) | 274.477 | 90.003 | 164.210 |
| [`__5.opt.b42e9d9a1ad90def.s`](opt/__5.opt.b42e9d9a1ad90def.s) | 273.570 | 89.702 | 169.373 |
| [`__5.opt.a761773edacec8c9.s`](opt/__5.opt.a761773edacec8c9.s) | 281.182 | 89.703 | 165.639 |
| [`__5.opt.76a7b2a7d8160290.s`](opt/__5.opt.76a7b2a7d8160290.s) | 316.581 | 89.640 | 163.669 |
| [`__6.opt.b4e2c7e74240c592.s`](opt/__6.opt.b4e2c7e74240c592.s) | 324.316 | 90.998 | 167.150 |
| [`__6.opt.0aba9147222caab7.s`](opt/__6.opt.0aba9147222caab7.s) | 291.413 | 91.985 | 170.312 |
| [`__7.opt.a9c93b00ebcfe0f8.s`](opt/__7.opt.a9c93b00ebcfe0f8.s) | 271.306 | 88.334 | 166.213 |
| [`__7.opt.dbe19cf3a0160f22.s`](opt/__7.opt.dbe19cf3a0160f22.s) | 299.180 | 88.538 | 163.982 |
| [`__8.opt.74a9ac1576e97ed9.s`](opt/__8.opt.74a9ac1576e97ed9.s) | 314.447 | 89.674 | 162.929 |
| [`__8.opt.5892cf3ffb39b2dd.s`](opt/__8.opt.5892cf3ffb39b2dd.s) | 274.924 | 89.624 | 165.951 |
| [`__8.opt.f2ae00b5a6afa7a4.s`](opt/__8.opt.f2ae00b5a6afa7a4.s) | 271.060 | 89.661 | 166.969 |
| [`__9.opt.c7f8964947e7e146.s`](opt/__9.opt.c7f8964947e7e146.s) | 266.550 | 88.560 | 170.393 |
| [`__9.opt.f114ce7146f5e04b.s`](opt/__9.opt.f114ce7146f5e04b.s) | 299.872 | 88.925 | 164.266 |
| [`__10.opt.c8a81e51474ca5d1.s`](opt/__10.opt.c8a81e51474ca5d1.s) | 314.327 | 90.013 | 172.413 |
| [`__10.opt.6af8a82b959d2350.s`](opt/__10.opt.6af8a82b959d2350.s) | 275.211 | 89.697 | 171.136 |
| [`__11.opt.e594dd374ba56d49.s`](opt/__11.opt.e594dd374ba56d49.s) | 303.705 | 90.889 | 171.557 |
| [`__11.opt.ce89ca7ee7a8a632.s`](opt/__11.opt.ce89ca7ee7a8a632.s) | 274.521 | 90.551 | 173.425 |
| [`__12.opt.5b397f93c46823fa.s`](opt/__12.opt.5b397f93c46823fa.s) | 270.217 | 90.147 | 166.266 |
| [`__12.opt.b9d5f6158f6add9c.s`](opt/__12.opt.b9d5f6158f6add9c.s) | 296.377 | 90.155 | 166.612 |
| [`__13.opt.e4bd5dbb261d35c1.s`](opt/__13.opt.e4bd5dbb261d35c1.s) | 299.460 | 103.947 | 185.280 |
| [`__13.opt.bba69d2f8c778d2d.s`](opt/__13.opt.bba69d2f8c778d2d.s) | 329.335 | 108.409 | 171.777 |
| [`__14.opt.5d46bba6d8da4c0f.s`](opt/__14.opt.5d46bba6d8da4c0f.s) | 273.372 | 87.963 | 170.134 |
| [`__14.opt.82274bd4f4cd0f44.s`](opt/__14.opt.82274bd4f4cd0f44.s) | 299.027 | 88.601 | 163.234 |
| [`__15.opt.325efaf1c84ae9f8.s`](opt/__15.opt.325efaf1c84ae9f8.s) | 322.155 | 93.948 | 173.119 |
| [`__15.opt.8859bdbda9aebc52.s`](opt/__15.opt.8859bdbda9aebc52.s) | 299.608 | 93.853 | 180.072 |
| [`__16.opt.625c7ab4d781257c.s`](opt/__16.opt.625c7ab4d781257c.s) | 268.729 | 92.137 | 164.142 |
| [`__16.opt.5a79bfec5f471189.s`](opt/__16.opt.5a79bfec5f471189.s) | 296.929 | 88.444 | 163.826 |
| [`__17.opt.ba6532bab716f6c7.s`](opt/__17.opt.ba6532bab716f6c7.s) | 337.840 | 113.798 | 182.012 |
| [`__17.opt.55c78e703010b4e1.s`](opt/__17.opt.55c78e703010b4e1.s) | 315.288 | 107.815 | 181.860 |
| [`__18.opt.742ef9de4ce2b28f.s`](opt/__18.opt.742ef9de4ce2b28f.s) | 268.790 | 88.453 | 169.605 |
| [`__18.opt.e791c43d07695985.s`](opt/__18.opt.e791c43d07695985.s) | 295.333 | 88.891 | 162.874 |
| [`__19.opt.cc99971e9e2e557e.s`](opt/__19.opt.cc99971e9e2e557e.s) | 329.374 | 87.876 | 158.064 |
| [`__19.opt.27a3af0caa9c4722.s`](opt/__19.opt.27a3af0caa9c4722.s) | 336.518 | 87.467 | 167.409 |
| [`__20.opt.fa711049f407e372.s`](opt/__20.opt.fa711049f407e372.s) | 269.948 | 91.130 | 168.851 |
| [`__20.opt.10047ea9e914886c.s`](opt/__20.opt.10047ea9e914886c.s) | 292.890 | 88.958 | 165.145 |
| [`__21.opt.5cbe8589256b4a49.s`](opt/__21.opt.5cbe8589256b4a49.s) | 257.151 | 90.446 | 167.872 |
| [`__21.opt.2f6190a92c473b40.s`](opt/__21.opt.2f6190a92c473b40.s) | 274.388 | 90.818 | 166.739 |
| [`__22.opt.1c0371a24b1db918.s`](opt/__22.opt.1c0371a24b1db918.s) | 312.690 | 95.971 | 199.733 |
| [`__22.opt.bfb7c8604631bb6d.s`](opt/__22.opt.bfb7c8604631bb6d.s) | 330.673 | 95.392 | 181.828 |
| [`__23.opt.34452a8048b03c40.s`](opt/__23.opt.34452a8048b03c40.s) | 287.911 | 95.346 | 157.668 |
| [`__23.opt.9e500348fa5b37bc.s`](opt/__23.opt.9e500348fa5b37bc.s) | 284.745 | 98.682 | 163.357 |
| [`__24.opt.f68e5dfc66e1a514.s`](opt/__24.opt.f68e5dfc66e1a514.s) | 282.269 | 92.287 | 172.344 |
| [`__24.opt.2b8c08336412e443.s`](opt/__24.opt.2b8c08336412e443.s) | 255.828 | 92.417 | 173.815 |
| [`__25.opt.276116a508c26650.s`](opt/__25.opt.276116a508c26650.s) | 281.510 | 90.712 | 158.090 |
| [`__25.opt.ef1c39b050bc0ff7.s`](opt/__25.opt.ef1c39b050bc0ff7.s) | 255.016 | 90.664 | 172.648 |
| [`__26.opt.889788493107889a.s`](opt/__26.opt.889788493107889a.s) | 335.758 | 86.886 | 167.702 |

<!-- END genReadme:archive-cycles -->
