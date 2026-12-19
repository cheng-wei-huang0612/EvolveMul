# mul12288

## ABI

Registers `x0` (`out`), `x1` (`a`), and `x2` (`b`) carry the buffer
pointers under AAPCS64.

```c
void mul12288(uint64_t out[384], const uint64_t a[192], const uint64_t b[192]);
```

The operands are unsigned 12288-bit integers in little-endian 64-bit limbs.

### Preconditions

- `a` and `b` each provide 192 readable limbs. `out` provides
  384 writable limbs. All three buffers are disjoint and
  eight-byte aligned.

### Postconditions

- `out` receives all 384 limbs of the full 24576-bit unsigned product.
  Both inputs and AAPCS64 callee-saved state are preserved.

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__10.opt.a033f48010d1dcae.s`](opt/__10.opt.a033f48010d1dcae.s) | **18,791.290** |
| Apple M4 P-core | [`__16.opt.45b472f070f61150.s`](opt/__16.opt.45b472f070f61150.s) | **8,713.442** |
| Apple M4 E-core | [`__17.opt.ba531d1d42e37a0c.s`](opt/__17.opt.ba531d1d42e37a0c.s) | **15,287.194** |

\* Historical M4 measurements used `x29` as scratch. The current M4 runner rejects these kernels to preserve the [Apple frame pointer](https://developer.apple.com/documentation/xcode/writing-arm64-code-for-apple-platforms).

## Archived assembly cycle counts

In the Cortex-A76 column, rows `__0` and `__8` onward report standalone
medians. The other rows in that column show the mean of the candidate
medians in matched Pi 5 brackets against `__0`.

| Archived assembly | Cortex-A76 hardware cycles/call | Apple M4 P-core PMU cycles/call | Apple M4 E-core PMU cycles/call |
| --- | ---: | ---: | ---: |
| [`__0.opt.7293164375fc7d92.s`](opt/__0.opt.7293164375fc7d92.s) | 29,264.789 | 12,830.691* | 24,371.112* |
| [`__1.opt.a7317580d84e1893.s`](opt/__1.opt.a7317580d84e1893.s) | 28,759.206 | 12,701.794* | 24,134.074* |
| [`__2.opt.04320e232aaf8c38.s`](opt/__2.opt.04320e232aaf8c38.s) | 26,464.503 | 11,992.540* | 23,071.774* |
| [`__3.opt.71531496c768f033.s`](opt/__3.opt.71531496c768f033.s) | 26,301.111 | 11,637.249* | 23,066.102* |
| [`__4.opt.92df9dd9a4021f00.s`](opt/__4.opt.92df9dd9a4021f00.s) | 25,677.791 | 10,573.729* | 23,403.152* |
| [`__5.opt.95e8fbfd07477ab9.s`](opt/__5.opt.95e8fbfd07477ab9.s) | 25,479.052 | 10,568.588* | 23,256.796* |
| [`__6.opt.59120d903d507856.s`](opt/__6.opt.59120d903d507856.s) | 24,486.815 | 10,458.151* | 21,932.521* |
| [`__7.opt.82d66e59e76778e4.s`](opt/__7.opt.82d66e59e76778e4.s) | 24,392.836 | 10,391.770* | 21,747.611* |
| [`__8.opt.67823d5633c0c8c7.s`](opt/__8.opt.67823d5633c0c8c7.s) | 24,163.456 | 10,331.936* | 21,486.363* |
| [`__9.opt.66e9bd0f8beef08a.s`](opt/__9.opt.66e9bd0f8beef08a.s) | 19,103.606 | 9,612.216* | 17,415.880* |
| [`__10.opt.a033f48010d1dcae.s`](opt/__10.opt.a033f48010d1dcae.s) | 18,791.290 | 9,277.662* | 16,812.484* |
| [`__11.opt.c0205d9235d62d71.s`](opt/__11.opt.c0205d9235d62d71.s) | 19,274.706 | 9,137.082 | 16,879.364 |
| [`__11.opt.e4d360ddefaf80d3.s`](opt/__11.opt.e4d360ddefaf80d3.s) | 19,248.814 | 9,115.718 | 16,688.787 |
| [`__12.opt.cdb12a48e96e8dc8.s`](opt/__12.opt.cdb12a48e96e8dc8.s) | 21,518.076 | 8,899.562 | 17,765.082 |
| [`__13.opt.a4aadc698f5a343c.s`](opt/__13.opt.a4aadc698f5a343c.s) | 25,269.822 | 9,995.062 | 16,476.030 |
| [`__14.opt.c2396ff2e1c92a6d.s`](opt/__14.opt.c2396ff2e1c92a6d.s) | 23,773.328 | 9,462.618 | 15,931.248 |
| [`__15.opt.904ae7f06f6f0481.s`](opt/__15.opt.904ae7f06f6f0481.s) | 23,738.181 | 9,482.592 | 15,568.774 |
| [`__16.opt.45b472f070f61150.s`](opt/__16.opt.45b472f070f61150.s) | 22,315.064 | 8,713.442 | 16,743.028 |
| [`__17.opt.ba531d1d42e37a0c.s`](opt/__17.opt.ba531d1d42e37a0c.s) | 23,819.533 | 9,539.560 | 15,287.194 |
