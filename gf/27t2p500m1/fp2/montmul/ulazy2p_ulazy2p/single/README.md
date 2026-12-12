# fe27t2p500m1_xp2a1_montmul_ulazy2p_ulazy2p

## ABI

Registers `x0` (`out`), `x1` (`a`), `x2` (`b`) carry the arguments in order under
AAPCS64. All arguments are buffer pointers.

```c
void fe27t2p500m1_xp2a1_montmul_ulazy2p_ulazy2p(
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
- Each input coefficient is an unsigned integer in $[0,2p)$.

### Postconditions

- The output is congruent to $ABR^{-1}$ modulo $p$, with each output coefficient in
  $[0,2p)$. The result uses the input values at entry, including for exact aliases.
- The function writes the full output buffer. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__17.opt.4c0e38f3731f34af.s`](opt/__17.opt.4c0e38f3731f34af.s) | **476.299** |
| Apple M4 P-core | [`__5.opt.7ab9ebf95ce962ec.s`](opt/__5.opt.7ab9ebf95ce962ec.s) | **157.418** |
| Apple M4 E-core | [`__13.opt.addf6c77f5b1b8fe.s`](opt/__13.opt.addf6c77f5b1b8fe.s) | **289.663** |

## Archived assembly cycle counts

Hardware columns report independent-call medians or matched measurements.
An em dash marks an unavailable measurement.

| Archived assembly | Cortex-A76 hardware cycles/call | Apple M4 P-core PMU cycles/call | Apple M4 E-core PMU cycles/call |
| --- | ---: | ---: | ---: |
| [`__0.opt.8b056c9304065331.s`](opt/__0.opt.8b056c9304065331.s) | 870.252 | — | — |
| [`__1.opt.b5941081711f0f72.s`](opt/__1.opt.b5941081711f0f72.s) | 590.384 | — | — |
| [`__2.opt.b9b9aa3b7398e050.s`](opt/__2.opt.b9b9aa3b7398e050.s) | 614.398 | — | — |
| [`__3.opt.ce8094978f3c3977.s`](opt/__3.opt.ce8094978f3c3977.s) | 582.297 | — | — |
| [`__4.opt.5394cd67376af9c0.s`](opt/__4.opt.5394cd67376af9c0.s) | 847.342 | — | — |
| [`__5.opt.7ab9ebf95ce962ec.s`](opt/__5.opt.7ab9ebf95ce962ec.s) | 663.697 | 157.418 | — |
| [`__6.opt.022145d16549c0ac.s`](opt/__6.opt.022145d16549c0ac.s) | 576.133 | — | — |
| [`__7.opt.4627ceba7f33f1a2.s`](opt/__7.opt.4627ceba7f33f1a2.s) | 575.344 | — | — |
| [`__8.opt.9f274916f0177b64.s`](opt/__8.opt.9f274916f0177b64.s) | 574.820 | — | — |
| [`__9.opt.bdf419cd992cf125.s`](opt/__9.opt.bdf419cd992cf125.s) | 801.830 | — | — |
| [`__10.opt.11c32bdd1734e9a2.s`](opt/__10.opt.11c32bdd1734e9a2.s) | 581.572 | — | — |
| [`__11.opt.f5ca467d06410dfb.s`](opt/__11.opt.f5ca467d06410dfb.s) | 576.587 | — | — |
| [`__12.opt.64089bdbdde6bd11.s`](opt/__12.opt.64089bdbdde6bd11.s) | 573.516 | — | — |
| [`__13.opt.addf6c77f5b1b8fe.s`](opt/__13.opt.addf6c77f5b1b8fe.s) | 546.396 | — | 289.663 |
| [`__13.opt.bf90d4b0cffc6b83.s`](opt/__13.opt.bf90d4b0cffc6b83.s) | 564.580 | — | — |
| [`__13.opt.bd767945777695c2.s`](opt/__13.opt.bd767945777695c2.s) | 552.691 | — | 291.814 |
| [`__14.opt.717c8476193aeb24.s`](opt/__14.opt.717c8476193aeb24.s) | 650.931 | — | — |
| [`__15.opt.4ea97b8e706ed22b.s`](opt/__15.opt.4ea97b8e706ed22b.s) | 571.923 | 170.272 | — |
| [`__16.opt.1571e2dfbf38e067.s`](opt/__16.opt.1571e2dfbf38e067.s) | 542.732 | — | — |
| [`__17.opt.4c0e38f3731f34af.s`](opt/__17.opt.4c0e38f3731f34af.s) | 476.299 | — | — |
