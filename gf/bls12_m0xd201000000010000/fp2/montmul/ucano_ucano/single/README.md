# febls12_m0xd201000000010000_fp2_montmul

## ABI

AAPCS64 passes the buffer pointers in `x0` (`out`), `x1` (`a`), and `x2` (`b`).

```c
void febls12_m0xd201000000010000_fp2_montmul(uint64_t out[12], const uint64_t a[12], const uint64_t b[12]);
```

For the BLS12-381 seed $x$ = `-0xd201000000010000`, the base prime is
$p=(x-1)^2(x^4-x^2+1)/3+x$. The Montgomery radix is $R=2^{384}$.
The basis is $(1,u)$ with $u^2=-1$.
Each coefficient occupies six consecutive 64-bit limbs, least significant first.

### Preconditions

- Each buffer spans 96 bytes and is aligned to at least eight bytes.
  Inputs are readable and the output is writable. Each pair of buffers
  has identical start addresses or is disjoint.
- Each input coefficient is a canonical Montgomery residue in $[0,p)$.

### Postconditions

- For the stored inputs $A$ and $B$ at entry, the result is
  $ABR^{-1}$ in $\mathbb{F}_{p^{2}}$. Each output coefficient lies in $[0,p)$.
- The function writes the entire output and preserves input-only buffers
  and AAPCS64 callee-saved state.

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__7.opt.b2f4810fb63aa4bf.s`](opt/__7.opt.b2f4810fb63aa4bf.s) | **441.147** |

## Archived assembly cycle counts

Each entry gives the median number of hardware cycles per independent call,
including call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.314268ce9f6163e1.s`](opt/__0.opt.314268ce9f6163e1.s) | 1,646.143 |
| [`__1.opt.e9536dc8079a73e4.s`](opt/__1.opt.e9536dc8079a73e4.s) | 575.192 |
| [`__2.opt.1a847dc5e2e12e35.s`](opt/__2.opt.1a847dc5e2e12e35.s) | 544.841 |
| [`__3.opt.c9cd5ffc2da561ba.s`](opt/__3.opt.c9cd5ffc2da561ba.s) | 487.925 |
| [`__4.opt.552ea180ae85c7b4.s`](opt/__4.opt.552ea180ae85c7b4.s) | 472.744 |
| [`__4.opt.6b5cf2e3c0e83cd3.s`](opt/__4.opt.6b5cf2e3c0e83cd3.s) | 466.853 |
| [`__5.opt.ba472581b207c0bf.s`](opt/__5.opt.ba472581b207c0bf.s) | 452.921 |
| [`__5.opt.e466e4a7aaba64d2.s`](opt/__5.opt.e466e4a7aaba64d2.s) | 458.693 |
| [`__6.opt.06c7a4af0a1ed96f.s`](opt/__6.opt.06c7a4af0a1ed96f.s) | 449.311 |
| [`__7.opt.b2f4810fb63aa4bf.s`](opt/__7.opt.b2f4810fb63aa4bf.s) | 441.147 |
