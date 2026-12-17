# fe3t2p324m1_mul

## ABI

Registers `x0` (`out`), `x1` (`a`), `x2` (`b`) carry the arguments in order under
AAPCS64. All arguments are buffer pointers.

```c
void fe3t2p324m1_mul(uint64_t out[6], const uint64_t a[6], const uint64_t b[6]);
```

Work modulo $p=3\cdot 2^{324} - 1$. A field element uses 6 little-endian 64-bit limbs.

### Preconditions

- Each pointer covers 48 valid bytes, readable for input and writable for output, with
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
| Cortex-A76 | [`__9.opt.936176690c33b205.s`](opt/__9.opt.936176690c33b205.s) | **158.217** |

The selected score is the candidate median from a bracketed comparison.

## Archived assembly cycle counts

The table reports hardware cycles per call. Values come from matched
comparisons or the median of independent calls.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.e097b375ab77c48c.s`](opt/__0.opt.e097b375ab77c48c.s) | 302.151 |
| [`__1.opt.36b4fdc3c0072403.s`](opt/__1.opt.36b4fdc3c0072403.s) | 256.041 |
| [`__2.opt.5e082d7974a0e887.s`](opt/__2.opt.5e082d7974a0e887.s) | 177.614 |
| [`__3.opt.115fc7a7c697d0f6.s`](opt/__3.opt.115fc7a7c697d0f6.s) | 171.769 |
| [`__4.opt.7555d4dbcf632db4.s`](opt/__4.opt.7555d4dbcf632db4.s) | 159.589 |
| [`__5.opt.bad6a03923faf3dc.s`](opt/__5.opt.bad6a03923faf3dc.s) | 163.095 |
| [`__6.opt.d83de4710c5c84d3.s`](opt/__6.opt.d83de4710c5c84d3.s) | 186.277 |
| [`__7.opt.a1594719e95f0d3a.s`](opt/__7.opt.a1594719e95f0d3a.s) | 160.915 |
| [`__8.opt.607fc58699e2a3c8.s`](opt/__8.opt.607fc58699e2a3c8.s) | 167.783 |
| [`__9.opt.936176690c33b205.s`](opt/__9.opt.936176690c33b205.s) | 158.217 |
| [`__9.opt.c4e8192045eb77fb.s`](opt/__9.opt.c4e8192045eb77fb.s) | 158.735 |
| [`__10.opt.83273c00c28fd7dd.s`](opt/__10.opt.83273c00c28fd7dd.s) | 176.413 |
