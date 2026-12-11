# Fp2 Montgomery multiplication with canonical output

`single` performs one operation per call, and `batch4` performs four independent operations per call. In Montgomery variant names, `{in}_{out}` gives the allowed input and output coefficient ranges. The range codes `ucano` and `ulazy2p` mean $[0,p)$ and $[0,2p)$, respectively.

<!-- BEGIN genReadme:aggregate-children -->

## Options

- [`batch4`](batch4/README.md)
- [`single`](single/README.md)

<!-- END genReadme:aggregate-children -->
