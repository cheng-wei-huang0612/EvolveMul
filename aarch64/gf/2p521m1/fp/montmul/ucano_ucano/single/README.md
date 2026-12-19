# fe2p521m1_montmul

## ABI

AAPCS64 passes the buffer pointers in `x0` (`out`), `x1` (`a`), and `x2` (`b`).

```c
void fe2p521m1_montmul(uint64_t out[9], const uint64_t a[9], const uint64_t b[9]);
```

The modulus is $p=2^{521}-1$ and the Montgomery radix is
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
| Cortex-A76 | [`__1.opt.67bf47a876b37ab3.s`](opt/__1.opt.67bf47a876b37ab3.s) | **159.834** |

## Archived assembly cycle counts

Each entry gives the median number of hardware cycles per independent call,
including call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.8bce16fbeaa5b2ae.s`](opt/__0.opt.8bce16fbeaa5b2ae.s) <!-- SHA-256 8bce16fbeaa5b2ae2f358c79eccf933c7f8f0a38a1c4a5d6f7d27a6c36e9d026 --> | 608.774 |
| [`__1.opt.67bf47a876b37ab3.s`](opt/__1.opt.67bf47a876b37ab3.s) <!-- SHA-256 67bf47a876b37ab33f57a9be1721bab0edeb5bd033cfd79d8196bf9154169a66. Generation metadata in the assembly header. sym/__1.sym.s SHA-256 f758cbf6fd0fc4ee24d8b1155d7ed266170fac3302436c53d6d00e28b4c1baed. Solver input SHA-256 7089de64147249b5cb8c0be5daa000c7931d578692e78bf35148d925ca9cb2b6. AArch64 integer and AdvSIMD with DotProd. ARM64 Docker and Pi 5 Cortex-A76 passed 74,656 and 2,009,120 radix-2^32 reference cases, alias and ABI checks. Pi 5 Memcheck and ctgrind passed. GCC 14.2.0, GNU as 2.44, -O3 -std=c11 -Wall -Wextra -Werror -mcpu=cortex-a76. Pi 5 CPU 1, 2.4 GHz, pinned unscaled user-mode perf_event_open, 20,000 warmups, 31 samples of 200,000 independent calls. Median hardware cycles/call, overhead included. --> | 159.834 |
