# Finite-field kernels

Choose a modulus, then a field and an operation. `fp` denotes the prime field.
`fp2`, `fp6`, and `fp12` denote its extensions of degree 2, 6, and 12,
respectively.

The `mod*` operations use ordinary residues. The `mont*` operations use
Montgomery residues. In a Montgomery variant name, `{in}_{out}` gives the
input and output ranges for each coefficient. `ucano` means $[0,p)$, `ulazy2p`
means $[0,2p)$, and `ulazy384` means $[0,2^{384})$.

Each implementation README lists the ABI and one cycle count per assembly
file and CPU. A `single` call computes one result. A `batch4` measurement
covers four independent products in one call.

**Selected assembly** identifies the archive packaged in `top/` for each CPU.
The table uses the standalone median when available and otherwise reports
the recorded archive result. The selected assembly can differ from the
fastest entry in a later measurement. Follow **Standalone package** for
build instructions and the commands to repeat the workload.

On Apple M4, packages with M4 runners use the P-core by default. Run
`CORE=ecore ./do` from `top/` to use the E-core selection. The two core
types can select different assemblies.

On AArch64 Linux, each `top/do` runs Valgrind before native tests when
available. Use `--checktools` to require both checks without timing, or
`--memcheck` and `--ctgrind` individually.

Run the following command from `aarch64/gf/` to check all selected Cortex-A76 kernels,
or from a field directory to check only that field.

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
- [`2p192m2p64m1`](2p192m2p64m1/README.md)
- [`2p224m2p96a1`](2p224m2p96a1/README.md)
- [`2p255m19`](2p255m19/README.md)
- [`2p256m2p224a2p192a2p96m1`](2p256m2p224a2p192a2p96m1/README.md)
- [`2p384m2p128m2p96a2p32m1`](2p384m2p128m2p96a2p32m1/README.md)
- [`2p521m1`](2p521m1/README.md)
- [`317t2p628m1`](317t2p628m1/README.md)
- [`3t2p324m1`](3t2p324m1/README.md)
- [`41t2p758m1`](41t2p758m1/README.md)
- [`593t2p474m1`](593t2p474m1/README.md)
- [`633t2p308m1`](633t2p308m1/README.md)
- [`77t2p566m1`](77t2p566m1/README.md)
- [`bls12_m0xd201000000010000`](bls12_m0xd201000000010000/README.md)

<!-- END genReadme:aggregate-children -->
