# Fp2 Montgomery square with lazy output

## ABI

Registers `x0` (`out`), `x1` (`a`) carry the arguments in order under AAPCS64. All
arguments are buffer pointers.

```c
void fe3t2p324m1_xp2a1_montsqr_ulazy2p_ulazy2p(
    uint64_t out[12],
    const uint64_t a[12]);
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
  $[0,2p)$. The result uses the input values at entry, including for exact aliases.
- The function writes the full output buffer. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Fastest measured assembly

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__9.opt.0ecb9a403b601909.s`](opt/__9.opt.0ecb9a403b601909.s) | **215.580** |
| Apple M4 P-core | [`__20.opt.7f295b6d651e0388.s`](opt/__20.opt.7f295b6d651e0388.s) | **69.298** |
| Apple M4 E-core | [`__21.opt.28f3b676ba1be752.s`](opt/__21.opt.28f3b676ba1be752.s) | **113.460** |

The Pi 5 row reports the standalone median. The Apple M4 rows report
paired PMU scores for independent calls in each archive's selection
comparison.
[Standalone verification](top/README.md#standalone-verification)

## Archived assembly cycle counts

Hardware columns report independent-call medians or matched measurements.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.ab440e798c91ebc4.s`](opt/__0.opt.ab440e798c91ebc4.s) | 318.187 |
| [`__1.opt.74bd95668629d218.s`](opt/__1.opt.74bd95668629d218.s) | 231.263 |
| [`__2.opt.15a45f0054da833a.s`](opt/__2.opt.15a45f0054da833a.s) | 229.331 |
| [`__3.opt.420c3662eaa5a9b3.s`](opt/__3.opt.420c3662eaa5a9b3.s) | 261.026 |
| [`__4.opt.d5b907b405878220.s`](opt/__4.opt.d5b907b405878220.s) | 231.223 |
| [`__5.opt.cc79f29abab8aa44.s`](opt/__5.opt.cc79f29abab8aa44.s) | 616.258 |
| [`__6.opt.51b30a86a7fbcfc9.s`](opt/__6.opt.51b30a86a7fbcfc9.s) | 233.659 |
| [`__7.opt.43b19ea6d4cfdcb6.s`](opt/__7.opt.43b19ea6d4cfdcb6.s) | 231.548 |
| [`__8.opt.a333d2482a2683db.s`](opt/__8.opt.a333d2482a2683db.s) | 219.769 |
| [`__9.opt.0ecb9a403b601909.s`](opt/__9.opt.0ecb9a403b601909.s) | 215.580 |
| [`__10.opt.d5884a05bef1fdd2.s`](opt/__10.opt.d5884a05bef1fdd2.s) | 218.447 |
| [`__11.opt.e5a83eb3a3a88037.s`](opt/__11.opt.e5a83eb3a3a88037.s) | 282.745 |
| [`__12.opt.afe69e932a94c024.s`](opt/__12.opt.afe69e932a94c024.s) | 224.252 |
| [`__13.opt.4f66589aa9e7164f.s`](opt/__13.opt.4f66589aa9e7164f.s) | 220.302 |
| [`__14.opt.0c63706224d21d12.s`](opt/__14.opt.0c63706224d21d12.s) | 217.509 |
| [`__15.opt.788dee6e8ab96357.s`](opt/__15.opt.788dee6e8ab96357.s) | 226.665 |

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
| Apple M4 P-core | [`__7.opt.43b19ea6d4cfdcb6.s`](opt/__7.opt.43b19ea6d4cfdcb6.s) | `43b19ea6d4cfdcb65a39de942fed780a7a0a35fb8ebda5957a1bd63d3529d413` | 16/16 | 5 |
| Apple M4 E-core | [`__13.opt.4f66589aa9e7164f.s`](opt/__13.opt.4f66589aa9e7164f.s) | `4f66589aa9e7164fbeabf65506e0301efca830b8344f928b4a1272abdbcccd04` | 16/16 | 6 |

| Target | Matched PMU cycles/call | Standalone PMU cycles/call | Calls per sample | Correctness cases |
| --- | ---: | ---: | ---: | ---: |
| Apple M4 P-core | 71.631 | 71.800 | 32,768 | 2,001,287 |
| Apple M4 E-core | 123.547 | 123.442 | 65,536 | 2,001,287 |

The selected archives passed the native correctness suite with
2,000,000 deterministic random inputs in copies of `top/` outside the repository.
[Standalone package](top/README.md)

## Apple M4 E-core research selection 16 fe5365db, 2026-12-08

The SIMD convolution reuses derived digit pairs across 15 widening multiplications. Its lazy output remains in the original Montgomery range. This source qualifies under mutation criterion 4a from its
1.04% measured improvement on Apple M4 E-core.

| Evidence | Exact artifact or result |
| --- | --- |
| Source | [`__16.sym.s`](sym/__16.sym.s), SHA-256 `bbbe9d22699ece7aed798dea0f3c8cfbd9cbc404029d074bf169ba0e64d303f5` |
| Optimized assembly | [`__16.opt.fe5365db04741387.s`](opt/__16.opt.fe5365db04741387.s), SHA-256 `fe5365db04741387a987865f002521277a367471f55678822c1ad3b84682a584` |
| Frozen incumbent | [`__13.opt.4f66589aa9e7164f.s`](opt/__13.opt.4f66589aa9e7164f.s), SHA-256 `4f66589aa9e7164fbeabf65506e0301efca830b8344f928b4a1272abdbcccd04` |
| SQIsign control image | SHA-256 `2163510f93ba1ed93191960c16ae322e60de43102169c24f90b9f12a5cb5973f` |
| SLOTHY configuration | Architecture, timing model, tools, settings and their hashes are recorded in the optimized assembly header |
| E-core correctness | 2,001,287 cases, including 2,000,000 random inputs and the boundary, alias and ABI exercises |
| Paired PMU cycles/call against the incumbent | 122.276 |
| Research goal score | 122.276 cycles/call |
| Research goal | At most 98.853 cycles/call. Difference +23.423 |
| Standalone package | 122.476 PMU cycles/call, 2,001,287 cases |

The paired result is the geometric mean of two opposite reference and link
orders, with 51 A/B/A rounds per order and 65,536 calls per leg. Each call
draws from the same deterministic bank of 256 independent inputs.

## Apple M4 P-core research selection 17 c3974160, 2026-12-08

The real coefficient uses two SIMD diagonal squares with subtraction before the signed carry chain. The scalar CIOS cross product runs alongside that convolution. This source qualifies under mutation criterion 4a from its
0.67% measured improvement on Apple M4 P-core.

| Evidence | Exact artifact or result |
| --- | --- |
| Source | [`__17.sym.s`](sym/__17.sym.s), SHA-256 `1bd989a1ced9ad885d5ff9cddb7592b1a7d060b26829fb7c3899f5b1940b7194` |
| Optimized assembly | [`__17.opt.c3974160a6112dc4.s`](opt/__17.opt.c3974160a6112dc4.s), SHA-256 `c3974160a6112dc483a87a83ac320604c2e4d56d527f6f3fa4a495e0a249dbe4` |
| Frozen incumbent | [`__7.opt.43b19ea6d4cfdcb6.s`](opt/__7.opt.43b19ea6d4cfdcb6.s), SHA-256 `43b19ea6d4cfdcb65a39de942fed780a7a0a35fb8ebda5957a1bd63d3529d413` |
| SQIsign control image | SHA-256 `2163510f93ba1ed93191960c16ae322e60de43102169c24f90b9f12a5cb5973f` |
| SLOTHY configuration | Architecture, timing model, tools, settings and their hashes are recorded in the optimized assembly header |
| P-core correctness | 2,001,287 cases, including 2,000,000 random inputs and the boundary, alias and ABI exercises |
| Paired PMU cycles/call against the incumbent | 71.148 |
| Research goal score | 71.148 cycles/call |
| Research goal | At most 57.301 cycles/call. Difference +13.847 |
| Standalone package | 70.844 PMU cycles/call, 2,001,287 cases |

The paired result is the geometric mean of two opposite reference and link
orders, with 51 A/B/A rounds per order and 32,768 calls per leg. Each call
draws from the same deterministic bank of 256 independent inputs.

## Apple M4 E-core research selection 18 b37d8c6c, 2026-12-08

The product accumulates direct and wrapped radix-27 pairs in the same columns. Each right factor is scaled when its unscaled form becomes dead, before applying the sparse power-of-two quotient. This source qualifies under mutation criterion 4a from its
2.56% measured improvement on Apple M4 E-core.

| Evidence | Exact artifact or result |
| --- | --- |
| Source | [`__18.sym.s`](sym/__18.sym.s), SHA-256 `7dc174c252e2e5ecd3084300fe8fcb861e3e5e631b9b58cc3baec55388b63f51` |
| Optimized assembly | [`__18.opt.b37d8c6c30af16cc.s`](opt/__18.opt.b37d8c6c30af16cc.s), SHA-256 `b37d8c6c30af16cce8a31443c99c53f7df09de1f6ad9fcabbffe77101cc13def` |
| Frozen incumbent | [`__16.opt.fe5365db04741387.s`](opt/__16.opt.fe5365db04741387.s), SHA-256 `fe5365db04741387a987865f002521277a367471f55678822c1ad3b84682a584` |
| SQIsign control image | SHA-256 `2163510f93ba1ed93191960c16ae322e60de43102169c24f90b9f12a5cb5973f` |
| SLOTHY configuration | Architecture, timing model, tools, settings and their hashes are recorded in the optimized assembly header |
| E-core correctness | 2,001,287 cases, including 2,000,000 random inputs and the boundary, alias and ABI exercises |
| Paired PMU cycles/call against the incumbent | 119.143 |
| Research goal score | 119.288 cycles/call |
| Research goal | At most 98.853 cycles/call. Difference +20.435 |
| Standalone package | 119.329 PMU cycles/call, 2,001,287 cases |

The paired result is the geometric mean of two opposite reference and link
orders, with 51 A/B/A rounds per order and 65,536 calls per leg. Each call
draws from the same deterministic bank of 256 independent inputs.

## Apple M4 E-core research selection 19 045730b8, 2026-12-08

The radix-27 input decoder uses two fixed byte-shuffle phases. Its prime-twisted products accumulate wrapped and unwrapped terms before the power-of-two quotient. This source qualifies under mutation criterion 4a from its
3.24% measured improvement on Apple M4 E-core.

| Evidence | Exact artifact or result |
| --- | --- |
| Source | [`__19.sym.s`](sym/__19.sym.s), SHA-256 `b84819534bc045cff020dac7096d031fd9ff2455a153b8407b06c2276658e19f` |
| Optimized assembly | [`__19.opt.045730b8fd71736b.s`](opt/__19.opt.045730b8fd71736b.s), SHA-256 `045730b8fd71736b401947182512e943a860887845b98f61c2ad7b05b1c5d4bf` |
| Frozen incumbent | [`__18.opt.b37d8c6c30af16cc.s`](opt/__18.opt.b37d8c6c30af16cc.s), SHA-256 `b37d8c6c30af16cce8a31443c99c53f7df09de1f6ad9fcabbffe77101cc13def` |
| SQIsign control image | SHA-256 `2163510f93ba1ed93191960c16ae322e60de43102169c24f90b9f12a5cb5973f` |
| SLOTHY configuration | Architecture, timing model, tools, settings and their hashes are recorded in the optimized assembly header |
| E-core correctness | 2,001,287 cases, including 2,000,000 random inputs and the boundary, alias and ABI exercises |
| Paired PMU cycles/call against the incumbent | 115.418 |
| Research goal score | 114.898 cycles/call |
| Research goal | At most 98.853 cycles/call. Difference +16.045 |
| Standalone package | 115.946 PMU cycles/call, 2,001,287 cases |

The paired result is the geometric mean of two opposite reference and link
orders, with 51 A/B/A rounds per order and 65,536 calls per leg. Each call
draws from the same deterministic bank of 256 independent inputs.

## Apple M4 P-core research selection 20 7f295b6d, 2026-12-08

Compute the sparse Montgomery product from each completed low word while the next radix-27 convolution columns execute. Cache two rotations of the right digit bank. This source qualifies under mutation criterion 4a from its
2.60% measured improvement on Apple M4 P-core.

| Evidence | Exact artifact or result |
| --- | --- |
| Source | [`__20.sym.s`](sym/__20.sym.s), SHA-256 `84ed1aafeeeaedf0237046c56210d9faea6c9ff9d91b6e0b8eb51067df873ad4` |
| Optimized assembly | [`__20.opt.7f295b6d651e0388.s`](opt/__20.opt.7f295b6d651e0388.s), SHA-256 `7f295b6d651e0388086ac7d9efea24157e046080fc67910c8729e6a13ecf9679` |
| Previous selection | [`__17.opt.c3974160a6112dc4.s`](opt/__17.opt.c3974160a6112dc4.s), SHA-256 `c3974160a6112dc483a87a83ac320604c2e4d56d527f6f3fa4a495e0a249dbe4` |
| SQIsign control image | SHA-256 `2163510f93ba1ed93191960c16ae322e60de43102169c24f90b9f12a5cb5973f` |
| SLOTHY configuration | Architecture, timing model, tools, settings and their hashes are recorded in the optimized assembly header |
| P-core correctness | 2,001,287 cases, including 2,000,000 random inputs and the boundary, alias and ABI exercises |
| Paired PMU cycles/call against the incumbent | 69.298 |
| Research goal score | 69.520 cycles/call |
| Research goal | At most 57.301 cycles/call. Difference +12.219 |
| Standalone package | 69.746 PMU cycles/call, 2,001,287 cases |

The paired result is the geometric mean of two opposite reference and link
orders, with 51 A/B/A rounds per order and 32,768 calls per leg. Each call
draws from the same deterministic bank of 256 independent inputs.

## Apple M4 E-core research selection 21 28f3b676, 2026-12-08

Transfer each folded word directly to the quotient streams and compute the low sparse product before the remaining radix-27 groups. This source qualifies under mutation criterion 4a from its
1.25% measured improvement on Apple M4 E-core.

| Evidence | Exact artifact or result |
| --- | --- |
| Source | [`__21.sym.s`](sym/__21.sym.s), SHA-256 `c95883d1694b4d37bed56a42d1d24a4d608003be4d327e5dc5260a82f988afd6` |
| Optimized assembly | [`__21.opt.28f3b676ba1be752.s`](opt/__21.opt.28f3b676ba1be752.s), SHA-256 `28f3b676ba1be75247d8a4acd8f1633583aae8d1027bc931e8d1198af2d019c1` |
| Previous selection | [`__19.opt.045730b8fd71736b.s`](opt/__19.opt.045730b8fd71736b.s), SHA-256 `045730b8fd71736b401947182512e943a860887845b98f61c2ad7b05b1c5d4bf` |
| SQIsign control image | SHA-256 `2163510f93ba1ed93191960c16ae322e60de43102169c24f90b9f12a5cb5973f` |
| SLOTHY configuration | Architecture, timing model, tools, settings and their hashes are recorded in the optimized assembly header |
| E-core correctness | 2,001,287 cases, including 2,000,000 random inputs and the boundary, alias and ABI exercises |
| Paired PMU cycles/call against the incumbent | 113.460 |
| Research goal score | 113.808 cycles/call |
| Research goal | At most 98.853 cycles/call. Difference +14.955 |
| Standalone package | 113.939 PMU cycles/call, 2,001,287 cases |

The paired result is the geometric mean of two opposite reference and link
orders, with 51 A/B/A rounds per order and 65,536 calls per leg. Each call
draws from the same deterministic bank of 256 independent inputs.
