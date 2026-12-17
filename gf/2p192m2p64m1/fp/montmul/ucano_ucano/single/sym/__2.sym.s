// @id: gf_sat64_2p192m2p64m1_fp_montmul__2
// @tags: sat64, fp, montmul, ucano-ucano, fixed-scratch, neon, fmov-pack
// @parent: gf_sat64_2p192m2p64m1_fp_montmul__1
// @sat64-recipe: nist-strips-p1122-p1020-inner-flip1-parallel
// @note: Disjoint diagonal strips with bounded nonnegative partial sums, P-192 Montgomery reduction.
// @sat64-frame: 0
// @sat64-memory: bytes

// ABI: x0 = out, x1 = a, x2 = b. Each buffer holds 3 little-endian words.
// Coefficients are canonical modulo 2^192-2^64-1.
// R is 2^192. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe2p192m2p64m1_montmul
.type fe2p192m2p64m1_montmul, %function
fe2p192m2p64m1_montmul:

// Fused product and reduction. Partial products are unsigned.
slothy_zone0_begin:
    ldp x<a0>, x<a1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr x<a2>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<b0>, x<b1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldr x<b2>, [x2, #16] // @slothy:reads=[field_buffers]
    // Disjoint products a1*b0, a1*b2.
    ldr q<apair12>, [x1, #8] // @slothy:reads=[field_buffers]
    uzp1 v<apair12l>.4s, v<apair12>.4s, v<apair12>.4s
    uzp2 v<apair12h>.4s, v<apair12>.4s, v<apair12>.4s
    ldr d<btap0>, [x2, #0] // @slothy:reads=[field_buffers]
    movi v<halves>.2d, #0xffffffff
    umull v<p1020lo>.2d, v<apair12l>.2s, v<btap0>.s[0]
    umull v<p1020hi>.2d, v<apair12h>.2s, v<btap0>.s[1]
    umull v<left>.2d, v<apair12l>.2s, v<btap0>.s[1]
    umull v<right>.2d, v<apair12h>.2s, v<btap0>.s[0]
    usra v<left>.2d, v<p1020lo>.2d, #32
    and v<carry>.16b, v<left>.16b, v<halves>.16b
    add v<right>.2d, v<right>.2d, v<carry>.2d
    usra v<p1020hi>.2d, v<left>.2d, #32
    usra v<p1020hi>.2d, v<right>.2d, #32
    sli v<p1020lo>.2d, v<right>.2d, #32
    umov x<p1x0w0>, v<p1020lo>.d[0]
    umov x<p1x0w1>, v<p1020hi>.d[0]
    mul x<p1x2w0>, x<a1>, x<b2>
    umulh x<p1x2w1>, x<a1>, x<b2>
    // Disjoint products a0*b2.
    mul x<p0x2w0>, x<a0>, x<b2>
    umulh x<p0x2w1>, x<a0>, x<b2>
    adds x<sum1w2>, x<p1x0w1>, x<p0x2w0>
    adcs x<sum1w3>, x<p1x2w0>, x<p0x2w1>
    adc x<sum1w4>, x<p1x2w1>, xzr
    // Disjoint products a0*b1, a2*b1.
    mul x<p0x1w0>, x<a0>, x<b1>
    umulh x<p0x1w1>, x<a0>, x<b1>
    mul x<p2x1w0>, x<a2>, x<b1>
    umulh x<p2x1w1>, x<a2>, x<b1>
    adds x<sum2w1>, x<p1x0w0>, x<p0x1w0>
    adcs x<sum2w2>, x<sum1w2>, x<p0x1w1>
    adcs x<sum2w3>, x<sum1w3>, x<p2x1w0>
    adcs x<sum2w4>, x<sum1w4>, x<p2x1w1>
    adc x<sum2w5>, xzr, xzr
    // Disjoint products a2*b0.
    umov x<p2x0w0>, v<p1020lo>.d[1]
    umov x<p2x0w1>, v<p1020hi>.d[1]
    adds x<sum3w2>, x<sum2w2>, x<p2x0w0>
    adcs x<sum3w3>, x<sum2w3>, x<p2x0w1>
    adcs x<sum3w4>, x<sum2w4>, xzr
    adc x<sum3w5>, x<sum2w5>, xzr
    // Disjoint products a0*b0, a1*b1, a2*b2.
    mul x<p0x0w0>, x<a0>, x<b0>
    umulh x<p0x0w1>, x<a0>, x<b0>
    ldr q<bpair12>, [x2, #8] // @slothy:reads=[field_buffers]
    uzp1 v<bpair12l>.4s, v<bpair12>.4s, v<bpair12>.4s
    uzp2 v<bpair12h>.4s, v<bpair12>.4s, v<bpair12>.4s
    umull v<p1122lo>.2d, v<apair12l>.2s, v<bpair12l>.2s
    umull v<p1122hi>.2d, v<apair12h>.2s, v<bpair12h>.2s
    umull v<left>.2d, v<apair12l>.2s, v<bpair12h>.2s
    umull v<right>.2d, v<apair12h>.2s, v<bpair12l>.2s
    usra v<left>.2d, v<p1122lo>.2d, #32
    and v<carry>.16b, v<left>.16b, v<halves>.16b
    add v<right>.2d, v<right>.2d, v<carry>.2d
    usra v<p1122hi>.2d, v<left>.2d, #32
    usra v<p1122hi>.2d, v<right>.2d, #32
    sli v<p1122lo>.2d, v<right>.2d, #32
    umov x<p1x1w0>, v<p1122lo>.d[0]
    umov x<p1x1w1>, v<p1122hi>.d[0]
    umov x<p2x2w0>, v<p1122lo>.d[1]
    umov x<p2x2w1>, v<p1122hi>.d[1]
    adds x<sum4w1>, x<sum2w1>, x<p0x0w1>
    adcs x<sum4w2>, x<sum3w2>, x<p1x1w0>
    adcs x<sum4w3>, x<sum3w3>, x<p1x1w1>
    adcs x<sum4w4>, x<sum3w4>, x<p2x2w0>
    adc x<sum4w5>, x<sum3w5>, x<p2x2w1>
    // c = L/(1+W) mod R. A borrow enters the high half at c2.
    subs x<sum4w1>, x<sum4w1>, x<p0x0w0>
    sbcs x<sum4w2>, x<sum4w2>, x<sum4w1>
    sbcs x<p0x0w0>, x<p0x0w0>, x<sum4w2>
    // Switching from SBCS to ADCS biases this correction by W.
    adcs x<sum4w1>, x<sum4w1>, xzr
    adc x<sum4w2>, x<sum4w2>, xzr
    cmp x<sum4w2>, #0
    adcs x<sum4w3>, x<sum4w3>, x<p0x0w0>
    adcs x<sum4w4>, x<sum4w4>, x<sum4w1>
    adcs x<sum4w5>, x<sum4w5>, x<sum4w2>
    // The flagged sum includes R-p. Undo this bias only below R.
    cset x<undo>, cc
    subs x<sum4w3>, x<sum4w3>, x<undo>
    sbcs x<sum4w4>, x<sum4w4>, x<undo>
    sbc x<sum4w5>, x<sum4w5>, xzr
    stp x<sum4w3>, x<sum4w4>, [x0, #0] // @slothy:writes=[field_buffers]
    str x<sum4w5>, [x0, #16] // @slothy:writes=[field_buffers]
slothy_zone0_end:

    ret
.size fe2p192m2p64m1_montmul, .-fe2p192m2p64m1_montmul
.section .note.GNU-stack,"",%progbits
