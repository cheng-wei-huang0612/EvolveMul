# Unsigned 2048-bit multiplication on Pi 5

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

## Fastest measured assembly

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__14.opt.cb9135d6735fe35f.s`](opt/__14.opt.cb9135d6735fe35f.s) | **1825.481** |

## Archived assembly cycle counts

Hardware columns report independent-call medians or matched measurements.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.9b2c6acfece9a204.s`](opt/__0.opt.9b2c6acfece9a204.s) | 7168.986 |
| [`__1.opt.eec7d569353c8a27.s`](opt/__1.opt.eec7d569353c8a27.s) | 2608.840 |
| [`__2.opt.9555994ae8d6207c.s`](opt/__2.opt.9555994ae8d6207c.s) | 2682.084 |
| [`__3.opt.fc119e25bdebf15c.s`](opt/__3.opt.fc119e25bdebf15c.s) | 2999.889 |
| [`__4.opt.f6cc1a5c7b6e3f18.s`](opt/__4.opt.f6cc1a5c7b6e3f18.s) | 2801.042 |
| [`__5.opt.1f2780d7b85cf894.s`](opt/__5.opt.1f2780d7b85cf894.s) | 7168.904 |
| [`__6.opt.ecf4b2513197618a.s`](opt/__6.opt.ecf4b2513197618a.s) | 5390.174 |
| [`__7.opt.80fdfb1097cf77f3.s`](opt/__7.opt.80fdfb1097cf77f3.s) | 2609.959 |
| [`__8.opt.3ac6816ffd37f2c8.s`](opt/__8.opt.3ac6816ffd37f2c8.s) | 2560.286 |
| [`__9.opt.24ce9369e2ed13ff.s`](opt/__9.opt.24ce9369e2ed13ff.s) | 2655.712 |
| [`__10.opt.1ccf5837031c3a0a.s`](opt/__10.opt.1ccf5837031c3a0a.s) | 2006.527 |
| [`__11.opt.ced24dfc23e27ba9.s`](opt/__11.opt.ced24dfc23e27ba9.s) | 1887.521 |
| [`__12.opt.a773e1f26fc780df.s`](opt/__12.opt.a773e1f26fc780df.s) | 1867.691 |
| [`__13.opt.a00c637cd04fa469.s`](opt/__13.opt.a00c637cd04fa469.s) | 1831.178 |
| [`__14.opt.cb9135d6735fe35f.s`](opt/__14.opt.cb9135d6735fe35f.s) | [1825.481](top/README.md#selected-artifact-measurement-on-pi-5) |
