# fe27t2p500m1_xp2a1_mul4

## ABI

Registers `x0` (`out`), `x1` (`a`), `x2` (`b`) carry the arguments in order under
AAPCS64. All arguments are buffer pointers.

```c
void fe27t2p500m1_xp2a1_mul4(
    uint64_t out[64],
    const uint64_t a[64],
    const uint64_t b[64]);
```

Work in $\mathbb F_p[i]$ with $p=27\cdot 2^{500} - 1$ and $i^2=-1$. An Fp2 element
stores the real coefficient followed by the coefficient of $i$, with 8 little-endian
64-bit limbs each.

### Preconditions

- Each pointer covers 512 valid bytes, readable for input and writable for output, with
  eight-byte alignment. Buffer pairs may have identical start addresses or be disjoint.
- Each buffer contains four consecutive Fp2 elements of 128 bytes each.
- Each input coefficient is an unsigned integer in $[0,p)$.

### Postconditions

- The output in each slot is congruent to $A_jB_j$ modulo $p$, with each output
  coefficient in $[0,p)$. The result uses the input values at entry, including for exact
  aliases.
- The function writes the full output buffer. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__15.opt.fec9b3f96c403517.s`](opt/__15.opt.fec9b3f96c403517.s) | **2,747.655** |

## Archived assembly cycle counts

The table reports hardware cycles per call. Values come from matched
comparisons or the median of independent calls. One call computes four
independent products.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.83b4dfbf041b8ce9.s`](opt/__0.opt.83b4dfbf041b8ce9.s) | 4,073.098 |
| [`__1.opt.2a7da6b23fca8a4e.s`](opt/__1.opt.2a7da6b23fca8a4e.s) | 3,978.551 |
| [`__2.opt.5f2981d7e1851eec.s`](opt/__2.opt.5f2981d7e1851eec.s) | 3,882.889 |
| [`__3.opt.45f6e0c6ca708921.s`](opt/__3.opt.45f6e0c6ca708921.s) | 3,688.144 |
| [`__4.opt.ba08a588a751349d.s`](opt/__4.opt.ba08a588a751349d.s) | 3,056.159 |
| [`__5.opt.752d9879bff458d1.s`](opt/__5.opt.752d9879bff458d1.s) | 2,825.188 |
| [`__5.opt.62a8ecf0683452d5.s`](opt/__5.opt.62a8ecf0683452d5.s) | 2,864.760 |
| [`__6.opt.6402c1d983cb72f7.s`](opt/__6.opt.6402c1d983cb72f7.s) | 3,496.640 |
| [`__7.opt.cb63c60613e30fb2.s`](opt/__7.opt.cb63c60613e30fb2.s) | 3,607.984 |
| [`__8.opt.ed6ca4d1b2a5098f.s`](opt/__8.opt.ed6ca4d1b2a5098f.s) | 2,862.514 |
| [`__8.opt.eccec0fdb3f87ec1.s`](opt/__8.opt.eccec0fdb3f87ec1.s) | 2,850.634 |
| [`__9.opt.f6368868595ad3b5.s`](opt/__9.opt.f6368868595ad3b5.s) | 3,015.984 |
| [`__10.opt.d9f18620a01f47d4.s`](opt/__10.opt.d9f18620a01f47d4.s) | 5,084.919 |
| [`__11.opt.8fe58a6dd786e500.s`](opt/__11.opt.8fe58a6dd786e500.s) | 2,827.694 |
| [`__12.opt.d91480fdb53fc523.s`](opt/__12.opt.d91480fdb53fc523.s) | 2,804.158 |
| [`__13.opt.78502ac9c50aef38.s`](opt/__13.opt.78502ac9c50aef38.s) | 2,828.266 |
| [`__14.opt.e39e44fc8aa5ac64.s`](opt/__14.opt.e39e44fc8aa5ac64.s) | 2,827.565 |
| [`__15.opt.fec9b3f96c403517.s`](opt/__15.opt.fec9b3f96c403517.s) | 2,747.655 |
