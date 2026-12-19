# mul32768

## ABI

Registers `x0` (`out`), `x1` (`a`), and `x2` (`b`) carry the buffer
pointers under AAPCS64.

```c
void mul32768(uint64_t out[1024], const uint64_t a[512], const uint64_t b[512]);
```

The operands are unsigned 32768-bit integers in little-endian 64-bit limbs.

### Preconditions

- `a` and `b` each provide 512 readable limbs. `out` provides
  1,024 writable limbs. All three buffers are disjoint and
  eight-byte aligned.

### Postconditions

- `out` receives all 1,024 limbs of the full 65536-bit unsigned product.
  Both inputs and AAPCS64 callee-saved state are preserved.

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__17.opt.cc30fb9f83354636.s`](opt/__17.opt.cc30fb9f83354636.s) | **78,594.325** |
| Apple M4 P-core | [`__20.opt.2c9c0e8f525cbe0d.s`](opt/__20.opt.2c9c0e8f525cbe0d.s) | **30,659.049** |
| Apple M4 E-core | [`__21.opt.de60c5b2daff6625.s`](opt/__21.opt.de60c5b2daff6625.s) | **50,167.543** |

\* Historical M4 measurements used `x29` as scratch. The current M4 runner rejects these kernels to preserve the [Apple frame pointer](https://developer.apple.com/documentation/xcode/writing-arm64-code-for-apple-platforms).

## Archived assembly cycle counts

In the Cortex-A76 column, rows `__0` and `__16` onward report standalone
medians. The other rows in that column report paired medians.

| Archived assembly | Cortex-A76 hardware cycles/call | Apple M4 P-core PMU cycles/call | Apple M4 E-core PMU cycles/call |
| --- | ---: | ---: | ---: |
| [`__0.opt.70155f1973c146c0.s`](opt/__0.opt.70155f1973c146c0.s) | 171,610.762 | 82,534.066 | 147,299.688 |
| [`__1.opt.6d86a5cc56302ea3.s`](opt/__1.opt.6d86a5cc56302ea3.s) | 159,012.297 | 76,717.021 | 141,323.232 |
| [`__2.opt.76c519ca3ea6905c.s`](opt/__2.opt.76c519ca3ea6905c.s) | 157,579.457 | 77,294.264 | 139,729.451 |
| [`__3.opt.cfdf019ec4977521.s`](opt/__3.opt.cfdf019ec4977521.s) | 152,747.699 | 50,175.131 | 91,947.938 |
| [`__4.opt.08da50a9c0d9f19d.s`](opt/__4.opt.08da50a9c0d9f19d.s) | 139,138.625 | 43,422.178 | 84,806.631 |
| [`__5.opt.a40bcaa0652571aa.s`](opt/__5.opt.a40bcaa0652571aa.s) | 133,379.112 | 45,114.088 | 84,319.289 |
| [`__6.opt.fd7f63bb9862a5e2.s`](opt/__6.opt.fd7f63bb9862a5e2.s) | 130,200.897 | 45,727.781 | 83,266.266 |
| [`__7.opt.60d38082b58bb8b6.s`](opt/__7.opt.60d38082b58bb8b6.s) | 119,351.361 | 42,107.543 | 75,818.529 |
| [`__8.opt.7861344cfa35e394.s`](opt/__8.opt.7861344cfa35e394.s) | 114,691.956 | 41,496.859 | 78,772.750 |
| [`__9.opt.bcc0ae20b038f685.s`](opt/__9.opt.bcc0ae20b038f685.s) | 113,819.750 | 41,165.139 | 78,600.943 |
| [`__10.opt.fa0567a3a59e7f43.s`](opt/__10.opt.fa0567a3a59e7f43.s) | 112,996.905 | 40,095.619 | 78,508.553 |
| [`__11.opt.eff4e5d872cc509d.s`](opt/__11.opt.eff4e5d872cc509d.s) | 110,730.360 | 39,921.537 | 78,553.295 |
| [`__12.opt.5eb7648be48e222a.s`](opt/__12.opt.5eb7648be48e222a.s) | 110,377.855 | 39,903.195 | 78,242.426 |
| [`__13.opt.ccbc869d932758a8.s`](opt/__13.opt.ccbc869d932758a8.s) | 106,077.669 | 39,575.930 | 78,388.404 |
| [`__14.opt.72b7030eb8168f4e.s`](opt/__14.opt.72b7030eb8168f4e.s) | 104,971.417 | 39,741.660 | 79,437.006 |
| [`__15.opt.575b03c3bda6f511.s`](opt/__15.opt.575b03c3bda6f511.s) | 103,862.315 | 39,208.891 | 77,547.742 |
| [`__16.opt.d77584f7ffb86e3d.s`](opt/__16.opt.d77584f7ffb86e3d.s) | 79,659.493 | 40,031.666* | 75,397.791* |
| [`__17.opt.cc30fb9f83354636.s`](opt/__17.opt.cc30fb9f83354636.s) | 78,594.325 | 39,486.787* | 73,956.135* |
| [`__18.opt.69743bc84e3c6a5d.s`](opt/__18.opt.69743bc84e3c6a5d.s) | 123,857.353 | 30,913.482 | 50,625.422 |
| [`__19.opt.ab52cd486bf207dc.s`](opt/__19.opt.ab52cd486bf207dc.s) | 122,302.757 | 31,046.430 | 50,392.529 |
| [`__20.opt.2c9c0e8f525cbe0d.s`](opt/__20.opt.2c9c0e8f525cbe0d.s) | 122,402.417 | 30,659.049 | 51,914.574 |
| [`__21.opt.de60c5b2daff6625.s`](opt/__21.opt.de60c5b2daff6625.s) | 121,812.070 | 30,960.531 | 50,167.543 |
