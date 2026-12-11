# Unsigned 65536-bit multiplication on Raspberry Pi 5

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

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__15.opt.5f3fb2b718cddcdb.s`](opt/__15.opt.5f3fb2b718cddcdb.s) | **226,674.347** |

## Archived assembly cycle counts

The `__0` row reports the opening standalone median. Other rows report
paired medians.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.b8af5747c486405c.s`](opt/__0.opt.b8af5747c486405c.s) | 524,998.921 |
| [`__1.opt.7c3b46e9e52dedb6.s`](opt/__1.opt.7c3b46e9e52dedb6.s) | 457,587.598 |
| [`__2.opt.ccc47f7b12c98083.s`](opt/__2.opt.ccc47f7b12c98083.s) | 385,088.976 |
| [`__3.opt.fb1fae02421ff95a.s`](opt/__3.opt.fb1fae02421ff95a.s) | 329,031.025 |
| [`__4.opt.472798c86611c2a8.s`](opt/__4.opt.472798c86611c2a8.s) | 303,411.469 |
| [`__5.opt.87570709086f544c.s`](opt/__5.opt.87570709086f544c.s) | 295,700.408 |
| [`__6.opt.82807f3870c12526.s`](opt/__6.opt.82807f3870c12526.s) | 289,201.022 |
| [`__7.opt.806a3dce59220d9f.s`](opt/__7.opt.806a3dce59220d9f.s) | 279,905.800 |
| [`__8.opt.0823a3d8787d8eaf.s`](opt/__8.opt.0823a3d8787d8eaf.s) | 260,115.491 |
| [`__9.opt.051632bd7a844f4d.s`](opt/__9.opt.051632bd7a844f4d.s) | 252,416.033 |
| [`__10.opt.f77ca7f7f664c2bc.s`](opt/__10.opt.f77ca7f7f664c2bc.s) | 250,844.323 |
| [`__11.opt.c30c8fd6d3a8b569.s`](opt/__11.opt.c30c8fd6d3a8b569.s) | 248,530.629 |
| [`__12.opt.1bcc4c911223d86e.s`](opt/__12.opt.1bcc4c911223d86e.s) | 240,935.922 |
| [`__13.opt.62f969855df60a24.s`](opt/__13.opt.62f969855df60a24.s) | 240,500.519 |
| [`__14.opt.2a6c1e41488f4c8f.s`](opt/__14.opt.2a6c1e41488f4c8f.s) | 229,575.848 |
| [`__15.opt.5f3fb2b718cddcdb.s`](opt/__15.opt.5f3fb2b718cddcdb.s) | 226,674.347 |
