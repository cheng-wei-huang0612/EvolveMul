// @id: gf_fp2_4x_17t2p664m1_xp2a1_montmul_ulazy2p_ucano__9
// @tags: fp2, batch4, montgomery, ulazy2p-ucano, recursive-leaves, fmov-pack
// @parent: gf_fp2_4x_17t2p664m1_xp2a1_montmul_ulazy2p_ucano__8
// @note: Two products per loop iteration. Address far input windows with a region-local slot base. Pass both native half sums and all twelve paired SIMD digit vectors across each in-body slot boundary. Use a three-product 128-bit low block in each classic Gauss product's 192-bit scalar leaves, merging conditional negation with the first diagonal sum.

// x0 = out, x1 = a, x2 = b. Each buffer contains four consecutive Fp2 elements. Eleven little-endian words per coefficient, inputs in [0,2p), outputs in [0,p), R = 2^704.
.text
.p2align 6
.global fe17t2p664m1_xp2a1_montmul4_ulazy2p_ucano
.type fe17t2p664m1_xp2a1_montmul4_ulazy2p_ucano, %function
fe17t2p664m1_xp2a1_montmul4_ulazy2p_ucano:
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
    mov x30, #2
.Lfp2_mul4_loop:
slothy_zone0_begin:
    ldp x<native0>, x<native1>, [x1, #0] // @slothy:reads=[batch_word0,batch_word1]
    ldp x<native2>, x<native3>, [x1, #16] // @slothy:reads=[batch_word2,batch_word3]
    ldp x<native4>, x<native5>, [x1, #32] // @slothy:reads=[batch_word4,batch_word5]
    ldp x<native6>, x<native7>, [x1, #48] // @slothy:reads=[batch_word6,batch_word7]
    ldp x<native8>, x<native9>, [x1, #64] // @slothy:reads=[batch_word8,batch_word9]
    ldr x<native10>, [x1, #80] // @slothy:reads=[batch_word10]
    extr x<upper>, x<native6>, x<native5>, #12
    adds x<left_sum0>, x<native0>, x<upper>
    extr x<upper>, x<native7>, x<native6>, #12
    adcs x<left_sum1>, x<native1>, x<upper>
    extr x<upper>, x<native8>, x<native7>, #12
    adcs x<left_sum2>, x<native2>, x<upper>
    extr x<upper>, x<native9>, x<native8>, #12
    adcs x<left_sum3>, x<native3>, x<upper>
    extr x<upper>, x<native10>, x<native9>, #12
    adcs x<left_sum4>, x<native4>, x<upper>
    lsr x<upper>, x<native10>, #12
    and x<lower>, x<native5>, #0xfff
    adc x<left_sum5>, x<lower>, x<upper>
    mov x<mask28>, #0xfffffff
    dup v<digit_mask>.4s, w<mask28>
    ldr d<slo>, [x1, #0] // @slothy:reads=[batch_word0]
    ldr d<shi>, [x1, #41] // @slothy:reads=[batch_word5,batch_word6]
    ushr v<shi>.2d, v<shi>.2d, #4
    zip1 v<slices>.2d, v<slo>.2d, v<shi>.2d
    ushr v<upper_digits>.2d, v<slices>.2d, #28
    uzp1 v<ga0>.4s, v<slices>.4s, v<upper_digits>.4s
    and v<ga0>.16b, v<ga0>.16b, v<digit_mask>.16b
    ldr d<slo>, [x1, #7] // @slothy:reads=[batch_word0,batch_word1]
    ldr d<shi>, [x1, #48] // @slothy:reads=[batch_word6]
    ushr v<shi>.2d, v<shi>.2d, #4
    zip1 v<slices>.2d, v<slo>.2d, v<shi>.2d
    ushr v<upper_digits>.2d, v<slices>.2d, #28
    uzp1 v<ga1>.4s, v<slices>.4s, v<upper_digits>.4s
    and v<ga1>.16b, v<ga1>.16b, v<digit_mask>.16b
    ldr d<slo>, [x1, #14] // @slothy:reads=[batch_word1,batch_word2]
    ldr d<shi>, [x1, #55] // @slothy:reads=[batch_word6,batch_word7]
    ushr v<shi>.2d, v<shi>.2d, #4
    zip1 v<slices>.2d, v<slo>.2d, v<shi>.2d
    ushr v<upper_digits>.2d, v<slices>.2d, #28
    uzp1 v<ga2>.4s, v<slices>.4s, v<upper_digits>.4s
    and v<ga2>.16b, v<ga2>.16b, v<digit_mask>.16b
    ldr d<slo>, [x1, #21] // @slothy:reads=[batch_word2,batch_word3]
    ldr d<shi>, [x1, #62] // @slothy:reads=[batch_word7,batch_word8]
    ushr v<shi>.2d, v<shi>.2d, #4
    zip1 v<slices>.2d, v<slo>.2d, v<shi>.2d
    ushr v<upper_digits>.2d, v<slices>.2d, #28
    uzp1 v<ga3>.4s, v<slices>.4s, v<upper_digits>.4s
    and v<ga3>.16b, v<ga3>.16b, v<digit_mask>.16b
    ldr d<slo>, [x1, #28] // @slothy:reads=[batch_word3,batch_word4]
    ldr d<shi>, [x1, #69] // @slothy:reads=[batch_word8,batch_word9]
    ushr v<shi>.2d, v<shi>.2d, #4
    zip1 v<slices>.2d, v<slo>.2d, v<shi>.2d
    ushr v<upper_digits>.2d, v<slices>.2d, #28
    uzp1 v<ga4>.4s, v<slices>.4s, v<upper_digits>.4s
    and v<ga4>.16b, v<ga4>.16b, v<digit_mask>.16b
    ldr d<slo>, [x1, #35] // @slothy:reads=[batch_word4,batch_word5]
    ldr d<shi>, [x1, #76] // @slothy:reads=[batch_word9,batch_word10]
    ushr v<shi>.2d, v<shi>.2d, #4
    zip1 v<slices>.2d, v<slo>.2d, v<shi>.2d
    ushr v<upper_digits>.2d, v<slices>.2d, #28
    uzp1 v<ga5>.4s, v<slices>.4s, v<upper_digits>.4s
    mov x<mask24>, #0xffffff
    ins v<digit_mask>.s[2], w<mask24>
    mov x<mask31>, #0x7fffffff
    ins v<digit_mask>.s[3], w<mask31>
    and v<ga5>.16b, v<ga5>.16b, v<digit_mask>.16b
    ldp x<native0>, x<native1>, [x2, #0] // @slothy:reads=[batch_word0,batch_word1]
    ldp x<native2>, x<native3>, [x2, #16] // @slothy:reads=[batch_word2,batch_word3]
    ldp x<native4>, x<native5>, [x2, #32] // @slothy:reads=[batch_word4,batch_word5]
    ldp x<native6>, x<native7>, [x2, #48] // @slothy:reads=[batch_word6,batch_word7]
    ldp x<native8>, x<native9>, [x2, #64] // @slothy:reads=[batch_word8,batch_word9]
    ldr x<native10>, [x2, #80] // @slothy:reads=[batch_word10]
    extr x<upper>, x<native6>, x<native5>, #12
    adds x<right_sum0>, x<native0>, x<upper>
    extr x<upper>, x<native7>, x<native6>, #12
    adcs x<right_sum1>, x<native1>, x<upper>
    extr x<upper>, x<native8>, x<native7>, #12
    adcs x<right_sum2>, x<native2>, x<upper>
    extr x<upper>, x<native9>, x<native8>, #12
    adcs x<right_sum3>, x<native3>, x<upper>
    extr x<upper>, x<native10>, x<native9>, #12
    adcs x<right_sum4>, x<native4>, x<upper>
    lsr x<upper>, x<native10>, #12
    and x<lower>, x<native5>, #0xfff
    adc x<right_sum5>, x<lower>, x<upper>
    mov x<mask28>, #0xfffffff
    dup v<digit_mask>.4s, w<mask28>
    ldr d<slo>, [x2, #0] // @slothy:reads=[batch_word0]
    ldr d<shi>, [x2, #41] // @slothy:reads=[batch_word5,batch_word6]
    ushr v<shi>.2d, v<shi>.2d, #4
    zip1 v<slices>.2d, v<slo>.2d, v<shi>.2d
    ushr v<upper_digits>.2d, v<slices>.2d, #28
    uzp1 v12.4s, v<slices>.4s, v<upper_digits>.4s
    and v12.16b, v12.16b, v<digit_mask>.16b
    ldr d<slo>, [x2, #7] // @slothy:reads=[batch_word0,batch_word1]
    ldr d<shi>, [x2, #48] // @slothy:reads=[batch_word6]
    ushr v<shi>.2d, v<shi>.2d, #4
    zip1 v<slices>.2d, v<slo>.2d, v<shi>.2d
    ushr v<upper_digits>.2d, v<slices>.2d, #28
    uzp1 v13.4s, v<slices>.4s, v<upper_digits>.4s
    and v13.16b, v13.16b, v<digit_mask>.16b
    ldr d<slo>, [x2, #14] // @slothy:reads=[batch_word1,batch_word2]
    ldr d<shi>, [x2, #55] // @slothy:reads=[batch_word6,batch_word7]
    ushr v<shi>.2d, v<shi>.2d, #4
    zip1 v<slices>.2d, v<slo>.2d, v<shi>.2d
    ushr v<upper_digits>.2d, v<slices>.2d, #28
    uzp1 v14.4s, v<slices>.4s, v<upper_digits>.4s
    and v14.16b, v14.16b, v<digit_mask>.16b
    ldr d<slo>, [x2, #21] // @slothy:reads=[batch_word2,batch_word3]
    ldr d<shi>, [x2, #62] // @slothy:reads=[batch_word7,batch_word8]
    ushr v<shi>.2d, v<shi>.2d, #4
    zip1 v<slices>.2d, v<slo>.2d, v<shi>.2d
    ushr v<upper_digits>.2d, v<slices>.2d, #28
    uzp1 v15.4s, v<slices>.4s, v<upper_digits>.4s
    and v15.16b, v15.16b, v<digit_mask>.16b
    ldr d<slo>, [x2, #28] // @slothy:reads=[batch_word3,batch_word4]
    ldr d<shi>, [x2, #69] // @slothy:reads=[batch_word8,batch_word9]
    ushr v<shi>.2d, v<shi>.2d, #4
    zip1 v<slices>.2d, v<slo>.2d, v<shi>.2d
    ushr v<upper_digits>.2d, v<slices>.2d, #28
    uzp1 v16.4s, v<slices>.4s, v<upper_digits>.4s
    and v16.16b, v16.16b, v<digit_mask>.16b
    ldr d<slo>, [x2, #35] // @slothy:reads=[batch_word4,batch_word5]
    ldr d<shi>, [x2, #76] // @slothy:reads=[batch_word9,batch_word10]
    ushr v<shi>.2d, v<shi>.2d, #4
    zip1 v<slices>.2d, v<slo>.2d, v<shi>.2d
    ushr v<upper_digits>.2d, v<slices>.2d, #28
    uzp1 v17.4s, v<slices>.4s, v<upper_digits>.4s
    mov x<mask24>, #0xffffff
    ins v<digit_mask>.s[2], w<mask24>
    mov x<mask31>, #0x7fffffff
    ins v<digit_mask>.s[3], w<mask31>
    and v17.16b, v17.16b, v<digit_mask>.16b
    ext v6.16b, v12.16b, v12.16b, #8
    ext v7.16b, v13.16b, v13.16b, #8
    ext v8.16b, v14.16b, v14.16b, #8
    ext v9.16b, v15.16b, v15.16b, #8
    ext v10.16b, v16.16b, v16.16b, #8
    ext v11.16b, v17.16b, v17.16b, #8
    umull v<acc0>.2d, v<ga0>.2s, v12.2s
    orr v<early_diagonal0>.16b, v<acc0>.16b, v<acc0>.16b
    // Subtractive split at bit 192. Keep the absolute differences in registers.
    umull2 v<acc1>.2d, v<ga0>.4s, v6.4s
    umlal v<acc1>.2d, v<ga0>.2s, v6.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v<early_diagonal0>.2d, v<acc1>.2d, #28
    subs x<da0>, x<left_sum3>, x<left_sum0>
    sbcs x<da1>, x<left_sum4>, x<left_sum1>
    sbcs x<da2>, x<left_sum5>, x<left_sum2>
    csetm x<da_mask>, cc
    umull v<acc0>.2d, v<ga1>.2s, v12.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v12.4s
    umlal v<acc0>.2d, v<ga0>.2s, v13.2s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v<early_diagonal0>.2d, v<acc0>.2d, #56
    ushr v<early_diagonal1>.2d, v<acc0>.2d, #8
    eor x<da0>, x<da0>, x<da_mask>
    eor x<da1>, x<da1>, x<da_mask>
    eor x<da2>, x<da2>, x<da_mask>
    and x<da_bit>, x<da_mask>, #1
    adds x<da0>, x<da0>, x<da_bit>
    adcs x<da1>, x<da1>, xzr
    umull2 v<acc1>.2d, v<ga1>.4s, v6.4s
    umlal v<acc1>.2d, v<ga1>.2s, v6.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v7.4s
    umlal v<acc1>.2d, v<ga0>.2s, v7.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v<early_diagonal1>.2d, v<acc1>.2d, #20
    adc x<da2>, x<da2>, xzr
    subs x<db0>, x<right_sum3>, x<right_sum0>
    sbcs x<db1>, x<right_sum4>, x<right_sum1>
    sbcs x<db2>, x<right_sum5>, x<right_sum2>
    csetm x<db_mask>, cc
    eor x<db0>, x<db0>, x<db_mask>
    umull v<acc0>.2d, v<ga2>.2s, v12.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v12.4s
    umlal v<acc0>.2d, v<ga1>.2s, v13.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v13.4s
    umlal v<acc0>.2d, v<ga0>.2s, v14.2s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v<early_diagonal1>.2d, v<acc0>.2d, #48
    ushr v<early_diagonal2>.2d, v<acc0>.2d, #16
    eor x<db1>, x<db1>, x<db_mask>
    eor x<db2>, x<db2>, x<db_mask>
    and x<db_bit>, x<db_mask>, #1
    adds x<db0>, x<db0>, x<db_bit>
    adcs x<db1>, x<db1>, xzr
    adc x<db2>, x<db2>, xzr
    eon x<negative>, x<da_mask>, x<db_mask>

    umull2 v<acc1>.2d, v<ga2>.4s, v6.4s
    umlal v<acc1>.2d, v<ga2>.2s, v6.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v7.4s
    umlal v<acc1>.2d, v<ga1>.2s, v7.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v8.4s
    umlal v<acc1>.2d, v<ga0>.2s, v8.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v<early_diagonal2>.2d, v<acc1>.2d, #12
    dup v<native_sign>.2d, x<negative>
    subs x<leaf_da>, x<left_sum1>, x<left_sum0>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<right_sum1>, x<right_sum0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    umull v<acc0>.2d, v<ga3>.2s, v12.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v12.4s
    umlal v<acc0>.2d, v<ga2>.2s, v13.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v13.4s
    umlal v<acc0>.2d, v<ga1>.2s, v14.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v14.4s
    umlal v<acc0>.2d, v<ga0>.2s, v15.2s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v<early_diagonal2>.2d, v<acc0>.2d, #40
    ushr v<early_diagonal3>.2d, v<acc0>.2d, #24
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product0>, x<left_sum0>, x<right_sum0>
    umulh x<product1>, x<left_sum0>, x<right_sum0>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    umull2 v<acc1>.2d, v<ga3>.4s, v6.4s
    umlal v<acc1>.2d, v<ga3>.2s, v6.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v7.4s
    umlal v<acc1>.2d, v<ga2>.2s, v7.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v8.4s
    umlal v<acc1>.2d, v<ga1>.2s, v8.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v9.4s
    umlal v<acc1>.2d, v<ga0>.2s, v9.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v<early_diagonal3>.2d, v<acc1>.2d, #4
    mul x<product2>, x<left_sum1>, x<right_sum1>
    umulh x<product3>, x<left_sum1>, x<right_sum1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product2>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product3>
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product1>, x<product1>, x<leaf_cross0>
    adcs x<product2>, x<product2>, x<leaf_cross1>
    adc x<product3>, x<product3>, x<leaf_cross2>
    mul x<leaf_lo>, x<left_sum0>, x<right_sum2>
    umulh x<leaf_carry>, x<left_sum0>, x<right_sum2>
    umull v<acc0>.2d, v<ga4>.2s, v12.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v12.4s
    umlal v<acc0>.2d, v<ga3>.2s, v13.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v13.4s
    umlal v<acc0>.2d, v<ga2>.2s, v14.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v14.4s
    umlal v<acc0>.2d, v<ga1>.2s, v15.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v15.4s
    umlal v<acc0>.2d, v<ga0>.2s, v16.2s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v<early_diagonal3>.2d, v<acc0>.2d, #32
    mul x<leaf_mid>, x<left_sum1>, x<right_sum2>
    umulh x<leaf_hi>, x<left_sum1>, x<right_sum2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adc x<product4>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<right_sum0>, x<left_sum2>
    umulh x<leaf_carry>, x<right_sum0>, x<left_sum2>
    mul x<leaf_mid>, x<right_sum1>, x<left_sum2>
    umulh x<leaf_hi>, x<right_sum1>, x<left_sum2>
    umull2 v<acc1>.2d, v<ga4>.4s, v6.4s
    umlal v<acc1>.2d, v<ga4>.2s, v6.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v7.4s
    umlal v<acc1>.2d, v<ga3>.2s, v7.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v8.4s
    umlal v<acc1>.2d, v<ga2>.2s, v8.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v9.4s
    umlal v<acc1>.2d, v<ga1>.2s, v9.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v10.4s
    umlal v<acc1>.2d, v<ga0>.2s, v10.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v<early_diagonal3>.2d, v<acc1>.2d, #60
    ushr v<early_diagonal4>.2d, v<acc1>.2d, #4
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adcs x<product4>, x<product4>, x<leaf_hi>
    adc x<product5>, xzr, xzr
    mul x<leaf_lo>, x<left_sum2>, x<right_sum2>
    umulh x<leaf_hi>, x<left_sum2>, x<right_sum2>
    adds x<product4>, x<product4>, x<leaf_lo>
    adc x<product5>, x<product5>, x<leaf_hi>
    subs x<leaf_da>, x<left_sum4>, x<left_sum3>
    csetm x<leaf_ma>, cc
    umull v<acc0>.2d, v<ga5>.2s, v12.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v12.4s
    umlal v<acc0>.2d, v<ga4>.2s, v13.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v13.4s
    umlal v<acc0>.2d, v<ga3>.2s, v14.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v14.4s
    umlal v<acc0>.2d, v<ga2>.2s, v15.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v15.4s
    umlal v<acc0>.2d, v<ga1>.2s, v16.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v16.4s
    umlal v<acc0>.2d, v<ga0>.2s, v17.2s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v<early_diagonal4>.2d, v<acc0>.2d, #24
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<right_sum4>, x<right_sum3>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product6>, x<left_sum3>, x<right_sum3>
    umulh x<product7>, x<left_sum3>, x<right_sum3>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product6>
    umull2 v<acc1>.2d, v<ga5>.4s, v6.4s
    umlal v<acc1>.2d, v<ga5>.2s, v6.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v7.4s
    umlal v<acc1>.2d, v<ga4>.2s, v7.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v8.4s
    umlal v<acc1>.2d, v<ga3>.2s, v8.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v9.4s
    umlal v<acc1>.2d, v<ga2>.2s, v9.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v10.4s
    umlal v<acc1>.2d, v<ga1>.2s, v10.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v11.4s
    umlal v<acc1>.2d, v<ga0>.2s, v11.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v<early_diagonal4>.2d, v<acc1>.2d, #52
    ushr v6.2d, v<acc1>.2d, #12
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product7>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<product8>, x<left_sum4>, x<right_sum4>
    umulh x<product9>, x<left_sum4>, x<right_sum4>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product8>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product9>
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product7>, x<product7>, x<leaf_cross0>
    adcs x<product8>, x<product8>, x<leaf_cross1>
    adc x<product9>, x<product9>, x<leaf_cross2>
    mul x<leaf_lo>, x<left_sum3>, x<right_sum5>
    umulh x<leaf_carry>, x<left_sum3>, x<right_sum5>
    mul x<leaf_mid>, x<left_sum4>, x<right_sum5>
    umulh x<leaf_hi>, x<left_sum4>, x<right_sum5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    umull2 v<acc0>.2d, v<ga5>.4s, v12.4s
    umlal v<acc0>.2d, v<ga5>.2s, v13.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v13.4s
    umlal v<acc0>.2d, v<ga4>.2s, v14.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v14.4s
    umlal v<acc0>.2d, v<ga3>.2s, v15.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v15.4s
    umlal v<acc0>.2d, v<ga2>.2s, v16.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v16.4s
    umlal v<acc0>.2d, v<ga1>.2s, v17.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v17.4s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v6.2d, v<acc0>.2d, #16
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<right_sum3>, x<left_sum5>
    umulh x<leaf_carry>, x<right_sum3>, x<left_sum5>
    mul x<leaf_mid>, x<right_sum4>, x<left_sum5>
    umulh x<leaf_hi>, x<right_sum4>, x<left_sum5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, x<product10>
    umull2 v<acc1>.2d, v<ga5>.4s, v7.4s
    umlal v<acc1>.2d, v<ga5>.2s, v7.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v8.4s
    umlal v<acc1>.2d, v<ga4>.2s, v8.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v9.4s
    umlal v<acc1>.2d, v<ga3>.2s, v9.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v10.4s
    umlal v<acc1>.2d, v<ga2>.2s, v10.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v11.4s
    umlal v<acc1>.2d, v<ga1>.2s, v11.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v6.2d, v<acc1>.2d, #44
    ushr v7.2d, v<acc1>.2d, #20
    madd x<product10>, x<left_sum5>, x<right_sum5>, x<product10>
    subs x<leaf_da>, x<da1>, x<da0>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<db1>, x<db0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<middle0>, x<da0>, x<db0>
    umull2 v<acc0>.2d, v<ga5>.4s, v13.4s
    umlal v<acc0>.2d, v<ga5>.2s, v14.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v14.4s
    umlal v<acc0>.2d, v<ga4>.2s, v15.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v15.4s
    umlal v<acc0>.2d, v<ga3>.2s, v16.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v16.4s
    umlal v<acc0>.2d, v<ga2>.2s, v17.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v17.4s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v7.2d, v<acc0>.2d, #8
    umulh x<middle1>, x<da0>, x<db0>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<middle0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<middle1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<middle2>, x<da1>, x<db1>
    umulh x<middle3>, x<da1>, x<db1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<middle2>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<middle3>
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    umull2 v<acc1>.2d, v<ga5>.4s, v8.4s
    umlal v<acc1>.2d, v<ga5>.2s, v8.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v9.4s
    umlal v<acc1>.2d, v<ga4>.2s, v9.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v10.4s
    umlal v<acc1>.2d, v<ga3>.2s, v10.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v11.4s
    umlal v<acc1>.2d, v<ga2>.2s, v11.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v7.2d, v<acc1>.2d, #36
    adds x<middle1>, x<middle1>, x<leaf_cross0>
    adcs x<middle2>, x<middle2>, x<leaf_cross1>
    adc x<middle3>, x<middle3>, x<leaf_cross2>
    mul x<leaf_lo>, x<da0>, x<db2>
    umulh x<leaf_carry>, x<da0>, x<db2>
    mul x<leaf_mid>, x<da1>, x<db2>
    umulh x<leaf_hi>, x<da1>, x<db2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    umull2 v<acc0>.2d, v<ga5>.4s, v14.4s
    umlal v<acc0>.2d, v<ga5>.2s, v15.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v15.4s
    umlal v<acc0>.2d, v<ga4>.2s, v16.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v16.4s
    umlal v<acc0>.2d, v<ga3>.2s, v17.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v17.4s
    usra v<acc0>.2d, v<acc1>.2d, #28
    orr v8.16b, v<acc0>.16b, v<acc0>.16b
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    adc x<middle4>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<db0>, x<da2>
    umulh x<leaf_carry>, x<db0>, x<da2>
    mul x<leaf_mid>, x<db1>, x<da2>
    umulh x<leaf_hi>, x<db1>, x<da2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    umull2 v<acc1>.2d, v<ga5>.4s, v9.4s
    umlal v<acc1>.2d, v<ga5>.2s, v9.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v10.4s
    umlal v<acc1>.2d, v<ga4>.2s, v10.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v11.4s
    umlal v<acc1>.2d, v<ga3>.2s, v11.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v8.2d, v<acc1>.2d, #28
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    adcs x<middle4>, x<middle4>, x<leaf_hi>
    adc x<middle5>, xzr, xzr
    mul x<leaf_lo>, x<da2>, x<db2>
    umulh x<leaf_hi>, x<da2>, x<db2>
    adds x<middle4>, x<middle4>, x<leaf_lo>
    adc x<middle5>, x<middle5>, x<leaf_hi>
    umov x<negative>, v<native_sign>.d[0]
    umull2 v<acc0>.2d, v<ga5>.4s, v15.4s
    umlal v<acc0>.2d, v<ga5>.2s, v16.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v16.4s
    umlal v<acc0>.2d, v<ga4>.2s, v17.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v17.4s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v8.2d, v<acc0>.2d, #56
    ushr v9.2d, v<acc0>.2d, #8
    // Merge the diagonals and signed difference into the middle 384-bit coefficient.
    eor x<middle0>, x<middle0>, x<negative>
    eor x<middle1>, x<middle1>, x<negative>
    eor x<middle2>, x<middle2>, x<negative>
    eor x<middle3>, x<middle3>, x<negative>
    eor x<middle4>, x<middle4>, x<negative>
    eor x<middle5>, x<middle5>, x<negative>
    cmp x<negative>, #1
    umull2 v<acc1>.2d, v<ga5>.4s, v10.4s
    umlal v<acc1>.2d, v<ga5>.2s, v10.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v11.4s
    umlal v<acc1>.2d, v<ga4>.2s, v11.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v9.2d, v<acc1>.2d, #20
    adcs x<middle0>, x<middle0>, x<product0>
    adcs x<middle1>, x<middle1>, x<product1>
    adcs x<middle2>, x<middle2>, x<product2>
    adcs x<middle3>, x<middle3>, x<product3>
    adcs x<middle4>, x<middle4>, x<product4>
    adc x<middle5>, x<middle5>, x<product5>
    umull2 v<acc0>.2d, v<ga5>.4s, v16.4s
    umlal v<acc0>.2d, v<ga5>.2s, v17.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v17.4s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v9.2d, v<acc0>.2d, #48
    ushr v10.2d, v<acc0>.2d, #16
    adds x<middle0>, x<middle0>, x<product6>
    adcs x<middle1>, x<middle1>, x<product7>
    adcs x<middle2>, x<middle2>, x<product8>
    adcs x<middle3>, x<middle3>, x<product9>
    adcs x<middle4>, x<middle4>, x<product10>
    adc x<middle5>, x<middle5>, xzr
    umull2 v<acc1>.2d, v<ga5>.4s, v11.4s
    umlal v<acc1>.2d, v<ga5>.2s, v11.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v10.2d, v<acc1>.2d, #12
    adds x<product3>, x<product3>, x<middle0>
    adcs x<product4>, x<product4>, x<middle1>
    adcs x<product5>, x<product5>, x<middle2>
    adcs x<product6>, x<product6>, x<middle3>
    umull2 v<acc0>.2d, v<ga5>.4s, v17.4s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v10.2d, v<acc0>.2d, #40
    ushr v11.2d, v<acc0>.2d, #24
    adcs x<product7>, x<product7>, x<middle4>
    adcs x<product8>, x<product8>, x<middle5>
    adcs x<product9>, x<product9>, xzr
    adc x<product10>, x<product10>, xzr
    umov x<lower_block0>, v<early_diagonal0>.d[0]
    subs x<product0>, x<product0>, x<lower_block0>
    umov x<lower_block1>, v<early_diagonal1>.d[0]
    sbcs x<product1>, x<product1>, x<lower_block1>
    umov x<diagonal>, v<early_diagonal2>.d[0]
    sbcs x<product2>, x<product2>, x<diagonal>
    umov x<diagonal>, v<early_diagonal3>.d[0]
    sbcs x<product3>, x<product3>, x<diagonal>
    umov x<diagonal>, v<early_diagonal4>.d[0]
    sbcs x<product4>, x<product4>, x<diagonal>
    umov x<diagonal>, v6.d[0]
    sbcs x<product5>, x<product5>, x<diagonal>
    umov x<diagonal>, v7.d[0]
    sbcs x<product6>, x<product6>, x<diagonal>
    umov x<diagonal>, v8.d[0]
    sbcs x<product7>, x<product7>, x<diagonal>
    umov x<diagonal>, v9.d[0]
    sbcs x<product8>, x<product8>, x<diagonal>
    umov x<diagonal>, v10.d[0]
    sbcs x<product9>, x<product9>, x<diagonal>
    umov x<diagonal>, v11.d[0]
    sbc x<product10>, x<product10>, x<diagonal>
    umov x<upper_block0>, v<early_diagonal0>.d[1]
    subs x<product0>, x<product0>, x<upper_block0>
    umov x<upper_block1>, v<early_diagonal1>.d[1]
    sbcs x<product1>, x<product1>, x<upper_block1>
    umov x<upper_block2>, v<early_diagonal2>.d[1]
    sbcs x<product2>, x<product2>, x<upper_block2>
    umov x<upper_block3>, v<early_diagonal3>.d[1]
    sbcs x<product3>, x<product3>, x<upper_block3>
    umov x<upper_block4>, v<early_diagonal4>.d[1]
    sbcs x<product4>, x<product4>, x<upper_block4>
    umov x<upper_block5>, v6.d[1]
    sbcs x<product5>, x<product5>, x<upper_block5>
    umov x<upper_block6>, v7.d[1]
    sbcs x<product6>, x<product6>, x<upper_block6>
    umov x<upper_block7>, v8.d[1]
    sbcs x<product7>, x<product7>, x<upper_block7>
    umov x<upper_block8>, v9.d[1]
    sbcs x<product8>, x<product8>, x<upper_block8>
    umov x<upper_block9>, v10.d[1]
    sbcs x<product9>, x<product9>, x<upper_block9>
    umov x<upper_block10>, v11.d[1]
    sbc x<product10>, x<product10>, x<upper_block10>
    extr x<fragment>, x<product6>, x<product5>, #12
    adds x<upper_block0>, x<upper_block0>, x<fragment>
    extr x<fragment>, x<product7>, x<product6>, #12
    adcs x<upper_block1>, x<upper_block1>, x<fragment>
    extr x<fragment>, x<product8>, x<product7>, #12
    adcs x<upper_block2>, x<upper_block2>, x<fragment>
    extr x<fragment>, x<product9>, x<product8>, #12
    adcs x<upper_block3>, x<upper_block3>, x<fragment>
    extr x<fragment>, x<product10>, x<product9>, #12
    adcs x<upper_block4>, x<upper_block4>, x<fragment>
    lsr x<fragment>, x<product10>, #12
    adcs x<upper_block5>, x<upper_block5>, x<fragment>
    adcs x<upper_block6>, x<upper_block6>, xzr
    adcs x<upper_block7>, x<upper_block7>, xzr
    adcs x<upper_block8>, x<upper_block8>, xzr
    adcs x<upper_block9>, x<upper_block9>, xzr
    adc x<upper_block10>, x<upper_block10>, xzr
    and x<product5>, x<product5>, #0xfff
    umov x<lower_block2>, v<early_diagonal2>.d[0]
    umov x<lower_block3>, v<early_diagonal3>.d[0]
    umov x<lower_block4>, v<early_diagonal4>.d[0]
    umov x<lower_block5>, v6.d[0]
    lsl x<fragment>, x<product0>, #12
    adds x<lower_block5>, x<lower_block5>, x<fragment>
    umov x<lower_block6>, v7.d[0]
    extr x<fragment>, x<product1>, x<product0>, #52
    adcs x<lower_block6>, x<lower_block6>, x<fragment>
    umov x<lower_block7>, v8.d[0]
    extr x<fragment>, x<product2>, x<product1>, #52
    adcs x<lower_block7>, x<lower_block7>, x<fragment>
    umov x<lower_block8>, v9.d[0]
    extr x<fragment>, x<product3>, x<product2>, #52
    adcs x<lower_block8>, x<lower_block8>, x<fragment>
    umov x<lower_block9>, v10.d[0]
    extr x<fragment>, x<product4>, x<product3>, #52
    adcs x<lower_block9>, x<lower_block9>, x<fragment>
    umov x<lower_block10>, v11.d[0]
    extr x<fragment>, x<product5>, x<product4>, #52
    adc x<lower_block10>, x<lower_block10>, x<fragment>
    adds x<fold0>, x<lower_block0>, x<upper_block0>
    adcs x<fold1>, x<lower_block1>, x<upper_block1>
    adcs x<fold2>, x<lower_block2>, x<upper_block2>
    adcs x<fold3>, x<lower_block3>, x<upper_block3>
    adcs x<fold4>, x<lower_block4>, x<upper_block4>
    adcs x<fold5>, x<lower_block5>, x<upper_block5>
    adcs x<fold6>, x<lower_block6>, x<upper_block6>
    adcs x<fold7>, x<lower_block7>, x<upper_block7>
    adcs x<fold8>, x<lower_block8>, x<upper_block8>
    adcs x<fold9>, x<lower_block9>, x<upper_block9>
    adc x<fold10>, x<lower_block10>, x<upper_block10>
    lsl x<fragment>, x<lower_block0>, #4
    adds x<fold0>, x<fold0>, x<fragment>
    extr x<fragment>, x<lower_block1>, x<lower_block0>, #60
    adcs x<fold1>, x<fold1>, x<fragment>
    extr x<fragment>, x<lower_block2>, x<lower_block1>, #60
    adcs x<fold2>, x<fold2>, x<fragment>
    extr x<fragment>, x<lower_block3>, x<lower_block2>, #60
    adcs x<fold3>, x<fold3>, x<fragment>
    extr x<fragment>, x<lower_block4>, x<lower_block3>, #60
    adcs x<fold4>, x<fold4>, x<fragment>
    extr x<fragment>, x<lower_block5>, x<lower_block4>, #60
    adcs x<fold5>, x<fold5>, x<fragment>
    extr x<fragment>, x<lower_block6>, x<lower_block5>, #60
    adcs x<fold6>, x<fold6>, x<fragment>
    extr x<fragment>, x<lower_block7>, x<lower_block6>, #60
    adcs x<fold7>, x<fold7>, x<fragment>
    extr x<fragment>, x<lower_block8>, x<lower_block7>, #60
    adcs x<fold8>, x<fold8>, x<fragment>
    extr x<fragment>, x<lower_block9>, x<lower_block8>, #60
    adcs x<fold9>, x<fold9>, x<fragment>
    extr x<fragment>, x<lower_block10>, x<lower_block9>, #60
    adc x<fold10>, x<fold10>, x<fragment>
    fmov d0, x<fold0>
    ins v0.d[1], x<fold1>
    fmov d1, x<fold2>
    ins v1.d[1], x<fold3>
    fmov d2, x<fold4>
    ins v2.d[1], x<fold5>
    fmov d3, x<fold6>
    ins v3.d[1], x<fold7>
    fmov d4, x<fold8>
    ins v4.d[1], x<fold9>
    dup v5.2d, x<fold10>
slothy_zone0_end:

slothy_zone1_begin:
    ldp x<native0>, x<native1>, [x1, #88] // @slothy:reads=[batch_word11,batch_word12]
    ldp x<native2>, x<native3>, [x1, #104] // @slothy:reads=[batch_word13,batch_word14]
    ldp x<native4>, x<native5>, [x1, #120] // @slothy:reads=[batch_word15,batch_word16]
    ldp x<native6>, x<native7>, [x1, #136] // @slothy:reads=[batch_word17,batch_word18]
    ldp x<native8>, x<native9>, [x1, #152] // @slothy:reads=[batch_word19,batch_word20]
    ldr x<native10>, [x1, #168] // @slothy:reads=[batch_word21]
    extr x<upper>, x<native6>, x<native5>, #12
    adds x<left_sum0>, x<native0>, x<upper>
    extr x<upper>, x<native7>, x<native6>, #12
    adcs x<left_sum1>, x<native1>, x<upper>
    extr x<upper>, x<native8>, x<native7>, #12
    adcs x<left_sum2>, x<native2>, x<upper>
    extr x<upper>, x<native9>, x<native8>, #12
    adcs x<left_sum3>, x<native3>, x<upper>
    extr x<upper>, x<native10>, x<native9>, #12
    adcs x<left_sum4>, x<native4>, x<upper>
    lsr x<upper>, x<native10>, #12
    and x<lower>, x<native5>, #0xfff
    adc x<left_sum5>, x<lower>, x<upper>
    mov x<mask28>, #0xfffffff
    dup v<digit_mask>.4s, w<mask28>
    ldr d<slo>, [x1, #88] // @slothy:reads=[batch_word11]
    ldr d<shi>, [x1, #129] // @slothy:reads=[batch_word16,batch_word17]
    ushr v<shi>.2d, v<shi>.2d, #4
    zip1 v<slices>.2d, v<slo>.2d, v<shi>.2d
    ushr v<upper_digits>.2d, v<slices>.2d, #28
    uzp1 v<ga0>.4s, v<slices>.4s, v<upper_digits>.4s
    and v<ga0>.16b, v<ga0>.16b, v<digit_mask>.16b
    ldr d<slo>, [x1, #95] // @slothy:reads=[batch_word11,batch_word12]
    ldr d<shi>, [x1, #136] // @slothy:reads=[batch_word17]
    ushr v<shi>.2d, v<shi>.2d, #4
    zip1 v<slices>.2d, v<slo>.2d, v<shi>.2d
    ushr v<upper_digits>.2d, v<slices>.2d, #28
    uzp1 v<ga1>.4s, v<slices>.4s, v<upper_digits>.4s
    and v<ga1>.16b, v<ga1>.16b, v<digit_mask>.16b
    ldr d<slo>, [x1, #102] // @slothy:reads=[batch_word12,batch_word13]
    ldr d<shi>, [x1, #143] // @slothy:reads=[batch_word17,batch_word18]
    ushr v<shi>.2d, v<shi>.2d, #4
    zip1 v<slices>.2d, v<slo>.2d, v<shi>.2d
    ushr v<upper_digits>.2d, v<slices>.2d, #28
    uzp1 v<ga2>.4s, v<slices>.4s, v<upper_digits>.4s
    and v<ga2>.16b, v<ga2>.16b, v<digit_mask>.16b
    ldr d<slo>, [x1, #109] // @slothy:reads=[batch_word13,batch_word14]
    ldr d<shi>, [x1, #150] // @slothy:reads=[batch_word18,batch_word19]
    ushr v<shi>.2d, v<shi>.2d, #4
    zip1 v<slices>.2d, v<slo>.2d, v<shi>.2d
    ushr v<upper_digits>.2d, v<slices>.2d, #28
    uzp1 v<ga3>.4s, v<slices>.4s, v<upper_digits>.4s
    and v<ga3>.16b, v<ga3>.16b, v<digit_mask>.16b
    ldr d<slo>, [x1, #116] // @slothy:reads=[batch_word14,batch_word15]
    ldr d<shi>, [x1, #157] // @slothy:reads=[batch_word19,batch_word20]
    ushr v<shi>.2d, v<shi>.2d, #4
    zip1 v<slices>.2d, v<slo>.2d, v<shi>.2d
    ushr v<upper_digits>.2d, v<slices>.2d, #28
    uzp1 v<ga4>.4s, v<slices>.4s, v<upper_digits>.4s
    and v<ga4>.16b, v<ga4>.16b, v<digit_mask>.16b
    ldr d<slo>, [x1, #123] // @slothy:reads=[batch_word15,batch_word16]
    ldr d<shi>, [x1, #164] // @slothy:reads=[batch_word20,batch_word21]
    ushr v<shi>.2d, v<shi>.2d, #4
    zip1 v<slices>.2d, v<slo>.2d, v<shi>.2d
    ushr v<upper_digits>.2d, v<slices>.2d, #28
    uzp1 v<ga5>.4s, v<slices>.4s, v<upper_digits>.4s
    mov x<mask24>, #0xffffff
    ins v<digit_mask>.s[2], w<mask24>
    mov x<mask31>, #0x7fffffff
    ins v<digit_mask>.s[3], w<mask31>
    and v<ga5>.16b, v<ga5>.16b, v<digit_mask>.16b
    ldp x<native0>, x<native1>, [x2, #88] // @slothy:reads=[batch_word11,batch_word12]
    ldp x<native2>, x<native3>, [x2, #104] // @slothy:reads=[batch_word13,batch_word14]
    ldp x<native4>, x<native5>, [x2, #120] // @slothy:reads=[batch_word15,batch_word16]
    ldp x<native6>, x<native7>, [x2, #136] // @slothy:reads=[batch_word17,batch_word18]
    ldp x<native8>, x<native9>, [x2, #152] // @slothy:reads=[batch_word19,batch_word20]
    ldr x<native10>, [x2, #168] // @slothy:reads=[batch_word21]
    extr x<upper>, x<native6>, x<native5>, #12
    adds x<right_sum0>, x<native0>, x<upper>
    extr x<upper>, x<native7>, x<native6>, #12
    adcs x<right_sum1>, x<native1>, x<upper>
    extr x<upper>, x<native8>, x<native7>, #12
    adcs x<right_sum2>, x<native2>, x<upper>
    extr x<upper>, x<native9>, x<native8>, #12
    adcs x<right_sum3>, x<native3>, x<upper>
    extr x<upper>, x<native10>, x<native9>, #12
    adcs x<right_sum4>, x<native4>, x<upper>
    lsr x<upper>, x<native10>, #12
    and x<lower>, x<native5>, #0xfff
    adc x<right_sum5>, x<lower>, x<upper>
    mov x<mask28>, #0xfffffff
    dup v<digit_mask>.4s, w<mask28>
    ldr d<slo>, [x2, #88] // @slothy:reads=[batch_word11]
    ldr d<shi>, [x2, #129] // @slothy:reads=[batch_word16,batch_word17]
    ushr v<shi>.2d, v<shi>.2d, #4
    zip1 v<slices>.2d, v<slo>.2d, v<shi>.2d
    ushr v<upper_digits>.2d, v<slices>.2d, #28
    uzp1 v12.4s, v<slices>.4s, v<upper_digits>.4s
    and v12.16b, v12.16b, v<digit_mask>.16b
    ldr d<slo>, [x2, #95] // @slothy:reads=[batch_word11,batch_word12]
    ldr d<shi>, [x2, #136] // @slothy:reads=[batch_word17]
    ushr v<shi>.2d, v<shi>.2d, #4
    zip1 v<slices>.2d, v<slo>.2d, v<shi>.2d
    ushr v<upper_digits>.2d, v<slices>.2d, #28
    uzp1 v13.4s, v<slices>.4s, v<upper_digits>.4s
    and v13.16b, v13.16b, v<digit_mask>.16b
    ldr d<slo>, [x2, #102] // @slothy:reads=[batch_word12,batch_word13]
    ldr d<shi>, [x2, #143] // @slothy:reads=[batch_word17,batch_word18]
    ushr v<shi>.2d, v<shi>.2d, #4
    zip1 v<slices>.2d, v<slo>.2d, v<shi>.2d
    ushr v<upper_digits>.2d, v<slices>.2d, #28
    uzp1 v14.4s, v<slices>.4s, v<upper_digits>.4s
    and v14.16b, v14.16b, v<digit_mask>.16b
    ldr d<slo>, [x2, #109] // @slothy:reads=[batch_word13,batch_word14]
    ldr d<shi>, [x2, #150] // @slothy:reads=[batch_word18,batch_word19]
    ushr v<shi>.2d, v<shi>.2d, #4
    zip1 v<slices>.2d, v<slo>.2d, v<shi>.2d
    ushr v<upper_digits>.2d, v<slices>.2d, #28
    uzp1 v15.4s, v<slices>.4s, v<upper_digits>.4s
    and v15.16b, v15.16b, v<digit_mask>.16b
    ldr d<slo>, [x2, #116] // @slothy:reads=[batch_word14,batch_word15]
    ldr d<shi>, [x2, #157] // @slothy:reads=[batch_word19,batch_word20]
    ushr v<shi>.2d, v<shi>.2d, #4
    zip1 v<slices>.2d, v<slo>.2d, v<shi>.2d
    ushr v<upper_digits>.2d, v<slices>.2d, #28
    uzp1 v16.4s, v<slices>.4s, v<upper_digits>.4s
    and v16.16b, v16.16b, v<digit_mask>.16b
    ldr d<slo>, [x2, #123] // @slothy:reads=[batch_word15,batch_word16]
    ldr d<shi>, [x2, #164] // @slothy:reads=[batch_word20,batch_word21]
    ushr v<shi>.2d, v<shi>.2d, #4
    zip1 v<slices>.2d, v<slo>.2d, v<shi>.2d
    ushr v<upper_digits>.2d, v<slices>.2d, #28
    uzp1 v17.4s, v<slices>.4s, v<upper_digits>.4s
    mov x<mask24>, #0xffffff
    ins v<digit_mask>.s[2], w<mask24>
    mov x<mask31>, #0x7fffffff
    ins v<digit_mask>.s[3], w<mask31>
    and v17.16b, v17.16b, v<digit_mask>.16b
    ext v6.16b, v12.16b, v12.16b, #8
    ext v7.16b, v13.16b, v13.16b, #8
    ext v8.16b, v14.16b, v14.16b, #8
    ext v9.16b, v15.16b, v15.16b, #8
    ext v10.16b, v16.16b, v16.16b, #8
    ext v11.16b, v17.16b, v17.16b, #8
    umull v<acc0>.2d, v<ga0>.2s, v12.2s
    orr v<early_diagonal0>.16b, v<acc0>.16b, v<acc0>.16b
    // Subtractive split at bit 192. Keep the absolute differences in registers.
    umull2 v<acc1>.2d, v<ga0>.4s, v6.4s
    umlal v<acc1>.2d, v<ga0>.2s, v6.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v<early_diagonal0>.2d, v<acc1>.2d, #28
    subs x<da0>, x<left_sum3>, x<left_sum0>
    sbcs x<da1>, x<left_sum4>, x<left_sum1>
    sbcs x<da2>, x<left_sum5>, x<left_sum2>
    csetm x<da_mask>, cc
    umull v<acc0>.2d, v<ga1>.2s, v12.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v12.4s
    umlal v<acc0>.2d, v<ga0>.2s, v13.2s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v<early_diagonal0>.2d, v<acc0>.2d, #56
    ushr v<early_diagonal1>.2d, v<acc0>.2d, #8
    eor x<da0>, x<da0>, x<da_mask>
    eor x<da1>, x<da1>, x<da_mask>
    eor x<da2>, x<da2>, x<da_mask>
    and x<da_bit>, x<da_mask>, #1
    adds x<da0>, x<da0>, x<da_bit>
    adcs x<da1>, x<da1>, xzr
    umull2 v<acc1>.2d, v<ga1>.4s, v6.4s
    umlal v<acc1>.2d, v<ga1>.2s, v6.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v7.4s
    umlal v<acc1>.2d, v<ga0>.2s, v7.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v<early_diagonal1>.2d, v<acc1>.2d, #20
    adc x<da2>, x<da2>, xzr
    subs x<db0>, x<right_sum3>, x<right_sum0>
    sbcs x<db1>, x<right_sum4>, x<right_sum1>
    sbcs x<db2>, x<right_sum5>, x<right_sum2>
    csetm x<db_mask>, cc
    eor x<db0>, x<db0>, x<db_mask>
    umull v<acc0>.2d, v<ga2>.2s, v12.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v12.4s
    umlal v<acc0>.2d, v<ga1>.2s, v13.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v13.4s
    umlal v<acc0>.2d, v<ga0>.2s, v14.2s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v<early_diagonal1>.2d, v<acc0>.2d, #48
    ushr v<early_diagonal2>.2d, v<acc0>.2d, #16
    eor x<db1>, x<db1>, x<db_mask>
    eor x<db2>, x<db2>, x<db_mask>
    and x<db_bit>, x<db_mask>, #1
    adds x<db0>, x<db0>, x<db_bit>
    adcs x<db1>, x<db1>, xzr
    adc x<db2>, x<db2>, xzr
    eon x<negative>, x<da_mask>, x<db_mask>

    umull2 v<acc1>.2d, v<ga2>.4s, v6.4s
    umlal v<acc1>.2d, v<ga2>.2s, v6.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v7.4s
    umlal v<acc1>.2d, v<ga1>.2s, v7.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v8.4s
    umlal v<acc1>.2d, v<ga0>.2s, v8.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v<early_diagonal2>.2d, v<acc1>.2d, #12
    dup v<native_sign>.2d, x<negative>
    subs x<leaf_da>, x<left_sum1>, x<left_sum0>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<right_sum1>, x<right_sum0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    umull v<acc0>.2d, v<ga3>.2s, v12.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v12.4s
    umlal v<acc0>.2d, v<ga2>.2s, v13.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v13.4s
    umlal v<acc0>.2d, v<ga1>.2s, v14.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v14.4s
    umlal v<acc0>.2d, v<ga0>.2s, v15.2s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v<early_diagonal2>.2d, v<acc0>.2d, #40
    ushr v<early_diagonal3>.2d, v<acc0>.2d, #24
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product0>, x<left_sum0>, x<right_sum0>
    umulh x<product1>, x<left_sum0>, x<right_sum0>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    umull2 v<acc1>.2d, v<ga3>.4s, v6.4s
    umlal v<acc1>.2d, v<ga3>.2s, v6.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v7.4s
    umlal v<acc1>.2d, v<ga2>.2s, v7.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v8.4s
    umlal v<acc1>.2d, v<ga1>.2s, v8.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v9.4s
    umlal v<acc1>.2d, v<ga0>.2s, v9.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v<early_diagonal3>.2d, v<acc1>.2d, #4
    mul x<product2>, x<left_sum1>, x<right_sum1>
    umulh x<product3>, x<left_sum1>, x<right_sum1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product2>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product3>
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product1>, x<product1>, x<leaf_cross0>
    adcs x<product2>, x<product2>, x<leaf_cross1>
    adc x<product3>, x<product3>, x<leaf_cross2>
    mul x<leaf_lo>, x<left_sum0>, x<right_sum2>
    umulh x<leaf_carry>, x<left_sum0>, x<right_sum2>
    umull v<acc0>.2d, v<ga4>.2s, v12.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v12.4s
    umlal v<acc0>.2d, v<ga3>.2s, v13.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v13.4s
    umlal v<acc0>.2d, v<ga2>.2s, v14.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v14.4s
    umlal v<acc0>.2d, v<ga1>.2s, v15.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v15.4s
    umlal v<acc0>.2d, v<ga0>.2s, v16.2s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v<early_diagonal3>.2d, v<acc0>.2d, #32
    mul x<leaf_mid>, x<left_sum1>, x<right_sum2>
    umulh x<leaf_hi>, x<left_sum1>, x<right_sum2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adc x<product4>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<right_sum0>, x<left_sum2>
    umulh x<leaf_carry>, x<right_sum0>, x<left_sum2>
    mul x<leaf_mid>, x<right_sum1>, x<left_sum2>
    umulh x<leaf_hi>, x<right_sum1>, x<left_sum2>
    umull2 v<acc1>.2d, v<ga4>.4s, v6.4s
    umlal v<acc1>.2d, v<ga4>.2s, v6.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v7.4s
    umlal v<acc1>.2d, v<ga3>.2s, v7.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v8.4s
    umlal v<acc1>.2d, v<ga2>.2s, v8.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v9.4s
    umlal v<acc1>.2d, v<ga1>.2s, v9.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v10.4s
    umlal v<acc1>.2d, v<ga0>.2s, v10.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v<early_diagonal3>.2d, v<acc1>.2d, #60
    ushr v<early_diagonal4>.2d, v<acc1>.2d, #4
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adcs x<product4>, x<product4>, x<leaf_hi>
    adc x<product5>, xzr, xzr
    mul x<leaf_lo>, x<left_sum2>, x<right_sum2>
    umulh x<leaf_hi>, x<left_sum2>, x<right_sum2>
    adds x<product4>, x<product4>, x<leaf_lo>
    adc x<product5>, x<product5>, x<leaf_hi>
    subs x<leaf_da>, x<left_sum4>, x<left_sum3>
    csetm x<leaf_ma>, cc
    umull v<acc0>.2d, v<ga5>.2s, v12.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v12.4s
    umlal v<acc0>.2d, v<ga4>.2s, v13.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v13.4s
    umlal v<acc0>.2d, v<ga3>.2s, v14.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v14.4s
    umlal v<acc0>.2d, v<ga2>.2s, v15.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v15.4s
    umlal v<acc0>.2d, v<ga1>.2s, v16.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v16.4s
    umlal v<acc0>.2d, v<ga0>.2s, v17.2s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v<early_diagonal4>.2d, v<acc0>.2d, #24
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<right_sum4>, x<right_sum3>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product6>, x<left_sum3>, x<right_sum3>
    umulh x<product7>, x<left_sum3>, x<right_sum3>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product6>
    umull2 v<acc1>.2d, v<ga5>.4s, v6.4s
    umlal v<acc1>.2d, v<ga5>.2s, v6.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v7.4s
    umlal v<acc1>.2d, v<ga4>.2s, v7.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v8.4s
    umlal v<acc1>.2d, v<ga3>.2s, v8.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v9.4s
    umlal v<acc1>.2d, v<ga2>.2s, v9.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v10.4s
    umlal v<acc1>.2d, v<ga1>.2s, v10.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v11.4s
    umlal v<acc1>.2d, v<ga0>.2s, v11.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v<early_diagonal4>.2d, v<acc1>.2d, #52
    ushr v6.2d, v<acc1>.2d, #12
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product7>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<product8>, x<left_sum4>, x<right_sum4>
    umulh x<product9>, x<left_sum4>, x<right_sum4>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product8>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product9>
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product7>, x<product7>, x<leaf_cross0>
    adcs x<product8>, x<product8>, x<leaf_cross1>
    adc x<product9>, x<product9>, x<leaf_cross2>
    mul x<leaf_lo>, x<left_sum3>, x<right_sum5>
    umulh x<leaf_carry>, x<left_sum3>, x<right_sum5>
    mul x<leaf_mid>, x<left_sum4>, x<right_sum5>
    umulh x<leaf_hi>, x<left_sum4>, x<right_sum5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    umull2 v<acc0>.2d, v<ga5>.4s, v12.4s
    umlal v<acc0>.2d, v<ga5>.2s, v13.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v13.4s
    umlal v<acc0>.2d, v<ga4>.2s, v14.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v14.4s
    umlal v<acc0>.2d, v<ga3>.2s, v15.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v15.4s
    umlal v<acc0>.2d, v<ga2>.2s, v16.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v16.4s
    umlal v<acc0>.2d, v<ga1>.2s, v17.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v17.4s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v6.2d, v<acc0>.2d, #16
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<right_sum3>, x<left_sum5>
    umulh x<leaf_carry>, x<right_sum3>, x<left_sum5>
    mul x<leaf_mid>, x<right_sum4>, x<left_sum5>
    umulh x<leaf_hi>, x<right_sum4>, x<left_sum5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, x<product10>
    umull2 v<acc1>.2d, v<ga5>.4s, v7.4s
    umlal v<acc1>.2d, v<ga5>.2s, v7.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v8.4s
    umlal v<acc1>.2d, v<ga4>.2s, v8.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v9.4s
    umlal v<acc1>.2d, v<ga3>.2s, v9.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v10.4s
    umlal v<acc1>.2d, v<ga2>.2s, v10.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v11.4s
    umlal v<acc1>.2d, v<ga1>.2s, v11.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v6.2d, v<acc1>.2d, #44
    ushr v7.2d, v<acc1>.2d, #20
    madd x<product10>, x<left_sum5>, x<right_sum5>, x<product10>
    subs x<leaf_da>, x<da1>, x<da0>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<db1>, x<db0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<middle0>, x<da0>, x<db0>
    umull2 v<acc0>.2d, v<ga5>.4s, v13.4s
    umlal v<acc0>.2d, v<ga5>.2s, v14.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v14.4s
    umlal v<acc0>.2d, v<ga4>.2s, v15.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v15.4s
    umlal v<acc0>.2d, v<ga3>.2s, v16.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v16.4s
    umlal v<acc0>.2d, v<ga2>.2s, v17.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v17.4s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v7.2d, v<acc0>.2d, #8
    umulh x<middle1>, x<da0>, x<db0>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<middle0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<middle1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<middle2>, x<da1>, x<db1>
    umulh x<middle3>, x<da1>, x<db1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<middle2>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<middle3>
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    umull2 v<acc1>.2d, v<ga5>.4s, v8.4s
    umlal v<acc1>.2d, v<ga5>.2s, v8.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v9.4s
    umlal v<acc1>.2d, v<ga4>.2s, v9.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v10.4s
    umlal v<acc1>.2d, v<ga3>.2s, v10.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v11.4s
    umlal v<acc1>.2d, v<ga2>.2s, v11.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v7.2d, v<acc1>.2d, #36
    adds x<middle1>, x<middle1>, x<leaf_cross0>
    adcs x<middle2>, x<middle2>, x<leaf_cross1>
    adc x<middle3>, x<middle3>, x<leaf_cross2>
    mul x<leaf_lo>, x<da0>, x<db2>
    umulh x<leaf_carry>, x<da0>, x<db2>
    mul x<leaf_mid>, x<da1>, x<db2>
    umulh x<leaf_hi>, x<da1>, x<db2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    umull2 v<acc0>.2d, v<ga5>.4s, v14.4s
    umlal v<acc0>.2d, v<ga5>.2s, v15.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v15.4s
    umlal v<acc0>.2d, v<ga4>.2s, v16.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v16.4s
    umlal v<acc0>.2d, v<ga3>.2s, v17.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v17.4s
    usra v<acc0>.2d, v<acc1>.2d, #28
    orr v8.16b, v<acc0>.16b, v<acc0>.16b
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    adc x<middle4>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<db0>, x<da2>
    umulh x<leaf_carry>, x<db0>, x<da2>
    mul x<leaf_mid>, x<db1>, x<da2>
    umulh x<leaf_hi>, x<db1>, x<da2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    umull2 v<acc1>.2d, v<ga5>.4s, v9.4s
    umlal v<acc1>.2d, v<ga5>.2s, v9.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v10.4s
    umlal v<acc1>.2d, v<ga4>.2s, v10.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v11.4s
    umlal v<acc1>.2d, v<ga3>.2s, v11.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v8.2d, v<acc1>.2d, #28
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    adcs x<middle4>, x<middle4>, x<leaf_hi>
    adc x<middle5>, xzr, xzr
    mul x<leaf_lo>, x<da2>, x<db2>
    umulh x<leaf_hi>, x<da2>, x<db2>
    adds x<middle4>, x<middle4>, x<leaf_lo>
    adc x<middle5>, x<middle5>, x<leaf_hi>
    umov x<negative>, v<native_sign>.d[0]
    umull2 v<acc0>.2d, v<ga5>.4s, v15.4s
    umlal v<acc0>.2d, v<ga5>.2s, v16.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v16.4s
    umlal v<acc0>.2d, v<ga4>.2s, v17.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v17.4s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v8.2d, v<acc0>.2d, #56
    ushr v9.2d, v<acc0>.2d, #8
    // Merge the diagonals and signed difference into the middle 384-bit coefficient.
    eor x<middle0>, x<middle0>, x<negative>
    eor x<middle1>, x<middle1>, x<negative>
    eor x<middle2>, x<middle2>, x<negative>
    eor x<middle3>, x<middle3>, x<negative>
    eor x<middle4>, x<middle4>, x<negative>
    eor x<middle5>, x<middle5>, x<negative>
    cmp x<negative>, #1
    umull2 v<acc1>.2d, v<ga5>.4s, v10.4s
    umlal v<acc1>.2d, v<ga5>.2s, v10.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v11.4s
    umlal v<acc1>.2d, v<ga4>.2s, v11.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v9.2d, v<acc1>.2d, #20
    adcs x<middle0>, x<middle0>, x<product0>
    adcs x<middle1>, x<middle1>, x<product1>
    adcs x<middle2>, x<middle2>, x<product2>
    adcs x<middle3>, x<middle3>, x<product3>
    adcs x<middle4>, x<middle4>, x<product4>
    adc x<middle5>, x<middle5>, x<product5>
    umull2 v<acc0>.2d, v<ga5>.4s, v16.4s
    umlal v<acc0>.2d, v<ga5>.2s, v17.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v17.4s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v9.2d, v<acc0>.2d, #48
    ushr v10.2d, v<acc0>.2d, #16
    adds x<middle0>, x<middle0>, x<product6>
    adcs x<middle1>, x<middle1>, x<product7>
    adcs x<middle2>, x<middle2>, x<product8>
    adcs x<middle3>, x<middle3>, x<product9>
    adcs x<middle4>, x<middle4>, x<product10>
    adc x<middle5>, x<middle5>, xzr
    umull2 v<acc1>.2d, v<ga5>.4s, v11.4s
    umlal v<acc1>.2d, v<ga5>.2s, v11.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v10.2d, v<acc1>.2d, #12
    adds x<product3>, x<product3>, x<middle0>
    adcs x<product4>, x<product4>, x<middle1>
    adcs x<product5>, x<product5>, x<middle2>
    adcs x<product6>, x<product6>, x<middle3>
    umull2 v<acc0>.2d, v<ga5>.4s, v17.4s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v10.2d, v<acc0>.2d, #40
    ushr v11.2d, v<acc0>.2d, #24
    adcs x<product7>, x<product7>, x<middle4>
    adcs x<product8>, x<product8>, x<middle5>
    adcs x<product9>, x<product9>, xzr
    adc x<product10>, x<product10>, xzr
    umov x<lower_block0>, v<early_diagonal0>.d[0]
    subs x<product0>, x<product0>, x<lower_block0>
    umov x<lower_block1>, v<early_diagonal1>.d[0]
    sbcs x<product1>, x<product1>, x<lower_block1>
    umov x<diagonal>, v<early_diagonal2>.d[0]
    sbcs x<product2>, x<product2>, x<diagonal>
    umov x<diagonal>, v<early_diagonal3>.d[0]
    sbcs x<product3>, x<product3>, x<diagonal>
    umov x<diagonal>, v<early_diagonal4>.d[0]
    sbcs x<product4>, x<product4>, x<diagonal>
    umov x<diagonal>, v6.d[0]
    sbcs x<product5>, x<product5>, x<diagonal>
    umov x<diagonal>, v7.d[0]
    sbcs x<product6>, x<product6>, x<diagonal>
    umov x<diagonal>, v8.d[0]
    sbcs x<product7>, x<product7>, x<diagonal>
    umov x<diagonal>, v9.d[0]
    sbcs x<product8>, x<product8>, x<diagonal>
    umov x<diagonal>, v10.d[0]
    sbcs x<product9>, x<product9>, x<diagonal>
    umov x<diagonal>, v11.d[0]
    sbc x<product10>, x<product10>, x<diagonal>
    umov x<upper_block0>, v<early_diagonal0>.d[1]
    subs x<product0>, x<product0>, x<upper_block0>
    umov x<upper_block1>, v<early_diagonal1>.d[1]
    sbcs x<product1>, x<product1>, x<upper_block1>
    umov x<upper_block2>, v<early_diagonal2>.d[1]
    sbcs x<product2>, x<product2>, x<upper_block2>
    umov x<upper_block3>, v<early_diagonal3>.d[1]
    sbcs x<product3>, x<product3>, x<upper_block3>
    umov x<upper_block4>, v<early_diagonal4>.d[1]
    sbcs x<product4>, x<product4>, x<upper_block4>
    umov x<upper_block5>, v6.d[1]
    sbcs x<product5>, x<product5>, x<upper_block5>
    umov x<upper_block6>, v7.d[1]
    sbcs x<product6>, x<product6>, x<upper_block6>
    umov x<upper_block7>, v8.d[1]
    sbcs x<product7>, x<product7>, x<upper_block7>
    umov x<upper_block8>, v9.d[1]
    sbcs x<product8>, x<product8>, x<upper_block8>
    umov x<upper_block9>, v10.d[1]
    sbcs x<product9>, x<product9>, x<upper_block9>
    umov x<upper_block10>, v11.d[1]
    sbc x<product10>, x<product10>, x<upper_block10>
    extr x<fragment>, x<product6>, x<product5>, #12
    adds x<upper_block0>, x<upper_block0>, x<fragment>
    extr x<fragment>, x<product7>, x<product6>, #12
    adcs x<upper_block1>, x<upper_block1>, x<fragment>
    extr x<fragment>, x<product8>, x<product7>, #12
    adcs x<upper_block2>, x<upper_block2>, x<fragment>
    extr x<fragment>, x<product9>, x<product8>, #12
    adcs x<upper_block3>, x<upper_block3>, x<fragment>
    extr x<fragment>, x<product10>, x<product9>, #12
    adcs x<upper_block4>, x<upper_block4>, x<fragment>
    lsr x<fragment>, x<product10>, #12
    adcs x<upper_block5>, x<upper_block5>, x<fragment>
    adcs x<upper_block6>, x<upper_block6>, xzr
    adcs x<upper_block7>, x<upper_block7>, xzr
    adcs x<upper_block8>, x<upper_block8>, xzr
    adcs x<upper_block9>, x<upper_block9>, xzr
    adc x<upper_block10>, x<upper_block10>, xzr
    and x<product5>, x<product5>, #0xfff
    umov x<lower_block2>, v<early_diagonal2>.d[0]
    umov x<lower_block3>, v<early_diagonal3>.d[0]
    umov x<lower_block4>, v<early_diagonal4>.d[0]
    umov x<lower_block5>, v6.d[0]
    lsl x<fragment>, x<product0>, #12
    adds x<lower_block5>, x<lower_block5>, x<fragment>
    umov x<lower_block6>, v7.d[0]
    extr x<fragment>, x<product1>, x<product0>, #52
    adcs x<lower_block6>, x<lower_block6>, x<fragment>
    umov x<lower_block7>, v8.d[0]
    extr x<fragment>, x<product2>, x<product1>, #52
    adcs x<lower_block7>, x<lower_block7>, x<fragment>
    umov x<lower_block8>, v9.d[0]
    extr x<fragment>, x<product3>, x<product2>, #52
    adcs x<lower_block8>, x<lower_block8>, x<fragment>
    umov x<lower_block9>, v10.d[0]
    extr x<fragment>, x<product4>, x<product3>, #52
    adcs x<lower_block9>, x<lower_block9>, x<fragment>
    umov x<lower_block10>, v11.d[0]
    extr x<fragment>, x<product5>, x<product4>, #52
    adc x<lower_block10>, x<lower_block10>, x<fragment>
    adds x<fold0>, x<lower_block0>, x<upper_block0>
    adcs x<fold1>, x<lower_block1>, x<upper_block1>
    adcs x<fold2>, x<lower_block2>, x<upper_block2>
    adcs x<fold3>, x<lower_block3>, x<upper_block3>
    adcs x<fold4>, x<lower_block4>, x<upper_block4>
    adcs x<fold5>, x<lower_block5>, x<upper_block5>
    adcs x<fold6>, x<lower_block6>, x<upper_block6>
    adcs x<fold7>, x<lower_block7>, x<upper_block7>
    adcs x<fold8>, x<lower_block8>, x<upper_block8>
    adcs x<fold9>, x<lower_block9>, x<upper_block9>
    adc x<fold10>, x<lower_block10>, x<upper_block10>
    lsl x<fragment>, x<lower_block0>, #4
    adds x<fold0>, x<fold0>, x<fragment>
    extr x<fragment>, x<lower_block1>, x<lower_block0>, #60
    adcs x<fold1>, x<fold1>, x<fragment>
    extr x<fragment>, x<lower_block2>, x<lower_block1>, #60
    adcs x<fold2>, x<fold2>, x<fragment>
    extr x<fragment>, x<lower_block3>, x<lower_block2>, #60
    adcs x<fold3>, x<fold3>, x<fragment>
    extr x<fragment>, x<lower_block4>, x<lower_block3>, #60
    adcs x<fold4>, x<fold4>, x<fragment>
    extr x<fragment>, x<lower_block5>, x<lower_block4>, #60
    adcs x<fold5>, x<fold5>, x<fragment>
    extr x<fragment>, x<lower_block6>, x<lower_block5>, #60
    adcs x<fold6>, x<fold6>, x<fragment>
    extr x<fragment>, x<lower_block7>, x<lower_block6>, #60
    adcs x<fold7>, x<fold7>, x<fragment>
    extr x<fragment>, x<lower_block8>, x<lower_block7>, #60
    adcs x<fold8>, x<fold8>, x<fragment>
    extr x<fragment>, x<lower_block9>, x<lower_block8>, #60
    adcs x<fold9>, x<fold9>, x<fragment>
    extr x<fragment>, x<lower_block10>, x<lower_block9>, #60
    adc x<fold10>, x<fold10>, x<fragment>
    umov x<cached0>, v0.d[0]
    adds x<sum_word>, x<cached0>, x<fold0>
    fmov d6, x<sum_word>
    umov x<cached0>, v0.d[1]
    adcs x<sum_word>, x<cached0>, x<fold1>
    ins v6.d[1], x<sum_word>
    umov x<cached0>, v1.d[0]
    adcs x<sum_word>, x<cached0>, x<fold2>
    fmov d7, x<sum_word>
    umov x<cached0>, v1.d[1]
    adcs x<sum_word>, x<cached0>, x<fold3>
    ins v7.d[1], x<sum_word>
    umov x<cached0>, v2.d[0]
    adcs x<sum_word>, x<cached0>, x<fold4>
    fmov d8, x<sum_word>
    umov x<cached0>, v2.d[1]
    adcs x<sum_word>, x<cached0>, x<fold5>
    ins v8.d[1], x<sum_word>
    umov x<cached0>, v3.d[0]
    adcs x<sum_word>, x<cached0>, x<fold6>
    fmov d9, x<sum_word>
    umov x<cached0>, v3.d[1]
    adcs x<sum_word>, x<cached0>, x<fold7>
    ins v9.d[1], x<sum_word>
    umov x<cached0>, v4.d[0]
    adcs x<sum_word>, x<cached0>, x<fold8>
    fmov d10, x<sum_word>
    umov x<cached0>, v4.d[1]
    adcs x<sum_word>, x<cached0>, x<fold9>
    ins v10.d[1], x<sum_word>
    umov x<cached0>, v5.d[0]
    adc x<sum_word>, x<cached0>, x<fold10>
    dup v11.2d, x<sum_word>
    umov x<cached0>, v0.d[0]
    subs x<fold0>, x<cached0>, x<fold0>
    umov x<cached0>, v0.d[1]
    sbcs x<fold1>, x<cached0>, x<fold1>
    umov x<cached0>, v1.d[0]
    sbcs x<fold2>, x<cached0>, x<fold2>
    umov x<cached0>, v1.d[1]
    sbcs x<fold3>, x<cached0>, x<fold3>
    umov x<cached0>, v2.d[0]
    sbcs x<fold4>, x<cached0>, x<fold4>
    umov x<cached0>, v2.d[1]
    sbcs x<fold5>, x<cached0>, x<fold5>
    umov x<cached0>, v3.d[0]
    sbcs x<fold6>, x<cached0>, x<fold6>
    umov x<cached0>, v3.d[1]
    sbcs x<fold7>, x<cached0>, x<fold7>
    umov x<cached0>, v4.d[0]
    sbcs x<fold8>, x<cached0>, x<fold8>
    umov x<cached0>, v4.d[1]
    sbcs x<fold9>, x<cached0>, x<fold9>
    umov x<cached0>, v5.d[0]
    sbcs x<fold10>, x<cached0>, x<fold10>
    and x<r>, x<fold0>, #0xffffffffff
    add x<r>, x<r>, x<r>, lsl #4
    lsl x<injection>, x<r>, #48
    lsr x<top>, x<r>, #16
    mov x<k>, #0x11000000
    csetm x<sign>, cc
    and x<signed_k>, x<sign>, x<k>
    add x<top>, x<top>, x<sign>
    add x<top>, x<top>, x<signed_k>
    extr x<residue0>, x<fold1>, x<fold0>, #40
    adcs x<residue0>, x<residue0>, xzr
    extr x<residue1>, x<fold2>, x<fold1>, #40
    adcs x<residue1>, x<residue1>, xzr
    extr x<residue2>, x<fold3>, x<fold2>, #40
    adcs x<residue2>, x<residue2>, xzr
    extr x<residue3>, x<fold4>, x<fold3>, #40
    adcs x<residue3>, x<residue3>, xzr
    extr x<residue4>, x<fold5>, x<fold4>, #40
    adcs x<residue4>, x<residue4>, xzr
    extr x<residue5>, x<fold6>, x<fold5>, #40
    adcs x<residue5>, x<residue5>, xzr
    extr x<residue6>, x<fold7>, x<fold6>, #40
    adcs x<residue6>, x<residue6>, xzr
    extr x<residue7>, x<fold8>, x<fold7>, #40
    adcs x<residue7>, x<residue7>, xzr
    extr x<residue8>, x<fold9>, x<fold8>, #40
    adcs x<residue8>, x<residue8>, xzr
    extr x<residue9>, x<fold10>, x<fold9>, #40
    adcs x<residue9>, x<residue9>, x<injection>
    adc x<residue10>, x<top>, xzr

    // If S >= 285212672*2^640, subtract 285212672*2^640. Otherwise restore X = S-1.
    cmp x<residue10>, x<k>
    csel x<top_correction>, x<k>, xzr, cs
    sbcs x<residue0>, x<residue0>, xzr
    sbcs x<residue1>, x<residue1>, xzr
    sbcs x<residue2>, x<residue2>, xzr
    sbcs x<residue3>, x<residue3>, xzr
    sbcs x<residue4>, x<residue4>, xzr
    sbcs x<residue5>, x<residue5>, xzr
    sbcs x<residue6>, x<residue6>, xzr
    sbcs x<residue7>, x<residue7>, xzr
    sbcs x<residue8>, x<residue8>, xzr
    sbcs x<residue9>, x<residue9>, xzr
    sbc x<residue10>, x<residue10>, xzr
    sub x<residue10>, x<residue10>, x<top_correction>
    orr v0.16b, v6.16b, v6.16b
    orr v1.16b, v7.16b, v7.16b
    orr v2.16b, v8.16b, v8.16b
    orr v3.16b, v9.16b, v9.16b
    orr v4.16b, v10.16b, v10.16b
    orr v5.16b, v11.16b, v11.16b
    fmov d6, x<residue0>
    ins v6.d[1], x<residue1>
    fmov d7, x<residue2>
    ins v7.d[1], x<residue3>
    fmov d8, x<residue4>
    ins v8.d[1], x<residue5>
    fmov d9, x<residue6>
    ins v9.d[1], x<residue7>
    fmov d10, x<residue8>
    ins v10.d[1], x<residue9>
    dup v11.2d, x<residue10>
slothy_zone1_end:

slothy_zone2_begin:
    ldp x<block_a0>, x<block_a1>, [x1, #0] // @slothy:reads=[batch_word0,batch_word1]
    ldp x<block_b0>, x<block_b1>, [x1, #88] // @slothy:reads=[batch_word11,batch_word12]
    adds x<native0>, x<block_a0>, x<block_b0>
    adcs x<native1>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x1, #16] // @slothy:reads=[batch_word2,batch_word3]
    ldp x<block_b0>, x<block_b1>, [x1, #104] // @slothy:reads=[batch_word13,batch_word14]
    adcs x<native2>, x<block_a0>, x<block_b0>
    adcs x<native3>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x1, #32] // @slothy:reads=[batch_word4,batch_word5]
    ldp x<block_b0>, x<block_b1>, [x1, #120] // @slothy:reads=[batch_word15,batch_word16]
    adcs x<native4>, x<block_a0>, x<block_b0>
    adcs x<native5>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x1, #48] // @slothy:reads=[batch_word6,batch_word7]
    ldp x<block_b0>, x<block_b1>, [x1, #136] // @slothy:reads=[batch_word17,batch_word18]
    adcs x<native6>, x<block_a0>, x<block_b0>
    adcs x<native7>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x1, #64] // @slothy:reads=[batch_word8,batch_word9]
    ldp x<block_b0>, x<block_b1>, [x1, #152] // @slothy:reads=[batch_word19,batch_word20]
    adcs x<native8>, x<block_a0>, x<block_b0>
    adcs x<native9>, x<block_a1>, x<block_b1>
    ldr x<block_a0>, [x1, #80] // @slothy:reads=[batch_word10]
    ldr x<block_b0>, [x1, #168] // @slothy:reads=[batch_word21]
    adc x<native10>, x<block_a0>, x<block_b0>
    ubfx x<digit_l>, x<native0>, #0, #28
    ubfx x<digit_h>, x<native5>, #12, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d<ga0>, x<pair>
    ubfx x<digit_l>, x<native0>, #28, #28
    extr x<digit_h>, x<native6>, x<native5>, #40
    and x<digit_h>, x<digit_h>, #0xfffffff
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<ga0>.d[1], x<pair>
    extr x<digit_l>, x<native1>, x<native0>, #56
    and x<digit_l>, x<digit_l>, #0xfffffff
    ubfx x<digit_h>, x<native6>, #4, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d<ga1>, x<pair>
    ubfx x<digit_l>, x<native1>, #20, #28
    ubfx x<digit_h>, x<native6>, #32, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<ga1>.d[1], x<pair>
    extr x<digit_l>, x<native2>, x<native1>, #48
    and x<digit_l>, x<digit_l>, #0xfffffff
    extr x<digit_h>, x<native7>, x<native6>, #60
    and x<digit_h>, x<digit_h>, #0xfffffff
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d<ga2>, x<pair>
    ubfx x<digit_l>, x<native2>, #12, #28
    ubfx x<digit_h>, x<native7>, #24, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<ga2>.d[1], x<pair>
    extr x<digit_l>, x<native3>, x<native2>, #40
    and x<digit_l>, x<digit_l>, #0xfffffff
    extr x<digit_h>, x<native8>, x<native7>, #52
    and x<digit_h>, x<digit_h>, #0xfffffff
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d<ga3>, x<pair>
    ubfx x<digit_l>, x<native3>, #4, #28
    ubfx x<digit_h>, x<native8>, #16, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<ga3>.d[1], x<pair>
    ubfx x<digit_l>, x<native3>, #32, #28
    extr x<digit_h>, x<native9>, x<native8>, #44
    and x<digit_h>, x<digit_h>, #0xfffffff
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d<ga4>, x<pair>
    extr x<digit_l>, x<native4>, x<native3>, #60
    and x<digit_l>, x<digit_l>, #0xfffffff
    ubfx x<digit_h>, x<native9>, #8, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<ga4>.d[1], x<pair>
    ubfx x<digit_l>, x<native4>, #24, #28
    ubfx x<digit_h>, x<native9>, #36, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d<ga5>, x<pair>
    extr x<digit_l>, x<native5>, x<native4>, #52
    and x<digit_l>, x<digit_l>, #0xffffff
    ubfx x<digit_h>, x<native10>, #0, #31
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<ga5>.d[1], x<pair>
    extr x<upper>, x<native6>, x<native5>, #12
    adds x<left_sum0>, x<native0>, x<upper>
    extr x<upper>, x<native7>, x<native6>, #12
    adcs x<left_sum1>, x<native1>, x<upper>
    extr x<upper>, x<native8>, x<native7>, #12
    adcs x<left_sum2>, x<native2>, x<upper>
    extr x<upper>, x<native9>, x<native8>, #12
    adcs x<left_sum3>, x<native3>, x<upper>
    extr x<upper>, x<native10>, x<native9>, #12
    adcs x<left_sum4>, x<native4>, x<upper>
    lsr x<upper>, x<native10>, #12
    and x<lower>, x<native5>, #0xfff
    adc x<left_sum5>, x<lower>, x<upper>
    ldp x<block_a0>, x<block_a1>, [x2, #0] // @slothy:reads=[batch_word0,batch_word1]
    ldp x<block_b0>, x<block_b1>, [x2, #88] // @slothy:reads=[batch_word11,batch_word12]
    adds x<native0>, x<block_a0>, x<block_b0>
    adcs x<native1>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x2, #16] // @slothy:reads=[batch_word2,batch_word3]
    ldp x<block_b0>, x<block_b1>, [x2, #104] // @slothy:reads=[batch_word13,batch_word14]
    adcs x<native2>, x<block_a0>, x<block_b0>
    adcs x<native3>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x2, #32] // @slothy:reads=[batch_word4,batch_word5]
    ldp x<block_b0>, x<block_b1>, [x2, #120] // @slothy:reads=[batch_word15,batch_word16]
    adcs x<native4>, x<block_a0>, x<block_b0>
    adcs x<native5>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x2, #48] // @slothy:reads=[batch_word6,batch_word7]
    ldp x<block_b0>, x<block_b1>, [x2, #136] // @slothy:reads=[batch_word17,batch_word18]
    adcs x<native6>, x<block_a0>, x<block_b0>
    adcs x<native7>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x2, #64] // @slothy:reads=[batch_word8,batch_word9]
    ldp x<block_b0>, x<block_b1>, [x2, #152] // @slothy:reads=[batch_word19,batch_word20]
    adcs x<native8>, x<block_a0>, x<block_b0>
    adcs x<native9>, x<block_a1>, x<block_b1>
    ldr x<block_a0>, [x2, #80] // @slothy:reads=[batch_word10]
    ldr x<block_b0>, [x2, #168] // @slothy:reads=[batch_word21]
    adc x<native10>, x<block_a0>, x<block_b0>
    ubfx x<digit_l>, x<native0>, #0, #28
    ubfx x<digit_h>, x<native5>, #12, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d12, x<pair>
    ubfx x<digit_l>, x<native0>, #28, #28
    extr x<digit_h>, x<native6>, x<native5>, #40
    and x<digit_h>, x<digit_h>, #0xfffffff
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v12.d[1], x<pair>
    extr x<digit_l>, x<native1>, x<native0>, #56
    and x<digit_l>, x<digit_l>, #0xfffffff
    ubfx x<digit_h>, x<native6>, #4, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d13, x<pair>
    ubfx x<digit_l>, x<native1>, #20, #28
    ubfx x<digit_h>, x<native6>, #32, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v13.d[1], x<pair>
    extr x<digit_l>, x<native2>, x<native1>, #48
    and x<digit_l>, x<digit_l>, #0xfffffff
    extr x<digit_h>, x<native7>, x<native6>, #60
    and x<digit_h>, x<digit_h>, #0xfffffff
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d14, x<pair>
    ubfx x<digit_l>, x<native2>, #12, #28
    ubfx x<digit_h>, x<native7>, #24, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v14.d[1], x<pair>
    extr x<digit_l>, x<native3>, x<native2>, #40
    and x<digit_l>, x<digit_l>, #0xfffffff
    extr x<digit_h>, x<native8>, x<native7>, #52
    and x<digit_h>, x<digit_h>, #0xfffffff
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d15, x<pair>
    ubfx x<digit_l>, x<native3>, #4, #28
    ubfx x<digit_h>, x<native8>, #16, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v15.d[1], x<pair>
    ubfx x<digit_l>, x<native3>, #32, #28
    extr x<digit_h>, x<native9>, x<native8>, #44
    and x<digit_h>, x<digit_h>, #0xfffffff
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d16, x<pair>
    extr x<digit_l>, x<native4>, x<native3>, #60
    and x<digit_l>, x<digit_l>, #0xfffffff
    ubfx x<digit_h>, x<native9>, #8, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v16.d[1], x<pair>
    ubfx x<digit_l>, x<native4>, #24, #28
    ubfx x<digit_h>, x<native9>, #36, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d17, x<pair>
    extr x<digit_l>, x<native5>, x<native4>, #52
    and x<digit_l>, x<digit_l>, #0xffffff
    ubfx x<digit_h>, x<native10>, #0, #31
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v17.d[1], x<pair>
    extr x<upper>, x<native6>, x<native5>, #12
    adds x<right_sum0>, x<native0>, x<upper>
    extr x<upper>, x<native7>, x<native6>, #12
    adcs x<right_sum1>, x<native1>, x<upper>
    extr x<upper>, x<native8>, x<native7>, #12
    adcs x<right_sum2>, x<native2>, x<upper>
    extr x<upper>, x<native9>, x<native8>, #12
    adcs x<right_sum3>, x<native3>, x<upper>
    extr x<upper>, x<native10>, x<native9>, #12
    adcs x<right_sum4>, x<native4>, x<upper>
    lsr x<upper>, x<native10>, #12
    and x<lower>, x<native5>, #0xfff
    adc x<right_sum5>, x<lower>, x<upper>
    str q6, [x0, #0] // @slothy:writes=[batch_word0,batch_word1]
    str q7, [x0, #16] // @slothy:writes=[batch_word2,batch_word3]
    str q8, [x0, #32] // @slothy:writes=[batch_word4,batch_word5]
    str q9, [x0, #48] // @slothy:writes=[batch_word6,batch_word7]
    str q10, [x0, #64] // @slothy:writes=[batch_word8,batch_word9]
    umov x<last_real>, v11.d[0]
    str x<last_real>, [x0, #80] // @slothy:writes=[batch_word10]
    ext v6.16b, v12.16b, v12.16b, #8
    ext v7.16b, v13.16b, v13.16b, #8
    ext v8.16b, v14.16b, v14.16b, #8
    ext v9.16b, v15.16b, v15.16b, #8
    ext v10.16b, v16.16b, v16.16b, #8
    ext v11.16b, v17.16b, v17.16b, #8
    umull v<acc0>.2d, v<ga0>.2s, v12.2s
    orr v<early_diagonal0>.16b, v<acc0>.16b, v<acc0>.16b
    // Subtractive split at bit 192. Keep the absolute differences in registers.
    umull2 v<acc1>.2d, v<ga0>.4s, v6.4s
    umlal v<acc1>.2d, v<ga0>.2s, v6.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v<early_diagonal0>.2d, v<acc1>.2d, #28
    subs x<da0>, x<left_sum3>, x<left_sum0>
    sbcs x<da1>, x<left_sum4>, x<left_sum1>
    sbcs x<da2>, x<left_sum5>, x<left_sum2>
    csetm x<da_mask>, cc
    umull v<acc0>.2d, v<ga1>.2s, v12.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v12.4s
    umlal v<acc0>.2d, v<ga0>.2s, v13.2s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v<early_diagonal0>.2d, v<acc0>.2d, #56
    ushr v<early_diagonal1>.2d, v<acc0>.2d, #8
    eor x<da0>, x<da0>, x<da_mask>
    eor x<da1>, x<da1>, x<da_mask>
    eor x<da2>, x<da2>, x<da_mask>
    and x<da_bit>, x<da_mask>, #1
    adds x<da0>, x<da0>, x<da_bit>
    adcs x<da1>, x<da1>, xzr
    umull2 v<acc1>.2d, v<ga1>.4s, v6.4s
    umlal v<acc1>.2d, v<ga1>.2s, v6.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v7.4s
    umlal v<acc1>.2d, v<ga0>.2s, v7.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v<early_diagonal1>.2d, v<acc1>.2d, #20
    adc x<da2>, x<da2>, xzr
    subs x<db0>, x<right_sum3>, x<right_sum0>
    sbcs x<db1>, x<right_sum4>, x<right_sum1>
    sbcs x<db2>, x<right_sum5>, x<right_sum2>
    csetm x<db_mask>, cc
    eor x<db0>, x<db0>, x<db_mask>
    umull v<acc0>.2d, v<ga2>.2s, v12.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v12.4s
    umlal v<acc0>.2d, v<ga1>.2s, v13.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v13.4s
    umlal v<acc0>.2d, v<ga0>.2s, v14.2s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v<early_diagonal1>.2d, v<acc0>.2d, #48
    ushr v<early_diagonal2>.2d, v<acc0>.2d, #16
    eor x<db1>, x<db1>, x<db_mask>
    eor x<db2>, x<db2>, x<db_mask>
    and x<db_bit>, x<db_mask>, #1
    adds x<db0>, x<db0>, x<db_bit>
    adcs x<db1>, x<db1>, xzr
    adc x<db2>, x<db2>, xzr
    eon x<negative>, x<da_mask>, x<db_mask>

    umull2 v<acc1>.2d, v<ga2>.4s, v6.4s
    umlal v<acc1>.2d, v<ga2>.2s, v6.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v7.4s
    umlal v<acc1>.2d, v<ga1>.2s, v7.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v8.4s
    umlal v<acc1>.2d, v<ga0>.2s, v8.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v<early_diagonal2>.2d, v<acc1>.2d, #12
    dup v<native_sign>.2d, x<negative>
    subs x<leaf_da>, x<left_sum1>, x<left_sum0>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<right_sum1>, x<right_sum0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    umull v<acc0>.2d, v<ga3>.2s, v12.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v12.4s
    umlal v<acc0>.2d, v<ga2>.2s, v13.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v13.4s
    umlal v<acc0>.2d, v<ga1>.2s, v14.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v14.4s
    umlal v<acc0>.2d, v<ga0>.2s, v15.2s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v<early_diagonal2>.2d, v<acc0>.2d, #40
    ushr v<early_diagonal3>.2d, v<acc0>.2d, #24
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product0>, x<left_sum0>, x<right_sum0>
    umulh x<product1>, x<left_sum0>, x<right_sum0>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    umull2 v<acc1>.2d, v<ga3>.4s, v6.4s
    umlal v<acc1>.2d, v<ga3>.2s, v6.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v7.4s
    umlal v<acc1>.2d, v<ga2>.2s, v7.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v8.4s
    umlal v<acc1>.2d, v<ga1>.2s, v8.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v9.4s
    umlal v<acc1>.2d, v<ga0>.2s, v9.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v<early_diagonal3>.2d, v<acc1>.2d, #4
    mul x<product2>, x<left_sum1>, x<right_sum1>
    umulh x<product3>, x<left_sum1>, x<right_sum1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product2>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product3>
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product1>, x<product1>, x<leaf_cross0>
    adcs x<product2>, x<product2>, x<leaf_cross1>
    adc x<product3>, x<product3>, x<leaf_cross2>
    mul x<leaf_lo>, x<left_sum0>, x<right_sum2>
    umulh x<leaf_carry>, x<left_sum0>, x<right_sum2>
    umull v<acc0>.2d, v<ga4>.2s, v12.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v12.4s
    umlal v<acc0>.2d, v<ga3>.2s, v13.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v13.4s
    umlal v<acc0>.2d, v<ga2>.2s, v14.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v14.4s
    umlal v<acc0>.2d, v<ga1>.2s, v15.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v15.4s
    umlal v<acc0>.2d, v<ga0>.2s, v16.2s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v<early_diagonal3>.2d, v<acc0>.2d, #32
    mul x<leaf_mid>, x<left_sum1>, x<right_sum2>
    umulh x<leaf_hi>, x<left_sum1>, x<right_sum2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adc x<product4>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<right_sum0>, x<left_sum2>
    umulh x<leaf_carry>, x<right_sum0>, x<left_sum2>
    mul x<leaf_mid>, x<right_sum1>, x<left_sum2>
    umulh x<leaf_hi>, x<right_sum1>, x<left_sum2>
    umull2 v<acc1>.2d, v<ga4>.4s, v6.4s
    umlal v<acc1>.2d, v<ga4>.2s, v6.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v7.4s
    umlal v<acc1>.2d, v<ga3>.2s, v7.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v8.4s
    umlal v<acc1>.2d, v<ga2>.2s, v8.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v9.4s
    umlal v<acc1>.2d, v<ga1>.2s, v9.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v10.4s
    umlal v<acc1>.2d, v<ga0>.2s, v10.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v<early_diagonal3>.2d, v<acc1>.2d, #60
    ushr v<early_diagonal4>.2d, v<acc1>.2d, #4
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adcs x<product4>, x<product4>, x<leaf_hi>
    adc x<product5>, xzr, xzr
    mul x<leaf_lo>, x<left_sum2>, x<right_sum2>
    umulh x<leaf_hi>, x<left_sum2>, x<right_sum2>
    adds x<product4>, x<product4>, x<leaf_lo>
    adc x<product5>, x<product5>, x<leaf_hi>
    subs x<leaf_da>, x<left_sum4>, x<left_sum3>
    csetm x<leaf_ma>, cc
    umull v<acc0>.2d, v<ga5>.2s, v12.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v12.4s
    umlal v<acc0>.2d, v<ga4>.2s, v13.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v13.4s
    umlal v<acc0>.2d, v<ga3>.2s, v14.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v14.4s
    umlal v<acc0>.2d, v<ga2>.2s, v15.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v15.4s
    umlal v<acc0>.2d, v<ga1>.2s, v16.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v16.4s
    umlal v<acc0>.2d, v<ga0>.2s, v17.2s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v<early_diagonal4>.2d, v<acc0>.2d, #24
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<right_sum4>, x<right_sum3>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product6>, x<left_sum3>, x<right_sum3>
    umulh x<product7>, x<left_sum3>, x<right_sum3>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product6>
    umull2 v<acc1>.2d, v<ga5>.4s, v6.4s
    umlal v<acc1>.2d, v<ga5>.2s, v6.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v7.4s
    umlal v<acc1>.2d, v<ga4>.2s, v7.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v8.4s
    umlal v<acc1>.2d, v<ga3>.2s, v8.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v9.4s
    umlal v<acc1>.2d, v<ga2>.2s, v9.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v10.4s
    umlal v<acc1>.2d, v<ga1>.2s, v10.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v11.4s
    umlal v<acc1>.2d, v<ga0>.2s, v11.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v<early_diagonal4>.2d, v<acc1>.2d, #52
    ushr v6.2d, v<acc1>.2d, #12
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product7>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<product8>, x<left_sum4>, x<right_sum4>
    umulh x<product9>, x<left_sum4>, x<right_sum4>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product8>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product9>
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product7>, x<product7>, x<leaf_cross0>
    adcs x<product8>, x<product8>, x<leaf_cross1>
    adc x<product9>, x<product9>, x<leaf_cross2>
    mul x<leaf_lo>, x<left_sum3>, x<right_sum5>
    umulh x<leaf_carry>, x<left_sum3>, x<right_sum5>
    mul x<leaf_mid>, x<left_sum4>, x<right_sum5>
    umulh x<leaf_hi>, x<left_sum4>, x<right_sum5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    umull2 v<acc0>.2d, v<ga5>.4s, v12.4s
    umlal v<acc0>.2d, v<ga5>.2s, v13.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v13.4s
    umlal v<acc0>.2d, v<ga4>.2s, v14.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v14.4s
    umlal v<acc0>.2d, v<ga3>.2s, v15.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v15.4s
    umlal v<acc0>.2d, v<ga2>.2s, v16.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v16.4s
    umlal v<acc0>.2d, v<ga1>.2s, v17.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v17.4s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v6.2d, v<acc0>.2d, #16
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<right_sum3>, x<left_sum5>
    umulh x<leaf_carry>, x<right_sum3>, x<left_sum5>
    mul x<leaf_mid>, x<right_sum4>, x<left_sum5>
    umulh x<leaf_hi>, x<right_sum4>, x<left_sum5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, x<product10>
    umull2 v<acc1>.2d, v<ga5>.4s, v7.4s
    umlal v<acc1>.2d, v<ga5>.2s, v7.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v8.4s
    umlal v<acc1>.2d, v<ga4>.2s, v8.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v9.4s
    umlal v<acc1>.2d, v<ga3>.2s, v9.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v10.4s
    umlal v<acc1>.2d, v<ga2>.2s, v10.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v11.4s
    umlal v<acc1>.2d, v<ga1>.2s, v11.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v6.2d, v<acc1>.2d, #44
    ushr v7.2d, v<acc1>.2d, #20
    madd x<product10>, x<left_sum5>, x<right_sum5>, x<product10>
    subs x<leaf_da>, x<da1>, x<da0>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<db1>, x<db0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<middle0>, x<da0>, x<db0>
    umull2 v<acc0>.2d, v<ga5>.4s, v13.4s
    umlal v<acc0>.2d, v<ga5>.2s, v14.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v14.4s
    umlal v<acc0>.2d, v<ga4>.2s, v15.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v15.4s
    umlal v<acc0>.2d, v<ga3>.2s, v16.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v16.4s
    umlal v<acc0>.2d, v<ga2>.2s, v17.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v17.4s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v7.2d, v<acc0>.2d, #8
    umulh x<middle1>, x<da0>, x<db0>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<middle0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<middle1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<middle2>, x<da1>, x<db1>
    umulh x<middle3>, x<da1>, x<db1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<middle2>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<middle3>
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    umull2 v<acc1>.2d, v<ga5>.4s, v8.4s
    umlal v<acc1>.2d, v<ga5>.2s, v8.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v9.4s
    umlal v<acc1>.2d, v<ga4>.2s, v9.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v10.4s
    umlal v<acc1>.2d, v<ga3>.2s, v10.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v11.4s
    umlal v<acc1>.2d, v<ga2>.2s, v11.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v7.2d, v<acc1>.2d, #36
    adds x<middle1>, x<middle1>, x<leaf_cross0>
    adcs x<middle2>, x<middle2>, x<leaf_cross1>
    adc x<middle3>, x<middle3>, x<leaf_cross2>
    mul x<leaf_lo>, x<da0>, x<db2>
    umulh x<leaf_carry>, x<da0>, x<db2>
    mul x<leaf_mid>, x<da1>, x<db2>
    umulh x<leaf_hi>, x<da1>, x<db2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    umull2 v<acc0>.2d, v<ga5>.4s, v14.4s
    umlal v<acc0>.2d, v<ga5>.2s, v15.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v15.4s
    umlal v<acc0>.2d, v<ga4>.2s, v16.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v16.4s
    umlal v<acc0>.2d, v<ga3>.2s, v17.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v17.4s
    usra v<acc0>.2d, v<acc1>.2d, #28
    orr v8.16b, v<acc0>.16b, v<acc0>.16b
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    adc x<middle4>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<db0>, x<da2>
    umulh x<leaf_carry>, x<db0>, x<da2>
    mul x<leaf_mid>, x<db1>, x<da2>
    umulh x<leaf_hi>, x<db1>, x<da2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    umull2 v<acc1>.2d, v<ga5>.4s, v9.4s
    umlal v<acc1>.2d, v<ga5>.2s, v9.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v10.4s
    umlal v<acc1>.2d, v<ga4>.2s, v10.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v11.4s
    umlal v<acc1>.2d, v<ga3>.2s, v11.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v8.2d, v<acc1>.2d, #28
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    adcs x<middle4>, x<middle4>, x<leaf_hi>
    adc x<middle5>, xzr, xzr
    mul x<leaf_lo>, x<da2>, x<db2>
    umulh x<leaf_hi>, x<da2>, x<db2>
    adds x<middle4>, x<middle4>, x<leaf_lo>
    adc x<middle5>, x<middle5>, x<leaf_hi>
    umov x<negative>, v<native_sign>.d[0]
    umull2 v<acc0>.2d, v<ga5>.4s, v15.4s
    umlal v<acc0>.2d, v<ga5>.2s, v16.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v16.4s
    umlal v<acc0>.2d, v<ga4>.2s, v17.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v17.4s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v8.2d, v<acc0>.2d, #56
    ushr v9.2d, v<acc0>.2d, #8
    // Merge the diagonals and signed difference into the middle 384-bit coefficient.
    eor x<middle0>, x<middle0>, x<negative>
    eor x<middle1>, x<middle1>, x<negative>
    eor x<middle2>, x<middle2>, x<negative>
    eor x<middle3>, x<middle3>, x<negative>
    eor x<middle4>, x<middle4>, x<negative>
    eor x<middle5>, x<middle5>, x<negative>
    cmp x<negative>, #1
    umull2 v<acc1>.2d, v<ga5>.4s, v10.4s
    umlal v<acc1>.2d, v<ga5>.2s, v10.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v11.4s
    umlal v<acc1>.2d, v<ga4>.2s, v11.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v9.2d, v<acc1>.2d, #20
    adcs x<middle0>, x<middle0>, x<product0>
    adcs x<middle1>, x<middle1>, x<product1>
    adcs x<middle2>, x<middle2>, x<product2>
    adcs x<middle3>, x<middle3>, x<product3>
    adcs x<middle4>, x<middle4>, x<product4>
    adc x<middle5>, x<middle5>, x<product5>
    umull2 v<acc0>.2d, v<ga5>.4s, v16.4s
    umlal v<acc0>.2d, v<ga5>.2s, v17.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v17.4s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v9.2d, v<acc0>.2d, #48
    ushr v10.2d, v<acc0>.2d, #16
    adds x<middle0>, x<middle0>, x<product6>
    adcs x<middle1>, x<middle1>, x<product7>
    adcs x<middle2>, x<middle2>, x<product8>
    adcs x<middle3>, x<middle3>, x<product9>
    adcs x<middle4>, x<middle4>, x<product10>
    adc x<middle5>, x<middle5>, xzr
    umull2 v<acc1>.2d, v<ga5>.4s, v11.4s
    umlal v<acc1>.2d, v<ga5>.2s, v11.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v10.2d, v<acc1>.2d, #12
    adds x<product3>, x<product3>, x<middle0>
    adcs x<product4>, x<product4>, x<middle1>
    adcs x<product5>, x<product5>, x<middle2>
    adcs x<product6>, x<product6>, x<middle3>
    umull2 v<acc0>.2d, v<ga5>.4s, v17.4s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v10.2d, v<acc0>.2d, #40
    ushr v11.2d, v<acc0>.2d, #24
    adcs x<product7>, x<product7>, x<middle4>
    adcs x<product8>, x<product8>, x<middle5>
    adcs x<product9>, x<product9>, xzr
    adc x<product10>, x<product10>, xzr
    umov x<lower_block0>, v<early_diagonal0>.d[0]
    subs x<product0>, x<product0>, x<lower_block0>
    umov x<lower_block1>, v<early_diagonal1>.d[0]
    mov x<next_mask28>, #0xfffffff
    sbcs x<product1>, x<product1>, x<lower_block1>
    umov x<diagonal>, v<early_diagonal2>.d[0]
    dup v<next_digit_mask>.4s, w<next_mask28>
    sbcs x<product2>, x<product2>, x<diagonal>
    umov x<diagonal>, v<early_diagonal3>.d[0]
    sbcs x<product3>, x<product3>, x<diagonal>
    ldr d<next_slo>, [x2, #176] // @slothy:reads=[batch_word22]
    umov x<diagonal>, v<early_diagonal4>.d[0]
    sbcs x<product4>, x<product4>, x<diagonal>
    ldr d<next_shi>, [x2, #217] // @slothy:reads=[batch_word27,batch_word28]
    umov x<diagonal>, v6.d[0]
    sbcs x<product5>, x<product5>, x<diagonal>
    umov x<diagonal>, v7.d[0]
    ushr v<next_shi>.2d, v<next_shi>.2d, #4
    sbcs x<product6>, x<product6>, x<diagonal>
    umov x<diagonal>, v8.d[0]
    zip1 v<next_slices>.2d, v<next_slo>.2d, v<next_shi>.2d
    sbcs x<product7>, x<product7>, x<diagonal>
    umov x<diagonal>, v9.d[0]
    ushr v<next_upper_digits>.2d, v<next_slices>.2d, #28
    sbcs x<product8>, x<product8>, x<diagonal>
    umov x<diagonal>, v10.d[0]
    sbcs x<product9>, x<product9>, x<diagonal>
    uzp1 v12.4s, v<next_slices>.4s, v<next_upper_digits>.4s
    umov x<diagonal>, v11.d[0]
    sbc x<product10>, x<product10>, x<diagonal>
    and v12.16b, v12.16b, v<next_digit_mask>.16b
    umov x<upper_block0>, v<early_diagonal0>.d[1]
    subs x<product0>, x<product0>, x<upper_block0>
    umov x<upper_block1>, v<early_diagonal1>.d[1]
    ldr d<next_slo>, [x2, #183] // @slothy:reads=[batch_word22,batch_word23]
    sbcs x<product1>, x<product1>, x<upper_block1>
    umov x<upper_block2>, v<early_diagonal2>.d[1]
    ldr d<next_shi>, [x2, #224] // @slothy:reads=[batch_word28]
    sbcs x<product2>, x<product2>, x<upper_block2>
    umov x<upper_block3>, v<early_diagonal3>.d[1]
    ushr v<next_shi>.2d, v<next_shi>.2d, #4
    sbcs x<product3>, x<product3>, x<upper_block3>
    umov x<upper_block4>, v<early_diagonal4>.d[1]
    sbcs x<product4>, x<product4>, x<upper_block4>
    zip1 v<next_slices>.2d, v<next_slo>.2d, v<next_shi>.2d
    umov x<upper_block5>, v6.d[1]
    sbcs x<product5>, x<product5>, x<upper_block5>
    ushr v<next_upper_digits>.2d, v<next_slices>.2d, #28
    umov x<upper_block6>, v7.d[1]
    sbcs x<product6>, x<product6>, x<upper_block6>
    umov x<upper_block7>, v8.d[1]
    uzp1 v13.4s, v<next_slices>.4s, v<next_upper_digits>.4s
    sbcs x<product7>, x<product7>, x<upper_block7>
    umov x<upper_block8>, v9.d[1]
    and v13.16b, v13.16b, v<next_digit_mask>.16b
    sbcs x<product8>, x<product8>, x<upper_block8>
    umov x<upper_block9>, v10.d[1]
    sbcs x<product9>, x<product9>, x<upper_block9>
    ldr d<next_slo>, [x2, #190] // @slothy:reads=[batch_word23,batch_word24]
    umov x<upper_block10>, v11.d[1]
    sbc x<product10>, x<product10>, x<upper_block10>
    ldr d<next_shi>, [x2, #231] // @slothy:reads=[batch_word28,batch_word29]
    extr x<fragment>, x<product6>, x<product5>, #12
    adds x<upper_block0>, x<upper_block0>, x<fragment>
    ushr v<next_shi>.2d, v<next_shi>.2d, #4
    extr x<fragment>, x<product7>, x<product6>, #12
    adcs x<upper_block1>, x<upper_block1>, x<fragment>
    extr x<fragment>, x<product8>, x<product7>, #12
    zip1 v<next_slices>.2d, v<next_slo>.2d, v<next_shi>.2d
    adcs x<upper_block2>, x<upper_block2>, x<fragment>
    extr x<fragment>, x<product9>, x<product8>, #12
    ushr v<next_upper_digits>.2d, v<next_slices>.2d, #28
    adcs x<upper_block3>, x<upper_block3>, x<fragment>
    extr x<fragment>, x<product10>, x<product9>, #12
    adcs x<upper_block4>, x<upper_block4>, x<fragment>
    uzp1 v14.4s, v<next_slices>.4s, v<next_upper_digits>.4s
    lsr x<fragment>, x<product10>, #12
    adcs x<upper_block5>, x<upper_block5>, x<fragment>
    and v14.16b, v14.16b, v<next_digit_mask>.16b
    adcs x<upper_block6>, x<upper_block6>, xzr
    adcs x<upper_block7>, x<upper_block7>, xzr
    ldr d<next_slo>, [x2, #197] // @slothy:reads=[batch_word24,batch_word25]
    adcs x<upper_block8>, x<upper_block8>, xzr
    adcs x<upper_block9>, x<upper_block9>, xzr
    adc x<upper_block10>, x<upper_block10>, xzr
    ldr d<next_shi>, [x2, #238] // @slothy:reads=[batch_word29,batch_word30]
    and x<product5>, x<product5>, #0xfff
    umov x<lower_block2>, v<early_diagonal2>.d[0]
    ushr v<next_shi>.2d, v<next_shi>.2d, #4
    umov x<lower_block3>, v<early_diagonal3>.d[0]
    umov x<lower_block4>, v<early_diagonal4>.d[0]
    umov x<lower_block5>, v6.d[0]
    zip1 v<next_slices>.2d, v<next_slo>.2d, v<next_shi>.2d
    lsl x<fragment>, x<product0>, #12
    adds x<lower_block5>, x<lower_block5>, x<fragment>
    ushr v<next_upper_digits>.2d, v<next_slices>.2d, #28
    umov x<lower_block6>, v7.d[0]
    extr x<fragment>, x<product1>, x<product0>, #52
    adcs x<lower_block6>, x<lower_block6>, x<fragment>
    uzp1 v15.4s, v<next_slices>.4s, v<next_upper_digits>.4s
    umov x<lower_block7>, v8.d[0]
    extr x<fragment>, x<product2>, x<product1>, #52
    and v15.16b, v15.16b, v<next_digit_mask>.16b
    adcs x<lower_block7>, x<lower_block7>, x<fragment>
    umov x<lower_block8>, v9.d[0]
    ldr d<next_slo>, [x2, #204] // @slothy:reads=[batch_word25,batch_word26]
    extr x<fragment>, x<product3>, x<product2>, #52
    adcs x<lower_block8>, x<lower_block8>, x<fragment>
    umov x<lower_block9>, v10.d[0]
    ldr d<next_shi>, [x2, #245] // @slothy:reads=[batch_word30,batch_word31]
    extr x<fragment>, x<product4>, x<product3>, #52
    adcs x<lower_block9>, x<lower_block9>, x<fragment>
    ushr v<next_shi>.2d, v<next_shi>.2d, #4
    umov x<lower_block10>, v11.d[0]
    extr x<fragment>, x<product5>, x<product4>, #52
    adc x<lower_block10>, x<lower_block10>, x<fragment>
    zip1 v<next_slices>.2d, v<next_slo>.2d, v<next_shi>.2d
    adds x<fold0>, x<lower_block0>, x<upper_block0>
    adcs x<fold1>, x<lower_block1>, x<upper_block1>
    ushr v<next_upper_digits>.2d, v<next_slices>.2d, #28
    adcs x<fold2>, x<lower_block2>, x<upper_block2>
    adcs x<fold3>, x<lower_block3>, x<upper_block3>
    uzp1 v16.4s, v<next_slices>.4s, v<next_upper_digits>.4s
    adcs x<fold4>, x<lower_block4>, x<upper_block4>
    adcs x<fold5>, x<lower_block5>, x<upper_block5>
    adcs x<fold6>, x<lower_block6>, x<upper_block6>
    and v16.16b, v16.16b, v<next_digit_mask>.16b
    adcs x<fold7>, x<lower_block7>, x<upper_block7>
    adcs x<fold8>, x<lower_block8>, x<upper_block8>
    ldr d<next_slo>, [x2, #211] // @slothy:reads=[batch_word26,batch_word27]
    adcs x<fold9>, x<lower_block9>, x<upper_block9>
    adc x<fold10>, x<lower_block10>, x<upper_block10>
    lsl x<fragment>, x<lower_block0>, #4
    ldr d<next_shi>, [x2, #252] // @slothy:reads=[batch_word31,batch_word32]
    adds x<fold0>, x<fold0>, x<fragment>
    extr x<fragment>, x<lower_block1>, x<lower_block0>, #60
    ushr v<next_shi>.2d, v<next_shi>.2d, #4
    adcs x<fold1>, x<fold1>, x<fragment>
    extr x<fragment>, x<lower_block2>, x<lower_block1>, #60
    adcs x<fold2>, x<fold2>, x<fragment>
    zip1 v<next_slices>.2d, v<next_slo>.2d, v<next_shi>.2d
    extr x<fragment>, x<lower_block3>, x<lower_block2>, #60
    adcs x<fold3>, x<fold3>, x<fragment>
    ushr v<next_upper_digits>.2d, v<next_slices>.2d, #28
    extr x<fragment>, x<lower_block4>, x<lower_block3>, #60
    adcs x<fold4>, x<fold4>, x<fragment>
    uzp1 v17.4s, v<next_slices>.4s, v<next_upper_digits>.4s
    extr x<fragment>, x<lower_block5>, x<lower_block4>, #60
    adcs x<fold5>, x<fold5>, x<fragment>
    extr x<fragment>, x<lower_block6>, x<lower_block5>, #60
    mov x<next_mask24>, #0xffffff
    adcs x<fold6>, x<fold6>, x<fragment>
    extr x<fragment>, x<lower_block7>, x<lower_block6>, #60
    ins v<next_digit_mask>.s[2], w<next_mask24>
    adcs x<fold7>, x<fold7>, x<fragment>
    extr x<fragment>, x<lower_block8>, x<lower_block7>, #60
    adcs x<fold8>, x<fold8>, x<fragment>
    mov x<next_mask31>, #0x7fffffff
    extr x<fragment>, x<lower_block9>, x<lower_block8>, #60
    adcs x<fold9>, x<fold9>, x<fragment>
    ins v<next_digit_mask>.s[3], w<next_mask31>
    extr x<fragment>, x<lower_block10>, x<lower_block9>, #60
    adc x<fold10>, x<fold10>, x<fragment>
    and v17.16b, v17.16b, v<next_digit_mask>.16b
    ldp x<next_leaf_input0>, x<next_leaf_input1>, [x1, #176] // @slothy:reads=[batch_word22,batch_word23]
    ldp x<next_leaf_input2>, x<next_leaf_input3>, [x1, #192] // @slothy:reads=[batch_word24,batch_word25]
    ldp x<next_leaf_input4>, x<next_leaf_input5>, [x1, #208] // @slothy:reads=[batch_word26,batch_word27]
    ldp x<next_leaf_input6>, x<next_leaf_input7>, [x1, #224] // @slothy:reads=[batch_word28,batch_word29]
    ldp x<next_leaf_input8>, x<next_leaf_input9>, [x1, #240] // @slothy:reads=[batch_word30,batch_word31]
    ldr x<next_leaf_input10>, [x1, #256] // @slothy:reads=[batch_word32]
    extr x<next_upper>, x<next_leaf_input6>, x<next_leaf_input5>, #12
    adds x<next_leaf_a0>, x<next_leaf_input0>, x<next_upper>
    extr x<next_upper>, x<next_leaf_input7>, x<next_leaf_input6>, #12
    adcs x<next_leaf_a1>, x<next_leaf_input1>, x<next_upper>
    extr x<next_upper>, x<next_leaf_input8>, x<next_leaf_input7>, #12
    adcs x<next_leaf_a2>, x<next_leaf_input2>, x<next_upper>
    extr x<next_upper>, x<next_leaf_input9>, x<next_leaf_input8>, #12
    adcs x<next_leaf_a3>, x<next_leaf_input3>, x<next_upper>
    extr x<next_upper>, x<next_leaf_input10>, x<next_leaf_input9>, #12
    adcs x<next_leaf_a4>, x<next_leaf_input4>, x<next_upper>
    lsr x<next_upper>, x<next_leaf_input10>, #12
    and x<next_lower>, x<next_leaf_input5>, #0xfff
    adc x<next_leaf_a5>, x<next_lower>, x<next_upper>
    fmov d6, x<next_leaf_a0>
    ins v6.d[1], x<next_leaf_a1>
    fmov d7, x<next_leaf_a2>
    ins v7.d[1], x<next_leaf_a3>
    fmov d8, x<next_leaf_a4>
    ins v8.d[1], x<next_leaf_a5>
    ldp x<next_leaf_input0>, x<next_leaf_input1>, [x2, #176] // @slothy:reads=[batch_word22,batch_word23]
    ldp x<next_leaf_input2>, x<next_leaf_input3>, [x2, #192] // @slothy:reads=[batch_word24,batch_word25]
    ldp x<next_leaf_input4>, x<next_leaf_input5>, [x2, #208] // @slothy:reads=[batch_word26,batch_word27]
    ldp x<next_leaf_input6>, x<next_leaf_input7>, [x2, #224] // @slothy:reads=[batch_word28,batch_word29]
    ldp x<next_leaf_input8>, x<next_leaf_input9>, [x2, #240] // @slothy:reads=[batch_word30,batch_word31]
    ldr x<next_leaf_input10>, [x2, #256] // @slothy:reads=[batch_word32]
    extr x<next_upper>, x<next_leaf_input6>, x<next_leaf_input5>, #12
    adds x<next_leaf_b0>, x<next_leaf_input0>, x<next_upper>
    extr x<next_upper>, x<next_leaf_input7>, x<next_leaf_input6>, #12
    adcs x<next_leaf_b1>, x<next_leaf_input1>, x<next_upper>
    extr x<next_upper>, x<next_leaf_input8>, x<next_leaf_input7>, #12
    adcs x<next_leaf_b2>, x<next_leaf_input2>, x<next_upper>
    extr x<next_upper>, x<next_leaf_input9>, x<next_leaf_input8>, #12
    adcs x<next_leaf_b3>, x<next_leaf_input3>, x<next_upper>
    extr x<next_upper>, x<next_leaf_input10>, x<next_leaf_input9>, #12
    adcs x<next_leaf_b4>, x<next_leaf_input4>, x<next_upper>
    lsr x<next_upper>, x<next_leaf_input10>, #12
    and x<next_lower>, x<next_leaf_input5>, #0xfff
    adc x<next_leaf_b5>, x<next_lower>, x<next_upper>
    fmov d9, x<next_leaf_b0>
    ins v9.d[1], x<next_leaf_b1>
    fmov d10, x<next_leaf_b2>
    ins v10.d[1], x<next_leaf_b3>
    fmov d11, x<next_leaf_b4>
    ins v11.d[1], x<next_leaf_b5>
    umov x<cached0>, v0.d[0]
    subs x<fold0>, x<fold0>, x<cached0>
    umov x<cached0>, v0.d[1]
    sbcs x<fold1>, x<fold1>, x<cached0>
    umov x<cached0>, v1.d[0]
    sbcs x<fold2>, x<fold2>, x<cached0>
    umov x<cached0>, v1.d[1]
    sbcs x<fold3>, x<fold3>, x<cached0>
    umov x<cached0>, v2.d[0]
    sbcs x<fold4>, x<fold4>, x<cached0>
    umov x<cached0>, v2.d[1]
    sbcs x<fold5>, x<fold5>, x<cached0>
    umov x<cached0>, v3.d[0]
    sbcs x<fold6>, x<fold6>, x<cached0>
    umov x<cached0>, v3.d[1]
    sbcs x<fold7>, x<fold7>, x<cached0>
    umov x<cached0>, v4.d[0]
    sbcs x<fold8>, x<fold8>, x<cached0>
    umov x<cached0>, v4.d[1]
    sbcs x<fold9>, x<fold9>, x<cached0>
    umov x<cached0>, v5.d[0]
    sbcs x<fold10>, x<fold10>, x<cached0>
    and x<r>, x<fold0>, #0xffffffffff
    add x<r>, x<r>, x<r>, lsl #4
    mov x<next_mask28>, #0xfffffff
    lsl x<injection>, x<r>, #48
    dup v<next_digit_mask>.4s, w<next_mask28>
    lsr x<top>, x<r>, #16
    ldr d<next_slo>, [x1, #176] // @slothy:reads=[batch_word22]
    mov x<k>, #0x11000000
    ldr d<next_shi>, [x1, #217] // @slothy:reads=[batch_word27,batch_word28]
    csetm x<sign>, cc
    ushr v<next_shi>.2d, v<next_shi>.2d, #4
    and x<signed_k>, x<sign>, x<k>
    zip1 v<next_slices>.2d, v<next_slo>.2d, v<next_shi>.2d
    add x<top>, x<top>, x<sign>
    ushr v<next_upper_digits>.2d, v<next_slices>.2d, #28
    add x<top>, x<top>, x<signed_k>
    uzp1 v0.4s, v<next_slices>.4s, v<next_upper_digits>.4s
    extr x<residue0>, x<fold1>, x<fold0>, #40
    and v0.16b, v0.16b, v<next_digit_mask>.16b
    adcs x<residue0>, x<residue0>, xzr
    ldr d<next_slo>, [x1, #183] // @slothy:reads=[batch_word22,batch_word23]
    extr x<residue1>, x<fold2>, x<fold1>, #40
    ldr d<next_shi>, [x1, #224] // @slothy:reads=[batch_word28]
    adcs x<residue1>, x<residue1>, xzr
    ushr v<next_shi>.2d, v<next_shi>.2d, #4
    extr x<residue2>, x<fold3>, x<fold2>, #40
    adcs x<residue2>, x<residue2>, xzr
    zip1 v<next_slices>.2d, v<next_slo>.2d, v<next_shi>.2d
    extr x<residue3>, x<fold4>, x<fold3>, #40
    ushr v<next_upper_digits>.2d, v<next_slices>.2d, #28
    adcs x<residue3>, x<residue3>, xzr
    uzp1 v1.4s, v<next_slices>.4s, v<next_upper_digits>.4s
    extr x<residue4>, x<fold5>, x<fold4>, #40
    and v1.16b, v1.16b, v<next_digit_mask>.16b
    adcs x<residue4>, x<residue4>, xzr
    ldr d<next_slo>, [x1, #190] // @slothy:reads=[batch_word23,batch_word24]
    extr x<residue5>, x<fold6>, x<fold5>, #40
    ldr d<next_shi>, [x1, #231] // @slothy:reads=[batch_word28,batch_word29]
    adcs x<residue5>, x<residue5>, xzr
    ushr v<next_shi>.2d, v<next_shi>.2d, #4
    extr x<residue6>, x<fold7>, x<fold6>, #40
    zip1 v<next_slices>.2d, v<next_slo>.2d, v<next_shi>.2d
    adcs x<residue6>, x<residue6>, xzr
    ushr v<next_upper_digits>.2d, v<next_slices>.2d, #28
    extr x<residue7>, x<fold8>, x<fold7>, #40
    uzp1 v2.4s, v<next_slices>.4s, v<next_upper_digits>.4s
    adcs x<residue7>, x<residue7>, xzr
    and v2.16b, v2.16b, v<next_digit_mask>.16b
    extr x<residue8>, x<fold9>, x<fold8>, #40
    ldr d<next_slo>, [x1, #197] // @slothy:reads=[batch_word24,batch_word25]
    adcs x<residue8>, x<residue8>, xzr
    extr x<residue9>, x<fold10>, x<fold9>, #40
    ldr d<next_shi>, [x1, #238] // @slothy:reads=[batch_word29,batch_word30]
    adcs x<residue9>, x<residue9>, x<injection>
    ushr v<next_shi>.2d, v<next_shi>.2d, #4
    adc x<residue10>, x<top>, xzr
    zip1 v<next_slices>.2d, v<next_slo>.2d, v<next_shi>.2d

    ushr v<next_upper_digits>.2d, v<next_slices>.2d, #28
    // If S >= 285212672*2^640, subtract 285212672*2^640. Otherwise restore X = S-1.
    uzp1 v3.4s, v<next_slices>.4s, v<next_upper_digits>.4s
    cmp x<residue10>, x<k>
    and v3.16b, v3.16b, v<next_digit_mask>.16b
    csel x<top_correction>, x<k>, xzr, cs
    ldr d<next_slo>, [x1, #204] // @slothy:reads=[batch_word25,batch_word26]
    sbcs x<residue0>, x<residue0>, xzr
    ldr d<next_shi>, [x1, #245] // @slothy:reads=[batch_word30,batch_word31]
    sbcs x<residue1>, x<residue1>, xzr
    ushr v<next_shi>.2d, v<next_shi>.2d, #4
    sbcs x<residue2>, x<residue2>, xzr
    zip1 v<next_slices>.2d, v<next_slo>.2d, v<next_shi>.2d
    sbcs x<residue3>, x<residue3>, xzr
    ushr v<next_upper_digits>.2d, v<next_slices>.2d, #28
    sbcs x<residue4>, x<residue4>, xzr
    uzp1 v4.4s, v<next_slices>.4s, v<next_upper_digits>.4s
    sbcs x<residue5>, x<residue5>, xzr
    sbcs x<residue6>, x<residue6>, xzr
    and v4.16b, v4.16b, v<next_digit_mask>.16b
    sbcs x<residue7>, x<residue7>, xzr
    ldr d<next_slo>, [x1, #211] // @slothy:reads=[batch_word26,batch_word27]
    sbcs x<residue8>, x<residue8>, xzr
    ldr d<next_shi>, [x1, #252] // @slothy:reads=[batch_word31,batch_word32]
    sbcs x<residue9>, x<residue9>, xzr
    ushr v<next_shi>.2d, v<next_shi>.2d, #4
    sbc x<residue10>, x<residue10>, xzr
    zip1 v<next_slices>.2d, v<next_slo>.2d, v<next_shi>.2d
    sub x<residue10>, x<residue10>, x<top_correction>
    ushr v<next_upper_digits>.2d, v<next_slices>.2d, #28
    stp x<residue0>, x<residue1>, [x0, #88] // @slothy:writes=[batch_word11,batch_word12]
    uzp1 v5.4s, v<next_slices>.4s, v<next_upper_digits>.4s
    stp x<residue2>, x<residue3>, [x0, #104] // @slothy:writes=[batch_word13,batch_word14]
    mov x<next_mask24>, #0xffffff
    stp x<residue4>, x<residue5>, [x0, #120] // @slothy:writes=[batch_word15,batch_word16]
    ins v<next_digit_mask>.s[2], w<next_mask24>
    stp x<residue6>, x<residue7>, [x0, #136] // @slothy:writes=[batch_word17,batch_word18]
    mov x<next_mask31>, #0x7fffffff
    stp x<residue8>, x<residue9>, [x0, #152] // @slothy:writes=[batch_word19,batch_word20]
    ins v<next_digit_mask>.s[3], w<next_mask31>
    str x<residue10>, [x0, #168] // @slothy:writes=[batch_word21]
    and v5.16b, v5.16b, v<next_digit_mask>.16b
slothy_zone2_end:

slothy_zone3_begin:
    umov x<left_sum0>, v6.d[0]
    umov x<left_sum1>, v6.d[1]
    umov x<left_sum2>, v7.d[0]
    umov x<left_sum3>, v7.d[1]
    umov x<left_sum4>, v8.d[0]
    umov x<left_sum5>, v8.d[1]
    umov x<right_sum0>, v9.d[0]
    umov x<right_sum1>, v9.d[1]
    umov x<right_sum2>, v10.d[0]
    umov x<right_sum3>, v10.d[1]
    umov x<right_sum4>, v11.d[0]
    umov x<right_sum5>, v11.d[1]
    ext v6.16b, v12.16b, v12.16b, #8
    ext v7.16b, v13.16b, v13.16b, #8
    ext v8.16b, v14.16b, v14.16b, #8
    ext v9.16b, v15.16b, v15.16b, #8
    ext v10.16b, v16.16b, v16.16b, #8
    ext v11.16b, v17.16b, v17.16b, #8
    umull v<acc0>.2d, v0.2s, v12.2s
    orr v<early_diagonal0>.16b, v<acc0>.16b, v<acc0>.16b
    // Subtractive split at bit 192. Keep the absolute differences in registers.
    umull2 v<acc1>.2d, v0.4s, v6.4s
    umlal v<acc1>.2d, v0.2s, v6.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v<early_diagonal0>.2d, v<acc1>.2d, #28
    subs x<da0>, x<left_sum3>, x<left_sum0>
    sbcs x<da1>, x<left_sum4>, x<left_sum1>
    sbcs x<da2>, x<left_sum5>, x<left_sum2>
    csetm x<da_mask>, cc
    umull v<acc0>.2d, v1.2s, v12.2s
    umlal2 v<acc0>.2d, v0.4s, v12.4s
    umlal v<acc0>.2d, v0.2s, v13.2s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v<early_diagonal0>.2d, v<acc0>.2d, #56
    ushr v<early_diagonal1>.2d, v<acc0>.2d, #8
    eor x<da0>, x<da0>, x<da_mask>
    eor x<da1>, x<da1>, x<da_mask>
    eor x<da2>, x<da2>, x<da_mask>
    and x<da_bit>, x<da_mask>, #1
    adds x<da0>, x<da0>, x<da_bit>
    adcs x<da1>, x<da1>, xzr
    umull2 v<acc1>.2d, v1.4s, v6.4s
    umlal v<acc1>.2d, v1.2s, v6.2s
    umlal2 v<acc1>.2d, v0.4s, v7.4s
    umlal v<acc1>.2d, v0.2s, v7.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v<early_diagonal1>.2d, v<acc1>.2d, #20
    adc x<da2>, x<da2>, xzr
    subs x<db0>, x<right_sum3>, x<right_sum0>
    sbcs x<db1>, x<right_sum4>, x<right_sum1>
    sbcs x<db2>, x<right_sum5>, x<right_sum2>
    csetm x<db_mask>, cc
    eor x<db0>, x<db0>, x<db_mask>
    umull v<acc0>.2d, v2.2s, v12.2s
    umlal2 v<acc0>.2d, v1.4s, v12.4s
    umlal v<acc0>.2d, v1.2s, v13.2s
    umlal2 v<acc0>.2d, v0.4s, v13.4s
    umlal v<acc0>.2d, v0.2s, v14.2s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v<early_diagonal1>.2d, v<acc0>.2d, #48
    ushr v<early_diagonal2>.2d, v<acc0>.2d, #16
    eor x<db1>, x<db1>, x<db_mask>
    eor x<db2>, x<db2>, x<db_mask>
    and x<db_bit>, x<db_mask>, #1
    adds x<db0>, x<db0>, x<db_bit>
    adcs x<db1>, x<db1>, xzr
    adc x<db2>, x<db2>, xzr
    eon x<negative>, x<da_mask>, x<db_mask>

    umull2 v<acc1>.2d, v2.4s, v6.4s
    umlal v<acc1>.2d, v2.2s, v6.2s
    umlal2 v<acc1>.2d, v1.4s, v7.4s
    umlal v<acc1>.2d, v1.2s, v7.2s
    umlal2 v<acc1>.2d, v0.4s, v8.4s
    umlal v<acc1>.2d, v0.2s, v8.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v<early_diagonal2>.2d, v<acc1>.2d, #12
    dup v<native_sign>.2d, x<negative>
    subs x<leaf_da>, x<left_sum1>, x<left_sum0>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<right_sum1>, x<right_sum0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    umull v<acc0>.2d, v3.2s, v12.2s
    umlal2 v<acc0>.2d, v2.4s, v12.4s
    umlal v<acc0>.2d, v2.2s, v13.2s
    umlal2 v<acc0>.2d, v1.4s, v13.4s
    umlal v<acc0>.2d, v1.2s, v14.2s
    umlal2 v<acc0>.2d, v0.4s, v14.4s
    umlal v<acc0>.2d, v0.2s, v15.2s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v<early_diagonal2>.2d, v<acc0>.2d, #40
    ushr v<early_diagonal3>.2d, v<acc0>.2d, #24
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product0>, x<left_sum0>, x<right_sum0>
    umulh x<product1>, x<left_sum0>, x<right_sum0>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    umull2 v<acc1>.2d, v3.4s, v6.4s
    umlal v<acc1>.2d, v3.2s, v6.2s
    umlal2 v<acc1>.2d, v2.4s, v7.4s
    umlal v<acc1>.2d, v2.2s, v7.2s
    umlal2 v<acc1>.2d, v1.4s, v8.4s
    umlal v<acc1>.2d, v1.2s, v8.2s
    umlal2 v<acc1>.2d, v0.4s, v9.4s
    umlal v<acc1>.2d, v0.2s, v9.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v<early_diagonal3>.2d, v<acc1>.2d, #4
    mul x<product2>, x<left_sum1>, x<right_sum1>
    umulh x<product3>, x<left_sum1>, x<right_sum1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product2>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product3>
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product1>, x<product1>, x<leaf_cross0>
    adcs x<product2>, x<product2>, x<leaf_cross1>
    adc x<product3>, x<product3>, x<leaf_cross2>
    mul x<leaf_lo>, x<left_sum0>, x<right_sum2>
    umulh x<leaf_carry>, x<left_sum0>, x<right_sum2>
    umull v<acc0>.2d, v4.2s, v12.2s
    umlal2 v<acc0>.2d, v3.4s, v12.4s
    umlal v<acc0>.2d, v3.2s, v13.2s
    umlal2 v<acc0>.2d, v2.4s, v13.4s
    umlal v<acc0>.2d, v2.2s, v14.2s
    umlal2 v<acc0>.2d, v1.4s, v14.4s
    umlal v<acc0>.2d, v1.2s, v15.2s
    umlal2 v<acc0>.2d, v0.4s, v15.4s
    umlal v<acc0>.2d, v0.2s, v16.2s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v<early_diagonal3>.2d, v<acc0>.2d, #32
    mul x<leaf_mid>, x<left_sum1>, x<right_sum2>
    umulh x<leaf_hi>, x<left_sum1>, x<right_sum2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adc x<product4>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<right_sum0>, x<left_sum2>
    umulh x<leaf_carry>, x<right_sum0>, x<left_sum2>
    mul x<leaf_mid>, x<right_sum1>, x<left_sum2>
    umulh x<leaf_hi>, x<right_sum1>, x<left_sum2>
    umull2 v<acc1>.2d, v4.4s, v6.4s
    umlal v<acc1>.2d, v4.2s, v6.2s
    umlal2 v<acc1>.2d, v3.4s, v7.4s
    umlal v<acc1>.2d, v3.2s, v7.2s
    umlal2 v<acc1>.2d, v2.4s, v8.4s
    umlal v<acc1>.2d, v2.2s, v8.2s
    umlal2 v<acc1>.2d, v1.4s, v9.4s
    umlal v<acc1>.2d, v1.2s, v9.2s
    umlal2 v<acc1>.2d, v0.4s, v10.4s
    umlal v<acc1>.2d, v0.2s, v10.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v<early_diagonal3>.2d, v<acc1>.2d, #60
    ushr v<early_diagonal4>.2d, v<acc1>.2d, #4
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adcs x<product4>, x<product4>, x<leaf_hi>
    adc x<product5>, xzr, xzr
    mul x<leaf_lo>, x<left_sum2>, x<right_sum2>
    umulh x<leaf_hi>, x<left_sum2>, x<right_sum2>
    adds x<product4>, x<product4>, x<leaf_lo>
    adc x<product5>, x<product5>, x<leaf_hi>
    subs x<leaf_da>, x<left_sum4>, x<left_sum3>
    csetm x<leaf_ma>, cc
    umull v<acc0>.2d, v5.2s, v12.2s
    umlal2 v<acc0>.2d, v4.4s, v12.4s
    umlal v<acc0>.2d, v4.2s, v13.2s
    umlal2 v<acc0>.2d, v3.4s, v13.4s
    umlal v<acc0>.2d, v3.2s, v14.2s
    umlal2 v<acc0>.2d, v2.4s, v14.4s
    umlal v<acc0>.2d, v2.2s, v15.2s
    umlal2 v<acc0>.2d, v1.4s, v15.4s
    umlal v<acc0>.2d, v1.2s, v16.2s
    umlal2 v<acc0>.2d, v0.4s, v16.4s
    umlal v<acc0>.2d, v0.2s, v17.2s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v<early_diagonal4>.2d, v<acc0>.2d, #24
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<right_sum4>, x<right_sum3>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product6>, x<left_sum3>, x<right_sum3>
    umulh x<product7>, x<left_sum3>, x<right_sum3>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product6>
    umull2 v<acc1>.2d, v5.4s, v6.4s
    umlal v<acc1>.2d, v5.2s, v6.2s
    umlal2 v<acc1>.2d, v4.4s, v7.4s
    umlal v<acc1>.2d, v4.2s, v7.2s
    umlal2 v<acc1>.2d, v3.4s, v8.4s
    umlal v<acc1>.2d, v3.2s, v8.2s
    umlal2 v<acc1>.2d, v2.4s, v9.4s
    umlal v<acc1>.2d, v2.2s, v9.2s
    umlal2 v<acc1>.2d, v1.4s, v10.4s
    umlal v<acc1>.2d, v1.2s, v10.2s
    umlal2 v<acc1>.2d, v0.4s, v11.4s
    umlal v<acc1>.2d, v0.2s, v11.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v<early_diagonal4>.2d, v<acc1>.2d, #52
    ushr v6.2d, v<acc1>.2d, #12
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product7>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<product8>, x<left_sum4>, x<right_sum4>
    umulh x<product9>, x<left_sum4>, x<right_sum4>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product8>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product9>
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product7>, x<product7>, x<leaf_cross0>
    adcs x<product8>, x<product8>, x<leaf_cross1>
    adc x<product9>, x<product9>, x<leaf_cross2>
    mul x<leaf_lo>, x<left_sum3>, x<right_sum5>
    umulh x<leaf_carry>, x<left_sum3>, x<right_sum5>
    mul x<leaf_mid>, x<left_sum4>, x<right_sum5>
    umulh x<leaf_hi>, x<left_sum4>, x<right_sum5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    umull2 v<acc0>.2d, v5.4s, v12.4s
    umlal v<acc0>.2d, v5.2s, v13.2s
    umlal2 v<acc0>.2d, v4.4s, v13.4s
    umlal v<acc0>.2d, v4.2s, v14.2s
    umlal2 v<acc0>.2d, v3.4s, v14.4s
    umlal v<acc0>.2d, v3.2s, v15.2s
    umlal2 v<acc0>.2d, v2.4s, v15.4s
    umlal v<acc0>.2d, v2.2s, v16.2s
    umlal2 v<acc0>.2d, v1.4s, v16.4s
    umlal v<acc0>.2d, v1.2s, v17.2s
    umlal2 v<acc0>.2d, v0.4s, v17.4s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v6.2d, v<acc0>.2d, #16
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<right_sum3>, x<left_sum5>
    umulh x<leaf_carry>, x<right_sum3>, x<left_sum5>
    mul x<leaf_mid>, x<right_sum4>, x<left_sum5>
    umulh x<leaf_hi>, x<right_sum4>, x<left_sum5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, x<product10>
    umull2 v<acc1>.2d, v5.4s, v7.4s
    umlal v<acc1>.2d, v5.2s, v7.2s
    umlal2 v<acc1>.2d, v4.4s, v8.4s
    umlal v<acc1>.2d, v4.2s, v8.2s
    umlal2 v<acc1>.2d, v3.4s, v9.4s
    umlal v<acc1>.2d, v3.2s, v9.2s
    umlal2 v<acc1>.2d, v2.4s, v10.4s
    umlal v<acc1>.2d, v2.2s, v10.2s
    umlal2 v<acc1>.2d, v1.4s, v11.4s
    umlal v<acc1>.2d, v1.2s, v11.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v6.2d, v<acc1>.2d, #44
    ushr v7.2d, v<acc1>.2d, #20
    madd x<product10>, x<left_sum5>, x<right_sum5>, x<product10>
    subs x<leaf_da>, x<da1>, x<da0>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<db1>, x<db0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<middle0>, x<da0>, x<db0>
    umull2 v<acc0>.2d, v5.4s, v13.4s
    umlal v<acc0>.2d, v5.2s, v14.2s
    umlal2 v<acc0>.2d, v4.4s, v14.4s
    umlal v<acc0>.2d, v4.2s, v15.2s
    umlal2 v<acc0>.2d, v3.4s, v15.4s
    umlal v<acc0>.2d, v3.2s, v16.2s
    umlal2 v<acc0>.2d, v2.4s, v16.4s
    umlal v<acc0>.2d, v2.2s, v17.2s
    umlal2 v<acc0>.2d, v1.4s, v17.4s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v7.2d, v<acc0>.2d, #8
    umulh x<middle1>, x<da0>, x<db0>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<middle0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<middle1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<middle2>, x<da1>, x<db1>
    umulh x<middle3>, x<da1>, x<db1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<middle2>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<middle3>
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    umull2 v<acc1>.2d, v5.4s, v8.4s
    umlal v<acc1>.2d, v5.2s, v8.2s
    umlal2 v<acc1>.2d, v4.4s, v9.4s
    umlal v<acc1>.2d, v4.2s, v9.2s
    umlal2 v<acc1>.2d, v3.4s, v10.4s
    umlal v<acc1>.2d, v3.2s, v10.2s
    umlal2 v<acc1>.2d, v2.4s, v11.4s
    umlal v<acc1>.2d, v2.2s, v11.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v7.2d, v<acc1>.2d, #36
    adds x<middle1>, x<middle1>, x<leaf_cross0>
    adcs x<middle2>, x<middle2>, x<leaf_cross1>
    adc x<middle3>, x<middle3>, x<leaf_cross2>
    mul x<leaf_lo>, x<da0>, x<db2>
    umulh x<leaf_carry>, x<da0>, x<db2>
    mul x<leaf_mid>, x<da1>, x<db2>
    umulh x<leaf_hi>, x<da1>, x<db2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    umull2 v<acc0>.2d, v5.4s, v14.4s
    umlal v<acc0>.2d, v5.2s, v15.2s
    umlal2 v<acc0>.2d, v4.4s, v15.4s
    umlal v<acc0>.2d, v4.2s, v16.2s
    umlal2 v<acc0>.2d, v3.4s, v16.4s
    umlal v<acc0>.2d, v3.2s, v17.2s
    umlal2 v<acc0>.2d, v2.4s, v17.4s
    usra v<acc0>.2d, v<acc1>.2d, #28
    orr v8.16b, v<acc0>.16b, v<acc0>.16b
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    adc x<middle4>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<db0>, x<da2>
    umulh x<leaf_carry>, x<db0>, x<da2>
    mul x<leaf_mid>, x<db1>, x<da2>
    umulh x<leaf_hi>, x<db1>, x<da2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    umull2 v<acc1>.2d, v5.4s, v9.4s
    umlal v<acc1>.2d, v5.2s, v9.2s
    umlal2 v<acc1>.2d, v4.4s, v10.4s
    umlal v<acc1>.2d, v4.2s, v10.2s
    umlal2 v<acc1>.2d, v3.4s, v11.4s
    umlal v<acc1>.2d, v3.2s, v11.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v8.2d, v<acc1>.2d, #28
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    adcs x<middle4>, x<middle4>, x<leaf_hi>
    adc x<middle5>, xzr, xzr
    mul x<leaf_lo>, x<da2>, x<db2>
    umulh x<leaf_hi>, x<da2>, x<db2>
    adds x<middle4>, x<middle4>, x<leaf_lo>
    adc x<middle5>, x<middle5>, x<leaf_hi>
    umov x<negative>, v<native_sign>.d[0]
    umull2 v<acc0>.2d, v5.4s, v15.4s
    umlal v<acc0>.2d, v5.2s, v16.2s
    umlal2 v<acc0>.2d, v4.4s, v16.4s
    umlal v<acc0>.2d, v4.2s, v17.2s
    umlal2 v<acc0>.2d, v3.4s, v17.4s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v8.2d, v<acc0>.2d, #56
    ushr v9.2d, v<acc0>.2d, #8
    // Merge the diagonals and signed difference into the middle 384-bit coefficient.
    eor x<middle0>, x<middle0>, x<negative>
    eor x<middle1>, x<middle1>, x<negative>
    eor x<middle2>, x<middle2>, x<negative>
    eor x<middle3>, x<middle3>, x<negative>
    eor x<middle4>, x<middle4>, x<negative>
    eor x<middle5>, x<middle5>, x<negative>
    cmp x<negative>, #1
    umull2 v<acc1>.2d, v5.4s, v10.4s
    umlal v<acc1>.2d, v5.2s, v10.2s
    umlal2 v<acc1>.2d, v4.4s, v11.4s
    umlal v<acc1>.2d, v4.2s, v11.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v9.2d, v<acc1>.2d, #20
    adcs x<middle0>, x<middle0>, x<product0>
    adcs x<middle1>, x<middle1>, x<product1>
    adcs x<middle2>, x<middle2>, x<product2>
    adcs x<middle3>, x<middle3>, x<product3>
    adcs x<middle4>, x<middle4>, x<product4>
    adc x<middle5>, x<middle5>, x<product5>
    umull2 v<acc0>.2d, v5.4s, v16.4s
    umlal v<acc0>.2d, v5.2s, v17.2s
    umlal2 v<acc0>.2d, v4.4s, v17.4s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v9.2d, v<acc0>.2d, #48
    ushr v10.2d, v<acc0>.2d, #16
    adds x<middle0>, x<middle0>, x<product6>
    adcs x<middle1>, x<middle1>, x<product7>
    adcs x<middle2>, x<middle2>, x<product8>
    adcs x<middle3>, x<middle3>, x<product9>
    adcs x<middle4>, x<middle4>, x<product10>
    adc x<middle5>, x<middle5>, xzr
    umull2 v<acc1>.2d, v5.4s, v11.4s
    umlal v<acc1>.2d, v5.2s, v11.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v10.2d, v<acc1>.2d, #12
    adds x<product3>, x<product3>, x<middle0>
    adcs x<product4>, x<product4>, x<middle1>
    adcs x<product5>, x<product5>, x<middle2>
    adcs x<product6>, x<product6>, x<middle3>
    umull2 v<acc0>.2d, v5.4s, v17.4s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v10.2d, v<acc0>.2d, #40
    ushr v11.2d, v<acc0>.2d, #24
    adcs x<product7>, x<product7>, x<middle4>
    adcs x<product8>, x<product8>, x<middle5>
    adcs x<product9>, x<product9>, xzr
    adc x<product10>, x<product10>, xzr
    umov x<lower_block0>, v<early_diagonal0>.d[0]
    subs x<product0>, x<product0>, x<lower_block0>
    umov x<lower_block1>, v<early_diagonal1>.d[0]
    sbcs x<product1>, x<product1>, x<lower_block1>
    umov x<diagonal>, v<early_diagonal2>.d[0]
    sbcs x<product2>, x<product2>, x<diagonal>
    umov x<diagonal>, v<early_diagonal3>.d[0]
    sbcs x<product3>, x<product3>, x<diagonal>
    umov x<diagonal>, v<early_diagonal4>.d[0]
    sbcs x<product4>, x<product4>, x<diagonal>
    umov x<diagonal>, v6.d[0]
    sbcs x<product5>, x<product5>, x<diagonal>
    umov x<diagonal>, v7.d[0]
    sbcs x<product6>, x<product6>, x<diagonal>
    umov x<diagonal>, v8.d[0]
    sbcs x<product7>, x<product7>, x<diagonal>
    umov x<diagonal>, v9.d[0]
    sbcs x<product8>, x<product8>, x<diagonal>
    umov x<diagonal>, v10.d[0]
    sbcs x<product9>, x<product9>, x<diagonal>
    umov x<diagonal>, v11.d[0]
    sbc x<product10>, x<product10>, x<diagonal>
    umov x<upper_block0>, v<early_diagonal0>.d[1]
    subs x<product0>, x<product0>, x<upper_block0>
    umov x<upper_block1>, v<early_diagonal1>.d[1]
    sbcs x<product1>, x<product1>, x<upper_block1>
    umov x<upper_block2>, v<early_diagonal2>.d[1]
    sbcs x<product2>, x<product2>, x<upper_block2>
    umov x<upper_block3>, v<early_diagonal3>.d[1]
    sbcs x<product3>, x<product3>, x<upper_block3>
    umov x<upper_block4>, v<early_diagonal4>.d[1]
    sbcs x<product4>, x<product4>, x<upper_block4>
    umov x<upper_block5>, v6.d[1]
    sbcs x<product5>, x<product5>, x<upper_block5>
    umov x<upper_block6>, v7.d[1]
    sbcs x<product6>, x<product6>, x<upper_block6>
    umov x<upper_block7>, v8.d[1]
    sbcs x<product7>, x<product7>, x<upper_block7>
    umov x<upper_block8>, v9.d[1]
    sbcs x<product8>, x<product8>, x<upper_block8>
    umov x<upper_block9>, v10.d[1]
    sbcs x<product9>, x<product9>, x<upper_block9>
    umov x<upper_block10>, v11.d[1]
    sbc x<product10>, x<product10>, x<upper_block10>
    extr x<fragment>, x<product6>, x<product5>, #12
    adds x<upper_block0>, x<upper_block0>, x<fragment>
    extr x<fragment>, x<product7>, x<product6>, #12
    adcs x<upper_block1>, x<upper_block1>, x<fragment>
    extr x<fragment>, x<product8>, x<product7>, #12
    adcs x<upper_block2>, x<upper_block2>, x<fragment>
    extr x<fragment>, x<product9>, x<product8>, #12
    adcs x<upper_block3>, x<upper_block3>, x<fragment>
    extr x<fragment>, x<product10>, x<product9>, #12
    adcs x<upper_block4>, x<upper_block4>, x<fragment>
    lsr x<fragment>, x<product10>, #12
    adcs x<upper_block5>, x<upper_block5>, x<fragment>
    adcs x<upper_block6>, x<upper_block6>, xzr
    adcs x<upper_block7>, x<upper_block7>, xzr
    adcs x<upper_block8>, x<upper_block8>, xzr
    adcs x<upper_block9>, x<upper_block9>, xzr
    adc x<upper_block10>, x<upper_block10>, xzr
    and x<product5>, x<product5>, #0xfff
    umov x<lower_block2>, v<early_diagonal2>.d[0]
    umov x<lower_block3>, v<early_diagonal3>.d[0]
    umov x<lower_block4>, v<early_diagonal4>.d[0]
    umov x<lower_block5>, v6.d[0]
    lsl x<fragment>, x<product0>, #12
    adds x<lower_block5>, x<lower_block5>, x<fragment>
    umov x<lower_block6>, v7.d[0]
    extr x<fragment>, x<product1>, x<product0>, #52
    adcs x<lower_block6>, x<lower_block6>, x<fragment>
    umov x<lower_block7>, v8.d[0]
    extr x<fragment>, x<product2>, x<product1>, #52
    adcs x<lower_block7>, x<lower_block7>, x<fragment>
    umov x<lower_block8>, v9.d[0]
    extr x<fragment>, x<product3>, x<product2>, #52
    adcs x<lower_block8>, x<lower_block8>, x<fragment>
    umov x<lower_block9>, v10.d[0]
    extr x<fragment>, x<product4>, x<product3>, #52
    adcs x<lower_block9>, x<lower_block9>, x<fragment>
    umov x<lower_block10>, v11.d[0]
    extr x<fragment>, x<product5>, x<product4>, #52
    adc x<lower_block10>, x<lower_block10>, x<fragment>
    adds x<fold0>, x<lower_block0>, x<upper_block0>
    adcs x<fold1>, x<lower_block1>, x<upper_block1>
    adcs x<fold2>, x<lower_block2>, x<upper_block2>
    adcs x<fold3>, x<lower_block3>, x<upper_block3>
    adcs x<fold4>, x<lower_block4>, x<upper_block4>
    adcs x<fold5>, x<lower_block5>, x<upper_block5>
    adcs x<fold6>, x<lower_block6>, x<upper_block6>
    adcs x<fold7>, x<lower_block7>, x<upper_block7>
    adcs x<fold8>, x<lower_block8>, x<upper_block8>
    adcs x<fold9>, x<lower_block9>, x<upper_block9>
    adc x<fold10>, x<lower_block10>, x<upper_block10>
    lsl x<fragment>, x<lower_block0>, #4
    adds x<fold0>, x<fold0>, x<fragment>
    extr x<fragment>, x<lower_block1>, x<lower_block0>, #60
    adcs x<fold1>, x<fold1>, x<fragment>
    extr x<fragment>, x<lower_block2>, x<lower_block1>, #60
    adcs x<fold2>, x<fold2>, x<fragment>
    extr x<fragment>, x<lower_block3>, x<lower_block2>, #60
    adcs x<fold3>, x<fold3>, x<fragment>
    extr x<fragment>, x<lower_block4>, x<lower_block3>, #60
    adcs x<fold4>, x<fold4>, x<fragment>
    extr x<fragment>, x<lower_block5>, x<lower_block4>, #60
    adcs x<fold5>, x<fold5>, x<fragment>
    extr x<fragment>, x<lower_block6>, x<lower_block5>, #60
    adcs x<fold6>, x<fold6>, x<fragment>
    extr x<fragment>, x<lower_block7>, x<lower_block6>, #60
    adcs x<fold7>, x<fold7>, x<fragment>
    extr x<fragment>, x<lower_block8>, x<lower_block7>, #60
    adcs x<fold8>, x<fold8>, x<fragment>
    extr x<fragment>, x<lower_block9>, x<lower_block8>, #60
    adcs x<fold9>, x<fold9>, x<fragment>
    extr x<fragment>, x<lower_block10>, x<lower_block9>, #60
    adc x<fold10>, x<fold10>, x<fragment>
    fmov d0, x<fold0>
    ins v0.d[1], x<fold1>
    fmov d1, x<fold2>
    ins v1.d[1], x<fold3>
    fmov d2, x<fold4>
    ins v2.d[1], x<fold5>
    fmov d3, x<fold6>
    ins v3.d[1], x<fold7>
    fmov d4, x<fold8>
    ins v4.d[1], x<fold9>
    dup v5.2d, x<fold10>
slothy_zone3_end:

slothy_zone4_begin:
    ldp x<native0>, x<native1>, [x1, #264] // @slothy:reads=[batch_word33,batch_word34]
    ldp x<native2>, x<native3>, [x1, #280] // @slothy:reads=[batch_word35,batch_word36]
    ldp x<native4>, x<native5>, [x1, #296] // @slothy:reads=[batch_word37,batch_word38]
    ldp x<native6>, x<native7>, [x1, #312] // @slothy:reads=[batch_word39,batch_word40]
    ldp x<native8>, x<native9>, [x1, #328] // @slothy:reads=[batch_word41,batch_word42]
    ldr x<native10>, [x1, #344] // @slothy:reads=[batch_word43]
    extr x<upper>, x<native6>, x<native5>, #12
    adds x<left_sum0>, x<native0>, x<upper>
    extr x<upper>, x<native7>, x<native6>, #12
    adcs x<left_sum1>, x<native1>, x<upper>
    extr x<upper>, x<native8>, x<native7>, #12
    adcs x<left_sum2>, x<native2>, x<upper>
    extr x<upper>, x<native9>, x<native8>, #12
    adcs x<left_sum3>, x<native3>, x<upper>
    extr x<upper>, x<native10>, x<native9>, #12
    adcs x<left_sum4>, x<native4>, x<upper>
    lsr x<upper>, x<native10>, #12
    and x<lower>, x<native5>, #0xfff
    adc x<left_sum5>, x<lower>, x<upper>
    mov x<mask28>, #0xfffffff
    dup v<digit_mask>.4s, w<mask28>
    ldr d<slo>, [x1, #264] // @slothy:reads=[batch_word33]
    add x<slot1_1>, x1, #176
    ldr d<shi>, [x<slot1_1>, #129] // @slothy:reads=[batch_word38,batch_word39]
    ushr v<shi>.2d, v<shi>.2d, #4
    zip1 v<slices>.2d, v<slo>.2d, v<shi>.2d
    ushr v<upper_digits>.2d, v<slices>.2d, #28
    uzp1 v<ga0>.4s, v<slices>.4s, v<upper_digits>.4s
    and v<ga0>.16b, v<ga0>.16b, v<digit_mask>.16b
    ldr d<slo>, [x<slot1_1>, #95] // @slothy:reads=[batch_word33,batch_word34]
    ldr d<shi>, [x1, #312] // @slothy:reads=[batch_word39]
    ushr v<shi>.2d, v<shi>.2d, #4
    zip1 v<slices>.2d, v<slo>.2d, v<shi>.2d
    ushr v<upper_digits>.2d, v<slices>.2d, #28
    uzp1 v<ga1>.4s, v<slices>.4s, v<upper_digits>.4s
    and v<ga1>.16b, v<ga1>.16b, v<digit_mask>.16b
    ldr d<slo>, [x<slot1_1>, #102] // @slothy:reads=[batch_word34,batch_word35]
    ldr d<shi>, [x<slot1_1>, #143] // @slothy:reads=[batch_word39,batch_word40]
    ushr v<shi>.2d, v<shi>.2d, #4
    zip1 v<slices>.2d, v<slo>.2d, v<shi>.2d
    ushr v<upper_digits>.2d, v<slices>.2d, #28
    uzp1 v<ga2>.4s, v<slices>.4s, v<upper_digits>.4s
    and v<ga2>.16b, v<ga2>.16b, v<digit_mask>.16b
    ldr d<slo>, [x<slot1_1>, #109] // @slothy:reads=[batch_word35,batch_word36]
    ldr d<shi>, [x<slot1_1>, #150] // @slothy:reads=[batch_word40,batch_word41]
    ushr v<shi>.2d, v<shi>.2d, #4
    zip1 v<slices>.2d, v<slo>.2d, v<shi>.2d
    ushr v<upper_digits>.2d, v<slices>.2d, #28
    uzp1 v<ga3>.4s, v<slices>.4s, v<upper_digits>.4s
    and v<ga3>.16b, v<ga3>.16b, v<digit_mask>.16b
    ldr d<slo>, [x<slot1_1>, #116] // @slothy:reads=[batch_word36,batch_word37]
    ldr d<shi>, [x<slot1_1>, #157] // @slothy:reads=[batch_word41,batch_word42]
    ushr v<shi>.2d, v<shi>.2d, #4
    zip1 v<slices>.2d, v<slo>.2d, v<shi>.2d
    ushr v<upper_digits>.2d, v<slices>.2d, #28
    uzp1 v<ga4>.4s, v<slices>.4s, v<upper_digits>.4s
    and v<ga4>.16b, v<ga4>.16b, v<digit_mask>.16b
    ldr d<slo>, [x<slot1_1>, #123] // @slothy:reads=[batch_word37,batch_word38]
    ldr d<shi>, [x<slot1_1>, #164] // @slothy:reads=[batch_word42,batch_word43]
    ushr v<shi>.2d, v<shi>.2d, #4
    zip1 v<slices>.2d, v<slo>.2d, v<shi>.2d
    ushr v<upper_digits>.2d, v<slices>.2d, #28
    uzp1 v<ga5>.4s, v<slices>.4s, v<upper_digits>.4s
    mov x<mask24>, #0xffffff
    ins v<digit_mask>.s[2], w<mask24>
    mov x<mask31>, #0x7fffffff
    ins v<digit_mask>.s[3], w<mask31>
    and v<ga5>.16b, v<ga5>.16b, v<digit_mask>.16b
    ldp x<native0>, x<native1>, [x2, #264] // @slothy:reads=[batch_word33,batch_word34]
    ldp x<native2>, x<native3>, [x2, #280] // @slothy:reads=[batch_word35,batch_word36]
    ldp x<native4>, x<native5>, [x2, #296] // @slothy:reads=[batch_word37,batch_word38]
    ldp x<native6>, x<native7>, [x2, #312] // @slothy:reads=[batch_word39,batch_word40]
    ldp x<native8>, x<native9>, [x2, #328] // @slothy:reads=[batch_word41,batch_word42]
    ldr x<native10>, [x2, #344] // @slothy:reads=[batch_word43]
    extr x<upper>, x<native6>, x<native5>, #12
    adds x<right_sum0>, x<native0>, x<upper>
    extr x<upper>, x<native7>, x<native6>, #12
    adcs x<right_sum1>, x<native1>, x<upper>
    extr x<upper>, x<native8>, x<native7>, #12
    adcs x<right_sum2>, x<native2>, x<upper>
    extr x<upper>, x<native9>, x<native8>, #12
    adcs x<right_sum3>, x<native3>, x<upper>
    extr x<upper>, x<native10>, x<native9>, #12
    adcs x<right_sum4>, x<native4>, x<upper>
    lsr x<upper>, x<native10>, #12
    and x<lower>, x<native5>, #0xfff
    adc x<right_sum5>, x<lower>, x<upper>
    mov x<mask28>, #0xfffffff
    dup v<digit_mask>.4s, w<mask28>
    ldr d<slo>, [x2, #264] // @slothy:reads=[batch_word33]
    add x<slot2_1>, x2, #176
    ldr d<shi>, [x<slot2_1>, #129] // @slothy:reads=[batch_word38,batch_word39]
    ushr v<shi>.2d, v<shi>.2d, #4
    zip1 v<slices>.2d, v<slo>.2d, v<shi>.2d
    ushr v<upper_digits>.2d, v<slices>.2d, #28
    uzp1 v12.4s, v<slices>.4s, v<upper_digits>.4s
    and v12.16b, v12.16b, v<digit_mask>.16b
    ldr d<slo>, [x<slot2_1>, #95] // @slothy:reads=[batch_word33,batch_word34]
    ldr d<shi>, [x2, #312] // @slothy:reads=[batch_word39]
    ushr v<shi>.2d, v<shi>.2d, #4
    zip1 v<slices>.2d, v<slo>.2d, v<shi>.2d
    ushr v<upper_digits>.2d, v<slices>.2d, #28
    uzp1 v13.4s, v<slices>.4s, v<upper_digits>.4s
    and v13.16b, v13.16b, v<digit_mask>.16b
    ldr d<slo>, [x<slot2_1>, #102] // @slothy:reads=[batch_word34,batch_word35]
    ldr d<shi>, [x<slot2_1>, #143] // @slothy:reads=[batch_word39,batch_word40]
    ushr v<shi>.2d, v<shi>.2d, #4
    zip1 v<slices>.2d, v<slo>.2d, v<shi>.2d
    ushr v<upper_digits>.2d, v<slices>.2d, #28
    uzp1 v14.4s, v<slices>.4s, v<upper_digits>.4s
    and v14.16b, v14.16b, v<digit_mask>.16b
    ldr d<slo>, [x<slot2_1>, #109] // @slothy:reads=[batch_word35,batch_word36]
    ldr d<shi>, [x<slot2_1>, #150] // @slothy:reads=[batch_word40,batch_word41]
    ushr v<shi>.2d, v<shi>.2d, #4
    zip1 v<slices>.2d, v<slo>.2d, v<shi>.2d
    ushr v<upper_digits>.2d, v<slices>.2d, #28
    uzp1 v15.4s, v<slices>.4s, v<upper_digits>.4s
    and v15.16b, v15.16b, v<digit_mask>.16b
    ldr d<slo>, [x<slot2_1>, #116] // @slothy:reads=[batch_word36,batch_word37]
    ldr d<shi>, [x<slot2_1>, #157] // @slothy:reads=[batch_word41,batch_word42]
    ushr v<shi>.2d, v<shi>.2d, #4
    zip1 v<slices>.2d, v<slo>.2d, v<shi>.2d
    ushr v<upper_digits>.2d, v<slices>.2d, #28
    uzp1 v16.4s, v<slices>.4s, v<upper_digits>.4s
    and v16.16b, v16.16b, v<digit_mask>.16b
    ldr d<slo>, [x<slot2_1>, #123] // @slothy:reads=[batch_word37,batch_word38]
    ldr d<shi>, [x<slot2_1>, #164] // @slothy:reads=[batch_word42,batch_word43]
    ushr v<shi>.2d, v<shi>.2d, #4
    zip1 v<slices>.2d, v<slo>.2d, v<shi>.2d
    ushr v<upper_digits>.2d, v<slices>.2d, #28
    uzp1 v17.4s, v<slices>.4s, v<upper_digits>.4s
    mov x<mask24>, #0xffffff
    ins v<digit_mask>.s[2], w<mask24>
    mov x<mask31>, #0x7fffffff
    ins v<digit_mask>.s[3], w<mask31>
    and v17.16b, v17.16b, v<digit_mask>.16b
    ext v6.16b, v12.16b, v12.16b, #8
    ext v7.16b, v13.16b, v13.16b, #8
    ext v8.16b, v14.16b, v14.16b, #8
    ext v9.16b, v15.16b, v15.16b, #8
    ext v10.16b, v16.16b, v16.16b, #8
    ext v11.16b, v17.16b, v17.16b, #8
    umull v<acc0>.2d, v<ga0>.2s, v12.2s
    orr v<early_diagonal0>.16b, v<acc0>.16b, v<acc0>.16b
    // Subtractive split at bit 192. Keep the absolute differences in registers.
    umull2 v<acc1>.2d, v<ga0>.4s, v6.4s
    umlal v<acc1>.2d, v<ga0>.2s, v6.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v<early_diagonal0>.2d, v<acc1>.2d, #28
    subs x<da0>, x<left_sum3>, x<left_sum0>
    sbcs x<da1>, x<left_sum4>, x<left_sum1>
    sbcs x<da2>, x<left_sum5>, x<left_sum2>
    csetm x<da_mask>, cc
    umull v<acc0>.2d, v<ga1>.2s, v12.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v12.4s
    umlal v<acc0>.2d, v<ga0>.2s, v13.2s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v<early_diagonal0>.2d, v<acc0>.2d, #56
    ushr v<early_diagonal1>.2d, v<acc0>.2d, #8
    eor x<da0>, x<da0>, x<da_mask>
    eor x<da1>, x<da1>, x<da_mask>
    eor x<da2>, x<da2>, x<da_mask>
    and x<da_bit>, x<da_mask>, #1
    adds x<da0>, x<da0>, x<da_bit>
    adcs x<da1>, x<da1>, xzr
    umull2 v<acc1>.2d, v<ga1>.4s, v6.4s
    umlal v<acc1>.2d, v<ga1>.2s, v6.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v7.4s
    umlal v<acc1>.2d, v<ga0>.2s, v7.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v<early_diagonal1>.2d, v<acc1>.2d, #20
    adc x<da2>, x<da2>, xzr
    subs x<db0>, x<right_sum3>, x<right_sum0>
    sbcs x<db1>, x<right_sum4>, x<right_sum1>
    sbcs x<db2>, x<right_sum5>, x<right_sum2>
    csetm x<db_mask>, cc
    eor x<db0>, x<db0>, x<db_mask>
    umull v<acc0>.2d, v<ga2>.2s, v12.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v12.4s
    umlal v<acc0>.2d, v<ga1>.2s, v13.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v13.4s
    umlal v<acc0>.2d, v<ga0>.2s, v14.2s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v<early_diagonal1>.2d, v<acc0>.2d, #48
    ushr v<early_diagonal2>.2d, v<acc0>.2d, #16
    eor x<db1>, x<db1>, x<db_mask>
    eor x<db2>, x<db2>, x<db_mask>
    and x<db_bit>, x<db_mask>, #1
    adds x<db0>, x<db0>, x<db_bit>
    adcs x<db1>, x<db1>, xzr
    adc x<db2>, x<db2>, xzr
    eon x<negative>, x<da_mask>, x<db_mask>

    umull2 v<acc1>.2d, v<ga2>.4s, v6.4s
    umlal v<acc1>.2d, v<ga2>.2s, v6.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v7.4s
    umlal v<acc1>.2d, v<ga1>.2s, v7.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v8.4s
    umlal v<acc1>.2d, v<ga0>.2s, v8.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v<early_diagonal2>.2d, v<acc1>.2d, #12
    dup v<native_sign>.2d, x<negative>
    subs x<leaf_da>, x<left_sum1>, x<left_sum0>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<right_sum1>, x<right_sum0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    umull v<acc0>.2d, v<ga3>.2s, v12.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v12.4s
    umlal v<acc0>.2d, v<ga2>.2s, v13.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v13.4s
    umlal v<acc0>.2d, v<ga1>.2s, v14.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v14.4s
    umlal v<acc0>.2d, v<ga0>.2s, v15.2s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v<early_diagonal2>.2d, v<acc0>.2d, #40
    ushr v<early_diagonal3>.2d, v<acc0>.2d, #24
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product0>, x<left_sum0>, x<right_sum0>
    umulh x<product1>, x<left_sum0>, x<right_sum0>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    umull2 v<acc1>.2d, v<ga3>.4s, v6.4s
    umlal v<acc1>.2d, v<ga3>.2s, v6.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v7.4s
    umlal v<acc1>.2d, v<ga2>.2s, v7.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v8.4s
    umlal v<acc1>.2d, v<ga1>.2s, v8.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v9.4s
    umlal v<acc1>.2d, v<ga0>.2s, v9.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v<early_diagonal3>.2d, v<acc1>.2d, #4
    mul x<product2>, x<left_sum1>, x<right_sum1>
    umulh x<product3>, x<left_sum1>, x<right_sum1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product2>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product3>
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product1>, x<product1>, x<leaf_cross0>
    adcs x<product2>, x<product2>, x<leaf_cross1>
    adc x<product3>, x<product3>, x<leaf_cross2>
    mul x<leaf_lo>, x<left_sum0>, x<right_sum2>
    umulh x<leaf_carry>, x<left_sum0>, x<right_sum2>
    umull v<acc0>.2d, v<ga4>.2s, v12.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v12.4s
    umlal v<acc0>.2d, v<ga3>.2s, v13.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v13.4s
    umlal v<acc0>.2d, v<ga2>.2s, v14.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v14.4s
    umlal v<acc0>.2d, v<ga1>.2s, v15.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v15.4s
    umlal v<acc0>.2d, v<ga0>.2s, v16.2s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v<early_diagonal3>.2d, v<acc0>.2d, #32
    mul x<leaf_mid>, x<left_sum1>, x<right_sum2>
    umulh x<leaf_hi>, x<left_sum1>, x<right_sum2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adc x<product4>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<right_sum0>, x<left_sum2>
    umulh x<leaf_carry>, x<right_sum0>, x<left_sum2>
    mul x<leaf_mid>, x<right_sum1>, x<left_sum2>
    umulh x<leaf_hi>, x<right_sum1>, x<left_sum2>
    umull2 v<acc1>.2d, v<ga4>.4s, v6.4s
    umlal v<acc1>.2d, v<ga4>.2s, v6.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v7.4s
    umlal v<acc1>.2d, v<ga3>.2s, v7.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v8.4s
    umlal v<acc1>.2d, v<ga2>.2s, v8.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v9.4s
    umlal v<acc1>.2d, v<ga1>.2s, v9.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v10.4s
    umlal v<acc1>.2d, v<ga0>.2s, v10.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v<early_diagonal3>.2d, v<acc1>.2d, #60
    ushr v<early_diagonal4>.2d, v<acc1>.2d, #4
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adcs x<product4>, x<product4>, x<leaf_hi>
    adc x<product5>, xzr, xzr
    mul x<leaf_lo>, x<left_sum2>, x<right_sum2>
    umulh x<leaf_hi>, x<left_sum2>, x<right_sum2>
    adds x<product4>, x<product4>, x<leaf_lo>
    adc x<product5>, x<product5>, x<leaf_hi>
    subs x<leaf_da>, x<left_sum4>, x<left_sum3>
    csetm x<leaf_ma>, cc
    umull v<acc0>.2d, v<ga5>.2s, v12.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v12.4s
    umlal v<acc0>.2d, v<ga4>.2s, v13.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v13.4s
    umlal v<acc0>.2d, v<ga3>.2s, v14.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v14.4s
    umlal v<acc0>.2d, v<ga2>.2s, v15.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v15.4s
    umlal v<acc0>.2d, v<ga1>.2s, v16.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v16.4s
    umlal v<acc0>.2d, v<ga0>.2s, v17.2s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v<early_diagonal4>.2d, v<acc0>.2d, #24
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<right_sum4>, x<right_sum3>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product6>, x<left_sum3>, x<right_sum3>
    umulh x<product7>, x<left_sum3>, x<right_sum3>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product6>
    umull2 v<acc1>.2d, v<ga5>.4s, v6.4s
    umlal v<acc1>.2d, v<ga5>.2s, v6.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v7.4s
    umlal v<acc1>.2d, v<ga4>.2s, v7.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v8.4s
    umlal v<acc1>.2d, v<ga3>.2s, v8.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v9.4s
    umlal v<acc1>.2d, v<ga2>.2s, v9.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v10.4s
    umlal v<acc1>.2d, v<ga1>.2s, v10.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v11.4s
    umlal v<acc1>.2d, v<ga0>.2s, v11.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v<early_diagonal4>.2d, v<acc1>.2d, #52
    ushr v6.2d, v<acc1>.2d, #12
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product7>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<product8>, x<left_sum4>, x<right_sum4>
    umulh x<product9>, x<left_sum4>, x<right_sum4>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product8>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product9>
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product7>, x<product7>, x<leaf_cross0>
    adcs x<product8>, x<product8>, x<leaf_cross1>
    adc x<product9>, x<product9>, x<leaf_cross2>
    mul x<leaf_lo>, x<left_sum3>, x<right_sum5>
    umulh x<leaf_carry>, x<left_sum3>, x<right_sum5>
    mul x<leaf_mid>, x<left_sum4>, x<right_sum5>
    umulh x<leaf_hi>, x<left_sum4>, x<right_sum5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    umull2 v<acc0>.2d, v<ga5>.4s, v12.4s
    umlal v<acc0>.2d, v<ga5>.2s, v13.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v13.4s
    umlal v<acc0>.2d, v<ga4>.2s, v14.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v14.4s
    umlal v<acc0>.2d, v<ga3>.2s, v15.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v15.4s
    umlal v<acc0>.2d, v<ga2>.2s, v16.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v16.4s
    umlal v<acc0>.2d, v<ga1>.2s, v17.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v17.4s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v6.2d, v<acc0>.2d, #16
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<right_sum3>, x<left_sum5>
    umulh x<leaf_carry>, x<right_sum3>, x<left_sum5>
    mul x<leaf_mid>, x<right_sum4>, x<left_sum5>
    umulh x<leaf_hi>, x<right_sum4>, x<left_sum5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, x<product10>
    umull2 v<acc1>.2d, v<ga5>.4s, v7.4s
    umlal v<acc1>.2d, v<ga5>.2s, v7.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v8.4s
    umlal v<acc1>.2d, v<ga4>.2s, v8.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v9.4s
    umlal v<acc1>.2d, v<ga3>.2s, v9.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v10.4s
    umlal v<acc1>.2d, v<ga2>.2s, v10.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v11.4s
    umlal v<acc1>.2d, v<ga1>.2s, v11.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v6.2d, v<acc1>.2d, #44
    ushr v7.2d, v<acc1>.2d, #20
    madd x<product10>, x<left_sum5>, x<right_sum5>, x<product10>
    subs x<leaf_da>, x<da1>, x<da0>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<db1>, x<db0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<middle0>, x<da0>, x<db0>
    umull2 v<acc0>.2d, v<ga5>.4s, v13.4s
    umlal v<acc0>.2d, v<ga5>.2s, v14.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v14.4s
    umlal v<acc0>.2d, v<ga4>.2s, v15.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v15.4s
    umlal v<acc0>.2d, v<ga3>.2s, v16.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v16.4s
    umlal v<acc0>.2d, v<ga2>.2s, v17.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v17.4s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v7.2d, v<acc0>.2d, #8
    umulh x<middle1>, x<da0>, x<db0>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<middle0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<middle1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<middle2>, x<da1>, x<db1>
    umulh x<middle3>, x<da1>, x<db1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<middle2>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<middle3>
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    umull2 v<acc1>.2d, v<ga5>.4s, v8.4s
    umlal v<acc1>.2d, v<ga5>.2s, v8.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v9.4s
    umlal v<acc1>.2d, v<ga4>.2s, v9.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v10.4s
    umlal v<acc1>.2d, v<ga3>.2s, v10.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v11.4s
    umlal v<acc1>.2d, v<ga2>.2s, v11.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v7.2d, v<acc1>.2d, #36
    adds x<middle1>, x<middle1>, x<leaf_cross0>
    adcs x<middle2>, x<middle2>, x<leaf_cross1>
    adc x<middle3>, x<middle3>, x<leaf_cross2>
    mul x<leaf_lo>, x<da0>, x<db2>
    umulh x<leaf_carry>, x<da0>, x<db2>
    mul x<leaf_mid>, x<da1>, x<db2>
    umulh x<leaf_hi>, x<da1>, x<db2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    umull2 v<acc0>.2d, v<ga5>.4s, v14.4s
    umlal v<acc0>.2d, v<ga5>.2s, v15.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v15.4s
    umlal v<acc0>.2d, v<ga4>.2s, v16.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v16.4s
    umlal v<acc0>.2d, v<ga3>.2s, v17.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v17.4s
    usra v<acc0>.2d, v<acc1>.2d, #28
    orr v8.16b, v<acc0>.16b, v<acc0>.16b
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    adc x<middle4>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<db0>, x<da2>
    umulh x<leaf_carry>, x<db0>, x<da2>
    mul x<leaf_mid>, x<db1>, x<da2>
    umulh x<leaf_hi>, x<db1>, x<da2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    umull2 v<acc1>.2d, v<ga5>.4s, v9.4s
    umlal v<acc1>.2d, v<ga5>.2s, v9.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v10.4s
    umlal v<acc1>.2d, v<ga4>.2s, v10.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v11.4s
    umlal v<acc1>.2d, v<ga3>.2s, v11.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v8.2d, v<acc1>.2d, #28
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    adcs x<middle4>, x<middle4>, x<leaf_hi>
    adc x<middle5>, xzr, xzr
    mul x<leaf_lo>, x<da2>, x<db2>
    umulh x<leaf_hi>, x<da2>, x<db2>
    adds x<middle4>, x<middle4>, x<leaf_lo>
    adc x<middle5>, x<middle5>, x<leaf_hi>
    umov x<negative>, v<native_sign>.d[0]
    umull2 v<acc0>.2d, v<ga5>.4s, v15.4s
    umlal v<acc0>.2d, v<ga5>.2s, v16.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v16.4s
    umlal v<acc0>.2d, v<ga4>.2s, v17.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v17.4s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v8.2d, v<acc0>.2d, #56
    ushr v9.2d, v<acc0>.2d, #8
    // Merge the diagonals and signed difference into the middle 384-bit coefficient.
    eor x<middle0>, x<middle0>, x<negative>
    eor x<middle1>, x<middle1>, x<negative>
    eor x<middle2>, x<middle2>, x<negative>
    eor x<middle3>, x<middle3>, x<negative>
    eor x<middle4>, x<middle4>, x<negative>
    eor x<middle5>, x<middle5>, x<negative>
    cmp x<negative>, #1
    umull2 v<acc1>.2d, v<ga5>.4s, v10.4s
    umlal v<acc1>.2d, v<ga5>.2s, v10.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v11.4s
    umlal v<acc1>.2d, v<ga4>.2s, v11.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v9.2d, v<acc1>.2d, #20
    adcs x<middle0>, x<middle0>, x<product0>
    adcs x<middle1>, x<middle1>, x<product1>
    adcs x<middle2>, x<middle2>, x<product2>
    adcs x<middle3>, x<middle3>, x<product3>
    adcs x<middle4>, x<middle4>, x<product4>
    adc x<middle5>, x<middle5>, x<product5>
    umull2 v<acc0>.2d, v<ga5>.4s, v16.4s
    umlal v<acc0>.2d, v<ga5>.2s, v17.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v17.4s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v9.2d, v<acc0>.2d, #48
    ushr v10.2d, v<acc0>.2d, #16
    adds x<middle0>, x<middle0>, x<product6>
    adcs x<middle1>, x<middle1>, x<product7>
    adcs x<middle2>, x<middle2>, x<product8>
    adcs x<middle3>, x<middle3>, x<product9>
    adcs x<middle4>, x<middle4>, x<product10>
    adc x<middle5>, x<middle5>, xzr
    umull2 v<acc1>.2d, v<ga5>.4s, v11.4s
    umlal v<acc1>.2d, v<ga5>.2s, v11.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v10.2d, v<acc1>.2d, #12
    adds x<product3>, x<product3>, x<middle0>
    adcs x<product4>, x<product4>, x<middle1>
    adcs x<product5>, x<product5>, x<middle2>
    adcs x<product6>, x<product6>, x<middle3>
    umull2 v<acc0>.2d, v<ga5>.4s, v17.4s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v10.2d, v<acc0>.2d, #40
    ushr v11.2d, v<acc0>.2d, #24
    adcs x<product7>, x<product7>, x<middle4>
    adcs x<product8>, x<product8>, x<middle5>
    adcs x<product9>, x<product9>, xzr
    adc x<product10>, x<product10>, xzr
    umov x<lower_block0>, v<early_diagonal0>.d[0]
    subs x<product0>, x<product0>, x<lower_block0>
    umov x<lower_block1>, v<early_diagonal1>.d[0]
    sbcs x<product1>, x<product1>, x<lower_block1>
    umov x<diagonal>, v<early_diagonal2>.d[0]
    sbcs x<product2>, x<product2>, x<diagonal>
    umov x<diagonal>, v<early_diagonal3>.d[0]
    sbcs x<product3>, x<product3>, x<diagonal>
    umov x<diagonal>, v<early_diagonal4>.d[0]
    sbcs x<product4>, x<product4>, x<diagonal>
    umov x<diagonal>, v6.d[0]
    sbcs x<product5>, x<product5>, x<diagonal>
    umov x<diagonal>, v7.d[0]
    sbcs x<product6>, x<product6>, x<diagonal>
    umov x<diagonal>, v8.d[0]
    sbcs x<product7>, x<product7>, x<diagonal>
    umov x<diagonal>, v9.d[0]
    sbcs x<product8>, x<product8>, x<diagonal>
    umov x<diagonal>, v10.d[0]
    sbcs x<product9>, x<product9>, x<diagonal>
    umov x<diagonal>, v11.d[0]
    sbc x<product10>, x<product10>, x<diagonal>
    umov x<upper_block0>, v<early_diagonal0>.d[1]
    subs x<product0>, x<product0>, x<upper_block0>
    umov x<upper_block1>, v<early_diagonal1>.d[1]
    sbcs x<product1>, x<product1>, x<upper_block1>
    umov x<upper_block2>, v<early_diagonal2>.d[1]
    sbcs x<product2>, x<product2>, x<upper_block2>
    umov x<upper_block3>, v<early_diagonal3>.d[1]
    sbcs x<product3>, x<product3>, x<upper_block3>
    umov x<upper_block4>, v<early_diagonal4>.d[1]
    sbcs x<product4>, x<product4>, x<upper_block4>
    umov x<upper_block5>, v6.d[1]
    sbcs x<product5>, x<product5>, x<upper_block5>
    umov x<upper_block6>, v7.d[1]
    sbcs x<product6>, x<product6>, x<upper_block6>
    umov x<upper_block7>, v8.d[1]
    sbcs x<product7>, x<product7>, x<upper_block7>
    umov x<upper_block8>, v9.d[1]
    sbcs x<product8>, x<product8>, x<upper_block8>
    umov x<upper_block9>, v10.d[1]
    sbcs x<product9>, x<product9>, x<upper_block9>
    umov x<upper_block10>, v11.d[1]
    sbc x<product10>, x<product10>, x<upper_block10>
    extr x<fragment>, x<product6>, x<product5>, #12
    adds x<upper_block0>, x<upper_block0>, x<fragment>
    extr x<fragment>, x<product7>, x<product6>, #12
    adcs x<upper_block1>, x<upper_block1>, x<fragment>
    extr x<fragment>, x<product8>, x<product7>, #12
    adcs x<upper_block2>, x<upper_block2>, x<fragment>
    extr x<fragment>, x<product9>, x<product8>, #12
    adcs x<upper_block3>, x<upper_block3>, x<fragment>
    extr x<fragment>, x<product10>, x<product9>, #12
    adcs x<upper_block4>, x<upper_block4>, x<fragment>
    lsr x<fragment>, x<product10>, #12
    adcs x<upper_block5>, x<upper_block5>, x<fragment>
    adcs x<upper_block6>, x<upper_block6>, xzr
    adcs x<upper_block7>, x<upper_block7>, xzr
    adcs x<upper_block8>, x<upper_block8>, xzr
    adcs x<upper_block9>, x<upper_block9>, xzr
    adc x<upper_block10>, x<upper_block10>, xzr
    and x<product5>, x<product5>, #0xfff
    umov x<lower_block2>, v<early_diagonal2>.d[0]
    umov x<lower_block3>, v<early_diagonal3>.d[0]
    umov x<lower_block4>, v<early_diagonal4>.d[0]
    umov x<lower_block5>, v6.d[0]
    lsl x<fragment>, x<product0>, #12
    adds x<lower_block5>, x<lower_block5>, x<fragment>
    umov x<lower_block6>, v7.d[0]
    extr x<fragment>, x<product1>, x<product0>, #52
    adcs x<lower_block6>, x<lower_block6>, x<fragment>
    umov x<lower_block7>, v8.d[0]
    extr x<fragment>, x<product2>, x<product1>, #52
    adcs x<lower_block7>, x<lower_block7>, x<fragment>
    umov x<lower_block8>, v9.d[0]
    extr x<fragment>, x<product3>, x<product2>, #52
    adcs x<lower_block8>, x<lower_block8>, x<fragment>
    umov x<lower_block9>, v10.d[0]
    extr x<fragment>, x<product4>, x<product3>, #52
    adcs x<lower_block9>, x<lower_block9>, x<fragment>
    umov x<lower_block10>, v11.d[0]
    extr x<fragment>, x<product5>, x<product4>, #52
    adc x<lower_block10>, x<lower_block10>, x<fragment>
    adds x<fold0>, x<lower_block0>, x<upper_block0>
    adcs x<fold1>, x<lower_block1>, x<upper_block1>
    adcs x<fold2>, x<lower_block2>, x<upper_block2>
    adcs x<fold3>, x<lower_block3>, x<upper_block3>
    adcs x<fold4>, x<lower_block4>, x<upper_block4>
    adcs x<fold5>, x<lower_block5>, x<upper_block5>
    adcs x<fold6>, x<lower_block6>, x<upper_block6>
    adcs x<fold7>, x<lower_block7>, x<upper_block7>
    adcs x<fold8>, x<lower_block8>, x<upper_block8>
    adcs x<fold9>, x<lower_block9>, x<upper_block9>
    adc x<fold10>, x<lower_block10>, x<upper_block10>
    lsl x<fragment>, x<lower_block0>, #4
    adds x<fold0>, x<fold0>, x<fragment>
    extr x<fragment>, x<lower_block1>, x<lower_block0>, #60
    adcs x<fold1>, x<fold1>, x<fragment>
    extr x<fragment>, x<lower_block2>, x<lower_block1>, #60
    adcs x<fold2>, x<fold2>, x<fragment>
    extr x<fragment>, x<lower_block3>, x<lower_block2>, #60
    adcs x<fold3>, x<fold3>, x<fragment>
    extr x<fragment>, x<lower_block4>, x<lower_block3>, #60
    adcs x<fold4>, x<fold4>, x<fragment>
    extr x<fragment>, x<lower_block5>, x<lower_block4>, #60
    adcs x<fold5>, x<fold5>, x<fragment>
    extr x<fragment>, x<lower_block6>, x<lower_block5>, #60
    adcs x<fold6>, x<fold6>, x<fragment>
    extr x<fragment>, x<lower_block7>, x<lower_block6>, #60
    adcs x<fold7>, x<fold7>, x<fragment>
    extr x<fragment>, x<lower_block8>, x<lower_block7>, #60
    adcs x<fold8>, x<fold8>, x<fragment>
    extr x<fragment>, x<lower_block9>, x<lower_block8>, #60
    adcs x<fold9>, x<fold9>, x<fragment>
    extr x<fragment>, x<lower_block10>, x<lower_block9>, #60
    adc x<fold10>, x<fold10>, x<fragment>
    umov x<cached0>, v0.d[0]
    adds x<sum_word>, x<cached0>, x<fold0>
    fmov d6, x<sum_word>
    umov x<cached0>, v0.d[1]
    adcs x<sum_word>, x<cached0>, x<fold1>
    ins v6.d[1], x<sum_word>
    umov x<cached0>, v1.d[0]
    adcs x<sum_word>, x<cached0>, x<fold2>
    fmov d7, x<sum_word>
    umov x<cached0>, v1.d[1]
    adcs x<sum_word>, x<cached0>, x<fold3>
    ins v7.d[1], x<sum_word>
    umov x<cached0>, v2.d[0]
    adcs x<sum_word>, x<cached0>, x<fold4>
    fmov d8, x<sum_word>
    umov x<cached0>, v2.d[1]
    adcs x<sum_word>, x<cached0>, x<fold5>
    ins v8.d[1], x<sum_word>
    umov x<cached0>, v3.d[0]
    adcs x<sum_word>, x<cached0>, x<fold6>
    fmov d9, x<sum_word>
    umov x<cached0>, v3.d[1]
    adcs x<sum_word>, x<cached0>, x<fold7>
    ins v9.d[1], x<sum_word>
    umov x<cached0>, v4.d[0]
    adcs x<sum_word>, x<cached0>, x<fold8>
    fmov d10, x<sum_word>
    umov x<cached0>, v4.d[1]
    adcs x<sum_word>, x<cached0>, x<fold9>
    ins v10.d[1], x<sum_word>
    umov x<cached0>, v5.d[0]
    adc x<sum_word>, x<cached0>, x<fold10>
    dup v11.2d, x<sum_word>
    umov x<cached0>, v0.d[0]
    subs x<fold0>, x<cached0>, x<fold0>
    umov x<cached0>, v0.d[1]
    sbcs x<fold1>, x<cached0>, x<fold1>
    umov x<cached0>, v1.d[0]
    sbcs x<fold2>, x<cached0>, x<fold2>
    umov x<cached0>, v1.d[1]
    sbcs x<fold3>, x<cached0>, x<fold3>
    umov x<cached0>, v2.d[0]
    sbcs x<fold4>, x<cached0>, x<fold4>
    umov x<cached0>, v2.d[1]
    sbcs x<fold5>, x<cached0>, x<fold5>
    umov x<cached0>, v3.d[0]
    sbcs x<fold6>, x<cached0>, x<fold6>
    umov x<cached0>, v3.d[1]
    sbcs x<fold7>, x<cached0>, x<fold7>
    umov x<cached0>, v4.d[0]
    sbcs x<fold8>, x<cached0>, x<fold8>
    umov x<cached0>, v4.d[1]
    sbcs x<fold9>, x<cached0>, x<fold9>
    umov x<cached0>, v5.d[0]
    sbcs x<fold10>, x<cached0>, x<fold10>
    and x<r>, x<fold0>, #0xffffffffff
    add x<r>, x<r>, x<r>, lsl #4
    lsl x<injection>, x<r>, #48
    lsr x<top>, x<r>, #16
    mov x<k>, #0x11000000
    csetm x<sign>, cc
    and x<signed_k>, x<sign>, x<k>
    add x<top>, x<top>, x<sign>
    add x<top>, x<top>, x<signed_k>
    extr x<residue0>, x<fold1>, x<fold0>, #40
    adcs x<residue0>, x<residue0>, xzr
    extr x<residue1>, x<fold2>, x<fold1>, #40
    adcs x<residue1>, x<residue1>, xzr
    extr x<residue2>, x<fold3>, x<fold2>, #40
    adcs x<residue2>, x<residue2>, xzr
    extr x<residue3>, x<fold4>, x<fold3>, #40
    adcs x<residue3>, x<residue3>, xzr
    extr x<residue4>, x<fold5>, x<fold4>, #40
    adcs x<residue4>, x<residue4>, xzr
    extr x<residue5>, x<fold6>, x<fold5>, #40
    adcs x<residue5>, x<residue5>, xzr
    extr x<residue6>, x<fold7>, x<fold6>, #40
    adcs x<residue6>, x<residue6>, xzr
    extr x<residue7>, x<fold8>, x<fold7>, #40
    adcs x<residue7>, x<residue7>, xzr
    extr x<residue8>, x<fold9>, x<fold8>, #40
    adcs x<residue8>, x<residue8>, xzr
    extr x<residue9>, x<fold10>, x<fold9>, #40
    adcs x<residue9>, x<residue9>, x<injection>
    adc x<residue10>, x<top>, xzr

    // If S >= 285212672*2^640, subtract 285212672*2^640. Otherwise restore X = S-1.
    cmp x<residue10>, x<k>
    csel x<top_correction>, x<k>, xzr, cs
    sbcs x<residue0>, x<residue0>, xzr
    sbcs x<residue1>, x<residue1>, xzr
    sbcs x<residue2>, x<residue2>, xzr
    sbcs x<residue3>, x<residue3>, xzr
    sbcs x<residue4>, x<residue4>, xzr
    sbcs x<residue5>, x<residue5>, xzr
    sbcs x<residue6>, x<residue6>, xzr
    sbcs x<residue7>, x<residue7>, xzr
    sbcs x<residue8>, x<residue8>, xzr
    sbcs x<residue9>, x<residue9>, xzr
    sbc x<residue10>, x<residue10>, xzr
    sub x<residue10>, x<residue10>, x<top_correction>
    orr v0.16b, v6.16b, v6.16b
    orr v1.16b, v7.16b, v7.16b
    orr v2.16b, v8.16b, v8.16b
    orr v3.16b, v9.16b, v9.16b
    orr v4.16b, v10.16b, v10.16b
    orr v5.16b, v11.16b, v11.16b
    fmov d6, x<residue0>
    ins v6.d[1], x<residue1>
    fmov d7, x<residue2>
    ins v7.d[1], x<residue3>
    fmov d8, x<residue4>
    ins v8.d[1], x<residue5>
    fmov d9, x<residue6>
    ins v9.d[1], x<residue7>
    fmov d10, x<residue8>
    ins v10.d[1], x<residue9>
    dup v11.2d, x<residue10>
slothy_zone4_end:

slothy_zone5_begin:
    ldp x<block_a0>, x<block_a1>, [x1, #176] // @slothy:reads=[batch_word22,batch_word23]
    ldp x<block_b0>, x<block_b1>, [x1, #264] // @slothy:reads=[batch_word33,batch_word34]
    adds x<native0>, x<block_a0>, x<block_b0>
    adcs x<native1>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x1, #192] // @slothy:reads=[batch_word24,batch_word25]
    ldp x<block_b0>, x<block_b1>, [x1, #280] // @slothy:reads=[batch_word35,batch_word36]
    adcs x<native2>, x<block_a0>, x<block_b0>
    adcs x<native3>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x1, #208] // @slothy:reads=[batch_word26,batch_word27]
    ldp x<block_b0>, x<block_b1>, [x1, #296] // @slothy:reads=[batch_word37,batch_word38]
    adcs x<native4>, x<block_a0>, x<block_b0>
    adcs x<native5>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x1, #224] // @slothy:reads=[batch_word28,batch_word29]
    ldp x<block_b0>, x<block_b1>, [x1, #312] // @slothy:reads=[batch_word39,batch_word40]
    adcs x<native6>, x<block_a0>, x<block_b0>
    adcs x<native7>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x1, #240] // @slothy:reads=[batch_word30,batch_word31]
    ldp x<block_b0>, x<block_b1>, [x1, #328] // @slothy:reads=[batch_word41,batch_word42]
    adcs x<native8>, x<block_a0>, x<block_b0>
    adcs x<native9>, x<block_a1>, x<block_b1>
    ldr x<block_a0>, [x1, #256] // @slothy:reads=[batch_word32]
    ldr x<block_b0>, [x1, #344] // @slothy:reads=[batch_word43]
    adc x<native10>, x<block_a0>, x<block_b0>
    ubfx x<digit_l>, x<native0>, #0, #28
    ubfx x<digit_h>, x<native5>, #12, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d<ga0>, x<pair>
    ubfx x<digit_l>, x<native0>, #28, #28
    extr x<digit_h>, x<native6>, x<native5>, #40
    and x<digit_h>, x<digit_h>, #0xfffffff
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<ga0>.d[1], x<pair>
    extr x<digit_l>, x<native1>, x<native0>, #56
    and x<digit_l>, x<digit_l>, #0xfffffff
    ubfx x<digit_h>, x<native6>, #4, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d<ga1>, x<pair>
    ubfx x<digit_l>, x<native1>, #20, #28
    ubfx x<digit_h>, x<native6>, #32, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<ga1>.d[1], x<pair>
    extr x<digit_l>, x<native2>, x<native1>, #48
    and x<digit_l>, x<digit_l>, #0xfffffff
    extr x<digit_h>, x<native7>, x<native6>, #60
    and x<digit_h>, x<digit_h>, #0xfffffff
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d<ga2>, x<pair>
    ubfx x<digit_l>, x<native2>, #12, #28
    ubfx x<digit_h>, x<native7>, #24, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<ga2>.d[1], x<pair>
    extr x<digit_l>, x<native3>, x<native2>, #40
    and x<digit_l>, x<digit_l>, #0xfffffff
    extr x<digit_h>, x<native8>, x<native7>, #52
    and x<digit_h>, x<digit_h>, #0xfffffff
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d<ga3>, x<pair>
    ubfx x<digit_l>, x<native3>, #4, #28
    ubfx x<digit_h>, x<native8>, #16, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<ga3>.d[1], x<pair>
    ubfx x<digit_l>, x<native3>, #32, #28
    extr x<digit_h>, x<native9>, x<native8>, #44
    and x<digit_h>, x<digit_h>, #0xfffffff
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d<ga4>, x<pair>
    extr x<digit_l>, x<native4>, x<native3>, #60
    and x<digit_l>, x<digit_l>, #0xfffffff
    ubfx x<digit_h>, x<native9>, #8, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<ga4>.d[1], x<pair>
    ubfx x<digit_l>, x<native4>, #24, #28
    ubfx x<digit_h>, x<native9>, #36, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d<ga5>, x<pair>
    extr x<digit_l>, x<native5>, x<native4>, #52
    and x<digit_l>, x<digit_l>, #0xffffff
    ubfx x<digit_h>, x<native10>, #0, #31
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<ga5>.d[1], x<pair>
    extr x<upper>, x<native6>, x<native5>, #12
    adds x<left_sum0>, x<native0>, x<upper>
    extr x<upper>, x<native7>, x<native6>, #12
    adcs x<left_sum1>, x<native1>, x<upper>
    extr x<upper>, x<native8>, x<native7>, #12
    adcs x<left_sum2>, x<native2>, x<upper>
    extr x<upper>, x<native9>, x<native8>, #12
    adcs x<left_sum3>, x<native3>, x<upper>
    extr x<upper>, x<native10>, x<native9>, #12
    adcs x<left_sum4>, x<native4>, x<upper>
    lsr x<upper>, x<native10>, #12
    and x<lower>, x<native5>, #0xfff
    adc x<left_sum5>, x<lower>, x<upper>
    ldp x<block_a0>, x<block_a1>, [x2, #176] // @slothy:reads=[batch_word22,batch_word23]
    ldp x<block_b0>, x<block_b1>, [x2, #264] // @slothy:reads=[batch_word33,batch_word34]
    adds x<native0>, x<block_a0>, x<block_b0>
    adcs x<native1>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x2, #192] // @slothy:reads=[batch_word24,batch_word25]
    ldp x<block_b0>, x<block_b1>, [x2, #280] // @slothy:reads=[batch_word35,batch_word36]
    adcs x<native2>, x<block_a0>, x<block_b0>
    adcs x<native3>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x2, #208] // @slothy:reads=[batch_word26,batch_word27]
    ldp x<block_b0>, x<block_b1>, [x2, #296] // @slothy:reads=[batch_word37,batch_word38]
    adcs x<native4>, x<block_a0>, x<block_b0>
    adcs x<native5>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x2, #224] // @slothy:reads=[batch_word28,batch_word29]
    ldp x<block_b0>, x<block_b1>, [x2, #312] // @slothy:reads=[batch_word39,batch_word40]
    adcs x<native6>, x<block_a0>, x<block_b0>
    adcs x<native7>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x2, #240] // @slothy:reads=[batch_word30,batch_word31]
    ldp x<block_b0>, x<block_b1>, [x2, #328] // @slothy:reads=[batch_word41,batch_word42]
    adcs x<native8>, x<block_a0>, x<block_b0>
    adcs x<native9>, x<block_a1>, x<block_b1>
    ldr x<block_a0>, [x2, #256] // @slothy:reads=[batch_word32]
    ldr x<block_b0>, [x2, #344] // @slothy:reads=[batch_word43]
    adc x<native10>, x<block_a0>, x<block_b0>
    ubfx x<digit_l>, x<native0>, #0, #28
    ubfx x<digit_h>, x<native5>, #12, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d12, x<pair>
    ubfx x<digit_l>, x<native0>, #28, #28
    extr x<digit_h>, x<native6>, x<native5>, #40
    and x<digit_h>, x<digit_h>, #0xfffffff
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v12.d[1], x<pair>
    extr x<digit_l>, x<native1>, x<native0>, #56
    and x<digit_l>, x<digit_l>, #0xfffffff
    ubfx x<digit_h>, x<native6>, #4, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d13, x<pair>
    ubfx x<digit_l>, x<native1>, #20, #28
    ubfx x<digit_h>, x<native6>, #32, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v13.d[1], x<pair>
    extr x<digit_l>, x<native2>, x<native1>, #48
    and x<digit_l>, x<digit_l>, #0xfffffff
    extr x<digit_h>, x<native7>, x<native6>, #60
    and x<digit_h>, x<digit_h>, #0xfffffff
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d14, x<pair>
    ubfx x<digit_l>, x<native2>, #12, #28
    ubfx x<digit_h>, x<native7>, #24, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v14.d[1], x<pair>
    extr x<digit_l>, x<native3>, x<native2>, #40
    and x<digit_l>, x<digit_l>, #0xfffffff
    extr x<digit_h>, x<native8>, x<native7>, #52
    and x<digit_h>, x<digit_h>, #0xfffffff
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d15, x<pair>
    ubfx x<digit_l>, x<native3>, #4, #28
    ubfx x<digit_h>, x<native8>, #16, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v15.d[1], x<pair>
    ubfx x<digit_l>, x<native3>, #32, #28
    extr x<digit_h>, x<native9>, x<native8>, #44
    and x<digit_h>, x<digit_h>, #0xfffffff
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d16, x<pair>
    extr x<digit_l>, x<native4>, x<native3>, #60
    and x<digit_l>, x<digit_l>, #0xfffffff
    ubfx x<digit_h>, x<native9>, #8, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v16.d[1], x<pair>
    ubfx x<digit_l>, x<native4>, #24, #28
    ubfx x<digit_h>, x<native9>, #36, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d17, x<pair>
    extr x<digit_l>, x<native5>, x<native4>, #52
    and x<digit_l>, x<digit_l>, #0xffffff
    ubfx x<digit_h>, x<native10>, #0, #31
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v17.d[1], x<pair>
    extr x<upper>, x<native6>, x<native5>, #12
    adds x<right_sum0>, x<native0>, x<upper>
    extr x<upper>, x<native7>, x<native6>, #12
    adcs x<right_sum1>, x<native1>, x<upper>
    extr x<upper>, x<native8>, x<native7>, #12
    adcs x<right_sum2>, x<native2>, x<upper>
    extr x<upper>, x<native9>, x<native8>, #12
    adcs x<right_sum3>, x<native3>, x<upper>
    extr x<upper>, x<native10>, x<native9>, #12
    adcs x<right_sum4>, x<native4>, x<upper>
    lsr x<upper>, x<native10>, #12
    and x<lower>, x<native5>, #0xfff
    adc x<right_sum5>, x<lower>, x<upper>
    str q6, [x0, #176] // @slothy:writes=[batch_word22,batch_word23]
    str q7, [x0, #192] // @slothy:writes=[batch_word24,batch_word25]
    str q8, [x0, #208] // @slothy:writes=[batch_word26,batch_word27]
    str q9, [x0, #224] // @slothy:writes=[batch_word28,batch_word29]
    str q10, [x0, #240] // @slothy:writes=[batch_word30,batch_word31]
    umov x<last_real>, v11.d[0]
    str x<last_real>, [x0, #256] // @slothy:writes=[batch_word32]
    ext v6.16b, v12.16b, v12.16b, #8
    ext v7.16b, v13.16b, v13.16b, #8
    ext v8.16b, v14.16b, v14.16b, #8
    ext v9.16b, v15.16b, v15.16b, #8
    ext v10.16b, v16.16b, v16.16b, #8
    ext v11.16b, v17.16b, v17.16b, #8
    umull v<acc0>.2d, v<ga0>.2s, v12.2s
    orr v<early_diagonal0>.16b, v<acc0>.16b, v<acc0>.16b
    // Subtractive split at bit 192. Keep the absolute differences in registers.
    umull2 v<acc1>.2d, v<ga0>.4s, v6.4s
    umlal v<acc1>.2d, v<ga0>.2s, v6.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v<early_diagonal0>.2d, v<acc1>.2d, #28
    subs x<da0>, x<left_sum3>, x<left_sum0>
    sbcs x<da1>, x<left_sum4>, x<left_sum1>
    sbcs x<da2>, x<left_sum5>, x<left_sum2>
    csetm x<da_mask>, cc
    umull v<acc0>.2d, v<ga1>.2s, v12.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v12.4s
    umlal v<acc0>.2d, v<ga0>.2s, v13.2s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v<early_diagonal0>.2d, v<acc0>.2d, #56
    ushr v<early_diagonal1>.2d, v<acc0>.2d, #8
    eor x<da0>, x<da0>, x<da_mask>
    eor x<da1>, x<da1>, x<da_mask>
    eor x<da2>, x<da2>, x<da_mask>
    and x<da_bit>, x<da_mask>, #1
    adds x<da0>, x<da0>, x<da_bit>
    adcs x<da1>, x<da1>, xzr
    umull2 v<acc1>.2d, v<ga1>.4s, v6.4s
    umlal v<acc1>.2d, v<ga1>.2s, v6.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v7.4s
    umlal v<acc1>.2d, v<ga0>.2s, v7.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v<early_diagonal1>.2d, v<acc1>.2d, #20
    adc x<da2>, x<da2>, xzr
    subs x<db0>, x<right_sum3>, x<right_sum0>
    sbcs x<db1>, x<right_sum4>, x<right_sum1>
    sbcs x<db2>, x<right_sum5>, x<right_sum2>
    csetm x<db_mask>, cc
    eor x<db0>, x<db0>, x<db_mask>
    umull v<acc0>.2d, v<ga2>.2s, v12.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v12.4s
    umlal v<acc0>.2d, v<ga1>.2s, v13.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v13.4s
    umlal v<acc0>.2d, v<ga0>.2s, v14.2s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v<early_diagonal1>.2d, v<acc0>.2d, #48
    ushr v<early_diagonal2>.2d, v<acc0>.2d, #16
    eor x<db1>, x<db1>, x<db_mask>
    eor x<db2>, x<db2>, x<db_mask>
    and x<db_bit>, x<db_mask>, #1
    adds x<db0>, x<db0>, x<db_bit>
    adcs x<db1>, x<db1>, xzr
    adc x<db2>, x<db2>, xzr
    eon x<negative>, x<da_mask>, x<db_mask>

    umull2 v<acc1>.2d, v<ga2>.4s, v6.4s
    umlal v<acc1>.2d, v<ga2>.2s, v6.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v7.4s
    umlal v<acc1>.2d, v<ga1>.2s, v7.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v8.4s
    umlal v<acc1>.2d, v<ga0>.2s, v8.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v<early_diagonal2>.2d, v<acc1>.2d, #12
    dup v<native_sign>.2d, x<negative>
    subs x<leaf_da>, x<left_sum1>, x<left_sum0>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<right_sum1>, x<right_sum0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    umull v<acc0>.2d, v<ga3>.2s, v12.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v12.4s
    umlal v<acc0>.2d, v<ga2>.2s, v13.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v13.4s
    umlal v<acc0>.2d, v<ga1>.2s, v14.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v14.4s
    umlal v<acc0>.2d, v<ga0>.2s, v15.2s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v<early_diagonal2>.2d, v<acc0>.2d, #40
    ushr v<early_diagonal3>.2d, v<acc0>.2d, #24
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product0>, x<left_sum0>, x<right_sum0>
    umulh x<product1>, x<left_sum0>, x<right_sum0>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    umull2 v<acc1>.2d, v<ga3>.4s, v6.4s
    umlal v<acc1>.2d, v<ga3>.2s, v6.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v7.4s
    umlal v<acc1>.2d, v<ga2>.2s, v7.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v8.4s
    umlal v<acc1>.2d, v<ga1>.2s, v8.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v9.4s
    umlal v<acc1>.2d, v<ga0>.2s, v9.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v<early_diagonal3>.2d, v<acc1>.2d, #4
    mul x<product2>, x<left_sum1>, x<right_sum1>
    umulh x<product3>, x<left_sum1>, x<right_sum1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product2>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product3>
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product1>, x<product1>, x<leaf_cross0>
    adcs x<product2>, x<product2>, x<leaf_cross1>
    adc x<product3>, x<product3>, x<leaf_cross2>
    mul x<leaf_lo>, x<left_sum0>, x<right_sum2>
    umulh x<leaf_carry>, x<left_sum0>, x<right_sum2>
    umull v<acc0>.2d, v<ga4>.2s, v12.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v12.4s
    umlal v<acc0>.2d, v<ga3>.2s, v13.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v13.4s
    umlal v<acc0>.2d, v<ga2>.2s, v14.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v14.4s
    umlal v<acc0>.2d, v<ga1>.2s, v15.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v15.4s
    umlal v<acc0>.2d, v<ga0>.2s, v16.2s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v<early_diagonal3>.2d, v<acc0>.2d, #32
    mul x<leaf_mid>, x<left_sum1>, x<right_sum2>
    umulh x<leaf_hi>, x<left_sum1>, x<right_sum2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adc x<product4>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<right_sum0>, x<left_sum2>
    umulh x<leaf_carry>, x<right_sum0>, x<left_sum2>
    mul x<leaf_mid>, x<right_sum1>, x<left_sum2>
    umulh x<leaf_hi>, x<right_sum1>, x<left_sum2>
    umull2 v<acc1>.2d, v<ga4>.4s, v6.4s
    umlal v<acc1>.2d, v<ga4>.2s, v6.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v7.4s
    umlal v<acc1>.2d, v<ga3>.2s, v7.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v8.4s
    umlal v<acc1>.2d, v<ga2>.2s, v8.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v9.4s
    umlal v<acc1>.2d, v<ga1>.2s, v9.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v10.4s
    umlal v<acc1>.2d, v<ga0>.2s, v10.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v<early_diagonal3>.2d, v<acc1>.2d, #60
    ushr v<early_diagonal4>.2d, v<acc1>.2d, #4
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adcs x<product4>, x<product4>, x<leaf_hi>
    adc x<product5>, xzr, xzr
    mul x<leaf_lo>, x<left_sum2>, x<right_sum2>
    umulh x<leaf_hi>, x<left_sum2>, x<right_sum2>
    adds x<product4>, x<product4>, x<leaf_lo>
    adc x<product5>, x<product5>, x<leaf_hi>
    subs x<leaf_da>, x<left_sum4>, x<left_sum3>
    csetm x<leaf_ma>, cc
    umull v<acc0>.2d, v<ga5>.2s, v12.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v12.4s
    umlal v<acc0>.2d, v<ga4>.2s, v13.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v13.4s
    umlal v<acc0>.2d, v<ga3>.2s, v14.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v14.4s
    umlal v<acc0>.2d, v<ga2>.2s, v15.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v15.4s
    umlal v<acc0>.2d, v<ga1>.2s, v16.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v16.4s
    umlal v<acc0>.2d, v<ga0>.2s, v17.2s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v<early_diagonal4>.2d, v<acc0>.2d, #24
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<right_sum4>, x<right_sum3>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product6>, x<left_sum3>, x<right_sum3>
    umulh x<product7>, x<left_sum3>, x<right_sum3>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product6>
    umull2 v<acc1>.2d, v<ga5>.4s, v6.4s
    umlal v<acc1>.2d, v<ga5>.2s, v6.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v7.4s
    umlal v<acc1>.2d, v<ga4>.2s, v7.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v8.4s
    umlal v<acc1>.2d, v<ga3>.2s, v8.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v9.4s
    umlal v<acc1>.2d, v<ga2>.2s, v9.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v10.4s
    umlal v<acc1>.2d, v<ga1>.2s, v10.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v11.4s
    umlal v<acc1>.2d, v<ga0>.2s, v11.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v<early_diagonal4>.2d, v<acc1>.2d, #52
    ushr v6.2d, v<acc1>.2d, #12
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product7>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<product8>, x<left_sum4>, x<right_sum4>
    umulh x<product9>, x<left_sum4>, x<right_sum4>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product8>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product9>
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product7>, x<product7>, x<leaf_cross0>
    adcs x<product8>, x<product8>, x<leaf_cross1>
    adc x<product9>, x<product9>, x<leaf_cross2>
    mul x<leaf_lo>, x<left_sum3>, x<right_sum5>
    umulh x<leaf_carry>, x<left_sum3>, x<right_sum5>
    mul x<leaf_mid>, x<left_sum4>, x<right_sum5>
    umulh x<leaf_hi>, x<left_sum4>, x<right_sum5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    umull2 v<acc0>.2d, v<ga5>.4s, v12.4s
    umlal v<acc0>.2d, v<ga5>.2s, v13.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v13.4s
    umlal v<acc0>.2d, v<ga4>.2s, v14.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v14.4s
    umlal v<acc0>.2d, v<ga3>.2s, v15.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v15.4s
    umlal v<acc0>.2d, v<ga2>.2s, v16.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v16.4s
    umlal v<acc0>.2d, v<ga1>.2s, v17.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v17.4s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v6.2d, v<acc0>.2d, #16
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<right_sum3>, x<left_sum5>
    umulh x<leaf_carry>, x<right_sum3>, x<left_sum5>
    mul x<leaf_mid>, x<right_sum4>, x<left_sum5>
    umulh x<leaf_hi>, x<right_sum4>, x<left_sum5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, x<product10>
    umull2 v<acc1>.2d, v<ga5>.4s, v7.4s
    umlal v<acc1>.2d, v<ga5>.2s, v7.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v8.4s
    umlal v<acc1>.2d, v<ga4>.2s, v8.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v9.4s
    umlal v<acc1>.2d, v<ga3>.2s, v9.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v10.4s
    umlal v<acc1>.2d, v<ga2>.2s, v10.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v11.4s
    umlal v<acc1>.2d, v<ga1>.2s, v11.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v6.2d, v<acc1>.2d, #44
    ushr v7.2d, v<acc1>.2d, #20
    madd x<product10>, x<left_sum5>, x<right_sum5>, x<product10>
    subs x<leaf_da>, x<da1>, x<da0>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<db1>, x<db0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<middle0>, x<da0>, x<db0>
    umull2 v<acc0>.2d, v<ga5>.4s, v13.4s
    umlal v<acc0>.2d, v<ga5>.2s, v14.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v14.4s
    umlal v<acc0>.2d, v<ga4>.2s, v15.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v15.4s
    umlal v<acc0>.2d, v<ga3>.2s, v16.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v16.4s
    umlal v<acc0>.2d, v<ga2>.2s, v17.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v17.4s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v7.2d, v<acc0>.2d, #8
    umulh x<middle1>, x<da0>, x<db0>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<middle0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<middle1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<middle2>, x<da1>, x<db1>
    umulh x<middle3>, x<da1>, x<db1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<middle2>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<middle3>
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    umull2 v<acc1>.2d, v<ga5>.4s, v8.4s
    umlal v<acc1>.2d, v<ga5>.2s, v8.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v9.4s
    umlal v<acc1>.2d, v<ga4>.2s, v9.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v10.4s
    umlal v<acc1>.2d, v<ga3>.2s, v10.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v11.4s
    umlal v<acc1>.2d, v<ga2>.2s, v11.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v7.2d, v<acc1>.2d, #36
    adds x<middle1>, x<middle1>, x<leaf_cross0>
    adcs x<middle2>, x<middle2>, x<leaf_cross1>
    adc x<middle3>, x<middle3>, x<leaf_cross2>
    mul x<leaf_lo>, x<da0>, x<db2>
    umulh x<leaf_carry>, x<da0>, x<db2>
    mul x<leaf_mid>, x<da1>, x<db2>
    umulh x<leaf_hi>, x<da1>, x<db2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    umull2 v<acc0>.2d, v<ga5>.4s, v14.4s
    umlal v<acc0>.2d, v<ga5>.2s, v15.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v15.4s
    umlal v<acc0>.2d, v<ga4>.2s, v16.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v16.4s
    umlal v<acc0>.2d, v<ga3>.2s, v17.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v17.4s
    usra v<acc0>.2d, v<acc1>.2d, #28
    orr v8.16b, v<acc0>.16b, v<acc0>.16b
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    adc x<middle4>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<db0>, x<da2>
    umulh x<leaf_carry>, x<db0>, x<da2>
    mul x<leaf_mid>, x<db1>, x<da2>
    umulh x<leaf_hi>, x<db1>, x<da2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    umull2 v<acc1>.2d, v<ga5>.4s, v9.4s
    umlal v<acc1>.2d, v<ga5>.2s, v9.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v10.4s
    umlal v<acc1>.2d, v<ga4>.2s, v10.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v11.4s
    umlal v<acc1>.2d, v<ga3>.2s, v11.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v8.2d, v<acc1>.2d, #28
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    adcs x<middle4>, x<middle4>, x<leaf_hi>
    adc x<middle5>, xzr, xzr
    mul x<leaf_lo>, x<da2>, x<db2>
    umulh x<leaf_hi>, x<da2>, x<db2>
    adds x<middle4>, x<middle4>, x<leaf_lo>
    adc x<middle5>, x<middle5>, x<leaf_hi>
    umov x<negative>, v<native_sign>.d[0]
    umull2 v<acc0>.2d, v<ga5>.4s, v15.4s
    umlal v<acc0>.2d, v<ga5>.2s, v16.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v16.4s
    umlal v<acc0>.2d, v<ga4>.2s, v17.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v17.4s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v8.2d, v<acc0>.2d, #56
    ushr v9.2d, v<acc0>.2d, #8
    // Merge the diagonals and signed difference into the middle 384-bit coefficient.
    eor x<middle0>, x<middle0>, x<negative>
    eor x<middle1>, x<middle1>, x<negative>
    eor x<middle2>, x<middle2>, x<negative>
    eor x<middle3>, x<middle3>, x<negative>
    eor x<middle4>, x<middle4>, x<negative>
    eor x<middle5>, x<middle5>, x<negative>
    cmp x<negative>, #1
    umull2 v<acc1>.2d, v<ga5>.4s, v10.4s
    umlal v<acc1>.2d, v<ga5>.2s, v10.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v11.4s
    umlal v<acc1>.2d, v<ga4>.2s, v11.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v9.2d, v<acc1>.2d, #20
    adcs x<middle0>, x<middle0>, x<product0>
    adcs x<middle1>, x<middle1>, x<product1>
    adcs x<middle2>, x<middle2>, x<product2>
    adcs x<middle3>, x<middle3>, x<product3>
    adcs x<middle4>, x<middle4>, x<product4>
    adc x<middle5>, x<middle5>, x<product5>
    umull2 v<acc0>.2d, v<ga5>.4s, v16.4s
    umlal v<acc0>.2d, v<ga5>.2s, v17.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v17.4s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v9.2d, v<acc0>.2d, #48
    ushr v10.2d, v<acc0>.2d, #16
    adds x<middle0>, x<middle0>, x<product6>
    adcs x<middle1>, x<middle1>, x<product7>
    adcs x<middle2>, x<middle2>, x<product8>
    adcs x<middle3>, x<middle3>, x<product9>
    adcs x<middle4>, x<middle4>, x<product10>
    adc x<middle5>, x<middle5>, xzr
    umull2 v<acc1>.2d, v<ga5>.4s, v11.4s
    umlal v<acc1>.2d, v<ga5>.2s, v11.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v10.2d, v<acc1>.2d, #12
    adds x<product3>, x<product3>, x<middle0>
    adcs x<product4>, x<product4>, x<middle1>
    adcs x<product5>, x<product5>, x<middle2>
    adcs x<product6>, x<product6>, x<middle3>
    umull2 v<acc0>.2d, v<ga5>.4s, v17.4s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v10.2d, v<acc0>.2d, #40
    ushr v11.2d, v<acc0>.2d, #24
    adcs x<product7>, x<product7>, x<middle4>
    adcs x<product8>, x<product8>, x<middle5>
    adcs x<product9>, x<product9>, xzr
    adc x<product10>, x<product10>, xzr
    umov x<lower_block0>, v<early_diagonal0>.d[0]
    subs x<product0>, x<product0>, x<lower_block0>
    umov x<lower_block1>, v<early_diagonal1>.d[0]
    sbcs x<product1>, x<product1>, x<lower_block1>
    umov x<diagonal>, v<early_diagonal2>.d[0]
    sbcs x<product2>, x<product2>, x<diagonal>
    umov x<diagonal>, v<early_diagonal3>.d[0]
    sbcs x<product3>, x<product3>, x<diagonal>
    umov x<diagonal>, v<early_diagonal4>.d[0]
    sbcs x<product4>, x<product4>, x<diagonal>
    umov x<diagonal>, v6.d[0]
    sbcs x<product5>, x<product5>, x<diagonal>
    umov x<diagonal>, v7.d[0]
    sbcs x<product6>, x<product6>, x<diagonal>
    umov x<diagonal>, v8.d[0]
    sbcs x<product7>, x<product7>, x<diagonal>
    umov x<diagonal>, v9.d[0]
    sbcs x<product8>, x<product8>, x<diagonal>
    umov x<diagonal>, v10.d[0]
    sbcs x<product9>, x<product9>, x<diagonal>
    umov x<diagonal>, v11.d[0]
    sbc x<product10>, x<product10>, x<diagonal>
    umov x<upper_block0>, v<early_diagonal0>.d[1]
    subs x<product0>, x<product0>, x<upper_block0>
    umov x<upper_block1>, v<early_diagonal1>.d[1]
    sbcs x<product1>, x<product1>, x<upper_block1>
    umov x<upper_block2>, v<early_diagonal2>.d[1]
    sbcs x<product2>, x<product2>, x<upper_block2>
    umov x<upper_block3>, v<early_diagonal3>.d[1]
    sbcs x<product3>, x<product3>, x<upper_block3>
    umov x<upper_block4>, v<early_diagonal4>.d[1]
    sbcs x<product4>, x<product4>, x<upper_block4>
    umov x<upper_block5>, v6.d[1]
    sbcs x<product5>, x<product5>, x<upper_block5>
    umov x<upper_block6>, v7.d[1]
    sbcs x<product6>, x<product6>, x<upper_block6>
    umov x<upper_block7>, v8.d[1]
    sbcs x<product7>, x<product7>, x<upper_block7>
    umov x<upper_block8>, v9.d[1]
    sbcs x<product8>, x<product8>, x<upper_block8>
    umov x<upper_block9>, v10.d[1]
    sbcs x<product9>, x<product9>, x<upper_block9>
    umov x<upper_block10>, v11.d[1]
    sbc x<product10>, x<product10>, x<upper_block10>
    extr x<fragment>, x<product6>, x<product5>, #12
    adds x<upper_block0>, x<upper_block0>, x<fragment>
    extr x<fragment>, x<product7>, x<product6>, #12
    adcs x<upper_block1>, x<upper_block1>, x<fragment>
    extr x<fragment>, x<product8>, x<product7>, #12
    adcs x<upper_block2>, x<upper_block2>, x<fragment>
    extr x<fragment>, x<product9>, x<product8>, #12
    adcs x<upper_block3>, x<upper_block3>, x<fragment>
    extr x<fragment>, x<product10>, x<product9>, #12
    adcs x<upper_block4>, x<upper_block4>, x<fragment>
    lsr x<fragment>, x<product10>, #12
    adcs x<upper_block5>, x<upper_block5>, x<fragment>
    adcs x<upper_block6>, x<upper_block6>, xzr
    adcs x<upper_block7>, x<upper_block7>, xzr
    adcs x<upper_block8>, x<upper_block8>, xzr
    adcs x<upper_block9>, x<upper_block9>, xzr
    adc x<upper_block10>, x<upper_block10>, xzr
    and x<product5>, x<product5>, #0xfff
    umov x<lower_block2>, v<early_diagonal2>.d[0]
    umov x<lower_block3>, v<early_diagonal3>.d[0]
    umov x<lower_block4>, v<early_diagonal4>.d[0]
    umov x<lower_block5>, v6.d[0]
    lsl x<fragment>, x<product0>, #12
    adds x<lower_block5>, x<lower_block5>, x<fragment>
    umov x<lower_block6>, v7.d[0]
    extr x<fragment>, x<product1>, x<product0>, #52
    adcs x<lower_block6>, x<lower_block6>, x<fragment>
    umov x<lower_block7>, v8.d[0]
    extr x<fragment>, x<product2>, x<product1>, #52
    adcs x<lower_block7>, x<lower_block7>, x<fragment>
    umov x<lower_block8>, v9.d[0]
    extr x<fragment>, x<product3>, x<product2>, #52
    adcs x<lower_block8>, x<lower_block8>, x<fragment>
    umov x<lower_block9>, v10.d[0]
    extr x<fragment>, x<product4>, x<product3>, #52
    adcs x<lower_block9>, x<lower_block9>, x<fragment>
    umov x<lower_block10>, v11.d[0]
    extr x<fragment>, x<product5>, x<product4>, #52
    adc x<lower_block10>, x<lower_block10>, x<fragment>
    adds x<fold0>, x<lower_block0>, x<upper_block0>
    adcs x<fold1>, x<lower_block1>, x<upper_block1>
    adcs x<fold2>, x<lower_block2>, x<upper_block2>
    adcs x<fold3>, x<lower_block3>, x<upper_block3>
    adcs x<fold4>, x<lower_block4>, x<upper_block4>
    adcs x<fold5>, x<lower_block5>, x<upper_block5>
    adcs x<fold6>, x<lower_block6>, x<upper_block6>
    adcs x<fold7>, x<lower_block7>, x<upper_block7>
    adcs x<fold8>, x<lower_block8>, x<upper_block8>
    adcs x<fold9>, x<lower_block9>, x<upper_block9>
    adc x<fold10>, x<lower_block10>, x<upper_block10>
    lsl x<fragment>, x<lower_block0>, #4
    adds x<fold0>, x<fold0>, x<fragment>
    extr x<fragment>, x<lower_block1>, x<lower_block0>, #60
    adcs x<fold1>, x<fold1>, x<fragment>
    extr x<fragment>, x<lower_block2>, x<lower_block1>, #60
    adcs x<fold2>, x<fold2>, x<fragment>
    extr x<fragment>, x<lower_block3>, x<lower_block2>, #60
    adcs x<fold3>, x<fold3>, x<fragment>
    extr x<fragment>, x<lower_block4>, x<lower_block3>, #60
    adcs x<fold4>, x<fold4>, x<fragment>
    extr x<fragment>, x<lower_block5>, x<lower_block4>, #60
    adcs x<fold5>, x<fold5>, x<fragment>
    extr x<fragment>, x<lower_block6>, x<lower_block5>, #60
    adcs x<fold6>, x<fold6>, x<fragment>
    extr x<fragment>, x<lower_block7>, x<lower_block6>, #60
    adcs x<fold7>, x<fold7>, x<fragment>
    extr x<fragment>, x<lower_block8>, x<lower_block7>, #60
    adcs x<fold8>, x<fold8>, x<fragment>
    extr x<fragment>, x<lower_block9>, x<lower_block8>, #60
    adcs x<fold9>, x<fold9>, x<fragment>
    extr x<fragment>, x<lower_block10>, x<lower_block9>, #60
    adc x<fold10>, x<fold10>, x<fragment>
    umov x<cached0>, v0.d[0]
    subs x<fold0>, x<fold0>, x<cached0>
    umov x<cached0>, v0.d[1]
    sbcs x<fold1>, x<fold1>, x<cached0>
    umov x<cached0>, v1.d[0]
    sbcs x<fold2>, x<fold2>, x<cached0>
    umov x<cached0>, v1.d[1]
    sbcs x<fold3>, x<fold3>, x<cached0>
    umov x<cached0>, v2.d[0]
    sbcs x<fold4>, x<fold4>, x<cached0>
    umov x<cached0>, v2.d[1]
    sbcs x<fold5>, x<fold5>, x<cached0>
    umov x<cached0>, v3.d[0]
    sbcs x<fold6>, x<fold6>, x<cached0>
    umov x<cached0>, v3.d[1]
    sbcs x<fold7>, x<fold7>, x<cached0>
    umov x<cached0>, v4.d[0]
    sbcs x<fold8>, x<fold8>, x<cached0>
    umov x<cached0>, v4.d[1]
    sbcs x<fold9>, x<fold9>, x<cached0>
    umov x<cached0>, v5.d[0]
    sbcs x<fold10>, x<fold10>, x<cached0>
    and x<r>, x<fold0>, #0xffffffffff
    add x<r>, x<r>, x<r>, lsl #4
    lsl x<injection>, x<r>, #48
    lsr x<top>, x<r>, #16
    mov x<k>, #0x11000000
    csetm x<sign>, cc
    and x<signed_k>, x<sign>, x<k>
    add x<top>, x<top>, x<sign>
    add x<top>, x<top>, x<signed_k>
    extr x<residue0>, x<fold1>, x<fold0>, #40
    adcs x<residue0>, x<residue0>, xzr
    extr x<residue1>, x<fold2>, x<fold1>, #40
    adcs x<residue1>, x<residue1>, xzr
    extr x<residue2>, x<fold3>, x<fold2>, #40
    adcs x<residue2>, x<residue2>, xzr
    extr x<residue3>, x<fold4>, x<fold3>, #40
    adcs x<residue3>, x<residue3>, xzr
    extr x<residue4>, x<fold5>, x<fold4>, #40
    adcs x<residue4>, x<residue4>, xzr
    extr x<residue5>, x<fold6>, x<fold5>, #40
    adcs x<residue5>, x<residue5>, xzr
    extr x<residue6>, x<fold7>, x<fold6>, #40
    adcs x<residue6>, x<residue6>, xzr
    extr x<residue7>, x<fold8>, x<fold7>, #40
    adcs x<residue7>, x<residue7>, xzr
    extr x<residue8>, x<fold9>, x<fold8>, #40
    adcs x<residue8>, x<residue8>, xzr
    extr x<residue9>, x<fold10>, x<fold9>, #40
    adcs x<residue9>, x<residue9>, x<injection>
    adc x<residue10>, x<top>, xzr

    // If S >= 285212672*2^640, subtract 285212672*2^640. Otherwise restore X = S-1.
    cmp x<residue10>, x<k>
    csel x<top_correction>, x<k>, xzr, cs
    sbcs x<residue0>, x<residue0>, xzr
    sbcs x<residue1>, x<residue1>, xzr
    sbcs x<residue2>, x<residue2>, xzr
    sbcs x<residue3>, x<residue3>, xzr
    sbcs x<residue4>, x<residue4>, xzr
    sbcs x<residue5>, x<residue5>, xzr
    sbcs x<residue6>, x<residue6>, xzr
    sbcs x<residue7>, x<residue7>, xzr
    sbcs x<residue8>, x<residue8>, xzr
    sbcs x<residue9>, x<residue9>, xzr
    sbc x<residue10>, x<residue10>, xzr
    sub x<residue10>, x<residue10>, x<top_correction>
    stp x<residue0>, x<residue1>, [x0, #264] // @slothy:writes=[batch_word33,batch_word34]
    stp x<residue2>, x<residue3>, [x0, #280] // @slothy:writes=[batch_word35,batch_word36]
    stp x<residue4>, x<residue5>, [x0, #296] // @slothy:writes=[batch_word37,batch_word38]
    stp x<residue6>, x<residue7>, [x0, #312] // @slothy:writes=[batch_word39,batch_word40]
    stp x<residue8>, x<residue9>, [x0, #328] // @slothy:writes=[batch_word41,batch_word42]
    str x<residue10>, [x0, #344] // @slothy:writes=[batch_word43]
slothy_zone5_end:
    add x0, x0, #352
    add x1, x1, #352
    add x2, x2, #352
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
.size fe17t2p664m1_xp2a1_montmul4_ulazy2p_ucano, .-fe17t2p664m1_xp2a1_montmul4_ulazy2p_ucano
.section .note.GNU-stack,"",%progbits
