// @id: gf_fp_3t2p324m1modmul_u64__0
// @tags: scalar, radix64, canonical, divide-by-three, modmul-u64
// @parent:
// @note: One product row and a two-word division-by-three fold.

// The field uses six canonical little-endian 64-bit limbs and p = 3 * 2^324 - 1.
// x0 is the output pointer. x1 is A. x2 is B when present and x3 is C when present.
// For word multiplication, x2 holds any uint64_t by value.
// The shared memory tag keeps all input loads before stores for in-place calls.
.text
.p2align 6
.global fe3t2p324m1_mul_u64
.type fe3t2p324m1_mul_u64, %function
fe3t2p324m1_mul_u64:
slothy_zone0_begin:
    ldp x<a0>, x<a1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<a2>, x<a3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<a4>, x<a5>, [x1, #32] // @slothy:reads=[field_buffers]

    // Product row 0, shifted by 0 bits.
    mul x<product0>, x2, x<a0>
    umulh x<row_high0>, x2, x<a0>
    mul x<product1>, x2, x<a1>
    umulh x<row_high1>, x2, x<a1>
    mul x<product2>, x2, x<a2>
    umulh x<row_high2>, x2, x<a2>
    mul x<product3>, x2, x<a3>
    umulh x<row_high3>, x2, x<a3>
    mul x<product4>, x2, x<a4>
    umulh x<row_high4>, x2, x<a4>
    mul x<product5>, x2, x<a5>
    umulh x<row_high5>, x2, x<a5>
    adds x<product1>, x<product1>, x<row_high0>
    adcs x<product2>, x<product2>, x<row_high1>
    adcs x<product3>, x<product3>, x<row_high2>
    adcs x<product4>, x<product4>, x<row_high3>
    adcs x<product5>, x<product5>, x<row_high4>
    adc x<product6>, x<row_high5>, xzr

    // Split T = L + 2^324*H. The low four bits of word five belong to L.
    extr x<high0>, x<product6>, x<product5>, #4
    // The remaining high word is at most two and starts the division remainder.
    lsr x<remainder>, x<product6>, #4

    // Divide H by 3 in radix B=2^64. B = 3*0x5555555555555555 + 1.
    // floor(h/3) = UMULH(h,0xaaaaaaaaaaaaaaab) >> 1 for every word h.
    mov x<reciprocal3>, #0xaaaaaaaaaaaaaaaa
    add x<reciprocal3>, x<reciprocal3>, #1
    mov x<radix_third>, #0x5555555555555555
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
    adcs x<product1>, x<product1>, xzr
    adcs x<product2>, x<product2>, xzr
    adcs x<product3>, x<product3>, xzr
    adcs x<product4>, x<product4>, xzr
    adc x<product5>, x<product5>, xzr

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
    ret
.size fe3t2p324m1_mul_u64, .-fe3t2p324m1_mul_u64
.section .note.GNU-stack,"",%progbits
