# fe2p224m2p96p1_montmul

## ABI

AAPCS64 passes the buffer pointers in `x0` (`out`), `x1` (`a`), and `x2` (`b`).

```c
void fe2p224m2p96p1_montmul(uint64_t out[4], const uint64_t a[4], const uint64_t b[4]);
```

The modulus is $p=2^{224}-2^{96}+1$ and the Montgomery radix is
$R=2^{256}$. Each coefficient uses 4 little-endian 64-bit limbs.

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
| `cortex-a76` | [`cortex-a76/do`](cortex-a76/do) | [`__8.opt.c510ce7a6d8d7825.s`](cortex-a76/__8.opt.c510ce7a6d8d7825.s) | `c510ce7a6d8d782557ae8034a14be1cbd0d81213918ce146bed1f86599ac0ad1` |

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

[`common/run_checktools.c`](common/run_checktools.c) makes 1,424 calls per mode
across all legal exact aliases and both eight-byte alignments modulo 16.
The `--memcheck` pass guards buffer boundaries and checks that every
output bit is defined. The `--ctgrind` pass marks the inputs secret to
detect secret-dependent branches and memory addresses on the paths exercised.
The result must match the canonical field reference.

## Verification and benchmarks

The fixed stack frame uses 48 bytes.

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

Standalone hardware cycle measurements on Pi 5 Cortex-A76, CPU 1, 31 samples of 200,000 calls.
Assembly SHA-256 `c510ce7a6d8d782557ae8034a14be1cbd0d81213918ce146bed1f86599ac0ad1`.

| Min hardware cycles/call | Median hardware cycles/call | p90 hardware cycles/call | Correctness cases |
| ---: | ---: | ---: | ---: |
| 68.386 | 68.433 | 68.447 | 70,984 |

<!-- END genReadme:selected-benchmark -->
