# Unsigned 4096-bit multiplication on Raspberry Pi 5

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

## Fastest measured assembly

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__12.opt.ab1afad65c82032a.s`](opt/__12.opt.ab1afad65c82032a.s) | **5,099.184** |

## Archived assembly cycle counts

Hardware columns report independent-call medians or matched measurements.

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
