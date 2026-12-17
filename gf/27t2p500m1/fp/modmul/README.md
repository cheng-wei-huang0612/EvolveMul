# fe27t2p500m1_mul

## ABI

Registers `x0` (`out`), `x1` (`a`), `x2` (`b`) carry the arguments in order under
AAPCS64. All arguments are buffer pointers.

```c
void fe27t2p500m1_mul(uint64_t out[8], const uint64_t a[8], const uint64_t b[8]);
```

Work modulo $p=27\cdot 2^{500} - 1$. A field element uses 8 little-endian 64-bit limbs.

### Preconditions

- Each pointer covers 64 valid bytes, readable for input and writable for output, with
  eight-byte alignment. Buffer pairs may have identical start addresses or be disjoint.
- Each field-element input is an unsigned integer in $[0,p)$.

### Postconditions

- The output is congruent to $AB$ modulo $p$, with each output field element in $[0,p)$.
  The result uses the input values at entry, including for exact aliases.
- The function writes the full output buffer. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__13.opt.6ad22c457f887f3a.s`](opt/__13.opt.6ad22c457f887f3a.s) | **238.856** |

## Archived assembly cycle counts

The table reports hardware cycles per call. Values come from matched
comparisons or the median of independent calls.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.e84d455b31acda52.s`](opt/__0.opt.e84d455b31acda52.s) | 309.042 |
| [`__1.opt.7ac691d13b6eb671.s`](opt/__1.opt.7ac691d13b6eb671.s) | 313.221 |
| [`__2.opt.7a2ed8a30c4dd265.s`](opt/__2.opt.7a2ed8a30c4dd265.s) | 289.308 |
| [`__3.opt.cfba6f2f1e8cec32.s`](opt/__3.opt.cfba6f2f1e8cec32.s) | 288.758 |
| [`__4.opt.70ee712fe7773f95.s`](opt/__4.opt.70ee712fe7773f95.s) | 260.824 |
| [`__5.opt.25904198b20f2ddc.s`](opt/__5.opt.25904198b20f2ddc.s) | 272.495 |
| [`__6.opt.34890f83d4829d75.s`](opt/__6.opt.34890f83d4829d75.s) | 250.642 |
| [`__7.opt.7f53b7390a26bd2d.s`](opt/__7.opt.7f53b7390a26bd2d.s) | 245.817 |
| [`__7.opt.714717c42d082aec.s`](opt/__7.opt.714717c42d082aec.s) | 260.071 |
| [`__8.opt.a432a5807f5c33ae.s`](opt/__8.opt.a432a5807f5c33ae.s) | 274.171 |
| [`__9.opt.a19a241f9bdef084.s`](opt/__9.opt.a19a241f9bdef084.s) | 283.428 |
| [`__10.opt.43d6ffafed81db96.s`](opt/__10.opt.43d6ffafed81db96.s) | 260.455 |
| [`__11.opt.cf8d51846aceed20.s`](opt/__11.opt.cf8d51846aceed20.s) | 249.959 |
| [`__12.opt.28e004c3ecc316d8.s`](opt/__12.opt.28e004c3ecc316d8.s) | 330.012 |
| [`__13.opt.6ad22c457f887f3a.s`](opt/__13.opt.6ad22c457f887f3a.s) | 238.856 |
| [`__14.opt.52f7af7a264e3fd6.s`](opt/__14.opt.52f7af7a264e3fd6.s) | 241.638 |
| [`__15.opt.01ae43fd740a157c.s`](opt/__15.opt.01ae43fd740a157c.s) | 248.005 |
