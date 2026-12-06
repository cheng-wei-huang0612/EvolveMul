// @id: gf_fp_2p255m19modsqr__4
// @tags: neon, radix26-25, canonical, neon-packed-reduction, fmov-pack
// @parent: gf_fp_2p255m19modsqr__3
// @note: Folded NEON convolution with separately packed low digits and carries.

// Field arguments and result are canonical in [0, 2^255-19).
// The word multiplier, when present, accepts all uint64_t values.
// The shared memory tag orders input loads before stores for in-place calls.
.text
.p2align 6
.global fe25519_sqr
.type fe25519_sqr, %function
fe25519_sqr:
    stp x19, x20, [sp, #-64]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
slothy_zone0_begin:
    ldp x<a0>, x<a1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<a2>, x<a3>, [x1, #16] // @slothy:reads=[field_buffers]

    // Split canonical inputs into alternating 26- and 25-bit digits.
    ubfx x<a_digit0>, x<a0>, #0, #26
    ubfx x<a_digit1>, x<a0>, #26, #25
    extr x<a_digit2>, x<a1>, x<a0>, #51
    and x<a_digit2>, x<a_digit2>, #0x3ffffff
    ubfx x<a_digit3>, x<a1>, #13, #25
    ubfx x<a_digit4>, x<a1>, #38, #26
    ubfx x<a_digit5>, x<a2>, #0, #25
    ubfx x<a_digit6>, x<a2>, #25, #26
    extr x<a_digit7>, x<a3>, x<a2>, #51
    and x<a_digit7>, x<a_digit7>, #0x1ffffff
    ubfx x<a_digit8>, x<a3>, #12, #26
    ubfx x<a_digit9>, x<a3>, #38, #25
    orr x<pack_pair>, x<a_digit0>, x<a_digit1>, lsl #32
    fmov d<a1_0>, x<pack_pair>
    orr x<pack_pair>, x<a_digit2>, x<a_digit3>, lsl #32
    ins v<a1_0>.d[1], x<pack_pair>
    orr x<pack_pair>, x<a_digit4>, x<a_digit5>, lsl #32
    fmov d<a1_1>, x<pack_pair>
    orr x<pack_pair>, x<a_digit6>, x<a_digit7>, lsl #32
    ins v<a1_1>.d[1], x<pack_pair>
    orr x<pack_pair>, x<a_digit8>, x<a_digit9>, lsl #32
    fmov d<a1_2>, x<pack_pair>
    movi v<scale19>.4s, #19
    movi v<scale38>.4s, #38
    shl v<a2_0>.4s, v<a1_0>.4s, #1
    mul v<a19_1>.4s, v<a1_1>.4s, v<scale19>.4s
    mul v<a19_2>.4s, v<a1_2>.4s, v<scale19>.4s
    mul v<a38_0>.4s, v<a1_0>.4s, v<scale38>.4s
    mul v<a38_1>.4s, v<a1_1>.4s, v<scale38>.4s
    mul v<a38_2>.4s, v<a1_2>.4s, v<scale38>.4s

    // Fold wrapped terms with 2^255 = 19 (mod p). Each coefficient fits in 64 bits.

    // Adjacent coefficients 0 and 1.
    lsl x<pair_high>, x<a_digit1>, #1
    orr x<pack_pair>, x<a_digit0>, x<pair_high>, lsl #32
    fmov d<b_pair_current>, x<pack_pair>
    umull v<coefficients>.2d, v<b_pair_current>.2s, v<a1_0>.s[0]
    lsl x<pair_low>, x<a_digit9>, #1
    fmov d<b_pair0>, x<pair_low>
    umlal v<coefficients>.2d, v<b_pair0>.2s, v<a38_0>.s[1]
    orr x<pack_pair>, x<a_digit8>, x<a_digit9>, lsl #32
    fmov d<b_pair1>, x<pack_pair>
    umlal v<coefficients>.2d, v<b_pair1>.2s, v<a38_0>.s[2]
    lsl x<pair_low>, x<a_digit7>, #1
    orr x<pack_pair>, x<pair_low>, x<a_digit8>, lsl #32
    fmov d<b_pair2>, x<pack_pair>
    umlal v<coefficients>.2d, v<b_pair2>.2s, v<a38_0>.s[3]
    orr x<pack_pair>, x<a_digit6>, x<a_digit7>, lsl #32
    fmov d<b_pair3>, x<pack_pair>
    umlal v<coefficients>.2d, v<b_pair3>.2s, v<a38_1>.s[0]
    orr x<pack_pair>, x<a_digit5>, x<a_digit6>, lsl #32
    fmov d<b_pair_current>, x<pack_pair>
    umlal v<coefficients>.2d, v<b_pair_current>.2s, v<a38_1>.s[1]
    umov x<coefficient_even>, v<coefficients>.d[0]
    umov x<coefficient_odd>, v<coefficients>.d[1]
    add x<coefficient_odd>, x<coefficient_odd>, x<coefficient_even>, lsr #26
    and x<group_low0>, x<coefficient_even>, #0x3ffffff
    bfi x<group_low0>, x<coefficient_odd>, #26, #25
    lsr x<group_high0>, x<coefficient_odd>, #25

    // Adjacent coefficients 2 and 3.
    orr x<pack_pair>, x<a_digit2>, x<a_digit3>, lsl #32
    fmov d<b_pair_current>, x<pack_pair>
    umull v<coefficients>.2d, v<b_pair_current>.2s, v<a2_0>.s[0]
    orr x<pack_pair>, x<a_digit1>, x<a_digit2>, lsl #32
    fmov d<b_pair_current>, x<pack_pair>
    umlal v<coefficients>.2d, v<b_pair_current>.2s, v<a2_0>.s[1]
    umlal v<coefficients>.2d, v<b_pair0>.2s, v<a38_0>.s[3]
    umlal v<coefficients>.2d, v<b_pair1>.2s, v<a38_1>.s[0]
    umlal v<coefficients>.2d, v<b_pair2>.2s, v<a38_1>.s[1]
    lsl x<pair_high>, x<a_digit7>, #1
    orr x<pack_pair>, x<a_digit6>, x<pair_high>, lsl #32
    fmov d<b_pair_current>, x<pack_pair>
    umlal v<coefficients>.2d, v<b_pair_current>.2s, v<a19_1>.s[2]
    umov x<coefficient_even>, v<coefficients>.d[0]
    umov x<coefficient_odd>, v<coefficients>.d[1]
    add x<coefficient_odd>, x<coefficient_odd>, x<coefficient_even>, lsr #26
    and x<group_low1>, x<coefficient_even>, #0x3ffffff
    bfi x<group_low1>, x<coefficient_odd>, #26, #25
    lsr x<group_high1>, x<coefficient_odd>, #25

    // Adjacent coefficients 4 and 5.
    orr x<pack_pair>, x<a_digit4>, x<a_digit5>, lsl #32
    fmov d<b_pair4>, x<pack_pair>
    umull v<coefficients>.2d, v<b_pair4>.2s, v<a2_0>.s[0]
    lsl x<pair_low>, x<a_digit3>, #1
    orr x<pack_pair>, x<pair_low>, x<a_digit4>, lsl #32
    fmov d<b_pair_current>, x<pack_pair>
    umlal v<coefficients>.2d, v<b_pair_current>.2s, v<a2_0>.s[1]
    lsl x<pair_high>, x<a_digit3>, #1
    orr x<pack_pair>, x<a_digit2>, x<pair_high>, lsl #32
    fmov d<b_pair_current>, x<pack_pair>
    umlal v<coefficients>.2d, v<b_pair_current>.2s, v<a1_0>.s[2]
    umlal v<coefficients>.2d, v<b_pair0>.2s, v<a38_1>.s[1]
    umlal v<coefficients>.2d, v<b_pair1>.2s, v<a38_1>.s[2]
    orr x<pack_pair>, x<a_digit7>, x<a_digit8>, lsl #32
    fmov d<b_pair_current>, x<pack_pair>
    umlal v<coefficients>.2d, v<b_pair_current>.2s, v<a38_1>.s[3]
    umov x<coefficient_even>, v<coefficients>.d[0]
    umov x<coefficient_odd>, v<coefficients>.d[1]
    add x<coefficient_odd>, x<coefficient_odd>, x<coefficient_even>, lsr #26
    and x<group_low2>, x<coefficient_even>, #0x3ffffff
    bfi x<group_low2>, x<coefficient_odd>, #26, #25
    lsr x<group_high2>, x<coefficient_odd>, #25

    // Adjacent coefficients 6 and 7.
    umull v<coefficients>.2d, v<b_pair3>.2s, v<a2_0>.s[0]
    lsl x<pair_low>, x<a_digit5>, #1
    orr x<pack_pair>, x<pair_low>, x<a_digit6>, lsl #32
    fmov d<b_pair5>, x<pack_pair>
    umlal v<coefficients>.2d, v<b_pair5>.2s, v<a2_0>.s[1]
    umlal v<coefficients>.2d, v<b_pair4>.2s, v<a2_0>.s[2]
    orr x<pack_pair>, x<a_digit3>, x<a_digit4>, lsl #32
    fmov d<b_pair_current>, x<pack_pair>
    umlal v<coefficients>.2d, v<b_pair_current>.2s, v<a2_0>.s[3]
    umlal v<coefficients>.2d, v<b_pair0>.2s, v<a38_1>.s[3]
    lsl x<pair_high>, x<a_digit9>, #1
    orr x<pack_pair>, x<a_digit8>, x<pair_high>, lsl #32
    fmov d<b_pair_current>, x<pack_pair>
    umlal v<coefficients>.2d, v<b_pair_current>.2s, v<a19_2>.s[0]
    umov x<coefficient_even>, v<coefficients>.d[0]
    umov x<coefficient_odd>, v<coefficients>.d[1]
    add x<coefficient_odd>, x<coefficient_odd>, x<coefficient_even>, lsr #26
    and x<group_low3>, x<coefficient_even>, #0x3ffffff
    bfi x<group_low3>, x<coefficient_odd>, #26, #25
    lsr x<group_high3>, x<coefficient_odd>, #25

    // Adjacent coefficients 8 and 9.
    umull v<coefficients>.2d, v<b_pair1>.2s, v<a2_0>.s[0]
    umlal v<coefficients>.2d, v<b_pair2>.2s, v<a2_0>.s[1]
    umlal v<coefficients>.2d, v<b_pair3>.2s, v<a2_0>.s[2]
    umlal v<coefficients>.2d, v<b_pair5>.2s, v<a2_0>.s[3]
    lsl x<pair_high>, x<a_digit5>, #1
    orr x<pack_pair>, x<a_digit4>, x<pair_high>, lsl #32
    fmov d<b_pair_current>, x<pack_pair>
    umlal v<coefficients>.2d, v<b_pair_current>.2s, v<a1_1>.s[0]
    fmov d<b_pair_current>, x<a_digit9>
    umlal v<coefficients>.2d, v<b_pair_current>.2s, v<a38_2>.s[1]
    umov x<coefficient_even>, v<coefficients>.d[0]
    umov x<coefficient_odd>, v<coefficients>.d[1]
    add x<coefficient_odd>, x<coefficient_odd>, x<coefficient_even>, lsr #26
    and x<group_low4>, x<coefficient_even>, #0x3ffffff
    bfi x<group_low4>, x<coefficient_odd>, #26, #25
    lsr x<group_high4>, x<coefficient_odd>, #25

    // Each pair is one radix-2^51 coefficient. Estimate q from the top pair.
    // The contributions from the four lower pairs are less than 2^255.
    mov x<q>, x<group_high4>
    add x<q>, x<q>, #1
    add x<q_bias>, x<q>, x<q>, lsl #3
    add x<q_bias>, x<q>, x<q_bias>, lsl #1

    // Pack the low digits and their carries independently. The carry plane has
    // 51 zero low bits, so it can absorb 19*q without a separate carry chain.
    orr x<product0>, x<group_low0>, x<group_low1>, lsl #51
    lsr x<product1>, x<group_low1>, #13
    orr x<product1>, x<product1>, x<group_low2>, lsl #38
    lsr x<product2>, x<group_low2>, #26
    orr x<product2>, x<product2>, x<group_low3>, lsl #25
    lsr x<product3>, x<group_low3>, #39
    orr x<product3>, x<product3>, x<group_low4>, lsl #12
    orr x<packed_high0>, x<q_bias>, x<group_high0>, lsl #51
    lsr x<packed_high1>, x<group_high0>, #13
    orr x<packed_high1>, x<packed_high1>, x<group_high1>, lsl #38
    lsr x<packed_high2>, x<group_high1>, #26
    orr x<packed_high2>, x<packed_high2>, x<group_high2>, lsl #25
    lsr x<packed_high3>, x<group_high2>, #39
    orr x<packed_high3>, x<packed_high3>, x<group_high3>, lsl #12
    adds x<product0>, x<product0>, x<packed_high0>
    adcs x<product1>, x<product1>, x<packed_high1>
    adcs x<product2>, x<product2>, x<packed_high2>
    adc x<product3>, x<product3>, x<packed_high3>
    mov x<top_bit>, #0x8000000000000000
    eor x<product3>, x<product3>, x<top_bit>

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
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #64
    ret
.size fe25519_sqr, .-fe25519_sqr
.section .note.GNU-stack,"",%progbits
