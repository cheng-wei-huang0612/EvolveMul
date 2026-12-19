// @id: gf_fp2_27t2p500m1_xp2a1_montmul_ulazy2p_ucano__8
// @tags: fp2, montgomery, ulazy2p-ucano, signed-ssra, fmov-pack
// @parent: gf_fp2_27t2p500m1_xp2a1_montmul_ulazy2p_ucano__4
// @note: Accumulate each additional signed split carry directly with SSRA after seeding the column from its predecessor.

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
    movi v<radix_mask>.16b, #255
    ushr v<radix_mask>.4s, v<radix_mask>.4s, #2
    movi v<pack_zero>.16b, #0
    movz x<top_digit>, #0xfffe
    movk x<top_digit>, #0x50f, lsl #16
    shl v<double_mask>.4s, v<radix_mask>.4s, #1
    movi v<first_one>.16b, #0
    mov x<one>, #1
    ins v<first_one>.s[0], w<one>
    ldp q16, q17, [x1, #0] // @slothy:reads=[field_buffers]
    ldp q18, q19, [x1, #32] // @slothy:reads=[field_buffers]
    umov x<native_sum0>, v16.d[0]
    umov x<native_sum1>, v16.d[1]
    umov x<native_sum2>, v17.d[0]
    umov x<native_sum3>, v17.d[1]
    umov x<native_sum4>, v18.d[0]
    umov x<native_sum5>, v18.d[1]
    umov x<native_sum6>, v19.d[0]
    umov x<native_sum7>, v19.d[1]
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
    umov x<imag_word>, v16.d[0]
    adds x<native_sum0>, x<native_sum0>, x<imag_word>
    umov x<imag_word>, v16.d[1]
    adcs x<native_sum1>, x<native_sum1>, x<imag_word>
    umov x<imag_word>, v17.d[0]
    adcs x<native_sum2>, x<native_sum2>, x<imag_word>
    umov x<imag_word>, v17.d[1]
    adcs x<native_sum3>, x<native_sum3>, x<imag_word>
    umov x<imag_word>, v18.d[0]
    adcs x<native_sum4>, x<native_sum4>, x<imag_word>
    umov x<imag_word>, v18.d[1]
    adcs x<native_sum5>, x<native_sum5>, x<imag_word>
    umov x<imag_word>, v19.d[0]
    adcs x<native_sum6>, x<native_sum6>, x<imag_word>
    umov x<imag_word>, v19.d[1]
    adc x<native_sum7>, x<native_sum7>, x<imag_word>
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
    sub v25.4s, v<pack_zero>.4s, v25.4s
    zip1 v<paired_left0>.4s, v25.4s, v24.4s
    zip2 v<paired_left1>.4s, v25.4s, v24.4s
    sub v27.4s, v<pack_zero>.4s, v27.4s
    zip1 v<paired_left2>.4s, v27.4s, v26.4s
    zip2 v<paired_left3>.4s, v27.4s, v26.4s
    sub v29.4s, v<pack_zero>.4s, v29.4s
    zip1 v<paired_left4>.4s, v29.4s, v28.4s
    zip2 v<paired_left5>.4s, v29.4s, v28.4s
    sub v31.4s, v<pack_zero>.4s, v31.4s
    zip1 v<paired_left6>.4s, v31.4s, v30.4s
    zip2 v<paired_left7>.4s, v31.4s, v30.4s
    sub v21.4s, v<pack_zero>.4s, v21.4s
    zip1 v<paired_left8>.4s, v21.4s, v20.4s
    ldp q16, q17, [x2, #0] // @slothy:reads=[field_buffers]
    ldp q18, q19, [x2, #32] // @slothy:reads=[field_buffers]
    umov x<right_real0>, v16.d[0]
    umov x<right_real1>, v16.d[1]
    umov x<right_real2>, v17.d[0]
    umov x<right_real3>, v17.d[1]
    umov x<right_real4>, v18.d[0]
    umov x<right_real5>, v18.d[1]
    umov x<right_real6>, v19.d[0]
    umov x<right_real7>, v19.d[1]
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
    add v<plus>.4s, v24.4s, v25.4s
    sub v<minus>.4s, v25.4s, v24.4s
    add v<minus>.4s, v<minus>.4s, v<double_mask>.4s
    sub v<minus>.4s, v<minus>.4s, v<first_one>.4s
    ushr v<minus_carry0>.4s, v<minus>.4s, #30
    and v<minus>.16b, v<minus>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<pack_zero>.16b, v<minus_carry0>.16b, #12
    add v25.4s, v<minus>.4s, v<incoming>.4s
    ushr v<plus_carry0>.4s, v<plus>.4s, #30
    and v<plus>.16b, v<plus>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<pack_zero>.16b, v<plus_carry0>.16b, #12
    add v24.4s, v<plus>.4s, v<incoming>.4s
    zip1 v<lower_pair>.4s, v24.4s, v25.4s
    zip2 v25.4s, v24.4s, v25.4s
    orr v24.16b, v<lower_pair>.16b, v<lower_pair>.16b
    add v<plus>.4s, v26.4s, v27.4s
    sub v<minus>.4s, v27.4s, v26.4s
    add v<minus>.4s, v<minus>.4s, v<double_mask>.4s
    ushr v<minus_carry1>.4s, v<minus>.4s, #30
    and v<minus>.16b, v<minus>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<minus_carry0>.16b, v<minus_carry1>.16b, #12
    add v27.4s, v<minus>.4s, v<incoming>.4s
    ushr v<plus_carry1>.4s, v<plus>.4s, #30
    and v<plus>.16b, v<plus>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<plus_carry0>.16b, v<plus_carry1>.16b, #12
    add v26.4s, v<plus>.4s, v<incoming>.4s
    zip1 v<lower_pair>.4s, v26.4s, v27.4s
    zip2 v27.4s, v26.4s, v27.4s
    orr v26.16b, v<lower_pair>.16b, v<lower_pair>.16b
    add v<plus>.4s, v28.4s, v29.4s
    sub v<minus>.4s, v29.4s, v28.4s
    add v<minus>.4s, v<minus>.4s, v<double_mask>.4s
    ushr v<minus_carry0>.4s, v<minus>.4s, #30
    and v<minus>.16b, v<minus>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<minus_carry1>.16b, v<minus_carry0>.16b, #12
    add v29.4s, v<minus>.4s, v<incoming>.4s
    ushr v<plus_carry0>.4s, v<plus>.4s, #30
    and v<plus>.16b, v<plus>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<plus_carry1>.16b, v<plus_carry0>.16b, #12
    add v28.4s, v<plus>.4s, v<incoming>.4s
    zip1 v<lower_pair>.4s, v28.4s, v29.4s
    zip2 v29.4s, v28.4s, v29.4s
    orr v28.16b, v<lower_pair>.16b, v<lower_pair>.16b
    add v<plus>.4s, v30.4s, v31.4s
    sub v<minus>.4s, v31.4s, v30.4s
    add v<minus>.4s, v<minus>.4s, v<double_mask>.4s
    ushr v<minus_carry1>.4s, v<minus>.4s, #30
    and v<minus>.16b, v<minus>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<minus_carry0>.16b, v<minus_carry1>.16b, #12
    add v31.4s, v<minus>.4s, v<incoming>.4s
    ushr v<plus_carry1>.4s, v<plus>.4s, #30
    and v<plus>.16b, v<plus>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<plus_carry0>.16b, v<plus_carry1>.16b, #12
    add v30.4s, v<plus>.4s, v<incoming>.4s
    zip1 v<lower_pair>.4s, v30.4s, v31.4s
    zip2 v31.4s, v30.4s, v31.4s
    orr v30.16b, v<lower_pair>.16b, v<lower_pair>.16b
    movi v<short_bias>.16b, #0
    ins v<short_bias>.s[0], w<top_digit>
    add v<plus>.4s, v20.4s, v21.4s
    sub v<minus>.4s, v21.4s, v20.4s
    add v<minus>.4s, v<minus>.4s, v<short_bias>.4s
    ushr v<minus_carry0>.4s, v<minus>.4s, #30
    and v<minus>.16b, v<minus>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<minus_carry1>.16b, v<minus_carry0>.16b, #12
    add v21.4s, v<minus>.4s, v<incoming>.4s
    ushr v<plus_carry0>.4s, v<plus>.4s, #30
    and v<plus>.16b, v<plus>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<plus_carry1>.16b, v<plus_carry0>.16b, #12
    add v20.4s, v<plus>.4s, v<incoming>.4s
    zip1 v<paired_right_top>.4s, v20.4s, v21.4s
    movi v<digit_mask>.16b, #255
    ushr v<digit_mask>.4s, v<digit_mask>.4s, #2
    mul x<column0>, x<native_sum0>, x<right_real0>
    umulh x<column1>, x<native_sum0>, x<right_real0>
    mov x<native0>, x<column0>
    and x<shared_chunk>, x<native0>, #0xfffffffffffffff
    dup v<shared_bits>.2d, x<shared_chunk>
    smull v<even>.2d, v<paired_left0>.2s, v24.2s
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    sshr v<odd>.2d, v<even>.2d, #30
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    smlal2 v<odd>.2d, v<paired_left0>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left0>.2s, v<rotated>.2s
    uzp1 v<even>.4s, v<even>.4s, v<odd>.4s
    and v16.16b, v<even>.16b, v<digit_mask>.16b
    mul x<lo_product>, x<native_sum0>, x<right_real1>
    umulh x<hi_product>, x<native_sum0>, x<right_real1>
    adds x<column1>, x<column1>, x<lo_product>
    adc x<column2>, xzr, x<hi_product>
    mul x<lo_product>, x<native_sum1>, x<right_real0>
    umulh x<hi_product>, x<native_sum1>, x<right_real0>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, xzr, xzr
    mov x<native1>, x<column1>
    extr x<shared_chunk>, x<native1>, x<native0>, #60
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    dup v<shared_bits>.2d, x<shared_chunk>
    sshr v<even>.2d, v<odd>.2d, #30
    smlal v<even>.2d, v<paired_left1>.2s, v24.2s
    smlal2 v<even>.2d, v<paired_left0>.4s, v24.4s
    smlal v<even>.2d, v<paired_left0>.2s, v25.2s
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    sshr v<odd>.2d, v<even>.2d, #30
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    smlal2 v<odd>.2d, v<paired_left1>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    smlal2 v<odd>.2d, v<paired_left0>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left0>.2s, v<rotated>.2s
    uzp1 v<even>.4s, v<even>.4s, v<odd>.4s
    and v17.16b, v<even>.16b, v<digit_mask>.16b
    mul x<lo_product>, x<native_sum0>, x<right_real2>
    umulh x<hi_product>, x<native_sum0>, x<right_real2>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, xzr, xzr
    mul x<lo_product>, x<native_sum1>, x<right_real1>
    umulh x<hi_product>, x<native_sum1>, x<right_real1>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<native_sum2>, x<right_real0>
    umulh x<hi_product>, x<native_sum2>, x<right_real0>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mov x<native0>, x<column2>
    extr x<shared_chunk>, x<native0>, x<native1>, #56
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    dup v<shared_bits>.2d, x<shared_chunk>
    sshr v<even>.2d, v<odd>.2d, #30
    smlal v<even>.2d, v<paired_left2>.2s, v24.2s
    smlal2 v<even>.2d, v<paired_left1>.4s, v24.4s
    smlal v<even>.2d, v<paired_left1>.2s, v25.2s
    smlal2 v<even>.2d, v<paired_left0>.4s, v25.4s
    smlal v<even>.2d, v<paired_left0>.2s, v26.2s
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    sshr v<odd>.2d, v<even>.2d, #30
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    smlal2 v<odd>.2d, v<paired_left2>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    smlal2 v<odd>.2d, v<paired_left1>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    smlal2 v<odd>.2d, v<paired_left0>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left0>.2s, v<rotated>.2s
    uzp1 v<even>.4s, v<even>.4s, v<odd>.4s
    and v18.16b, v<even>.16b, v<digit_mask>.16b
    mul x<lo_product>, x<native_sum0>, x<right_real3>
    umulh x<hi_product>, x<native_sum0>, x<right_real3>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, xzr, xzr
    mul x<lo_product>, x<native_sum1>, x<right_real2>
    umulh x<hi_product>, x<native_sum1>, x<right_real2>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<native_sum2>, x<right_real1>
    umulh x<hi_product>, x<native_sum2>, x<right_real1>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<native_sum3>, x<right_real0>
    umulh x<hi_product>, x<native_sum3>, x<right_real0>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mov x<native1>, x<column0>
    extr x<shared_chunk>, x<native1>, x<native0>, #52
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    dup v<shared_bits>.2d, x<shared_chunk>
    sshr v<even>.2d, v<odd>.2d, #30
    smlal v<even>.2d, v<paired_left3>.2s, v24.2s
    smlal2 v<even>.2d, v<paired_left2>.4s, v24.4s
    smlal v<even>.2d, v<paired_left2>.2s, v25.2s
    smlal2 v<even>.2d, v<paired_left1>.4s, v25.4s
    smlal v<even>.2d, v<paired_left1>.2s, v26.2s
    smlal2 v<even>.2d, v<paired_left0>.4s, v26.4s
    sshr v<signed_extra>.2d, v<even>.2d, #30
    shl v<even>.2d, v<even>.2d, #34
    ushr v<even>.2d, v<even>.2d, #34
    smlal v<even>.2d, v<paired_left0>.2s, v27.2s
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    sshr v<odd>.2d, v<even>.2d, #30
    add v<odd>.2d, v<odd>.2d, v<signed_extra>.2d
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    smlal2 v<odd>.2d, v<paired_left3>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    smlal2 v<odd>.2d, v<paired_left2>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    smlal2 v<odd>.2d, v<paired_left1>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left1>.2s, v<rotated>.2s
    sshr v<signed_extra>.2d, v<odd>.2d, #30
    shl v<odd>.2d, v<odd>.2d, #34
    ushr v<odd>.2d, v<odd>.2d, #34
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    smlal2 v<odd>.2d, v<paired_left0>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left0>.2s, v<rotated>.2s
    uzp1 v<even>.4s, v<even>.4s, v<odd>.4s
    and v19.16b, v<even>.16b, v<digit_mask>.16b
    mul x<lo_product>, x<native_sum0>, x<right_real4>
    umulh x<hi_product>, x<native_sum0>, x<right_real4>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, xzr, xzr
    mul x<lo_product>, x<native_sum1>, x<right_real3>
    umulh x<hi_product>, x<native_sum1>, x<right_real3>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<native_sum2>, x<right_real2>
    umulh x<hi_product>, x<native_sum2>, x<right_real2>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<native_sum3>, x<right_real1>
    umulh x<hi_product>, x<native_sum3>, x<right_real1>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<native_sum4>, x<right_real0>
    umulh x<hi_product>, x<native_sum4>, x<right_real0>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mov x<native0>, x<column1>
    extr x<shared_chunk>, x<native0>, x<native1>, #48
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    dup v<shared_bits>.2d, x<shared_chunk>
    sshr v<even>.2d, v<odd>.2d, #30
    add v<even>.2d, v<even>.2d, v<signed_extra>.2d
    smlal v<even>.2d, v<paired_left4>.2s, v24.2s
    smlal2 v<even>.2d, v<paired_left3>.4s, v24.4s
    smlal v<even>.2d, v<paired_left3>.2s, v25.2s
    smlal2 v<even>.2d, v<paired_left2>.4s, v25.4s
    smlal v<even>.2d, v<paired_left2>.2s, v26.2s
    smlal2 v<even>.2d, v<paired_left1>.4s, v26.4s
    sshr v<signed_extra>.2d, v<even>.2d, #30
    shl v<even>.2d, v<even>.2d, #34
    ushr v<even>.2d, v<even>.2d, #34
    smlal v<even>.2d, v<paired_left1>.2s, v27.2s
    smlal2 v<even>.2d, v<paired_left0>.4s, v27.4s
    smlal v<even>.2d, v<paired_left0>.2s, v28.2s
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    sshr v<odd>.2d, v<even>.2d, #30
    add v<odd>.2d, v<odd>.2d, v<signed_extra>.2d
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    smlal2 v<odd>.2d, v<paired_left4>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    smlal2 v<odd>.2d, v<paired_left3>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    smlal2 v<odd>.2d, v<paired_left2>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left2>.2s, v<rotated>.2s
    sshr v<signed_extra>.2d, v<odd>.2d, #30
    shl v<odd>.2d, v<odd>.2d, #34
    ushr v<odd>.2d, v<odd>.2d, #34
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    smlal2 v<odd>.2d, v<paired_left1>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    smlal2 v<odd>.2d, v<paired_left0>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left0>.2s, v<rotated>.2s
    uzp1 v<even>.4s, v<even>.4s, v<odd>.4s
    and v20.16b, v<even>.16b, v<digit_mask>.16b
    mul x<lo_product>, x<native_sum0>, x<right_real5>
    umulh x<hi_product>, x<native_sum0>, x<right_real5>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, xzr, xzr
    mul x<lo_product>, x<native_sum1>, x<right_real4>
    umulh x<hi_product>, x<native_sum1>, x<right_real4>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<native_sum2>, x<right_real3>
    umulh x<hi_product>, x<native_sum2>, x<right_real3>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<native_sum3>, x<right_real2>
    umulh x<hi_product>, x<native_sum3>, x<right_real2>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<native_sum4>, x<right_real1>
    umulh x<hi_product>, x<native_sum4>, x<right_real1>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<native_sum5>, x<right_real0>
    umulh x<hi_product>, x<native_sum5>, x<right_real0>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mov x<native1>, x<column2>
    extr x<shared_chunk>, x<native1>, x<native0>, #44
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    dup v<shared_bits>.2d, x<shared_chunk>
    sshr v<even>.2d, v<odd>.2d, #30
    add v<even>.2d, v<even>.2d, v<signed_extra>.2d
    smlal v<even>.2d, v<paired_left5>.2s, v24.2s
    smlal2 v<even>.2d, v<paired_left4>.4s, v24.4s
    smlal v<even>.2d, v<paired_left4>.2s, v25.2s
    smlal2 v<even>.2d, v<paired_left3>.4s, v25.4s
    smlal v<even>.2d, v<paired_left3>.2s, v26.2s
    smlal2 v<even>.2d, v<paired_left2>.4s, v26.4s
    sshr v<signed_extra>.2d, v<even>.2d, #30
    shl v<even>.2d, v<even>.2d, #34
    ushr v<even>.2d, v<even>.2d, #34
    smlal v<even>.2d, v<paired_left2>.2s, v27.2s
    smlal2 v<even>.2d, v<paired_left1>.4s, v27.4s
    smlal v<even>.2d, v<paired_left1>.2s, v28.2s
    smlal2 v<even>.2d, v<paired_left0>.4s, v28.4s
    smlal v<even>.2d, v<paired_left0>.2s, v29.2s
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    sshr v<odd>.2d, v<even>.2d, #30
    add v<odd>.2d, v<odd>.2d, v<signed_extra>.2d
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    smlal2 v<odd>.2d, v<paired_left5>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    smlal2 v<odd>.2d, v<paired_left4>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    smlal2 v<odd>.2d, v<paired_left3>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left3>.2s, v<rotated>.2s
    sshr v<signed_extra>.2d, v<odd>.2d, #30
    shl v<odd>.2d, v<odd>.2d, #34
    ushr v<odd>.2d, v<odd>.2d, #34
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    smlal2 v<odd>.2d, v<paired_left2>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    smlal2 v<odd>.2d, v<paired_left1>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    smlal2 v<odd>.2d, v<paired_left0>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left0>.2s, v<rotated>.2s
    uzp1 v<even>.4s, v<even>.4s, v<odd>.4s
    and v21.16b, v<even>.16b, v<digit_mask>.16b
    mul x<lo_product>, x<native_sum0>, x<right_real6>
    umulh x<hi_product>, x<native_sum0>, x<right_real6>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, xzr, xzr
    mul x<lo_product>, x<native_sum1>, x<right_real5>
    umulh x<hi_product>, x<native_sum1>, x<right_real5>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<native_sum2>, x<right_real4>
    umulh x<hi_product>, x<native_sum2>, x<right_real4>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<native_sum3>, x<right_real3>
    umulh x<hi_product>, x<native_sum3>, x<right_real3>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<native_sum4>, x<right_real2>
    umulh x<hi_product>, x<native_sum4>, x<right_real2>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<native_sum5>, x<right_real1>
    umulh x<hi_product>, x<native_sum5>, x<right_real1>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<native_sum6>, x<right_real0>
    umulh x<hi_product>, x<native_sum6>, x<right_real0>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mov x<native0>, x<column0>
    extr x<shared_chunk>, x<native0>, x<native1>, #40
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    dup v<shared_bits>.2d, x<shared_chunk>
    sshr v<even>.2d, v<odd>.2d, #30
    add v<even>.2d, v<even>.2d, v<signed_extra>.2d
    smlal v<even>.2d, v<paired_left6>.2s, v24.2s
    smlal2 v<even>.2d, v<paired_left5>.4s, v24.4s
    smlal v<even>.2d, v<paired_left5>.2s, v25.2s
    smlal2 v<even>.2d, v<paired_left4>.4s, v25.4s
    smlal v<even>.2d, v<paired_left4>.2s, v26.2s
    smlal2 v<even>.2d, v<paired_left3>.4s, v26.4s
    sshr v<signed_extra>.2d, v<even>.2d, #30
    shl v<even>.2d, v<even>.2d, #34
    ushr v<even>.2d, v<even>.2d, #34
    smlal v<even>.2d, v<paired_left3>.2s, v27.2s
    smlal2 v<even>.2d, v<paired_left2>.4s, v27.4s
    smlal v<even>.2d, v<paired_left2>.2s, v28.2s
    smlal2 v<even>.2d, v<paired_left1>.4s, v28.4s
    smlal v<even>.2d, v<paired_left1>.2s, v29.2s
    smlal2 v<even>.2d, v<paired_left0>.4s, v29.4s
    ssra v<signed_extra>.2d, v<even>.2d, #30
    shl v<even>.2d, v<even>.2d, #34
    ushr v<even>.2d, v<even>.2d, #34
    smlal v<even>.2d, v<paired_left0>.2s, v30.2s
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    sshr v<odd>.2d, v<even>.2d, #30
    add v<odd>.2d, v<odd>.2d, v<signed_extra>.2d
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    smlal2 v<odd>.2d, v<paired_left6>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    smlal2 v<odd>.2d, v<paired_left5>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    smlal2 v<odd>.2d, v<paired_left4>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left4>.2s, v<rotated>.2s
    sshr v<signed_extra>.2d, v<odd>.2d, #30
    shl v<odd>.2d, v<odd>.2d, #34
    ushr v<odd>.2d, v<odd>.2d, #34
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    smlal2 v<odd>.2d, v<paired_left3>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    smlal2 v<odd>.2d, v<paired_left2>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    smlal2 v<odd>.2d, v<paired_left1>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left1>.2s, v<rotated>.2s
    ssra v<signed_extra>.2d, v<odd>.2d, #30
    shl v<odd>.2d, v<odd>.2d, #34
    ushr v<odd>.2d, v<odd>.2d, #34
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    smlal2 v<odd>.2d, v<paired_left0>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left0>.2s, v<rotated>.2s
    uzp1 v<even>.4s, v<even>.4s, v<odd>.4s
    and v22.16b, v<even>.16b, v<digit_mask>.16b
    mul x<lo_product>, x<native_sum0>, x<right_real7>
    umulh x<hi_product>, x<native_sum0>, x<right_real7>
    adds x<column1>, x<column1>, x<lo_product>
    adc x<column2>, x<column2>, x<hi_product>
    mul x<lo_product>, x<native_sum7>, x<right_real0>
    umulh x<hi_product>, x<native_sum7>, x<right_real0>
    adds x<column1>, x<column1>, x<lo_product>
    adc x<column2>, x<column2>, x<hi_product>
    mul x<lo_product>, x<native_sum1>, x<right_real6>
    umulh x<hi_product>, x<native_sum1>, x<right_real6>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, xzr, xzr
    mul x<lo_product>, x<native_sum2>, x<right_real5>
    umulh x<hi_product>, x<native_sum2>, x<right_real5>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<native_sum3>, x<right_real4>
    umulh x<hi_product>, x<native_sum3>, x<right_real4>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<native_sum4>, x<right_real3>
    umulh x<hi_product>, x<native_sum4>, x<right_real3>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<native_sum5>, x<right_real2>
    umulh x<hi_product>, x<native_sum5>, x<right_real2>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<native_sum6>, x<right_real1>
    umulh x<hi_product>, x<native_sum6>, x<right_real1>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mov x<native1>, x<column1>
    extr x<shared_chunk>, x<native1>, x<native0>, #36
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    dup v<shared_bits>.2d, x<shared_chunk>
    sshr v<even>.2d, v<odd>.2d, #30
    add v<even>.2d, v<even>.2d, v<signed_extra>.2d
    smlal v<even>.2d, v<paired_left7>.2s, v24.2s
    smlal2 v<even>.2d, v<paired_left6>.4s, v24.4s
    smlal v<even>.2d, v<paired_left6>.2s, v25.2s
    smlal2 v<even>.2d, v<paired_left5>.4s, v25.4s
    smlal v<even>.2d, v<paired_left5>.2s, v26.2s
    smlal2 v<even>.2d, v<paired_left4>.4s, v26.4s
    sshr v<signed_extra>.2d, v<even>.2d, #30
    shl v<even>.2d, v<even>.2d, #34
    ushr v<even>.2d, v<even>.2d, #34
    smlal v<even>.2d, v<paired_left4>.2s, v27.2s
    smlal2 v<even>.2d, v<paired_left3>.4s, v27.4s
    smlal v<even>.2d, v<paired_left3>.2s, v28.2s
    smlal2 v<even>.2d, v<paired_left2>.4s, v28.4s
    smlal v<even>.2d, v<paired_left2>.2s, v29.2s
    smlal2 v<even>.2d, v<paired_left1>.4s, v29.4s
    ssra v<signed_extra>.2d, v<even>.2d, #30
    shl v<even>.2d, v<even>.2d, #34
    ushr v<even>.2d, v<even>.2d, #34
    smlal v<even>.2d, v<paired_left1>.2s, v30.2s
    smlal2 v<even>.2d, v<paired_left0>.4s, v30.4s
    smlal v<even>.2d, v<paired_left0>.2s, v31.2s
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    sshr v<odd>.2d, v<even>.2d, #30
    add v<odd>.2d, v<odd>.2d, v<signed_extra>.2d
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    smlal2 v<odd>.2d, v<paired_left7>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    smlal2 v<odd>.2d, v<paired_left6>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    smlal2 v<odd>.2d, v<paired_left5>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left5>.2s, v<rotated>.2s
    sshr v<signed_extra>.2d, v<odd>.2d, #30
    shl v<odd>.2d, v<odd>.2d, #34
    ushr v<odd>.2d, v<odd>.2d, #34
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    smlal2 v<odd>.2d, v<paired_left4>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    smlal2 v<odd>.2d, v<paired_left3>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    smlal2 v<odd>.2d, v<paired_left2>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left2>.2s, v<rotated>.2s
    ssra v<signed_extra>.2d, v<odd>.2d, #30
    shl v<odd>.2d, v<odd>.2d, #34
    ushr v<odd>.2d, v<odd>.2d, #34
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    smlal2 v<odd>.2d, v<paired_left1>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    smlal2 v<odd>.2d, v<paired_left0>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left0>.2s, v<rotated>.2s
    uzp1 v<even>.4s, v<even>.4s, v<odd>.4s
    and v23.16b, v<even>.16b, v<digit_mask>.16b
    adds x<column2>, x<column2>, #1
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<native_sum1>, x<right_real7>
    umulh x<hi_product>, x<native_sum1>, x<right_real7>
    adds x<column2>, x<column2>, x<lo_product>
    adc x<column0>, x<column0>, x<hi_product>
    mul x<lo_product>, x<native_sum7>, x<right_real1>
    umulh x<hi_product>, x<native_sum7>, x<right_real1>
    adds x<column2>, x<column2>, x<lo_product>
    adc x<column0>, x<column0>, x<hi_product>
    mul x<lo_product>, x<native_sum2>, x<right_real6>
    umulh x<hi_product>, x<native_sum2>, x<right_real6>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, xzr, xzr
    mul x<lo_product>, x<native_sum3>, x<right_real5>
    umulh x<hi_product>, x<native_sum3>, x<right_real5>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<native_sum4>, x<right_real4>
    umulh x<hi_product>, x<native_sum4>, x<right_real4>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<native_sum5>, x<right_real3>
    umulh x<hi_product>, x<native_sum5>, x<right_real3>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<native_sum6>, x<right_real2>
    umulh x<hi_product>, x<native_sum6>, x<right_real2>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mov x<native0>, x<column2>
    extr x<shared_chunk>, x<native0>, x<native1>, #32
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    dup v<shared_bits>.2d, x<shared_chunk>
    sshr v<even>.2d, v<odd>.2d, #30
    add v<even>.2d, v<even>.2d, v<signed_extra>.2d
    smlal v<even>.2d, v<paired_left8>.2s, v24.2s
    smlal2 v<even>.2d, v<paired_left7>.4s, v24.4s
    smlal v<even>.2d, v<paired_left7>.2s, v25.2s
    smlal2 v<even>.2d, v<paired_left6>.4s, v25.4s
    smlal v<even>.2d, v<paired_left6>.2s, v26.2s
    smlal2 v<even>.2d, v<paired_left5>.4s, v26.4s
    sshr v<signed_extra>.2d, v<even>.2d, #30
    shl v<even>.2d, v<even>.2d, #34
    ushr v<even>.2d, v<even>.2d, #34
    smlal v<even>.2d, v<paired_left5>.2s, v27.2s
    smlal2 v<even>.2d, v<paired_left4>.4s, v27.4s
    smlal v<even>.2d, v<paired_left4>.2s, v28.2s
    smlal2 v<even>.2d, v<paired_left3>.4s, v28.4s
    smlal v<even>.2d, v<paired_left3>.2s, v29.2s
    smlal2 v<even>.2d, v<paired_left2>.4s, v29.4s
    ssra v<signed_extra>.2d, v<even>.2d, #30
    shl v<even>.2d, v<even>.2d, #34
    ushr v<even>.2d, v<even>.2d, #34
    smlal v<even>.2d, v<paired_left2>.2s, v30.2s
    smlal2 v<even>.2d, v<paired_left1>.4s, v30.4s
    smlal v<even>.2d, v<paired_left1>.2s, v31.2s
    smlal2 v<even>.2d, v<paired_left0>.4s, v31.4s
    smlal v<even>.2d, v<paired_left0>.2s, v<paired_right_top>.2s
    mov x<scale>, #0x1b00000
    dup v<scale>.4s, w<scale>
    umlal v<even>.2d, v16.2s, v<scale>.2s
    mov x<signed_adjust>, #0x8000000
    dup v<signed_adjust>.2d, x<signed_adjust>
    sub v<even>.2d, v<even>.2d, v<signed_adjust>.2d
    and x<lower>, x<shared_chunk>, #0x3fffffff
    dup v<low_digit>.2d, x<lower>
    add v<even>.2d, v<even>.2d, v<low_digit>.2d
    sshr v<odd>.2d, v<even>.2d, #30
    add v<odd>.2d, v<odd>.2d, v<signed_extra>.2d
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    smlal v<odd>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    smlal2 v<odd>.2d, v<paired_left7>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    smlal2 v<odd>.2d, v<paired_left6>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    smlal2 v<odd>.2d, v<paired_left5>.4s, v<rotated>.4s
    sshr v<signed_extra>.2d, v<odd>.2d, #30
    shl v<odd>.2d, v<odd>.2d, #34
    ushr v<odd>.2d, v<odd>.2d, #34
    smlal v<odd>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    smlal2 v<odd>.2d, v<paired_left4>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    smlal2 v<odd>.2d, v<paired_left3>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    smlal2 v<odd>.2d, v<paired_left2>.4s, v<rotated>.4s
    ssra v<signed_extra>.2d, v<odd>.2d, #30
    shl v<odd>.2d, v<odd>.2d, #34
    ushr v<odd>.2d, v<odd>.2d, #34
    smlal v<odd>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    smlal2 v<odd>.2d, v<paired_left1>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    smlal2 v<odd>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal2 v<odd>.2d, v16.4s, v<scale>.4s
    usra v<odd>.2d, v<shared_bits>.2d, #30
    sli v<even>.2d, v<odd>.2d, #30
    uzp1 v24.4s, v<even>.4s, v<even>.4s
    ushr v16.2d, v<even>.2d, #32
    mul x<lo_product>, x<native_sum2>, x<right_real7>
    umulh x<hi_product>, x<native_sum2>, x<right_real7>
    adds x<column0>, x<column0>, x<lo_product>
    adc x<column1>, x<column1>, x<hi_product>
    mul x<lo_product>, x<native_sum7>, x<right_real2>
    umulh x<hi_product>, x<native_sum7>, x<right_real2>
    adds x<column0>, x<column0>, x<lo_product>
    adc x<column1>, x<column1>, x<hi_product>
    mul x<lo_product>, x<native_sum3>, x<right_real6>
    umulh x<hi_product>, x<native_sum3>, x<right_real6>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, xzr, xzr
    mul x<lo_product>, x<native_sum4>, x<right_real5>
    umulh x<hi_product>, x<native_sum4>, x<right_real5>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<native_sum5>, x<right_real4>
    umulh x<hi_product>, x<native_sum5>, x<right_real4>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<native_sum6>, x<right_real3>
    umulh x<hi_product>, x<native_sum6>, x<right_real3>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mov x<native1>, x<column0>
    extr x<shared_chunk>, x<native1>, x<native0>, #28
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    dup v<shared_bits>.2d, x<shared_chunk>
    sshr v<even>.2d, v<odd>.2d, #30
    add v<even>.2d, v<even>.2d, v<signed_extra>.2d
    smlal v<even>.2d, v<paired_left8>.2s, v25.2s
    smlal2 v<even>.2d, v<paired_left7>.4s, v25.4s
    smlal v<even>.2d, v<paired_left7>.2s, v26.2s
    smlal2 v<even>.2d, v<paired_left6>.4s, v26.4s
    smlal v<even>.2d, v<paired_left6>.2s, v27.2s
    smlal2 v<even>.2d, v<paired_left5>.4s, v27.4s
    sshr v<signed_extra>.2d, v<even>.2d, #30
    shl v<even>.2d, v<even>.2d, #34
    ushr v<even>.2d, v<even>.2d, #34
    smlal v<even>.2d, v<paired_left5>.2s, v28.2s
    smlal2 v<even>.2d, v<paired_left4>.4s, v28.4s
    smlal v<even>.2d, v<paired_left4>.2s, v29.2s
    smlal2 v<even>.2d, v<paired_left3>.4s, v29.4s
    smlal v<even>.2d, v<paired_left3>.2s, v30.2s
    smlal2 v<even>.2d, v<paired_left2>.4s, v30.4s
    ssra v<signed_extra>.2d, v<even>.2d, #30
    shl v<even>.2d, v<even>.2d, #34
    ushr v<even>.2d, v<even>.2d, #34
    smlal v<even>.2d, v<paired_left2>.2s, v31.2s
    smlal2 v<even>.2d, v<paired_left1>.4s, v31.4s
    smlal v<even>.2d, v<paired_left1>.2s, v<paired_right_top>.2s
    umlal v<even>.2d, v17.2s, v<scale>.2s
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    sshr v<odd>.2d, v<even>.2d, #30
    add v<odd>.2d, v<odd>.2d, v<signed_extra>.2d
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    smlal v<odd>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    smlal2 v<odd>.2d, v<paired_left7>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    smlal2 v<odd>.2d, v<paired_left6>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    smlal2 v<odd>.2d, v<paired_left5>.4s, v<rotated>.4s
    sshr v<signed_extra>.2d, v<odd>.2d, #30
    shl v<odd>.2d, v<odd>.2d, #34
    ushr v<odd>.2d, v<odd>.2d, #34
    smlal v<odd>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    smlal2 v<odd>.2d, v<paired_left4>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    smlal2 v<odd>.2d, v<paired_left3>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    smlal2 v<odd>.2d, v<paired_left2>.4s, v<rotated>.4s
    ssra v<signed_extra>.2d, v<odd>.2d, #30
    shl v<odd>.2d, v<odd>.2d, #34
    ushr v<odd>.2d, v<odd>.2d, #34
    smlal v<odd>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    smlal2 v<odd>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal2 v<odd>.2d, v17.4s, v<scale>.4s
    sli v<even>.2d, v<odd>.2d, #30
    sli v16.2d, v<even>.2d, #28
    ushr v17.2d, v<even>.2d, #36
    mul x<lo_product>, x<native_sum3>, x<right_real7>
    umulh x<hi_product>, x<native_sum3>, x<right_real7>
    adds x<column1>, x<column1>, x<lo_product>
    adc x<column2>, x<column2>, x<hi_product>
    mul x<lo_product>, x<native_sum7>, x<right_real3>
    umulh x<hi_product>, x<native_sum7>, x<right_real3>
    adds x<column1>, x<column1>, x<lo_product>
    adc x<column2>, x<column2>, x<hi_product>
    mul x<lo_product>, x<native_sum4>, x<right_real6>
    umulh x<hi_product>, x<native_sum4>, x<right_real6>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, xzr, xzr
    mul x<lo_product>, x<native_sum5>, x<right_real5>
    umulh x<hi_product>, x<native_sum5>, x<right_real5>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<native_sum6>, x<right_real4>
    umulh x<hi_product>, x<native_sum6>, x<right_real4>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mov x<native0>, x<column1>
    extr x<shared_chunk>, x<native0>, x<native1>, #24
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    dup v<shared_bits>.2d, x<shared_chunk>
    sshr v<even>.2d, v<odd>.2d, #30
    add v<even>.2d, v<even>.2d, v<signed_extra>.2d
    smlal v<even>.2d, v<paired_left8>.2s, v26.2s
    smlal2 v<even>.2d, v<paired_left7>.4s, v26.4s
    smlal v<even>.2d, v<paired_left7>.2s, v27.2s
    smlal2 v<even>.2d, v<paired_left6>.4s, v27.4s
    smlal v<even>.2d, v<paired_left6>.2s, v28.2s
    smlal2 v<even>.2d, v<paired_left5>.4s, v28.4s
    sshr v<signed_extra>.2d, v<even>.2d, #30
    shl v<even>.2d, v<even>.2d, #34
    ushr v<even>.2d, v<even>.2d, #34
    smlal v<even>.2d, v<paired_left5>.2s, v29.2s
    smlal2 v<even>.2d, v<paired_left4>.4s, v29.4s
    smlal v<even>.2d, v<paired_left4>.2s, v30.2s
    smlal2 v<even>.2d, v<paired_left3>.4s, v30.4s
    smlal v<even>.2d, v<paired_left3>.2s, v31.2s
    smlal2 v<even>.2d, v<paired_left2>.4s, v31.4s
    ssra v<signed_extra>.2d, v<even>.2d, #30
    shl v<even>.2d, v<even>.2d, #34
    ushr v<even>.2d, v<even>.2d, #34
    smlal v<even>.2d, v<paired_left2>.2s, v<paired_right_top>.2s
    umlal v<even>.2d, v18.2s, v<scale>.2s
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    sshr v<odd>.2d, v<even>.2d, #30
    add v<odd>.2d, v<odd>.2d, v<signed_extra>.2d
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    smlal v<odd>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    smlal2 v<odd>.2d, v<paired_left7>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    smlal2 v<odd>.2d, v<paired_left6>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    smlal2 v<odd>.2d, v<paired_left5>.4s, v<rotated>.4s
    sshr v<signed_extra>.2d, v<odd>.2d, #30
    shl v<odd>.2d, v<odd>.2d, #34
    ushr v<odd>.2d, v<odd>.2d, #34
    smlal v<odd>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    smlal2 v<odd>.2d, v<paired_left4>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    smlal2 v<odd>.2d, v<paired_left3>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    smlal2 v<odd>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal2 v<odd>.2d, v18.4s, v<scale>.4s
    sli v<even>.2d, v<odd>.2d, #30
    sli v17.2d, v<even>.2d, #24
    ushr v18.2d, v<even>.2d, #40
    mul x<lo_product>, x<native_sum4>, x<right_real7>
    umulh x<hi_product>, x<native_sum4>, x<right_real7>
    adds x<column2>, x<column2>, x<lo_product>
    adc x<column0>, x<column0>, x<hi_product>
    mul x<lo_product>, x<native_sum7>, x<right_real4>
    umulh x<hi_product>, x<native_sum7>, x<right_real4>
    adds x<column2>, x<column2>, x<lo_product>
    adc x<column0>, x<column0>, x<hi_product>
    mul x<lo_product>, x<native_sum5>, x<right_real6>
    umulh x<hi_product>, x<native_sum5>, x<right_real6>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, xzr, xzr
    mul x<lo_product>, x<native_sum6>, x<right_real5>
    umulh x<hi_product>, x<native_sum6>, x<right_real5>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mov x<native1>, x<column2>
    extr x<shared_chunk>, x<native1>, x<native0>, #20
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    dup v<shared_bits>.2d, x<shared_chunk>
    sshr v<even>.2d, v<odd>.2d, #30
    add v<even>.2d, v<even>.2d, v<signed_extra>.2d
    smlal v<even>.2d, v<paired_left8>.2s, v27.2s
    smlal2 v<even>.2d, v<paired_left7>.4s, v27.4s
    smlal v<even>.2d, v<paired_left7>.2s, v28.2s
    smlal2 v<even>.2d, v<paired_left6>.4s, v28.4s
    smlal v<even>.2d, v<paired_left6>.2s, v29.2s
    smlal2 v<even>.2d, v<paired_left5>.4s, v29.4s
    sshr v<signed_extra>.2d, v<even>.2d, #30
    shl v<even>.2d, v<even>.2d, #34
    ushr v<even>.2d, v<even>.2d, #34
    smlal v<even>.2d, v<paired_left5>.2s, v30.2s
    smlal2 v<even>.2d, v<paired_left4>.4s, v30.4s
    smlal v<even>.2d, v<paired_left4>.2s, v31.2s
    smlal2 v<even>.2d, v<paired_left3>.4s, v31.4s
    smlal v<even>.2d, v<paired_left3>.2s, v<paired_right_top>.2s
    umlal v<even>.2d, v19.2s, v<scale>.2s
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    sshr v<odd>.2d, v<even>.2d, #30
    add v<odd>.2d, v<odd>.2d, v<signed_extra>.2d
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    smlal v<odd>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    smlal2 v<odd>.2d, v<paired_left7>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    smlal2 v<odd>.2d, v<paired_left6>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    smlal2 v<odd>.2d, v<paired_left5>.4s, v<rotated>.4s
    sshr v<signed_extra>.2d, v<odd>.2d, #30
    shl v<odd>.2d, v<odd>.2d, #34
    ushr v<odd>.2d, v<odd>.2d, #34
    smlal v<odd>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    smlal2 v<odd>.2d, v<paired_left4>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    smlal2 v<odd>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal2 v<odd>.2d, v19.4s, v<scale>.4s
    sli v<even>.2d, v<odd>.2d, #30
    sli v18.2d, v<even>.2d, #20
    ushr v19.2d, v<even>.2d, #44
    mul x<lo_product>, x<native_sum5>, x<right_real7>
    umulh x<hi_product>, x<native_sum5>, x<right_real7>
    adds x<column0>, x<column0>, x<lo_product>
    adc x<column1>, x<column1>, x<hi_product>
    mul x<lo_product>, x<native_sum7>, x<right_real5>
    umulh x<hi_product>, x<native_sum7>, x<right_real5>
    adds x<column0>, x<column0>, x<lo_product>
    adc x<column1>, x<column1>, x<hi_product>
    mul x<lo_product>, x<native_sum6>, x<right_real6>
    umulh x<hi_product>, x<native_sum6>, x<right_real6>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, xzr, xzr
    mov x<native0>, x<column0>
    extr x<shared_chunk>, x<native0>, x<native1>, #16
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    dup v<shared_bits>.2d, x<shared_chunk>
    sshr v<even>.2d, v<odd>.2d, #30
    add v<even>.2d, v<even>.2d, v<signed_extra>.2d
    smlal v<even>.2d, v<paired_left8>.2s, v28.2s
    smlal2 v<even>.2d, v<paired_left7>.4s, v28.4s
    smlal v<even>.2d, v<paired_left7>.2s, v29.2s
    smlal2 v<even>.2d, v<paired_left6>.4s, v29.4s
    smlal v<even>.2d, v<paired_left6>.2s, v30.2s
    smlal2 v<even>.2d, v<paired_left5>.4s, v30.4s
    sshr v<signed_extra>.2d, v<even>.2d, #30
    shl v<even>.2d, v<even>.2d, #34
    ushr v<even>.2d, v<even>.2d, #34
    smlal v<even>.2d, v<paired_left5>.2s, v31.2s
    smlal2 v<even>.2d, v<paired_left4>.4s, v31.4s
    smlal v<even>.2d, v<paired_left4>.2s, v<paired_right_top>.2s
    umlal v<even>.2d, v20.2s, v<scale>.2s
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    sshr v<odd>.2d, v<even>.2d, #30
    add v<odd>.2d, v<odd>.2d, v<signed_extra>.2d
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    smlal v<odd>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    smlal2 v<odd>.2d, v<paired_left7>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    smlal2 v<odd>.2d, v<paired_left6>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    smlal2 v<odd>.2d, v<paired_left5>.4s, v<rotated>.4s
    sshr v<signed_extra>.2d, v<odd>.2d, #30
    shl v<odd>.2d, v<odd>.2d, #34
    ushr v<odd>.2d, v<odd>.2d, #34
    smlal v<odd>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    smlal2 v<odd>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal2 v<odd>.2d, v20.4s, v<scale>.4s
    sli v<even>.2d, v<odd>.2d, #30
    sli v19.2d, v<even>.2d, #16
    ushr v20.2d, v<even>.2d, #48
    mul x<lo_product>, x<native_sum6>, x<right_real7>
    umulh x<hi_product>, x<native_sum6>, x<right_real7>
    adds x<column1>, x<column1>, x<lo_product>
    adc x<column2>, x<column2>, x<hi_product>
    mul x<lo_product>, x<native_sum7>, x<right_real6>
    umulh x<hi_product>, x<native_sum7>, x<right_real6>
    adds x<column1>, x<column1>, x<lo_product>
    adc x<column2>, x<column2>, x<hi_product>
    mov x<native1>, x<column1>
    extr x<shared_chunk>, x<native1>, x<native0>, #12
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    dup v<shared_bits>.2d, x<shared_chunk>
    sshr v<even>.2d, v<odd>.2d, #30
    add v<even>.2d, v<even>.2d, v<signed_extra>.2d
    smlal v<even>.2d, v<paired_left8>.2s, v29.2s
    smlal2 v<even>.2d, v<paired_left7>.4s, v29.4s
    smlal v<even>.2d, v<paired_left7>.2s, v30.2s
    smlal2 v<even>.2d, v<paired_left6>.4s, v30.4s
    smlal v<even>.2d, v<paired_left6>.2s, v31.2s
    smlal2 v<even>.2d, v<paired_left5>.4s, v31.4s
    sshr v<signed_extra>.2d, v<even>.2d, #30
    shl v<even>.2d, v<even>.2d, #34
    ushr v<even>.2d, v<even>.2d, #34
    smlal v<even>.2d, v<paired_left5>.2s, v<paired_right_top>.2s
    umlal v<even>.2d, v21.2s, v<scale>.2s
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    sshr v<odd>.2d, v<even>.2d, #30
    add v<odd>.2d, v<odd>.2d, v<signed_extra>.2d
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    smlal v<odd>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    smlal2 v<odd>.2d, v<paired_left7>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    smlal2 v<odd>.2d, v<paired_left6>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    smlal2 v<odd>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal2 v<odd>.2d, v21.4s, v<scale>.4s
    sli v<even>.2d, v<odd>.2d, #30
    sli v20.2d, v<even>.2d, #12
    ushr v21.2d, v<even>.2d, #52
    mul x<lo_product>, x<native_sum7>, x<right_real7>
    umulh x<hi_product>, x<native_sum7>, x<right_real7>
    adds x<column2>, x<column2>, x<lo_product>
    adc x<column0>, xzr, x<hi_product>
    mov x<native0>, x<column2>
    extr x<shared_chunk>, x<native0>, x<native1>, #8
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    dup v<shared_bits>.2d, x<shared_chunk>
    sshr v<even>.2d, v<odd>.2d, #30
    smlal v<even>.2d, v<paired_left8>.2s, v30.2s
    smlal2 v<even>.2d, v<paired_left7>.4s, v30.4s
    smlal v<even>.2d, v<paired_left7>.2s, v31.2s
    smlal2 v<even>.2d, v<paired_left6>.4s, v31.4s
    smlal v<even>.2d, v<paired_left6>.2s, v<paired_right_top>.2s
    umlal v<even>.2d, v22.2s, v<scale>.2s
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    sshr v<odd>.2d, v<even>.2d, #30
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    smlal v<odd>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    smlal2 v<odd>.2d, v<paired_left7>.4s, v<rotated>.4s
    smlal v<odd>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    smlal2 v<odd>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal2 v<odd>.2d, v22.4s, v<scale>.4s
    sli v<even>.2d, v<odd>.2d, #30
    sli v21.2d, v<even>.2d, #8
    ushr v22.2d, v<even>.2d, #56
    lsr x<shared_chunk>, x<native0>, #4
    dup v<shared_bits>.2d, x<shared_chunk>
    sshr v<even>.2d, v<odd>.2d, #30
    smlal v<even>.2d, v<paired_left8>.2s, v31.2s
    smlal2 v<even>.2d, v<paired_left7>.4s, v31.4s
    smlal v<even>.2d, v<paired_left7>.2s, v<paired_right_top>.2s
    umlal v<even>.2d, v23.2s, v<scale>.2s
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    sshr v<odd>.2d, v<even>.2d, #30
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    smlal v<odd>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    smlal2 v<odd>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal2 v<odd>.2d, v23.4s, v<scale>.4s
    sli v<even>.2d, v<odd>.2d, #30
    sli v22.2d, v<even>.2d, #4
    mov x<native1>, x<column0>
    dup v<shared_bits>.2d, x<native1>
    sshr v<even>.2d, v<odd>.2d, #30
    smlal v<even>.2d, v<paired_left8>.2s, v<paired_right_top>.2s
    mov x<signed_adjust>, #27
    lsl x<signed_adjust>, x<signed_adjust>, #47
    dup v<signed_adjust>.2d, x<signed_adjust>
    add v<even>.2d, v<even>.2d, v<signed_adjust>.2d
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    orr v23.16b, v<even>.16b, v<even>.16b
slothy_zone0_end:

slothy_zone1_begin:
    movi v<factor27>.4s, #27
    umull v<rotated>.2d, v24.2s, v<factor27>.2s
    shl v<rotated>.2d, v<rotated>.2d, #20
    add v23.2d, v23.2d, v<rotated>.2d
    umov x<canonical0>, v16.d[0]
    umov x<canonical1>, v17.d[0]
    umov x<canonical2>, v18.d[0]
    umov x<canonical3>, v19.d[0]
    umov x<canonical4>, v20.d[0]
    umov x<canonical5>, v21.d[0]
    umov x<canonical6>, v22.d[0]
    umov x<canonical7>, v23.d[0]
    mov x<modulus_top_plus_one>, #0x1b0000000000000

    // If S >= 121597189939003392*2^448, subtract 121597189939003392*2^448. Otherwise restore X = S-1.
    cmp x<canonical7>, x<modulus_top_plus_one>
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    sbcs x<canonical0>, x<canonical0>, xzr
    sbcs x<canonical1>, x<canonical1>, xzr
    sbcs x<canonical2>, x<canonical2>, xzr
    sbcs x<canonical3>, x<canonical3>, xzr
    sbcs x<canonical4>, x<canonical4>, xzr
    sbcs x<canonical5>, x<canonical5>, xzr
    sbcs x<canonical6>, x<canonical6>, xzr
    sbc x<canonical7>, x<canonical7>, xzr
    sub x<canonical7>, x<canonical7>, x<top_correction>
    stp x<canonical0>, x<canonical1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<canonical2>, x<canonical3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<canonical4>, x<canonical5>, [x0, #32] // @slothy:writes=[field_buffers]
    stp x<canonical6>, x<canonical7>, [x0, #48] // @slothy:writes=[field_buffers]
    umov x<canonical0>, v16.d[1]
    umov x<canonical1>, v17.d[1]
    umov x<canonical2>, v18.d[1]
    umov x<canonical3>, v19.d[1]
    umov x<canonical4>, v20.d[1]
    umov x<canonical5>, v21.d[1]
    umov x<canonical6>, v22.d[1]
    umov x<canonical7>, v23.d[1]
    mov x<modulus_top_plus_one>, #0x1b0000000000000

    // If S >= 121597189939003392*2^448, subtract 121597189939003392*2^448. Otherwise restore X = S-1.
    cmp x<canonical7>, x<modulus_top_plus_one>
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    sbcs x<canonical0>, x<canonical0>, xzr
    sbcs x<canonical1>, x<canonical1>, xzr
    sbcs x<canonical2>, x<canonical2>, xzr
    sbcs x<canonical3>, x<canonical3>, xzr
    sbcs x<canonical4>, x<canonical4>, xzr
    sbcs x<canonical5>, x<canonical5>, xzr
    sbcs x<canonical6>, x<canonical6>, xzr
    sbc x<canonical7>, x<canonical7>, xzr
    sub x<canonical7>, x<canonical7>, x<top_correction>
    stp x<canonical0>, x<canonical1>, [x0, #64] // @slothy:writes=[field_buffers]
    stp x<canonical2>, x<canonical3>, [x0, #80] // @slothy:writes=[field_buffers]
    stp x<canonical4>, x<canonical5>, [x0, #96] // @slothy:writes=[field_buffers]
    stp x<canonical6>, x<canonical7>, [x0, #112] // @slothy:writes=[field_buffers]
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
.size fe27t2p500m1_xp2a1_montmul_ulazy2p_ucano, .-fe27t2p500m1_xp2a1_montmul_ulazy2p_ucano
.section .note.GNU-stack,"",%progbits
