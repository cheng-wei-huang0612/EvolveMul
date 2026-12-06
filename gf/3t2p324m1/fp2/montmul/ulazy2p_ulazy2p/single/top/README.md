# Standalone Fp2 Montgomery multiplication

The [kernel contract](../README.md) describes the AAPCS64 entry point,
the 96-byte coefficient-pair layout and the input and output
range of `[0, 2p)`.

## Selected artifact

| Actual test CPU | Runner | Selected artifact | Full SHA-256 |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__18.opt.a19c46c0f8923679.s`](cortex-a76/__18.opt.a19c46c0f8923679.s) | `a19c46c0f8923679b61cf493c9fd212a05d4ba80c18e5ab6242920cef97ed379` |

## Run

On AArch64 Linux, run `./do` in this directory. It builds and runs the
correctness suite before timing the selected assembly. It requires Advanced
SIMD, a GNU-compatible C compiler and assembler, Linux development headers,
a POSIX shell, and `sha256sum`. The default target is `-mcpu=cortex-a76`.

`CC` and `CPU_FLAGS` override build settings. `CPU`, `RANDOM_CASES`, `REPS`
and `CALLS` control the validation and benchmark. An optional assembly path
selects an artifact with the same symbol and arithmetic contract.

```sh
CPU=1 RANDOM_CASES=2000000 REPS=51 CALLS=1000000 ./do
```

For correctness only on arm64 Linux, use `TEST_ONLY=1`. The same test runs
in an arm64 Docker container with an AArch64 compiler and toolchain.

```sh
TEST_ONLY=1 CPU_FLAGS=-march=armv8-a+simd ./do
```

On native Apple M4, `./do` tests the selected Cortex-A76 artifact. It needs
Python 3, Apple Clang with `-mcpu=apple-m4`, `ld.lld`, `llvm-objcopy` and
`otool`. The loader verifies the linked instructions and checks P-core
residency during correctness testing.

## Measurements

Pi 5 Cortex-A76 measured **223.548 hardware cycles/call** over 51 samples of
1,000,000 calls each on CPU 1. The benchmark uses unscaled user-mode cycles
from Linux `perf_event_open` and includes call and loop overhead. When the
counter cannot be opened, the runner labels its ADD-based estimates separately.

The Pi 5 build passed 2,128,668 cases with GCC 14.2.0 and GNU Assembler 2.44.

Arm64 Docker and native Apple M4 each passed 2,128,668 cases.
The native M4 run checks correctness only.
