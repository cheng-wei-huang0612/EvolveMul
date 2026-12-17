// @id: gf_sat64_2p224m2p96a1_fp_montmul__10
// @tags: sat64, fp, montmul, ucano-ucano, fixed-scratch, neon, fmov-pack
// @parent: gf_sat64_2p224m2p96a1_fp_montmul__9
// @sat64-recipe: nist-high224-short-flat-r-rise
// @note: Signed 128-bit differences with an exact 96-bit high diagonal, P-224 Montgomery reduction.
// @sat64-frame: 32
// @sat64-save-x19-x22: yes
// @sat64-memory: bytes

// ABI: x0 = out, x1 = a, x2 = b. Each buffer holds 4 little-endian words.
// Coefficients are canonical modulo 2^224-2^96+1.
// R is 2^256. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe2p224m2p96a1_montmul
.type fe2p224m2p96a1_montmul, %function
fe2p224m2p96a1_montmul:
    sub sp, sp, #32
    stp x19, x20, [sp, #0]
    stp x21, x22, [sp, #16]

// Fused product and reduction. Partial products are unsigned.
slothy_zone0_begin:
    ldp x<a0>, x<a1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<b0>, x<b1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<a2>, x<a3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<b2>, x<b3>, [x2, #16] // @slothy:reads=[field_buffers]
    subs x<adiff0>, x<a2>, x<a0>
    sbcs x<adiff1>, x<a3>, x<a1>
    csetm x<asign>, cc
    subs x<bdiff0>, x<b2>, x<b0>
    sbcs x<bdiff1>, x<b3>, x<b1>
    csetm x<bsign>, cc
    and x<cross_adjust_a0>, x<bdiff0>, x<asign>
    and x<cross_adjust_a1>, x<bdiff1>, x<asign>
    and x<cross_adjust_b0>, x<adiff0>, x<bsign>
    and x<cross_adjust_b1>, x<adiff1>, x<bsign>
    and x<cross_adjust2>, x<asign>, x<bsign>
    adds x<cross_adjust0>, x<cross_adjust_a0>, x<cross_adjust_b0>
    adcs x<cross_adjust1>, x<cross_adjust_a1>, x<cross_adjust_b1>
    adc x<cross_adjust2>, x<cross_adjust2>, xzr
    movi v<halfMask>.2d, #0xffffffff
    ldr q<apacked>, [x1, #0] // @slothy:reads=[field_buffers]
    uzp1 v<aLo>.4s, v<apacked>.4s, v<apacked>.4s
    uzp2 v<aHi>.4s, v<apacked>.4s, v<apacked>.4s
    ldr q<bpacked>, [x2, #0] // @slothy:reads=[field_buffers]
    uzp1 v<bLo>.4s, v<bpacked>.4s, v<bpacked>.4s
    rev64 v<reverseLo>.4s, v<bLo>.4s
    uzp2 v<bHi>.4s, v<bpacked>.4s, v<bpacked>.4s
    rev64 v<reverseHi>.4s, v<bHi>.4s
    // low: exact 128-bit leaf using plan r.
    mul x<low0>, x<a0>, x<b0>
    umulh x<low1>, x<a0>, x<b0>
    mul x<low2>, x<a1>, x<b1>
    umulh x<low3>, x<a1>, x<b1>
    umull v<ll>.2d, v<aLo>.2s, v<reverseLo>.2s
    umull v<hh>.2d, v<aHi>.2s, v<reverseHi>.2s
    umull v<midA>.2d, v<aLo>.2s, v<reverseHi>.2s
    umull v<midB>.2d, v<aHi>.2s, v<reverseLo>.2s
    usra v<midA>.2d, v<ll>.2d, #32
    and v<tmp>.16b, v<midA>.16b, v<halfMask>.16b
    add v<midB>.2d, v<midB>.2d, v<tmp>.2d
    usra v<hh>.2d, v<midA>.2d, #32
    usra v<hh>.2d, v<midB>.2d, #32
    sli v<ll>.2d, v<midB>.2d, #32
    umov x<off0>, v<ll>.d[0]
    umov x<off1>, v<hh>.d[0]
    umov x<off2>, v<ll>.d[1]
    umov x<off3>, v<hh>.d[1]
    adds x<low1>, x<low1>, x<off0>
    adcs x<low2>, x<low2>, x<off1>
    adc x<low3>, x<low3>, xzr
    adds x<low1>, x<low1>, x<off2>
    adcs x<low2>, x<low2>, x<off3>
    adc x<low3>, x<low3>, xzr
    // Multiply the two 96-bit high halves with a short top limb.
    mul x<high0>, x<a2>, x<b2>
    umulh x<high1>, x<a2>, x<b2>
    umull x<high2>, w<a3>, w<b3>
    ldr q<narrow_a>, [x1, #16] // @slothy:reads=[field_buffers]
    ldr q<narrow_b>, [x2, #16] // @slothy:reads=[field_buffers]
    trn1 v<narrow_bot>.4s, v<narrow_a>.4s, v<narrow_b>.4s
    trn2 v<narrow_top>.4s, v<narrow_a>.4s, v<narrow_b>.4s
    zip2 v<narrow_factors>.4s, v<narrow_b>.4s, v<narrow_a>.4s
    umull v<narrow_lo>.2d, v<narrow_bot>.2s, v<narrow_factors>.2s
    umull v<narrow_hi>.2d, v<narrow_top>.2s, v<narrow_factors>.2s
    usra v<narrow_hi>.2d, v<narrow_lo>.2d, #32
    sli v<narrow_lo>.2d, v<narrow_hi>.2d, #32
    ushr v<narrow_hi>.2d, v<narrow_hi>.2d, #32
    umov x<narrow_lo0>, v<narrow_lo>.d[0]
    umov x<narrow_hi0>, v<narrow_hi>.d[0]
    umov x<narrow_lo1>, v<narrow_lo>.d[1]
    umov x<narrow_hi1>, v<narrow_hi>.d[1]
    adds x<narrow_cross_lo>, x<narrow_lo0>, x<narrow_lo1>
    adc x<narrow_cross_hi>, x<narrow_hi0>, x<narrow_hi1>
    adds x<high1>, x<high1>, x<narrow_cross_lo>
    adc x<high2>, x<high2>, x<narrow_cross_hi>
    // cross: exact 128-bit leaf using plan s.
    mul x<cross0>, x<adiff0>, x<bdiff0>
    umulh x<cross1>, x<adiff0>, x<bdiff0>
    mul x<cross2>, x<adiff1>, x<bdiff1>
    umulh x<cross3>, x<adiff1>, x<bdiff1>
    mul x<off0>, x<adiff0>, x<bdiff1>
    umulh x<off1>, x<adiff0>, x<bdiff1>
    mul x<off2>, x<adiff1>, x<bdiff0>
    umulh x<off3>, x<adiff1>, x<bdiff0>
    adds x<cross1>, x<cross1>, x<off0>
    adcs x<cross2>, x<cross2>, x<off1>
    adc x<cross3>, x<cross3>, xzr
    adds x<cross1>, x<cross1>, x<off2>
    adcs x<cross2>, x<cross2>, x<off3>
    adc x<cross3>, x<cross3>, xzr
    // H0 + L2 is shared by the two middle output blocks.
    adds x<top_u0>, x<low2>, x<high0>
    adcs x<top_u1>, x<low3>, x<high1>
    adc x<top_overlap_carry>, xzr, xzr
    adds x<top_adj0>, x<top_u0>, x<top_overlap_carry>
    adc x<top_adj1>, x<top_u1>, xzr
    adds x<top_out2>, x<low0>, x<top_u0>
    adcs x<top_out3>, x<low1>, x<top_u1>
    adcs x<top_out4>, x<high2>, x<top_adj0>
    adcs x<top_out5>, xzr, x<top_adj1>
    adc x<top_top>, x<top_overlap_carry>, xzr
    adds x<top_out4>, x<top_out4>, x<cross_adjust0>
    adcs x<top_out5>, x<top_out5>, x<cross_adjust1>
    adc x<top_top>, x<top_top>, x<cross_adjust2>
    subs x<top_out2>, x<top_out2>, x<cross0>
    sbcs x<top_out3>, x<top_out3>, x<cross1>
    sbcs x<top_out4>, x<top_out4>, x<cross2>
    sbcs x<top_out5>, x<top_out5>, x<cross3>
    sbc x<top_top>, x<top_top>, xzr
    add x<top_out6>, x<high2>, x<top_top>
    // J = L*(1 + S^3 + S^6 - S^7) mod R, S = 2^32.
    // The low 96 bits equal L. Keep two adjacent windows of J.
    lsl x<k>, x<low0>, #32
    extr x<slice0>, x<low1>, x<low0>, #32
    extr x<slice1>, x<top_out2>, x<low1>, #32
    add x<slice1>, x<slice1>, x<low0>
    sub x<adjust>, x<slice1>, x<k>
    adds x<discard>, x<low1>, x<k>
    adcs x<j2>, x<top_out2>, x<slice0>
    adcs x<j3>, x<top_out3>, x<adjust>
    extr x<slice2>, x<j3>, x<j2>, #32
    lsr x<slice3>, x<j3>, #32
    // Add (J >> 160), subtract (J >> 32), and include the signed adjustment.
    adcs x<top_out4>, x<top_out4>, x<slice2>
    adcs x<top_out5>, x<top_out5>, x<slice3>
    adcs x<top_out6>, x<top_out6>, xzr
    adc x<top_out7>, xzr, xzr
    cmp x<slice1>, x<k>
    sbcs x<top_out4>, x<top_out4>, x<slice0>
    sbcs x<top_out5>, x<top_out5>, x<slice1>
    sbcs x<top_out6>, x<top_out6>, x<slice2>
    sbc x<top_out7>, x<top_out7>, x<slice3>
    // Add p on underflow. The 2^224 contribution drops out after truncation.
    asr x<sign>, x<top_out7>, #63
    and x<short>, x<sign>, #0xffffffff
    subs x<top_out4>, x<top_out4>, x<sign>
    sbcs x<top_out5>, x<top_out5>, x<short>
    sbcs x<top_out6>, x<top_out6>, xzr
    sbc w<top_out7>, w<top_out7>, wzr
    stp x<top_out4>, x<top_out5>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<top_out6>, x<top_out7>, [x0, #16] // @slothy:writes=[field_buffers]
slothy_zone0_end:

    ldp x19, x20, [sp, #0]
    ldp x21, x22, [sp, #16]
    add sp, sp, #32
    ret
.size fe2p224m2p96a1_montmul, .-fe2p224m2p96a1_montmul
.section .note.GNU-stack,"",%progbits
