# mul16384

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

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__25.opt.7725f460bfa96fd6.s`](opt/__25.opt.7725f460bfa96fd6.s) | **35,340.971** |

The biased overlap feeds the second middle band directly into the final carry.

The standalone package passed 87,028 reference cases
and both ABI checks on Pi 5 and in ARM64 Docker.

The optimized archive SHA-256 is `7725f460bfa96fd64ab6c5955e3621f9501041516f930a702227e3490ceff8c3`.
The [symbolic source](sym/__25.sym.s) has SHA-256
`ccb0ea170af0cd3f666c1e56e17fd5a740054edf8341c7b3cb2a6e3df07af46a`.

## Archived assembly cycle counts

The selected row reports the standalone measurement. Other rows report
independent-call medians or matched measurements.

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
| [`__11.opt.6aec8e730e51f330.s`](opt/__11.opt.6aec8e730e51f330.s) | 47,375.771 |
| [`__12.opt.62862715a0f847c0.s`](opt/__12.opt.62862715a0f847c0.s) | 43,640.043 |
| [`__13.opt.59fd0006df8640cb.s`](opt/__13.opt.59fd0006df8640cb.s) | 43,277.691 |
| [`__14.opt.2531dcf939acc232.s`](opt/__14.opt.2531dcf939acc232.s) | 43,153.231 |
| [`__15.opt.51f8cd80940cffd2.s`](opt/__15.opt.51f8cd80940cffd2.s) | 43,174.256 |
| [`__16.opt.ae2cd923101fa892.s`](opt/__16.opt.ae2cd923101fa892.s) | 42,779.662 |
| [`__17.opt.ca5adc6df429d641.s`](opt/__17.opt.ca5adc6df429d641.s) | 41,005.898 |
| [`__18.opt.fe3af2a89a714a6e.s`](opt/__18.opt.fe3af2a89a714a6e.s) | 40,296.354 |
| [`__19.opt.ab16e88d20df08a7.s`](opt/__19.opt.ab16e88d20df08a7.s) | 39,810.979 |
| [`__20.opt.873d337524a39182.s`](opt/__20.opt.873d337524a39182.s) | 39,672.264 |
| [`__21.opt.0216fe518a0d2755.s`](opt/__21.opt.0216fe518a0d2755.s) | 39,106.990 |
| [`__22.opt.e4ac04bd891c7691.s`](opt/__22.opt.e4ac04bd891c7691.s) | 38,630.559 |
| [`__23.opt.ddee059560af2f1e.s`](opt/__23.opt.ddee059560af2f1e.s) | 38,349.630 |
| [`__24.opt.5acc9f60ce0757a6.s`](opt/__24.opt.5acc9f60ce0757a6.s) | 38,147.515 |
| [`__25.opt.7725f460bfa96fd6.s`](opt/__25.opt.7725f460bfa96fd6.s) | 35,340.971 |

The `__12` through `__14` rows record runs with the original Pi 5
linker mapping. Their embedded raw helpers landed in `.rodata`.
The executable-section correction begins with `__15`.
