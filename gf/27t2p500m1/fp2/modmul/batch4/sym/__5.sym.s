// @id: gf_fp2_4x_27t2p500m1_xp2a1_modmul__5
// @tags: fp2, batch, radix30, mixed-word, fmov-pack
// @parent: gf_fp2_4x_27t2p500m1_xp2a1_modmul__4
// @note: Use native-word suffix division for both outputs of the fused scalar and SIMD Gauss convolution.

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
    ubfx x<combined_digit0>, x<combination0>, #0, #30
    ubfx x<combined_digit1>, x<combination0>, #30, #30
    extr x<combined_digit2>, x<combination1>, x<combination0>, #60
    and x<combined_digit2>, x<combined_digit2>, #0x3fffffff
    ubfx x<combined_digit3>, x<combination1>, #26, #30
    extr x<combined_digit4>, x<combination2>, x<combination1>, #56
    and x<combined_digit4>, x<combined_digit4>, #0x3fffffff
    ubfx x<combined_digit5>, x<combination2>, #22, #30
    extr x<combined_digit6>, x<combination3>, x<combination2>, #52
    and x<combined_digit6>, x<combined_digit6>, #0x3fffffff
    ubfx x<combined_digit7>, x<combination3>, #18, #30
    extr x<combined_digit8>, x<combination4>, x<combination3>, #48
    and x<combined_digit8>, x<combined_digit8>, #0x3fffffff
    ubfx x<combined_digit9>, x<combination4>, #14, #30
    extr x<combined_digit10>, x<combination5>, x<combination4>, #44
    and x<combined_digit10>, x<combined_digit10>, #0x3fffffff
    ubfx x<combined_digit11>, x<combination5>, #10, #30
    extr x<combined_digit12>, x<combination6>, x<combination5>, #40
    and x<combined_digit12>, x<combined_digit12>, #0x3fffffff
    ubfx x<combined_digit13>, x<combination6>, #6, #30
    extr x<combined_digit14>, x<combination7>, x<combination6>, #36
    and x<combined_digit14>, x<combined_digit14>, #0x3fffffff
    ubfx x<combined_digit15>, x<combination7>, #2, #30
    ubfx x<combined_digit16>, x<combination7>, #32, #26
    orr x<pack_pair>, x<combined_digit0>, x<combined_digit1>, lsl #32
    fmov d<minus0>, x<pack_pair>
    orr x<pack_pair>, x<combined_digit2>, x<combined_digit3>, lsl #32
    ins v<minus0>.d[1], x<pack_pair>
    orr x<pack_pair>, x<combined_digit4>, x<combined_digit5>, lsl #32
    fmov d<minus1>, x<pack_pair>
    orr x<pack_pair>, x<combined_digit6>, x<combined_digit7>, lsl #32
    ins v<minus1>.d[1], x<pack_pair>
    orr x<pack_pair>, x<combined_digit8>, x<combined_digit9>, lsl #32
    fmov d<minus2>, x<pack_pair>
    orr x<pack_pair>, x<combined_digit10>, x<combined_digit11>, lsl #32
    ins v<minus2>.d[1], x<pack_pair>
    orr x<pack_pair>, x<combined_digit12>, x<combined_digit13>, lsl #32
    fmov d<minus3>, x<pack_pair>
    orr x<pack_pair>, x<combined_digit14>, x<combined_digit15>, lsl #32
    ins v<minus3>.d[1], x<pack_pair>
    movi v<minus4>.16b, #0
    ins v<minus4>.d[0], x<combined_digit16>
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
    ubfx x<combined_digit0>, x<combination0>, #0, #30
    ubfx x<combined_digit1>, x<combination0>, #30, #30
    extr x<combined_digit2>, x<combination1>, x<combination0>, #60
    and x<combined_digit2>, x<combined_digit2>, #0x3fffffff
    ubfx x<combined_digit3>, x<combination1>, #26, #30
    extr x<combined_digit4>, x<combination2>, x<combination1>, #56
    and x<combined_digit4>, x<combined_digit4>, #0x3fffffff
    ubfx x<combined_digit5>, x<combination2>, #22, #30
    extr x<combined_digit6>, x<combination3>, x<combination2>, #52
    and x<combined_digit6>, x<combined_digit6>, #0x3fffffff
    ubfx x<combined_digit7>, x<combination3>, #18, #30
    extr x<combined_digit8>, x<combination4>, x<combination3>, #48
    and x<combined_digit8>, x<combined_digit8>, #0x3fffffff
    ubfx x<combined_digit9>, x<combination4>, #14, #30
    extr x<combined_digit10>, x<combination5>, x<combination4>, #44
    and x<combined_digit10>, x<combined_digit10>, #0x3fffffff
    ubfx x<combined_digit11>, x<combination5>, #10, #30
    extr x<combined_digit12>, x<combination6>, x<combination5>, #40
    and x<combined_digit12>, x<combined_digit12>, #0x3fffffff
    ubfx x<combined_digit13>, x<combination6>, #6, #30
    extr x<combined_digit14>, x<combination7>, x<combination6>, #36
    and x<combined_digit14>, x<combined_digit14>, #0x3fffffff
    ubfx x<combined_digit15>, x<combination7>, #2, #30
    ubfx x<combined_digit16>, x<combination7>, #32, #26
    orr x<pack_pair>, x<combined_digit0>, x<combined_digit1>, lsl #32
    fmov d<plus0>, x<pack_pair>
    orr x<pack_pair>, x<combined_digit2>, x<combined_digit3>, lsl #32
    ins v<plus0>.d[1], x<pack_pair>
    orr x<pack_pair>, x<combined_digit4>, x<combined_digit5>, lsl #32
    fmov d<plus1>, x<pack_pair>
    orr x<pack_pair>, x<combined_digit6>, x<combined_digit7>, lsl #32
    ins v<plus1>.d[1], x<pack_pair>
    orr x<pack_pair>, x<combined_digit8>, x<combined_digit9>, lsl #32
    fmov d<plus2>, x<pack_pair>
    orr x<pack_pair>, x<combined_digit10>, x<combined_digit11>, lsl #32
    ins v<plus2>.d[1], x<pack_pair>
    orr x<pack_pair>, x<combined_digit12>, x<combined_digit13>, lsl #32
    fmov d<plus3>, x<pack_pair>
    orr x<pack_pair>, x<combined_digit14>, x<combined_digit15>, lsl #32
    ins v<plus3>.d[1], x<pack_pair>
    movi v<plus4>.16b, #0
    ins v<plus4>.d[0], x<combined_digit16>
    zip1 v<paired_left0>.4s, v<minus0>.4s, v<plus0>.4s
    zip2 v<paired_left1>.4s, v<minus0>.4s, v<plus0>.4s
    zip1 v<paired_left2>.4s, v<minus1>.4s, v<plus1>.4s
    zip2 v<paired_left3>.4s, v<minus1>.4s, v<plus1>.4s
    zip1 v<paired_left4>.4s, v<minus2>.4s, v<plus2>.4s
    zip2 v<paired_left5>.4s, v<minus2>.4s, v<plus2>.4s
    zip1 v<paired_left6>.4s, v<minus3>.4s, v<plus3>.4s
    zip2 v<paired_left7>.4s, v<minus3>.4s, v<plus3>.4s
    zip1 v<paired_left8>.4s, v<minus4>.4s, v<plus4>.4s
    ldp x<lane_a0>, x<lane_a1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<lane_a2>, x<lane_a3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<lane_a4>, x<lane_a5>, [x2, #32] // @slothy:reads=[field_buffers]
    ldp x<lane_a6>, x<lane_a7>, [x2, #48] // @slothy:reads=[field_buffers]
    ldp x<lane_b0>, x<lane_b1>, [x2, #64] // @slothy:reads=[field_buffers]
    ldp x<lane_b2>, x<lane_b3>, [x2, #80] // @slothy:reads=[field_buffers]
    ldp x<lane_b4>, x<lane_b5>, [x2, #96] // @slothy:reads=[field_buffers]
    ldp x<lane_b6>, x<lane_b7>, [x2, #112] // @slothy:reads=[field_buffers]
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
    umull v<dual_column0>.2d, v<paired_left0>.2s, v24.2s
    orr v16.16b, v<dual_column0>.16b, v<dual_column0>.16b
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull2 v<dual_column1>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v16.2d, v<dual_column1>.2d, #30
    umull v<dual_column0>.2d, v<paired_left1>.2s, v24.2s
    umlal2 v<dual_column0>.2d, v<paired_left0>.4s, v24.4s
    umlal v<dual_column0>.2d, v<paired_left0>.2s, v25.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v16.2d, v<dual_column0>.2d, #60
    ushr v17.2d, v<dual_column0>.2d, #4
    mov x<column2>, #0
    mul x<column0>, x<imag_operand0>, x<combination0>
    umulh x<column1>, x<imag_operand0>, x<combination0>
    dup v<shared>.2d, x<column0>
    add v<partial>.2d, v16.2d, v<shared>.2d
    cmhi v<generated>.2d, v16.2d, v<partial>.2d
    orr v16.16b, v<partial>.16b, v<partial>.16b
    orr v<incoming>.16b, v<generated>.16b, v<generated>.16b
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull2 v<dual_column1>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v17.2d, v<dual_column1>.2d, #26
    umull v<dual_column0>.2d, v<paired_left2>.2s, v24.2s
    umlal2 v<dual_column0>.2d, v<paired_left1>.4s, v24.4s
    umlal v<dual_column0>.2d, v<paired_left1>.2s, v25.2s
    umlal2 v<dual_column0>.2d, v<paired_left0>.4s, v25.4s
    umlal v<dual_column0>.2d, v<paired_left0>.2s, v26.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v17.2d, v<dual_column0>.2d, #56
    ushr v18.2d, v<dual_column0>.2d, #8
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
    dup v<shared>.2d, x<column1>
    add v<partial>.2d, v17.2d, v<shared>.2d
    cmhi v<generated>.2d, v17.2d, v<partial>.2d
    sub v17.2d, v<partial>.2d, v<incoming>.2d
    cmhi v<overflow>.2d, v<partial>.2d, v17.2d
    orr v<incoming>.16b, v<generated>.16b, v<overflow>.16b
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
    sli v18.2d, v<dual_column1>.2d, #22
    umull v<dual_column0>.2d, v<paired_left3>.2s, v24.2s
    umlal2 v<dual_column0>.2d, v<paired_left2>.4s, v24.4s
    umlal v<dual_column0>.2d, v<paired_left2>.2s, v25.2s
    umlal2 v<dual_column0>.2d, v<paired_left1>.4s, v25.4s
    umlal v<dual_column0>.2d, v<paired_left1>.2s, v26.2s
    umlal2 v<dual_column0>.2d, v<paired_left0>.4s, v26.4s
    umlal v<dual_column0>.2d, v<paired_left0>.2s, v27.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v18.2d, v<dual_column0>.2d, #52
    ushr v19.2d, v<dual_column0>.2d, #12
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
    dup v<shared>.2d, x<column2>
    add v<partial>.2d, v18.2d, v<shared>.2d
    cmhi v<generated>.2d, v18.2d, v<partial>.2d
    sub v18.2d, v<partial>.2d, v<incoming>.2d
    cmhi v<overflow>.2d, v<partial>.2d, v18.2d
    orr v<incoming>.16b, v<generated>.16b, v<overflow>.16b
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
    sli v19.2d, v<dual_column1>.2d, #18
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
    sli v19.2d, v<dual_column0>.2d, #48
    ushr v20.2d, v<dual_column0>.2d, #16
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
    dup v<shared>.2d, x<column0>
    add v<partial>.2d, v19.2d, v<shared>.2d
    cmhi v<generated>.2d, v19.2d, v<partial>.2d
    sub v19.2d, v<partial>.2d, v<incoming>.2d
    cmhi v<overflow>.2d, v<partial>.2d, v19.2d
    orr v<incoming>.16b, v<generated>.16b, v<overflow>.16b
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
    sli v20.2d, v<dual_column1>.2d, #14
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
    sli v20.2d, v<dual_column0>.2d, #44
    ushr v21.2d, v<dual_column0>.2d, #20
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
    dup v<shared>.2d, x<column1>
    add v<partial>.2d, v20.2d, v<shared>.2d
    cmhi v<generated>.2d, v20.2d, v<partial>.2d
    sub v20.2d, v<partial>.2d, v<incoming>.2d
    cmhi v<overflow>.2d, v<partial>.2d, v20.2d
    orr v<incoming>.16b, v<generated>.16b, v<overflow>.16b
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
    sli v21.2d, v<dual_column1>.2d, #10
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
    sli v21.2d, v<dual_column0>.2d, #40
    ushr v22.2d, v<dual_column0>.2d, #24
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
    dup v<shared>.2d, x<column2>
    add v<partial>.2d, v21.2d, v<shared>.2d
    cmhi v<generated>.2d, v21.2d, v<partial>.2d
    sub v21.2d, v<partial>.2d, v<incoming>.2d
    cmhi v<overflow>.2d, v<partial>.2d, v21.2d
    orr v<incoming>.16b, v<generated>.16b, v<overflow>.16b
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
    sli v22.2d, v<dual_column1>.2d, #6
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
    sli v22.2d, v<dual_column0>.2d, #36
    ushr v23.2d, v<dual_column0>.2d, #28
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
    dup v<shared>.2d, x<column0>
    add v<partial>.2d, v22.2d, v<shared>.2d
    cmhi v<generated>.2d, v22.2d, v<partial>.2d
    sub v22.2d, v<partial>.2d, v<incoming>.2d
    cmhi v<overflow>.2d, v<partial>.2d, v22.2d
    orr v<incoming>.16b, v<generated>.16b, v<overflow>.16b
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
    sli v23.2d, v<dual_column1>.2d, #2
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
    sli v23.2d, v<dual_column0>.2d, #32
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
    sli v23.2d, v<dual_column1>.2d, #62
    ushr v24.2d, v<dual_column1>.2d, #2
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
    dup v<shared>.2d, x<column1>
    add v<partial>.2d, v23.2d, v<shared>.2d
    cmhi v<generated>.2d, v23.2d, v<partial>.2d
    sub v23.2d, v<partial>.2d, v<incoming>.2d
    cmhi v<overflow>.2d, v<partial>.2d, v23.2d
    orr v<incoming>.16b, v<generated>.16b, v<overflow>.16b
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
    dup v<shared>.2d, x<column2>
    add v<partial>.2d, v24.2d, v<shared>.2d
    cmhi v<generated>.2d, v24.2d, v<partial>.2d
    sub v24.2d, v<partial>.2d, v<incoming>.2d
    cmhi v<overflow>.2d, v<partial>.2d, v24.2d
    orr v<incoming>.16b, v<generated>.16b, v<overflow>.16b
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
    dup v<shared>.2d, x<column0>
    add v<partial>.2d, v25.2d, v<shared>.2d
    cmhi v<generated>.2d, v25.2d, v<partial>.2d
    sub v25.2d, v<partial>.2d, v<incoming>.2d
    cmhi v<overflow>.2d, v<partial>.2d, v25.2d
    orr v<incoming>.16b, v<generated>.16b, v<overflow>.16b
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
    dup v<shared>.2d, x<column1>
    add v<partial>.2d, v26.2d, v<shared>.2d
    cmhi v<generated>.2d, v26.2d, v<partial>.2d
    sub v26.2d, v<partial>.2d, v<incoming>.2d
    cmhi v<overflow>.2d, v<partial>.2d, v26.2d
    orr v<incoming>.16b, v<generated>.16b, v<overflow>.16b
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
    dup v<shared>.2d, x<column2>
    add v<partial>.2d, v27.2d, v<shared>.2d
    cmhi v<generated>.2d, v27.2d, v<partial>.2d
    sub v27.2d, v<partial>.2d, v<incoming>.2d
    cmhi v<overflow>.2d, v<partial>.2d, v27.2d
    orr v<incoming>.16b, v<generated>.16b, v<overflow>.16b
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
    dup v<shared>.2d, x<column0>
    add v<partial>.2d, v28.2d, v<shared>.2d
    cmhi v<generated>.2d, v28.2d, v<partial>.2d
    sub v28.2d, v<partial>.2d, v<incoming>.2d
    cmhi v<overflow>.2d, v<partial>.2d, v28.2d
    orr v<incoming>.16b, v<generated>.16b, v<overflow>.16b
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
    dup v<shared>.2d, x<column1>
    add v<partial>.2d, v29.2d, v<shared>.2d
    cmhi v<generated>.2d, v29.2d, v<partial>.2d
    sub v29.2d, v<partial>.2d, v<incoming>.2d
    cmhi v<overflow>.2d, v<partial>.2d, v29.2d
    orr v<incoming>.16b, v<generated>.16b, v<overflow>.16b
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
    mov x<column1>, #0
    mul x<lo_product>, x<imag_operand7>, x<combination7>
    umulh x<hi_product>, x<imag_operand7>, x<combination7>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    dup v<shared>.2d, x<column2>
    add v<partial>.2d, v30.2d, v<shared>.2d
    cmhi v<generated>.2d, v30.2d, v<partial>.2d
    sub v30.2d, v<partial>.2d, v<incoming>.2d
    cmhi v<overflow>.2d, v<partial>.2d, v30.2d
    orr v<incoming>.16b, v<generated>.16b, v<overflow>.16b
    umull v<dual_column0>.2d, v<paired_left8>.2s, v<paired_right_top>.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    orr v31.16b, v<dual_column0>.16b, v<dual_column0>.16b
    dup v<shared>.2d, x<column0>
    add v<partial>.2d, v31.2d, v<shared>.2d
    sub v31.2d, v<partial>.2d, v<incoming>.2d
slothy_zone0_end:

slothy_zone1_begin:
    umov x<product0>, v16.d[0]
    umov x<product1>, v17.d[0]
    umov x<product2>, v18.d[0]
    umov x<product3>, v19.d[0]
    umov x<product4>, v20.d[0]
    umov x<product5>, v21.d[0]
    umov x<product6>, v22.d[0]
    umov x<product7>, v23.d[0]
    umov x<product8>, v24.d[0]
    umov x<product9>, v25.d[0]
    umov x<product10>, v26.d[0]
    umov x<product11>, v27.d[0]
    umov x<product12>, v28.d[0]
    umov x<product13>, v29.d[0]
    umov x<product14>, v30.d[0]
    umov x<product15>, v31.d[0]
    // A 64-bit radix step contributes -2 modulo 27. Fold each word at bit 54.
    mov x<reciprocal>, #0xb426
    movk x<reciprocal>, #0xd097, lsl #16
    movk x<reciprocal>, #0x425e, lsl #32
    movk x<reciprocal>, #0x97b, lsl #48
    mov x<inverse>, #0xda13
    movk x<inverse>, #0x684b, lsl #16
    movk x<inverse>, #0xa12f, lsl #32
    movk x<inverse>, #0x84bd, lsl #48
    mov x<bias>, #0x3600000000000000
    extr x<high_word>, x<product15>, x<product14>, #52
    and x<folded>, x<high_word>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<high_word>, lsr #54
    mov x<suffix>, x<folded>
    add x<biased_suffix>, x<suffix>, x<bias>
    umulh x<suffix_quotient>, x<biased_suffix>, x<reciprocal>
    sub x<difference>, x<high_word>, x<biased_suffix>
    madd x<quotient7>, x<difference>, x<inverse>, x<suffix_quotient>
    extr x<high_word>, x<product14>, x<product13>, #52
    and x<folded>, x<high_word>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<high_word>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased_suffix>, x<suffix>, x<bias>
    umulh x<suffix_quotient>, x<biased_suffix>, x<reciprocal>
    sub x<difference>, x<high_word>, x<biased_suffix>
    madd x<quotient6>, x<difference>, x<inverse>, x<suffix_quotient>
    extr x<high_word>, x<product13>, x<product12>, #52
    and x<folded>, x<high_word>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<high_word>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased_suffix>, x<suffix>, x<bias>
    umulh x<suffix_quotient>, x<biased_suffix>, x<reciprocal>
    sub x<difference>, x<high_word>, x<biased_suffix>
    madd x<quotient5>, x<difference>, x<inverse>, x<suffix_quotient>
    extr x<high_word>, x<product12>, x<product11>, #52
    and x<folded>, x<high_word>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<high_word>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased_suffix>, x<suffix>, x<bias>
    umulh x<suffix_quotient>, x<biased_suffix>, x<reciprocal>
    sub x<difference>, x<high_word>, x<biased_suffix>
    madd x<quotient4>, x<difference>, x<inverse>, x<suffix_quotient>
    extr x<high_word>, x<product11>, x<product10>, #52
    and x<folded>, x<high_word>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<high_word>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased_suffix>, x<suffix>, x<bias>
    umulh x<suffix_quotient>, x<biased_suffix>, x<reciprocal>
    sub x<difference>, x<high_word>, x<biased_suffix>
    madd x<quotient3>, x<difference>, x<inverse>, x<suffix_quotient>
    extr x<high_word>, x<product10>, x<product9>, #52
    and x<folded>, x<high_word>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<high_word>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased_suffix>, x<suffix>, x<bias>
    umulh x<suffix_quotient>, x<biased_suffix>, x<reciprocal>
    sub x<difference>, x<high_word>, x<biased_suffix>
    madd x<quotient2>, x<difference>, x<inverse>, x<suffix_quotient>
    extr x<high_word>, x<product9>, x<product8>, #52
    and x<folded>, x<high_word>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<high_word>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased_suffix>, x<suffix>, x<bias>
    umulh x<suffix_quotient>, x<biased_suffix>, x<reciprocal>
    sub x<difference>, x<high_word>, x<biased_suffix>
    madd x<quotient1>, x<difference>, x<inverse>, x<suffix_quotient>
    extr x<high_word>, x<product8>, x<product7>, #52
    and x<folded>, x<high_word>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<high_word>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased_suffix>, x<suffix>, x<bias>
    umulh x<suffix_quotient>, x<biased_suffix>, x<reciprocal>
    sub x<difference>, x<high_word>, x<biased_suffix>
    madd x<quotient0>, x<difference>, x<inverse>, x<suffix_quotient>
    mov x<divisor>, #27
    msub x<remainder>, x<suffix_quotient>, x<divisor>, x<biased_suffix>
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
    lsr x<units>, x<product7>, #52
    add x<nine>, x<units>, x<units>, lsl #3
    add x<nineteen>, x<units>, x<nine>, lsl #1
    lsr x<count>, x<nineteen>, #9
    mov x<modulus_top>, #0x1b0000000000000
    msub x<product7>, x<count>, x<modulus_top>, x<product7>
    add x<count>, x<count>, #1
    adds x<product0>, x<product0>, x<count>
    adcs x<product1>, x<product1>, xzr
    adcs x<product2>, x<product2>, xzr
    adcs x<product3>, x<product3>, xzr
    adcs x<product4>, x<product4>, xzr
    adcs x<product5>, x<product5>, xzr
    adcs x<product6>, x<product6>, xzr
    adc x<product7>, x<product7>, xzr
    cmp x<product7>, x<modulus_top>
    csel x<correction>, x<modulus_top>, xzr, cs
    sbcs x<product0>, x<product0>, xzr
    sbcs x<product1>, x<product1>, xzr
    sbcs x<product2>, x<product2>, xzr
    sbcs x<product3>, x<product3>, xzr
    sbcs x<product4>, x<product4>, xzr
    sbcs x<product5>, x<product5>, xzr
    sbcs x<product6>, x<product6>, xzr
    sbc x<product7>, x<product7>, xzr
    sub x<product7>, x<product7>, x<correction>
    stp x<product0>, x<product1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<product2>, x<product3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<product4>, x<product5>, [x0, #32] // @slothy:writes=[field_buffers]
    stp x<product6>, x<product7>, [x0, #48] // @slothy:writes=[field_buffers]
    umov x<product0>, v16.d[1]
    umov x<product1>, v17.d[1]
    umov x<product2>, v18.d[1]
    umov x<product3>, v19.d[1]
    umov x<product4>, v20.d[1]
    umov x<product5>, v21.d[1]
    umov x<product6>, v22.d[1]
    umov x<product7>, v23.d[1]
    umov x<product8>, v24.d[1]
    umov x<product9>, v25.d[1]
    umov x<product10>, v26.d[1]
    umov x<product11>, v27.d[1]
    umov x<product12>, v28.d[1]
    umov x<product13>, v29.d[1]
    umov x<product14>, v30.d[1]
    umov x<product15>, v31.d[1]
    // A 64-bit radix step contributes -2 modulo 27. Fold each word at bit 54.
    mov x<reciprocal>, #0xb426
    movk x<reciprocal>, #0xd097, lsl #16
    movk x<reciprocal>, #0x425e, lsl #32
    movk x<reciprocal>, #0x97b, lsl #48
    mov x<inverse>, #0xda13
    movk x<inverse>, #0x684b, lsl #16
    movk x<inverse>, #0xa12f, lsl #32
    movk x<inverse>, #0x84bd, lsl #48
    mov x<bias>, #0x3600000000000000
    extr x<high_word>, x<product15>, x<product14>, #52
    and x<folded>, x<high_word>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<high_word>, lsr #54
    mov x<suffix>, x<folded>
    add x<biased_suffix>, x<suffix>, x<bias>
    umulh x<suffix_quotient>, x<biased_suffix>, x<reciprocal>
    sub x<difference>, x<high_word>, x<biased_suffix>
    madd x<quotient7>, x<difference>, x<inverse>, x<suffix_quotient>
    extr x<high_word>, x<product14>, x<product13>, #52
    and x<folded>, x<high_word>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<high_word>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased_suffix>, x<suffix>, x<bias>
    umulh x<suffix_quotient>, x<biased_suffix>, x<reciprocal>
    sub x<difference>, x<high_word>, x<biased_suffix>
    madd x<quotient6>, x<difference>, x<inverse>, x<suffix_quotient>
    extr x<high_word>, x<product13>, x<product12>, #52
    and x<folded>, x<high_word>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<high_word>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased_suffix>, x<suffix>, x<bias>
    umulh x<suffix_quotient>, x<biased_suffix>, x<reciprocal>
    sub x<difference>, x<high_word>, x<biased_suffix>
    madd x<quotient5>, x<difference>, x<inverse>, x<suffix_quotient>
    extr x<high_word>, x<product12>, x<product11>, #52
    and x<folded>, x<high_word>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<high_word>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased_suffix>, x<suffix>, x<bias>
    umulh x<suffix_quotient>, x<biased_suffix>, x<reciprocal>
    sub x<difference>, x<high_word>, x<biased_suffix>
    madd x<quotient4>, x<difference>, x<inverse>, x<suffix_quotient>
    extr x<high_word>, x<product11>, x<product10>, #52
    and x<folded>, x<high_word>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<high_word>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased_suffix>, x<suffix>, x<bias>
    umulh x<suffix_quotient>, x<biased_suffix>, x<reciprocal>
    sub x<difference>, x<high_word>, x<biased_suffix>
    madd x<quotient3>, x<difference>, x<inverse>, x<suffix_quotient>
    extr x<high_word>, x<product10>, x<product9>, #52
    and x<folded>, x<high_word>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<high_word>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased_suffix>, x<suffix>, x<bias>
    umulh x<suffix_quotient>, x<biased_suffix>, x<reciprocal>
    sub x<difference>, x<high_word>, x<biased_suffix>
    madd x<quotient2>, x<difference>, x<inverse>, x<suffix_quotient>
    extr x<high_word>, x<product9>, x<product8>, #52
    and x<folded>, x<high_word>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<high_word>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased_suffix>, x<suffix>, x<bias>
    umulh x<suffix_quotient>, x<biased_suffix>, x<reciprocal>
    sub x<difference>, x<high_word>, x<biased_suffix>
    madd x<quotient1>, x<difference>, x<inverse>, x<suffix_quotient>
    extr x<high_word>, x<product8>, x<product7>, #52
    and x<folded>, x<high_word>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<high_word>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased_suffix>, x<suffix>, x<bias>
    umulh x<suffix_quotient>, x<biased_suffix>, x<reciprocal>
    sub x<difference>, x<high_word>, x<biased_suffix>
    madd x<quotient0>, x<difference>, x<inverse>, x<suffix_quotient>
    mov x<divisor>, #27
    msub x<remainder>, x<suffix_quotient>, x<divisor>, x<biased_suffix>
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
    lsr x<units>, x<product7>, #52
    add x<nine>, x<units>, x<units>, lsl #3
    add x<nineteen>, x<units>, x<nine>, lsl #1
    lsr x<count>, x<nineteen>, #9
    mov x<modulus_top>, #0x1b0000000000000
    msub x<product7>, x<count>, x<modulus_top>, x<product7>
    add x<count>, x<count>, #1
    adds x<product0>, x<product0>, x<count>
    adcs x<product1>, x<product1>, xzr
    adcs x<product2>, x<product2>, xzr
    adcs x<product3>, x<product3>, xzr
    adcs x<product4>, x<product4>, xzr
    adcs x<product5>, x<product5>, xzr
    adcs x<product6>, x<product6>, xzr
    adc x<product7>, x<product7>, xzr
    cmp x<product7>, x<modulus_top>
    csel x<correction>, x<modulus_top>, xzr, cs
    sbcs x<product0>, x<product0>, xzr
    sbcs x<product1>, x<product1>, xzr
    sbcs x<product2>, x<product2>, xzr
    sbcs x<product3>, x<product3>, xzr
    sbcs x<product4>, x<product4>, xzr
    sbcs x<product5>, x<product5>, xzr
    sbcs x<product6>, x<product6>, xzr
    sbc x<product7>, x<product7>, xzr
    sub x<product7>, x<product7>, x<correction>
    stp x<product0>, x<product1>, [x0, #64] // @slothy:writes=[field_buffers]
    stp x<product2>, x<product3>, [x0, #80] // @slothy:writes=[field_buffers]
    stp x<product4>, x<product5>, [x0, #96] // @slothy:writes=[field_buffers]
    stp x<product6>, x<product7>, [x0, #112] // @slothy:writes=[field_buffers]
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
