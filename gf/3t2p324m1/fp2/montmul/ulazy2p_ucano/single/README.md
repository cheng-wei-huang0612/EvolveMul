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

The `ulazy2p_ucano/single` and `ulazy384_ucano/single` variants export the same
symbol. Link one variant based on the input range the caller guarantees.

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
| Cortex-A76 | [`__25.opt.ef1c39b050bc0ff7.s`](opt/__25.opt.ef1c39b050bc0ff7.s) | **255.079** |
| Apple M4 P-core | [`__26.opt.889788493107889a.s`](opt/__26.opt.889788493107889a.s) | **86.989** |

The Pi 5 row reports a matched candidate median. The Apple M4 row reports a paired PMU score.

## Archived assembly cycle counts

Hardware columns report independent-call medians or matched measurements.
An em dash marks an unavailable measurement.

<!-- BEGIN genReadme:archive-cycles -->

| Archived assembly | Cortex-A76 hardware cycles/call | Apple M4 P-core PMU cycles/call |
| --- | ---: | ---: |
| [`__0.opt.65ed19a0831456c3.s`](opt/__0.opt.65ed19a0831456c3.s) | 343.714 | 102.534949 |
| [`__0.opt.ef17b8006ecb5ed6.s`](opt/__0.opt.ef17b8006ecb5ed6.s) | — | 101.955849 |
| [`__1.opt.7820e1f1eb4e9130.s`](opt/__1.opt.7820e1f1eb4e9130.s) | 326.148 | 99.594129 |
| [`__1.opt.befff0971283ec5b.s`](opt/__1.opt.befff0971283ec5b.s) | 330.649 | 100.017348 |
| [`__1.opt.9ad55fe560f14903.s`](opt/__1.opt.9ad55fe560f14903.s) | — | 100.313892 |
| [`__2.opt.f2091df8208a5407.s`](opt/__2.opt.f2091df8208a5407.s) | 296.374 | 101.883311 |
| [`__2.opt.2ccffdb8e26dda3b.s`](opt/__2.opt.2ccffdb8e26dda3b.s) | — | 100.707668 |
| [`__2.opt.8662be58e53f264b.s`](opt/__2.opt.8662be58e53f264b.s) | 294.761 | 99.670622 |
| [`__3.opt.59ad1047ae63ab28.s`](opt/__3.opt.59ad1047ae63ab28.s) | 290.022 | 100.395945 |
| [`__3.opt.7cad313e13f517c3.s`](opt/__3.opt.7cad313e13f517c3.s) | — | 102.449778 |
| [`__3.opt.678f4b6fb08a40f3.s`](opt/__3.opt.678f4b6fb08a40f3.s) | 287.101 | 101.209169 |
| [`__4.opt.b5a55fb4febde366.s`](opt/__4.opt.b5a55fb4febde366.s) | 277.836 | 92.206125 |
| [`__4.opt.e64fadb99193d99a.s`](opt/__4.opt.e64fadb99193d99a.s) | — | 91.711845 |
| [`__4.opt.54d68456d1bc889d.s`](opt/__4.opt.54d68456d1bc889d.s) | 273.702 | 91.359137 |
| [`__4.opt.94dbdcdca64a7435.s`](opt/__4.opt.94dbdcdca64a7435.s) | 284.147 | 91.233063 |
| [`__5.opt.79c2f083ed68c6e4.s`](opt/__5.opt.79c2f083ed68c6e4.s) | 275.595 | 89.426912 |
| [`__5.opt.b42e9d9a1ad90def.s`](opt/__5.opt.b42e9d9a1ad90def.s) | 273.424 | 90.030898 |
| [`__5.opt.a761773edacec8c9.s`](opt/__5.opt.a761773edacec8c9.s) | 281.050 | 89.748156 |
| [`__5.opt.76a7b2a7d8160290.s`](opt/__5.opt.76a7b2a7d8160290.s) | — | 90.208781 |
| [`__6.opt.b4e2c7e74240c592.s`](opt/__6.opt.b4e2c7e74240c592.s) | — | 91.203928 |
| [`__6.opt.0aba9147222caab7.s`](opt/__6.opt.0aba9147222caab7.s) | 291.204 | 91.358080 |
| [`__7.opt.a9c93b00ebcfe0f8.s`](opt/__7.opt.a9c93b00ebcfe0f8.s) | 270.832 | 88.415632 |
| [`__7.opt.dbe19cf3a0160f22.s`](opt/__7.opt.dbe19cf3a0160f22.s) | — | 88.973096 |
| [`__8.opt.74a9ac1576e97ed9.s`](opt/__8.opt.74a9ac1576e97ed9.s) | — | 89.720014 |
| [`__8.opt.5892cf3ffb39b2dd.s`](opt/__8.opt.5892cf3ffb39b2dd.s) | 275.002 | 89.951022 |
| [`__8.opt.f2ae00b5a6afa7a4.s`](opt/__8.opt.f2ae00b5a6afa7a4.s) | 270.972 | 89.407704 |
| [`__9.opt.c7f8964947e7e146.s`](opt/__9.opt.c7f8964947e7e146.s) | 266.702 | 89.005788 |
| [`__9.opt.f114ce7146f5e04b.s`](opt/__9.opt.f114ce7146f5e04b.s) | — | 89.638955 |
| [`__10.opt.c8a81e51474ca5d1.s`](opt/__10.opt.c8a81e51474ca5d1.s) | — | 89.991203 |
| [`__10.opt.6af8a82b959d2350.s`](opt/__10.opt.6af8a82b959d2350.s) | 275.443 | 89.897705 |
| [`__11.opt.e594dd374ba56d49.s`](opt/__11.opt.e594dd374ba56d49.s) | — | 91.160637 |
| [`__11.opt.ce89ca7ee7a8a632.s`](opt/__11.opt.ce89ca7ee7a8a632.s) | 273.931 | 91.835768 |
| [`__12.opt.5b397f93c46823fa.s`](opt/__12.opt.5b397f93c46823fa.s) | 270.076 | 90.886014 |
| [`__12.opt.b9d5f6158f6add9c.s`](opt/__12.opt.b9d5f6158f6add9c.s) | — | 90.718866 |
| [`__13.opt.e4bd5dbb261d35c1.s`](opt/__13.opt.e4bd5dbb261d35c1.s) | 299.569 | 104.600706 |
| [`__13.opt.bba69d2f8c778d2d.s`](opt/__13.opt.bba69d2f8c778d2d.s) | — | 107.111004 |
| [`__14.opt.5d46bba6d8da4c0f.s`](opt/__14.opt.5d46bba6d8da4c0f.s) | 273.356 | 88.708452 |
| [`__14.opt.82274bd4f4cd0f44.s`](opt/__14.opt.82274bd4f4cd0f44.s) | — | 88.685688 |
| [`__15.opt.325efaf1c84ae9f8.s`](opt/__15.opt.325efaf1c84ae9f8.s) | — | 92.794613 |
| [`__15.opt.8859bdbda9aebc52.s`](opt/__15.opt.8859bdbda9aebc52.s) | 295.673 | 95.152467 |
| [`__16.opt.625c7ab4d781257c.s`](opt/__16.opt.625c7ab4d781257c.s) | 268.630 | 88.152453 |
| [`__16.opt.5a79bfec5f471189.s`](opt/__16.opt.5a79bfec5f471189.s) | — | 89.517020 |
| [`__17.opt.ba6532bab716f6c7.s`](opt/__17.opt.ba6532bab716f6c7.s) | — | 113.512600 |
| [`__17.opt.55c78e703010b4e1.s`](opt/__17.opt.55c78e703010b4e1.s) | 315.303 | 108.837849 |
| [`__18.opt.742ef9de4ce2b28f.s`](opt/__18.opt.742ef9de4ce2b28f.s) | 268.613 | 89.251081 |
| [`__18.opt.e791c43d07695985.s`](opt/__18.opt.e791c43d07695985.s) | — | 89.629126 |
| [`__19.opt.cc99971e9e2e557e.s`](opt/__19.opt.cc99971e9e2e557e.s) | 329.449 | 88.698624 |
| [`__19.opt.27a3af0caa9c4722.s`](opt/__19.opt.27a3af0caa9c4722.s) | — | 87.769962 |
| [`__20.opt.fa711049f407e372.s`](opt/__20.opt.fa711049f407e372.s) | 269.964 | 89.370333 |
| [`__20.opt.10047ea9e914886c.s`](opt/__20.opt.10047ea9e914886c.s) | — | 89.186511 |
| [`__21.opt.5cbe8589256b4a49.s`](opt/__21.opt.5cbe8589256b4a49.s) | 257.180 | 90.777010 |
| [`__21.opt.2f6190a92c473b40.s`](opt/__21.opt.2f6190a92c473b40.s) | — | 91.163501 |
| [`__22.opt.1c0371a24b1db918.s`](opt/__22.opt.1c0371a24b1db918.s) | 312.360 | 96.613878 |
| [`__22.opt.bfb7c8604631bb6d.s`](opt/__22.opt.bfb7c8604631bb6d.s) | — | 95.951108 |
| [`__23.opt.34452a8048b03c40.s`](opt/__23.opt.34452a8048b03c40.s) | — | 96.767307 |
| [`__23.opt.9e500348fa5b37bc.s`](opt/__23.opt.9e500348fa5b37bc.s) | 284.752 | 99.849104 |
| [`__24.opt.f68e5dfc66e1a514.s`](opt/__24.opt.f68e5dfc66e1a514.s) | — | 95.124113 |
| [`__24.opt.2b8c08336412e443.s`](opt/__24.opt.2b8c08336412e443.s) | 256.074 | 93.362557 |
| [`__25.opt.276116a508c26650.s`](opt/__25.opt.276116a508c26650.s) | — | 91.576209 |
| [`__25.opt.ef1c39b050bc0ff7.s`](opt/__25.opt.ef1c39b050bc0ff7.s) | 255.079 | 90.908355 |
| [`__26.opt.889788493107889a.s`](opt/__26.opt.889788493107889a.s) | — | 86.989 |

<!-- END genReadme:archive-cycles -->
