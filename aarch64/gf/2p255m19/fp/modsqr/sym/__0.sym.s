// @id: gf_fp_2p255m19modsqr__0
// @tags: scalar, radix64, canonical, modsqr
// @parent:
// @note: Six off-diagonal products and four diagonal squares.

// ABI: x0 = out[4], x1 = a[4].
// Input and output field elements use canonical little-endian 64-bit limbs.
// Each input may coincide with out. The shared memory tag keeps loads before stores.
.text
.p2align 6
.global fe25519_sqr
.type fe25519_sqr, %function
fe25519_sqr:
slothy_zone0_begin:
    ldp x<a0>, x<a1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<a2>, x<a3>, [x1, #16] // @slothy:reads=[field_buffers]

    // Accumulate one copy of each off-diagonal product.
    mul x<cross1>, x<a0>, x<a1>
    umulh x<cross2>, x<a0>, x<a1>
    mul x<cross_low>, x<a0>, x<a2>
    umulh x<cross_high>, x<a0>, x<a2>
    adds x<cross2>, x<cross2>, x<cross_low>
    adc x<cross3>, x<cross_high>, xzr
    mul x<cross_low>, x<a0>, x<a3>
    umulh x<cross_high>, x<a0>, x<a3>
    adds x<cross3>, x<cross3>, x<cross_low>
    adc x<cross4>, x<cross_high>, xzr
    mul x<cross_low>, x<a1>, x<a2>
    umulh x<cross_high>, x<a1>, x<a2>
    adds x<cross3>, x<cross3>, x<cross_low>
    adcs x<cross4>, x<cross4>, x<cross_high>
    adc x<cross5>, xzr, xzr
    mul x<cross_low>, x<a1>, x<a3>
    umulh x<cross_high>, x<a1>, x<a3>
    adds x<cross4>, x<cross4>, x<cross_low>
    adc x<cross5>, x<cross5>, x<cross_high>
    mul x<cross_low>, x<a2>, x<a3>
    umulh x<cross_high>, x<a2>, x<a3>
    adds x<cross5>, x<cross5>, x<cross_low>
    adc x<cross6>, x<cross_high>, xzr

    // Double the cross terms, then add the four diagonal squares.
    lsl x<product1>, x<cross1>, #1
    extr x<product2>, x<cross2>, x<cross1>, #63
    extr x<product3>, x<cross3>, x<cross2>, #63
    extr x<product4>, x<cross4>, x<cross3>, #63
    extr x<product5>, x<cross5>, x<cross4>, #63
    extr x<product6>, x<cross6>, x<cross5>, #63
    lsr x<product7>, x<cross6>, #63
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
    adc x<product7>, x<product7>, x<square_high>

    // Fold at bit 256 using 2^256 = 38 (mod p).
    mov x<fold_factor>, #38
    mul x<fold_low>, x<product4>, x<fold_factor>
    umulh x<fold_high0>, x<product4>, x<fold_factor>
    adds x<product0>, x<product0>, x<fold_low>
    mul x<fold_low>, x<product5>, x<fold_factor>
    umulh x<fold_high1>, x<product5>, x<fold_factor>
    adcs x<product1>, x<product1>, x<fold_low>
    mul x<fold_low>, x<product6>, x<fold_factor>
    umulh x<fold_high2>, x<product6>, x<fold_factor>
    adcs x<product2>, x<product2>, x<fold_low>
    mul x<fold_low>, x<product7>, x<fold_factor>
    umulh x<fold_high3>, x<product7>, x<fold_factor>
    adcs x<product3>, x<product3>, x<fold_low>
    adc x<fold_overflow>, xzr, xzr
    adds x<product1>, x<product1>, x<fold_high0>
    adcs x<product2>, x<product2>, x<fold_high1>
    adcs x<product3>, x<product3>, x<fold_high2>
    adc x<fold_overflow>, x<fold_overflow>, x<fold_high3>

    // The folded value X is below 22*2^255, including any addend.
    // Split X = S + q*2^255 and form V = S + 19*(q+1).
    // V < 2^256. Its top bit is set exactly when S + 19*q >= p.
    extr x<quotient>, x<fold_overflow>, x<product3>, #63
    and x<product3>, x<product3>, #0x7fffffffffffffff
    add x<quotient>, x<quotient>, #1
    add x<biased_fold>, x<quotient>, x<quotient>, lsl #3
    add x<biased_fold>, x<quotient>, x<biased_fold>, lsl #1
    adds x<result0>, x<product0>, x<biased_fold>
    adcs x<result1>, x<product1>, xzr
    adcs x<result2>, x<product2>, xzr
    adc x<result3>, x<product3>, xzr

    // With the top bit set, clearing it gives V - 2^255 = (V - 19) - p.
    // With the top bit clear, remove the bias to return V - 19.
    mov x<bias_19>, #19
    cmp x<result3>, #0
    csel x<undo_bias>, x<bias_19>, xzr, pl
    subs x<result0>, x<result0>, x<undo_bias>
    sbcs x<result1>, x<result1>, xzr
    sbcs x<result2>, x<result2>, xzr
    sbc x<result3>, x<result3>, xzr
    and x<result3>, x<result3>, #0x7fffffffffffffff
    stp x<result0>, x<result1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<result2>, x<result3>, [x0, #16] // @slothy:writes=[field_buffers]
slothy_zone0_end:
    ret
.size fe25519_sqr, .-fe25519_sqr
.section .note.GNU-stack,"",%progbits
