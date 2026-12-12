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
| Cortex-A76 | [`__8.opt.1d2da0d054e77107.s`](opt/__8.opt.1d2da0d054e77107.s) | **66,113.038** |

Balanced Toom-3 uses five 8192-bit Karatsuba products that share one
vector save area. Signed point extensions enter the high and difference
products in each child. Four-word subtraction chains feed the scaled
exact division by three.

The standalone package passed 120,212 reference cases
and both ABI checks on Pi 5 and in ARM64 Docker.
The optimized archive SHA-256 is `1d2da0d054e77107abc9eaa2b5a7d57480fe476d474fc15d65dc44177387433f`.

SLOTHY used [`__8.sym.s`](sym/__8.sym.s) to produce the selected archive.

## Archived assembly cycle counts

The opening and selected rows use standalone medians. Other rows show
the mean of the candidate medians in matched Pi 5 brackets against `__0`.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.193c2e151099b717.s`](opt/__0.opt.193c2e151099b717.s) | 74,188.326 |
| [`__1.opt.dd7792616b201638.s`](opt/__1.opt.dd7792616b201638.s) | 73,118.875 |
| [`__2.opt.7344eead62330725.s`](opt/__2.opt.7344eead62330725.s) | 68,576.232 |
| [`__3.opt.4a89506652d8a6e3.s`](opt/__3.opt.4a89506652d8a6e3.s) | 68,347.707 |
| [`__4.opt.b76e3b497bba7445.s`](opt/__4.opt.b76e3b497bba7445.s) | 120,271.178 |
| [`__5.opt.6311470cc2c7f4ab.s`](opt/__5.opt.6311470cc2c7f4ab.s) | 67,164.554 |
| [`__6.opt.8340d94412aa0cd8.s`](opt/__6.opt.8340d94412aa0cd8.s) | 66,728.705 |
| [`__7.opt.91bccb0357346e5f.s`](opt/__7.opt.91bccb0357346e5f.s) | 66,601.174 |
| [`__8.opt.1d2da0d054e77107.s`](opt/__8.opt.1d2da0d054e77107.s) | 66,113.038 |

<details>
<summary>Symbolic source provenance</summary>

The SHA-256 digests identify the symbolic sources supplied to SLOTHY.

| Retained source | SHA-256 |
| --- | --- |
| [`__1.sym.s`](sym/__1.sym.s) | `a6df9c653992d83de645e193aac6f847a30494cbc33abc62abbc03cf63762e60` |
| [`__2.sym.s`](sym/__2.sym.s) | `141ca50c1f0c94aed9ce4993b7af392a843b74472221f6ab81c5cfb1ed27bb26` |
| [`__3.sym.s`](sym/__3.sym.s) | `5a98cad18b5b88a9d71a48509a86c062a6bc9451aa86af5f2f43f5c8f5aa5acd` |
| [`__4.sym.s`](sym/__4.sym.s) | `6c9176083d82b834889d6aff6e87ea8142cc7773dda88b668a0f5ab07ed01dcc` |
| [`__5.sym.s`](sym/__5.sym.s) | `93e966b1ac33fe4ee36f2acd822b6dc62c413c1d676352a21c5c7262b23b1226` |
| [`__6.sym.s`](sym/__6.sym.s) | `84ceac09902b9f76839cf4ca5b4d51db1e82ff783ffbc993e304b0be20d3fb0b` |
| [`__7.sym.s`](sym/__7.sym.s) | `0fccb01d8cabc7c9224b9eb3b48a1fda607439aab66c75f9b3365cfae34227c1` |
| [`__8.sym.s`](sym/__8.sym.s) | `d16d54bda9798f2d2b0db8b9ae3efc64fd687b9ef7d296c152f3dbee166a8815` |

</details>
