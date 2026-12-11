# Standalone fe25519_madd

## ABI

Registers `x0` (`out`), `x1` (`a`), `x2` (`b`), `x3` (`c`) carry the arguments in order
under AAPCS64. All arguments are buffer pointers.

```c
void fe25519_madd(
    uint64_t out[4],
    const uint64_t a[4],
    const uint64_t b[4],
    const uint64_t c[4]);
```

Work modulo $p=2^{255} - 19$. A field element uses 4 little-endian 64-bit limbs.

### Preconditions

- Each pointer covers 32 valid bytes, readable for input and writable for output, with
  eight-byte alignment. Buffer pairs may have identical start addresses or be disjoint.
- Each field-element input is an unsigned integer in $[0,p)$.

### Postconditions

- The output is congruent to $AB+C$ modulo $p$, with each output field element in
  $[0,p)$. The result uses the input values at entry, including for exact aliases.
- The function writes the full output buffer. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Selected assembly

| Architecture | Runner | Selected assembly | Full SHA-256 |
| --- | --- | --- | --- |
| `cortex-a76` | [`cortex-a76/do`](cortex-a76/do) | [`__6.opt.c693de7d3b895561.s`](cortex-a76/__6.opt.c693de7d3b895561.s) | `c693de7d3b8955614f822f48ed8a6bf8cfa44915d129a6884b97e86fbcfe2dd6` |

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

## Verification and benchmarks

The runner prints the archive digest and checks the assembly against an
independent radix-$2^{32}$ reference before benchmarking. Checks cover
boundary and random inputs, exact aliases, output guards, and preservation
of AAPCS64 general-purpose and D registers.

Pi 5 timings use pinned, unscaled user-mode hardware cycles from `perf_event_open`
and include call and loop overhead. If the hardware counter cannot open, the
runner labels its dependent-ADD cycle estimates separately.

<!-- BEGIN genReadme:selected-benchmark -->

### Latest package benchmark

Standalone hardware cycle measurements on Pi 5 Cortex-A76, CPU 1, 31 samples of 200,000 calls.
Assembly SHA-256 `c693de7d3b8955614f822f48ed8a6bf8cfa44915d129a6884b97e86fbcfe2dd6`.

| Min hardware cycles/call | Median hardware cycles/call | p90 hardware cycles/call | Correctness cases |
| ---: | ---: | ---: | ---: |
| 102.795 | 103.395 | 103.662 | 282,646 |

<!-- END genReadme:selected-benchmark -->
