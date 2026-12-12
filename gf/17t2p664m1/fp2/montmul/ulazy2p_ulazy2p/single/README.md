# fe17t2p664m1_xp2a1_montmul_ulazy2p_ulazy2p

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

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__22.opt.7ac7caca517702b1.s`](opt/__22.opt.7ac7caca517702b1.s) | **837.365** |
| Apple M4 P-core | [`__21.opt.b890d093a7fb24bc.s`](opt/__21.opt.b890d093a7fb24bc.s) | **322.715** |
| Apple M4 E-core | [`__16.opt.ee90978b0fe33ed4.s`](opt/__16.opt.ee90978b0fe33ed4.s) | **535.043** |

## Archived assembly cycle counts

Hardware columns report independent-call medians or matched measurements.
An em dash marks an unavailable measurement.

| Archived assembly | Cortex-A76 hardware cycles/call | Apple M4 P-core PMU cycles/call | Apple M4 E-core PMU cycles/call |
| --- | ---: | ---: | ---: |
| [`__0.opt.1a1755892c1b60ce.s`](opt/__0.opt.1a1755892c1b60ce.s) | 1407.164 | — | — |
| [`__1.opt.f8aee0ebe896ee96.s`](opt/__1.opt.f8aee0ebe896ee96.s) | 938.333 | — | — |
| [`__2.opt.323a67e42a40ec84.s`](opt/__2.opt.323a67e42a40ec84.s) | 923.138 | — | — |
| [`__3.opt.b9cea8ab527d0604.s`](opt/__3.opt.b9cea8ab527d0604.s) | 1390.962 | — | — |
| [`__4.opt.965fbb92dd0e9443.s`](opt/__4.opt.965fbb92dd0e9443.s) | 939.086 | — | — |
| [`__5.opt.065c80b5b369bd3d.s`](opt/__5.opt.065c80b5b369bd3d.s) | 903.944 | — | — |
| [`__6.opt.d162cfad7f06fe25.s`](opt/__6.opt.d162cfad7f06fe25.s) | 897.385 | — | — |
| [`__7.opt.a9e82dc3e7dead76.s`](opt/__7.opt.a9e82dc3e7dead76.s) | 1046.198 | — | — |
| [`__8.opt.c4ea38581ff84f02.s`](opt/__8.opt.c4ea38581ff84f02.s) | 907.058 | — | — |
| [`__9.opt.543056f13a26cbeb.s`](opt/__9.opt.543056f13a26cbeb.s) | 973.293 | — | — |
| [`__10.opt.5579d15542aa65cc.s`](opt/__10.opt.5579d15542aa65cc.s) | 918.245 | — | — |
| [`__11.opt.191436b9ad452cae.s`](opt/__11.opt.191436b9ad452cae.s) | 1057.060 | — | — |
| [`__12.opt.5933a9e5d9d53bc9.s`](opt/__12.opt.5933a9e5d9d53bc9.s) | 1019.265 | — | — |
| [`__13.opt.c75aa0a540d3572e.s`](opt/__13.opt.c75aa0a540d3572e.s) | 995.566 | — | — |
| [`__14.opt.603d242f4a566bf9.s`](opt/__14.opt.603d242f4a566bf9.s) | 918.640 | — | — |
| [`__15.opt.a5e0d6877886caf8.s`](opt/__15.opt.a5e0d6877886caf8.s) | 1045.659 | — | — |
| [`__16.opt.ee90978b0fe33ed4.s`](opt/__16.opt.ee90978b0fe33ed4.s) | 864.884 | — | 535.043 |
| [`__17.opt.afb54d60fad809e2.s`](opt/__17.opt.afb54d60fad809e2.s) | 853.163 | — | 536.501 |
| [`__17.opt.0a64278d76f650ea.s`](opt/__17.opt.0a64278d76f650ea.s) | 857.571 | — | — |
| [`__18.opt.1de0df4b61adb010.s`](opt/__18.opt.1de0df4b61adb010.s) | 849.151 | — | — |
| [`__19.opt.1e8467fcc5731758.s`](opt/__19.opt.1e8467fcc5731758.s) | 844.062 | — | — |
| [`__20.opt.2e632f5edc20ada1.s`](opt/__20.opt.2e632f5edc20ada1.s) | 842.331 | — | — |
| [`__21.opt.b890d093a7fb24bc.s`](opt/__21.opt.b890d093a7fb24bc.s) | 839.007 | 322.715 | — |
| [`__22.opt.7ac7caca517702b1.s`](opt/__22.opt.7ac7caca517702b1.s) | 837.365 | 322.907 | — |
