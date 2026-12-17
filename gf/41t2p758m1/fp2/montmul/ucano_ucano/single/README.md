# fe41t2p758m1_xp2a1_montmul

## ABI

AAPCS64 passes the buffer pointers in `x0` (`out`), `x1` (`a`), and `x2` (`b`).

```c
void fe41t2p758m1_xp2a1_montmul(uint64_t out[24], const uint64_t a[24], const uint64_t b[24]);
```

The modulus is $p=41\cdot 2^{758}-1$ and the Montgomery radix is
$R=2^{768}$. Each coefficient uses 12 little-endian 64-bit limbs. Fp2 elements store the real coefficient followed by the coefficient of $i$, where $i^2=-1$.

### Preconditions

- Each buffer is 192 bytes and aligned to at least eight bytes.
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
| Cortex-A76 | [`__6.opt.0e3f9e7dea2ecc33.s`](opt/__6.opt.0e3f9e7dea2ecc33.s) | **1,251.134** |

## Archived assembly cycle counts

Each entry gives the median number of hardware cycles per independent call,
including call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.e65ccf83a8976eb4.s`](opt/__0.opt.e65ccf83a8976eb4.s) | 3,586.292 |
| [`__1.opt.1310f4c9afc6f5bb.s`](opt/__1.opt.1310f4c9afc6f5bb.s) | 1,704.243 |
| [`__2.opt.cb470f5979ff3b98.s`](opt/__2.opt.cb470f5979ff3b98.s) | 1,612.868 |
| [`__3.opt.8397af4304f4ea93.s`](opt/__3.opt.8397af4304f4ea93.s) | 1,576.420 |
| [`__4.opt.6711ce07a6f55682.s`](opt/__4.opt.6711ce07a6f55682.s) | 1,518.378 |
| [`__4.opt.ba5b988e0eafb3b2.s`](opt/__4.opt.ba5b988e0eafb3b2.s) | 1,427.266 |
| [`__5.opt.1aa537f387d17068.s`](opt/__5.opt.1aa537f387d17068.s) | 1,375.424 |
| [`__5.opt.feda2e9be7d4c519.s`](opt/__5.opt.feda2e9be7d4c519.s) | 1,357.443 |
| [`__5.opt.10421a5658d1471e.s`](opt/__5.opt.10421a5658d1471e.s) | 1,328.821 |
| [`__5.opt.6e401675ec733fe7.s`](opt/__5.opt.6e401675ec733fe7.s) | 1,320.222 |
| [`__5.opt.fa1d3939e89cb330.s`](opt/__5.opt.fa1d3939e89cb330.s) | 1,315.250 |
| [`__5.opt.3ce2cbeafbb43482.s`](opt/__5.opt.3ce2cbeafbb43482.s) | 1,314.201 |
| [`__5.opt.9251affe0eba2b4d.s`](opt/__5.opt.9251affe0eba2b4d.s) | 1,305.570 |
| [`__5.opt.1f3645388fa1fa1c.s`](opt/__5.opt.1f3645388fa1fa1c.s) | 1,303.583 |
| [`__5.opt.aafa5041ee29c88d.s`](opt/__5.opt.aafa5041ee29c88d.s) | 1,294.072 |
| [`__5.opt.a9d9093382acbaf7.s`](opt/__5.opt.a9d9093382acbaf7.s) | 1,288.468 |
| [`__5.opt.8d7410e3ed5171ee.s`](opt/__5.opt.8d7410e3ed5171ee.s) | 1,286.647 |
| [`__6.opt.e5eeb32ac2d09d4e.s`](opt/__6.opt.e5eeb32ac2d09d4e.s) | 1,272.818 |
| [`__6.opt.0e3f9e7dea2ecc33.s`](opt/__6.opt.0e3f9e7dea2ecc33.s) | 1,251.134 |
