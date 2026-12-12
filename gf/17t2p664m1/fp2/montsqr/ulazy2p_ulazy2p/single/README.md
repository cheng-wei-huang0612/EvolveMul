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
| Cortex-A76 | [`__6.opt.4a753eb353a88c9c.s`](opt/__6.opt.4a753eb353a88c9c.s) | **580.782** |
| Apple M4 P-core | [`__18.opt.65c54e05f2793cdb.s`](opt/__18.opt.65c54e05f2793cdb.s) | **190.937** |
| Apple M4 E-core | [`__17.opt.4e1dffd4f4e11cad.s`](opt/__17.opt.4e1dffd4f4e11cad.s) | **350.332** |

## Archived assembly cycle counts

Hardware columns report independent-call medians or matched measurements.
An em dash marks an unavailable measurement.

| Archived assembly | Cortex-A76 hardware cycles/call | Apple M4 P-core PMU cycles/call | Apple M4 E-core PMU cycles/call |
| --- | ---: | ---: | ---: |
| [`__0.opt.9481aa69d527ebe1.s`](opt/__0.opt.9481aa69d527ebe1.s) | 939.359 | — | — |
| [`__1.opt.1d498c652554c4f6.s`](opt/__1.opt.1d498c652554c4f6.s) | 593.110 | — | — |
| [`__2.opt.0f1942389f5226dc.s`](opt/__2.opt.0f1942389f5226dc.s) | 591.934 | — | — |
| [`__3.opt.c41808fc068a0a12.s`](opt/__3.opt.c41808fc068a0a12.s) | 722.270 | 216.366 | — |
| [`__3.opt.72e2701c88db0ecb.s`](opt/__3.opt.72e2701c88db0ecb.s) | — | 212.375 | — |
| [`__3.opt.8e8ee5b32dedaee3.s`](opt/__3.opt.8e8ee5b32dedaee3.s) | — | 209.815 | — |
| [`__3.opt.a66b4ebae9ec71e7.s`](opt/__3.opt.a66b4ebae9ec71e7.s) | — | 213.584 | — |
| [`__4.opt.1f8154a5afe25f2e.s`](opt/__4.opt.1f8154a5afe25f2e.s) | 749.955 | — | — |
| [`__5.opt.c202d2d551b13796.s`](opt/__5.opt.c202d2d551b13796.s) | 610.927 | — | — |
| [`__6.opt.4a753eb353a88c9c.s`](opt/__6.opt.4a753eb353a88c9c.s) | 580.782 | — | — |
| [`__7.opt.a221f2d3a3963860.s`](opt/__7.opt.a221f2d3a3963860.s) | 661.218 | — | — |
| [`__8.opt.5b3eb9b4051f7d35.s`](opt/__8.opt.5b3eb9b4051f7d35.s) | 637.091 | — | — |
| [`__9.opt.9d912ce249b8b679.s`](opt/__9.opt.9d912ce249b8b679.s) | 1120.788 | — | — |
| [`__10.opt.075cc206ec1ae88c.s`](opt/__10.opt.075cc206ec1ae88c.s) | 646.647 | — | — |
| [`__11.opt.b2946b7b97045cd3.s`](opt/__11.opt.b2946b7b97045cd3.s) | 595.460 | — | — |
| [`__12.opt.eb94cd40022f715c.s`](opt/__12.opt.eb94cd40022f715c.s) | 593.472 | — | — |
| [`__13.opt.02c5de5db454d3fa.s`](opt/__13.opt.02c5de5db454d3fa.s) | 600.214 | — | — |
| [`__14.opt.087a942ddda1aad1.s`](opt/__14.opt.087a942ddda1aad1.s) | 602.376 | — | — |
| [`__15.opt.86d2128dac9ac810.s`](opt/__15.opt.86d2128dac9ac810.s) | 729.781 | — | 357.767 |
| [`__15.opt.71f7a998b837864c.s`](opt/__15.opt.71f7a998b837864c.s) | — | 215.446 | — |
| [`__16.opt.c62fa57e4d0f54c5.s`](opt/__16.opt.c62fa57e4d0f54c5.s) | — | 199.906 | — |
| [`__17.opt.4e1dffd4f4e11cad.s`](opt/__17.opt.4e1dffd4f4e11cad.s) | — | — | 350.332 |
| [`__18.opt.01f1ddb283b4008c.s`](opt/__18.opt.01f1ddb283b4008c.s) | — | 191.351 | — |
| [`__18.opt.18426525c42b43f2.s`](opt/__18.opt.18426525c42b43f2.s) | — | 191.119 | — |
| [`__18.opt.65c54e05f2793cdb.s`](opt/__18.opt.65c54e05f2793cdb.s) | — | 190.937 | — |
| [`__18.opt.7ef23f2b5790f4c2.s`](opt/__18.opt.7ef23f2b5790f4c2.s) | — | 193.558 | — |
| [`__18.opt.80d51263bc98b609.s`](opt/__18.opt.80d51263bc98b609.s) | — | 192.999 | — |
| [`__18.opt.8f16215d1d1eec97.s`](opt/__18.opt.8f16215d1d1eec97.s) | — | 193.356 | — |
| [`__18.opt.91f96124fe705de8.s`](opt/__18.opt.91f96124fe705de8.s) | — | 191.861 | — |
| [`__18.opt.9258cf5ddc8aff0c.s`](opt/__18.opt.9258cf5ddc8aff0c.s) | — | 193.893 | — |
| [`__18.opt.a2003253a57b95bf.s`](opt/__18.opt.a2003253a57b95bf.s) | — | 191.557 | — |
| [`__18.opt.bc583028613d77f0.s`](opt/__18.opt.bc583028613d77f0.s) | — | 195.648 | — |
| [`__18.opt.d85f0f02680a9110.s`](opt/__18.opt.d85f0f02680a9110.s) | — | 196.973 | — |
| [`__18.opt.df4c01c74f1a2372.s`](opt/__18.opt.df4c01c74f1a2372.s) | — | 192.132 | — |
| [`__18.opt.ef6d9a6947aa234e.s`](opt/__18.opt.ef6d9a6947aa234e.s) | — | 194.544 | — |
| [`__18.opt.fa8e9ce4fd5b83fe.s`](opt/__18.opt.fa8e9ce4fd5b83fe.s) | — | 194.893 | — |
