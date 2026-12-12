# Standalone fe27t2p500m1_xp2a1_montmul

## ABI

Registers `x0` (`out`), `x1` (`a`), `x2` (`b`) carry the arguments in order under
AAPCS64. All arguments are buffer pointers.

```c
void fe27t2p500m1_xp2a1_montmul(
    uint64_t out[16],
    const uint64_t a[16],
    const uint64_t b[16]);
```

Work in $\mathbb F_p[i]$ with $p=27\cdot 2^{500} - 1$ and $i^2=-1$. An Fp2 element
stores the real coefficient followed by the coefficient of $i$, with 8 little-endian
64-bit limbs each. The Montgomery radix is $R=2^{512}$.

### Preconditions

- Each pointer covers 128 valid bytes, readable for input and writable for output, with
  eight-byte alignment. Buffer pairs may have identical start addresses or be disjoint.
- Each input coefficient is an unsigned integer in $[0,p)$.

### Postconditions

- The output is congruent to $ABR^{-1}$ modulo $p$, with each output coefficient in
  $[0,p)$. The result uses the input values at entry, including for exact aliases.
- The function writes the full output buffer. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Selected assembly

| Architecture | Runner | Selected assembly | Full SHA-256 |
| --- | --- | --- | --- |
| `cortex-a76` | [`cortex-a76/do`](cortex-a76/do) | [`__0.opt.1d82a2c6d542bff7.s`](cortex-a76/__0.opt.1d82a2c6d542bff7.s) | `1d82a2c6d542bff74f833a5ba33415eb02de37c5e0cac6e5c8a4fc3f403972a4` |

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
Both the real and imaginary coefficients must match the reference.

## Verification and benchmarks

On the Pi 5, Debian GCC 14.2.0-19 and GNU Assembler 2.44 built with
`-mcpu=cortex-a76` on Linux `6.18.39+rpt-rpi-2712`, glibc 2.41.
The Docker build used Ubuntu GCC 13.3.0 and GNU Assembler 2.42 with
`-march=armv8-a` in arm64 Docker with glibc 2.39. Both builds used `-O3 -std=c11 -Wall -Wextra -Werror` and passed
2,260,403 cases, covering an independent schoolbook and limb-REDC oracle,
endpoints, single-bit and random inputs, exact aliases, buffer guards,
and AAPCS64 callee-saved register preservation.

The isolated run on the Pi 5 pinned the benchmark to CPU 1 with the
performance governor. It measured **839.325 median cycles/call**
(839.014 min, 839.436 p90) and 349.886 median ns/call. It used the pinned,
unscaled user-mode hardware CPU-cycle event and `CLOCK_MONOTONIC_RAW`.
There were 51 samples of one million calls over 256 deterministic operand
pairs, after 20,000 warm-up calls. The result includes argument traversal,
loop, call, wrapper and stores. The empty call had a median of 4.000 cycles.

If the
hardware cycle event cannot open, `cortex-a76/speed.c` reports elapsed time and
an estimated cycle count calibrated by a dependent ADD chain.
