# fe2p256m2p224a2p192a2p96m1_montsqr

## ABI

AAPCS64 passes the buffer pointers in `x0` (`out`), `x1` (`a`).

```c
void fe2p256m2p224a2p192a2p96m1_montsqr(uint64_t out[4], const uint64_t a[4]);
```

The modulus is $p=2^{256}-2^{224}+2^{192}+2^{96}-1$ and the Montgomery radix is
$R=2^{256}$. Each coefficient uses 4 little-endian 64-bit limbs.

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
| Cortex-A76 | [`__2.opt.1c67f2acadd8c9d8.s`](opt/__2.opt.1c67f2acadd8c9d8.s) | **51.165** |

## Archived assembly cycle counts

Each entry gives the median number of hardware cycles per independent call,
including call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.6e74f9ec177d1311.s`](opt/__0.opt.6e74f9ec177d1311.s) <!-- SHA-256 6e74f9ec177d13111bc66eb190280b7435af9e6e818f0c5f9ced394617c0f465 --> | 92.488 |
| [`__1.opt.7386a0faf02c6ecf.s`](opt/__1.opt.7386a0faf02c6ecf.s) <!-- SHA-256 7386a0faf02c6ecff97bebc6110b40d517d996830fe095650d562c90e8bd9187. Generation metadata in the assembly header. sym/__1.sym.s SHA-256 9ba1a33c07237a8c1db98fdcde2f163df3b72fa8f4ea1d3df4c1a84a9973bc84. Solver input SHA-256 a1cf2f7d50616d0b3fdebe33cc37801b81eaf960f03d151e4b98f8839896a627. AArch64 integer and AdvSIMD. ARM64 Docker and Pi 5 Cortex-A76 passed 66,847 and 2,001,311 radix-2^32 reference cases, alias and ABI checks. Pi 5 Memcheck and ctgrind passed. GCC 14.2.0, GNU as 2.44, -O3 -std=c11 -Wall -Wextra -Werror -mcpu=cortex-a76. Pi 5 CPU 1, 2.4 GHz, pinned unscaled user-mode perf_event_open, 20,000 warmups, 31 samples of 200,000 independent calls. Median hardware cycles/call, overhead included. --> | 59.792 |
| [`__2.opt.1c67f2acadd8c9d8.s`](opt/__2.opt.1c67f2acadd8c9d8.s) <!-- SHA-256 1c67f2acadd8c9d8052d463689367d812783d4d84839112e3c0bd6b087b1daff. Generation metadata in the assembly header. sym/__2.sym.s SHA-256 9269ab032c68f964620086f03918461a382906729e9f0bb97733cc711925e368. Solver input SHA-256 f74df8d29f732b021002b7d46c2335d1b5d5394adf74554484472b41aa8d1bc8. --> | 51.165 |
