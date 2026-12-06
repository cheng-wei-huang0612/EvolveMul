// @id: gf_fp_2p255m19modmadd__0
// @tags: scalar, radix64, canonical, modmadd
// @parent:
// @note: Add C to the folded product before canonical reduction.

// ABI: x0 = out[4], x1 = a[4], x2 = b[4], x3 = c[4].
// Input and output field elements use canonical little-endian 64-bit limbs.
// Each input may coincide with out. The shared memory tag keeps loads before stores.
.text
.p2align 6
.global fe25519_madd
.type fe25519_madd, %function
fe25519_madd:
slothy_zone0_begin:
    ldp x<a0>, x<a1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<a2>, x<a3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<b0>, x<b1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<b2>, x<b3>, [x2, #16] // @slothy:reads=[field_buffers]

    // Product row 0, shifted by 0 bits.
    mul x<product0>, x<a0>, x<b0>
    umulh x<row_high0>, x<a0>, x<b0>
    mul x<product1>, x<a0>, x<b1>
    umulh x<row_high1>, x<a0>, x<b1>
    mul x<product2>, x<a0>, x<b2>
    umulh x<row_high2>, x<a0>, x<b2>
    mul x<product3>, x<a0>, x<b3>
    umulh x<row_high3>, x<a0>, x<b3>
    adds x<product1>, x<product1>, x<row_high0>
    adcs x<product2>, x<product2>, x<row_high1>
    adcs x<product3>, x<product3>, x<row_high2>
    adc x<product4>, x<row_high3>, xzr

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
    mul x<row_low>, x<a1>, x<b3>
    umulh x<row_high3>, x<a1>, x<b3>
    adcs x<product4>, x<product4>, x<row_low>
    adc x<product5>, xzr, xzr
    adds x<product2>, x<product2>, x<row_high0>
    adcs x<product3>, x<product3>, x<row_high1>
    adcs x<product4>, x<product4>, x<row_high2>
    adc x<product5>, x<product5>, x<row_high3>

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
    mul x<row_low>, x<a2>, x<b3>
    umulh x<row_high3>, x<a2>, x<b3>
    adcs x<product5>, x<product5>, x<row_low>
    adc x<product6>, xzr, xzr
    adds x<product3>, x<product3>, x<row_high0>
    adcs x<product4>, x<product4>, x<row_high1>
    adcs x<product5>, x<product5>, x<row_high2>
    adc x<product6>, x<product6>, x<row_high3>

    // Product row 3, shifted by 192 bits.
    mul x<row_low>, x<a3>, x<b0>
    umulh x<row_high0>, x<a3>, x<b0>
    adds x<product3>, x<product3>, x<row_low>
    mul x<row_low>, x<a3>, x<b1>
    umulh x<row_high1>, x<a3>, x<b1>
    adcs x<product4>, x<product4>, x<row_low>
    mul x<row_low>, x<a3>, x<b2>
    umulh x<row_high2>, x<a3>, x<b2>
    adcs x<product5>, x<product5>, x<row_low>
    mul x<row_low>, x<a3>, x<b3>
    umulh x<row_high3>, x<a3>, x<b3>
    adcs x<product6>, x<product6>, x<row_low>
    adc x<product7>, xzr, xzr
    adds x<product4>, x<product4>, x<row_high0>
    adcs x<product5>, x<product5>, x<row_high1>
    adcs x<product6>, x<product6>, x<row_high2>
    adc x<product7>, x<product7>, x<row_high3>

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

    // Add C to the folded product before the final reduction.
    ldp x<addend0>, x<addend1>, [x3, #0] // @slothy:reads=[field_buffers]
    ldp x<addend2>, x<addend3>, [x3, #16] // @slothy:reads=[field_buffers]
    adds x<product0>, x<product0>, x<addend0>
    adcs x<product1>, x<product1>, x<addend1>
    adcs x<product2>, x<product2>, x<addend2>
    adcs x<product3>, x<product3>, x<addend3>
    adc x<fold_overflow>, x<fold_overflow>, xzr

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
.size fe25519_madd, .-fe25519_madd
.section .note.GNU-stack,"",%progbits
