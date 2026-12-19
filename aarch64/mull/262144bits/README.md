# mul262144

## ABI

Registers `x0` (`out`), `x1` (`a`), and `x2` (`b`) carry the buffer
pointers under AAPCS64.

```c
void mul262144(uint64_t out[8192], const uint64_t a[4096], const uint64_t b[4096]);
```

The operands are unsigned 262144-bit integers in little-endian 64-bit limbs.

### Preconditions

- `a` and `b` each provide 4,096 readable limbs. `out` provides
  8,192 writable limbs. All three buffers are disjoint and
  eight-byte aligned. The selected kernel uses 202,208 bytes of stack,
  including saved registers.

### Postconditions

- `out` receives all 8,192 limbs of the full 524288-bit unsigned product.
  Both inputs and AAPCS64 callee-saved state are preserved.

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__6.opt.300c0706187c0d7c.s`](opt/__6.opt.300c0706187c0d7c.s) | **1,063,926.965** |

## Archived assembly cycle counts

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.991397dfff0a9fcd.s`](opt/__0.opt.991397dfff0a9fcd.s) | 1,452,585.637 |
| [`__1.opt.898c22949ff4d631.s`](opt/__1.opt.898c22949ff4d631.s) | 1,111,855.168 |
| [`__2.opt.292f6ca19871a687.s`](opt/__2.opt.292f6ca19871a687.s) | 1,117,222.348 |
| [`__3.opt.bf389f392f0720c1.s`](opt/__3.opt.bf389f392f0720c1.s) | 1,222,760.848 |
| [`__4.opt.2ac79ddd84ddee49.s`](opt/__4.opt.2ac79ddd84ddee49.s) | 1,175,546.449 |
| [`__5.opt.74009e8941c23e9b.s`](opt/__5.opt.74009e8941c23e9b.s) | 1,087,942.277 |
| [`__6.opt.300c0706187c0d7c.s`](opt/__6.opt.300c0706187c0d7c.s) | 1,063,926.965 |
