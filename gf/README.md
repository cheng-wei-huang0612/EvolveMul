# Finite-field kernels

Prime-field kernels use `gf/<modulus>/fp/<operation>/`. Under each modulus,
Fp2 kernels use `fp2/modmul/{single,batch4}/` and
`fp2/montmul/<contract>/{single,batch4}/` and `fp2/montsqr/<contract>/single/`.
Each modulus README gives the
shared representation and links to the available operations and batch sizes.

## Fp2 Montgomery standalone benchmarks

Each package computes one product or square per call with input
coefficients in $[0,2p)$. The entries are median hardware cycles per call
for the selected archives and include call and loop overhead.

| Field | Operation | Output coefficient | Pi 5 Cortex-A76 | Apple M4 P-core | Apple M4 E-core | Standalone package |
| --- | --- | --- | ---: | ---: | ---: | --- |
| 326-bit | Multiply | $[0,2p)$ | 223.548 | 87.062 | 149.466 | [Runners](3t2p324m1/fp2/montmul/ulazy2p_ulazy2p/single/top/README.md#standalone-verification) |
| 326-bit | Square | $[0,p)$ | 230.786 | 71.177 | 126.472 | [Runners](3t2p324m1/fp2/montsqr/ulazy2p_ucano/single/top/README.md#standalone-verification) |
| 326-bit | Square | $[0,2p)$ | 215.580 | 69.746 | 113.939 | [Runners](3t2p324m1/fp2/montsqr/ulazy2p_ulazy2p/single/top/README.md#standalone-verification) |
| 505-bit | Multiply | $[0,2p)$ | 476.299 | 157.504 | 290.340 | [Runners](27t2p500m1/fp2/montmul/ulazy2p_ulazy2p/single/top/README.md#standalone-verification) |
| 505-bit | Square | $[0,p)$ | 461.607 | 116.249 | 234.226 | [Runners](27t2p500m1/fp2/montsqr/ulazy2p_ucano/single/top/README.md#standalone-verification) |
| 505-bit | Square | $[0,2p)$ | 423.303 | 111.590 | 227.982 | [Runners](27t2p500m1/fp2/montsqr/ulazy2p_ulazy2p/single/top/README.md#standalone-verification) |
| 669-bit | Multiply | $[0,2p)$ | 837.365 | 322.033 | 535.391 | [Runners](17t2p664m1/fp2/montmul/ulazy2p_ulazy2p/single/top/README.md#standalone-verification) |
| 669-bit | Square | $[0,p)$ | 616.097 | 198.813 | 373.757 | [Runners](17t2p664m1/fp2/montsqr/ulazy2p_ucano/single/top/README.md#standalone-verification) |
| 669-bit | Square | $[0,2p)$ | 580.791 | 191.713 | 350.294 | [Runners](17t2p664m1/fp2/montsqr/ulazy2p_ulazy2p/single/top/README.md#standalone-verification) |

The Pi 5 runners use pinned, unscaled user-mode cycles from
`perf_event_open`. The Apple M4 measurements use `thread_selfcounts`
over independent calls and filter cross-core activity and anomalous
retired-instruction counts. The package READMEs give the exact archive,
sample settings, and correctness results. The kernel READMEs record the
separate paired PMU scores used for archive selection.

## Implementation contracts

The entry points use AAPCS64. Arguments use consecutive registers starting at `x0` in
the listed order. The `mul_u64` entries take `b` by value. Buffers are eight-byte
aligned and may have identical start addresses or be disjoint. Inputs must be readable
and the output writable for the full buffer size. The output is computed from the values
at entry. Input-only buffers and callee-saved state are preserved.

Here $p$ denotes the modulus of the linked implementation. Its ABI section specifies the
modulus, limb layout, and call conditions.

### Prime fields

| Implementation | C prototype | Buffer size | Preconditions | Postconditions |
| --- | --- | --- | --- | --- |
| [`17t2p664m1/modmadd`](17t2p664m1/fp/modmadd/README.md#abi) | `void fe17t2p664m1_madd(uint64_t out[11], const uint64_t a[11], const uint64_t b[11], const uint64_t c[11]);` | 88 bytes per buffer | $[0,p)$ per field element | $AB+C\bmod p$, output field element in $[0,p)$ |
| [`17t2p664m1/modmul`](17t2p664m1/fp/modmul/README.md#abi) | `void fe17t2p664m1_mul(uint64_t out[11], const uint64_t a[11], const uint64_t b[11]);` | 88 bytes per buffer | $[0,p)$ per field element | $AB\bmod p$, output field element in $[0,p)$ |
| [`17t2p664m1/modmul_u64`](17t2p664m1/fp/modmul_u64/README.md#abi) | `void fe17t2p664m1_mul_u64(uint64_t out[11], const uint64_t a[11], uint64_t b);` | 88 bytes per buffer | $[0,p)$ per field element, plus any `uint64_t` scalar `b` | $AB\bmod p$, output field element in $[0,p)$ |
| [`17t2p664m1/modsqr`](17t2p664m1/fp/modsqr/README.md#abi) | `void fe17t2p664m1_sqr(uint64_t out[11], const uint64_t a[11]);` | 88 bytes per buffer | $[0,p)$ per field element | $A^2\bmod p$, output field element in $[0,p)$ |
| [`27t2p500m1/modmadd`](27t2p500m1/fp/modmadd/README.md#abi) | `void fe27t2p500m1_madd(uint64_t out[8], const uint64_t a[8], const uint64_t b[8], const uint64_t c[8]);` | 64 bytes per buffer | $[0,p)$ per field element | $AB+C\bmod p$, output field element in $[0,p)$ |
| [`27t2p500m1/modmul`](27t2p500m1/fp/modmul/README.md#abi) | `void fe27t2p500m1_mul(uint64_t out[8], const uint64_t a[8], const uint64_t b[8]);` | 64 bytes per buffer | $[0,p)$ per field element | $AB\bmod p$, output field element in $[0,p)$ |
| [`27t2p500m1/modmul_u64`](27t2p500m1/fp/modmul_u64/README.md#abi) | `void fe27t2p500m1_mul_u64(uint64_t out[8], const uint64_t a[8], uint64_t b);` | 64 bytes per buffer | $[0,p)$ per field element, plus any `uint64_t` scalar `b` | $AB\bmod p$, output field element in $[0,p)$ |
| [`27t2p500m1/modsqr`](27t2p500m1/fp/modsqr/README.md#abi) | `void fe27t2p500m1_sqr(uint64_t out[8], const uint64_t a[8]);` | 64 bytes per buffer | $[0,p)$ per field element | $A^2\bmod p$, output field element in $[0,p)$ |
| [`2p255m19/modmadd`](2p255m19/fp/modmadd/README.md#abi) | `void fe25519_madd(uint64_t out[4], const uint64_t a[4], const uint64_t b[4], const uint64_t c[4]);` | 32 bytes per buffer | $[0,p)$ per field element | $AB+C\bmod p$, output field element in $[0,p)$ |
| [`2p255m19/modmul`](2p255m19/fp/modmul/README.md#abi) | `void fe25519_mul(uint64_t out[4], const uint64_t a[4], const uint64_t b[4]);` | 32 bytes per buffer | $[0,p)$ per field element | $AB\bmod p$, output field element in $[0,p)$ |
| [`2p255m19/modmul_u64`](2p255m19/fp/modmul_u64/README.md#abi) | `void fe25519_mul_u64(uint64_t out[4], const uint64_t a[4], uint64_t b);` | 32 bytes per buffer | $[0,p)$ per field element, plus any `uint64_t` scalar `b` | $AB\bmod p$, output field element in $[0,p)$ |
| [`2p255m19/modsqr`](2p255m19/fp/modsqr/README.md#abi) | `void fe25519_sqr(uint64_t out[4], const uint64_t a[4]);` | 32 bytes per buffer | $[0,p)$ per field element | $A^2\bmod p$, output field element in $[0,p)$ |
| [`3t2p324m1/modmadd`](3t2p324m1/fp/modmadd/README.md#abi) | `void fe3t2p324m1_madd(uint64_t out[6], const uint64_t a[6], const uint64_t b[6], const uint64_t c[6]);` | 48 bytes per buffer | $[0,p)$ per field element | $AB+C\bmod p$, output field element in $[0,p)$ |
| [`3t2p324m1/modmul`](3t2p324m1/fp/modmul/README.md#abi) | `void fe3t2p324m1_mul(uint64_t out[6], const uint64_t a[6], const uint64_t b[6]);` | 48 bytes per buffer | $[0,p)$ per field element | $AB\bmod p$, output field element in $[0,p)$ |
| [`3t2p324m1/modmul_u64`](3t2p324m1/fp/modmul_u64/README.md#abi) | `void fe3t2p324m1_mul_u64(uint64_t out[6], const uint64_t a[6], uint64_t b);` | 48 bytes per buffer | $[0,p)$ per field element, plus any `uint64_t` scalar `b` | $AB\bmod p$, output field element in $[0,p)$ |
| [`3t2p324m1/modsqr`](3t2p324m1/fp/modsqr/README.md#abi) | `void fe3t2p324m1_sqr(uint64_t out[6], const uint64_t a[6]);` | 48 bytes per buffer | $[0,p)$ per field element | $A^2\bmod p$, output field element in $[0,p)$ |

### Quadratic extension fields

| Implementation | C prototype | Buffer size | Preconditions | Postconditions |
| --- | --- | --- | --- | --- |
| [`17t2p664m1/modmul/batch4`](17t2p664m1/fp2/modmul/batch4/README.md#abi) | `void fe17t2p664m1_xp2a1_mul4(uint64_t out[88], const uint64_t a[88], const uint64_t b[88]);` | 704 bytes per buffer (4 slots) | $[0,p)$ per coefficient | $A_jB_j\bmod p$, output coefficient in $[0,p)$ |
| [`17t2p664m1/modmul/single`](17t2p664m1/fp2/modmul/single/README.md#abi) | `void fe17t2p664m1_xp2a1_mul(uint64_t out[22], const uint64_t a[22], const uint64_t b[22]);` | 176 bytes per buffer | $[0,p)$ per coefficient | $AB\bmod p$, output coefficient in $[0,p)$ |
| [`17t2p664m1/montmul/ucano_ucano/single`](17t2p664m1/fp2/montmul/ucano_ucano/single/README.md#abi) | `void fe17t2p664m1_xp2a1_montmul(uint64_t out[22], const uint64_t a[22], const uint64_t b[22]);` | 176 bytes per buffer | $[0,p)$ per coefficient with $R=2^{704}$ | $ABR^{-1}\bmod p$, output coefficient in $[0,p)$ |
| [`17t2p664m1/montmul/ulazy2p_ucano/batch4`](17t2p664m1/fp2/montmul/ulazy2p_ucano/batch4/README.md#abi) | `void fe17t2p664m1_xp2a1_montmul4_ulazy2p_ucano(uint64_t out[88], const uint64_t a[88], const uint64_t b[88]);` | 704 bytes per buffer (4 slots) | $[0,2p)$ per coefficient with $R=2^{704}$ | $A_jB_jR^{-1}\bmod p$, output coefficient in $[0,p)$ |
| [`17t2p664m1/montmul/ulazy2p_ucano/single`](17t2p664m1/fp2/montmul/ulazy2p_ucano/single/README.md#abi) | `void fe17t2p664m1_xp2a1_montmul_ulazy2p_ucano(uint64_t out[22], const uint64_t a[22], const uint64_t b[22]);` | 176 bytes per buffer | $[0,2p)$ per coefficient with $R=2^{704}$ | $ABR^{-1}\bmod p$, output coefficient in $[0,p)$ |
| [`17t2p664m1/montmul/ulazy2p_ulazy2p/single`](17t2p664m1/fp2/montmul/ulazy2p_ulazy2p/single/README.md#abi) | `void fe17t2p664m1_xp2a1_montmul_ulazy2p_ulazy2p(uint64_t out[22], const uint64_t a[22], const uint64_t b[22]);` | 176 bytes per buffer | $[0,2p)$ per coefficient with $R=2^{704}$ | $ABR^{-1}\bmod p$, output coefficient in $[0,2p)$ |
| [`17t2p664m1/montsqr/ulazy2p_ucano/single`](17t2p664m1/fp2/montsqr/ulazy2p_ucano/single/README.md#abi) | `void fe17t2p664m1_xp2a1_montsqr_ulazy2p_ucano(uint64_t out[22], const uint64_t a[22]);` | 176 bytes per buffer | $[0,2p)$ per coefficient with $R=2^{704}$ | $A^2R^{-1}\bmod p$, output coefficient in $[0,p)$ |
| [`17t2p664m1/montsqr/ulazy2p_ulazy2p/single`](17t2p664m1/fp2/montsqr/ulazy2p_ulazy2p/single/README.md#abi) | `void fe17t2p664m1_xp2a1_montsqr_ulazy2p_ulazy2p(uint64_t out[22], const uint64_t a[22]);` | 176 bytes per buffer | $[0,2p)$ per coefficient with $R=2^{704}$ | $A^2R^{-1}\bmod p$, output coefficient in $[0,2p)$ |
| [`27t2p500m1/modmul/batch4`](27t2p500m1/fp2/modmul/batch4/README.md#abi) | `void fe27t2p500m1_xp2a1_mul4(uint64_t out[64], const uint64_t a[64], const uint64_t b[64]);` | 512 bytes per buffer (4 slots) | $[0,p)$ per coefficient | $A_jB_j\bmod p$, output coefficient in $[0,p)$ |
| [`27t2p500m1/modmul/single`](27t2p500m1/fp2/modmul/single/README.md#abi) | `void fe27t2p500m1_xp2a1_mul(uint64_t out[16], const uint64_t a[16], const uint64_t b[16]);` | 128 bytes per buffer | $[0,p)$ per coefficient | $AB\bmod p$, output coefficient in $[0,p)$ |
| [`27t2p500m1/montmul/ucano_ucano/single`](27t2p500m1/fp2/montmul/ucano_ucano/single/README.md#abi) | `void fe27t2p500m1_xp2a1_montmul(uint64_t out[16], const uint64_t a[16], const uint64_t b[16]);` | 128 bytes per buffer | $[0,p)$ per coefficient with $R=2^{512}$ | $ABR^{-1}\bmod p$, output coefficient in $[0,p)$ |
| [`27t2p500m1/montmul/ulazy2p_ucano/batch4`](27t2p500m1/fp2/montmul/ulazy2p_ucano/batch4/README.md#abi) | `void fe27t2p500m1_xp2a1_montmul4_ulazy2p_ucano(uint64_t out[64], const uint64_t a[64], const uint64_t b[64]);` | 512 bytes per buffer (4 slots) | $[0,2p)$ per coefficient with $R=2^{512}$ | $A_jB_jR^{-1}\bmod p$, output coefficient in $[0,p)$ |
| [`27t2p500m1/montmul/ulazy2p_ucano/single`](27t2p500m1/fp2/montmul/ulazy2p_ucano/single/README.md#abi) | `void fe27t2p500m1_xp2a1_montmul_ulazy2p_ucano(uint64_t out[16], const uint64_t a[16], const uint64_t b[16]);` | 128 bytes per buffer | $[0,2p)$ per coefficient with $R=2^{512}$ | $ABR^{-1}\bmod p$, output coefficient in $[0,p)$ |
| [`27t2p500m1/montmul/ulazy2p_ulazy2p/single`](27t2p500m1/fp2/montmul/ulazy2p_ulazy2p/single/README.md#abi) | `void fe27t2p500m1_xp2a1_montmul_ulazy2p_ulazy2p(uint64_t out[16], const uint64_t a[16], const uint64_t b[16]);` | 128 bytes per buffer | $[0,2p)$ per coefficient with $R=2^{512}$ | $ABR^{-1}\bmod p$, output coefficient in $[0,2p)$ |
| [`27t2p500m1/montsqr/ulazy2p_ucano/single`](27t2p500m1/fp2/montsqr/ulazy2p_ucano/single/README.md#abi) | `void fe27t2p500m1_xp2a1_montsqr_ulazy2p_ucano(uint64_t out[16], const uint64_t a[16]);` | 128 bytes per buffer | $[0,2p)$ per coefficient with $R=2^{512}$ | $A^2R^{-1}\bmod p$, output coefficient in $[0,p)$ |
| [`27t2p500m1/montsqr/ulazy2p_ulazy2p/single`](27t2p500m1/fp2/montsqr/ulazy2p_ulazy2p/single/README.md#abi) | `void fe27t2p500m1_xp2a1_montsqr_ulazy2p_ulazy2p(uint64_t out[16], const uint64_t a[16]);` | 128 bytes per buffer | $[0,2p)$ per coefficient with $R=2^{512}$ | $A^2R^{-1}\bmod p$, output coefficient in $[0,2p)$ |
| [`3t2p324m1/modmul/batch4`](3t2p324m1/fp2/modmul/batch4/README.md#abi) | `void fe3t2p324m1_xp2a1_mul4(uint64_t out[48], const uint64_t a[48], const uint64_t b[48]);` | 384 bytes per buffer (4 slots) | $[0,p)$ per coefficient | $A_jB_j\bmod p$, output coefficient in $[0,p)$ |
| [`3t2p324m1/modmul/single`](3t2p324m1/fp2/modmul/single/README.md#abi) | `void fe3t2p324m1_xp2a1_mul(uint64_t out[12], const uint64_t a[12], const uint64_t b[12]);` | 96 bytes per buffer | $[0,p)$ per coefficient | $AB\bmod p$, output coefficient in $[0,p)$ |
| [`3t2p324m1/montmul/ucano_ucano/single`](3t2p324m1/fp2/montmul/ucano_ucano/single/README.md#abi) | `void fe3t2p324m1_xp2a1_montmul(uint64_t out[12], const uint64_t a[12], const uint64_t b[12]);` | 96 bytes per buffer | $[0,p)$ per coefficient with $R=2^{384}$ | $ABR^{-1}\bmod p$, output coefficient in $[0,p)$ |
| [`3t2p324m1/montmul/ulazy2p_ucano/batch4`](3t2p324m1/fp2/montmul/ulazy2p_ucano/batch4/README.md#abi) | `void fe3t2p324m1_xp2a1_montmul4_ulazy2p_ucano(uint64_t out[48], const uint64_t a[48], const uint64_t b[48]);` | 384 bytes per buffer (4 slots) | $[0,2p)$ per coefficient with $R=2^{384}$ | $A_jB_jR^{-1}\bmod p$, output coefficient in $[0,p)$ |
| [`3t2p324m1/montmul/ulazy2p_ucano/single`](3t2p324m1/fp2/montmul/ulazy2p_ucano/single/README.md#abi) | `void fe3t2p324m1_xp2a1_montmul_ulazy_ucano(uint64_t out[12], const uint64_t a[12], const uint64_t b[12]);` | 96 bytes per buffer | $[0,2p)$ per coefficient with $R=2^{384}$ | $ABR^{-1}\bmod p$, output coefficient in $[0,p)$ |
| [`3t2p324m1/montmul/ulazy2p_ulazy2p/single`](3t2p324m1/fp2/montmul/ulazy2p_ulazy2p/single/README.md#abi) | `void fe3t2p324m1_xp2a1_montmul_ulazy2p_ulazy2p(uint64_t out[12], const uint64_t a[12], const uint64_t b[12]);` | 96 bytes per buffer | $[0,2p)$ per coefficient with $R=2^{384}$ | $ABR^{-1}\bmod p$, output coefficient in $[0,2p)$ |
| [`3t2p324m1/montmul/ulazy384_ucano/single`](3t2p324m1/fp2/montmul/ulazy384_ucano/single/README.md#abi) | `void fe3t2p324m1_xp2a1_montmul_ulazy_ucano(uint64_t out[12], const uint64_t a[12], const uint64_t b[12]);` | 96 bytes per buffer | $[0,2^{384})$ per coefficient with $R=2^{384}$ | $ABR^{-1}\bmod p$, output coefficient in $[0,p)$ |
| [`3t2p324m1/montsqr/ulazy2p_ucano/single`](3t2p324m1/fp2/montsqr/ulazy2p_ucano/single/README.md#abi) | `void fe3t2p324m1_xp2a1_montsqr_ulazy2p_ucano(uint64_t out[12], const uint64_t a[12]);` | 96 bytes per buffer | $[0,2p)$ per coefficient with $R=2^{384}$ | $A^2R^{-1}\bmod p$, output coefficient in $[0,p)$ |
| [`3t2p324m1/montsqr/ulazy2p_ulazy2p/single`](3t2p324m1/fp2/montsqr/ulazy2p_ulazy2p/single/README.md#abi) | `void fe3t2p324m1_xp2a1_montsqr_ulazy2p_ulazy2p(uint64_t out[12], const uint64_t a[12]);` | 96 bytes per buffer | $[0,2p)$ per coefficient with $R=2^{384}$ | $A^2R^{-1}\bmod p$, output coefficient in $[0,2p)$ |

The implementation READMEs link to the measured assembly. Each `top/`
package documents the selected archive and the `./do` test and benchmark
runner for its supported CPUs.
[Pi 5 example](3t2p324m1/fp/modmul/top/README.md)
· [Apple M4 P-core example](3t2p324m1/fp2/montsqr/ulazy2p_ucano/single/top/README.md)

### Lazy-input and lazy-output Montgomery operations

This table records the original selections from the lazy-output campaign. The linked implementation READMEs give subsequent archive results.

Each input and output coefficient is an unsigned Montgomery representative
in `[0, 2p)`. The output can feed another multiplication or square directly.
Each kernel has the `__0` baseline and 15 distinct additions. Its README
lists the archived assembly and cycle counts. All selected archives passed
independent package runs on Pi 5, arm64 Docker and native Apple M4 P-core.

The comparison uses Pi 5 Cortex-A76 hardware cycles per call. The baseline
column is the mean of the two control medians in each final A/B/A run.

| Modulus | Kernel | Source attempts | Selected index | `__0` median | Selected median | Cycle reduction |
| --- | --- | ---: | --- | ---: | ---: | ---: |
| `3t2p324m1` | [`montmul`](3t2p324m1/fp2/montmul/ulazy2p_ulazy2p/single/README.md#archived-assembly-cycle-counts) | 25 | `__5` | 344.893 | 252.874 | 26.68% |
| `3t2p324m1` | [`montsqr`](3t2p324m1/fp2/montsqr/ulazy2p_ulazy2p/single/README.md#archived-assembly-cycle-counts) | 22 | `__9` | 318.156 | 215.743 | 32.19% |
| `27t2p500m1` | [`montmul`](27t2p500m1/fp2/montmul/ulazy2p_ulazy2p/single/README.md#archived-assembly-cycle-counts) | 21 | `__13` | 870.261 | 565.682 | 35.00% |
| `27t2p500m1` | [`montsqr`](27t2p500m1/fp2/montsqr/ulazy2p_ulazy2p/single/README.md#archived-assembly-cycle-counts) | 26 | `__15` | 578.394 | 423.290 | 26.82% |
| `17t2p664m1` | [`montmul`](17t2p664m1/fp2/montmul/ulazy2p_ulazy2p/single/README.md#archived-assembly-cycle-counts) | 21 | `__6` | 1407.054 | 897.345 | 36.23% |
| `17t2p664m1` | [`montsqr`](17t2p664m1/fp2/montsqr/ulazy2p_ulazy2p/single/README.md#archived-assembly-cycle-counts) | 24 | `__6` | 939.476 | 580.850 | 38.17% |

### Wide Fp2 Montgomery baselines

These four `__0` schedules ran consecutively on Raspberry Pi 5 Cortex-A76
CPU 1 under one benchmark lock on 2026-11-21, from 15:29:08 to 15:31:07 UTC.
Each result includes the call and loop overhead and uses 51 hardware-counter
samples of one million calls. The performance governor was active and the
throttle indicators were zero at both endpoints. Each exact schedule passed
the indicated number of correctness cases separately on the Pi and in arm64 Docker.

| Modulus | Contract | Montgomery radix | Symbolic source | Scheduled assembly | Min / median / p90 cycles per call | Median ns | Cases per build |
| --- | --- | --- | --- | --- | ---: | ---: | ---: |
| $27\cdot2^{500}-1$ | `ucano_ucano` | $2^{512}$ | [__0.sym.s](27t2p500m1/fp2/montmul/ucano_ucano/single/sym/__0.sym.s) | [`1d82a2c6d542bff7`](27t2p500m1/fp2/montmul/ucano_ucano/single/opt/__0.opt.1d82a2c6d542bff7.s) | 838.823 / **839.206** / 839.399 | 349.838 | 2,260,403 |
| $27\cdot2^{500}-1$ | `ulazy2p_ucano` | $2^{512}$ | [__0.sym.s](27t2p500m1/fp2/montmul/ulazy2p_ucano/single/sym/__0.sym.s) | [`e3837eed088d7eea`](27t2p500m1/fp2/montmul/ulazy2p_ucano/single/opt/__0.opt.e3837eed088d7eea.s) | 842.784 / **843.517** / 843.819 | 351.620 | 2,280,614 |
| $17\cdot2^{664}-1$ | `ucano_ucano` | $2^{704}$ | [__0.sym.s](17t2p664m1/fp2/montmul/ucano_ucano/single/sym/__0.sym.s) | [`be5ba43a91fe4f40`](17t2p664m1/fp2/montmul/ucano_ucano/single/opt/__0.opt.be5ba43a91fe4f40.s) | 1416.798 / **1417.351** / 1417.628 | 590.831 | 2,452,939 |
| $17\cdot2^{664}-1$ | `ulazy2p_ucano` | $2^{704}$ | [__0.sym.s](17t2p664m1/fp2/montmul/ulazy2p_ucano/single/sym/__0.sym.s) | [`203036bbf4405205`](17t2p664m1/fp2/montmul/ulazy2p_ucano/single/opt/__0.opt.203036bbf4405205.s) | 1411.249 / **1411.792** / 1412.103 | 588.559 | 2,473,478 |

### Fp2 batch4 Montgomery baselines

Each `ulazy2p_ucano/batch4` call computes four independent Montgomery products.
Every input coefficient is in $[0,2p)$ and every result coefficient is in $[0,p)$.
The exact saved schedules passed the standalone oracle on Pi 5 and arm64 Docker.
Pi 5 timings use CPU 1 with 51 samples of one million calls and pinned, unscaled
hardware cycles. The per-product column divides the batch median by four.

| Modulus | Symbolic source | Scheduled assembly | Median cycles/batch | Median cycles/product | Batches tested per environment |
| --- | --- | --- | ---: | ---: | ---: |
| [`3t2p324m1`](3t2p324m1/fp2/montmul/ulazy2p_ucano/batch4/README.md) | [__0.sym.s](3t2p324m1/fp2/montmul/ulazy2p_ucano/batch4/sym/__0.sym.s) | [`794918404f067e73`](3t2p324m1/fp2/montmul/ulazy2p_ucano/batch4/opt/__0.opt.794918404f067e73.s) | 1319.714 | 329.929 | 536,031 |
| [`27t2p500m1`](27t2p500m1/fp2/montmul/ulazy2p_ucano/batch4/README.md) | [__0.sym.s](27t2p500m1/fp2/montmul/ulazy2p_ucano/batch4/sym/__0.sym.s) | [`8af1502d56222bf9`](27t2p500m1/fp2/montmul/ulazy2p_ucano/batch4/opt/__0.opt.8af1502d56222bf9.s) | 3388.900 | 847.225 | 573,479 |
| [`17t2p664m1`](17t2p664m1/fp2/montmul/ulazy2p_ucano/batch4/README.md) | [__0.sym.s](17t2p664m1/fp2/montmul/ulazy2p_ucano/batch4/sym/__0.sym.s) | [`8705ffca1e0a81a9`](17t2p664m1/fp2/montmul/ulazy2p_ucano/batch4/opt/__0.opt.8705ffca1e0a81a9.s) | 5660.654 | 1415.164 | 621,777 |

### Single and batch4 Montgomery mutation campaign

The starting artifacts in the following table are the controls for this
campaign. Each exact file passed the original suite again in the local
AArch64 Docker environment with GCC 13.3.0, GNU Assembler 2.42, glibc 2.39
and `-march=armv8-a`, and on the Pi 5 Cortex-A76 r4p1 with GCC 14.2.0-19,
GNU Assembler 2.44, glibc 2.41 and `-mcpu=cortex-a76`. The single and batch4 suites use two million random
products and 500,000 random batches respectively, in addition to their
field-specific edge and alias cases. The Pi repeated the controls on locked
CPU 1 from 08:14:54 to 08:20:13 UTC on November 22. Each run used the pinned,
unscaled user-mode hardware cycle counter for 51 samples of one million calls.
The performance governor held 2.4 GHz and all endpoint throttle readings were zero.
For subsequent comparisons, the Pi ran the complete suite the first time
it saw a given artifact SHA-256. Each timing pass verified the assembly
digest and reused that exact result. Every A/B/A timing sample was newly
measured. Docker ran the suite for each submitted candidate job, and
isolated `top/do` runs tested the selected package again on both systems.
An independent check traced incoming X19–X30 and low D8–D15 through
stack saves, register transfers, and every fixed loop iteration to
`RET`. It also checked the restored stack pointer. This includes kernels
that temporarily preserve two integer registers in separate SIMD lanes.

The arm64 Docker tests also placed each buffer between two inaccessible
pages. Eight combinations put the buffers at the first or last possible
address in a page. Another 512 combinations varied each buffer's
eight-byte alignment independently within a 64-byte cache line. Each
placement ran with disjoint buffers, output equal to either input,
equal inputs with separate output, and all three pointers equal.
The test made input-only pages read-only and compared the entire output
page with the Python-integer result and the surrounding sentinel bytes.
This gives 2,600 protected-page calls per schedule.

| Modulus | Starting single | Cases passed | Median cycles/product | Starting batch4 | Batches passed | Median cycles/batch |
| --- | --- | ---: | ---: | --- | ---: | ---: |
| `3t2p324m1` | [__9 · c7f8964947e7e146](3t2p324m1/fp2/montmul/ulazy2p_ucano/single/opt/__9.opt.c7f8964947e7e146.s) | 2,128,156 | 267.071 | [__0 · 794918404f067e73](3t2p324m1/fp2/montmul/ulazy2p_ucano/batch4/opt/__0.opt.794918404f067e73.s) | 536,031 | 1319.489 |
| `27t2p500m1` | [__4 · a43c785c222c4a9e](27t2p500m1/fp2/montmul/ulazy2p_ucano/single/opt/__4.opt.a43c785c222c4a9e.s) | 2,280,614 | 580.919 | [__0 · 8af1502d56222bf9](27t2p500m1/fp2/montmul/ulazy2p_ucano/batch4/opt/__0.opt.8af1502d56222bf9.s) | 573,479 | 3389.062 |
| `17t2p664m1` | [__8 · 4ff718374f3814b5](17t2p664m1/fp2/montmul/ulazy2p_ucano/single/opt/__8.opt.4ff718374f3814b5.s) | 2,473,478 | 1018.754 | [__0 · 8705ffca1e0a81a9](17t2p664m1/fp2/montmul/ulazy2p_ucano/batch4/opt/__0.opt.8705ffca1e0a81a9.s) | 621,777 | 5661.840 |

#### Selected Pi 5 implementations

The comparisons below use the exact opening artifact on both sides of each
selected schedule. The reduction is relative to the mean of those two
control medians. Each batch call produces four Fp2 products. All six
standalone defaults also passed their full C suites in isolated copies on
both platforms and completed a separate 51-sample hardware run on the Pi.
The table lists the most recent completed opening comparisons on November 22, 2026.

| Kernel | Selected artifact | Opening medians, cycles/call | Selected cycles/call | Cycles/product | Cycle reduction |
| --- | --- | ---: | ---: | ---: | ---: |
| [3t2p324m1 single](3t2p324m1/fp2/montmul/ulazy2p_ucano/single/README.md) | [__25](3t2p324m1/fp2/montmul/ulazy2p_ucano/single/opt/__25.opt.ef1c39b050bc0ff7.s) | 267.114 / 266.572 | 255.317 | 255.317 | 4.32% |
| [3t2p324m1 batch4](3t2p324m1/fp2/montmul/ulazy2p_ucano/batch4/README.md) | [__15](3t2p324m1/fp2/montmul/ulazy2p_ucano/batch4/opt/__15.opt.21c85092e4a203a2.s) | 1319.724 / 1319.202 | 989.706 | 247.427 | 24.99% |
| [27t2p500m1 single](27t2p500m1/fp2/montmul/ulazy2p_ucano/single/README.md) | [__9](27t2p500m1/fp2/montmul/ulazy2p_ucano/single/opt/__9.opt.02998e12d1ab9327.s) | 581.275 / 581.001 | 564.988 | 564.988 | 2.78% |
| [27t2p500m1 batch4](27t2p500m1/fp2/montmul/ulazy2p_ucano/batch4/README.md) | [__2](27t2p500m1/fp2/montmul/ulazy2p_ucano/batch4/opt/__2.opt.774a72ca7e55c076.s) | 3389.047 / 3388.701 | 2221.474 | 555.369 | 34.45% |
| [17t2p664m1 single](17t2p664m1/fp2/montmul/ulazy2p_ucano/single/README.md) | [__23](17t2p664m1/fp2/montmul/ulazy2p_ucano/single/opt/__23.opt.4c7826098b52f3d0.s) | 1018.656 / 1018.634 | 952.325 | 952.325 | 6.51% |
| [17t2p664m1 batch4](17t2p664m1/fp2/montmul/ulazy2p_ucano/batch4/README.md) | [__15](17t2p664m1/fp2/montmul/ulazy2p_ucano/batch4/opt/__15.opt.8b71fb5edbbaab6f.s) | 5658.947 / 5660.144 | 3721.433 | 930.358 | 34.25% |

The selected 326- and 669-bit batches expand all four products.
The 505-bit batch computes one product on each of four iterations.
In order of increasing modulus size, their linked AArch64 functions
occupy 9,740, 4,660 and 33,864 bytes, excluding section padding.
Tracing each function from entry through `RET` gives 2,435, 4,594
and 8,466 executed instructions per batch.

#### Arithmetic and dataflow experiments

All three initial batch4 ports retained four loop iterations. The 326-bit single
selects the corrected top limb before propagating the borrow. The 505-bit
single uses paired integer loads for the scalar Gauss factors. The 669-bit
single detects the carry across ten saturated low limbs with a balanced AND
tree. The owning kernel READMEs record the native test results, exact
artifact hashes, matched hardware measurements and retention decisions.

The first batch4 comparison isolates the single-product arithmetic inside
the fixed four-trip loop. The two controls bracket the port under one CPU 1
lock. Cycle reductions use the mean of the two control medians.

| Modulus | Port SHA-256 prefix | Control medians, cycles/batch | Port, cycles/batch | Port, cycles/product | Cycle reduction |
| --- | --- | ---: | ---: | ---: | ---: |
| [`3t2p324m1`](3t2p324m1/fp2/montmul/ulazy2p_ucano/batch4/README.md) | `6594d66097daadc2` | 1319.330 / 1319.283 | 1107.857 | 276.964 | 16.03% |
| [`27t2p500m1`](27t2p500m1/fp2/montmul/ulazy2p_ucano/batch4/README.md) | `db3bb2d2694808ef` | 3388.719 / 3388.703 | 2324.511 | 581.128 | 31.40% |
| [`17t2p664m1`](17t2p664m1/fp2/montmul/ulazy2p_ucano/batch4/README.md) | `089e3cb05a987248` | 5659.654 / 5660.110 | 4096.747 | 1024.187 | 27.62% |

Two starting points already existed elsewhere in the repository. The
ordinary 326-bit Fp2 batch decodes the next slot during the preceding
reduction, and full-width 512-bit multiplication shares loads between
integer words and NEON lanes using FMOV/INS.
[Ordinary Fp2 batch](3t2p324m1/fp2/modmul/batch4/README.md)
· [Full-width multiplication](../mull/512bits/README.md)

- The 326-bit batch reuses four radix-28 unpacking controls across all
  products. With matched schedules, the median dropped from 1069.077 and
  1068.689 in the controls to 1064.535 cycles/batch. Decoding the real
  input of the next product during the current product's final rotation
  lowered it to 1036.064 (259.016 per product) against 1064.493 and
  1064.642. Hoisting the 505-bit batch's single mask increased the
  median to 2352.499 against 2324.429 and 2326.914.
  [326-bit batch](3t2p324m1/fp2/montmul/ulazy2p_ucano/batch4/README.md)
  · [505-bit batch](27t2p500m1/fp2/montmul/ulazy2p_ucano/batch4/README.md)
- The 505-bit single uses twelve paired integer loads to replace 24
  transfers from NEON. It took 572.428 cycles/product against 580.745
  and 581.105. Porting the same loads into the four-trip 505-bit batch
  gave 2221.488 cycles/batch (555.372 per product) against 2324.421
  and 2324.460. The 326-bit single tested sharing three 16-byte input
  windows between both register files. That removed 48 bytes of load
  traffic and added six register transfers. It took 270.076 against
  267.098 and 267.035. These comparisons include the full call.
  [505-bit single](27t2p500m1/fp2/montmul/ulazy2p_ucano/single/README.md)
  · [326-bit single](3t2p324m1/fp2/montmul/ulazy2p_ucano/single/README.md)
- Moving input decoding across batch slots helps the 326-bit kernel.
  In the 505-bit kernel, decoding all 17 digits of the next real
  coefficient before completing the current slot took 2228.097
  cycles/batch against 2221.435 and 2221.918. Extending that predecode
  to all three boundaries of a fully expanded 505-bit batch reduced the
  executed instruction count from 4,590 to 4,580 and the stack frame
  from 160 to 144 bytes. The fully expanded `__12` measured 2245.498
  cycles per batch between two-slot controls at 2228.139 and 2228.137.
  Preloading the next native limbs at all three
  boundaries took 2400.619 cycles against 2221.484 and 2221.540 for
  the four-trip control. All four schedules execute 512 integer
  multiplications or multiply-adds and 1,224 SIMD widening operations per batch.
  At 669 bits, fixed
  pointers to later input slots replaced loads and extracts used to
  reconstruct unaligned windows. This reduced the two-slot version from
  4132.785 and 4132.964 to 4096.082 cycles/batch. A separate comparison
  with the smaller four-trip port was 4096.109 / 4096.007 / 4096.118.
  [505-bit batch](27t2p500m1/fp2/montmul/ulazy2p_ucano/batch4/README.md)
  · [669-bit batch](17t2p664m1/fp2/montmul/ulazy2p_ucano/batch4/README.md)
- The 326-bit batch also tested putting independent products into the
  two NEON lanes. Its native MUL, MADD and UMULH count fell from 268
  to 96 per batch. The SIMD widening multiply and accumulate count
  rose from 616 to 1152. The complete batch took 2083.680 cycles
  against the unrolled control at 1035.012 and 1035.018. The 505-bit
  variant folded a shared Gauss product for both outputs in each lane
  and eliminated scalar MUL and UMULH. Its batch took 2558.729 cycles
  against 2221.628 and 2221.526 for the mixed scalar/SIMD kernel.
  Transposing overlapping 15-byte windows before extracting the 30-bit
  digits removed 102 integer-to-SIMD transfers and 210 instructions from
  that two-lane implementation. It reads 96 additional bytes and uses
  the same 1,834 widening operations per batch. Its matched comparison
  was 2558.700 / 2504.650 / 2558.706 cycles per batch.
  [326-bit batch](3t2p324m1/fp2/montmul/ulazy2p_ucano/batch4/README.md)
  · [505-bit batch](27t2p500m1/fp2/montmul/ulazy2p_ucano/batch4/README.md)
- The 669-bit four-trip loop shares the sum of its two diagonal products
  when computing the imaginary coefficient as
  $(a_0+a_1)(b_0+b_1)-(a_0b_0+a_1b_1)$. A signed final reduction
  handles negative folded differences. This change saved 31.63 cycles
  per batch, with medians of 4096.094 / 4064.462 / 4096.088. Porting
  the same formulas back to single saved 4.13 cycles per product,
  with medians of 1018.745 / 1014.620 / 1018.751.
  [669-bit batch](17t2p664m1/fp2/montmul/ulazy2p_ucano/batch4/README.md)
  · [669-bit single](17t2p664m1/fp2/montmul/ulazy2p_ucano/single/README.md)
- The 326-bit single halved the redundant Gauss lift from $4p$ to $2p$
  by allowing signed radix-28 factors. Both kernels have 584 instructions.
  The signed version measured 268.613 cycles against 267.112 and 266.964.
  For a different, centered radix-30 design, replacing 20 explicit
  SSHR–ADD pairs with SSRA increased the median from 315.311 and 315.267
  to 330.850 cycles. A separate eight-column hardware probe measured
  equal latencies for the fused and split forms with one, four or eight
  widening products per column.
  [326-bit single](3t2p324m1/fp2/montmul/ulazy2p_ucano/single/README.md)
- The 326-bit four-slot body decodes both coefficients of the next left
  operand at each of the three slot boundaries. It measured 1021.050
  cycles/batch. The two-slot version took 1031.973 and 1031.938 in the
  same bracket. In a separate bracket against the opening four-trip
  kernel, it took 1020.835 cycles/batch, or 255.209 cycles/product.
  [326-bit batch](3t2p324m1/fp2/montmul/ulazy2p_ucano/batch4/README.md)
- The 505-bit single reuses the vector constant $27\cdot2^{20}$ from its
  bit-480 fold. One UMLAL applies it to the low remainder during the
  final rotation. Removing three instructions saved 2.80 cycles per
  call in the matched bracket, 567.726 / 565.024 / 567.913.
  [505-bit single](27t2p500m1/fp2/montmul/ulazy2p_ucano/single/README.md)
- The 669-bit search adapted the fused conditional negation from the
  256-bit integer multiplier to a three-word Karatsuba leaf. Using that
  leaf for the three scalar subproducts in the 326-bit single reduced
  the total native multiply-family count from 67 to 61. The function
  grew from 584 to 621 instructions and used 3.68% fewer cycles on the
  Pi, with medians of 267.009 / 257.180 / 267.026.
  In the unrolled 326-bit batch, the same leaves remove 24 native
  multiply-family instructions across four products. With both schedules
  decoding three next-slot coefficients early, the Pi measured
  1004.509 / 997.910 / 1004.612 cycles per batch, or 249.478 per product
  for the nested leaves.
  Applying the leaf to all three classic Gauss products in the 669-bit
  single reduced the native multiply-family count from 159 to 141.
  The Pi measured 1014.390 / 995.489 / 1014.453 cycles. A separate
  sign register keeps the still-live SIMD diagonal words intact.
  In the 669-bit batch, keeping the same eighteen-vector handoff and
  changing the integer leaves gave 4026.687 / 3948.565 / 4027.916
  cycles per batch, or 987.141 per product.
  [256-bit integer multiplier](../mull/256bits/README.md)
  · [326-bit single](3t2p324m1/fp2/montmul/ulazy2p_ucano/single/README.md)
  · [326-bit batch](3t2p324m1/fp2/montmul/ulazy2p_ucano/batch4/README.md)
  · [669-bit single](17t2p664m1/fp2/montmul/ulazy2p_ucano/single/README.md)
  · [669-bit batch](17t2p664m1/fp2/montmul/ulazy2p_ucano/batch4/README.md)
- The 505-bit single also tested 128-bit Karatsuba leaves in the shared
  Gauss product. The number of native MUL/UMULH pairs fell from 64 to 36,
  while transfers between integer and vector registers increased from 18
  to 90. The full kernel took 743.903 cycles between two runs of the
  selected version at 565.226 and 565.048. Using the same 128-bit leaves
  in the two-slot batch with the vector fold reduces native multiply-family
  instructions from 512 to 288 per batch. It adds 144 transfers in each
  direction between register files. That parent and its `__13` child
  measured 3771.507 / 3455.965 / 3772.648 cycles per batch. Both execute
  1,256 SIMD widening operations and use a 144-byte frame. A further split
  at 64 bits in `__14` lowers the native count to 216 per batch, with the
  same SIMD widening count. The direct `__13` / `__14` / `__13` medians
  were 3455.721 / 3355.804 / 3455.850 cycles per batch. Applying the
  128-bit split to the four-trip `__2` also removes 224 native multiply
  instructions and adds 388 executed instructions, including 144 extra
  transfers in each direction. In that layout the median rose to
  3221.527 cycles per batch between 2221.510 and 2221.649 for `__2`.
  [505-bit single](27t2p500m1/fp2/montmul/ulazy2p_ucano/single/README.md)
  · [505-bit batch](27t2p500m1/fp2/montmul/ulazy2p_ucano/batch4/README.md)
- Both the 326- and 669-bit kernels can fold at bit 320 using the
  shape of their respective moduli. For the 326-bit common product
  $L+2^{320}H$, the fold is $48L+H$. Computing $3L$, shifting it by
  four and adding $H$ removes ten native multiply-family instructions.
  Keeping the recursive scalar leaves fixed, two matched single runs
  saved 1.335 and 1.305 cycles. Applying the same change to the four-slot
  batch removed 40 native multiply-family instructions, added 12 instructions
  overall and saved 6.929 cycles per batch (997.823 / 990.934 / 997.902).
  In the 669-bit single, $Y=2^{320}$ and
  $K=17\cdot2^{24}$ satisfy $KY^2=p+1$. The new split leaves a whole
  64-bit word for the last Montgomery division. With recursive leaves,
  it took 959.357 cycles between 995.717 and 995.529 for the bit-332
  version. With ordinary native leaves and the same eighteen-vector
  batch handoff, moving the split to bit 320 removed 258 instructions.
  The two-slot loop measured 4027.939 / 3945.072 / 4028.585 cycles
  per batch, saving 83.19 cycles per four products. Keeping that split
  and handoff fixed, recursive native leaves cut the body's integer
  multiply-family instructions from 318 to 282. Both bodies contain
  864 SIMD widening multiplies or accumulates. Their matched medians
  were 3945.223 / 3799.609 / 3944.547 cycles per batch.
  [326-bit single](3t2p324m1/fp2/montmul/ulazy2p_ucano/single/README.md)
  · [326-bit batch](3t2p324m1/fp2/montmul/ulazy2p_ucano/batch4/README.md)
  · [669-bit single](17t2p664m1/fp2/montmul/ulazy2p_ucano/single/README.md)
  · [669-bit batch](17t2p664m1/fp2/montmul/ulazy2p_ucano/batch4/README.md)
- At 505 bits, both Gauss factors can retain their unnormalized
  radix-29 digits through the widening convolution. The largest derived
  accumulator bound, including the incoming carry and folded terms, is
  14,987,979,530,897,981,440. With the cut at bit 493 this version took
  587.720 cycles per single call against 564.908 and 564.959. The same
  arithmetic in a four-trip loop took 2370.047 cycles/batch against
  2221.485 and 2221.639. Its eighteen digits add 35 widening products
  to the seventeen-digit radix-30 convolution. Moving the cut to bit 464
  gives the same 1,201-instruction single kernel length and uses two native
  multiply-adds in the final rotation. Against the bit-493 parent, it
  took 594.687 cycles per single call between 588.287 and 587.828.
  The batch comparison measured 2369.580 / 2387.319 / 2369.567.
  [505-bit single](27t2p500m1/fp2/montmul/ulazy2p_ucano/single/README.md)
  · [505-bit batch](27t2p500m1/fp2/montmul/ulazy2p_ucano/batch4/README.md)
- Pairing the 505-bit unnormalized radix-29 digits reduces 324 widening
  multiplies to 243. With explicit ZIP1/ZIP2/ADD groups for the packed
  half sums, the whole single call took 660.361 cycles between 587.765
  and 587.753 for the original columns. Each low packed sum fits in
  32 bits. One pairwise 64-bit ADDP therefore replaces each of the
  81 three-instruction groups. This reduces the function from 1,414
  to 1,252 instructions. The two implementations of the paired columns
  measured 660.314 / 623.428 / 660.455 cycles per call.
  [505-bit single archives](27t2p500m1/fp2/montmul/ulazy2p_ucano/single/README.md#archived-assembly-cycle-counts)
- At 326 bits, splitting the nine longest widening accumulation chains
  in two preserves all 144 SIMD products and adds nine vector ADDs. With
  the opening native leaves, this took 267.875 cycles between 266.974
  and 266.534. With recursive native leaves and the shift/add fold, both
  matched runs favored the split chains, 255.946 / 255.079 / 255.999
  and 256.036 / 255.199 / 256.039 cycles per product. Applying the same
  split at all four slots to the 326-bit batch increased the cost from
  990.767 and 990.839 in the controls to 996.957 cycles per batch.
  The 505-bit version split its five central radix-30 columns. With all
  widening products preserved, single measured 567.557 / 572.045 /
  567.952 and batch4 measured 2221.608 / 2244.711 / 2221.677 cycles.
  [326-bit single sources and comparisons](3t2p324m1/fp2/montmul/ulazy2p_ucano/single/README.md)
  · [326-bit batch comparison](3t2p324m1/fp2/montmul/ulazy2p_ucano/batch4/README.md)
  · [505-bit single](27t2p500m1/fp2/montmul/ulazy2p_ucano/single/README.md)
  · [505-bit batch](27t2p500m1/fp2/montmul/ulazy2p_ucano/batch4/README.md)
- In the 669-bit single, processing two radix-28 columns together lets
  each SIMD lane pass a carry once per 56 bits. This halves the number
  of dependent carry steps. Merging the even and odd columns adds 33
  instructions across the three Gauss products. With the same input
  factors and scalar arithmetic, the medians were 1014.516 / 1046.504 /
  1014.380 cycles per product. The same carry grouping in the 326-bit
  four-trip batch saved 4.551 cycles against its original inner loop
  (1068.708 / 1064.217 / 1068.827). Against the compact loop with
  hoisted constants, it measured 1064.243 / 1064.244 / 1064.326.
  [669-bit single](17t2p664m1/fp2/montmul/ulazy2p_ucano/single/README.md)
  · [326-bit batch](3t2p324m1/fp2/montmul/ulazy2p_ucano/batch4/README.md)
- At 326 bits, taking $B=2^{27}$ places the prime boundary at $B^{12}$.
  Paired low and high raw columns are combined as $3T_j+T_{j+12}$
  before eleven adjacent carry steps. Its single-product implementation
  measured 312.360 cycles against 257.333 and 257.400 for the nested
  scalar-leaf kernel. The complete call includes the SIMD fold and the
  final division by $2^{60}$.
  [326-bit single](3t2p324m1/fp2/montmul/ulazy2p_ucano/single/README.md)
- Grouping neighboring radix-28 digits in pairs gives three inner products
  for each pair of pairs. The even-even, odd-odd and sum products recover
  both convolution columns. With the same nested scalar leaves, the 326-bit
  single replaces 144 SIMD widening multiplies with 108. The complete
  schedule grows from 621 to 638 instructions and takes 284.752 cycles
  against 257.252 and 257.148 for the original columns.
  At 669 bits, the same grouping uses ADDP to form paired radix-30 sums.
  With the bit-320 split and plain native leaves, the two-slot batch body
  goes from 864 to 648 widening operations, adds 36 ADDPs and keeps
  all 318 native multiply-family instructions. It measures 3945.878 /
  3938.159 / 3945.115 cycles per batch. The 30 extra static instructions
  therefore save 7.338 cycles relative to the mean control.
  [326-bit single](3t2p324m1/fp2/montmul/ulazy2p_ucano/single/README.md)
  · [669-bit paired batch source](17t2p664m1/fp2/montmul/ulazy2p_ucano/batch4/sym/__13.sym.s)
- In the 669-bit bit-332 fold, the imaginary diagonal $D$ is subtracted in
  both output coefficients. Offsetting it once by $256p+2^{40}$ makes both
  numerators positive and supplies the bias needed by the quotient. This
  removes two carry chains and 20 instructions. The matched classic Gauss
  kernels measured 1014.561 / 1005.010 / 1014.455 cycles per product.
  The bit-320 version instead computes $2^{32}p+2^{64}-F(D)$ once, where
  $F$ denotes the fold. Both results can use this positive complement
  with the same word-aligned Montgomery division. On the selected
  recursive leaves this removed 13 instructions and took 952.346 cycles
  between controls at 959.397 and 959.383.
  [Derivation, input bounds and measured assembly](17t2p664m1/fp2/montmul/ulazy2p_ucano/single/README.md)
- The fully expanded 669-bit batch combines that shared complement with
  paired radix-30 SIMD products. Relative to the four-slot `__14`, this
  keeps all 564 integer multiply-family instructions, reduces SIMD widening
  operations from 1,728 to 1,296, and adds 72 pairwise additions. Both
  schedules execute the same number of loads and stores. The two changes
  together measured 3779.434 / 3721.862 / 3778.058 cycles per batch,
  saving 56.884 cycles per four products against the mean control.
  [669-bit batch comparison](17t2p664m1/fp2/montmul/ulazy2p_ucano/batch4/README.md)
- In the 505-bit batch, $2^{28}p+2^{32}-F(D)$ supplies both output
  rotations. Interleaving the native bit-480 fold with the two SIMD
  diagonals removes a serial Montgomery reduction and the reconstruction
  of its quotient. Against the raw-diagonal parent, this combination
  grew from 1,156 to 1,185 static instructions and reduced the batch
  median from 3,552.081 and 3,552.463 in the controls to 3,296.492.
  [505-bit batch sources and comparison](27t2p500m1/fp2/montmul/ulazy2p_ucano/batch4/README.md)

#### Prescribed-output carry checks

An additional arm64 Docker check exercises rare canonical output boundaries
with dense input limbs. For a chosen result $Z$ and a nonzero random $A$,
Python integer arithmetic constructs $B=RZ\overline A/(a_0^2+a_1^2)$
in the field. The expected bytes are precisely the canonical encoding of
$Z$. The test tries all 16 ways to add $p$ to the four input coefficients,
then checks disjoint output, `out == a`, and `out == b`. Single and batch4
receive the same shuffled individual products, with four different inputs
per batch.

Output coefficients include $0,1,2,p-2,p-1$ and values within two of
$2^j$ or $p-2^j$ for $j=28,29,30,56,60$, every multiple of 64 through
the modulus exponent, the half exponent and the exponent itself.
The stream digest covers each pair of little-endian
Fp2 inputs followed by its expected Fp2 output, before alias repetitions.
To reproduce the stream with Python 3.11.9, use `random.Random(0xA7600000 + k)`
for $p=c2^k-1$. Reduce the boundary coefficients modulo $p$ and sort
the unique results as $v_0,\ldots,v_{n-1}$. For each $v_i$, set the real
output to $v_i$ and visit imaginary outputs $0,p-1,v_i,v_{n-1-i}$ in that
order. Draw both coefficients of $A$ with `randrange(1, p)` for each
output pair, visit lift masks 0 through 15 in real/imaginary order for
$A$ then $B$, and finish with one `shuffle` of the complete list.

| Modulus | Target coefficients | Products per alias | Input and expected-output stream SHA-256 |
| --- | ---: | ---: | --- |
| `3t2p324m1` | 125 | 8,000 | `206aca6fe17f0b8a7c1d1a6432f389f5d415b00515b00988e89d32755d109355` |
| `27t2p500m1` | 145 | 9,280 | `611ecd9fca3422e83f73c3b50add571e4b62da45f9acdb08ee3f2954e7a4b6ce` |
| `17t2p664m1` | 175 | 11,200 | `0df91fb0b3e90f5e30c354ac3af1ff4a1977119d315d7bde7d2559402eb71bb5` |

#### Input digits near signed and unsigned carry limits

A second Docker stream supplies 8,192 directed Fp2 products per modulus.
It tiles the low $k$ bits with 28-, 29-, 30- or 31-bit digits for
$p=c2^k-1$. For digit base $B$, the patterns include repeated $B-1$,
$B-2$, $B/2-1$, $B/2$ and $B/2+1$, alternating extrema, and a mixture of
both signed boundaries. Tiling starts at bit zero or restarts at $k/2$.
High limbs vary independently of the low pattern. Input pairs include
equal coefficients, differences of one, and complements about $p-1$.
All 16 input lift masks run under each of the three output alias modes.
Python integers compute the expected real and imaginary residues with
the modular inverse of $R$.

To reproduce the stream, visit $B=2^{28},2^{29},2^{30},2^{31}$ in order.
With $h=B/2$, the eight low-to-high digit patterns are $(B-1)$, $(B-2)$,
$(h-1)$, $(h)$, $(h+1)$, $(B-1,0)$, $(0,B-1)$ and $(h-1,h+1,B-1,0)$.
For cuts $s=k,k/2$, fill the low $s$ bits with repetitions of pattern
$i$ and the next $k-s$ bits with its reverse. Write $X_i(t)$ for that
integer plus $t2^k$, reduced modulo $p$, with pattern indices modulo
eight. For $i=0,\ldots,7$ and $t=0,c-1$ in that order, take
$x=X_i(t)$, $y=X_{i+1}(t)$ and $z=X_{i+3}(c-1-t)$. The four input
quartets are $(x,x,y,y)$, $(x,y,x,y)$, $(x,x+1,z,z-1)$ and
$(x,p-1-x,z,p-1-z)$. Reduce each entry modulo $p$, visit lift masks
0 through 15, then shuffle the entire stream with
`random.Random(0xA7601000 + k)`. The byte encoding matches the table above.

| Modulus | SHA-256 of shuffled inputs and expected outputs |
| --- | --- |
| `3t2p324m1` | `6031cd1a68da8e2478588199512d72d614414b7a7e388531d8f9748512b54291` |
| `27t2p500m1` | `39c9d87489cacbea2609d9f6749212a52ff6b97c269aa53f185826d3aae4facb` |
| `17t2p664m1` | `13c9c21f1335a68e4ed0c322fcdbe669aa90767b2af7f4337385919facd390e0` |

In the 669-bit paired batch, the low 320 bits of each real input occupy
twelve radix-30 digit positions with zero padding at the top. For each paired column, let $P$
sum the even-even products, $H$ the odd-odd products and $Z$ the
products of the corresponding even-plus-odd sums. In this stream,
992 input products had at least one column with $Z\ge 2^{64}$ in the
real diagonal's low-half multiplication. Across the 1,504 such columns
the largest $Z$ was 23,058,430,049,187,266,580. Subtracting $P$ and
$H$ modulo $2^{64}$ recovered the exact cross term in every column.
Both paired schedules passed all 8,192 products in all three alias modes.
[Two-slot batch](17t2p664m1/fp2/montmul/ulazy2p_ucano/batch4/opt/__13.opt.dc5808f27493f805.s)
· [Four-slot batch](17t2p664m1/fp2/montmul/ulazy2p_ucano/batch4/opt/__15.opt.8b71fb5edbbaab6f.s)

For the 326-bit field, a separate stream repeats the same construction at
$B=2^{27}$. Twelve such digits end exactly at bit 324. The 2,048 products
give 2,048 single calls or 512 batch calls for each alias mode. Using the
same shuffle seed, the stream SHA-256 is
`cca1efdbc2fd42ecec1c89d5dfb3658cd7871a829863bc11a594dc426364edf0`.

Two smaller input streams exercise arithmetic cases found during the search.
Both use the same 16 lift masks, little-endian encoding, shuffle seed and
three output alias modes as the digit tests. Each expected result comes
from a full Python integer product multiplied by $R^{-1}$ modulo $p$.

- At 505 bits use $u=2^{493}-1$. The first input tuple $(u,0,u,0)$
  makes the paired radix-29 sum-product accumulator wrap. Follow it
  with $(u,1,u,v)$ for $v=0,1,127,128,129$, covering small imaginary
  diagonal products. The 96-product stream digest is
  `cc06c7ce26f1733426b3f3144dfc5a2f5244ecae4e5be6f899a1bb5ae53191e9`.
- At 669 bits set $r=(-R)\bmod p$. Start with $(0,0,0,0)$,
  $(1,0,r,r)$ and $(0,1,1,1)$. The second tuple gives $p-1$ in both
  output coefficients. For $k=320,332$, append $(0,1,1,t)$ and
  $(1,0,1,t)$ where $t=2^{2k}-1$. These cases exercise signed
  differences across the two splits. Finish with $(1,1,1,2^{64}-2^{32}+d)$
  for $d=-1,0,1$. The 160-product stream digest is
  `38df52f2b52ab56c5a48987298eed0e17be4a20c8dc3b4a01ddaa537e756b5ed`.

The 505-bit batch also tests the borrow from the low word of
$2^{28}p+2^{32}-F(a_1b_1)$. Its constant has low 32 bits
`0xf0000000`. The target low words are 0, 1, `0xefffffff`,
`0xf0000000`, `0xf0000001` and `0xffffffff`.
For each target $t$, write $t=2^{20}q+h$ with $0\le h<2^{20}$.
Choose $a_1=1$ and $b_1=2^{480}h+(q\,27^{-1}\bmod 4096)$. The low
32 bits of $F(a_1b_1)$ then equal $t$. In that order, try $a_0$
and $b_0$ independently in $(1,p-1)$ and all sixteen lift masks.
The complement schedule, its raw-diagonal parent and the selected
four-trip loop passed the 384 products in arm64 Docker with all three
aliases. The shuffled input and expected-output stream SHA-256 is
`c3277fed7299ba7744c120c4f5696de13fb2308d3abb164d156f4af49b7fd8f1`.
[Fold and numerator bounds](27t2p500m1/fp2/montmul/ulazy2p_ucano/batch4/README.md)

The 669-bit word-aligned fold has a 64-bit borrow boundary at
$T=2^{64}-2^{32}$ in $2^{32}p+2^{64}-F(a_1b_1)$. With $Y=2^{320}$,
choose $a_1=Y$ and $b_1=tY$. The low and cross products vanish, so the
folded diagonal is exactly $t$. Use $t=0,1,T-1,T,T+1,2^{64}-1$, take
each real coefficient from $(1,p-1)$, then apply the same sixteen lifts
and shuffle as above. The word-aligned single and batch4 schedules,
including the single's shared complement, passed all 384 products in
arm64 Docker with all three aliases. The stream SHA-256 is
`5c145715f255647838d1ac29f4321bfcc2fcbebdc7cee09934ad5b2e83b1be4d`.
[Single complement](17t2p664m1/fp2/montmul/ulazy2p_ucano/single/README.md)
· [Four-product implementations](17t2p664m1/fp2/montmul/ulazy2p_ucano/batch4/README.md)

## Ordinary-residue coverage baselines

Each `__0` schedule passed the independent oracle in arm64 Docker and
on the Raspberry Pi 5. Measurements used 51 pinned, unscaled hardware
cycle samples of one million calls on Cortex-A76 CPU 1. The owning
READMEs link each exact artifact and give the run conditions.

| Modulus | Kernel | Median cycles/call | Median ns/call | Cases per build |
| --- | --- | ---: | ---: | ---: |
| `17t2p664m1` | [`fp/modmul`](17t2p664m1/fp/modmul/README.md) | 568.718 | 237.064 | 2,458,542 |
| `17t2p664m1` | [`fp2/modmul/single`](17t2p664m1/fp2/modmul/single/README.md) | 1698.863 | 708.213 | 2,458,543 |
| `17t2p664m1` | [`fp2/modmul/batch4`](17t2p664m1/fp2/modmul/batch4/README.md) | 6847.815 (1711.954 cycles/product) | 2854.739 | 2,458,543 |
| `17t2p664m1` | [`fp/modmul_u64`](17t2p664m1/fp/modmul_u64/README.md) | 143.000 | 59.618 | 2,050,482 |
| `17t2p664m1` | [`fp/modsqr`](17t2p664m1/fp/modsqr/README.md) | 567.304 | 236.472 | 2,008,335 |
| `17t2p664m1` | [`fp/modmadd`](17t2p664m1/fp/modmadd/README.md) | 578.605 | 241.188 | 2,469,607 |
| `27t2p500m1` | [`fp/modmul_u64`](27t2p500m1/fp/modmul_u64/README.md) | 99.836 | 41.613 | 2,044,474 |
| `27t2p500m1` | [`fp/modsqr`](27t2p500m1/fp/modsqr/README.md) | 364.438 | 151.919 | 2,012,659 |
| `27t2p500m1` | [`fp/modmadd`](27t2p500m1/fp/modmadd/README.md) | 373.733 | 155.791 | 2,281,871 |

## Apple M4 Montgomery measurements

### Apple M4 P-core PMU method

The native runner measures cycles and retired instructions with the
per-thread `thread_selfcounts` interface. The timing thread
requests user-interactive QoS. It retries intervals with E-core
activity, missing P-core counts, or a P-core retired-instruction count
that deviates from the target's baseline by more than the greater of
0.1% and 128 instructions. The current runner initializes that baseline
with the median of three P-core observations. The benchmark reports the
empty call separately. Its per-call measurements include the input
traversal, indirect call, kernel, and stores. Each target warms up on
20,000 calls over 256 deterministic inputs.
[Measurement code](3t2p324m1/fp2/montsqr/ulazy2p_ucano/single/top/common/benchmark_m4.c)

`FEEDBACK=1` uses each output as the next input in place.
The selection benchmark uses independent calls. From the repository root,
this command tests and times one exact saved archive.

```sh
REPS=51 CALLS=32768 \
  gf/3t2p324m1/fp2/montsqr/ulazy2p_ucano/single/top/apple-m4-pcore/do \
  gf/3t2p324m1/fp2/montsqr/ulazy2p_ucano/single/opt/__12.opt.011803990305a443.s
```

To compare the archives in one `opt/` directory, run the package's
`common/benchmark_m4.py --compare-all` with a reference archive.
The paired benchmark defaults to 51 rounds and 50,000 calls per leg.

#### P-core sampling across interfaces

Each archive ran for 41 accepted rounds. A leg used 32,768 calls for
single operations or 16,384 calls for batch4.

| Field | Operation and tested archive | PMU cycles/call | PMU IQR / median |
| --- | --- | ---: | ---: |
| 326-bit | [`montmul/single`](3t2p324m1/fp2/montmul/ulazy2p_ucano/single/opt/__25.opt.ef1c39b050bc0ff7.s) | 90.867 | 0.416% |
| 326-bit | [`montmul/batch4`](3t2p324m1/fp2/montmul/ulazy2p_ucano/batch4/opt/__15.opt.21c85092e4a203a2.s) | 363.601 | 0.406% |
| 326-bit | [`montsqr/single`](3t2p324m1/fp2/montsqr/ulazy2p_ucano/single/opt/__12.opt.011803990305a443.s) | 72.333 | 0.519% |
| 505-bit | [`montmul/single`](27t2p500m1/fp2/montmul/ulazy2p_ucano/single/opt/__23.opt.188b4d9380c6b47f.s) | 161.688 | 0.478% |
| 505-bit | [`montmul/batch4`](27t2p500m1/fp2/montmul/ulazy2p_ucano/batch4/opt/__2.opt.774a72ca7e55c076.s) | 749.956 | 0.811% |
| 505-bit | [`montsqr/single`](27t2p500m1/fp2/montsqr/ulazy2p_ucano/single/opt/__14.opt.b43c94160b59ba50.s) | 129.544 | 0.352% |
| 669-bit | [`montmul/single`](17t2p664m1/fp2/montmul/ulazy2p_ucano/single/opt/__23.opt.4c7826098b52f3d0.s) | 388.923 | 0.315% |
| 669-bit | [`montmul/batch4`](17t2p664m1/fp2/montmul/ulazy2p_ucano/batch4/opt/__15.opt.8b71fb5edbbaab6f.s) | 1520.999 | 0.821% |
| 669-bit | [`montsqr/single`](17t2p664m1/fp2/montsqr/ulazy2p_ucano/single/opt/__11.opt.40af08d02622aefc.s) | 222.304 | 0.256% |

### Apple M4 P-core schedule selection

SLOTHY generated one Apple M4 P-core schedule from each of 163 retained
symbolic sources. The schedules cover `ulazy2p_ucano` single multiplication,
single square, and batch4 multiplication for the 326-, 505-, and 669-bit fields.
The 163 new and 176 earlier archives all passed the existing independent
arithmetic oracle and AAPCS64 tests natively before ranking. Native builds
used Apple Clang 21.0.0, LLD 21.1.1 with `--no-relax`, LLVM objcopy
23.1.3, and verified the original linked bytes in the Mach-O executables.
The measurement host was an Apple M4 running macOS 27.0.1 (26A434).

Each interface ran its complete archive in one process, with the same
deterministic input stream and 4 KiB-aligned images. The first comparison
ran 15 shuffled rounds. Within each round, the control ran immediately
before and after each candidate. An archive's matched score is the
median of its per-bracket ratio of candidate cycles to mean control
cycles, multiplied by the pooled median control cost. Each leg
contained 32,768 calls for single operations or 16,384 for batch4.

The finalist list included the opening standalone selection, the three
screen leaders, all schedules within 1.25% of the overall leader, and
all schedules within 0.75% of the leader in each generation group.
The finalists ran in two fresh panels of 51 rounds. The comparison used
the best earlier archive from the screen as the first control, then
reversed link order and used the first panel's leader as control. Legs
started at 131,072 calls for single operations and 65,536 for batch4.
When the P-core filter could not fill a panel at that length, the
runner halved the number of calls and repeated it. An additional
71-round panel remeasured close contests and changes from the screen
leader. Combined costs use
the geometric mean of the finalist panels' matched PMU cycles per call.

The 326-bit single-product and square comparisons used the
three-observation baseline. The other comparisons initialized from
the first accepted interval.
The P-core activity filter and retired-count tolerance were shared.

The new schedules led in 326-bit single multiplication, 505-bit
single square, and 505-bit batch4 multiplication. The signed saving is
the reduction in PMU cycles from the best earlier schedule to the best
new P-core schedule. Each batch4 call returns four products.
All nine `top/do` packages passed their native correctness suites in
isolated copies outside the checkout. Each then ran nine P-core PMU
samples with 32,768 calls for single operations or 16,384 for batch4.

| Field | Interface | Archive survey selection | Earlier best cycles/call | New P-core best cycles/call | P-core saving |
| --- | --- | --- | ---: | ---: | ---: |
| `3t2p324m1` | `montmul/single` | [`__19 · 27a3af0c`](3t2p324m1/fp2/montmul/ulazy2p_ucano/single/opt/__19.opt.27a3af0caa9c4722.s) | [88.017](3t2p324m1/fp2/montmul/ulazy2p_ucano/single/opt/__14.opt.5d46bba6d8da4c0f.s) | [87.457](3t2p324m1/fp2/montmul/ulazy2p_ucano/single/opt/__19.opt.27a3af0caa9c4722.s) | +0.64% |
| `3t2p324m1` | `montmul/batch4` | [`__9 · 8d656f3d`](3t2p324m1/fp2/montmul/ulazy2p_ucano/batch4/top/apple-m4-pcore/__9.opt.8d656f3dc757e98b.s) | [349.380](3t2p324m1/fp2/montmul/ulazy2p_ucano/batch4/opt/__9.opt.8d656f3dc757e98b.s) | [353.213](3t2p324m1/fp2/montmul/ulazy2p_ucano/batch4/opt/__12.opt.cdbb8e906b5dd81f.s) | -1.10% |
| `3t2p324m1` | `montsqr/single` | [`__12 · 01180399`](3t2p324m1/fp2/montsqr/ulazy2p_ucano/single/opt/__12.opt.011803990305a443.s) | [72.395](3t2p324m1/fp2/montsqr/ulazy2p_ucano/single/opt/__12.opt.011803990305a443.s) | [72.947](3t2p324m1/fp2/montsqr/ulazy2p_ucano/single/opt/__12.opt.56c6e0759365984f.s) | -0.76% |
| `27t2p500m1` | `montmul/single` | [`__23 · 188b4d93`](27t2p500m1/fp2/montmul/ulazy2p_ucano/single/opt/__23.opt.188b4d9380c6b47f.s) | [161.616](27t2p500m1/fp2/montmul/ulazy2p_ucano/single/opt/__23.opt.188b4d9380c6b47f.s) | [164.204](27t2p500m1/fp2/montmul/ulazy2p_ucano/single/opt/__23.opt.d220ab6f99ff3752.s) | -1.60% |
| `27t2p500m1` | `montmul/batch4` | [`__2 · d22c79de`](27t2p500m1/fp2/montmul/ulazy2p_ucano/batch4/top/apple-m4-pcore/__2.opt.d22c79deb3a7b7b3.s) | [745.652](27t2p500m1/fp2/montmul/ulazy2p_ucano/batch4/opt/__12.opt.57f2525fcdd741d2.s) | [744.472](27t2p500m1/fp2/montmul/ulazy2p_ucano/batch4/opt/__2.opt.d22c79deb3a7b7b3.s) | +0.16% |
| `27t2p500m1` | `montsqr/single` | [`__14 · 242edde6`](27t2p500m1/fp2/montsqr/ulazy2p_ucano/single/opt/__14.opt.242edde6111f5a0a.s) | [129.553](27t2p500m1/fp2/montsqr/ulazy2p_ucano/single/opt/__14.opt.b43c94160b59ba50.s) | [128.441](27t2p500m1/fp2/montsqr/ulazy2p_ucano/single/opt/__14.opt.242edde6111f5a0a.s) | +0.86% |
| `17t2p664m1` | `montmul/single` | [`__21 · 3153bea3`](17t2p664m1/fp2/montmul/ulazy2p_ucano/single/opt/__21.opt.3153bea3f96260a4.s) | [389.311](17t2p664m1/fp2/montmul/ulazy2p_ucano/single/opt/__21.opt.3153bea3f96260a4.s) | [390.945](17t2p664m1/fp2/montmul/ulazy2p_ucano/single/opt/__21.opt.23624b6103ebd151.s) | -0.42% |
| `17t2p664m1` | `montmul/batch4` | [`__14 · 07029129`](17t2p664m1/fp2/montmul/ulazy2p_ucano/batch4/top/apple-m4-pcore/__14.opt.07029129cce5de93.s) | [1493.837](17t2p664m1/fp2/montmul/ulazy2p_ucano/batch4/opt/__14.opt.07029129cce5de93.s) | [1512.299](17t2p664m1/fp2/montmul/ulazy2p_ucano/batch4/opt/__10.opt.dfb8d34765ab2b42.s) | -1.24% |
| `17t2p664m1` | `montsqr/single` | [`__11 · 40af08d0`](17t2p664m1/fp2/montsqr/ulazy2p_ucano/single/opt/__11.opt.40af08d02622aefc.s) | [222.396](17t2p664m1/fp2/montsqr/ulazy2p_ucano/single/opt/__11.opt.40af08d02622aefc.s) | [226.048](17t2p664m1/fp2/montsqr/ulazy2p_ucano/single/opt/__11.opt.6a5083546ae0d7d1.s) | -1.64% |

[Full PMU results, archive digests, and test counts](m4-pmu-ulazy2p.csv)

### Apple M4 single-call mutation search

The archive survey selections above served as the controls for six
single-call Fp2 multiplication and squaring comparisons.
The final 669-bit square comparison also included Cortex-A76 schedules.
The accepted archives passed static ABI and memory-access checks and the
existing arm64 macOS oracles, including two million random inputs per
archive, boundary values, exact aliases, and callee-saved register
preservation. The runners verified the original linked instruction bytes.

Each selected schedule was compared with its opening archive in at
least two independently linked panels with swapped controls or layout.
Each finalist panel used 51 to 101 rounds of independent calls and
131,072 calls per leg. The table uses geometric means of the per-panel
matched scores.

The counts for tried and timed sources use distinct symbolic instruction
streams. Multiple schedules of a timed source contribute one source to
that column.

| Field and interface | Sources tried / timed | Sources retained | Mutation search selection | Opening → selected PMU cycles/call | PMU saving |
| --- | ---: | ---: | --- | ---: | ---: |
| [326-bit multiplication](3t2p324m1/fp2/montmul/ulazy2p_ucano/single/README.md#archived-assembly-cycle-counts) | 15 / 13 | 1 | [`__26`](3t2p324m1/fp2/montmul/ulazy2p_ucano/single/opt/__26.opt.889788493107889a.s) | 87.259 → 86.989 | 0.310% |
| [326-bit squaring](3t2p324m1/fp2/montsqr/ulazy2p_ucano/single/README.md#archived-assembly-cycle-counts) | 22 / 16 | 1 | [`__13`](3t2p324m1/fp2/montsqr/ulazy2p_ucano/single/opt/__13.opt.110b8ec77529de5e.s) | 72.350 → 71.916 | 0.600% |
| [505-bit multiplication](27t2p500m1/fp2/montmul/ulazy2p_ucano/single/README.md#archived-assembly-cycle-counts) | 19 / 15 | 1 | [`__25`](27t2p500m1/fp2/montmul/ulazy2p_ucano/single/opt/__25.opt.089be702c60e6075.s) | 161.734 → 159.991 | 1.077% |
| [505-bit squaring](27t2p500m1/fp2/montsqr/ulazy2p_ucano/single/README.md#archived-assembly-cycle-counts) | 26 / 18 | 2 | [`__16`](27t2p500m1/fp2/montsqr/ulazy2p_ucano/single/opt/__16.opt.1844534391df89d6.s) | 128.301 → 126.495 | 1.408% |
| [669-bit multiplication](17t2p664m1/fp2/montmul/ulazy2p_ucano/single/README.md#archived-assembly-cycle-counts) | 19 / 8 | 1 | [`__24`](17t2p664m1/fp2/montmul/ulazy2p_ucano/single/opt/__24.opt.2b962bb61d413dc9.s) | 388.719 → 344.606 | 11.348% |
| [669-bit squaring](17t2p664m1/fp2/montsqr/ulazy2p_ucano/single/README.md#archived-assembly-cycle-counts) | 34 / 20 | 1 | [`__12`](17t2p664m1/fp2/montsqr/ulazy2p_ucano/single/opt/__12.opt.1aefd9f79252e433.s) | 222.346 → 221.475 | 0.392% |

In total, 104 archives from 90 distinct sources passed correctness and
the timing comparison. Seven of the 135 attempted sources were retained.
Each selected archive became the macOS default in its independent
`top/do` package at the end of that search. The benchmark accepts a saved
archive as an argument so that readers can time the same assembly.
[Apple M4 P-core benchmark](#apple-m4-p-core-pmu-method)

### SQIsign ARM64 comparison on Apple M4

The comparison uses SQIsign commit
[`f417ebd4c2c3`](https://github.com/SQISign/the-sqisign/commit/f417ebd4c2c336ad6a9feb6f9255f95fc03acc41)
and the six macOS selections from the mutation search above. Both use the
same primes, little-endian limb order and Montgomery radices
$2^{384}$, $2^{512}$, and $2^{704}$. SQIsign's published
arithmetic uses coefficients in $[0,2^{\mathrm{bitlength}(p)})$.
The local contract accepts $[0,2p)$ and returns $[0,p)$.
[SQIsign ARM64 generator](https://github.com/SQISign/the-sqisign/blob/f417ebd4c2c336ad6a9feb6f9255f95fc03acc41/scripts/gen_fp/gen_fp_asm_arm64.py)

The canonical-output comparison keeps SQIsign's scalar product and
word-by-word Montgomery reduction and adds one sparse-prime normalization
to each result before its store. The same bounds on its intermediate
folds hold for inputs below $2p$ for these three primes. The exact
canonical assembly passed the original local suites with two million
random inputs per interface, plus boundary, exact alias and ABI tests.
The published images were checked in their own coefficient range and
compared modulo $p$. All timed functions used their exact linked
instruction bytes.

Both workloads start with the same deterministic inputs from the common
coefficient range. Independent calls use a 256-input bank. Dependent
calls alternate the two destination buffers for multiplication and square
in place. The latter pattern matches the dependency of SQIsign's Fp2
benchmark. [Upstream Fp2 benchmark](https://github.com/SQISign/the-sqisign/blob/f417ebd4c2c336ad6a9feb6f9255f95fc03acc41/src/gf/gfx/test/bench_fp2.c#L70-L102)

Each score is the geometric mean of two matched Apple M4 P-core PMU
panels with the reference and link order swapped. The first panel used
51 rounds and 65,536 calls per leg, and the second used 71 rounds and
32,768 calls per leg. Both 669-bit square feedback panels used 71
rounds of 32,768 calls to obtain accepted P-core intervals.

| Field and interface | Independent local | Independent SQIsign | Independent SQIsign canonical | Dependent local | Dependent SQIsign | Dependent SQIsign canonical |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| 326-bit multiplication | 87.016 | 119.156 | 125.889 | 137.103 | 133.379 | 143.237 |
| 326-bit squaring | 72.001 | 74.474 | 76.409 | 120.279 | 76.902 | 89.662 |
| 505-bit multiplication | 159.917 | 193.424 | 203.138 | 197.599 | 204.542 | 215.805 |
| 505-bit squaring | 126.615 | 113.984 | 117.600 | 162.498 | 117.444 | 131.569 |
| 669-bit multiplication | 345.425 | 337.479 | 351.757 | 345.272 | 344.797 | 363.827 |
| 669-bit squaring | 221.894 | 199.691 | 206.602 | 231.522 | 200.096 | 218.101 |

All three local multiplications led the canonical-output comparison.
SQIsign's canonical-output square led all dependent workloads and the
505-bit and 669-bit independent workloads. Its fused square computes
$(a+b)(a-b+2p)$ and $2ab$ as two scalar Montgomery products.
Each product streams one input limb per iteration. With
$p+1$ concentrated in the top limb and $-p^{-1} \bmod 2^{64}=1$,
one widening product updates the upper two limbs before the low limb
retires. This keeps the reduction alongside the product and avoids
forming a separate full-width intermediate product.
[ARM64 row and reduction macros](https://github.com/SQISign/the-sqisign/blob/f417ebd4c2c336ad6a9feb6f9255f95fc03acc41/scripts/gen_fp/gen_fp_asm_arm64.py#L450-L518)

#### Spill-free scalar squares

The local CIOS squares hold the streamed sums and doubles in vector
registers, then reload the imaginary coefficient before the first
output store. The Montgomery reduction and canonicalization operate in
GPRs. Each exact archive passed the family oracle and static memory
audit. Apple M4 P-core PMU measurements determined the selections
among the Cortex-A76 schedules.

The final comparison starts from the full local lazy range and includes
the canonical-output SQIsign image. For each workload it uses two
71-round panels of 32,768 calls per leg, with swapped references
and link order. The figures are matched PMU cycles per call.

| Field | Retained source | Independent old → scalar | Independent SQIsign canonical | Dependent old → scalar | Dependent SQIsign canonical |
| --- | --- | ---: | ---: | ---: | ---: |
| [326-bit](3t2p324m1/fp2/montsqr/ulazy2p_ucano/single/README.md#archived-assembly-cycle-counts) | [`__14`](3t2p324m1/fp2/montsqr/ulazy2p_ucano/single/sym/__14.sym.s) | 71.826 → 79.915 | 76.332 | 119.909 → 95.585 | 89.736 |
| [505-bit](27t2p500m1/fp2/montsqr/ulazy2p_ucano/single/README.md#archived-assembly-cycle-counts) | [`__17`](27t2p500m1/fp2/montsqr/ulazy2p_ucano/single/sym/__17.sym.s) | 126.395 → 121.600 | 117.428 | 162.154 → 137.656 | 131.371 |
| [669-bit](17t2p664m1/fp2/montsqr/ulazy2p_ucano/single/README.md#archived-assembly-cycle-counts) | [`__13`](17t2p664m1/fp2/montsqr/ulazy2p_ucano/single/sym/__13.sym.s) | 221.379 → 208.864 | 206.130 | 231.305 → 223.068 | 217.938 |

At the time of this comparison, the macOS defaults selected the scalar
archive for the 505-bit and 669-bit squares and the SIMD archive for the
326-bit square. The retained 326-bit scalar archive is available for
dependent calls. The [standalone benchmark table](#fp2-montgomery-standalone-benchmarks)
links to the current per-core selections.
[326-bit standalone package](3t2p324m1/fp2/montsqr/ulazy2p_ucano/single/top/README.md)
· [505-bit standalone package](27t2p500m1/fp2/montsqr/ulazy2p_ucano/single/top/README.md)
· [669-bit standalone package](17t2p664m1/fp2/montsqr/ulazy2p_ucano/single/top/README.md)

### Feedback timing on Apple M4

Set `FEEDBACK=1` in the native runner or a native `top/do` package to time
dependent calls. Each timed batch starts from the same deterministic input
and uses each output as the next first operand in place. Multiplication
cycles through the existing deterministic second operands. Seed setup
occurs before the timed interval. Independent calls remain the
default workload. [Native timing code](3t2p324m1/fp2/montsqr/ulazy2p_ucano/single/top/common/benchmark_m4.c)

```sh
FEEDBACK=1 REPS=31 CALLS=32768 \
  gf/3t2p324m1/fp2/montsqr/ulazy2p_ucano/single/top/apple-m4-pcore/do \
  gf/3t2p324m1/fp2/montsqr/ulazy2p_ucano/single/opt/__12.opt.011803990305a443.s
```

## Next baseline group

The first `p377` group targets the six-limb BLS12-377 base field.
Start with `fp/modmul` and `fp2/modmul/single`, then add
`fp2/montmul/ucano_ucano/single` and `fp2/montmul/ulazy2p_ucano/single`.
Its Fp2 polynomial is $X^2+5$ and its Montgomery radix is $2^{384}$.
Each kernel follows the same tested and measured `__0` delivery contract.
