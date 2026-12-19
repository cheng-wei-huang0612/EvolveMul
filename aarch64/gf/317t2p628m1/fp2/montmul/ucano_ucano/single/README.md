# fe317t2p628m1_xp2a1_montmul

## ABI

AAPCS64 passes the buffer pointers in `x0` (`out`), `x1` (`a`), and `x2` (`b`).

```c
void fe317t2p628m1_xp2a1_montmul(uint64_t out[20], const uint64_t a[20], const uint64_t b[20]);
```

The modulus is $p=317\cdot 2^{628}-1$ and the Montgomery radix is
$R=2^{640}$. Each coefficient uses 10 little-endian 64-bit limbs. Fp2 elements store the real coefficient followed by the coefficient of $i$, where $i^2=-1$.

### Preconditions

- Each buffer is 160 bytes and aligned to at least eight bytes.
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
| Cortex-A76 | [`__10.opt.306aa58475fa432a.s`](opt/__10.opt.306aa58475fa432a.s) | **908.766** |

## Archived assembly cycle counts

Each entry gives the median number of hardware cycles per independent call,
including call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.355cf2d0eb404ad9.s`](opt/__0.opt.355cf2d0eb404ad9.s) | 2,541.335 |
| [`__1.opt.c5de0e4692bd3cdb.s`](opt/__1.opt.c5de0e4692bd3cdb.s) | 1,229.132 |
| [`__2.opt.f62e5b45cdb52545.s`](opt/__2.opt.f62e5b45cdb52545.s) | 1,161.948 |
| [`__3.opt.742ec49ae42cfdfd.s`](opt/__3.opt.742ec49ae42cfdfd.s) | 1,123.863 |
| [`__4.opt.7f32c0b0e58f7fc9.s`](opt/__4.opt.7f32c0b0e58f7fc9.s) | 1,101.071 |
| [`__4.opt.4f6f25556692864d.s`](opt/__4.opt.4f6f25556692864d.s) | 1,013.552 |
| [`__5.opt.e00f6902dbab9008.s`](opt/__5.opt.e00f6902dbab9008.s) | 1,003.682 |
| [`__6.opt.77ae2eb50b80ead7.s`](opt/__6.opt.77ae2eb50b80ead7.s) | 1,010.598 |
| [`__7.opt.ca3cc32498af4211.s`](opt/__7.opt.ca3cc32498af4211.s) | 984.080 |
| [`__8.opt.580e66530fd8ae7c.s`](opt/__8.opt.580e66530fd8ae7c.s) | 975.208 |
| [`__8.opt.fc4e99b130a6cfa1.s`](opt/__8.opt.fc4e99b130a6cfa1.s) | 974.464 |
| [`__8.opt.df25bb1936be6c6b.s`](opt/__8.opt.df25bb1936be6c6b.s) | 975.142 |
| [`__8.opt.3ab63fbacf7b3100.s`](opt/__8.opt.3ab63fbacf7b3100.s) | 966.379 |
| [`__9.opt.39031e79ff93562e.s`](opt/__9.opt.39031e79ff93562e.s) | 957.874 |
| [`__10.opt.306aa58475fa432a.s`](opt/__10.opt.306aa58475fa432a.s) | 908.766 |
