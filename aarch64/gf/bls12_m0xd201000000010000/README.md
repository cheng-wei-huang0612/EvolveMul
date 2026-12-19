# BLS12-381 fields

The signed BLS12 seed is `-0xd201000000010000`. For this seed $x$, the base
field has characteristic $p=(x-1)^2(x^4-x^2+1)/3+x$.

The tower starts at $\mathbb{F}_p$ and adjoins $u$, $v$, and $w$ in that
order, with $u^2=-1$, $v^3=1+u$, and $w^2=v$. Each base-field coefficient uses
the same Montgomery radix $R=2^{384}$.

Each field provides Montgomery multiplication and squaring. The `ucano_ucano`
variants accept and return coefficients in $[0,p)$. Each `single` call
computes one field element.

<!-- BEGIN genReadme:aggregate-children -->

## Options

- [`fp`](fp/README.md)
- [`fp2`](fp2/README.md)
- [`fp6`](fp6/README.md)
- [`fp12`](fp12/README.md)

<!-- END genReadme:aggregate-children -->
