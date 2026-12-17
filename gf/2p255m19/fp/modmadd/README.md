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

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__9.opt.c48f9d5e2804ce19.s`](opt/__9.opt.c48f9d5e2804ce19.s) | **81.757** |

## Archived assembly cycle counts

Each entry gives the median number of hardware cycles per independent call,
including call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.abd4fd5809c04841.s`](opt/__0.opt.abd4fd5809c04841.s) | 156.317 |
| [`__1.opt.fd214ddd1039aa59.s`](opt/__1.opt.fd214ddd1039aa59.s) | 111.371 |
| [`__2.opt.da1264af7361e33e.s`](opt/__2.opt.da1264af7361e33e.s) | 107.459 |
| [`__3.opt.27a6a8371d10328c.s`](opt/__3.opt.27a6a8371d10328c.s) | 112.539 |
| [`__4.opt.9f7abe5886af0a7d.s`](opt/__4.opt.9f7abe5886af0a7d.s) | 106.509 |
| [`__5.opt.cef2b9015c8f6242.s`](opt/__5.opt.cef2b9015c8f6242.s) | 107.006 |
| [`__6.opt.c693de7d3b895561.s`](opt/__6.opt.c693de7d3b895561.s) | 103.376 |
| [`__7.opt.f638fd760656a480.s`](opt/__7.opt.f638fd760656a480.s) | 85.917 |
| [`__8.opt.d16f659062159a60.s`](opt/__8.opt.d16f659062159a60.s) | 82.227 |
| [`__9.opt.c48f9d5e2804ce19.s`](opt/__9.opt.c48f9d5e2804ce19.s) | 81.757 |
