# fe3t2p324m1_xp2a1_mul4

## ABI

Registers `x0` (`out`), `x1` (`a`), `x2` (`b`) carry the arguments in order under
AAPCS64. All arguments are buffer pointers.

```c
void fe3t2p324m1_xp2a1_mul4(
    uint64_t out[48],
    const uint64_t a[48],
    const uint64_t b[48]);
```

Work in $\mathbb F_p[i]$ with $p=3\cdot 2^{324} - 1$ and $i^2=-1$. An Fp2 element stores
the real coefficient followed by the coefficient of $i$, with 6 little-endian 64-bit
limbs each.

### Preconditions

- Each pointer covers 384 valid bytes, readable for input and writable for output, with
  eight-byte alignment. Buffer pairs may have identical start addresses or be disjoint.
- Each buffer contains four consecutive Fp2 elements of 96 bytes each.
- Each input coefficient is an unsigned integer in $[0,p)$.

### Postconditions

- The output in each slot is congruent to $A_jB_j$ modulo $p$, with each output
  coefficient in $[0,p)$. The result uses the input values at entry, including for exact
  aliases.
- The function writes the full output buffer. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__15.opt.3b4155442443251b.s`](opt/__15.opt.3b4155442443251b.s) | **1,373.118** |

The selected score is the median of five balanced comparison run medians.

## Archived assembly cycle counts

The table reports hardware cycles per call. Values come from matched
comparisons or the median of independent calls. One call computes four
independent products.

<!-- BEGIN genReadme:archive-cycles -->

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.d8324910b2ee7de0.s`](opt/__0.opt.d8324910b2ee7de0.s) | 2,130.082 |
| [`__1.opt.726c2fc56e7b0a57.s`](opt/__1.opt.726c2fc56e7b0a57.s) | 1,870.411 |
| [`__2.opt.1e52cc72ed674c83.s`](opt/__2.opt.1e52cc72ed674c83.s) | 1,664.875 |
| [`__3.opt.091aa6f06fbe3e4f.s`](opt/__3.opt.091aa6f06fbe3e4f.s) | 1,552.138 |
| [`__4.opt.17c4f607f75cd053.s`](opt/__4.opt.17c4f607f75cd053.s) | 1,569.587 |
| [`__5.opt.0db29d9b1bc22793.s`](opt/__5.opt.0db29d9b1bc22793.s) | 1,529.341 |
| [`__6.opt.b2fa097ba005a1b7.s`](opt/__6.opt.b2fa097ba005a1b7.s) | 1,491.792 |
| [`__6.opt.c1449f5a8e4314a3.s`](opt/__6.opt.c1449f5a8e4314a3.s) | 1,471.366 |
| [`__7.opt.3c8680963359cfd1.s`](opt/__7.opt.3c8680963359cfd1.s) | 1,447.081 |
| [`__7.opt.0fd9cdf48bd7d36c.s`](opt/__7.opt.0fd9cdf48bd7d36c.s) | 1,484.888 |
| [`__8.opt.4cf8bf58934a5ec9.s`](opt/__8.opt.4cf8bf58934a5ec9.s) | 1,476.135 |
| [`__9.opt.f7b7dac5e35649a3.s`](opt/__9.opt.f7b7dac5e35649a3.s) | 2,322.724 |
| [`__10.opt.89599bfe9fcaba00.s`](opt/__10.opt.89599bfe9fcaba00.s) | 1,625.404 |
| [`__11.opt.e7ae3c2155db70d9.s`](opt/__11.opt.e7ae3c2155db70d9.s) | 1,592.837 |
| [`__12.opt.8ae14c29ccb7f5af.s`](opt/__12.opt.8ae14c29ccb7f5af.s) | 1,499.141 |
| [`__12.opt.e8b36bae5c672c67.s`](opt/__12.opt.e8b36bae5c672c67.s) | 1,487.708 |
| [`__13.opt.8a2cf5cba4dd4fd9.s`](opt/__13.opt.8a2cf5cba4dd4fd9.s) | 1,537.262 |
| [`__14.opt.8c273a7202c60fc4.s`](opt/__14.opt.8c273a7202c60fc4.s) | 1,438.939 |
| [`__14.opt.7bbcb3cb05fb7f40.s`](opt/__14.opt.7bbcb3cb05fb7f40.s) | 1,402.790 |
| [`__15.opt.3b4155442443251b.s`](opt/__15.opt.3b4155442443251b.s) | 1,373.118 |
| [`__15.opt.bc7c53e05b0bd114.s`](opt/__15.opt.bc7c53e05b0bd114.s) | 1,395.170 |

<!-- END genReadme:archive-cycles -->
