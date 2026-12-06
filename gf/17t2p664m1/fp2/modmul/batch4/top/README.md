# Standalone fe17t2p664m1_xp2a1_mul4

Run `./do` on AArch64 Linux with Advanced SIMD, a GCC-compatible compiler,
GNU assembler and `sha256sum`. The runner prints the artifact digest
and runs the correctness suite before timing. An optional argument
selects a different assembly file that exports the same symbol.

The modulus is $p=17\cdot2^{664}-1$. Each coefficient occupies 11
little-endian `uint64_t` limbs and uses the ordinary representative in
$[0,p)$. Buffers are 704 bytes and eight-byte aligned. Any two buffers
can have identical addresses or be disjoint.
An Fp2 element stores the coefficient of $1$ followed by the coefficient
of $i$, where $i^2=-1$.
The function multiplies the four corresponding pairs of elements.
The public declaration is in `common/field.h`.

| Actual test CPU | Runner | Selected artifact | Full SHA-256 |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__0.opt.13061794297bdad2.s`](cortex-a76/__0.opt.13061794297bdad2.s) | `13061794297bdad25cb55e48acdfa640896caee758c32767da6c8ba1f43b3fbd` |

The root [`./do`](do) selects Cortex-A76 on AArch64 Linux.

Both builds used `-O3 -std=c11 -Wall -Wextra -Werror`.

| Environment | Compiler and assembler | ISA flags | Calls passed |
| --- | --- | --- | ---: |
| Raspberry Pi 5 Cortex-A76 r4p1, Linux `6.18.39+rpt-rpi-2712`, glibc 2.41 | Debian GCC 14.2.0-19, GNU Assembler 2.44 | `-mcpu=cortex-a76` | 2,458,543 |
| `cesare_ce_dev:arm64`, LinuxKit 6.10.14, glibc 2.39 | Ubuntu GCC 13.3.0, GNU Assembler 2.42 | `-march=armv8-a` | 2,458,543 |

The reference uses `__uint128_t` schoolbook arithmetic and bitwise
remainders. It forms four independent products per Fp2 element.
The suite includes two million deterministic random inputs, modulus and
fold boundaries, single-bit operands, carry-heavy inputs, exact aliases,
guards and AAPCS64 callee-saved GPR and D-register checks.

```sh
CPU=1 REPS=51 CALLS=1000000 RANDOM_CASES=2000000 ./do
```

The Pi benchmark used CPU 1 with the performance governor and the
shared CPU 1 lock. Linux `perf_event_open` counted pinned, unscaled
user-mode `PERF_COUNT_HW_CPU_CYCLES`. Elapsed time used `CLOCK_MONOTONIC_RAW`.
Each target warmed up for 20,000 calls before 51 samples of one million
calls over 256 deterministic operand sets. The totals include argument
traversal, the loop, the call, the AAPCS64 wrapper and stores.

| Target | Min cycles/call | Median cycles/call | p90 cycles/call | Median ns/call |
| --- | ---: | ---: | ---: | ---: |
| `__0.opt.13061794297bdad2.s` | 6847.364 | **6847.815** | 6848.071 | 2854.739 |
| Empty call | 3.250 | 3.334 | 3.367 | 1.389 |

One call processes four products. The median is 1711.954 cycles per Fp2 product.

If the hardware event cannot open, the benchmark reports why and labels
cycles estimated from a dependent ADD chain separately.
