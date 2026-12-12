# fe27t2p500m1_xp2a1_montsqr_ulazy2p_ucano

## ABI

Registers `x0` (`out`), `x1` (`a`) carry the arguments in order under AAPCS64. All
arguments are buffer pointers.

```c
void fe27t2p500m1_xp2a1_montsqr_ulazy2p_ucano(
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
  $[0,p)$. The result uses the input values at entry, including for exact aliases.
- The function writes the full output buffer. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__20.opt.8f4258098f7adcd8.s`](opt/__20.opt.8f4258098f7adcd8.s) | **420.893** |
| Apple M4 P-core | [`__19.opt.5958257a629795dd.s`](opt/__19.opt.5958257a629795dd.s) | **116.106** |
| Apple M4 E-core | [`__20.opt.8f4258098f7adcd8.s`](opt/__20.opt.8f4258098f7adcd8.s) | **234.894** |

The Pi 5 comparison used 31 samples of 32,768 calls per archive. The archive
with the lowest median became the default. The Pi 5 value above comes from a
separate run of 51 samples of 1,000,000 calls. The Apple M4 selections used
paired PMU comparisons.

## Archived assembly cycle counts

Each column reports median hardware cycles per call on the indicated CPU.
The benchmark uses independent inputs and includes call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call | Apple M4 P-core PMU cycles/call | Apple M4 E-core PMU cycles/call |
| --- | ---: | ---: | ---: |
| [`__0.opt.ff1819199a4f16a4.s`](opt/__0.opt.ff1819199a4f16a4.s) | 597.678 | 206.763 | 462.893 |
| [`__0.opt.8631446b69ff07ea.s`](opt/__0.opt.8631446b69ff07ea.s) | 599.081 | 206.086 | 454.431 |
| [`__1.opt.7a23d7bc9c151d59.s`](opt/__1.opt.7a23d7bc9c151d59.s) | 579.011 | 167.275 | 367.293 |
| [`__1.opt.50cd234dbe4c704b.s`](opt/__1.opt.50cd234dbe4c704b.s) | 575.478 | 167.731 | 369.608 |
| [`__2.opt.9286d882b1640ae3.s`](opt/__2.opt.9286d882b1640ae3.s) | 577.726 | 188.360 | 365.953 |
| [`__2.opt.cc83e91a1defa4a2.s`](opt/__2.opt.cc83e91a1defa4a2.s) | 578.697 | 188.687 | 362.072 |
| [`__3.opt.aecb55762b4e13b3.s`](opt/__3.opt.aecb55762b4e13b3.s) | 527.443 | 181.954 | 353.581 |
| [`__3.opt.01e61a814ac8a68d.s`](opt/__3.opt.01e61a814ac8a68d.s) | 521.056 | 180.486 | 356.629 |
| [`__4.opt.f6610434375d8da8.s`](opt/__4.opt.f6610434375d8da8.s) | 509.599 | 179.062 | 349.604 |
| [`__4.opt.b564c4d1948ce6fa.s`](opt/__4.opt.b564c4d1948ce6fa.s) | 519.191 | 186.634 | 350.321 |
| [`__5.opt.b2c20c7b022c2052.s`](opt/__5.opt.b2c20c7b022c2052.s) | 513.408 | 174.338 | 353.213 |
| [`__5.opt.abc0129f13d46bc8.s`](opt/__5.opt.abc0129f13d46bc8.s) | 512.157 | 178.100 | 353.674 |
| [`__6.opt.3fc16f24233ad060.s`](opt/__6.opt.3fc16f24233ad060.s) | 504.176 | 173.904 | 349.474 |
| [`__6.opt.2aed7c11a605ba39.s`](opt/__6.opt.2aed7c11a605ba39.s) | 516.776 | 175.888 | 351.457 |
| [`__7.opt.02a0768fe97c7ba0.s`](opt/__7.opt.02a0768fe97c7ba0.s) | 501.960 | 177.402 | 355.645 |
| [`__7.opt.ec0eb9644c9fe323.s`](opt/__7.opt.ec0eb9644c9fe323.s) | 524.707 | 178.565 | 361.197 |
| [`__8.opt.6aef46be44ed4f53.s`](opt/__8.opt.6aef46be44ed4f53.s) | 476.930 | 181.658 | 333.312 |
| [`__8.opt.2ae87ab8500d3ba9.s`](opt/__8.opt.2ae87ab8500d3ba9.s) | 471.854 | 181.513 | 332.698 |
| [`__9.opt.8bad39cd905ed58b.s`](opt/__9.opt.8bad39cd905ed58b.s) | 471.892 | 180.070 | 329.904 |
| [`__9.opt.5a93c05997c132ea.s`](opt/__9.opt.5a93c05997c132ea.s) | 466.725 | 181.873 | 330.704 |
| [`__10.opt.b32a087a41241df7.s`](opt/__10.opt.b32a087a41241df7.s) | 481.949 | 178.211 | 333.117 |
| [`__10.opt.68b59c2da48cb244.s`](opt/__10.opt.68b59c2da48cb244.s) | 460.699 | 180.329 | 328.921 |
| [`__11.opt.3ae1c14172f08978.s`](opt/__11.opt.3ae1c14172f08978.s) | 477.839 | 150.669 | 311.862 |
| [`__11.opt.0d4fd869b92c0007.s`](opt/__11.opt.0d4fd869b92c0007.s) | 483.007 | 150.185 | 318.617 |
| [`__12.opt.bec3e5e255cb7d88.s`](opt/__12.opt.bec3e5e255cb7d88.s) | 466.813 | 137.568 | 277.739 |
| [`__12.opt.91828b088a1d1bc6.s`](opt/__12.opt.91828b088a1d1bc6.s) | 472.264 | 137.403 | 278.945 |
| [`__13.opt.dd437827ba929d5d.s`](opt/__13.opt.dd437827ba929d5d.s) | 463.345 | 133.198 | 278.768 |
| [`__13.opt.b28444b3f172a897.s`](opt/__13.opt.b28444b3f172a897.s) | 466.576 | 132.236 | 280.001 |
| [`__14.opt.242edde6111f5a0a.s`](opt/__14.opt.242edde6111f5a0a.s) | 461.706 | 128.279 | 264.623 |
| [`__14.opt.b43c94160b59ba50.s`](opt/__14.opt.b43c94160b59ba50.s) | 457.293 | 129.343 | 261.657 |
| [`__15.opt.6f34348ccbacbe3d.s`](opt/__15.opt.6f34348ccbacbe3d.s) | 437.992 | 126.909 | 252.161 |
| [`__16.opt.1844534391df89d6.s`](opt/__16.opt.1844534391df89d6.s) | 460.351 | 126.568 | 261.422 |
| [`__17.opt.730043136f1690c6.s`](opt/__17.opt.730043136f1690c6.s) | 1,021.953 | 121.649 | 340.488 |
| [`__18.opt.b08fd2f27f54a9c2.s`](opt/__18.opt.b08fd2f27f54a9c2.s) | 1,024.214 | 118.569 | 337.874 |
| [`__19.opt.5958257a629795dd.s`](opt/__19.opt.5958257a629795dd.s) | 1,038.020 | 116.106 | 348.439 |
| [`__20.opt.8f4258098f7adcd8.s`](opt/__20.opt.8f4258098f7adcd8.s) | 420.893 | 118.606 | 234.894 |
