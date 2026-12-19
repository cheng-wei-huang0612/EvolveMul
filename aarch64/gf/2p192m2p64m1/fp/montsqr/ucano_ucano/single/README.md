# fe2p192m2p64m1_montsqr

## ABI

AAPCS64 passes the buffer pointers in `x0` (`out`), `x1` (`a`).

```c
void fe2p192m2p64m1_montsqr(uint64_t out[3], const uint64_t a[3]);
```

The modulus is $p=2^{192}-2^{64}-1$ and the Montgomery radix is
$R=2^{192}$. Each coefficient uses 3 little-endian 64-bit limbs.

### Preconditions

- Each buffer is 24 bytes and aligned to at least eight bytes.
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
| Cortex-A76 | [`__2.opt.9b1d3c4ef6783651.s`](opt/__2.opt.9b1d3c4ef6783651.s) | **29.029** |

## Archived assembly cycle counts

Each entry gives the median number of hardware cycles per independent call,
including call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.f4a130acc2797fcf.s`](opt/__0.opt.f4a130acc2797fcf.s) <!-- SHA-256 f4a130acc2797fcf909a7e2b2b0c7da30f210126858cf13056af8b09d2f98221 --> | 62.011 |
| [`__1.opt.f61ef9a8c16558a9.s`](opt/__1.opt.f61ef9a8c16558a9.s) <!-- SHA-256 f61ef9a8c16558a9b4969704e92a5082187b79703b8b48e3716f345670186df5. Generation metadata in the assembly header. sym/__1.sym.s SHA-256 dafda8749bedac628fb24c6aec78593a67e5433153835043c0c85d4081a23814. Solver input SHA-256 f304cb88de45fe51425592fe654801b4a25bfcf6ad4b2e347a6b75a596ead326. AArch64 integer and AdvSIMD. ARM64 Docker and Pi 5 Cortex-A76 passed 66,777 and 2,001,241 radix-2^32 reference cases, alias and ABI checks. Pi 5 Memcheck and ctgrind passed. GCC 14.2.0, GNU as 2.44, -O3 -std=c11 -Wall -Wextra -Werror -mcpu=cortex-a76. Pi 5 CPU 1, 2.4 GHz, pinned unscaled user-mode perf_event_open, 20,000 warmups, 31 samples of 200,000 independent calls. Median hardware cycles/call, overhead included. --> | 29.397 |
| [`__2.opt.9b1d3c4ef6783651.s`](opt/__2.opt.9b1d3c4ef6783651.s) <!-- SHA-256 9b1d3c4ef6783651bf006ba106ae4f729fe178258b1b340cb3089ef8ee48b72f. Generation metadata in the assembly header. sym/__2.sym.s SHA-256 9138536f6a0e54af5a118a7587a2208ca92449554b4be79dde99e9886521c97d. Solver input SHA-256 e1b6800b0555c0d7376562cacab47e637e0f927b872491ea0cfe080a79633dd6. AArch64 integer and AdvSIMD. ARM64 Docker and Pi 5 Cortex-A76 passed 66,777 and 2,001,241 radix-2^32 reference cases, alias and ABI checks. Pi 5 Memcheck and ctgrind passed. GCC 14.2.0, GNU as 2.44, -O3 -std=c11 -Wall -Wextra -Werror -mcpu=cortex-a76. Pi 5 CPU 1, 2.4 GHz, pinned unscaled user-mode perf_event_open, 20,000 warmups, 31 samples of 200,000 independent calls. Median hardware cycles/call, overhead included. --> | 29.029 |
