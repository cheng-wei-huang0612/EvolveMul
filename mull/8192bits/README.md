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
| Cortex-A76 | [`__27.opt.9e9f2de06e846567.s`](opt/__27.opt.9e9f2de06e846567.s) | **11,835.900** |

The public frame covers the scratch and vector saves of its child helpers.

The standalone package passed 53,972 reference cases
and both ABI checks on Pi 5 and in ARM64 Docker.

The optimized archive SHA-256 is `9e9f2de06e846567738e94d6c56d28638800c502da18c4b11ca2d369712aaf4b`.
The [symbolic source](sym/__27.sym.s) has SHA-256
`99ecd7b5c68b2ed86e11f4c126303ca2c071581c5d5a2474fb4195f5cc6b9472`.

## Archived assembly cycle counts

The selected row reports the standalone measurement. Other rows report
independent-call medians or matched measurements.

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
| [`__13.opt.5d62b05419abfce0.s`](opt/__13.opt.5d62b05419abfce0.s) | 14,034.898 |
| [`__14.opt.f7f557362d9c49c9.s`](opt/__14.opt.f7f557362d9c49c9.s) | 13,866.272 |
| [`__15.opt.8535f272e50c6df6.s`](opt/__15.opt.8535f272e50c6df6.s) | 13,830.393 |
| [`__16.opt.6486cb0939c65c0b.s`](opt/__16.opt.6486cb0939c65c0b.s) | 13,697.538 |
| [`__17.opt.928ab02c94bc0be9.s`](opt/__17.opt.928ab02c94bc0be9.s) | 13,124.564 |
| [`__18.opt.ab3fa68e0344dde0.s`](opt/__18.opt.ab3fa68e0344dde0.s) | 13,007.177 |
| [`__19.opt.99cfb7c6224eacaa.s`](opt/__19.opt.99cfb7c6224eacaa.s) | 12,916.808 |
| [`__20.opt.895fe440084f2fe3.s`](opt/__20.opt.895fe440084f2fe3.s) | 12,772.989 |
| [`__21.opt.b6b59f24e79726d8.s`](opt/__21.opt.b6b59f24e79726d8.s) | 12,487.976 |
| [`__22.opt.6d3c86e1de24634b.s`](opt/__22.opt.6d3c86e1de24634b.s) | 12,480.463 |
| [`__23.opt.1589fb9500d13ff3.s`](opt/__23.opt.1589fb9500d13ff3.s) | 12,376.345 |
| [`__24.opt.853f70a269916d54.s`](opt/__24.opt.853f70a269916d54.s) | 12,321.101 |
| [`__25.opt.cb0eea5242b6e37f.s`](opt/__25.opt.cb0eea5242b6e37f.s) | 12,172.402 |
| [`__26.opt.d6e76924e3fdd6c2.s`](opt/__26.opt.d6e76924e3fdd6c2.s) | 12,007.920 |
| [`__27.opt.9e9f2de06e846567.s`](opt/__27.opt.9e9f2de06e846567.s) | 11,835.900 |
