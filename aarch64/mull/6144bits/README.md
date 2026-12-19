# mul6144

## ABI

Registers `x0` (`out`), `x1` (`a`), and `x2` (`b`) carry the buffer
pointers under AAPCS64.

```c
void mul6144(uint64_t out[192], const uint64_t a[96], const uint64_t b[96]);
```

The operands are unsigned 6144-bit integers in little-endian 64-bit limbs.

### Preconditions

- `a` and `b` each provide 96 readable limbs. `out` provides
  192 writable limbs. All three buffers are disjoint and
  eight-byte aligned.

### Postconditions

- `out` receives all 192 limbs of the full 12288-bit unsigned product.
  Both inputs and AAPCS64 callee-saved state are preserved.

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__11.opt.610f2b55ad16ee83.s`](opt/__11.opt.610f2b55ad16ee83.s) | **6,542.940** |
| Apple M4 P-core | [`__19.opt.4038dfab6a56f576.s`](opt/__19.opt.4038dfab6a56f576.s) | **2,724.714** |
| Apple M4 E-core | [`__20.opt.7cde57cadacf42ae.s`](opt/__20.opt.7cde57cadacf42ae.s) | **4,966.584** |

\* Historical M4 measurements used `x29` as scratch. The current M4 runner rejects these kernels to preserve the [Apple frame pointer](https://developer.apple.com/documentation/xcode/writing-arm64-code-for-apple-platforms).

## Archived assembly cycle counts

In the Cortex-A76 column, rows `__0` and `__8` onward report standalone
medians. The other rows in that column show the mean of the candidate
medians in matched Pi 5 brackets against `__0`.

| Archived assembly | Cortex-A76 hardware cycles/call | Apple M4 P-core PMU cycles/call | Apple M4 E-core PMU cycles/call |
| --- | ---: | ---: | ---: |
| [`__0.opt.712abaad9d078183.s`](opt/__0.opt.712abaad9d078183.s) | 12,899.905 | 6,118.312 | 10,881.338 |
| [`__1.opt.2f9425aedae03162.s`](opt/__1.opt.2f9425aedae03162.s) | 12,626.513 | 6,042.173 | 10,700.283 |
| [`__2.opt.5df1e9679d767b9b.s`](opt/__2.opt.5df1e9679d767b9b.s) | 11,461.780 | 5,746.550 | 10,249.206 |
| [`__3.opt.7431ad0004f3f983.s`](opt/__3.opt.7431ad0004f3f983.s) | 8,529.319 | 3,380.297 | 7,589.026 |
| [`__4.opt.f1eab7988f99b236.s`](opt/__4.opt.f1eab7988f99b236.s) | 8,372.190 | 3,376.403 | 7,568.500 |
| [`__5.opt.863cd0c6a7ed795e.s`](opt/__5.opt.863cd0c6a7ed795e.s) | 8,249.389 | 3,351.973 | 7,492.323 |
| [`__6.opt.553d7ac7b93f626d.s`](opt/__6.opt.553d7ac7b93f626d.s) | 8,190.323 | 3,359.545 | 7,480.118 |
| [`__7.opt.db71f3b0738b24e2.s`](opt/__7.opt.db71f3b0738b24e2.s) | 8,039.859 | 3,275.079 | 7,285.237 |
| [`__8.opt.f7ffe51c5789ea8c.s`](opt/__8.opt.f7ffe51c5789ea8c.s) | 7,969.992 | 3,235.303 | 7,274.415 |
| [`__9.opt.f8e7c60d1e1b81d4.s`](opt/__9.opt.f8e7c60d1e1b81d4.s) | 6,872.529 | 3,037.454* | 6,320.648* |
| [`__10.opt.5e869abf262b52e5.s`](opt/__10.opt.5e869abf262b52e5.s) | 6,656.942 | 2,978.787* | 6,099.646* |
| [`__11.opt.610f2b55ad16ee83.s`](opt/__11.opt.610f2b55ad16ee83.s) | 6,542.940 | 3,394.200* | 5,936.825* |
| [`__12.opt.0e20a790b0980dfb.s`](opt/__12.opt.0e20a790b0980dfb.s) | 7,136.586 | 2,809.977 | 5,887.875 |
| [`__13.opt.37bc481dc388e97b.s`](opt/__13.opt.37bc481dc388e97b.s) | 6,956.470 | 2,896.866 | 5,460.118 |
| [`__14.opt.fade207a0ff19e21.s`](opt/__14.opt.fade207a0ff19e21.s) | 8,638.406 | 3,003.310 | 5,127.093 |
| [`__15.opt.6193e5ba59c01259.s`](opt/__15.opt.6193e5ba59c01259.s) | 7,055.654 | 2,784.522 | 5,764.911 |
| [`__16.opt.ed07b43b8e40ad30.s`](opt/__16.opt.ed07b43b8e40ad30.s) | 8,747.544 | 3,034.663 | 5,091.909 |
| [`__17.opt.d8b86e27ef7abdf9.s`](opt/__17.opt.d8b86e27ef7abdf9.s) | 7,437.057 | 2,746.494 | 6,055.719 |
| [`__18.opt.e4b67c98cc457534.s`](opt/__18.opt.e4b67c98cc457534.s) | 8,509.224 | 2,979.068 | 4,990.609 |
| [`__19.opt.4038dfab6a56f576.s`](opt/__19.opt.4038dfab6a56f576.s) | 7,294.147 | 2,724.714 | 5,686.570 |
| [`__20.opt.7cde57cadacf42ae.s`](opt/__20.opt.7cde57cadacf42ae.s) | 8,400.789 | 2,946.337 | 4,966.584 |
