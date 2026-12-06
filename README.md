# EvolveMul

AArch64 assembly kernels for full-width unsigned multiplication and
finite-field arithmetic on Raspberry Pi 5 and Apple M4. The project targets
constant-time arithmetic. We used AI to develop assembly candidates and
SLOTHY for register allocation and instruction scheduling.

## Selected Pi 5 results

### Full-width multiplication

These standalone medians use pinned, unscaled user-mode hardware cycles
on Cortex-A76 CPU 1, with 51 samples of one million calls. Comba baseline
medians use 31 samples of 200,000 calls. Both include call and loop overhead.

| Operand size | Archived assembly | Median cycles/call | Correctness cases | Fewer cycles than original Comba |
| --- | --- | ---: | ---: | ---: |
| [256 bits](mull/256bits/top/README.md) | [`__23.opt.3c6fdadabdcf07aa.s`](mull/256bits/opt/__23.opt.3c6fdadabdcf07aa.s) | 55.553 | 2,067,020 | 50.40% |
| [512 bits](mull/512bits/top/README.md) | [`__15.opt.afd8aa31c08e2498.s`](mull/512bits/opt/__15.opt.afd8aa31c08e2498.s) | 201.670 | 2,264,300 | 54.98% |
| [768 bits](mull/768bits/top/README.md) | [`__22.opt.8ed49a9e897446c5.s`](mull/768bits/opt/__22.opt.8ed49a9e897446c5.s) | 299.112 | 2,592,940 | 70.61% |
| [1024 bits](mull/1024bits/top/README.md) | [`__31.opt.4d092e03796b4b8d.s`](mull/1024bits/opt/__31.opt.4d092e03796b4b8d.s) | 612.764 | 3,052,940 | 65.81% |
| [2048 bits](mull/2048bits/top/README.md) | [`__14.opt.cb9135d6735fe35f.s`](mull/2048bits/opt/__14.opt.cb9135d6735fe35f.s) | 1,825.481 | 4,406,540 | 74.54% |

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
