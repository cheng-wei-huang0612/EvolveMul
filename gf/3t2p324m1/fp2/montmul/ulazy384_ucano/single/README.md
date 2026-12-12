# fe3t2p324m1_xp2a1_montmul_ulazy_ucano

## ABI

Registers `x0` (`out`), `x1` (`a`), `x2` (`b`) carry the arguments in order under
AAPCS64. All arguments are buffer pointers.

```c
void fe3t2p324m1_xp2a1_montmul_ulazy_ucano(
    uint64_t out[12],
    const uint64_t a[12],
    const uint64_t b[12]);
```

Work in $\mathbb F_p[i]$ with $p=3\cdot 2^{324} - 1$ and $i^2=-1$. An Fp2 element stores
the real coefficient followed by the coefficient of $i$, with 6 little-endian 64-bit
limbs each. The Montgomery radix is $R=2^{384}$.

The `ulazy2p_ucano/single` and `ulazy384_ucano/single` variants export the same
symbol. Link one variant based on the input range the caller guarantees.

### Preconditions

- Each pointer covers 96 valid bytes, readable for input and writable for output, with
  eight-byte alignment. Buffer pairs may have identical start addresses or be disjoint.
- Each input coefficient is an unsigned integer in $[0,2^{384})$.

### Postconditions

- The output is congruent to $ABR^{-1}$ modulo $p$, with each output coefficient in
  $[0,p)$. The result uses the input values at entry, including for exact aliases.
- The function writes the full output buffer. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__0.opt.b1dd7a8ce7c25e8a.s`](opt/__0.opt.b1dd7a8ce7c25e8a.s) | **372.739** |

## Archived assembly cycle counts

Hardware columns report independent-call medians or matched measurements.

<!-- BEGIN genReadme:archive-cycles -->

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.b1dd7a8ce7c25e8a.s`](opt/__0.opt.b1dd7a8ce7c25e8a.s) | 372.739 |

<!-- END genReadme:archive-cycles -->
