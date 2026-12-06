# Standalone Fp2 batch4 Montgomery multiplication

The modulus is $p=17\cdot2^{664}-1$, the Montgomery radix is $R=2^{704}$, and
the extension uses $X^2+1$. Each call computes four independent products
$ABR^{-1}$. Each input coefficient is in $[0,2p)$ and each output coefficient
is in $[0,p)$. Each eight-byte-aligned buffer holds four consecutive Fp2
elements, 704 bytes in total. Each element stores the real coefficient first,
with eleven little-endian 64-bit words per coefficient. Buffers may be disjoint
or share the same start. The AAPCS64 entry is
`fe17t2p664m1_xp2a1_montmul4_ulazy2p_ucano`.

| Actual test CPU | Runner | Selected artifact | Full SHA-256 |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__15.opt.8b71fb5edbbaab6f.s`](cortex-a76/__15.opt.8b71fb5edbbaab6f.s) | `8b71fb5edbbaab6fa145b3876701e85e10aa79755b001c478b2127143997b95d` |
| Apple M4 P-core | [`apple-m4-pcore/do`](apple-m4-pcore/do) | [`__14.opt.07029129cce5de93.s`](apple-m4-pcore/__14.opt.07029129cce5de93.s) | `07029129cce5de939513d4a536d5087c3a3be9860df7b90a678afe1022a9fab0` |

The root [`./do`](do) selects Cortex-A76 on AArch64 Linux.
On native Apple M4 it selects P-core. Pass an assembly path to use another
artifact with the same entry point.

## Raspberry Pi 5

The runner requires AArch64 Linux with Advanced SIMD, a C11 compiler
with 128-bit integer support, a GNU-compatible assembler, a POSIX shell,
and `sha256sum`. Set `CC` or `CPU_FLAGS` to override the compiler or CPU flags.

```sh
CPU=1 REPS=51 CALLS=1000000 RANDOM_CASES=500000 ./do
```

The Pi 5 and arm64 Docker validation used `-mcpu=cortex-a76` and
`-march=armv8-a`, respectively. The selected assembly passed
621,777 batches in each environment. Validation uses an independent C reference and
checks exact aliases, guard words, and AAPCS64 register preservation.

The Pi 5 timings use pinned, unscaled user-mode hardware cycles from
Linux `perf_event_open`. When the counter cannot open, the runner labels
estimated cycles separately.

| CPU | Hardware cycles/batch |
| --- | ---: |
| Cortex-A76 | **3723.656** |

## Apple M4 P-core selection

The native runner requires Python 3, Apple Clang with `-mcpu=apple-m4`,
`otool`, `ld.lld`, and `llvm-objcopy`. It verifies the linked assembly bytes,
checks correctness, then measures hardware cycles on the P-core PMU.

```sh
REPS=51 CALLS=16384 ./do
```

The native Apple M4 suite passed 621,777 batches.

| CPU | Hardware cycles/batch |
| --- | ---: |
| Apple M4 P-core | **1493.837** |

Set `RANDOM_CASES`, `REPS`, or `CALLS` to change the run size. Set
`FEEDBACK=1` to feed each output into the next call in place.
[PMU method](../../../../../../README.md#apple-m4-p-core-pmu-method)
