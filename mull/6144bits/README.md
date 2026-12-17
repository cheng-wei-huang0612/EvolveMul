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
| Apple M4 P-core | [`__10.opt.5e869abf262b52e5.s`](opt/__10.opt.5e869abf262b52e5.s) | **2,978.787**\* |
| Apple M4 E-core | [`__11.opt.610f2b55ad16ee83.s`](opt/__11.opt.610f2b55ad16ee83.s) | **5,936.825**\* |

\* Marked M4 results use kernels that temporarily repurpose `x29` and restore it on return. This violates the [Apple frame-pointer rule](https://developer.apple.com/documentation/xcode/writing-arm64-code-for-apple-platforms) and can break stack unwinding during the call. These M4 results are for benchmarking only.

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

<details>
<summary>Symbolic source provenance</summary>

The SHA-256 digests identify the symbolic sources supplied to SLOTHY.

| Retained source | SHA-256 |
| --- | --- |
| [`__0.sym.s`](sym/__0.sym.s) | `fec407b0c0ca66d08f499e50ef7ca32acf20a40c609f5b96ba8e36b6944f6050` |
| [`__1.sym.s`](sym/__1.sym.s) | `6699e78062906883165cf05ae9d2d326293af98778eb90c72921a93b66f77279` |
| [`__2.sym.s`](sym/__2.sym.s) | `425a283d322df9f26b634108a36eff455e306ad19dba6185c880bea88e801991` |
| [`__3.sym.s`](sym/__3.sym.s) | `ac9654475176b2ce09b3ab068c7fd8d0145dba2df77ce83f859749b967e6c0a2` |
| [`__4.sym.s`](sym/__4.sym.s) | `cf8e110a632238b1ecfcbbe35c6d515772fac0dc3cc3828295d33a0230726e3c` |
| [`__5.sym.s`](sym/__5.sym.s) | `bec0375532e0a6d4b95328b68e7c40d6a440bd49653d347bf520a1269185f987` |
| [`__6.sym.s`](sym/__6.sym.s) | `84a22498da93812c1c488ab982cf87fe813d8977d4c0e9a523695f8d2e34cc99` |
| [`__7.sym.s`](sym/__7.sym.s) | `6d3d8b35b08461ec5335956949fed2766ceb76bd27c0d17dff0bcf6d73cf0e74` |
| [`__8.sym.s`](sym/__8.sym.s) | `ac2cf42dac711361799ede41872790d4301e293b862c011b6b3f4d3c57fad39e` |
| [`__9.sym.s`](sym/__9.sym.s) | `b17d9d485159464fb1930998b35451a68112473af77312740fea3f4c21e60991` |
| [`__10.sym.s`](sym/__10.sym.s) | `d3e53e9951876ea826150d0adacf44342d9ce26cfe3aeaabef4a663a6f88e590` |
| [`__11.sym.s`](sym/__11.sym.s) | `f98b92643fde658ee30494958f6cc83f70bc728eb92aea2bd06e8ebfd605f7fd` |

</details>
