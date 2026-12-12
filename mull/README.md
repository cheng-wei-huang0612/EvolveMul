# Full-width unsigned multiplication

Choose the width of **each input** below. Each AArch64 kernel multiplies
two unsigned integers of that width and writes the full product in
little-endian 64-bit limbs. For example, two 256-bit inputs produce a
512-bit result.

Each implementation README describes the ABI and lists the selected
assembly and cycle counts for the archives in `opt/`. Follow the
**Standalone package** link for build and test instructions. You can
copy the `top/` directory to run the selected kernel on its own.

To test and benchmark the 256-bit kernel from this directory, use AArch64
Linux with a GNU-compatible C compiler and assembler, Linux development
headers, and `sha256sum`.

```sh
./256bits/top/do --help
./256bits/top/do
```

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

<!-- END genReadme:aggregate-children -->
