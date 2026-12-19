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
- The function preserves the caller’s FPCR and FPSR.

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__26.opt.5e3de06faed6ee3d.s`](opt/__26.opt.5e3de06faed6ee3d.s) | **27,161.743** |
| Apple M4 P-core | [`__31.opt.6c41a397df5a83fc.s`](opt/__31.opt.6c41a397df5a83fc.s) | **13,249.696** |
| Apple M4 E-core | [`__32.opt.3061b36c56f266ea.s`](opt/__32.opt.3061b36c56f266ea.s) | **22,172.446** |

\* Historical M4 measurements used `x29` as scratch. The current M4 runner rejects these kernels to preserve the [Apple frame pointer](https://developer.apple.com/documentation/xcode/writing-arm64-code-for-apple-platforms).

## Archived assembly cycle counts

The selected Cortex-A76 entry reports the standalone median. Other entries
report independent-call medians or matched measurements.

| Archived assembly | Cortex-A76 hardware cycles/call | Apple M4 P-core PMU cycles/call | Apple M4 E-core PMU cycles/call |
| --- | ---: | ---: | ---: |
| [`__0.opt.d31b8264b72782f7.s`](opt/__0.opt.d31b8264b72782f7.s) | 58,192.483 | 29,736.492 | 53,121.393 |
| [`__1.opt.76f79b5c8bc84e61.s`](opt/__1.opt.76f79b5c8bc84e61.s) | 57,167.510 | 28,386.732 | 52,268.679 |
| [`__2.opt.96dd0f364b435218.s`](opt/__2.opt.96dd0f364b435218.s) | 56,347.125 | 27,436.271 | 51,791.994 |
| [`__3.opt.065311b13abab887.s`](opt/__3.opt.065311b13abab887.s) | 56,298.041 | 27,412.227 | 51,071.494 |
| [`__4.opt.37bb75015898e421.s`](opt/__4.opt.37bb75015898e421.s) | 56,946.882 | 27,538.961 | 49,191.733 |
| [`__5.opt.e0c7be3b0e0591b1.s`](opt/__5.opt.e0c7be3b0e0591b1.s) | 56,183.704 | 26,867.074 | 48,057.563 |
| [`__6.opt.f54f1a8bd3483b1a.s`](opt/__6.opt.f54f1a8bd3483b1a.s) | 100,043.933 | 24,607.376 | 47,756.113 |
| [`__7.opt.58f77c404489871a.s`](opt/__7.opt.58f77c404489871a.s) | 78,063.096 | 18,742.701 | 33,384.117 |
| [`__8.opt.0c0b8095b0d3f4d7.s`](opt/__8.opt.0c0b8095b0d3f4d7.s) | 58,049.507 | 16,851.533 | 31,782.844 |
| [`__9.opt.aad0b811cef8e598.s`](opt/__9.opt.aad0b811cef8e598.s) | 54,537.904 | 19,905.051 | 35,037.126 |
| [`__10.opt.5c064ee6875081f7.s`](opt/__10.opt.5c064ee6875081f7.s) | 49,494.883 | 19,862.416 | 32,992.955 |
| [`__11.opt.6aec8e730e51f330.s`](opt/__11.opt.6aec8e730e51f330.s) | 47,375.771 | 17,698.540 | 35,173.975 |
| [`__12.opt.62862715a0f847c0.s`](opt/__12.opt.62862715a0f847c0.s) | 43,640.043 | 20,467.728 | 38,118.073 |
| [`__13.opt.59fd0006df8640cb.s`](opt/__13.opt.59fd0006df8640cb.s) | 43,277.691 | 19,555.342 | 37,979.636 |
| [`__14.opt.2531dcf939acc232.s`](opt/__14.opt.2531dcf939acc232.s) | 43,153.231 | 19,502.833 | 38,033.536 |
| [`__15.opt.51f8cd80940cffd2.s`](opt/__15.opt.51f8cd80940cffd2.s) | 43,174.256 | 19,464.004 | 38,015.387 |
| [`__16.opt.ae2cd923101fa892.s`](opt/__16.opt.ae2cd923101fa892.s) | 42,779.662 | 19,425.462 | 38,327.037 |
| [`__17.opt.ca5adc6df429d641.s`](opt/__17.opt.ca5adc6df429d641.s) | 41,005.898 | 17,639.006 | 36,208.491 |
| [`__18.opt.fe3af2a89a714a6e.s`](opt/__18.opt.fe3af2a89a714a6e.s) | 40,296.354 | 17,483.804 | 36,090.448 |
| [`__19.opt.ab16e88d20df08a7.s`](opt/__19.opt.ab16e88d20df08a7.s) | 39,810.979 | 17,148.789* | 35,387.087* |
| [`__20.opt.873d337524a39182.s`](opt/__20.opt.873d337524a39182.s) | 39,672.264 | 17,297.123* | 35,688.646* |
| [`__21.opt.0216fe518a0d2755.s`](opt/__21.opt.0216fe518a0d2755.s) | 39,106.990 | 17,077.413* | 35,577.844* |
| [`__22.opt.e4ac04bd891c7691.s`](opt/__22.opt.e4ac04bd891c7691.s) | 38,630.559 | 16,757.373* | 34,931.676* |
| [`__23.opt.ddee059560af2f1e.s`](opt/__23.opt.ddee059560af2f1e.s) | 38,349.630 | 16,784.642* | 34,884.862* |
| [`__24.opt.5acc9f60ce0757a6.s`](opt/__24.opt.5acc9f60ce0757a6.s) | 38,147.515 | 16,711.542* | 34,668.431* |
| [`__25.opt.7725f460bfa96fd6.s`](opt/__25.opt.7725f460bfa96fd6.s) | 35,340.971 | 14,681.724* | 32,823.974* |
| [`__26.opt.5e3de06faed6ee3d.s`](opt/__26.opt.5e3de06faed6ee3d.s) | 27,161.743 | 14,466.733* | 25,682.382* |
| [`__27.opt.48c14e030fff6ab8.s`](opt/__27.opt.48c14e030fff6ab8.s) | 32,295.383 | 13,321.544 | 27,541.061 |
| [`__28.opt.4ecd39c63fb84067.s`](opt/__28.opt.4ecd39c63fb84067.s) | 38,880.505 | 15,275.733 | 24,780.221 |
| [`__29.opt.fc05c3786d174f63.s`](opt/__29.opt.fc05c3786d174f63.s) | 36,285.140 | 14,321.229 | 23,929.206 |
| [`__30.opt.ab7833abcf5ec8de.s`](opt/__30.opt.ab7833abcf5ec8de.s) | 56,209.534 | 13,966.713 | 22,335.792 |
| [`__31.opt.6c41a397df5a83fc.s`](opt/__31.opt.6c41a397df5a83fc.s) | 32,284.452 | 13,249.696 | 26,776.727 |
| [`__32.opt.3061b36c56f266ea.s`](opt/__32.opt.3061b36c56f266ea.s) | 55,769.206 | 13,951.209 | 22,172.446 |

The `__12` through `__14` rows record runs with the original Pi 5
linker mapping. Their embedded raw helpers landed in `.rodata`.
The executable-section correction begins with `__15`.
