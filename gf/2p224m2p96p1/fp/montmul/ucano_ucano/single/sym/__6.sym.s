// @id: gf_sat64_2p224m2p96p1_fp_montmul__6
// @tags: sat64, fp, montmul, ucano-ucano, fixed-scratch, neon, fmov-pack
// @parent: gf_sat64_2p224m2p96p1_fp_montmul__5
// @sat64-recipe: p224-hybrid-mull-negative-multiplier
// @note: Use the 256-bit hybrid Karatsuba product with P-224 REDC.
// @sat64-frame: 48
// @sat64-save-x19-x24: yes
// @region-live-gprs: x3, x4

// ABI: x0 = out, x1 = a, x2 = b. Each buffer holds 4 little-endian words.
// Coefficients are canonical modulo 2^224-2^96+1.
// R is 2^256. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe2p224m2p96p1_montmul
.type fe2p224m2p96p1_montmul, %function
fe2p224m2p96p1_montmul:
    sub sp, sp, #48
    stp x19, x20, [sp, #0]
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]

// Keep the proven hybrid Karatsuba output in registers for P-224 REDC.
slothy_zone0_begin:
    movi v<low_word_mask>.2d, #0x00000000ffffffff
    ldp x<a0>, x<a1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<b0>, x<b1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<a2>, x<a3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<b2>, x<b3>, [x2, #16] // @slothy:reads=[field_buffers]
    // Compute |a_high - a_low|; sign is 0 or -1, selected without branches.
    subs x<adiff0>, x<a2>, x<a0>
    sbcs x<adiff1>, x<a3>, x<a1>
    csetm x<asign>, cc
    eor x<adiff0>, x<adiff0>, x<asign>
    eor x<adiff1>, x<adiff1>, x<asign>
    and x<abit>, x<asign>, #1
    adds x<adiff0>, x<adiff0>, x<abit>
    adc x<adiff1>, x<adiff1>, xzr
    // Compute |b_high - b_low|; sign is 0 or -1, selected without branches.
    subs x<bdiff0>, x<b2>, x<b0>
    sbcs x<bdiff1>, x<b3>, x<b1>
    csetm x<bsign>, cc
    eor x<bdiff0>, x<bdiff0>, x<bsign>
    eor x<bdiff1>, x<bdiff1>, x<bsign>
    and x<bbit>, x<bsign>, #1
    adds x<bdiff0>, x<bdiff0>, x<bbit>
    adc x<bdiff1>, x<bdiff1>, xzr
    // cross = p_low + p_high - (a_high-a_low)*(b_high-b_low).
    // Equal difference signs require subtracting the absolute product.
    eon x<negative>, x<asign>, x<bsign>
    // low: a second Karatsuba level uses three 64x64 products.
    mul x<low0>, x<a0>, x<b0>
    umulh x<low1>, x<a0>, x<b0>
    mul x<low2>, x<a1>, x<b1>
    umulh x<low3>, x<a1>, x<b1>
    subs x<lowda>, x<a1>, x<a0>
    csetm x<lowsa>, cc
    cneg x<lowda>, x<lowda>, cc
    subs x<lowdb>, x<b1>, x<b0>
    csetm x<lowsb>, cc
    cneg x<lowdb>, x<lowdb>, cc
    eon x<lowneg>, x<lowsa>, x<lowsb>
    mul x<lowz0>, x<lowda>, x<lowdb>
    umulh x<lowz1>, x<lowda>, x<lowdb>
    // H0 + L2 is shared by the two middle output blocks.
    adds x<low_u0>, x<low1>, x<low2>
    adc x<low_overlap_carry>, xzr, xzr
    add x<low_adj0>, x<low_u0>, x<low_overlap_carry>
    adds x<low1>, x<low0>, x<low_u0>
    adcs x<low2>, x<low3>, x<low_adj0>
    adc x<low_top>, x<low_overlap_carry>, xzr
    add x<low_top>, x<low_top>, x<lowneg>
    eor x<low_correction0>, x<lowz0>, x<lowneg>
    eor x<low_correction1>, x<lowz1>, x<lowneg>
    cmp x<lowneg>, #1
    adcs x<low1>, x<low1>, x<low_correction0>
    adcs x<low2>, x<low2>, x<low_correction1>
    adc x<low3>, x<low3>, x<low_top>
    // Multiply the two 96-bit high halves with a short top limb.
    mul x<high0>, x<a2>, x<b2>
    umulh x<high1>, x<a2>, x<b2>
    mul x<high2>, x<a3>, x<b3>
    mov x<high3>, #0
    ldr q<narrow_a>, [x1, #16] // @slothy:reads=[field_buffers]
    ldr q<narrow_b>, [x2, #16] // @slothy:reads=[field_buffers]
    zip1 v<narrow_words>.2d, v<narrow_a>.2d, v<narrow_b>.2d
    zip2 v<narrow_factors>.2d, v<narrow_b>.2d, v<narrow_a>.2d
    uzp1 v<narrow_factors>.4s, v<narrow_factors>.4s, v<narrow_factors>.4s
    uzp1 v<narrow_bot>.4s, v<narrow_words>.4s, v<narrow_words>.4s
    uzp2 v<narrow_top>.4s, v<narrow_words>.4s, v<narrow_words>.4s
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
    // cross: a second Karatsuba level uses three 64x64 products.
    mul x<cross0>, x<adiff0>, x<bdiff0>
    umulh x<cross1>, x<adiff0>, x<bdiff0>
    mul x<cross2>, x<adiff1>, x<bdiff1>
    umulh x<cross3>, x<adiff1>, x<bdiff1>
    subs x<crossda>, x<adiff1>, x<adiff0>
    csetm x<crosssa>, cc
    cneg x<crossda>, x<crossda>, cc
    subs x<crossdb>, x<bdiff1>, x<bdiff0>
    csetm x<crosssb>, cc
    cneg x<crossdb>, x<crossdb>, cc
    eon x<crossneg>, x<crosssa>, x<crosssb>
    mul x<crossz0>, x<crossda>, x<crossdb>
    umulh x<crossz1>, x<crossda>, x<crossdb>
    // H0 + L2 is shared by the two middle output blocks.
    adds x<cross_u0>, x<cross1>, x<cross2>
    adc x<cross_overlap_carry>, xzr, xzr
    add x<cross_adj0>, x<cross_u0>, x<cross_overlap_carry>
    adds x<cross1>, x<cross0>, x<cross_u0>
    adcs x<cross2>, x<cross3>, x<cross_adj0>
    adc x<cross_top>, x<cross_overlap_carry>, xzr
    add x<cross_top>, x<cross_top>, x<crossneg>
    eor x<cross_correction0>, x<crossz0>, x<crossneg>
    eor x<cross_correction1>, x<crossz1>, x<crossneg>
    cmp x<crossneg>, #1
    adcs x<cross1>, x<cross1>, x<cross_correction0>
    adcs x<cross2>, x<cross2>, x<cross_correction1>
    adc x<cross3>, x<cross3>, x<cross_top>
    // H0 + L2 is shared by the two middle output blocks.
    adds x<top_u0>, x<low2>, x<high0>
    adcs x<top_u1>, x<low3>, x<high1>
    adc x<top_overlap_carry>, xzr, xzr
    adds x<top_adj0>, x<top_u0>, x<top_overlap_carry>
    adc x<top_adj1>, x<top_u1>, xzr
    adds x<top_out2>, x<low0>, x<top_u0>
    adcs x<top_out3>, x<low1>, x<top_u1>
    adcs x<top_out4>, x<high2>, x<top_adj0>
    adcs x<top_out5>, x<high3>, x<top_adj1>
    adc x<top_top>, x<top_overlap_carry>, xzr
    add x<top_top>, x<top_top>, x<negative>
    eor x<top_correction0>, x<cross0>, x<negative>
    eor x<top_correction1>, x<cross1>, x<negative>
    eor x<top_correction2>, x<cross2>, x<negative>
    eor x<top_correction3>, x<cross3>, x<negative>
    cmp x<negative>, #1
    adcs x<top_out2>, x<top_out2>, x<top_correction0>
    adcs x<top_out3>, x<top_out3>, x<top_correction1>
    adcs x<top_out4>, x<top_out4>, x<top_correction2>
    adcs x<top_out5>, x<top_out5>, x<top_correction3>
    adc x<top_top>, x<top_top>, xzr
    adds x<top_out6>, x<high2>, x<top_top>
    adc x<top_out7>, x<high3>, xzr
    lsl x<shift>, x<low0>, #32
    extr x<inverse_word2>, x<low1>, x<low0>, #32
    extr x<inverse_word3>, x<top_out2>, x<low1>, #32
    add x<inverse_word3>, x<inverse_word3>, x<low0>
    sub x<inverse_word3>, x<inverse_word3>, x<shift>
    adds x3, x<low1>, x<shift>
    adcs x4, x<top_out2>, x<inverse_word2>
    adcs x<inverse_top>, x<top_out3>, x<inverse_word3>
    extr x<t0>, x3, x<low0>, #32
    extr x<t1>, x4, x3, #32
    extr x<t2>, x<inverse_top>, x4, #32
    lsr x<t3>, x<inverse_top>, #32
    sbcs x<quotient0>, x<t2>, x<t0>
    sbcs x<quotient1>, x<t3>, x<t1>
    sbcs x<quotient2>, xzr, x<t2>
    sbc x<quotient3>, xzr, x<t3>
    cmp x<t1>, x<shift>
    adcs x<top_out4>, x<top_out4>, x<quotient0>
    adcs x<top_out5>, x<top_out5>, x<quotient1>
    adcs x<top_out6>, x<top_out6>, x<quotient2>
    adc x<top_out7>, x<top_out7>, x<quotient3>
    lsr x<sign_bit>, x<top_out7>, #63
    asr x<sign_mask>, x<top_out7>, #63
    lsl x<masked_middle>, x<sign_mask>, #32
    and x<masked_top>, x<sign_mask>, #0xffffffff
    adds x<top_out4>, x<top_out4>, x<sign_bit>
    adcs x<top_out5>, x<top_out5>, x<masked_middle>
    adcs x<top_out6>, x<top_out6>, x<sign_mask>
    adc x<top_out7>, x<top_out7>, x<masked_top>
    stp x<top_out4>, x<top_out5>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<top_out6>, x<top_out7>, [x0, #16] // @slothy:writes=[field_buffers]
slothy_zone0_end:

    ldp x19, x20, [sp, #0]
    ldp x21, x22, [sp, #16]
    ldp x23, x24, [sp, #32]
    add sp, sp, #48
    ret
.size fe2p224m2p96p1_montmul, .-fe2p224m2p96p1_montmul
.section .note.GNU-stack,"",%progbits
