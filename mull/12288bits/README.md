# mul12288

## ABI

Registers `x0` (`out`), `x1` (`a`), and `x2` (`b`) carry the buffer
pointers under AAPCS64.

```c
void mul12288(uint64_t out[384], const uint64_t a[192], const uint64_t b[192]);
```

The operands are unsigned 12288-bit integers in little-endian 64-bit limbs.

### Preconditions

- `a` and `b` each provide 192 readable limbs. `out` provides
  384 writable limbs. All three buffers are disjoint and
  eight-byte aligned.

### Postconditions

- `out` receives all 384 limbs of the full 24576-bit unsigned product.
  Both inputs and AAPCS64 callee-saved state are preserved.

## Selected assembly

[Standalone package](top/README.md)

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__8.opt.67823d5633c0c8c7.s`](opt/__8.opt.67823d5633c0c8c7.s) | **24,163.456** |

Balanced Toom-3 evaluates five signed 4096-bit products using the 72-pair
Short9 kernel from the 8192-bit implementation. Evaluation tracks three
independent carries. Interpolation halves the first difference before
an exact division by three.

The standalone package passed 70,484 reference cases
and both ABI checks on Pi 5 and in ARM64 Docker.
The optimized archive SHA-256 is `67823d5633c0c8c7873c2fbb4f49f2f34ccc9fc29542eae5bd69108b9db8a368`.

SLOTHY used [`__8.sym.s`](sym/__8.sym.s) to produce the selected archive.

## Archived assembly cycle counts

The opening and selected rows use standalone medians. Other rows show
the mean of the candidate medians in matched Pi 5 brackets against `__0`.

| Archived assembly | Cortex-A76 hardware cycles/call |
| --- | ---: |
| [`__0.opt.7293164375fc7d92.s`](opt/__0.opt.7293164375fc7d92.s) | 29,264.789 |
| [`__1.opt.a7317580d84e1893.s`](opt/__1.opt.a7317580d84e1893.s) | 28,759.206 |
| [`__2.opt.04320e232aaf8c38.s`](opt/__2.opt.04320e232aaf8c38.s) | 26,464.503 |
| [`__3.opt.71531496c768f033.s`](opt/__3.opt.71531496c768f033.s) | 26,301.111 |
| [`__4.opt.92df9dd9a4021f00.s`](opt/__4.opt.92df9dd9a4021f00.s) | 25,677.791 |
| [`__5.opt.95e8fbfd07477ab9.s`](opt/__5.opt.95e8fbfd07477ab9.s) | 25,479.052 |
| [`__6.opt.59120d903d507856.s`](opt/__6.opt.59120d903d507856.s) | 24,486.815 |
| [`__7.opt.82d66e59e76778e4.s`](opt/__7.opt.82d66e59e76778e4.s) | 24,392.836 |
| [`__8.opt.67823d5633c0c8c7.s`](opt/__8.opt.67823d5633c0c8c7.s) | 24,163.456 |

<details>
<summary>Symbolic source provenance</summary>

The SHA-256 digests identify the symbolic sources supplied to SLOTHY.

| Retained source | SHA-256 |
| --- | --- |
| [`__1.sym.s`](sym/__1.sym.s) | `f0cee4680a7ce81a838a04699c699ba3eeff6d6dbd0ad70d1615208d983222fd` |
| [`__2.sym.s`](sym/__2.sym.s) | `895b9a1a6f9e64a83d102c1410305911a8fe47f490886bd161472697b9639b13` |
| [`__3.sym.s`](sym/__3.sym.s) | `0ccea5340bab0d4db172118aad8480e89e8cfe26825ef9ba665b195bc4bc44f1` |
| [`__4.sym.s`](sym/__4.sym.s) | `8e3ddf5d9724412e2839de10df26674216fc3e12c4db04513a279857d82f93be` |
| [`__5.sym.s`](sym/__5.sym.s) | `988998f50bd4753ab12fb0818522b90270fae36e5b8648aa069b84adb035c242` |
| [`__6.sym.s`](sym/__6.sym.s) | `435bc7f7cd45b5bd571bd812fea926f79af6781692462631caf42cc380aaec9b` |
| [`__7.sym.s`](sym/__7.sym.s) | `8f3d639d189246f5befeac95746b91f322307fd2e6116d491881d5033200f999` |
| [`__8.sym.s`](sym/__8.sym.s) | `3930e96b7c98108d48285014260243666527bae412e749e14767346c899a6bdc` |

</details>
