# fe27t2p500m1_xp2a1_montsqr_ulazy2p_ulazy2p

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

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__18.opt.1a29672d2de322fc.s`](opt/__18.opt.1a29672d2de322fc.s) | **406.091** |
| Apple M4 P-core | [`__17.opt.221a126d60f7d6aa.s`](opt/__17.opt.221a126d60f7d6aa.s) | **111.323** |
| Apple M4 E-core | [`__18.opt.1a29672d2de322fc.s`](opt/__18.opt.1a29672d2de322fc.s) | **228.569** |

The Pi 5 comparison used 31 samples of 32,768 calls per archive. The archive
with the lowest median became the default. The Pi 5 value above comes from a
separate run of 51 samples of 1,000,000 calls. The Apple M4 selections used
paired PMU comparisons.

## Archived assembly cycle counts

Each column reports median hardware cycles per call on the indicated CPU.
The benchmark uses independent inputs and includes call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call | Apple M4 P-core PMU cycles/call | Apple M4 E-core PMU cycles/call |
| --- | ---: | ---: | ---: |
| [`__0.opt.d4de2f3fe908f4ef.s`](opt/__0.opt.d4de2f3fe908f4ef.s) | 578.962 | 196.540 | 447.766 |
| [`__1.opt.725a48ce2d6afce2.s`](opt/__1.opt.725a48ce2d6afce2.s) | 451.655 | 156.969 | 309.997 |
| [`__2.opt.aa4a19c23ec0f7a1.s`](opt/__2.opt.aa4a19c23ec0f7a1.s) | 444.299 | 156.753 | 310.988 |
| [`__3.opt.a26760bddf02b35a.s`](opt/__3.opt.a26760bddf02b35a.s) | 447.560 | 154.443 | 312.291 |
| [`__4.opt.035f43c41b86d638.s`](opt/__4.opt.035f43c41b86d638.s) | 453.371 | 131.211 | 266.212 |
| [`__5.opt.4d4aa7b250f6aaaf.s`](opt/__5.opt.4d4aa7b250f6aaaf.s) | 438.002 | 157.456 | 303.920 |
| [`__6.opt.407dcd0529a5ea0e.s`](opt/__6.opt.407dcd0529a5ea0e.s) | 433.377 | 153.787 | 306.435 |
| [`__7.opt.a065feef7fcd3841.s`](opt/__7.opt.a065feef7fcd3841.s) | 436.842 | 157.281 | 301.484 |
| [`__8.opt.656a8ff746314a9d.s`](opt/__8.opt.656a8ff746314a9d.s) | 425.458 | 125.321 | 251.819 |
| [`__9.opt.cc3415ed78e65a86.s`](opt/__9.opt.cc3415ed78e65a86.s) | 435.139 | 124.156 | 254.616 |
| [`__10.opt.49a56a64ce1890a6.s`](opt/__10.opt.49a56a64ce1890a6.s) | 426.142 | 124.222 | 249.490 |
| [`__11.opt.dac0666d5e375c94.s`](opt/__11.opt.dac0666d5e375c94.s) | 436.807 | 126.899 | 267.309 |
| [`__12.opt.a2cd60e2438cfe24.s`](opt/__12.opt.a2cd60e2438cfe24.s) | 493.041 | 171.380 | 318.790 |
| [`__13.opt.0e2101c358ebe897.s`](opt/__13.opt.0e2101c358ebe897.s) | 617.251 | 202.620 | 341.435 |
| [`__14.opt.67d2f90b774f5138.s`](opt/__14.opt.67d2f90b774f5138.s) | 425.941 | 125.367 | 247.604 |
| [`__15.opt.fef7a6191c0b62dd.s`](opt/__15.opt.fef7a6191c0b62dd.s) | 423.200 | 124.781 | 239.981 |
| [`__16.opt.ab932da936e3d267.s`](opt/__16.opt.ab932da936e3d267.s) | 1,008.019 | 115.474 | 315.413 |
| [`__17.opt.221a126d60f7d6aa.s`](opt/__17.opt.221a126d60f7d6aa.s) | 1,019.518 | 111.323 | 326.101 |
| [`__18.opt.1a29672d2de322fc.s`](opt/__18.opt.1a29672d2de322fc.s) | 406.091 | 122.642 | 228.569 |
