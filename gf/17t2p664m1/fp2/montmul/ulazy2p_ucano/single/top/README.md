# Standalone fe17t2p664m1_xp2a1_montmul_ulazy2p_ucano

## ABI

Registers `x0` (`out`), `x1` (`a`), `x2` (`b`) carry the arguments in order under
AAPCS64. All arguments are buffer pointers.

```c
void fe17t2p664m1_xp2a1_montmul_ulazy2p_ucano(
    uint64_t out[22],
    const uint64_t a[22],
    const uint64_t b[22]);
```

Work in $\mathbb F_p[i]$ with $p=17\cdot 2^{664} - 1$ and $i^2=-1$. An Fp2 element
stores the real coefficient followed by the coefficient of $i$, with 11 little-endian
64-bit limbs each. The Montgomery radix is $R=2^{704}$.

### Preconditions

- Each pointer covers 176 valid bytes, readable for input and writable for output, with
  eight-byte alignment. Buffer pairs may have identical start addresses or be disjoint.
- Each input coefficient is an unsigned integer in $[0,2p)$.

### Postconditions

- The output is congruent to $ABR^{-1}$ modulo $p$, with each output coefficient in
  $[0,p)$. The result uses the input values at entry, including for exact aliases.
- The function writes the full output buffer. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Selected assembly

| Architecture | Runner | Selected assembly | Full SHA-256 |
| --- | --- | --- | --- |
| `apple-m4-pcore` | [`apple-m4-pcore/do`](apple-m4-pcore/do) | [`__24.opt.2b962bb61d413dc9.s`](apple-m4-pcore/__24.opt.2b962bb61d413dc9.s) | `2b962bb61d413dc902446895dd2f3c4687b8cbbaea6fcdc0a1b621c1e1451eb7` |
| `cortex-a76` | [`cortex-a76/do`](cortex-a76/do) | [`__23.opt.4c7826098b52f3d0.s`](cortex-a76/__23.opt.4c7826098b52f3d0.s) | `4c7826098b52f3d06052e0de17bee08d674b17cacdeeba8a7466f47baf261388` |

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
CPU=1 RANDOM_CASES=2000000 REPS=51 CALLS=1000000 ./do
```

For arm64 Docker, set `CPU_FLAGS=-march=armv8-a`.

### Apple M4

Use Python 3, Apple Clang with `-mcpu=apple-m4`, `ld.lld`,
`llvm-objcopy`, and `otool`. The runner checks the linked
instruction bytes and runs the reference suite before timing.

```sh
taskpolicy -l 0 -t 0 env FEEDBACK=0 RANDOM_CASES=2000000 REPS=51 CALLS=32768 ./apple-m4-pcore/do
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
Inputs reach $2p-1$. Every output coefficient must be below $p$.

## Verification and benchmarks

### Standalone verification

The selected assemblies passed 2,473,478 correctness cases on Raspberry
Pi 5, in arm64 Docker, and on native Apple M4. The reference suite
checks exact aliases, buffer guards, and AAPCS64 register preservation.

| CPU | Standalone median cycles/call | Matched median cycles/call |
| --- | ---: | ---: |
| Pi 5 Cortex-A76 | 952.290 | 952.346 |

The Pi 5 medians use 51 samples of 1,000,000 calls with pinned,
unscaled user-mode cycles from `perf_event_open`. The matched median
is the candidate leg of a control/candidate/control comparison.
The runner labels estimated cycles when the event is unavailable.

### Apple M4 P-core selection

The paired comparison measured **344.606 PMU cycles/call**, expressed
as the geometric mean of the matched finalist panels. The Apple M4
runner measures cycles using `thread_selfcounts` and filters timings
for core residency and retired instructions.

<!-- BEGIN genReadme:selected-benchmark -->

### Latest package benchmark

Standalone hardware cycle measurements on Pi 5 Cortex-A76, CPU 1, 31 samples of 32,768 calls.
Assembly SHA-256 `4c7826098b52f3d06052e0de17bee08d674b17cacdeeba8a7466f47baf261388`.

| Min hardware cycles/call | Median hardware cycles/call | p90 hardware cycles/call | Correctness cases |
| ---: | ---: | ---: | ---: |
| 951.444 | 952.556 | 953.091 | 489,862 |

Standalone PMU cycle measurements on Apple M4 P-core, 51 samples of 32,768 calls.
Assembly SHA-256 `2b962bb61d413dc902446895dd2f3c4687b8cbbaea6fcdc0a1b621c1e1451eb7`.

| Min PMU cycles/call | Median PMU cycles/call | p90 PMU cycles/call | Correctness cases |
| ---: | ---: | ---: | ---: |
| 344.071 | 345.287 | 349.468 | 489,862 |

<!-- END genReadme:selected-benchmark -->
