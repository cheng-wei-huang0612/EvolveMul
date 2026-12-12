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
| Cortex-A76 | [`__17.opt.4c0e38f3731f34af.s`](opt/__17.opt.4c0e38f3731f34af.s) | **476.280** |
| Apple M4 P-core | [`__5.opt.7ab9ebf95ce962ec.s`](opt/__5.opt.7ab9ebf95ce962ec.s) | **157.817** |
| Apple M4 E-core | [`__13.opt.addf6c77f5b1b8fe.s`](opt/__13.opt.addf6c77f5b1b8fe.s) | **290.902** |

## Archived assembly cycle counts

Each column reports median hardware cycles per call on the indicated CPU.
The benchmark uses independent inputs and includes call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call | Apple M4 P-core PMU cycles/call | Apple M4 E-core PMU cycles/call |
| --- | ---: | ---: | ---: |
| [`__0.opt.8b056c9304065331.s`](opt/__0.opt.8b056c9304065331.s) | 863.533 | 303.137 | 669.582 |
| [`__1.opt.b5941081711f0f72.s`](opt/__1.opt.b5941081711f0f72.s) | 590.721 | 181.960 | 334.483 |
| [`__2.opt.b9b9aa3b7398e050.s`](opt/__2.opt.b9b9aa3b7398e050.s) | 614.367 | 202.346 | 321.770 |
| [`__3.opt.ce8094978f3c3977.s`](opt/__3.opt.ce8094978f3c3977.s) | 583.853 | 182.734 | 331.828 |
| [`__4.opt.5394cd67376af9c0.s`](opt/__4.opt.5394cd67376af9c0.s) | 839.897 | 284.910 | 580.052 |
| [`__5.opt.7ab9ebf95ce962ec.s`](opt/__5.opt.7ab9ebf95ce962ec.s) | 662.387 | 157.817 | 307.100 |
| [`__6.opt.022145d16549c0ac.s`](opt/__6.opt.022145d16549c0ac.s) | 576.408 | 184.567 | 326.647 |
| [`__7.opt.4627ceba7f33f1a2.s`](opt/__7.opt.4627ceba7f33f1a2.s) | 575.359 | 183.601 | 326.953 |
| [`__8.opt.9f274916f0177b64.s`](opt/__8.opt.9f274916f0177b64.s) | 575.923 | 183.742 | 325.355 |
| [`__9.opt.bdf419cd992cf125.s`](opt/__9.opt.bdf419cd992cf125.s) | 798.442 | 276.883 | 505.172 |
| [`__10.opt.11c32bdd1734e9a2.s`](opt/__10.opt.11c32bdd1734e9a2.s) | 580.750 | 184.152 | 330.597 |
| [`__11.opt.f5ca467d06410dfb.s`](opt/__11.opt.f5ca467d06410dfb.s) | 572.954 | 176.958 | 336.316 |
| [`__12.opt.64089bdbdde6bd11.s`](opt/__12.opt.64089bdbdde6bd11.s) | 572.798 | 183.408 | 330.864 |
| [`__13.opt.addf6c77f5b1b8fe.s`](opt/__13.opt.addf6c77f5b1b8fe.s) | 546.381 | 171.469 | 290.902 |
| [`__13.opt.bf90d4b0cffc6b83.s`](opt/__13.opt.bf90d4b0cffc6b83.s) | 564.477 | 170.373 | 306.708 |
| [`__13.opt.bd767945777695c2.s`](opt/__13.opt.bd767945777695c2.s) | 552.695 | 173.420 | 293.279 |
| [`__14.opt.717c8476193aeb24.s`](opt/__14.opt.717c8476193aeb24.s) | 648.948 | 240.194 | 365.022 |
| [`__15.opt.4ea97b8e706ed22b.s`](opt/__15.opt.4ea97b8e706ed22b.s) | 571.502 | 170.051 | 306.849 |
| [`__16.opt.1571e2dfbf38e067.s`](opt/__16.opt.1571e2dfbf38e067.s) | 542.677 | 179.249 | 302.144 |
| [`__17.opt.4c0e38f3731f34af.s`](opt/__17.opt.4c0e38f3731f34af.s) | 476.280 | 227.292 | 384.768 |
