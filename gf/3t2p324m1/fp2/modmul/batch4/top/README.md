# Standalone fe3t2p324m1_xp2a1_mul4

## ABI

Registers `x0` (`out`), `x1` (`a`), `x2` (`b`) carry the arguments in order under
AAPCS64. All arguments are buffer pointers.

```c
void fe3t2p324m1_xp2a1_mul4(
    uint64_t out[48],
    const uint64_t a[48],
    const uint64_t b[48]);
```

Work in $\mathbb F_p[i]$ with $p=3\cdot 2^{324} - 1$ and $i^2=-1$. An Fp2 element stores
the real coefficient followed by the coefficient of $i$, with 6 little-endian 64-bit
limbs each.

### Preconditions

- Each pointer covers 384 valid bytes, readable for input and writable for output, with
  eight-byte alignment. Buffer pairs may have identical start addresses or be disjoint.
- Each buffer contains four consecutive Fp2 elements of 96 bytes each.
- Each input coefficient is an unsigned integer in $[0,p)$.

### Postconditions

- The output in each slot is congruent to $A_jB_j$ modulo $p$, with each output
  coefficient in $[0,p)$. The result uses the input values at entry, including for exact
  aliases.
- The function writes the full output buffer. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Selected assembly

| Architecture | Runner | Selected assembly | Full SHA-256 |
| --- | --- | --- | --- |
| `cortex-a76` | [`cortex-a76/do`](cortex-a76/do) | [`__15.opt.3b4155442443251b.s`](cortex-a76/__15.opt.3b4155442443251b.s) | `3b4155442443251bfa1eb78ae298fe5c5225bd5ab1ec82e2bcb73ea381f1db8f` |

## Run

Run from this package directory on AArch64 Linux.

```sh
CPU=1 RANDOM_CASES=2000000 REPS=31 CALLS=200000 ./do
```

The Linux runner requires an AArch64 system with Advanced SIMD, a GNU-compatible C
compiler and assembler, Linux development headers, a POSIX shell, and `sha256sum`.
`CC` and `CPU_FLAGS` override the compiler and target flags. An optional assembly
path selects an archive with the same ABI.

On arm64 Linux without a Cortex-A76, set `CPU_FLAGS=-march=armv8-a`.

## Verification and benchmarks

### Standalone verification

The Pi 5 build passed 2,114,578 batches with GCC 14.2.0 and GNU Assembler 2.44.
Arm64 Docker passed 314,578 batches.

The Pi 5 selection measured **1,373.118 hardware cycles/batch**, the median
of five run medians in a balanced comparison. Each run used 31 samples
of 200,000 four-product batches on CPU 1.

Pi 5 timings use pinned, unscaled user-mode hardware cycles from `perf_event_open`
and include call and loop overhead. If the hardware counter cannot open, the
runner labels its dependent-ADD cycle estimates separately.
