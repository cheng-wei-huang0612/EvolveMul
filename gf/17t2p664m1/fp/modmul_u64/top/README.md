# Standalone fe17t2p664m1_mul_u64

## ABI

Registers `x0` (`out`), `x1` (`a`), `x2` (`b`) carry the arguments in order under
AAPCS64. The third argument is passed by value.

```c
void fe17t2p664m1_mul_u64(uint64_t out[11], const uint64_t a[11], uint64_t b);
```

Work modulo $p=17\cdot 2^{664} - 1$. A field element uses 11 little-endian 64-bit limbs.

### Preconditions

- Each pointer covers 88 valid bytes, readable for input and writable for output, with
  eight-byte alignment. Buffer pairs may have identical start addresses or be disjoint.
- Each field-element input is an unsigned integer in $[0,p)$.
- The scalar `b` is any `uint64_t` value.

### Postconditions

- The output is congruent to $AB$ modulo $p$, with each output field element in $[0,p)$.
  The result uses the input values at entry, including for exact aliases.
- The function writes the full output buffer. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Selected assembly

| Architecture | Runner | Selected assembly | Full SHA-256 |
| --- | --- | --- | --- |
| `cortex-a76` | [`cortex-a76/do`](cortex-a76/do) | [`__0.opt.e8ad37a6cbeef666.s`](cortex-a76/__0.opt.e8ad37a6cbeef666.s) | `e8ad37a6cbeef6660fc331af3cf8ed874818b5b39c2b4ad153f6cc8d1f571ea5` |

## Run

Run the commands below from the package directory. `./do` selects the Cortex-A76 runner
on AArch64 Linux.
The runners verify the archive before timing it. An optional path
selects another assembly with the same ABI and arithmetic contract.

### Raspberry Pi 5

Use AArch64 Linux with Advanced SIMD, a GNU-compatible C11 compiler
and assembler, a POSIX shell, and `sha256sum`. Use `CC` and `CPU_FLAGS`
to override the compiler and target flags. The command below runs the
standalone verification and benchmark.

```sh
CPU=1 RANDOM_CASES=2000000 REPS=51 CALLS=1000000 ./do
```

For arm64 Docker, set `CPU_FLAGS=-march=armv8-a`.

### Valgrind checks

On AArch64 Linux, `./do` runs both checks before native tests when Valgrind
and `valgrind/memcheck.h` are available. Otherwise it reports `SKIP` and
continues natively. To require the checks and skip timing, use
`./do --checktools [assembly-file]` or run one mode with `./do --memcheck`
or `./do --ctgrind`. See `./do --help` for archive requirements.

[`common/run_checktools.c`](common/run_checktools.c) makes 480 calls per mode
across all legal exact aliases and both eight-byte alignments modulo 16.
The `--memcheck` pass guards buffer boundaries and checks that every
output bit is defined. The `--ctgrind` pass marks the inputs secret to
detect secret-dependent branches and memory addresses on the paths exercised.
The full 64-bit scalar in `x2` is secret along with the field input.

## Verification and benchmarks

Both builds used `-O3 -std=c11 -Wall -Wextra -Werror`.

| Environment | Compiler and assembler | ISA flags | Calls passed |
| --- | --- | --- | ---: |
| Raspberry Pi 5 | Debian GCC 14.2.0-19, GNU Assembler 2.44 | `-mcpu=cortex-a76` | 2,050,482 |
| arm64 Docker | Ubuntu GCC 13.3.0, GNU Assembler 2.42 | `-march=armv8-a` | 2,050,482 |

The reference uses `__uint128_t` schoolbook arithmetic and bitwise
remainders.
The suite includes two million deterministic random inputs, modulus and
fold boundaries, single-bit operands, carry-heavy inputs, exact aliases,
guards and AAPCS64 callee-saved GPR and D-register checks.

The Pi 5 timings use pinned, unscaled user-mode hardware cycles from
Linux `perf_event_open`. When the counter cannot open, the runner labels
estimated cycles separately.

The benchmark used CPU 1, with 20,000 warm-up calls and 51 samples of
one million calls over 256 deterministic operand sets. The measurements
include the function call and benchmark loop overhead.

| CPU | Median hardware cycles/call |
| --- | ---: |
| Cortex-A76 | **143.000** |
