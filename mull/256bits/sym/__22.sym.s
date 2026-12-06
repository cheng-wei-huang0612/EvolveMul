// @id: mull_256bits__22
// @tags: karatsuba, narrow-words, paired-neon, mixed-word-products, fmov-pack
// @parent: mull_256bits__20
// @note: Co-schedule diagonal rewrites lhx and difference product rewrites xxx.

// ABI: x0 = out[8], x1 = a[4], x2 = b[4].
// Full unsigned little-endian product; disjoint eight-byte-aligned buffers.
// Inputs are preserved; only public fixed offsets are used.
.text
.p2align 6
.global mul256
.type mul256, %function
mul256:
    stp x19, x20, [sp, #-48]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
slothy_zone0_begin:
    movi v<word_mask>.2d, #0x00000000ffffffff
    ldp x<a0>, x<a1>, [x1, #0]
    ldp x<b0>, x<b1>, [x2, #0]
    ldp x<a2>, x<a3>, [x1, #16]
    ldp x<b2>, x<b3>, [x2, #16]
    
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
    ldr q<lowpair0_a>, [x1, #0]
    ldr q<lowpair0_b>, [x2, #0]
    rev64 v<lowpair0_reversed>.4s, v<lowpair0_b>.4s
    mul v<lowpair0_cross>.4s, v<lowpair0_a>.4s, v<lowpair0_reversed>.4s
    addp v<lowpair0_cross>.4s, v<lowpair0_cross>.4s, v<lowpair0_cross>.4s
    umulh x<low1>, x<a0>, x<b0>
    umulh x<low3>, x<a1>, x<b1>
    umull x<lowpair0_low0>, w<a0>, w<b0>
    umull x<lowpair0_low1>, w<a1>, w<b1>
    umov x<lowpair0_fold>, v<lowpair0_cross>.d[0]
    add x<low0>, x<lowpair0_low0>, x<lowpair0_fold>, lsl #32
    and x<lowpair0_cross1>, x<lowpair0_fold>, #0xffffffff00000000
    add x<low2>, x<lowpair0_low1>, x<lowpair0_cross1>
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
    ldr q<highpair1_a>, [x1, #16]
    ldr q<highpair1_b>, [x2, #16]
    mul x<high0>, x<a2>, x<b2>
    mul x<high2>, x<a3>, x<b3>
    uzp1 v<highpair1_a_lo>.4s, v<highpair1_a>.4s, v<highpair1_a>.4s
    uzp2 v<highpair1_a_hi>.4s, v<highpair1_a>.4s, v<highpair1_a>.4s
    uzp1 v<highpair1_b_lo>.4s, v<highpair1_b>.4s, v<highpair1_b>.4s
    uzp2 v<highpair1_b_hi>.4s, v<highpair1_b>.4s, v<highpair1_b>.4s
    umull v<highpair1_cross0>.2d, v<highpair1_a_lo>.2s, v<highpair1_b_hi>.2s
    umull v<highpair1_cross1>.2d, v<highpair1_a_hi>.2s, v<highpair1_b_lo>.2s
    umull v<highpair1_base>.2d, v<highpair1_a_hi>.2s, v<highpair1_b_hi>.2s
    and v<highpair1_bottom0>.16b, v<highpair1_cross0>.16b, v<word_mask>.16b
    and v<highpair1_bottom1>.16b, v<highpair1_cross1>.16b, v<word_mask>.16b
    add v<highpair1_cross_low>.2d, v<highpair1_bottom0>.2d, v<highpair1_bottom1>.2d
    usra v<highpair1_base>.2d, v<highpair1_cross0>.2d, #32
    usra v<highpair1_base>.2d, v<highpair1_cross1>.2d, #32
    usra v<highpair1_base>.2d, v<highpair1_cross_low>.2d, #32
    and v<highpair1_cross_low>.16b, v<highpair1_cross_low>.16b, v<word_mask>.16b
    umov x<highpair1_partial>, v<highpair1_base>.d[0]
    umov x<highpair1_comparison>, v<highpair1_cross_low>.d[0]
    lsr x<highpair1_low_hi>, x<high0>, #32
    cmp x<highpair1_low_hi>, x<highpair1_comparison>
    cset x<highpair1_borrow>, cc
    add x<high1>, x<highpair1_partial>, x<highpair1_borrow>
    umov x<highpair1_partial>, v<highpair1_base>.d[1]
    umov x<highpair1_comparison>, v<highpair1_cross_low>.d[1]
    lsr x<highpair1_low_hi>, x<high2>, #32
    cmp x<highpair1_low_hi>, x<highpair1_comparison>
    cset x<highpair1_borrow>, cc
    add x<high3>, x<highpair1_partial>, x<highpair1_borrow>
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
    stp x<low0>, x<low1>, [x0, #0]
    stp x<top_out2>, x<top_out3>, [x0, #16]
    stp x<top_out4>, x<top_out5>, [x0, #32]
    stp x<top_out6>, x<top_out7>, [x0, #48]
slothy_zone0_end:
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #48
    ret
.size mul256, .-mul256
.section .note.GNU-stack,"",%progbits
