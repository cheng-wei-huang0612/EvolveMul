# Fp2 batch4 Montgomery multiplication

## ABI

Registers `x0` (`out`), `x1` (`a`), `x2` (`b`) carry the arguments in order under
AAPCS64. All arguments are buffer pointers.

```c
void fe17t2p664m1_xp2a1_montmul4_ulazy2p_ucano(
    uint64_t out[88],
    const uint64_t a[88],
    const uint64_t b[88]);
```

Work in $\mathbb F_p[i]$ with $p=17\cdot 2^{664} - 1$ and $i^2=-1$. An Fp2 element
stores the real coefficient followed by the coefficient of $i$, with 11 little-endian
64-bit limbs each. The Montgomery radix is $R=2^{704}$.

### Preconditions

- Each pointer covers 704 valid bytes, readable for input and writable for output, with
  eight-byte alignment. Buffer pairs may have identical start addresses or be disjoint.
- Each buffer contains four consecutive Fp2 elements of 176 bytes each.
- Each input coefficient is an unsigned integer in $[0,2p)$.

### Postconditions

- The output in each slot is congruent to $A_jB_jR^{-1}$ modulo $p$, with each output
  coefficient in $[0,p)$. The result uses the input values at entry, including for exact
  aliases.
- The function writes the full output buffer. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Fastest measured assembly

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__15.opt.8b71fb5edbbaab6f.s`](opt/__15.opt.8b71fb5edbbaab6f.s) | **3723.656** |
| Apple M4 P-core | [`__14.opt.07029129cce5de93.s`](opt/__14.opt.07029129cce5de93.s) | **1493.837** |

## Archived assembly cycle counts

Hardware columns report independent-call medians or matched measurements.
An em dash marks an unavailable measurement.

| Archived assembly | Cortex-A76 hardware cycles/call | Apple M4 P-core PMU cycles/call |
| --- | ---: | ---: |
| [`__0.opt.f2bd2c984608bf42.s`](opt/__0.opt.f2bd2c984608bf42.s) | — | [1963.089935](../../../../../m4-pmu-ulazy2p.csv) |
| [`__0.opt.8705ffca1e0a81a9.s`](opt/__0.opt.8705ffca1e0a81a9.s) | [5660.654](../../../../../README.md#fp2-batch4-montgomery-baselines) | [1965.282506](../../../../../m4-pmu-ulazy2p.csv) |
| [`__1.opt.089e3cb05a987248.s`](opt/__1.opt.089e3cb05a987248.s) | 4096.747 | [1655.960463](../../../../../m4-pmu-ulazy2p.csv) |
| [`__1.opt.f52244ceb0b9cf98.s`](opt/__1.opt.f52244ceb0b9cf98.s) | — | [1654.411151](../../../../../m4-pmu-ulazy2p.csv) |
| [`__2.opt.d2f2da94d640f932.s`](opt/__2.opt.d2f2da94d640f932.s) | — | [1705.167999](../../../../../m4-pmu-ulazy2p.csv) |
| [`__2.opt.dc9d06a283db4b2a.s`](opt/__2.opt.dc9d06a283db4b2a.s) | 4132.927 | [1711.339482](../../../../../m4-pmu-ulazy2p.csv) |
| [`__3.opt.0ecc1d07c323bb90.s`](opt/__3.opt.0ecc1d07c323bb90.s) | 4096.082 | [1666.250456](../../../../../m4-pmu-ulazy2p.csv) |
| [`__3.opt.b145d7f7c232d70b.s`](opt/__3.opt.b145d7f7c232d70b.s) | — | [1655.747306](../../../../../m4-pmu-ulazy2p.csv) |
| [`__4.opt.63aef2e55a0247d1.s`](opt/__4.opt.63aef2e55a0247d1.s) | — | [1586.062890](../../../../../m4-pmu-ulazy2p.csv) |
| [`__4.opt.b91a320047e2679b.s`](opt/__4.opt.b91a320047e2679b.s) | 4063.596 | [1587.775591](../../../../../m4-pmu-ulazy2p.csv) |
| [`__5.opt.6fc8be4e1e41809d.s`](opt/__5.opt.6fc8be4e1e41809d.s) | 4104.855 | [1619.041097](../../../../../m4-pmu-ulazy2p.csv) |
| [`__5.opt.470651cecd373eff.s`](opt/__5.opt.470651cecd373eff.s) | — | [1624.165025](../../../../../m4-pmu-ulazy2p.csv) |
| [`__6.opt.92d167d7b3f69c55.s`](opt/__6.opt.92d167d7b3f69c55.s) | — | [1580.048206](../../../../../m4-pmu-ulazy2p.csv) |
| [`__6.opt.3ccacbe9594a278a.s`](opt/__6.opt.3ccacbe9594a278a.s) | 4066.344 | [1593.635821](../../../../../m4-pmu-ulazy2p.csv) |
| [`__7.opt.004b324e5d5b4016.s`](opt/__7.opt.004b324e5d5b4016.s) | — | [1644.441960](../../../../../m4-pmu-ulazy2p.csv) |
| [`__7.opt.5ccf9bbbe9f9e4f0.s`](opt/__7.opt.5ccf9bbbe9f9e4f0.s) | 4063.735 | [1620.614818](../../../../../m4-pmu-ulazy2p.csv) |
| [`__8.opt.343967c87f160e65.s`](opt/__8.opt.343967c87f160e65.s) | 4026.874 | [1575.018300](../../../../../m4-pmu-ulazy2p.csv) |
| [`__8.opt.695049705a3c0922.s`](opt/__8.opt.695049705a3c0922.s) | — | [1575.002041](../../../../../m4-pmu-ulazy2p.csv) |
| [`__9.opt.8064b6db69ce74a9.s`](opt/__9.opt.8064b6db69ce74a9.s) | — | [1596.523339](../../../../../m4-pmu-ulazy2p.csv) |
| [`__9.opt.9efb15cc7ed33465.s`](opt/__9.opt.9efb15cc7ed33465.s) | 3947.574 | [1589.340893](../../../../../m4-pmu-ulazy2p.csv) |
| [`__10.opt.dfb8d34765ab2b42.s`](opt/__10.opt.dfb8d34765ab2b42.s) | — | [1517.670089](../../../../../m4-pmu-ulazy2p.csv) |
| [`__10.opt.9307a4b6caadad4a.s`](opt/__10.opt.9307a4b6caadad4a.s) | 3945.166 | [1525.106461](../../../../../m4-pmu-ulazy2p.csv) |
| [`__11.opt.f3fcc390232c2537.s`](opt/__11.opt.f3fcc390232c2537.s) | — | [1530.692771](../../../../../m4-pmu-ulazy2p.csv) |
| [`__11.opt.0e7be52d7a4277e0.s`](opt/__11.opt.0e7be52d7a4277e0.s) | 3801.506 | [1521.345524](../../../../../m4-pmu-ulazy2p.csv) |
| [`__12.opt.202f423e87abb9ff.s`](opt/__12.opt.202f423e87abb9ff.s) | — | [1715.851269](../../../../../m4-pmu-ulazy2p.csv) |
| [`__12.opt.bf3d5ae3addd5985.s`](opt/__12.opt.bf3d5ae3addd5985.s) | 4196.003 | [1709.105588](../../../../../m4-pmu-ulazy2p.csv) |
| [`__13.opt.dc5808f27493f805.s`](opt/__13.opt.dc5808f27493f805.s) | 3938.159 | [1567.808933](../../../../../m4-pmu-ulazy2p.csv) |
| [`__13.opt.f34005fa193cffb1.s`](opt/__13.opt.f34005fa193cffb1.s) | — | [1566.248391](../../../../../m4-pmu-ulazy2p.csv) |
| [`__14.opt.07029129cce5de93.s`](opt/__14.opt.07029129cce5de93.s) | 3779.917 | [1493.837](top/README.md#apple-m4-p-core-selection) |
| [`__14.opt.414337818a145384.s`](opt/__14.opt.414337818a145384.s) | — | [1520.851472](../../../../../m4-pmu-ulazy2p.csv) |
| [`__15.opt.ffe761de0ef6afff.s`](opt/__15.opt.ffe761de0ef6afff.s) | — | [1560.059807](../../../../../m4-pmu-ulazy2p.csv) |
| [`__15.opt.8b71fb5edbbaab6f.s`](opt/__15.opt.8b71fb5edbbaab6f.s) | 3723.656 | [1526.964823](../../../../../m4-pmu-ulazy2p.csv) |
