// @id: gf_fp_2p255m19modsqr__1
// @tags: scalar, radix64, canonical, square-estimate
// @parent: gf_fp_2p255m19modsqr__0
// @note: Symmetric square with shifted high-half folds and an upper-32-bit quotient estimate.

// Field arguments and result are canonical in [0, 2^255-19).
// The word multiplier, when present, accepts all uint64_t values.
// The shared memory tag orders input loads before stores for in-place calls.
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

    // X = L + 38*H + C. Estimate its quotient from the upper 32 bits of each input.
    // Adding one makes q either floor(X/2^255) or one larger.
    // With 32-bit truncation the residue X-q*p is in [-p,p).
    lsr x<top_low>, x<product3>, #32
    lsr x<top_high>, x<product7>, #32
    add x<top_times19>, x<top_high>, x<top_high>, lsl #3
    add x<top_times19>, x<top_high>, x<top_times19>, lsl #1
    add x<top_sum>, x<top_low>, x<top_times19>, lsl #1
    lsr x<q>, x<top_sum>, #31
    add x<q>, x<q>, #1
    add x<q_times19>, x<q>, x<q>, lsl #3
    add x<q_times19>, x<q>, x<q_times19>, lsl #1

    // Form 38*H using three shifted additions modulo 2^256.
    lsl x<shift5_0>, x<product4>, #5
    extr x<shift5_1>, x<product5>, x<product4>, #59
    extr x<shift5_2>, x<product6>, x<product5>, #59
    extr x<shift5_3>, x<product7>, x<product6>, #59
    adds x<product0>, x<product0>, x<shift5_0>
    adcs x<product1>, x<product1>, x<shift5_1>
    adcs x<product2>, x<product2>, x<shift5_2>
    adc x<product3>, x<product3>, x<shift5_3>
    lsl x<shift2_0>, x<product4>, #2
    extr x<shift2_1>, x<product5>, x<product4>, #62
    extr x<shift2_2>, x<product6>, x<product5>, #62
    extr x<shift2_3>, x<product7>, x<product6>, #62
    adds x<product0>, x<product0>, x<shift2_0>
    adcs x<product1>, x<product1>, x<shift2_1>
    adcs x<product2>, x<product2>, x<shift2_2>
    adc x<product3>, x<product3>, x<shift2_3>
    lsl x<shift1_0>, x<product4>, #1
    extr x<shift1_1>, x<product5>, x<product4>, #63
    extr x<shift1_2>, x<product6>, x<product5>, #63
    extr x<shift1_3>, x<product7>, x<product6>, #63
    adds x<product0>, x<product0>, x<shift1_0>
    adcs x<product1>, x<product1>, x<shift1_1>
    adcs x<product2>, x<product2>, x<shift1_2>
    adc x<product3>, x<product3>, x<shift1_3>
    adds x<product0>, x<product0>, x<q_times19>
    adcs x<product1>, x<product1>, xzr
    adcs x<product2>, x<product2>, xzr
    adc x<product3>, x<product3>, xzr

    // Subtract q*2^255 modulo 2^256 by toggling the top bit for odd q.
    eor x<product3>, x<product3>, x<q>, lsl #63

    // Signed Y fits in 256 bits. If negative, clear its sign bit and subtract 19.
    mov x<prime_gap>, #19
    cmp x<product3>, #0
    csel x<sign_correction>, x<prime_gap>, xzr, mi
    subs x<product0>, x<product0>, x<sign_correction>
    sbcs x<product1>, x<product1>, xzr
    sbcs x<product2>, x<product2>, xzr
    sbc x<product3>, x<product3>, xzr
    and x<product3>, x<product3>, #0x7fffffffffffffff
    stp x<product0>, x<product1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<product2>, x<product3>, [x0, #16] // @slothy:writes=[field_buffers]
slothy_zone0_end:
    ret
.size fe25519_sqr, .-fe25519_sqr
.section .note.GNU-stack,"",%progbits
