# fe2p224m2p96p1_montsqr

## ABI

AAPCS64 passes the buffer pointers in `x0` (`out`), `x1` (`a`).

```c
void fe2p224m2p96p1_montsqr(uint64_t out[4], const uint64_t a[4]);
```

The modulus is $p=2^{224}-2^{96}+1$ and the Montgomery radix is
$R=2^{256}$. Each coefficient uses 4 little-endian 64-bit limbs.

### Preconditions

- Each buffer is 32 bytes and aligned to at least eight bytes.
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
| Cortex-A76 | [`__5.opt.1f85afcbe629ed26.s`](opt/__5.opt.1f85afcbe629ed26.s) | **50.756** |

## Archived assembly cycle counts

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.e778d43be39d3921.s`](opt/__0.opt.e778d43be39d3921.s) | 103.713 |
| [`__1.opt.b5195411377bda67.s`](opt/__1.opt.b5195411377bda67.s) | 70.946 |
| [`__2.opt.f285f78f9c746afa.s`](opt/__2.opt.f285f78f9c746afa.s) | 58.414 |
| [`__3.opt.4be92de54a9d1a66.s`](opt/__3.opt.4be92de54a9d1a66.s) | 56.662 |
| [`__3.opt.13344d7db7c77f60.s`](opt/__3.opt.13344d7db7c77f60.s) | 55.412 |
| [`__4.opt.b3bad9926eaf1502.s`](opt/__4.opt.b3bad9926eaf1502.s) | 54.181 |
| [`__5.opt.79b5672ec8865085.s`](opt/__5.opt.79b5672ec8865085.s) | 53.222 |
| [`__5.opt.1f85afcbe629ed26.s`](opt/__5.opt.1f85afcbe629ed26.s) | 50.756 |
