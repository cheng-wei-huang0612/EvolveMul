# AArch64 kernels

Choose `mull` for full-width unsigned multiplication or `gf` for finite-field
arithmetic. Each implementation documents its C ABI, input bounds and output
layout. Its `top/` directory contains the standalone tests and the assembly
selected for each supported CPU.

All packages support Cortex-A76 on Raspberry Pi 5. Packages with Apple M4
support provide separate P-core and E-core selections for macOS.

<!-- BEGIN genReadme:aggregate-children -->

## Options

- [`gf`](gf/README.md)
- [`mull`](mull/README.md)

<!-- END genReadme:aggregate-children -->
