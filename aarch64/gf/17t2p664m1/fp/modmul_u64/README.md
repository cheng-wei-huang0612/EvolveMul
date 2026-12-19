# fe17t2p664m1_mul_u64

## ABI

Registers `x0` (`out`), `x1` (`a`), `x2` (`b`) carry the arguments in order under
AAPCS64. The third argument is passed by value.

```c
void fe17t2p664m1_mul_u64(uint64_t out[11], const uint64_t a[11], uint64_t b);
```

Work modulo $p=17\cdot 2^{664} - 1$. A field element uses 11 little-endian 64-bit limbs.

### Preconditions

- Each pointer covers 88 valid bytes, readable for input and writable for output, with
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
| Cortex-A76 | [`__0.opt.e8ad37a6cbeef666.s`](opt/__0.opt.e8ad37a6cbeef666.s) | **143.000** |

## Archived assembly cycle counts

The table reports hardware cycles per call. Values come from matched
comparisons or the median of independent calls.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.e8ad37a6cbeef666.s`](opt/__0.opt.e8ad37a6cbeef666.s) | 143.000 |
