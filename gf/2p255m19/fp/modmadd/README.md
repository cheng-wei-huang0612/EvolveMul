# fe25519_madd

## ABI

Registers `x0` (`out`), `x1` (`a`), `x2` (`b`), `x3` (`c`) carry the arguments in order
under AAPCS64. All arguments are buffer pointers.

```c
void fe25519_madd(
    uint64_t out[4],
    const uint64_t a[4],
    const uint64_t b[4],
    const uint64_t c[4]);
```

Work modulo $p=2^{255} - 19$. A field element uses 4 little-endian 64-bit limbs.

### Preconditions

- Each pointer covers 32 valid bytes, readable for input and writable for output, with
  eight-byte alignment. Buffer pairs may have identical start addresses or be disjoint.
- Each field-element input is an unsigned integer in $[0,p)$.

### Postconditions

- The output is congruent to $AB+C$ modulo $p$, with each output field element in
  $[0,p)$. The result uses the input values at entry, including for exact aliases.
- The function writes the full output buffer. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Fastest measured assembly

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__6.opt.c693de7d3b895561.s`](opt/__6.opt.c693de7d3b895561.s) | **103.473** |

## Archived assembly cycle counts

Hardware columns report independent-call medians or matched measurements.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.abd4fd5809c04841.s`](opt/__0.opt.abd4fd5809c04841.s) | [156.301](top/README.md#original-__0-standalone-run) |
| [`__1.opt.fd214ddd1039aa59.s`](opt/__1.opt.fd214ddd1039aa59.s) | 111.402 |
| [`__2.opt.da1264af7361e33e.s`](opt/__2.opt.da1264af7361e33e.s) | 107.465 |
| [`__3.opt.27a6a8371d10328c.s`](opt/__3.opt.27a6a8371d10328c.s) | 113.002 |
| [`__4.opt.9f7abe5886af0a7d.s`](opt/__4.opt.9f7abe5886af0a7d.s) | 106.611 |
| [`__5.opt.cef2b9015c8f6242.s`](opt/__5.opt.cef2b9015c8f6242.s) | 107.634 |
| [`__6.opt.c693de7d3b895561.s`](opt/__6.opt.c693de7d3b895561.s) | [103.473](top/README.md#current-standalone-verification) |
