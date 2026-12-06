# Fp2 Montgomery square with lazy output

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

## Fastest measured assembly

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__6.opt.4a753eb353a88c9c.s`](opt/__6.opt.4a753eb353a88c9c.s) | **580.782** |

## Archived assembly cycle counts

Hardware columns report independent-call medians or matched measurements.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.9481aa69d527ebe1.s`](opt/__0.opt.9481aa69d527ebe1.s) | 939.359 |
| [`__1.opt.1d498c652554c4f6.s`](opt/__1.opt.1d498c652554c4f6.s) | 593.110 |
| [`__2.opt.0f1942389f5226dc.s`](opt/__2.opt.0f1942389f5226dc.s) | 591.934 |
| [`__3.opt.c41808fc068a0a12.s`](opt/__3.opt.c41808fc068a0a12.s) | 722.270 |
| [`__4.opt.1f8154a5afe25f2e.s`](opt/__4.opt.1f8154a5afe25f2e.s) | 749.955 |
| [`__5.opt.c202d2d551b13796.s`](opt/__5.opt.c202d2d551b13796.s) | 610.927 |
| [`__6.opt.4a753eb353a88c9c.s`](opt/__6.opt.4a753eb353a88c9c.s) | 580.782 |
| [`__7.opt.a221f2d3a3963860.s`](opt/__7.opt.a221f2d3a3963860.s) | 661.218 |
| [`__8.opt.5b3eb9b4051f7d35.s`](opt/__8.opt.5b3eb9b4051f7d35.s) | 637.091 |
| [`__9.opt.9d912ce249b8b679.s`](opt/__9.opt.9d912ce249b8b679.s) | 1120.788 |
| [`__10.opt.075cc206ec1ae88c.s`](opt/__10.opt.075cc206ec1ae88c.s) | 646.647 |
| [`__11.opt.b2946b7b97045cd3.s`](opt/__11.opt.b2946b7b97045cd3.s) | 595.460 |
| [`__12.opt.eb94cd40022f715c.s`](opt/__12.opt.eb94cd40022f715c.s) | 593.472 |
| [`__13.opt.02c5de5db454d3fa.s`](opt/__13.opt.02c5de5db454d3fa.s) | 600.214 |
| [`__14.opt.087a942ddda1aad1.s`](opt/__14.opt.087a942ddda1aad1.s) | 602.376 |
| [`__15.opt.86d2128dac9ac810.s`](opt/__15.opt.86d2128dac9ac810.s) | 729.781 |
