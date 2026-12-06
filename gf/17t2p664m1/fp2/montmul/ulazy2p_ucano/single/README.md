# fe17t2p664m1_xp2a1_montmul_ulazy2p_ucano

## ABI

Registers `x0` (`out`), `x1` (`a`), `x2` (`b`) carry the arguments in order under
AAPCS64. All arguments are buffer pointers.

```c
void fe17t2p664m1_xp2a1_montmul_ulazy2p_ucano(
    uint64_t out[22],
    const uint64_t a[22],
    const uint64_t b[22]);
```

Work in $\mathbb F_p[i]$ with $p=17\cdot 2^{664} - 1$ and $i^2=-1$. An Fp2 element
stores the real coefficient followed by the coefficient of $i$, with 11 little-endian
64-bit limbs each. The Montgomery radix is $R=2^{704}$.

### Preconditions

- Each pointer covers 176 valid bytes, readable for input and writable for output, with
  eight-byte alignment. Buffer pairs may have identical start addresses or be disjoint.
- Each input coefficient is an unsigned integer in $[0,2p)$.

### Postconditions

- The output is congruent to $ABR^{-1}$ modulo $p$, with each output coefficient in
  $[0,p)$. The result uses the input values at entry, including for exact aliases.
- The function writes the full output buffer. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Fastest measured assembly

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__23.opt.4c7826098b52f3d0.s`](opt/__23.opt.4c7826098b52f3d0.s) | **952.346** |
| Apple M4 P-core | [`__24.opt.2b962bb61d413dc9.s`](opt/__24.opt.2b962bb61d413dc9.s) | **344.606** |

## Archived assembly cycle counts

Hardware columns report independent-call medians or matched measurements.
An em dash marks an unavailable measurement.

| Archived assembly | Cortex-A76 hardware cycles/call | Apple M4 P-core PMU cycles/call |
| --- | ---: | ---: |
| [`__0.opt.203036bbf4405205.s`](opt/__0.opt.203036bbf4405205.s) | 1411.827 | [500.958693](../../../../../m4-pmu-ulazy2p.csv) |
| [`__0.opt.7858679e88748039.s`](opt/__0.opt.7858679e88748039.s) | — | [497.190273](../../../../../m4-pmu-ulazy2p.csv) |
| [`__1.opt.44b10360c2cf94e2.s`](opt/__1.opt.44b10360c2cf94e2.s) | — | [444.569509](../../../../../m4-pmu-ulazy2p.csv) |
| [`__1.opt.92d84bbe7d9f6c83.s`](opt/__1.opt.92d84bbe7d9f6c83.s) | 1355.198 | [455.164806](../../../../../m4-pmu-ulazy2p.csv) |
| [`__2.opt.180636c5d89550c1.s`](opt/__2.opt.180636c5d89550c1.s) | 1287.611 | [531.243429](../../../../../m4-pmu-ulazy2p.csv) |
| [`__2.opt.40909b8db8b55129.s`](opt/__2.opt.40909b8db8b55129.s) | — | [534.390316](../../../../../m4-pmu-ulazy2p.csv) |
| [`__3.opt.69f5f3c0a79d09dc.s`](opt/__3.opt.69f5f3c0a79d09dc.s) | — | [510.069138](../../../../../m4-pmu-ulazy2p.csv) |
| [`__3.opt.0b79afd66a8a31be.s`](opt/__3.opt.0b79afd66a8a31be.s) | 1215.015 | [511.960844](../../../../../m4-pmu-ulazy2p.csv) |
| [`__4.opt.a6e5ec1bdf1d6fa1.s`](opt/__4.opt.a6e5ec1bdf1d6fa1.s) | 1076.638 | [445.878825](../../../../../m4-pmu-ulazy2p.csv) |
| [`__4.opt.5ccb6d37d6c811f5.s`](opt/__4.opt.5ccb6d37d6c811f5.s) | — | [448.208136](../../../../../m4-pmu-ulazy2p.csv) |
| [`__5.opt.c2c07ef87cc7f144.s`](opt/__5.opt.c2c07ef87cc7f144.s) | 1049.903 | [437.644596](../../../../../m4-pmu-ulazy2p.csv) |
| [`__5.opt.57c5d0868a625513.s`](opt/__5.opt.57c5d0868a625513.s) | — | [437.576486](../../../../../m4-pmu-ulazy2p.csv) |
| [`__6.opt.b886b16993da58bb.s`](opt/__6.opt.b886b16993da58bb.s) | 1041.770 | [431.267840](../../../../../m4-pmu-ulazy2p.csv) |
| [`__6.opt.8717936f391ed897.s`](opt/__6.opt.8717936f391ed897.s) | — | [421.249314](../../../../../m4-pmu-ulazy2p.csv) |
| [`__7.opt.a774ccaf82dc3acb.s`](opt/__7.opt.a774ccaf82dc3acb.s) | — | [412.108514](../../../../../m4-pmu-ulazy2p.csv) |
| [`__7.opt.d69bd13bc87b86b0.s`](opt/__7.opt.d69bd13bc87b86b0.s) | 1030.936 | [411.326432](../../../../../m4-pmu-ulazy2p.csv) |
| [`__8.opt.4ff718374f3814b5.s`](opt/__8.opt.4ff718374f3814b5.s) | 1018.753 | [411.361233](../../../../../m4-pmu-ulazy2p.csv) |
| [`__8.opt.0fc1b87a126d9312.s`](opt/__8.opt.0fc1b87a126d9312.s) | — | [410.870380](../../../../../m4-pmu-ulazy2p.csv) |
| [`__9.opt.7b64c46c3378b419.s`](opt/__9.opt.7b64c46c3378b419.s) | — | [410.721409](../../../../../m4-pmu-ulazy2p.csv) |
| [`__9.opt.469c933992e2d03d.s`](opt/__9.opt.469c933992e2d03d.s) | 1029.740 | [414.527518](../../../../../m4-pmu-ulazy2p.csv) |
| [`__10.opt.977e6e793fece958.s`](opt/__10.opt.977e6e793fece958.s) | 1075.520 | [430.573346](../../../../../m4-pmu-ulazy2p.csv) |
| [`__10.opt.8194fc3d8e879d86.s`](opt/__10.opt.8194fc3d8e879d86.s) | — | [426.680230](../../../../../m4-pmu-ulazy2p.csv) |
| [`__11.opt.c98795c8e43885be.s`](opt/__11.opt.c98795c8e43885be.s) | 1021.930 | [411.794059](../../../../../m4-pmu-ulazy2p.csv) |
| [`__11.opt.3e2aed88a87a4f5b.s`](opt/__11.opt.3e2aed88a87a4f5b.s) | — | [414.326405](../../../../../m4-pmu-ulazy2p.csv) |
| [`__12.opt.241e308d89067139.s`](opt/__12.opt.241e308d89067139.s) | 1028.373 | [431.415232](../../../../../m4-pmu-ulazy2p.csv) |
| [`__12.opt.5947ff23f68f1ee1.s`](opt/__12.opt.5947ff23f68f1ee1.s) | — | [429.924356](../../../../../m4-pmu-ulazy2p.csv) |
| [`__13.opt.9481fb33c7dd463d.s`](opt/__13.opt.9481fb33c7dd463d.s) | 1112.334 | [411.284748](../../../../../m4-pmu-ulazy2p.csv) |
| [`__13.opt.6fd6cb4481690fc1.s`](opt/__13.opt.6fd6cb4481690fc1.s) | — | [409.244446](../../../../../m4-pmu-ulazy2p.csv) |
| [`__14.opt.ae9de45d71c459de.s`](opt/__14.opt.ae9de45d71c459de.s) | — | [439.693262](../../../../../m4-pmu-ulazy2p.csv) |
| [`__14.opt.d628f8e0b5f24059.s`](opt/__14.opt.d628f8e0b5f24059.s) | 1138.366 | [438.643486](../../../../../m4-pmu-ulazy2p.csv) |
| [`__15.opt.701ad20d41213c1f.s`](opt/__15.opt.701ad20d41213c1f.s) | 1014.620 | [401.171696](../../../../../m4-pmu-ulazy2p.csv) |
| [`__15.opt.9fbfdf614011182d.s`](opt/__15.opt.9fbfdf614011182d.s) | — | [402.167865](../../../../../m4-pmu-ulazy2p.csv) |
| [`__16.opt.ef6093ee1a10869e.s`](opt/__16.opt.ef6093ee1a10869e.s) | — | [440.409627](../../../../../m4-pmu-ulazy2p.csv) |
| [`__16.opt.fc0103ee4daa6ac6.s`](opt/__16.opt.fc0103ee4daa6ac6.s) | 1091.464 | [444.624671](../../../../../m4-pmu-ulazy2p.csv) |
| [`__17.opt.ad7803ba591c6778.s`](opt/__17.opt.ad7803ba591c6778.s) | — | [564.166309](../../../../../m4-pmu-ulazy2p.csv) |
| [`__17.opt.877d5b8fdadff7f8.s`](opt/__17.opt.877d5b8fdadff7f8.s) | 1070.940 | [572.717553](../../../../../m4-pmu-ulazy2p.csv) |
| [`__18.opt.b83d998edd4c35c1.s`](opt/__18.opt.b83d998edd4c35c1.s) | — | [400.678754](../../../../../m4-pmu-ulazy2p.csv) |
| [`__18.opt.1188164ba8fb6794.s`](opt/__18.opt.1188164ba8fb6794.s) | 995.469 | [394.787120](../../../../../m4-pmu-ulazy2p.csv) |
| [`__19.opt.007dd8d880ea7e3e.s`](opt/__19.opt.007dd8d880ea7e3e.s) | 1001.085 | [395.967417](../../../../../m4-pmu-ulazy2p.csv) |
| [`__19.opt.2c4df2db052b4fcb.s`](opt/__19.opt.2c4df2db052b4fcb.s) | — | [403.964193](../../../../../m4-pmu-ulazy2p.csv) |
| [`__20.opt.4f547a4548b04929.s`](opt/__20.opt.4f547a4548b04929.s) | — | [469.338883](../../../../../m4-pmu-ulazy2p.csv) |
| [`__20.opt.3e7afc9e3535da01.s`](opt/__20.opt.3e7afc9e3535da01.s) | 1046.504 | [472.512504](../../../../../m4-pmu-ulazy2p.csv) |
| [`__21.opt.3153bea3f96260a4.s`](opt/__21.opt.3153bea3f96260a4.s) | 959.108 | [391.313399](../../../../../m4-pmu-ulazy2p.csv) |
| [`__21.opt.23624b6103ebd151.s`](opt/__21.opt.23624b6103ebd151.s) | — | [390.773601](../../../../../m4-pmu-ulazy2p.csv) |
| [`__22.opt.7e0121959bbe8eef.s`](opt/__22.opt.7e0121959bbe8eef.s) | 1005.010 | [393.006251](../../../../../m4-pmu-ulazy2p.csv) |
| [`__22.opt.68f1f467d31c8a35.s`](opt/__22.opt.68f1f467d31c8a35.s) | — | [398.407019](../../../../../m4-pmu-ulazy2p.csv) |
| [`__23.opt.4c7826098b52f3d0.s`](opt/__23.opt.4c7826098b52f3d0.s) | 952.346 | [390.011344](../../../../../m4-pmu-ulazy2p.csv) |
| [`__23.opt.0b365bb5efbfb2e1.s`](opt/__23.opt.0b365bb5efbfb2e1.s) | — | [394.844211](../../../../../m4-pmu-ulazy2p.csv) |
| [`__24.opt.2b962bb61d413dc9.s`](opt/__24.opt.2b962bb61d413dc9.s) | — | [344.606](top/README.md#apple-m4-p-core-selection) |
