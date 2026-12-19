# fe593t2p474m1_xp2a1_montsqr

## ABI

AAPCS64 passes the buffer pointers in `x0` (`out`), `x1` (`a`).

```c
void fe593t2p474m1_xp2a1_montsqr(uint64_t out[16], const uint64_t a[16]);
```

The modulus is $p=593\cdot 2^{474}-1$ and the Montgomery radix is
$R=2^{512}$. Each coefficient uses 8 little-endian 64-bit limbs. Fp2 elements store the real coefficient followed by the coefficient of $i$, where $i^2=-1$.

### Preconditions

- Each buffer is 128 bytes and aligned to at least eight bytes.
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
| Cortex-A76 | [`__7.opt.8b9beef0ff19fb52.s`](opt/__7.opt.8b9beef0ff19fb52.s) | **380.007** |

## Archived assembly cycle counts

Each entry gives the median number of hardware cycles per independent call,
including call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.3b2f40c1a058534f.s`](opt/__0.opt.3b2f40c1a058534f.s) | 1,106.878 |
| [`__1.opt.1ea094e872eef36d.s`](opt/__1.opt.1ea094e872eef36d.s) | 582.737 |
| [`__2.opt.d32fae9da66a52ed.s`](opt/__2.opt.d32fae9da66a52ed.s) | 545.862 |
| [`__3.opt.fbbde5f0559fa675.s`](opt/__3.opt.fbbde5f0559fa675.s) | 480.091 |
| [`__4.opt.81a4dc5c06f1bf48.s`](opt/__4.opt.81a4dc5c06f1bf48.s) | 398.478 |
| [`__5.opt.a4f761f5ed9b0e02.s`](opt/__5.opt.a4f761f5ed9b0e02.s) | 394.090 |
| [`__5.opt.02b3d56250114674.s`](opt/__5.opt.02b3d56250114674.s) | 392.062 |
| [`__6.opt.380f9d8b19cf8af2.s`](opt/__6.opt.380f9d8b19cf8af2.s) | 387.172 |
| [`__6.opt.9ee2faa3cc11fbfe.s`](opt/__6.opt.9ee2faa3cc11fbfe.s) | 385.603 |
| [`__7.opt.8b9beef0ff19fb52.s`](opt/__7.opt.8b9beef0ff19fb52.s) | 380.007 |
