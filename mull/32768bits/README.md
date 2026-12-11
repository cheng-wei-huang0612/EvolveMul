# Unsigned 32768-bit multiplication on Raspberry Pi 5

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

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__15.opt.575b03c3bda6f511.s`](opt/__15.opt.575b03c3bda6f511.s) | **103,862.315** |

## Archived assembly cycle counts

The `__0` row reports the opening standalone median. Other rows report
paired medians.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.70155f1973c146c0.s`](opt/__0.opt.70155f1973c146c0.s) | 171,610.762 |
| [`__1.opt.6d86a5cc56302ea3.s`](opt/__1.opt.6d86a5cc56302ea3.s) | 159,012.297 |
| [`__2.opt.76c519ca3ea6905c.s`](opt/__2.opt.76c519ca3ea6905c.s) | 157,579.457 |
| [`__3.opt.cfdf019ec4977521.s`](opt/__3.opt.cfdf019ec4977521.s) | 152,747.699 |
| [`__4.opt.08da50a9c0d9f19d.s`](opt/__4.opt.08da50a9c0d9f19d.s) | 139,138.625 |
| [`__5.opt.a40bcaa0652571aa.s`](opt/__5.opt.a40bcaa0652571aa.s) | 133,379.112 |
| [`__6.opt.fd7f63bb9862a5e2.s`](opt/__6.opt.fd7f63bb9862a5e2.s) | 130,200.897 |
| [`__7.opt.60d38082b58bb8b6.s`](opt/__7.opt.60d38082b58bb8b6.s) | 119,351.361 |
| [`__8.opt.7861344cfa35e394.s`](opt/__8.opt.7861344cfa35e394.s) | 114,691.956 |
| [`__9.opt.bcc0ae20b038f685.s`](opt/__9.opt.bcc0ae20b038f685.s) | 113,819.750 |
| [`__10.opt.fa0567a3a59e7f43.s`](opt/__10.opt.fa0567a3a59e7f43.s) | 112,996.905 |
| [`__11.opt.eff4e5d872cc509d.s`](opt/__11.opt.eff4e5d872cc509d.s) | 110,730.360 |
| [`__12.opt.5eb7648be48e222a.s`](opt/__12.opt.5eb7648be48e222a.s) | 110,377.855 |
| [`__13.opt.ccbc869d932758a8.s`](opt/__13.opt.ccbc869d932758a8.s) | 106,077.669 |
| [`__14.opt.72b7030eb8168f4e.s`](opt/__14.opt.72b7030eb8168f4e.s) | 104,971.417 |
| [`__15.opt.575b03c3bda6f511.s`](opt/__15.opt.575b03c3bda6f511.s) | 103,862.315 |
