# Fp2 Montgomery multiplication with full-width inputs

`single` performs one operation per call, and `batch4` performs four independent operations per call. In Montgomery variant names, `{in}_{out}` gives the allowed input and output coefficient ranges. The range codes `ucano` and `ulazy2p` mean $[0,p)$ and $[0,2p)$, respectively. The code `ulazy384` means $[0,2^{384})$.

<!-- BEGIN genReadme:aggregate-children -->

## Options

- [`single`](single/README.md)

<!-- END genReadme:aggregate-children -->
