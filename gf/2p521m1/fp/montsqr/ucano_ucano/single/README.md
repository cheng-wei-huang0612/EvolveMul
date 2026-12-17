# fe2p521m1_montsqr

## ABI

AAPCS64 passes the buffer pointers in `x0` (`out`), `x1` (`a`).

```c
void fe2p521m1_montsqr(uint64_t out[9], const uint64_t a[9]);
```

The modulus is $p=2^{521}-1$ and the Montgomery radix is
$R=2^{576}$. Each coefficient uses 9 little-endian 64-bit limbs.

### Preconditions

- Each buffer is 72 bytes and aligned to at least eight bytes.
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
| Cortex-A76 | [`__2.opt.7c742de0e0a096e4.s`](opt/__2.opt.7c742de0e0a096e4.s) | **113.496** |

## Archived assembly cycle counts

Each entry gives the median number of hardware cycles per independent call,
including call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.c6469cee21c6c71c.s`](opt/__0.opt.c6469cee21c6c71c.s) <!-- SHA-256 c6469cee21c6c71c2ea490ce35cdbdfe4dd1d2cc018f02870afbbe5140472ecb --> | 362.075 |
| [`__1.opt.618d302b306f9bd8.s`](opt/__1.opt.618d302b306f9bd8.s) <!-- SHA-256 618d302b306f9bd8181235ac41ff102b7882598d50666dbdfae139ea76b52c28. Generation metadata in the assembly header. sym/__1.sym.s SHA-256 03c0e03e74d2961008036f4272c36ec83c703987e818745eb2d80510a2776903. Solver input SHA-256 7b2517f2228963b1e32c4fa172d2ea2bdadeb497b4827a87f7f69e1bd4b01fdf. AArch64 integer and AdvSIMD. ARM64 Docker and Pi 5 Cortex-A76 passed 67,142 and 2,001,606 radix-2^32 reference cases, alias and ABI checks. Pi 5 Memcheck and ctgrind passed. GCC 14.2.0, GNU as 2.44, -O3 -std=c11 -Wall -Wextra -Werror -mcpu=cortex-a76. Pi 5 CPU 1, 2.4 GHz, pinned unscaled user-mode perf_event_open, 20,000 warmups, 31 samples of 200,000 independent calls. Median hardware cycles/call, overhead included. --> | 123.768 |
| [`__2.opt.7c742de0e0a096e4.s`](opt/__2.opt.7c742de0e0a096e4.s) <!-- SHA-256 7c742de0e0a096e4fc704d0c78d0ba196833f8d2b7e3fcbde92114ac4f403cb9. Generation metadata in the assembly header. sym/__2.sym.s SHA-256 9955ce483bd1a64a1fe9abb5037b40014e2124b25b28352c68fc3189e4ec97d7. Solver input SHA-256 839309385bcba018e810604358580d1920363fc5e2895119401d5b6fab788f07. AArch64 integer and AdvSIMD. ARM64 Docker and Pi 5 Cortex-A76 passed 67,142 and 2,001,606 radix-2^32 reference cases, alias and ABI checks. Pi 5 Memcheck and ctgrind passed. GCC 14.2.0, GNU as 2.44, -O3 -std=c11 -Wall -Wextra -Werror -mcpu=cortex-a76. Pi 5 CPU 1, 2.4 GHz, pinned unscaled user-mode perf_event_open, 20,000 warmups, 31 samples of 200,000 independent calls. Median hardware cycles/call, overhead included. --> | 113.496 |
