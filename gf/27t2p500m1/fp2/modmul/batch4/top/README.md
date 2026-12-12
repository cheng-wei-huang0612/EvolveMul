# Standalone fe27t2p500m1_xp2a1_mul4

## ABI

Registers `x0` (`out`), `x1` (`a`), `x2` (`b`) carry the arguments in order under
AAPCS64. All arguments are buffer pointers.

```c
void fe27t2p500m1_xp2a1_mul4(
    uint64_t out[64],
    const uint64_t a[64],
    const uint64_t b[64]);
```

Work in $\mathbb F_p[i]$ with $p=27\cdot 2^{500} - 1$ and $i^2=-1$. An Fp2 element
stores the real coefficient followed by the coefficient of $i$, with 8 little-endian
64-bit limbs each.

### Preconditions

- Each pointer covers 512 valid bytes, readable for input and writable for output, with
  eight-byte alignment. Buffer pairs may have identical start addresses or be disjoint.
- Each buffer contains four consecutive Fp2 elements of 128 bytes each.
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
| `cortex-a76` | [`cortex-a76/do`](cortex-a76/do) | [`__15.opt.fec9b3f96c403517.s`](cortex-a76/__15.opt.fec9b3f96c403517.s) | `fec9b3f96c403517f653ef610fea1f8127c4c6b7f596c8eac77212bde7ce8b0a` |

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
CPU=1 RANDOM_CASES=2000000 REPS=31 CALLS=200000 ./do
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

The selected assembly passed 2,314,247 four-product batches on Raspberry
Pi 5 and 514,247 batches in arm64 Docker. The independent reference checks
canonical and random inputs, exact aliases, buffer guards, alignment, and
AAPCS64 register preservation.

The Pi 5 result is **2,747.655 median hardware cycles/batch**, or **686.914
cycles/product**. It uses pinned, unscaled user-mode hardware cycles and
includes the call and loop overhead.

If opening the hardware counter fails, the runner labels its estimate
based on a dependent ADD chain. An invalid hardware sample ends the run.
