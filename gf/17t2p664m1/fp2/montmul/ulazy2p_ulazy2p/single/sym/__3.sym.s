// @id: gf_fp2_17t2p664m1_xp2a1_montmul_ulazy2p_ulazy2p__3
// @tags: fp2, montgomery, lazy-output, complemented-gauss, radix28, fmov-pack
// @parent: gf_fp2_17t2p664m1_xp2a1_montmul_ulazy2p_ulazy2p__0
// @note: Use the complemented sum on the right, with divisibility-preserving lifts of 4p*a1 and 2p*a0.

// x0 = out, x1 = a, x2 = b. Inputs and outputs are in [0,2p), with 11 words per coefficient.
.text
.p2align 6
.global fe17t2p664m1_xp2a1_montmul_ulazy2p_ulazy2p
.type fe17t2p664m1_xp2a1_montmul_ulazy2p_ulazy2p, %function
fe17t2p664m1_xp2a1_montmul_ulazy2p_ulazy2p:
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
    ubfx x<digit_digit0>, x<operand0>, #0, #28
    ubfx x<digit_digit1>, x<operand0>, #28, #28
    extr x<digit_digit2>, x<operand1>, x<operand0>, #56
    and x<digit_digit2>, x<digit_digit2>, #0xfffffff
    ubfx x<digit_digit3>, x<operand1>, #20, #28
    extr x<digit_digit4>, x<operand2>, x<operand1>, #48
    and x<digit_digit4>, x<digit_digit4>, #0xfffffff
    ubfx x<digit_digit5>, x<operand2>, #12, #28
    extr x<digit_digit6>, x<operand3>, x<operand2>, #40
    and x<digit_digit6>, x<digit_digit6>, #0xfffffff
    ubfx x<digit_digit7>, x<operand3>, #4, #28
    ubfx x<digit_digit8>, x<operand3>, #32, #28
    extr x<digit_digit9>, x<operand4>, x<operand3>, #60
    and x<digit_digit9>, x<digit_digit9>, #0xfffffff
    ubfx x<digit_digit10>, x<operand4>, #24, #28
    extr x<digit_digit11>, x<operand5>, x<operand4>, #52
    and x<digit_digit11>, x<digit_digit11>, #0xfffffff
    ubfx x<digit_digit12>, x<operand5>, #16, #28
    extr x<digit_digit13>, x<operand6>, x<operand5>, #44
    and x<digit_digit13>, x<digit_digit13>, #0xfffffff
    ubfx x<digit_digit14>, x<operand6>, #8, #28
    ubfx x<digit_digit15>, x<operand6>, #36, #28
    ubfx x<digit_digit16>, x<operand7>, #0, #28
    ubfx x<digit_digit17>, x<operand7>, #28, #28
    extr x<digit_digit18>, x<operand8>, x<operand7>, #56
    and x<digit_digit18>, x<digit_digit18>, #0xfffffff
    ubfx x<digit_digit19>, x<operand8>, #20, #28
    extr x<digit_digit20>, x<operand9>, x<operand8>, #48
    and x<digit_digit20>, x<digit_digit20>, #0xfffffff
    ubfx x<digit_digit21>, x<operand9>, #12, #28
    extr x<digit_digit22>, x<operand10>, x<operand9>, #40
    and x<digit_digit22>, x<digit_digit22>, #0xfffffff
    ubfx x<digit_digit23>, x<operand10>, #4, #27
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
    ubfx x<digit_digit0>, x<operand0>, #0, #28
    ubfx x<digit_digit1>, x<operand0>, #28, #28
    extr x<digit_digit2>, x<operand1>, x<operand0>, #56
    and x<digit_digit2>, x<digit_digit2>, #0xfffffff
    ubfx x<digit_digit3>, x<operand1>, #20, #28
    extr x<digit_digit4>, x<operand2>, x<operand1>, #48
    and x<digit_digit4>, x<digit_digit4>, #0xfffffff
    ubfx x<digit_digit5>, x<operand2>, #12, #28
    extr x<digit_digit6>, x<operand3>, x<operand2>, #40
    and x<digit_digit6>, x<digit_digit6>, #0xfffffff
    ubfx x<digit_digit7>, x<operand3>, #4, #28
    ubfx x<digit_digit8>, x<operand3>, #32, #28
    extr x<digit_digit9>, x<operand4>, x<operand3>, #60
    and x<digit_digit9>, x<digit_digit9>, #0xfffffff
    ubfx x<digit_digit10>, x<operand4>, #24, #28
    extr x<digit_digit11>, x<operand5>, x<operand4>, #52
    and x<digit_digit11>, x<digit_digit11>, #0xfffffff
    ubfx x<digit_digit12>, x<operand5>, #16, #28
    extr x<digit_digit13>, x<operand6>, x<operand5>, #44
    and x<digit_digit13>, x<digit_digit13>, #0xfffffff
    ubfx x<digit_digit14>, x<operand6>, #8, #28
    ubfx x<digit_digit15>, x<operand6>, #36, #28
    ubfx x<digit_digit16>, x<operand7>, #0, #28
    ubfx x<digit_digit17>, x<operand7>, #28, #28
    extr x<digit_digit18>, x<operand8>, x<operand7>, #56
    and x<digit_digit18>, x<digit_digit18>, #0xfffffff
    ubfx x<digit_digit19>, x<operand8>, #20, #28
    extr x<digit_digit20>, x<operand9>, x<operand8>, #48
    and x<digit_digit20>, x<digit_digit20>, #0xfffffff
    ubfx x<digit_digit21>, x<operand9>, #12, #28
    extr x<digit_digit22>, x<operand10>, x<operand9>, #40
    and x<digit_digit22>, x<digit_digit22>, #0xfffffff
    ubfx x<digit_digit23>, x<operand10>, #4, #27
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
    // Convolve radix-2^28 columns 0 and 1.
    umull v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right0>.s[0]
    ext v<neon_rotated>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right0>.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    mov x<product0>, x<neon_chunk>
    // Convolve radix-2^28 columns 2 and 3.
    umull2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[0]
    ext v<neon_rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right0>.s[2]
    ext v<neon_rotated>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right0>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product0>, x<product0>, x<neon_chunk>, lsl #56
    lsr x<product1>, x<neon_chunk>, #8
    // Convolve radix-2^28 columns 4 and 5.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product1>, x<product1>, x<neon_chunk>, lsl #48
    lsr x<product2>, x<neon_chunk>, #16
    // Convolve radix-2^28 columns 6 and 7.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product2>, x<product2>, x<neon_chunk>, lsl #40
    lsr x<product3>, x<neon_chunk>, #24
    // Convolve radix-2^28 columns 8 and 9.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product3>, x<product3>, x<neon_chunk>, lsl #32
    lsr x<product4>, x<neon_chunk>, #32
    // Convolve radix-2^28 columns 10 and 11.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product4>, x<product4>, x<neon_chunk>, lsl #24
    lsr x<product5>, x<neon_chunk>, #40
    // Convolve radix-2^28 columns 12 and 13.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product5>, x<product5>, x<neon_chunk>, lsl #16
    lsr x<product6>, x<neon_chunk>, #48
    // Convolve radix-2^28 columns 14 and 15.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product6>, x<product6>, x<neon_chunk>, lsl #8
    // Convolve radix-2^28 columns 16 and 17.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    mov x<product7>, x<neon_chunk>
    // Convolve radix-2^28 columns 18 and 19.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product7>, x<product7>, x<neon_chunk>, lsl #56
    lsr x<product8>, x<neon_chunk>, #8
    // Convolve radix-2^28 columns 20 and 21.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product8>, x<product8>, x<neon_chunk>, lsl #48
    lsr x<product9>, x<neon_chunk>, #16
    // Convolve radix-2^28 columns 22 and 23.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product9>, x<product9>, x<neon_chunk>, lsl #40
    lsr x<product10>, x<neon_chunk>, #24
    // Convolve radix-2^28 columns 24 and 25.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product10>, x<product10>, x<neon_chunk>, lsl #32
    lsr x<product11>, x<neon_chunk>, #32
    // Convolve radix-2^28 columns 26 and 27.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product11>, x<product11>, x<neon_chunk>, lsl #24
    lsr x<product12>, x<neon_chunk>, #40
    // Convolve radix-2^28 columns 28 and 29.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product12>, x<product12>, x<neon_chunk>, lsl #16
    lsr x<product13>, x<neon_chunk>, #48
    // Convolve radix-2^28 columns 30 and 31.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product13>, x<product13>, x<neon_chunk>, lsl #8
    // Convolve radix-2^28 columns 32 and 33.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    mov x<product14>, x<neon_chunk>
    // Convolve radix-2^28 columns 34 and 35.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product14>, x<product14>, x<neon_chunk>, lsl #56
    lsr x<product15>, x<neon_chunk>, #8
    // Convolve radix-2^28 columns 36 and 37.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product15>, x<product15>, x<neon_chunk>, lsl #48
    lsr x<product16>, x<neon_chunk>, #16
    // Convolve radix-2^28 columns 38 and 39.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product16>, x<product16>, x<neon_chunk>, lsl #40
    lsr x<product17>, x<neon_chunk>, #24
    // Convolve radix-2^28 columns 40 and 41.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product17>, x<product17>, x<neon_chunk>, lsl #32
    lsr x<product18>, x<neon_chunk>, #32
    // Convolve radix-2^28 columns 42 and 43.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product18>, x<product18>, x<neon_chunk>, lsl #24
    lsr x<product19>, x<neon_chunk>, #40
    // Convolve radix-2^28 columns 44 and 45.
    ext v<neon_rotated>.16b, v<neon_left5>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right5>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right5>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right5>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product19>, x<product19>, x<neon_chunk>, lsl #16
    lsr x<product20>, x<neon_chunk>, #48
    // Convolve radix-2^28 columns 46 and 47.
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right5>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    orr x<product20>, x<product20>, x<neon_even>, lsl #8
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
    // D = a1*(4p-b0-b1). The real dividend is C+D.
    ldp x<operand0>, x<operand1>, [x1, #88] // @slothy:reads=[field_buffers]
    ldp x<operand2>, x<operand3>, [x1, #104] // @slothy:reads=[field_buffers]
    ldp x<operand4>, x<operand5>, [x1, #120] // @slothy:reads=[field_buffers]
    ldp x<operand6>, x<operand7>, [x1, #136] // @slothy:reads=[field_buffers]
    ldp x<operand8>, x<operand9>, [x1, #152] // @slothy:reads=[field_buffers]
    ldr x<operand10>, [x1, #168] // @slothy:reads=[field_buffers]
    ubfx x<digit_digit0>, x<operand0>, #0, #28
    ubfx x<digit_digit1>, x<operand0>, #28, #28
    extr x<digit_digit2>, x<operand1>, x<operand0>, #56
    and x<digit_digit2>, x<digit_digit2>, #0xfffffff
    ubfx x<digit_digit3>, x<operand1>, #20, #28
    extr x<digit_digit4>, x<operand2>, x<operand1>, #48
    and x<digit_digit4>, x<digit_digit4>, #0xfffffff
    ubfx x<digit_digit5>, x<operand2>, #12, #28
    extr x<digit_digit6>, x<operand3>, x<operand2>, #40
    and x<digit_digit6>, x<digit_digit6>, #0xfffffff
    ubfx x<digit_digit7>, x<operand3>, #4, #28
    ubfx x<digit_digit8>, x<operand3>, #32, #28
    extr x<digit_digit9>, x<operand4>, x<operand3>, #60
    and x<digit_digit9>, x<digit_digit9>, #0xfffffff
    ubfx x<digit_digit10>, x<operand4>, #24, #28
    extr x<digit_digit11>, x<operand5>, x<operand4>, #52
    and x<digit_digit11>, x<digit_digit11>, #0xfffffff
    ubfx x<digit_digit12>, x<operand5>, #16, #28
    extr x<digit_digit13>, x<operand6>, x<operand5>, #44
    and x<digit_digit13>, x<digit_digit13>, #0xfffffff
    ubfx x<digit_digit14>, x<operand6>, #8, #28
    ubfx x<digit_digit15>, x<operand6>, #36, #28
    ubfx x<digit_digit16>, x<operand7>, #0, #28
    ubfx x<digit_digit17>, x<operand7>, #28, #28
    extr x<digit_digit18>, x<operand8>, x<operand7>, #56
    and x<digit_digit18>, x<digit_digit18>, #0xfffffff
    ubfx x<digit_digit19>, x<operand8>, #20, #28
    extr x<digit_digit20>, x<operand9>, x<operand8>, #48
    and x<digit_digit20>, x<digit_digit20>, #0xfffffff
    ubfx x<digit_digit21>, x<operand9>, #12, #28
    extr x<digit_digit22>, x<operand10>, x<operand9>, #40
    and x<digit_digit22>, x<digit_digit22>, #0xfffffff
    ubfx x<digit_digit23>, x<operand10>, #4, #27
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
    ldp x<factor0>, x<factor1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<factor2>, x<factor3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<factor4>, x<factor5>, [x2, #32] // @slothy:reads=[field_buffers]
    ldp x<factor6>, x<factor7>, [x2, #48] // @slothy:reads=[field_buffers]
    ldp x<factor8>, x<factor9>, [x2, #64] // @slothy:reads=[field_buffers]
    ldr x<factor10>, [x2, #80] // @slothy:reads=[field_buffers]
    ldp x<other0>, x<other1>, [x2, #88] // @slothy:reads=[field_buffers]
    ldp x<other2>, x<other3>, [x2, #104] // @slothy:reads=[field_buffers]
    ldp x<other4>, x<other5>, [x2, #120] // @slothy:reads=[field_buffers]
    ldp x<other6>, x<other7>, [x2, #136] // @slothy:reads=[field_buffers]
    ldp x<other8>, x<other9>, [x2, #152] // @slothy:reads=[field_buffers]
    ldr x<other10>, [x2, #168] // @slothy:reads=[field_buffers]
    adds x<factor0>, x<factor0>, x<other0>
    adcs x<factor1>, x<factor1>, x<other1>
    adcs x<factor2>, x<factor2>, x<other2>
    adcs x<factor3>, x<factor3>, x<other3>
    adcs x<factor4>, x<factor4>, x<other4>
    adcs x<factor5>, x<factor5>, x<other5>
    adcs x<factor6>, x<factor6>, x<other6>
    adcs x<factor7>, x<factor7>, x<other7>
    adcs x<factor8>, x<factor8>, x<other8>
    adcs x<factor9>, x<factor9>, x<other9>
    adc x<factor10>, x<factor10>, x<other10>
    mov x<lift_low>, #-4
    mov x<lift_middle>, #-1
    mov x<lift_top>, #0x44000000
    sub x<lift_top>, x<lift_top>, #1
    subs x<factor0>, x<lift_low>, x<factor0>
    sbcs x<factor1>, x<lift_middle>, x<factor1>
    sbcs x<factor2>, x<lift_middle>, x<factor2>
    sbcs x<factor3>, x<lift_middle>, x<factor3>
    sbcs x<factor4>, x<lift_middle>, x<factor4>
    sbcs x<factor5>, x<lift_middle>, x<factor5>
    sbcs x<factor6>, x<lift_middle>, x<factor6>
    sbcs x<factor7>, x<lift_middle>, x<factor7>
    sbcs x<factor8>, x<lift_middle>, x<factor8>
    sbcs x<factor9>, x<lift_middle>, x<factor9>
    sbc x<factor10>, x<lift_top>, x<factor10>
    ubfx x<digit_digit0>, x<factor0>, #0, #28
    ubfx x<digit_digit1>, x<factor0>, #28, #28
    extr x<digit_digit2>, x<factor1>, x<factor0>, #56
    and x<digit_digit2>, x<digit_digit2>, #0xfffffff
    ubfx x<digit_digit3>, x<factor1>, #20, #28
    extr x<digit_digit4>, x<factor2>, x<factor1>, #48
    and x<digit_digit4>, x<digit_digit4>, #0xfffffff
    ubfx x<digit_digit5>, x<factor2>, #12, #28
    extr x<digit_digit6>, x<factor3>, x<factor2>, #40
    and x<digit_digit6>, x<digit_digit6>, #0xfffffff
    ubfx x<digit_digit7>, x<factor3>, #4, #28
    ubfx x<digit_digit8>, x<factor3>, #32, #28
    extr x<digit_digit9>, x<factor4>, x<factor3>, #60
    and x<digit_digit9>, x<digit_digit9>, #0xfffffff
    ubfx x<digit_digit10>, x<factor4>, #24, #28
    extr x<digit_digit11>, x<factor5>, x<factor4>, #52
    and x<digit_digit11>, x<digit_digit11>, #0xfffffff
    ubfx x<digit_digit12>, x<factor5>, #16, #28
    extr x<digit_digit13>, x<factor6>, x<factor5>, #44
    and x<digit_digit13>, x<digit_digit13>, #0xfffffff
    ubfx x<digit_digit14>, x<factor6>, #8, #28
    ubfx x<digit_digit15>, x<factor6>, #36, #28
    ubfx x<digit_digit16>, x<factor7>, #0, #28
    ubfx x<digit_digit17>, x<factor7>, #28, #28
    extr x<digit_digit18>, x<factor8>, x<factor7>, #56
    and x<digit_digit18>, x<digit_digit18>, #0xfffffff
    ubfx x<digit_digit19>, x<factor8>, #20, #28
    extr x<digit_digit20>, x<factor9>, x<factor8>, #48
    and x<digit_digit20>, x<digit_digit20>, #0xfffffff
    ubfx x<digit_digit21>, x<factor9>, #12, #28
    extr x<digit_digit22>, x<factor10>, x<factor9>, #40
    and x<digit_digit22>, x<digit_digit22>, #0xfffffff
    ubfx x<digit_digit23>, x<factor10>, #4, #27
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
    // Convolve radix-2^28 columns 0 and 1.
    umull v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right0>.s[0]
    ext v<neon_rotated>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right0>.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    mov x<product0>, x<neon_chunk>
    // Convolve radix-2^28 columns 2 and 3.
    umull2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[0]
    ext v<neon_rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right0>.s[2]
    ext v<neon_rotated>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right0>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product0>, x<product0>, x<neon_chunk>, lsl #56
    lsr x<product1>, x<neon_chunk>, #8
    // Convolve radix-2^28 columns 4 and 5.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product1>, x<product1>, x<neon_chunk>, lsl #48
    lsr x<product2>, x<neon_chunk>, #16
    // Convolve radix-2^28 columns 6 and 7.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product2>, x<product2>, x<neon_chunk>, lsl #40
    lsr x<product3>, x<neon_chunk>, #24
    // Convolve radix-2^28 columns 8 and 9.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product3>, x<product3>, x<neon_chunk>, lsl #32
    lsr x<product4>, x<neon_chunk>, #32
    // Convolve radix-2^28 columns 10 and 11.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product4>, x<product4>, x<neon_chunk>, lsl #24
    lsr x<product5>, x<neon_chunk>, #40
    // Convolve radix-2^28 columns 12 and 13.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product5>, x<product5>, x<neon_chunk>, lsl #16
    lsr x<product6>, x<neon_chunk>, #48
    // Convolve radix-2^28 columns 14 and 15.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product6>, x<product6>, x<neon_chunk>, lsl #8
    // Convolve radix-2^28 columns 16 and 17.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    mov x<product7>, x<neon_chunk>
    // Convolve radix-2^28 columns 18 and 19.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product7>, x<product7>, x<neon_chunk>, lsl #56
    lsr x<product8>, x<neon_chunk>, #8
    // Convolve radix-2^28 columns 20 and 21.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product8>, x<product8>, x<neon_chunk>, lsl #48
    lsr x<product9>, x<neon_chunk>, #16
    // Convolve radix-2^28 columns 22 and 23.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product9>, x<product9>, x<neon_chunk>, lsl #40
    lsr x<product10>, x<neon_chunk>, #24
    // Convolve radix-2^28 columns 24 and 25.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product10>, x<product10>, x<neon_chunk>, lsl #32
    lsr x<product11>, x<neon_chunk>, #32
    // Convolve radix-2^28 columns 26 and 27.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product11>, x<product11>, x<neon_chunk>, lsl #24
    lsr x<product12>, x<neon_chunk>, #40
    // Convolve radix-2^28 columns 28 and 29.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product12>, x<product12>, x<neon_chunk>, lsl #16
    lsr x<product13>, x<neon_chunk>, #48
    // Convolve radix-2^28 columns 30 and 31.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product13>, x<product13>, x<neon_chunk>, lsl #8
    // Convolve radix-2^28 columns 32 and 33.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    mov x<product14>, x<neon_chunk>
    // Convolve radix-2^28 columns 34 and 35.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product14>, x<product14>, x<neon_chunk>, lsl #56
    lsr x<product15>, x<neon_chunk>, #8
    // Convolve radix-2^28 columns 36 and 37.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product15>, x<product15>, x<neon_chunk>, lsl #48
    lsr x<product16>, x<neon_chunk>, #16
    // Convolve radix-2^28 columns 38 and 39.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product16>, x<product16>, x<neon_chunk>, lsl #40
    lsr x<product17>, x<neon_chunk>, #24
    // Convolve radix-2^28 columns 40 and 41.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product17>, x<product17>, x<neon_chunk>, lsl #32
    lsr x<product18>, x<neon_chunk>, #32
    // Convolve radix-2^28 columns 42 and 43.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product18>, x<product18>, x<neon_chunk>, lsl #24
    lsr x<product19>, x<neon_chunk>, #40
    // Convolve radix-2^28 columns 44 and 45.
    ext v<neon_rotated>.16b, v<neon_left5>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right5>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right5>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right5>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product19>, x<product19>, x<neon_chunk>, lsl #16
    lsr x<product20>, x<neon_chunk>, #48
    // Convolve radix-2^28 columns 46 and 47.
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right5>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    orr x<product20>, x<product20>, x<neon_even>, lsl #8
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
    mov x<modulus_top_plus_one>, #0x11000000

    // W = 2^64, R = W^11 and p = 285212672*W^10 - 1.
    // m = ((T mod R)*(1+285212672*W^10)) mod R. The carry from its top word is e.
    mul x<partial_mont>, x<product0>, x<modulus_top_plus_one>
    adds x<product10>, x<product10>, x<partial_mont>
    // U = (T + m*p)/R = (T >> 704) + floor(285212672*m/W) + e.
    mul x<partial_mont>, x<product1>, x<modulus_top_plus_one>
    adcs x<product11>, x<product11>, x<partial_mont>
    mul x<partial_mont>, x<product2>, x<modulus_top_plus_one>
    adcs x<product12>, x<product12>, x<partial_mont>
    mul x<partial_mont>, x<product3>, x<modulus_top_plus_one>
    adcs x<product13>, x<product13>, x<partial_mont>
    mul x<partial_mont>, x<product4>, x<modulus_top_plus_one>
    adcs x<product14>, x<product14>, x<partial_mont>
    mul x<partial_mont>, x<product5>, x<modulus_top_plus_one>
    adcs x<product15>, x<product15>, x<partial_mont>
    mul x<partial_mont>, x<product6>, x<modulus_top_plus_one>
    adcs x<product16>, x<product16>, x<partial_mont>
    mul x<partial_mont>, x<product7>, x<modulus_top_plus_one>
    adcs x<product17>, x<product17>, x<partial_mont>
    mul x<partial_mont>, x<product8>, x<modulus_top_plus_one>
    adcs x<product18>, x<product18>, x<partial_mont>
    mul x<partial_mont>, x<product9>, x<modulus_top_plus_one>
    adcs x<product19>, x<product19>, x<partial_mont>
    mul x<partial_mont>, x<product10>, x<modulus_top_plus_one>
    adcs x<product20>, x<product20>, x<partial_mont>
    adc x<result_top>, xzr, xzr
    // Add the upper halves.
    umulh x<partial_mont>, x<product0>, x<modulus_top_plus_one>
    adds x<product11>, x<product11>, x<partial_mont>
    umulh x<partial_mont>, x<product1>, x<modulus_top_plus_one>
    adcs x<product12>, x<product12>, x<partial_mont>
    umulh x<partial_mont>, x<product2>, x<modulus_top_plus_one>
    adcs x<product13>, x<product13>, x<partial_mont>
    umulh x<partial_mont>, x<product3>, x<modulus_top_plus_one>
    adcs x<product14>, x<product14>, x<partial_mont>
    umulh x<partial_mont>, x<product4>, x<modulus_top_plus_one>
    adcs x<product15>, x<product15>, x<partial_mont>
    umulh x<partial_mont>, x<product5>, x<modulus_top_plus_one>
    adcs x<product16>, x<product16>, x<partial_mont>
    umulh x<partial_mont>, x<product6>, x<modulus_top_plus_one>
    adcs x<product17>, x<product17>, x<partial_mont>
    umulh x<partial_mont>, x<product7>, x<modulus_top_plus_one>
    adcs x<product18>, x<product18>, x<partial_mont>
    umulh x<partial_mont>, x<product8>, x<modulus_top_plus_one>
    adcs x<product19>, x<product19>, x<partial_mont>
    umulh x<partial_mont>, x<product9>, x<modulus_top_plus_one>
    adcs x<product20>, x<product20>, x<partial_mont>
    umulh x<partial_mont>, x<product10>, x<modulus_top_plus_one>
    adc x<result_top>, x<result_top>, x<partial_mont>
    fmov d11, x<product11>
    ins v11.d[1], x<product12>
    fmov d12, x<product13>
    ins v12.d[1], x<product14>
    fmov d13, x<product15>
    ins v13.d[1], x<product16>
    fmov d14, x<product17>
    ins v14.d[1], x<product18>
    fmov d15, x<product19>
    ins v15.d[1], x<product20>
    dup v16.2d, x<result_top>
slothy_zone1_end:

slothy_zone2_begin:
    // E = a0*(b1-b0+2p). The imaginary dividend is C+E.
    ldp x<operand0>, x<operand1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<operand2>, x<operand3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<operand4>, x<operand5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<operand6>, x<operand7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<operand8>, x<operand9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldr x<operand10>, [x1, #80] // @slothy:reads=[field_buffers]
    ubfx x<digit_digit0>, x<operand0>, #0, #28
    ubfx x<digit_digit1>, x<operand0>, #28, #28
    extr x<digit_digit2>, x<operand1>, x<operand0>, #56
    and x<digit_digit2>, x<digit_digit2>, #0xfffffff
    ubfx x<digit_digit3>, x<operand1>, #20, #28
    extr x<digit_digit4>, x<operand2>, x<operand1>, #48
    and x<digit_digit4>, x<digit_digit4>, #0xfffffff
    ubfx x<digit_digit5>, x<operand2>, #12, #28
    extr x<digit_digit6>, x<operand3>, x<operand2>, #40
    and x<digit_digit6>, x<digit_digit6>, #0xfffffff
    ubfx x<digit_digit7>, x<operand3>, #4, #28
    ubfx x<digit_digit8>, x<operand3>, #32, #28
    extr x<digit_digit9>, x<operand4>, x<operand3>, #60
    and x<digit_digit9>, x<digit_digit9>, #0xfffffff
    ubfx x<digit_digit10>, x<operand4>, #24, #28
    extr x<digit_digit11>, x<operand5>, x<operand4>, #52
    and x<digit_digit11>, x<digit_digit11>, #0xfffffff
    ubfx x<digit_digit12>, x<operand5>, #16, #28
    extr x<digit_digit13>, x<operand6>, x<operand5>, #44
    and x<digit_digit13>, x<digit_digit13>, #0xfffffff
    ubfx x<digit_digit14>, x<operand6>, #8, #28
    ubfx x<digit_digit15>, x<operand6>, #36, #28
    ubfx x<digit_digit16>, x<operand7>, #0, #28
    ubfx x<digit_digit17>, x<operand7>, #28, #28
    extr x<digit_digit18>, x<operand8>, x<operand7>, #56
    and x<digit_digit18>, x<digit_digit18>, #0xfffffff
    ubfx x<digit_digit19>, x<operand8>, #20, #28
    extr x<digit_digit20>, x<operand9>, x<operand8>, #48
    and x<digit_digit20>, x<digit_digit20>, #0xfffffff
    ubfx x<digit_digit21>, x<operand9>, #12, #28
    extr x<digit_digit22>, x<operand10>, x<operand9>, #40
    and x<digit_digit22>, x<digit_digit22>, #0xfffffff
    ubfx x<digit_digit23>, x<operand10>, #4, #27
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
    ldp x<factor0>, x<factor1>, [x2, #88] // @slothy:reads=[field_buffers]
    ldp x<factor2>, x<factor3>, [x2, #104] // @slothy:reads=[field_buffers]
    ldp x<factor4>, x<factor5>, [x2, #120] // @slothy:reads=[field_buffers]
    ldp x<factor6>, x<factor7>, [x2, #136] // @slothy:reads=[field_buffers]
    ldp x<factor8>, x<factor9>, [x2, #152] // @slothy:reads=[field_buffers]
    ldr x<factor10>, [x2, #168] // @slothy:reads=[field_buffers]
    ldp x<other0>, x<other1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<other2>, x<other3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<other4>, x<other5>, [x2, #32] // @slothy:reads=[field_buffers]
    ldp x<other6>, x<other7>, [x2, #48] // @slothy:reads=[field_buffers]
    ldp x<other8>, x<other9>, [x2, #64] // @slothy:reads=[field_buffers]
    ldr x<other10>, [x2, #80] // @slothy:reads=[field_buffers]
    mov x<lift_top>, #0x22000000
    subs x<factor0>, x<factor0>, #2
    sbcs x<factor1>, x<factor1>, xzr
    sbcs x<factor2>, x<factor2>, xzr
    sbcs x<factor3>, x<factor3>, xzr
    sbcs x<factor4>, x<factor4>, xzr
    sbcs x<factor5>, x<factor5>, xzr
    sbcs x<factor6>, x<factor6>, xzr
    sbcs x<factor7>, x<factor7>, xzr
    sbcs x<factor8>, x<factor8>, xzr
    sbcs x<factor9>, x<factor9>, xzr
    sbc x<factor10>, x<factor10>, xzr
    add x<factor10>, x<factor10>, x<lift_top>
    subs x<factor0>, x<factor0>, x<other0>
    sbcs x<factor1>, x<factor1>, x<other1>
    sbcs x<factor2>, x<factor2>, x<other2>
    sbcs x<factor3>, x<factor3>, x<other3>
    sbcs x<factor4>, x<factor4>, x<other4>
    sbcs x<factor5>, x<factor5>, x<other5>
    sbcs x<factor6>, x<factor6>, x<other6>
    sbcs x<factor7>, x<factor7>, x<other7>
    sbcs x<factor8>, x<factor8>, x<other8>
    sbcs x<factor9>, x<factor9>, x<other9>
    sbc x<factor10>, x<factor10>, x<other10>
    ubfx x<digit_digit0>, x<factor0>, #0, #28
    ubfx x<digit_digit1>, x<factor0>, #28, #28
    extr x<digit_digit2>, x<factor1>, x<factor0>, #56
    and x<digit_digit2>, x<digit_digit2>, #0xfffffff
    ubfx x<digit_digit3>, x<factor1>, #20, #28
    extr x<digit_digit4>, x<factor2>, x<factor1>, #48
    and x<digit_digit4>, x<digit_digit4>, #0xfffffff
    ubfx x<digit_digit5>, x<factor2>, #12, #28
    extr x<digit_digit6>, x<factor3>, x<factor2>, #40
    and x<digit_digit6>, x<digit_digit6>, #0xfffffff
    ubfx x<digit_digit7>, x<factor3>, #4, #28
    ubfx x<digit_digit8>, x<factor3>, #32, #28
    extr x<digit_digit9>, x<factor4>, x<factor3>, #60
    and x<digit_digit9>, x<digit_digit9>, #0xfffffff
    ubfx x<digit_digit10>, x<factor4>, #24, #28
    extr x<digit_digit11>, x<factor5>, x<factor4>, #52
    and x<digit_digit11>, x<digit_digit11>, #0xfffffff
    ubfx x<digit_digit12>, x<factor5>, #16, #28
    extr x<digit_digit13>, x<factor6>, x<factor5>, #44
    and x<digit_digit13>, x<digit_digit13>, #0xfffffff
    ubfx x<digit_digit14>, x<factor6>, #8, #28
    ubfx x<digit_digit15>, x<factor6>, #36, #28
    ubfx x<digit_digit16>, x<factor7>, #0, #28
    ubfx x<digit_digit17>, x<factor7>, #28, #28
    extr x<digit_digit18>, x<factor8>, x<factor7>, #56
    and x<digit_digit18>, x<digit_digit18>, #0xfffffff
    ubfx x<digit_digit19>, x<factor8>, #20, #28
    extr x<digit_digit20>, x<factor9>, x<factor8>, #48
    and x<digit_digit20>, x<digit_digit20>, #0xfffffff
    ubfx x<digit_digit21>, x<factor9>, #12, #28
    extr x<digit_digit22>, x<factor10>, x<factor9>, #40
    and x<digit_digit22>, x<digit_digit22>, #0xfffffff
    ubfx x<digit_digit23>, x<factor10>, #4, #27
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
    // Convolve radix-2^28 columns 0 and 1.
    umull v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right0>.s[0]
    ext v<neon_rotated>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right0>.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    mov x<product0>, x<neon_chunk>
    // Convolve radix-2^28 columns 2 and 3.
    umull2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[0]
    ext v<neon_rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right0>.s[2]
    ext v<neon_rotated>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right0>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product0>, x<product0>, x<neon_chunk>, lsl #56
    lsr x<product1>, x<neon_chunk>, #8
    // Convolve radix-2^28 columns 4 and 5.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product1>, x<product1>, x<neon_chunk>, lsl #48
    lsr x<product2>, x<neon_chunk>, #16
    // Convolve radix-2^28 columns 6 and 7.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product2>, x<product2>, x<neon_chunk>, lsl #40
    lsr x<product3>, x<neon_chunk>, #24
    // Convolve radix-2^28 columns 8 and 9.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product3>, x<product3>, x<neon_chunk>, lsl #32
    lsr x<product4>, x<neon_chunk>, #32
    // Convolve radix-2^28 columns 10 and 11.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product4>, x<product4>, x<neon_chunk>, lsl #24
    lsr x<product5>, x<neon_chunk>, #40
    // Convolve radix-2^28 columns 12 and 13.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product5>, x<product5>, x<neon_chunk>, lsl #16
    lsr x<product6>, x<neon_chunk>, #48
    // Convolve radix-2^28 columns 14 and 15.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product6>, x<product6>, x<neon_chunk>, lsl #8
    // Convolve radix-2^28 columns 16 and 17.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    mov x<product7>, x<neon_chunk>
    // Convolve radix-2^28 columns 18 and 19.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product7>, x<product7>, x<neon_chunk>, lsl #56
    lsr x<product8>, x<neon_chunk>, #8
    // Convolve radix-2^28 columns 20 and 21.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product8>, x<product8>, x<neon_chunk>, lsl #48
    lsr x<product9>, x<neon_chunk>, #16
    // Convolve radix-2^28 columns 22 and 23.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product9>, x<product9>, x<neon_chunk>, lsl #40
    lsr x<product10>, x<neon_chunk>, #24
    // Convolve radix-2^28 columns 24 and 25.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product10>, x<product10>, x<neon_chunk>, lsl #32
    lsr x<product11>, x<neon_chunk>, #32
    // Convolve radix-2^28 columns 26 and 27.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product11>, x<product11>, x<neon_chunk>, lsl #24
    lsr x<product12>, x<neon_chunk>, #40
    // Convolve radix-2^28 columns 28 and 29.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product12>, x<product12>, x<neon_chunk>, lsl #16
    lsr x<product13>, x<neon_chunk>, #48
    // Convolve radix-2^28 columns 30 and 31.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product13>, x<product13>, x<neon_chunk>, lsl #8
    // Convolve radix-2^28 columns 32 and 33.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    mov x<product14>, x<neon_chunk>
    // Convolve radix-2^28 columns 34 and 35.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product14>, x<product14>, x<neon_chunk>, lsl #56
    lsr x<product15>, x<neon_chunk>, #8
    // Convolve radix-2^28 columns 36 and 37.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product15>, x<product15>, x<neon_chunk>, lsl #48
    lsr x<product16>, x<neon_chunk>, #16
    // Convolve radix-2^28 columns 38 and 39.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product16>, x<product16>, x<neon_chunk>, lsl #40
    lsr x<product17>, x<neon_chunk>, #24
    // Convolve radix-2^28 columns 40 and 41.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product17>, x<product17>, x<neon_chunk>, lsl #32
    lsr x<product18>, x<neon_chunk>, #32
    // Convolve radix-2^28 columns 42 and 43.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product18>, x<product18>, x<neon_chunk>, lsl #24
    lsr x<product19>, x<neon_chunk>, #40
    // Convolve radix-2^28 columns 44 and 45.
    ext v<neon_rotated>.16b, v<neon_left5>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right5>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right5>.s[2]
    umlal v<neon_sum0>.2d, v<neon_rotated>.2s, v<neon_right5>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #28
    and x<neon_chunk>, x<neon_even>, #0xfffffff
    bfi x<neon_chunk>, x<neon_odd>, #28, #28
    lsr x<neon_carry>, x<neon_odd>, #28
    orr x<product19>, x<product19>, x<neon_chunk>, lsl #16
    lsr x<product20>, x<neon_chunk>, #48
    // Convolve radix-2^28 columns 46 and 47.
    umull2 v<neon_sum0>.2d, v<neon_rotated>.4s, v<neon_right5>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    orr x<product20>, x<product20>, x<neon_even>, lsl #8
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
    mov x<modulus_top_plus_one>, #0x11000000

    // W = 2^64, R = W^11 and p = 285212672*W^10 - 1.
    // m = ((T mod R)*(1+285212672*W^10)) mod R. The carry from its top word is e.
    mul x<partial_mont>, x<product0>, x<modulus_top_plus_one>
    adds x<product10>, x<product10>, x<partial_mont>
    // U = (T + m*p)/R = (T >> 704) + floor(285212672*m/W) + e.
    mul x<partial_mont>, x<product1>, x<modulus_top_plus_one>
    adcs x<product11>, x<product11>, x<partial_mont>
    mul x<partial_mont>, x<product2>, x<modulus_top_plus_one>
    adcs x<product12>, x<product12>, x<partial_mont>
    mul x<partial_mont>, x<product3>, x<modulus_top_plus_one>
    adcs x<product13>, x<product13>, x<partial_mont>
    mul x<partial_mont>, x<product4>, x<modulus_top_plus_one>
    adcs x<product14>, x<product14>, x<partial_mont>
    mul x<partial_mont>, x<product5>, x<modulus_top_plus_one>
    adcs x<product15>, x<product15>, x<partial_mont>
    mul x<partial_mont>, x<product6>, x<modulus_top_plus_one>
    adcs x<product16>, x<product16>, x<partial_mont>
    mul x<partial_mont>, x<product7>, x<modulus_top_plus_one>
    adcs x<product17>, x<product17>, x<partial_mont>
    mul x<partial_mont>, x<product8>, x<modulus_top_plus_one>
    adcs x<product18>, x<product18>, x<partial_mont>
    mul x<partial_mont>, x<product9>, x<modulus_top_plus_one>
    adcs x<product19>, x<product19>, x<partial_mont>
    mul x<partial_mont>, x<product10>, x<modulus_top_plus_one>
    adcs x<product20>, x<product20>, x<partial_mont>
    adc x<result_top>, xzr, xzr
    // Add the upper halves.
    umulh x<partial_mont>, x<product0>, x<modulus_top_plus_one>
    adds x<product11>, x<product11>, x<partial_mont>
    umulh x<partial_mont>, x<product1>, x<modulus_top_plus_one>
    adcs x<product12>, x<product12>, x<partial_mont>
    umulh x<partial_mont>, x<product2>, x<modulus_top_plus_one>
    adcs x<product13>, x<product13>, x<partial_mont>
    umulh x<partial_mont>, x<product3>, x<modulus_top_plus_one>
    adcs x<product14>, x<product14>, x<partial_mont>
    umulh x<partial_mont>, x<product4>, x<modulus_top_plus_one>
    adcs x<product15>, x<product15>, x<partial_mont>
    umulh x<partial_mont>, x<product5>, x<modulus_top_plus_one>
    adcs x<product16>, x<product16>, x<partial_mont>
    umulh x<partial_mont>, x<product6>, x<modulus_top_plus_one>
    adcs x<product17>, x<product17>, x<partial_mont>
    umulh x<partial_mont>, x<product7>, x<modulus_top_plus_one>
    adcs x<product18>, x<product18>, x<partial_mont>
    umulh x<partial_mont>, x<product8>, x<modulus_top_plus_one>
    adcs x<product19>, x<product19>, x<partial_mont>
    umulh x<partial_mont>, x<product9>, x<modulus_top_plus_one>
    adcs x<product20>, x<product20>, x<partial_mont>
    umulh x<partial_mont>, x<product10>, x<modulus_top_plus_one>
    adc x<result_top>, x<result_top>, x<partial_mont>
    str q11, [x0, #0] // @slothy:writes=[field_buffers]
    str q12, [x0, #16] // @slothy:writes=[field_buffers]
    str q13, [x0, #32] // @slothy:writes=[field_buffers]
    str q14, [x0, #48] // @slothy:writes=[field_buffers]
    str q15, [x0, #64] // @slothy:writes=[field_buffers]
    stp x<product11>, x<product12>, [x0, #88] // @slothy:writes=[field_buffers]
    stp x<product13>, x<product14>, [x0, #104] // @slothy:writes=[field_buffers]
    stp x<product15>, x<product16>, [x0, #120] // @slothy:writes=[field_buffers]
    stp x<product17>, x<product18>, [x0, #136] // @slothy:writes=[field_buffers]
    stp x<product19>, x<product20>, [x0, #152] // @slothy:writes=[field_buffers]
    umov x<last_real>, v16.d[0]
    str x<last_real>, [x0, #80] // @slothy:writes=[field_buffers]
    str x<result_top>, [x0, #168] // @slothy:writes=[field_buffers]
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
.size fe17t2p664m1_xp2a1_montmul_ulazy2p_ulazy2p, .-fe17t2p664m1_xp2a1_montmul_ulazy2p_ulazy2p
.section .note.GNU-stack,"",%progbits
