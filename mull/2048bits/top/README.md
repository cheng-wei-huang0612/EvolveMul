# Standalone unsigned 2048-bit multiplication

Run `./do` on AArch64 Linux. It prints the assembly SHA-256, builds and runs
the correctness suite, then benchmarks the same file. A build or test failure
exits nonzero. The runner removes its temporary executables and only needs
the files in this directory.

Dependencies are a GNU-compatible AArch64 C compiler and assembler with
`__uint128_t`, Linux development headers, a POSIX shell, and `sha256sum`.
The default build flags are `-O3 -std=c11 -Wall -Wextra -Werror -mcpu=cortex-a76`.
The selected assembly uses AArch64 integer and AdvSIMD instructions.

## Selected artifact

| Actual test CPU | Runner | Selected artifact | Full SHA-256 |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__14.opt.cb9135d6735fe35f.s`](cortex-a76/__14.opt.cb9135d6735fe35f.s) | `cb9135d6735fe35f8e8111a8fba0fcd46681e16acc1ff00fb81bbf1ead29dbfd` |

The root [`./do`](do) selects Cortex-A76 on AArch64 Linux.

The package contains a byte-for-byte copy of the optimized artifact.

## Interface and correctness

```c
void mul2048(uint64_t out[64], const uint64_t a[32], const uint64_t b[32]);
```

Use unsigned little-endian 64-bit limbs in disjoint eight-byte-aligned
buffers. The function preserves the inputs and writes the complete 4096-bit
product. Karatsuba splits each operand into two 36-digit centered
radix-2^29 blocks.
Each of the three coefficient convolutions computes both parity diagonals in
NEON and their summed evaluation on the scalar widening multiplier. Four
left-hand and six right-hand evaluation pairs stay in general-purpose
registers. Uncached sums use paired 32-bit loads. Recombination shares the
diagonal overlap and consumes the difference coefficients as they are
produced. The fixed algorithm workspace
occupies 1,888 bytes and the x19-x28 and D8-D15 ABI save area occupies 144 bytes.

`common/test.c` checks the assembly and C schoolbook baseline against independent
radix-2^32 arithmetic. The default 4,406,540 cases include zero, sparse,
all-ones, alternating, and carry-heavy operands, all 4,194,304 pairs of
single-bit positions, 200,000 deterministic random cases and 1,000 commuted
cases. The suite checks input preservation, output guards, and the x19-x28
callee-saved register state. The runner also checks D8-D15 preservation with
`common/vector_abi.c` before benchmarking.

## Benchmark

```sh
./do
CPU=1 REPS=31 CALLS=200000 RANDOM_CASES=200000 ./do
CC=cc CPU_FLAGS='-mcpu=cortex-a76' ./do
```

An explicit assembly path may be passed as the first argument. `REPS` must
be 3-101 and `CALLS` must be at least 1,000. `RANDOM_CASES` controls the random
portion of the correctness suite while preserving its deterministic coverage.

The benchmark defaults to CPU 1, 20,000 warmup calls per target, and 31 samples
of 200,000 calls cycling through 256 deterministic input pairs. A common
register-held indirect-call loop includes call, loop, and output-store costs.
The empty call is reported separately.

The primary backend is the pinned, thread-scoped Linux `perf_event_open`
event `PERF_COUNT_HW_CPU_CYCLES`, counting user-space CPU cycles. The harness
rejects zero-running or multiplexed samples and reports unscaled cycles/call
and separate `CLOCK_MONOTONIC_RAW` ns/call. If opening the event fails, the
harness prints the reason, calibrates 15 samples of a dependent ADD chain
assuming one ADD per cycle, and labels its cycle counts as estimates.

## Selected artifact measurement on Pi 5

The selected artifact was measured on December 6, 2026 (Taipei) with
Linux `6.18.39+rpt-rpi-2712`, GCC 14.2.0-19, GNU Binutils 2.44, and
glibc 2.41. The exact artifact passed 4,406,540 cases before timing. CPU 1
used the performance governor at 2.4 GHz, with `throttled=0x0` before and
after the run. All timing samples used the pinned hardware counter, with
51 samples of 1,000,000 calls per target.

| Target | Min cycles/call | Median cycles/call | p90 cycles/call | Median ns/call |
| --- | ---: | ---: | ---: | ---: |
| Mixed-parity Karatsuba `__14` | 1824.683 | **1825.481** | 1825.527 | 760.997 |
| C schoolbook | 7230.797 | 7230.814 | 7230.896 | 3014.258 |
| Empty call | 3.000 | 3.000 | 3.000 | 1.250 |

These numbers come from `./do` in a fresh Pi 5 directory containing only the
package files. The complete SHA-256 matched before the run. The matched A/B/A
median was 1,824.853 cycles/call with `__13` controls at 1,831.342 and 1,832.590.
Native and ARM64 Docker tests passed all 4,406,540 cases and D8-D15 preservation.
Pi 5 Valgrind 3.24.0 Memcheck reported zero errors for both tests.
[Archived assembly cycle counts](../README.md#archived-assembly-cycle-counts)
