# Standalone unsigned 1024-bit multiplication

## ABI

Under AAPCS64, registers `x0` (`out`), `x1` (`a`), and `x2` (`b`)
carry the buffer pointers.

```c
void mul1024(uint64_t out[32], const uint64_t a[16], const uint64_t b[16]);
```

The operands are unsigned 1024-bit integers in little-endian 64-bit limbs.

### Preconditions

- `a` and `b` each provide 16 readable limbs. `out` provides
  32 writable limbs. All three buffers are disjoint and eight-byte aligned.

### Postconditions

- `out` receives all 32 limbs of the full 2048-bit product.
  The function preserves both inputs and AAPCS64 callee-saved state.

## Selected assembly

| Architecture | Runner | Selected assembly | Full SHA-256 |
| --- | --- | --- | --- |
| `cortex-a76` | [`cortex-a76/do`](cortex-a76/do) | [`__31.opt.4d092e03796b4b8d.s`](cortex-a76/__31.opt.4d092e03796b4b8d.s) | `4d092e03796b4b8dfa669affd4618efabff555d99a573e5b84bab2101005b9ac` |

## Run

Copy this directory to use the package on its own. On AArch64 Linux, [`./do`](do) selects the
Cortex-A76 runner. It prints the assembly SHA-256 and runs the correctness and ABI checks before benchmarking.
The package needs a POSIX shell, `sha256sum`, Linux development headers, and a
GNU-compatible AArch64 C compiler with its assembler and `__uint128_t` support.
The runner removes its temporary build directory.

```sh
./do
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
The directed suite exercises all 1,048,576 pairs of single-bit positions.

The selected assembly passed 3,052,940 reference cases on Pi 5 and ARM64 Docker
with `RANDOM_CASES=2000000`, including the callee-saved register checks.
Pi 5 Memcheck reported zero errors for the 1,252,940-case default suite
and the separate vector ABI test.

<a id="selected-__31-measurement"></a>

### Pi 5 benchmark

The standalone package measured unscaled hardware cycles on Cortex-A76
CPU 1 over 51 samples of 1,000,000 calls per target.

| Target | Min cycles/call | Median cycles/call | p90 cycles/call |
| --- | ---: | ---: | ---: |
| Selected assembly | 612.368 | 612.764 | 612.967 |

The standalone [benchmark harness](cortex-a76/speed.c) measures each
target over 256 deterministic input pairs after a 20,000-call warmup.
A pinned Linux perf event counts unscaled user-mode cycles, including
the indirect call, loop, and output stores. The harness reports empty-call
cost separately and rejects multiplexed or zero-running samples. If opening
the event fails, the harness labels estimates calibrated at one dependent ADD
per cycle.
