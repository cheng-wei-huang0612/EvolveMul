# Unsigned 16384-bit multiplication on Raspberry Pi 5

## ABI

Registers `x0` (`out`), `x1` (`a`), and `x2` (`b`) carry the buffer
pointers under AAPCS64.

```c
void mul16384(uint64_t out[512], const uint64_t a[256], const uint64_t b[256]);
```

The operands are unsigned 16384-bit integers in little-endian 64-bit limbs.

### Preconditions

- `a` and `b` each provide 256 readable limbs. `out` provides
  512 writable limbs. All three buffers are disjoint and
  eight-byte aligned.

### Postconditions

- `out` receives all 512 limbs of the full 32768-bit unsigned product.
  Both inputs and AAPCS64 callee-saved state are preserved.

## Fastest measured assembly

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__10.opt.5c064ee6875081f7.s`](opt/__10.opt.5c064ee6875081f7.s) | **49,494.883** |

## Archived assembly cycle counts

Hardware columns report independent-call medians or matched measurements.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.d31b8264b72782f7.s`](opt/__0.opt.d31b8264b72782f7.s) | 58,192.483 |
| [`__1.opt.76f79b5c8bc84e61.s`](opt/__1.opt.76f79b5c8bc84e61.s) | 57,167.510 |
| [`__2.opt.96dd0f364b435218.s`](opt/__2.opt.96dd0f364b435218.s) | 56,347.125 |
| [`__3.opt.065311b13abab887.s`](opt/__3.opt.065311b13abab887.s) | 56,298.041 |
| [`__4.opt.37bb75015898e421.s`](opt/__4.opt.37bb75015898e421.s) | 56,946.882 |
| [`__5.opt.e0c7be3b0e0591b1.s`](opt/__5.opt.e0c7be3b0e0591b1.s) | 56,183.704 |
| [`__6.opt.f54f1a8bd3483b1a.s`](opt/__6.opt.f54f1a8bd3483b1a.s) | 100,043.933 |
| [`__7.opt.58f77c404489871a.s`](opt/__7.opt.58f77c404489871a.s) | 78,063.096 |
| [`__8.opt.0c0b8095b0d3f4d7.s`](opt/__8.opt.0c0b8095b0d3f4d7.s) | 58,049.507 |
| [`__9.opt.aad0b811cef8e598.s`](opt/__9.opt.aad0b811cef8e598.s) | 54,537.904 |
| [`__10.opt.5c064ee6875081f7.s`](opt/__10.opt.5c064ee6875081f7.s) | 49,494.883 |
