# mul24576

## ABI

Registers `x0` (`out`), `x1` (`a`), and `x2` (`b`) carry the buffer
pointers under AAPCS64.

```c
void mul24576(uint64_t out[768], const uint64_t a[384], const uint64_t b[384]);
```

The operands are unsigned 24576-bit integers in little-endian 64-bit limbs.

### Preconditions

- `a` and `b` each provide 384 readable limbs. `out` provides
  768 writable limbs. All three buffers are disjoint and
  eight-byte aligned.

### Postconditions

- `out` receives all 768 limbs of the full 49152-bit unsigned product.
  Both inputs and AAPCS64 callee-saved state are preserved.

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__10.opt.fc09a2fa59aa87e9.s`](opt/__10.opt.fc09a2fa59aa87e9.s) | **49,240.193** |
| Apple M4 P-core | [`__16.opt.72039448451cc97d.s`](opt/__16.opt.72039448451cc97d.s) | **21,659.850** |
| Apple M4 E-core | [`__17.opt.1a96d17f39fbfc68.s`](opt/__17.opt.1a96d17f39fbfc68.s) | **35,283.406** |

\* Historical M4 measurements used `x29` as scratch. The current M4 runner rejects these kernels to preserve the [Apple frame pointer](https://developer.apple.com/documentation/xcode/writing-arm64-code-for-apple-platforms).

## Archived assembly cycle counts

In the Cortex-A76 column, rows `__0` and `__8` onward report standalone
medians. The other rows in that column show the mean of the candidate
medians in matched Pi 5 brackets against `__0`.

| Archived assembly | Cortex-A76 hardware cycles/call | Apple M4 P-core PMU cycles/call | Apple M4 E-core PMU cycles/call |
| --- | ---: | ---: | ---: |
| [`__0.opt.193c2e151099b717.s`](opt/__0.opt.193c2e151099b717.s) | 74,188.326 | 32,164.990* | 64,187.539* |
| [`__1.opt.dd7792616b201638.s`](opt/__1.opt.dd7792616b201638.s) | 73,118.875 | 31,798.326* | 63,624.910* |
| [`__2.opt.7344eead62330725.s`](opt/__2.opt.7344eead62330725.s) | 68,576.232 | 30,287.357* | 61,964.023* |
| [`__3.opt.4a89506652d8a6e3.s`](opt/__3.opt.4a89506652d8a6e3.s) | 68,347.707 | 29,403.828* | 62,265.336* |
| [`__4.opt.b76e3b497bba7445.s`](opt/__4.opt.b76e3b497bba7445.s) | 120,271.178 | 27,292.246 | 48,251.713 |
| [`__5.opt.6311470cc2c7f4ab.s`](opt/__5.opt.6311470cc2c7f4ab.s) | 67,164.554 | 28,597.482* | 60,901.158* |
| [`__6.opt.8340d94412aa0cd8.s`](opt/__6.opt.8340d94412aa0cd8.s) | 66,728.705 | 28,339.492* | 60,480.580* |
| [`__7.opt.91bccb0357346e5f.s`](opt/__7.opt.91bccb0357346e5f.s) | 66,601.174 | 28,173.932* | 59,942.129* |
| [`__8.opt.1d2da0d054e77107.s`](opt/__8.opt.1d2da0d054e77107.s) | 66,113.038 | 28,031.457* | 59,883.916* |
| [`__9.opt.93c267277d3280bd.s`](opt/__9.opt.93c267277d3280bd.s) | 49,774.054 | 26,471.996* | 47,225.799* |
| [`__10.opt.fc09a2fa59aa87e9.s`](opt/__10.opt.fc09a2fa59aa87e9.s) | 49,240.193 | 25,747.953* | 46,296.244* |
| [`__11.opt.e9fa4a885058145c.s`](opt/__11.opt.e9fa4a885058145c.s) | 57,606.546 | 23,855.176 | 48,785.811 |
| [`__12.opt.e9a156a97b2c366d.s`](opt/__12.opt.e9a156a97b2c366d.s) | 69,007.577 | 27,343.654 | 44,619.115 |
| [`__13.opt.0a4878d1cfddaf01.s`](opt/__13.opt.0a4878d1cfddaf01.s) | 64,300.358 | 25,563.139 | 42,333.131 |
| [`__14.opt.5ade645f7fa790d3.s`](opt/__14.opt.5ade645f7fa790d3.s) | 89,849.418 | 22,416.486 | 35,406.271 |
| [`__15.opt.1187737dc592d2e9.s`](opt/__15.opt.1187737dc592d2e9.s) | 91,432.386 | 21,748.900 | 36,090.564 |
| [`__16.opt.72039448451cc97d.s`](opt/__16.opt.72039448451cc97d.s) | 91,030.668 | 21,659.850 | 37,141.598 |
| [`__17.opt.1a96d17f39fbfc68.s`](opt/__17.opt.1a96d17f39fbfc68.s) | 88,831.201 | 22,324.914 | 35,283.406 |
