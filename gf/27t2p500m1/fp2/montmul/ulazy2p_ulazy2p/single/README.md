# Fp2 Montgomery multiplication with lazy output

## ABI

Registers `x0` (`out`), `x1` (`a`), `x2` (`b`) carry the arguments in order under
AAPCS64. All arguments are buffer pointers.

```c
void fe27t2p500m1_xp2a1_montmul_ulazy2p_ulazy2p(
    uint64_t out[16],
    const uint64_t a[16],
    const uint64_t b[16]);
```

Work in $\mathbb F_p[i]$ with $p=27\cdot 2^{500} - 1$ and $i^2=-1$. An Fp2 element
stores the real coefficient followed by the coefficient of $i$, with 8 little-endian
64-bit limbs each. The Montgomery radix is $R=2^{512}$.

### Preconditions

- Each pointer covers 128 valid bytes, readable for input and writable for output, with
  eight-byte alignment. Buffer pairs may have identical start addresses or be disjoint.
- Each input coefficient is an unsigned integer in $[0,2p)$.

### Postconditions

- The output is congruent to $ABR^{-1}$ modulo $p$, with each output coefficient in
  $[0,2p)$. The result uses the input values at entry, including for exact aliases.
- The function writes the full output buffer. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Fastest measured assembly

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__17.opt.4c0e38f3731f34af.s`](opt/__17.opt.4c0e38f3731f34af.s) | **476.299** |
| Apple M4 P-core | [`__5.opt.7ab9ebf95ce962ec.s`](opt/__5.opt.7ab9ebf95ce962ec.s) | **157.418** |
| Apple M4 E-core | [`__13.opt.addf6c77f5b1b8fe.s`](opt/__13.opt.addf6c77f5b1b8fe.s) | **289.663** |

Apple M4 entries report paired independent-call PMU scores.
[Selection and validation](#apple-m4-pmu-selection)

## Archived assembly cycle counts

Hardware columns report independent-call medians or matched measurements.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.8b056c9304065331.s`](opt/__0.opt.8b056c9304065331.s) | 870.252 |
| [`__1.opt.b5941081711f0f72.s`](opt/__1.opt.b5941081711f0f72.s) | 590.384 |
| [`__2.opt.b9b9aa3b7398e050.s`](opt/__2.opt.b9b9aa3b7398e050.s) | 614.398 |
| [`__3.opt.ce8094978f3c3977.s`](opt/__3.opt.ce8094978f3c3977.s) | 582.297 |
| [`__4.opt.5394cd67376af9c0.s`](opt/__4.opt.5394cd67376af9c0.s) | 847.342 |
| [`__5.opt.7ab9ebf95ce962ec.s`](opt/__5.opt.7ab9ebf95ce962ec.s) | 663.697 |
| [`__6.opt.022145d16549c0ac.s`](opt/__6.opt.022145d16549c0ac.s) | 576.133 |
| [`__7.opt.4627ceba7f33f1a2.s`](opt/__7.opt.4627ceba7f33f1a2.s) | 575.344 |
| [`__8.opt.9f274916f0177b64.s`](opt/__8.opt.9f274916f0177b64.s) | 574.820 |
| [`__9.opt.bdf419cd992cf125.s`](opt/__9.opt.bdf419cd992cf125.s) | 801.830 |
| [`__10.opt.11c32bdd1734e9a2.s`](opt/__10.opt.11c32bdd1734e9a2.s) | 581.572 |
| [`__11.opt.f5ca467d06410dfb.s`](opt/__11.opt.f5ca467d06410dfb.s) | 576.587 |
| [`__12.opt.64089bdbdde6bd11.s`](opt/__12.opt.64089bdbdde6bd11.s) | 573.516 |
| [`__13.opt.addf6c77f5b1b8fe.s`](opt/__13.opt.addf6c77f5b1b8fe.s) | 546.396 |
| [`__13.opt.bf90d4b0cffc6b83.s`](opt/__13.opt.bf90d4b0cffc6b83.s) | 564.580 |
| [`__13.opt.bd767945777695c2.s`](opt/__13.opt.bd767945777695c2.s) | 552.691 |
| [`__14.opt.717c8476193aeb24.s`](opt/__14.opt.717c8476193aeb24.s) | 650.931 |
| [`__15.opt.4ea97b8e706ed22b.s`](opt/__15.opt.4ea97b8e706ed22b.s) | 571.923 |
| [`__16.opt.1571e2dfbf38e067.s`](opt/__16.opt.1571e2dfbf38e067.s) | 542.732 |
| [`__17.opt.4c0e38f3731f34af.s`](opt/__17.opt.4c0e38f3731f34af.s) | 476.299 |

## Apple M4 PMU selection

The 2026-12-09 archive comparison covered 20
archived files, containing 20 distinct
resolved machine images. The independent C suite screened each qualified
image on its test core with 4,096 random inputs and the existing directed
cases. The packaged selections then passed the full 2,000,000-random-input
suite, including its directed and ABI cases, from copies outside the
repository.

The ranking used `FEEDBACK=0` and one bank of 256 deterministic input
pairs. Finalists were measured in two panels of 51 accepted A/B/A groups
with the reference and link order swapped. Each leg used 32,768 calls on
P-core or 65,536 calls on E-core. The ranking score is the paired cycle
ratio rescaled to the in-run reference. It includes the entire function,
call, and loop. The native macOS 27.0.1 builds used Apple Clang 21.0.0 with
`-mcpu=apple-m4` and LLD 21.1.1. The benchmark rejects intervals with
cross-core activity or anomalous retired instruction counts from
`thread_selfcounts`.

| Target | Images qualified | Selected archive | Full SHA-256 | Matched hardware cycles/call | Runner-up (cycles/call) |
| --- | ---: | --- | --- | ---: | --- |
| Apple M4 P-core | 20/20 | `__5.opt.7ab9ebf95ce962ec.s` | `7ab9ebf95ce962ecbfa86a20f7e13ef8aefcb2d4937f8a1ade26e06f9d6cd7f5` | 157.418 | `__15.opt.4ea97b8e706ed22b.s` (170.272) |
| Apple M4 E-core | 20/20 | `__13.opt.addf6c77f5b1b8fe.s` | `addf6c77f5b1b8fee263f0524ca93c0b3aee2d4ca3e89ea0f8c7e9de3a5f2d54` | 289.663 | `__13.opt.bd767945777695c2.s` (291.814) |

[Standalone runners and measurements](top/README.md)

### SQIsign ARM64 independent-call comparison

The comparison uses the selected assembly and the original fused
`fp2_mul` from [SQIsign `f417ebd4c2c3`](https://github.com/SQISign/the-sqisign/commit/f417ebd4c2c336ad6a9feb6f9255f95fc03acc41).
The control's resolved instruction image has SHA-256 `c6cbf85b8be997ba1d8cb6b7176c91e46a17ee3840ec1891848fbfc58c566af9`.
Both functions receive the same 256 input pairs with coefficients in
$[0,2^{505})$, the common supported range. Correctness uses the
independent C reference modulo $p$ and checks the control's published
output bound separately.

The two opposite reference and link orders each used 51 accepted A/B/A
groups and the same per-core call counts as the archive comparison. The
cycle saving is relative to the paired SQIsign control.

| Target | Selected PMU cycles/call | SQIsign PMU cycles/call | Cycle saving |
| --- | ---: | ---: | ---: |
| Apple M4 P-core | 157.169 | 192.969 | +18.55% |
| Apple M4 E-core | 289.821 | 525.226 | +44.82% |
