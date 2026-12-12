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
| Cortex-A76 | [`__20.opt.5cb9a9e8af2d25bb.s`](opt/__20.opt.5cb9a9e8af2d25bb.s) | **4,358.390** |

Fixed-register scheduling interleaves the two subtracting light tiles.

The standalone package passed 37,492 reference cases
and both ABI checks on Pi 5 and in ARM64 Docker.

The optimized archive SHA-256 is `5cb9a9e8af2d25bbcc4c44d62c35c5d7cf8aae194446d777af189e1193a679e8`.
The [symbolic source](sym/__20.sym.s) has SHA-256
`24ddfb9e31f02018c9f1a025f3a364984a850731e1039f6113bf2eddf096e1b8`.

## Archived assembly cycle counts

The selected row reports the standalone measurement. Other rows report
independent-call medians or matched measurements.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.c19192c44f571e9b.s`](opt/__0.opt.c19192c44f571e9b.s) | 5,941.453 |
| [`__1.opt.3de77548628eb8f1.s`](opt/__1.opt.3de77548628eb8f1.s) | 5,866.549 |
| [`__2.opt.e3f215a35ea678f4.s`](opt/__2.opt.e3f215a35ea678f4.s) | 5,840.235 |
| [`__3.opt.19dda8ce295c9be9.s`](opt/__3.opt.19dda8ce295c9be9.s) | 21,275.243 |
| [`__4.opt.eeeb5fc3bf402e6d.s`](opt/__4.opt.eeeb5fc3bf402e6d.s) | 17,878.675 |
| [`__5.opt.db9d0c5ebfc94637.s`](opt/__5.opt.db9d0c5ebfc94637.s) | 16,122.535 |
| [`__6.opt.4d2ea488bdd0cc99.s`](opt/__6.opt.4d2ea488bdd0cc99.s) | 16,068.723 |
| [`__7.opt.ff2b5aba912b877c.s`](opt/__7.opt.ff2b5aba912b877c.s) | 12,406.295 |
| [`__8.opt.7c62f418ca4355da.s`](opt/__8.opt.7c62f418ca4355da.s) | 10,717.095 |
| [`__9.opt.14fc9dde69aeeb26.s`](opt/__9.opt.14fc9dde69aeeb26.s) | 10,114.742 |
| [`__10.opt.85a786ce7cb0d1b5.s`](opt/__10.opt.85a786ce7cb0d1b5.s) | 9,784.158 |
| [`__11.opt.7a1e87d3505bfcd4.s`](opt/__11.opt.7a1e87d3505bfcd4.s) | 5,224.786 |
| [`__12.opt.ab1afad65c82032a.s`](opt/__12.opt.ab1afad65c82032a.s) | 5,099.184 |
| [`__13.opt.29998be0b1f331e4.s`](opt/__13.opt.29998be0b1f331e4.s) | 5,082.195 |
| [`__14.opt.f5ca16ae6f0ab49a.s`](opt/__14.opt.f5ca16ae6f0ab49a.s) | 4,849.105 |
| [`__14.opt.36b250b0e3245bf1.s`](opt/__14.opt.36b250b0e3245bf1.s) | 4,786.200 |
| [`__15.opt.953242527f8645d1.s`](opt/__15.opt.953242527f8645d1.s) | 4,755.102 |
| [`__16.opt.d5b1470812e1258e.s`](opt/__16.opt.d5b1470812e1258e.s) | 4,738.719 |
| [`__17.opt.9703c51d936f0c63.s`](opt/__17.opt.9703c51d936f0c63.s) | 4,680.708 |
| [`__18.opt.82020a508fa420ec.s`](opt/__18.opt.82020a508fa420ec.s) | 4,642.733 |
| [`__19.opt.027de9c9cd75a1a0.s`](opt/__19.opt.027de9c9cd75a1a0.s) | 4,379.677 |
| [`__20.opt.5cb9a9e8af2d25bb.s`](opt/__20.opt.5cb9a9e8af2d25bb.s) | 4,358.390 |
