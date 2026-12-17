# fe27t2p500m1_xp2a1_montmul

## ABI

Registers `x0` (`out`), `x1` (`a`), `x2` (`b`) carry the arguments in order under
AAPCS64. All arguments are buffer pointers.

```c
void fe27t2p500m1_xp2a1_montmul(
    uint64_t out[16],
    const uint64_t a[16],
    const uint64_t b[16]);
```

Work in $\mathbb F_p[i]$ with $p=27\cdot 2^{500} - 1$ and $i^2=-1$. An Fp2 element
stores the real coefficient followed by the coefficient of $i$, with 8 little-endian
64-bit limbs each. The Montgomery radix is $R=2^{512}$.

### Preconditions

- Each pointer covers 128 valid bytes, readable for input and writable for output, with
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
| Cortex-A76 | [`__0.opt.1d82a2c6d542bff7.s`](opt/__0.opt.1d82a2c6d542bff7.s) | **839.325** |

## Archived assembly cycle counts

The table reports hardware cycles per call. Values come from matched
comparisons or the median of independent calls.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.1d82a2c6d542bff7.s`](opt/__0.opt.1d82a2c6d542bff7.s) | 839.325 |
