# fe2p224m2p96a1_montsqr

## ABI

AAPCS64 passes the buffer pointers in `x0` (`out`), `x1` (`a`).

```c
void fe2p224m2p96a1_montsqr(uint64_t out[4], const uint64_t a[4]);
```

The modulus is $p=2^{224}-2^{96}+1$ and the Montgomery radix is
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
| Cortex-A76 | [`__7.opt.9f827029ca1c3545.s`](opt/__7.opt.9f827029ca1c3545.s) | **44.176** |

## Archived assembly cycle counts

Each entry gives the median number of hardware cycles per independent call,
including call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.222de5d6467edfa5.s`](opt/__0.opt.222de5d6467edfa5.s) <!-- SHA-256 222de5d6467edfa5d62222cc65f33c44e6b70ac36e4c2767763a9d35be6bb885 --> | 103.647 |
| [`__1.opt.a1be2d28b3346efd.s`](opt/__1.opt.a1be2d28b3346efd.s) <!-- SHA-256 a1be2d28b3346efdae631cb4549f8d3e7a58ba7ed8c8cca5dce2cf755305c12e --> | 70.954 |
| [`__2.opt.2bb3d5c99f536c6d.s`](opt/__2.opt.2bb3d5c99f536c6d.s) <!-- SHA-256 2bb3d5c99f536c6d807ec07f2eec9327f238474bd8635d2f68f1edc32520c7e0 --> | 58.435 |
| [`__3.opt.607e11cc6ebdf87a.s`](opt/__3.opt.607e11cc6ebdf87a.s) <!-- SHA-256 607e11cc6ebdf87a337e4220f901517c237dd519c1ec728f19f3cf964f721370 --> | 56.678 |
| [`__3.opt.62297e86001c1283.s`](opt/__3.opt.62297e86001c1283.s) <!-- SHA-256 62297e86001c12837e352da2f886e5fe2d6674fe3cdc10ed419c0b33feff12a1 --> | 55.403 |
| [`__4.opt.ce5de7485204e73f.s`](opt/__4.opt.ce5de7485204e73f.s) <!-- SHA-256 ce5de7485204e73fffe67ce1904adafffd6efc0e2cca326978349b781628bac9 --> | 54.246 |
| [`__5.opt.422f4d5e999a8b59.s`](opt/__5.opt.422f4d5e999a8b59.s) <!-- SHA-256 422f4d5e999a8b59885cae2a6f146e61466931fe1cc204e1443a8104e3702546 --> | 53.232 |
| [`__5.opt.e1dc3aa2c1803837.s`](opt/__5.opt.e1dc3aa2c1803837.s) <!-- SHA-256 e1dc3aa2c180383756edecb13330b881fa27914ab05c963dadff52f63053a485 --> | 50.740 |
| [`__6.opt.37028a402ab1793d.s`](opt/__6.opt.37028a402ab1793d.s) <!-- SHA-256 37028a402ab1793d9a96203332015753fbd8f5725c95865abf85544b7f962405. Generation metadata in the assembly header. sym/__6.sym.s SHA-256 429119ca4bada288dbe500dee288c59b4a2c9970a2042d584516698b66a8fd65. Solver input SHA-256 c8886d779d9bb6c073e29cc23a9b690e07c6af257cf536a49eea9fe9d7a15126. AArch64 integer and AdvSIMD. ARM64 Docker and Pi 5 Cortex-A76 passed 66,815 and 2,001,279 radix-2^32 reference cases, alias and ABI checks. Pi 5 Memcheck and ctgrind passed. GCC 14.2.0, GNU as 2.44, -O3 -std=c11 -Wall -Wextra -Werror -mcpu=cortex-a76. Pi 5 CPU 1, 2.4 GHz, pinned unscaled user-mode perf_event_open, 20,000 warmups, 31 samples of 200,000 independent calls. Median hardware cycles/call, overhead included. --> | 45.846 |
| [`__7.opt.9f827029ca1c3545.s`](opt/__7.opt.9f827029ca1c3545.s) <!-- SHA-256 9f827029ca1c35453d12d8314b1780e6b4d932c6fbd3bd3341fcb95ef61504fa. Generation metadata in the assembly header. sym/__7.sym.s SHA-256 5398598a2cb680dd597a99a32188f2870691faf3abd23e666ef18a3d5abc57c7. Solver input SHA-256 9a5f2498b8deb137f5e20b714f702fe3649586abf47ba1402f87795bf0daf9fc. AArch64 integer and AdvSIMD. ARM64 Docker and Pi 5 Cortex-A76 passed 66,815 and 2,001,279 radix-2^32 reference cases, alias and ABI checks. Pi 5 Memcheck and ctgrind passed. GCC 14.2.0, GNU as 2.44, -O3 -std=c11 -Wall -Wextra -Werror -mcpu=cortex-a76. Pi 5 CPU 1, 2.4 GHz, pinned unscaled user-mode perf_event_open, 20,000 warmups, 31 samples of 200,000 independent calls. Median hardware cycles/call, overhead included. --> | 44.176 |
