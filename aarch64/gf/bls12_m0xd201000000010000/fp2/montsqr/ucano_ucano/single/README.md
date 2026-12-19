# febls12_m0xd201000000010000_fp2_montsqr

## ABI

AAPCS64 passes the buffer pointers in `x0` (`out`) and `x1` (`a`).

```c
void febls12_m0xd201000000010000_fp2_montsqr(uint64_t out[12], const uint64_t a[12]);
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

- For the stored input $A$ at entry, the result is
  $A^2R^{-1}$ in $\mathbb{F}_{p^{2}}$. Each output coefficient lies in $[0,p)$.
- The function writes the entire output and preserves input-only buffers
  and AAPCS64 callee-saved state.

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__6.opt.a997aac21caffacd.s`](opt/__6.opt.a997aac21caffacd.s) | **313.776** |

## Archived assembly cycle counts

Each entry gives the median number of hardware cycles per independent call,
including call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.67f3e5d3834877ed.s`](opt/__0.opt.67f3e5d3834877ed.s) | 1,098.683 |
| [`__1.opt.ac93e96aa8e917eb.s`](opt/__1.opt.ac93e96aa8e917eb.s) | 456.580 |
| [`__2.opt.29cebc7012444eb5.s`](opt/__2.opt.29cebc7012444eb5.s) | 393.791 |
| [`__2.opt.c31aec0b4af0c6ba.s`](opt/__2.opt.c31aec0b4af0c6ba.s) | 374.139 |
| [`__3.opt.39cb571022b9a9da.s`](opt/__3.opt.39cb571022b9a9da.s) | 353.851 |
| [`__3.opt.4260a17cda563274.s`](opt/__3.opt.4260a17cda563274.s) | 355.275 |
| [`__3.opt.e81ecbfe51b175b8.s`](opt/__3.opt.e81ecbfe51b175b8.s) | 365.768 |
| [`__4.opt.5596353310ef9f01.s`](opt/__4.opt.5596353310ef9f01.s) | 347.019 |
| [`__5.opt.852dc69996da0c6b.s`](opt/__5.opt.852dc69996da0c6b.s) | 332.206 |
| [`__6.opt.1bc238ce9f39a3f4.s`](opt/__6.opt.1bc238ce9f39a3f4.s) | 328.325 |
| [`__6.opt.a997aac21caffacd.s`](opt/__6.opt.a997aac21caffacd.s) | 313.776 |
| [`__7.opt.030490ef16c20d22.s`](opt/__7.opt.030490ef16c20d22.s) | 321.821 |
