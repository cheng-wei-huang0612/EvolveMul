# Fp2 Montgomery multiplication

The modulus is $p=27\cdot 2^{500}-1$ and the Montgomery radix is $R=2^{512}$.
An element of $\mathbb F_p[X]/(X^2+1)$ stores the coefficients of $1$ and
$i$ in that order, where $i^2=-1$. Each coefficient consists of eight
little-endian `uint64_t` limbs. A coefficient representing $x$ is congruent
to $xR$ modulo $p$.

The bounds apply independently to each coefficient of each operand. One
element occupies 128 bytes. Each buffer is eight-byte aligned and holds one
element for the single call or four consecutive elements for the batch call.
Under AAPCS64 `x0`, `x1`, and `x2` point to the output and inputs. Each pair of
buffers may have identical start addresses or be disjoint. Within each
element the kernel loads both inputs before storing either output coefficient.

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
| [`ucano_ucano/single`](ucano_ucano/single/README.md#abi) | `void fe27t2p500m1_xp2a1_montmul(uint64_t out[16], const uint64_t a[16], const uint64_t b[16]);` | 128 bytes per buffer | $[0,p)$ per coefficient with $R=2^{512}$ | $ABR^{-1}\bmod p$, output coefficient in $[0,p)$ |
| [`ulazy2p_ucano/batch4`](ulazy2p_ucano/batch4/README.md#abi) | `void fe27t2p500m1_xp2a1_montmul4_ulazy2p_ucano(uint64_t out[64], const uint64_t a[64], const uint64_t b[64]);` | 512 bytes per buffer (4 slots) | $[0,2p)$ per coefficient with $R=2^{512}$ | $A_jB_jR^{-1}\bmod p$, output coefficient in $[0,p)$ |
| [`ulazy2p_ucano/single`](ulazy2p_ucano/single/README.md#abi) | `void fe27t2p500m1_xp2a1_montmul_ulazy2p_ucano(uint64_t out[16], const uint64_t a[16], const uint64_t b[16]);` | 128 bytes per buffer | $[0,2p)$ per coefficient with $R=2^{512}$ | $ABR^{-1}\bmod p$, output coefficient in $[0,p)$ |
| [`ulazy2p_ulazy2p/single`](ulazy2p_ulazy2p/single/README.md#abi) | `void fe27t2p500m1_xp2a1_montmul_ulazy2p_ulazy2p(uint64_t out[16], const uint64_t a[16], const uint64_t b[16]);` | 128 bytes per buffer | $[0,2p)$ per coefficient with $R=2^{512}$ | $ABR^{-1}\bmod p$, output coefficient in $[0,2p)$ |

## Baseline arithmetic

For stored operands $(a_0,a_1)$ and $(b_0,b_1)$, set $s=1$ for canonical
inputs and $s=2$ for lazy inputs. The three unsigned products are

$$
C=a_1(b_0-b_1+sp),\qquad D=(a_0-a_1+sp)b_0,\qquad E=(a_0+a_1)b_1.
$$

Radix-$2^{29}$ SIMD lanes accumulate adjacent convolution columns.
Montgomery reduction of $C+D$ and $C+E$ returns the constant and $i$
coefficients, respectively. Both dividends are below $3s^2p^2$.

Write $W=2^{64}$ and $p+1=KW^7$, with $K=27\cdot 2^{52}$. For each
dividend $T=RH+L$, the negated inverse of $p$ modulo $R$ is $1+KW^7$.
The Montgomery multiplier $m=L(1+KW^7)\bmod R$ shares its low seven limbs
with $L$. Let $e$ be the carry when forming the top limb of $m$.
The unreduced result is $(T+mp)/R=H+\lfloor Km/W\rfloor+e$. Since
$12p<R$, this value is below $2p$. The lazy-output baseline returns this
value. Canonical-output baselines finish with a branch-free subtraction
and conditional selection.

The lazy-input rewrites also use radix-$2^{30}$ digits. The bit-480 fold
feeds low digits into the upper product columns before the final
Montgomery correction. The single and four-product searches also tested
unnormalized radix-$2^{29}$ digits with folds at bits 493 and 464.
[Single-product cycle counts](ulazy2p_ucano/single/README.md#archived-assembly-cycle-counts)
· [Four-product cycle counts](ulazy2p_ucano/batch4/README.md#archived-assembly-cycle-counts)
