# fe3t2p324m1_xp2a1_mul

## ABI

Registers `x0` (`out`), `x1` (`a`), `x2` (`b`) carry the arguments in order under
AAPCS64. All arguments are buffer pointers.

```c
void fe3t2p324m1_xp2a1_mul(
    uint64_t out[12],
    const uint64_t a[12],
    const uint64_t b[12]);
```

Work in $\mathbb F_p[i]$ with $p=3\cdot 2^{324} - 1$ and $i^2=-1$. An Fp2 element stores
the real coefficient followed by the coefficient of $i$, with 6 little-endian 64-bit
limbs each.

### Preconditions

- Each pointer covers 96 valid bytes, readable for input and writable for output, with
  eight-byte alignment. Buffer pairs may have identical start addresses or be disjoint.
- Each input coefficient is an unsigned integer in $[0,p)$.

### Postconditions

- The output is congruent to $AB$ modulo $p$, with each output coefficient in $[0,p)$.
  The result uses the input values at entry, including for exact aliases.
- The function writes the full output buffer. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__15.opt.a3cf9ddc882792b7.s`](opt/__15.opt.a3cf9ddc882792b7.s) | **372.256** |

The selected score is the candidate median from a bracketed comparison.

## Archived assembly cycle counts

The table reports hardware cycles per call. Values come from matched
comparisons or the median of independent calls.

<!-- BEGIN genReadme:archive-cycles -->

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.8614169725cc1967.s`](opt/__0.opt.8614169725cc1967.s) | 538.564 |
| [`__1.opt.a24d177da6fe48ac.s`](opt/__1.opt.a24d177da6fe48ac.s) | 528.568 |
| [`__2.opt.8852ffdaffdf40ba.s`](opt/__2.opt.8852ffdaffdf40ba.s) | 503.128 |
| [`__3.opt.a4ff64a55148f342.s`](opt/__3.opt.a4ff64a55148f342.s) | 478.053 |
| [`__4.opt.cff335643ca6552c.s`](opt/__4.opt.cff335643ca6552c.s) | 502.328 |
| [`__5.opt.71f3fd02cd968465.s`](opt/__5.opt.71f3fd02cd968465.s) | 472.646 |
| [`__6.opt.ea30eb131f4847ca.s`](opt/__6.opt.ea30eb131f4847ca.s) | 437.407 |
| [`__7.opt.3b17389dc6f37e80.s`](opt/__7.opt.3b17389dc6f37e80.s) | 454.466 |
| [`__8.opt.f3bc056775ec854a.s`](opt/__8.opt.f3bc056775ec854a.s) | 424.744 |
| [`__8.opt.d7a05944b734038c.s`](opt/__8.opt.d7a05944b734038c.s) | 421.531 |
| [`__9.opt.51bb2f91b5e6c2a3.s`](opt/__9.opt.51bb2f91b5e6c2a3.s) | 433.549 |
| [`__10.opt.5d1066bbcb874e47.s`](opt/__10.opt.5d1066bbcb874e47.s) | 430.021 |
| [`__11.opt.ef6812e528beee8f.s`](opt/__11.opt.ef6812e528beee8f.s) | 436.790 |
| [`__12.opt.051b511611b3ce11.s`](opt/__12.opt.051b511611b3ce11.s) | 409.260 |
| [`__12.opt.89e3d817d276f4c3.s`](opt/__12.opt.89e3d817d276f4c3.s) | 414.301 |
| [`__13.opt.e2e345d77fc4829f.s`](opt/__13.opt.e2e345d77fc4829f.s) | 424.669 |
| [`__14.opt.4b1c9d938bbb2db6.s`](opt/__14.opt.4b1c9d938bbb2db6.s) | 412.322 |
| [`__15.opt.a3cf9ddc882792b7.s`](opt/__15.opt.a3cf9ddc882792b7.s) | 372.256 |
| [`__15.opt.d76a477b9252911b.s`](opt/__15.opt.d76a477b9252911b.s) | 393.482 |
| [`__15.opt.45af2997dcef758e.s`](opt/__15.opt.45af2997dcef758e.s) | 401.008 |

<!-- END genReadme:archive-cycles -->
