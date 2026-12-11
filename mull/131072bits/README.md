# Unsigned 131072-bit multiplication on Raspberry Pi 5

## ABI

Registers `x0` (`out`), `x1` (`a`), and `x2` (`b`) carry the buffer
pointers under AAPCS64.

```c
void mul131072(uint64_t out[4096], const uint64_t a[2048], const uint64_t b[2048]);
```

The operands are unsigned 131072-bit integers in little-endian 64-bit limbs.

### Preconditions

- `a` and `b` each provide 2,048 readable limbs. `out` provides
  4,096 writable limbs. All three buffers are disjoint and
  eight-byte aligned.

### Postconditions

- `out` receives all 4,096 limbs of the full 262144-bit unsigned product.
  Both inputs and AAPCS64 callee-saved state are preserved.

## Selected assembly

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__16.opt.da7181cdd48e3576.s`](opt/__16.opt.da7181cdd48e3576.s) | **489,601.760** |

## Archived assembly cycle counts

The `__0` row reports the opening standalone median. Other rows report
paired medians.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.005db9233532bbf7.s`](opt/__0.opt.005db9233532bbf7.s) | 1,335,459.246 |
| [`__1.opt.d78e671b5b5a4a27.s`](opt/__1.opt.d78e671b5b5a4a27.s) | 827,170.988 |
| [`__2.opt.880914ba3a5f7202.s`](opt/__2.opt.880914ba3a5f7202.s) | 704,753.883 |
| [`__3.opt.75a0f9787c3e346f.s`](opt/__3.opt.75a0f9787c3e346f.s) | 691,572.408 |
| [`__4.opt.6aecf875cf1d3967.s`](opt/__4.opt.6aecf875cf1d3967.s) | 668,864.045 |
| [`__5.opt.aef7a68ad1d17837.s`](opt/__5.opt.aef7a68ad1d17837.s) | 644,929.340 |
| [`__6.opt.b50050444c25d58c.s`](opt/__6.opt.b50050444c25d58c.s) | 634,198.543 |
| [`__7.opt.4a274a8003966eb3.s`](opt/__7.opt.4a274a8003966eb3.s) | 628,024.111 |
| [`__8.opt.cc3ccd08e4cd072e.s`](opt/__8.opt.cc3ccd08e4cd072e.s) | 594,128.666 |
| [`__9.opt.e4373a956224f56d.s`](opt/__9.opt.e4373a956224f56d.s) | 586,437.084 |
| [`__10.opt.ff1450b70a3c5b66.s`](opt/__10.opt.ff1450b70a3c5b66.s) | 552,173.088 |
| [`__11.opt.70093795541a181a.s`](opt/__11.opt.70093795541a181a.s) | 531,151.336 |
| [`__12.opt.e61989e2f48f8e43.s`](opt/__12.opt.e61989e2f48f8e43.s) | 529,781.695 |
| [`__13.opt.f4a6544b1a55b90b.s`](opt/__13.opt.f4a6544b1a55b90b.s) | 523,447.795 |
| [`__14.opt.176db0fc62d3b710.s`](opt/__14.opt.176db0fc62d3b710.s) | 517,747.908 |
| [`__15.opt.a20e37f6b3e082de.s`](opt/__15.opt.a20e37f6b3e082de.s) | 500,779.406 |
| [`__16.opt.da7181cdd48e3576.s`](opt/__16.opt.da7181cdd48e3576.s) | 489,601.760 |
