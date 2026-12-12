# Standalone unsigned 131072-bit multiplication

## ABI

Under AAPCS64, registers `x0` (`out`), `x1` (`a`), and `x2` (`b`)
carry the buffer pointers.

```c
void mul131072(uint64_t out[4096], const uint64_t a[2048], const uint64_t b[2048]);
```

The operands are unsigned 131072-bit integers in little-endian 64-bit limbs.

### Preconditions

- `a` and `b` each provide 2,048 readable limbs. `out` provides
  4,096 writable limbs. All three buffers are disjoint and eight-byte aligned.

### Postconditions

- `out` receives all 4,096 limbs of the full 262144-bit product.
  The function preserves both inputs and AAPCS64 callee-saved state.

## Selected assembly

| Architecture | Runner | Selected assembly | Full SHA-256 |
| --- | --- | --- | --- |
| `cortex-a76` | [`cortex-a76/do`](cortex-a76/do) | [`__16.opt.da7181cdd48e3576.s`](cortex-a76/__16.opt.da7181cdd48e3576.s) | `da7181cdd48e3576567b5357d776452683f6e2df75f74fa2dcf9991092b35d34` |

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
CPU=1 REPS=31 CALLS=512 ./do
TEST_ONLY=1 CPU_FLAGS=-march=armv8-a+simd ./do
```

`CC` and `CPU_FLAGS` override the compiler and CPU settings. `CPU` pins the
benchmark to a Linux CPU. `REPS` accepts 3–101 and defaults to 31.
`CALLS` defaults to 512 and accepts at least 256.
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
The suite includes 529 carry and boundary pairs, 2,048 random pairs by
default, 256 commuted products, and both end bits of every limb in four
sparse pairings. It exercises eight guarded-page placements with read-only
inputs.

The selected assembly passed 19,225 reference cases and the ABI checks
on Pi 5 and in ARM64 Docker.

<a id="selected-archive-timing"></a>

### Pi 5 benchmark

The confirming panel timed the original `__0` before and after the selected assembly.
It ran on Cortex-A76 CPU 1 at 2.4 GHz with the performance governor.
Each leg used 31 samples of 512 calls over 256 deterministic input
pairs. Hardware cycles include call and loop overhead.

| Target | Median hardware cycles/call |
| --- | ---: |
| Selected integer NTT | 489,601.760 |

Running `./do` measures the package independently.

The standalone [benchmark harness](cortex-a76/speed.c) measures each
target over 256 deterministic input pairs after a 20,000-call warmup.
A pinned Linux perf event counts unscaled user-mode cycles, including
the indirect call, loop, and output stores. The harness reports empty-call
cost separately and rejects multiplexed or zero-running samples. If opening
the event fails, the harness labels estimates calibrated at one dependent ADD
per cycle.
