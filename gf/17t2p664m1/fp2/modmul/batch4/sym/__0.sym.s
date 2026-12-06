// @id: gf_fp2_4x_17t2p664m1_xp2a1_modmul__0
// @tags: fp2, gauss, neon, radix29, fold, fmov-pack
// @parent: 
// @note: Multiply four corresponding Fp2 slots.

// x0 = out. x1 = a, x2 = b. Each coefficient is a canonical 11-word residue.
.text
.p2align 6
.global fe17t2p664m1_xp2a1_mul4
.type fe17t2p664m1_xp2a1_mul4, %function
fe17t2p664m1_xp2a1_mul4:
    stp x19, x20, [sp, #-144]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
    stp d8, d9, [sp, #80]
    stp d10, d11, [sp, #96]
    stp d12, d13, [sp, #112]
    stp d14, d15, [sp, #128]
    mov x25, #4
.Lfp2_mul4_loop:
slothy_zone0_begin:
    // C = a1*(b0-b1+s*p), where s is the input bound multiplier.
    ldp x<operand0>, x<operand1>, [x1, #88] // @slothy:reads=[field_buffers]
    ldp x<operand2>, x<operand3>, [x1, #104] // @slothy:reads=[field_buffers]
    ldp x<operand4>, x<operand5>, [x1, #120] // @slothy:reads=[field_buffers]
    ldp x<operand6>, x<operand7>, [x1, #136] // @slothy:reads=[field_buffers]
    ldp x<operand8>, x<operand9>, [x1, #152] // @slothy:reads=[field_buffers]
    ldr x<operand10>, [x1, #168] // @slothy:reads=[field_buffers]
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
    extr x<digit_digit17>, x<operand8>, x<operand7>, #45
    and x<digit_digit17>, x<digit_digit17>, #0x1fffffff
    ubfx x<digit_digit18>, x<operand8>, #10, #29
    extr x<digit_digit19>, x<operand9>, x<operand8>, #39
    and x<digit_digit19>, x<digit_digit19>, #0x1fffffff
    ubfx x<digit_digit20>, x<operand9>, #4, #29
    ubfx x<digit_digit21>, x<operand9>, #33, #29
    extr x<digit_digit22>, x<operand10>, x<operand9>, #62
    and x<digit_digit22>, x<digit_digit22>, #0x1fffffff
    ubfx x<digit_digit23>, x<operand10>, #27, #3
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
    orr x<pack_pair>, x<digit_digit18>, x<digit_digit19>, lsl #32
    ins v<neon_left4>.d[1], x<pack_pair>
    orr x<pack_pair>, x<digit_digit20>, x<digit_digit21>, lsl #32
    fmov d<neon_left5>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit22>, x<digit_digit23>, lsl #32
    ins v<neon_left5>.d[1], x<pack_pair>
    ldp x<operand0>, x<operand1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<operand2>, x<operand3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<operand4>, x<operand5>, [x2, #32] // @slothy:reads=[field_buffers]
    ldp x<operand6>, x<operand7>, [x2, #48] // @slothy:reads=[field_buffers]
    ldp x<operand8>, x<operand9>, [x2, #64] // @slothy:reads=[field_buffers]
    ldr x<operand10>, [x2, #80] // @slothy:reads=[field_buffers]
    ldp x<other0>, x<other1>, [x2, #88] // @slothy:reads=[field_buffers]
    ldp x<other2>, x<other3>, [x2, #104] // @slothy:reads=[field_buffers]
    ldp x<other4>, x<other5>, [x2, #120] // @slothy:reads=[field_buffers]
    ldp x<other6>, x<other7>, [x2, #136] // @slothy:reads=[field_buffers]
    ldp x<other8>, x<other9>, [x2, #152] // @slothy:reads=[field_buffers]
    ldr x<other10>, [x2, #168] // @slothy:reads=[field_buffers]
    mov x<lift_top>, #0x11000000
    cmp x<operand10>, x<lift_top>
    sbcs x<operand0>, x<operand0>, x<other0>
    sbcs x<operand1>, x<operand1>, x<other1>
    sbcs x<operand2>, x<operand2>, x<other2>
    sbcs x<operand3>, x<operand3>, x<other3>
    sbcs x<operand4>, x<operand4>, x<other4>
    sbcs x<operand5>, x<operand5>, x<other5>
    sbcs x<operand6>, x<operand6>, x<other6>
    sbcs x<operand7>, x<operand7>, x<other7>
    sbcs x<operand8>, x<operand8>, x<other8>
    sbcs x<operand9>, x<operand9>, x<other9>
    sbc x<operand10>, x<operand10>, x<other10>
    add x<operand10>, x<operand10>, x<lift_top>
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
    extr x<digit_digit17>, x<operand8>, x<operand7>, #45
    and x<digit_digit17>, x<digit_digit17>, #0x1fffffff
    ubfx x<digit_digit18>, x<operand8>, #10, #29
    extr x<digit_digit19>, x<operand9>, x<operand8>, #39
    and x<digit_digit19>, x<digit_digit19>, #0x1fffffff
    ubfx x<digit_digit20>, x<operand9>, #4, #29
    ubfx x<digit_digit21>, x<operand9>, #33, #29
    extr x<digit_digit22>, x<operand10>, x<operand9>, #62
    and x<digit_digit22>, x<digit_digit22>, #0x1fffffff
    ubfx x<digit_digit23>, x<operand10>, #27, #3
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
    orr x<pack_pair>, x<digit_digit18>, x<digit_digit19>, lsl #32
    ins v<neon_right4>.d[1], x<pack_pair>
    orr x<pack_pair>, x<digit_digit20>, x<digit_digit21>, lsl #32
    fmov d<neon_right5>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit22>, x<digit_digit23>, lsl #32
    ins v<neon_right5>.d[1], x<pack_pair>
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
    umull2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right0>.s[0]
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right0>.s[1]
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
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right4>.s[2]
    ext v<neon_rotated>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right4>.s[3]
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
    umull v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right0>.s[0]
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right0>.s[3]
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
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right4>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right4>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right5>.s[0]
    ext v<neon_rotated>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right5>.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product9>, x<product9>, x<neon_chunk>, lsl #4
    // Convolve radix-2^29 columns 22 and 23.
    umull2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right0>.s[0]
    ext v<neon_rotated>.16b, v<neon_left5>.16b, v<neon_zero>.16b, #4
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right0>.s[2]
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right1>.s[1]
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
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right4>.s[2]
    ext v<neon_rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right4>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right5>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right5>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right5>.s[2]
    ext v<neon_rotated>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right5>.s[3]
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
    ext v<neon_rotated>.16b, v<neon_left5>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right1>.s[0]
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right1>.s[3]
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
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right4>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right4>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right5>.s[0]
    ext v<neon_rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right5>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right5>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right5>.s[3]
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
    ext v<neon_rotated>.16b, v<neon_left5>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right1>.s[2]
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right2>.s[1]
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
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right4>.s[2]
    ext v<neon_rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right4>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right5>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right5>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right5>.s[2]
    ext v<neon_rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right5>.s[3]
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
    ext v<neon_rotated>.16b, v<neon_left5>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right2>.s[0]
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right3>.s[0]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right4>.s[0]
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right4>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right4>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right4>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right5>.s[0]
    ext v<neon_rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right5>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right5>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right5>.s[3]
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
    ext v<neon_rotated>.16b, v<neon_left5>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right2>.s[2]
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right3>.s[2]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right4>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right4>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right4>.s[2]
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right4>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right5>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right5>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right5>.s[2]
    ext v<neon_rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right5>.s[3]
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
    ext v<neon_rotated>.16b, v<neon_left5>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right3>.s[0]
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right4>.s[0]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right4>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right4>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right4>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right5>.s[0]
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right5>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right5>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right5>.s[3]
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
    ext v<neon_rotated>.16b, v<neon_left5>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right3>.s[2]
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right4>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right4>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right4>.s[2]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right4>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right5>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right5>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right5>.s[2]
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right5>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product15>, x<product15>, x<neon_chunk>, lsl #26
    lsr x<product16>, x<neon_chunk>, #38
    // Convolve radix-2^29 columns 36 and 37.
    ext v<neon_rotated>.16b, v<neon_left5>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right4>.s[0]
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right4>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right4>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right4>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right5>.s[0]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right5>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right5>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right5>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product16>, x<product16>, x<neon_chunk>, lsl #20
    lsr x<product17>, x<neon_chunk>, #44
    // Convolve radix-2^29 columns 38 and 39.
    ext v<neon_rotated>.16b, v<neon_left5>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right4>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right4>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right4>.s[2]
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right4>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right5>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right5>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right5>.s[2]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right5>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product17>, x<product17>, x<neon_chunk>, lsl #14
    lsr x<product18>, x<neon_chunk>, #50
    // Convolve radix-2^29 columns 40 and 41.
    ext v<neon_rotated>.16b, v<neon_left5>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right4>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right4>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right4>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right5>.s[0]
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right5>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right5>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right5>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product18>, x<product18>, x<neon_chunk>, lsl #8
    lsr x<product19>, x<neon_chunk>, #56
    // Convolve radix-2^29 columns 42 and 43.
    ext v<neon_rotated>.16b, v<neon_left5>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right4>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right5>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right5>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right5>.s[2]
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right5>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product19>, x<product19>, x<neon_chunk>, lsl #2
    // Convolve radix-2^29 columns 44 and 45.
    ext v<neon_rotated>.16b, v<neon_left5>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right5>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right5>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right5>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product19>, x<product19>, x<neon_chunk>, lsl #60
    lsr x<product20>, x<neon_chunk>, #4
    // Convolve radix-2^29 columns 46 and 47.
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right5>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    orr x<product20>, x<product20>, x<neon_even>, lsl #54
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
    fmov d8, x<product16>
    ins v8.d[1], x<product17>
    fmov d9, x<product18>
    ins v9.d[1], x<product19>
    dup v10.2d, x<product20>
slothy_zone0_end:

slothy_zone1_begin:
    // D = (a0-a1+s*p)*b0. Reduce C+D for the real coefficient.
    ldp x<operand0>, x<operand1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<operand2>, x<operand3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<operand4>, x<operand5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<operand6>, x<operand7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<operand8>, x<operand9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldr x<operand10>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<other0>, x<other1>, [x1, #88] // @slothy:reads=[field_buffers]
    ldp x<other2>, x<other3>, [x1, #104] // @slothy:reads=[field_buffers]
    ldp x<other4>, x<other5>, [x1, #120] // @slothy:reads=[field_buffers]
    ldp x<other6>, x<other7>, [x1, #136] // @slothy:reads=[field_buffers]
    ldp x<other8>, x<other9>, [x1, #152] // @slothy:reads=[field_buffers]
    ldr x<other10>, [x1, #168] // @slothy:reads=[field_buffers]
    mov x<lift_top>, #0x11000000
    cmp x<operand10>, x<lift_top>
    sbcs x<operand0>, x<operand0>, x<other0>
    sbcs x<operand1>, x<operand1>, x<other1>
    sbcs x<operand2>, x<operand2>, x<other2>
    sbcs x<operand3>, x<operand3>, x<other3>
    sbcs x<operand4>, x<operand4>, x<other4>
    sbcs x<operand5>, x<operand5>, x<other5>
    sbcs x<operand6>, x<operand6>, x<other6>
    sbcs x<operand7>, x<operand7>, x<other7>
    sbcs x<operand8>, x<operand8>, x<other8>
    sbcs x<operand9>, x<operand9>, x<other9>
    sbc x<operand10>, x<operand10>, x<other10>
    add x<operand10>, x<operand10>, x<lift_top>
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
    extr x<digit_digit17>, x<operand8>, x<operand7>, #45
    and x<digit_digit17>, x<digit_digit17>, #0x1fffffff
    ubfx x<digit_digit18>, x<operand8>, #10, #29
    extr x<digit_digit19>, x<operand9>, x<operand8>, #39
    and x<digit_digit19>, x<digit_digit19>, #0x1fffffff
    ubfx x<digit_digit20>, x<operand9>, #4, #29
    ubfx x<digit_digit21>, x<operand9>, #33, #29
    extr x<digit_digit22>, x<operand10>, x<operand9>, #62
    and x<digit_digit22>, x<digit_digit22>, #0x1fffffff
    ubfx x<digit_digit23>, x<operand10>, #27, #3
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
    orr x<pack_pair>, x<digit_digit18>, x<digit_digit19>, lsl #32
    ins v<neon_left4>.d[1], x<pack_pair>
    orr x<pack_pair>, x<digit_digit20>, x<digit_digit21>, lsl #32
    fmov d<neon_left5>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit22>, x<digit_digit23>, lsl #32
    ins v<neon_left5>.d[1], x<pack_pair>
    ldp x<operand0>, x<operand1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<operand2>, x<operand3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<operand4>, x<operand5>, [x2, #32] // @slothy:reads=[field_buffers]
    ldp x<operand6>, x<operand7>, [x2, #48] // @slothy:reads=[field_buffers]
    ldp x<operand8>, x<operand9>, [x2, #64] // @slothy:reads=[field_buffers]
    ldr x<operand10>, [x2, #80] // @slothy:reads=[field_buffers]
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
    extr x<digit_digit17>, x<operand8>, x<operand7>, #45
    and x<digit_digit17>, x<digit_digit17>, #0x1fffffff
    ubfx x<digit_digit18>, x<operand8>, #10, #29
    extr x<digit_digit19>, x<operand9>, x<operand8>, #39
    and x<digit_digit19>, x<digit_digit19>, #0x1fffffff
    ubfx x<digit_digit20>, x<operand9>, #4, #29
    ubfx x<digit_digit21>, x<operand9>, #33, #29
    extr x<digit_digit22>, x<operand10>, x<operand9>, #62
    and x<digit_digit22>, x<digit_digit22>, #0x1fffffff
    ubfx x<digit_digit23>, x<operand10>, #27, #3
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
    orr x<pack_pair>, x<digit_digit18>, x<digit_digit19>, lsl #32
    ins v<neon_right4>.d[1], x<pack_pair>
    orr x<pack_pair>, x<digit_digit20>, x<digit_digit21>, lsl #32
    fmov d<neon_right5>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit22>, x<digit_digit23>, lsl #32
    ins v<neon_right5>.d[1], x<pack_pair>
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
    umull2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right0>.s[0]
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right0>.s[1]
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
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right4>.s[2]
    ext v<neon_rotated>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right4>.s[3]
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
    umull v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right0>.s[0]
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right0>.s[3]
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
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right4>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right4>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right5>.s[0]
    ext v<neon_rotated>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right5>.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product9>, x<product9>, x<neon_chunk>, lsl #4
    // Convolve radix-2^29 columns 22 and 23.
    umull2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right0>.s[0]
    ext v<neon_rotated>.16b, v<neon_left5>.16b, v<neon_zero>.16b, #4
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right0>.s[2]
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right1>.s[1]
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
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right4>.s[2]
    ext v<neon_rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right4>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right5>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right5>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right5>.s[2]
    ext v<neon_rotated>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right5>.s[3]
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
    ext v<neon_rotated>.16b, v<neon_left5>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right1>.s[0]
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right1>.s[3]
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
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right4>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right4>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right5>.s[0]
    ext v<neon_rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right5>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right5>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right5>.s[3]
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
    ext v<neon_rotated>.16b, v<neon_left5>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right1>.s[2]
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right2>.s[1]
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
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right4>.s[2]
    ext v<neon_rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right4>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right5>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right5>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right5>.s[2]
    ext v<neon_rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right5>.s[3]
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
    ext v<neon_rotated>.16b, v<neon_left5>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right2>.s[0]
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right3>.s[0]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right4>.s[0]
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right4>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right4>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right4>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right5>.s[0]
    ext v<neon_rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right5>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right5>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right5>.s[3]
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
    ext v<neon_rotated>.16b, v<neon_left5>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right2>.s[2]
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right3>.s[2]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right4>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right4>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right4>.s[2]
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right4>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right5>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right5>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right5>.s[2]
    ext v<neon_rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right5>.s[3]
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
    ext v<neon_rotated>.16b, v<neon_left5>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right3>.s[0]
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right4>.s[0]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right4>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right4>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right4>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right5>.s[0]
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right5>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right5>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right5>.s[3]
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
    ext v<neon_rotated>.16b, v<neon_left5>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right3>.s[2]
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right4>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right4>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right4>.s[2]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right4>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right5>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right5>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right5>.s[2]
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right5>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product15>, x<product15>, x<neon_chunk>, lsl #26
    lsr x<product16>, x<neon_chunk>, #38
    // Convolve radix-2^29 columns 36 and 37.
    ext v<neon_rotated>.16b, v<neon_left5>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right4>.s[0]
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right4>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right4>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right4>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right5>.s[0]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right5>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right5>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right5>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product16>, x<product16>, x<neon_chunk>, lsl #20
    lsr x<product17>, x<neon_chunk>, #44
    // Convolve radix-2^29 columns 38 and 39.
    ext v<neon_rotated>.16b, v<neon_left5>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right4>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right4>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right4>.s[2]
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right4>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right5>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right5>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right5>.s[2]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right5>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product17>, x<product17>, x<neon_chunk>, lsl #14
    lsr x<product18>, x<neon_chunk>, #50
    // Convolve radix-2^29 columns 40 and 41.
    ext v<neon_rotated>.16b, v<neon_left5>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right4>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right4>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right4>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right5>.s[0]
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right5>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right5>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right5>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product18>, x<product18>, x<neon_chunk>, lsl #8
    lsr x<product19>, x<neon_chunk>, #56
    // Convolve radix-2^29 columns 42 and 43.
    ext v<neon_rotated>.16b, v<neon_left5>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right4>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right5>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right5>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right5>.s[2]
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right5>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product19>, x<product19>, x<neon_chunk>, lsl #2
    // Convolve radix-2^29 columns 44 and 45.
    ext v<neon_rotated>.16b, v<neon_left5>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right5>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right5>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right5>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product19>, x<product19>, x<neon_chunk>, lsl #60
    lsr x<product20>, x<neon_chunk>, #4
    // Convolve radix-2^29 columns 46 and 47.
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right5>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    orr x<product20>, x<product20>, x<neon_even>, lsl #54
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
    adcs x<product15>, x<cached0>, x<product15>
    umov x<cached0>, v8.d[0]
    adcs x<product16>, x<cached0>, x<product16>
    umov x<cached0>, v8.d[1]
    adcs x<product17>, x<cached0>, x<product17>
    umov x<cached0>, v9.d[0]
    adcs x<product18>, x<cached0>, x<product18>
    umov x<cached0>, v9.d[1]
    adcs x<product19>, x<cached0>, x<product19>
    umov x<cached0>, v10.d[0]
    adc x<product20>, x<cached0>, x<product20>

    // Cache the high words before the radix-2^54 long division.
    fmov d<fold_high0>, x<product10>
    ins v<fold_high0>.d[1], x<product11>
    fmov d<fold_high1>, x<product12>
    ins v<fold_high1>.d[1], x<product13>
    fmov d<fold_high2>, x<product14>
    ins v<fold_high2>.d[1], x<product15>
    fmov d<fold_high3>, x<product16>
    ins v<fold_high3>.d[1], x<product17>
    fmov d<fold_high4>, x<product18>
    ins v<fold_high4>.d[1], x<product19>
    dup v<fold_high5>.2d, x<product20>
    mov x<fold_reciprocal>, #0xf10
    movk x<fold_reciprocal>, #0xf0f, lsl #16
    movk x<fold_reciprocal>, #0xf0f, lsl #32
    movk x<fold_reciprocal>, #0xf0f, lsl #48
    mov x<fold_divisor>, #17
    mov x<fold_rem>, #0
    umov x<fold_word>, v<fold_high5>.d[0]
    ubfx x<fold_digit>, x<fold_word>, #32, #26
    orr x<fold_digit>, x<fold_digit>, x<fold_rem>, lsl #54
    umulh x<fold_quotient>, x<fold_digit>, x<fold_reciprocal>
    msub x<fold_rem>, x<fold_quotient>, x<fold_divisor>, x<fold_digit>
    dup v<fold_q6>.2d, x<fold_quotient>
    umov x<fold_word>, v<fold_high4>.d[1]
    umov x<fold_next>, v<fold_high5>.d[0]
    extr x<fold_digit>, x<fold_next>, x<fold_word>, #42
    and x<fold_digit>, x<fold_digit>, #0x3fffffffffffff
    orr x<fold_digit>, x<fold_digit>, x<fold_rem>, lsl #54
    umulh x<fold_quotient>, x<fold_digit>, x<fold_reciprocal>
    msub x<fold_rem>, x<fold_quotient>, x<fold_divisor>, x<fold_digit>
    fmov d<fold_q5>, x<fold_quotient>
    umov x<fold_word>, v<fold_high4>.d[0]
    umov x<fold_next>, v<fold_high4>.d[1]
    extr x<fold_digit>, x<fold_next>, x<fold_word>, #52
    and x<fold_digit>, x<fold_digit>, #0x3fffffffffffff
    orr x<fold_digit>, x<fold_digit>, x<fold_rem>, lsl #54
    umulh x<fold_quotient>, x<fold_digit>, x<fold_reciprocal>
    msub x<fold_rem>, x<fold_quotient>, x<fold_divisor>, x<fold_digit>
    ins v<fold_q5>.d[1], x<fold_quotient>
    umov x<fold_word>, v<fold_high3>.d[1]
    umov x<fold_next>, v<fold_high4>.d[0]
    extr x<fold_digit>, x<fold_next>, x<fold_word>, #62
    and x<fold_digit>, x<fold_digit>, #0x3fffffffffffff
    orr x<fold_digit>, x<fold_digit>, x<fold_rem>, lsl #54
    umulh x<fold_quotient>, x<fold_digit>, x<fold_reciprocal>
    msub x<fold_rem>, x<fold_quotient>, x<fold_divisor>, x<fold_digit>
    fmov d<fold_q4>, x<fold_quotient>
    umov x<fold_word>, v<fold_high3>.d[1]
    ubfx x<fold_digit>, x<fold_word>, #8, #54
    orr x<fold_digit>, x<fold_digit>, x<fold_rem>, lsl #54
    umulh x<fold_quotient>, x<fold_digit>, x<fold_reciprocal>
    msub x<fold_rem>, x<fold_quotient>, x<fold_divisor>, x<fold_digit>
    ins v<fold_q4>.d[1], x<fold_quotient>
    umov x<fold_word>, v<fold_high3>.d[0]
    umov x<fold_next>, v<fold_high3>.d[1]
    extr x<fold_digit>, x<fold_next>, x<fold_word>, #18
    and x<fold_digit>, x<fold_digit>, #0x3fffffffffffff
    orr x<fold_digit>, x<fold_digit>, x<fold_rem>, lsl #54
    umulh x<fold_quotient>, x<fold_digit>, x<fold_reciprocal>
    msub x<fold_rem>, x<fold_quotient>, x<fold_divisor>, x<fold_digit>
    fmov d<fold_q3>, x<fold_quotient>
    umov x<fold_word>, v<fold_high2>.d[1]
    umov x<fold_next>, v<fold_high3>.d[0]
    extr x<fold_digit>, x<fold_next>, x<fold_word>, #28
    and x<fold_digit>, x<fold_digit>, #0x3fffffffffffff
    orr x<fold_digit>, x<fold_digit>, x<fold_rem>, lsl #54
    umulh x<fold_quotient>, x<fold_digit>, x<fold_reciprocal>
    msub x<fold_rem>, x<fold_quotient>, x<fold_divisor>, x<fold_digit>
    ins v<fold_q3>.d[1], x<fold_quotient>
    umov x<fold_word>, v<fold_high2>.d[0]
    umov x<fold_next>, v<fold_high2>.d[1]
    extr x<fold_digit>, x<fold_next>, x<fold_word>, #38
    and x<fold_digit>, x<fold_digit>, #0x3fffffffffffff
    orr x<fold_digit>, x<fold_digit>, x<fold_rem>, lsl #54
    umulh x<fold_quotient>, x<fold_digit>, x<fold_reciprocal>
    msub x<fold_rem>, x<fold_quotient>, x<fold_divisor>, x<fold_digit>
    fmov d<fold_q2>, x<fold_quotient>
    umov x<fold_word>, v<fold_high1>.d[1]
    umov x<fold_next>, v<fold_high2>.d[0]
    extr x<fold_digit>, x<fold_next>, x<fold_word>, #48
    and x<fold_digit>, x<fold_digit>, #0x3fffffffffffff
    orr x<fold_digit>, x<fold_digit>, x<fold_rem>, lsl #54
    umulh x<fold_quotient>, x<fold_digit>, x<fold_reciprocal>
    msub x<fold_rem>, x<fold_quotient>, x<fold_divisor>, x<fold_digit>
    ins v<fold_q2>.d[1], x<fold_quotient>
    umov x<fold_word>, v<fold_high1>.d[0]
    umov x<fold_next>, v<fold_high1>.d[1]
    extr x<fold_digit>, x<fold_next>, x<fold_word>, #58
    and x<fold_digit>, x<fold_digit>, #0x3fffffffffffff
    orr x<fold_digit>, x<fold_digit>, x<fold_rem>, lsl #54
    umulh x<fold_quotient>, x<fold_digit>, x<fold_reciprocal>
    msub x<fold_rem>, x<fold_quotient>, x<fold_divisor>, x<fold_digit>
    fmov d<fold_q1>, x<fold_quotient>
    umov x<fold_word>, v<fold_high1>.d[0]
    ubfx x<fold_digit>, x<fold_word>, #4, #54
    orr x<fold_digit>, x<fold_digit>, x<fold_rem>, lsl #54
    umulh x<fold_quotient>, x<fold_digit>, x<fold_reciprocal>
    msub x<fold_rem>, x<fold_quotient>, x<fold_divisor>, x<fold_digit>
    ins v<fold_q1>.d[1], x<fold_quotient>
    umov x<fold_word>, v<fold_high0>.d[1]
    umov x<fold_next>, v<fold_high1>.d[0]
    extr x<fold_digit>, x<fold_next>, x<fold_word>, #14
    and x<fold_digit>, x<fold_digit>, #0x3fffffffffffff
    orr x<fold_digit>, x<fold_digit>, x<fold_rem>, lsl #54
    umulh x<fold_quotient>, x<fold_digit>, x<fold_reciprocal>
    msub x<fold_rem>, x<fold_quotient>, x<fold_divisor>, x<fold_digit>
    fmov d<fold_q0>, x<fold_quotient>
    umov x<fold_word>, v<fold_high0>.d[0]
    umov x<fold_next>, v<fold_high0>.d[1]
    extr x<fold_digit>, x<fold_next>, x<fold_word>, #24
    and x<fold_digit>, x<fold_digit>, #0x3fffffffffffff
    orr x<fold_digit>, x<fold_digit>, x<fold_rem>, lsl #54
    umulh x<fold_quotient>, x<fold_digit>, x<fold_reciprocal>
    msub x<fold_rem>, x<fold_quotient>, x<fold_divisor>, x<fold_digit>
    ins v<fold_q0>.d[1], x<fold_quotient>

    // T = L + 2^k H. If H = cQ + r, then T is L + 2^k r + Q modulo p.
    and x<product10>, x<product10>, #0xffffff
    orr x<product10>, x<product10>, x<fold_rem>, lsl #24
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
    adcs x<product7>, x<product7>, x<fold_quotient_word>
    umov x<fold_quotient_word>, v<fold_q4>.d[0]
    lsr x<fold_quotient_word>, x<fold_quotient_word>, #26
    umov x<fold_fragment>, v<fold_q5>.d[1]
    orr x<fold_quotient_word>, x<fold_quotient_word>, x<fold_fragment>, lsl #28
    adcs x<product8>, x<product8>, x<fold_quotient_word>
    umov x<fold_quotient_word>, v<fold_q5>.d[1]
    lsr x<fold_quotient_word>, x<fold_quotient_word>, #36
    umov x<fold_fragment>, v<fold_q5>.d[0]
    orr x<fold_quotient_word>, x<fold_quotient_word>, x<fold_fragment>, lsl #18
    adcs x<product9>, x<product9>, x<fold_quotient_word>
    umov x<fold_quotient_word>, v<fold_q5>.d[0]
    lsr x<fold_quotient_word>, x<fold_quotient_word>, #46
    umov x<fold_fragment>, v<fold_q6>.d[0]
    orr x<fold_quotient_word>, x<fold_quotient_word>, x<fold_fragment>, lsl #8
    adc x<product10>, x<product10>, x<fold_quotient_word>
    mov x<fold_modulus_top>, #0x11000000
    adds x<product0>, x<product0>, #1
    adcs x<product1>, x<product1>, xzr
    adcs x<product2>, x<product2>, xzr
    adcs x<product3>, x<product3>, xzr
    adcs x<product4>, x<product4>, xzr
    adcs x<product5>, x<product5>, xzr
    adcs x<product6>, x<product6>, xzr
    adcs x<product7>, x<product7>, xzr
    adcs x<product8>, x<product8>, xzr
    adcs x<product9>, x<product9>, xzr
    adc x<product10>, x<product10>, xzr

    // If S >= 285212672*2^640, subtract 285212672*2^640. Otherwise restore X = S-1.
    cmp x<product10>, x<fold_modulus_top>
    csel x<top_correction>, x<fold_modulus_top>, xzr, cs
    sbcs x<product0>, x<product0>, xzr
    sbcs x<product1>, x<product1>, xzr
    sbcs x<product2>, x<product2>, xzr
    sbcs x<product3>, x<product3>, xzr
    sbcs x<product4>, x<product4>, xzr
    sbcs x<product5>, x<product5>, xzr
    sbcs x<product6>, x<product6>, xzr
    sbcs x<product7>, x<product7>, xzr
    sbcs x<product8>, x<product8>, xzr
    sbcs x<product9>, x<product9>, xzr
    sbc x<product10>, x<product10>, xzr
    sub x<product10>, x<product10>, x<top_correction>
    adds x<product0>, x<product0>, #1
    adcs x<product1>, x<product1>, xzr
    adcs x<product2>, x<product2>, xzr
    adcs x<product3>, x<product3>, xzr
    adcs x<product4>, x<product4>, xzr
    adcs x<product5>, x<product5>, xzr
    adcs x<product6>, x<product6>, xzr
    adcs x<product7>, x<product7>, xzr
    adcs x<product8>, x<product8>, xzr
    adcs x<product9>, x<product9>, xzr
    adc x<product10>, x<product10>, xzr

    // If S >= 285212672*2^640, subtract 285212672*2^640. Otherwise restore X = S-1.
    cmp x<product10>, x<fold_modulus_top>
    csel x<top_correction>, x<fold_modulus_top>, xzr, cs
    sbcs x<product0>, x<product0>, xzr
    sbcs x<product1>, x<product1>, xzr
    sbcs x<product2>, x<product2>, xzr
    sbcs x<product3>, x<product3>, xzr
    sbcs x<product4>, x<product4>, xzr
    sbcs x<product5>, x<product5>, xzr
    sbcs x<product6>, x<product6>, xzr
    sbcs x<product7>, x<product7>, xzr
    sbcs x<product8>, x<product8>, xzr
    sbcs x<product9>, x<product9>, xzr
    sbc x<product10>, x<product10>, xzr
    sub x<product10>, x<product10>, x<top_correction>
    adds x<product0>, x<product0>, #1
    adcs x<product1>, x<product1>, xzr
    adcs x<product2>, x<product2>, xzr
    adcs x<product3>, x<product3>, xzr
    adcs x<product4>, x<product4>, xzr
    adcs x<product5>, x<product5>, xzr
    adcs x<product6>, x<product6>, xzr
    adcs x<product7>, x<product7>, xzr
    adcs x<product8>, x<product8>, xzr
    adcs x<product9>, x<product9>, xzr
    adc x<product10>, x<product10>, xzr

    // If S >= 285212672*2^640, subtract 285212672*2^640. Otherwise restore X = S-1.
    cmp x<product10>, x<fold_modulus_top>
    csel x<top_correction>, x<fold_modulus_top>, xzr, cs
    sbcs x<product0>, x<product0>, xzr
    sbcs x<product1>, x<product1>, xzr
    sbcs x<product2>, x<product2>, xzr
    sbcs x<product3>, x<product3>, xzr
    sbcs x<product4>, x<product4>, xzr
    sbcs x<product5>, x<product5>, xzr
    sbcs x<product6>, x<product6>, xzr
    sbcs x<product7>, x<product7>, xzr
    sbcs x<product8>, x<product8>, xzr
    sbcs x<product9>, x<product9>, xzr
    sbc x<product10>, x<product10>, xzr
    sub x<product10>, x<product10>, x<top_correction>
    fmov d11, x<product0>
    ins v11.d[1], x<product1>
    fmov d12, x<product2>
    ins v12.d[1], x<product3>
    fmov d13, x<product4>
    ins v13.d[1], x<product5>
    fmov d14, x<product6>
    ins v14.d[1], x<product7>
    fmov d15, x<product8>
    ins v15.d[1], x<product9>
    dup v16.2d, x<product10>
slothy_zone1_end:

slothy_zone2_begin:
    // E = (a0+a1)*b1. Reduce C+E for the imaginary coefficient.
    ldp x<operand0>, x<operand1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<operand2>, x<operand3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<operand4>, x<operand5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<operand6>, x<operand7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<operand8>, x<operand9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldr x<operand10>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<other0>, x<other1>, [x1, #88] // @slothy:reads=[field_buffers]
    ldp x<other2>, x<other3>, [x1, #104] // @slothy:reads=[field_buffers]
    ldp x<other4>, x<other5>, [x1, #120] // @slothy:reads=[field_buffers]
    ldp x<other6>, x<other7>, [x1, #136] // @slothy:reads=[field_buffers]
    ldp x<other8>, x<other9>, [x1, #152] // @slothy:reads=[field_buffers]
    ldr x<other10>, [x1, #168] // @slothy:reads=[field_buffers]
    adds x<operand0>, x<operand0>, x<other0>
    adcs x<operand1>, x<operand1>, x<other1>
    adcs x<operand2>, x<operand2>, x<other2>
    adcs x<operand3>, x<operand3>, x<other3>
    adcs x<operand4>, x<operand4>, x<other4>
    adcs x<operand5>, x<operand5>, x<other5>
    adcs x<operand6>, x<operand6>, x<other6>
    adcs x<operand7>, x<operand7>, x<other7>
    adcs x<operand8>, x<operand8>, x<other8>
    adcs x<operand9>, x<operand9>, x<other9>
    adc x<operand10>, x<operand10>, x<other10>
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
    extr x<digit_digit17>, x<operand8>, x<operand7>, #45
    and x<digit_digit17>, x<digit_digit17>, #0x1fffffff
    ubfx x<digit_digit18>, x<operand8>, #10, #29
    extr x<digit_digit19>, x<operand9>, x<operand8>, #39
    and x<digit_digit19>, x<digit_digit19>, #0x1fffffff
    ubfx x<digit_digit20>, x<operand9>, #4, #29
    ubfx x<digit_digit21>, x<operand9>, #33, #29
    extr x<digit_digit22>, x<operand10>, x<operand9>, #62
    and x<digit_digit22>, x<digit_digit22>, #0x1fffffff
    ubfx x<digit_digit23>, x<operand10>, #27, #3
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
    orr x<pack_pair>, x<digit_digit18>, x<digit_digit19>, lsl #32
    ins v<neon_left4>.d[1], x<pack_pair>
    orr x<pack_pair>, x<digit_digit20>, x<digit_digit21>, lsl #32
    fmov d<neon_left5>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit22>, x<digit_digit23>, lsl #32
    ins v<neon_left5>.d[1], x<pack_pair>
    ldp x<operand0>, x<operand1>, [x2, #88] // @slothy:reads=[field_buffers]
    ldp x<operand2>, x<operand3>, [x2, #104] // @slothy:reads=[field_buffers]
    ldp x<operand4>, x<operand5>, [x2, #120] // @slothy:reads=[field_buffers]
    ldp x<operand6>, x<operand7>, [x2, #136] // @slothy:reads=[field_buffers]
    ldp x<operand8>, x<operand9>, [x2, #152] // @slothy:reads=[field_buffers]
    ldr x<operand10>, [x2, #168] // @slothy:reads=[field_buffers]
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
    extr x<digit_digit17>, x<operand8>, x<operand7>, #45
    and x<digit_digit17>, x<digit_digit17>, #0x1fffffff
    ubfx x<digit_digit18>, x<operand8>, #10, #29
    extr x<digit_digit19>, x<operand9>, x<operand8>, #39
    and x<digit_digit19>, x<digit_digit19>, #0x1fffffff
    ubfx x<digit_digit20>, x<operand9>, #4, #29
    ubfx x<digit_digit21>, x<operand9>, #33, #29
    extr x<digit_digit22>, x<operand10>, x<operand9>, #62
    and x<digit_digit22>, x<digit_digit22>, #0x1fffffff
    ubfx x<digit_digit23>, x<operand10>, #27, #3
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
    orr x<pack_pair>, x<digit_digit18>, x<digit_digit19>, lsl #32
    ins v<neon_right4>.d[1], x<pack_pair>
    orr x<pack_pair>, x<digit_digit20>, x<digit_digit21>, lsl #32
    fmov d<neon_right5>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit22>, x<digit_digit23>, lsl #32
    ins v<neon_right5>.d[1], x<pack_pair>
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
    umull2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right0>.s[0]
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right0>.s[1]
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
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right4>.s[2]
    ext v<neon_rotated>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right4>.s[3]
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
    umull v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right0>.s[0]
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right0>.s[3]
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
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right4>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right4>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right5>.s[0]
    ext v<neon_rotated>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right5>.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product9>, x<product9>, x<neon_chunk>, lsl #4
    // Convolve radix-2^29 columns 22 and 23.
    umull2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right0>.s[0]
    ext v<neon_rotated>.16b, v<neon_left5>.16b, v<neon_zero>.16b, #4
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right0>.s[2]
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right1>.s[1]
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
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right4>.s[2]
    ext v<neon_rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right4>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right5>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right5>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right5>.s[2]
    ext v<neon_rotated>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right5>.s[3]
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
    ext v<neon_rotated>.16b, v<neon_left5>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right1>.s[0]
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right1>.s[3]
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
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right4>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right4>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right5>.s[0]
    ext v<neon_rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right5>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right5>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right5>.s[3]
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
    ext v<neon_rotated>.16b, v<neon_left5>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right1>.s[2]
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right2>.s[1]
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
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right4>.s[2]
    ext v<neon_rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right4>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right5>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right5>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right5>.s[2]
    ext v<neon_rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right5>.s[3]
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
    ext v<neon_rotated>.16b, v<neon_left5>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right2>.s[0]
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right3>.s[0]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right4>.s[0]
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right4>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right4>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right4>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right5>.s[0]
    ext v<neon_rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right5>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right5>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right5>.s[3]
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
    ext v<neon_rotated>.16b, v<neon_left5>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right2>.s[2]
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right3>.s[2]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right4>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right4>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right4>.s[2]
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right4>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right5>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right5>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right5>.s[2]
    ext v<neon_rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right5>.s[3]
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
    ext v<neon_rotated>.16b, v<neon_left5>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right3>.s[0]
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right4>.s[0]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right4>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right4>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right4>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right5>.s[0]
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right5>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right5>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right5>.s[3]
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
    ext v<neon_rotated>.16b, v<neon_left5>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right3>.s[2]
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right4>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right4>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right4>.s[2]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right4>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right5>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right5>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right5>.s[2]
    ext v<neon_rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right5>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product15>, x<product15>, x<neon_chunk>, lsl #26
    lsr x<product16>, x<neon_chunk>, #38
    // Convolve radix-2^29 columns 36 and 37.
    ext v<neon_rotated>.16b, v<neon_left5>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right4>.s[0]
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right4>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right4>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right4>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right5>.s[0]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right5>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right5>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right5>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product16>, x<product16>, x<neon_chunk>, lsl #20
    lsr x<product17>, x<neon_chunk>, #44
    // Convolve radix-2^29 columns 38 and 39.
    ext v<neon_rotated>.16b, v<neon_left5>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right4>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right4>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right4>.s[2]
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right4>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right5>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right5>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right5>.s[2]
    ext v<neon_rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right5>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product17>, x<product17>, x<neon_chunk>, lsl #14
    lsr x<product18>, x<neon_chunk>, #50
    // Convolve radix-2^29 columns 40 and 41.
    ext v<neon_rotated>.16b, v<neon_left5>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right4>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right4>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right4>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right5>.s[0]
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right5>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right5>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right5>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product18>, x<product18>, x<neon_chunk>, lsl #8
    lsr x<product19>, x<neon_chunk>, #56
    // Convolve radix-2^29 columns 42 and 43.
    ext v<neon_rotated>.16b, v<neon_left5>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right4>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right5>.s[0]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right5>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right5>.s[2]
    ext v<neon_rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right5>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product19>, x<product19>, x<neon_chunk>, lsl #2
    // Convolve radix-2^29 columns 44 and 45.
    ext v<neon_rotated>.16b, v<neon_left5>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right5>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right5>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right5>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product19>, x<product19>, x<neon_chunk>, lsl #60
    lsr x<product20>, x<neon_chunk>, #4
    // Convolve radix-2^29 columns 46 and 47.
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right5>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    orr x<product20>, x<product20>, x<neon_even>, lsl #54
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
    adcs x<product15>, x<cached0>, x<product15>
    umov x<cached0>, v8.d[0]
    adcs x<product16>, x<cached0>, x<product16>
    umov x<cached0>, v8.d[1]
    adcs x<product17>, x<cached0>, x<product17>
    umov x<cached0>, v9.d[0]
    adcs x<product18>, x<cached0>, x<product18>
    umov x<cached0>, v9.d[1]
    adcs x<product19>, x<cached0>, x<product19>
    umov x<cached0>, v10.d[0]
    adc x<product20>, x<cached0>, x<product20>

    // Cache the high words before the radix-2^54 long division.
    fmov d<fold_high0>, x<product10>
    ins v<fold_high0>.d[1], x<product11>
    fmov d<fold_high1>, x<product12>
    ins v<fold_high1>.d[1], x<product13>
    fmov d<fold_high2>, x<product14>
    ins v<fold_high2>.d[1], x<product15>
    fmov d<fold_high3>, x<product16>
    ins v<fold_high3>.d[1], x<product17>
    fmov d<fold_high4>, x<product18>
    ins v<fold_high4>.d[1], x<product19>
    dup v<fold_high5>.2d, x<product20>
    mov x<fold_reciprocal>, #0xf10
    movk x<fold_reciprocal>, #0xf0f, lsl #16
    movk x<fold_reciprocal>, #0xf0f, lsl #32
    movk x<fold_reciprocal>, #0xf0f, lsl #48
    mov x<fold_divisor>, #17
    mov x<fold_rem>, #0
    umov x<fold_word>, v<fold_high5>.d[0]
    ubfx x<fold_digit>, x<fold_word>, #32, #26
    orr x<fold_digit>, x<fold_digit>, x<fold_rem>, lsl #54
    umulh x<fold_quotient>, x<fold_digit>, x<fold_reciprocal>
    msub x<fold_rem>, x<fold_quotient>, x<fold_divisor>, x<fold_digit>
    dup v<fold_q6>.2d, x<fold_quotient>
    umov x<fold_word>, v<fold_high4>.d[1]
    umov x<fold_next>, v<fold_high5>.d[0]
    extr x<fold_digit>, x<fold_next>, x<fold_word>, #42
    and x<fold_digit>, x<fold_digit>, #0x3fffffffffffff
    orr x<fold_digit>, x<fold_digit>, x<fold_rem>, lsl #54
    umulh x<fold_quotient>, x<fold_digit>, x<fold_reciprocal>
    msub x<fold_rem>, x<fold_quotient>, x<fold_divisor>, x<fold_digit>
    fmov d<fold_q5>, x<fold_quotient>
    umov x<fold_word>, v<fold_high4>.d[0]
    umov x<fold_next>, v<fold_high4>.d[1]
    extr x<fold_digit>, x<fold_next>, x<fold_word>, #52
    and x<fold_digit>, x<fold_digit>, #0x3fffffffffffff
    orr x<fold_digit>, x<fold_digit>, x<fold_rem>, lsl #54
    umulh x<fold_quotient>, x<fold_digit>, x<fold_reciprocal>
    msub x<fold_rem>, x<fold_quotient>, x<fold_divisor>, x<fold_digit>
    ins v<fold_q5>.d[1], x<fold_quotient>
    umov x<fold_word>, v<fold_high3>.d[1]
    umov x<fold_next>, v<fold_high4>.d[0]
    extr x<fold_digit>, x<fold_next>, x<fold_word>, #62
    and x<fold_digit>, x<fold_digit>, #0x3fffffffffffff
    orr x<fold_digit>, x<fold_digit>, x<fold_rem>, lsl #54
    umulh x<fold_quotient>, x<fold_digit>, x<fold_reciprocal>
    msub x<fold_rem>, x<fold_quotient>, x<fold_divisor>, x<fold_digit>
    fmov d<fold_q4>, x<fold_quotient>
    umov x<fold_word>, v<fold_high3>.d[1]
    ubfx x<fold_digit>, x<fold_word>, #8, #54
    orr x<fold_digit>, x<fold_digit>, x<fold_rem>, lsl #54
    umulh x<fold_quotient>, x<fold_digit>, x<fold_reciprocal>
    msub x<fold_rem>, x<fold_quotient>, x<fold_divisor>, x<fold_digit>
    ins v<fold_q4>.d[1], x<fold_quotient>
    umov x<fold_word>, v<fold_high3>.d[0]
    umov x<fold_next>, v<fold_high3>.d[1]
    extr x<fold_digit>, x<fold_next>, x<fold_word>, #18
    and x<fold_digit>, x<fold_digit>, #0x3fffffffffffff
    orr x<fold_digit>, x<fold_digit>, x<fold_rem>, lsl #54
    umulh x<fold_quotient>, x<fold_digit>, x<fold_reciprocal>
    msub x<fold_rem>, x<fold_quotient>, x<fold_divisor>, x<fold_digit>
    fmov d<fold_q3>, x<fold_quotient>
    umov x<fold_word>, v<fold_high2>.d[1]
    umov x<fold_next>, v<fold_high3>.d[0]
    extr x<fold_digit>, x<fold_next>, x<fold_word>, #28
    and x<fold_digit>, x<fold_digit>, #0x3fffffffffffff
    orr x<fold_digit>, x<fold_digit>, x<fold_rem>, lsl #54
    umulh x<fold_quotient>, x<fold_digit>, x<fold_reciprocal>
    msub x<fold_rem>, x<fold_quotient>, x<fold_divisor>, x<fold_digit>
    ins v<fold_q3>.d[1], x<fold_quotient>
    umov x<fold_word>, v<fold_high2>.d[0]
    umov x<fold_next>, v<fold_high2>.d[1]
    extr x<fold_digit>, x<fold_next>, x<fold_word>, #38
    and x<fold_digit>, x<fold_digit>, #0x3fffffffffffff
    orr x<fold_digit>, x<fold_digit>, x<fold_rem>, lsl #54
    umulh x<fold_quotient>, x<fold_digit>, x<fold_reciprocal>
    msub x<fold_rem>, x<fold_quotient>, x<fold_divisor>, x<fold_digit>
    fmov d<fold_q2>, x<fold_quotient>
    umov x<fold_word>, v<fold_high1>.d[1]
    umov x<fold_next>, v<fold_high2>.d[0]
    extr x<fold_digit>, x<fold_next>, x<fold_word>, #48
    and x<fold_digit>, x<fold_digit>, #0x3fffffffffffff
    orr x<fold_digit>, x<fold_digit>, x<fold_rem>, lsl #54
    umulh x<fold_quotient>, x<fold_digit>, x<fold_reciprocal>
    msub x<fold_rem>, x<fold_quotient>, x<fold_divisor>, x<fold_digit>
    ins v<fold_q2>.d[1], x<fold_quotient>
    umov x<fold_word>, v<fold_high1>.d[0]
    umov x<fold_next>, v<fold_high1>.d[1]
    extr x<fold_digit>, x<fold_next>, x<fold_word>, #58
    and x<fold_digit>, x<fold_digit>, #0x3fffffffffffff
    orr x<fold_digit>, x<fold_digit>, x<fold_rem>, lsl #54
    umulh x<fold_quotient>, x<fold_digit>, x<fold_reciprocal>
    msub x<fold_rem>, x<fold_quotient>, x<fold_divisor>, x<fold_digit>
    fmov d<fold_q1>, x<fold_quotient>
    umov x<fold_word>, v<fold_high1>.d[0]
    ubfx x<fold_digit>, x<fold_word>, #4, #54
    orr x<fold_digit>, x<fold_digit>, x<fold_rem>, lsl #54
    umulh x<fold_quotient>, x<fold_digit>, x<fold_reciprocal>
    msub x<fold_rem>, x<fold_quotient>, x<fold_divisor>, x<fold_digit>
    ins v<fold_q1>.d[1], x<fold_quotient>
    umov x<fold_word>, v<fold_high0>.d[1]
    umov x<fold_next>, v<fold_high1>.d[0]
    extr x<fold_digit>, x<fold_next>, x<fold_word>, #14
    and x<fold_digit>, x<fold_digit>, #0x3fffffffffffff
    orr x<fold_digit>, x<fold_digit>, x<fold_rem>, lsl #54
    umulh x<fold_quotient>, x<fold_digit>, x<fold_reciprocal>
    msub x<fold_rem>, x<fold_quotient>, x<fold_divisor>, x<fold_digit>
    fmov d<fold_q0>, x<fold_quotient>
    umov x<fold_word>, v<fold_high0>.d[0]
    umov x<fold_next>, v<fold_high0>.d[1]
    extr x<fold_digit>, x<fold_next>, x<fold_word>, #24
    and x<fold_digit>, x<fold_digit>, #0x3fffffffffffff
    orr x<fold_digit>, x<fold_digit>, x<fold_rem>, lsl #54
    umulh x<fold_quotient>, x<fold_digit>, x<fold_reciprocal>
    msub x<fold_rem>, x<fold_quotient>, x<fold_divisor>, x<fold_digit>
    ins v<fold_q0>.d[1], x<fold_quotient>

    // T = L + 2^k H. If H = cQ + r, then T is L + 2^k r + Q modulo p.
    and x<product10>, x<product10>, #0xffffff
    orr x<product10>, x<product10>, x<fold_rem>, lsl #24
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
    adcs x<product7>, x<product7>, x<fold_quotient_word>
    umov x<fold_quotient_word>, v<fold_q4>.d[0]
    lsr x<fold_quotient_word>, x<fold_quotient_word>, #26
    umov x<fold_fragment>, v<fold_q5>.d[1]
    orr x<fold_quotient_word>, x<fold_quotient_word>, x<fold_fragment>, lsl #28
    adcs x<product8>, x<product8>, x<fold_quotient_word>
    umov x<fold_quotient_word>, v<fold_q5>.d[1]
    lsr x<fold_quotient_word>, x<fold_quotient_word>, #36
    umov x<fold_fragment>, v<fold_q5>.d[0]
    orr x<fold_quotient_word>, x<fold_quotient_word>, x<fold_fragment>, lsl #18
    adcs x<product9>, x<product9>, x<fold_quotient_word>
    umov x<fold_quotient_word>, v<fold_q5>.d[0]
    lsr x<fold_quotient_word>, x<fold_quotient_word>, #46
    umov x<fold_fragment>, v<fold_q6>.d[0]
    orr x<fold_quotient_word>, x<fold_quotient_word>, x<fold_fragment>, lsl #8
    adc x<product10>, x<product10>, x<fold_quotient_word>
    mov x<fold_modulus_top>, #0x11000000
    adds x<product0>, x<product0>, #1
    adcs x<product1>, x<product1>, xzr
    adcs x<product2>, x<product2>, xzr
    adcs x<product3>, x<product3>, xzr
    adcs x<product4>, x<product4>, xzr
    adcs x<product5>, x<product5>, xzr
    adcs x<product6>, x<product6>, xzr
    adcs x<product7>, x<product7>, xzr
    adcs x<product8>, x<product8>, xzr
    adcs x<product9>, x<product9>, xzr
    adc x<product10>, x<product10>, xzr

    // If S >= 285212672*2^640, subtract 285212672*2^640. Otherwise restore X = S-1.
    cmp x<product10>, x<fold_modulus_top>
    csel x<top_correction>, x<fold_modulus_top>, xzr, cs
    sbcs x<product0>, x<product0>, xzr
    sbcs x<product1>, x<product1>, xzr
    sbcs x<product2>, x<product2>, xzr
    sbcs x<product3>, x<product3>, xzr
    sbcs x<product4>, x<product4>, xzr
    sbcs x<product5>, x<product5>, xzr
    sbcs x<product6>, x<product6>, xzr
    sbcs x<product7>, x<product7>, xzr
    sbcs x<product8>, x<product8>, xzr
    sbcs x<product9>, x<product9>, xzr
    sbc x<product10>, x<product10>, xzr
    sub x<product10>, x<product10>, x<top_correction>
    adds x<product0>, x<product0>, #1
    adcs x<product1>, x<product1>, xzr
    adcs x<product2>, x<product2>, xzr
    adcs x<product3>, x<product3>, xzr
    adcs x<product4>, x<product4>, xzr
    adcs x<product5>, x<product5>, xzr
    adcs x<product6>, x<product6>, xzr
    adcs x<product7>, x<product7>, xzr
    adcs x<product8>, x<product8>, xzr
    adcs x<product9>, x<product9>, xzr
    adc x<product10>, x<product10>, xzr

    // If S >= 285212672*2^640, subtract 285212672*2^640. Otherwise restore X = S-1.
    cmp x<product10>, x<fold_modulus_top>
    csel x<top_correction>, x<fold_modulus_top>, xzr, cs
    sbcs x<product0>, x<product0>, xzr
    sbcs x<product1>, x<product1>, xzr
    sbcs x<product2>, x<product2>, xzr
    sbcs x<product3>, x<product3>, xzr
    sbcs x<product4>, x<product4>, xzr
    sbcs x<product5>, x<product5>, xzr
    sbcs x<product6>, x<product6>, xzr
    sbcs x<product7>, x<product7>, xzr
    sbcs x<product8>, x<product8>, xzr
    sbcs x<product9>, x<product9>, xzr
    sbc x<product10>, x<product10>, xzr
    sub x<product10>, x<product10>, x<top_correction>
    adds x<product0>, x<product0>, #1
    adcs x<product1>, x<product1>, xzr
    adcs x<product2>, x<product2>, xzr
    adcs x<product3>, x<product3>, xzr
    adcs x<product4>, x<product4>, xzr
    adcs x<product5>, x<product5>, xzr
    adcs x<product6>, x<product6>, xzr
    adcs x<product7>, x<product7>, xzr
    adcs x<product8>, x<product8>, xzr
    adcs x<product9>, x<product9>, xzr
    adc x<product10>, x<product10>, xzr

    // If S >= 285212672*2^640, subtract 285212672*2^640. Otherwise restore X = S-1.
    cmp x<product10>, x<fold_modulus_top>
    csel x<top_correction>, x<fold_modulus_top>, xzr, cs
    sbcs x<product0>, x<product0>, xzr
    sbcs x<product1>, x<product1>, xzr
    sbcs x<product2>, x<product2>, xzr
    sbcs x<product3>, x<product3>, xzr
    sbcs x<product4>, x<product4>, xzr
    sbcs x<product5>, x<product5>, xzr
    sbcs x<product6>, x<product6>, xzr
    sbcs x<product7>, x<product7>, xzr
    sbcs x<product8>, x<product8>, xzr
    sbcs x<product9>, x<product9>, xzr
    sbc x<product10>, x<product10>, xzr
    sub x<product10>, x<product10>, x<top_correction>
    str q11, [x0, #0] // @slothy:writes=[field_buffers]
    str q12, [x0, #16] // @slothy:writes=[field_buffers]
    str q13, [x0, #32] // @slothy:writes=[field_buffers]
    str q14, [x0, #48] // @slothy:writes=[field_buffers]
    str q15, [x0, #64] // @slothy:writes=[field_buffers]
    stp x<product0>, x<product1>, [x0, #88] // @slothy:writes=[field_buffers]
    stp x<product2>, x<product3>, [x0, #104] // @slothy:writes=[field_buffers]
    stp x<product4>, x<product5>, [x0, #120] // @slothy:writes=[field_buffers]
    stp x<product6>, x<product7>, [x0, #136] // @slothy:writes=[field_buffers]
    stp x<product8>, x<product9>, [x0, #152] // @slothy:writes=[field_buffers]
    umov x<last_real>, v16.d[0]
    str x<last_real>, [x0, #80] // @slothy:writes=[field_buffers]
    str x<product10>, [x0, #168] // @slothy:writes=[field_buffers]
slothy_zone2_end:
    add x0, x0, #176
    add x1, x1, #176
    add x2, x2, #176
    subs x25, x25, #1
    b.ne .Lfp2_mul4_loop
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
.size fe17t2p664m1_xp2a1_mul4, .-fe17t2p664m1_xp2a1_mul4
.section .note.GNU-stack,"",%progbits
