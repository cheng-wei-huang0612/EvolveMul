# Standalone mul1048576

## ABI

Registers `x0` (`out`), `x1` (`a`), and `x2` (`b`) carry the buffer
pointers under AAPCS64.

```c
void mul1048576(uint64_t out[32768], const uint64_t a[16384], const uint64_t b[16384]);
```

The operands are unsigned 1048576-bit integers in little-endian 64-bit limbs.

### Preconditions

- `a` and `b` each provide 16,384 readable limbs. `out` provides
  32,768 writable limbs. All three buffers are disjoint and
  eight-byte aligned. The selected kernel uses 659,872 bytes of stack,
  including saved registers. The largest archived frame uses 924,192 bytes.

### Postconditions

- `out` receives all 32,768 limbs of the full 2097152-bit unsigned product.
  Both inputs and AAPCS64 callee-saved state are preserved.

## Selected assembly and benchmarks

| CPU | Runner | Selected assembly | Median cycles/call |
| --- | --- | --- | ---: |
| Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__7.opt.062728101c1c404f.s`](cortex-a76/__7.opt.062728101c1c404f.s) | **5,379,157.410** |

## Run

Copy `top/` to use this package on its own. Run the commands from that
directory. [`./do`](do) verifies the default assembly against
[`common/SHA256SUMS`](common/SHA256SUMS), runs correctness and ABI checks, then times
the selected kernel. Relative paths start here. `RANDOM_CASES` changes
the random input count while keeping the directed tests. `REPS` accepts
3–101 samples.

```sh
./do --help
sha256sum -c common/SHA256SUMS
./do
```

### AArch64 Linux

Use a POSIX shell, `awk`, `sha256sum`, Linux development headers and a
GNU-compatible AArch64 C11 compiler with an assembler, Advanced SIMD
and `__uint128_t` support.
The test and benchmark programs also need GMP development headers and
a 64-bit limb build of GMP (`-lgmp`). The assembly itself is self-contained.

The native runner accepts only the packaged assembly. Use the Valgrind
commands to check another assembly file with the same ABI. `TEST_ONLY=1`
skips native timing.

```sh
CPU=1 REPS=31 CALLS=256 ./do
TEST_ONLY=1 CPU_FLAGS=-march=armv8-a+simd ./do
```

`CC` and `CPU_FLAGS` default to `cc` and `-mcpu=cortex-a76`. The native build
uses `-O3 -std=c11 -Wall -Wextra -Werror`. `CPU` pins the benchmark to a
Linux CPU (default 1). `REPS` defaults to 31 and `CALLS` defaults to
256 per sample (minimum 256).

When Valgrind and `valgrind/memcheck.h` are available, `./do` runs both
Valgrind checks before the native tests. Otherwise it reports `SKIP` and
continues. The following commands require Valgrind and run only the
requested checks. Each accepts an optional assembly path.

```sh
./do --checktools
./do --memcheck
./do --ctgrind
```

## Verification

### Correctness

[`common/test.c`](common/test.c) compares full products against GMP
`mpn_mul_n`. It cross-checks one dense pair with independent radix-$2^{32}$
and radix-$2^{64}$ schoolbook implementations. For two single-bit inputs,
the expected product has one bit at the sum of the input positions.

The suite covers 18,225 carry and boundary pairs, 131,072
sparse products using both end bits of every limb in four pairings, and
eight guard-page placements with read-only inputs. By default it adds
2,048 deterministic random pairs and swaps the operands of the first 256.
The tests check input preservation, output guards and registers X19–X28.
[`common/vector_abi.c`](common/vector_abi.c) checks D8–D15.

### Valgrind checks

[`common/run_checktools.c`](common/run_checktools.c) tests 36 boundary
pairs and 16 deterministic random pairs at all eight combinations of
buffer alignment modulo 16. Both modes guard the buffers, check input
preservation and compare the full product with GMP `mpn_mul_n`.

- `--memcheck` checks that the kernel defines every output bit.
- `--ctgrind` marks both operands secret and checks for secret-dependent
  branches and memory addresses on the paths exercised.
- `--checktools` runs both modes. Valgrind errors return exit status 99.

### Benchmark protocol

Each sample cycles through 256 deterministic input pairs. Independent
calls include loop overhead, the indirect call and output stores.
The benchmark reports empty-call overhead separately.

The [Linux harness](cortex-a76/speed.c) warms up each target with
1,024 calls. A pinned `perf_event_open` event counts unscaled user-mode
cycles. The harness rejects multiplexed samples and samples with zero
running time. If the event cannot open, it labels estimates calibrated
at one dependent ADD per cycle.

The pinned event is `PERF_COUNT_HW_CPU_CYCLES`. The median includes
overhead without subtraction. The benchmark also times GMP `mpn_mul_n`
on the same input pairs as a separate control.

The recorded run used Raspberry Pi 5 Model B Rev 1.0 with Linux `6.18.39+rpt-rpi-2712`,
`cc (Debian 14.2.0-19) 14.2.0` and `-mcpu=cortex-a76`.

| CPU | Samples | Calls per sample | Correctness cases |
| --- | ---: | ---: | ---: |
| Pi 5 Cortex-A76 (CPU 1) | 31 | 256 | 151,609 |
