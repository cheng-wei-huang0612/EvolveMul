# Unsigned 512-bit multiplication on Pi 5

## ABI

Registers `x0` (`out`), `x1` (`a`), `x2` (`b`) carry the arguments in order under
AAPCS64. All arguments are buffer pointers.

```c
void mul512(uint64_t out[16], const uint64_t a[8], const uint64_t b[8]);
```

The operands are unsigned 512-bit integers in little-endian 64-bit limbs.

### Preconditions

- `a` and `b` each provide 8 readable limbs. `out` provides 16 writable limbs. All three
  buffers are disjoint and eight-byte aligned.

### Postconditions

- `out` receives all 16 limbs of the full 1024-bit unsigned product $AB$. Both inputs
  and AAPCS64 callee-saved state are preserved.

## Fastest measured assembly

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__15.opt.afd8aa31c08e2498.s`](opt/__15.opt.afd8aa31c08e2498.s) | **201.670** |

## Archived assembly cycle counts

Hardware columns report independent-call medians or matched measurements.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.7295371949295107.s`](opt/__0.opt.7295371949295107.s) | 448.003 |
| [`__1.opt.fe9f25bb32329e41.s`](opt/__1.opt.fe9f25bb32329e41.s) | 337.427 |
| [`__2.opt.7a86bb8732dd8407.s`](opt/__2.opt.7a86bb8732dd8407.s) | 338.101 |
| [`__3.opt.c9776f9d396158e0.s`](opt/__3.opt.c9776f9d396158e0.s) | 336.858 |
| [`__4.opt.ea6bb38ca0bbd9b1.s`](opt/__4.opt.ea6bb38ca0bbd9b1.s) | 314.665 |
| [`__5.opt.75775c5257464850.s`](opt/__5.opt.75775c5257464850.s) | 296.752 |
| [`__6.opt.9fa7f10562631d6c.s`](opt/__6.opt.9fa7f10562631d6c.s) | 248.987 |
| [`__7.opt.2171b677b02ea4d1.s`](opt/__7.opt.2171b677b02ea4d1.s) | 249.669 |
| [`__8.opt.05714f34efdc36aa.s`](opt/__8.opt.05714f34efdc36aa.s) | [245.414](top/README.md#earlier-__8-result-and-standalone-verification) |
| [`__9.opt.620a9e83f575783c.s`](opt/__9.opt.620a9e83f575783c.s) | 388.062 |
| [`__10.opt.287a29b825d8959f.s`](opt/__10.opt.287a29b825d8959f.s) | 355.261 |
| [`__11.opt.63e4b21085335afd.s`](opt/__11.opt.63e4b21085335afd.s) | [228.406](top/README.md#earlier-__11-selection-after-renewed-search) |
| [`__12.opt.27415b9e84f8cd6f.s`](opt/__12.opt.27415b9e84f8cd6f.s) | 220.289 |
| [`__13.opt.5cbc6f752668a455.s`](opt/__13.opt.5cbc6f752668a455.s) | 218.223 |
| [`__14.opt.a5358e7b3efedbd9.s`](opt/__14.opt.a5358e7b3efedbd9.s) | 207.513 |
| [`__14.opt.1601c83b8325fb9e.s`](opt/__14.opt.1601c83b8325fb9e.s) | 210.024 |
| [`__14.opt.f8248989cedac503.s`](opt/__14.opt.f8248989cedac503.s) | 209.264 |
| [`__15.opt.afd8aa31c08e2498.s`](opt/__15.opt.afd8aa31c08e2498.s) | [201.670](../../README.md#selected-pi-5-results) |
