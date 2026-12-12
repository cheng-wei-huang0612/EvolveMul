# Finite-field kernels

`fp` contains prime-field operations and `fp2` contains quadratic-extension operations. `single` performs one operation per call, and `batch4` performs four independent operations per call. In Montgomery variant names, `{in}_{out}` gives the allowed input and output coefficient ranges.

On AArch64 Linux, each `top/do` runs Valgrind before native tests when
available. Use `--checktools` to require both checks without timing, or
`--memcheck` and `--ctgrind` individually. To check all selected field
kernels from this directory, run

```sh
(
    find . -type f -path '*/top/do' | sort |
    while IFS= read -r runner; do
        "$runner" --checktools || exit "$?"
    done
)
```

The checks cover every allowed exact alias and both eight-byte alignments
modulo 16. Each coefficient is checked for congruence and the specified
output range, including all four lanes of a batch. Secret tracking covers
the executed paths and does not prove constant-time behavior for every input.

<!-- BEGIN genReadme:aggregate-children -->

## Options

- [`117t2p374m1`](117t2p374m1/README.md)
- [`17t2p664m1`](17t2p664m1/README.md)
- [`27t2p500m1`](27t2p500m1/README.md)
- [`2p224m2p96p1`](2p224m2p96p1/README.md)
- [`2p255m19`](2p255m19/README.md)
- [`317t2p628m1`](317t2p628m1/README.md)
- [`3t2p324m1`](3t2p324m1/README.md)
- [`41t2p758m1`](41t2p758m1/README.md)
- [`593t2p474m1`](593t2p474m1/README.md)
- [`633t2p308m1`](633t2p308m1/README.md)
- [`77t2p566m1`](77t2p566m1/README.md)

<!-- END genReadme:aggregate-children -->
