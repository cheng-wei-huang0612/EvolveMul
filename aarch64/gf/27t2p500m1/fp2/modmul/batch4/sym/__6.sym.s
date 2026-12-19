// @id: gf_fp2_4x_27t2p500m1_xp2a1_modmul__6
// @tags: fp2, batch, radix30, paired-all, fmov-pack
// @parent: gf_fp2_4x_27t2p500m1_xp2a1_modmul__5
// @note: Use both NEON lanes for independent slots in all three Gauss products and retire the real parts before the last convolution.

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
    mov x25, #2
.Lfp2_mul4_loop:
slothy_zone0_begin:
    ldp x<lane_a0>, x<lane_a1>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<lane_a2>, x<lane_a3>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<lane_a4>, x<lane_a5>, [x1, #96] // @slothy:reads=[field_buffers]
    ldp x<lane_a6>, x<lane_a7>, [x1, #112] // @slothy:reads=[field_buffers]
    ldp x<lane_b0>, x<lane_b1>, [x1, #192] // @slothy:reads=[field_buffers]
    ldp x<lane_b2>, x<lane_b3>, [x1, #208] // @slothy:reads=[field_buffers]
    ldp x<lane_b4>, x<lane_b5>, [x1, #224] // @slothy:reads=[field_buffers]
    ldp x<lane_b6>, x<lane_b7>, [x1, #240] // @slothy:reads=[field_buffers]
    ubfx x<first_digit>, x<lane_a0>, #0, #30
    ubfx x<second_digit>, x<lane_b0>, #0, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d<paired_left0>, x<digit_pair>
    ubfx x<first_digit>, x<lane_a0>, #30, #30
    ubfx x<second_digit>, x<lane_b0>, #30, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v<paired_left0>.d[1], x<digit_pair>
    extr x<first_digit>, x<lane_a1>, x<lane_a0>, #60
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<lane_b1>, x<lane_b0>, #60
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d<paired_left1>, x<digit_pair>
    ubfx x<first_digit>, x<lane_a1>, #26, #30
    ubfx x<second_digit>, x<lane_b1>, #26, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v<paired_left1>.d[1], x<digit_pair>
    extr x<first_digit>, x<lane_a2>, x<lane_a1>, #56
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<lane_b2>, x<lane_b1>, #56
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d<paired_left2>, x<digit_pair>
    ubfx x<first_digit>, x<lane_a2>, #22, #30
    ubfx x<second_digit>, x<lane_b2>, #22, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v<paired_left2>.d[1], x<digit_pair>
    extr x<first_digit>, x<lane_a3>, x<lane_a2>, #52
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<lane_b3>, x<lane_b2>, #52
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d<paired_left3>, x<digit_pair>
    ubfx x<first_digit>, x<lane_a3>, #18, #30
    ubfx x<second_digit>, x<lane_b3>, #18, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v<paired_left3>.d[1], x<digit_pair>
    extr x<first_digit>, x<lane_a4>, x<lane_a3>, #48
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<lane_b4>, x<lane_b3>, #48
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d<paired_left4>, x<digit_pair>
    ubfx x<first_digit>, x<lane_a4>, #14, #30
    ubfx x<second_digit>, x<lane_b4>, #14, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v<paired_left4>.d[1], x<digit_pair>
    extr x<first_digit>, x<lane_a5>, x<lane_a4>, #44
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<lane_b5>, x<lane_b4>, #44
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d<paired_left5>, x<digit_pair>
    ubfx x<first_digit>, x<lane_a5>, #10, #30
    ubfx x<second_digit>, x<lane_b5>, #10, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v<paired_left5>.d[1], x<digit_pair>
    extr x<first_digit>, x<lane_a6>, x<lane_a5>, #40
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<lane_b6>, x<lane_b5>, #40
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d<paired_left6>, x<digit_pair>
    ubfx x<first_digit>, x<lane_a6>, #6, #30
    ubfx x<second_digit>, x<lane_b6>, #6, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v<paired_left6>.d[1], x<digit_pair>
    extr x<first_digit>, x<lane_a7>, x<lane_a6>, #36
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<lane_b7>, x<lane_b6>, #36
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d<paired_left7>, x<digit_pair>
    ubfx x<first_digit>, x<lane_a7>, #2, #30
    ubfx x<second_digit>, x<lane_b7>, #2, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v<paired_left7>.d[1], x<digit_pair>
    ubfx x<first_digit>, x<lane_a7>, #32, #25
    ubfx x<second_digit>, x<lane_b7>, #32, #25
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    dup v26.2d, x<digit_pair>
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
    fmov d16, x<combination0>
    ins v16.d[1], x<combination1>
    fmov d17, x<combination2>
    ins v17.d[1], x<combination3>
    fmov d18, x<combination4>
    ins v18.d[1], x<combination5>
    fmov d19, x<combination6>
    ins v19.d[1], x<combination7>
    ldp x<operand_real0>, x<operand_real1>, [x2, #128] // @slothy:reads=[field_buffers]
    ldp x<operand_real2>, x<operand_real3>, [x2, #144] // @slothy:reads=[field_buffers]
    ldp x<operand_real4>, x<operand_real5>, [x2, #160] // @slothy:reads=[field_buffers]
    ldp x<operand_real6>, x<operand_real7>, [x2, #176] // @slothy:reads=[field_buffers]
    ldp x<operand_imag0>, x<operand_imag1>, [x2, #192] // @slothy:reads=[field_buffers]
    ldp x<operand_imag2>, x<operand_imag3>, [x2, #208] // @slothy:reads=[field_buffers]
    ldp x<operand_imag4>, x<operand_imag5>, [x2, #224] // @slothy:reads=[field_buffers]
    ldp x<operand_imag6>, x<operand_imag7>, [x2, #240] // @slothy:reads=[field_buffers]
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
    umov x<first_difference0>, v16.d[0]
    umov x<first_difference1>, v16.d[1]
    umov x<first_difference2>, v17.d[0]
    umov x<first_difference3>, v17.d[1]
    umov x<first_difference4>, v18.d[0]
    umov x<first_difference5>, v18.d[1]
    umov x<first_difference6>, v19.d[0]
    umov x<first_difference7>, v19.d[1]
    ubfx x<first_digit>, x<first_difference0>, #0, #30
    ubfx x<second_digit>, x<combination0>, #0, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d16, x<digit_pair>
    ubfx x<first_digit>, x<first_difference0>, #30, #30
    ubfx x<second_digit>, x<combination0>, #30, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v16.d[1], x<digit_pair>
    extr x<first_digit>, x<first_difference1>, x<first_difference0>, #60
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<combination1>, x<combination0>, #60
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d17, x<digit_pair>
    ubfx x<first_digit>, x<first_difference1>, #26, #30
    ubfx x<second_digit>, x<combination1>, #26, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v17.d[1], x<digit_pair>
    extr x<first_digit>, x<first_difference2>, x<first_difference1>, #56
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<combination2>, x<combination1>, #56
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d18, x<digit_pair>
    ubfx x<first_digit>, x<first_difference2>, #22, #30
    ubfx x<second_digit>, x<combination2>, #22, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v18.d[1], x<digit_pair>
    extr x<first_digit>, x<first_difference3>, x<first_difference2>, #52
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<combination3>, x<combination2>, #52
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d19, x<digit_pair>
    ubfx x<first_digit>, x<first_difference3>, #18, #30
    ubfx x<second_digit>, x<combination3>, #18, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v19.d[1], x<digit_pair>
    extr x<first_digit>, x<first_difference4>, x<first_difference3>, #48
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<combination4>, x<combination3>, #48
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d20, x<digit_pair>
    ubfx x<first_digit>, x<first_difference4>, #14, #30
    ubfx x<second_digit>, x<combination4>, #14, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v20.d[1], x<digit_pair>
    extr x<first_digit>, x<first_difference5>, x<first_difference4>, #44
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<combination5>, x<combination4>, #44
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d21, x<digit_pair>
    ubfx x<first_digit>, x<first_difference5>, #10, #30
    ubfx x<second_digit>, x<combination5>, #10, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v21.d[1], x<digit_pair>
    extr x<first_digit>, x<first_difference6>, x<first_difference5>, #40
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<combination6>, x<combination5>, #40
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d22, x<digit_pair>
    ubfx x<first_digit>, x<first_difference6>, #6, #30
    ubfx x<second_digit>, x<combination6>, #6, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v22.d[1], x<digit_pair>
    extr x<first_digit>, x<first_difference7>, x<first_difference6>, #36
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<combination7>, x<combination6>, #36
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d23, x<digit_pair>
    ubfx x<first_digit>, x<first_difference7>, #2, #30
    ubfx x<second_digit>, x<combination7>, #2, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v23.d[1], x<digit_pair>
    ubfx x<first_digit>, x<first_difference7>, #32, #26
    ubfx x<second_digit>, x<combination7>, #32, #26
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    dup v27.2d, x<digit_pair>
    ext v24.16b, v18.16b, v18.16b, #8
    ext v25.16b, v20.16b, v20.16b, #8
    umull v<dual_column0>.2d, v<paired_left0>.2s, v16.2s
    orr v28.16b, v<dual_column0>.16b, v<dual_column0>.16b
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    umull2 v<dual_column1>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v28.2d, v<dual_column1>.2d, #30
    umull v<dual_column0>.2d, v<paired_left1>.2s, v16.2s
    umlal2 v<dual_column0>.2d, v<paired_left0>.4s, v16.4s
    umlal v<dual_column0>.2d, v<paired_left0>.2s, v17.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v28.2d, v<dual_column0>.2d, #60
    ushr v29.2d, v<dual_column0>.2d, #4
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    umull2 v<dual_column1>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v29.2d, v<dual_column1>.2d, #26
    umull v<dual_column0>.2d, v<paired_left2>.2s, v16.2s
    umlal2 v<dual_column0>.2d, v<paired_left1>.4s, v16.4s
    umlal v<dual_column0>.2d, v<paired_left1>.2s, v17.2s
    umlal2 v<dual_column0>.2d, v<paired_left0>.4s, v17.4s
    umlal v<dual_column0>.2d, v<paired_left0>.2s, v18.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v29.2d, v<dual_column0>.2d, #56
    ushr v30.2d, v<dual_column0>.2d, #8
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    umull2 v<dual_column1>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left1>.2s, v<rotated>.2s
    umlal2 v<dual_column1>.2d, v<paired_left0>.4s, v24.4s
    umlal v<dual_column1>.2d, v<paired_left0>.2s, v24.2s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v30.2d, v<dual_column1>.2d, #22
    umull v<dual_column0>.2d, v<paired_left3>.2s, v16.2s
    umlal2 v<dual_column0>.2d, v<paired_left2>.4s, v16.4s
    umlal v<dual_column0>.2d, v<paired_left2>.2s, v17.2s
    umlal2 v<dual_column0>.2d, v<paired_left1>.4s, v17.4s
    umlal v<dual_column0>.2d, v<paired_left1>.2s, v18.2s
    umlal2 v<dual_column0>.2d, v<paired_left0>.4s, v18.4s
    umlal v<dual_column0>.2d, v<paired_left0>.2s, v19.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v30.2d, v<dual_column0>.2d, #52
    ushr v31.2d, v<dual_column0>.2d, #12
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    umull2 v<dual_column1>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left2>.2s, v<rotated>.2s
    umlal2 v<dual_column1>.2d, v<paired_left1>.4s, v24.4s
    umlal v<dual_column1>.2d, v<paired_left1>.2s, v24.2s
    ext v<rotated>.16b, v19.16b, v19.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v31.2d, v<dual_column1>.2d, #18
    umull v<dual_column0>.2d, v<paired_left4>.2s, v16.2s
    umlal2 v<dual_column0>.2d, v<paired_left3>.4s, v16.4s
    umlal v<dual_column0>.2d, v<paired_left3>.2s, v17.2s
    umlal2 v<dual_column0>.2d, v<paired_left2>.4s, v17.4s
    umlal v<dual_column0>.2d, v<paired_left2>.2s, v18.2s
    umlal2 v<dual_column0>.2d, v<paired_left1>.4s, v18.4s
    umlal v<dual_column0>.2d, v<paired_left1>.2s, v19.2s
    umlal2 v<dual_column0>.2d, v<paired_left0>.4s, v19.4s
    umlal v<dual_column0>.2d, v<paired_left0>.2s, v20.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v31.2d, v<dual_column0>.2d, #48
    ushr v<paired_word4>.2d, v<dual_column0>.2d, #16
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    umull2 v<dual_column1>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left3>.2s, v<rotated>.2s
    umlal2 v<dual_column1>.2d, v<paired_left2>.4s, v24.4s
    umlal v<dual_column1>.2d, v<paired_left2>.2s, v24.2s
    ext v<rotated>.16b, v19.16b, v19.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left1>.2s, v<rotated>.2s
    umlal2 v<dual_column1>.2d, v<paired_left0>.4s, v25.4s
    umlal v<dual_column1>.2d, v<paired_left0>.2s, v25.2s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v<paired_word4>.2d, v<dual_column1>.2d, #14
    umull v<dual_column0>.2d, v<paired_left5>.2s, v16.2s
    umlal2 v<dual_column0>.2d, v<paired_left4>.4s, v16.4s
    umlal v<dual_column0>.2d, v<paired_left4>.2s, v17.2s
    umlal2 v<dual_column0>.2d, v<paired_left3>.4s, v17.4s
    umlal v<dual_column0>.2d, v<paired_left3>.2s, v18.2s
    umlal2 v<dual_column0>.2d, v<paired_left2>.4s, v18.4s
    umlal v<dual_column0>.2d, v<paired_left2>.2s, v19.2s
    umlal2 v<dual_column0>.2d, v<paired_left1>.4s, v19.4s
    umlal v<dual_column0>.2d, v<paired_left1>.2s, v20.2s
    umlal2 v<dual_column0>.2d, v<paired_left0>.4s, v20.4s
    umlal v<dual_column0>.2d, v<paired_left0>.2s, v21.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v<paired_word4>.2d, v<dual_column0>.2d, #44
    ushr v<paired_word5>.2d, v<dual_column0>.2d, #20
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    umull2 v<dual_column1>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left4>.2s, v<rotated>.2s
    umlal2 v<dual_column1>.2d, v<paired_left3>.4s, v24.4s
    umlal v<dual_column1>.2d, v<paired_left3>.2s, v24.2s
    ext v<rotated>.16b, v19.16b, v19.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left2>.2s, v<rotated>.2s
    umlal2 v<dual_column1>.2d, v<paired_left1>.4s, v25.4s
    umlal v<dual_column1>.2d, v<paired_left1>.2s, v25.2s
    ext v<rotated>.16b, v21.16b, v21.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v<paired_word5>.2d, v<dual_column1>.2d, #10
    umull v<dual_column0>.2d, v<paired_left6>.2s, v16.2s
    umlal2 v<dual_column0>.2d, v<paired_left5>.4s, v16.4s
    umlal v<dual_column0>.2d, v<paired_left5>.2s, v17.2s
    umlal2 v<dual_column0>.2d, v<paired_left4>.4s, v17.4s
    umlal v<dual_column0>.2d, v<paired_left4>.2s, v18.2s
    umlal2 v<dual_column0>.2d, v<paired_left3>.4s, v18.4s
    umlal v<dual_column0>.2d, v<paired_left3>.2s, v19.2s
    umlal2 v<dual_column0>.2d, v<paired_left2>.4s, v19.4s
    umlal v<dual_column0>.2d, v<paired_left2>.2s, v20.2s
    umlal2 v<dual_column0>.2d, v<paired_left1>.4s, v20.4s
    umlal v<dual_column0>.2d, v<paired_left1>.2s, v21.2s
    umlal2 v<dual_column0>.2d, v<paired_left0>.4s, v21.4s
    umlal v<dual_column0>.2d, v<paired_left0>.2s, v22.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v<paired_word5>.2d, v<dual_column0>.2d, #40
    ushr v<paired_word6>.2d, v<dual_column0>.2d, #24
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    umull2 v<dual_column1>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left5>.2s, v<rotated>.2s
    umlal2 v<dual_column1>.2d, v<paired_left4>.4s, v24.4s
    umlal v<dual_column1>.2d, v<paired_left4>.2s, v24.2s
    ext v<rotated>.16b, v19.16b, v19.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left3>.2s, v<rotated>.2s
    umlal2 v<dual_column1>.2d, v<paired_left2>.4s, v25.4s
    umlal v<dual_column1>.2d, v<paired_left2>.2s, v25.2s
    ext v<rotated>.16b, v21.16b, v21.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v22.16b, v22.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v<paired_word6>.2d, v<dual_column1>.2d, #6
    umull v<dual_column0>.2d, v<paired_left7>.2s, v16.2s
    umlal2 v<dual_column0>.2d, v<paired_left6>.4s, v16.4s
    umlal v<dual_column0>.2d, v<paired_left6>.2s, v17.2s
    umlal2 v<dual_column0>.2d, v<paired_left5>.4s, v17.4s
    umlal v<dual_column0>.2d, v<paired_left5>.2s, v18.2s
    umlal2 v<dual_column0>.2d, v<paired_left4>.4s, v18.4s
    umlal v<dual_column0>.2d, v<paired_left4>.2s, v19.2s
    umlal2 v<dual_column0>.2d, v<paired_left3>.4s, v19.4s
    umlal v<dual_column0>.2d, v<paired_left3>.2s, v20.2s
    umlal2 v<dual_column0>.2d, v<paired_left2>.4s, v20.4s
    umlal v<dual_column0>.2d, v<paired_left2>.2s, v21.2s
    umlal2 v<dual_column0>.2d, v<paired_left1>.4s, v21.4s
    umlal v<dual_column0>.2d, v<paired_left1>.2s, v22.2s
    umlal2 v<dual_column0>.2d, v<paired_left0>.4s, v22.4s
    umlal v<dual_column0>.2d, v<paired_left0>.2s, v23.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v<paired_word6>.2d, v<dual_column0>.2d, #36
    ushr v<paired_word7>.2d, v<dual_column0>.2d, #28
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    umull2 v<dual_column1>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left6>.2s, v<rotated>.2s
    umlal2 v<dual_column1>.2d, v<paired_left5>.4s, v24.4s
    umlal v<dual_column1>.2d, v<paired_left5>.2s, v24.2s
    ext v<rotated>.16b, v19.16b, v19.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left4>.2s, v<rotated>.2s
    umlal2 v<dual_column1>.2d, v<paired_left3>.4s, v25.4s
    umlal v<dual_column1>.2d, v<paired_left3>.2s, v25.2s
    ext v<rotated>.16b, v21.16b, v21.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v22.16b, v22.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v23.16b, v23.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v<paired_word7>.2d, v<dual_column1>.2d, #2
    umull v<dual_column0>.2d, v26.2s, v16.2s
    umlal2 v<dual_column0>.2d, v<paired_left7>.4s, v16.4s
    umlal v<dual_column0>.2d, v<paired_left7>.2s, v17.2s
    umlal2 v<dual_column0>.2d, v<paired_left6>.4s, v17.4s
    umlal v<dual_column0>.2d, v<paired_left6>.2s, v18.2s
    umlal2 v<dual_column0>.2d, v<paired_left5>.4s, v18.4s
    umlal v<dual_column0>.2d, v<paired_left5>.2s, v19.2s
    umlal2 v<dual_column0>.2d, v<paired_left4>.4s, v19.4s
    umlal v<dual_column0>.2d, v<paired_left4>.2s, v20.2s
    umlal2 v<dual_column0>.2d, v<paired_left3>.4s, v20.4s
    umlal v<dual_column0>.2d, v<paired_left3>.2s, v21.2s
    umlal2 v<dual_column0>.2d, v<paired_left2>.4s, v21.4s
    umlal v<dual_column0>.2d, v<paired_left2>.2s, v22.2s
    umlal2 v<dual_column0>.2d, v<paired_left1>.4s, v22.4s
    umlal v<dual_column0>.2d, v<paired_left1>.2s, v23.2s
    umlal2 v<dual_column0>.2d, v<paired_left0>.4s, v23.4s
    umlal v<dual_column0>.2d, v<paired_left0>.2s, v27.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v<paired_word7>.2d, v<dual_column0>.2d, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    umull v<dual_column1>.2d, v26.2s, v<rotated>.2s
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left7>.2s, v<rotated>.2s
    umlal2 v<dual_column1>.2d, v<paired_left6>.4s, v24.4s
    umlal v<dual_column1>.2d, v<paired_left6>.2s, v24.2s
    ext v<rotated>.16b, v19.16b, v19.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left5>.2s, v<rotated>.2s
    umlal2 v<dual_column1>.2d, v<paired_left4>.4s, v25.4s
    umlal v<dual_column1>.2d, v<paired_left4>.2s, v25.2s
    ext v<rotated>.16b, v21.16b, v21.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v22.16b, v22.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v23.16b, v23.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left0>.4s, v<rotated>.4s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v<paired_word7>.2d, v<dual_column1>.2d, #62
    ushr v16.2d, v<dual_column1>.2d, #2
    umull v<dual_column0>.2d, v26.2s, v17.2s
    umlal2 v<dual_column0>.2d, v<paired_left7>.4s, v17.4s
    umlal v<dual_column0>.2d, v<paired_left7>.2s, v18.2s
    umlal2 v<dual_column0>.2d, v<paired_left6>.4s, v18.4s
    umlal v<dual_column0>.2d, v<paired_left6>.2s, v19.2s
    umlal2 v<dual_column0>.2d, v<paired_left5>.4s, v19.4s
    umlal v<dual_column0>.2d, v<paired_left5>.2s, v20.2s
    umlal2 v<dual_column0>.2d, v<paired_left4>.4s, v20.4s
    umlal v<dual_column0>.2d, v<paired_left4>.2s, v21.2s
    umlal2 v<dual_column0>.2d, v<paired_left3>.4s, v21.4s
    umlal v<dual_column0>.2d, v<paired_left3>.2s, v22.2s
    umlal2 v<dual_column0>.2d, v<paired_left2>.4s, v22.4s
    umlal v<dual_column0>.2d, v<paired_left2>.2s, v23.2s
    umlal2 v<dual_column0>.2d, v<paired_left1>.4s, v23.4s
    umlal v<dual_column0>.2d, v<paired_left1>.2s, v27.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v16.2d, v<dual_column0>.2d, #28
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    umull v<dual_column1>.2d, v26.2s, v<rotated>.2s
    umlal2 v<dual_column1>.2d, v<paired_left7>.4s, v24.4s
    umlal v<dual_column1>.2d, v<paired_left7>.2s, v24.2s
    ext v<rotated>.16b, v19.16b, v19.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left6>.2s, v<rotated>.2s
    umlal2 v<dual_column1>.2d, v<paired_left5>.4s, v25.4s
    umlal v<dual_column1>.2d, v<paired_left5>.2s, v25.2s
    ext v<rotated>.16b, v21.16b, v21.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v22.16b, v22.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v23.16b, v23.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left1>.4s, v<rotated>.4s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v16.2d, v<dual_column1>.2d, #58
    ushr v17.2d, v<dual_column1>.2d, #6
    umull v<dual_column0>.2d, v26.2s, v18.2s
    umlal2 v<dual_column0>.2d, v<paired_left7>.4s, v18.4s
    umlal v<dual_column0>.2d, v<paired_left7>.2s, v19.2s
    umlal2 v<dual_column0>.2d, v<paired_left6>.4s, v19.4s
    umlal v<dual_column0>.2d, v<paired_left6>.2s, v20.2s
    umlal2 v<dual_column0>.2d, v<paired_left5>.4s, v20.4s
    umlal v<dual_column0>.2d, v<paired_left5>.2s, v21.2s
    umlal2 v<dual_column0>.2d, v<paired_left4>.4s, v21.4s
    umlal v<dual_column0>.2d, v<paired_left4>.2s, v22.2s
    umlal2 v<dual_column0>.2d, v<paired_left3>.4s, v22.4s
    umlal v<dual_column0>.2d, v<paired_left3>.2s, v23.2s
    umlal2 v<dual_column0>.2d, v<paired_left2>.4s, v23.4s
    umlal v<dual_column0>.2d, v<paired_left2>.2s, v27.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v17.2d, v<dual_column0>.2d, #24
    umull v<dual_column1>.2d, v26.2s, v24.2s
    ext v<rotated>.16b, v19.16b, v19.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left7>.2s, v<rotated>.2s
    umlal2 v<dual_column1>.2d, v<paired_left6>.4s, v25.4s
    umlal v<dual_column1>.2d, v<paired_left6>.2s, v25.2s
    ext v<rotated>.16b, v21.16b, v21.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v22.16b, v22.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v23.16b, v23.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left2>.4s, v<rotated>.4s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v17.2d, v<dual_column1>.2d, #54
    ushr v18.2d, v<dual_column1>.2d, #10
    umull v<dual_column0>.2d, v26.2s, v19.2s
    umlal2 v<dual_column0>.2d, v<paired_left7>.4s, v19.4s
    umlal v<dual_column0>.2d, v<paired_left7>.2s, v20.2s
    umlal2 v<dual_column0>.2d, v<paired_left6>.4s, v20.4s
    umlal v<dual_column0>.2d, v<paired_left6>.2s, v21.2s
    umlal2 v<dual_column0>.2d, v<paired_left5>.4s, v21.4s
    umlal v<dual_column0>.2d, v<paired_left5>.2s, v22.2s
    umlal2 v<dual_column0>.2d, v<paired_left4>.4s, v22.4s
    umlal v<dual_column0>.2d, v<paired_left4>.2s, v23.2s
    umlal2 v<dual_column0>.2d, v<paired_left3>.4s, v23.4s
    umlal v<dual_column0>.2d, v<paired_left3>.2s, v27.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v18.2d, v<dual_column0>.2d, #20
    ext v<rotated>.16b, v19.16b, v19.16b, #8
    umull v<dual_column1>.2d, v26.2s, v<rotated>.2s
    umlal2 v<dual_column1>.2d, v<paired_left7>.4s, v25.4s
    umlal v<dual_column1>.2d, v<paired_left7>.2s, v25.2s
    ext v<rotated>.16b, v21.16b, v21.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v22.16b, v22.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v23.16b, v23.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left3>.4s, v<rotated>.4s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v18.2d, v<dual_column1>.2d, #50
    ushr v19.2d, v<dual_column1>.2d, #14
    umull v<dual_column0>.2d, v26.2s, v20.2s
    umlal2 v<dual_column0>.2d, v<paired_left7>.4s, v20.4s
    umlal v<dual_column0>.2d, v<paired_left7>.2s, v21.2s
    umlal2 v<dual_column0>.2d, v<paired_left6>.4s, v21.4s
    umlal v<dual_column0>.2d, v<paired_left6>.2s, v22.2s
    umlal2 v<dual_column0>.2d, v<paired_left5>.4s, v22.4s
    umlal v<dual_column0>.2d, v<paired_left5>.2s, v23.2s
    umlal2 v<dual_column0>.2d, v<paired_left4>.4s, v23.4s
    umlal v<dual_column0>.2d, v<paired_left4>.2s, v27.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v19.2d, v<dual_column0>.2d, #16
    umull v<dual_column1>.2d, v26.2s, v25.2s
    ext v<rotated>.16b, v21.16b, v21.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v22.16b, v22.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v23.16b, v23.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left4>.4s, v<rotated>.4s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v19.2d, v<dual_column1>.2d, #46
    ushr v20.2d, v<dual_column1>.2d, #18
    umull v<dual_column0>.2d, v26.2s, v21.2s
    umlal2 v<dual_column0>.2d, v<paired_left7>.4s, v21.4s
    umlal v<dual_column0>.2d, v<paired_left7>.2s, v22.2s
    umlal2 v<dual_column0>.2d, v<paired_left6>.4s, v22.4s
    umlal v<dual_column0>.2d, v<paired_left6>.2s, v23.2s
    umlal2 v<dual_column0>.2d, v<paired_left5>.4s, v23.4s
    umlal v<dual_column0>.2d, v<paired_left5>.2s, v27.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v20.2d, v<dual_column0>.2d, #12
    ext v<rotated>.16b, v21.16b, v21.16b, #8
    umull v<dual_column1>.2d, v26.2s, v<rotated>.2s
    ext v<rotated>.16b, v22.16b, v22.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v23.16b, v23.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left5>.4s, v<rotated>.4s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v20.2d, v<dual_column1>.2d, #42
    ushr v21.2d, v<dual_column1>.2d, #22
    umull v<dual_column0>.2d, v26.2s, v22.2s
    umlal2 v<dual_column0>.2d, v<paired_left7>.4s, v22.4s
    umlal v<dual_column0>.2d, v<paired_left7>.2s, v23.2s
    umlal2 v<dual_column0>.2d, v<paired_left6>.4s, v23.4s
    umlal v<dual_column0>.2d, v<paired_left6>.2s, v27.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v21.2d, v<dual_column0>.2d, #8
    ext v<rotated>.16b, v22.16b, v22.16b, #8
    umull v<dual_column1>.2d, v26.2s, v<rotated>.2s
    ext v<rotated>.16b, v23.16b, v23.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left6>.4s, v<rotated>.4s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v21.2d, v<dual_column1>.2d, #38
    ushr v22.2d, v<dual_column1>.2d, #26
    umull v<dual_column0>.2d, v26.2s, v23.2s
    umlal2 v<dual_column0>.2d, v<paired_left7>.4s, v23.4s
    umlal v<dual_column0>.2d, v<paired_left7>.2s, v27.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v22.2d, v<dual_column0>.2d, #4
    ext v<rotated>.16b, v23.16b, v23.16b, #8
    umull v<dual_column1>.2d, v26.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left7>.4s, v<rotated>.4s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v22.2d, v<dual_column1>.2d, #34
    umull v<dual_column0>.2d, v26.2s, v27.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    orr v23.16b, v<dual_column0>.16b, v<dual_column0>.16b
    uzp2 v24.2d, v16.2d, v17.2d
    uzp2 v25.2d, v18.2d, v19.2d
    uzp2 v26.2d, v20.2d, v21.2d
    uzp2 v27.2d, v22.2d, v23.2d
    umov x<product0>, v28.d[0]
    umov x<product1>, v29.d[0]
    umov x<product2>, v30.d[0]
    umov x<product3>, v31.d[0]
    umov x<product4>, v<paired_word4>.d[0]
    umov x<product5>, v<paired_word5>.d[0]
    umov x<product6>, v<paired_word6>.d[0]
    umov x<product7>, v<paired_word7>.d[0]
    umov x<product8>, v16.d[0]
    umov x<product9>, v17.d[0]
    umov x<product10>, v18.d[0]
    umov x<product11>, v19.d[0]
    umov x<product12>, v20.d[0]
    umov x<product13>, v21.d[0]
    umov x<product14>, v22.d[0]
    umov x<product15>, v23.d[0]
    extr x<upper0>, x<product8>, x<product7>, #52
    extr x<upper1>, x<product9>, x<product8>, #52
    extr x<upper2>, x<product10>, x<product9>, #52
    extr x<upper3>, x<product11>, x<product10>, #52
    extr x<upper4>, x<product12>, x<product11>, #52
    extr x<upper5>, x<product13>, x<product12>, #52
    extr x<upper6>, x<product14>, x<product13>, #52
    extr x<upper7>, x<product15>, x<product14>, #52
    and x<product7>, x<product7>, #0xfffffffffffff
    mov x<factor>, #27
    umulh x<upper_mul0>, x<product0>, x<factor>
    mul x<product0>, x<product0>, x<factor>
    umulh x<upper_mul1>, x<product1>, x<factor>
    mul x<product1>, x<product1>, x<factor>
    adds x<product1>, x<product1>, x<upper_mul0>
    umulh x<upper_mul0>, x<product2>, x<factor>
    mul x<product2>, x<product2>, x<factor>
    adcs x<product2>, x<product2>, x<upper_mul1>
    umulh x<upper_mul1>, x<product3>, x<factor>
    mul x<product3>, x<product3>, x<factor>
    adcs x<product3>, x<product3>, x<upper_mul0>
    umulh x<upper_mul0>, x<product4>, x<factor>
    mul x<product4>, x<product4>, x<factor>
    adcs x<product4>, x<product4>, x<upper_mul1>
    umulh x<upper_mul1>, x<product5>, x<factor>
    mul x<product5>, x<product5>, x<factor>
    adcs x<product5>, x<product5>, x<upper_mul0>
    umulh x<upper_mul0>, x<product6>, x<factor>
    mul x<product6>, x<product6>, x<factor>
    adcs x<product6>, x<product6>, x<upper_mul1>
    mul x<product7>, x<product7>, x<factor>
    adc x<product7>, x<product7>, x<upper_mul0>
    adds x<product0>, x<product0>, x<upper0>
    adcs x<product1>, x<product1>, x<upper1>
    adcs x<product2>, x<product2>, x<upper2>
    adcs x<product3>, x<product3>, x<upper3>
    adcs x<product4>, x<product4>, x<upper4>
    adcs x<product5>, x<product5>, x<upper5>
    adcs x<product6>, x<product6>, x<upper6>
    adc x<product7>, x<product7>, x<upper7>
    fmov d20, x<product0>
    ins v20.d[1], x<product1>
    fmov d21, x<product2>
    ins v21.d[1], x<product3>
    fmov d22, x<product4>
    ins v22.d[1], x<product5>
    fmov d23, x<product6>
    ins v23.d[1], x<product7>
    umov x<product0>, v28.d[1]
    umov x<product1>, v29.d[1]
    umov x<product2>, v30.d[1]
    umov x<product3>, v31.d[1]
    umov x<product4>, v<paired_word4>.d[1]
    umov x<product5>, v<paired_word5>.d[1]
    umov x<product6>, v<paired_word6>.d[1]
    umov x<product7>, v<paired_word7>.d[1]
    umov x<product8>, v24.d[0]
    umov x<product9>, v24.d[1]
    umov x<product10>, v25.d[0]
    umov x<product11>, v25.d[1]
    umov x<product12>, v26.d[0]
    umov x<product13>, v26.d[1]
    umov x<product14>, v27.d[0]
    umov x<product15>, v27.d[1]
    extr x<upper0>, x<product8>, x<product7>, #52
    extr x<upper1>, x<product9>, x<product8>, #52
    extr x<upper2>, x<product10>, x<product9>, #52
    extr x<upper3>, x<product11>, x<product10>, #52
    extr x<upper4>, x<product12>, x<product11>, #52
    extr x<upper5>, x<product13>, x<product12>, #52
    extr x<upper6>, x<product14>, x<product13>, #52
    extr x<upper7>, x<product15>, x<product14>, #52
    and x<product7>, x<product7>, #0xfffffffffffff
    mov x<factor>, #27
    umulh x<upper_mul0>, x<product0>, x<factor>
    mul x<product0>, x<product0>, x<factor>
    umulh x<upper_mul1>, x<product1>, x<factor>
    mul x<product1>, x<product1>, x<factor>
    adds x<product1>, x<product1>, x<upper_mul0>
    umulh x<upper_mul0>, x<product2>, x<factor>
    mul x<product2>, x<product2>, x<factor>
    adcs x<product2>, x<product2>, x<upper_mul1>
    umulh x<upper_mul1>, x<product3>, x<factor>
    mul x<product3>, x<product3>, x<factor>
    adcs x<product3>, x<product3>, x<upper_mul0>
    umulh x<upper_mul0>, x<product4>, x<factor>
    mul x<product4>, x<product4>, x<factor>
    adcs x<product4>, x<product4>, x<upper_mul1>
    umulh x<upper_mul1>, x<product5>, x<factor>
    mul x<product5>, x<product5>, x<factor>
    adcs x<product5>, x<product5>, x<upper_mul0>
    umulh x<upper_mul0>, x<product6>, x<factor>
    mul x<product6>, x<product6>, x<factor>
    adcs x<product6>, x<product6>, x<upper_mul1>
    mul x<product7>, x<product7>, x<factor>
    adc x<product7>, x<product7>, x<upper_mul0>
    adds x<product0>, x<product0>, x<upper0>
    adcs x<product1>, x<product1>, x<upper1>
    adcs x<product2>, x<product2>, x<upper2>
    adcs x<product3>, x<product3>, x<upper3>
    adcs x<product4>, x<product4>, x<upper4>
    adcs x<product5>, x<product5>, x<upper5>
    adcs x<product6>, x<product6>, x<upper6>
    adc x<product7>, x<product7>, x<upper7>
    fmov d16, x<product0>
    ins v16.d[1], x<product1>
    fmov d17, x<product2>
    ins v17.d[1], x<product3>
    fmov d18, x<product4>
    ins v18.d[1], x<product5>
    fmov d19, x<product6>
    ins v19.d[1], x<product7>
slothy_zone0_end:

slothy_zone1_begin:
    ldp x<operand_real0>, x<operand_real1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<operand_real2>, x<operand_real3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<operand_real4>, x<operand_real5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<operand_real6>, x<operand_real7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<operand_imag0>, x<operand_imag1>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<operand_imag2>, x<operand_imag3>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<operand_imag4>, x<operand_imag5>, [x1, #96] // @slothy:reads=[field_buffers]
    ldp x<operand_imag6>, x<operand_imag7>, [x1, #112] // @slothy:reads=[field_buffers]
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
    fmov d<first_input0>, x<combination0>
    ins v<first_input0>.d[1], x<combination1>
    fmov d<first_input1>, x<combination2>
    ins v<first_input1>.d[1], x<combination3>
    fmov d<first_input2>, x<combination4>
    ins v<first_input2>.d[1], x<combination5>
    fmov d<first_input3>, x<combination6>
    ins v<first_input3>.d[1], x<combination7>
    ldp x<operand_real0>, x<operand_real1>, [x1, #128] // @slothy:reads=[field_buffers]
    ldp x<operand_real2>, x<operand_real3>, [x1, #144] // @slothy:reads=[field_buffers]
    ldp x<operand_real4>, x<operand_real5>, [x1, #160] // @slothy:reads=[field_buffers]
    ldp x<operand_real6>, x<operand_real7>, [x1, #176] // @slothy:reads=[field_buffers]
    ldp x<operand_imag0>, x<operand_imag1>, [x1, #192] // @slothy:reads=[field_buffers]
    ldp x<operand_imag2>, x<operand_imag3>, [x1, #208] // @slothy:reads=[field_buffers]
    ldp x<operand_imag4>, x<operand_imag5>, [x1, #224] // @slothy:reads=[field_buffers]
    ldp x<operand_imag6>, x<operand_imag7>, [x1, #240] // @slothy:reads=[field_buffers]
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
    umov x<first_left0>, v<first_input0>.d[0]
    umov x<first_left1>, v<first_input0>.d[1]
    umov x<first_left2>, v<first_input1>.d[0]
    umov x<first_left3>, v<first_input1>.d[1]
    umov x<first_left4>, v<first_input2>.d[0]
    umov x<first_left5>, v<first_input2>.d[1]
    umov x<first_left6>, v<first_input3>.d[0]
    umov x<first_left7>, v<first_input3>.d[1]
    ubfx x<first_digit>, x<first_left0>, #0, #30
    ubfx x<second_digit>, x<combination0>, #0, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d<paired_left0>, x<digit_pair>
    ubfx x<first_digit>, x<first_left0>, #30, #30
    ubfx x<second_digit>, x<combination0>, #30, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v<paired_left0>.d[1], x<digit_pair>
    extr x<first_digit>, x<first_left1>, x<first_left0>, #60
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<combination1>, x<combination0>, #60
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d<paired_left1>, x<digit_pair>
    ubfx x<first_digit>, x<first_left1>, #26, #30
    ubfx x<second_digit>, x<combination1>, #26, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v<paired_left1>.d[1], x<digit_pair>
    extr x<first_digit>, x<first_left2>, x<first_left1>, #56
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<combination2>, x<combination1>, #56
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d<paired_left2>, x<digit_pair>
    ubfx x<first_digit>, x<first_left2>, #22, #30
    ubfx x<second_digit>, x<combination2>, #22, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v<paired_left2>.d[1], x<digit_pair>
    extr x<first_digit>, x<first_left3>, x<first_left2>, #52
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<combination3>, x<combination2>, #52
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d<paired_left3>, x<digit_pair>
    ubfx x<first_digit>, x<first_left3>, #18, #30
    ubfx x<second_digit>, x<combination3>, #18, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v<paired_left3>.d[1], x<digit_pair>
    extr x<first_digit>, x<first_left4>, x<first_left3>, #48
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<combination4>, x<combination3>, #48
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d<paired_left4>, x<digit_pair>
    ubfx x<first_digit>, x<first_left4>, #14, #30
    ubfx x<second_digit>, x<combination4>, #14, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v<paired_left4>.d[1], x<digit_pair>
    extr x<first_digit>, x<first_left5>, x<first_left4>, #44
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<combination5>, x<combination4>, #44
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d<paired_left5>, x<digit_pair>
    ubfx x<first_digit>, x<first_left5>, #10, #30
    ubfx x<second_digit>, x<combination5>, #10, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v<paired_left5>.d[1], x<digit_pair>
    extr x<first_digit>, x<first_left6>, x<first_left5>, #40
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<combination6>, x<combination5>, #40
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d<paired_left6>, x<digit_pair>
    ubfx x<first_digit>, x<first_left6>, #6, #30
    ubfx x<second_digit>, x<combination6>, #6, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v<paired_left6>.d[1], x<digit_pair>
    extr x<first_digit>, x<first_left7>, x<first_left6>, #36
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<combination7>, x<combination6>, #36
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d<paired_left7>, x<digit_pair>
    ubfx x<first_digit>, x<first_left7>, #2, #30
    ubfx x<second_digit>, x<combination7>, #2, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v<paired_left7>.d[1], x<digit_pair>
    ubfx x<first_digit>, x<first_left7>, #32, #26
    ubfx x<second_digit>, x<combination7>, #32, #26
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    dup v<paired_left8>.2d, x<digit_pair>
    ldp x<lane_a0>, x<lane_a1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<lane_a2>, x<lane_a3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<lane_a4>, x<lane_a5>, [x2, #32] // @slothy:reads=[field_buffers]
    ldp x<lane_a6>, x<lane_a7>, [x2, #48] // @slothy:reads=[field_buffers]
    ldp x<lane_b0>, x<lane_b1>, [x2, #128] // @slothy:reads=[field_buffers]
    ldp x<lane_b2>, x<lane_b3>, [x2, #144] // @slothy:reads=[field_buffers]
    ldp x<lane_b4>, x<lane_b5>, [x2, #160] // @slothy:reads=[field_buffers]
    ldp x<lane_b6>, x<lane_b7>, [x2, #176] // @slothy:reads=[field_buffers]
    ubfx x<first_digit>, x<lane_a0>, #0, #30
    ubfx x<second_digit>, x<lane_b0>, #0, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d24, x<digit_pair>
    ubfx x<first_digit>, x<lane_a0>, #30, #30
    ubfx x<second_digit>, x<lane_b0>, #30, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v24.d[1], x<digit_pair>
    extr x<first_digit>, x<lane_a1>, x<lane_a0>, #60
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<lane_b1>, x<lane_b0>, #60
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d25, x<digit_pair>
    ubfx x<first_digit>, x<lane_a1>, #26, #30
    ubfx x<second_digit>, x<lane_b1>, #26, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v25.d[1], x<digit_pair>
    extr x<first_digit>, x<lane_a2>, x<lane_a1>, #56
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<lane_b2>, x<lane_b1>, #56
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d26, x<digit_pair>
    ubfx x<first_digit>, x<lane_a2>, #22, #30
    ubfx x<second_digit>, x<lane_b2>, #22, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v26.d[1], x<digit_pair>
    extr x<first_digit>, x<lane_a3>, x<lane_a2>, #52
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<lane_b3>, x<lane_b2>, #52
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d27, x<digit_pair>
    ubfx x<first_digit>, x<lane_a3>, #18, #30
    ubfx x<second_digit>, x<lane_b3>, #18, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v27.d[1], x<digit_pair>
    extr x<first_digit>, x<lane_a4>, x<lane_a3>, #48
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<lane_b4>, x<lane_b3>, #48
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d28, x<digit_pair>
    ubfx x<first_digit>, x<lane_a4>, #14, #30
    ubfx x<second_digit>, x<lane_b4>, #14, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v28.d[1], x<digit_pair>
    extr x<first_digit>, x<lane_a5>, x<lane_a4>, #44
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<lane_b5>, x<lane_b4>, #44
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d29, x<digit_pair>
    ubfx x<first_digit>, x<lane_a5>, #10, #30
    ubfx x<second_digit>, x<lane_b5>, #10, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v29.d[1], x<digit_pair>
    extr x<first_digit>, x<lane_a6>, x<lane_a5>, #40
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<lane_b6>, x<lane_b5>, #40
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d30, x<digit_pair>
    ubfx x<first_digit>, x<lane_a6>, #6, #30
    ubfx x<second_digit>, x<lane_b6>, #6, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v30.d[1], x<digit_pair>
    extr x<first_digit>, x<lane_a7>, x<lane_a6>, #36
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<lane_b7>, x<lane_b6>, #36
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d31, x<digit_pair>
    ubfx x<first_digit>, x<lane_a7>, #2, #30
    ubfx x<second_digit>, x<lane_b7>, #2, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v31.d[1], x<digit_pair>
    ubfx x<first_digit>, x<lane_a7>, #32, #25
    ubfx x<second_digit>, x<lane_b7>, #32, #25
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    dup v<paired_right_top>.2d, x<digit_pair>
    umull v<dual_column0>.2d, v<paired_left0>.2s, v24.2s
    orr v<packed_low0>.16b, v<dual_column0>.16b, v<dual_column0>.16b
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull2 v<dual_column1>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v<packed_low0>.2d, v<dual_column1>.2d, #30
    umull v<dual_column0>.2d, v<paired_left1>.2s, v24.2s
    umlal2 v<dual_column0>.2d, v<paired_left0>.4s, v24.4s
    umlal v<dual_column0>.2d, v<paired_left0>.2s, v25.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v<packed_low0>.2d, v<dual_column0>.2d, #60
    ushr v<packed_low1>.2d, v<dual_column0>.2d, #4
    umov x<slot0_low0>, v<packed_low0>.d[0]
    umov x<slot1_low0>, v<packed_low0>.d[1]
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull2 v<dual_column1>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v<packed_low1>.2d, v<dual_column1>.2d, #26
    umull v<dual_column0>.2d, v<paired_left2>.2s, v24.2s
    umlal2 v<dual_column0>.2d, v<paired_left1>.4s, v24.4s
    umlal v<dual_column0>.2d, v<paired_left1>.2s, v25.2s
    umlal2 v<dual_column0>.2d, v<paired_left0>.4s, v25.4s
    umlal v<dual_column0>.2d, v<paired_left0>.2s, v26.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v<packed_low1>.2d, v<dual_column0>.2d, #56
    ushr v<packed_low0>.2d, v<dual_column0>.2d, #8
    umov x<slot0_low1>, v<packed_low1>.d[0]
    umov x<slot1_low1>, v<packed_low1>.d[1]
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull2 v<dual_column1>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v<packed_low0>.2d, v<dual_column1>.2d, #22
    umull v<dual_column0>.2d, v<paired_left3>.2s, v24.2s
    umlal2 v<dual_column0>.2d, v<paired_left2>.4s, v24.4s
    umlal v<dual_column0>.2d, v<paired_left2>.2s, v25.2s
    umlal2 v<dual_column0>.2d, v<paired_left1>.4s, v25.4s
    umlal v<dual_column0>.2d, v<paired_left1>.2s, v26.2s
    umlal2 v<dual_column0>.2d, v<paired_left0>.4s, v26.4s
    umlal v<dual_column0>.2d, v<paired_left0>.2s, v27.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v<packed_low0>.2d, v<dual_column0>.2d, #52
    ushr v<packed_low1>.2d, v<dual_column0>.2d, #12
    umov x<slot0_low2>, v<packed_low0>.d[0]
    umov x<slot1_low2>, v<packed_low0>.d[1]
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull2 v<dual_column1>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v<packed_low1>.2d, v<dual_column1>.2d, #18
    umull v<dual_column0>.2d, v<paired_left4>.2s, v24.2s
    umlal2 v<dual_column0>.2d, v<paired_left3>.4s, v24.4s
    umlal v<dual_column0>.2d, v<paired_left3>.2s, v25.2s
    umlal2 v<dual_column0>.2d, v<paired_left2>.4s, v25.4s
    umlal v<dual_column0>.2d, v<paired_left2>.2s, v26.2s
    umlal2 v<dual_column0>.2d, v<paired_left1>.4s, v26.4s
    umlal v<dual_column0>.2d, v<paired_left1>.2s, v27.2s
    umlal2 v<dual_column0>.2d, v<paired_left0>.4s, v27.4s
    umlal v<dual_column0>.2d, v<paired_left0>.2s, v28.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v<packed_low1>.2d, v<dual_column0>.2d, #48
    ushr v<packed_low0>.2d, v<dual_column0>.2d, #16
    umov x<slot0_low3>, v<packed_low1>.d[0]
    umov x<slot1_low3>, v<packed_low1>.d[1]
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull2 v<dual_column1>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v<packed_low0>.2d, v<dual_column1>.2d, #14
    umull v<dual_column0>.2d, v<paired_left5>.2s, v24.2s
    umlal2 v<dual_column0>.2d, v<paired_left4>.4s, v24.4s
    umlal v<dual_column0>.2d, v<paired_left4>.2s, v25.2s
    umlal2 v<dual_column0>.2d, v<paired_left3>.4s, v25.4s
    umlal v<dual_column0>.2d, v<paired_left3>.2s, v26.2s
    umlal2 v<dual_column0>.2d, v<paired_left2>.4s, v26.4s
    umlal v<dual_column0>.2d, v<paired_left2>.2s, v27.2s
    umlal2 v<dual_column0>.2d, v<paired_left1>.4s, v27.4s
    umlal v<dual_column0>.2d, v<paired_left1>.2s, v28.2s
    umlal2 v<dual_column0>.2d, v<paired_left0>.4s, v28.4s
    umlal v<dual_column0>.2d, v<paired_left0>.2s, v29.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v<packed_low0>.2d, v<dual_column0>.2d, #44
    ushr v<packed_low1>.2d, v<dual_column0>.2d, #20
    umov x<slot0_low4>, v<packed_low0>.d[0]
    umov x<slot1_low4>, v<packed_low0>.d[1]
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull2 v<dual_column1>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v<packed_low1>.2d, v<dual_column1>.2d, #10
    umull v<dual_column0>.2d, v<paired_left6>.2s, v24.2s
    umlal2 v<dual_column0>.2d, v<paired_left5>.4s, v24.4s
    umlal v<dual_column0>.2d, v<paired_left5>.2s, v25.2s
    umlal2 v<dual_column0>.2d, v<paired_left4>.4s, v25.4s
    umlal v<dual_column0>.2d, v<paired_left4>.2s, v26.2s
    umlal2 v<dual_column0>.2d, v<paired_left3>.4s, v26.4s
    umlal v<dual_column0>.2d, v<paired_left3>.2s, v27.2s
    umlal2 v<dual_column0>.2d, v<paired_left2>.4s, v27.4s
    umlal v<dual_column0>.2d, v<paired_left2>.2s, v28.2s
    umlal2 v<dual_column0>.2d, v<paired_left1>.4s, v28.4s
    umlal v<dual_column0>.2d, v<paired_left1>.2s, v29.2s
    umlal2 v<dual_column0>.2d, v<paired_left0>.4s, v29.4s
    umlal v<dual_column0>.2d, v<paired_left0>.2s, v30.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v<packed_low1>.2d, v<dual_column0>.2d, #40
    ushr v<packed_low0>.2d, v<dual_column0>.2d, #24
    umov x<slot0_low5>, v<packed_low1>.d[0]
    umov x<slot1_low5>, v<packed_low1>.d[1]
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull2 v<dual_column1>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v<packed_low0>.2d, v<dual_column1>.2d, #6
    umull v<dual_column0>.2d, v<paired_left7>.2s, v24.2s
    umlal2 v<dual_column0>.2d, v<paired_left6>.4s, v24.4s
    umlal v<dual_column0>.2d, v<paired_left6>.2s, v25.2s
    umlal2 v<dual_column0>.2d, v<paired_left5>.4s, v25.4s
    umlal v<dual_column0>.2d, v<paired_left5>.2s, v26.2s
    umlal2 v<dual_column0>.2d, v<paired_left4>.4s, v26.4s
    umlal v<dual_column0>.2d, v<paired_left4>.2s, v27.2s
    umlal2 v<dual_column0>.2d, v<paired_left3>.4s, v27.4s
    umlal v<dual_column0>.2d, v<paired_left3>.2s, v28.2s
    umlal2 v<dual_column0>.2d, v<paired_left2>.4s, v28.4s
    umlal v<dual_column0>.2d, v<paired_left2>.2s, v29.2s
    umlal2 v<dual_column0>.2d, v<paired_left1>.4s, v29.4s
    umlal v<dual_column0>.2d, v<paired_left1>.2s, v30.2s
    umlal2 v<dual_column0>.2d, v<paired_left0>.4s, v30.4s
    umlal v<dual_column0>.2d, v<paired_left0>.2s, v31.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v<packed_low0>.2d, v<dual_column0>.2d, #36
    ushr v<packed_low1>.2d, v<dual_column0>.2d, #28
    umov x<slot0_low6>, v<packed_low0>.d[0]
    umov x<slot1_low6>, v<packed_low0>.d[1]
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull2 v<dual_column1>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v<packed_low1>.2d, v<dual_column1>.2d, #2
    umull v<dual_column0>.2d, v<paired_left8>.2s, v24.2s
    umlal2 v<dual_column0>.2d, v<paired_left7>.4s, v24.4s
    umlal v<dual_column0>.2d, v<paired_left7>.2s, v25.2s
    umlal2 v<dual_column0>.2d, v<paired_left6>.4s, v25.4s
    umlal v<dual_column0>.2d, v<paired_left6>.2s, v26.2s
    umlal2 v<dual_column0>.2d, v<paired_left5>.4s, v26.4s
    umlal v<dual_column0>.2d, v<paired_left5>.2s, v27.2s
    umlal2 v<dual_column0>.2d, v<paired_left4>.4s, v27.4s
    umlal v<dual_column0>.2d, v<paired_left4>.2s, v28.2s
    umlal2 v<dual_column0>.2d, v<paired_left3>.4s, v28.4s
    umlal v<dual_column0>.2d, v<paired_left3>.2s, v29.2s
    umlal2 v<dual_column0>.2d, v<paired_left2>.4s, v29.4s
    umlal v<dual_column0>.2d, v<paired_left2>.2s, v30.2s
    umlal2 v<dual_column0>.2d, v<paired_left1>.4s, v30.4s
    umlal v<dual_column0>.2d, v<paired_left1>.2s, v31.2s
    umlal2 v<dual_column0>.2d, v<paired_left0>.4s, v31.4s
    umlal v<dual_column0>.2d, v<paired_left0>.2s, v<paired_right_top>.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v<packed_low1>.2d, v<dual_column0>.2d, #32
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull v<dual_column1>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left0>.4s, v<rotated>.4s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v<packed_low1>.2d, v<dual_column1>.2d, #62
    ushr v24.2d, v<dual_column1>.2d, #2
    umov x<slot0_low7>, v<packed_low1>.d[0]
    umov x<slot1_low7>, v<packed_low1>.d[1]
    umull v<dual_column0>.2d, v<paired_left8>.2s, v25.2s
    umlal2 v<dual_column0>.2d, v<paired_left7>.4s, v25.4s
    umlal v<dual_column0>.2d, v<paired_left7>.2s, v26.2s
    umlal2 v<dual_column0>.2d, v<paired_left6>.4s, v26.4s
    umlal v<dual_column0>.2d, v<paired_left6>.2s, v27.2s
    umlal2 v<dual_column0>.2d, v<paired_left5>.4s, v27.4s
    umlal v<dual_column0>.2d, v<paired_left5>.2s, v28.2s
    umlal2 v<dual_column0>.2d, v<paired_left4>.4s, v28.4s
    umlal v<dual_column0>.2d, v<paired_left4>.2s, v29.2s
    umlal2 v<dual_column0>.2d, v<paired_left3>.4s, v29.4s
    umlal v<dual_column0>.2d, v<paired_left3>.2s, v30.2s
    umlal2 v<dual_column0>.2d, v<paired_left2>.4s, v30.4s
    umlal v<dual_column0>.2d, v<paired_left2>.2s, v31.2s
    umlal2 v<dual_column0>.2d, v<paired_left1>.4s, v31.4s
    umlal v<dual_column0>.2d, v<paired_left1>.2s, v<paired_right_top>.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v24.2d, v<dual_column0>.2d, #28
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umull v<dual_column1>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left1>.4s, v<rotated>.4s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v24.2d, v<dual_column1>.2d, #58
    ushr v25.2d, v<dual_column1>.2d, #6
    umull v<dual_column0>.2d, v<paired_left8>.2s, v26.2s
    umlal2 v<dual_column0>.2d, v<paired_left7>.4s, v26.4s
    umlal v<dual_column0>.2d, v<paired_left7>.2s, v27.2s
    umlal2 v<dual_column0>.2d, v<paired_left6>.4s, v27.4s
    umlal v<dual_column0>.2d, v<paired_left6>.2s, v28.2s
    umlal2 v<dual_column0>.2d, v<paired_left5>.4s, v28.4s
    umlal v<dual_column0>.2d, v<paired_left5>.2s, v29.2s
    umlal2 v<dual_column0>.2d, v<paired_left4>.4s, v29.4s
    umlal v<dual_column0>.2d, v<paired_left4>.2s, v30.2s
    umlal2 v<dual_column0>.2d, v<paired_left3>.4s, v30.4s
    umlal v<dual_column0>.2d, v<paired_left3>.2s, v31.2s
    umlal2 v<dual_column0>.2d, v<paired_left2>.4s, v31.4s
    umlal v<dual_column0>.2d, v<paired_left2>.2s, v<paired_right_top>.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v25.2d, v<dual_column0>.2d, #24
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umull v<dual_column1>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left2>.4s, v<rotated>.4s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v25.2d, v<dual_column1>.2d, #54
    ushr v26.2d, v<dual_column1>.2d, #10
    umull v<dual_column0>.2d, v<paired_left8>.2s, v27.2s
    umlal2 v<dual_column0>.2d, v<paired_left7>.4s, v27.4s
    umlal v<dual_column0>.2d, v<paired_left7>.2s, v28.2s
    umlal2 v<dual_column0>.2d, v<paired_left6>.4s, v28.4s
    umlal v<dual_column0>.2d, v<paired_left6>.2s, v29.2s
    umlal2 v<dual_column0>.2d, v<paired_left5>.4s, v29.4s
    umlal v<dual_column0>.2d, v<paired_left5>.2s, v30.2s
    umlal2 v<dual_column0>.2d, v<paired_left4>.4s, v30.4s
    umlal v<dual_column0>.2d, v<paired_left4>.2s, v31.2s
    umlal2 v<dual_column0>.2d, v<paired_left3>.4s, v31.4s
    umlal v<dual_column0>.2d, v<paired_left3>.2s, v<paired_right_top>.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v26.2d, v<dual_column0>.2d, #20
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umull v<dual_column1>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left3>.4s, v<rotated>.4s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v26.2d, v<dual_column1>.2d, #50
    ushr v27.2d, v<dual_column1>.2d, #14
    umull v<dual_column0>.2d, v<paired_left8>.2s, v28.2s
    umlal2 v<dual_column0>.2d, v<paired_left7>.4s, v28.4s
    umlal v<dual_column0>.2d, v<paired_left7>.2s, v29.2s
    umlal2 v<dual_column0>.2d, v<paired_left6>.4s, v29.4s
    umlal v<dual_column0>.2d, v<paired_left6>.2s, v30.2s
    umlal2 v<dual_column0>.2d, v<paired_left5>.4s, v30.4s
    umlal v<dual_column0>.2d, v<paired_left5>.2s, v31.2s
    umlal2 v<dual_column0>.2d, v<paired_left4>.4s, v31.4s
    umlal v<dual_column0>.2d, v<paired_left4>.2s, v<paired_right_top>.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v27.2d, v<dual_column0>.2d, #16
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    umull v<dual_column1>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left4>.4s, v<rotated>.4s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v27.2d, v<dual_column1>.2d, #46
    ushr v28.2d, v<dual_column1>.2d, #18
    umull v<dual_column0>.2d, v<paired_left8>.2s, v29.2s
    umlal2 v<dual_column0>.2d, v<paired_left7>.4s, v29.4s
    umlal v<dual_column0>.2d, v<paired_left7>.2s, v30.2s
    umlal2 v<dual_column0>.2d, v<paired_left6>.4s, v30.4s
    umlal v<dual_column0>.2d, v<paired_left6>.2s, v31.2s
    umlal2 v<dual_column0>.2d, v<paired_left5>.4s, v31.4s
    umlal v<dual_column0>.2d, v<paired_left5>.2s, v<paired_right_top>.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v28.2d, v<dual_column0>.2d, #12
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umull v<dual_column1>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left5>.4s, v<rotated>.4s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v28.2d, v<dual_column1>.2d, #42
    ushr v29.2d, v<dual_column1>.2d, #22
    umull v<dual_column0>.2d, v<paired_left8>.2s, v30.2s
    umlal2 v<dual_column0>.2d, v<paired_left7>.4s, v30.4s
    umlal v<dual_column0>.2d, v<paired_left7>.2s, v31.2s
    umlal2 v<dual_column0>.2d, v<paired_left6>.4s, v31.4s
    umlal v<dual_column0>.2d, v<paired_left6>.2s, v<paired_right_top>.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v29.2d, v<dual_column0>.2d, #8
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umull v<dual_column1>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left6>.4s, v<rotated>.4s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v29.2d, v<dual_column1>.2d, #38
    ushr v30.2d, v<dual_column1>.2d, #26
    umull v<dual_column0>.2d, v<paired_left8>.2s, v31.2s
    umlal2 v<dual_column0>.2d, v<paired_left7>.4s, v31.4s
    umlal v<dual_column0>.2d, v<paired_left7>.2s, v<paired_right_top>.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v30.2d, v<dual_column0>.2d, #4
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umull v<dual_column1>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left7>.4s, v<rotated>.4s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v30.2d, v<dual_column1>.2d, #34
    umull v<dual_column0>.2d, v<paired_left8>.2s, v<paired_right_top>.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    orr v31.16b, v<dual_column0>.16b, v<dual_column0>.16b
    fmov d<second_low0>, x<slot1_low0>
    ins v<second_low0>.d[1], x<slot1_low1>
    fmov d<second_low1>, x<slot1_low2>
    ins v<second_low1>.d[1], x<slot1_low3>
    fmov d<second_low2>, x<slot1_low4>
    ins v<second_low2>.d[1], x<slot1_low5>
    fmov d<second_low3>, x<slot1_low6>
    ins v<second_low3>.d[1], x<slot1_low7>
    umov x<raw_high0>, v24.d[0]
    extr x<slot_high0>, x<raw_high0>, x<slot0_low7>, #52
    umov x<raw_high1>, v25.d[0]
    extr x<slot_high1>, x<raw_high1>, x<raw_high0>, #52
    umov x<raw_high0>, v26.d[0]
    extr x<slot_high2>, x<raw_high0>, x<raw_high1>, #52
    umov x<raw_high1>, v27.d[0]
    extr x<slot_high3>, x<raw_high1>, x<raw_high0>, #52
    umov x<raw_high0>, v28.d[0]
    extr x<slot_high4>, x<raw_high0>, x<raw_high1>, #52
    umov x<raw_high1>, v29.d[0]
    extr x<slot_high5>, x<raw_high1>, x<raw_high0>, #52
    umov x<raw_high0>, v30.d[0]
    extr x<slot_high6>, x<raw_high0>, x<raw_high1>, #52
    umov x<raw_high1>, v31.d[0]
    extr x<slot_high7>, x<raw_high1>, x<raw_high0>, #52
    umov x<cached0>, v20.d[0]
    adds x<slot_high0>, x<cached0>, x<slot_high0>
    umov x<cached0>, v20.d[1]
    adcs x<slot_high1>, x<cached0>, x<slot_high1>
    umov x<cached0>, v21.d[0]
    adcs x<slot_high2>, x<cached0>, x<slot_high2>
    umov x<cached0>, v21.d[1]
    adcs x<slot_high3>, x<cached0>, x<slot_high3>
    umov x<cached0>, v22.d[0]
    adcs x<slot_high4>, x<cached0>, x<slot_high4>
    umov x<cached0>, v22.d[1]
    adcs x<slot_high5>, x<cached0>, x<slot_high5>
    umov x<cached0>, v23.d[0]
    adcs x<slot_high6>, x<cached0>, x<slot_high6>
    umov x<cached0>, v23.d[1]
    adc x<slot_high7>, x<cached0>, x<slot_high7>
    movz x<reciprocal>, #0xb426
    movk x<reciprocal>, #0xd097, lsl #16
    movk x<reciprocal>, #0x425e, lsl #32
    movk x<reciprocal>, #0x97b, lsl #48
    movz x<inverse>, #0xda13
    movk x<inverse>, #0x684b, lsl #16
    movk x<inverse>, #0xa12f, lsl #32
    movk x<inverse>, #0x84bd, lsl #48
    mov x<suffix_bias>, #0x3600000000000000
    and x<folded>, x<slot_high7>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<slot_high7>, lsr #54
    mov x<suffix>, x<folded>
    add x<biased>, x<suffix>, x<suffix_bias>
    umulh x<floor>, x<biased>, x<reciprocal>
    sub x<diff>, x<slot_high7>, x<biased>
    madd x<native_quotient7>, x<diff>, x<inverse>, x<floor>
    and x<folded>, x<slot_high6>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<slot_high6>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased>, x<suffix>, x<suffix_bias>
    umulh x<floor>, x<biased>, x<reciprocal>
    sub x<diff>, x<slot_high6>, x<biased>
    madd x<native_quotient6>, x<diff>, x<inverse>, x<floor>
    and x<folded>, x<slot_high5>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<slot_high5>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased>, x<suffix>, x<suffix_bias>
    umulh x<floor>, x<biased>, x<reciprocal>
    sub x<diff>, x<slot_high5>, x<biased>
    madd x<native_quotient5>, x<diff>, x<inverse>, x<floor>
    and x<folded>, x<slot_high4>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<slot_high4>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased>, x<suffix>, x<suffix_bias>
    umulh x<floor>, x<biased>, x<reciprocal>
    sub x<diff>, x<slot_high4>, x<biased>
    madd x<native_quotient4>, x<diff>, x<inverse>, x<floor>
    and x<folded>, x<slot_high3>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<slot_high3>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased>, x<suffix>, x<suffix_bias>
    umulh x<floor>, x<biased>, x<reciprocal>
    sub x<diff>, x<slot_high3>, x<biased>
    madd x<native_quotient3>, x<diff>, x<inverse>, x<floor>
    and x<folded>, x<slot_high2>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<slot_high2>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased>, x<suffix>, x<suffix_bias>
    umulh x<floor>, x<biased>, x<reciprocal>
    sub x<diff>, x<slot_high2>, x<biased>
    madd x<native_quotient2>, x<diff>, x<inverse>, x<floor>
    and x<folded>, x<slot_high1>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<slot_high1>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased>, x<suffix>, x<suffix_bias>
    umulh x<floor>, x<biased>, x<reciprocal>
    sub x<diff>, x<slot_high1>, x<biased>
    madd x<native_quotient1>, x<diff>, x<inverse>, x<floor>
    and x<folded>, x<slot_high0>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<slot_high0>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased>, x<suffix>, x<suffix_bias>
    umulh x<floor>, x<biased>, x<reciprocal>
    sub x<diff>, x<slot_high0>, x<biased>
    madd x<native_quotient0>, x<diff>, x<inverse>, x<floor>
    mov x<divisor>, #27
    msub x<remainder>, x<floor>, x<divisor>, x<biased>
    and x<slot0_low7>, x<slot0_low7>, #0xfffffffffffff
    orr x<slot0_low7>, x<slot0_low7>, x<remainder>, lsl #52
    adds x<slot0_low0>, x<slot0_low0>, x<native_quotient0>
    adcs x<slot0_low1>, x<slot0_low1>, x<native_quotient1>
    adcs x<slot0_low2>, x<slot0_low2>, x<native_quotient2>
    adcs x<slot0_low3>, x<slot0_low3>, x<native_quotient3>
    adcs x<slot0_low4>, x<slot0_low4>, x<native_quotient4>
    adcs x<slot0_low5>, x<slot0_low5>, x<native_quotient5>
    adcs x<slot0_low6>, x<slot0_low6>, x<native_quotient6>
    adc x<slot0_low7>, x<slot0_low7>, x<native_quotient7>
    lsr x<units>, x<slot0_low7>, #52
    add x<nine>, x<units>, x<units>, lsl #3
    add x<nineteen>, x<units>, x<nine>, lsl #1
    lsr x<count>, x<nineteen>, #9
    mov x<modulus_top>, #0x1b0000000000000
    msub x<slot0_low7>, x<count>, x<modulus_top>, x<slot0_low7>
    add x<count>, x<count>, #1
    adds x<slot0_low0>, x<slot0_low0>, x<count>
    adcs x<slot0_low1>, x<slot0_low1>, xzr
    adcs x<slot0_low2>, x<slot0_low2>, xzr
    adcs x<slot0_low3>, x<slot0_low3>, xzr
    adcs x<slot0_low4>, x<slot0_low4>, xzr
    adcs x<slot0_low5>, x<slot0_low5>, xzr
    adcs x<slot0_low6>, x<slot0_low6>, xzr
    adc x<slot0_low7>, x<slot0_low7>, xzr
    cmp x<slot0_low7>, x<modulus_top>
    csel x<correction>, x<modulus_top>, xzr, cs
    sbcs x<slot0_low0>, x<slot0_low0>, xzr
    sbcs x<slot0_low1>, x<slot0_low1>, xzr
    sbcs x<slot0_low2>, x<slot0_low2>, xzr
    sbcs x<slot0_low3>, x<slot0_low3>, xzr
    sbcs x<slot0_low4>, x<slot0_low4>, xzr
    sbcs x<slot0_low5>, x<slot0_low5>, xzr
    sbcs x<slot0_low6>, x<slot0_low6>, xzr
    sbc x<slot0_low7>, x<slot0_low7>, xzr
    sub x<slot0_low7>, x<slot0_low7>, x<correction>
    fmov d<real0_0>, x<slot0_low0>
    ins v<real0_0>.d[1], x<slot0_low1>
    fmov d<real0_1>, x<slot0_low2>
    ins v<real0_1>.d[1], x<slot0_low3>
    fmov d<real0_2>, x<slot0_low4>
    ins v<real0_2>.d[1], x<slot0_low5>
    fmov d<real0_3>, x<slot0_low6>
    ins v<real0_3>.d[1], x<slot0_low7>
    umov x<slot1_low0>, v<second_low0>.d[0]
    umov x<slot1_low1>, v<second_low0>.d[1]
    umov x<slot1_low2>, v<second_low1>.d[0]
    umov x<slot1_low3>, v<second_low1>.d[1]
    umov x<slot1_low4>, v<second_low2>.d[0]
    umov x<slot1_low5>, v<second_low2>.d[1]
    umov x<slot1_low6>, v<second_low3>.d[0]
    umov x<slot1_low7>, v<second_low3>.d[1]
    umov x<raw_high0>, v24.d[1]
    extr x<slot_high0>, x<raw_high0>, x<slot1_low7>, #52
    umov x<raw_high1>, v25.d[1]
    extr x<slot_high1>, x<raw_high1>, x<raw_high0>, #52
    umov x<raw_high0>, v26.d[1]
    extr x<slot_high2>, x<raw_high0>, x<raw_high1>, #52
    umov x<raw_high1>, v27.d[1]
    extr x<slot_high3>, x<raw_high1>, x<raw_high0>, #52
    umov x<raw_high0>, v28.d[1]
    extr x<slot_high4>, x<raw_high0>, x<raw_high1>, #52
    umov x<raw_high1>, v29.d[1]
    extr x<slot_high5>, x<raw_high1>, x<raw_high0>, #52
    umov x<raw_high0>, v30.d[1]
    extr x<slot_high6>, x<raw_high0>, x<raw_high1>, #52
    umov x<raw_high1>, v31.d[1]
    extr x<slot_high7>, x<raw_high1>, x<raw_high0>, #52
    umov x<cached0>, v16.d[0]
    adds x<slot_high0>, x<cached0>, x<slot_high0>
    umov x<cached0>, v16.d[1]
    adcs x<slot_high1>, x<cached0>, x<slot_high1>
    umov x<cached0>, v17.d[0]
    adcs x<slot_high2>, x<cached0>, x<slot_high2>
    umov x<cached0>, v17.d[1]
    adcs x<slot_high3>, x<cached0>, x<slot_high3>
    umov x<cached0>, v18.d[0]
    adcs x<slot_high4>, x<cached0>, x<slot_high4>
    umov x<cached0>, v18.d[1]
    adcs x<slot_high5>, x<cached0>, x<slot_high5>
    umov x<cached0>, v19.d[0]
    adcs x<slot_high6>, x<cached0>, x<slot_high6>
    umov x<cached0>, v19.d[1]
    adc x<slot_high7>, x<cached0>, x<slot_high7>
    movz x<reciprocal>, #0xb426
    movk x<reciprocal>, #0xd097, lsl #16
    movk x<reciprocal>, #0x425e, lsl #32
    movk x<reciprocal>, #0x97b, lsl #48
    movz x<inverse>, #0xda13
    movk x<inverse>, #0x684b, lsl #16
    movk x<inverse>, #0xa12f, lsl #32
    movk x<inverse>, #0x84bd, lsl #48
    mov x<suffix_bias>, #0x3600000000000000
    and x<folded>, x<slot_high7>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<slot_high7>, lsr #54
    mov x<suffix>, x<folded>
    add x<biased>, x<suffix>, x<suffix_bias>
    umulh x<floor>, x<biased>, x<reciprocal>
    sub x<diff>, x<slot_high7>, x<biased>
    madd x<native_quotient7>, x<diff>, x<inverse>, x<floor>
    and x<folded>, x<slot_high6>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<slot_high6>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased>, x<suffix>, x<suffix_bias>
    umulh x<floor>, x<biased>, x<reciprocal>
    sub x<diff>, x<slot_high6>, x<biased>
    madd x<native_quotient6>, x<diff>, x<inverse>, x<floor>
    and x<folded>, x<slot_high5>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<slot_high5>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased>, x<suffix>, x<suffix_bias>
    umulh x<floor>, x<biased>, x<reciprocal>
    sub x<diff>, x<slot_high5>, x<biased>
    madd x<native_quotient5>, x<diff>, x<inverse>, x<floor>
    and x<folded>, x<slot_high4>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<slot_high4>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased>, x<suffix>, x<suffix_bias>
    umulh x<floor>, x<biased>, x<reciprocal>
    sub x<diff>, x<slot_high4>, x<biased>
    madd x<native_quotient4>, x<diff>, x<inverse>, x<floor>
    and x<folded>, x<slot_high3>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<slot_high3>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased>, x<suffix>, x<suffix_bias>
    umulh x<floor>, x<biased>, x<reciprocal>
    sub x<diff>, x<slot_high3>, x<biased>
    madd x<native_quotient3>, x<diff>, x<inverse>, x<floor>
    and x<folded>, x<slot_high2>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<slot_high2>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased>, x<suffix>, x<suffix_bias>
    umulh x<floor>, x<biased>, x<reciprocal>
    sub x<diff>, x<slot_high2>, x<biased>
    madd x<native_quotient2>, x<diff>, x<inverse>, x<floor>
    and x<folded>, x<slot_high1>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<slot_high1>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased>, x<suffix>, x<suffix_bias>
    umulh x<floor>, x<biased>, x<reciprocal>
    sub x<diff>, x<slot_high1>, x<biased>
    madd x<native_quotient1>, x<diff>, x<inverse>, x<floor>
    and x<folded>, x<slot_high0>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<slot_high0>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased>, x<suffix>, x<suffix_bias>
    umulh x<floor>, x<biased>, x<reciprocal>
    sub x<diff>, x<slot_high0>, x<biased>
    madd x<native_quotient0>, x<diff>, x<inverse>, x<floor>
    mov x<divisor>, #27
    msub x<remainder>, x<floor>, x<divisor>, x<biased>
    and x<slot1_low7>, x<slot1_low7>, #0xfffffffffffff
    orr x<slot1_low7>, x<slot1_low7>, x<remainder>, lsl #52
    adds x<slot1_low0>, x<slot1_low0>, x<native_quotient0>
    adcs x<slot1_low1>, x<slot1_low1>, x<native_quotient1>
    adcs x<slot1_low2>, x<slot1_low2>, x<native_quotient2>
    adcs x<slot1_low3>, x<slot1_low3>, x<native_quotient3>
    adcs x<slot1_low4>, x<slot1_low4>, x<native_quotient4>
    adcs x<slot1_low5>, x<slot1_low5>, x<native_quotient5>
    adcs x<slot1_low6>, x<slot1_low6>, x<native_quotient6>
    adc x<slot1_low7>, x<slot1_low7>, x<native_quotient7>
    lsr x<units>, x<slot1_low7>, #52
    add x<nine>, x<units>, x<units>, lsl #3
    add x<nineteen>, x<units>, x<nine>, lsl #1
    lsr x<count>, x<nineteen>, #9
    mov x<modulus_top>, #0x1b0000000000000
    msub x<slot1_low7>, x<count>, x<modulus_top>, x<slot1_low7>
    add x<count>, x<count>, #1
    adds x<slot1_low0>, x<slot1_low0>, x<count>
    adcs x<slot1_low1>, x<slot1_low1>, xzr
    adcs x<slot1_low2>, x<slot1_low2>, xzr
    adcs x<slot1_low3>, x<slot1_low3>, xzr
    adcs x<slot1_low4>, x<slot1_low4>, xzr
    adcs x<slot1_low5>, x<slot1_low5>, xzr
    adcs x<slot1_low6>, x<slot1_low6>, xzr
    adc x<slot1_low7>, x<slot1_low7>, xzr
    cmp x<slot1_low7>, x<modulus_top>
    csel x<correction>, x<modulus_top>, xzr, cs
    sbcs x<slot1_low0>, x<slot1_low0>, xzr
    sbcs x<slot1_low1>, x<slot1_low1>, xzr
    sbcs x<slot1_low2>, x<slot1_low2>, xzr
    sbcs x<slot1_low3>, x<slot1_low3>, xzr
    sbcs x<slot1_low4>, x<slot1_low4>, xzr
    sbcs x<slot1_low5>, x<slot1_low5>, xzr
    sbcs x<slot1_low6>, x<slot1_low6>, xzr
    sbc x<slot1_low7>, x<slot1_low7>, xzr
    sub x<slot1_low7>, x<slot1_low7>, x<correction>
    fmov d28, x<slot1_low0>
    ins v28.d[1], x<slot1_low1>
    fmov d29, x<slot1_low2>
    ins v29.d[1], x<slot1_low3>
    fmov d30, x<slot1_low4>
    ins v30.d[1], x<slot1_low5>
    fmov d31, x<slot1_low6>
    ins v31.d[1], x<slot1_low7>
    orr v24.16b, v<real0_0>.16b, v<real0_0>.16b
    orr v25.16b, v<real0_1>.16b, v<real0_1>.16b
    orr v26.16b, v<real0_2>.16b, v<real0_2>.16b
    orr v27.16b, v<real0_3>.16b, v<real0_3>.16b
slothy_zone1_end:

slothy_zone2_begin:
    ldp x<operand_real0>, x<operand_real1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<operand_real2>, x<operand_real3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<operand_real4>, x<operand_real5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<operand_real6>, x<operand_real7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<operand_imag0>, x<operand_imag1>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<operand_imag2>, x<operand_imag3>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<operand_imag4>, x<operand_imag5>, [x1, #96] // @slothy:reads=[field_buffers]
    ldp x<operand_imag6>, x<operand_imag7>, [x1, #112] // @slothy:reads=[field_buffers]
    adds x<combination0>, x<operand_real0>, x<operand_imag0>
    adcs x<combination1>, x<operand_real1>, x<operand_imag1>
    adcs x<combination2>, x<operand_real2>, x<operand_imag2>
    adcs x<combination3>, x<operand_real3>, x<operand_imag3>
    adcs x<combination4>, x<operand_real4>, x<operand_imag4>
    adcs x<combination5>, x<operand_real5>, x<operand_imag5>
    adcs x<combination6>, x<operand_real6>, x<operand_imag6>
    adc x<combination7>, x<operand_real7>, x<operand_imag7>
    fmov d<first_input0>, x<combination0>
    ins v<first_input0>.d[1], x<combination1>
    fmov d<first_input1>, x<combination2>
    ins v<first_input1>.d[1], x<combination3>
    fmov d<first_input2>, x<combination4>
    ins v<first_input2>.d[1], x<combination5>
    fmov d<first_input3>, x<combination6>
    ins v<first_input3>.d[1], x<combination7>
    ldp x<operand_real0>, x<operand_real1>, [x1, #128] // @slothy:reads=[field_buffers]
    ldp x<operand_real2>, x<operand_real3>, [x1, #144] // @slothy:reads=[field_buffers]
    ldp x<operand_real4>, x<operand_real5>, [x1, #160] // @slothy:reads=[field_buffers]
    ldp x<operand_real6>, x<operand_real7>, [x1, #176] // @slothy:reads=[field_buffers]
    ldp x<operand_imag0>, x<operand_imag1>, [x1, #192] // @slothy:reads=[field_buffers]
    ldp x<operand_imag2>, x<operand_imag3>, [x1, #208] // @slothy:reads=[field_buffers]
    ldp x<operand_imag4>, x<operand_imag5>, [x1, #224] // @slothy:reads=[field_buffers]
    ldp x<operand_imag6>, x<operand_imag7>, [x1, #240] // @slothy:reads=[field_buffers]
    adds x<combination0>, x<operand_real0>, x<operand_imag0>
    adcs x<combination1>, x<operand_real1>, x<operand_imag1>
    adcs x<combination2>, x<operand_real2>, x<operand_imag2>
    adcs x<combination3>, x<operand_real3>, x<operand_imag3>
    adcs x<combination4>, x<operand_real4>, x<operand_imag4>
    adcs x<combination5>, x<operand_real5>, x<operand_imag5>
    adcs x<combination6>, x<operand_real6>, x<operand_imag6>
    adc x<combination7>, x<operand_real7>, x<operand_imag7>
    umov x<first_left0>, v<first_input0>.d[0]
    umov x<first_left1>, v<first_input0>.d[1]
    umov x<first_left2>, v<first_input1>.d[0]
    umov x<first_left3>, v<first_input1>.d[1]
    umov x<first_left4>, v<first_input2>.d[0]
    umov x<first_left5>, v<first_input2>.d[1]
    umov x<first_left6>, v<first_input3>.d[0]
    umov x<first_left7>, v<first_input3>.d[1]
    ubfx x<first_digit>, x<first_left0>, #0, #30
    ubfx x<second_digit>, x<combination0>, #0, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d<paired_left0>, x<digit_pair>
    ubfx x<first_digit>, x<first_left0>, #30, #30
    ubfx x<second_digit>, x<combination0>, #30, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v<paired_left0>.d[1], x<digit_pair>
    extr x<first_digit>, x<first_left1>, x<first_left0>, #60
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<combination1>, x<combination0>, #60
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d<paired_left1>, x<digit_pair>
    ubfx x<first_digit>, x<first_left1>, #26, #30
    ubfx x<second_digit>, x<combination1>, #26, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v<paired_left1>.d[1], x<digit_pair>
    extr x<first_digit>, x<first_left2>, x<first_left1>, #56
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<combination2>, x<combination1>, #56
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d<paired_left2>, x<digit_pair>
    ubfx x<first_digit>, x<first_left2>, #22, #30
    ubfx x<second_digit>, x<combination2>, #22, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v<paired_left2>.d[1], x<digit_pair>
    extr x<first_digit>, x<first_left3>, x<first_left2>, #52
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<combination3>, x<combination2>, #52
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d<paired_left3>, x<digit_pair>
    ubfx x<first_digit>, x<first_left3>, #18, #30
    ubfx x<second_digit>, x<combination3>, #18, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v<paired_left3>.d[1], x<digit_pair>
    extr x<first_digit>, x<first_left4>, x<first_left3>, #48
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<combination4>, x<combination3>, #48
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d<paired_left4>, x<digit_pair>
    ubfx x<first_digit>, x<first_left4>, #14, #30
    ubfx x<second_digit>, x<combination4>, #14, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v<paired_left4>.d[1], x<digit_pair>
    extr x<first_digit>, x<first_left5>, x<first_left4>, #44
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<combination5>, x<combination4>, #44
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d<paired_left5>, x<digit_pair>
    ubfx x<first_digit>, x<first_left5>, #10, #30
    ubfx x<second_digit>, x<combination5>, #10, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v<paired_left5>.d[1], x<digit_pair>
    extr x<first_digit>, x<first_left6>, x<first_left5>, #40
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<combination6>, x<combination5>, #40
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d<paired_left6>, x<digit_pair>
    ubfx x<first_digit>, x<first_left6>, #6, #30
    ubfx x<second_digit>, x<combination6>, #6, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v<paired_left6>.d[1], x<digit_pair>
    extr x<first_digit>, x<first_left7>, x<first_left6>, #36
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<combination7>, x<combination6>, #36
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d<paired_left7>, x<digit_pair>
    ubfx x<first_digit>, x<first_left7>, #2, #30
    ubfx x<second_digit>, x<combination7>, #2, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v<paired_left7>.d[1], x<digit_pair>
    ubfx x<first_digit>, x<first_left7>, #32, #26
    ubfx x<second_digit>, x<combination7>, #32, #26
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    dup v<paired_left8>.2d, x<digit_pair>
    str q24, [x0, #0] // @slothy:writes=[field_buffers]
    str q25, [x0, #16] // @slothy:writes=[field_buffers]
    str q26, [x0, #32] // @slothy:writes=[field_buffers]
    str q27, [x0, #48] // @slothy:writes=[field_buffers]
    str q28, [x0, #128] // @slothy:writes=[field_buffers]
    str q29, [x0, #144] // @slothy:writes=[field_buffers]
    str q30, [x0, #160] // @slothy:writes=[field_buffers]
    str q31, [x0, #176] // @slothy:writes=[field_buffers]
    ldp x<lane_a0>, x<lane_a1>, [x2, #64] // @slothy:reads=[field_buffers]
    ldp x<lane_a2>, x<lane_a3>, [x2, #80] // @slothy:reads=[field_buffers]
    ldp x<lane_a4>, x<lane_a5>, [x2, #96] // @slothy:reads=[field_buffers]
    ldp x<lane_a6>, x<lane_a7>, [x2, #112] // @slothy:reads=[field_buffers]
    ldp x<lane_b0>, x<lane_b1>, [x2, #192] // @slothy:reads=[field_buffers]
    ldp x<lane_b2>, x<lane_b3>, [x2, #208] // @slothy:reads=[field_buffers]
    ldp x<lane_b4>, x<lane_b5>, [x2, #224] // @slothy:reads=[field_buffers]
    ldp x<lane_b6>, x<lane_b7>, [x2, #240] // @slothy:reads=[field_buffers]
    ubfx x<first_digit>, x<lane_a0>, #0, #30
    ubfx x<second_digit>, x<lane_b0>, #0, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d24, x<digit_pair>
    ubfx x<first_digit>, x<lane_a0>, #30, #30
    ubfx x<second_digit>, x<lane_b0>, #30, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v24.d[1], x<digit_pair>
    extr x<first_digit>, x<lane_a1>, x<lane_a0>, #60
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<lane_b1>, x<lane_b0>, #60
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d25, x<digit_pair>
    ubfx x<first_digit>, x<lane_a1>, #26, #30
    ubfx x<second_digit>, x<lane_b1>, #26, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v25.d[1], x<digit_pair>
    extr x<first_digit>, x<lane_a2>, x<lane_a1>, #56
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<lane_b2>, x<lane_b1>, #56
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d26, x<digit_pair>
    ubfx x<first_digit>, x<lane_a2>, #22, #30
    ubfx x<second_digit>, x<lane_b2>, #22, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v26.d[1], x<digit_pair>
    extr x<first_digit>, x<lane_a3>, x<lane_a2>, #52
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<lane_b3>, x<lane_b2>, #52
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d27, x<digit_pair>
    ubfx x<first_digit>, x<lane_a3>, #18, #30
    ubfx x<second_digit>, x<lane_b3>, #18, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v27.d[1], x<digit_pair>
    extr x<first_digit>, x<lane_a4>, x<lane_a3>, #48
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<lane_b4>, x<lane_b3>, #48
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d28, x<digit_pair>
    ubfx x<first_digit>, x<lane_a4>, #14, #30
    ubfx x<second_digit>, x<lane_b4>, #14, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v28.d[1], x<digit_pair>
    extr x<first_digit>, x<lane_a5>, x<lane_a4>, #44
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<lane_b5>, x<lane_b4>, #44
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d29, x<digit_pair>
    ubfx x<first_digit>, x<lane_a5>, #10, #30
    ubfx x<second_digit>, x<lane_b5>, #10, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v29.d[1], x<digit_pair>
    extr x<first_digit>, x<lane_a6>, x<lane_a5>, #40
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<lane_b6>, x<lane_b5>, #40
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d30, x<digit_pair>
    ubfx x<first_digit>, x<lane_a6>, #6, #30
    ubfx x<second_digit>, x<lane_b6>, #6, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v30.d[1], x<digit_pair>
    extr x<first_digit>, x<lane_a7>, x<lane_a6>, #36
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<lane_b7>, x<lane_b6>, #36
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d31, x<digit_pair>
    ubfx x<first_digit>, x<lane_a7>, #2, #30
    ubfx x<second_digit>, x<lane_b7>, #2, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v31.d[1], x<digit_pair>
    ubfx x<first_digit>, x<lane_a7>, #32, #25
    ubfx x<second_digit>, x<lane_b7>, #32, #25
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    dup v<paired_right_top>.2d, x<digit_pair>
    umull v<dual_column0>.2d, v<paired_left0>.2s, v24.2s
    orr v<packed_low0>.16b, v<dual_column0>.16b, v<dual_column0>.16b
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull2 v<dual_column1>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v<packed_low0>.2d, v<dual_column1>.2d, #30
    umull v<dual_column0>.2d, v<paired_left1>.2s, v24.2s
    umlal2 v<dual_column0>.2d, v<paired_left0>.4s, v24.4s
    umlal v<dual_column0>.2d, v<paired_left0>.2s, v25.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v<packed_low0>.2d, v<dual_column0>.2d, #60
    ushr v<packed_low1>.2d, v<dual_column0>.2d, #4
    umov x<slot0_low0>, v<packed_low0>.d[0]
    umov x<slot1_low0>, v<packed_low0>.d[1]
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull2 v<dual_column1>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v<packed_low1>.2d, v<dual_column1>.2d, #26
    umull v<dual_column0>.2d, v<paired_left2>.2s, v24.2s
    umlal2 v<dual_column0>.2d, v<paired_left1>.4s, v24.4s
    umlal v<dual_column0>.2d, v<paired_left1>.2s, v25.2s
    umlal2 v<dual_column0>.2d, v<paired_left0>.4s, v25.4s
    umlal v<dual_column0>.2d, v<paired_left0>.2s, v26.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v<packed_low1>.2d, v<dual_column0>.2d, #56
    ushr v<packed_low0>.2d, v<dual_column0>.2d, #8
    umov x<slot0_low1>, v<packed_low1>.d[0]
    umov x<slot1_low1>, v<packed_low1>.d[1]
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull2 v<dual_column1>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v<packed_low0>.2d, v<dual_column1>.2d, #22
    umull v<dual_column0>.2d, v<paired_left3>.2s, v24.2s
    umlal2 v<dual_column0>.2d, v<paired_left2>.4s, v24.4s
    umlal v<dual_column0>.2d, v<paired_left2>.2s, v25.2s
    umlal2 v<dual_column0>.2d, v<paired_left1>.4s, v25.4s
    umlal v<dual_column0>.2d, v<paired_left1>.2s, v26.2s
    umlal2 v<dual_column0>.2d, v<paired_left0>.4s, v26.4s
    umlal v<dual_column0>.2d, v<paired_left0>.2s, v27.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v<packed_low0>.2d, v<dual_column0>.2d, #52
    ushr v<packed_low1>.2d, v<dual_column0>.2d, #12
    umov x<slot0_low2>, v<packed_low0>.d[0]
    umov x<slot1_low2>, v<packed_low0>.d[1]
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull2 v<dual_column1>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v<packed_low1>.2d, v<dual_column1>.2d, #18
    umull v<dual_column0>.2d, v<paired_left4>.2s, v24.2s
    umlal2 v<dual_column0>.2d, v<paired_left3>.4s, v24.4s
    umlal v<dual_column0>.2d, v<paired_left3>.2s, v25.2s
    umlal2 v<dual_column0>.2d, v<paired_left2>.4s, v25.4s
    umlal v<dual_column0>.2d, v<paired_left2>.2s, v26.2s
    umlal2 v<dual_column0>.2d, v<paired_left1>.4s, v26.4s
    umlal v<dual_column0>.2d, v<paired_left1>.2s, v27.2s
    umlal2 v<dual_column0>.2d, v<paired_left0>.4s, v27.4s
    umlal v<dual_column0>.2d, v<paired_left0>.2s, v28.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v<packed_low1>.2d, v<dual_column0>.2d, #48
    ushr v<packed_low0>.2d, v<dual_column0>.2d, #16
    umov x<slot0_low3>, v<packed_low1>.d[0]
    umov x<slot1_low3>, v<packed_low1>.d[1]
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull2 v<dual_column1>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v<packed_low0>.2d, v<dual_column1>.2d, #14
    umull v<dual_column0>.2d, v<paired_left5>.2s, v24.2s
    umlal2 v<dual_column0>.2d, v<paired_left4>.4s, v24.4s
    umlal v<dual_column0>.2d, v<paired_left4>.2s, v25.2s
    umlal2 v<dual_column0>.2d, v<paired_left3>.4s, v25.4s
    umlal v<dual_column0>.2d, v<paired_left3>.2s, v26.2s
    umlal2 v<dual_column0>.2d, v<paired_left2>.4s, v26.4s
    umlal v<dual_column0>.2d, v<paired_left2>.2s, v27.2s
    umlal2 v<dual_column0>.2d, v<paired_left1>.4s, v27.4s
    umlal v<dual_column0>.2d, v<paired_left1>.2s, v28.2s
    umlal2 v<dual_column0>.2d, v<paired_left0>.4s, v28.4s
    umlal v<dual_column0>.2d, v<paired_left0>.2s, v29.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v<packed_low0>.2d, v<dual_column0>.2d, #44
    ushr v<packed_low1>.2d, v<dual_column0>.2d, #20
    umov x<slot0_low4>, v<packed_low0>.d[0]
    umov x<slot1_low4>, v<packed_low0>.d[1]
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull2 v<dual_column1>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v<packed_low1>.2d, v<dual_column1>.2d, #10
    umull v<dual_column0>.2d, v<paired_left6>.2s, v24.2s
    umlal2 v<dual_column0>.2d, v<paired_left5>.4s, v24.4s
    umlal v<dual_column0>.2d, v<paired_left5>.2s, v25.2s
    umlal2 v<dual_column0>.2d, v<paired_left4>.4s, v25.4s
    umlal v<dual_column0>.2d, v<paired_left4>.2s, v26.2s
    umlal2 v<dual_column0>.2d, v<paired_left3>.4s, v26.4s
    umlal v<dual_column0>.2d, v<paired_left3>.2s, v27.2s
    umlal2 v<dual_column0>.2d, v<paired_left2>.4s, v27.4s
    umlal v<dual_column0>.2d, v<paired_left2>.2s, v28.2s
    umlal2 v<dual_column0>.2d, v<paired_left1>.4s, v28.4s
    umlal v<dual_column0>.2d, v<paired_left1>.2s, v29.2s
    umlal2 v<dual_column0>.2d, v<paired_left0>.4s, v29.4s
    umlal v<dual_column0>.2d, v<paired_left0>.2s, v30.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v<packed_low1>.2d, v<dual_column0>.2d, #40
    ushr v<packed_low0>.2d, v<dual_column0>.2d, #24
    umov x<slot0_low5>, v<packed_low1>.d[0]
    umov x<slot1_low5>, v<packed_low1>.d[1]
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull2 v<dual_column1>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v<packed_low0>.2d, v<dual_column1>.2d, #6
    umull v<dual_column0>.2d, v<paired_left7>.2s, v24.2s
    umlal2 v<dual_column0>.2d, v<paired_left6>.4s, v24.4s
    umlal v<dual_column0>.2d, v<paired_left6>.2s, v25.2s
    umlal2 v<dual_column0>.2d, v<paired_left5>.4s, v25.4s
    umlal v<dual_column0>.2d, v<paired_left5>.2s, v26.2s
    umlal2 v<dual_column0>.2d, v<paired_left4>.4s, v26.4s
    umlal v<dual_column0>.2d, v<paired_left4>.2s, v27.2s
    umlal2 v<dual_column0>.2d, v<paired_left3>.4s, v27.4s
    umlal v<dual_column0>.2d, v<paired_left3>.2s, v28.2s
    umlal2 v<dual_column0>.2d, v<paired_left2>.4s, v28.4s
    umlal v<dual_column0>.2d, v<paired_left2>.2s, v29.2s
    umlal2 v<dual_column0>.2d, v<paired_left1>.4s, v29.4s
    umlal v<dual_column0>.2d, v<paired_left1>.2s, v30.2s
    umlal2 v<dual_column0>.2d, v<paired_left0>.4s, v30.4s
    umlal v<dual_column0>.2d, v<paired_left0>.2s, v31.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v<packed_low0>.2d, v<dual_column0>.2d, #36
    ushr v<packed_low1>.2d, v<dual_column0>.2d, #28
    umov x<slot0_low6>, v<packed_low0>.d[0]
    umov x<slot1_low6>, v<packed_low0>.d[1]
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull2 v<dual_column1>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v<packed_low1>.2d, v<dual_column1>.2d, #2
    umull v<dual_column0>.2d, v<paired_left8>.2s, v24.2s
    umlal2 v<dual_column0>.2d, v<paired_left7>.4s, v24.4s
    umlal v<dual_column0>.2d, v<paired_left7>.2s, v25.2s
    umlal2 v<dual_column0>.2d, v<paired_left6>.4s, v25.4s
    umlal v<dual_column0>.2d, v<paired_left6>.2s, v26.2s
    umlal2 v<dual_column0>.2d, v<paired_left5>.4s, v26.4s
    umlal v<dual_column0>.2d, v<paired_left5>.2s, v27.2s
    umlal2 v<dual_column0>.2d, v<paired_left4>.4s, v27.4s
    umlal v<dual_column0>.2d, v<paired_left4>.2s, v28.2s
    umlal2 v<dual_column0>.2d, v<paired_left3>.4s, v28.4s
    umlal v<dual_column0>.2d, v<paired_left3>.2s, v29.2s
    umlal2 v<dual_column0>.2d, v<paired_left2>.4s, v29.4s
    umlal v<dual_column0>.2d, v<paired_left2>.2s, v30.2s
    umlal2 v<dual_column0>.2d, v<paired_left1>.4s, v30.4s
    umlal v<dual_column0>.2d, v<paired_left1>.2s, v31.2s
    umlal2 v<dual_column0>.2d, v<paired_left0>.4s, v31.4s
    umlal v<dual_column0>.2d, v<paired_left0>.2s, v<paired_right_top>.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v<packed_low1>.2d, v<dual_column0>.2d, #32
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull v<dual_column1>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left0>.4s, v<rotated>.4s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v<packed_low1>.2d, v<dual_column1>.2d, #62
    ushr v24.2d, v<dual_column1>.2d, #2
    umov x<slot0_low7>, v<packed_low1>.d[0]
    umov x<slot1_low7>, v<packed_low1>.d[1]
    umull v<dual_column0>.2d, v<paired_left8>.2s, v25.2s
    umlal2 v<dual_column0>.2d, v<paired_left7>.4s, v25.4s
    umlal v<dual_column0>.2d, v<paired_left7>.2s, v26.2s
    umlal2 v<dual_column0>.2d, v<paired_left6>.4s, v26.4s
    umlal v<dual_column0>.2d, v<paired_left6>.2s, v27.2s
    umlal2 v<dual_column0>.2d, v<paired_left5>.4s, v27.4s
    umlal v<dual_column0>.2d, v<paired_left5>.2s, v28.2s
    umlal2 v<dual_column0>.2d, v<paired_left4>.4s, v28.4s
    umlal v<dual_column0>.2d, v<paired_left4>.2s, v29.2s
    umlal2 v<dual_column0>.2d, v<paired_left3>.4s, v29.4s
    umlal v<dual_column0>.2d, v<paired_left3>.2s, v30.2s
    umlal2 v<dual_column0>.2d, v<paired_left2>.4s, v30.4s
    umlal v<dual_column0>.2d, v<paired_left2>.2s, v31.2s
    umlal2 v<dual_column0>.2d, v<paired_left1>.4s, v31.4s
    umlal v<dual_column0>.2d, v<paired_left1>.2s, v<paired_right_top>.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v24.2d, v<dual_column0>.2d, #28
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umull v<dual_column1>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left1>.4s, v<rotated>.4s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v24.2d, v<dual_column1>.2d, #58
    ushr v25.2d, v<dual_column1>.2d, #6
    umull v<dual_column0>.2d, v<paired_left8>.2s, v26.2s
    umlal2 v<dual_column0>.2d, v<paired_left7>.4s, v26.4s
    umlal v<dual_column0>.2d, v<paired_left7>.2s, v27.2s
    umlal2 v<dual_column0>.2d, v<paired_left6>.4s, v27.4s
    umlal v<dual_column0>.2d, v<paired_left6>.2s, v28.2s
    umlal2 v<dual_column0>.2d, v<paired_left5>.4s, v28.4s
    umlal v<dual_column0>.2d, v<paired_left5>.2s, v29.2s
    umlal2 v<dual_column0>.2d, v<paired_left4>.4s, v29.4s
    umlal v<dual_column0>.2d, v<paired_left4>.2s, v30.2s
    umlal2 v<dual_column0>.2d, v<paired_left3>.4s, v30.4s
    umlal v<dual_column0>.2d, v<paired_left3>.2s, v31.2s
    umlal2 v<dual_column0>.2d, v<paired_left2>.4s, v31.4s
    umlal v<dual_column0>.2d, v<paired_left2>.2s, v<paired_right_top>.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v25.2d, v<dual_column0>.2d, #24
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umull v<dual_column1>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left2>.4s, v<rotated>.4s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v25.2d, v<dual_column1>.2d, #54
    ushr v26.2d, v<dual_column1>.2d, #10
    umull v<dual_column0>.2d, v<paired_left8>.2s, v27.2s
    umlal2 v<dual_column0>.2d, v<paired_left7>.4s, v27.4s
    umlal v<dual_column0>.2d, v<paired_left7>.2s, v28.2s
    umlal2 v<dual_column0>.2d, v<paired_left6>.4s, v28.4s
    umlal v<dual_column0>.2d, v<paired_left6>.2s, v29.2s
    umlal2 v<dual_column0>.2d, v<paired_left5>.4s, v29.4s
    umlal v<dual_column0>.2d, v<paired_left5>.2s, v30.2s
    umlal2 v<dual_column0>.2d, v<paired_left4>.4s, v30.4s
    umlal v<dual_column0>.2d, v<paired_left4>.2s, v31.2s
    umlal2 v<dual_column0>.2d, v<paired_left3>.4s, v31.4s
    umlal v<dual_column0>.2d, v<paired_left3>.2s, v<paired_right_top>.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v26.2d, v<dual_column0>.2d, #20
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umull v<dual_column1>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left3>.4s, v<rotated>.4s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v26.2d, v<dual_column1>.2d, #50
    ushr v27.2d, v<dual_column1>.2d, #14
    umull v<dual_column0>.2d, v<paired_left8>.2s, v28.2s
    umlal2 v<dual_column0>.2d, v<paired_left7>.4s, v28.4s
    umlal v<dual_column0>.2d, v<paired_left7>.2s, v29.2s
    umlal2 v<dual_column0>.2d, v<paired_left6>.4s, v29.4s
    umlal v<dual_column0>.2d, v<paired_left6>.2s, v30.2s
    umlal2 v<dual_column0>.2d, v<paired_left5>.4s, v30.4s
    umlal v<dual_column0>.2d, v<paired_left5>.2s, v31.2s
    umlal2 v<dual_column0>.2d, v<paired_left4>.4s, v31.4s
    umlal v<dual_column0>.2d, v<paired_left4>.2s, v<paired_right_top>.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v27.2d, v<dual_column0>.2d, #16
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    umull v<dual_column1>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left4>.4s, v<rotated>.4s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v27.2d, v<dual_column1>.2d, #46
    ushr v28.2d, v<dual_column1>.2d, #18
    umull v<dual_column0>.2d, v<paired_left8>.2s, v29.2s
    umlal2 v<dual_column0>.2d, v<paired_left7>.4s, v29.4s
    umlal v<dual_column0>.2d, v<paired_left7>.2s, v30.2s
    umlal2 v<dual_column0>.2d, v<paired_left6>.4s, v30.4s
    umlal v<dual_column0>.2d, v<paired_left6>.2s, v31.2s
    umlal2 v<dual_column0>.2d, v<paired_left5>.4s, v31.4s
    umlal v<dual_column0>.2d, v<paired_left5>.2s, v<paired_right_top>.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v28.2d, v<dual_column0>.2d, #12
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umull v<dual_column1>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left5>.4s, v<rotated>.4s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v28.2d, v<dual_column1>.2d, #42
    ushr v29.2d, v<dual_column1>.2d, #22
    umull v<dual_column0>.2d, v<paired_left8>.2s, v30.2s
    umlal2 v<dual_column0>.2d, v<paired_left7>.4s, v30.4s
    umlal v<dual_column0>.2d, v<paired_left7>.2s, v31.2s
    umlal2 v<dual_column0>.2d, v<paired_left6>.4s, v31.4s
    umlal v<dual_column0>.2d, v<paired_left6>.2s, v<paired_right_top>.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v29.2d, v<dual_column0>.2d, #8
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umull v<dual_column1>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left6>.4s, v<rotated>.4s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v29.2d, v<dual_column1>.2d, #38
    ushr v30.2d, v<dual_column1>.2d, #26
    umull v<dual_column0>.2d, v<paired_left8>.2s, v31.2s
    umlal2 v<dual_column0>.2d, v<paired_left7>.4s, v31.4s
    umlal v<dual_column0>.2d, v<paired_left7>.2s, v<paired_right_top>.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v30.2d, v<dual_column0>.2d, #4
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umull v<dual_column1>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left7>.4s, v<rotated>.4s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v30.2d, v<dual_column1>.2d, #34
    umull v<dual_column0>.2d, v<paired_left8>.2s, v<paired_right_top>.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    orr v31.16b, v<dual_column0>.16b, v<dual_column0>.16b
    fmov d<second_low0>, x<slot1_low0>
    ins v<second_low0>.d[1], x<slot1_low1>
    fmov d<second_low1>, x<slot1_low2>
    ins v<second_low1>.d[1], x<slot1_low3>
    fmov d<second_low2>, x<slot1_low4>
    ins v<second_low2>.d[1], x<slot1_low5>
    fmov d<second_low3>, x<slot1_low6>
    ins v<second_low3>.d[1], x<slot1_low7>
    umov x<raw_high0>, v24.d[0]
    extr x<slot_high0>, x<raw_high0>, x<slot0_low7>, #52
    umov x<raw_high1>, v25.d[0]
    extr x<slot_high1>, x<raw_high1>, x<raw_high0>, #52
    umov x<raw_high0>, v26.d[0]
    extr x<slot_high2>, x<raw_high0>, x<raw_high1>, #52
    umov x<raw_high1>, v27.d[0]
    extr x<slot_high3>, x<raw_high1>, x<raw_high0>, #52
    umov x<raw_high0>, v28.d[0]
    extr x<slot_high4>, x<raw_high0>, x<raw_high1>, #52
    umov x<raw_high1>, v29.d[0]
    extr x<slot_high5>, x<raw_high1>, x<raw_high0>, #52
    umov x<raw_high0>, v30.d[0]
    extr x<slot_high6>, x<raw_high0>, x<raw_high1>, #52
    umov x<raw_high1>, v31.d[0]
    extr x<slot_high7>, x<raw_high1>, x<raw_high0>, #52
    umov x<cached0>, v20.d[0]
    adds x<slot_high0>, x<cached0>, x<slot_high0>
    umov x<cached0>, v20.d[1]
    adcs x<slot_high1>, x<cached0>, x<slot_high1>
    umov x<cached0>, v21.d[0]
    adcs x<slot_high2>, x<cached0>, x<slot_high2>
    umov x<cached0>, v21.d[1]
    adcs x<slot_high3>, x<cached0>, x<slot_high3>
    umov x<cached0>, v22.d[0]
    adcs x<slot_high4>, x<cached0>, x<slot_high4>
    umov x<cached0>, v22.d[1]
    adcs x<slot_high5>, x<cached0>, x<slot_high5>
    umov x<cached0>, v23.d[0]
    adcs x<slot_high6>, x<cached0>, x<slot_high6>
    umov x<cached0>, v23.d[1]
    adc x<slot_high7>, x<cached0>, x<slot_high7>
    movz x<reciprocal>, #0xb426
    movk x<reciprocal>, #0xd097, lsl #16
    movk x<reciprocal>, #0x425e, lsl #32
    movk x<reciprocal>, #0x97b, lsl #48
    movz x<inverse>, #0xda13
    movk x<inverse>, #0x684b, lsl #16
    movk x<inverse>, #0xa12f, lsl #32
    movk x<inverse>, #0x84bd, lsl #48
    mov x<suffix_bias>, #0x3600000000000000
    and x<folded>, x<slot_high7>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<slot_high7>, lsr #54
    mov x<suffix>, x<folded>
    add x<biased>, x<suffix>, x<suffix_bias>
    umulh x<floor>, x<biased>, x<reciprocal>
    sub x<diff>, x<slot_high7>, x<biased>
    madd x<native_quotient7>, x<diff>, x<inverse>, x<floor>
    and x<folded>, x<slot_high6>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<slot_high6>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased>, x<suffix>, x<suffix_bias>
    umulh x<floor>, x<biased>, x<reciprocal>
    sub x<diff>, x<slot_high6>, x<biased>
    madd x<native_quotient6>, x<diff>, x<inverse>, x<floor>
    and x<folded>, x<slot_high5>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<slot_high5>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased>, x<suffix>, x<suffix_bias>
    umulh x<floor>, x<biased>, x<reciprocal>
    sub x<diff>, x<slot_high5>, x<biased>
    madd x<native_quotient5>, x<diff>, x<inverse>, x<floor>
    and x<folded>, x<slot_high4>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<slot_high4>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased>, x<suffix>, x<suffix_bias>
    umulh x<floor>, x<biased>, x<reciprocal>
    sub x<diff>, x<slot_high4>, x<biased>
    madd x<native_quotient4>, x<diff>, x<inverse>, x<floor>
    and x<folded>, x<slot_high3>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<slot_high3>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased>, x<suffix>, x<suffix_bias>
    umulh x<floor>, x<biased>, x<reciprocal>
    sub x<diff>, x<slot_high3>, x<biased>
    madd x<native_quotient3>, x<diff>, x<inverse>, x<floor>
    and x<folded>, x<slot_high2>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<slot_high2>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased>, x<suffix>, x<suffix_bias>
    umulh x<floor>, x<biased>, x<reciprocal>
    sub x<diff>, x<slot_high2>, x<biased>
    madd x<native_quotient2>, x<diff>, x<inverse>, x<floor>
    and x<folded>, x<slot_high1>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<slot_high1>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased>, x<suffix>, x<suffix_bias>
    umulh x<floor>, x<biased>, x<reciprocal>
    sub x<diff>, x<slot_high1>, x<biased>
    madd x<native_quotient1>, x<diff>, x<inverse>, x<floor>
    and x<folded>, x<slot_high0>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<slot_high0>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased>, x<suffix>, x<suffix_bias>
    umulh x<floor>, x<biased>, x<reciprocal>
    sub x<diff>, x<slot_high0>, x<biased>
    madd x<native_quotient0>, x<diff>, x<inverse>, x<floor>
    mov x<divisor>, #27
    msub x<remainder>, x<floor>, x<divisor>, x<biased>
    and x<slot0_low7>, x<slot0_low7>, #0xfffffffffffff
    orr x<slot0_low7>, x<slot0_low7>, x<remainder>, lsl #52
    adds x<slot0_low0>, x<slot0_low0>, x<native_quotient0>
    adcs x<slot0_low1>, x<slot0_low1>, x<native_quotient1>
    adcs x<slot0_low2>, x<slot0_low2>, x<native_quotient2>
    adcs x<slot0_low3>, x<slot0_low3>, x<native_quotient3>
    adcs x<slot0_low4>, x<slot0_low4>, x<native_quotient4>
    adcs x<slot0_low5>, x<slot0_low5>, x<native_quotient5>
    adcs x<slot0_low6>, x<slot0_low6>, x<native_quotient6>
    adc x<slot0_low7>, x<slot0_low7>, x<native_quotient7>
    lsr x<units>, x<slot0_low7>, #52
    add x<nine>, x<units>, x<units>, lsl #3
    add x<nineteen>, x<units>, x<nine>, lsl #1
    lsr x<count>, x<nineteen>, #9
    mov x<modulus_top>, #0x1b0000000000000
    msub x<slot0_low7>, x<count>, x<modulus_top>, x<slot0_low7>
    add x<count>, x<count>, #1
    adds x<slot0_low0>, x<slot0_low0>, x<count>
    adcs x<slot0_low1>, x<slot0_low1>, xzr
    adcs x<slot0_low2>, x<slot0_low2>, xzr
    adcs x<slot0_low3>, x<slot0_low3>, xzr
    adcs x<slot0_low4>, x<slot0_low4>, xzr
    adcs x<slot0_low5>, x<slot0_low5>, xzr
    adcs x<slot0_low6>, x<slot0_low6>, xzr
    adc x<slot0_low7>, x<slot0_low7>, xzr
    cmp x<slot0_low7>, x<modulus_top>
    csel x<correction>, x<modulus_top>, xzr, cs
    sbcs x<slot0_low0>, x<slot0_low0>, xzr
    sbcs x<slot0_low1>, x<slot0_low1>, xzr
    sbcs x<slot0_low2>, x<slot0_low2>, xzr
    sbcs x<slot0_low3>, x<slot0_low3>, xzr
    sbcs x<slot0_low4>, x<slot0_low4>, xzr
    sbcs x<slot0_low5>, x<slot0_low5>, xzr
    sbcs x<slot0_low6>, x<slot0_low6>, xzr
    sbc x<slot0_low7>, x<slot0_low7>, xzr
    sub x<slot0_low7>, x<slot0_low7>, x<correction>
    stp x<slot0_low0>, x<slot0_low1>, [x0, #64] // @slothy:writes=[field_buffers]
    stp x<slot0_low2>, x<slot0_low3>, [x0, #80] // @slothy:writes=[field_buffers]
    stp x<slot0_low4>, x<slot0_low5>, [x0, #96] // @slothy:writes=[field_buffers]
    stp x<slot0_low6>, x<slot0_low7>, [x0, #112] // @slothy:writes=[field_buffers]
    umov x<slot1_low0>, v<second_low0>.d[0]
    umov x<slot1_low1>, v<second_low0>.d[1]
    umov x<slot1_low2>, v<second_low1>.d[0]
    umov x<slot1_low3>, v<second_low1>.d[1]
    umov x<slot1_low4>, v<second_low2>.d[0]
    umov x<slot1_low5>, v<second_low2>.d[1]
    umov x<slot1_low6>, v<second_low3>.d[0]
    umov x<slot1_low7>, v<second_low3>.d[1]
    umov x<raw_high0>, v24.d[1]
    extr x<slot_high0>, x<raw_high0>, x<slot1_low7>, #52
    umov x<raw_high1>, v25.d[1]
    extr x<slot_high1>, x<raw_high1>, x<raw_high0>, #52
    umov x<raw_high0>, v26.d[1]
    extr x<slot_high2>, x<raw_high0>, x<raw_high1>, #52
    umov x<raw_high1>, v27.d[1]
    extr x<slot_high3>, x<raw_high1>, x<raw_high0>, #52
    umov x<raw_high0>, v28.d[1]
    extr x<slot_high4>, x<raw_high0>, x<raw_high1>, #52
    umov x<raw_high1>, v29.d[1]
    extr x<slot_high5>, x<raw_high1>, x<raw_high0>, #52
    umov x<raw_high0>, v30.d[1]
    extr x<slot_high6>, x<raw_high0>, x<raw_high1>, #52
    umov x<raw_high1>, v31.d[1]
    extr x<slot_high7>, x<raw_high1>, x<raw_high0>, #52
    umov x<cached0>, v16.d[0]
    adds x<slot_high0>, x<cached0>, x<slot_high0>
    umov x<cached0>, v16.d[1]
    adcs x<slot_high1>, x<cached0>, x<slot_high1>
    umov x<cached0>, v17.d[0]
    adcs x<slot_high2>, x<cached0>, x<slot_high2>
    umov x<cached0>, v17.d[1]
    adcs x<slot_high3>, x<cached0>, x<slot_high3>
    umov x<cached0>, v18.d[0]
    adcs x<slot_high4>, x<cached0>, x<slot_high4>
    umov x<cached0>, v18.d[1]
    adcs x<slot_high5>, x<cached0>, x<slot_high5>
    umov x<cached0>, v19.d[0]
    adcs x<slot_high6>, x<cached0>, x<slot_high6>
    umov x<cached0>, v19.d[1]
    adc x<slot_high7>, x<cached0>, x<slot_high7>
    movz x<reciprocal>, #0xb426
    movk x<reciprocal>, #0xd097, lsl #16
    movk x<reciprocal>, #0x425e, lsl #32
    movk x<reciprocal>, #0x97b, lsl #48
    movz x<inverse>, #0xda13
    movk x<inverse>, #0x684b, lsl #16
    movk x<inverse>, #0xa12f, lsl #32
    movk x<inverse>, #0x84bd, lsl #48
    mov x<suffix_bias>, #0x3600000000000000
    and x<folded>, x<slot_high7>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<slot_high7>, lsr #54
    mov x<suffix>, x<folded>
    add x<biased>, x<suffix>, x<suffix_bias>
    umulh x<floor>, x<biased>, x<reciprocal>
    sub x<diff>, x<slot_high7>, x<biased>
    madd x<native_quotient7>, x<diff>, x<inverse>, x<floor>
    and x<folded>, x<slot_high6>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<slot_high6>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased>, x<suffix>, x<suffix_bias>
    umulh x<floor>, x<biased>, x<reciprocal>
    sub x<diff>, x<slot_high6>, x<biased>
    madd x<native_quotient6>, x<diff>, x<inverse>, x<floor>
    and x<folded>, x<slot_high5>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<slot_high5>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased>, x<suffix>, x<suffix_bias>
    umulh x<floor>, x<biased>, x<reciprocal>
    sub x<diff>, x<slot_high5>, x<biased>
    madd x<native_quotient5>, x<diff>, x<inverse>, x<floor>
    and x<folded>, x<slot_high4>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<slot_high4>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased>, x<suffix>, x<suffix_bias>
    umulh x<floor>, x<biased>, x<reciprocal>
    sub x<diff>, x<slot_high4>, x<biased>
    madd x<native_quotient4>, x<diff>, x<inverse>, x<floor>
    and x<folded>, x<slot_high3>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<slot_high3>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased>, x<suffix>, x<suffix_bias>
    umulh x<floor>, x<biased>, x<reciprocal>
    sub x<diff>, x<slot_high3>, x<biased>
    madd x<native_quotient3>, x<diff>, x<inverse>, x<floor>
    and x<folded>, x<slot_high2>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<slot_high2>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased>, x<suffix>, x<suffix_bias>
    umulh x<floor>, x<biased>, x<reciprocal>
    sub x<diff>, x<slot_high2>, x<biased>
    madd x<native_quotient2>, x<diff>, x<inverse>, x<floor>
    and x<folded>, x<slot_high1>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<slot_high1>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased>, x<suffix>, x<suffix_bias>
    umulh x<floor>, x<biased>, x<reciprocal>
    sub x<diff>, x<slot_high1>, x<biased>
    madd x<native_quotient1>, x<diff>, x<inverse>, x<floor>
    and x<folded>, x<slot_high0>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<slot_high0>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased>, x<suffix>, x<suffix_bias>
    umulh x<floor>, x<biased>, x<reciprocal>
    sub x<diff>, x<slot_high0>, x<biased>
    madd x<native_quotient0>, x<diff>, x<inverse>, x<floor>
    mov x<divisor>, #27
    msub x<remainder>, x<floor>, x<divisor>, x<biased>
    and x<slot1_low7>, x<slot1_low7>, #0xfffffffffffff
    orr x<slot1_low7>, x<slot1_low7>, x<remainder>, lsl #52
    adds x<slot1_low0>, x<slot1_low0>, x<native_quotient0>
    adcs x<slot1_low1>, x<slot1_low1>, x<native_quotient1>
    adcs x<slot1_low2>, x<slot1_low2>, x<native_quotient2>
    adcs x<slot1_low3>, x<slot1_low3>, x<native_quotient3>
    adcs x<slot1_low4>, x<slot1_low4>, x<native_quotient4>
    adcs x<slot1_low5>, x<slot1_low5>, x<native_quotient5>
    adcs x<slot1_low6>, x<slot1_low6>, x<native_quotient6>
    adc x<slot1_low7>, x<slot1_low7>, x<native_quotient7>
    lsr x<units>, x<slot1_low7>, #52
    add x<nine>, x<units>, x<units>, lsl #3
    add x<nineteen>, x<units>, x<nine>, lsl #1
    lsr x<count>, x<nineteen>, #9
    mov x<modulus_top>, #0x1b0000000000000
    msub x<slot1_low7>, x<count>, x<modulus_top>, x<slot1_low7>
    add x<count>, x<count>, #1
    adds x<slot1_low0>, x<slot1_low0>, x<count>
    adcs x<slot1_low1>, x<slot1_low1>, xzr
    adcs x<slot1_low2>, x<slot1_low2>, xzr
    adcs x<slot1_low3>, x<slot1_low3>, xzr
    adcs x<slot1_low4>, x<slot1_low4>, xzr
    adcs x<slot1_low5>, x<slot1_low5>, xzr
    adcs x<slot1_low6>, x<slot1_low6>, xzr
    adc x<slot1_low7>, x<slot1_low7>, xzr
    cmp x<slot1_low7>, x<modulus_top>
    csel x<correction>, x<modulus_top>, xzr, cs
    sbcs x<slot1_low0>, x<slot1_low0>, xzr
    sbcs x<slot1_low1>, x<slot1_low1>, xzr
    sbcs x<slot1_low2>, x<slot1_low2>, xzr
    sbcs x<slot1_low3>, x<slot1_low3>, xzr
    sbcs x<slot1_low4>, x<slot1_low4>, xzr
    sbcs x<slot1_low5>, x<slot1_low5>, xzr
    sbcs x<slot1_low6>, x<slot1_low6>, xzr
    sbc x<slot1_low7>, x<slot1_low7>, xzr
    sub x<slot1_low7>, x<slot1_low7>, x<correction>
    stp x<slot1_low0>, x<slot1_low1>, [x0, #192] // @slothy:writes=[field_buffers]
    stp x<slot1_low2>, x<slot1_low3>, [x0, #208] // @slothy:writes=[field_buffers]
    stp x<slot1_low4>, x<slot1_low5>, [x0, #224] // @slothy:writes=[field_buffers]
    stp x<slot1_low6>, x<slot1_low7>, [x0, #240] // @slothy:writes=[field_buffers]
slothy_zone2_end:
    add x0, x0, #256
    add x1, x1, #256
    add x2, x2, #256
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
