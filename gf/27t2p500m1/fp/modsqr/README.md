# fe27t2p500m1_sqr

## ABI

Registers `x0` (`out`), `x1` (`a`) carry the arguments in order under AAPCS64. All
arguments are buffer pointers.

```c
void fe27t2p500m1_sqr(uint64_t out[8], const uint64_t a[8]);
```

Work modulo $p=27\cdot 2^{500} - 1$. A field element uses 8 little-endian 64-bit limbs.

### Preconditions

- Each pointer covers 64 valid bytes, readable for input and writable for output, with
  eight-byte alignment. Buffer pairs may have identical start addresses or be disjoint.
- Each field-element input is an unsigned integer in $[0,p)$.

### Postconditions

- The output is congruent to $A^2$ modulo $p$, with each output field element in
  $[0,p)$. The result uses the input values at entry, including for exact aliases.
- The function writes the full output buffer. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__0.opt.f86c9c13400ca37f.s`](opt/__0.opt.f86c9c13400ca37f.s) | **364.438** |

## Archived assembly cycle counts

The table reports hardware cycles per call. Values come from matched
comparisons or the median of independent calls.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.f86c9c13400ca37f.s`](opt/__0.opt.f86c9c13400ca37f.s) | 364.438 |
