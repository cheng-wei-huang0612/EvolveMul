// @id: gf_fp2_27t2p500m1_xp2a1_montmul_ulazy2p_ulazy2p__4
// @tags: fp2, montgomery, lazy-output, complemented-gauss, radix29, fmov-pack, split-column
// @parent: gf_fp2_27t2p500m1_xp2a1_montmul_ulazy2p_ulazy2p__0
// @note: Use the complemented sum on the right, with divisibility-preserving lifts of 4p*a1 and 2p*a0.

// x0 = out, x1 = a, x2 = b. Inputs and outputs are in [0,2p), with 8 words per coefficient.
.text
.p2align 6
.global fe27t2p500m1_xp2a1_montmul_ulazy2p_ulazy2p
.type fe27t2p500m1_xp2a1_montmul_ulazy2p_ulazy2p, %function
fe27t2p500m1_xp2a1_montmul_ulazy2p_ulazy2p:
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
    // C = (a0+a1)*b0.
    ldp x<operand0>, x<operand1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<operand2>, x<operand3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<operand4>, x<operand5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<operand6>, x<operand7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<other0>, x<other1>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<other2>, x<other3>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<other4>, x<other5>, [x1, #96] // @slothy:reads=[field_buffers]
    ldp x<other6>, x<other7>, [x1, #112] // @slothy:reads=[field_buffers]
    adds x<operand0>, x<operand0>, x<other0>
    adcs x<operand1>, x<operand1>, x<other1>
    adcs x<operand2>, x<operand2>, x<other2>
    adcs x<operand3>, x<operand3>, x<other3>
    adcs x<operand4>, x<operand4>, x<other4>
    adcs x<operand5>, x<operand5>, x<other5>
    adcs x<operand6>, x<operand6>, x<other6>
    adc x<operand7>, x<operand7>, x<other7>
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
    ubfx x<digit_digit12>, x<operand5>, #28, #29
    extr x<digit_digit13>, x<operand6>, x<operand5>, #57
    and x<digit_digit13>, x<digit_digit13>, #0x1fffffff
    ubfx x<digit_digit14>, x<operand6>, #22, #29
    extr x<digit_digit15>, x<operand7>, x<operand6>, #51
    and x<digit_digit15>, x<digit_digit15>, #0x1fffffff
    ubfx x<digit_digit16>, x<operand7>, #16, #29
    ubfx x<digit_digit17>, x<operand7>, #45, #14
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
    orr x<pack_pair>, x<digit_digit12>, x<digit_digit13>, lsl #32
    fmov d<neon_left3>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit14>, x<digit_digit15>, lsl #32
    ins v<neon_left3>.d[1], x<pack_pair>
    orr x<pack_pair>, x<digit_digit16>, x<digit_digit17>, lsl #32
    fmov d<neon_left4>, x<pack_pair>
    mov x<pad_zero>, #0
    ins v<neon_left4>.d[1], x<pad_zero>
    ldp x<operand0>, x<operand1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<operand2>, x<operand3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<operand4>, x<operand5>, [x2, #32] // @slothy:reads=[field_buffers]
    ldp x<operand6>, x<operand7>, [x2, #48] // @slothy:reads=[field_buffers]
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
    ubfx x<digit_digit12>, x<operand5>, #28, #29
    extr x<digit_digit13>, x<operand6>, x<operand5>, #57
    and x<digit_digit13>, x<digit_digit13>, #0x1fffffff
    ubfx x<digit_digit14>, x<operand6>, #22, #29
    extr x<digit_digit15>, x<operand7>, x<operand6>, #51
    and x<digit_digit15>, x<digit_digit15>, #0x1fffffff
    ubfx x<digit_digit16>, x<operand7>, #16, #29
    ubfx x<digit_digit17>, x<operand7>, #45, #14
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
    orr x<pack_pair>, x<digit_digit12>, x<digit_digit13>, lsl #32
    fmov d<neon_right3>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit14>, x<digit_digit15>, lsl #32
    ins v<neon_right3>.d[1], x<pack_pair>
    orr x<pack_pair>, x<digit_digit16>, x<digit_digit17>, lsl #32
    fmov d<neon_right4>, x<pack_pair>
    mov x<pad_zero>, #0
    ins v<neon_right4>.d[1], x<pad_zero>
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
    umull2 v<neon_sum1>.2d, v<neon_rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right1>.s[0]
    ext v<neon_rotated>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right1>.s[1]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    umull v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[2]
    ext v<neon_rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum1>.2d, v<neon_rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right1>.s[2]
    ext v<neon_rotated>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right1>.s[3]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    umull2 v<neon_sum1>.2d, v<neon_rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right1>.s[0]
    ext v<neon_rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum1>.2d, v<neon_rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right2>.s[0]
    ext v<neon_rotated>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right2>.s[1]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umull v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right0>.s[2]
    ext v<neon_rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum1>.2d, v<neon_rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right1>.s[2]
    ext v<neon_rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum1>.2d, v<neon_rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right2>.s[2]
    ext v<neon_rotated>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right2>.s[3]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    umull v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right0>.s[0]
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umull2 v<neon_sum1>.2d, v<neon_rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[0]
    ext v<neon_rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum1>.2d, v<neon_rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right2>.s[0]
    ext v<neon_rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum1>.2d, v<neon_rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right3>.s[0]
    ext v<neon_rotated>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right3>.s[1]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    umull2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right0>.s[0]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umull v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right0>.s[2]
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum1>.2d, v<neon_rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[2]
    ext v<neon_rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum1>.2d, v<neon_rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right2>.s[2]
    ext v<neon_rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum1>.2d, v<neon_rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right3>.s[2]
    ext v<neon_rotated>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right3>.s[3]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right0>.s[0]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umull2 v<neon_sum1>.2d, v<neon_rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right1>.s[0]
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum1>.2d, v<neon_rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right2>.s[0]
    ext v<neon_rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum1>.2d, v<neon_rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right3>.s[0]
    ext v<neon_rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum1>.2d, v<neon_rotated>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right4>.s[0]
    ext v<neon_rotated>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right4>.s[1]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right0>.s[1]
    umull v<neon_sum1>.2d, v<neon_left4>.2s, v<neon_right0>.s[2]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum1>.2d, v<neon_left3>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum1>.2d, v<neon_left3>.2s, v<neon_right1>.s[2]
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum1>.2d, v<neon_left2>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum1>.2d, v<neon_left2>.2s, v<neon_right2>.s[2]
    ext v<neon_rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum1>.2d, v<neon_left1>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum1>.2d, v<neon_left1>.2s, v<neon_right3>.s[2]
    ext v<neon_rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum1>.2d, v<neon_left0>.4s, v<neon_right4>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right4>.s[1]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right0>.s[3]
    umull v<neon_sum1>.2d, v<neon_left4>.2s, v<neon_right1>.s[0]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum1>.2d, v<neon_left3>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum1>.2d, v<neon_left3>.2s, v<neon_right2>.s[0]
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum1>.2d, v<neon_left2>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum1>.2d, v<neon_left2>.2s, v<neon_right3>.s[0]
    ext v<neon_rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum1>.2d, v<neon_left1>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum1>.2d, v<neon_left1>.2s, v<neon_right4>.s[0]
    ext v<neon_rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right4>.s[1]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product9>, x<product9>, x<neon_chunk>, lsl #4
    // Convolve radix-2^29 columns 22 and 23.
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right1>.s[1]
    umull v<neon_sum1>.2d, v<neon_left4>.2s, v<neon_right1>.s[2]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum1>.2d, v<neon_left3>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum1>.2d, v<neon_left3>.2s, v<neon_right2>.s[2]
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum1>.2d, v<neon_left2>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum1>.2d, v<neon_left2>.2s, v<neon_right3>.s[2]
    ext v<neon_rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum1>.2d, v<neon_left1>.4s, v<neon_right4>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right4>.s[1]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product9>, x<product9>, x<neon_chunk>, lsl #62
    lsr x<product10>, x<neon_chunk>, #2
    // Convolve radix-2^29 columns 24 and 25.
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right1>.s[3]
    umull v<neon_sum1>.2d, v<neon_left4>.2s, v<neon_right2>.s[0]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum1>.2d, v<neon_left3>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum1>.2d, v<neon_left3>.2s, v<neon_right3>.s[0]
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum1>.2d, v<neon_left2>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum1>.2d, v<neon_left2>.2s, v<neon_right4>.s[0]
    ext v<neon_rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right4>.s[1]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product10>, x<product10>, x<neon_chunk>, lsl #56
    lsr x<product11>, x<neon_chunk>, #8
    // Convolve radix-2^29 columns 26 and 27.
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right2>.s[1]
    umull v<neon_sum1>.2d, v<neon_left4>.2s, v<neon_right2>.s[2]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum1>.2d, v<neon_left3>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum1>.2d, v<neon_left3>.2s, v<neon_right3>.s[2]
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum1>.2d, v<neon_left2>.4s, v<neon_right4>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right4>.s[1]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product11>, x<product11>, x<neon_chunk>, lsl #50
    lsr x<product12>, x<neon_chunk>, #14
    // Convolve radix-2^29 columns 28 and 29.
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right2>.s[3]
    umull v<neon_sum1>.2d, v<neon_left4>.2s, v<neon_right3>.s[0]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum1>.2d, v<neon_left3>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum1>.2d, v<neon_left3>.2s, v<neon_right4>.s[0]
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right4>.s[1]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product12>, x<product12>, x<neon_chunk>, lsl #44
    lsr x<product13>, x<neon_chunk>, #20
    // Convolve radix-2^29 columns 30 and 31.
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right3>.s[1]
    umull v<neon_sum1>.2d, v<neon_left4>.2s, v<neon_right3>.s[2]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum1>.2d, v<neon_left3>.4s, v<neon_right4>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right4>.s[1]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product13>, x<product13>, x<neon_chunk>, lsl #38
    lsr x<product14>, x<neon_chunk>, #26
    // Convolve radix-2^29 columns 32 and 33.
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right4>.s[0]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right4>.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product14>, x<product14>, x<neon_chunk>, lsl #32
    lsr x<product15>, x<neon_chunk>, #32
    // Convolve radix-2^29 columns 34 and 35.
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right4>.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    orr x<product15>, x<product15>, x<neon_even>, lsl #26
    fmov d0, x<product0>
    ins v0.d[1], x<product1>
    fmov d1, x<product2>
    ins v1.d[1], x<product3>
    fmov d2, x<product4>
    ins v2.d[1], x<product5>
    fmov d3, x<product6>
    ins v3.d[1], x<product7>
    fmov d4, x<product8>
    ins v4.d[1], x<product9>
    fmov d5, x<product10>
    ins v5.d[1], x<product11>
    fmov d6, x<product12>
    ins v6.d[1], x<product13>
    fmov d7, x<product14>
    ins v7.d[1], x<product15>
slothy_zone0_end:

slothy_zone1_begin:
    // D = a1*(4p-b0-b1). The real dividend is C+D.
    ldp x<operand0>, x<operand1>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<operand2>, x<operand3>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<operand4>, x<operand5>, [x1, #96] // @slothy:reads=[field_buffers]
    ldp x<operand6>, x<operand7>, [x1, #112] // @slothy:reads=[field_buffers]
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
    ubfx x<digit_digit12>, x<operand5>, #28, #29
    extr x<digit_digit13>, x<operand6>, x<operand5>, #57
    and x<digit_digit13>, x<digit_digit13>, #0x1fffffff
    ubfx x<digit_digit14>, x<operand6>, #22, #29
    extr x<digit_digit15>, x<operand7>, x<operand6>, #51
    and x<digit_digit15>, x<digit_digit15>, #0x1fffffff
    ubfx x<digit_digit16>, x<operand7>, #16, #29
    ubfx x<digit_digit17>, x<operand7>, #45, #14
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
    orr x<pack_pair>, x<digit_digit12>, x<digit_digit13>, lsl #32
    fmov d<neon_left3>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit14>, x<digit_digit15>, lsl #32
    ins v<neon_left3>.d[1], x<pack_pair>
    orr x<pack_pair>, x<digit_digit16>, x<digit_digit17>, lsl #32
    fmov d<neon_left4>, x<pack_pair>
    mov x<pad_zero>, #0
    ins v<neon_left4>.d[1], x<pad_zero>
    ldp x<factor0>, x<factor1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<factor2>, x<factor3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<factor4>, x<factor5>, [x2, #32] // @slothy:reads=[field_buffers]
    ldp x<factor6>, x<factor7>, [x2, #48] // @slothy:reads=[field_buffers]
    ldp x<other0>, x<other1>, [x2, #64] // @slothy:reads=[field_buffers]
    ldp x<other2>, x<other3>, [x2, #80] // @slothy:reads=[field_buffers]
    ldp x<other4>, x<other5>, [x2, #96] // @slothy:reads=[field_buffers]
    ldp x<other6>, x<other7>, [x2, #112] // @slothy:reads=[field_buffers]
    adds x<factor0>, x<factor0>, x<other0>
    adcs x<factor1>, x<factor1>, x<other1>
    adcs x<factor2>, x<factor2>, x<other2>
    adcs x<factor3>, x<factor3>, x<other3>
    adcs x<factor4>, x<factor4>, x<other4>
    adcs x<factor5>, x<factor5>, x<other5>
    adcs x<factor6>, x<factor6>, x<other6>
    adc x<factor7>, x<factor7>, x<other7>
    mov x<lift_low>, #-4
    mov x<lift_middle>, #-1
    mov x<lift_top>, #0x6c0000000000000
    sub x<lift_top>, x<lift_top>, #1
    subs x<factor0>, x<lift_low>, x<factor0>
    sbcs x<factor1>, x<lift_middle>, x<factor1>
    sbcs x<factor2>, x<lift_middle>, x<factor2>
    sbcs x<factor3>, x<lift_middle>, x<factor3>
    sbcs x<factor4>, x<lift_middle>, x<factor4>
    sbcs x<factor5>, x<lift_middle>, x<factor5>
    sbcs x<factor6>, x<lift_middle>, x<factor6>
    sbc x<factor7>, x<lift_top>, x<factor7>
    ubfx x<digit_digit0>, x<factor0>, #0, #29
    ubfx x<digit_digit1>, x<factor0>, #29, #29
    extr x<digit_digit2>, x<factor1>, x<factor0>, #58
    and x<digit_digit2>, x<digit_digit2>, #0x1fffffff
    ubfx x<digit_digit3>, x<factor1>, #23, #29
    extr x<digit_digit4>, x<factor2>, x<factor1>, #52
    and x<digit_digit4>, x<digit_digit4>, #0x1fffffff
    ubfx x<digit_digit5>, x<factor2>, #17, #29
    extr x<digit_digit6>, x<factor3>, x<factor2>, #46
    and x<digit_digit6>, x<digit_digit6>, #0x1fffffff
    ubfx x<digit_digit7>, x<factor3>, #11, #29
    extr x<digit_digit8>, x<factor4>, x<factor3>, #40
    and x<digit_digit8>, x<digit_digit8>, #0x1fffffff
    ubfx x<digit_digit9>, x<factor4>, #5, #29
    ubfx x<digit_digit10>, x<factor4>, #34, #29
    extr x<digit_digit11>, x<factor5>, x<factor4>, #63
    and x<digit_digit11>, x<digit_digit11>, #0x1fffffff
    ubfx x<digit_digit12>, x<factor5>, #28, #29
    extr x<digit_digit13>, x<factor6>, x<factor5>, #57
    and x<digit_digit13>, x<digit_digit13>, #0x1fffffff
    ubfx x<digit_digit14>, x<factor6>, #22, #29
    extr x<digit_digit15>, x<factor7>, x<factor6>, #51
    and x<digit_digit15>, x<digit_digit15>, #0x1fffffff
    ubfx x<digit_digit16>, x<factor7>, #16, #29
    ubfx x<digit_digit17>, x<factor7>, #45, #14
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
    orr x<pack_pair>, x<digit_digit12>, x<digit_digit13>, lsl #32
    fmov d<neon_right3>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit14>, x<digit_digit15>, lsl #32
    ins v<neon_right3>.d[1], x<pack_pair>
    orr x<pack_pair>, x<digit_digit16>, x<digit_digit17>, lsl #32
    fmov d<neon_right4>, x<pack_pair>
    mov x<pad_zero>, #0
    ins v<neon_right4>.d[1], x<pad_zero>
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
    umull2 v<neon_sum1>.2d, v<neon_rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right1>.s[0]
    ext v<neon_rotated>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right1>.s[1]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    umull v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[2]
    ext v<neon_rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum1>.2d, v<neon_rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right1>.s[2]
    ext v<neon_rotated>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right1>.s[3]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    umull2 v<neon_sum1>.2d, v<neon_rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right1>.s[0]
    ext v<neon_rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum1>.2d, v<neon_rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right2>.s[0]
    ext v<neon_rotated>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right2>.s[1]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umull v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right0>.s[2]
    ext v<neon_rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum1>.2d, v<neon_rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right1>.s[2]
    ext v<neon_rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum1>.2d, v<neon_rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right2>.s[2]
    ext v<neon_rotated>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right2>.s[3]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    umull v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right0>.s[0]
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umull2 v<neon_sum1>.2d, v<neon_rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[0]
    ext v<neon_rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum1>.2d, v<neon_rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right2>.s[0]
    ext v<neon_rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum1>.2d, v<neon_rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right3>.s[0]
    ext v<neon_rotated>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right3>.s[1]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    umull2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right0>.s[0]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umull v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right0>.s[2]
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum1>.2d, v<neon_rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[2]
    ext v<neon_rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum1>.2d, v<neon_rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right2>.s[2]
    ext v<neon_rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum1>.2d, v<neon_rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right3>.s[2]
    ext v<neon_rotated>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right3>.s[3]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right0>.s[0]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umull2 v<neon_sum1>.2d, v<neon_rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right1>.s[0]
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum1>.2d, v<neon_rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right2>.s[0]
    ext v<neon_rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum1>.2d, v<neon_rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right3>.s[0]
    ext v<neon_rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum1>.2d, v<neon_rotated>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right4>.s[0]
    ext v<neon_rotated>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right4>.s[1]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right0>.s[1]
    umull v<neon_sum1>.2d, v<neon_left4>.2s, v<neon_right0>.s[2]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum1>.2d, v<neon_left3>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum1>.2d, v<neon_left3>.2s, v<neon_right1>.s[2]
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum1>.2d, v<neon_left2>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum1>.2d, v<neon_left2>.2s, v<neon_right2>.s[2]
    ext v<neon_rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum1>.2d, v<neon_left1>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum1>.2d, v<neon_left1>.2s, v<neon_right3>.s[2]
    ext v<neon_rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum1>.2d, v<neon_left0>.4s, v<neon_right4>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right4>.s[1]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right0>.s[3]
    umull v<neon_sum1>.2d, v<neon_left4>.2s, v<neon_right1>.s[0]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum1>.2d, v<neon_left3>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum1>.2d, v<neon_left3>.2s, v<neon_right2>.s[0]
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum1>.2d, v<neon_left2>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum1>.2d, v<neon_left2>.2s, v<neon_right3>.s[0]
    ext v<neon_rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum1>.2d, v<neon_left1>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum1>.2d, v<neon_left1>.2s, v<neon_right4>.s[0]
    ext v<neon_rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right4>.s[1]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product9>, x<product9>, x<neon_chunk>, lsl #4
    // Convolve radix-2^29 columns 22 and 23.
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right1>.s[1]
    umull v<neon_sum1>.2d, v<neon_left4>.2s, v<neon_right1>.s[2]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum1>.2d, v<neon_left3>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum1>.2d, v<neon_left3>.2s, v<neon_right2>.s[2]
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum1>.2d, v<neon_left2>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum1>.2d, v<neon_left2>.2s, v<neon_right3>.s[2]
    ext v<neon_rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum1>.2d, v<neon_left1>.4s, v<neon_right4>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right4>.s[1]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product9>, x<product9>, x<neon_chunk>, lsl #62
    lsr x<product10>, x<neon_chunk>, #2
    // Convolve radix-2^29 columns 24 and 25.
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right1>.s[3]
    umull v<neon_sum1>.2d, v<neon_left4>.2s, v<neon_right2>.s[0]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum1>.2d, v<neon_left3>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum1>.2d, v<neon_left3>.2s, v<neon_right3>.s[0]
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum1>.2d, v<neon_left2>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum1>.2d, v<neon_left2>.2s, v<neon_right4>.s[0]
    ext v<neon_rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right4>.s[1]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product10>, x<product10>, x<neon_chunk>, lsl #56
    lsr x<product11>, x<neon_chunk>, #8
    // Convolve radix-2^29 columns 26 and 27.
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right2>.s[1]
    umull v<neon_sum1>.2d, v<neon_left4>.2s, v<neon_right2>.s[2]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum1>.2d, v<neon_left3>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum1>.2d, v<neon_left3>.2s, v<neon_right3>.s[2]
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum1>.2d, v<neon_left2>.4s, v<neon_right4>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right4>.s[1]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product11>, x<product11>, x<neon_chunk>, lsl #50
    lsr x<product12>, x<neon_chunk>, #14
    // Convolve radix-2^29 columns 28 and 29.
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right2>.s[3]
    umull v<neon_sum1>.2d, v<neon_left4>.2s, v<neon_right3>.s[0]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum1>.2d, v<neon_left3>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum1>.2d, v<neon_left3>.2s, v<neon_right4>.s[0]
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right4>.s[1]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product12>, x<product12>, x<neon_chunk>, lsl #44
    lsr x<product13>, x<neon_chunk>, #20
    // Convolve radix-2^29 columns 30 and 31.
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right3>.s[1]
    umull v<neon_sum1>.2d, v<neon_left4>.2s, v<neon_right3>.s[2]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum1>.2d, v<neon_left3>.4s, v<neon_right4>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right4>.s[1]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product13>, x<product13>, x<neon_chunk>, lsl #38
    lsr x<product14>, x<neon_chunk>, #26
    // Convolve radix-2^29 columns 32 and 33.
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right4>.s[0]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right4>.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product14>, x<product14>, x<neon_chunk>, lsl #32
    lsr x<product15>, x<neon_chunk>, #32
    // Convolve radix-2^29 columns 34 and 35.
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right4>.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    orr x<product15>, x<product15>, x<neon_even>, lsl #26
    umov x<cached0>, v0.d[0]
    adds x<product0>, x<cached0>, x<product0>
    umov x<cached0>, v0.d[1]
    adcs x<product1>, x<cached0>, x<product1>
    umov x<cached0>, v1.d[0]
    adcs x<product2>, x<cached0>, x<product2>
    umov x<cached0>, v1.d[1]
    adcs x<product3>, x<cached0>, x<product3>
    umov x<cached0>, v2.d[0]
    adcs x<product4>, x<cached0>, x<product4>
    umov x<cached0>, v2.d[1]
    adcs x<product5>, x<cached0>, x<product5>
    umov x<cached0>, v3.d[0]
    adcs x<product6>, x<cached0>, x<product6>
    umov x<cached0>, v3.d[1]
    adcs x<product7>, x<cached0>, x<product7>
    umov x<cached0>, v4.d[0]
    adcs x<product8>, x<cached0>, x<product8>
    umov x<cached0>, v4.d[1]
    adcs x<product9>, x<cached0>, x<product9>
    umov x<cached0>, v5.d[0]
    adcs x<product10>, x<cached0>, x<product10>
    umov x<cached0>, v5.d[1]
    adcs x<product11>, x<cached0>, x<product11>
    umov x<cached0>, v6.d[0]
    adcs x<product12>, x<cached0>, x<product12>
    umov x<cached0>, v6.d[1]
    adcs x<product13>, x<cached0>, x<product13>
    umov x<cached0>, v7.d[0]
    adcs x<product14>, x<cached0>, x<product14>
    umov x<cached0>, v7.d[1]
    adc x<product15>, x<cached0>, x<product15>
    mov x<modulus_top_plus_one>, #0x1b0000000000000

    // W = 2^64, R = W^8 and p = 121597189939003392*W^7 - 1.
    // m = ((T mod R)*(1+121597189939003392*W^7)) mod R. The carry from its top word is e.
    mul x<partial_mont>, x<product0>, x<modulus_top_plus_one>
    adds x<product7>, x<product7>, x<partial_mont>
    // U = (T + m*p)/R = (T >> 512) + floor(121597189939003392*m/W) + e.
    mul x<partial_mont>, x<product1>, x<modulus_top_plus_one>
    adcs x<product8>, x<product8>, x<partial_mont>
    mul x<partial_mont>, x<product2>, x<modulus_top_plus_one>
    adcs x<product9>, x<product9>, x<partial_mont>
    mul x<partial_mont>, x<product3>, x<modulus_top_plus_one>
    adcs x<product10>, x<product10>, x<partial_mont>
    mul x<partial_mont>, x<product4>, x<modulus_top_plus_one>
    adcs x<product11>, x<product11>, x<partial_mont>
    mul x<partial_mont>, x<product5>, x<modulus_top_plus_one>
    adcs x<product12>, x<product12>, x<partial_mont>
    mul x<partial_mont>, x<product6>, x<modulus_top_plus_one>
    adcs x<product13>, x<product13>, x<partial_mont>
    mul x<partial_mont>, x<product7>, x<modulus_top_plus_one>
    adcs x<product14>, x<product14>, x<partial_mont>
    adc x<product15>, x<product15>, xzr
    // Add the upper halves.
    umulh x<partial_mont>, x<product0>, x<modulus_top_plus_one>
    adds x<product8>, x<product8>, x<partial_mont>
    umulh x<partial_mont>, x<product1>, x<modulus_top_plus_one>
    adcs x<product9>, x<product9>, x<partial_mont>
    umulh x<partial_mont>, x<product2>, x<modulus_top_plus_one>
    adcs x<product10>, x<product10>, x<partial_mont>
    umulh x<partial_mont>, x<product3>, x<modulus_top_plus_one>
    adcs x<product11>, x<product11>, x<partial_mont>
    umulh x<partial_mont>, x<product4>, x<modulus_top_plus_one>
    adcs x<product12>, x<product12>, x<partial_mont>
    umulh x<partial_mont>, x<product5>, x<modulus_top_plus_one>
    adcs x<product13>, x<product13>, x<partial_mont>
    umulh x<partial_mont>, x<product6>, x<modulus_top_plus_one>
    adcs x<product14>, x<product14>, x<partial_mont>
    umulh x<partial_mont>, x<product7>, x<modulus_top_plus_one>
    adc x<product15>, x<product15>, x<partial_mont>
    fmov d8, x<product8>
    ins v8.d[1], x<product9>
    fmov d9, x<product10>
    ins v9.d[1], x<product11>
    fmov d10, x<product12>
    ins v10.d[1], x<product13>
    fmov d11, x<product14>
    ins v11.d[1], x<product15>
slothy_zone1_end:

slothy_zone2_begin:
    // E = a0*(b1-b0+2p). The imaginary dividend is C+E.
    ldp x<operand0>, x<operand1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<operand2>, x<operand3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<operand4>, x<operand5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<operand6>, x<operand7>, [x1, #48] // @slothy:reads=[field_buffers]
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
    ubfx x<digit_digit12>, x<operand5>, #28, #29
    extr x<digit_digit13>, x<operand6>, x<operand5>, #57
    and x<digit_digit13>, x<digit_digit13>, #0x1fffffff
    ubfx x<digit_digit14>, x<operand6>, #22, #29
    extr x<digit_digit15>, x<operand7>, x<operand6>, #51
    and x<digit_digit15>, x<digit_digit15>, #0x1fffffff
    ubfx x<digit_digit16>, x<operand7>, #16, #29
    ubfx x<digit_digit17>, x<operand7>, #45, #14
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
    orr x<pack_pair>, x<digit_digit12>, x<digit_digit13>, lsl #32
    fmov d<neon_left3>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit14>, x<digit_digit15>, lsl #32
    ins v<neon_left3>.d[1], x<pack_pair>
    orr x<pack_pair>, x<digit_digit16>, x<digit_digit17>, lsl #32
    fmov d<neon_left4>, x<pack_pair>
    mov x<pad_zero>, #0
    ins v<neon_left4>.d[1], x<pad_zero>
    ldp x<factor0>, x<factor1>, [x2, #64] // @slothy:reads=[field_buffers]
    ldp x<factor2>, x<factor3>, [x2, #80] // @slothy:reads=[field_buffers]
    ldp x<factor4>, x<factor5>, [x2, #96] // @slothy:reads=[field_buffers]
    ldp x<factor6>, x<factor7>, [x2, #112] // @slothy:reads=[field_buffers]
    ldp x<other0>, x<other1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<other2>, x<other3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<other4>, x<other5>, [x2, #32] // @slothy:reads=[field_buffers]
    ldp x<other6>, x<other7>, [x2, #48] // @slothy:reads=[field_buffers]
    mov x<lift_top>, #0x360000000000000
    subs x<factor0>, x<factor0>, #2
    sbcs x<factor1>, x<factor1>, xzr
    sbcs x<factor2>, x<factor2>, xzr
    sbcs x<factor3>, x<factor3>, xzr
    sbcs x<factor4>, x<factor4>, xzr
    sbcs x<factor5>, x<factor5>, xzr
    sbcs x<factor6>, x<factor6>, xzr
    sbc x<factor7>, x<factor7>, xzr
    add x<factor7>, x<factor7>, x<lift_top>
    subs x<factor0>, x<factor0>, x<other0>
    sbcs x<factor1>, x<factor1>, x<other1>
    sbcs x<factor2>, x<factor2>, x<other2>
    sbcs x<factor3>, x<factor3>, x<other3>
    sbcs x<factor4>, x<factor4>, x<other4>
    sbcs x<factor5>, x<factor5>, x<other5>
    sbcs x<factor6>, x<factor6>, x<other6>
    sbc x<factor7>, x<factor7>, x<other7>
    ubfx x<digit_digit0>, x<factor0>, #0, #29
    ubfx x<digit_digit1>, x<factor0>, #29, #29
    extr x<digit_digit2>, x<factor1>, x<factor0>, #58
    and x<digit_digit2>, x<digit_digit2>, #0x1fffffff
    ubfx x<digit_digit3>, x<factor1>, #23, #29
    extr x<digit_digit4>, x<factor2>, x<factor1>, #52
    and x<digit_digit4>, x<digit_digit4>, #0x1fffffff
    ubfx x<digit_digit5>, x<factor2>, #17, #29
    extr x<digit_digit6>, x<factor3>, x<factor2>, #46
    and x<digit_digit6>, x<digit_digit6>, #0x1fffffff
    ubfx x<digit_digit7>, x<factor3>, #11, #29
    extr x<digit_digit8>, x<factor4>, x<factor3>, #40
    and x<digit_digit8>, x<digit_digit8>, #0x1fffffff
    ubfx x<digit_digit9>, x<factor4>, #5, #29
    ubfx x<digit_digit10>, x<factor4>, #34, #29
    extr x<digit_digit11>, x<factor5>, x<factor4>, #63
    and x<digit_digit11>, x<digit_digit11>, #0x1fffffff
    ubfx x<digit_digit12>, x<factor5>, #28, #29
    extr x<digit_digit13>, x<factor6>, x<factor5>, #57
    and x<digit_digit13>, x<digit_digit13>, #0x1fffffff
    ubfx x<digit_digit14>, x<factor6>, #22, #29
    extr x<digit_digit15>, x<factor7>, x<factor6>, #51
    and x<digit_digit15>, x<digit_digit15>, #0x1fffffff
    ubfx x<digit_digit16>, x<factor7>, #16, #29
    ubfx x<digit_digit17>, x<factor7>, #45, #14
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
    orr x<pack_pair>, x<digit_digit12>, x<digit_digit13>, lsl #32
    fmov d<neon_right3>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit14>, x<digit_digit15>, lsl #32
    ins v<neon_right3>.d[1], x<pack_pair>
    orr x<pack_pair>, x<digit_digit16>, x<digit_digit17>, lsl #32
    fmov d<neon_right4>, x<pack_pair>
    mov x<pad_zero>, #0
    ins v<neon_right4>.d[1], x<pad_zero>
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
    umull2 v<neon_sum1>.2d, v<neon_rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right1>.s[0]
    ext v<neon_rotated>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right1>.s[1]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    umull v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[2]
    ext v<neon_rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum1>.2d, v<neon_rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right1>.s[2]
    ext v<neon_rotated>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right1>.s[3]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    umull2 v<neon_sum1>.2d, v<neon_rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right1>.s[0]
    ext v<neon_rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum1>.2d, v<neon_rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right2>.s[0]
    ext v<neon_rotated>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right2>.s[1]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umull v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right0>.s[2]
    ext v<neon_rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum1>.2d, v<neon_rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right1>.s[2]
    ext v<neon_rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum1>.2d, v<neon_rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right2>.s[2]
    ext v<neon_rotated>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right2>.s[3]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    umull v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right0>.s[0]
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umull2 v<neon_sum1>.2d, v<neon_rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[0]
    ext v<neon_rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum1>.2d, v<neon_rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right2>.s[0]
    ext v<neon_rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum1>.2d, v<neon_rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right3>.s[0]
    ext v<neon_rotated>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right3>.s[1]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    umull2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right0>.s[0]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umull v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right0>.s[2]
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum1>.2d, v<neon_rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[2]
    ext v<neon_rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum1>.2d, v<neon_rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right2>.s[2]
    ext v<neon_rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum1>.2d, v<neon_rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right3>.s[2]
    ext v<neon_rotated>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right3>.s[3]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right0>.s[0]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umull2 v<neon_sum1>.2d, v<neon_rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right1>.s[0]
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum1>.2d, v<neon_rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right2>.s[0]
    ext v<neon_rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum1>.2d, v<neon_rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right3>.s[0]
    ext v<neon_rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum1>.2d, v<neon_rotated>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right4>.s[0]
    ext v<neon_rotated>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    umlal v<neon_sum1>.2d, v<neon_rotated>.2s, v<neon_right4>.s[1]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right0>.s[1]
    umull v<neon_sum1>.2d, v<neon_left4>.2s, v<neon_right0>.s[2]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum1>.2d, v<neon_left3>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum1>.2d, v<neon_left3>.2s, v<neon_right1>.s[2]
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum1>.2d, v<neon_left2>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum1>.2d, v<neon_left2>.2s, v<neon_right2>.s[2]
    ext v<neon_rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum1>.2d, v<neon_left1>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum1>.2d, v<neon_left1>.2s, v<neon_right3>.s[2]
    ext v<neon_rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum1>.2d, v<neon_left0>.4s, v<neon_right4>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right4>.s[1]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right0>.s[3]
    umull v<neon_sum1>.2d, v<neon_left4>.2s, v<neon_right1>.s[0]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum1>.2d, v<neon_left3>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum1>.2d, v<neon_left3>.2s, v<neon_right2>.s[0]
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum1>.2d, v<neon_left2>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum1>.2d, v<neon_left2>.2s, v<neon_right3>.s[0]
    ext v<neon_rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum1>.2d, v<neon_left1>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum1>.2d, v<neon_left1>.2s, v<neon_right4>.s[0]
    ext v<neon_rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right4>.s[1]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product9>, x<product9>, x<neon_chunk>, lsl #4
    // Convolve radix-2^29 columns 22 and 23.
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right1>.s[1]
    umull v<neon_sum1>.2d, v<neon_left4>.2s, v<neon_right1>.s[2]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum1>.2d, v<neon_left3>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum1>.2d, v<neon_left3>.2s, v<neon_right2>.s[2]
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum1>.2d, v<neon_left2>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum1>.2d, v<neon_left2>.2s, v<neon_right3>.s[2]
    ext v<neon_rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum1>.2d, v<neon_left1>.4s, v<neon_right4>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right4>.s[1]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product9>, x<product9>, x<neon_chunk>, lsl #62
    lsr x<product10>, x<neon_chunk>, #2
    // Convolve radix-2^29 columns 24 and 25.
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right1>.s[3]
    umull v<neon_sum1>.2d, v<neon_left4>.2s, v<neon_right2>.s[0]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum1>.2d, v<neon_left3>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum1>.2d, v<neon_left3>.2s, v<neon_right3>.s[0]
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum1>.2d, v<neon_left2>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum1>.2d, v<neon_left2>.2s, v<neon_right4>.s[0]
    ext v<neon_rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right4>.s[1]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product10>, x<product10>, x<neon_chunk>, lsl #56
    lsr x<product11>, x<neon_chunk>, #8
    // Convolve radix-2^29 columns 26 and 27.
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right2>.s[1]
    umull v<neon_sum1>.2d, v<neon_left4>.2s, v<neon_right2>.s[2]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum1>.2d, v<neon_left3>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum1>.2d, v<neon_left3>.2s, v<neon_right3>.s[2]
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum1>.2d, v<neon_left2>.4s, v<neon_right4>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right4>.s[1]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product11>, x<product11>, x<neon_chunk>, lsl #50
    lsr x<product12>, x<neon_chunk>, #14
    // Convolve radix-2^29 columns 28 and 29.
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right2>.s[3]
    umull v<neon_sum1>.2d, v<neon_left4>.2s, v<neon_right3>.s[0]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum1>.2d, v<neon_left3>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum1>.2d, v<neon_left3>.2s, v<neon_right4>.s[0]
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right4>.s[1]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product12>, x<product12>, x<neon_chunk>, lsl #44
    lsr x<product13>, x<neon_chunk>, #20
    // Convolve radix-2^29 columns 30 and 31.
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right3>.s[1]
    umull v<neon_sum1>.2d, v<neon_left4>.2s, v<neon_right3>.s[2]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum1>.2d, v<neon_left3>.4s, v<neon_right4>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right4>.s[1]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product13>, x<product13>, x<neon_chunk>, lsl #38
    lsr x<product14>, x<neon_chunk>, #26
    // Convolve radix-2^29 columns 32 and 33.
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right4>.s[0]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right4>.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product14>, x<product14>, x<neon_chunk>, lsl #32
    lsr x<product15>, x<neon_chunk>, #32
    // Convolve radix-2^29 columns 34 and 35.
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right4>.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    orr x<product15>, x<product15>, x<neon_even>, lsl #26
    umov x<cached0>, v0.d[0]
    adds x<product0>, x<cached0>, x<product0>
    umov x<cached0>, v0.d[1]
    adcs x<product1>, x<cached0>, x<product1>
    umov x<cached0>, v1.d[0]
    adcs x<product2>, x<cached0>, x<product2>
    umov x<cached0>, v1.d[1]
    adcs x<product3>, x<cached0>, x<product3>
    umov x<cached0>, v2.d[0]
    adcs x<product4>, x<cached0>, x<product4>
    umov x<cached0>, v2.d[1]
    adcs x<product5>, x<cached0>, x<product5>
    umov x<cached0>, v3.d[0]
    adcs x<product6>, x<cached0>, x<product6>
    umov x<cached0>, v3.d[1]
    adcs x<product7>, x<cached0>, x<product7>
    umov x<cached0>, v4.d[0]
    adcs x<product8>, x<cached0>, x<product8>
    umov x<cached0>, v4.d[1]
    adcs x<product9>, x<cached0>, x<product9>
    umov x<cached0>, v5.d[0]
    adcs x<product10>, x<cached0>, x<product10>
    umov x<cached0>, v5.d[1]
    adcs x<product11>, x<cached0>, x<product11>
    umov x<cached0>, v6.d[0]
    adcs x<product12>, x<cached0>, x<product12>
    umov x<cached0>, v6.d[1]
    adcs x<product13>, x<cached0>, x<product13>
    umov x<cached0>, v7.d[0]
    adcs x<product14>, x<cached0>, x<product14>
    umov x<cached0>, v7.d[1]
    adc x<product15>, x<cached0>, x<product15>
    mov x<modulus_top_plus_one>, #0x1b0000000000000

    // W = 2^64, R = W^8 and p = 121597189939003392*W^7 - 1.
    // m = ((T mod R)*(1+121597189939003392*W^7)) mod R. The carry from its top word is e.
    mul x<partial_mont>, x<product0>, x<modulus_top_plus_one>
    adds x<product7>, x<product7>, x<partial_mont>
    // U = (T + m*p)/R = (T >> 512) + floor(121597189939003392*m/W) + e.
    mul x<partial_mont>, x<product1>, x<modulus_top_plus_one>
    adcs x<product8>, x<product8>, x<partial_mont>
    mul x<partial_mont>, x<product2>, x<modulus_top_plus_one>
    adcs x<product9>, x<product9>, x<partial_mont>
    mul x<partial_mont>, x<product3>, x<modulus_top_plus_one>
    adcs x<product10>, x<product10>, x<partial_mont>
    mul x<partial_mont>, x<product4>, x<modulus_top_plus_one>
    adcs x<product11>, x<product11>, x<partial_mont>
    mul x<partial_mont>, x<product5>, x<modulus_top_plus_one>
    adcs x<product12>, x<product12>, x<partial_mont>
    mul x<partial_mont>, x<product6>, x<modulus_top_plus_one>
    adcs x<product13>, x<product13>, x<partial_mont>
    mul x<partial_mont>, x<product7>, x<modulus_top_plus_one>
    adcs x<product14>, x<product14>, x<partial_mont>
    adc x<product15>, x<product15>, xzr
    // Add the upper halves.
    umulh x<partial_mont>, x<product0>, x<modulus_top_plus_one>
    adds x<product8>, x<product8>, x<partial_mont>
    umulh x<partial_mont>, x<product1>, x<modulus_top_plus_one>
    adcs x<product9>, x<product9>, x<partial_mont>
    umulh x<partial_mont>, x<product2>, x<modulus_top_plus_one>
    adcs x<product10>, x<product10>, x<partial_mont>
    umulh x<partial_mont>, x<product3>, x<modulus_top_plus_one>
    adcs x<product11>, x<product11>, x<partial_mont>
    umulh x<partial_mont>, x<product4>, x<modulus_top_plus_one>
    adcs x<product12>, x<product12>, x<partial_mont>
    umulh x<partial_mont>, x<product5>, x<modulus_top_plus_one>
    adcs x<product13>, x<product13>, x<partial_mont>
    umulh x<partial_mont>, x<product6>, x<modulus_top_plus_one>
    adcs x<product14>, x<product14>, x<partial_mont>
    umulh x<partial_mont>, x<product7>, x<modulus_top_plus_one>
    adc x<product15>, x<product15>, x<partial_mont>
    str q8, [x0, #0] // @slothy:writes=[field_buffers]
    str q9, [x0, #16] // @slothy:writes=[field_buffers]
    str q10, [x0, #32] // @slothy:writes=[field_buffers]
    str q11, [x0, #48] // @slothy:writes=[field_buffers]
    stp x<product8>, x<product9>, [x0, #64] // @slothy:writes=[field_buffers]
    stp x<product10>, x<product11>, [x0, #80] // @slothy:writes=[field_buffers]
    stp x<product12>, x<product13>, [x0, #96] // @slothy:writes=[field_buffers]
    stp x<product14>, x<product15>, [x0, #112] // @slothy:writes=[field_buffers]
slothy_zone2_end:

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
.size fe27t2p500m1_xp2a1_montmul_ulazy2p_ulazy2p, .-fe27t2p500m1_xp2a1_montmul_ulazy2p_ulazy2p
.section .note.GNU-stack,"",%progbits
