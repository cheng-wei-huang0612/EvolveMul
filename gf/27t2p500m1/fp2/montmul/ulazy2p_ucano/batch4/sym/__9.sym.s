// @id: gf_fp2_4x_27t2p500m1_xp2a1_montmul_ulazy2p_ucano__9
// @tags: fp2, batch4, montgomery, ulazy2p-ucano, raw-positive-difference, fmov-pack
// @parent: gf_fp2_4x_27t2p500m1_xp2a1_montmul_ulazy2p_ucano__8
// @note: Share a positive complemented folded diagonal between both Montgomery rotations and interleave the native sum product with the two raw SIMD diagonals.

// x0 = out, x1 = a, x2 = b. Each buffer holds four consecutive Fp2 elements. Eight little-endian words per coefficient. Inputs are in [0,2p), outputs in [0,p), and R = 2^512.
.text
.p2align 6
.global fe27t2p500m1_xp2a1_montmul4_ulazy2p_ucano
.type fe27t2p500m1_xp2a1_montmul4_ulazy2p_ucano, %function
fe27t2p500m1_xp2a1_montmul4_ulazy2p_ucano:
    stp x19, x20, [sp, #-160]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
    stp d8, d9, [sp, #80]
    stp d10, d11, [sp, #96]
    stp d12, d13, [sp, #112]
    stp d14, d15, [sp, #128]
    str x30, [sp, #144]
    mov x30, #4
.Lfp2_mul4_loop:
slothy_zone0_begin:
    ldp x<native_left0>, x<native_left1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<native_left2>, x<native_left3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<native_left4>, x<native_left5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<native_left6>, x<native_left7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<native_left_imag0>, x<native_left_imag1>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<native_left_imag2>, x<native_left_imag3>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<native_left_imag4>, x<native_left_imag5>, [x1, #96] // @slothy:reads=[field_buffers]
    ldp x<native_left_imag6>, x<native_left_imag7>, [x1, #112] // @slothy:reads=[field_buffers]
    adds x<native_left0>, x<native_left0>, x<native_left_imag0>
    adcs x<native_left1>, x<native_left1>, x<native_left_imag1>
    adcs x<native_left2>, x<native_left2>, x<native_left_imag2>
    adcs x<native_left3>, x<native_left3>, x<native_left_imag3>
    adcs x<native_left4>, x<native_left4>, x<native_left_imag4>
    adcs x<native_left5>, x<native_left5>, x<native_left_imag5>
    adcs x<native_left6>, x<native_left6>, x<native_left_imag6>
    adc x<native_left7>, x<native_left7>, x<native_left_imag7>
    ldp x<native_right0>, x<native_right1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<native_right2>, x<native_right3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<native_right4>, x<native_right5>, [x2, #32] // @slothy:reads=[field_buffers]
    ldp x<native_right6>, x<native_right7>, [x2, #48] // @slothy:reads=[field_buffers]
    ldp x<native_right_imag0>, x<native_right_imag1>, [x2, #64] // @slothy:reads=[field_buffers]
    ldp x<native_right_imag2>, x<native_right_imag3>, [x2, #80] // @slothy:reads=[field_buffers]
    ldp x<native_right_imag4>, x<native_right_imag5>, [x2, #96] // @slothy:reads=[field_buffers]
    ldp x<native_right_imag6>, x<native_right_imag7>, [x2, #112] // @slothy:reads=[field_buffers]
    adds x<native_right0>, x<native_right0>, x<native_right_imag0>
    adcs x<native_right1>, x<native_right1>, x<native_right_imag1>
    adcs x<native_right2>, x<native_right2>, x<native_right_imag2>
    adcs x<native_right3>, x<native_right3>, x<native_right_imag3>
    adcs x<native_right4>, x<native_right4>, x<native_right_imag4>
    adcs x<native_right5>, x<native_right5>, x<native_right_imag5>
    adcs x<native_right6>, x<native_right6>, x<native_right_imag6>
    adc x<native_right7>, x<native_right7>, x<native_right_imag7>
    movi v<radix_mask>.16b, #255
    ushr v<radix_mask>.4s, v<radix_mask>.4s, #2
    movi v<pack_zero>.16b, #0
    ldp q<bank_slot16>, q<bank_slot17>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp q<bank_slot18>, q<bank_slot19>, [x1, #32] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<bank_slot16>.16b, v<bank_slot16>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<bank_slot16>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<bank_slot24>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v<bank_slot16>.16b, v<bank_slot17>.16b, #15
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<bank_slot26>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v<bank_slot17>.16b, v<bank_slot18>.16b, #14
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<bank_slot28>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v<bank_slot18>.16b, v<bank_slot19>.16b, #13
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<bank_slot30>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<bank_slot20>.16b, v<bank_slot19>.16b, v<pack_zero>.16b, #12
    ldp q<bank_slot16>, q<bank_slot17>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp q<bank_slot18>, q<bank_slot19>, [x1, #96] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<bank_slot16>.16b, v<bank_slot16>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<bank_slot16>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<bank_slot25>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v<bank_slot16>.16b, v<bank_slot17>.16b, #15
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<bank_slot27>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v<bank_slot17>.16b, v<bank_slot18>.16b, #14
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<bank_slot29>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v<bank_slot18>.16b, v<bank_slot19>.16b, #13
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<bank_slot31>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<bank_slot21>.16b, v<bank_slot19>.16b, v<pack_zero>.16b, #12
    zip1 v<paired_left0>.4s, v<bank_slot24>.4s, v<bank_slot25>.4s
    zip2 v<paired_left1>.4s, v<bank_slot24>.4s, v<bank_slot25>.4s
    zip1 v<paired_left2>.4s, v<bank_slot26>.4s, v<bank_slot27>.4s
    zip2 v<paired_left3>.4s, v<bank_slot26>.4s, v<bank_slot27>.4s
    zip1 v<paired_left4>.4s, v<bank_slot28>.4s, v<bank_slot29>.4s
    zip2 v<paired_left5>.4s, v<bank_slot28>.4s, v<bank_slot29>.4s
    zip1 v<paired_left6>.4s, v<bank_slot30>.4s, v<bank_slot31>.4s
    zip2 v<paired_left7>.4s, v<bank_slot30>.4s, v<bank_slot31>.4s
    zip1 v<paired_left8>.4s, v<bank_slot20>.4s, v<bank_slot21>.4s
    ldp q<bank_slot16>, q<bank_slot17>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp q<bank_slot18>, q<bank_slot19>, [x2, #32] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<bank_slot16>.16b, v<bank_slot16>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<bank_slot16>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<bank_slot24>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v<bank_slot16>.16b, v<bank_slot17>.16b, #15
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<bank_slot26>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v<bank_slot17>.16b, v<bank_slot18>.16b, #14
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<bank_slot28>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v<bank_slot18>.16b, v<bank_slot19>.16b, #13
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<bank_slot30>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<bank_slot20>.16b, v<bank_slot19>.16b, v<pack_zero>.16b, #12
    ldp q<bank_slot16>, q<bank_slot17>, [x2, #64] // @slothy:reads=[field_buffers]
    ldp q<bank_slot18>, q<bank_slot19>, [x2, #96] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<bank_slot16>.16b, v<bank_slot16>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<bank_slot16>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<bank_slot25>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v<bank_slot16>.16b, v<bank_slot17>.16b, #15
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<bank_slot27>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v<bank_slot17>.16b, v<bank_slot18>.16b, #14
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<bank_slot29>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v<bank_slot18>.16b, v<bank_slot19>.16b, #13
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<bank_slot31>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<bank_slot21>.16b, v<bank_slot19>.16b, v<pack_zero>.16b, #12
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
    movi v<digit_mask>.16b, #255
    ushr v<digit_mask>.4s, v<digit_mask>.4s, #2
    mul x<column0>, x<native_left0>, x<native_right0>
    umulh x<column1>, x<native_left0>, x<native_right0>
    dup v<common_low_pair0>.2d, x<column0>
    mul x<lo_product>, x<native_left0>, x<native_right1>
    umulh x<hi_product>, x<native_left0>, x<native_right1>
    adds x<column1>, x<column1>, x<lo_product>
    adc x<column2>, xzr, x<hi_product>
    mul x<lo_product>, x<native_left1>, x<native_right0>
    umulh x<hi_product>, x<native_left1>, x<native_right0>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, xzr, xzr
    ins v<common_low_pair0>.d[1], x<column1>
    umull v<even>.2d, v<paired_left0>.2s, v<bank_slot24>.2s
    ext v<rotated>.16b, v<bank_slot24>.16b, v<bank_slot24>.16b, #8
    umull2 v<odd>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<odd>.2d, v<even>.2d, #30
    uzp1 v<even>.4s, v<even>.4s, v<odd>.4s
    and v<bank_slot16>.16b, v<even>.16b, v<digit_mask>.16b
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
    dup v<common_low_pair1>.2d, x<column2>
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
    ins v<common_low_pair1>.d[1], x<column0>
    umull v<even>.2d, v<paired_left1>.2s, v<bank_slot24>.2s
    umlal2 v<even>.2d, v<paired_left0>.4s, v<bank_slot24>.4s
    umlal v<even>.2d, v<paired_left0>.2s, v<bank_slot25>.2s
    usra v<even>.2d, v<odd>.2d, #30
    ext v<rotated>.16b, v<bank_slot24>.16b, v<bank_slot24>.16b, #8
    umull2 v<odd>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot25>.16b, v<bank_slot25>.16b, #8
    umlal2 v<odd>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<odd>.2d, v<even>.2d, #30
    uzp1 v<even>.4s, v<even>.4s, v<odd>.4s
    and v<bank_slot17>.16b, v<even>.16b, v<digit_mask>.16b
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
    dup v<common_low_pair2>.2d, x<column1>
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
    ins v<common_low_pair2>.d[1], x<column2>
    umull v<even>.2d, v<paired_left2>.2s, v<bank_slot24>.2s
    umlal2 v<even>.2d, v<paired_left1>.4s, v<bank_slot24>.4s
    umlal v<even>.2d, v<paired_left1>.2s, v<bank_slot25>.2s
    umlal2 v<even>.2d, v<paired_left0>.4s, v<bank_slot25>.4s
    umlal v<even>.2d, v<paired_left0>.2s, v<bank_slot26>.2s
    usra v<even>.2d, v<odd>.2d, #30
    ext v<rotated>.16b, v<bank_slot24>.16b, v<bank_slot24>.16b, #8
    umull2 v<odd>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot25>.16b, v<bank_slot25>.16b, #8
    umlal2 v<odd>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot26>.16b, v<bank_slot26>.16b, #8
    umlal2 v<odd>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<odd>.2d, v<even>.2d, #30
    uzp1 v<even>.4s, v<even>.4s, v<odd>.4s
    and v<bank_slot18>.16b, v<even>.16b, v<digit_mask>.16b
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
    dup v<common_low_pair3>.2d, x<column0>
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
    ins v<common_low_pair3>.d[1], x<column1>
    lsr x<native_fold_carry>, x<column1>, #32
    mov x<native_fold_scale>, #0x1b00000
    umov x<native_fold_input>, v<common_low_pair0>.d[0]
    mul x<native_fold_low>, x<native_fold_input>, x<native_fold_scale>
    umulh x<native_fold_high>, x<native_fold_input>, x<native_fold_scale>
    adds x<native_fold_low>, x<native_fold_low>, x<native_fold_carry>
    adc x<native_fold_carry>, x<native_fold_high>, xzr
    ins v<common_low_pair0>.d[0], x<native_fold_low>
    umov x<native_fold_input>, v<common_low_pair0>.d[1]
    mul x<native_fold_low>, x<native_fold_input>, x<native_fold_scale>
    umulh x<native_fold_high>, x<native_fold_input>, x<native_fold_scale>
    adds x<native_fold_low>, x<native_fold_low>, x<native_fold_carry>
    adc x<native_fold_carry>, x<native_fold_high>, xzr
    ins v<common_low_pair0>.d[1], x<native_fold_low>
    umov x<native_fold_input>, v<common_low_pair1>.d[0]
    mul x<native_fold_low>, x<native_fold_input>, x<native_fold_scale>
    umulh x<native_fold_high>, x<native_fold_input>, x<native_fold_scale>
    adds x<native_fold_low>, x<native_fold_low>, x<native_fold_carry>
    adc x<native_fold_carry>, x<native_fold_high>, xzr
    ins v<common_low_pair1>.d[0], x<native_fold_low>
    umov x<native_fold_input>, v<common_low_pair1>.d[1]
    mul x<native_fold_low>, x<native_fold_input>, x<native_fold_scale>
    umulh x<native_fold_high>, x<native_fold_input>, x<native_fold_scale>
    adds x<native_fold_low>, x<native_fold_low>, x<native_fold_carry>
    adc x<native_fold_carry>, x<native_fold_high>, xzr
    ins v<common_low_pair1>.d[1], x<native_fold_low>
    umov x<native_fold_input>, v<common_low_pair2>.d[0]
    mul x<native_fold_low>, x<native_fold_input>, x<native_fold_scale>
    umulh x<native_fold_high>, x<native_fold_input>, x<native_fold_scale>
    adds x<native_fold_low>, x<native_fold_low>, x<native_fold_carry>
    adc x<native_fold_carry>, x<native_fold_high>, xzr
    ins v<common_low_pair2>.d[0], x<native_fold_low>
    umov x<native_fold_input>, v<common_low_pair2>.d[1]
    mul x<native_fold_low>, x<native_fold_input>, x<native_fold_scale>
    umulh x<native_fold_high>, x<native_fold_input>, x<native_fold_scale>
    adds x<native_fold_low>, x<native_fold_low>, x<native_fold_carry>
    adc x<native_fold_carry>, x<native_fold_high>, xzr
    ins v<common_low_pair2>.d[1], x<native_fold_low>
    umov x<native_fold_input>, v<common_low_pair3>.d[0]
    mul x<native_fold_low>, x<native_fold_input>, x<native_fold_scale>
    umulh x<native_fold_high>, x<native_fold_input>, x<native_fold_scale>
    adds x<native_fold_low>, x<native_fold_low>, x<native_fold_carry>
    adc x<native_fold_carry>, x<native_fold_high>, xzr
    ins v<common_low_pair3>.d[0], x<native_fold_low>
    umov x<native_fold_input>, v<common_low_pair3>.d[1]
    and x<native_fold_input>, x<native_fold_input>, #0xffffffff
    madd x<native_fold_low>, x<native_fold_input>, x<native_fold_scale>, x<native_fold_carry>
    ins v<common_low_pair3>.d[1], x<native_fold_low>
    umull v<even>.2d, v<paired_left3>.2s, v<bank_slot24>.2s
    umlal2 v<even>.2d, v<paired_left2>.4s, v<bank_slot24>.4s
    umlal v<even>.2d, v<paired_left2>.2s, v<bank_slot25>.2s
    umlal2 v<even>.2d, v<paired_left1>.4s, v<bank_slot25>.4s
    umlal v<even>.2d, v<paired_left1>.2s, v<bank_slot26>.2s
    umlal2 v<even>.2d, v<paired_left0>.4s, v<bank_slot26>.4s
    umlal v<even>.2d, v<paired_left0>.2s, v<bank_slot27>.2s
    usra v<even>.2d, v<odd>.2d, #30
    ext v<rotated>.16b, v<bank_slot24>.16b, v<bank_slot24>.16b, #8
    umull2 v<odd>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot25>.16b, v<bank_slot25>.16b, #8
    umlal2 v<odd>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot26>.16b, v<bank_slot26>.16b, #8
    umlal2 v<odd>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot27>.16b, v<bank_slot27>.16b, #8
    umlal2 v<odd>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<odd>.2d, v<even>.2d, #30
    uzp1 v<even>.4s, v<even>.4s, v<odd>.4s
    and v<bank_slot19>.16b, v<even>.16b, v<digit_mask>.16b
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
    mov x<common_quotient0>, x<column2>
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
    mov x<common_quotient1>, x<column0>
    umull v<even>.2d, v<paired_left4>.2s, v<bank_slot24>.2s
    umlal2 v<even>.2d, v<paired_left3>.4s, v<bank_slot24>.4s
    umlal v<even>.2d, v<paired_left3>.2s, v<bank_slot25>.2s
    umlal2 v<even>.2d, v<paired_left2>.4s, v<bank_slot25>.4s
    umlal v<even>.2d, v<paired_left2>.2s, v<bank_slot26>.2s
    umlal2 v<even>.2d, v<paired_left1>.4s, v<bank_slot26>.4s
    umlal v<even>.2d, v<paired_left1>.2s, v<bank_slot27>.2s
    umlal2 v<even>.2d, v<paired_left0>.4s, v<bank_slot27>.4s
    umlal v<even>.2d, v<paired_left0>.2s, v<bank_slot28>.2s
    usra v<even>.2d, v<odd>.2d, #30
    ext v<rotated>.16b, v<bank_slot24>.16b, v<bank_slot24>.16b, #8
    umull2 v<odd>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot25>.16b, v<bank_slot25>.16b, #8
    umlal2 v<odd>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot26>.16b, v<bank_slot26>.16b, #8
    umlal2 v<odd>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot27>.16b, v<bank_slot27>.16b, #8
    umlal2 v<odd>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot28>.16b, v<bank_slot28>.16b, #8
    umlal2 v<odd>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<odd>.2d, v<even>.2d, #30
    uzp1 v<even>.4s, v<even>.4s, v<odd>.4s
    and v<bank_slot20>.16b, v<even>.16b, v<digit_mask>.16b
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
    mov x<common_quotient2>, x<column1>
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
    mov x<common_quotient3>, x<column2>
    umull v<even>.2d, v<paired_left5>.2s, v<bank_slot24>.2s
    umlal2 v<even>.2d, v<paired_left4>.4s, v<bank_slot24>.4s
    umlal v<even>.2d, v<paired_left4>.2s, v<bank_slot25>.2s
    umlal2 v<even>.2d, v<paired_left3>.4s, v<bank_slot25>.4s
    umlal v<even>.2d, v<paired_left3>.2s, v<bank_slot26>.2s
    umlal2 v<even>.2d, v<paired_left2>.4s, v<bank_slot26>.4s
    umlal v<even>.2d, v<paired_left2>.2s, v<bank_slot27>.2s
    umlal2 v<even>.2d, v<paired_left1>.4s, v<bank_slot27>.4s
    umlal v<even>.2d, v<paired_left1>.2s, v<bank_slot28>.2s
    umlal2 v<even>.2d, v<paired_left0>.4s, v<bank_slot28>.4s
    umlal v<even>.2d, v<paired_left0>.2s, v<bank_slot29>.2s
    usra v<even>.2d, v<odd>.2d, #30
    ext v<rotated>.16b, v<bank_slot24>.16b, v<bank_slot24>.16b, #8
    umull2 v<odd>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot25>.16b, v<bank_slot25>.16b, #8
    umlal2 v<odd>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot26>.16b, v<bank_slot26>.16b, #8
    umlal2 v<odd>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot27>.16b, v<bank_slot27>.16b, #8
    umlal2 v<odd>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot28>.16b, v<bank_slot28>.16b, #8
    umlal2 v<odd>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot29>.16b, v<bank_slot29>.16b, #8
    umlal2 v<odd>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<odd>.2d, v<even>.2d, #30
    uzp1 v<even>.4s, v<even>.4s, v<odd>.4s
    and v<bank_slot21>.16b, v<even>.16b, v<digit_mask>.16b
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
    mov x<common_quotient4>, x<column0>
    mul x<lo_product>, x<native_left6>, x<native_right7>
    umulh x<hi_product>, x<native_left6>, x<native_right7>
    adds x<column1>, x<column1>, x<lo_product>
    adc x<column2>, x<column2>, x<hi_product>
    mul x<lo_product>, x<native_left7>, x<native_right6>
    umulh x<hi_product>, x<native_left7>, x<native_right6>
    adds x<column1>, x<column1>, x<lo_product>
    adc x<column2>, x<column2>, x<hi_product>
    mov x<common_quotient5>, x<column1>
    umull v<even>.2d, v<paired_left6>.2s, v<bank_slot24>.2s
    umlal2 v<even>.2d, v<paired_left5>.4s, v<bank_slot24>.4s
    umlal v<even>.2d, v<paired_left5>.2s, v<bank_slot25>.2s
    umlal2 v<even>.2d, v<paired_left4>.4s, v<bank_slot25>.4s
    umlal v<even>.2d, v<paired_left4>.2s, v<bank_slot26>.2s
    umlal2 v<even>.2d, v<paired_left3>.4s, v<bank_slot26>.4s
    umlal v<even>.2d, v<paired_left3>.2s, v<bank_slot27>.2s
    umlal2 v<even>.2d, v<paired_left2>.4s, v<bank_slot27>.4s
    umlal v<even>.2d, v<paired_left2>.2s, v<bank_slot28>.2s
    umlal2 v<even>.2d, v<paired_left1>.4s, v<bank_slot28>.4s
    umlal v<even>.2d, v<paired_left1>.2s, v<bank_slot29>.2s
    umlal2 v<even>.2d, v<paired_left0>.4s, v<bank_slot29>.4s
    umlal v<even>.2d, v<paired_left0>.2s, v<bank_slot30>.2s
    usra v<even>.2d, v<odd>.2d, #30
    ext v<rotated>.16b, v<bank_slot24>.16b, v<bank_slot24>.16b, #8
    umull2 v<odd>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot25>.16b, v<bank_slot25>.16b, #8
    umlal2 v<odd>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot26>.16b, v<bank_slot26>.16b, #8
    umlal2 v<odd>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot27>.16b, v<bank_slot27>.16b, #8
    umlal2 v<odd>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot28>.16b, v<bank_slot28>.16b, #8
    umlal2 v<odd>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot29>.16b, v<bank_slot29>.16b, #8
    umlal2 v<odd>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot30>.16b, v<bank_slot30>.16b, #8
    umlal2 v<odd>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<odd>.2d, v<even>.2d, #30
    uzp1 v<even>.4s, v<even>.4s, v<odd>.4s
    and v<bank_slot22>.16b, v<even>.16b, v<digit_mask>.16b
    mul x<lo_product>, x<native_left7>, x<native_right7>
    umulh x<hi_product>, x<native_left7>, x<native_right7>
    adds x<column2>, x<column2>, x<lo_product>
    adc x<column0>, xzr, x<hi_product>
    mov x<common_quotient6>, x<column2>
    mov x<common_quotient7>, x<column0>
    umov x<fold_piece0>, v<common_low_pair0>.d[0]
    and x<common_low32>, x<fold_piece0>, #0xffffffff
    umov x<fold_piece1>, v<common_low_pair0>.d[1]
    extr x<fold_word>, x<fold_piece1>, x<fold_piece0>, #32
    adds x<common_quotient0>, x<common_quotient0>, x<fold_word>
    umov x<fold_piece0>, v<common_low_pair1>.d[0]
    extr x<fold_word>, x<fold_piece0>, x<fold_piece1>, #32
    adcs x<common_quotient1>, x<common_quotient1>, x<fold_word>
    umov x<fold_piece1>, v<common_low_pair1>.d[1]
    extr x<fold_word>, x<fold_piece1>, x<fold_piece0>, #32
    adcs x<common_quotient2>, x<common_quotient2>, x<fold_word>
    umov x<fold_piece0>, v<common_low_pair2>.d[0]
    extr x<fold_word>, x<fold_piece0>, x<fold_piece1>, #32
    adcs x<common_quotient3>, x<common_quotient3>, x<fold_word>
    umov x<fold_piece1>, v<common_low_pair2>.d[1]
    extr x<fold_word>, x<fold_piece1>, x<fold_piece0>, #32
    adcs x<common_quotient4>, x<common_quotient4>, x<fold_word>
    umov x<fold_piece0>, v<common_low_pair3>.d[0]
    extr x<fold_word>, x<fold_piece0>, x<fold_piece1>, #32
    adcs x<common_quotient5>, x<common_quotient5>, x<fold_word>
    umov x<fold_piece1>, v<common_low_pair3>.d[1]
    extr x<fold_word>, x<fold_piece1>, x<fold_piece0>, #32
    adcs x<common_quotient6>, x<common_quotient6>, x<fold_word>
    lsr x<fold_word>, x<fold_piece1>, #32
    adc x<common_quotient7>, x<common_quotient7>, x<fold_word>
    umull v<even>.2d, v<paired_left7>.2s, v<bank_slot24>.2s
    umlal2 v<even>.2d, v<paired_left6>.4s, v<bank_slot24>.4s
    umlal v<even>.2d, v<paired_left6>.2s, v<bank_slot25>.2s
    umlal2 v<even>.2d, v<paired_left5>.4s, v<bank_slot25>.4s
    umlal v<even>.2d, v<paired_left5>.2s, v<bank_slot26>.2s
    umlal2 v<even>.2d, v<paired_left4>.4s, v<bank_slot26>.4s
    umlal v<even>.2d, v<paired_left4>.2s, v<bank_slot27>.2s
    umlal2 v<even>.2d, v<paired_left3>.4s, v<bank_slot27>.4s
    umlal v<even>.2d, v<paired_left3>.2s, v<bank_slot28>.2s
    umlal2 v<even>.2d, v<paired_left2>.4s, v<bank_slot28>.4s
    umlal v<even>.2d, v<paired_left2>.2s, v<bank_slot29>.2s
    umlal2 v<even>.2d, v<paired_left1>.4s, v<bank_slot29>.4s
    umlal v<even>.2d, v<paired_left1>.2s, v<bank_slot30>.2s
    umlal2 v<even>.2d, v<paired_left0>.4s, v<bank_slot30>.4s
    umlal v<even>.2d, v<paired_left0>.2s, v<bank_slot31>.2s
    usra v<even>.2d, v<odd>.2d, #30
    ext v<rotated>.16b, v<bank_slot24>.16b, v<bank_slot24>.16b, #8
    umull2 v<odd>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot25>.16b, v<bank_slot25>.16b, #8
    umlal2 v<odd>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot26>.16b, v<bank_slot26>.16b, #8
    umlal2 v<odd>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot27>.16b, v<bank_slot27>.16b, #8
    umlal2 v<odd>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot28>.16b, v<bank_slot28>.16b, #8
    umlal2 v<odd>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot29>.16b, v<bank_slot29>.16b, #8
    umlal2 v<odd>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot30>.16b, v<bank_slot30>.16b, #8
    umlal2 v<odd>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot31>.16b, v<bank_slot31>.16b, #8
    umlal2 v<odd>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<odd>.2d, v<even>.2d, #30
    uzp1 v<even>.4s, v<even>.4s, v<odd>.4s
    and v<bank_slot23>.16b, v<even>.16b, v<digit_mask>.16b
    umull v<even>.2d, v<paired_left8>.2s, v<bank_slot24>.2s
    umlal2 v<even>.2d, v<paired_left7>.4s, v<bank_slot24>.4s
    umlal v<even>.2d, v<paired_left7>.2s, v<bank_slot25>.2s
    umlal2 v<even>.2d, v<paired_left6>.4s, v<bank_slot25>.4s
    umlal v<even>.2d, v<paired_left6>.2s, v<bank_slot26>.2s
    umlal2 v<even>.2d, v<paired_left5>.4s, v<bank_slot26>.4s
    umlal v<even>.2d, v<paired_left5>.2s, v<bank_slot27>.2s
    umlal2 v<even>.2d, v<paired_left4>.4s, v<bank_slot27>.4s
    umlal v<even>.2d, v<paired_left4>.2s, v<bank_slot28>.2s
    umlal2 v<even>.2d, v<paired_left3>.4s, v<bank_slot28>.4s
    umlal v<even>.2d, v<paired_left3>.2s, v<bank_slot29>.2s
    umlal2 v<even>.2d, v<paired_left2>.4s, v<bank_slot29>.4s
    umlal v<even>.2d, v<paired_left2>.2s, v<bank_slot30>.2s
    umlal2 v<even>.2d, v<paired_left1>.4s, v<bank_slot30>.4s
    umlal v<even>.2d, v<paired_left1>.2s, v<bank_slot31>.2s
    umlal2 v<even>.2d, v<paired_left0>.4s, v<bank_slot31>.4s
    umlal v<even>.2d, v<paired_left0>.2s, v<paired_right_top>.2s
    mov x<scale>, #0x1b00000
    dup v<scale>.4s, w<scale>
    umlal v<even>.2d, v<bank_slot16>.2s, v<scale>.2s
    usra v<even>.2d, v<odd>.2d, #30
    ext v<rotated>.16b, v<bank_slot24>.16b, v<bank_slot24>.16b, #8
    umull v<odd>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot25>.16b, v<bank_slot25>.16b, #8
    umlal2 v<odd>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot26>.16b, v<bank_slot26>.16b, #8
    umlal2 v<odd>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot27>.16b, v<bank_slot27>.16b, #8
    umlal2 v<odd>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot28>.16b, v<bank_slot28>.16b, #8
    umlal2 v<odd>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot29>.16b, v<bank_slot29>.16b, #8
    umlal2 v<odd>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot30>.16b, v<bank_slot30>.16b, #8
    umlal2 v<odd>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot31>.16b, v<bank_slot31>.16b, #8
    umlal2 v<odd>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<odd>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal2 v<odd>.2d, v<bank_slot16>.4s, v<scale>.4s
    usra v<odd>.2d, v<even>.2d, #30
    sli v<even>.2d, v<odd>.2d, #30
    uzp1 v<bank_slot24>.4s, v<even>.4s, v<even>.4s
    ushr v<bank_slot16>.2d, v<even>.2d, #32
    umull v<even>.2d, v<paired_left8>.2s, v<bank_slot25>.2s
    umlal2 v<even>.2d, v<paired_left7>.4s, v<bank_slot25>.4s
    umlal v<even>.2d, v<paired_left7>.2s, v<bank_slot26>.2s
    umlal2 v<even>.2d, v<paired_left6>.4s, v<bank_slot26>.4s
    umlal v<even>.2d, v<paired_left6>.2s, v<bank_slot27>.2s
    umlal2 v<even>.2d, v<paired_left5>.4s, v<bank_slot27>.4s
    umlal v<even>.2d, v<paired_left5>.2s, v<bank_slot28>.2s
    umlal2 v<even>.2d, v<paired_left4>.4s, v<bank_slot28>.4s
    umlal v<even>.2d, v<paired_left4>.2s, v<bank_slot29>.2s
    umlal2 v<even>.2d, v<paired_left3>.4s, v<bank_slot29>.4s
    umlal v<even>.2d, v<paired_left3>.2s, v<bank_slot30>.2s
    umlal2 v<even>.2d, v<paired_left2>.4s, v<bank_slot30>.4s
    umlal v<even>.2d, v<paired_left2>.2s, v<bank_slot31>.2s
    umlal2 v<even>.2d, v<paired_left1>.4s, v<bank_slot31>.4s
    umlal v<even>.2d, v<paired_left1>.2s, v<paired_right_top>.2s
    umlal v<even>.2d, v<bank_slot17>.2s, v<scale>.2s
    usra v<even>.2d, v<odd>.2d, #30
    ext v<rotated>.16b, v<bank_slot25>.16b, v<bank_slot25>.16b, #8
    umull v<odd>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot26>.16b, v<bank_slot26>.16b, #8
    umlal2 v<odd>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot27>.16b, v<bank_slot27>.16b, #8
    umlal2 v<odd>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot28>.16b, v<bank_slot28>.16b, #8
    umlal2 v<odd>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot29>.16b, v<bank_slot29>.16b, #8
    umlal2 v<odd>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot30>.16b, v<bank_slot30>.16b, #8
    umlal2 v<odd>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot31>.16b, v<bank_slot31>.16b, #8
    umlal2 v<odd>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<odd>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal2 v<odd>.2d, v<bank_slot17>.4s, v<scale>.4s
    usra v<odd>.2d, v<even>.2d, #30
    sli v<even>.2d, v<odd>.2d, #30
    sli v<bank_slot16>.2d, v<even>.2d, #28
    ushr v<bank_slot17>.2d, v<even>.2d, #36
    umull v<even>.2d, v<paired_left8>.2s, v<bank_slot26>.2s
    umlal2 v<even>.2d, v<paired_left7>.4s, v<bank_slot26>.4s
    umlal v<even>.2d, v<paired_left7>.2s, v<bank_slot27>.2s
    umlal2 v<even>.2d, v<paired_left6>.4s, v<bank_slot27>.4s
    umlal v<even>.2d, v<paired_left6>.2s, v<bank_slot28>.2s
    umlal2 v<even>.2d, v<paired_left5>.4s, v<bank_slot28>.4s
    umlal v<even>.2d, v<paired_left5>.2s, v<bank_slot29>.2s
    umlal2 v<even>.2d, v<paired_left4>.4s, v<bank_slot29>.4s
    umlal v<even>.2d, v<paired_left4>.2s, v<bank_slot30>.2s
    umlal2 v<even>.2d, v<paired_left3>.4s, v<bank_slot30>.4s
    umlal v<even>.2d, v<paired_left3>.2s, v<bank_slot31>.2s
    umlal2 v<even>.2d, v<paired_left2>.4s, v<bank_slot31>.4s
    umlal v<even>.2d, v<paired_left2>.2s, v<paired_right_top>.2s
    umlal v<even>.2d, v<bank_slot18>.2s, v<scale>.2s
    usra v<even>.2d, v<odd>.2d, #30
    ext v<rotated>.16b, v<bank_slot26>.16b, v<bank_slot26>.16b, #8
    umull v<odd>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot27>.16b, v<bank_slot27>.16b, #8
    umlal2 v<odd>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot28>.16b, v<bank_slot28>.16b, #8
    umlal2 v<odd>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot29>.16b, v<bank_slot29>.16b, #8
    umlal2 v<odd>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot30>.16b, v<bank_slot30>.16b, #8
    umlal2 v<odd>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot31>.16b, v<bank_slot31>.16b, #8
    umlal2 v<odd>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<odd>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal2 v<odd>.2d, v<bank_slot18>.4s, v<scale>.4s
    usra v<odd>.2d, v<even>.2d, #30
    sli v<even>.2d, v<odd>.2d, #30
    sli v<bank_slot17>.2d, v<even>.2d, #24
    ushr v<bank_slot18>.2d, v<even>.2d, #40
    umull v<even>.2d, v<paired_left8>.2s, v<bank_slot27>.2s
    umlal2 v<even>.2d, v<paired_left7>.4s, v<bank_slot27>.4s
    umlal v<even>.2d, v<paired_left7>.2s, v<bank_slot28>.2s
    umlal2 v<even>.2d, v<paired_left6>.4s, v<bank_slot28>.4s
    umlal v<even>.2d, v<paired_left6>.2s, v<bank_slot29>.2s
    umlal2 v<even>.2d, v<paired_left5>.4s, v<bank_slot29>.4s
    umlal v<even>.2d, v<paired_left5>.2s, v<bank_slot30>.2s
    umlal2 v<even>.2d, v<paired_left4>.4s, v<bank_slot30>.4s
    umlal v<even>.2d, v<paired_left4>.2s, v<bank_slot31>.2s
    umlal2 v<even>.2d, v<paired_left3>.4s, v<bank_slot31>.4s
    umlal v<even>.2d, v<paired_left3>.2s, v<paired_right_top>.2s
    umlal v<even>.2d, v<bank_slot19>.2s, v<scale>.2s
    usra v<even>.2d, v<odd>.2d, #30
    ext v<rotated>.16b, v<bank_slot27>.16b, v<bank_slot27>.16b, #8
    umull v<odd>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot28>.16b, v<bank_slot28>.16b, #8
    umlal2 v<odd>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot29>.16b, v<bank_slot29>.16b, #8
    umlal2 v<odd>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot30>.16b, v<bank_slot30>.16b, #8
    umlal2 v<odd>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot31>.16b, v<bank_slot31>.16b, #8
    umlal2 v<odd>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<odd>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal2 v<odd>.2d, v<bank_slot19>.4s, v<scale>.4s
    usra v<odd>.2d, v<even>.2d, #30
    sli v<even>.2d, v<odd>.2d, #30
    sli v<bank_slot18>.2d, v<even>.2d, #20
    ushr v<bank_slot19>.2d, v<even>.2d, #44
    umull v<even>.2d, v<paired_left8>.2s, v<bank_slot28>.2s
    umlal2 v<even>.2d, v<paired_left7>.4s, v<bank_slot28>.4s
    umlal v<even>.2d, v<paired_left7>.2s, v<bank_slot29>.2s
    umlal2 v<even>.2d, v<paired_left6>.4s, v<bank_slot29>.4s
    umlal v<even>.2d, v<paired_left6>.2s, v<bank_slot30>.2s
    umlal2 v<even>.2d, v<paired_left5>.4s, v<bank_slot30>.4s
    umlal v<even>.2d, v<paired_left5>.2s, v<bank_slot31>.2s
    umlal2 v<even>.2d, v<paired_left4>.4s, v<bank_slot31>.4s
    umlal v<even>.2d, v<paired_left4>.2s, v<paired_right_top>.2s
    umlal v<even>.2d, v<bank_slot20>.2s, v<scale>.2s
    usra v<even>.2d, v<odd>.2d, #30
    ext v<rotated>.16b, v<bank_slot28>.16b, v<bank_slot28>.16b, #8
    umull v<odd>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot29>.16b, v<bank_slot29>.16b, #8
    umlal2 v<odd>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot30>.16b, v<bank_slot30>.16b, #8
    umlal2 v<odd>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot31>.16b, v<bank_slot31>.16b, #8
    umlal2 v<odd>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<odd>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal2 v<odd>.2d, v<bank_slot20>.4s, v<scale>.4s
    usra v<odd>.2d, v<even>.2d, #30
    sli v<even>.2d, v<odd>.2d, #30
    sli v<bank_slot19>.2d, v<even>.2d, #16
    ushr v<bank_slot20>.2d, v<even>.2d, #48
    umull v<even>.2d, v<paired_left8>.2s, v<bank_slot29>.2s
    umlal2 v<even>.2d, v<paired_left7>.4s, v<bank_slot29>.4s
    umlal v<even>.2d, v<paired_left7>.2s, v<bank_slot30>.2s
    umlal2 v<even>.2d, v<paired_left6>.4s, v<bank_slot30>.4s
    umlal v<even>.2d, v<paired_left6>.2s, v<bank_slot31>.2s
    umlal2 v<even>.2d, v<paired_left5>.4s, v<bank_slot31>.4s
    umlal v<even>.2d, v<paired_left5>.2s, v<paired_right_top>.2s
    umlal v<even>.2d, v<bank_slot21>.2s, v<scale>.2s
    usra v<even>.2d, v<odd>.2d, #30
    ext v<rotated>.16b, v<bank_slot29>.16b, v<bank_slot29>.16b, #8
    umull v<odd>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot30>.16b, v<bank_slot30>.16b, #8
    umlal2 v<odd>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot31>.16b, v<bank_slot31>.16b, #8
    umlal2 v<odd>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<odd>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal2 v<odd>.2d, v<bank_slot21>.4s, v<scale>.4s
    usra v<odd>.2d, v<even>.2d, #30
    sli v<even>.2d, v<odd>.2d, #30
    sli v<bank_slot20>.2d, v<even>.2d, #12
    ushr v<bank_slot21>.2d, v<even>.2d, #52
    umull v<even>.2d, v<paired_left8>.2s, v<bank_slot30>.2s
    umlal2 v<even>.2d, v<paired_left7>.4s, v<bank_slot30>.4s
    umlal v<even>.2d, v<paired_left7>.2s, v<bank_slot31>.2s
    umlal2 v<even>.2d, v<paired_left6>.4s, v<bank_slot31>.4s
    umlal v<even>.2d, v<paired_left6>.2s, v<paired_right_top>.2s
    umlal v<even>.2d, v<bank_slot22>.2s, v<scale>.2s
    usra v<even>.2d, v<odd>.2d, #30
    ext v<rotated>.16b, v<bank_slot30>.16b, v<bank_slot30>.16b, #8
    umull v<odd>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<bank_slot31>.16b, v<bank_slot31>.16b, #8
    umlal2 v<odd>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<odd>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal2 v<odd>.2d, v<bank_slot22>.4s, v<scale>.4s
    usra v<odd>.2d, v<even>.2d, #30
    sli v<even>.2d, v<odd>.2d, #30
    sli v<bank_slot21>.2d, v<even>.2d, #8
    ushr v<bank_slot22>.2d, v<even>.2d, #56
    umull v<even>.2d, v<paired_left8>.2s, v<bank_slot31>.2s
    umlal2 v<even>.2d, v<paired_left7>.4s, v<bank_slot31>.4s
    umlal v<even>.2d, v<paired_left7>.2s, v<paired_right_top>.2s
    umlal v<even>.2d, v<bank_slot23>.2s, v<scale>.2s
    usra v<even>.2d, v<odd>.2d, #30
    ext v<rotated>.16b, v<bank_slot31>.16b, v<bank_slot31>.16b, #8
    umull v<odd>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<odd>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal2 v<odd>.2d, v<bank_slot23>.4s, v<scale>.4s
    usra v<odd>.2d, v<even>.2d, #30
    sli v<even>.2d, v<odd>.2d, #30
    sli v<bank_slot22>.2d, v<even>.2d, #4
    umull v<even>.2d, v<paired_left8>.2s, v<paired_right_top>.2s
    usra v<even>.2d, v<odd>.2d, #30
    orr v<bank_slot23>.16b, v<even>.16b, v<even>.16b
    umov w<diagonal_low32>, v<bank_slot24>.s[1]
    mov x<delta_low32>, #0xf0000000
    subs x<complement_low32>, x<delta_low32>, x<diagonal_low32>
    and x<complement_low32>, x<complement_low32>, #0xffffffff
    mov x<delta_top>, #0x1b000000000000
    umov x<diagonal_word>, v<bank_slot16>.d[1]
    sbcs x<complement_word>, xzr, x<diagonal_word>
    ins v<bank_slot16>.d[1], x<complement_word>
    umov x<diagonal_word>, v<bank_slot17>.d[1]
    sbcs x<complement_word>, xzr, x<diagonal_word>
    ins v<bank_slot17>.d[1], x<complement_word>
    umov x<diagonal_word>, v<bank_slot18>.d[1]
    sbcs x<complement_word>, xzr, x<diagonal_word>
    ins v<bank_slot18>.d[1], x<complement_word>
    umov x<diagonal_word>, v<bank_slot19>.d[1]
    sbcs x<complement_word>, xzr, x<diagonal_word>
    ins v<bank_slot19>.d[1], x<complement_word>
    umov x<diagonal_word>, v<bank_slot20>.d[1]
    sbcs x<complement_word>, xzr, x<diagonal_word>
    ins v<bank_slot20>.d[1], x<complement_word>
    umov x<diagonal_word>, v<bank_slot21>.d[1]
    sbcs x<complement_word>, xzr, x<diagonal_word>
    ins v<bank_slot21>.d[1], x<complement_word>
    umov x<diagonal_word>, v<bank_slot22>.d[1]
    sbcs x<complement_word>, xzr, x<diagonal_word>
    ins v<bank_slot22>.d[1], x<complement_word>
    umov x<diagonal_word>, v<bank_slot23>.d[1]
    sbc x<complement_word>, x<delta_top>, x<diagonal_word>
    ins v<bank_slot23>.d[1], x<complement_word>
    umov w<raw_low32>, v<bank_slot24>.s[0]
    subs x<imag_low32>, x<complement_low32>, x<raw_low32>
    and x<imag_low32>, x<imag_low32>, #0xffffffff
    umov x<complement_word>, v<bank_slot16>.d[1]
    umov x<diagonal_word>, v<bank_slot16>.d[0]
    sbcs x<imag_difference0>, x<complement_word>, x<diagonal_word>
    umov x<complement_word>, v<bank_slot17>.d[1]
    umov x<diagonal_word>, v<bank_slot17>.d[0]
    sbcs x<imag_difference1>, x<complement_word>, x<diagonal_word>
    umov x<complement_word>, v<bank_slot18>.d[1]
    umov x<diagonal_word>, v<bank_slot18>.d[0]
    sbcs x<imag_difference2>, x<complement_word>, x<diagonal_word>
    umov x<complement_word>, v<bank_slot19>.d[1]
    umov x<diagonal_word>, v<bank_slot19>.d[0]
    sbcs x<imag_difference3>, x<complement_word>, x<diagonal_word>
    umov x<complement_word>, v<bank_slot20>.d[1]
    umov x<diagonal_word>, v<bank_slot20>.d[0]
    sbcs x<imag_difference4>, x<complement_word>, x<diagonal_word>
    umov x<complement_word>, v<bank_slot21>.d[1]
    umov x<diagonal_word>, v<bank_slot21>.d[0]
    sbcs x<imag_difference5>, x<complement_word>, x<diagonal_word>
    umov x<complement_word>, v<bank_slot22>.d[1]
    umov x<diagonal_word>, v<bank_slot22>.d[0]
    sbcs x<imag_difference6>, x<complement_word>, x<diagonal_word>
    umov x<complement_word>, v<bank_slot23>.d[1]
    umov x<diagonal_word>, v<bank_slot23>.d[0]
    sbc x<imag_difference7>, x<complement_word>, x<diagonal_word>
    mov x<low_radix>, #0x100000000
    mov x<rotation_scale>, #0x1b00000
    add x<rotation_low>, x<common_low32>, x<imag_low32>
    cmp x<rotation_low>, x<low_radix>
    and x<rotation_low>, x<rotation_low>, #0xffffffff
    adcs x<common_quotient0>, x<common_quotient0>, x<imag_difference0>
    adcs x<common_quotient1>, x<common_quotient1>, x<imag_difference1>
    adcs x<common_quotient2>, x<common_quotient2>, x<imag_difference2>
    adcs x<common_quotient3>, x<common_quotient3>, x<imag_difference3>
    adcs x<common_quotient4>, x<common_quotient4>, x<imag_difference4>
    adcs x<common_quotient5>, x<common_quotient5>, x<imag_difference5>
    adcs x<common_quotient6>, x<common_quotient6>, x<imag_difference6>
    adc x<common_quotient7>, x<common_quotient7>, x<imag_difference7>
    madd x<common_quotient7>, x<rotation_low>, x<rotation_scale>, x<common_quotient7>
    mov x<modulus_top_plus_one>, #0x1b0000000000000

    // If S >= 121597189939003392*2^448, subtract 121597189939003392*2^448. Otherwise restore X = S-1.
    cmp x<common_quotient7>, x<modulus_top_plus_one>
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    sbcs x<common_quotient0>, x<common_quotient0>, xzr
    sbcs x<common_quotient1>, x<common_quotient1>, xzr
    sbcs x<common_quotient2>, x<common_quotient2>, xzr
    sbcs x<common_quotient3>, x<common_quotient3>, xzr
    sbcs x<common_quotient4>, x<common_quotient4>, xzr
    sbcs x<common_quotient5>, x<common_quotient5>, xzr
    sbcs x<common_quotient6>, x<common_quotient6>, xzr
    sbc x<common_quotient7>, x<common_quotient7>, xzr
    sub x<common_quotient7>, x<common_quotient7>, x<top_correction>
    stp x<common_quotient0>, x<common_quotient1>, [x0, #64] // @slothy:writes=[field_buffers]
    stp x<common_quotient2>, x<common_quotient3>, [x0, #80] // @slothy:writes=[field_buffers]
    stp x<common_quotient4>, x<common_quotient5>, [x0, #96] // @slothy:writes=[field_buffers]
    stp x<common_quotient6>, x<common_quotient7>, [x0, #112] // @slothy:writes=[field_buffers]
    add x<rotation_low>, x<raw_low32>, x<complement_low32>
    cmp x<rotation_low>, x<low_radix>
    and x<rotation_low>, x<rotation_low>, #0xffffffff
    umov x<diagonal_word>, v<bank_slot16>.d[0]
    umov x<complement_word>, v<bank_slot16>.d[1]
    adcs x<real_quotient0>, x<diagonal_word>, x<complement_word>
    umov x<diagonal_word>, v<bank_slot17>.d[0]
    umov x<complement_word>, v<bank_slot17>.d[1]
    adcs x<real_quotient1>, x<diagonal_word>, x<complement_word>
    umov x<diagonal_word>, v<bank_slot18>.d[0]
    umov x<complement_word>, v<bank_slot18>.d[1]
    adcs x<real_quotient2>, x<diagonal_word>, x<complement_word>
    umov x<diagonal_word>, v<bank_slot19>.d[0]
    umov x<complement_word>, v<bank_slot19>.d[1]
    adcs x<real_quotient3>, x<diagonal_word>, x<complement_word>
    umov x<diagonal_word>, v<bank_slot20>.d[0]
    umov x<complement_word>, v<bank_slot20>.d[1]
    adcs x<real_quotient4>, x<diagonal_word>, x<complement_word>
    umov x<diagonal_word>, v<bank_slot21>.d[0]
    umov x<complement_word>, v<bank_slot21>.d[1]
    adcs x<real_quotient5>, x<diagonal_word>, x<complement_word>
    umov x<diagonal_word>, v<bank_slot22>.d[0]
    umov x<complement_word>, v<bank_slot22>.d[1]
    adcs x<real_quotient6>, x<diagonal_word>, x<complement_word>
    umov x<diagonal_word>, v<bank_slot23>.d[0]
    umov x<complement_word>, v<bank_slot23>.d[1]
    adc x<real_quotient7>, x<diagonal_word>, x<complement_word>
    madd x<real_quotient7>, x<rotation_low>, x<rotation_scale>, x<real_quotient7>
    mov x<modulus_top_plus_one>, #0x1b0000000000000

    // If S >= 121597189939003392*2^448, subtract 121597189939003392*2^448. Otherwise restore X = S-1.
    cmp x<real_quotient7>, x<modulus_top_plus_one>
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    sbcs x<real_quotient0>, x<real_quotient0>, xzr
    sbcs x<real_quotient1>, x<real_quotient1>, xzr
    sbcs x<real_quotient2>, x<real_quotient2>, xzr
    sbcs x<real_quotient3>, x<real_quotient3>, xzr
    sbcs x<real_quotient4>, x<real_quotient4>, xzr
    sbcs x<real_quotient5>, x<real_quotient5>, xzr
    sbcs x<real_quotient6>, x<real_quotient6>, xzr
    sbc x<real_quotient7>, x<real_quotient7>, xzr
    sub x<real_quotient7>, x<real_quotient7>, x<top_correction>
    stp x<real_quotient0>, x<real_quotient1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<real_quotient2>, x<real_quotient3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<real_quotient4>, x<real_quotient5>, [x0, #32] // @slothy:writes=[field_buffers]
    stp x<real_quotient6>, x<real_quotient7>, [x0, #48] // @slothy:writes=[field_buffers]
slothy_zone0_end:
    add x0, x0, #128
    add x1, x1, #128
    add x2, x2, #128
    subs x30, x30, #1
    b.ne .Lfp2_mul4_loop
    ldr x30, [sp, #144]
    ldp d14, d15, [sp, #128]
    ldp d12, d13, [sp, #112]
    ldp d10, d11, [sp, #96]
    ldp d8, d9, [sp, #80]
    ldp x27, x28, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #160
    ret
.size fe27t2p500m1_xp2a1_montmul4_ulazy2p_ucano, .-fe27t2p500m1_xp2a1_montmul4_ulazy2p_ucano
.section .note.GNU-stack,"",%progbits
