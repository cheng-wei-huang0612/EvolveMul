// @id: gf_fp2_4x_27t2p500m1_xp2a1_modmul__9
// @tags: fp2, batch, radix30, balanced-rows, fmov-pack
// @parent: gf_fp2_4x_27t2p500m1_xp2a1_modmul__8
// @note: Advance the rolling scalar rows through the rising and falling SIMD diagonals and join each word only when both paths are ready.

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
    umull v<dual_column0>.2d, v<paired_left0>.2s, v24.2s
    ldr x<row_factor>, [x1, #64] // @slothy:reads=[field_buffers]
    orr v16.16b, v<dual_column0>.16b, v<dual_column0>.16b
    mul x<row_word0>, x<row_factor>, x<combination0>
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
    dup v<shared>.2d, x<row_word0>
    add v<partial>.2d, v16.2d, v<shared>.2d
    cmhi v<generated>.2d, v16.2d, v<partial>.2d
    orr v16.16b, v<partial>.16b, v<partial>.16b
    orr v<incoming>.16b, v<generated>.16b, v<generated>.16b
    mul x<row_word1>, x<row_factor>, x<combination1>
    mul x<row_word2>, x<row_factor>, x<combination2>
    mul x<row_word3>, x<row_factor>, x<combination3>
    mul x<row_word4>, x<row_factor>, x<combination4>
    mul x<row_word5>, x<row_factor>, x<combination5>
    mul x<row_word6>, x<row_factor>, x<combination6>
    mul x<row_word7>, x<row_factor>, x<combination7>
    umulh x<row_term>, x<row_factor>, x<combination0>
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull2 v<dual_column1>.2d, v<paired_left1>.4s, v<rotated>.4s
    adds x<row_word1>, x<row_term>, x<row_word1>
    umlal v<dual_column1>.2d, v<paired_left1>.2s, v<rotated>.2s
    umulh x<row_term>, x<row_factor>, x<combination1>
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left0>.4s, v<rotated>.4s
    adcs x<row_word2>, x<row_term>, x<row_word2>
    umlal v<dual_column1>.2d, v<paired_left0>.2s, v<rotated>.2s
    umulh x<row_term>, x<row_factor>, x<combination2>
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v17.2d, v<dual_column1>.2d, #26
    adcs x<row_word3>, x<row_term>, x<row_word3>
    umull v<dual_column0>.2d, v<paired_left2>.2s, v24.2s
    umulh x<row_term>, x<row_factor>, x<combination3>
    umlal2 v<dual_column0>.2d, v<paired_left1>.4s, v24.4s
    umlal v<dual_column0>.2d, v<paired_left1>.2s, v25.2s
    adcs x<row_word4>, x<row_term>, x<row_word4>
    umlal2 v<dual_column0>.2d, v<paired_left0>.4s, v25.4s
    umulh x<row_term>, x<row_factor>, x<combination4>
    umlal v<dual_column0>.2d, v<paired_left0>.2s, v26.2s
    adcs x<row_word5>, x<row_term>, x<row_word5>
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v17.2d, v<dual_column0>.2d, #56
    umulh x<row_term>, x<row_factor>, x<combination5>
    ushr v18.2d, v<dual_column0>.2d, #8
    adcs x<row_word6>, x<row_term>, x<row_word6>
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull2 v<dual_column1>.2d, v<paired_left2>.4s, v<rotated>.4s
    umulh x<row_term>, x<row_factor>, x<combination6>
    umlal v<dual_column1>.2d, v<paired_left2>.2s, v<rotated>.2s
    adcs x<row_word7>, x<row_term>, x<row_word7>
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left1>.4s, v<rotated>.4s
    umulh x<row_term>, x<row_factor>, x<combination7>
    umlal v<dual_column1>.2d, v<paired_left1>.2s, v<rotated>.2s
    adc x<row_word8>, x<row_term>, xzr
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left0>.4s, v<rotated>.4s
    ldr x<row_factor>, [x1, #72] // @slothy:reads=[field_buffers]
    umlal v<dual_column1>.2d, v<paired_left0>.2s, v<rotated>.2s
    mul x<row_term>, x<row_factor>, x<combination0>
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    adds x<row_word1>, x<row_word1>, x<row_term>
    dup v<shared>.2d, x<row_word1>
    add v<partial>.2d, v17.2d, v<shared>.2d
    cmhi v<generated>.2d, v17.2d, v<partial>.2d
    sub v17.2d, v<partial>.2d, v<incoming>.2d
    cmhi v<overflow>.2d, v<partial>.2d, v17.2d
    orr v<incoming>.16b, v<generated>.16b, v<overflow>.16b
    sli v18.2d, v<dual_column1>.2d, #22
    umull v<dual_column0>.2d, v<paired_left3>.2s, v24.2s
    mul x<row_term>, x<row_factor>, x<combination1>
    umlal2 v<dual_column0>.2d, v<paired_left2>.4s, v24.4s
    adcs x<row_word2>, x<row_word2>, x<row_term>
    umlal v<dual_column0>.2d, v<paired_left2>.2s, v25.2s
    umlal2 v<dual_column0>.2d, v<paired_left1>.4s, v25.4s
    mul x<row_term>, x<row_factor>, x<combination2>
    umlal v<dual_column0>.2d, v<paired_left1>.2s, v26.2s
    adcs x<row_word3>, x<row_word3>, x<row_term>
    umlal2 v<dual_column0>.2d, v<paired_left0>.4s, v26.4s
    umlal v<dual_column0>.2d, v<paired_left0>.2s, v27.2s
    mul x<row_term>, x<row_factor>, x<combination3>
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    adcs x<row_word4>, x<row_word4>, x<row_term>
    sli v18.2d, v<dual_column0>.2d, #52
    mul x<row_term>, x<row_factor>, x<combination4>
    ushr v19.2d, v<dual_column0>.2d, #12
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    adcs x<row_word5>, x<row_word5>, x<row_term>
    umull2 v<dual_column1>.2d, v<paired_left3>.4s, v<rotated>.4s
    mul x<row_term>, x<row_factor>, x<combination5>
    umlal v<dual_column1>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    adcs x<row_word6>, x<row_word6>, x<row_term>
    umlal2 v<dual_column1>.2d, v<paired_left2>.4s, v<rotated>.4s
    mul x<row_term>, x<row_factor>, x<combination6>
    umlal v<dual_column1>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    adcs x<row_word7>, x<row_word7>, x<row_term>
    umlal2 v<dual_column1>.2d, v<paired_left1>.4s, v<rotated>.4s
    mul x<row_term>, x<row_factor>, x<combination7>
    umlal v<dual_column1>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    adcs x<row_word8>, x<row_word8>, x<row_term>
    umlal2 v<dual_column1>.2d, v<paired_left0>.4s, v<rotated>.4s
    adc x<row_word0>, xzr, xzr
    umlal v<dual_column1>.2d, v<paired_left0>.2s, v<rotated>.2s
    umulh x<row_term>, x<row_factor>, x<combination0>
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v19.2d, v<dual_column1>.2d, #18
    adds x<row_word2>, x<row_term>, x<row_word2>
    umull v<dual_column0>.2d, v<paired_left4>.2s, v24.2s
    umulh x<row_term>, x<row_factor>, x<combination1>
    umlal2 v<dual_column0>.2d, v<paired_left3>.4s, v24.4s
    umlal v<dual_column0>.2d, v<paired_left3>.2s, v25.2s
    adcs x<row_word3>, x<row_term>, x<row_word3>
    umlal2 v<dual_column0>.2d, v<paired_left2>.4s, v25.4s
    umulh x<row_term>, x<row_factor>, x<combination2>
    umlal v<dual_column0>.2d, v<paired_left2>.2s, v26.2s
    umlal2 v<dual_column0>.2d, v<paired_left1>.4s, v26.4s
    adcs x<row_word4>, x<row_term>, x<row_word4>
    umlal v<dual_column0>.2d, v<paired_left1>.2s, v27.2s
    umulh x<row_term>, x<row_factor>, x<combination3>
    umlal2 v<dual_column0>.2d, v<paired_left0>.4s, v27.4s
    umlal v<dual_column0>.2d, v<paired_left0>.2s, v28.2s
    adcs x<row_word5>, x<row_term>, x<row_word5>
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    umulh x<row_term>, x<row_factor>, x<combination4>
    sli v19.2d, v<dual_column0>.2d, #48
    adcs x<row_word6>, x<row_term>, x<row_word6>
    ushr v20.2d, v<dual_column0>.2d, #16
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umulh x<row_term>, x<row_factor>, x<combination5>
    umull2 v<dual_column1>.2d, v<paired_left4>.4s, v<rotated>.4s
    adcs x<row_word7>, x<row_term>, x<row_word7>
    umlal v<dual_column1>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umulh x<row_term>, x<row_factor>, x<combination6>
    umlal2 v<dual_column1>.2d, v<paired_left3>.4s, v<rotated>.4s
    adcs x<row_word8>, x<row_term>, x<row_word8>
    umlal v<dual_column1>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umulh x<row_term>, x<row_factor>, x<combination7>
    umlal2 v<dual_column1>.2d, v<paired_left2>.4s, v<rotated>.4s
    adc x<row_word0>, x<row_term>, x<row_word0>
    umlal v<dual_column1>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    ldr x<row_factor>, [x1, #80] // @slothy:reads=[field_buffers]
    umlal2 v<dual_column1>.2d, v<paired_left1>.4s, v<rotated>.4s
    mul x<row_term>, x<row_factor>, x<combination0>
    umlal v<dual_column1>.2d, v<paired_left1>.2s, v<rotated>.2s
    adds x<row_word2>, x<row_word2>, x<row_term>
    dup v<shared>.2d, x<row_word2>
    add v<partial>.2d, v18.2d, v<shared>.2d
    cmhi v<generated>.2d, v18.2d, v<partial>.2d
    sub v18.2d, v<partial>.2d, v<incoming>.2d
    cmhi v<overflow>.2d, v<partial>.2d, v18.2d
    orr v<incoming>.16b, v<generated>.16b, v<overflow>.16b
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left0>.4s, v<rotated>.4s
    mul x<row_term>, x<row_factor>, x<combination1>
    umlal v<dual_column1>.2d, v<paired_left0>.2s, v<rotated>.2s
    adcs x<row_word3>, x<row_word3>, x<row_term>
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v20.2d, v<dual_column1>.2d, #14
    mul x<row_term>, x<row_factor>, x<combination2>
    umull v<dual_column0>.2d, v<paired_left5>.2s, v24.2s
    adcs x<row_word4>, x<row_word4>, x<row_term>
    umlal2 v<dual_column0>.2d, v<paired_left4>.4s, v24.4s
    umlal v<dual_column0>.2d, v<paired_left4>.2s, v25.2s
    mul x<row_term>, x<row_factor>, x<combination3>
    umlal2 v<dual_column0>.2d, v<paired_left3>.4s, v25.4s
    adcs x<row_word5>, x<row_word5>, x<row_term>
    umlal v<dual_column0>.2d, v<paired_left3>.2s, v26.2s
    mul x<row_term>, x<row_factor>, x<combination4>
    umlal2 v<dual_column0>.2d, v<paired_left2>.4s, v26.4s
    umlal v<dual_column0>.2d, v<paired_left2>.2s, v27.2s
    adcs x<row_word6>, x<row_word6>, x<row_term>
    umlal2 v<dual_column0>.2d, v<paired_left1>.4s, v27.4s
    mul x<row_term>, x<row_factor>, x<combination5>
    umlal v<dual_column0>.2d, v<paired_left1>.2s, v28.2s
    umlal2 v<dual_column0>.2d, v<paired_left0>.4s, v28.4s
    adcs x<row_word7>, x<row_word7>, x<row_term>
    umlal v<dual_column0>.2d, v<paired_left0>.2s, v29.2s
    mul x<row_term>, x<row_factor>, x<combination6>
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v20.2d, v<dual_column0>.2d, #44
    adcs x<row_word8>, x<row_word8>, x<row_term>
    ushr v21.2d, v<dual_column0>.2d, #20
    mul x<row_term>, x<row_factor>, x<combination7>
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull2 v<dual_column1>.2d, v<paired_left5>.4s, v<rotated>.4s
    adcs x<row_word0>, x<row_word0>, x<row_term>
    umlal v<dual_column1>.2d, v<paired_left5>.2s, v<rotated>.2s
    adc x<row_word1>, xzr, xzr
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umulh x<row_term>, x<row_factor>, x<combination0>
    umlal2 v<dual_column1>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left4>.2s, v<rotated>.2s
    adds x<row_word3>, x<row_term>, x<row_word3>
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umulh x<row_term>, x<row_factor>, x<combination1>
    umlal2 v<dual_column1>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left3>.2s, v<rotated>.2s
    adcs x<row_word4>, x<row_term>, x<row_word4>
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umulh x<row_term>, x<row_factor>, x<combination2>
    umlal2 v<dual_column1>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left2>.2s, v<rotated>.2s
    adcs x<row_word5>, x<row_term>, x<row_word5>
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    umulh x<row_term>, x<row_factor>, x<combination3>
    umlal2 v<dual_column1>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left1>.2s, v<rotated>.2s
    adcs x<row_word6>, x<row_term>, x<row_word6>
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umulh x<row_term>, x<row_factor>, x<combination4>
    umlal2 v<dual_column1>.2d, v<paired_left0>.4s, v<rotated>.4s
    adcs x<row_word7>, x<row_term>, x<row_word7>
    umlal v<dual_column1>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    umulh x<row_term>, x<row_factor>, x<combination5>
    sli v21.2d, v<dual_column1>.2d, #10
    adcs x<row_word8>, x<row_term>, x<row_word8>
    umull v<dual_column0>.2d, v<paired_left6>.2s, v24.2s
    umlal2 v<dual_column0>.2d, v<paired_left5>.4s, v24.4s
    umulh x<row_term>, x<row_factor>, x<combination6>
    umlal v<dual_column0>.2d, v<paired_left5>.2s, v25.2s
    adcs x<row_word0>, x<row_term>, x<row_word0>
    umlal2 v<dual_column0>.2d, v<paired_left4>.4s, v25.4s
    umlal v<dual_column0>.2d, v<paired_left4>.2s, v26.2s
    umulh x<row_term>, x<row_factor>, x<combination7>
    umlal2 v<dual_column0>.2d, v<paired_left3>.4s, v26.4s
    adc x<row_word1>, x<row_term>, x<row_word1>
    umlal v<dual_column0>.2d, v<paired_left3>.2s, v27.2s
    umlal2 v<dual_column0>.2d, v<paired_left2>.4s, v27.4s
    ldr x<row_factor>, [x1, #88] // @slothy:reads=[field_buffers]
    umlal v<dual_column0>.2d, v<paired_left2>.2s, v28.2s
    mul x<row_term>, x<row_factor>, x<combination0>
    umlal2 v<dual_column0>.2d, v<paired_left1>.4s, v28.4s
    adds x<row_word3>, x<row_word3>, x<row_term>
    dup v<shared>.2d, x<row_word3>
    add v<partial>.2d, v19.2d, v<shared>.2d
    cmhi v<generated>.2d, v19.2d, v<partial>.2d
    sub v19.2d, v<partial>.2d, v<incoming>.2d
    cmhi v<overflow>.2d, v<partial>.2d, v19.2d
    orr v<incoming>.16b, v<generated>.16b, v<overflow>.16b
    umlal v<dual_column0>.2d, v<paired_left1>.2s, v29.2s
    umlal2 v<dual_column0>.2d, v<paired_left0>.4s, v29.4s
    mul x<row_term>, x<row_factor>, x<combination1>
    umlal v<dual_column0>.2d, v<paired_left0>.2s, v30.2s
    adcs x<row_word4>, x<row_word4>, x<row_term>
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    sli v21.2d, v<dual_column0>.2d, #40
    mul x<row_term>, x<row_factor>, x<combination2>
    ushr v22.2d, v<dual_column0>.2d, #24
    adcs x<row_word5>, x<row_word5>, x<row_term>
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull2 v<dual_column1>.2d, v<paired_left6>.4s, v<rotated>.4s
    mul x<row_term>, x<row_factor>, x<combination3>
    umlal v<dual_column1>.2d, v<paired_left6>.2s, v<rotated>.2s
    adcs x<row_word6>, x<row_word6>, x<row_term>
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    mul x<row_term>, x<row_factor>, x<combination4>
    umlal2 v<dual_column1>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left5>.2s, v<rotated>.2s
    adcs x<row_word7>, x<row_word7>, x<row_term>
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    mul x<row_term>, x<row_factor>, x<combination5>
    umlal2 v<dual_column1>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left4>.2s, v<rotated>.2s
    adcs x<row_word8>, x<row_word8>, x<row_term>
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    mul x<row_term>, x<row_factor>, x<combination6>
    umlal2 v<dual_column1>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left3>.2s, v<rotated>.2s
    adcs x<row_word0>, x<row_word0>, x<row_term>
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    mul x<row_term>, x<row_factor>, x<combination7>
    umlal2 v<dual_column1>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left2>.2s, v<rotated>.2s
    adcs x<row_word1>, x<row_word1>, x<row_term>
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    adc x<row_word2>, xzr, xzr
    umlal2 v<dual_column1>.2d, v<paired_left1>.4s, v<rotated>.4s
    umulh x<row_term>, x<row_factor>, x<combination0>
    umlal v<dual_column1>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    adds x<row_word4>, x<row_term>, x<row_word4>
    umlal2 v<dual_column1>.2d, v<paired_left0>.4s, v<rotated>.4s
    umulh x<row_term>, x<row_factor>, x<combination1>
    umlal v<dual_column1>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    adcs x<row_word5>, x<row_term>, x<row_word5>
    sli v22.2d, v<dual_column1>.2d, #6
    umulh x<row_term>, x<row_factor>, x<combination2>
    umull v<dual_column0>.2d, v<paired_left7>.2s, v24.2s
    umlal2 v<dual_column0>.2d, v<paired_left6>.4s, v24.4s
    adcs x<row_word6>, x<row_term>, x<row_word6>
    umlal v<dual_column0>.2d, v<paired_left6>.2s, v25.2s
    umulh x<row_term>, x<row_factor>, x<combination3>
    umlal2 v<dual_column0>.2d, v<paired_left5>.4s, v25.4s
    umlal v<dual_column0>.2d, v<paired_left5>.2s, v26.2s
    adcs x<row_word7>, x<row_term>, x<row_word7>
    umlal2 v<dual_column0>.2d, v<paired_left4>.4s, v26.4s
    umulh x<row_term>, x<row_factor>, x<combination4>
    umlal v<dual_column0>.2d, v<paired_left4>.2s, v27.2s
    adcs x<row_word8>, x<row_term>, x<row_word8>
    umlal2 v<dual_column0>.2d, v<paired_left3>.4s, v27.4s
    umlal v<dual_column0>.2d, v<paired_left3>.2s, v28.2s
    umulh x<row_term>, x<row_factor>, x<combination5>
    umlal2 v<dual_column0>.2d, v<paired_left2>.4s, v28.4s
    adcs x<row_word0>, x<row_term>, x<row_word0>
    umlal v<dual_column0>.2d, v<paired_left2>.2s, v29.2s
    umlal2 v<dual_column0>.2d, v<paired_left1>.4s, v29.4s
    umulh x<row_term>, x<row_factor>, x<combination6>
    umlal v<dual_column0>.2d, v<paired_left1>.2s, v30.2s
    adcs x<row_word1>, x<row_term>, x<row_word1>
    umlal2 v<dual_column0>.2d, v<paired_left0>.4s, v30.4s
    umlal v<dual_column0>.2d, v<paired_left0>.2s, v31.2s
    umulh x<row_term>, x<row_factor>, x<combination7>
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    adc x<row_word2>, x<row_term>, x<row_word2>
    sli v22.2d, v<dual_column0>.2d, #36
    ushr v23.2d, v<dual_column0>.2d, #28
    ldr x<row_factor>, [x1, #96] // @slothy:reads=[field_buffers]
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    mul x<row_term>, x<row_factor>, x<combination0>
    umull2 v<dual_column1>.2d, v<paired_left7>.4s, v<rotated>.4s
    adds x<row_word4>, x<row_word4>, x<row_term>
    dup v<shared>.2d, x<row_word4>
    add v<partial>.2d, v20.2d, v<shared>.2d
    cmhi v<generated>.2d, v20.2d, v<partial>.2d
    sub v20.2d, v<partial>.2d, v<incoming>.2d
    cmhi v<overflow>.2d, v<partial>.2d, v20.2d
    orr v<incoming>.16b, v<generated>.16b, v<overflow>.16b
    umlal v<dual_column1>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    mul x<row_term>, x<row_factor>, x<combination1>
    umlal2 v<dual_column1>.2d, v<paired_left6>.4s, v<rotated>.4s
    adcs x<row_word5>, x<row_word5>, x<row_term>
    umlal v<dual_column1>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    mul x<row_term>, x<row_factor>, x<combination2>
    umlal2 v<dual_column1>.2d, v<paired_left5>.4s, v<rotated>.4s
    adcs x<row_word6>, x<row_word6>, x<row_term>
    umlal v<dual_column1>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    mul x<row_term>, x<row_factor>, x<combination3>
    umlal2 v<dual_column1>.2d, v<paired_left4>.4s, v<rotated>.4s
    adcs x<row_word7>, x<row_word7>, x<row_term>
    umlal v<dual_column1>.2d, v<paired_left4>.2s, v<rotated>.2s
    mul x<row_term>, x<row_factor>, x<combination4>
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left3>.4s, v<rotated>.4s
    adcs x<row_word8>, x<row_word8>, x<row_term>
    umlal v<dual_column1>.2d, v<paired_left3>.2s, v<rotated>.2s
    mul x<row_term>, x<row_factor>, x<combination5>
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left2>.4s, v<rotated>.4s
    adcs x<row_word0>, x<row_word0>, x<row_term>
    umlal v<dual_column1>.2d, v<paired_left2>.2s, v<rotated>.2s
    mul x<row_term>, x<row_factor>, x<combination6>
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left1>.4s, v<rotated>.4s
    adcs x<row_word1>, x<row_word1>, x<row_term>
    umlal v<dual_column1>.2d, v<paired_left1>.2s, v<rotated>.2s
    mul x<row_term>, x<row_factor>, x<combination7>
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left0>.4s, v<rotated>.4s
    adcs x<row_word2>, x<row_word2>, x<row_term>
    umlal v<dual_column1>.2d, v<paired_left0>.2s, v<rotated>.2s
    adc x<row_word3>, xzr, xzr
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    umulh x<row_term>, x<row_factor>, x<combination0>
    sli v23.2d, v<dual_column1>.2d, #2
    umull v<dual_column0>.2d, v<paired_left8>.2s, v24.2s
    adds x<row_word5>, x<row_term>, x<row_word5>
    umlal2 v<dual_column0>.2d, v<paired_left7>.4s, v24.4s
    umulh x<row_term>, x<row_factor>, x<combination1>
    umlal v<dual_column0>.2d, v<paired_left7>.2s, v25.2s
    umlal2 v<dual_column0>.2d, v<paired_left6>.4s, v25.4s
    adcs x<row_word6>, x<row_term>, x<row_word6>
    umlal v<dual_column0>.2d, v<paired_left6>.2s, v26.2s
    umulh x<row_term>, x<row_factor>, x<combination2>
    umlal2 v<dual_column0>.2d, v<paired_left5>.4s, v26.4s
    umlal v<dual_column0>.2d, v<paired_left5>.2s, v27.2s
    adcs x<row_word7>, x<row_term>, x<row_word7>
    umlal2 v<dual_column0>.2d, v<paired_left4>.4s, v27.4s
    umulh x<row_term>, x<row_factor>, x<combination3>
    umlal v<dual_column0>.2d, v<paired_left4>.2s, v28.2s
    umlal2 v<dual_column0>.2d, v<paired_left3>.4s, v28.4s
    adcs x<row_word8>, x<row_term>, x<row_word8>
    umlal v<dual_column0>.2d, v<paired_left3>.2s, v29.2s
    umulh x<row_term>, x<row_factor>, x<combination4>
    umlal2 v<dual_column0>.2d, v<paired_left2>.4s, v29.4s
    adcs x<row_word0>, x<row_term>, x<row_word0>
    umlal v<dual_column0>.2d, v<paired_left2>.2s, v30.2s
    umlal2 v<dual_column0>.2d, v<paired_left1>.4s, v30.4s
    umulh x<row_term>, x<row_factor>, x<combination5>
    umlal v<dual_column0>.2d, v<paired_left1>.2s, v31.2s
    adcs x<row_word1>, x<row_term>, x<row_word1>
    umlal2 v<dual_column0>.2d, v<paired_left0>.4s, v31.4s
    umlal v<dual_column0>.2d, v<paired_left0>.2s, v<paired_right_top>.2s
    umulh x<row_term>, x<row_factor>, x<combination6>
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    adcs x<row_word2>, x<row_term>, x<row_word2>
    sli v23.2d, v<dual_column0>.2d, #32
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umulh x<row_term>, x<row_factor>, x<combination7>
    umull v<dual_column1>.2d, v<paired_left8>.2s, v<rotated>.2s
    adc x<row_word3>, x<row_term>, x<row_word3>
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left7>.4s, v<rotated>.4s
    ldr x<row_factor>, [x1, #104] // @slothy:reads=[field_buffers]
    umlal v<dual_column1>.2d, v<paired_left7>.2s, v<rotated>.2s
    mul x<row_term>, x<row_factor>, x<combination0>
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    adds x<row_word5>, x<row_word5>, x<row_term>
    dup v<shared>.2d, x<row_word5>
    add v<partial>.2d, v21.2d, v<shared>.2d
    cmhi v<generated>.2d, v21.2d, v<partial>.2d
    sub v21.2d, v<partial>.2d, v<incoming>.2d
    cmhi v<overflow>.2d, v<partial>.2d, v21.2d
    orr v<incoming>.16b, v<generated>.16b, v<overflow>.16b
    umlal2 v<dual_column1>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left6>.2s, v<rotated>.2s
    mul x<row_term>, x<row_factor>, x<combination1>
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    adcs x<row_word6>, x<row_word6>, x<row_term>
    umlal2 v<dual_column1>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left5>.2s, v<rotated>.2s
    mul x<row_term>, x<row_factor>, x<combination2>
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    adcs x<row_word7>, x<row_word7>, x<row_term>
    umlal2 v<dual_column1>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left4>.2s, v<rotated>.2s
    mul x<row_term>, x<row_factor>, x<combination3>
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    adcs x<row_word8>, x<row_word8>, x<row_term>
    umlal2 v<dual_column1>.2d, v<paired_left3>.4s, v<rotated>.4s
    mul x<row_term>, x<row_factor>, x<combination4>
    umlal v<dual_column1>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    adcs x<row_word0>, x<row_word0>, x<row_term>
    umlal2 v<dual_column1>.2d, v<paired_left2>.4s, v<rotated>.4s
    mul x<row_term>, x<row_factor>, x<combination5>
    umlal v<dual_column1>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    adcs x<row_word1>, x<row_word1>, x<row_term>
    umlal2 v<dual_column1>.2d, v<paired_left1>.4s, v<rotated>.4s
    mul x<row_term>, x<row_factor>, x<combination6>
    umlal v<dual_column1>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    adcs x<row_word2>, x<row_word2>, x<row_term>
    umlal2 v<dual_column1>.2d, v<paired_left0>.4s, v<rotated>.4s
    mul x<row_term>, x<row_factor>, x<combination7>
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v23.2d, v<dual_column1>.2d, #62
    adcs x<row_word3>, x<row_word3>, x<row_term>
    ushr v24.2d, v<dual_column1>.2d, #2
    adc x<row_word4>, xzr, xzr
    umull v<dual_column0>.2d, v<paired_left8>.2s, v25.2s
    umulh x<row_term>, x<row_factor>, x<combination0>
    umlal2 v<dual_column0>.2d, v<paired_left7>.4s, v25.4s
    umlal v<dual_column0>.2d, v<paired_left7>.2s, v26.2s
    adds x<row_word6>, x<row_term>, x<row_word6>
    umlal2 v<dual_column0>.2d, v<paired_left6>.4s, v26.4s
    umulh x<row_term>, x<row_factor>, x<combination1>
    umlal v<dual_column0>.2d, v<paired_left6>.2s, v27.2s
    umlal2 v<dual_column0>.2d, v<paired_left5>.4s, v27.4s
    adcs x<row_word7>, x<row_term>, x<row_word7>
    umlal v<dual_column0>.2d, v<paired_left5>.2s, v28.2s
    umulh x<row_term>, x<row_factor>, x<combination2>
    umlal2 v<dual_column0>.2d, v<paired_left4>.4s, v28.4s
    umlal v<dual_column0>.2d, v<paired_left4>.2s, v29.2s
    adcs x<row_word8>, x<row_term>, x<row_word8>
    umlal2 v<dual_column0>.2d, v<paired_left3>.4s, v29.4s
    umulh x<row_term>, x<row_factor>, x<combination3>
    umlal v<dual_column0>.2d, v<paired_left3>.2s, v30.2s
    umlal2 v<dual_column0>.2d, v<paired_left2>.4s, v30.4s
    adcs x<row_word0>, x<row_term>, x<row_word0>
    umlal v<dual_column0>.2d, v<paired_left2>.2s, v31.2s
    umulh x<row_term>, x<row_factor>, x<combination4>
    umlal2 v<dual_column0>.2d, v<paired_left1>.4s, v31.4s
    adcs x<row_word1>, x<row_term>, x<row_word1>
    umlal v<dual_column0>.2d, v<paired_left1>.2s, v<paired_right_top>.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    umulh x<row_term>, x<row_factor>, x<combination5>
    sli v24.2d, v<dual_column0>.2d, #28
    adcs x<row_word2>, x<row_term>, x<row_word2>
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umull v<dual_column1>.2d, v<paired_left8>.2s, v<rotated>.2s
    umulh x<row_term>, x<row_factor>, x<combination6>
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    adcs x<row_word3>, x<row_term>, x<row_word3>
    umlal2 v<dual_column1>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left7>.2s, v<rotated>.2s
    umulh x<row_term>, x<row_factor>, x<combination7>
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    adc x<row_word4>, x<row_term>, x<row_word4>
    umlal2 v<dual_column1>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left6>.2s, v<rotated>.2s
    ldr x<row_factor>, [x1, #112] // @slothy:reads=[field_buffers]
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    mul x<row_term>, x<row_factor>, x<combination0>
    umlal2 v<dual_column1>.2d, v<paired_left5>.4s, v<rotated>.4s
    adds x<row_word6>, x<row_word6>, x<row_term>
    dup v<shared>.2d, x<row_word6>
    add v<partial>.2d, v22.2d, v<shared>.2d
    cmhi v<generated>.2d, v22.2d, v<partial>.2d
    sub v22.2d, v<partial>.2d, v<incoming>.2d
    cmhi v<overflow>.2d, v<partial>.2d, v22.2d
    orr v<incoming>.16b, v<generated>.16b, v<overflow>.16b
    umlal v<dual_column1>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    mul x<row_term>, x<row_factor>, x<combination1>
    umlal2 v<dual_column1>.2d, v<paired_left4>.4s, v<rotated>.4s
    adcs x<row_word7>, x<row_word7>, x<row_term>
    umlal v<dual_column1>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    mul x<row_term>, x<row_factor>, x<combination2>
    umlal2 v<dual_column1>.2d, v<paired_left3>.4s, v<rotated>.4s
    adcs x<row_word8>, x<row_word8>, x<row_term>
    umlal v<dual_column1>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    mul x<row_term>, x<row_factor>, x<combination3>
    umlal2 v<dual_column1>.2d, v<paired_left2>.4s, v<rotated>.4s
    adcs x<row_word0>, x<row_word0>, x<row_term>
    umlal v<dual_column1>.2d, v<paired_left2>.2s, v<rotated>.2s
    mul x<row_term>, x<row_factor>, x<combination4>
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left1>.4s, v<rotated>.4s
    adcs x<row_word1>, x<row_word1>, x<row_term>
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    mul x<row_term>, x<row_factor>, x<combination5>
    sli v24.2d, v<dual_column1>.2d, #58
    ushr v25.2d, v<dual_column1>.2d, #6
    adcs x<row_word2>, x<row_word2>, x<row_term>
    umull v<dual_column0>.2d, v<paired_left8>.2s, v26.2s
    mul x<row_term>, x<row_factor>, x<combination6>
    umlal2 v<dual_column0>.2d, v<paired_left7>.4s, v26.4s
    umlal v<dual_column0>.2d, v<paired_left7>.2s, v27.2s
    adcs x<row_word3>, x<row_word3>, x<row_term>
    umlal2 v<dual_column0>.2d, v<paired_left6>.4s, v27.4s
    mul x<row_term>, x<row_factor>, x<combination7>
    umlal v<dual_column0>.2d, v<paired_left6>.2s, v28.2s
    umlal2 v<dual_column0>.2d, v<paired_left5>.4s, v28.4s
    adcs x<row_word4>, x<row_word4>, x<row_term>
    umlal v<dual_column0>.2d, v<paired_left5>.2s, v29.2s
    adc x<row_word5>, xzr, xzr
    umlal2 v<dual_column0>.2d, v<paired_left4>.4s, v29.4s
    umulh x<row_term>, x<row_factor>, x<combination0>
    umlal v<dual_column0>.2d, v<paired_left4>.2s, v30.2s
    umlal2 v<dual_column0>.2d, v<paired_left3>.4s, v30.4s
    adds x<row_word7>, x<row_term>, x<row_word7>
    umlal v<dual_column0>.2d, v<paired_left3>.2s, v31.2s
    umulh x<row_term>, x<row_factor>, x<combination1>
    umlal2 v<dual_column0>.2d, v<paired_left2>.4s, v31.4s
    umlal v<dual_column0>.2d, v<paired_left2>.2s, v<paired_right_top>.2s
    adcs x<row_word8>, x<row_term>, x<row_word8>
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    umulh x<row_term>, x<row_factor>, x<combination2>
    sli v25.2d, v<dual_column0>.2d, #24
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    adcs x<row_word0>, x<row_term>, x<row_word0>
    umull v<dual_column1>.2d, v<paired_left8>.2s, v<rotated>.2s
    umulh x<row_term>, x<row_factor>, x<combination3>
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<dual_column1>.2d, v<paired_left7>.4s, v<rotated>.4s
    adcs x<row_word1>, x<row_term>, x<row_word1>
    umlal v<dual_column1>.2d, v<paired_left7>.2s, v<rotated>.2s
    umulh x<row_term>, x<row_factor>, x<combination4>
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    adcs x<row_word2>, x<row_term>, x<row_word2>
    umlal2 v<dual_column1>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left6>.2s, v<rotated>.2s
    umulh x<row_term>, x<row_factor>, x<combination5>
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    adcs x<row_word3>, x<row_term>, x<row_word3>
    umlal2 v<dual_column1>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left5>.2s, v<rotated>.2s
    umulh x<row_term>, x<row_factor>, x<combination6>
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    adcs x<row_word4>, x<row_term>, x<row_word4>
    umlal2 v<dual_column1>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left4>.2s, v<rotated>.2s
    umulh x<row_term>, x<row_factor>, x<combination7>
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    adc x<row_word5>, x<row_term>, x<row_word5>
    umlal2 v<dual_column1>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left3>.2s, v<rotated>.2s
    ldr x<row_factor>, [x1, #120] // @slothy:reads=[field_buffers]
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    mul x<row_term>, x<row_factor>, x<combination0>
    umlal2 v<dual_column1>.2d, v<paired_left2>.4s, v<rotated>.4s
    adds x<row_word7>, x<row_word7>, x<row_term>
    dup v<shared>.2d, x<row_word7>
    add v<partial>.2d, v23.2d, v<shared>.2d
    cmhi v<generated>.2d, v23.2d, v<partial>.2d
    sub v23.2d, v<partial>.2d, v<incoming>.2d
    cmhi v<overflow>.2d, v<partial>.2d, v23.2d
    orr v<incoming>.16b, v<generated>.16b, v<overflow>.16b
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v25.2d, v<dual_column1>.2d, #54
    mul x<row_term>, x<row_factor>, x<combination1>
    ushr v26.2d, v<dual_column1>.2d, #10
    adcs x<row_word8>, x<row_word8>, x<row_term>
    umull v<dual_column0>.2d, v<paired_left8>.2s, v27.2s
    umlal2 v<dual_column0>.2d, v<paired_left7>.4s, v27.4s
    mul x<row_term>, x<row_factor>, x<combination2>
    umlal v<dual_column0>.2d, v<paired_left7>.2s, v28.2s
    adcs x<row_word0>, x<row_word0>, x<row_term>
    umlal2 v<dual_column0>.2d, v<paired_left6>.4s, v28.4s
    umlal v<dual_column0>.2d, v<paired_left6>.2s, v29.2s
    mul x<row_term>, x<row_factor>, x<combination3>
    umlal2 v<dual_column0>.2d, v<paired_left5>.4s, v29.4s
    adcs x<row_word1>, x<row_word1>, x<row_term>
    umlal v<dual_column0>.2d, v<paired_left5>.2s, v30.2s
    mul x<row_term>, x<row_factor>, x<combination4>
    umlal2 v<dual_column0>.2d, v<paired_left4>.4s, v30.4s
    umlal v<dual_column0>.2d, v<paired_left4>.2s, v31.2s
    adcs x<row_word2>, x<row_word2>, x<row_term>
    umlal2 v<dual_column0>.2d, v<paired_left3>.4s, v31.4s
    mul x<row_term>, x<row_factor>, x<combination5>
    umlal v<dual_column0>.2d, v<paired_left3>.2s, v<paired_right_top>.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    adcs x<row_word3>, x<row_word3>, x<row_term>
    sli v26.2d, v<dual_column0>.2d, #20
    mul x<row_term>, x<row_factor>, x<combination6>
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umull v<dual_column1>.2d, v<paired_left8>.2s, v<rotated>.2s
    adcs x<row_word4>, x<row_word4>, x<row_term>
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    mul x<row_term>, x<row_factor>, x<combination7>
    umlal2 v<dual_column1>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<dual_column1>.2d, v<paired_left7>.2s, v<rotated>.2s
    adcs x<row_word5>, x<row_word5>, x<row_term>
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    adc x<row_word6>, xzr, xzr
    umlal2 v<dual_column1>.2d, v<paired_left6>.4s, v<rotated>.4s
    umulh x<row_term>, x<row_factor>, x<combination0>
    umlal v<dual_column1>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    adds x<row_word8>, x<row_term>, x<row_word8>
    umlal2 v<dual_column1>.2d, v<paired_left5>.4s, v<rotated>.4s
    umulh x<row_term>, x<row_factor>, x<combination1>
    umlal v<dual_column1>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    adcs x<row_word0>, x<row_term>, x<row_word0>
    umlal2 v<dual_column1>.2d, v<paired_left4>.4s, v<rotated>.4s
    umulh x<row_term>, x<row_factor>, x<combination2>
    umlal v<dual_column1>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    adcs x<row_word1>, x<row_term>, x<row_word1>
    umlal2 v<dual_column1>.2d, v<paired_left3>.4s, v<rotated>.4s
    umulh x<row_term>, x<row_factor>, x<combination3>
    usra v<dual_column1>.2d, v<dual_column0>.2d, #30
    sli v26.2d, v<dual_column1>.2d, #50
    adcs x<row_word2>, x<row_term>, x<row_word2>
    ushr v27.2d, v<dual_column1>.2d, #14
    umulh x<row_term>, x<row_factor>, x<combination4>
    umull v<dual_column0>.2d, v<paired_left8>.2s, v28.2s
    adcs x<row_word3>, x<row_term>, x<row_word3>
    umlal2 v<dual_column0>.2d, v<paired_left7>.4s, v28.4s
    umlal v<dual_column0>.2d, v<paired_left7>.2s, v29.2s
    umulh x<row_term>, x<row_factor>, x<combination5>
    umlal2 v<dual_column0>.2d, v<paired_left6>.4s, v29.4s
    adcs x<row_word4>, x<row_term>, x<row_word4>
    umlal v<dual_column0>.2d, v<paired_left6>.2s, v30.2s
    umlal2 v<dual_column0>.2d, v<paired_left5>.4s, v30.4s
    umulh x<row_term>, x<row_factor>, x<combination6>
    umlal v<dual_column0>.2d, v<paired_left5>.2s, v31.2s
    adcs x<row_word5>, x<row_term>, x<row_word5>
    umlal2 v<dual_column0>.2d, v<paired_left4>.4s, v31.4s
    umlal v<dual_column0>.2d, v<paired_left4>.2s, v<paired_right_top>.2s
    umulh x<row_term>, x<row_factor>, x<combination7>
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    adc x<row_word6>, x<row_term>, x<row_word6>
    dup v<shared>.2d, x<row_word8>
    add v<partial>.2d, v24.2d, v<shared>.2d
    cmhi v<generated>.2d, v24.2d, v<partial>.2d
    sub v24.2d, v<partial>.2d, v<incoming>.2d
    cmhi v<overflow>.2d, v<partial>.2d, v24.2d
    orr v<incoming>.16b, v<generated>.16b, v<overflow>.16b
    dup v<shared>.2d, x<row_word0>
    add v<partial>.2d, v25.2d, v<shared>.2d
    cmhi v<generated>.2d, v25.2d, v<partial>.2d
    sub v25.2d, v<partial>.2d, v<incoming>.2d
    cmhi v<overflow>.2d, v<partial>.2d, v25.2d
    orr v<incoming>.16b, v<generated>.16b, v<overflow>.16b
    dup v<shared>.2d, x<row_word1>
    add v<partial>.2d, v26.2d, v<shared>.2d
    cmhi v<generated>.2d, v26.2d, v<partial>.2d
    sub v26.2d, v<partial>.2d, v<incoming>.2d
    cmhi v<overflow>.2d, v<partial>.2d, v26.2d
    orr v<incoming>.16b, v<generated>.16b, v<overflow>.16b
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
    dup v<shared>.2d, x<row_word2>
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
    dup v<shared>.2d, x<row_word3>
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
    dup v<shared>.2d, x<row_word4>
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
    dup v<shared>.2d, x<row_word5>
    add v<partial>.2d, v30.2d, v<shared>.2d
    cmhi v<generated>.2d, v30.2d, v<partial>.2d
    sub v30.2d, v<partial>.2d, v<incoming>.2d
    cmhi v<overflow>.2d, v<partial>.2d, v30.2d
    orr v<incoming>.16b, v<generated>.16b, v<overflow>.16b
    umull v<dual_column0>.2d, v<paired_left8>.2s, v<paired_right_top>.2s
    usra v<dual_column0>.2d, v<dual_column1>.2d, #30
    orr v31.16b, v<dual_column0>.16b, v<dual_column0>.16b
    dup v<shared>.2d, x<row_word6>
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
