// @id: gf_fp2_4x_27t2p500m1_xp2a1_modmul__0
// @tags: fp2, batch, karatsuba, neon, radix30, canonical, fmov-pack
// @parent: gf_fp2_27t2p500m1_xp2a1_modmul__0
// @note: Four contiguous 505-bit Fp2 products with one callee-save wrapper and a fixed public loop count.

// x0 = out, x1 = a, x2 = b. Operands and results are canonical.
.text
.p2align 6
.global fe27t2p500m1_xp2a1_mul4
.type fe27t2p500m1_xp2a1_mul4, %function
fe27t2p500m1_xp2a1_mul4:
    stp x19, x20, [sp, #-112]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
    stp d8, d9, [sp, #80]
    stp d10, d11, [sp, #96]
    mov x25, #4
.Lfp2_mul4_loop:
slothy_zone0_begin:
    // z0 = a0*b0 mod q.
    ldp x<input0>, x<input1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<input2>, x<input3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<input4>, x<input5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<input6>, x<input7>, [x1, #48] // @slothy:reads=[field_buffers]
    ubfx x<digit_digit0>, x<input0>, #0, #30
    ubfx x<digit_digit1>, x<input0>, #30, #30
    extr x<digit_digit2>, x<input1>, x<input0>, #60
    and x<digit_digit2>, x<digit_digit2>, #0x3fffffff
    ubfx x<digit_digit3>, x<input1>, #26, #30
    extr x<digit_digit4>, x<input2>, x<input1>, #56
    and x<digit_digit4>, x<digit_digit4>, #0x3fffffff
    ubfx x<digit_digit5>, x<input2>, #22, #30
    extr x<digit_digit6>, x<input3>, x<input2>, #52
    and x<digit_digit6>, x<digit_digit6>, #0x3fffffff
    ubfx x<digit_digit7>, x<input3>, #18, #30
    extr x<digit_digit8>, x<input4>, x<input3>, #48
    and x<digit_digit8>, x<digit_digit8>, #0x3fffffff
    ubfx x<digit_digit9>, x<input4>, #14, #30
    extr x<digit_digit10>, x<input5>, x<input4>, #44
    and x<digit_digit10>, x<digit_digit10>, #0x3fffffff
    ubfx x<digit_digit11>, x<input5>, #10, #30
    extr x<digit_digit12>, x<input6>, x<input5>, #40
    and x<digit_digit12>, x<digit_digit12>, #0x3fffffff
    ubfx x<digit_digit13>, x<input6>, #6, #30
    extr x<digit_digit14>, x<input7>, x<input6>, #36
    and x<digit_digit14>, x<digit_digit14>, #0x3fffffff
    ubfx x<digit_digit15>, x<input7>, #2, #30
    ubfx x<digit_digit16>, x<input7>, #32, #25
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
    ldp x<input0>, x<input1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<input2>, x<input3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<input4>, x<input5>, [x2, #32] // @slothy:reads=[field_buffers]
    ldp x<input6>, x<input7>, [x2, #48] // @slothy:reads=[field_buffers]
    ubfx x<digit_digit0>, x<input0>, #0, #30
    ubfx x<digit_digit1>, x<input0>, #30, #30
    extr x<digit_digit2>, x<input1>, x<input0>, #60
    and x<digit_digit2>, x<digit_digit2>, #0x3fffffff
    ubfx x<digit_digit3>, x<input1>, #26, #30
    extr x<digit_digit4>, x<input2>, x<input1>, #56
    and x<digit_digit4>, x<digit_digit4>, #0x3fffffff
    ubfx x<digit_digit5>, x<input2>, #22, #30
    extr x<digit_digit6>, x<input3>, x<input2>, #52
    and x<digit_digit6>, x<digit_digit6>, #0x3fffffff
    ubfx x<digit_digit7>, x<input3>, #18, #30
    extr x<digit_digit8>, x<input4>, x<input3>, #48
    and x<digit_digit8>, x<digit_digit8>, #0x3fffffff
    ubfx x<digit_digit9>, x<input4>, #14, #30
    extr x<digit_digit10>, x<input5>, x<input4>, #44
    and x<digit_digit10>, x<digit_digit10>, #0x3fffffff
    ubfx x<digit_digit11>, x<input5>, #10, #30
    extr x<digit_digit12>, x<input6>, x<input5>, #40
    and x<digit_digit12>, x<digit_digit12>, #0x3fffffff
    ubfx x<digit_digit13>, x<input6>, #6, #30
    extr x<digit_digit14>, x<input7>, x<input6>, #36
    and x<digit_digit14>, x<digit_digit14>, #0x3fffffff
    ubfx x<digit_digit15>, x<input7>, #2, #30
    ubfx x<digit_digit16>, x<input7>, #32, #25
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
    umull2 v<neon_sum1>.2d, v<neon_shift0>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift0>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right1>.s[0]
    umlal v<neon_sum1>.2d, v<neon_first>.2s, v<neon_right1>.s[1]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    umull v<neon_sum1>.2d, v<neon_shift1>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[2]
    umlal2 v<neon_sum1>.2d, v<neon_shift0>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum1>.2d, v<neon_shift0>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right1>.s[2]
    umlal v<neon_sum1>.2d, v<neon_first>.2s, v<neon_right1>.s[3]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    umull2 v<neon_sum1>.2d, v<neon_shift1>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift1>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right1>.s[0]
    umlal2 v<neon_sum1>.2d, v<neon_shift0>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift0>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right2>.s[0]
    umlal v<neon_sum1>.2d, v<neon_first>.2s, v<neon_right2>.s[1]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    umull v<neon_sum1>.2d, v<neon_shift2>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right0>.s[2]
    umlal2 v<neon_sum1>.2d, v<neon_shift1>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum1>.2d, v<neon_shift1>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right1>.s[2]
    umlal2 v<neon_sum1>.2d, v<neon_shift0>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum1>.2d, v<neon_shift0>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right2>.s[2]
    umlal v<neon_sum1>.2d, v<neon_first>.2s, v<neon_right2>.s[3]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    umull2 v<neon_sum1>.2d, v<neon_shift2>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift2>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[0]
    umlal2 v<neon_sum1>.2d, v<neon_shift1>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift1>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right2>.s[0]
    umlal2 v<neon_sum1>.2d, v<neon_shift0>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift0>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right3>.s[0]
    umlal v<neon_sum1>.2d, v<neon_first>.2s, v<neon_right3>.s[1]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    umull v<neon_sum1>.2d, v<neon_shift3>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right0>.s[2]
    umlal2 v<neon_sum1>.2d, v<neon_shift2>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum1>.2d, v<neon_shift2>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[2]
    umlal2 v<neon_sum1>.2d, v<neon_shift1>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum1>.2d, v<neon_shift1>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right2>.s[2]
    umlal2 v<neon_sum1>.2d, v<neon_shift0>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum1>.2d, v<neon_shift0>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right3>.s[2]
    umlal v<neon_sum1>.2d, v<neon_first>.2s, v<neon_right3>.s[3]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    umull2 v<neon_sum1>.2d, v<neon_shift3>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift3>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right1>.s[0]
    umlal2 v<neon_sum1>.2d, v<neon_shift2>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift2>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right2>.s[0]
    umlal2 v<neon_sum1>.2d, v<neon_shift1>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift1>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right3>.s[0]
    umlal2 v<neon_sum1>.2d, v<neon_shift0>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift0>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right4>.s[0]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    umull2 v<neon_sum1>.2d, v<neon_shift3>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum1>.2d, v<neon_shift3>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right1>.s[2]
    umlal2 v<neon_sum1>.2d, v<neon_shift2>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum1>.2d, v<neon_shift2>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right2>.s[2]
    umlal2 v<neon_sum1>.2d, v<neon_shift1>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum1>.2d, v<neon_shift1>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right3>.s[2]
    umlal2 v<neon_sum1>.2d, v<neon_shift0>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right4>.s[0]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    umull2 v<neon_sum1>.2d, v<neon_shift3>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift3>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right2>.s[0]
    umlal2 v<neon_sum1>.2d, v<neon_shift2>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift2>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right3>.s[0]
    umlal2 v<neon_sum1>.2d, v<neon_shift1>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift1>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right4>.s[0]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    umull2 v<neon_sum1>.2d, v<neon_shift3>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum1>.2d, v<neon_shift3>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right2>.s[2]
    umlal2 v<neon_sum1>.2d, v<neon_shift2>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum1>.2d, v<neon_shift2>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right3>.s[2]
    umlal2 v<neon_sum1>.2d, v<neon_shift1>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right4>.s[0]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    umull2 v<neon_sum1>.2d, v<neon_shift3>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift3>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right3>.s[0]
    umlal2 v<neon_sum1>.2d, v<neon_shift2>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift2>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right4>.s[0]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    umull2 v<neon_sum1>.2d, v<neon_shift3>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum1>.2d, v<neon_shift3>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right3>.s[2]
    umlal2 v<neon_sum1>.2d, v<neon_shift2>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right4>.s[0]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    umull2 v<neon_sum1>.2d, v<neon_shift3>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift3>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right4>.s[0]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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

    // Divide the high part above bit 500 by 27 in radix 2^58.
    mov x<reciprocal>, #0xb426
    movk x<reciprocal>, #0xd097, lsl #16
    movk x<reciprocal>, #0x425e, lsl #32
    movk x<reciprocal>, #0x97b, lsl #48
    mov x<divisor>, #27
    mov x<remainder>, #0
    ubfx x<dividend>, x<product15>, #4, #46
    orr x<dividend>, x<dividend>, x<remainder>, lsl #58
    umulh x<quotient_digit8>, x<dividend>, x<reciprocal>
    msub x<remainder>, x<quotient_digit8>, x<divisor>, x<dividend>
    extr x<dividend>, x<product15>, x<product14>, #10
    and x<dividend>, x<dividend>, #0x3ffffffffffffff
    orr x<dividend>, x<dividend>, x<remainder>, lsl #58
    umulh x<quotient_digit7>, x<dividend>, x<reciprocal>
    msub x<remainder>, x<quotient_digit7>, x<divisor>, x<dividend>
    extr x<dividend>, x<product14>, x<product13>, #16
    and x<dividend>, x<dividend>, #0x3ffffffffffffff
    orr x<dividend>, x<dividend>, x<remainder>, lsl #58
    umulh x<quotient_digit6>, x<dividend>, x<reciprocal>
    msub x<remainder>, x<quotient_digit6>, x<divisor>, x<dividend>
    extr x<dividend>, x<product13>, x<product12>, #22
    and x<dividend>, x<dividend>, #0x3ffffffffffffff
    orr x<dividend>, x<dividend>, x<remainder>, lsl #58
    umulh x<quotient_digit5>, x<dividend>, x<reciprocal>
    msub x<remainder>, x<quotient_digit5>, x<divisor>, x<dividend>
    extr x<dividend>, x<product12>, x<product11>, #28
    and x<dividend>, x<dividend>, #0x3ffffffffffffff
    orr x<dividend>, x<dividend>, x<remainder>, lsl #58
    umulh x<quotient_digit4>, x<dividend>, x<reciprocal>
    msub x<remainder>, x<quotient_digit4>, x<divisor>, x<dividend>
    extr x<dividend>, x<product11>, x<product10>, #34
    and x<dividend>, x<dividend>, #0x3ffffffffffffff
    orr x<dividend>, x<dividend>, x<remainder>, lsl #58
    umulh x<quotient_digit3>, x<dividend>, x<reciprocal>
    msub x<remainder>, x<quotient_digit3>, x<divisor>, x<dividend>
    extr x<dividend>, x<product10>, x<product9>, #40
    and x<dividend>, x<dividend>, #0x3ffffffffffffff
    orr x<dividend>, x<dividend>, x<remainder>, lsl #58
    umulh x<quotient_digit2>, x<dividend>, x<reciprocal>
    msub x<remainder>, x<quotient_digit2>, x<divisor>, x<dividend>
    extr x<dividend>, x<product9>, x<product8>, #46
    and x<dividend>, x<dividend>, #0x3ffffffffffffff
    orr x<dividend>, x<dividend>, x<remainder>, lsl #58
    umulh x<quotient_digit1>, x<dividend>, x<reciprocal>
    msub x<remainder>, x<quotient_digit1>, x<divisor>, x<dividend>
    extr x<dividend>, x<product8>, x<product7>, #52
    and x<dividend>, x<dividend>, #0x3ffffffffffffff
    orr x<dividend>, x<dividend>, x<remainder>, lsl #58
    umulh x<quotient_digit0>, x<dividend>, x<reciprocal>
    msub x<remainder>, x<quotient_digit0>, x<divisor>, x<dividend>
    mov x<quotient0>, x<quotient_digit0>
    orr x<quotient0>, x<quotient0>, x<quotient_digit1>, lsl #58
    lsr x<quotient1>, x<quotient_digit1>, #6
    orr x<quotient1>, x<quotient1>, x<quotient_digit2>, lsl #52
    lsr x<quotient2>, x<quotient_digit2>, #12
    orr x<quotient2>, x<quotient2>, x<quotient_digit3>, lsl #46
    lsr x<quotient3>, x<quotient_digit3>, #18
    orr x<quotient3>, x<quotient3>, x<quotient_digit4>, lsl #40
    lsr x<quotient4>, x<quotient_digit4>, #24
    orr x<quotient4>, x<quotient4>, x<quotient_digit5>, lsl #34
    lsr x<quotient5>, x<quotient_digit5>, #30
    orr x<quotient5>, x<quotient5>, x<quotient_digit6>, lsl #28
    lsr x<quotient6>, x<quotient_digit6>, #36
    orr x<quotient6>, x<quotient6>, x<quotient_digit7>, lsl #22
    lsr x<quotient7>, x<quotient_digit7>, #42
    orr x<quotient7>, x<quotient7>, x<quotient_digit8>, lsl #16

    // Combine T mod (q+1) with T / (q+1), since q+1 is 1 modulo q.
    and x<product7>, x<product7>, #0xfffffffffffff
    orr x<product7>, x<product7>, x<remainder>, lsl #52
    adds x<product0>, x<product0>, x<quotient0>
    adcs x<product1>, x<product1>, x<quotient1>
    adcs x<product2>, x<product2>, x<quotient2>
    adcs x<product3>, x<product3>, x<quotient3>
    adcs x<product4>, x<product4>, x<quotient4>
    adcs x<product5>, x<product5>, x<quotient5>
    adcs x<product6>, x<product6>, x<quotient6>
    adc x<product7>, x<product7>, x<quotient7>
    adds x<reduced0>, x<product0>, #1
    adcs x<reduced1>, x<product1>, xzr
    adcs x<reduced2>, x<product2>, xzr
    adcs x<reduced3>, x<product3>, xzr
    adcs x<reduced4>, x<product4>, xzr
    adcs x<reduced5>, x<product5>, xzr
    adcs x<reduced6>, x<product6>, xzr
    adc x<reduced7>, x<product7>, xzr
    mov x<modulus_top_plus_one>, #0x1b0000000000000
    subs x<reduced7>, x<reduced7>, x<modulus_top_plus_one>
    csel x<product0>, x<reduced0>, x<product0>, cs
    csel x<product1>, x<reduced1>, x<product1>, cs
    csel x<product2>, x<reduced2>, x<product2>, cs
    csel x<product3>, x<reduced3>, x<product3>, cs
    csel x<product4>, x<reduced4>, x<product4>, cs
    csel x<product5>, x<reduced5>, x<product5>, cs
    csel x<product6>, x<reduced6>, x<product6>, cs
    csel x<product7>, x<reduced7>, x<product7>, cs
    fmov d20, x<product0>
    ins v20.d[1], x<product1>
    fmov d21, x<product2>
    ins v21.d[1], x<product3>
    fmov d22, x<product4>
    ins v22.d[1], x<product5>
    fmov d23, x<product6>
    ins v23.d[1], x<product7>
slothy_zone0_end:

slothy_zone1_begin:
    // z1 = a1*b1 mod q. Keep z0-z1 and z0+z1 in fixed vector pairs.
    ldp x<input0>, x<input1>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<input2>, x<input3>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<input4>, x<input5>, [x1, #96] // @slothy:reads=[field_buffers]
    ldp x<input6>, x<input7>, [x1, #112] // @slothy:reads=[field_buffers]
    ubfx x<digit_digit0>, x<input0>, #0, #30
    ubfx x<digit_digit1>, x<input0>, #30, #30
    extr x<digit_digit2>, x<input1>, x<input0>, #60
    and x<digit_digit2>, x<digit_digit2>, #0x3fffffff
    ubfx x<digit_digit3>, x<input1>, #26, #30
    extr x<digit_digit4>, x<input2>, x<input1>, #56
    and x<digit_digit4>, x<digit_digit4>, #0x3fffffff
    ubfx x<digit_digit5>, x<input2>, #22, #30
    extr x<digit_digit6>, x<input3>, x<input2>, #52
    and x<digit_digit6>, x<digit_digit6>, #0x3fffffff
    ubfx x<digit_digit7>, x<input3>, #18, #30
    extr x<digit_digit8>, x<input4>, x<input3>, #48
    and x<digit_digit8>, x<digit_digit8>, #0x3fffffff
    ubfx x<digit_digit9>, x<input4>, #14, #30
    extr x<digit_digit10>, x<input5>, x<input4>, #44
    and x<digit_digit10>, x<digit_digit10>, #0x3fffffff
    ubfx x<digit_digit11>, x<input5>, #10, #30
    extr x<digit_digit12>, x<input6>, x<input5>, #40
    and x<digit_digit12>, x<digit_digit12>, #0x3fffffff
    ubfx x<digit_digit13>, x<input6>, #6, #30
    extr x<digit_digit14>, x<input7>, x<input6>, #36
    and x<digit_digit14>, x<digit_digit14>, #0x3fffffff
    ubfx x<digit_digit15>, x<input7>, #2, #30
    ubfx x<digit_digit16>, x<input7>, #32, #25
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
    ldp x<input0>, x<input1>, [x2, #64] // @slothy:reads=[field_buffers]
    ldp x<input2>, x<input3>, [x2, #80] // @slothy:reads=[field_buffers]
    ldp x<input4>, x<input5>, [x2, #96] // @slothy:reads=[field_buffers]
    ldp x<input6>, x<input7>, [x2, #112] // @slothy:reads=[field_buffers]
    ubfx x<digit_digit0>, x<input0>, #0, #30
    ubfx x<digit_digit1>, x<input0>, #30, #30
    extr x<digit_digit2>, x<input1>, x<input0>, #60
    and x<digit_digit2>, x<digit_digit2>, #0x3fffffff
    ubfx x<digit_digit3>, x<input1>, #26, #30
    extr x<digit_digit4>, x<input2>, x<input1>, #56
    and x<digit_digit4>, x<digit_digit4>, #0x3fffffff
    ubfx x<digit_digit5>, x<input2>, #22, #30
    extr x<digit_digit6>, x<input3>, x<input2>, #52
    and x<digit_digit6>, x<digit_digit6>, #0x3fffffff
    ubfx x<digit_digit7>, x<input3>, #18, #30
    extr x<digit_digit8>, x<input4>, x<input3>, #48
    and x<digit_digit8>, x<digit_digit8>, #0x3fffffff
    ubfx x<digit_digit9>, x<input4>, #14, #30
    extr x<digit_digit10>, x<input5>, x<input4>, #44
    and x<digit_digit10>, x<digit_digit10>, #0x3fffffff
    ubfx x<digit_digit11>, x<input5>, #10, #30
    extr x<digit_digit12>, x<input6>, x<input5>, #40
    and x<digit_digit12>, x<digit_digit12>, #0x3fffffff
    ubfx x<digit_digit13>, x<input6>, #6, #30
    extr x<digit_digit14>, x<input7>, x<input6>, #36
    and x<digit_digit14>, x<digit_digit14>, #0x3fffffff
    ubfx x<digit_digit15>, x<input7>, #2, #30
    ubfx x<digit_digit16>, x<input7>, #32, #25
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
    umull2 v<neon_sum1>.2d, v<neon_shift0>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift0>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right1>.s[0]
    umlal v<neon_sum1>.2d, v<neon_first>.2s, v<neon_right1>.s[1]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    umull v<neon_sum1>.2d, v<neon_shift1>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[2]
    umlal2 v<neon_sum1>.2d, v<neon_shift0>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum1>.2d, v<neon_shift0>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right1>.s[2]
    umlal v<neon_sum1>.2d, v<neon_first>.2s, v<neon_right1>.s[3]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    umull2 v<neon_sum1>.2d, v<neon_shift1>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift1>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right1>.s[0]
    umlal2 v<neon_sum1>.2d, v<neon_shift0>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift0>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right2>.s[0]
    umlal v<neon_sum1>.2d, v<neon_first>.2s, v<neon_right2>.s[1]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    umull v<neon_sum1>.2d, v<neon_shift2>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right0>.s[2]
    umlal2 v<neon_sum1>.2d, v<neon_shift1>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum1>.2d, v<neon_shift1>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right1>.s[2]
    umlal2 v<neon_sum1>.2d, v<neon_shift0>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum1>.2d, v<neon_shift0>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right2>.s[2]
    umlal v<neon_sum1>.2d, v<neon_first>.2s, v<neon_right2>.s[3]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    umull2 v<neon_sum1>.2d, v<neon_shift2>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift2>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[0]
    umlal2 v<neon_sum1>.2d, v<neon_shift1>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift1>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right2>.s[0]
    umlal2 v<neon_sum1>.2d, v<neon_shift0>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift0>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right3>.s[0]
    umlal v<neon_sum1>.2d, v<neon_first>.2s, v<neon_right3>.s[1]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    umull v<neon_sum1>.2d, v<neon_shift3>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right0>.s[2]
    umlal2 v<neon_sum1>.2d, v<neon_shift2>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum1>.2d, v<neon_shift2>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[2]
    umlal2 v<neon_sum1>.2d, v<neon_shift1>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum1>.2d, v<neon_shift1>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right2>.s[2]
    umlal2 v<neon_sum1>.2d, v<neon_shift0>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum1>.2d, v<neon_shift0>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right3>.s[2]
    umlal v<neon_sum1>.2d, v<neon_first>.2s, v<neon_right3>.s[3]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    umull2 v<neon_sum1>.2d, v<neon_shift3>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift3>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right1>.s[0]
    umlal2 v<neon_sum1>.2d, v<neon_shift2>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift2>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right2>.s[0]
    umlal2 v<neon_sum1>.2d, v<neon_shift1>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift1>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right3>.s[0]
    umlal2 v<neon_sum1>.2d, v<neon_shift0>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift0>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right4>.s[0]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    umull2 v<neon_sum1>.2d, v<neon_shift3>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum1>.2d, v<neon_shift3>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right1>.s[2]
    umlal2 v<neon_sum1>.2d, v<neon_shift2>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum1>.2d, v<neon_shift2>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right2>.s[2]
    umlal2 v<neon_sum1>.2d, v<neon_shift1>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum1>.2d, v<neon_shift1>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right3>.s[2]
    umlal2 v<neon_sum1>.2d, v<neon_shift0>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right4>.s[0]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    umull2 v<neon_sum1>.2d, v<neon_shift3>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift3>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right2>.s[0]
    umlal2 v<neon_sum1>.2d, v<neon_shift2>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift2>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right3>.s[0]
    umlal2 v<neon_sum1>.2d, v<neon_shift1>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift1>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right4>.s[0]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    umull2 v<neon_sum1>.2d, v<neon_shift3>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum1>.2d, v<neon_shift3>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right2>.s[2]
    umlal2 v<neon_sum1>.2d, v<neon_shift2>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum1>.2d, v<neon_shift2>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right3>.s[2]
    umlal2 v<neon_sum1>.2d, v<neon_shift1>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right4>.s[0]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    umull2 v<neon_sum1>.2d, v<neon_shift3>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift3>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right3>.s[0]
    umlal2 v<neon_sum1>.2d, v<neon_shift2>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift2>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right4>.s[0]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    umull2 v<neon_sum1>.2d, v<neon_shift3>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum1>.2d, v<neon_shift3>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right3>.s[2]
    umlal2 v<neon_sum1>.2d, v<neon_shift2>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right4>.s[0]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    umull2 v<neon_sum1>.2d, v<neon_shift3>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift3>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right4>.s[0]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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

    // Divide the high part above bit 500 by 27 in radix 2^58.
    mov x<reciprocal>, #0xb426
    movk x<reciprocal>, #0xd097, lsl #16
    movk x<reciprocal>, #0x425e, lsl #32
    movk x<reciprocal>, #0x97b, lsl #48
    mov x<divisor>, #27
    mov x<remainder>, #0
    ubfx x<dividend>, x<product15>, #4, #46
    orr x<dividend>, x<dividend>, x<remainder>, lsl #58
    umulh x<quotient_digit8>, x<dividend>, x<reciprocal>
    msub x<remainder>, x<quotient_digit8>, x<divisor>, x<dividend>
    extr x<dividend>, x<product15>, x<product14>, #10
    and x<dividend>, x<dividend>, #0x3ffffffffffffff
    orr x<dividend>, x<dividend>, x<remainder>, lsl #58
    umulh x<quotient_digit7>, x<dividend>, x<reciprocal>
    msub x<remainder>, x<quotient_digit7>, x<divisor>, x<dividend>
    extr x<dividend>, x<product14>, x<product13>, #16
    and x<dividend>, x<dividend>, #0x3ffffffffffffff
    orr x<dividend>, x<dividend>, x<remainder>, lsl #58
    umulh x<quotient_digit6>, x<dividend>, x<reciprocal>
    msub x<remainder>, x<quotient_digit6>, x<divisor>, x<dividend>
    extr x<dividend>, x<product13>, x<product12>, #22
    and x<dividend>, x<dividend>, #0x3ffffffffffffff
    orr x<dividend>, x<dividend>, x<remainder>, lsl #58
    umulh x<quotient_digit5>, x<dividend>, x<reciprocal>
    msub x<remainder>, x<quotient_digit5>, x<divisor>, x<dividend>
    extr x<dividend>, x<product12>, x<product11>, #28
    and x<dividend>, x<dividend>, #0x3ffffffffffffff
    orr x<dividend>, x<dividend>, x<remainder>, lsl #58
    umulh x<quotient_digit4>, x<dividend>, x<reciprocal>
    msub x<remainder>, x<quotient_digit4>, x<divisor>, x<dividend>
    extr x<dividend>, x<product11>, x<product10>, #34
    and x<dividend>, x<dividend>, #0x3ffffffffffffff
    orr x<dividend>, x<dividend>, x<remainder>, lsl #58
    umulh x<quotient_digit3>, x<dividend>, x<reciprocal>
    msub x<remainder>, x<quotient_digit3>, x<divisor>, x<dividend>
    extr x<dividend>, x<product10>, x<product9>, #40
    and x<dividend>, x<dividend>, #0x3ffffffffffffff
    orr x<dividend>, x<dividend>, x<remainder>, lsl #58
    umulh x<quotient_digit2>, x<dividend>, x<reciprocal>
    msub x<remainder>, x<quotient_digit2>, x<divisor>, x<dividend>
    extr x<dividend>, x<product9>, x<product8>, #46
    and x<dividend>, x<dividend>, #0x3ffffffffffffff
    orr x<dividend>, x<dividend>, x<remainder>, lsl #58
    umulh x<quotient_digit1>, x<dividend>, x<reciprocal>
    msub x<remainder>, x<quotient_digit1>, x<divisor>, x<dividend>
    extr x<dividend>, x<product8>, x<product7>, #52
    and x<dividend>, x<dividend>, #0x3ffffffffffffff
    orr x<dividend>, x<dividend>, x<remainder>, lsl #58
    umulh x<quotient_digit0>, x<dividend>, x<reciprocal>
    msub x<remainder>, x<quotient_digit0>, x<divisor>, x<dividend>
    mov x<quotient0>, x<quotient_digit0>
    orr x<quotient0>, x<quotient0>, x<quotient_digit1>, lsl #58
    lsr x<quotient1>, x<quotient_digit1>, #6
    orr x<quotient1>, x<quotient1>, x<quotient_digit2>, lsl #52
    lsr x<quotient2>, x<quotient_digit2>, #12
    orr x<quotient2>, x<quotient2>, x<quotient_digit3>, lsl #46
    lsr x<quotient3>, x<quotient_digit3>, #18
    orr x<quotient3>, x<quotient3>, x<quotient_digit4>, lsl #40
    lsr x<quotient4>, x<quotient_digit4>, #24
    orr x<quotient4>, x<quotient4>, x<quotient_digit5>, lsl #34
    lsr x<quotient5>, x<quotient_digit5>, #30
    orr x<quotient5>, x<quotient5>, x<quotient_digit6>, lsl #28
    lsr x<quotient6>, x<quotient_digit6>, #36
    orr x<quotient6>, x<quotient6>, x<quotient_digit7>, lsl #22
    lsr x<quotient7>, x<quotient_digit7>, #42
    orr x<quotient7>, x<quotient7>, x<quotient_digit8>, lsl #16

    // Combine T mod (q+1) with T / (q+1), since q+1 is 1 modulo q.
    and x<product7>, x<product7>, #0xfffffffffffff
    orr x<product7>, x<product7>, x<remainder>, lsl #52
    adds x<product0>, x<product0>, x<quotient0>
    adcs x<product1>, x<product1>, x<quotient1>
    adcs x<product2>, x<product2>, x<quotient2>
    adcs x<product3>, x<product3>, x<quotient3>
    adcs x<product4>, x<product4>, x<quotient4>
    adcs x<product5>, x<product5>, x<quotient5>
    adcs x<product6>, x<product6>, x<quotient6>
    adc x<product7>, x<product7>, x<quotient7>
    adds x<reduced0>, x<product0>, #1
    adcs x<reduced1>, x<product1>, xzr
    adcs x<reduced2>, x<product2>, xzr
    adcs x<reduced3>, x<product3>, xzr
    adcs x<reduced4>, x<product4>, xzr
    adcs x<reduced5>, x<product5>, xzr
    adcs x<reduced6>, x<product6>, xzr
    adc x<reduced7>, x<product7>, xzr
    mov x<modulus_top_plus_one>, #0x1b0000000000000
    subs x<reduced7>, x<reduced7>, x<modulus_top_plus_one>
    csel x<product0>, x<reduced0>, x<product0>, cs
    csel x<product1>, x<reduced1>, x<product1>, cs
    csel x<product2>, x<reduced2>, x<product2>, cs
    csel x<product3>, x<reduced3>, x<product3>, cs
    csel x<product4>, x<reduced4>, x<product4>, cs
    csel x<product5>, x<reduced5>, x<product5>, cs
    csel x<product6>, x<reduced6>, x<product6>, cs
    csel x<product7>, x<reduced7>, x<product7>, cs
    umov x<z00>, v20.d[0]
    umov x<z01>, v20.d[1]
    umov x<z02>, v21.d[0]
    umov x<z03>, v21.d[1]
    umov x<z04>, v22.d[0]
    umov x<z05>, v22.d[1]
    umov x<z06>, v23.d[0]
    umov x<z07>, v23.d[1]
    subs x<real0>, x<z00>, x<product0>
    sbcs x<real1>, x<z01>, x<product1>
    sbcs x<real2>, x<z02>, x<product2>
    sbcs x<real3>, x<z03>, x<product3>
    sbcs x<real4>, x<z04>, x<product4>
    sbcs x<real5>, x<z05>, x<product5>
    sbcs x<real6>, x<z06>, x<product6>
    sbcs x<real7>, x<z07>, x<product7>
    // A borrow requires adding q = (27 * 2^52) * 2^448 - 1.
    mov x<modulus_top_plus_one>, #0x1b0000000000000
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cc
    sbcs x<real0>, x<real0>, xzr
    sbcs x<real1>, x<real1>, xzr
    sbcs x<real2>, x<real2>, xzr
    sbcs x<real3>, x<real3>, xzr
    sbcs x<real4>, x<real4>, xzr
    sbcs x<real5>, x<real5>, xzr
    sbcs x<real6>, x<real6>, xzr
    sbc x<real7>, x<real7>, xzr
    add x<real7>, x<real7>, x<top_correction>
    fmov d24, x<real0>
    ins v24.d[1], x<real1>
    fmov d25, x<real2>
    ins v25.d[1], x<real3>
    fmov d26, x<real4>
    ins v26.d[1], x<real5>
    fmov d27, x<real6>
    ins v27.d[1], x<real7>
    // Reload z0 so only one recombination keeps GPR copies live at a time.
    umov x<z00>, v20.d[0]
    umov x<z01>, v20.d[1]
    umov x<z02>, v21.d[0]
    umov x<z03>, v21.d[1]
    umov x<z04>, v22.d[0]
    umov x<z05>, v22.d[1]
    umov x<z06>, v23.d[0]
    umov x<z07>, v23.d[1]
    adds x<diag_sum0>, x<z00>, x<product0>
    adcs x<diag_sum1>, x<z01>, x<product1>
    adcs x<diag_sum2>, x<z02>, x<product2>
    adcs x<diag_sum3>, x<z03>, x<product3>
    adcs x<diag_sum4>, x<z04>, x<product4>
    adcs x<diag_sum5>, x<z05>, x<product5>
    adcs x<diag_sum6>, x<z06>, x<product6>
    adc x<diag_sum7>, x<z07>, x<product7>
    adds x<reduced0>, x<diag_sum0>, #1
    adcs x<reduced1>, x<diag_sum1>, xzr
    adcs x<reduced2>, x<diag_sum2>, xzr
    adcs x<reduced3>, x<diag_sum3>, xzr
    adcs x<reduced4>, x<diag_sum4>, xzr
    adcs x<reduced5>, x<diag_sum5>, xzr
    adcs x<reduced6>, x<diag_sum6>, xzr
    adc x<reduced7>, x<diag_sum7>, xzr
    mov x<modulus_top_plus_one>, #0x1b0000000000000
    subs x<reduced7>, x<reduced7>, x<modulus_top_plus_one>
    csel x<diag_sum0>, x<reduced0>, x<diag_sum0>, cs
    csel x<diag_sum1>, x<reduced1>, x<diag_sum1>, cs
    csel x<diag_sum2>, x<reduced2>, x<diag_sum2>, cs
    csel x<diag_sum3>, x<reduced3>, x<diag_sum3>, cs
    csel x<diag_sum4>, x<reduced4>, x<diag_sum4>, cs
    csel x<diag_sum5>, x<reduced5>, x<diag_sum5>, cs
    csel x<diag_sum6>, x<reduced6>, x<diag_sum6>, cs
    csel x<diag_sum7>, x<reduced7>, x<diag_sum7>, cs
    fmov d20, x<diag_sum0>
    ins v20.d[1], x<diag_sum1>
    fmov d21, x<diag_sum2>
    ins v21.d[1], x<diag_sum3>
    fmov d22, x<diag_sum4>
    ins v22.d[1], x<diag_sum5>
    fmov d23, x<diag_sum6>
    ins v23.d[1], x<diag_sum7>
slothy_zone1_end:

slothy_zone2_begin:
    // Compute the product of canonical sums, then subtract z0+z1.
    ldp x<input_real0>, x<input_real1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<input_real2>, x<input_real3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<input_real4>, x<input_real5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<input_real6>, x<input_real7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<input_imag0>, x<input_imag1>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<input_imag2>, x<input_imag3>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<input_imag4>, x<input_imag5>, [x1, #96] // @slothy:reads=[field_buffers]
    ldp x<input_imag6>, x<input_imag7>, [x1, #112] // @slothy:reads=[field_buffers]
    adds x<input0>, x<input_real0>, x<input_imag0>
    adcs x<input1>, x<input_real1>, x<input_imag1>
    adcs x<input2>, x<input_real2>, x<input_imag2>
    adcs x<input3>, x<input_real3>, x<input_imag3>
    adcs x<input4>, x<input_real4>, x<input_imag4>
    adcs x<input5>, x<input_real5>, x<input_imag5>
    adcs x<input6>, x<input_real6>, x<input_imag6>
    adc x<input7>, x<input_real7>, x<input_imag7>
    adds x<reduced0>, x<input0>, #1
    adcs x<reduced1>, x<input1>, xzr
    adcs x<reduced2>, x<input2>, xzr
    adcs x<reduced3>, x<input3>, xzr
    adcs x<reduced4>, x<input4>, xzr
    adcs x<reduced5>, x<input5>, xzr
    adcs x<reduced6>, x<input6>, xzr
    adc x<reduced7>, x<input7>, xzr
    mov x<modulus_top_plus_one>, #0x1b0000000000000
    subs x<reduced7>, x<reduced7>, x<modulus_top_plus_one>
    csel x<input0>, x<reduced0>, x<input0>, cs
    csel x<input1>, x<reduced1>, x<input1>, cs
    csel x<input2>, x<reduced2>, x<input2>, cs
    csel x<input3>, x<reduced3>, x<input3>, cs
    csel x<input4>, x<reduced4>, x<input4>, cs
    csel x<input5>, x<reduced5>, x<input5>, cs
    csel x<input6>, x<reduced6>, x<input6>, cs
    csel x<input7>, x<reduced7>, x<input7>, cs
    ubfx x<digit_digit0>, x<input0>, #0, #30
    ubfx x<digit_digit1>, x<input0>, #30, #30
    extr x<digit_digit2>, x<input1>, x<input0>, #60
    and x<digit_digit2>, x<digit_digit2>, #0x3fffffff
    ubfx x<digit_digit3>, x<input1>, #26, #30
    extr x<digit_digit4>, x<input2>, x<input1>, #56
    and x<digit_digit4>, x<digit_digit4>, #0x3fffffff
    ubfx x<digit_digit5>, x<input2>, #22, #30
    extr x<digit_digit6>, x<input3>, x<input2>, #52
    and x<digit_digit6>, x<digit_digit6>, #0x3fffffff
    ubfx x<digit_digit7>, x<input3>, #18, #30
    extr x<digit_digit8>, x<input4>, x<input3>, #48
    and x<digit_digit8>, x<digit_digit8>, #0x3fffffff
    ubfx x<digit_digit9>, x<input4>, #14, #30
    extr x<digit_digit10>, x<input5>, x<input4>, #44
    and x<digit_digit10>, x<digit_digit10>, #0x3fffffff
    ubfx x<digit_digit11>, x<input5>, #10, #30
    extr x<digit_digit12>, x<input6>, x<input5>, #40
    and x<digit_digit12>, x<digit_digit12>, #0x3fffffff
    ubfx x<digit_digit13>, x<input6>, #6, #30
    extr x<digit_digit14>, x<input7>, x<input6>, #36
    and x<digit_digit14>, x<digit_digit14>, #0x3fffffff
    ubfx x<digit_digit15>, x<input7>, #2, #30
    ubfx x<digit_digit16>, x<input7>, #32, #25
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
    ldp x<input_real0>, x<input_real1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<input_real2>, x<input_real3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<input_real4>, x<input_real5>, [x2, #32] // @slothy:reads=[field_buffers]
    ldp x<input_real6>, x<input_real7>, [x2, #48] // @slothy:reads=[field_buffers]
    ldp x<input_imag0>, x<input_imag1>, [x2, #64] // @slothy:reads=[field_buffers]
    ldp x<input_imag2>, x<input_imag3>, [x2, #80] // @slothy:reads=[field_buffers]
    ldp x<input_imag4>, x<input_imag5>, [x2, #96] // @slothy:reads=[field_buffers]
    ldp x<input_imag6>, x<input_imag7>, [x2, #112] // @slothy:reads=[field_buffers]
    adds x<input0>, x<input_real0>, x<input_imag0>
    adcs x<input1>, x<input_real1>, x<input_imag1>
    adcs x<input2>, x<input_real2>, x<input_imag2>
    adcs x<input3>, x<input_real3>, x<input_imag3>
    adcs x<input4>, x<input_real4>, x<input_imag4>
    adcs x<input5>, x<input_real5>, x<input_imag5>
    adcs x<input6>, x<input_real6>, x<input_imag6>
    adc x<input7>, x<input_real7>, x<input_imag7>
    adds x<reduced0>, x<input0>, #1
    adcs x<reduced1>, x<input1>, xzr
    adcs x<reduced2>, x<input2>, xzr
    adcs x<reduced3>, x<input3>, xzr
    adcs x<reduced4>, x<input4>, xzr
    adcs x<reduced5>, x<input5>, xzr
    adcs x<reduced6>, x<input6>, xzr
    adc x<reduced7>, x<input7>, xzr
    mov x<modulus_top_plus_one>, #0x1b0000000000000
    subs x<reduced7>, x<reduced7>, x<modulus_top_plus_one>
    csel x<input0>, x<reduced0>, x<input0>, cs
    csel x<input1>, x<reduced1>, x<input1>, cs
    csel x<input2>, x<reduced2>, x<input2>, cs
    csel x<input3>, x<reduced3>, x<input3>, cs
    csel x<input4>, x<reduced4>, x<input4>, cs
    csel x<input5>, x<reduced5>, x<input5>, cs
    csel x<input6>, x<reduced6>, x<input6>, cs
    csel x<input7>, x<reduced7>, x<input7>, cs
    ubfx x<digit_digit0>, x<input0>, #0, #30
    ubfx x<digit_digit1>, x<input0>, #30, #30
    extr x<digit_digit2>, x<input1>, x<input0>, #60
    and x<digit_digit2>, x<digit_digit2>, #0x3fffffff
    ubfx x<digit_digit3>, x<input1>, #26, #30
    extr x<digit_digit4>, x<input2>, x<input1>, #56
    and x<digit_digit4>, x<digit_digit4>, #0x3fffffff
    ubfx x<digit_digit5>, x<input2>, #22, #30
    extr x<digit_digit6>, x<input3>, x<input2>, #52
    and x<digit_digit6>, x<digit_digit6>, #0x3fffffff
    ubfx x<digit_digit7>, x<input3>, #18, #30
    extr x<digit_digit8>, x<input4>, x<input3>, #48
    and x<digit_digit8>, x<digit_digit8>, #0x3fffffff
    ubfx x<digit_digit9>, x<input4>, #14, #30
    extr x<digit_digit10>, x<input5>, x<input4>, #44
    and x<digit_digit10>, x<digit_digit10>, #0x3fffffff
    ubfx x<digit_digit11>, x<input5>, #10, #30
    extr x<digit_digit12>, x<input6>, x<input5>, #40
    and x<digit_digit12>, x<digit_digit12>, #0x3fffffff
    ubfx x<digit_digit13>, x<input6>, #6, #30
    extr x<digit_digit14>, x<input7>, x<input6>, #36
    and x<digit_digit14>, x<digit_digit14>, #0x3fffffff
    ubfx x<digit_digit15>, x<input7>, #2, #30
    ubfx x<digit_digit16>, x<input7>, #32, #25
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
    umull2 v<neon_sum1>.2d, v<neon_shift0>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift0>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right1>.s[0]
    umlal v<neon_sum1>.2d, v<neon_first>.2s, v<neon_right1>.s[1]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    umull v<neon_sum1>.2d, v<neon_shift1>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[2]
    umlal2 v<neon_sum1>.2d, v<neon_shift0>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum1>.2d, v<neon_shift0>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right1>.s[2]
    umlal v<neon_sum1>.2d, v<neon_first>.2s, v<neon_right1>.s[3]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    umull2 v<neon_sum1>.2d, v<neon_shift1>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift1>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right1>.s[0]
    umlal2 v<neon_sum1>.2d, v<neon_shift0>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift0>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right2>.s[0]
    umlal v<neon_sum1>.2d, v<neon_first>.2s, v<neon_right2>.s[1]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    umull v<neon_sum1>.2d, v<neon_shift2>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right0>.s[2]
    umlal2 v<neon_sum1>.2d, v<neon_shift1>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum1>.2d, v<neon_shift1>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right1>.s[2]
    umlal2 v<neon_sum1>.2d, v<neon_shift0>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum1>.2d, v<neon_shift0>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right2>.s[2]
    umlal v<neon_sum1>.2d, v<neon_first>.2s, v<neon_right2>.s[3]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    umull2 v<neon_sum1>.2d, v<neon_shift2>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift2>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[0]
    umlal2 v<neon_sum1>.2d, v<neon_shift1>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift1>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right2>.s[0]
    umlal2 v<neon_sum1>.2d, v<neon_shift0>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift0>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right3>.s[0]
    umlal v<neon_sum1>.2d, v<neon_first>.2s, v<neon_right3>.s[1]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    umull v<neon_sum1>.2d, v<neon_shift3>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right0>.s[2]
    umlal2 v<neon_sum1>.2d, v<neon_shift2>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum1>.2d, v<neon_shift2>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[2]
    umlal2 v<neon_sum1>.2d, v<neon_shift1>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum1>.2d, v<neon_shift1>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right2>.s[2]
    umlal2 v<neon_sum1>.2d, v<neon_shift0>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum1>.2d, v<neon_shift0>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right3>.s[2]
    umlal v<neon_sum1>.2d, v<neon_first>.2s, v<neon_right3>.s[3]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    umull2 v<neon_sum1>.2d, v<neon_shift3>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift3>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right1>.s[0]
    umlal2 v<neon_sum1>.2d, v<neon_shift2>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift2>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right2>.s[0]
    umlal2 v<neon_sum1>.2d, v<neon_shift1>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift1>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right3>.s[0]
    umlal2 v<neon_sum1>.2d, v<neon_shift0>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift0>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right4>.s[0]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    umull2 v<neon_sum1>.2d, v<neon_shift3>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum1>.2d, v<neon_shift3>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right1>.s[2]
    umlal2 v<neon_sum1>.2d, v<neon_shift2>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum1>.2d, v<neon_shift2>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right2>.s[2]
    umlal2 v<neon_sum1>.2d, v<neon_shift1>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum1>.2d, v<neon_shift1>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right3>.s[2]
    umlal2 v<neon_sum1>.2d, v<neon_shift0>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right4>.s[0]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    umull2 v<neon_sum1>.2d, v<neon_shift3>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift3>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right2>.s[0]
    umlal2 v<neon_sum1>.2d, v<neon_shift2>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift2>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right3>.s[0]
    umlal2 v<neon_sum1>.2d, v<neon_shift1>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift1>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right4>.s[0]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    umull2 v<neon_sum1>.2d, v<neon_shift3>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum1>.2d, v<neon_shift3>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right2>.s[2]
    umlal2 v<neon_sum1>.2d, v<neon_shift2>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum1>.2d, v<neon_shift2>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right3>.s[2]
    umlal2 v<neon_sum1>.2d, v<neon_shift1>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right4>.s[0]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    umull2 v<neon_sum1>.2d, v<neon_shift3>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift3>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right3>.s[0]
    umlal2 v<neon_sum1>.2d, v<neon_shift2>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift2>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right4>.s[0]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    umull2 v<neon_sum1>.2d, v<neon_shift3>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum1>.2d, v<neon_shift3>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right3>.s[2]
    umlal2 v<neon_sum1>.2d, v<neon_shift2>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right4>.s[0]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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
    umull2 v<neon_sum1>.2d, v<neon_shift3>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift3>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right4>.s[0]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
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

    // Divide the high part above bit 500 by 27 in radix 2^58.
    mov x<reciprocal>, #0xb426
    movk x<reciprocal>, #0xd097, lsl #16
    movk x<reciprocal>, #0x425e, lsl #32
    movk x<reciprocal>, #0x97b, lsl #48
    mov x<divisor>, #27
    mov x<remainder>, #0
    ubfx x<dividend>, x<product15>, #4, #46
    orr x<dividend>, x<dividend>, x<remainder>, lsl #58
    umulh x<quotient_digit8>, x<dividend>, x<reciprocal>
    msub x<remainder>, x<quotient_digit8>, x<divisor>, x<dividend>
    extr x<dividend>, x<product15>, x<product14>, #10
    and x<dividend>, x<dividend>, #0x3ffffffffffffff
    orr x<dividend>, x<dividend>, x<remainder>, lsl #58
    umulh x<quotient_digit7>, x<dividend>, x<reciprocal>
    msub x<remainder>, x<quotient_digit7>, x<divisor>, x<dividend>
    extr x<dividend>, x<product14>, x<product13>, #16
    and x<dividend>, x<dividend>, #0x3ffffffffffffff
    orr x<dividend>, x<dividend>, x<remainder>, lsl #58
    umulh x<quotient_digit6>, x<dividend>, x<reciprocal>
    msub x<remainder>, x<quotient_digit6>, x<divisor>, x<dividend>
    extr x<dividend>, x<product13>, x<product12>, #22
    and x<dividend>, x<dividend>, #0x3ffffffffffffff
    orr x<dividend>, x<dividend>, x<remainder>, lsl #58
    umulh x<quotient_digit5>, x<dividend>, x<reciprocal>
    msub x<remainder>, x<quotient_digit5>, x<divisor>, x<dividend>
    extr x<dividend>, x<product12>, x<product11>, #28
    and x<dividend>, x<dividend>, #0x3ffffffffffffff
    orr x<dividend>, x<dividend>, x<remainder>, lsl #58
    umulh x<quotient_digit4>, x<dividend>, x<reciprocal>
    msub x<remainder>, x<quotient_digit4>, x<divisor>, x<dividend>
    extr x<dividend>, x<product11>, x<product10>, #34
    and x<dividend>, x<dividend>, #0x3ffffffffffffff
    orr x<dividend>, x<dividend>, x<remainder>, lsl #58
    umulh x<quotient_digit3>, x<dividend>, x<reciprocal>
    msub x<remainder>, x<quotient_digit3>, x<divisor>, x<dividend>
    extr x<dividend>, x<product10>, x<product9>, #40
    and x<dividend>, x<dividend>, #0x3ffffffffffffff
    orr x<dividend>, x<dividend>, x<remainder>, lsl #58
    umulh x<quotient_digit2>, x<dividend>, x<reciprocal>
    msub x<remainder>, x<quotient_digit2>, x<divisor>, x<dividend>
    extr x<dividend>, x<product9>, x<product8>, #46
    and x<dividend>, x<dividend>, #0x3ffffffffffffff
    orr x<dividend>, x<dividend>, x<remainder>, lsl #58
    umulh x<quotient_digit1>, x<dividend>, x<reciprocal>
    msub x<remainder>, x<quotient_digit1>, x<divisor>, x<dividend>
    extr x<dividend>, x<product8>, x<product7>, #52
    and x<dividend>, x<dividend>, #0x3ffffffffffffff
    orr x<dividend>, x<dividend>, x<remainder>, lsl #58
    umulh x<quotient_digit0>, x<dividend>, x<reciprocal>
    msub x<remainder>, x<quotient_digit0>, x<divisor>, x<dividend>
    mov x<quotient0>, x<quotient_digit0>
    orr x<quotient0>, x<quotient0>, x<quotient_digit1>, lsl #58
    lsr x<quotient1>, x<quotient_digit1>, #6
    orr x<quotient1>, x<quotient1>, x<quotient_digit2>, lsl #52
    lsr x<quotient2>, x<quotient_digit2>, #12
    orr x<quotient2>, x<quotient2>, x<quotient_digit3>, lsl #46
    lsr x<quotient3>, x<quotient_digit3>, #18
    orr x<quotient3>, x<quotient3>, x<quotient_digit4>, lsl #40
    lsr x<quotient4>, x<quotient_digit4>, #24
    orr x<quotient4>, x<quotient4>, x<quotient_digit5>, lsl #34
    lsr x<quotient5>, x<quotient_digit5>, #30
    orr x<quotient5>, x<quotient5>, x<quotient_digit6>, lsl #28
    lsr x<quotient6>, x<quotient_digit6>, #36
    orr x<quotient6>, x<quotient6>, x<quotient_digit7>, lsl #22
    lsr x<quotient7>, x<quotient_digit7>, #42
    orr x<quotient7>, x<quotient7>, x<quotient_digit8>, lsl #16

    // Combine T mod (q+1) with T / (q+1), since q+1 is 1 modulo q.
    and x<product7>, x<product7>, #0xfffffffffffff
    orr x<product7>, x<product7>, x<remainder>, lsl #52
    adds x<product0>, x<product0>, x<quotient0>
    adcs x<product1>, x<product1>, x<quotient1>
    adcs x<product2>, x<product2>, x<quotient2>
    adcs x<product3>, x<product3>, x<quotient3>
    adcs x<product4>, x<product4>, x<quotient4>
    adcs x<product5>, x<product5>, x<quotient5>
    adcs x<product6>, x<product6>, x<quotient6>
    adc x<product7>, x<product7>, x<quotient7>
    adds x<reduced0>, x<product0>, #1
    adcs x<reduced1>, x<product1>, xzr
    adcs x<reduced2>, x<product2>, xzr
    adcs x<reduced3>, x<product3>, xzr
    adcs x<reduced4>, x<product4>, xzr
    adcs x<reduced5>, x<product5>, xzr
    adcs x<reduced6>, x<product6>, xzr
    adc x<reduced7>, x<product7>, xzr
    mov x<modulus_top_plus_one>, #0x1b0000000000000
    subs x<reduced7>, x<reduced7>, x<modulus_top_plus_one>
    csel x<product0>, x<reduced0>, x<product0>, cs
    csel x<product1>, x<reduced1>, x<product1>, cs
    csel x<product2>, x<reduced2>, x<product2>, cs
    csel x<product3>, x<reduced3>, x<product3>, cs
    csel x<product4>, x<reduced4>, x<product4>, cs
    csel x<product5>, x<reduced5>, x<product5>, cs
    csel x<product6>, x<reduced6>, x<product6>, cs
    csel x<product7>, x<reduced7>, x<product7>, cs
    umov x<diag_sum0>, v20.d[0]
    umov x<diag_sum1>, v20.d[1]
    umov x<diag_sum2>, v21.d[0]
    umov x<diag_sum3>, v21.d[1]
    umov x<diag_sum4>, v22.d[0]
    umov x<diag_sum5>, v22.d[1]
    umov x<diag_sum6>, v23.d[0]
    umov x<diag_sum7>, v23.d[1]
    subs x<imag0>, x<product0>, x<diag_sum0>
    sbcs x<imag1>, x<product1>, x<diag_sum1>
    sbcs x<imag2>, x<product2>, x<diag_sum2>
    sbcs x<imag3>, x<product3>, x<diag_sum3>
    sbcs x<imag4>, x<product4>, x<diag_sum4>
    sbcs x<imag5>, x<product5>, x<diag_sum5>
    sbcs x<imag6>, x<product6>, x<diag_sum6>
    sbcs x<imag7>, x<product7>, x<diag_sum7>
    // A borrow requires adding q = (27 * 2^52) * 2^448 - 1.
    mov x<modulus_top_plus_one>, #0x1b0000000000000
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cc
    sbcs x<imag0>, x<imag0>, xzr
    sbcs x<imag1>, x<imag1>, xzr
    sbcs x<imag2>, x<imag2>, xzr
    sbcs x<imag3>, x<imag3>, xzr
    sbcs x<imag4>, x<imag4>, xzr
    sbcs x<imag5>, x<imag5>, xzr
    sbcs x<imag6>, x<imag6>, xzr
    sbc x<imag7>, x<imag7>, xzr
    add x<imag7>, x<imag7>, x<top_correction>
    str q24, [x0, #0] // @slothy:writes=[field_buffers]
    str q25, [x0, #16] // @slothy:writes=[field_buffers]
    str q26, [x0, #32] // @slothy:writes=[field_buffers]
    str q27, [x0, #48] // @slothy:writes=[field_buffers]
    stp x<imag0>, x<imag1>, [x0, #64] // @slothy:writes=[field_buffers]
    stp x<imag2>, x<imag3>, [x0, #80] // @slothy:writes=[field_buffers]
    stp x<imag4>, x<imag5>, [x0, #96] // @slothy:writes=[field_buffers]
    stp x<imag6>, x<imag7>, [x0, #112] // @slothy:writes=[field_buffers]
slothy_zone2_end:
    add x0, x0, #128
    add x1, x1, #128
    add x2, x2, #128
    subs x25, x25, #1
    b.ne .Lfp2_mul4_loop
    ldp d10, d11, [sp, #96]
    ldp d8, d9, [sp, #80]
    ldp x27, x28, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #112
    ret
.size fe27t2p500m1_xp2a1_mul4, .-fe27t2p500m1_xp2a1_mul4
.section .note.GNU-stack,"",%progbits
