// @id: gf_fp_27t2p500m1_modmadd__0
// @tags: fp, neon, radix29, fold, fmov-pack
// @parent: 
// @note: Add a canonical residue to the wide product before reduction.

// x0 = out. x1 = a, x2 = b, x3 = c. Field elements are canonical 8-word residues.
.text
.p2align 6
.global fe27t2p500m1_madd
.type fe27t2p500m1_madd, %function
fe27t2p500m1_madd:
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
    ubfx x<digit_digit17>, x<operand7>, #45, #12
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
    ubfx x<digit_digit17>, x<operand7>, #45, #12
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
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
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
    umull v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right0>.s[0]
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right0>.s[1]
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
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right3>.s[0]
    ext v<neon_rotated>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right3>.s[1]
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
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right0>.s[2]
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right0>.s[3]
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
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right3>.s[2]
    ext v<neon_rotated>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right3>.s[3]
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
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right1>.s[0]
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right2>.s[0]
    ext v<neon_rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right3>.s[0]
    ext v<neon_rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right4>.s[0]
    ext v<neon_rotated>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right4>.s[1]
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
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right0>.s[2]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right1>.s[2]
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right2>.s[2]
    ext v<neon_rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right3>.s[2]
    ext v<neon_rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right4>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right4>.s[1]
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
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right1>.s[0]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right2>.s[0]
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right3>.s[0]
    ext v<neon_rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right4>.s[0]
    ext v<neon_rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right4>.s[1]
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
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right1>.s[2]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right2>.s[2]
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right3>.s[2]
    ext v<neon_rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right4>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right4>.s[1]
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
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right2>.s[0]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right3>.s[0]
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right4>.s[0]
    ext v<neon_rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right4>.s[1]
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
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right2>.s[2]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right3>.s[2]
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right4>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right4>.s[1]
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
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right3>.s[0]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right4>.s[0]
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right4>.s[1]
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
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right3>.s[2]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right4>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right4>.s[1]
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
    // Add the original third operand before the first output write.
    ldr x<addend>, [x3, #0] // @slothy:reads=[field_buffers]
    adds x<product0>, x<product0>, x<addend>
    ldr x<addend>, [x3, #8] // @slothy:reads=[field_buffers]
    adcs x<product1>, x<product1>, x<addend>
    ldr x<addend>, [x3, #16] // @slothy:reads=[field_buffers]
    adcs x<product2>, x<product2>, x<addend>
    ldr x<addend>, [x3, #24] // @slothy:reads=[field_buffers]
    adcs x<product3>, x<product3>, x<addend>
    ldr x<addend>, [x3, #32] // @slothy:reads=[field_buffers]
    adcs x<product4>, x<product4>, x<addend>
    ldr x<addend>, [x3, #40] // @slothy:reads=[field_buffers]
    adcs x<product5>, x<product5>, x<addend>
    ldr x<addend>, [x3, #48] // @slothy:reads=[field_buffers]
    adcs x<product6>, x<product6>, x<addend>
    ldr x<addend>, [x3, #56] // @slothy:reads=[field_buffers]
    adcs x<product7>, x<product7>, x<addend>
    adcs x<product8>, x<product8>, xzr
    adcs x<product9>, x<product9>, xzr
    adcs x<product10>, x<product10>, xzr
    adcs x<product11>, x<product11>, xzr
    adcs x<product12>, x<product12>, xzr
    adcs x<product13>, x<product13>, xzr
    adcs x<product14>, x<product14>, xzr
    adc x<product15>, x<product15>, xzr

    // Cache the high words before the radix-2^54 long division.
    fmov d<fold_high0>, x<product7>
    ins v<fold_high0>.d[1], x<product8>
    fmov d<fold_high1>, x<product9>
    ins v<fold_high1>.d[1], x<product10>
    fmov d<fold_high2>, x<product11>
    ins v<fold_high2>.d[1], x<product12>
    fmov d<fold_high3>, x<product13>
    ins v<fold_high3>.d[1], x<product14>
    dup v<fold_high4>.2d, x<product15>
    mov x<fold_reciprocal>, #0xb426
    movk x<fold_reciprocal>, #0xd097, lsl #16
    movk x<fold_reciprocal>, #0x425e, lsl #32
    movk x<fold_reciprocal>, #0x97b, lsl #48
    mov x<fold_divisor>, #27
    mov x<fold_rem>, #0
    umov x<fold_word>, v<fold_high4>.d[0]
    ubfx x<fold_digit>, x<fold_word>, #26, #24
    orr x<fold_digit>, x<fold_digit>, x<fold_rem>, lsl #54
    umulh x<fold_quotient>, x<fold_digit>, x<fold_reciprocal>
    msub x<fold_rem>, x<fold_quotient>, x<fold_divisor>, x<fold_digit>
    fmov d<fold_q4>, x<fold_quotient>
    umov x<fold_word>, v<fold_high3>.d[1]
    umov x<fold_next>, v<fold_high4>.d[0]
    extr x<fold_digit>, x<fold_next>, x<fold_word>, #36
    and x<fold_digit>, x<fold_digit>, #0x3fffffffffffff
    orr x<fold_digit>, x<fold_digit>, x<fold_rem>, lsl #54
    umulh x<fold_quotient>, x<fold_digit>, x<fold_reciprocal>
    msub x<fold_rem>, x<fold_quotient>, x<fold_divisor>, x<fold_digit>
    ins v<fold_q4>.d[1], x<fold_quotient>
    umov x<fold_word>, v<fold_high3>.d[0]
    umov x<fold_next>, v<fold_high3>.d[1]
    extr x<fold_digit>, x<fold_next>, x<fold_word>, #46
    and x<fold_digit>, x<fold_digit>, #0x3fffffffffffff
    orr x<fold_digit>, x<fold_digit>, x<fold_rem>, lsl #54
    umulh x<fold_quotient>, x<fold_digit>, x<fold_reciprocal>
    msub x<fold_rem>, x<fold_quotient>, x<fold_divisor>, x<fold_digit>
    fmov d<fold_q3>, x<fold_quotient>
    umov x<fold_word>, v<fold_high2>.d[1]
    umov x<fold_next>, v<fold_high3>.d[0]
    extr x<fold_digit>, x<fold_next>, x<fold_word>, #56
    and x<fold_digit>, x<fold_digit>, #0x3fffffffffffff
    orr x<fold_digit>, x<fold_digit>, x<fold_rem>, lsl #54
    umulh x<fold_quotient>, x<fold_digit>, x<fold_reciprocal>
    msub x<fold_rem>, x<fold_quotient>, x<fold_divisor>, x<fold_digit>
    ins v<fold_q3>.d[1], x<fold_quotient>
    umov x<fold_word>, v<fold_high2>.d[1]
    ubfx x<fold_digit>, x<fold_word>, #2, #54
    orr x<fold_digit>, x<fold_digit>, x<fold_rem>, lsl #54
    umulh x<fold_quotient>, x<fold_digit>, x<fold_reciprocal>
    msub x<fold_rem>, x<fold_quotient>, x<fold_divisor>, x<fold_digit>
    fmov d<fold_q2>, x<fold_quotient>
    umov x<fold_word>, v<fold_high2>.d[0]
    umov x<fold_next>, v<fold_high2>.d[1]
    extr x<fold_digit>, x<fold_next>, x<fold_word>, #12
    and x<fold_digit>, x<fold_digit>, #0x3fffffffffffff
    orr x<fold_digit>, x<fold_digit>, x<fold_rem>, lsl #54
    umulh x<fold_quotient>, x<fold_digit>, x<fold_reciprocal>
    msub x<fold_rem>, x<fold_quotient>, x<fold_divisor>, x<fold_digit>
    ins v<fold_q2>.d[1], x<fold_quotient>
    umov x<fold_word>, v<fold_high1>.d[1]
    umov x<fold_next>, v<fold_high2>.d[0]
    extr x<fold_digit>, x<fold_next>, x<fold_word>, #22
    and x<fold_digit>, x<fold_digit>, #0x3fffffffffffff
    orr x<fold_digit>, x<fold_digit>, x<fold_rem>, lsl #54
    umulh x<fold_quotient>, x<fold_digit>, x<fold_reciprocal>
    msub x<fold_rem>, x<fold_quotient>, x<fold_divisor>, x<fold_digit>
    fmov d<fold_q1>, x<fold_quotient>
    umov x<fold_word>, v<fold_high1>.d[0]
    umov x<fold_next>, v<fold_high1>.d[1]
    extr x<fold_digit>, x<fold_next>, x<fold_word>, #32
    and x<fold_digit>, x<fold_digit>, #0x3fffffffffffff
    orr x<fold_digit>, x<fold_digit>, x<fold_rem>, lsl #54
    umulh x<fold_quotient>, x<fold_digit>, x<fold_reciprocal>
    msub x<fold_rem>, x<fold_quotient>, x<fold_divisor>, x<fold_digit>
    ins v<fold_q1>.d[1], x<fold_quotient>
    umov x<fold_word>, v<fold_high0>.d[1]
    umov x<fold_next>, v<fold_high1>.d[0]
    extr x<fold_digit>, x<fold_next>, x<fold_word>, #42
    and x<fold_digit>, x<fold_digit>, #0x3fffffffffffff
    orr x<fold_digit>, x<fold_digit>, x<fold_rem>, lsl #54
    umulh x<fold_quotient>, x<fold_digit>, x<fold_reciprocal>
    msub x<fold_rem>, x<fold_quotient>, x<fold_divisor>, x<fold_digit>
    fmov d<fold_q0>, x<fold_quotient>
    umov x<fold_word>, v<fold_high0>.d[0]
    umov x<fold_next>, v<fold_high0>.d[1]
    extr x<fold_digit>, x<fold_next>, x<fold_word>, #52
    and x<fold_digit>, x<fold_digit>, #0x3fffffffffffff
    orr x<fold_digit>, x<fold_digit>, x<fold_rem>, lsl #54
    umulh x<fold_quotient>, x<fold_digit>, x<fold_reciprocal>
    msub x<fold_rem>, x<fold_quotient>, x<fold_divisor>, x<fold_digit>
    ins v<fold_q0>.d[1], x<fold_quotient>

    // T = L + 2^k H. If H = cQ + r, then T is L + 2^k r + Q modulo p.
    and x<product7>, x<product7>, #0xfffffffffffff
    orr x<product7>, x<product7>, x<fold_rem>, lsl #52
    umov x<fold_quotient_word>, v<fold_q0>.d[1]
    umov x<fold_fragment>, v<fold_q0>.d[0]
    orr x<fold_quotient_word>, x<fold_quotient_word>, x<fold_fragment>, lsl #54
    adds x<product0>, x<product0>, x<fold_quotient_word>
    umov x<fold_quotient_word>, v<fold_q0>.d[0]
    lsr x<fold_quotient_word>, x<fold_quotient_word>, #10
    umov x<fold_fragment>, v<fold_q1>.d[1]
    orr x<fold_quotient_word>, x<fold_quotient_word>, x<fold_fragment>, lsl #44
    adcs x<product1>, x<product1>, x<fold_quotient_word>
    umov x<fold_quotient_word>, v<fold_q1>.d[1]
    lsr x<fold_quotient_word>, x<fold_quotient_word>, #20
    umov x<fold_fragment>, v<fold_q1>.d[0]
    orr x<fold_quotient_word>, x<fold_quotient_word>, x<fold_fragment>, lsl #34
    adcs x<product2>, x<product2>, x<fold_quotient_word>
    umov x<fold_quotient_word>, v<fold_q1>.d[0]
    lsr x<fold_quotient_word>, x<fold_quotient_word>, #30
    umov x<fold_fragment>, v<fold_q2>.d[1]
    orr x<fold_quotient_word>, x<fold_quotient_word>, x<fold_fragment>, lsl #24
    adcs x<product3>, x<product3>, x<fold_quotient_word>
    umov x<fold_quotient_word>, v<fold_q2>.d[1]
    lsr x<fold_quotient_word>, x<fold_quotient_word>, #40
    umov x<fold_fragment>, v<fold_q2>.d[0]
    orr x<fold_quotient_word>, x<fold_quotient_word>, x<fold_fragment>, lsl #14
    adcs x<product4>, x<product4>, x<fold_quotient_word>
    umov x<fold_quotient_word>, v<fold_q2>.d[0]
    lsr x<fold_quotient_word>, x<fold_quotient_word>, #50
    umov x<fold_fragment>, v<fold_q3>.d[1]
    orr x<fold_quotient_word>, x<fold_quotient_word>, x<fold_fragment>, lsl #4
    umov x<fold_fragment>, v<fold_q3>.d[0]
    orr x<fold_quotient_word>, x<fold_quotient_word>, x<fold_fragment>, lsl #58
    adcs x<product5>, x<product5>, x<fold_quotient_word>
    umov x<fold_quotient_word>, v<fold_q3>.d[0]
    lsr x<fold_quotient_word>, x<fold_quotient_word>, #6
    umov x<fold_fragment>, v<fold_q4>.d[1]
    orr x<fold_quotient_word>, x<fold_quotient_word>, x<fold_fragment>, lsl #48
    adcs x<product6>, x<product6>, x<fold_quotient_word>
    umov x<fold_quotient_word>, v<fold_q4>.d[1]
    lsr x<fold_quotient_word>, x<fold_quotient_word>, #16
    umov x<fold_fragment>, v<fold_q4>.d[0]
    orr x<fold_quotient_word>, x<fold_quotient_word>, x<fold_fragment>, lsl #38
    adc x<product7>, x<product7>, x<fold_quotient_word>
    mov x<fold_modulus_top>, #0x1b0000000000000
    adds x<product0>, x<product0>, #1
    adcs x<product1>, x<product1>, xzr
    adcs x<product2>, x<product2>, xzr
    adcs x<product3>, x<product3>, xzr
    adcs x<product4>, x<product4>, xzr
    adcs x<product5>, x<product5>, xzr
    adcs x<product6>, x<product6>, xzr
    adc x<product7>, x<product7>, xzr

    // If S >= 121597189939003392*2^448, subtract 121597189939003392*2^448. Otherwise restore X = S-1.
    cmp x<product7>, x<fold_modulus_top>
    csel x<top_correction>, x<fold_modulus_top>, xzr, cs
    sbcs x<product0>, x<product0>, xzr
    sbcs x<product1>, x<product1>, xzr
    sbcs x<product2>, x<product2>, xzr
    sbcs x<product3>, x<product3>, xzr
    sbcs x<product4>, x<product4>, xzr
    sbcs x<product5>, x<product5>, xzr
    sbcs x<product6>, x<product6>, xzr
    sbc x<product7>, x<product7>, xzr
    sub x<product7>, x<product7>, x<top_correction>
    stp x<product0>, x<product1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<product2>, x<product3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<product4>, x<product5>, [x0, #32] // @slothy:writes=[field_buffers]
    stp x<product6>, x<product7>, [x0, #48] // @slothy:writes=[field_buffers]
slothy_zone0_end:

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
.size fe27t2p500m1_madd, .-fe27t2p500m1_madd
.section .note.GNU-stack,"",%progbits
