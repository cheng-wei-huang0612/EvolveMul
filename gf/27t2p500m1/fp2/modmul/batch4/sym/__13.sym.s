// @id: gf_fp2_4x_27t2p500m1_xp2a1_modmul__13
// @tags: fp2, batch, radix30, bounded-permuted, fmov-pack
// @parent: gf_fp2_4x_27t2p500m1_xp2a1_modmul__12
// @note: Reuse right-pair rotations within their live ranges while allocating the bounded Comba product and packed quotient scan together.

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
    fmov d<bank24>, x<digit_pair>
    ubfx x<first_digit>, x<lane_a0>, #30, #30
    ubfx x<second_digit>, x<lane_b0>, #30, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v<bank24>.d[1], x<digit_pair>
    extr x<first_digit>, x<lane_a1>, x<lane_a0>, #60
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<lane_b1>, x<lane_b0>, #60
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d<bank25>, x<digit_pair>
    ubfx x<first_digit>, x<lane_a1>, #26, #30
    ubfx x<second_digit>, x<lane_b1>, #26, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v<bank25>.d[1], x<digit_pair>
    extr x<first_digit>, x<lane_a2>, x<lane_a1>, #56
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<lane_b2>, x<lane_b1>, #56
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d<bank26>, x<digit_pair>
    ubfx x<first_digit>, x<lane_a2>, #22, #30
    ubfx x<second_digit>, x<lane_b2>, #22, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v<bank26>.d[1], x<digit_pair>
    extr x<first_digit>, x<lane_a3>, x<lane_a2>, #52
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<lane_b3>, x<lane_b2>, #52
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d<bank27>, x<digit_pair>
    ubfx x<first_digit>, x<lane_a3>, #18, #30
    ubfx x<second_digit>, x<lane_b3>, #18, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v<bank27>.d[1], x<digit_pair>
    extr x<first_digit>, x<lane_a4>, x<lane_a3>, #48
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<lane_b4>, x<lane_b3>, #48
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d<bank28>, x<digit_pair>
    ubfx x<first_digit>, x<lane_a4>, #14, #30
    ubfx x<second_digit>, x<lane_b4>, #14, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v<bank28>.d[1], x<digit_pair>
    extr x<first_digit>, x<lane_a5>, x<lane_a4>, #44
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<lane_b5>, x<lane_b4>, #44
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d<bank29>, x<digit_pair>
    ubfx x<first_digit>, x<lane_a5>, #10, #30
    ubfx x<second_digit>, x<lane_b5>, #10, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v<bank29>.d[1], x<digit_pair>
    extr x<first_digit>, x<lane_a6>, x<lane_a5>, #40
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<lane_b6>, x<lane_b5>, #40
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d<bank30>, x<digit_pair>
    ubfx x<first_digit>, x<lane_a6>, #6, #30
    ubfx x<second_digit>, x<lane_b6>, #6, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v<bank30>.d[1], x<digit_pair>
    extr x<first_digit>, x<lane_a7>, x<lane_a6>, #36
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<lane_b7>, x<lane_b6>, #36
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d<bank31>, x<digit_pair>
    ubfx x<first_digit>, x<lane_a7>, #2, #30
    ubfx x<second_digit>, x<lane_b7>, #2, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v<bank31>.d[1], x<digit_pair>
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
    umull v<dual_column0>.2d, v<paired_left0>.2s, v<bank24>.2s
    orr v<bank16>.16b, v<dual_column0>.16b, v<dual_column0>.16b
    ext v<rotated_right0>.16b, v<bank24>.16b, v<bank24>.16b, #8
    umull2 v<dual_column1>.2d, v<paired_left0>.4s, v<rotated_right0>.4s
    umlal v<dual_column1>.2d, v<paired_left0>.2s, v<rotated_right0>.2s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v<bank16>.2d, v<dual_column1>.2d, #30
    umull v<dual_column0>.2d, v<paired_left1>.2s, v<bank24>.2s
    umlal2 v<dual_column0>.2d, v<paired_left0>.4s, v<bank24>.4s
    umlal v<dual_column0>.2d, v<paired_left0>.2s, v<bank25>.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v<bank16>.2d, v<dual_column0>.2d, #60
    ushr v<bank17>.2d, v<dual_column0>.2d, #4
    mul x<column0>, x<imag_operand0>, x<combination0>
    umulh x<column1>, x<imag_operand0>, x<combination0>
    dup v<shared>.2d, x<column0>
    add v<partial>.2d, v<bank16>.2d, v<shared>.2d
    cmhi v<generated>.2d, v<bank16>.2d, v<partial>.2d
    orr v<bank16>.16b, v<partial>.16b, v<partial>.16b
    orr v<incoming>.16b, v<generated>.16b, v<generated>.16b
    ext v<rotated_right1>.16b, v<bank25>.16b, v<bank25>.16b, #8
    umull2 v<dual_column1>.2d, v<paired_left1>.4s, v<rotated_right0>.4s
    umlal v<dual_column1>.2d, v<paired_left1>.2s, v<rotated_right0>.2s
    umlal2 v<dual_column1>.2d, v<paired_left0>.4s, v<rotated_right1>.4s
    umlal v<dual_column1>.2d, v<paired_left0>.2s, v<rotated_right1>.2s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v<bank17>.2d, v<dual_column1>.2d, #26
    umull v<dual_column0>.2d, v<paired_left2>.2s, v<bank24>.2s
    umlal2 v<dual_column0>.2d, v<paired_left1>.4s, v<bank24>.4s
    umlal v<dual_column0>.2d, v<paired_left1>.2s, v<bank25>.2s
    umlal2 v<dual_column0>.2d, v<paired_left0>.4s, v<bank25>.4s
    umlal v<dual_column0>.2d, v<paired_left0>.2s, v<bank26>.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v<bank17>.2d, v<dual_column0>.2d, #56
    ushr v<bank18>.2d, v<dual_column0>.2d, #8
    mul x<lo_product>, x<imag_operand0>, x<combination1>
    umulh x<hi_product>, x<imag_operand0>, x<combination1>
    adds x<column1>, x<column1>, x<lo_product>
    adc x<column2>, xzr, x<hi_product>
    mul x<lo_product>, x<imag_operand1>, x<combination0>
    umulh x<hi_product>, x<imag_operand1>, x<combination0>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, xzr, xzr
    dup v<shared>.2d, x<column1>
    add v<partial>.2d, v<bank17>.2d, v<shared>.2d
    cmhi v<generated>.2d, v<bank17>.2d, v<partial>.2d
    sub v<bank17>.2d, v<partial>.2d, v<incoming>.2d
    cmhi v<overflow>.2d, v<partial>.2d, v<bank17>.2d
    orr v<incoming>.16b, v<generated>.16b, v<overflow>.16b
    ext v<rotated_right2>.16b, v<bank26>.16b, v<bank26>.16b, #8
    umull2 v<dual_column1>.2d, v<paired_left2>.4s, v<rotated_right0>.4s
    umlal v<dual_column1>.2d, v<paired_left2>.2s, v<rotated_right0>.2s
    umlal2 v<dual_column1>.2d, v<paired_left1>.4s, v<rotated_right1>.4s
    umlal v<dual_column1>.2d, v<paired_left1>.2s, v<rotated_right1>.2s
    umlal2 v<dual_column1>.2d, v<paired_left0>.4s, v<rotated_right2>.4s
    umlal v<dual_column1>.2d, v<paired_left0>.2s, v<rotated_right2>.2s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v<bank18>.2d, v<dual_column1>.2d, #22
    umull v<dual_column0>.2d, v<paired_left3>.2s, v<bank24>.2s
    umlal2 v<dual_column0>.2d, v<paired_left2>.4s, v<bank24>.4s
    umlal v<dual_column0>.2d, v<paired_left2>.2s, v<bank25>.2s
    umlal2 v<dual_column0>.2d, v<paired_left1>.4s, v<bank25>.4s
    umlal v<dual_column0>.2d, v<paired_left1>.2s, v<bank26>.2s
    umlal2 v<dual_column0>.2d, v<paired_left0>.4s, v<bank26>.4s
    umlal v<dual_column0>.2d, v<paired_left0>.2s, v<bank27>.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v<bank18>.2d, v<dual_column0>.2d, #52
    ushr v<bank19>.2d, v<dual_column0>.2d, #12
    mul x<lo_product>, x<imag_operand0>, x<combination2>
    umulh x<hi_product>, x<imag_operand0>, x<combination2>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, xzr, xzr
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
    add v<partial>.2d, v<bank18>.2d, v<shared>.2d
    cmhi v<generated>.2d, v<bank18>.2d, v<partial>.2d
    sub v<bank18>.2d, v<partial>.2d, v<incoming>.2d
    cmhi v<overflow>.2d, v<partial>.2d, v<bank18>.2d
    orr v<incoming>.16b, v<generated>.16b, v<overflow>.16b
    ext v<rotated_right3>.16b, v<bank27>.16b, v<bank27>.16b, #8
    umull2 v<dual_column1>.2d, v<paired_left3>.4s, v<rotated_right0>.4s
    umlal v<dual_column1>.2d, v<paired_left3>.2s, v<rotated_right0>.2s
    umlal2 v<dual_column1>.2d, v<paired_left2>.4s, v<rotated_right1>.4s
    umlal v<dual_column1>.2d, v<paired_left2>.2s, v<rotated_right1>.2s
    umlal2 v<dual_column1>.2d, v<paired_left1>.4s, v<rotated_right2>.4s
    umlal v<dual_column1>.2d, v<paired_left1>.2s, v<rotated_right2>.2s
    umlal2 v<dual_column1>.2d, v<paired_left0>.4s, v<rotated_right3>.4s
    umlal v<dual_column1>.2d, v<paired_left0>.2s, v<rotated_right3>.2s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v<bank19>.2d, v<dual_column1>.2d, #18
    umull v<dual_column0>.2d, v<paired_left4>.2s, v<bank24>.2s
    umlal2 v<dual_column0>.2d, v<paired_left3>.4s, v<bank24>.4s
    umlal v<dual_column0>.2d, v<paired_left3>.2s, v<bank25>.2s
    umlal2 v<dual_column0>.2d, v<paired_left2>.4s, v<bank25>.4s
    umlal v<dual_column0>.2d, v<paired_left2>.2s, v<bank26>.2s
    umlal2 v<dual_column0>.2d, v<paired_left1>.4s, v<bank26>.4s
    umlal v<dual_column0>.2d, v<paired_left1>.2s, v<bank27>.2s
    umlal2 v<dual_column0>.2d, v<paired_left0>.4s, v<bank27>.4s
    umlal v<dual_column0>.2d, v<paired_left0>.2s, v<bank28>.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v<bank19>.2d, v<dual_column0>.2d, #48
    ushr v<bank20>.2d, v<dual_column0>.2d, #16
    mul x<lo_product>, x<imag_operand0>, x<combination3>
    umulh x<hi_product>, x<imag_operand0>, x<combination3>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, xzr, xzr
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
    add v<partial>.2d, v<bank19>.2d, v<shared>.2d
    cmhi v<generated>.2d, v<bank19>.2d, v<partial>.2d
    sub v<bank19>.2d, v<partial>.2d, v<incoming>.2d
    cmhi v<overflow>.2d, v<partial>.2d, v<bank19>.2d
    orr v<incoming>.16b, v<generated>.16b, v<overflow>.16b
    ext v<rotated_right4>.16b, v<bank28>.16b, v<bank28>.16b, #8
    umull2 v<dual_column1>.2d, v<paired_left4>.4s, v<rotated_right0>.4s
    umlal v<dual_column1>.2d, v<paired_left4>.2s, v<rotated_right0>.2s
    umlal2 v<dual_column1>.2d, v<paired_left3>.4s, v<rotated_right1>.4s
    umlal v<dual_column1>.2d, v<paired_left3>.2s, v<rotated_right1>.2s
    umlal2 v<dual_column1>.2d, v<paired_left2>.4s, v<rotated_right2>.4s
    umlal v<dual_column1>.2d, v<paired_left2>.2s, v<rotated_right2>.2s
    umlal2 v<dual_column1>.2d, v<paired_left1>.4s, v<rotated_right3>.4s
    umlal v<dual_column1>.2d, v<paired_left1>.2s, v<rotated_right3>.2s
    umlal2 v<dual_column1>.2d, v<paired_left0>.4s, v<rotated_right4>.4s
    umlal v<dual_column1>.2d, v<paired_left0>.2s, v<rotated_right4>.2s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v<bank20>.2d, v<dual_column1>.2d, #14
    umull v<dual_column0>.2d, v<paired_left5>.2s, v<bank24>.2s
    umlal2 v<dual_column0>.2d, v<paired_left4>.4s, v<bank24>.4s
    umlal v<dual_column0>.2d, v<paired_left4>.2s, v<bank25>.2s
    umlal2 v<dual_column0>.2d, v<paired_left3>.4s, v<bank25>.4s
    umlal v<dual_column0>.2d, v<paired_left3>.2s, v<bank26>.2s
    umlal2 v<dual_column0>.2d, v<paired_left2>.4s, v<bank26>.4s
    umlal v<dual_column0>.2d, v<paired_left2>.2s, v<bank27>.2s
    umlal2 v<dual_column0>.2d, v<paired_left1>.4s, v<bank27>.4s
    umlal v<dual_column0>.2d, v<paired_left1>.2s, v<bank28>.2s
    umlal2 v<dual_column0>.2d, v<paired_left0>.4s, v<bank28>.4s
    umlal v<dual_column0>.2d, v<paired_left0>.2s, v<bank29>.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v<bank20>.2d, v<dual_column0>.2d, #44
    ushr v<bank21>.2d, v<dual_column0>.2d, #20
    mul x<lo_product>, x<imag_operand0>, x<combination4>
    umulh x<hi_product>, x<imag_operand0>, x<combination4>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, xzr, xzr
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
    add v<partial>.2d, v<bank20>.2d, v<shared>.2d
    cmhi v<generated>.2d, v<bank20>.2d, v<partial>.2d
    sub v<bank20>.2d, v<partial>.2d, v<incoming>.2d
    cmhi v<overflow>.2d, v<partial>.2d, v<bank20>.2d
    orr v<incoming>.16b, v<generated>.16b, v<overflow>.16b
    umull2 v<dual_column1>.2d, v<paired_left5>.4s, v<rotated_right0>.4s
    umlal v<dual_column1>.2d, v<paired_left5>.2s, v<rotated_right0>.2s
    umlal2 v<dual_column1>.2d, v<paired_left4>.4s, v<rotated_right1>.4s
    umlal v<dual_column1>.2d, v<paired_left4>.2s, v<rotated_right1>.2s
    umlal2 v<dual_column1>.2d, v<paired_left3>.4s, v<rotated_right2>.4s
    umlal v<dual_column1>.2d, v<paired_left3>.2s, v<rotated_right2>.2s
    umlal2 v<dual_column1>.2d, v<paired_left2>.4s, v<rotated_right3>.4s
    umlal v<dual_column1>.2d, v<paired_left2>.2s, v<rotated_right3>.2s
    umlal2 v<dual_column1>.2d, v<paired_left1>.4s, v<rotated_right4>.4s
    umlal v<dual_column1>.2d, v<paired_left1>.2s, v<rotated_right4>.2s
    ext v<rotated>.16b, v<bank29>.16b, v<bank29>.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v<bank21>.2d, v<dual_column1>.2d, #10
    umull v<dual_column0>.2d, v<paired_left6>.2s, v<bank24>.2s
    umlal2 v<dual_column0>.2d, v<paired_left5>.4s, v<bank24>.4s
    umlal v<dual_column0>.2d, v<paired_left5>.2s, v<bank25>.2s
    umlal2 v<dual_column0>.2d, v<paired_left4>.4s, v<bank25>.4s
    umlal v<dual_column0>.2d, v<paired_left4>.2s, v<bank26>.2s
    umlal2 v<dual_column0>.2d, v<paired_left3>.4s, v<bank26>.4s
    umlal v<dual_column0>.2d, v<paired_left3>.2s, v<bank27>.2s
    umlal2 v<dual_column0>.2d, v<paired_left2>.4s, v<bank27>.4s
    umlal v<dual_column0>.2d, v<paired_left2>.2s, v<bank28>.2s
    umlal2 v<dual_column0>.2d, v<paired_left1>.4s, v<bank28>.4s
    umlal v<dual_column0>.2d, v<paired_left1>.2s, v<bank29>.2s
    umlal2 v<dual_column0>.2d, v<paired_left0>.4s, v<bank29>.4s
    umlal v<dual_column0>.2d, v<paired_left0>.2s, v<bank30>.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v<bank21>.2d, v<dual_column0>.2d, #40
    ushr v<bank22>.2d, v<dual_column0>.2d, #24
    mul x<lo_product>, x<imag_operand0>, x<combination5>
    umulh x<hi_product>, x<imag_operand0>, x<combination5>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, xzr, xzr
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
    add v<partial>.2d, v<bank21>.2d, v<shared>.2d
    cmhi v<generated>.2d, v<bank21>.2d, v<partial>.2d
    sub v<bank21>.2d, v<partial>.2d, v<incoming>.2d
    cmhi v<overflow>.2d, v<partial>.2d, v<bank21>.2d
    orr v<incoming>.16b, v<generated>.16b, v<overflow>.16b
    umull2 v<dual_column1>.2d, v<paired_left6>.4s, v<rotated_right0>.4s
    umlal v<dual_column1>.2d, v<paired_left6>.2s, v<rotated_right0>.2s
    ext v<rotated>.16b, v<bank25>.16b, v<bank25>.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left5>.2s, v<rotated>.2s
    umlal2 v<dual_column1>.2d, v<paired_left4>.4s, v<rotated_right2>.4s
    umlal v<dual_column1>.2d, v<paired_left4>.2s, v<rotated_right2>.2s
    umlal2 v<dual_column1>.2d, v<paired_left3>.4s, v<rotated_right3>.4s
    umlal v<dual_column1>.2d, v<paired_left3>.2s, v<rotated_right3>.2s
    umlal2 v<dual_column1>.2d, v<paired_left2>.4s, v<rotated_right4>.4s
    umlal v<dual_column1>.2d, v<paired_left2>.2s, v<rotated_right4>.2s
    ext v<rotated>.16b, v<bank29>.16b, v<bank29>.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank30>.16b, v<bank30>.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v<bank22>.2d, v<dual_column1>.2d, #6
    umull v<dual_column0>.2d, v<paired_left7>.2s, v<bank24>.2s
    umlal2 v<dual_column0>.2d, v<paired_left6>.4s, v<bank24>.4s
    umlal v<dual_column0>.2d, v<paired_left6>.2s, v<bank25>.2s
    umlal2 v<dual_column0>.2d, v<paired_left5>.4s, v<bank25>.4s
    umlal v<dual_column0>.2d, v<paired_left5>.2s, v<bank26>.2s
    umlal2 v<dual_column0>.2d, v<paired_left4>.4s, v<bank26>.4s
    umlal v<dual_column0>.2d, v<paired_left4>.2s, v<bank27>.2s
    umlal2 v<dual_column0>.2d, v<paired_left3>.4s, v<bank27>.4s
    umlal v<dual_column0>.2d, v<paired_left3>.2s, v<bank28>.2s
    umlal2 v<dual_column0>.2d, v<paired_left2>.4s, v<bank28>.4s
    umlal v<dual_column0>.2d, v<paired_left2>.2s, v<bank29>.2s
    umlal2 v<dual_column0>.2d, v<paired_left1>.4s, v<bank29>.4s
    umlal v<dual_column0>.2d, v<paired_left1>.2s, v<bank30>.2s
    umlal2 v<dual_column0>.2d, v<paired_left0>.4s, v<bank30>.4s
    umlal v<dual_column0>.2d, v<paired_left0>.2s, v<bank31>.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v<bank22>.2d, v<dual_column0>.2d, #36
    ushr v<bank23>.2d, v<dual_column0>.2d, #28
    mul x<lo_product>, x<imag_operand0>, x<combination6>
    umulh x<hi_product>, x<imag_operand0>, x<combination6>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, xzr, xzr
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
    add v<partial>.2d, v<bank22>.2d, v<shared>.2d
    cmhi v<generated>.2d, v<bank22>.2d, v<partial>.2d
    sub v<bank22>.2d, v<partial>.2d, v<incoming>.2d
    cmhi v<overflow>.2d, v<partial>.2d, v<bank22>.2d
    orr v<incoming>.16b, v<generated>.16b, v<overflow>.16b
    ext v<rotated>.16b, v<bank24>.16b, v<bank24>.16b, #8
    umull2 v<dual_column1>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank25>.16b, v<bank25>.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank26>.16b, v<bank26>.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left5>.2s, v<rotated>.2s
    umlal2 v<dual_column1>.2d, v<paired_left4>.4s, v<rotated_right3>.4s
    umlal v<dual_column1>.2d, v<paired_left4>.2s, v<rotated_right3>.2s
    umlal2 v<dual_column1>.2d, v<paired_left3>.4s, v<rotated_right4>.4s
    umlal v<dual_column1>.2d, v<paired_left3>.2s, v<rotated_right4>.2s
    ext v<rotated>.16b, v<bank29>.16b, v<bank29>.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank30>.16b, v<bank30>.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank31>.16b, v<bank31>.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v<bank23>.2d, v<dual_column1>.2d, #2
    umull v<dual_column0>.2d, v<paired_left8>.2s, v<bank24>.2s
    umlal2 v<dual_column0>.2d, v<paired_left7>.4s, v<bank24>.4s
    umlal v<dual_column0>.2d, v<paired_left7>.2s, v<bank25>.2s
    umlal2 v<dual_column0>.2d, v<paired_left6>.4s, v<bank25>.4s
    umlal v<dual_column0>.2d, v<paired_left6>.2s, v<bank26>.2s
    umlal2 v<dual_column0>.2d, v<paired_left5>.4s, v<bank26>.4s
    umlal v<dual_column0>.2d, v<paired_left5>.2s, v<bank27>.2s
    umlal2 v<dual_column0>.2d, v<paired_left4>.4s, v<bank27>.4s
    umlal v<dual_column0>.2d, v<paired_left4>.2s, v<bank28>.2s
    umlal2 v<dual_column0>.2d, v<paired_left3>.4s, v<bank28>.4s
    umlal v<dual_column0>.2d, v<paired_left3>.2s, v<bank29>.2s
    umlal2 v<dual_column0>.2d, v<paired_left2>.4s, v<bank29>.4s
    umlal v<dual_column0>.2d, v<paired_left2>.2s, v<bank30>.2s
    umlal2 v<dual_column0>.2d, v<paired_left1>.4s, v<bank30>.4s
    umlal v<dual_column0>.2d, v<paired_left1>.2s, v<bank31>.2s
    umlal2 v<dual_column0>.2d, v<paired_left0>.4s, v<bank31>.4s
    umlal v<dual_column0>.2d, v<paired_left0>.2s, v<paired_right_top>.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v<bank23>.2d, v<dual_column0>.2d, #32
    ext v<rotated>.16b, v<bank24>.16b, v<bank24>.16b, #8
    umull v<dual_column1>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank25>.16b, v<bank25>.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank26>.16b, v<bank26>.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left6>.2s, v<rotated>.2s
    umlal2 v<dual_column1>.2d, v<paired_left5>.4s, v<rotated_right3>.4s
    umlal v<dual_column1>.2d, v<paired_left5>.2s, v<rotated_right3>.2s
    umlal2 v<dual_column1>.2d, v<paired_left4>.4s, v<rotated_right4>.4s
    umlal v<dual_column1>.2d, v<paired_left4>.2s, v<rotated_right4>.2s
    ext v<rotated>.16b, v<bank29>.16b, v<bank29>.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank30>.16b, v<bank30>.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank31>.16b, v<bank31>.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left0>.4s, v<rotated>.4s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v<bank23>.2d, v<dual_column1>.2d, #62
    ushr v<bank24>.2d, v<dual_column1>.2d, #2
    mul x<lo_product>, x<imag_operand0>, x<combination7>
    umulh x<hi_product>, x<imag_operand0>, x<combination7>
    adds x<column1>, x<column1>, x<lo_product>
    adc x<column2>, x<column2>, x<hi_product>
    mul x<lo_product>, x<imag_operand7>, x<combination0>
    umulh x<hi_product>, x<imag_operand7>, x<combination0>
    adds x<column1>, x<column1>, x<lo_product>
    adc x<column2>, x<column2>, x<hi_product>
    mul x<lo_product>, x<imag_operand1>, x<combination6>
    umulh x<hi_product>, x<imag_operand1>, x<combination6>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, xzr, xzr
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
    dup v<shared>.2d, x<column1>
    add v<partial>.2d, v<bank23>.2d, v<shared>.2d
    cmhi v<generated>.2d, v<bank23>.2d, v<partial>.2d
    sub v<bank23>.2d, v<partial>.2d, v<incoming>.2d
    cmhi v<overflow>.2d, v<partial>.2d, v<bank23>.2d
    orr v<incoming>.16b, v<generated>.16b, v<overflow>.16b
    umull v<dual_column0>.2d, v<paired_left8>.2s, v<bank25>.2s
    umlal2 v<dual_column0>.2d, v<paired_left7>.4s, v<bank25>.4s
    umlal v<dual_column0>.2d, v<paired_left7>.2s, v<bank26>.2s
    umlal2 v<dual_column0>.2d, v<paired_left6>.4s, v<bank26>.4s
    umlal v<dual_column0>.2d, v<paired_left6>.2s, v<bank27>.2s
    umlal2 v<dual_column0>.2d, v<paired_left5>.4s, v<bank27>.4s
    umlal v<dual_column0>.2d, v<paired_left5>.2s, v<bank28>.2s
    umlal2 v<dual_column0>.2d, v<paired_left4>.4s, v<bank28>.4s
    umlal v<dual_column0>.2d, v<paired_left4>.2s, v<bank29>.2s
    umlal2 v<dual_column0>.2d, v<paired_left3>.4s, v<bank29>.4s
    umlal v<dual_column0>.2d, v<paired_left3>.2s, v<bank30>.2s
    umlal2 v<dual_column0>.2d, v<paired_left2>.4s, v<bank30>.4s
    umlal v<dual_column0>.2d, v<paired_left2>.2s, v<bank31>.2s
    umlal2 v<dual_column0>.2d, v<paired_left1>.4s, v<bank31>.4s
    umlal v<dual_column0>.2d, v<paired_left1>.2s, v<paired_right_top>.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v<bank24>.2d, v<dual_column0>.2d, #28
    ext v<rotated_right5>.16b, v<bank29>.16b, v<bank29>.16b, #8
    ext v<rotated>.16b, v<bank25>.16b, v<bank25>.16b, #8
    umull v<dual_column1>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank26>.16b, v<bank26>.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left7>.2s, v<rotated>.2s
    umlal2 v<dual_column1>.2d, v<paired_left6>.4s, v<rotated_right3>.4s
    umlal v<dual_column1>.2d, v<paired_left6>.2s, v<rotated_right3>.2s
    umlal2 v<dual_column1>.2d, v<paired_left5>.4s, v<rotated_right4>.4s
    umlal v<dual_column1>.2d, v<paired_left5>.2s, v<rotated_right4>.2s
    umlal2 v<dual_column1>.2d, v<paired_left4>.4s, v<rotated_right5>.4s
    umlal v<dual_column1>.2d, v<paired_left4>.2s, v<rotated_right5>.2s
    ext v<rotated>.16b, v<bank30>.16b, v<bank30>.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank31>.16b, v<bank31>.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left1>.4s, v<rotated>.4s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v<bank24>.2d, v<dual_column1>.2d, #58
    ushr v<bank25>.2d, v<dual_column1>.2d, #6
    mul x<lo_product>, x<imag_operand1>, x<combination7>
    umulh x<hi_product>, x<imag_operand1>, x<combination7>
    adds x<column2>, x<column2>, x<lo_product>
    adc x<column0>, x<column0>, x<hi_product>
    mul x<lo_product>, x<imag_operand7>, x<combination1>
    umulh x<hi_product>, x<imag_operand7>, x<combination1>
    adds x<column2>, x<column2>, x<lo_product>
    adc x<column0>, x<column0>, x<hi_product>
    mul x<lo_product>, x<imag_operand2>, x<combination6>
    umulh x<hi_product>, x<imag_operand2>, x<combination6>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, xzr, xzr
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
    dup v<shared>.2d, x<column2>
    add v<partial>.2d, v<bank24>.2d, v<shared>.2d
    cmhi v<generated>.2d, v<bank24>.2d, v<partial>.2d
    sub v<bank24>.2d, v<partial>.2d, v<incoming>.2d
    cmhi v<overflow>.2d, v<partial>.2d, v<bank24>.2d
    orr v<incoming>.16b, v<generated>.16b, v<overflow>.16b
    umull v<dual_column0>.2d, v<paired_left8>.2s, v<bank26>.2s
    umlal2 v<dual_column0>.2d, v<paired_left7>.4s, v<bank26>.4s
    umlal v<dual_column0>.2d, v<paired_left7>.2s, v<bank27>.2s
    umlal2 v<dual_column0>.2d, v<paired_left6>.4s, v<bank27>.4s
    umlal v<dual_column0>.2d, v<paired_left6>.2s, v<bank28>.2s
    umlal2 v<dual_column0>.2d, v<paired_left5>.4s, v<bank28>.4s
    umlal v<dual_column0>.2d, v<paired_left5>.2s, v<bank29>.2s
    umlal2 v<dual_column0>.2d, v<paired_left4>.4s, v<bank29>.4s
    umlal v<dual_column0>.2d, v<paired_left4>.2s, v<bank30>.2s
    umlal2 v<dual_column0>.2d, v<paired_left3>.4s, v<bank30>.4s
    umlal v<dual_column0>.2d, v<paired_left3>.2s, v<bank31>.2s
    umlal2 v<dual_column0>.2d, v<paired_left2>.4s, v<bank31>.4s
    umlal v<dual_column0>.2d, v<paired_left2>.2s, v<paired_right_top>.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v<bank25>.2d, v<dual_column0>.2d, #24
    ext v<rotated_right6>.16b, v<bank30>.16b, v<bank30>.16b, #8
    ext v<rotated>.16b, v<bank26>.16b, v<bank26>.16b, #8
    umull v<dual_column1>.2d, v<paired_left8>.2s, v<rotated>.2s
    umlal2 v<dual_column1>.2d, v<paired_left7>.4s, v<rotated_right3>.4s
    umlal v<dual_column1>.2d, v<paired_left7>.2s, v<rotated_right3>.2s
    umlal2 v<dual_column1>.2d, v<paired_left6>.4s, v<rotated_right4>.4s
    umlal v<dual_column1>.2d, v<paired_left6>.2s, v<rotated_right4>.2s
    umlal2 v<dual_column1>.2d, v<paired_left5>.4s, v<rotated_right5>.4s
    umlal v<dual_column1>.2d, v<paired_left5>.2s, v<rotated_right5>.2s
    umlal2 v<dual_column1>.2d, v<paired_left4>.4s, v<rotated_right6>.4s
    umlal v<dual_column1>.2d, v<paired_left4>.2s, v<rotated_right6>.2s
    ext v<rotated>.16b, v<bank31>.16b, v<bank31>.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left2>.4s, v<rotated>.4s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v<bank25>.2d, v<dual_column1>.2d, #54
    ushr v<bank26>.2d, v<dual_column1>.2d, #10
    mul x<lo_product>, x<imag_operand2>, x<combination7>
    umulh x<hi_product>, x<imag_operand2>, x<combination7>
    adds x<column0>, x<column0>, x<lo_product>
    adc x<column1>, x<column1>, x<hi_product>
    mul x<lo_product>, x<imag_operand7>, x<combination2>
    umulh x<hi_product>, x<imag_operand7>, x<combination2>
    adds x<column0>, x<column0>, x<lo_product>
    adc x<column1>, x<column1>, x<hi_product>
    mul x<lo_product>, x<imag_operand3>, x<combination6>
    umulh x<hi_product>, x<imag_operand3>, x<combination6>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, xzr, xzr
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
    dup v<shared>.2d, x<column0>
    add v<partial>.2d, v<bank25>.2d, v<shared>.2d
    cmhi v<generated>.2d, v<bank25>.2d, v<partial>.2d
    sub v<bank25>.2d, v<partial>.2d, v<incoming>.2d
    cmhi v<overflow>.2d, v<partial>.2d, v<bank25>.2d
    orr v<incoming>.16b, v<generated>.16b, v<overflow>.16b
    umull v<dual_column0>.2d, v<paired_left8>.2s, v<bank27>.2s
    umlal2 v<dual_column0>.2d, v<paired_left7>.4s, v<bank27>.4s
    umlal v<dual_column0>.2d, v<paired_left7>.2s, v<bank28>.2s
    umlal2 v<dual_column0>.2d, v<paired_left6>.4s, v<bank28>.4s
    umlal v<dual_column0>.2d, v<paired_left6>.2s, v<bank29>.2s
    umlal2 v<dual_column0>.2d, v<paired_left5>.4s, v<bank29>.4s
    umlal v<dual_column0>.2d, v<paired_left5>.2s, v<bank30>.2s
    umlal2 v<dual_column0>.2d, v<paired_left4>.4s, v<bank30>.4s
    umlal v<dual_column0>.2d, v<paired_left4>.2s, v<bank31>.2s
    umlal2 v<dual_column0>.2d, v<paired_left3>.4s, v<bank31>.4s
    umlal v<dual_column0>.2d, v<paired_left3>.2s, v<paired_right_top>.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v<bank26>.2d, v<dual_column0>.2d, #20
    ext v<rotated_right7>.16b, v<bank31>.16b, v<bank31>.16b, #8
    ext v<rotated>.16b, v<bank27>.16b, v<bank27>.16b, #8
    umull v<dual_column1>.2d, v<paired_left8>.2s, v<rotated>.2s
    umlal2 v<dual_column1>.2d, v<paired_left7>.4s, v<rotated_right4>.4s
    umlal v<dual_column1>.2d, v<paired_left7>.2s, v<rotated_right4>.2s
    umlal2 v<dual_column1>.2d, v<paired_left6>.4s, v<rotated_right5>.4s
    umlal v<dual_column1>.2d, v<paired_left6>.2s, v<rotated_right5>.2s
    umlal2 v<dual_column1>.2d, v<paired_left5>.4s, v<rotated_right6>.4s
    umlal v<dual_column1>.2d, v<paired_left5>.2s, v<rotated_right6>.2s
    umlal2 v<dual_column1>.2d, v<paired_left4>.4s, v<rotated_right7>.4s
    umlal v<dual_column1>.2d, v<paired_left4>.2s, v<rotated_right7>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left3>.4s, v<rotated>.4s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v<bank26>.2d, v<dual_column1>.2d, #50
    ushr v<bank27>.2d, v<dual_column1>.2d, #14
    mul x<lo_product>, x<imag_operand3>, x<combination7>
    umulh x<hi_product>, x<imag_operand3>, x<combination7>
    adds x<column1>, x<column1>, x<lo_product>
    adc x<column2>, x<column2>, x<hi_product>
    mul x<lo_product>, x<imag_operand7>, x<combination3>
    umulh x<hi_product>, x<imag_operand7>, x<combination3>
    adds x<column1>, x<column1>, x<lo_product>
    adc x<column2>, x<column2>, x<hi_product>
    mul x<lo_product>, x<imag_operand4>, x<combination6>
    umulh x<hi_product>, x<imag_operand4>, x<combination6>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, xzr, xzr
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
    dup v<shared>.2d, x<column1>
    add v<partial>.2d, v<bank26>.2d, v<shared>.2d
    cmhi v<generated>.2d, v<bank26>.2d, v<partial>.2d
    sub v<bank26>.2d, v<partial>.2d, v<incoming>.2d
    cmhi v<overflow>.2d, v<partial>.2d, v<bank26>.2d
    orr v<incoming>.16b, v<generated>.16b, v<overflow>.16b
    umull v<dual_column0>.2d, v<paired_left8>.2s, v<bank28>.2s
    umlal2 v<dual_column0>.2d, v<paired_left7>.4s, v<bank28>.4s
    umlal v<dual_column0>.2d, v<paired_left7>.2s, v<bank29>.2s
    umlal2 v<dual_column0>.2d, v<paired_left6>.4s, v<bank29>.4s
    umlal v<dual_column0>.2d, v<paired_left6>.2s, v<bank30>.2s
    umlal2 v<dual_column0>.2d, v<paired_left5>.4s, v<bank30>.4s
    umlal v<dual_column0>.2d, v<paired_left5>.2s, v<bank31>.2s
    umlal2 v<dual_column0>.2d, v<paired_left4>.4s, v<bank31>.4s
    umlal v<dual_column0>.2d, v<paired_left4>.2s, v<paired_right_top>.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v<bank27>.2d, v<dual_column0>.2d, #16
    umull v<dual_column1>.2d, v<paired_left8>.2s, v<rotated_right4>.2s
    umlal2 v<dual_column1>.2d, v<paired_left7>.4s, v<rotated_right5>.4s
    umlal v<dual_column1>.2d, v<paired_left7>.2s, v<rotated_right5>.2s
    umlal2 v<dual_column1>.2d, v<paired_left6>.4s, v<rotated_right6>.4s
    umlal v<dual_column1>.2d, v<paired_left6>.2s, v<rotated_right6>.2s
    umlal2 v<dual_column1>.2d, v<paired_left5>.4s, v<rotated_right7>.4s
    umlal v<dual_column1>.2d, v<paired_left5>.2s, v<rotated_right7>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left4>.4s, v<rotated>.4s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v<bank27>.2d, v<dual_column1>.2d, #46
    ushr v<bank28>.2d, v<dual_column1>.2d, #18
    mul x<lo_product>, x<imag_operand4>, x<combination7>
    umulh x<hi_product>, x<imag_operand4>, x<combination7>
    adds x<column2>, x<column2>, x<lo_product>
    adc x<column0>, x<column0>, x<hi_product>
    mul x<lo_product>, x<imag_operand7>, x<combination4>
    umulh x<hi_product>, x<imag_operand7>, x<combination4>
    adds x<column2>, x<column2>, x<lo_product>
    adc x<column0>, x<column0>, x<hi_product>
    mul x<lo_product>, x<imag_operand5>, x<combination6>
    umulh x<hi_product>, x<imag_operand5>, x<combination6>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, xzr, xzr
    mul x<lo_product>, x<imag_operand6>, x<combination5>
    umulh x<hi_product>, x<imag_operand6>, x<combination5>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    dup v<shared>.2d, x<column2>
    add v<partial>.2d, v<bank27>.2d, v<shared>.2d
    cmhi v<generated>.2d, v<bank27>.2d, v<partial>.2d
    sub v<bank27>.2d, v<partial>.2d, v<incoming>.2d
    cmhi v<overflow>.2d, v<partial>.2d, v<bank27>.2d
    orr v<incoming>.16b, v<generated>.16b, v<overflow>.16b
    umull v<dual_column0>.2d, v<paired_left8>.2s, v<bank29>.2s
    umlal2 v<dual_column0>.2d, v<paired_left7>.4s, v<bank29>.4s
    umlal v<dual_column0>.2d, v<paired_left7>.2s, v<bank30>.2s
    umlal2 v<dual_column0>.2d, v<paired_left6>.4s, v<bank30>.4s
    umlal v<dual_column0>.2d, v<paired_left6>.2s, v<bank31>.2s
    umlal2 v<dual_column0>.2d, v<paired_left5>.4s, v<bank31>.4s
    umlal v<dual_column0>.2d, v<paired_left5>.2s, v<paired_right_top>.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v<bank28>.2d, v<dual_column0>.2d, #12
    umull v<dual_column1>.2d, v<paired_left8>.2s, v<rotated_right5>.2s
    umlal2 v<dual_column1>.2d, v<paired_left7>.4s, v<rotated_right6>.4s
    umlal v<dual_column1>.2d, v<paired_left7>.2s, v<rotated_right6>.2s
    umlal2 v<dual_column1>.2d, v<paired_left6>.4s, v<rotated_right7>.4s
    umlal v<dual_column1>.2d, v<paired_left6>.2s, v<rotated_right7>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left5>.4s, v<rotated>.4s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v<bank28>.2d, v<dual_column1>.2d, #42
    ushr v<bank29>.2d, v<dual_column1>.2d, #22
    mul x<lo_product>, x<imag_operand5>, x<combination7>
    umulh x<hi_product>, x<imag_operand5>, x<combination7>
    adds x<column0>, x<column0>, x<lo_product>
    adc x<column1>, x<column1>, x<hi_product>
    mul x<lo_product>, x<imag_operand7>, x<combination5>
    umulh x<hi_product>, x<imag_operand7>, x<combination5>
    adds x<column0>, x<column0>, x<lo_product>
    adc x<column1>, x<column1>, x<hi_product>
    mul x<lo_product>, x<imag_operand6>, x<combination6>
    umulh x<hi_product>, x<imag_operand6>, x<combination6>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, xzr, xzr
    dup v<shared>.2d, x<column0>
    add v<partial>.2d, v<bank28>.2d, v<shared>.2d
    cmhi v<generated>.2d, v<bank28>.2d, v<partial>.2d
    sub v<bank28>.2d, v<partial>.2d, v<incoming>.2d
    cmhi v<overflow>.2d, v<partial>.2d, v<bank28>.2d
    orr v<incoming>.16b, v<generated>.16b, v<overflow>.16b
    umull v<dual_column0>.2d, v<paired_left8>.2s, v<bank30>.2s
    umlal2 v<dual_column0>.2d, v<paired_left7>.4s, v<bank30>.4s
    umlal v<dual_column0>.2d, v<paired_left7>.2s, v<bank31>.2s
    umlal2 v<dual_column0>.2d, v<paired_left6>.4s, v<bank31>.4s
    umlal v<dual_column0>.2d, v<paired_left6>.2s, v<paired_right_top>.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v<bank29>.2d, v<dual_column0>.2d, #8
    umull v<dual_column1>.2d, v<paired_left8>.2s, v<rotated_right6>.2s
    umlal2 v<dual_column1>.2d, v<paired_left7>.4s, v<rotated_right7>.4s
    umlal v<dual_column1>.2d, v<paired_left7>.2s, v<rotated_right7>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left6>.4s, v<rotated>.4s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v<bank29>.2d, v<dual_column1>.2d, #38
    ushr v<bank30>.2d, v<dual_column1>.2d, #26
    mul x<lo_product>, x<imag_operand6>, x<combination7>
    umulh x<hi_product>, x<imag_operand6>, x<combination7>
    adds x<column1>, x<column1>, x<lo_product>
    adc x<column2>, x<column2>, x<hi_product>
    mul x<lo_product>, x<imag_operand7>, x<combination6>
    umulh x<hi_product>, x<imag_operand7>, x<combination6>
    adds x<column1>, x<column1>, x<lo_product>
    adc x<column2>, x<column2>, x<hi_product>
    dup v<shared>.2d, x<column1>
    add v<partial>.2d, v<bank29>.2d, v<shared>.2d
    cmhi v<generated>.2d, v<bank29>.2d, v<partial>.2d
    sub v<bank29>.2d, v<partial>.2d, v<incoming>.2d
    cmhi v<overflow>.2d, v<partial>.2d, v<bank29>.2d
    orr v<incoming>.16b, v<generated>.16b, v<overflow>.16b
    umull v<dual_column0>.2d, v<paired_left8>.2s, v<bank31>.2s
    umlal2 v<dual_column0>.2d, v<paired_left7>.4s, v<bank31>.4s
    umlal v<dual_column0>.2d, v<paired_left7>.2s, v<paired_right_top>.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v<bank30>.2d, v<dual_column0>.2d, #4
    umull v<dual_column1>.2d, v<paired_left8>.2s, v<rotated_right7>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left7>.4s, v<rotated>.4s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v<bank30>.2d, v<dual_column1>.2d, #34
    mul x<lo_product>, x<imag_operand7>, x<combination7>
    umulh x<hi_product>, x<imag_operand7>, x<combination7>
    adds x<column2>, x<column2>, x<lo_product>
    adc x<column0>, xzr, x<hi_product>
    dup v<shared>.2d, x<column2>
    add v<partial>.2d, v<bank30>.2d, v<shared>.2d
    cmhi v<generated>.2d, v<bank30>.2d, v<partial>.2d
    sub v<bank30>.2d, v<partial>.2d, v<incoming>.2d
    cmhi v<overflow>.2d, v<partial>.2d, v<bank30>.2d
    orr v<incoming>.16b, v<generated>.16b, v<overflow>.16b
    umull v<dual_column0>.2d, v<paired_left8>.2s, v<paired_right_top>.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    orr v<bank31>.16b, v<dual_column0>.16b, v<dual_column0>.16b
    dup v<shared>.2d, x<column0>
    add v<partial>.2d, v<bank31>.2d, v<shared>.2d
    sub v<bank31>.2d, v<partial>.2d, v<incoming>.2d
    movi v<mask18>.16b, #255
    ushr v<mask18>.4s, v<mask18>.4s, #14
    ushr v<aligned>.2d, v<bank30>.2d, #52
    sli v<aligned>.2d, v<bank31>.2d, #12
    orr v<bank31>.16b, v<aligned>.16b, v<aligned>.16b
    and v<s7>.16b, v<bank31>.16b, v<mask18>.16b
    usra v<s7>.4s, v<bank31>.4s, #18
    ushr v<aligned>.2d, v<bank29>.2d, #52
    sli v<aligned>.2d, v<bank30>.2d, #12
    orr v<bank30>.16b, v<aligned>.16b, v<aligned>.16b
    and v<s6>.16b, v<bank30>.16b, v<mask18>.16b
    usra v<s6>.4s, v<bank30>.4s, #18
    ushr v<aligned>.2d, v<bank28>.2d, #52
    sli v<aligned>.2d, v<bank29>.2d, #12
    orr v<bank29>.16b, v<aligned>.16b, v<aligned>.16b
    and v<s5>.16b, v<bank29>.16b, v<mask18>.16b
    usra v<s5>.4s, v<bank29>.4s, #18
    ushr v<aligned>.2d, v<bank27>.2d, #52
    sli v<aligned>.2d, v<bank28>.2d, #12
    orr v<bank28>.16b, v<aligned>.16b, v<aligned>.16b
    and v<s4>.16b, v<bank28>.16b, v<mask18>.16b
    usra v<s4>.4s, v<bank28>.4s, #18
    ushr v<aligned>.2d, v<bank26>.2d, #52
    sli v<aligned>.2d, v<bank27>.2d, #12
    orr v<bank27>.16b, v<aligned>.16b, v<aligned>.16b
    and v<s3>.16b, v<bank27>.16b, v<mask18>.16b
    usra v<s3>.4s, v<bank27>.4s, #18
    ushr v<aligned>.2d, v<bank25>.2d, #52
    sli v<aligned>.2d, v<bank26>.2d, #12
    orr v<bank26>.16b, v<aligned>.16b, v<aligned>.16b
    and v<s2>.16b, v<bank26>.16b, v<mask18>.16b
    usra v<s2>.4s, v<bank26>.4s, #18
    ushr v<aligned>.2d, v<bank24>.2d, #52
    sli v<aligned>.2d, v<bank25>.2d, #12
    orr v<bank25>.16b, v<aligned>.16b, v<aligned>.16b
    and v<s1>.16b, v<bank25>.16b, v<mask18>.16b
    usra v<s1>.4s, v<bank25>.4s, #18
    ushr v<aligned>.2d, v<bank23>.2d, #52
    sli v<aligned>.2d, v<bank24>.2d, #12
    orr v<bank24>.16b, v<aligned>.16b, v<aligned>.16b
    and v<s0>.16b, v<bank24>.16b, v<mask18>.16b
    usra v<s0>.4s, v<bank24>.4s, #18
    movi v<five>.4s, #5
    movi v<two>.4s, #2
    mov x<scalar_bias>, #0x360000
    dup v<bias>.4s, w<scalar_bias>
    ushr v<next>.2d, v<s0>.2d, #32
    sli v<next>.2d, v<s1>.2d, #32
    mls v<s0>.4s, v<next>.4s, v<five>.4s
    ushr v<next>.2d, v<s1>.2d, #32
    sli v<next>.2d, v<s2>.2d, #32
    mls v<s1>.4s, v<next>.4s, v<five>.4s
    ushr v<next>.2d, v<s2>.2d, #32
    sli v<next>.2d, v<s3>.2d, #32
    mls v<s2>.4s, v<next>.4s, v<five>.4s
    ushr v<next>.2d, v<s3>.2d, #32
    sli v<next>.2d, v<s4>.2d, #32
    mls v<s3>.4s, v<next>.4s, v<five>.4s
    ushr v<next>.2d, v<s4>.2d, #32
    sli v<next>.2d, v<s5>.2d, #32
    mls v<s4>.4s, v<next>.4s, v<five>.4s
    ushr v<next>.2d, v<s5>.2d, #32
    sli v<next>.2d, v<s6>.2d, #32
    mls v<s5>.4s, v<next>.4s, v<five>.4s
    ushr v<next>.2d, v<s6>.2d, #32
    sli v<next>.2d, v<s7>.2d, #32
    mls v<s6>.4s, v<next>.4s, v<five>.4s
    ushr v<next>.2d, v<s7>.2d, #32
    mls v<s7>.4s, v<next>.4s, v<five>.4s
    mls v<s0>.4s, v<s1>.4s, v<two>.4s
    add v<positive>.4s, v<s0>.4s, v<bias>.4s
    and v<s0>.16b, v<positive>.16b, v<mask18>.16b
    usra v<s0>.4s, v<positive>.4s, #18
    mls v<s1>.4s, v<s2>.4s, v<two>.4s
    add v<positive>.4s, v<s1>.4s, v<bias>.4s
    and v<s1>.16b, v<positive>.16b, v<mask18>.16b
    usra v<s1>.4s, v<positive>.4s, #18
    mls v<s2>.4s, v<s3>.4s, v<two>.4s
    add v<positive>.4s, v<s2>.4s, v<bias>.4s
    and v<s2>.16b, v<positive>.16b, v<mask18>.16b
    usra v<s2>.4s, v<positive>.4s, #18
    mls v<s3>.4s, v<s4>.4s, v<two>.4s
    add v<positive>.4s, v<s3>.4s, v<bias>.4s
    and v<s3>.16b, v<positive>.16b, v<mask18>.16b
    usra v<s3>.4s, v<positive>.4s, #18
    mls v<s4>.4s, v<s5>.4s, v<two>.4s
    add v<positive>.4s, v<s4>.4s, v<bias>.4s
    and v<s4>.16b, v<positive>.16b, v<mask18>.16b
    usra v<s4>.4s, v<positive>.4s, #18
    mls v<s5>.4s, v<s6>.4s, v<two>.4s
    add v<positive>.4s, v<s5>.4s, v<bias>.4s
    and v<s5>.16b, v<positive>.16b, v<mask18>.16b
    usra v<s5>.4s, v<positive>.4s, #18
    mls v<s6>.4s, v<s7>.4s, v<two>.4s
    add v<positive>.4s, v<s6>.4s, v<bias>.4s
    and v<s6>.16b, v<positive>.16b, v<mask18>.16b
    usra v<s6>.4s, v<positive>.4s, #18
    add v<positive>.4s, v<s7>.4s, v<bias>.4s
    and v<s7>.16b, v<positive>.16b, v<mask18>.16b
    usra v<s7>.4s, v<positive>.4s, #18
    shl v<next>.4s, v<s2>.4s, #2
    add v<s0>.4s, v<s0>.4s, v<next>.4s
    shl v<next>.4s, v<s3>.4s, #2
    add v<s1>.4s, v<s1>.4s, v<next>.4s
    shl v<next>.4s, v<s4>.4s, #2
    add v<s2>.4s, v<s2>.4s, v<next>.4s
    shl v<next>.4s, v<s5>.4s, #2
    add v<s3>.4s, v<s3>.4s, v<next>.4s
    shl v<next>.4s, v<s6>.4s, #2
    add v<s4>.4s, v<s4>.4s, v<next>.4s
    shl v<next>.4s, v<s7>.4s, #2
    add v<s5>.4s, v<s5>.4s, v<next>.4s
    shl v<next>.4s, v<s4>.4s, #4
    add v<s0>.4s, v<s0>.4s, v<next>.4s
    shl v<next>.4s, v<s5>.4s, #4
    add v<s1>.4s, v<s1>.4s, v<next>.4s
    shl v<next>.4s, v<s6>.4s, #4
    add v<s2>.4s, v<s2>.4s, v<next>.4s
    shl v<next>.4s, v<s7>.4s, #4
    add v<s3>.4s, v<s3>.4s, v<next>.4s
    movi v<divisor>.4s, #27
    movz x<scalar_magic>, #0xa130
    movk x<scalar_magic>, #0x4bd, lsl #16
    dup v<magic>.4s, w<scalar_magic>
    movz x<scalar_inverse>, #0xda13
    movk x<scalar_inverse>, #0x684b, lsl #16
    dup v<inverse>.4s, w<scalar_inverse>
    sqdmulh v<floor>.4s, v<s0>.4s, v<magic>.4s
    mls v<s0>.4s, v<floor>.4s, v<divisor>.4s
    umov w<r0>, v<s0>.s[0]
    umov w<r1>, v<s0>.s[2]
    sub v<bank24>.4s, v<bank24>.4s, v<s0>.4s
    mul v<bank24>.4s, v<bank24>.4s, v<inverse>.4s
    sqdmulh v<floor>.4s, v<s1>.4s, v<magic>.4s
    mls v<s1>.4s, v<floor>.4s, v<divisor>.4s
    sub v<bank25>.4s, v<bank25>.4s, v<s1>.4s
    mul v<bank25>.4s, v<bank25>.4s, v<inverse>.4s
    sqdmulh v<floor>.4s, v<s2>.4s, v<magic>.4s
    mls v<s2>.4s, v<floor>.4s, v<divisor>.4s
    sub v<bank26>.4s, v<bank26>.4s, v<s2>.4s
    mul v<bank26>.4s, v<bank26>.4s, v<inverse>.4s
    sqdmulh v<floor>.4s, v<s3>.4s, v<magic>.4s
    mls v<s3>.4s, v<floor>.4s, v<divisor>.4s
    sub v<bank27>.4s, v<bank27>.4s, v<s3>.4s
    mul v<bank27>.4s, v<bank27>.4s, v<inverse>.4s
    sqdmulh v<floor>.4s, v<s4>.4s, v<magic>.4s
    mls v<s4>.4s, v<floor>.4s, v<divisor>.4s
    sub v<bank28>.4s, v<bank28>.4s, v<s4>.4s
    mul v<bank28>.4s, v<bank28>.4s, v<inverse>.4s
    sqdmulh v<floor>.4s, v<s5>.4s, v<magic>.4s
    mls v<s5>.4s, v<floor>.4s, v<divisor>.4s
    sub v<bank29>.4s, v<bank29>.4s, v<s5>.4s
    mul v<bank29>.4s, v<bank29>.4s, v<inverse>.4s
    sqdmulh v<floor>.4s, v<s6>.4s, v<magic>.4s
    mls v<s6>.4s, v<floor>.4s, v<divisor>.4s
    sub v<bank30>.4s, v<bank30>.4s, v<s6>.4s
    mul v<bank30>.4s, v<bank30>.4s, v<inverse>.4s
    sqdmulh v<floor>.4s, v<s7>.4s, v<magic>.4s
    mls v<s7>.4s, v<floor>.4s, v<divisor>.4s
    sub v<bank31>.4s, v<bank31>.4s, v<s7>.4s
    mul v<bank31>.4s, v<bank31>.4s, v<inverse>.4s
    umov x<low0>, v<bank16>.d[0]
    umov x<qword>, v<bank24>.d[0]
    adds x<low0>, x<low0>, x<qword>
    umov x<low1>, v<bank17>.d[0]
    umov x<qword>, v<bank25>.d[0]
    adcs x<low1>, x<low1>, x<qword>
    umov x<low2>, v<bank18>.d[0]
    umov x<qword>, v<bank26>.d[0]
    adcs x<low2>, x<low2>, x<qword>
    umov x<low3>, v<bank19>.d[0]
    umov x<qword>, v<bank27>.d[0]
    adcs x<low3>, x<low3>, x<qword>
    umov x<low4>, v<bank20>.d[0]
    umov x<qword>, v<bank28>.d[0]
    adcs x<low4>, x<low4>, x<qword>
    umov x<low5>, v<bank21>.d[0]
    umov x<qword>, v<bank29>.d[0]
    adcs x<low5>, x<low5>, x<qword>
    umov x<low6>, v<bank22>.d[0]
    umov x<qword>, v<bank30>.d[0]
    adcs x<low6>, x<low6>, x<qword>
    umov x<low7>, v<bank23>.d[0]
    umov x<qword>, v<bank31>.d[0]
    and x<low7>, x<low7>, #0xfffffffffffff
    orr x<low7>, x<low7>, x<r0>, lsl #52
    adc x<low7>, x<low7>, x<qword>
    lsr x<units>, x<low7>, #52
    add x<nine>, x<units>, x<units>, lsl #3
    add x<nineteen>, x<units>, x<nine>, lsl #1
    lsr x<count>, x<nineteen>, #9
    mov x<modulus_top>, #0x1b0000000000000
    msub x<low7>, x<count>, x<modulus_top>, x<low7>
    add x<count>, x<count>, #1
    adds x<low0>, x<low0>, x<count>
    adcs x<low1>, x<low1>, xzr
    adcs x<low2>, x<low2>, xzr
    adcs x<low3>, x<low3>, xzr
    adcs x<low4>, x<low4>, xzr
    adcs x<low5>, x<low5>, xzr
    adcs x<low6>, x<low6>, xzr
    adc x<low7>, x<low7>, xzr
    cmp x<low7>, x<modulus_top>
    csel x<correction>, x<modulus_top>, xzr, cs
    sbcs x<low0>, x<low0>, xzr
    sbcs x<low1>, x<low1>, xzr
    sbcs x<low2>, x<low2>, xzr
    sbcs x<low3>, x<low3>, xzr
    sbcs x<low4>, x<low4>, xzr
    sbcs x<low5>, x<low5>, xzr
    sbcs x<low6>, x<low6>, xzr
    sbc x<low7>, x<low7>, xzr
    sub x<low7>, x<low7>, x<correction>
    stp x<low0>, x<low1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<low2>, x<low3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<low4>, x<low5>, [x0, #32] // @slothy:writes=[field_buffers]
    stp x<low6>, x<low7>, [x0, #48] // @slothy:writes=[field_buffers]
    umov x<low0>, v<bank16>.d[1]
    umov x<qword>, v<bank24>.d[1]
    adds x<low0>, x<low0>, x<qword>
    umov x<low1>, v<bank17>.d[1]
    umov x<qword>, v<bank25>.d[1]
    adcs x<low1>, x<low1>, x<qword>
    umov x<low2>, v<bank18>.d[1]
    umov x<qword>, v<bank26>.d[1]
    adcs x<low2>, x<low2>, x<qword>
    umov x<low3>, v<bank19>.d[1]
    umov x<qword>, v<bank27>.d[1]
    adcs x<low3>, x<low3>, x<qword>
    umov x<low4>, v<bank20>.d[1]
    umov x<qword>, v<bank28>.d[1]
    adcs x<low4>, x<low4>, x<qword>
    umov x<low5>, v<bank21>.d[1]
    umov x<qword>, v<bank29>.d[1]
    adcs x<low5>, x<low5>, x<qword>
    umov x<low6>, v<bank22>.d[1]
    umov x<qword>, v<bank30>.d[1]
    adcs x<low6>, x<low6>, x<qword>
    umov x<low7>, v<bank23>.d[1]
    umov x<qword>, v<bank31>.d[1]
    and x<low7>, x<low7>, #0xfffffffffffff
    orr x<low7>, x<low7>, x<r1>, lsl #52
    adc x<low7>, x<low7>, x<qword>
    lsr x<units>, x<low7>, #52
    add x<nine>, x<units>, x<units>, lsl #3
    add x<nineteen>, x<units>, x<nine>, lsl #1
    lsr x<count>, x<nineteen>, #9
    mov x<modulus_top>, #0x1b0000000000000
    msub x<low7>, x<count>, x<modulus_top>, x<low7>
    add x<count>, x<count>, #1
    adds x<low0>, x<low0>, x<count>
    adcs x<low1>, x<low1>, xzr
    adcs x<low2>, x<low2>, xzr
    adcs x<low3>, x<low3>, xzr
    adcs x<low4>, x<low4>, xzr
    adcs x<low5>, x<low5>, xzr
    adcs x<low6>, x<low6>, xzr
    adc x<low7>, x<low7>, xzr
    cmp x<low7>, x<modulus_top>
    csel x<correction>, x<modulus_top>, xzr, cs
    sbcs x<low0>, x<low0>, xzr
    sbcs x<low1>, x<low1>, xzr
    sbcs x<low2>, x<low2>, xzr
    sbcs x<low3>, x<low3>, xzr
    sbcs x<low4>, x<low4>, xzr
    sbcs x<low5>, x<low5>, xzr
    sbcs x<low6>, x<low6>, xzr
    sbc x<low7>, x<low7>, xzr
    sub x<low7>, x<low7>, x<correction>
    stp x<low0>, x<low1>, [x0, #64] // @slothy:writes=[field_buffers]
    stp x<low2>, x<low3>, [x0, #80] // @slothy:writes=[field_buffers]
    stp x<low4>, x<low5>, [x0, #96] // @slothy:writes=[field_buffers]
    stp x<low6>, x<low7>, [x0, #112] // @slothy:writes=[field_buffers]
slothy_zone0_end:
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
