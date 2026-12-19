// @id: gf_fp_27t2p500m1_modmul__0
// @tags: fp, neon, radix30, canonical, fmov-pack
// @parent: 
// @note: Exact widening convolution and reciprocal division by 27 for q = 27*2^500 - 1.

// x0 = out, x1 = a, x2 = b. Operands and results are canonical.
.text
.p2align 6
.global fe27t2p500m1_mul
.type fe27t2p500m1_mul, %function
fe27t2p500m1_mul:
    stp x19, x20, [sp, #-64]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
slothy_zone0_begin:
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
    stp x<product0>, x<product1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<product2>, x<product3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<product4>, x<product5>, [x0, #32] // @slothy:writes=[field_buffers]
    stp x<product6>, x<product7>, [x0, #48] // @slothy:writes=[field_buffers]
slothy_zone0_end:

    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #64
    ret
.size fe27t2p500m1_mul, .-fe27t2p500m1_mul
.section .note.GNU-stack,"",%progbits
