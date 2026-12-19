# mul8192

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

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__49.opt.9934f295bd350ece.s`](opt/__49.opt.9934f295bd350ece.s) | **8,552.100** |
| Apple M4 P-core | [`__50.opt.a7849729bb515da9.s`](opt/__50.opt.a7849729bb515da9.s) | **4,102.335** |
| Apple M4 E-core | [`__52.opt.28c692379745779d.s`](opt/__52.opt.28c692379745779d.s) | **7,106.743** |

\* Historical M4 measurements used `x29` as scratch. The current M4 runner rejects these kernels to preserve the [Apple frame pointer](https://developer.apple.com/documentation/xcode/writing-arm64-code-for-apple-platforms).

## Archived assembly cycle counts

The selected Cortex-A76 entry reports the standalone median. Other entries
report independent-call medians or matched measurements.

| Archived assembly | Cortex-A76 hardware cycles/call | Apple M4 P-core PMU cycles/call | Apple M4 E-core PMU cycles/call |
| --- | ---: | ---: | ---: |
| [`__0.opt.73d6ea7033e83e11.s`](opt/__0.opt.73d6ea7033e83e11.s) | 18,761.153 | 9,396.066 | 17,019.096 |
| [`__1.opt.2292efe6a67ae399.s`](opt/__1.opt.2292efe6a67ae399.s) | 18,497.178 | 9,045.769 | 16,859.909 |
| [`__2.opt.23841f97419ff505.s`](opt/__2.opt.23841f97419ff505.s) | 18,288.718 | 8,834.874 | 16,815.094 |
| [`__3.opt.87393a9a9f40b0f9.s`](opt/__3.opt.87393a9a9f40b0f9.s) | 45,763.507 | 11,372.435 | 20,975.037 |
| [`__4.opt.614087a99f7360a0.s`](opt/__4.opt.614087a99f7360a0.s) | 39,334.917 | 9,136.797 | 16,012.132 |
| [`__5.opt.83de27cbf474cb52.s`](opt/__5.opt.83de27cbf474cb52.s) | 35,573.019 | 8,580.455 | 14,798.857 |
| [`__6.opt.e49c45b3e3e9689c.s`](opt/__6.opt.e49c45b3e3e9689c.s) | 26,151.832 | 7,844.939 | 13,825.458 |
| [`__7.opt.5c79348de5fa905c.s`](opt/__7.opt.5c79348de5fa905c.s) | 25,245.973 | 9,338.284 | 16,041.926 |
| [`__8.opt.b586cf8d2cc23a33.s`](opt/__8.opt.b586cf8d2cc23a33.s) | 24,932.096 | 9,537.789 | 16,303.565 |
| [`__9.opt.64685e93219f44ce.s`](opt/__9.opt.64685e93219f44ce.s) | 24,141.969 | 9,282.953 | 15,334.323 |
| [`__10.opt.0373e3c793cc2dad.s`](opt/__10.opt.0373e3c793cc2dad.s) | 16,420.527 | 7,781.303 | 14,930.009 |
| [`__11.opt.e8f82d65ded067e8.s`](opt/__11.opt.e8f82d65ded067e8.s) | 15,926.504 | 7,338.371 | 14,526.601 |
| [`__12.opt.99e630f7c18c63a2.s`](opt/__12.opt.99e630f7c18c63a2.s) | 14,834.713 | 6,198.935 | 13,865.952 |
| [`__13.opt.5d62b05419abfce0.s`](opt/__13.opt.5d62b05419abfce0.s) | 14,034.898 | 6,514.366 | 12,117.630 |
| [`__14.opt.f7f557362d9c49c9.s`](opt/__14.opt.f7f557362d9c49c9.s) | 13,866.272 | 6,152.883 | 12,059.712 |
| [`__15.opt.8535f272e50c6df6.s`](opt/__15.opt.8535f272e50c6df6.s) | 13,830.393 | 6,122.379 | 12,114.641 |
| [`__16.opt.6486cb0939c65c0b.s`](opt/__16.opt.6486cb0939c65c0b.s) | 13,697.538 | 6,122.548 | 12,149.243 |
| [`__17.opt.928ab02c94bc0be9.s`](opt/__17.opt.928ab02c94bc0be9.s) | 13,124.564 | 5,526.235 | 11,482.083 |
| [`__18.opt.ab3fa68e0344dde0.s`](opt/__18.opt.ab3fa68e0344dde0.s) | 13,007.177 | 5,442.984 | 11,307.656 |
| [`__19.opt.99cfb7c6224eacaa.s`](opt/__19.opt.99cfb7c6224eacaa.s) | 12,916.808 | 5,485.774 | 11,521.692 |
| [`__20.opt.895fe440084f2fe3.s`](opt/__20.opt.895fe440084f2fe3.s) | 12,772.989 | 5,422.690 | 11,319.812 |
| [`__21.opt.b6b59f24e79726d8.s`](opt/__21.opt.b6b59f24e79726d8.s) | 12,487.976 | 5,333.301 | 11,122.457 |
| [`__22.opt.6d3c86e1de24634b.s`](opt/__22.opt.6d3c86e1de24634b.s) | 12,480.463 | 5,323.069 | 11,176.322 |
| [`__23.opt.1589fb9500d13ff3.s`](opt/__23.opt.1589fb9500d13ff3.s) | 12,376.345 | 5,327.452 | 11,118.502 |
| [`__24.opt.853f70a269916d54.s`](opt/__24.opt.853f70a269916d54.s) | 12,321.101 | 5,305.253* | 11,105.194* |
| [`__25.opt.cb0eea5242b6e37f.s`](opt/__25.opt.cb0eea5242b6e37f.s) | 12,172.402 | 5,105.351* | 10,975.607* |
| [`__26.opt.d6e76924e3fdd6c2.s`](opt/__26.opt.d6e76924e3fdd6c2.s) | 12,007.920 | 5,111.658* | 11,022.722* |
| [`__27.opt.9e9f2de06e846567.s`](opt/__27.opt.9e9f2de06e846567.s) | 11,835.900 | 4,841.436* | 10,770.975* |
| [`__28.opt.0505d9d0d70d02aa.s`](opt/__28.opt.0505d9d0d70d02aa.s) | 11,595.546 | 4,788.203* | 10,672.549* |
| [`__29.opt.b9a3b6718278015c.s`](opt/__29.opt.b9a3b6718278015c.s) | 10,864.076 | 4,742.265* | 10,011.715* |
| [`__30.opt.78ea972ce47b6ce8.s`](opt/__30.opt.78ea972ce47b6ce8.s) | 10,605.705 | 4,650.336* | 9,767.354* |
| [`__31.opt.a9fe2d402b6d54b5.s`](opt/__31.opt.a9fe2d402b6d54b5.s) | 10,491.679 | 4,644.414* | 9,422.023* |
| [`__32.opt.d556cf44ad4f6505.s`](opt/__32.opt.d556cf44ad4f6505.s) | 10,398.434 | 4,627.315* | 9,409.836* |
| [`__33.opt.698c61e69e5f89cd.s`](opt/__33.opt.698c61e69e5f89cd.s) | 10,116.543 | 4,515.360* | 9,238.750* |
| [`__34.opt.2742c3172cb3c753.s`](opt/__34.opt.2742c3172cb3c753.s) | 9,978.408 | 4,486.619* | 9,016.133* |
| [`__35.opt.28a1eb5524bf5f11.s`](opt/__35.opt.28a1eb5524bf5f11.s) | 9,721.719 | 4,461.337* | 8,474.038* |
| [`__36.opt.a46b048e0b26b6b1.s`](opt/__36.opt.a46b048e0b26b6b1.s) | 9,606.937 | 4,435.168* | 8,392.477* |
| [`__37.opt.5277b5697d406c68.s`](opt/__37.opt.5277b5697d406c68.s) | 9,565.023 | 4,424.640* | 8,420.045* |
| [`__38.opt.e78941a5fa12fe8b.s`](opt/__38.opt.e78941a5fa12fe8b.s) | 9,476.381 | 4,420.896* | 8,382.983* |
| [`__39.opt.89f38eda891b0862.s`](opt/__39.opt.89f38eda891b0862.s) | 9,290.501 | 4,399.171* | 8,287.679* |
| [`__40.opt.0f000ce3e1e82323.s`](opt/__40.opt.0f000ce3e1e82323.s) | 9,091.000 | 4,381.876* | 8,198.330* |
| [`__41.opt.0a59d6b699d14fb0.s`](opt/__41.opt.0a59d6b699d14fb0.s) | 9,050.737 | 4,380.024* | 8,132.377* |
| [`__42.opt.a01af477c6b7a817.s`](opt/__42.opt.a01af477c6b7a817.s) | 8,985.026 | 4,351.283* | 8,144.772* |
| [`__43.opt.946b43786414c9c5.s`](opt/__43.opt.946b43786414c9c5.s) | 8,953.342 | 4,350.490* | 8,111.398* |
| [`__44.opt.b5a0e90d39267cca.s`](opt/__44.opt.b5a0e90d39267cca.s) | 8,887.641 | 4,238.098* | 7,952.556* |
| [`__45.opt.ed14a117d574eb7b.s`](opt/__45.opt.ed14a117d574eb7b.s) | 8,837.314 | 4,261.167* | 7,934.731* |
| [`__46.opt.b43d38611639a96d.s`](opt/__46.opt.b43d38611639a96d.s) | 8,786.590 | 4,263.148* | 7,944.894* |
| [`__47.opt.43b7df3ea0d9deb8.s`](opt/__47.opt.43b7df3ea0d9deb8.s) | 8,740.734 | 4,290.279* | 7,972.804* |
| [`__48.opt.80e934f20a8ad070.s`](opt/__48.opt.80e934f20a8ad070.s) | 8,573.337 | 4,503.145* | 8,005.211* |
| [`__49.opt.9934f295bd350ece.s`](opt/__49.opt.9934f295bd350ece.s) | 8,552.100 | 4,488.413* | 8,005.887* |
| [`__50.opt.a7849729bb515da9.s`](opt/__50.opt.a7849729bb515da9.s) | 9,979.782 | 4,102.335 | 8,212.237 |
| [`__51.opt.d71a5c386b73609e.s`](opt/__51.opt.d71a5c386b73609e.s) | 11,526.060 | 4,462.560 | 7,236.430 |
| [`__52.opt.28c692379745779d.s`](opt/__52.opt.28c692379745779d.s) | 11,447.305 | 4,435.821 | 7,106.743 |
