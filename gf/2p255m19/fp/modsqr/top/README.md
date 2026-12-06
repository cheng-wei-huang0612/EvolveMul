# Standalone fe25519_sqr

This AArch64 Linux package computes `A^2 mod p` for `p = 2^255 - 19`.
Run `./do` from this directory. It prints the assembly digest, builds
and runs the correctness suite, then builds and runs the benchmark after
the suite passes. A failed build or test exits nonzero.

```c
void fe25519_sqr(uint64_t out[4], const uint64_t a[4]);
```

A is a canonical field element. The entry registers x0 and x1 carry out and a.

The caller supplies field elements in `[0, p)`. The result in `out` is also
in `[0, p)`. A field element occupies 32 bytes in four little-endian
64-bit limbs at an 8-byte-aligned address. Each input buffer and the output
buffer may be identical or disjoint. Input values come from the state at
function entry, including for an in-place call.

## Selected artifact

| Actual test CPU | Runner | Selected artifact | Full SHA-256 |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__4.opt.ded48abfdd81bc8f.s`](cortex-a76/__4.opt.ded48abfdd81bc8f.s) | `ded48abfdd81bc8ffb652d8dfe07ad4d5ea305f37e74300129fb82673d0e4fa0` |

The root [`./do`](do) selects Cortex-A76 on AArch64 Linux.

The selected artifact uses AArch64 integer and ASIMD instructions. The harness needs ASIMD for
the ABI test, a GNU-compatible C compiler and assembler, Linux
development headers, a POSIX shell, and `sha256sum`. The runner defaults
to `-mcpu=cortex-a76` and uses `-O3 -std=c11 -Wall -Wextra -Werror`.
`CC` and `CPU_FLAGS` can override the compiler and CPU flags. An explicit
assembly path can be supplied as the first argument to `do`.

## Benchmark settings

```sh
./do
CPU=1 REPS=51 CALLS=1000000 RANDOM_CASES=2000000 ./do
```

The defaults are CPU 1, 31 samples of 200,000 calls and 200,000 random
correctness inputs, plus deterministic cases. `REPS` accepts 3–101 and
`CALLS` accepts at least 1,000.

The Linux benchmark uses pinned, unscaled user-space hardware cycles via
`perf_event_open`. If opening the event fails, the runner reports the reason
and labels its ADD-calibrated cycle estimates. An invalid hardware sample
ends the run with an error.

## Current standalone verification

The selected package passed **2,001,321 correctness cases** on Pi 5
using Debian GCC 14.2.0-19, GNU Assembler 2.44, glibc 2.41 and Linux
`6.18.39+rpt-rpi-2712`. The independent reference uses radix-2^32
arithmetic. Tests cover boundary cases, aliasing, output guards and
callee-saved registers.

An arm64 Docker correctness run passed 201,321 cases with
GCC 13.3.0, GNU Assembler 2.42, glibc 2.39 and `-march=armv8-a`.

The Pi 5 benchmark used CPU 1 and 51 samples of 1,000,000 calls.
Results include call, loop and store costs.

| Run | Artifact | Min hardware cycles/call | Median hardware cycles/call | p90 hardware cycles/call | Median ns/call |
| --- | --- | ---: | ---: | ---: | ---: |
| Selected | `__4.opt.ded48abfdd81bc8f.s` | 76.461 | 76.783 | 77.000 | 32.005 |
| Empty call | | 3.000 | 3.000 | 3.000 | 1.250 |
