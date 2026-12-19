# Pi 5 three-way comparison for large full products

EvolveMul won all 32 rounds at each size. It used 70.64%,
72.96% and 69.45% fewer cycles than tuned GMP at 262,144, 524,288
and 1,048,576 bits respectively. The comparison covers these three
fixed widths only.

| Input bits | Implementation | Min cycles/call | Median cycles/call | Max cycles/call | Rounds won |
| ---: | --- | ---: | ---: | ---: | ---: |
| 262,144 | EvolveMul | 1,062,788.625 | **1,078,273.500** | 1,085,069.000 | 32/32 |
| 262,144 | GMP (tuned) | 3,662,560.750 | 3,672,708.312 | 3,712,353.875 | 0/32 |
| 262,144 | s2n-bignum | 117,460,532.875 | 117,469,667.438 | 117,480,109.625 | 0/32 |
| 524,288 | EvolveMul | 2,367,322.500 | **2,394,007.375** | 2,416,478.125 | 32/32 |
| 524,288 | GMP (tuned) | 8,826,571.000 | 8,853,394.625 | 8,910,591.875 | 0/32 |
| 524,288 | s2n-bignum | 469,823,846.375 | 469,833,454.812 | 469,906,325.375 | 0/32 |
| 1,048,576 | EvolveMul | 5,416,413.750 | **5,493,507.188** | 5,753,065.625 | 32/32 |
| 1,048,576 | GMP (tuned) | 17,907,548.625 | 17,982,092.688 | 18,122,979.375 | 0/32 |
| 1,048,576 | s2n-bignum | 1,879,199,605.125 | 1,879,212,569.125 | 1,879,267,694.500 | 0/32 |

All three libraries passed 259 checks per width. The Pi reported no
throttling during the run.

## What was measured

On December 18, 2026 (Taipei time), the three libraries ran in one
executable per width on Raspberry Pi 5 Model B Rev 1.0, Cortex-A76 CPU 1,
with the performance governor at 2.4 GHz. The machine ran AArch64 Linux
`6.18.39+rpt-rpi-2712`. GCC 14.2.0 and GNU as 2.44 built the comparison
with `-O3 -std=c11 -D_GNU_SOURCE -Wall -Wextra -Werror -mcpu=cortex-a76`.
Each call takes two independent unsigned operands of the indicated size
and writes the full double-width product. Each implementation runs on one core.

- EvolveMul uses five primes and radix-2^64 limbs. Each kernel
  computes a full zero-padded convolution directly. The three NTT
  lengths are 8,192, 16,384 and 32,768. The CRT reconstruction and
  final carries are included in the measured call.
- GMP 6.3.0 uses `mpn_mul_n` from the static library built by
  [bench-gmp.sh](../../scripts/bench-gmp.sh) on this Pi. The build tunes
  equal-width multiplication crossovers with `tuneup -f 0 -p 100000`.
  It retains the stock FFT thresholds, including `MUL_FFT_THRESHOLD` at
  3,200 limbs. The three inputs have 4,096, 8,192 and 16,384 limbs.
- s2n-bignum uses
  [the pinned AArch64 bignum_mul](https://github.com/awslabs/s2n-bignum/blob/421518da1a826fff2e412254ae2be79ab61ac1cc/arm/generic/bignum_mul.S)
  with `2 * n` output limbs. This general routine computes all
  `n * n` limb products by diagonals.

## Correctness and sampling

The [driver](../../scripts/bench-large-pi5.py) uses Python integers to
compute all expected results independently. It replays the 64-bit
xorshift stream from [bench-mul.c](../../scripts/bench-mul.c), seeded
with `0x243f6a8885a308d3` for each width. Before timing, each library
must preserve both inputs and produce the correct full product for all
256 random pairs, zero times maximum, one times maximum and maximum
times maximum. The operands use little-endian 64-bit limbs.

The [timing loop](../../scripts/bench-large-pi5.c) warms each routine
with eight calls. Round `i` uses the same eight pairs, starting at
`8 * i`, for all three routines. The 32 rounds cover the 256 pairs once
per library. The execution order cycles through all six permutations,
ending with a forward and reverse pair. Each library has its own
eight-call measurement in each round. All use one output buffer.

The pinned Linux `PERF_COUNT_HW_CPU_CYCLES` event counts user-mode
cycles, including call, loop and output costs. A non-running or
multiplexed sample aborts the run. No scaling or overhead subtraction
is applied. The median is the mean of the two central per-call values.
The standalone packages use a separate 31 × 256 protocol and time
the system GMP build as a control. The numbers on this page all come
from the shared three-way run.

## Reproduction

Run the following command on the Pi from the repository root. The
driver checks the identities and manifests of the existing
[Pi-tuned GMP](../../scripts/bench-gmp.sh) and
[s2n-bignum](../../scripts/bench-s2n-bignum.sh) caches. It also checks
each packaged copy against its manifest and the assembly in `opt/`.
The command accepts only the three listed input widths and does not
download, rebuild or retune either library.

```sh
python3 -B scripts/bench-large-pi5.py 262144 524288 1048576
```

The default cache directories are `~/.cache/EvolveMul/bench-gmp` and
`~/.cache/EvolveMul/bench-s2n-bignum`. The driver honors
`XDG_CACHE_HOME`, `BENCH_GMP_CACHE`, and `BENCH_S2N_CACHE`.

| Input to the benchmark | SHA-256 |
| --- | --- |
| [262144-bit assembly](../../aarch64/mull/262144bits/opt/__6.opt.300c0706187c0d7c.s) | `300c0706187c0d7c65c50c65b7f5d591d9978019e5f8a48a97289c0dd4460890` |
| [524288-bit assembly](../../aarch64/mull/524288bits/opt/__7.opt.66e6c86257041bc7.s) | `66e6c86257041bc7bf916f20630ea332f2717c4388798df2835b2073c16795bf` |
| [1048576-bit assembly](../../aarch64/mull/1048576bits/opt/__7.opt.062728101c1c404f.s) | `062728101c1c404ffdda77c79bd668ecf335af2da1dc26abf304f2612473fdd5` |
| GMP `libgmp.a` | `ee61df5a665305412c377e87eef6516a7ba6fdf5b9849e1340bebd13a22a3fa4` |
| GMP `gmp-mparam.h` | `5e42ef54e0444e67d26e282b104c01b80e70160185df587c2449267298f9d39a` |
| s2n-bignum `libs2nbignum.a` | `c84088dadfb5542f72fb7a7c763cc32f980fdce904f391994df83d5075d00c63` |

## Earlier Karatsuba run

The earlier run used the same three widths and library builds.
The archived `__0` kernels used one, two and three levels of
signed-difference Karatsuba, invoking the 131072-bit NTT 3, 9 and
27 times respectively. The command above uses the current packages.

| Input bits | Implementation | Min cycles/call | Median cycles/call | Max cycles/call | Rounds won |
| ---: | --- | ---: | ---: | ---: | ---: |
| 262,144 | EvolveMul | 1,458,637.000 | **1,467,271.250** | 1,508,113.125 | 32/32 |
| 262,144 | GMP (tuned) | 3,661,165.375 | 3,672,463.625 | 3,713,297.500 | 0/32 |
| 262,144 | s2n-bignum | 117,464,320.250 | 117,473,929.000 | 117,636,541.125 | 0/32 |
| 524,288 | EvolveMul | 4,437,453.000 | **4,459,117.125** | 4,674,149.875 | 32/32 |
| 524,288 | GMP (tuned) | 8,816,756.375 | 8,858,208.812 | 11,318,832.250 | 0/32 |
| 524,288 | s2n-bignum | 469,822,483.750 | 469,984,819.812 | 472,620,694.500 | 0/32 |
| 1,048,576 | EvolveMul | 13,438,022.750 | **13,471,164.000** | 13,510,514.125 | 32/32 |
| 1,048,576 | GMP (tuned) | 17,907,364.875 | 17,982,767.562 | 18,124,761.875 | 0/32 |
| 1,048,576 | s2n-bignum | 1,879,209,752.250 | 1,879,227,675.312 | 1,879,692,413.125 | 0/32 |

| Earlier input | SHA-256 |
| --- | --- |
| [262144-bit assembly](../../aarch64/mull/262144bits/opt/__0.opt.991397dfff0a9fcd.s) | `991397dfff0a9fcde453ebd773ff177eaaa12e5bd16cf93c702852d89bca38ae` |
| [524288-bit assembly](../../aarch64/mull/524288bits/opt/__0.opt.0b1e4bd75564f7b4.s) | `0b1e4bd75564f7b4c3a23f179c1e9386062ea38f54d035acc68654b383d386d5` |
| [1048576-bit assembly](../../aarch64/mull/1048576bits/opt/__0.opt.a3e034e7a720662e.s) | `a3e034e7a720662e90bcff602298f2168a8784b7102f0e2cb17c3d961f1fd1e0` |
