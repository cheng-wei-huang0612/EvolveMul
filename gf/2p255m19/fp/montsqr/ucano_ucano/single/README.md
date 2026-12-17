# fe25519_montsqr

## ABI

AAPCS64 passes the buffer pointers in `x0` (`out`), `x1` (`a`).

```c
void fe25519_montsqr(uint64_t out[4], const uint64_t a[4]);
```

The modulus is $p=2^{255}-19$ and the Montgomery radix is
$R=2^{256}$. Each coefficient uses 4 little-endian 64-bit limbs.
The Montgomery representation of one is $R \bmod p=38$.

### Preconditions

- Each buffer is 32 bytes and aligned to at least eight bytes.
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
| Cortex-A76 | [`__4.opt.ed59db6963690108.s`](opt/__4.opt.ed59db6963690108.s) | **71.042** |

## Archived assembly cycle counts

Each entry gives the median number of hardware cycles per independent call,
including call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.687ff00329e8d39b.s`](opt/__0.opt.687ff00329e8d39b.s) | 110.316 |
| [`__1.opt.7b5084a7fd79ba05.s`](opt/__1.opt.7b5084a7fd79ba05.s) | 96.996 |
| [`__2.opt.70ee2764f3b3a90c.s`](opt/__2.opt.70ee2764f3b3a90c.s) | 76.501 |
| [`__3.opt.4f6cfb85c4652e97.s`](opt/__3.opt.4f6cfb85c4652e97.s) | 72.003 |
| [`__4.opt.ed59db6963690108.s`](opt/__4.opt.ed59db6963690108.s) | 71.042 |
