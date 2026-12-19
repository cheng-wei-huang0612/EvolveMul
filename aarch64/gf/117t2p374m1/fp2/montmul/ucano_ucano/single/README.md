# fe117t2p374m1_xp2a1_montmul

## ABI

AAPCS64 passes the buffer pointers in `x0` (`out`), `x1` (`a`), and `x2` (`b`).

```c
void fe117t2p374m1_xp2a1_montmul(uint64_t out[12], const uint64_t a[12], const uint64_t b[12]);
```

The modulus is $p=117\cdot 2^{374}-1$ and the Montgomery radix is
$R=2^{384}$. Each coefficient uses 6 little-endian 64-bit limbs. Fp2 elements store the real coefficient followed by the coefficient of $i$, where $i^2=-1$.

### Preconditions

- Each buffer is 96 bytes and aligned to at least eight bytes.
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
| Cortex-A76 | [`__11.opt.82b76b9628ab5a9b.s`](opt/__11.opt.82b76b9628ab5a9b.s) | **407.691** |

## Archived assembly cycle counts

Each entry gives the median number of hardware cycles per independent call,
including call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.ab0048aa88080bec.s`](opt/__0.opt.ab0048aa88080bec.s) | 1,000.427 |
| [`__1.opt.372e2269dd4f2db8.s`](opt/__1.opt.372e2269dd4f2db8.s) | 574.861 |
| [`__2.opt.917df0f6d4d5a872.s`](opt/__2.opt.917df0f6d4d5a872.s) | 529.842 |
| [`__3.opt.e7eab4d0992ebf3b.s`](opt/__3.opt.e7eab4d0992ebf3b.s) | 519.416 |
| [`__4.opt.9db6c167e8f82f93.s`](opt/__4.opt.9db6c167e8f82f93.s) | 507.436 |
| [`__5.opt.bca19e99cda36d7a.s`](opt/__5.opt.bca19e99cda36d7a.s) | 475.995 |
| [`__6.opt.6ad2910b6a5fbfe6.s`](opt/__6.opt.6ad2910b6a5fbfe6.s) | 456.772 |
| [`__7.opt.ebafbfd863a803ae.s`](opt/__7.opt.ebafbfd863a803ae.s) | 455.454 |
| [`__8.opt.0cdf112aab26e743.s`](opt/__8.opt.0cdf112aab26e743.s) | 448.296 |
| [`__9.opt.f3a313e38af297c4.s`](opt/__9.opt.f3a313e38af297c4.s) | 433.156 |
| [`__10.opt.28d45276d2bd2de0.s`](opt/__10.opt.28d45276d2bd2de0.s) | 432.374 |
| [`__10.opt.05a4a210fd9f63cd.s`](opt/__10.opt.05a4a210fd9f63cd.s) | 426.815 |
| [`__11.opt.82b76b9628ab5a9b.s`](opt/__11.opt.82b76b9628ab5a9b.s) | 407.691 |
