# fe3t2p324m1_sqr

## ABI

Registers `x0` (`out`), `x1` (`a`) carry the arguments in order under AAPCS64. All
arguments are buffer pointers.

```c
void fe3t2p324m1_sqr(uint64_t out[6], const uint64_t a[6]);
```

Work modulo $p=3\cdot 2^{324} - 1$. A field element uses 6 little-endian 64-bit limbs.

### Preconditions

- Each pointer covers 48 valid bytes, readable for input and writable for output, with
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
| Cortex-A76 | [`__8.opt.547f8ea8dd9091a6.s`](opt/__8.opt.547f8ea8dd9091a6.s) | **131.148** |

The selected score is the candidate median from a bracketed comparison.

## Archived assembly cycle counts

The table reports hardware cycles per call. Values come from matched
comparisons or the median of independent calls.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.3139c4ec86207443.s`](opt/__0.opt.3139c4ec86207443.s) | 193.622 |
| [`__1.opt.9a32d62fb629e191.s`](opt/__1.opt.9a32d62fb629e191.s) | 182.723 |
| [`__2.opt.4a912ab94ac691f4.s`](opt/__2.opt.4a912ab94ac691f4.s) | 182.618 |
| [`__3.opt.d8e91443e3aeef68.s`](opt/__3.opt.d8e91443e3aeef68.s) | 152.073 |
| [`__4.opt.8db467c1ed4bb1a3.s`](opt/__4.opt.8db467c1ed4bb1a3.s) | 148.369 |
| [`__5.opt.a7ec297d51121158.s`](opt/__5.opt.a7ec297d51121158.s) | 140.790 |
| [`__6.opt.f318c611dd81e7ea.s`](opt/__6.opt.f318c611dd81e7ea.s) | 134.124 |
| [`__7.opt.16406424faa96121.s`](opt/__7.opt.16406424faa96121.s) | 140.367 |
| [`__8.opt.58adc18960f9401d.s`](opt/__8.opt.58adc18960f9401d.s) | 132.556 |
| [`__8.opt.547f8ea8dd9091a6.s`](opt/__8.opt.547f8ea8dd9091a6.s) | 131.148 |
| [`__9.opt.da935e959b2396c8.s`](opt/__9.opt.da935e959b2396c8.s) | 135.305 |
| [`__10.opt.d1b6a63c08bacf9a.s`](opt/__10.opt.d1b6a63c08bacf9a.s) | 147.764 |
