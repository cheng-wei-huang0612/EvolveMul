# fe17t2p664m1_madd

## ABI

Registers `x0` (`out`), `x1` (`a`), `x2` (`b`), `x3` (`c`) carry the arguments in order
under AAPCS64. All arguments are buffer pointers.

```c
void fe17t2p664m1_madd(
    uint64_t out[11],
    const uint64_t a[11],
    const uint64_t b[11],
    const uint64_t c[11]);
```

Work modulo $p=17\cdot 2^{664} - 1$. A field element uses 11 little-endian 64-bit limbs.

### Preconditions

- Each pointer covers 88 valid bytes, readable for input and writable for output, with
  eight-byte alignment. Buffer pairs may have identical start addresses or be disjoint.
- Each field-element input is an unsigned integer in $[0,p)$.

### Postconditions

- The output is congruent to $AB+C$ modulo $p$, with each output field element in
  $[0,p)$. The result uses the input values at entry, including for exact aliases.
- The function writes the full output buffer. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__0.opt.dd784436c193da19.s`](opt/__0.opt.dd784436c193da19.s) | **578.605** |

## Archived assembly cycle counts

The table reports hardware cycles per call. Values come from matched
comparisons or the median of independent calls.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.dd784436c193da19.s`](opt/__0.opt.dd784436c193da19.s) | 578.605 |
