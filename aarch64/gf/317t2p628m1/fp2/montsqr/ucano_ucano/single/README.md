# fe317t2p628m1_xp2a1_montsqr

## ABI

AAPCS64 passes the buffer pointers in `x0` (`out`), `x1` (`a`).

```c
void fe317t2p628m1_xp2a1_montsqr(uint64_t out[20], const uint64_t a[20]);
```

The modulus is $p=317\cdot 2^{628}-1$ and the Montgomery radix is
$R=2^{640}$. Each coefficient uses 10 little-endian 64-bit limbs. Fp2 elements store the real coefficient followed by the coefficient of $i$, where $i^2=-1$.

### Preconditions

- Each buffer is 160 bytes and aligned to at least eight bytes.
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
| Cortex-A76 | [`__5.opt.7b21f882c7b76781.s`](opt/__5.opt.7b21f882c7b76781.s) | **574.981** |

## Archived assembly cycle counts

Each entry gives the median number of hardware cycles per independent call,
including call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.9e0f51acc816a083.s`](opt/__0.opt.9e0f51acc816a083.s) | 1,674.063 |
| [`__1.opt.4ca6ae3d536ccb15.s`](opt/__1.opt.4ca6ae3d536ccb15.s) | 866.585 |
| [`__2.opt.17d726ed7d23a6f8.s`](opt/__2.opt.17d726ed7d23a6f8.s) | 799.680 |
| [`__3.opt.2627b9d2aefd26ef.s`](opt/__3.opt.2627b9d2aefd26ef.s) | 723.809 |
| [`__4.opt.c5772f567b6f4449.s`](opt/__4.opt.c5772f567b6f4449.s) | 715.223 |
| [`__5.opt.e986a8566c833b75.s`](opt/__5.opt.e986a8566c833b75.s) | 576.780 |
| [`__5.opt.7b21f882c7b76781.s`](opt/__5.opt.7b21f882c7b76781.s) | 574.981 |
