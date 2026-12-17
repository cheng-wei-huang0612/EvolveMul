# fe593t2p474m1_montmul

## ABI

AAPCS64 passes the buffer pointers in `x0` (`out`), `x1` (`a`), and `x2` (`b`).

```c
void fe593t2p474m1_montmul(uint64_t out[8], const uint64_t a[8], const uint64_t b[8]);
```

The modulus is $p=593\cdot 2^{474}-1$ and the Montgomery radix is
$R=2^{512}$. Each coefficient uses 8 little-endian 64-bit limbs.

### Preconditions

- Each buffer is 64 bytes and aligned to at least eight bytes.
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
| Cortex-A76 | [`__7.opt.86b18766c7b31afe.s`](opt/__7.opt.86b18766c7b31afe.s) | **207.961** |

## Archived assembly cycle counts

Each entry gives the median number of hardware cycles per independent call,
including call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.512fcc07a30b792b.s`](opt/__0.opt.512fcc07a30b792b.s) | 524.874 |
| [`__1.opt.8c946070db082b33.s`](opt/__1.opt.8c946070db082b33.s) | 269.541 |
| [`__2.opt.8bfebaae836442e5.s`](opt/__2.opt.8bfebaae836442e5.s) | 266.016 |
| [`__3.opt.09505c9be81efb51.s`](opt/__3.opt.09505c9be81efb51.s) | 259.018 |
| [`__4.opt.210494f6baf2d4a2.s`](opt/__4.opt.210494f6baf2d4a2.s) | 247.513 |
| [`__4.opt.f3cbeed2fb79f3aa.s`](opt/__4.opt.f3cbeed2fb79f3aa.s) | 236.936 |
| [`__5.opt.f225e513f0fa4900.s`](opt/__5.opt.f225e513f0fa4900.s) | 231.014 |
| [`__6.opt.e567f6b5be683b5c.s`](opt/__6.opt.e567f6b5be683b5c.s) | 224.513 |
| [`__7.opt.71930a6eeb474296.s`](opt/__7.opt.71930a6eeb474296.s) | 223.321 |
| [`__8.opt.30fe187cfbac9fee.s`](opt/__8.opt.30fe187cfbac9fee.s) | 217.219 |
| [`__7.opt.86b18766c7b31afe.s`](opt/__7.opt.86b18766c7b31afe.s) | 207.961 |
