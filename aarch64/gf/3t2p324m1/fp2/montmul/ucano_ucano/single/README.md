# fe3t2p324m1_xp2a1_montmul

## ABI

Registers `x0` (`out`), `x1` (`a`), `x2` (`b`) carry the arguments in order under
AAPCS64. All arguments are buffer pointers.

```c
void fe3t2p324m1_xp2a1_montmul(
    uint64_t out[12],
    const uint64_t a[12],
    const uint64_t b[12]);
```

Work in $\mathbb F_p[i]$ with $p=3\cdot 2^{324} - 1$ and $i^2=-1$. An Fp2 element stores
the real coefficient followed by the coefficient of $i$, with 6 little-endian 64-bit
limbs each. The Montgomery radix is $R=2^{384}$.

### Preconditions

- Each pointer covers 96 valid bytes, readable for input and writable for output, with
  eight-byte alignment. Buffer pairs may have identical start addresses or be disjoint.
- Each input coefficient is an unsigned integer in $[0,p)$.

### Postconditions

- The output is congruent to $ABR^{-1}$ modulo $p$, with each output coefficient in
  $[0,p)$. The result uses the input values at entry, including for exact aliases.
- The function writes the full output buffer. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__15.opt.5a8274e0215104ea.s`](opt/__15.opt.5a8274e0215104ea.s) | **288.440** |

The selected score is the candidate median from a bracketed comparison.

## Archived assembly cycle counts

The table reports hardware cycles per call. Values come from matched
comparisons or the median of independent calls.

<!-- BEGIN genReadme:archive-cycles -->

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.374003bea458853b.s`](opt/__0.opt.374003bea458853b.s) | 341.985 |
| [`__1.opt.dee88426ad78ae07.s`](opt/__1.opt.dee88426ad78ae07.s) | 364.420 |
| [`__2.opt.8819a8c00229fd02.s`](opt/__2.opt.8819a8c00229fd02.s) | 350.413 |
| [`__3.opt.3f9bbd65d8f860b3.s`](opt/__3.opt.3f9bbd65d8f860b3.s) | 330.591 |
| [`__3.opt.5bf29799f5cc621a.s`](opt/__3.opt.5bf29799f5cc621a.s) | 321.924 |
| [`__4.opt.8900fcd32fa99b3f.s`](opt/__4.opt.8900fcd32fa99b3f.s) | 345.141 |
| [`__5.opt.a07921fec0f9dab8.s`](opt/__5.opt.a07921fec0f9dab8.s) | 330.455 |
| [`__6.opt.35c94754219e5e9a.s`](opt/__6.opt.35c94754219e5e9a.s) | 307.678 |
| [`__6.opt.f238b26ca83fcef4.s`](opt/__6.opt.f238b26ca83fcef4.s) | 322.327 |
| [`__7.opt.df2c74988d321d09.s`](opt/__7.opt.df2c74988d321d09.s) | 363.885 |
| [`__8.opt.1535d64b355130fe.s`](opt/__8.opt.1535d64b355130fe.s) | 357.120 |
| [`__9.opt.b02c76fdf7664b3a.s`](opt/__9.opt.b02c76fdf7664b3a.s) | 350.506 |
| [`__10.opt.430177c9259fb601.s`](opt/__10.opt.430177c9259fb601.s) | 328.688 |
| [`__11.opt.067e0b2cd0d25934.s`](opt/__11.opt.067e0b2cd0d25934.s) | 300.472 |
| [`__11.opt.763d2c98ee4b1fb7.s`](opt/__11.opt.763d2c98ee4b1fb7.s) | 296.744 |
| [`__12.opt.093d696fce97719d.s`](opt/__12.opt.093d696fce97719d.s) | 295.009 |
| [`__12.opt.b09b46759d54fc37.s`](opt/__12.opt.b09b46759d54fc37.s) | 290.581 |
| [`__13.opt.59e7bd84f21148bd.s`](opt/__13.opt.59e7bd84f21148bd.s) | 316.705 |
| [`__14.opt.b83de1cc1e1a51f2.s`](opt/__14.opt.b83de1cc1e1a51f2.s) | 371.042 |
| [`__15.opt.5a8274e0215104ea.s`](opt/__15.opt.5a8274e0215104ea.s) | 288.440 |

<!-- END genReadme:archive-cycles -->
