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
| Cortex-A76 | [`__22.opt.7ac7caca517702b1.s`](opt/__22.opt.7ac7caca517702b1.s) | **837.369** |
| Apple M4 P-core | [`__21.opt.b890d093a7fb24bc.s`](opt/__21.opt.b890d093a7fb24bc.s) | **323.346** |
| Apple M4 E-core | [`__16.opt.ee90978b0fe33ed4.s`](opt/__16.opt.ee90978b0fe33ed4.s) | **538.780** |

## Archived assembly cycle counts

Each column reports median hardware cycles per call on the indicated CPU.
The benchmark uses independent inputs and includes call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call | Apple M4 P-core PMU cycles/call | Apple M4 E-core PMU cycles/call |
| --- | ---: | ---: | ---: |
| [`__0.opt.1a1755892c1b60ce.s`](opt/__0.opt.1a1755892c1b60ce.s) | 1,403.719 | 483.151 | 1,135.182 |
| [`__1.opt.f8aee0ebe896ee96.s`](opt/__1.opt.f8aee0ebe896ee96.s) | 937.870 | 385.367 | 594.179 |
| [`__2.opt.323a67e42a40ec84.s`](opt/__2.opt.323a67e42a40ec84.s) | 923.077 | 380.099 | 590.772 |
| [`__3.opt.b9cea8ab527d0604.s`](opt/__3.opt.b9cea8ab527d0604.s) | 1,392.684 | 475.567 | 1,132.214 |
| [`__4.opt.965fbb92dd0e9443.s`](opt/__4.opt.965fbb92dd0e9443.s) | 939.100 | 387.755 | 609.889 |
| [`__5.opt.065c80b5b369bd3d.s`](opt/__5.opt.065c80b5b369bd3d.s) | 903.873 | 394.502 | 553.219 |
| [`__6.opt.d162cfad7f06fe25.s`](opt/__6.opt.d162cfad7f06fe25.s) | 897.358 | 394.539 | 552.984 |
| [`__7.opt.a9e82dc3e7dead76.s`](opt/__7.opt.a9e82dc3e7dead76.s) | 1,046.246 | 394.190 | 548.646 |
| [`__8.opt.c4ea38581ff84f02.s`](opt/__8.opt.c4ea38581ff84f02.s) | 907.547 | 394.359 | 551.451 |
| [`__9.opt.543056f13a26cbeb.s`](opt/__9.opt.543056f13a26cbeb.s) | 973.235 | 407.887 | 562.017 |
| [`__10.opt.5579d15542aa65cc.s`](opt/__10.opt.5579d15542aa65cc.s) | 917.964 | 395.844 | 557.714 |
| [`__11.opt.191436b9ad452cae.s`](opt/__11.opt.191436b9ad452cae.s) | 1,054.932 | 565.884 | 716.626 |
| [`__12.opt.5933a9e5d9d53bc9.s`](opt/__12.opt.5933a9e5d9d53bc9.s) | 1,019.287 | 422.769 | 634.758 |
| [`__13.opt.c75aa0a540d3572e.s`](opt/__13.opt.c75aa0a540d3572e.s) | 998.126 | 402.710 | 634.687 |
| [`__14.opt.603d242f4a566bf9.s`](opt/__14.opt.603d242f4a566bf9.s) | 918.799 | 393.143 | 566.086 |
| [`__15.opt.a5e0d6877886caf8.s`](opt/__15.opt.a5e0d6877886caf8.s) | 1,044.191 | 472.308 | 695.715 |
| [`__16.opt.ee90978b0fe33ed4.s`](opt/__16.opt.ee90978b0fe33ed4.s) | 864.843 | 357.065 | 538.780 |
| [`__17.opt.afb54d60fad809e2.s`](opt/__17.opt.afb54d60fad809e2.s) | 852.911 | 346.005 | 540.942 |
| [`__17.opt.0a64278d76f650ea.s`](opt/__17.opt.0a64278d76f650ea.s) | 857.473 | 350.584 | 541.571 |
| [`__18.opt.1de0df4b61adb010.s`](opt/__18.opt.1de0df4b61adb010.s) | 849.035 | 343.454 | 549.403 |
| [`__19.opt.1e8467fcc5731758.s`](opt/__19.opt.1e8467fcc5731758.s) | 843.856 | 325.484 | 546.450 |
| [`__20.opt.2e632f5edc20ada1.s`](opt/__20.opt.2e632f5edc20ada1.s) | 842.012 | 324.833 | 553.778 |
| [`__21.opt.b890d093a7fb24bc.s`](opt/__21.opt.b890d093a7fb24bc.s) | 838.871 | 323.346 | 548.389 |
| [`__22.opt.7ac7caca517702b1.s`](opt/__22.opt.7ac7caca517702b1.s) | 837.369 | 322.557 | 549.932 |
