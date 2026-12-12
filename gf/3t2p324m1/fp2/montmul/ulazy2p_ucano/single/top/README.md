# Standalone unsigned lazy-input Fp2 Montgomery multiplier

## ABI

Registers `x0` (`out`), `x1` (`a`), `x2` (`b`) carry the arguments in order under
AAPCS64. All arguments are buffer pointers.

```c
void fe3t2p324m1_xp2a1_montmul_ulazy_ucano(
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
  $[0,p)$. The result uses the input values at entry, including for exact aliases.
- The function writes the full output buffer. Input-only buffers and AAPCS64
  callee-saved state are preserved.

`ulazy2p_ucano` and `ulazy384_ucano` both export
`fe3t2p324m1_xp2a1_montmul_ulazy_ucano`. Link only one implementation.
Use `ulazy2p_ucano` when every input coefficient is guaranteed to be
in $[0,2p)$, and `ulazy384_ucano` when the caller can supply any unsigned
384-bit coefficient.

## Selected assembly

| Architecture | Runner | Selected assembly | Full SHA-256 |
| --- | --- | --- | --- |
| `apple-m4-pcore` | [`apple-m4-pcore/do`](apple-m4-pcore/do) | [`__26.opt.889788493107889a.s`](apple-m4-pcore/__26.opt.889788493107889a.s) | `889788493107889a80a9fc6a4fdcdad3cda42b6ac463d5634cb0cbfad069dfb0` |
| `cortex-a76` | [`cortex-a76/do`](cortex-a76/do) | [`__25.opt.ef1c39b050bc0ff7.s`](cortex-a76/__25.opt.ef1c39b050bc0ff7.s) | `ef1c39b050bc0ff737a4c7d441a5d5f8e0af387d0b6d75ad24465e7c45e6762a` |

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

On arm64 Linux without a Cortex-A76, set `CPU_FLAGS=-march=armv8-a`.

### Apple M4

On native Apple M4, the root runner selects the P-core archive.

```sh
taskpolicy -l 0 -t 0 env RANDOM_CASES=2000000 FEEDBACK=0 REPS=51 CALLS=32768 ./do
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
Inputs reach $2p-1$. Every output coefficient must be below $p$.

## Verification and benchmarks

### Standalone verification

The selected assemblies passed 2,128,156 cases on Pi 5, arm64 Docker,
and native Apple M4 P-core. The Pi 5 build used GCC 14.2.0 and
GNU Assembler 2.44. The native Apple build used Apple Clang 21.0.0.

The standalone Pi 5 median was **255.174 hardware cycles/call**
across 51 samples of 1,000,000 calls on CPU 1.

Pi 5 timings use pinned, unscaled user-mode hardware cycles from `perf_event_open`
and include call and loop overhead. If the hardware counter cannot open, the
runner labels its dependent-ADD cycle estimates separately.

### Archive-selection measurements

The Pi 5 candidate leg of the paired comparison measured **255.079 hardware
cycles/call**. The Apple M4 P-core score of **86.989 PMU cycles/call**
is the geometric mean of matched panels using independent inputs and
131,072 calls per leg.

<!-- BEGIN genReadme:selected-benchmark -->

### Latest package benchmark

Standalone hardware cycle measurements on Pi 5 Cortex-A76, CPU 1, 31 samples of 32,768 calls.
Assembly SHA-256 `ef1c39b050bc0ff737a4c7d441a5d5f8e0af387d0b6d75ad24465e7c45e6762a`.

| Min hardware cycles/call | Median hardware cycles/call | p90 hardware cycles/call | Correctness cases |
| ---: | ---: | ---: | ---: |
| 254.574 | 255.016 | 255.385 | 144,540 |

Standalone PMU cycle measurements on Apple M4 P-core, 51 samples of 32,768 calls.
Assembly SHA-256 `889788493107889a80a9fc6a4fdcdad3cda42b6ac463d5634cb0cbfad069dfb0`.

| Min PMU cycles/call | Median PMU cycles/call | p90 PMU cycles/call | Correctness cases |
| ---: | ---: | ---: | ---: |
| 86.602 | 87.355 | 89.052 | 144,540 |

<!-- END genReadme:selected-benchmark -->
