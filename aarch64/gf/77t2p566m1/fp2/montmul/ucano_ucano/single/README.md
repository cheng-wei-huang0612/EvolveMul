# fe77t2p566m1_xp2a1_montmul

## ABI

AAPCS64 passes the buffer pointers in `x0` (`out`), `x1` (`a`), and `x2` (`b`).

```c
void fe77t2p566m1_xp2a1_montmul(uint64_t out[18], const uint64_t a[18], const uint64_t b[18]);
```

The modulus is $p=77\cdot 2^{566}-1$ and the Montgomery radix is
$R=2^{576}$. Each coefficient uses 9 little-endian 64-bit limbs. Fp2 elements store the real coefficient followed by the coefficient of $i$, where $i^2=-1$.

### Preconditions

- Each buffer is 144 bytes and aligned to at least eight bytes.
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
| Cortex-A76 | [`__9.opt.78ebf8687d7f9cfe.s`](opt/__9.opt.78ebf8687d7f9cfe.s) | **777.580** |

## Archived assembly cycle counts

Each entry gives the median number of hardware cycles per independent call,
including call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.3025a75022dc6c07.s`](opt/__0.opt.3025a75022dc6c07.s) | 2,087.424 |
| [`__1.opt.beb1981fa7acc575.s`](opt/__1.opt.beb1981fa7acc575.s) | 1,037.778 |
| [`__2.opt.41ff43f7dd8d9365.s`](opt/__2.opt.41ff43f7dd8d9365.s) | 992.449 |
| [`__3.opt.cd661ca8392cdff7.s`](opt/__3.opt.cd661ca8392cdff7.s) | 956.410 |
| [`__4.opt.8c4583af2ad716d5.s`](opt/__4.opt.8c4583af2ad716d5.s) | 936.935 |
| [`__4.opt.18a24e31014c1b8c.s`](opt/__4.opt.18a24e31014c1b8c.s) | 857.865 |
| [`__5.opt.6c43299ac9cfd70a.s`](opt/__5.opt.6c43299ac9cfd70a.s) | 847.539 |
| [`__6.opt.5643b6167d1a05ea.s`](opt/__6.opt.5643b6167d1a05ea.s) | 841.802 |
| [`__7.opt.7586acb977debd09.s`](opt/__7.opt.7586acb977debd09.s) | 826.285 |
| [`__7.opt.d846117bddb87743.s`](opt/__7.opt.d846117bddb87743.s) | 822.910 |
| [`__8.opt.67de009b4e9c6c97.s`](opt/__8.opt.67de009b4e9c6c97.s) | 820.986 |
| [`__7.opt.364f05acc6a60b17.s`](opt/__7.opt.364f05acc6a60b17.s) | 814.586 |
| [`__9.opt.78ebf8687d7f9cfe.s`](opt/__9.opt.78ebf8687d7f9cfe.s) | 777.580 |
