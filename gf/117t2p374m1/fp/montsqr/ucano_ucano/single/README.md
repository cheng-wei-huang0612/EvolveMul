# fe117t2p374m1_montsqr

## ABI

AAPCS64 passes the buffer pointers in `x0` (`out`), `x1` (`a`).

```c
void fe117t2p374m1_montsqr(uint64_t out[6], const uint64_t a[6]);
```

The modulus is $p=117\cdot 2^{374}-1$ and the Montgomery radix is
$R=2^{384}$. Each coefficient uses 6 little-endian 64-bit limbs.

### Preconditions

- Each buffer is 48 bytes and aligned to at least eight bytes.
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
| Cortex-A76 | [`__10.opt.a7eff09af24aaa2e.s`](opt/__10.opt.a7eff09af24aaa2e.s) | **90.738** |

## Archived assembly cycle counts

Each entry gives the median number of hardware cycles per independent call,
including call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.3175c1eb0c4aa02f.s`](opt/__0.opt.3175c1eb0c4aa02f.s) | 204.168 |
| [`__1.opt.19df4d9b29b38035.s`](opt/__1.opt.19df4d9b29b38035.s) | 140.969 |
| [`__2.opt.f6d4a6d8a1871940.s`](opt/__2.opt.f6d4a6d8a1871940.s) | 126.558 |
| [`__3.opt.e4d0db9dfdeb2f70.s`](opt/__3.opt.e4d0db9dfdeb2f70.s) | 113.675 |
| [`__4.opt.79f460caf46b8ee6.s`](opt/__4.opt.79f460caf46b8ee6.s) | 109.535 |
| [`__5.opt.a60d4ad744495d42.s`](opt/__5.opt.a60d4ad744495d42.s) | 103.504 |
| [`__6.opt.af5744951f0e5140.s`](opt/__6.opt.af5744951f0e5140.s) | 103.258 |
| [`__7.opt.e077b1d473a22b72.s`](opt/__7.opt.e077b1d473a22b72.s) | 102.911 |
| [`__8.opt.81262e0edb06b12c.s`](opt/__8.opt.81262e0edb06b12c.s) | 100.265 |
| [`__9.opt.9ead6bc7861ae155.s`](opt/__9.opt.9ead6bc7861ae155.s) | 99.972 |
| [`__10.opt.2c05f0f40ca64511.s`](opt/__10.opt.2c05f0f40ca64511.s) | 95.035 |
| [`__10.opt.a7eff09af24aaa2e.s`](opt/__10.opt.a7eff09af24aaa2e.s) | 90.738 |
