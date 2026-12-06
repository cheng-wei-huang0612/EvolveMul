# Standalone 768-bit multiplication

Run `./do` on AArch64 Linux. It builds the correctness and ABI checks
before timing the selected artifact. The package needs a GNU-compatible
AArch64 C compiler with `__uint128_t`, an assembler, Linux headers,
a POSIX shell and `sha256sum`. It runs independently of the parent
repository and SLOTHY.

## Selected artifact

| Actual test CPU | Runner | Selected artifact | Full SHA-256 |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__22.opt.8ed49a9e897446c5.s`](cortex-a76/__22.opt.8ed49a9e897446c5.s) | `8ed49a9e897446c5e66b4cd8e8314f576232a60cd2e3bf86a4383086141fa026` |

The root [`./do`](do) selects Cortex-A76 on AArch64 Linux.

The owning
[kernel README](../README.md#archived-assembly-cycle-counts) lists per-archive cycle counts.

```c
void mul768(uint64_t out[24], const uint64_t a[12], const uint64_t b[12]);
```

The function multiplies two full-width unsigned inputs represented as
little-endian 64-bit limbs. The three buffers are disjoint and eight-byte
aligned, and the inputs are preserved. Every output limb is written.

The kernel extracts 26 centered radix-2^30 digits with overlapping NEON
loads and evaluates both operands' row and column sums together. A
two-level parity-split Karatsuba convolution uses 182 vector and 48 scalar
widening multiply and accumulate instructions. The carry pass accumulates
signed contributions by 64-bit output word. The 144-byte stack frame
preserves D8–D15 and x19–x28. The arithmetic uses fixed data addresses and
control flow.

## Build and correctness

`common/test.c` compares the assembly and C baseline against independent
radix-2^32 arithmetic. It checks edge cases, all 589,824 pairs of single-bit
positions, deterministic random inputs, commuted operands, input
preservation, output guards and the x19–x28 register state. `common/vector_abi.c`
checks D8–D15. This exact artifact passed **792,940** default cases and
**2,592,940** expanded cases, with vector ABI preservation in both runs.

Verification used Linux `6.18.39+rpt-rpi-2712`, Debian GCC 14.2.0-19,
GNU Binutils 2.44 and glibc 2.41. The build flags were
`-O3 -std=c11 -Wall -Wextra -Werror -mcpu=cortex-a76`. The assembly
uses AArch64 AdvSIMD, including USHL, SRSHR, ADDP, SMULL and SMLAL, as well
as scalar SMULL and SMADDL.

```sh
./do
CPU=1 REPS=51 CALLS=1000000 RANDOM_CASES=2000000 ./do
```

The first argument can select another saved assembly file with the same
ABI. `REPS` accepts 3–101 and `CALLS` accepts at least 1,000.
`RANDOM_CASES` sets the random portion of the correctness suite.

## Pi 5 benchmark

CPU 1 used the performance governor at 2.4 GHz. Each target warmed up
with 20,000 calls and used the same 256 deterministic input pairs.
The register-held indirect call, loop, output stores and ABI costs are
included. The runner reports the empty call separately.

The primary backend is a pinned, unscaled, user-space
`PERF_COUNT_HW_CPU_CYCLES` event from `perf_event_open`. The runner
rejects multiplexed and zero-running samples. Wall time uses
`CLOCK_MONOTONIC_RAW`. If the event cannot be opened, the runner reports
ADD-calibrated cycle estimates with the calibration assumption.

The short qualification ran 31 samples of 200,000 calls and measured
**299.061** median hardware cycles/call. The matched 51-by-1,000,000 long
run measured **299.049** for `__22` and **346.097** for the starting `__18`
control, a **13.59%** reduction.

The independent `top/` copy ran outside the repository on December 4,
2026 (Taipei). The default runner verified D8–D15 and passed all
**2,592,940** expanded cases before timing. The saved assembly hash
matched and throttling was 0x0. Each row uses 51 samples of 1,000,000 calls.

| Target | Min cycles/call | Median cycles/call | p90 cycles/call | Median ns/call |
| --- | ---: | ---: | ---: | ---: |
| Selected `__22` | 298.934 | **299.112** | 299.187 | 124.679 |
| C schoolbook | 1027.837 | 1027.980 | 1028.066 | 428.527 |
| Empty call | 4.000 | 4.000 | 4.000 | 1.667 |

Valgrind 3.24.0 Memcheck passed the 792,940-case suite and D8–D15 check
for the same assembly hash. Both processes reported zero errors and zero
bytes in use at exit.
The runs used `--vex-guest-max-insns=25` and
`--partial-loads-ok=no`.
