// @id: gf_fp2_27t2p500m1_xp2a1_montmul_ulazy2p_ucano__14
// @tags: fp2, montgomery, ulazy2p-ucano, wrapping-pairs, fmov-pack
// @parent: gf_fp2_27t2p500m1_xp2a1_montmul_ulazy2p_ucano__10
// @note: Multiply nine pairs of uncarried digits using low, high and sum products and reconstruct each bounded cross term modulo 2^64.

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
    ldp x<native_left0>, x<native_left1>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<native_left2>, x<native_left3>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<native_left4>, x<native_left5>, [x1, #96] // @slothy:reads=[field_buffers]
    ldp x<native_left6>, x<native_left7>, [x1, #112] // @slothy:reads=[field_buffers]
    ldp x<native_right0>, x<native_right1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<native_right2>, x<native_right3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<native_right4>, x<native_right5>, [x2, #32] // @slothy:reads=[field_buffers]
    ldp x<native_right6>, x<native_right7>, [x2, #48] // @slothy:reads=[field_buffers]
    ldp x<native_right_imag0>, x<native_right_imag1>, [x2, #64] // @slothy:reads=[field_buffers]
    ldp x<native_right_imag2>, x<native_right_imag3>, [x2, #80] // @slothy:reads=[field_buffers]
    ldp x<native_right_imag4>, x<native_right_imag5>, [x2, #96] // @slothy:reads=[field_buffers]
    ldp x<native_right_imag6>, x<native_right_imag7>, [x2, #112] // @slothy:reads=[field_buffers]
    mov x<lift_top>, #0x360000000000000
    subs x<native_right0>, x<native_right0>, #2
    sbcs x<native_right1>, x<native_right1>, xzr
    sbcs x<native_right2>, x<native_right2>, xzr
    sbcs x<native_right3>, x<native_right3>, xzr
    sbcs x<native_right4>, x<native_right4>, xzr
    sbcs x<native_right5>, x<native_right5>, xzr
    sbcs x<native_right6>, x<native_right6>, xzr
    sbc x<native_right7>, x<native_right7>, xzr
    add x<native_right7>, x<native_right7>, x<lift_top>
    subs x<native_right0>, x<native_right0>, x<native_right_imag0>
    sbcs x<native_right1>, x<native_right1>, x<native_right_imag1>
    sbcs x<native_right2>, x<native_right2>, x<native_right_imag2>
    sbcs x<native_right3>, x<native_right3>, x<native_right_imag3>
    sbcs x<native_right4>, x<native_right4>, x<native_right_imag4>
    sbcs x<native_right5>, x<native_right5>, x<native_right_imag5>
    sbcs x<native_right6>, x<native_right6>, x<native_right_imag6>
    sbc x<native_right7>, x<native_right7>, x<native_right_imag7>
    movi v<mask>.16b, #255
    ushr v<mask>.4s, v<mask>.4s, #3
    movi v<zero>.16b, #0
    shl v<double_mask>.4s, v<mask>.4s, #1
    orr v<top_bias>.16b, v<double_mask>.16b, v<double_mask>.16b
    mov x<top_digit>, #0x287e
    ins v<top_bias>.s[1], w<top_digit>
    movi v<first_one>.4s, #1
    ext v<first_one>.16b, v<first_one>.16b, v<zero>.16b, #12
    ldp q<bank_slot16>, q<bank_slot17>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp q<bank_slot18>, q<bank_slot19>, [x1, #32] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<bank_slot16>.16b, v<bank_slot16>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #2
    zip1 v<pairs>.2d, v<bank_slot16>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #29
    trn1 v<packed>.4s, v<pairs>.4s, v<odd>.4s
    and v<bank_slot24>.16b, v<packed>.16b, v<mask>.16b
    ext v<aligned>.16b, v<bank_slot16>.16b, v<bank_slot17>.16b, #14
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #6
    ushr v<lower>.2d, v<aligned>.2d, #4
    zip1 v<pairs>.2d, v<lower>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #29
    trn1 v<packed>.4s, v<pairs>.4s, v<odd>.4s
    and v<bank_slot26>.16b, v<packed>.16b, v<mask>.16b
    ext v<aligned>.16b, v<bank_slot17>.16b, v<bank_slot18>.16b, #13
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #2
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #29
    trn1 v<packed>.4s, v<pairs>.4s, v<odd>.4s
    and v<bank_slot28>.16b, v<packed>.16b, v<mask>.16b
    ext v<aligned>.16b, v<bank_slot18>.16b, v<bank_slot19>.16b, #11
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #6
    ushr v<lower>.2d, v<aligned>.2d, #4
    zip1 v<pairs>.2d, v<lower>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #29
    trn1 v<packed>.4s, v<pairs>.4s, v<odd>.4s
    and v<bank_slot30>.16b, v<packed>.16b, v<mask>.16b
    ext v<aligned>.16b, v<bank_slot19>.16b, v<zero>.16b, #10
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #2
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #29
    trn1 v<packed>.4s, v<pairs>.4s, v<odd>.4s
    and v<bank_slot20>.16b, v<packed>.16b, v<mask>.16b
    ldp q<bank_slot16>, q<bank_slot17>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp q<bank_slot18>, q<bank_slot19>, [x1, #96] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<bank_slot16>.16b, v<bank_slot16>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #2
    zip1 v<pairs>.2d, v<bank_slot16>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #29
    trn1 v<packed>.4s, v<pairs>.4s, v<odd>.4s
    and v<bank_slot25>.16b, v<packed>.16b, v<mask>.16b
    ext v<aligned>.16b, v<bank_slot16>.16b, v<bank_slot17>.16b, #14
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #6
    ushr v<lower>.2d, v<aligned>.2d, #4
    zip1 v<pairs>.2d, v<lower>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #29
    trn1 v<packed>.4s, v<pairs>.4s, v<odd>.4s
    and v<bank_slot27>.16b, v<packed>.16b, v<mask>.16b
    ext v<aligned>.16b, v<bank_slot17>.16b, v<bank_slot18>.16b, #13
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #2
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #29
    trn1 v<packed>.4s, v<pairs>.4s, v<odd>.4s
    and v<bank_slot29>.16b, v<packed>.16b, v<mask>.16b
    ext v<aligned>.16b, v<bank_slot18>.16b, v<bank_slot19>.16b, #11
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #6
    ushr v<lower>.2d, v<aligned>.2d, #4
    zip1 v<pairs>.2d, v<lower>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #29
    trn1 v<packed>.4s, v<pairs>.4s, v<odd>.4s
    and v<bank_slot31>.16b, v<packed>.16b, v<mask>.16b
    ext v<aligned>.16b, v<bank_slot19>.16b, v<zero>.16b, #10
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #2
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #29
    trn1 v<packed>.4s, v<pairs>.4s, v<odd>.4s
    and v<bank_slot21>.16b, v<packed>.16b, v<mask>.16b
    sub v<minus>.4s, v<bank_slot24>.4s, v<bank_slot25>.4s
    add v<minus>.4s, v<minus>.4s, v<double_mask>.4s
    add v<plus>.4s, v<bank_slot24>.4s, v<bank_slot25>.4s
    sub v<minus>.4s, v<minus>.4s, v<first_one>.4s
    zip1 v<paired_left0>.4s, v<minus>.4s, v<plus>.4s
    zip2 v<paired_left1>.4s, v<minus>.4s, v<plus>.4s
    sub v<minus>.4s, v<bank_slot26>.4s, v<bank_slot27>.4s
    add v<minus>.4s, v<minus>.4s, v<double_mask>.4s
    add v<plus>.4s, v<bank_slot26>.4s, v<bank_slot27>.4s
    zip1 v<paired_left2>.4s, v<minus>.4s, v<plus>.4s
    zip2 v<paired_left3>.4s, v<minus>.4s, v<plus>.4s
    sub v<minus>.4s, v<bank_slot28>.4s, v<bank_slot29>.4s
    add v<minus>.4s, v<minus>.4s, v<double_mask>.4s
    add v<plus>.4s, v<bank_slot28>.4s, v<bank_slot29>.4s
    zip1 v<paired_left4>.4s, v<minus>.4s, v<plus>.4s
    zip2 v<paired_left5>.4s, v<minus>.4s, v<plus>.4s
    sub v<minus>.4s, v<bank_slot30>.4s, v<bank_slot31>.4s
    add v<minus>.4s, v<minus>.4s, v<double_mask>.4s
    add v<plus>.4s, v<bank_slot30>.4s, v<bank_slot31>.4s
    zip1 v<paired_left6>.4s, v<minus>.4s, v<plus>.4s
    zip2 v<paired_left7>.4s, v<minus>.4s, v<plus>.4s
    sub v<minus>.4s, v<bank_slot20>.4s, v<bank_slot21>.4s
    add v<minus>.4s, v<minus>.4s, v<top_bias>.4s
    add v<plus>.4s, v<bank_slot20>.4s, v<bank_slot21>.4s
    zip1 v<paired_left8>.4s, v<minus>.4s, v<plus>.4s
    ldp q<bank_slot16>, q<bank_slot17>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp q<bank_slot18>, q<bank_slot19>, [x2, #32] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<bank_slot16>.16b, v<bank_slot16>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #2
    zip1 v<pairs>.2d, v<bank_slot16>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #29
    trn1 v<packed>.4s, v<pairs>.4s, v<odd>.4s
    and v<bank_slot24>.16b, v<packed>.16b, v<mask>.16b
    ext v<aligned>.16b, v<bank_slot16>.16b, v<bank_slot17>.16b, #14
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #6
    ushr v<lower>.2d, v<aligned>.2d, #4
    zip1 v<pairs>.2d, v<lower>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #29
    trn1 v<packed>.4s, v<pairs>.4s, v<odd>.4s
    and v<bank_slot26>.16b, v<packed>.16b, v<mask>.16b
    ext v<aligned>.16b, v<bank_slot17>.16b, v<bank_slot18>.16b, #13
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #2
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #29
    trn1 v<packed>.4s, v<pairs>.4s, v<odd>.4s
    and v<bank_slot28>.16b, v<packed>.16b, v<mask>.16b
    ext v<aligned>.16b, v<bank_slot18>.16b, v<bank_slot19>.16b, #11
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #6
    ushr v<lower>.2d, v<aligned>.2d, #4
    zip1 v<pairs>.2d, v<lower>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #29
    trn1 v<packed>.4s, v<pairs>.4s, v<odd>.4s
    and v<bank_slot30>.16b, v<packed>.16b, v<mask>.16b
    ext v<aligned>.16b, v<bank_slot19>.16b, v<zero>.16b, #10
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #2
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #29
    trn1 v<packed>.4s, v<pairs>.4s, v<odd>.4s
    and v<bank_slot20>.16b, v<packed>.16b, v<mask>.16b
    ldp q<bank_slot16>, q<bank_slot17>, [x2, #64] // @slothy:reads=[field_buffers]
    ldp q<bank_slot18>, q<bank_slot19>, [x2, #96] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<bank_slot16>.16b, v<bank_slot16>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #2
    zip1 v<pairs>.2d, v<bank_slot16>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #29
    trn1 v<packed>.4s, v<pairs>.4s, v<odd>.4s
    and v<bank_slot25>.16b, v<packed>.16b, v<mask>.16b
    ext v<aligned>.16b, v<bank_slot16>.16b, v<bank_slot17>.16b, #14
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #6
    ushr v<lower>.2d, v<aligned>.2d, #4
    zip1 v<pairs>.2d, v<lower>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #29
    trn1 v<packed>.4s, v<pairs>.4s, v<odd>.4s
    and v<bank_slot27>.16b, v<packed>.16b, v<mask>.16b
    ext v<aligned>.16b, v<bank_slot17>.16b, v<bank_slot18>.16b, #13
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #2
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #29
    trn1 v<packed>.4s, v<pairs>.4s, v<odd>.4s
    and v<bank_slot29>.16b, v<packed>.16b, v<mask>.16b
    ext v<aligned>.16b, v<bank_slot18>.16b, v<bank_slot19>.16b, #11
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #6
    ushr v<lower>.2d, v<aligned>.2d, #4
    zip1 v<pairs>.2d, v<lower>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #29
    trn1 v<packed>.4s, v<pairs>.4s, v<odd>.4s
    and v<bank_slot31>.16b, v<packed>.16b, v<mask>.16b
    ext v<aligned>.16b, v<bank_slot19>.16b, v<zero>.16b, #10
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #2
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #29
    trn1 v<packed>.4s, v<pairs>.4s, v<odd>.4s
    and v<bank_slot21>.16b, v<packed>.16b, v<mask>.16b
    zip1 v<lower_pair>.4s, v<bank_slot24>.4s, v<bank_slot25>.4s
    zip2 v<bank_slot25>.4s, v<bank_slot24>.4s, v<bank_slot25>.4s
    orr v<bank_slot24>.16b, v<lower_pair>.16b, v<lower_pair>.16b
    zip1 v<lower_pair>.4s, v<bank_slot26>.4s, v<bank_slot27>.4s
    zip2 v<bank_slot27>.4s, v<bank_slot26>.4s, v<bank_slot27>.4s
    orr v<bank_slot26>.16b, v<lower_pair>.16b, v<lower_pair>.16b
    zip1 v<lower_pair>.4s, v<bank_slot28>.4s, v<bank_slot29>.4s
    zip2 v<bank_slot29>.4s, v<bank_slot28>.4s, v<bank_slot29>.4s
    orr v<bank_slot28>.16b, v<lower_pair>.16b, v<lower_pair>.16b
    zip1 v<lower_pair>.4s, v<bank_slot30>.4s, v<bank_slot31>.4s
    zip2 v<bank_slot31>.4s, v<bank_slot30>.4s, v<bank_slot31>.4s
    orr v<bank_slot30>.16b, v<lower_pair>.16b, v<lower_pair>.16b
    zip1 v<paired_right_top>.4s, v<bank_slot20>.4s, v<bank_slot21>.4s
    mul x<column0>, x<native_left0>, x<native_right0>
    umulh x<column1>, x<native_left0>, x<native_right0>
    mov x<native0>, x<column0>
    and x<shared_chunk>, x<native0>, #0x3ffffffffffffff
    umull v<even>.2d, v<paired_left0>.2s, v<bank_slot24>.2s
    umull2 v<pair_high0>.2d, v<paired_left0>.4s, v<bank_slot24>.4s
    add v<diagonal_sum>.2d, v<even>.2d, v<pair_high0>.2d
    dup v<shared_bits>.2d, x<shared_chunk>
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    zip1 v<even_parts>.2d, v<paired_left0>.2d, v<bank_slot24>.2d
    zip2 v<odd_parts>.2d, v<paired_left0>.2d, v<bank_slot24>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umull v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    sub v<odd>.2d, v<odd>.2d, v<diagonal_sum>.2d
    usra v<odd>.2d, v<even>.2d, #29
    uzp1 v<bank_slot16>.4s, v<even>.4s, v<odd>.4s
    and v<bank_slot16>.16b, v<bank_slot16>.16b, v<mask>.16b
    mul x<lo_product>, x<native_left0>, x<native_right1>
    umulh x<hi_product>, x<native_left0>, x<native_right1>
    adds x<column1>, x<column1>, x<lo_product>
    adc x<column2>, xzr, x<hi_product>
    mul x<lo_product>, x<native_left1>, x<native_right0>
    umulh x<hi_product>, x<native_left1>, x<native_right0>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, xzr, xzr
    mov x<native1>, x<column1>
    extr x<shared_chunk>, x<native1>, x<native0>, #58
    and x<shared_chunk>, x<shared_chunk>, #0x3ffffffffffffff
    umull v<even>.2d, v<paired_left0>.2s, v<bank_slot25>.2s
    umull2 v<pair_high1>.2d, v<paired_left0>.4s, v<bank_slot25>.4s
    umlal v<even>.2d, v<paired_left1>.2s, v<bank_slot24>.2s
    umlal2 v<pair_high1>.2d, v<paired_left1>.4s, v<bank_slot24>.4s
    add v<diagonal_sum>.2d, v<even>.2d, v<pair_high1>.2d
    add v<even>.2d, v<even>.2d, v<pair_high0>.2d
    dup v<shared_bits>.2d, x<shared_chunk>
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    usra v<even>.2d, v<odd>.2d, #29
    zip1 v<even_parts>.2d, v<paired_left0>.2d, v<bank_slot25>.2d
    zip2 v<odd_parts>.2d, v<paired_left0>.2d, v<bank_slot25>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umull v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left1>.2d, v<bank_slot24>.2d
    zip2 v<odd_parts>.2d, v<paired_left1>.2d, v<bank_slot24>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    sub v<odd>.2d, v<odd>.2d, v<diagonal_sum>.2d
    usra v<odd>.2d, v<even>.2d, #29
    uzp1 v<bank_slot17>.4s, v<even>.4s, v<odd>.4s
    and v<bank_slot17>.16b, v<bank_slot17>.16b, v<mask>.16b
    mul x<lo_product>, x<native_left0>, x<native_right2>
    umulh x<hi_product>, x<native_left0>, x<native_right2>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, xzr, xzr
    mul x<lo_product>, x<native_left1>, x<native_right1>
    umulh x<hi_product>, x<native_left1>, x<native_right1>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<native_left2>, x<native_right0>
    umulh x<hi_product>, x<native_left2>, x<native_right0>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mov x<native0>, x<column2>
    extr x<shared_chunk>, x<native0>, x<native1>, #52
    and x<shared_chunk>, x<shared_chunk>, #0x3ffffffffffffff
    umull v<even>.2d, v<paired_left0>.2s, v<bank_slot26>.2s
    umull2 v<pair_high0>.2d, v<paired_left0>.4s, v<bank_slot26>.4s
    umlal v<even>.2d, v<paired_left1>.2s, v<bank_slot25>.2s
    umlal2 v<pair_high0>.2d, v<paired_left1>.4s, v<bank_slot25>.4s
    umlal v<even>.2d, v<paired_left2>.2s, v<bank_slot24>.2s
    umlal2 v<pair_high0>.2d, v<paired_left2>.4s, v<bank_slot24>.4s
    add v<diagonal_sum>.2d, v<even>.2d, v<pair_high0>.2d
    add v<even>.2d, v<even>.2d, v<pair_high1>.2d
    dup v<shared_bits>.2d, x<shared_chunk>
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    usra v<even>.2d, v<odd>.2d, #29
    zip1 v<even_parts>.2d, v<paired_left0>.2d, v<bank_slot26>.2d
    zip2 v<odd_parts>.2d, v<paired_left0>.2d, v<bank_slot26>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umull v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left1>.2d, v<bank_slot25>.2d
    zip2 v<odd_parts>.2d, v<paired_left1>.2d, v<bank_slot25>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left2>.2d, v<bank_slot24>.2d
    zip2 v<odd_parts>.2d, v<paired_left2>.2d, v<bank_slot24>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    sub v<odd>.2d, v<odd>.2d, v<diagonal_sum>.2d
    usra v<odd>.2d, v<even>.2d, #29
    uzp1 v<bank_slot18>.4s, v<even>.4s, v<odd>.4s
    and v<bank_slot18>.16b, v<bank_slot18>.16b, v<mask>.16b
    mul x<lo_product>, x<native_left0>, x<native_right3>
    umulh x<hi_product>, x<native_left0>, x<native_right3>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, xzr, xzr
    mul x<lo_product>, x<native_left1>, x<native_right2>
    umulh x<hi_product>, x<native_left1>, x<native_right2>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<native_left2>, x<native_right1>
    umulh x<hi_product>, x<native_left2>, x<native_right1>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<native_left3>, x<native_right0>
    umulh x<hi_product>, x<native_left3>, x<native_right0>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mov x<native1>, x<column0>
    extr x<shared_chunk>, x<native1>, x<native0>, #46
    and x<shared_chunk>, x<shared_chunk>, #0x3ffffffffffffff
    umull v<even>.2d, v<paired_left0>.2s, v<bank_slot27>.2s
    umull2 v<pair_high1>.2d, v<paired_left0>.4s, v<bank_slot27>.4s
    umlal v<even>.2d, v<paired_left1>.2s, v<bank_slot26>.2s
    umlal2 v<pair_high1>.2d, v<paired_left1>.4s, v<bank_slot26>.4s
    umlal v<even>.2d, v<paired_left2>.2s, v<bank_slot25>.2s
    umlal2 v<pair_high1>.2d, v<paired_left2>.4s, v<bank_slot25>.4s
    umlal v<even>.2d, v<paired_left3>.2s, v<bank_slot24>.2s
    umlal2 v<pair_high1>.2d, v<paired_left3>.4s, v<bank_slot24>.4s
    add v<diagonal_sum>.2d, v<even>.2d, v<pair_high1>.2d
    add v<even>.2d, v<even>.2d, v<pair_high0>.2d
    dup v<shared_bits>.2d, x<shared_chunk>
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    usra v<even>.2d, v<odd>.2d, #29
    zip1 v<even_parts>.2d, v<paired_left0>.2d, v<bank_slot27>.2d
    zip2 v<odd_parts>.2d, v<paired_left0>.2d, v<bank_slot27>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umull v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left1>.2d, v<bank_slot26>.2d
    zip2 v<odd_parts>.2d, v<paired_left1>.2d, v<bank_slot26>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left2>.2d, v<bank_slot25>.2d
    zip2 v<odd_parts>.2d, v<paired_left2>.2d, v<bank_slot25>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left3>.2d, v<bank_slot24>.2d
    zip2 v<odd_parts>.2d, v<paired_left3>.2d, v<bank_slot24>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    sub v<odd>.2d, v<odd>.2d, v<diagonal_sum>.2d
    usra v<odd>.2d, v<even>.2d, #29
    uzp1 v<bank_slot19>.4s, v<even>.4s, v<odd>.4s
    and v<bank_slot19>.16b, v<bank_slot19>.16b, v<mask>.16b
    mul x<lo_product>, x<native_left0>, x<native_right4>
    umulh x<hi_product>, x<native_left0>, x<native_right4>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, xzr, xzr
    mul x<lo_product>, x<native_left1>, x<native_right3>
    umulh x<hi_product>, x<native_left1>, x<native_right3>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<native_left2>, x<native_right2>
    umulh x<hi_product>, x<native_left2>, x<native_right2>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<native_left3>, x<native_right1>
    umulh x<hi_product>, x<native_left3>, x<native_right1>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<native_left4>, x<native_right0>
    umulh x<hi_product>, x<native_left4>, x<native_right0>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mov x<native0>, x<column1>
    extr x<shared_chunk>, x<native0>, x<native1>, #40
    and x<shared_chunk>, x<shared_chunk>, #0x3ffffffffffffff
    umull v<even>.2d, v<paired_left0>.2s, v<bank_slot28>.2s
    umull2 v<pair_high0>.2d, v<paired_left0>.4s, v<bank_slot28>.4s
    umlal v<even>.2d, v<paired_left1>.2s, v<bank_slot27>.2s
    umlal2 v<pair_high0>.2d, v<paired_left1>.4s, v<bank_slot27>.4s
    umlal v<even>.2d, v<paired_left2>.2s, v<bank_slot26>.2s
    umlal2 v<pair_high0>.2d, v<paired_left2>.4s, v<bank_slot26>.4s
    umlal v<even>.2d, v<paired_left3>.2s, v<bank_slot25>.2s
    umlal2 v<pair_high0>.2d, v<paired_left3>.4s, v<bank_slot25>.4s
    umlal v<even>.2d, v<paired_left4>.2s, v<bank_slot24>.2s
    umlal2 v<pair_high0>.2d, v<paired_left4>.4s, v<bank_slot24>.4s
    add v<diagonal_sum>.2d, v<even>.2d, v<pair_high0>.2d
    add v<even>.2d, v<even>.2d, v<pair_high1>.2d
    dup v<shared_bits>.2d, x<shared_chunk>
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    usra v<even>.2d, v<odd>.2d, #29
    zip1 v<even_parts>.2d, v<paired_left0>.2d, v<bank_slot28>.2d
    zip2 v<odd_parts>.2d, v<paired_left0>.2d, v<bank_slot28>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umull v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left1>.2d, v<bank_slot27>.2d
    zip2 v<odd_parts>.2d, v<paired_left1>.2d, v<bank_slot27>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left2>.2d, v<bank_slot26>.2d
    zip2 v<odd_parts>.2d, v<paired_left2>.2d, v<bank_slot26>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left3>.2d, v<bank_slot25>.2d
    zip2 v<odd_parts>.2d, v<paired_left3>.2d, v<bank_slot25>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left4>.2d, v<bank_slot24>.2d
    zip2 v<odd_parts>.2d, v<paired_left4>.2d, v<bank_slot24>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    sub v<odd>.2d, v<odd>.2d, v<diagonal_sum>.2d
    usra v<odd>.2d, v<even>.2d, #29
    uzp1 v<bank_slot20>.4s, v<even>.4s, v<odd>.4s
    and v<bank_slot20>.16b, v<bank_slot20>.16b, v<mask>.16b
    mul x<lo_product>, x<native_left0>, x<native_right5>
    umulh x<hi_product>, x<native_left0>, x<native_right5>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, xzr, xzr
    mul x<lo_product>, x<native_left1>, x<native_right4>
    umulh x<hi_product>, x<native_left1>, x<native_right4>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<native_left2>, x<native_right3>
    umulh x<hi_product>, x<native_left2>, x<native_right3>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<native_left3>, x<native_right2>
    umulh x<hi_product>, x<native_left3>, x<native_right2>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<native_left4>, x<native_right1>
    umulh x<hi_product>, x<native_left4>, x<native_right1>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<native_left5>, x<native_right0>
    umulh x<hi_product>, x<native_left5>, x<native_right0>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mov x<native1>, x<column2>
    extr x<shared_chunk>, x<native1>, x<native0>, #34
    and x<shared_chunk>, x<shared_chunk>, #0x3ffffffffffffff
    umull v<even>.2d, v<paired_left0>.2s, v<bank_slot29>.2s
    umull2 v<pair_high1>.2d, v<paired_left0>.4s, v<bank_slot29>.4s
    umlal v<even>.2d, v<paired_left1>.2s, v<bank_slot28>.2s
    umlal2 v<pair_high1>.2d, v<paired_left1>.4s, v<bank_slot28>.4s
    umlal v<even>.2d, v<paired_left2>.2s, v<bank_slot27>.2s
    umlal2 v<pair_high1>.2d, v<paired_left2>.4s, v<bank_slot27>.4s
    umlal v<even>.2d, v<paired_left3>.2s, v<bank_slot26>.2s
    umlal2 v<pair_high1>.2d, v<paired_left3>.4s, v<bank_slot26>.4s
    umlal v<even>.2d, v<paired_left4>.2s, v<bank_slot25>.2s
    umlal2 v<pair_high1>.2d, v<paired_left4>.4s, v<bank_slot25>.4s
    umlal v<even>.2d, v<paired_left5>.2s, v<bank_slot24>.2s
    umlal2 v<pair_high1>.2d, v<paired_left5>.4s, v<bank_slot24>.4s
    add v<diagonal_sum>.2d, v<even>.2d, v<pair_high1>.2d
    add v<even>.2d, v<even>.2d, v<pair_high0>.2d
    dup v<shared_bits>.2d, x<shared_chunk>
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    usra v<even>.2d, v<odd>.2d, #29
    zip1 v<even_parts>.2d, v<paired_left0>.2d, v<bank_slot29>.2d
    zip2 v<odd_parts>.2d, v<paired_left0>.2d, v<bank_slot29>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umull v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left1>.2d, v<bank_slot28>.2d
    zip2 v<odd_parts>.2d, v<paired_left1>.2d, v<bank_slot28>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left2>.2d, v<bank_slot27>.2d
    zip2 v<odd_parts>.2d, v<paired_left2>.2d, v<bank_slot27>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left3>.2d, v<bank_slot26>.2d
    zip2 v<odd_parts>.2d, v<paired_left3>.2d, v<bank_slot26>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left4>.2d, v<bank_slot25>.2d
    zip2 v<odd_parts>.2d, v<paired_left4>.2d, v<bank_slot25>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left5>.2d, v<bank_slot24>.2d
    zip2 v<odd_parts>.2d, v<paired_left5>.2d, v<bank_slot24>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    sub v<odd>.2d, v<odd>.2d, v<diagonal_sum>.2d
    usra v<odd>.2d, v<even>.2d, #29
    uzp1 v<bank_slot21>.4s, v<even>.4s, v<odd>.4s
    and v<bank_slot21>.16b, v<bank_slot21>.16b, v<mask>.16b
    mul x<lo_product>, x<native_left0>, x<native_right6>
    umulh x<hi_product>, x<native_left0>, x<native_right6>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, xzr, xzr
    mul x<lo_product>, x<native_left1>, x<native_right5>
    umulh x<hi_product>, x<native_left1>, x<native_right5>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<native_left2>, x<native_right4>
    umulh x<hi_product>, x<native_left2>, x<native_right4>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<native_left3>, x<native_right3>
    umulh x<hi_product>, x<native_left3>, x<native_right3>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<native_left4>, x<native_right2>
    umulh x<hi_product>, x<native_left4>, x<native_right2>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<native_left5>, x<native_right1>
    umulh x<hi_product>, x<native_left5>, x<native_right1>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<native_left6>, x<native_right0>
    umulh x<hi_product>, x<native_left6>, x<native_right0>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mov x<native0>, x<column0>
    extr x<shared_chunk>, x<native0>, x<native1>, #28
    and x<shared_chunk>, x<shared_chunk>, #0x3ffffffffffffff
    umull v<even>.2d, v<paired_left0>.2s, v<bank_slot30>.2s
    umull2 v<pair_high0>.2d, v<paired_left0>.4s, v<bank_slot30>.4s
    umlal v<even>.2d, v<paired_left1>.2s, v<bank_slot29>.2s
    umlal2 v<pair_high0>.2d, v<paired_left1>.4s, v<bank_slot29>.4s
    umlal v<even>.2d, v<paired_left2>.2s, v<bank_slot28>.2s
    umlal2 v<pair_high0>.2d, v<paired_left2>.4s, v<bank_slot28>.4s
    umlal v<even>.2d, v<paired_left3>.2s, v<bank_slot27>.2s
    umlal2 v<pair_high0>.2d, v<paired_left3>.4s, v<bank_slot27>.4s
    umlal v<even>.2d, v<paired_left4>.2s, v<bank_slot26>.2s
    umlal2 v<pair_high0>.2d, v<paired_left4>.4s, v<bank_slot26>.4s
    umlal v<even>.2d, v<paired_left5>.2s, v<bank_slot25>.2s
    umlal2 v<pair_high0>.2d, v<paired_left5>.4s, v<bank_slot25>.4s
    umlal v<even>.2d, v<paired_left6>.2s, v<bank_slot24>.2s
    umlal2 v<pair_high0>.2d, v<paired_left6>.4s, v<bank_slot24>.4s
    add v<diagonal_sum>.2d, v<even>.2d, v<pair_high0>.2d
    add v<even>.2d, v<even>.2d, v<pair_high1>.2d
    dup v<shared_bits>.2d, x<shared_chunk>
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    usra v<even>.2d, v<odd>.2d, #29
    zip1 v<even_parts>.2d, v<paired_left0>.2d, v<bank_slot30>.2d
    zip2 v<odd_parts>.2d, v<paired_left0>.2d, v<bank_slot30>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umull v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left1>.2d, v<bank_slot29>.2d
    zip2 v<odd_parts>.2d, v<paired_left1>.2d, v<bank_slot29>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left2>.2d, v<bank_slot28>.2d
    zip2 v<odd_parts>.2d, v<paired_left2>.2d, v<bank_slot28>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left3>.2d, v<bank_slot27>.2d
    zip2 v<odd_parts>.2d, v<paired_left3>.2d, v<bank_slot27>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left4>.2d, v<bank_slot26>.2d
    zip2 v<odd_parts>.2d, v<paired_left4>.2d, v<bank_slot26>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left5>.2d, v<bank_slot25>.2d
    zip2 v<odd_parts>.2d, v<paired_left5>.2d, v<bank_slot25>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left6>.2d, v<bank_slot24>.2d
    zip2 v<odd_parts>.2d, v<paired_left6>.2d, v<bank_slot24>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    sub v<odd>.2d, v<odd>.2d, v<diagonal_sum>.2d
    usra v<odd>.2d, v<even>.2d, #29
    uzp1 v<bank_slot22>.4s, v<even>.4s, v<odd>.4s
    and v<bank_slot22>.16b, v<bank_slot22>.16b, v<mask>.16b
    mul x<lo_product>, x<native_left0>, x<native_right7>
    umulh x<hi_product>, x<native_left0>, x<native_right7>
    adds x<column1>, x<column1>, x<lo_product>
    adc x<column2>, x<column2>, x<hi_product>
    mul x<lo_product>, x<native_left7>, x<native_right0>
    umulh x<hi_product>, x<native_left7>, x<native_right0>
    adds x<column1>, x<column1>, x<lo_product>
    adc x<column2>, x<column2>, x<hi_product>
    mul x<lo_product>, x<native_left1>, x<native_right6>
    umulh x<hi_product>, x<native_left1>, x<native_right6>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, xzr, xzr
    mul x<lo_product>, x<native_left2>, x<native_right5>
    umulh x<hi_product>, x<native_left2>, x<native_right5>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<native_left3>, x<native_right4>
    umulh x<hi_product>, x<native_left3>, x<native_right4>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<native_left4>, x<native_right3>
    umulh x<hi_product>, x<native_left4>, x<native_right3>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<native_left5>, x<native_right2>
    umulh x<hi_product>, x<native_left5>, x<native_right2>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<native_left6>, x<native_right1>
    umulh x<hi_product>, x<native_left6>, x<native_right1>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mov x<native1>, x<column1>
    extr x<shared_chunk>, x<native1>, x<native0>, #22
    and x<shared_chunk>, x<shared_chunk>, #0x3ffffffffffffff
    umull v<even>.2d, v<paired_left0>.2s, v<bank_slot31>.2s
    umull2 v<pair_high1>.2d, v<paired_left0>.4s, v<bank_slot31>.4s
    umlal v<even>.2d, v<paired_left1>.2s, v<bank_slot30>.2s
    umlal2 v<pair_high1>.2d, v<paired_left1>.4s, v<bank_slot30>.4s
    umlal v<even>.2d, v<paired_left2>.2s, v<bank_slot29>.2s
    umlal2 v<pair_high1>.2d, v<paired_left2>.4s, v<bank_slot29>.4s
    umlal v<even>.2d, v<paired_left3>.2s, v<bank_slot28>.2s
    umlal2 v<pair_high1>.2d, v<paired_left3>.4s, v<bank_slot28>.4s
    umlal v<even>.2d, v<paired_left4>.2s, v<bank_slot27>.2s
    umlal2 v<pair_high1>.2d, v<paired_left4>.4s, v<bank_slot27>.4s
    umlal v<even>.2d, v<paired_left5>.2s, v<bank_slot26>.2s
    umlal2 v<pair_high1>.2d, v<paired_left5>.4s, v<bank_slot26>.4s
    umlal v<even>.2d, v<paired_left6>.2s, v<bank_slot25>.2s
    umlal2 v<pair_high1>.2d, v<paired_left6>.4s, v<bank_slot25>.4s
    umlal v<even>.2d, v<paired_left7>.2s, v<bank_slot24>.2s
    umlal2 v<pair_high1>.2d, v<paired_left7>.4s, v<bank_slot24>.4s
    add v<diagonal_sum>.2d, v<even>.2d, v<pair_high1>.2d
    add v<even>.2d, v<even>.2d, v<pair_high0>.2d
    dup v<shared_bits>.2d, x<shared_chunk>
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    usra v<even>.2d, v<odd>.2d, #29
    zip1 v<even_parts>.2d, v<paired_left0>.2d, v<bank_slot31>.2d
    zip2 v<odd_parts>.2d, v<paired_left0>.2d, v<bank_slot31>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umull v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left1>.2d, v<bank_slot30>.2d
    zip2 v<odd_parts>.2d, v<paired_left1>.2d, v<bank_slot30>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left2>.2d, v<bank_slot29>.2d
    zip2 v<odd_parts>.2d, v<paired_left2>.2d, v<bank_slot29>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left3>.2d, v<bank_slot28>.2d
    zip2 v<odd_parts>.2d, v<paired_left3>.2d, v<bank_slot28>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left4>.2d, v<bank_slot27>.2d
    zip2 v<odd_parts>.2d, v<paired_left4>.2d, v<bank_slot27>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left5>.2d, v<bank_slot26>.2d
    zip2 v<odd_parts>.2d, v<paired_left5>.2d, v<bank_slot26>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left6>.2d, v<bank_slot25>.2d
    zip2 v<odd_parts>.2d, v<paired_left6>.2d, v<bank_slot25>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left7>.2d, v<bank_slot24>.2d
    zip2 v<odd_parts>.2d, v<paired_left7>.2d, v<bank_slot24>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    sub v<odd>.2d, v<odd>.2d, v<diagonal_sum>.2d
    usra v<odd>.2d, v<even>.2d, #29
    uzp1 v<bank_slot23>.4s, v<even>.4s, v<odd>.4s
    and v<bank_slot23>.16b, v<bank_slot23>.16b, v<mask>.16b
    adds x<column2>, x<column2>, #1
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<native_left1>, x<native_right7>
    umulh x<hi_product>, x<native_left1>, x<native_right7>
    adds x<column2>, x<column2>, x<lo_product>
    adc x<column0>, x<column0>, x<hi_product>
    mul x<lo_product>, x<native_left7>, x<native_right1>
    umulh x<hi_product>, x<native_left7>, x<native_right1>
    adds x<column2>, x<column2>, x<lo_product>
    adc x<column0>, x<column0>, x<hi_product>
    mul x<lo_product>, x<native_left2>, x<native_right6>
    umulh x<hi_product>, x<native_left2>, x<native_right6>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, xzr, xzr
    mul x<lo_product>, x<native_left3>, x<native_right5>
    umulh x<hi_product>, x<native_left3>, x<native_right5>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<native_left4>, x<native_right4>
    umulh x<hi_product>, x<native_left4>, x<native_right4>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<native_left5>, x<native_right3>
    umulh x<hi_product>, x<native_left5>, x<native_right3>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<native_left6>, x<native_right2>
    umulh x<hi_product>, x<native_left6>, x<native_right2>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mov x<native0>, x<column2>
    extr x<shared_chunk>, x<native0>, x<native1>, #16
    and x<shared_chunk>, x<shared_chunk>, #0x3ffffffffffffff
    umull v<even>.2d, v<paired_left0>.2s, v<paired_right_top>.2s
    umull2 v<pair_high0>.2d, v<paired_left0>.4s, v<paired_right_top>.4s
    umlal v<even>.2d, v<paired_left1>.2s, v<bank_slot31>.2s
    umlal2 v<pair_high0>.2d, v<paired_left1>.4s, v<bank_slot31>.4s
    umlal v<even>.2d, v<paired_left2>.2s, v<bank_slot30>.2s
    umlal2 v<pair_high0>.2d, v<paired_left2>.4s, v<bank_slot30>.4s
    umlal v<even>.2d, v<paired_left3>.2s, v<bank_slot29>.2s
    umlal2 v<pair_high0>.2d, v<paired_left3>.4s, v<bank_slot29>.4s
    umlal v<even>.2d, v<paired_left4>.2s, v<bank_slot28>.2s
    umlal2 v<pair_high0>.2d, v<paired_left4>.4s, v<bank_slot28>.4s
    umlal v<even>.2d, v<paired_left5>.2s, v<bank_slot27>.2s
    umlal2 v<pair_high0>.2d, v<paired_left5>.4s, v<bank_slot27>.4s
    umlal v<even>.2d, v<paired_left6>.2s, v<bank_slot26>.2s
    umlal2 v<pair_high0>.2d, v<paired_left6>.4s, v<bank_slot26>.4s
    umlal v<even>.2d, v<paired_left7>.2s, v<bank_slot25>.2s
    umlal2 v<pair_high0>.2d, v<paired_left7>.4s, v<bank_slot25>.4s
    umlal v<even>.2d, v<paired_left8>.2s, v<bank_slot24>.2s
    umlal2 v<pair_high0>.2d, v<paired_left8>.4s, v<bank_slot24>.4s
    add v<diagonal_sum>.2d, v<even>.2d, v<pair_high0>.2d
    add v<even>.2d, v<even>.2d, v<pair_high1>.2d
    dup v<shared_bits>.2d, x<shared_chunk>
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    usra v<even>.2d, v<odd>.2d, #29
    uzp1 v<bank_slot15>.4s, v<even>.4s, v<even>.4s
    and v<bank_slot15>.16b, v<bank_slot15>.16b, v<mask>.16b
    zip1 v<even_parts>.2d, v<paired_left0>.2d, v<paired_right_top>.2d
    zip2 v<odd_parts>.2d, v<paired_left0>.2d, v<paired_right_top>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umull v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left1>.2d, v<bank_slot31>.2d
    zip2 v<odd_parts>.2d, v<paired_left1>.2d, v<bank_slot31>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left2>.2d, v<bank_slot30>.2d
    zip2 v<odd_parts>.2d, v<paired_left2>.2d, v<bank_slot30>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left3>.2d, v<bank_slot29>.2d
    zip2 v<odd_parts>.2d, v<paired_left3>.2d, v<bank_slot29>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left4>.2d, v<bank_slot28>.2d
    zip2 v<odd_parts>.2d, v<paired_left4>.2d, v<bank_slot28>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left5>.2d, v<bank_slot27>.2d
    zip2 v<odd_parts>.2d, v<paired_left5>.2d, v<bank_slot27>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left6>.2d, v<bank_slot26>.2d
    zip2 v<odd_parts>.2d, v<paired_left6>.2d, v<bank_slot26>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left7>.2d, v<bank_slot25>.2d
    zip2 v<odd_parts>.2d, v<paired_left7>.2d, v<bank_slot25>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left8>.2d, v<bank_slot24>.2d
    zip2 v<odd_parts>.2d, v<paired_left8>.2d, v<bank_slot24>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    sub v<odd>.2d, v<odd>.2d, v<diagonal_sum>.2d
    usra v<odd>.2d, v<even>.2d, #29
    mov x<fold_scale>, #0xd80
    dup v<scale>.4s, w<fold_scale>
    umlal v<odd>.2d, v<bank_slot16>.2s, v<scale>.2s
    mul x<lo_product>, x<native_left2>, x<native_right7>
    umulh x<hi_product>, x<native_left2>, x<native_right7>
    adds x<column0>, x<column0>, x<lo_product>
    adc x<column1>, x<column1>, x<hi_product>
    mul x<lo_product>, x<native_left7>, x<native_right2>
    umulh x<hi_product>, x<native_left7>, x<native_right2>
    adds x<column0>, x<column0>, x<lo_product>
    adc x<column1>, x<column1>, x<hi_product>
    mul x<lo_product>, x<native_left3>, x<native_right6>
    umulh x<hi_product>, x<native_left3>, x<native_right6>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, xzr, xzr
    mul x<lo_product>, x<native_left4>, x<native_right5>
    umulh x<hi_product>, x<native_left4>, x<native_right5>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<native_left5>, x<native_right4>
    umulh x<hi_product>, x<native_left5>, x<native_right4>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<native_left6>, x<native_right3>
    umulh x<hi_product>, x<native_left6>, x<native_right3>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mov x<native1>, x<column0>
    extr x<shared_chunk>, x<native1>, x<native0>, #10
    and x<shared_chunk>, x<shared_chunk>, #0x3ffffffffffffff
    umull v<even>.2d, v<paired_left1>.2s, v<paired_right_top>.2s
    umull2 v<pair_high1>.2d, v<paired_left1>.4s, v<paired_right_top>.4s
    umlal v<even>.2d, v<paired_left2>.2s, v<bank_slot31>.2s
    umlal2 v<pair_high1>.2d, v<paired_left2>.4s, v<bank_slot31>.4s
    umlal v<even>.2d, v<paired_left3>.2s, v<bank_slot30>.2s
    umlal2 v<pair_high1>.2d, v<paired_left3>.4s, v<bank_slot30>.4s
    umlal v<even>.2d, v<paired_left4>.2s, v<bank_slot29>.2s
    umlal2 v<pair_high1>.2d, v<paired_left4>.4s, v<bank_slot29>.4s
    umlal v<even>.2d, v<paired_left5>.2s, v<bank_slot28>.2s
    umlal2 v<pair_high1>.2d, v<paired_left5>.4s, v<bank_slot28>.4s
    umlal v<even>.2d, v<paired_left6>.2s, v<bank_slot27>.2s
    umlal2 v<pair_high1>.2d, v<paired_left6>.4s, v<bank_slot27>.4s
    umlal v<even>.2d, v<paired_left7>.2s, v<bank_slot26>.2s
    umlal2 v<pair_high1>.2d, v<paired_left7>.4s, v<bank_slot26>.4s
    umlal v<even>.2d, v<paired_left8>.2s, v<bank_slot25>.2s
    umlal2 v<pair_high1>.2d, v<paired_left8>.4s, v<bank_slot25>.4s
    add v<diagonal_sum>.2d, v<even>.2d, v<pair_high1>.2d
    add v<even>.2d, v<even>.2d, v<pair_high0>.2d
    dup v<shared_bits>.2d, x<shared_chunk>
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    usra v<even>.2d, v<odd>.2d, #29
    umlal2 v<even>.2d, v<bank_slot16>.4s, v<scale>.4s
    uzp1 v<bank_slot24>.4s, v<odd>.4s, v<odd>.4s
    shl v<bank_slot24>.4s, v<bank_slot24>.4s, #13
    ushr v<bank_slot24>.4s, v<bank_slot24>.4s, #13
    ushr v<out_word>.2d, v<odd>.2d, #19
    sli v<out_word>.2d, v<even>.2d, #10
    zip1 v<even_parts>.2d, v<paired_left1>.2d, v<paired_right_top>.2d
    zip2 v<odd_parts>.2d, v<paired_left1>.2d, v<paired_right_top>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umull v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left2>.2d, v<bank_slot31>.2d
    zip2 v<odd_parts>.2d, v<paired_left2>.2d, v<bank_slot31>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left3>.2d, v<bank_slot30>.2d
    zip2 v<odd_parts>.2d, v<paired_left3>.2d, v<bank_slot30>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left4>.2d, v<bank_slot29>.2d
    zip2 v<odd_parts>.2d, v<paired_left4>.2d, v<bank_slot29>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left5>.2d, v<bank_slot28>.2d
    zip2 v<odd_parts>.2d, v<paired_left5>.2d, v<bank_slot28>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left6>.2d, v<bank_slot27>.2d
    zip2 v<odd_parts>.2d, v<paired_left6>.2d, v<bank_slot27>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left7>.2d, v<bank_slot26>.2d
    zip2 v<odd_parts>.2d, v<paired_left7>.2d, v<bank_slot26>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left8>.2d, v<bank_slot25>.2d
    zip2 v<odd_parts>.2d, v<paired_left8>.2d, v<bank_slot25>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    sub v<odd>.2d, v<odd>.2d, v<diagonal_sum>.2d
    usra v<odd>.2d, v<even>.2d, #29
    umlal v<odd>.2d, v<bank_slot17>.2s, v<scale>.2s
    sli v<out_word>.2d, v<odd>.2d, #39
    orr v<bank_slot16>.16b, v<out_word>.16b, v<out_word>.16b
    ushr v<out_word>.2d, v<odd>.2d, #25
    lsr x<shared_chunk>, x<native1>, #4
    and x<shared_chunk>, x<shared_chunk>, #0x3ffffffffffffff
    umull v<even>.2d, v<paired_left2>.2s, v<paired_right_top>.2s
    umull2 v<pair_high0>.2d, v<paired_left2>.4s, v<paired_right_top>.4s
    umlal v<even>.2d, v<paired_left3>.2s, v<bank_slot31>.2s
    umlal2 v<pair_high0>.2d, v<paired_left3>.4s, v<bank_slot31>.4s
    umlal v<even>.2d, v<paired_left4>.2s, v<bank_slot30>.2s
    umlal2 v<pair_high0>.2d, v<paired_left4>.4s, v<bank_slot30>.4s
    umlal v<even>.2d, v<paired_left5>.2s, v<bank_slot29>.2s
    umlal2 v<pair_high0>.2d, v<paired_left5>.4s, v<bank_slot29>.4s
    umlal v<even>.2d, v<paired_left6>.2s, v<bank_slot28>.2s
    umlal2 v<pair_high0>.2d, v<paired_left6>.4s, v<bank_slot28>.4s
    umlal v<even>.2d, v<paired_left7>.2s, v<bank_slot27>.2s
    umlal2 v<pair_high0>.2d, v<paired_left7>.4s, v<bank_slot27>.4s
    umlal v<even>.2d, v<paired_left8>.2s, v<bank_slot26>.2s
    umlal2 v<pair_high0>.2d, v<paired_left8>.4s, v<bank_slot26>.4s
    add v<diagonal_sum>.2d, v<even>.2d, v<pair_high0>.2d
    add v<even>.2d, v<even>.2d, v<pair_high1>.2d
    dup v<shared_bits>.2d, x<shared_chunk>
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    usra v<even>.2d, v<odd>.2d, #29
    umlal2 v<even>.2d, v<bank_slot17>.4s, v<scale>.4s
    sli v<out_word>.2d, v<even>.2d, #4
    zip1 v<even_parts>.2d, v<paired_left2>.2d, v<paired_right_top>.2d
    zip2 v<odd_parts>.2d, v<paired_left2>.2d, v<paired_right_top>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umull v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left3>.2d, v<bank_slot31>.2d
    zip2 v<odd_parts>.2d, v<paired_left3>.2d, v<bank_slot31>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left4>.2d, v<bank_slot30>.2d
    zip2 v<odd_parts>.2d, v<paired_left4>.2d, v<bank_slot30>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left5>.2d, v<bank_slot29>.2d
    zip2 v<odd_parts>.2d, v<paired_left5>.2d, v<bank_slot29>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left6>.2d, v<bank_slot28>.2d
    zip2 v<odd_parts>.2d, v<paired_left6>.2d, v<bank_slot28>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left7>.2d, v<bank_slot27>.2d
    zip2 v<odd_parts>.2d, v<paired_left7>.2d, v<bank_slot27>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left8>.2d, v<bank_slot26>.2d
    zip2 v<odd_parts>.2d, v<paired_left8>.2d, v<bank_slot26>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    sub v<odd>.2d, v<odd>.2d, v<diagonal_sum>.2d
    usra v<odd>.2d, v<even>.2d, #29
    umlal v<odd>.2d, v<bank_slot18>.2s, v<scale>.2s
    sli v<out_word>.2d, v<odd>.2d, #33
    mul x<lo_product>, x<native_left3>, x<native_right7>
    umulh x<hi_product>, x<native_left3>, x<native_right7>
    adds x<column1>, x<column1>, x<lo_product>
    adc x<column2>, x<column2>, x<hi_product>
    mul x<lo_product>, x<native_left7>, x<native_right3>
    umulh x<hi_product>, x<native_left7>, x<native_right3>
    adds x<column1>, x<column1>, x<lo_product>
    adc x<column2>, x<column2>, x<hi_product>
    mul x<lo_product>, x<native_left4>, x<native_right6>
    umulh x<hi_product>, x<native_left4>, x<native_right6>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, xzr, xzr
    mul x<lo_product>, x<native_left5>, x<native_right5>
    umulh x<hi_product>, x<native_left5>, x<native_right5>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<native_left6>, x<native_right4>
    umulh x<hi_product>, x<native_left6>, x<native_right4>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mov x<native0>, x<column1>
    extr x<shared_chunk>, x<native0>, x<native1>, #62
    and x<shared_chunk>, x<shared_chunk>, #0x3ffffffffffffff
    umull v<even>.2d, v<paired_left3>.2s, v<paired_right_top>.2s
    umull2 v<pair_high1>.2d, v<paired_left3>.4s, v<paired_right_top>.4s
    umlal v<even>.2d, v<paired_left4>.2s, v<bank_slot31>.2s
    umlal2 v<pair_high1>.2d, v<paired_left4>.4s, v<bank_slot31>.4s
    umlal v<even>.2d, v<paired_left5>.2s, v<bank_slot30>.2s
    umlal2 v<pair_high1>.2d, v<paired_left5>.4s, v<bank_slot30>.4s
    umlal v<even>.2d, v<paired_left6>.2s, v<bank_slot29>.2s
    umlal2 v<pair_high1>.2d, v<paired_left6>.4s, v<bank_slot29>.4s
    umlal v<even>.2d, v<paired_left7>.2s, v<bank_slot28>.2s
    umlal2 v<pair_high1>.2d, v<paired_left7>.4s, v<bank_slot28>.4s
    umlal v<even>.2d, v<paired_left8>.2s, v<bank_slot27>.2s
    umlal2 v<pair_high1>.2d, v<paired_left8>.4s, v<bank_slot27>.4s
    add v<diagonal_sum>.2d, v<even>.2d, v<pair_high1>.2d
    add v<even>.2d, v<even>.2d, v<pair_high0>.2d
    dup v<shared_bits>.2d, x<shared_chunk>
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    usra v<even>.2d, v<odd>.2d, #29
    umlal2 v<even>.2d, v<bank_slot18>.4s, v<scale>.4s
    sli v<out_word>.2d, v<even>.2d, #62
    orr v<bank_slot17>.16b, v<out_word>.16b, v<out_word>.16b
    ushr v<out_word>.2d, v<even>.2d, #2
    zip1 v<even_parts>.2d, v<paired_left3>.2d, v<paired_right_top>.2d
    zip2 v<odd_parts>.2d, v<paired_left3>.2d, v<paired_right_top>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umull v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left4>.2d, v<bank_slot31>.2d
    zip2 v<odd_parts>.2d, v<paired_left4>.2d, v<bank_slot31>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left5>.2d, v<bank_slot30>.2d
    zip2 v<odd_parts>.2d, v<paired_left5>.2d, v<bank_slot30>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left6>.2d, v<bank_slot29>.2d
    zip2 v<odd_parts>.2d, v<paired_left6>.2d, v<bank_slot29>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left7>.2d, v<bank_slot28>.2d
    zip2 v<odd_parts>.2d, v<paired_left7>.2d, v<bank_slot28>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left8>.2d, v<bank_slot27>.2d
    zip2 v<odd_parts>.2d, v<paired_left8>.2d, v<bank_slot27>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    sub v<odd>.2d, v<odd>.2d, v<diagonal_sum>.2d
    usra v<odd>.2d, v<even>.2d, #29
    umlal v<odd>.2d, v<bank_slot19>.2s, v<scale>.2s
    sli v<out_word>.2d, v<odd>.2d, #27
    mul x<lo_product>, x<native_left4>, x<native_right7>
    umulh x<hi_product>, x<native_left4>, x<native_right7>
    adds x<column2>, x<column2>, x<lo_product>
    adc x<column0>, x<column0>, x<hi_product>
    mul x<lo_product>, x<native_left7>, x<native_right4>
    umulh x<hi_product>, x<native_left7>, x<native_right4>
    adds x<column2>, x<column2>, x<lo_product>
    adc x<column0>, x<column0>, x<hi_product>
    mul x<lo_product>, x<native_left5>, x<native_right6>
    umulh x<hi_product>, x<native_left5>, x<native_right6>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, xzr, xzr
    mul x<lo_product>, x<native_left6>, x<native_right5>
    umulh x<hi_product>, x<native_left6>, x<native_right5>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mov x<native1>, x<column2>
    extr x<shared_chunk>, x<native1>, x<native0>, #56
    and x<shared_chunk>, x<shared_chunk>, #0x3ffffffffffffff
    umull v<even>.2d, v<paired_left4>.2s, v<paired_right_top>.2s
    umull2 v<pair_high0>.2d, v<paired_left4>.4s, v<paired_right_top>.4s
    umlal v<even>.2d, v<paired_left5>.2s, v<bank_slot31>.2s
    umlal2 v<pair_high0>.2d, v<paired_left5>.4s, v<bank_slot31>.4s
    umlal v<even>.2d, v<paired_left6>.2s, v<bank_slot30>.2s
    umlal2 v<pair_high0>.2d, v<paired_left6>.4s, v<bank_slot30>.4s
    umlal v<even>.2d, v<paired_left7>.2s, v<bank_slot29>.2s
    umlal2 v<pair_high0>.2d, v<paired_left7>.4s, v<bank_slot29>.4s
    umlal v<even>.2d, v<paired_left8>.2s, v<bank_slot28>.2s
    umlal2 v<pair_high0>.2d, v<paired_left8>.4s, v<bank_slot28>.4s
    add v<diagonal_sum>.2d, v<even>.2d, v<pair_high0>.2d
    add v<even>.2d, v<even>.2d, v<pair_high1>.2d
    dup v<shared_bits>.2d, x<shared_chunk>
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    usra v<even>.2d, v<odd>.2d, #29
    umlal2 v<even>.2d, v<bank_slot19>.4s, v<scale>.4s
    sli v<out_word>.2d, v<even>.2d, #56
    orr v<bank_slot18>.16b, v<out_word>.16b, v<out_word>.16b
    ushr v<out_word>.2d, v<even>.2d, #8
    zip1 v<even_parts>.2d, v<paired_left4>.2d, v<paired_right_top>.2d
    zip2 v<odd_parts>.2d, v<paired_left4>.2d, v<paired_right_top>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umull v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left5>.2d, v<bank_slot31>.2d
    zip2 v<odd_parts>.2d, v<paired_left5>.2d, v<bank_slot31>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left6>.2d, v<bank_slot30>.2d
    zip2 v<odd_parts>.2d, v<paired_left6>.2d, v<bank_slot30>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left7>.2d, v<bank_slot29>.2d
    zip2 v<odd_parts>.2d, v<paired_left7>.2d, v<bank_slot29>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left8>.2d, v<bank_slot28>.2d
    zip2 v<odd_parts>.2d, v<paired_left8>.2d, v<bank_slot28>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    sub v<odd>.2d, v<odd>.2d, v<diagonal_sum>.2d
    usra v<odd>.2d, v<even>.2d, #29
    umlal v<odd>.2d, v<bank_slot20>.2s, v<scale>.2s
    sli v<out_word>.2d, v<odd>.2d, #21
    mul x<lo_product>, x<native_left5>, x<native_right7>
    umulh x<hi_product>, x<native_left5>, x<native_right7>
    adds x<column0>, x<column0>, x<lo_product>
    adc x<column1>, x<column1>, x<hi_product>
    mul x<lo_product>, x<native_left7>, x<native_right5>
    umulh x<hi_product>, x<native_left7>, x<native_right5>
    adds x<column0>, x<column0>, x<lo_product>
    adc x<column1>, x<column1>, x<hi_product>
    mul x<lo_product>, x<native_left6>, x<native_right6>
    umulh x<hi_product>, x<native_left6>, x<native_right6>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, xzr, xzr
    mov x<native0>, x<column0>
    extr x<shared_chunk>, x<native0>, x<native1>, #50
    and x<shared_chunk>, x<shared_chunk>, #0x3ffffffffffffff
    umull v<even>.2d, v<paired_left5>.2s, v<paired_right_top>.2s
    umull2 v<pair_high1>.2d, v<paired_left5>.4s, v<paired_right_top>.4s
    umlal v<even>.2d, v<paired_left6>.2s, v<bank_slot31>.2s
    umlal2 v<pair_high1>.2d, v<paired_left6>.4s, v<bank_slot31>.4s
    umlal v<even>.2d, v<paired_left7>.2s, v<bank_slot30>.2s
    umlal2 v<pair_high1>.2d, v<paired_left7>.4s, v<bank_slot30>.4s
    umlal v<even>.2d, v<paired_left8>.2s, v<bank_slot29>.2s
    umlal2 v<pair_high1>.2d, v<paired_left8>.4s, v<bank_slot29>.4s
    add v<diagonal_sum>.2d, v<even>.2d, v<pair_high1>.2d
    add v<even>.2d, v<even>.2d, v<pair_high0>.2d
    dup v<shared_bits>.2d, x<shared_chunk>
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    usra v<even>.2d, v<odd>.2d, #29
    umlal2 v<even>.2d, v<bank_slot20>.4s, v<scale>.4s
    sli v<out_word>.2d, v<even>.2d, #50
    orr v<bank_slot19>.16b, v<out_word>.16b, v<out_word>.16b
    ushr v<out_word>.2d, v<even>.2d, #14
    zip1 v<even_parts>.2d, v<paired_left5>.2d, v<paired_right_top>.2d
    zip2 v<odd_parts>.2d, v<paired_left5>.2d, v<paired_right_top>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umull v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left6>.2d, v<bank_slot31>.2d
    zip2 v<odd_parts>.2d, v<paired_left6>.2d, v<bank_slot31>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left7>.2d, v<bank_slot30>.2d
    zip2 v<odd_parts>.2d, v<paired_left7>.2d, v<bank_slot30>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left8>.2d, v<bank_slot29>.2d
    zip2 v<odd_parts>.2d, v<paired_left8>.2d, v<bank_slot29>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    sub v<odd>.2d, v<odd>.2d, v<diagonal_sum>.2d
    usra v<odd>.2d, v<even>.2d, #29
    umlal v<odd>.2d, v<bank_slot21>.2s, v<scale>.2s
    sli v<out_word>.2d, v<odd>.2d, #15
    mul x<lo_product>, x<native_left6>, x<native_right7>
    umulh x<hi_product>, x<native_left6>, x<native_right7>
    adds x<column1>, x<column1>, x<lo_product>
    adc x<column2>, x<column2>, x<hi_product>
    mul x<lo_product>, x<native_left7>, x<native_right6>
    umulh x<hi_product>, x<native_left7>, x<native_right6>
    adds x<column1>, x<column1>, x<lo_product>
    adc x<column2>, x<column2>, x<hi_product>
    mov x<native1>, x<column1>
    extr x<shared_chunk>, x<native1>, x<native0>, #44
    and x<shared_chunk>, x<shared_chunk>, #0x3ffffffffffffff
    umull v<even>.2d, v<paired_left6>.2s, v<paired_right_top>.2s
    umull2 v<pair_high0>.2d, v<paired_left6>.4s, v<paired_right_top>.4s
    umlal v<even>.2d, v<paired_left7>.2s, v<bank_slot31>.2s
    umlal2 v<pair_high0>.2d, v<paired_left7>.4s, v<bank_slot31>.4s
    umlal v<even>.2d, v<paired_left8>.2s, v<bank_slot30>.2s
    umlal2 v<pair_high0>.2d, v<paired_left8>.4s, v<bank_slot30>.4s
    add v<diagonal_sum>.2d, v<even>.2d, v<pair_high0>.2d
    add v<even>.2d, v<even>.2d, v<pair_high1>.2d
    dup v<shared_bits>.2d, x<shared_chunk>
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    usra v<even>.2d, v<odd>.2d, #29
    umlal2 v<even>.2d, v<bank_slot21>.4s, v<scale>.4s
    sli v<out_word>.2d, v<even>.2d, #44
    orr v<bank_slot20>.16b, v<out_word>.16b, v<out_word>.16b
    ushr v<out_word>.2d, v<even>.2d, #20
    zip1 v<even_parts>.2d, v<paired_left6>.2d, v<paired_right_top>.2d
    zip2 v<odd_parts>.2d, v<paired_left6>.2d, v<paired_right_top>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umull v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left7>.2d, v<bank_slot31>.2d
    zip2 v<odd_parts>.2d, v<paired_left7>.2d, v<bank_slot31>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left8>.2d, v<bank_slot30>.2d
    zip2 v<odd_parts>.2d, v<paired_left8>.2d, v<bank_slot30>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    sub v<odd>.2d, v<odd>.2d, v<diagonal_sum>.2d
    usra v<odd>.2d, v<even>.2d, #29
    umlal v<odd>.2d, v<bank_slot22>.2s, v<scale>.2s
    sli v<out_word>.2d, v<odd>.2d, #9
    mul x<lo_product>, x<native_left7>, x<native_right7>
    umulh x<hi_product>, x<native_left7>, x<native_right7>
    adds x<column2>, x<column2>, x<lo_product>
    adc x<column0>, xzr, x<hi_product>
    mov x<native0>, x<column2>
    extr x<shared_chunk>, x<native0>, x<native1>, #38
    and x<shared_chunk>, x<shared_chunk>, #0x3ffffffffffffff
    umull v<even>.2d, v<paired_left7>.2s, v<paired_right_top>.2s
    umull2 v<pair_high1>.2d, v<paired_left7>.4s, v<paired_right_top>.4s
    umlal v<even>.2d, v<paired_left8>.2s, v<bank_slot31>.2s
    umlal2 v<pair_high1>.2d, v<paired_left8>.4s, v<bank_slot31>.4s
    add v<diagonal_sum>.2d, v<even>.2d, v<pair_high1>.2d
    add v<even>.2d, v<even>.2d, v<pair_high0>.2d
    dup v<shared_bits>.2d, x<shared_chunk>
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    usra v<even>.2d, v<odd>.2d, #29
    umlal2 v<even>.2d, v<bank_slot22>.4s, v<scale>.4s
    sli v<out_word>.2d, v<even>.2d, #38
    orr v<bank_slot21>.16b, v<out_word>.16b, v<out_word>.16b
    ushr v<out_word>.2d, v<even>.2d, #26
    zip1 v<even_parts>.2d, v<paired_left7>.2d, v<paired_right_top>.2d
    zip2 v<odd_parts>.2d, v<paired_left7>.2d, v<paired_right_top>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umull v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    zip1 v<even_parts>.2d, v<paired_left8>.2d, v<bank_slot31>.2d
    zip2 v<odd_parts>.2d, v<paired_left8>.2d, v<bank_slot31>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umlal v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    sub v<odd>.2d, v<odd>.2d, v<diagonal_sum>.2d
    usra v<odd>.2d, v<even>.2d, #29
    umlal v<odd>.2d, v<bank_slot23>.2s, v<scale>.2s
    sli v<out_word>.2d, v<odd>.2d, #3
    mov x<native1>, x<column0>
    extr x<shared_chunk>, x<native1>, x<native0>, #32
    and x<shared_chunk>, x<shared_chunk>, #0x3ffffffffffffff
    umull v<even>.2d, v<paired_left8>.2s, v<paired_right_top>.2s
    umull2 v<pair_high0>.2d, v<paired_left8>.4s, v<paired_right_top>.4s
    add v<diagonal_sum>.2d, v<even>.2d, v<pair_high0>.2d
    add v<even>.2d, v<even>.2d, v<pair_high1>.2d
    dup v<shared_bits>.2d, x<shared_chunk>
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    usra v<even>.2d, v<odd>.2d, #29
    umlal2 v<even>.2d, v<bank_slot23>.4s, v<scale>.4s
    sli v<out_word>.2d, v<even>.2d, #32
    zip1 v<even_parts>.2d, v<paired_left8>.2d, v<paired_right_top>.2d
    zip2 v<odd_parts>.2d, v<paired_left8>.2d, v<paired_right_top>.2d
    add v<both_sums>.4s, v<even_parts>.4s, v<odd_parts>.4s
    ext v<right_sum>.16b, v<both_sums>.16b, v<both_sums>.16b, #8
    umull v<odd>.2d, v<both_sums>.2s, v<right_sum>.2s
    sub v<odd>.2d, v<odd>.2d, v<diagonal_sum>.2d
    usra v<odd>.2d, v<even>.2d, #29
    umlal v<odd>.2d, v<bank_slot15>.2s, v<scale>.2s
    sli v<out_word>.2d, v<odd>.2d, #61
    orr v<bank_slot22>.16b, v<out_word>.16b, v<out_word>.16b
    ushr v<out_word>.2d, v<odd>.2d, #3
    lsr x<shared_chunk>, x<native1>, #26
    orr v<even>.16b, v<pair_high0>.16b, v<pair_high0>.16b
    dup v<shared_bits>.2d, x<shared_chunk>
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    usra v<even>.2d, v<odd>.2d, #29
    sli v<out_word>.2d, v<even>.2d, #26
    orr v<bank_slot23>.16b, v<out_word>.16b, v<out_word>.16b
    movi v<factor27>.4s, #27
    umull v<rotated>.2d, v<bank_slot24>.2s, v<factor27>.2s
    shl v<rotated>.2d, v<rotated>.2d, #33
    add v<bank_slot23>.2d, v<bank_slot23>.2d, v<rotated>.2d
    umov x<canonical0>, v<bank_slot16>.d[0]
    umov x<canonical1>, v<bank_slot17>.d[0]
    umov x<canonical2>, v<bank_slot18>.d[0]
    umov x<canonical3>, v<bank_slot19>.d[0]
    umov x<canonical4>, v<bank_slot20>.d[0]
    umov x<canonical5>, v<bank_slot21>.d[0]
    umov x<canonical6>, v<bank_slot22>.d[0]
    umov x<canonical7>, v<bank_slot23>.d[0]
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
    umov x<canonical0>, v<bank_slot16>.d[1]
    umov x<canonical1>, v<bank_slot17>.d[1]
    umov x<canonical2>, v<bank_slot18>.d[1]
    umov x<canonical3>, v<bank_slot19>.d[1]
    umov x<canonical4>, v<bank_slot20>.d[1]
    umov x<canonical5>, v<bank_slot21>.d[1]
    umov x<canonical6>, v<bank_slot22>.d[1]
    umov x<canonical7>, v<bank_slot23>.d[1]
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
slothy_zone0_end:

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
