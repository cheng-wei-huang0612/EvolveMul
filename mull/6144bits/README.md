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
| Cortex-A76 | [`__8.opt.f7ffe51c5789ea8c.s`](opt/__8.opt.f7ffe51c5789ea8c.s) | **7,969.992** |

Each input has six blocks of 18 radix-57 pairs. A three-way split and
binary Karatsuba produce 15 Short9 tiles and three direct convolutions.
Projection shares the overlapping columns before a single carry pass.
The two endpoint columns come directly from the original products.

The standalone package passed 45,728 reference cases
and both ABI checks on Pi 5 and in ARM64 Docker.
The optimized archive SHA-256 is `f7ffe51c5789ea8c83f3d39cc19316bbf85ae7f0aa03872d80093959fde5906b`.

SLOTHY used [`__8.sym.s`](sym/__8.sym.s) to produce the selected archive.

## Archived assembly cycle counts

The opening and selected rows use standalone medians. Other rows show
the mean of the candidate medians in matched Pi 5 brackets against `__0`.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.712abaad9d078183.s`](opt/__0.opt.712abaad9d078183.s) | 12,899.905 |
| [`__1.opt.2f9425aedae03162.s`](opt/__1.opt.2f9425aedae03162.s) | 12,626.513 |
| [`__2.opt.5df1e9679d767b9b.s`](opt/__2.opt.5df1e9679d767b9b.s) | 11,461.780 |
| [`__3.opt.7431ad0004f3f983.s`](opt/__3.opt.7431ad0004f3f983.s) | 8,529.319 |
| [`__4.opt.f1eab7988f99b236.s`](opt/__4.opt.f1eab7988f99b236.s) | 8,372.190 |
| [`__5.opt.863cd0c6a7ed795e.s`](opt/__5.opt.863cd0c6a7ed795e.s) | 8,249.389 |
| [`__6.opt.553d7ac7b93f626d.s`](opt/__6.opt.553d7ac7b93f626d.s) | 8,190.323 |
| [`__7.opt.db71f3b0738b24e2.s`](opt/__7.opt.db71f3b0738b24e2.s) | 8,039.859 |
| [`__8.opt.f7ffe51c5789ea8c.s`](opt/__8.opt.f7ffe51c5789ea8c.s) | 7,969.992 |

<details>
<summary>Symbolic source provenance</summary>

The SHA-256 digests identify the symbolic sources supplied to SLOTHY.

| Retained source | SHA-256 |
| --- | --- |
| [`__1.sym.s`](sym/__1.sym.s) | `6699e78062906883165cf05ae9d2d326293af98778eb90c72921a93b66f77279` |
| [`__2.sym.s`](sym/__2.sym.s) | `425a283d322df9f26b634108a36eff455e306ad19dba6185c880bea88e801991` |
| [`__3.sym.s`](sym/__3.sym.s) | `ac9654475176b2ce09b3ab068c7fd8d0145dba2df77ce83f859749b967e6c0a2` |
| [`__4.sym.s`](sym/__4.sym.s) | `cf8e110a632238b1ecfcbbe35c6d515772fac0dc3cc3828295d33a0230726e3c` |
| [`__5.sym.s`](sym/__5.sym.s) | `bec0375532e0a6d4b95328b68e7c40d6a440bd49653d347bf520a1269185f987` |
| [`__6.sym.s`](sym/__6.sym.s) | `84a22498da93812c1c488ab982cf87fe813d8977d4c0e9a523695f8d2e34cc99` |
| [`__7.sym.s`](sym/__7.sym.s) | `6d3d8b35b08461ec5335956949fed2766ceb76bd27c0d17dff0bcf6d73cf0e74` |
| [`__8.sym.s`](sym/__8.sym.s) | `ac2cf42dac711361799ede41872790d4301e293b862c011b6b3f4d3c57fad39e` |

</details>
