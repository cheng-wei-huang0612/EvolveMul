// @id: gf_fp2_4x_27t2p500m1_xp2a1_modmul__10
// @tags: fp2, batch, radix25, wrapped-words, fmov-pack
// @parent: gf_fp2_4x_27t2p500m1_xp2a1_modmul__5
// @note: Wrap both Gauss diagonals at bit 500 and remove their factor of 27 directly in native quotient words.

// x0 = out, x1 = a, x2 = b. Operands and results are canonical.
.text
.p2align 6
.global fe27t2p500m1_xp2a1_mul4
.type fe27t2p500m1_xp2a1_mul4, %function
fe27t2p500m1_xp2a1_mul4:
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
    ldp x<lane_a0>, x<lane_a1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lane_a2>, x<lane_a3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lane_a4>, x<lane_a5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lane_a6>, x<lane_a7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<lane_b0>, x<lane_b1>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<lane_b2>, x<lane_b3>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<lane_b4>, x<lane_b5>, [x1, #96] // @slothy:reads=[field_buffers]
    ldp x<lane_b6>, x<lane_b7>, [x1, #112] // @slothy:reads=[field_buffers]
    mov x<full_digit>, #0x1ffffff
    ubfx x<first_digit>, x<lane_a0>, #0, #25
    ubfx x<second_digit>, x<lane_b0>, #0, #25
    add x<plus_digit>, x<first_digit>, x<second_digit>
    add x<minus_digit>, x<first_digit>, x<full_digit>
    sub x<minus_digit>, x<minus_digit>, x<second_digit>
    orr x<digit_pair>, x<minus_digit>, x<plus_digit>, lsl #32
    fmov d<paired_left0>, x<digit_pair>
    ubfx x<first_digit>, x<lane_a0>, #25, #25
    ubfx x<second_digit>, x<lane_b0>, #25, #25
    add x<plus_digit>, x<first_digit>, x<second_digit>
    add x<minus_digit>, x<first_digit>, x<full_digit>
    sub x<minus_digit>, x<minus_digit>, x<second_digit>
    orr x<digit_pair>, x<minus_digit>, x<plus_digit>, lsl #32
    ins v<paired_left0>.d[1], x<digit_pair>
    extr x<first_digit>, x<lane_a1>, x<lane_a0>, #50
    and x<first_digit>, x<first_digit>, #0x1ffffff
    extr x<second_digit>, x<lane_b1>, x<lane_b0>, #50
    and x<second_digit>, x<second_digit>, #0x1ffffff
    add x<plus_digit>, x<first_digit>, x<second_digit>
    add x<minus_digit>, x<first_digit>, x<full_digit>
    sub x<minus_digit>, x<minus_digit>, x<second_digit>
    orr x<digit_pair>, x<minus_digit>, x<plus_digit>, lsl #32
    fmov d<paired_left1>, x<digit_pair>
    ubfx x<first_digit>, x<lane_a1>, #11, #25
    ubfx x<second_digit>, x<lane_b1>, #11, #25
    add x<plus_digit>, x<first_digit>, x<second_digit>
    add x<minus_digit>, x<first_digit>, x<full_digit>
    sub x<minus_digit>, x<minus_digit>, x<second_digit>
    orr x<digit_pair>, x<minus_digit>, x<plus_digit>, lsl #32
    ins v<paired_left1>.d[1], x<digit_pair>
    ubfx x<first_digit>, x<lane_a1>, #36, #25
    ubfx x<second_digit>, x<lane_b1>, #36, #25
    add x<plus_digit>, x<first_digit>, x<second_digit>
    add x<minus_digit>, x<first_digit>, x<full_digit>
    sub x<minus_digit>, x<minus_digit>, x<second_digit>
    orr x<digit_pair>, x<minus_digit>, x<plus_digit>, lsl #32
    fmov d<paired_left2>, x<digit_pair>
    extr x<first_digit>, x<lane_a2>, x<lane_a1>, #61
    and x<first_digit>, x<first_digit>, #0x1ffffff
    extr x<second_digit>, x<lane_b2>, x<lane_b1>, #61
    and x<second_digit>, x<second_digit>, #0x1ffffff
    add x<plus_digit>, x<first_digit>, x<second_digit>
    add x<minus_digit>, x<first_digit>, x<full_digit>
    sub x<minus_digit>, x<minus_digit>, x<second_digit>
    orr x<digit_pair>, x<minus_digit>, x<plus_digit>, lsl #32
    ins v<paired_left2>.d[1], x<digit_pair>
    ubfx x<first_digit>, x<lane_a2>, #22, #25
    ubfx x<second_digit>, x<lane_b2>, #22, #25
    add x<plus_digit>, x<first_digit>, x<second_digit>
    add x<minus_digit>, x<first_digit>, x<full_digit>
    sub x<minus_digit>, x<minus_digit>, x<second_digit>
    orr x<digit_pair>, x<minus_digit>, x<plus_digit>, lsl #32
    fmov d<paired_left3>, x<digit_pair>
    extr x<first_digit>, x<lane_a3>, x<lane_a2>, #47
    and x<first_digit>, x<first_digit>, #0x1ffffff
    extr x<second_digit>, x<lane_b3>, x<lane_b2>, #47
    and x<second_digit>, x<second_digit>, #0x1ffffff
    add x<plus_digit>, x<first_digit>, x<second_digit>
    add x<minus_digit>, x<first_digit>, x<full_digit>
    sub x<minus_digit>, x<minus_digit>, x<second_digit>
    orr x<digit_pair>, x<minus_digit>, x<plus_digit>, lsl #32
    ins v<paired_left3>.d[1], x<digit_pair>
    ubfx x<first_digit>, x<lane_a3>, #8, #25
    ubfx x<second_digit>, x<lane_b3>, #8, #25
    add x<plus_digit>, x<first_digit>, x<second_digit>
    add x<minus_digit>, x<first_digit>, x<full_digit>
    sub x<minus_digit>, x<minus_digit>, x<second_digit>
    orr x<digit_pair>, x<minus_digit>, x<plus_digit>, lsl #32
    fmov d<paired_left4>, x<digit_pair>
    ubfx x<first_digit>, x<lane_a3>, #33, #25
    ubfx x<second_digit>, x<lane_b3>, #33, #25
    add x<plus_digit>, x<first_digit>, x<second_digit>
    add x<minus_digit>, x<first_digit>, x<full_digit>
    sub x<minus_digit>, x<minus_digit>, x<second_digit>
    orr x<digit_pair>, x<minus_digit>, x<plus_digit>, lsl #32
    ins v<paired_left4>.d[1], x<digit_pair>
    extr x<first_digit>, x<lane_a4>, x<lane_a3>, #58
    and x<first_digit>, x<first_digit>, #0x1ffffff
    extr x<second_digit>, x<lane_b4>, x<lane_b3>, #58
    and x<second_digit>, x<second_digit>, #0x1ffffff
    add x<plus_digit>, x<first_digit>, x<second_digit>
    add x<minus_digit>, x<first_digit>, x<full_digit>
    sub x<minus_digit>, x<minus_digit>, x<second_digit>
    orr x<digit_pair>, x<minus_digit>, x<plus_digit>, lsl #32
    fmov d<paired_left5>, x<digit_pair>
    ubfx x<first_digit>, x<lane_a4>, #19, #25
    ubfx x<second_digit>, x<lane_b4>, #19, #25
    add x<plus_digit>, x<first_digit>, x<second_digit>
    add x<minus_digit>, x<first_digit>, x<full_digit>
    sub x<minus_digit>, x<minus_digit>, x<second_digit>
    orr x<digit_pair>, x<minus_digit>, x<plus_digit>, lsl #32
    ins v<paired_left5>.d[1], x<digit_pair>
    extr x<first_digit>, x<lane_a5>, x<lane_a4>, #44
    and x<first_digit>, x<first_digit>, #0x1ffffff
    extr x<second_digit>, x<lane_b5>, x<lane_b4>, #44
    and x<second_digit>, x<second_digit>, #0x1ffffff
    add x<plus_digit>, x<first_digit>, x<second_digit>
    add x<minus_digit>, x<first_digit>, x<full_digit>
    sub x<minus_digit>, x<minus_digit>, x<second_digit>
    orr x<digit_pair>, x<minus_digit>, x<plus_digit>, lsl #32
    fmov d<paired_left6>, x<digit_pair>
    ubfx x<first_digit>, x<lane_a5>, #5, #25
    ubfx x<second_digit>, x<lane_b5>, #5, #25
    add x<plus_digit>, x<first_digit>, x<second_digit>
    add x<minus_digit>, x<first_digit>, x<full_digit>
    sub x<minus_digit>, x<minus_digit>, x<second_digit>
    orr x<digit_pair>, x<minus_digit>, x<plus_digit>, lsl #32
    ins v<paired_left6>.d[1], x<digit_pair>
    ubfx x<first_digit>, x<lane_a5>, #30, #25
    ubfx x<second_digit>, x<lane_b5>, #30, #25
    add x<plus_digit>, x<first_digit>, x<second_digit>
    add x<minus_digit>, x<first_digit>, x<full_digit>
    sub x<minus_digit>, x<minus_digit>, x<second_digit>
    orr x<digit_pair>, x<minus_digit>, x<plus_digit>, lsl #32
    fmov d<paired_left7>, x<digit_pair>
    extr x<first_digit>, x<lane_a6>, x<lane_a5>, #55
    and x<first_digit>, x<first_digit>, #0x1ffffff
    extr x<second_digit>, x<lane_b6>, x<lane_b5>, #55
    and x<second_digit>, x<second_digit>, #0x1ffffff
    add x<plus_digit>, x<first_digit>, x<second_digit>
    add x<minus_digit>, x<first_digit>, x<full_digit>
    sub x<minus_digit>, x<minus_digit>, x<second_digit>
    orr x<digit_pair>, x<minus_digit>, x<plus_digit>, lsl #32
    ins v<paired_left7>.d[1], x<digit_pair>
    ubfx x<first_digit>, x<lane_a6>, #16, #25
    ubfx x<second_digit>, x<lane_b6>, #16, #25
    add x<plus_digit>, x<first_digit>, x<second_digit>
    add x<minus_digit>, x<first_digit>, x<full_digit>
    sub x<minus_digit>, x<minus_digit>, x<second_digit>
    orr x<digit_pair>, x<minus_digit>, x<plus_digit>, lsl #32
    fmov d<paired_left8>, x<digit_pair>
    extr x<first_digit>, x<lane_a7>, x<lane_a6>, #41
    and x<first_digit>, x<first_digit>, #0x1ffffff
    extr x<second_digit>, x<lane_b7>, x<lane_b6>, #41
    and x<second_digit>, x<second_digit>, #0x1ffffff
    add x<plus_digit>, x<first_digit>, x<second_digit>
    add x<minus_digit>, x<first_digit>, x<full_digit>
    sub x<minus_digit>, x<minus_digit>, x<second_digit>
    orr x<digit_pair>, x<minus_digit>, x<plus_digit>, lsl #32
    ins v<paired_left8>.d[1], x<digit_pair>
    ubfx x<first_digit>, x<lane_a7>, #2, #25
    ubfx x<second_digit>, x<lane_b7>, #2, #25
    add x<plus_digit>, x<first_digit>, x<second_digit>
    add x<minus_digit>, x<first_digit>, x<full_digit>
    sub x<minus_digit>, x<minus_digit>, x<second_digit>
    orr x<digit_pair>, x<minus_digit>, x<plus_digit>, lsl #32
    fmov d<paired_left9>, x<digit_pair>
    ubfx x<first_digit>, x<lane_a7>, #27, #25
    ubfx x<second_digit>, x<lane_b7>, #27, #25
    add x<plus_digit>, x<first_digit>, x<second_digit>
    add x<minus_digit>, x<first_digit>, x<full_digit>
    sub x<minus_digit>, x<minus_digit>, x<second_digit>
    orr x<digit_pair>, x<minus_digit>, x<plus_digit>, lsl #32
    ins v<paired_left9>.d[1], x<digit_pair>
    ubfx x<first_digit>, x<lane_a7>, #52, #5
    ubfx x<second_digit>, x<lane_b7>, #52, #5
    add x<plus_digit>, x<first_digit>, x<second_digit>
    add x<minus_digit>, x<first_digit>, #26
    sub x<minus_digit>, x<minus_digit>, x<second_digit>
    orr x<digit_pair>, x<minus_digit>, x<plus_digit>, lsl #32
    dup v<paired_left10>.2d, x<digit_pair>
    ldp x<lane_a0>, x<lane_a1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<lane_a2>, x<lane_a3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<lane_a4>, x<lane_a5>, [x2, #32] // @slothy:reads=[field_buffers]
    ldp x<lane_a6>, x<lane_a7>, [x2, #48] // @slothy:reads=[field_buffers]
    ldp x<lane_b0>, x<lane_b1>, [x2, #64] // @slothy:reads=[field_buffers]
    ldp x<lane_b2>, x<lane_b3>, [x2, #80] // @slothy:reads=[field_buffers]
    ldp x<lane_b4>, x<lane_b5>, [x2, #96] // @slothy:reads=[field_buffers]
    ldp x<lane_b6>, x<lane_b7>, [x2, #112] // @slothy:reads=[field_buffers]
    ubfx x<first_digit>, x<lane_a0>, #0, #25
    ubfx x<second_digit>, x<lane_b0>, #0, #25
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d16, x<digit_pair>
    ubfx x<first_digit>, x<lane_a0>, #25, #25
    ubfx x<second_digit>, x<lane_b0>, #25, #25
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v16.d[1], x<digit_pair>
    extr x<first_digit>, x<lane_a1>, x<lane_a0>, #50
    and x<first_digit>, x<first_digit>, #0x1ffffff
    extr x<second_digit>, x<lane_b1>, x<lane_b0>, #50
    and x<second_digit>, x<second_digit>, #0x1ffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d17, x<digit_pair>
    ubfx x<first_digit>, x<lane_a1>, #11, #25
    ubfx x<second_digit>, x<lane_b1>, #11, #25
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v17.d[1], x<digit_pair>
    ubfx x<first_digit>, x<lane_a1>, #36, #25
    ubfx x<second_digit>, x<lane_b1>, #36, #25
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d18, x<digit_pair>
    extr x<first_digit>, x<lane_a2>, x<lane_a1>, #61
    and x<first_digit>, x<first_digit>, #0x1ffffff
    extr x<second_digit>, x<lane_b2>, x<lane_b1>, #61
    and x<second_digit>, x<second_digit>, #0x1ffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v18.d[1], x<digit_pair>
    ubfx x<first_digit>, x<lane_a2>, #22, #25
    ubfx x<second_digit>, x<lane_b2>, #22, #25
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d19, x<digit_pair>
    extr x<first_digit>, x<lane_a3>, x<lane_a2>, #47
    and x<first_digit>, x<first_digit>, #0x1ffffff
    extr x<second_digit>, x<lane_b3>, x<lane_b2>, #47
    and x<second_digit>, x<second_digit>, #0x1ffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v19.d[1], x<digit_pair>
    ubfx x<first_digit>, x<lane_a3>, #8, #25
    ubfx x<second_digit>, x<lane_b3>, #8, #25
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d20, x<digit_pair>
    ubfx x<first_digit>, x<lane_a3>, #33, #25
    ubfx x<second_digit>, x<lane_b3>, #33, #25
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v20.d[1], x<digit_pair>
    extr x<first_digit>, x<lane_a4>, x<lane_a3>, #58
    and x<first_digit>, x<first_digit>, #0x1ffffff
    extr x<second_digit>, x<lane_b4>, x<lane_b3>, #58
    and x<second_digit>, x<second_digit>, #0x1ffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d21, x<digit_pair>
    ubfx x<first_digit>, x<lane_a4>, #19, #25
    ubfx x<second_digit>, x<lane_b4>, #19, #25
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v21.d[1], x<digit_pair>
    extr x<first_digit>, x<lane_a5>, x<lane_a4>, #44
    and x<first_digit>, x<first_digit>, #0x1ffffff
    extr x<second_digit>, x<lane_b5>, x<lane_b4>, #44
    and x<second_digit>, x<second_digit>, #0x1ffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d22, x<digit_pair>
    ubfx x<first_digit>, x<lane_a5>, #5, #25
    ubfx x<second_digit>, x<lane_b5>, #5, #25
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v22.d[1], x<digit_pair>
    ubfx x<first_digit>, x<lane_a5>, #30, #25
    ubfx x<second_digit>, x<lane_b5>, #30, #25
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d23, x<digit_pair>
    extr x<first_digit>, x<lane_a6>, x<lane_a5>, #55
    and x<first_digit>, x<first_digit>, #0x1ffffff
    extr x<second_digit>, x<lane_b6>, x<lane_b5>, #55
    and x<second_digit>, x<second_digit>, #0x1ffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v23.d[1], x<digit_pair>
    ubfx x<first_digit>, x<lane_a6>, #16, #25
    ubfx x<second_digit>, x<lane_b6>, #16, #25
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d24, x<digit_pair>
    extr x<first_digit>, x<lane_a7>, x<lane_a6>, #41
    and x<first_digit>, x<first_digit>, #0x1ffffff
    extr x<second_digit>, x<lane_b7>, x<lane_b6>, #41
    and x<second_digit>, x<second_digit>, #0x1ffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v24.d[1], x<digit_pair>
    ubfx x<first_digit>, x<lane_a7>, #2, #25
    ubfx x<second_digit>, x<lane_b7>, #2, #25
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d<wrapped_right9>, x<digit_pair>
    ubfx x<first_digit>, x<lane_a7>, #27, #25
    ubfx x<second_digit>, x<lane_b7>, #27, #25
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v<wrapped_right9>.d[1], x<digit_pair>
    ubfx x<first_digit>, x<lane_a7>, #52, #5
    ubfx x<second_digit>, x<lane_b7>, #52, #5
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    dup v<wrapped_right10>.2d, x<digit_pair>
    ext v<swap2>.16b, v18.16b, v18.16b, #8
    ext v<swap3>.16b, v19.16b, v19.16b, #8
    ext v<swap4>.16b, v20.16b, v20.16b, #8
    ext v<swap5>.16b, v21.16b, v21.16b, #8
    umull v<low>.2d, v<paired_left0>.2s, v16.2s
    umull v<wrapped0>.2d, v<paired_left10>.2s, v16.2s
    umlal2 v<wrapped0>.2d, v<paired_left9>.4s, v16.4s
    umlal v<wrapped0>.2d, v<paired_left9>.2s, v17.2s
    umlal2 v<wrapped0>.2d, v<paired_left8>.4s, v17.4s
    umlal v<wrapped0>.2d, v<paired_left8>.2s, v18.2s
    umlal2 v<wrapped0>.2d, v<paired_left7>.4s, v18.4s
    umlal v<wrapped0>.2d, v<paired_left7>.2s, v19.2s
    umlal2 v<wrapped0>.2d, v<paired_left6>.4s, v19.4s
    umlal v<wrapped0>.2d, v<paired_left6>.2s, v20.2s
    umlal2 v<wrapped0>.2d, v<paired_left5>.4s, v20.4s
    umlal v<wrapped0>.2d, v<paired_left5>.2s, v21.2s
    umlal2 v<wrapped0>.2d, v<paired_left4>.4s, v21.4s
    umlal v<wrapped0>.2d, v<paired_left4>.2s, v22.2s
    umlal2 v<wrapped0>.2d, v<paired_left3>.4s, v22.4s
    umlal v<wrapped0>.2d, v<paired_left3>.2s, v23.2s
    umlal2 v<wrapped0>.2d, v<paired_left2>.4s, v23.4s
    umlal v<wrapped0>.2d, v<paired_left2>.2s, v24.2s
    umlal2 v<wrapped0>.2d, v<paired_left1>.4s, v24.4s
    umlal v<wrapped0>.2d, v<paired_left1>.2s, v<wrapped_right9>.2s
    umlal2 v<wrapped0>.2d, v<paired_left0>.4s, v<wrapped_right9>.4s
    umlal v<wrapped0>.2d, v<paired_left0>.2s, v<wrapped_right10>.2s
    shl v<triple>.2d, v<low>.2d, #1
    add v<triple>.2d, v<triple>.2d, v<low>.2d
    shl v<times24>.2d, v<triple>.2d, #3
    add v<wrapped0>.2d, v<wrapped0>.2d, v<times24>.2d
    add v<wrapped0>.2d, v<wrapped0>.2d, v<triple>.2d
    orr v<packed>.16b, v<wrapped0>.16b, v<wrapped0>.16b
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    umull2 v<low>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<low>.2d, v<paired_left0>.2s, v<rotated>.2s
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    umull v<wrapped1>.2d, v<paired_left10>.2s, v<rotated>.2s
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    umlal2 v<wrapped1>.2d, v<paired_left9>.4s, v<rotated>.4s
    umlal v<wrapped1>.2d, v<paired_left9>.2s, v<rotated>.2s
    umlal2 v<wrapped1>.2d, v<paired_left8>.4s, v<swap2>.4s
    umlal v<wrapped1>.2d, v<paired_left8>.2s, v<swap2>.2s
    umlal2 v<wrapped1>.2d, v<paired_left7>.4s, v<swap3>.4s
    umlal v<wrapped1>.2d, v<paired_left7>.2s, v<swap3>.2s
    umlal2 v<wrapped1>.2d, v<paired_left6>.4s, v<swap4>.4s
    umlal v<wrapped1>.2d, v<paired_left6>.2s, v<swap4>.2s
    umlal2 v<wrapped1>.2d, v<paired_left5>.4s, v<swap5>.4s
    umlal v<wrapped1>.2d, v<paired_left5>.2s, v<swap5>.2s
    ext v<rotated>.16b, v22.16b, v22.16b, #8
    umlal2 v<wrapped1>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<wrapped1>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v23.16b, v23.16b, #8
    umlal2 v<wrapped1>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<wrapped1>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umlal2 v<wrapped1>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<wrapped1>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<wrapped_right9>.16b, v<wrapped_right9>.16b, #8
    umlal2 v<wrapped1>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<wrapped1>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<wrapped_right10>.16b, v<wrapped_right10>.16b, #8
    umlal2 v<wrapped1>.2d, v<paired_left0>.4s, v<rotated>.4s
    shl v<triple>.2d, v<low>.2d, #1
    add v<triple>.2d, v<triple>.2d, v<low>.2d
    shl v<times24>.2d, v<triple>.2d, #3
    add v<wrapped1>.2d, v<wrapped1>.2d, v<times24>.2d
    add v<wrapped1>.2d, v<wrapped1>.2d, v<triple>.2d
    usra v<wrapped1>.2d, v<wrapped0>.2d, #25
    sli v<packed>.2d, v<wrapped1>.2d, #25
    umull v<low>.2d, v<paired_left1>.2s, v16.2s
    umlal2 v<low>.2d, v<paired_left0>.4s, v16.4s
    umlal v<low>.2d, v<paired_left0>.2s, v17.2s
    umull v<wrapped0>.2d, v<paired_left10>.2s, v17.2s
    umlal2 v<wrapped0>.2d, v<paired_left9>.4s, v17.4s
    umlal v<wrapped0>.2d, v<paired_left9>.2s, v18.2s
    umlal2 v<wrapped0>.2d, v<paired_left8>.4s, v18.4s
    umlal v<wrapped0>.2d, v<paired_left8>.2s, v19.2s
    umlal2 v<wrapped0>.2d, v<paired_left7>.4s, v19.4s
    umlal v<wrapped0>.2d, v<paired_left7>.2s, v20.2s
    umlal2 v<wrapped0>.2d, v<paired_left6>.4s, v20.4s
    umlal v<wrapped0>.2d, v<paired_left6>.2s, v21.2s
    umlal2 v<wrapped0>.2d, v<paired_left5>.4s, v21.4s
    umlal v<wrapped0>.2d, v<paired_left5>.2s, v22.2s
    umlal2 v<wrapped0>.2d, v<paired_left4>.4s, v22.4s
    umlal v<wrapped0>.2d, v<paired_left4>.2s, v23.2s
    umlal2 v<wrapped0>.2d, v<paired_left3>.4s, v23.4s
    umlal v<wrapped0>.2d, v<paired_left3>.2s, v24.2s
    umlal2 v<wrapped0>.2d, v<paired_left2>.4s, v24.4s
    umlal v<wrapped0>.2d, v<paired_left2>.2s, v<wrapped_right9>.2s
    umlal2 v<wrapped0>.2d, v<paired_left1>.4s, v<wrapped_right9>.4s
    umlal v<wrapped0>.2d, v<paired_left1>.2s, v<wrapped_right10>.2s
    shl v<triple>.2d, v<low>.2d, #1
    add v<triple>.2d, v<triple>.2d, v<low>.2d
    shl v<times24>.2d, v<triple>.2d, #3
    add v<wrapped0>.2d, v<wrapped0>.2d, v<times24>.2d
    add v<wrapped0>.2d, v<wrapped0>.2d, v<triple>.2d
    usra v<wrapped0>.2d, v<wrapped1>.2d, #25
    sli v<packed>.2d, v<wrapped0>.2d, #50
    umov x<folded0_0>, v<packed>.d[0]
    umov x<folded1_0>, v<packed>.d[1]
    ushr v<packed>.2d, v<wrapped0>.2d, #14
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    umull2 v<low>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<low>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    umlal2 v<low>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<low>.2d, v<paired_left0>.2s, v<rotated>.2s
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    umull v<wrapped1>.2d, v<paired_left10>.2s, v<rotated>.2s
    umlal2 v<wrapped1>.2d, v<paired_left9>.4s, v<swap2>.4s
    umlal v<wrapped1>.2d, v<paired_left9>.2s, v<swap2>.2s
    umlal2 v<wrapped1>.2d, v<paired_left8>.4s, v<swap3>.4s
    umlal v<wrapped1>.2d, v<paired_left8>.2s, v<swap3>.2s
    umlal2 v<wrapped1>.2d, v<paired_left7>.4s, v<swap4>.4s
    umlal v<wrapped1>.2d, v<paired_left7>.2s, v<swap4>.2s
    umlal2 v<wrapped1>.2d, v<paired_left6>.4s, v<swap5>.4s
    umlal v<wrapped1>.2d, v<paired_left6>.2s, v<swap5>.2s
    ext v<rotated>.16b, v22.16b, v22.16b, #8
    umlal2 v<wrapped1>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<wrapped1>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v23.16b, v23.16b, #8
    umlal2 v<wrapped1>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<wrapped1>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umlal2 v<wrapped1>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<wrapped1>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<wrapped_right9>.16b, v<wrapped_right9>.16b, #8
    umlal2 v<wrapped1>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<wrapped1>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<wrapped_right10>.16b, v<wrapped_right10>.16b, #8
    umlal2 v<wrapped1>.2d, v<paired_left1>.4s, v<rotated>.4s
    shl v<triple>.2d, v<low>.2d, #1
    add v<triple>.2d, v<triple>.2d, v<low>.2d
    shl v<times24>.2d, v<triple>.2d, #3
    add v<wrapped1>.2d, v<wrapped1>.2d, v<times24>.2d
    add v<wrapped1>.2d, v<wrapped1>.2d, v<triple>.2d
    usra v<wrapped1>.2d, v<wrapped0>.2d, #25
    sli v<packed>.2d, v<wrapped1>.2d, #11
    umull v<low>.2d, v<paired_left2>.2s, v16.2s
    umlal2 v<low>.2d, v<paired_left1>.4s, v16.4s
    umlal v<low>.2d, v<paired_left1>.2s, v17.2s
    umlal2 v<low>.2d, v<paired_left0>.4s, v17.4s
    umlal v<low>.2d, v<paired_left0>.2s, v18.2s
    umull v<wrapped0>.2d, v<paired_left10>.2s, v18.2s
    umlal2 v<wrapped0>.2d, v<paired_left9>.4s, v18.4s
    umlal v<wrapped0>.2d, v<paired_left9>.2s, v19.2s
    umlal2 v<wrapped0>.2d, v<paired_left8>.4s, v19.4s
    umlal v<wrapped0>.2d, v<paired_left8>.2s, v20.2s
    umlal2 v<wrapped0>.2d, v<paired_left7>.4s, v20.4s
    umlal v<wrapped0>.2d, v<paired_left7>.2s, v21.2s
    umlal2 v<wrapped0>.2d, v<paired_left6>.4s, v21.4s
    umlal v<wrapped0>.2d, v<paired_left6>.2s, v22.2s
    umlal2 v<wrapped0>.2d, v<paired_left5>.4s, v22.4s
    umlal v<wrapped0>.2d, v<paired_left5>.2s, v23.2s
    umlal2 v<wrapped0>.2d, v<paired_left4>.4s, v23.4s
    umlal v<wrapped0>.2d, v<paired_left4>.2s, v24.2s
    umlal2 v<wrapped0>.2d, v<paired_left3>.4s, v24.4s
    umlal v<wrapped0>.2d, v<paired_left3>.2s, v<wrapped_right9>.2s
    umlal2 v<wrapped0>.2d, v<paired_left2>.4s, v<wrapped_right9>.4s
    umlal v<wrapped0>.2d, v<paired_left2>.2s, v<wrapped_right10>.2s
    shl v<triple>.2d, v<low>.2d, #1
    add v<triple>.2d, v<triple>.2d, v<low>.2d
    shl v<times24>.2d, v<triple>.2d, #3
    add v<wrapped0>.2d, v<wrapped0>.2d, v<times24>.2d
    add v<wrapped0>.2d, v<wrapped0>.2d, v<triple>.2d
    usra v<wrapped0>.2d, v<wrapped1>.2d, #25
    sli v<packed>.2d, v<wrapped0>.2d, #36
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    umull2 v<low>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<low>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    umlal2 v<low>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<low>.2d, v<paired_left1>.2s, v<rotated>.2s
    umlal2 v<low>.2d, v<paired_left0>.4s, v<swap2>.4s
    umlal v<low>.2d, v<paired_left0>.2s, v<swap2>.2s
    umull v<wrapped1>.2d, v<paired_left10>.2s, v<swap2>.2s
    umlal2 v<wrapped1>.2d, v<paired_left9>.4s, v<swap3>.4s
    umlal v<wrapped1>.2d, v<paired_left9>.2s, v<swap3>.2s
    umlal2 v<wrapped1>.2d, v<paired_left8>.4s, v<swap4>.4s
    umlal v<wrapped1>.2d, v<paired_left8>.2s, v<swap4>.2s
    umlal2 v<wrapped1>.2d, v<paired_left7>.4s, v<swap5>.4s
    umlal v<wrapped1>.2d, v<paired_left7>.2s, v<swap5>.2s
    ext v<rotated>.16b, v22.16b, v22.16b, #8
    umlal2 v<wrapped1>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<wrapped1>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v23.16b, v23.16b, #8
    umlal2 v<wrapped1>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<wrapped1>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umlal2 v<wrapped1>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<wrapped1>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<wrapped_right9>.16b, v<wrapped_right9>.16b, #8
    umlal2 v<wrapped1>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<wrapped1>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<wrapped_right10>.16b, v<wrapped_right10>.16b, #8
    umlal2 v<wrapped1>.2d, v<paired_left2>.4s, v<rotated>.4s
    shl v<triple>.2d, v<low>.2d, #1
    add v<triple>.2d, v<triple>.2d, v<low>.2d
    shl v<times24>.2d, v<triple>.2d, #3
    add v<wrapped1>.2d, v<wrapped1>.2d, v<times24>.2d
    add v<wrapped1>.2d, v<wrapped1>.2d, v<triple>.2d
    usra v<wrapped1>.2d, v<wrapped0>.2d, #25
    sli v<packed>.2d, v<wrapped1>.2d, #61
    umov x<folded0_1>, v<packed>.d[0]
    umov x<folded1_1>, v<packed>.d[1]
    ushr v<packed>.2d, v<wrapped1>.2d, #3
    umull v<low>.2d, v<paired_left3>.2s, v16.2s
    umlal2 v<low>.2d, v<paired_left2>.4s, v16.4s
    umlal v<low>.2d, v<paired_left2>.2s, v17.2s
    umlal2 v<low>.2d, v<paired_left1>.4s, v17.4s
    umlal v<low>.2d, v<paired_left1>.2s, v18.2s
    umlal2 v<low>.2d, v<paired_left0>.4s, v18.4s
    umlal v<low>.2d, v<paired_left0>.2s, v19.2s
    umull v<wrapped0>.2d, v<paired_left10>.2s, v19.2s
    umlal2 v<wrapped0>.2d, v<paired_left9>.4s, v19.4s
    umlal v<wrapped0>.2d, v<paired_left9>.2s, v20.2s
    umlal2 v<wrapped0>.2d, v<paired_left8>.4s, v20.4s
    umlal v<wrapped0>.2d, v<paired_left8>.2s, v21.2s
    umlal2 v<wrapped0>.2d, v<paired_left7>.4s, v21.4s
    umlal v<wrapped0>.2d, v<paired_left7>.2s, v22.2s
    umlal2 v<wrapped0>.2d, v<paired_left6>.4s, v22.4s
    umlal v<wrapped0>.2d, v<paired_left6>.2s, v23.2s
    umlal2 v<wrapped0>.2d, v<paired_left5>.4s, v23.4s
    umlal v<wrapped0>.2d, v<paired_left5>.2s, v24.2s
    umlal2 v<wrapped0>.2d, v<paired_left4>.4s, v24.4s
    umlal v<wrapped0>.2d, v<paired_left4>.2s, v<wrapped_right9>.2s
    umlal2 v<wrapped0>.2d, v<paired_left3>.4s, v<wrapped_right9>.4s
    umlal v<wrapped0>.2d, v<paired_left3>.2s, v<wrapped_right10>.2s
    shl v<triple>.2d, v<low>.2d, #1
    add v<triple>.2d, v<triple>.2d, v<low>.2d
    shl v<times24>.2d, v<triple>.2d, #3
    add v<wrapped0>.2d, v<wrapped0>.2d, v<times24>.2d
    add v<wrapped0>.2d, v<wrapped0>.2d, v<triple>.2d
    usra v<wrapped0>.2d, v<wrapped1>.2d, #25
    sli v<packed>.2d, v<wrapped0>.2d, #22
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    umull2 v<low>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<low>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    umlal2 v<low>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<low>.2d, v<paired_left2>.2s, v<rotated>.2s
    umlal2 v<low>.2d, v<paired_left1>.4s, v<swap2>.4s
    umlal v<low>.2d, v<paired_left1>.2s, v<swap2>.2s
    umlal2 v<low>.2d, v<paired_left0>.4s, v<swap3>.4s
    umlal v<low>.2d, v<paired_left0>.2s, v<swap3>.2s
    umull v<wrapped1>.2d, v<paired_left10>.2s, v<swap3>.2s
    umlal2 v<wrapped1>.2d, v<paired_left9>.4s, v<swap4>.4s
    umlal v<wrapped1>.2d, v<paired_left9>.2s, v<swap4>.2s
    umlal2 v<wrapped1>.2d, v<paired_left8>.4s, v<swap5>.4s
    umlal v<wrapped1>.2d, v<paired_left8>.2s, v<swap5>.2s
    ext v<rotated>.16b, v22.16b, v22.16b, #8
    umlal2 v<wrapped1>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<wrapped1>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v23.16b, v23.16b, #8
    umlal2 v<wrapped1>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<wrapped1>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umlal2 v<wrapped1>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<wrapped1>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<wrapped_right9>.16b, v<wrapped_right9>.16b, #8
    umlal2 v<wrapped1>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<wrapped1>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<wrapped_right10>.16b, v<wrapped_right10>.16b, #8
    umlal2 v<wrapped1>.2d, v<paired_left3>.4s, v<rotated>.4s
    shl v<triple>.2d, v<low>.2d, #1
    add v<triple>.2d, v<triple>.2d, v<low>.2d
    shl v<times24>.2d, v<triple>.2d, #3
    add v<wrapped1>.2d, v<wrapped1>.2d, v<times24>.2d
    add v<wrapped1>.2d, v<wrapped1>.2d, v<triple>.2d
    usra v<wrapped1>.2d, v<wrapped0>.2d, #25
    sli v<packed>.2d, v<wrapped1>.2d, #47
    umov x<folded0_2>, v<packed>.d[0]
    umov x<folded1_2>, v<packed>.d[1]
    ushr v<packed>.2d, v<wrapped1>.2d, #17
    umull v<low>.2d, v<paired_left4>.2s, v16.2s
    umlal2 v<low>.2d, v<paired_left3>.4s, v16.4s
    umlal v<low>.2d, v<paired_left3>.2s, v17.2s
    umlal2 v<low>.2d, v<paired_left2>.4s, v17.4s
    umlal v<low>.2d, v<paired_left2>.2s, v18.2s
    umlal2 v<low>.2d, v<paired_left1>.4s, v18.4s
    umlal v<low>.2d, v<paired_left1>.2s, v19.2s
    umlal2 v<low>.2d, v<paired_left0>.4s, v19.4s
    umlal v<low>.2d, v<paired_left0>.2s, v20.2s
    umull v<wrapped0>.2d, v<paired_left10>.2s, v20.2s
    umlal2 v<wrapped0>.2d, v<paired_left9>.4s, v20.4s
    umlal v<wrapped0>.2d, v<paired_left9>.2s, v21.2s
    umlal2 v<wrapped0>.2d, v<paired_left8>.4s, v21.4s
    umlal v<wrapped0>.2d, v<paired_left8>.2s, v22.2s
    umlal2 v<wrapped0>.2d, v<paired_left7>.4s, v22.4s
    umlal v<wrapped0>.2d, v<paired_left7>.2s, v23.2s
    umlal2 v<wrapped0>.2d, v<paired_left6>.4s, v23.4s
    umlal v<wrapped0>.2d, v<paired_left6>.2s, v24.2s
    umlal2 v<wrapped0>.2d, v<paired_left5>.4s, v24.4s
    umlal v<wrapped0>.2d, v<paired_left5>.2s, v<wrapped_right9>.2s
    umlal2 v<wrapped0>.2d, v<paired_left4>.4s, v<wrapped_right9>.4s
    umlal v<wrapped0>.2d, v<paired_left4>.2s, v<wrapped_right10>.2s
    shl v<triple>.2d, v<low>.2d, #1
    add v<triple>.2d, v<triple>.2d, v<low>.2d
    shl v<times24>.2d, v<triple>.2d, #3
    add v<wrapped0>.2d, v<wrapped0>.2d, v<times24>.2d
    add v<wrapped0>.2d, v<wrapped0>.2d, v<triple>.2d
    usra v<wrapped0>.2d, v<wrapped1>.2d, #25
    sli v<packed>.2d, v<wrapped0>.2d, #8
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    umull2 v<low>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<low>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    umlal2 v<low>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<low>.2d, v<paired_left3>.2s, v<rotated>.2s
    umlal2 v<low>.2d, v<paired_left2>.4s, v<swap2>.4s
    umlal v<low>.2d, v<paired_left2>.2s, v<swap2>.2s
    umlal2 v<low>.2d, v<paired_left1>.4s, v<swap3>.4s
    umlal v<low>.2d, v<paired_left1>.2s, v<swap3>.2s
    umlal2 v<low>.2d, v<paired_left0>.4s, v<swap4>.4s
    umlal v<low>.2d, v<paired_left0>.2s, v<swap4>.2s
    umull v<wrapped1>.2d, v<paired_left10>.2s, v<swap4>.2s
    umlal2 v<wrapped1>.2d, v<paired_left9>.4s, v<swap5>.4s
    umlal v<wrapped1>.2d, v<paired_left9>.2s, v<swap5>.2s
    ext v<rotated>.16b, v22.16b, v22.16b, #8
    umlal2 v<wrapped1>.2d, v<paired_left8>.4s, v<rotated>.4s
    umlal v<wrapped1>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v23.16b, v23.16b, #8
    umlal2 v<wrapped1>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<wrapped1>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umlal2 v<wrapped1>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<wrapped1>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<wrapped_right9>.16b, v<wrapped_right9>.16b, #8
    umlal2 v<wrapped1>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<wrapped1>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<wrapped_right10>.16b, v<wrapped_right10>.16b, #8
    umlal2 v<wrapped1>.2d, v<paired_left4>.4s, v<rotated>.4s
    shl v<triple>.2d, v<low>.2d, #1
    add v<triple>.2d, v<triple>.2d, v<low>.2d
    shl v<times24>.2d, v<triple>.2d, #3
    add v<wrapped1>.2d, v<wrapped1>.2d, v<times24>.2d
    add v<wrapped1>.2d, v<wrapped1>.2d, v<triple>.2d
    usra v<wrapped1>.2d, v<wrapped0>.2d, #25
    sli v<packed>.2d, v<wrapped1>.2d, #33
    umull v<low>.2d, v<paired_left5>.2s, v16.2s
    umlal2 v<low>.2d, v<paired_left4>.4s, v16.4s
    umlal v<low>.2d, v<paired_left4>.2s, v17.2s
    umlal2 v<low>.2d, v<paired_left3>.4s, v17.4s
    umlal v<low>.2d, v<paired_left3>.2s, v18.2s
    umlal2 v<low>.2d, v<paired_left2>.4s, v18.4s
    umlal v<low>.2d, v<paired_left2>.2s, v19.2s
    umlal2 v<low>.2d, v<paired_left1>.4s, v19.4s
    umlal v<low>.2d, v<paired_left1>.2s, v20.2s
    umlal2 v<low>.2d, v<paired_left0>.4s, v20.4s
    umlal v<low>.2d, v<paired_left0>.2s, v21.2s
    umull v<wrapped0>.2d, v<paired_left10>.2s, v21.2s
    umlal2 v<wrapped0>.2d, v<paired_left9>.4s, v21.4s
    umlal v<wrapped0>.2d, v<paired_left9>.2s, v22.2s
    umlal2 v<wrapped0>.2d, v<paired_left8>.4s, v22.4s
    umlal v<wrapped0>.2d, v<paired_left8>.2s, v23.2s
    umlal2 v<wrapped0>.2d, v<paired_left7>.4s, v23.4s
    umlal v<wrapped0>.2d, v<paired_left7>.2s, v24.2s
    umlal2 v<wrapped0>.2d, v<paired_left6>.4s, v24.4s
    umlal v<wrapped0>.2d, v<paired_left6>.2s, v<wrapped_right9>.2s
    umlal2 v<wrapped0>.2d, v<paired_left5>.4s, v<wrapped_right9>.4s
    umlal v<wrapped0>.2d, v<paired_left5>.2s, v<wrapped_right10>.2s
    shl v<triple>.2d, v<low>.2d, #1
    add v<triple>.2d, v<triple>.2d, v<low>.2d
    shl v<times24>.2d, v<triple>.2d, #3
    add v<wrapped0>.2d, v<wrapped0>.2d, v<times24>.2d
    add v<wrapped0>.2d, v<wrapped0>.2d, v<triple>.2d
    usra v<wrapped0>.2d, v<wrapped1>.2d, #25
    sli v<packed>.2d, v<wrapped0>.2d, #58
    umov x<folded0_3>, v<packed>.d[0]
    umov x<folded1_3>, v<packed>.d[1]
    ushr v<packed>.2d, v<wrapped0>.2d, #6
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    umull2 v<low>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<low>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    umlal2 v<low>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<low>.2d, v<paired_left4>.2s, v<rotated>.2s
    umlal2 v<low>.2d, v<paired_left3>.4s, v<swap2>.4s
    umlal v<low>.2d, v<paired_left3>.2s, v<swap2>.2s
    umlal2 v<low>.2d, v<paired_left2>.4s, v<swap3>.4s
    umlal v<low>.2d, v<paired_left2>.2s, v<swap3>.2s
    umlal2 v<low>.2d, v<paired_left1>.4s, v<swap4>.4s
    umlal v<low>.2d, v<paired_left1>.2s, v<swap4>.2s
    umlal2 v<low>.2d, v<paired_left0>.4s, v<swap5>.4s
    umlal v<low>.2d, v<paired_left0>.2s, v<swap5>.2s
    umull v<wrapped1>.2d, v<paired_left10>.2s, v<swap5>.2s
    ext v<rotated>.16b, v22.16b, v22.16b, #8
    umlal2 v<wrapped1>.2d, v<paired_left9>.4s, v<rotated>.4s
    umlal v<wrapped1>.2d, v<paired_left9>.2s, v<rotated>.2s
    ext v<rotated>.16b, v23.16b, v23.16b, #8
    umlal2 v<wrapped1>.2d, v<paired_left8>.4s, v<rotated>.4s
    umlal v<wrapped1>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umlal2 v<wrapped1>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<wrapped1>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<wrapped_right9>.16b, v<wrapped_right9>.16b, #8
    umlal2 v<wrapped1>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<wrapped1>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<wrapped_right10>.16b, v<wrapped_right10>.16b, #8
    umlal2 v<wrapped1>.2d, v<paired_left5>.4s, v<rotated>.4s
    shl v<triple>.2d, v<low>.2d, #1
    add v<triple>.2d, v<triple>.2d, v<low>.2d
    shl v<times24>.2d, v<triple>.2d, #3
    add v<wrapped1>.2d, v<wrapped1>.2d, v<times24>.2d
    add v<wrapped1>.2d, v<wrapped1>.2d, v<triple>.2d
    usra v<wrapped1>.2d, v<wrapped0>.2d, #25
    sli v<packed>.2d, v<wrapped1>.2d, #19
    umull v<low>.2d, v<paired_left6>.2s, v16.2s
    umlal2 v<low>.2d, v<paired_left5>.4s, v16.4s
    umlal v<low>.2d, v<paired_left5>.2s, v17.2s
    umlal2 v<low>.2d, v<paired_left4>.4s, v17.4s
    umlal v<low>.2d, v<paired_left4>.2s, v18.2s
    umlal2 v<low>.2d, v<paired_left3>.4s, v18.4s
    umlal v<low>.2d, v<paired_left3>.2s, v19.2s
    umlal2 v<low>.2d, v<paired_left2>.4s, v19.4s
    umlal v<low>.2d, v<paired_left2>.2s, v20.2s
    umlal2 v<low>.2d, v<paired_left1>.4s, v20.4s
    umlal v<low>.2d, v<paired_left1>.2s, v21.2s
    umlal2 v<low>.2d, v<paired_left0>.4s, v21.4s
    umlal v<low>.2d, v<paired_left0>.2s, v22.2s
    umull v<wrapped0>.2d, v<paired_left10>.2s, v22.2s
    umlal2 v<wrapped0>.2d, v<paired_left9>.4s, v22.4s
    umlal v<wrapped0>.2d, v<paired_left9>.2s, v23.2s
    umlal2 v<wrapped0>.2d, v<paired_left8>.4s, v23.4s
    umlal v<wrapped0>.2d, v<paired_left8>.2s, v24.2s
    umlal2 v<wrapped0>.2d, v<paired_left7>.4s, v24.4s
    umlal v<wrapped0>.2d, v<paired_left7>.2s, v<wrapped_right9>.2s
    umlal2 v<wrapped0>.2d, v<paired_left6>.4s, v<wrapped_right9>.4s
    umlal v<wrapped0>.2d, v<paired_left6>.2s, v<wrapped_right10>.2s
    shl v<triple>.2d, v<low>.2d, #1
    add v<triple>.2d, v<triple>.2d, v<low>.2d
    shl v<times24>.2d, v<triple>.2d, #3
    add v<wrapped0>.2d, v<wrapped0>.2d, v<times24>.2d
    add v<wrapped0>.2d, v<wrapped0>.2d, v<triple>.2d
    usra v<wrapped0>.2d, v<wrapped1>.2d, #25
    sli v<packed>.2d, v<wrapped0>.2d, #44
    umov x<folded0_4>, v<packed>.d[0]
    umov x<folded1_4>, v<packed>.d[1]
    ushr v<packed>.2d, v<wrapped0>.2d, #20
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    umull2 v<low>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<low>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    umlal2 v<low>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<low>.2d, v<paired_left5>.2s, v<rotated>.2s
    umlal2 v<low>.2d, v<paired_left4>.4s, v<swap2>.4s
    umlal v<low>.2d, v<paired_left4>.2s, v<swap2>.2s
    umlal2 v<low>.2d, v<paired_left3>.4s, v<swap3>.4s
    umlal v<low>.2d, v<paired_left3>.2s, v<swap3>.2s
    umlal2 v<low>.2d, v<paired_left2>.4s, v<swap4>.4s
    umlal v<low>.2d, v<paired_left2>.2s, v<swap4>.2s
    umlal2 v<low>.2d, v<paired_left1>.4s, v<swap5>.4s
    umlal v<low>.2d, v<paired_left1>.2s, v<swap5>.2s
    ext v<rotated>.16b, v22.16b, v22.16b, #8
    umlal2 v<low>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<low>.2d, v<paired_left0>.2s, v<rotated>.2s
    ext v<rotated>.16b, v22.16b, v22.16b, #8
    umull v<wrapped1>.2d, v<paired_left10>.2s, v<rotated>.2s
    ext v<rotated>.16b, v23.16b, v23.16b, #8
    umlal2 v<wrapped1>.2d, v<paired_left9>.4s, v<rotated>.4s
    umlal v<wrapped1>.2d, v<paired_left9>.2s, v<rotated>.2s
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umlal2 v<wrapped1>.2d, v<paired_left8>.4s, v<rotated>.4s
    umlal v<wrapped1>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<wrapped_right9>.16b, v<wrapped_right9>.16b, #8
    umlal2 v<wrapped1>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<wrapped1>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<wrapped_right10>.16b, v<wrapped_right10>.16b, #8
    umlal2 v<wrapped1>.2d, v<paired_left6>.4s, v<rotated>.4s
    shl v<triple>.2d, v<low>.2d, #1
    add v<triple>.2d, v<triple>.2d, v<low>.2d
    shl v<times24>.2d, v<triple>.2d, #3
    add v<wrapped1>.2d, v<wrapped1>.2d, v<times24>.2d
    add v<wrapped1>.2d, v<wrapped1>.2d, v<triple>.2d
    usra v<wrapped1>.2d, v<wrapped0>.2d, #25
    sli v<packed>.2d, v<wrapped1>.2d, #5
    umull v<low>.2d, v<paired_left7>.2s, v16.2s
    umlal2 v<low>.2d, v<paired_left6>.4s, v16.4s
    umlal v<low>.2d, v<paired_left6>.2s, v17.2s
    umlal2 v<low>.2d, v<paired_left5>.4s, v17.4s
    umlal v<low>.2d, v<paired_left5>.2s, v18.2s
    umlal2 v<low>.2d, v<paired_left4>.4s, v18.4s
    umlal v<low>.2d, v<paired_left4>.2s, v19.2s
    umlal2 v<low>.2d, v<paired_left3>.4s, v19.4s
    umlal v<low>.2d, v<paired_left3>.2s, v20.2s
    umlal2 v<low>.2d, v<paired_left2>.4s, v20.4s
    umlal v<low>.2d, v<paired_left2>.2s, v21.2s
    umlal2 v<low>.2d, v<paired_left1>.4s, v21.4s
    umlal v<low>.2d, v<paired_left1>.2s, v22.2s
    umlal2 v<low>.2d, v<paired_left0>.4s, v22.4s
    umlal v<low>.2d, v<paired_left0>.2s, v23.2s
    umull v<wrapped0>.2d, v<paired_left10>.2s, v23.2s
    umlal2 v<wrapped0>.2d, v<paired_left9>.4s, v23.4s
    umlal v<wrapped0>.2d, v<paired_left9>.2s, v24.2s
    umlal2 v<wrapped0>.2d, v<paired_left8>.4s, v24.4s
    umlal v<wrapped0>.2d, v<paired_left8>.2s, v<wrapped_right9>.2s
    umlal2 v<wrapped0>.2d, v<paired_left7>.4s, v<wrapped_right9>.4s
    umlal v<wrapped0>.2d, v<paired_left7>.2s, v<wrapped_right10>.2s
    shl v<triple>.2d, v<low>.2d, #1
    add v<triple>.2d, v<triple>.2d, v<low>.2d
    shl v<times24>.2d, v<triple>.2d, #3
    add v<wrapped0>.2d, v<wrapped0>.2d, v<times24>.2d
    add v<wrapped0>.2d, v<wrapped0>.2d, v<triple>.2d
    usra v<wrapped0>.2d, v<wrapped1>.2d, #25
    sli v<packed>.2d, v<wrapped0>.2d, #30
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    umull2 v<low>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<low>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    umlal2 v<low>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<low>.2d, v<paired_left6>.2s, v<rotated>.2s
    umlal2 v<low>.2d, v<paired_left5>.4s, v<swap2>.4s
    umlal v<low>.2d, v<paired_left5>.2s, v<swap2>.2s
    umlal2 v<low>.2d, v<paired_left4>.4s, v<swap3>.4s
    umlal v<low>.2d, v<paired_left4>.2s, v<swap3>.2s
    umlal2 v<low>.2d, v<paired_left3>.4s, v<swap4>.4s
    umlal v<low>.2d, v<paired_left3>.2s, v<swap4>.2s
    umlal2 v<low>.2d, v<paired_left2>.4s, v<swap5>.4s
    umlal v<low>.2d, v<paired_left2>.2s, v<swap5>.2s
    ext v<rotated>.16b, v22.16b, v22.16b, #8
    umlal2 v<low>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<low>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v23.16b, v23.16b, #8
    umlal2 v<low>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<low>.2d, v<paired_left0>.2s, v<rotated>.2s
    ext v<rotated>.16b, v23.16b, v23.16b, #8
    umull v<wrapped1>.2d, v<paired_left10>.2s, v<rotated>.2s
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umlal2 v<wrapped1>.2d, v<paired_left9>.4s, v<rotated>.4s
    umlal v<wrapped1>.2d, v<paired_left9>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<wrapped_right9>.16b, v<wrapped_right9>.16b, #8
    umlal2 v<wrapped1>.2d, v<paired_left8>.4s, v<rotated>.4s
    umlal v<wrapped1>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<wrapped_right10>.16b, v<wrapped_right10>.16b, #8
    umlal2 v<wrapped1>.2d, v<paired_left7>.4s, v<rotated>.4s
    shl v<triple>.2d, v<low>.2d, #1
    add v<triple>.2d, v<triple>.2d, v<low>.2d
    shl v<times24>.2d, v<triple>.2d, #3
    add v<wrapped1>.2d, v<wrapped1>.2d, v<times24>.2d
    add v<wrapped1>.2d, v<wrapped1>.2d, v<triple>.2d
    usra v<wrapped1>.2d, v<wrapped0>.2d, #25
    sli v<packed>.2d, v<wrapped1>.2d, #55
    umov x<folded0_5>, v<packed>.d[0]
    umov x<folded1_5>, v<packed>.d[1]
    ushr v<packed>.2d, v<wrapped1>.2d, #9
    umull v<low>.2d, v<paired_left8>.2s, v16.2s
    umlal2 v<low>.2d, v<paired_left7>.4s, v16.4s
    umlal v<low>.2d, v<paired_left7>.2s, v17.2s
    umlal2 v<low>.2d, v<paired_left6>.4s, v17.4s
    umlal v<low>.2d, v<paired_left6>.2s, v18.2s
    umlal2 v<low>.2d, v<paired_left5>.4s, v18.4s
    umlal v<low>.2d, v<paired_left5>.2s, v19.2s
    umlal2 v<low>.2d, v<paired_left4>.4s, v19.4s
    umlal v<low>.2d, v<paired_left4>.2s, v20.2s
    umlal2 v<low>.2d, v<paired_left3>.4s, v20.4s
    umlal v<low>.2d, v<paired_left3>.2s, v21.2s
    umlal2 v<low>.2d, v<paired_left2>.4s, v21.4s
    umlal v<low>.2d, v<paired_left2>.2s, v22.2s
    umlal2 v<low>.2d, v<paired_left1>.4s, v22.4s
    umlal v<low>.2d, v<paired_left1>.2s, v23.2s
    umlal2 v<low>.2d, v<paired_left0>.4s, v23.4s
    umlal v<low>.2d, v<paired_left0>.2s, v24.2s
    umull v<wrapped0>.2d, v<paired_left10>.2s, v24.2s
    umlal2 v<wrapped0>.2d, v<paired_left9>.4s, v24.4s
    umlal v<wrapped0>.2d, v<paired_left9>.2s, v<wrapped_right9>.2s
    umlal2 v<wrapped0>.2d, v<paired_left8>.4s, v<wrapped_right9>.4s
    umlal v<wrapped0>.2d, v<paired_left8>.2s, v<wrapped_right10>.2s
    shl v<triple>.2d, v<low>.2d, #1
    add v<triple>.2d, v<triple>.2d, v<low>.2d
    shl v<times24>.2d, v<triple>.2d, #3
    add v<wrapped0>.2d, v<wrapped0>.2d, v<times24>.2d
    add v<wrapped0>.2d, v<wrapped0>.2d, v<triple>.2d
    usra v<wrapped0>.2d, v<wrapped1>.2d, #25
    sli v<packed>.2d, v<wrapped0>.2d, #16
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    umull2 v<low>.2d, v<paired_left8>.4s, v<rotated>.4s
    umlal v<low>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    umlal2 v<low>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<low>.2d, v<paired_left7>.2s, v<rotated>.2s
    umlal2 v<low>.2d, v<paired_left6>.4s, v<swap2>.4s
    umlal v<low>.2d, v<paired_left6>.2s, v<swap2>.2s
    umlal2 v<low>.2d, v<paired_left5>.4s, v<swap3>.4s
    umlal v<low>.2d, v<paired_left5>.2s, v<swap3>.2s
    umlal2 v<low>.2d, v<paired_left4>.4s, v<swap4>.4s
    umlal v<low>.2d, v<paired_left4>.2s, v<swap4>.2s
    umlal2 v<low>.2d, v<paired_left3>.4s, v<swap5>.4s
    umlal v<low>.2d, v<paired_left3>.2s, v<swap5>.2s
    ext v<rotated>.16b, v22.16b, v22.16b, #8
    umlal2 v<low>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<low>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v23.16b, v23.16b, #8
    umlal2 v<low>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<low>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umlal2 v<low>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<low>.2d, v<paired_left0>.2s, v<rotated>.2s
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull v<wrapped1>.2d, v<paired_left10>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<wrapped_right9>.16b, v<wrapped_right9>.16b, #8
    umlal2 v<wrapped1>.2d, v<paired_left9>.4s, v<rotated>.4s
    umlal v<wrapped1>.2d, v<paired_left9>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<wrapped_right10>.16b, v<wrapped_right10>.16b, #8
    umlal2 v<wrapped1>.2d, v<paired_left8>.4s, v<rotated>.4s
    shl v<triple>.2d, v<low>.2d, #1
    add v<triple>.2d, v<triple>.2d, v<low>.2d
    shl v<times24>.2d, v<triple>.2d, #3
    add v<wrapped1>.2d, v<wrapped1>.2d, v<times24>.2d
    add v<wrapped1>.2d, v<wrapped1>.2d, v<triple>.2d
    usra v<wrapped1>.2d, v<wrapped0>.2d, #25
    sli v<packed>.2d, v<wrapped1>.2d, #41
    umov x<folded0_6>, v<packed>.d[0]
    umov x<folded1_6>, v<packed>.d[1]
    ushr v<packed>.2d, v<wrapped1>.2d, #23
    umull v<low>.2d, v<paired_left9>.2s, v16.2s
    umlal2 v<low>.2d, v<paired_left8>.4s, v16.4s
    umlal v<low>.2d, v<paired_left8>.2s, v17.2s
    umlal2 v<low>.2d, v<paired_left7>.4s, v17.4s
    umlal v<low>.2d, v<paired_left7>.2s, v18.2s
    umlal2 v<low>.2d, v<paired_left6>.4s, v18.4s
    umlal v<low>.2d, v<paired_left6>.2s, v19.2s
    umlal2 v<low>.2d, v<paired_left5>.4s, v19.4s
    umlal v<low>.2d, v<paired_left5>.2s, v20.2s
    umlal2 v<low>.2d, v<paired_left4>.4s, v20.4s
    umlal v<low>.2d, v<paired_left4>.2s, v21.2s
    umlal2 v<low>.2d, v<paired_left3>.4s, v21.4s
    umlal v<low>.2d, v<paired_left3>.2s, v22.2s
    umlal2 v<low>.2d, v<paired_left2>.4s, v22.4s
    umlal v<low>.2d, v<paired_left2>.2s, v23.2s
    umlal2 v<low>.2d, v<paired_left1>.4s, v23.4s
    umlal v<low>.2d, v<paired_left1>.2s, v24.2s
    umlal2 v<low>.2d, v<paired_left0>.4s, v24.4s
    umlal v<low>.2d, v<paired_left0>.2s, v<wrapped_right9>.2s
    umull v<wrapped0>.2d, v<paired_left10>.2s, v<wrapped_right9>.2s
    umlal2 v<wrapped0>.2d, v<paired_left9>.4s, v<wrapped_right9>.4s
    umlal v<wrapped0>.2d, v<paired_left9>.2s, v<wrapped_right10>.2s
    shl v<triple>.2d, v<low>.2d, #1
    add v<triple>.2d, v<triple>.2d, v<low>.2d
    shl v<times24>.2d, v<triple>.2d, #3
    add v<wrapped0>.2d, v<wrapped0>.2d, v<times24>.2d
    add v<wrapped0>.2d, v<wrapped0>.2d, v<triple>.2d
    usra v<wrapped0>.2d, v<wrapped1>.2d, #25
    sli v<packed>.2d, v<wrapped0>.2d, #2
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    umull2 v<low>.2d, v<paired_left9>.4s, v<rotated>.4s
    umlal v<low>.2d, v<paired_left9>.2s, v<rotated>.2s
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    umlal2 v<low>.2d, v<paired_left8>.4s, v<rotated>.4s
    umlal v<low>.2d, v<paired_left8>.2s, v<rotated>.2s
    umlal2 v<low>.2d, v<paired_left7>.4s, v<swap2>.4s
    umlal v<low>.2d, v<paired_left7>.2s, v<swap2>.2s
    umlal2 v<low>.2d, v<paired_left6>.4s, v<swap3>.4s
    umlal v<low>.2d, v<paired_left6>.2s, v<swap3>.2s
    umlal2 v<low>.2d, v<paired_left5>.4s, v<swap4>.4s
    umlal v<low>.2d, v<paired_left5>.2s, v<swap4>.2s
    umlal2 v<low>.2d, v<paired_left4>.4s, v<swap5>.4s
    umlal v<low>.2d, v<paired_left4>.2s, v<swap5>.2s
    ext v<rotated>.16b, v22.16b, v22.16b, #8
    umlal2 v<low>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<low>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v23.16b, v23.16b, #8
    umlal2 v<low>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<low>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umlal2 v<low>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<low>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<wrapped_right9>.16b, v<wrapped_right9>.16b, #8
    umlal2 v<low>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<low>.2d, v<paired_left0>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<wrapped_right9>.16b, v<wrapped_right9>.16b, #8
    umull v<wrapped1>.2d, v<paired_left10>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<wrapped_right10>.16b, v<wrapped_right10>.16b, #8
    umlal2 v<wrapped1>.2d, v<paired_left9>.4s, v<rotated>.4s
    shl v<triple>.2d, v<low>.2d, #1
    add v<triple>.2d, v<triple>.2d, v<low>.2d
    shl v<times24>.2d, v<triple>.2d, #3
    add v<wrapped1>.2d, v<wrapped1>.2d, v<times24>.2d
    add v<wrapped1>.2d, v<wrapped1>.2d, v<triple>.2d
    usra v<wrapped1>.2d, v<wrapped0>.2d, #25
    sli v<packed>.2d, v<wrapped1>.2d, #27
    umull v<wrapped0>.2d, v<paired_left10>.2s, v<wrapped_right10>.2s
    usra v<wrapped0>.2d, v<wrapped1>.2d, #25
    sli v<packed>.2d, v<wrapped0>.2d, #52
    umov x<folded0_7>, v<packed>.d[0]
    umov x<folded1_7>, v<packed>.d[1]
    ushr v<packed>.2d, v<wrapped0>.2d, #12
    umov x<folded0_8>, v<packed>.d[0]
    umov x<folded1_8>, v<packed>.d[1]
    fmov d16, x<folded0_0>
    ins v16.d[1], x<folded1_0>
    fmov d17, x<folded0_1>
    ins v17.d[1], x<folded1_1>
    fmov d18, x<folded0_2>
    ins v18.d[1], x<folded1_2>
    fmov d19, x<folded0_3>
    ins v19.d[1], x<folded1_3>
    fmov d20, x<folded0_4>
    ins v20.d[1], x<folded1_4>
    fmov d21, x<folded0_5>
    ins v21.d[1], x<folded1_5>
    fmov d22, x<folded0_6>
    ins v22.d[1], x<folded1_6>
    fmov d23, x<folded0_7>
    ins v23.d[1], x<folded1_7>
    fmov d24, x<folded0_8>
    ins v24.d[1], x<folded1_8>
slothy_zone0_end:

slothy_zone1_begin:
    ldp x<operand_real0>, x<operand_real1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<operand_real2>, x<operand_real3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<operand_real4>, x<operand_real5>, [x2, #32] // @slothy:reads=[field_buffers]
    ldp x<operand_real6>, x<operand_real7>, [x2, #48] // @slothy:reads=[field_buffers]
    ldp x<operand_imag0>, x<operand_imag1>, [x2, #64] // @slothy:reads=[field_buffers]
    ldp x<operand_imag2>, x<operand_imag3>, [x2, #80] // @slothy:reads=[field_buffers]
    ldp x<operand_imag4>, x<operand_imag5>, [x2, #96] // @slothy:reads=[field_buffers]
    ldp x<operand_imag6>, x<operand_imag7>, [x2, #112] // @slothy:reads=[field_buffers]
    mov x<top_bias>, #0x1b0000000000000
    cmp x<operand_real7>, x<top_bias>
    sbcs x<combination0>, x<operand_real0>, x<operand_imag0>
    sbcs x<combination1>, x<operand_real1>, x<operand_imag1>
    sbcs x<combination2>, x<operand_real2>, x<operand_imag2>
    sbcs x<combination3>, x<operand_real3>, x<operand_imag3>
    sbcs x<combination4>, x<operand_real4>, x<operand_imag4>
    sbcs x<combination5>, x<operand_real5>, x<operand_imag5>
    sbcs x<combination6>, x<operand_real6>, x<operand_imag6>
    sbc x<combination7>, x<operand_real7>, x<operand_imag7>
    add x<combination7>, x<combination7>, x<top_bias>
    ldp x<imag_operand0>, x<imag_operand1>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<imag_operand2>, x<imag_operand3>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<imag_operand4>, x<imag_operand5>, [x1, #96] // @slothy:reads=[field_buffers]
    ldp x<imag_operand6>, x<imag_operand7>, [x1, #112] // @slothy:reads=[field_buffers]
    mov x<column2>, #0
    mul x<column0>, x<imag_operand0>, x<combination0>
    umulh x<column1>, x<imag_operand0>, x<combination0>
    fmov d<common0>, x<column0>
    mov x<column0>, #0
    mul x<lo_product>, x<imag_operand0>, x<combination1>
    umulh x<hi_product>, x<imag_operand0>, x<combination1>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<imag_operand1>, x<combination0>
    umulh x<hi_product>, x<imag_operand1>, x<combination0>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    ins v<common0>.d[1], x<column1>
    mov x<column1>, #0
    mul x<lo_product>, x<imag_operand0>, x<combination2>
    umulh x<hi_product>, x<imag_operand0>, x<combination2>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<imag_operand1>, x<combination1>
    umulh x<hi_product>, x<imag_operand1>, x<combination1>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<imag_operand2>, x<combination0>
    umulh x<hi_product>, x<imag_operand2>, x<combination0>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    fmov d<common1>, x<column2>
    mov x<column2>, #0
    mul x<lo_product>, x<imag_operand0>, x<combination3>
    umulh x<hi_product>, x<imag_operand0>, x<combination3>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<imag_operand1>, x<combination2>
    umulh x<hi_product>, x<imag_operand1>, x<combination2>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<imag_operand2>, x<combination1>
    umulh x<hi_product>, x<imag_operand2>, x<combination1>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<imag_operand3>, x<combination0>
    umulh x<hi_product>, x<imag_operand3>, x<combination0>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    ins v<common1>.d[1], x<column0>
    mov x<column0>, #0
    mul x<lo_product>, x<imag_operand0>, x<combination4>
    umulh x<hi_product>, x<imag_operand0>, x<combination4>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<imag_operand1>, x<combination3>
    umulh x<hi_product>, x<imag_operand1>, x<combination3>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<imag_operand2>, x<combination2>
    umulh x<hi_product>, x<imag_operand2>, x<combination2>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<imag_operand3>, x<combination1>
    umulh x<hi_product>, x<imag_operand3>, x<combination1>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<imag_operand4>, x<combination0>
    umulh x<hi_product>, x<imag_operand4>, x<combination0>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    fmov d<common2>, x<column1>
    mov x<column1>, #0
    mul x<lo_product>, x<imag_operand0>, x<combination5>
    umulh x<hi_product>, x<imag_operand0>, x<combination5>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<imag_operand1>, x<combination4>
    umulh x<hi_product>, x<imag_operand1>, x<combination4>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<imag_operand2>, x<combination3>
    umulh x<hi_product>, x<imag_operand2>, x<combination3>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<imag_operand3>, x<combination2>
    umulh x<hi_product>, x<imag_operand3>, x<combination2>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<imag_operand4>, x<combination1>
    umulh x<hi_product>, x<imag_operand4>, x<combination1>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<imag_operand5>, x<combination0>
    umulh x<hi_product>, x<imag_operand5>, x<combination0>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    ins v<common2>.d[1], x<column2>
    mov x<column2>, #0
    mul x<lo_product>, x<imag_operand0>, x<combination6>
    umulh x<hi_product>, x<imag_operand0>, x<combination6>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<imag_operand1>, x<combination5>
    umulh x<hi_product>, x<imag_operand1>, x<combination5>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<imag_operand2>, x<combination4>
    umulh x<hi_product>, x<imag_operand2>, x<combination4>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<imag_operand3>, x<combination3>
    umulh x<hi_product>, x<imag_operand3>, x<combination3>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<imag_operand4>, x<combination2>
    umulh x<hi_product>, x<imag_operand4>, x<combination2>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<imag_operand5>, x<combination1>
    umulh x<hi_product>, x<imag_operand5>, x<combination1>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<imag_operand6>, x<combination0>
    umulh x<hi_product>, x<imag_operand6>, x<combination0>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    fmov d<common3>, x<column0>
    mov x<column0>, #0
    mul x<lo_product>, x<imag_operand0>, x<combination7>
    umulh x<hi_product>, x<imag_operand0>, x<combination7>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<imag_operand1>, x<combination6>
    umulh x<hi_product>, x<imag_operand1>, x<combination6>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<imag_operand2>, x<combination5>
    umulh x<hi_product>, x<imag_operand2>, x<combination5>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<imag_operand3>, x<combination4>
    umulh x<hi_product>, x<imag_operand3>, x<combination4>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<imag_operand4>, x<combination3>
    umulh x<hi_product>, x<imag_operand4>, x<combination3>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<imag_operand5>, x<combination2>
    umulh x<hi_product>, x<imag_operand5>, x<combination2>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<imag_operand6>, x<combination1>
    umulh x<hi_product>, x<imag_operand6>, x<combination1>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<imag_operand7>, x<combination0>
    umulh x<hi_product>, x<imag_operand7>, x<combination0>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    ins v<common3>.d[1], x<column1>
    mov x<column1>, #0
    mul x<lo_product>, x<imag_operand1>, x<combination7>
    umulh x<hi_product>, x<imag_operand1>, x<combination7>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<imag_operand2>, x<combination6>
    umulh x<hi_product>, x<imag_operand2>, x<combination6>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<imag_operand3>, x<combination5>
    umulh x<hi_product>, x<imag_operand3>, x<combination5>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<imag_operand4>, x<combination4>
    umulh x<hi_product>, x<imag_operand4>, x<combination4>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<imag_operand5>, x<combination3>
    umulh x<hi_product>, x<imag_operand5>, x<combination3>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<imag_operand6>, x<combination2>
    umulh x<hi_product>, x<imag_operand6>, x<combination2>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<imag_operand7>, x<combination1>
    umulh x<hi_product>, x<imag_operand7>, x<combination1>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    fmov d<common4>, x<column2>
    mov x<column2>, #0
    mul x<lo_product>, x<imag_operand2>, x<combination7>
    umulh x<hi_product>, x<imag_operand2>, x<combination7>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<imag_operand3>, x<combination6>
    umulh x<hi_product>, x<imag_operand3>, x<combination6>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<imag_operand4>, x<combination5>
    umulh x<hi_product>, x<imag_operand4>, x<combination5>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<imag_operand5>, x<combination4>
    umulh x<hi_product>, x<imag_operand5>, x<combination4>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<imag_operand6>, x<combination3>
    umulh x<hi_product>, x<imag_operand6>, x<combination3>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<imag_operand7>, x<combination2>
    umulh x<hi_product>, x<imag_operand7>, x<combination2>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    ins v<common4>.d[1], x<column0>
    mov x<column0>, #0
    mul x<lo_product>, x<imag_operand3>, x<combination7>
    umulh x<hi_product>, x<imag_operand3>, x<combination7>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<imag_operand4>, x<combination6>
    umulh x<hi_product>, x<imag_operand4>, x<combination6>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<imag_operand5>, x<combination5>
    umulh x<hi_product>, x<imag_operand5>, x<combination5>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<imag_operand6>, x<combination4>
    umulh x<hi_product>, x<imag_operand6>, x<combination4>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<imag_operand7>, x<combination3>
    umulh x<hi_product>, x<imag_operand7>, x<combination3>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    fmov d<common5>, x<column1>
    mov x<column1>, #0
    mul x<lo_product>, x<imag_operand4>, x<combination7>
    umulh x<hi_product>, x<imag_operand4>, x<combination7>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<imag_operand5>, x<combination6>
    umulh x<hi_product>, x<imag_operand5>, x<combination6>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<imag_operand6>, x<combination5>
    umulh x<hi_product>, x<imag_operand6>, x<combination5>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<imag_operand7>, x<combination4>
    umulh x<hi_product>, x<imag_operand7>, x<combination4>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    ins v<common5>.d[1], x<column2>
    mov x<column2>, #0
    mul x<lo_product>, x<imag_operand5>, x<combination7>
    umulh x<hi_product>, x<imag_operand5>, x<combination7>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<imag_operand6>, x<combination6>
    umulh x<hi_product>, x<imag_operand6>, x<combination6>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<imag_operand7>, x<combination5>
    umulh x<hi_product>, x<imag_operand7>, x<combination5>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    fmov d<common6>, x<column0>
    mov x<column0>, #0
    mul x<lo_product>, x<imag_operand6>, x<combination7>
    umulh x<hi_product>, x<imag_operand6>, x<combination7>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<imag_operand7>, x<combination6>
    umulh x<hi_product>, x<imag_operand7>, x<combination6>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    ins v<common6>.d[1], x<column1>
    mov x<column1>, #0
    mul x<lo_product>, x<imag_operand7>, x<combination7>
    umulh x<hi_product>, x<imag_operand7>, x<combination7>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    fmov d<common7>, x<column2>
    ins v<common7>.d[1], x<column0>
    umov x<raw0>, v<common0>.d[0]
    umov x<raw1>, v<common0>.d[1]
    umov x<raw2>, v<common1>.d[0]
    umov x<raw3>, v<common1>.d[1]
    umov x<raw4>, v<common2>.d[0]
    umov x<raw5>, v<common2>.d[1]
    umov x<raw6>, v<common3>.d[0]
    umov x<raw7>, v<common3>.d[1]
    umov x<raw8>, v<common4>.d[0]
    umov x<raw9>, v<common4>.d[1]
    umov x<raw10>, v<common5>.d[0]
    umov x<raw11>, v<common5>.d[1]
    umov x<raw12>, v<common6>.d[0]
    umov x<raw13>, v<common6>.d[1]
    umov x<raw14>, v<common7>.d[0]
    umov x<raw15>, v<common7>.d[1]
    extr x<upper0>, x<raw8>, x<raw7>, #52
    extr x<upper1>, x<raw9>, x<raw8>, #52
    extr x<upper2>, x<raw10>, x<raw9>, #52
    extr x<upper3>, x<raw11>, x<raw10>, #52
    extr x<upper4>, x<raw12>, x<raw11>, #52
    extr x<upper5>, x<raw13>, x<raw12>, #52
    extr x<upper6>, x<raw14>, x<raw13>, #52
    extr x<upper7>, x<raw15>, x<raw14>, #52
    and x<raw7>, x<raw7>, #0xfffffffffffff
    mov x<factor>, #27
    umulh x<high0>, x<raw0>, x<factor>
    mul x<raw0>, x<raw0>, x<factor>
    umulh x<high1>, x<raw1>, x<factor>
    mul x<raw1>, x<raw1>, x<factor>
    adds x<raw1>, x<raw1>, x<high0>
    umulh x<high0>, x<raw2>, x<factor>
    mul x<raw2>, x<raw2>, x<factor>
    adcs x<raw2>, x<raw2>, x<high1>
    umulh x<high1>, x<raw3>, x<factor>
    mul x<raw3>, x<raw3>, x<factor>
    adcs x<raw3>, x<raw3>, x<high0>
    umulh x<high0>, x<raw4>, x<factor>
    mul x<raw4>, x<raw4>, x<factor>
    adcs x<raw4>, x<raw4>, x<high1>
    umulh x<high1>, x<raw5>, x<factor>
    mul x<raw5>, x<raw5>, x<factor>
    adcs x<raw5>, x<raw5>, x<high0>
    umulh x<high0>, x<raw6>, x<factor>
    mul x<raw6>, x<raw6>, x<factor>
    adcs x<raw6>, x<raw6>, x<high1>
    mul x<raw7>, x<raw7>, x<factor>
    adc x<raw7>, x<raw7>, x<high0>
    adds x<raw0>, x<raw0>, x<upper0>
    adcs x<raw1>, x<raw1>, x<upper1>
    adcs x<raw2>, x<raw2>, x<upper2>
    adcs x<raw3>, x<raw3>, x<upper3>
    adcs x<raw4>, x<raw4>, x<upper4>
    adcs x<raw5>, x<raw5>, x<upper5>
    adcs x<raw6>, x<raw6>, x<upper6>
    adc x<raw7>, x<raw7>, x<upper7>
    fmov d<scaled0>, x<raw0>
    ins v<scaled0>.d[1], x<raw1>
    fmov d<scaled1>, x<raw2>
    ins v<scaled1>.d[1], x<raw3>
    fmov d<scaled2>, x<raw4>
    ins v<scaled2>.d[1], x<raw5>
    fmov d<scaled3>, x<raw6>
    ins v<scaled3>.d[1], x<raw7>
    umov x<wrapped0>, v16.d[0]
    umov x<scaled>, v<scaled0>.d[0]
    adds x<wrapped0>, x<wrapped0>, x<scaled>
    umov x<wrapped1>, v17.d[0]
    umov x<scaled>, v<scaled0>.d[1]
    adcs x<wrapped1>, x<wrapped1>, x<scaled>
    umov x<wrapped2>, v18.d[0]
    umov x<scaled>, v<scaled1>.d[0]
    adcs x<wrapped2>, x<wrapped2>, x<scaled>
    umov x<wrapped3>, v19.d[0]
    umov x<scaled>, v<scaled1>.d[1]
    adcs x<wrapped3>, x<wrapped3>, x<scaled>
    umov x<wrapped4>, v20.d[0]
    umov x<scaled>, v<scaled2>.d[0]
    adcs x<wrapped4>, x<wrapped4>, x<scaled>
    umov x<wrapped5>, v21.d[0]
    umov x<scaled>, v<scaled2>.d[1]
    adcs x<wrapped5>, x<wrapped5>, x<scaled>
    umov x<wrapped6>, v22.d[0]
    umov x<scaled>, v<scaled3>.d[0]
    adcs x<wrapped6>, x<wrapped6>, x<scaled>
    umov x<wrapped7>, v23.d[0]
    umov x<scaled>, v<scaled3>.d[1]
    adcs x<wrapped7>, x<wrapped7>, x<scaled>
    umov x<wrapped8>, v24.d[0]
    adc x<wrapped8>, x<wrapped8>, xzr
    movz x<reciprocal>, #0xb426
    movk x<reciprocal>, #0xd097, lsl #16
    movk x<reciprocal>, #0x425e, lsl #32
    movk x<reciprocal>, #0x97b, lsl #48
    mov x<divisor>, #27
    extr x<extra>, x<wrapped8>, x<wrapped7>, #52
    umulh x<extra_q>, x<extra>, x<reciprocal>
    msub x<extra_r>, x<extra_q>, x<divisor>, x<extra>
    and x<wrapped7>, x<wrapped7>, #0xfffffffffffff
    orr x<wrapped7>, x<wrapped7>, x<extra_r>, lsl #52
    adds x<wrapped0>, x<wrapped0>, x<extra_q>
    adcs x<wrapped1>, x<wrapped1>, xzr
    adcs x<wrapped2>, x<wrapped2>, xzr
    adcs x<wrapped3>, x<wrapped3>, xzr
    adcs x<wrapped4>, x<wrapped4>, xzr
    adcs x<wrapped5>, x<wrapped5>, xzr
    adcs x<wrapped6>, x<wrapped6>, xzr
    adc x<wrapped7>, x<wrapped7>, xzr
    movz x<inverse>, #0xda13
    movk x<inverse>, #0x684b, lsl #16
    movk x<inverse>, #0xa12f, lsl #32
    movk x<inverse>, #0x84bd, lsl #48
    mov x<suffix_bias>, #0x3600000000000000
    and x<folded>, x<wrapped7>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<wrapped7>, lsr #54
    mov x<suffix>, x<folded>
    add x<biased>, x<suffix>, x<suffix_bias>
    umulh x<floor>, x<biased>, x<reciprocal>
    sub x<diff>, x<wrapped7>, x<biased>
    madd x<native_quotient7>, x<diff>, x<inverse>, x<floor>
    and x<folded>, x<wrapped6>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<wrapped6>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased>, x<suffix>, x<suffix_bias>
    umulh x<floor>, x<biased>, x<reciprocal>
    sub x<diff>, x<wrapped6>, x<biased>
    madd x<native_quotient6>, x<diff>, x<inverse>, x<floor>
    and x<folded>, x<wrapped5>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<wrapped5>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased>, x<suffix>, x<suffix_bias>
    umulh x<floor>, x<biased>, x<reciprocal>
    sub x<diff>, x<wrapped5>, x<biased>
    madd x<native_quotient5>, x<diff>, x<inverse>, x<floor>
    and x<folded>, x<wrapped4>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<wrapped4>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased>, x<suffix>, x<suffix_bias>
    umulh x<floor>, x<biased>, x<reciprocal>
    sub x<diff>, x<wrapped4>, x<biased>
    madd x<native_quotient4>, x<diff>, x<inverse>, x<floor>
    and x<folded>, x<wrapped3>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<wrapped3>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased>, x<suffix>, x<suffix_bias>
    umulh x<floor>, x<biased>, x<reciprocal>
    sub x<diff>, x<wrapped3>, x<biased>
    madd x<native_quotient3>, x<diff>, x<inverse>, x<floor>
    and x<folded>, x<wrapped2>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<wrapped2>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased>, x<suffix>, x<suffix_bias>
    umulh x<floor>, x<biased>, x<reciprocal>
    sub x<diff>, x<wrapped2>, x<biased>
    madd x<native_quotient2>, x<diff>, x<inverse>, x<floor>
    and x<folded>, x<wrapped1>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<wrapped1>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased>, x<suffix>, x<suffix_bias>
    umulh x<floor>, x<biased>, x<reciprocal>
    sub x<diff>, x<wrapped1>, x<biased>
    madd x<native_quotient1>, x<diff>, x<inverse>, x<floor>
    and x<folded>, x<wrapped0>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<wrapped0>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased>, x<suffix>, x<suffix_bias>
    umulh x<floor>, x<biased>, x<reciprocal>
    sub x<diff>, x<wrapped0>, x<biased>
    madd x<native_quotient0>, x<diff>, x<inverse>, x<floor>
    msub x<remainder>, x<floor>, x<divisor>, x<biased>
    add x<native_quotient7>, x<native_quotient7>, x<remainder>, lsl #52
    adds x<reduced0>, x<native_quotient0>, #1
    adcs x<reduced1>, x<native_quotient1>, xzr
    adcs x<reduced2>, x<native_quotient2>, xzr
    adcs x<reduced3>, x<native_quotient3>, xzr
    adcs x<reduced4>, x<native_quotient4>, xzr
    adcs x<reduced5>, x<native_quotient5>, xzr
    adcs x<reduced6>, x<native_quotient6>, xzr
    adc x<reduced7>, x<native_quotient7>, xzr
    mov x<modulus_top_plus_one>, #0x1b0000000000000
    subs x<reduced7>, x<reduced7>, x<modulus_top_plus_one>
    csel x<native_quotient0>, x<reduced0>, x<native_quotient0>, cs
    csel x<native_quotient1>, x<reduced1>, x<native_quotient1>, cs
    csel x<native_quotient2>, x<reduced2>, x<native_quotient2>, cs
    csel x<native_quotient3>, x<reduced3>, x<native_quotient3>, cs
    csel x<native_quotient4>, x<reduced4>, x<native_quotient4>, cs
    csel x<native_quotient5>, x<reduced5>, x<native_quotient5>, cs
    csel x<native_quotient6>, x<reduced6>, x<native_quotient6>, cs
    csel x<native_quotient7>, x<reduced7>, x<native_quotient7>, cs
    stp x<native_quotient0>, x<native_quotient1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<native_quotient2>, x<native_quotient3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<native_quotient4>, x<native_quotient5>, [x0, #32] // @slothy:writes=[field_buffers]
    stp x<native_quotient6>, x<native_quotient7>, [x0, #48] // @slothy:writes=[field_buffers]
    umov x<wrapped0>, v16.d[1]
    umov x<scaled>, v<scaled0>.d[0]
    adds x<wrapped0>, x<wrapped0>, x<scaled>
    umov x<wrapped1>, v17.d[1]
    umov x<scaled>, v<scaled0>.d[1]
    adcs x<wrapped1>, x<wrapped1>, x<scaled>
    umov x<wrapped2>, v18.d[1]
    umov x<scaled>, v<scaled1>.d[0]
    adcs x<wrapped2>, x<wrapped2>, x<scaled>
    umov x<wrapped3>, v19.d[1]
    umov x<scaled>, v<scaled1>.d[1]
    adcs x<wrapped3>, x<wrapped3>, x<scaled>
    umov x<wrapped4>, v20.d[1]
    umov x<scaled>, v<scaled2>.d[0]
    adcs x<wrapped4>, x<wrapped4>, x<scaled>
    umov x<wrapped5>, v21.d[1]
    umov x<scaled>, v<scaled2>.d[1]
    adcs x<wrapped5>, x<wrapped5>, x<scaled>
    umov x<wrapped6>, v22.d[1]
    umov x<scaled>, v<scaled3>.d[0]
    adcs x<wrapped6>, x<wrapped6>, x<scaled>
    umov x<wrapped7>, v23.d[1]
    umov x<scaled>, v<scaled3>.d[1]
    adcs x<wrapped7>, x<wrapped7>, x<scaled>
    umov x<wrapped8>, v24.d[1]
    adc x<wrapped8>, x<wrapped8>, xzr
    movz x<reciprocal>, #0xb426
    movk x<reciprocal>, #0xd097, lsl #16
    movk x<reciprocal>, #0x425e, lsl #32
    movk x<reciprocal>, #0x97b, lsl #48
    mov x<divisor>, #27
    extr x<extra>, x<wrapped8>, x<wrapped7>, #52
    umulh x<extra_q>, x<extra>, x<reciprocal>
    msub x<extra_r>, x<extra_q>, x<divisor>, x<extra>
    and x<wrapped7>, x<wrapped7>, #0xfffffffffffff
    orr x<wrapped7>, x<wrapped7>, x<extra_r>, lsl #52
    adds x<wrapped0>, x<wrapped0>, x<extra_q>
    adcs x<wrapped1>, x<wrapped1>, xzr
    adcs x<wrapped2>, x<wrapped2>, xzr
    adcs x<wrapped3>, x<wrapped3>, xzr
    adcs x<wrapped4>, x<wrapped4>, xzr
    adcs x<wrapped5>, x<wrapped5>, xzr
    adcs x<wrapped6>, x<wrapped6>, xzr
    adc x<wrapped7>, x<wrapped7>, xzr
    movz x<inverse>, #0xda13
    movk x<inverse>, #0x684b, lsl #16
    movk x<inverse>, #0xa12f, lsl #32
    movk x<inverse>, #0x84bd, lsl #48
    mov x<suffix_bias>, #0x3600000000000000
    and x<folded>, x<wrapped7>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<wrapped7>, lsr #54
    mov x<suffix>, x<folded>
    add x<biased>, x<suffix>, x<suffix_bias>
    umulh x<floor>, x<biased>, x<reciprocal>
    sub x<diff>, x<wrapped7>, x<biased>
    madd x<native_quotient7>, x<diff>, x<inverse>, x<floor>
    and x<folded>, x<wrapped6>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<wrapped6>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased>, x<suffix>, x<suffix_bias>
    umulh x<floor>, x<biased>, x<reciprocal>
    sub x<diff>, x<wrapped6>, x<biased>
    madd x<native_quotient6>, x<diff>, x<inverse>, x<floor>
    and x<folded>, x<wrapped5>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<wrapped5>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased>, x<suffix>, x<suffix_bias>
    umulh x<floor>, x<biased>, x<reciprocal>
    sub x<diff>, x<wrapped5>, x<biased>
    madd x<native_quotient5>, x<diff>, x<inverse>, x<floor>
    and x<folded>, x<wrapped4>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<wrapped4>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased>, x<suffix>, x<suffix_bias>
    umulh x<floor>, x<biased>, x<reciprocal>
    sub x<diff>, x<wrapped4>, x<biased>
    madd x<native_quotient4>, x<diff>, x<inverse>, x<floor>
    and x<folded>, x<wrapped3>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<wrapped3>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased>, x<suffix>, x<suffix_bias>
    umulh x<floor>, x<biased>, x<reciprocal>
    sub x<diff>, x<wrapped3>, x<biased>
    madd x<native_quotient3>, x<diff>, x<inverse>, x<floor>
    and x<folded>, x<wrapped2>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<wrapped2>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased>, x<suffix>, x<suffix_bias>
    umulh x<floor>, x<biased>, x<reciprocal>
    sub x<diff>, x<wrapped2>, x<biased>
    madd x<native_quotient2>, x<diff>, x<inverse>, x<floor>
    and x<folded>, x<wrapped1>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<wrapped1>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased>, x<suffix>, x<suffix_bias>
    umulh x<floor>, x<biased>, x<reciprocal>
    sub x<diff>, x<wrapped1>, x<biased>
    madd x<native_quotient1>, x<diff>, x<inverse>, x<floor>
    and x<folded>, x<wrapped0>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<wrapped0>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased>, x<suffix>, x<suffix_bias>
    umulh x<floor>, x<biased>, x<reciprocal>
    sub x<diff>, x<wrapped0>, x<biased>
    madd x<native_quotient0>, x<diff>, x<inverse>, x<floor>
    msub x<remainder>, x<floor>, x<divisor>, x<biased>
    add x<native_quotient7>, x<native_quotient7>, x<remainder>, lsl #52
    adds x<reduced0>, x<native_quotient0>, #1
    adcs x<reduced1>, x<native_quotient1>, xzr
    adcs x<reduced2>, x<native_quotient2>, xzr
    adcs x<reduced3>, x<native_quotient3>, xzr
    adcs x<reduced4>, x<native_quotient4>, xzr
    adcs x<reduced5>, x<native_quotient5>, xzr
    adcs x<reduced6>, x<native_quotient6>, xzr
    adc x<reduced7>, x<native_quotient7>, xzr
    mov x<modulus_top_plus_one>, #0x1b0000000000000
    subs x<reduced7>, x<reduced7>, x<modulus_top_plus_one>
    csel x<native_quotient0>, x<reduced0>, x<native_quotient0>, cs
    csel x<native_quotient1>, x<reduced1>, x<native_quotient1>, cs
    csel x<native_quotient2>, x<reduced2>, x<native_quotient2>, cs
    csel x<native_quotient3>, x<reduced3>, x<native_quotient3>, cs
    csel x<native_quotient4>, x<reduced4>, x<native_quotient4>, cs
    csel x<native_quotient5>, x<reduced5>, x<native_quotient5>, cs
    csel x<native_quotient6>, x<reduced6>, x<native_quotient6>, cs
    csel x<native_quotient7>, x<reduced7>, x<native_quotient7>, cs
    stp x<native_quotient0>, x<native_quotient1>, [x0, #64] // @slothy:writes=[field_buffers]
    stp x<native_quotient2>, x<native_quotient3>, [x0, #80] // @slothy:writes=[field_buffers]
    stp x<native_quotient4>, x<native_quotient5>, [x0, #96] // @slothy:writes=[field_buffers]
    stp x<native_quotient6>, x<native_quotient7>, [x0, #112] // @slothy:writes=[field_buffers]
slothy_zone1_end:
    add x0, x0, #128
    add x1, x1, #128
    add x2, x2, #128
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
.size fe27t2p500m1_xp2a1_mul4, .-fe27t2p500m1_xp2a1_mul4
.section .note.GNU-stack,"",%progbits
