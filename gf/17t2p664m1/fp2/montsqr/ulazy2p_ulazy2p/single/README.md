# fe17t2p664m1_xp2a1_montsqr_ulazy2p_ulazy2p

## ABI

Registers `x0` (`out`), `x1` (`a`) carry the arguments in order under AAPCS64. All
arguments are buffer pointers.

```c
void fe17t2p664m1_xp2a1_montsqr_ulazy2p_ulazy2p(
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
  $[0,2p)$. The result uses the input values at entry, including for exact aliases.
- The function writes the full output buffer. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__6.opt.4a753eb353a88c9c.s`](opt/__6.opt.4a753eb353a88c9c.s) | **581.029** |
| Apple M4 P-core | [`__18.opt.65c54e05f2793cdb.s`](opt/__18.opt.65c54e05f2793cdb.s) | **190.559** |
| Apple M4 E-core | [`__17.opt.4e1dffd4f4e11cad.s`](opt/__17.opt.4e1dffd4f4e11cad.s) | **352.741** |

## Archived assembly cycle counts

Each column reports median hardware cycles per call on the indicated CPU.
The benchmark uses independent inputs and includes call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call | Apple M4 P-core PMU cycles/call | Apple M4 E-core PMU cycles/call |
| --- | ---: | ---: | ---: |
| [`__0.opt.9481aa69d527ebe1.s`](opt/__0.opt.9481aa69d527ebe1.s) | 933.699 | 312.249 | 739.671 |
| [`__1.opt.1d498c652554c4f6.s`](opt/__1.opt.1d498c652554c4f6.s) | 594.233 | 248.100 | 370.133 |
| [`__2.opt.0f1942389f5226dc.s`](opt/__2.opt.0f1942389f5226dc.s) | 592.157 | 244.291 | 371.071 |
| [`__3.opt.c41808fc068a0a12.s`](opt/__3.opt.c41808fc068a0a12.s) | 722.273 | 217.154 | 386.262 |
| [`__3.opt.72e2701c88db0ecb.s`](opt/__3.opt.72e2701c88db0ecb.s) | 745.926 | 211.741 | 427.614 |
| [`__3.opt.8e8ee5b32dedaee3.s`](opt/__3.opt.8e8ee5b32dedaee3.s) | 745.610 | 210.246 | 429.113 |
| [`__3.opt.a66b4ebae9ec71e7.s`](opt/__3.opt.a66b4ebae9ec71e7.s) | 750.592 | 212.551 | 436.732 |
| [`__4.opt.1f8154a5afe25f2e.s`](opt/__4.opt.1f8154a5afe25f2e.s) | 749.939 | 266.975 | 529.398 |
| [`__5.opt.c202d2d551b13796.s`](opt/__5.opt.c202d2d551b13796.s) | 611.109 | 255.884 | 396.481 |
| [`__6.opt.4a753eb353a88c9c.s`](opt/__6.opt.4a753eb353a88c9c.s) | 581.029 | 243.550 | 362.289 |
| [`__7.opt.a221f2d3a3963860.s`](opt/__7.opt.a221f2d3a3963860.s) | 661.145 | 273.922 | 429.482 |
| [`__8.opt.5b3eb9b4051f7d35.s`](opt/__8.opt.5b3eb9b4051f7d35.s) | 637.082 | 223.312 | 369.522 |
| [`__9.opt.9d912ce249b8b679.s`](opt/__9.opt.9d912ce249b8b679.s) | 1,120.375 | 313.614 | 573.074 |
| [`__10.opt.075cc206ec1ae88c.s`](opt/__10.opt.075cc206ec1ae88c.s) | 646.920 | 280.904 | 435.843 |
| [`__11.opt.b2946b7b97045cd3.s`](opt/__11.opt.b2946b7b97045cd3.s) | 595.263 | 248.217 | 372.281 |
| [`__12.opt.eb94cd40022f715c.s`](opt/__12.opt.eb94cd40022f715c.s) | 593.572 | 249.087 | 372.245 |
| [`__13.opt.02c5de5db454d3fa.s`](opt/__13.opt.02c5de5db454d3fa.s) | 600.337 | 266.213 | 377.201 |
| [`__14.opt.087a942ddda1aad1.s`](opt/__14.opt.087a942ddda1aad1.s) | 602.480 | 246.882 | 379.419 |
| [`__15.opt.86d2128dac9ac810.s`](opt/__15.opt.86d2128dac9ac810.s) | 729.804 | 218.283 | 358.847 |
| [`__15.opt.71f7a998b837864c.s`](opt/__15.opt.71f7a998b837864c.s) | 720.715 | 215.393 | 356.758 |
| [`__16.opt.c62fa57e4d0f54c5.s`](opt/__16.opt.c62fa57e4d0f54c5.s) | 1,893.254 | 200.898 | 578.073 |
| [`__17.opt.4e1dffd4f4e11cad.s`](opt/__17.opt.4e1dffd4f4e11cad.s) | 742.730 | 221.660 | 352.741 |
| [`__18.opt.01f1ddb283b4008c.s`](opt/__18.opt.01f1ddb283b4008c.s) | 1,810.447 | 191.017 | 559.763 |
| [`__18.opt.18426525c42b43f2.s`](opt/__18.opt.18426525c42b43f2.s) | 1,810.253 | 190.866 | 562.321 |
| [`__18.opt.65c54e05f2793cdb.s`](opt/__18.opt.65c54e05f2793cdb.s) | 1,810.894 | 190.559 | 558.586 |
| [`__18.opt.7ef23f2b5790f4c2.s`](opt/__18.opt.7ef23f2b5790f4c2.s) | 1,820.086 | 193.090 | 554.072 |
| [`__18.opt.80d51263bc98b609.s`](opt/__18.opt.80d51263bc98b609.s) | 1,815.926 | 193.221 | 566.571 |
| [`__18.opt.8f16215d1d1eec97.s`](opt/__18.opt.8f16215d1d1eec97.s) | 1,815.710 | 193.147 | 565.635 |
| [`__18.opt.91f96124fe705de8.s`](opt/__18.opt.91f96124fe705de8.s) | 1,816.227 | 192.031 | 568.717 |
| [`__18.opt.9258cf5ddc8aff0c.s`](opt/__18.opt.9258cf5ddc8aff0c.s) | 1,818.976 | 193.588 | 552.440 |
| [`__18.opt.a2003253a57b95bf.s`](opt/__18.opt.a2003253a57b95bf.s) | 1,810.308 | 191.619 | 561.953 |
| [`__18.opt.bc583028613d77f0.s`](opt/__18.opt.bc583028613d77f0.s) | 1,821.790 | 195.492 | 571.109 |
| [`__18.opt.d85f0f02680a9110.s`](opt/__18.opt.d85f0f02680a9110.s) | 1,821.312 | 196.211 | 563.730 |
| [`__18.opt.df4c01c74f1a2372.s`](opt/__18.opt.df4c01c74f1a2372.s) | 1,816.245 | 192.681 | 567.474 |
| [`__18.opt.ef6d9a6947aa234e.s`](opt/__18.opt.ef6d9a6947aa234e.s) | 1,820.700 | 194.210 | 562.192 |
| [`__18.opt.fa8e9ce4fd5b83fe.s`](opt/__18.opt.fa8e9ce4fd5b83fe.s) | 1,820.609 | 194.876 | 560.708 |
