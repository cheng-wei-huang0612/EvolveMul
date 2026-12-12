# EvolveMul

AArch64 assembly kernels for full-width unsigned multiplication and
finite-field arithmetic on Raspberry Pi 5 and Apple M4. The project targets
constant-time arithmetic. We used AI to develop assembly candidates and
SLOTHY for register allocation and instruction scheduling.

## Selected Pi 5 results

The [detailed benchmark comparison](compare.md) covers additional libraries,
field operations and SQIsign tests. It reports separate runs and identifies
the versions tested in each comparison.

### Full-width multiplication

On Raspberry Pi 5, EvolveMul used **50.9%–66.6% fewer cycles than tuned GMP**
and **9.8%–70.6% fewer cycles than s2n-bignum** across the five tested sizes
from 256 to 2048 bits.

![Hardware cycles per call for EvolveMul, s2n-bignum, tuned GMP, and FLINT at 256, 512, 768, 1024, and 2048 bits on Raspberry Pi 5.](docs/benchmarks/pi5-full-width-multiplication.png)

![Hardware cycles per call for EvolveMul, s2n-bignum, tuned GMP, and FLINT at 2048 through 131072 bits on Raspberry Pi 5. The cycle axis is logarithmic.](docs/benchmarks/pi5-wide-full-width-multiplication.png)

The table reports medians from separate runs on Raspberry Pi 5 Cortex-A76
CPU 1 with the performance governor at 2.4 GHz. Each width uses the same
inputs across implementations. The pinned, unscaled user-mode hardware
cycles include call and loop overhead. The EvolveMul column uses the
selected Cortex-A76 archives. Each competitor column uses independent
measurements under the same protocol.

| Operand size | Archived assembly | EvolveMul cycles/call | GMP (tuned) cycles/call | s2n-bignum cycles/call | FLINT 3.6.0 cycles/call |
| --- | --- | ---: | ---: | ---: | ---: |
| [256 bits](mull/256bits/top/README.md) | [`__23.opt.3c6fdadabdcf07aa.s`](mull/256bits/opt/__23.opt.3c6fdadabdcf07aa.s) | 55.375 | 112.711 | 61.433 | 112.250 |
| [512 bits](mull/512bits/top/README.md) | [`__15.opt.afd8aa31c08e2498.s`](mull/512bits/opt/__15.opt.afd8aa31c08e2498.s) | 199.715 | 459.546 | 221.405 | 448.003 |
| [768 bits](mull/768bits/top/README.md) | [`__22.opt.8ed49a9e897446c5.s`](mull/768bits/opt/__22.opt.8ed49a9e897446c5.s) | 298.919 | 895.118 | 1,018.393 | 1,023.720 |
| [1024 bits](mull/1024bits/top/README.md) | [`__31.opt.4d092e03796b4b8d.s`](mull/1024bits/opt/__31.opt.4d092e03796b4b8d.s) | 612.925 | 1,500.907 | 727.854 | 1,512.478 |
| [2048 bits](mull/2048bits/top/README.md) | [`__14.opt.cb9135d6735fe35f.s`](mull/2048bits/opt/__14.opt.cb9135d6735fe35f.s) | 1,824.058 | 4,690.752 | 2,379.193 | 4,700.491 |
| [4096 bits](mull/4096bits/top/README.md) | [`__20.opt.5cb9a9e8af2d25bb.s`](mull/4096bits/opt/__20.opt.5cb9a9e8af2d25bb.s) | 4,361.031 | 13,971.271 | 28,680.883 | 14,420.524 |
| [6144 bits](mull/6144bits/top/README.md) | [`__8.opt.f7ffe51c5789ea8c.s`](mull/6144bits/opt/__8.opt.f7ffe51c5789ea8c.s) | 7,959.364 | 25,663.167 | 64,583.160 | 30,408.878 |
| [8192 bits](mull/8192bits/top/README.md) | [`__27.opt.9e9f2de06e846567.s`](mull/8192bits/opt/__27.opt.9e9f2de06e846567.s) | 11,835.996 | 40,891.071 | 114,845.672 | 43,779.007 |
| [12288 bits](mull/12288bits/top/README.md) | [`__8.opt.67823d5633c0c8c7.s`](mull/12288bits/opt/__8.opt.67823d5633c0c8c7.s) | 24,175.869 | 70,169.947 | 258,488.096 | 92,034.692 |
| [16384 bits](mull/16384bits/top/README.md) | [`__25.opt.7725f460bfa96fd6.s`](mull/16384bits/opt/__25.opt.7725f460bfa96fd6.s) | 35,325.135 | 106,806.547 | 459,577.808 | 132,487.782 |
| [24576 bits](mull/24576bits/top/README.md) | [`__8.opt.1d2da0d054e77107.s`](mull/24576bits/opt/__8.opt.1d2da0d054e77107.s) | 66,126.551 | 185,708.364 | 1,033,840.532 | 278,002.203 |
| [32768 bits](mull/32768bits/top/README.md) | [`__15.opt.575b03c3bda6f511.s`](mull/32768bits/opt/__15.opt.575b03c3bda6f511.s) | 103,907.259 | 272,501.118 | 1,837,375.504 | 292,063.440 |
| [65536 bits](mull/65536bits/top/README.md) | [`__15.opt.5f3fb2b718cddcdb.s`](mull/65536bits/opt/__15.opt.5f3fb2b718cddcdb.s) | 226,226.114 | 732,265.912 | 7,346,011.250 | 594,775.830 |
| [131072 bits](mull/131072bits/top/README.md) | [`__16.opt.da7181cdd48e3576.s`](mull/131072bits/opt/__16.opt.da7181cdd48e3576.s) | 489,684.447 | 1,899,420.152 | 29,374,098.238 | 1,252,625.273 |

Each script benchmarks one implementation on a Raspberry Pi 5 with
64-bit Linux and access to user-mode hardware cycle counters. With no
arguments, each script runs all 14 supported widths from 256 to 131072
bits. Pass widths as positional arguments to run a subset.

```sh
./scripts/bench-evolvemul.sh
./scripts/bench-gmp.sh
./scripts/bench-s2n-bignum.sh
./scripts/bench-flint.sh
```

The scripts verify full products against an independent C reference before
timing. The EvolveMul script uses the selected Cortex-A76 archives. The GMP
script builds GMP 6.3.0, tunes the equal-width multiplication thresholds, and
times `mpn_mul_n`.
The s2n-bignum script builds the pinned ARM64 routines and screens the
applicable entries before timing the fastest one. The 256-, 512-, 1024-, and
2048-bit runs selected `bignum_mul_4_8`, `bignum_mul_8_16`, `bignum_kmul_16_32`,
and `bignum_kmul_32_64`, respectively. The other widths used `bignum_mul`.
[s2n-bignum source revision](https://github.com/awslabs/s2n-bignum/tree/421518da1a826fff2e412254ae2be79ab61ac1cc)

The FLINT script uses `pkg-config` to link the installed FLINT development
library and times the single-threaded `flint_mpn_mul_n` routine.

The scripts need a native C toolchain. GMP and s2n-bignum reuse verified
builds and use GNU Make for initial builds. The GMP setup also uses `m4`,
curl, and xz. The s2n-bignum setup also uses Git and GNU binutils.
The defaults are 51 samples of one million calls through 2048 bits and
31 samples of `floor(67108864 / bits)` calls at 4096 bits and above. Use `CPU`,
`REPS`, and `CALLS` to override the core, sample count, or calls per sample.

### Fp2 Montgomery multiplication

EvolveMul's Fp2 multiplication and squaring kernels are integrated into
SQIsign's `arm64-fp2-inline` branch. On Raspberry Pi 5, the integrated ARM64
build used 57.52% to 64.77% fewer hardware cycles for signature verification
across Levels 1, 3, and 5 compared with the upstream ARM64 baseline.
[SQIsign integration and Raspberry Pi 5 results](https://github.com/cheng-wei-huang0612/the-sqisign/tree/arm64-fp2-inline#raspberry-pi-5-results)

The 505-bit field example computes one product per call with lazy inputs
and canonical outputs. The table shows the
[original verification results](gf/27t2p500m1/fp2/montmul/ulazy2p_ucano/single/top/README.md#standalone-verification).
Each selected archive passed 2,280,614 correctness cases in its native
environment. The [archive table](gf/27t2p500m1/fp2/montmul/ulazy2p_ucano/single/README.md#archived-assembly-cycle-counts)
shows the latest measurements for all candidates.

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

On AArch64 Linux, every [`mull/`](mull/README.md) and [`gf/`](gf/README.md)
package runs memory and secret-dependency checks before the native tests and benchmark
when Valgrind and `valgrind/memcheck.h` are available. Otherwise `./do`
reports `SKIP` and continues natively. Packages with Apple M4 support keep
their native macOS tests and benchmarks.
Use `--checktools` to require both checks and skip timing. For a single
check, use `--memcheck` to check buffer accesses and output initialization
or `--ctgrind` to flag secret-dependent branches and memory addresses on
the paths exercised. Each option accepts an assembly file with the same
ABI. Relative paths start in the package's `top/` directory. Run `./do --help`
to see the archive naming requirements and benchmark options.

To require both checks for every selected Cortex-A76 implementation,
run this from the repository root on AArch64 Linux.

```sh
(
    find gf mull -type f -path '*/top/do' | sort |
    while IFS= read -r runner; do
        "$runner" --checktools || exit "$?"
    done
)
```

Run `python3 scripts/generate_checktools.py` after editing the
[check templates](scripts/checktools/), adding a package or changing its
archive validation rules. The [generator](scripts/generate_checktools.py)
discovers the packages under `mull/` and `gf/` and writes each
`top/do` and `top/common/run_checktools.c`. Add `--check` to detect missing
or stale copies without writing files.

On AArch64 Linux, benchmark a specific pilot `opt/` archive by its filename hash.

```sh
make -C mull/256bits bench 4f230290d5f38114
```

On native Apple M4, `make bench` uses the package's P-core runner by default
when present. Set `CORE` to select an available runner explicitly.

```sh
cd gf/3t2p324m1/fp2/montmul/ulazy2p_ulazy2p/single
make bench 10bd2ddb2b83188a CORE=pcore
make bench 10bd2ddb2b83188a CORE=ecore
```

On native arm64 macOS, use the 505-bit Fp2 package's runner for the core
you want to measure.

```sh
cd gf/27t2p500m1/fp2/montmul/ulazy2p_ucano/single/top
./apple-m4-pcore/do
./apple-m4-ecore/do
```

Each runner compiles its selected archive and checks it against an
independent reference before timing. All `mull/` and `gf/` packages
expose build requirements and benchmark options through `./do --help`.
[Pi 5 package](mull/256bits/top/README.md) · [Apple M4 package](gf/27t2p500m1/fp2/montmul/ulazy2p_ucano/single/top/README.md)

### Refresh package README tables

`genReadme.sh` uses Python 3.10 or newer to detect README types from the
directory layout. It previews a diff by default. With no path, it targets
`mull/256bits`, `mull/512bits`, `gf/2p255m19`, and `gf/3t2p324m1/fp2`.

- Aggregate READMEs start with a short introduction. The script generates
  an `Options` list linking to each immediate child.
- Implementation READMEs use the kernel's C function name as the title.
  The sections are `ABI` (with `Preconditions` and `Postconditions`),
  `Selected assembly`, and `Archived assembly cycle counts`, in that order.
  The script generates the **Standalone package** link to `top/README.md`
  and both assembly tables. Each selection follows the assembly packaged
  in `top/` for that CPU and uses its cycle count from the archive table.
- Standalone READMEs use `ABI`, `Selected assembly`, `Run`, and
  `Verification and benchmarks`, in that order. The script builds the
  selection table from the architecture runners in `top/` and checks
  each packaged copy against `opt/`.

Use relative links to files in the repository and omit local build paths.
Use `--recursive` to include the packages under a path.

```sh
./scripts/genReadme.sh --list
./scripts/genReadme.sh --dir=mull/256bits/README.md
./scripts/genReadme.sh --dir=gf --dir=mull --recursive --check
./scripts/genReadme.sh --dir=gf/3t2p324m1/fp2 --recursive --write
```

### Measure on the target machine

`--bench` runs locally. Use a checkout on the target machine or sync
`scripts/genReadme.sh`, the requested package trees (including their
READMEs, `sym/`, `opt/` and `top/`) and existing benchmark CSVs there first.
The script checks the host and runs the selected CPU's standalone runner.
It does not open an SSH connection or transfer files.

On a Raspberry Pi 5 running 64-bit Linux, enable access to the hardware
cycle counter. The default target is `cortex-a76`. The `CPU` environment
variable selects the Linux CPU number for pinning (default `1`).

```sh
./scripts/genReadme.sh --dir=gf/2p255m19 --recursive --bench --cpu=cortex-a76 --write
```

On native arm64 macOS with Apple M4, run the two core classes separately.
Each run checks the requested core's PMU counters and measures independent calls.

```sh
./scripts/genReadme.sh --dir=gf --recursive --bench --cpu=apple-m4-pcore --write
./scripts/genReadme.sh --dir=gf --recursive --bench --cpu=apple-m4-ecore --write
```

By default, each run measures the selected assembly for each supported package.
The M4 targets skip packages without the requested runner and report the count.
Use `--all-archives` to measure every `opt/` archive in packages whose runners
accept an explicit assembly path. The `mull/` runners for 4096 bits and above
only accept the packaged assembly.

`--write` saves standalone medians for the measured archives and updates the
requested README tables. It leaves the assembly selection in `top/` unchanged.
Each CPU has its own CSV with the sample count, calls per sample, correctness
case count and SHA-256 digests of the archive and benchmark harness.

| Target | Benchmark records |
| --- | --- |
| Raspberry Pi 5 Cortex-A76 | [`gen-readme-pi5.csv`](docs/benchmarks/gen-readme-pi5.csv) |
| Apple M4 P-core | [`gen-readme-apple-m4-pcore.csv`](docs/benchmarks/gen-readme-apple-m4-pcore.csv) |
| Apple M4 E-core | [`gen-readme-apple-m4-ecore.csv`](docs/benchmarks/gen-readme-apple-m4-ecore.csv) |

If you measure in separate checkouts, bring the updated CSV for each CPU
back to the main checkout and run `--recursive --write` on the same directories
without `--bench`. Use `--check` to verify the generated sections.

## Repository layout

- [`mull/`](mull/README.md#options) contains full-width unsigned multiplication for 256 to 131072 bits.
- [`gf/`](gf/README.md#options) contains prime-field and Fp2 kernels organized by modulus and operation.

Each implementation README gives the ABI, preconditions, postconditions,
and cycle counts for the archives in `opt/`. Copy an implementation's
`top/` directory to build, test, and benchmark its selected assembly independently.
