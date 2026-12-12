# Standalone unsigned 2048-bit multiplication

## ABI

Under AAPCS64, registers `x0` (`out`), `x1` (`a`), and `x2` (`b`)
carry the buffer pointers.

```c
void mul2048(uint64_t out[64], const uint64_t a[32], const uint64_t b[32]);
```

The operands are unsigned 2048-bit integers in little-endian 64-bit limbs.

### Preconditions

- `a` and `b` each provide 32 readable limbs. `out` provides
  64 writable limbs. All three buffers are disjoint and eight-byte aligned.

### Postconditions

- `out` receives all 64 limbs of the full 4096-bit product.
  The function preserves both inputs and AAPCS64 callee-saved state.

## Selected assembly

| Architecture | Runner | Selected assembly | Full SHA-256 |
| --- | --- | --- | --- |
| `cortex-a76` | [`cortex-a76/do`](cortex-a76/do) | [`__14.opt.cb9135d6735fe35f.s`](cortex-a76/__14.opt.cb9135d6735fe35f.s) | `cb9135d6735fe35f8e8111a8fba0fcd46681e16acc1ff00fb81bbf1ead29dbfd` |

## Run

Copy this directory to use the package on its own. On AArch64 Linux, [`./do`](do) selects the
Cortex-A76 runner. It prints the assembly SHA-256 and runs the correctness and ABI checks before benchmarking.
The package needs a POSIX shell, `sha256sum`, Linux development headers, and a
GNU-compatible AArch64 C compiler with its assembler and `__uint128_t` support.
The runner removes its temporary build directory.

```sh
./do
./do --help
CPU=1 REPS=51 CALLS=1000000 ./do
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
The directed suite exercises all 4,194,304 pairs of single-bit positions.

The selected assembly passed 4,406,540 reference cases and the ABI checks
on Pi 5 and in ARM64 Docker.
Pi 5 Memcheck reported zero errors in both tests.

<a id="selected-artifact-measurement-on-pi-5"></a>

### Pi 5 benchmark

The standalone package measured unscaled hardware cycles on Cortex-A76
CPU 1 over 51 samples of 1,000,000 calls per target.
The performance governor held the CPU at 2.4 GHz.

| Target | Min cycles/call | Median cycles/call | p90 cycles/call | Median ns/call |
| --- | ---: | ---: | ---: | ---: |
| Selected assembly | 1824.683 | 1825.481 | 1825.527 | 760.997 |
| C schoolbook | 7230.797 | 7230.814 | 7230.896 | 3014.258 |
| Empty call | 3.000 | 3.000 | 3.000 | 1.250 |

The standalone [benchmark harness](cortex-a76/speed.c) measures each
target over 256 deterministic input pairs after a 20,000-call warmup.
A pinned Linux perf event counts unscaled user-mode cycles, including
the indirect call, loop, and output stores. The harness reports empty-call
cost separately and rejects multiplexed or zero-running samples. If opening
the event fails, the harness labels estimates calibrated at one dependent ADD
per cycle.
