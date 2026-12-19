# fe3t2p324m1_xp2a1_montmul4_ulazy2p_ucano

## ABI

Registers `x0` (`out`), `x1` (`a`), `x2` (`b`) carry the arguments in order under
AAPCS64. All arguments are buffer pointers.

```c
void fe3t2p324m1_xp2a1_montmul4_ulazy2p_ucano(
    uint64_t out[48],
    const uint64_t a[48],
    const uint64_t b[48]);
```

Work in $\mathbb F_p[i]$ with $p=3\cdot 2^{324} - 1$ and $i^2=-1$. An Fp2 element stores
the real coefficient followed by the coefficient of $i$, with 6 little-endian 64-bit
limbs each. The Montgomery radix is $R=2^{384}$.

### Preconditions

- Each pointer covers 384 valid bytes, readable for input and writable for output, with
  eight-byte alignment. Buffer pairs may have identical start addresses or be disjoint.
- Each buffer contains four consecutive Fp2 elements of 96 bytes each.
- Each input coefficient is an unsigned integer in $[0,2p)$.

### Postconditions

- The output in each slot is congruent to $A_jB_jR^{-1}$ modulo $p$, with each output
  coefficient in $[0,p)$. The result uses the input values at entry, including for exact
  aliases.
- The function writes the full output buffer. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__15.opt.21c85092e4a203a2.s`](opt/__15.opt.21c85092e4a203a2.s) | **989.545** |
| Apple M4 P-core | [`__9.opt.8d656f3dc757e98b.s`](opt/__9.opt.8d656f3dc757e98b.s) | **347.623** |
| Apple M4 E-core | [`__7.opt.c4fdff3cf7a4f516.s`](opt/__7.opt.c4fdff3cf7a4f516.s) | **617.686** |

## Archived assembly cycle counts

Each entry gives the median number of hardware cycles per independent call,
including call and loop overhead. One call computes four independent products.

<!-- BEGIN genReadme:archive-cycles -->

| Archived assembly | Cortex-A76 hardware cycles/call | Apple M4 P-core PMU cycles/call | Apple M4 E-core PMU cycles/call |
| --- | ---: | ---: | ---: |
| [`__0.opt.794918404f067e73.s`](opt/__0.opt.794918404f067e73.s) | 1,320.927 | 398.174 | 828.449 |
| [`__0.opt.45da2a87501491a6.s`](opt/__0.opt.45da2a87501491a6.s) | 1,376.644 | 398.272 | 820.723 |
| [`__1.opt.6594d66097daadc2.s`](opt/__1.opt.6594d66097daadc2.s) | 1,108.755 | 352.767 | 668.114 |
| [`__1.opt.e0ac73dcd2575e0c.s`](opt/__1.opt.e0ac73dcd2575e0c.s) | 1,157.107 | 356.111 | 649.799 |
| [`__1.opt.ba5820613003bc6a.s`](opt/__1.opt.ba5820613003bc6a.s) | 1,068.818 | 353.019 | 652.080 |
| [`__2.opt.ee85c2027a7e32a1.s`](opt/__2.opt.ee85c2027a7e32a1.s) | 1,063.113 | 354.294 | 626.923 |
| [`__2.opt.c7a1cecdf74b985e.s`](opt/__2.opt.c7a1cecdf74b985e.s) | 1,187.187 | 357.094 | 624.076 |
| [`__3.opt.a0907d1f1b6c6a90.s`](opt/__3.opt.a0907d1f1b6c6a90.s) | 1,181.066 | 356.565 | 633.111 |
| [`__3.opt.aee02786df297328.s`](opt/__3.opt.aee02786df297328.s) | 1,035.876 | 351.851 | 628.358 |
| [`__4.opt.ddd2d9dce710097c.s`](opt/__4.opt.ddd2d9dce710097c.s) | 1,166.547 | 356.310 | 631.775 |
| [`__4.opt.2ebe6eaa950188dc.s`](opt/__4.opt.2ebe6eaa950188dc.s) | 1,035.131 | 349.732 | 642.838 |
| [`__5.opt.c89d9332d11cdaef.s`](opt/__5.opt.c89d9332d11cdaef.s) | 2,194.587 | 763.014 | 1,533.590 |
| [`__5.opt.048ce785cec48317.s`](opt/__5.opt.048ce785cec48317.s) | 2,083.884 | 748.134 | 1,447.367 |
| [`__6.opt.adf4b271d22b5c6f.s`](opt/__6.opt.adf4b271d22b5c6f.s) | 1,032.758 | 350.925 | 621.916 |
| [`__6.opt.f3acbfdd874081c3.s`](opt/__6.opt.f3acbfdd874081c3.s) | 1,134.797 | 355.398 | 649.188 |
| [`__7.opt.c4fdff3cf7a4f516.s`](opt/__7.opt.c4fdff3cf7a4f516.s) | 1,021.050 | 351.890 | 617.686 |
| [`__7.opt.1f0f96ddba0ad5ae.s`](opt/__7.opt.1f0f96ddba0ad5ae.s) | 1,130.112 | 353.387 | 647.490 |
| [`__8.opt.9434f6851589bba7.s`](opt/__8.opt.9434f6851589bba7.s) | 2,135.731 | 806.371 | 1,483.498 |
| [`__8.opt.8b4c31b7048f214d.s`](opt/__8.opt.8b4c31b7048f214d.s) | 2,039.326 | 793.572 | 1,395.083 |
| [`__9.opt.8d656f3dc757e98b.s`](opt/__9.opt.8d656f3dc757e98b.s) | 1,005.191 | 347.623 | 632.151 |
| [`__9.opt.54333c1e6515fc8c.s`](opt/__9.opt.54333c1e6515fc8c.s) | 1,123.251 | 353.933 | 644.589 |
| [`__10.opt.b13d0caf9d5b94af.s`](opt/__10.opt.b13d0caf9d5b94af.s) | 1,004.629 | 360.850 | 640.626 |
| [`__10.opt.c4346f925a166bd1.s`](opt/__10.opt.c4346f925a166bd1.s) | 1,061.882 | 360.414 | 656.084 |
| [`__11.opt.e64b7a2cb70846cb.s`](opt/__11.opt.e64b7a2cb70846cb.s) | 997.872 | 359.955 | 662.146 |
| [`__11.opt.70986276beae9c96.s`](opt/__11.opt.70986276beae9c96.s) | 1,064.224 | 356.293 | 656.736 |
| [`__12.opt.cdbb8e906b5dd81f.s`](opt/__12.opt.cdbb8e906b5dd81f.s) | 1,129.097 | 352.253 | 640.772 |
| [`__12.opt.a962cbd64dc6d41a.s`](opt/__12.opt.a962cbd64dc6d41a.s) | 1,002.767 | 349.335 | 626.666 |
| [`__13.opt.4ef7f144912eb6b5.s`](opt/__13.opt.4ef7f144912eb6b5.s) | 1,976.094 | 715.130 | 1,367.284 |
| [`__13.opt.51e3d30c2379d637.s`](opt/__13.opt.51e3d30c2379d637.s) | 2,035.340 | 721.963 | 1,446.244 |
| [`__14.opt.e73410702d6f0181.s`](opt/__14.opt.e73410702d6f0181.s) | 990.600 | 363.499 | 646.467 |
| [`__14.opt.ae13cacfc96a3f83.s`](opt/__14.opt.ae13cacfc96a3f83.s) | 1,082.740 | 364.642 | 662.068 |
| [`__15.opt.21c85092e4a203a2.s`](opt/__15.opt.21c85092e4a203a2.s) | 989.545 | 366.367 | 679.862 |
| [`__15.opt.bef26b5d82bfcbc9.s`](opt/__15.opt.bef26b5d82bfcbc9.s) | 1,084.390 | 366.882 | 665.010 |

<!-- END genReadme:archive-cycles -->
