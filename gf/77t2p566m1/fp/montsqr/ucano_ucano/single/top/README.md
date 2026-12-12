# fe77t2p566m1_montsqr

## ABI

AAPCS64 passes the buffer pointers in `x0` (`out`), `x1` (`a`).

```c
void fe77t2p566m1_montsqr(uint64_t out[9], const uint64_t a[9]);
```

The modulus is $p=77\cdot 2^{566}-1$ and the Montgomery radix is
$R=2^{576}$. Each coefficient uses 9 little-endian 64-bit limbs.

### Preconditions

- Each buffer is 72 bytes and aligned to at least eight bytes.
  Inputs are readable and the output is writable. Each pair of buffers has
  identical start addresses or is disjoint.
- Each input coefficient is a canonical Montgomery residue in $[0,p)$.

### Postconditions

- The output is congruent to $A^2R^{-1}$ modulo $p$ and every output
  coefficient is in $[0,p)$. Exact aliases use the input values at entry.
- The function writes the whole output. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Selected assembly

| Architecture | Runner | Selected assembly | Full SHA-256 |
| --- | --- | --- | --- |
| `cortex-a76` | [`cortex-a76/do`](cortex-a76/do) | [`__6.opt.1157ee43b54808d6.s`](cortex-a76/__6.opt.1157ee43b54808d6.s) | `1157ee43b54808d66acc8202d864b983f9ca272d31378e40e697dd1bd038b2b5` |

## Run

Copy this package and run [`./do`](do) on an AArch64 Linux host with a
GNU-compatible C compiler and assembler, Linux headers, and `sha256sum`.
The default flags are `-O3 -std=c11 -mcpu=cortex-a76`. Run `./do --help`
for the artifact and environment options, or `TEST_ONLY=1 ./do` to skip
native timing.

### Valgrind checks

On AArch64 Linux, `./do` runs both checks before native tests when Valgrind
and `valgrind/memcheck.h` are available. Otherwise it reports `SKIP` and
continues natively. To require the checks and skip timing, use
`./do --checktools [assembly-file]` or run one mode with `./do --memcheck`
or `./do --ctgrind`. See `./do --help` for archive requirements.

[`common/run_checktools.c`](common/run_checktools.c) makes 144 calls per mode
across all legal exact aliases and both eight-byte alignments modulo 16.
The `--memcheck` pass guards buffer boundaries and checks that every
output bit is defined. The `--ctgrind` pass marks the inputs secret to
detect secret-dependent branches and memory addresses on the paths exercised.
The result must match the canonical field reference.

## Verification and benchmarks

The fixed stack frame uses 192 bytes.

An independent radix-2^32 schoolbook and ordinary remainder oracle
applies the modular inverse of the Montgomery radix. Directed and
deterministic random cases check canonical outputs, exact aliases,
buffer guards, and input preservation. The ABI check covers X19–X29
and D8–D15.

The benchmark reports pinned, unscaled Linux user-mode hardware cycles
for complete calls with disjoint input and output buffers. The default
is 31 samples of 200,000 calls over 256 deterministic operand sets.
The empty call measurement is reported separately.

<!-- BEGIN genReadme:selected-benchmark -->

### Latest package benchmark

Standalone hardware cycle measurements on Pi 5 Cortex-A76, CPU 1, 31 samples of 32,768 calls.
Assembly SHA-256 `1157ee43b54808d66acc8202d864b983f9ca272d31378e40e697dd1bd038b2b5`.

| Min hardware cycles/call | Median hardware cycles/call | p90 hardware cycles/call | Correctness cases |
| ---: | ---: | ---: | ---: |
| 181.355 | 181.360 | 181.372 | 67,192 |

<!-- END genReadme:selected-benchmark -->
