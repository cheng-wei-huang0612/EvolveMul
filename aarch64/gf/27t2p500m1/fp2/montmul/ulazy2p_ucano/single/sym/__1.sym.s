// @id: gf_fp2_27t2p500m1_xp2a1_montmul_ulazy2p_ucano__1
// @tags: fp2, montgomery, ulazy2p-ucano, radix30, fmov-pack
// @parent: gf_fp2_27t2p500m1_xp2a1_montmul_ulazy2p_ucano__0
// @note: Use 17 radix-30 digits and reuse the odd-aligned vectors throughout each convolution.

// x0 = out, x1 = a, x2 = b. Eight little-endian words per coefficient. Inputs are in [0,2p), outputs in [0,p), and R = 2^512.
.text
.p2align 6
.global fe27t2p500m1_xp2a1_montmul_ulazy2p_ucano
.type fe27t2p500m1_xp2a1_montmul_ulazy2p_ucano, %function
fe27t2p500m1_xp2a1_montmul_ulazy2p_ucano:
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
    ldp x<factor0>, x<factor1>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<factor2>, x<factor3>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<factor4>, x<factor5>, [x1, #96] // @slothy:reads=[field_buffers]
    ldp x<factor6>, x<factor7>, [x1, #112] // @slothy:reads=[field_buffers]
    ubfx x<digit_digit0>, x<factor0>, #0, #30
    ubfx x<digit_digit1>, x<factor0>, #30, #30
    extr x<digit_digit2>, x<factor1>, x<factor0>, #60
    and x<digit_digit2>, x<digit_digit2>, #0x3fffffff
    ubfx x<digit_digit3>, x<factor1>, #26, #30
    extr x<digit_digit4>, x<factor2>, x<factor1>, #56
    and x<digit_digit4>, x<digit_digit4>, #0x3fffffff
    ubfx x<digit_digit5>, x<factor2>, #22, #30
    extr x<digit_digit6>, x<factor3>, x<factor2>, #52
    and x<digit_digit6>, x<digit_digit6>, #0x3fffffff
    ubfx x<digit_digit7>, x<factor3>, #18, #30
    extr x<digit_digit8>, x<factor4>, x<factor3>, #48
    and x<digit_digit8>, x<digit_digit8>, #0x3fffffff
    ubfx x<digit_digit9>, x<factor4>, #14, #30
    extr x<digit_digit10>, x<factor5>, x<factor4>, #44
    and x<digit_digit10>, x<digit_digit10>, #0x3fffffff
    ubfx x<digit_digit11>, x<factor5>, #10, #30
    extr x<digit_digit12>, x<factor6>, x<factor5>, #40
    and x<digit_digit12>, x<digit_digit12>, #0x3fffffff
    ubfx x<digit_digit13>, x<factor6>, #6, #30
    extr x<digit_digit14>, x<factor7>, x<factor6>, #36
    and x<digit_digit14>, x<digit_digit14>, #0x3fffffff
    ubfx x<digit_digit15>, x<factor7>, #2, #30
    ubfx x<digit_digit16>, x<factor7>, #32, #27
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
    movi v<neon_left4>.16b, #0
    ins v<neon_left4>.d[0], x<digit_digit16>
    ldp x<factor0>, x<factor1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<factor2>, x<factor3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<factor4>, x<factor5>, [x2, #32] // @slothy:reads=[field_buffers]
    ldp x<factor6>, x<factor7>, [x2, #48] // @slothy:reads=[field_buffers]
    ldp x<factor_imag0>, x<factor_imag1>, [x2, #64] // @slothy:reads=[field_buffers]
    ldp x<factor_imag2>, x<factor_imag3>, [x2, #80] // @slothy:reads=[field_buffers]
    ldp x<factor_imag4>, x<factor_imag5>, [x2, #96] // @slothy:reads=[field_buffers]
    ldp x<factor_imag6>, x<factor_imag7>, [x2, #112] // @slothy:reads=[field_buffers]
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
    subs x<factor0>, x<factor0>, x<factor_imag0>
    sbcs x<factor1>, x<factor1>, x<factor_imag1>
    sbcs x<factor2>, x<factor2>, x<factor_imag2>
    sbcs x<factor3>, x<factor3>, x<factor_imag3>
    sbcs x<factor4>, x<factor4>, x<factor_imag4>
    sbcs x<factor5>, x<factor5>, x<factor_imag5>
    sbcs x<factor6>, x<factor6>, x<factor_imag6>
    sbc x<factor7>, x<factor7>, x<factor_imag7>
    ubfx x<digit_digit0>, x<factor0>, #0, #30
    ubfx x<digit_digit1>, x<factor0>, #30, #30
    extr x<digit_digit2>, x<factor1>, x<factor0>, #60
    and x<digit_digit2>, x<digit_digit2>, #0x3fffffff
    ubfx x<digit_digit3>, x<factor1>, #26, #30
    extr x<digit_digit4>, x<factor2>, x<factor1>, #56
    and x<digit_digit4>, x<digit_digit4>, #0x3fffffff
    ubfx x<digit_digit5>, x<factor2>, #22, #30
    extr x<digit_digit6>, x<factor3>, x<factor2>, #52
    and x<digit_digit6>, x<digit_digit6>, #0x3fffffff
    ubfx x<digit_digit7>, x<factor3>, #18, #30
    extr x<digit_digit8>, x<factor4>, x<factor3>, #48
    and x<digit_digit8>, x<digit_digit8>, #0x3fffffff
    ubfx x<digit_digit9>, x<factor4>, #14, #30
    extr x<digit_digit10>, x<factor5>, x<factor4>, #44
    and x<digit_digit10>, x<digit_digit10>, #0x3fffffff
    ubfx x<digit_digit11>, x<factor5>, #10, #30
    extr x<digit_digit12>, x<factor6>, x<factor5>, #40
    and x<digit_digit12>, x<digit_digit12>, #0x3fffffff
    ubfx x<digit_digit13>, x<factor6>, #6, #30
    extr x<digit_digit14>, x<factor7>, x<factor6>, #36
    and x<digit_digit14>, x<digit_digit14>, #0x3fffffff
    ubfx x<digit_digit15>, x<factor7>, #2, #30
    ubfx x<digit_digit16>, x<factor7>, #32, #27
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
    movi v<neon_right4>.16b, #0
    ins v<neon_right4>.d[0], x<digit_digit16>
    movi v<neon_zero>.16b, #0
    ext v<neon_first>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    ext v<neon_shift0>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    ext v<neon_shift1>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    ext v<neon_shift2>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    ext v<neon_shift3>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    mov x<neon_carry>, #0

    // Widened convolution columns 0 and 1.
    umull v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right0>.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    mov x<product0>, x<neon_chunk>

    // Widened convolution columns 2 and 3.
    umull2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right0>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product0>, x<product0>, x<neon_chunk>, lsl #60
    lsr x<product1>, x<neon_chunk>, #4

    // Widened convolution columns 4 and 5.
    umull v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right1>.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product1>, x<product1>, x<neon_chunk>, lsl #56
    lsr x<product2>, x<neon_chunk>, #8

    // Widened convolution columns 6 and 7.
    umull2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right1>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product2>, x<product2>, x<neon_chunk>, lsl #52
    lsr x<product3>, x<neon_chunk>, #12

    // Widened convolution columns 8 and 9.
    umull v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right0>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right1>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right2>.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product3>, x<product3>, x<neon_chunk>, lsl #48
    lsr x<product4>, x<neon_chunk>, #16

    // Widened convolution columns 10 and 11.
    umull2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right0>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right1>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right2>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product4>, x<product4>, x<neon_chunk>, lsl #44
    lsr x<product5>, x<neon_chunk>, #20

    // Widened convolution columns 12 and 13.
    umull v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right0>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right2>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right3>.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product5>, x<product5>, x<neon_chunk>, lsl #40
    lsr x<product6>, x<neon_chunk>, #24

    // Widened convolution columns 14 and 15.
    umull2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right0>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right2>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right3>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product6>, x<product6>, x<neon_chunk>, lsl #36
    lsr x<product7>, x<neon_chunk>, #28

    // Widened convolution columns 16 and 17.
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right0>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right1>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right2>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right3>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right4>.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product7>, x<product7>, x<neon_chunk>, lsl #32
    lsr x<product8>, x<neon_chunk>, #32

    // Widened convolution columns 18 and 19.
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right0>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right1>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right2>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right3>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right4>.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product8>, x<product8>, x<neon_chunk>, lsl #28
    lsr x<product9>, x<neon_chunk>, #36

    // Widened convolution columns 20 and 21.
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right1>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right2>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right3>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right4>.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product9>, x<product9>, x<neon_chunk>, lsl #24
    lsr x<product10>, x<neon_chunk>, #40

    // Widened convolution columns 22 and 23.
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right1>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right2>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right3>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right4>.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product10>, x<product10>, x<neon_chunk>, lsl #20
    lsr x<product11>, x<neon_chunk>, #44

    // Widened convolution columns 24 and 25.
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right2>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right3>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right4>.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product11>, x<product11>, x<neon_chunk>, lsl #16
    lsr x<product12>, x<neon_chunk>, #48

    // Widened convolution columns 26 and 27.
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right2>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right3>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right4>.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product12>, x<product12>, x<neon_chunk>, lsl #12
    lsr x<product13>, x<neon_chunk>, #52

    // Widened convolution columns 28 and 29.
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right3>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right4>.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product13>, x<product13>, x<neon_chunk>, lsl #8
    lsr x<product14>, x<neon_chunk>, #56

    // Widened convolution columns 30 and 31.
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right3>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right4>.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product14>, x<product14>, x<neon_chunk>, lsl #4

    // Widened convolution columns 32 and 33.
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right4>.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    mov x<product15>, x<neon_even>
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
    ldp x<factor0>, x<factor1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<factor2>, x<factor3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<factor4>, x<factor5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<factor6>, x<factor7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<factor_imag0>, x<factor_imag1>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<factor_imag2>, x<factor_imag3>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<factor_imag4>, x<factor_imag5>, [x1, #96] // @slothy:reads=[field_buffers]
    ldp x<factor_imag6>, x<factor_imag7>, [x1, #112] // @slothy:reads=[field_buffers]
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
    subs x<factor0>, x<factor0>, x<factor_imag0>
    sbcs x<factor1>, x<factor1>, x<factor_imag1>
    sbcs x<factor2>, x<factor2>, x<factor_imag2>
    sbcs x<factor3>, x<factor3>, x<factor_imag3>
    sbcs x<factor4>, x<factor4>, x<factor_imag4>
    sbcs x<factor5>, x<factor5>, x<factor_imag5>
    sbcs x<factor6>, x<factor6>, x<factor_imag6>
    sbc x<factor7>, x<factor7>, x<factor_imag7>
    ubfx x<digit_digit0>, x<factor0>, #0, #30
    ubfx x<digit_digit1>, x<factor0>, #30, #30
    extr x<digit_digit2>, x<factor1>, x<factor0>, #60
    and x<digit_digit2>, x<digit_digit2>, #0x3fffffff
    ubfx x<digit_digit3>, x<factor1>, #26, #30
    extr x<digit_digit4>, x<factor2>, x<factor1>, #56
    and x<digit_digit4>, x<digit_digit4>, #0x3fffffff
    ubfx x<digit_digit5>, x<factor2>, #22, #30
    extr x<digit_digit6>, x<factor3>, x<factor2>, #52
    and x<digit_digit6>, x<digit_digit6>, #0x3fffffff
    ubfx x<digit_digit7>, x<factor3>, #18, #30
    extr x<digit_digit8>, x<factor4>, x<factor3>, #48
    and x<digit_digit8>, x<digit_digit8>, #0x3fffffff
    ubfx x<digit_digit9>, x<factor4>, #14, #30
    extr x<digit_digit10>, x<factor5>, x<factor4>, #44
    and x<digit_digit10>, x<digit_digit10>, #0x3fffffff
    ubfx x<digit_digit11>, x<factor5>, #10, #30
    extr x<digit_digit12>, x<factor6>, x<factor5>, #40
    and x<digit_digit12>, x<digit_digit12>, #0x3fffffff
    ubfx x<digit_digit13>, x<factor6>, #6, #30
    extr x<digit_digit14>, x<factor7>, x<factor6>, #36
    and x<digit_digit14>, x<digit_digit14>, #0x3fffffff
    ubfx x<digit_digit15>, x<factor7>, #2, #30
    ubfx x<digit_digit16>, x<factor7>, #32, #27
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
    movi v<neon_left4>.16b, #0
    ins v<neon_left4>.d[0], x<digit_digit16>
    ldp x<factor0>, x<factor1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<factor2>, x<factor3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<factor4>, x<factor5>, [x2, #32] // @slothy:reads=[field_buffers]
    ldp x<factor6>, x<factor7>, [x2, #48] // @slothy:reads=[field_buffers]
    ubfx x<digit_digit0>, x<factor0>, #0, #30
    ubfx x<digit_digit1>, x<factor0>, #30, #30
    extr x<digit_digit2>, x<factor1>, x<factor0>, #60
    and x<digit_digit2>, x<digit_digit2>, #0x3fffffff
    ubfx x<digit_digit3>, x<factor1>, #26, #30
    extr x<digit_digit4>, x<factor2>, x<factor1>, #56
    and x<digit_digit4>, x<digit_digit4>, #0x3fffffff
    ubfx x<digit_digit5>, x<factor2>, #22, #30
    extr x<digit_digit6>, x<factor3>, x<factor2>, #52
    and x<digit_digit6>, x<digit_digit6>, #0x3fffffff
    ubfx x<digit_digit7>, x<factor3>, #18, #30
    extr x<digit_digit8>, x<factor4>, x<factor3>, #48
    and x<digit_digit8>, x<digit_digit8>, #0x3fffffff
    ubfx x<digit_digit9>, x<factor4>, #14, #30
    extr x<digit_digit10>, x<factor5>, x<factor4>, #44
    and x<digit_digit10>, x<digit_digit10>, #0x3fffffff
    ubfx x<digit_digit11>, x<factor5>, #10, #30
    extr x<digit_digit12>, x<factor6>, x<factor5>, #40
    and x<digit_digit12>, x<digit_digit12>, #0x3fffffff
    ubfx x<digit_digit13>, x<factor6>, #6, #30
    extr x<digit_digit14>, x<factor7>, x<factor6>, #36
    and x<digit_digit14>, x<digit_digit14>, #0x3fffffff
    ubfx x<digit_digit15>, x<factor7>, #2, #30
    ubfx x<digit_digit16>, x<factor7>, #32, #27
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
    movi v<neon_right4>.16b, #0
    ins v<neon_right4>.d[0], x<digit_digit16>
    movi v<neon_zero>.16b, #0
    ext v<neon_first>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    ext v<neon_shift0>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    ext v<neon_shift1>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    ext v<neon_shift2>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    ext v<neon_shift3>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    mov x<neon_carry>, #0

    // Widened convolution columns 0 and 1.
    umull v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right0>.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    mov x<product0>, x<neon_chunk>

    // Widened convolution columns 2 and 3.
    umull2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right0>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product0>, x<product0>, x<neon_chunk>, lsl #60
    lsr x<product1>, x<neon_chunk>, #4

    // Widened convolution columns 4 and 5.
    umull v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right1>.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product1>, x<product1>, x<neon_chunk>, lsl #56
    lsr x<product2>, x<neon_chunk>, #8

    // Widened convolution columns 6 and 7.
    umull2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right1>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product2>, x<product2>, x<neon_chunk>, lsl #52
    lsr x<product3>, x<neon_chunk>, #12

    // Widened convolution columns 8 and 9.
    umull v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right0>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right1>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right2>.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product3>, x<product3>, x<neon_chunk>, lsl #48
    lsr x<product4>, x<neon_chunk>, #16

    // Widened convolution columns 10 and 11.
    umull2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right0>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right1>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right2>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product4>, x<product4>, x<neon_chunk>, lsl #44
    lsr x<product5>, x<neon_chunk>, #20

    // Widened convolution columns 12 and 13.
    umull v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right0>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right2>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right3>.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product5>, x<product5>, x<neon_chunk>, lsl #40
    lsr x<product6>, x<neon_chunk>, #24

    // Widened convolution columns 14 and 15.
    umull2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right0>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right2>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right3>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product6>, x<product6>, x<neon_chunk>, lsl #36
    lsr x<product7>, x<neon_chunk>, #28

    // Widened convolution columns 16 and 17.
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right0>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right1>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right2>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right3>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right4>.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product7>, x<product7>, x<neon_chunk>, lsl #32
    lsr x<product8>, x<neon_chunk>, #32

    // Widened convolution columns 18 and 19.
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right0>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right1>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right2>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right3>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right4>.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product8>, x<product8>, x<neon_chunk>, lsl #28
    lsr x<product9>, x<neon_chunk>, #36

    // Widened convolution columns 20 and 21.
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right1>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right2>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right3>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right4>.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product9>, x<product9>, x<neon_chunk>, lsl #24
    lsr x<product10>, x<neon_chunk>, #40

    // Widened convolution columns 22 and 23.
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right1>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right2>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right3>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right4>.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product10>, x<product10>, x<neon_chunk>, lsl #20
    lsr x<product11>, x<neon_chunk>, #44

    // Widened convolution columns 24 and 25.
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right2>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right3>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right4>.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product11>, x<product11>, x<neon_chunk>, lsl #16
    lsr x<product12>, x<neon_chunk>, #48

    // Widened convolution columns 26 and 27.
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right2>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right3>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right4>.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product12>, x<product12>, x<neon_chunk>, lsl #12
    lsr x<product13>, x<neon_chunk>, #52

    // Widened convolution columns 28 and 29.
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right3>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right4>.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product13>, x<product13>, x<neon_chunk>, lsl #8
    lsr x<product14>, x<neon_chunk>, #56

    // Widened convolution columns 30 and 31.
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right3>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right4>.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product14>, x<product14>, x<neon_chunk>, lsl #4

    // Widened convolution columns 32 and 33.
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right4>.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    mov x<product15>, x<neon_even>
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
    // Add the upper halves and bias U by one for the final subtraction.
    umulh x<partial_mont>, x<product0>, x<modulus_top_plus_one>
    add x<partial_mont>, x<partial_mont>, #1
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

    // If S >= 121597189939003392*2^448, subtract 121597189939003392*2^448. Otherwise restore X = S-1.
    cmp x<product15>, x<modulus_top_plus_one>
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    sbcs x<product8>, x<product8>, xzr
    sbcs x<product9>, x<product9>, xzr
    sbcs x<product10>, x<product10>, xzr
    sbcs x<product11>, x<product11>, xzr
    sbcs x<product12>, x<product12>, xzr
    sbcs x<product13>, x<product13>, xzr
    sbcs x<product14>, x<product14>, xzr
    sbc x<product15>, x<product15>, xzr
    sub x<product15>, x<product15>, x<top_correction>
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
    ldp x<factor0>, x<factor1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<factor2>, x<factor3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<factor4>, x<factor5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<factor6>, x<factor7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<factor_imag0>, x<factor_imag1>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<factor_imag2>, x<factor_imag3>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<factor_imag4>, x<factor_imag5>, [x1, #96] // @slothy:reads=[field_buffers]
    ldp x<factor_imag6>, x<factor_imag7>, [x1, #112] // @slothy:reads=[field_buffers]
    adds x<factor0>, x<factor0>, x<factor_imag0>
    adcs x<factor1>, x<factor1>, x<factor_imag1>
    adcs x<factor2>, x<factor2>, x<factor_imag2>
    adcs x<factor3>, x<factor3>, x<factor_imag3>
    adcs x<factor4>, x<factor4>, x<factor_imag4>
    adcs x<factor5>, x<factor5>, x<factor_imag5>
    adcs x<factor6>, x<factor6>, x<factor_imag6>
    adc x<factor7>, x<factor7>, x<factor_imag7>
    ubfx x<digit_digit0>, x<factor0>, #0, #30
    ubfx x<digit_digit1>, x<factor0>, #30, #30
    extr x<digit_digit2>, x<factor1>, x<factor0>, #60
    and x<digit_digit2>, x<digit_digit2>, #0x3fffffff
    ubfx x<digit_digit3>, x<factor1>, #26, #30
    extr x<digit_digit4>, x<factor2>, x<factor1>, #56
    and x<digit_digit4>, x<digit_digit4>, #0x3fffffff
    ubfx x<digit_digit5>, x<factor2>, #22, #30
    extr x<digit_digit6>, x<factor3>, x<factor2>, #52
    and x<digit_digit6>, x<digit_digit6>, #0x3fffffff
    ubfx x<digit_digit7>, x<factor3>, #18, #30
    extr x<digit_digit8>, x<factor4>, x<factor3>, #48
    and x<digit_digit8>, x<digit_digit8>, #0x3fffffff
    ubfx x<digit_digit9>, x<factor4>, #14, #30
    extr x<digit_digit10>, x<factor5>, x<factor4>, #44
    and x<digit_digit10>, x<digit_digit10>, #0x3fffffff
    ubfx x<digit_digit11>, x<factor5>, #10, #30
    extr x<digit_digit12>, x<factor6>, x<factor5>, #40
    and x<digit_digit12>, x<digit_digit12>, #0x3fffffff
    ubfx x<digit_digit13>, x<factor6>, #6, #30
    extr x<digit_digit14>, x<factor7>, x<factor6>, #36
    and x<digit_digit14>, x<digit_digit14>, #0x3fffffff
    ubfx x<digit_digit15>, x<factor7>, #2, #30
    ubfx x<digit_digit16>, x<factor7>, #32, #27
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
    movi v<neon_left4>.16b, #0
    ins v<neon_left4>.d[0], x<digit_digit16>
    ldp x<factor0>, x<factor1>, [x2, #64] // @slothy:reads=[field_buffers]
    ldp x<factor2>, x<factor3>, [x2, #80] // @slothy:reads=[field_buffers]
    ldp x<factor4>, x<factor5>, [x2, #96] // @slothy:reads=[field_buffers]
    ldp x<factor6>, x<factor7>, [x2, #112] // @slothy:reads=[field_buffers]
    ubfx x<digit_digit0>, x<factor0>, #0, #30
    ubfx x<digit_digit1>, x<factor0>, #30, #30
    extr x<digit_digit2>, x<factor1>, x<factor0>, #60
    and x<digit_digit2>, x<digit_digit2>, #0x3fffffff
    ubfx x<digit_digit3>, x<factor1>, #26, #30
    extr x<digit_digit4>, x<factor2>, x<factor1>, #56
    and x<digit_digit4>, x<digit_digit4>, #0x3fffffff
    ubfx x<digit_digit5>, x<factor2>, #22, #30
    extr x<digit_digit6>, x<factor3>, x<factor2>, #52
    and x<digit_digit6>, x<digit_digit6>, #0x3fffffff
    ubfx x<digit_digit7>, x<factor3>, #18, #30
    extr x<digit_digit8>, x<factor4>, x<factor3>, #48
    and x<digit_digit8>, x<digit_digit8>, #0x3fffffff
    ubfx x<digit_digit9>, x<factor4>, #14, #30
    extr x<digit_digit10>, x<factor5>, x<factor4>, #44
    and x<digit_digit10>, x<digit_digit10>, #0x3fffffff
    ubfx x<digit_digit11>, x<factor5>, #10, #30
    extr x<digit_digit12>, x<factor6>, x<factor5>, #40
    and x<digit_digit12>, x<digit_digit12>, #0x3fffffff
    ubfx x<digit_digit13>, x<factor6>, #6, #30
    extr x<digit_digit14>, x<factor7>, x<factor6>, #36
    and x<digit_digit14>, x<digit_digit14>, #0x3fffffff
    ubfx x<digit_digit15>, x<factor7>, #2, #30
    ubfx x<digit_digit16>, x<factor7>, #32, #27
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
    movi v<neon_right4>.16b, #0
    ins v<neon_right4>.d[0], x<digit_digit16>
    movi v<neon_zero>.16b, #0
    ext v<neon_first>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    ext v<neon_shift0>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    ext v<neon_shift1>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    ext v<neon_shift2>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    ext v<neon_shift3>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    mov x<neon_carry>, #0

    // Widened convolution columns 0 and 1.
    umull v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right0>.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    mov x<product0>, x<neon_chunk>

    // Widened convolution columns 2 and 3.
    umull2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right0>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product0>, x<product0>, x<neon_chunk>, lsl #60
    lsr x<product1>, x<neon_chunk>, #4

    // Widened convolution columns 4 and 5.
    umull v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right1>.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product1>, x<product1>, x<neon_chunk>, lsl #56
    lsr x<product2>, x<neon_chunk>, #8

    // Widened convolution columns 6 and 7.
    umull2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right1>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product2>, x<product2>, x<neon_chunk>, lsl #52
    lsr x<product3>, x<neon_chunk>, #12

    // Widened convolution columns 8 and 9.
    umull v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right0>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right1>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right2>.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product3>, x<product3>, x<neon_chunk>, lsl #48
    lsr x<product4>, x<neon_chunk>, #16

    // Widened convolution columns 10 and 11.
    umull2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right0>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right1>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right2>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product4>, x<product4>, x<neon_chunk>, lsl #44
    lsr x<product5>, x<neon_chunk>, #20

    // Widened convolution columns 12 and 13.
    umull v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right0>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right2>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right3>.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product5>, x<product5>, x<neon_chunk>, lsl #40
    lsr x<product6>, x<neon_chunk>, #24

    // Widened convolution columns 14 and 15.
    umull2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right0>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right2>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right3>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product6>, x<product6>, x<neon_chunk>, lsl #36
    lsr x<product7>, x<neon_chunk>, #28

    // Widened convolution columns 16 and 17.
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right0>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right1>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right2>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right3>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right4>.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product7>, x<product7>, x<neon_chunk>, lsl #32
    lsr x<product8>, x<neon_chunk>, #32

    // Widened convolution columns 18 and 19.
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right0>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right1>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right2>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right3>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right4>.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product8>, x<product8>, x<neon_chunk>, lsl #28
    lsr x<product9>, x<neon_chunk>, #36

    // Widened convolution columns 20 and 21.
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right1>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right2>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right3>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right4>.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product9>, x<product9>, x<neon_chunk>, lsl #24
    lsr x<product10>, x<neon_chunk>, #40

    // Widened convolution columns 22 and 23.
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right1>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right2>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right3>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right4>.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product10>, x<product10>, x<neon_chunk>, lsl #20
    lsr x<product11>, x<neon_chunk>, #44

    // Widened convolution columns 24 and 25.
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right2>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right3>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right4>.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product11>, x<product11>, x<neon_chunk>, lsl #16
    lsr x<product12>, x<neon_chunk>, #48

    // Widened convolution columns 26 and 27.
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right2>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right3>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right4>.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product12>, x<product12>, x<neon_chunk>, lsl #12
    lsr x<product13>, x<neon_chunk>, #52

    // Widened convolution columns 28 and 29.
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right3>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right4>.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product13>, x<product13>, x<neon_chunk>, lsl #8
    lsr x<product14>, x<neon_chunk>, #56

    // Widened convolution columns 30 and 31.
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right3>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right4>.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product14>, x<product14>, x<neon_chunk>, lsl #4

    // Widened convolution columns 32 and 33.
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right4>.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    mov x<product15>, x<neon_even>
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
    // Add the upper halves and bias U by one for the final subtraction.
    umulh x<partial_mont>, x<product0>, x<modulus_top_plus_one>
    add x<partial_mont>, x<partial_mont>, #1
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

    // If S >= 121597189939003392*2^448, subtract 121597189939003392*2^448. Otherwise restore X = S-1.
    cmp x<product15>, x<modulus_top_plus_one>
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    sbcs x<product8>, x<product8>, xzr
    sbcs x<product9>, x<product9>, xzr
    sbcs x<product10>, x<product10>, xzr
    sbcs x<product11>, x<product11>, xzr
    sbcs x<product12>, x<product12>, xzr
    sbcs x<product13>, x<product13>, xzr
    sbcs x<product14>, x<product14>, xzr
    sbc x<product15>, x<product15>, xzr
    sub x<product15>, x<product15>, x<top_correction>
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
.size fe27t2p500m1_xp2a1_montmul_ulazy2p_ucano, .-fe27t2p500m1_xp2a1_montmul_ulazy2p_ucano
.section .note.GNU-stack,"",%progbits
