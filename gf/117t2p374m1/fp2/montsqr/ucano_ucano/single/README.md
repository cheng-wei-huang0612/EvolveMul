# fe117t2p374m1_xp2a1_montsqr

## ABI

AAPCS64 passes the buffer pointers in `x0` (`out`), `x1` (`a`).

```c
void fe117t2p374m1_xp2a1_montsqr(uint64_t out[12], const uint64_t a[12]);
```

The modulus is $p=117\cdot 2^{374}-1$ and the Montgomery radix is
$R=2^{384}$. Each coefficient uses 6 little-endian 64-bit limbs. Fp2 elements store the real coefficient followed by the coefficient of $i$, where $i^2=-1$.

### Preconditions

- Each buffer is 96 bytes and aligned to at least eight bytes.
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
| Cortex-A76 | [`__8.opt.9e49077fabaaa2d1.s`](opt/__8.opt.9e49077fabaaa2d1.s) | **272.313** |

## Archived assembly cycle counts

Each entry gives the median number of hardware cycles per independent call,
including call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.04b3e24c941fc404.s`](opt/__0.opt.04b3e24c941fc404.s) | 658.876 |
| [`__1.opt.edc1771c2177485b.s`](opt/__1.opt.edc1771c2177485b.s) | 395.914 |
| [`__2.opt.76c2303c14e761e2.s`](opt/__2.opt.76c2303c14e761e2.s) | 393.478 |
| [`__3.opt.58d1b429abad178b.s`](opt/__3.opt.58d1b429abad178b.s) | 359.801 |
| [`__4.opt.20833efbdd64a0eb.s`](opt/__4.opt.20833efbdd64a0eb.s) | 305.483 |
| [`__5.opt.69710a2da19112e0.s`](opt/__5.opt.69710a2da19112e0.s) | 299.940 |
| [`__5.opt.7d3d23ab5284d190.s`](opt/__5.opt.7d3d23ab5284d190.s) | 291.009 |
| [`__6.opt.0dafacf7a9a45ee9.s`](opt/__6.opt.0dafacf7a9a45ee9.s) | 287.412 |
| [`__7.opt.c99cdcf264488c3f.s`](opt/__7.opt.c99cdcf264488c3f.s) | 281.047 |
| [`__8.opt.9e49077fabaaa2d1.s`](opt/__8.opt.9e49077fabaaa2d1.s) | 272.313 |
