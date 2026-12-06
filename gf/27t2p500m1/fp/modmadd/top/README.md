# Standalone fe27t2p500m1_madd

Run `./do` on AArch64 Linux with Advanced SIMD, a GCC-compatible compiler,
GNU assembler and `sha256sum`. The runner prints the artifact digest
and runs the correctness suite before timing. An optional argument
selects a different assembly file that exports the same symbol.

The modulus is $p=27\cdot2^{500}-1$. Each coefficient occupies 8
little-endian `uint64_t` limbs and uses the ordinary representative in
$[0,p)$. Buffers are 64 bytes and eight-byte aligned. Any two buffers
can have identical addresses or be disjoint.
The third input is a field addend included in the same modular result.
The public declaration is in `common/field.h`.

| Actual test CPU | Runner | Selected artifact | Full SHA-256 |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__0.opt.1e3f3f6f49ae9776.s`](cortex-a76/__0.opt.1e3f3f6f49ae9776.s) | `1e3f3f6f49ae9776d7a6c1ffbbb9f38ca0a56a171f4a0c4c062d356475a251b6` |

The root [`./do`](do) selects Cortex-A76 on AArch64 Linux.

Both builds used `-O3 -std=c11 -Wall -Wextra -Werror`.

| Environment | Compiler and assembler | ISA flags | Calls passed |
| --- | --- | --- | ---: |
| Raspberry Pi 5 Cortex-A76 r4p1, Linux `6.18.39+rpt-rpi-2712`, glibc 2.41 | Debian GCC 14.2.0-19, GNU Assembler 2.44 | `-mcpu=cortex-a76` | 2,281,871 |
| `cesare_ce_dev:arm64`, LinuxKit 6.10.14, glibc 2.39 | Ubuntu GCC 13.3.0, GNU Assembler 2.42 | `-march=armv8-a` | 2,281,871 |

The reference uses `__uint128_t` schoolbook arithmetic and bitwise
remainders.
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
| `__0.opt.1e3f3f6f49ae9776.s` | 373.614 | **373.733** | 373.784 | 155.791 |
| Empty call | 4.000 | 4.053 | 4.125 | 1.692 |

If the hardware event cannot open, the benchmark reports why and labels
cycles estimated from a dependent ADD chain separately.
