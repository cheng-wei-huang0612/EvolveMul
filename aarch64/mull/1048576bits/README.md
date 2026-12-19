# mul1048576

## ABI

Registers `x0` (`out`), `x1` (`a`), and `x2` (`b`) carry the buffer
pointers under AAPCS64.

```c
void mul1048576(uint64_t out[32768], const uint64_t a[16384], const uint64_t b[16384]);
```

The operands are unsigned 1048576-bit integers in little-endian 64-bit limbs.

### Preconditions

- `a` and `b` each provide 16,384 readable limbs. `out` provides
  32,768 writable limbs. All three buffers are disjoint and
  eight-byte aligned. The selected kernel uses 659,872 bytes of stack,
  including saved registers. The largest archived frame uses 924,192 bytes.

### Postconditions

- `out` receives all 32,768 limbs of the full 2097152-bit unsigned product.
  Both inputs and AAPCS64 callee-saved state are preserved.

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__7.opt.062728101c1c404f.s`](opt/__7.opt.062728101c1c404f.s) | **5,379,157.410** |

## Archived assembly cycle counts

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.a3e034e7a720662e.s`](opt/__0.opt.a3e034e7a720662e.s) | 13,431,922.273 |
| [`__1.opt.0268280213af70cb.s`](opt/__1.opt.0268280213af70cb.s) | 6,079,634.594 |
| [`__2.opt.552a9c3166f25370.s`](opt/__2.opt.552a9c3166f25370.s) | 5,698,980.273 |
| [`__3.opt.d1b0e344a4b1fe42.s`](opt/__3.opt.d1b0e344a4b1fe42.s) | 5,613,983.062 |
| [`__4.opt.752bc9ea09bd0c71.s`](opt/__4.opt.752bc9ea09bd0c71.s) | 5,659,530.176 |
| [`__5.opt.8233cb6645f4e239.s`](opt/__5.opt.8233cb6645f4e239.s) | 5,533,084.184 |
| [`__6.opt.7046637c0ce94875.s`](opt/__6.opt.7046637c0ce94875.s) | 5,482,875.895 |
| [`__7.opt.062728101c1c404f.s`](opt/__7.opt.062728101c1c404f.s) | 5,379,157.410 |
