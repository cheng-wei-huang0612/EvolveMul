# Standalone fe17t2p664m1_madd

Run `./do` on AArch64 Linux with Advanced SIMD, a GCC-compatible compiler,
GNU assembler and `sha256sum`. The runner prints the artifact digest
and runs the correctness suite before timing. An optional argument
selects a different assembly file that exports the same symbol.

The modulus is $p=17\cdot2^{664}-1$. Each coefficient occupies 11
little-endian `uint64_t` limbs and uses the ordinary representative in
$[0,p)$. Buffers are 88 bytes and eight-byte aligned. Any two buffers
can have identical addresses or be disjoint.
The third input is a field addend included in the same modular result.
The public declaration is in `common/field.h`.

| Actual test CPU | Runner | Selected artifact | Full SHA-256 |
| --- | --- | --- | --- |
| Pi 5 Cortex-A76 | [`cortex-a76/do`](cortex-a76/do) | [`__0.opt.dd784436c193da19.s`](cortex-a76/__0.opt.dd784436c193da19.s) | `dd784436c193da1995616dc9066ddf4273dffcb17afc07c3e438dd1112655b8a` |

The root [`./do`](do) selects Cortex-A76 on AArch64 Linux.

## Validation and performance

Both builds used `-O3 -std=c11 -Wall -Wextra -Werror`.

| Environment | Compiler and assembler | ISA flags | Calls passed |
| --- | --- | --- | ---: |
| Raspberry Pi 5 | Debian GCC 14.2.0-19, GNU Assembler 2.44 | `-mcpu=cortex-a76` | 2,469,607 |
| arm64 Docker | Ubuntu GCC 13.3.0, GNU Assembler 2.42 | `-march=armv8-a` | 2,469,607 |

The reference uses `__uint128_t` schoolbook arithmetic and bitwise
remainders.
The suite includes two million deterministic random inputs, modulus and
fold boundaries, single-bit operands, carry-heavy inputs, exact aliases,
guards and AAPCS64 callee-saved GPR and D-register checks.

```sh
CPU=1 REPS=51 CALLS=1000000 RANDOM_CASES=2000000 ./do
```

The Pi 5 timings use pinned, unscaled user-mode hardware cycles from
Linux `perf_event_open`. When the counter cannot open, the runner labels
estimated cycles separately.

The benchmark used CPU 1, with 20,000 warm-up calls and 51 samples of
one million calls over 256 deterministic operand sets. The measurements
include the function call and benchmark loop overhead.

| CPU | Hardware cycles/call |
| --- | ---: |
| Cortex-A76 | **578.605** |
