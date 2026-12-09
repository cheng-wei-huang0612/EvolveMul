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
| Apple M4 P-core | [`__19.opt.5958257a629795dd.s`](opt/__19.opt.5958257a629795dd.s) | **116.217** |
| Apple M4 E-core | [`__20.opt.8f4258098f7adcd8.s`](opt/__20.opt.8f4258098f7adcd8.s) | **233.336** |

The Pi 5 row reports the standalone median. The Apple M4 rows report
paired PMU scores for independent calls in each archive's selection
comparison.
[Standalone verification](top/README.md#standalone-verification)

## Archived assembly cycle counts

Hardware columns report independent-call medians or matched measurements.
An em dash marks an unavailable measurement.

| Archived assembly | Cortex-A76 hardware cycles/call | Apple M4 P-core PMU cycles/call |
| --- | ---: | ---: |
| [`__0.opt.ff1819199a4f16a4.s`](opt/__0.opt.ff1819199a4f16a4.s) | 597.889 | [207.320614](../../../../../m4-pmu-ulazy2p.csv) |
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
| [`__17.opt.730043136f1690c6.s`](opt/__17.opt.730043136f1690c6.s) | — | [121.600](top/README.md#hardware-cycle-results) |

## Apple M4 core selections, 2026-12-07

The archived candidates were linked and checked byte for byte on a native
Apple M4 running macOS 27.0.1, using Apple Clang 21.0.0 and LLD 21.1.1.
Each archive passed the reference suite with 4,096 deterministic random
inputs and its deterministic edge and ABI cases on each target core.
The accepted correctness runs had zero counter activity on the other core.

The screen compared all passing archives in 11 shuffled A/B/A rounds at
16,384 calls per leg on P-core and 32,768 on E-core. The long comparison
used 51 rounds with the calls per leg listed below. Close rankings were
rechecked with reversed link order and a second 51-round panel. Matched
cycles come from the median candidate-to-bracketing-control ratio scaled
by the pooled median control cycles. For rechecked candidates, the table
uses the geometric mean across panels. The measurements use
`thread_selfcounts` hardware cycles with core residency and retired-
instruction filters. Call and loop costs are included.

| Target | Selected archive | Full SHA-256 | Archives timed | Finalists |
| --- | --- | --- | ---: | ---: |
| Apple M4 P-core | [`__17.opt.730043136f1690c6.s`](opt/__17.opt.730043136f1690c6.s) | `730043136f1690c6ddb843aa5e2bb9b6fb12fe67e9920dea3dd17e85e49b5d34` | 33/33 | 5 |
| Apple M4 E-core | [`__15.opt.6f34348ccbacbe3d.s`](opt/__15.opt.6f34348ccbacbe3d.s) | `6f34348ccbacbe3d42530dfe61657d144bfae5c1a43175a5e9f5447b770a1913` | 33/33 | 5 |

| Target | Matched PMU cycles/call | Standalone PMU cycles/call | Calls per sample | Correctness cases |
| --- | ---: | ---: | ---: | ---: |
| Apple M4 P-core | 121.869 | 121.605 | 32,768 | 2,001,133 |
| Apple M4 E-core | 250.678 | 250.411 | 65,536 | 2,001,133 |

The selected archives passed the native correctness suite with
2,000,000 deterministic random inputs in copies of `top/` outside the repository.
[Standalone package](top/README.md)

## Apple M4 P-core research selection 18 b08fd2f2, 2026-12-08

The source uses independent adjacent-limb EXTR slices for the doubled
stream in the register-streamed CIOS square. The comparison retains the
canonical output contract. This source qualifies under mutation criterion
4a from its 1.71% measured improvement on Apple M4 P-core.

| Evidence | Exact artifact or result |
| --- | --- |
| Source | [`__18.sym.s`](sym/__18.sym.s), SHA-256 `f3dc2752d32807d70eec0b38953daeb67c0b17dbef3580c83ec0830ad87495e6` |
| Optimized artifact | [`__18.opt.b08fd2f27f54a9c2.s`](opt/__18.opt.b08fd2f27f54a9c2.s), SHA-256 `b08fd2f27f54a9c2d93ab5694f49d17b6253206a782e1694d7b1af3110649654` |
| Frozen incumbent | [`__17.opt.730043136f1690c6.s`](opt/__17.opt.730043136f1690c6.s), SHA-256 `730043136f1690c6ddb843aa5e2bb9b6fb12fe67e9920dea3dd17e85e49b5d34` |
| SQIsign comparison image | SHA-256 `ae550d0c17cebd31ab197843232ae2ed36f7e0cf2f78ec95e558dc6cd6922307` |
| Fixed SLOTHY generation | Exact paths, architecture and timing hashes, settings and solver revision are recorded in the saved assembly header |
| P-core correctness | 2,001,133 cases, including the 2,000,000 random inputs, boundaries, aliasing and ABI exercises |
| Paired PMU cycles/call against the incumbent | 119.769 |
| Paired PMU cycles/call against SQIsign | 119.253 |
| Research goal | At most 106.130 cycles/call. The measured gap is +13.123 |
| Standalone package | 118.574 PMU cycles/call, 2,001,133 cases |

Each paired result is the geometric mean of two opposite reference and
link orders, with 51 A/B/A rounds and 32,768 calls per leg on native
macOS. The comparisons use the same 256 independent lazy inputs and
include the full kernel, call and loop. The SQIsign image is from
[`f417ebd4c2c3`](https://github.com/SQISign/the-sqisign/commit/f417ebd4c2c336ad6a9feb6f9255f95fc03acc41).
The SQIsign comparison adds the same per-coefficient conditional subtraction as the frozen canonical control.

## Apple M4 P-core research selection 19 5958257a, 2026-12-08

The scalar CIOS square combines both sparse Montgomery products with their respective high-product tails. Single-word SIMD banks keep each stream independent. This source qualifies under mutation criterion 4a from its
2.97% measured improvement on Apple M4 P-core.

| Evidence | Exact artifact or result |
| --- | --- |
| Source | [`__19.sym.s`](sym/__19.sym.s), SHA-256 `1c4a274bf5882769f8a2f84bd519fe3b6d557e45ec4467aa81e3ff2e7945edaf` |
| Optimized assembly | [`__19.opt.5958257a629795dd.s`](opt/__19.opt.5958257a629795dd.s), SHA-256 `5958257a629795dd4d9ca6bd0e07ed1261130a4692f5368d841e998f99739b13` |
| Frozen incumbent | [`__18.opt.b08fd2f27f54a9c2.s`](opt/__18.opt.b08fd2f27f54a9c2.s), SHA-256 `b08fd2f27f54a9c2d93ab5694f49d17b6253206a782e1694d7b1af3110649654` |
| SQIsign control image | SHA-256 `ae550d0c17cebd31ab197843232ae2ed36f7e0cf2f78ec95e558dc6cd6922307` |
| SLOTHY configuration | Architecture, timing model, tools, settings and their hashes are recorded in the optimized assembly header |
| P-core correctness | 2,001,133 cases, including 2,000,000 random inputs and the boundary, alias and ABI exercises |
| Paired PMU cycles/call against the incumbent | 116.217 |
| Research goal score | 116.172 cycles/call |
| Research goal | At most 106.130 cycles/call. Difference +10.042 |
| Standalone package | 116.249 PMU cycles/call, 2,001,133 cases |

The paired result is the geometric mean of two opposite reference and link
orders, with 51 A/B/A rounds per order and 32,768 calls per leg. Each call
draws from the same deterministic bank of 256 independent inputs.

## Apple M4 E-core research selection 20 8f425809, 2026-12-08

Stripe packed triangular columns with native sum-square rows and combine the signed real normalization into one multiply-subtract. This source qualifies under mutation criterion 4a from its
6.90% measured improvement on Apple M4 E-core.

| Evidence | Exact artifact or result |
| --- | --- |
| Source | [`__20.sym.s`](sym/__20.sym.s), SHA-256 `f0fccdf2f090f733612120eef036936a5ee43356a1d22ae5fd2c4fc74965253d` |
| Optimized assembly | [`__20.opt.8f4258098f7adcd8.s`](opt/__20.opt.8f4258098f7adcd8.s), SHA-256 `8f4258098f7adcd83039c214ed56b98cac526100c86883df9e67f5866207e317` |
| Previous selection | [`__15.opt.6f34348ccbacbe3d.s`](opt/__15.opt.6f34348ccbacbe3d.s), SHA-256 `6f34348ccbacbe3d42530dfe61657d144bfae5c1a43175a5e9f5447b770a1913` |
| SQIsign control image | SHA-256 `ae550d0c17cebd31ab197843232ae2ed36f7e0cf2f78ec95e558dc6cd6922307` |
| SLOTHY configuration | Architecture, timing model, tools, settings and their hashes are recorded in the optimized assembly header |
| E-core correctness | 2,001,133 cases, including 2,000,000 random inputs and the boundary, alias and ABI exercises |
| Paired PMU cycles/call against the incumbent | 233.336 |
| Research goal score | 233.336 cycles/call |
| Research goal | At most 200.503 cycles/call. Difference +32.833 |
| Standalone package | 234.226 PMU cycles/call, 2,001,133 cases |

The paired result is the geometric mean of two opposite reference and link
orders, with 51 A/B/A rounds per order and 65,536 calls per leg. Each call
draws from the same deterministic bank of 256 independent inputs.
