# Standalone fe27t2p500m1_madd

## ABI

Registers `x0` (`out`), `x1` (`a`), `x2` (`b`), `x3` (`c`) carry the arguments in order
under AAPCS64. All arguments are buffer pointers.

```c
void fe27t2p500m1_madd(
    uint64_t out[8],
    const uint64_t a[8],
    const uint64_t b[8],
    const uint64_t c[8]);
```

Work modulo $p=27\cdot 2^{500} - 1$. A field element uses 8 little-endian 64-bit limbs.

### Preconditions

- Each pointer covers 64 valid bytes, readable for input and writable for output, with
  eight-byte alignment. Buffer pairs may have identical start addresses or be disjoint.
- Each field-element input is an unsigned integer in $[0,p)$.

### Postconditions

- The output is congruent to $AB+C$ modulo $p$, with each output field element in
  $[0,p)$. The result uses the input values at entry, including for exact aliases.
- The function writes the full output buffer. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Selected assembly

| Architecture | Runner | Selected assembly | Full SHA-256 |
| --- | --- | --- | --- |
| `cortex-a76` | [`cortex-a76/do`](cortex-a76/do) | [`__0.opt.1e3f3f6f49ae9776.s`](cortex-a76/__0.opt.1e3f3f6f49ae9776.s) | `1e3f3f6f49ae9776d7a6c1ffbbb9f38ca0a56a171f4a0c4c062d356475a251b6` |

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

[`common/run_checktools.c`](common/run_checktools.c) makes 25,104 calls per mode
across all legal exact aliases and both eight-byte alignments modulo 16.
The `--memcheck` pass guards buffer boundaries and checks that every
output bit is defined. The `--ctgrind` pass marks the inputs secret to
detect secret-dependent branches and memory addresses on the paths exercised.
All three field inputs are secret. The checks cover all 15 alias patterns.

## Verification and benchmarks

Pi 5 Cortex-A76 measured **373.733 median hardware cycles/call** over 51 samples of
1,000,000 calls each on CPU 1. The benchmark uses unscaled user-mode cycles
from Linux `perf_event_open` and includes call and loop overhead. When the
counter cannot be opened, the runner labels its ADD-based estimates separately.

The Pi 5 build passed 2,281,871 cases with GCC 14.2.0 and GNU Assembler 2.44.

Arm64 Docker passed 2,281,871 cases with GCC 13.3.0, GNU Assembler
2.42 and `-march=armv8-a`.
