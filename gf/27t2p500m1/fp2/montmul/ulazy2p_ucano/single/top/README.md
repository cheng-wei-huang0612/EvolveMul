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

### Apple M4 P-core selection

The selected `__25` passed all 2,280,614 native test cases, including
exact aliases, guard words, and AAPCS64 register preservation. Three finalist panels
measured 160.127, 160.589, and 159.261 PMU cycles per call. The
geometric mean was **159.991 cycles per call**, a 1.077% reduction
against the opening [__23.opt.188b4d9380c6b47f.s](../opt/__23.opt.188b4d9380c6b47f.s).
[Archived assembly cycle counts](../README.md#archived-assembly-cycle-counts)

Both macOS runners need Python 3, Apple Clang with `-mcpu=apple-m4`,
`otool`, `ld.lld`, and `llvm-objcopy`. They verify the exact linked image
and run the native correctness suite before timing.

```sh
REPS=51 CALLS=32768 ./apple-m4-pcore/do
```

An optional
assembly path selects a different archive with the same entry point.
`RANDOM_CASES`, `REPS`, and `CALLS` configure the test and timing.
Set `FEEDBACK=1` to feed each output into the next call in place.
[PMU method](../../../../../../README.md#apple-m4-p-core-pmu-method)

### Apple M4 E-core selection

The selected `__23` had the lowest combined cost of the 55-archive
comparison at **299.651 matched PMU cycles/call**.
The standalone copy passed 2,280,614 cases on E-core and measured
**299.115 PMU cycles/call** at 51 samples of 65,536 calls. The
empty-call median was 3.010 cycles/call.
[Archive comparison](../README.md#archived-assembly-cycle-counts)

```sh
REPS=51 CALLS=65536 ./apple-m4-ecore/do
```

The E-core runner requests background QoS and verifies the E-core PMU
counts during correctness and timing.

### Raspberry Pi 5

On the Pi 5, Debian GCC 14.2.0-19 and GNU Assembler 2.44 built with
`-mcpu=cortex-a76` on Linux `6.18.39+rpt-rpi-2712`, glibc 2.41.
The Docker build used Ubuntu GCC 13.3.0 and GNU Assembler 2.42 with
`-march=armv8-a` in `cesare_ce_dev:arm64` (LinuxKit 6.10.14, glibc
2.39). Both builds used `-O3 -std=c11 -Wall -Wextra -Werror` and passed
2,280,614 cases, covering an independent schoolbook and limb-REDC oracle,
endpoints, single-bit and random inputs, exact aliases, buffer guards,
and AAPCS64 callee-saved register preservation.

```sh
CPU=1 REPS=51 CALLS=1000000 RANDOM_CASES=2000000 ./cortex-a76/do
```

The Pi 5 selection uses symbolic source `__9.sym.s`. Its scalar Gauss
factors use paired integer loads. Each input pointer holds a product limb
after the final read from that input. This removes the save and restore of
`x27` and `x28`, shrinking the frame from 144 to 128 bytes.
The vector containing $27\cdot2^{20}$ for the bit-480 fold survives until
the final 32-bit Montgomery rotation. A single UMLAL then incorporates
the remainder into both result lanes.
The comparison held the shared CPU 1 lock from 10:22:21 to 10:23:02 UTC
on November 22, 2026, using the performance governor at 2.4 GHz. Linux perf
measured pinned, unscaled user-mode hardware cycles. Wall time used
`CLOCK_MONOTONIC_RAW`. Each measurement covered 51 samples of one million calls
over 256 deterministic input pairs after 20,000 warm-up calls. It includes
traversal, loop, call, wrapper and stores.

| Compared schedule | Min cycles/call | Median cycles/call | p90 cycles/call | Median ns/call |
| --- | ---: | ---: | ---: | ---: |
| Previous `__6` | 566.778 | 567.726 | 568.044 | 236.656 |
| Selected `__9` | 564.486 | **565.024** | 565.367 | 235.527 |
| Previous `__6` | 567.244 | 567.913 | 568.225 | 236.749 |

The selected artifact used 0.49% fewer cycles than the mean of the two
`__6.opt.1903cd9ff3afd3f7.s` control medians. The empty-call median
was 4.000 cycles. Both throttle readings were zero.

Against the opening `__4`, a separate bracket measured 581.275 / 564.988 /
581.001 cycles per call. The selected artifact used 2.78% fewer cycles than
the mean of the two opening controls. A fresh run of the standalone default
passed all 2,280,614 cases in each environment. Its 51-sample Pi benchmark
measured 564.449 / 564.917 / 565.312 min/median/p90 cycles per call and
235.508 median ns per call.

Override `CC` or `CPU_FLAGS` for another AArch64 Linux build. If the
hardware cycle event cannot open, `speed.c` reports elapsed time and
an estimated cycle count calibrated by a dependent ADD chain.
