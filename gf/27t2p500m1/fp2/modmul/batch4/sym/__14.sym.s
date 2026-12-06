// @id: gf_fp2_4x_27t2p500m1_xp2a1_modmul__14
// @tags: fp2, batch, radix30, packed-straight, fmov-pack
// @parent: gf_fp2_4x_27t2p500m1_xp2a1_modmul__12
// @note: Reuse the packed scan's low-word registers for the next left operand across all three transitions of a straight-line batch.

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
slothy_zone0_begin:
    movi v<radix_mask>.16b, #255
    ushr v<radix_mask>.4s, v<radix_mask>.4s, #2
    movi v<pack_zero>.16b, #0
    movz x<top_digit>, #0xffff
    movk x<top_digit>, #0x1af, lsl #16
    movi v<short_bias>.16b, #0
    ins v<short_bias>.s[0], w<top_digit>
    ldp q16, q17, [x1, #0] // @slothy:reads=[field_slot0]
    ldp q18, q19, [x1, #32] // @slothy:reads=[field_slot0]
    ext v<upper>.16b, v16.16b, v16.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v16.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v24.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v16.16b, v17.16b, #15
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v26.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v17.16b, v18.16b, #14
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v28.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v18.16b, v19.16b, #13
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v30.16b, v<digits>.16b, v<radix_mask>.16b
    ext v20.16b, v19.16b, v<pack_zero>.16b, #12
    ldp q16, q17, [x1, #64] // @slothy:reads=[field_slot0]
    ldp q18, q19, [x1, #96] // @slothy:reads=[field_slot0]
    ext v<upper>.16b, v16.16b, v16.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v16.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v25.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v16.16b, v17.16b, #15
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v27.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v17.16b, v18.16b, #14
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v29.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v18.16b, v19.16b, #13
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v31.16b, v<digits>.16b, v<radix_mask>.16b
    ext v21.16b, v19.16b, v<pack_zero>.16b, #12
    sub v<minus>.4s, v24.4s, v25.4s
    add v<minus>.4s, v<minus>.4s, v<radix_mask>.4s
    add v<plus>.4s, v24.4s, v25.4s
    ushr v<minus_carry0>.4s, v<minus>.4s, #30
    and v<minus>.16b, v<minus>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<pack_zero>.16b, v<minus_carry0>.16b, #12
    add v24.4s, v<minus>.4s, v<incoming>.4s
    ushr v<plus_carry0>.4s, v<plus>.4s, #30
    and v<plus>.16b, v<plus>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<pack_zero>.16b, v<plus_carry0>.16b, #12
    add v25.4s, v<plus>.4s, v<incoming>.4s
    zip1 v<paired_left0>.4s, v24.4s, v25.4s
    zip2 v<paired_left1>.4s, v24.4s, v25.4s
    sub v<minus>.4s, v26.4s, v27.4s
    add v<minus>.4s, v<minus>.4s, v<radix_mask>.4s
    add v<plus>.4s, v26.4s, v27.4s
    ushr v<minus_carry1>.4s, v<minus>.4s, #30
    and v<minus>.16b, v<minus>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<minus_carry0>.16b, v<minus_carry1>.16b, #12
    add v26.4s, v<minus>.4s, v<incoming>.4s
    ushr v<plus_carry1>.4s, v<plus>.4s, #30
    and v<plus>.16b, v<plus>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<plus_carry0>.16b, v<plus_carry1>.16b, #12
    add v27.4s, v<plus>.4s, v<incoming>.4s
    zip1 v<paired_left2>.4s, v26.4s, v27.4s
    zip2 v<paired_left3>.4s, v26.4s, v27.4s
    sub v<minus>.4s, v28.4s, v29.4s
    add v<minus>.4s, v<minus>.4s, v<radix_mask>.4s
    add v<plus>.4s, v28.4s, v29.4s
    ushr v<minus_carry0>.4s, v<minus>.4s, #30
    and v<minus>.16b, v<minus>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<minus_carry1>.16b, v<minus_carry0>.16b, #12
    add v28.4s, v<minus>.4s, v<incoming>.4s
    ushr v<plus_carry0>.4s, v<plus>.4s, #30
    and v<plus>.16b, v<plus>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<plus_carry1>.16b, v<plus_carry0>.16b, #12
    add v29.4s, v<plus>.4s, v<incoming>.4s
    zip1 v<paired_left4>.4s, v28.4s, v29.4s
    zip2 v<paired_left5>.4s, v28.4s, v29.4s
    sub v<minus>.4s, v30.4s, v31.4s
    add v<minus>.4s, v<minus>.4s, v<radix_mask>.4s
    add v<plus>.4s, v30.4s, v31.4s
    ushr v<minus_carry1>.4s, v<minus>.4s, #30
    and v<minus>.16b, v<minus>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<minus_carry0>.16b, v<minus_carry1>.16b, #12
    add v30.4s, v<minus>.4s, v<incoming>.4s
    ushr v<plus_carry1>.4s, v<plus>.4s, #30
    and v<plus>.16b, v<plus>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<plus_carry0>.16b, v<plus_carry1>.16b, #12
    add v31.4s, v<plus>.4s, v<incoming>.4s
    zip1 v<paired_left6>.4s, v30.4s, v31.4s
    zip2 v<paired_left7>.4s, v30.4s, v31.4s
    sub v<minus>.4s, v20.4s, v21.4s
    add v<minus>.4s, v<minus>.4s, v<short_bias>.4s
    add v<plus>.4s, v20.4s, v21.4s
    ushr v<minus_carry0>.4s, v<minus>.4s, #30
    and v<minus>.16b, v<minus>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<minus_carry1>.16b, v<minus_carry0>.16b, #12
    add v20.4s, v<minus>.4s, v<incoming>.4s
    ushr v<plus_carry0>.4s, v<plus>.4s, #30
    and v<plus>.16b, v<plus>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<plus_carry1>.16b, v<plus_carry0>.16b, #12
    add v21.4s, v<plus>.4s, v<incoming>.4s
    zip1 v<paired_left8>.4s, v20.4s, v21.4s
    ldp q16, q17, [x2, #0] // @slothy:reads=[field_slot0]
    ldp q18, q19, [x2, #32] // @slothy:reads=[field_slot0]
    ext v<upper>.16b, v16.16b, v16.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v16.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v24.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v16.16b, v17.16b, #15
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v26.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v17.16b, v18.16b, #14
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v28.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v18.16b, v19.16b, #13
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v30.16b, v<digits>.16b, v<radix_mask>.16b
    ext v20.16b, v19.16b, v<pack_zero>.16b, #12
    ldp q16, q17, [x2, #64] // @slothy:reads=[field_slot0]
    ldp q18, q19, [x2, #96] // @slothy:reads=[field_slot0]
    ext v<upper>.16b, v16.16b, v16.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v16.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v25.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v16.16b, v17.16b, #15
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v27.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v17.16b, v18.16b, #14
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v29.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v18.16b, v19.16b, #13
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v31.16b, v<digits>.16b, v<radix_mask>.16b
    ext v21.16b, v19.16b, v<pack_zero>.16b, #12
    zip1 v<lower_pair>.4s, v24.4s, v25.4s
    zip2 v25.4s, v24.4s, v25.4s
    orr v24.16b, v<lower_pair>.16b, v<lower_pair>.16b
    zip1 v<lower_pair>.4s, v26.4s, v27.4s
    zip2 v27.4s, v26.4s, v27.4s
    orr v26.16b, v<lower_pair>.16b, v<lower_pair>.16b
    zip1 v<lower_pair>.4s, v28.4s, v29.4s
    zip2 v29.4s, v28.4s, v29.4s
    orr v28.16b, v<lower_pair>.16b, v<lower_pair>.16b
    zip1 v<lower_pair>.4s, v30.4s, v31.4s
    zip2 v31.4s, v30.4s, v31.4s
    orr v30.16b, v<lower_pair>.16b, v<lower_pair>.16b
    zip1 v<paired_right_top>.4s, v20.4s, v21.4s
    ldp x<operand_real0>, x<operand_real1>, [x2, #0] // @slothy:reads=[field_slot0]
    ldp x<operand_real2>, x<operand_real3>, [x2, #16] // @slothy:reads=[field_slot0]
    ldp x<operand_real4>, x<operand_real5>, [x2, #32] // @slothy:reads=[field_slot0]
    ldp x<operand_real6>, x<operand_real7>, [x2, #48] // @slothy:reads=[field_slot0]
    ldp x<operand_imag0>, x<operand_imag1>, [x2, #64] // @slothy:reads=[field_slot0]
    ldp x<operand_imag2>, x<operand_imag3>, [x2, #80] // @slothy:reads=[field_slot0]
    ldp x<operand_imag4>, x<operand_imag5>, [x2, #96] // @slothy:reads=[field_slot0]
    ldp x<operand_imag6>, x<operand_imag7>, [x2, #112] // @slothy:reads=[field_slot0]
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
    ldp x<imag_operand0>, x<imag_operand1>, [x1, #64] // @slothy:reads=[field_slot0]
    ldp x<imag_operand2>, x<imag_operand3>, [x1, #80] // @slothy:reads=[field_slot0]
    ldp x<imag_operand4>, x<imag_operand5>, [x1, #96] // @slothy:reads=[field_slot0]
    ldp x<imag_operand6>, x<imag_operand7>, [x1, #112] // @slothy:reads=[field_slot0]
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
    mul x<lo_product>, x<imag_operand6>, x<combination7>
    umulh x<hi_product>, x<imag_operand6>, x<combination7>
    adds x<column1>, x<column1>, x<lo_product>
    adc x<column2>, x<column2>, x<hi_product>
    mul x<lo_product>, x<imag_operand7>, x<combination6>
    umulh x<hi_product>, x<imag_operand7>, x<combination6>
    adds x<column1>, x<column1>, x<lo_product>
    adc x<column2>, x<column2>, x<hi_product>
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
    mul x<lo_product>, x<imag_operand7>, x<combination7>
    umulh x<hi_product>, x<imag_operand7>, x<combination7>
    adds x<column2>, x<column2>, x<lo_product>
    adc x<column0>, xzr, x<hi_product>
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
    movi v<mask18>.16b, #255
    ushr v<mask18>.4s, v<mask18>.4s, #14
    ushr v<aligned>.2d, v30.2d, #52
    sli v<aligned>.2d, v31.2d, #12
    orr v31.16b, v<aligned>.16b, v<aligned>.16b
    and v<s7>.16b, v31.16b, v<mask18>.16b
    usra v<s7>.4s, v31.4s, #18
    ushr v<aligned>.2d, v29.2d, #52
    sli v<aligned>.2d, v30.2d, #12
    orr v30.16b, v<aligned>.16b, v<aligned>.16b
    and v<s6>.16b, v30.16b, v<mask18>.16b
    usra v<s6>.4s, v30.4s, #18
    ushr v<aligned>.2d, v28.2d, #52
    sli v<aligned>.2d, v29.2d, #12
    orr v29.16b, v<aligned>.16b, v<aligned>.16b
    and v<s5>.16b, v29.16b, v<mask18>.16b
    usra v<s5>.4s, v29.4s, #18
    ushr v<aligned>.2d, v27.2d, #52
    sli v<aligned>.2d, v28.2d, #12
    orr v28.16b, v<aligned>.16b, v<aligned>.16b
    and v<s4>.16b, v28.16b, v<mask18>.16b
    usra v<s4>.4s, v28.4s, #18
    ushr v<aligned>.2d, v26.2d, #52
    sli v<aligned>.2d, v27.2d, #12
    orr v27.16b, v<aligned>.16b, v<aligned>.16b
    and v<s3>.16b, v27.16b, v<mask18>.16b
    usra v<s3>.4s, v27.4s, #18
    ushr v<aligned>.2d, v25.2d, #52
    sli v<aligned>.2d, v26.2d, #12
    orr v26.16b, v<aligned>.16b, v<aligned>.16b
    and v<s2>.16b, v26.16b, v<mask18>.16b
    usra v<s2>.4s, v26.4s, #18
    ushr v<aligned>.2d, v24.2d, #52
    sli v<aligned>.2d, v25.2d, #12
    orr v25.16b, v<aligned>.16b, v<aligned>.16b
    and v<s1>.16b, v25.16b, v<mask18>.16b
    usra v<s1>.4s, v25.4s, #18
    ushr v<aligned>.2d, v23.2d, #52
    sli v<aligned>.2d, v24.2d, #12
    orr v24.16b, v<aligned>.16b, v<aligned>.16b
    and v<s0>.16b, v24.16b, v<mask18>.16b
    usra v<s0>.4s, v24.4s, #18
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
    sub v24.4s, v24.4s, v<s0>.4s
    mul v24.4s, v24.4s, v<inverse>.4s
    sqdmulh v<floor>.4s, v<s1>.4s, v<magic>.4s
    mls v<s1>.4s, v<floor>.4s, v<divisor>.4s
    sub v25.4s, v25.4s, v<s1>.4s
    mul v25.4s, v25.4s, v<inverse>.4s
    sqdmulh v<floor>.4s, v<s2>.4s, v<magic>.4s
    mls v<s2>.4s, v<floor>.4s, v<divisor>.4s
    sub v26.4s, v26.4s, v<s2>.4s
    mul v26.4s, v26.4s, v<inverse>.4s
    sqdmulh v<floor>.4s, v<s3>.4s, v<magic>.4s
    mls v<s3>.4s, v<floor>.4s, v<divisor>.4s
    sub v27.4s, v27.4s, v<s3>.4s
    mul v27.4s, v27.4s, v<inverse>.4s
    sqdmulh v<floor>.4s, v<s4>.4s, v<magic>.4s
    mls v<s4>.4s, v<floor>.4s, v<divisor>.4s
    sub v28.4s, v28.4s, v<s4>.4s
    mul v28.4s, v28.4s, v<inverse>.4s
    sqdmulh v<floor>.4s, v<s5>.4s, v<magic>.4s
    mls v<s5>.4s, v<floor>.4s, v<divisor>.4s
    sub v29.4s, v29.4s, v<s5>.4s
    mul v29.4s, v29.4s, v<inverse>.4s
    sqdmulh v<floor>.4s, v<s6>.4s, v<magic>.4s
    mls v<s6>.4s, v<floor>.4s, v<divisor>.4s
    sub v30.4s, v30.4s, v<s6>.4s
    mul v30.4s, v30.4s, v<inverse>.4s
    sqdmulh v<floor>.4s, v<s7>.4s, v<magic>.4s
    mls v<s7>.4s, v<floor>.4s, v<divisor>.4s
    sub v31.4s, v31.4s, v<s7>.4s
    mul v31.4s, v31.4s, v<inverse>.4s
    umov x<low0>, v16.d[0]
    umov x<qword>, v24.d[0]
    adds x<low0>, x<low0>, x<qword>
    umov x<low1>, v17.d[0]
    umov x<qword>, v25.d[0]
    adcs x<low1>, x<low1>, x<qword>
    umov x<low2>, v18.d[0]
    umov x<qword>, v26.d[0]
    adcs x<low2>, x<low2>, x<qword>
    umov x<low3>, v19.d[0]
    umov x<qword>, v27.d[0]
    adcs x<low3>, x<low3>, x<qword>
    umov x<low4>, v20.d[0]
    umov x<qword>, v28.d[0]
    adcs x<low4>, x<low4>, x<qword>
    umov x<low5>, v21.d[0]
    umov x<qword>, v29.d[0]
    adcs x<low5>, x<low5>, x<qword>
    umov x<low6>, v22.d[0]
    umov x<qword>, v30.d[0]
    adcs x<low6>, x<low6>, x<qword>
    umov x<low7>, v23.d[0]
    umov x<qword>, v31.d[0]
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
    stp x<low0>, x<low1>, [x0, #0] // @slothy:writes=[field_slot0]
    stp x<low2>, x<low3>, [x0, #16] // @slothy:writes=[field_slot0]
    stp x<low4>, x<low5>, [x0, #32] // @slothy:writes=[field_slot0]
    stp x<low6>, x<low7>, [x0, #48] // @slothy:writes=[field_slot0]
    umov x<low0>, v16.d[1]
    umov x<qword>, v24.d[1]
    ldr q16, [x1, #128] // @slothy:reads=[field_slot1]
    adds x<low0>, x<low0>, x<qword>
    umov x<low1>, v17.d[1]
    umov x<qword>, v25.d[1]
    ldr q17, [x1, #144] // @slothy:reads=[field_slot1]
    adcs x<low1>, x<low1>, x<qword>
    umov x<low2>, v18.d[1]
    umov x<qword>, v26.d[1]
    ldr q18, [x1, #160] // @slothy:reads=[field_slot1]
    adcs x<low2>, x<low2>, x<qword>
    umov x<low3>, v19.d[1]
    umov x<qword>, v27.d[1]
    ldr q19, [x1, #176] // @slothy:reads=[field_slot1]
    adcs x<low3>, x<low3>, x<qword>
    umov x<low4>, v20.d[1]
    umov x<qword>, v28.d[1]
    ldr q20, [x1, #192] // @slothy:reads=[field_slot1]
    adcs x<low4>, x<low4>, x<qword>
    umov x<low5>, v21.d[1]
    umov x<qword>, v29.d[1]
    ldr q21, [x1, #208] // @slothy:reads=[field_slot1]
    adcs x<low5>, x<low5>, x<qword>
    umov x<low6>, v22.d[1]
    umov x<qword>, v30.d[1]
    ldr q22, [x1, #224] // @slothy:reads=[field_slot1]
    adcs x<low6>, x<low6>, x<qword>
    umov x<low7>, v23.d[1]
    umov x<qword>, v31.d[1]
    ldr q23, [x1, #240] // @slothy:reads=[field_slot1]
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
    stp x<low0>, x<low1>, [x0, #64] // @slothy:writes=[field_slot0]
    stp x<low2>, x<low3>, [x0, #80] // @slothy:writes=[field_slot0]
    stp x<low4>, x<low5>, [x0, #96] // @slothy:writes=[field_slot0]
    stp x<low6>, x<low7>, [x0, #112] // @slothy:writes=[field_slot0]
slothy_zone1_end:

slothy_zone2_begin:
    movi v<radix_mask>.16b, #255
    ushr v<radix_mask>.4s, v<radix_mask>.4s, #2
    movi v<pack_zero>.16b, #0
    movz x<top_digit>, #0xffff
    movk x<top_digit>, #0x1af, lsl #16
    movi v<short_bias>.16b, #0
    ins v<short_bias>.s[0], w<top_digit>
    ext v<upper>.16b, v16.16b, v16.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v16.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v24.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v16.16b, v17.16b, #15
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v25.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v17.16b, v18.16b, #14
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v26.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v18.16b, v19.16b, #13
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v27.16b, v<digits>.16b, v<radix_mask>.16b
    ext v28.16b, v19.16b, v<pack_zero>.16b, #12
    ext v<upper>.16b, v20.16b, v20.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v20.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v29.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v20.16b, v21.16b, #15
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v30.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v21.16b, v22.16b, #14
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v31.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v22.16b, v23.16b, #13
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v16.16b, v<digits>.16b, v<radix_mask>.16b
    ext v17.16b, v23.16b, v<pack_zero>.16b, #12
    sub v<minus>.4s, v24.4s, v29.4s
    add v<minus>.4s, v<minus>.4s, v<radix_mask>.4s
    add v<plus>.4s, v24.4s, v29.4s
    ushr v<minus_carry0>.4s, v<minus>.4s, #30
    and v<minus>.16b, v<minus>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<pack_zero>.16b, v<minus_carry0>.16b, #12
    add v24.4s, v<minus>.4s, v<incoming>.4s
    ushr v<plus_carry0>.4s, v<plus>.4s, #30
    and v<plus>.16b, v<plus>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<pack_zero>.16b, v<plus_carry0>.16b, #12
    add v29.4s, v<plus>.4s, v<incoming>.4s
    zip1 v<paired_left0>.4s, v24.4s, v29.4s
    zip2 v<paired_left1>.4s, v24.4s, v29.4s
    sub v<minus>.4s, v25.4s, v30.4s
    add v<minus>.4s, v<minus>.4s, v<radix_mask>.4s
    add v<plus>.4s, v25.4s, v30.4s
    ushr v<minus_carry1>.4s, v<minus>.4s, #30
    and v<minus>.16b, v<minus>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<minus_carry0>.16b, v<minus_carry1>.16b, #12
    add v25.4s, v<minus>.4s, v<incoming>.4s
    ushr v<plus_carry1>.4s, v<plus>.4s, #30
    and v<plus>.16b, v<plus>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<plus_carry0>.16b, v<plus_carry1>.16b, #12
    add v30.4s, v<plus>.4s, v<incoming>.4s
    zip1 v<paired_left2>.4s, v25.4s, v30.4s
    zip2 v<paired_left3>.4s, v25.4s, v30.4s
    sub v<minus>.4s, v26.4s, v31.4s
    add v<minus>.4s, v<minus>.4s, v<radix_mask>.4s
    add v<plus>.4s, v26.4s, v31.4s
    ushr v<minus_carry0>.4s, v<minus>.4s, #30
    and v<minus>.16b, v<minus>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<minus_carry1>.16b, v<minus_carry0>.16b, #12
    add v26.4s, v<minus>.4s, v<incoming>.4s
    ushr v<plus_carry0>.4s, v<plus>.4s, #30
    and v<plus>.16b, v<plus>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<plus_carry1>.16b, v<plus_carry0>.16b, #12
    add v31.4s, v<plus>.4s, v<incoming>.4s
    zip1 v<paired_left4>.4s, v26.4s, v31.4s
    zip2 v<paired_left5>.4s, v26.4s, v31.4s
    sub v<minus>.4s, v27.4s, v16.4s
    add v<minus>.4s, v<minus>.4s, v<radix_mask>.4s
    add v<plus>.4s, v27.4s, v16.4s
    ushr v<minus_carry1>.4s, v<minus>.4s, #30
    and v<minus>.16b, v<minus>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<minus_carry0>.16b, v<minus_carry1>.16b, #12
    add v27.4s, v<minus>.4s, v<incoming>.4s
    ushr v<plus_carry1>.4s, v<plus>.4s, #30
    and v<plus>.16b, v<plus>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<plus_carry0>.16b, v<plus_carry1>.16b, #12
    add v16.4s, v<plus>.4s, v<incoming>.4s
    zip1 v<paired_left6>.4s, v27.4s, v16.4s
    zip2 v<paired_left7>.4s, v27.4s, v16.4s
    sub v<minus>.4s, v28.4s, v17.4s
    add v<minus>.4s, v<minus>.4s, v<short_bias>.4s
    add v<plus>.4s, v28.4s, v17.4s
    ushr v<minus_carry0>.4s, v<minus>.4s, #30
    and v<minus>.16b, v<minus>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<minus_carry1>.16b, v<minus_carry0>.16b, #12
    add v28.4s, v<minus>.4s, v<incoming>.4s
    ushr v<plus_carry0>.4s, v<plus>.4s, #30
    and v<plus>.16b, v<plus>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<plus_carry1>.16b, v<plus_carry0>.16b, #12
    add v17.4s, v<plus>.4s, v<incoming>.4s
    zip1 v<paired_left8>.4s, v28.4s, v17.4s
    ldp q16, q17, [x2, #128] // @slothy:reads=[field_slot1]
    ldp q18, q19, [x2, #160] // @slothy:reads=[field_slot1]
    ext v<upper>.16b, v16.16b, v16.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v16.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v24.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v16.16b, v17.16b, #15
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v26.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v17.16b, v18.16b, #14
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v28.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v18.16b, v19.16b, #13
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v30.16b, v<digits>.16b, v<radix_mask>.16b
    ext v20.16b, v19.16b, v<pack_zero>.16b, #12
    ldp q16, q17, [x2, #192] // @slothy:reads=[field_slot1]
    ldp q18, q19, [x2, #224] // @slothy:reads=[field_slot1]
    ext v<upper>.16b, v16.16b, v16.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v16.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v25.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v16.16b, v17.16b, #15
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v27.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v17.16b, v18.16b, #14
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v29.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v18.16b, v19.16b, #13
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v31.16b, v<digits>.16b, v<radix_mask>.16b
    ext v21.16b, v19.16b, v<pack_zero>.16b, #12
    zip1 v<lower_pair>.4s, v24.4s, v25.4s
    zip2 v25.4s, v24.4s, v25.4s
    orr v24.16b, v<lower_pair>.16b, v<lower_pair>.16b
    zip1 v<lower_pair>.4s, v26.4s, v27.4s
    zip2 v27.4s, v26.4s, v27.4s
    orr v26.16b, v<lower_pair>.16b, v<lower_pair>.16b
    zip1 v<lower_pair>.4s, v28.4s, v29.4s
    zip2 v29.4s, v28.4s, v29.4s
    orr v28.16b, v<lower_pair>.16b, v<lower_pair>.16b
    zip1 v<lower_pair>.4s, v30.4s, v31.4s
    zip2 v31.4s, v30.4s, v31.4s
    orr v30.16b, v<lower_pair>.16b, v<lower_pair>.16b
    zip1 v<paired_right_top>.4s, v20.4s, v21.4s
    ldp x<operand_real0>, x<operand_real1>, [x2, #128] // @slothy:reads=[field_slot1]
    ldp x<operand_real2>, x<operand_real3>, [x2, #144] // @slothy:reads=[field_slot1]
    ldp x<operand_real4>, x<operand_real5>, [x2, #160] // @slothy:reads=[field_slot1]
    ldp x<operand_real6>, x<operand_real7>, [x2, #176] // @slothy:reads=[field_slot1]
    ldp x<operand_imag0>, x<operand_imag1>, [x2, #192] // @slothy:reads=[field_slot1]
    ldp x<operand_imag2>, x<operand_imag3>, [x2, #208] // @slothy:reads=[field_slot1]
    ldp x<operand_imag4>, x<operand_imag5>, [x2, #224] // @slothy:reads=[field_slot1]
    ldp x<operand_imag6>, x<operand_imag7>, [x2, #240] // @slothy:reads=[field_slot1]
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
    ldp x<imag_operand0>, x<imag_operand1>, [x1, #192] // @slothy:reads=[field_slot1]
    ldp x<imag_operand2>, x<imag_operand3>, [x1, #208] // @slothy:reads=[field_slot1]
    ldp x<imag_operand4>, x<imag_operand5>, [x1, #224] // @slothy:reads=[field_slot1]
    ldp x<imag_operand6>, x<imag_operand7>, [x1, #240] // @slothy:reads=[field_slot1]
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
    mul x<lo_product>, x<imag_operand6>, x<combination7>
    umulh x<hi_product>, x<imag_operand6>, x<combination7>
    adds x<column1>, x<column1>, x<lo_product>
    adc x<column2>, x<column2>, x<hi_product>
    mul x<lo_product>, x<imag_operand7>, x<combination6>
    umulh x<hi_product>, x<imag_operand7>, x<combination6>
    adds x<column1>, x<column1>, x<lo_product>
    adc x<column2>, x<column2>, x<hi_product>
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
    mul x<lo_product>, x<imag_operand7>, x<combination7>
    umulh x<hi_product>, x<imag_operand7>, x<combination7>
    adds x<column2>, x<column2>, x<lo_product>
    adc x<column0>, xzr, x<hi_product>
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
slothy_zone2_end:

slothy_zone3_begin:
    movi v<mask18>.16b, #255
    ushr v<mask18>.4s, v<mask18>.4s, #14
    ushr v<aligned>.2d, v30.2d, #52
    sli v<aligned>.2d, v31.2d, #12
    orr v31.16b, v<aligned>.16b, v<aligned>.16b
    and v<s7>.16b, v31.16b, v<mask18>.16b
    usra v<s7>.4s, v31.4s, #18
    ushr v<aligned>.2d, v29.2d, #52
    sli v<aligned>.2d, v30.2d, #12
    orr v30.16b, v<aligned>.16b, v<aligned>.16b
    and v<s6>.16b, v30.16b, v<mask18>.16b
    usra v<s6>.4s, v30.4s, #18
    ushr v<aligned>.2d, v28.2d, #52
    sli v<aligned>.2d, v29.2d, #12
    orr v29.16b, v<aligned>.16b, v<aligned>.16b
    and v<s5>.16b, v29.16b, v<mask18>.16b
    usra v<s5>.4s, v29.4s, #18
    ushr v<aligned>.2d, v27.2d, #52
    sli v<aligned>.2d, v28.2d, #12
    orr v28.16b, v<aligned>.16b, v<aligned>.16b
    and v<s4>.16b, v28.16b, v<mask18>.16b
    usra v<s4>.4s, v28.4s, #18
    ushr v<aligned>.2d, v26.2d, #52
    sli v<aligned>.2d, v27.2d, #12
    orr v27.16b, v<aligned>.16b, v<aligned>.16b
    and v<s3>.16b, v27.16b, v<mask18>.16b
    usra v<s3>.4s, v27.4s, #18
    ushr v<aligned>.2d, v25.2d, #52
    sli v<aligned>.2d, v26.2d, #12
    orr v26.16b, v<aligned>.16b, v<aligned>.16b
    and v<s2>.16b, v26.16b, v<mask18>.16b
    usra v<s2>.4s, v26.4s, #18
    ushr v<aligned>.2d, v24.2d, #52
    sli v<aligned>.2d, v25.2d, #12
    orr v25.16b, v<aligned>.16b, v<aligned>.16b
    and v<s1>.16b, v25.16b, v<mask18>.16b
    usra v<s1>.4s, v25.4s, #18
    ushr v<aligned>.2d, v23.2d, #52
    sli v<aligned>.2d, v24.2d, #12
    orr v24.16b, v<aligned>.16b, v<aligned>.16b
    and v<s0>.16b, v24.16b, v<mask18>.16b
    usra v<s0>.4s, v24.4s, #18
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
    sub v24.4s, v24.4s, v<s0>.4s
    mul v24.4s, v24.4s, v<inverse>.4s
    sqdmulh v<floor>.4s, v<s1>.4s, v<magic>.4s
    mls v<s1>.4s, v<floor>.4s, v<divisor>.4s
    sub v25.4s, v25.4s, v<s1>.4s
    mul v25.4s, v25.4s, v<inverse>.4s
    sqdmulh v<floor>.4s, v<s2>.4s, v<magic>.4s
    mls v<s2>.4s, v<floor>.4s, v<divisor>.4s
    sub v26.4s, v26.4s, v<s2>.4s
    mul v26.4s, v26.4s, v<inverse>.4s
    sqdmulh v<floor>.4s, v<s3>.4s, v<magic>.4s
    mls v<s3>.4s, v<floor>.4s, v<divisor>.4s
    sub v27.4s, v27.4s, v<s3>.4s
    mul v27.4s, v27.4s, v<inverse>.4s
    sqdmulh v<floor>.4s, v<s4>.4s, v<magic>.4s
    mls v<s4>.4s, v<floor>.4s, v<divisor>.4s
    sub v28.4s, v28.4s, v<s4>.4s
    mul v28.4s, v28.4s, v<inverse>.4s
    sqdmulh v<floor>.4s, v<s5>.4s, v<magic>.4s
    mls v<s5>.4s, v<floor>.4s, v<divisor>.4s
    sub v29.4s, v29.4s, v<s5>.4s
    mul v29.4s, v29.4s, v<inverse>.4s
    sqdmulh v<floor>.4s, v<s6>.4s, v<magic>.4s
    mls v<s6>.4s, v<floor>.4s, v<divisor>.4s
    sub v30.4s, v30.4s, v<s6>.4s
    mul v30.4s, v30.4s, v<inverse>.4s
    sqdmulh v<floor>.4s, v<s7>.4s, v<magic>.4s
    mls v<s7>.4s, v<floor>.4s, v<divisor>.4s
    sub v31.4s, v31.4s, v<s7>.4s
    mul v31.4s, v31.4s, v<inverse>.4s
    umov x<low0>, v16.d[0]
    umov x<qword>, v24.d[0]
    adds x<low0>, x<low0>, x<qword>
    umov x<low1>, v17.d[0]
    umov x<qword>, v25.d[0]
    adcs x<low1>, x<low1>, x<qword>
    umov x<low2>, v18.d[0]
    umov x<qword>, v26.d[0]
    adcs x<low2>, x<low2>, x<qword>
    umov x<low3>, v19.d[0]
    umov x<qword>, v27.d[0]
    adcs x<low3>, x<low3>, x<qword>
    umov x<low4>, v20.d[0]
    umov x<qword>, v28.d[0]
    adcs x<low4>, x<low4>, x<qword>
    umov x<low5>, v21.d[0]
    umov x<qword>, v29.d[0]
    adcs x<low5>, x<low5>, x<qword>
    umov x<low6>, v22.d[0]
    umov x<qword>, v30.d[0]
    adcs x<low6>, x<low6>, x<qword>
    umov x<low7>, v23.d[0]
    umov x<qword>, v31.d[0]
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
    stp x<low0>, x<low1>, [x0, #128] // @slothy:writes=[field_slot1]
    stp x<low2>, x<low3>, [x0, #144] // @slothy:writes=[field_slot1]
    stp x<low4>, x<low5>, [x0, #160] // @slothy:writes=[field_slot1]
    stp x<low6>, x<low7>, [x0, #176] // @slothy:writes=[field_slot1]
    umov x<low0>, v16.d[1]
    umov x<qword>, v24.d[1]
    ldr q16, [x1, #256] // @slothy:reads=[field_slot2]
    adds x<low0>, x<low0>, x<qword>
    umov x<low1>, v17.d[1]
    umov x<qword>, v25.d[1]
    ldr q17, [x1, #272] // @slothy:reads=[field_slot2]
    adcs x<low1>, x<low1>, x<qword>
    umov x<low2>, v18.d[1]
    umov x<qword>, v26.d[1]
    ldr q18, [x1, #288] // @slothy:reads=[field_slot2]
    adcs x<low2>, x<low2>, x<qword>
    umov x<low3>, v19.d[1]
    umov x<qword>, v27.d[1]
    ldr q19, [x1, #304] // @slothy:reads=[field_slot2]
    adcs x<low3>, x<low3>, x<qword>
    umov x<low4>, v20.d[1]
    umov x<qword>, v28.d[1]
    ldr q20, [x1, #320] // @slothy:reads=[field_slot2]
    adcs x<low4>, x<low4>, x<qword>
    umov x<low5>, v21.d[1]
    umov x<qword>, v29.d[1]
    ldr q21, [x1, #336] // @slothy:reads=[field_slot2]
    adcs x<low5>, x<low5>, x<qword>
    umov x<low6>, v22.d[1]
    umov x<qword>, v30.d[1]
    ldr q22, [x1, #352] // @slothy:reads=[field_slot2]
    adcs x<low6>, x<low6>, x<qword>
    umov x<low7>, v23.d[1]
    umov x<qword>, v31.d[1]
    ldr q23, [x1, #368] // @slothy:reads=[field_slot2]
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
    stp x<low0>, x<low1>, [x0, #192] // @slothy:writes=[field_slot1]
    stp x<low2>, x<low3>, [x0, #208] // @slothy:writes=[field_slot1]
    stp x<low4>, x<low5>, [x0, #224] // @slothy:writes=[field_slot1]
    stp x<low6>, x<low7>, [x0, #240] // @slothy:writes=[field_slot1]
slothy_zone3_end:

slothy_zone4_begin:
    movi v<radix_mask>.16b, #255
    ushr v<radix_mask>.4s, v<radix_mask>.4s, #2
    movi v<pack_zero>.16b, #0
    movz x<top_digit>, #0xffff
    movk x<top_digit>, #0x1af, lsl #16
    movi v<short_bias>.16b, #0
    ins v<short_bias>.s[0], w<top_digit>
    ext v<upper>.16b, v16.16b, v16.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v16.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v24.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v16.16b, v17.16b, #15
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v25.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v17.16b, v18.16b, #14
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v26.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v18.16b, v19.16b, #13
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v27.16b, v<digits>.16b, v<radix_mask>.16b
    ext v28.16b, v19.16b, v<pack_zero>.16b, #12
    ext v<upper>.16b, v20.16b, v20.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v20.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v29.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v20.16b, v21.16b, #15
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v30.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v21.16b, v22.16b, #14
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v31.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v22.16b, v23.16b, #13
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v16.16b, v<digits>.16b, v<radix_mask>.16b
    ext v17.16b, v23.16b, v<pack_zero>.16b, #12
    sub v<minus>.4s, v24.4s, v29.4s
    add v<minus>.4s, v<minus>.4s, v<radix_mask>.4s
    add v<plus>.4s, v24.4s, v29.4s
    ushr v<minus_carry0>.4s, v<minus>.4s, #30
    and v<minus>.16b, v<minus>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<pack_zero>.16b, v<minus_carry0>.16b, #12
    add v24.4s, v<minus>.4s, v<incoming>.4s
    ushr v<plus_carry0>.4s, v<plus>.4s, #30
    and v<plus>.16b, v<plus>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<pack_zero>.16b, v<plus_carry0>.16b, #12
    add v29.4s, v<plus>.4s, v<incoming>.4s
    zip1 v<paired_left0>.4s, v24.4s, v29.4s
    zip2 v<paired_left1>.4s, v24.4s, v29.4s
    sub v<minus>.4s, v25.4s, v30.4s
    add v<minus>.4s, v<minus>.4s, v<radix_mask>.4s
    add v<plus>.4s, v25.4s, v30.4s
    ushr v<minus_carry1>.4s, v<minus>.4s, #30
    and v<minus>.16b, v<minus>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<minus_carry0>.16b, v<minus_carry1>.16b, #12
    add v25.4s, v<minus>.4s, v<incoming>.4s
    ushr v<plus_carry1>.4s, v<plus>.4s, #30
    and v<plus>.16b, v<plus>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<plus_carry0>.16b, v<plus_carry1>.16b, #12
    add v30.4s, v<plus>.4s, v<incoming>.4s
    zip1 v<paired_left2>.4s, v25.4s, v30.4s
    zip2 v<paired_left3>.4s, v25.4s, v30.4s
    sub v<minus>.4s, v26.4s, v31.4s
    add v<minus>.4s, v<minus>.4s, v<radix_mask>.4s
    add v<plus>.4s, v26.4s, v31.4s
    ushr v<minus_carry0>.4s, v<minus>.4s, #30
    and v<minus>.16b, v<minus>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<minus_carry1>.16b, v<minus_carry0>.16b, #12
    add v26.4s, v<minus>.4s, v<incoming>.4s
    ushr v<plus_carry0>.4s, v<plus>.4s, #30
    and v<plus>.16b, v<plus>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<plus_carry1>.16b, v<plus_carry0>.16b, #12
    add v31.4s, v<plus>.4s, v<incoming>.4s
    zip1 v<paired_left4>.4s, v26.4s, v31.4s
    zip2 v<paired_left5>.4s, v26.4s, v31.4s
    sub v<minus>.4s, v27.4s, v16.4s
    add v<minus>.4s, v<minus>.4s, v<radix_mask>.4s
    add v<plus>.4s, v27.4s, v16.4s
    ushr v<minus_carry1>.4s, v<minus>.4s, #30
    and v<minus>.16b, v<minus>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<minus_carry0>.16b, v<minus_carry1>.16b, #12
    add v27.4s, v<minus>.4s, v<incoming>.4s
    ushr v<plus_carry1>.4s, v<plus>.4s, #30
    and v<plus>.16b, v<plus>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<plus_carry0>.16b, v<plus_carry1>.16b, #12
    add v16.4s, v<plus>.4s, v<incoming>.4s
    zip1 v<paired_left6>.4s, v27.4s, v16.4s
    zip2 v<paired_left7>.4s, v27.4s, v16.4s
    sub v<minus>.4s, v28.4s, v17.4s
    add v<minus>.4s, v<minus>.4s, v<short_bias>.4s
    add v<plus>.4s, v28.4s, v17.4s
    ushr v<minus_carry0>.4s, v<minus>.4s, #30
    and v<minus>.16b, v<minus>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<minus_carry1>.16b, v<minus_carry0>.16b, #12
    add v28.4s, v<minus>.4s, v<incoming>.4s
    ushr v<plus_carry0>.4s, v<plus>.4s, #30
    and v<plus>.16b, v<plus>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<plus_carry1>.16b, v<plus_carry0>.16b, #12
    add v17.4s, v<plus>.4s, v<incoming>.4s
    zip1 v<paired_left8>.4s, v28.4s, v17.4s
    ldp q16, q17, [x2, #256] // @slothy:reads=[field_slot2]
    ldp q18, q19, [x2, #288] // @slothy:reads=[field_slot2]
    ext v<upper>.16b, v16.16b, v16.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v16.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v24.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v16.16b, v17.16b, #15
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v26.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v17.16b, v18.16b, #14
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v28.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v18.16b, v19.16b, #13
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v30.16b, v<digits>.16b, v<radix_mask>.16b
    ext v20.16b, v19.16b, v<pack_zero>.16b, #12
    ldp q16, q17, [x2, #320] // @slothy:reads=[field_slot2]
    ldp q18, q19, [x2, #352] // @slothy:reads=[field_slot2]
    ext v<upper>.16b, v16.16b, v16.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v16.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v25.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v16.16b, v17.16b, #15
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v27.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v17.16b, v18.16b, #14
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v29.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v18.16b, v19.16b, #13
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v31.16b, v<digits>.16b, v<radix_mask>.16b
    ext v21.16b, v19.16b, v<pack_zero>.16b, #12
    zip1 v<lower_pair>.4s, v24.4s, v25.4s
    zip2 v25.4s, v24.4s, v25.4s
    orr v24.16b, v<lower_pair>.16b, v<lower_pair>.16b
    zip1 v<lower_pair>.4s, v26.4s, v27.4s
    zip2 v27.4s, v26.4s, v27.4s
    orr v26.16b, v<lower_pair>.16b, v<lower_pair>.16b
    zip1 v<lower_pair>.4s, v28.4s, v29.4s
    zip2 v29.4s, v28.4s, v29.4s
    orr v28.16b, v<lower_pair>.16b, v<lower_pair>.16b
    zip1 v<lower_pair>.4s, v30.4s, v31.4s
    zip2 v31.4s, v30.4s, v31.4s
    orr v30.16b, v<lower_pair>.16b, v<lower_pair>.16b
    zip1 v<paired_right_top>.4s, v20.4s, v21.4s
    ldp x<operand_real0>, x<operand_real1>, [x2, #256] // @slothy:reads=[field_slot2]
    ldp x<operand_real2>, x<operand_real3>, [x2, #272] // @slothy:reads=[field_slot2]
    ldp x<operand_real4>, x<operand_real5>, [x2, #288] // @slothy:reads=[field_slot2]
    ldp x<operand_real6>, x<operand_real7>, [x2, #304] // @slothy:reads=[field_slot2]
    ldp x<operand_imag0>, x<operand_imag1>, [x2, #320] // @slothy:reads=[field_slot2]
    ldp x<operand_imag2>, x<operand_imag3>, [x2, #336] // @slothy:reads=[field_slot2]
    ldp x<operand_imag4>, x<operand_imag5>, [x2, #352] // @slothy:reads=[field_slot2]
    ldp x<operand_imag6>, x<operand_imag7>, [x2, #368] // @slothy:reads=[field_slot2]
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
    ldp x<imag_operand0>, x<imag_operand1>, [x1, #320] // @slothy:reads=[field_slot2]
    ldp x<imag_operand2>, x<imag_operand3>, [x1, #336] // @slothy:reads=[field_slot2]
    ldp x<imag_operand4>, x<imag_operand5>, [x1, #352] // @slothy:reads=[field_slot2]
    ldp x<imag_operand6>, x<imag_operand7>, [x1, #368] // @slothy:reads=[field_slot2]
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
    mul x<lo_product>, x<imag_operand6>, x<combination7>
    umulh x<hi_product>, x<imag_operand6>, x<combination7>
    adds x<column1>, x<column1>, x<lo_product>
    adc x<column2>, x<column2>, x<hi_product>
    mul x<lo_product>, x<imag_operand7>, x<combination6>
    umulh x<hi_product>, x<imag_operand7>, x<combination6>
    adds x<column1>, x<column1>, x<lo_product>
    adc x<column2>, x<column2>, x<hi_product>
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
    mul x<lo_product>, x<imag_operand7>, x<combination7>
    umulh x<hi_product>, x<imag_operand7>, x<combination7>
    adds x<column2>, x<column2>, x<lo_product>
    adc x<column0>, xzr, x<hi_product>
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
slothy_zone4_end:

slothy_zone5_begin:
    movi v<mask18>.16b, #255
    ushr v<mask18>.4s, v<mask18>.4s, #14
    ushr v<aligned>.2d, v30.2d, #52
    sli v<aligned>.2d, v31.2d, #12
    orr v31.16b, v<aligned>.16b, v<aligned>.16b
    and v<s7>.16b, v31.16b, v<mask18>.16b
    usra v<s7>.4s, v31.4s, #18
    ushr v<aligned>.2d, v29.2d, #52
    sli v<aligned>.2d, v30.2d, #12
    orr v30.16b, v<aligned>.16b, v<aligned>.16b
    and v<s6>.16b, v30.16b, v<mask18>.16b
    usra v<s6>.4s, v30.4s, #18
    ushr v<aligned>.2d, v28.2d, #52
    sli v<aligned>.2d, v29.2d, #12
    orr v29.16b, v<aligned>.16b, v<aligned>.16b
    and v<s5>.16b, v29.16b, v<mask18>.16b
    usra v<s5>.4s, v29.4s, #18
    ushr v<aligned>.2d, v27.2d, #52
    sli v<aligned>.2d, v28.2d, #12
    orr v28.16b, v<aligned>.16b, v<aligned>.16b
    and v<s4>.16b, v28.16b, v<mask18>.16b
    usra v<s4>.4s, v28.4s, #18
    ushr v<aligned>.2d, v26.2d, #52
    sli v<aligned>.2d, v27.2d, #12
    orr v27.16b, v<aligned>.16b, v<aligned>.16b
    and v<s3>.16b, v27.16b, v<mask18>.16b
    usra v<s3>.4s, v27.4s, #18
    ushr v<aligned>.2d, v25.2d, #52
    sli v<aligned>.2d, v26.2d, #12
    orr v26.16b, v<aligned>.16b, v<aligned>.16b
    and v<s2>.16b, v26.16b, v<mask18>.16b
    usra v<s2>.4s, v26.4s, #18
    ushr v<aligned>.2d, v24.2d, #52
    sli v<aligned>.2d, v25.2d, #12
    orr v25.16b, v<aligned>.16b, v<aligned>.16b
    and v<s1>.16b, v25.16b, v<mask18>.16b
    usra v<s1>.4s, v25.4s, #18
    ushr v<aligned>.2d, v23.2d, #52
    sli v<aligned>.2d, v24.2d, #12
    orr v24.16b, v<aligned>.16b, v<aligned>.16b
    and v<s0>.16b, v24.16b, v<mask18>.16b
    usra v<s0>.4s, v24.4s, #18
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
    sub v24.4s, v24.4s, v<s0>.4s
    mul v24.4s, v24.4s, v<inverse>.4s
    sqdmulh v<floor>.4s, v<s1>.4s, v<magic>.4s
    mls v<s1>.4s, v<floor>.4s, v<divisor>.4s
    sub v25.4s, v25.4s, v<s1>.4s
    mul v25.4s, v25.4s, v<inverse>.4s
    sqdmulh v<floor>.4s, v<s2>.4s, v<magic>.4s
    mls v<s2>.4s, v<floor>.4s, v<divisor>.4s
    sub v26.4s, v26.4s, v<s2>.4s
    mul v26.4s, v26.4s, v<inverse>.4s
    sqdmulh v<floor>.4s, v<s3>.4s, v<magic>.4s
    mls v<s3>.4s, v<floor>.4s, v<divisor>.4s
    sub v27.4s, v27.4s, v<s3>.4s
    mul v27.4s, v27.4s, v<inverse>.4s
    sqdmulh v<floor>.4s, v<s4>.4s, v<magic>.4s
    mls v<s4>.4s, v<floor>.4s, v<divisor>.4s
    sub v28.4s, v28.4s, v<s4>.4s
    mul v28.4s, v28.4s, v<inverse>.4s
    sqdmulh v<floor>.4s, v<s5>.4s, v<magic>.4s
    mls v<s5>.4s, v<floor>.4s, v<divisor>.4s
    sub v29.4s, v29.4s, v<s5>.4s
    mul v29.4s, v29.4s, v<inverse>.4s
    sqdmulh v<floor>.4s, v<s6>.4s, v<magic>.4s
    mls v<s6>.4s, v<floor>.4s, v<divisor>.4s
    sub v30.4s, v30.4s, v<s6>.4s
    mul v30.4s, v30.4s, v<inverse>.4s
    sqdmulh v<floor>.4s, v<s7>.4s, v<magic>.4s
    mls v<s7>.4s, v<floor>.4s, v<divisor>.4s
    sub v31.4s, v31.4s, v<s7>.4s
    mul v31.4s, v31.4s, v<inverse>.4s
    umov x<low0>, v16.d[0]
    umov x<qword>, v24.d[0]
    adds x<low0>, x<low0>, x<qword>
    umov x<low1>, v17.d[0]
    umov x<qword>, v25.d[0]
    adcs x<low1>, x<low1>, x<qword>
    umov x<low2>, v18.d[0]
    umov x<qword>, v26.d[0]
    adcs x<low2>, x<low2>, x<qword>
    umov x<low3>, v19.d[0]
    umov x<qword>, v27.d[0]
    adcs x<low3>, x<low3>, x<qword>
    umov x<low4>, v20.d[0]
    umov x<qword>, v28.d[0]
    adcs x<low4>, x<low4>, x<qword>
    umov x<low5>, v21.d[0]
    umov x<qword>, v29.d[0]
    adcs x<low5>, x<low5>, x<qword>
    umov x<low6>, v22.d[0]
    umov x<qword>, v30.d[0]
    adcs x<low6>, x<low6>, x<qword>
    umov x<low7>, v23.d[0]
    umov x<qword>, v31.d[0]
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
    stp x<low0>, x<low1>, [x0, #256] // @slothy:writes=[field_slot2]
    stp x<low2>, x<low3>, [x0, #272] // @slothy:writes=[field_slot2]
    stp x<low4>, x<low5>, [x0, #288] // @slothy:writes=[field_slot2]
    stp x<low6>, x<low7>, [x0, #304] // @slothy:writes=[field_slot2]
    umov x<low0>, v16.d[1]
    umov x<qword>, v24.d[1]
    ldr q16, [x1, #384] // @slothy:reads=[field_slot3]
    adds x<low0>, x<low0>, x<qword>
    umov x<low1>, v17.d[1]
    umov x<qword>, v25.d[1]
    ldr q17, [x1, #400] // @slothy:reads=[field_slot3]
    adcs x<low1>, x<low1>, x<qword>
    umov x<low2>, v18.d[1]
    umov x<qword>, v26.d[1]
    ldr q18, [x1, #416] // @slothy:reads=[field_slot3]
    adcs x<low2>, x<low2>, x<qword>
    umov x<low3>, v19.d[1]
    umov x<qword>, v27.d[1]
    ldr q19, [x1, #432] // @slothy:reads=[field_slot3]
    adcs x<low3>, x<low3>, x<qword>
    umov x<low4>, v20.d[1]
    umov x<qword>, v28.d[1]
    ldr q20, [x1, #448] // @slothy:reads=[field_slot3]
    adcs x<low4>, x<low4>, x<qword>
    umov x<low5>, v21.d[1]
    umov x<qword>, v29.d[1]
    ldr q21, [x1, #464] // @slothy:reads=[field_slot3]
    adcs x<low5>, x<low5>, x<qword>
    umov x<low6>, v22.d[1]
    umov x<qword>, v30.d[1]
    ldr q22, [x1, #480] // @slothy:reads=[field_slot3]
    adcs x<low6>, x<low6>, x<qword>
    umov x<low7>, v23.d[1]
    umov x<qword>, v31.d[1]
    ldr q23, [x1, #496] // @slothy:reads=[field_slot3]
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
    stp x<low0>, x<low1>, [x0, #320] // @slothy:writes=[field_slot2]
    stp x<low2>, x<low3>, [x0, #336] // @slothy:writes=[field_slot2]
    stp x<low4>, x<low5>, [x0, #352] // @slothy:writes=[field_slot2]
    stp x<low6>, x<low7>, [x0, #368] // @slothy:writes=[field_slot2]
slothy_zone5_end:

slothy_zone6_begin:
    movi v<radix_mask>.16b, #255
    ushr v<radix_mask>.4s, v<radix_mask>.4s, #2
    movi v<pack_zero>.16b, #0
    movz x<top_digit>, #0xffff
    movk x<top_digit>, #0x1af, lsl #16
    movi v<short_bias>.16b, #0
    ins v<short_bias>.s[0], w<top_digit>
    ext v<upper>.16b, v16.16b, v16.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v16.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v24.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v16.16b, v17.16b, #15
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v25.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v17.16b, v18.16b, #14
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v26.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v18.16b, v19.16b, #13
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v27.16b, v<digits>.16b, v<radix_mask>.16b
    ext v28.16b, v19.16b, v<pack_zero>.16b, #12
    ext v<upper>.16b, v20.16b, v20.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v20.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v29.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v20.16b, v21.16b, #15
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v30.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v21.16b, v22.16b, #14
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v31.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v22.16b, v23.16b, #13
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v16.16b, v<digits>.16b, v<radix_mask>.16b
    ext v17.16b, v23.16b, v<pack_zero>.16b, #12
    sub v<minus>.4s, v24.4s, v29.4s
    add v<minus>.4s, v<minus>.4s, v<radix_mask>.4s
    add v<plus>.4s, v24.4s, v29.4s
    ushr v<minus_carry0>.4s, v<minus>.4s, #30
    and v<minus>.16b, v<minus>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<pack_zero>.16b, v<minus_carry0>.16b, #12
    add v24.4s, v<minus>.4s, v<incoming>.4s
    ushr v<plus_carry0>.4s, v<plus>.4s, #30
    and v<plus>.16b, v<plus>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<pack_zero>.16b, v<plus_carry0>.16b, #12
    add v29.4s, v<plus>.4s, v<incoming>.4s
    zip1 v<paired_left0>.4s, v24.4s, v29.4s
    zip2 v<paired_left1>.4s, v24.4s, v29.4s
    sub v<minus>.4s, v25.4s, v30.4s
    add v<minus>.4s, v<minus>.4s, v<radix_mask>.4s
    add v<plus>.4s, v25.4s, v30.4s
    ushr v<minus_carry1>.4s, v<minus>.4s, #30
    and v<minus>.16b, v<minus>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<minus_carry0>.16b, v<minus_carry1>.16b, #12
    add v25.4s, v<minus>.4s, v<incoming>.4s
    ushr v<plus_carry1>.4s, v<plus>.4s, #30
    and v<plus>.16b, v<plus>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<plus_carry0>.16b, v<plus_carry1>.16b, #12
    add v30.4s, v<plus>.4s, v<incoming>.4s
    zip1 v<paired_left2>.4s, v25.4s, v30.4s
    zip2 v<paired_left3>.4s, v25.4s, v30.4s
    sub v<minus>.4s, v26.4s, v31.4s
    add v<minus>.4s, v<minus>.4s, v<radix_mask>.4s
    add v<plus>.4s, v26.4s, v31.4s
    ushr v<minus_carry0>.4s, v<minus>.4s, #30
    and v<minus>.16b, v<minus>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<minus_carry1>.16b, v<minus_carry0>.16b, #12
    add v26.4s, v<minus>.4s, v<incoming>.4s
    ushr v<plus_carry0>.4s, v<plus>.4s, #30
    and v<plus>.16b, v<plus>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<plus_carry1>.16b, v<plus_carry0>.16b, #12
    add v31.4s, v<plus>.4s, v<incoming>.4s
    zip1 v<paired_left4>.4s, v26.4s, v31.4s
    zip2 v<paired_left5>.4s, v26.4s, v31.4s
    sub v<minus>.4s, v27.4s, v16.4s
    add v<minus>.4s, v<minus>.4s, v<radix_mask>.4s
    add v<plus>.4s, v27.4s, v16.4s
    ushr v<minus_carry1>.4s, v<minus>.4s, #30
    and v<minus>.16b, v<minus>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<minus_carry0>.16b, v<minus_carry1>.16b, #12
    add v27.4s, v<minus>.4s, v<incoming>.4s
    ushr v<plus_carry1>.4s, v<plus>.4s, #30
    and v<plus>.16b, v<plus>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<plus_carry0>.16b, v<plus_carry1>.16b, #12
    add v16.4s, v<plus>.4s, v<incoming>.4s
    zip1 v<paired_left6>.4s, v27.4s, v16.4s
    zip2 v<paired_left7>.4s, v27.4s, v16.4s
    sub v<minus>.4s, v28.4s, v17.4s
    add v<minus>.4s, v<minus>.4s, v<short_bias>.4s
    add v<plus>.4s, v28.4s, v17.4s
    ushr v<minus_carry0>.4s, v<minus>.4s, #30
    and v<minus>.16b, v<minus>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<minus_carry1>.16b, v<minus_carry0>.16b, #12
    add v28.4s, v<minus>.4s, v<incoming>.4s
    ushr v<plus_carry0>.4s, v<plus>.4s, #30
    and v<plus>.16b, v<plus>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<plus_carry1>.16b, v<plus_carry0>.16b, #12
    add v17.4s, v<plus>.4s, v<incoming>.4s
    zip1 v<paired_left8>.4s, v28.4s, v17.4s
    ldp q16, q17, [x2, #384] // @slothy:reads=[field_slot3]
    ldp q18, q19, [x2, #416] // @slothy:reads=[field_slot3]
    ext v<upper>.16b, v16.16b, v16.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v16.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v24.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v16.16b, v17.16b, #15
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v26.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v17.16b, v18.16b, #14
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v28.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v18.16b, v19.16b, #13
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v30.16b, v<digits>.16b, v<radix_mask>.16b
    ext v20.16b, v19.16b, v<pack_zero>.16b, #12
    ldp q16, q17, [x2, #448] // @slothy:reads=[field_slot3]
    ldp q18, q19, [x2, #480] // @slothy:reads=[field_slot3]
    ext v<upper>.16b, v16.16b, v16.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v16.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v25.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v16.16b, v17.16b, #15
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v27.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v17.16b, v18.16b, #14
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v29.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v18.16b, v19.16b, #13
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v31.16b, v<digits>.16b, v<radix_mask>.16b
    ext v21.16b, v19.16b, v<pack_zero>.16b, #12
    zip1 v<lower_pair>.4s, v24.4s, v25.4s
    zip2 v25.4s, v24.4s, v25.4s
    orr v24.16b, v<lower_pair>.16b, v<lower_pair>.16b
    zip1 v<lower_pair>.4s, v26.4s, v27.4s
    zip2 v27.4s, v26.4s, v27.4s
    orr v26.16b, v<lower_pair>.16b, v<lower_pair>.16b
    zip1 v<lower_pair>.4s, v28.4s, v29.4s
    zip2 v29.4s, v28.4s, v29.4s
    orr v28.16b, v<lower_pair>.16b, v<lower_pair>.16b
    zip1 v<lower_pair>.4s, v30.4s, v31.4s
    zip2 v31.4s, v30.4s, v31.4s
    orr v30.16b, v<lower_pair>.16b, v<lower_pair>.16b
    zip1 v<paired_right_top>.4s, v20.4s, v21.4s
    ldp x<operand_real0>, x<operand_real1>, [x2, #384] // @slothy:reads=[field_slot3]
    ldp x<operand_real2>, x<operand_real3>, [x2, #400] // @slothy:reads=[field_slot3]
    ldp x<operand_real4>, x<operand_real5>, [x2, #416] // @slothy:reads=[field_slot3]
    ldp x<operand_real6>, x<operand_real7>, [x2, #432] // @slothy:reads=[field_slot3]
    ldp x<operand_imag0>, x<operand_imag1>, [x2, #448] // @slothy:reads=[field_slot3]
    ldp x<operand_imag2>, x<operand_imag3>, [x2, #464] // @slothy:reads=[field_slot3]
    ldp x<operand_imag4>, x<operand_imag5>, [x2, #480] // @slothy:reads=[field_slot3]
    ldp x<operand_imag6>, x<operand_imag7>, [x2, #496] // @slothy:reads=[field_slot3]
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
    ldp x<imag_operand0>, x<imag_operand1>, [x1, #448] // @slothy:reads=[field_slot3]
    ldp x<imag_operand2>, x<imag_operand3>, [x1, #464] // @slothy:reads=[field_slot3]
    ldp x<imag_operand4>, x<imag_operand5>, [x1, #480] // @slothy:reads=[field_slot3]
    ldp x<imag_operand6>, x<imag_operand7>, [x1, #496] // @slothy:reads=[field_slot3]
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
    mul x<lo_product>, x<imag_operand6>, x<combination7>
    umulh x<hi_product>, x<imag_operand6>, x<combination7>
    adds x<column1>, x<column1>, x<lo_product>
    adc x<column2>, x<column2>, x<hi_product>
    mul x<lo_product>, x<imag_operand7>, x<combination6>
    umulh x<hi_product>, x<imag_operand7>, x<combination6>
    adds x<column1>, x<column1>, x<lo_product>
    adc x<column2>, x<column2>, x<hi_product>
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
    mul x<lo_product>, x<imag_operand7>, x<combination7>
    umulh x<hi_product>, x<imag_operand7>, x<combination7>
    adds x<column2>, x<column2>, x<lo_product>
    adc x<column0>, xzr, x<hi_product>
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
slothy_zone6_end:

slothy_zone7_begin:
    movi v<mask18>.16b, #255
    ushr v<mask18>.4s, v<mask18>.4s, #14
    ushr v<aligned>.2d, v30.2d, #52
    sli v<aligned>.2d, v31.2d, #12
    orr v31.16b, v<aligned>.16b, v<aligned>.16b
    and v<s7>.16b, v31.16b, v<mask18>.16b
    usra v<s7>.4s, v31.4s, #18
    ushr v<aligned>.2d, v29.2d, #52
    sli v<aligned>.2d, v30.2d, #12
    orr v30.16b, v<aligned>.16b, v<aligned>.16b
    and v<s6>.16b, v30.16b, v<mask18>.16b
    usra v<s6>.4s, v30.4s, #18
    ushr v<aligned>.2d, v28.2d, #52
    sli v<aligned>.2d, v29.2d, #12
    orr v29.16b, v<aligned>.16b, v<aligned>.16b
    and v<s5>.16b, v29.16b, v<mask18>.16b
    usra v<s5>.4s, v29.4s, #18
    ushr v<aligned>.2d, v27.2d, #52
    sli v<aligned>.2d, v28.2d, #12
    orr v28.16b, v<aligned>.16b, v<aligned>.16b
    and v<s4>.16b, v28.16b, v<mask18>.16b
    usra v<s4>.4s, v28.4s, #18
    ushr v<aligned>.2d, v26.2d, #52
    sli v<aligned>.2d, v27.2d, #12
    orr v27.16b, v<aligned>.16b, v<aligned>.16b
    and v<s3>.16b, v27.16b, v<mask18>.16b
    usra v<s3>.4s, v27.4s, #18
    ushr v<aligned>.2d, v25.2d, #52
    sli v<aligned>.2d, v26.2d, #12
    orr v26.16b, v<aligned>.16b, v<aligned>.16b
    and v<s2>.16b, v26.16b, v<mask18>.16b
    usra v<s2>.4s, v26.4s, #18
    ushr v<aligned>.2d, v24.2d, #52
    sli v<aligned>.2d, v25.2d, #12
    orr v25.16b, v<aligned>.16b, v<aligned>.16b
    and v<s1>.16b, v25.16b, v<mask18>.16b
    usra v<s1>.4s, v25.4s, #18
    ushr v<aligned>.2d, v23.2d, #52
    sli v<aligned>.2d, v24.2d, #12
    orr v24.16b, v<aligned>.16b, v<aligned>.16b
    and v<s0>.16b, v24.16b, v<mask18>.16b
    usra v<s0>.4s, v24.4s, #18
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
    sub v24.4s, v24.4s, v<s0>.4s
    mul v24.4s, v24.4s, v<inverse>.4s
    sqdmulh v<floor>.4s, v<s1>.4s, v<magic>.4s
    mls v<s1>.4s, v<floor>.4s, v<divisor>.4s
    sub v25.4s, v25.4s, v<s1>.4s
    mul v25.4s, v25.4s, v<inverse>.4s
    sqdmulh v<floor>.4s, v<s2>.4s, v<magic>.4s
    mls v<s2>.4s, v<floor>.4s, v<divisor>.4s
    sub v26.4s, v26.4s, v<s2>.4s
    mul v26.4s, v26.4s, v<inverse>.4s
    sqdmulh v<floor>.4s, v<s3>.4s, v<magic>.4s
    mls v<s3>.4s, v<floor>.4s, v<divisor>.4s
    sub v27.4s, v27.4s, v<s3>.4s
    mul v27.4s, v27.4s, v<inverse>.4s
    sqdmulh v<floor>.4s, v<s4>.4s, v<magic>.4s
    mls v<s4>.4s, v<floor>.4s, v<divisor>.4s
    sub v28.4s, v28.4s, v<s4>.4s
    mul v28.4s, v28.4s, v<inverse>.4s
    sqdmulh v<floor>.4s, v<s5>.4s, v<magic>.4s
    mls v<s5>.4s, v<floor>.4s, v<divisor>.4s
    sub v29.4s, v29.4s, v<s5>.4s
    mul v29.4s, v29.4s, v<inverse>.4s
    sqdmulh v<floor>.4s, v<s6>.4s, v<magic>.4s
    mls v<s6>.4s, v<floor>.4s, v<divisor>.4s
    sub v30.4s, v30.4s, v<s6>.4s
    mul v30.4s, v30.4s, v<inverse>.4s
    sqdmulh v<floor>.4s, v<s7>.4s, v<magic>.4s
    mls v<s7>.4s, v<floor>.4s, v<divisor>.4s
    sub v31.4s, v31.4s, v<s7>.4s
    mul v31.4s, v31.4s, v<inverse>.4s
    umov x<low0>, v16.d[0]
    umov x<qword>, v24.d[0]
    adds x<low0>, x<low0>, x<qword>
    umov x<low1>, v17.d[0]
    umov x<qword>, v25.d[0]
    adcs x<low1>, x<low1>, x<qword>
    umov x<low2>, v18.d[0]
    umov x<qword>, v26.d[0]
    adcs x<low2>, x<low2>, x<qword>
    umov x<low3>, v19.d[0]
    umov x<qword>, v27.d[0]
    adcs x<low3>, x<low3>, x<qword>
    umov x<low4>, v20.d[0]
    umov x<qword>, v28.d[0]
    adcs x<low4>, x<low4>, x<qword>
    umov x<low5>, v21.d[0]
    umov x<qword>, v29.d[0]
    adcs x<low5>, x<low5>, x<qword>
    umov x<low6>, v22.d[0]
    umov x<qword>, v30.d[0]
    adcs x<low6>, x<low6>, x<qword>
    umov x<low7>, v23.d[0]
    umov x<qword>, v31.d[0]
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
    stp x<low0>, x<low1>, [x0, #384] // @slothy:writes=[field_slot3]
    stp x<low2>, x<low3>, [x0, #400] // @slothy:writes=[field_slot3]
    stp x<low4>, x<low5>, [x0, #416] // @slothy:writes=[field_slot3]
    stp x<low6>, x<low7>, [x0, #432] // @slothy:writes=[field_slot3]
    umov x<low0>, v16.d[1]
    umov x<qword>, v24.d[1]
    adds x<low0>, x<low0>, x<qword>
    umov x<low1>, v17.d[1]
    umov x<qword>, v25.d[1]
    adcs x<low1>, x<low1>, x<qword>
    umov x<low2>, v18.d[1]
    umov x<qword>, v26.d[1]
    adcs x<low2>, x<low2>, x<qword>
    umov x<low3>, v19.d[1]
    umov x<qword>, v27.d[1]
    adcs x<low3>, x<low3>, x<qword>
    umov x<low4>, v20.d[1]
    umov x<qword>, v28.d[1]
    adcs x<low4>, x<low4>, x<qword>
    umov x<low5>, v21.d[1]
    umov x<qword>, v29.d[1]
    adcs x<low5>, x<low5>, x<qword>
    umov x<low6>, v22.d[1]
    umov x<qword>, v30.d[1]
    adcs x<low6>, x<low6>, x<qword>
    umov x<low7>, v23.d[1]
    umov x<qword>, v31.d[1]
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
    stp x<low0>, x<low1>, [x0, #448] // @slothy:writes=[field_slot3]
    stp x<low2>, x<low3>, [x0, #464] // @slothy:writes=[field_slot3]
    stp x<low4>, x<low5>, [x0, #480] // @slothy:writes=[field_slot3]
    stp x<low6>, x<low7>, [x0, #496] // @slothy:writes=[field_slot3]
slothy_zone7_end:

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
