# febls12_m0xd201000000010000_fp12_montmul

## ABI

AAPCS64 passes the buffer pointers in `x0` (`out`), `x1` (`a`), and `x2` (`b`).

```c
void febls12_m0xd201000000010000_fp12_montmul(uint64_t out[72], const uint64_t a[72], const uint64_t b[72]);
```

For the BLS12-381 seed $x$ = `-0xd201000000010000`, the base prime is
$p=(x-1)^2(x^4-x^2+1)/3+x$. The Montgomery radix is $R=2^{384}$.
The basis is $(1,u,v,uv,v^2,uv^2,w,uw,vw,uvw,v^2w,uv^2w)$ with $u^2=-1$, $v^3=1+u$, and $w^2=v$.
Each coefficient occupies six consecutive 64-bit limbs, least significant first.

### Preconditions

- Each buffer spans 576 bytes and is aligned to at least eight bytes.
  Inputs are readable and the output is writable. Each pair of buffers
  has identical start addresses or is disjoint.
- Each input coefficient is a canonical Montgomery residue in $[0,p)$.

### Postconditions

- For the stored inputs $A$ and $B$ at entry, the result is
  $ABR^{-1}$ in $\mathbb{F}_{p^{12}}$. Each output coefficient lies in $[0,p)$.
- The function writes the entire output and preserves input-only buffers
  and AAPCS64 callee-saved state.

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__4.opt.5f3db0a627f030ed.s`](opt/__4.opt.5f3db0a627f030ed.s) | **7,203.415** |

## Archived assembly cycle counts

Each entry gives the median number of hardware cycles per independent call,
including call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.18e4fcd18b480d95.s`](opt/__0.opt.18e4fcd18b480d95.s) | 30,730.235 |
| [`__1.opt.ca6bb014ded26d13.s`](opt/__1.opt.ca6bb014ded26d13.s) | 8,765.330 |
| [`__2.opt.93ef7bce69c2ff24.s`](opt/__2.opt.93ef7bce69c2ff24.s) | 7,694.907 |
| [`__3.opt.45a3a154044ea3a8.s`](opt/__3.opt.45a3a154044ea3a8.s) | 7,240.882 |
| [`__4.opt.5f3db0a627f030ed.s`](opt/__4.opt.5f3db0a627f030ed.s) | 7,203.415 |
