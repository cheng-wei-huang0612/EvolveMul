# Selected Fp2 Montgomery square for the 326-bit field

## ABI

Registers `x0` (`out`), `x1` (`a`) carry the arguments in order under AAPCS64. All
arguments are buffer pointers.

```c
void fe3t2p324m1_xp2a1_montsqr_ulazy2p_ucano(uint64_t out[12], const uint64_t a[12]);
```

Work in $\mathbb F_p[i]$ with $p=3\cdot 2^{324} - 1$ and $i^2=-1$. An Fp2 element stores
the real coefficient followed by the coefficient of $i$, with 6 little-endian 64-bit
limbs each. The Montgomery radix is $R=2^{384}$.

### Preconditions

- Each pointer covers 96 valid bytes, readable for input and writable for output, with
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
| `apple-m4-ecore` | [`apple-m4-ecore/do`](apple-m4-ecore/do) | [`__15.opt.bc65cc6880054d5f.s`](apple-m4-ecore/__15.opt.bc65cc6880054d5f.s) | `bc65cc6880054d5f86a1db2a9a5fbf0971f360f5bf011c91a21578545d9d2302` |
| `apple-m4-pcore` | [`apple-m4-pcore/do`](apple-m4-pcore/do) | [`__16.opt.fc5a1dd9707ada6e.s`](apple-m4-pcore/__16.opt.fc5a1dd9707ada6e.s) | `fc5a1dd9707ada6ee79af4e5a9e78dd20d12fb8646880e4b7c7e03883ec80cb5` |
| `cortex-a76` | [`cortex-a76/do`](cortex-a76/do) | [`__16.opt.fc5a1dd9707ada6e.s`](cortex-a76/__16.opt.fc5a1dd9707ada6e.s) | `fc5a1dd9707ada6ee79af4e5a9e78dd20d12fb8646880e4b7c7e03883ec80cb5` |

## Run

### Raspberry Pi 5

Run from this package directory on AArch64 Linux.

```sh
CPU=1 RANDOM_CASES=2000000 REPS=51 CALLS=1000000 ./do
```

The Linux runner requires an AArch64 system with Advanced SIMD, a GNU-compatible C
compiler and assembler, Linux development headers, a POSIX shell, and `sha256sum`.
`CC` and `CPU_FLAGS` override the compiler and target flags. An optional assembly
path selects an archive with the same ABI.

### Apple M4

On native Apple M4, the root runner selects the P-core archive.
Use the E-core runner for E-core measurements.

```sh
taskpolicy -l 0 -t 0 env RANDOM_CASES=2000000 FEEDBACK=0 REPS=51 CALLS=32768 ./do
taskpolicy -c background env RANDOM_CASES=2000000 FEEDBACK=0 REPS=51 CALLS=65536 ./apple-m4-ecore/do
```

The native macOS runner uses Apple Clang, Python 3, `otool`, `ld.lld`, and
`llvm-objcopy`. It verifies the linked instruction bytes and checks
correctness before measuring the selected core with `thread_selfcounts`.
`FEEDBACK=1` measures a dependent chain.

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

The Cortex-A76 archive passed 2,000,775 cases on Pi 5 and in arm64 Docker.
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
| Apple M4 P-core | 2,000,775 | 51 | 32,768 | 71.177 |
| Apple M4 E-core | 2,000,775 | 51 | 65,536 | 126.472 |

<!-- BEGIN genReadme:selected-benchmark -->

### Latest package benchmark

Standalone hardware cycle measurements on Pi 5 Cortex-A76, CPU 1, 51 samples of 1,000,000 calls.
Assembly SHA-256 `fc5a1dd9707ada6ee79af4e5a9e78dd20d12fb8646880e4b7c7e03883ec80cb5`.

| Min hardware cycles/call | Median hardware cycles/call | p90 hardware cycles/call | Correctness cases |
| ---: | ---: | ---: | ---: |
| 214.957 | 215.007 | 215.013 | 2,000,775 |

Standalone PMU cycle measurements on Apple M4 P-core, 51 samples of 32,768 calls.
Assembly SHA-256 `fc5a1dd9707ada6ee79af4e5a9e78dd20d12fb8646880e4b7c7e03883ec80cb5`.

| Min PMU cycles/call | Median PMU cycles/call | p90 PMU cycles/call | Correctness cases |
| ---: | ---: | ---: | ---: |
| 70.811 | 71.140 | 72.037 | 2,000,775 |

Standalone PMU cycle measurements on Apple M4 E-core, 51 samples of 65,536 calls.
Assembly SHA-256 `bc65cc6880054d5f86a1db2a9a5fbf0971f360f5bf011c91a21578545d9d2302`.

| Min PMU cycles/call | Median PMU cycles/call | p90 PMU cycles/call | Correctness cases |
| ---: | ---: | ---: | ---: |
| 126.260 | 127.015 | 127.485 | 17,159 |

<!-- END genReadme:selected-benchmark -->
