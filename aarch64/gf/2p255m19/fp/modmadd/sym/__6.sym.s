// @id: gf_fp_2p255m19modmadd__6
// @tags: neon, radix26-25, canonical, neon-rotated-pairs, fmov-pack
// @parent: gf_fp_2p255m19modmadd__4
// @note: Reuse packed B vectors and rotate doubled odd lanes for the folded convolution.

// Field arguments and result are canonical in [0, 2^255-19).
// The word multiplier, when present, accepts all uint64_t values.
// The shared memory tag orders input loads before stores for in-place calls.
.text
.p2align 6
.global fe25519_madd
.type fe25519_madd, %function
fe25519_madd:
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
    mul v<a19_0>.4s, v<a1_0>.4s, v<scale19>.4s
    mul v<a19_1>.4s, v<a1_1>.4s, v<scale19>.4s
    mul v<a19_2>.4s, v<a1_2>.4s, v<scale19>.4s
    ldp x<b0>, x<b1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<b2>, x<b3>, [x2, #16] // @slothy:reads=[field_buffers]
    ubfx x<b_digit0>, x<b0>, #0, #26
    ubfx x<b_digit1>, x<b0>, #26, #25
    extr x<b_digit2>, x<b1>, x<b0>, #51
    and x<b_digit2>, x<b_digit2>, #0x3ffffff
    ubfx x<b_digit3>, x<b1>, #13, #25
    ubfx x<b_digit4>, x<b1>, #38, #26
    ubfx x<b_digit5>, x<b2>, #0, #25
    ubfx x<b_digit6>, x<b2>, #25, #26
    extr x<b_digit7>, x<b3>, x<b2>, #51
    and x<b_digit7>, x<b_digit7>, #0x1ffffff
    ubfx x<b_digit8>, x<b3>, #12, #26
    ubfx x<b_digit9>, x<b3>, #38, #25

    // Reuse both halves of each packed B vector. Double odd lanes before rotation.
    orr x<pack_pair>, x<b_digit0>, x<b_digit1>, lsl #32
    fmov d<packed_b0>, x<pack_pair>
    orr x<pack_pair>, x<b_digit2>, x<b_digit3>, lsl #32
    ins v<packed_b0>.d[1], x<pack_pair>
    orr x<pack_pair>, x<b_digit4>, x<b_digit5>, lsl #32
    fmov d<packed_b1>, x<pack_pair>
    orr x<pack_pair>, x<b_digit6>, x<b_digit7>, lsl #32
    ins v<packed_b1>.d[1], x<pack_pair>
    orr x<pack_pair>, x<b_digit8>, x<b_digit9>, lsl #32
    fmov d<packed_b2>, x<pack_pair>
    mov x<odd_shift>, #0x100000000
    dup v<odd_shift>.2d, x<odd_shift>
    ushl v<doubled_b0>.4s, v<packed_b0>.4s, v<odd_shift>.4s
    ushl v<doubled_b1>.4s, v<packed_b1>.4s, v<odd_shift>.4s
    ext v<rotated_b0>.16b, v<doubled_b0>.16b, v<doubled_b1>.16b, #4
    ext v<rotated_b1>.16b, v<doubled_b1>.16b, v<packed_b2>.16b, #4
    add x<wrapped_lane>, x<b_digit9>, x<b_digit9>, lsl #3
    add x<wrapped_lane>, x<b_digit9>, x<wrapped_lane>, lsl #1
    lsl x<wrapped_lane>, x<wrapped_lane>, #1
    orr x<pack_pair>, x<wrapped_lane>, x<b_digit0>, lsl #32
    fmov d<wrap_b>, x<pack_pair>

    // Fold wrapped terms with 2^255 = 19 (mod p). Each coefficient fits in 64 bits.

    // Adjacent coefficients 0 and 1.
    umull v<coefficients>.2d, v<packed_b0>.2s, v<a1_0>.s[0]
    umlal v<coefficients>.2d, v<wrap_b>.2s, v<a1_0>.s[1]
    umlal v<coefficients>.2d, v<packed_b2>.2s, v<a19_0>.s[2]
    umlal2 v<coefficients>.2d, v<rotated_b1>.4s, v<a19_0>.s[3]
    umlal2 v<coefficients>.2d, v<packed_b1>.4s, v<a19_1>.s[0]
    umlal v<coefficients>.2d, v<rotated_b1>.2s, v<a19_1>.s[1]
    umlal v<coefficients>.2d, v<packed_b1>.2s, v<a19_1>.s[2]
    umlal2 v<coefficients>.2d, v<rotated_b0>.4s, v<a19_1>.s[3]
    umlal2 v<coefficients>.2d, v<packed_b0>.4s, v<a19_2>.s[0]
    umlal v<coefficients>.2d, v<rotated_b0>.2s, v<a19_2>.s[1]
    umov x<coefficient_even>, v<coefficients>.d[0]
    umov x<coefficient_odd>, v<coefficients>.d[1]
    add x<coefficient_odd>, x<coefficient_odd>, x<coefficient_even>, lsr #26
    and x<group_low0>, x<coefficient_even>, #0x3ffffff
    bfi x<group_low0>, x<coefficient_odd>, #26, #25
    lsr x<group_high0>, x<coefficient_odd>, #25

    // Adjacent coefficients 2 and 3.
    umull2 v<coefficients>.2d, v<packed_b0>.4s, v<a1_0>.s[0]
    umlal v<coefficients>.2d, v<rotated_b0>.2s, v<a1_0>.s[1]
    umlal v<coefficients>.2d, v<packed_b0>.2s, v<a1_0>.s[2]
    umlal v<coefficients>.2d, v<wrap_b>.2s, v<a1_0>.s[3]
    umlal v<coefficients>.2d, v<packed_b2>.2s, v<a19_1>.s[0]
    umlal2 v<coefficients>.2d, v<rotated_b1>.4s, v<a19_1>.s[1]
    umlal2 v<coefficients>.2d, v<packed_b1>.4s, v<a19_1>.s[2]
    umlal v<coefficients>.2d, v<rotated_b1>.2s, v<a19_1>.s[3]
    umlal v<coefficients>.2d, v<packed_b1>.2s, v<a19_2>.s[0]
    umlal2 v<coefficients>.2d, v<rotated_b0>.4s, v<a19_2>.s[1]
    umov x<coefficient_even>, v<coefficients>.d[0]
    umov x<coefficient_odd>, v<coefficients>.d[1]
    add x<coefficient_odd>, x<coefficient_odd>, x<coefficient_even>, lsr #26
    and x<group_low1>, x<coefficient_even>, #0x3ffffff
    bfi x<group_low1>, x<coefficient_odd>, #26, #25
    lsr x<group_high1>, x<coefficient_odd>, #25

    // Adjacent coefficients 4 and 5.
    umull v<coefficients>.2d, v<packed_b1>.2s, v<a1_0>.s[0]
    umlal2 v<coefficients>.2d, v<rotated_b0>.4s, v<a1_0>.s[1]
    umlal2 v<coefficients>.2d, v<packed_b0>.4s, v<a1_0>.s[2]
    umlal v<coefficients>.2d, v<rotated_b0>.2s, v<a1_0>.s[3]
    umlal v<coefficients>.2d, v<packed_b0>.2s, v<a1_1>.s[0]
    umlal v<coefficients>.2d, v<wrap_b>.2s, v<a1_1>.s[1]
    umlal v<coefficients>.2d, v<packed_b2>.2s, v<a19_1>.s[2]
    umlal2 v<coefficients>.2d, v<rotated_b1>.4s, v<a19_1>.s[3]
    umlal2 v<coefficients>.2d, v<packed_b1>.4s, v<a19_2>.s[0]
    umlal v<coefficients>.2d, v<rotated_b1>.2s, v<a19_2>.s[1]
    umov x<coefficient_even>, v<coefficients>.d[0]
    umov x<coefficient_odd>, v<coefficients>.d[1]
    add x<coefficient_odd>, x<coefficient_odd>, x<coefficient_even>, lsr #26
    and x<group_low2>, x<coefficient_even>, #0x3ffffff
    bfi x<group_low2>, x<coefficient_odd>, #26, #25
    lsr x<group_high2>, x<coefficient_odd>, #25

    // Adjacent coefficients 6 and 7.
    umull2 v<coefficients>.2d, v<packed_b1>.4s, v<a1_0>.s[0]
    umlal v<coefficients>.2d, v<rotated_b1>.2s, v<a1_0>.s[1]
    umlal v<coefficients>.2d, v<packed_b1>.2s, v<a1_0>.s[2]
    umlal2 v<coefficients>.2d, v<rotated_b0>.4s, v<a1_0>.s[3]
    umlal2 v<coefficients>.2d, v<packed_b0>.4s, v<a1_1>.s[0]
    umlal v<coefficients>.2d, v<rotated_b0>.2s, v<a1_1>.s[1]
    umlal v<coefficients>.2d, v<packed_b0>.2s, v<a1_1>.s[2]
    umlal v<coefficients>.2d, v<wrap_b>.2s, v<a1_1>.s[3]
    umlal v<coefficients>.2d, v<packed_b2>.2s, v<a19_2>.s[0]
    umlal2 v<coefficients>.2d, v<rotated_b1>.4s, v<a19_2>.s[1]
    umov x<coefficient_even>, v<coefficients>.d[0]
    umov x<coefficient_odd>, v<coefficients>.d[1]
    add x<coefficient_odd>, x<coefficient_odd>, x<coefficient_even>, lsr #26
    and x<group_low3>, x<coefficient_even>, #0x3ffffff
    bfi x<group_low3>, x<coefficient_odd>, #26, #25
    lsr x<group_high3>, x<coefficient_odd>, #25

    // Adjacent coefficients 8 and 9.
    umull v<coefficients>.2d, v<packed_b2>.2s, v<a1_0>.s[0]
    umlal2 v<coefficients>.2d, v<rotated_b1>.4s, v<a1_0>.s[1]
    umlal2 v<coefficients>.2d, v<packed_b1>.4s, v<a1_0>.s[2]
    umlal v<coefficients>.2d, v<rotated_b1>.2s, v<a1_0>.s[3]
    umlal v<coefficients>.2d, v<packed_b1>.2s, v<a1_1>.s[0]
    umlal2 v<coefficients>.2d, v<rotated_b0>.4s, v<a1_1>.s[1]
    umlal2 v<coefficients>.2d, v<packed_b0>.4s, v<a1_1>.s[2]
    umlal v<coefficients>.2d, v<rotated_b0>.2s, v<a1_1>.s[3]
    umlal v<coefficients>.2d, v<packed_b0>.2s, v<a1_2>.s[0]
    umlal v<coefficients>.2d, v<wrap_b>.2s, v<a1_2>.s[1]
    umov x<coefficient_even>, v<coefficients>.d[0]
    umov x<coefficient_odd>, v<coefficients>.d[1]
    add x<coefficient_odd>, x<coefficient_odd>, x<coefficient_even>, lsr #26
    and x<group_low4>, x<coefficient_even>, #0x3ffffff
    bfi x<group_low4>, x<coefficient_odd>, #26, #25
    lsr x<group_high4>, x<coefficient_odd>, #25

    // Each pair is one radix-2^51 coefficient. Estimate q from the top pair.
    // The contributions from the four lower pairs are less than 2^255.
    ldp x<addend0>, x<addend1>, [x3, #0] // @slothy:reads=[field_buffers]
    ldp x<addend2>, x<addend3>, [x3, #16] // @slothy:reads=[field_buffers]
    add x<leading_pair>, x<group_low4>, x<addend3>, lsr #12
    add x<q>, x<group_high4>, x<leading_pair>, lsr #51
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
    adds x<product0>, x<product0>, x<addend0>
    adcs x<product1>, x<product1>, x<addend1>
    adcs x<product2>, x<product2>, x<addend2>
    adc x<product3>, x<product3>, x<addend3>
    adds x<product0>, x<product0>, x<packed_high0>
    adcs x<product1>, x<product1>, x<packed_high1>
    adcs x<product2>, x<product2>, x<packed_high2>
    adc x<product3>, x<product3>, x<packed_high3>
    eor x<quotient_parity>, x<q>, x<group_high4>
    eor x<product3>, x<product3>, x<quotient_parity>, lsl #63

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
.size fe25519_madd, .-fe25519_madd
.section .note.GNU-stack,"",%progbits
