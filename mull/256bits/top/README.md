# Standalone unsigned 256-bit multiplication

## ABI

Under AAPCS64, registers `x0` (`out`), `x1` (`a`), and `x2` (`b`)
carry the buffer pointers.

```c
void mul256(uint64_t out[8], const uint64_t a[4], const uint64_t b[4]);
```

The operands are unsigned 256-bit integers in little-endian 64-bit limbs.

### Preconditions

- `a` and `b` each provide 4 readable limbs. `out` provides
  8 writable limbs. All three buffers are disjoint and eight-byte aligned.

### Postconditions

- `out` receives all 8 limbs of the full 512-bit product.
  The function preserves both inputs and AAPCS64 callee-saved state.

## Selected assembly

| Architecture | Runner | Selected assembly | Full SHA-256 |
| --- | --- | --- | --- |
| `cortex-a76` | [`cortex-a76/do`](cortex-a76/do) | [`__23.opt.3c6fdadabdcf07aa.s`](cortex-a76/__23.opt.3c6fdadabdcf07aa.s) | `3c6fdadabdcf07aaee7bf90b0185b8078f82055b4658f467e29ce22e326c120d` |

## Run

Copy this directory to use the package on its own. On AArch64 Linux, [`./do`](do) selects the
Cortex-A76 runner. It prints the assembly SHA-256 and runs the correctness and ABI checks before benchmarking.
The package needs a POSIX shell, `sha256sum`, Linux development headers, and a
GNU-compatible AArch64 C compiler with its assembler and `__uint128_t` support.
The runner removes its temporary build directory.

```sh
./do
./do --help
CPU=1 REPS=51 CALLS=1000000 RANDOM_CASES=2000000 ./do
```

`CC` and `CPU_FLAGS` override the compiler and CPU settings. `CPU` pins the
benchmark to a Linux CPU. `REPS` accepts 3–101 and defaults to 31.
`CALLS` defaults to 200,000 and accepts at least 1,000.
`RANDOM_CASES` changes the random case count while keeping the directed tests.
An optional assembly path with the same ABI overrides the selection.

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
The directed suite exercises all 65,536 pairs of single-bit positions.

The selected assembly passed 2,067,020 reference cases on Pi 5 and ARM64 Docker
with `RANDOM_CASES=2000000`, including the callee-saved register checks.
Pi 5 Memcheck reported zero errors for the 267,020-case default suite
and the separate vector ABI test.

### Pi 5 benchmark

The standalone package measured unscaled hardware cycles on Cortex-A76
CPU 1 over 51 samples of 1,000,000 calls per target.

| Target | Min cycles/call | Median cycles/call | p90 cycles/call |
| --- | ---: | ---: | ---: |
| Selected assembly | 55.397 | 55.553 | 55.614 |

The standalone [benchmark harness](cortex-a76/speed.c) measures each
target over 256 deterministic input pairs after a 20,000-call warmup.
A pinned Linux perf event counts unscaled user-mode cycles, including
the indirect call, loop, and output stores. The harness reports empty-call
cost separately and rejects multiplexed or zero-running samples. If opening
the event fails, the harness labels estimates calibrated at one dependent ADD
per cycle.

<!-- BEGIN genReadme:selected-benchmark -->

### Latest package benchmark

Standalone hardware cycle measurements on Pi 5 Cortex-A76, CPU 1, 31 samples of 200,000 calls.
Assembly SHA-256 `3c6fdadabdcf07aaee7bf90b0185b8078f82055b4658f467e29ce22e326c120d`.

| Min hardware cycles/call | Median hardware cycles/call | p90 hardware cycles/call | Correctness cases |
| ---: | ---: | ---: | ---: |
| 55.389 | 55.489 | 55.656 | 267,020 |

<!-- END genReadme:selected-benchmark -->
