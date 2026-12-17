# febls12_m0xd201000000010000_fp6_montmul

## ABI

AAPCS64 passes the buffer pointers in `x0` (`out`), `x1` (`a`), and `x2` (`b`).

```c
void febls12_m0xd201000000010000_fp6_montmul(uint64_t out[36], const uint64_t a[36], const uint64_t b[36]);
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

- For the stored inputs $A$ and $B$ at entry, the result is
  $ABR^{-1}$ in $\mathbb{F}_{p^{6}}$. Each output coefficient lies in $[0,p)$.
- The function writes the entire output and preserves input-only buffers
  and AAPCS64 callee-saved state.

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__6.opt.69337d252adee2f9.s`](opt/__6.opt.69337d252adee2f9.s) | **2,441.199** |

## Archived assembly cycle counts

Each entry gives the median number of hardware cycles per independent call,
including call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.577814e754884fc1.s`](opt/__0.opt.577814e754884fc1.s) | 10,143.626 |
| [`__1.opt.7b53c3d8845d55fd.s`](opt/__1.opt.7b53c3d8845d55fd.s) | 3,061.395 |
| [`__2.opt.b875d06af543598b.s`](opt/__2.opt.b875d06af543598b.s) | 2,811.811 |
| [`__3.opt.520880ea16145dd0.s`](opt/__3.opt.520880ea16145dd0.s) | 2,653.931 |
| [`__3.opt.8272650489463bdb.s`](opt/__3.opt.8272650489463bdb.s) | 2,565.531 |
| [`__4.opt.48e2e37416fd1b05.s`](opt/__4.opt.48e2e37416fd1b05.s) | 2,509.904 |
| [`__5.opt.570a6f4f47f2d05b.s`](opt/__5.opt.570a6f4f47f2d05b.s) | 2,451.888 |
| [`__6.opt.69337d252adee2f9.s`](opt/__6.opt.69337d252adee2f9.s) | 2,441.199 |
