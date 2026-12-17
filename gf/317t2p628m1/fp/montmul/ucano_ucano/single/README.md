# fe317t2p628m1_montmul

## ABI

AAPCS64 passes the buffer pointers in `x0` (`out`), `x1` (`a`), and `x2` (`b`).

```c
void fe317t2p628m1_montmul(uint64_t out[10], const uint64_t a[10], const uint64_t b[10]);
```

The modulus is $p=317\cdot 2^{628}-1$ and the Montgomery radix is
$R=2^{640}$. Each coefficient uses 10 little-endian 64-bit limbs.

### Preconditions

- Each buffer is 80 bytes and aligned to at least eight bytes.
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
| Cortex-A76 | [`__5.opt.b84f48031c2086a0.s`](opt/__5.opt.b84f48031c2086a0.s) | **323.024** |

## Archived assembly cycle counts

Each entry gives the median number of hardware cycles per independent call,
including call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.08f4e6624cc38945.s`](opt/__0.opt.08f4e6624cc38945.s) | 805.037 |
| [`__1.opt.0435b962e80b4347.s`](opt/__1.opt.0435b962e80b4347.s) | 401.494 |
| [`__2.opt.3fdd4d58b1d31bfc.s`](opt/__2.opt.3fdd4d58b1d31bfc.s) | 380.600 |
| [`__3.opt.42e1b72b658d97e8.s`](opt/__3.opt.42e1b72b658d97e8.s) | 380.967 |
| [`__3.opt.a9c3d3e3ae31553e.s`](opt/__3.opt.a9c3d3e3ae31553e.s) | 359.871 |
| [`__4.opt.b1bac334e347730e.s`](opt/__4.opt.b1bac334e347730e.s) | 346.289 |
| [`__4.opt.508d5afc6bae872a.s`](opt/__4.opt.508d5afc6bae872a.s) | 342.481 |
| [`__4.opt.0385d0b5757c41bb.s`](opt/__4.opt.0385d0b5757c41bb.s) | 339.243 |
| [`__5.opt.b84f48031c2086a0.s`](opt/__5.opt.b84f48031c2086a0.s) | 323.024 |
