# Standalone fe27t2p500m1_xp2a1_montmul_ulazy2p_ucano

Run [`./cortex-a76/do`](cortex-a76/do) on a Raspberry Pi 5. On a native Apple M4
Mac, run [`./apple-m4-pcore/do`](apple-m4-pcore/do) for P-core or
[`./apple-m4-ecore/do`](apple-m4-ecore/do) for E-core. Each runner uses its
selected assembly and runs the shared correctness suite before timing.
Copy the entire `top/` directory to run the package independently. The
top-level [`./do`](do) selects Cortex-A76 on Linux and P-core on macOS.

An optional assembly path selects another artifact exporting the same
symbol. The platform runners resolve relative paths from the calling
directory. The top-level `./do` resolves them from `top/` and also
accepts bare filenames of packaged archives.

`common/` holds the tests, field definitions, and shared Mac benchmark.
Both the standalone runners and the shared archive benchmark use the
test sources in this directory.

Linux needs AArch64 Advanced SIMD, a GCC-compatible C compiler, GNU
assembler and `sha256sum`.

```c
void fe27t2p500m1_xp2a1_montmul_ulazy2p_ucano(
    uint64_t out[16], const uint64_t a[16], const uint64_t b[16]);
```

The field is $\mathbb F_p[X]/(X^2+1)$ with $p=27\cdot 2^{500}-1$ and
$R=2^{512}$. Each 128-byte buffer is aligned to eight bytes. The constant
coefficient precedes the coefficient of $i$, with 8 little-endian
`uint64_t` limbs each. Each input coefficient is a Montgomery residue in
$[0,2p)$. The product has Montgomery coefficients in $[0,p)$. Buffers
may have identical starts or be disjoint.

| Environment | Selected assembly | Full SHA-256 |
| --- | --- | --- |
| Raspberry Pi 5 Cortex-A76 r4p1 | [__9.opt.02998e12d1ab9327.s](cortex-a76/__9.opt.02998e12d1ab9327.s) | `02998e12d1ab9327ef9fc08eee66d1a1d062b4e0dc25cb7d31df25025acfe29d` |
| Apple M4 P-core, native arm64 macOS | [__25.opt.089be702c60e6075.s](apple-m4-pcore/__25.opt.089be702c60e6075.s) | `089be702c60e6075dffc9a407757f374130f87eecfef3020c73b21c82686d06d` |
| Apple M4 E-core, native arm64 macOS | [__23.opt.188b4d9380c6b47f.s](apple-m4-ecore/__23.opt.188b4d9380c6b47f.s) | `188b4d9380c6b47f9663a8753bd5ef9c2e0b7e8087967d6719c214045861b4e7` |

## Run the checks and benchmarks

The macOS runners need Python 3, Apple Clang with `-mcpu=apple-m4`, `otool`,
`ld.lld`, and `llvm-objcopy`. They verify the linked instruction bytes and run
the correctness suite before timing. `RANDOM_CASES`, `REPS`, and `CALLS`
configure the run. On macOS, `FEEDBACK=1` measures dependent calls.

```sh
# Raspberry Pi 5
CPU=1 RANDOM_CASES=2000000 REPS=51 CALLS=1000000 ./cortex-a76/do

# Apple M4
REPS=51 CALLS=32768 ./apple-m4-pcore/do
REPS=51 CALLS=65536 ./apple-m4-ecore/do
```

## Correctness and benchmark

The selected assembly passed 2,280,614 correctness cases on each listed
CPU. The suite includes exact aliases, buffer guards, and AAPCS64 register
preservation. The Cortex-A76 archive also passed in arm64 Docker.

| CPU | Hardware cycles/call |
| --- | ---: |
| Raspberry Pi 5 Cortex-A76 | 564.988 |
| Apple M4 P-core | 159.991 |
| Apple M4 E-core | 299.115 |

These results use hardware counters and independent inputs. The Pi 5
runner labels its elapsed-time estimate if the hardware event cannot
be opened.
