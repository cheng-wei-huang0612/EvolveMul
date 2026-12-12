# fe2p224m2p96p1_montmul

## ABI

AAPCS64 passes the buffer pointers in `x0` (`out`), `x1` (`a`), and `x2` (`b`).

```c
void fe2p224m2p96p1_montmul(uint64_t out[4], const uint64_t a[4], const uint64_t b[4]);
```

The modulus is $p=2^{224}-2^{96}+1$ and the Montgomery radix is
$R=2^{256}$. Each coefficient uses 4 little-endian 64-bit limbs.

### Preconditions

- Each buffer is 32 bytes and aligned to at least eight bytes.
  Inputs are readable and the output is writable. Each pair of buffers has
  identical start addresses or is disjoint.
- Each input coefficient is a canonical Montgomery residue in $[0,p)$.

### Postconditions

- The output is congruent to $ABR^{-1}$ modulo $p$ and every output
  coefficient is in $[0,p)$. Exact aliases use the input values at entry.
- The function writes the whole output. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__8.opt.c510ce7a6d8d7825.s`](opt/__8.opt.c510ce7a6d8d7825.s) | **68.433** |

## Archived assembly cycle counts

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.40868291ec3f5f5c.s`](opt/__0.opt.40868291ec3f5f5c.s) | 146.684 |
| [`__1.opt.5fab8cd1994b4674.s`](opt/__1.opt.5fab8cd1994b4674.s) | 83.456 |
| [`__2.opt.f3038c3d350a6724.s`](opt/__2.opt.f3038c3d350a6724.s) | 80.594 |
| [`__3.opt.2199f8495c5f7ed4.s`](opt/__3.opt.2199f8495c5f7ed4.s) | 79.681 |
| [`__4.opt.e58a97b5c801bdf1.s`](opt/__4.opt.e58a97b5c801bdf1.s) | 76.795 |
| [`__4.opt.d4cbdcf424fd030b.s`](opt/__4.opt.d4cbdcf424fd030b.s) | 74.712 |
| [`__5.opt.91c4235f10745796.s`](opt/__5.opt.91c4235f10745796.s) | 73.583 |
| [`__6.opt.5ac873700947f069.s`](opt/__6.opt.5ac873700947f069.s) | 71.984 |
| [`__7.opt.4430f4b5dcf7e6d3.s`](opt/__7.opt.4430f4b5dcf7e6d3.s) | 69.211 |
| [`__7.opt.1f3f675ae37d01c7.s`](opt/__7.opt.1f3f675ae37d01c7.s) | 68.587 |
| [`__8.opt.c510ce7a6d8d7825.s`](opt/__8.opt.c510ce7a6d8d7825.s) | 68.433 |
