# Fp2 Montgomery multiplication with lazy output

## ABI

Registers `x0` (`out`), `x1` (`a`), `x2` (`b`) carry the arguments in order under
AAPCS64. All arguments are buffer pointers.

```c
void fe17t2p664m1_xp2a1_montmul_ulazy2p_ulazy2p(
    uint64_t out[22],
    const uint64_t a[22],
    const uint64_t b[22]);
```

Work in $\mathbb F_p[i]$ with $p=17\cdot 2^{664} - 1$ and $i^2=-1$. An Fp2 element
stores the real coefficient followed by the coefficient of $i$, with 11 little-endian
64-bit limbs each. The Montgomery radix is $R=2^{704}$.

### Preconditions

- Each pointer covers 176 valid bytes, readable for input and writable for output, with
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
| Cortex-A76 | [`__22.opt.7ac7caca517702b1.s`](opt/__22.opt.7ac7caca517702b1.s) | **837.365** |
| Apple M4 P-core | [`__21.opt.b890d093a7fb24bc.s`](opt/__21.opt.b890d093a7fb24bc.s) | **322.715** |
| Apple M4 E-core | [`__16.opt.ee90978b0fe33ed4.s`](opt/__16.opt.ee90978b0fe33ed4.s) | **535.043** |

Apple M4 entries report paired independent-call PMU scores.
[Selection and validation](#apple-m4-pmu-selection)

## Archived assembly cycle counts

Hardware columns report independent-call medians or matched measurements.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.1a1755892c1b60ce.s`](opt/__0.opt.1a1755892c1b60ce.s) | 1407.164 |
| [`__1.opt.f8aee0ebe896ee96.s`](opt/__1.opt.f8aee0ebe896ee96.s) | 938.333 |
| [`__2.opt.323a67e42a40ec84.s`](opt/__2.opt.323a67e42a40ec84.s) | 923.138 |
| [`__3.opt.b9cea8ab527d0604.s`](opt/__3.opt.b9cea8ab527d0604.s) | 1390.962 |
| [`__4.opt.965fbb92dd0e9443.s`](opt/__4.opt.965fbb92dd0e9443.s) | 939.086 |
| [`__5.opt.065c80b5b369bd3d.s`](opt/__5.opt.065c80b5b369bd3d.s) | 903.944 |
| [`__6.opt.d162cfad7f06fe25.s`](opt/__6.opt.d162cfad7f06fe25.s) | 897.385 |
| [`__7.opt.a9e82dc3e7dead76.s`](opt/__7.opt.a9e82dc3e7dead76.s) | 1046.198 |
| [`__8.opt.c4ea38581ff84f02.s`](opt/__8.opt.c4ea38581ff84f02.s) | 907.058 |
| [`__9.opt.543056f13a26cbeb.s`](opt/__9.opt.543056f13a26cbeb.s) | 973.293 |
| [`__10.opt.5579d15542aa65cc.s`](opt/__10.opt.5579d15542aa65cc.s) | 918.245 |
| [`__11.opt.191436b9ad452cae.s`](opt/__11.opt.191436b9ad452cae.s) | 1057.060 |
| [`__12.opt.5933a9e5d9d53bc9.s`](opt/__12.opt.5933a9e5d9d53bc9.s) | 1019.265 |
| [`__13.opt.c75aa0a540d3572e.s`](opt/__13.opt.c75aa0a540d3572e.s) | 995.566 |
| [`__14.opt.603d242f4a566bf9.s`](opt/__14.opt.603d242f4a566bf9.s) | 918.640 |
| [`__15.opt.a5e0d6877886caf8.s`](opt/__15.opt.a5e0d6877886caf8.s) | 1045.659 |
| [`__16.opt.ee90978b0fe33ed4.s`](opt/__16.opt.ee90978b0fe33ed4.s) | 864.884 |
| [`__17.opt.afb54d60fad809e2.s`](opt/__17.opt.afb54d60fad809e2.s) | 853.163 |
| [`__17.opt.0a64278d76f650ea.s`](opt/__17.opt.0a64278d76f650ea.s) | 857.571 |
| [`__18.opt.1de0df4b61adb010.s`](opt/__18.opt.1de0df4b61adb010.s) | 849.151 |
| [`__19.opt.1e8467fcc5731758.s`](opt/__19.opt.1e8467fcc5731758.s) | 844.062 |
| [`__20.opt.2e632f5edc20ada1.s`](opt/__20.opt.2e632f5edc20ada1.s) | 842.331 |
| [`__21.opt.b890d093a7fb24bc.s`](opt/__21.opt.b890d093a7fb24bc.s) | 839.007 |
| [`__22.opt.7ac7caca517702b1.s`](opt/__22.opt.7ac7caca517702b1.s) | 837.365 |

## Apple M4 PMU selection

The 2026-12-09 archive comparison covered 24
archived files, containing 24 distinct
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
| Apple M4 P-core | 24/24 | `__21.opt.b890d093a7fb24bc.s` | `b890d093a7fb24bc6c2f61b4d01e7910078b5a57922aa114099c3c15ae6274e5` | 322.715 | `__22.opt.7ac7caca517702b1.s` (322.907) |
| Apple M4 E-core | 24/24 | `__16.opt.ee90978b0fe33ed4.s` | `ee90978b0fe33ed49986f46993f1a9d42e418fa0eedcffeff8174a460a74e8e7` | 535.043 | `__17.opt.afb54d60fad809e2.s` (536.501) |

[Standalone runners and measurements](top/README.md)

The close Apple M4 P-core pair `__21.opt.b890d093a7fb24bc.s` and `__22.opt.7ac7caca517702b1.s` was rechecked in 4 panels of 71 groups with both reference and link orders. The first-to-second cycle ratios were 0.997995, 1.000515, 0.998138, 1.000971.

The close Apple M4 E-core pair `__16.opt.ee90978b0fe33ed4.s` and `__17.opt.afb54d60fad809e2.s` was rechecked in 4 panels of 71 groups with both reference and link orders. The first-to-second cycle ratios were 0.997575, 0.998616, 0.993915, 0.999029.

### SQIsign ARM64 independent-call comparison

The comparison uses the selected assembly and the original fused
`fp2_mul` from [SQIsign `f417ebd4c2c3`](https://github.com/SQISign/the-sqisign/commit/f417ebd4c2c336ad6a9feb6f9255f95fc03acc41).
The control's resolved instruction image has SHA-256 `d40a233bcb88c794d77e87e1c3a71e8b62ad2c9e29a9338e0e72e1a3fbbf0fed`.
Both functions receive the same 256 input pairs with coefficients in
$[0,2^{669})$, the common supported range. Correctness uses the
independent C reference modulo $p$ and checks the control's published
output bound separately.

The two opposite reference and link orders each used 51 accepted A/B/A
groups and the same per-core call counts as the archive comparison. The
cycle saving is relative to the paired SQIsign control.

| Target | Selected PMU cycles/call | SQIsign PMU cycles/call | Cycle saving |
| --- | ---: | ---: | ---: |
| Apple M4 P-core | 321.774 | 336.614 | +4.41% |
| Apple M4 E-core | 535.878 | 912.129 | +41.25% |
