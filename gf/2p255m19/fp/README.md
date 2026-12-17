# Fp operations

Each field element occupies 4 64-bit limbs, least significant first.

The `mod*` operations use ordinary residues in $[0,p)$. `modmul_u64` takes a
64-bit unsigned multiplier by value. `modmadd` computes $(AB+C)\bmod p$.

`montmul` and `montsqr` use Montgomery residues with $R=2^{256}$, so the
representation of one is 38.

<!-- BEGIN genReadme:aggregate-children -->

## Options

- [`modmadd`](modmadd/README.md)
- [`modmul`](modmul/README.md)
- [`modmul_u64`](modmul_u64/README.md)
- [`modsqr`](modsqr/README.md)
- [`montmul`](montmul/README.md)
- [`montsqr`](montsqr/README.md)

<!-- END genReadme:aggregate-children -->
