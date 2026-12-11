# fe25519_mul_u64

## ABI

Registers `x0` (`out`), `x1` (`a`), `x2` (`b`) carry the arguments in order under
AAPCS64. The third argument is passed by value.

```c
void fe25519_mul_u64(uint64_t out[4], const uint64_t a[4], uint64_t b);
```

Work modulo $p=2^{255} - 19$. A field element uses 4 little-endian 64-bit limbs.

### Preconditions

- Each pointer covers 32 valid bytes, readable for input and writable for output, with
  eight-byte alignment. Buffer pairs may have identical start addresses or be disjoint.
- Each field-element input is an unsigned integer in $[0,p)$.
- The scalar `b` is any `uint64_t` value.

### Postconditions

- The output is congruent to $AB$ modulo $p$, with each output field element in $[0,p)$.
  The result uses the input values at entry, including for exact aliases.
- The function writes the full output buffer. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Archived assembly cycle counts

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.62a68773a76f52dd.s`](opt/__0.opt.62a68773a76f52dd.s) | 44.382 |
| [`__1.opt.1c9443ef6050c903.s`](opt/__1.opt.1c9443ef6050c903.s) | 38.588 |
| [`__2.opt.de1553bdce85a9e2.s`](opt/__2.opt.de1553bdce85a9e2.s) (selected) | 29.876 |
| [`__2.opt.f3746bd9200ab3e6.s`](opt/__2.opt.f3746bd9200ab3e6.s) | 30.921 |
