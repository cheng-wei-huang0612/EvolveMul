# Standalone unsigned 6144-bit multiplication

## ABI

Under AAPCS64, registers `x0` (`out`), `x1` (`a`), and `x2` (`b`)
carry the buffer pointers.

```c
void mul6144(uint64_t out[192], const uint64_t a[96], const uint64_t b[96]);
```

The operands are unsigned 6144-bit integers in little-endian 64-bit limbs.

### Preconditions

- `a` and `b` each provide 96 readable limbs. `out` provides
  192 writable limbs. All three buffers are disjoint and eight-byte aligned.

### Postconditions

- `out` receives all 192 limbs of the full 12288-bit product.
  The function preserves both inputs and AAPCS64 callee-saved state.

## Selected assembly

| Architecture | Runner | Selected assembly | Full SHA-256 |
| --- | --- | --- | --- |
| `cortex-a76` | [`cortex-a76/do`](cortex-a76/do) | [`__8.opt.f7ffe51c5789ea8c.s`](cortex-a76/__8.opt.f7ffe51c5789ea8c.s) | `f7ffe51c5789ea8c83f3d39cc19316bbf85ae7f0aa03872d80093959fde5906b` |

## Run

Copy this directory to use the package on its own. On AArch64 Linux, [`./do`](do) selects the
Cortex-A76 runner. It prints the assembly SHA-256 after checking it against the expected digest. It runs the
correctness and ABI checks before benchmarking.
The package needs a POSIX shell, `sha256sum`, Linux development headers, and a
GNU-compatible AArch64 C compiler with its assembler and `__uint128_t` support.
The runner removes its temporary build directory.

```sh
./do
./do --help
CPU=1 REPS=31 CALLS=10922 ./do
TEST_ONLY=1 CPU_FLAGS=-march=armv8-a+simd ./do
```

`CC` and `CPU_FLAGS` override the compiler and CPU settings. `CPU` pins the
benchmark to a Linux CPU. `REPS` accepts 3–101 and defaults to 31.
`CALLS` defaults to 10,922 and accepts at least 1,000.
`RANDOM_CASES` changes the random case count while keeping the directed tests.
`TEST_ONLY=1` runs the correctness and ABI checks.

When `valgrind` and `valgrind/memcheck.h` are available, `./do` runs both
Valgrind checks before the native tests and benchmark. Otherwise it reports
`SKIP` and continues natively. Use the following commands to require Valgrind
and run only the requested checks. Each accepts an optional assembly path.

```sh
./do --checktools
./do --memcheck
./do --ctgrind
```

## Verification and benchmarks

### Valgrind checks

[`common/run_checktools.c`](common/run_checktools.c) checks 36 boundary pairs
and 16 deterministic random pairs at all eight combinations of input and
output alignment modulo 16. Both modes guard the buffer boundaries, check
input preservation and compare the full product with the C baseline.

- `--memcheck` checks that the kernel defines every output bit.
- `--ctgrind` marks both operands secret during the assembly call. Memcheck
  flags secret-dependent branches and memory addresses on the paths exercised.

`--checktools` runs both modes. Valgrind errors return exit status 99.

### Correctness

[`common/test.c`](common/test.c) compares the assembly and C schoolbook
baseline against an independent radix-$2^{32}$ reference. It checks directed
and deterministic random operands, input preservation, output guards, and
the callee-saved integer registers X19–X28.
[`common/vector_abi.c`](common/vector_abi.c) checks D8–D15.
The suite includes every single-bit position in several pairings, 20,000
random pairs by default, 1,000 commuted products, and eight guarded-page
placements.

The selected assembly passed 45,728 reference cases and the ABI checks
on Pi 5 and in ARM64 Docker. The runner uses
`-O3 -std=c11 -Wall -Wextra -Werror` and defaults to `-mcpu=cortex-a76`.
The kernel uses AArch64 integer and Advanced SIMD instructions.

### Pi 5 benchmark

The standalone [benchmark harness](cortex-a76/speed.c) measures 256
deterministic input pairs after 20,000 warmup calls per target. The
performance governor held CPU 1 at 2.4 GHz. A pinned Linux perf event counts
unscaled user-mode cycles, including the indirect call, loop and output stores.
The harness rejects multiplexed and zero-running samples. If opening the event
fails, it labels the estimate calibrated at one dependent ADD per cycle.

### Selected algorithm

Each input has six blocks of 18 radix-57 pairs. A three-way split and
binary Karatsuba produce 15 Short9 tiles and three direct convolutions.
Projection shares the overlapping columns before a single carry pass.
The two endpoint columns come directly from the original products.

The standalone median was 3,322.475 ns per call. The harness
reports the empty-call median of 4.022 cycles separately
without subtracting it.

<!-- BEGIN genReadme:selected-benchmark -->

### Latest package benchmark

Standalone hardware cycle measurements on Pi 5 Cortex-A76, CPU 1, 31 samples of 10,922 calls.
Assembly SHA-256 `f7ffe51c5789ea8c83f3d39cc19316bbf85ae7f0aa03872d80093959fde5906b`.

| Min hardware cycles/call | Median hardware cycles/call | p90 hardware cycles/call | Correctness cases |
| ---: | ---: | ---: | ---: |
| 7,966.336 | 7,969.992 | 7,972.168 | 45,728 |

<!-- END genReadme:selected-benchmark -->
