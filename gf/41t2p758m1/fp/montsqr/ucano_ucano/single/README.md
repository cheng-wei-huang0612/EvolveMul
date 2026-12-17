# fe41t2p758m1_montsqr

## ABI

AAPCS64 passes the buffer pointers in `x0` (`out`), `x1` (`a`).

```c
void fe41t2p758m1_montsqr(uint64_t out[12], const uint64_t a[12]);
```

The modulus is $p=41\cdot 2^{758}-1$ and the Montgomery radix is
$R=2^{768}$. Each coefficient uses 12 little-endian 64-bit limbs.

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
| Cortex-A76 | [`__5.opt.f1a465f0376702ce.s`](opt/__5.opt.f1a465f0376702ce.s) | **279.102** |

## Archived assembly cycle counts

Each entry gives the median number of hardware cycles per independent call,
including call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.8c410b6d03527c45.s`](opt/__0.opt.8c410b6d03527c45.s) | 679.094 |
| [`__1.opt.64516cc11def9a2b.s`](opt/__1.opt.64516cc11def9a2b.s) | 346.591 |
| [`__2.opt.9090ed030598add9.s`](opt/__2.opt.9090ed030598add9.s) | 336.481 |
| [`__3.opt.6719d82c3fbbb21c.s`](opt/__3.opt.6719d82c3fbbb21c.s) | 312.552 |
| [`__3.opt.f927aee1b355a583.s`](opt/__3.opt.f927aee1b355a583.s) | 299.497 |
| [`__4.opt.b1c44be1ff04e564.s`](opt/__4.opt.b1c44be1ff04e564.s) | 289.923 |
| [`__4.opt.0c6641d1f6635e1c.s`](opt/__4.opt.0c6641d1f6635e1c.s) | 288.100 |
| [`__5.opt.f1a465f0376702ce.s`](opt/__5.opt.f1a465f0376702ce.s) | 279.102 |
