# fe317t2p628m1_montsqr

## ABI

AAPCS64 passes the buffer pointers in `x0` (`out`), `x1` (`a`).

```c
void fe317t2p628m1_montsqr(uint64_t out[10], const uint64_t a[10]);
```

The modulus is $p=317\cdot 2^{628}-1$ and the Montgomery radix is
$R=2^{640}$. Each coefficient uses 10 little-endian 64-bit limbs.

### Preconditions

- Each buffer is 80 bytes and aligned to at least eight bytes.
  Inputs are readable and the output is writable. Each pair of buffers has
  identical start addresses or is disjoint.
- Each input coefficient is a canonical Montgomery residue in $[0,p)$.

### Postconditions

- The output is congruent to $A^2R^{-1}$ modulo $p$ and every output
  coefficient is in $[0,p)$. Exact aliases use the input values at entry.
- The function writes the whole output. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__5.opt.d4de53e629fa7c5e.s`](opt/__5.opt.d4de53e629fa7c5e.s) | **205.406** |

## Archived assembly cycle counts

Each entry gives the median number of hardware cycles per independent call,
including call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.e3c5088c6bf45f84.s`](opt/__0.opt.e3c5088c6bf45f84.s) | 488.037 |
| [`__1.opt.0bacc2f844420372.s`](opt/__1.opt.0bacc2f844420372.s) | 262.596 |
| [`__2.opt.c548ed1cb325f818.s`](opt/__2.opt.c548ed1cb325f818.s) | 254.391 |
| [`__3.opt.be572112063567d3.s`](opt/__3.opt.be572112063567d3.s) | 230.511 |
| [`__3.opt.0ee417f184466dec.s`](opt/__3.opt.0ee417f184466dec.s) | 220.854 |
| [`__4.opt.18cdfe8cf5e3ee03.s`](opt/__4.opt.18cdfe8cf5e3ee03.s) | 218.008 |
| [`__5.opt.d4de53e629fa7c5e.s`](opt/__5.opt.d4de53e629fa7c5e.s) | 205.406 |
