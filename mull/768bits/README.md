# mul768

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

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__38.opt.42cbc21e06284b16.s`](opt/__38.opt.42cbc21e06284b16.s) | **197.141** |
| Apple M4 P-core | [`__41.opt.efbccfa8e3c36029.s`](opt/__41.opt.efbccfa8e3c36029.s) | **89.207** |
| Apple M4 E-core | [`__42.opt.76a2d81841a24a94.s`](opt/__42.opt.76a2d81841a24a94.s) | **156.545** |

## Archived assembly cycle counts

Hardware columns report independent-call medians or matched measurements.

| Archived assembly | Cortex-A76 hardware cycles/call | Apple M4 P-core PMU cycles/call | Apple M4 E-core PMU cycles/call |
| --- | ---: | ---: | ---: |
| [`__0.opt.63057cd219c36e17.s`](opt/__0.opt.63057cd219c36e17.s) | 1,017.563 | 178.075 | 351.327 |
| [`__1.opt.4ef73e92389df47e.s`](opt/__1.opt.4ef73e92389df47e.s) | 768.285 | 241.271 | 428.127 |
| [`__2.opt.986a14b746ea08b8.s`](opt/__2.opt.986a14b746ea08b8.s) | 770.183 | 242.642 | 436.653 |
| [`__3.opt.b4d78d3280c959d3.s`](opt/__3.opt.b4d78d3280c959d3.s) | 768.306 | 223.503 | 427.232 |
| [`__4.opt.50256de2b4214514.s`](opt/__4.opt.50256de2b4214514.s) | 703.943 | 257.026 | 461.119 |
| [`__5.opt.06d95105e8458b91.s`](opt/__5.opt.06d95105e8458b91.s) | 697.557 | 280.655 | 493.078 |
| [`__6.opt.1177521bbe66f919.s`](opt/__6.opt.1177521bbe66f919.s) | 629.976 | 237.662 | 459.864 |
| [`__7.opt.c166c374f717180d.s`](opt/__7.opt.c166c374f717180d.s) | 504.597 | 197.736 | 454.015 |
| [`__8.opt.c4c2fc8fea7e8d75.s`](opt/__8.opt.c4c2fc8fea7e8d75.s) | 489.917 | 169.292 | 446.340 |
| [`__9.opt.fe75352fabf58ba8.s`](opt/__9.opt.fe75352fabf58ba8.s) | 486.245 | 166.892 | 442.283 |
| [`__10.opt.273df0a2bad70af9.s`](opt/__10.opt.273df0a2bad70af9.s) | 739.728 | 271.707 | 606.670 |
| [`__11.opt.5bc0ee93695e3689.s`](opt/__11.opt.5bc0ee93695e3689.s) | 457.737 | 135.860 | 410.458 |
| [`__12.opt.2cd1a24276693970.s`](opt/__12.opt.2cd1a24276693970.s) | 445.759 | 208.615 | 375.783 |
| [`__13.opt.3a3941544fe803b3.s`](opt/__13.opt.3a3941544fe803b3.s) | 416.257 | 195.631 | 298.615 |
| [`__14.opt.295e1e93ccaa2862.s`](opt/__14.opt.295e1e93ccaa2862.s) | 398.261 | 187.354 | 282.395 |
| [`__15.opt.4c519d74106bed8e.s`](opt/__15.opt.4c519d74106bed8e.s) | 439.508 | 167.061 | 295.398 |
| [`__16.opt.fa6ba1a70bb57cc9.s`](opt/__16.opt.fa6ba1a70bb57cc9.s) | 423.662 | 189.863 | 334.278 |
| [`__17.opt.7b4d87d37260f5dd.s`](opt/__17.opt.7b4d87d37260f5dd.s) | 382.792 | 189.847 | 268.164 |
| [`__18.opt.b2dfc426977f9fb9.s`](opt/__18.opt.b2dfc426977f9fb9.s) | 377.176 | 142.947 | 253.497 |
| [`__18.opt.1958090fada5e296.s`](opt/__18.opt.1958090fada5e296.s) | 358.563 | 149.306 | 240.077 |
| [`__18.opt.a2a15d6e0eb076fd.s`](opt/__18.opt.a2a15d6e0eb076fd.s) | 346.023 | 147.012 | 238.048 |
| [`__18.opt.8f881a5d84ebff3c.s`](opt/__18.opt.8f881a5d84ebff3c.s) | 350.073 | 145.286 | 237.982 |
| [`__19.opt.889c574c388c70fa.s`](opt/__19.opt.889c574c388c70fa.s) | 323.085 | 150.714 | 229.806 |
| [`__19.opt.05a2183162419e8d.s`](opt/__19.opt.05a2183162419e8d.s) | 324.251 | 148.234 | 222.413 |
| [`__19.opt.88b1a8782e5982d0.s`](opt/__19.opt.88b1a8782e5982d0.s) | 317.962 | 151.756 | 223.836 |
| [`__20.opt.95b686d48bd28187.s`](opt/__20.opt.95b686d48bd28187.s) | 317.733 | 133.531 | 224.292 |
| [`__21.opt.c21667cb9d63ac88.s`](opt/__21.opt.c21667cb9d63ac88.s) | 312.230 | 130.737 | 221.899 |
| [`__21.opt.1e17cc8b5161cff6.s`](opt/__21.opt.1e17cc8b5161cff6.s) | 311.082 | 133.283 | 225.421 |
| [`__22.opt.8ed49a9e897446c5.s`](opt/__22.opt.8ed49a9e897446c5.s) | 299.112 | 136.577 | 220.234 |
| [`__23.opt.ac469b8287439ddd.s`](opt/__23.opt.ac469b8287439ddd.s) | 295.764 | 120.113 | 204.987 |
| [`__24.opt.f05ce077df4b517c.s`](opt/__24.opt.f05ce077df4b517c.s) | 291.105 | 119.660 | 207.561 |
| [`__25.opt.dc1a0bc9f84c3f03.s`](opt/__25.opt.dc1a0bc9f84c3f03.s) | 285.739 | 119.794 | 206.713 |
| [`__26.opt.469408697251ab81.s`](opt/__26.opt.469408697251ab81.s) | 284.575 | 120.548 | 206.704 |
| [`__27.opt.0cb1ded0ace1b089.s`](opt/__27.opt.0cb1ded0ace1b089.s) | 270.815 | 144.180 | 272.460 |
| [`__27.opt.2427b3124c3a5d12.s`](opt/__27.opt.2427b3124c3a5d12.s) | 247.788 | 141.021 | 245.104 |
| [`__27.opt.55975a9338d4522a.s`](opt/__27.opt.55975a9338d4522a.s) | 272.164 | 136.214 | 257.098 |
| [`__27.opt.72d213b71851395f.s`](opt/__27.opt.72d213b71851395f.s) | 257.649 | 138.489 | 249.579 |
| [`__27.opt.76415a1fe421ca67.s`](opt/__27.opt.76415a1fe421ca67.s) | 264.591 | 147.893 | 263.442 |
| [`__27.opt.7a0a73c0fe812c7b.s`](opt/__27.opt.7a0a73c0fe812c7b.s) | 257.927 | 145.295 | 253.087 |
| [`__27.opt.86d9834e52ab4643.s`](opt/__27.opt.86d9834e52ab4643.s) | 260.677 | 144.758 | 258.521 |
| [`__27.opt.b1281dc301cc5b25.s`](opt/__27.opt.b1281dc301cc5b25.s) | 264.966 | 141.664 | 261.558 |
| [`__27.opt.c2472064ced3d50c.s`](opt/__27.opt.c2472064ced3d50c.s) | 271.295 | 135.009 | 242.905 |
| [`__28.opt.74ea594badf2d1b2.s`](opt/__28.opt.74ea594badf2d1b2.s) | 233.682 | 132.337 | 227.883 |
| [`__28.opt.bcc745cf47fb5781.s`](opt/__28.opt.bcc745cf47fb5781.s) | 228.474 | 132.744 | 223.305 |
| [`__29.opt.dc570842e263e9e6.s`](opt/__29.opt.dc570842e263e9e6.s) | 223.537 | 131.138 | 236.175 |
| [`__30.opt.e892660e2aec7a30.s`](opt/__30.opt.e892660e2aec7a30.s) | 222.268 | 122.751 | 199.167 |
| [`__30.opt.238de0da6953c1d9.s`](opt/__30.opt.238de0da6953c1d9.s) | 220.986 | 122.944 | 206.617 |
| [`__31.opt.9646a15a1157e317.s`](opt/__31.opt.9646a15a1157e317.s) | 220.455 | 115.745 | 203.124 |
| [`__31.opt.a72fe8985006af60.s`](opt/__31.opt.a72fe8985006af60.s) | 215.620 | 115.348 | 201.678 |
| [`__32.opt.4cab23209bbd2638.s`](opt/__32.opt.4cab23209bbd2638.s) | 212.298 | 97.334 | 182.262 |
| [`__32.opt.d2a45a1d6e06b4bc.s`](opt/__32.opt.d2a45a1d6e06b4bc.s) | 209.793 | 97.185 | 179.160 |
| [`__32.opt.940ad4af883a82cc.s`](opt/__32.opt.940ad4af883a82cc.s) | 209.005 | 97.252 | 181.849 |
| [`__33.opt.c16edd7c7bf82c3b.s`](opt/__33.opt.c16edd7c7bf82c3b.s) | 208.147 | 95.998 | 179.739 |
| [`__33.opt.df701248e2ae30ee.s`](opt/__33.opt.df701248e2ae30ee.s) | 207.250 | 96.055 | 180.447 |
| [`__34.opt.aceed11dc61dbfdc.s`](opt/__34.opt.aceed11dc61dbfdc.s) | 207.363 | 94.869 | 179.133 |
| [`__35.opt.8e9a26e1fbfc81b2.s`](opt/__35.opt.8e9a26e1fbfc81b2.s) | 201.033 | 94.010 | 184.104 |
| [`__36.opt.ee8104e4f6dcafc3.s`](opt/__36.opt.ee8104e4f6dcafc3.s) | 199.730 | 93.635 | 178.687 |
| [`__37.opt.787d148dc2a1eaf8.s`](opt/__37.opt.787d148dc2a1eaf8.s) | 198.812 | 93.454 | 178.103 |
| [`__38.opt.42cbc21e06284b16.s`](opt/__38.opt.42cbc21e06284b16.s) | 197.141 | 93.417 | 177.796 |
| [`__39.opt.31003020f4c1ce2d.s`](opt/__39.opt.31003020f4c1ce2d.s) | 210.095 | 104.289 | 183.990 |
| [`__40.opt.032b42cbb4915333.s`](opt/__40.opt.032b42cbb4915333.s) | 243.856 | 89.722 | 157.864 |
| [`__41.opt.efbccfa8e3c36029.s`](opt/__41.opt.efbccfa8e3c36029.s) | 246.428 | 89.207 | 168.037 |
| [`__42.opt.76a2d81841a24a94.s`](opt/__42.opt.76a2d81841a24a94.s) | 246.293 | 89.419 | 156.545 |
