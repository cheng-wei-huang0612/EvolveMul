# Standalone fe25519_mul

## ABI

Registers `x0` (`out`), `x1` (`a`), `x2` (`b`) carry the arguments in order under
AAPCS64. All arguments are buffer pointers.

```c
void fe25519_mul(uint64_t out[4], const uint64_t a[4], const uint64_t b[4]);
```

Work modulo $p=2^{255} - 19$. A field element uses 4 little-endian 64-bit limbs.

### Preconditions

- Each pointer covers 32 valid bytes, readable for input and writable for output, with
  eight-byte alignment. Buffer pairs may have identical start addresses or be disjoint.
- Each field-element input is an unsigned integer in $[0,p)$.

### Postconditions

- The output is congruent to $AB$ modulo $p$, with each output field element in $[0,p)$.
  The result uses the input values at entry, including for exact aliases.
- The function writes the full output buffer. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Selected assembly

| Architecture | Runner | Selected assembly | Full SHA-256 |
| --- | --- | --- | --- |
| `cortex-a76` | [`cortex-a76/do`](cortex-a76/do) | [`__10.opt.c6659ac1837822c8.s`](cortex-a76/__10.opt.c6659ac1837822c8.s) | `c6659ac1837822c8e75924da8856fea639b70a0e4174118a0719c820ea447569` |

## Run

Run from this package directory on AArch64 Linux.

```sh
./do
./do --help
```

The Linux runner requires an AArch64 system with Advanced SIMD, a GNU-compatible C
compiler and assembler, Linux development headers, a POSIX shell, and `sha256sum`.
`CC` and `CPU_FLAGS` override the compiler and target flags. An optional assembly
path selects an archive with the same ABI.

When Valgrind and `valgrind/memcheck.h` are available, `./do` runs both
Valgrind checks before the native tests. Otherwise it reports `SKIP` and
continues natively. The following commands require Valgrind and skip the
native tests and benchmark. Each accepts an optional assembly
file with the same ABI. Relative paths start in this directory.

```sh
./do --checktools
./do --memcheck
./do --ctgrind
```

## Verification and benchmarks

The runner prints the archive digest and checks the assembly against an
independent radix-$2^{32}$ reference before benchmarking. Checks cover
boundary and random inputs, exact aliases, output guards, and preservation
of AAPCS64 general-purpose and D registers.

Pi 5 timings use pinned, unscaled user-mode hardware cycles from `perf_event_open`
and include call and loop overhead. If the hardware counter cannot open, the
runner labels its dependent-ADD cycle estimates separately.

### Valgrind checks

[`common/run_checktools.c`](common/run_checktools.c) makes 1,424 calls per mode
using boundary values and deterministic random inputs.
It tests all five ways the two inputs and output can share buffers.
Each distinct buffer starts at offset 0 or 8 modulo 16. Both modes test all
combinations of these offsets, guard buffer boundaries, verify that input-only
buffers are unchanged and compare the full result.
The reference uses modular doubling and addition to compute the canonical
result independently of the assembly.

- `--memcheck` checks that every output bit is defined. A disjoint output
  starts undefined. An in-place output retains its input value.
- `--ctgrind` marks both field inputs as secret during the assembly
  call. Memcheck flags secret-dependent branches and memory addresses on
  the paths exercised.

`--checktools` runs both modes. Valgrind errors return exit status 99.

<!-- BEGIN genReadme:selected-benchmark -->

### Latest package benchmark

Standalone hardware cycle measurements on Pi 5 Cortex-A76, CPU 1, 31 samples of 200,000 calls.
Assembly SHA-256 `c6659ac1837822c8e75924da8856fea639b70a0e4174118a0719c820ea447569`.

| Min hardware cycles/call | Median hardware cycles/call | p90 hardware cycles/call | Correctness cases |
| ---: | ---: | ---: | ---: |
| 80.311 | 80.687 | 80.998 | 269,646 |

<!-- END genReadme:selected-benchmark -->
