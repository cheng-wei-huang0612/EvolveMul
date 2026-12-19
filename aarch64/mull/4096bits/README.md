# mul4096

## ABI

Registers `x0` (`out`), `x1` (`a`), and `x2` (`b`) carry the buffer
pointers under AAPCS64.

```c
void mul4096(uint64_t out[128], const uint64_t a[64], const uint64_t b[64]);
```

The operands are unsigned 4096-bit integers in little-endian 64-bit limbs.

### Preconditions

- `a` and `b` each provide 64 readable limbs. `out` provides
  128 writable limbs. All three buffers are disjoint and
  eight-byte aligned.

### Postconditions

- `out` receives all 128 limbs of the full 8192-bit unsigned product.
  Both inputs and AAPCS64 callee-saved state are preserved.

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__22.opt.8c47c714456c786e.s`](opt/__22.opt.8c47c714456c786e.s) | **3,028.149** |
| Apple M4 P-core | [`__23.opt.cefad6870fdd9a68.s`](opt/__23.opt.cefad6870fdd9a68.s) | **1,487.063** |
| Apple M4 E-core | [`__25.opt.bac25fd0a9581203.s`](opt/__25.opt.bac25fd0a9581203.s) | **2,580.513** |

\* Historical M4 measurements used `x29` as scratch. The current M4 runner rejects these kernels to preserve the [Apple frame pointer](https://developer.apple.com/documentation/xcode/writing-arm64-code-for-apple-platforms).

## Archived assembly cycle counts

The selected Cortex-A76 entry reports the standalone median. Other entries
report independent-call medians or matched measurements.

| Archived assembly | Cortex-A76 hardware cycles/call | Apple M4 P-core PMU cycles/call | Apple M4 E-core PMU cycles/call |
| --- | ---: | ---: | ---: |
| [`__0.opt.c19192c44f571e9b.s`](opt/__0.opt.c19192c44f571e9b.s) | 5,941.453 | 2,879.020 | 5,410.637 |
| [`__1.opt.3de77548628eb8f1.s`](opt/__1.opt.3de77548628eb8f1.s) | 5,866.549 | 2,796.715 | 5,270.611 |
| [`__2.opt.e3f215a35ea678f4.s`](opt/__2.opt.e3f215a35ea678f4.s) | 5,840.235 | 2,786.176 | 5,253.228 |
| [`__3.opt.19dda8ce295c9be9.s`](opt/__3.opt.19dda8ce295c9be9.s) | 21,275.243 | 5,155.714 | 9,905.785 |
| [`__4.opt.eeeb5fc3bf402e6d.s`](opt/__4.opt.eeeb5fc3bf402e6d.s) | 17,878.675 | 4,279.645 | 7,269.989 |
| [`__5.opt.db9d0c5ebfc94637.s`](opt/__5.opt.db9d0c5ebfc94637.s) | 16,122.535 | 4,014.884 | 6,759.265 |
| [`__6.opt.4d2ea488bdd0cc99.s`](opt/__6.opt.4d2ea488bdd0cc99.s) | 16,068.723 | 4,025.051 | 6,697.437 |
| [`__7.opt.ff2b5aba912b877c.s`](opt/__7.opt.ff2b5aba912b877c.s) | 12,406.295 | 3,628.282 | 6,530.540 |
| [`__8.opt.7c62f418ca4355da.s`](opt/__8.opt.7c62f418ca4355da.s) | 10,717.095 | 4,269.788 | 6,539.850 |
| [`__9.opt.14fc9dde69aeeb26.s`](opt/__9.opt.14fc9dde69aeeb26.s) | 10,114.742 | 4,275.655 | 6,566.016 |
| [`__10.opt.85a786ce7cb0d1b5.s`](opt/__10.opt.85a786ce7cb0d1b5.s) | 9,784.158 | 4,126.578 | 6,270.690 |
| [`__11.opt.7a1e87d3505bfcd4.s`](opt/__11.opt.7a1e87d3505bfcd4.s) | 5,224.786 | 2,465.352 | 4,754.073 |
| [`__12.opt.ab1afad65c82032a.s`](opt/__12.opt.ab1afad65c82032a.s) | 5,099.184 | 2,315.510 | 4,656.251 |
| [`__13.opt.29998be0b1f331e4.s`](opt/__13.opt.29998be0b1f331e4.s) | 5,082.195 | 2,254.566 | 4,177.630 |
| [`__14.opt.f5ca16ae6f0ab49a.s`](opt/__14.opt.f5ca16ae6f0ab49a.s) | 4,849.105 | 2,250.448 | 4,202.090 |
| [`__14.opt.36b250b0e3245bf1.s`](opt/__14.opt.36b250b0e3245bf1.s) | 4,786.200 | 2,236.932 | 4,144.032 |
| [`__15.opt.953242527f8645d1.s`](opt/__15.opt.953242527f8645d1.s) | 4,755.102 | 2,223.898 | 4,101.256 |
| [`__16.opt.d5b1470812e1258e.s`](opt/__16.opt.d5b1470812e1258e.s) | 4,738.719 | 2,224.347 | 4,084.456 |
| [`__17.opt.9703c51d936f0c63.s`](opt/__17.opt.9703c51d936f0c63.s) | 4,680.708 | 2,212.042 | 4,072.365 |
| [`__18.opt.82020a508fa420ec.s`](opt/__18.opt.82020a508fa420ec.s) | 4,642.733 | 1,937.093 | 4,065.538 |
| [`__19.opt.027de9c9cd75a1a0.s`](opt/__19.opt.027de9c9cd75a1a0.s) | 4,379.677 | 1,874.062* | 3,879.974* |
| [`__20.opt.5cb9a9e8af2d25bb.s`](opt/__20.opt.5cb9a9e8af2d25bb.s) | 4,358.390 | 1,833.135* | 3,835.403* |
| [`__20.opt.fcf023f9138dad69.s`](opt/__20.opt.fcf023f9138dad69.s) | 4,328.837 | 1,828.619* | 3,839.893* |
| [`__21.opt.0187a99740d218e3.s`](opt/__21.opt.0187a99740d218e3.s) | 3,059.748 | 1,558.426* | 2,918.866* |
| [`__22.opt.8c47c714456c786e.s`](opt/__22.opt.8c47c714456c786e.s) | 3,028.149 | 1,509.958* | 2,787.631* |
| [`__23.opt.cefad6870fdd9a68.s`](opt/__23.opt.cefad6870fdd9a68.s) | 3,592.282 | 1,487.063 | 2,945.513 |
| [`__24.opt.f89caa74e22969b9.s`](opt/__24.opt.f89caa74e22969b9.s) | 4,365.356 | 1,699.295 | 2,637.739 |
| [`__25.opt.bac25fd0a9581203.s`](opt/__25.opt.bac25fd0a9581203.s) | 3,990.734 | 1,592.267 | 2,580.513 |
