// @id: gf_fp2_17t2p664m1_xp2a1_montmul_ulazy2p_ulazy2p__22
// @tags: fp2, montgomery, ulazy2p-ulazy2p, word-paired-complement, fmov-pack, fold-without-unit, paired-real-stores, staged-fringe, unified-allocation-669, weak-split-combination-6left-2right-669
// @parent: gf_fp2_17t2p664m1_xp2a1_montmul_ulazy2p_ulazy2p__17
// @note: Group the first 6 left weak decodes near interpolation and advance 2 right groups during combination.

// x0 = out, x1 = a, x2 = b. Inputs and outputs use [0,2p). R = 2^704.
// The real coefficient comes first, with little-endian 64-bit words.
.text
.p2align 6
.global fe17t2p664m1_xp2a1_montmul_ulazy2p_ulazy2p
.type fe17t2p664m1_xp2a1_montmul_ulazy2p_ulazy2p, %function
fe17t2p664m1_xp2a1_montmul_ulazy2p_ulazy2p:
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
    ldp x<native0>, x<native1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<native2>, x<native3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<native4>, x<native5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<native6>, x<native7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<native8>, x<native9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldr x<native10>, [x1, #80] // @slothy:reads=[field_buffers]
    mvni v<digit_mask>.4s, #192, lsl #24
    ldr q<low>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr q<high>, [x1, #40] // @slothy:reads=[field_buffers]
    zip1 v<pair_word0>.2d, v<low>.2d, v<high>.2d
    zip2 v<pair_word1>.2d, v<low>.2d, v<high>.2d
    ushr v<odd>.2d, v<pair_word0>.2d, #30
    uzp1 v<ga0>.4s, v<pair_word0>.4s, v<odd>.4s
    and v<ga0>.16b, v<ga0>.16b, v<digit_mask>.16b
    ushr v<slice>.2d, v<pair_word0>.2d, #60
    sli v<slice>.2d, v<pair_word1>.2d, #4
    ushr v<odd>.2d, v<slice>.2d, #30
    uzp1 v<ga1>.4s, v<slice>.4s, v<odd>.4s
    and v<ga1>.16b, v<ga1>.16b, v<digit_mask>.16b
    ldr q<low>, [x1, #16] // @slothy:reads=[field_buffers]
    ldr q<high>, [x1, #56] // @slothy:reads=[field_buffers]
    zip1 v<pair_word2>.2d, v<low>.2d, v<high>.2d
    zip2 v<pair_word3>.2d, v<low>.2d, v<high>.2d
    ushr v<slice>.2d, v<pair_word1>.2d, #56
    sli v<slice>.2d, v<pair_word2>.2d, #8
    ushr v<odd>.2d, v<slice>.2d, #30
    uzp1 v<ga2>.4s, v<slice>.4s, v<odd>.4s
    and v<ga2>.16b, v<ga2>.16b, v<digit_mask>.16b
    ushr v<slice>.2d, v<pair_word2>.2d, #52
    sli v<slice>.2d, v<pair_word3>.2d, #12
    ushr v<odd>.2d, v<slice>.2d, #30
    uzp1 v<ga3>.4s, v<slice>.4s, v<odd>.4s
    and v<ga3>.16b, v<ga3>.16b, v<digit_mask>.16b
    ldr d<low>, [x1, #32] // @slothy:reads=[field_buffers]
    ldr q<high>, [x1, #72] // @slothy:reads=[field_buffers]
    zip1 v<pair_word4>.2d, v<low>.2d, v<high>.2d
    zip2 v<pair_word5>.2d, v<low>.2d, v<high>.2d
    ushr v<slice>.2d, v<pair_word3>.2d, #48
    sli v<slice>.2d, v<pair_word4>.2d, #16
    ushr v<odd>.2d, v<slice>.2d, #30
    uzp1 v<ga4>.4s, v<slice>.4s, v<odd>.4s
    and v<ga4>.16b, v<ga4>.16b, v<digit_mask>.16b
    ushr v<slice>.2d, v<pair_word4>.2d, #44
    sli v<slice>.2d, v<pair_word5>.2d, #20
    ushr v<odd>.2d, v<slice>.2d, #30
    uzp1 v<ga5>.4s, v<slice>.4s, v<odd>.4s
    and v<ga5>.16b, v<ga5>.16b, v<digit_mask>.16b
    adds x<left_sum0>, x<native0>, x<native5>
    adcs x<left_sum1>, x<native1>, x<native6>
    adcs x<left_sum2>, x<native2>, x<native7>
    adcs x<left_sum3>, x<native3>, x<native8>
    adcs x<left_sum4>, x<native4>, x<native9>
    adc x<left_sum5>, xzr, x<native10>
    ldp x<native0>, x<native1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<native2>, x<native3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<native4>, x<native5>, [x2, #32] // @slothy:reads=[field_buffers]
    ldp x<native6>, x<native7>, [x2, #48] // @slothy:reads=[field_buffers]
    ldp x<native8>, x<native9>, [x2, #64] // @slothy:reads=[field_buffers]
    ldr x<native10>, [x2, #80] // @slothy:reads=[field_buffers]
    mvni v<digit_mask>.4s, #192, lsl #24
    ldr q<low>, [x2, #0] // @slothy:reads=[field_buffers]
    ldr q<high>, [x2, #40] // @slothy:reads=[field_buffers]
    zip1 v<pair_word0>.2d, v<low>.2d, v<high>.2d
    zip2 v<pair_word1>.2d, v<low>.2d, v<high>.2d
    ushr v<odd>.2d, v<pair_word0>.2d, #30
    uzp1 v<gb0>.4s, v<pair_word0>.4s, v<odd>.4s
    and v<gb0>.16b, v<gb0>.16b, v<digit_mask>.16b
    ushr v<slice>.2d, v<pair_word0>.2d, #60
    sli v<slice>.2d, v<pair_word1>.2d, #4
    ushr v<odd>.2d, v<slice>.2d, #30
    uzp1 v<gb1>.4s, v<slice>.4s, v<odd>.4s
    and v<gb1>.16b, v<gb1>.16b, v<digit_mask>.16b
    ldr q<low>, [x2, #16] // @slothy:reads=[field_buffers]
    ldr q<high>, [x2, #56] // @slothy:reads=[field_buffers]
    zip1 v<pair_word2>.2d, v<low>.2d, v<high>.2d
    zip2 v<pair_word3>.2d, v<low>.2d, v<high>.2d
    ushr v<slice>.2d, v<pair_word1>.2d, #56
    sli v<slice>.2d, v<pair_word2>.2d, #8
    ushr v<odd>.2d, v<slice>.2d, #30
    uzp1 v<gb2>.4s, v<slice>.4s, v<odd>.4s
    and v<gb2>.16b, v<gb2>.16b, v<digit_mask>.16b
    ushr v<slice>.2d, v<pair_word2>.2d, #52
    sli v<slice>.2d, v<pair_word3>.2d, #12
    ushr v<odd>.2d, v<slice>.2d, #30
    uzp1 v<gb3>.4s, v<slice>.4s, v<odd>.4s
    and v<gb3>.16b, v<gb3>.16b, v<digit_mask>.16b
    ldr d<low>, [x2, #32] // @slothy:reads=[field_buffers]
    ldr q<high>, [x2, #72] // @slothy:reads=[field_buffers]
    zip1 v<pair_word4>.2d, v<low>.2d, v<high>.2d
    zip2 v<pair_word5>.2d, v<low>.2d, v<high>.2d
    ushr v<slice>.2d, v<pair_word3>.2d, #48
    sli v<slice>.2d, v<pair_word4>.2d, #16
    ushr v<odd>.2d, v<slice>.2d, #30
    uzp1 v<gb4>.4s, v<slice>.4s, v<odd>.4s
    and v<gb4>.16b, v<gb4>.16b, v<digit_mask>.16b
    ushr v<slice>.2d, v<pair_word4>.2d, #44
    sli v<slice>.2d, v<pair_word5>.2d, #20
    ushr v<odd>.2d, v<slice>.2d, #30
    uzp1 v<gb5>.4s, v<slice>.4s, v<odd>.4s
    and v<gb5>.16b, v<gb5>.16b, v<digit_mask>.16b
    adds x<right_sum0>, x<native0>, x<native5>
    adcs x<right_sum1>, x<native1>, x<native6>
    adcs x<right_sum2>, x<native2>, x<native7>
    adcs x<right_sum3>, x<native3>, x<native8>
    adcs x<right_sum4>, x<native4>, x<native9>
    adc x<right_sum5>, xzr, x<native10>
    addp v<gauss_bank6>.2d, v<ga0>.2d, v<ga1>.2d
    addp v<gauss_bank7>.2d, v<gb0>.2d, v<gb1>.2d
    addp v<gauss_bank8>.2d, v<ga2>.2d, v<ga3>.2d
    addp v<gauss_bank9>.2d, v<gb2>.2d, v<gb3>.2d
    addp v<gauss_bank10>.2d, v<ga4>.2d, v<ga5>.2d
    addp v<gauss_bank11>.2d, v<gb4>.2d, v<gb5>.2d
    umull v<pair_sum_product>.2d, v<gauss_bank6>.2s, v<gauss_bank7>.2s
    umull v<even_product>.2d, v<ga0>.2s, v<gb0>.2s
    umull2 v<odd_product0>.2d, v<ga0>.4s, v<gb0>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    orr v<small_word0>.16b, v<even_product>.16b, v<even_product>.16b
    sli v<small_word0>.2d, v<pair_sum_product>.2d, #30
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    // Subtractive split at bit 192. Keep the absolute differences in registers.
    subs x<da0>, x<left_sum3>, x<left_sum0>
    sbcs x<da1>, x<left_sum4>, x<left_sum1>
    sbcs x<da2>, x<left_sum5>, x<left_sum2>
    csetm x<da_mask>, cc
    eor x<da0>, x<da0>, x<da_mask>
    eor x<da1>, x<da1>, x<da_mask>
    eor x<da2>, x<da2>, x<da_mask>
    ext v<swapped>.16b, v<gauss_bank7>.16b, v<gauss_bank7>.16b, #8
    umull2 v<pair_sum_product>.2d, v<gauss_bank6>.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v<gauss_bank6>.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga1>.2s, v<gb0>.2s
    umull2 v<odd_product1>.2d, v<ga1>.4s, v<gb0>.4s
    umlal v<even_product>.2d, v<ga0>.2s, v<gb1>.2s
    umlal2 v<odd_product1>.2d, v<ga0>.4s, v<gb1>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word0>.2d, v<even_product>.2d, #60
    ushr v<small_word1>.2d, v<even_product>.2d, #4
    sli v<small_word1>.2d, v<pair_sum_product>.2d, #26
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    and x<da_bit>, x<da_mask>, #1
    adds x<da0>, x<da0>, x<da_bit>
    adcs x<da1>, x<da1>, xzr
    adc x<da2>, x<da2>, xzr
    subs x<db0>, x<right_sum3>, x<right_sum0>
    sbcs x<db1>, x<right_sum4>, x<right_sum1>
    sbcs x<db2>, x<right_sum5>, x<right_sum2>
    csetm x<db_mask>, cc
    eor x<db0>, x<db0>, x<db_mask>
    eor x<db1>, x<db1>, x<db_mask>
    eor x<db2>, x<db2>, x<db_mask>
    and x<db_bit>, x<db_mask>, #1
    adds x<db0>, x<db0>, x<db_bit>
    adcs x<db1>, x<db1>, xzr
    adc x<db2>, x<db2>, xzr
    umull v<pair_sum_product>.2d, v<gauss_bank8>.2s, v<gauss_bank7>.2s
    umlal2 v<pair_sum_product>.2d, v<gauss_bank6>.4s, v<gauss_bank7>.4s
    umlal v<pair_sum_product>.2d, v<gauss_bank6>.2s, v<gauss_bank9>.2s
    umull v<even_product>.2d, v<ga2>.2s, v<gb0>.2s
    umull2 v<odd_product0>.2d, v<ga2>.4s, v<gb0>.4s
    umlal v<even_product>.2d, v<ga1>.2s, v<gb1>.2s
    umlal2 v<odd_product0>.2d, v<ga1>.4s, v<gb1>.4s
    umlal v<even_product>.2d, v<ga0>.2s, v<gb2>.2s
    umlal2 v<odd_product0>.2d, v<ga0>.4s, v<gb2>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word1>.2d, v<even_product>.2d, #56
    ushr v<small_word2>.2d, v<even_product>.2d, #8
    sli v<small_word2>.2d, v<pair_sum_product>.2d, #22
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    eon x<negative>, x<da_mask>, x<db_mask>

    subs x<leaf_da>, x<left_sum1>, x<left_sum0>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<right_sum1>, x<right_sum0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product0>, x<left_sum0>, x<right_sum0>
    umulh x<product1>, x<left_sum0>, x<right_sum0>
    cmp x<leaf_mask>, #1
    ext v<swapped>.16b, v<gauss_bank7>.16b, v<gauss_bank7>.16b, #8
    umull2 v<pair_sum_product>.2d, v<gauss_bank8>.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v<gauss_bank8>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gauss_bank9>.16b, v<gauss_bank9>.16b, #8
    umlal2 v<pair_sum_product>.2d, v<gauss_bank6>.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v<gauss_bank6>.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga3>.2s, v<gb0>.2s
    umull2 v<odd_product1>.2d, v<ga3>.4s, v<gb0>.4s
    umlal v<even_product>.2d, v<ga2>.2s, v<gb1>.2s
    umlal2 v<odd_product1>.2d, v<ga2>.4s, v<gb1>.4s
    umlal v<even_product>.2d, v<ga1>.2s, v<gb2>.2s
    umlal2 v<odd_product1>.2d, v<ga1>.4s, v<gb2>.4s
    umlal v<even_product>.2d, v<ga0>.2s, v<gb3>.2s
    umlal2 v<odd_product1>.2d, v<ga0>.4s, v<gb3>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word2>.2d, v<even_product>.2d, #52
    ushr v<small_word3>.2d, v<even_product>.2d, #12
    sli v<small_word3>.2d, v<pair_sum_product>.2d, #18
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<product2>, x<left_sum1>, x<right_sum1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product2>
    adcs x<leaf_cross1>, x<leaf_cross1>, xzr
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product1>, x<product1>, x<leaf_cross0>
    umulh x<product3>, x<left_sum1>, x<right_sum1>
    adcs x<product2>, x<product2>, x<leaf_cross1>
    adc x<leaf_cross2>, x<leaf_cross2>, x<product3>
    adds x<product2>, x<product2>, x<product3>
    adc x<product3>, x<leaf_cross2>, xzr
    mul x<leaf_lo>, x<left_sum0>, x<right_sum2>
    umulh x<leaf_carry>, x<left_sum0>, x<right_sum2>
    mul x<leaf_mid>, x<left_sum1>, x<right_sum2>
    umulh x<leaf_hi>, x<left_sum1>, x<right_sum2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adc x<product4>, x<leaf_hi>, xzr
    umull v<pair_sum_product>.2d, v<gauss_bank10>.2s, v<gauss_bank7>.2s
    umlal2 v<pair_sum_product>.2d, v<gauss_bank8>.4s, v<gauss_bank7>.4s
    umlal v<pair_sum_product>.2d, v<gauss_bank8>.2s, v<gauss_bank9>.2s
    umlal2 v<pair_sum_product>.2d, v<gauss_bank6>.4s, v<gauss_bank9>.4s
    umlal v<pair_sum_product>.2d, v<gauss_bank6>.2s, v<gauss_bank11>.2s
    umull v<even_product>.2d, v<ga4>.2s, v<gb0>.2s
    umull2 v<odd_product0>.2d, v<ga4>.4s, v<gb0>.4s
    umlal v<even_product>.2d, v<ga3>.2s, v<gb1>.2s
    umlal2 v<odd_product0>.2d, v<ga3>.4s, v<gb1>.4s
    umlal v<even_product>.2d, v<ga2>.2s, v<gb2>.2s
    umlal2 v<odd_product0>.2d, v<ga2>.4s, v<gb2>.4s
    umlal v<even_product>.2d, v<ga1>.2s, v<gb3>.2s
    umlal2 v<odd_product0>.2d, v<ga1>.4s, v<gb3>.4s
    umlal v<even_product>.2d, v<ga0>.2s, v<gb4>.2s
    umlal2 v<odd_product0>.2d, v<ga0>.4s, v<gb4>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word3>.2d, v<even_product>.2d, #48
    ushr v<small_word4>.2d, v<even_product>.2d, #16
    sli v<small_word4>.2d, v<pair_sum_product>.2d, #14
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    mul x<leaf_lo>, x<right_sum0>, x<left_sum2>
    umulh x<leaf_carry>, x<right_sum0>, x<left_sum2>
    mul x<leaf_mid>, x<right_sum1>, x<left_sum2>
    umulh x<leaf_hi>, x<right_sum1>, x<left_sum2>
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
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<right_sum4>, x<right_sum3>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    ext v<swapped>.16b, v<gauss_bank7>.16b, v<gauss_bank7>.16b, #8
    umull2 v<pair_sum_product>.2d, v<gauss_bank10>.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v<gauss_bank10>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gauss_bank9>.16b, v<gauss_bank9>.16b, #8
    umlal2 v<pair_sum_product>.2d, v<gauss_bank8>.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v<gauss_bank8>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gauss_bank11>.16b, v<gauss_bank11>.16b, #8
    umlal2 v<pair_sum_product>.2d, v<gauss_bank6>.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v<gauss_bank6>.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga5>.2s, v<gb0>.2s
    umull2 v<odd_product1>.2d, v<ga5>.4s, v<gb0>.4s
    umlal v<even_product>.2d, v<ga4>.2s, v<gb1>.2s
    umlal2 v<odd_product1>.2d, v<ga4>.4s, v<gb1>.4s
    umlal v<even_product>.2d, v<ga3>.2s, v<gb2>.2s
    umlal2 v<odd_product1>.2d, v<ga3>.4s, v<gb2>.4s
    umlal v<even_product>.2d, v<ga2>.2s, v<gb3>.2s
    umlal2 v<odd_product1>.2d, v<ga2>.4s, v<gb3>.4s
    umlal v<even_product>.2d, v<ga1>.2s, v<gb4>.2s
    umlal2 v<odd_product1>.2d, v<ga1>.4s, v<gb4>.4s
    umlal v<even_product>.2d, v<ga0>.2s, v<gb5>.2s
    umlal2 v<odd_product1>.2d, v<ga0>.4s, v<gb5>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word4>.2d, v<even_product>.2d, #44
    ushr v<small_word5>.2d, v<even_product>.2d, #20
    sli v<small_word5>.2d, v<pair_sum_product>.2d, #10
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product6>, x<left_sum3>, x<right_sum3>
    umulh x<product7>, x<left_sum3>, x<right_sum3>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product6>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product7>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<product8>, x<left_sum4>, x<right_sum4>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product8>
    adcs x<leaf_cross1>, x<leaf_cross1>, xzr
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product7>, x<product7>, x<leaf_cross0>
    umulh x<product9>, x<left_sum4>, x<right_sum4>
    adcs x<product8>, x<product8>, x<leaf_cross1>
    adc x<leaf_cross2>, x<leaf_cross2>, x<product9>
    adds x<product8>, x<product8>, x<product9>
    adc x<product9>, x<leaf_cross2>, xzr
    mul x<leaf_lo>, x<left_sum3>, x<right_sum5>
    umulh x<leaf_carry>, x<left_sum3>, x<right_sum5>
    mul x<leaf_mid>, x<left_sum4>, x<right_sum5>
    umulh x<leaf_hi>, x<left_sum4>, x<right_sum5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<right_sum3>, x<left_sum5>
    umull2 v<pair_sum_product>.2d, v<gauss_bank10>.4s, v<gauss_bank7>.4s
    umlal v<pair_sum_product>.2d, v<gauss_bank10>.2s, v<gauss_bank9>.2s
    umlal2 v<pair_sum_product>.2d, v<gauss_bank8>.4s, v<gauss_bank9>.4s
    umlal v<pair_sum_product>.2d, v<gauss_bank8>.2s, v<gauss_bank11>.2s
    umlal2 v<pair_sum_product>.2d, v<gauss_bank6>.4s, v<gauss_bank11>.4s
    umull v<even_product>.2d, v<ga5>.2s, v<gb1>.2s
    umull2 v<odd_product0>.2d, v<ga5>.4s, v<gb1>.4s
    umlal v<even_product>.2d, v<ga4>.2s, v<gb2>.2s
    umlal2 v<odd_product0>.2d, v<ga4>.4s, v<gb2>.4s
    umlal v<even_product>.2d, v<ga3>.2s, v<gb3>.2s
    umlal2 v<odd_product0>.2d, v<ga3>.4s, v<gb3>.4s
    umlal v<even_product>.2d, v<ga2>.2s, v<gb4>.2s
    umlal2 v<odd_product0>.2d, v<ga2>.4s, v<gb4>.4s
    umlal v<even_product>.2d, v<ga1>.2s, v<gb5>.2s
    umlal2 v<odd_product0>.2d, v<ga1>.4s, v<gb5>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word5>.2d, v<even_product>.2d, #40
    ushr v<gauss_bank6>.2d, v<even_product>.2d, #24
    sli v<gauss_bank6>.2d, v<pair_sum_product>.2d, #6
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    umulh x<leaf_carry>, x<right_sum3>, x<left_sum5>
    mul x<leaf_mid>, x<right_sum4>, x<left_sum5>
    umulh x<leaf_hi>, x<right_sum4>, x<left_sum5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, x<product10>
    smaddl x<product10>, w<left_sum5>, w<right_sum5>, x<product10>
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
    umulh x<middle1>, x<da0>, x<db0>
    ext v<swapped>.16b, v<gauss_bank9>.16b, v<gauss_bank9>.16b, #8
    umull2 v<pair_sum_product>.2d, v<gauss_bank10>.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v<gauss_bank10>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gauss_bank11>.16b, v<gauss_bank11>.16b, #8
    umlal2 v<pair_sum_product>.2d, v<gauss_bank8>.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v<gauss_bank8>.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga5>.2s, v<gb2>.2s
    umull2 v<odd_product1>.2d, v<ga5>.4s, v<gb2>.4s
    umlal v<even_product>.2d, v<ga4>.2s, v<gb3>.2s
    umlal2 v<odd_product1>.2d, v<ga4>.4s, v<gb3>.4s
    umlal v<even_product>.2d, v<ga3>.2s, v<gb4>.2s
    umlal2 v<odd_product1>.2d, v<ga3>.4s, v<gb4>.4s
    umlal v<even_product>.2d, v<ga2>.2s, v<gb5>.2s
    umlal2 v<odd_product1>.2d, v<ga2>.4s, v<gb5>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<gauss_bank6>.2d, v<even_product>.2d, #36
    ushr v<gauss_bank7>.2d, v<even_product>.2d, #28
    sli v<gauss_bank7>.2d, v<pair_sum_product>.2d, #2
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<middle0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<middle1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<middle2>, x<da1>, x<db1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<middle2>
    adcs x<leaf_cross1>, x<leaf_cross1>, xzr
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<middle1>, x<middle1>, x<leaf_cross0>
    umulh x<middle3>, x<da1>, x<db1>
    adcs x<middle2>, x<middle2>, x<leaf_cross1>
    adc x<leaf_cross2>, x<leaf_cross2>, x<middle3>
    adds x<middle2>, x<middle2>, x<middle3>
    adc x<middle3>, x<leaf_cross2>, xzr
    mul x<leaf_lo>, x<da0>, x<db2>
    umulh x<leaf_carry>, x<da0>, x<db2>
    mul x<leaf_mid>, x<da1>, x<db2>
    umulh x<leaf_hi>, x<da1>, x<db2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    umull2 v<pair_sum_product>.2d, v<gauss_bank10>.4s, v<gauss_bank9>.4s
    umlal v<pair_sum_product>.2d, v<gauss_bank10>.2s, v<gauss_bank11>.2s
    umlal2 v<pair_sum_product>.2d, v<gauss_bank8>.4s, v<gauss_bank11>.4s
    umull v<even_product>.2d, v<ga5>.2s, v<gb3>.2s
    umull2 v<odd_product0>.2d, v<ga5>.4s, v<gb3>.4s
    umlal v<even_product>.2d, v<ga4>.2s, v<gb4>.2s
    umlal2 v<odd_product0>.2d, v<ga4>.4s, v<gb4>.4s
    umlal v<even_product>.2d, v<ga3>.2s, v<gb5>.2s
    umlal2 v<odd_product0>.2d, v<ga3>.4s, v<gb5>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<gauss_bank7>.2d, v<even_product>.2d, #32
    sli v<gauss_bank7>.2d, v<pair_sum_product>.2d, #62
    ushr v<gauss_bank8>.2d, v<pair_sum_product>.2d, #2
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    adc x<middle4>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<db0>, x<da2>
    umulh x<leaf_carry>, x<db0>, x<da2>
    mul x<leaf_mid>, x<db1>, x<da2>
    umulh x<leaf_hi>, x<db1>, x<da2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    adcs x<middle4>, x<middle4>, x<leaf_hi>
    adc x<middle5>, xzr, xzr
    mul x<leaf_lo>, x<da2>, x<db2>
    umulh x<leaf_hi>, x<da2>, x<db2>
    adds x<middle4>, x<middle4>, x<leaf_lo>
    adc x<middle5>, x<middle5>, x<leaf_hi>
    // Merge the diagonals and signed difference into the middle 384-bit coefficient.
    ext v<swapped>.16b, v<gauss_bank11>.16b, v<gauss_bank11>.16b, #8
    umull2 v<pair_sum_product>.2d, v<gauss_bank10>.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v<gauss_bank10>.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga5>.2s, v<gb4>.2s
    umull2 v<odd_product1>.2d, v<ga5>.4s, v<gb4>.4s
    umlal v<even_product>.2d, v<ga4>.2s, v<gb5>.2s
    umlal2 v<odd_product1>.2d, v<ga4>.4s, v<gb5>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<gauss_bank8>.2d, v<even_product>.2d, #28
    sli v<gauss_bank8>.2d, v<pair_sum_product>.2d, #58
    ushr v<gauss_bank9>.2d, v<pair_sum_product>.2d, #6
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    eor x<middle0>, x<middle0>, x<negative>
    eor x<middle1>, x<middle1>, x<negative>
    eor x<middle2>, x<middle2>, x<negative>
    eor x<middle3>, x<middle3>, x<negative>
    eor x<middle4>, x<middle4>, x<negative>
    eor x<middle5>, x<middle5>, x<negative>
    cmp x<negative>, #1
    adcs x<middle0>, x<middle0>, x<product0>
    adcs x<middle1>, x<middle1>, x<product1>
    adcs x<middle2>, x<middle2>, x<product2>
    adcs x<middle3>, x<middle3>, x<product3>
    adcs x<middle4>, x<middle4>, x<product4>
    adc x<middle5>, x<middle5>, x<product5>
    adds x<middle0>, x<middle0>, x<product6>
    adcs x<middle1>, x<middle1>, x<product7>
    umull2 v<pair_sum_product>.2d, v<gauss_bank10>.4s, v<gauss_bank11>.4s
    umull v<even_product>.2d, v<ga5>.2s, v<gb5>.2s
    umull2 v<odd_product0>.2d, v<ga5>.4s, v<gb5>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<gauss_bank9>.2d, v<even_product>.2d, #24
    sli v<gauss_bank9>.2d, v<pair_sum_product>.2d, #54
    ushr v<gauss_bank10>.2d, v<pair_sum_product>.2d, #10
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    sli v<gauss_bank10>.2d, v<odd_product0>.2d, #20
    adcs x<middle2>, x<middle2>, x<product8>
    adcs x<middle3>, x<middle3>, x<product9>
    adcs x<middle4>, x<middle4>, x<product10>
    adc x<middle5>, x<middle5>, xzr
    adds x<product3>, x<product3>, x<middle0>
    adcs x<product4>, x<product4>, x<middle1>
    adcs x<product5>, x<product5>, x<middle2>
    adcs x<product6>, x<product6>, x<middle3>
    adcs x<product7>, x<product7>, x<middle4>
    adcs x<product8>, x<product8>, x<middle5>
    adcs x<product9>, x<product9>, xzr
    adc x<product10>, x<product10>, xzr
    umov x<lower_block0>, v<small_word0>.d[0]
    subs x<product0>, x<product0>, x<lower_block0>
    umov x<lower_block1>, v<small_word1>.d[0]
    sbcs x<product1>, x<product1>, x<lower_block1>
    umov x<diagonal>, v<small_word2>.d[0]
    sbcs x<product2>, x<product2>, x<diagonal>
    umov x<diagonal>, v<small_word3>.d[0]
    sbcs x<product3>, x<product3>, x<diagonal>
    umov x<diagonal>, v<small_word4>.d[0]
    sbcs x<product4>, x<product4>, x<diagonal>
    umov x<diagonal>, v<small_word5>.d[0]
    sbcs x<product5>, x<product5>, x<diagonal>
    umov x<diagonal>, v<gauss_bank6>.d[0]
    sbcs x<product6>, x<product6>, x<diagonal>
    umov x<diagonal>, v<gauss_bank7>.d[0]
    sbcs x<product7>, x<product7>, x<diagonal>
    umov x<diagonal>, v<gauss_bank8>.d[0]
    sbcs x<product8>, x<product8>, x<diagonal>
    umov x<diagonal>, v<gauss_bank9>.d[0]
    sbcs x<product9>, x<product9>, x<diagonal>
    sbc x<product10>, x<product10>, xzr
    umov x<upper_block0>, v<small_word0>.d[1]
    subs x<product0>, x<product0>, x<upper_block0>
    umov x<upper_block1>, v<small_word1>.d[1]
    sbcs x<product1>, x<product1>, x<upper_block1>
    umov x<upper_block2>, v<small_word2>.d[1]
    sbcs x<product2>, x<product2>, x<upper_block2>
    umov x<upper_block3>, v<small_word3>.d[1]
    sbcs x<product3>, x<product3>, x<upper_block3>
    umov x<upper_block4>, v<small_word4>.d[1]
    sbcs x<product4>, x<product4>, x<upper_block4>
    umov x<upper_block5>, v<small_word5>.d[1]
    sbcs x<product5>, x<product5>, x<upper_block5>
    umov x<upper_block6>, v<gauss_bank6>.d[1]
    sbcs x<product6>, x<product6>, x<upper_block6>
    umov x<upper_block7>, v<gauss_bank7>.d[1]
    sbcs x<product7>, x<product7>, x<upper_block7>
    umov x<upper_block8>, v<gauss_bank8>.d[1]
    sbcs x<product8>, x<product8>, x<upper_block8>
    umov x<upper_block9>, v<gauss_bank9>.d[1]
    sbcs x<product9>, x<product9>, x<upper_block9>
    umov x<upper_block10>, v<gauss_bank10>.d[1]
    sbc x<product10>, x<product10>, x<upper_block10>
    adds x<upper_block0>, x<upper_block0>, x<product5>
    adcs x<upper_block1>, x<upper_block1>, x<product6>
    adcs x<upper_block2>, x<upper_block2>, x<product7>
    adcs x<upper_block3>, x<upper_block3>, x<product8>
    adcs x<upper_block4>, x<upper_block4>, x<product9>
    adcs x<upper_block5>, x<upper_block5>, x<product10>
    adcs x<upper_block6>, x<upper_block6>, xzr
    adcs x<upper_block7>, x<upper_block7>, xzr
    adcs x<upper_block8>, x<upper_block8>, xzr
    adcs x<upper_block9>, x<upper_block9>, xzr
    adc x<upper_block10>, x<upper_block10>, xzr
    umov x<lower_block2>, v<small_word2>.d[0]
    umov x<lower_block3>, v<small_word3>.d[0]
    umov x<lower_block4>, v<small_word4>.d[0]
    umov x<lower_block5>, v<small_word5>.d[0]
    adds x<lower_block5>, x<lower_block5>, x<product0>
    umov x<lower_block6>, v<gauss_bank6>.d[0]
    adcs x<lower_block6>, x<lower_block6>, x<product1>
    umov x<lower_block7>, v<gauss_bank7>.d[0]
    adcs x<lower_block7>, x<lower_block7>, x<product2>
    umov x<lower_block8>, v<gauss_bank8>.d[0]
    adcs x<lower_block8>, x<lower_block8>, x<product3>
    umov x<lower_block9>, v<gauss_bank9>.d[0]
    adcs x<lower_block9>, x<lower_block9>, x<product4>
    adc x<lower_block10>, xzr, xzr
    lsl x<fragment>, x<lower_block0>, #4
    adds x<product0>, x<lower_block0>, x<fragment>
    extr x<fragment>, x<lower_block1>, x<lower_block0>, #60
    adcs x<product1>, x<lower_block1>, x<fragment>
    extr x<fragment>, x<lower_block2>, x<lower_block1>, #60
    adcs x<product2>, x<lower_block2>, x<fragment>
    extr x<fragment>, x<lower_block3>, x<lower_block2>, #60
    adcs x<product3>, x<lower_block3>, x<fragment>
    extr x<fragment>, x<lower_block4>, x<lower_block3>, #60
    adcs x<product4>, x<lower_block4>, x<fragment>
    extr x<fragment>, x<lower_block5>, x<lower_block4>, #60
    adcs x<product5>, x<lower_block5>, x<fragment>
    extr x<fragment>, x<lower_block6>, x<lower_block5>, #60
    adcs x<product6>, x<lower_block6>, x<fragment>
    extr x<fragment>, x<lower_block7>, x<lower_block6>, #60
    adcs x<product7>, x<lower_block7>, x<fragment>
    extr x<fragment>, x<lower_block8>, x<lower_block7>, #60
    adcs x<product8>, x<lower_block8>, x<fragment>
    extr x<fragment>, x<lower_block9>, x<lower_block8>, #60
    adcs x<product9>, x<lower_block9>, x<fragment>
    extr x<fragment>, x<lower_block10>, x<lower_block9>, #60
    adc x<product10>, x<lower_block10>, x<fragment>
    lsl x<fragment>, x<product0>, #24
    adds x<fold0>, x<upper_block0>, x<fragment>
    extr x<fragment>, x<product1>, x<product0>, #40
    adcs x<fold1>, x<upper_block1>, x<fragment>
    extr x<fragment>, x<product2>, x<product1>, #40
    adcs x<fold2>, x<upper_block2>, x<fragment>
    extr x<fragment>, x<product3>, x<product2>, #40
    adcs x<fold3>, x<upper_block3>, x<fragment>
    extr x<fragment>, x<product4>, x<product3>, #40
    adcs x<fold4>, x<upper_block4>, x<fragment>
    extr x<fragment>, x<product5>, x<product4>, #40
    adcs x<fold5>, x<upper_block5>, x<fragment>
    extr x<fragment>, x<product6>, x<product5>, #40
    adcs x<fold6>, x<upper_block6>, x<fragment>
    extr x<fragment>, x<product7>, x<product6>, #40
    adcs x<fold7>, x<upper_block7>, x<fragment>
    extr x<fragment>, x<product8>, x<product7>, #40
    adcs x<fold8>, x<upper_block8>, x<fragment>
    extr x<fragment>, x<product9>, x<product8>, #40
    adcs x<fold9>, x<upper_block9>, x<fragment>
    extr x<fragment>, x<product10>, x<product9>, #40
    adc x<fold10>, x<upper_block10>, x<fragment>
    fmov d<gauss_bank0>, x<fold0>
    ins v<gauss_bank0>.d[1], x<fold1>
    fmov d<gauss_bank1>, x<fold2>
    ins v<gauss_bank1>.d[1], x<fold3>
    fmov d<gauss_bank2>, x<fold4>
    ins v<gauss_bank2>.d[1], x<fold5>
    fmov d<gauss_bank3>, x<fold6>
    ins v<gauss_bank3>.d[1], x<fold7>
    fmov d<gauss_bank4>, x<fold8>
    ins v<gauss_bank4>.d[1], x<fold9>
    dup v<gauss_bank5>.2d, x<fold10>

    ldp x<native0>, x<native1>, [x1, #88] // @slothy:reads=[field_buffers]
    ldp x<native2>, x<native3>, [x1, #104] // @slothy:reads=[field_buffers]
    ldp x<native4>, x<native5>, [x1, #120] // @slothy:reads=[field_buffers]
    ldp x<native6>, x<native7>, [x1, #136] // @slothy:reads=[field_buffers]
    ldp x<native8>, x<native9>, [x1, #152] // @slothy:reads=[field_buffers]
    ldr x<native10>, [x1, #168] // @slothy:reads=[field_buffers]
    mvni v<digit_mask>.4s, #192, lsl #24
    ldr q<low>, [x1, #88] // @slothy:reads=[field_buffers]
    ldr q<high>, [x1, #128] // @slothy:reads=[field_buffers]
    zip1 v<pair_word0>.2d, v<low>.2d, v<high>.2d
    zip2 v<pair_word1>.2d, v<low>.2d, v<high>.2d
    ushr v<odd>.2d, v<pair_word0>.2d, #30
    uzp1 v<ga0>.4s, v<pair_word0>.4s, v<odd>.4s
    and v<ga0>.16b, v<ga0>.16b, v<digit_mask>.16b
    ushr v<slice>.2d, v<pair_word0>.2d, #60
    sli v<slice>.2d, v<pair_word1>.2d, #4
    ushr v<odd>.2d, v<slice>.2d, #30
    uzp1 v<ga1>.4s, v<slice>.4s, v<odd>.4s
    and v<ga1>.16b, v<ga1>.16b, v<digit_mask>.16b
    ldr q<low>, [x1, #104] // @slothy:reads=[field_buffers]
    ldr q<high>, [x1, #144] // @slothy:reads=[field_buffers]
    zip1 v<pair_word2>.2d, v<low>.2d, v<high>.2d
    zip2 v<pair_word3>.2d, v<low>.2d, v<high>.2d
    ushr v<slice>.2d, v<pair_word1>.2d, #56
    sli v<slice>.2d, v<pair_word2>.2d, #8
    ushr v<odd>.2d, v<slice>.2d, #30
    uzp1 v<ga2>.4s, v<slice>.4s, v<odd>.4s
    and v<ga2>.16b, v<ga2>.16b, v<digit_mask>.16b
    ushr v<slice>.2d, v<pair_word2>.2d, #52
    sli v<slice>.2d, v<pair_word3>.2d, #12
    ushr v<odd>.2d, v<slice>.2d, #30
    uzp1 v<ga3>.4s, v<slice>.4s, v<odd>.4s
    and v<ga3>.16b, v<ga3>.16b, v<digit_mask>.16b
    ldr d<low>, [x1, #120] // @slothy:reads=[field_buffers]
    ldr q<high>, [x1, #160] // @slothy:reads=[field_buffers]
    zip1 v<pair_word4>.2d, v<low>.2d, v<high>.2d
    zip2 v<pair_word5>.2d, v<low>.2d, v<high>.2d
    ushr v<slice>.2d, v<pair_word3>.2d, #48
    sli v<slice>.2d, v<pair_word4>.2d, #16
    ushr v<odd>.2d, v<slice>.2d, #30
    uzp1 v<ga4>.4s, v<slice>.4s, v<odd>.4s
    and v<ga4>.16b, v<ga4>.16b, v<digit_mask>.16b
    ushr v<slice>.2d, v<pair_word4>.2d, #44
    sli v<slice>.2d, v<pair_word5>.2d, #20
    ushr v<odd>.2d, v<slice>.2d, #30
    uzp1 v<ga5>.4s, v<slice>.4s, v<odd>.4s
    and v<ga5>.16b, v<ga5>.16b, v<digit_mask>.16b
    adds x<left_sum0>, x<native0>, x<native5>
    adcs x<left_sum1>, x<native1>, x<native6>
    adcs x<left_sum2>, x<native2>, x<native7>
    adcs x<left_sum3>, x<native3>, x<native8>
    adcs x<left_sum4>, x<native4>, x<native9>
    adc x<left_sum5>, xzr, x<native10>
    ldp x<native0>, x<native1>, [x2, #88] // @slothy:reads=[field_buffers]
    ldp x<native2>, x<native3>, [x2, #104] // @slothy:reads=[field_buffers]
    ldp x<native4>, x<native5>, [x2, #120] // @slothy:reads=[field_buffers]
    ldp x<native6>, x<native7>, [x2, #136] // @slothy:reads=[field_buffers]
    ldp x<native8>, x<native9>, [x2, #152] // @slothy:reads=[field_buffers]
    ldr x<native10>, [x2, #168] // @slothy:reads=[field_buffers]
    mvni v<digit_mask>.4s, #192, lsl #24
    ldr q<low>, [x2, #88] // @slothy:reads=[field_buffers]
    ldr q<high>, [x2, #128] // @slothy:reads=[field_buffers]
    zip1 v<pair_word0>.2d, v<low>.2d, v<high>.2d
    zip2 v<pair_word1>.2d, v<low>.2d, v<high>.2d
    ushr v<odd>.2d, v<pair_word0>.2d, #30
    uzp1 v<gb0>.4s, v<pair_word0>.4s, v<odd>.4s
    and v<gb0>.16b, v<gb0>.16b, v<digit_mask>.16b
    ushr v<slice>.2d, v<pair_word0>.2d, #60
    sli v<slice>.2d, v<pair_word1>.2d, #4
    ushr v<odd>.2d, v<slice>.2d, #30
    uzp1 v<gb1>.4s, v<slice>.4s, v<odd>.4s
    and v<gb1>.16b, v<gb1>.16b, v<digit_mask>.16b
    ldr q<low>, [x2, #104] // @slothy:reads=[field_buffers]
    ldr q<high>, [x2, #144] // @slothy:reads=[field_buffers]
    zip1 v<pair_word2>.2d, v<low>.2d, v<high>.2d
    zip2 v<pair_word3>.2d, v<low>.2d, v<high>.2d
    ushr v<slice>.2d, v<pair_word1>.2d, #56
    sli v<slice>.2d, v<pair_word2>.2d, #8
    ushr v<odd>.2d, v<slice>.2d, #30
    uzp1 v<gb2>.4s, v<slice>.4s, v<odd>.4s
    and v<gb2>.16b, v<gb2>.16b, v<digit_mask>.16b
    ushr v<slice>.2d, v<pair_word2>.2d, #52
    sli v<slice>.2d, v<pair_word3>.2d, #12
    ushr v<odd>.2d, v<slice>.2d, #30
    uzp1 v<gb3>.4s, v<slice>.4s, v<odd>.4s
    and v<gb3>.16b, v<gb3>.16b, v<digit_mask>.16b
    ldr d<low>, [x2, #120] // @slothy:reads=[field_buffers]
    ldr q<high>, [x2, #160] // @slothy:reads=[field_buffers]
    zip1 v<pair_word4>.2d, v<low>.2d, v<high>.2d
    zip2 v<pair_word5>.2d, v<low>.2d, v<high>.2d
    ushr v<slice>.2d, v<pair_word3>.2d, #48
    sli v<slice>.2d, v<pair_word4>.2d, #16
    ushr v<odd>.2d, v<slice>.2d, #30
    uzp1 v<gb4>.4s, v<slice>.4s, v<odd>.4s
    and v<gb4>.16b, v<gb4>.16b, v<digit_mask>.16b
    ushr v<slice>.2d, v<pair_word4>.2d, #44
    sli v<slice>.2d, v<pair_word5>.2d, #20
    ushr v<odd>.2d, v<slice>.2d, #30
    uzp1 v<gb5>.4s, v<slice>.4s, v<odd>.4s
    and v<gb5>.16b, v<gb5>.16b, v<digit_mask>.16b
    adds x<right_sum0>, x<native0>, x<native5>
    adcs x<right_sum1>, x<native1>, x<native6>
    adcs x<right_sum2>, x<native2>, x<native7>
    adcs x<right_sum3>, x<native3>, x<native8>
    adcs x<right_sum4>, x<native4>, x<native9>
    adc x<right_sum5>, xzr, x<native10>
    addp v<gauss_bank6>.2d, v<ga0>.2d, v<ga1>.2d
    addp v<gauss_bank7>.2d, v<gb0>.2d, v<gb1>.2d
    addp v<gauss_bank8>.2d, v<ga2>.2d, v<ga3>.2d
    addp v<gauss_bank9>.2d, v<gb2>.2d, v<gb3>.2d
    addp v<gauss_bank10>.2d, v<ga4>.2d, v<ga5>.2d
    addp v<gauss_bank11>.2d, v<gb4>.2d, v<gb5>.2d
    umull v<pair_sum_product>.2d, v<gauss_bank6>.2s, v<gauss_bank7>.2s
    umull v<even_product>.2d, v<ga0>.2s, v<gb0>.2s
    umull2 v<odd_product0>.2d, v<ga0>.4s, v<gb0>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    orr v<small_word0>.16b, v<even_product>.16b, v<even_product>.16b
    sli v<small_word0>.2d, v<pair_sum_product>.2d, #30
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    // Subtractive split at bit 192. Keep the absolute differences in registers.
    subs x<da0>, x<left_sum3>, x<left_sum0>
    sbcs x<da1>, x<left_sum4>, x<left_sum1>
    sbcs x<da2>, x<left_sum5>, x<left_sum2>
    csetm x<da_mask>, cc
    eor x<da0>, x<da0>, x<da_mask>
    eor x<da1>, x<da1>, x<da_mask>
    eor x<da2>, x<da2>, x<da_mask>
    ext v<swapped>.16b, v<gauss_bank7>.16b, v<gauss_bank7>.16b, #8
    umull2 v<pair_sum_product>.2d, v<gauss_bank6>.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v<gauss_bank6>.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga1>.2s, v<gb0>.2s
    umull2 v<odd_product1>.2d, v<ga1>.4s, v<gb0>.4s
    umlal v<even_product>.2d, v<ga0>.2s, v<gb1>.2s
    umlal2 v<odd_product1>.2d, v<ga0>.4s, v<gb1>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word0>.2d, v<even_product>.2d, #60
    ushr v<small_word1>.2d, v<even_product>.2d, #4
    sli v<small_word1>.2d, v<pair_sum_product>.2d, #26
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    and x<da_bit>, x<da_mask>, #1
    adds x<da0>, x<da0>, x<da_bit>
    adcs x<da1>, x<da1>, xzr
    adc x<da2>, x<da2>, xzr
    subs x<db0>, x<right_sum3>, x<right_sum0>
    sbcs x<db1>, x<right_sum4>, x<right_sum1>
    sbcs x<db2>, x<right_sum5>, x<right_sum2>
    csetm x<db_mask>, cc
    eor x<db0>, x<db0>, x<db_mask>
    eor x<db1>, x<db1>, x<db_mask>
    eor x<db2>, x<db2>, x<db_mask>
    and x<db_bit>, x<db_mask>, #1
    adds x<db0>, x<db0>, x<db_bit>
    adcs x<db1>, x<db1>, xzr
    adc x<db2>, x<db2>, xzr
    umull v<pair_sum_product>.2d, v<gauss_bank8>.2s, v<gauss_bank7>.2s
    umlal2 v<pair_sum_product>.2d, v<gauss_bank6>.4s, v<gauss_bank7>.4s
    umlal v<pair_sum_product>.2d, v<gauss_bank6>.2s, v<gauss_bank9>.2s
    umull v<even_product>.2d, v<ga2>.2s, v<gb0>.2s
    umull2 v<odd_product0>.2d, v<ga2>.4s, v<gb0>.4s
    umlal v<even_product>.2d, v<ga1>.2s, v<gb1>.2s
    umlal2 v<odd_product0>.2d, v<ga1>.4s, v<gb1>.4s
    umlal v<even_product>.2d, v<ga0>.2s, v<gb2>.2s
    umlal2 v<odd_product0>.2d, v<ga0>.4s, v<gb2>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word1>.2d, v<even_product>.2d, #56
    ushr v<small_word2>.2d, v<even_product>.2d, #8
    sli v<small_word2>.2d, v<pair_sum_product>.2d, #22
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    eon x<negative>, x<da_mask>, x<db_mask>

    subs x<leaf_da>, x<left_sum1>, x<left_sum0>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<right_sum1>, x<right_sum0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product0>, x<left_sum0>, x<right_sum0>
    umulh x<product1>, x<left_sum0>, x<right_sum0>
    cmp x<leaf_mask>, #1
    ext v<swapped>.16b, v<gauss_bank7>.16b, v<gauss_bank7>.16b, #8
    umull2 v<pair_sum_product>.2d, v<gauss_bank8>.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v<gauss_bank8>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gauss_bank9>.16b, v<gauss_bank9>.16b, #8
    umlal2 v<pair_sum_product>.2d, v<gauss_bank6>.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v<gauss_bank6>.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga3>.2s, v<gb0>.2s
    umull2 v<odd_product1>.2d, v<ga3>.4s, v<gb0>.4s
    umlal v<even_product>.2d, v<ga2>.2s, v<gb1>.2s
    umlal2 v<odd_product1>.2d, v<ga2>.4s, v<gb1>.4s
    umlal v<even_product>.2d, v<ga1>.2s, v<gb2>.2s
    umlal2 v<odd_product1>.2d, v<ga1>.4s, v<gb2>.4s
    umlal v<even_product>.2d, v<ga0>.2s, v<gb3>.2s
    umlal2 v<odd_product1>.2d, v<ga0>.4s, v<gb3>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word2>.2d, v<even_product>.2d, #52
    ushr v<small_word3>.2d, v<even_product>.2d, #12
    sli v<small_word3>.2d, v<pair_sum_product>.2d, #18
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<product2>, x<left_sum1>, x<right_sum1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product2>
    adcs x<leaf_cross1>, x<leaf_cross1>, xzr
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product1>, x<product1>, x<leaf_cross0>
    umulh x<product3>, x<left_sum1>, x<right_sum1>
    adcs x<product2>, x<product2>, x<leaf_cross1>
    adc x<leaf_cross2>, x<leaf_cross2>, x<product3>
    adds x<product2>, x<product2>, x<product3>
    adc x<product3>, x<leaf_cross2>, xzr
    mul x<leaf_lo>, x<left_sum0>, x<right_sum2>
    umulh x<leaf_carry>, x<left_sum0>, x<right_sum2>
    mul x<leaf_mid>, x<left_sum1>, x<right_sum2>
    umulh x<leaf_hi>, x<left_sum1>, x<right_sum2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adc x<product4>, x<leaf_hi>, xzr
    umull v<pair_sum_product>.2d, v<gauss_bank10>.2s, v<gauss_bank7>.2s
    umlal2 v<pair_sum_product>.2d, v<gauss_bank8>.4s, v<gauss_bank7>.4s
    umlal v<pair_sum_product>.2d, v<gauss_bank8>.2s, v<gauss_bank9>.2s
    umlal2 v<pair_sum_product>.2d, v<gauss_bank6>.4s, v<gauss_bank9>.4s
    umlal v<pair_sum_product>.2d, v<gauss_bank6>.2s, v<gauss_bank11>.2s
    umull v<even_product>.2d, v<ga4>.2s, v<gb0>.2s
    umull2 v<odd_product0>.2d, v<ga4>.4s, v<gb0>.4s
    umlal v<even_product>.2d, v<ga3>.2s, v<gb1>.2s
    umlal2 v<odd_product0>.2d, v<ga3>.4s, v<gb1>.4s
    umlal v<even_product>.2d, v<ga2>.2s, v<gb2>.2s
    umlal2 v<odd_product0>.2d, v<ga2>.4s, v<gb2>.4s
    umlal v<even_product>.2d, v<ga1>.2s, v<gb3>.2s
    umlal2 v<odd_product0>.2d, v<ga1>.4s, v<gb3>.4s
    umlal v<even_product>.2d, v<ga0>.2s, v<gb4>.2s
    umlal2 v<odd_product0>.2d, v<ga0>.4s, v<gb4>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word3>.2d, v<even_product>.2d, #48
    ushr v<small_word4>.2d, v<even_product>.2d, #16
    sli v<small_word4>.2d, v<pair_sum_product>.2d, #14
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    mul x<leaf_lo>, x<right_sum0>, x<left_sum2>
    umulh x<leaf_carry>, x<right_sum0>, x<left_sum2>
    mul x<leaf_mid>, x<right_sum1>, x<left_sum2>
    umulh x<leaf_hi>, x<right_sum1>, x<left_sum2>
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
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<right_sum4>, x<right_sum3>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    ext v<swapped>.16b, v<gauss_bank7>.16b, v<gauss_bank7>.16b, #8
    umull2 v<pair_sum_product>.2d, v<gauss_bank10>.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v<gauss_bank10>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gauss_bank9>.16b, v<gauss_bank9>.16b, #8
    umlal2 v<pair_sum_product>.2d, v<gauss_bank8>.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v<gauss_bank8>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gauss_bank11>.16b, v<gauss_bank11>.16b, #8
    umlal2 v<pair_sum_product>.2d, v<gauss_bank6>.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v<gauss_bank6>.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga5>.2s, v<gb0>.2s
    umull2 v<odd_product1>.2d, v<ga5>.4s, v<gb0>.4s
    umlal v<even_product>.2d, v<ga4>.2s, v<gb1>.2s
    umlal2 v<odd_product1>.2d, v<ga4>.4s, v<gb1>.4s
    umlal v<even_product>.2d, v<ga3>.2s, v<gb2>.2s
    umlal2 v<odd_product1>.2d, v<ga3>.4s, v<gb2>.4s
    umlal v<even_product>.2d, v<ga2>.2s, v<gb3>.2s
    umlal2 v<odd_product1>.2d, v<ga2>.4s, v<gb3>.4s
    umlal v<even_product>.2d, v<ga1>.2s, v<gb4>.2s
    umlal2 v<odd_product1>.2d, v<ga1>.4s, v<gb4>.4s
    umlal v<even_product>.2d, v<ga0>.2s, v<gb5>.2s
    umlal2 v<odd_product1>.2d, v<ga0>.4s, v<gb5>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word4>.2d, v<even_product>.2d, #44
    ushr v<small_word5>.2d, v<even_product>.2d, #20
    sli v<small_word5>.2d, v<pair_sum_product>.2d, #10
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product6>, x<left_sum3>, x<right_sum3>
    umulh x<product7>, x<left_sum3>, x<right_sum3>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product6>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product7>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<product8>, x<left_sum4>, x<right_sum4>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product8>
    adcs x<leaf_cross1>, x<leaf_cross1>, xzr
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product7>, x<product7>, x<leaf_cross0>
    umulh x<product9>, x<left_sum4>, x<right_sum4>
    adcs x<product8>, x<product8>, x<leaf_cross1>
    adc x<leaf_cross2>, x<leaf_cross2>, x<product9>
    adds x<product8>, x<product8>, x<product9>
    adc x<product9>, x<leaf_cross2>, xzr
    mul x<leaf_lo>, x<left_sum3>, x<right_sum5>
    umulh x<leaf_carry>, x<left_sum3>, x<right_sum5>
    mul x<leaf_mid>, x<left_sum4>, x<right_sum5>
    umulh x<leaf_hi>, x<left_sum4>, x<right_sum5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<right_sum3>, x<left_sum5>
    umull2 v<pair_sum_product>.2d, v<gauss_bank10>.4s, v<gauss_bank7>.4s
    umlal v<pair_sum_product>.2d, v<gauss_bank10>.2s, v<gauss_bank9>.2s
    umlal2 v<pair_sum_product>.2d, v<gauss_bank8>.4s, v<gauss_bank9>.4s
    umlal v<pair_sum_product>.2d, v<gauss_bank8>.2s, v<gauss_bank11>.2s
    umlal2 v<pair_sum_product>.2d, v<gauss_bank6>.4s, v<gauss_bank11>.4s
    umull v<even_product>.2d, v<ga5>.2s, v<gb1>.2s
    umull2 v<odd_product0>.2d, v<ga5>.4s, v<gb1>.4s
    umlal v<even_product>.2d, v<ga4>.2s, v<gb2>.2s
    umlal2 v<odd_product0>.2d, v<ga4>.4s, v<gb2>.4s
    umlal v<even_product>.2d, v<ga3>.2s, v<gb3>.2s
    umlal2 v<odd_product0>.2d, v<ga3>.4s, v<gb3>.4s
    umlal v<even_product>.2d, v<ga2>.2s, v<gb4>.2s
    umlal2 v<odd_product0>.2d, v<ga2>.4s, v<gb4>.4s
    umlal v<even_product>.2d, v<ga1>.2s, v<gb5>.2s
    umlal2 v<odd_product0>.2d, v<ga1>.4s, v<gb5>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word5>.2d, v<even_product>.2d, #40
    ushr v<gauss_bank6>.2d, v<even_product>.2d, #24
    sli v<gauss_bank6>.2d, v<pair_sum_product>.2d, #6
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    umulh x<leaf_carry>, x<right_sum3>, x<left_sum5>
    mul x<leaf_mid>, x<right_sum4>, x<left_sum5>
    umulh x<leaf_hi>, x<right_sum4>, x<left_sum5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, x<product10>
    smaddl x<product10>, w<left_sum5>, w<right_sum5>, x<product10>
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
    umulh x<middle1>, x<da0>, x<db0>
    ext v<swapped>.16b, v<gauss_bank9>.16b, v<gauss_bank9>.16b, #8
    umull2 v<pair_sum_product>.2d, v<gauss_bank10>.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v<gauss_bank10>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gauss_bank11>.16b, v<gauss_bank11>.16b, #8
    umlal2 v<pair_sum_product>.2d, v<gauss_bank8>.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v<gauss_bank8>.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga5>.2s, v<gb2>.2s
    umull2 v<odd_product1>.2d, v<ga5>.4s, v<gb2>.4s
    umlal v<even_product>.2d, v<ga4>.2s, v<gb3>.2s
    umlal2 v<odd_product1>.2d, v<ga4>.4s, v<gb3>.4s
    umlal v<even_product>.2d, v<ga3>.2s, v<gb4>.2s
    umlal2 v<odd_product1>.2d, v<ga3>.4s, v<gb4>.4s
    umlal v<even_product>.2d, v<ga2>.2s, v<gb5>.2s
    umlal2 v<odd_product1>.2d, v<ga2>.4s, v<gb5>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<gauss_bank6>.2d, v<even_product>.2d, #36
    ushr v<gauss_bank7>.2d, v<even_product>.2d, #28
    sli v<gauss_bank7>.2d, v<pair_sum_product>.2d, #2
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<middle0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<middle1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<middle2>, x<da1>, x<db1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<middle2>
    adcs x<leaf_cross1>, x<leaf_cross1>, xzr
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<middle1>, x<middle1>, x<leaf_cross0>
    umulh x<middle3>, x<da1>, x<db1>
    adcs x<middle2>, x<middle2>, x<leaf_cross1>
    adc x<leaf_cross2>, x<leaf_cross2>, x<middle3>
    adds x<middle2>, x<middle2>, x<middle3>
    adc x<middle3>, x<leaf_cross2>, xzr
    mul x<leaf_lo>, x<da0>, x<db2>
    umulh x<leaf_carry>, x<da0>, x<db2>
    mul x<leaf_mid>, x<da1>, x<db2>
    umulh x<leaf_hi>, x<da1>, x<db2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    umull2 v<pair_sum_product>.2d, v<gauss_bank10>.4s, v<gauss_bank9>.4s
    umlal v<pair_sum_product>.2d, v<gauss_bank10>.2s, v<gauss_bank11>.2s
    umlal2 v<pair_sum_product>.2d, v<gauss_bank8>.4s, v<gauss_bank11>.4s
    umull v<even_product>.2d, v<ga5>.2s, v<gb3>.2s
    umull2 v<odd_product0>.2d, v<ga5>.4s, v<gb3>.4s
    umlal v<even_product>.2d, v<ga4>.2s, v<gb4>.2s
    umlal2 v<odd_product0>.2d, v<ga4>.4s, v<gb4>.4s
    umlal v<even_product>.2d, v<ga3>.2s, v<gb5>.2s
    umlal2 v<odd_product0>.2d, v<ga3>.4s, v<gb5>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<gauss_bank7>.2d, v<even_product>.2d, #32
    sli v<gauss_bank7>.2d, v<pair_sum_product>.2d, #62
    ushr v<gauss_bank8>.2d, v<pair_sum_product>.2d, #2
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    adc x<middle4>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<db0>, x<da2>
    umulh x<leaf_carry>, x<db0>, x<da2>
    mul x<leaf_mid>, x<db1>, x<da2>
    umulh x<leaf_hi>, x<db1>, x<da2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    adcs x<middle4>, x<middle4>, x<leaf_hi>
    adc x<middle5>, xzr, xzr
    mul x<leaf_lo>, x<da2>, x<db2>
    umulh x<leaf_hi>, x<da2>, x<db2>
    adds x<middle4>, x<middle4>, x<leaf_lo>
    adc x<middle5>, x<middle5>, x<leaf_hi>
    // Merge the diagonals and signed difference into the middle 384-bit coefficient.
    ext v<swapped>.16b, v<gauss_bank11>.16b, v<gauss_bank11>.16b, #8
    umull2 v<pair_sum_product>.2d, v<gauss_bank10>.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v<gauss_bank10>.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga5>.2s, v<gb4>.2s
    umull2 v<odd_product1>.2d, v<ga5>.4s, v<gb4>.4s
    umlal v<even_product>.2d, v<ga4>.2s, v<gb5>.2s
    umlal2 v<odd_product1>.2d, v<ga4>.4s, v<gb5>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<gauss_bank8>.2d, v<even_product>.2d, #28
    sli v<gauss_bank8>.2d, v<pair_sum_product>.2d, #58
    ushr v<gauss_bank9>.2d, v<pair_sum_product>.2d, #6
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    eor x<middle0>, x<middle0>, x<negative>
    eor x<middle1>, x<middle1>, x<negative>
    eor x<middle2>, x<middle2>, x<negative>
    eor x<middle3>, x<middle3>, x<negative>
    eor x<middle4>, x<middle4>, x<negative>
    eor x<middle5>, x<middle5>, x<negative>
    cmp x<negative>, #1
    adcs x<middle0>, x<middle0>, x<product0>
    adcs x<middle1>, x<middle1>, x<product1>
    adcs x<middle2>, x<middle2>, x<product2>
    adcs x<middle3>, x<middle3>, x<product3>
    adcs x<middle4>, x<middle4>, x<product4>
    adc x<middle5>, x<middle5>, x<product5>
    adds x<middle0>, x<middle0>, x<product6>
    adcs x<middle1>, x<middle1>, x<product7>
    umull2 v<pair_sum_product>.2d, v<gauss_bank10>.4s, v<gauss_bank11>.4s
    umull v<even_product>.2d, v<ga5>.2s, v<gb5>.2s
    umull2 v<odd_product0>.2d, v<ga5>.4s, v<gb5>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<gauss_bank9>.2d, v<even_product>.2d, #24
    sli v<gauss_bank9>.2d, v<pair_sum_product>.2d, #54
    ushr v<gauss_bank10>.2d, v<pair_sum_product>.2d, #10
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    sli v<gauss_bank10>.2d, v<odd_product0>.2d, #20
    adcs x<middle2>, x<middle2>, x<product8>
    adcs x<middle3>, x<middle3>, x<product9>
    adcs x<middle4>, x<middle4>, x<product10>
    adc x<middle5>, x<middle5>, xzr
    adds x<product3>, x<product3>, x<middle0>
    adcs x<product4>, x<product4>, x<middle1>
    adcs x<product5>, x<product5>, x<middle2>
    adcs x<product6>, x<product6>, x<middle3>
    adcs x<product7>, x<product7>, x<middle4>
    adcs x<product8>, x<product8>, x<middle5>
    adcs x<product9>, x<product9>, xzr
    adc x<product10>, x<product10>, xzr
    mvni v<weak_mask>.4s, #224, lsl #24
    movi v<full_mask>.16b, #255
    zip1 v<tail_mask>.2d, v<weak_mask>.2d, v<full_mask>.2d
    umov x<lower_block0>, v<small_word0>.d[0]
    subs x<product0>, x<product0>, x<lower_block0>
    umov x<lower_block1>, v<small_word1>.d[0]
    sbcs x<product1>, x<product1>, x<lower_block1>
    umov x<diagonal>, v<small_word2>.d[0]
    ldr d<weak_low>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr d<weak_high>, [x1, #40] // @slothy:reads=[field_buffers]
    zip1 v<weak_pair>.2d, v<weak_low>.2d, v<weak_high>.2d
    ushr v<weak_odd>.2d, v<weak_pair>.2d, #29
    uzp1 v<ga0>.4s, v<weak_pair>.4s, v<weak_odd>.4s
    and v<ga0>.16b, v<ga0>.16b, v<weak_mask>.16b
    ldr d<weak_low>, [x1, #88] // @slothy:reads=[field_buffers]
    ldr d<weak_high>, [x1, #128] // @slothy:reads=[field_buffers]
    zip1 v<weak_pair>.2d, v<weak_low>.2d, v<weak_high>.2d
    ushr v<weak_odd>.2d, v<weak_pair>.2d, #29
    uzp1 v<weak_addend>.4s, v<weak_pair>.4s, v<weak_odd>.4s
    and v<weak_addend>.16b, v<weak_addend>.16b, v<weak_mask>.16b
    add v<ga0>.4s, v<ga0>.4s, v<weak_addend>.4s
    sbcs x<product2>, x<product2>, x<diagonal>
    umov x<diagonal>, v<small_word3>.d[0]
    sbcs x<product3>, x<product3>, x<diagonal>
    umov x<diagonal>, v<small_word4>.d[0]
    sbcs x<product4>, x<product4>, x<diagonal>
    umov x<diagonal>, v<small_word5>.d[0]
    sbcs x<product5>, x<product5>, x<diagonal>
    umov x<diagonal>, v<gauss_bank6>.d[0]
    sbcs x<product6>, x<product6>, x<diagonal>
    umov x<diagonal>, v<gauss_bank7>.d[0]
    sbcs x<product7>, x<product7>, x<diagonal>
    umov x<diagonal>, v<gauss_bank8>.d[0]
    sbcs x<product8>, x<product8>, x<diagonal>
    umov x<diagonal>, v<gauss_bank9>.d[0]
    sbcs x<product9>, x<product9>, x<diagonal>
    sbc x<product10>, x<product10>, xzr
    umov x<upper_block0>, v<small_word0>.d[1]
    subs x<product0>, x<product0>, x<upper_block0>
    umov x<upper_block1>, v<small_word1>.d[1]
    sbcs x<product1>, x<product1>, x<upper_block1>
    umov x<upper_block2>, v<small_word2>.d[1]
    sbcs x<product2>, x<product2>, x<upper_block2>
    umov x<upper_block3>, v<small_word3>.d[1]
    ldr d<weak_low>, [x1, #7] // @slothy:reads=[field_buffers]
    ldr d<weak_high>, [x1, #47] // @slothy:reads=[field_buffers]
    zip1 v<weak_pair>.2d, v<weak_low>.2d, v<weak_high>.2d
    ushr v<weak_pair>.2d, v<weak_pair>.2d, #2
    ushr v<weak_odd>.2d, v<weak_pair>.2d, #29
    uzp1 v<ga1>.4s, v<weak_pair>.4s, v<weak_odd>.4s
    and v<ga1>.16b, v<ga1>.16b, v<weak_mask>.16b
    ldr d<weak_low>, [x1, #95] // @slothy:reads=[field_buffers]
    ldr d<weak_high>, [x1, #135] // @slothy:reads=[field_buffers]
    zip1 v<weak_pair>.2d, v<weak_low>.2d, v<weak_high>.2d
    ushr v<weak_pair>.2d, v<weak_pair>.2d, #2
    ushr v<weak_odd>.2d, v<weak_pair>.2d, #29
    uzp1 v<weak_addend>.4s, v<weak_pair>.4s, v<weak_odd>.4s
    and v<weak_addend>.16b, v<weak_addend>.16b, v<weak_mask>.16b
    add v<ga1>.4s, v<ga1>.4s, v<weak_addend>.4s
    sbcs x<product3>, x<product3>, x<upper_block3>
    umov x<upper_block4>, v<small_word4>.d[1]
    sbcs x<product4>, x<product4>, x<upper_block4>
    umov x<upper_block5>, v<small_word5>.d[1]
    sbcs x<product5>, x<product5>, x<upper_block5>
    umov x<upper_block6>, v<gauss_bank6>.d[1]
    sbcs x<product6>, x<product6>, x<upper_block6>
    umov x<upper_block7>, v<gauss_bank7>.d[1]
    sbcs x<product7>, x<product7>, x<upper_block7>
    umov x<upper_block8>, v<gauss_bank8>.d[1]
    sbcs x<product8>, x<product8>, x<upper_block8>
    umov x<upper_block9>, v<gauss_bank9>.d[1]
    sbcs x<product9>, x<product9>, x<upper_block9>
    umov x<upper_block10>, v<gauss_bank10>.d[1]
    sbc x<product10>, x<product10>, x<upper_block10>
    adds x<upper_block0>, x<upper_block0>, x<product5>
    adcs x<upper_block1>, x<upper_block1>, x<product6>
    adcs x<upper_block2>, x<upper_block2>, x<product7>
    adcs x<upper_block3>, x<upper_block3>, x<product8>
    adcs x<upper_block4>, x<upper_block4>, x<product9>
    adcs x<upper_block5>, x<upper_block5>, x<product10>
    adcs x<upper_block6>, x<upper_block6>, xzr
    adcs x<upper_block7>, x<upper_block7>, xzr
    adcs x<upper_block8>, x<upper_block8>, xzr
    adcs x<upper_block9>, x<upper_block9>, xzr
    adc x<upper_block10>, x<upper_block10>, xzr
    ldr d<weak_low>, [x1, #14] // @slothy:reads=[field_buffers]
    ldr d<weak_high>, [x1, #54] // @slothy:reads=[field_buffers]
    zip1 v<weak_pair>.2d, v<weak_low>.2d, v<weak_high>.2d
    ushr v<weak_pair>.2d, v<weak_pair>.2d, #4
    ushr v<weak_odd>.2d, v<weak_pair>.2d, #29
    uzp1 v<ga2>.4s, v<weak_pair>.4s, v<weak_odd>.4s
    and v<ga2>.16b, v<ga2>.16b, v<weak_mask>.16b
    ldr d<weak_low>, [x1, #102] // @slothy:reads=[field_buffers]
    ldr d<weak_high>, [x1, #142] // @slothy:reads=[field_buffers]
    zip1 v<weak_pair>.2d, v<weak_low>.2d, v<weak_high>.2d
    ushr v<weak_pair>.2d, v<weak_pair>.2d, #4
    ushr v<weak_odd>.2d, v<weak_pair>.2d, #29
    uzp1 v<weak_addend>.4s, v<weak_pair>.4s, v<weak_odd>.4s
    and v<weak_addend>.16b, v<weak_addend>.16b, v<weak_mask>.16b
    add v<ga2>.4s, v<ga2>.4s, v<weak_addend>.4s
    umov x<lower_block2>, v<small_word2>.d[0]
    umov x<lower_block3>, v<small_word3>.d[0]
    umov x<lower_block4>, v<small_word4>.d[0]
    umov x<lower_block5>, v<small_word5>.d[0]
    adds x<lower_block5>, x<lower_block5>, x<product0>
    umov x<lower_block6>, v<gauss_bank6>.d[0]
    adcs x<lower_block6>, x<lower_block6>, x<product1>
    umov x<lower_block7>, v<gauss_bank7>.d[0]
    adcs x<lower_block7>, x<lower_block7>, x<product2>
    umov x<lower_block8>, v<gauss_bank8>.d[0]
    adcs x<lower_block8>, x<lower_block8>, x<product3>
    umov x<lower_block9>, v<gauss_bank9>.d[0]
    adcs x<lower_block9>, x<lower_block9>, x<product4>
    adc x<lower_block10>, xzr, xzr
    lsl x<fragment>, x<lower_block0>, #4
    adds x<product0>, x<lower_block0>, x<fragment>
    extr x<fragment>, x<lower_block1>, x<lower_block0>, #60
    adcs x<product1>, x<lower_block1>, x<fragment>
    extr x<fragment>, x<lower_block2>, x<lower_block1>, #60
    adcs x<product2>, x<lower_block2>, x<fragment>
    extr x<fragment>, x<lower_block3>, x<lower_block2>, #60
    adcs x<product3>, x<lower_block3>, x<fragment>
    extr x<fragment>, x<lower_block4>, x<lower_block3>, #60
    adcs x<product4>, x<lower_block4>, x<fragment>
    extr x<fragment>, x<lower_block5>, x<lower_block4>, #60
    adcs x<product5>, x<lower_block5>, x<fragment>
    extr x<fragment>, x<lower_block6>, x<lower_block5>, #60
    ldr d<weak_low>, [x1, #21] // @slothy:reads=[field_buffers]
    ldr d<weak_high>, [x1, #61] // @slothy:reads=[field_buffers]
    zip1 v<weak_pair>.2d, v<weak_low>.2d, v<weak_high>.2d
    ushr v<weak_pair>.2d, v<weak_pair>.2d, #6
    ushr v<weak_odd>.2d, v<weak_pair>.2d, #29
    uzp1 v<ga3>.4s, v<weak_pair>.4s, v<weak_odd>.4s
    and v<ga3>.16b, v<ga3>.16b, v<weak_mask>.16b
    ldr d<weak_low>, [x1, #109] // @slothy:reads=[field_buffers]
    ldr d<weak_high>, [x1, #149] // @slothy:reads=[field_buffers]
    zip1 v<weak_pair>.2d, v<weak_low>.2d, v<weak_high>.2d
    ushr v<weak_pair>.2d, v<weak_pair>.2d, #6
    ushr v<weak_odd>.2d, v<weak_pair>.2d, #29
    uzp1 v<weak_addend>.4s, v<weak_pair>.4s, v<weak_odd>.4s
    and v<weak_addend>.16b, v<weak_addend>.16b, v<weak_mask>.16b
    add v<ga3>.4s, v<ga3>.4s, v<weak_addend>.4s
    adcs x<product6>, x<lower_block6>, x<fragment>
    extr x<fragment>, x<lower_block7>, x<lower_block6>, #60
    adcs x<product7>, x<lower_block7>, x<fragment>
    extr x<fragment>, x<lower_block8>, x<lower_block7>, #60
    adcs x<product8>, x<lower_block8>, x<fragment>
    extr x<fragment>, x<lower_block9>, x<lower_block8>, #60
    adcs x<product9>, x<lower_block9>, x<fragment>
    extr x<fragment>, x<lower_block10>, x<lower_block9>, #60
    adc x<product10>, x<lower_block10>, x<fragment>
    lsl x<fragment>, x<product0>, #24
    adds x<fold0>, x<upper_block0>, x<fragment>
    extr x<fragment>, x<product1>, x<product0>, #40
    adcs x<fold1>, x<upper_block1>, x<fragment>
    extr x<fragment>, x<product2>, x<product1>, #40
    adcs x<fold2>, x<upper_block2>, x<fragment>
    extr x<fragment>, x<product3>, x<product2>, #40
    adcs x<fold3>, x<upper_block3>, x<fragment>
    extr x<fragment>, x<product4>, x<product3>, #40
    adcs x<fold4>, x<upper_block4>, x<fragment>
    extr x<fragment>, x<product5>, x<product4>, #40
    adcs x<fold5>, x<upper_block5>, x<fragment>
    extr x<fragment>, x<product6>, x<product5>, #40
    adcs x<fold6>, x<upper_block6>, x<fragment>
    extr x<fragment>, x<product7>, x<product6>, #40
    adcs x<fold7>, x<upper_block7>, x<fragment>
    extr x<fragment>, x<product8>, x<product7>, #40
    ldr d<weak_low>, [x1, #29] // @slothy:reads=[field_buffers]
    ldr d<weak_high>, [x1, #69] // @slothy:reads=[field_buffers]
    zip1 v<weak_pair>.2d, v<weak_low>.2d, v<weak_high>.2d
    ushr v<weak_odd>.2d, v<weak_pair>.2d, #29
    uzp1 v<ga4>.4s, v<weak_pair>.4s, v<weak_odd>.4s
    and v<ga4>.16b, v<ga4>.16b, v<weak_mask>.16b
    ldr d<weak_low>, [x1, #117] // @slothy:reads=[field_buffers]
    ldr d<weak_high>, [x1, #157] // @slothy:reads=[field_buffers]
    zip1 v<weak_pair>.2d, v<weak_low>.2d, v<weak_high>.2d
    ushr v<weak_odd>.2d, v<weak_pair>.2d, #29
    uzp1 v<weak_addend>.4s, v<weak_pair>.4s, v<weak_odd>.4s
    and v<weak_addend>.16b, v<weak_addend>.16b, v<weak_mask>.16b
    add v<ga4>.4s, v<ga4>.4s, v<weak_addend>.4s
    adcs x<fold8>, x<upper_block8>, x<fragment>
    extr x<fragment>, x<product9>, x<product8>, #40
    adcs x<fold9>, x<upper_block9>, x<fragment>
    extr x<fragment>, x<product10>, x<product9>, #40
    adc x<fold10>, x<upper_block10>, x<fragment>
    mov x<complement_low>, #0xffffffff00000000
    mov x<complement_top>, #0x1100000000000000
    sub x<complement_top>, x<complement_top>, #1
    mov x<complement_ones>, #-1
    subs x<fold0>, x<complement_low>, x<fold0>
    sbcs x<fold1>, x<complement_ones>, x<fold1>
    sbcs x<fold2>, x<complement_ones>, x<fold2>
    sbcs x<fold3>, x<complement_ones>, x<fold3>
    sbcs x<fold4>, x<complement_ones>, x<fold4>
    sbcs x<fold5>, x<complement_ones>, x<fold5>
    sbcs x<fold6>, x<complement_ones>, x<fold6>
    sbcs x<fold7>, x<complement_ones>, x<fold7>
    sbcs x<fold8>, x<complement_ones>, x<fold8>
    sbcs x<fold9>, x<complement_ones>, x<fold9>
    sbc x<fold10>, x<complement_top>, x<fold10>
    umov x<cached0>, v<gauss_bank0>.d[0]
    subs x<sum_word>, x<fold0>, x<cached0>
    fmov d<gauss_bank6>, x<sum_word>
    ldr d<weak_low>, [x1, #32] // @slothy:reads=[field_buffers]
    ldr d<weak_high>, [x1, #76] // @slothy:reads=[field_buffers]
    ushr v<weak_low>.2d, v<weak_low>.2d, #34
    ushr v<weak_high>.2d, v<weak_high>.2d, #2
    zip1 v<weak_pair>.2d, v<weak_low>.2d, v<weak_high>.2d
    ushr v<weak_odd>.2d, v<weak_pair>.2d, #29
    uzp1 v<ga5>.4s, v<weak_pair>.4s, v<weak_odd>.4s
    and v<ga5>.16b, v<ga5>.16b, v<tail_mask>.16b
    ldr d<weak_low>, [x1, #120] // @slothy:reads=[field_buffers]
    ldr d<weak_high>, [x1, #164] // @slothy:reads=[field_buffers]
    ushr v<weak_low>.2d, v<weak_low>.2d, #34
    ushr v<weak_high>.2d, v<weak_high>.2d, #2
    zip1 v<weak_pair>.2d, v<weak_low>.2d, v<weak_high>.2d
    ushr v<weak_odd>.2d, v<weak_pair>.2d, #29
    uzp1 v<weak_addend>.4s, v<weak_pair>.4s, v<weak_odd>.4s
    and v<weak_addend>.16b, v<weak_addend>.16b, v<tail_mask>.16b
    add v<ga5>.4s, v<ga5>.4s, v<weak_addend>.4s
    umov x<cached0>, v<gauss_bank0>.d[1]
    sbcs x<sum_word>, x<fold1>, x<cached0>
    ins v<gauss_bank6>.d[1], x<sum_word>
    umov x<cached0>, v<gauss_bank1>.d[0]
    sbcs x<sum_word>, x<fold2>, x<cached0>
    fmov d<gauss_bank7>, x<sum_word>
    umov x<cached0>, v<gauss_bank1>.d[1]
    sbcs x<sum_word>, x<fold3>, x<cached0>
    ins v<gauss_bank7>.d[1], x<sum_word>
    umov x<cached0>, v<gauss_bank2>.d[0]
    sbcs x<sum_word>, x<fold4>, x<cached0>
    fmov d<gauss_bank8>, x<sum_word>
    umov x<cached0>, v<gauss_bank2>.d[1]
    sbcs x<sum_word>, x<fold5>, x<cached0>
    ins v<gauss_bank8>.d[1], x<sum_word>
    umov x<cached0>, v<gauss_bank3>.d[0]
    sbcs x<sum_word>, x<fold6>, x<cached0>
    fmov d<gauss_bank9>, x<sum_word>
    umov x<cached0>, v<gauss_bank3>.d[1]
    sbcs x<sum_word>, x<fold7>, x<cached0>
    ins v<gauss_bank9>.d[1], x<sum_word>
    umov x<cached0>, v<gauss_bank4>.d[0]
    sbcs x<sum_word>, x<fold8>, x<cached0>
    fmov d<gauss_bank10>, x<sum_word>
    umov x<cached0>, v<gauss_bank4>.d[1]
    sbcs x<sum_word>, x<fold9>, x<cached0>
    ins v<gauss_bank10>.d[1], x<sum_word>
    umov x<cached0>, v<gauss_bank5>.d[0]
    sbc x<sum_word>, x<fold10>, x<cached0>
    dup v<gauss_bank11>.2d, x<sum_word>
    umov x<cached0>, v<gauss_bank0>.d[0]
    ldr d<weak_low>, [x2, #0] // @slothy:reads=[field_buffers]
    ldr d<weak_high>, [x2, #40] // @slothy:reads=[field_buffers]
    zip1 v<weak_pair>.2d, v<weak_low>.2d, v<weak_high>.2d
    ushr v<weak_odd>.2d, v<weak_pair>.2d, #29
    uzp1 v<gb0>.4s, v<weak_pair>.4s, v<weak_odd>.4s
    and v<gb0>.16b, v<gb0>.16b, v<weak_mask>.16b
    ldr d<weak_low>, [x2, #88] // @slothy:reads=[field_buffers]
    ldr d<weak_high>, [x2, #128] // @slothy:reads=[field_buffers]
    zip1 v<weak_pair>.2d, v<weak_low>.2d, v<weak_high>.2d
    ushr v<weak_odd>.2d, v<weak_pair>.2d, #29
    uzp1 v<weak_addend>.4s, v<weak_pair>.4s, v<weak_odd>.4s
    and v<weak_addend>.16b, v<weak_addend>.16b, v<weak_mask>.16b
    add v<gb0>.4s, v<gb0>.4s, v<weak_addend>.4s
    adds x<fold0>, x<cached0>, x<fold0>
    umov x<cached0>, v<gauss_bank0>.d[1]
    adcs x<fold1>, x<cached0>, x<fold1>
    umov x<cached0>, v<gauss_bank1>.d[0]
    adcs x<fold2>, x<cached0>, x<fold2>
    umov x<cached0>, v<gauss_bank1>.d[1]
    adcs x<fold3>, x<cached0>, x<fold3>
    umov x<cached0>, v<gauss_bank2>.d[0]
    adcs x<fold4>, x<cached0>, x<fold4>
    umov x<cached0>, v<gauss_bank2>.d[1]
    adcs x<fold5>, x<cached0>, x<fold5>
    umov x<cached0>, v<gauss_bank3>.d[0]
    adcs x<fold6>, x<cached0>, x<fold6>
    umov x<cached0>, v<gauss_bank3>.d[1]
    adcs x<fold7>, x<cached0>, x<fold7>
    umov x<cached0>, v<gauss_bank4>.d[0]
    adcs x<fold8>, x<cached0>, x<fold8>
    umov x<cached0>, v<gauss_bank4>.d[1]
    adcs x<fold9>, x<cached0>, x<fold9>
    umov x<cached0>, v<gauss_bank5>.d[0]
    adc x<fold10>, x<cached0>, x<fold10>
    ldr d<weak_low>, [x2, #7] // @slothy:reads=[field_buffers]
    ldr d<weak_high>, [x2, #47] // @slothy:reads=[field_buffers]
    zip1 v<weak_pair>.2d, v<weak_low>.2d, v<weak_high>.2d
    ushr v<weak_pair>.2d, v<weak_pair>.2d, #2
    ushr v<weak_odd>.2d, v<weak_pair>.2d, #29
    uzp1 v<gb1>.4s, v<weak_pair>.4s, v<weak_odd>.4s
    and v<gb1>.16b, v<gb1>.16b, v<weak_mask>.16b
    ldr d<weak_low>, [x2, #95] // @slothy:reads=[field_buffers]
    ldr d<weak_high>, [x2, #135] // @slothy:reads=[field_buffers]
    zip1 v<weak_pair>.2d, v<weak_low>.2d, v<weak_high>.2d
    ushr v<weak_pair>.2d, v<weak_pair>.2d, #2
    ushr v<weak_odd>.2d, v<weak_pair>.2d, #29
    uzp1 v<weak_addend>.4s, v<weak_pair>.4s, v<weak_odd>.4s
    and v<weak_addend>.16b, v<weak_addend>.16b, v<weak_mask>.16b
    add v<gb1>.4s, v<gb1>.4s, v<weak_addend>.4s
    and x<bottom>, x<fold0>, #0xffffffffff
    add x<bottom>, x<bottom>, x<bottom>, lsl #4
    lsr x<top>, x<fold0>, #40
    add x<top>, x<top>, x<top>, lsl #4
    add x<top>, x<top>, x<bottom>, lsr #40
    lsl x<injection>, x<bottom>, #24
    adds x<fold10>, x<fold10>, x<injection>
    adc x<top>, x<top>, xzr
    orr v<gauss_bank0>.16b, v<gauss_bank6>.16b, v<gauss_bank6>.16b
    orr v<gauss_bank1>.16b, v<gauss_bank7>.16b, v<gauss_bank7>.16b
    orr v<gauss_bank2>.16b, v<gauss_bank8>.16b, v<gauss_bank8>.16b
    orr v<gauss_bank3>.16b, v<gauss_bank9>.16b, v<gauss_bank9>.16b
    orr v<gauss_bank4>.16b, v<gauss_bank10>.16b, v<gauss_bank10>.16b
    orr v<gauss_bank5>.16b, v<gauss_bank11>.16b, v<gauss_bank11>.16b
    fmov d<gauss_bank6>, x<fold1>
    ins v<gauss_bank6>.d[1], x<fold2>
    fmov d<gauss_bank7>, x<fold3>
    ins v<gauss_bank7>.d[1], x<fold4>
    fmov d<gauss_bank8>, x<fold5>
    ins v<gauss_bank8>.d[1], x<fold6>
    fmov d<gauss_bank9>, x<fold7>
    ins v<gauss_bank9>.d[1], x<fold8>
    fmov d<gauss_bank10>, x<fold9>
    ins v<gauss_bank10>.d[1], x<fold10>
    dup v<gauss_bank11>.2d, x<top>
    ldp x<block_a0>, x<block_a1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x1, #88] // @slothy:reads=[field_buffers]
    adds x<native0>, x<block_a0>, x<block_b0>
    adcs x<native1>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x1, #104] // @slothy:reads=[field_buffers]
    adcs x<native2>, x<block_a0>, x<block_b0>
    adcs x<native3>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x1, #120] // @slothy:reads=[field_buffers]
    adcs x<native4>, x<block_a0>, x<block_b0>
    cset x<half_input_carry>, cs
    adds x<native5>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x1, #136] // @slothy:reads=[field_buffers]
    adcs x<native6>, x<block_a0>, x<block_b0>
    adcs x<native7>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x1, #152] // @slothy:reads=[field_buffers]
    adcs x<native8>, x<block_a0>, x<block_b0>
    adcs x<native9>, x<block_a1>, x<block_b1>
    ldr x<block_a0>, [x1, #80] // @slothy:reads=[field_buffers]
    ldr x<block_b0>, [x1, #168] // @slothy:reads=[field_buffers]
    adc x<native10>, x<block_a0>, x<block_b0>
    adds x<left_sum0>, x<native0>, x<native5>
    adcs x<left_sum1>, x<native1>, x<native6>
    adcs x<left_sum2>, x<native2>, x<native7>
    adcs x<left_sum3>, x<native3>, x<native8>
    adcs x<left_sum4>, x<native4>, x<native9>
    adc x<left_sum5>, x<half_input_carry>, x<native10>
    ldr d<weak_low>, [x2, #14] // @slothy:reads=[field_buffers]
    ldr d<weak_high>, [x2, #54] // @slothy:reads=[field_buffers]
    zip1 v<weak_pair>.2d, v<weak_low>.2d, v<weak_high>.2d
    ushr v<weak_pair>.2d, v<weak_pair>.2d, #4
    ushr v<weak_odd>.2d, v<weak_pair>.2d, #29
    uzp1 v<gb2>.4s, v<weak_pair>.4s, v<weak_odd>.4s
    and v<gb2>.16b, v<gb2>.16b, v<weak_mask>.16b
    ldr d<weak_low>, [x2, #102] // @slothy:reads=[field_buffers]
    ldr d<weak_high>, [x2, #142] // @slothy:reads=[field_buffers]
    zip1 v<weak_pair>.2d, v<weak_low>.2d, v<weak_high>.2d
    ushr v<weak_pair>.2d, v<weak_pair>.2d, #4
    ushr v<weak_odd>.2d, v<weak_pair>.2d, #29
    uzp1 v<weak_addend>.4s, v<weak_pair>.4s, v<weak_odd>.4s
    and v<weak_addend>.16b, v<weak_addend>.16b, v<weak_mask>.16b
    add v<gb2>.4s, v<gb2>.4s, v<weak_addend>.4s
    ldp x<block_a0>, x<block_a1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x2, #88] // @slothy:reads=[field_buffers]
    adds x<native0>, x<block_a0>, x<block_b0>
    adcs x<native1>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x2, #104] // @slothy:reads=[field_buffers]
    adcs x<native2>, x<block_a0>, x<block_b0>
    ldr d<weak_low>, [x2, #21] // @slothy:reads=[field_buffers]
    ldr d<weak_high>, [x2, #61] // @slothy:reads=[field_buffers]
    zip1 v<weak_pair>.2d, v<weak_low>.2d, v<weak_high>.2d
    ushr v<weak_pair>.2d, v<weak_pair>.2d, #6
    ushr v<weak_odd>.2d, v<weak_pair>.2d, #29
    uzp1 v<gb3>.4s, v<weak_pair>.4s, v<weak_odd>.4s
    and v<gb3>.16b, v<gb3>.16b, v<weak_mask>.16b
    ldr d<weak_low>, [x2, #109] // @slothy:reads=[field_buffers]
    ldr d<weak_high>, [x2, #149] // @slothy:reads=[field_buffers]
    zip1 v<weak_pair>.2d, v<weak_low>.2d, v<weak_high>.2d
    ushr v<weak_pair>.2d, v<weak_pair>.2d, #6
    ushr v<weak_odd>.2d, v<weak_pair>.2d, #29
    uzp1 v<weak_addend>.4s, v<weak_pair>.4s, v<weak_odd>.4s
    and v<weak_addend>.16b, v<weak_addend>.16b, v<weak_mask>.16b
    add v<gb3>.4s, v<gb3>.4s, v<weak_addend>.4s
    adcs x<native3>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x2, #32] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x2, #120] // @slothy:reads=[field_buffers]
    adcs x<native4>, x<block_a0>, x<block_b0>
    cset x<half_input_carry>, cs
    adds x<native5>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x2, #48] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x2, #136] // @slothy:reads=[field_buffers]
    ldr d<weak_low>, [x2, #29] // @slothy:reads=[field_buffers]
    ldr d<weak_high>, [x2, #69] // @slothy:reads=[field_buffers]
    zip1 v<weak_pair>.2d, v<weak_low>.2d, v<weak_high>.2d
    ushr v<weak_odd>.2d, v<weak_pair>.2d, #29
    uzp1 v<gb4>.4s, v<weak_pair>.4s, v<weak_odd>.4s
    and v<gb4>.16b, v<gb4>.16b, v<weak_mask>.16b
    ldr d<weak_low>, [x2, #117] // @slothy:reads=[field_buffers]
    ldr d<weak_high>, [x2, #157] // @slothy:reads=[field_buffers]
    zip1 v<weak_pair>.2d, v<weak_low>.2d, v<weak_high>.2d
    ushr v<weak_odd>.2d, v<weak_pair>.2d, #29
    uzp1 v<weak_addend>.4s, v<weak_pair>.4s, v<weak_odd>.4s
    and v<weak_addend>.16b, v<weak_addend>.16b, v<weak_mask>.16b
    add v<gb4>.4s, v<gb4>.4s, v<weak_addend>.4s
    adcs x<native6>, x<block_a0>, x<block_b0>
    adcs x<native7>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x2, #64] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x2, #152] // @slothy:reads=[field_buffers]
    adcs x<native8>, x<block_a0>, x<block_b0>
    adcs x<native9>, x<block_a1>, x<block_b1>
    ldr d<weak_low>, [x2, #32] // @slothy:reads=[field_buffers]
    ldr d<weak_high>, [x2, #76] // @slothy:reads=[field_buffers]
    ushr v<weak_low>.2d, v<weak_low>.2d, #34
    ushr v<weak_high>.2d, v<weak_high>.2d, #2
    zip1 v<weak_pair>.2d, v<weak_low>.2d, v<weak_high>.2d
    ushr v<weak_odd>.2d, v<weak_pair>.2d, #29
    uzp1 v<gb5>.4s, v<weak_pair>.4s, v<weak_odd>.4s
    and v<gb5>.16b, v<gb5>.16b, v<tail_mask>.16b
    ldr d<weak_low>, [x2, #120] // @slothy:reads=[field_buffers]
    ldr d<weak_high>, [x2, #164] // @slothy:reads=[field_buffers]
    ushr v<weak_low>.2d, v<weak_low>.2d, #34
    ushr v<weak_high>.2d, v<weak_high>.2d, #2
    zip1 v<weak_pair>.2d, v<weak_low>.2d, v<weak_high>.2d
    ushr v<weak_odd>.2d, v<weak_pair>.2d, #29
    uzp1 v<weak_addend>.4s, v<weak_pair>.4s, v<weak_odd>.4s
    and v<weak_addend>.16b, v<weak_addend>.16b, v<tail_mask>.16b
    add v<gb5>.4s, v<gb5>.4s, v<weak_addend>.4s
    ldr x<block_a0>, [x2, #80] // @slothy:reads=[field_buffers]
    ldr x<block_b0>, [x2, #168] // @slothy:reads=[field_buffers]
    adc x<native10>, x<block_a0>, x<block_b0>
    adds x<right_sum0>, x<native0>, x<native5>
    adcs x<right_sum1>, x<native1>, x<native6>
    adcs x<right_sum2>, x<native2>, x<native7>
    adcs x<right_sum3>, x<native3>, x<native8>
    adcs x<right_sum4>, x<native4>, x<native9>
    adc x<right_sum5>, x<half_input_carry>, x<native10>
    stp q<gauss_bank6>, q<gauss_bank7>, [x0, #0] // @slothy:writes=[field_buffers]
    stp q<gauss_bank8>, q<gauss_bank9>, [x0, #32] // @slothy:writes=[field_buffers]
    str q<gauss_bank10>, [x0, #64] // @slothy:writes=[field_buffers]
    umov x<last_real>, v<gauss_bank11>.d[0]
    str x<last_real>, [x0, #80] // @slothy:writes=[field_buffers]
    addp v<gauss_bank6>.2d, v<ga0>.2d, v<ga1>.2d
    addp v<gauss_bank7>.2d, v<gb0>.2d, v<gb1>.2d
    addp v<gauss_bank8>.2d, v<ga2>.2d, v<ga3>.2d
    addp v<gauss_bank9>.2d, v<gb2>.2d, v<gb3>.2d
    addp v<gauss_bank10>.2d, v<ga4>.2d, v<ga5>.2d
    addp v<gauss_bank11>.2d, v<gb4>.2d, v<gb5>.2d
    umull v<pair_sum_product>.2d, v<gauss_bank6>.2s, v<gauss_bank7>.2s
    umull v<even_product>.2d, v<ga0>.2s, v<gb0>.2s
    umull2 v<odd_product0>.2d, v<ga0>.4s, v<gb0>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #29
    orr v<small_word0>.16b, v<even_product>.16b, v<even_product>.16b
    sli v<small_word0>.2d, v<pair_sum_product>.2d, #29
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #29
    // Subtractive split at bit 192. Keep the absolute differences in registers.
    subs x<da0>, x<left_sum3>, x<left_sum0>
    sbcs x<da1>, x<left_sum4>, x<left_sum1>
    sbcs x<da2>, x<left_sum5>, x<left_sum2>
    csetm x<da_mask>, cc
    eor x<da0>, x<da0>, x<da_mask>
    eor x<da1>, x<da1>, x<da_mask>
    eor x<da2>, x<da2>, x<da_mask>
    ext v<swapped>.16b, v<gauss_bank7>.16b, v<gauss_bank7>.16b, #8
    umull2 v<pair_sum_product>.2d, v<gauss_bank6>.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v<gauss_bank6>.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga1>.2s, v<gb0>.2s
    umull2 v<odd_product1>.2d, v<ga1>.4s, v<gb0>.4s
    umlal v<even_product>.2d, v<ga0>.2s, v<gb1>.2s
    umlal2 v<odd_product1>.2d, v<ga0>.4s, v<gb1>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #29
    sli v<small_word0>.2d, v<even_product>.2d, #58
    ushr v<small_word1>.2d, v<even_product>.2d, #6
    sli v<small_word1>.2d, v<pair_sum_product>.2d, #23
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #29
    and x<da_bit>, x<da_mask>, #1
    adds x<da0>, x<da0>, x<da_bit>
    adcs x<da1>, x<da1>, xzr
    adc x<da2>, x<da2>, xzr
    subs x<db0>, x<right_sum3>, x<right_sum0>
    sbcs x<db1>, x<right_sum4>, x<right_sum1>
    sbcs x<db2>, x<right_sum5>, x<right_sum2>
    csetm x<db_mask>, cc
    eor x<db0>, x<db0>, x<db_mask>
    eor x<db1>, x<db1>, x<db_mask>
    eor x<db2>, x<db2>, x<db_mask>
    and x<db_bit>, x<db_mask>, #1
    adds x<db0>, x<db0>, x<db_bit>
    adcs x<db1>, x<db1>, xzr
    adc x<db2>, x<db2>, xzr
    umull v<pair_sum_product>.2d, v<gauss_bank8>.2s, v<gauss_bank7>.2s
    umlal2 v<pair_sum_product>.2d, v<gauss_bank6>.4s, v<gauss_bank7>.4s
    umlal v<pair_sum_product>.2d, v<gauss_bank6>.2s, v<gauss_bank9>.2s
    umull v<even_product>.2d, v<ga2>.2s, v<gb0>.2s
    umull2 v<odd_product0>.2d, v<ga2>.4s, v<gb0>.4s
    umlal v<even_product>.2d, v<ga1>.2s, v<gb1>.2s
    umlal2 v<odd_product0>.2d, v<ga1>.4s, v<gb1>.4s
    umlal v<even_product>.2d, v<ga0>.2s, v<gb2>.2s
    umlal2 v<odd_product0>.2d, v<ga0>.4s, v<gb2>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #29
    sli v<small_word1>.2d, v<even_product>.2d, #52
    ushr v<small_word2>.2d, v<even_product>.2d, #12
    sli v<small_word2>.2d, v<pair_sum_product>.2d, #17
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #29
    eon x<negative>, x<da_mask>, x<db_mask>
    subs x<leaf_da>, x<left_sum1>, x<left_sum0>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<right_sum1>, x<right_sum0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product0>, x<left_sum0>, x<right_sum0>
    umulh x<product1>, x<left_sum0>, x<right_sum0>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product0>
    ext v<swapped>.16b, v<gauss_bank7>.16b, v<gauss_bank7>.16b, #8
    umull2 v<pair_sum_product>.2d, v<gauss_bank8>.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v<gauss_bank8>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gauss_bank9>.16b, v<gauss_bank9>.16b, #8
    umlal2 v<pair_sum_product>.2d, v<gauss_bank6>.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v<gauss_bank6>.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga3>.2s, v<gb0>.2s
    umull2 v<odd_product1>.2d, v<ga3>.4s, v<gb0>.4s
    umlal v<even_product>.2d, v<ga2>.2s, v<gb1>.2s
    umlal2 v<odd_product1>.2d, v<ga2>.4s, v<gb1>.4s
    umlal v<even_product>.2d, v<ga1>.2s, v<gb2>.2s
    umlal2 v<odd_product1>.2d, v<ga1>.4s, v<gb2>.4s
    umlal v<even_product>.2d, v<ga0>.2s, v<gb3>.2s
    umlal2 v<odd_product1>.2d, v<ga0>.4s, v<gb3>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #29
    sli v<small_word2>.2d, v<even_product>.2d, #46
    ushr v<small_word3>.2d, v<even_product>.2d, #18
    sli v<small_word3>.2d, v<pair_sum_product>.2d, #11
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #29
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<product2>, x<left_sum1>, x<right_sum1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product2>
    adcs x<leaf_cross1>, x<leaf_cross1>, xzr
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product1>, x<product1>, x<leaf_cross0>
    umulh x<product3>, x<left_sum1>, x<right_sum1>
    adcs x<product2>, x<product2>, x<leaf_cross1>
    adc x<leaf_cross2>, x<leaf_cross2>, x<product3>
    adds x<product2>, x<product2>, x<product3>
    adc x<product3>, x<leaf_cross2>, xzr
    mul x<leaf_lo>, x<left_sum0>, x<right_sum2>
    umulh x<leaf_carry>, x<left_sum0>, x<right_sum2>
    mul x<leaf_mid>, x<left_sum1>, x<right_sum2>
    umulh x<leaf_hi>, x<left_sum1>, x<right_sum2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adc x<product4>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<right_sum0>, x<left_sum2>
    umull v<pair_sum_product>.2d, v<gauss_bank10>.2s, v<gauss_bank7>.2s
    umlal2 v<pair_sum_product>.2d, v<gauss_bank8>.4s, v<gauss_bank7>.4s
    umlal v<pair_sum_product>.2d, v<gauss_bank8>.2s, v<gauss_bank9>.2s
    umlal2 v<pair_sum_product>.2d, v<gauss_bank6>.4s, v<gauss_bank9>.4s
    umlal v<pair_sum_product>.2d, v<gauss_bank6>.2s, v<gauss_bank11>.2s
    umull v<even_product>.2d, v<ga4>.2s, v<gb0>.2s
    umull2 v<odd_product0>.2d, v<ga4>.4s, v<gb0>.4s
    umlal v<even_product>.2d, v<ga3>.2s, v<gb1>.2s
    umlal2 v<odd_product0>.2d, v<ga3>.4s, v<gb1>.4s
    umlal v<even_product>.2d, v<ga2>.2s, v<gb2>.2s
    umlal2 v<odd_product0>.2d, v<ga2>.4s, v<gb2>.4s
    umlal v<even_product>.2d, v<ga1>.2s, v<gb3>.2s
    umlal2 v<odd_product0>.2d, v<ga1>.4s, v<gb3>.4s
    umlal v<even_product>.2d, v<ga0>.2s, v<gb4>.2s
    umlal2 v<odd_product0>.2d, v<ga0>.4s, v<gb4>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #29
    sli v<small_word3>.2d, v<even_product>.2d, #40
    ushr v<small_word4>.2d, v<even_product>.2d, #24
    sli v<small_word4>.2d, v<pair_sum_product>.2d, #5
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #29
    umulh x<leaf_carry>, x<right_sum0>, x<left_sum2>
    mul x<leaf_mid>, x<right_sum1>, x<left_sum2>
    umulh x<leaf_hi>, x<right_sum1>, x<left_sum2>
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
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<right_sum4>, x<right_sum3>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    ext v<swapped>.16b, v<gauss_bank7>.16b, v<gauss_bank7>.16b, #8
    umull2 v<pair_sum_product>.2d, v<gauss_bank10>.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v<gauss_bank10>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gauss_bank9>.16b, v<gauss_bank9>.16b, #8
    umlal2 v<pair_sum_product>.2d, v<gauss_bank8>.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v<gauss_bank8>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gauss_bank11>.16b, v<gauss_bank11>.16b, #8
    umlal2 v<pair_sum_product>.2d, v<gauss_bank6>.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v<gauss_bank6>.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga5>.2s, v<gb0>.2s
    umull2 v<odd_product1>.2d, v<ga5>.4s, v<gb0>.4s
    umlal v<even_product>.2d, v<ga4>.2s, v<gb1>.2s
    umlal2 v<odd_product1>.2d, v<ga4>.4s, v<gb1>.4s
    umlal v<even_product>.2d, v<ga3>.2s, v<gb2>.2s
    umlal2 v<odd_product1>.2d, v<ga3>.4s, v<gb2>.4s
    umlal v<even_product>.2d, v<ga2>.2s, v<gb3>.2s
    umlal2 v<odd_product1>.2d, v<ga2>.4s, v<gb3>.4s
    umlal v<even_product>.2d, v<ga1>.2s, v<gb4>.2s
    umlal2 v<odd_product1>.2d, v<ga1>.4s, v<gb4>.4s
    umlal v<even_product>.2d, v<ga0>.2s, v<gb5>.2s
    umlal2 v<odd_product1>.2d, v<ga0>.4s, v<gb5>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #29
    sli v<small_word4>.2d, v<even_product>.2d, #34
    sli v<small_word4>.2d, v<pair_sum_product>.2d, #63
    ushr v<small_word5>.2d, v<pair_sum_product>.2d, #1
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #29
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product6>, x<left_sum3>, x<right_sum3>
    umulh x<product7>, x<left_sum3>, x<right_sum3>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product6>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product7>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<product8>, x<left_sum4>, x<right_sum4>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product8>
    adcs x<leaf_cross1>, x<leaf_cross1>, xzr
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product7>, x<product7>, x<leaf_cross0>
    umulh x<product9>, x<left_sum4>, x<right_sum4>
    adcs x<product8>, x<product8>, x<leaf_cross1>
    adc x<leaf_cross2>, x<leaf_cross2>, x<product9>
    adds x<product8>, x<product8>, x<product9>
    adc x<product9>, x<leaf_cross2>, xzr
    mul x<leaf_lo>, x<left_sum3>, x<right_sum5>
    umulh x<leaf_carry>, x<left_sum3>, x<right_sum5>
    mul x<leaf_mid>, x<left_sum4>, x<right_sum5>
    umulh x<leaf_hi>, x<left_sum4>, x<right_sum5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<right_sum3>, x<left_sum5>
    umull2 v<pair_sum_product>.2d, v<gauss_bank10>.4s, v<gauss_bank7>.4s
    umlal v<pair_sum_product>.2d, v<gauss_bank10>.2s, v<gauss_bank9>.2s
    umlal2 v<pair_sum_product>.2d, v<gauss_bank8>.4s, v<gauss_bank9>.4s
    umlal v<pair_sum_product>.2d, v<gauss_bank8>.2s, v<gauss_bank11>.2s
    umlal2 v<pair_sum_product>.2d, v<gauss_bank6>.4s, v<gauss_bank11>.4s
    umull v<even_product>.2d, v<ga5>.2s, v<gb1>.2s
    umull2 v<odd_product0>.2d, v<ga5>.4s, v<gb1>.4s
    umlal v<even_product>.2d, v<ga4>.2s, v<gb2>.2s
    umlal2 v<odd_product0>.2d, v<ga4>.4s, v<gb2>.4s
    umlal v<even_product>.2d, v<ga3>.2s, v<gb3>.2s
    umlal2 v<odd_product0>.2d, v<ga3>.4s, v<gb3>.4s
    umlal v<even_product>.2d, v<ga2>.2s, v<gb4>.2s
    umlal2 v<odd_product0>.2d, v<ga2>.4s, v<gb4>.4s
    umlal v<even_product>.2d, v<ga1>.2s, v<gb5>.2s
    umlal2 v<odd_product0>.2d, v<ga1>.4s, v<gb5>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #29
    sli v<small_word5>.2d, v<even_product>.2d, #28
    sli v<small_word5>.2d, v<pair_sum_product>.2d, #57
    ushr v<gauss_bank6>.2d, v<pair_sum_product>.2d, #7
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #29
    umulh x<leaf_carry>, x<right_sum3>, x<left_sum5>
    mul x<leaf_mid>, x<right_sum4>, x<left_sum5>
    umulh x<leaf_hi>, x<right_sum4>, x<left_sum5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, x<product10>
    smaddl x<product10>, w<left_sum5>, w<right_sum5>, x<product10>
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
    umulh x<middle1>, x<da0>, x<db0>
    ext v<swapped>.16b, v<gauss_bank9>.16b, v<gauss_bank9>.16b, #8
    umull2 v<pair_sum_product>.2d, v<gauss_bank10>.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v<gauss_bank10>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gauss_bank11>.16b, v<gauss_bank11>.16b, #8
    umlal2 v<pair_sum_product>.2d, v<gauss_bank8>.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v<gauss_bank8>.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga5>.2s, v<gb2>.2s
    umull2 v<odd_product1>.2d, v<ga5>.4s, v<gb2>.4s
    umlal v<even_product>.2d, v<ga4>.2s, v<gb3>.2s
    umlal2 v<odd_product1>.2d, v<ga4>.4s, v<gb3>.4s
    umlal v<even_product>.2d, v<ga3>.2s, v<gb4>.2s
    umlal2 v<odd_product1>.2d, v<ga3>.4s, v<gb4>.4s
    umlal v<even_product>.2d, v<ga2>.2s, v<gb5>.2s
    umlal2 v<odd_product1>.2d, v<ga2>.4s, v<gb5>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #29
    sli v<gauss_bank6>.2d, v<even_product>.2d, #22
    sli v<gauss_bank6>.2d, v<pair_sum_product>.2d, #51
    ushr v<gauss_bank7>.2d, v<pair_sum_product>.2d, #13
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #29
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<middle0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<middle1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<middle2>, x<da1>, x<db1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<middle2>
    adcs x<leaf_cross1>, x<leaf_cross1>, xzr
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<middle1>, x<middle1>, x<leaf_cross0>
    umulh x<middle3>, x<da1>, x<db1>
    adcs x<middle2>, x<middle2>, x<leaf_cross1>
    adc x<leaf_cross2>, x<leaf_cross2>, x<middle3>
    adds x<middle2>, x<middle2>, x<middle3>
    adc x<middle3>, x<leaf_cross2>, xzr
    mul x<leaf_lo>, x<da0>, x<db2>
    umulh x<leaf_carry>, x<da0>, x<db2>
    mul x<leaf_mid>, x<da1>, x<db2>
    umulh x<leaf_hi>, x<da1>, x<db2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    umull2 v<pair_sum_product>.2d, v<gauss_bank10>.4s, v<gauss_bank9>.4s
    umlal v<pair_sum_product>.2d, v<gauss_bank10>.2s, v<gauss_bank11>.2s
    umlal2 v<pair_sum_product>.2d, v<gauss_bank8>.4s, v<gauss_bank11>.4s
    umull v<even_product>.2d, v<ga5>.2s, v<gb3>.2s
    umull2 v<odd_product0>.2d, v<ga5>.4s, v<gb3>.4s
    umlal v<even_product>.2d, v<ga4>.2s, v<gb4>.2s
    umlal2 v<odd_product0>.2d, v<ga4>.4s, v<gb4>.4s
    umlal v<even_product>.2d, v<ga3>.2s, v<gb5>.2s
    umlal2 v<odd_product0>.2d, v<ga3>.4s, v<gb5>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #29
    sli v<gauss_bank7>.2d, v<even_product>.2d, #16
    sli v<gauss_bank7>.2d, v<pair_sum_product>.2d, #45
    ushr v<gauss_bank8>.2d, v<pair_sum_product>.2d, #19
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #29
    adc x<middle4>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<db0>, x<da2>
    umulh x<leaf_carry>, x<db0>, x<da2>
    mul x<leaf_mid>, x<db1>, x<da2>
    umulh x<leaf_hi>, x<db1>, x<da2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    adcs x<middle4>, x<middle4>, x<leaf_hi>
    adc x<middle5>, xzr, xzr
    mul x<leaf_lo>, x<da2>, x<db2>
    umulh x<leaf_hi>, x<da2>, x<db2>
    adds x<middle4>, x<middle4>, x<leaf_lo>
    adc x<middle5>, x<middle5>, x<leaf_hi>
    // Merge the diagonals and signed difference into the middle 384-bit coefficient.
    ext v<swapped>.16b, v<gauss_bank11>.16b, v<gauss_bank11>.16b, #8
    umull2 v<pair_sum_product>.2d, v<gauss_bank10>.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v<gauss_bank10>.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga5>.2s, v<gb4>.2s
    umull2 v<odd_product1>.2d, v<ga5>.4s, v<gb4>.4s
    umlal v<even_product>.2d, v<ga4>.2s, v<gb5>.2s
    umlal2 v<odd_product1>.2d, v<ga4>.4s, v<gb5>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #29
    sli v<gauss_bank8>.2d, v<even_product>.2d, #10
    sli v<gauss_bank8>.2d, v<pair_sum_product>.2d, #39
    ushr v<gauss_bank9>.2d, v<pair_sum_product>.2d, #25
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #29
    eor x<middle0>, x<middle0>, x<negative>
    eor x<middle1>, x<middle1>, x<negative>
    eor x<middle2>, x<middle2>, x<negative>
    eor x<middle3>, x<middle3>, x<negative>
    eor x<middle4>, x<middle4>, x<negative>
    eor x<middle5>, x<middle5>, x<negative>
    cmp x<negative>, #1
    adcs x<middle0>, x<middle0>, x<product0>
    adcs x<middle1>, x<middle1>, x<product1>
    adcs x<middle2>, x<middle2>, x<product2>
    adcs x<middle3>, x<middle3>, x<product3>
    adcs x<middle4>, x<middle4>, x<product4>
    adc x<middle5>, x<middle5>, x<product5>
    adds x<middle0>, x<middle0>, x<product6>
    adcs x<middle1>, x<middle1>, x<product7>
    umull2 v<pair_sum_product>.2d, v<gauss_bank10>.4s, v<gauss_bank11>.4s
    umull v<even_product>.2d, v<ga5>.2s, v<gb5>.2s
    umull2 v<odd_product0>.2d, v<ga5>.4s, v<gb5>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #29
    sli v<gauss_bank9>.2d, v<even_product>.2d, #4
    sli v<gauss_bank9>.2d, v<pair_sum_product>.2d, #33
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #29
    sli v<gauss_bank9>.2d, v<odd_product0>.2d, #62
    ushr v<gauss_bank10>.2d, v<odd_product0>.2d, #2
    adcs x<middle2>, x<middle2>, x<product8>
    adcs x<middle3>, x<middle3>, x<product9>
    adcs x<middle4>, x<middle4>, x<product10>
    adc x<middle5>, x<middle5>, xzr
    adds x<product3>, x<product3>, x<middle0>
    adcs x<product4>, x<product4>, x<middle1>
    adcs x<product5>, x<product5>, x<middle2>
    adcs x<product6>, x<product6>, x<middle3>
    adcs x<product7>, x<product7>, x<middle4>
    adcs x<product8>, x<product8>, x<middle5>
    adcs x<product9>, x<product9>, xzr
    adc x<product10>, x<product10>, xzr
    umov x<lower_block0>, v<small_word0>.d[0]
    subs x<product0>, x<product0>, x<lower_block0>
    umov x<lower_block1>, v<small_word1>.d[0]
    sbcs x<product1>, x<product1>, x<lower_block1>
    umov x1, v<small_word2>.d[0]
    sbcs x<product2>, x<product2>, x1
    umov x2, v<small_word3>.d[0]
    sbcs x<product3>, x<product3>, x2
    umov x<diagonal>, v<small_word4>.d[0]
    sbcs x<product4>, x<product4>, x<diagonal>
    umov x<diagonal>, v<small_word5>.d[0]
    sbcs x<product5>, x<product5>, x<diagonal>
    umov x<diagonal>, v<gauss_bank6>.d[0]
    sbcs x<product6>, x<product6>, x<diagonal>
    umov x<diagonal>, v<gauss_bank7>.d[0]
    sbcs x<product7>, x<product7>, x<diagonal>
    umov x<diagonal>, v<gauss_bank8>.d[0]
    sbcs x<product8>, x<product8>, x<diagonal>
    umov x<diagonal>, v<gauss_bank9>.d[0]
    sbcs x<product9>, x<product9>, x<diagonal>
    umov x<lower_block10>, v<gauss_bank10>.d[0]
    sbc x<product10>, x<product10>, x<lower_block10>
    umov x<upper_block0>, v<small_word0>.d[1]
    subs x<product0>, x<product0>, x<upper_block0>
    umov x<upper_block1>, v<small_word1>.d[1]
    sbcs x<product1>, x<product1>, x<upper_block1>
    umov x<upper_block2>, v<small_word2>.d[1]
    sbcs x<product2>, x<product2>, x<upper_block2>
    umov x<upper_block3>, v<small_word3>.d[1]
    sbcs x<product3>, x<product3>, x<upper_block3>
    umov x<upper_block4>, v<small_word4>.d[1]
    sbcs x<product4>, x<product4>, x<upper_block4>
    umov x<upper_block5>, v<small_word5>.d[1]
    sbcs x<product5>, x<product5>, x<upper_block5>
    umov x<upper_block6>, v<gauss_bank6>.d[1]
    sbcs x<product6>, x<product6>, x<upper_block6>
    umov x<upper_block7>, v<gauss_bank7>.d[1]
    sbcs x<product7>, x<product7>, x<upper_block7>
    umov x<upper_block8>, v<gauss_bank8>.d[1]
    sbcs x<product8>, x<product8>, x<upper_block8>
    umov x<upper_block9>, v<gauss_bank9>.d[1]
    sbcs x<product9>, x<product9>, x<upper_block9>
    umov x<upper_block10>, v<gauss_bank10>.d[1]
    sbc x<product10>, x<product10>, x<upper_block10>
    adds x<upper_block0>, x<upper_block0>, x<product5>
    adcs x<upper_block1>, x<upper_block1>, x<product6>
    adcs x<upper_block2>, x<upper_block2>, x<product7>
    adcs x<upper_block3>, x<upper_block3>, x<product8>
    adcs x<upper_block4>, x<upper_block4>, x<product9>
    adcs x<upper_block5>, x<upper_block5>, x<product10>
    adcs x<upper_block6>, x<upper_block6>, xzr
    adcs x<upper_block7>, x<upper_block7>, xzr
    adcs x<upper_block8>, x<upper_block8>, xzr
    adcs x<upper_block9>, x<upper_block9>, xzr
    adc x<upper_block10>, x<upper_block10>, xzr
    umov x<lower_block4>, v<small_word4>.d[0]
    umov x<lower_block5>, v<small_word5>.d[0]
    adds x<lower_block5>, x<lower_block5>, x<product0>
    umov x<lower_block6>, v<gauss_bank6>.d[0]
    adcs x<lower_block6>, x<lower_block6>, x<product1>
    umov x<lower_block7>, v<gauss_bank7>.d[0]
    adcs x<lower_block7>, x<lower_block7>, x<product2>
    umov x<lower_block8>, v<gauss_bank8>.d[0]
    adcs x<lower_block8>, x<lower_block8>, x<product3>
    umov x<lower_block9>, v<gauss_bank9>.d[0]
    adcs x<lower_block9>, x<lower_block9>, x<product4>
    adc x<lower_block10>, x<lower_block10>, xzr
    lsl x<fragment>, x<lower_block0>, #4
    adds x<product0>, x<lower_block0>, x<fragment>
    extr x<fragment>, x<lower_block1>, x<lower_block0>, #60
    adcs x<product1>, x<lower_block1>, x<fragment>
    extr x<fragment>, x1, x<lower_block1>, #60
    adcs x<product2>, x1, x<fragment>
    extr x<fragment>, x2, x1, #60
    adcs x<product3>, x2, x<fragment>
    extr x<fragment>, x<lower_block4>, x2, #60
    adcs x<product4>, x<lower_block4>, x<fragment>
    extr x<fragment>, x<lower_block5>, x<lower_block4>, #60
    adcs x<product5>, x<lower_block5>, x<fragment>
    extr x<fragment>, x<lower_block6>, x<lower_block5>, #60
    adcs x<product6>, x<lower_block6>, x<fragment>
    extr x<fragment>, x<lower_block7>, x<lower_block6>, #60
    adcs x<product7>, x<lower_block7>, x<fragment>
    extr x<fragment>, x<lower_block8>, x<lower_block7>, #60
    adcs x<product8>, x<lower_block8>, x<fragment>
    extr x<fragment>, x<lower_block9>, x<lower_block8>, #60
    adcs x<product9>, x<lower_block9>, x<fragment>
    extr x<fragment>, x<lower_block10>, x<lower_block9>, #60
    adc x<product10>, x<lower_block10>, x<fragment>
    lsl x<fragment>, x<product0>, #24
    adds x<fold0>, x<upper_block0>, x<fragment>
    extr x<fragment>, x<product1>, x<product0>, #40
    adcs x<fold1>, x<upper_block1>, x<fragment>
    extr x<fragment>, x<product2>, x<product1>, #40
    adcs x<fold2>, x<upper_block2>, x<fragment>
    extr x<fragment>, x<product3>, x<product2>, #40
    adcs x<fold3>, x<upper_block3>, x<fragment>
    extr x<fragment>, x<product4>, x<product3>, #40
    adcs x<fold4>, x<upper_block4>, x<fragment>
    extr x<fragment>, x<product5>, x<product4>, #40
    adcs x<fold5>, x<upper_block5>, x<fragment>
    extr x<fragment>, x<product6>, x<product5>, #40
    adcs x<fold6>, x<upper_block6>, x<fragment>
    extr x<fragment>, x<product7>, x<product6>, #40
    adcs x<fold7>, x<upper_block7>, x<fragment>
    extr x<fragment>, x<product8>, x<product7>, #40
    adcs x<fold8>, x<upper_block8>, x<fragment>
    extr x<fragment>, x<product9>, x<product8>, #40
    adcs x<fold9>, x<upper_block9>, x<fragment>
    extr x<fragment>, x<product10>, x<product9>, #40
    adc x<fold10>, x<upper_block10>, x<fragment>
    umov x<cached0>, v<gauss_bank0>.d[0]
    adds x<fold0>, x<cached0>, x<fold0>
    umov x<cached0>, v<gauss_bank0>.d[1]
    adcs x<fold1>, x<cached0>, x<fold1>
    umov x<cached0>, v<gauss_bank1>.d[0]
    adcs x<fold2>, x<cached0>, x<fold2>
    umov x<cached0>, v<gauss_bank1>.d[1]
    adcs x<fold3>, x<cached0>, x<fold3>
    umov x<cached0>, v<gauss_bank2>.d[0]
    adcs x<fold4>, x<cached0>, x<fold4>
    umov x<cached0>, v<gauss_bank2>.d[1]
    adcs x<fold5>, x<cached0>, x<fold5>
    umov x<cached0>, v<gauss_bank3>.d[0]
    adcs x<fold6>, x<cached0>, x<fold6>
    umov x<cached0>, v<gauss_bank3>.d[1]
    adcs x<fold7>, x<cached0>, x<fold7>
    umov x<cached0>, v<gauss_bank4>.d[0]
    adcs x<fold8>, x<cached0>, x<fold8>
    umov x<cached0>, v<gauss_bank4>.d[1]
    adcs x<fold9>, x<cached0>, x<fold9>
    umov x<cached0>, v<gauss_bank5>.d[0]
    adc x<fold10>, x<cached0>, x<fold10>
    and x<bottom>, x<fold0>, #0xffffffffff
    add x<bottom>, x<bottom>, x<bottom>, lsl #4
    lsr x<top>, x<fold0>, #40
    add x<top>, x<top>, x<top>, lsl #4
    add x<top>, x<top>, x<bottom>, lsr #40
    lsl x<injection>, x<bottom>, #24
    adds x<fold10>, x<fold10>, x<injection>
    adc x<top>, x<top>, xzr

    stp x<fold1>, x<fold2>, [x0, #88] // @slothy:writes=[field_buffers]
    stp x<fold3>, x<fold4>, [x0, #104] // @slothy:writes=[field_buffers]
    stp x<fold5>, x<fold6>, [x0, #120] // @slothy:writes=[field_buffers]
    stp x<fold7>, x<fold8>, [x0, #136] // @slothy:writes=[field_buffers]
    stp x<fold9>, x<fold10>, [x0, #152] // @slothy:writes=[field_buffers]
    str x<top>, [x0, #168] // @slothy:writes=[field_buffers]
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
.size fe17t2p664m1_xp2a1_montmul_ulazy2p_ulazy2p, .-fe17t2p664m1_xp2a1_montmul_ulazy2p_ulazy2p
.section .note.GNU-stack,"",%progbits
