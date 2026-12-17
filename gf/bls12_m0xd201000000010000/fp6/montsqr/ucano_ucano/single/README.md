# febls12_m0xd201000000010000_fp6_montsqr

## ABI

AAPCS64 passes the buffer pointers in `x0` (`out`) and `x1` (`a`).

```c
void febls12_m0xd201000000010000_fp6_montsqr(uint64_t out[36], const uint64_t a[36]);
```

For the BLS12-381 seed $x$ = `-0xd201000000010000`, the base prime is
$p=(x-1)^2(x^4-x^2+1)/3+x$. The Montgomery radix is $R=2^{384}$.
The basis is $(1,u,v,uv,v^2,uv^2)$ with $u^2=-1$ and $v^3=1+u$.
Each coefficient occupies six consecutive 64-bit limbs, least significant first.

### Preconditions

- Each buffer spans 288 bytes and is aligned to at least eight bytes.
  Inputs are readable and the output is writable. Each pair of buffers
  has identical start addresses or is disjoint.
- Each input coefficient is a canonical Montgomery residue in $[0,p)$.

### Postconditions

- For the stored input $A$ at entry, the result is
  $A^2R^{-1}$ in $\mathbb{F}_{p^{6}}$. Each output coefficient lies in $[0,p)$.
- The function writes the entire output and preserves input-only buffers
  and AAPCS64 callee-saved state.

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__6.opt.b8a8734b8a180b27.s`](opt/__6.opt.b8a8734b8a180b27.s) | **1,687.906** |

## Archived assembly cycle counts

Each entry gives the median number of hardware cycles per independent call,
including call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.569380f8c7908936.s`](opt/__0.opt.569380f8c7908936.s) | 6,773.329 |
| [`__1.opt.a44d0eef426b48cb.s`](opt/__1.opt.a44d0eef426b48cb.s) | 2,293.099 |
| [`__2.opt.15729abc7ed9d977.s`](opt/__2.opt.15729abc7ed9d977.s) | 2,122.154 |
| [`__3.opt.cb84ce7a71235a60.s`](opt/__3.opt.cb84ce7a71235a60.s) | 1,999.227 |
| [`__3.opt.feb53e9ae3923f8e.s`](opt/__3.opt.feb53e9ae3923f8e.s) | 1,932.546 |
| [`__4.opt.19da0e88991a5137.s`](opt/__4.opt.19da0e88991a5137.s) | 1,808.776 |
| [`__5.opt.4915c51b1130a058.s`](opt/__5.opt.4915c51b1130a058.s) | 1,768.473 |
| [`__6.opt.3e31f8eeab15704b.s`](opt/__6.opt.3e31f8eeab15704b.s) | 1,723.144 |
| [`__6.opt.b8a8734b8a180b27.s`](opt/__6.opt.b8a8734b8a180b27.s) | 1,687.906 |
| [`__7.opt.90815c543388eab7.s`](opt/__7.opt.90815c543388eab7.s) | 1,698.152 |
