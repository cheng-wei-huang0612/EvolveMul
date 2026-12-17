# fe77t2p566m1_montmul

## ABI

AAPCS64 passes the buffer pointers in `x0` (`out`), `x1` (`a`), and `x2` (`b`).

```c
void fe77t2p566m1_montmul(uint64_t out[9], const uint64_t a[9], const uint64_t b[9]);
```

The modulus is $p=77\cdot 2^{566}-1$ and the Montgomery radix is
$R=2^{576}$. Each coefficient uses 9 little-endian 64-bit limbs.

### Preconditions

- Each buffer is 72 bytes and aligned to at least eight bytes.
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
| Cortex-A76 | [`__4.opt.5f13d127a6b4b48a.s`](opt/__4.opt.5f13d127a6b4b48a.s) | **270.404** |

## Archived assembly cycle counts

Each entry gives the median number of hardware cycles per independent call,
including call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.af575ebf8e520d39.s`](opt/__0.opt.af575ebf8e520d39.s) | 657.929 |
| [`__1.opt.31fb4230999b80bc.s`](opt/__1.opt.31fb4230999b80bc.s) | 345.036 |
| [`__2.opt.6b322acf3ca20b95.s`](opt/__2.opt.6b322acf3ca20b95.s) | 325.239 |
| [`__2.opt.68968c09da6a96f0.s`](opt/__2.opt.68968c09da6a96f0.s) | 312.615 |
| [`__3.opt.5663cc304eb60642.s`](opt/__3.opt.5663cc304eb60642.s) | 298.256 |
| [`__4.opt.5f13d127a6b4b48a.s`](opt/__4.opt.5f13d127a6b4b48a.s) | 270.404 |
