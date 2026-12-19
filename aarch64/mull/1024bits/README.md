# mul1024

## ABI

Registers `x0` (`out`), `x1` (`a`), `x2` (`b`) carry the arguments in order under
AAPCS64. All arguments are buffer pointers.

```c
void mul1024(uint64_t out[32], const uint64_t a[16], const uint64_t b[16]);
```

The operands are unsigned 1024-bit integers in little-endian 64-bit limbs.

### Preconditions

- `a` and `b` each provide 16 readable limbs. `out` provides 32 writable limbs. All
  three buffers are disjoint and eight-byte aligned.

### Postconditions

- `out` receives all 32 limbs of the full 2048-bit unsigned product $AB$. Both inputs
  and AAPCS64 callee-saved state are preserved.

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__36.opt.6c76193c2f5d4851.s`](opt/__36.opt.6c76193c2f5d4851.s) | **382.513** |
| Apple M4 P-core | [`__39.opt.4719761f720ef3df.s`](opt/__39.opt.4719761f720ef3df.s) | **162.741** |
| Apple M4 E-core | [`__40.opt.20a5cce4c1649ef9.s`](opt/__40.opt.20a5cce4c1649ef9.s) | **309.287** |

\* Historical M4 measurements used `x29` as scratch. The current M4 runner rejects these kernels to preserve the [Apple frame pointer](https://developer.apple.com/documentation/xcode/writing-arm64-code-for-apple-platforms).

## Archived assembly cycle counts

Hardware columns report independent-call medians or matched measurements.

| Archived assembly | Cortex-A76 hardware cycles/call | Apple M4 P-core PMU cycles/call | Apple M4 E-core PMU cycles/call |
| --- | ---: | ---: | ---: |
| [`__0.opt.fb50b7ab5ace63d3.s`](opt/__0.opt.fb50b7ab5ace63d3.s) | 1,792.012 | 317.591 | 538.504 |
| [`__1.opt.1581ce8c2cd20d65.s`](opt/__1.opt.1581ce8c2cd20d65.s) | 1,346.630 | 425.468 | 747.347 |
| [`__2.opt.b8f394e480eac653.s`](opt/__2.opt.b8f394e480eac653.s) | 1,349.636 | 430.000 | 771.889 |
| [`__3.opt.cf88425243a2f7b6.s`](opt/__3.opt.cf88425243a2f7b6.s) | 1,345.347 | 396.154 | 702.173 |
| [`__4.opt.a4fff9f5ec3456f9.s`](opt/__4.opt.a4fff9f5ec3456f9.s) | 1,174.356 | 446.734 | 845.358 |
| [`__5.opt.ecf4d69e51f78772.s`](opt/__5.opt.ecf4d69e51f78772.s) | 847.205 | 360.983 | 831.869 |
| [`__6.opt.a9a67ab1bd02f186.s`](opt/__6.opt.a9a67ab1bd02f186.s) | 1,345.031 | 595.154 | 1,007.526 |
| [`__7.opt.39328bb2fbb88cc4.s`](opt/__7.opt.39328bb2fbb88cc4.s) | 829.747 | 318.006 | 827.672 |
| [`__8.opt.2ac21db5a03961cd.s`](opt/__8.opt.2ac21db5a03961cd.s) | 823.928 | 315.225 | 819.888 |
| [`__9.opt.4d547c5e0aa692fd.s`](opt/__9.opt.4d547c5e0aa692fd.s) | 1,179.452 | 479.312 | 874.609 |
| [`__10.opt.2137e382002d2ab4.s`](opt/__10.opt.2137e382002d2ab4.s) | 1,518.747 | 705.325 | 1,257.182 |
| [`__11.opt.41995cbf2cf0fc94.s`](opt/__11.opt.41995cbf2cf0fc94.s) | 802.810 | 247.902 | 820.232 |
| [`__12.opt.194decdf961f0bdc.s`](opt/__12.opt.194decdf961f0bdc.s) | 750.718 | 236.791 | 762.188 |
| [`__13.opt.149b5e6ffc997c37.s`](opt/__13.opt.149b5e6ffc997c37.s) | 5,852.653 | 1,457.812 | 2,360.543 |
| [`__14.opt.cd4ef0ba65876219.s`](opt/__14.opt.cd4ef0ba65876219.s) | 5,756.365 | 1,425.568 | 2,289.480 |
| [`__15.opt.6f4c48725588fbd3.s`](opt/__15.opt.6f4c48725588fbd3.s) | 5,616.463 | 1,386.350 | 2,217.018 |
| [`__16.opt.8e7b0d5c7b479dc1.s`](opt/__16.opt.8e7b0d5c7b479dc1.s) | 5,487.398 | 1,375.354 | 2,174.158 |
| [`__17.opt.1bc0c0ff61e3994c.s`](opt/__17.opt.1bc0c0ff61e3994c.s) | 5,317.497 | 1,263.126 | 2,015.308 |
| [`__18.opt.7f34158f23ceb7e8.s`](opt/__18.opt.7f34158f23ceb7e8.s) | 5,877.653 | 1,364.982 | 2,337.528 |
| [`__19.opt.8d1052d2f4417cea.s`](opt/__19.opt.8d1052d2f4417cea.s) | 5,459.199 | 1,305.762 | 2,019.896 |
| [`__20.opt.2cab5bcf0081220c.s`](opt/__20.opt.2cab5bcf0081220c.s) | 3,823.349 | 887.983 | 1,492.301 |
| [`__21.opt.a2574a33f477c936.s`](opt/__21.opt.a2574a33f477c936.s) | 2,693.699 | 603.971 | 996.460 |
| [`__22.opt.7e1a8c3f471c66f3.s`](opt/__22.opt.7e1a8c3f471c66f3.s) | 1,787.477 | 385.823 | 760.010 |
| [`__23.opt.7ae3899c42d17d52.s`](opt/__23.opt.7ae3899c42d17d52.s) | 1,774.217 | 378.534 | 716.475 |
| [`__24.opt.1390fc890c3f7c6a.s`](opt/__24.opt.1390fc890c3f7c6a.s) | 5,696.995 | 1,395.910 | 2,361.649 |
| [`__25.opt.447cbc5782fba4b1.s`](opt/__25.opt.447cbc5782fba4b1.s) | 5,249.906 | 1,252.401 | 1,921.023 |
| [`__26.opt.fb90bafd5fd9733e.s`](opt/__26.opt.fb90bafd5fd9733e.s) | 6,049.315 | 1,523.042 | 2,351.150 |
| [`__27.opt.4fab59e6ebde71a4.s`](opt/__27.opt.4fab59e6ebde71a4.s) | 5,248.471 | 1,243.092 | 1,989.045 |
| [`__28.opt.ddacfbc17107fea1.s`](opt/__28.opt.ddacfbc17107fea1.s) | 5,662.126 | 1,381.870 | 2,374.664 |
| [`__29.opt.4a00db9dc56ad404.s`](opt/__29.opt.4a00db9dc56ad404.s) | 668.946 | 274.237 | 429.258 |
| [`__29.opt.c6e4fc49b6cba4ae.s`](opt/__29.opt.c6e4fc49b6cba4ae.s) | 663.735 | 267.666 | 423.756 |
| [`__30.opt.466de47fce9451c8.s`](opt/__30.opt.466de47fce9451c8.s) | 626.619 | 278.794 | 416.298 |
| [`__30.opt.3987942debb61d51.s`](opt/__30.opt.3987942debb61d51.s) | 636.866 | 268.463 | 407.652 |
| [`__31.opt.4d092e03796b4b8d.s`](opt/__31.opt.4d092e03796b4b8d.s) | 612.764 | 326.423 | 575.046 |
| [`__30.opt.151ba5cc7a57c904.s`](opt/__30.opt.151ba5cc7a57c904.s) | 611.020 | 269.545 | 417.570 |
| [`__32.opt.eafd49b44bddf70e.s`](opt/__32.opt.eafd49b44bddf70e.s) | 440.810 | 202.042* | 393.469* |
| [`__33.opt.bfbea8c7334554c9.s`](opt/__33.opt.bfbea8c7334554c9.s) | 409.388 | 189.506* | 366.548* |
| [`__34.opt.414e07d27ffbbd25.s`](opt/__34.opt.414e07d27ffbbd25.s) | 394.494 | 168.193* | 332.522* |
| [`__35.opt.e1cf7899ecf205c6.s`](opt/__35.opt.e1cf7899ecf205c6.s) | 385.428 | 170.733* | 323.797* |
| [`__36.opt.6c76193c2f5d4851.s`](opt/__36.opt.6c76193c2f5d4851.s) | 382.513 | 166.956* | 321.644* |
| [`__37.opt.574c7feb3c01e028.s`](opt/__37.opt.574c7feb3c01e028.s) | 391.684 | 162.999 | 331.265 |
| [`__38.opt.7dc0eb92c5d3edf6.s`](opt/__38.opt.7dc0eb92c5d3edf6.s) | 552.821 | 184.621 | 309.501 |
| [`__39.opt.4719761f720ef3df.s`](opt/__39.opt.4719761f720ef3df.s) | 394.968 | 162.741 | 330.519 |
| [`__40.opt.20a5cce4c1649ef9.s`](opt/__40.opt.20a5cce4c1649ef9.s) | 552.899 | 184.710 | 309.287 |
