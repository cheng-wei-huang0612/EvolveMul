# fe2p224m2p96a1_montmul

## ABI

AAPCS64 passes the buffer pointers in `x0` (`out`), `x1` (`a`), and `x2` (`b`).

```c
void fe2p224m2p96a1_montmul(uint64_t out[4], const uint64_t a[4], const uint64_t b[4]);
```

The modulus is $p=2^{224}-2^{96}+1$ and the Montgomery radix is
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
| Cortex-A76 | [`__10.opt.604861a586eb96ac.s`](opt/__10.opt.604861a586eb96ac.s) | **61.578** |

## Archived assembly cycle counts

Each entry gives the median number of hardware cycles per independent call,
including call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.d688dd4c05f8f177.s`](opt/__0.opt.d688dd4c05f8f177.s) <!-- SHA-256 d688dd4c05f8f1774b763ca417894fa3537cd04e2efc780633e36d3266fbb415 --> | 146.721 |
| [`__1.opt.d9ee82b64e056f7b.s`](opt/__1.opt.d9ee82b64e056f7b.s) <!-- SHA-256 d9ee82b64e056f7bcb3d1f49e1f0a2e191f4e37c957b32426a5bb48c09831366 --> | 83.459 |
| [`__2.opt.397764c82e0c4ff1.s`](opt/__2.opt.397764c82e0c4ff1.s) <!-- SHA-256 397764c82e0c4ff12e8fa80fec3c4e0c55b1ee9bbafe28cde93e074e93ced4b5 --> | 80.600 |
| [`__3.opt.394779ff8175a1ec.s`](opt/__3.opt.394779ff8175a1ec.s) <!-- SHA-256 394779ff8175a1eccf29df7cf00ad9b41f9da3117f9d3b8eb34afb6c487f6833 --> | 79.666 |
| [`__4.opt.b2a0b383552422dd.s`](opt/__4.opt.b2a0b383552422dd.s) <!-- SHA-256 b2a0b383552422ddfffe156c9a5d749b86a20b29bf4ef16db8d08ad6ceaf1833 --> | 76.789 |
| [`__4.opt.bce8af44b051d8d1.s`](opt/__4.opt.bce8af44b051d8d1.s) <!-- SHA-256 bce8af44b051d8d109b3a9fe8a54f82e5e94ea211ed48c11c18dc1e3af943e1e --> | 74.707 |
| [`__5.opt.95894501c1cc5443.s`](opt/__5.opt.95894501c1cc5443.s) <!-- SHA-256 95894501c1cc544389e7dc10502ce9c9cbe83adc4e69f010dd9bc9a05fb33700 --> | 73.591 |
| [`__6.opt.c0a90d945fdaffa9.s`](opt/__6.opt.c0a90d945fdaffa9.s) <!-- SHA-256 c0a90d945fdaffa9aa941967e17dbc09103b5f6fb0f2bb1788a04df96998913e --> | 71.989 |
| [`__7.opt.73e84c7357383b86.s`](opt/__7.opt.73e84c7357383b86.s) <!-- SHA-256 73e84c7357383b86112622d4237b84ff7f9e096503370f61dd175ed49105fc45 --> | 69.241 |
| [`__7.opt.782df6af5e4f55a2.s`](opt/__7.opt.782df6af5e4f55a2.s) <!-- SHA-256 782df6af5e4f55a2363523342c93d9eb8b20d2504c17a5242fed4662c05d8132 --> | 68.591 |
| [`__8.opt.425ad9acc5da0a92.s`](opt/__8.opt.425ad9acc5da0a92.s) <!-- SHA-256 425ad9acc5da0a92aac069493db1b14e0cc247e99bfcfa3df4cbac4aa0f95899 --> | 68.447 |
| [`__9.opt.b190010bac9bfb9a.s`](opt/__9.opt.b190010bac9bfb9a.s) <!-- SHA-256 b190010bac9bfb9a5cae3459374b982c1fd46330b0f2fa5a5b402d7b8d992bf8. Generation metadata in the assembly header. sym/__9.sym.s SHA-256 c55bde2c02708334894979bfc5881869be913eb0a47d78753ec2631fc0744f95. Solver input SHA-256 d65e5885ed24dcd60cfc628b6af55b45d896857fe87eac80446232e6db221cb0. AArch64 integer and AdvSIMD. ARM64 Docker and Pi 5 Cortex-A76 passed 70,984 and 2,005,448 radix-2^32 reference cases, alias and ABI checks. Pi 5 Memcheck and ctgrind passed. GCC 14.2.0, GNU as 2.44, -O3 -std=c11 -Wall -Wextra -Werror -mcpu=cortex-a76. Pi 5 CPU 1, 2.4 GHz, pinned unscaled user-mode perf_event_open, 20,000 warmups, 31 samples of 200,000 independent calls. Median hardware cycles/call, overhead included. --> | 63.383 |
| [`__10.opt.604861a586eb96ac.s`](opt/__10.opt.604861a586eb96ac.s) <!-- SHA-256 604861a586eb96ac6f58aadf7ef22d3da15c40deb15dbb694c0d367704a2e7a9. Generation metadata in the assembly header. sym/__10.sym.s SHA-256 9cfa829a56f0c18ebc37b900eabf5511c19e7857ab7f664b8b44750bb5aa9983. Solver input SHA-256 d569156d74204253cdae7c71260e53b734b5b8c5e8f2491df8b65bdd6f20ef65. AArch64 integer and AdvSIMD. ARM64 Docker and Pi 5 Cortex-A76 passed 70,984 and 2,005,448 radix-2^32 reference cases, alias and ABI checks. Pi 5 Memcheck and ctgrind passed. GCC 14.2.0, GNU as 2.44, -O3 -std=c11 -Wall -Wextra -Werror -mcpu=cortex-a76. Pi 5 CPU 1, 2.4 GHz, pinned unscaled user-mode perf_event_open, 20,000 warmups, 31 samples of 200,000 independent calls. Median hardware cycles/call, overhead included. --> | 61.578 |
