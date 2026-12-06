# Fp2 batch4 Montgomery multiplication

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

## Fastest measured assembly

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__2.opt.774a72ca7e55c076.s`](opt/__2.opt.774a72ca7e55c076.s) | **2221.488** |
| Apple M4 P-core | [`__2.opt.d22c79deb3a7b7b3.s`](opt/__2.opt.d22c79deb3a7b7b3.s) | **744.472** |

## Archived assembly cycle counts

Hardware columns report independent-call medians or matched measurements.
An em dash marks an unavailable measurement.

| Archived assembly | Cortex-A76 hardware cycles/call | Apple M4 P-core PMU cycles/call |
| --- | ---: | ---: |
| [`__0.opt.c2ac620ff3afe3eb.s`](opt/__0.opt.c2ac620ff3afe3eb.s) | — | [1214.710378](../../../../../m4-pmu-ulazy2p.csv) |
| [`__0.opt.8af1502d56222bf9.s`](opt/__0.opt.8af1502d56222bf9.s) | [3388.900](../../../../../README.md#fp2-batch4-montgomery-baselines) | [1223.424326](../../../../../m4-pmu-ulazy2p.csv) |
| [`__1.opt.db3bb2d2694808ef.s`](opt/__1.opt.db3bb2d2694808ef.s) | 2324.511 | [767.456421](../../../../../m4-pmu-ulazy2p.csv) |
| [`__1.opt.ff689c9788e7a0c8.s`](opt/__1.opt.ff689c9788e7a0c8.s) | — | [767.468151](../../../../../m4-pmu-ulazy2p.csv) |
| [`__2.opt.d22c79deb3a7b7b3.s`](opt/__2.opt.d22c79deb3a7b7b3.s) | — | [744.472](top/README.md#correctness-and-benchmark) |
| [`__2.opt.774a72ca7e55c076.s`](opt/__2.opt.774a72ca7e55c076.s) | 2221.488 | [749.689573](../../../../../m4-pmu-ulazy2p.csv) |
| [`__3.opt.c7560f3aefe21f93.s`](opt/__3.opt.c7560f3aefe21f93.s) | 2228.183 | [753.502308](../../../../../m4-pmu-ulazy2p.csv) |
| [`__3.opt.c8106ea524d5efa6.s`](opt/__3.opt.c8106ea524d5efa6.s) | — | [747.724994](../../../../../m4-pmu-ulazy2p.csv) |
| [`__4.opt.c98c77a07e3700a7.s`](opt/__4.opt.c98c77a07e3700a7.s) | 2558.729 | [891.389644](../../../../../m4-pmu-ulazy2p.csv) |
| [`__4.opt.2bf8e7f304cbefb6.s`](opt/__4.opt.2bf8e7f304cbefb6.s) | — | [880.495180](../../../../../m4-pmu-ulazy2p.csv) |
| [`__5.opt.07a797a2290a1c10.s`](opt/__5.opt.07a797a2290a1c10.s) | — | [850.948194](../../../../../m4-pmu-ulazy2p.csv) |
| [`__5.opt.836ef415e1fee179.s`](opt/__5.opt.836ef415e1fee179.s) | 2370.047 | [846.042864](../../../../../m4-pmu-ulazy2p.csv) |
| [`__6.opt.9f3803b649ca41c4.s`](opt/__6.opt.9f3803b649ca41c4.s) | — | [1066.495865](../../../../../m4-pmu-ulazy2p.csv) |
| [`__6.opt.e78b7f2a8a5d8271.s`](opt/__6.opt.e78b7f2a8a5d8271.s) | 3847.692 | [1062.753324](../../../../../m4-pmu-ulazy2p.csv) |
| [`__7.opt.b8b876881d6b742e.s`](opt/__7.opt.b8b876881d6b742e.s) | 3771.466 | [1027.890037](../../../../../m4-pmu-ulazy2p.csv) |
| [`__7.opt.08ba49c17c8181d9.s`](opt/__7.opt.08ba49c17c8181d9.s) | — | [1023.528063](../../../../../m4-pmu-ulazy2p.csv) |
| [`__8.opt.ffc861013853d2f8.s`](opt/__8.opt.ffc861013853d2f8.s) | — | [1204.125985](../../../../../m4-pmu-ulazy2p.csv) |
| [`__8.opt.2778e5bbaafe4820.s`](opt/__8.opt.2778e5bbaafe4820.s) | 3553.177 | [1192.184564](../../../../../m4-pmu-ulazy2p.csv) |
| [`__9.opt.3432a29f09e19220.s`](opt/__9.opt.3432a29f09e19220.s) | — | [863.889306](../../../../../m4-pmu-ulazy2p.csv) |
| [`__9.opt.717c710446c4a04d.s`](opt/__9.opt.717c710446c4a04d.s) | 3296.492 | [862.090388](../../../../../m4-pmu-ulazy2p.csv) |
| [`__10.opt.4fb9f5f570a33fbb.s`](opt/__10.opt.4fb9f5f570a33fbb.s) | — | [905.877843](../../../../../m4-pmu-ulazy2p.csv) |
| [`__10.opt.eee58d845f8bd87d.s`](opt/__10.opt.eee58d845f8bd87d.s) | 2572.492 | [906.656661](../../../../../m4-pmu-ulazy2p.csv) |
| [`__11.opt.4b8be8cd17d7c1ac.s`](opt/__11.opt.4b8be8cd17d7c1ac.s) | 2504.650 | [919.895731](../../../../../m4-pmu-ulazy2p.csv) |
| [`__11.opt.02888016f7624b0c.s`](opt/__11.opt.02888016f7624b0c.s) | — | [911.637670](../../../../../m4-pmu-ulazy2p.csv) |
| [`__12.opt.57f2525fcdd741d2.s`](opt/__12.opt.57f2525fcdd741d2.s) | 2245.498 | [748.861599](../../../../../m4-pmu-ulazy2p.csv) |
| [`__12.opt.a2b73ba7b1088727.s`](opt/__12.opt.a2b73ba7b1088727.s) | — | [752.263779](../../../../../m4-pmu-ulazy2p.csv) |
| [`__13.opt.94b8d3424e923961.s`](opt/__13.opt.94b8d3424e923961.s) | — | [1173.276990](../../../../../m4-pmu-ulazy2p.csv) |
| [`__13.opt.9c47e4921e60c5ac.s`](opt/__13.opt.9c47e4921e60c5ac.s) | 3455.965 | [1176.220295](../../../../../m4-pmu-ulazy2p.csv) |
| [`__14.opt.53d19ac64c5bb35e.s`](opt/__14.opt.53d19ac64c5bb35e.s) | 3356.258 | [1253.729405](../../../../../m4-pmu-ulazy2p.csv) |
| [`__14.opt.1f5806dc6401d782.s`](opt/__14.opt.1f5806dc6401d782.s) | — | [1258.806812](../../../../../m4-pmu-ulazy2p.csv) |
| [`__15.opt.4f0f98d300dc08cb.s`](opt/__15.opt.4f0f98d300dc08cb.s) | — | [767.946661](../../../../../m4-pmu-ulazy2p.csv) |
| [`__15.opt.293d228254d880ce.s`](opt/__15.opt.293d228254d880ce.s) | 2334.380 | [767.988929](../../../../../m4-pmu-ulazy2p.csv) |
