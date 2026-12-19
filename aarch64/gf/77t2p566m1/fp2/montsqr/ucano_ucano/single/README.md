# fe77t2p566m1_xp2a1_montsqr

## ABI

AAPCS64 passes the buffer pointers in `x0` (`out`), `x1` (`a`).

```c
void fe77t2p566m1_xp2a1_montsqr(uint64_t out[18], const uint64_t a[18]);
```

The modulus is $p=77\cdot 2^{566}-1$ and the Montgomery radix is
$R=2^{576}$. Each coefficient uses 9 little-endian 64-bit limbs. Fp2 elements store the real coefficient followed by the coefficient of $i$, where $i^2=-1$.

### Preconditions

- Each buffer is 144 bytes and aligned to at least eight bytes.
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
| Cortex-A76 | [`__5.opt.91e2cdddcba86aec.s`](opt/__5.opt.91e2cdddcba86aec.s) | **479.271** |

## Archived assembly cycle counts

Each entry gives the median number of hardware cycles per independent call,
including call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.d335b4f95758d8d0.s`](opt/__0.opt.d335b4f95758d8d0.s) | 1,374.740 |
| [`__1.opt.47ffabf027ebc73a.s`](opt/__1.opt.47ffabf027ebc73a.s) | 740.886 |
| [`__2.opt.a19e2b7896f8922d.s`](opt/__2.opt.a19e2b7896f8922d.s) | 680.344 |
| [`__3.opt.2d592b0b960ba38d.s`](opt/__3.opt.2d592b0b960ba38d.s) | 605.817 |
| [`__4.opt.506baa4f0339b4fd.s`](opt/__4.opt.506baa4f0339b4fd.s) | 486.049 |
| [`__4.opt.9544285e74db7e5c.s`](opt/__4.opt.9544285e74db7e5c.s) | 481.710 |
| [`__5.opt.91e2cdddcba86aec.s`](opt/__5.opt.91e2cdddcba86aec.s) | 479.271 |
