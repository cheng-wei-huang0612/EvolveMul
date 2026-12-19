// @id: gf_sat64_2p224m2p96a1_fp_montmul__1
// @tags: sat64, fp, montmul, ucano-ucano, fixed-scratch, neon, fmov-pack
// @parent: gf_sat64_2p224m2p96a1_fp_montmul__0
// @sat64-recipe: p224-hybrid-mull-closed
// @note: Use the 256-bit hybrid Karatsuba product with P-224 REDC.
// @sat64-frame: 48
// @sat64-save-x19-x24: yes
// @region-live-gprs: x3, x4

// ABI: x0 = out, x1 = a, x2 = b. Each buffer holds 4 little-endian words.
// Coefficients are canonical modulo 2^224-2^96+1.
// R is 2^256. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe2p224m2p96a1_montmul
.type fe2p224m2p96a1_montmul, %function
fe2p224m2p96a1_montmul:
    sub sp, sp, #48
    stp x19, x20, [sp, #0]
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]

// Keep the proven hybrid Karatsuba output in registers for P-224 REDC.
slothy_zone0_begin:
    movi v<low_word_mask>.2d, #0x00000000ffffffff
    ldr x<a0>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr x<a1>, [x1, #8] // @slothy:reads=[field_buffers]
    ldr x<b0>, [x2, #0] // @slothy:reads=[field_buffers]
    ldr x<b1>, [x2, #8] // @slothy:reads=[field_buffers]
    ldr x<a2>, [x1, #16] // @slothy:reads=[field_buffers]
    ldr x<a3>, [x1, #24] // @slothy:reads=[field_buffers]
    ldr x<b2>, [x2, #16] // @slothy:reads=[field_buffers]
    ldr x<b3>, [x2, #24] // @slothy:reads=[field_buffers]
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
    mov x<zero>, #0
    subs x3, x<zero>, x<low0>
    sbcs x4, x<zero>, x<low1>
    sbcs x<m2>, x<zero>, x<top_out2>
    sbc x<m3>, x<zero>, x<top_out3>
    lsl x<shift>, x<low0>, #32
    subs x4, x4, x<shift>
    extr x<next>, x<low1>, x<low0>, #32
    sbcs x<m2>, x<m2>, x<next>
    extr x<next>, x<top_out2>, x<low1>, #32
    sbc x<m3>, x<m3>, x<next>
    add x<m3>, x<m3>, x<shift>
    sub x<m3>, x<m3>, x<low0>
    adds x<discard>, x<low0>, x3
    adcs x<discard>, x<low1>, x4
    adcs x<discard>, x<top_out2>, x<m2>
    adcs x<top>, x<top_out3>, x<m3>
    adc x<e>, xzr, xzr
    lsl x<shift>, x3, #32
    adds x<discard>, x<top>, x<shift>
    adc x<e>, x<e>, xzr
    extr x<a0>, x4, x3, #32
    extr x<a1>, x<m2>, x4, #32
    extr x<a2>, x<m3>, x<m2>, #32
    lsr x<a3>, x<m3>, #32
    subs x<a0>, x<a0>, x<a2>
    sbcs x<a1>, x<a1>, x<a3>
    sbcs x<a2>, x<a2>, xzr
    sbc x<a3>, x<a3>, xzr
    adds x<top_out4>, x<top_out4>, x<e>
    adcs x<top_out5>, x<top_out5>, xzr
    adcs x<top_out6>, x<top_out6>, xzr
    adc x<top_out7>, x<top_out7>, xzr
    adds x<top_out4>, x<top_out4>, x<a0>
    adcs x<top_out5>, x<top_out5>, x<a1>
    adcs x<top_out6>, x<top_out6>, x<a2>
    adc x<top_out7>, x<top_out7>, x<a3>
    subs x<reduced0>, x<top_out4>, #1
    mov x<modulus_word>, #0xffffffff00000000
    sbcs x<reduced1>, x<top_out5>, x<modulus_word>
    mov x<modulus_word>, #0xffffffffffffffff
    sbcs x<reduced2>, x<top_out6>, x<modulus_word>
    mov x<modulus_word>, #0xffffffff
    sbcs x<reduced3>, x<top_out7>, x<modulus_word>
    csel x<reduced0>, x<reduced0>, x<top_out4>, cs
    str x<reduced0>, [x0, #0] // @slothy:writes=[field_buffers]
    csel x<reduced1>, x<reduced1>, x<top_out5>, cs
    str x<reduced1>, [x0, #8] // @slothy:writes=[field_buffers]
    csel x<reduced2>, x<reduced2>, x<top_out6>, cs
    str x<reduced2>, [x0, #16] // @slothy:writes=[field_buffers]
    csel x<reduced3>, x<reduced3>, x<top_out7>, cs
    str x<reduced3>, [x0, #24] // @slothy:writes=[field_buffers]
slothy_zone0_end:

    ldp x19, x20, [sp, #0]
    ldp x21, x22, [sp, #16]
    ldp x23, x24, [sp, #32]
    add sp, sp, #48
    ret
.size fe2p224m2p96a1_montmul, .-fe2p224m2p96a1_montmul
.section .note.GNU-stack,"",%progbits
