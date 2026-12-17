// @id: gf_sat64_2p192m2p64m1_fp_montmul__1
// @tags: sat64, fp, montmul, ucano-ucano, fixed-scratch, neon, fmov-pack
// @parent: gf_sat64_2p192m2p64m1_fp_montmul__0
// @sat64-recipe: nist-paired-bands-mix-v9
// @note: Disjoint diagonal bands with short carry sweeps, P-192 Montgomery reduction.
// @sat64-frame: 0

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
    // Each lane builds a complete product from four 32-bit halves.
    // The first middle term includes the upper half of LL.
    // Only its low 32 bits enter the second middle term.
    movi v<halves>.2d, #0xffffffff
    ldp x<a0>, x<a1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr x<a2>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<b0>, x<b1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldr x<b2>, [x2, #16] // @slothy:reads=[field_buffers]
    // Independent bands (01,12) + (10,21) and (02) + (20).
    // Neither sum is truncated until its full carry has been used.
    mul x<m0x1p0>, x<a0>, x<b1>
    umulh x<m0x1p1>, x<a0>, x<b1>
    mul x<m1x2p0>, x<a1>, x<b2>
    umulh x<m1x2p1>, x<a1>, x<b2>
    mul x<m1x0p0>, x<a1>, x<b0>
    umulh x<m1x0p1>, x<a1>, x<b0>
    ldr q<side2g0>, [x2, #0] // @slothy:reads=[field_buffers]
    uzp1 v<side2g0l>.4s, v<side2g0>.4s, v<side2g0>.4s
    uzp2 v<side2g0h>.4s, v<side2g0>.4s, v<side2g0>.4s
    ldr d<tap1g2>, [x1, #16] // @slothy:reads=[field_buffers]
    umull v<pair2x0lo>.2d, v<side2g0l>.2s, v<tap1g2>.s[0]
    umull v<pair2x0hi>.2d, v<side2g0h>.2s, v<tap1g2>.s[1]
    ushr v<left>.2d, v<pair2x0lo>.2d, #32
    umlal v<left>.2d, v<side2g0l>.2s, v<tap1g2>.s[1]
    and v<right>.16b, v<left>.16b, v<halves>.16b
    umlal v<right>.2d, v<side2g0h>.2s, v<tap1g2>.s[0]
    usra v<pair2x0hi>.2d, v<left>.2d, #32
    usra v<pair2x0hi>.2d, v<right>.2d, #32
    sli v<pair2x0lo>.2d, v<right>.2d, #32
    umov x<m2x1p0>, v<pair2x0lo>.d[1]
    umov x<m2x1p1>, v<pair2x0hi>.d[1]
    adds x<up0>, x<m0x1p0>, x<m1x0p0>
    adcs x<up1>, x<m0x1p1>, x<m1x0p1>
    adcs x<up2>, x<m1x2p0>, x<m2x1p0>
    adcs x<up3>, x<m1x2p1>, x<m2x1p1>
    adc x<up4>, xzr, xzr
    mul x<m0x2p0>, x<a0>, x<b2>
    umulh x<m0x2p1>, x<a0>, x<b2>
    umov x<m2x0p0>, v<pair2x0lo>.d[0]
    umov x<m2x0p1>, v<pair2x0hi>.d[0]
    adds x<inner0>, x<m0x2p0>, x<m2x0p0>
    adcs x<inner1>, x<m0x2p1>, x<m2x0p1>
    adc x<inner2>, xzr, xzr
    adds x<band1>, x<up1>, x<inner0>
    adcs x<band2>, x<up2>, x<inner1>
    adcs x<band3>, x<up3>, x<inner2>
    adc x<band4>, x<up4>, xzr
    ldr q<side1g0>, [x1, #0] // @slothy:reads=[field_buffers]
    uzp1 v<side1g0l>.4s, v<side1g0>.4s, v<side1g0>.4s
    uzp2 v<side1g0h>.4s, v<side1g0>.4s, v<side1g0>.4s
    umull v<pair0x0lo>.2d, v<side1g0l>.2s, v<side2g0l>.2s
    umull v<pair0x0hi>.2d, v<side1g0h>.2s, v<side2g0h>.2s
    ushr v<left>.2d, v<pair0x0lo>.2d, #32
    umlal v<left>.2d, v<side1g0l>.2s, v<side2g0h>.2s
    and v<right>.16b, v<left>.16b, v<halves>.16b
    umlal v<right>.2d, v<side1g0h>.2s, v<side2g0l>.2s
    usra v<pair0x0hi>.2d, v<left>.2d, #32
    usra v<pair0x0hi>.2d, v<right>.2d, #32
    sli v<pair0x0lo>.2d, v<right>.2d, #32
    umov x<m0x0p0>, v<pair0x0lo>.d[0]
    umov x<m0x0p1>, v<pair0x0hi>.d[0]
    umov x<m1x1p0>, v<pair0x0lo>.d[1]
    umov x<m1x1p1>, v<pair0x0hi>.d[1]
    mul x<m2x2p0>, x<a2>, x<b2>
    umulh x<m2x2p1>, x<a2>, x<b2>
    adds x<prod1>, x<m0x0p1>, x<up0>
    adcs x<prod2>, x<m1x1p0>, x<band1>
    adcs x<prod3>, x<m1x1p1>, x<band2>
    adcs x<prod4>, x<m2x2p0>, x<band3>
    adc x<prod5>, x<m2x2p1>, x<band4>
    // c = L/(1+W) mod R. A borrow enters the high half at c2.
    subs x<prod1>, x<prod1>, x<m0x0p0>
    sbcs x<prod2>, x<prod2>, x<prod1>
    sbcs x<m0x0p0>, x<m0x0p0>, x<prod2>
    // Switching from SBCS to ADCS biases this correction by W.
    adcs x<prod1>, x<prod1>, xzr
    adc x<prod2>, x<prod2>, xzr
    cmp x<prod2>, #0
    adcs x<prod3>, x<prod3>, x<m0x0p0>
    adcs x<prod4>, x<prod4>, x<prod1>
    adcs x<prod5>, x<prod5>, x<prod2>
    // The flagged sum includes R-p. Undo this bias only below R.
    cset x<undo>, cc
    subs x<prod3>, x<prod3>, x<undo>
    sbcs x<prod4>, x<prod4>, x<undo>
    sbc x<prod5>, x<prod5>, xzr
    stp x<prod3>, x<prod4>, [x0, #0] // @slothy:writes=[field_buffers]
    str x<prod5>, [x0, #16] // @slothy:writes=[field_buffers]
slothy_zone0_end:

    ret
.size fe2p192m2p64m1_montmul, .-fe2p192m2p64m1_montmul
.section .note.GNU-stack,"",%progbits
