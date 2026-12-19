# fe41t2p758m1_xp2a1_montsqr

## ABI

AAPCS64 passes the buffer pointers in `x0` (`out`), `x1` (`a`).

```c
void fe41t2p758m1_xp2a1_montsqr(uint64_t out[24], const uint64_t a[24]);
```

The modulus is $p=41\cdot 2^{758}-1$ and the Montgomery radix is
$R=2^{768}$. Each coefficient uses 12 little-endian 64-bit limbs. Fp2 elements store the real coefficient followed by the coefficient of $i$, where $i^2=-1$.

### Preconditions

- Each buffer is 192 bytes and aligned to at least eight bytes.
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
| Cortex-A76 | [`__5.opt.bb039f697efd7116.s`](opt/__5.opt.bb039f697efd7116.s) | **764.730** |

## Archived assembly cycle counts

Each entry gives the median number of hardware cycles per independent call,
including call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.089fc84dec969e57.s`](opt/__0.opt.089fc84dec969e57.s) | 2,367.237 |
| [`__1.opt.5e917a84396806cd.s`](opt/__1.opt.5e917a84396806cd.s) | 1,185.055 |
| [`__2.opt.f939d1e5de0acffe.s`](opt/__2.opt.f939d1e5de0acffe.s) | 1,061.903 |
| [`__3.opt.ace55f26a795a469.s`](opt/__3.opt.ace55f26a795a469.s) | 945.663 |
| [`__4.opt.b2975407e9807251.s`](opt/__4.opt.b2975407e9807251.s) | 822.603 |
| [`__4.opt.33bd136f1f4a3271.s`](opt/__4.opt.33bd136f1f4a3271.s) | 815.532 |
| [`__5.opt.bb039f697efd7116.s`](opt/__5.opt.bb039f697efd7116.s) | 764.730 |
