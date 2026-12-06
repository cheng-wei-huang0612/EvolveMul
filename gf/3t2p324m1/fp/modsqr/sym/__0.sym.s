// @id: gf_fp_3t2p324m1modsqr__0
// @tags: scalar, radix64, canonical, divide-by-three, modsqr
// @parent:
// @note: Compute each off-diagonal product once before the division-by-three fold.

// The field uses six canonical little-endian 64-bit limbs and p = 3 * 2^324 - 1.
// x0 is the output pointer. x1 is A. x2 is B when present and x3 is C when present.
// For word multiplication, x2 holds any uint64_t by value.
// The shared memory tag keeps all input loads before stores for in-place calls.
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

    // Accumulate each off-diagonal product in its column before doubling.
    mul x<cross1>, x<a0>, x<a1>
    umulh x<cross2>, x<a0>, x<a1>
    mov x<cross3>, #0

    // Off-diagonal column 2.
    mul x<cross_low>, x<a0>, x<a2>
    umulh x<cross_high>, x<a0>, x<a2>
    adds x<cross2>, x<cross2>, x<cross_low>
    adcs x<cross3>, x<cross3>, x<cross_high>
    adc x<cross4>, xzr, xzr

    // Off-diagonal column 3.
    mul x<cross_low>, x<a0>, x<a3>
    umulh x<cross_high>, x<a0>, x<a3>
    adds x<cross3>, x<cross3>, x<cross_low>
    adcs x<cross4>, x<cross4>, x<cross_high>
    adc x<cross5>, xzr, xzr
    mul x<cross_low>, x<a1>, x<a2>
    umulh x<cross_high>, x<a1>, x<a2>
    adds x<cross3>, x<cross3>, x<cross_low>
    adcs x<cross4>, x<cross4>, x<cross_high>
    adc x<cross5>, x<cross5>, xzr

    // Off-diagonal column 4.
    mul x<cross_low>, x<a0>, x<a4>
    umulh x<cross_high>, x<a0>, x<a4>
    adds x<cross4>, x<cross4>, x<cross_low>
    adcs x<cross5>, x<cross5>, x<cross_high>
    adc x<cross6>, xzr, xzr
    mul x<cross_low>, x<a1>, x<a3>
    umulh x<cross_high>, x<a1>, x<a3>
    adds x<cross4>, x<cross4>, x<cross_low>
    adcs x<cross5>, x<cross5>, x<cross_high>
    adc x<cross6>, x<cross6>, xzr

    // Off-diagonal column 5.
    mul x<cross_low>, x<a0>, x<a5>
    umulh x<cross_high>, x<a0>, x<a5>
    adds x<cross5>, x<cross5>, x<cross_low>
    adcs x<cross6>, x<cross6>, x<cross_high>
    adc x<cross7>, xzr, xzr
    mul x<cross_low>, x<a1>, x<a4>
    umulh x<cross_high>, x<a1>, x<a4>
    adds x<cross5>, x<cross5>, x<cross_low>
    adcs x<cross6>, x<cross6>, x<cross_high>
    adc x<cross7>, x<cross7>, xzr
    mul x<cross_low>, x<a2>, x<a3>
    umulh x<cross_high>, x<a2>, x<a3>
    adds x<cross5>, x<cross5>, x<cross_low>
    adcs x<cross6>, x<cross6>, x<cross_high>
    adc x<cross7>, x<cross7>, xzr

    // Off-diagonal column 6.
    mul x<cross_low>, x<a1>, x<a5>
    umulh x<cross_high>, x<a1>, x<a5>
    adds x<cross6>, x<cross6>, x<cross_low>
    adcs x<cross7>, x<cross7>, x<cross_high>
    adc x<cross8>, xzr, xzr
    mul x<cross_low>, x<a2>, x<a4>
    umulh x<cross_high>, x<a2>, x<a4>
    adds x<cross6>, x<cross6>, x<cross_low>
    adcs x<cross7>, x<cross7>, x<cross_high>
    adc x<cross8>, x<cross8>, xzr

    // Off-diagonal column 7.
    mul x<cross_low>, x<a2>, x<a5>
    umulh x<cross_high>, x<a2>, x<a5>
    adds x<cross7>, x<cross7>, x<cross_low>
    adcs x<cross8>, x<cross8>, x<cross_high>
    adc x<cross9>, xzr, xzr
    mul x<cross_low>, x<a3>, x<a4>
    umulh x<cross_high>, x<a3>, x<a4>
    adds x<cross7>, x<cross7>, x<cross_low>
    adcs x<cross8>, x<cross8>, x<cross_high>
    adc x<cross9>, x<cross9>, xzr

    // Off-diagonal column 8.
    mul x<cross_low>, x<a3>, x<a5>
    umulh x<cross_high>, x<a3>, x<a5>
    adds x<cross8>, x<cross8>, x<cross_low>
    adcs x<cross9>, x<cross9>, x<cross_high>
    adc x<cross10>, xzr, xzr

    // Off-diagonal column 9.
    mul x<cross_low>, x<a4>, x<a5>
    umulh x<cross_high>, x<a4>, x<a5>
    adds x<cross9>, x<cross9>, x<cross_low>
    adc x<cross10>, x<cross10>, x<cross_high>

    // Double the cross sum, then add the diagonal squares.
    lsl x<product1>, x<cross1>, #1
    extr x<product2>, x<cross2>, x<cross1>, #63
    extr x<product3>, x<cross3>, x<cross2>, #63
    extr x<product4>, x<cross4>, x<cross3>, #63
    extr x<product5>, x<cross5>, x<cross4>, #63
    extr x<product6>, x<cross6>, x<cross5>, #63
    extr x<product7>, x<cross7>, x<cross6>, #63
    extr x<product8>, x<cross8>, x<cross7>, #63
    extr x<product9>, x<cross9>, x<cross8>, #63
    extr x<product10>, x<cross10>, x<cross9>, #63
    mul x<product0>, x<a0>, x<a0>
    umulh x<square_high>, x<a0>, x<a0>
    adds x<product1>, x<product1>, x<square_high>
    mul x<square_low>, x<a1>, x<a1>
    umulh x<square_high>, x<a1>, x<a1>
    adcs x<product2>, x<product2>, x<square_low>
    adcs x<product3>, x<product3>, x<square_high>
    mul x<square_low>, x<a2>, x<a2>
    umulh x<square_high>, x<a2>, x<a2>
    adcs x<product4>, x<product4>, x<square_low>
    adcs x<product5>, x<product5>, x<square_high>
    mul x<square_low>, x<a3>, x<a3>
    umulh x<square_high>, x<a3>, x<a3>
    adcs x<product6>, x<product6>, x<square_low>
    adcs x<product7>, x<product7>, x<square_high>
    mul x<square_low>, x<a4>, x<a4>
    umulh x<square_high>, x<a4>, x<a4>
    adcs x<product8>, x<product8>, x<square_low>
    adcs x<product9>, x<product9>, x<square_high>
    mul x<square_low>, x<a5>, x<a5>
    adc x<product10>, x<product10>, x<square_low>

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
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #32
    ret
.size fe3t2p324m1_sqr, .-fe3t2p324m1_sqr
.section .note.GNU-stack,"",%progbits
