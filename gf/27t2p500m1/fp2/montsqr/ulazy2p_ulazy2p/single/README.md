# Fp2 Montgomery square with lazy output

## ABI

Registers `x0` (`out`), `x1` (`a`) carry the arguments in order under AAPCS64. All
arguments are buffer pointers.

```c
void fe27t2p500m1_xp2a1_montsqr_ulazy2p_ulazy2p(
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
  $[0,2p)$. The result uses the input values at entry, including for exact aliases.
- The function writes the full output buffer. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Fastest measured assembly

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__15.opt.fef7a6191c0b62dd.s`](opt/__15.opt.fef7a6191c0b62dd.s) | **423.303** |
| Apple M4 P-core | [`__17.opt.221a126d60f7d6aa.s`](opt/__17.opt.221a126d60f7d6aa.s) | **111.359** |
| Apple M4 E-core | [`__18.opt.1a29672d2de322fc.s`](opt/__18.opt.1a29672d2de322fc.s) | **227.119** |

The Pi 5 row reports the standalone median. The Apple M4 rows report
paired PMU scores for independent calls in each archive's selection
comparison.
[Standalone verification](top/README.md#standalone-verification)

## Archived assembly cycle counts

Hardware columns report independent-call medians or matched measurements.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.d4de2f3fe908f4ef.s`](opt/__0.opt.d4de2f3fe908f4ef.s) | 578.562 |
| [`__1.opt.725a48ce2d6afce2.s`](opt/__1.opt.725a48ce2d6afce2.s) | 449.946 |
| [`__2.opt.aa4a19c23ec0f7a1.s`](opt/__2.opt.aa4a19c23ec0f7a1.s) | 444.341 |
| [`__3.opt.a26760bddf02b35a.s`](opt/__3.opt.a26760bddf02b35a.s) | 448.116 |
| [`__4.opt.035f43c41b86d638.s`](opt/__4.opt.035f43c41b86d638.s) | 453.705 |
| [`__5.opt.4d4aa7b250f6aaaf.s`](opt/__5.opt.4d4aa7b250f6aaaf.s) | 440.351 |
| [`__6.opt.407dcd0529a5ea0e.s`](opt/__6.opt.407dcd0529a5ea0e.s) | 432.429 |
| [`__7.opt.a065feef7fcd3841.s`](opt/__7.opt.a065feef7fcd3841.s) | 437.057 |
| [`__8.opt.656a8ff746314a9d.s`](opt/__8.opt.656a8ff746314a9d.s) | 426.643 |
| [`__9.opt.cc3415ed78e65a86.s`](opt/__9.opt.cc3415ed78e65a86.s) | 435.038 |
| [`__10.opt.49a56a64ce1890a6.s`](opt/__10.opt.49a56a64ce1890a6.s) | 426.424 |
| [`__11.opt.dac0666d5e375c94.s`](opt/__11.opt.dac0666d5e375c94.s) | 436.721 |
| [`__12.opt.a2cd60e2438cfe24.s`](opt/__12.opt.a2cd60e2438cfe24.s) | 492.877 |
| [`__13.opt.0e2101c358ebe897.s`](opt/__13.opt.0e2101c358ebe897.s) | 616.902 |
| [`__14.opt.67d2f90b774f5138.s`](opt/__14.opt.67d2f90b774f5138.s) | 426.064 |
| [`__15.opt.fef7a6191c0b62dd.s`](opt/__15.opt.fef7a6191c0b62dd.s) | 423.303 |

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
| Apple M4 P-core | [`__9.opt.cc3415ed78e65a86.s`](opt/__9.opt.cc3415ed78e65a86.s) | `cc3415ed78e65a86f1e750e52733e8df4f531146a79e7a8362d9c8654d9eb05d` | 16/16 | 6 |
| Apple M4 E-core | [`__15.opt.fef7a6191c0b62dd.s`](opt/__15.opt.fef7a6191c0b62dd.s) | `fef7a6191c0b62dd5e2f87dd61d7a3c5a0c44f95cabef113c45e7f75adddc70e` | 16/16 | 5 |

| Target | Matched PMU cycles/call | Standalone PMU cycles/call | Calls per sample | Correctness cases |
| --- | ---: | ---: | ---: | ---: |
| Apple M4 P-core | 124.359 | 124.526 | 32,768 | 2,001,645 |
| Apple M4 E-core | 237.993 | 237.939 | 65,536 | 2,001,645 |

The selected archives passed the native correctness suite with
2,000,000 deterministic random inputs in copies of `top/` outside the repository.
[Standalone package](top/README.md)

## Apple M4 P-core research selection 16 ab932da9, 2026-12-08

The source uses independent adjacent-limb EXTR slices for the doubled
stream in the register-streamed CIOS square. The comparison retains the
lazy output contract. This source qualifies under mutation criterion
4a from its 7.08% measured improvement on Apple M4 P-core.

| Evidence | Exact artifact or result |
| --- | --- |
| Source | [`__16.sym.s`](sym/__16.sym.s), SHA-256 `3024e592763786679a689fc95add7d9490b6c42bb649c691d496ba33f5623332` |
| Optimized artifact | [`__16.opt.ab932da936e3d267.s`](opt/__16.opt.ab932da936e3d267.s), SHA-256 `ab932da936e3d267c6ed937218912e78b6d90de734c0190d2431e55c6b5fec09` |
| Frozen incumbent | [`__9.opt.cc3415ed78e65a86.s`](opt/__9.opt.cc3415ed78e65a86.s), SHA-256 `cc3415ed78e65a86f1e750e52733e8df4f531146a79e7a8362d9c8654d9eb05d` |
| SQIsign comparison image | SHA-256 `0fcd5be727c09a1eecc0bf640286ff576af9c382e57d042b325dc1f805061a53` |
| Fixed SLOTHY generation | Exact paths, architecture and timing hashes, settings and solver revision are recorded in the saved assembly header |
| P-core correctness | 2,001,645 cases, including the 2,000,000 random inputs, boundaries, aliasing and ABI exercises |
| Paired PMU cycles/call against the incumbent | 115.488 |
| Paired PMU cycles/call against SQIsign | 115.574 |
| Research goal | At most 102.524 cycles/call. The measured gap is +13.050 |
| Standalone package | 114.824 PMU cycles/call, 2,001,645 cases |

Each paired result is the geometric mean of two opposite reference and
link orders, with 51 A/B/A rounds and 32,768 calls per leg on native
macOS. The comparisons use the same 256 independent lazy inputs and
include the full kernel, call and loop. The SQIsign image is from
[`f417ebd4c2c3`](https://github.com/SQISign/the-sqisign/commit/f417ebd4c2c336ad6a9feb6f9255f95fc03acc41).

## Apple M4 P-core research selection 17 221a126d, 2026-12-08

The scalar CIOS square holds each stream word in its own SIMD lane. It combines the sparse Montgomery high product with the imaginary product tail and reuses the cached original imaginary input. This source qualifies under mutation criterion 4a from its
3.58% measured improvement on Apple M4 P-core.

| Evidence | Exact artifact or result |
| --- | --- |
| Source | [`__17.sym.s`](sym/__17.sym.s), SHA-256 `61e5f45a88ced4614f5e1d6fbb6de8b9dc885daa07f649b0507f47f692319283` |
| Optimized assembly | [`__17.opt.221a126d60f7d6aa.s`](opt/__17.opt.221a126d60f7d6aa.s), SHA-256 `221a126d60f7d6aade83fdc0f4abfb1d70738e538221814b2afbce7b44dfe809` |
| Frozen incumbent | [`__16.opt.ab932da936e3d267.s`](opt/__16.opt.ab932da936e3d267.s), SHA-256 `ab932da936e3d267c6ed937218912e78b6d90de734c0190d2431e55c6b5fec09` |
| SQIsign control image | SHA-256 `0fcd5be727c09a1eecc0bf640286ff576af9c382e57d042b325dc1f805061a53` |
| SLOTHY configuration | Architecture, timing model, tools, settings and their hashes are recorded in the optimized assembly header |
| P-core correctness | 2,001,645 cases, including 2,000,000 random inputs and the boundary, alias and ABI exercises |
| Paired PMU cycles/call against the incumbent | 111.359 |
| Research goal score | 111.376 cycles/call |
| Research goal | At most 102.524 cycles/call. Difference +8.852 |
| Standalone package | 111.590 PMU cycles/call, 2,001,645 cases |

The paired result is the geometric mean of two opposite reference and link
orders, with 51 A/B/A rounds per order and 32,768 calls per leg. Each call
draws from the same deterministic bank of 256 independent inputs.

## Apple M4 E-core research selection 18 1a29672d, 2026-12-08

Combine even and odd square planes with direct fringe columns. Stripe the native sum-square rows with the NEON work and use a fused signed correction. This source qualifies under mutation criterion 4a from its
4.57% measured improvement on Apple M4 E-core.

| Evidence | Exact artifact or result |
| --- | --- |
| Source | [`__18.sym.s`](sym/__18.sym.s), SHA-256 `ac9663618faaf3595d018bb3c9060bca55f2470e580a576b11809f1236623edb` |
| Optimized assembly | [`__18.opt.1a29672d2de322fc.s`](opt/__18.opt.1a29672d2de322fc.s), SHA-256 `1a29672d2de322fc8a10f65ab77775b2b4db9ee5dd40d98732600ecad6443709` |
| Previous selection | [`__15.opt.fef7a6191c0b62dd.s`](opt/__15.opt.fef7a6191c0b62dd.s), SHA-256 `fef7a6191c0b62dd5e2f87dd61d7a3c5a0c44f95cabef113c45e7f75adddc70e` |
| SQIsign control image | SHA-256 `0fcd5be727c09a1eecc0bf640286ff576af9c382e57d042b325dc1f805061a53` |
| SLOTHY configuration | Architecture, timing model, tools, settings and their hashes are recorded in the optimized assembly header |
| E-core correctness | 2,001,645 cases, including 2,000,000 random inputs and the boundary, alias and ABI exercises |
| Paired PMU cycles/call against the incumbent | 227.119 |
| Research goal score | 227.119 cycles/call |
| Research goal | At most 190.404 cycles/call. Difference +36.715 |
| Standalone package | 227.982 PMU cycles/call, 2,001,645 cases |

The paired result is the geometric mean of two opposite reference and link
orders, with 51 A/B/A rounds per order and 65,536 calls per leg. Each call
draws from the same deterministic bank of 256 independent inputs.
