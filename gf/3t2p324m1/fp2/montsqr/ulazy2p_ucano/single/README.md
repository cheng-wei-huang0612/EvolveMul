# Fp2 Montgomery square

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

## Fastest measured assembly

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__7.opt.f3d4af1d550467e8.s`](opt/__7.opt.f3d4af1d550467e8.s) | **230.786** |
| Apple M4 P-core | [`__16.opt.fc5a1dd9707ada6e.s`](opt/__16.opt.fc5a1dd9707ada6e.s) | **71.165** |
| Apple M4 E-core | [`__15.opt.bc65cc6880054d5f.s`](opt/__15.opt.bc65cc6880054d5f.s) | **126.529** |

The Pi 5 row reports the standalone median. The Apple M4 rows report
paired PMU scores for independent calls in each archive's selection
comparison.
[Standalone verification](top/README.md#standalone-verification)

## Archived assembly cycle counts

Hardware columns report independent-call medians or matched measurements.
An em dash marks an unavailable measurement.

| Archived assembly | Cortex-A76 hardware cycles/call | Apple M4 P-core PMU cycles/call |
| --- | ---: | ---: |
| [`__0.opt.6e9079eea6367a06.s`](opt/__0.opt.6e9079eea6367a06.s) | — | [129.075481](../../../../../m4-pmu-ulazy2p.csv) |
| [`__0.opt.5bdf2cff528628eb.s`](opt/__0.opt.5bdf2cff528628eb.s) | 325.082 | [128.964913](../../../../../m4-pmu-ulazy2p.csv) |
| [`__1.opt.9f2ed9d2aa7347e5.s`](opt/__1.opt.9f2ed9d2aa7347e5.s) | — | [79.905091](../../../../../m4-pmu-ulazy2p.csv) |
| [`__1.opt.fbd7108cbc0f9622.s`](opt/__1.opt.fbd7108cbc0f9622.s) | 290.164 | [78.163778](../../../../../m4-pmu-ulazy2p.csv) |
| [`__2.opt.fddddd044a6a98db.s`](opt/__2.opt.fddddd044a6a98db.s) | — | [79.529878](../../../../../m4-pmu-ulazy2p.csv) |
| [`__2.opt.3cd8d4839305aec6.s`](opt/__2.opt.3cd8d4839305aec6.s) | 299.766 | [79.100679](../../../../../m4-pmu-ulazy2p.csv) |
| [`__3.opt.34f7649b172704ce.s`](opt/__3.opt.34f7649b172704ce.s) | — | [105.198396](../../../../../m4-pmu-ulazy2p.csv) |
| [`__3.opt.ab796835c4a02300.s`](opt/__3.opt.ab796835c4a02300.s) | 296.864 | [103.762266](../../../../../m4-pmu-ulazy2p.csv) |
| [`__4.opt.1fee9711e7d12554.s`](opt/__4.opt.1fee9711e7d12554.s) | — | [81.367095](../../../../../m4-pmu-ulazy2p.csv) |
| [`__4.opt.eece76b3d4c66fa7.s`](opt/__4.opt.eece76b3d4c66fa7.s) | 255.590 | [80.858043](../../../../../m4-pmu-ulazy2p.csv) |
| [`__5.opt.5fd22b0c0e5d44cd.s`](opt/__5.opt.5fd22b0c0e5d44cd.s) | — | [79.635361](../../../../../m4-pmu-ulazy2p.csv) |
| [`__5.opt.16080a6e1af8460b.s`](opt/__5.opt.16080a6e1af8460b.s) | 252.289 | [77.464053](../../../../../m4-pmu-ulazy2p.csv) |
| [`__6.opt.eb04923b0d1fb68d.s`](opt/__6.opt.eb04923b0d1fb68d.s) | — | [76.012980](../../../../../m4-pmu-ulazy2p.csv) |
| [`__6.opt.754ed9862201ddf6.s`](opt/__6.opt.754ed9862201ddf6.s) | 237.785 | [75.855480](../../../../../m4-pmu-ulazy2p.csv) |
| [`__7.opt.f3d4af1d550467e8.s`](opt/__7.opt.f3d4af1d550467e8.s) | 230.786 | [74.289244](../../../../../m4-pmu-ulazy2p.csv) |
| [`__7.opt.fe4fa5bdc0fd788c.s`](opt/__7.opt.fe4fa5bdc0fd788c.s) | — | [74.792770](../../../../../m4-pmu-ulazy2p.csv) |
| [`__8.opt.aed4560f91190dba.s`](opt/__8.opt.aed4560f91190dba.s) | — | [87.247442](../../../../../m4-pmu-ulazy2p.csv) |
| [`__8.opt.faa8aa3fa5ed0bbe.s`](opt/__8.opt.faa8aa3fa5ed0bbe.s) | 241.753 | [86.979344](../../../../../m4-pmu-ulazy2p.csv) |
| [`__9.opt.e441a0dd254b6da9.s`](opt/__9.opt.e441a0dd254b6da9.s) | 231.060 | [74.222073](../../../../../m4-pmu-ulazy2p.csv) |
| [`__9.opt.0b5e8038e678166c.s`](opt/__9.opt.0b5e8038e678166c.s) | — | [74.303623](../../../../../m4-pmu-ulazy2p.csv) |
| [`__10.opt.7b557da0d0037c1e.s`](opt/__10.opt.7b557da0d0037c1e.s) | — | [98.289974](../../../../../m4-pmu-ulazy2p.csv) |
| [`__10.opt.ffb18af9dedd0738.s`](opt/__10.opt.ffb18af9dedd0738.s) | — | [98.688741](../../../../../m4-pmu-ulazy2p.csv) |
| [`__11.opt.5a2dd7f10ea02d09.s`](opt/__11.opt.5a2dd7f10ea02d09.s) | — | [75.779130](../../../../../m4-pmu-ulazy2p.csv) |
| [`__11.opt.92170cef8e0b4f7c.s`](opt/__11.opt.92170cef8e0b4f7c.s) | — | [76.184905](../../../../../m4-pmu-ulazy2p.csv) |
| [`__12.opt.56c6e0759365984f.s`](opt/__12.opt.56c6e0759365984f.s) | — | [73.553503](../../../../../m4-pmu-ulazy2p.csv) |
| [`__12.opt.011803990305a443.s`](opt/__12.opt.011803990305a443.s) | — | [72.348759](../../../../../m4-pmu-ulazy2p.csv) |
| [`__13.opt.110b8ec77529de5e.s`](opt/__13.opt.110b8ec77529de5e.s) | — | [71.916](top/README.md#raspberry-pi-5) |
| [`__14.opt.c9bf3f3fdd4f5f2c.s`](opt/__14.opt.c9bf3f3fdd4f5f2c.s) | — | 79.915 |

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
| Apple M4 P-core | [`__13.opt.110b8ec77529de5e.s`](opt/__13.opt.110b8ec77529de5e.s) | `110b8ec77529de5e17b77bc1f3fd0e67ceb0488bb370c4d6fe282d5a212a6fb3` | 28/28 | 5 |
| Apple M4 E-core | [`__13.opt.110b8ec77529de5e.s`](opt/__13.opt.110b8ec77529de5e.s) | `110b8ec77529de5e17b77bc1f3fd0e67ceb0488bb370c4d6fe282d5a212a6fb3` | 28/28 | 5 |

| Target | Matched PMU cycles/call | Standalone PMU cycles/call | Calls per sample | Correctness cases |
| --- | ---: | ---: | ---: | ---: |
| Apple M4 P-core | 71.857 | 71.877 | 32,768 | 2,000,775 |
| Apple M4 E-core | 131.267 | 131.132 | 65,536 | 2,000,775 |

The selected archives passed the native correctness suite with
2,000,000 deterministic random inputs in copies of `top/` outside the repository.
[Standalone package](top/README.md)

## Apple M4 E-core research selection 15 bc65cc68, 2026-12-08

The square lifts the real difference by three moduli in redundant radix-28 digits. Its direct input windows reuse a preloaded upper lift, and both products use the paired word fold. This source qualifies under mutation criterion 4a from its
3.57% measured improvement on Apple M4 E-core.

| Evidence | Exact artifact or result |
| --- | --- |
| Source | [`__15.sym.s`](sym/__15.sym.s), SHA-256 `39008520689ab6245681ec1496ac64510bd6dc158f240805405add1111c65431` |
| Optimized assembly | [`__15.opt.bc65cc6880054d5f.s`](opt/__15.opt.bc65cc6880054d5f.s), SHA-256 `bc65cc6880054d5f86a1db2a9a5fbf0971f360f5bf011c91a21578545d9d2302` |
| Frozen incumbent | [`__13.opt.110b8ec77529de5e.s`](opt/__13.opt.110b8ec77529de5e.s), SHA-256 `110b8ec77529de5e17b77bc1f3fd0e67ceb0488bb370c4d6fe282d5a212a6fb3` |
| SQIsign control image | SHA-256 `1ed83e60f374bbaeadf3c32597cda6dfe5e13f7b247f38b188df913ec33368af` |
| SLOTHY configuration | Architecture, timing model, tools, settings and their hashes are recorded in the optimized assembly header |
| E-core correctness | 2,000,775 cases, including 2,000,000 random inputs and the boundary, alias and ABI exercises |
| Paired PMU cycles/call against the incumbent | 126.529 |
| Research goal score | 126.529 cycles/call |
| Research goal | At most 104.968 cycles/call. Difference +21.561 |
| Standalone package | 126.472 PMU cycles/call, 2,000,775 cases |

The paired result is the geometric mean of two opposite reference and link
orders, with 51 A/B/A rounds per order and 65,536 calls per leg. Each call
draws from the same deterministic bank of 256 independent inputs.

## Apple M4 P-core research selection 16 fc5a1dd9, 2026-12-08

Retire the paired radix-27 convolution into native quotient words and compute the sparse product while the remaining columns are in flight. This source qualifies under mutation criterion 4a from its
1.06% measured improvement on Apple M4 P-core.

| Evidence | Exact artifact or result |
| --- | --- |
| Source | [`__16.sym.s`](sym/__16.sym.s), SHA-256 `083671199db975d7bcfa57ad9d18653cb1ce98d2e2dd7f8af724077119131483` |
| Optimized assembly | [`__16.opt.fc5a1dd9707ada6e.s`](opt/__16.opt.fc5a1dd9707ada6e.s), SHA-256 `fc5a1dd9707ada6ee79af4e5a9e78dd20d12fb8646880e4b7c7e03883ec80cb5` |
| Frozen incumbent | [`__13.opt.110b8ec77529de5e.s`](opt/__13.opt.110b8ec77529de5e.s), SHA-256 `110b8ec77529de5e17b77bc1f3fd0e67ceb0488bb370c4d6fe282d5a212a6fb3` |
| SQIsign control image | SHA-256 `1ed83e60f374bbaeadf3c32597cda6dfe5e13f7b247f38b188df913ec33368af` |
| SLOTHY configuration | Architecture, timing model, tools, settings and their hashes are recorded in the optimized assembly header |
| P-core correctness | 2,000,775 cases, including 2,000,000 random inputs and the boundary, alias and ABI exercises |
| Paired PMU cycles/call against the incumbent | 71.165 |
| Research goal score | 71.165 cycles/call |
| Research goal | At most 57.540 cycles/call. Difference +13.625 |
| Standalone package | 71.177 PMU cycles/call, 2,000,775 cases |

The paired result is the geometric mean of two opposite reference and link
orders, with 51 A/B/A rounds per order and 32,768 calls per leg. Each call
draws from the same deterministic bank of 256 independent inputs.
