# Fp2 Montgomery multiplication

For stored inputs $A$ and $B$, the result is $ABR^{-1}$ in $\mathbb{F}_{p^2}$
with $R=2^{384}$.

`ucano_ucano` accepts and returns canonical coefficients in $[0,p)$. For input
coefficients in $[0,2p)$, choose `ulazy2p_ucano` for output coefficients in
$[0,p)$ or `ulazy2p_ulazy2p` for output coefficients in $[0,2p)$. Only
`ulazy2p_ucano` offers `batch4`.

`ulazy384_ucano` accepts coefficients in $[0,2^{384})$ and returns canonical
coefficients. Its `single` implementation shares a symbol with
`ulazy2p_ucano/single`. Link only one of the two.

<!-- BEGIN genReadme:aggregate-children -->

## Options

- [`ucano_ucano`](ucano_ucano/README.md)
- [`ulazy2p_ucano`](ulazy2p_ucano/README.md)
- [`ulazy2p_ulazy2p`](ulazy2p_ulazy2p/README.md)
- [`ulazy384_ucano`](ulazy384_ucano/README.md)

<!-- END genReadme:aggregate-children -->
