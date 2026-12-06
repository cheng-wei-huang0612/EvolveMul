# Unsigned 768-bit multiplication on Pi 5

## ABI

Registers `x0` (`out`), `x1` (`a`), `x2` (`b`) carry the arguments in order under
AAPCS64. All arguments are buffer pointers.

```c
void mul768(uint64_t out[24], const uint64_t a[12], const uint64_t b[12]);
```

The operands are unsigned 768-bit integers in little-endian 64-bit limbs.

### Preconditions

- `a` and `b` each provide 12 readable limbs. `out` provides 24 writable limbs. All
  three buffers are disjoint and eight-byte aligned.

### Postconditions

- `out` receives all 24 limbs of the full 1536-bit unsigned product $AB$. Both inputs
  and AAPCS64 callee-saved state are preserved.

## Fastest measured assembly

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__22.opt.8ed49a9e897446c5.s`](opt/__22.opt.8ed49a9e897446c5.s) | **299.112** |

## Archived assembly cycle counts

Hardware columns report independent-call medians or matched measurements.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.63057cd219c36e17.s`](opt/__0.opt.63057cd219c36e17.s) | 1017.563 |
| [`__1.opt.4ef73e92389df47e.s`](opt/__1.opt.4ef73e92389df47e.s) | 768.285 |
| [`__2.opt.986a14b746ea08b8.s`](opt/__2.opt.986a14b746ea08b8.s) | 770.183 |
| [`__3.opt.b4d78d3280c959d3.s`](opt/__3.opt.b4d78d3280c959d3.s) | 768.306 |
| [`__4.opt.50256de2b4214514.s`](opt/__4.opt.50256de2b4214514.s) | 703.943 |
| [`__5.opt.06d95105e8458b91.s`](opt/__5.opt.06d95105e8458b91.s) | 697.557 |
| [`__6.opt.1177521bbe66f919.s`](opt/__6.opt.1177521bbe66f919.s) | 629.976 |
| [`__7.opt.c166c374f717180d.s`](opt/__7.opt.c166c374f717180d.s) | 504.597 |
| [`__8.opt.c4c2fc8fea7e8d75.s`](opt/__8.opt.c4c2fc8fea7e8d75.s) | 489.917 |
| [`__9.opt.fe75352fabf58ba8.s`](opt/__9.opt.fe75352fabf58ba8.s) | 486.245 |
| [`__10.opt.273df0a2bad70af9.s`](opt/__10.opt.273df0a2bad70af9.s) | 739.728 |
| [`__11.opt.5bc0ee93695e3689.s`](opt/__11.opt.5bc0ee93695e3689.s) | 457.737 |
| [`__12.opt.2cd1a24276693970.s`](opt/__12.opt.2cd1a24276693970.s) | 445.759 |
| [`__13.opt.3a3941544fe803b3.s`](opt/__13.opt.3a3941544fe803b3.s) | 416.257 |
| [`__14.opt.295e1e93ccaa2862.s`](opt/__14.opt.295e1e93ccaa2862.s) | 398.261 |
| [`__15.opt.4c519d74106bed8e.s`](opt/__15.opt.4c519d74106bed8e.s) | 439.508 |
| [`__16.opt.fa6ba1a70bb57cc9.s`](opt/__16.opt.fa6ba1a70bb57cc9.s) | 423.662 |
| [`__17.opt.7b4d87d37260f5dd.s`](opt/__17.opt.7b4d87d37260f5dd.s) | 382.792 |
| [`__18.opt.b2dfc426977f9fb9.s`](opt/__18.opt.b2dfc426977f9fb9.s) | 377.176 |
| [`__18.opt.1958090fada5e296.s`](opt/__18.opt.1958090fada5e296.s) | 358.563 |
| [`__18.opt.a2a15d6e0eb076fd.s`](opt/__18.opt.a2a15d6e0eb076fd.s) | 346.023 |
| [`__18.opt.8f881a5d84ebff3c.s`](opt/__18.opt.8f881a5d84ebff3c.s) | 350.073 |
| [`__19.opt.889c574c388c70fa.s`](opt/__19.opt.889c574c388c70fa.s) | 323.085 |
| [`__19.opt.05a2183162419e8d.s`](opt/__19.opt.05a2183162419e8d.s) | 324.251 |
| [`__19.opt.88b1a8782e5982d0.s`](opt/__19.opt.88b1a8782e5982d0.s) | 317.962 |
| [`__20.opt.95b686d48bd28187.s`](opt/__20.opt.95b686d48bd28187.s) | 317.733 |
| [`__21.opt.c21667cb9d63ac88.s`](opt/__21.opt.c21667cb9d63ac88.s) | 312.230 |
| [`__21.opt.1e17cc8b5161cff6.s`](opt/__21.opt.1e17cc8b5161cff6.s) | 311.082 |
| [`__22.opt.8ed49a9e897446c5.s`](opt/__22.opt.8ed49a9e897446c5.s) | [299.112](top/README.md#pi-5-benchmark) |
