# fe593t2p474m1_xp2a1_montmul

## ABI

AAPCS64 passes the buffer pointers in `x0` (`out`), `x1` (`a`), and `x2` (`b`).

```c
void fe593t2p474m1_xp2a1_montmul(uint64_t out[16], const uint64_t a[16], const uint64_t b[16]);
```

The modulus is $p=593\cdot 2^{474}-1$ and the Montgomery radix is
$R=2^{512}$. Each coefficient uses 8 little-endian 64-bit limbs. Fp2 elements store the real coefficient followed by the coefficient of $i$, where $i^2=-1$.

### Preconditions

- Each buffer is 128 bytes and aligned to at least eight bytes.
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
| Cortex-A76 | [`__11.opt.32c1996c0694e9d8.s`](opt/__11.opt.32c1996c0694e9d8.s) | **576.349** |

## Archived assembly cycle counts

Each entry gives the median number of hardware cycles per independent call,
including call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.4c2db38afcc14ac7.s`](opt/__0.opt.4c2db38afcc14ac7.s) | 1,672.290 |
| [`__1.opt.7f30cfd1b7f18379.s`](opt/__1.opt.7f30cfd1b7f18379.s) | 810.525 |
| [`__2.opt.89e16165b7a6bda9.s`](opt/__2.opt.89e16165b7a6bda9.s) | 754.247 |
| [`__3.opt.5cabdcef12cf548f.s`](opt/__3.opt.5cabdcef12cf548f.s) | 715.988 |
| [`__4.opt.ccfee50575693e0b.s`](opt/__4.opt.ccfee50575693e0b.s) | 715.038 |
| [`__4.opt.357369d5e8d75e68.s`](opt/__4.opt.357369d5e8d75e68.s) | 667.936 |
| [`__5.opt.6d3392b7e6cc1e2e.s`](opt/__5.opt.6d3392b7e6cc1e2e.s) | 655.213 |
| [`__6.opt.1d1c5e1b23aad77c.s`](opt/__6.opt.1d1c5e1b23aad77c.s) | 649.390 |
| [`__7.opt.29f77cd5afe60cc8.s`](opt/__7.opt.29f77cd5afe60cc8.s) | 629.588 |
| [`__7.opt.4d75c86cfdd7924e.s`](opt/__7.opt.4d75c86cfdd7924e.s) | 622.782 |
| [`__8.opt.9d76cb9fbd294790.s`](opt/__8.opt.9d76cb9fbd294790.s) | 614.770 |
| [`__8.opt.ab41e49b443aa41d.s`](opt/__8.opt.ab41e49b443aa41d.s) | 612.671 |
| [`__9.opt.2f65595bcf0a2be1.s`](opt/__9.opt.2f65595bcf0a2be1.s) | 599.915 |
| [`__10.opt.875f450a8bb8934c.s`](opt/__10.opt.875f450a8bb8934c.s) | 581.962 |
| [`__11.opt.32c1996c0694e9d8.s`](opt/__11.opt.32c1996c0694e9d8.s) | 576.349 |
