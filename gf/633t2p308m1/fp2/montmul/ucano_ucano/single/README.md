# fe633t2p308m1_xp2a1_montmul

## ABI

AAPCS64 passes the buffer pointers in `x0` (`out`), `x1` (`a`), and `x2` (`b`).

```c
void fe633t2p308m1_xp2a1_montmul(uint64_t out[10], const uint64_t a[10], const uint64_t b[10]);
```

The modulus is $p=633\cdot 2^{308}-1$ and the Montgomery radix is
$R=2^{320}$. Each coefficient uses 5 little-endian 64-bit limbs. Fp2 elements store the real coefficient followed by the coefficient of $i$, where $i^2=-1$.

### Preconditions

- Each buffer is 80 bytes and aligned to at least eight bytes.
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
| Cortex-A76 | [`__11.opt.688356f450fa44a4.s`](opt/__11.opt.688356f450fa44a4.s) | **280.945** |

## Archived assembly cycle counts

Each entry gives the median number of hardware cycles per independent call,
including call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.f9fee23ec1ef8499.s`](opt/__0.opt.f9fee23ec1ef8499.s) | 731.825 |
| [`__1.opt.b750e13949c632b3.s`](opt/__1.opt.b750e13949c632b3.s) | 418.557 |
| [`__2.opt.35627f4e42e362c9.s`](opt/__2.opt.35627f4e42e362c9.s) | 376.849 |
| [`__3.opt.6503ef31f6a978cf.s`](opt/__3.opt.6503ef31f6a978cf.s) | 359.706 |
| [`__4.opt.e3173bb122672c39.s`](opt/__4.opt.e3173bb122672c39.s) | 348.521 |
| [`__5.opt.bbaa3f5a23f03263.s`](opt/__5.opt.bbaa3f5a23f03263.s) | 327.497 |
| [`__6.opt.2b76936b404141ee.s`](opt/__6.opt.2b76936b404141ee.s) | 323.045 |
| [`__7.opt.d557bf5d6592c697.s`](opt/__7.opt.d557bf5d6592c697.s) | 308.175 |
| [`__8.opt.a7e9f81586872dc8.s`](opt/__8.opt.a7e9f81586872dc8.s) | 304.728 |
| [`__9.opt.d5c06873eaffd94f.s`](opt/__9.opt.d5c06873eaffd94f.s) | 293.074 |
| [`__10.opt.de525220463de8d2.s`](opt/__10.opt.de525220463de8d2.s) | 283.817 |
| [`__10.opt.b3b26d9ec7cd0dbd.s`](opt/__10.opt.b3b26d9ec7cd0dbd.s) | 282.830 |
| [`__11.opt.688356f450fa44a4.s`](opt/__11.opt.688356f450fa44a4.s) | 280.945 |
