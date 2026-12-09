# Fp2 Montgomery multiplication with lazy output

## ABI

Registers `x0` (`out`), `x1` (`a`), `x2` (`b`) carry the arguments in order under
AAPCS64. All arguments are buffer pointers.

```c
void fe3t2p324m1_xp2a1_montmul_ulazy2p_ulazy2p(
    uint64_t out[12],
    const uint64_t a[12],
    const uint64_t b[12]);
```

Work in $\mathbb F_p[i]$ with $p=3\cdot 2^{324} - 1$ and $i^2=-1$. An Fp2 element stores
the real coefficient followed by the coefficient of $i$, with 6 little-endian 64-bit
limbs each. The Montgomery radix is $R=2^{384}$.

### Preconditions

- Each pointer covers 96 valid bytes, readable for input and writable for output, with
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
| Cortex-A76 | [`__18.opt.a19c46c0f8923679.s`](opt/__18.opt.a19c46c0f8923679.s) | **223.548** |
| Apple M4 P-core | [`__15.opt.10bd2ddb2b83188a.s`](opt/__15.opt.10bd2ddb2b83188a.s) | **87.367** |
| Apple M4 E-core | [`__3.opt.0f766c22ab122f83.s`](opt/__3.opt.0f766c22ab122f83.s) | **149.623** |

Apple M4 entries report paired independent-call PMU scores.
[Selection and validation](#apple-m4-pmu-selection)

## Archived assembly cycle counts

Hardware columns report independent-call medians or matched measurements.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.0c3ccafe862b09ac.s`](opt/__0.opt.0c3ccafe862b09ac.s) | 344.734 |
| [`__1.opt.6e540923d530b58e.s`](opt/__1.opt.6e540923d530b58e.s) | 258.409 |
| [`__2.opt.c46028770a1b931d.s`](opt/__2.opt.c46028770a1b931d.s) | 285.221 |
| [`__3.opt.0f766c22ab122f83.s`](opt/__3.opt.0f766c22ab122f83.s) | 255.566 |
| [`__4.opt.c39e43966152ca2a.s`](opt/__4.opt.c39e43966152ca2a.s) | 270.786 |
| [`__5.opt.37d88f2a885b0d95.s`](opt/__5.opt.37d88f2a885b0d95.s) | 254.529 |
| [`__5.opt.d5ddc32c1416a8f4.s`](opt/__5.opt.d5ddc32c1416a8f4.s) | 252.903 |
| [`__6.opt.ee072fe623fffb0f.s`](opt/__6.opt.ee072fe623fffb0f.s) | 274.746 |
| [`__7.opt.efc3d7e65b4cb031.s`](opt/__7.opt.efc3d7e65b4cb031.s) | 272.229 |
| [`__8.opt.64d4b6f03d7249d2.s`](opt/__8.opt.64d4b6f03d7249d2.s) | 289.810 |
| [`__9.opt.787fd4b756d07239.s`](opt/__9.opt.787fd4b756d07239.s) | 253.679 |
| [`__10.opt.d78dc04c2b593278.s`](opt/__10.opt.d78dc04c2b593278.s) | 309.282 |
| [`__11.opt.5f233c150354457b.s`](opt/__11.opt.5f233c150354457b.s) | 323.874 |
| [`__12.opt.14d164506c4e9293.s`](opt/__12.opt.14d164506c4e9293.s) | 281.049 |
| [`__13.opt.489971c0ee312546.s`](opt/__13.opt.489971c0ee312546.s) | 275.526 |
| [`__14.opt.3577006afcb977e1.s`](opt/__14.opt.3577006afcb977e1.s) | 256.639 |
| [`__15.opt.10bd2ddb2b83188a.s`](opt/__15.opt.10bd2ddb2b83188a.s) | 276.865 |
| [`__16.opt.2270b2cd83792671.s`](opt/__16.opt.2270b2cd83792671.s) | 243.333 |
| [`__17.opt.219f5f23e96ef30d.s`](opt/__17.opt.219f5f23e96ef30d.s) | 230.750 |
| [`__17.opt.250adf8f2d05e310.s`](opt/__17.opt.250adf8f2d05e310.s) | 235.210 |
| [`__17.opt.26e944b3c581d120.s`](opt/__17.opt.26e944b3c581d120.s) | 227.910 |
| [`__18.opt.a19c46c0f8923679.s`](opt/__18.opt.a19c46c0f8923679.s) | 223.548 |

## Apple M4 PMU selection

The 2026-12-09 archive comparison covered 22
archived files, containing 22 distinct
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
| Apple M4 P-core | 22/22 | `__15.opt.10bd2ddb2b83188a.s` | `10bd2ddb2b83188a30c5ada616463f35bfdedecfc31ba0d10f03eb68c6bb68c0` | 87.367 | `__13.opt.489971c0ee312546.s` (87.597) |
| Apple M4 E-core | 22/22 | `__3.opt.0f766c22ab122f83.s` | `0f766c22ab122f833addd019464affccca71f1b2931df8bfd137f55203904c40` | 149.623 | `__9.opt.787fd4b756d07239.s` (150.942) |

[Standalone runners and measurements](top/README.md)

The close Apple M4 P-core pair `__15.opt.10bd2ddb2b83188a.s` and `__13.opt.489971c0ee312546.s` was rechecked in 4 panels of 71 groups with both reference and link orders. The first-to-second cycle ratios were 0.997671, 0.995942, 0.998008, 0.997850.

### SQIsign ARM64 independent-call comparison

The comparison uses the selected assembly and the original fused
`fp2_mul` from [SQIsign `f417ebd4c2c3`](https://github.com/SQISign/the-sqisign/commit/f417ebd4c2c336ad6a9feb6f9255f95fc03acc41).
The control's resolved instruction image has SHA-256 `9d099c3ffe0e9d9d3beee0389d243f549d98afe3d7afa80c181fc228fe28a70a`.
Both functions receive the same 256 input pairs with coefficients in
$[0,2^{326})$, the common supported range. Correctness uses the
independent C reference modulo $p$ and checks the control's published
output bound separately.

The two opposite reference and link orders each used 51 accepted A/B/A
groups and the same per-core call counts as the archive comparison. The
cycle saving is relative to the paired SQIsign control.

| Target | Selected PMU cycles/call | SQIsign PMU cycles/call | Cycle saving |
| --- | ---: | ---: | ---: |
| Apple M4 P-core | 87.241 | 119.099 | +26.75% |
| Apple M4 E-core | 149.262 | 324.228 | +53.96% |
