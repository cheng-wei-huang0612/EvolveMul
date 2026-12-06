// @id: gf_fp2_27t2p500m1_xp2a1_modmul__15
// @tags: fp2, karatsuba, neon, canonical, fmov-pack, once-ahead
// @parent: gf_fp2_27t2p500m1_xp2a1_modmul__14
// @note: Load each operand once and stage each native common word ahead of its matching SIMD output.

// x0 = out, x1 = a, x2 = b. Operands and results are canonical.
.text
.p2align 6
.global fe27t2p500m1_xp2a1_mul
.type fe27t2p500m1_xp2a1_mul, %function
fe27t2p500m1_xp2a1_mul:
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
    ldp q16, q17, [x1, #0] // @slothy:reads=[field_buffers]
    ldp q18, q19, [x1, #32] // @slothy:reads=[field_buffers]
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
    ldp q16, q17, [x1, #64] // @slothy:reads=[field_buffers]
    ldp q18, q19, [x1, #96] // @slothy:reads=[field_buffers]
    umov x<imag_operand0>, v16.d[0]
    umov x<imag_operand1>, v16.d[1]
    umov x<imag_operand2>, v17.d[0]
    umov x<imag_operand3>, v17.d[1]
    umov x<imag_operand4>, v18.d[0]
    umov x<imag_operand5>, v18.d[1]
    umov x<imag_operand6>, v19.d[0]
    umov x<imag_operand7>, v19.d[1]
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
    ldp q16, q17, [x2, #0] // @slothy:reads=[field_buffers]
    ldp q18, q19, [x2, #32] // @slothy:reads=[field_buffers]
    umov x<native_right0>, v16.d[0]
    umov x<native_right1>, v16.d[1]
    umov x<native_right2>, v17.d[0]
    umov x<native_right3>, v17.d[1]
    umov x<native_right4>, v18.d[0]
    umov x<native_right5>, v18.d[1]
    umov x<native_right6>, v19.d[0]
    umov x<native_right7>, v19.d[1]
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
    ldp q16, q17, [x2, #64] // @slothy:reads=[field_buffers]
    ldp q18, q19, [x2, #96] // @slothy:reads=[field_buffers]
    mov x<scale>, #0x1b0000000000000
    cmp x<native_right7>, x<scale>
    umov x<imag_right>, v16.d[0]
    sbcs x<native_right0>, x<native_right0>, x<imag_right>
    umov x<imag_right>, v16.d[1]
    sbcs x<native_right1>, x<native_right1>, x<imag_right>
    umov x<imag_right>, v17.d[0]
    sbcs x<native_right2>, x<native_right2>, x<imag_right>
    umov x<imag_right>, v17.d[1]
    sbcs x<native_right3>, x<native_right3>, x<imag_right>
    umov x<imag_right>, v18.d[0]
    sbcs x<native_right4>, x<native_right4>, x<imag_right>
    umov x<imag_right>, v18.d[1]
    sbcs x<native_right5>, x<native_right5>, x<imag_right>
    umov x<imag_right>, v19.d[0]
    sbcs x<native_right6>, x<native_right6>, x<imag_right>
    umov x<imag_right>, v19.d[1]
    sbc x<native_right7>, x<native_right7>, x<imag_right>
    add x<native_right7>, x<native_right7>, x<scale>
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
    dup v<paired_right_top>.2d, v<paired_right_top>.d[0]
    ext v23.16b, v24.16b, v24.16b, #8
    ext v22.16b, v25.16b, v25.16b, #8
    ext v21.16b, v26.16b, v26.16b, #8
    ext v<saved_rotation>.16b, v28.16b, v28.16b, #8
    mov x<column2>, #0
    mul x<column0>, x<imag_operand0>, x<native_right0>
    umulh x<column1>, x<imag_operand0>, x<native_right0>
    mov x<ready0>, x<column0>
    umull v<dual_column0>.2d, v<paired_left0>.2s, v24.2s
    orr v16.16b, v<dual_column0>.16b, v<dual_column0>.16b
    mov x<column0>, #0
    mul x<lo_product>, x<imag_operand0>, x<native_right1>
    umulh x<hi_product>, x<imag_operand0>, x<native_right1>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    umull2 v<dual_column1>.2d, v<paired_left0>.4s, v23.4s
    umlal v<dual_column1>.2d, v<paired_left0>.2s, v23.2s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v16.2d, v<dual_column1>.2d, #30
    mul x<lo_product>, x<imag_operand1>, x<native_right0>
    umulh x<hi_product>, x<imag_operand1>, x<native_right0>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    umull v<dual_column0>.2d, v<paired_left1>.2s, v24.2s
    umlal2 v<dual_column0>.2d, v<paired_left0>.4s, v24.4s
    umlal v<dual_column0>.2d, v<paired_left0>.2s, v25.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    adc x<column0>, x<column0>, xzr
    mov x<ready1>, x<column1>
    sli v16.2d, v<dual_column0>.2d, #60
    ushr v17.2d, v<dual_column0>.2d, #4
    dup v<shared>.2d, x<ready0>
    add v<partial>.2d, v16.2d, v<shared>.2d
    cmhi v<incoming>.2d, v16.2d, v<partial>.2d
    orr v16.16b, v<partial>.16b, v<partial>.16b
    mov x<column1>, #0
    mul x<lo_product>, x<imag_operand0>, x<native_right2>
    umulh x<hi_product>, x<imag_operand0>, x<native_right2>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    umull2 v<dual_column1>.2d, v<paired_left1>.4s, v23.4s
    umlal v<dual_column1>.2d, v<paired_left1>.2s, v23.2s
    umlal2 v<dual_column1>.2d, v<paired_left0>.4s, v22.4s
    umlal v<dual_column1>.2d, v<paired_left0>.2s, v22.2s
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<imag_operand1>, x<native_right1>
    umulh x<hi_product>, x<imag_operand1>, x<native_right1>
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v17.2d, v<dual_column1>.2d, #26
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<imag_operand2>, x<native_right0>
    umull v<dual_column0>.2d, v<paired_left2>.2s, v24.2s
    umlal2 v<dual_column0>.2d, v<paired_left1>.4s, v24.4s
    umlal v<dual_column0>.2d, v<paired_left1>.2s, v25.2s
    umlal2 v<dual_column0>.2d, v<paired_left0>.4s, v25.4s
    umulh x<hi_product>, x<imag_operand2>, x<native_right0>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mov x<ready2>, x<column2>
    umlal v<dual_column0>.2d, v<paired_left0>.2s, v26.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v17.2d, v<dual_column0>.2d, #56
    ushr v18.2d, v<dual_column0>.2d, #8
    dup v<shared>.2d, x<ready1>
    add v<partial>.2d, v17.2d, v<shared>.2d
    cmhi v<generated>.2d, v17.2d, v<partial>.2d
    sub v17.2d, v<partial>.2d, v<incoming>.2d
    cmhi v<overflow>.2d, v<partial>.2d, v17.2d
    orr v<incoming>.16b, v<generated>.16b, v<overflow>.16b
    mov x<column2>, #0
    mul x<lo_product>, x<imag_operand0>, x<native_right3>
    umulh x<hi_product>, x<imag_operand0>, x<native_right3>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    umull2 v<dual_column1>.2d, v<paired_left2>.4s, v23.4s
    umlal v<dual_column1>.2d, v<paired_left2>.2s, v23.2s
    umlal2 v<dual_column1>.2d, v<paired_left1>.4s, v22.4s
    umlal v<dual_column1>.2d, v<paired_left1>.2s, v22.2s
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<imag_operand1>, x<native_right2>
    umulh x<hi_product>, x<imag_operand1>, x<native_right2>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    umlal2 v<dual_column1>.2d, v<paired_left0>.4s, v21.4s
    umlal v<dual_column1>.2d, v<paired_left0>.2s, v21.2s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v18.2d, v<dual_column1>.2d, #22
    mul x<lo_product>, x<imag_operand2>, x<native_right1>
    umulh x<hi_product>, x<imag_operand2>, x<native_right1>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    umull v<dual_column0>.2d, v<paired_left3>.2s, v24.2s
    umlal2 v<dual_column0>.2d, v<paired_left2>.4s, v24.4s
    umlal v<dual_column0>.2d, v<paired_left2>.2s, v25.2s
    umlal2 v<dual_column0>.2d, v<paired_left1>.4s, v25.4s
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<imag_operand3>, x<native_right0>
    umulh x<hi_product>, x<imag_operand3>, x<native_right0>
    adds x<column0>, x<column0>, x<lo_product>
    umlal v<dual_column0>.2d, v<paired_left1>.2s, v26.2s
    umlal2 v<dual_column0>.2d, v<paired_left0>.4s, v26.4s
    umlal v<dual_column0>.2d, v<paired_left0>.2s, v27.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mov x<ready0>, x<column0>
    sli v18.2d, v<dual_column0>.2d, #52
    ushr v19.2d, v<dual_column0>.2d, #12
    dup v<shared>.2d, x<ready2>
    add v<partial>.2d, v18.2d, v<shared>.2d
    cmhi v<generated>.2d, v18.2d, v<partial>.2d
    sub v18.2d, v<partial>.2d, v<incoming>.2d
    cmhi v<overflow>.2d, v<partial>.2d, v18.2d
    orr v<incoming>.16b, v<generated>.16b, v<overflow>.16b
    mov x<column0>, #0
    mul x<lo_product>, x<imag_operand0>, x<native_right4>
    umulh x<hi_product>, x<imag_operand0>, x<native_right4>
    adds x<column1>, x<column1>, x<lo_product>
    umull2 v<dual_column1>.2d, v<paired_left3>.4s, v23.4s
    umlal v<dual_column1>.2d, v<paired_left3>.2s, v23.2s
    umlal2 v<dual_column1>.2d, v<paired_left2>.4s, v22.4s
    umlal v<dual_column1>.2d, v<paired_left2>.2s, v22.2s
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<imag_operand1>, x<native_right3>
    umulh x<hi_product>, x<imag_operand1>, x<native_right3>
    adds x<column1>, x<column1>, x<lo_product>
    umlal2 v<dual_column1>.2d, v<paired_left1>.4s, v21.4s
    umlal v<dual_column1>.2d, v<paired_left1>.2s, v21.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left0>.4s, v<rotated>.4s
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<imag_operand2>, x<native_right2>
    umulh x<hi_product>, x<imag_operand2>, x<native_right2>
    umlal v<dual_column1>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v19.2d, v<dual_column1>.2d, #18
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<imag_operand3>, x<native_right1>
    umull v<dual_column0>.2d, v<paired_left4>.2s, v24.2s
    umlal2 v<dual_column0>.2d, v<paired_left3>.4s, v24.4s
    umlal v<dual_column0>.2d, v<paired_left3>.2s, v25.2s
    umlal2 v<dual_column0>.2d, v<paired_left2>.4s, v25.4s
    umulh x<hi_product>, x<imag_operand3>, x<native_right1>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<imag_operand4>, x<native_right0>
    umlal v<dual_column0>.2d, v<paired_left2>.2s, v26.2s
    umlal2 v<dual_column0>.2d, v<paired_left1>.4s, v26.4s
    umlal v<dual_column0>.2d, v<paired_left1>.2s, v27.2s
    umlal2 v<dual_column0>.2d, v<paired_left0>.4s, v27.4s
    umulh x<hi_product>, x<imag_operand4>, x<native_right0>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mov x<ready1>, x<column1>
    umlal v<dual_column0>.2d, v<paired_left0>.2s, v28.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v19.2d, v<dual_column0>.2d, #48
    ushr v20.2d, v<dual_column0>.2d, #16
    dup v<shared>.2d, x<ready0>
    add v<partial>.2d, v19.2d, v<shared>.2d
    cmhi v<generated>.2d, v19.2d, v<partial>.2d
    sub v19.2d, v<partial>.2d, v<incoming>.2d
    cmhi v<overflow>.2d, v<partial>.2d, v19.2d
    orr v<incoming>.16b, v<generated>.16b, v<overflow>.16b
    mov x<column1>, #0
    mul x<lo_product>, x<imag_operand0>, x<native_right5>
    umulh x<hi_product>, x<imag_operand0>, x<native_right5>
    adds x<column2>, x<column2>, x<lo_product>
    umull2 v<dual_column1>.2d, v<paired_left4>.4s, v23.4s
    umlal v<dual_column1>.2d, v<paired_left4>.2s, v23.2s
    umlal2 v<dual_column1>.2d, v<paired_left3>.4s, v22.4s
    umlal v<dual_column1>.2d, v<paired_left3>.2s, v22.2s
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<imag_operand1>, x<native_right4>
    umulh x<hi_product>, x<imag_operand1>, x<native_right4>
    adds x<column2>, x<column2>, x<lo_product>
    umlal2 v<dual_column1>.2d, v<paired_left2>.4s, v21.4s
    umlal v<dual_column1>.2d, v<paired_left2>.2s, v21.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left1>.4s, v<rotated>.4s
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<imag_operand2>, x<native_right3>
    umulh x<hi_product>, x<imag_operand2>, x<native_right3>
    adds x<column2>, x<column2>, x<lo_product>
    umlal v<dual_column1>.2d, v<paired_left1>.2s, v<rotated>.2s
    umlal2 v<dual_column1>.2d, v<paired_left0>.4s, v<saved_rotation>.4s
    umlal v<dual_column1>.2d, v<paired_left0>.2s, v<saved_rotation>.2s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    sli v20.2d, v<dual_column1>.2d, #14
    mul x<lo_product>, x<imag_operand3>, x<native_right2>
    umulh x<hi_product>, x<imag_operand3>, x<native_right2>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    umull v<dual_column0>.2d, v<paired_left5>.2s, v24.2s
    umlal2 v<dual_column0>.2d, v<paired_left4>.4s, v24.4s
    umlal v<dual_column0>.2d, v<paired_left4>.2s, v25.2s
    umlal2 v<dual_column0>.2d, v<paired_left3>.4s, v25.4s
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<imag_operand4>, x<native_right1>
    umulh x<hi_product>, x<imag_operand4>, x<native_right1>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    umlal v<dual_column0>.2d, v<paired_left3>.2s, v26.2s
    umlal2 v<dual_column0>.2d, v<paired_left2>.4s, v26.4s
    umlal v<dual_column0>.2d, v<paired_left2>.2s, v27.2s
    umlal2 v<dual_column0>.2d, v<paired_left1>.4s, v27.4s
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<imag_operand5>, x<native_right0>
    umulh x<hi_product>, x<imag_operand5>, x<native_right0>
    adds x<column2>, x<column2>, x<lo_product>
    umlal v<dual_column0>.2d, v<paired_left1>.2s, v28.2s
    umlal2 v<dual_column0>.2d, v<paired_left0>.4s, v28.4s
    umlal v<dual_column0>.2d, v<paired_left0>.2s, v29.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mov x<ready2>, x<column2>
    sli v20.2d, v<dual_column0>.2d, #44
    ushr v21.2d, v<dual_column0>.2d, #20
    dup v<shared>.2d, x<ready1>
    add v<partial>.2d, v20.2d, v<shared>.2d
    cmhi v<generated>.2d, v20.2d, v<partial>.2d
    sub v20.2d, v<partial>.2d, v<incoming>.2d
    cmhi v<overflow>.2d, v<partial>.2d, v20.2d
    orr v<incoming>.16b, v<generated>.16b, v<overflow>.16b
    mov x<column2>, #0
    mul x<lo_product>, x<imag_operand0>, x<native_right6>
    umulh x<hi_product>, x<imag_operand0>, x<native_right6>
    adds x<column0>, x<column0>, x<lo_product>
    umull2 v<dual_column1>.2d, v<paired_left5>.4s, v23.4s
    umlal v<dual_column1>.2d, v<paired_left5>.2s, v23.2s
    umlal2 v<dual_column1>.2d, v<paired_left4>.4s, v22.4s
    umlal v<dual_column1>.2d, v<paired_left4>.2s, v22.2s
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<imag_operand1>, x<native_right5>
    umulh x<hi_product>, x<imag_operand1>, x<native_right5>
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<imag_operand2>, x<native_right4>
    umlal2 v<dual_column1>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left2>.2s, v<rotated>.2s
    umlal2 v<dual_column1>.2d, v<paired_left1>.4s, v<saved_rotation>.4s
    umlal v<dual_column1>.2d, v<paired_left1>.2s, v<saved_rotation>.2s
    umulh x<hi_product>, x<imag_operand2>, x<native_right4>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    mul x<lo_product>, x<imag_operand3>, x<native_right3>
    umulh x<hi_product>, x<imag_operand3>, x<native_right3>
    sli v21.2d, v<dual_column1>.2d, #10
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<imag_operand4>, x<native_right2>
    umull v<dual_column0>.2d, v<paired_left6>.2s, v24.2s
    umlal2 v<dual_column0>.2d, v<paired_left5>.4s, v24.4s
    umlal v<dual_column0>.2d, v<paired_left5>.2s, v25.2s
    umlal2 v<dual_column0>.2d, v<paired_left4>.4s, v25.4s
    umulh x<hi_product>, x<imag_operand4>, x<native_right2>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<imag_operand5>, x<native_right1>
    umlal v<dual_column0>.2d, v<paired_left4>.2s, v26.2s
    umlal2 v<dual_column0>.2d, v<paired_left3>.4s, v26.4s
    umlal v<dual_column0>.2d, v<paired_left3>.2s, v27.2s
    umlal2 v<dual_column0>.2d, v<paired_left2>.4s, v27.4s
    umulh x<hi_product>, x<imag_operand5>, x<native_right1>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<imag_operand6>, x<native_right0>
    umlal v<dual_column0>.2d, v<paired_left2>.2s, v28.2s
    umlal2 v<dual_column0>.2d, v<paired_left1>.4s, v28.4s
    umlal v<dual_column0>.2d, v<paired_left1>.2s, v29.2s
    umlal2 v<dual_column0>.2d, v<paired_left0>.4s, v29.4s
    umulh x<hi_product>, x<imag_operand6>, x<native_right0>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mov x<ready0>, x<column0>
    umlal v<dual_column0>.2d, v<paired_left0>.2s, v30.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v21.2d, v<dual_column0>.2d, #40
    ushr v22.2d, v<dual_column0>.2d, #24
    dup v<shared>.2d, x<ready2>
    add v<partial>.2d, v21.2d, v<shared>.2d
    cmhi v<generated>.2d, v21.2d, v<partial>.2d
    sub v21.2d, v<partial>.2d, v<incoming>.2d
    cmhi v<overflow>.2d, v<partial>.2d, v21.2d
    orr v<incoming>.16b, v<generated>.16b, v<overflow>.16b
    mov x<column0>, #0
    mul x<lo_product>, x<imag_operand0>, x<native_right7>
    umull2 v<dual_column1>.2d, v<paired_left6>.4s, v23.4s
    umlal v<dual_column1>.2d, v<paired_left6>.2s, v23.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left5>.4s, v<rotated>.4s
    umulh x<hi_product>, x<imag_operand0>, x<native_right7>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    umlal v<dual_column1>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left4>.2s, v<rotated>.2s
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<imag_operand1>, x<native_right6>
    umulh x<hi_product>, x<imag_operand1>, x<native_right6>
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left3>.2s, v<rotated>.2s
    umlal2 v<dual_column1>.2d, v<paired_left2>.4s, v<saved_rotation>.4s
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    umlal v<dual_column1>.2d, v<paired_left2>.2s, v<saved_rotation>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left1>.2s, v<rotated>.2s
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<imag_operand2>, x<native_right5>
    umulh x<hi_product>, x<imag_operand2>, x<native_right5>
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    adds x<column1>, x<column1>, x<lo_product>
    sli v22.2d, v<dual_column1>.2d, #6
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<imag_operand3>, x<native_right4>
    umull v<dual_column0>.2d, v<paired_left7>.2s, v24.2s
    umlal2 v<dual_column0>.2d, v<paired_left6>.4s, v24.4s
    umlal v<dual_column0>.2d, v<paired_left6>.2s, v25.2s
    umlal2 v<dual_column0>.2d, v<paired_left5>.4s, v25.4s
    umulh x<hi_product>, x<imag_operand3>, x<native_right4>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    umlal v<dual_column0>.2d, v<paired_left5>.2s, v26.2s
    umlal2 v<dual_column0>.2d, v<paired_left4>.4s, v26.4s
    umlal v<dual_column0>.2d, v<paired_left4>.2s, v27.2s
    umlal2 v<dual_column0>.2d, v<paired_left3>.4s, v27.4s
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<imag_operand4>, x<native_right3>
    umulh x<hi_product>, x<imag_operand4>, x<native_right3>
    umlal v<dual_column0>.2d, v<paired_left3>.2s, v28.2s
    umlal2 v<dual_column0>.2d, v<paired_left2>.4s, v28.4s
    umlal v<dual_column0>.2d, v<paired_left2>.2s, v29.2s
    umlal2 v<dual_column0>.2d, v<paired_left1>.4s, v29.4s
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    umlal v<dual_column0>.2d, v<paired_left1>.2s, v30.2s
    umlal2 v<dual_column0>.2d, v<paired_left0>.4s, v30.4s
    umlal v<dual_column0>.2d, v<paired_left0>.2s, v31.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    mul x<lo_product>, x<imag_operand5>, x<native_right2>
    umulh x<hi_product>, x<imag_operand5>, x<native_right2>
    sli v22.2d, v<dual_column0>.2d, #36
    ushr v23.2d, v<dual_column0>.2d, #28
    dup v<shared>.2d, x<ready0>
    add v<partial>.2d, v22.2d, v<shared>.2d
    cmhi v<generated>.2d, v22.2d, v<partial>.2d
    sub v22.2d, v<partial>.2d, v<incoming>.2d
    cmhi v<overflow>.2d, v<partial>.2d, v22.2d
    orr v<incoming>.16b, v<generated>.16b, v<overflow>.16b
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull2 v<dual_column1>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<imag_operand6>, x<native_right1>
    umlal2 v<dual_column1>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left5>.4s, v<rotated>.4s
    umulh x<hi_product>, x<imag_operand6>, x<native_right1>
    adds x<column1>, x<column1>, x<lo_product>
    umlal v<dual_column1>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left4>.2s, v<rotated>.2s
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    umlal2 v<dual_column1>.2d, v<paired_left3>.4s, v<saved_rotation>.4s
    umlal v<dual_column1>.2d, v<paired_left3>.2s, v<saved_rotation>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left2>.4s, v<rotated>.4s
    mul x<lo_product>, x<imag_operand7>, x<native_right0>
    umulh x<hi_product>, x<imag_operand7>, x<native_right0>
    adds x<column1>, x<column1>, x<lo_product>
    umlal v<dual_column1>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left1>.2s, v<rotated>.2s
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    mov x<ready1>, x<column1>
    sli v23.2d, v<dual_column1>.2d, #2
    mov x<column1>, #0
    mul x<lo_product>, x<imag_operand1>, x<native_right7>
    umulh x<hi_product>, x<imag_operand1>, x<native_right7>
    umull v<dual_column0>.2d, v<paired_left8>.2s, v24.2s
    umlal2 v<dual_column0>.2d, v<paired_left7>.4s, v24.4s
    umlal v<dual_column0>.2d, v<paired_left7>.2s, v25.2s
    umlal2 v<dual_column0>.2d, v<paired_left6>.4s, v25.4s
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<imag_operand2>, x<native_right6>
    umlal v<dual_column0>.2d, v<paired_left6>.2s, v26.2s
    umlal2 v<dual_column0>.2d, v<paired_left5>.4s, v26.4s
    umlal v<dual_column0>.2d, v<paired_left5>.2s, v27.2s
    umlal2 v<dual_column0>.2d, v<paired_left4>.4s, v27.4s
    umulh x<hi_product>, x<imag_operand2>, x<native_right6>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    umlal v<dual_column0>.2d, v<paired_left4>.2s, v28.2s
    umlal2 v<dual_column0>.2d, v<paired_left3>.4s, v28.4s
    umlal v<dual_column0>.2d, v<paired_left3>.2s, v29.2s
    umlal2 v<dual_column0>.2d, v<paired_left2>.4s, v29.4s
    mul x<lo_product>, x<imag_operand3>, x<native_right5>
    umulh x<hi_product>, x<imag_operand3>, x<native_right5>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    umlal v<dual_column0>.2d, v<paired_left2>.2s, v30.2s
    umlal2 v<dual_column0>.2d, v<paired_left1>.4s, v30.4s
    umlal v<dual_column0>.2d, v<paired_left1>.2s, v31.2s
    umlal2 v<dual_column0>.2d, v<paired_left0>.4s, v31.4s
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<imag_operand4>, x<native_right4>
    umulh x<hi_product>, x<imag_operand4>, x<native_right4>
    umlal v<dual_column0>.2d, v<paired_left0>.2s, v<paired_right_top>.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v23.2d, v<dual_column0>.2d, #32
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull v<dual_column1>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left7>.4s, v<rotated>.4s
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<imag_operand5>, x<native_right3>
    umulh x<hi_product>, x<imag_operand5>, x<native_right3>
    umlal v<dual_column1>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left6>.2s, v<rotated>.2s
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left5>.2s, v<rotated>.2s
    umlal2 v<dual_column1>.2d, v<paired_left4>.4s, v<saved_rotation>.4s
    mul x<lo_product>, x<imag_operand6>, x<native_right2>
    umulh x<hi_product>, x<imag_operand6>, x<native_right2>
    adds x<column2>, x<column2>, x<lo_product>
    umlal v<dual_column1>.2d, v<paired_left4>.2s, v<saved_rotation>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left3>.2s, v<rotated>.2s
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<imag_operand7>, x<native_right1>
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umulh x<hi_product>, x<imag_operand7>, x<native_right1>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    umlal2 v<dual_column1>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left1>.2s, v<rotated>.2s
    umlal2 v<dual_column1>.2d, v<paired_left0>.4s, v<paired_right_top>.4s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    adc x<column1>, x<column1>, xzr
    mov x<ready2>, x<column2>
    sli v23.2d, v<dual_column1>.2d, #62
    ushr v24.2d, v<dual_column1>.2d, #2
    dup v<shared>.2d, x<ready1>
    add v<partial>.2d, v23.2d, v<shared>.2d
    cmhi v<generated>.2d, v23.2d, v<partial>.2d
    sub v23.2d, v<partial>.2d, v<incoming>.2d
    cmhi v<overflow>.2d, v<partial>.2d, v23.2d
    orr v<incoming>.16b, v<generated>.16b, v<overflow>.16b
    mov x<column2>, #0
    mul x<lo_product>, x<imag_operand2>, x<native_right7>
    umulh x<hi_product>, x<imag_operand2>, x<native_right7>
    umull v<dual_column0>.2d, v<paired_left8>.2s, v25.2s
    umlal2 v<dual_column0>.2d, v<paired_left7>.4s, v25.4s
    umlal v<dual_column0>.2d, v<paired_left7>.2s, v26.2s
    umlal2 v<dual_column0>.2d, v<paired_left6>.4s, v26.4s
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<imag_operand3>, x<native_right6>
    umlal v<dual_column0>.2d, v<paired_left6>.2s, v27.2s
    umlal2 v<dual_column0>.2d, v<paired_left5>.4s, v27.4s
    umlal v<dual_column0>.2d, v<paired_left5>.2s, v28.2s
    umlal2 v<dual_column0>.2d, v<paired_left4>.4s, v28.4s
    umulh x<hi_product>, x<imag_operand3>, x<native_right6>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    umlal v<dual_column0>.2d, v<paired_left4>.2s, v29.2s
    umlal2 v<dual_column0>.2d, v<paired_left3>.4s, v29.4s
    umlal v<dual_column0>.2d, v<paired_left3>.2s, v30.2s
    umlal2 v<dual_column0>.2d, v<paired_left2>.4s, v30.4s
    mul x<lo_product>, x<imag_operand4>, x<native_right5>
    umulh x<hi_product>, x<imag_operand4>, x<native_right5>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    umlal v<dual_column0>.2d, v<paired_left2>.2s, v31.2s
    umlal2 v<dual_column0>.2d, v<paired_left1>.4s, v31.4s
    umlal v<dual_column0>.2d, v<paired_left1>.2s, v<paired_right_top>.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    adc x<column2>, x<column2>, xzr
    sli v24.2d, v<dual_column0>.2d, #28
    mul x<lo_product>, x<imag_operand5>, x<native_right4>
    umulh x<hi_product>, x<imag_operand5>, x<native_right4>
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umull v<dual_column1>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left7>.4s, v<rotated>.4s
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    umlal v<dual_column1>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left6>.2s, v<rotated>.2s
    mul x<lo_product>, x<imag_operand6>, x<native_right3>
    umulh x<hi_product>, x<imag_operand6>, x<native_right3>
    adds x<column0>, x<column0>, x<lo_product>
    umlal2 v<dual_column1>.2d, v<paired_left5>.4s, v<saved_rotation>.4s
    umlal v<dual_column1>.2d, v<paired_left5>.2s, v<saved_rotation>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left4>.4s, v<rotated>.4s
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<imag_operand7>, x<native_right2>
    umlal v<dual_column1>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left3>.2s, v<rotated>.2s
    umulh x<hi_product>, x<imag_operand7>, x<native_right2>
    adds x<column0>, x<column0>, x<lo_product>
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left2>.2s, v<rotated>.2s
    umlal2 v<dual_column1>.2d, v<paired_left1>.4s, v<paired_right_top>.4s
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mov x<ready0>, x<column0>
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v24.2d, v<dual_column1>.2d, #58
    ushr v25.2d, v<dual_column1>.2d, #6
    dup v<shared>.2d, x<ready2>
    add v<partial>.2d, v24.2d, v<shared>.2d
    cmhi v<generated>.2d, v24.2d, v<partial>.2d
    sub v24.2d, v<partial>.2d, v<incoming>.2d
    cmhi v<overflow>.2d, v<partial>.2d, v24.2d
    orr v<incoming>.16b, v<generated>.16b, v<overflow>.16b
    mov x<column0>, #0
    mul x<lo_product>, x<imag_operand3>, x<native_right7>
    umulh x<hi_product>, x<imag_operand3>, x<native_right7>
    umull v<dual_column0>.2d, v<paired_left8>.2s, v26.2s
    umlal2 v<dual_column0>.2d, v<paired_left7>.4s, v26.4s
    umlal v<dual_column0>.2d, v<paired_left7>.2s, v27.2s
    umlal2 v<dual_column0>.2d, v<paired_left6>.4s, v27.4s
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    umlal v<dual_column0>.2d, v<paired_left6>.2s, v28.2s
    umlal2 v<dual_column0>.2d, v<paired_left5>.4s, v28.4s
    umlal v<dual_column0>.2d, v<paired_left5>.2s, v29.2s
    umlal2 v<dual_column0>.2d, v<paired_left4>.4s, v29.4s
    mul x<lo_product>, x<imag_operand4>, x<native_right6>
    umulh x<hi_product>, x<imag_operand4>, x<native_right6>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    umlal v<dual_column0>.2d, v<paired_left4>.2s, v30.2s
    umlal2 v<dual_column0>.2d, v<paired_left3>.4s, v30.4s
    umlal v<dual_column0>.2d, v<paired_left3>.2s, v31.2s
    umlal2 v<dual_column0>.2d, v<paired_left2>.4s, v31.4s
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<imag_operand5>, x<native_right5>
    umulh x<hi_product>, x<imag_operand5>, x<native_right5>
    umlal v<dual_column0>.2d, v<paired_left2>.2s, v<paired_right_top>.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v25.2d, v<dual_column0>.2d, #24
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umull v<dual_column1>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left7>.4s, v<rotated>.4s
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<imag_operand6>, x<native_right4>
    umulh x<hi_product>, x<imag_operand6>, x<native_right4>
    umlal v<dual_column1>.2d, v<paired_left7>.2s, v<rotated>.2s
    umlal2 v<dual_column1>.2d, v<paired_left6>.4s, v<saved_rotation>.4s
    umlal v<dual_column1>.2d, v<paired_left6>.2s, v<saved_rotation>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    umlal2 v<dual_column1>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left4>.4s, v<rotated>.4s
    mul x<lo_product>, x<imag_operand7>, x<native_right3>
    umulh x<hi_product>, x<imag_operand7>, x<native_right3>
    adds x<column1>, x<column1>, x<lo_product>
    umlal v<dual_column1>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left3>.2s, v<rotated>.2s
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mov x<ready1>, x<column1>
    umlal2 v<dual_column1>.2d, v<paired_left2>.4s, v<paired_right_top>.4s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v25.2d, v<dual_column1>.2d, #54
    ushr v26.2d, v<dual_column1>.2d, #10
    dup v<shared>.2d, x<ready0>
    add v<partial>.2d, v25.2d, v<shared>.2d
    cmhi v<generated>.2d, v25.2d, v<partial>.2d
    sub v25.2d, v<partial>.2d, v<incoming>.2d
    cmhi v<overflow>.2d, v<partial>.2d, v25.2d
    orr v<incoming>.16b, v<generated>.16b, v<overflow>.16b
    mov x<column1>, #0
    mul x<lo_product>, x<imag_operand4>, x<native_right7>
    umulh x<hi_product>, x<imag_operand4>, x<native_right7>
    umull v<dual_column0>.2d, v<paired_left8>.2s, v27.2s
    umlal2 v<dual_column0>.2d, v<paired_left7>.4s, v27.4s
    umlal v<dual_column0>.2d, v<paired_left7>.2s, v28.2s
    umlal2 v<dual_column0>.2d, v<paired_left6>.4s, v28.4s
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    umlal v<dual_column0>.2d, v<paired_left6>.2s, v29.2s
    umlal2 v<dual_column0>.2d, v<paired_left5>.4s, v29.4s
    umlal v<dual_column0>.2d, v<paired_left5>.2s, v30.2s
    umlal2 v<dual_column0>.2d, v<paired_left4>.4s, v30.4s
    mul x<lo_product>, x<imag_operand5>, x<native_right6>
    umulh x<hi_product>, x<imag_operand5>, x<native_right6>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    umlal v<dual_column0>.2d, v<paired_left4>.2s, v31.2s
    umlal2 v<dual_column0>.2d, v<paired_left3>.4s, v31.4s
    umlal v<dual_column0>.2d, v<paired_left3>.2s, v<paired_right_top>.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    adc x<column1>, x<column1>, xzr
    sli v26.2d, v<dual_column0>.2d, #20
    mul x<lo_product>, x<imag_operand6>, x<native_right5>
    umulh x<hi_product>, x<imag_operand6>, x<native_right5>
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umull v<dual_column1>.2d, v<paired_left8>.2s, v<rotated>.2s
    umlal2 v<dual_column1>.2d, v<paired_left7>.4s, v<saved_rotation>.4s
    umlal v<dual_column1>.2d, v<paired_left7>.2s, v<saved_rotation>.2s
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    mul x<lo_product>, x<imag_operand7>, x<native_right4>
    umulh x<hi_product>, x<imag_operand7>, x<native_right4>
    umlal2 v<dual_column1>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left4>.4s, v<rotated>.4s
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    umlal v<dual_column1>.2d, v<paired_left4>.2s, v<rotated>.2s
    umlal2 v<dual_column1>.2d, v<paired_left3>.4s, v<paired_right_top>.4s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v26.2d, v<dual_column1>.2d, #50
    mov x<ready2>, x<column2>
    ushr v27.2d, v<dual_column1>.2d, #14
    dup v<shared>.2d, x<ready1>
    add v<partial>.2d, v26.2d, v<shared>.2d
    cmhi v<generated>.2d, v26.2d, v<partial>.2d
    sub v26.2d, v<partial>.2d, v<incoming>.2d
    cmhi v<overflow>.2d, v<partial>.2d, v26.2d
    orr v<incoming>.16b, v<generated>.16b, v<overflow>.16b
    mov x<column2>, #0
    mul x<lo_product>, x<imag_operand5>, x<native_right7>
    umull v<dual_column0>.2d, v<paired_left8>.2s, v28.2s
    umlal2 v<dual_column0>.2d, v<paired_left7>.4s, v28.4s
    umlal v<dual_column0>.2d, v<paired_left7>.2s, v29.2s
    umlal2 v<dual_column0>.2d, v<paired_left6>.4s, v29.4s
    umulh x<hi_product>, x<imag_operand5>, x<native_right7>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    umlal v<dual_column0>.2d, v<paired_left6>.2s, v30.2s
    umlal2 v<dual_column0>.2d, v<paired_left5>.4s, v30.4s
    umlal v<dual_column0>.2d, v<paired_left5>.2s, v31.2s
    umlal2 v<dual_column0>.2d, v<paired_left4>.4s, v31.4s
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<imag_operand6>, x<native_right6>
    umulh x<hi_product>, x<imag_operand6>, x<native_right6>
    umlal v<dual_column0>.2d, v<paired_left4>.2s, v<paired_right_top>.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v27.2d, v<dual_column0>.2d, #16
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    umull v<dual_column1>.2d, v<paired_left8>.2s, v<saved_rotation>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left7>.2s, v<rotated>.2s
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<imag_operand7>, x<native_right5>
    umulh x<hi_product>, x<imag_operand7>, x<native_right5>
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    umlal2 v<dual_column1>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left5>.2s, v<rotated>.2s
    umlal2 v<dual_column1>.2d, v<paired_left4>.4s, v<paired_right_top>.4s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    adc x<column2>, x<column2>, xzr
    mov x<ready0>, x<column0>
    sli v27.2d, v<dual_column1>.2d, #46
    ushr v28.2d, v<dual_column1>.2d, #18
    dup v<shared>.2d, x<ready2>
    add v<partial>.2d, v27.2d, v<shared>.2d
    cmhi v<generated>.2d, v27.2d, v<partial>.2d
    sub v27.2d, v<partial>.2d, v<incoming>.2d
    cmhi v<overflow>.2d, v<partial>.2d, v27.2d
    orr v<incoming>.16b, v<generated>.16b, v<overflow>.16b
    mov x<column0>, #0
    mul x<lo_product>, x<imag_operand6>, x<native_right7>
    umull v<dual_column0>.2d, v<paired_left8>.2s, v29.2s
    umlal2 v<dual_column0>.2d, v<paired_left7>.4s, v29.4s
    umlal v<dual_column0>.2d, v<paired_left7>.2s, v30.2s
    umlal2 v<dual_column0>.2d, v<paired_left6>.4s, v30.4s
    umulh x<hi_product>, x<imag_operand6>, x<native_right7>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    umlal v<dual_column0>.2d, v<paired_left6>.2s, v31.2s
    umlal2 v<dual_column0>.2d, v<paired_left5>.4s, v31.4s
    umlal v<dual_column0>.2d, v<paired_left5>.2s, v<paired_right_top>.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    adc x<column0>, x<column0>, xzr
    sli v28.2d, v<dual_column0>.2d, #12
    mul x<lo_product>, x<imag_operand7>, x<native_right6>
    umulh x<hi_product>, x<imag_operand7>, x<native_right6>
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umull v<dual_column1>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left7>.4s, v<rotated>.4s
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    umlal v<dual_column1>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left6>.2s, v<rotated>.2s
    adc x<column0>, x<column0>, xzr
    mov x<ready1>, x<column1>
    umlal2 v<dual_column1>.2d, v<paired_left5>.4s, v<paired_right_top>.4s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v28.2d, v<dual_column1>.2d, #42
    ushr v29.2d, v<dual_column1>.2d, #22
    dup v<shared>.2d, x<ready0>
    add v<partial>.2d, v28.2d, v<shared>.2d
    cmhi v<generated>.2d, v28.2d, v<partial>.2d
    sub v28.2d, v<partial>.2d, v<incoming>.2d
    cmhi v<overflow>.2d, v<partial>.2d, v28.2d
    orr v<incoming>.16b, v<generated>.16b, v<overflow>.16b
    mov x<column1>, #0
    umull v<dual_column0>.2d, v<paired_left8>.2s, v30.2s
    umlal2 v<dual_column0>.2d, v<paired_left7>.4s, v30.4s
    umlal v<dual_column0>.2d, v<paired_left7>.2s, v31.2s
    umlal2 v<dual_column0>.2d, v<paired_left6>.4s, v31.4s
    mul x<lo_product>, x<imag_operand7>, x<native_right7>
    umulh x<hi_product>, x<imag_operand7>, x<native_right7>
    umlal v<dual_column0>.2d, v<paired_left6>.2s, v<paired_right_top>.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v29.2d, v<dual_column0>.2d, #8
    adds x<column2>, x<column2>, x<lo_product>
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umull v<dual_column1>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left7>.4s, v<rotated>.4s
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    umlal v<dual_column1>.2d, v<paired_left7>.2s, v<rotated>.2s
    umlal2 v<dual_column1>.2d, v<paired_left6>.4s, v<paired_right_top>.4s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v29.2d, v<dual_column1>.2d, #38
    mov x<ready2>, x<column2>
    ushr v30.2d, v<dual_column1>.2d, #26
    dup v<shared>.2d, x<ready1>
    add v<partial>.2d, v29.2d, v<shared>.2d
    cmhi v<generated>.2d, v29.2d, v<partial>.2d
    sub v29.2d, v<partial>.2d, v<incoming>.2d
    cmhi v<overflow>.2d, v<partial>.2d, v29.2d
    orr v<incoming>.16b, v<generated>.16b, v<overflow>.16b
    umull v<dual_column0>.2d, v<paired_left8>.2s, v31.2s
    umlal2 v<dual_column0>.2d, v<paired_left7>.4s, v31.4s
    umlal v<dual_column0>.2d, v<paired_left7>.2s, v<paired_right_top>.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    mov x<ready0>, x<column0>
    sli v30.2d, v<dual_column0>.2d, #4
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umull v<dual_column1>.2d, v<paired_left8>.2s, v<rotated>.2s
    umlal2 v<dual_column1>.2d, v<paired_left7>.4s, v<paired_right_top>.4s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v30.2d, v<dual_column1>.2d, #34
    dup v<shared>.2d, x<ready2>
    add v<partial>.2d, v30.2d, v<shared>.2d
    cmhi v<generated>.2d, v30.2d, v<partial>.2d
    sub v30.2d, v<partial>.2d, v<incoming>.2d
    cmhi v<overflow>.2d, v<partial>.2d, v30.2d
    orr v<incoming>.16b, v<generated>.16b, v<overflow>.16b
    umull v<dual_column0>.2d, v<paired_left8>.2s, v<paired_right_top>.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    orr v31.16b, v<dual_column0>.16b, v<dual_column0>.16b
    dup v<shared>.2d, x<ready0>
    add v<partial>.2d, v31.2d, v<shared>.2d
    sub v31.2d, v<partial>.2d, v<incoming>.2d
slothy_zone0_end:

slothy_zone1_begin:
    movz x<inverse>, #0xda13
    movk x<inverse>, #0x684b, lsl #16
    movk x<inverse>, #0xa12f, lsl #32
    movk x<inverse>, #0x84bd, lsl #48
    lsl x<reciprocal>, x<inverse>, #1
    mov x<bias>, #0x3600000000000000
    mov x<divisor>, #27
    ushr v<slice>.2d, v30.2d, #52
    sli v<slice>.2d, v31.2d, #12
    umov x<h_word>, v<slice>.d[0]
    and x<folded>, x<h_word>, #0x3fffffffffffff
    add x<suffix0>, x<folded>, x<h_word>, lsr #54
    add x<biased>, x<suffix0>, x<bias>
    umulh x<units>, x<biased>, x<reciprocal>
    sub x<difference>, x<h_word>, x<biased>
    madd x<real_q7>, x<difference>, x<inverse>, x<units>
    umov x<h_word>, v<slice>.d[1]
    and x<folded>, x<h_word>, #0x3fffffffffffff
    add x<suffix1>, x<folded>, x<h_word>, lsr #54
    add x<biased>, x<suffix1>, x<bias>
    umulh x<units>, x<biased>, x<reciprocal>
    sub x<difference>, x<h_word>, x<biased>
    madd x<imag_q7>, x<difference>, x<inverse>, x<units>
    ushr v<slice>.2d, v29.2d, #52
    sli v<slice>.2d, v30.2d, #12
    umov x<h_word>, v<slice>.d[0]
    and x<folded>, x<h_word>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<h_word>, lsr #54
    sub x<suffix0>, x<folded>, x<suffix0>, lsl #1
    add x<biased>, x<suffix0>, x<bias>
    umulh x<units>, x<biased>, x<reciprocal>
    sub x<difference>, x<h_word>, x<biased>
    madd x<real_q6>, x<difference>, x<inverse>, x<units>
    umov x<h_word>, v<slice>.d[1]
    and x<folded>, x<h_word>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<h_word>, lsr #54
    sub x<suffix1>, x<folded>, x<suffix1>, lsl #1
    add x<biased>, x<suffix1>, x<bias>
    umulh x<units>, x<biased>, x<reciprocal>
    sub x<difference>, x<h_word>, x<biased>
    madd x<imag_q6>, x<difference>, x<inverse>, x<units>
    ushr v<slice>.2d, v28.2d, #52
    sli v<slice>.2d, v29.2d, #12
    umov x<h_word>, v<slice>.d[0]
    and x<folded>, x<h_word>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<h_word>, lsr #54
    sub x<suffix0>, x<folded>, x<suffix0>, lsl #1
    add x<biased>, x<suffix0>, x<bias>
    umulh x<units>, x<biased>, x<reciprocal>
    sub x<difference>, x<h_word>, x<biased>
    madd x<real_q5>, x<difference>, x<inverse>, x<units>
    umov x<h_word>, v<slice>.d[1]
    and x<folded>, x<h_word>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<h_word>, lsr #54
    sub x<suffix1>, x<folded>, x<suffix1>, lsl #1
    add x<biased>, x<suffix1>, x<bias>
    umulh x<units>, x<biased>, x<reciprocal>
    sub x<difference>, x<h_word>, x<biased>
    madd x<imag_q5>, x<difference>, x<inverse>, x<units>
    ushr v<slice>.2d, v27.2d, #52
    sli v<slice>.2d, v28.2d, #12
    umov x<h_word>, v<slice>.d[0]
    and x<folded>, x<h_word>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<h_word>, lsr #54
    sub x<suffix0>, x<folded>, x<suffix0>, lsl #1
    add x<biased>, x<suffix0>, x<bias>
    umulh x<units>, x<biased>, x<reciprocal>
    sub x<difference>, x<h_word>, x<biased>
    madd x<real_q4>, x<difference>, x<inverse>, x<units>
    umov x<h_word>, v<slice>.d[1]
    and x<folded>, x<h_word>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<h_word>, lsr #54
    sub x<suffix1>, x<folded>, x<suffix1>, lsl #1
    add x<biased>, x<suffix1>, x<bias>
    umulh x<units>, x<biased>, x<reciprocal>
    sub x<difference>, x<h_word>, x<biased>
    madd x<imag_q4>, x<difference>, x<inverse>, x<units>
    ushr v<slice>.2d, v26.2d, #52
    sli v<slice>.2d, v27.2d, #12
    umov x<h_word>, v<slice>.d[0]
    and x<folded>, x<h_word>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<h_word>, lsr #54
    sub x<suffix0>, x<folded>, x<suffix0>, lsl #1
    add x<biased>, x<suffix0>, x<bias>
    umulh x<units>, x<biased>, x<reciprocal>
    sub x<difference>, x<h_word>, x<biased>
    madd x<real_q3>, x<difference>, x<inverse>, x<units>
    umov x<h_word>, v<slice>.d[1]
    and x<folded>, x<h_word>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<h_word>, lsr #54
    sub x<suffix1>, x<folded>, x<suffix1>, lsl #1
    add x<biased>, x<suffix1>, x<bias>
    umulh x<units>, x<biased>, x<reciprocal>
    sub x<difference>, x<h_word>, x<biased>
    madd x<imag_q3>, x<difference>, x<inverse>, x<units>
    ushr v<slice>.2d, v25.2d, #52
    sli v<slice>.2d, v26.2d, #12
    umov x<h_word>, v<slice>.d[0]
    and x<folded>, x<h_word>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<h_word>, lsr #54
    sub x<suffix0>, x<folded>, x<suffix0>, lsl #1
    add x<biased>, x<suffix0>, x<bias>
    umulh x<units>, x<biased>, x<reciprocal>
    sub x<difference>, x<h_word>, x<biased>
    madd x<real_q2>, x<difference>, x<inverse>, x<units>
    umov x<h_word>, v<slice>.d[1]
    and x<folded>, x<h_word>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<h_word>, lsr #54
    sub x<suffix1>, x<folded>, x<suffix1>, lsl #1
    add x<biased>, x<suffix1>, x<bias>
    umulh x<units>, x<biased>, x<reciprocal>
    sub x<difference>, x<h_word>, x<biased>
    madd x<imag_q2>, x<difference>, x<inverse>, x<units>
    ushr v<slice>.2d, v24.2d, #52
    sli v<slice>.2d, v25.2d, #12
    umov x<h_word>, v<slice>.d[0]
    and x<folded>, x<h_word>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<h_word>, lsr #54
    sub x<suffix0>, x<folded>, x<suffix0>, lsl #1
    add x<biased>, x<suffix0>, x<bias>
    umulh x<units>, x<biased>, x<reciprocal>
    sub x<difference>, x<h_word>, x<biased>
    madd x<real_q1>, x<difference>, x<inverse>, x<units>
    umov x<h_word>, v<slice>.d[1]
    and x<folded>, x<h_word>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<h_word>, lsr #54
    sub x<suffix1>, x<folded>, x<suffix1>, lsl #1
    add x<biased>, x<suffix1>, x<bias>
    umulh x<units>, x<biased>, x<reciprocal>
    sub x<difference>, x<h_word>, x<biased>
    madd x<imag_q1>, x<difference>, x<inverse>, x<units>
    ushr v<slice>.2d, v23.2d, #52
    sli v<slice>.2d, v24.2d, #12
    umov x<h_word>, v<slice>.d[0]
    and x<folded>, x<h_word>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<h_word>, lsr #54
    sub x<suffix0>, x<folded>, x<suffix0>, lsl #1
    add x<biased>, x<suffix0>, x<bias>
    umulh x<units>, x<biased>, x<reciprocal>
    sub x<difference>, x<h_word>, x<biased>
    madd x<real_q0>, x<difference>, x<inverse>, x<units>
    msub x<r0>, x<units>, x<divisor>, x<biased>
    umov x<h_word>, v<slice>.d[1]
    and x<folded>, x<h_word>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<h_word>, lsr #54
    sub x<suffix1>, x<folded>, x<suffix1>, lsl #1
    add x<biased>, x<suffix1>, x<bias>
    umulh x<units>, x<biased>, x<reciprocal>
    sub x<difference>, x<h_word>, x<biased>
    madd x<imag_q0>, x<difference>, x<inverse>, x<units>
    msub x<r1>, x<units>, x<divisor>, x<biased>
    umov x<low_word>, v16.d[0]
    adds x<real_q0>, x<real_q0>, x<low_word>
    umov x<low_word>, v17.d[0]
    adcs x<real_q1>, x<real_q1>, x<low_word>
    umov x<low_word>, v18.d[0]
    adcs x<real_q2>, x<real_q2>, x<low_word>
    umov x<low_word>, v19.d[0]
    adcs x<real_q3>, x<real_q3>, x<low_word>
    umov x<low_word>, v20.d[0]
    adcs x<real_q4>, x<real_q4>, x<low_word>
    umov x<low_word>, v21.d[0]
    adcs x<real_q5>, x<real_q5>, x<low_word>
    umov x<low_word>, v22.d[0]
    adcs x<real_q6>, x<real_q6>, x<low_word>
    umov x<low_word>, v23.d[0]
    and x<low_word>, x<low_word>, #0xfffffffffffff
    orr x<low_word>, x<low_word>, x<r0>, lsl #52
    adc x<real_q7>, x<real_q7>, x<low_word>
    lsr x<h>, x<real_q7>, #52
    add x<nine>, x<h>, x<h>, lsl #3
    add x<estimate>, x<h>, x<nine>, lsl #1
    lsr x<k>, x<estimate>, #9
    mov x<scale>, #0x1b0000000000000
    msub x<real_q7>, x<k>, x<scale>, x<real_q7>
    mov x<ones>, #0xffffffffffffffff
    sub x<top_limit>, x<scale>, #1
    and x<lo_pair>, x<real_q1>, x<real_q2>
    and x<mid_pair>, x<real_q3>, x<real_q4>
    and x<hi_pair>, x<real_q5>, x<real_q6>
    and x<upper>, x<lo_pair>, x<mid_pair>
    and x<upper>, x<upper>, x<hi_pair>
    eor x<threshold>, x<real_q0>, x<ones>
    cmp x<real_q7>, x<top_limit>
    ccmp x<upper>, x<ones>, #0, eq
    ccmp x<k>, x<threshold>, #0, eq
    csel x<adjust>, x<scale>, xzr, cs
    adcs x<real_q0>, x<real_q0>, x<k>
    adcs x<real_q1>, x<real_q1>, xzr
    adcs x<real_q2>, x<real_q2>, xzr
    adcs x<real_q3>, x<real_q3>, xzr
    adcs x<real_q4>, x<real_q4>, xzr
    adcs x<real_q5>, x<real_q5>, xzr
    adcs x<real_q6>, x<real_q6>, xzr
    adc x<real_q7>, x<real_q7>, xzr
    sub x<real_q7>, x<real_q7>, x<adjust>
    stp x<real_q0>, x<real_q1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<real_q2>, x<real_q3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<real_q4>, x<real_q5>, [x0, #32] // @slothy:writes=[field_buffers]
    stp x<real_q6>, x<real_q7>, [x0, #48] // @slothy:writes=[field_buffers]
    umov x<low_word>, v16.d[1]
    adds x<imag_q0>, x<imag_q0>, x<low_word>
    umov x<low_word>, v17.d[1]
    adcs x<imag_q1>, x<imag_q1>, x<low_word>
    umov x<low_word>, v18.d[1]
    adcs x<imag_q2>, x<imag_q2>, x<low_word>
    umov x<low_word>, v19.d[1]
    adcs x<imag_q3>, x<imag_q3>, x<low_word>
    umov x<low_word>, v20.d[1]
    adcs x<imag_q4>, x<imag_q4>, x<low_word>
    umov x<low_word>, v21.d[1]
    adcs x<imag_q5>, x<imag_q5>, x<low_word>
    umov x<low_word>, v22.d[1]
    adcs x<imag_q6>, x<imag_q6>, x<low_word>
    umov x<low_word>, v23.d[1]
    and x<low_word>, x<low_word>, #0xfffffffffffff
    orr x<low_word>, x<low_word>, x<r1>, lsl #52
    adc x<imag_q7>, x<imag_q7>, x<low_word>
    lsr x<h>, x<imag_q7>, #52
    add x<nine>, x<h>, x<h>, lsl #3
    add x<estimate>, x<h>, x<nine>, lsl #1
    lsr x<k>, x<estimate>, #9
    mov x<scale>, #0x1b0000000000000
    msub x<imag_q7>, x<k>, x<scale>, x<imag_q7>
    mov x<ones>, #0xffffffffffffffff
    sub x<top_limit>, x<scale>, #1
    and x<lo_pair>, x<imag_q1>, x<imag_q2>
    and x<mid_pair>, x<imag_q3>, x<imag_q4>
    and x<hi_pair>, x<imag_q5>, x<imag_q6>
    and x<upper>, x<lo_pair>, x<mid_pair>
    and x<upper>, x<upper>, x<hi_pair>
    eor x<threshold>, x<imag_q0>, x<ones>
    cmp x<imag_q7>, x<top_limit>
    ccmp x<upper>, x<ones>, #0, eq
    ccmp x<k>, x<threshold>, #0, eq
    csel x<adjust>, x<scale>, xzr, cs
    adcs x<imag_q0>, x<imag_q0>, x<k>
    adcs x<imag_q1>, x<imag_q1>, xzr
    adcs x<imag_q2>, x<imag_q2>, xzr
    adcs x<imag_q3>, x<imag_q3>, xzr
    adcs x<imag_q4>, x<imag_q4>, xzr
    adcs x<imag_q5>, x<imag_q5>, xzr
    adcs x<imag_q6>, x<imag_q6>, xzr
    adc x<imag_q7>, x<imag_q7>, xzr
    sub x<imag_q7>, x<imag_q7>, x<adjust>
    stp x<imag_q0>, x<imag_q1>, [x0, #64] // @slothy:writes=[field_buffers]
    stp x<imag_q2>, x<imag_q3>, [x0, #80] // @slothy:writes=[field_buffers]
    stp x<imag_q4>, x<imag_q5>, [x0, #96] // @slothy:writes=[field_buffers]
    stp x<imag_q6>, x<imag_q7>, [x0, #112] // @slothy:writes=[field_buffers]
slothy_zone1_end:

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
.size fe27t2p500m1_xp2a1_mul, .-fe27t2p500m1_xp2a1_mul
.section .note.GNU-stack,"",%progbits
