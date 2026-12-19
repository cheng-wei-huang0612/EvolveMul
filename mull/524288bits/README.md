# mul524288

## ABI

Registers `x0` (`out`), `x1` (`a`), and `x2` (`b`) carry the buffer
pointers under AAPCS64.

```c
void mul524288(uint64_t out[16384], const uint64_t a[8192], const uint64_t b[8192]);
```

The operands are unsigned 524288-bit integers in little-endian 64-bit limbs.

### Preconditions

- `a` and `b` each provide 8,192 readable limbs. `out` provides
  16,384 writable limbs. All three buffers are disjoint and
  eight-byte aligned. The selected kernel uses 332,192 bytes of stack,
  including saved registers. The largest archived frame uses 465,440 bytes.

### Postconditions

- `out` receives all 16,384 limbs of the full 1048576-bit unsigned product.
  Both inputs and AAPCS64 callee-saved state are preserved.

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__7.opt.66e6c86257041bc7.s`](opt/__7.opt.66e6c86257041bc7.s) | **2,366,100.289** |

## Archived assembly cycle counts

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.0b1e4bd75564f7b4.s`](opt/__0.opt.0b1e4bd75564f7b4.s) | 4,425,989.715 |
| [`__1.opt.db304f066e53abc3.s`](opt/__1.opt.db304f066e53abc3.s) | 2,832,105.188 |
| [`__2.opt.1738b45032e900cc.s`](opt/__2.opt.1738b45032e900cc.s) | 2,428,658.246 |
| [`__3.opt.252583035c256181.s`](opt/__3.opt.252583035c256181.s) | 2,556,524.738 |
| [`__4.opt.8d41cf6f4a0cbec6.s`](opt/__4.opt.8d41cf6f4a0cbec6.s) | 2,601,202.098 |
| [`__5.opt.3166ecf550e4c41d.s`](opt/__5.opt.3166ecf550e4c41d.s) | 2,527,524.867 |
| [`__6.opt.d4bfc45100c4bd2f.s`](opt/__6.opt.d4bfc45100c4bd2f.s) | 2,514,097.098 |
| [`__7.opt.66e6c86257041bc7.s`](opt/__7.opt.66e6c86257041bc7.s) | 2,366,100.289 |
