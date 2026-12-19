# fe2p384m2p128m2p96a2p32m1_montsqr

## ABI

AAPCS64 passes the buffer pointers in `x0` (`out`), `x1` (`a`).

```c
void fe2p384m2p128m2p96a2p32m1_montsqr(uint64_t out[6], const uint64_t a[6]);
```

The modulus is $p=2^{384}-2^{128}-2^{96}+2^{32}-1$ and the Montgomery radix is
$R=2^{384}$. Each coefficient uses 6 little-endian 64-bit limbs.

### Preconditions

- Each buffer is 48 bytes and aligned to at least eight bytes.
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
| Cortex-A76 | [`__2.opt.1a76060e4b208fcb.s`](opt/__2.opt.1a76060e4b208fcb.s) | **99.057** |

## Archived assembly cycle counts

Each entry gives the median number of hardware cycles per independent call,
including call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.78980652bb5ffe57.s`](opt/__0.opt.78980652bb5ffe57.s) <!-- SHA-256 78980652bb5ffe573c78ea995aceb0b851815065bf493bf0184de725d849ae67 --> | 223.494 |
| [`__1.opt.81a8f853ba061cfd.s`](opt/__1.opt.81a8f853ba061cfd.s) <!-- SHA-256 81a8f853ba061cfd0b604bf8fff0e2ab284c94da92a873838234aa6d6244e9a2. Generation metadata in the assembly header. sym/__1.sym.s SHA-256 773d1af9778b0b436d109d9e9b07bb13d6c648229d10a471ace69d5a43ef51bf. Solver input SHA-256 b1a0a3b303901c10f9e15cd5a506175d29d9560cfb914293caf220ae675c5802. AArch64 integer and AdvSIMD with DotProd. ARM64 Docker and Pi 5 Cortex-A76 passed 66,987 and 2,001,451 radix-2^32 reference cases, alias and ABI checks. Pi 5 Memcheck and ctgrind passed. GCC 14.2.0, GNU as 2.44, -O3 -std=c11 -Wall -Wextra -Werror -mcpu=cortex-a76. Pi 5 CPU 1, 2.4 GHz, pinned unscaled user-mode perf_event_open, 20,000 warmups, 31 samples of 200,000 independent calls. Median hardware cycles/call, overhead included. --> | 101.465 |
| [`__2.opt.1a76060e4b208fcb.s`](opt/__2.opt.1a76060e4b208fcb.s) <!-- SHA-256 1a76060e4b208fcbf900a9d70ae50c1c18b02e2078187a0c5595315902c5f90e. Generation metadata in the assembly header. sym/__2.sym.s SHA-256 6110cdf7987f3d3eef3b1d1d153cedeb244846f8db716904af885029f740ad51. Solver input SHA-256 ace986abc6d1ec8354feb747a1da3d2d974bd6aa9e7c30e1857d5b9c10f57963. AArch64 integer and AdvSIMD with DotProd. ARM64 Docker and Pi 5 Cortex-A76 passed 66,987 and 2,001,451 radix-2^32 reference cases, alias and ABI checks. Pi 5 Memcheck and ctgrind passed. GCC 14.2.0, GNU as 2.44, -O3 -std=c11 -Wall -Wextra -Werror -mcpu=cortex-a76. Pi 5 CPU 1, 2.4 GHz, pinned unscaled user-mode perf_event_open, 20,000 warmups, 31 samples of 200,000 independent calls. Median hardware cycles/call, overhead included. --> | 99.057 |
