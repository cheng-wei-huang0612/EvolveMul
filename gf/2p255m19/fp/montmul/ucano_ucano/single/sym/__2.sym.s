// @id: gf_sat64_2p255m19_fp_montmul__2
// @tags: sat64, fp, montmul, ucano-ucano, scalar, canonical, neon
// @parent: gf_sat64_2p255m19_fp_montmul__0
// @note: Keep the hyb23 product in registers with pipe-low-0-upper cancellation and mask correction.
// @p25519-recipe: hyb23:pipe-low-0-upper:mask
// @sat64-frame: 80
// @sat64-save-x19-x28: yes

// Four canonical little-endian limbs. Exact aliases read the values at entry.
.text
.p2align 6
.global fe25519_montmul
.type fe25519_montmul, %function
fe25519_montmul:
    sub sp, sp, #80
    stp x19, x20, [sp, #0]
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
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
    // Start exact division when the first product word is final.
    movz x<inv>, #51739
    movk x<inv>, #10347, lsl #16
    movk x<inv>, #41391, lsl #32
    movk x<inv>, #34492, lsl #48
    mov x<factor>, #19
    mul x<cancel0>, x<low0>, x<inv>
    umulh x<high>, x<cancel0>, x<factor>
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
    subs x<diff1>, x<low1>, x<high>
    cset x<debt>, cc
    mul x<cancel1>, x<diff1>, x<inv>
    umulh x<high>, x<cancel1>, x<factor>
    add x<high>, x<high>, x<debt>
    extr x<quotient0>, x<cancel1>, x<cancel0>, #1
    // high: a second Karatsuba level uses three 64x64 products.
    ldr q<dual1_raw_a>, [x1, #16] // @slothy:reads=[field_buffers]
    ldr q<dual1_raw_b>, [x2, #16] // @slothy:reads=[field_buffers]
    uzp1 v<dual1_al>.4s, v<dual1_raw_a>.4s, v<dual1_raw_a>.4s
    uzp2 v<dual1_ah>.4s, v<dual1_raw_a>.4s, v<dual1_raw_a>.4s
    uzp1 v<dual1_bl>.4s, v<dual1_raw_b>.4s, v<dual1_raw_b>.4s
    uzp2 v<dual1_bh>.4s, v<dual1_raw_b>.4s, v<dual1_raw_b>.4s
    umull v<dual1_low>.2d, v<dual1_al>.2s, v<dual1_bl>.2s
    umull v<dual1_high>.2d, v<dual1_ah>.2s, v<dual1_bh>.2s
    umull v<dual1_cross0>.2d, v<dual1_al>.2s, v<dual1_bh>.2s
    umull v<dual1_cross1>.2d, v<dual1_ah>.2s, v<dual1_bl>.2s
    and v<dual1_total>.16b, v<dual1_cross0>.16b, v<low_word_mask>.16b
    and v<dual1_cross_low1>.16b, v<dual1_cross1>.16b, v<low_word_mask>.16b
    add v<dual1_total>.2d, v<dual1_total>.2d, v<dual1_cross_low1>.2d
    usra v<dual1_total>.2d, v<dual1_low>.2d, #32
    usra v<dual1_high>.2d, v<dual1_cross0>.2d, #32
    usra v<dual1_high>.2d, v<dual1_cross1>.2d, #32
    usra v<dual1_high>.2d, v<dual1_total>.2d, #32
    sli v<dual1_low>.2d, v<dual1_total>.2d, #32
    umov x<high0>, v<dual1_low>.d[0]
    umov x<high1>, v<dual1_high>.d[0]
    umov x<high2>, v<dual1_low>.d[1]
    umov x<high3>, v<dual1_high>.d[1]
    subs x<highda>, x<a3>, x<a2>
    csetm x<highsa>, cc
    cneg x<highda>, x<highda>, cc
    subs x<highdb>, x<b3>, x<b2>
    csetm x<highsb>, cc
    cneg x<highdb>, x<highdb>, cc
    eon x<highneg>, x<highsa>, x<highsb>
    mul x<highz0>, x<highda>, x<highdb>
    umulh x<highz1>, x<highda>, x<highdb>
    // H0 + L2 is shared by the two middle output blocks.
    adds x<high_u0>, x<high1>, x<high2>
    adc x<high_overlap_carry>, xzr, xzr
    add x<high_adj0>, x<high_u0>, x<high_overlap_carry>
    adds x<high1>, x<high0>, x<high_u0>
    adcs x<high2>, x<high3>, x<high_adj0>
    adc x<high_top>, x<high_overlap_carry>, xzr
    add x<high_top>, x<high_top>, x<highneg>
    eor x<high_correction0>, x<highz0>, x<highneg>
    eor x<high_correction1>, x<highz1>, x<highneg>
    cmp x<highneg>, #1
    adcs x<high1>, x<high1>, x<high_correction0>
    adcs x<high2>, x<high2>, x<high_correction1>
    adc x<high3>, x<high3>, x<high_top>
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
    lsr x<wrap>, x<top_out3>, #63
    and x<wrap>, x<wrap>, x<low0>
    eor x<top_out3>, x<top_out3>, x<low0>, lsl #63
    subs x<diff2>, x<top_out2>, x<high>
    mul x<cancel2>, x<diff2>, x<inv>
    umulh x<high>, x<cancel2>, x<factor>
    extr x<quotient1>, x<cancel2>, x<cancel1>, #1
    sbcs x<diff3>, x<top_out3>, x<high>
    mul x<cancel3>, x<diff3>, x<inv>
    umulh x<high>, x<cancel3>, x<factor>
    extr x<quotient2>, x<cancel3>, x<cancel2>, #1
    lsr x<quotient3>, x<cancel3>, #1
    add x<fix>, x<wrap>, #19
    sbc x<fix>, x<fix>, x<high>
    adds x<top_out4>, x<top_out4>, x<fix>
    adcs x<top_out5>, x<top_out5>, xzr
    adcs x<top_out6>, x<top_out6>, xzr
    adc x<top_out7>, x<top_out7>, xzr
    adds x<top_out4>, x<top_out4>, x<quotient0>
    adcs x<top_out5>, x<top_out5>, x<quotient1>
    adcs x<top_out6>, x<top_out6>, x<quotient2>
    adc x<top_out7>, x<top_out7>, x<quotient3>
    mov x<gap>, #19
    cmp x<top_out7>, #0
    csel x<gap>, x<gap>, xzr, pl
    subs x<top_out4>, x<top_out4>, x<gap>
    sbcs x<top_out5>, x<top_out5>, xzr
    sbcs x<top_out6>, x<top_out6>, xzr
    sbc x<top_out7>, x<top_out7>, xzr
    and x<top_out7>, x<top_out7>, #0x7fffffffffffffff
    stp x<top_out4>, x<top_out5>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<top_out6>, x<top_out7>, [x0, #16] // @slothy:writes=[field_buffers]
slothy_zone0_end:
    ldp x19, x20, [sp, #0]
    ldp x21, x22, [sp, #16]
    ldp x23, x24, [sp, #32]
    ldp x25, x26, [sp, #48]
    ldp x27, x28, [sp, #64]
    add sp, sp, #80
    ret
.size fe25519_montmul, .-fe25519_montmul
.section .note.GNU-stack,"",%progbits
