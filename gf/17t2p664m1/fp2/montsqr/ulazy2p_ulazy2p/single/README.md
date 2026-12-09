# Fp2 Montgomery square with lazy output

## ABI

Registers `x0` (`out`), `x1` (`a`) carry the arguments in order under AAPCS64. All
arguments are buffer pointers.

```c
void fe17t2p664m1_xp2a1_montsqr_ulazy2p_ulazy2p(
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
  $[0,2p)$. The result uses the input values at entry, including for exact aliases.
- The function writes the full output buffer. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Fastest measured assembly

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__6.opt.4a753eb353a88c9c.s`](opt/__6.opt.4a753eb353a88c9c.s) | **580.782** |
| Apple M4 P-core | [`__18.opt.65c54e05f2793cdb.s`](opt/__18.opt.65c54e05f2793cdb.s) | **190.937** |
| Apple M4 E-core | [`__17.opt.4e1dffd4f4e11cad.s`](opt/__17.opt.4e1dffd4f4e11cad.s) | **350.332** |

The Pi 5 row reports the standalone median. The Apple M4 rows report
the paired independent-call PMU scores. The [standalone package](top/README.md)
records the selected paths, full artifact hashes, and delivery verification.

## Archived assembly cycle counts

Hardware columns report independent-call medians or matched measurements.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.9481aa69d527ebe1.s`](opt/__0.opt.9481aa69d527ebe1.s) | 939.359 |
| [`__1.opt.1d498c652554c4f6.s`](opt/__1.opt.1d498c652554c4f6.s) | 593.110 |
| [`__2.opt.0f1942389f5226dc.s`](opt/__2.opt.0f1942389f5226dc.s) | 591.934 |
| [`__3.opt.c41808fc068a0a12.s`](opt/__3.opt.c41808fc068a0a12.s) | 722.270 |
| [`__4.opt.1f8154a5afe25f2e.s`](opt/__4.opt.1f8154a5afe25f2e.s) | 749.955 |
| [`__5.opt.c202d2d551b13796.s`](opt/__5.opt.c202d2d551b13796.s) | 610.927 |
| [`__6.opt.4a753eb353a88c9c.s`](opt/__6.opt.4a753eb353a88c9c.s) | 580.782 |
| [`__7.opt.a221f2d3a3963860.s`](opt/__7.opt.a221f2d3a3963860.s) | 661.218 |
| [`__8.opt.5b3eb9b4051f7d35.s`](opt/__8.opt.5b3eb9b4051f7d35.s) | 637.091 |
| [`__9.opt.9d912ce249b8b679.s`](opt/__9.opt.9d912ce249b8b679.s) | 1120.788 |
| [`__10.opt.075cc206ec1ae88c.s`](opt/__10.opt.075cc206ec1ae88c.s) | 646.647 |
| [`__11.opt.b2946b7b97045cd3.s`](opt/__11.opt.b2946b7b97045cd3.s) | 595.460 |
| [`__12.opt.eb94cd40022f715c.s`](opt/__12.opt.eb94cd40022f715c.s) | 593.472 |
| [`__13.opt.02c5de5db454d3fa.s`](opt/__13.opt.02c5de5db454d3fa.s) | 600.214 |
| [`__14.opt.087a942ddda1aad1.s`](opt/__14.opt.087a942ddda1aad1.s) | 602.376 |
| [`__15.opt.86d2128dac9ac810.s`](opt/__15.opt.86d2128dac9ac810.s) | 729.781 |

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
| Apple M4 P-core | [`__3.opt.c41808fc068a0a12.s`](opt/__3.opt.c41808fc068a0a12.s) | `c41808fc068a0a12e0dd1770cd3fea64688c744d669c8730ea687ea72726c759` | 16/16 | 5 |
| Apple M4 E-core | [`__15.opt.86d2128dac9ac810.s`](opt/__15.opt.86d2128dac9ac810.s) | `86d2128dac9ac8107779506b8678e32bf23dce82fc4f74323310786765a783c7` | 16/16 | 5 |

| Target | Matched PMU cycles/call | Standalone PMU cycles/call | Calls per sample | Correctness cases |
| --- | ---: | ---: | ---: | ---: |
| Apple M4 P-core | 216.366 | 215.852 | 32,768 | 2,001,973 |
| Apple M4 E-core | 357.767 | 357.812 | 65,536 | 2,001,973 |

The selected archives passed the native correctness suite with
2,000,000 deterministic random inputs in copies of `top/` outside the repository.
[Standalone package](top/README.md)

## Apple M4 P-core research selection 16 c62fa57e, 2026-12-08

The source uses independent adjacent-limb EXTR slices for the doubled
stream in the register-streamed CIOS square. The comparison retains the
lazy output contract. This source qualifies under mutation criterion
4a from its 7.45% measured improvement on Apple M4 P-core.

| Evidence | Exact artifact or result |
| --- | --- |
| Source | [`__16.sym.s`](sym/__16.sym.s), SHA-256 `a44dd6a560c93e964b84ed50d7b01d28ce9193588b1c36156b8b66f0c8de570a` |
| Optimized artifact | [`__16.opt.c62fa57e4d0f54c5.s`](opt/__16.opt.c62fa57e4d0f54c5.s), SHA-256 `c62fa57e4d0f54c5de95ae8978773765acf60a8069d49d9a6791e90ecf95dbb9` |
| Frozen incumbent | [`__3.opt.c41808fc068a0a12.s`](opt/__3.opt.c41808fc068a0a12.s), SHA-256 `c41808fc068a0a12e0dd1770cd3fea64688c744d669c8730ea687ea72726c759` |
| SQIsign comparison image | SHA-256 `9d492e044e1201ff3035206b701c4b769ae205d11200366df4e903192dfeb1aa` |
| Fixed SLOTHY generation | Exact paths, architecture and timing hashes, settings and solver revision are recorded in the saved assembly header |
| P-core correctness | 2,001,973 cases, including the 2,000,000 random inputs, boundaries, aliasing and ABI exercises |
| Paired PMU cycles/call against the incumbent | 199.906 |
| Paired PMU cycles/call against SQIsign | 201.075 |
| Research goal | At most 179.728 cycles/call. The measured gap is +21.347 |
| Standalone package | 200.201 PMU cycles/call, 2,001,973 cases |

Each paired result is the geometric mean of two opposite reference and
link orders, with 51 A/B/A rounds and 32,768 calls per leg on native
macOS. The comparisons use the same 256 independent lazy inputs and
include the full kernel, call and loop. The SQIsign image is from
[`f417ebd4c2c3`](https://github.com/SQISign/the-sqisign/commit/f417ebd4c2c336ad6a9feb6f9255f95fc03acc41).

## Apple M4 E-core research selection 17 4e1dffd4, 2026-12-08

The bit-320 split combines radix-30 three-product SIMD diagonals with a bounded scalar middle. Native low and high products implement the sparse word fold. This source qualifies under mutation criterion 4a from its
2.00% measured improvement on Apple M4 E-core.

| Evidence | Exact artifact or result |
| --- | --- |
| Source | [`__17.sym.s`](sym/__17.sym.s), SHA-256 `31a1968075a7ac27649bc766f6c0deab155c215a0d83bf89b4e5e1e20fbc6799` |
| Optimized assembly | [`__17.opt.4e1dffd4f4e11cad.s`](opt/__17.opt.4e1dffd4f4e11cad.s), SHA-256 `4e1dffd4f4e11cad714199363216a2b663a05247d0b27256664554da520ae0d0` |
| Frozen incumbent | [`__15.opt.86d2128dac9ac810.s`](opt/__15.opt.86d2128dac9ac810.s), SHA-256 `86d2128dac9ac8107779506b8678e32bf23dce82fc4f74323310786765a783c7` |
| SQIsign control image | SHA-256 `9d492e044e1201ff3035206b701c4b769ae205d11200366df4e903192dfeb1aa` |
| SLOTHY configuration | Architecture, timing model, tools, settings and their hashes are recorded in the optimized assembly header |
| E-core correctness | 2,001,973 cases, including 2,000,000 random inputs and the boundary, alias and ABI exercises |
| Paired PMU cycles/call against the incumbent | 350.332 |
| Research goal score | 350.332 cycles/call |
| Research goal | At most 285.979 cycles/call. Difference +64.353 |
| Standalone package | 353.620 PMU cycles/call, 2,001,973 cases |

The paired result is the geometric mean of two opposite reference and link
orders, with 51 A/B/A rounds per order and 65,536 calls per leg. Each call
draws from the same deterministic bank of 256 independent inputs.

## Apple M4 P-core research candidate 18 d85f0f02, 2026-12-08

Start the sparse Montgomery correction from the retiring row digit. The lower half uses an add and a shift and the upper half uses UMULH. The chosen archive uses two overlapping passes with fixed registers. This source qualifies under mutation criterion 4a from its
2.04% measured improvement on Apple M4 P-core.

| Evidence | Exact artifact or result |
| --- | --- |
| Source | [`__18.sym.s`](sym/__18.sym.s), SHA-256 `eb5caedccb9fadd0909035dd4a8f9267f83b96ef3c111bc58ceb9cc45c1a4574` |
| Optimized assembly | [`__18.opt.d85f0f02680a9110.s`](opt/__18.opt.d85f0f02680a9110.s), SHA-256 `d85f0f02680a9110eb8a20f948fbb571ae39f6acf833b2c20e790c2e799f380f` |
| Previous selection | [`__16.opt.c62fa57e4d0f54c5.s`](opt/__16.opt.c62fa57e4d0f54c5.s), SHA-256 `c62fa57e4d0f54c5de95ae8978773765acf60a8069d49d9a6791e90ecf95dbb9` |
| SQIsign control image | SHA-256 `9d492e044e1201ff3035206b701c4b769ae205d11200366df4e903192dfeb1aa` |
| SLOTHY configuration | Architecture, timing model, tools, settings and their hashes are recorded in the optimized assembly header |
| P-core correctness | 2,001,973 cases, including 2,000,000 random inputs and the boundary, alias and ABI exercises |
| Paired PMU cycles/call against the incumbent | 196.973 |
| Research goal score | 196.466 cycles/call |
| Independent replication of the research score | 196.620 cycles/call |
| Research goal | Strictly below 179.728 cycles/call. Short of target, difference +16.738 cycles/call |
| Distinct symbolic source attempts | 1,000 |
| Standalone package | 196.221 PMU cycles/call, 2,001,973 cases |

The paired result is the geometric mean of two opposite reference and link
orders, with 51 A/B/A rounds per order and 32,768 calls per leg. Each call
draws from the same deterministic bank of 256 independent inputs.

## Apple M4 P-core schedule retune 18 bc583028, 2026-12-08

Reoptimized the same retained symbolic bytes with a different SLOTHY
schedule. The optimized archive header records the exact solver runtime,
timing model and effective window settings. The comparison covers independent
calls with `FEEDBACK=0`, using two opposite reference and link orders with
51 A/B/A rounds and 32,768 calls per leg in each order.

| Evidence | Exact artifact or result |
| --- | --- |
| Symbolic input | [__18.sym.s](sym/__18.sym.s), SHA-256 `eb5caedccb9fadd0909035dd4a8f9267f83b96ef3c111bc58ceb9cc45c1a4574` |
| Retuned assembly | [__18.opt.bc583028613d77f0.s](opt/__18.opt.bc583028613d77f0.s), SHA-256 `bc583028613d77f08bbf9860b2bad24d53669ed47a9b2e5e4357a658b1ca9819` |
| Prior research archive | [__18.opt.d85f0f02680a9110.s](opt/__18.opt.d85f0f02680a9110.s), SHA-256 `d85f0f02680a9110eb8a20f948fbb571ae39f6acf833b2c20e790c2e799f380f` |
| SQIsign comparison image | SHA-256 `9d492e044e1201ff3035206b701c4b769ae205d11200366df4e903192dfeb1aa`, frozen baseline 199.698 cycles/call |
| Paired PMU cycles/call against the frozen SQIsign baseline | 195.648 |
| Independent replication | 195.922 cycles/call |
| Direct paired change relative to the prior research archive | -0.301% |
| Research target | Strictly below 179.728 cycles/call, difference +15.920 |
| P-core correctness | 2,001,973 cases |
| Standalone P-core | 195.484 PMU cycles/call, 2,001,973 correctness cases |

The cumulative number of distinct symbolic source attempts remains 1,000.
This result retains an additional optimized schedule of the same source.

## Apple M4 P-core schedule retune 18 fa8e9ce4, 2026-12-08

Reoptimized the same retained symbolic bytes with a different SLOTHY
schedule. The optimized archive header records the exact solver runtime,
timing model and effective window settings. The comparison covers independent
calls with `FEEDBACK=0`, using two opposite reference and link orders with
51 A/B/A rounds and 32,768 calls per leg in each order.

The forward pass enabled register renaming in 26-instruction windows.
One window kept its input order after the solver failed to produce a
schedule. The assembled instruction order passed the whole-function
SLOTHY data-flow self-check.

| Evidence | Exact artifact or result |
| --- | --- |
| Symbolic input | [__18.sym.s](sym/__18.sym.s), SHA-256 `eb5caedccb9fadd0909035dd4a8f9267f83b96ef3c111bc58ceb9cc45c1a4574` |
| Retuned assembly | [__18.opt.fa8e9ce4fd5b83fe.s](opt/__18.opt.fa8e9ce4fd5b83fe.s), SHA-256 `fa8e9ce4fd5b83fe654fd0431a682ae88ff01ea7cc6eabc94bc4333055e19821` |
| Scheduling seed | [__18.opt.bc583028613d77f0.s](opt/__18.opt.bc583028613d77f0.s), SHA-256 `bc583028613d77f08bbf9860b2bad24d53669ed47a9b2e5e4357a658b1ca9819` |
| Prior research archive | [__18.opt.d85f0f02680a9110.s](opt/__18.opt.d85f0f02680a9110.s), SHA-256 `d85f0f02680a9110eb8a20f948fbb571ae39f6acf833b2c20e790c2e799f380f` |
| SQIsign comparison image | SHA-256 `9d492e044e1201ff3035206b701c4b769ae205d11200366df4e903192dfeb1aa`, frozen baseline 199.698 cycles/call |
| Paired PMU cycles/call against the frozen SQIsign baseline | 194.893 |
| Independent replication | 194.805 cycles/call |
| Direct paired change relative to the prior research archive | -0.865% |
| Research target | Strictly below 179.728 cycles/call, difference +15.165 |
| P-core correctness | 2,001,973 cases |
| Standalone P-core | 194.509 PMU cycles/call, 2,001,973 correctness cases |

The cumulative number of distinct symbolic source attempts remains 1,000.
The continuation evaluated 42 schedule configurations using the retained
symbolic sources.

## Apple M4 P-core row schedule 18 ef6d9a69, 2026-12-08

Cut the allocated region 18 instructions before each of its 22 scalar
operand transfers. Reoptimized the 23 resulting windows from the end of
the function toward its entry, with fixed registers and a displacement
limit of 0.65. All 23 windows changed and the complete region passed the
SLOTHY data-flow self-check. The archive header records the SLOTHY
runtime, timing model and effective configuration.

The candidate passed the existing native Apple M4 P-core suite with
Apple Clang 21.0.0 and LLD 21.1.1. The comparison uses `FEEDBACK=0`,
51 A/B/A rounds in each of two opposite reference and link orders, and
32,768 calls per leg. The standalone runner used a copy of `top/` outside
the checkout, with the exact archive passed to the P-core runner.

| Evidence | Exact artifact or result |
| --- | --- |
| Symbolic input | [__18.sym.s](sym/__18.sym.s), SHA-256 `eb5caedccb9fadd0909035dd4a8f9267f83b96ef3c111bc58ceb9cc45c1a4574` |
| Retuned assembly | [__18.opt.ef6d9a6947aa234e.s](opt/__18.opt.ef6d9a6947aa234e.s), SHA-256 `ef6d9a6947aa234e0e2494068e0def336449bcec08e8b21200684739c395c29f` |
| Scheduling seed and previous research archive | [__18.opt.fa8e9ce4fd5b83fe.s](opt/__18.opt.fa8e9ce4fd5b83fe.s), SHA-256 `fa8e9ce4fd5b83fe654fd0431a682ae88ff01ea7cc6eabc94bc4333055e19821` |
| SQIsign comparison image | SHA-256 `9d492e044e1201ff3035206b701c4b769ae205d11200366df4e903192dfeb1aa`, frozen baseline 199.698 cycles/call |
| Paired PMU cycles/call against the frozen SQIsign baseline | 194.544 |
| Independent replication | 194.536 cycles/call |
| Direct paired change relative to the previous research archive | -0.142% and -0.182% |
| Research target | Strictly below 179.728 cycles/call, difference +14.816 |
| P-core correctness | 2,001,973 cases |
| Standalone P-core | 194.053 PMU cycles/call, 2,001,973 correctness cases |

The repeated improvement qualifies under mutation criterion 4a. The
cumulative count of distinct source attempts is 1,000. The new archive
reuses the same retained symbolic source.

## Apple M4 P-core carry-front schedule 18 9258cf5d, 2026-12-08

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
| Symbolic input | [__18.sym.s](sym/__18.sym.s), SHA-256 `eb5caedccb9fadd0909035dd4a8f9267f83b96ef3c111bc58ceb9cc45c1a4574` |
| Retuned assembly | [__18.opt.9258cf5ddc8aff0c.s](opt/__18.opt.9258cf5ddc8aff0c.s), SHA-256 `9258cf5ddc8aff0cfe41554a3bfca5de9717226a2622c94259a9607945798584` |
| Scheduling seed | [__18.opt.fa8e9ce4fd5b83fe.s](opt/__18.opt.fa8e9ce4fd5b83fe.s), SHA-256 `fa8e9ce4fd5b83fe654fd0431a682ae88ff01ea7cc6eabc94bc4333055e19821` |
| Previous research archive | [__18.opt.ef6d9a6947aa234e.s](opt/__18.opt.ef6d9a6947aa234e.s), SHA-256 `ef6d9a6947aa234e0e2494068e0def336449bcec08e8b21200684739c395c29f` |
| SQIsign comparison image | SHA-256 `9d492e044e1201ff3035206b701c4b769ae205d11200366df4e903192dfeb1aa`, frozen baseline 199.698 cycles/call |
| Paired PMU cycles/call against the frozen SQIsign baseline | 193.893 |
| Independent replication | 193.788 cycles/call |
| Direct paired change relative to the previous research archive | -0.369% and -0.375% |
| Research target | Strictly below 179.728 cycles/call, difference +14.165 |
| P-core correctness | 2,001,973 cases |
| Standalone P-core | 193.485 PMU cycles/call, 2,001,973 correctness cases |

The repeated improvement qualifies under mutation criterion 4a. The
cumulative count of distinct source attempts is 1,000. The new archive
reuses the same retained symbolic source.

## Apple M4 P-core schedule 18 7ef23f2b, 2026-12-08

The windows extend 28 instructions before and 23 after each selected transfer. The schedule uses the products register binding policy with a last-use limit of 8 instructions. SLOTHY changed 10 windows and retained the seed schedule in 12 windows after their solver limits. The complete region passed the SLOTHY data-flow self-check. The archive header records the model and settings. Flag producers and consumers kept their relative order.

The exact archive passed the existing native Apple M4 P-core suite with
Apple Clang 21.0.0 and LLD 21.1.1. The comparison uses `FEEDBACK=0`,
two opposite reference and link orders with 51 A/B/A rounds per order,
and 32,768 calls per leg. The standalone runner used a copy of `top/`
outside the checkout.

| Evidence | Exact artifact or result |
| --- | --- |
| Symbolic input | [__18.sym.s](sym/__18.sym.s), SHA-256 `eb5caedccb9fadd0909035dd4a8f9267f83b96ef3c111bc58ceb9cc45c1a4574` |
| Optimized assembly | [__18.opt.7ef23f2b5790f4c2.s](opt/__18.opt.7ef23f2b5790f4c2.s), SHA-256 `7ef23f2b5790f4c2058512ff99b5b5573be341fa590e35891aa011f0b3d775b7` |
| Scheduling seed | [__18.opt.9258cf5ddc8aff0c.s](opt/__18.opt.9258cf5ddc8aff0c.s), SHA-256 `9258cf5ddc8aff0cfe41554a3bfca5de9717226a2622c94259a9607945798584` |
| SQIsign comparison image | SHA-256 `9d492e044e1201ff3035206b701c4b769ae205d11200366df4e903192dfeb1aa`, frozen baseline 199.698 cycles/call |
| Paired PMU cycles/call against the frozen SQIsign baseline | 193.558 |
| Independent replication | 193.592 cycles/call |
| Direct paired change relative to preceding research archive | -0.196% and -0.190% against `9258cf5ddc8aff0cfe41554a3bfca5de9717226a2622c94259a9607945798584` |
| Research target | Strictly below 179.728 cycles/call, difference +13.830 |
| P-core correctness | 2,001,973 cases |
| Standalone P-core | 192.919 PMU cycles/call, 2,001,973 correctness cases |

The repeated measurement qualifies under mutation criterion 4a. The
cumulative count of distinct symbolic source attempts is 1,000.

## Apple M4 P-core schedule 18 8f16215d, 2026-12-08

SLOTHY solved disjoint arithmetic windows independently on one fixed seed. Full-call paired PMU screening selected the windows for composition. Their recorded permutations were applied and the complete region passed the SLOTHY data-flow self-check. The optimized archive header records the selected windows and exact generation provenance.

The exact archive passed the existing native Apple M4 P-core suite with
Apple Clang 21.0.0 and LLD 21.1.1. The comparison uses `FEEDBACK=0`,
two opposite reference and link orders with 51 A/B/A rounds per order,
and 32,768 calls per leg. The standalone runner used a copy of `top/`
outside the checkout.

| Evidence | Exact artifact or result |
| --- | --- |
| Symbolic input | [__18.sym.s](sym/__18.sym.s), SHA-256 `eb5caedccb9fadd0909035dd4a8f9267f83b96ef3c111bc58ceb9cc45c1a4574` |
| Optimized assembly | [__18.opt.8f16215d1d1eec97.s](opt/__18.opt.8f16215d1d1eec97.s), SHA-256 `8f16215d1d1eec977228c55c26335e34fd910baac8a5bc16a9c1657ee1f7b5ce` |
| Scheduling seed | [__18.opt.9258cf5ddc8aff0c.s](opt/__18.opt.9258cf5ddc8aff0c.s), SHA-256 `9258cf5ddc8aff0cfe41554a3bfca5de9717226a2622c94259a9607945798584` |
| SQIsign comparison image | SHA-256 `9d492e044e1201ff3035206b701c4b769ae205d11200366df4e903192dfeb1aa`, frozen baseline 199.698 cycles/call |
| Paired PMU cycles/call against the frozen SQIsign baseline | 193.356 |
| Independent replication | 193.332 cycles/call |
| Direct paired change relative to preceding research archive | -0.086% and -0.088% against `7ef23f2b5790f4c2058512ff99b5b5573be341fa590e35891aa011f0b3d775b7` |
| Research target | Strictly below 179.728 cycles/call, difference +13.628 |
| P-core correctness | 2,001,973 cases |
| Standalone P-core | 192.818 PMU cycles/call, 2,001,973 correctness cases |

The repeated measurement qualifies under mutation criterion 4a. The
cumulative count of distinct symbolic source attempts is 1,000.

This continuation tried 85 scheduling configurations and invoked
the CP-SAT solver 704 times. All trials used previously counted symbolic sources.


## Apple M4 P-core schedule 18 80d51263, 2026-12-08

SLOTHY prioritized earlier vector-to-GPR row operands and initial products in
windows around the transfers on one fixed scheduling seed. Native full-call
screening selected 5 disjoint windows. The pass recovered their permutations
from the exact SLOTHY outputs and selfchecked each window and the complete
data-flow graph. The archive header records the fragment identities, scopes,
and permutations.

The exact archive passed the existing native Apple M4 P-core suite on
macOS 27.0.1 with Apple Clang 21.0.0 and LLD 21.1.1. The comparison uses
`FEEDBACK=0`, two opposite reference and link orders with 51 A/B/A rounds
per order, and 32,768 calls per leg. Direct comparisons use the same
protocol against the round's incumbent. The standalone runner used a
copy of `top/` outside the checkout.

| Evidence | Exact artifact or result |
| --- | --- |
| Symbolic input | [__18.sym.s](sym/__18.sym.s), SHA-256 `eb5caedccb9fadd0909035dd4a8f9267f83b96ef3c111bc58ceb9cc45c1a4574` |
| Optimized assembly | [__18.opt.80d51263bc98b609.s](opt/__18.opt.80d51263bc98b609.s), SHA-256 `80d51263bc98b609cd3121956e9cd9be33acbeb90cb269721fc69a0419ef334c` |
| Scheduling seed | [__18.opt.8f16215d1d1eec97.s](opt/__18.opt.8f16215d1d1eec97.s), SHA-256 `8f16215d1d1eec977228c55c26335e34fd910baac8a5bc16a9c1657ee1f7b5ce` |
| SQIsign comparison image | SHA-256 `9d492e044e1201ff3035206b701c4b769ae205d11200366df4e903192dfeb1aa`, frozen baseline 199.698 cycles/call |
| Paired PMU cycles/call against the frozen SQIsign baseline | 192.999 |
| Independent replication | 192.920 cycles/call |
| Direct paired change relative to the round's incumbent | -0.223% and -0.197% |
| Research target | Strictly below 179.728 cycles/call, difference +13.271 |
| P-core correctness | 2,001,973 cases |
| Standalone P-core | 192.961 PMU cycles/call, 2,001,973 correctness cases |

The direct measurement qualifies under mutation criterion 4a. The cumulative
number of distinct symbolic source attempts is 1,000, with two retained
sources from the expanded search.


## Apple M4 P-core schedule 18 df4c01c7, 2026-12-08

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
| Symbolic input | [__18.sym.s](sym/__18.sym.s), SHA-256 `eb5caedccb9fadd0909035dd4a8f9267f83b96ef3c111bc58ceb9cc45c1a4574` |
| Optimized assembly | [__18.opt.df4c01c74f1a2372.s](opt/__18.opt.df4c01c74f1a2372.s), SHA-256 `df4c01c74f1a2372bc31b82536669e0c79c03757938d5bda88c11d657e50592a` |
| Scheduling seed | [__18.opt.80d51263bc98b609.s](opt/__18.opt.80d51263bc98b609.s), SHA-256 `80d51263bc98b609cd3121956e9cd9be33acbeb90cb269721fc69a0419ef334c` |
| SQIsign comparison image | SHA-256 `9d492e044e1201ff3035206b701c4b769ae205d11200366df4e903192dfeb1aa`, frozen baseline 199.698 cycles/call |
| Paired PMU cycles/call against the frozen SQIsign baseline | 192.132 |
| Independent replication | 192.087 cycles/call |
| Direct paired change relative to the round's incumbent | -0.563% and -0.509% |
| Research target | Strictly below 179.728 cycles/call, difference +12.404 |
| P-core correctness | 2,001,973 cases |
| Standalone P-core | 191.667 PMU cycles/call, 2,001,973 correctness cases |

The direct measurement qualifies under mutation criterion 4a. The cumulative
number of distinct symbolic source attempts is 1,000, with two retained
sources from the expanded search.

This continuation tested 330 configurations including checked compositions.
CP-SAT ran 882 scheduling solves and 267 feasibility solves for hints. The
distinct symbolic source count remained 1,000. The requested P-core research
target is unmet.


## Apple M4 P-core schedule 18 91f96124, 2026-12-08

SLOTHY rescheduled final arithmetic and the existing frame restores. The
post-indexed stack-pointer update remained after all fixed-offset restores.
The exact frame instructions and addresses were verified after scheduling.
The full allocated body passed the data-flow selfcheck.

The exact archive passed the native P-core suite with Apple Clang 21.0.0 and
LLD 21.1.1. The paired tests used `FEEDBACK=0`, two opposite reference
and link orders with 51 A/B/A rounds per order, and 32,768 calls per leg.
The direct comparison used [__18.opt.df4c01c74f1a2372.s](opt/__18.opt.df4c01c74f1a2372.s) with
SHA-256 `df4c01c74f1a2372bc31b82536669e0c79c03757938d5bda88c11d657e50592a`.

| Evidence | Exact artifact or result |
| --- | --- |
| Symbolic input | [__18.sym.s](sym/__18.sym.s), SHA-256 `eb5caedccb9fadd0909035dd4a8f9267f83b96ef3c111bc58ceb9cc45c1a4574` |
| Optimized assembly | [__18.opt.91f96124fe705de8.s](opt/__18.opt.91f96124fe705de8.s), SHA-256 `91f96124fe705de87330fe2310c6424be2f39f4b65053f8a52c6d25a6da13249` |
| Scheduling seed | [__18.opt.df4c01c74f1a2372.s](opt/__18.opt.df4c01c74f1a2372.s), SHA-256 `df4c01c74f1a2372bc31b82536669e0c79c03757938d5bda88c11d657e50592a` |
| SQIsign comparison image | SHA-256 `9d492e044e1201ff3035206b701c4b769ae205d11200366df4e903192dfeb1aa`, frozen baseline 199.698 cycles/call |
| Paired PMU cycles/call against the frozen SQIsign baseline | 191.861 |
| Independent replication | 191.812 cycles/call |
| Direct paired change | -0.113% and -0.166% |
| Research target | Strictly below 179.728 cycles/call, difference +12.133 |
| Native P-core correctness | 2,001,973 cases |
| Standalone P-core | 191.690 PMU cycles/call, 2,001,973 correctness cases |

The measured improvement qualifies under mutation criterion 4a. The research
still counts 1,000 distinct symbolic source attempts and two retained sources.


## Apple M4 P-core schedule 18 a2003253, 2026-12-08

The study combined disjoint windows from exact SLOTHY outputs with one shared
allocation. The full function passed the data-flow selfcheck, including its
five frame restores. The archive header records the fragment hashes, windows,
and permutation digest.

The exact archive passed the native P-core suite with Apple Clang 21.0.0 and
LLD 21.1.1. The paired tests used `FEEDBACK=0`, two opposite reference
and link orders with 51 A/B/A rounds per order, and 32,768 calls per leg.
The direct comparison used [__18.opt.91f96124fe705de8.s](opt/__18.opt.91f96124fe705de8.s) with
SHA-256 `91f96124fe705de87330fe2310c6424be2f39f4b65053f8a52c6d25a6da13249`.

| Evidence | Exact artifact or result |
| --- | --- |
| Symbolic input | [__18.sym.s](sym/__18.sym.s), SHA-256 `eb5caedccb9fadd0909035dd4a8f9267f83b96ef3c111bc58ceb9cc45c1a4574` |
| Optimized assembly | [__18.opt.a2003253a57b95bf.s](opt/__18.opt.a2003253a57b95bf.s), SHA-256 `a2003253a57b95bfed437010bff20b41f76a279433a028cf607fa3bfdf1b1dfb` |
| Scheduling seed | [__18.opt.df4c01c74f1a2372.s](opt/__18.opt.df4c01c74f1a2372.s), SHA-256 `df4c01c74f1a2372bc31b82536669e0c79c03757938d5bda88c11d657e50592a` |
| SQIsign comparison image | SHA-256 `9d492e044e1201ff3035206b701c4b769ae205d11200366df4e903192dfeb1aa`, frozen baseline 199.698 cycles/call |
| Paired PMU cycles/call against the frozen SQIsign baseline | 191.557 |
| Independent replication | 191.573 cycles/call |
| Direct paired change | -0.157% and -0.139% |
| Research target | Strictly below 179.728 cycles/call, difference +11.829 |
| Native P-core correctness | 2,001,973 cases |
| Standalone P-core | 191.070 PMU cycles/call, 2,001,973 correctness cases |

The measured improvement qualifies under mutation criterion 4a. The research
still counts 1,000 distinct symbolic source attempts and two retained sources.

The continuation ran 245 allocation, scheduling, and composition
configurations on existing symbolic inputs. It invoked SLOTHY's CP-SAT solver
1,915 times and ran 104 additional feasibility checks for solver hints. The
best mixed scalar and AdvSIMD split-product schedule in the short PMU screen
measured 214.042 cycles/call. The exact input-preparation and output windows
composed above were the fastest confirmed schedule. The requested research
target is unmet.

## Apple M4 P-core register-lifetime study, 2026-12-08

The schedule in [__18.opt.a2003253a57b95bf.s](opt/__18.opt.a2003253a57b95bf.s)
uses 26 or 27 of its 27 available general-purpose registers after 943 of
1,206 instruction positions, counted without the return. The study used
this register budget to test earlier row products, shorter product
lifetimes, imaginary input preparation, and verified combinations of
the resulting movements. It also tested scalar and AdvSIMD overlap on four
earlier symbolic sources. SLOTHY ran 192 CP-SAT solves for allocation and
fixed-order verification. The fastest of those four mixed sources in the
short PMU screen measured 225.900 cycles/call.

A candidate that moved two products around the last real row passed
2,001,973 correctness cases. It scored 191.339976, 191.501282, and
191.500170 cycles/call across three long comparisons against the frozen
SQIsign image. Its direct paired change relative to `a2003253a57b95bf`
ranged from −0.103% to +0.051%. This trial was rejected under mutation
criterion 4a and its generated assembly was removed.

The best confirmed research score is 191.55745845663856 cycles/call,
11.829458 cycles/call above the strict 179.728 target. The study counts
1,000 distinct symbolic source attempts and two retained symbolic sources.

## Apple M4 P-core schedule 18 01f1ddb2, 2026-12-08

SLOTHY optimized a window across the imaginary CIOS rows with separate
program positions and approximate issue cycles. The emitted change is
inside the window covering instructions 802 through 865 of the scheduling
seed. The full function passed the SLOTHY data-flow selfcheck and the
assembly audit.

The primary run and independent replication used `FEEDBACK=0`, two
opposite reference and link orders with 51 A/B/A rounds each, and 32,768
calls per leg. The native suite used Apple Clang 21.0.0 and LLD 21.1.1.

| Evidence | Exact artifact or result |
| --- | --- |
| Symbolic input | [__18.sym.s](sym/__18.sym.s), SHA-256 `eb5caedccb9fadd0909035dd4a8f9267f83b96ef3c111bc58ceb9cc45c1a4574` |
| Optimized assembly | [__18.opt.01f1ddb283b4008c.s](opt/__18.opt.01f1ddb283b4008c.s), SHA-256 `01f1ddb283b4008c28c49e3044c471df37792f7c07446221bb910e094cfccd09` |
| Scheduling seed and direct comparison | [__18.opt.a2003253a57b95bf.s](opt/__18.opt.a2003253a57b95bf.s), SHA-256 `a2003253a57b95bfed437010bff20b41f76a279433a028cf607fa3bfdf1b1dfb` |
| SQIsign comparison image | SHA-256 `9d492e044e1201ff3035206b701c4b769ae205d11200366df4e903192dfeb1aa`, frozen baseline 199.698 cycles/call |
| Paired PMU cycles/call against the frozen baseline | 191.35051375860522 |
| Independent replication | 191.3617751626661 cycles/call |
| Direct paired change | −0.089% and −0.035% in the primary run, −0.082% and −0.032% in the replication |
| Research target | Strictly below 179.728 cycles/call, difference +11.622514 |
| Native P-core correctness | 2,001,973 cases |
| Standalone P-core | 191.013 PMU cycles/call, 2,001,973 correctness cases, zero rejected PMU intervals |

The repeated direct gain qualifies this research archive under mutation
criterion 4a. The standalone runner used the exact assembly in an external
copy of `top/`.

The continuation used 92 SLOTHY solves and 56 separate checks of solver
hints. Carry-chain anchors and operand transfers matched 1,194 instruction
identities across the lazy and canonical scheduling seeds. Four reciprocal
transfer outputs passed the native short screen. The best transferred
schedule screened at 191.419 cycles/call. A subsequent composition scored
191.448 in the paired long test, with direct changes of −0.019% and
−0.001% against `01f1ddb283b4008c`. The composition was within measured
variation and its trial output was removed. The research totals 1,000
distinct symbolic attempts and two retained symbolic sources. The strict
179.728 cycles/call target is unmet.

## Apple M4 P-core operand scheduling 18 18426525, 2026-12-08

The scheduler used the repeated imaginary CIOS rows to advance eight `UMOV`
transfers by 10 to 12 instruction positions and start their first low
products earlier. SLOTHY reallocated instructions 686 through 1149 with
the existing register bindings at both boundaries. The complete function
passed the SLOTHY data-flow selfcheck and the assembly audit for 1,207
instructions including `ret`.

Each measurement used `FEEDBACK=0`, 32,768 calls per leg, and two panels of
51 A/B/A rounds with opposite reference and link orders. Apple Clang
21.0.0 and LLD 21.1.1 built the exact native image. The standalone test ran
the same assembly from a copy of `top/` outside the checkout.

| Evidence | Exact artifact or result |
| --- | --- |
| Symbolic input | [__18.sym.s](sym/__18.sym.s), SHA-256 `eb5caedccb9fadd0909035dd4a8f9267f83b96ef3c111bc58ceb9cc45c1a4574` |
| Optimized assembly | [__18.opt.18426525c42b43f2.s](opt/__18.opt.18426525c42b43f2.s), SHA-256 `18426525c42b43f272b36e12e231f716a52a581315dd3a4bd4200bfc42d6d623` |
| Scheduling seed and direct comparison | [__18.opt.01f1ddb283b4008c.s](opt/__18.opt.01f1ddb283b4008c.s), SHA-256 `01f1ddb283b4008c28c49e3044c471df37792f7c07446221bb910e094cfccd09` |
| SQIsign comparison image | SHA-256 `9d492e044e1201ff3035206b701c4b769ae205d11200366df4e903192dfeb1aa`, frozen baseline 199.698 cycles/call |
| Paired PMU cycles/call against the frozen baseline | 191.11910146726586 |
| Independent replications | 191.09167441656513 and 191.34881585719177 cycles/call |
| Direct paired change versus the seed | −0.065% to −0.243% over six panels |
| Research target | Strictly below 179.728 cycles/call, difference +11.39110146726586 |
| Native P-core correctness | 2,001,973 cases |
| Standalone P-core | 191.004517 PMU cycles/call, 2,001,973 cases, zero rejected PMU intervals |

The direct improvement reproduced in all six panels and qualifies under
mutation criterion 4a. The continuation used 202 SLOTHY scheduling solves
and 129 separate interval-coloring checks. Applying a uniform row schedule
to both components produced slower candidates. A release/deadline
relaxation of the data-flow graph requires at least 184 modeled cycles
with 504 scalar multiply instructions, three multiply issues per cycle,
and transfer latency capped at three cycles. The relaxation omits dispatch
and contention from other instructions. The study totals 1,000 distinct
symbolic attempts and two retained sources. The strict 179.728 cycles/call
target is unmet.

## Apple M4 P-core hybrid scheduling study 3 a66b4eba, 2026-12-08

A joint issue model found a 171-cycle timetable for the archived split-at-320
scalar/NEON arithmetic using the data-flow latencies and pooled issue
resources. This timetable omits the binding of live values to registers
and the ordering of instructions in the callable function. The joint
search with register live-range capacities returned `UNKNOWN` after its
65-second limit. SLOTHY fitted the modeled ranks in the two dense multiply
windows covering instructions 184 through 519 and 806 through 1093. The
complete 1,303-instruction function passed the data-flow selfcheck and audit.

The original and fitted hybrid schedules shared a native executable with
the frozen SQIsign control. Each measurement used two opposite reference and
link orders, 51 A/B/A rounds per order, and 32,768 independent calls per leg
with `FEEDBACK=0`. The standalone test used an external copy of `top/`.

| Evidence | Exact artifact or result |
| --- | --- |
| Symbolic input | [__3.sym.s](sym/__3.sym.s), SHA-256 `dc9922293b5295131f695e8aff19bbcb8bcb617c195dd85d26cfbbcfb9238c61` |
| Scheduling seed | [__3.opt.c41808fc068a0a12.s](opt/__3.opt.c41808fc068a0a12.s), SHA-256 `c41808fc068a0a12e0dd1770cd3fea64688c744d669c8730ea687ea72726c759` |
| Optimized assembly | [__3.opt.a66b4ebae9ec71e7.s](opt/__3.opt.a66b4ebae9ec71e7.s), SHA-256 `a66b4ebae9ec71e70df27d48ccff5891c2ea9a36295e8da67ef3bcb027dcacc9` |
| Frozen SQIsign image | SHA-256 `9d492e044e1201ff3035206b701c4b769ae205d11200366df4e903192dfeb1aa`, 199.698 cycles/call |
| Paired PMU cycles/call | 213.58435706631676, with the hybrid seed at 217.63893254522654 |
| Independent replication | 213.64511724784347, with the hybrid seed at 217.20563291334722 |
| Direct paired change versus the hybrid seed | −1.608% to −1.940% over four panels |
| Native and standalone P-core correctness | 2,001,973 cases in each run |
| Standalone P-core | 212.618744 PMU cycles/call, zero rejected intervals |

The repeated direct gain on the exact hybrid source qualifies under
mutation criterion 4a. The study used 327 SLOTHY scheduling solves,
294 separate register-coloring checks, and three joint issue solves.
The best overall paired result is 191.11910146726586 cycles/call from
[__18.opt.18426525c42b43f2.s](opt/__18.opt.18426525c42b43f2.s).
The study totals 1,000 distinct symbolic attempts and two retained new
symbolic sources. The strict 179.728 cycles/call target is unmet.

## Apple M4 P-core dispatch and triangular-square replay, 2026-12-08

Separating program dispatch from operation issue kept the 183-cycle
warm start in the full split-at-320 hybrid model. The imaginary-half
model improved from 105 to 95 cycles. SLOTHY lowered four variants
from the dispatch search and six more from windows modeled within the
whole instruction stream. All ten passed the assembly audit and native
correctness screening. The scalar closing-window candidate passed
2,001,973 native cases. Its paired result differed from the incumbent
by +0.0052% and −0.0220% in the two link and reference orders.

The historical three-square trial `t015` previously failed register
allocation in source order. Its exact bytes were regenerated by the
existing `signed-triangular` recipe with zero pre-doubled pairs and
verified against SHA-256
`7c8bbbf2e545d6b4246f39725911317684d32205d3be6a5373495dbeb0b5e717`.
In the original order, 176 instruction boundaries exceeded the
32-register NEON bank and the peak was 34 values. Prescribed orders
found by moving dependency-ready instructions let SLOTHY allocate
the same instruction graph without computational spills. Its two
outputs each contained 1,375 instructions including the return and
passed the SLOTHY selfcheck and native assembly audit.

| Evidence | Result |
| --- | --- |
| Fastest replayed schedule | SHA-256 `178932bc7543a155cd408cbdbfebc6cfde23488cf0fcfbf07040529dffc40e3d` |
| Paired PMU cycles/call | 210.858705427931, with [the split-at-320 hybrid](opt/__3.opt.a66b4ebae9ec71e7.s) at 213.863765681872 |
| Independent comparison with scalar seed | 211.318234466665, with the scalar seed at 191.653855700696 |
| Direct paired change versus the split-at-320 hybrid | −1.4624% and −1.3478% |
| Native correctness for each replayed schedule | 2,001,973 cases |
| Frozen SQIsign image | SHA-256 `9d492e044e1201ff3035206b701c4b769ae205d11200366df4e903192dfeb1aa`, 199.698 cycles/call |

Both comparisons used `FEEDBACK=0`, 32,768 calls per leg, and two
opposite link and reference orders of 51 A/B/A rounds each. A follow-up
reordered the dense multiply and closing windows. Both outputs passed
2,001,973 native tests. The closing-window variant ranged from 0.2189%
faster to 0.4099% slower than the replayed schedule across the two panels.
The relaxed operation-issue model reached 201 cycles with a lower bound
of 200 cycles under the selected timing and resource assumptions.
The replay and window trials were evaluated in temporary storage and
cleaned up after measurement.

This continuation used 28 SLOTHY solver invocations, 20 separate
register-coloring checks, 12 instruction-timing model solves, and two
bounded live-range repair solves. The fastest qualified result is
191.11910146726586 cycles/call from
[__18.opt.18426525c42b43f2.s](opt/__18.opt.18426525c42b43f2.s).
The study totals 1,000 distinct symbolic attempts and two retained
new symbolic sources. The strict 179.728 cycles/call target is unmet.

## Apple M4 P-core stream scheduling 18 65c54e05, 2026-12-08

Partitioning the instruction graph by whether an operation writes a
SIMD register produced a new legal merge of the existing scalar
CIOS schedule. The merge changed 47 instruction positions and
preserved the order of the flag-defining groups and the callee-save
restores. SLOTHY allocated the resulting order without computational
spills and passed its data-flow selfcheck. The complete 1,207-instruction
function passed the assembly audit and native correctness suite.

| Evidence | Exact artifact or result |
| --- | --- |
| Symbolic input | [__18.sym.s](sym/__18.sym.s), SHA-256 `eb5caedccb9fadd0909035dd4a8f9267f83b96ef3c111bc58ceb9cc45c1a4574` |
| Scheduling seed | [__18.opt.18426525c42b43f2.s](opt/__18.opt.18426525c42b43f2.s), SHA-256 `18426525c42b43f272b36e12e231f716a52a581315dd3a4bd4200bfc42d6d623` |
| Optimized assembly | [__18.opt.65c54e05f2793cdb.s](opt/__18.opt.65c54e05f2793cdb.s), SHA-256 `65c54e05f2793cdbe921ab98a43462b95dcb3c38cf9c291c72d65f03d6567dd0` |
| Frozen SQIsign image | SHA-256 `9d492e044e1201ff3035206b701c4b769ae205d11200366df4e903192dfeb1aa`, 199.698 cycles/call |
| Paired PMU cycles/call | 190.937344186052, with the scheduling seed at 191.177316755443 |
| Independent comparisons | 190.954609433618 and 191.009734335713 cycles/call |
| Direct paired change versus the seed | −0.0871% to −0.1342% across six focused panels |
| Native and standalone P-core correctness | 2,001,973 cases per run |
| Standalone P-core | 190.865875 PMU cycles/call |
| Research target | Strictly below 179.728 cycles/call. Difference +11.209344186052 |

Each comparison used `FEEDBACK=0`, 32,768 calls per leg, and two panels
of 51 A/B/A rounds with opposite reference and link orders. The standalone
run built the exact same archive from a copy of `top/` outside the checkout.
The repeated gain in focused comparisons qualifies under mutation criterion 4a.

The continuation produced 16 schedules with 16 separate register-coloring
checks. A temporary alias audit accepted moving stores across loads at
disjoint byte ranges under the exact-alias contract. Its overlapping
negative fixture was rejected. The scalar trial that exercised this
reordering matched the previous scalar schedule within measurement
variation. A separate P-core throughput probe measured 0.333380 cycles
per multiply for adjacent low and high products and 0.333369 cycles per
multiply when the two product streams were separated.

The study totals 1,000 distinct symbolic attempts and two
retained new symbolic sources. The strict 179.728 cycles/call target is unmet.

## Apple M4 P-core callee-save scheduling, 2026-12-08

SLOTHY produced nine fixed-register schedules and eight schedules with
reallocated registers from the existing `__18` and `__3` sources. The
search interleaved input loads and arithmetic with the original ABI frame
operations. All 17 schedules passed the assembly audit and 6,069 native
screening cases. The scalar schedules all lost to
[the incumbent](opt/__18.opt.65c54e05f2793cdb.s). The most promising
fixed-register hybrid schedule and both reallocated hybrid finalists changed
sign across the two long PMU panels when compared with their own seed. Both
reallocated finalists passed the full 2,001,973-case native suite.

A diagnostic moved callee-save preservation out of the per-call loop.
Two image orders and two bracket orders showed a median reduction of
1.249 to 1.374 P-core cycles per call when the ten frame instructions
were removed from the incumbent. The arithmetic instruction bytes were
identical, and the isolated diagnostic matched the full kernel on 256
inputs with disjoint and exactly aliased buffers. Qualification uses
the complete callable archive and its ABI frame.

The best qualified score is 190.937344186052 cycles/call, which is
11.209344186052 cycles/call above the strict 179.728 target. This
continuation added 17 SLOTHY runs and eight separate allocation solves.
The study totals 1,000 distinct symbolic attempts and two retained new
symbolic sources.

## Apple M4 P-core CIOS carry-chain scheduling, 2026-12-08

The [scalar seed](opt/__18.opt.65c54e05f2793cdb.s) has 504 scalar
multiply instructions and 44 GPR/NEON transfers. An independent P-core
probe measured a ten-cycle FMOV/UMOV round trip. Adding a multiply and an
XOR to the chain took about fourteen cycles in either multiplicand
position, for both MUL and UMULH.

The dependency graph contains 67 NZCV chains. Reversing the two entry
chains for the coefficient sum and difference requires at least 35 live
GPR values at a forced cut, including the output pointer. The same count
applies when both of the first two imaginary carry chains precede the
last real carry chain in the seam window. The ordinary GPR pool has 28
registers including the output pointer.

An optimistic single-invocation model constrained only by dependency
latencies and three scalar multiply starts per cycle gives horizons of
188, 184, and 178 cycles when each transfer takes five, three, and zero
cycles. These horizons describe the model. PMU qualification measures
the full callable in the repeated independent-call workload.

The best qualified score remains 190.937344186052 cycles/call against the
frozen SQIsign image. The strict 179.728 target is unmet by
11.209344186052 cycles/call. The study totals 1,000 distinct symbolic
attempts and two retained new symbolic sources.

The 19 ordering solves produced no callable lazy variant. Enlarging
the pool by borrowing the link register also yielded no callable
candidate. The solver proved infeasibility for the 585–706 one-chain
window with the enlarged pool. Two wider searches reached their time
limits without a feasible witness.

## Apple M4 P-core dependency-ordered hybrid schedules, 2026-12-08

The search partitioned existing instruction graphs by output coefficient
and by register bank. At each merge point it checked live GPR and NEON
counts and preserved complete NZCV chains, exact ABI bindings, and the
load-before-store contract. Sixteen ordering configurations produced
twelve callables that passed SLOTHY's selfcheck,
the assembly audit, and 6,069 native screening cases. The retained
variants passed 2,001,973 native cases for each exact archive, including
in-place aliasing and callee-saved registers.

| Evidence | Split-at-320 hybrid | Alternate native middle |
| --- | --- | --- |
| Symbolic input | [__3.sym.s](sym/__3.sym.s) | [__15.sym.s](sym/__15.sym.s) |
| Source SHA-256 | `dc9922293b5295131f695e8aff19bbcb8bcb617c195dd85d26cfbbcfb9238c61` | `f6420020fe170afeb14b3e72cdcf4c4fa82b4d8ae0a9da9eb7078883daa5ea81` |
| Same-source comparison | [__3.opt.a66b4ebae9ec71e7.s](opt/__3.opt.a66b4ebae9ec71e7.s) | [__15.opt.86d2128dac9ac810.s](opt/__15.opt.86d2128dac9ac810.s) |
| Optimized assembly | [__3.opt.72e2701c88db0ecb.s](opt/__3.opt.72e2701c88db0ecb.s) | [__15.opt.71f7a998b837864c.s](opt/__15.opt.71f7a998b837864c.s) |
| Archive SHA-256 | `72e2701c88db0ecba4658258720e0297608da0a358afe2186d091281aff0cb3b` | `71f7a998b837864cda7edbce851e87a8028970a2672f827d06083c2d88780268` |
| Focused paired cycles/call | 212.375443954835 | 215.445682476990 |
| Independent paired comparison | 212.537569433696 | 216.422595224001 |
| Standalone cycles/call | 211.940674 | 215.562805 |

The paired comparisons used the frozen SQIsign control, `FEEDBACK=0`,
and two opposite reference and link orders of 51 A/B/A rounds with
32,768 calls per leg. Each exact archive improved on its same-source
comparison in both orders of both runs and qualifies under criterion 4a.
The standalone runs used external copies of `top/` and checked the
same archive hashes.

The scalar research record is 190.937344186052 cycles/call. The strict
179.728 cycles/call target is unmet by 11.209344186052. This continuation
used existing symbolic sources, with 1,000 distinct attempts and two
retained symbolic additions in the study. A fresh focused comparison of
the scalar archive against SQIsign measured 190.977997235846 cycles/call.

The historical `t019` source was regenerated at its recorded SHA-256
`fc0d2456749b1dc86183cebbcaf10ecf19128bd8aff3e0f6d5db7b8e5f8254ae`.
Its original instruction order requires up to 27 live GPRs, including
the output pointer, and 26 NEON registers. Saving the incoming link in
caller-saved `v31.d[0]` allowed the allocator to use `x30` without
computational spills. The temporary archive with SHA-256
`98a7d8a351bfa83d4ba462cacb91952bf00758e45adfc2a7ef8dfd12f17ef071`
passed SLOTHY's selfcheck, the assembly audit, and 2,001,973 native
cases. It measured 247.815666460792 paired cycles/call against
241.241552008116 for its [parent source's archive](opt/__6.opt.4a753eb353a88c9c.s)
in the same comparison. Its generated files were removed.

## Apple M4 P-core mixed execution and coefficient interleaving, 2026-12-08

A P-core probe with eleven scalar products and eleven carry instructions
whose inputs were independent of the products measured 3.702 to 3.712
cycles per group. The stock model
charges at least 4.125 cycles to the same integer resource mix. Widening NEON
accumulates measured 0.288 to 0.290 cycles per instruction across independent
accumulators and 3.000 cycles on a single accumulator dependency chain.
The scheduling trials used these observations to rank ready instructions
while preserving the data-flow, ABI frame, and load-before-store constraints.

The selected schedule moved 76 positions in the arithmetic body and moved
any one instruction by at most 10 positions. SLOTHY verified the complete
body on FCL and the output passed the assembly audit. Native measurements
used the frozen SQIsign image, `FEEDBACK=0`, 32,768 calls per leg, and two
panels of 51 A/B/A rounds with opposite reference and link orders.

| Evidence | Exact artifact or result |
| --- | --- |
| Existing symbolic source | [`__3.sym.s`](sym/__3.sym.s), SHA-256 `dc9922293b5295131f695e8aff19bbcb8bcb617c195dd85d26cfbbcfb9238c61` |
| Optimized assembly | [`__3.opt.8e8ee5b32dedaee3.s`](opt/__3.opt.8e8ee5b32dedaee3.s), SHA-256 `8e8ee5b32dedaee31c12c7aa08b102ed053cf914e21a5e161ca666253c38628c` |
| Same-source comparison | [`__3.opt.72e2701c88db0ecb.s`](opt/__3.opt.72e2701c88db0ecb.s), SHA-256 `72e2701c88db0ecba4658258720e0297608da0a358afe2186d091281aff0cb3b` |
| Frozen SQIsign image | SHA-256 `9d492e044e1201ff3035206b701c4b769ae205d11200366df4e903192dfeb1aa`, 199.698 cycles/call |
| Focused paired PMU cycles/call | 209.815041476315, with the existing schedule at 211.880449729893 |
| Independent paired replication | 209.928821641602, with the existing schedule at 211.768926062577 |
| Direct change across both sets of opposite orders | −0.798% to −1.041% |
| Native and separately packaged P-core correctness | 2,001,973 cases per run |
| Standalone P-core PMU | 209.610748 cycles/call with zero rejected intervals |

The repeated direct improvement qualifies under mutation criterion 4a.
Separate coefficient diagnostics matched the respective complete archives
for 4,096 inputs in both separate and exact-alias calls. With a common
independent-call driver, the split hybrid measured about 117.3 cycles for
the real coefficient and 98.2 for the imaginary coefficient. The scalar
archive measured about 102.5 and 100.5 cycles in the corresponding
diagnostics. A register-feasible merge retaining each coefficient's
instruction order showed that the scalar could admit only 22 imaginary
instructions by the midpoint of its real stream, even with one additional
abstract GPR. These are coefficient diagnostics and a fixed-order register
model.

This continuation used 23 whole-body SLOTHY replay invocations and two
standard window-driver runs. Twenty-two schedules passed native screening.
The fastest qualified archive is
[`__18.opt.65c54e05f2793cdb.s`](opt/__18.opt.65c54e05f2793cdb.s) at
190.937344186052 cycles/call, 11.209344186052 above the strict 179.728
target. The study totals 1,000 distinct symbolic attempts and two retained
new symbolic sources.

## Apple M4 P-core operand slack and historical hybrid replays, 2026-12-08

Six dependent XORs after a single `UMOV` raised observed call time by
3.65, 2.25 and 2.05 cycles at the first three real coefficient transfers.
The median response over all 22 transfers was 0.69 cycles. The control
inserted the same XOR sequence on the return address and restored its
value. Each diagnostic matched the incumbent on 1,024 separate and
exact-alias calls. SLOTHY trials used these observations to select
windows. The early link restore variants passed the native screen and
were slower than the scalar incumbent.

The earlier mixed coefficient wave left trial identifiers and generator
snapshots. Four recipes were reconstructed from those snapshots for each
output contract using the documented donor hashes. Native tests verified
that `FMOV D, X` copies the lower lane and clears the upper lane. A
temporary SLOTHY parser callback used this behavior to eliminate the
false region live-ins in the recovered recipes. All eight passed
source-order allocation, window scheduling, the assembly audit and
native correctness screening.

The fastest lazy replay used the historical
`669-ulazy2p-hybrid669-real-old-mul-head-early-lanes-register-prefix`
recipe. Its regenerated source SHA-256 is
`1192da35b8cde377ef4365d3edd564aba9ccbf3345a76b9d51fc8939d07dcf40`.
The temporary optimized image had SHA-256
`70ebe2893f7c00760a50a0c82a6ac308c812192bcd00b1780b93f0e95392dc6b`
and screened at 214.581702325389 paired cycles/call. Both screening
panels placed it more than 10% behind the scalar in the same comparison.
The screen used `FEEDBACK=0`, 25 A/B/A rounds per order and 16,384
calls per leg. The temporary archives were removed.

Three more SLOTHY window runs replayed previously counted two-row
Montgomery recipes reconstructed from the original generator snapshot
and parameter records. The resulting images passed the assembly audit
and 6,069 native correctness cases each. They screened between
260.455807710825 and 279.812523643172 paired cycles/call using the same
frozen control and independent-call protocol. The fastest used
`fused-two-rows-b7-t21-shift-register`. Its regenerated source SHA-256
is `1de553103c390afa0b71f91e4fcd6bc52c74f59d00b130b1e4ff94095bbb3491`
and its temporary image SHA-256 is
`3b4fb9ae97a96dfbba92f6938072e0fef7dc8d5d57cd9de425124feecac1dbda`.
That image has 1,646 instructions and took 36.15–37.05% more cycles than
the scalar incumbent in the same two panels. The temporary images were
removed after screening.

## Apple M4 P-core split-at-352 and repeated-call scheduling, 2026-12-08

Six previously counted split-at-352 recipes were reconstructed from
the original generator and staged parameter list. The first six solves
exposed a missing M4 timing entry for shifted `ADDS`. A P-core probe
measured 0.502 cycles/instruction across independent shifted operations,
1.000 cycles through the unshifted source, and 2.007 through the shifted
source. The six reruns used those measurements in a private timing
model. Three completed and passed the audit and 6,069 native cases
each. The remaining three exhausted the source-order GPR pool.

The fastest temporary image was
`split352-nested-nested-rows-x1-common-parallel-r1`, with regenerated
source SHA-256 `46e353d24a556147f6a1a5951db1fc4f8d2425a070dfc7dfedd4bfbeb2a9895e`
and image SHA-256 `b00908b165c1f66fef4c672e5929444f670dce99dc78cd3cd3e4d377050e8d91`.
It screened at 347.804236827396 paired cycles/call. The two panels showed
84.80% and 84.91% more cycles than the scalar seed. Scalar products fell
from 504 to 316, GPR/NEON transfers rose from 44 to 407, and the complete
function grew from 1,207 to 1,769 instructions.

Seven further SLOTHY replays used unchanged scalar source bytes. The
ordering search modeled three independent invocations with two
bounded instruction windows. Two permissive memory orders failed the
existing assembly audit. Both strict full-body orders and both
register-locked entry and tail replays passed the audit and native
screening. The strict seam replay had no register allocation with the
original boundary bindings. The best strict full-body schedule
screened at 193.431607084324 cycles/call, and the best bounded replay
screened at 191.801740335173 cycles/call.

All screening used two opposite reference and link orders, 25 A/B/A
rounds and 16,384 independent calls per leg. The incumbent passed
2,001,973 native cases and repeated at 190.924802967887 cycles/call
in the baseline-only 51-round paired comparison. The qualified
research record remains 190.937344186052 cycles/call. The totals are
1,000 distinct symbolic attempts and two retained new sources.

## Apple M4 P-core fused high-product replay, 2026-12-08

Six previously counted recipes fuse the high resident product with
the sparse Montgomery correction in widening NEON lanes. The original
recipes write the fixed constant operand as `x2` in a `DUP .4S`
instruction. A private SLOTHY parser selects the required `w2`
encoding while preserving the register binding and all symbolic input
bytes. The concrete 32-bit and 64-bit duplicate forms each passed
4,096 native operand cases. The shifted-`ADDS` timing calibration
from the split-at-352 study was reused.

Three carry-through recipes passed SLOTHY source-order allocation,
assembly audit and 6,069 native correctness cases. The three
precombined recipes failed allocation in source order, including
retries without the linear-scan witness. The fastest source-order
image used `joint-top-pairs-carry-through-imag-f1p1` with regenerated
source SHA-256
`41910fd07af3638f9a6201260ed963834c39d622297512ae9e49b94d06ccf4bd`
and temporary allocation SHA-256
`6e227e92b61e54cf917a61795a07fd1e3e3be4b8dc4ac223939580bd24757f35`.
It screened at 202.290068938282 paired cycles/call.

Two overlapping-window passes successfully rescheduled the recipes
that fuse both coefficients. Their exact outputs passed the audit
and 6,069 native cases each. Both had 440 scalar multiply instructions,
113 scalar/vector transfers, and 1,241 instructions in the complete
callable. The faster output, SHA-256
`1eda7f1c259897513c7c7b34b61d8e6aeaec1863cab8d8dcbe5822e8280b2d88`,
screened at 203.365851505459 cycles/call. Both orders placed it more
than 6.5% behind the scalar incumbent.

The relaxed SLOTHY-region model with five-cycle transfers and three
scalar multiply issues per cycle requires horizons of 167 and 169
cycles for the two fused-coefficient allocations, and 179 for the
imaginary-only allocation. The scalar region requires 186 under the
same assumptions. These are dependency and scalar-multiplier horizons.
They omit the wrapper, front-end limits and contention from the other
execution units. Native timing includes the complete callable.

The imaginary-only recipe also completed suffix-only and backwards
full-region scheduling. The latter validated ten timed-out windows
in their input order and passed the full SLOTHY data-flow selfcheck.
Both exact images passed the assembly audit and 6,069 native cases.
The backwards image has SHA-256
`79f6d6c556c89986b445729eea0df84ec3bdd721de21e5a4491e20409e039f17`
and screened at 200.898131104212 cycles/call. In the same comparison
the suffix image scored 201.873006175497 and the source-order
allocation scored 202.278228982643. The backwards image took 0.585%
and 0.779% fewer cycles than its own allocation in the two orders.
It took 5.318% and 5.413% more cycles than the scalar incumbent.

Screening used the frozen SQIsign image, `FEEDBACK=0`, 25 A/B/A
rounds per order and 16,384 calls per leg. The historical replay
images were temporary. The best qualified score is 190.937344186052
cycles/call, 11.209344186052 above the strict target. The study
totals 1,000 distinct symbolic attempts and two retained new sources.

## Apple M4 P-core allocation of precombined high products, 2026-12-08

The three previously counted precombined recipes reached a complete
allocation by scheduling each high-half `LSR` after the flagged
low-word merge. The final read of the upper partial product can
then share a physical register with the extracted high half. The
both-coefficient recipe reduced its peak from 28 to 27 GPR values.
The real-only recipe reduced its peak from 29 to 28. The
imaginary-only recipe fit in 28 under the selected order.

The allocator solved the register intervals for each order and SLOTHY
verified the complete program against the original symbolic input.
The private encoder rendered register `CMN` as `ADDS xzr`. Apple
Clang assembled both spellings to identical bytes in four register
combinations. The three allocations and three subsequent window
schedules passed the shared assembly audit and 6,069 native cases each.
The window passes kept validated input order in 3, 13, and 19 windows
that reached their solver time limits.

The fastest output replayed
`joint-top-pairs-precombine-real-f0p0`, source SHA-256
`86a75e6e0f1f91cd91ab0531c4cf531d737e87520f65714adf5308f9fad501f3`.
Its exact temporary image SHA-256 was
`f3d8b0fc3dda1dfe28a05e2de87a81bf43e6d0126486cd1de1ef50998b2bfbb6`.
The image measured 200.054152542263 paired cycles/call compared with
201.624858632937 for its own allocation in the same executable.
The respective direct cycle reductions were 0.872% and 0.686% for
the two orders. The retimed image took 4.146% and 4.813% more cycles
than the scalar incumbent in the same panels.

The screen used the frozen SQIsign image, `FEEDBACK=0`, 25 A/B/A
rounds per order and 16,384 calls per leg. The best qualified score
is 190.937344186052 cycles/call. The study totals 1,000 distinct
symbolic attempts and two retained new sources.

## Apple M4 P-core early quotient and grouped reduction replays, 2026-12-08

Five previously counted recipes from waves 40, 53, and 57 were rebuilt
from their original generator snapshots and parameters. SLOTHY ran five
overlapping-window passes and 17 whole-body ordering replays on
FCL_colossus. All 21 emitted archives passed the assembly audit and
6,069 native cases each. The whole-body search modeled three independent
calls and preserved the field-access order and ABI frame.

The fastest replay used `cios-next-head-head-shifts-pairs-h1f1-cios`.
The rebuilt symbolic source has SHA-256
`d8333baf811b08db118904c1ba38025f528da339baa8e2cba4d7d5576043a0e2`.
The retimed archive has SHA-256
`c89f80ce75998d8128c5c0f9689b71907d049da0baddc7b9a03b257a8fd7a331`.
Its initial window schedule has SHA-256
`62935573bb095459a815049e46e4aad5cd77071fae4c7e400d54fdf005d88847`.
Both archives passed 2,001,973 native correctness cases each.

| Focused P-core long test | Paired cycles/call |
| --- | ---: |
| Retimed early quotient | 196.661850592352 |
| Initial schedule of the same source | 200.486641333187 |
| Scalar research incumbent in the same panel pair | 190.899652189476 |

The retiming reduced cycles by 1.906% and 1.910% in the two reference
orders. It took 3.013% and 3.024% more cycles than the scalar incumbent.
The long test used the frozen SQIsign image, `FEEDBACK=0`, two panels of
51 A/B/A rounds and 32,768 calls per leg.

Splitting the ten predictive `MADD` instructions into multiply and
accumulate stages reduced that recipe's dependency horizon from 127 to
97 cycles. The relaxed horizon with three scalar multiply starts per cycle
stayed at 190 cycles. This model measures a single arithmetic body with
five-cycle transfers. The complete predictive archive screened at
202.677544096597 cycles/call after retiming.

The best grouped reduction replay used
`large-group669-7-6-vector-pairs-late-register`, source SHA-256
`2742b15fc7db993cf132daa32c3a83d1d30a011efe9b4fe7ef19c3ac6d4e81eb`.
It reduced scalar multiply instructions from 504 to 482 and increased
scalar/vector transfers from 44 to 164. Its relaxed horizon was 183
cycles. The retimed temporary archive, SHA-256
`d2e48122be25b0ea602d8293733abf308dc95993694409f060df36727479153e`,
screened at 217.282973287630 cycles/call over 25 A/B/A rounds per order
and 16,384 calls per leg.

The replay archives were temporary. The best qualified score remains
190.937344186052 cycles/call, 11.209344186052 above the strict target.
The study totals 1,000 distinct symbolic attempts and two retained
new symbolic sources.

## Apple M4 P-core scoped half-product replays, 2026-12-08

Four shared-diagonal and four independently scoped half-product recipes
were reconstructed from waves 48 and 50. The private allocation driver
tracked the physical GPR and NEON values crossing each scope boundary.
The last real-product scope of the scoped recipes had seven available
NEON temporaries and two boundaries with eight live values. Bounded
CP-SAT reorders of 42 instructions fit the original computations in
the available register domains.

The first shared-diagonal allocations saved the incoming link at the
last region. Their native tests crashed. With the save before the first
region and its restore immediately before the only return, all eight
final allocations passed the return-address check, the shared assembly
audit and 6,069 native cases each.

The fastest scoped recipe was
`scoped669-334-columns-columns-nested-rows-separate-h1g3f1`, source
SHA-256 `13418f815846656361d2f0285b3f5b072961d4bd96c032324874718555f897f8`.
The temporary allocation has SHA-256
`1ae64dc190859ff78b4d7ff27b1bc0af6de731b5a11525f70c1ba7ea8fb9bb26`.
It screened at 322.231265393255 paired cycles/call. The fastest
shared-diagonal allocation screened at 343.158485373147 cycles/call.

The scoped callable used 392 scalar multiply instructions, 350
scalar/vector transfers including the saved link, and 1,680 instructions
in total. Its input and both outputs remained within the established
contract. Measurements used the frozen SQIsign image, `FEEDBACK=0`,
25 A/B/A rounds in each reference and link order and 16,384 calls per leg.

## Apple M4 P-core full-body schedules of fused high products, 2026-12-08

Three previously counted wave 59 recipes were rebuilt and run through
source-order or paired-merge allocation and backward window passes.
Two both-coefficient recipes also went through eight complete
SLOTHY order replays using a model of three independent calls. All
14 resulting archives passed the return-address check, the shared audit
and 6,069 native cases each.

The fastest complete result used the allocated implementation of
`joint-top-pairs-precombine-real-f0p0`. Its rebuilt source SHA-256 is
`86a75e6e0f1f91cd91ab0531c4cf531d737e87520f65714adf5308f9fad501f3`
and its allocation SHA-256 is
`5b39d5ebfde7087aa9eec0ff301051dd0c26e6ff7d3ff452701e28264586edb1`.

The fastest whole-body reorder used
`joint-top-pairs-carry-through-both-f1p0`, rebuilt source SHA-256
`bd9bfe9e5a9e63fa9c1659e3c9dd1e8caa44d90da0e1339f546d3a38e7c87f7d`.
The reordered archive has SHA-256
`9fce4e96a457a9da1cd7e482baef434b4266e5c5dc6beaae858d03d32507f534`
and the initial allocation has SHA-256
`923b3b873c79c256c326f6c0bc7605520a5d4a186c08bdd2bf48e5c604dd5a08`.
All three archives passed 2,001,973 native cases each.

| Focused P-core long test | Paired cycles/call |
| --- | ---: |
| Real-only precombine allocation | 200.061693585235 |
| Retimed carry-through for both coefficients | 201.764703992961 |
| Initial carry-through allocation | 204.380511689151 |
| Scalar research incumbent in the same panel pair | 190.949814200000 |

The retiming reduced cycles by 1.328% and 1.232% in the two reference
orders. The 440-multiply graph had a 169-cycle horizon in the relaxed
dependency and three-slot multiply model with five-cycle transfers.
The long test measured the complete callable with the frozen SQIsign
image, `FEEDBACK=0`, 51 A/B/A rounds per order and 32,768 calls per leg.

The fold and fused-product experiments used 42 SLOTHY driver runs and
whole-body replays, including failed and interrupted runs. Temporary
archives were removed. The best qualified score remains
190.937344186052 cycles/call, 11.209344186052 above the strict target.
The study totals 1,000 distinct symbolic attempts and two retained
new symbolic sources.

## Apple M4 P-core overlap between arithmetic rows, 2026-12-08

The retained scalar source and twelve previously counted wave 59 sources
were replayed without changing their symbolic instructions. Two initial
ordering profiles failed register allocation for all thirteen sources.
Reordering only when exact operand live intervals fit the available
register domains produced twelve wide allocations. Their median row
entry moved forward by 34 instruction positions. The compact profile
also produced an allocation of the retained scalar source.

The fastest replay used `joint-top-lanes-precombine-real-f1p0`,
source SHA-256
`9f75525df698f1cd8d1f46e94c152b6618fe772a8679bfed5a2dcbea62bd1f79`.
Its initial allocation has SHA-256
`65c06486aad426d0640bc343b3beb212c7089f52cb8222841716d61b2961339e`.
The fixed-register 65-instruction window pass produced SHA-256
`fe4caabe837240f6baa705486bb91fcc7fa5abfe9f3975126830f2cd6fcca290`.
Both passed the return-address check, assembly audit and 2,001,973
native cases each.

| Focused P-core long test | Paired cycles/call |
| --- | ---: |
| Window schedule of the fused products | 197.559549179035 |
| Allocation of the same source | 198.488100016795 |
| Scalar research incumbent in the same panel pair | 191.541119429134 |

The frozen SQIsign comparison used `FEEDBACK=0`, 51 A/B/A groups in
each reference and link order, and 32,768 calls per leg. The two panel
orders accepted all measured intervals. The replay used 42 additional
SLOTHY driver runs and its images were temporary. The research record
is 190.937344186052 cycles/call, 11.209344186052 above the strict target.
The study totals 1,000 distinct symbolic attempts and two retained
new symbolic sources.

## Apple M4 P-core scalar reuse across NEON copies, 2026-12-08

The native PMU probe measured about 0.33344 cycles per scalar multiply
for independent `MUL` and `UMULH` streams. Putting both results of a
product next to one another changed paired throughput by about 0.001%,
including in the opposite order and with commuted operands.

The allocator traced 64-bit lane values in one scalar and three
hybrid archives. It removed a lane read only after finding the same
value in a scalar definition, extending that value's live interval
and checking the resulting graph. SLOTHY selfchecked the fixed order
and the epilogue starting at the post-index stack restore was preserved.
The model based on the size of the GPR pool bounded the scalar
replay at one eligible coalesced read with `x30`
available, and at zero with the ordinary pool. The fastest hybrid
source had 16 opportunities and room for at most five in this order.
The allocator coalesced three.

| Focused P-core long test | Paired cycles/call |
| --- | ---: |
| Split-at-320 hybrid with three reads coalesced | 208.989764092840 |
| [Unmodified hybrid allocation](opt/__3.opt.8e8ee5b32dedaee3.s) in the same panels | 210.562424763197 |
| Scalar replay with one NEON round trip coalesced | 191.511752211538 |
| [Scalar incumbent](opt/__18.opt.65c54e05f2793cdb.s) in the same scalar panels | 190.922035185499 |

The temporary hybrid allocation has SHA-256
`257a109dc6b87b3ea7bf6ebb3900fecf63a33db6366a09a68b9236e7fae48810`.
The scalar replay used `v31.d[0]` to preserve the return address, and
its temporary SHA-256 is
`87e24e176ce71e9367bd47802d27d7a8bfde5397f1cfed321b5408a6214e8d4f`.
The prefix schedules `6f4aed8eaa309cd0` and `a077ba4b5f863e29`
took 191.730055563438 and 191.916020480414 cycles/call, respectively.
All reported images passed the assembly
audit and 2,001,973 native cases each. Long tests used the frozen
SQIsign control, `FEEDBACK=0`, 51 accepted A/B/A groups in both
reference and link orders and 32,768 calls per leg.

The study used 15 additional allocation and scheduling driver
invocations, including the initial parsing failures, and five
capacity solves. The replay images were temporary. The research
record is 190.937344186052 cycles/call, 11.209344186052 above the
strict target, from 1,000 distinct symbolic attempts and two
retained new symbolic sources.

## Apple M4 P-core replay of grouped and deferred products, 2026-12-08

The replay reconstructed 268 previously counted lazy-output sources
and 165 canonical-output sources. Each distinct body was ranked by
dependency latency, three-start scalar multiply capacity, and the
live register counts. Twelve lazy-output sources passed fixed-order
allocation, assembly audit, and 6,069 native cases each.

The two timing profiles used identical selfchecked allocations for
each source and 70-instruction windows. The alternate timing model
allowed four carry operations to issue independently of the three
scalar multiply starts. Screening favored that model in both panel
orders for three of twelve sources. The median ratio was 0.005% higher
in cycles than the standard model. The `deferred-top-3-2-limbs-l0`
source combined 374 scalar multiplies with 161 GPR/NEON transfers and
1,657 instructions. Its source-order allocation screened at
230.894077464101 cycles/call. Its 142-cycle ranking horizon
covered only dependencies and scalar multiply capacity.

The best replay of the scalar incumbent fixed the existing register
bindings and used 94-instruction windows. Initial lazy-output window
runs failed the input-before-output audit. Both corrected runs
preserved field-slot dependencies and enforced input loads before
stores. The best corrected image has SHA-256
`039c404df55e70bd1241f3261277156ab5c8c142021ddced71ceb35af5170e5d`
and measured 193.998415228837 cycles/call against 191.713519720164
for the incumbent in the same panels.

The 440-multiply `joint-top-lanes-carry-through-both-f0p1` replay used
a whole-body order guided by issue capacity and exact register
lifetimes. It measured 203.132586757008 cycles/call before the
window pass and 203.821446201356 afterwards. The timed replay has
SHA-256 `33ab1a3cd18dd509444f6f79bb33d7575a979204bdb492afb488e14105922d33`.
The reported long-test images passed the assembly audit and
2,001,973 native cases each. Long tests used the frozen SQIsign
image with `FEEDBACK=0`, two opposite reference and link orders,
51 accepted A/B/A groups per order and 32,768 calls per leg.

The replay used 63 allocation and window-driver runs, including
retries and failed runs. Temporary images were removed. The
research record is 190.937344186052 cycles/call, 11.209344186052
above the strict target. The study totals 1,000 distinct symbolic
attempts and two retained new symbolic sources.

## Apple M4 P-core first-product latency probes, 2026-12-08

The study tested 19 pairs of diagnostic images derived from
`__18.opt.65c54e05f2793cdb.s`. Six value-restoring dependent `EOR`
instructions followed the selected producer. The matched image used
the same instructions with the zero register as destination and
source in the same location. Both images in each pair passed the
assembly audit and 6,069 native cases. Across opposite panel orders,
the dependent sequence increased independent-call time by 3.730 to
3.776 cycles at the first real `UMOV`, 1.769 to 1.895 at the first
real `ADDS`, and 1.558 to 1.644 at the first real `MUL`.

On FCL_colossus, aggregate register capacity produced ten orders.
SLOTHY allocated and selfchecked three of them. A follow-up modeled
each physical register's live intervals and produced three further
orders at the transition from the real coefficient to the imaginary
coefficient. All three passed SLOTHY allocation and selfcheck. All
six native images passed the assembly audit and 6,069 screening cases.

| Temporary image SHA-256 | Schedule | Cycles/call | Incumbent in the same panels |
| --- | --- | ---: | ---: |
| `8f8ea12c6d9904a5365dfa99d3b4d04f328c849a2f04dc6434c1c7b09bfc0ca7` | First real `UMOV` advanced by 15 instructions | 191.382507593160 | 190.894758938150 |
| `38fd60d582eb1f5326cad085c94428aaa8c1ffeafc5bbabf527f10c6fde6b171` | Physical register intervals at the real-to-imaginary transition | 191.148582402261 | 191.035733675946 |

Both images passed 2,001,973 native cases before their long tests.
The frozen SQIsign comparison used `FEEDBACK=0`, 51 accepted A/B/A
groups in each of two opposite reference and link orders, and 32,768
calls per leg. The study used 13 additional allocation runs on
the existing symbolic source. The research record is
190.937344186052 cycles/call, 11.209344186052 above the strict target.
The study totals 1,000 distinct symbolic attempts and two retained
new symbolic sources.

## Apple M4 P-core package comparison against SQIsign, 2026-12-08

The then-packaged P-core image and the fastest archived
research image were checked against the frozen SQIsign image
`9d492e044e1201ff3035206b701c4b769ae205d11200366df4e903192dfeb1aa`.
Both local images passed the assembly audit and 2,001,973 native test
cases. Each comparison used `FEEDBACK=0`, two opposite reference
and link orders, 51 accepted P-core PMU A/B/A groups per order,
and 32,768 calls per leg. The repeat reversed the panel order.

| Exact image | SHA-256 | First comparison | Repeat |
| --- | --- | ---: | ---: |
| [Previous package selection `__16`](opt/__16.opt.c62fa57e4d0f54c5.s) | `c62fa57e4d0f54c5de95ae8978773765acf60a8069d49d9a6791e90ecf95dbb9` | 200.714659054122 | 200.543472702893 |
| [Research archive `__18`](opt/__18.opt.65c54e05f2793cdb.s) | `65c54e05f2793cdbe921ab98a43462b95dcb3c38cf9c291c72d65f03d6567dd0` | 190.916609546690 | 190.924907338951 |
| SQIsign control | Frozen image above | 199.698 | 199.698 |

Scores are paired cycles per call. Every panel placed the package
selection above the control and the research image below it.

## Apple M4 P-core replay of paired Montgomery rows, 2026-12-08

The original wave 58 generator and parameter set reproduced 24 already
counted symbolic bodies. The ten selected recipes interleave the carry
work for two consecutive multiplication rows and apply their sparse
Montgomery correction together. All ten source-order allocations and
both backwards timing passes on FCL_colossus passed SLOTHY selfcheck,
the assembly audit, and 6,069 native screening cases. The 68-instruction
window pass kept the validated input order for one timed-out window in
the fastest image.

The best replay used `fused-two-rows-b7-t11-shift-register`, with
source SHA-256
`22cfba73f1aef8059e6ba7cb25c3681cc1a7c04f58e830cedefffab563727bd5`.
It used 440 scalar products and 200 scalar/NEON transfers in 1,559
instructions. The scalar research archive uses 504 scalar products
and 44 transfers in 1,207 instructions. The allocation, SHA-256
`a577300934a98de8575a7fe4f4129ca3b22c44e2b9d2f5dd675da890534cd2d3a5`,
screened at 252.652262872843 cycles/call. The window image, SHA-256
`87da5285c41b2dbbd476053fa4db3d8e76e767b3b0faabbb0487eb5682efbc6f`,
screened at 247.593311000331 cycles/call against 191.023960997963 for
the incumbent in the same panels. A model with three scalar multiply
starts per cycle gave the recipe a 170-cycle horizon.

Screening used the frozen SQIsign image, `FEEDBACK=0`, 25 accepted
A/B/A groups per reference and link order, and 16,384 calls per leg.
The replay used twelve SLOTHY driver runs on existing symbolic bodies.
The study totals 1,000 distinct symbolic attempts and two retained
new sources. The strict target is unmet.

## Apple M4 P-core replay of archived phase schedules, 2026-12-08

The study compared 27 archived schedules across the two output
contracts. It matched operations by instruction form and operand
definitions across physical register names. The cross-contract
alignment matched up to 1,189 instructions. The lazy-output replay used
18 same-contract phase orders and nine canonical phase orders. SLOTHY
selfchecked 26 of the initial allocations with their original
surrounding bindings. The final phase of one canonical replay had no
allocation, including after widening the scope for register assignment.

The replay also tested a combination of the entry and middle imaginary
rows and six partial transfers of the canonical real-row schedule.
The combination and the six partial transfers passed SLOTHY selfcheck.
The 33 callable images passed the assembly audit and 6,069 native
screening cases or the full native suite.

| Temporary image SHA-256 | Paired cycles/call | Incumbent in the same panels |
| --- | ---: | ---: |
| `2a578370cd6b3155f38c0b729cc185ec2514d237d905a8d7e0993eb516d571ff` | 191.413036315049 | 191.420000911627 |
| `d281cc94a962c873d609c076adb7ddde6e1b1e6a7b85407562823116203822dd` | 191.770131169349 | 191.420000911627 |
| `303931a63a295ba90a65f67ecd67319c4ff1d973e29151bce378e49808cca62c` | 191.050278659410 | 190.991432200743 |

The late real-row replay in the first line changed from 0.06548% fewer
cycles to 0.05824% more cycles across opposite comparison orders. The
three listed images passed 2,001,973 native cases. Long measurements
used the frozen SQIsign image, `FEEDBACK=0`, 51 accepted A/B/A groups
per reference and link order, and 32,768 calls per leg. Screening used
25 groups and 16,384 calls per leg.

The phase study used 35 additional allocation runs from the existing
symbolic source. The research record is 190.937344186052 cycles/call,
11.209344186052 above the strict target. The study totals 1,000
distinct symbolic attempts and two retained new sources.

## Apple M4 P-core resource model and historical replays, 2026-12-08

The study recovered 456 previously counted bodies across waves 40, 45,
46, 46b, and 47. It ranked them using dependency latencies, execution
unit occupancy, instruction issue width, and register pressure. Modeling
both of the nested multiply regions in wave 47 raised the minimum
lazy-output estimate from 128 to 223 cycles. The modeled horizons
guided selection for native testing.

The initial model lacked immediate `ASR` and `CMN` entries. Native
P-core probes measured the same 1.00013 cycles for the dependent
`ASR` and `LSR` chains and 0.13243 cycles per independent instruction
for both. The shift and multiply mixtures each took 0.16854 cycles per
instruction. Apple Clang produced identical encodings for the
`CMN` probe and its `ADDS xzr` form. Extending the private timing model
and having SLOTHY emit that alias resolved the missing forms.

Four whole-body resource orders exceeded the GPR budget. Restricting
the proposals to 22-instruction windows and accepting movements that
fit the original peak live register counts let SLOTHY allocate all four.
For `cios-next-head-head-multiply-lanes-h1f0-cios`, source SHA-256
`58e7d16ab19341616c6ea02cfa5350ef97e4c5daff9ce81a53b4ab198ce90575`,
the guarded allocation
`109259cd7b351733363107637af784dfb229aedc27bb08ba79cd703408e21680`
took 201.199756555935 cycles/call against 202.309799416446 for its
source-order allocation. Its fixed-register window image
`d43fd39408df36ca37092ff41a87a233e819ae78a9003ddd8a72ce2f9d0e4a76`
took 201.127110990328 cycles/call. The incumbent took
190.902120514844 in the same comparison.

The window image with register renaming
`628021eb1dbd20d2040b4ac1914bd2fe7cee974f4a9803afd2d5edc5a07bb41b`
used 28 fallback windows. It measured 200.909893651395 cycles/call,
with the fixed-register image at 201.087430506254 and the incumbent at
190.927914705871 in the same comparison. Long-test images each passed
2,001,973 native correctness cases. P-core PMU comparisons used the frozen
SQIsign image, `FEEDBACK=0`, 51 accepted A/B/A groups per reference and
link order, and 32,768 calls per leg.

Reusing the four static table input registers after their final reads
let SLOTHY allocate the radix-60 fold. A private copy of the shared
auditor reviewed the 16-byte input loads at offsets 45 and 60 within
each coefficient, including byte bounds and load-before-store order.
The resulting allocation passed 6,069 native cases and screened at
381.190289611498 cycles/call. The delayed triangle replay passed the
same screening tests at 255.752211030177 cycles/call.

The replay used 15 SLOTHY driver runs on previously counted sources.
The qualified best remains 190.937344186052 cycles/call, which is
11.209344186052 above the strict 179.728 target. The study totals
1,000 distinct source attempts and two retained new symbolic sources.

## Apple M4 P-core operand probes and ABI restore scheduling, 2026-12-08

P-core dependency rings measured 4.003 cycles for either `MUL` or
`UMULH` followed by `ADDS`, `ADCS`, or an `ADD` with the product as
its unshifted operand. Using the product as the shifted operand took
5.003 cycles. `ADDS` followed by `ADCS` took 2.003 cycles with the
flags dependency alone or with both flags and result dependencies.
The `FMOV`/`UMOV` ring took 10.003 cycles and the `DUP`/`UMOV` rings
took 12.003 to 12.004 cycles. Rotating through a 127-node load ring
gave 3.003 cycles for `LDR` and the first `LDP` result, and 4.003
for the second `LDP` result. A self-pointing `LDR` ring gave 0.357
cycles, so the rotating ring supplied the dependency measurements.
Four-column multiply/carry packets spanned 2.878 to 2.890 cycles
across four orders. These measurements support the existing dependency
latencies for the tested instruction forms.

A placement diagnostic linked exact copies of the incumbent at each
four-byte offset in a 64-byte block. It verified the linked bytes and
symbol positions. Two opposite link orders each used 31 accepted
independent-call A/B/A groups and 32,768 calls per leg. The largest
geometric-mean change for a nonzero offset was +0.142% relative to the
page-aligned copy. The comparison of two page-aligned copies differed
by −0.029%. These placements were diagnostic.

Two fixed-register SLOTHY replays on FCL moved the existing callee-save
restore instructions while preserving their stack slots and data
dependencies. Both images passed the assembly audit and 2,001,973
native correctness cases. Moving the restores as late as possible
produced temporary image
`46a89369f9c4baa2eb86b63bf2f54026a94e0011140608333fa5c01277904ff1`
at 191.274421482497 cycles/call. The earlier restore image
`7f08a3bc02e4ffebead6f291ce8415bea3946fd64a8d1a04411d1da5f22898e0`
took 192.612713355250. The incumbent took 191.021307101614 in the
same frozen SQIsign comparison with `FEEDBACK=0` and 51 accepted groups
in each of two opposite reference and link orders, at 32,768 calls per leg.

The qualified best is 190.937344186052 cycles/call, which is
11.209344186052 above the strict target. The study totals 1,000
distinct source attempts and two retained new symbolic sources.

## Apple M4 P-core replay of the early split and carry recipes, 2026-12-08

The replay recovered 470 previously counted P-core bodies across waves
11, 15, 18, 24, 27, 33, 36, and 39, with 235 per output contract. The
original stage counts matched, all body fingerprints were distinct, and
the recovered wave 15 archive source matched its stored SHA-256.

The initial timing scan lacked two zero-operand parser forms used by
the triangle sources. Native P-core probes matched both
`EXTR Xd, Xn, XZR, #63` and `ADDS Xd, Xn, XZR` to their regular
register forms. Eight independent `EXTR` instructions took 8.003
cycles with either spelling, and eight flag-setting adds took 2.007.
A private parser extension preserved the original instructions and
let the scan cover all 470 bodies. The 62 SLOTHY driver runs produced
10 allocations and 12 timing images across both contracts. All 22
passed the relevant assembly audit and native correctness screen.

The lazy split-at-332 source `wide-split332-windows-pairs-comba-keep`,
SHA-256 `a9a96d53827ed7e55c54253fec4d08a07ef08ef31db25b0da3b358f30d0e1d4c`,
used 142 scalar and 288 NEON multiply instructions and 100 register-bank
transfers before the ABI wrapper. The allocation released the unused
`x2` binding and borrowed `x30` after saving its incoming value in
`v31.d[0]`. The ABI review checked the save, restore and exclusivity of
that lane, plus the 24 fixed D-register load ranges. The allocation
measured 276.102151937424 cycles/call. The fastest timing image,
`94879f684738360ca8479bca7d994198633deb0784241a5143c8a236b166c290`,
measured 274.141114445065 after the full 2,001,973-case suite.

The fastest earlier recipe was
`cios-carry-aearly-btail-lanes-hold-f0`, source SHA-256
`68972cb5ff1d48fc51f3b53cb30fafed39fb75008fd091386790192d1ea3f19f`.
Its timing image
`11dbe15753e5774e7fb6453e321836dbbc23166a40f95a8a9c5a6123a98fb0f2`
took 201.093550592883 cycles/call, with its allocation at
201.809525136936 and the incumbent at 190.826170862647 in the same
panels. All three passed 2,001,973 native cases. Long tests used frozen
SQIsign, `FEEDBACK=0`, 51 accepted A/B/A groups per opposite reference
and link order, and 32,768 calls per leg.

For the six representative triangle recipes, the pressure-guided orders
failed register coloring. The four follow-up CP-SAT feasibility runs
used both register-bank limits and a displacement limit of 500
instructions. They returned `UNKNOWN` after 95 seconds each. The
data-flow cut bounds were within the register budgets for these
examples. The study totals 1,000 distinct symbolic attempts and two
retained new sources. The qualified best is 190.937344186052
cycles/call, 11.209344186052 above the strict target.
