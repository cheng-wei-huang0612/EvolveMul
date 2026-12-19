# Full-width unsigned multiplication

Choose the width of **each input** below. Each AArch64 kernel multiplies
two unsigned integers of that width and writes the full product in
little-endian 64-bit limbs. For example, two 256-bit inputs produce a
512-bit result.

Each implementation README describes the ABI and lists the selected
assembly and cycle counts for the archives in `opt/`. Follow the
**Standalone package** link for build and test instructions. You can
copy the `top/` directory to run the selected kernel on its own.

On AArch64 Linux, `./do` runs the Cortex-A76 selection. It needs a
GNU-compatible C compiler and assembler, Linux development headers and
`sha256sum`. The 262144-, 524288- and 1048576-bit packages target
AArch64 Linux only. Their tests and benchmarks also use GMP development
files with 64-bit limbs. The assembly has no external dependencies.
On native Apple M4 macOS, packages through 131072 bits run the P-core
selection by default. Use `CORE=ecore` for the E-core selection. The M4 runners require
Apple Clang, `otool`, Python 3, `ld.lld`, `llvm-objdump` and `llvm-objcopy`.

```sh
./256bits/top/do --help
./256bits/top/do
CORE=ecore ./256bits/top/do  # Apple M4 only
```

The Apple M4 columns show independent-call PMU medians for the two core
types. An asterisk marks a historical result where the kernel used `x29`
as scratch. The current M4 runners reject kernels using `x18` or `x29`
before executing them.

[Raspberry Pi 5 results for all operand sizes](../../README.md#full-width-multiplication)

<!-- BEGIN genReadme:aggregate-children -->

## Options

- [`256bits`](256bits/README.md)
- [`512bits`](512bits/README.md)
- [`768bits`](768bits/README.md)
- [`1024bits`](1024bits/README.md)
- [`2048bits`](2048bits/README.md)
- [`4096bits`](4096bits/README.md)
- [`6144bits`](6144bits/README.md)
- [`8192bits`](8192bits/README.md)
- [`12288bits`](12288bits/README.md)
- [`16384bits`](16384bits/README.md)
- [`24576bits`](24576bits/README.md)
- [`32768bits`](32768bits/README.md)
- [`65536bits`](65536bits/README.md)
- [`131072bits`](131072bits/README.md)
- [`262144bits`](262144bits/README.md)
- [`524288bits`](524288bits/README.md)
- [`1048576bits`](1048576bits/README.md)

<!-- END genReadme:aggregate-children -->
