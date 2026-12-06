# Unsigned 256-bit multiplication on Pi 5

## ABI

Registers `x0` (`out`), `x1` (`a`), `x2` (`b`) carry the arguments in order under
AAPCS64. All arguments are buffer pointers.

```c
void mul256(uint64_t out[8], const uint64_t a[4], const uint64_t b[4]);
```

The operands are unsigned 256-bit integers in little-endian 64-bit limbs.

### Preconditions

- `a` and `b` each provide 4 readable limbs. `out` provides 8 writable limbs. All three
  buffers are disjoint and eight-byte aligned.

### Postconditions

- `out` receives all 8 limbs of the full 512-bit unsigned product $AB$. Both inputs and
  AAPCS64 callee-saved state are preserved.

## Fastest measured assembly

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__23.opt.3c6fdadabdcf07aa.s`](opt/__23.opt.3c6fdadabdcf07aa.s) | **55.553** |

## Archived assembly cycle counts

Hardware columns report independent-call medians or matched measurements.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.329990f4180145d4.s`](opt/__0.opt.329990f4180145d4.s) | 112.002 |
| [`__1.opt.e0ab3a76a0c8fdb0.s`](opt/__1.opt.e0ab3a76a0c8fdb0.s) | 112.002 |
| [`__2.opt.973f747796652cb7.s`](opt/__2.opt.973f747796652cb7.s) | 112.006 |
| [`__3.opt.daf700a03b719792.s`](opt/__3.opt.daf700a03b719792.s) | 112.019 |
| [`__4.opt.bdf27cbd2d013518.s`](opt/__4.opt.bdf27cbd2d013518.s) | 80.002 |
| [`__5.opt.96979bbd0182f62d.s`](opt/__5.opt.96979bbd0182f62d.s) | 73.752 |
| [`__6.opt.931d560c66dec0b9.s`](opt/__6.opt.931d560c66dec0b9.s) | 84.626 |
| [`__7.opt.dead406418478d1e.s`](opt/__7.opt.dead406418478d1e.s) | [72.391](top/README.md#confirmation-after-ten-new-source-variants-2026-11-13-taipei) |
| [`__8.opt.300721da5e468098.s`](opt/__8.opt.300721da5e468098.s) | 76.037 |
| [`__9.opt.b5db8c931696ee81.s`](opt/__9.opt.b5db8c931696ee81.s) | 85.595 |
| [`__10.opt.da0fc786e82e0333.s`](opt/__10.opt.da0fc786e82e0333.s) | 85.037 |
| [`__11.opt.af16e6df1a0defb4.s`](opt/__11.opt.af16e6df1a0defb4.s) | 84.786 |
| [`__12.opt.f6bf8cd6b98615e7.s`](opt/__12.opt.f6bf8cd6b98615e7.s) | 87.250 |
| [`__13.opt.a668fb371c0293dd.s`](opt/__13.opt.a668fb371c0293dd.s) | 87.419 |
| [`__14.opt.3e0f1959e26aed9f.s`](opt/__14.opt.3e0f1959e26aed9f.s) | 87.659 |
| [`__15.opt.25dc3017de09b62d.s`](opt/__15.opt.25dc3017de09b62d.s) | 89.379 |
| [`__16.opt.bec1e2b92bdb3a9c.s`](opt/__16.opt.bec1e2b92bdb3a9c.s) | 85.033 |
| [`__17.opt.ea1453b62f42feff.s`](opt/__17.opt.ea1453b62f42feff.s) | 75.835 |
| [`__17.opt.5a8466237034020a.s`](opt/__17.opt.5a8466237034020a.s) | 73.429 |
| [`__18.opt.ce6db32ed2db566a.s`](opt/__18.opt.ce6db32ed2db566a.s) | 88.458 |
| [`__19.opt.f7849ef3eb77997d.s`](opt/__19.opt.f7849ef3eb77997d.s) | [70.264](top/README.md#earlier-__19-after-renewed-performance-search) |
| [`__20.opt.04d8fdc14b5b5ad0.s`](opt/__20.opt.04d8fdc14b5b5ad0.s) | [64.367](top/README.md#earlier-__20-selection) |
| [`__21.opt.e1f5eeaec44941e3.s`](opt/__21.opt.e1f5eeaec44941e3.s) | [64.248](top/README.md#earlier-__21-measurement) |
| [`__22.opt.4f230290d5f38114.s`](opt/__22.opt.4f230290d5f38114.s) | [57.717](top/README.md#earlier-__22-measurement) |
| [`__23.opt.3c6fdadabdcf07aa.s`](opt/__23.opt.3c6fdadabdcf07aa.s) | [55.553](top/README.md#selected-__23-measurement) |
