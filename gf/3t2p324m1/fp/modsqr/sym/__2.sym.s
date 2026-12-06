// @id: gf_fp_3t2p324m1modsqr__2
// @tags: scalar, radix64, canonical, karatsuba-prefix-division
// @parent: gf_fp_3t2p324m1modsqr__1
// @note: Find high-word remainders with a residue prefix sum and recover quotient digits independently.

// Six canonical little-endian 64-bit limbs. Full uint64_t B in the word kernel.
// The memory tag orders input loads before stores, including for in-place calls.
.text
.p2align 6
.global fe3t2p324m1_sqr
.type fe3t2p324m1_sqr, %function
fe3t2p324m1_sqr:
    stp x19, x20, [sp, #-32]!
    stp x21, x22, [sp, #16]
slothy_zone0_begin:
    ldp x<a0>, x<a1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<a2>, x<a3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<a4>, x<a5>, [x1, #32] // @slothy:reads=[field_buffers]

    // Subtractive split at bit 192. Keep the absolute differences in registers.
    subs x<da0>, x<a3>, x<a0>
    sbcs x<da1>, x<a4>, x<a1>
    sbcs x<da2>, x<a5>, x<a2>
    csetm x<da_mask>, cc
    eor x<da0>, x<da0>, x<da_mask>
    eor x<da1>, x<da1>, x<da_mask>
    eor x<da2>, x<da2>, x<da_mask>
    and x<da_bit>, x<da_mask>, #1
    adds x<da0>, x<da0>, x<da_bit>
    adcs x<da1>, x<da1>, xzr
    adc x<da2>, x<da2>, xzr

    // Low diagonal.
    mul x<leaf_cross1>, x<a0>, x<a1>
    umulh x<leaf_cross2>, x<a0>, x<a1>
    mul x<leaf_low>, x<a0>, x<a2>
    umulh x<leaf_high>, x<a0>, x<a2>
    adds x<leaf_cross2>, x<leaf_cross2>, x<leaf_low>
    adc x<leaf_cross3>, x<leaf_high>, xzr
    mul x<leaf_low>, x<a1>, x<a2>
    umulh x<leaf_high>, x<a1>, x<a2>
    adds x<leaf_cross3>, x<leaf_cross3>, x<leaf_low>
    adc x<leaf_cross4>, x<leaf_high>, xzr
    lsl x<product1>, x<leaf_cross1>, #1
    extr x<product2>, x<leaf_cross2>, x<leaf_cross1>, #63
    extr x<product3>, x<leaf_cross3>, x<leaf_cross2>, #63
    extr x<product4>, x<leaf_cross4>, x<leaf_cross3>, #63
    lsr x<product5>, x<leaf_cross4>, #63
    mul x<product0>, x<a0>, x<a0>
    umulh x<leaf_high>, x<a0>, x<a0>
    adds x<product1>, x<product1>, x<leaf_high>
    mul x<leaf_low>, x<a1>, x<a1>
    umulh x<leaf_high>, x<a1>, x<a1>
    adcs x<product2>, x<product2>, x<leaf_low>
    adcs x<product3>, x<product3>, x<leaf_high>
    mul x<leaf_low>, x<a2>, x<a2>
    umulh x<leaf_high>, x<a2>, x<a2>
    adcs x<product4>, x<product4>, x<leaf_low>
    adc x<product5>, x<product5>, x<leaf_high>

    // High diagonal fits in five words because both high inputs are below 2^134.
    mul x<leaf_cross1>, x<a3>, x<a4>
    umulh x<leaf_cross2>, x<a3>, x<a4>
    mul x<leaf_low>, x<a3>, x<a5>
    umulh x<leaf_high>, x<a3>, x<a5>
    adds x<leaf_cross2>, x<leaf_cross2>, x<leaf_low>
    adc x<leaf_cross3>, x<leaf_high>, xzr
    mul x<leaf_low>, x<a4>, x<a5>
    umulh x<leaf_high>, x<a4>, x<a5>
    adds x<leaf_cross3>, x<leaf_cross3>, x<leaf_low>
    adc x<leaf_cross4>, x<leaf_high>, xzr
    lsl x<product7>, x<leaf_cross1>, #1
    extr x<product8>, x<leaf_cross2>, x<leaf_cross1>, #63
    extr x<product9>, x<leaf_cross3>, x<leaf_cross2>, #63
    extr x<product10>, x<leaf_cross4>, x<leaf_cross3>, #63
    mul x<product6>, x<a3>, x<a3>
    umulh x<leaf_high>, x<a3>, x<a3>
    adds x<product7>, x<product7>, x<leaf_high>
    mul x<leaf_low>, x<a4>, x<a4>
    umulh x<leaf_high>, x<a4>, x<a4>
    adcs x<product8>, x<product8>, x<leaf_low>
    adcs x<product9>, x<product9>, x<leaf_high>
    mul x<leaf_low>, x<a5>, x<a5>
    adc x<product10>, x<product10>, x<leaf_low>

    // Absolute difference product.
    mul x<leaf_cross1>, x<da0>, x<da1>
    umulh x<leaf_cross2>, x<da0>, x<da1>
    mul x<leaf_low>, x<da0>, x<da2>
    umulh x<leaf_high>, x<da0>, x<da2>
    adds x<leaf_cross2>, x<leaf_cross2>, x<leaf_low>
    adc x<leaf_cross3>, x<leaf_high>, xzr
    mul x<leaf_low>, x<da1>, x<da2>
    umulh x<leaf_high>, x<da1>, x<da2>
    adds x<leaf_cross3>, x<leaf_cross3>, x<leaf_low>
    adc x<leaf_cross4>, x<leaf_high>, xzr
    lsl x<middle1>, x<leaf_cross1>, #1
    extr x<middle2>, x<leaf_cross2>, x<leaf_cross1>, #63
    extr x<middle3>, x<leaf_cross3>, x<leaf_cross2>, #63
    extr x<middle4>, x<leaf_cross4>, x<leaf_cross3>, #63
    lsr x<middle5>, x<leaf_cross4>, #63
    mul x<middle0>, x<da0>, x<da0>
    umulh x<leaf_high>, x<da0>, x<da0>
    adds x<middle1>, x<middle1>, x<leaf_high>
    mul x<leaf_low>, x<da1>, x<da1>
    umulh x<leaf_high>, x<da1>, x<da1>
    adcs x<middle2>, x<middle2>, x<leaf_low>
    adcs x<middle3>, x<middle3>, x<leaf_high>
    mul x<leaf_low>, x<da2>, x<da2>
    umulh x<leaf_high>, x<da2>, x<da2>
    adcs x<middle4>, x<middle4>, x<leaf_low>
    adc x<middle5>, x<middle5>, x<leaf_high>

    // Merge the diagonals and signed difference into the middle 384-bit coefficient.
    subs x<middle0>, x<product0>, x<middle0>
    sbcs x<middle1>, x<product1>, x<middle1>
    sbcs x<middle2>, x<product2>, x<middle2>
    sbcs x<middle3>, x<product3>, x<middle3>
    sbcs x<middle4>, x<product4>, x<middle4>
    sbc x<middle5>, x<product5>, x<middle5>
    adds x<middle0>, x<middle0>, x<product6>
    adcs x<middle1>, x<middle1>, x<product7>
    adcs x<middle2>, x<middle2>, x<product8>
    adcs x<middle3>, x<middle3>, x<product9>
    adcs x<middle4>, x<middle4>, x<product10>
    adc x<middle5>, x<middle5>, xzr
    adds x<product3>, x<product3>, x<middle0>
    adcs x<product4>, x<product4>, x<middle1>
    adcs x<product5>, x<product5>, x<middle2>
    adcs x<product6>, x<product6>, x<middle3>
    adcs x<product7>, x<product7>, x<middle4>
    adcs x<product8>, x<product8>, x<middle5>
    adcs x<product9>, x<product9>, xzr
    adc x<product10>, x<product10>, xzr

    // Split T = L + 2^324*H. The low four bits of word five belong to L.
    extr x<high0>, x<product6>, x<product5>, #4
    extr x<high1>, x<product7>, x<product6>, #4
    extr x<high2>, x<product8>, x<product7>, #4
    extr x<high3>, x<product9>, x<product8>, #4
    extr x<high4>, x<product10>, x<product9>, #4
    lsr x<high5>, x<product10>, #4

    // Sum the independent word residues because 2^64 is 1 modulo 3.
    // Two bits per table entry give the exact remainder of each suffix.
    // Each quotient word is (h_i - suffix_remainder) * inverse(3) modulo 2^64.
    mov x<reciprocal3>, #0xaaaaaaaaaaaaaaaa
    add x<reciprocal3>, x<reciprocal3>, #1
    movz x<residue_table>, #0x4924
    movk x<residue_table>, #0x92, lsl #16
    umulh x<quotient5>, x<high5>, x<reciprocal3>
    lsr x<quotient5>, x<quotient5>, #1
    add x<triple>, x<quotient5>, x<quotient5>, lsl #1
    sub x<word_residue>, x<high5>, x<triple>
    lsl x<residue_index>, x<word_residue>, #1
    umulh x<word_third>, x<high4>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<high4>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient4>, x<high4>, x<remainder>
    mul x<quotient4>, x<quotient4>, x<reciprocal3>
    umulh x<word_third>, x<high3>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<high3>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient3>, x<high3>, x<remainder>
    mul x<quotient3>, x<quotient3>, x<reciprocal3>
    umulh x<word_third>, x<high2>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<high2>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient2>, x<high2>, x<remainder>
    mul x<quotient2>, x<quotient2>, x<reciprocal3>
    umulh x<word_third>, x<high1>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<high1>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient1>, x<high1>, x<remainder>
    mul x<quotient1>, x<quotient1>, x<reciprocal3>
    umulh x<word_third>, x<high0>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<high0>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient0>, x<high0>, x<remainder>
    mul x<quotient0>, x<quotient0>, x<reciprocal3>

    // Fold H = 3*Q + r into X = L + Q + 2^324*r.
    and x<product5>, x<product5>, #0xf
    add x<product5>, x<product5>, x<remainder>, lsl #4
    adds x<product0>, x<product0>, x<quotient0>
    adcs x<product1>, x<product1>, x<quotient1>
    adcs x<product2>, x<product2>, x<quotient2>
    adcs x<product3>, x<product3>, x<quotient3>
    adcs x<product4>, x<product4>, x<quotient4>
    adc x<product5>, x<product5>, x<quotient5>

    // X <= 2p-1. Subtract p = 48*2^320-1 once when X >= p.
    adds x<reduced0>, x<product0>, #1
    adcs x<reduced1>, x<product1>, xzr
    adcs x<reduced2>, x<product2>, xzr
    adcs x<reduced3>, x<product3>, xzr
    adcs x<reduced4>, x<product4>, xzr
    adc x<reduced5>, x<product5>, xzr
    subs x<reduced5>, x<reduced5>, #48
    csel x<product0>, x<reduced0>, x<product0>, cs
    csel x<product1>, x<reduced1>, x<product1>, cs
    csel x<product2>, x<reduced2>, x<product2>, cs
    csel x<product3>, x<reduced3>, x<product3>, cs
    csel x<product4>, x<reduced4>, x<product4>, cs
    csel x<product5>, x<reduced5>, x<product5>, cs
    stp x<product0>, x<product1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<product2>, x<product3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<product4>, x<product5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone0_end:
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #32
    ret
.size fe3t2p324m1_sqr, .-fe3t2p324m1_sqr
.section .note.GNU-stack,"",%progbits
