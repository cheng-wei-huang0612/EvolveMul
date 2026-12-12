# ARM64 benchmark comparison on Raspberry Pi 5

EvolveMul led **11 of 11** matched full-product widths, all six canonical SQIsign Fp2 tests and both 505-bit four-way tests against Lee's canonical adapter. On p25519 it now leads **4 of 4** operations against s2n after the multiply and square rematch. The integrated SQIsign branch led all nine keygen, sign and verify comparisons.

Each source checkout and measurement ran on Raspberry Pi 5 Model B, AArch64 Linux, Cortex-A76 at 2.4 GHz in performance mode. Main panels pinned CPU 1 and used unscaled user-mode hardware cycles. The integrated SQIsign run pinned CPU 2. Lower cycle counts are better. The original survey used EvolveMul commit `a0ac2325d183`.

## p25519 rematch against s2n on 2026-12-12

EvolveMul reversed both losses on canonical four-limb inputs and outputs. The retained kernels won **32 of 32 paired rounds each**. The two earlier wins for word multiplication and multiply-add carry forward. Replacing the two losses in the follow-up below brings that panel to **54 wins in 54 comparisons**.

| Operation | Previous EvolveMul | Retained EvolveMul | s2n vs retained | Fewer cycles vs s2n | Fewer cycles vs previous |
| --- | ---: | ---: | ---: | ---: | ---: |
| Multiply | 101.308 | [81.654, #9](gf/2p255m19/fp/modmul/opt/__9.opt.1ea72173a91fe9dc.s) | 95.013 | 14.1% | 19.4% |
| Square | 78.910 | [70.019, #5](gf/2p255m19/fp/modsqr/opt/__5.opt.aa83e41afb177643.s) | 74.707 | 6.3% | 11.3% |

The rematch used the retained `opt/` files directly. At measurement time the Cortex-A76 `top/` directories still selected multiply #6 and square #4. Those two controls lost all 32 rounds to their paired s2n baselines of 95.188 and 74.702 cycles.

<details>
<summary>Rematch checks, intermediate versions and experimental squares</summary>

Each pair alternated first position on Pi 5 CPU 1 at 2.4 GHz. Values are median user-mode PMU cycles per call over 32 rounds of 131,072 calls, cycling through the original 256 input sets. Each entry passed 2,097 GMP and buffer checks. Each EvolveMul multiply passed 269,646 additional reference, alias, guard and ABI cases, and each square passed 201,321. The Pi reported clear throttle flags before and after timing. [Pinned s2n sources](https://github.com/awslabs/s2n-bignum/tree/421518da1a826fff2e412254ae2be79ab61ac1cc/arm/curve25519)

The original 21-sample harness also ran twice in each order. Across those four runs, multiply #9 took 81.593–81.667 cycles against 94.971–95.010 for s2n. Square #5 took 70.012–70.034 against 74.972–75.243.

| Additional candidate | SHA-256 prefix | EvolveMul | Paired s2n | Rounds won |
| --- | --- | ---: | ---: | ---: |
| [Multiply #7](gf/2p255m19/fp/modmul/opt/__7.opt.72b065b334a17fd3.s) | `72b065b334a17fd3` | 88.936 | 95.044 | 32/32 |
| [Multiply #8](gf/2p255m19/fp/modmul/opt/__8.opt.12baff3b9b3c1db5.s) | `12baff3b9b3c1db5` | 83.159 | 95.021 | 32/32 |
| [Square #6, trial 87](gf/2p255m19/fp/modsqr/opt/__6.opt.5da45cd9e5bcb0c4.s) | `5da45cd9e5bcb0c4` | 66.128 | 74.697 | 32/32 |
| Experimental square, trial 89 | `9c1a2df57deee623` | 67.012 | 75.095 | 32/32 |

The win count excludes these additional trials. Both squares were experimental
at the time of the run. Trial 87 was later archived as square #6.

</details>

## Pi 5 follow-up on 2026-12-12

EvolveMul won **21 of 21** comparisons with four newly surveyed projects and **29 of 29** with Verified Garbage (VG). The following tables preserve the earlier run, when the s2n control was **2 wins and 2 losses**.

| Opponent | EvolveMul wins / scored comparisons | Workloads |
| --- | ---: | --- |
| urMQTT and Akio | 9 / 9 | Four p25519 operations each and one shared 256-bit full product |
| snarkrs | 8 / 8 | P224 and 381-bit Fp, 326- and 381-bit Fp2 |
| Zolt | 4 / 4 | P224 and p25519 Montgomery multiplication, including squaring via `mul(a,a)` |
| Verified Garbage | 29 / 29 | 11 full products, two ordinary p25519 operations and 16 Montgomery operations |
| s2n control | 2 / 4 | Ordinary p25519 arithmetic |

Each score counts an operation once per opponent, field and representation. Repeat runs, alternate adapters, rejected kernels and out-of-contract experiments add no wins. The two identical 256-bit products count once across both repositories.

The follow-up uses the working tree copied to the Pi. All 36 selected Cortex-A76 assembly files matched their local SHA-256 hashes. The original tables beginning at [Full-width unsigned products](#full-width-unsigned-products) use the earlier committed snapshot. All follow-up values are medians in unscaled user-mode cycles per call on CPU 1 at 2.4 GHz. The throttle flags were clear.

### Ordinary p25519 arithmetic

| Operation | EvolveMul | urMQTT native / canonical | Akio native / canonical | EvolveMul vs both |
| --- | ---: | ---: | ---: | --- |
| Multiply | 101.660 | 151.085 / 152.586 | 152.320 / 158.287 | Win |
| Square | 78.770 | 107.743 / 108.771 | 107.707 / 114.214 | Win |
| Multiply-add | 103.480 | 151.085 / 162.375 | 152.009 / 183.172 | Win |
| Multiply by 121665 | 29.738 | 34.603 / 37.823 | 34.671 / 44.612 | Win |

Each row passed 2,097 GMP, guard and input-preservation checks and used 21 × 131,072 calls over 256 input sets. Both opponents return native residues below 2^256. The canonical column includes the project's own encoding to [0,p). Their multiply-add composes multiply and add in one Rust adapter. Their fixed-constant paths face EvolveMul's general word multiply with the same constant. Closing EvolveMul medians in table order were 101.608, 78.849, 103.441 and 29.741.

<details>
<summary>Controls, X25519 and the shared 256-bit product</summary>

| Separate control run | EvolveMul | Opponent | EvolveMul outcome |
| --- | ---: | ---: | --- |
| s2n multiply | 101.576 | 95.215 | Loss |
| s2n square | 78.889 | 74.993 | Loss |
| s2n multiply by arbitrary u64 | 29.733 | 39.568 | Win |
| s2n multiply-add | 103.436 | 105.387 | Win |
| Verified Garbage canonical multiply | 101.685 | 150.957 | Win |
| Verified Garbage canonical square | 78.951 | 107.263 | Win |

Reversing the run order confirmed all eight urMQTT and Akio wins and both s2n losses. In the reverse run, EvolveMul and s2n took 101.576 vs 95.244 cycles for multiply and 78.801 vs 74.809 for square.

For X25519, urMQTT took 338,173.164 cycles and Akio took 340,449.680. Both passed the RFC 7748 vector and 64 independent GMP ladder cases before 21 × 128 calls. The s2n repeat took 111,529.695 cycles. EvolveMul supplies individual field operations, so the ladder times are reference data only.

The complete 256 × 256 → 512 product took **55.605** cycles for EvolveMul and **112.001** for each opponent. Akio's `mul_rows!` and urMQTT's multiplication prefix before the fold compiled to identical 296-byte functions with matching register bindings. They count as one opponent for this operation. Both passed 263 checks before 21 × 100,000 calls. The closing EvolveMul repeat was 55.678.

</details>

### P224 Montgomery arithmetic against Verified Garbage

| Operation | EvolveMul | VG full adapter | VG prepared | Adapter alone | VG adjusted estimate |
| --- | ---: | ---: | ---: | ---: | ---: |
| Multiply | 69.853 | 237.975 | 237.252 | 11.239 | 232.737 |
| Square | 54.348 | 237.800 | 237.227 | 11.001 | 232.800 |

The prepared measurement places inputs and the modulus in the private workspace before timing. The estimate subtracts the adapter-only median from the full median and adds back the 6.001-cycle empty call. The separate VG addition-chain square took 254.766 cycles. Each path passed 70,984 multiplication or 66,815 squaring cases, including alias, buffer and ABI checks. Timing rotated candidate order over 31 × 200,000 calls. EvolveMul assembly SHA-256 prefixes were `c510ce7a6d8d7825` and `1f85afcbe629ed26`.

### Montgomery kernels with matched moduli

Each cell gives **multiply / square**. Inputs and outputs are canonical, with the same little-endian limbs and radix in each row. EvolveMul led every qualified comparison. The VG column uses its generic `vg_mont_mul_words` and preallocated scratch. Its dedicated P224 measurements above used a different input layout and call count.

| Field | EvolveMul | snarkrs | Zolt | VG scalar CIOS |
| --- | ---: | ---: | ---: | ---: |
| P224 | 69.755 / 50.646 | 236.502 / 236.502 | 237.003 / 237.003 | 273.795 / 272.689 |
| 2^255 − 19 | 152.963 / 110.289 | 236.002 / 236.719 † | 237.003 / 237.379 | 274.344 / 274.613 |
| 633 × 2^308 − 1 | 106.112 / 81.581 | — | — | 411.223 / 410.934 |
| 117 × 2^374 − 1 | 144.155 / 90.733 | 534.987 / 532.868 | — | 576.624 / 576.932 |
| 593 × 2^474 − 1 | 228.079 / 133.485 | — | — | 987.505 / 987.348 |
| 77 × 2^566 − 1 | 298.095 / 181.352 | — | — | 1,240.565 / 1,235.756 |
| 317 × 2^628 − 1 | 346.739 / 217.047 | — | — | 1,517.253 / 1,510.486 |
| 41 × 2^758 − 1 | 471.121 / 290.054 | — | — | 2,157.588 / 2,149.543 |
| Fp2, 3 × 2^324 − 1 | 256.078 / 231.956 | 1,616.652 / 1,080.957 | — | — |
| Fp2, 117 × 2^374 − 1 | 431.987 / 287.737 | 1,616.131 / 1,081.905 | — | — |

The harness rotated candidate order over 31 × 65,536 calls on 256 input sets. Each accepted path passed 4,196 GMP checks with guards and input preservation. The radix is 2^(64n) for n limbs per coefficient. The two Fp2 rows use six limbs per coefficient and i² = −1. The 381-bit modulus is EvolveMul's 117 × 2^374 − 1. The snarkrs adapter supplies the listed modulus and inverse to its original AArch64 arithmetic and reuses its Fp2 formulas.

- † The p25519 high limb equals 2^63 − 1. The [snarkrs bound](https://github.com/zemse/snarkrs/blob/b32921562704892013406abf6d07bcf39946e492/crates/field/src/bls12_381/raw.rs#L14-L17) requires a strictly smaller value. These two experimental timings passed the corpus and are excluded from the score.
- Zolt's dedicated square failed 30 of 4,196 P224 calls and 50 of 4,196 p25519 calls. The boundary cases repeat ten times for squares. At P224 input p−2 the result was short by 2^192. At p25519 input p−1 it was short by 2^128. The table uses the validated `mul(a,a)` path. snarkrs and VG also use multiplication for base-field squares.
- The 326-bit Fp2 row uses the original survey's `ulazy2p_ucano` kernels on canonical inputs. The `ucano_ucano` multiply measured 288.327 for EvolveMul and 1,616.392 for snarkrs.
- P224 square repeated at 50.695 in the generic panel and 54.292 in the prepared-workspace panel. Each comparison uses the EvolveMul baseline from its own panel.

<details>
<summary>Full products against Verified Garbage, all 11 widths</summary>

| Bits | EvolveMul | VG row accumulator | VG cycles / EvolveMul cycles |
| ---: | ---: | ---: | ---: |
| 256 | 55.671 | 113.491 | 2.04× |
| 512 | 199.999 | 453.355 | 2.27× |
| 768 | 298.866 | 1,055.994 | 3.53× |
| 1024 | 613.124 | 1,824.851 | 2.98× |
| 2048 | 1,823.572 | 7,233.359 | 3.97× |
| 4096 | 4,358.566 | 28,880.350 | 6.63× |
| 8192 | 11,836.833 | 115,315.095 | 9.74× |
| 16384 | 35,383.764 | 460,402.109 | 13.01× |
| 32768 | 103,986.239 | 1,839,119.122 | 17.69× |
| 65536 | 225,914.891 | 7,349,260.498 | 32.53× |
| 131072 | 490,373.387 | 29,380,376.863 | 59.91× |

Each candidate passed 263 independent complete-product checks. The harness took 21 samples with 100,000 calls through 1024 bits, 10,000 at 2048–8192, 1,000 at 16384–65536 and 256 at 131072. The VG adapter clears the accumulator and copies all output limbs. These are isolated helper measurements. The larger widths exercise the row loop with benchmark-sized buffers.

</details>

<details>
<summary>Follow-up sources and build settings</summary>

The Pi had about 36 GiB free before cloning and 35 GiB at the last check. GCC 14.2 and rustc 1.98.1 targeted Cortex-A76 at optimization level 3. The s2n control reused the original Pi checkout at `421518da1a82`.

| Pi 5 checkout | Measured code |
| --- | --- |
| [urMQTT 73443df79a9d](https://github.com/zeljan-alduk/urMQTT/blob/73443df79a9df1c7efe7c2f03babf2d5a1657390/crates/x25519/src/arm.rs) | Rust AArch64 field operations, pre-fold product and X25519 |
| [Akio ba25c1f70036](https://github.com/lesismal/akio/blob/ba25c1f700361f3d530c5161a063e53db32876ea/crates/akio-crypto/src/curve25519/hw_aarch64.rs) | Rust AArch64 field operations, shared EC product and X25519 |
| [snarkrs b32921562704](https://github.com/zemse/snarkrs/blob/b32921562704892013406abf6d07bcf39946e492/crates/field/src/bls12_381/raw/aarch64.rs) | Four- and six-limb Montgomery kernels and [Fp2 formulas](https://github.com/zemse/snarkrs/blob/b32921562704892013406abf6d07bcf39946e492/crates/field/src/bls12_381/raw.rs#L459-L479) |
| [Zolt d93a1f65509a](https://github.com/MatteoMer/zolt/blob/d93a1f65509a1eccf00d830cf2e9591d4be2b53e/packages/zolt-arith/src/field/mod.zig#L187-L610) | Literal AArch64 instruction blocks extracted from Zig, with AAPCS64 adapters and a timed conditional subtraction |
| [Verified Garbage f9b449a2d7d0](https://github.com/pyca/verified-garbage/tree/f9b449a2d7d0700fe3b1ad1f447b2a8054d343b9/crates/verified-garbage-asm-aarch64/src/internal) | Emitted P224, p25519, RSA row and generic Montgomery leaves with adapters for their private ABIs |

</details>

## Full-width unsigned products

The harness verified 263 complete 2n-limb products per candidate against an independent C reference, with random inputs, full-width edge cases, output guards and input-preservation checks. Median cycles use 21 samples. Calls per sample are 100,000 through 2048 bits, 2,048 at 4096, 1,024 at 8192, 1,000 at 16384–65536 and 256 at 131072. The 65536 and 131072 standard controls warm up with 1,024 calls.

| Bits | EvolveMul | Tuned GMP | GMP sec | s2n | FLINT | Fastest external (cycles) | EvolveMul outcome |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 256 | 55.677 | 112.542 | 112.882 | 61.444 | 112.251 | s2n 61.444 | Win, 9.4% fewer |
| 512 | 199.979 | 458.853 | 451.047 | 221.420 | 448.003 | s2n 221.420 | Win, 9.7% fewer |
| 768 | 299.032 | 894.793 | 1,023.078 | 1,018.632 | 1,023.930 | SIKE mixed 671.967 | Win, 55.5% fewer |
| 1024 | 613.151 | 1,500.954 | 1,794.102 | 727.816 | 1,505.779 | s2n 727.816 | Win, 15.8% fewer |
| 2048 | 1,823.040 | 4,694.079 | 7,168.087 | 2,379.646 | 4,700.556 | s2n 2,379.646 | Win, 23.4% fewer |
| 4096 | 5,099.060 | 14,034.831 | 28,675.253 | 28,680.827 | 14,408.986 | wolfSSL SP 13,985.547 | Win, 63.5% fewer |
| 8192 | 14,829.664 | 40,944.866 | 114,693.712 | 114,846.728 | 43,824.742 | Tuned GMP 40,944.866 | Win, 63.8% fewer |
| 16384 | 49,492.277 | 106,832.387 | 458,786.208 | 459,576.652 | 132,381.024 | BigBits 99,485.486 | Win, 50.3% fewer |
| 32768 | 104,056.442 | 272,543.715 | 1,835,317.205 | 1,837,458.404 | 291,818.643 | BigBits 214,534.478 | Win, 51.5% fewer |
| 65536 | 226,100.376 | 731,813.018 | 7,341,710.673 | 7,346,399.830 | 596,525.036 | BigBits 465,547.191 | Win, 51.4% fewer |
| 131072 | 490,038.504 | 1,899,411.934 | 29,366,153.246 | 29,375,051.457 | 1,252,564.336 | BigBits 1,062,005.336 | Win, 53.9% fewer |

The fastest external column uses qualified entries that accept the same little-endian limb input and produce its complete product. The Verified Garbage section gives its paired baseline measurements. Each wrapper includes the conversions listed below. GMP 6.3.0 `mpn_mul_n` uses the existing Cortex-A76 tuned archive, GMP sec uses `mpn_sec_mul` with preallocated scratch and FLINT 3.6.0 uses `flint_mpn_mul_n` with one thread.

<details>
<summary>ARM64 kernels, internal dispatchers and library APIs</summary>

| Bits | fp256 | SIKE ARM64 | SIKE mixed | Beman basecase | Beman dispatcher | libgtc | wolfSSL SP | FullInt native BE | FullInt LE bridge | FullInt dispatcher | Mbed TLS core | Constantine | Omelet NTT |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 256 | 112.001 | — | — | 112.182 | 144.934 | 112.670 | 112.001 | 112.518 | 113.007 | 216.194 | 116.620 | 112.001 | 1,712.665 |
| 512 | — | 395.824 | 351.929 | 450.011 | 493.654 | 451.085 | 448.002 | 451.450 | 454.473 | 574.958 | 450.813 | 448.002 | 3,464.923 |
| 768 | — | 875.673 | 671.967 | 1,017.032 | 1,065.196 | 1,023.295 | — | 1,033.125 | 1,044.626 | 1,112.385 | 1,021.591 | — | 8,405.562 |
| 1024 | — | — | Rejected | 1,792.126 | 1,857.449 | 1,797.144 | 1,440.561 | 1,813.027 | 1,859.985 | 1,741.313 | 1,814.066 | — | 8,413.346 |
| 2048 | — | — | — | 7,189.341 | 7,294.942 | 6,152.293 | 4,531.135 | 7,261.083 | 7,351.027 | 5,010.922 | 7,199.477 | — | 20,292.595 |
| 4096 | — | — | — | 28,753.115 | 28,940.835 | 16,546.958 | 13,985.547 | 29,075.483 | 29,549.921 | 14,859.093 | 28,781.584 | — | 43,790.918 |
| 8192 | — | — | — | — | 89,496.774 | 45,129.779 | — | — | — | 42,655.853 | 115,074.485 | — | 95,118.904 |
| 16384 | — | — | — | — | 272,060.058 | 127,240.296 | — | — | — | 114,184.173 | 459,918.734 | — | 202,999.392 |
| 32768 | — | — | — | — | 665,455.955 | 331,462.628 | — | — | — | 291,510.672 | 1,837,837.155 | — | Rejected |
| 65536 | — | — | — | — | 2,000,518.359 | 842,156.390 | — | — | — | 597,300.075 | 7,347,170.730 | — | Rejected |
| 131072 | — | — | — | — | 4,803,363.457 | 2,240,478.648 | — | — | — | 1,260,631.719 | 29,375,606.016 | — | Rejected |

- fp256 uses `ll_u256_mul` from the upstream AArch64 perlasm generator. SIKE A64 uses `mul503_asm` and `mul751_asm`. SIKE mixed uses `mp_mul` from the matching prime variant.
- SIKE mixed 1024 failed the full-width oracle at the first random input. Its 1024-bit storage variant adds 512-bit half-operands into 512-bit temporaries, so the full-width contract lacks room for the sum carry.
- Beman basecase uses `beman_big_int_multiply_long_runtime` with both lengths supplied. Beman dispatcher uses `multiply_runtime_any` with typed limb copies and its ordinary scratch allocation. Its default FFT gate rejects every measured full-width operand size.
- libgtc uses `r2gtc_mul_n` with the default AArch64 thresholds and the same tuned GMP 6.3.0 archive as the comparison baseline.
- WolfSSL uses the ARM64 SP RSA and ECC helpers with the 1024-bit SAKKE and 4096-bit code enabled.
- FullInt native BE calls `Fullint64MultWIN`. It places the same numeric input bank in most-significant-word-first layout before timing and validates against a reordered oracle. Its LE bridge includes per-call input/output word-order conversion. Its C++ dispatcher includes construction of two input objects and output conversion through its public word API. The detected Cortex-A76 profile selects its NTT for balanced full-width operands at 65536 and 131072 bits.
- Mbed TLS uses `mbedtls_mpi_core_mul` with AArch64 UMULH assembly present in the compiled object.

Constantine prod uses the upstream ARM64 path compiled with Nim 2.2.14, clang 19 and Cortex-A76 flags. Omelet uses its integer NEON NTT with the transform reduced to the tested width. Its 768-bit input uses a transform sized for up to 1024-bit operands. A dash marks a width outside a tested entry's scope.

### OmeletWithoutEgg upper-width validation

The 32768-, 65536- and 131072-bit products were rejected on the Pi 5. For each width, the benchmark's original 2× operand storage and the unmodified upstream default of 4,194,304 storage bits (131,072 32-bit limbs) aborted at the final `carry == 0` assertion in `recover_by_crt`. A 4× storage trial also failed at each width with the arithmetic unchanged.

The unmodified default repeated the carry failure at all three widths with GCC 14.2.0 under the project's `-Ofast -march=native` options and the shared full-product oracle. The same build passed the project's standalone `test.c`, which compares 100 seeded 65536-bit products against GMP. The eight accepted benchmark widths still represent the configurations and test cases reported in the comparison table.

[OmeletWithoutEgg source at `f0e8bf75a826`](https://github.com/OmeletWithoutEgg/big-integer-mul/tree/f0e8bf75a8268e1e59e694e8fa10f3b13682c2f8)

| Bits | BigBits | PocketBignum | Go | Botan | Crypto++ | OpenSSL | BoringSSL | AWS-LC |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 256 | 140.072 | 168.599 | 602.413 | 112.219 | 6,026.953 | 964.102 | 203.808 | 197.892 |
| 512 | 479.549 | 510.443 | 944.461 | 458.262 | 11,048.675 | 1,994.167 | 542.852 | 538.101 |
| 768 | 1,047.628 | 1,073.153 | 1,504.790 | 1,036.396 | 17,141.550 | 3,268.282 | 1,118.449 | 1,109.074 |
| 1024 | 1,850.489 | 1,861.544 | 2,296.760 | 1,819.674 | 21,857.256 | 4,697.151 | 1,917.752 | 1,785.497 |
| 2048 | 7,308.312 | 5,931.112 | 7,700.761 | 6,303.044 | 44,737.293 | 11,377.730 | 7,354.989 | 5,627.862 |
| 4096 | 23,097.340 | 17,713.000 | 22,819.253 | 20,470.729 | 94,761.647 | 28,875.901 | 29,012.851 | 17,596.660 |
| 8192 | 70,475.529 | 57,096.285 | 68,491.407 | 64,702.916 | 207,533.644 | 76,614.746 | 115,414.726 | 54,253.364 |
| 16384 | 99,485.486 | 146,624.181 | 206,137.889 | 200,757.559 | 471,057.655 | 210,540.039 | 460,622.313 | 166,227.864 |
| 32768 | 214,534.478 | 440,670.823 | 620,773.458 | 615,810.782 | 1,116,308.424 | 593,234.415 | 1,839,734.640 | 506,092.569 |
| 65536 | 465,547.191 | 1,119,553.828 | 1,868,769.450 | 1,875,446.809 | 2,752,396.761 | 1,703,737.475 | 7,349,854.470 | 1,533,298.092 |
| 131072 | 1,062,005.336 | 3,280,900.238 | 5,619,913.816 | 5,677,199.387 | 7,068,673.203 | 4,959,049.230 | 29,382,469.070 | 4,631,948.699 |

BigBits uses Rust 1.98.1 mul_dyn with a single Rayon thread. Go 1.24.4 uses math/big with one Go worker, including its C ABI and result copy. PocketBignum uses the public limb views and pbz_mul, including output copy. Botan uses bigint_mul with preallocated workspace. Crypto++ uses its Integer API with byte conversions. The BN_mul rows include little-endian byte import and export.

s2n selected symbols by width. 256 bignum_mul_4_8, 512 bignum_mul_8_16, 768 bignum_mul, 1024 bignum_kmul_16_32, 2048 bignum_kmul_32_64, 4096 bignum_mul, 8192 bignum_mul, 16384 bignum_mul, 32768 bignum_mul, 65536 bignum_mul, 131072 bignum_mul.

</details>

## p25519

This table records the original committed snapshot. The [rematch](#p25519-rematch-against-s2n-on-2026-12-12) supersedes its multiply and square results.

| Operation | EvolveMul | s2n-bignum | EvolveMul outcome |
| --- | ---: | ---: | ---: |
| Multiply | 102.362 | 95.236 | Loss, 7.5% more |
| Square | 79.030 | 74.755 | Loss, 5.7% more |
| Multiply by u64 | 30.128 | 39.518 | Win, 23.8% fewer |
| Multiply-add | 103.388 | 105.428 | Win, 1.9% fewer |

<details>
<summary>Field kernels and X25519</summary>

### Prime field 2^255−19

Median user-mode hardware cycles per call on Pi 5 Cortex-A76 CPU 1.
GCC 14.2 and Cortex-A76 flags for C, C++ and assembly, Go 1.24.4 for CIRCL.
Each field row passed 2,097 independent GMP and buffer-preservation checks.
Timing used 21 samples of 131,072 calls, cycling through 256 deterministic pairs.
The panel began and ended at throttled=0x0.
Native inputs were prepared outside timing. A native/canonical pair gives the raw result time
and the time with output reduction or serialization to four canonical 64-bit limbs.

| Implementation | Input representation | Mul | Sqr | Mul by u64 | Multiply-add |
| --- | --- | ---: | ---: | ---: | ---: |
| EvolveMul ([a0ac2325d183](https://github.com/cheng-wei-huang0612/EvolveMul/commit/a0ac2325d1831ca7d7e19ddf3cc0d2f7a3d5faa3)) | 4×64 canonical | 102.362 | 79.030 | 30.128 | 103.388 |
| s2n-bignum ([421518da1a82](https://github.com/awslabs/s2n-bignum/commit/421518da1a826fff2e412254ae2be79ab61ac1cc)) | 4×64 canonical | 95.236 | 74.755 | 39.518 | 105.428 |
| s2n-bignum _alt | 4×64 canonical | 151.220 | 107.042 | same kernel | 155.931 |
| wolfSSL ([60f0bb56bddc](https://github.com/wolfSSL/wolfssl/commit/60f0bb56bddc94a2c05227d6f28782c2cd9bf1c5)) | 4×64 | 156.118 / 158.623 | 114.747 / 112.596 | — | — |
| Fiat-Crypto Solinas ([671992864ebb](https://github.com/mit-plv/fiat-crypto/commit/671992864ebbda0be35224c69e03673c89092522)) | 4×64 | 153.944 / 195.726 | 109.316 / 142.547 | — | — |
| OpenSSL ([286ddeaac037](https://github.com/openssl/openssl/commit/286ddeaac037533bbdce65b3c689e3f7ffebf0f6)) | 5×51 | 188.837 / 252.675 | 120.457 / 181.006 | — | — |
| BoringSSL Fiat ([df4897da95e3](https://github.com/google/boringssl/commit/df4897da95e3951167c49fc6969b263fe42baad0)) | 5×51 | 189.479 / 263.546 | 118.109 / 191.095 | — | — |
| libsodium ([033a7a207593](https://github.com/jedisct1/libsodium/commit/033a7a20759397c80f481493292bbde9c9ee68ac)) | 5×51 | 189.457 / 290.056 | 117.188 / 216.795 | — | — |
| HACL* ([f557259007db](https://github.com/hacl-star/hacl-star/commit/f557259007db9933442dde10aa995c1b00bd3446)) | 5×51 | 187.772 / 223.792 | 116.273 / 150.249 | — | — |
| CIRCL ([31be93db4772](https://github.com/cloudflare/circl/commit/31be93db4772d9482a06c44eb2ed134fdacd2a2b)) | 4×64 bytes | 147.371 / 161.009 | 101.025 / 116.528 | — | — |
| lib25519 [20260614](https://lib25519.cr.yp.to/download.html) intmul | 4×64 | 151.271 / 163.692 | 108.115 / 120.455 | — | — |
| lib25519 [20260614](https://lib25519.cr.yp.to/download.html) redmul | 4×64 | 161.122 / 173.922 | 118.870 / 133.437 | — | — |
| nkKolja ([b8a5050f9cc5](https://github.com/nkKolja/Finite-field-arithmetic/commit/b8a5050f9cc5227ffc8023ed6bbb007e10de844f)) | 4×64 Montgomery | 156.112 | 155.371 via mul | — | — |

On the canonical 4×64 workload, EvolveMul took 7.5% more cycles than the faster s2n multiply
and 5.7% more cycles than its square. EvolveMul used 23.8% fewer cycles for multiplication
by a word and 1.9% fewer than s2n's two-call multiply-plus-add.
The closing EvolveMul repeat was 102.217 / 79.194 / 30.122 / 103.419 cycles.
The nkKolja ELF build only translates semicolon comment lines. Its native Montgomery
results use R=2^256 with input encoding prepared outside timing.
The CIRCL arithmetic files used an isolated module to compile with the installed Go 1.24.
Its runner uses the same operand seed, call count and PMU protocol.

### X25519 byte-level ladder

Median user-mode hardware cycles per shared-secret computation.
Each entry passed the RFC 7748 test vector and 64 independent GMP-ladder checks.
Timing used 21 samples of 128 calls on the same Pi 5 core.

| Implementation | Cycles/call |
| --- | ---: |
| s2n-bignum ([421518da1a82](https://github.com/awslabs/s2n-bignum/commit/421518da1a826fff2e412254ae2be79ab61ac1cc)) | 111,528.672 |
| s2n-bignum _alt | 303,865.547 |
| Emill ARM64 ([59b13b2f7dc6](https://github.com/Emill/X25519-AArch64/commit/59b13b2f7dc615eccc1f14d14ef05662d9ab0fdd)) | 125,991.727 |
| lib25519 [20260614](https://lib25519.cr.yp.to/download.html) intmul | 330,265.203 |
| lib25519 [20260614](https://lib25519.cr.yp.to/download.html) redmul | 352,697.281 |
| OpenSSL ([286ddeaac037](https://github.com/openssl/openssl/commit/286ddeaac037533bbdce65b3c689e3f7ffebf0f6)) 5×51 | 391,226.867 |
| BoringSSL Fiat ([df4897da95e3](https://github.com/google/boringssl/commit/df4897da95e3951167c49fc6969b263fe42baad0)) 5×51 | 375,940.703 |
| libsodium ([033a7a207593](https://github.com/jedisct1/libsodium/commit/033a7a20759397c80f481493292bbde9c9ee68ac)) ref10 | 372,153.469 |
| HACL* ([f557259007db](https://github.com/hacl-star/hacl-star/commit/f557259007db9933442dde10aa995c1b00bd3446)) 5×51 | 372,034.820 |

lib25519 was built from the Pi 5 Git clone of Debian Salsa's upstream import
[9bc8eaa3917c](https://salsa.debian.org/debian/lib25519/-/tree/upstream/0_20260614).
The selected source directories match the official archive. Its SHA-256 is
208f883405ac0c2f503c3f7d07f0e525d0b3b6f7a883ebf53d936a82840652a9.
The unpacked archive also matches the
[Nixpkgs fetchzip checksum](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/li/lib25519/package.nix).

AWS-LC ([0d745adb1d89](https://github.com/aws/aws-lc/commit/0d745adb1d897370f6ea5cf557fc9383da88a2be)) enables these s2n AArch64 byte-level entries in its build.
Both vendored X25519 assembly variants produced byte-identical machine code on Pi 5
with the same Cortex-A76 assembler settings, so the s2n measurements cover the kernels.

</details>

## SQIsign Fp2

EvolveMul used 65.2%–73.8% fewer cycles for canonical Fp2 multiplication and 56.7%–68.3% fewer for squaring against official ARM64. At 505 bits it used 72.0% fewer cycles for one batch multiplication and 64.2% fewer for four squares with the same caller layout and canonical output. Lee's adapted timing includes the layout and Montgomery radix conversions. The native kernel table also shows Lee's times with prepacked operands.

<details>
<summary>Single and four-way kernels, related primes and integrated APIs</summary>

### SQIsign fields

The benchmark pinned Cortex-A76 CPU 1 at the performance governor's 2.4 GHz setting
and used unscaled user-mode PMU cycles. The C harness was built with GCC 14.2.0
using `-O3 -mcpu=cortex-a76`. The SQIsign generated C reference used its CMake
release optimization and `-mcpu=cortex-a76`.
Each median used 31 × 32,768 independent calls drawn from 32 deterministic input pairs.
Each arm passed 2,116 GMP-oracle cases, including boundary coefficients and output guards.
Benchmarks used canonical Montgomery input representatives in [0,p). Code revisions were
EvolveMul a0ac2325d183, SQIsign f417ebd4c2c3, s2n-bignum 421518da1a82,
blst 4135abfbe72c, and Lee's SQIsign vectorization 4585fdee3332.
Both panels reported no throttling before and after the run.

For like-for-like canonical outputs, the SQIsign ARM64 adapter applies one conditional
subtraction per coefficient. The C reference uses its native unsaturated Montgomery
representation with equivalent values prepared before timing. The s2n row composes its
parameterized Fp Montgomery multiply with Fp2 formulas. The blst row uses the internal
parameterized ARM64 functions with the 326-bit modulus and n0=1. Its measured output
was canonical on all checks. The three liboqs ARM64 assembly files and their common
assembly preamble are byte-identical to the pinned SQIsign files.

### Single Fp2 Montgomery arithmetic

Median cycles per operation.

| Bits and op | EvolveMul canonical | EvolveMul lazy | SQIsign ARM64 native | SQIsign ARM64 canonical | SQIsign C native | s2n Fp2 composition | blst canonical |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 326 mul | 254.409 | 223.405 | 929.270 | 969.828 | 969.708 | 1881.043 | 1342.811 |
| 326 sqr | 233.508 | 219.005 | 613.508 | 638.065 | 650.200 | 1245.086 | 1040.788 |
| 505 mul | 571.039 | 477.163 | 1593.841 | 1642.119 | 2032.151 | 3150.210 | — |
| 505 sqr | 463.899 | 451.097 | 1034.846 | 1072.464 | 1344.766 | 2088.697 | — |
| 669 mul | 954.218 | 838.017 | 2891.997 | 2954.167 | 2987.365 | 5670.700 | — |
| 669 sqr | 614.662 | 581.218 | 1888.003 | 1939.869 | 1977.697 | 3778.787 | — |

### Single Fp Montgomery arithmetic

Median cycles per operation. The s2n square uses generic multiplication with equal
operands. EvolveMul's standalone Fp routines in these fields use ordinary residues.

| Bits and op | SQIsign ARM64 native | SQIsign ARM64 canonical | SQIsign C native | s2n |
| --- | ---: | ---: | ---: | ---: |
| 326 mul | 305.005 | 308.734 | 307.936 | 581.178 |
| 326 sqr | 304.754 | 308.365 | 202.754 | 579.866 |
| 505 mul | 516.506 | 520.985 | 646.546 | 993.511 |
| 505 sqr | 517.005 | 519.456 | 396.755 | 993.515 |
| 669 mul | 939.219 | 960.013 | 943.669 | 1823.710 |
| 669 sqr | 939.965 | 960.007 | 563.889 | 1823.274 |

### 505-bit Fp2 batch of four

Median cycles per batch. Divide by four for cycles per product or square. EvolveMul
uses its batch4 multiplication and four calls to its selected single square.
The native Lee row consumes a prepacked structure of four SIMD lanes with 19
radix-2^27 limbs per coefficient. Its adapted row includes packing, the Montgomery
radix change and unpacking to canonical 8×64 outputs. The adapted row measures this
comparison wrapper's conversion cost.

| Operation | EvolveMul | Four SQIsign native | Four SQIsign canonical | Four s2n compositions | Lee native SoA | Lee adapted canonical |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| mul | 2219.093 | 6361.032 | 6572.747 | 12617.792 | 3478.922 | 7917.769 |
| sqr | 1862.440 | 4063.577 | 4261.176 | 8354.746 | 2143.468 | 5206.368 |

### Portable Rust for the three SQIsign fields

SQIsign Rust babd69f5efbd used its default portable backend built natively
with rustc 1.98.1. Both Rust and the generated C field reference consume equivalent values in
the same unsaturated Montgomery radix. Each arm passed the common oracle checks.
Cells list multiplication / squaring, in median cycles per operation.

| Field size | Tower | SQIsign generated C | SQIsign Rust |
| --- | ---: | ---: | ---: |
| 326 | Fp | 307.896 / 202.754 | 292.576 / 194.003 |
| 326 | Fp2 | 969.889 / 650.674 | 931.192 / 618.422 |
| 505 | Fp | 646.485 / 396.754 | 645.257 / 404.054 |
| 505 | Fp2 | 2032.058 / 1345.367 | 2032.964 / 1343.152 |
| 669 | Fp | 943.815 / 563.938 | 905.006 / 534.165 |
| 669 | Fp2 | 2986.865 / 1973.582 | 2845.963 / 1883.701 |

### mcl, blst, and JEDI Montgomery field arithmetic

mcl 55f79534bbf6 uses LLVM-generated native arithmetic and initializes each modulus
through its public field API. JEDI c4bf151b8d2b uses its native BLS12-381
field methods. blst uses its parameterized six-limb ARM64 routines. Each
prime is benchmarked with the common corpus and units. Cells give median cycles per
multiplication / squaring. The 381-bit field is the BLS12-381 base field.

| Field size | Tower | mcl | blst | JEDI | s2n |
| --- | ---: | ---: | ---: | ---: | ---: |
| 326 | Fp | 521.318 / 520.851 | 518.006 / 416.303 | — | 581.431 / 579.927 |
| 326 | Fp2 | 1341.679 / 1040.926 | 1342.925 / 1040.605 | — | 1881.960 / 1245.861 |
| 381 | Fp | 522.008 / 519.006 | 519.005 / 416.413 | 542.320 / 435.447 | 581.431 / 579.909 |
| 381 | Fp2 | 1341.004 / 1039.810 | 1342.975 / 1041.513 | 1690.183 / 1125.268 | 1881.598 / 1245.810 |

### gnark-crypto BLS12-381

gnark-crypto v0.19.0 (`0ba437ac1a06`) was built with the Pi's installed Go 1.24.4.
The cloned HEAD `b9ff043` declares Go 1.27.4. The measured revision exposes ARM64
assembly through the normal Go field methods. The Go harness uses the same 32-pair
input seed, 2,116 checked cases with a Go big.Int oracle, 31 × 32,768 independent
calls and pinned user PMU. The values include the native Go call form.

| Operation | Go-native median cycles |
| --- | ---: |
| fp mul | 522.029 |
| fp sqr | 522.064 |
| fp2 mul | 1671.852 |
| fp2 sqr | 1136.680 |

### PQCrypto-SIDH native fields

PQCrypto-SIDH 98a028a47331 uses its native ARM64 source for the exact primes from its
repository. Each workload passed 2,116 oracle cases. Timing uses 31 × 8,192 calls.
The native row retains the project's input/output contract. The canonical adapter
adds a single conditional subtraction per coefficient. s2n uses the same prime in
each row. Cells give median cycles per multiplication / squaring.

| Field size | Tower | Native | Canonical adapter | s2n |
| --- | ---: | ---: | ---: | ---: |
| 434 | Fp | 456.728 / 456.078 | 471.837 / 469.697 | 778.050 / 777.967 |
| 434 | Fp2 | 1193.975 / 910.894 | 1236.265 / 955.375 | 2482.633 / 1652.640 |
| 503 | Fp | 505.045 / 504.934 | 533.152 / 532.087 | 993.359 / 993.592 |
| 503 | Fp2 | 1352.255 / 1029.455 | 1405.897 / 1081.085 | 3150.396 / 2088.239 |
| 610 | Fp | 866.192 / 867.193 | 904.242 / 904.525 | 1513.961 / 1514.281 |
| 610 | Fp2 | 2312.055 / 1768.117 | 2375.976 / 1829.174 | 4730.557 / 3145.703 |
| 751 | Fp | 1161.889 / 1161.357 | 1207.265 / 1208.038 | 2149.443 / 2147.222 |
| 751 | Fp2 | 3068.275 / 2375.940 | 3134.072 / 2441.252 | 6674.758 / 4436.049 |

### MIKE native fields

MIKE 6057473e4601 uses its native ARM64 source for the exact primes from its
repository. Each workload passed 2,116 oracle cases. Timing uses 31 × 8,192 calls.
The native row retains the project's input/output contract. The canonical adapter
adds a single conditional subtraction per coefficient. s2n uses the same prime in
each row. The MIKE 381-bit prime differs from BLS12-381. Cells give median cycles per multiplication / squaring.

| Field size | Tower | Native | Canonical adapter | s2n |
| --- | ---: | ---: | ---: | ---: |
| 318 | Fp | 222.517 / 223.178 | 235.129 / 233.915 | 414.454 / 414.380 |
| 318 | Fp2 | 681.125 / 445.906 | 720.562 / 479.589 | 1383.142 / 916.506 |
| 381 | Fp | 309.015 / 307.761 | 317.808 / 317.781 | 580.896 / 579.906 |
| 381 | Fp2 | 932.637 / 615.012 | 974.523 / 648.514 | 1881.039 / 1246.342 |
| 484 | Fp | 519.347 / 518.519 | 541.144 / 540.929 | 993.071 / 993.477 |
| 484 | Fp2 | 1578.708 / 1036.138 | 1626.514 / 1086.837 | 3151.183 / 2090.203 |
| 573 | Fp | 646.482 / 645.191 | 673.636 / 674.109 | 1242.632 / 1242.242 |
| 573 | Fp2 | 1970.563 / 1294.436 | 2030.714 / 1350.361 | 3904.975 / 2601.041 |
| 637 | Fp | 785.270 / 786.018 | 814.553 / 814.689 | 1514.354 / 1513.869 |
| 637 | Fp2 | 2399.143 / 1579.910 | 2453.301 / 1634.342 | 4730.035 / 3146.139 |
| 764 | Fp | 1109.365 / 1111.273 | 1151.997 / 1150.674 | 2150.524 / 2150.803 |
| 764 | Fp2 | 3383.976 / 2234.865 | 3445.298 / 2299.927 | 6677.854 / 4441.201 |

### Constantine on the SQIsign primes and BLS12-381

Constantine fef3be67f903 was built with verified native Nim 2.2.14 and
Clang 19.1.7. GCC rejects the upstream inline ARM64 assembly's operand count.
The generic adapter uses its Montgomery limb API. It reaches upstream ARM64 CIOS
at 6 limbs. Clang rejected the 8-limb, 505-bit assembly specialization for register
pressure, so that prime was compiled with Constantine's `CTT_ASM=false` setting.
The 669-bit prime reaches portable CIOS at 11 limbs by default. The generic
Fp2 adapter uses the same composition as the s2n reference. The native column calls
Constantine's BLS12-381 field methods. All used the common 31 × 32,768-call panel and
passed 2,116 oracle cases. Cells give median cycles per multiplication / squaring.

| Field size | Tower | Constantine generic | Constantine native | s2n |
| --- | ---: | ---: | ---: | ---: |
| 326 | Fp | 538.311 / 537.604 | — | 581.203 / 579.998 |
| 326 | Fp2 | 1728.140 / 1153.235 | — | 1880.882 / 1245.713 |
| 381 | Fp | 537.262 / 537.090 | 538.364 / 537.337 | 581.240 / 579.970 |
| 381 | Fp2 | 1728.074 / 1150.262 | 1442.827 / 1112.154 | 1881.678 / 1246.230 |
| 505 | Fp | 938.671 / 938.500 | — | 993.380 / 993.177 |
| 505 | Fp2 | 2981.497 / 1978.673 | — | 3149.574 / 2090.173 |
| 669 | Fp | 1753.402 / 1753.133 | — | 1824.561 / 1822.527 |
| 669 | Fp2 | 5470.334 / 3644.459 | — | 5675.684 / 3780.966 |

### modarith regeneration for the SQIsign primes

SQIsign's checked-in C reference names Mike Scott's `modarith/monty.py` as its
generator. The comparison freshly emits the arithmetic from modarith
5021764d198e and compiles its two standalone Fp2 functions from `fp2.c`.
`addchain` is unavailable, so the standalone generation harness bypasses the
inversion-only chain and the full generator selftest. The multiplication, squaring,
and their supporting arithmetic emitters run unmodified. Both variants pass the
2,116 GMP-oracle cases using their native radices. The new generator selects
6×55, 9×57, and 12×57 at 326, 505, and 669 bits. SQIsign uses 11×61 at 669 bits.
Cells give median cycles per multiplication / squaring.

| Field size | Tower | SQIsign generated C | Fresh modarith-generated C |
| --- | ---: | ---: | ---: |
| 326 | Fp | 307.413 / 203.728 | 307.517 / 203.752 |
| 326 | Fp2 | 1002.269 / 651.347 | 954.654 / 629.336 |
| 505 | Fp | 646.500 / 396.754 | 646.506 / 397.066 |
| 505 | Fp2 | 2066.028 / 1346.058 | 2012.546 / 1315.039 |
| 669 | Fp | 943.851 / 564.032 | 1109.342 / 652.744 |
| 669 | Fp2 | 2987.293 / 1973.555 | 3408.526 / 2244.725 |

### SQIsign integration branch A/B

The branch at 9379978b2815 ran its own `./bench 3` on Pi 5. It builds
the pinned upstream baseline and the branch's `cortex-a76` profile. Measurements
used CPU 2. Each field median uses 13 × 65,536 dependent in-place calls. Field inputs
include edges and aliases. Each level passed 21,760 paired multiply checks, 8,704
baseline square checks, and 17,184 branch square checks. The full API averages use
three paired trials per level with byte-identical public keys and signatures and
cross-verification of every signature.

| Level | Field operation | Upstream cycles/call | Branch cycles/call | Saved |
| --- | ---: | ---: | ---: | ---: |
| 1 | fp2_mul | 925.723 | 245.859 | 73.44% |
| 1 | fp2_sqr | 588.428 | 228.720 | 61.13% |
| 3 | fp2_mul | 1,583.855 | 561.395 | 64.56% |
| 3 | fp2_sqr | 1,008.796 | 459.197 | 54.48% |
| 5 | fp2_mul | 2,883.342 | 947.444 | 67.14% |
| 5 | fp2_sqr | 1,878.133 | 609.972 | 67.52% |

| Level | API operation | Upstream Mcycles | Branch Mcycles | Saved |
| --- | ---: | ---: | ---: | ---: |
| 1 | Keygen | 115.856 | 49.562 | 57.22% |
| 1 | Sign | 355.321 | 176.307 | 50.38% |
| 1 | Verify | 50.608 | 17.843 | 64.74% |
| 3 | Keygen | 505.877 | 345.090 | 31.78% |
| 3 | Sign | 1,115.530 | 681.103 | 38.94% |
| 3 | Verify | 135.827 | 57.717 | 57.51% |
| 5 | Keygen | 805.429 | 363.996 | 54.81% |
| 5 | Sign | 2,366.162 | 1,174.030 | 50.38% |
| 5 | Verify | 340.405 | 123.019 | 63.86% |

</details>

## Verified Garbage

EvolveMul led all seven matched full products from 256 to 8192 bits by 50.9%–87.1%. It used 32.2% fewer cycles for canonical p25519 multiplication and 26.3% fewer for squaring. The product, field and Montgomery panels use the upstream emitted ARM64 instructions with adapters for their internal register conventions. The upstream Lean proofs cover the instructions within the operations that call them. [Lean verification and emission pipeline](https://github.com/pyca/verified-garbage/blob/09a2e416558da1c60b105522317195783facec93/lean/README.md)

<details>
<summary>Full products, p25519, X25519 and Montgomery</summary>

### Verified Garbage on ARM64

Verified Garbage `09a2e416558d` was checked out on the Pi 5. The two panels call the original generated AArch64 code, compiled with the Pi's rustc 1.98.1, through benchmark adapters for its internal register conventions. The generated source marks those helpers as covered by their callers' Lean proofs. The standalone adapters were independently tested on the Pi. [Generated AArch64 multiplication core](https://github.com/pyca/verified-garbage/blob/09a2e416558da1c60b105522317195783facec93/crates/verified-garbage-asm-aarch64/src/internal/vg_rsa_mul_rows.rs)

### Full unsigned products

The adapter passes the operands to `vg_rsa_mul_rows`, the row accumulator used for RSA arithmetic. The timed call clears a `2n+1`-limb scratch buffer, runs the upstream multiply-accumulate code and copies all `2n` product limbs to the caller. EvolveMul uses the checked-in Cortex-A76 selections. The GMP 6.3.0 archive is the existing Cortex-A76-tuned build. Each arm passed 263 independent schoolbook checks, including directed inputs, output guards and input preservation. These are medians of 21 batches of pinned, user-only hardware cycles per call. [Lean RSA row accumulator](https://github.com/pyca/verified-garbage/blob/09a2e416558da1c60b105522317195783facec93/lean/VerifiedGarbage/Impl/Rsa/AArch64/Crt.lean)

| Bits | Verified Garbage | EvolveMul | Tuned GMP | Calls per batch |
|---:|---:|---:|---:|---:|
| 256 | 113.493 | 55.671 | 112.858 | 100,000 |
| 512 | 453.362 | 200.045 | 459.837 | 100,000 |
| 768 | 1,056.048 | 298.914 | 894.111 | 100,000 |
| 1024 | 1,824.869 | 613.150 | 1,495.988 | 100,000 |
| 2048 | 7,234.728 | 1,822.855 | 4,672.096 | 10,000 |
| 4096 | 28,880.491 | 5,097.179 | 13,912.956 | 10,000 |
| 8192 | 115,315.816 | 14,835.013 | 40,774.937 | 10,000 |

### Generic Montgomery products

The scalar arm uses `vg_mont_mul_words`. The blocked arm uses `vg_rsa_mul_5_1_4` with the upstream workspace header and disjoint input and output slots to select the eight-limb multiply and reduction path. Both return `a × b × R⁻¹ mod N` for a prepared odd modulus, with `R = 2^bits`. OpenSSL uses the same scalar and forced-NEON AArch64 `bn_mul_mont` assembly as the BigIntMul baseline. Each arm passed 519 independent GMP modular cases per width. The Verified Garbage checks also inspected scratch guards and input preservation. Timings use 51 batches of 512 calls, alternating two input pairs and reusing the prepared modulus and workspaces. [Lean blocked selection](https://github.com/pyca/verified-garbage/blob/09a2e416558da1c60b105522317195783facec93/lean/VerifiedGarbage/Impl/Bignum/AArch64/ProductDispatch.lean) · [Lean proof context](https://github.com/pyca/verified-garbage/blob/09a2e416558da1c60b105522317195783facec93/lean/VerifiedGarbage/Proof/Bignum/AArch64/MulFixedCallMont.lean)

| Bits | VG scalar CIOS | VG blocked | OpenSSL scalar | OpenSSL forced NEON | VG blocked vs forced NEON |
|---:|---:|---:|---:|---:|---:|
| 4096 | 58,231.828 | 57,814.912 | 57,506.424 | 37,013.340 | +56.2% |
| 5120 | 90,755.127 | 90,214.943 | 89,800.061 | 56,504.805 | +59.7% |
| 6144 | 130,510.086 | 129,790.293 | 129,255.467 | 80,094.725 | +62.0% |
| 8192 | 231,656.691 | 230,400.787 | 229,679.887 | 139,652.996 | +65.0% |

The RSA-8192 integration panel uses OpenSSL's fixed-key speed signature workload with a 36-byte payload. Verified Garbage exposes hash-typed PKCS #1 signature verification, so its RSA results here cover the raw arithmetic helpers. [Verified Garbage RSA signature API](https://github.com/pyca/verified-garbage/blob/09a2e416558da1c60b105522317195783facec93/src/rsa/pkcs1_sig.rs)

### Verified Garbage p25519 and X25519

The Pi 5 checkout was pinned to `09a2e416558d`. Rust 1.98.1 compiled
the checked-in ARM64 machine-code emission. Both panels used Cortex-A76 CPU 1,
unscaled user-mode PMU cycles, and the same corpus and harness as the earlier p25519
comparison. Both started and ended with clear throttle flags. [Pinned source](https://github.com/pyca/verified-garbage/blob/09a2e416558da1c60b105522317195783facec93/README.md)

### Field multiplication and squaring modulo 2^255−19

Each entry passed 2,097 GMP-oracle and buffer checks. Each value is the median of
21 × 131,072 calls on canonical four-limb inputs. The adapter loads the limbs into
the register ABI of the internal `vg_gf25519_r64_mul` and `vg_gf25519_r64_sqrn`
leaves, preserves the AAPCS64 callee-saved registers, and stores four limbs.
Squaring sets the repetition count to one. The canonical adapter adds one
conditional subtraction. The medians are of complete calls to each adapter. [Multiplication and squaring source](https://github.com/pyca/verified-garbage/blob/09a2e416558da1c60b105522317195783facec93/lean/VerifiedGarbage/Impl/Ed25519/AArch64/Power.lean)

| Operation | Verified Garbage native residue | Verified Garbage canonical | EvolveMul canonical | s2n-bignum canonical |
| --- | ---: | ---: | ---: | ---: |
| Multiply | 151.438 | 151.073 | 102.362 | 95.236 |
| Square | 107.234 | 107.293 | 79.030 | 74.755 |

The Verified Garbage canonical calls used 47.6%
more cycles for multiply and 35.8% more for square than EvolveMul.

### X25519 byte-level exchange

Each Verified Garbage entry passed the RFC 7748 case and 64 independent GMP ladder
cases. Each value is the median of 21 × 128 calls. The verified entry uses an
aligned 4 KiB scratch area and processes public benchmark vectors. The public path
calls `PrivateKey::exchange`, including key-object construction and scratch
clearing. [Verified exchange](https://github.com/pyca/verified-garbage/blob/09a2e416558da1c60b105522317195783facec93/crates/verified-garbage-asm-aarch64/src/x25519.rs) · [Public Rust API](https://github.com/pyca/verified-garbage/blob/09a2e416558da1c60b105522317195783facec93/src/x25519.rs)

| Implementation | Cycles/exchange |
| --- | ---: |
| Verified Garbage verified exchange | 262,288.391 |
| Verified Garbage public Rust exchange | 262,574.227 |
| s2n-bignum | 111,528.672 |
| Emill ARM64 | 125,991.727 |
| lib25519 intmul | 330,265.203 |

The Verified Garbage public exchange used 2.35 times
the cycles of the fastest earlier entry, s2n-bignum.

</details>

## BigIntMul and nonstandard operand widths

Both inputs are unknown. BigIntMul, tuned GMP, secure GMP and FLINT multiply directly at the stated width. EvolveMul zero-extends to its next checked-in width and times the input and output copies. Each row uses 21 × 1,000 calls and 263 checked products.

| Bits | BigIntMul first | BigIntMul second | Tuned GMP | GMP sec | FLINT | EvolveMul padded (kernel bits) | Winner |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 5632 | — | 21,475.925 | 22,688.922 | 54,222.055 | 25,709.362 | 15,132.807 (8192) | EvolveMul padded |
| 8448 | 43,127.933 | 34,153.007 | 41,210.536 | 122,014.810 | 48,147.743 | 50,140.959 (16384) | BigIntMul second |
| 11264 | 58,786.304 | — | 62,469.853 | 216,850.728 | 77,904.528 | 50,208.086 (16384) | EvolveMul padded |
| 14080 | 81,746.479 | — | 87,534.166 | 338,851.824 | 120,904.010 | 50,159.981 (16384) | EvolveMul padded |

<details>
<summary>Precomputed operands, Montgomery and RSA-8192</summary>

### BigIntMul precomputation and Montgomery multiplication

BigIntMul `beb9eb2368b3`, optimized AArch64 entry points. Raspberry Pi 5, Cortex-A76 CPU 1, performance governor. Cycles per call are medians of 51 batches × 512 calls from a pinned, user-only hardware CPU-cycle counter. The benchmark rotated between two left operands and used one reusable right operand for the online comparisons. All inputs and outputs occupied their exact logical widths, with the padding the BigIntMul ABI specifies.

### Equal-width full products with a reusable right operand

The BigIntMul `preprocess_<bits>_opt` routine converts the right operand into two NTT arrays. The `mul_<bits>_opt` call accepts those arrays and returns a full limb product. The fresh column includes one transform immediately before multiplication. Cortex-A76-tuned GMP 6.3.0 `mpn_mul_n` and FLINT 3.6.0 `flint_mpn_mul_n` receive the same fixed right operand as full limbs. GMP `mpz_mul` supplied the expected products for all four routes across 517 cases per variant. [BigIntMul multiplication sources](https://github.com/Aurivelle/BigIntMul/tree/beb9eb2368b3ddf99f49b249b7c5745c9b511d67/src/big_int_mul_one)

| Bits | Generation | Transform | BigIntMul online | BigIntMul fresh | GMP | FLINT | Online vs faster baseline | Uses to repay transform |
|---:|---|---:|---:|---:|---:|---:|---:|---:|
| 5632 | second | 6,125 | 15,701 | 21,828 | 22,317 | 24,457 | -29.6% | 1 |
| 8448 | first | 11,732 | 32,672 | 44,426 | 40,281 | 43,207 | -18.9% | 2 |
| 8448 | second | 8,869 | 25,515 | 34,448 | 40,239 | 43,175 | -36.6% | 1 |
| 11264 | first | 16,700 | 45,609 | 62,446 | 61,469 | 65,487 | -25.8% | 2 |

### Generic Montgomery multiply under an odd modulus

`mont_mul_<bits>_opt` computes `a × b × R⁻¹ mod N`, with `R = 2^bits`. BigIntMul keeps the transforms of `N` and `N⁻¹ mod R` in all fixed-modulus runs. A cached right operand also reuses its transform. Fresh-B rotates two right operands and transforms each on use. The upstream `_2unknown` workload repeats the three transforms of B, N and the already computed inverse, timed separately from the inverse itself. OpenSSL's vendored AArch64 `bn_mul_mont` takes ordinary limbs, reusable modulus and a precomputed low-word inverse. The vendored copy provides the same scalar and forced-NEON assembly choices used by BigIntMul's baseline. GMP modular arithmetic independently verified the inverse and both libraries' outputs in 519 edge/random cases per variant. [BigIntMul Montgomery sources](https://github.com/Aurivelle/BigIntMul/tree/beb9eb2368b3ddf99f49b249b7c5745c9b511d67/src/mont_mul)

| Bits | Generation | Modulus inverse | One transform | BigIntMul cached B | BigIntMul fresh B | BigIntMul 3 transforms | OpenSSL scalar fixed/fresh B | OpenSSL NEON fixed/fresh B | Cached vs NEON | Fresh vs NEON |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 5120 | second | 85,933 | 6,127 | 47,029 | 53,149 | 65,544 | 89,800 / 89,800 | 56,496 / 56,494 | -16.8% | -5.9% |
| 6144 | second | 105,929 | 8,876 | 75,396 | 84,351 | 102,209 | 129,254 / 129,253 | 80,080 / 80,081 | -5.9% | +5.3% |
| 8192 | first | 156,677 | 11,732 | 98,221 | 110,005 | 133,579 | 229,680 / 229,679 | 139,638 / 139,638 | -29.7% | -21.2% |
| 8192 | second | 156,681 | 8,873 | 77,081 | 86,054 | 103,927 | 229,678 / 229,680 | 139,640 / 139,666 | -44.8% | -38.4% |
| 10240 | first | 338,488 | 16,702 | 132,227 | 149,081 | 182,834 | 358,774 / 358,773 | 215,509 / 215,510 | -38.6% | -30.8% |

### RSA-8192 integration

OpenSSL `de67b7cce91e` built twice with `no-tests no-shared` and the same upstream speed instrumentation and RSA-8192 key. The NTT build additionally applies BigIntMul's second-generation RSA-8192 integration patch. Both builds signed and verified each other's SHA-256 signatures and recovered each other's ciphertext in scalar and forced-NEON modes. Each cell is the median of five `openssl speed` user-cycle averages from runs with one-second timing windows. The driver collected the four fixed-key records before the separate generated-key benchmark. The pinned OpenSSL defaults to scalar Montgomery on Cortex-A76. In the NTT build, the 8192-bit path covers the full modulus. Most of the private operation still uses CRT modulo the 4096-bit primes, where the scalar/NEON switch continues to matter. [BigIntMul RSA integration](https://github.com/Aurivelle/BigIntMul/tree/beb9eb2368b3ddf99f49b249b7c5745c9b511d67/src/rsa/second/8192)

| Operation | Stock scalar | BigIntMul with scalar fallback | Change | Stock forced NEON | BigIntMul with NEON fallback | Change |
|---|---:|---:|---:|---:|---:|---:|
| sign | 456,638,349 | 454,380,220 | -0.5% | 371,255,255 | 370,046,978 | -0.3% |
| verify | 3,594,627 | 1,725,856 | -52.0% | 2,787,911 | 1,727,212 | -38.0% |
| encrypt | 3,602,963 | 1,734,434 | -51.9% | 2,796,006 | 1,734,361 | -38.0% |
| decrypt | 456,729,754 | 454,447,957 | -0.5% | 371,309,633 | 370,134,882 | -0.3% |

### Stock Montgomery assembly

Each cell gives cycles with a fixed second input / cycles with a changing second input. The second input remains in ordinary Montgomery limb storage in both routes. Each kernel passed 519 GMP checks and used 51 samples of 512 calls against the same operand generator as the BigIntMul Montgomery panel.

| Modulus bits | OpenSSL | BoringSSL | AWS-LC |
| --- | ---: | ---: | ---: |
| 5120 | 89,799.859 / 89,799.717 | 89,804.764 / 89,800.904 | 89,799.031 / 89,798.109 |
| 6144 | 129,254.129 / 129,254.229 | 129,253.066 / 129,260.877 | 129,254.266 / 129,254.406 |
| 8192 | 229,677.354 / 229,678.199 | 229,674.434 / 229,674.436 | 229,682.699 / 229,676.396 |
| 10240 | 358,776.705 / 358,772.184 | 358,779.822 / 358,770.504 | 358,771.582 / 358,770.918 |

</details>

## Forward ML-KEM NTT

Median cycles for 256 coefficients modulo 3329, 31 samples of 512 calls. Each implementation passed 131 independent checks against direct evaluation. mlkem-native AArch64 leads this standalone transform comparison.

| Implementation | Cycles/forward NTT |
| --- | ---: |
| portable ref C | 7,444.354 |
| Neon NTT | 877.861 |
| pqax SLOTHY clean | 1,114.490 |
| pqax SLOTHY Cortex-A72 schedule | 855.393 |
| mlkem-native AArch64 | 706.850 |
| Verified Garbage ARM64 | 859.230 |

CryptOpt's published generated kernels target x86-64. Its source is included for workflow comparison. The liboqs SQIsign and AWS-LC X25519 deduplications above reflect compiled kernel coverage.

<details>
<summary>Source revisions and host provenance</summary>

[armv8-sike 3835a46bdd1c](https://github.com/amirjalali65/armv8-sike/commit/3835a46bdd1c587b394713487ee56ab463059be5) · [aws-lc 0d745adb1d89](https://github.com/aws/aws-lc/commit/0d745adb1d897370f6ea5cf557fc9383da88a2be) · [big-int 72b1a973dd01](https://github.com/bemanproject/big_int/commit/72b1a973dd0181bef2f9c54a25d22643f12a9922) · [bigbits 8a5180b06ee0](https://github.com/AidanRS5772/BigBits/commit/8a5180b06ee093d92ee5f8ae58329d0adc7ba463)

[bigintmul beb9eb2368b3](https://github.com/Aurivelle/BigIntMul/commit/beb9eb2368b3ddf99f49b249b7c5745c9b511d67) · [blst 4135abfbe72c](https://github.com/supranational/blst/commit/4135abfbe72c8451e59ba9f3f5a39e7075eda79b) · [boringssl df4897da95e3](https://github.com/google/boringssl/commit/df4897da95e3951167c49fc6969b263fe42baad0) · [botan f1dcc9439fba](https://github.com/randombit/botan/commit/f1dcc9439fbad4afc5113d340a85c456bd3ea335)

[circl 31be93db4772](https://github.com/cloudflare/circl/commit/31be93db4772d9482a06c44eb2ed134fdacd2a2b) · [constantine fef3be67f903](https://github.com/mratsim/constantine/commit/fef3be67f903e0d4c1e4f0fdf55ab4e032f278ee) · [cryptopp 5873a73a231c](https://github.com/weidai11/cryptopp/commit/5873a73a231c95771f5bbf3466a484952fb22780) · [cryptopt c089d8ce3cac](https://github.com/0xADE1A1DE/CryptOpt/commit/c089d8ce3cace748a0a22e25d7adfbf2cfc6a883)

[emill-x25519 59b13b2f7dc6](https://github.com/Emill/X25519-AArch64/commit/59b13b2f7dc615eccc1f14d14ef05662d9ab0fdd) · [evolvemul a0ac2325d183](https://github.com/cheng-wei-huang0612/EvolveMul/commit/a0ac2325d1831ca7d7e19ddf3cc0d2f7a3d5faa3) · [fiat-crypto 671992864ebb](https://github.com/mit-plv/fiat-crypto/commit/671992864ebbda0be35224c69e03673c89092522) · [finite-field-arithmetic b8a5050f9cc5](https://github.com/nkKolja/Finite-field-arithmetic/commit/b8a5050f9cc5227ffc8023ed6bbb007e10de844f)

[flint 8d5454b96761](https://github.com/flintlib/flint/commit/8d5454b96761fafe4d5a9da76a369a602f500f49) · [fp256 26cd379d019c](https://github.com/piggypiggy/fp256/commit/26cd379d019c874219a9ebb473b427d4b25b3a13) · [fullint 99daf2cf5883](https://github.com/denis-king/FullInt/commit/99daf2cf5883e1b9ea44d6740288bcdca9fcb97c) · [gmp 4b3b66d3328e](https://github.com/gmp-mirror/gmp/commit/4b3b66d3328e390af894b97e0438aed90c3305be)

[gnark-crypto b9ff04366f22](https://github.com/Consensys/gnark-crypto/commit/b9ff04366f22843b86c11f187b2ffafd36836bba) · [go 6796ebb2cb66](https://github.com/golang/go/commit/6796ebb2cb66b316a07998cdcd69b1c486b8579e) · [hacl-star f557259007db](https://github.com/hacl-star/hacl-star/commit/f557259007db9933442dde10aa995c1b00bd3446) · [jedi-pairing c4bf151b8d2b](https://github.com/ucbrise/jedi-pairing/commit/c4bf151b8d2b560973cb3805f9b5f4a144597f7e)

[lib25519 29c198e6fad8](https://github.com/crypto-gh/lib25519/commit/29c198e6fad8603b36205d4505ce1ca9ed0231fa) · [libgtc d6ec04dae052](https://github.com/huawei-csl/gaussian-toom-cook/commit/d6ec04dae05288f72e7775e89b0d4b262394e985) · [liboqs 80d2809b3d2f](https://github.com/open-quantum-safe/liboqs/commit/80d2809b3d2ff6abd20e035735c09182251d765e) · [libsodium 033a7a207593](https://github.com/jedisct1/libsodium/commit/033a7a20759397c80f481493292bbde9c9ee68ac)

[mbedtls e185d7fd8549](https://github.com/Mbed-TLS/mbedtls/commit/e185d7fd85499c8ce5ca2a54f5cf8fe7dbe3f8df) · [mcl 55f79534bbf6](https://github.com/herumi/mcl/commit/55f79534bbf6b3aae44811da70d3d6f11d8c69ff) · [mike 6057473e4601](https://github.com/tensor-MIKE/mike_c/commit/6057473e460165cc8721c05dc3fbbb73a009d147) · [mlkem-native c72d03d7a6b2](https://github.com/pq-code-package/mlkem-native/commit/c72d03d7a6b2b9b497f9c0601696f97a65f44b72)

[modarith 5021764d198e](https://github.com/mcarrickscott/modarith/commit/5021764d198e74dc7689c9abb3a7266a48963738) · [neon-ntt 93c21650cecc](https://github.com/neon-ntt/neon-ntt/commit/93c21650ceccb8b948332708cda1f2bca110c7e1) · [omelet-mul f0e8bf75a826](https://github.com/OmeletWithoutEgg/big-integer-mul/commit/f0e8bf75a8268e1e59e694e8fa10f3b13682c2f8) · [openssl 286ddeaac037](https://github.com/openssl/openssl/commit/286ddeaac037533bbdce65b3c689e3f7ffebf0f6)

[pocket-bignum b8182983b38c](https://github.com/pocket-libs/pocket-bignum/commit/b8182983b38ca9297fe445f0853c60cf6549295f) · [pqax 79eb85af1e21](https://github.com/slothy-optimizer/pqax/commit/79eb85af1e21b045418a181b1b47558bbd76369f) · [pqcrypto-sidh 98a028a47331](https://github.com/microsoft/PQCrypto-SIDH/commit/98a028a473317855404a27db5696e9d0a06c7d62) · [s2n-bignum 421518da1a82](https://github.com/awslabs/s2n-bignum/commit/421518da1a826fff2e412254ae2be79ab61ac1cc)

[sqisign f417ebd4c2c3](https://github.com/SQISign/the-sqisign/commit/f417ebd4c2c336ad6a9feb6f9255f95fc03acc41) · [sqisign-evolvemul 9379978b2815](https://github.com/cheng-wei-huang0612/the-sqisign/commit/9379978b2815f7917322dea3bcf2503339b0bb22) · [sqisign-rs babd69f5efbd](https://github.com/anchorageoss/sqisign-rs/commit/babd69f5efbd01a4035b31454553e74311bfb6cd) · [sqisign-vectorization 4585fdee3332](https://github.com/LeeJ-art/the-sqisign-vectorization/commit/4585fdee33323c423b79f4d218253a74b170c0af)

[verified-garbage 09a2e416558d](https://github.com/pyca/verified-garbage/commit/09a2e416558da1c60b105522317195783facec93) · [wolfssl 60f0bb56bddc](https://github.com/wolfSSL/wolfssl/commit/60f0bb56bddc94a2c05227d6f28782c2cd9bf1c5)

Raspberry Pi 5 Model B Rev 1.0, Linux 6.18.39 on AArch64. GCC 14.2.0, Clang 19.1.7, Go 1.24.4, rustc 1.98.1 and Nim 2.2.14. The tuned GMP 6.3.0 archive SHA-256 is `71b33c1ca5817ab375a9df2003ffb7bf96309561a6aa9cd9c4d4ee128e130fc9`. Initial free space was about 43 GiB and all later checks showed at least about 36 GiB. The 46 Git checkouts include the EvolveMul snapshot, the surveyed sources and Verified Garbage.

</details>
