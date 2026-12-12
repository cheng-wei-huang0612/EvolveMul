# Standalone fe27t2p500m1_xp2a1_montmul_ulazy2p_ucano

## ABI

Registers `x0` (`out`), `x1` (`a`), `x2` (`b`) carry the arguments in order under
AAPCS64. All arguments are buffer pointers.

```c
void fe27t2p500m1_xp2a1_montmul_ulazy2p_ucano(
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
  $[0,p)$. The result uses the input values at entry, including for exact aliases.
- The function writes the full output buffer. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Selected assembly

| Architecture | Runner | Selected assembly | Full SHA-256 |
| --- | --- | --- | --- |
| `apple-m4-ecore` | [`apple-m4-ecore/do`](apple-m4-ecore/do) | [`__23.opt.188b4d9380c6b47f.s`](apple-m4-ecore/__23.opt.188b4d9380c6b47f.s) | `188b4d9380c6b47f9663a8753bd5ef9c2e0b7e8087967d6719c214045861b4e7` |
| `apple-m4-pcore` | [`apple-m4-pcore/do`](apple-m4-pcore/do) | [`__25.opt.089be702c60e6075.s`](apple-m4-pcore/__25.opt.089be702c60e6075.s) | `089be702c60e6075dffc9a407757f374130f87eecfef3020c73b21c82686d06d` |
| `cortex-a76` | [`cortex-a76/do`](cortex-a76/do) | [`__9.opt.02998e12d1ab9327.s`](cortex-a76/__9.opt.02998e12d1ab9327.s) | `02998e12d1ab9327ef9fc08eee66d1a1d062b4e0dc25cb7d31df25025acfe29d` |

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

[`common/run_checktools.c`](common/run_checktools.c) makes 2,354 calls per mode
across all legal exact aliases and both eight-byte alignments modulo 16.
The `--memcheck` pass guards buffer boundaries and checks that every
output bit is defined. The `--ctgrind` pass marks the inputs secret to
detect secret-dependent branches and memory addresses on the paths exercised.
Inputs reach $2p-1$. Every output coefficient must be below $p$.

## Verification and benchmarks

### Standalone verification

The selected assembly passed 2,280,614 correctness cases on each listed
CPU. The suite includes exact aliases, buffer guards, and AAPCS64 register
preservation. The Cortex-A76 archive also passed in arm64 Docker.

| CPU | Median hardware cycles/call |
| --- | ---: |
| Raspberry Pi 5 Cortex-A76 | 564.988 |
| Apple M4 P-core | 159.991 |
| Apple M4 E-core | 299.115 |

These results use hardware counters and independent inputs. The Pi 5
runner labels its elapsed-time estimate if the hardware event cannot
be opened.
The Apple M4 runner uses `thread_selfcounts` with core-residency and
retired-instruction filters.

<!-- BEGIN genReadme:selected-benchmark -->

### Latest package benchmark

Standalone hardware cycle measurements on Pi 5 Cortex-A76, CPU 1, 31 samples of 32,768 calls.
Assembly SHA-256 `02998e12d1ab9327ef9fc08eee66d1a1d062b4e0dc25cb7d31df25025acfe29d`.

| Min hardware cycles/call | Median hardware cycles/call | p90 hardware cycles/call | Correctness cases |
| ---: | ---: | ---: | ---: |
| 564.424 | 564.547 | 565.709 | 296,998 |

Standalone PMU cycle measurements on Apple M4 P-core, 51 samples of 32,768 calls.
Assembly SHA-256 `089be702c60e6075dffc9a407757f374130f87eecfef3020c73b21c82686d06d`.

| Min PMU cycles/call | Median PMU cycles/call | p90 PMU cycles/call | Correctness cases |
| ---: | ---: | ---: | ---: |
| 159.340 | 160.512 | 162.386 | 296,998 |

Standalone PMU cycle measurements on Apple M4 E-core, 51 samples of 65,536 calls.
Assembly SHA-256 `188b4d9380c6b47f9663a8753bd5ef9c2e0b7e8087967d6719c214045861b4e7`.

| Min PMU cycles/call | Median PMU cycles/call | p90 PMU cycles/call | Correctness cases |
| ---: | ---: | ---: | ---: |
| 298.254 | 299.548 | 300.798 | 296,998 |

<!-- END genReadme:selected-benchmark -->
