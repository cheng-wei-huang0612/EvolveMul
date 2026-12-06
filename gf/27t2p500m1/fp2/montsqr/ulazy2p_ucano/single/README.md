# Fp2 Montgomery square

## ABI

Registers `x0` (`out`), `x1` (`a`) carry the arguments in order under AAPCS64. All
arguments are buffer pointers.

```c
void fe27t2p500m1_xp2a1_montsqr_ulazy2p_ucano(
    uint64_t out[16],
    const uint64_t a[16]);
```

Work in $\mathbb F_p[i]$ with $p=27\cdot 2^{500} - 1$ and $i^2=-1$. An Fp2 element
stores the real coefficient followed by the coefficient of $i$, with 8 little-endian
64-bit limbs each. The Montgomery radix is $R=2^{512}$.

### Preconditions

- Each pointer covers 128 valid bytes, readable for input and writable for output, with
  eight-byte alignment. Buffer pairs may have identical start addresses or be disjoint.
- Each input coefficient is an unsigned integer in $[0,2p)$.

### Postconditions

- The output is congruent to $A^2R^{-1}$ modulo $p$, with each output coefficient in
  $[0,p)$. The result uses the input values at entry, including for exact aliases.
- The function writes the full output buffer. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Fastest measured assembly

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__10.opt.68b59c2da48cb244.s`](opt/__10.opt.68b59c2da48cb244.s) | **461.607** |
| Apple M4 P-core | [`__17.opt.730043136f1690c6.s`](opt/__17.opt.730043136f1690c6.s) | **121.600** |

## Archived assembly cycle counts

Hardware columns report independent-call medians or matched measurements.
An em dash marks an unavailable measurement.

| Archived assembly | Cortex-A76 hardware cycles/call | Apple M4 P-core PMU cycles/call |
| --- | ---: | ---: |
| [`__0.opt.ff1819199a4f16a4.s`](opt/__0.opt.ff1819199a4f16a4.s) | [597.889](top/README.md#matched-pi-5-results) | [207.320614](../../../../../m4-pmu-ulazy2p.csv) |
| [`__0.opt.8631446b69ff07ea.s`](opt/__0.opt.8631446b69ff07ea.s) | — | [208.541804](../../../../../m4-pmu-ulazy2p.csv) |
| [`__1.opt.7a23d7bc9c151d59.s`](opt/__1.opt.7a23d7bc9c151d59.s) | 578.850 | [168.275565](../../../../../m4-pmu-ulazy2p.csv) |
| [`__1.opt.50cd234dbe4c704b.s`](opt/__1.opt.50cd234dbe4c704b.s) | — | [168.289154](../../../../../m4-pmu-ulazy2p.csv) |
| [`__2.opt.9286d882b1640ae3.s`](opt/__2.opt.9286d882b1640ae3.s) | 577.818 | [190.697839](../../../../../m4-pmu-ulazy2p.csv) |
| [`__2.opt.cc83e91a1defa4a2.s`](opt/__2.opt.cc83e91a1defa4a2.s) | — | [189.781779](../../../../../m4-pmu-ulazy2p.csv) |
| [`__3.opt.aecb55762b4e13b3.s`](opt/__3.opt.aecb55762b4e13b3.s) | — | [184.125124](../../../../../m4-pmu-ulazy2p.csv) |
| [`__3.opt.01e61a814ac8a68d.s`](opt/__3.opt.01e61a814ac8a68d.s) | 517.742 | [181.203221](../../../../../m4-pmu-ulazy2p.csv) |
| [`__4.opt.f6610434375d8da8.s`](opt/__4.opt.f6610434375d8da8.s) | 509.485 | [180.410501](../../../../../m4-pmu-ulazy2p.csv) |
| [`__4.opt.b564c4d1948ce6fa.s`](opt/__4.opt.b564c4d1948ce6fa.s) | — | [188.648991](../../../../../m4-pmu-ulazy2p.csv) |
| [`__5.opt.b2c20c7b022c2052.s`](opt/__5.opt.b2c20c7b022c2052.s) | 513.820 | [175.847422](../../../../../m4-pmu-ulazy2p.csv) |
| [`__5.opt.abc0129f13d46bc8.s`](opt/__5.opt.abc0129f13d46bc8.s) | — | [179.316514](../../../../../m4-pmu-ulazy2p.csv) |
| [`__6.opt.3fc16f24233ad060.s`](opt/__6.opt.3fc16f24233ad060.s) | 505.614 | [176.697953](../../../../../m4-pmu-ulazy2p.csv) |
| [`__6.opt.2aed7c11a605ba39.s`](opt/__6.opt.2aed7c11a605ba39.s) | — | [178.446376](../../../../../m4-pmu-ulazy2p.csv) |
| [`__7.opt.02a0768fe97c7ba0.s`](opt/__7.opt.02a0768fe97c7ba0.s) | 501.695 | [178.030458](../../../../../m4-pmu-ulazy2p.csv) |
| [`__7.opt.ec0eb9644c9fe323.s`](opt/__7.opt.ec0eb9644c9fe323.s) | — | [179.702146](../../../../../m4-pmu-ulazy2p.csv) |
| [`__8.opt.6aef46be44ed4f53.s`](opt/__8.opt.6aef46be44ed4f53.s) | — | [183.275552](../../../../../m4-pmu-ulazy2p.csv) |
| [`__8.opt.2ae87ab8500d3ba9.s`](opt/__8.opt.2ae87ab8500d3ba9.s) | 470.662 | [184.001153](../../../../../m4-pmu-ulazy2p.csv) |
| [`__9.opt.8bad39cd905ed58b.s`](opt/__9.opt.8bad39cd905ed58b.s) | — | [181.513369](../../../../../m4-pmu-ulazy2p.csv) |
| [`__9.opt.5a93c05997c132ea.s`](opt/__9.opt.5a93c05997c132ea.s) | 466.359 | [183.753878](../../../../../m4-pmu-ulazy2p.csv) |
| [`__10.opt.b32a087a41241df7.s`](opt/__10.opt.b32a087a41241df7.s) | — | [180.774291](../../../../../m4-pmu-ulazy2p.csv) |
| [`__10.opt.68b59c2da48cb244.s`](opt/__10.opt.68b59c2da48cb244.s) | 461.607 | [182.820191](../../../../../m4-pmu-ulazy2p.csv) |
| [`__11.opt.3ae1c14172f08978.s`](opt/__11.opt.3ae1c14172f08978.s) | — | [151.514476](../../../../../m4-pmu-ulazy2p.csv) |
| [`__11.opt.0d4fd869b92c0007.s`](opt/__11.opt.0d4fd869b92c0007.s) | — | [151.041574](../../../../../m4-pmu-ulazy2p.csv) |
| [`__12.opt.bec3e5e255cb7d88.s`](opt/__12.opt.bec3e5e255cb7d88.s) | — | [140.163704](../../../../../m4-pmu-ulazy2p.csv) |
| [`__12.opt.91828b088a1d1bc6.s`](opt/__12.opt.91828b088a1d1bc6.s) | — | [138.092957](../../../../../m4-pmu-ulazy2p.csv) |
| [`__13.opt.dd437827ba929d5d.s`](opt/__13.opt.dd437827ba929d5d.s) | — | [134.338389](../../../../../m4-pmu-ulazy2p.csv) |
| [`__13.opt.b28444b3f172a897.s`](opt/__13.opt.b28444b3f172a897.s) | — | [133.822804](../../../../../m4-pmu-ulazy2p.csv) |
| [`__14.opt.242edde6111f5a0a.s`](opt/__14.opt.242edde6111f5a0a.s) | — | [129.591378](../../../../../m4-pmu-ulazy2p.csv) |
| [`__14.opt.b43c94160b59ba50.s`](opt/__14.opt.b43c94160b59ba50.s) | — | [129.396677](../../../../../m4-pmu-ulazy2p.csv) |
| [`__15.opt.6f34348ccbacbe3d.s`](opt/__15.opt.6f34348ccbacbe3d.s) | — | 126.917 |
| [`__16.opt.1844534391df89d6.s`](opt/__16.opt.1844534391df89d6.s) | — | 126.495 |
| [`__17.opt.730043136f1690c6.s`](opt/__17.opt.730043136f1690c6.s) | — | [121.600](top/README.md#apple-m4-p-core-selection) |
