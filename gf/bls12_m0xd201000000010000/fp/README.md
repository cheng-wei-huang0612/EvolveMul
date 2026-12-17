# Fp operations

The BLS12-381 base field is $\mathbb{F}_p=\mathbb{Z}/p\mathbb{Z}$, where the
381-bit prime $p$ is

```text
0x1a0111ea397fe69a4b1ba7b6434bacd764774b84f38512bf6730d2a0f6b0f6241eabfffeb153ffffb9feffffffffaaab
```

The canonical Montgomery representation of $c$ is $cR\bmod p$ with
$R=2^{384}$. It occupies six 64-bit limbs, least significant limb first.

<!-- BEGIN genReadme:aggregate-children -->

## Options

- [`montmul`](montmul/README.md)
- [`montsqr`](montsqr/README.md)

<!-- END genReadme:aggregate-children -->
