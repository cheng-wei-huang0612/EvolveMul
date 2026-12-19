# fe41t2p758m1_montmul

## ABI

AAPCS64 passes the buffer pointers in `x0` (`out`), `x1` (`a`), and `x2` (`b`).

```c
void fe41t2p758m1_montmul(uint64_t out[12], const uint64_t a[12], const uint64_t b[12]);
```

The modulus is $p=41\cdot 2^{758}-1$ and the Montgomery radix is
$R=2^{768}$. Each coefficient uses 12 little-endian 64-bit limbs.

### Preconditions

- Each buffer is 96 bytes and aligned to at least eight bytes.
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
| Cortex-A76 | [`__7.opt.bf6122799372fd97.s`](opt/__7.opt.bf6122799372fd97.s) | **441.163** |

## Archived assembly cycle counts

Each entry gives the median number of hardware cycles per independent call,
including call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.8493d852f6f84772.s`](opt/__0.opt.8493d852f6f84772.s) | 1,143.949 |
| [`__1.opt.68995819f6f58811.s`](opt/__1.opt.68995819f6f58811.s) | 554.215 |
| [`__2.opt.c6bfa5281021cc51.s`](opt/__2.opt.c6bfa5281021cc51.s) | 535.904 |
| [`__3.opt.0ecf94ea7d7cdb8e.s`](opt/__3.opt.0ecf94ea7d7cdb8e.s) | 527.665 |
| [`__3.opt.1af9282208b2bace.s`](opt/__3.opt.1af9282208b2bace.s) | 523.943 |
| [`__4.opt.cdaef752e052f73e.s`](opt/__4.opt.cdaef752e052f73e.s) | 493.991 |
| [`__4.opt.c682762cce3543f2.s`](opt/__4.opt.c682762cce3543f2.s) | 477.861 |
| [`__5.opt.f49ce99707025ba2.s`](opt/__5.opt.f49ce99707025ba2.s) | 468.859 |
| [`__5.opt.4d44f2d54fa0f685.s`](opt/__5.opt.4d44f2d54fa0f685.s) | 467.601 |
| [`__6.opt.9fadbfa581beb11e.s`](opt/__6.opt.9fadbfa581beb11e.s) | 465.543 |
| [`__5.opt.28a590b321d6f7aa.s`](opt/__5.opt.28a590b321d6f7aa.s) | 459.577 |
| [`__7.opt.bf6122799372fd97.s`](opt/__7.opt.bf6122799372fd97.s) | 441.163 |
