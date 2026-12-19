# fe3t2p324m1_mul_u64

## ABI

Registers `x0` (`out`), `x1` (`a`), `x2` (`b`) carry the arguments in order under
AAPCS64. The third argument is passed by value.

```c
void fe3t2p324m1_mul_u64(uint64_t out[6], const uint64_t a[6], uint64_t b);
```

Work modulo $p=3\cdot 2^{324} - 1$. A field element uses 6 little-endian 64-bit limbs.

### Preconditions

- Each pointer covers 48 valid bytes, readable for input and writable for output, with
  eight-byte alignment. Buffer pairs may have identical start addresses or be disjoint.
- Each field-element input is an unsigned integer in $[0,p)$.
- The scalar `b` is any `uint64_t` value.

### Postconditions

- The output is congruent to $AB$ modulo $p$, with each output field element in $[0,p)$.
  The result uses the input values at entry, including for exact aliases.
- The function writes the full output buffer. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__6.opt.b7f548999cb5bbb1.s`](opt/__6.opt.b7f548999cb5bbb1.s) | **41.025** |

The selected score is the candidate median from a bracketed comparison.

## Archived assembly cycle counts

The table reports hardware cycles per call. Values come from matched
comparisons or the median of independent calls.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.f412a6419357ccf7.s`](opt/__0.opt.f412a6419357ccf7.s) | 55.117 |
| [`__1.opt.f09c458684b09683.s`](opt/__1.opt.f09c458684b09683.s) | 46.078 |
| [`__2.opt.7d03748cc0bc7d6a.s`](opt/__2.opt.7d03748cc0bc7d6a.s) | 43.313 |
| [`__3.opt.b5f8757289881134.s`](opt/__3.opt.b5f8757289881134.s) | 43.589 |
| [`__4.opt.7bb80cf378a716e8.s`](opt/__4.opt.7bb80cf378a716e8.s) | 42.334 |
| [`__5.opt.0773d42b33ff8e7f.s`](opt/__5.opt.0773d42b33ff8e7f.s) | 43.427 |
| [`__6.opt.b7f548999cb5bbb1.s`](opt/__6.opt.b7f548999cb5bbb1.s) | 41.025 |
| [`__7.opt.5233477a4de14076.s`](opt/__7.opt.5233477a4de14076.s) | 41.396 |
| [`__8.opt.0c6d916a7ea275c1.s`](opt/__8.opt.0c6d916a7ea275c1.s) | 55.271 |
| [`__9.opt.3f2de4e103d004b7.s`](opt/__9.opt.3f2de4e103d004b7.s) | 42.086 |
| [`__10.opt.69993cc06030e726.s`](opt/__10.opt.69993cc06030e726.s) | 42.812 |
