# fe17t2p664m1_xp2a1_montsqr_ulazy2p_ucano

## ABI

Registers `x0` (`out`), `x1` (`a`) carry the arguments in order under AAPCS64. All
arguments are buffer pointers.

```c
void fe17t2p664m1_xp2a1_montsqr_ulazy2p_ucano(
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
  $[0,p)$. The result uses the input values at entry, including for exact aliases.
- The function writes the full output buffer. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__7.opt.a8d4cde348230330.s`](opt/__7.opt.a8d4cde348230330.s) | **616.195** |
| Apple M4 P-core | [`__15.opt.9fe437b580f43407.s`](opt/__15.opt.9fe437b580f43407.s) | **198.629** |
| Apple M4 E-core | [`__10.opt.b1587aeb6f789e3f.s`](opt/__10.opt.b1587aeb6f789e3f.s) | **375.341** |

## Archived assembly cycle counts

Each column reports median hardware cycles per call on the indicated CPU.
The benchmark uses independent inputs and includes call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call | Apple M4 P-core PMU cycles/call | Apple M4 E-core PMU cycles/call |
| --- | ---: | ---: | ---: |
| [`__0.opt.a9758c88b2d4fe96.s`](opt/__0.opt.a9758c88b2d4fe96.s) | 955.247 | 332.154 | 757.349 |
| [`__0.opt.553b7486ea1f0db4.s`](opt/__0.opt.553b7486ea1f0db4.s) | 959.378 | 332.655 | 758.567 |
| [`__1.opt.638e3074219bd52f.s`](opt/__1.opt.638e3074219bd52f.s) | 900.184 | 272.801 | 578.190 |
| [`__1.opt.9ef18607419a0eae.s`](opt/__1.opt.9ef18607419a0eae.s) | 894.311 | 271.170 | 594.640 |
| [`__2.opt.911fd5a041762813.s`](opt/__2.opt.911fd5a041762813.s) | 834.333 | 307.825 | 594.162 |
| [`__2.opt.f8b0d0391cd7bb15.s`](opt/__2.opt.f8b0d0391cd7bb15.s) | 849.994 | 300.617 | 587.648 |
| [`__3.opt.c4a07aa0222c70a8.s`](opt/__3.opt.c4a07aa0222c70a8.s) | 788.181 | 296.203 | 570.836 |
| [`__3.opt.6538b50e462d6b7a.s`](opt/__3.opt.6538b50e462d6b7a.s) | 798.123 | 289.884 | 565.593 |
| [`__4.opt.f01381e26f1fb03c.s`](opt/__4.opt.f01381e26f1fb03c.s) | 787.033 | 290.047 | 564.687 |
| [`__4.opt.c86000c37e88687b.s`](opt/__4.opt.c86000c37e88687b.s) | 777.240 | 290.179 | 558.812 |
| [`__5.opt.f2a919f33a19fd79.s`](opt/__5.opt.f2a919f33a19fd79.s) | 635.148 | 273.885 | 416.987 |
| [`__5.opt.69f567cc2dd35a1e.s`](opt/__5.opt.69f567cc2dd35a1e.s) | 637.708 | 276.705 | 415.921 |
| [`__6.opt.f2047472783fa59a.s`](opt/__6.opt.f2047472783fa59a.s) | 625.574 | 285.063 | 397.460 |
| [`__6.opt.54e2b7a2a3291c91.s`](opt/__6.opt.54e2b7a2a3291c91.s) | 644.048 | 282.972 | 393.537 |
| [`__7.opt.905a1d4ee197233e.s`](opt/__7.opt.905a1d4ee197233e.s) | 641.083 | 260.356 | 387.170 |
| [`__7.opt.a8d4cde348230330.s`](opt/__7.opt.a8d4cde348230330.s) | 616.195 | 262.562 | 385.722 |
| [`__8.opt.35ce9560dae38f56.s`](opt/__8.opt.35ce9560dae38f56.s) | 678.094 | 231.250 | 389.101 |
| [`__8.opt.2d7cba65ee517f0b.s`](opt/__8.opt.2d7cba65ee517f0b.s) | 672.209 | 230.679 | 387.486 |
| [`__9.opt.98636f2ddbe8f792.s`](opt/__9.opt.98636f2ddbe8f792.s) | 675.187 | 230.976 | 383.826 |
| [`__9.opt.988da3422179072f.s`](opt/__9.opt.988da3422179072f.s) | 677.052 | 227.729 | 383.762 |
| [`__10.opt.b1587aeb6f789e3f.s`](opt/__10.opt.b1587aeb6f789e3f.s) | 762.649 | 227.996 | 375.341 |
| [`__10.opt.9b9e73cc0e5f17e2.s`](opt/__10.opt.9b9e73cc0e5f17e2.s) | 755.246 | 226.355 | 375.497 |
| [`__11.opt.40af08d02622aefc.s`](opt/__11.opt.40af08d02622aefc.s) | 753.946 | 222.194 | 406.885 |
| [`__11.opt.6a5083546ae0d7d1.s`](opt/__11.opt.6a5083546ae0d7d1.s) | 770.831 | 225.514 | 401.696 |
| [`__12.opt.1aefd9f79252e433.s`](opt/__12.opt.1aefd9f79252e433.s) | 753.294 | 222.531 | 397.318 |
| [`__12.opt.011b5ecb5b9c7c6e.s`](opt/__12.opt.011b5ecb5b9c7c6e.s) | 777.251 | 219.347 | 413.624 |
| [`__12.opt.4884fcc65f93ad3e.s`](opt/__12.opt.4884fcc65f93ad3e.s) | 760.879 | 215.853 | 403.324 |
| [`__12.opt.9c1ef0418eae1ab7.s`](opt/__12.opt.9c1ef0418eae1ab7.s) | 764.758 | 216.898 | 404.010 |
| [`__12.opt.b5056e0801001317.s`](opt/__12.opt.b5056e0801001317.s) | 753.631 | 221.109 | 406.329 |
| [`__13.opt.c0c2602b2a1b4f2f.s`](opt/__13.opt.c0c2602b2a1b4f2f.s) | 1,890.187 | 208.993 | 591.036 |
| [`__14.opt.c171f4cc66e75745.s`](opt/__14.opt.c171f4cc66e75745.s) | 1,901.479 | 206.961 | 593.865 |
| [`__14.opt.fef61fe31ee6a37f.s`](opt/__14.opt.fef61fe31ee6a37f.s) | 1,899.549 | 207.689 | 593.709 |
| [`__15.opt.3fe40de0204f059b.s`](opt/__15.opt.3fe40de0204f059b.s) | 1,823.237 | 200.243 | 570.929 |
| [`__15.opt.46df054f948afef3.s`](opt/__15.opt.46df054f948afef3.s) | 1,827.118 | 203.100 | 587.431 |
| [`__15.opt.4ea6b5cb0c9b8133.s`](opt/__15.opt.4ea6b5cb0c9b8133.s) | 1,825.940 | 202.784 | 576.137 |
| [`__15.opt.5392159c3dbf7872.s`](opt/__15.opt.5392159c3dbf7872.s) | 1,823.168 | 200.718 | 586.649 |
| [`__15.opt.5bcf0940f20697e2.s`](opt/__15.opt.5bcf0940f20697e2.s) | 1,827.151 | 204.144 | 587.787 |
| [`__15.opt.64427ede3c36be2a.s`](opt/__15.opt.64427ede3c36be2a.s) | 1,822.971 | 200.096 | 578.507 |
| [`__15.opt.692228e6f0318574.s`](opt/__15.opt.692228e6f0318574.s) | 1,826.558 | 202.213 | 581.445 |
| [`__15.opt.77c209123aa0753a.s`](opt/__15.opt.77c209123aa0753a.s) | 1,822.956 | 199.446 | 571.435 |
| [`__15.opt.9e9be83b7a42e430.s`](opt/__15.opt.9e9be83b7a42e430.s) | 1,822.609 | 200.965 | 585.203 |
| [`__15.opt.9fe437b580f43407.s`](opt/__15.opt.9fe437b580f43407.s) | 1,822.664 | 198.629 | 572.866 |
| [`__15.opt.b63e5b1608fb41b4.s`](opt/__15.opt.b63e5b1608fb41b4.s) | 1,822.345 | 202.145 | 587.152 |
| [`__15.opt.b913a41a2386c488.s`](opt/__15.opt.b913a41a2386c488.s) | 1,823.154 | 199.457 | 575.093 |
| [`__15.opt.c703712e3665c550.s`](opt/__15.opt.c703712e3665c550.s) | 1,822.799 | 200.493 | 583.205 |
| [`__15.opt.d703348e656af9fa.s`](opt/__15.opt.d703348e656af9fa.s) | 1,823.001 | 200.492 | 581.899 |
