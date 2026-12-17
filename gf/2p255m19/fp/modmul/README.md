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

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__10.opt.c6659ac1837822c8.s`](opt/__10.opt.c6659ac1837822c8.s) | **80.687** |

## Archived assembly cycle counts

Each entry gives the median number of hardware cycles per independent call,
including call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.60da87ced0eba76c.s`](opt/__0.opt.60da87ced0eba76c.s) | 154.226 |
| [`__1.opt.bef4971ccfaab6e9.s`](opt/__1.opt.bef4971ccfaab6e9.s) | 110.259 |
| [`__2.opt.7e02c3b9a1cecefe.s`](opt/__2.opt.7e02c3b9a1cecefe.s) | 105.045 |
| [`__3.opt.b727822c00a373d9.s`](opt/__3.opt.b727822c00a373d9.s) | 104.546 |
| [`__4.opt.50d7575cc73226a7.s`](opt/__4.opt.50d7575cc73226a7.s) | 102.795 |
| [`__5.opt.32f534882ae79244.s`](opt/__5.opt.32f534882ae79244.s) | 102.595 |
| [`__6.opt.8910f2b66456ec84.s`](opt/__6.opt.8910f2b66456ec84.s) | 101.985 |
| [`__7.opt.72b065b334a17fd3.s`](opt/__7.opt.72b065b334a17fd3.s) | 88.969 |
| [`__8.opt.12baff3b9b3c1db5.s`](opt/__8.opt.12baff3b9b3c1db5.s) | 83.429 |
| [`__9.opt.1ea72173a91fe9dc.s`](opt/__9.opt.1ea72173a91fe9dc.s) | 80.673 |
| [`__10.opt.c6659ac1837822c8.s`](opt/__10.opt.c6659ac1837822c8.s) | 80.687 |
