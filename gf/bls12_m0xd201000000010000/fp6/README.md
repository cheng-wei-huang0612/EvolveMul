# Fp6 operations

For BLS12-381, adjoining $v$ with $v^3=1+u$ to [Fp2](../fp2/README.md) gives
the cubic extension $\mathbb{F}_{p^6}=\mathbb{F}_{p^2}[v]/(v^3-(1+u))$, where
$u^2=-1$.

For $A_0+A_1v+A_2v^2$, the three Fp2 coefficients appear consecutively in the
order $(A_0,A_1,A_2)$. The ordered basis over $\mathbb{F}_p$ is
$(1,u,v,uv,v^2,uv^2)$.

Each base-field coefficient is in canonical Montgomery form with $R=2^{384}$.
One element occupies 36 64-bit limbs (288 bytes).

<!-- BEGIN genReadme:aggregate-children -->

## Options

- [`montmul`](montmul/README.md)
- [`montsqr`](montsqr/README.md)

<!-- END genReadme:aggregate-children -->
