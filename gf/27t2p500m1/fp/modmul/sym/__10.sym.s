// @id: gf_fp_27t2p500m1_modmul__10
// @tags: fp, neon, radix30, canonical, fmov-pack, mixed-halves
// @parent: gf_fp_27t2p500m1_modmul__6
// @note: Multiply the two 256-bit Karatsuba diagonals in separate NEON lanes while integer rows form the scalar difference product.

// x0 = out, x1 = a, x2 = b. Operands and results are canonical.
.text
.p2align 6
.global fe27t2p500m1_mul
.type fe27t2p500m1_mul, %function
fe27t2p500m1_mul:
    stp x19, x20, [sp, #-96]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp d8, d9, [sp, #64]
    stp d10, d11, [sp, #80]
slothy_zone0_begin:
    // Split each binary operand at bit 256. The signed middle uses the integer multiplier.
    ldp x<half_low0>, x<half_low1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<half_low2>, x<half_low3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<half_high0>, x<half_high1>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<half_high2>, x<half_high3>, [x1, #48] // @slothy:reads=[field_buffers]
    subs x<delta_a0>, x<half_low0>, x<half_high0>
    sbcs x<delta_a1>, x<half_low1>, x<half_high1>
    sbcs x<delta_a2>, x<half_low2>, x<half_high2>
    sbcs x<delta_a3>, x<half_low3>, x<half_high3>
    csetm x<delta_a_sign>, cc
    eor x<delta_a0>, x<delta_a0>, x<delta_a_sign>
    eor x<delta_a1>, x<delta_a1>, x<delta_a_sign>
    eor x<delta_a2>, x<delta_a2>, x<delta_a_sign>
    eor x<delta_a3>, x<delta_a3>, x<delta_a_sign>
    cmp x<delta_a_sign>, #1
    adcs x<delta_a0>, x<delta_a0>, xzr
    adcs x<delta_a1>, x<delta_a1>, xzr
    adcs x<delta_a2>, x<delta_a2>, xzr
    adc x<delta_a3>, x<delta_a3>, xzr
    ldp x<half_low0>, x<half_low1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<half_low2>, x<half_low3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<half_high0>, x<half_high1>, [x2, #32] // @slothy:reads=[field_buffers]
    ldp x<half_high2>, x<half_high3>, [x2, #48] // @slothy:reads=[field_buffers]
    subs x<delta_b0>, x<half_low0>, x<half_high0>
    sbcs x<delta_b1>, x<half_low1>, x<half_high1>
    sbcs x<delta_b2>, x<half_low2>, x<half_high2>
    sbcs x<delta_b3>, x<half_low3>, x<half_high3>
    csetm x<delta_b_sign>, cc
    eor x<delta_b0>, x<delta_b0>, x<delta_b_sign>
    eor x<delta_b1>, x<delta_b1>, x<delta_b_sign>
    eor x<delta_b2>, x<delta_b2>, x<delta_b_sign>
    eor x<delta_b3>, x<delta_b3>, x<delta_b_sign>
    cmp x<delta_b_sign>, #1
    adcs x<delta_b0>, x<delta_b0>, xzr
    adcs x<delta_b1>, x<delta_b1>, xzr
    adcs x<delta_b2>, x<delta_b2>, xzr
    adc x<delta_b3>, x<delta_b3>, xzr
    eon x<negate>, x<delta_a_sign>, x<delta_b_sign>
    movi v<radix_mask>.16b, #255
    ushr v<radix_mask>.4s, v<radix_mask>.4s, #2
    movi v<zero>.16b, #0
    movi v<mask64>.16b, #255
    ushr v<mask64>.2d, v<mask64>.2d, #34
    ldp q<raw0>, q<raw1>, [x1, #0] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<raw0>.16b, v<raw0>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<raw0>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<lo0>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v<raw0>.16b, v<raw1>.16b, #15
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<lo1>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<lo2>.16b, v<raw1>.16b, v<zero>.16b, #14
    ldp q<raw0>, q<raw1>, [x1, #32] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<raw0>.16b, v<raw0>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<raw0>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<hi0>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v<raw0>.16b, v<raw1>.16b, #15
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<hi1>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<hi2>.16b, v<raw1>.16b, v<zero>.16b, #14
    zip1 v<a0>.4s, v<lo0>.4s, v<hi0>.4s
    zip2 v<a1>.4s, v<lo0>.4s, v<hi0>.4s
    zip1 v<a2>.4s, v<lo1>.4s, v<hi1>.4s
    zip2 v<a3>.4s, v<lo1>.4s, v<hi1>.4s
    zip1 v<a4>.4s, v<lo2>.4s, v<hi2>.4s
    ldp q<raw0>, q<raw1>, [x2, #0] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<raw0>.16b, v<raw0>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<raw0>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<lo0>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v<raw0>.16b, v<raw1>.16b, #15
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<lo1>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<lo2>.16b, v<raw1>.16b, v<zero>.16b, #14
    ldp q<raw0>, q<raw1>, [x2, #32] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<raw0>.16b, v<raw0>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<raw0>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<hi0>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v<raw0>.16b, v<raw1>.16b, #15
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<hi1>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<hi2>.16b, v<raw1>.16b, v<zero>.16b, #14
    zip1 v<b0>.4s, v<lo0>.4s, v<hi0>.4s
    zip2 v<b1>.4s, v<lo0>.4s, v<hi0>.4s
    zip1 v<b2>.4s, v<lo1>.4s, v<hi1>.4s
    zip2 v<b3>.4s, v<lo1>.4s, v<hi1>.4s
    zip1 v<b4>.4s, v<lo2>.4s, v<hi2>.4s
    ext v<swap0>.16b, v<a0>.16b, v<a0>.16b, #8
    ext v<swap1>.16b, v<a1>.16b, v<a1>.16b, #8
    ext v<swap2>.16b, v<a2>.16b, v<a2>.16b, #8
    ext v<swap3>.16b, v<a3>.16b, v<a3>.16b, #8
    ext v<swap4>.16b, v<a4>.16b, v<a4>.16b, #8

    // Product row 0, shifted by 0 bits.
    mul x<middle0>, x<delta_a0>, x<delta_b0>
    umulh x<row_high0>, x<delta_a0>, x<delta_b0>
    mul x<middle1>, x<delta_a0>, x<delta_b1>
    umulh x<row_high1>, x<delta_a0>, x<delta_b1>
    mul x<middle2>, x<delta_a0>, x<delta_b2>
    umulh x<row_high2>, x<delta_a0>, x<delta_b2>
    mul x<middle3>, x<delta_a0>, x<delta_b3>
    umulh x<row_high3>, x<delta_a0>, x<delta_b3>
    adds x<middle1>, x<middle1>, x<row_high0>
    adcs x<middle2>, x<middle2>, x<row_high1>
    adcs x<middle3>, x<middle3>, x<row_high2>
    adc x<middle4>, x<row_high3>, xzr
    umull v<coefficient>.2d, v<a0>.2s, v<b0>.2s
    ushr v<vector_carry>.2d, v<coefficient>.2d, #30
    and v<diagonal0>.16b, v<coefficient>.16b, v<mask64>.16b
    umull v<coefficient>.2d, v<swap0>.2s, v<b0>.2s
    umlal2 v<coefficient>.2d, v<swap0>.4s, v<b0>.4s
    add v<coefficient>.2d, v<coefficient>.2d, v<vector_carry>.2d
    ushr v<vector_carry>.2d, v<coefficient>.2d, #30
    and v<digit_pair>.16b, v<coefficient>.16b, v<mask64>.16b
    sli v<diagonal0>.2d, v<digit_pair>.2d, #30
    umull v<coefficient>.2d, v<a1>.2s, v<b0>.2s
    umlal2 v<coefficient>.2d, v<a0>.4s, v<b0>.4s
    umlal v<coefficient>.2d, v<a0>.2s, v<b1>.2s
    add v<coefficient>.2d, v<coefficient>.2d, v<vector_carry>.2d
    ushr v<vector_carry>.2d, v<coefficient>.2d, #30
    and v<digit_pair>.16b, v<coefficient>.16b, v<mask64>.16b
    sli v<diagonal0>.2d, v<digit_pair>.2d, #60
    ushr v<diagonal1>.2d, v<digit_pair>.2d, #4
    umull v<coefficient>.2d, v<swap1>.2s, v<b0>.2s
    umlal2 v<coefficient>.2d, v<swap1>.4s, v<b0>.4s
    umlal v<coefficient>.2d, v<swap0>.2s, v<b1>.2s
    umlal2 v<coefficient>.2d, v<swap0>.4s, v<b1>.4s
    add v<coefficient>.2d, v<coefficient>.2d, v<vector_carry>.2d
    ushr v<vector_carry>.2d, v<coefficient>.2d, #30
    and v<digit_pair>.16b, v<coefficient>.16b, v<mask64>.16b
    sli v<diagonal1>.2d, v<digit_pair>.2d, #26

    // Product row 1, shifted by 64 bits.
    mul x<row_low>, x<delta_a1>, x<delta_b0>
    umulh x<row_high0>, x<delta_a1>, x<delta_b0>
    adds x<middle1>, x<middle1>, x<row_low>
    mul x<row_low>, x<delta_a1>, x<delta_b1>
    umulh x<row_high1>, x<delta_a1>, x<delta_b1>
    adcs x<middle2>, x<middle2>, x<row_low>
    mul x<row_low>, x<delta_a1>, x<delta_b2>
    umulh x<row_high2>, x<delta_a1>, x<delta_b2>
    adcs x<middle3>, x<middle3>, x<row_low>
    mul x<row_low>, x<delta_a1>, x<delta_b3>
    umulh x<row_high3>, x<delta_a1>, x<delta_b3>
    adcs x<middle4>, x<middle4>, x<row_low>
    adc x<middle5>, xzr, xzr
    adds x<middle2>, x<middle2>, x<row_high0>
    adcs x<middle3>, x<middle3>, x<row_high1>
    adcs x<middle4>, x<middle4>, x<row_high2>
    adc x<middle5>, x<middle5>, x<row_high3>
    umull v<coefficient>.2d, v<a2>.2s, v<b0>.2s
    umlal2 v<coefficient>.2d, v<a1>.4s, v<b0>.4s
    umlal v<coefficient>.2d, v<a1>.2s, v<b1>.2s
    umlal2 v<coefficient>.2d, v<a0>.4s, v<b1>.4s
    umlal v<coefficient>.2d, v<a0>.2s, v<b2>.2s
    add v<coefficient>.2d, v<coefficient>.2d, v<vector_carry>.2d
    ushr v<vector_carry>.2d, v<coefficient>.2d, #30
    and v<digit_pair>.16b, v<coefficient>.16b, v<mask64>.16b
    sli v<diagonal1>.2d, v<digit_pair>.2d, #56
    ushr v<diagonal2>.2d, v<digit_pair>.2d, #8
    umull v<coefficient>.2d, v<swap2>.2s, v<b0>.2s
    umlal2 v<coefficient>.2d, v<swap2>.4s, v<b0>.4s
    umlal v<coefficient>.2d, v<swap1>.2s, v<b1>.2s
    umlal2 v<coefficient>.2d, v<swap1>.4s, v<b1>.4s
    umlal v<coefficient>.2d, v<swap0>.2s, v<b2>.2s
    umlal2 v<coefficient>.2d, v<swap0>.4s, v<b2>.4s
    add v<coefficient>.2d, v<coefficient>.2d, v<vector_carry>.2d
    ushr v<vector_carry>.2d, v<coefficient>.2d, #30
    and v<digit_pair>.16b, v<coefficient>.16b, v<mask64>.16b
    sli v<diagonal2>.2d, v<digit_pair>.2d, #22
    umull v<coefficient>.2d, v<a3>.2s, v<b0>.2s
    umlal2 v<coefficient>.2d, v<a2>.4s, v<b0>.4s
    umlal v<coefficient>.2d, v<a2>.2s, v<b1>.2s
    umlal2 v<coefficient>.2d, v<a1>.4s, v<b1>.4s
    umlal v<coefficient>.2d, v<a1>.2s, v<b2>.2s
    umlal2 v<coefficient>.2d, v<a0>.4s, v<b2>.4s
    umlal v<coefficient>.2d, v<a0>.2s, v<b3>.2s
    add v<coefficient>.2d, v<coefficient>.2d, v<vector_carry>.2d
    ushr v<vector_carry>.2d, v<coefficient>.2d, #30
    and v<digit_pair>.16b, v<coefficient>.16b, v<mask64>.16b
    sli v<diagonal2>.2d, v<digit_pair>.2d, #52
    ushr v<diagonal3>.2d, v<digit_pair>.2d, #12
    umull v<coefficient>.2d, v<swap3>.2s, v<b0>.2s
    umlal2 v<coefficient>.2d, v<swap3>.4s, v<b0>.4s
    umlal v<coefficient>.2d, v<swap2>.2s, v<b1>.2s
    umlal2 v<coefficient>.2d, v<swap2>.4s, v<b1>.4s
    umlal v<coefficient>.2d, v<swap1>.2s, v<b2>.2s
    umlal2 v<coefficient>.2d, v<swap1>.4s, v<b2>.4s
    umlal v<coefficient>.2d, v<swap0>.2s, v<b3>.2s
    umlal2 v<coefficient>.2d, v<swap0>.4s, v<b3>.4s
    add v<coefficient>.2d, v<coefficient>.2d, v<vector_carry>.2d
    ushr v<vector_carry>.2d, v<coefficient>.2d, #30
    and v<digit_pair>.16b, v<coefficient>.16b, v<mask64>.16b
    sli v<diagonal3>.2d, v<digit_pair>.2d, #18

    // Product row 2, shifted by 128 bits.
    mul x<row_low>, x<delta_a2>, x<delta_b0>
    umulh x<row_high0>, x<delta_a2>, x<delta_b0>
    adds x<middle2>, x<middle2>, x<row_low>
    mul x<row_low>, x<delta_a2>, x<delta_b1>
    umulh x<row_high1>, x<delta_a2>, x<delta_b1>
    adcs x<middle3>, x<middle3>, x<row_low>
    mul x<row_low>, x<delta_a2>, x<delta_b2>
    umulh x<row_high2>, x<delta_a2>, x<delta_b2>
    adcs x<middle4>, x<middle4>, x<row_low>
    mul x<row_low>, x<delta_a2>, x<delta_b3>
    umulh x<row_high3>, x<delta_a2>, x<delta_b3>
    adcs x<middle5>, x<middle5>, x<row_low>
    adc x<middle6>, xzr, xzr
    adds x<middle3>, x<middle3>, x<row_high0>
    adcs x<middle4>, x<middle4>, x<row_high1>
    adcs x<middle5>, x<middle5>, x<row_high2>
    adc x<middle6>, x<middle6>, x<row_high3>
    umull v<coefficient>.2d, v<a4>.2s, v<b0>.2s
    umlal2 v<coefficient>.2d, v<a3>.4s, v<b0>.4s
    umlal v<coefficient>.2d, v<a3>.2s, v<b1>.2s
    umlal2 v<coefficient>.2d, v<a2>.4s, v<b1>.4s
    umlal v<coefficient>.2d, v<a2>.2s, v<b2>.2s
    umlal2 v<coefficient>.2d, v<a1>.4s, v<b2>.4s
    umlal v<coefficient>.2d, v<a1>.2s, v<b3>.2s
    umlal2 v<coefficient>.2d, v<a0>.4s, v<b3>.4s
    umlal v<coefficient>.2d, v<a0>.2s, v<b4>.2s
    add v<coefficient>.2d, v<coefficient>.2d, v<vector_carry>.2d
    ushr v<vector_carry>.2d, v<coefficient>.2d, #30
    and v<digit_pair>.16b, v<coefficient>.16b, v<mask64>.16b
    sli v<diagonal3>.2d, v<digit_pair>.2d, #48
    ushr v<diagonal4>.2d, v<digit_pair>.2d, #16
    umull2 v<coefficient>.2d, v<swap4>.4s, v<b0>.4s
    umlal v<coefficient>.2d, v<swap3>.2s, v<b1>.2s
    umlal2 v<coefficient>.2d, v<swap3>.4s, v<b1>.4s
    umlal v<coefficient>.2d, v<swap2>.2s, v<b2>.2s
    umlal2 v<coefficient>.2d, v<swap2>.4s, v<b2>.4s
    umlal v<coefficient>.2d, v<swap1>.2s, v<b3>.2s
    umlal2 v<coefficient>.2d, v<swap1>.4s, v<b3>.4s
    umlal v<coefficient>.2d, v<swap0>.2s, v<b4>.2s
    add v<coefficient>.2d, v<coefficient>.2d, v<vector_carry>.2d
    ushr v<vector_carry>.2d, v<coefficient>.2d, #30
    and v<digit_pair>.16b, v<coefficient>.16b, v<mask64>.16b
    sli v<diagonal4>.2d, v<digit_pair>.2d, #14
    umull v<coefficient>.2d, v<a4>.2s, v<b1>.2s
    umlal2 v<coefficient>.2d, v<a3>.4s, v<b1>.4s
    umlal v<coefficient>.2d, v<a3>.2s, v<b2>.2s
    umlal2 v<coefficient>.2d, v<a2>.4s, v<b2>.4s
    umlal v<coefficient>.2d, v<a2>.2s, v<b3>.2s
    umlal2 v<coefficient>.2d, v<a1>.4s, v<b3>.4s
    umlal v<coefficient>.2d, v<a1>.2s, v<b4>.2s
    add v<coefficient>.2d, v<coefficient>.2d, v<vector_carry>.2d
    ushr v<vector_carry>.2d, v<coefficient>.2d, #30
    and v<digit_pair>.16b, v<coefficient>.16b, v<mask64>.16b
    sli v<diagonal4>.2d, v<digit_pair>.2d, #44
    ushr v<diagonal5>.2d, v<digit_pair>.2d, #20
    umull2 v<coefficient>.2d, v<swap4>.4s, v<b1>.4s
    umlal v<coefficient>.2d, v<swap3>.2s, v<b2>.2s
    umlal2 v<coefficient>.2d, v<swap3>.4s, v<b2>.4s
    umlal v<coefficient>.2d, v<swap2>.2s, v<b3>.2s
    umlal2 v<coefficient>.2d, v<swap2>.4s, v<b3>.4s
    umlal v<coefficient>.2d, v<swap1>.2s, v<b4>.2s
    add v<coefficient>.2d, v<coefficient>.2d, v<vector_carry>.2d
    ushr v<vector_carry>.2d, v<coefficient>.2d, #30
    and v<digit_pair>.16b, v<coefficient>.16b, v<mask64>.16b
    sli v<diagonal5>.2d, v<digit_pair>.2d, #10

    // Product row 3, shifted by 192 bits.
    mul x<row_low>, x<delta_a3>, x<delta_b0>
    umulh x<row_high0>, x<delta_a3>, x<delta_b0>
    adds x<middle3>, x<middle3>, x<row_low>
    mul x<row_low>, x<delta_a3>, x<delta_b1>
    umulh x<row_high1>, x<delta_a3>, x<delta_b1>
    adcs x<middle4>, x<middle4>, x<row_low>
    mul x<row_low>, x<delta_a3>, x<delta_b2>
    umulh x<row_high2>, x<delta_a3>, x<delta_b2>
    adcs x<middle5>, x<middle5>, x<row_low>
    mul x<row_low>, x<delta_a3>, x<delta_b3>
    umulh x<row_high3>, x<delta_a3>, x<delta_b3>
    adcs x<middle6>, x<middle6>, x<row_low>
    adc x<middle7>, xzr, xzr
    adds x<middle4>, x<middle4>, x<row_high0>
    adcs x<middle5>, x<middle5>, x<row_high1>
    adcs x<middle6>, x<middle6>, x<row_high2>
    adc x<middle7>, x<middle7>, x<row_high3>
    umull v<coefficient>.2d, v<a4>.2s, v<b2>.2s
    umlal2 v<coefficient>.2d, v<a3>.4s, v<b2>.4s
    umlal v<coefficient>.2d, v<a3>.2s, v<b3>.2s
    umlal2 v<coefficient>.2d, v<a2>.4s, v<b3>.4s
    umlal v<coefficient>.2d, v<a2>.2s, v<b4>.2s
    add v<coefficient>.2d, v<coefficient>.2d, v<vector_carry>.2d
    ushr v<vector_carry>.2d, v<coefficient>.2d, #30
    and v<digit_pair>.16b, v<coefficient>.16b, v<mask64>.16b
    sli v<diagonal5>.2d, v<digit_pair>.2d, #40
    ushr v<diagonal6>.2d, v<digit_pair>.2d, #24
    umull2 v<coefficient>.2d, v<swap4>.4s, v<b2>.4s
    umlal v<coefficient>.2d, v<swap3>.2s, v<b3>.2s
    umlal2 v<coefficient>.2d, v<swap3>.4s, v<b3>.4s
    umlal v<coefficient>.2d, v<swap2>.2s, v<b4>.2s
    add v<coefficient>.2d, v<coefficient>.2d, v<vector_carry>.2d
    ushr v<vector_carry>.2d, v<coefficient>.2d, #30
    and v<digit_pair>.16b, v<coefficient>.16b, v<mask64>.16b
    sli v<diagonal6>.2d, v<digit_pair>.2d, #6
    umull v<coefficient>.2d, v<a4>.2s, v<b3>.2s
    umlal2 v<coefficient>.2d, v<a3>.4s, v<b3>.4s
    umlal v<coefficient>.2d, v<a3>.2s, v<b4>.2s
    add v<coefficient>.2d, v<coefficient>.2d, v<vector_carry>.2d
    ushr v<vector_carry>.2d, v<coefficient>.2d, #30
    and v<digit_pair>.16b, v<coefficient>.16b, v<mask64>.16b
    sli v<diagonal6>.2d, v<digit_pair>.2d, #36
    ushr v<diagonal7>.2d, v<digit_pair>.2d, #28
    umull2 v<coefficient>.2d, v<swap4>.4s, v<b3>.4s
    umlal v<coefficient>.2d, v<swap3>.2s, v<b4>.2s
    add v<coefficient>.2d, v<coefficient>.2d, v<vector_carry>.2d
    ushr v<vector_carry>.2d, v<coefficient>.2d, #30
    and v<digit_pair>.16b, v<coefficient>.16b, v<mask64>.16b
    sli v<diagonal7>.2d, v<digit_pair>.2d, #2
    umull v<coefficient>.2d, v<a4>.2s, v<b4>.2s
    add v<coefficient>.2d, v<coefficient>.2d, v<vector_carry>.2d
    sli v<diagonal7>.2d, v<coefficient>.2d, #32

    // The middle coefficient is below 2^506, so eight-word modular recombination is exact.
    eor x<middle0>, x<middle0>, x<negate>
    eor x<middle1>, x<middle1>, x<negate>
    eor x<middle2>, x<middle2>, x<negate>
    eor x<middle3>, x<middle3>, x<negate>
    eor x<middle4>, x<middle4>, x<negate>
    eor x<middle5>, x<middle5>, x<negate>
    eor x<middle6>, x<middle6>, x<negate>
    eor x<middle7>, x<middle7>, x<negate>
    cmp x<negate>, #1
    umov x<term>, v<diagonal0>.d[0]
    adcs x<middle0>, x<middle0>, x<term>
    umov x<term>, v<diagonal1>.d[0]
    adcs x<middle1>, x<middle1>, x<term>
    umov x<term>, v<diagonal2>.d[0]
    adcs x<middle2>, x<middle2>, x<term>
    umov x<term>, v<diagonal3>.d[0]
    adcs x<middle3>, x<middle3>, x<term>
    umov x<term>, v<diagonal4>.d[0]
    adcs x<middle4>, x<middle4>, x<term>
    umov x<term>, v<diagonal5>.d[0]
    adcs x<middle5>, x<middle5>, x<term>
    umov x<term>, v<diagonal6>.d[0]
    adcs x<middle6>, x<middle6>, x<term>
    umov x<term>, v<diagonal7>.d[0]
    adc x<middle7>, x<middle7>, x<term>
    umov x<term>, v<diagonal0>.d[1]
    adds x<middle0>, x<middle0>, x<term>
    umov x<term>, v<diagonal1>.d[1]
    adcs x<middle1>, x<middle1>, x<term>
    umov x<term>, v<diagonal2>.d[1]
    adcs x<middle2>, x<middle2>, x<term>
    umov x<term>, v<diagonal3>.d[1]
    adcs x<middle3>, x<middle3>, x<term>
    umov x<term>, v<diagonal4>.d[1]
    adcs x<middle4>, x<middle4>, x<term>
    umov x<term>, v<diagonal5>.d[1]
    adcs x<middle5>, x<middle5>, x<term>
    umov x<term>, v<diagonal6>.d[1]
    adcs x<middle6>, x<middle6>, x<term>
    umov x<term>, v<diagonal7>.d[1]
    adc x<middle7>, x<middle7>, x<term>
    umov x<term>, v<diagonal4>.d[0]
    adds x<product4>, x<term>, x<middle0>
    umov x<term>, v<diagonal5>.d[0]
    adcs x<product5>, x<term>, x<middle1>
    umov x<term>, v<diagonal6>.d[0]
    adcs x<product6>, x<term>, x<middle2>
    umov x<term>, v<diagonal7>.d[0]
    adcs x<product7>, x<term>, x<middle3>
    umov x<term>, v<diagonal0>.d[1]
    adcs x<product8>, x<term>, x<middle4>
    umov x<term>, v<diagonal1>.d[1]
    adcs x<product9>, x<term>, x<middle5>
    umov x<term>, v<diagonal2>.d[1]
    adcs x<product10>, x<term>, x<middle6>
    umov x<term>, v<diagonal3>.d[1]
    adcs x<product11>, x<term>, x<middle7>
    umov x<term>, v<diagonal4>.d[1]
    adcs x<product12>, x<term>, xzr
    umov x<term>, v<diagonal5>.d[1]
    adcs x<product13>, x<term>, xzr
    umov x<term>, v<diagonal6>.d[1]
    adcs x<product14>, x<term>, xzr
    umov x<term>, v<diagonal7>.d[1]
    adc x<product15>, x<term>, xzr
    umov x<product0>, v<diagonal0>.d[0]
    umov x<product1>, v<diagonal1>.d[0]
    umov x<product2>, v<diagonal2>.d[0]
    umov x<product3>, v<diagonal3>.d[0]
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
    // Form F+1. Its top limb alone decides the canonical correction.
    cmp x<product0>, x<product0>
    adcs x<product0>, x<product0>, x<quotient0>
    adcs x<product1>, x<product1>, x<quotient1>
    adcs x<product2>, x<product2>, x<quotient2>
    adcs x<product3>, x<product3>, x<quotient3>
    adcs x<product4>, x<product4>, x<quotient4>
    adcs x<product5>, x<product5>, x<quotient5>
    adcs x<product6>, x<product6>, x<quotient6>
    adc x<product7>, x<product7>, x<quotient7>
    mov x<modulus_top>, #0x1b0000000000000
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
slothy_zone0_end:

    ldp d10, d11, [sp, #80]
    ldp d8, d9, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #96
    ret
.size fe27t2p500m1_mul, .-fe27t2p500m1_mul
.section .note.GNU-stack,"",%progbits
