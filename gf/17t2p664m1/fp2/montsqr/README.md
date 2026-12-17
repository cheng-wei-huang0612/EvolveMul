# Fp2 Montgomery squaring

For a stored input $A$, the result is $A^2R^{-1}$ in $\mathbb{F}_{p^2}$ with
$R=2^{704}$.

Both variants accept coefficients in $[0,2p)$. Choose `ulazy2p_ucano` for
output in $[0,p)$ or `ulazy2p_ulazy2p` for output in $[0,2p)$.

<!-- BEGIN genReadme:aggregate-children -->

## Options

- [`ulazy2p_ucano`](ulazy2p_ucano/README.md)
- [`ulazy2p_ulazy2p`](ulazy2p_ulazy2p/README.md)

<!-- END genReadme:aggregate-children -->
