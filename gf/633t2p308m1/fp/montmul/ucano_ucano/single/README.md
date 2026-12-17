# fe633t2p308m1_montmul

## ABI

AAPCS64 passes the buffer pointers in `x0` (`out`), `x1` (`a`), and `x2` (`b`).

```c
void fe633t2p308m1_montmul(uint64_t out[5], const uint64_t a[5], const uint64_t b[5]);
```

The modulus is $p=633\cdot 2^{308}-1$ and the Montgomery radix is
$R=2^{320}$. Each coefficient uses 5 little-endian 64-bit limbs.

### Preconditions

- Each buffer is 40 bytes and aligned to at least eight bytes.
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
| Cortex-A76 | [`__6.opt.93170a7e61e6b0a1.s`](opt/__6.opt.93170a7e61e6b0a1.s) | **103.987** |

## Archived assembly cycle counts

Each entry gives the median number of hardware cycles per independent call,
including call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.fe401da61fc134dd.s`](opt/__0.opt.fe401da61fc134dd.s) | 224.613 |
| [`__1.opt.81ef4e14bec72f8a.s`](opt/__1.opt.81ef4e14bec72f8a.s) | 144.186 |
| [`__2.opt.be44064991624505.s`](opt/__2.opt.be44064991624505.s) | 140.029 |
| [`__3.opt.d397451fcae91307.s`](opt/__3.opt.d397451fcae91307.s) | 131.067 |
| [`__3.opt.437e4f561cf399d2.s`](opt/__3.opt.437e4f561cf399d2.s) | 126.269 |
| [`__4.opt.b3ccd625193b8361.s`](opt/__4.opt.b3ccd625193b8361.s) | 123.442 |
| [`__5.opt.0df3674945525ef1.s`](opt/__5.opt.0df3674945525ef1.s) | 113.008 |
| [`__6.opt.027621435c38dbf0.s`](opt/__6.opt.027621435c38dbf0.s) | 109.341 |
| [`__6.opt.93170a7e61e6b0a1.s`](opt/__6.opt.93170a7e61e6b0a1.s) | 103.987 |
