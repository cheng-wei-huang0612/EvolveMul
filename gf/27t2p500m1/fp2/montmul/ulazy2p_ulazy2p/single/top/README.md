# Standalone 505-bit Fp2 Montgomery multiplication with lazy output

The AAPCS64 entry point is `fe27t2p500m1_xp2a1_montmul_ulazy2p_ulazy2p`.
Each buffer occupies 128 bytes and holds the real coefficient followed
by the imaginary coefficient in little-endian 64-bit limbs. The buffers
are eight-byte aligned and can be disjoint or exactly aliased. Input and
output coefficients are in $[0,2p)$, with Montgomery radix $R=2^{512}$.
[Kernel contract](../README.md#abi)

| Actual test CPU | Runner | Selected archive | Full SHA-256 |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__17.opt.4c0e38f3731f34af.s`](cortex-a76/__17.opt.4c0e38f3731f34af.s) | `4c0e38f3731f34afbdcc387b2f278860722175ca73455292fbf69b4c09a8ca24` |
| Apple M4 P-core | [`apple-m4-pcore/do`](apple-m4-pcore/do) | [`__5.opt.7ab9ebf95ce962ec.s`](apple-m4-pcore/__5.opt.7ab9ebf95ce962ec.s) | `7ab9ebf95ce962ecbfa86a20f7e13ef8aefcb2d4937f8a1ade26e06f9d6cd7f5` |
| Apple M4 E-core | [`apple-m4-ecore/do`](apple-m4-ecore/do) | [`__13.opt.addf6c77f5b1b8fe.s`](apple-m4-ecore/__13.opt.addf6c77f5b1b8fe.s) | `addf6c77f5b1b8fee263f0524ca93c0b3aee2d4ca3e89ea0f8c7e9de3a5f2d54` |

## Running the package

The root [`./do`](do) selects Cortex-A76 on AArch64 Linux and P-core on
native Apple M4. Run `./apple-m4-ecore/do` for E-core. Each runner can
take an optional path to another hash-named archive with the same ABI.
The root runner also resolves bare archive filenames from the package
or the sibling `opt/` directory when the package is in a checkout.

On Raspberry Pi 5, run from the package directory.

```sh
CPU=1 RANDOM_CASES=2000000 REPS=51 CALLS=1000000 ./do
```

Linux requires Advanced SIMD, a POSIX shell, `sha256sum`, and a
GNU-compatible C11 compiler and assembler with 128-bit integer support.
The default build uses `-mcpu=cortex-a76 -O3 -std=c11 -Wall -Wextra -Werror`.
`CC` and `CPU_FLAGS` override the compiler and CPU settings.
Use `TEST_ONLY=1 CPU_FLAGS=-march=armv8-a+simd ./do` for correctness
testing in an arm64 Docker container.

On native Apple M4, run from the package directory.

```sh
taskpolicy -l 0 -t 0 env FEEDBACK=0 REPS=51 CALLS=32768 ./do
taskpolicy -c background env FEEDBACK=0 REPS=51 CALLS=65536 ./apple-m4-ecore/do
```

The M4 runners require Python 3, Apple Clang, `ld.lld`, `llvm-objcopy`,
and `otool`. They assemble the archived source for `aarch64-linux-gnu`
with `-mcpu=apple-m4`, resolve it without linker relaxation, and verify
the instruction bytes linked into the native Mach-O executables. The
native C builds use `-arch arm64 -mcpu=apple-m4 -O3 -std=c11 -Wall
-Wextra -Werror`. For correctness only, pass an archive to
`python3 -B common/m4_kernel_image.py` and select the core with `--core`.

The runners check the archive hash prefix and complete the independent C
reference suite before timing. The suite defaults to 2,000,000
deterministic random inputs plus boundary, exact-alias, ABI, and
feedback checks. `RANDOM_CASES`, `REPS`, and `CALLS` configure the run.
On Apple M4, `FEEDBACK=0` measures independent calls and `FEEDBACK=1`
measures dependent in-place calls.

## Standalone verification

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
[Paired selection results](../README.md#apple-m4-pmu-selection)
