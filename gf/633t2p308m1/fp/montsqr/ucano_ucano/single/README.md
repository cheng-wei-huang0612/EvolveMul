# fe633t2p308m1_montsqr

## ABI

AAPCS64 passes the buffer pointers in `x0` (`out`), `x1` (`a`).

```c
void fe633t2p308m1_montsqr(uint64_t out[5], const uint64_t a[5]);
```

The modulus is $p=633\cdot 2^{308}-1$ and the Montgomery radix is
$R=2^{320}$. Each coefficient uses 5 little-endian 64-bit limbs.

### Preconditions

- Each buffer is 40 bytes and aligned to at least eight bytes.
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
| Cortex-A76 | [`__10.opt.610689e64178e0b4.s`](opt/__10.opt.610689e64178e0b4.s) | **76.368** |

## Archived assembly cycle counts

Each entry gives the median number of hardware cycles per independent call,
including call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.107f5b22f1bfbd8d.s`](opt/__0.opt.107f5b22f1bfbd8d.s) | 153.305 |
| [`__1.opt.f329e5edce07d02c.s`](opt/__1.opt.f329e5edce07d02c.s) | 120.225 |
| [`__2.opt.f1eeeaecc3690a0c.s`](opt/__2.opt.f1eeeaecc3690a0c.s) | 114.393 |
| [`__3.opt.9341272f8f9bda8c.s`](opt/__3.opt.9341272f8f9bda8c.s) | 97.656 |
| [`__4.opt.2618e68506389cd3.s`](opt/__4.opt.2618e68506389cd3.s) | 94.864 |
| [`__5.opt.c36785efb99ff5df.s`](opt/__5.opt.c36785efb99ff5df.s) | 88.013 |
| [`__6.opt.3e1ccf7f93aafb73.s`](opt/__6.opt.3e1ccf7f93aafb73.s) | 85.341 |
| [`__7.opt.8982bf2e58d7feb2.s`](opt/__7.opt.8982bf2e58d7feb2.s) | 83.340 |
| [`__8.opt.4d6e74d9add35ea9.s`](opt/__8.opt.4d6e74d9add35ea9.s) | 82.540 |
| [`__9.opt.cf114a121b69c526.s`](opt/__9.opt.cf114a121b69c526.s) | 80.907 |
| [`__10.opt.610689e64178e0b4.s`](opt/__10.opt.610689e64178e0b4.s) | 76.368 |
