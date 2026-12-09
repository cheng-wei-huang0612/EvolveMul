# Standalone 669-bit Fp2 Montgomery multiplication with lazy output

The AAPCS64 entry point is `fe17t2p664m1_xp2a1_montmul_ulazy2p_ulazy2p`.
Each buffer occupies 176 bytes and holds the real coefficient followed
by the imaginary coefficient in little-endian 64-bit limbs. The buffers
are eight-byte aligned and can be disjoint or exactly aliased. Input and
output coefficients are in $[0,2p)$, with Montgomery radix $R=2^{704}$.
[Kernel contract](../README.md#abi)

| Actual test CPU | Runner | Selected archive | Full SHA-256 |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__22.opt.7ac7caca517702b1.s`](cortex-a76/__22.opt.7ac7caca517702b1.s) | `7ac7caca517702b1dd4672107584df74cef3d1df8fedeab175dc39de6fdfc7c4` |
| Apple M4 P-core | [`apple-m4-pcore/do`](apple-m4-pcore/do) | [`__21.opt.b890d093a7fb24bc.s`](apple-m4-pcore/__21.opt.b890d093a7fb24bc.s) | `b890d093a7fb24bc6c2f61b4d01e7910078b5a57922aa114099c3c15ae6274e5` |
| Apple M4 E-core | [`apple-m4-ecore/do`](apple-m4-ecore/do) | [`__16.opt.ee90978b0fe33ed4.s`](apple-m4-ecore/__16.opt.ee90978b0fe33ed4.s) | `ee90978b0fe33ed49986f46993f1a9d42e418fa0eedcffeff8174a460a74e8e7` |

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
| Pi 5 Cortex-A76 | 2,473,990 | 1,000,000 | 837.365 |
| Apple M4 P-core | 2,473,990 | 32,768 | 322.033 |
| Apple M4 E-core | 2,473,990 | 65,536 | 535.391 |

Each median uses 51 samples and includes the call and loop. Pi 5 uses
pinned, unscaled user-mode CPU cycles from `perf_event_open`. If the
hardware counter cannot open, the benchmark labels the reason, elapsed
time, and dependent-ADD estimates separately. Apple M4 uses 256
deterministic pairs of independent inputs and the requested core's
hardware cycles from `thread_selfcounts` with residency and
retired-instruction filters.
[Paired selection results](../README.md#apple-m4-pmu-selection)
