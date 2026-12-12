# Standalone Fp2 Montgomery square

## ABI

Registers `x0` (`out`), `x1` (`a`) carry the arguments in order under AAPCS64. All
arguments are buffer pointers.

```c
void fe27t2p500m1_xp2a1_montsqr_ulazy2p_ulazy2p(
    uint64_t out[16],
    const uint64_t a[16]);
```

Work in $\mathbb F_p[i]$ with $p=27\cdot 2^{500} - 1$ and $i^2=-1$. An Fp2 element
stores the real coefficient followed by the coefficient of $i$, with 8 little-endian
64-bit limbs each. The Montgomery radix is $R=2^{512}$.

### Preconditions

- Each pointer covers 128 valid bytes, readable for input and writable for output, with
  eight-byte alignment. Buffer pairs may have identical start addresses or be disjoint.
- Each input coefficient is an unsigned integer in $[0,2p)$.

### Postconditions

- The output is congruent to $A^2R^{-1}$ modulo $p$, with each output coefficient in
  $[0,2p)$. The result uses the input values at entry, including for exact aliases.
- The function writes the full output buffer. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Selected assembly

| Architecture | Runner | Selected assembly | Full SHA-256 |
| --- | --- | --- | --- |
| `apple-m4-ecore` | [`apple-m4-ecore/do`](apple-m4-ecore/do) | [`__18.opt.1a29672d2de322fc.s`](apple-m4-ecore/__18.opt.1a29672d2de322fc.s) | `1a29672d2de322fc8a10f65ab77775b2b4db9ee5dd40d98732600ecad6443709` |
| `apple-m4-pcore` | [`apple-m4-pcore/do`](apple-m4-pcore/do) | [`__17.opt.221a126d60f7d6aa.s`](apple-m4-pcore/__17.opt.221a126d60f7d6aa.s) | `221a126d60f7d6aade83fdc0f4abfb1d70738e538221814b2afbce7b44dfe809` |
| `cortex-a76` | [`cortex-a76/do`](cortex-a76/do) | [`__15.opt.fef7a6191c0b62dd.s`](common/artifacts/__15.opt.fef7a6191c0b62dd.s) | `fef7a6191c0b62dd5e2f87dd61d7a3c5a0c44f95cabef113c45e7f75adddc70e` |

## Run

Run the commands below from the package directory. `./do` selects Cortex-A76 on AArch64
Linux and P-core on native Apple M4. For E-core, use `./apple-m4-ecore/do`.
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

For an arm64 Docker correctness run, use
`TEST_ONLY=1 CPU_FLAGS=-march=armv8-a+simd ./do`.

### Apple M4

Use Python 3, Apple Clang with `-mcpu=apple-m4`, `ld.lld`,
`llvm-objcopy`, and `otool`. The runner checks the linked
instruction bytes and runs the reference suite before timing.

```sh
taskpolicy -l 0 -t 0 env FEEDBACK=0 RANDOM_CASES=2000000 REPS=51 CALLS=32768 ./apple-m4-pcore/do
taskpolicy -c background env FEEDBACK=0 RANDOM_CASES=2000000 REPS=51 CALLS=65536 ./apple-m4-ecore/do
```

`FEEDBACK=0` measures independent calls. `FEEDBACK=1` measures
dependent in-place calls.

To check the Cortex-A76 archive on native Apple M4, run
`python3 -B common/m4_kernel_image.py common/artifacts/__15.opt.fef7a6191c0b62dd.s`.

### Valgrind checks

On AArch64 Linux, `./do` runs both checks before native tests when Valgrind
and `valgrind/memcheck.h` are available. Otherwise it reports `SKIP` and
continues natively. To require the checks and skip timing, use
`./do --checktools [assembly-file]` or run one mode with `./do --memcheck`
or `./do --ctgrind`. See `./do --help` for archive requirements.

[`common/run_checktools.c`](common/run_checktools.c) makes 162 calls per mode
across all legal exact aliases and both eight-byte alignments modulo 16.
The `--memcheck` pass guards buffer boundaries and checks that every
output bit is defined. The `--ctgrind` pass marks the inputs secret to
detect secret-dependent branches and memory addresses on the paths exercised.
Each result must be below $2p$ and match the reference modulo $p$.

## Verification and benchmarks

### Standalone verification

| Actual CPU | Correctness cases | Calls per sample | Median hardware cycles/call |
| --- | ---: | ---: | ---: |
| Pi 5 Cortex-A76 | 2,001,645 | 1,000,000 | 423.303 |
| Apple M4 P-core | 2,001,645 | 32,768 | 111.590 |
| Apple M4 E-core | 2,001,645 | 65,536 | 227.982 |

Each median uses 51 samples of independent calls and includes call and
loop overhead. Pi 5 uses pinned user-mode cycles from `perf_event_open`.
Apple M4 uses `thread_selfcounts` on the selected core and filters
samples by core residency and retired instructions.

The reference suite checks boundary inputs, two million deterministic
random inputs, exact aliases, guard words, and callee-saved registers.
The Cortex-A76 archive passed the same case count in arm64 Docker
and on native Apple M4.

### Paired PMU selection scores

| CPU | Paired PMU cycles/call |
| --- | ---: |
| Apple M4 P-core | 111.359 |
| Apple M4 E-core | 227.119 |

<!-- BEGIN genReadme:selected-benchmark -->

### Latest package benchmark

Standalone PMU cycle measurements on Apple M4 P-core, 51 samples of 32,768 calls.
Assembly SHA-256 `221a126d60f7d6aade83fdc0f4abfb1d70738e538221814b2afbce7b44dfe809`.

| Min PMU cycles/call | Median PMU cycles/call | p90 PMU cycles/call | Correctness cases |
| ---: | ---: | ---: | ---: |
| 111.209 | 111.323 | 111.425 | 18,029 |

Standalone PMU cycle measurements on Apple M4 E-core, 51 samples of 65,536 calls.
Assembly SHA-256 `1a29672d2de322fc8a10f65ab77775b2b4db9ee5dd40d98732600ecad6443709`.

| Min PMU cycles/call | Median PMU cycles/call | p90 PMU cycles/call | Correctness cases |
| ---: | ---: | ---: | ---: |
| 226.783 | 228.569 | 229.138 | 18,029 |

<!-- END genReadme:selected-benchmark -->
