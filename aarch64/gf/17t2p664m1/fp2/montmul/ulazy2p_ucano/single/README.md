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

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__23.opt.0b365bb5efbfb2e1.s`](opt/__23.opt.0b365bb5efbfb2e1.s) | **944.935** |
| Apple M4 P-core | [`__24.opt.2b962bb61d413dc9.s`](opt/__24.opt.2b962bb61d413dc9.s) | **344.989** |
| Apple M4 E-core | [`__19.opt.2c4df2db052b4fcb.s`](opt/__19.opt.2c4df2db052b4fcb.s) | **590.607** |

## Archived assembly cycle counts

Each entry gives the median number of hardware cycles per independent call,
including call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call | Apple M4 P-core PMU cycles/call | Apple M4 E-core PMU cycles/call |
| --- | ---: | ---: | ---: |
| [`__0.opt.203036bbf4405205.s`](opt/__0.opt.203036bbf4405205.s) | 1,411.735 | 498.707 | 1,145.733 |
| [`__0.opt.7858679e88748039.s`](opt/__0.opt.7858679e88748039.s) | 1,416.523 | 496.591 | 1,137.990 |
| [`__1.opt.44b10360c2cf94e2.s`](opt/__1.opt.44b10360c2cf94e2.s) | 1,354.568 | 439.943 | 871.949 |
| [`__1.opt.92d84bbe7d9f6c83.s`](opt/__1.opt.92d84bbe7d9f6c83.s) | 1,355.508 | 449.625 | 896.098 |
| [`__2.opt.180636c5d89550c1.s`](opt/__2.opt.180636c5d89550c1.s) | 1,288.197 | 530.871 | 878.094 |
| [`__2.opt.40909b8db8b55129.s`](opt/__2.opt.40909b8db8b55129.s) | 1,346.039 | 532.391 | 856.538 |
| [`__3.opt.69f5f3c0a79d09dc.s`](opt/__3.opt.69f5f3c0a79d09dc.s) | 1,220.335 | 507.124 | 1,028.737 |
| [`__3.opt.0b79afd66a8a31be.s`](opt/__3.opt.0b79afd66a8a31be.s) | 1,214.886 | 510.647 | 1,026.829 |
| [`__4.opt.a6e5ec1bdf1d6fa1.s`](opt/__4.opt.a6e5ec1bdf1d6fa1.s) | 1,076.390 | 441.451 | 698.745 |
| [`__4.opt.5ccb6d37d6c811f5.s`](opt/__4.opt.5ccb6d37d6c811f5.s) | 1,139.536 | 445.321 | 675.420 |
| [`__5.opt.c2c07ef87cc7f144.s`](opt/__5.opt.c2c07ef87cc7f144.s) | 1,049.927 | 435.503 | 648.504 |
| [`__5.opt.57c5d0868a625513.s`](opt/__5.opt.57c5d0868a625513.s) | 1,100.926 | 433.051 | 665.347 |
| [`__6.opt.b886b16993da58bb.s`](opt/__6.opt.b886b16993da58bb.s) | 1,041.818 | 427.426 | 697.926 |
| [`__6.opt.8717936f391ed897.s`](opt/__6.opt.8717936f391ed897.s) | 1,078.351 | 419.008 | 646.546 |
| [`__7.opt.a774ccaf82dc3acb.s`](opt/__7.opt.a774ccaf82dc3acb.s) | 1,087.093 | 410.341 | 638.139 |
| [`__7.opt.d69bd13bc87b86b0.s`](opt/__7.opt.d69bd13bc87b86b0.s) | 1,031.332 | 409.605 | 631.629 |
| [`__8.opt.4ff718374f3814b5.s`](opt/__8.opt.4ff718374f3814b5.s) | 1,018.805 | 407.826 | 644.511 |
| [`__8.opt.0fc1b87a126d9312.s`](opt/__8.opt.0fc1b87a126d9312.s) | 1,079.089 | 408.788 | 639.019 |
| [`__9.opt.7b64c46c3378b419.s`](opt/__9.opt.7b64c46c3378b419.s) | 1,084.441 | 407.445 | 638.041 |
| [`__9.opt.469c933992e2d03d.s`](opt/__9.opt.469c933992e2d03d.s) | 1,029.323 | 411.547 | 643.581 |
| [`__10.opt.977e6e793fece958.s`](opt/__10.opt.977e6e793fece958.s) | 1,075.548 | 423.308 | 679.680 |
| [`__10.opt.8194fc3d8e879d86.s`](opt/__10.opt.8194fc3d8e879d86.s) | 1,124.769 | 419.181 | 667.576 |
| [`__11.opt.c98795c8e43885be.s`](opt/__11.opt.c98795c8e43885be.s) | 1,021.774 | 406.342 | 626.401 |
| [`__11.opt.3e2aed88a87a4f5b.s`](opt/__11.opt.3e2aed88a87a4f5b.s) | 1,079.004 | 408.391 | 637.299 |
| [`__12.opt.241e308d89067139.s`](opt/__12.opt.241e308d89067139.s) | 1,028.462 | 426.955 | 634.468 |
| [`__12.opt.5947ff23f68f1ee1.s`](opt/__12.opt.5947ff23f68f1ee1.s) | 1,084.816 | 424.048 | 633.228 |
| [`__13.opt.9481fb33c7dd463d.s`](opt/__13.opt.9481fb33c7dd463d.s) | 1,112.361 | 409.915 | 656.357 |
| [`__13.opt.6fd6cb4481690fc1.s`](opt/__13.opt.6fd6cb4481690fc1.s) | 1,141.098 | 407.115 | 640.513 |
| [`__14.opt.ae9de45d71c459de.s`](opt/__14.opt.ae9de45d71c459de.s) | 1,160.931 | 435.136 | 674.780 |
| [`__14.opt.d628f8e0b5f24059.s`](opt/__14.opt.d628f8e0b5f24059.s) | 1,138.889 | 439.311 | 675.211 |
| [`__15.opt.701ad20d41213c1f.s`](opt/__15.opt.701ad20d41213c1f.s) | 1,014.308 | 400.428 | 633.277 |
| [`__15.opt.9fbfdf614011182d.s`](opt/__15.opt.9fbfdf614011182d.s) | 1,073.128 | 401.348 | 634.196 |
| [`__16.opt.ef6093ee1a10869e.s`](opt/__16.opt.ef6093ee1a10869e.s) | 1,124.728 | 435.592 | 704.146 |
| [`__16.opt.fc0103ee4daa6ac6.s`](opt/__16.opt.fc0103ee4daa6ac6.s) | 1,091.230 | 444.724 | 719.645 |
| [`__17.opt.ad7803ba591c6778.s`](opt/__17.opt.ad7803ba591c6778.s) | 1,125.264 | 560.746 | 732.057 |
| [`__17.opt.877d5b8fdadff7f8.s`](opt/__17.opt.877d5b8fdadff7f8.s) | 1,070.916 | 569.859 | 714.977 |
| [`__18.opt.b83d998edd4c35c1.s`](opt/__18.opt.b83d998edd4c35c1.s) | 1,061.508 | 396.719 | 637.940 |
| [`__18.opt.1188164ba8fb6794.s`](opt/__18.opt.1188164ba8fb6794.s) | 995.700 | 392.275 | 640.497 |
| [`__19.opt.007dd8d880ea7e3e.s`](opt/__19.opt.007dd8d880ea7e3e.s) | 1,000.667 | 390.750 | 601.588 |
| [`__19.opt.2c4df2db052b4fcb.s`](opt/__19.opt.2c4df2db052b4fcb.s) | 1,009.535 | 392.684 | 590.607 |
| [`__20.opt.4f547a4548b04929.s`](opt/__20.opt.4f547a4548b04929.s) | 1,080.238 | 468.526 | 688.286 |
| [`__20.opt.3e7afc9e3535da01.s`](opt/__20.opt.3e7afc9e3535da01.s) | 1,046.247 | 473.778 | 710.200 |
| [`__21.opt.3153bea3f96260a4.s`](opt/__21.opt.3153bea3f96260a4.s) | 959.150 | 388.634 | 604.775 |
| [`__21.opt.23624b6103ebd151.s`](opt/__21.opt.23624b6103ebd151.s) | 955.773 | 393.205 | 606.856 |
| [`__22.opt.7e0121959bbe8eef.s`](opt/__22.opt.7e0121959bbe8eef.s) | 1,005.156 | 390.602 | 640.474 |
| [`__22.opt.68f1f467d31c8a35.s`](opt/__22.opt.68f1f467d31c8a35.s) | 1,067.060 | 395.039 | 630.513 |
| [`__23.opt.4c7826098b52f3d0.s`](opt/__23.opt.4c7826098b52f3d0.s) | 952.556 | 389.408 | 619.644 |
| [`__23.opt.0b365bb5efbfb2e1.s`](opt/__23.opt.0b365bb5efbfb2e1.s) | 944.935 | 389.919 | 597.832 |
| [`__24.opt.2b962bb61d413dc9.s`](opt/__24.opt.2b962bb61d413dc9.s) | 1,005.694 | 344.989 | 617.031 |
