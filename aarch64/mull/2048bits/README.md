# mul2048

## ABI

Registers `x0` (`out`), `x1` (`a`), `x2` (`b`) carry the arguments in order under
AAPCS64. All arguments are buffer pointers.

```c
void mul2048(uint64_t out[64], const uint64_t a[32], const uint64_t b[32]);
```

The operands are unsigned 2048-bit integers in little-endian 64-bit limbs.

### Preconditions

- `a` and `b` each provide 32 readable limbs. `out` provides 64 writable limbs. All
  three buffers are disjoint and eight-byte aligned.

### Postconditions

- `out` receives all 64 limbs of the full 4096-bit unsigned product $AB$. Both inputs
  and AAPCS64 callee-saved state are preserved.

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__17.opt.8e8e951e5fdb65dd.s`](opt/__17.opt.8e8e951e5fdb65dd.s) | **1,124.109** |
| Apple M4 P-core | [`__20.opt.f4ee7b5bd7d255cc.s`](opt/__20.opt.f4ee7b5bd7d255cc.s) | **496.956** |
| Apple M4 E-core | [`__21.opt.2f5ce5147f4777ba.s`](opt/__21.opt.2f5ce5147f4777ba.s) | **895.840** |

\* Historical M4 measurements used `x29` as scratch. The current M4 runner rejects these kernels to preserve the [Apple frame pointer](https://developer.apple.com/documentation/xcode/writing-arm64-code-for-apple-platforms).

## Archived assembly cycle counts

Hardware columns report independent-call medians or matched measurements.

| Archived assembly | Cortex-A76 hardware cycles/call | Apple M4 P-core PMU cycles/call | Apple M4 E-core PMU cycles/call |
| --- | ---: | ---: | ---: |
| [`__0.opt.9b2c6acfece9a204.s`](opt/__0.opt.9b2c6acfece9a204.s) | 7,168.986 | 1,242.540 | 2,184.231 |
| [`__1.opt.eec7d569353c8a27.s`](opt/__1.opt.eec7d569353c8a27.s) | 2,608.840 | 899.001 | 2,556.732 |
| [`__2.opt.9555994ae8d6207c.s`](opt/__2.opt.9555994ae8d6207c.s) | 2,682.084 | 1,035.252 | 2,309.594 |
| [`__3.opt.fc119e25bdebf15c.s`](opt/__3.opt.fc119e25bdebf15c.s) | 2,999.889 | 1,323.645 | 3,344.860 |
| [`__4.opt.f6cc1a5c7b6e3f18.s`](opt/__4.opt.f6cc1a5c7b6e3f18.s) | 2,801.042 | 987.038 | 2,280.726 |
| [`__5.opt.1f2780d7b85cf894.s`](opt/__5.opt.1f2780d7b85cf894.s) | 7,168.904 | 915.507 | 2,316.934 |
| [`__6.opt.ecf4b2513197618a.s`](opt/__6.opt.ecf4b2513197618a.s) | 5,390.174 | 1,719.485 | 3,707.474 |
| [`__7.opt.80fdfb1097cf77f3.s`](opt/__7.opt.80fdfb1097cf77f3.s) | 2,609.959 | 1,003.242 | 2,236.387 |
| [`__8.opt.3ac6816ffd37f2c8.s`](opt/__8.opt.3ac6816ffd37f2c8.s) | 2,560.286 | 888.806 | 2,524.303 |
| [`__9.opt.24ce9369e2ed13ff.s`](opt/__9.opt.24ce9369e2ed13ff.s) | 2,655.712 | 887.282 | 2,201.435 |
| [`__10.opt.1ccf5837031c3a0a.s`](opt/__10.opt.1ccf5837031c3a0a.s) | 2,006.527 | 1,052.765 | 1,885.495 |
| [`__11.opt.ced24dfc23e27ba9.s`](opt/__11.opt.ced24dfc23e27ba9.s) | 1,887.521 | 979.408 | 1,721.881 |
| [`__12.opt.a773e1f26fc780df.s`](opt/__12.opt.a773e1f26fc780df.s) | 1,867.691 | 888.350 | 1,635.498 |
| [`__13.opt.a00c637cd04fa469.s`](opt/__13.opt.a00c637cd04fa469.s) | 1,831.178 | 881.450 | 1,645.197 |
| [`__14.opt.cb9135d6735fe35f.s`](opt/__14.opt.cb9135d6735fe35f.s) | 1,825.481 | 867.208 | 1,650.102 |
| [`__14.opt.572117c6b2eda062.s`](opt/__14.opt.572117c6b2eda062.s) | 1,818.124 | 873.892 | 1,651.107 |
| [`__14.opt.7019956cdf9f5117.s`](opt/__14.opt.7019956cdf9f5117.s) | 1,815.872 | 860.561 | 1,651.324 |
| [`__15.opt.28c06780c87686b0.s`](opt/__15.opt.28c06780c87686b0.s) | 1,205.544 | 570.149* | 1,144.238* |
| [`__16.opt.193d91e29fb08b7d.s`](opt/__16.opt.193d91e29fb08b7d.s) | 1,145.409 | 551.134* | 1,092.306* |
| [`__17.opt.8e8e951e5fdb65dd.s`](opt/__17.opt.8e8e951e5fdb65dd.s) | 1,124.109 | 511.926* | 952.638* |
| [`__18.opt.5d6ac8f3663cdafb.s`](opt/__18.opt.5d6ac8f3663cdafb.s) | 1,325.197 | 500.984 | 1,026.485 |
| [`__19.opt.3f8b94b0c18a90d7.s`](opt/__19.opt.3f8b94b0c18a90d7.s) | 1,617.918 | 572.918 | 897.313 |
| [`__20.opt.f4ee7b5bd7d255cc.s`](opt/__20.opt.f4ee7b5bd7d255cc.s) | 1,326.482 | 496.956 | 1,057.779 |
| [`__21.opt.2f5ce5147f4777ba.s`](opt/__21.opt.2f5ce5147f4777ba.s) | 1,619.942 | 572.305 | 895.840 |
