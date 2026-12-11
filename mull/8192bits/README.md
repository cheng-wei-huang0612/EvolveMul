# Unsigned 8192-bit multiplication on Raspberry Pi 5

## ABI

Registers `x0` (`out`), `x1` (`a`), and `x2` (`b`) carry the buffer
pointers under AAPCS64.

```c
void mul8192(uint64_t out[256], const uint64_t a[128], const uint64_t b[128]);
```

The operands are unsigned 8192-bit integers in little-endian 64-bit limbs.

### Preconditions

- `a` and `b` each provide 128 readable limbs. `out` provides
  256 writable limbs. All three buffers are disjoint and
  eight-byte aligned.

### Postconditions

- `out` receives all 256 limbs of the full 16384-bit unsigned product.
  Both inputs and AAPCS64 callee-saved state are preserved.

## Fastest measured assembly

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__12.opt.99e630f7c18c63a2.s`](opt/__12.opt.99e630f7c18c63a2.s) | **14,834.713** |

## Archived assembly cycle counts

Hardware columns report independent-call medians or matched measurements.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.73d6ea7033e83e11.s`](opt/__0.opt.73d6ea7033e83e11.s) | 18,761.153 |
| [`__1.opt.2292efe6a67ae399.s`](opt/__1.opt.2292efe6a67ae399.s) | 18,497.178 |
| [`__2.opt.23841f97419ff505.s`](opt/__2.opt.23841f97419ff505.s) | 18,288.718 |
| [`__3.opt.87393a9a9f40b0f9.s`](opt/__3.opt.87393a9a9f40b0f9.s) | 45,763.507 |
| [`__4.opt.614087a99f7360a0.s`](opt/__4.opt.614087a99f7360a0.s) | 39,334.917 |
| [`__5.opt.83de27cbf474cb52.s`](opt/__5.opt.83de27cbf474cb52.s) | 35,573.019 |
| [`__6.opt.e49c45b3e3e9689c.s`](opt/__6.opt.e49c45b3e3e9689c.s) | 26,151.832 |
| [`__7.opt.5c79348de5fa905c.s`](opt/__7.opt.5c79348de5fa905c.s) | 25,245.973 |
| [`__8.opt.b586cf8d2cc23a33.s`](opt/__8.opt.b586cf8d2cc23a33.s) | 24,932.096 |
| [`__9.opt.64685e93219f44ce.s`](opt/__9.opt.64685e93219f44ce.s) | 24,141.969 |
| [`__10.opt.0373e3c793cc2dad.s`](opt/__10.opt.0373e3c793cc2dad.s) | 16,420.527 |
| [`__11.opt.e8f82d65ded067e8.s`](opt/__11.opt.e8f82d65ded067e8.s) | 15,926.504 |
| [`__12.opt.99e630f7c18c63a2.s`](opt/__12.opt.99e630f7c18c63a2.s) | 14,834.713 |
