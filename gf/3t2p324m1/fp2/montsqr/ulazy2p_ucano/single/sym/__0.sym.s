// @id: gf_fp2_3t2p324m1_xp2a1_montsqr_ulazy2p_ucano__0
// @tags: fp2, montgomery, square, neon, radix29, ulazy2p-ucano, fmov-pack
// @parent: 
// @note: Two wide products followed by word-aligned Montgomery reduction for the Fp2 square.

// x0 = out, x1 = a. Each coefficient uses 6 little-endian words, real before imaginary. Inputs are in [0,2p), outputs are in [0,p), and R = 2^384.
.text
.p2align 6
.global fe3t2p324m1_xp2a1_montsqr_ulazy2p_ucano
.type fe3t2p324m1_xp2a1_montsqr_ulazy2p_ucano, %function
fe3t2p324m1_xp2a1_montsqr_ulazy2p_ucano:
    stp x19, x20, [sp, #-144]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
    stp d8, d9, [sp, #80]
    stp d10, d11, [sp, #96]
    stp d12, d13, [sp, #112]
    stp d14, d15, [sp, #128]
slothy_zone0_begin:
    // Form (a0+a1)*(a0-a1+2p), then reduce it for the real coefficient.
    // The lift keeps both factors in [0,4p) for all inputs below 2p.
    ldp x<operand0>, x<operand1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<operand2>, x<operand3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<operand4>, x<operand5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<other0>, x<other1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<other2>, x<other3>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<other4>, x<other5>, [x1, #80] // @slothy:reads=[field_buffers]
    adds x<operand0>, x<operand0>, x<other0>
    adcs x<operand1>, x<operand1>, x<other1>
    adcs x<operand2>, x<operand2>, x<other2>
    adcs x<operand3>, x<operand3>, x<other3>
    adcs x<operand4>, x<operand4>, x<other4>
    adc x<operand5>, x<operand5>, x<other5>
    ubfx x<digit_digit0>, x<operand0>, #0, #29
    ubfx x<digit_digit1>, x<operand0>, #29, #29
    extr x<digit_digit2>, x<operand1>, x<operand0>, #58
    and x<digit_digit2>, x<digit_digit2>, #0x1fffffff
    ubfx x<digit_digit3>, x<operand1>, #23, #29
    extr x<digit_digit4>, x<operand2>, x<operand1>, #52
    and x<digit_digit4>, x<digit_digit4>, #0x1fffffff
    ubfx x<digit_digit5>, x<operand2>, #17, #29
    extr x<digit_digit6>, x<operand3>, x<operand2>, #46
    and x<digit_digit6>, x<digit_digit6>, #0x1fffffff
    ubfx x<digit_digit7>, x<operand3>, #11, #29
    extr x<digit_digit8>, x<operand4>, x<operand3>, #40
    and x<digit_digit8>, x<digit_digit8>, #0x1fffffff
    ubfx x<digit_digit9>, x<operand4>, #5, #29
    ubfx x<digit_digit10>, x<operand4>, #34, #29
    extr x<digit_digit11>, x<operand5>, x<operand4>, #63
    and x<digit_digit11>, x<digit_digit11>, #0x1fffffff
    orr x<pack_pair>, x<digit_digit0>, x<digit_digit1>, lsl #32
    fmov d<neon_left0>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit2>, x<digit_digit3>, lsl #32
    ins v<neon_left0>.d[1], x<pack_pair>
    orr x<pack_pair>, x<digit_digit4>, x<digit_digit5>, lsl #32
    fmov d<neon_left1>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit6>, x<digit_digit7>, lsl #32
    ins v<neon_left1>.d[1], x<pack_pair>
    orr x<pack_pair>, x<digit_digit8>, x<digit_digit9>, lsl #32
    fmov d<neon_left2>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit10>, x<digit_digit11>, lsl #32
    ins v<neon_left2>.d[1], x<pack_pair>
    ldp x<operand0>, x<operand1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<operand2>, x<operand3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<operand4>, x<operand5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<other0>, x<other1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<other2>, x<other3>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<other4>, x<other5>, [x1, #80] // @slothy:reads=[field_buffers]
    mov x<lift_top>, #0x60
    subs x<operand0>, x<operand0>, #2
    sbcs x<operand1>, x<operand1>, xzr
    sbcs x<operand2>, x<operand2>, xzr
    sbcs x<operand3>, x<operand3>, xzr
    sbcs x<operand4>, x<operand4>, xzr
    sbc x<operand5>, x<operand5>, xzr
    add x<operand5>, x<operand5>, x<lift_top>
    subs x<operand0>, x<operand0>, x<other0>
    sbcs x<operand1>, x<operand1>, x<other1>
    sbcs x<operand2>, x<operand2>, x<other2>
    sbcs x<operand3>, x<operand3>, x<other3>
    sbcs x<operand4>, x<operand4>, x<other4>
    sbc x<operand5>, x<operand5>, x<other5>
    ubfx x<digit_digit0>, x<operand0>, #0, #29
    ubfx x<digit_digit1>, x<operand0>, #29, #29
    extr x<digit_digit2>, x<operand1>, x<operand0>, #58
    and x<digit_digit2>, x<digit_digit2>, #0x1fffffff
    ubfx x<digit_digit3>, x<operand1>, #23, #29
    extr x<digit_digit4>, x<operand2>, x<operand1>, #52
    and x<digit_digit4>, x<digit_digit4>, #0x1fffffff
    ubfx x<digit_digit5>, x<operand2>, #17, #29
    extr x<digit_digit6>, x<operand3>, x<operand2>, #46
    and x<digit_digit6>, x<digit_digit6>, #0x1fffffff
    ubfx x<digit_digit7>, x<operand3>, #11, #29
    extr x<digit_digit8>, x<operand4>, x<operand3>, #40
    and x<digit_digit8>, x<digit_digit8>, #0x1fffffff
    ubfx x<digit_digit9>, x<operand4>, #5, #29
    ubfx x<digit_digit10>, x<operand4>, #34, #29
    extr x<digit_digit11>, x<operand5>, x<operand4>, #63
    and x<digit_digit11>, x<digit_digit11>, #0x1fffffff
    orr x<pack_pair>, x<digit_digit0>, x<digit_digit1>, lsl #32
    fmov d<neon_right0>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit2>, x<digit_digit3>, lsl #32
    ins v<neon_right0>.d[1], x<pack_pair>
    orr x<pack_pair>, x<digit_digit4>, x<digit_digit5>, lsl #32
    fmov d<neon_right1>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit6>, x<digit_digit7>, lsl #32
    ins v<neon_right1>.d[1], x<pack_pair>
    orr x<pack_pair>, x<digit_digit8>, x<digit_digit9>, lsl #32
    fmov d<neon_right2>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit10>, x<digit_digit11>, lsl #32
    ins v<neon_right2>.d[1], x<pack_pair>
    movi v<neon_zero>.16b, #0
    mov x<neon_carry>, #0
    // Convolve radix-2^29 columns 0 and 1.
    umull v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right0>.s[0]
    ext v<neon_rotated>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right0>.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    mov x<product0>, x<neon_chunk>
    // Convolve radix-2^29 columns 2 and 3.
    umull2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[0]
    ext v<neon_rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right0>.s[2]
    ext v<neon_rotated>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right0>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product0>, x<product0>, x<neon_chunk>, lsl #58
    lsr x<product1>, x<neon_chunk>, #6
    // Convolve radix-2^29 columns 4 and 5.
    umull v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[0]
    ext v<neon_rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right1>.s[0]
    ext v<neon_rotated>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right1>.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product1>, x<product1>, x<neon_chunk>, lsl #52
    lsr x<product2>, x<neon_chunk>, #12
    // Convolve radix-2^29 columns 6 and 7.
    umull2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right0>.s[0]
    ext v<neon_rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[2]
    ext v<neon_rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right1>.s[2]
    ext v<neon_rotated>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right1>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product2>, x<product2>, x<neon_chunk>, lsl #46
    lsr x<product3>, x<neon_chunk>, #18
    // Convolve radix-2^29 columns 8 and 9.
    umull v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right0>.s[0]
    ext v<neon_rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right1>.s[0]
    ext v<neon_rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right2>.s[0]
    ext v<neon_rotated>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right2>.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product3>, x<product3>, x<neon_chunk>, lsl #40
    lsr x<product4>, x<neon_chunk>, #24
    // Convolve radix-2^29 columns 10 and 11.
    umull2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right0>.s[0]
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_zero>.16b, #4
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right0>.s[2]
    ext v<neon_rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right1>.s[2]
    ext v<neon_rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right2>.s[2]
    ext v<neon_rotated>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right2>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product4>, x<product4>, x<neon_chunk>, lsl #34
    lsr x<product5>, x<neon_chunk>, #30
    // Convolve radix-2^29 columns 12 and 13.
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[0]
    ext v<neon_rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right2>.s[0]
    ext v<neon_rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right2>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product5>, x<product5>, x<neon_chunk>, lsl #28
    lsr x<product6>, x<neon_chunk>, #36
    // Convolve radix-2^29 columns 14 and 15.
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[2]
    ext v<neon_rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right2>.s[2]
    ext v<neon_rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right2>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product6>, x<product6>, x<neon_chunk>, lsl #22
    lsr x<product7>, x<neon_chunk>, #42
    // Convolve radix-2^29 columns 16 and 17.
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right2>.s[0]
    ext v<neon_rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right2>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product7>, x<product7>, x<neon_chunk>, lsl #16
    lsr x<product8>, x<neon_chunk>, #48
    // Convolve radix-2^29 columns 18 and 19.
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right2>.s[2]
    ext v<neon_rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right2>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product8>, x<product8>, x<neon_chunk>, lsl #10
    lsr x<product9>, x<neon_chunk>, #54
    // Convolve radix-2^29 columns 20 and 21.
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right2>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product9>, x<product9>, x<neon_chunk>, lsl #4
    // Convolve radix-2^29 columns 22 and 23.
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right2>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    orr x<product9>, x<product9>, x<neon_even>, lsl #62
    lsr x<product10>, x<neon_even>, #2
    mov x<modulus_top_plus_one>, #0x30

    // W = 2^64, R = W^6 and p = 48*W^5 - 1.
    // m = ((T mod R)*(1+48*W^5)) mod R. The carry from its top word is e.
    mul x<partial48>, x<product0>, x<modulus_top_plus_one>
    adds x<product5>, x<product5>, x<partial48>
    // U = (T + m*p)/R = (T >> 384) + floor(48*m/W) + e.
    mul x<partial48>, x<product1>, x<modulus_top_plus_one>
    adcs x<product6>, x<product6>, x<partial48>
    mul x<partial48>, x<product2>, x<modulus_top_plus_one>
    adcs x<product7>, x<product7>, x<partial48>
    mul x<partial48>, x<product3>, x<modulus_top_plus_one>
    adcs x<product8>, x<product8>, x<partial48>
    mul x<partial48>, x<product4>, x<modulus_top_plus_one>
    adcs x<product9>, x<product9>, x<partial48>
    mul x<partial48>, x<product5>, x<modulus_top_plus_one>
    adcs x<product10>, x<product10>, x<partial48>
    adc x<result_top>, xzr, xzr
    // Add the upper halves and bias U by one for the final subtraction.
    umulh x<partial48>, x<product0>, x<modulus_top_plus_one>
    add x<partial48>, x<partial48>, #1
    adds x<product6>, x<product6>, x<partial48>
    umulh x<partial48>, x<product1>, x<modulus_top_plus_one>
    adcs x<product7>, x<product7>, x<partial48>
    umulh x<partial48>, x<product2>, x<modulus_top_plus_one>
    adcs x<product8>, x<product8>, x<partial48>
    umulh x<partial48>, x<product3>, x<modulus_top_plus_one>
    adcs x<product9>, x<product9>, x<partial48>
    umulh x<partial48>, x<product4>, x<modulus_top_plus_one>
    adcs x<product10>, x<product10>, x<partial48>
    umulh x<partial48>, x<product5>, x<modulus_top_plus_one>
    adc x<result_top>, x<result_top>, x<partial48>

    // If S >= 48*2^320, subtract 48*2^320. Otherwise restore X = S-1.
    cmp x<result_top>, #48
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    sbcs x<product6>, x<product6>, xzr
    sbcs x<product7>, x<product7>, xzr
    sbcs x<product8>, x<product8>, xzr
    sbcs x<product9>, x<product9>, xzr
    sbcs x<product10>, x<product10>, xzr
    sbc x<result_top>, x<result_top>, xzr
    sub x<result_top>, x<result_top>, x<top_correction>
    // Cache the real result until both input coefficients have been read for the imaginary product.
    fmov d20, x<product6>
    ins v20.d[1], x<product7>
    fmov d21, x<product8>
    ins v21.d[1], x<product9>
    fmov d22, x<product10>
    ins v22.d[1], x<result_top>
slothy_zone0_end:

slothy_zone1_begin:
    // Form a0*a1, double the wide product, and reduce it for the imaginary coefficient.
    ldp x<operand0>, x<operand1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<operand2>, x<operand3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<operand4>, x<operand5>, [x1, #32] // @slothy:reads=[field_buffers]
    ubfx x<digit_digit0>, x<operand0>, #0, #29
    ubfx x<digit_digit1>, x<operand0>, #29, #29
    extr x<digit_digit2>, x<operand1>, x<operand0>, #58
    and x<digit_digit2>, x<digit_digit2>, #0x1fffffff
    ubfx x<digit_digit3>, x<operand1>, #23, #29
    extr x<digit_digit4>, x<operand2>, x<operand1>, #52
    and x<digit_digit4>, x<digit_digit4>, #0x1fffffff
    ubfx x<digit_digit5>, x<operand2>, #17, #29
    extr x<digit_digit6>, x<operand3>, x<operand2>, #46
    and x<digit_digit6>, x<digit_digit6>, #0x1fffffff
    ubfx x<digit_digit7>, x<operand3>, #11, #29
    extr x<digit_digit8>, x<operand4>, x<operand3>, #40
    and x<digit_digit8>, x<digit_digit8>, #0x1fffffff
    ubfx x<digit_digit9>, x<operand4>, #5, #29
    ubfx x<digit_digit10>, x<operand4>, #34, #29
    extr x<digit_digit11>, x<operand5>, x<operand4>, #63
    and x<digit_digit11>, x<digit_digit11>, #0x1fffffff
    orr x<pack_pair>, x<digit_digit0>, x<digit_digit1>, lsl #32
    fmov d<neon_left0>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit2>, x<digit_digit3>, lsl #32
    ins v<neon_left0>.d[1], x<pack_pair>
    orr x<pack_pair>, x<digit_digit4>, x<digit_digit5>, lsl #32
    fmov d<neon_left1>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit6>, x<digit_digit7>, lsl #32
    ins v<neon_left1>.d[1], x<pack_pair>
    orr x<pack_pair>, x<digit_digit8>, x<digit_digit9>, lsl #32
    fmov d<neon_left2>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit10>, x<digit_digit11>, lsl #32
    ins v<neon_left2>.d[1], x<pack_pair>
    ldp x<operand0>, x<operand1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<operand2>, x<operand3>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<operand4>, x<operand5>, [x1, #80] // @slothy:reads=[field_buffers]
    ubfx x<digit_digit0>, x<operand0>, #0, #29
    ubfx x<digit_digit1>, x<operand0>, #29, #29
    extr x<digit_digit2>, x<operand1>, x<operand0>, #58
    and x<digit_digit2>, x<digit_digit2>, #0x1fffffff
    ubfx x<digit_digit3>, x<operand1>, #23, #29
    extr x<digit_digit4>, x<operand2>, x<operand1>, #52
    and x<digit_digit4>, x<digit_digit4>, #0x1fffffff
    ubfx x<digit_digit5>, x<operand2>, #17, #29
    extr x<digit_digit6>, x<operand3>, x<operand2>, #46
    and x<digit_digit6>, x<digit_digit6>, #0x1fffffff
    ubfx x<digit_digit7>, x<operand3>, #11, #29
    extr x<digit_digit8>, x<operand4>, x<operand3>, #40
    and x<digit_digit8>, x<digit_digit8>, #0x1fffffff
    ubfx x<digit_digit9>, x<operand4>, #5, #29
    ubfx x<digit_digit10>, x<operand4>, #34, #29
    extr x<digit_digit11>, x<operand5>, x<operand4>, #63
    and x<digit_digit11>, x<digit_digit11>, #0x1fffffff
    orr x<pack_pair>, x<digit_digit0>, x<digit_digit1>, lsl #32
    fmov d<neon_right0>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit2>, x<digit_digit3>, lsl #32
    ins v<neon_right0>.d[1], x<pack_pair>
    orr x<pack_pair>, x<digit_digit4>, x<digit_digit5>, lsl #32
    fmov d<neon_right1>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit6>, x<digit_digit7>, lsl #32
    ins v<neon_right1>.d[1], x<pack_pair>
    orr x<pack_pair>, x<digit_digit8>, x<digit_digit9>, lsl #32
    fmov d<neon_right2>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit10>, x<digit_digit11>, lsl #32
    ins v<neon_right2>.d[1], x<pack_pair>
    movi v<neon_zero>.16b, #0
    mov x<neon_carry>, #0
    // Convolve radix-2^29 columns 0 and 1.
    umull v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right0>.s[0]
    ext v<neon_rotated>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right0>.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    mov x<product0>, x<neon_chunk>
    // Convolve radix-2^29 columns 2 and 3.
    umull2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[0]
    ext v<neon_rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right0>.s[2]
    ext v<neon_rotated>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right0>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product0>, x<product0>, x<neon_chunk>, lsl #58
    lsr x<product1>, x<neon_chunk>, #6
    // Convolve radix-2^29 columns 4 and 5.
    umull v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[0]
    ext v<neon_rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right1>.s[0]
    ext v<neon_rotated>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right1>.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product1>, x<product1>, x<neon_chunk>, lsl #52
    lsr x<product2>, x<neon_chunk>, #12
    // Convolve radix-2^29 columns 6 and 7.
    umull2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right0>.s[0]
    ext v<neon_rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[2]
    ext v<neon_rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right1>.s[2]
    ext v<neon_rotated>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right1>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product2>, x<product2>, x<neon_chunk>, lsl #46
    lsr x<product3>, x<neon_chunk>, #18
    // Convolve radix-2^29 columns 8 and 9.
    umull v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right0>.s[0]
    ext v<neon_rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right1>.s[0]
    ext v<neon_rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right2>.s[0]
    ext v<neon_rotated>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right2>.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product3>, x<product3>, x<neon_chunk>, lsl #40
    lsr x<product4>, x<neon_chunk>, #24
    // Convolve radix-2^29 columns 10 and 11.
    umull2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right0>.s[0]
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_zero>.16b, #4
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right0>.s[2]
    ext v<neon_rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right1>.s[2]
    ext v<neon_rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right2>.s[2]
    ext v<neon_rotated>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right2>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product4>, x<product4>, x<neon_chunk>, lsl #34
    lsr x<product5>, x<neon_chunk>, #30
    // Convolve radix-2^29 columns 12 and 13.
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[0]
    ext v<neon_rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right2>.s[0]
    ext v<neon_rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right2>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product5>, x<product5>, x<neon_chunk>, lsl #28
    lsr x<product6>, x<neon_chunk>, #36
    // Convolve radix-2^29 columns 14 and 15.
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[2]
    ext v<neon_rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right2>.s[2]
    ext v<neon_rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right2>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product6>, x<product6>, x<neon_chunk>, lsl #22
    lsr x<product7>, x<neon_chunk>, #42
    // Convolve radix-2^29 columns 16 and 17.
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right2>.s[0]
    ext v<neon_rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right2>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product7>, x<product7>, x<neon_chunk>, lsl #16
    lsr x<product8>, x<neon_chunk>, #48
    // Convolve radix-2^29 columns 18 and 19.
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right2>.s[2]
    ext v<neon_rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right2>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product8>, x<product8>, x<neon_chunk>, lsl #10
    lsr x<product9>, x<neon_chunk>, #54
    // Convolve radix-2^29 columns 20 and 21.
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right2>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product9>, x<product9>, x<neon_chunk>, lsl #4
    // Convolve radix-2^29 columns 22 and 23.
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right2>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    orr x<product9>, x<product9>, x<neon_even>, lsl #62
    lsr x<product10>, x<neon_even>, #2
    // Double before Montgomery reduction. The doubled product is below 8p^2.
    adds x<product0>, x<product0>, x<product0>
    adcs x<product1>, x<product1>, x<product1>
    adcs x<product2>, x<product2>, x<product2>
    adcs x<product3>, x<product3>, x<product3>
    adcs x<product4>, x<product4>, x<product4>
    adcs x<product5>, x<product5>, x<product5>
    adcs x<product6>, x<product6>, x<product6>
    adcs x<product7>, x<product7>, x<product7>
    adcs x<product8>, x<product8>, x<product8>
    adcs x<product9>, x<product9>, x<product9>
    adc x<product10>, x<product10>, x<product10>
    mov x<modulus_top_plus_one>, #0x30

    // W = 2^64, R = W^6 and p = 48*W^5 - 1.
    // m = ((T mod R)*(1+48*W^5)) mod R. The carry from its top word is e.
    mul x<partial48>, x<product0>, x<modulus_top_plus_one>
    adds x<product5>, x<product5>, x<partial48>
    // U = (T + m*p)/R = (T >> 384) + floor(48*m/W) + e.
    mul x<partial48>, x<product1>, x<modulus_top_plus_one>
    adcs x<product6>, x<product6>, x<partial48>
    mul x<partial48>, x<product2>, x<modulus_top_plus_one>
    adcs x<product7>, x<product7>, x<partial48>
    mul x<partial48>, x<product3>, x<modulus_top_plus_one>
    adcs x<product8>, x<product8>, x<partial48>
    mul x<partial48>, x<product4>, x<modulus_top_plus_one>
    adcs x<product9>, x<product9>, x<partial48>
    mul x<partial48>, x<product5>, x<modulus_top_plus_one>
    adcs x<product10>, x<product10>, x<partial48>
    adc x<result_top>, xzr, xzr
    // Add the upper halves and bias U by one for the final subtraction.
    umulh x<partial48>, x<product0>, x<modulus_top_plus_one>
    add x<partial48>, x<partial48>, #1
    adds x<product6>, x<product6>, x<partial48>
    umulh x<partial48>, x<product1>, x<modulus_top_plus_one>
    adcs x<product7>, x<product7>, x<partial48>
    umulh x<partial48>, x<product2>, x<modulus_top_plus_one>
    adcs x<product8>, x<product8>, x<partial48>
    umulh x<partial48>, x<product3>, x<modulus_top_plus_one>
    adcs x<product9>, x<product9>, x<partial48>
    umulh x<partial48>, x<product4>, x<modulus_top_plus_one>
    adcs x<product10>, x<product10>, x<partial48>
    umulh x<partial48>, x<product5>, x<modulus_top_plus_one>
    adc x<result_top>, x<result_top>, x<partial48>

    // If S >= 48*2^320, subtract 48*2^320. Otherwise restore X = S-1.
    cmp x<result_top>, #48
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    sbcs x<product6>, x<product6>, xzr
    sbcs x<product7>, x<product7>, xzr
    sbcs x<product8>, x<product8>, xzr
    sbcs x<product9>, x<product9>, xzr
    sbcs x<product10>, x<product10>, xzr
    sbc x<result_top>, x<result_top>, xzr
    sub x<result_top>, x<result_top>, x<top_correction>
    // All input loads precede the stores, including when out equals a.
    str q20, [x0, #0] // @slothy:writes=[field_buffers]
    str q21, [x0, #16] // @slothy:writes=[field_buffers]
    str q22, [x0, #32] // @slothy:writes=[field_buffers]
    stp x<product6>, x<product7>, [x0, #48] // @slothy:writes=[field_buffers]
    stp x<product8>, x<product9>, [x0, #64] // @slothy:writes=[field_buffers]
    stp x<product10>, x<result_top>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone1_end:

    ldp d14, d15, [sp, #128]
    ldp d12, d13, [sp, #112]
    ldp d10, d11, [sp, #96]
    ldp d8, d9, [sp, #80]
    ldp x27, x28, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #144
    ret
.size fe3t2p324m1_xp2a1_montsqr_ulazy2p_ucano, .-fe3t2p324m1_xp2a1_montsqr_ulazy2p_ucano
.section .note.GNU-stack,"",%progbits
