# mul512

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

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__18.opt.e02775c083006892.s`](opt/__18.opt.e02775c083006892.s) | **123.855** |
| Apple M4 P-core | [`__27.opt.3e52676d5f7bbad1.s`](opt/__27.opt.3e52676d5f7bbad1.s) | **41.069** |
| Apple M4 E-core | [`__28.opt.e51fd09a78b351bd.s`](opt/__28.opt.e51fd09a78b351bd.s) | **93.081** |

## Archived assembly cycle counts

| Archived assembly | Cortex-A76 hardware cycles/call | Apple M4 P-core PMU cycles/call | Apple M4 E-core PMU cycles/call |
| --- | ---: | ---: | ---: |
| [`__0.opt.7295371949295107.s`](opt/__0.opt.7295371949295107.s) | 448.003 | 76.834 | 137.144 |
| [`__1.opt.fe9f25bb32329e41.s`](opt/__1.opt.fe9f25bb32329e41.s) | 337.433 | 108.316 | 197.260 |
| [`__2.opt.7a86bb8732dd8407.s`](opt/__2.opt.7a86bb8732dd8407.s) | 338.100 | 108.246 | 201.191 |
| [`__3.opt.c9776f9d396158e0.s`](opt/__3.opt.c9776f9d396158e0.s) | 336.857 | 99.765 | 181.949 |
| [`__4.opt.ea6bb38ca0bbd9b1.s`](opt/__4.opt.ea6bb38ca0bbd9b1.s) | 314.650 | 115.070 | 222.383 |
| [`__5.opt.75775c5257464850.s`](opt/__5.opt.75775c5257464850.s) | 296.763 | 110.799 | 209.562 |
| [`__6.opt.9fa7f10562631d6c.s`](opt/__6.opt.9fa7f10562631d6c.s) | 249.069 | 91.760 | 210.106 |
| [`__7.opt.2171b677b02ea4d1.s`](opt/__7.opt.2171b677b02ea4d1.s) | 249.606 | 84.499 | 206.731 |
| [`__8.opt.05714f34efdc36aa.s`](opt/__8.opt.05714f34efdc36aa.s) | 245.405 | 82.131 | 206.897 |
| [`__9.opt.620a9e83f575783c.s`](opt/__9.opt.620a9e83f575783c.s) | 388.075 | 104.333 | 253.421 |
| [`__10.opt.287a29b825d8959f.s`](opt/__10.opt.287a29b825d8959f.s) | 355.210 | 130.909 | 283.097 |
| [`__11.opt.63e4b21085335afd.s`](opt/__11.opt.63e4b21085335afd.s) | 228.464 | 75.819 | 200.361 |
| [`__12.opt.27415b9e84f8cd6f.s`](opt/__12.opt.27415b9e84f8cd6f.s) | 220.283 | 72.803 | 196.754 |
| [`__13.opt.5cbc6f752668a455.s`](opt/__13.opt.5cbc6f752668a455.s) | 218.113 | 74.473 | 194.154 |
| [`__14.opt.1601c83b8325fb9e.s`](opt/__14.opt.1601c83b8325fb9e.s) | 210.027 | 82.918 | 160.100 |
| [`__14.opt.a5358e7b3efedbd9.s`](opt/__14.opt.a5358e7b3efedbd9.s) | 207.517 | 83.467 | 157.520 |
| [`__14.opt.f8248989cedac503.s`](opt/__14.opt.f8248989cedac503.s) | 209.266 | 83.243 | 161.616 |
| [`__15.opt.afd8aa31c08e2498.s`](opt/__15.opt.afd8aa31c08e2498.s) | 201.925 | 79.736 | 147.225 |
| [`__16.opt.2b90bdabd53c08a5.s`](opt/__16.opt.2b90bdabd53c08a5.s) | 140.951 | 60.894 | 114.827 |
| [`__16.opt.710f81cd62b199a7.s`](opt/__16.opt.710f81cd62b199a7.s) | 147.145 | 61.164 | 115.728 |
| [`__17.opt.71fc72d3c10dd7e5.s`](opt/__17.opt.71fc72d3c10dd7e5.s) | 135.131 | 62.228 | 117.373 |
| [`__17.opt.f404bd8310e04228.s`](opt/__17.opt.f404bd8310e04228.s) | 129.036 | 62.306 | 118.151 |
| [`__18.opt.e02775c083006892.s`](opt/__18.opt.e02775c083006892.s) | 123.855 | 60.957 | 128.036 |
| [`__19.opt.010902483ad4d31d.s`](opt/__19.opt.010902483ad4d31d.s) | 449.788 | 47.374 | 138.821 |
| [`__20.opt.1f661065e8a7aea7.s`](opt/__20.opt.1f661065e8a7aea7.s) | 155.987 | 58.164 | 99.956 |
| [`__21.opt.0c364ca32ccc6194.s`](opt/__21.opt.0c364ca32ccc6194.s) | 151.018 | 58.552 | 98.888 |
| [`__22.opt.a91882d3b20fea5b.s`](opt/__22.opt.a91882d3b20fea5b.s) | 338.243 | 46.312 | 137.231 |
| [`__23.opt.21380cf8dede7dac.s`](opt/__23.opt.21380cf8dede7dac.s) | 337.120 | 42.159 | 117.080 |
| [`__24.opt.872dc9b93a4a5604.s`](opt/__24.opt.872dc9b93a4a5604.s) | 149.036 | 60.212 | 94.999 |
| [`__25.opt.9c662b17a4eb2057.s`](opt/__25.opt.9c662b17a4eb2057.s) | 336.627 | 41.584 | 117.654 |
| [`__26.opt.a2173b73a72e86af.s`](opt/__26.opt.a2173b73a72e86af.s) | 149.702 | 59.404 | 93.497 |
| [`__27.opt.3e52676d5f7bbad1.s`](opt/__27.opt.3e52676d5f7bbad1.s) | 336.919 | 41.069 | 121.412 |
| [`__28.opt.e51fd09a78b351bd.s`](opt/__28.opt.e51fd09a78b351bd.s) | 150.974 | 60.039 | 93.081 |

<!--
SHA-256 for __16. Each assembly header contains its generation parameters.
sym/__16.sym.s 532baa146f4d85af33fb59cf52f1c92ee9de3ef7f2e1565689bd02cfdb04717a
opt/__16.opt.2b90bdabd53c08a5.s 2b90bdabd53c08a55b25a457beb1dc10ad2cb613ba77eb09d6416693e8dc8926
opt/__16.opt.710f81cd62b199a7.s 710f81cd62b199a7fd7464043ba43775f256ef13269766a20796b888c6588301
Both passed 2,264,300 radix-2^32 reference cases and ABI checks on Pi 5 and
ARM64 Docker, plus Pi 5 Memcheck and ctgrind. Archive medians use 31 samples
of 200,000 calls with perf_event_open on Cortex-A76 CPU 1. AArch64 integer
and AdvSIMD, GCC 14.2.0, GNU as 2.44, -O3 -std=c11 -Wall -Wextra -Werror
-mcpu=cortex-a76.
-->

<!--
SHA-256 for __17. See each header for the recorded schedule and input path.
sym/__17.sym.s 097261169f501c2667e8060727d19f90192238598e565a0c6f0d0c0135e056f7
opt/__17.opt.71fc72d3c10dd7e5.s 71fc72d3c10dd7e54bf7bd46dcb8fafe36678d2f746e78c9053a658267aa3f54
opt/__17.opt.f404bd8310e04228.s f404bd8310e04228e3a4b9039e2e33ed5ee218adb8e15e14fdacd0c107723457
The default and 2,264,300-case radix-2^32 suites and ABI checks passed on
Pi 5 and ARM64 Docker. Pi 5 Memcheck and ctgrind each passed 416 calls.
Archive medians use 31 samples of 200,000 calls on Cortex-A76 CPU 1.
-->

<!--
SHA-256 for __18. See each header for the recorded schedule and input path.
sym/__18.sym.s bf51700712cdc6a258aef43ab2ef159133b5ef10404993c940733c98def38c39
opt/__18.opt.e02775c083006892.s e02775c0830068921acc20380cdedea8046789b25d2e1b254cba86b9a7734cd0
The default and 2,264,300-case radix-2^32 suites and ABI checks passed on
Pi 5 and ARM64 Docker. Pi 5 Memcheck and ctgrind each passed 416 calls.
Archive medians use 31 samples of 200,000 calls on Cortex-A76 CPU 1.
The standalone confirmations are in top/README.md.
-->
