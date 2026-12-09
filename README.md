# EvolveMul

AArch64 assembly kernels for full-width unsigned multiplication and
finite-field arithmetic on Raspberry Pi 5 and Apple M4. The project targets
constant-time arithmetic. We used AI to develop assembly candidates and
SLOTHY for register allocation and instruction scheduling.

## Selected Pi 5 results

### Full-width multiplication

On Raspberry Pi 5, EvolveMul used **50.9%–66.6% fewer cycles than tuned GMP**
and **9.8%–70.6% fewer cycles than s2n-bignum** across the five tested sizes.

![Hardware cycles per call for EvolveMul, s2n-bignum, and tuned GMP at 256, 512, 768, 1024, and 2048 bits on Raspberry Pi 5.](docs/benchmarks/pi5-full-width-multiplication.png)

The table reports separate runs on Raspberry Pi 5 Cortex-A76 CPU 1 with
the performance governor at 2.4 GHz. Each implementation uses the same
inputs and reports the median of 51 samples of one million calls per size.
The pinned, unscaled user-mode hardware cycles include call and loop overhead.

| Operand size | Archived assembly | EvolveMul cycles/call | GMP (tuned) cycles/call | s2n-bignum cycles/call |
| --- | --- | ---: | ---: | ---: |
| [256 bits](mull/256bits/top/README.md) | [`__23.opt.3c6fdadabdcf07aa.s`](mull/256bits/opt/__23.opt.3c6fdadabdcf07aa.s) | 55.375 | 112.711 | 61.433 |
| [512 bits](mull/512bits/top/README.md) | [`__15.opt.afd8aa31c08e2498.s`](mull/512bits/opt/__15.opt.afd8aa31c08e2498.s) | 199.715 | 459.546 | 221.405 |
| [768 bits](mull/768bits/top/README.md) | [`__22.opt.8ed49a9e897446c5.s`](mull/768bits/opt/__22.opt.8ed49a9e897446c5.s) | 298.919 | 895.118 | 1,018.393 |
| [1024 bits](mull/1024bits/top/README.md) | [`__31.opt.4d092e03796b4b8d.s`](mull/1024bits/opt/__31.opt.4d092e03796b4b8d.s) | 612.925 | 1,500.907 | 727.854 |
| [2048 bits](mull/2048bits/top/README.md) | [`__14.opt.cb9135d6735fe35f.s`](mull/2048bits/opt/__14.opt.cb9135d6735fe35f.s) | 1,824.058 | 4,690.752 | 2,379.193 |

Each script benchmarks one implementation. Run them on a Raspberry Pi 5
with 64-bit Linux and access to user-mode hardware cycle counters.

```sh
./scripts/bench-evolvemul.sh
./scripts/bench-gmp.sh
./scripts/bench-s2n-bignum.sh
```

The scripts verify full products against an independent C reference before
timing. The EvolveMul script uses the selected Cortex-A76 archives. The GMP
script builds GMP 6.3.0, tunes the equal-width multiplication thresholds, and
times `mpn_mul_n`.
The s2n-bignum script builds the pinned ARM64 routines and screens the
applicable entries before timing the fastest one. In table order, the
selected entries are `bignum_mul_4_8`, `bignum_mul_8_16`, generic
`bignum_mul`, `bignum_kmul_16_32`, and `bignum_kmul_32_64`.
[s2n-bignum source revision](https://github.com/awslabs/s2n-bignum/tree/421518da1a826fff2e412254ae2be79ab61ac1cc)

The scripts need a native C toolchain. GMP and s2n-bignum reuse verified
builds and use GNU Make for initial builds. The GMP setup also uses `m4`,
curl, and xz. The s2n-bignum setup also uses Git and GNU binutils.
Use `CPU`, `REPS`, and `CALLS` to override the core, sample count, or calls per
sample.

## Fp2 Montgomery multiplication

EvolveMul's Fp2 multiplication and squaring kernels are integrated into
SQIsign's `arm64-fp2-inline` branch. On Raspberry Pi 5, the integrated ARM64
build used 57.52% to 64.77% fewer hardware cycles for signature verification
across Levels 1, 3, and 5 compared with the upstream ARM64 baseline.
[SQIsign integration and Raspberry Pi 5 results](https://github.com/cheng-wei-huang0612/the-sqisign/tree/arm64-fp2-inline#raspberry-pi-5-results)

The 505-bit field example computes one product per call with lazy inputs
and canonical outputs. Each selected archive passed 2,280,614 correctness
cases in its native environment.

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__9.opt.02998e12d1ab9327.s`](gf/27t2p500m1/fp2/montmul/ulazy2p_ucano/single/opt/__9.opt.02998e12d1ab9327.s) | 564.988 |
| Apple M4 P-core | [`__25.opt.089be702c60e6075.s`](gf/27t2p500m1/fp2/montmul/ulazy2p_ucano/single/opt/__25.opt.089be702c60e6075.s) | 159.991 |
| Apple M4 E-core | [`__23.opt.188b4d9380c6b47f.s`](gf/27t2p500m1/fp2/montmul/ulazy2p_ucano/single/opt/__23.opt.188b4d9380c6b47f.s) | 299.115 |

## Run the tests and benchmarks

Run the 256-bit multiplication package from the repository root on
Raspberry Pi 5 with AArch64 Linux.

```sh
./mull/256bits/top/do
```

On native arm64 macOS, use the 505-bit Fp2 package's runner for the core
you want to measure.

```sh
cd gf/27t2p500m1/fp2/montmul/ulazy2p_ucano/single/top
./apple-m4-pcore/do
./apple-m4-ecore/do
```

Each runner compiles its selected archive and checks it against an
independent reference before timing. The package READMEs list the build
requirements and sample settings.
[Pi 5 package](mull/256bits/top/README.md) · [Apple M4 package](gf/27t2p500m1/fp2/montmul/ulazy2p_ucano/single/top/README.md)

## Repository layout

- [`mull/`](#full-width-multiplication) contains full-width unsigned multiplication for 256 to 2048 bits.
- [`gf/`](gf/README.md#implementation-contracts) contains prime-field and Fp2 kernels organized by modulus and operation.

Each implementation README gives the ABI, preconditions, postconditions,
and cycle counts for the archives in `opt/`. Copy an implementation's
`top/` directory to build, test, and benchmark its selected assembly independently.
