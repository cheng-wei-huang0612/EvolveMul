# Selected Fp2 Montgomery square for the 669-bit field

| Actual test CPU | Runner | Selected artifact | Full SHA-256 |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__7.opt.a8d4cde348230330.s`](cortex-a76/__7.opt.a8d4cde348230330.s) | `a8d4cde348230330eff568deb73c3243822b2845d9d302486b2fb8eaebe721fd` |
| Apple M4 P-core | [`apple-m4-pcore/do`](apple-m4-pcore/do) | [`__13.opt.c0c2602b2a1b4f2f.s`](apple-m4-pcore/__13.opt.c0c2602b2a1b4f2f.s) | `c0c2602b2a1b4f2faecf779c1428b6d4e37fb3317c4693f4e6f5573c7d710fe9` |

The root [`./do`](do) selects Cortex-A76 on AArch64 Linux.
On native Apple M4 it selects P-core. Pass an assembly path to use another
artifact with the same entry point.

The AAPCS64 symbol is `fe17t2p664m1_xp2a1_montsqr_ulazy2p_ucano`.
It takes `out` in `x0` and `a` in `x1` and returns `void`.
Each eight-byte-aligned buffer has eleven little-endian 64-bit limbs per
coefficient, the real coefficient first. Buffers may be disjoint or
identical. Each input coefficient is in $[0,2p)$ and each output coefficient
is in $[0,p)$, with Montgomery radix $R=2^{704}$.

## Raspberry Pi 5

The runner requires AArch64 Linux with Advanced SIMD, a C11 compiler
with 128-bit integer support, a GNU-compatible assembler, a POSIX shell,
and `sha256sum`. Set `CC` or `CPU_FLAGS` to override the compiler or CPU flags.

```sh
CPU=1 REPS=51 CALLS=1000000 RANDOM_CASES=2000000 ./do
```

The Pi 5 and arm64 Docker validation used `-mcpu=cortex-a76` and
`-march=armv8-a`, respectively. The selected assembly passed
2,001,461 test cases in each environment. Validation uses an independent C reference and
checks exact aliases, guard words, and AAPCS64 register preservation.

The Pi 5 timings use pinned, unscaled user-mode hardware cycles from
Linux `perf_event_open`. When the counter cannot open, the runner labels
estimated cycles separately.

| CPU | Hardware cycles/call |
| --- | ---: |
| Cortex-A76 | **616.023** |

## Apple M4 P-core selection

The native runner requires Python 3, Apple Clang with `-mcpu=apple-m4`,
`otool`, `ld.lld`, and `llvm-objcopy`. It verifies the linked assembly bytes,
checks correctness, then measures hardware cycles on the P-core PMU.

```sh
REPS=51 CALLS=32768 ./do
```

The native Apple M4 suite passed 2,001,461 test cases.

| CPU | Hardware cycles/call |
| --- | ---: |
| Apple M4 P-core | **208.864** |

Set `RANDOM_CASES`, `REPS`, or `CALLS` to change the run size. Set
`FEEDBACK=1` to feed each output into the next call in place.
[PMU method](../../../../../../README.md#apple-m4-p-core-pmu-method)
