# Standalone 326-bit Fp2 Montgomery multiplication with lazy output

## ABI

Registers `x0` (`out`), `x1` (`a`), `x2` (`b`) carry the arguments in order under
AAPCS64. All arguments are buffer pointers.

```c
void fe3t2p324m1_xp2a1_montmul_ulazy2p_ulazy2p(
    uint64_t out[12],
    const uint64_t a[12],
    const uint64_t b[12]);
```

Work in $\mathbb F_p[i]$ with $p=3\cdot 2^{324} - 1$ and $i^2=-1$. An Fp2 element stores
the real coefficient followed by the coefficient of $i$, with 6 little-endian 64-bit
limbs each. The Montgomery radix is $R=2^{384}$.

### Preconditions

- Each pointer covers 96 valid bytes, readable for input and writable for output, with
  eight-byte alignment. Buffer pairs may have identical start addresses or be disjoint.
- Each input coefficient is an unsigned integer in $[0,2p)$.

### Postconditions

- The output is congruent to $ABR^{-1}$ modulo $p$, with each output coefficient in
  $[0,2p)$. The result uses the input values at entry, including for exact aliases.
- The function writes the full output buffer. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Selected assembly

| Architecture | Runner | Selected assembly | Full SHA-256 |
| --- | --- | --- | --- |
| `apple-m4-ecore` | [`apple-m4-ecore/do`](apple-m4-ecore/do) | [`__3.opt.0f766c22ab122f83.s`](apple-m4-ecore/__3.opt.0f766c22ab122f83.s) | `0f766c22ab122f833addd019464affccca71f1b2931df8bfd137f55203904c40` |
| `apple-m4-pcore` | [`apple-m4-pcore/do`](apple-m4-pcore/do) | [`__15.opt.10bd2ddb2b83188a.s`](apple-m4-pcore/__15.opt.10bd2ddb2b83188a.s) | `10bd2ddb2b83188a30c5ada616463f35bfdedecfc31ba0d10f03eb68c6bb68c0` |
| `cortex-a76` | [`cortex-a76/do`](cortex-a76/do) | [`__18.opt.a19c46c0f8923679.s`](cortex-a76/__18.opt.a19c46c0f8923679.s) | `a19c46c0f8923679b61cf493c9fd212a05d4ba80c18e5ab6242920cef97ed379` |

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

For correctness only in arm64 Docker, run the Linux test without timing.

```sh
TEST_ONLY=1 CPU_FLAGS=-march=armv8-a+simd ./do
```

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

To run only the native correctness suite, pass a packaged archive to
`common/m4_kernel_image.py`.

```sh
python3 -B common/m4_kernel_image.py --core pcore apple-m4-pcore/__15.opt.10bd2ddb2b83188a.s
```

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
Each result must be below $2p$ and match the reference modulo $p$.

## Verification and benchmarks

### Standalone verification

These are standalone medians. The Pi 5 tests and timings ran on Cortex-A76
with GCC 14.2.0 and GNU Assembler 2.44. The benchmark was pinned to CPU 1.

| CPU | Correctness cases | Samples | Calls per sample | Median hardware cycles/call |
| --- | ---: | ---: | ---: | ---: |
| Pi 5 Cortex-A76 | 2,128,668 | 51 | 1,000,000 | 223.548 |
| Apple M4 P-core | 2,128,668 | 51 | 32,768 | 87.062 |
| Apple M4 E-core | 2,128,668 | 51 | 65,536 | 149.466 |

Pi 5 timings use pinned, unscaled user-mode hardware cycles from `perf_event_open`
and include call and loop overhead. If the hardware counter cannot open, the
runner labels its dependent-ADD cycle estimates separately.

Apple M4 medians use independent calls over 256 deterministic inputs and filter
cross-core samples and anomalous retired-instruction counts.

The Apple M4 selections passed on 2026-12-09 from a copy outside the
repository using macOS 27.0.1, Apple Clang 21.0.0, and LLD 21.1.1.

<!-- BEGIN genReadme:selected-benchmark -->

### Latest package benchmark

Standalone hardware cycle measurements on Pi 5 Cortex-A76, CPU 1, 31 samples of 32,768 calls.
Assembly SHA-256 `a19c46c0f8923679b61cf493c9fd212a05d4ba80c18e5ab6242920cef97ed379`.

| Min hardware cycles/call | Median hardware cycles/call | p90 hardware cycles/call | Correctness cases |
| ---: | ---: | ---: | ---: |
| 222.260 | 224.936 | 225.076 | 145,052 |

Standalone PMU cycle measurements on Apple M4 P-core, 51 samples of 32,768 calls.
Assembly SHA-256 `10bd2ddb2b83188a30c5ada616463f35bfdedecfc31ba0d10f03eb68c6bb68c0`.

| Min PMU cycles/call | Median PMU cycles/call | p90 PMU cycles/call | Correctness cases |
| ---: | ---: | ---: | ---: |
| 86.892 | 87.071 | 87.193 | 145,052 |

Standalone PMU cycle measurements on Apple M4 E-core, 51 samples of 65,536 calls.
Assembly SHA-256 `0f766c22ab122f833addd019464affccca71f1b2931df8bfd137f55203904c40`.

| Min PMU cycles/call | Median PMU cycles/call | p90 PMU cycles/call | Correctness cases |
| ---: | ---: | ---: | ---: |
| 148.736 | 149.188 | 149.965 | 145,052 |

<!-- END genReadme:selected-benchmark -->
