# fe117t2p374m1_montmul

## ABI

AAPCS64 passes the buffer pointers in `x0` (`out`), `x1` (`a`), and `x2` (`b`).

```c
void fe117t2p374m1_montmul(uint64_t out[6], const uint64_t a[6], const uint64_t b[6]);
```

The modulus is $p=117\cdot 2^{374}-1$ and the Montgomery radix is
$R=2^{384}$. Each coefficient uses 6 little-endian 64-bit limbs.

### Preconditions

- Each buffer is 48 bytes and aligned to at least eight bytes.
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
| Cortex-A76 | [`__7.opt.348a646bd9f6522d.s`](opt/__7.opt.348a646bd9f6522d.s) | **141.994** |

## Archived assembly cycle counts

Each entry gives the median number of hardware cycles per independent call,
including call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.4736004763c067d2.s`](opt/__0.opt.4736004763c067d2.s) | 310.352 |
| [`__1.opt.0d0c23484587765f.s`](opt/__1.opt.0d0c23484587765f.s) | 186.772 |
| [`__2.opt.8f1e0394d07ea4e2.s`](opt/__2.opt.8f1e0394d07ea4e2.s) | 171.592 |
| [`__3.opt.e1a9bb4c587480f4.s`](opt/__3.opt.e1a9bb4c587480f4.s) | 172.401 |
| [`__4.opt.4c96e843bbf55760.s`](opt/__4.opt.4c96e843bbf55760.s) | 165.260 |
| [`__4.opt.6492e1de398d0791.s`](opt/__4.opt.6492e1de398d0791.s) | 159.517 |
| [`__5.opt.b024ea8e531ef83e.s`](opt/__5.opt.b024ea8e531ef83e.s) | 156.012 |
| [`__6.opt.72cbfffe3c798e65.s`](opt/__6.opt.72cbfffe3c798e65.s) | 143.463 |
| [`__7.opt.348a646bd9f6522d.s`](opt/__7.opt.348a646bd9f6522d.s) | 141.994 |
