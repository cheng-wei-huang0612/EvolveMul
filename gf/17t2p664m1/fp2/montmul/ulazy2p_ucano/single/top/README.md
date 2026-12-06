# Standalone fe17t2p664m1_xp2a1_montmul_ulazy2p_ucano

Run `./do` on AArch64 Linux with Advanced SIMD, a GCC-compatible C
compiler, GNU assembler, and `sha256sum`. The script builds and runs
the correctness test before starting the benchmark. Pass an assembly
path to test another artifact exporting the same symbol.

```c
void fe17t2p664m1_xp2a1_montmul_ulazy2p_ucano(
    uint64_t out[22], const uint64_t a[22], const uint64_t b[22]);
```

The field is $\mathbb F_p[X]/(X^2+1)$ with $p=17\cdot 2^{664}-1$ and
$R=2^{704}$. Each 176-byte buffer is aligned to eight bytes. The constant
coefficient precedes the coefficient of $i$, with 11 little-endian
`uint64_t` limbs each. Each input coefficient is a Montgomery residue in
$[0,2p)$. The product has Montgomery coefficients in $[0,p)$. Buffers
may have identical starts or be disjoint.

| Actual test CPU | Runner | Selected artifact | Full SHA-256 |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__23.opt.4c7826098b52f3d0.s`](cortex-a76/__23.opt.4c7826098b52f3d0.s) | `4c7826098b52f3d06052e0de17bee08d674b17cacdeeba8a7466f47baf261388` |
| Apple M4 P-core | [`apple-m4-pcore/do`](apple-m4-pcore/do) | [`__24.opt.2b962bb61d413dc9.s`](apple-m4-pcore/__24.opt.2b962bb61d413dc9.s) | `2b962bb61d413dc902446895dd2f3c4687b8cbbaea6fcdc0a1b621c1e1451eb7` |

The root [`./do`](do) selects Cortex-A76 on AArch64 Linux.
On native Apple M4 it selects P-core.

## Raspberry Pi 5

The runner requires AArch64 Linux with Advanced SIMD, a C11 compiler
with 128-bit integer support, a GNU-compatible assembler, a POSIX shell,
and `sha256sum`. Set `CC` or `CPU_FLAGS` to override the compiler or CPU flags.

```sh
CPU=1 REPS=51 CALLS=1000000 RANDOM_CASES=2000000 ./do
```

The Pi 5 and arm64 Docker validation used `-mcpu=cortex-a76` and
`-march=armv8-a`, respectively. The selected assembly passed
2,473,478 test cases in each environment. Validation uses an independent C reference and
checks exact aliases, guard words, and AAPCS64 register preservation.

The Pi 5 timings use pinned, unscaled user-mode hardware cycles from
Linux `perf_event_open`. When the counter cannot open, the runner labels
estimated cycles separately.

| CPU | Hardware cycles/call |
| --- | ---: |
| Cortex-A76 | **952.346** |

## Apple M4 P-core selection

The native runner requires Python 3, Apple Clang with `-mcpu=apple-m4`,
`otool`, `ld.lld`, and `llvm-objcopy`. It verifies the linked assembly bytes,
checks correctness, then measures hardware cycles on the P-core PMU.

```sh
REPS=51 CALLS=32768 ./do
```

The native Apple M4 suite passed 2,473,478 test cases.

| CPU | Hardware cycles/call |
| --- | ---: |
| Apple M4 P-core | **344.606** |

Set `RANDOM_CASES`, `REPS`, or `CALLS` to change the run size. Set
`FEEDBACK=1` to feed each output into the next call in place.
[PMU method](../../../../../../README.md#apple-m4-p-core-pmu-method)
