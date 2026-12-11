# Standalone unsigned 16384-bit multiplication

## ABI

Under AAPCS64, registers `x0` (`out`), `x1` (`a`), and `x2` (`b`)
carry the buffer pointers.

```c
void mul16384(uint64_t out[512], const uint64_t a[256], const uint64_t b[256]);
```

The operands are unsigned 16384-bit integers in little-endian 64-bit limbs.

### Preconditions

- `a` and `b` each provide 256 readable limbs. `out` provides
  512 writable limbs. All three buffers are disjoint and eight-byte aligned.

### Postconditions

- `out` receives all 512 limbs of the full 32768-bit product.
  The function preserves both inputs and AAPCS64 callee-saved state.
- The function preserves the caller's FPCR and FPSR.

## Selected assembly

| Architecture | Runner | Selected assembly | Full SHA-256 |
| --- | --- | --- | --- |
| `cortex-a76` | [`cortex-a76/do`](cortex-a76/do) | [`__10.opt.5c064ee6875081f7.s`](cortex-a76/__10.opt.5c064ee6875081f7.s) | `5c064ee6875081f7bc6090457d32b1708ca75a98d23c9cb1c8e73eb19bf6c9a2` |

## Run

Copy this directory to use the package on its own. On AArch64 Linux, [`./do`](do) selects the
Cortex-A76 runner. It prints the assembly SHA-256 after checking it against the expected digest. It runs the
correctness and ABI checks before benchmarking.
The package needs a POSIX shell, `sha256sum`, Linux development headers, and a
GNU-compatible AArch64 C compiler with its assembler and `__uint128_t` support.
The runner removes its temporary build directory.

```sh
./do
CPU=1 REPS=31 CALLS=4096 ./do
TEST_ONLY=1 CPU_FLAGS=-march=armv8-a+simd ./do
```

`CC` and `CPU_FLAGS` override the compiler and CPU settings. `CPU` pins the
benchmark to a Linux CPU. `REPS` accepts 3–101 and defaults to 31.
`CALLS` defaults to 4,096 and accepts at least 1,000.
`RANDOM_CASES` changes the random case count while keeping the directed tests.
`TEST_ONLY=1` runs the correctness and ABI checks.

## Verification and benchmarks

### Correctness

[`common/test.c`](common/test.c) compares the assembly and C schoolbook
baseline against an independent radix-$2^{32}$ reference. It checks directed
and deterministic random operands, input preservation, output guards, and
the callee-saved integer registers X19–X28.
[`common/vector_abi.c`](common/vector_abi.c) checks D8–D15.
The suite includes every single-bit position in several pairings, 20,000
random pairs by default, 1,000 commuted products, and eight guarded-page
placements.
[`common/check_fp_state.c`](common/check_fp_state.c) checks 16 additional
products and FPCR and FPSR preservation across all four rounding modes.

The selected assembly passed 87,028 reference cases and the ABI checks
on Pi 5 and in ARM64 Docker.

### Pi 5 benchmark

The standalone package measured unscaled hardware cycles on Cortex-A76
CPU 1 over 31 samples of 4,096 calls per target.
The performance governor held the CPU at 2.4 GHz.

| Target | Min cycles/call | Median cycles/call | p90 cycles/call | Median ns/call |
| --- | ---: | ---: | ---: | ---: |
| Nussbaumer NTT and weighted FFT | 49,484.373 | 49,494.883 | 49,543.444 | 20,640.512 |
| C schoolbook | 460,252.992 | 460,267.829 | 460,283.945 | 191,880.588 |
| Empty call | 3.062 | 3.063 | 3.063 | 1.261 |

The standalone [benchmark harness](cortex-a76/speed.c) measures each
target over 256 deterministic input pairs after a 20,000-call warmup.
A pinned Linux perf event counts unscaled user-mode cycles, including
the indirect call, loop, and output stores. The harness reports empty-call
cost separately and rejects multiplexed or zero-running samples. If opening
the event fails, the harness labels estimates calibrated at one dependent ADD
per cycle.
