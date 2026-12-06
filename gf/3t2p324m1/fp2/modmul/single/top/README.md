# Standalone fe3t2p324m1_xp2a1_mul

Multiply in $\mathbb F_p[X]/(X^2+1)$ for $p=3\cdot2^{324}-1$.
Run `./do` on AArch64 Linux to test the selected assembly and then
benchmark it. A build or test failure exits nonzero.

```c
void fe3t2p324m1_xp2a1_mul(uint64_t out[12],
                          const uint64_t a[12], const uint64_t b[12]);
```

Each 96-byte buffer is aligned to eight bytes. Six little-endian limbs
hold the constant coefficient, followed by six limbs for the coefficient
of $X$. The caller provides canonical unsigned coefficients in `[0,p)`
and the result has the same range. Buffers may be disjoint or have identical
starts, including three equal pointers.

## Selected artifact

| Actual test CPU | Runner | Selected artifact | Full SHA-256 |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__15.opt.a3cf9ddc882792b7.s`](cortex-a76/__15.opt.a3cf9ddc882792b7.s) | `a3cf9ddc882792b715735ca483e64b02bf3a92dbca9912c14b616efd495cce11` |

The root [`./do`](do) selects Cortex-A76 on AArch64 Linux.

The assembly requires Advanced SIMD. Build dependencies are a GNU-compatible
C compiler and assembler, Linux development headers, a POSIX shell, and
`sha256sum`. The runner uses `-O3 -std=c11 -Wall -Wextra -Werror`
and defaults to `-mcpu=cortex-a76`. Set `CC` or `CPU_FLAGS` to override
the compiler or CPU flags. The runner also accepts an explicit assembly path.

`RANDOM_CASES` controls the deterministic random test count. `CPU`, `REPS`,
and `CALLS` control the benchmark. If the PMU event cannot be opened, the
runner reports the reason and provides an estimate calibrated against a chain
of dependent ADD instructions at one assumed cycle per ADD.

## Recorded validation and speed

An isolated copy of this package ran `./do` with its default artifact on
Pi 5 Cortex-A76 r4p1, using Debian GCC 14.2.0-19, GNU Assembler 2.44,
glibc 2.41 and Linux `6.18.39+rpt-rpi-2712`. With `RANDOM_CASES=2000000`
the suite passed 2,115,493 cases. The same bytes passed that suite in
`cesare_ce_dev:arm64` with GCC 13.3.0, GNU Assembler 2.42 and
`-march=armv8-a`. Both environments also passed a separate 104,976-case
four-way boundary sweep using the same radix-$2^{32}$ reference. The suite
checks both canonical coefficients, bitwise reduction, exact aliases, buffer
guards, callee-saved GPRs, and the low 64 bits of `v8` through `v15`.

The recorded Pi run used CPU 1 with the performance governor, 51 samples
of 1,000,000 calls, 20,000 warm-up calls per target and 256 deterministic
operand sets. Counters came from the pinned, unscaled user-mode Linux
`perf_event_open` CPU-cycle event. The reported cycles include the call,
loop, argument traversal, stores and wrapper. The empty function uses the
same call site. To repeat the selected measurement, run the following in
this directory.

```sh
CPU=1 REPS=51 CALLS=1000000 RANDOM_CASES=2000000 ./do
```

| Target | Min cycles/call | Median cycles/call | p90 cycles/call | Median ns/call |
| --- | ---: | ---: | ---: | ---: |
| Baseline `__0`, before | 537.378 | 538.564 | 539.352 | 224.512 |
| `__15` schedule `d76a477b9252911b`, before | 392.105 | 393.482 | 394.158 | 164.028 |
| Selected `__15` schedule `a3cf9ddc882792b7` | 371.838 | **372.256** | 372.536 | 155.170 |
| `__15` schedule `d76a477b9252911b`, after | 391.483 | 393.390 | 394.279 | 163.978 |
| Baseline `__0`, after | 537.751 | 538.607 | 539.028 | 224.520 |
| Empty call with selected artifact | 3.250 | 3.290 | 3.354 | 1.373 |

Compared with the mean of the two baseline medians, the selected code
uses 30.88% fewer cycles per call. The run lasted from 16:10:40 to
16:12:53 UTC on 2026-11-20. Temperature moved from 55.4 to 58.7 °C,
with a throttle indicator of `0x0` at both ends.
