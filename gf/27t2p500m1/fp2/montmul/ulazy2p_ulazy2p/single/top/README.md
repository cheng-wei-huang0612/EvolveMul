# Standalone Fp2 Montgomery multiplication

The [kernel contract](../README.md) describes the AAPCS64 entry point,
the 128-byte coefficient-pair layout and the input and output
range of `[0, 2p)`.

| Actual test CPU | Runner | Selected artifact | Full SHA-256 |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__17.opt.4c0e38f3731f34af.s`](cortex-a76/__17.opt.4c0e38f3731f34af.s) | `4c0e38f3731f34afbdcc387b2f278860722175ca73455292fbf69b4c09a8ca24` |

The root [`./do`](do) selects Cortex-A76 on AArch64 Linux.
On native Apple M4, `./do` runs the existing
correctness check against the Cortex-A76 archive.

Run `./do` inside this directory. It uses the archive above by default.
An optional argument selects another hash-named archive with the same ABI.

- **Pi 5** uses an AArch64 GNU-compatible compiler, assembler, POSIX shell
  and `sha256sum`. The runner defaults to `-mcpu=cortex-a76`. It builds
  and runs `common/test.c` before building and running `cortex-a76/speed.c`. A build or
  correctness failure exits nonzero. `CPU`, `REPS` and `CALLS` default to
  1, 51 and 1,000,000. It reports pinned, unscaled user hardware cycles per
  call via `perf_event_open`. When the counter is unavailable, the
  reported ADD-calibrated cycle estimate uses one dependent ADD per
  cycle and includes the elapsed ns/call and ADD ns/op.
- **arm64 Docker** can run the same correctness suite with
  `TEST_ONLY=1 CPU_FLAGS=-march=armv8-a+simd ./do`.
- **Apple M4** runs the native correctness suite through the shared
  ELF-to-Mach-O loader. The loader needs Python 3, Apple Clang with
  `-mcpu=apple-m4`, `ld.lld`, `llvm-objcopy` and `otool`. It verifies
  the exact linked instruction bytes. The suite verifies P-core residency
  for each correctness block and replays that block with the same inputs
  if the thread migrates.

Each platform uses 2,000,000 deterministic random inputs by default
(`RANDOM_CASES`), plus edge, alias, register and feedback exercises.
The package uses temporary build directories.

The selected archive passed 2,281,126 correctness cases per environment.
The isolated and matched Pi 5 medians were 476.299 and 476.180 hardware
cycles/call, respectively. Pi 5 Valgrind 3.24.0 Memcheck ran the same
suite and reported zero errors.

[Archived assembly cycle counts](../README.md#archived-assembly-cycle-counts)
