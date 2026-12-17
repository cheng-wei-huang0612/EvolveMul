# Fp2 operations

The BLS12-381 quadratic extension is
$\mathbb{F}_{p^2}=\mathbb{F}_p[u]/(u^2+1)$, so $u^2=-1$.

For $a_0+a_1u$, the two [Fp](../fp/README.md) coefficients appear in the order
$(a_0,a_1)$.

Each base-field coefficient is in canonical Montgomery form with $R=2^{384}$.
One element occupies 12 64-bit limbs (96 bytes).

<!-- BEGIN genReadme:aggregate-children -->

## Options

- [`montmul`](montmul/README.md)
- [`montsqr`](montsqr/README.md)

<!-- END genReadme:aggregate-children -->
