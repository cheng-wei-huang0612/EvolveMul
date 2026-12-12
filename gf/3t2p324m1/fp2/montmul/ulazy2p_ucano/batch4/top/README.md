# Standalone Fp2 batch4 Montgomery multiplication

## ABI

Registers `x0` (`out`), `x1` (`a`), `x2` (`b`) carry the arguments in order under
AAPCS64. All arguments are buffer pointers.

```c
void fe3t2p324m1_xp2a1_montmul4_ulazy2p_ucano(
    uint64_t out[48],
    const uint64_t a[48],
    const uint64_t b[48]);
```

Work in $\mathbb F_p[i]$ with $p=3\cdot 2^{324} - 1$ and $i^2=-1$. An Fp2 element stores
the real coefficient followed by the coefficient of $i$, with 6 little-endian 64-bit
limbs each. The Montgomery radix is $R=2^{384}$.

### Preconditions

- Each pointer covers 384 valid bytes, readable for input and writable for output, with
  eight-byte alignment. Buffer pairs may have identical start addresses or be disjoint.
- Each buffer contains four consecutive Fp2 elements of 96 bytes each.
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
| `apple-m4-pcore` | [`apple-m4-pcore/do`](apple-m4-pcore/do) | [`__9.opt.8d656f3dc757e98b.s`](apple-m4-pcore/__9.opt.8d656f3dc757e98b.s) | `8d656f3dc757e98b8d8f3902634d2b196fd1b00bf54153ee19426d0ad5181dc3` |
| `cortex-a76` | [`cortex-a76/do`](cortex-a76/do) | [`__15.opt.21c85092e4a203a2.s`](cortex-a76/__15.opt.21c85092e4a203a2.s) | `21c85092e4a203a25e95a336b7ba7ed81faea1811402479d59cec2f797ec6d7f` |

## Run

### Raspberry Pi 5

Run from this package directory on AArch64 Linux.

```sh
CPU=1 RANDOM_CASES=500000 REPS=51 CALLS=1000000 ./do
```

The Linux runner requires an AArch64 system with Advanced SIMD, a GNU-compatible C
compiler and assembler, Linux development headers, a POSIX shell, and `sha256sum`.
`CC` and `CPU_FLAGS` override the compiler and target flags. An optional assembly
path selects an archive with the same ABI.

On arm64 Linux without a Cortex-A76, set `CPU_FLAGS=-march=armv8-a`.

### Apple M4

On native Apple M4, the root runner selects the P-core archive.

```sh
taskpolicy -l 0 -t 0 env RANDOM_CASES=500000 FEEDBACK=0 REPS=51 CALLS=16384 ./do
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

[`common/run_checktools.c`](common/run_checktools.c) makes 2,354 calls per mode
across all legal exact aliases and both eight-byte alignments modulo 16.
The `--memcheck` pass guards buffer boundaries and checks that every
output bit is defined. The `--ctgrind` pass marks the inputs secret to
detect secret-dependent branches and memory addresses on the paths exercised.
All four lanes are checked separately, including both Fp2 coefficients.

## Verification and benchmarks

### Standalone verification

The selected assemblies passed 536,031 batches on Pi 5, arm64 Docker,
and native Apple M4 P-core. The Pi 5 build used GCC 14.2.0 and
GNU Assembler 2.44. The native Apple build used Apple Clang 21.0.0.

The standalone Pi 5 median was **989.489 hardware cycles/batch**
across 51 samples of 1,000,000 batches on CPU 1. One batch computes four products.

Pi 5 timings use pinned, unscaled user-mode hardware cycles from `perf_event_open`
and include call and loop overhead. If the hardware counter cannot open, the
runner labels its dependent-ADD cycle estimates separately.

### Archive-selection measurements

The Pi 5 candidate leg of the paired comparison measured **989.600 hardware
cycles/batch**. The Apple M4 P-core score of **349.380 PMU cycles/batch**
is the geometric mean of matched panels using independent inputs and
65,536 or 32,768 batches per leg.

<!-- BEGIN genReadme:selected-benchmark -->

### Latest package benchmark

Standalone hardware cycle measurements on Pi 5 Cortex-A76, CPU 1, 31 samples of 32,768 calls.
Assembly SHA-256 `21c85092e4a203a25e95a336b7ba7ed81faea1811402479d59cec2f797ec6d7f`.

| Min hardware cycles/call | Median hardware cycles/call | p90 hardware cycles/call | Correctness cases |
| ---: | ---: | ---: | ---: |
| 988.959 | 989.545 | 990.035 | 52,415 |

Standalone PMU cycle measurements on Apple M4 P-core, 51 samples of 32,768 calls.
Assembly SHA-256 `8d656f3dc757e98b8d8f3902634d2b196fd1b00bf54153ee19426d0ad5181dc3`.

| Min PMU cycles/call | Median PMU cycles/call | p90 PMU cycles/call | Correctness cases |
| ---: | ---: | ---: | ---: |
| 345.961 | 347.039 | 347.875 | 52,415 |

<!-- END genReadme:selected-benchmark -->
