# fe25519_mul

## ABI

Registers `x0` (`out`), `x1` (`a`), `x2` (`b`) carry the arguments in order under
AAPCS64. All arguments are buffer pointers.

```c
void fe25519_mul(uint64_t out[4], const uint64_t a[4], const uint64_t b[4]);
```

Work modulo $p=2^{255} - 19$. A field element uses 4 little-endian 64-bit limbs.

### Preconditions

- Each pointer covers 32 valid bytes, readable for input and writable for output, with
  eight-byte alignment. Buffer pairs may have identical start addresses or be disjoint.
- Each field-element input is an unsigned integer in $[0,p)$.

### Postconditions

- The output is congruent to $AB$ modulo $p$, with each output field element in $[0,p)$.
  The result uses the input values at entry, including for exact aliases.
- The function writes the full output buffer. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Fastest measured assembly

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__6.opt.8910f2b66456ec84.s`](opt/__6.opt.8910f2b66456ec84.s) | **101.897** |

## Archived assembly cycle counts

Hardware columns report independent-call medians or matched measurements.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.60da87ced0eba76c.s`](opt/__0.opt.60da87ced0eba76c.s) | [154.175](top/README.md#original-__0-standalone-run) |
| [`__1.opt.bef4971ccfaab6e9.s`](opt/__1.opt.bef4971ccfaab6e9.s) | 110.210 |
| [`__2.opt.7e02c3b9a1cecefe.s`](opt/__2.opt.7e02c3b9a1cecefe.s) | 105.045 |
| [`__3.opt.b727822c00a373d9.s`](opt/__3.opt.b727822c00a373d9.s) | 104.421 |
| [`__4.opt.50d7575cc73226a7.s`](opt/__4.opt.50d7575cc73226a7.s) | 102.698 |
| [`__5.opt.32f534882ae79244.s`](opt/__5.opt.32f534882ae79244.s) | 102.902 |
| [`__6.opt.8910f2b66456ec84.s`](opt/__6.opt.8910f2b66456ec84.s) | [101.897](top/README.md#current-standalone-verification) |
