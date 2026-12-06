# Unsigned 1024-bit multiplication on Pi 5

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

## Fastest measured assembly

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__31.opt.4d092e03796b4b8d.s`](opt/__31.opt.4d092e03796b4b8d.s) | **612.764** |

## Archived assembly cycle counts

Hardware columns report independent-call medians or matched measurements.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.fb50b7ab5ace63d3.s`](opt/__0.opt.fb50b7ab5ace63d3.s) | 1792.012 |
| [`__1.opt.1581ce8c2cd20d65.s`](opt/__1.opt.1581ce8c2cd20d65.s) | 1346.630 |
| [`__2.opt.b8f394e480eac653.s`](opt/__2.opt.b8f394e480eac653.s) | 1349.636 |
| [`__3.opt.cf88425243a2f7b6.s`](opt/__3.opt.cf88425243a2f7b6.s) | 1345.347 |
| [`__4.opt.a4fff9f5ec3456f9.s`](opt/__4.opt.a4fff9f5ec3456f9.s) | 1174.356 |
| [`__5.opt.ecf4d69e51f78772.s`](opt/__5.opt.ecf4d69e51f78772.s) | 847.205 |
| [`__6.opt.a9a67ab1bd02f186.s`](opt/__6.opt.a9a67ab1bd02f186.s) | 1345.031 |
| [`__7.opt.39328bb2fbb88cc4.s`](opt/__7.opt.39328bb2fbb88cc4.s) | 829.747 |
| [`__8.opt.2ac21db5a03961cd.s`](opt/__8.opt.2ac21db5a03961cd.s) | [823.928](top/README.md#earlier-__8-result-and-standalone-verification) |
| [`__9.opt.4d547c5e0aa692fd.s`](opt/__9.opt.4d547c5e0aa692fd.s) | 1179.452 |
| [`__10.opt.2137e382002d2ab4.s`](opt/__10.opt.2137e382002d2ab4.s) | 1518.747 |
| [`__11.opt.41995cbf2cf0fc94.s`](opt/__11.opt.41995cbf2cf0fc94.s) | [802.810](top/README.md#earlier-__11-selection-after-renewed-search) |
| [`__12.opt.194decdf961f0bdc.s`](opt/__12.opt.194decdf961f0bdc.s) | 750.718 |
| [`__13.opt.149b5e6ffc997c37.s`](opt/__13.opt.149b5e6ffc997c37.s) | 5852.653 |
| [`__14.opt.cd4ef0ba65876219.s`](opt/__14.opt.cd4ef0ba65876219.s) | 5756.365 |
| [`__15.opt.6f4c48725588fbd3.s`](opt/__15.opt.6f4c48725588fbd3.s) | 5616.463 |
| [`__16.opt.8e7b0d5c7b479dc1.s`](opt/__16.opt.8e7b0d5c7b479dc1.s) | 5487.398 |
| [`__17.opt.1bc0c0ff61e3994c.s`](opt/__17.opt.1bc0c0ff61e3994c.s) | 5317.497 |
| [`__18.opt.7f34158f23ceb7e8.s`](opt/__18.opt.7f34158f23ceb7e8.s) | 5877.653 |
| [`__19.opt.8d1052d2f4417cea.s`](opt/__19.opt.8d1052d2f4417cea.s) | 5459.199 |
| [`__20.opt.2cab5bcf0081220c.s`](opt/__20.opt.2cab5bcf0081220c.s) | 3823.349 |
| [`__21.opt.a2574a33f477c936.s`](opt/__21.opt.a2574a33f477c936.s) | 2693.699 |
| [`__22.opt.7e1a8c3f471c66f3.s`](opt/__22.opt.7e1a8c3f471c66f3.s) | 1787.477 |
| [`__23.opt.7ae3899c42d17d52.s`](opt/__23.opt.7ae3899c42d17d52.s) | 1774.217 |
| [`__24.opt.1390fc890c3f7c6a.s`](opt/__24.opt.1390fc890c3f7c6a.s) | 5696.995 |
| [`__25.opt.447cbc5782fba4b1.s`](opt/__25.opt.447cbc5782fba4b1.s) | 5249.906 |
| [`__26.opt.fb90bafd5fd9733e.s`](opt/__26.opt.fb90bafd5fd9733e.s) | 6049.315 |
| [`__27.opt.4fab59e6ebde71a4.s`](opt/__27.opt.4fab59e6ebde71a4.s) | 5248.471 |
| [`__28.opt.ddacfbc17107fea1.s`](opt/__28.opt.ddacfbc17107fea1.s) | 5662.126 |
| [`__29.opt.4a00db9dc56ad404.s`](opt/__29.opt.4a00db9dc56ad404.s) | 668.946 |
| [`__29.opt.c6e4fc49b6cba4ae.s`](opt/__29.opt.c6e4fc49b6cba4ae.s) | 663.735 |
| [`__30.opt.466de47fce9451c8.s`](opt/__30.opt.466de47fce9451c8.s) | 626.619 |
| [`__30.opt.3987942debb61d51.s`](opt/__30.opt.3987942debb61d51.s) | 636.866 |
| [`__31.opt.4d092e03796b4b8d.s`](opt/__31.opt.4d092e03796b4b8d.s) | [612.764](top/README.md#selected-__31-measurement) |
