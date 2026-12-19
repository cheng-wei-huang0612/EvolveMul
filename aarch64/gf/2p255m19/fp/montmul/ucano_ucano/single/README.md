# fe25519_montmul

## ABI

AAPCS64 passes the buffer pointers in `x0` (`out`), `x1` (`a`), and `x2` (`b`).

```c
void fe25519_montmul(uint64_t out[4], const uint64_t a[4], const uint64_t b[4]);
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

- The output is congruent to $ABR^{-1}$ modulo $p$ and every output
  coefficient is in $[0,p)$. Exact aliases use the input values at entry.
- The function writes the whole output. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__3.opt.ea3ae6ef94f19dc6.s`](opt/__3.opt.ea3ae6ef94f19dc6.s) | **82.434** |

## Archived assembly cycle counts

Each entry gives the median number of hardware cycles per independent call,
including call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.644a2c2279186d5a.s`](opt/__0.opt.644a2c2279186d5a.s) | 152.978 |
| [`__1.opt.1d1260e58e39aa4e.s`](opt/__1.opt.1d1260e58e39aa4e.s) | 97.918 |
| [`__2.opt.796698fa6649e3c3.s`](opt/__2.opt.796698fa6649e3c3.s) | 86.684 |
| [`__3.opt.ea3ae6ef94f19dc6.s`](opt/__3.opt.ea3ae6ef94f19dc6.s) | 82.434 |
