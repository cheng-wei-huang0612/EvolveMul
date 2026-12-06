// @id: gf_fp_2p255m19modsqr__2
// @tags: scalar, radix64, canonical, square-karatsuba
// @parent: gf_fp_2p255m19modsqr__1
// @note: Three 128-bit squares with shift-and-add scaling of the high half.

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

    // D = |A_lo - A_hi|, using the unsigned borrow to choose its sign.
    subs x<delta0>, x<a0>, x<a2>
    sbcs x<delta1>, x<a1>, x<a3>
    csetm x<delta_sign>, cc
    eor x<delta0>, x<delta0>, x<delta_sign>
    eor x<delta1>, x<delta1>, x<delta_sign>
    and x<delta_carry>, x<delta_sign>, #1
    adds x<delta0>, x<delta0>, x<delta_carry>
    adc x<delta1>, x<delta1>, xzr

    // Compute each square with two diagonal products and one cross product.
    mul x<product0>, x<a0>, x<a0>
    umulh x<product1>, x<a0>, x<a0>
    mul x<product2>, x<a1>, x<a1>
    umulh x<product3>, x<a1>, x<a1>
    mul x<low_cross0>, x<a0>, x<a1>
    umulh x<low_cross1>, x<a0>, x<a1>
    adds x<product1>, x<product1>, x<low_cross0>
    adcs x<product2>, x<product2>, x<low_cross1>
    adc x<product3>, x<product3>, xzr
    adds x<product1>, x<product1>, x<low_cross0>
    adcs x<product2>, x<product2>, x<low_cross1>
    adc x<product3>, x<product3>, xzr
    mul x<product4>, x<a2>, x<a2>
    umulh x<product5>, x<a2>, x<a2>
    mul x<product6>, x<a3>, x<a3>
    umulh x<product7>, x<a3>, x<a3>
    mul x<high_cross0>, x<a2>, x<a3>
    umulh x<high_cross1>, x<a2>, x<a3>
    adds x<product5>, x<product5>, x<high_cross0>
    adcs x<product6>, x<product6>, x<high_cross1>
    adc x<product7>, x<product7>, xzr
    adds x<product5>, x<product5>, x<high_cross0>
    adcs x<product6>, x<product6>, x<high_cross1>
    adc x<product7>, x<product7>, xzr
    mul x<outer_cross0>, x<delta0>, x<delta0>
    umulh x<outer_cross1>, x<delta0>, x<delta0>
    mul x<outer_cross2>, x<delta1>, x<delta1>
    umulh x<outer_cross3>, x<delta1>, x<delta1>
    mul x<difference_cross0>, x<delta0>, x<delta1>
    umulh x<difference_cross1>, x<delta0>, x<delta1>
    adds x<outer_cross1>, x<outer_cross1>, x<difference_cross0>
    adcs x<outer_cross2>, x<outer_cross2>, x<difference_cross1>
    adc x<outer_cross3>, x<outer_cross3>, xzr
    adds x<outer_cross1>, x<outer_cross1>, x<difference_cross0>
    adcs x<outer_cross2>, x<outer_cross2>, x<difference_cross1>
    adc x<outer_cross3>, x<outer_cross3>, xzr

    // The middle coefficient is A_lo^2 + A_hi^2 - D^2.
    subs x<outer_cross0>, x<product0>, x<outer_cross0>
    sbcs x<outer_cross1>, x<product1>, x<outer_cross1>
    sbcs x<outer_cross2>, x<product2>, x<outer_cross2>
    sbcs x<outer_cross3>, x<product3>, x<outer_cross3>
    csetm x<outer_cross4>, cc
    adds x<outer_cross0>, x<outer_cross0>, x<product4>
    adcs x<outer_cross1>, x<outer_cross1>, x<product5>
    adcs x<outer_cross2>, x<outer_cross2>, x<product6>
    adcs x<outer_cross3>, x<outer_cross3>, x<product7>
    adc x<outer_cross4>, x<outer_cross4>, xzr
    adds x<product2>, x<product2>, x<outer_cross0>
    adcs x<product3>, x<product3>, x<outer_cross1>
    adcs x<product4>, x<product4>, x<outer_cross2>
    adcs x<product5>, x<product5>, x<outer_cross3>
    adcs x<product6>, x<product6>, x<outer_cross4>
    adc x<product7>, x<product7>, xzr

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
