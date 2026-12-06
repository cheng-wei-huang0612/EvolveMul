# Fp2 Montgomery square

## ABI

Registers `x0` (`out`), `x1` (`a`) carry the arguments in order under AAPCS64. All
arguments are buffer pointers.

```c
void fe17t2p664m1_xp2a1_montsqr_ulazy2p_ucano(
    uint64_t out[22],
    const uint64_t a[22]);
```

Work in $\mathbb F_p[i]$ with $p=17\cdot 2^{664} - 1$ and $i^2=-1$. An Fp2 element
stores the real coefficient followed by the coefficient of $i$, with 11 little-endian
64-bit limbs each. The Montgomery radix is $R=2^{704}$.

### Preconditions

- Each pointer covers 176 valid bytes, readable for input and writable for output, with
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
| Cortex-A76 | [`__7.opt.a8d4cde348230330.s`](opt/__7.opt.a8d4cde348230330.s) | **616.023** |
| Apple M4 P-core | [`__13.opt.c0c2602b2a1b4f2f.s`](opt/__13.opt.c0c2602b2a1b4f2f.s) | **208.864** |

## Archived assembly cycle counts

Hardware columns report independent-call medians or matched measurements.
An em dash marks an unavailable measurement.

| Archived assembly | Cortex-A76 hardware cycles/call | Apple M4 P-core PMU cycles/call |
| --- | ---: | ---: |
| [`__0.opt.a9758c88b2d4fe96.s`](opt/__0.opt.a9758c88b2d4fe96.s) | — | [336.663989](../../../../../m4-pmu-ulazy2p.csv) |
| [`__0.opt.553b7486ea1f0db4.s`](opt/__0.opt.553b7486ea1f0db4.s) | [957.895](top/README.md#matched-pi-5-results) | [337.360383](../../../../../m4-pmu-ulazy2p.csv) |
| [`__1.opt.638e3074219bd52f.s`](opt/__1.opt.638e3074219bd52f.s) | — | [272.292209](../../../../../m4-pmu-ulazy2p.csv) |
| [`__1.opt.9ef18607419a0eae.s`](opt/__1.opt.9ef18607419a0eae.s) | 894.280 | [270.396355](../../../../../m4-pmu-ulazy2p.csv) |
| [`__2.opt.911fd5a041762813.s`](opt/__2.opt.911fd5a041762813.s) | 834.053 | [310.465979](../../../../../m4-pmu-ulazy2p.csv) |
| [`__2.opt.f8b0d0391cd7bb15.s`](opt/__2.opt.f8b0d0391cd7bb15.s) | — | [302.189012](../../../../../m4-pmu-ulazy2p.csv) |
| [`__3.opt.c4a07aa0222c70a8.s`](opt/__3.opt.c4a07aa0222c70a8.s) | 789.211 | [299.160174](../../../../../m4-pmu-ulazy2p.csv) |
| [`__3.opt.6538b50e462d6b7a.s`](opt/__3.opt.6538b50e462d6b7a.s) | — | [292.169059](../../../../../m4-pmu-ulazy2p.csv) |
| [`__4.opt.f01381e26f1fb03c.s`](opt/__4.opt.f01381e26f1fb03c.s) | — | [292.932276](../../../../../m4-pmu-ulazy2p.csv) |
| [`__4.opt.c86000c37e88687b.s`](opt/__4.opt.c86000c37e88687b.s) | 777.232 | [292.723735](../../../../../m4-pmu-ulazy2p.csv) |
| [`__5.opt.f2a919f33a19fd79.s`](opt/__5.opt.f2a919f33a19fd79.s) | 631.551 | [277.908299](../../../../../m4-pmu-ulazy2p.csv) |
| [`__5.opt.69f567cc2dd35a1e.s`](opt/__5.opt.69f567cc2dd35a1e.s) | — | [283.728435](../../../../../m4-pmu-ulazy2p.csv) |
| [`__6.opt.f2047472783fa59a.s`](opt/__6.opt.f2047472783fa59a.s) | 625.511 | [289.547811](../../../../../m4-pmu-ulazy2p.csv) |
| [`__6.opt.54e2b7a2a3291c91.s`](opt/__6.opt.54e2b7a2a3291c91.s) | — | [291.076297](../../../../../m4-pmu-ulazy2p.csv) |
| [`__7.opt.905a1d4ee197233e.s`](opt/__7.opt.905a1d4ee197233e.s) | — | [279.417632](../../../../../m4-pmu-ulazy2p.csv) |
| [`__7.opt.a8d4cde348230330.s`](opt/__7.opt.a8d4cde348230330.s) | 616.023 | [266.893851](../../../../../m4-pmu-ulazy2p.csv) |
| [`__8.opt.35ce9560dae38f56.s`](opt/__8.opt.35ce9560dae38f56.s) | — | [235.107003](../../../../../m4-pmu-ulazy2p.csv) |
| [`__8.opt.2d7cba65ee517f0b.s`](opt/__8.opt.2d7cba65ee517f0b.s) | — | [233.386090](../../../../../m4-pmu-ulazy2p.csv) |
| [`__9.opt.98636f2ddbe8f792.s`](opt/__9.opt.98636f2ddbe8f792.s) | — | [233.321131](../../../../../m4-pmu-ulazy2p.csv) |
| [`__9.opt.988da3422179072f.s`](opt/__9.opt.988da3422179072f.s) | — | [235.372999](../../../../../m4-pmu-ulazy2p.csv) |
| [`__10.opt.b1587aeb6f789e3f.s`](opt/__10.opt.b1587aeb6f789e3f.s) | — | [229.894856](../../../../../m4-pmu-ulazy2p.csv) |
| [`__10.opt.9b9e73cc0e5f17e2.s`](opt/__10.opt.9b9e73cc0e5f17e2.s) | — | [228.296509](../../../../../m4-pmu-ulazy2p.csv) |
| [`__11.opt.40af08d02622aefc.s`](opt/__11.opt.40af08d02622aefc.s) | — | [222.381229](../../../../../m4-pmu-ulazy2p.csv) |
| [`__11.opt.6a5083546ae0d7d1.s`](opt/__11.opt.6a5083546ae0d7d1.s) | — | [227.737565](../../../../../m4-pmu-ulazy2p.csv) |
| [`__12.opt.1aefd9f79252e433.s`](opt/__12.opt.1aefd9f79252e433.s) | — | 221.379 |
| [`__13.opt.c0c2602b2a1b4f2f.s`](opt/__13.opt.c0c2602b2a1b4f2f.s) | — | [208.864](top/README.md#apple-m4-p-core-selection) |
