# fe2p192m2p64m1_montmul

## ABI

AAPCS64 passes the buffer pointers in `x0` (`out`), `x1` (`a`), and `x2` (`b`).

```c
void fe2p192m2p64m1_montmul(uint64_t out[3], const uint64_t a[3], const uint64_t b[3]);
```

The modulus is $p=2^{192}-2^{64}-1$ and the Montgomery radix is
$R=2^{192}$. Each coefficient uses 3 little-endian 64-bit limbs.

### Preconditions

- Each buffer is 24 bytes and aligned to at least eight bytes.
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
| Cortex-A76 | [`__2.opt.e17e9bf63b64bfbd.s`](opt/__2.opt.e17e9bf63b64bfbd.s) | **46.494** |

## Archived assembly cycle counts

Each entry gives the median number of hardware cycles per independent call,
including call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.61c240ac006ffae9.s`](opt/__0.opt.61c240ac006ffae9.s) <!-- SHA-256 61c240ac006ffae910985d6c57f9cf69474ec72090cf6391474a9b232a793864 --> | 82.707 |
| [`__1.opt.de5fe9a713c3209b.s`](opt/__1.opt.de5fe9a713c3209b.s) <!-- SHA-256 de5fe9a713c3209b611765e0e18f266a88289d807b6487a3b6d03ef672962c72. Generation metadata in the assembly header. sym/__1.sym.s SHA-256 11cb1d872d7558b3a34cedf77b3524360cc3e7fe460da870c0d78e4c17f94197. Solver input SHA-256 17da9d8856e23bab8b09d396b00bc098aef8932e506b96761f2122e65ad161e9. AArch64 integer and AdvSIMD. ARM64 Docker and Pi 5 Cortex-A76 passed 70,547 and 2,005,011 radix-2^32 reference cases, alias and ABI checks. Pi 5 Memcheck and ctgrind passed. GCC 14.2.0, GNU as 2.44, -O3 -std=c11 -Wall -Wextra -Werror -mcpu=cortex-a76. Pi 5 CPU 1, 2.4 GHz, pinned unscaled user-mode perf_event_open, 20,000 warmups, 31 samples of 200,000 independent calls. Median hardware cycles/call, overhead included. --> | 47.175 |
| [`__2.opt.e17e9bf63b64bfbd.s`](opt/__2.opt.e17e9bf63b64bfbd.s) <!-- SHA-256 e17e9bf63b64bfbd94124bfa2338de3e5f51bd60fe8d0f91afe77a817a476c36. Generation metadata in the assembly header. sym/__2.sym.s SHA-256 2840775e25f9581053ec3b644e6aa8302d94e763f05098be6245bf8d43ae2810. Solver input SHA-256 618e5f9a4989405e188afa81dc9f015023d1dc30a3f5168d6b6c018cb6a567e5. AArch64 integer and AdvSIMD. ARM64 Docker and Pi 5 Cortex-A76 passed 70,547 and 2,005,011 radix-2^32 reference cases, alias and ABI checks. Pi 5 Memcheck and ctgrind passed. GCC 14.2.0, GNU as 2.44, -O3 -std=c11 -Wall -Wextra -Werror -mcpu=cortex-a76. Pi 5 CPU 1, 2.4 GHz, pinned unscaled user-mode perf_event_open, 20,000 warmups, 31 samples of 200,000 independent calls. Median hardware cycles/call, overhead included. --> | 46.494 |
