# Fp2 operations

For $a_0+a_1i$ with $i^2=-1$, the buffer stores $a_0$ followed by $a_1$. Each
coefficient occupies 12 64-bit limbs, least significant first.

`montmul` and `montsqr` use Montgomery residues with $R=2^{768}$.

<!-- BEGIN genReadme:aggregate-children -->

## Options

- [`montmul`](montmul/README.md)
- [`montsqr`](montsqr/README.md)

<!-- END genReadme:aggregate-children -->
