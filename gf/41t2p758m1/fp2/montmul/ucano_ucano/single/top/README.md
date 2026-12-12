# fe41t2p758m1_xp2a1_montmul

## ABI

AAPCS64 passes the buffer pointers in `x0` (`out`), `x1` (`a`), and `x2` (`b`).

```c
void fe41t2p758m1_xp2a1_montmul(uint64_t out[24], const uint64_t a[24], const uint64_t b[24]);
```

The modulus is $p=41\cdot 2^{758}-1$ and the Montgomery radix is
$R=2^{768}$. Each coefficient uses 12 little-endian 64-bit limbs. Fp2 elements store the real coefficient followed by the coefficient of $i$, where $i^2=-1$.

### Preconditions

- Each buffer is 192 bytes and aligned to at least eight bytes.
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
| `cortex-a76` | [`cortex-a76/do`](cortex-a76/do) | [`__6.opt.0e3f9e7dea2ecc33.s`](cortex-a76/__6.opt.0e3f9e7dea2ecc33.s) | `0e3f9e7dea2ecc33c6bbe939a6d485e9b331554f0c6ad314e363b5e71aa3e98e` |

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
Both the real and imaginary coefficients must match the reference.

## Verification and benchmarks

The fixed stack frame uses 1760 bytes.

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
Assembly SHA-256 `0e3f9e7dea2ecc33c6bbe939a6d485e9b331554f0c6ad314e363b5e71aa3e98e`.

| Min hardware cycles/call | Median hardware cycles/call | p90 hardware cycles/call | Correctness cases |
| ---: | ---: | ---: | ---: |
| 1,250.251 | 1,251.134 | 1,251.670 | 78,400 |

<!-- END genReadme:selected-benchmark -->
