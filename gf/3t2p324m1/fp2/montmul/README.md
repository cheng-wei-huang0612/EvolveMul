# Fp2 Montgomery multiplication

The modulus is $p=3\cdot 2^{324}-1$ and the Montgomery radix is $R=2^{384}$.
An Fp2 element stores two six-limb unsigned little-endian coefficients in
the order $a_0,a_1$ for $a_0+a_1i$, with $i^2=-1$. A coefficient representing
$x$ is congruent to $xR$ modulo $p$.

Each directory name gives the input contract followed by the output contract.
The bounds apply independently to each coefficient of each operand.

Each element occupies 96 bytes. The single call processes one element in each
buffer. The batch call processes four consecutive elements. Buffers are
eight-byte aligned and may have identical start addresses or be disjoint.
Under AAPCS64 `x0`, `x1`, and `x2` point to the output and the two inputs.

The two single-product lazy-input contracts with canonical output export
`fe3t2p324m1_xp2a1_montmul_ulazy_ucano`. Select one at link time according
to the caller's input bound.
The previous generator flag `--ulazy-ucano` and optimizer family
`3t2p324m1_xp2a1_montmul_ulazy_ucano` resolve to the full-width variant.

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
| [`ucano_ucano/single`](ucano_ucano/single/README.md#abi) | `void fe3t2p324m1_xp2a1_montmul(uint64_t out[12], const uint64_t a[12], const uint64_t b[12]);` | 96 bytes per buffer | $[0,p)$ per coefficient with $R=2^{384}$ | $ABR^{-1}\bmod p$, output coefficient in $[0,p)$ |
| [`ulazy2p_ucano/batch4`](ulazy2p_ucano/batch4/README.md#abi) | `void fe3t2p324m1_xp2a1_montmul4_ulazy2p_ucano(uint64_t out[48], const uint64_t a[48], const uint64_t b[48]);` | 384 bytes per buffer (4 slots) | $[0,2p)$ per coefficient with $R=2^{384}$ | $A_jB_jR^{-1}\bmod p$, output coefficient in $[0,p)$ |
| [`ulazy2p_ucano/single`](ulazy2p_ucano/single/README.md#abi) | `void fe3t2p324m1_xp2a1_montmul_ulazy_ucano(uint64_t out[12], const uint64_t a[12], const uint64_t b[12]);` | 96 bytes per buffer | $[0,2p)$ per coefficient with $R=2^{384}$ | $ABR^{-1}\bmod p$, output coefficient in $[0,p)$ |
| [`ulazy2p_ulazy2p/single`](ulazy2p_ulazy2p/single/README.md#abi) | `void fe3t2p324m1_xp2a1_montmul_ulazy2p_ulazy2p(uint64_t out[12], const uint64_t a[12], const uint64_t b[12]);` | 96 bytes per buffer | $[0,2p)$ per coefficient with $R=2^{384}$ | $ABR^{-1}\bmod p$, output coefficient in $[0,2p)$ |
| [`ulazy384_ucano/single`](ulazy384_ucano/single/README.md#abi) | `void fe3t2p324m1_xp2a1_montmul_ulazy_ucano(uint64_t out[12], const uint64_t a[12], const uint64_t b[12]);` | 96 bytes per buffer | $[0,2^{384})$ per coefficient with $R=2^{384}$ | $ABR^{-1}\bmod p$, output coefficient in $[0,p)$ |
