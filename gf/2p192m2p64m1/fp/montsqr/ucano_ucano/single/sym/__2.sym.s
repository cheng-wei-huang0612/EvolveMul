// @id: gf_sat64_2p192m2p64m1_fp_montsqr__2
// @tags: sat64, fp, montsqr, ucano-ucano, fixed-scratch, neon, fmov-pack
// @parent: gf_sat64_2p192m2p64m1_fp_montsqr__1
// @sat64-recipe: nist-strips-p0011-l0212-parallel-chain-swap
// @note: Disjoint diagonal strips with bounded nonnegative partial sums, P-192 Montgomery reduction.
// @sat64-frame: 0
// @sat64-memory: bytes

// ABI: x0 = out, x1 = a. Each buffer holds 3 little-endian words.
// Coefficients are canonical modulo 2^192-2^64-1.
// R is 2^192. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe2p192m2p64m1_montsqr
.type fe2p192m2p64m1_montsqr, %function
fe2p192m2p64m1_montsqr:

// Fused product and reduction. Partial products are unsigned.
slothy_zone0_begin:
    ldp x<a0>, x<a1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr x<a2>, [x1, #16] // @slothy:reads=[field_buffers]
    // Disjoint products a0*a1, a1*a2.
    mul x<p0x1w0>, x<a0>, x<a1>
    umulh x<p0x1w1>, x<a0>, x<a1>
    mul x<p1x2w0>, x<a1>, x<a2>
    ldr q<apair01>, [x1, #0] // @slothy:reads=[field_buffers]
    uzp1 v<apair01l>.4s, v<apair01>.4s, v<apair01>.4s
    uzp2 v<apair01h>.4s, v<apair01>.4s, v<apair01>.4s
    ldr d<atap2>, [x1, #16] // @slothy:reads=[field_buffers]
    movi v<halves>.2d, #0xffffffff
    umull v<l0212lo>.2d, v<apair01l>.2s, v<atap2>.s[0]
    umull v<l0212hi>.2d, v<apair01h>.2s, v<atap2>.s[1]
    umull v<left>.2d, v<apair01h>.2s, v<atap2>.s[0]
    umull v<right>.2d, v<apair01l>.2s, v<atap2>.s[1]
    usra v<left>.2d, v<l0212lo>.2d, #32
    and v<carry>.16b, v<left>.16b, v<halves>.16b
    add v<right>.2d, v<right>.2d, v<carry>.2d
    usra v<l0212hi>.2d, v<left>.2d, #32
    usra v<l0212hi>.2d, v<right>.2d, #32
    sli v<l0212lo>.2d, v<right>.2d, #32
    umov x<p1x2w1>, v<l0212hi>.d[1]
    // Disjoint products a0*a2.
    umov x<p0x2w0>, v<l0212lo>.d[0]
    umov x<p0x2w1>, v<l0212hi>.d[0]
    adds x<sum1w2>, x<p0x1w1>, x<p0x2w0>
    adcs x<sum1w3>, x<p1x2w0>, x<p0x2w1>
    adc x<sum1w4>, x<p1x2w1>, xzr
    // Double the triangular sum exactly, including its high carry.
    adds x<sum2w1>, x<p0x1w0>, x<p0x1w0>
    adcs x<sum2w2>, x<sum1w2>, x<sum1w2>
    adcs x<sum2w3>, x<sum1w3>, x<sum1w3>
    adcs x<sum2w4>, x<sum1w4>, x<sum1w4>
    adc x<sum2w5>, xzr, xzr
    // Disjoint products a0*a0, a1*a1, a2*a2.
    // A square keeps bit 32 of LL. Only 31 carry bits remain in the middle sum.
    umull v<p0011lo>.2d, v<apair01l>.2s, v<apair01l>.2s
    umull v<p0011hi>.2d, v<apair01h>.2s, v<apair01h>.2s
    umull v<p0011mid>.2d, v<apair01l>.2s, v<apair01h>.2s
    usra v<p0011mid>.2d, v<p0011lo>.2d, #33
    usra v<p0011hi>.2d, v<p0011mid>.2d, #31
    sli v<p0011lo>.2d, v<p0011mid>.2d, #33
    umov x<p0x0w0>, v<p0011lo>.d[0]
    umov x<p0x0w1>, v<p0011hi>.d[0]
    umov x<p1x1w0>, v<p0011lo>.d[1]
    umov x<p1x1w1>, v<p0011hi>.d[1]
    mul x<p2x2w0>, x<a2>, x<a2>
    umulh x<p2x2w1>, x<a2>, x<a2>
    adds x<sum3w1>, x<sum2w1>, x<p0x0w1>
    adcs x<sum3w2>, x<sum2w2>, x<p1x1w0>
    adcs x<sum3w3>, x<sum2w3>, x<p1x1w1>
    adcs x<sum3w4>, x<sum2w4>, x<p2x2w0>
    adc x<sum3w5>, x<sum2w5>, x<p2x2w1>
    // c = L/(1+W) mod R. A borrow enters the high half at c2.
    subs x<sum3w1>, x<sum3w1>, x<p0x0w0>
    sbcs x<sum3w2>, x<sum3w2>, x<sum3w1>
    sbcs x<p0x0w0>, x<p0x0w0>, x<sum3w2>
    // Switching from SBCS to ADCS biases this correction by W.
    adcs x<sum3w1>, x<sum3w1>, xzr
    adc x<sum3w2>, x<sum3w2>, xzr
    cmp x<sum3w2>, #0
    adcs x<sum3w3>, x<sum3w3>, x<p0x0w0>
    adcs x<sum3w4>, x<sum3w4>, x<sum3w1>
    adcs x<sum3w5>, x<sum3w5>, x<sum3w2>
    // The flagged sum includes R-p. Undo this bias only below R.
    cset x<undo>, cc
    subs x<sum3w3>, x<sum3w3>, x<undo>
    sbcs x<sum3w4>, x<sum3w4>, x<undo>
    sbc x<sum3w5>, x<sum3w5>, xzr
    stp x<sum3w3>, x<sum3w4>, [x0, #0] // @slothy:writes=[field_buffers]
    str x<sum3w5>, [x0, #16] // @slothy:writes=[field_buffers]
slothy_zone0_end:

    ret
.size fe2p192m2p64m1_montsqr, .-fe2p192m2p64m1_montsqr
.section .note.GNU-stack,"",%progbits
