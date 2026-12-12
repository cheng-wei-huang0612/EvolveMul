# fe25519_montmul

## ABI

AAPCS64 passes the buffer pointers in `x0` (`out`), `x1` (`a`), and `x2` (`b`).

```c
void fe25519_montmul(uint64_t out[4], const uint64_t a[4], const uint64_t b[4]);
```

The modulus is $p=2^{255}-19$ and the Montgomery radix is
$R=2^{256}$. Each coefficient uses 4 little-endian 64-bit limbs.
The Montgomery representation of one is $R \bmod p=38$.

### Preconditions

- Each buffer is 32 bytes and aligned to at least eight bytes.
  Inputs are readable and the output is writable. Each pair of buffers has
  identical start addresses or is disjoint.
- Each input coefficient is a canonical Montgomery residue in $[0,p)$.

### Postconditions

- The output is congruent to $ABR^{-1}$ modulo $p$ and every output
  coefficient is in $[0,p)$. Exact aliases use the input values at entry.
- The function writes the whole output. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Selected assembly

| Architecture | Runner | Selected assembly | Full SHA-256 |
| --- | --- | --- | --- |
| `cortex-a76` | [`cortex-a76/do`](cortex-a76/do) | [`__3.opt.ea3ae6ef94f19dc6.s`](cortex-a76/__3.opt.ea3ae6ef94f19dc6.s) | `ea3ae6ef94f19dc64721fbd902891000cd45c38059591c707758b7f6816cb807` |

## Run

Copy this package and run [`./do`](do) on an AArch64 Linux host with a
GNU-compatible C compiler and assembler, Linux headers, and `sha256sum`.
The default flags are `-O3 -std=c11 -Wall -Wextra -Werror -mcpu=cortex-a76`.
Run `./do --help` for the artifact and environment options, or
`TEST_ONLY=1 ./do` to skip native timing.

When Valgrind and `valgrind/memcheck.h` are available, `./do` runs both
Valgrind checks before the native tests. Otherwise it reports `SKIP` and
continues natively. The following commands require Valgrind and skip the
native tests and benchmark. Each accepts an optional hash-named assembly
file with the same ABI. Relative paths start in this directory.

```sh
./do --checktools
./do --memcheck
./do --ctgrind
```

## Verification and benchmarks

The AArch64 kernel uses Advanced SIMD and a fixed 64-byte stack frame.
The Pi 5 run used Cortex-A76 r4p1,
GCC 14.2.0 and GNU Binutils 2.44 on AArch64 Linux 6.18.39+rpt-rpi-2712.

The reference multiplies in radix $2^{32}$, takes ordinary remainders and
computes $R^{-1}$ by modular halving. The default suite includes 65,536
deterministic random inputs and directed cases. It checks canonical
outputs, exact aliases, buffer guards, input preservation and the
AAPCS64 nonvolatile registers X19–X29 and D8–D15.

On Pi 5, the benchmark pins the thread to CPU 1. It uses a pinned,
unscaled user-mode `PERF_COUNT_HW_CPU_CYCLES` event via `perf_event_open`.
After 20,000 warm-up calls, it measures 31 samples of 200,000 calls
over 256 deterministic operand sets with disjoint output and input
buffers. The cycle counts include call, loop and writeback costs.
The empty call is measured separately without subtraction.

### Valgrind checks

[`common/run_checktools.c`](common/run_checktools.c) makes 1,424 calls per mode
using boundary values and deterministic random inputs.
It tests all five ways the two inputs and output can share buffers.
Each distinct buffer starts at offset 0 or 8 modulo 16. Both modes test all
combinations of these offsets, guard buffer boundaries, verify that input-only
buffers are unchanged and compare the full result.
The reference uses double-and-add multiplication and applies $R^{-1}$
modulo $p$ to obtain the canonical Montgomery result.

- `--memcheck` checks that every output bit is defined. A disjoint output
  starts undefined. An in-place output retains its input value.
- `--ctgrind` marks both Montgomery inputs as secret during the assembly
  call. Memcheck flags secret-dependent branches and memory addresses on
  the paths exercised.

`--checktools` runs both modes. Valgrind errors return exit status 99.

<!-- BEGIN genReadme:selected-benchmark -->

### Latest package benchmark

Standalone hardware cycle measurements on Pi 5 Cortex-A76, CPU 1, 31 samples of 200,000 calls.
Assembly SHA-256 `ea3ae6ef94f19dc64721fbd902891000cd45c38059591c707758b7f6816cb807`.

| Min hardware cycles/call | Median hardware cycles/call | p90 hardware cycles/call | Correctness cases |
| ---: | ---: | ---: | ---: |
| 82.352 | 82.434 | 82.481 | 71,015 |

<!-- END genReadme:selected-benchmark -->
