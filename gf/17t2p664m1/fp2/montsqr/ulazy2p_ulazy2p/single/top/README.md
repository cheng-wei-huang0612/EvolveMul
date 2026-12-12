# Standalone 669-bit Fp2 Montgomery square with lazy output

## ABI

Registers `x0` (`out`), `x1` (`a`) carry the arguments in order under AAPCS64. All
arguments are buffer pointers.

```c
void fe17t2p664m1_xp2a1_montsqr_ulazy2p_ulazy2p(
    uint64_t out[22],
    const uint64_t a[22]);
```

Work in $\mathbb F_p[i]$ with $p=17\cdot 2^{664} - 1$ and $i^2=-1$. An Fp2 element
stores the real coefficient followed by the coefficient of $i$, with 11 little-endian
64-bit limbs each. The Montgomery radix is $R=2^{704}$.

### Preconditions

- Each pointer covers 176 valid bytes, readable for input and writable for output, with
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
| `apple-m4-ecore` | [`apple-m4-ecore/do`](apple-m4-ecore/do) | [`__17.opt.4e1dffd4f4e11cad.s`](apple-m4-ecore/__17.opt.4e1dffd4f4e11cad.s) | `4e1dffd4f4e11cad714199363216a2b663a05247d0b27256664554da520ae0d0` |
| `apple-m4-pcore` | [`apple-m4-pcore/do`](apple-m4-pcore/do) | [`__18.opt.65c54e05f2793cdb.s`](apple-m4-pcore/__18.opt.65c54e05f2793cdb.s) | `65c54e05f2793cdbe921ab98a43462b95dcb3c38cf9c291c72d65f03d6567dd0` |
| `cortex-a76` | [`cortex-a76/do`](cortex-a76/do) | [`__6.opt.4a753eb353a88c9c.s`](cortex-a76/__6.opt.4a753eb353a88c9c.s) | `4a753eb353a88c9c99846417792d9a69880b8b53e9b4a47e8e26ca83321ae720` |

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
`python3 -B common/m4_kernel_image.py cortex-a76/__6.opt.4a753eb353a88c9c.s`.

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

The exact selected archives passed from copies of `top/` outside the
repository on 2026-12-08. Each median uses 51 samples over 256
deterministic inputs with independent calls. The measured scope includes
the kernel, call, and loop.

| Actual CPU | Correctness cases | Calls per sample | Median hardware cycles/call |
| --- | ---: | ---: | ---: |
| Pi 5 Cortex-A76 | 2,001,973 | 1,000,000 | 580.791 |
| Apple M4 P-core | 2,001,973 | 32,768 | 191.713 |
| Apple M4 E-core | 2,001,973 | 65,536 | 350.294 |

Pi 5 uses pinned, unscaled user-mode CPU cycles from `perf_event_open`.
When the hardware counter cannot open, the fallback estimates cycles
using the time per dependent integer ADD and the assumption of one cycle
per ADD. The fallback reports the reason, elapsed time, and estimated
cycles separately. Apple M4 uses the requested core's hardware cycles
from `thread_selfcounts` after warmup and filters on residency and retired
instructions.

### Paired PMU selection score

The P-core selection scored 190.937 cycles/call in the paired
comparison against the frozen SQIsign control.

<!-- BEGIN genReadme:selected-benchmark -->

### Latest package benchmark

Standalone hardware cycle measurements on Pi 5 Cortex-A76, CPU 1, 31 samples of 32,768 calls.
Assembly SHA-256 `4a753eb353a88c9c99846417792d9a69880b8b53e9b4a47e8e26ca83321ae720`.

| Min hardware cycles/call | Median hardware cycles/call | p90 hardware cycles/call | Correctness cases |
| ---: | ---: | ---: | ---: |
| 580.276 | 581.029 | 581.414 | 18,357 |

Standalone PMU cycle measurements on Apple M4 P-core, 51 samples of 32,768 calls.
Assembly SHA-256 `65c54e05f2793cdbe921ab98a43462b95dcb3c38cf9c291c72d65f03d6567dd0`.

| Min PMU cycles/call | Median PMU cycles/call | p90 PMU cycles/call | Correctness cases |
| ---: | ---: | ---: | ---: |
| 190.408 | 190.559 | 191.587 | 18,357 |

Standalone PMU cycle measurements on Apple M4 E-core, 51 samples of 65,536 calls.
Assembly SHA-256 `4e1dffd4f4e11cad714199363216a2b663a05247d0b27256664554da520ae0d0`.

| Min PMU cycles/call | Median PMU cycles/call | p90 PMU cycles/call | Correctness cases |
| ---: | ---: | ---: | ---: |
| 350.021 | 352.741 | 354.291 | 18,357 |

<!-- END genReadme:selected-benchmark -->
