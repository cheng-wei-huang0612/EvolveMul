# fe2p384m2p128m2p96a2p32m1_montmul

## ABI

AAPCS64 passes the buffer pointers in `x0` (`out`), `x1` (`a`), and `x2` (`b`).

```c
void fe2p384m2p128m2p96a2p32m1_montmul(uint64_t out[6], const uint64_t a[6], const uint64_t b[6]);
```

The modulus is $p=2^{384}-2^{128}-2^{96}+2^{32}-1$ and the Montgomery radix is
$R=2^{384}$. Each coefficient uses 6 little-endian 64-bit limbs.

### Preconditions

- Each buffer is 48 bytes and aligned to at least eight bytes.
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
| Cortex-A76 | [`__2.opt.a3ba29e6250a6fa0.s`](opt/__2.opt.a3ba29e6250a6fa0.s) | **106.473** |

## Archived assembly cycle counts

Each entry gives the median number of hardware cycles per independent call,
including call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.87bd6b46dcc54021.s`](opt/__0.opt.87bd6b46dcc54021.s) <!-- SHA-256 87bd6b46dcc54021379cb0207f3ab48c59bb28f4fb6496e7d966d140f3c218ce --> | 327.030 |
| [`__1.opt.56b6ab75fc47790d.s`](opt/__1.opt.56b6ab75fc47790d.s) <!-- SHA-256 56b6ab75fc47790d2171240a370dccf3d15c2ac4dbbfb1e0f2e821a2a4a11c32. Generation metadata in the assembly header. sym/__1.sym.s SHA-256 c27e933dc24467692f22f5881e4f95915942431fa2a8bdd6c14d2d4dede2b7cf. Solver input SHA-256 6f393ec3459325c01d27357b02b1a7c5eada72b70692f95ebab4da3f308212af. AArch64 integer and AdvSIMD with DotProd. ARM64 Docker and Pi 5 Cortex-A76 passed 72,224 and 2,006,688 radix-2^32 reference cases, alias and ABI checks. Pi 5 Memcheck and ctgrind passed. GCC 14.2.0, GNU as 2.44, -O3 -std=c11 -Wall -Wextra -Werror -mcpu=cortex-a76. Pi 5 CPU 1, 2.4 GHz, pinned unscaled user-mode perf_event_open, 20,000 warmups, 31 samples of 200,000 independent calls. Median hardware cycles/call, overhead included. --> | 107.330 |
| [`__2.opt.a3ba29e6250a6fa0.s`](opt/__2.opt.a3ba29e6250a6fa0.s) <!-- SHA-256 a3ba29e6250a6fa03f402e4c369ecd876af161475bc0ed242d4ae5fe0da57421. Generation metadata in the assembly header. sym/__2.sym.s SHA-256 ce8b9c065410ee9a1f6584c75d0394b27d04e06b2938503bfc197d97ce74e694. Solver input SHA-256 bccc158733f81671411dd5e245811a402de589514dd0ae19ed0ac66298d7a9a7. AArch64 integer and AdvSIMD with DotProd. ARM64 Docker and Pi 5 Cortex-A76 passed 72,224 and 2,006,688 radix-2^32 reference cases, alias and ABI checks. Pi 5 Memcheck and ctgrind passed. GCC 14.2.0, GNU as 2.44, -O3 -std=c11 -Wall -Wextra -Werror -mcpu=cortex-a76. Pi 5 CPU 1, 2.4 GHz, pinned unscaled user-mode perf_event_open, 20,000 warmups, 31 samples of 200,000 independent calls. Median hardware cycles/call, overhead included. --> | 106.473 |
