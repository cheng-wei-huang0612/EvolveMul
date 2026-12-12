# Field modulo $2^{255}-19$

`fp` lists the prime-field operations for this modulus.

On AArch64 Linux, each standalone `top/do` runs Valgrind when available.
From this directory, require both memory and secret-dependency checks for
all six operations with

```sh
(
    set -e
    for runner in fp/*/top/do fp/*/ucano_ucano/single/top/do; do
        "$runner" --checktools
    done
)
```

Each runner also accepts `--memcheck` or `--ctgrind` for an individual check.
The checks cover exact aliases, including in-place results, and both
eight-byte alignments modulo 16 for each distinct buffer.

<!-- BEGIN genReadme:aggregate-children -->

## Options

- [`fp`](fp/README.md)

<!-- END genReadme:aggregate-children -->
