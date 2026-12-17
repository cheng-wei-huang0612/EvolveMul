# fe27t2p500m1_xp2a1_mul

## ABI

Registers `x0` (`out`), `x1` (`a`), `x2` (`b`) carry the arguments in order under
AAPCS64. All arguments are buffer pointers.

```c
void fe27t2p500m1_xp2a1_mul(
    uint64_t out[16],
    const uint64_t a[16],
    const uint64_t b[16]);
```

Work in $\mathbb F_p[i]$ with $p=27\cdot 2^{500} - 1$ and $i^2=-1$. An Fp2 element
stores the real coefficient followed by the coefficient of $i$, with 8 little-endian
64-bit limbs each.

### Preconditions

- Each pointer covers 128 valid bytes, readable for input and writable for output, with
  eight-byte alignment. Buffer pairs may have identical start addresses or be disjoint.
- Each input coefficient is an unsigned integer in $[0,p)$.

### Postconditions

- The output is congruent to $AB$ modulo $p$, with each output coefficient in $[0,p)$.
  The result uses the input values at entry, including for exact aliases.
- The function writes the full output buffer. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__12.opt.e5d8b0cc8964e612.s`](opt/__12.opt.e5d8b0cc8964e612.s) | **708.102** |

## Archived assembly cycle counts

The table reports hardware cycles per call. Values come from matched
comparisons or the median of independent calls.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.42cad0c341032a8c.s`](opt/__0.opt.42cad0c341032a8c.s) | 1,021.905 |
| [`__1.opt.e2a4b3b72dbc9988.s`](opt/__1.opt.e2a4b3b72dbc9988.s) | 1,022.057 |
| [`__2.opt.b534b96cf3a80ea5.s`](opt/__2.opt.b534b96cf3a80ea5.s) | 1,015.967 |
| [`__3.opt.ef5949a8f423afae.s`](opt/__3.opt.ef5949a8f423afae.s) | 971.685 |
| [`__4.opt.c73d3fdbb55fad52.s`](opt/__4.opt.c73d3fdbb55fad52.s) | 921.872 |
| [`__5.opt.e683ec09509e0c63.s`](opt/__5.opt.e683ec09509e0c63.s) | 939.785 |
| [`__6.opt.9512324384642707.s`](opt/__6.opt.9512324384642707.s) | 966.627 |
| [`__7.opt.03f02939593af75b.s`](opt/__7.opt.03f02939593af75b.s) | 905.139 |
| [`__8.opt.cddd5b72b28b4964.s`](opt/__8.opt.cddd5b72b28b4964.s) | 923.216 |
| [`__9.opt.37fec20c98cea320.s`](opt/__9.opt.37fec20c98cea320.s) | 942.488 |
| [`__10.opt.bca6384ceaebd371.s`](opt/__10.opt.bca6384ceaebd371.s) | 892.251 |
| [`__11.opt.f58c57c85bb9cd28.s`](opt/__11.opt.f58c57c85bb9cd28.s) | 720.392 |
| [`__12.opt.e5d8b0cc8964e612.s`](opt/__12.opt.e5d8b0cc8964e612.s) | 708.102 |
| [`__13.opt.98d7f20a468482ce.s`](opt/__13.opt.98d7f20a468482ce.s) | 731.345 |
| [`__14.opt.49a4a29b4db689b1.s`](opt/__14.opt.49a4a29b4db689b1.s) | 726.080 |
| [`__15.opt.83ff35d3b4bf91ab.s`](opt/__15.opt.83ff35d3b4bf91ab.s) | 724.335 |
