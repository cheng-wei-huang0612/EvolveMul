# Standalone Fp2 batch4 Montgomery multiplication

## ABI

Registers `x0` (`out`), `x1` (`a`), `x2` (`b`) carry the arguments in order under
AAPCS64. All arguments are buffer pointers.

```c
void fe17t2p664m1_xp2a1_montmul4_ulazy2p_ucano(
    uint64_t out[88],
    const uint64_t a[88],
    const uint64_t b[88]);
```

Work in $\mathbb F_p[i]$ with $p=17\cdot 2^{664} - 1$ and $i^2=-1$. An Fp2 element
stores the real coefficient followed by the coefficient of $i$, with 11 little-endian
64-bit limbs each. The Montgomery radix is $R=2^{704}$.

### Preconditions

- Each pointer covers 704 valid bytes, readable for input and writable for output, with
  eight-byte alignment. Buffer pairs may have identical start addresses or be disjoint.
- Each buffer contains four consecutive Fp2 elements of 176 bytes each.
- Each input coefficient is an unsigned integer in $[0,2p)$.

### Postconditions

- The output in each slot is congruent to $A_jB_jR^{-1}$ modulo $p$, with each output
  coefficient in $[0,p)$. The result uses the input values at entry, including for exact
  aliases.
- The function writes the full output buffer. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Selected assembly

| Architecture | Runner | Selected assembly | Full SHA-256 |
| --- | --- | --- | --- |
| `apple-m4-pcore` | [`apple-m4-pcore/do`](apple-m4-pcore/do) | [`__14.opt.07029129cce5de93.s`](apple-m4-pcore/__14.opt.07029129cce5de93.s) | `07029129cce5de939513d4a536d5087c3a3be9860df7b90a678afe1022a9fab0` |
| `cortex-a76` | [`cortex-a76/do`](cortex-a76/do) | [`__15.opt.8b71fb5edbbaab6f.s`](cortex-a76/__15.opt.8b71fb5edbbaab6f.s) | `8b71fb5edbbaab6fa145b3876701e85e10aa79755b001c478b2127143997b95d` |

## Run

Run the commands below from the package directory. `./do` selects Cortex-A76 on AArch64
Linux and P-core on native Apple M4.
The runners verify the archive before timing it. An optional path
selects another assembly with the same ABI and arithmetic contract.

### Raspberry Pi 5

Use AArch64 Linux with Advanced SIMD, a GNU-compatible C11 compiler
and assembler, a POSIX shell, and `sha256sum`. Use `CC` and `CPU_FLAGS`
to override the compiler and target flags. The command below runs the
standalone verification and benchmark.

```sh
CPU=1 RANDOM_CASES=500000 REPS=51 CALLS=1000000 ./do
```

For arm64 Docker, set `CPU_FLAGS=-march=armv8-a`.

### Apple M4

Use Python 3, Apple Clang with `-mcpu=apple-m4`, `ld.lld`,
`llvm-objcopy`, and `otool`. The runner checks the linked
instruction bytes and runs the reference suite before timing.

```sh
taskpolicy -l 0 -t 0 env FEEDBACK=0 RANDOM_CASES=500000 REPS=51 CALLS=16384 ./apple-m4-pcore/do
```

`FEEDBACK=0` measures independent calls. `FEEDBACK=1` measures
dependent in-place calls.

### Valgrind checks

On AArch64 Linux, `./do` runs both checks before native tests when Valgrind
and `valgrind/memcheck.h` are available. Otherwise it reports `SKIP` and
continues natively. To require the checks and skip timing, use
`./do --checktools [assembly-file]` or run one mode with `./do --memcheck`
or `./do --ctgrind`. See `./do --help` for archive requirements.

[`common/run_checktools.c`](common/run_checktools.c) makes 2,354 calls per mode
across all legal exact aliases and both eight-byte alignments modulo 16.
The `--memcheck` pass guards buffer boundaries and checks that every
output bit is defined. The `--ctgrind` pass marks the inputs secret to
detect secret-dependent branches and memory addresses on the paths exercised.
All four lanes are checked separately, including both Fp2 coefficients.

## Verification and benchmarks

### Standalone verification

The selected assemblies passed 621,777 correctness batches on Raspberry
Pi 5, in arm64 Docker, and on native Apple M4. The reference suite
checks exact aliases, buffer guards, and AAPCS64 register preservation.

| CPU | Standalone median cycles/batch | Matched median cycles/batch |
| --- | ---: | ---: |
| Pi 5 Cortex-A76 | 3,725.928 | 3,723.656 |

The Pi 5 medians use 51 samples of 1,000,000 calls with pinned,
unscaled user-mode cycles from `perf_event_open`. The matched median
is the candidate leg of a control/candidate/control comparison.
The runner labels estimated cycles when the event is unavailable.

### Apple M4 P-core selection

The paired comparison measured **1,493.837 PMU cycles/batch**, expressed
as the geometric mean of the matched finalist panels. The Apple M4
runner measures cycles using `thread_selfcounts` and filters timings
for core residency and retired instructions.

<!-- BEGIN genReadme:selected-benchmark -->

### Latest package benchmark

Standalone hardware cycle measurements on Pi 5 Cortex-A76, CPU 1, 31 samples of 32,768 calls.
Assembly SHA-256 `8b71fb5edbbaab6fa145b3876701e85e10aa79755b001c478b2127143997b95d`.

| Min hardware cycles/call | Median hardware cycles/call | p90 hardware cycles/call | Correctness cases |
| ---: | ---: | ---: | ---: |
| 3,721.932 | 3,723.349 | 3,724.133 | 138,161 |

Standalone PMU cycle measurements on Apple M4 P-core, 51 samples of 32,768 calls.
Assembly SHA-256 `07029129cce5de939513d4a536d5087c3a3be9860df7b90a678afe1022a9fab0`.

| Min PMU cycles/call | Median PMU cycles/call | p90 PMU cycles/call | Correctness cases |
| ---: | ---: | ---: | ---: |
| 1,482.964 | 1,492.294 | 1,499.318 | 138,161 |

<!-- END genReadme:selected-benchmark -->
