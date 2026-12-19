// @id: gf_fp_3t2p324m1modmadd__1
// @tags: scalar, radix64, canonical, karatsuba-192
// @parent: gf_fp_3t2p324m1modmadd__0
// @note: Three 192-bit products and one folding reduction.

// Six canonical little-endian 64-bit limbs. Full uint64_t B in the word kernel.
// The memory tag orders input loads before stores, including for in-place calls.
.text
.p2align 6
.global fe3t2p324m1_madd
.type fe3t2p324m1_madd, %function
fe3t2p324m1_madd:
    stp x19, x20, [sp, #-80]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
slothy_zone0_begin:
    ldp x<a0>, x<a1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<a2>, x<a3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<a4>, x<a5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<b0>, x<b1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<b2>, x<b3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<b4>, x<b5>, [x2, #32] // @slothy:reads=[field_buffers]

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
    subs x<db0>, x<b3>, x<b0>
    sbcs x<db1>, x<b4>, x<b1>
    sbcs x<db2>, x<b5>, x<b2>
    csetm x<db_mask>, cc
    eor x<db0>, x<db0>, x<db_mask>
    eor x<db1>, x<db1>, x<db_mask>
    eor x<db2>, x<db2>, x<db_mask>
    and x<db_bit>, x<db_mask>, #1
    adds x<db0>, x<db0>, x<db_bit>
    adcs x<db1>, x<db1>, xzr
    adc x<db2>, x<db2>, xzr
    eon x<negative>, x<da_mask>, x<db_mask>

    // Low diagonal.

    // Product row 0, shifted by 0 bits.
    mul x<product0>, x<a0>, x<b0>
    umulh x<row_high0>, x<a0>, x<b0>
    mul x<product1>, x<a0>, x<b1>
    umulh x<row_high1>, x<a0>, x<b1>
    mul x<product2>, x<a0>, x<b2>
    umulh x<row_high2>, x<a0>, x<b2>
    adds x<product1>, x<product1>, x<row_high0>
    adcs x<product2>, x<product2>, x<row_high1>
    adc x<product3>, x<row_high2>, xzr

    // Product row 1, shifted by 64 bits.
    mul x<row_low>, x<a1>, x<b0>
    umulh x<row_high0>, x<a1>, x<b0>
    adds x<product1>, x<product1>, x<row_low>
    mul x<row_low>, x<a1>, x<b1>
    umulh x<row_high1>, x<a1>, x<b1>
    adcs x<product2>, x<product2>, x<row_low>
    mul x<row_low>, x<a1>, x<b2>
    umulh x<row_high2>, x<a1>, x<b2>
    adcs x<product3>, x<product3>, x<row_low>
    adc x<product4>, xzr, xzr
    adds x<product2>, x<product2>, x<row_high0>
    adcs x<product3>, x<product3>, x<row_high1>
    adc x<product4>, x<product4>, x<row_high2>

    // Product row 2, shifted by 128 bits.
    mul x<row_low>, x<a2>, x<b0>
    umulh x<row_high0>, x<a2>, x<b0>
    adds x<product2>, x<product2>, x<row_low>
    mul x<row_low>, x<a2>, x<b1>
    umulh x<row_high1>, x<a2>, x<b1>
    adcs x<product3>, x<product3>, x<row_low>
    mul x<row_low>, x<a2>, x<b2>
    umulh x<row_high2>, x<a2>, x<b2>
    adcs x<product4>, x<product4>, x<row_low>
    adc x<product5>, xzr, xzr
    adds x<product3>, x<product3>, x<row_high0>
    adcs x<product4>, x<product4>, x<row_high1>
    adc x<product5>, x<product5>, x<row_high2>

    // High diagonal fits in five words because both high inputs are below 2^134.

    // Product row 0, shifted by 0 bits.
    mul x<product6>, x<a3>, x<b3>
    umulh x<row_high0>, x<a3>, x<b3>
    mul x<product7>, x<a3>, x<b4>
    umulh x<row_high1>, x<a3>, x<b4>
    mul x<product8>, x<a3>, x<b5>
    umulh x<row_high2>, x<a3>, x<b5>
    adds x<product7>, x<product7>, x<row_high0>
    adcs x<product8>, x<product8>, x<row_high1>
    adc x<product9>, x<row_high2>, xzr

    // Product row 1, shifted by 64 bits.
    mul x<row_low>, x<a4>, x<b3>
    umulh x<row_high0>, x<a4>, x<b3>
    adds x<product7>, x<product7>, x<row_low>
    mul x<row_low>, x<a4>, x<b4>
    umulh x<row_high1>, x<a4>, x<b4>
    adcs x<product8>, x<product8>, x<row_low>
    mul x<row_low>, x<a4>, x<b5>
    umulh x<row_high2>, x<a4>, x<b5>
    adcs x<product9>, x<product9>, x<row_low>
    adc x<product10>, xzr, xzr
    adds x<product8>, x<product8>, x<row_high0>
    adcs x<product9>, x<product9>, x<row_high1>
    adc x<product10>, x<product10>, x<row_high2>

    // Product row 2, shifted by 128 bits.
    mul x<row_low>, x<a5>, x<b3>
    umulh x<row_high0>, x<a5>, x<b3>
    adds x<product8>, x<product8>, x<row_low>
    mul x<row_low>, x<a5>, x<b4>
    umulh x<row_high1>, x<a5>, x<b4>
    adcs x<product9>, x<product9>, x<row_low>
    mul x<row_low>, x<a5>, x<b5>
    adcs x<product10>, x<product10>, x<row_low>
    adds x<product9>, x<product9>, x<row_high0>
    adc x<product10>, x<product10>, x<row_high1>

    // Absolute difference product.

    // Product row 0, shifted by 0 bits.
    mul x<middle0>, x<da0>, x<db0>
    umulh x<row_high0>, x<da0>, x<db0>
    mul x<middle1>, x<da0>, x<db1>
    umulh x<row_high1>, x<da0>, x<db1>
    mul x<middle2>, x<da0>, x<db2>
    umulh x<row_high2>, x<da0>, x<db2>
    adds x<middle1>, x<middle1>, x<row_high0>
    adcs x<middle2>, x<middle2>, x<row_high1>
    adc x<middle3>, x<row_high2>, xzr

    // Product row 1, shifted by 64 bits.
    mul x<row_low>, x<da1>, x<db0>
    umulh x<row_high0>, x<da1>, x<db0>
    adds x<middle1>, x<middle1>, x<row_low>
    mul x<row_low>, x<da1>, x<db1>
    umulh x<row_high1>, x<da1>, x<db1>
    adcs x<middle2>, x<middle2>, x<row_low>
    mul x<row_low>, x<da1>, x<db2>
    umulh x<row_high2>, x<da1>, x<db2>
    adcs x<middle3>, x<middle3>, x<row_low>
    adc x<middle4>, xzr, xzr
    adds x<middle2>, x<middle2>, x<row_high0>
    adcs x<middle3>, x<middle3>, x<row_high1>
    adc x<middle4>, x<middle4>, x<row_high2>

    // Product row 2, shifted by 128 bits.
    mul x<row_low>, x<da2>, x<db0>
    umulh x<row_high0>, x<da2>, x<db0>
    adds x<middle2>, x<middle2>, x<row_low>
    mul x<row_low>, x<da2>, x<db1>
    umulh x<row_high1>, x<da2>, x<db1>
    adcs x<middle3>, x<middle3>, x<row_low>
    mul x<row_low>, x<da2>, x<db2>
    umulh x<row_high2>, x<da2>, x<db2>
    adcs x<middle4>, x<middle4>, x<row_low>
    adc x<middle5>, xzr, xzr
    adds x<middle3>, x<middle3>, x<row_high0>
    adcs x<middle4>, x<middle4>, x<row_high1>
    adc x<middle5>, x<middle5>, x<row_high2>

    // Merge the diagonals and signed difference into the middle 384-bit coefficient.
    eor x<middle0>, x<middle0>, x<negative>
    eor x<middle1>, x<middle1>, x<negative>
    eor x<middle2>, x<middle2>, x<negative>
    eor x<middle3>, x<middle3>, x<negative>
    eor x<middle4>, x<middle4>, x<negative>
    eor x<middle5>, x<middle5>, x<negative>
    cmp x<negative>, #1
    adcs x<middle0>, x<middle0>, x<product0>
    adcs x<middle1>, x<middle1>, x<product1>
    adcs x<middle2>, x<middle2>, x<product2>
    adcs x<middle3>, x<middle3>, x<product3>
    adcs x<middle4>, x<middle4>, x<product4>
    adc x<middle5>, x<middle5>, x<product5>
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

    // Add C to the exact wide product. AB+C is still below p^2.
    ldp x<addend0>, x<addend1>, [x3, #0] // @slothy:reads=[field_buffers]
    ldp x<addend2>, x<addend3>, [x3, #16] // @slothy:reads=[field_buffers]
    ldp x<addend4>, x<addend5>, [x3, #32] // @slothy:reads=[field_buffers]
    adds x<product0>, x<product0>, x<addend0>
    adcs x<product1>, x<product1>, x<addend1>
    adcs x<product2>, x<product2>, x<addend2>
    adcs x<product3>, x<product3>, x<addend3>
    adcs x<product4>, x<product4>, x<addend4>
    adcs x<product5>, x<product5>, x<addend5>
    adcs x<product6>, x<product6>, xzr
    adcs x<product7>, x<product7>, xzr
    adcs x<product8>, x<product8>, xzr
    adcs x<product9>, x<product9>, xzr
    adc x<product10>, x<product10>, xzr

    // Split T = L + 2^324*H. The low four bits of word five belong to L.
    extr x<high0>, x<product6>, x<product5>, #4
    extr x<high1>, x<product7>, x<product6>, #4
    extr x<high2>, x<product8>, x<product7>, #4
    extr x<high3>, x<product9>, x<product8>, #4
    extr x<high4>, x<product10>, x<product9>, #4
    lsr x<high5>, x<product10>, #4

    // Divide H by 3 in radix B=2^64. B = 3*0x5555555555555555 + 1.
    // floor(h/3) = UMULH(h,0xaaaaaaaaaaaaaaab) >> 1 for every word h.
    mov x<reciprocal3>, #0xaaaaaaaaaaaaaaaa
    add x<reciprocal3>, x<reciprocal3>, #1
    mov x<radix_third>, #0x5555555555555555
    umulh x<quotient5>, x<high5>, x<reciprocal3>
    lsr x<quotient5>, x<quotient5>, #1
    add x<triple>, x<quotient5>, x<quotient5>, lsl #1
    sub x<remainder>, x<high5>, x<triple>
    umulh x<quotient4>, x<high4>, x<reciprocal3>
    lsr x<quotient4>, x<quotient4>, #1
    add x<triple>, x<quotient4>, x<quotient4>, lsl #1
    sub x<word_remainder>, x<high4>, x<triple>
    add x<remainder_sum>, x<remainder>, x<word_remainder>
    subs x<reduced_remainder>, x<remainder_sum>, #3
    madd x<quotient4>, x<remainder>, x<radix_third>, x<quotient4>
    adc x<quotient4>, x<quotient4>, xzr
    csel x<remainder>, x<reduced_remainder>, x<remainder_sum>, cs
    umulh x<quotient3>, x<high3>, x<reciprocal3>
    lsr x<quotient3>, x<quotient3>, #1
    add x<triple>, x<quotient3>, x<quotient3>, lsl #1
    sub x<word_remainder>, x<high3>, x<triple>
    add x<remainder_sum>, x<remainder>, x<word_remainder>
    subs x<reduced_remainder>, x<remainder_sum>, #3
    madd x<quotient3>, x<remainder>, x<radix_third>, x<quotient3>
    adc x<quotient3>, x<quotient3>, xzr
    csel x<remainder>, x<reduced_remainder>, x<remainder_sum>, cs
    umulh x<quotient2>, x<high2>, x<reciprocal3>
    lsr x<quotient2>, x<quotient2>, #1
    add x<triple>, x<quotient2>, x<quotient2>, lsl #1
    sub x<word_remainder>, x<high2>, x<triple>
    add x<remainder_sum>, x<remainder>, x<word_remainder>
    subs x<reduced_remainder>, x<remainder_sum>, #3
    madd x<quotient2>, x<remainder>, x<radix_third>, x<quotient2>
    adc x<quotient2>, x<quotient2>, xzr
    csel x<remainder>, x<reduced_remainder>, x<remainder_sum>, cs
    umulh x<quotient1>, x<high1>, x<reciprocal3>
    lsr x<quotient1>, x<quotient1>, #1
    add x<triple>, x<quotient1>, x<quotient1>, lsl #1
    sub x<word_remainder>, x<high1>, x<triple>
    add x<remainder_sum>, x<remainder>, x<word_remainder>
    subs x<reduced_remainder>, x<remainder_sum>, #3
    madd x<quotient1>, x<remainder>, x<radix_third>, x<quotient1>
    adc x<quotient1>, x<quotient1>, xzr
    csel x<remainder>, x<reduced_remainder>, x<remainder_sum>, cs
    umulh x<quotient0>, x<high0>, x<reciprocal3>
    lsr x<quotient0>, x<quotient0>, #1
    add x<triple>, x<quotient0>, x<quotient0>, lsl #1
    sub x<word_remainder>, x<high0>, x<triple>
    add x<remainder_sum>, x<remainder>, x<word_remainder>
    subs x<reduced_remainder>, x<remainder_sum>, #3
    madd x<quotient0>, x<remainder>, x<radix_third>, x<quotient0>
    adc x<quotient0>, x<quotient0>, xzr
    csel x<remainder>, x<reduced_remainder>, x<remainder_sum>, cs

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
    ldp x27, x28, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #80
    ret
.size fe3t2p324m1_madd, .-fe3t2p324m1_madd
.section .note.GNU-stack,"",%progbits
