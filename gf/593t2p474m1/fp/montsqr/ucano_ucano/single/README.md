# fe593t2p474m1_montsqr

## ABI

AAPCS64 passes the buffer pointers in `x0` (`out`), `x1` (`a`).

```c
void fe593t2p474m1_montsqr(uint64_t out[8], const uint64_t a[8]);
```

The modulus is $p=593\cdot 2^{474}-1$ and the Montgomery radix is
$R=2^{512}$. Each coefficient uses 8 little-endian 64-bit limbs.

### Preconditions

- Each buffer is 64 bytes and aligned to at least eight bytes.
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
| Cortex-A76 | [`__10.opt.1e2480f9c38f585b.s`](opt/__10.opt.1e2480f9c38f585b.s) | **132.534** |

## Archived assembly cycle counts

Each entry gives the median number of hardware cycles per independent call,
including call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.2f0c23992e3aa5d0.s`](opt/__0.opt.2f0c23992e3aa5d0.s) | 326.012 |
| [`__1.opt.d7391ea6c8d97113.s`](opt/__1.opt.d7391ea6c8d97113.s) | 178.364 |
| [`__2.opt.6c0d5aa2b7f3c161.s`](opt/__2.opt.6c0d5aa2b7f3c161.s) | 178.111 |
| [`__3.opt.9875777b03ae2bae.s`](opt/__3.opt.9875777b03ae2bae.s) | 153.426 |
| [`__4.opt.8e3280d0204084cd.s`](opt/__4.opt.8e3280d0204084cd.s) | 152.978 |
| [`__5.opt.58070d3d764c805b.s`](opt/__5.opt.58070d3d764c805b.s) | 142.997 |
| [`__6.opt.13745a284ec3e548.s`](opt/__6.opt.13745a284ec3e548.s) | 142.040 |
| [`__7.opt.46a77b53c03f5e06.s`](opt/__7.opt.46a77b53c03f5e06.s) | 140.508 |
| [`__8.opt.5406f43f015acc4d.s`](opt/__8.opt.5406f43f015acc4d.s) | 138.353 |
| [`__9.opt.ed188478491f74de.s`](opt/__9.opt.ed188478491f74de.s) | 136.679 |
| [`__10.opt.c9f29ba9604240eb.s`](opt/__10.opt.c9f29ba9604240eb.s) | 136.507 |
| [`__10.opt.1e2480f9c38f585b.s`](opt/__10.opt.1e2480f9c38f585b.s) | 132.534 |
