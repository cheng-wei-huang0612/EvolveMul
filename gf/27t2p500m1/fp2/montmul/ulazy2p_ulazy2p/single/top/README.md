# Standalone 505-bit Fp2 Montgomery multiplication with lazy output

## ABI

Registers `x0` (`out`), `x1` (`a`), `x2` (`b`) carry the arguments in order under
AAPCS64. All arguments are buffer pointers.

```c
void fe27t2p500m1_xp2a1_montmul_ulazy2p_ulazy2p(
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
- Each input coefficient is an unsigned integer in $[0,2p)$.

### Postconditions

- The output is congruent to $ABR^{-1}$ modulo $p$, with each output coefficient in
  $[0,2p)$. The result uses the input values at entry, including for exact aliases.
- The function writes the full output buffer. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Selected assembly

| Architecture | Runner | Selected assembly | Full SHA-256 |
| --- | --- | --- | --- |
| `apple-m4-ecore` | [`apple-m4-ecore/do`](apple-m4-ecore/do) | [`__13.opt.addf6c77f5b1b8fe.s`](apple-m4-ecore/__13.opt.addf6c77f5b1b8fe.s) | `addf6c77f5b1b8fee263f0524ca93c0b3aee2d4ca3e89ea0f8c7e9de3a5f2d54` |
| `apple-m4-pcore` | [`apple-m4-pcore/do`](apple-m4-pcore/do) | [`__5.opt.7ab9ebf95ce962ec.s`](apple-m4-pcore/__5.opt.7ab9ebf95ce962ec.s) | `7ab9ebf95ce962ecbfa86a20f7e13ef8aefcb2d4937f8a1ade26e06f9d6cd7f5` |
| `cortex-a76` | [`cortex-a76/do`](cortex-a76/do) | [`__17.opt.4c0e38f3731f34af.s`](cortex-a76/__17.opt.4c0e38f3731f34af.s) | `4c0e38f3731f34afbdcc387b2f278860722175ca73455292fbf69b4c09a8ca24` |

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
`python3 -B common/m4_kernel_image.py cortex-a76/__17.opt.4c0e38f3731f34af.s`.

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

The M4 selections passed from a copy of `top/` outside the repository on
2026-12-09 with macOS 27.0.1, Apple Clang 21.0.0, and LLD 21.1.1. The Pi 5
selection was verified with GCC 14.2.0 and GNU Assembler 2.44.

| Actual CPU | Correctness cases | Calls per sample | Median hardware cycles/call |
| --- | ---: | ---: | ---: |
| Pi 5 Cortex-A76 | 2,281,126 | 1,000,000 | 476.299 |
| Apple M4 P-core | 2,281,126 | 32,768 | 157.504 |
| Apple M4 E-core | 2,281,126 | 65,536 | 290.340 |

Each median uses 51 samples and includes the call and loop. Pi 5 uses
pinned, unscaled user-mode CPU cycles from `perf_event_open`. If the
hardware counter cannot open, the benchmark labels the reason, elapsed
time, and dependent-ADD estimates separately. Apple M4 uses 256
deterministic pairs of independent inputs and the requested core's
hardware cycles from `thread_selfcounts` with residency and
retired-instruction filters.

<!-- BEGIN genReadme:selected-benchmark -->

### Latest package benchmark

Standalone hardware cycle measurements on Pi 5 Cortex-A76, CPU 1, 31 samples of 32,768 calls.
Assembly SHA-256 `4c0e38f3731f34afbdcc387b2f278860722175ca73455292fbf69b4c09a8ca24`.

| Min hardware cycles/call | Median hardware cycles/call | p90 hardware cycles/call | Correctness cases |
| ---: | ---: | ---: | ---: |
| 476.120 | 476.280 | 476.409 | 297,510 |

Standalone PMU cycle measurements on Apple M4 P-core, 51 samples of 32,768 calls.
Assembly SHA-256 `7ab9ebf95ce962ecbfa86a20f7e13ef8aefcb2d4937f8a1ade26e06f9d6cd7f5`.

| Min PMU cycles/call | Median PMU cycles/call | p90 PMU cycles/call | Correctness cases |
| ---: | ---: | ---: | ---: |
| 157.018 | 157.817 | 159.189 | 297,510 |

Standalone PMU cycle measurements on Apple M4 E-core, 51 samples of 65,536 calls.
Assembly SHA-256 `addf6c77f5b1b8fee263f0524ca93c0b3aee2d4ca3e89ea0f8c7e9de3a5f2d54`.

| Min PMU cycles/call | Median PMU cycles/call | p90 PMU cycles/call | Correctness cases |
| ---: | ---: | ---: | ---: |
| 289.636 | 290.902 | 292.004 | 297,510 |

<!-- END genReadme:selected-benchmark -->
