# fe25519_sqr

## ABI

Registers `x0` (`out`), `x1` (`a`) carry the arguments in order under AAPCS64. All
arguments are buffer pointers.

```c
void fe25519_sqr(uint64_t out[4], const uint64_t a[4]);
```

Work modulo $p=2^{255} - 19$. A field element uses 4 little-endian 64-bit limbs.

### Preconditions

- Each pointer covers 32 valid bytes, readable for input and writable for output, with
  eight-byte alignment. Buffer pairs may have identical start addresses or be disjoint.
- Each field-element input is an unsigned integer in $[0,p)$.

### Postconditions

- The output is congruent to $A^2$ modulo $p$, with each output field element in
  $[0,p)$. The result uses the input values at entry, including for exact aliases.
- The function writes the full output buffer. Input-only buffers and AAPCS64
  callee-saved state are preserved.

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__6.opt.5da45cd9e5bcb0c4.s`](opt/__6.opt.5da45cd9e5bcb0c4.s) | **66.962** |

## Archived assembly cycle counts

Each entry gives the median number of hardware cycles per independent call,
including call and loop overhead.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.d5aefbff15478cc3.s`](opt/__0.opt.d5aefbff15478cc3.s) | 107.296 |
| [`__1.opt.f40576646c3c307b.s`](opt/__1.opt.f40576646c3c307b.s) | 90.692 |
| [`__2.opt.5f01895f065d6372.s`](opt/__2.opt.5f01895f065d6372.s) | 96.316 |
| [`__3.opt.cd02de28f8ae3e72.s`](opt/__3.opt.cd02de28f8ae3e72.s) | 85.274 |
| [`__4.opt.abba1810fddc0f61.s`](opt/__4.opt.abba1810fddc0f61.s) | 82.798 |
| [`__4.opt.ded48abfdd81bc8f.s`](opt/__4.opt.ded48abfdd81bc8f.s) | 76.622 |
| [`__5.opt.aa83e41afb177643.s`](opt/__5.opt.aa83e41afb177643.s) | 70.544 |
| [`__6.opt.5da45cd9e5bcb0c4.s`](opt/__6.opt.5da45cd9e5bcb0c4.s) | 66.962 |
