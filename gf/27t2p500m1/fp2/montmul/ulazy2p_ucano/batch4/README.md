# fe27t2p500m1_xp2a1_montmul4_ulazy2p_ucano

## ABI

Registers `x0` (`out`), `x1` (`a`), `x2` (`b`) carry the arguments in order under
AAPCS64. All arguments are buffer pointers.

```c
void fe27t2p500m1_xp2a1_montmul4_ulazy2p_ucano(
    uint64_t out[64],
    const uint64_t a[64],
    const uint64_t b[64]);
```

Work in $\mathbb F_p[i]$ with $p=27\cdot 2^{500} - 1$ and $i^2=-1$. An Fp2 element
stores the real coefficient followed by the coefficient of $i$, with 8 little-endian
64-bit limbs each. The Montgomery radix is $R=2^{512}$.

### Preconditions

- Each pointer covers 512 valid bytes, readable for input and writable for output, with
  eight-byte alignment. Buffer pairs may have identical start addresses or be disjoint.
- Each buffer contains four consecutive Fp2 elements of 128 bytes each.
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
| Cortex-A76 | [`__2.opt.774a72ca7e55c076.s`](opt/__2.opt.774a72ca7e55c076.s) | **2,222.238** |
| Apple M4 P-core | [`__2.opt.d22c79deb3a7b7b3.s`](opt/__2.opt.d22c79deb3a7b7b3.s) | **743.210** |
| Apple M4 E-core | [`__2.opt.774a72ca7e55c076.s`](opt/__2.opt.774a72ca7e55c076.s) | **1,213.957** |

## Archived assembly cycle counts

Each entry gives the median number of hardware cycles per independent call,
including call and loop overhead. One call computes four independent products.

| Archived assembly | Cortex-A76 hardware cycles/call | Apple M4 P-core PMU cycles/call | Apple M4 E-core PMU cycles/call |
| --- | ---: | ---: | ---: |
| [`__0.opt.c2ac620ff3afe3eb.s`](opt/__0.opt.c2ac620ff3afe3eb.s) | 3,532.808 | 1,214.344 | 2,693.968 |
| [`__0.opt.8af1502d56222bf9.s`](opt/__0.opt.8af1502d56222bf9.s) | 3,388.943 | 1,224.897 | 2,636.539 |
| [`__1.opt.db3bb2d2694808ef.s`](opt/__1.opt.db3bb2d2694808ef.s) | 2,324.418 | 768.889 | 1,376.584 |
| [`__1.opt.ff689c9788e7a0c8.s`](opt/__1.opt.ff689c9788e7a0c8.s) | 2,415.118 | 764.506 | 1,396.305 |
| [`__2.opt.d22c79deb3a7b7b3.s`](opt/__2.opt.d22c79deb3a7b7b3.s) | 2,373.879 | 743.210 | 1,339.315 |
| [`__2.opt.774a72ca7e55c076.s`](opt/__2.opt.774a72ca7e55c076.s) | 2,222.238 | 747.730 | 1,213.957 |
| [`__3.opt.c7560f3aefe21f93.s`](opt/__3.opt.c7560f3aefe21f93.s) | 2,228.133 | 750.722 | 1,235.286 |
| [`__3.opt.c8106ea524d5efa6.s`](opt/__3.opt.c8106ea524d5efa6.s) | 2,372.597 | 746.740 | 1,337.373 |
| [`__4.opt.c98c77a07e3700a7.s`](opt/__4.opt.c98c77a07e3700a7.s) | 2,558.887 | 885.675 | 1,802.675 |
| [`__4.opt.2bf8e7f304cbefb6.s`](opt/__4.opt.2bf8e7f304cbefb6.s) | 2,801.965 | 875.543 | 1,932.489 |
| [`__5.opt.07a797a2290a1c10.s`](opt/__5.opt.07a797a2290a1c10.s) | 2,580.816 | 842.454 | 1,497.803 |
| [`__5.opt.836ef415e1fee179.s`](opt/__5.opt.836ef415e1fee179.s) | 2,369.456 | 839.008 | 1,416.946 |
| [`__6.opt.9f3803b649ca41c4.s`](opt/__6.opt.9f3803b649ca41c4.s) | 4,048.743 | 1,062.889 | 2,074.918 |
| [`__6.opt.e78b7f2a8a5d8271.s`](opt/__6.opt.e78b7f2a8a5d8271.s) | 3,849.588 | 1,058.268 | 1,978.794 |
| [`__7.opt.b8b876881d6b742e.s`](opt/__7.opt.b8b876881d6b742e.s) | 3,772.747 | 1,015.756 | 1,992.555 |
| [`__7.opt.08ba49c17c8181d9.s`](opt/__7.opt.08ba49c17c8181d9.s) | 3,870.999 | 1,012.867 | 1,995.876 |
| [`__8.opt.ffc861013853d2f8.s`](opt/__8.opt.ffc861013853d2f8.s) | 3,938.664 | 1,203.748 | 2,162.384 |
| [`__8.opt.2778e5bbaafe4820.s`](opt/__8.opt.2778e5bbaafe4820.s) | 3,552.355 | 1,192.222 | 1,947.015 |
| [`__9.opt.3432a29f09e19220.s`](opt/__9.opt.3432a29f09e19220.s) | 3,340.360 | 860.038 | 1,679.403 |
| [`__9.opt.717c710446c4a04d.s`](opt/__9.opt.717c710446c4a04d.s) | 3,295.258 | 860.212 | 1,695.993 |
| [`__10.opt.4fb9f5f570a33fbb.s`](opt/__10.opt.4fb9f5f570a33fbb.s) | 2,607.012 | 902.850 | 1,448.578 |
| [`__10.opt.eee58d845f8bd87d.s`](opt/__10.opt.eee58d845f8bd87d.s) | 2,572.259 | 904.804 | 1,409.397 |
| [`__11.opt.4b8be8cd17d7c1ac.s`](opt/__11.opt.4b8be8cd17d7c1ac.s) | 2,504.885 | 913.019 | 1,688.063 |
| [`__11.opt.02888016f7624b0c.s`](opt/__11.opt.02888016f7624b0c.s) | 2,791.500 | 906.738 | 1,852.179 |
| [`__12.opt.57f2525fcdd741d2.s`](opt/__12.opt.57f2525fcdd741d2.s) | 2,246.108 | 745.073 | 1,271.005 |
| [`__12.opt.a2b73ba7b1088727.s`](opt/__12.opt.a2b73ba7b1088727.s) | 2,368.384 | 742.722 | 1,340.263 |
| [`__13.opt.94b8d3424e923961.s`](opt/__13.opt.94b8d3424e923961.s) | 3,463.667 | 1,182.657 | 2,205.079 |
| [`__13.opt.9c47e4921e60c5ac.s`](opt/__13.opt.9c47e4921e60c5ac.s) | 3,456.016 | 1,174.699 | 2,203.826 |
| [`__14.opt.53d19ac64c5bb35e.s`](opt/__14.opt.53d19ac64c5bb35e.s) | 3,355.859 | 1,255.650 | 2,308.548 |
| [`__14.opt.1f5806dc6401d782.s`](opt/__14.opt.1f5806dc6401d782.s) | 3,367.035 | 1,263.614 | 2,306.065 |
| [`__15.opt.4f0f98d300dc08cb.s`](opt/__15.opt.4f0f98d300dc08cb.s) | 2,406.887 | 765.204 | 1,404.116 |
| [`__15.opt.293d228254d880ce.s`](opt/__15.opt.293d228254d880ce.s) | 2,333.903 | 763.511 | 1,392.979 |
