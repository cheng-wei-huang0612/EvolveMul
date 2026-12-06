# Standalone fe3t2p324m1_xp2a1_montmul

Run `./do` on AArch64 Linux. It builds and tests the selected assembly
before timing it. A build or correctness failure exits nonzero.

```c
void fe3t2p324m1_xp2a1_montmul(uint64_t out[12],
                              const uint64_t a[12], const uint64_t b[12]);
```

The function multiplies two elements of $\mathbb F_p[X]/(X^2+1)$ with
$p=3\cdot 2^{324}-1$ and $R=2^{384}$. Each 96-byte buffer is aligned to
eight bytes. Six little-endian words hold the constant coefficient and six
hold the coefficient of $i$. Every coefficient is a canonical Montgomery
residue in $[0,p)$. The output coefficients are the two results of the
ordinary extension product multiplied by $R^{-1}$ modulo $p$. Buffer
pairs may have identical starts or be disjoint.

## Selected artifact

| Actual test CPU | Runner | Selected artifact | Full SHA-256 |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__15.opt.5a8274e0215104ea.s`](cortex-a76/__15.opt.5a8274e0215104ea.s) | `5a8274e0215104eae47a6f5d13e2ae8923454a3d6a6fef46e9800a8e5dcfb9ab` |

The root [`./do`](do) selects Cortex-A76 on AArch64 Linux.

The selected source interleaves one scalar Karatsuba product with two SIMD products with unsigned 28-bit digits. Both output coefficients use the carry-corrected shift-by-four and shift-by-five Montgomery reduction. The byte-shuffle index occupies an aligned 16-byte read-only constant included in the assembly.

The assembly requires AArch64 with Advanced SIMD. Build dependencies
are a GNU-compatible C compiler and assembler, Linux development headers,
a POSIX shell, and `sha256sum`. The runner uses
`-O3 -std=c11 -Wall -Wextra -Werror` and defaults to `-mcpu=cortex-a76`.
Set `CC` or `CPU_FLAGS` to override the compiler or ISA flags. An
explicit assembly path can be passed as the first argument.

## Recorded validation and speed

The exact artifact passed 2,115,497 cases on Pi 5 with Debian GCC 14.2.0-19,
GNU Assembler 2.44, glibc 2.41 and Linux `6.18.39+rpt-rpi-2712`.
It passed the same suite in `cesare_ce_dev:arm64` with GCC 13.3.0,
GNU Assembler 2.42, glibc 2.39 and `-march=armv8-a`. The oracle uses
schoolbook multiplication, bitwise reduction and an independently computed
Montgomery inverse. The test checks Montgomery identities, canonical
outputs, carries, exact aliases, guards and callee-saved registers.

The Pi 5 test ran on an isolated copy of the package. The benchmark used
CPU 1 with the performance governor, 51 samples of one million calls
and 256 deterministic operand pairs. The runner used a pinned, unscaled
user-mode Linux `perf_event_open` CPU-cycle counter. The results include
wrapper, stores, and call and loop costs.

| Target | Min cycles/call | Median cycles/call | p90 cycles/call | Median ns/call |
| --- | ---: | ---: | ---: | ---: |
| `__15.opt.5a8274e0215104ea.s` | 288.173 | **288.440** | 288.601 | 120.249 |
| Empty call | 3.250 | 3.291 | 3.366 | 1.373 |

The bracketing `__0` medians were 341.985 and 342.011 cycles/call. The selected assembly used 15.66% fewer cycles than their mean.

```sh
CPU=1 REPS=51 CALLS=1000000 RANDOM_CASES=2000000 ./do
```

If the PMU event cannot be opened, the runner reports the reason
and estimates cycles using a dependent ADD chain with an explicit
assumption of one cycle per ADD.
