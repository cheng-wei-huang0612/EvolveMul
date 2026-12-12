# Standalone unsigned 4096-bit multiplication

## ABI

Under AAPCS64, registers `x0` (`out`), `x1` (`a`), and `x2` (`b`)
carry the buffer pointers.

```c
void mul4096(uint64_t out[128], const uint64_t a[64], const uint64_t b[64]);
```

The operands are unsigned 4096-bit integers in little-endian 64-bit limbs.

### Preconditions

- `a` and `b` each provide 64 readable limbs. `out` provides
  128 writable limbs. All three buffers are disjoint and eight-byte aligned.

### Postconditions

- `out` receives all 128 limbs of the full 8192-bit product.
  The function preserves both inputs and AAPCS64 callee-saved state.

## Selected assembly

| Architecture | Runner | Selected assembly | Full SHA-256 |
| --- | --- | --- | --- |
| `cortex-a76` | [`cortex-a76/do`](cortex-a76/do) | [`__20.opt.5cb9a9e8af2d25bb.s`](cortex-a76/__20.opt.5cb9a9e8af2d25bb.s) | `5cb9a9e8af2d25bbcc4c44d62c35c5d7cf8aae194446d777af189e1193a679e8` |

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
CPU=1 REPS=31 CALLS=16384 ./do
TEST_ONLY=1 CPU_FLAGS=-march=armv8-a+simd ./do
```

`CC` and `CPU_FLAGS` override the compiler and CPU settings. `CPU` pins the
benchmark to a Linux CPU. `REPS` accepts 3–101 and defaults to 31.
`CALLS` defaults to 16,384 and accepts at least 1,000.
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

The selected assembly passed 37,492 reference cases and the ABI checks
on Pi 5 and in ARM64 Docker.

### Pi 5 benchmark

The standalone package measured unscaled hardware cycles on Cortex-A76
CPU 1 over 31 samples of 16,384 calls per target.
The performance governor held the CPU at 2.4 GHz.

| Target | Min cycles/call | Median cycles/call | p90 cycles/call | Median ns/call |
| --- | ---: | ---: | ---: | ---: |
| Rescheduled widening-subtract light tiles | 4,354.448 | 4,358.390 | 4,358.985 | 1,816.845 |
| C schoolbook | 28,856.192 | 28,856.708 | 28,857.070 | 12,029.498 |
| Empty call | — | 3.016 | — | 1.252 |

The standalone [benchmark harness](cortex-a76/speed.c) measures each
target over 256 deterministic input pairs after a 20,000-call warmup.
A pinned Linux perf event counts unscaled user-mode cycles, including
the indirect call, loop, and output stores. The harness reports empty-call
cost separately and rejects multiplexed or zero-running samples. If opening
the event fails, the harness labels estimates calibrated at one dependent ADD
per cycle.

<!-- BEGIN genReadme:selected-benchmark -->

### Latest package benchmark

Standalone hardware cycle measurements on Pi 5 Cortex-A76, CPU 1, 31 samples of 16,384 calls.
Assembly SHA-256 `5cb9a9e8af2d25bbcc4c44d62c35c5d7cf8aae194446d777af189e1193a679e8`.

| Min hardware cycles/call | Median hardware cycles/call | p90 hardware cycles/call | Correctness cases |
| ---: | ---: | ---: | ---: |
| 4,354.448 | 4,358.390 | 4,358.985 | 37,492 |

<!-- END genReadme:selected-benchmark -->
