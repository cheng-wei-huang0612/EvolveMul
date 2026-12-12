# Standalone Fp2 batch4 Montgomery multiplication

## ABI

Registers `x0` (`out`), `x1` (`a`), `x2` (`b`) carry the arguments in order under
AAPCS64. All arguments are buffer pointers.

```c
void fe27t2p500m1_xp2a1_montmul4_ulazy2p_ucano(
    uint64_t out[64],
    const uint64_t a[64],
    const uint64_t b[64]);
```

Work in $\mathbb F_p[i]$ with $p=27\cdot 2^{500} - 1$ and $i^2=-1$. An Fp2 element
stores the real coefficient followed by the coefficient of $i$, with 8 little-endian
64-bit limbs each. The Montgomery radix is $R=2^{512}$.

### Preconditions

- Each pointer covers 512 valid bytes, readable for input and writable for output, with
  eight-byte alignment. Buffer pairs may have identical start addresses or be disjoint.
- Each buffer contains four consecutive Fp2 elements of 128 bytes each.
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
| `apple-m4-pcore` | [`apple-m4-pcore/do`](apple-m4-pcore/do) | [`__2.opt.d22c79deb3a7b7b3.s`](apple-m4-pcore/__2.opt.d22c79deb3a7b7b3.s) | `d22c79deb3a7b7b329f9135b5ded1a76fb3459ec89e116e18dad0e943a1d5aa6` |
| `cortex-a76` | [`cortex-a76/do`](cortex-a76/do) | [`__2.opt.774a72ca7e55c076.s`](cortex-a76/__2.opt.774a72ca7e55c076.s) | `774a72ca7e55c076bb8a686da8420ebde35de9886aee7f9949db11a5175f3eeb` |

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

<a id="correctness-and-benchmark"></a>

### Standalone verification

The selected assemblies passed 573,479 correctness batches on Raspberry
Pi 5, in arm64 Docker, and on native Apple M4. The reference suite
checks exact aliases, buffer guards, and AAPCS64 register preservation.

| CPU | Standalone median cycles/batch | Matched median cycles/batch |
| --- | ---: | ---: |
| Pi 5 Cortex-A76 | 2,221.558 | 2,221.488 |

The Pi 5 medians use 51 samples of 1,000,000 calls with pinned,
unscaled user-mode cycles from `perf_event_open`. The matched median
is the candidate leg of a control/candidate/control comparison.
The runner labels estimated cycles when the event is unavailable.

### Apple M4 P-core selection

The paired comparison measured **744.472 PMU cycles/batch**, expressed
as the geometric mean of the matched finalist panels. The Apple M4
runner measures cycles using `thread_selfcounts` and filters timings
for core residency and retired instructions.

The matched medians correspond to 555.372 cycles per product on Pi 5
and 186.118 cycles per product on Apple M4.

<!-- BEGIN genReadme:selected-benchmark -->

### Latest package benchmark

Standalone hardware cycle measurements on Pi 5 Cortex-A76, CPU 1, 31 samples of 32,768 calls.
Assembly SHA-256 `774a72ca7e55c076bb8a686da8420ebde35de9886aee7f9949db11a5175f3eeb`.

| Min hardware cycles/call | Median hardware cycles/call | p90 hardware cycles/call | Correctness cases |
| ---: | ---: | ---: | ---: |
| 2,221.957 | 2,222.238 | 2,222.470 | 89,863 |

Standalone PMU cycle measurements on Apple M4 P-core, 51 samples of 32,768 calls.
Assembly SHA-256 `d22c79deb3a7b7b329f9135b5ded1a76fb3459ec89e116e18dad0e943a1d5aa6`.

| Min PMU cycles/call | Median PMU cycles/call | p90 PMU cycles/call | Correctness cases |
| ---: | ---: | ---: | ---: |
| 741.997 | 742.776 | 743.185 | 89,863 |

<!-- END genReadme:selected-benchmark -->
