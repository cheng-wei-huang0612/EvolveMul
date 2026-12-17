# febls12_m0xd201000000010000_montsqr

## ABI

AAPCS64 passes the buffer pointers in `x0` (`out`) and `x1` (`a`).

```c
void febls12_m0xd201000000010000_montsqr(uint64_t out[6], const uint64_t a[6]);
```

For the BLS12-381 seed $x$ = `-0xd201000000010000`, the base prime is
$p=(x-1)^2(x^4-x^2+1)/3+x$. The Montgomery radix is $R=2^{384}$.
Each element consists of one coefficient.
Each coefficient occupies six consecutive 64-bit limbs, least significant first.

### Preconditions

- Each buffer spans 48 bytes and is aligned to at least eight bytes.
  Inputs are readable and the output is writable. Each pair of buffers
  has identical start addresses or is disjoint.
- Each input coefficient is a canonical Montgomery residue in $[0,p)$.

### Postconditions

- For the stored input $A$ at entry, the result is
  $A^2R^{-1}$ in $\mathbb{F}_{p}$. Each output coefficient lies in $[0,p)$.
- The function writes the entire output and preserves input-only buffers
  and AAPCS64 callee-saved state.

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__4.opt.cd76381826318889.s`](opt/__4.opt.cd76381826318889.s) | **141.825** |

## Archived assembly cycle counts

Each entry gives the median number of hardware cycles per independent call,
including call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.04239cacba0e50ef.s`](opt/__0.opt.04239cacba0e50ef.s) | 430.555 |
| [`__1.opt.854e1dc1aa8311b3.s`](opt/__1.opt.854e1dc1aa8311b3.s) | 160.631 |
| [`__2.opt.ea63bac1ae4109aa.s`](opt/__2.opt.ea63bac1ae4109aa.s) | 146.195 |
| [`__3.opt.0310dab0a25d91b3.s`](opt/__3.opt.0310dab0a25d91b3.s) | 145.139 |
| [`__4.opt.cd76381826318889.s`](opt/__4.opt.cd76381826318889.s) | 141.825 |
