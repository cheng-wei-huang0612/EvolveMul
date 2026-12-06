# Field modulo 27 × 2^500 − 1

The 505-bit prime is $q=27\cdot 2^{500}-1$.

## Prime-field operations

Each prime-field element occupies eight little-endian `uint64_t` limbs
and stores a value in $[0,q)$. Field buffers are eight-byte aligned and
may have identical starts or be disjoint.

The entry points use AAPCS64. Arguments use consecutive registers starting at `x0` in
the listed order. The `mul_u64` entries take `b` by value. Buffers are eight-byte
aligned and may have identical start addresses or be disjoint. Inputs must be readable
and the output writable for the full buffer size. The output is computed from the values
at entry. Input-only buffers and callee-saved state are preserved.

Here $p$ denotes the modulus of the linked implementation. Its ABI section specifies the
modulus, limb layout, and call conditions.

| Implementation | C prototype | Buffer size | Preconditions | Postconditions |
| --- | --- | --- | --- | --- |
| [`fp/modmadd`](fp/modmadd/README.md#abi) | `void fe27t2p500m1_madd(uint64_t out[8], const uint64_t a[8], const uint64_t b[8], const uint64_t c[8]);` | 64 bytes per buffer | $[0,p)$ per field element | $AB+C\bmod p$, output field element in $[0,p)$ |
| [`fp/modmul`](fp/modmul/README.md#abi) | `void fe27t2p500m1_mul(uint64_t out[8], const uint64_t a[8], const uint64_t b[8]);` | 64 bytes per buffer | $[0,p)$ per field element | $AB\bmod p$, output field element in $[0,p)$ |
| [`fp/modmul_u64`](fp/modmul_u64/README.md#abi) | `void fe27t2p500m1_mul_u64(uint64_t out[8], const uint64_t a[8], uint64_t b);` | 64 bytes per buffer | $[0,p)$ per field element, plus any `uint64_t` scalar `b` | $AB\bmod p$, output field element in $[0,p)$ |
| [`fp/modsqr`](fp/modsqr/README.md#abi) | `void fe27t2p500m1_sqr(uint64_t out[8], const uint64_t a[8]);` | 64 bytes per buffer | $[0,p)$ per field element | $A^2\bmod p$, output field element in $[0,p)$ |
## Quadratic extension

The quadratic extension is $\mathbb F_q[X]/(X^2+1)$, with $i^2=-1$.
Each 128-byte element stores the constant coefficient followed by the
coefficient of $i$. Each coefficient occupies eight little-endian `uint64_t`
limbs. Buffers are aligned to eight bytes and may have identical start
addresses or be disjoint.

The entry points use AAPCS64. Arguments use consecutive registers starting at `x0` in
the listed order. Buffers are eight-byte aligned and may have identical start addresses
or be disjoint. Inputs must be readable and the output writable for the full buffer
size. The output is computed from the values at entry. Input-only buffers and
callee-saved state are preserved.

Here $p$ denotes the modulus of the linked implementation. Its ABI section specifies the
modulus, limb layout, and call conditions.

| Implementation | C prototype | Buffer size | Preconditions | Postconditions |
| --- | --- | --- | --- | --- |
| [`fp2/modmul/batch4`](fp2/modmul/batch4/README.md#abi) | `void fe27t2p500m1_xp2a1_mul4(uint64_t out[64], const uint64_t a[64], const uint64_t b[64]);` | 512 bytes per buffer (4 slots) | $[0,p)$ per coefficient | $A_jB_j\bmod p$, output coefficient in $[0,p)$ |
| [`fp2/modmul/single`](fp2/modmul/single/README.md#abi) | `void fe27t2p500m1_xp2a1_mul(uint64_t out[16], const uint64_t a[16], const uint64_t b[16]);` | 128 bytes per buffer | $[0,p)$ per coefficient | $AB\bmod p$, output coefficient in $[0,p)$ |
| [`fp2/montmul/ucano_ucano/single`](fp2/montmul/ucano_ucano/single/README.md#abi) | `void fe27t2p500m1_xp2a1_montmul(uint64_t out[16], const uint64_t a[16], const uint64_t b[16]);` | 128 bytes per buffer | $[0,p)$ per coefficient with $R=2^{512}$ | $ABR^{-1}\bmod p$, output coefficient in $[0,p)$ |
| [`fp2/montmul/ulazy2p_ucano/batch4`](fp2/montmul/ulazy2p_ucano/batch4/README.md#abi) | `void fe27t2p500m1_xp2a1_montmul4_ulazy2p_ucano(uint64_t out[64], const uint64_t a[64], const uint64_t b[64]);` | 512 bytes per buffer (4 slots) | $[0,2p)$ per coefficient with $R=2^{512}$ | $A_jB_jR^{-1}\bmod p$, output coefficient in $[0,p)$ |
| [`fp2/montmul/ulazy2p_ucano/single`](fp2/montmul/ulazy2p_ucano/single/README.md#abi) | `void fe27t2p500m1_xp2a1_montmul_ulazy2p_ucano(uint64_t out[16], const uint64_t a[16], const uint64_t b[16]);` | 128 bytes per buffer | $[0,2p)$ per coefficient with $R=2^{512}$ | $ABR^{-1}\bmod p$, output coefficient in $[0,p)$ |
| [`fp2/montmul/ulazy2p_ulazy2p/single`](fp2/montmul/ulazy2p_ulazy2p/single/README.md#abi) | `void fe27t2p500m1_xp2a1_montmul_ulazy2p_ulazy2p(uint64_t out[16], const uint64_t a[16], const uint64_t b[16]);` | 128 bytes per buffer | $[0,2p)$ per coefficient with $R=2^{512}$ | $ABR^{-1}\bmod p$, output coefficient in $[0,2p)$ |
| [`fp2/montsqr/ulazy2p_ucano/single`](fp2/montsqr/ulazy2p_ucano/single/README.md#abi) | `void fe27t2p500m1_xp2a1_montsqr_ulazy2p_ucano(uint64_t out[16], const uint64_t a[16]);` | 128 bytes per buffer | $[0,2p)$ per coefficient with $R=2^{512}$ | $A^2R^{-1}\bmod p$, output coefficient in $[0,p)$ |
| [`fp2/montsqr/ulazy2p_ulazy2p/single`](fp2/montsqr/ulazy2p_ulazy2p/single/README.md#abi) | `void fe27t2p500m1_xp2a1_montsqr_ulazy2p_ulazy2p(uint64_t out[16], const uint64_t a[16]);` | 128 bytes per buffer | $[0,2p)$ per coefficient with $R=2^{512}$ | $A^2R^{-1}\bmod p$, output coefficient in $[0,2p)$ |
