# fe633t2p308m1_xp2a1_montsqr

## ABI

AAPCS64 passes the buffer pointers in `x0` (`out`), `x1` (`a`).

```c
void fe633t2p308m1_xp2a1_montsqr(uint64_t out[10], const uint64_t a[10]);
```

The modulus is $p=633\cdot 2^{308}-1$ and the Montgomery radix is
$R=2^{320}$. Each coefficient uses 5 little-endian 64-bit limbs. Fp2 elements store the real coefficient followed by the coefficient of $i$, where $i^2=-1$.

### Preconditions

- Each buffer is 80 bytes and aligned to at least eight bytes.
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
| Cortex-A76 | [`__11.opt.4c838b9420a19f95.s`](opt/__11.opt.4c838b9420a19f95.s) | **187.837** |

## Archived assembly cycle counts

Each entry gives the median number of hardware cycles per independent call,
including call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.0b3c679a676f9ac8.s`](opt/__0.opt.0b3c679a676f9ac8.s) | 477.242 |
| [`__1.opt.dc2fd161f864c8c9.s`](opt/__1.opt.dc2fd161f864c8c9.s) | 307.248 |
| [`__2.opt.436807a08c3a4bf9.s`](opt/__2.opt.436807a08c3a4bf9.s) | 293.679 |
| [`__3.opt.599d3edd8c41c3b7.s`](opt/__3.opt.599d3edd8c41c3b7.s) | 270.675 |
| [`__4.opt.a2ae6edffa4ea428.s`](opt/__4.opt.a2ae6edffa4ea428.s) | 272.096 |
| [`__5.opt.f43ace15b6f28199.s`](opt/__5.opt.f43ace15b6f28199.s) | 241.987 |
| [`__6.opt.52ccd89d7399d856.s`](opt/__6.opt.52ccd89d7399d856.s) | 225.295 |
| [`__7.opt.0438de2d5cfbf6b8.s`](opt/__7.opt.0438de2d5cfbf6b8.s) | 223.440 |
| [`__8.opt.0aefd70deff63dd7.s`](opt/__8.opt.0aefd70deff63dd7.s) | 221.728 |
| [`__9.opt.6714db864f3cb831.s`](opt/__9.opt.6714db864f3cb831.s) | 221.416 |
| [`__9.opt.dd3ff75d3dd2f56e.s`](opt/__9.opt.dd3ff75d3dd2f56e.s) | 217.789 |
| [`__10.opt.6d1d49e2113c4854.s`](opt/__10.opt.6d1d49e2113c4854.s) | 202.861 |
| [`__11.opt.3f304a92b4df1fe1.s`](opt/__11.opt.3f304a92b4df1fe1.s) | 195.415 |
| [`__11.opt.feacc0591fea29f3.s`](opt/__11.opt.feacc0591fea29f3.s) | 192.411 |
| [`__11.opt.4c838b9420a19f95.s`](opt/__11.opt.4c838b9420a19f95.s) | 187.837 |
