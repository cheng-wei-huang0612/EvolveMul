# febls12_m0xd201000000010000_montmul

## ABI

AAPCS64 passes the buffer pointers in `x0` (`out`), `x1` (`a`), and `x2` (`b`).

```c
void febls12_m0xd201000000010000_montmul(uint64_t out[6], const uint64_t a[6], const uint64_t b[6]);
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

- For the stored inputs $A$ and $B$ at entry, the result is
  $ABR^{-1}$ in $\mathbb{F}_{p}$. Each output coefficient lies in $[0,p)$.
- The function writes the entire output and preserves input-only buffers
  and AAPCS64 callee-saved state.

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__5.opt.aacf0274c1c43851.s`](opt/__5.opt.aacf0274c1c43851.s) | **156.134** |

## Archived assembly cycle counts

Each entry gives the median number of hardware cycles per independent call,
including call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.8959e8603664be43.s`](opt/__0.opt.8959e8603664be43.s) | 533.680 |
| [`__1.opt.934fcbce780bba2d.s`](opt/__1.opt.934fcbce780bba2d.s) | 179.515 |
| [`__2.opt.4124c271a5885527.s`](opt/__2.opt.4124c271a5885527.s) | 171.231 |
| [`__3.opt.888cc94f68bf81ea.s`](opt/__3.opt.888cc94f68bf81ea.s) | 166.489 |
| [`__3.opt.9a586e60b59f9678.s`](opt/__3.opt.9a586e60b59f9678.s) | 171.161 |
| [`__4.opt.c2eef67acf6328c0.s`](opt/__4.opt.c2eef67acf6328c0.s) | 164.054 |
| [`__5.opt.966f788ab1a23809.s`](opt/__5.opt.966f788ab1a23809.s) | 163.228 |
| [`__5.opt.aacf0274c1c43851.s`](opt/__5.opt.aacf0274c1c43851.s) | 156.134 |
| [`__6.opt.b9b66e723ef8f9d3.s`](opt/__6.opt.b9b66e723ef8f9d3.s) | 159.010 |
| [`__7.opt.9d026034cad263b2.s`](opt/__7.opt.9d026034cad263b2.s) | 159.319 |
