# fe3t2p324m1_madd

## ABI

Registers `x0` (`out`), `x1` (`a`), `x2` (`b`), `x3` (`c`) carry the arguments in order
under AAPCS64. All arguments are buffer pointers.

```c
void fe3t2p324m1_madd(
    uint64_t out[6],
    const uint64_t a[6],
    const uint64_t b[6],
    const uint64_t c[6]);
```

Work modulo $p=3\cdot 2^{324} - 1$. A field element uses 6 little-endian 64-bit limbs.

### Preconditions

- Each pointer covers 48 valid bytes, readable for input and writable for output, with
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
| Cortex-A76 | [`__10.opt.f234d0cd6b3402de.s`](opt/__10.opt.f234d0cd6b3402de.s) | **157.630** |

The selected score is the candidate median from a bracketed comparison.

## Archived assembly cycle counts

The table reports hardware cycles per call. Values come from matched
comparisons or the median of independent calls.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.ded04cdb44c2a1bd.s`](opt/__0.opt.ded04cdb44c2a1bd.s) | 306.080 |
| [`__1.opt.a6849b4ce026bcf5.s`](opt/__1.opt.a6849b4ce026bcf5.s) | 255.258 |
| [`__2.opt.100acec8c3cf23e8.s`](opt/__2.opt.100acec8c3cf23e8.s) | 184.932 |
| [`__3.opt.f97ee79a18f764d7.s`](opt/__3.opt.f97ee79a18f764d7.s) | 176.710 |
| [`__4.opt.82b905771684c50f.s`](opt/__4.opt.82b905771684c50f.s) | 170.627 |
| [`__5.opt.9fbe538d03721cd8.s`](opt/__5.opt.9fbe538d03721cd8.s) | 172.987 |
| [`__6.opt.b59be5fc8cde3fe3.s`](opt/__6.opt.b59be5fc8cde3fe3.s) | 186.220 |
| [`__7.opt.ab4ed91651e231c5.s`](opt/__7.opt.ab4ed91651e231c5.s) | 167.683 |
| [`__8.opt.c7c52595238f64c8.s`](opt/__8.opt.c7c52595238f64c8.s) | 167.166 |
| [`__8.opt.c0aebfea64d9490b.s`](opt/__8.opt.c0aebfea64d9490b.s) | 164.309 |
| [`__9.opt.8ab65c84b2a79aa6.s`](opt/__9.opt.8ab65c84b2a79aa6.s) | 167.631 |
| [`__10.opt.f234d0cd6b3402de.s`](opt/__10.opt.f234d0cd6b3402de.s) | 157.630 |
