# fe2p256m2p224a2p192a2p96m1_montmul

## ABI

AAPCS64 passes the buffer pointers in `x0` (`out`), `x1` (`a`), and `x2` (`b`).

```c
void fe2p256m2p224a2p192a2p96m1_montmul(uint64_t out[4], const uint64_t a[4], const uint64_t b[4]);
```

The modulus is $p=2^{256}-2^{224}+2^{192}+2^{96}-1$ and the Montgomery radix is
$R=2^{256}$. Each coefficient uses 4 little-endian 64-bit limbs.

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
| Cortex-A76 | [`__2.opt.41aa25b89029c466.s`](opt/__2.opt.41aa25b89029c466.s) | **62.160** |

## Archived assembly cycle counts

Each entry gives the median number of hardware cycles per independent call,
including call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.bb40d18ce64ef22e.s`](opt/__0.opt.bb40d18ce64ef22e.s) <!-- SHA-256 bb40d18ce64ef22ec2dec1cbf1a10273d79e0a5edc716cc2fa38e4c2d19ef2ce --> | 132.540 |
| [`__1.opt.06b0785fdd9deaef.s`](opt/__1.opt.06b0785fdd9deaef.s) <!-- SHA-256 06b0785fdd9deaef7512207748daccd550c26fa1046efe99b3f2ac23d53a8345. Generation metadata in the assembly header. sym/__1.sym.s SHA-256 ade99c7b7c1bb94eacc66304e67c8bed9864edf236f861fc187b860aaaa9a94f. Solver input SHA-256 a861f918b242209adae6059ecb7b1a1f561c19147c86be607414069b05e39d4a. AArch64 integer and AdvSIMD with DotProd. ARM64 Docker and Pi 5 Cortex-A76 passed 71,016 and 2,005,480 radix-2^32 reference cases, alias and ABI checks. Pi 5 Memcheck and ctgrind passed. GCC 14.2.0, GNU as 2.44, -O3 -std=c11 -Wall -Wextra -Werror -mcpu=cortex-a76. Pi 5 CPU 1, 2.4 GHz, pinned unscaled user-mode perf_event_open, 20,000 warmups, 31 samples of 200,000 independent calls. Median hardware cycles/call, overhead included. --> | 66.212 |
| [`__2.opt.41aa25b89029c466.s`](opt/__2.opt.41aa25b89029c466.s) <!-- SHA-256 41aa25b89029c46601c85cae272e97b0077952f041bff96960d77bfd1c269a1d. Generation metadata in the assembly header. sym/__2.sym.s SHA-256 5120ce5d3d6027e786af39b812a019821dad65e0bf0db478b2c9b6237df8bd73. Solver input SHA-256 c323c17fd0124ff6a6272fac41550c5bc0e086d184b188d80b8086c394358bd4. --> | 62.160 |
