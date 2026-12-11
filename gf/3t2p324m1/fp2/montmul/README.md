# Fp2 Montgomery multiplication

`single` performs one operation per call, and `batch4` performs four independent operations per call. In Montgomery variant names, `{in}_{out}` gives the allowed input and output coefficient ranges. The range codes `ucano` and `ulazy2p` mean $[0,p)$ and $[0,2p)$, respectively. The code `ulazy384` means $[0,2^{384})$.

<!-- BEGIN genReadme:aggregate-children -->

## Options

- [`ucano_ucano`](ucano_ucano/README.md)
- [`ulazy2p_ucano`](ulazy2p_ucano/README.md)
- [`ulazy2p_ulazy2p`](ulazy2p_ulazy2p/README.md)
- [`ulazy384_ucano`](ulazy384_ucano/README.md)

<!-- END genReadme:aggregate-children -->
