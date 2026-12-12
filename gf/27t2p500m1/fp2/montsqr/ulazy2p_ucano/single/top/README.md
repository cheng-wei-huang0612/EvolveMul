# Selected Fp2 Montgomery square for the 505-bit field

## ABI

Registers `x0` (`out`), `x1` (`a`) carry the arguments in order under AAPCS64. All
arguments are buffer pointers.

```c
void fe27t2p500m1_xp2a1_montsqr_ulazy2p_ucano(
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
  $[0,p)$. The result uses the input values at entry, including for exact aliases.
- The function writes the full output buffer. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Selected assembly

| Architecture | Runner | Selected assembly | Full SHA-256 |
| --- | --- | --- | --- |
| `apple-m4-ecore` | [`apple-m4-ecore/do`](apple-m4-ecore/do) | [`__20.opt.8f4258098f7adcd8.s`](apple-m4-ecore/__20.opt.8f4258098f7adcd8.s) | `8f4258098f7adcd83039c214ed56b98cac526100c86883df9e67f5866207e317` |
| `apple-m4-pcore` | [`apple-m4-pcore/do`](apple-m4-pcore/do) | [`__19.opt.5958257a629795dd.s`](apple-m4-pcore/__19.opt.5958257a629795dd.s) | `5958257a629795dd4d9ca6bd0e07ed1261130a4692f5368d841e998f99739b13` |
| `cortex-a76` | [`cortex-a76/do`](cortex-a76/do) | [`__20.opt.8f4258098f7adcd8.s`](cortex-a76/__20.opt.8f4258098f7adcd8.s) | `8f4258098f7adcd83039c214ed56b98cac526100c86883df9e67f5866207e317` |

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

The Linux correctness test defaults to 65,536 random inputs.
Set `RANDOM_CASES=2000000` to reproduce the verification below.

For arm64 Docker, set `CPU_FLAGS=-march=armv8-a`.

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
Inputs reach $2p-1$. Every output coefficient must be below $p$.

## Verification and benchmarks

### Standalone verification

The Cortex-A76 archive passed 2,001,133 cases on Pi 5 and in arm64 Docker.
The tests cover separate and in-place outputs and check callee-saved registers.
Both Valgrind checks passed on Pi 5 with 162 calls each.

The [latest package benchmark](#latest-package-benchmark) reports the Pi 5
result for the default archive. The runner uses pinned, unscaled user-mode
cycles from `perf_event_open` on CPU 1 and includes call and loop overhead.
It labels estimates separately if the hardware counter is unavailable.

The original Apple M4 verification runs used independent calls. The runner
reads `thread_selfcounts` and filters samples by core residency and retired
instruction count.

| CPU | Correctness cases | Samples | Calls per sample | Median hardware cycles/call |
| --- | ---: | ---: | ---: | ---: |
| Apple M4 P-core | 2,001,133 | 51 | 32,768 | 116.249 |
| Apple M4 E-core | 2,001,133 | 51 | 65,536 | 234.226 |

### Paired PMU selection scores

| CPU | Paired PMU cycles/call |
| --- | ---: |
| Apple M4 P-core | 116.217 |
| Apple M4 E-core | 233.336 |

<!-- BEGIN genReadme:selected-benchmark -->

### Latest package benchmark

Standalone hardware cycle measurements on Pi 5 Cortex-A76, CPU 1, 51 samples of 1,000,000 calls.
Assembly SHA-256 `8f4258098f7adcd83039c214ed56b98cac526100c86883df9e67f5866207e317`.

| Min hardware cycles/call | Median hardware cycles/call | p90 hardware cycles/call | Correctness cases |
| ---: | ---: | ---: | ---: |
| 420.522 | 420.893 | 421.113 | 2,001,133 |

Standalone PMU cycle measurements on Apple M4 P-core, 51 samples of 32,768 calls.
Assembly SHA-256 `5958257a629795dd4d9ca6bd0e07ed1261130a4692f5368d841e998f99739b13`.

| Min PMU cycles/call | Median PMU cycles/call | p90 PMU cycles/call | Correctness cases |
| ---: | ---: | ---: | ---: |
| 115.772 | 116.106 | 116.827 | 17,517 |

Standalone PMU cycle measurements on Apple M4 E-core, 51 samples of 65,536 calls.
Assembly SHA-256 `8f4258098f7adcd83039c214ed56b98cac526100c86883df9e67f5866207e317`.

| Min PMU cycles/call | Median PMU cycles/call | p90 PMU cycles/call | Correctness cases |
| ---: | ---: | ---: | ---: |
| 233.236 | 234.894 | 236.041 | 17,517 |

<!-- END genReadme:selected-benchmark -->
