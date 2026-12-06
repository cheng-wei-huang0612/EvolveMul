# Standalone fe27t2p500m1_mul_u64

The modulus is $p=27\cdot2^{500}-1$. Each coefficient occupies 8
little-endian `uint64_t` limbs and uses the ordinary representative in
$[0,p)$. Buffers are 64 bytes and eight-byte aligned. Any two buffers
can have identical addresses or be disjoint.
The second input is a full unsigned 64-bit word.
The public declaration is in `common/field.h`.

## Selected artifact

| Actual test CPU | Runner | Selected artifact | Full SHA-256 |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__0.opt.6ef0e0c8ae124191.s`](cortex-a76/__0.opt.6ef0e0c8ae124191.s) | `6ef0e0c8ae124191293d58393c8c153ed7b6bbee9fb82773589eb165cad31e78` |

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

On arm64 Linux without a Cortex-A76, set `CPU_FLAGS=-march=armv8-a`
for the Docker build.

## Measurements

Pi 5 Cortex-A76 measured **99.836 hardware cycles/call** over 51 samples of
1,000,000 calls each on CPU 1. The benchmark uses unscaled user-mode cycles
from Linux `perf_event_open` and includes call and loop overhead. When the
counter cannot be opened, the runner labels its ADD-based estimates separately.

The Pi 5 build passed 2,044,474 cases with GCC 14.2.0 and GNU Assembler 2.44.

Arm64 Docker passed 2,044,474 cases with GCC 13.3.0, GNU Assembler
2.42 and `-march=armv8-a`.
