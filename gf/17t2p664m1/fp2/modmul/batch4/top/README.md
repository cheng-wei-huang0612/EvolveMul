# Standalone fe17t2p664m1_xp2a1_mul4

## ABI

Registers `x0` (`out`), `x1` (`a`), `x2` (`b`) carry the arguments in order under
AAPCS64. All arguments are buffer pointers.

```c
void fe17t2p664m1_xp2a1_mul4(
    uint64_t out[88],
    const uint64_t a[88],
    const uint64_t b[88]);
```

Work in $\mathbb F_p[i]$ with $p=17\cdot 2^{664} - 1$ and $i^2=-1$. An Fp2 element
stores the real coefficient followed by the coefficient of $i$, with 11 little-endian
64-bit limbs each.

### Preconditions

- Each pointer covers 704 valid bytes, readable for input and writable for output, with
  eight-byte alignment. Buffer pairs may have identical start addresses or be disjoint.
- Each buffer contains four consecutive Fp2 elements of 176 bytes each.
- Each input coefficient is an unsigned integer in $[0,p)$.

### Postconditions

- The output in each slot is congruent to $A_jB_j$ modulo $p$, with each output
  coefficient in $[0,p)$. The result uses the input values at entry, including for exact
  aliases.
- The function writes the full output buffer. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Selected assembly

| Architecture | Runner | Selected assembly | Full SHA-256 |
| --- | --- | --- | --- |
| `cortex-a76` | [`cortex-a76/do`](cortex-a76/do) | [`__0.opt.13061794297bdad2.s`](cortex-a76/__0.opt.13061794297bdad2.s) | `13061794297bdad25cb55e48acdfa640896caee758c32767da6c8ba1f43b3fbd` |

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

[`common/run_checktools.c`](common/run_checktools.c) makes 1,424 calls per mode
across all legal exact aliases and both eight-byte alignments modulo 16.
The `--memcheck` pass guards buffer boundaries and checks that every
output bit is defined. The `--ctgrind` pass marks the inputs secret to
detect secret-dependent branches and memory addresses on the paths exercised.
All four lanes are checked separately, including both Fp2 coefficients.

## Verification and benchmarks

Both builds used `-O3 -std=c11 -Wall -Wextra -Werror`.

| Environment | Compiler and assembler | ISA flags | Calls passed |
| --- | --- | --- | ---: |
| Raspberry Pi 5 | Debian GCC 14.2.0-19, GNU Assembler 2.44 | `-mcpu=cortex-a76` | 2,458,543 |
| arm64 Docker | Ubuntu GCC 13.3.0, GNU Assembler 2.42 | `-march=armv8-a` | 2,458,543 |

The reference uses `__uint128_t` schoolbook arithmetic and bitwise
remainders. It forms four independent products per Fp2 element.
The suite includes two million deterministic random inputs, modulus and
fold boundaries, single-bit operands, carry-heavy inputs, exact aliases,
guards and AAPCS64 callee-saved GPR and D-register checks.

The Pi 5 timings use pinned, unscaled user-mode hardware cycles from
Linux `perf_event_open`. When the counter cannot open, the runner labels
estimated cycles separately.

The benchmark used CPU 1, with 20,000 warm-up calls and 51 samples of
one million calls over 256 deterministic operand sets. The measurements
include the function call and benchmark loop overhead.

| CPU | Median hardware cycles/batch |
| --- | ---: |
| Cortex-A76 | **6847.815** |

One batch computes four products, at **1711.954 hardware cycles/product**.
