# Field modulo 2^255 − 19

The [326-bit prime field](../3t2p324m1/README.md#prime-field-operations) has the same four operations.

The `__0` kernels compare single-call performance of four canonical field
operations on the Raspberry Pi 5 Cortex-A76. The caller represents each field
element as four little-endian `uint64_t` limbs with a value in `[0, p)`, where
`p = 2^255 - 19`. The result is the least nonnegative residue.

## Prime-field operations

The entry points use AAPCS64. Arguments use consecutive registers starting at `x0` in
the listed order. The `mul_u64` entries take `b` by value. Buffers are eight-byte
aligned and may have identical start addresses or be disjoint. Inputs must be readable
and the output writable for the full buffer size. The output is computed from the values
at entry. Input-only buffers and callee-saved state are preserved.

Here $p$ denotes the modulus of the linked implementation. Its ABI section specifies the
modulus, limb layout, and call conditions.

| Implementation | C prototype | Buffer size | Preconditions | Postconditions |
| --- | --- | --- | --- | --- |
| [`fp/modmadd`](fp/modmadd/README.md#abi) | `void fe25519_madd(uint64_t out[4], const uint64_t a[4], const uint64_t b[4], const uint64_t c[4]);` | 32 bytes per buffer | $[0,p)$ per field element | $AB+C\bmod p$, output field element in $[0,p)$ |
| [`fp/modmul`](fp/modmul/README.md#abi) | `void fe25519_mul(uint64_t out[4], const uint64_t a[4], const uint64_t b[4]);` | 32 bytes per buffer | $[0,p)$ per field element | $AB\bmod p$, output field element in $[0,p)$ |
| [`fp/modmul_u64`](fp/modmul_u64/README.md#abi) | `void fe25519_mul_u64(uint64_t out[4], const uint64_t a[4], uint64_t b);` | 32 bytes per buffer | $[0,p)$ per field element, plus any `uint64_t` scalar `b` | $AB\bmod p$, output field element in $[0,p)$ |
| [`fp/modsqr`](fp/modsqr/README.md#abi) | `void fe25519_sqr(uint64_t out[4], const uint64_t a[4]);` | 32 bytes per buffer | $[0,p)$ per field element | $A^2\bmod p$, output field element in $[0,p)$ |
The AAPCS64 entry registers `x0` and `x1` hold the output and `A` pointers.
`x2` holds the `B` pointer or the raw `uint64_t` value, and `x3` holds the `C`
pointer when present. The 32-byte buffers need 8-byte alignment. For each input,
its buffer and the output buffer may have the same start address or be disjoint.
The kernel reads the original inputs and writes the four output limbs. The
arithmetic and memory schedule are fixed for every allowed input.

## Scalar baseline

The full product is formed in radix 2^64. The square computes each of the six
off-diagonal products once, doubles their sum, and adds the four diagonal squares.
For a product written `T = L + 2^256 H`, the first fold forms `X = L + 38H`,
including `C` in `X` for `modmadd`. The input bounds give `X < 22 * 2^255`.
Writing `X = S + q * 2^255` gives `S < 2^255` and `q <= 21`. The second fold
uses `V = S + 19 * (q + 1)`. If bit 255 of `V` is set, clearing it yields
`(S + 19q) - p`. Otherwise the result is `V - 19`. Selection uses flags and a
conditional select. The memory annotations preserve input loads before the
output stores during scheduling.

## Standalone tests and benchmarks

On AArch64 Linux, run `./do` in the operation's standalone package to build,
test, and benchmark the selected assembly.
[modmul](fp/modmul/top/README.md) · [modmul_u64](fp/modmul_u64/top/README.md)
· [modsqr](fp/modsqr/top/README.md) · [modmadd](fp/modmadd/top/README.md)

## First Pi 5 measurement

The independently copied packages passed their correctness suites and ran
31 samples of 200,000 calls each on Cortex-A76 CPU 1. Cycles are unscaled
hardware counts and include call and loop costs.

| Kernel | Min cycles/call | Median cycles/call | p90 cycles/call | Correctness cases |
| --- | ---: | ---: | ---: | ---: |
| [modmul](fp/modmul/README.md) | 153.767 | 154.175 | 154.375 | 269,646 |
| [modmul_u64](fp/modmul_u64/README.md) | 43.890 | 44.387 | 44.518 | 217,806 |
| [modsqr](fp/modsqr/README.md) | 106.586 | 107.338 | 107.913 | 201,321 |
| [modmadd](fp/modmadd/README.md) | 155.184 | 156.301 | 156.403 | 282,646 |

## Source mutations

The four `__0` archives are the starting points for comparison. Their
alternatives use the same canonical inputs, output contract, in-place rules,
independent tests, and benchmark workload.

The scalar trials combine field reduction with nine-product Karatsuba,
unsigned quotient estimates, and shift-and-add scaling. An estimate from
the high words lets the kernel use a signed residue in `[-p, p)` and apply
one conditional correction. The square trials also compare the carry cost
of three 128-bit squares with a direct symmetric square.

The folded NEON convolution splits the inputs at bit offsets
`ceil(51*i/2)` for `i = 0..9`. Products of two odd digits receive a factor
of two and wrapped products receive a factor of 19. Each widened lane
accumulates one coefficient. The multiply-add includes the high digit of
the addend in its quotient estimate. A separate normalization packs the
low radix-2^51 digits and their carries as two 256-bit values. The carry
value has 51 zero low bits, which accommodate the quotient correction.

The word trials leave the public multiplier type as `uint64_t`. The mixed
kernel evaluates low halves with scalar multiplication and high halves
with NEON widening products. The quotient estimate uses the upper partial
products, and the scalar carry path returns the canonical residue.

Browse the symbolic sources for [modmul](fp/modmul/sym/),
[modmul_u64](fp/modmul_u64/sym/), [modsqr](fp/modsqr/sym/), and
[modmadd](fp/modmadd/sym/). Each implementation README lists the measured
cycle counts for its timed archives.

## Selected Pi 5 results

The table compares the fresh `__0` median before the candidates with the
selected artifact's second confirmation median. Both used 51 samples of
1,000,000 calls on Pi 5 Cortex-A76 CPU 1, with pinned unscaled user-mode
hardware cycles and all call and loop overhead included. Every selected
assembly was then verified as the default in an isolated `top/` package.

| Kernel | Selected artifact | Original cycles/call | Selected cycles/call | Fewer cycles | Retained slots | Standalone cases |
| --- | --- | ---: | ---: | ---: | ---: | ---: |
| [modmul](fp/modmul/README.md) | `__6.opt.8910f2b66456ec84.s` | 154.231 | 101.893 | 33.93% | 6/10 | 2,069,646 |
| [modmul_u64](fp/modmul_u64/README.md) | `__2.opt.de1553bdce85a9e2.s` | 44.308 | 29.942 | 32.42% | 2/10 | 2,017,806 |
| [modsqr](fp/modsqr/README.md) | `__4.opt.ded48abfdd81bc8f.s` | 107.263 | 76.770 | 28.43% | 4/10 | 2,001,321 |
| [modmadd](fp/modmadd/README.md) | `__6.opt.c693de7d3b895561.s` | 156.296 | 103.428 | 33.83% | 6/10 | 2,082,646 |
