# mul65536

## ABI

Registers `x0` (`out`), `x1` (`a`), and `x2` (`b`) carry the buffer
pointers under AAPCS64.

```c
void mul65536(uint64_t out[2048], const uint64_t a[1024], const uint64_t b[1024]);
```

The operands are unsigned 65536-bit integers in little-endian 64-bit limbs.

### Preconditions

- `a` and `b` each provide 1,024 readable limbs. `out` provides
  2,048 writable limbs. All three buffers are disjoint and
  eight-byte aligned.

### Postconditions

- `out` receives all 2,048 limbs of the full 131072-bit unsigned product.
  Both inputs and AAPCS64 callee-saved state are preserved.

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__17.opt.03f232018a09fa16.s`](opt/__17.opt.03f232018a09fa16.s) | **193,753.327** |
| Apple M4 P-core | [`__19.opt.1f995ebebb59eabe.s`](opt/__19.opt.1f995ebebb59eabe.s) | **65,695.125** |
| Apple M4 E-core | [`__20.opt.4fc0a85acf0d9345.s`](opt/__20.opt.4fc0a85acf0d9345.s) | **111,815.020** |

\* Historical M4 measurements used `x29` as scratch. The current M4 runner rejects these kernels to preserve the [Apple frame pointer](https://developer.apple.com/documentation/xcode/writing-arm64-code-for-apple-platforms).

## Archived assembly cycle counts

In the Cortex-A76 column, rows `__0` and `__16` onward report standalone
medians. The other rows in that column report paired medians.

| Archived assembly | Cortex-A76 hardware cycles/call | Apple M4 P-core PMU cycles/call | Apple M4 E-core PMU cycles/call |
| --- | ---: | ---: | ---: |
| [`__0.opt.b8af5747c486405c.s`](opt/__0.opt.b8af5747c486405c.s) | 524,998.921 | 251,252.895 | 443,426.957 |
| [`__1.opt.7c3b46e9e52dedb6.s`](opt/__1.opt.7c3b46e9e52dedb6.s) | 457,587.598 | 219,248.273 | 378,017.547 |
| [`__2.opt.ccc47f7b12c98083.s`](opt/__2.opt.ccc47f7b12c98083.s) | 385,088.976 | 89,067.746 | 163,564.664 |
| [`__3.opt.fb1fae02421ff95a.s`](opt/__3.opt.fb1fae02421ff95a.s) | 329,031.025 | 110,829.660 | 203,073.086 |
| [`__4.opt.472798c86611c2a8.s`](opt/__4.opt.472798c86611c2a8.s) | 303,411.469 | 101,285.754 | 186,291.832 |
| [`__5.opt.87570709086f544c.s`](opt/__5.opt.87570709086f544c.s) | 295,700.408 | 101,342.918 | 187,036.355 |
| [`__6.opt.82807f3870c12526.s`](opt/__6.opt.82807f3870c12526.s) | 289,201.022 | 99,961.570 | 184,394.664 |
| [`__7.opt.806a3dce59220d9f.s`](opt/__7.opt.806a3dce59220d9f.s) | 279,905.800 | 100,879.441 | 183,578.000 |
| [`__8.opt.0823a3d8787d8eaf.s`](opt/__8.opt.0823a3d8787d8eaf.s) | 260,115.491 | 92,678.914 | 165,786.484 |
| [`__9.opt.051632bd7a844f4d.s`](opt/__9.opt.051632bd7a844f4d.s) | 252,416.033 | 91,637.258 | 173,925.145 |
| [`__10.opt.f77ca7f7f664c2bc.s`](opt/__10.opt.f77ca7f7f664c2bc.s) | 250,844.323 | 90,961.406 | 173,507.828 |
| [`__11.opt.c30c8fd6d3a8b569.s`](opt/__11.opt.c30c8fd6d3a8b569.s) | 248,530.629 | 88,815.023 | 173,017.098 |
| [`__12.opt.1bcc4c911223d86e.s`](opt/__12.opt.1bcc4c911223d86e.s) | 240,935.922 | 87,682.918 | 171,379.816 |
| [`__13.opt.62f969855df60a24.s`](opt/__13.opt.62f969855df60a24.s) | 240,500.519 | 87,595.969 | 170,346.582 |
| [`__14.opt.2a6c1e41488f4c8f.s`](opt/__14.opt.2a6c1e41488f4c8f.s) | 229,575.848 | 87,245.430 | 170,444.070 |
| [`__15.opt.5f3fb2b718cddcdb.s`](opt/__15.opt.5f3fb2b718cddcdb.s) | 226,674.347 | 86,459.789 | 169,648.270 |
| [`__16.opt.c36740e709998a39.s`](opt/__16.opt.c36740e709998a39.s) | 213,552.036 | 97,948.258* | 185,564.195* |
| [`__17.opt.03f232018a09fa16.s`](opt/__17.opt.03f232018a09fa16.s) | 193,753.327 | 95,850.184* | 174,135.512* |
| [`__18.opt.9dbf2efbc8c87f99.s`](opt/__18.opt.9dbf2efbc8c87f99.s) | 274,869.106 | 66,064.902 | 108,070.133 |
| [`__19.opt.1f995ebebb59eabe.s`](opt/__19.opt.1f995ebebb59eabe.s) | 269,092.721 | 65,695.125 | 113,106.805 |
| [`__20.opt.4fc0a85acf0d9345.s`](opt/__20.opt.4fc0a85acf0d9345.s) | 274,096.371 | 66,198.832 | 111,815.020 |
