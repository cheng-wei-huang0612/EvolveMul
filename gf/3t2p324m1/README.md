# Field modulo 3 × 2^324 − 1

The 326-bit prime is $p=3M-1$, with $M=2^{324}$. A prime-field element
uses six little-endian `uint64_t` limbs.

## Prime-field operations

The caller provides canonical unsigned field inputs in $[0,p)$. The output
is the least nonnegative residue.

The entry points use AAPCS64. Arguments use consecutive registers starting at `x0` in
the listed order. The `mul_u64` entries take `b` by value. Buffers are eight-byte
aligned and may have identical start addresses or be disjoint. Inputs must be readable
and the output writable for the full buffer size. The output is computed from the values
at entry. Input-only buffers and callee-saved state are preserved.

Here $p$ denotes the modulus of the linked implementation. Its ABI section specifies the
modulus, limb layout, and call conditions.

| Implementation | C prototype | Buffer size | Preconditions | Postconditions |
| --- | --- | --- | --- | --- |
| [`fp/modmadd`](fp/modmadd/README.md#abi) | `void fe3t2p324m1_madd(uint64_t out[6], const uint64_t a[6], const uint64_t b[6], const uint64_t c[6]);` | 48 bytes per buffer | $[0,p)$ per field element | $AB+C\bmod p$, output field element in $[0,p)$ |
| [`fp/modmul`](fp/modmul/README.md#abi) | `void fe3t2p324m1_mul(uint64_t out[6], const uint64_t a[6], const uint64_t b[6]);` | 48 bytes per buffer | $[0,p)$ per field element | $AB\bmod p$, output field element in $[0,p)$ |
| [`fp/modmul_u64`](fp/modmul_u64/README.md#abi) | `void fe3t2p324m1_mul_u64(uint64_t out[6], const uint64_t a[6], uint64_t b);` | 48 bytes per buffer | $[0,p)$ per field element, plus any `uint64_t` scalar `b` | $AB\bmod p$, output field element in $[0,p)$ |
| [`fp/modsqr`](fp/modsqr/README.md#abi) | `void fe3t2p324m1_sqr(uint64_t out[6], const uint64_t a[6]);` | 48 bytes per buffer | $[0,p)$ per field element | $A^2\bmod p$, output field element in $[0,p)$ |
AAPCS64 registers `x0` and `x1` hold the `out` and `A` pointers. Register `x2`
holds the `B` pointer or the full word value when present. For multiply-add,
`x3` holds the `C` pointer. Each 48-byte buffer is 8-byte aligned. The output
buffer may be identical to any input buffer or disjoint from it. Input loads
precede output stores. The kernels use straight-line AArch64 instructions and fixed-offset memory accesses.

## Quadratic extension

The quadratic extension is $\mathbb F_p[X]/(X^2+1)$, with $i^2=-1$.
Each 96-byte element stores the constant coefficient followed by the
coefficient of $i$. Each coefficient occupies six little-endian `uint64_t`
limbs. Buffers are aligned to eight bytes
and may have identical start addresses or be disjoint.

The entry points use AAPCS64. Arguments use consecutive registers starting at `x0` in
the listed order. Buffers are eight-byte aligned and may have identical start addresses
or be disjoint. Inputs must be readable and the output writable for the full buffer
size. The output is computed from the values at entry. Input-only buffers and
callee-saved state are preserved.

Here $p$ denotes the modulus of the linked implementation. Its ABI section specifies the
modulus, limb layout, and call conditions.

| Implementation | C prototype | Buffer size | Preconditions | Postconditions |
| --- | --- | --- | --- | --- |
| [`fp2/modmul/batch4`](fp2/modmul/batch4/README.md#abi) | `void fe3t2p324m1_xp2a1_mul4(uint64_t out[48], const uint64_t a[48], const uint64_t b[48]);` | 384 bytes per buffer (4 slots) | $[0,p)$ per coefficient | $A_jB_j\bmod p$, output coefficient in $[0,p)$ |
| [`fp2/modmul/single`](fp2/modmul/single/README.md#abi) | `void fe3t2p324m1_xp2a1_mul(uint64_t out[12], const uint64_t a[12], const uint64_t b[12]);` | 96 bytes per buffer | $[0,p)$ per coefficient | $AB\bmod p$, output coefficient in $[0,p)$ |
| [`fp2/montmul/ucano_ucano/single`](fp2/montmul/ucano_ucano/single/README.md#abi) | `void fe3t2p324m1_xp2a1_montmul(uint64_t out[12], const uint64_t a[12], const uint64_t b[12]);` | 96 bytes per buffer | $[0,p)$ per coefficient with $R=2^{384}$ | $ABR^{-1}\bmod p$, output coefficient in $[0,p)$ |
| [`fp2/montmul/ulazy2p_ucano/batch4`](fp2/montmul/ulazy2p_ucano/batch4/README.md#abi) | `void fe3t2p324m1_xp2a1_montmul4_ulazy2p_ucano(uint64_t out[48], const uint64_t a[48], const uint64_t b[48]);` | 384 bytes per buffer (4 slots) | $[0,2p)$ per coefficient with $R=2^{384}$ | $A_jB_jR^{-1}\bmod p$, output coefficient in $[0,p)$ |
| [`fp2/montmul/ulazy2p_ucano/single`](fp2/montmul/ulazy2p_ucano/single/README.md#abi) | `void fe3t2p324m1_xp2a1_montmul_ulazy_ucano(uint64_t out[12], const uint64_t a[12], const uint64_t b[12]);` | 96 bytes per buffer | $[0,2p)$ per coefficient with $R=2^{384}$ | $ABR^{-1}\bmod p$, output coefficient in $[0,p)$ |
| [`fp2/montmul/ulazy2p_ulazy2p/single`](fp2/montmul/ulazy2p_ulazy2p/single/README.md#abi) | `void fe3t2p324m1_xp2a1_montmul_ulazy2p_ulazy2p(uint64_t out[12], const uint64_t a[12], const uint64_t b[12]);` | 96 bytes per buffer | $[0,2p)$ per coefficient with $R=2^{384}$ | $ABR^{-1}\bmod p$, output coefficient in $[0,2p)$ |
| [`fp2/montmul/ulazy384_ucano/single`](fp2/montmul/ulazy384_ucano/single/README.md#abi) | `void fe3t2p324m1_xp2a1_montmul_ulazy_ucano(uint64_t out[12], const uint64_t a[12], const uint64_t b[12]);` | 96 bytes per buffer | $[0,2^{384})$ per coefficient with $R=2^{384}$ | $ABR^{-1}\bmod p$, output coefficient in $[0,p)$ |
| [`fp2/montsqr/ulazy2p_ucano/single`](fp2/montsqr/ulazy2p_ucano/single/README.md#abi) | `void fe3t2p324m1_xp2a1_montsqr_ulazy2p_ucano(uint64_t out[12], const uint64_t a[12]);` | 96 bytes per buffer | $[0,2p)$ per coefficient with $R=2^{384}$ | $A^2R^{-1}\bmod p$, output coefficient in $[0,p)$ |
| [`fp2/montsqr/ulazy2p_ulazy2p/single`](fp2/montsqr/ulazy2p_ulazy2p/single/README.md#abi) | `void fe3t2p324m1_xp2a1_montsqr_ulazy2p_ulazy2p(uint64_t out[12], const uint64_t a[12]);` | 96 bytes per buffer | $[0,2p)$ per coefficient with $R=2^{384}$ | $A^2R^{-1}\bmod p$, output coefficient in $[0,2p)$ |
## Primality certificate

In the ring $(\mathbb{Z}/p\mathbb{Z})[s]/(s^2-5)$, the element $u=9+4s$
has norm 1. The following calculation checks $u^{3\cdot 2^{323}}=-1$.

```python
p = 3 * 2**324 - 1

def multiply(u, v):
    a, b = u
    c, d = v
    return (a*c + 5*b*d) % p, (a*d + b*c) % p

u = (9, 4)
t = multiply(multiply(u, u), u)
for _ in range(323):
    t = multiply(t, t)
assert t == (p - 1, 0)
```

For every prime divisor $\ell$ of $p$, reduction gives an element whose
order is divisible by $2^{324}$. Since $p$ is coprime to 10, the norm-one
group modulo $\ell$ has order $\ell-1$ in the split case and $\ell+1$ in
the quadratic-field case. Hence every prime divisor satisfies
$\ell\ge 2^{324}-1>\sqrt p$, which proves primality.

## Scalar baselines

The product is formed in radix $2^{64}$. Squaring accumulates each distinct
off-diagonal term once, doubles the sum, and adds the diagonal squares.
Multiply-add includes `C` in the wide value `T` before reduction. Multiplication
by a word forms a seven-limb product. All four wide values satisfy $T<p^2$.

Write $T=L+MH$, with $0\le L<M$. Divide $H=3Q+r$, where $0\le r<3$.
Since $3M\equiv1\pmod p$, the congruent value is $X=L+Q+Mr$.
The bound on `T` gives $H\le9M-6$, so $Q\le3M-2$ and
$X\le 6M-3=2p-1$. A single conditional subtraction returns the canonical
residue. Division by 3 uses a fixed reciprocal multiply and carry propagation.
For word multiplication, the upper word of `H` is already in `[0, 2]`, so it
can start the division as the incoming remainder.

## Standalone tests and benchmarks

On AArch64 Linux, run `./do` in the operation's standalone package to build,
test, and benchmark the selected assembly.
[modmul](fp/modmul/top/README.md) · [modmul_u64](fp/modmul_u64/top/README.md)
· [modsqr](fp/modsqr/top/README.md) · [modmadd](fp/modmadd/top/README.md)

## Scalar baseline measurement

Each isolated `top/` package passed its expanded correctness suite, then
ran 31 samples of 200,000 calls on Cortex-A76 CPU 1. The hardware cycles
are unscaled and include call, loop, and ABI wrapper costs.

| Kernel | Baseline artifact | Median cycles/call | Native correctness cases |
| --- | --- | ---: | ---: |
| [modmul](fp/modmul/README.md) | `__0.opt.e097b375ab77c48c.s` | 302.088 | 2,111,812 |
| [modmul_u64](fp/modmul_u64/README.md) | `__0.opt.f412a6419357ccf7.s` | 55.016 | 2,023,220 |
| [modsqr](fp/modsqr/README.md) | `__0.opt.3139c4ec86207443.s` | 193.786 | 2,001,422 |
| [modmadd](fp/modmadd/README.md) | `__0.opt.ded04cdb44c2a1bd.s` | 306.288 | 2,161,412 |

## Pi 5 selections after mutation

Each package defaults to the fastest qualified artifact on Cortex-A76.
The selected routines use Advanced SIMD. The six-limb canonical ABI and
in-place behavior are covered by the original test suite. The computation
uses register temporaries and the wrappers preserve AAPCS64 registers.

The native benchmark brackets each selection with two runs of its exact
scalar baseline. The baseline column averages those two medians. Each
run uses the pinned user-mode CPU-cycle event on Pi 5 CPU 1 with the
performance governor, 51 samples, and 1,000,000 calls per sample.

| Kernel | Selected artifact | Baseline cycles/call | Selected cycles/call | Cycles saved | Selected native cases |
| --- | --- | ---: | ---: | ---: | ---: |
| [modmul](fp/modmul/top/README.md) | `__9.opt.936176690c33b205.s` | 302.104 | 158.217 | 47.6% | 2,111,812 |
| [modmul_u64](fp/modmul_u64/top/README.md) | `__6.opt.b7f548999cb5bbb1.s` | 55.104 | 41.025 | 25.6% | 2,023,220 |
| [modsqr](fp/modsqr/top/README.md) | `__8.opt.547f8ea8dd9091a6.s` | 193.624 | 131.148 | 32.3% | 2,001,422 |
| [modmadd](fp/modmadd/top/README.md) | `__10.opt.f234d0cd6b3402de.s` | 306.026 | 157.630 | 48.5% | 2,161,412 |

## Validation and symbolic sources

Each retained archive passed the independent Pi 5 correctness suite and a
static audit of its memory addresses and output store order.

Browse the symbolic sources for the four prime-field operations.
[modmul](fp/modmul/sym/) · [modmul_u64](fp/modmul_u64/sym/)
· [modsqr](fp/modsqr/sym/) · [modmadd](fp/modmadd/sym/)
