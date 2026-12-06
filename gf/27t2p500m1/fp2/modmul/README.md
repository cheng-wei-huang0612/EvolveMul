# Fp2 modular multiplication

Both kernels operate in $\mathbb F_p[X]/(X^2+1)$ on canonical coefficients.
The batch entry multiplies four corresponding pairs of Fp2 elements.

## Implementation contracts

The entry points use AAPCS64. Arguments use consecutive registers starting at `x0` in
the listed order. Buffers are eight-byte aligned and may have identical start addresses
or be disjoint. Inputs must be readable and the output writable for the full buffer
size. The output is computed from the values at entry. Input-only buffers and
callee-saved state are preserved.

Here $p$ denotes the modulus of the linked implementation. Its ABI section specifies the
modulus, limb layout, and call conditions.

| Implementation | C prototype | Buffer size | Preconditions | Postconditions |
| --- | --- | --- | --- | --- |
| [`batch4`](batch4/README.md#abi) | `void fe27t2p500m1_xp2a1_mul4(uint64_t out[64], const uint64_t a[64], const uint64_t b[64]);` | 512 bytes per buffer (4 slots) | $[0,p)$ per coefficient | $A_jB_j\bmod p$, output coefficient in $[0,p)$ |
| [`single`](single/README.md#abi) | `void fe27t2p500m1_xp2a1_mul(uint64_t out[16], const uint64_t a[16], const uint64_t b[16]);` | 128 bytes per buffer | $[0,p)$ per coefficient | $AB\bmod p$, output coefficient in $[0,p)$ |
