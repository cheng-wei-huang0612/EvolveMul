# Field modulo 17 × 2^664 − 1

The 669-bit prime is $p=17\cdot 2^{664}-1$.

## Prime-field operations

Each element occupies 88 bytes in eleven little-endian `uint64_t`
limbs. Field inputs and outputs are in $[0,p)$. Buffers are eight-byte
aligned and may have identical starts or be disjoint.

The entry points use AAPCS64. Arguments use consecutive registers starting at `x0` in
the listed order. The `mul_u64` entries take `b` by value. Buffers are eight-byte
aligned and may have identical start addresses or be disjoint. Inputs must be readable
and the output writable for the full buffer size. The output is computed from the values
at entry. Input-only buffers and callee-saved state are preserved.

Here $p$ denotes the modulus of the linked implementation. Its ABI section specifies the
modulus, limb layout, and call conditions.

| Implementation | C prototype | Buffer size | Preconditions | Postconditions |
| --- | --- | --- | --- | --- |
| [`fp/modmadd`](fp/modmadd/README.md#abi) | `void fe17t2p664m1_madd(uint64_t out[11], const uint64_t a[11], const uint64_t b[11], const uint64_t c[11]);` | 88 bytes per buffer | $[0,p)$ per field element | $AB+C\bmod p$, output field element in $[0,p)$ |
| [`fp/modmul`](fp/modmul/README.md#abi) | `void fe17t2p664m1_mul(uint64_t out[11], const uint64_t a[11], const uint64_t b[11]);` | 88 bytes per buffer | $[0,p)$ per field element | $AB\bmod p$, output field element in $[0,p)$ |
| [`fp/modmul_u64`](fp/modmul_u64/README.md#abi) | `void fe17t2p664m1_mul_u64(uint64_t out[11], const uint64_t a[11], uint64_t b);` | 88 bytes per buffer | $[0,p)$ per field element, plus any `uint64_t` scalar `b` | $AB\bmod p$, output field element in $[0,p)$ |
| [`fp/modsqr`](fp/modsqr/README.md#abi) | `void fe17t2p664m1_sqr(uint64_t out[11], const uint64_t a[11]);` | 88 bytes per buffer | $[0,p)$ per field element | $A^2\bmod p$, output field element in $[0,p)$ |
## Quadratic extension

Since $p\equiv 3\pmod 4$, the polynomial $X^2+1$ defines the quadratic
extension with $i^2=-1$.
An element occupies 176 bytes aligned to eight bytes and stores the two
unsigned coefficients in the order $a_0,a_1$. Each coefficient occupies
eleven little-endian `uint64_t` limbs.

The entry points use AAPCS64. Arguments use consecutive registers starting at `x0` in
the listed order. Buffers are eight-byte aligned and may have identical start addresses
or be disjoint. Inputs must be readable and the output writable for the full buffer
size. The output is computed from the values at entry. Input-only buffers and
callee-saved state are preserved.

Here $p$ denotes the modulus of the linked implementation. Its ABI section specifies the
modulus, limb layout, and call conditions.

| Implementation | C prototype | Buffer size | Preconditions | Postconditions |
| --- | --- | --- | --- | --- |
| [`fp2/modmul/batch4`](fp2/modmul/batch4/README.md#abi) | `void fe17t2p664m1_xp2a1_mul4(uint64_t out[88], const uint64_t a[88], const uint64_t b[88]);` | 704 bytes per buffer (4 slots) | $[0,p)$ per coefficient | $A_jB_j\bmod p$, output coefficient in $[0,p)$ |
| [`fp2/modmul/single`](fp2/modmul/single/README.md#abi) | `void fe17t2p664m1_xp2a1_mul(uint64_t out[22], const uint64_t a[22], const uint64_t b[22]);` | 176 bytes per buffer | $[0,p)$ per coefficient | $AB\bmod p$, output coefficient in $[0,p)$ |
| [`fp2/montmul/ucano_ucano/single`](fp2/montmul/ucano_ucano/single/README.md#abi) | `void fe17t2p664m1_xp2a1_montmul(uint64_t out[22], const uint64_t a[22], const uint64_t b[22]);` | 176 bytes per buffer | $[0,p)$ per coefficient with $R=2^{704}$ | $ABR^{-1}\bmod p$, output coefficient in $[0,p)$ |
| [`fp2/montmul/ulazy2p_ucano/batch4`](fp2/montmul/ulazy2p_ucano/batch4/README.md#abi) | `void fe17t2p664m1_xp2a1_montmul4_ulazy2p_ucano(uint64_t out[88], const uint64_t a[88], const uint64_t b[88]);` | 704 bytes per buffer (4 slots) | $[0,2p)$ per coefficient with $R=2^{704}$ | $A_jB_jR^{-1}\bmod p$, output coefficient in $[0,p)$ |
| [`fp2/montmul/ulazy2p_ucano/single`](fp2/montmul/ulazy2p_ucano/single/README.md#abi) | `void fe17t2p664m1_xp2a1_montmul_ulazy2p_ucano(uint64_t out[22], const uint64_t a[22], const uint64_t b[22]);` | 176 bytes per buffer | $[0,2p)$ per coefficient with $R=2^{704}$ | $ABR^{-1}\bmod p$, output coefficient in $[0,p)$ |
| [`fp2/montmul/ulazy2p_ulazy2p/single`](fp2/montmul/ulazy2p_ulazy2p/single/README.md#abi) | `void fe17t2p664m1_xp2a1_montmul_ulazy2p_ulazy2p(uint64_t out[22], const uint64_t a[22], const uint64_t b[22]);` | 176 bytes per buffer | $[0,2p)$ per coefficient with $R=2^{704}$ | $ABR^{-1}\bmod p$, output coefficient in $[0,2p)$ |
| [`fp2/montsqr/ulazy2p_ucano/single`](fp2/montsqr/ulazy2p_ucano/single/README.md#abi) | `void fe17t2p664m1_xp2a1_montsqr_ulazy2p_ucano(uint64_t out[22], const uint64_t a[22]);` | 176 bytes per buffer | $[0,2p)$ per coefficient with $R=2^{704}$ | $A^2R^{-1}\bmod p$, output coefficient in $[0,p)$ |
| [`fp2/montsqr/ulazy2p_ulazy2p/single`](fp2/montsqr/ulazy2p_ulazy2p/single/README.md#abi) | `void fe17t2p664m1_xp2a1_montsqr_ulazy2p_ulazy2p(uint64_t out[22], const uint64_t a[22]);` | 176 bytes per buffer | $[0,2p)$ per coefficient with $R=2^{704}$ | $A^2R^{-1}\bmod p$, output coefficient in $[0,2p)$ |
## Primality certificate

In $(\mathbb Z/p\mathbb Z)[i]$ with $i^2=-1$, set $u=(12+5i)/13$.
The denominator is invertible, $u$ has norm one, and binary exponentiation
gives $u^{(p+1)/2}=-1$. For any prime divisor $\ell$ of $p$, this identity
forces the order of $u$ modulo $\ell$ to be divisible by $2^{664}$.
The norm-one group modulo $\ell$ has order $\ell-1$ when $X^2+1$ splits
and $\ell+1$ when it is irreducible. Hence $\ell\ge 2^{664}-1>\sqrt p$,
which proves primality.
