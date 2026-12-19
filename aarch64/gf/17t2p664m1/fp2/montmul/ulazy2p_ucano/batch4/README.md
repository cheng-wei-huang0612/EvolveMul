# fe17t2p664m1_xp2a1_montmul4_ulazy2p_ucano

## ABI

Registers `x0` (`out`), `x1` (`a`), `x2` (`b`) carry the arguments in order under
AAPCS64. All arguments are buffer pointers.

```c
void fe17t2p664m1_xp2a1_montmul4_ulazy2p_ucano(
    uint64_t out[88],
    const uint64_t a[88],
    const uint64_t b[88]);
```

Work in $\mathbb F_p[i]$ with $p=17\cdot 2^{664} - 1$ and $i^2=-1$. An Fp2 element
stores the real coefficient followed by the coefficient of $i$, with 11 little-endian
64-bit limbs each. The Montgomery radix is $R=2^{704}$.

### Preconditions

- Each pointer covers 704 valid bytes, readable for input and writable for output, with
  eight-byte alignment. Buffer pairs may have identical start addresses or be disjoint.
- Each buffer contains four consecutive Fp2 elements of 176 bytes each.
- Each input coefficient is an unsigned integer in $[0,2p)$.

### Postconditions

- The output in each slot is congruent to $A_jB_jR^{-1}$ modulo $p$, with each output
  coefficient in $[0,p)$. The result uses the input values at entry, including for exact
  aliases.
- The function writes the full output buffer. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__15.opt.8b71fb5edbbaab6f.s`](opt/__15.opt.8b71fb5edbbaab6f.s) | **3,723.349** |
| Apple M4 P-core | [`__14.opt.07029129cce5de93.s`](opt/__14.opt.07029129cce5de93.s) | **1,487.076** |
| Apple M4 E-core | [`__13.opt.f34005fa193cffb1.s`](opt/__13.opt.f34005fa193cffb1.s) | **2,230.725** |

## Archived assembly cycle counts

Each entry gives the median number of hardware cycles per independent call,
including call and loop overhead. One call computes four independent products.

| Archived assembly | Cortex-A76 hardware cycles/call | Apple M4 P-core PMU cycles/call | Apple M4 E-core PMU cycles/call |
| --- | ---: | ---: | ---: |
| [`__0.opt.f2bd2c984608bf42.s`](opt/__0.opt.f2bd2c984608bf42.s) | 5,627.519 | 1,966.083 | 4,558.578 |
| [`__0.opt.8705ffca1e0a81a9.s`](opt/__0.opt.8705ffca1e0a81a9.s) | 5,659.258 | 1,961.098 | 4,559.703 |
| [`__1.opt.089e3cb05a987248.s`](opt/__1.opt.089e3cb05a987248.s) | 4,096.128 | 1,641.957 | 2,530.968 |
| [`__1.opt.f52244ceb0b9cf98.s`](opt/__1.opt.f52244ceb0b9cf98.s) | 4,310.714 | 1,646.582 | 2,555.004 |
| [`__2.opt.d2f2da94d640f932.s`](opt/__2.opt.d2f2da94d640f932.s) | 4,335.619 | 1,680.661 | 2,583.569 |
| [`__2.opt.dc9d06a283db4b2a.s`](opt/__2.opt.dc9d06a283db4b2a.s) | 4,133.287 | 1,699.143 | 2,687.918 |
| [`__3.opt.0ecc1d07c323bb90.s`](opt/__3.opt.0ecc1d07c323bb90.s) | 4,096.013 | 1,656.878 | 2,536.631 |
| [`__3.opt.b145d7f7c232d70b.s`](opt/__3.opt.b145d7f7c232d70b.s) | 4,322.421 | 1,650.362 | 2,529.602 |
| [`__4.opt.63aef2e55a0247d1.s`](opt/__4.opt.63aef2e55a0247d1.s) | 4,325.303 | 1,571.159 | 2,519.424 |
| [`__4.opt.b91a320047e2679b.s`](opt/__4.opt.b91a320047e2679b.s) | 4,066.801 | 1,590.110 | 2,639.318 |
| [`__5.opt.6fc8be4e1e41809d.s`](opt/__5.opt.6fc8be4e1e41809d.s) | 4,106.604 | 1,603.800 | 2,526.361 |
| [`__5.opt.470651cecd373eff.s`](opt/__5.opt.470651cecd373eff.s) | 4,339.202 | 1,606.348 | 2,560.048 |
| [`__6.opt.92d167d7b3f69c55.s`](opt/__6.opt.92d167d7b3f69c55.s) | 4,297.354 | 1,565.133 | 2,496.483 |
| [`__6.opt.3ccacbe9594a278a.s`](opt/__6.opt.3ccacbe9594a278a.s) | 4,069.998 | 1,581.991 | 2,497.062 |
| [`__7.opt.004b324e5d5b4016.s`](opt/__7.opt.004b324e5d5b4016.s) | 4,310.510 | 1,579.576 | 2,516.779 |
| [`__7.opt.5ccf9bbbe9f9e4f0.s`](opt/__7.opt.5ccf9bbbe9f9e4f0.s) | 4,061.305 | 1,594.934 | 2,616.694 |
| [`__8.opt.343967c87f160e65.s`](opt/__8.opt.343967c87f160e65.s) | 4,026.790 | 1,569.337 | 2,545.714 |
| [`__8.opt.695049705a3c0922.s`](opt/__8.opt.695049705a3c0922.s) | 4,289.215 | 1,570.632 | 2,498.012 |
| [`__9.opt.8064b6db69ce74a9.s`](opt/__9.opt.8064b6db69ce74a9.s) | 4,166.578 | 1,576.799 | 2,532.655 |
| [`__9.opt.9efb15cc7ed33465.s`](opt/__9.opt.9efb15cc7ed33465.s) | 3,946.363 | 1,563.397 | 2,568.856 |
| [`__10.opt.dfb8d34765ab2b42.s`](opt/__10.opt.dfb8d34765ab2b42.s) | 4,034.943 | 1,508.520 | 2,380.755 |
| [`__10.opt.9307a4b6caadad4a.s`](opt/__10.opt.9307a4b6caadad4a.s) | 3,945.928 | 1,504.396 | 2,375.422 |
| [`__11.opt.f3fcc390232c2537.s`](opt/__11.opt.f3fcc390232c2537.s) | 3,802.614 | 1,522.481 | 2,440.741 |
| [`__11.opt.0e7be52d7a4277e0.s`](opt/__11.opt.0e7be52d7a4277e0.s) | 3,802.191 | 1,516.781 | 2,473.651 |
| [`__12.opt.202f423e87abb9ff.s`](opt/__12.opt.202f423e87abb9ff.s) | 4,372.762 | 1,708.062 | 2,620.320 |
| [`__12.opt.bf3d5ae3addd5985.s`](opt/__12.opt.bf3d5ae3addd5985.s) | 4,199.524 | 1,691.307 | 2,562.577 |
| [`__13.opt.dc5808f27493f805.s`](opt/__13.opt.dc5808f27493f805.s) | 3,938.214 | 1,566.660 | 2,292.565 |
| [`__13.opt.f34005fa193cffb1.s`](opt/__13.opt.f34005fa193cffb1.s) | 3,994.980 | 1,551.170 | 2,230.725 |
| [`__14.opt.07029129cce5de93.s`](opt/__14.opt.07029129cce5de93.s) | 3,779.563 | 1,487.076 | 2,537.237 |
| [`__14.opt.414337818a145384.s`](opt/__14.opt.414337818a145384.s) | 3,790.253 | 1,504.025 | 2,449.374 |
| [`__15.opt.ffe761de0ef6afff.s`](opt/__15.opt.ffe761de0ef6afff.s) | 3,734.408 | 1,533.544 | 2,239.254 |
| [`__15.opt.8b71fb5edbbaab6f.s`](opt/__15.opt.8b71fb5edbbaab6f.s) | 3,723.349 | 1,522.532 | 2,286.857 |
