# Fp12 operations

For BLS12-381, adjoining $w$ with $w^2=v$ to [Fp6](../fp6/README.md) gives the
quadratic extension $\mathbb{F}_{p^{12}}=\mathbb{F}_{p^6}[w]/(w^2-v)$, where
$v^3=1+u$ and $u^2=-1$.

For $A+Bw$, the six base-field coefficients of $A$ precede the six
coefficients of $B$. The ordered basis over $\mathbb{F}_p$ is
$(1,u,v,uv,v^2,uv^2,w,uw,vw,uvw,v^2w,uv^2w)$.

Each base-field coefficient is in canonical Montgomery form with $R=2^{384}$.
One element occupies 72 64-bit limbs (576 bytes).

<!-- BEGIN genReadme:aggregate-children -->

## Options

- [`montmul`](montmul/README.md)
- [`montsqr`](montsqr/README.md)

<!-- END genReadme:aggregate-children -->
