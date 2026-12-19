# EvolveMul

AArch64 assembly kernels for full-width unsigned multiplication and
finite-field arithmetic on Raspberry Pi 5 and Apple M4. The project targets
constant-time arithmetic. We used AI to develop assembly candidates and
SLOTHY for register allocation and instruction scheduling.

## Selected Pi 5 results

### Full-width multiplication

Across the five widths from 256 to 2048 bits, the EvolveMul medians in the
table are **62.8%–78.0% lower than tuned GMP** and **31.7%–80.6% lower than
s2n-bignum**. The libraries were measured in separate runs with different
callers and sample counts.

![Hardware cycles per call for EvolveMul, tuned GMP, s2n-bignum, and FLINT at 256, 512, 768, 1024, and 2048 bits on Raspberry Pi 5.](docs/benchmarks/pi5-full-width-multiplication.png)

![Hardware cycles per call for EvolveMul, tuned GMP, s2n-bignum, and FLINT at 2048 through 131072 bits on Raspberry Pi 5. The cycle axis is logarithmic.](docs/benchmarks/pi5-wide-full-width-multiplication.png)

Both charts use the table below. The EvolveMul column gives the standalone
median for each selected Cortex-A76 assembly on Raspberry Pi 5 CPU 1 at
2.4 GHz. The 768-bit entry uses the higher of two medians. Each operand
size links to the package and its sample counts. The other columns use the
earlier comparison runs. All measurements include call and loop overhead.

| Operand size | Archived assembly | EvolveMul cycles/call | GMP (tuned) cycles/call | s2n-bignum cycles/call | FLINT 3.6.0 cycles/call |
| --- | --- | ---: | ---: | ---: | ---: |
| [256 bits](aarch64/mull/256bits/top/README.md) | [`__26.opt.e4b63c3bce94e083.s`](aarch64/mull/256bits/opt/__26.opt.e4b63c3bce94e083.s) | 41.957 | 112.711 | 61.433 | 112.250 |
| [512 bits](aarch64/mull/512bits/top/README.md) | [`__18.opt.e02775c083006892.s`](aarch64/mull/512bits/opt/__18.opt.e02775c083006892.s) | 123.855 | 459.546 | 221.405 | 448.003 |
| [768 bits](aarch64/mull/768bits/top/README.md) | [`__38.opt.42cbc21e06284b16.s`](aarch64/mull/768bits/opt/__38.opt.42cbc21e06284b16.s) | 197.141 | 895.118 | 1,018.393 | 1,023.720 |
| [1024 bits](aarch64/mull/1024bits/top/README.md) | [`__36.opt.6c76193c2f5d4851.s`](aarch64/mull/1024bits/opt/__36.opt.6c76193c2f5d4851.s) | 382.513 | 1,500.907 | 727.854 | 1,512.478 |
| [2048 bits](aarch64/mull/2048bits/top/README.md) | [`__17.opt.8e8e951e5fdb65dd.s`](aarch64/mull/2048bits/opt/__17.opt.8e8e951e5fdb65dd.s) | 1,124.109 | 4,690.752 | 2,379.193 | 4,700.491 |
| [4096 bits](aarch64/mull/4096bits/top/README.md) | [`__22.opt.8c47c714456c786e.s`](aarch64/mull/4096bits/opt/__22.opt.8c47c714456c786e.s) | 3,028.149 | 13,971.271 | 28,680.883 | 14,420.524 |
| [6144 bits](aarch64/mull/6144bits/top/README.md) | [`__11.opt.610f2b55ad16ee83.s`](aarch64/mull/6144bits/opt/__11.opt.610f2b55ad16ee83.s) | 6,542.940 | 25,663.167 | 64,583.160 | 30,408.878 |
| [8192 bits](aarch64/mull/8192bits/top/README.md) | [`__49.opt.9934f295bd350ece.s`](aarch64/mull/8192bits/opt/__49.opt.9934f295bd350ece.s) | 8,552.100 | 40,891.071 | 114,845.672 | 43,779.007 |
| [12288 bits](aarch64/mull/12288bits/top/README.md) | [`__10.opt.a033f48010d1dcae.s`](aarch64/mull/12288bits/opt/__10.opt.a033f48010d1dcae.s) | 18,791.290 | 70,169.947 | 258,488.096 | 92,034.692 |
| [16384 bits](aarch64/mull/16384bits/top/README.md) | [`__26.opt.5e3de06faed6ee3d.s`](aarch64/mull/16384bits/opt/__26.opt.5e3de06faed6ee3d.s) | 27,161.743 | 106,806.547 | 459,577.808 | 132,487.782 |
| [24576 bits](aarch64/mull/24576bits/top/README.md) | [`__10.opt.fc09a2fa59aa87e9.s`](aarch64/mull/24576bits/opt/__10.opt.fc09a2fa59aa87e9.s) | 49,240.193 | 185,708.364 | 1,033,840.532 | 278,002.203 |
| [32768 bits](aarch64/mull/32768bits/top/README.md) | [`__17.opt.cc30fb9f83354636.s`](aarch64/mull/32768bits/opt/__17.opt.cc30fb9f83354636.s) | 78,594.325 | 272,501.118 | 1,837,375.504 | 292,063.440 |
| [65536 bits](aarch64/mull/65536bits/top/README.md) | [`__17.opt.03f232018a09fa16.s`](aarch64/mull/65536bits/opt/__17.opt.03f232018a09fa16.s) | 193,753.327 | 732,265.912 | 7,346,011.250 | 594,775.830 |
| [131072 bits](aarch64/mull/131072bits/top/README.md) | [`__17.opt.861305d975e713d1.s`](aarch64/mull/131072bits/opt/__17.opt.861305d975e713d1.s) | 474,239.012 | 1,899,420.152 | 29,374,098.238 | 1,252,625.273 |

The three larger Pi 5 kernels use a direct five-prime NTT. Their
transform lengths are 8,192, 16,384 and 32,768 points respectively.
Each standalone package measures the full product on one core.
The four-library comparison ends at 131072 bits.

| Operand size | Archived assembly | Standalone Pi 5 cycles/call |
| --- | --- | ---: |
| [262144 bits](aarch64/mull/262144bits/top/README.md) | [`__6.opt.300c0706187c0d7c.s`](aarch64/mull/262144bits/opt/__6.opt.300c0706187c0d7c.s) | 1,063,926.965 |
| [524288 bits](aarch64/mull/524288bits/top/README.md) | [`__7.opt.66e6c86257041bc7.s`](aarch64/mull/524288bits/opt/__7.opt.66e6c86257041bc7.s) | 2,366,100.289 |
| [1048576 bits](aarch64/mull/1048576bits/top/README.md) | [`__7.opt.062728101c1c404f.s`](aarch64/mull/1048576bits/opt/__7.opt.062728101c1c404f.s) | 5,379,157.410 |

To run the four comparisons on Raspberry Pi 5, use 64-bit Linux with
access to user-mode hardware cycle counters. Each script runs all 14
supported widths from 256 to 131072 bits by default. Pass widths as
positional arguments to run a subset. The settings below apply to Pi 5.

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

All four scripts use a **64 KiB input budget** by default. Each pair of
`bits`-wide operands occupies `bits / 4` bytes, so the benchmark uses
`floor(262144 / bits)` complete pairs. The 256-bit benchmark uses 1,024
pairs and the 131072-bit benchmark uses two. The inputs occupy 64 KiB
except at 768 bits (63.9375 KiB), 6144 and 12288 bits (63 KiB), and
24576 bits (60 KiB). The budget excludes the shared output buffer,
temporary storage and constant tables.

Set `PAIRS` to request a fixed number of input pairs at every width.
Each sample starts at the first pair and cycles through the same
deterministic inputs. A sample uses at most `CALLS` pairs. Allocation
is capped at the larger of `CALLS` and the warmup count (20,000 calls,
or 1,024 at 131072 bits). The scripts report the allocated pair count
and input bytes. They check all allocated pairs, at least 256 random
cases in total, and three boundary cases before timing.

The results above used 256 pairs per width. To compare the two input
sizes with the current timing loop, run both commands on the same Pi 5.

```sh
PAIRS=256 ./scripts/bench-evolvemul.sh
./scripts/bench-evolvemul.sh
```

### Three-way comparison for large inputs

These are median hardware cycles per full product on Pi 5 CPU 1.
Every round used the same eight pairs for all three libraries. EvolveMul
won all 32 rounds at each size. The [measurement record](docs/benchmarks/pi5-large-three-way.md)
gives the ranges, exact builds and differences from the standalone runs.

| Input bits | EvolveMul | GMP (tuned) | s2n-bignum | Cycles saved vs. GMP |
| ---: | ---: | ---: | ---: | ---: |
| 262,144 | **1,078,273.500** | 3,672,708.312 | 117,469,667.438 | 70.64% |
| 524,288 | **2,394,007.375** | 8,853,394.625 | 469,833,454.812 | 72.96% |
| 1,048,576 | **5,493,507.188** | 17,982,092.688 | 1,879,212,569.125 | 69.45% |

Run only these widths with the verified Pi 5 library caches.

```sh
python3 -B scripts/bench-large-pi5.py 262144 524288 1048576
```

### Fp2 Montgomery multiplication

EvolveMul's Fp2 multiplication and squaring kernels are integrated into
SQIsign's `arm64-fp2-inline` branch. On Raspberry Pi 5, the integrated ARM64
build used 57.52% to 64.77% fewer hardware cycles for signature verification
across Levels 1, 3, and 5 compared with the upstream ARM64 baseline.
[SQIsign integration and Raspberry Pi 5 results](https://github.com/cheng-wei-huang0612/the-sqisign/tree/arm64-fp2-inline#raspberry-pi-5-results)

The 505-bit field example computes one product per call with lazy inputs
and canonical outputs. The table gives the standalone median for each
listed assembly. See the [package](aarch64/gf/27t2p500m1/fp2/montmul/ulazy2p_ucano/single/top/README.md#selected-assembly-and-benchmarks)
for current selections. Each listed archive also passed 2,280,614 cases in
the [original verification run](aarch64/gf/27t2p500m1/fp2/montmul/ulazy2p_ucano/single/top/README.md#standalone-verification).
The [archive table](aarch64/gf/27t2p500m1/fp2/montmul/ulazy2p_ucano/single/README.md#archived-assembly-cycle-counts)
lists all candidates.

| CPU | Archived assembly | Hardware cycles/call |
| --- | --- | ---: |
| Cortex-A76 | [`__9.opt.02998e12d1ab9327.s`](aarch64/gf/27t2p500m1/fp2/montmul/ulazy2p_ucano/single/opt/__9.opt.02998e12d1ab9327.s) | 564.547 |
| Apple M4 P-core | [`__25.opt.089be702c60e6075.s`](aarch64/gf/27t2p500m1/fp2/montmul/ulazy2p_ucano/single/opt/__25.opt.089be702c60e6075.s) | 160.512 |
| Apple M4 E-core | [`__23.opt.188b4d9380c6b47f.s`](aarch64/gf/27t2p500m1/fp2/montmul/ulazy2p_ucano/single/opt/__23.opt.188b4d9380c6b47f.s) | 299.548 |

## Run the tests and benchmarks

Run the 256-bit multiplication package from the repository root. On a
Raspberry Pi 5 with AArch64 Linux, the runner selects Cortex-A76. On
native Apple M4 macOS, it selects the P-core by default. Set
`CORE=ecore` for the E-core. Both M4 core types support the 14 widths
through 131072 bits. The three larger packages target AArch64 Linux and
require GMP development files for testing and timing.

```sh
./aarch64/mull/256bits/top/do
CORE=ecore ./aarch64/mull/256bits/top/do  # Apple M4 only
```

On AArch64 Linux, every [multiplication](aarch64/mull/README.md) and
[field arithmetic](aarch64/gf/README.md) package runs memory and
secret-dependency checks before the native tests and benchmark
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
    find aarch64 -type f -path '*/top/do' | sort |
    while IFS= read -r runner; do
        "$runner" --checktools || exit "$?"
    done
)
```

Run `python3 scripts/generate_checktools.py` after editing the
[check templates](scripts/checktools/), adding a package or changing its
archive validation rules. The [generator](scripts/generate_checktools.py)
discovers the packages under `aarch64/mull/` and `aarch64/gf/` and writes each
`top/do` and `top/common/run_checktools.c`. Add `--check` to detect missing
or stale copies without writing files.

On AArch64 Linux, benchmark a specific pilot `opt/` archive by its filename hash.

```sh
make -C aarch64/mull/256bits bench 4f230290d5f38114
```

On native Apple M4, `make bench` uses the package's P-core runner by default
when present. Set `CORE` to select an available runner explicitly.

```sh
cd aarch64/gf/3t2p324m1/fp2/montmul/ulazy2p_ulazy2p/single
make bench 10bd2ddb2b83188a CORE=pcore
make bench 10bd2ddb2b83188a CORE=ecore
```

On native arm64 macOS, use the 505-bit Fp2 package's runner for the core
you want to measure.

```sh
cd aarch64/gf/27t2p500m1/fp2/montmul/ulazy2p_ucano/single/top
CORE=pcore ./do
CORE=ecore ./do
```

Each runner compiles its selected archive and checks it against an
independent reference before timing. All `aarch64/mull/` and `aarch64/gf/` packages
expose build requirements and benchmark options through `./do --help`.
[Pi 5 package](aarch64/mull/256bits/top/README.md) · [Apple M4 package](aarch64/gf/27t2p500m1/fp2/montmul/ulazy2p_ucano/single/top/README.md)

### Compare full-width multiplication on Apple M4

On native arm64 macOS, run these commands from the repository root.
EvolveMul uses the [selected M4 kernels](aarch64/mull/README.md) and requires
Python 3, Apple Clang, `otool`, `ld.lld`, `llvm-objdump` and `llvm-objcopy`.

```sh
./scripts/bench-evolvemul.sh --quick 256 4096
./scripts/bench-gmp.sh --quick 256 4096
S2N_BIGNUM_DIR=../s2n-bignum ./scripts/bench-s2n-bignum.sh --quick 256 4096
```

GMP uses a prebuilt static library. Set `GMP_PREFIX` to its installation
prefix or use `GMP_PCORE_PREFIX` and `GMP_ECORE_PREFIX` for separate builds.
Set `S2N_BIGNUM_DIR` to a local Git clone containing the
[pinned revision](https://github.com/awslabs/s2n-bignum/tree/421518da1a826fff2e412254ae2be79ab61ac1cc).
The FLINT script runs on Pi 5 only.

Omit the widths to run all 14 sizes. The comparison scripts measure both
cores by default. Use `--core=pcore` or `--core=ecore` to select one.
Full runs use 51 samples and 256 input pairs per width. `--quick` uses
five samples and limits the 131072-bit timing loop to the first 16 pairs.
The Pi 5 `PAIRS` setting has no effect on M4.

The M4 runner rejects [EvolveMul kernels](aarch64/mull/README.md) that use `x18`
or `x29`. Asterisks identify historical measurements with `x29` as scratch.
The separate 1024- and 2048-bit s2n-bignum Karatsuba controls also use
`x29` as scratch, which can break stack unwinding on Apple platforms.

### Generate package READMEs

`genReadme.sh` uses Python 3.10 or newer to detect README types from the
directory layout. It previews a diff by default. With no path, it targets
`aarch64/mull/256bits`, `aarch64/mull/512bits`, `aarch64/gf/2p255m19`,
and `aarch64/gf/3t2p324m1/fp2`.

- Aggregate READMEs start with a short introduction. The script generates
  an `Options` list linking to each immediate child.
- Implementation READMEs use the kernel's C function name as the title.
  The sections are `ABI` (with `Preconditions` and `Postconditions`),
  `Selected assembly`, and `Archived assembly cycle counts`, in that order.
  The script generates the **Standalone package** link to `top/README.md`
  and both assembly tables. Both READMEs show the same selection for
  each CPU. They use a measurement from the current runner or a documented
  result for that exact selection. Otherwise they show `—`. Earlier
  measurements can still appear in the archive table.
  `--check` verifies archive links and scores against the assembly files
  and measurement records. `--write` restores recorded scores and repairs
  unambiguous links. Missing evidence or ambiguous links stop the update.
- The script generates the entire `top/README.md` and `top/SHA256SUMS`
  for both `aarch64/gf/` and `aarch64/mull/`. The three largest multiplication
  packages store their manifest in `top/common/SHA256SUMS`.
  Edit the ABI in the implementation README.
  The standalone table links each CPU's runner and selected assembly
  alongside its median cycles per call. The generator checks each copy
  against `opt/`. The default `./do` checks the full digest before execution.

Run these commands from the repository root. Include the ISA directory
in package paths and use `--recursive` to include child packages.
Keep documentation links relative and omit local build paths.

```sh
./scripts/genReadme.sh --list
./scripts/genReadme.sh --dir=aarch64/mull/256bits/README.md
./scripts/genReadme.sh --dir=aarch64 --recursive --write
./scripts/genReadme.sh --dir=aarch64 --recursive --check
```

After updating `aarch64/mull/`, run `python3 scripts/plot_readme.py` to refresh
the Cortex-A76 selections, percentage ranges and both Pi 5 charts on
this page. The script reads the other libraries' results from the table
and requires Matplotlib. Use `--check` to verify the page and images
without writing files. For byte-identical PNGs, use the same Matplotlib
version (3.10.3) and fonts.

### Measure on the target machine

`--bench` runs locally. Use a checkout on the target machine or sync
`scripts/`, `docs/benchmarks/` and the requested package trees
(including their READMEs, `sym/`, `opt/` and `top/`) there first.
The script checks the host and runs the selected CPU's standalone runner.
It does not open an SSH connection or transfer files.

On a Raspberry Pi 5 running 64-bit Linux, enable access to the hardware
cycle counter. The default target is `cortex-a76`. The `CPU` environment
variable selects the Linux CPU number for pinning (default `1`).

```sh
./scripts/genReadme.sh --dir=aarch64/gf/2p255m19 --recursive --bench --cpu=cortex-a76 --write
```

On native arm64 macOS with Apple M4, run the two core classes separately.
Each run checks the requested core's PMU counters and measures independent calls.

```sh
./scripts/genReadme.sh --dir=aarch64/gf --recursive --bench --cpu=apple-m4-pcore --write
./scripts/genReadme.sh --dir=aarch64/gf --recursive --bench --cpu=apple-m4-ecore --write
```

By default, `--bench` measures each supported package's selected assembly.
The M4 targets skip packages without the requested runner and report the count.

For each supported `aarch64/gf/` package, `--all-archives` measures every assembly
in `opt/`. The M4 field runners reject `x18` and `w18`.

For `aarch64/mull/`, support depends on the target.

- **Cortex-A76** supports `--all-archives` through 2048 bits. At 4096 bits
  and above, omit this flag. The native timing runners accept only the
  selected assembly in `top/cortex-a76/`.
- **Apple M4 P-core and E-core** support all 14 widths from 256 to 131072 bits.
  `--all-archives` skips archives whose source uses `x18` or `x29`, including
  `w18`, `w29` and `fp`. The tables retain previous measurements for
  skipped archives. The runners also check the assembled instructions
  before linking.

Every `--bench` run verifies the archive digest and runs the package's
correctness and ABI checks before timing. Add `--audit` to require the
optional local `tools/audit.py` check as well. With this option, a missing
auditor, failed audit or mismatched digest stops the run.

By default, `--bench --write` updates the measurements and requested README
tables while keeping each package's selected assembly.

If you measure in separate checkouts, copy the updated records for
[Cortex-A76](docs/benchmarks/gen-readme-pi5.csv),
[M4 P-core](docs/benchmarks/gen-readme-apple-m4-pcore.csv) or
[M4 E-core](docs/benchmarks/gen-readme-apple-m4-ecore.csv) back to the main
checkout. Run `--recursive --write` on the same directories without `--bench`,
then use `--check` to verify the generated sections.

### Select an E-core assembly

For M4-capable field packages, `--select-ecore` tests every archived assembly
and installs the winner. It can create a missing E-core runner when the
package's M4 harness supports both core types. Run it on native Apple M4 macOS.

```sh
./scripts/genReadme.sh --dir=aarch64/gf/17t2p664m1/fp2/montmul/ulazy2p_ucano \
    --recursive --bench --select-ecore --write
```

The default screen uses 51 samples of 65,536 independent calls and 16,384
random test inputs per candidate. The two leaders and every candidate
within 1% of the best median get two more runs in opposite orders. Each
finalist keeps the middle of its three medians. The script tests the winner
as the default of an isolated package before updating the runner,
assembly, checksums and READMEs. All candidates remain in `opt/`.

## Repository layout

The [AArch64 index](aarch64/README.md) links to both kernel families.

- [`aarch64/mull/`](aarch64/mull/README.md#options) contains full-width unsigned multiplication for 256 to 1048576 bits.
- [`aarch64/gf/`](aarch64/gf/README.md#options) contains prime-field and extension-field kernels organized by modulus, field and operation.

Each implementation README gives the ABI, preconditions, postconditions,
and cycle counts for the archives in `opt/`. Copy an implementation's
`top/` directory to build, test, and benchmark its selected assembly independently.
