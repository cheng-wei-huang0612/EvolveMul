// @id: gf_sat64_2p255m19_fp_montsqr__1
// @tags: sat64, fp, montsqr, ucano-ucano, scalar, canonical
// @parent: gf_sat64_2p255m19_fp_montsqr__0
// @note: Keep the ksqr product in registers with fold cancellation and mask correction.
// @p25519-recipe: ksqr:fold:mask
// @sat64-frame: 32
// @sat64-save-x19-x22: yes

// Four canonical little-endian limbs. Exact aliases read the values at entry.
.text
.p2align 6
.global fe25519_montsqr
.type fe25519_montsqr, %function
fe25519_montsqr:
    sub sp, sp, #32
    stp x19, x20, [sp, #0]
    stp x21, x22, [sp, #16]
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
    // Recover 19*Q one word at a time. SBCS carries the unabsorbed borrow.
    movz x<inv>, #51739
    movk x<inv>, #10347, lsl #16
    movk x<inv>, #41391, lsl #32
    movk x<inv>, #34492, lsl #48
    mov x<factor>, #19
    lsr x<wrap>, x<product3>, #63
    and x<wrap>, x<wrap>, x<product0>
    eor x<product3>, x<product3>, x<product0>, lsl #63
    mul x<cancel0>, x<product0>, x<inv>
    umulh x<high>, x<cancel0>, x<factor>
    subs x<product1>, x<product1>, x<high>
    mul x<cancel1>, x<product1>, x<inv>
    umulh x<high>, x<cancel1>, x<factor>
    sbcs x<product2>, x<product2>, x<high>
    mul x<cancel2>, x<product2>, x<inv>
    umulh x<high>, x<cancel2>, x<factor>
    sbcs x<product3>, x<product3>, x<high>
    mul x<cancel3>, x<product3>, x<inv>
    umulh x<high>, x<cancel3>, x<factor>
    add x<fix>, x<wrap>, #19
    sbc x<fix>, x<fix>, x<high>
    extr x<quotient0>, x<cancel1>, x<cancel0>, #1
    extr x<quotient1>, x<cancel2>, x<cancel1>, #1
    extr x<quotient2>, x<cancel3>, x<cancel2>, #1
    lsr x<quotient3>, x<cancel3>, #1
    adds x<product4>, x<product4>, x<fix>
    adcs x<product5>, x<product5>, xzr
    adcs x<product6>, x<product6>, xzr
    adc x<product7>, x<product7>, xzr
    adds x<product4>, x<product4>, x<quotient0>
    adcs x<product5>, x<product5>, x<quotient1>
    adcs x<product6>, x<product6>, x<quotient2>
    adc x<product7>, x<product7>, x<quotient3>
    mov x<gap>, #19
    cmp x<product7>, #0
    csel x<gap>, x<gap>, xzr, pl
    subs x<product4>, x<product4>, x<gap>
    sbcs x<product5>, x<product5>, xzr
    sbcs x<product6>, x<product6>, xzr
    sbc x<product7>, x<product7>, xzr
    and x<product7>, x<product7>, #0x7fffffffffffffff
    stp x<product4>, x<product5>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<product6>, x<product7>, [x0, #16] // @slothy:writes=[field_buffers]
slothy_zone0_end:
    ldp x19, x20, [sp, #0]
    ldp x21, x22, [sp, #16]
    add sp, sp, #32
    ret
.size fe25519_montsqr, .-fe25519_montsqr
.section .note.GNU-stack,"",%progbits
