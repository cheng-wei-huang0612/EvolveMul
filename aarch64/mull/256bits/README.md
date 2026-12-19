# mul256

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

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__26.opt.e4b63c3bce94e083.s`](opt/__26.opt.e4b63c3bce94e083.s) | **41.957** |
| Apple M4 P-core | [`__30.opt.d2e7979d1ae9b7e4.s`](opt/__30.opt.d2e7979d1ae9b7e4.s) | **13.980** |
| Apple M4 E-core | [`__31.opt.964ce8be778c8b43.s`](opt/__31.opt.964ce8be778c8b43.s) | **34.724** |

## Archived assembly cycle counts

| Archived assembly | Cortex-A76 hardware cycles/call | Apple M4 P-core PMU cycles/call | Apple M4 E-core PMU cycles/call |
| --- | ---: | ---: | ---: |
| [`__0.opt.329990f4180145d4.s`](opt/__0.opt.329990f4180145d4.s) | 112.002 | 14.706 | 39.092 |
| [`__1.opt.e0ab3a76a0c8fdb0.s`](opt/__1.opt.e0ab3a76a0c8fdb0.s) | 112.001 | 14.802 | 39.498 |
| [`__2.opt.973f747796652cb7.s`](opt/__2.opt.973f747796652cb7.s) | 112.001 | 16.078 | 41.010 |
| [`__3.opt.daf700a03b719792.s`](opt/__3.opt.daf700a03b719792.s) | 112.001 | 16.495 | 41.044 |
| [`__4.opt.bdf27cbd2d013518.s`](opt/__4.opt.bdf27cbd2d013518.s) | 80.002 | 25.695 | 66.776 |
| [`__5.opt.96979bbd0182f62d.s`](opt/__5.opt.96979bbd0182f62d.s) | 73.752 | 25.780 | 67.954 |
| [`__6.opt.931d560c66dec0b9.s`](opt/__6.opt.931d560c66dec0b9.s) | 84.639 | 17.300 | 41.578 |
| [`__7.opt.dead406418478d1e.s`](opt/__7.opt.dead406418478d1e.s) | 72.220 | 27.921 | 51.357 |
| [`__8.opt.300721da5e468098.s`](opt/__8.opt.300721da5e468098.s) | 76.162 | 26.578 | 50.702 |
| [`__9.opt.b5db8c931696ee81.s`](opt/__9.opt.b5db8c931696ee81.s) | 85.598 | 28.162 | 53.471 |
| [`__10.opt.da0fc786e82e0333.s`](opt/__10.opt.da0fc786e82e0333.s) | 85.034 | 27.752 | 52.801 |
| [`__11.opt.af16e6df1a0defb4.s`](opt/__11.opt.af16e6df1a0defb4.s) | 84.789 | 25.676 | 50.921 |
| [`__12.opt.f6bf8cd6b98615e7.s`](opt/__12.opt.f6bf8cd6b98615e7.s) | 87.296 | 37.945 | 81.062 |
| [`__13.opt.a668fb371c0293dd.s`](opt/__13.opt.a668fb371c0293dd.s) | 86.763 | 35.327 | 80.834 |
| [`__14.opt.3e0f1959e26aed9f.s`](opt/__14.opt.3e0f1959e26aed9f.s) | 87.740 | 35.184 | 81.038 |
| [`__15.opt.25dc3017de09b62d.s`](opt/__15.opt.25dc3017de09b62d.s) | 89.446 | 35.764 | 80.298 |
| [`__16.opt.bec1e2b92bdb3a9c.s`](opt/__16.opt.bec1e2b92bdb3a9c.s) | 85.035 | 15.745 | 41.521 |
| [`__17.opt.5a8466237034020a.s`](opt/__17.opt.5a8466237034020a.s) | 73.565 | 23.864 | 45.040 |
| [`__17.opt.ea1453b62f42feff.s`](opt/__17.opt.ea1453b62f42feff.s) | 75.793 | 23.814 | 46.642 |
| [`__18.opt.ce6db32ed2db566a.s`](opt/__18.opt.ce6db32ed2db566a.s) | 88.458 | 39.722 | 79.786 |
| [`__19.opt.f7849ef3eb77997d.s`](opt/__19.opt.f7849ef3eb77997d.s) | 70.322 | 23.402 | 46.721 |
| [`__20.opt.04d8fdc14b5b5ad0.s`](opt/__20.opt.04d8fdc14b5b5ad0.s) | 64.359 | 21.691 | 45.020 |
| [`__21.opt.e1f5eeaec44941e3.s`](opt/__21.opt.e1f5eeaec44941e3.s) | 64.252 | 21.842 | 44.595 |
| [`__22.opt.4f230290d5f38114.s`](opt/__22.opt.4f230290d5f38114.s) | 57.752 | 24.637 | 48.679 |
| [`__23.opt.3c6fdadabdcf07aa.s`](opt/__23.opt.3c6fdadabdcf07aa.s) | 55.489 | 22.870 | 45.151 |
| [`__23.opt.ae0a730749176724.s`](opt/__23.opt.ae0a730749176724.s) | 53.454 | 22.723 | 44.960 |
| [`__24.opt.7c0ca31319e31abd.s`](opt/__24.opt.7c0ca31319e31abd.s) | 52.793 | 21.919 | 49.634 |
| [`__25.opt.cda48e65b426c119.s`](opt/__25.opt.cda48e65b426c119.s) | 44.627 | 18.128 | 42.685 |
| [`__26.opt.e4b63c3bce94e083.s`](opt/__26.opt.e4b63c3bce94e083.s) | 41.957 | 18.363 | 38.906 |
| [`__27.opt.83b0f6ce39adaf8b.s`](opt/__27.opt.83b0f6ce39adaf8b.s) | 112.002 | 14.708 | 37.259 |
| [`__28.opt.b287f287c9691636.s`](opt/__28.opt.b287f287c9691636.s) | 112.002 | 14.672 | 35.850 |
| [`__29.opt.ccff58f82fc96b9d.s`](opt/__29.opt.ccff58f82fc96b9d.s) | 112.001 | 14.572 | 39.445 |
| [`__30.opt.353131dbb9c33542.s`](opt/__30.opt.353131dbb9c33542.s) | 84.002 | 14.005 | 37.149 |
| [`__31.opt.964ce8be778c8b43.s`](opt/__31.opt.964ce8be778c8b43.s) | 84.189 | 14.220 | 34.724 |
| [`__30.opt.d2e7979d1ae9b7e4.s`](opt/__30.opt.d2e7979d1ae9b7e4.s) | 84.735 | 13.980 | 36.698 |
