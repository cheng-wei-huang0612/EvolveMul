# Standalone mul16384

## ABI

Registers `x0` (`out`), `x1` (`a`), and `x2` (`b`) carry the buffer
pointers under AAPCS64.

```c
void mul16384(uint64_t out[512], const uint64_t a[256], const uint64_t b[256]);
```

The operands are unsigned 16384-bit integers in little-endian 64-bit limbs.

### Preconditions

- `a` and `b` each provide 256 readable limbs. `out` provides
  512 writable limbs. All three buffers are disjoint and
  eight-byte aligned.

### Postconditions

- `out` receives all 512 limbs of the full 32768-bit unsigned product.
  Both inputs and AAPCS64 callee-saved state are preserved.
- The function preserves the caller’s FPCR and FPSR.

## Selected assembly and benchmarks

| CPU | Runner | Selected assembly | Median cycles/call |
| --- | --- | --- | ---: |
| Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__26.opt.5e3de06faed6ee3d.s`](cortex-a76/__26.opt.5e3de06faed6ee3d.s) | **27,161.743** |
| Apple M4 P-core | [`apple-m4-pcore/do`](apple-m4-pcore/do) | [`__26.opt.5e3de06faed6ee3d.s`](apple-m4-pcore/__26.opt.5e3de06faed6ee3d.s) | **14,466.733** |
| Apple M4 E-core | [`apple-m4-ecore/do`](apple-m4-ecore/do) | [`__26.opt.5e3de06faed6ee3d.s`](apple-m4-ecore/__26.opt.5e3de06faed6ee3d.s) | **25,682.382** |

**Apple frame pointer warning.** The M4 code selected for the P-core and E-core temporarily repurposes `x29`, which can break stack unwinding during the call. Use this code for benchmarking only.

## Run

Copy `top/` to use this package on its own. Run the commands from that
directory. [`./do`](do) verifies the default assembly against
[`SHA256SUMS`](SHA256SUMS), runs correctness and ABI checks, then times
the selected kernel. Relative paths start here. `RANDOM_CASES` changes
the random input count while keeping the directed tests. `REPS` accepts
3–101 samples.

```sh
./do --help
./do
```

### AArch64 Linux

Use a POSIX shell, `awk`, `sha256sum`, Linux development headers and a
GNU-compatible AArch64 C11 compiler with an assembler, Advanced SIMD
and `__uint128_t` support.

The native runner accepts only the packaged assembly. Use the Valgrind
commands to check another assembly file with the same ABI. `TEST_ONLY=1`
skips native timing.

```sh
CPU=1 REPS=31 CALLS=4096 ./do
TEST_ONLY=1 CPU_FLAGS=-march=armv8-a+simd ./do
```

`CC` and `CPU_FLAGS` default to `cc` and `-mcpu=cortex-a76`. The native build
uses `-O3 -std=c11 -Wall -Wextra -Werror`. `CPU` pins the benchmark to a
Linux CPU (default 1). `REPS` defaults to 31 and `CALLS` defaults to
4,096 per sample (minimum 1,000).

When Valgrind and `valgrind/memcheck.h` are available, `./do` runs both
Valgrind checks before the native tests. Otherwise it reports `SKIP` and
continues. The following commands require Valgrind and run only the
requested checks. Each accepts an optional assembly path.

```sh
./do --checktools
./do --memcheck
./do --ctgrind
```

### Apple M4 macOS

Use native arm64 Python 3.7 or newer, Apple Clang (`/usr/bin/cc` with
`-mcpu=apple-m4`), `awk`, `shasum`, `taskpolicy`, `otool`, `ld.lld` and
`llvm-objcopy`. The runner defaults to the P-core. `TEST_ONLY=1` skips
timing. `REPS` defaults to 51 and `CALLS` defaults to 1,024 per sample
(range 256–1,000,000,000).

```sh
CORE=pcore ./do
CORE=ecore ./do
```

To test another kernel, pass an ELF assembly file named
`__NUMBER.opt.DIGEST.s` with a decimal number and 16–64 lowercase hex digits
from the start of its SHA-256. Export only `mul16384` at offset zero and
leave `x18` unused. The [loader](common/m4/m4_kernel_image.py) checks the
digest, links code and constants without relaxation and verifies the
resulting bytes in each Mach-O executable.

## Verification

### Correctness

[`common/test.c`](common/test.c) checks the assembly and the C schoolbook
baseline against an independent radix-$2^{32}$ reference. It also checks
input preservation, output guards and registers X19–X28.
[`common/vector_abi.c`](common/vector_abi.c) checks D8–D15.

The suite covers every single-bit position in four pairings and eight
guard-page placements with read-only inputs. By default it adds 20,000
random pairs and checks the first 1,000 again with the inputs swapped.
[`common/check_fp_state.c`](common/check_fp_state.c) checks 16 additional
products and preservation of FPCR and FPSR across all four rounding modes.

On Raspberry Pi 5 and in ARM64 Docker, the Cortex-A76 assembly passed
the ABI checks and 87,028 reference cases.
On Pi 5 it also passed all 416 calls in each Valgrind mode.

### Valgrind checks

[`common/run_checktools.c`](common/run_checktools.c) tests 36 boundary
pairs and 16 deterministic random pairs at all eight combinations of
buffer alignment modulo 16. Both modes guard the buffers, check input
preservation and compare the full product with the C baseline.

- `--memcheck` checks that the kernel defines every output bit.
- `--ctgrind` marks both operands secret and checks for secret-dependent
  branches and memory addresses on the paths exercised.
- `--checktools` runs both modes. Valgrind errors return exit status 99.

### Benchmark protocol

Each sample cycles through 256 deterministic input pairs. Independent
calls include loop overhead, the indirect call and output stores.
The benchmark reports empty-call overhead separately.

The [Linux harness](cortex-a76/speed.c) warms up each target with
20,000 calls. A pinned `perf_event_open` event counts unscaled user-mode
cycles. The harness rejects multiplexed samples and samples with zero
running time. If the event cannot open, it labels estimates calibrated
at one dependent ADD per cycle.

The [Apple M4 harness](common/m4/benchmark_m4.c) requests the target
core type through QoS. It warms up with `min(CALLS, 20000)` calls and
uses nine initial samples to establish the median instruction count.
Each accepted sample has positive `thread_selfcounts` cycle and instruction
deltas on that core type and zero activity on the other. The harness
rejects anomalous instruction counts and never substitutes elapsed time
for PMU cycles.

Archive selection used the median of repeated panel medians for each
finalist. Each reported M4 result represents one panel.

| CPU | Samples | Calls per sample | Correctness cases |
| --- | ---: | ---: | ---: |
| Pi 5 Cortex-A76 (CPU 1) | 31 | 4,096 | 87,028 |
| Apple M4 P-core | 51 | 1,024 | 87,028 |
| Apple M4 E-core | 51 | 1,024 | 87,028 |
