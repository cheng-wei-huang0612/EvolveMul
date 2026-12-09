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
| Apple M4 P-core | [`__15.opt.9fe437b580f43407.s`](opt/__15.opt.9fe437b580f43407.s) | **198.808** |
| Apple M4 E-core | [`__10.opt.b1587aeb6f789e3f.s`](opt/__10.opt.b1587aeb6f789e3f.s) | **374.005** |

The Pi 5 row reports the standalone median. The Apple M4 rows report
the paired independent-call PMU scores. The [standalone package](top/README.md)
records the selected paths, full artifact hashes, and delivery verification.

## Archived assembly cycle counts

Hardware columns report independent-call medians or matched measurements.
An em dash marks an unavailable measurement.

| Archived assembly | Cortex-A76 hardware cycles/call | Apple M4 P-core PMU cycles/call |
| --- | ---: | ---: |
| [`__0.opt.a9758c88b2d4fe96.s`](opt/__0.opt.a9758c88b2d4fe96.s) | — | [336.663989](../../../../../m4-pmu-ulazy2p.csv) |
| [`__0.opt.553b7486ea1f0db4.s`](opt/__0.opt.553b7486ea1f0db4.s) | 957.895 | [337.360383](../../../../../m4-pmu-ulazy2p.csv) |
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
| [`__13.opt.c0c2602b2a1b4f2f.s`](opt/__13.opt.c0c2602b2a1b4f2f.s) | — | 208.864 |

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
| Apple M4 P-core | [`__13.opt.c0c2602b2a1b4f2f.s`](opt/__13.opt.c0c2602b2a1b4f2f.s) | `c0c2602b2a1b4f2faecf779c1428b6d4e37fb3317c4693f4e6f5573c7d710fe9` | 26/26 | 5 |
| Apple M4 E-core | [`__10.opt.b1587aeb6f789e3f.s`](opt/__10.opt.b1587aeb6f789e3f.s) | `b1587aeb6f789e3f712de5487e8f4dd75c693c4cf06804f838e0d7efac079c95` | 26/26 | 5 |

| Target | Matched PMU cycles/call | Standalone PMU cycles/call | Calls per sample | Correctness cases |
| --- | ---: | ---: | ---: | ---: |
| Apple M4 P-core | 209.046 | 209.112 | 32,768 | 2,001,461 |
| Apple M4 E-core | 374.005 | 373.845 | 65,536 | 2,001,461 |

The selected archives passed the native correctness suite with
2,000,000 deterministic random inputs in copies of `top/` outside the repository.
[Standalone package](top/README.md)

## Apple M4 P-core research selection 14 fef61fe3, 2026-12-08

The source uses independent adjacent-limb EXTR slices for the doubled
stream in the register-streamed CIOS square. The comparison retains the
canonical output contract. This source qualifies under mutation criterion
4a from its 0.70% measured improvement on Apple M4 P-core.

| Evidence | Exact artifact or result |
| --- | --- |
| Source | [`__14.sym.s`](sym/__14.sym.s), SHA-256 `a50bb404b5721a5c17179b68ea8916a8270ce2d92eebce9858df560fa6054950` |
| Optimized artifact | [`__14.opt.fef61fe31ee6a37f.s`](opt/__14.opt.fef61fe31ee6a37f.s), SHA-256 `fef61fe31ee6a37f6178fd95702f27f9d1e2463bc75de92a0a84455da397f70c` |
| Frozen incumbent | [`__13.opt.c0c2602b2a1b4f2f.s`](opt/__13.opt.c0c2602b2a1b4f2f.s), SHA-256 `c0c2602b2a1b4f2faecf779c1428b6d4e37fb3317c4693f4e6f5573c7d710fe9` |
| SQIsign comparison image | SHA-256 `e9b210cdf748ca61c7d20537d87ecef960fa0359b232133cab633663259d7fb1` |
| Fixed SLOTHY generation | Exact paths, architecture and timing hashes, settings and solver revision are recorded in the saved assembly header |
| P-core correctness | 2,001,461 cases, including the 2,000,000 random inputs, boundaries, aliasing and ABI exercises |
| Paired PMU cycles/call against the incumbent | 207.573 |
| Paired PMU cycles/call against SQIsign | 207.930 |
| Research goal | At most 186.349 cycles/call. The measured gap is +21.581 |
| Standalone package | 207.554 PMU cycles/call, 2,001,461 cases |

Each paired result is the geometric mean of two opposite reference and
link orders, with 51 A/B/A rounds and 32,768 calls per leg on native
macOS. The comparisons use the same 256 independent lazy inputs and
include the full kernel, call and loop. The SQIsign image is from
[`f417ebd4c2c3`](https://github.com/SQISign/the-sqisign/commit/f417ebd4c2c336ad6a9feb6f9255f95fc03acc41).
The SQIsign comparison adds the same per-coefficient conditional subtraction as the frozen canonical control.

## Apple M4 P-core research selection 14 c171f4cc, 2026-12-08

Reoptimize the existing symbolic source with a shorter fixed-register window. The optimized archive is from the identical symbolic source. This source qualifies under mutation criterion 4a from its
0.28% measured improvement on Apple M4 P-core.

| Evidence | Exact artifact or result |
| --- | --- |
| Source | [`__14.sym.s`](sym/__14.sym.s), SHA-256 `a50bb404b5721a5c17179b68ea8916a8270ce2d92eebce9858df560fa6054950` |
| Optimized assembly | [`__14.opt.c171f4cc66e75745.s`](opt/__14.opt.c171f4cc66e75745.s), SHA-256 `c171f4cc66e757458e07bf10a1576f6ce0ef14bd1c6d81784c8e75b5ff813004` |
| Previous selection | [`__14.opt.fef61fe31ee6a37f.s`](opt/__14.opt.fef61fe31ee6a37f.s), SHA-256 `fef61fe31ee6a37f6178fd95702f27f9d1e2463bc75de92a0a84455da397f70c` |
| SQIsign control image | SHA-256 `e9b210cdf748ca61c7d20537d87ecef960fa0359b232133cab633663259d7fb1` |
| SLOTHY configuration | Architecture, timing model, tools, settings and their hashes are recorded in the optimized assembly header |
| P-core correctness | 2,001,461 cases, including 2,000,000 random inputs and the boundary, alias and ABI exercises |
| Paired PMU cycles/call against the incumbent | 207.337 |
| Research goal score | 207.310 cycles/call |
| Research goal | At most 186.349 cycles/call. Difference +20.961 |
| Standalone package | 207.069 PMU cycles/call, 2,001,461 cases |

The paired result is the geometric mean of two opposite reference and link
orders, with 51 A/B/A rounds per order and 32,768 calls per leg. Each call
draws from the same deterministic bank of 256 independent inputs.

## Apple M4 P-core research candidate 15 5bcf0940, 2026-12-08

Start the sparse Montgomery correction from the retiring row digit and combine it early with the upper accumulator. Preserve the branchless canonical correction for both output coefficients. This source qualifies under mutation criterion 4a from its
1.40% measured improvement on Apple M4 P-core.

| Evidence | Exact artifact or result |
| --- | --- |
| Source | [`__15.sym.s`](sym/__15.sym.s), SHA-256 `b7579f81bc6daa5d259f271d01824ad36af452d9f317799d142b56f386a03d13` |
| Optimized assembly | [`__15.opt.5bcf0940f20697e2.s`](opt/__15.opt.5bcf0940f20697e2.s), SHA-256 `5bcf0940f20697e2cbc6507f407272ac4d3b4c8d4e2f3a1e6e7ef1daa48065be` |
| Previous selection | [`__14.opt.c171f4cc66e75745.s`](opt/__14.opt.c171f4cc66e75745.s), SHA-256 `c171f4cc66e757458e07bf10a1576f6ce0ef14bd1c6d81784c8e75b5ff813004` |
| SQIsign control image | SHA-256 `e9b210cdf748ca61c7d20537d87ecef960fa0359b232133cab633663259d7fb1` |
| SLOTHY configuration | Architecture, timing model, tools, settings and their hashes are recorded in the optimized assembly header |
| P-core correctness | 2,001,461 cases, including 2,000,000 random inputs and the boundary, alias and ABI exercises |
| Paired PMU cycles/call against the incumbent | 204.412 |
| Research goal score | 204.196 cycles/call |
| Independent replication of the research score | 204.405 cycles/call |
| Research goal | Strictly below 186.349 cycles/call. Short of target, difference +17.847 cycles/call |
| Distinct symbolic source attempts | 1,000 |
| Standalone package | 204.240 PMU cycles/call, 2,001,461 cases |

The paired result is the geometric mean of two opposite reference and link
orders, with 51 A/B/A rounds per order and 32,768 calls per leg. Each call
draws from the same deterministic bank of 256 independent inputs.

## Apple M4 P-core schedule retune 15 4ea6b5cb, 2026-12-08

Reoptimized the same retained symbolic bytes with a different SLOTHY
schedule. The optimized archive header records the exact solver runtime,
timing model and effective window settings. The comparison covers independent
calls with `FEEDBACK=0`, using two opposite reference and link orders with
51 A/B/A rounds and 32,768 calls per leg in each order.

| Evidence | Exact artifact or result |
| --- | --- |
| Symbolic input | [__15.sym.s](sym/__15.sym.s), SHA-256 `b7579f81bc6daa5d259f271d01824ad36af452d9f317799d142b56f386a03d13` |
| Retuned assembly | [__15.opt.4ea6b5cb0c9b8133.s](opt/__15.opt.4ea6b5cb0c9b8133.s), SHA-256 `4ea6b5cb0c9b8133afdd0389d9b8a9f1e902c3ffa3fbe4f9359aa65a4cb3a1b8` |
| Scheduling seed | [__15.opt.5bcf0940f20697e2.s](opt/__15.opt.5bcf0940f20697e2.s), SHA-256 `5bcf0940f20697e2cbc6507f407272ac4d3b4c8d4e2f3a1e6e7ef1daa48065be` |
| Prior research archive | [__15.opt.5bcf0940f20697e2.s](opt/__15.opt.5bcf0940f20697e2.s), SHA-256 `5bcf0940f20697e2cbc6507f407272ac4d3b4c8d4e2f3a1e6e7ef1daa48065be` |
| SQIsign comparison image | SHA-256 `e9b210cdf748ca61c7d20537d87ecef960fa0359b232133cab633663259d7fb1`, frozen baseline 207.055 cycles/call |
| Paired PMU cycles/call against the frozen SQIsign baseline | 203.143 |
| Independent replication | 203.118 cycles/call |
| Direct paired change relative to the prior research archive | -0.646% |
| Research target | Strictly below 186.349 cycles/call, difference +16.794 |
| P-core correctness | 2,001,461 cases |
| Standalone P-core | 202.730 PMU cycles/call, 2,001,461 correctness cases |

The cumulative number of distinct symbolic source attempts remains 1,000.
This result retains an additional optimized schedule of the same source.

## Apple M4 P-core schedule retune 15 46df054f, 2026-12-08

Reoptimized the same retained symbolic bytes with a different SLOTHY
schedule. The optimized archive header records the exact solver runtime,
timing model and effective window settings. The comparison covers independent
calls with `FEEDBACK=0`, using two opposite reference and link orders with
51 A/B/A rounds and 32,768 calls per leg in each order.

The forward pass kept the existing register assignment and scheduled
22 windows around the sparse Montgomery correction's high-word multiply.
Each window covered up to 31 instructions before its anchor and 18
starting at its anchor. The archive header lists the exact windows.

| Evidence | Exact artifact or result |
| --- | --- |
| Symbolic input | [__15.sym.s](sym/__15.sym.s), SHA-256 `b7579f81bc6daa5d259f271d01824ad36af452d9f317799d142b56f386a03d13` |
| Retuned assembly | [__15.opt.46df054f948afef3.s](opt/__15.opt.46df054f948afef3.s), SHA-256 `46df054f948afef388458611fe61a0983fbfcc99cab5ca1d04b94257d632e528` |
| Scheduling seed | [__15.opt.4ea6b5cb0c9b8133.s](opt/__15.opt.4ea6b5cb0c9b8133.s), SHA-256 `4ea6b5cb0c9b8133afdd0389d9b8a9f1e902c3ffa3fbe4f9359aa65a4cb3a1b8` |
| Prior research archive | [__15.opt.5bcf0940f20697e2.s](opt/__15.opt.5bcf0940f20697e2.s), SHA-256 `5bcf0940f20697e2cbc6507f407272ac4d3b4c8d4e2f3a1e6e7ef1daa48065be` |
| SQIsign comparison image | SHA-256 `e9b210cdf748ca61c7d20537d87ecef960fa0359b232133cab633663259d7fb1`, frozen baseline 207.055 cycles/call |
| Paired PMU cycles/call against the frozen SQIsign baseline | 202.699 |
| Independent replication | 202.765 cycles/call |
| Direct paired change relative to the prior research archive | -0.815% |
| Research target | Strictly below 186.349 cycles/call, difference +16.350 |
| P-core correctness | 2,001,461 cases |
| Standalone P-core | 202.568 PMU cycles/call, 2,001,461 correctness cases |

The cumulative number of distinct symbolic source attempts remains 1,000.
The continuation evaluated 42 schedule configurations using the retained
symbolic sources. A further reverse fold pass measured 202.671 and
202.678 cycles/call against SQIsign. Its direct comparison with this
archive showed a 0.017% difference, within the observed run-to-run
variation.

## Apple M4 P-core carry-front schedule 15 692228e6, 2026-12-08

Cut the allocated region ten instructions after each of its 22 scalar
operand transfers. The forward pass allowed register renaming with
fixed live-in and live-out registers at each window. Two successive
entry windows and one later row changed. The other 20 windows used
their input schedules after the solver reached its window limit. The
complete region passed the SLOTHY data-flow self-check. The archive
header records the timing model and effective generation settings.

The artifact passed the existing native Apple M4 P-core suite with
Apple Clang 21.0.0 and LLD 21.1.1. The comparison uses `FEEDBACK=0`,
51 A/B/A rounds in each of two opposite reference and link orders, and
32,768 calls per leg. The standalone runner used a copy of `top/`
outside the checkout with the exact archive passed to the P-core runner.

| Evidence | Exact artifact or result |
| --- | --- |
| Symbolic input | [__15.sym.s](sym/__15.sym.s), SHA-256 `b7579f81bc6daa5d259f271d01824ad36af452d9f317799d142b56f386a03d13` |
| Retuned assembly | [__15.opt.692228e6f0318574.s](opt/__15.opt.692228e6f0318574.s), SHA-256 `692228e6f0318574af94e082a37561f36f94965d0fbf2677f4275778152fde7e` |
| Scheduling seed | [__15.opt.46df054f948afef3.s](opt/__15.opt.46df054f948afef3.s), SHA-256 `46df054f948afef388458611fe61a0983fbfcc99cab5ca1d04b94257d632e528` |
| SQIsign comparison image | SHA-256 `e9b210cdf748ca61c7d20537d87ecef960fa0359b232133cab633663259d7fb1`, frozen baseline 207.055 cycles/call |
| Paired PMU cycles/call against the frozen SQIsign baseline | 201.658 |
| Independent replication | 201.637 cycles/call |
| Direct paired change relative to the previous research archive | -0.494% and -0.484% |
| Research target | Strictly below 186.349 cycles/call, difference +15.309 |
| P-core correctness | 2,001,461 cases |
| Standalone P-core | 201.560 PMU cycles/call, 2,001,461 correctness cases |

The repeated improvement qualifies under mutation criterion 4a. The
cumulative count of distinct source attempts is 1,000. The new archive
reuses the same retained symbolic source.

## Apple M4 P-core schedule 15 9e9be83b, 2026-12-08

The row cuts are 14 instructions after each operand transfer. The schedule uses the transfers register binding policy with a last-use limit of 24 instructions. SLOTHY changed 14 windows and retained the seed schedule in 9 windows after their solver limits. The complete region passed the SLOTHY data-flow self-check. The archive header records the model and settings. Flag producers and consumers kept their relative order.

The exact archive passed the existing native Apple M4 P-core suite with
Apple Clang 21.0.0 and LLD 21.1.1. The comparison uses `FEEDBACK=0`,
two opposite reference and link orders with 51 A/B/A rounds per order,
and 32,768 calls per leg. The standalone runner used a copy of `top/`
outside the checkout.

| Evidence | Exact artifact or result |
| --- | --- |
| Symbolic input | [__15.sym.s](sym/__15.sym.s), SHA-256 `b7579f81bc6daa5d259f271d01824ad36af452d9f317799d142b56f386a03d13` |
| Optimized assembly | [__15.opt.9e9be83b7a42e430.s](opt/__15.opt.9e9be83b7a42e430.s), SHA-256 `9e9be83b7a42e43097b1283db2435b4e000a7ed99fd25e66b56e23e48848cbef` |
| Scheduling seed | [__15.opt.692228e6f0318574.s](opt/__15.opt.692228e6f0318574.s), SHA-256 `692228e6f0318574af94e082a37561f36f94965d0fbf2677f4275778152fde7e` |
| SQIsign comparison image | SHA-256 `e9b210cdf748ca61c7d20537d87ecef960fa0359b232133cab633663259d7fb1`, frozen baseline 207.055 cycles/call |
| Paired PMU cycles/call against the frozen SQIsign baseline | 201.133 |
| Independent replication | 201.175 cycles/call |
| Direct paired change relative to preceding research archive | -0.315% and -0.308% against `692228e6f0318574af94e082a37561f36f94965d0fbf2677f4275778152fde7e` |
| Research target | Strictly below 186.349 cycles/call, difference +14.784 |
| P-core correctness | 2,001,461 cases |
| Standalone P-core | 200.902 PMU cycles/call, 2,001,461 correctness cases |

The repeated measurement qualifies under mutation criterion 4a. The
cumulative count of distinct symbolic source attempts is 1,000.

This continuation tried 84 scheduling configurations and invoked
the CP-SAT solver 715 times. All trials used previously counted symbolic sources.


## Apple M4 P-core schedule 15 5392159c, 2026-12-08

SLOTHY scheduled the existing fixed-offset callee-save operations around the
arithmetic. The stack-adjusting save and restore were fixed anchors. The
complete checked region preserved the stack addresses, instruction count,
physical register homes, and the relative arithmetic instruction order. The
archive header records the scope and movement for each ABI window.

The exact archive passed the existing native Apple M4 P-core suite on
macOS 27.0.1 with Apple Clang 21.0.0 and LLD 21.1.1. The comparison uses
`FEEDBACK=0`, two opposite reference and link orders with 51 A/B/A rounds
per order, and 32,768 calls per leg. Direct comparisons use the same
protocol against the round's incumbent. The standalone runner used a
copy of `top/` outside the checkout.

| Evidence | Exact artifact or result |
| --- | --- |
| Symbolic input | [__15.sym.s](sym/__15.sym.s), SHA-256 `b7579f81bc6daa5d259f271d01824ad36af452d9f317799d142b56f386a03d13` |
| Optimized assembly | [__15.opt.5392159c3dbf7872.s](opt/__15.opt.5392159c3dbf7872.s), SHA-256 `5392159c3dbf787288f04a9f4540a306cc00c9a6621e656abade82892d23ed55` |
| Scheduling seed | [__15.opt.9e9be83b7a42e430.s](opt/__15.opt.9e9be83b7a42e430.s), SHA-256 `9e9be83b7a42e43097b1283db2435b4e000a7ed99fd25e66b56e23e48848cbef` |
| SQIsign comparison image | SHA-256 `e9b210cdf748ca61c7d20537d87ecef960fa0359b232133cab633663259d7fb1`, frozen baseline 207.055 cycles/call |
| Paired PMU cycles/call against the frozen SQIsign baseline | 200.952 |
| Independent replication | 200.887 cycles/call |
| Direct paired change relative to the round's incumbent | -0.078% and -0.103% |
| Research target | Strictly below 186.349 cycles/call, difference +14.603 |
| P-core correctness | 2,001,461 cases |
| Standalone P-core | 200.660 PMU cycles/call, 2,001,461 correctness cases |

The direct measurement qualifies under mutation criterion 4a. The cumulative
number of distinct symbolic source attempts is 1,000, with two retained
sources from the expanded search.


## Apple M4 P-core schedule 15 b63e5b16, 2026-12-08

SLOTHY advanced the existing paired restores, including the post-indexed
stack-pointer writeback. The temporary architecture extension models both
native writeback forms with explicit SP dependencies. The solver constrained
the allocation to precede all fixed-offset frame accesses and the
deallocation to follow all restores. The complete schedule passed the data-
flow selfcheck.

The exact archive passed the existing native Apple M4 P-core suite on
macOS 27.0.1 with Apple Clang 21.0.0 and LLD 21.1.1. The comparison uses
`FEEDBACK=0`, two opposite reference and link orders with 51 A/B/A rounds
per order, and 32,768 calls per leg. Direct comparisons use the same
protocol against [__15.opt.5392159c3dbf7872.s](opt/__15.opt.5392159c3dbf7872.s) with SHA-256
`5392159c3dbf787288f04a9f4540a306cc00c9a6621e656abade82892d23ed55`. The standalone runner used a
copy of `top/` outside the checkout.

| Evidence | Exact artifact or result |
| --- | --- |
| Symbolic input | [__15.sym.s](sym/__15.sym.s), SHA-256 `b7579f81bc6daa5d259f271d01824ad36af452d9f317799d142b56f386a03d13` |
| Optimized assembly | [__15.opt.b63e5b1608fb41b4.s](opt/__15.opt.b63e5b1608fb41b4.s), SHA-256 `b63e5b1608fb41b4a0010212d0335fe39a75669e2c962c2c2cd224c5be81d59a` |
| Scheduling seed | [__15.opt.9e9be83b7a42e430.s](opt/__15.opt.9e9be83b7a42e430.s), SHA-256 `9e9be83b7a42e43097b1283db2435b4e000a7ed99fd25e66b56e23e48848cbef` |
| SQIsign comparison image | SHA-256 `e9b210cdf748ca61c7d20537d87ecef960fa0359b232133cab633663259d7fb1`, frozen baseline 207.055 cycles/call |
| Paired PMU cycles/call against the frozen SQIsign baseline | 200.567 |
| Independent replication | 200.500 cycles/call |
| Direct paired change relative to the round's incumbent | -0.204% and -0.190% |
| Research target | Strictly below 186.349 cycles/call, difference +14.218 |
| P-core correctness | 2,001,461 cases |
| Standalone P-core | 200.405 PMU cycles/call, 2,001,461 correctness cases |

The direct measurement qualifies under mutation criterion 4a. The cumulative
number of distinct symbolic source attempts is 1,000, with two retained
sources from the expanded search.

This continuation tested 326 configurations including checked compositions.
CP-SAT ran 882 scheduling solves and 267 feasibility solves for hints. The
distinct symbolic source count remained 1,000. The requested P-core research
target is unmet.

## Apple M4 P-core scheduling comparison, 2026-12-08

The continuation ran 227 allocation, scheduling, and composition
configurations on existing symbolic inputs. It invoked SLOTHY's CP-SAT solver
1,808 times and ran 104 additional feasibility checks for solver hints. The
best mixed scalar and AdvSIMD split-product schedule in the short PMU screen
measured 218.320 cycles/call. The two strongest tail-screen candidates were
about 0.10% slower in direct long comparisons. The best boundary candidate had
a 0.005% paired advantage that was within the repeated PMU variation. The
requested research target is unmet.

## Apple M4 P-core schedule 15 64427ede, 2026-12-08

The row scheduler advanced two vector-to-GPR transfers and 18 products
within the general-purpose register budget. It reassigned six live values.
The complete instruction permutation passed SLOTHY's data-flow selfcheck
and a fixed-order allocation check. The frame and memory access order
follow the scheduling seed.

The native suite used Apple Clang 21.0.0 and LLD 21.1.1. The primary and
independent replication used `FEEDBACK=0`, two opposite reference and link
orders with 51 A/B/A rounds each, and 32,768 calls per leg. The standalone
runner used the same assembly in a copy of `top/` outside the checkout.

| Evidence | Exact artifact or result |
| --- | --- |
| Symbolic input | [__15.sym.s](sym/__15.sym.s), SHA-256 `b7579f81bc6daa5d259f271d01824ad36af452d9f317799d142b56f386a03d13` |
| Optimized assembly | [__15.opt.64427ede3c36be2a.s](opt/__15.opt.64427ede3c36be2a.s), SHA-256 `64427ede3c36be2a674880a2f43368975c26ba150ac001a07a36e50e848325c9` |
| Scheduling seed and direct comparison | [__15.opt.b63e5b1608fb41b4.s](opt/__15.opt.b63e5b1608fb41b4.s), SHA-256 `b63e5b1608fb41b4a0010212d0335fe39a75669e2c962c2c2cd224c5be81d59a` |
| SQIsign comparison image | SHA-256 `e9b210cdf748ca61c7d20537d87ecef960fa0359b232133cab633663259d7fb1`, frozen baseline 207.055 cycles/call |
| Paired PMU cycles/call against the frozen baseline | 200.13372366546307 |
| Independent replication | 200.1817609628953 cycles/call |
| Direct paired change | −0.206% and −0.156% in the primary run, −0.177% and −0.184% in the replication |
| Research target | Strictly below 186.349 cycles/call, difference +13.784724 |
| Native P-core correctness | 2,001,461 cases |
| Standalone P-core | 200.220 PMU cycles/call, 2,001,461 correctness cases, zero rejected PMU intervals |

The repeated direct measurements qualify this research archive under
mutation criterion 4a.

## Apple M4 P-core schedule 15 d703348e, 2026-12-08

The study composed checked row movements on the `b63e5b1608fb41b4`
allocation. It used part of the initial imaginary-row schedule that
shortened the lifetimes of later-consumed products and retained the
other regions from `64427ede3c36be2a`. The archive header records the
fragment hashes and final permutation. The full function passed SLOTHY's
data-flow selfcheck, the fixed-order register check, and the assembly
audit.

Each comparison used `FEEDBACK=0`, two opposite reference and link orders
with 51 A/B/A rounds each, and 32,768 calls per leg. The native suite used
Apple Clang 21.0.0 and LLD 21.1.1. The standalone verification used an
external copy of `top/` with the same assembly bytes.

| Evidence | Exact artifact or result |
| --- | --- |
| Symbolic input | [__15.sym.s](sym/__15.sym.s), SHA-256 `b7579f81bc6daa5d259f271d01824ad36af452d9f317799d142b56f386a03d13` |
| Optimized assembly | [__15.opt.d703348e656af9fa.s](opt/__15.opt.d703348e656af9fa.s), SHA-256 `d703348e656af9fa8d12da186ab097465e1da7fd0ccabc31f4d4661b6aee4f00` |
| Direct comparison | [__15.opt.64427ede3c36be2a.s](opt/__15.opt.64427ede3c36be2a.s), SHA-256 `64427ede3c36be2a674880a2f43368975c26ba150ac001a07a36e50e848325c9` |
| SQIsign comparison image | SHA-256 `e9b210cdf748ca61c7d20537d87ecef960fa0359b232133cab633663259d7fb1`, frozen baseline 207.055 cycles/call |
| Paired PMU cycles/call against the frozen baseline | 200.03752124249195 |
| Independent replications | 200.08922454004534 and 200.07920537767185 cycles/call |
| Direct paired change | −0.072% and −0.034% in the primary run, −0.076% and −0.032% in the first replication, −0.047% and −0.060% in the second |
| Research target | Strictly below 186.349 cycles/call, difference +13.688521 |
| Native P-core correctness | 2,001,461 cases |
| Standalone P-core | 200.172 PMU cycles/call, 2,001,461 correctness cases, zero rejected PMU intervals |

The repeated direct advantage qualifies the archive under mutation
criterion 4a. The continuation ran 194 SLOTHY CP-SAT solves for allocation
and fixed-order verification. The fastest scalar and AdvSIMD overlap
trial from the four earlier symbolic sources screened at 221.736
cycles/call. The research counts 1,000 distinct symbolic source attempts
and two retained symbolic sources. The requested research target is unmet.

## Apple M4 P-core schedule 15 c703712e, 2026-12-08

SLOTHY used separate program positions and approximate backend issue
cycles to prioritize carry-chain heads and SIMD-to-GPR transfers. The
emitted changes occupy three disjoint 44-instruction windows. The entire
function passed the SLOTHY data-flow selfcheck and the assembly audit.

The primary run and independent replication used `FEEDBACK=0`, two
opposite reference and link orders with 51 A/B/A rounds each, and 32,768
calls per leg. The native suite used Apple Clang 21.0.0 and LLD 21.1.1.

| Evidence | Exact artifact or result |
| --- | --- |
| Symbolic input | [__15.sym.s](sym/__15.sym.s), SHA-256 `b7579f81bc6daa5d259f271d01824ad36af452d9f317799d142b56f386a03d13` |
| Optimized assembly | [__15.opt.c703712e3665c550.s](opt/__15.opt.c703712e3665c550.s), SHA-256 `c703712e3665c5504f8a59e4c607d1be5dc70392b6a2eaebbbe571018b0aa27f` |
| Scheduling seed and direct comparison | [__15.opt.d703348e656af9fa.s](opt/__15.opt.d703348e656af9fa.s), SHA-256 `d703348e656af9fa8d12da186ab097465e1da7fd0ccabc31f4d4661b6aee4f00` |
| SQIsign comparison image | SHA-256 `e9b210cdf748ca61c7d20537d87ecef960fa0359b232133cab633663259d7fb1`, frozen baseline 207.055 cycles/call |
| Paired PMU cycles/call against the frozen baseline | 199.93137060555773 |
| Independent replication | 199.74201466739405 cycles/call |
| Direct paired change | −0.065% and −0.048% in the primary run, −0.212% and −0.108% in the replication |
| Research target | Strictly below 186.349 cycles/call, difference +13.582371 |
| Native P-core correctness | 2,001,461 cases |
| Standalone P-core | 199.744 PMU cycles/call, 2,001,461 correctness cases, zero rejected PMU intervals |

The repeated direct gain qualifies this research archive under mutation
criterion 4a. The standalone runner used the exact assembly in an external
copy of `top/`.

## Apple M4 P-core schedule 15 b913a41a, 2026-12-08

The two retained symbolic sources have the same CIOS arithmetic apart
from two canonical correction blocks. The scheduling study matched
1,194 instruction identities between the exact lazy and canonical seeds.
It aligned the two interior arithmetic spans of 357 instructions each
to the lazy order, then used SLOTHY to allocate them within the canonical
function's live-in and live-out constraints. The complete optimized
function passed the SLOTHY data-flow selfcheck and the assembly audit.

The primary and replication measurements used `FEEDBACK=0`, two opposite
reference and link orders with 51 A/B/A rounds each, and 32,768 calls per
leg. Apple Clang 21.0.0 and LLD 21.1.1 built the verified native images.
The standalone runner measured the exact same assembly from a copy of
`top/` outside the checkout.

| Evidence | Exact artifact or result |
| --- | --- |
| Symbolic input | [__15.sym.s](sym/__15.sym.s), SHA-256 `b7579f81bc6daa5d259f271d01824ad36af452d9f317799d142b56f386a03d13` |
| Optimized assembly | [__15.opt.b913a41a2386c488.s](opt/__15.opt.b913a41a2386c488.s), SHA-256 `b913a41a2386c48885f743bf159c5af99831539c44c7b059abc32fa3120cdf65` |
| Scheduling seed | [__15.opt.d703348e656af9fa.s](opt/__15.opt.d703348e656af9fa.s), SHA-256 `d703348e656af9fa8d12da186ab097465e1da7fd0ccabc31f4d4661b6aee4f00` |
| Lazy schedule used for transfer | [__18.opt.a2003253a57b95bf.s](../../ulazy2p_ulazy2p/single/opt/__18.opt.a2003253a57b95bf.s), SHA-256 `a2003253a57b95bfed437010bff20b41f76a279433a028cf607fa3bfdf1b1dfb` |
| Direct comparison | [__15.opt.c703712e3665c550.s](opt/__15.opt.c703712e3665c550.s), SHA-256 `c703712e3665c5504f8a59e4c607d1be5dc70392b6a2eaebbbe571018b0aa27f` |
| SQIsign comparison image | SHA-256 `e9b210cdf748ca61c7d20537d87ecef960fa0359b232133cab633663259d7fb1`, frozen baseline 207.055 cycles/call |
| Paired PMU cycles/call against the frozen baseline | 199.45648418838965 |
| Independent replication | 199.6779531636462 cycles/call |
| Direct paired change | −0.282% and −0.205% in the primary run, −0.234% and −0.172% in the replication |
| Research target | Strictly below 186.349 cycles/call, difference +13.107484 |
| Native P-core correctness | 2,001,461 cases |
| Standalone P-core | 199.422 PMU cycles/call, 2,001,461 correctness cases, zero rejected PMU intervals |

The repeated direct gain qualifies the transfer under mutation criterion
4a. The continuation used 92 SLOTHY solves and 56 separate checks of solver
hints. The best later composition changed the direct comparison by
−0.079% to +0.022% across the six long panels and was rejected within
measured variation. The research totals 1,000 distinct symbolic attempts
and two retained symbolic sources. The 186.349 cycles/call target is unmet.

## Apple M4 P-core operand scheduling 15 77c20912, 2026-12-08

The scheduler tested alternating lead distances for `UMOV` in the repeated
imaginary CIOS rows. The selected order advanced eight transfers by 26 to
34 instruction positions. SLOTHY reallocated instructions 710 through 1168
with the existing register bindings at both boundaries. The complete
function passed the SLOTHY data-flow selfcheck and the assembly audit for
1,255 instructions including `ret`.

Each measurement used `FEEDBACK=0`, 32,768 calls per leg, and two panels of
51 A/B/A rounds with opposite reference and link orders. Apple Clang
21.0.0 and LLD 21.1.1 built the exact native image. The standalone test ran
the same assembly from a copy of `top/` outside the checkout.

| Evidence | Exact artifact or result |
| --- | --- |
| Symbolic input | [__15.sym.s](sym/__15.sym.s), SHA-256 `b7579f81bc6daa5d259f271d01824ad36af452d9f317799d142b56f386a03d13` |
| Optimized assembly | [__15.opt.77c209123aa0753a.s](opt/__15.opt.77c209123aa0753a.s), SHA-256 `77c209123aa0753a79acbcbeb9f186e9e890bc9a471ff8e0331e2b549aa3bf69` |
| Scheduling seed and direct comparison | [__15.opt.b913a41a2386c488.s](opt/__15.opt.b913a41a2386c488.s), SHA-256 `b913a41a2386c48885f743bf159c5af99831539c44c7b059abc32fa3120cdf65` |
| SQIsign comparison image | SHA-256 `e9b210cdf748ca61c7d20537d87ecef960fa0359b232133cab633663259d7fb1`, frozen baseline 207.055 cycles/call |
| Paired PMU cycles/call against the frozen baseline | 199.3202981612023 |
| Independent replications | 199.5757428915184 and 199.65208381357218 cycles/call |
| Direct paired change versus the seed | −0.012% to −0.204% over six panels |
| Research target | Strictly below 186.349 cycles/call, difference +12.971298161202299 |
| Native P-core correctness | 2,001,461 cases |
| Standalone P-core | 199.351624 PMU cycles/call, 2,001,461 cases, zero rejected PMU intervals |

The direct improvement reproduced in all six panels and qualifies under
mutation criterion 4a. The continuation used 201 SLOTHY scheduling solves
and 129 separate interval-coloring checks. Five seam schedules advanced
the first imaginary products during real-output reduction. Their best
direct comparison ranged from −0.006% to +0.054% across opposite orders.
A release/deadline relaxation of the data-flow graph requires at least 196
modeled cycles with 504 scalar multiply instructions, three multiply issues
per cycle, and transfer latency capped at three cycles. The study totals
1,000 distinct symbolic attempts and two retained sources. The strict
186.349 cycles/call target is unmet.

## Apple M4 P-core hybrid scheduling study 12 b5056e08, 2026-12-08

A joint issue model found a 184-cycle timetable for the archived split-at-320
scalar/NEON arithmetic using the data-flow latencies and pooled issue
resources. This timetable omits the binding of live values to registers
and the ordering of instructions in the callable function. The joint
search with register live-range capacities returned `UNKNOWN` after its
65-second limit. SLOTHY used the issue preferences while reallocating four
windows across both products. The complete 1,354-instruction function passed
the data-flow selfcheck and audit.

The original and rescheduled hybrid versions shared a native executable with
the frozen SQIsign control. Each measurement used two opposite reference and
link orders, 51 A/B/A rounds per order, and 32,768 independent calls per leg
with `FEEDBACK=0`. The standalone test used an external copy of `top/`.

| Evidence | Exact artifact or result |
| --- | --- |
| Symbolic input | [__12.sym.s](sym/__12.sym.s), SHA-256 `4c41b3c0c81265b795e877803f2cb7d4c01d57b6d150beb2dc65684587522dad` |
| Scheduling seed | [__12.opt.1aefd9f79252e433.s](opt/__12.opt.1aefd9f79252e433.s), SHA-256 `1aefd9f79252e4334f672312ee6b32ad847722cd532dae28713de475b689b9e6` |
| Optimized assembly | [__12.opt.b5056e0801001317.s](opt/__12.opt.b5056e0801001317.s), SHA-256 `b5056e080100131760317b67a60c895a66be231c69fec2f28e6501966c119af2` |
| Frozen SQIsign image | SHA-256 `e9b210cdf748ca61c7d20537d87ecef960fa0359b232133cab633663259d7fb1`, 207.055 cycles/call |
| Paired PMU cycles/call | 221.0569522751903, with the hybrid seed at 221.68678860816698 |
| Independent replication | 221.18563625532704, with the hybrid seed at 221.62674969830192 |
| Direct paired change versus the hybrid seed | −0.192% to −0.295% over four panels |
| Native and standalone P-core correctness | 2,001,461 cases in each run |
| Standalone P-core | 221.040039 PMU cycles/call, zero rejected intervals |

The repeated direct gain on the exact hybrid source qualifies under
mutation criterion 4a. The study used 325 SLOTHY scheduling solves,
293 separate register-coloring checks, and three joint issue solves.
The best overall paired result is 199.3202981612023 cycles/call from
[__15.opt.77c209123aa0753a.s](opt/__15.opt.77c209123aa0753a.s).
The study totals 1,000 distinct symbolic attempts and two retained new
symbolic sources. The strict 186.349 cycles/call target is unmet.

## Apple M4 P-core hybrid dispatch study 12 011b5ecb, 2026-12-08

The experiment modeled program dispatch and operation issue separately.
SLOTHY reassigned registers and fitted the planned order in four windows
of the split-at-320 hybrid, covering instructions 9–269, 270–530,
793–1067, and 1068–1343. The imaginary-half model reduced its estimated
completion from 121 to 108 cycles. The full joint model kept its
199-cycle warm start. These estimates describe the scheduling models.
The complete callable contained 1,354 instructions including the return.
Its SLOTHY selfcheck and assembly audit passed.

| Evidence | Exact artifact or result |
| --- | --- |
| Symbolic input | [__12.sym.s](sym/__12.sym.s), SHA-256 `4c41b3c0c81265b795e877803f2cb7d4c01d57b6d150beb2dc65684587522dad` |
| Scheduling seed | [__12.opt.b5056e0801001317.s](opt/__12.opt.b5056e0801001317.s), SHA-256 `b5056e080100131760317b67a60c895a66be231c69fec2f28e6501966c119af2` |
| Optimized assembly | [__12.opt.011b5ecb5b9c7c6e.s](opt/__12.opt.011b5ecb5b9c7c6e.s), SHA-256 `011b5ecb5b9c7c6e536cbc1df9f801382e1e448dc72320cdd81a3e0d568c4a14` |
| Frozen SQIsign image | SHA-256 `e9b210cdf748ca61c7d20537d87ecef960fa0359b232133cab633663259d7fb1`, 207.055 cycles/call |
| Paired PMU cycles/call | 218.975620282346, with the hybrid seed at 221.248379899313 |
| Comparison with a larger candidate panel | 215.298730034409, with the hybrid seed at 218.720515776863 |
| Direct paired change versus the hybrid seed | −0.9629% to −2.1624% over four panels |
| Native and standalone P-core correctness | 2,001,461 cases in each run |
| Standalone P-core | 218.910248 PMU cycles/call, zero rejected intervals |

The measurements used `FEEDBACK=0`, 32,768 calls per leg, and two panels
of 51 A/B/A rounds with opposite reference and link orders per comparison.
The selected score comes from the reduced comparison with SQIsign and
the candidate as successive references. The standalone measurement ran
the identical archive from a copy of `top/` outside the checkout. The
repeated direct improvement qualifies under mutation criterion 4a.

This continuation used 22 SLOTHY scheduling solves, 17 separate
register-coloring checks, and nine instruction-timing model solves. In a
full-length comparison, the new scalar seam schedule was 0.0007% and
0.0704% slower than the fastest scalar schedule in the two orders.
The best qualified result is still 199.3202981612023 cycles/call from
[__15.opt.77c209123aa0753a.s](opt/__15.opt.77c209123aa0753a.s), with 1,000
distinct attempts and two retained new symbolic sources. The strict
186.349 cycles/call target is unmet.

## Apple M4 P-core coefficient interleaving 12 9c1ef041, 2026-12-08

The scheduler merged the real and imaginary instruction streams of
the split-at-320 hybrid under the fixed-address and register-capacity
constraints. It moved 658 instruction positions, including advancing
some imaginary-coefficient operations by up to 280 positions.
It preserved the order of the flag-defining groups and the callee-save
restores. SLOTHY allocated the merged order without computational spills
and passed its data-flow selfcheck. The complete callable contained
1,354 instructions including the return and passed the assembly audit.

| Evidence | Exact artifact or result |
| --- | --- |
| Symbolic input | [__12.sym.s](sym/__12.sym.s), SHA-256 `4c41b3c0c81265b795e877803f2cb7d4c01d57b6d150beb2dc65684587522dad` |
| Scheduling seed | [__12.opt.011b5ecb5b9c7c6e.s](opt/__12.opt.011b5ecb5b9c7c6e.s), SHA-256 `011b5ecb5b9c7c6e536cbc1df9f801382e1e448dc72320cdd81a3e0d568c4a14` |
| Optimized assembly | [__12.opt.9c1ef0418eae1ab7.s](opt/__12.opt.9c1ef0418eae1ab7.s), SHA-256 `9c1ef0418eae1ab78152179cdf5a87b9cf3d054b901304446a59fd776d1de0cd` |
| Frozen SQIsign image | SHA-256 `e9b210cdf748ca61c7d20537d87ecef960fa0359b232133cab633663259d7fb1`, 207.055 cycles/call |
| Paired PMU cycles/call | 216.979387929472, with the hybrid seed at 218.943991748713 |
| Comparison with a larger candidate panel | 212.726149764992, with the hybrid seed at 215.969843814333 |
| Direct paired change versus the hybrid seed | −0.7447% to −2.2533% over the initial four long-measurement panels |
| Native and standalone P-core correctness | 2,001,461 cases in each run |
| Standalone P-core | 216.692474 PMU cycles/call, zero rejected intervals |

The measurements used `FEEDBACK=0`, 32,768 calls per leg, and two panels
of 51 A/B/A rounds with opposite reference and link orders per comparison.
The recorded score comes from the reduced comparison. The standalone
test ran the exact archive from a copy of `top/` outside the checkout.
The repeated direct gain qualifies under mutation criterion 4a.

The continuation produced 16 schedules with 16 separate register-coloring
checks. Delaying the imaginary-coefficient reloads passed the full
correctness suite and measured 217.1556467842 cycles/call against
217.030435904519 for the retained interleaved schedule in the reduced
comparison.

The best qualified overall result is 199.3202981612023 cycles/call
from [__15.opt.77c209123aa0753a.s](opt/__15.opt.77c209123aa0753a.s).
The study totals 1,000 distinct attempts and two retained new symbolic
sources. The strict 186.349 cycles/call target is unmet.

## Apple M4 P-core callee-save scheduling 12 4884fcc6, 2026-12-08

SLOTHY moved the nine callee-save restores in the hybrid schedule 24
instruction positions earlier while preserving the arithmetic order and
register bindings. The whole-function data-flow selfcheck and assembly
audit passed. The targeted comparison used native `FEEDBACK=0`,
32,768 calls per bracket leg, and two opposite link and reference orders
of 51 A/B/A rounds each.

| Evidence | Exact artifact or result |
| --- | --- |
| Symbolic input | [__12.sym.s](sym/__12.sym.s), SHA-256 `4c41b3c0c81265b795e877803f2cb7d4c01d57b6d150beb2dc65684587522dad` |
| Scheduling seed | [__12.opt.9c1ef0418eae1ab7.s](opt/__12.opt.9c1ef0418eae1ab7.s), SHA-256 `9c1ef0418eae1ab78152179cdf5a87b9cf3d054b901304446a59fd776d1de0cd` |
| Optimized assembly | [__12.opt.4884fcc65f93ad3e.s](opt/__12.opt.4884fcc65f93ad3e.s), SHA-256 `4884fcc65f93ad3e9e0ae61305d30ce080288fc572a3f20cdbaf9b93c6b2ab47` |
| Frozen SQIsign image | SHA-256 `e9b210cdf748ca61c7d20537d87ecef960fa0359b232133cab633663259d7fb1`, 207.055 cycles/call |
| Reduced paired PMU comparison | 216.088600352603 cycles/call, with the seed at 217.091277465866 |
| Direct paired change versus the seed | −0.48929% and −0.43444% in the reduced comparison |
| Native and standalone P-core correctness | 2,001,461 cases per run |
| Standalone P-core | 215.994293 PMU cycles/call from an external copy of `top/` |

Both prior long comparisons with more variants also showed a direct gain
over the hybrid seed in both panels. The reproducible same-source
improvement qualifies under mutation criterion 4a.

All seven fixed-register and eight reallocated schedules passed native
screening. In the reduced long comparison, the two scalar finalists were
within 0.023% of the incumbent in each order. A diagnostic that removed
only the ten scalar callee-save instructions and preserved the registers
outside the measured loop measured an increase of 0.046 to 0.347 cycles
per call across the four median results. The measured gain from earlier
restores applies to the hybrid schedule.

The best qualified overall score is 199.3202981612023 cycles/call from
[__15.opt.77c209123aa0753a.s](opt/__15.opt.77c209123aa0753a.s), which is
12.9712981612023 cycles/call above the strict 186.349 target. This
continuation added 15 SLOTHY runs and eight separate allocation solves.
The study totals 1,000 distinct symbolic attempts and two retained new
symbolic sources.

## Apple M4 P-core CIOS carry-chain scheduling, 2026-12-08

The [scalar seed](opt/__15.opt.77c209123aa0753a.s) has 71 NZCV chains,
504 scalar multiply instructions, and 44 GPR/NEON transfers. Reversing
the two initial chains requires at least 35 simultaneously live GPR
values at a forced cut. Advancing the first two imaginary chains ahead
of the last real chain requires at least 36. Both counts include the
output pointer.

Two SLOTHY schedules advanced the first imaginary carry-chain head by
31 instruction positions. Both passed the shared assembly audit and the
full native 2,001,461-case suite. Under the two opposite 51-round
reference and link orders, the exact temporary assemblies measured
200.033198646840 and 200.256156925793 cycles/call against frozen SQIsign.
The incumbent measured 199.673238242121 in the same comparison. The
direct differences were +0.13408% to +0.22649%, and +0.25628% to +0.32761%,
respectively. Both new schedules delayed the first real-output store by
12 or 13 instruction positions.

The same three-slot scalar-multiply relaxation gives single-invocation
horizons of 200, 196, and 190 cycles for transfer latencies of five,
three, and zero cycles. The benchmark verdict uses the full native
independent-call PMU measurement.

Borrowing the link register added two transfers to save and restore
its value in the unused caller-saved v30. This let the first imaginary
chain move 28 positions earlier using a different chain order. The
temporary assembly passed the shared audit and 2,001,461 native tests.
It measured 200.317864773972 paired cycles/call against the incumbent's
199.498751296746, a direct slowdown of 0.40790% to 0.41327%. This
continuation used 18 ordering solves, nine register-coloring solves,
and eight SLOTHY replays. The temporary outputs were removed.

The best qualified score remains 199.3202981612023 cycles/call against
the frozen SQIsign image. The strict 186.349 target is unmet by
12.9712981612023 cycles/call. The study totals 1,000 distinct symbolic
attempts and two retained new symbolic sources.

## Apple M4 P-core dependency-ordered hybrid schedules, 2026-12-08

The search tested the retained `__7`, `__10`, and `__12` sources. It
merged typed scalar and NEON dependencies under GPR and NEON capacity
checks, complete NZCV groups, and the shared ABI and alias audit. Sixteen
ordering configurations produced twelve callables that passed SLOTHY's
selfcheck, the audit, and 5,557 native
screening cases. Four finalists passed the full 2,001,461-case suite.

The most promising bounded merge of the existing [__12 source](sym/__12.sym.s)
changed 218 positions in its final pass and moved instructions by at most
56 positions. It measured 217.454310778088 cycles/call in the focused
comparison with the hybrid incumbent at 216.200808693194. Direct comparisons in
the two reference and link orders were +0.54409% and +0.61549%. The
initial larger candidate panel had inconsistent direct rankings.

The retimed alternate [__10 source](sym/__10.sym.s) improved both direct
orders in the initial long comparison with its own seed. Its independent
comparison improved one order and regressed in the other. The temporary
canonical schedules were removed.

The scalar research record is 199.3202981612023 cycles/call. The strict
186.349 cycles/call target is unmet by 12.9712981612023. The study totals
1,000 distinct symbolic attempts and two retained symbolic additions.
A fresh focused comparison of the scalar archive against SQIsign
measured 199.498656388859 cycles/call.

## Apple M4 P-core mixed execution and coefficient interleaving, 2026-12-08

The mixed scalar and NEON issue measurements used for the search are
recorded with the [lazy-output study](../../ulazy2p_ulazy2p/single/README.md#apple-m4-p-core-mixed-execution-and-coefficient-interleaving-2026-12-08). The scheduler tried
alternate whole-function orderings of the existing scalar and hybrid
sources, including merges that preserved each coefficient's existing
instruction order. This continuation used 23 whole-body SLOTHY replay
invocations and two standard window-driver runs. Twenty-two schedules
passed native screening.

The closest scalar merge in screening passed 2,001,461 native cases. Its
temporary archive had SHA-256
`44d5de0e0d28f49b17924664b5026c0190eaa08c661fe40c85fab21a4118594b`.
It measured 201.884026299276 cycles/call against 199.542982020712 for the
incumbent in the focused comparison. The independent reverse comparison
measured 201.954535840155 against 199.652367019057. The temporary retimed
hybrid measured 216.202240539613 cycles/call against 216.100136471686,
with the independent reverse comparison at 216.287789083102 and
216.119328965513. All four comparisons used the frozen SQIsign image,
`FEEDBACK=0`, 32,768 calls per leg, and two panels of 51 A/B/A rounds
with opposite reference and link orders. The temporary schedules were
removed.

Separate coefficient diagnostics matched their complete archives for
4,096 inputs in both separate and exact-alias calls. The scalar coefficient
costs were about 108.2 and 105.9 cycles for real and imaginary respectively.
The hybrid diagnostics measured 129.4 and 118.5. The fixed-order register
model admitted only 22 imaginary instructions by the midpoint of the
scalar real stream, even with one additional abstract GPR.

The fastest qualified archive is
[`__15.opt.77c209123aa0753a.s`](opt/__15.opt.77c209123aa0753a.s) at
199.3202981612023 cycles/call, 12.9712981612023 above the strict 186.349
target. The study totals 1,000 distinct symbolic attempts and two retained
new symbolic sources.

## Apple M4 P-core operand slack and link register allocation, 2026-12-08

Six dependent XORs inserted as a diagnostic after selected `UMOV`
instructions raised total independent-call time by up to 2.98 cycles
for a real coefficient operand. The control put the same XOR sequence
on the return address and restored its value. Every diagnostic agreed
with the complete archive for 1,024 separate and exactly aliased inputs
before PMU sampling.

SLOTHY rescheduled windows with their original live-in and live-out
registers. The selected archive advances the first imaginary operand
transfer by 28 instruction positions and the eighth real operand
transfer by 12. The allocator uses `x30` for a temporary and preserves
the incoming link in otherwise unused `v30`. Both preservation
instructions are included in every measured call.

| Evidence | Exact artifact or result |
| --- | --- |
| Symbolic input | [`__15.sym.s`](sym/__15.sym.s), SHA-256 `b7579f81bc6daa5d259f271d01824ad36af452d9f317799d142b56f386a03d13` |
| Optimized assembly | [`__15.opt.3fe40de0204f059b.s`](opt/__15.opt.3fe40de0204f059b.s), SHA-256 `3fe40de0204f059bed56f62561abfbbbe9dd311ef5f9bc2ec9c74375d2d652f6` |
| Same-source comparison | [`__15.opt.77c209123aa0753a.s`](opt/__15.opt.77c209123aa0753a.s), SHA-256 `77c209123aa0753a79acbcbeb9f186e9e890bc9a471ff8e0331e2b549aa3bf69` |
| Frozen SQIsign image | SHA-256 `e9b210cdf748ca61c7d20537d87ecef960fa0359b232133cab633663259d7fb1`, 207.055 cycles/call |
| Focused paired PMU cycles/call | 199.314038207044, with the preceding schedule at 199.526760300632 |
| Independent paired replications | 199.379905928330 and 199.376562620713 cycles/call |
| Direct change in six paired panels | −0.07413% to −0.13790% |
| Native and external package correctness | 2,001,461 cases per run |
| Standalone P-core PMU | 199.380829 cycles/call with zero rejected intervals |
| Strict research target | Below 186.349 cycles/call. Difference +12.965038207044 |

Each long run uses `FEEDBACK=0`, 32,768 calls per leg, and two opposite
reference and link orders of 51 A/B/A rounds. The exact artifact passed
the native suite, assembly audit and a run from a copy of `top/` outside
the checkout. The direct gain qualifies under mutation criterion 4a.
The study totals 1,000 distinct symbolic source attempts and two
retained new symbolic sources.

Restoring the link register immediately after the last arithmetic use
changed the two screening orders by −0.06150% and +0.04431% relative to
this archive. The remaining two placements were slower in both orders.
The temporary schedules passed the native correctness screen and were
removed.

The four historical mixed coefficient recipes also passed SLOTHY
allocation and scheduling, the assembly audit and 5,557 native
screening cases on Apple M4 P-core. The fastest reconstructed recipe,
`669-ucano-hybrid669-real-old-mul-head-early-lanes-register-prefix`,
has regenerated source SHA-256
`3f95e2267862a36c5c6a8e79dd19e9b2f5c828f70a2401824b749057b3137ab8`.
The temporary archive SHA-256
`ea0969449954e851ae0ae675bbd67c3ca0f2768204697034c2f4b5d04fc47314`
screened at 225.900642412830 paired cycles/call and was slower than the
scalar archive in both orders. The recovered recipes and the tested
FMOV behavior are described in the
[lazy-output record](../../ulazy2p_ulazy2p/single/README.md#apple-m4-p-core-operand-slack-and-historical-hybrid-replays-2026-12-08).

## Apple M4 P-core repeated-call scheduling, 2026-12-08

Twelve SLOTHY replays used the existing symbolic source and the exact
scalar incumbent as the starting order. The search modeled three
independent invocations with two bounded instruction windows.
Three of four initial outputs violated the assembly audit's global
load-before-store rule. Enforcing that rule during generation produced
two complete full-body schedules from four orders. Both passed the
native screen, with a best score of 200.213473108918 cycles/call.

Three further schedules applied the changes to the entry, coefficient
boundary, and tail separately with the surrounding instructions and
register bindings fixed. All passed the audit and 5,557 native
screening cases. The boundary and tail candidates, and a composition of
their two orders, each passed 2,001,461 native cases. The long tests
used the frozen SQIsign image, `FEEDBACK=0`, two opposite reference and
link orders with 51 A/B/A rounds each, and 32,768 calls per leg.

| Temporary image | SHA-256 | Paired cycles/call | Direct change in each order |
| --- | --- | ---: | --- |
| Coefficient boundary | `01e4d8eb1514c3f592c41263efc8f4663d768163c86ee815a297091c8bae7dbb` | 199.216477464803 | −0.06640%, +0.03387% |
| Tail | `646dbf694410aed2c6a53580737b5286b7681ba05da634b1a93d3503eb61652a` | 199.265873890143 | −0.04403%, +0.06108% |
| Both windows | `372d9e96690d9acd59b88ac78f2b34996db99f8c6f62cf71e8447eebdbc7a30a` | 199.374490145976 | +0.01826%, +0.05773% |

The two local results changed sign between the comparison orders and
their composition was slower in both. The baseline-only long test
repeated the incumbent at 199.263505622541 cycles/call. The qualified
research record remains 199.314038207044 cycles/call. The totals are
1,000 distinct symbolic attempts and two retained new sources.

## Apple M4 P-core sparse-product replays, 2026-12-08

Seven previously counted recipes were reconstructed from the original
generator snapshots and staged parameters. Four remove the sparse
Montgomery high products with scalar shifts and carry propagation.
Three use widening NEON products for one or more high resident
limbs. Each went through source-order SLOTHY allocation followed by
overlapping fixed-register windows. The private model used the
measured shifted-`ADDS` latency and the correct operand width for
`DUP .4S`. The symbolic recipes were kept byte-for-byte as generated.

Five complete outputs passed the assembly audit and 5,557 native
correctness cases each. Two NEON outputs had an input load after a
store and were rejected by the existing audit. The fastest scalar-shift
replay used `cios17-flags-late-early-limbs-head-tail-register-pairs-cios`
with regenerated source SHA-256
`e1b2b4913f4e308b361d0ee811bc8fc13b4a059fdf6435d2072bde4885d84b54`
and temporary image SHA-256
`ed92789e1f7bd80293cc359ce651189e91de557b006fc8da0f136653b5b69cc4`.
It reduced scalar multiply instructions from 504 to 482 and screened
at 215.664300786511 paired cycles/call. Both orders placed it more
than 8% behind the incumbent. The passing NEON replay had 440 scalar
multiply instructions and screened at 219.701921130716 cycles/call.

The screen used the frozen SQIsign image, `FEEDBACK=0`, and 25 A/B/A
rounds of 16,384 calls per leg in each order. The best qualified
score is 199.314038207044 cycles/call, 12.965038207044 above the strict
target. The study totals 1,000 distinct symbolic attempts and two
retained new symbolic sources.

## Apple M4 P-core triangular reduction with bounded register lifetimes, 2026-12-08

Four previously counted three-square recipes were reconstructed from
the staged generator. A private model parsed the original `EXTR`
instruction with `xzr` as the low input. The allocator first used
dependency-ready orders that favored retired registers. The three
shorter recipes reached 30 or 31 simultaneously live GPR values. The
longest fit in 28 and passed the native screen at 309.957028689177
cycles/call.

For the two shortest recipes, delaying the second modulus constant
and advancing complete retirement blocks reduced the pressure
during the first two square stages. Two local CP-SAT live-interval
fits then produced orders with a peak of 29 GPRs. SLOTHY verified each
order with allocation and full arithmetic data-flow selfcheck.
The generated callable saved the incoming link in v31
and restored it before return, enabling allocation of x30.

The faster callable used the historical
`tri-redc-rows-first-rows-first-prefix-tight-cios-pre0-o1` recipe.
Its regenerated source SHA-256 was
`bd335b93d5c2916ef85e0610d255ed48fd79710a4fbce0a80f0f9d8b3b0d5e7d`
and its temporary assembly SHA-256 was
`3fdae0ee1124a0d2f435a078cc28a13d8b4383eb3bd8a0283c803278f72f036e`.
Both outputs passed the shared assembly audit and 5,557 native
correctness cases. The 1,458-instruction callable screened at
263.011212026021 paired cycles/call. The two orders measured
31.707% and 32.099% higher cycle counts than the scalar incumbent.
The other link-register allocation screened at 277.914306867684.

The screen used the frozen SQIsign image, `FEEDBACK=0`, and two
opposite panels of 25 A/B/A rounds with 16,384 calls per leg. The
best qualified score is 199.314038207044 cycles/call. The study totals
1,000 distinct symbolic attempts and two retained new sources.

## Apple M4 P-core early quotient and grouped reduction replays, 2026-12-08

Four previously counted recipes from waves 40 and 53 were rebuilt from
their original generator snapshots and parameters. SLOTHY ran four
overlapping-window passes and 12 whole-body ordering replays on
FCL_colossus. All 13 emitted archives passed the assembly audit and
5,557 native cases each. The scheduling model and the corresponding
lazy-output observations are documented in the
[lazy replay record](../../ulazy2p_ulazy2p/single/README.md#apple-m4-p-core-early-quotient-and-grouped-reduction-replays-2026-12-08).

The fastest replay used `cios-next-head-head-shifts-pairs-h0f0-cios`.
The rebuilt symbolic source has SHA-256
`5a944342a69d9f5e6a1e8cc4e79d9e0bc35ae90ad11f13a0035357d51fe79dd7`.
The retimed archive has SHA-256
`ea3d345ff8de973f5dafce5394105a280d0459146b04b899479918df475234b8`.
Its initial window schedule has SHA-256
`b3e1c98658c087957075da9192112b6def6132189ef4ee543179122a79f3d94d`.
Both archives passed 2,001,461 native correctness cases each.

| Focused P-core long test | Paired cycles/call |
| --- | ---: |
| Retimed early quotient | 204.123767661524 |
| Initial schedule of the same source | 205.185365867586 |
| Scalar research incumbent in the same panel pair | 199.272618068446 |

The retiming reduced cycles by 0.422% and 0.613% in the two reference
orders. It took 2.461% and 2.407% more cycles than the scalar incumbent.
The long test used the frozen SQIsign image, `FEEDBACK=0`, two panels of
51 A/B/A rounds and 32,768 calls per leg.

Splitting the predictive `MADD` instructions shortened that recipe's
dependency horizon from 140 to 110 cycles. Its relaxed three-slot
multiply horizon stayed at 202 cycles. The fastest retimed predictive
archive screened at 210.292746815324 cycles/call.

The `group-cios-5-5-vector-pairs-late-register-high` replay reduced
scalar multiply instructions from 504 to 482 and increased transfers
from 44 to 168. It had a relaxed horizon of 196 cycles. The rebuilt source
SHA-256 is `4838a025742fd6239e848a08b952f06e10d6154da68282ca442b0a511134dbd6`.
The fastest temporary archive had SHA-256
`066244777d8716ce74762b2bfeb26638da9bdc7072304673ae165530dd1ecb95`
and screened at 235.485915167925 cycles/call. Screening used 25 A/B/A
rounds per order and 16,384 calls per leg.

The replay archives were temporary. The best qualified score remains
199.314038207044 cycles/call, 12.965038207044 above the strict target.
The study totals 1,000 distinct symbolic attempts and two retained
new symbolic sources.

## Apple M4 P-core scoped half-product replays, 2026-12-08

Four shared-diagonal and four independently scoped half-product recipes
were reconstructed from waves 48 and 50. The scoped recipes used the
same cross-region liveness and short register-domain repair as the
[lazy-output replays](../../ulazy2p_ulazy2p/single/README.md#apple-m4-p-core-scoped-half-product-replays-2026-12-08).
After correcting the placement of the saved link register, all eight
final allocations passed the return-address check, assembly audit and
5,557 native cases each.

The fastest scoped recipe was
`scoped669-334-columns-columns-nested-rows-separate-h1g3f1`, source
SHA-256 `8fb2eb4052d7fafd0bbee55122a15adb1a5ef610c2ab147cd9b59e3c75295890`.
The temporary allocation has SHA-256
`f3d8e04b5b14a7fef354782e91f15e2b610664532768bd164a53f1515f3ab3cf`.
It screened at 336.841824840314 paired cycles/call. The fastest
shared-diagonal allocation screened at 362.447550945017 cycles/call.
The scoped callable used 392 scalar multiply instructions, 350
scalar/vector transfers including the saved link, and 1,728 instructions.

Measurements used the frozen SQIsign image, `FEEDBACK=0`, 25 A/B/A rounds
in each reference and link order and 16,384 calls per leg.

## Apple M4 P-core schedules that hoist later coefficient loads, 2026-12-08

Three previously counted vector-tail recipes from wave 52 replayed in the
private driver using dependencies for individual eight-byte slots. The
two extract-mode recipes placed reads of the imaginary input after the
real output stores in the original order. Those accesses cover disjoint
ranges even with exact aliasing. The solver moved the six late loads
in each recipe ahead of the first output store. A scheduling constraint
preserved that order across the overlapping windows. All three new
archives passed the shared audit and 5,557 native cases each. Three
subsequent whole-body schedules of the fastest source passed the same
checks.

The fastest replay used
`vector-top669-r1i1-mul-early-extract-l1-via-part-cios`, rebuilt source
SHA-256 `7ac01349e40e74565a6190d62f4e4c5940e3953ea269f6f1a5968c24965108ee`.
Its hoisted window schedule has SHA-256
`10e7fdd7861e12401a237f5400b57691ad5ae5925c8e2942388e418ca5a1f05f`.
Its fastest whole-body schedule has SHA-256
`9f50a43bec8eedc48ba074725bbe1c5829c85c364f7bb667ab3310b6ecfe712f`.
Both exact images passed 2,001,461 native cases each.

| Focused P-core long test | Paired cycles/call |
| --- | ---: |
| Whole-body schedule | 213.263369601185 |
| Hoisted window schedule | 216.510828668467 |
| Scalar research incumbent in the same panel pair | 199.288099079141 |

The whole-body result took 1.510% and 1.489% fewer cycles than its initial
window schedule in the two orders. It took 7.029% and 6.996% more
cycles than the scalar incumbent. Measurements used the frozen SQIsign
image, `FEEDBACK=0`, 51 A/B/A rounds per order and 32,768 calls per leg.

The other extract recipe used 418 scalar multiply instructions and had
a 168-cycle horizon in the relaxed dependency and three-slot multiply
model with five-cycle transfers. Its exact image screened at
236.517644087027 cycles/call. The fastest recipe used 462 multiply
instructions, had a 182-cycle relaxed horizon and used 1,370 instructions
in the callable.

The three alternate backward-window outputs included two rejected by the
load-before-store audit. The remaining register-stream archive,
SHA-256 `cf6c40379b8a1f75891350954f5d9b5c3b9816a178eb875571a1ef42010ce00e`,
passed 5,557 native cases and screened at 226.990332863197 cycles/call.

The fold and vector-tail experiments used 37 SLOTHY driver runs and
whole-body replays, including failed and interrupted runs. Temporary
archives were removed. The best qualified score remains
199.314038207044 cycles/call, 12.965038207044 above the strict target.
The study totals 1,000 distinct symbolic attempts and two retained
new symbolic sources.

## Apple M4 P-core overlap between arithmetic rows, 2026-12-08

The retained scalar source and twelve previously counted wave 52
sources reused the live-interval ordering from the
[lazy-output replay](../../ulazy2p_ulazy2p/single/README.md#apple-m4-p-core-overlap-between-arithmetic-rows-2026-12-08).
Both initial ordering profiles failed allocation for all thirteen
sources. Checking the available register domains during ordering
produced eight wide allocations and one compact scalar allocation.

For five extract-mode sources, the first legal order kept real
outputs in registers while advancing the imaginary arithmetic. Giving
the six late input loads priority just before the first real output
store let the solver allocate three of those sources. All three
passed the return-address check, assembly audit and 5,557 native
cases each. The fastest, `vector-top669-r1i2-limbs-early-extract-l1-via-part-cios`,
uses 418 scalar multiply instructions. Its source SHA-256 is
`d795722879486372e7a051ea23c7fcdee85de0ea252e8e5333a3c8d226a08bee`.
The allocation, SHA-256
`6716ce2b197ffe943f6b6215d1582e22565ac4dce663f40fa55c230069e92268`,
completed 2,001,461 native cases and the long test at
225.421315837223 cycles/call.

The fastest replay used the retained scalar source, SHA-256
`b7579f81bc6daa5d259f271d01824ad36af452d9f317799d142b56f386a03d13`.
The initial allocation has SHA-256
`8146552a2c34ab6c078a7128407724737c0c4adcd1e0bcbee76f744e1124d856`.
Its fixed-register window schedule has SHA-256
`e4a21473d10aaa8013f7f5dc85c0761ca664b7d148ba773236f1efe58d3ac569`.
Both passed the return-address check, assembly audit and 2,001,461
native cases each.

| Focused P-core long test | Paired cycles/call |
| --- | ---: |
| Window schedule of the scalar source | 202.375524934776 |
| Allocation of the same source | 203.705429624960 |
| Scalar research incumbent in the same panel pair | 199.575841532679 |

The frozen SQIsign comparison used `FEEDBACK=0`, 51 accepted A/B/A
groups in each reference and link order, and 32,768 calls per leg.
The two panels filtered 13 core and three retired-instruction
outliers. The replay used 47 additional SLOTHY driver runs and its
images were temporary. The research record is 199.314038207044
cycles/call, 12.965038207044 above the strict target. The study totals
1,000 distinct symbolic attempts and two retained new symbolic sources.

## Apple M4 P-core scalar reuse across NEON copies, 2026-12-08

The allocator reused scalar values across repeated NEON lane reads
with the same checks as the
[lazy-output replay](../../ulazy2p_ulazy2p/single/README.md#apple-m4-p-core-scalar-reuse-across-neon-copies-2026-12-08).
The original scalar order had capacity for at most one coalesced
read, even with the existing saved link in `v30.d[0]` and `x30`
available. The lower-multiply `__10` hybrid had 17 opportunities.
The fixed-order capacity bound allowed at most three and the final
allocation coalesced three.

| Focused P-core long test | Paired cycles/call |
| --- | ---: |
| `__10` hybrid with three reads coalesced | 224.518096261509 |
| [Unmodified hybrid allocation](opt/__10.opt.b1587aeb6f789e3f.s) in the same panels | 227.359855667036 |
| Scalar replay with one NEON round trip coalesced | 199.897036068568 |
| [Scalar incumbent](opt/__15.opt.3fe40de0204f059b.s) in the same scalar panels | 199.318151789857 |

The temporary hybrid allocation has SHA-256
`8e83f4b87f65ad073d8d40a7d3210fef6919209a08d7352246eeafef20e25f62`.
The temporary scalar allocation has SHA-256
`3b0810e7df423aa46c1b0a502e5bbdfe56344fbef6c29e51066adbbc1d86f533`.
The prefix schedules `58e2e0b7791297fc` and `8b663b4538b25353`
took 200.822541639830 and 200.868733137026 cycles/call, respectively.
A `__12` replay passed at
214.000956008285 cycles/call, with its unmodified allocation at
214.163526323214 in the same panel pair. It lost one reference order
and won the other.

All reported images passed the assembly audit and 2,001,461 native
cases each. Long tests used the frozen SQIsign control, `FEEDBACK=0`,
51 accepted A/B/A groups in both reference and link orders and
32,768 calls per leg. This replay used 15 additional allocation
and scheduling driver invocations and five capacity solves. The
temporary images were removed. The research record is
199.314038207044 cycles/call, 12.965038207044 above the strict target.
The study totals 1,000 distinct symbolic attempts and two retained
new symbolic sources.

## Apple M4 P-core replay of grouped products and carry ports, 2026-12-08

Eleven of the 165 reconstructed, previously counted canonical
sources were allocated and tested. Three grouped-product sources
loaded six imaginary input chunks after their first real output
store in source order. The reads covered bytes disjoint from those stores.
The allocator moved them ahead of the first store, kept dependencies
for each eight-byte slot, and preserved that ordering through the
scheduling windows. All eleven allocations passed the assembly audit
and 5,557 native cases each.

The [two fixed-register timing models](../../ulazy2p_ulazy2p/single/README.md#apple-m4-p-core-replay-of-grouped-and-deferred-products-2026-12-08)
started from identical allocations. The model with separate carry
capacity screened faster in both panel orders on two of eleven
sources. The median change was 0.064% higher in cycles.

The `group-top669-r3i3-t22-shift-p1-register-late-high` recipe, source
SHA-256 `3a2f84ecdf24524861adc7335a30a13708db6086d61904d0670df6516a7d78a2`,
used 396 scalar multiplies, 240 GPR/NEON transfers, and 1,713
instructions. Its relaxed multiply horizon was 169 cycles.
The source-order allocation measured 267.043583735442 cycles/call
and the two window schedules took 268.318891219216 and
268.296137391267 cycles/call. All three passed 2,001,461 native cases.

The fastest new schedule started from the scalar incumbent's existing
binding. Its temporary SHA-256 is
`ad6fbd8b805670fa5ecf470ada08edf891105128894e2fe82b111ff0d2b7833d`.
It measured 201.783055414771 cycles/call against 198.921563066029
for the incumbent in the same comparison. Applying the timing
windows to an issue-ordered reallocation produced SHA-256
`928d52f9493d0bcdcdd44e063f35cac581b021ffd063a2a2042499c34f074d30`.
It took 204.395611615163 cycles/call against 205.456348342422 for
its allocation in the same panels. The reported long-test images
passed the assembly audit and 2,001,461 native cases each. The frozen
SQIsign comparison used `FEEDBACK=0`, 51 accepted A/B/A groups in
each reference and link order and 32,768 calls per leg.

The replay used 53 allocation and window-driver runs, including
retries and failed runs. Temporary images were removed. The
research record is 199.314038207044 cycles/call, 12.965038207044
above the strict target. The study totals 1,000 distinct symbolic
attempts and two retained new symbolic sources.

## Apple M4 P-core first-product latency probes, 2026-12-08

The study tested 18 pairs of diagnostic images derived from
`__15.opt.3fe40de0204f059b.s` with the same
[dependent and zero-register EOR sequences](../../ulazy2p_ulazy2p/single/README.md#apple-m4-p-core-first-product-latency-probes-2026-12-08).
Both images in each pair passed the assembly audit and 5,557 native
cases. The dependent sequence increased independent-call time by
2.437 to 2.756 cycles at the first real `UMOV` and 1.658 to 1.858
at the first real `ADDS` across opposite panel orders.

On FCL_colossus, aggregate register capacity produced twelve orders.
SLOTHY allocated and selfchecked two. Searching order and physical
register intervals together yielded six additional images with
successful allocation and selfcheck. The joint search advanced the
first real `UMOV` by up to 24 instructions. All eight native images
passed the assembly audit and 5,557 screening cases.

| Temporary image SHA-256 | Schedule | Cycles/call | Incumbent in the same panels |
| --- | --- | ---: | ---: |
| `6a1f30570c8233a8323cb69903edde9282be56bcf4452d43c67237e311171771` | Real-to-imaginary transition | 199.371401391434 | 199.360112760142 |
| `49ccf605a5027379e66f808f675930fb33c35d5d47a899983c7221de6f0f20f2` | First real `UMOV` and first real `MUL` advanced by 23 and 26 instructions | 200.015468156092 | 199.269988016954 |

Three images completed 2,001,461 native cases and the frozen SQIsign
long test. The long test used `FEEDBACK=0`, 51 accepted A/B/A groups in
each of two opposite reference and link orders, and 32,768 calls per
leg. The study used 18 additional allocation runs on the existing
symbolic source. The research record is 199.314038207044 cycles/call,
12.965038207044 above the strict target. The study totals 1,000
distinct symbolic attempts and two retained new symbolic sources.

## Apple M4 P-core package comparison against SQIsign, 2026-12-08

The then-packaged P-core image and the fastest archived
research image were checked against the frozen canonical SQIsign
image `e9b210cdf748ca61c7d20537d87ecef960fa0359b232133cab633663259d7fb1`.
Both local images passed the assembly audit and 2,001,461 native test
cases. The [paired comparison protocol](../../ulazy2p_ulazy2p/single/README.md#apple-m4-p-core-package-comparison-against-sqisign-2026-12-08)
used independent calls with `FEEDBACK=0`.

| Exact image | SHA-256 | First comparison | Repeat |
| --- | --- | ---: | ---: |
| [Previous package selection `__14`](opt/__14.opt.c171f4cc66e75745.s) | `c171f4cc66e757458e07bf10a1576f6ce0ef14bd1c6d81784c8e75b5ff813004` | 207.286448501025 | 207.277758916066 |
| [Research archive `__15`](opt/__15.opt.3fe40de0204f059b.s) | `3fe40de0204f059bed56f62561abfbbbe9dd311ef5f9bc2ec9c74375d2d652f6` | 199.335553155572 | 199.234924045582 |
| SQIsign control | Frozen image above | 207.055 | 207.055 |

Scores are paired cycles per call. Every panel placed the package
selection above the control and the research image below it.

## Apple M4 P-core replay of NEON high resident products, 2026-12-08

The original wave 52 generator and parameter set reproduced 63 already
counted canonical bodies. Sixteen representative recipes were sent to
FCL_colossus. Thirteen allocations and two backwards 68-instruction
window passes completed SLOTHY selfcheck. All fifteen images passed
the assembly audit and 5,557 native screening cases. The other three
allocation orders produced empty register domains. Recipes that
originally read the imaginary input after the first real store had
those six disjoint reads moved ahead of the output stores during
allocation.

The fastest replay used
`vector-top669-r1i1-mul-early-extract-l1-via-part-cios`, source SHA-256
`7ac01349e40e74565a6190d62f4e4c5940e3953ea269f6f1a5968c24965108ee`.
It used 462 scalar multiply instructions and 77 scalar/NEON transfers
in 1,368 instructions. The scalar research archive uses 504 scalar
multiply instructions and 46 transfers in 1,257 instructions. The
replay allocation, SHA-256
`0510bc41ab615cacdbfe100eb794bbc94d43a1197831e6f271853c18c9762ee5`,
screened at 216.522677504955 cycles/call. The window image, SHA-256
`e0c4d7b1552bb07ea5c1cf599f14a04f292204729c5b7ba265ff1e0df5716bdc`,
screened at 213.512529197366 cycles/call against 199.162834656839 for
the incumbent in the same panels. A model with three scalar multiply
starts per cycle gave the recipe a 182-cycle horizon.

Screening used the frozen SQIsign image, `FEEDBACK=0`, 25 accepted
A/B/A groups per reference and link order, and 16,384 calls per leg.
The replay used eighteen SLOTHY driver runs on existing symbolic
bodies. The study totals 1,000 distinct symbolic attempts and two
retained new sources. The strict target is unmet.

## Apple M4 P-core phase schedule 15 9fe437b5, 2026-12-08

The canonical replay generated 26 phase schedules from archived
same-contract and lazy-output orders. Five follow-up allocations
restricted the fastest real-row order to one or two rows. Three
compositions used the positions and physical-register hints of distinct
phase orders. All 34 images passed SLOTHY selfcheck and the assembly
audit. Native testing used 5,557 screening cases or the full
2,001,461-case suite for each measured image.

The selected composition borrowed the middle real order from
`__15.opt.c703712e3665c550.s`, the late real order from
`__18.opt.65c54e05f2793cdb.s`, and the middle imaginary order from
`__15.opt.d703348e656af9fa.s`. It changed 61, 33, and 95 instruction
positions in intervals `[274,413)`, `[413,580)`, and `[815,984)`
of the computational body. The body passed full-function selfcheck
with the original instruction and memory-access set.

| Evidence | Exact artifact or result |
| --- | --- |
| Symbolic input | [`__15.sym.s`](sym/__15.sym.s), SHA-256 `b7579f81bc6daa5d259f271d01824ad36af452d9f317799d142b56f386a03d13` |
| Copy used for generation | `tmp/m4-669-donor-order.E3vNogrJ/archive/cano/sym/__15.sym.s`, verified byte-for-byte against the retained source |
| Optimized archive | [`__15.opt.9fe437b580f43407.s`](opt/__15.opt.9fe437b580f43407.s), SHA-256 `9fe437b580f43407e8472e10326dba03eaf93fe790941c38ae0a2e2bb5735215` |
| Direct comparison | [`__15.opt.3fe40de0204f059b.s`](opt/__15.opt.3fe40de0204f059b.s), SHA-256 `3fe40de0204f059bed56f62561abfbbbe9dd311ef5f9bc2ec9c74375d2d652f6` |
| Frozen canonical SQIsign image | SHA-256 `e9b210cdf748ca61c7d20537d87ecef960fa0359b232133cab633663259d7fb1`, 207.055 cycles/call |
| Paired PMU cycles/call | 198.808120790796, with the direct comparison at 199.273110733595 in the same panels |
| Independent comparisons | 198.914095753407 and 198.820452445485 cycles/call |
| Direct change | 0.16563% to 0.27198% fewer cycles across the six panels |
| Native correctness | 2,001,461 cases, including separate buffers, exact aliasing, and callee-saved registers |
| Portable package | 198.713531 median P-core PMU cycles/call and 2,001,461 correctness cases from a copy of `top/` outside the checkout |
| Strict target | Below 186.349 cycles/call. The current gap is +12.459120790796 |

Long measurements used `FEEDBACK=0`, 51 accepted A/B/A groups per
reference and link order, and 32,768 calls per leg. The repeatable
paired improvement qualifies under mutation criterion 4a. The study
totals 1,000 distinct symbolic attempts and two retained new sources.

## Apple M4 P-core resource model and historical replays, 2026-12-08

The canonical replay used the same
[instruction measurements and resource model](../../ulazy2p_ulazy2p/single/README.md#apple-m4-p-core-resource-model-and-historical-replays-2026-12-08).
Its two resource-guided orders fit the register domains after
restricting movements to 22-instruction windows. Legally representing
the immediate `CMN` form as `ADDS xzr` also recovered two parallel
normalization recipes. Those images passed native screening.

For `cios-next-head-head-multiply-pairs-h0f0-cios`, source SHA-256
`8911e5a34f3b59d3f04f8d36be74a5bc2b49b10336a4aa9023ecf23f27da2471`,
the guarded allocation
`a75df26130a4a2fa1d174c9f6e124f98a26d99dc23ceaead1c3a2d72e03dfd23`
took 207.292975351872 cycles/call against 207.710946837060 for its
source-order allocation. The fixed-register window image
`56bcfc657cec4a7c3ac7f59a58c56642bd54349cea4ea727cf7a38cf1422c74e`
took 206.540568302199 cycles/call. The incumbent took
198.836495664202 in the same comparison.

The window image with register renaming
`a8816c96eab70dcb364634ccc20661047364c0116783a704de3e056c10de8931`
used 30 fallback windows. It measured 207.062442270922 cycles/call,
with the fixed-register image at 206.734891750659 and the incumbent at
198.912618168212 in the same comparison. Long-test images each passed
2,001,461 native correctness cases. The P-core PMU protocol used the
frozen canonical SQIsign image and `FEEDBACK=0`.

With table input reuse and the review of the two fixed input windows,
the canonical radix-60 fold passed 5,557 native cases. It screened at
388.459409623878 cycles/call. Its longest modeled dependency used 129
cycles for `USRA`, 89 for `ADD`, and 87 for `ORR`. The delayed
triangle replay passed the same screening tests at 274.262940206979
cycles/call.

The replay used 18 SLOTHY driver runs on previously counted sources.
The qualified best remains 198.808120790796 cycles/call, which is
12.459120790796 above the strict 186.349 target. The study totals
1,000 distinct source attempts and two retained new symbolic sources.

## Apple M4 P-core operand probes and ABI restore scheduling, 2026-12-08

The canonical incumbent used the same
[placement diagnostic and native PMU protocol](../../ulazy2p_ulazy2p/single/README.md#apple-m4-p-core-operand-probes-and-abi-restore-scheduling-2026-12-08).
The nonzero offset geometric-mean changes ranged from −0.015% to
+0.120%. The comparison of two page-aligned copies differed by −0.032%.

Four fixed-register SLOTHY replays on FCL tested the existing frame
restore order and three earlier positions for restoring `x30` from
`v30.d[0]`. The replays preserved the original instruction set and
verified the incoming link through its save and restore. All four
temporary images passed the assembly audit and 2,001,461 native cases.

| Change from the incumbent order | Temporary image SHA-256 | Paired cycles/call |
| --- | --- | ---: |
| Restore `x30` 508 instructions earlier | `c42364e23a2ab747050d795f9e0153a5407af8356be04e7d82bbff03d1a79921` | 198.807644266884 |
| Restore `x30` 548 instructions earlier | `6556e3f633a29e3c196d448950bcf75d2fad2798ee200db1fb0a47c4d89f4ea1` | 198.954535604817 |
| Restore `x30` 48 instructions earlier | `292335062f0f9d8beed01d983fc989bb1b00a123093e59e62b175f86f246cc36` | 198.969130954467 |
| Later callee-save restores | `71e0ebc470b8d78c9acfa6cb27726d43f75bb702cf2a480fa2c429ec5cacf5a1` | 199.432829830336 |
| Incumbent in the same panels | `9fe437b580f43407e8472e10326dba03eaf93fe790941c38ae0a2e2bb5735215` | 198.850273124846 |

The first temporary image ranged from 0.09847% faster to 0.05565%
slower across the two orders. Two focused repeats gave 198.958788398366
and 199.075388212150 cycles/call, with the incumbent at 198.923708957016
and 198.870553790666 in the respective panels. All long tests used the
frozen canonical SQIsign control, `FEEDBACK=0`, 51 accepted A/B/A groups
per reference and link order, and 32,768 calls per leg.

The qualified best is 198.808120790796 cycles/call, which is
12.459120790796 above the strict target. The study totals 1,000
distinct source attempts and two retained new symbolic sources.

## Apple M4 P-core replay of the early split and carry recipes, 2026-12-08

The canonical replay used the same
[history, native instruction probes, and paired benchmark](../../ulazy2p_ulazy2p/single/README.md#apple-m4-p-core-replay-of-the-early-split-and-carry-recipes-2026-12-08).
Its split-at-332 source `wide-split332-windows-pairs-comba-keep` has
SHA-256 `456ec1cbb2cffcf6a1e58d2daca61c94ef49adf52a0b0b232d046bacabb8b4b2`.
The private auditor applied the existing lazy-output D-load windows
to the matching canonical kernel. The input bounds and load-before-store
constraints were checked, and the linked bytes were verified.

The split allocation, SHA-256
`c86a3bb8d9a0c9b7f529935d3a8288d5044f4d44fa424e4b129e984cf2355bfd`,
measured 286.643050272005 cycles/call. Its fastest timing image,
`b1ac558d4f41b0a5d0c98ef9c8d5a8e1f8db5eac83c965494a6367e2ff561bde`,
measured 279.355246157841. Both passed 2,001,461 native cases.

The fastest earlier recipe was
`cios-carry-aearly-btail-lanes-subtract-first-f0`, source SHA-256
`024ccea2c40dd5219c7c8d3e63444f089b855a5c703492d765df81cc019e343d`.
Its source-order allocation
`5de91cf09b9fc75e4450111be12a6c0a461b2a450ee138e17a3356eb0840b213`
measured 207.160230488107 cycles/call. Its timing image
`552f8e9cfd373bd97612424f8589785f366fc9b6d8b6aaf2d43a5e418f617132`
measured 207.550277138838. The incumbent measured 197.783679873895
in those panels. Both trial images passed 2,001,461 native cases.

The study totals 1,000 distinct symbolic attempts and two retained
new sources. The qualified best is 198.808120790796 cycles/call,
12.459120790796 above the strict target.
