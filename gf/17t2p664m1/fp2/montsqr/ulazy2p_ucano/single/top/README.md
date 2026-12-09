# Standalone 669-bit Fp2 Montgomery square with canonical output

The AAPCS64 entry point is `fe17t2p664m1_xp2a1_montsqr_ulazy2p_ucano`.
Its input and output buffers each contain 22 little-endian 64-bit limbs,
with the real coefficient first. Buffers are eight-byte aligned and may
be disjoint or exactly aliased. Input coefficients are in $[0,2p)$ and
output coefficients are in $[0,p)$, with Montgomery radix $R=2^{704}$.
[Kernel contract](../README.md#abi)

| Actual test CPU | Runner | Selected archive | Full SHA-256 |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__7.opt.a8d4cde348230330.s`](cortex-a76/__7.opt.a8d4cde348230330.s) | `a8d4cde348230330eff568deb73c3243822b2845d9d302486b2fb8eaebe721fd` |
| Apple M4 P-core | [`apple-m4-pcore/do`](apple-m4-pcore/do) | [`__15.opt.9fe437b580f43407.s`](apple-m4-pcore/__15.opt.9fe437b580f43407.s) | `9fe437b580f43407e8472e10326dba03eaf93fe790941c38ae0a2e2bb5735215` |
| Apple M4 E-core | [`apple-m4-ecore/do`](apple-m4-ecore/do) | [`__10.opt.b1587aeb6f789e3f.s`](apple-m4-ecore/__10.opt.b1587aeb6f789e3f.s) | `b1587aeb6f789e3f712de5487e8f4dd75c693c4cf06804f838e0d7efac079c95` |

## Running the package

The root [`./do`](do) dispatches to Cortex-A76 on AArch64 Linux and to
P-core on native Apple M4. Use `./apple-m4-ecore/do` for E-core. Each
runner accepts an optional path to a hash-named archive with the same ABI.
An explicit path can be relative to the calling directory. With the
package in a checkout, the root runner can also resolve a bare archive
filename from the target directories or the sibling `opt/`.

On Raspberry Pi 5, run from the package directory.

```sh
CPU=1 REPS=51 CALLS=1000000 ./do
```

The Linux runner requires AArch64 Linux with Advanced SIMD, a POSIX shell,
`sha256sum`, a GNU-compatible assembler and a C11 compiler with 128-bit
integer support. The verification used GCC 14.2.0 and GNU Assembler 2.44,
with `-mcpu=cortex-a76 -O3 -std=c11 -Wall -Wextra -Werror`. `CC` and
`CPU_FLAGS` can override the compiler and CPU flags.

On native Apple M4, run from the package directory.

```sh
taskpolicy -l 0 -t 0 env FEEDBACK=0 REPS=51 CALLS=32768 ./do
taskpolicy -c background env FEEDBACK=0 REPS=51 CALLS=65536 ./apple-m4-ecore/do
```

The Apple runners use Python 3, Apple Clang, `ld.lld`, `llvm-objcopy`, and
`otool`. They assemble the archived source for `aarch64-linux-gnu` with
`-mcpu=apple-m4` and verify the resolved bytes in the native Mach-O
executables. The macOS 27.0.1 verification used Apple Clang 21.0.0 and
LLD 21.1.1. The native C builds use `-arch arm64 -mcpu=apple-m4 -O3
-std=c11 -Wall -Wextra -Werror`.

The runners verify the archive hash prefix and complete correctness before
timing. The suite uses an independent C reference, with 2,000,000
deterministic random inputs by default plus boundary, exact-alias,
guard-word, and callee-saved register checks. `RANDOM_CASES`, `REPS`, and
`CALLS` configure the run. On Apple M4, `FEEDBACK=1` measures a dependent
in-place chain. The default `FEEDBACK=0` measures independent calls.

## Standalone verification

The exact selected archives passed from copies of `top/` outside the
repository on 2026-12-08. Each median uses 51 samples over 256
deterministic inputs with independent calls. The measured scope includes
the kernel, call, and loop.

| Actual CPU | Correctness cases | Calls per sample | Median hardware cycles/call |
| --- | ---: | ---: | ---: |
| Pi 5 Cortex-A76 | 2,001,461 | 1,000,000 | 616.097 |
| Apple M4 P-core | 2,001,461 | 32,768 | 198.813 |
| Apple M4 E-core | 2,001,461 | 65,536 | 373.757 |

The first P-core run measured 198.632 cycles/call and filtered out 95
cross-core intervals and two retired-instruction outliers. The repeated
run used `caffeinate -i` and accepted 51 samples with zero rejected
intervals.

Pi 5 uses pinned, unscaled user-mode CPU cycles from `perf_event_open`.
When the hardware counter cannot open, the fallback estimates cycles
using the time per dependent integer ADD and the assumption of one cycle
per ADD. The fallback reports the reason, elapsed time, and estimated
cycles separately. Apple M4 uses the requested core's hardware cycles
from `thread_selfcounts` after warmup and filters on residency and retired
instructions.

The P-core selection scored 198.808 cycles/call in the paired
comparison against the frozen SQIsign control. [Selection evidence](../README.md#apple-m4-p-core-phase-schedule-15-9fe437b5-2026-12-08)
