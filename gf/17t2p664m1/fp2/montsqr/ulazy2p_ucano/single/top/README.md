# Standalone 669-bit Fp2 Montgomery square with canonical output

## ABI

Registers `x0` (`out`), `x1` (`a`) carry the arguments in order under AAPCS64. All
arguments are buffer pointers.

```c
void fe17t2p664m1_xp2a1_montsqr_ulazy2p_ucano(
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
  $[0,p)$. The result uses the input values at entry, including for exact aliases.
- The function writes the full output buffer. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Selected assembly

| Architecture | Runner | Selected assembly | Full SHA-256 |
| --- | --- | --- | --- |
| `apple-m4-ecore` | [`apple-m4-ecore/do`](apple-m4-ecore/do) | [`__10.opt.b1587aeb6f789e3f.s`](apple-m4-ecore/__10.opt.b1587aeb6f789e3f.s) | `b1587aeb6f789e3f712de5487e8f4dd75c693c4cf06804f838e0d7efac079c95` |
| `apple-m4-pcore` | [`apple-m4-pcore/do`](apple-m4-pcore/do) | [`__15.opt.9fe437b580f43407.s`](apple-m4-pcore/__15.opt.9fe437b580f43407.s) | `9fe437b580f43407e8472e10326dba03eaf93fe790941c38ae0a2e2bb5735215` |
| `cortex-a76` | [`cortex-a76/do`](cortex-a76/do) | [`__7.opt.a8d4cde348230330.s`](cortex-a76/__7.opt.a8d4cde348230330.s) | `a8d4cde348230330eff568deb73c3243822b2845d9d302486b2fb8eaebe721fd` |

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

The exact selected archives passed from copies of `top/` outside the
repository on 2026-12-08. Each median uses 51 samples over 256
deterministic inputs with independent calls. The measured scope includes
the kernel, call, and loop.

| Actual CPU | Correctness cases | Calls per sample | Median hardware cycles/call |
| --- | ---: | ---: | ---: |
| Pi 5 Cortex-A76 | 2,001,461 | 1,000,000 | 616.097 |
| Apple M4 P-core | 2,001,461 | 32,768 | 198.813 |
| Apple M4 E-core | 2,001,461 | 65,536 | 373.757 |

The first P-core run measured 198.632 cycles/call and filtered out 95
cross-core intervals and two retired-instruction outliers. The repeated
run used `caffeinate -i` and accepted 51 samples with zero rejected
intervals.

Pi 5 uses pinned, unscaled user-mode CPU cycles from `perf_event_open`.
When the hardware counter cannot open, the fallback estimates cycles
using the time per dependent integer ADD and the assumption of one cycle
per ADD. The fallback reports the reason, elapsed time, and estimated
cycles separately. Apple M4 uses the requested core's hardware cycles
from `thread_selfcounts` after warmup and filters on residency and retired
instructions.

### Paired PMU selection score

The P-core selection scored 198.808 cycles/call in the paired
comparison against the frozen SQIsign control.

<!-- BEGIN genReadme:selected-benchmark -->

### Latest package benchmark

Standalone hardware cycle measurements on Pi 5 Cortex-A76, CPU 1, 31 samples of 32,768 calls.
Assembly SHA-256 `a8d4cde348230330eff568deb73c3243822b2845d9d302486b2fb8eaebe721fd`.

| Min hardware cycles/call | Median hardware cycles/call | p90 hardware cycles/call | Correctness cases |
| ---: | ---: | ---: | ---: |
| 615.299 | 616.195 | 616.733 | 17,845 |

Standalone PMU cycle measurements on Apple M4 P-core, 51 samples of 32,768 calls.
Assembly SHA-256 `9fe437b580f43407e8472e10326dba03eaf93fe790941c38ae0a2e2bb5735215`.

| Min PMU cycles/call | Median PMU cycles/call | p90 PMU cycles/call | Correctness cases |
| ---: | ---: | ---: | ---: |
| 198.444 | 198.629 | 198.898 | 17,845 |

Standalone PMU cycle measurements on Apple M4 E-core, 51 samples of 65,536 calls.
Assembly SHA-256 `b1587aeb6f789e3f712de5487e8f4dd75c693c4cf06804f838e0d7efac079c95`.

| Min PMU cycles/call | Median PMU cycles/call | p90 PMU cycles/call | Correctness cases |
| ---: | ---: | ---: | ---: |
| 373.346 | 375.341 | 378.105 | 17,845 |

<!-- END genReadme:selected-benchmark -->
