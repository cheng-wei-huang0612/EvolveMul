# Fp2 batch4 Montgomery multiplication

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

## Fastest measured assembly

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__15.opt.21c85092e4a203a2.s`](opt/__15.opt.21c85092e4a203a2.s) | **989.600** |
| Apple M4 P-core | [`__9.opt.8d656f3dc757e98b.s`](opt/__9.opt.8d656f3dc757e98b.s) | **349.380** |

## Archived assembly cycle counts

Hardware columns report independent-call medians or matched measurements.
An em dash marks an unavailable measurement.

| Archived assembly | Cortex-A76 hardware cycles/call | Apple M4 P-core PMU cycles/call |
| --- | ---: | ---: |
| [`__0.opt.794918404f067e73.s`](opt/__0.opt.794918404f067e73.s) | [1319.714](../../../../../README.md#fp2-batch4-montgomery-baselines) | [399.089283](../../../../../m4-pmu-ulazy2p.csv) |
| [`__0.opt.45da2a87501491a6.s`](opt/__0.opt.45da2a87501491a6.s) | — | [397.122909](../../../../../m4-pmu-ulazy2p.csv) |
| [`__1.opt.6594d66097daadc2.s`](opt/__1.opt.6594d66097daadc2.s) | 1068.570 | [352.844147](../../../../../m4-pmu-ulazy2p.csv) |
| [`__1.opt.e0ac73dcd2575e0c.s`](opt/__1.opt.e0ac73dcd2575e0c.s) | — | [352.511034](../../../../../m4-pmu-ulazy2p.csv) |
| [`__1.opt.ba5820613003bc6a.s`](opt/__1.opt.ba5820613003bc6a.s) | 1064.535 | [355.210579](../../../../../m4-pmu-ulazy2p.csv) |
| [`__2.opt.ee85c2027a7e32a1.s`](opt/__2.opt.ee85c2027a7e32a1.s) | 1064.535 | [354.643819](../../../../../m4-pmu-ulazy2p.csv) |
| [`__2.opt.c7a1cecdf74b985e.s`](opt/__2.opt.c7a1cecdf74b985e.s) | — | [359.222178](../../../../../m4-pmu-ulazy2p.csv) |
| [`__3.opt.a0907d1f1b6c6a90.s`](opt/__3.opt.a0907d1f1b6c6a90.s) | — | [362.005717](../../../../../m4-pmu-ulazy2p.csv) |
| [`__3.opt.aee02786df297328.s`](opt/__3.opt.aee02786df297328.s) | 1036.064 | [355.576342](../../../../../m4-pmu-ulazy2p.csv) |
| [`__4.opt.ddd2d9dce710097c.s`](opt/__4.opt.ddd2d9dce710097c.s) | — | [359.386932](../../../../../m4-pmu-ulazy2p.csv) |
| [`__4.opt.2ebe6eaa950188dc.s`](opt/__4.opt.2ebe6eaa950188dc.s) | 1034.919 | [352.721687](../../../../../m4-pmu-ulazy2p.csv) |
| [`__5.opt.c89d9332d11cdaef.s`](opt/__5.opt.c89d9332d11cdaef.s) | — | [765.704994](../../../../../m4-pmu-ulazy2p.csv) |
| [`__5.opt.048ce785cec48317.s`](opt/__5.opt.048ce785cec48317.s) | 2083.680 | [756.386871](../../../../../m4-pmu-ulazy2p.csv) |
| [`__6.opt.adf4b271d22b5c6f.s`](opt/__6.opt.adf4b271d22b5c6f.s) | 1031.891 | [354.630657](../../../../../m4-pmu-ulazy2p.csv) |
| [`__6.opt.f3acbfdd874081c3.s`](opt/__6.opt.f3acbfdd874081c3.s) | — | [360.983248](../../../../../m4-pmu-ulazy2p.csv) |
| [`__7.opt.c4fdff3cf7a4f516.s`](opt/__7.opt.c4fdff3cf7a4f516.s) | 1021.050 | [355.260010](../../../../../m4-pmu-ulazy2p.csv) |
| [`__7.opt.1f0f96ddba0ad5ae.s`](opt/__7.opt.1f0f96ddba0ad5ae.s) | — | [358.874267](../../../../../m4-pmu-ulazy2p.csv) |
| [`__8.opt.9434f6851589bba7.s`](opt/__8.opt.9434f6851589bba7.s) | — | [807.488816](../../../../../m4-pmu-ulazy2p.csv) |
| [`__8.opt.8b4c31b7048f214d.s`](opt/__8.opt.8b4c31b7048f214d.s) | 2037.624 | [795.422101](../../../../../m4-pmu-ulazy2p.csv) |
| [`__9.opt.8d656f3dc757e98b.s`](opt/__9.opt.8d656f3dc757e98b.s) | 1004.204 | [349.380](top/README.md#validation-and-hardware-cycle-measurements) |
| [`__9.opt.54333c1e6515fc8c.s`](opt/__9.opt.54333c1e6515fc8c.s) | — | [358.335720](../../../../../m4-pmu-ulazy2p.csv) |
| [`__10.opt.b13d0caf9d5b94af.s`](opt/__10.opt.b13d0caf9d5b94af.s) | 1004.656 | [364.538894](../../../../../m4-pmu-ulazy2p.csv) |
| [`__10.opt.c4346f925a166bd1.s`](opt/__10.opt.c4346f925a166bd1.s) | — | [364.002292](../../../../../m4-pmu-ulazy2p.csv) |
| [`__11.opt.e64b7a2cb70846cb.s`](opt/__11.opt.e64b7a2cb70846cb.s) | 997.910 | [360.246886](../../../../../m4-pmu-ulazy2p.csv) |
| [`__11.opt.70986276beae9c96.s`](opt/__11.opt.70986276beae9c96.s) | — | [362.158341](../../../../../m4-pmu-ulazy2p.csv) |
| [`__12.opt.cdbb8e906b5dd81f.s`](opt/__12.opt.cdbb8e906b5dd81f.s) | — | [356.242616](../../../../../m4-pmu-ulazy2p.csv) |
| [`__12.opt.a962cbd64dc6d41a.s`](opt/__12.opt.a962cbd64dc6d41a.s) | 1002.511 | [351.921515](../../../../../m4-pmu-ulazy2p.csv) |
| [`__13.opt.4ef7f144912eb6b5.s`](opt/__13.opt.4ef7f144912eb6b5.s) | 1977.376 | [718.653072](../../../../../m4-pmu-ulazy2p.csv) |
| [`__13.opt.51e3d30c2379d637.s`](opt/__13.opt.51e3d30c2379d637.s) | — | [722.852027](../../../../../m4-pmu-ulazy2p.csv) |
| [`__14.opt.e73410702d6f0181.s`](opt/__14.opt.e73410702d6f0181.s) | 990.934 | [368.609239](../../../../../m4-pmu-ulazy2p.csv) |
| [`__14.opt.ae13cacfc96a3f83.s`](opt/__14.opt.ae13cacfc96a3f83.s) | — | [366.871628](../../../../../m4-pmu-ulazy2p.csv) |
| [`__15.opt.21c85092e4a203a2.s`](opt/__15.opt.21c85092e4a203a2.s) | 989.600 | [365.086138](../../../../../m4-pmu-ulazy2p.csv) |
| [`__15.opt.bef26b5d82bfcbc9.s`](opt/__15.opt.bef26b5d82bfcbc9.s) | — | [368.819845](../../../../../m4-pmu-ulazy2p.csv) |
