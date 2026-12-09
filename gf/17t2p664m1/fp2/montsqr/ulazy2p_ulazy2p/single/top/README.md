# Standalone 669-bit Fp2 Montgomery square with lazy output

The AAPCS64 entry point is `fe17t2p664m1_xp2a1_montsqr_ulazy2p_ulazy2p`.
Its input and output buffers each contain 22 little-endian 64-bit limbs,
with the real coefficient first. Buffers are eight-byte aligned and may
be disjoint or exactly aliased. Input coefficients are in $[0,2p)$ and
output coefficients are in $[0,2p)$, with Montgomery radix $R=2^{704}$.
[Kernel contract](../README.md#abi)

| Actual test CPU | Runner | Selected archive | Full SHA-256 |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__6.opt.4a753eb353a88c9c.s`](cortex-a76/__6.opt.4a753eb353a88c9c.s) | `4a753eb353a88c9c99846417792d9a69880b8b53e9b4a47e8e26ca83321ae720` |
| Apple M4 P-core | [`apple-m4-pcore/do`](apple-m4-pcore/do) | [`__18.opt.65c54e05f2793cdb.s`](apple-m4-pcore/__18.opt.65c54e05f2793cdb.s) | `65c54e05f2793cdbe921ab98a43462b95dcb3c38cf9c291c72d65f03d6567dd0` |
| Apple M4 E-core | [`apple-m4-ecore/do`](apple-m4-ecore/do) | [`__17.opt.4e1dffd4f4e11cad.s`](apple-m4-ecore/__17.opt.4e1dffd4f4e11cad.s) | `4e1dffd4f4e11cad714199363216a2b663a05247d0b27256664554da520ae0d0` |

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

An arm64 Docker correctness-only run can use
`TEST_ONLY=1 CPU_FLAGS=-march=armv8-a+simd ./do`.
On native Apple M4, the shared image loader can also check the Pi 5
archive with `python3 -B common/m4_kernel_image.py cortex-a76/__6.opt.4a753eb353a88c9c.s`.

## Standalone verification

The exact selected archives passed from copies of `top/` outside the
repository on 2026-12-08. Each median uses 51 samples over 256
deterministic inputs with independent calls. The measured scope includes
the kernel, call, and loop.

| Actual CPU | Correctness cases | Calls per sample | Median hardware cycles/call |
| --- | ---: | ---: | ---: |
| Pi 5 Cortex-A76 | 2,001,973 | 1,000,000 | 580.791 |
| Apple M4 P-core | 2,001,973 | 32,768 | 191.713 |
| Apple M4 E-core | 2,001,973 | 65,536 | 350.294 |

Pi 5 uses pinned, unscaled user-mode CPU cycles from `perf_event_open`.
When the hardware counter cannot open, the fallback estimates cycles
using the time per dependent integer ADD and the assumption of one cycle
per ADD. The fallback reports the reason, elapsed time, and estimated
cycles separately. Apple M4 uses the requested core's hardware cycles
from `thread_selfcounts` after warmup and filters on residency and retired
instructions.

The P-core selection scored 190.937 cycles/call in the paired
comparison against the frozen SQIsign control. [Selection evidence](../README.md#apple-m4-p-core-stream-scheduling-18-65c54e05-2026-12-08)
