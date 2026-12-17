# fe77t2p566m1_montsqr

## ABI

AAPCS64 passes the buffer pointers in `x0` (`out`), `x1` (`a`).

```c
void fe77t2p566m1_montsqr(uint64_t out[9], const uint64_t a[9]);
```

The modulus is $p=77\cdot 2^{566}-1$ and the Montgomery radix is
$R=2^{576}$. Each coefficient uses 9 little-endian 64-bit limbs.

### Preconditions

- Each buffer is 72 bytes and aligned to at least eight bytes.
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
| Cortex-A76 | [`__6.opt.fd298275f0588cdc.s`](opt/__6.opt.fd298275f0588cdc.s) | **171.109** |

## Archived assembly cycle counts

Each entry gives the median number of hardware cycles per independent call,
including call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.cb6cc1eecde6a22a.s`](opt/__0.opt.cb6cc1eecde6a22a.s) | 404.261 |
| [`__1.opt.93f1643956cd0263.s`](opt/__1.opt.93f1643956cd0263.s) | 231.496 |
| [`__2.opt.be23f700bd5b0d32.s`](opt/__2.opt.be23f700bd5b0d32.s) | 221.348 |
| [`__3.opt.42dcf970202e8b90.s`](opt/__3.opt.42dcf970202e8b90.s) | 219.997 |
| [`__4.opt.13ad70c85f02dad7.s`](opt/__4.opt.13ad70c85f02dad7.s) | 197.891 |
| [`__4.opt.865a65c068d31ca4.s`](opt/__4.opt.865a65c068d31ca4.s) | 187.189 |
| [`__5.opt.25f0eff49beecd0e.s`](opt/__5.opt.25f0eff49beecd0e.s) | 184.859 |
| [`__6.opt.72fd93dc4573e262.s`](opt/__6.opt.72fd93dc4573e262.s) | 182.227 |
| [`__6.opt.1157ee43b54808d6.s`](opt/__6.opt.1157ee43b54808d6.s) | 181.360 |
| [`__6.opt.eafe40f8ffc9fc2a.s`](opt/__6.opt.eafe40f8ffc9fc2a.s) | 178.610 |
| [`__6.opt.fd298275f0588cdc.s`](opt/__6.opt.fd298275f0588cdc.s) | 171.109 |
