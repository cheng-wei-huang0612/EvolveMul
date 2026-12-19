# mul131072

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

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__17.opt.861305d975e713d1.s`](opt/__17.opt.861305d975e713d1.s) | **474,239.012** |
| Apple M4 P-core | [`__20.opt.f7f0cd9b53148694.s`](opt/__20.opt.f7f0cd9b53148694.s) | **142,320.918** |
| Apple M4 E-core | [`__21.opt.6375c77829fc35b6.s`](opt/__21.opt.6375c77829fc35b6.s) | **240,816.305** |

## Archived assembly cycle counts

In the Cortex-A76 column, rows `__0` and `__17` onward report standalone
medians. The other rows in that column report paired medians.

| Archived assembly | Cortex-A76 hardware cycles/call | Apple M4 P-core PMU cycles/call | Apple M4 E-core PMU cycles/call |
| --- | ---: | ---: | ---: |
| [`__0.opt.005db9233532bbf7.s`](opt/__0.opt.005db9233532bbf7.s) | 1,335,459.246 | 640,070.152 | 1,104,251.449 |
| [`__1.opt.d78e671b5b5a4a27.s`](opt/__1.opt.d78e671b5b5a4a27.s) | 827,170.988 | 194,257.922 | 353,628.605 |
| [`__2.opt.880914ba3a5f7202.s`](opt/__2.opt.880914ba3a5f7202.s) | 704,753.883 | 242,360.336 | 443,670.434 |
| [`__3.opt.75a0f9787c3e346f.s`](opt/__3.opt.75a0f9787c3e346f.s) | 691,572.408 | 230,909.098 | 425,269.246 |
| [`__4.opt.6aecf875cf1d3967.s`](opt/__4.opt.6aecf875cf1d3967.s) | 668,864.045 | 227,067.727 | 415,551.980 |
| [`__5.opt.aef7a68ad1d17837.s`](opt/__5.opt.aef7a68ad1d17837.s) | 644,929.340 | 219,351.664 | 403,178.527 |
| [`__6.opt.b50050444c25d58c.s`](opt/__6.opt.b50050444c25d58c.s) | 634,198.543 | 217,811.805 | 394,745.676 |
| [`__7.opt.4a274a8003966eb3.s`](opt/__7.opt.4a274a8003966eb3.s) | 628,024.111 | 216,170.742 | 392,662.113 |
| [`__8.opt.cc3ccd08e4cd072e.s`](opt/__8.opt.cc3ccd08e4cd072e.s) | 594,128.666 | 213,339.594 | 390,443.125 |
| [`__9.opt.e4373a956224f56d.s`](opt/__9.opt.e4373a956224f56d.s) | 586,437.084 | 215,999.965 | 391,216.195 |
| [`__10.opt.ff1450b70a3c5b66.s`](opt/__10.opt.ff1450b70a3c5b66.s) | 552,173.088 | 203,603.324 | 362,282.781 |
| [`__11.opt.70093795541a181a.s`](opt/__11.opt.70093795541a181a.s) | 531,151.336 | 199,286.551 | 372,638.082 |
| [`__12.opt.e61989e2f48f8e43.s`](opt/__12.opt.e61989e2f48f8e43.s) | 529,781.695 | 197,890.234 | 371,257.203 |
| [`__13.opt.f4a6544b1a55b90b.s`](opt/__13.opt.f4a6544b1a55b90b.s) | 523,447.795 | 193,800.297 | 371,144.305 |
| [`__14.opt.176db0fc62d3b710.s`](opt/__14.opt.176db0fc62d3b710.s) | 517,747.908 | 190,692.344 | 371,835.184 |
| [`__15.opt.a20e37f6b3e082de.s`](opt/__15.opt.a20e37f6b3e082de.s) | 500,779.406 | 184,297.020 | 362,653.559 |
| [`__16.opt.da7181cdd48e3576.s`](opt/__16.opt.da7181cdd48e3576.s) | 489,601.760 | 181,734.695 | 351,827.117 |
| [`__17.opt.861305d975e713d1.s`](opt/__17.opt.861305d975e713d1.s) | 474,239.012 | 179,600.965 | 352,109.223 |
| [`__18.opt.ec51a74796dd5f7d.s`](opt/__18.opt.ec51a74796dd5f7d.s) | 597,887.643 | 144,339.676 | 236,164.934 |
| [`__19.opt.82e5d4ed66f66a05.s`](opt/__19.opt.82e5d4ed66f66a05.s) | 593,825.016 | 145,615.062 | 234,226.062 |
| [`__20.opt.f7f0cd9b53148694.s`](opt/__20.opt.f7f0cd9b53148694.s) | 592,272.955 | 142,320.918 | 241,809.531 |
| [`__21.opt.6375c77829fc35b6.s`](opt/__21.opt.6375c77829fc35b6.s) | 589,714.932 | 144,374.262 | 240,816.305 |
