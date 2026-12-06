// @id: gf_fp2_4x_3t2p324m1_xp2a1_montmul_ulazy2p_ucano__10
// @tags: fp2, montgomery, neon, lazy-input, canonical-output, fmov-pack, nested-link, batch4
// @parent: gf_fp2_4x_3t2p324m1_xp2a1_montmul_ulazy2p_ucano__7
// @note: Hold the third native correction in the saved link register while the straight batch passes both next left coefficients.

// x0 = out, x1 = a, x2 = b. Each buffer holds four consecutive Fp2 elements. Each coefficient uses six 64-bit words. Inputs are below 2p, outputs are canonical, and R = 2^384.
.text
.p2align 6
.global fe3t2p324m1_xp2a1_montmul4_ulazy2p_ucano
.type fe3t2p324m1_xp2a1_montmul4_ulazy2p_ucano, %function
fe3t2p324m1_xp2a1_montmul4_ulazy2p_ucano:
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
    adrp x3, .Lmont_controls28
    add x3, x3, :lo12:.Lmont_controls28
    ldp q28, q29, [x3]
    ldp q30, q31, [x3, #32]
slothy_zone0_begin:
    ldr q<block0>, [x1, #0] // @slothy:reads=[batch_word0,batch_word1]
    ldr q<block1>, [x1, #14] // @slothy:reads=[batch_word1,batch_word2,batch_word3]
    ldr q<block2>, [x1, #28] // @slothy:reads=[batch_word3,batch_word4,batch_word5]
    tbl v<digit>.16b, {v<block0>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v20.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block1>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v21.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block2>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v22.16b, v<digit>.16b, v30.16b
    ldr q<block0>, [x1, #48] // @slothy:reads=[batch_word6,batch_word7]
    ldr q<block1>, [x1, #62] // @slothy:reads=[batch_word7,batch_word8,batch_word9]
    ldr q<block2>, [x1, #76] // @slothy:reads=[batch_word9,batch_word10,batch_word11]
    tbl v<digit>.16b, {v<block0>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v23.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block1>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v24.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block2>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v25.16b, v<digit>.16b, v30.16b
    ldr q<block0>, [x2, #0] // @slothy:reads=[batch_word0,batch_word1]
    ldr q<block1>, [x2, #14] // @slothy:reads=[batch_word1,batch_word2,batch_word3]
    ldr q<block2>, [x2, #28] // @slothy:reads=[batch_word3,batch_word4,batch_word5]
    tbl v<digit>.16b, {v<block0>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<b0>.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block1>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<b1>.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block2>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<b2>.16b, v<digit>.16b, v30.16b
    ldr q<block0>, [x2, #48] // @slothy:reads=[batch_word6,batch_word7]
    ldr q<block1>, [x2, #62] // @slothy:reads=[batch_word7,batch_word8,batch_word9]
    ldr q<block2>, [x2, #76] // @slothy:reads=[batch_word9,batch_word10,batch_word11]
    tbl v<digit>.16b, {v<block0>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<v0>.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block1>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<v1>.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block2>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<v2>.16b, v<digit>.16b, v30.16b
    shl v<scratch30>.4s, v30.4s, #2
    sub v<neg_u>.4s, v<scratch30>.4s, v23.4s
    add v<sum>.4s, v<b0>.4s, v<v0>.4s
    sub v<diff>.4s, v<scratch30>.4s, v<b0>.4s
    add v<diff>.4s, v<diff>.4s, v<v0>.4s
    zip1 v<bank26>.4s, v<neg_u>.4s, v20.4s
    zip1 v<bank27>.4s, v<sum>.4s, v<diff>.4s
    ext v<bank14>.16b, v<bank27>.16b, v<bank27>.16b, #8
    zip2 v<ga1>.4s, v<neg_u>.4s, v20.4s
    zip2 v<scratch28>.4s, v<sum>.4s, v<diff>.4s
    ext v<bank15>.16b, v<scratch28>.16b, v<scratch28>.16b, #8
    sub v<neg_u>.4s, v<scratch30>.4s, v24.4s
    add v<sum>.4s, v<b1>.4s, v<v1>.4s
    sub v<diff>.4s, v<scratch30>.4s, v<b1>.4s
    add v<diff>.4s, v<diff>.4s, v<v1>.4s
    zip1 v<ga2>.4s, v<neg_u>.4s, v21.4s
    zip1 v<scratch29>.4s, v<sum>.4s, v<diff>.4s
    ext v<bank16>.16b, v<scratch29>.16b, v<scratch29>.16b, #8
    zip2 v<ga3>.4s, v<neg_u>.4s, v21.4s
    zip2 v<scratch30>.4s, v<sum>.4s, v<diff>.4s
    ext v<bank17>.16b, v<scratch30>.16b, v<scratch30>.16b, #8
    sub v<neg_u>.4s, v31.4s, v25.4s
    add v<sum>.4s, v<b2>.4s, v<v2>.4s
    sub v<diff>.4s, v31.4s, v<b2>.4s
    add v<diff>.4s, v<diff>.4s, v<v2>.4s
    zip1 v<ga4>.4s, v<neg_u>.4s, v22.4s
    zip1 v<gb4>.4s, v<sum>.4s, v<diff>.4s
    ext v<bank18>.16b, v<gb4>.16b, v<gb4>.16b, #8
    zip2 v<ga5>.4s, v<neg_u>.4s, v22.4s
    zip2 v<gb5>.4s, v<sum>.4s, v<diff>.4s
    ext v<bank19>.16b, v<gb5>.16b, v<gb5>.16b, #8
    ldp x<scalar_real0>, x<scalar_real1>, [x1, #0] // @slothy:reads=[batch_word0,batch_word1]
    ldp x<scalar_real2>, x<scalar_real3>, [x1, #16] // @slothy:reads=[batch_word2,batch_word3]
    ldp x<scalar_real4>, x<scalar_real5>, [x1, #32] // @slothy:reads=[batch_word4,batch_word5]
    ldp x<scalar_imag0>, x<scalar_imag1>, [x1, #48] // @slothy:reads=[batch_word6,batch_word7]
    ldp x<scalar_imag2>, x<scalar_imag3>, [x1, #64] // @slothy:reads=[batch_word8,batch_word9]
    ldp x<scalar_imag4>, x<scalar_imag5>, [x1, #80] // @slothy:reads=[batch_word10,batch_word11]
    adds x<ai0>, x<scalar_real0>, x<scalar_imag0>
    adcs x<ai1>, x<scalar_real1>, x<scalar_imag1>
    adcs x<ai2>, x<scalar_real2>, x<scalar_imag2>
    adcs x<ai3>, x<scalar_real3>, x<scalar_imag3>
    adcs x<ai4>, x<scalar_real4>, x<scalar_imag4>
    adc x<ai5>, x<scalar_real5>, x<scalar_imag5>
    ldp x<bd0>, x<bd1>, [x2, #0] // @slothy:reads=[batch_word0,batch_word1]
    ldp x<bd2>, x<bd3>, [x2, #16] // @slothy:reads=[batch_word2,batch_word3]
    ldp x<bd4>, x<bd5>, [x2, #32] // @slothy:reads=[batch_word4,batch_word5]
    umull v<scratch31>.2d, v<bank26>.2s, v<bank27>.2s
    orr v20.16b, v<scratch31>.16b, v<scratch31>.16b
    adds x<da0>, x<ai0>, x<ai3>
    umull2 v<acc1>.2d, v<bank26>.4s, v<bank14>.4s
    umlal v<acc1>.2d, v<bank26>.2s, v<bank14>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v20.2d, v<acc1>.2d, #28
    adcs x<da1>, x<ai1>, x<ai4>
    adcs x<da2>, x<ai2>, x<ai5>
    csetm x<borrow_a>, cs
    adds x<db0>, x<bd0>, x<bd3>
    umull v<scratch31>.2d, v<ga1>.2s, v<bank27>.2s
    umlal2 v<scratch31>.2d, v<bank26>.4s, v<bank27>.4s
    umlal v<scratch31>.2d, v<bank26>.2s, v<scratch28>.2s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v20.2d, v<scratch31>.2d, #56
    ushr v21.2d, v<scratch31>.2d, #8
    adcs x<db1>, x<bd1>, x<bd4>
    adcs x<db2>, x<bd2>, x<bd5>
    csetm x<borrow_b>, cs
    and x<masked_a>, x<db0>, x<borrow_a>
    and x<masked_b>, x<da0>, x<borrow_b>
    umull2 v<acc1>.2d, v<ga1>.4s, v<bank14>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<bank14>.2s
    umlal2 v<acc1>.2d, v<bank26>.4s, v<bank15>.4s
    umlal v<acc1>.2d, v<bank26>.2s, v<bank15>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v21.2d, v<acc1>.2d, #20
    cmp x0, x0
    adcs x<correction>, x<masked_a>, x<masked_b>
    fmov d<bank12>, x<correction>
    and x<masked_a>, x<db1>, x<borrow_a>
    and x<masked_b>, x<da1>, x<borrow_b>
    umull v<scratch31>.2d, v<ga2>.2s, v<bank27>.2s
    umlal2 v<scratch31>.2d, v<ga1>.4s, v<bank27>.4s
    umlal v<scratch31>.2d, v<ga1>.2s, v<scratch28>.2s
    umlal2 v<scratch31>.2d, v<bank26>.4s, v<scratch28>.4s
    umlal v<scratch31>.2d, v<bank26>.2s, v<scratch29>.2s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v21.2d, v<scratch31>.2d, #48
    ushr v22.2d, v<scratch31>.2d, #16
    adcs x<correction>, x<masked_a>, x<masked_b>
    ins v<bank12>.d[1], x<correction>
    and x<masked_a>, x<db2>, x<borrow_a>
    and x<masked_b>, x<da2>, x<borrow_b>
    adc x30, x<masked_a>, x<masked_b>
    subs x<leaf_da>, x<ai1>, x<ai0>
    umull2 v<acc1>.2d, v<ga2>.4s, v<bank14>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<bank14>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<bank15>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<bank15>.2s
    umlal2 v<acc1>.2d, v<bank26>.4s, v<bank16>.4s
    umlal v<acc1>.2d, v<bank26>.2s, v<bank16>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v22.2d, v<acc1>.2d, #12
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<bd1>, x<bd0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umull v<scratch31>.2d, v<ga3>.2s, v<bank27>.2s
    umlal2 v<scratch31>.2d, v<ga2>.4s, v<bank27>.4s
    umlal v<scratch31>.2d, v<ga2>.2s, v<scratch28>.2s
    umlal2 v<scratch31>.2d, v<ga1>.4s, v<scratch28>.4s
    umlal v<scratch31>.2d, v<ga1>.2s, v<scratch29>.2s
    umlal2 v<scratch31>.2d, v<bank26>.4s, v<scratch29>.4s
    umlal v<scratch31>.2d, v<bank26>.2s, v<scratch30>.2s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v22.2d, v<scratch31>.2d, #40
    ushr v23.2d, v<scratch31>.2d, #24
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product0>, x<ai0>, x<bd0>
    umulh x<product1>, x<ai0>, x<bd0>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    umull2 v<acc1>.2d, v<ga3>.4s, v<bank14>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<bank14>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<bank15>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<bank15>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<bank16>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<bank16>.2s
    umlal2 v<acc1>.2d, v<bank26>.4s, v<bank17>.4s
    umlal v<acc1>.2d, v<bank26>.2s, v<bank17>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v23.2d, v<acc1>.2d, #4
    mul x<product2>, x<ai1>, x<bd1>
    umulh x<product3>, x<ai1>, x<bd1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product2>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product3>
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product1>, x<product1>, x<leaf_cross0>
    adcs x<product2>, x<product2>, x<leaf_cross1>
    adc x<product3>, x<product3>, x<leaf_cross2>
    umull v<scratch31>.2d, v<ga4>.2s, v<bank27>.2s
    umlal2 v<scratch31>.2d, v<ga3>.4s, v<bank27>.4s
    umlal v<scratch31>.2d, v<ga3>.2s, v<scratch28>.2s
    umlal2 v<scratch31>.2d, v<ga2>.4s, v<scratch28>.4s
    umlal v<scratch31>.2d, v<ga2>.2s, v<scratch29>.2s
    umlal2 v<scratch31>.2d, v<ga1>.4s, v<scratch29>.4s
    umlal v<scratch31>.2d, v<ga1>.2s, v<scratch30>.2s
    umlal2 v<scratch31>.2d, v<bank26>.4s, v<scratch30>.4s
    umlal v<scratch31>.2d, v<bank26>.2s, v<gb4>.2s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v23.2d, v<scratch31>.2d, #32
    mul x<leaf_lo>, x<ai0>, x<bd2>
    umulh x<leaf_carry>, x<ai0>, x<bd2>
    mul x<leaf_mid>, x<ai1>, x<bd2>
    umulh x<leaf_hi>, x<ai1>, x<bd2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adc x<product4>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<bd0>, x<ai2>
    umull2 v<acc1>.2d, v<ga4>.4s, v<bank14>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<bank14>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<bank15>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<bank15>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<bank16>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<bank16>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<bank17>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<bank17>.2s
    umlal2 v<acc1>.2d, v<bank26>.4s, v<bank18>.4s
    umlal v<acc1>.2d, v<bank26>.2s, v<bank18>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v23.2d, v<acc1>.2d, #60
    ushr v24.2d, v<acc1>.2d, #4
    umulh x<leaf_carry>, x<bd0>, x<ai2>
    mul x<leaf_mid>, x<bd1>, x<ai2>
    umulh x<leaf_hi>, x<bd1>, x<ai2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adcs x<product4>, x<product4>, x<leaf_hi>
    adc x<product5>, xzr, xzr
    mul x<leaf_lo>, x<ai2>, x<bd2>
    umulh x<leaf_hi>, x<ai2>, x<bd2>
    umull v<scratch31>.2d, v<ga5>.2s, v<bank27>.2s
    umlal2 v<scratch31>.2d, v<ga4>.4s, v<bank27>.4s
    umlal v<scratch31>.2d, v<ga4>.2s, v<scratch28>.2s
    umlal2 v<scratch31>.2d, v<ga3>.4s, v<scratch28>.4s
    umlal v<scratch31>.2d, v<ga3>.2s, v<scratch29>.2s
    umlal2 v<scratch31>.2d, v<ga2>.4s, v<scratch29>.4s
    umlal v<scratch31>.2d, v<ga2>.2s, v<scratch30>.2s
    umlal2 v<scratch31>.2d, v<ga1>.4s, v<scratch30>.4s
    umlal v<scratch31>.2d, v<ga1>.2s, v<gb4>.2s
    umlal2 v<scratch31>.2d, v<bank26>.4s, v<gb4>.4s
    umlal v<scratch31>.2d, v<bank26>.2s, v<gb5>.2s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v24.2d, v<scratch31>.2d, #24
    adds x<product4>, x<product4>, x<leaf_lo>
    adc x<product5>, x<product5>, x<leaf_hi>
    subs x<leaf_da>, x<ai4>, x<ai3>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<bd4>, x<bd3>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    umull2 v<acc1>.2d, v<ga5>.4s, v<bank14>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<bank14>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<bank15>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<bank15>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<bank16>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<bank16>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<bank17>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<bank17>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<bank18>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<bank18>.2s
    umlal2 v<acc1>.2d, v<bank26>.4s, v<bank19>.4s
    umlal v<acc1>.2d, v<bank26>.2s, v<bank19>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v24.2d, v<acc1>.2d, #52
    ushr v25.2d, v<acc1>.2d, #12
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product6>, x<ai3>, x<bd3>
    umulh x<product7>, x<ai3>, x<bd3>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product6>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product7>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<product8>, x<ai4>, x<bd4>
    umulh x<product9>, x<ai4>, x<bd4>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product8>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product9>
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    umull2 v<scratch31>.2d, v<ga5>.4s, v<bank27>.4s
    umlal v<scratch31>.2d, v<ga5>.2s, v<scratch28>.2s
    umlal2 v<scratch31>.2d, v<ga4>.4s, v<scratch28>.4s
    umlal v<scratch31>.2d, v<ga4>.2s, v<scratch29>.2s
    umlal2 v<scratch31>.2d, v<ga3>.4s, v<scratch29>.4s
    umlal v<scratch31>.2d, v<ga3>.2s, v<scratch30>.2s
    umlal2 v<scratch31>.2d, v<ga2>.4s, v<scratch30>.4s
    umlal v<scratch31>.2d, v<ga2>.2s, v<gb4>.2s
    umlal2 v<scratch31>.2d, v<ga1>.4s, v<gb4>.4s
    umlal v<scratch31>.2d, v<ga1>.2s, v<gb5>.2s
    umlal2 v<scratch31>.2d, v<bank26>.4s, v<gb5>.4s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v25.2d, v<scratch31>.2d, #16
    adds x<product7>, x<product7>, x<leaf_cross0>
    adcs x<product8>, x<product8>, x<leaf_cross1>
    adc x<product9>, x<product9>, x<leaf_cross2>
    mul x<leaf_lo>, x<ai3>, x<bd5>
    umulh x<leaf_carry>, x<ai3>, x<bd5>
    mul x<leaf_mid>, x<ai4>, x<bd5>
    umulh x<leaf_hi>, x<ai4>, x<bd5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, xzr
    umull2 v<acc1>.2d, v<ga5>.4s, v<bank15>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<bank15>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<bank16>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<bank16>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<bank17>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<bank17>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<bank18>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<bank18>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<bank19>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<bank19>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v25.2d, v<acc1>.2d, #44
    ushr v<bank26>.2d, v<acc1>.2d, #20
    movi v<bank15>.4s, #48
    movi v<bank14>.2d, #0xffffffff
    uzp1 v<even>.4s, v20.4s, v21.4s
    uzp2 v<odd>.4s, v20.4s, v21.4s
    and v20.16b, v25.16b, v<bank14>.16b
    ushr v<carry0>.2d, v25.2d, #32
    umlal v20.2d, v<even>.2s, v<bank15>.2s
    umlal v<carry0>.2d, v<odd>.2s, v<bank15>.2s
    usra v<carry0>.2d, v20.2d, #32
    sli v20.2d, v<carry0>.2d, #32
    mul x<leaf_lo>, x<bd3>, x<ai5>
    umulh x<leaf_carry>, x<bd3>, x<ai5>
    mul x<leaf_mid>, x<bd4>, x<ai5>
    umulh x<leaf_hi>, x<bd4>, x<ai5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, x<product10>
    madd x<product10>, x<ai5>, x<bd5>, x<product10>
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
    umull2 v<scratch31>.2d, v<ga5>.4s, v<scratch28>.4s
    umlal v<scratch31>.2d, v<ga5>.2s, v<scratch29>.2s
    umlal2 v<scratch31>.2d, v<ga4>.4s, v<scratch29>.4s
    umlal v<scratch31>.2d, v<ga4>.2s, v<scratch30>.2s
    umlal2 v<scratch31>.2d, v<ga3>.4s, v<scratch30>.4s
    umlal v<scratch31>.2d, v<ga3>.2s, v<gb4>.2s
    umlal2 v<scratch31>.2d, v<ga2>.4s, v<gb4>.4s
    umlal v<scratch31>.2d, v<ga2>.2s, v<gb5>.2s
    umlal2 v<scratch31>.2d, v<ga1>.4s, v<gb5>.4s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v<bank26>.2d, v<scratch31>.2d, #8
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<middle0>, x<da0>, x<db0>
    umulh x<middle1>, x<da0>, x<db0>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<middle0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<middle1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<middle2>, x<da1>, x<db1>
    umulh x<middle3>, x<da1>, x<db1>
    umull2 v<acc1>.2d, v<ga5>.4s, v<bank16>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<bank16>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<bank17>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<bank17>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<bank18>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<bank18>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<bank19>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<bank19>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v<bank26>.2d, v<acc1>.2d, #36
    and v21.16b, v<bank26>.16b, v<bank14>.16b
    ushr v<carry1>.2d, v<bank26>.2d, #32
    umlal2 v21.2d, v<even>.4s, v<bank15>.4s
    umlal2 v<carry1>.2d, v<odd>.4s, v<bank15>.4s
    usra v21.2d, v<carry0>.2d, #32
    usra v<carry1>.2d, v21.2d, #32
    sli v21.2d, v<carry1>.2d, #32
    adds x<leaf_cross0>, x<leaf_cross0>, x<middle2>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<middle3>
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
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
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    adc x<middle4>, x<leaf_hi>, xzr
    umull2 v<scratch31>.2d, v<ga5>.4s, v<scratch29>.4s
    umlal v<scratch31>.2d, v<ga5>.2s, v<scratch30>.2s
    umlal2 v<scratch31>.2d, v<ga4>.4s, v<scratch30>.4s
    umlal v<scratch31>.2d, v<ga4>.2s, v<gb4>.2s
    umlal2 v<scratch31>.2d, v<ga3>.4s, v<gb4>.4s
    umlal v<scratch31>.2d, v<ga3>.2s, v<gb5>.2s
    umlal2 v<scratch31>.2d, v<ga2>.4s, v<gb5>.4s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    orr v<bank27>.16b, v<scratch31>.16b, v<scratch31>.16b
    mul x<leaf_lo>, x<db0>, x<da2>
    umulh x<leaf_carry>, x<db0>, x<da2>
    mul x<leaf_mid>, x<db1>, x<da2>
    umulh x<leaf_hi>, x<db1>, x<da2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    umull2 v<acc1>.2d, v<ga5>.4s, v<bank17>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<bank17>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<bank18>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<bank18>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<bank19>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<bank19>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v<bank27>.2d, v<acc1>.2d, #28
    adcs x<middle4>, x<middle4>, x<leaf_hi>
    adc x<middle5>, xzr, xzr
    mul x<leaf_lo>, x<da2>, x<db2>
    umulh x<leaf_hi>, x<da2>, x<db2>
    adds x<middle4>, x<middle4>, x<leaf_lo>
    adc x<middle5>, x<middle5>, x<leaf_hi>
    subs x<middle0>, x<middle0>, x<product0>
    umull2 v<scratch31>.2d, v<ga5>.4s, v<scratch30>.4s
    umlal v<scratch31>.2d, v<ga5>.2s, v<gb4>.2s
    umlal2 v<scratch31>.2d, v<ga4>.4s, v<gb4>.4s
    umlal v<scratch31>.2d, v<ga4>.2s, v<gb5>.2s
    umlal2 v<scratch31>.2d, v<ga3>.4s, v<gb5>.4s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v<bank27>.2d, v<scratch31>.2d, #56
    ushr v<scratch28>.2d, v<scratch31>.2d, #8
    uzp1 v<even>.4s, v22.4s, v23.4s
    uzp2 v<odd>.4s, v22.4s, v23.4s
    and v22.16b, v<bank27>.16b, v<bank14>.16b
    ushr v<carry0>.2d, v<bank27>.2d, #32
    umlal v22.2d, v<even>.2s, v<bank15>.2s
    umlal v<carry0>.2d, v<odd>.2s, v<bank15>.2s
    usra v22.2d, v<carry1>.2d, #32
    usra v<carry0>.2d, v22.2d, #32
    sli v22.2d, v<carry0>.2d, #32
    sbcs x<middle1>, x<middle1>, x<product1>
    sbcs x<middle2>, x<middle2>, x<product2>
    sbcs x<middle3>, x<middle3>, x<product3>
    sbcs x<middle4>, x<middle4>, x<product4>
    sbc x<middle5>, x<middle5>, x<product5>
    subs x<middle0>, x<middle0>, x<product6>
    sbcs x<middle1>, x<middle1>, x<product7>
    sbcs x<middle2>, x<middle2>, x<product8>
    sbcs x<middle3>, x<middle3>, x<product9>
    sbcs x<middle4>, x<middle4>, x<product10>
    sbc x<middle5>, x<middle5>, xzr
    umov x<correction>, v<bank12>.d[0]
    adds x<middle3>, x<middle3>, x<correction>
    umov x<correction>, v<bank12>.d[1]
    umull2 v<acc1>.2d, v<ga5>.4s, v<bank18>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<bank18>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<bank19>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<bank19>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v<scratch28>.2d, v<acc1>.2d, #20
    adcs x<middle4>, x<middle4>, x<correction>
    adc x<middle5>, x<middle5>, x30
    adds x<product3>, x<product3>, x<middle0>
    adcs x<product4>, x<product4>, x<middle1>
    adcs x<product5>, x<product5>, x<middle2>
    umull2 v<scratch31>.2d, v<ga5>.4s, v<gb4>.4s
    umlal v<scratch31>.2d, v<ga5>.2s, v<gb5>.2s
    umlal2 v<scratch31>.2d, v<ga4>.4s, v<gb5>.4s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v<scratch28>.2d, v<scratch31>.2d, #48
    ushr v<scratch29>.2d, v<scratch31>.2d, #16
    and v23.16b, v<scratch28>.16b, v<bank14>.16b
    ushr v<carry1>.2d, v<scratch28>.2d, #32
    umlal2 v23.2d, v<even>.4s, v<bank15>.4s
    umlal2 v<carry1>.2d, v<odd>.4s, v<bank15>.4s
    usra v23.2d, v<carry0>.2d, #32
    usra v<carry1>.2d, v23.2d, #32
    sli v23.2d, v<carry1>.2d, #32
    adcs x<product6>, x<product6>, x<middle3>
    adcs x<product7>, x<product7>, x<middle4>
    adcs x<product8>, x<product8>, x<middle5>
    adcs x<product9>, x<product9>, xzr
    adc x<product10>, x<product10>, xzr
    mov x<modulus_top_plus_one>, #48
    mul x<fold_part>, x<product0>, x<modulus_top_plus_one>
    adds x<product5>, x<product5>, x<fold_part>
    mul x<fold_part>, x<product1>, x<modulus_top_plus_one>
    adcs x<product6>, x<product6>, x<fold_part>
    mul x<fold_part>, x<product2>, x<modulus_top_plus_one>
    umull2 v<acc1>.2d, v<ga5>.4s, v<bank19>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<bank19>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v<scratch29>.2d, v<acc1>.2d, #12
    adcs x<product7>, x<product7>, x<fold_part>
    mul x<fold_part>, x<product3>, x<modulus_top_plus_one>
    adcs x<product8>, x<product8>, x<fold_part>
    umull2 v<scratch31>.2d, v<ga5>.4s, v<gb5>.4s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v<scratch29>.2d, v<scratch31>.2d, #40
    ushr v<scratch30>.2d, v<scratch31>.2d, #24
    uzp1 v<even>.4s, v24.4s, v24.4s
    uzp2 v<odd>.4s, v24.4s, v24.4s
    and v24.16b, v<scratch29>.16b, v<bank14>.16b
    ushr v<carry0>.2d, v<scratch29>.2d, #32
    umlal v24.2d, v<even>.2s, v<bank15>.2s
    umlal v<carry0>.2d, v<odd>.2s, v<bank15>.2s
    usra v24.2d, v<carry1>.2d, #32
    usra v<carry0>.2d, v24.2d, #32
    sli v24.2d, v<carry0>.2d, #32
    usra v<scratch30>.2d, v<carry0>.2d, #32
    mul x<fold_part>, x<product4>, x<modulus_top_plus_one>
    adcs x<product9>, x<product9>, x<fold_part>
    adc x<product10>, x<product10>, xzr
    umulh x<fold_part>, x<product0>, x<modulus_top_plus_one>
    adds x<product6>, x<product6>, x<fold_part>
    umulh x<fold_part>, x<product1>, x<modulus_top_plus_one>
    adcs x<product7>, x<product7>, x<fold_part>
    umulh x<fold_part>, x<product2>, x<modulus_top_plus_one>
    adcs x<product8>, x<product8>, x<fold_part>
    umulh x<fold_part>, x<product3>, x<modulus_top_plus_one>
    adcs x<product9>, x<product9>, x<fold_part>
    umulh x<fold_part>, x<product4>, x<modulus_top_plus_one>
    adc x<product10>, x<product10>, x<fold_part>
    umov x<term>, v20.d[0]
    adds x<total0>, x<product5>, x<term>
    umov x<term>, v21.d[0]
    adcs x<total1>, x<product6>, x<term>
    umov x<term>, v22.d[0]
    adcs x<total2>, x<product7>, x<term>
    umov x<term>, v23.d[0]
    adcs x<total3>, x<product8>, x<term>
    umov x<term>, v24.d[0]
    adcs x<total4>, x<product9>, x<term>
    umov x<term>, v<scratch30>.d[0]
    adc x<total5>, x<product10>, x<term>
    mul x<fold_part>, x<total0>, x<modulus_top_plus_one>
    umulh x<fold_top>, x<total0>, x<modulus_top_plus_one>
    adds x<total5>, x<total5>, x<fold_part>
    adc x<fold_top>, x<fold_top>, xzr

    // If S >= 48*2^320, subtract 48*2^320. Otherwise restore X = S-1.
    cmp x<fold_top>, #48
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    sbcs x<total1>, x<total1>, xzr
    sbcs x<total2>, x<total2>, xzr
    sbcs x<total3>, x<total3>, xzr
    sbcs x<total4>, x<total4>, xzr
    sbcs x<total5>, x<total5>, xzr
    sbc x<fold_top>, x<fold_top>, xzr
    sub x<fold_top>, x<fold_top>, x<top_correction>
    stp x<total1>, x<total2>, [x0, #0] // @slothy:writes=[batch_word0,batch_word1]
    stp x<total3>, x<total4>, [x0, #16] // @slothy:writes=[batch_word2,batch_word3]
    stp x<total5>, x<fold_top>, [x0, #32] // @slothy:writes=[batch_word4,batch_word5]
    umov x<term>, v20.d[1]
    adds x<total0>, x<product5>, x<term>
    umov x<term>, v21.d[1]
    adcs x<total1>, x<product6>, x<term>
    umov x<term>, v22.d[1]
    adcs x<total2>, x<product7>, x<term>
    umov x<term>, v23.d[1]
    adcs x<total3>, x<product8>, x<term>
    umov x<term>, v24.d[1]
    ldr q<next_block0>, [x1, #96] // @slothy:reads=[batch_word12,batch_word13]
    ldr q<next_block1>, [x1, #110] // @slothy:reads=[batch_word13,batch_word14,batch_word15]
    ldr q<next_block2>, [x1, #124] // @slothy:reads=[batch_word15,batch_word16,batch_word17]
    tbl v<next_digit>.16b, {v<next_block0>.16b}, v28.16b
    ushl v<next_digit>.4s, v<next_digit>.4s, v29.4s
    and v20.16b, v<next_digit>.16b, v30.16b
    tbl v<next_digit>.16b, {v<next_block1>.16b}, v28.16b
    ushl v<next_digit>.4s, v<next_digit>.4s, v29.4s
    and v21.16b, v<next_digit>.16b, v30.16b
    tbl v<next_digit>.16b, {v<next_block2>.16b}, v28.16b
    ushl v<next_digit>.4s, v<next_digit>.4s, v29.4s
    and v22.16b, v<next_digit>.16b, v30.16b
    ldr q<next_block0>, [x1, #144] // @slothy:reads=[batch_word18,batch_word19]
    ldr q<next_block1>, [x1, #158] // @slothy:reads=[batch_word19,batch_word20,batch_word21]
    ldr q<next_block2>, [x1, #172] // @slothy:reads=[batch_word21,batch_word22,batch_word23]
    tbl v<next_digit>.16b, {v<next_block0>.16b}, v28.16b
    ushl v<next_digit>.4s, v<next_digit>.4s, v29.4s
    and v23.16b, v<next_digit>.16b, v30.16b
    tbl v<next_digit>.16b, {v<next_block1>.16b}, v28.16b
    ushl v<next_digit>.4s, v<next_digit>.4s, v29.4s
    and v24.16b, v<next_digit>.16b, v30.16b
    tbl v<next_digit>.16b, {v<next_block2>.16b}, v28.16b
    ushl v<next_digit>.4s, v<next_digit>.4s, v29.4s
    and v25.16b, v<next_digit>.16b, v30.16b
    adcs x<total4>, x<product9>, x<term>
    umov x<term>, v<scratch30>.d[1]
    adc x<total5>, x<product10>, x<term>
    mul x<fold_part>, x<total0>, x<modulus_top_plus_one>
    umulh x<fold_top>, x<total0>, x<modulus_top_plus_one>
    adds x<total5>, x<total5>, x<fold_part>
    adc x<fold_top>, x<fold_top>, xzr

    // If S >= 48*2^320, subtract 48*2^320. Otherwise restore X = S-1.
    cmp x<fold_top>, #48
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    sbcs x<total1>, x<total1>, xzr
    sbcs x<total2>, x<total2>, xzr
    sbcs x<total3>, x<total3>, xzr
    sbcs x<total4>, x<total4>, xzr
    sbcs x<total5>, x<total5>, xzr
    sbc x<fold_top>, x<fold_top>, xzr
    sub x<fold_top>, x<fold_top>, x<top_correction>
    stp x<total1>, x<total2>, [x0, #48] // @slothy:writes=[batch_word6,batch_word7]
    stp x<total3>, x<total4>, [x0, #64] // @slothy:writes=[batch_word8,batch_word9]
    stp x<total5>, x<fold_top>, [x0, #80] // @slothy:writes=[batch_word10,batch_word11]
slothy_zone0_end:

slothy_zone1_begin:
    ldr q<block0>, [x2, #96] // @slothy:reads=[batch_word12,batch_word13]
    ldr q<block1>, [x2, #110] // @slothy:reads=[batch_word13,batch_word14,batch_word15]
    ldr q<block2>, [x2, #124] // @slothy:reads=[batch_word15,batch_word16,batch_word17]
    tbl v<digit>.16b, {v<block0>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<b0>.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block1>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<b1>.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block2>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<b2>.16b, v<digit>.16b, v30.16b
    ldr q<block0>, [x2, #144] // @slothy:reads=[batch_word18,batch_word19]
    ldr q<block1>, [x2, #158] // @slothy:reads=[batch_word19,batch_word20,batch_word21]
    ldr q<block2>, [x2, #172] // @slothy:reads=[batch_word21,batch_word22,batch_word23]
    tbl v<digit>.16b, {v<block0>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<v0>.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block1>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<v1>.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block2>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<v2>.16b, v<digit>.16b, v30.16b
    shl v<scratch30>.4s, v30.4s, #2
    sub v<neg_u>.4s, v<scratch30>.4s, v23.4s
    add v<sum>.4s, v<b0>.4s, v<v0>.4s
    sub v<diff>.4s, v<scratch30>.4s, v<b0>.4s
    add v<diff>.4s, v<diff>.4s, v<v0>.4s
    zip1 v<bank26>.4s, v<neg_u>.4s, v20.4s
    zip1 v<bank27>.4s, v<sum>.4s, v<diff>.4s
    ext v<bank14>.16b, v<bank27>.16b, v<bank27>.16b, #8
    zip2 v<ga1>.4s, v<neg_u>.4s, v20.4s
    zip2 v<scratch28>.4s, v<sum>.4s, v<diff>.4s
    ext v<bank15>.16b, v<scratch28>.16b, v<scratch28>.16b, #8
    sub v<neg_u>.4s, v<scratch30>.4s, v24.4s
    add v<sum>.4s, v<b1>.4s, v<v1>.4s
    sub v<diff>.4s, v<scratch30>.4s, v<b1>.4s
    add v<diff>.4s, v<diff>.4s, v<v1>.4s
    zip1 v<ga2>.4s, v<neg_u>.4s, v21.4s
    zip1 v<scratch29>.4s, v<sum>.4s, v<diff>.4s
    ext v<bank16>.16b, v<scratch29>.16b, v<scratch29>.16b, #8
    zip2 v<ga3>.4s, v<neg_u>.4s, v21.4s
    zip2 v<scratch30>.4s, v<sum>.4s, v<diff>.4s
    ext v<bank17>.16b, v<scratch30>.16b, v<scratch30>.16b, #8
    sub v<neg_u>.4s, v31.4s, v25.4s
    add v<sum>.4s, v<b2>.4s, v<v2>.4s
    sub v<diff>.4s, v31.4s, v<b2>.4s
    add v<diff>.4s, v<diff>.4s, v<v2>.4s
    zip1 v<ga4>.4s, v<neg_u>.4s, v22.4s
    zip1 v<gb4>.4s, v<sum>.4s, v<diff>.4s
    ext v<bank18>.16b, v<gb4>.16b, v<gb4>.16b, #8
    zip2 v<ga5>.4s, v<neg_u>.4s, v22.4s
    zip2 v<gb5>.4s, v<sum>.4s, v<diff>.4s
    ext v<bank19>.16b, v<gb5>.16b, v<gb5>.16b, #8
    ldp x<scalar_real0>, x<scalar_real1>, [x1, #96] // @slothy:reads=[batch_word12,batch_word13]
    ldp x<scalar_real2>, x<scalar_real3>, [x1, #112] // @slothy:reads=[batch_word14,batch_word15]
    ldp x<scalar_real4>, x<scalar_real5>, [x1, #128] // @slothy:reads=[batch_word16,batch_word17]
    ldp x<scalar_imag0>, x<scalar_imag1>, [x1, #144] // @slothy:reads=[batch_word18,batch_word19]
    ldp x<scalar_imag2>, x<scalar_imag3>, [x1, #160] // @slothy:reads=[batch_word20,batch_word21]
    ldp x<scalar_imag4>, x<scalar_imag5>, [x1, #176] // @slothy:reads=[batch_word22,batch_word23]
    adds x<ai0>, x<scalar_real0>, x<scalar_imag0>
    adcs x<ai1>, x<scalar_real1>, x<scalar_imag1>
    adcs x<ai2>, x<scalar_real2>, x<scalar_imag2>
    adcs x<ai3>, x<scalar_real3>, x<scalar_imag3>
    adcs x<ai4>, x<scalar_real4>, x<scalar_imag4>
    adc x<ai5>, x<scalar_real5>, x<scalar_imag5>
    ldp x<bd0>, x<bd1>, [x2, #96] // @slothy:reads=[batch_word12,batch_word13]
    ldp x<bd2>, x<bd3>, [x2, #112] // @slothy:reads=[batch_word14,batch_word15]
    ldp x<bd4>, x<bd5>, [x2, #128] // @slothy:reads=[batch_word16,batch_word17]
    umull v<scratch31>.2d, v<bank26>.2s, v<bank27>.2s
    orr v20.16b, v<scratch31>.16b, v<scratch31>.16b
    adds x<da0>, x<ai0>, x<ai3>
    umull2 v<acc1>.2d, v<bank26>.4s, v<bank14>.4s
    umlal v<acc1>.2d, v<bank26>.2s, v<bank14>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v20.2d, v<acc1>.2d, #28
    adcs x<da1>, x<ai1>, x<ai4>
    adcs x<da2>, x<ai2>, x<ai5>
    csetm x<borrow_a>, cs
    adds x<db0>, x<bd0>, x<bd3>
    umull v<scratch31>.2d, v<ga1>.2s, v<bank27>.2s
    umlal2 v<scratch31>.2d, v<bank26>.4s, v<bank27>.4s
    umlal v<scratch31>.2d, v<bank26>.2s, v<scratch28>.2s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v20.2d, v<scratch31>.2d, #56
    ushr v21.2d, v<scratch31>.2d, #8
    adcs x<db1>, x<bd1>, x<bd4>
    adcs x<db2>, x<bd2>, x<bd5>
    csetm x<borrow_b>, cs
    and x<masked_a>, x<db0>, x<borrow_a>
    and x<masked_b>, x<da0>, x<borrow_b>
    umull2 v<acc1>.2d, v<ga1>.4s, v<bank14>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<bank14>.2s
    umlal2 v<acc1>.2d, v<bank26>.4s, v<bank15>.4s
    umlal v<acc1>.2d, v<bank26>.2s, v<bank15>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v21.2d, v<acc1>.2d, #20
    cmp x0, x0
    adcs x<correction>, x<masked_a>, x<masked_b>
    fmov d<bank12>, x<correction>
    and x<masked_a>, x<db1>, x<borrow_a>
    and x<masked_b>, x<da1>, x<borrow_b>
    umull v<scratch31>.2d, v<ga2>.2s, v<bank27>.2s
    umlal2 v<scratch31>.2d, v<ga1>.4s, v<bank27>.4s
    umlal v<scratch31>.2d, v<ga1>.2s, v<scratch28>.2s
    umlal2 v<scratch31>.2d, v<bank26>.4s, v<scratch28>.4s
    umlal v<scratch31>.2d, v<bank26>.2s, v<scratch29>.2s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v21.2d, v<scratch31>.2d, #48
    ushr v22.2d, v<scratch31>.2d, #16
    adcs x<correction>, x<masked_a>, x<masked_b>
    ins v<bank12>.d[1], x<correction>
    and x<masked_a>, x<db2>, x<borrow_a>
    and x<masked_b>, x<da2>, x<borrow_b>
    adc x30, x<masked_a>, x<masked_b>
    subs x<leaf_da>, x<ai1>, x<ai0>
    umull2 v<acc1>.2d, v<ga2>.4s, v<bank14>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<bank14>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<bank15>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<bank15>.2s
    umlal2 v<acc1>.2d, v<bank26>.4s, v<bank16>.4s
    umlal v<acc1>.2d, v<bank26>.2s, v<bank16>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v22.2d, v<acc1>.2d, #12
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<bd1>, x<bd0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umull v<scratch31>.2d, v<ga3>.2s, v<bank27>.2s
    umlal2 v<scratch31>.2d, v<ga2>.4s, v<bank27>.4s
    umlal v<scratch31>.2d, v<ga2>.2s, v<scratch28>.2s
    umlal2 v<scratch31>.2d, v<ga1>.4s, v<scratch28>.4s
    umlal v<scratch31>.2d, v<ga1>.2s, v<scratch29>.2s
    umlal2 v<scratch31>.2d, v<bank26>.4s, v<scratch29>.4s
    umlal v<scratch31>.2d, v<bank26>.2s, v<scratch30>.2s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v22.2d, v<scratch31>.2d, #40
    ushr v23.2d, v<scratch31>.2d, #24
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product0>, x<ai0>, x<bd0>
    umulh x<product1>, x<ai0>, x<bd0>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    umull2 v<acc1>.2d, v<ga3>.4s, v<bank14>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<bank14>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<bank15>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<bank15>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<bank16>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<bank16>.2s
    umlal2 v<acc1>.2d, v<bank26>.4s, v<bank17>.4s
    umlal v<acc1>.2d, v<bank26>.2s, v<bank17>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v23.2d, v<acc1>.2d, #4
    mul x<product2>, x<ai1>, x<bd1>
    umulh x<product3>, x<ai1>, x<bd1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product2>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product3>
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product1>, x<product1>, x<leaf_cross0>
    adcs x<product2>, x<product2>, x<leaf_cross1>
    adc x<product3>, x<product3>, x<leaf_cross2>
    umull v<scratch31>.2d, v<ga4>.2s, v<bank27>.2s
    umlal2 v<scratch31>.2d, v<ga3>.4s, v<bank27>.4s
    umlal v<scratch31>.2d, v<ga3>.2s, v<scratch28>.2s
    umlal2 v<scratch31>.2d, v<ga2>.4s, v<scratch28>.4s
    umlal v<scratch31>.2d, v<ga2>.2s, v<scratch29>.2s
    umlal2 v<scratch31>.2d, v<ga1>.4s, v<scratch29>.4s
    umlal v<scratch31>.2d, v<ga1>.2s, v<scratch30>.2s
    umlal2 v<scratch31>.2d, v<bank26>.4s, v<scratch30>.4s
    umlal v<scratch31>.2d, v<bank26>.2s, v<gb4>.2s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v23.2d, v<scratch31>.2d, #32
    mul x<leaf_lo>, x<ai0>, x<bd2>
    umulh x<leaf_carry>, x<ai0>, x<bd2>
    mul x<leaf_mid>, x<ai1>, x<bd2>
    umulh x<leaf_hi>, x<ai1>, x<bd2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adc x<product4>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<bd0>, x<ai2>
    umull2 v<acc1>.2d, v<ga4>.4s, v<bank14>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<bank14>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<bank15>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<bank15>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<bank16>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<bank16>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<bank17>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<bank17>.2s
    umlal2 v<acc1>.2d, v<bank26>.4s, v<bank18>.4s
    umlal v<acc1>.2d, v<bank26>.2s, v<bank18>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v23.2d, v<acc1>.2d, #60
    ushr v24.2d, v<acc1>.2d, #4
    umulh x<leaf_carry>, x<bd0>, x<ai2>
    mul x<leaf_mid>, x<bd1>, x<ai2>
    umulh x<leaf_hi>, x<bd1>, x<ai2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adcs x<product4>, x<product4>, x<leaf_hi>
    adc x<product5>, xzr, xzr
    mul x<leaf_lo>, x<ai2>, x<bd2>
    umulh x<leaf_hi>, x<ai2>, x<bd2>
    umull v<scratch31>.2d, v<ga5>.2s, v<bank27>.2s
    umlal2 v<scratch31>.2d, v<ga4>.4s, v<bank27>.4s
    umlal v<scratch31>.2d, v<ga4>.2s, v<scratch28>.2s
    umlal2 v<scratch31>.2d, v<ga3>.4s, v<scratch28>.4s
    umlal v<scratch31>.2d, v<ga3>.2s, v<scratch29>.2s
    umlal2 v<scratch31>.2d, v<ga2>.4s, v<scratch29>.4s
    umlal v<scratch31>.2d, v<ga2>.2s, v<scratch30>.2s
    umlal2 v<scratch31>.2d, v<ga1>.4s, v<scratch30>.4s
    umlal v<scratch31>.2d, v<ga1>.2s, v<gb4>.2s
    umlal2 v<scratch31>.2d, v<bank26>.4s, v<gb4>.4s
    umlal v<scratch31>.2d, v<bank26>.2s, v<gb5>.2s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v24.2d, v<scratch31>.2d, #24
    adds x<product4>, x<product4>, x<leaf_lo>
    adc x<product5>, x<product5>, x<leaf_hi>
    subs x<leaf_da>, x<ai4>, x<ai3>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<bd4>, x<bd3>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    umull2 v<acc1>.2d, v<ga5>.4s, v<bank14>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<bank14>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<bank15>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<bank15>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<bank16>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<bank16>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<bank17>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<bank17>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<bank18>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<bank18>.2s
    umlal2 v<acc1>.2d, v<bank26>.4s, v<bank19>.4s
    umlal v<acc1>.2d, v<bank26>.2s, v<bank19>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v24.2d, v<acc1>.2d, #52
    ushr v25.2d, v<acc1>.2d, #12
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product6>, x<ai3>, x<bd3>
    umulh x<product7>, x<ai3>, x<bd3>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product6>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product7>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<product8>, x<ai4>, x<bd4>
    umulh x<product9>, x<ai4>, x<bd4>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product8>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product9>
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    umull2 v<scratch31>.2d, v<ga5>.4s, v<bank27>.4s
    umlal v<scratch31>.2d, v<ga5>.2s, v<scratch28>.2s
    umlal2 v<scratch31>.2d, v<ga4>.4s, v<scratch28>.4s
    umlal v<scratch31>.2d, v<ga4>.2s, v<scratch29>.2s
    umlal2 v<scratch31>.2d, v<ga3>.4s, v<scratch29>.4s
    umlal v<scratch31>.2d, v<ga3>.2s, v<scratch30>.2s
    umlal2 v<scratch31>.2d, v<ga2>.4s, v<scratch30>.4s
    umlal v<scratch31>.2d, v<ga2>.2s, v<gb4>.2s
    umlal2 v<scratch31>.2d, v<ga1>.4s, v<gb4>.4s
    umlal v<scratch31>.2d, v<ga1>.2s, v<gb5>.2s
    umlal2 v<scratch31>.2d, v<bank26>.4s, v<gb5>.4s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v25.2d, v<scratch31>.2d, #16
    adds x<product7>, x<product7>, x<leaf_cross0>
    adcs x<product8>, x<product8>, x<leaf_cross1>
    adc x<product9>, x<product9>, x<leaf_cross2>
    mul x<leaf_lo>, x<ai3>, x<bd5>
    umulh x<leaf_carry>, x<ai3>, x<bd5>
    mul x<leaf_mid>, x<ai4>, x<bd5>
    umulh x<leaf_hi>, x<ai4>, x<bd5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, xzr
    umull2 v<acc1>.2d, v<ga5>.4s, v<bank15>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<bank15>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<bank16>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<bank16>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<bank17>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<bank17>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<bank18>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<bank18>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<bank19>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<bank19>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v25.2d, v<acc1>.2d, #44
    ushr v<bank26>.2d, v<acc1>.2d, #20
    movi v<bank15>.4s, #48
    movi v<bank14>.2d, #0xffffffff
    uzp1 v<even>.4s, v20.4s, v21.4s
    uzp2 v<odd>.4s, v20.4s, v21.4s
    and v20.16b, v25.16b, v<bank14>.16b
    ushr v<carry0>.2d, v25.2d, #32
    umlal v20.2d, v<even>.2s, v<bank15>.2s
    umlal v<carry0>.2d, v<odd>.2s, v<bank15>.2s
    usra v<carry0>.2d, v20.2d, #32
    sli v20.2d, v<carry0>.2d, #32
    mul x<leaf_lo>, x<bd3>, x<ai5>
    umulh x<leaf_carry>, x<bd3>, x<ai5>
    mul x<leaf_mid>, x<bd4>, x<ai5>
    umulh x<leaf_hi>, x<bd4>, x<ai5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, x<product10>
    madd x<product10>, x<ai5>, x<bd5>, x<product10>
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
    umull2 v<scratch31>.2d, v<ga5>.4s, v<scratch28>.4s
    umlal v<scratch31>.2d, v<ga5>.2s, v<scratch29>.2s
    umlal2 v<scratch31>.2d, v<ga4>.4s, v<scratch29>.4s
    umlal v<scratch31>.2d, v<ga4>.2s, v<scratch30>.2s
    umlal2 v<scratch31>.2d, v<ga3>.4s, v<scratch30>.4s
    umlal v<scratch31>.2d, v<ga3>.2s, v<gb4>.2s
    umlal2 v<scratch31>.2d, v<ga2>.4s, v<gb4>.4s
    umlal v<scratch31>.2d, v<ga2>.2s, v<gb5>.2s
    umlal2 v<scratch31>.2d, v<ga1>.4s, v<gb5>.4s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v<bank26>.2d, v<scratch31>.2d, #8
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<middle0>, x<da0>, x<db0>
    umulh x<middle1>, x<da0>, x<db0>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<middle0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<middle1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<middle2>, x<da1>, x<db1>
    umulh x<middle3>, x<da1>, x<db1>
    umull2 v<acc1>.2d, v<ga5>.4s, v<bank16>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<bank16>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<bank17>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<bank17>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<bank18>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<bank18>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<bank19>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<bank19>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v<bank26>.2d, v<acc1>.2d, #36
    and v21.16b, v<bank26>.16b, v<bank14>.16b
    ushr v<carry1>.2d, v<bank26>.2d, #32
    umlal2 v21.2d, v<even>.4s, v<bank15>.4s
    umlal2 v<carry1>.2d, v<odd>.4s, v<bank15>.4s
    usra v21.2d, v<carry0>.2d, #32
    usra v<carry1>.2d, v21.2d, #32
    sli v21.2d, v<carry1>.2d, #32
    adds x<leaf_cross0>, x<leaf_cross0>, x<middle2>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<middle3>
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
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
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    adc x<middle4>, x<leaf_hi>, xzr
    umull2 v<scratch31>.2d, v<ga5>.4s, v<scratch29>.4s
    umlal v<scratch31>.2d, v<ga5>.2s, v<scratch30>.2s
    umlal2 v<scratch31>.2d, v<ga4>.4s, v<scratch30>.4s
    umlal v<scratch31>.2d, v<ga4>.2s, v<gb4>.2s
    umlal2 v<scratch31>.2d, v<ga3>.4s, v<gb4>.4s
    umlal v<scratch31>.2d, v<ga3>.2s, v<gb5>.2s
    umlal2 v<scratch31>.2d, v<ga2>.4s, v<gb5>.4s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    orr v<bank27>.16b, v<scratch31>.16b, v<scratch31>.16b
    mul x<leaf_lo>, x<db0>, x<da2>
    umulh x<leaf_carry>, x<db0>, x<da2>
    mul x<leaf_mid>, x<db1>, x<da2>
    umulh x<leaf_hi>, x<db1>, x<da2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    umull2 v<acc1>.2d, v<ga5>.4s, v<bank17>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<bank17>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<bank18>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<bank18>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<bank19>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<bank19>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v<bank27>.2d, v<acc1>.2d, #28
    adcs x<middle4>, x<middle4>, x<leaf_hi>
    adc x<middle5>, xzr, xzr
    mul x<leaf_lo>, x<da2>, x<db2>
    umulh x<leaf_hi>, x<da2>, x<db2>
    adds x<middle4>, x<middle4>, x<leaf_lo>
    adc x<middle5>, x<middle5>, x<leaf_hi>
    subs x<middle0>, x<middle0>, x<product0>
    umull2 v<scratch31>.2d, v<ga5>.4s, v<scratch30>.4s
    umlal v<scratch31>.2d, v<ga5>.2s, v<gb4>.2s
    umlal2 v<scratch31>.2d, v<ga4>.4s, v<gb4>.4s
    umlal v<scratch31>.2d, v<ga4>.2s, v<gb5>.2s
    umlal2 v<scratch31>.2d, v<ga3>.4s, v<gb5>.4s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v<bank27>.2d, v<scratch31>.2d, #56
    ushr v<scratch28>.2d, v<scratch31>.2d, #8
    uzp1 v<even>.4s, v22.4s, v23.4s
    uzp2 v<odd>.4s, v22.4s, v23.4s
    and v22.16b, v<bank27>.16b, v<bank14>.16b
    ushr v<carry0>.2d, v<bank27>.2d, #32
    umlal v22.2d, v<even>.2s, v<bank15>.2s
    umlal v<carry0>.2d, v<odd>.2s, v<bank15>.2s
    usra v22.2d, v<carry1>.2d, #32
    usra v<carry0>.2d, v22.2d, #32
    sli v22.2d, v<carry0>.2d, #32
    sbcs x<middle1>, x<middle1>, x<product1>
    sbcs x<middle2>, x<middle2>, x<product2>
    sbcs x<middle3>, x<middle3>, x<product3>
    sbcs x<middle4>, x<middle4>, x<product4>
    sbc x<middle5>, x<middle5>, x<product5>
    subs x<middle0>, x<middle0>, x<product6>
    sbcs x<middle1>, x<middle1>, x<product7>
    sbcs x<middle2>, x<middle2>, x<product8>
    sbcs x<middle3>, x<middle3>, x<product9>
    sbcs x<middle4>, x<middle4>, x<product10>
    sbc x<middle5>, x<middle5>, xzr
    umov x<correction>, v<bank12>.d[0]
    adds x<middle3>, x<middle3>, x<correction>
    umov x<correction>, v<bank12>.d[1]
    umull2 v<acc1>.2d, v<ga5>.4s, v<bank18>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<bank18>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<bank19>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<bank19>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v<scratch28>.2d, v<acc1>.2d, #20
    adcs x<middle4>, x<middle4>, x<correction>
    adc x<middle5>, x<middle5>, x30
    adds x<product3>, x<product3>, x<middle0>
    adcs x<product4>, x<product4>, x<middle1>
    adcs x<product5>, x<product5>, x<middle2>
    umull2 v<scratch31>.2d, v<ga5>.4s, v<gb4>.4s
    umlal v<scratch31>.2d, v<ga5>.2s, v<gb5>.2s
    umlal2 v<scratch31>.2d, v<ga4>.4s, v<gb5>.4s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v<scratch28>.2d, v<scratch31>.2d, #48
    ushr v<scratch29>.2d, v<scratch31>.2d, #16
    and v23.16b, v<scratch28>.16b, v<bank14>.16b
    ushr v<carry1>.2d, v<scratch28>.2d, #32
    umlal2 v23.2d, v<even>.4s, v<bank15>.4s
    umlal2 v<carry1>.2d, v<odd>.4s, v<bank15>.4s
    usra v23.2d, v<carry0>.2d, #32
    usra v<carry1>.2d, v23.2d, #32
    sli v23.2d, v<carry1>.2d, #32
    adcs x<product6>, x<product6>, x<middle3>
    adcs x<product7>, x<product7>, x<middle4>
    adcs x<product8>, x<product8>, x<middle5>
    adcs x<product9>, x<product9>, xzr
    adc x<product10>, x<product10>, xzr
    mov x<modulus_top_plus_one>, #48
    mul x<fold_part>, x<product0>, x<modulus_top_plus_one>
    adds x<product5>, x<product5>, x<fold_part>
    mul x<fold_part>, x<product1>, x<modulus_top_plus_one>
    adcs x<product6>, x<product6>, x<fold_part>
    mul x<fold_part>, x<product2>, x<modulus_top_plus_one>
    umull2 v<acc1>.2d, v<ga5>.4s, v<bank19>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<bank19>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v<scratch29>.2d, v<acc1>.2d, #12
    adcs x<product7>, x<product7>, x<fold_part>
    mul x<fold_part>, x<product3>, x<modulus_top_plus_one>
    adcs x<product8>, x<product8>, x<fold_part>
    umull2 v<scratch31>.2d, v<ga5>.4s, v<gb5>.4s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v<scratch29>.2d, v<scratch31>.2d, #40
    ushr v<scratch30>.2d, v<scratch31>.2d, #24
    uzp1 v<even>.4s, v24.4s, v24.4s
    uzp2 v<odd>.4s, v24.4s, v24.4s
    and v24.16b, v<scratch29>.16b, v<bank14>.16b
    ushr v<carry0>.2d, v<scratch29>.2d, #32
    umlal v24.2d, v<even>.2s, v<bank15>.2s
    umlal v<carry0>.2d, v<odd>.2s, v<bank15>.2s
    usra v24.2d, v<carry1>.2d, #32
    usra v<carry0>.2d, v24.2d, #32
    sli v24.2d, v<carry0>.2d, #32
    usra v<scratch30>.2d, v<carry0>.2d, #32
    mul x<fold_part>, x<product4>, x<modulus_top_plus_one>
    adcs x<product9>, x<product9>, x<fold_part>
    adc x<product10>, x<product10>, xzr
    umulh x<fold_part>, x<product0>, x<modulus_top_plus_one>
    adds x<product6>, x<product6>, x<fold_part>
    umulh x<fold_part>, x<product1>, x<modulus_top_plus_one>
    adcs x<product7>, x<product7>, x<fold_part>
    umulh x<fold_part>, x<product2>, x<modulus_top_plus_one>
    adcs x<product8>, x<product8>, x<fold_part>
    umulh x<fold_part>, x<product3>, x<modulus_top_plus_one>
    adcs x<product9>, x<product9>, x<fold_part>
    umulh x<fold_part>, x<product4>, x<modulus_top_plus_one>
    adc x<product10>, x<product10>, x<fold_part>
    umov x<term>, v20.d[0]
    adds x<total0>, x<product5>, x<term>
    umov x<term>, v21.d[0]
    adcs x<total1>, x<product6>, x<term>
    umov x<term>, v22.d[0]
    adcs x<total2>, x<product7>, x<term>
    umov x<term>, v23.d[0]
    adcs x<total3>, x<product8>, x<term>
    umov x<term>, v24.d[0]
    adcs x<total4>, x<product9>, x<term>
    umov x<term>, v<scratch30>.d[0]
    adc x<total5>, x<product10>, x<term>
    mul x<fold_part>, x<total0>, x<modulus_top_plus_one>
    umulh x<fold_top>, x<total0>, x<modulus_top_plus_one>
    adds x<total5>, x<total5>, x<fold_part>
    adc x<fold_top>, x<fold_top>, xzr

    // If S >= 48*2^320, subtract 48*2^320. Otherwise restore X = S-1.
    cmp x<fold_top>, #48
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    sbcs x<total1>, x<total1>, xzr
    sbcs x<total2>, x<total2>, xzr
    sbcs x<total3>, x<total3>, xzr
    sbcs x<total4>, x<total4>, xzr
    sbcs x<total5>, x<total5>, xzr
    sbc x<fold_top>, x<fold_top>, xzr
    sub x<fold_top>, x<fold_top>, x<top_correction>
    stp x<total1>, x<total2>, [x0, #96] // @slothy:writes=[batch_word12,batch_word13]
    stp x<total3>, x<total4>, [x0, #112] // @slothy:writes=[batch_word14,batch_word15]
    stp x<total5>, x<fold_top>, [x0, #128] // @slothy:writes=[batch_word16,batch_word17]
    umov x<term>, v20.d[1]
    adds x<total0>, x<product5>, x<term>
    umov x<term>, v21.d[1]
    adcs x<total1>, x<product6>, x<term>
    umov x<term>, v22.d[1]
    adcs x<total2>, x<product7>, x<term>
    umov x<term>, v23.d[1]
    adcs x<total3>, x<product8>, x<term>
    umov x<term>, v24.d[1]
    ldr q<next_block0>, [x1, #192] // @slothy:reads=[batch_word24,batch_word25]
    ldr q<next_block1>, [x1, #206] // @slothy:reads=[batch_word25,batch_word26,batch_word27]
    ldr q<next_block2>, [x1, #220] // @slothy:reads=[batch_word27,batch_word28,batch_word29]
    tbl v<next_digit>.16b, {v<next_block0>.16b}, v28.16b
    ushl v<next_digit>.4s, v<next_digit>.4s, v29.4s
    and v20.16b, v<next_digit>.16b, v30.16b
    tbl v<next_digit>.16b, {v<next_block1>.16b}, v28.16b
    ushl v<next_digit>.4s, v<next_digit>.4s, v29.4s
    and v21.16b, v<next_digit>.16b, v30.16b
    tbl v<next_digit>.16b, {v<next_block2>.16b}, v28.16b
    ushl v<next_digit>.4s, v<next_digit>.4s, v29.4s
    and v22.16b, v<next_digit>.16b, v30.16b
    ldr q<next_block0>, [x1, #240] // @slothy:reads=[batch_word30,batch_word31]
    ldr q<next_block1>, [x1, #254] // @slothy:reads=[batch_word31,batch_word32,batch_word33]
    add x<slot1_2>, x1, #192
    ldr q<next_block2>, [x<slot1_2>, #76] // @slothy:reads=[batch_word33,batch_word34,batch_word35]
    tbl v<next_digit>.16b, {v<next_block0>.16b}, v28.16b
    ushl v<next_digit>.4s, v<next_digit>.4s, v29.4s
    and v23.16b, v<next_digit>.16b, v30.16b
    tbl v<next_digit>.16b, {v<next_block1>.16b}, v28.16b
    ushl v<next_digit>.4s, v<next_digit>.4s, v29.4s
    and v24.16b, v<next_digit>.16b, v30.16b
    tbl v<next_digit>.16b, {v<next_block2>.16b}, v28.16b
    ushl v<next_digit>.4s, v<next_digit>.4s, v29.4s
    and v25.16b, v<next_digit>.16b, v30.16b
    adcs x<total4>, x<product9>, x<term>
    umov x<term>, v<scratch30>.d[1]
    adc x<total5>, x<product10>, x<term>
    mul x<fold_part>, x<total0>, x<modulus_top_plus_one>
    umulh x<fold_top>, x<total0>, x<modulus_top_plus_one>
    adds x<total5>, x<total5>, x<fold_part>
    adc x<fold_top>, x<fold_top>, xzr

    // If S >= 48*2^320, subtract 48*2^320. Otherwise restore X = S-1.
    cmp x<fold_top>, #48
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    sbcs x<total1>, x<total1>, xzr
    sbcs x<total2>, x<total2>, xzr
    sbcs x<total3>, x<total3>, xzr
    sbcs x<total4>, x<total4>, xzr
    sbcs x<total5>, x<total5>, xzr
    sbc x<fold_top>, x<fold_top>, xzr
    sub x<fold_top>, x<fold_top>, x<top_correction>
    stp x<total1>, x<total2>, [x0, #144] // @slothy:writes=[batch_word18,batch_word19]
    stp x<total3>, x<total4>, [x0, #160] // @slothy:writes=[batch_word20,batch_word21]
    stp x<total5>, x<fold_top>, [x0, #176] // @slothy:writes=[batch_word22,batch_word23]
slothy_zone1_end:

slothy_zone2_begin:
    ldr q<block0>, [x2, #192] // @slothy:reads=[batch_word24,batch_word25]
    ldr q<block1>, [x2, #206] // @slothy:reads=[batch_word25,batch_word26,batch_word27]
    ldr q<block2>, [x2, #220] // @slothy:reads=[batch_word27,batch_word28,batch_word29]
    tbl v<digit>.16b, {v<block0>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<b0>.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block1>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<b1>.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block2>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<b2>.16b, v<digit>.16b, v30.16b
    ldr q<block0>, [x2, #240] // @slothy:reads=[batch_word30,batch_word31]
    ldr q<block1>, [x2, #254] // @slothy:reads=[batch_word31,batch_word32,batch_word33]
    add x<slot2_2>, x2, #192
    ldr q<block2>, [x<slot2_2>, #76] // @slothy:reads=[batch_word33,batch_word34,batch_word35]
    tbl v<digit>.16b, {v<block0>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<v0>.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block1>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<v1>.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block2>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<v2>.16b, v<digit>.16b, v30.16b
    shl v<scratch30>.4s, v30.4s, #2
    sub v<neg_u>.4s, v<scratch30>.4s, v23.4s
    add v<sum>.4s, v<b0>.4s, v<v0>.4s
    sub v<diff>.4s, v<scratch30>.4s, v<b0>.4s
    add v<diff>.4s, v<diff>.4s, v<v0>.4s
    zip1 v<bank26>.4s, v<neg_u>.4s, v20.4s
    zip1 v<bank27>.4s, v<sum>.4s, v<diff>.4s
    ext v<bank14>.16b, v<bank27>.16b, v<bank27>.16b, #8
    zip2 v<ga1>.4s, v<neg_u>.4s, v20.4s
    zip2 v<scratch28>.4s, v<sum>.4s, v<diff>.4s
    ext v<bank15>.16b, v<scratch28>.16b, v<scratch28>.16b, #8
    sub v<neg_u>.4s, v<scratch30>.4s, v24.4s
    add v<sum>.4s, v<b1>.4s, v<v1>.4s
    sub v<diff>.4s, v<scratch30>.4s, v<b1>.4s
    add v<diff>.4s, v<diff>.4s, v<v1>.4s
    zip1 v<ga2>.4s, v<neg_u>.4s, v21.4s
    zip1 v<scratch29>.4s, v<sum>.4s, v<diff>.4s
    ext v<bank16>.16b, v<scratch29>.16b, v<scratch29>.16b, #8
    zip2 v<ga3>.4s, v<neg_u>.4s, v21.4s
    zip2 v<scratch30>.4s, v<sum>.4s, v<diff>.4s
    ext v<bank17>.16b, v<scratch30>.16b, v<scratch30>.16b, #8
    sub v<neg_u>.4s, v31.4s, v25.4s
    add v<sum>.4s, v<b2>.4s, v<v2>.4s
    sub v<diff>.4s, v31.4s, v<b2>.4s
    add v<diff>.4s, v<diff>.4s, v<v2>.4s
    zip1 v<ga4>.4s, v<neg_u>.4s, v22.4s
    zip1 v<gb4>.4s, v<sum>.4s, v<diff>.4s
    ext v<bank18>.16b, v<gb4>.16b, v<gb4>.16b, #8
    zip2 v<ga5>.4s, v<neg_u>.4s, v22.4s
    zip2 v<gb5>.4s, v<sum>.4s, v<diff>.4s
    ext v<bank19>.16b, v<gb5>.16b, v<gb5>.16b, #8
    ldp x<scalar_real0>, x<scalar_real1>, [x1, #192] // @slothy:reads=[batch_word24,batch_word25]
    ldp x<scalar_real2>, x<scalar_real3>, [x1, #208] // @slothy:reads=[batch_word26,batch_word27]
    ldp x<scalar_real4>, x<scalar_real5>, [x1, #224] // @slothy:reads=[batch_word28,batch_word29]
    ldp x<scalar_imag0>, x<scalar_imag1>, [x1, #240] // @slothy:reads=[batch_word30,batch_word31]
    ldp x<scalar_imag2>, x<scalar_imag3>, [x1, #256] // @slothy:reads=[batch_word32,batch_word33]
    ldp x<scalar_imag4>, x<scalar_imag5>, [x1, #272] // @slothy:reads=[batch_word34,batch_word35]
    adds x<ai0>, x<scalar_real0>, x<scalar_imag0>
    adcs x<ai1>, x<scalar_real1>, x<scalar_imag1>
    adcs x<ai2>, x<scalar_real2>, x<scalar_imag2>
    adcs x<ai3>, x<scalar_real3>, x<scalar_imag3>
    adcs x<ai4>, x<scalar_real4>, x<scalar_imag4>
    adc x<ai5>, x<scalar_real5>, x<scalar_imag5>
    ldp x<bd0>, x<bd1>, [x2, #192] // @slothy:reads=[batch_word24,batch_word25]
    ldp x<bd2>, x<bd3>, [x2, #208] // @slothy:reads=[batch_word26,batch_word27]
    ldp x<bd4>, x<bd5>, [x2, #224] // @slothy:reads=[batch_word28,batch_word29]
    umull v<scratch31>.2d, v<bank26>.2s, v<bank27>.2s
    orr v20.16b, v<scratch31>.16b, v<scratch31>.16b
    adds x<da0>, x<ai0>, x<ai3>
    umull2 v<acc1>.2d, v<bank26>.4s, v<bank14>.4s
    umlal v<acc1>.2d, v<bank26>.2s, v<bank14>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v20.2d, v<acc1>.2d, #28
    adcs x<da1>, x<ai1>, x<ai4>
    adcs x<da2>, x<ai2>, x<ai5>
    csetm x<borrow_a>, cs
    adds x<db0>, x<bd0>, x<bd3>
    umull v<scratch31>.2d, v<ga1>.2s, v<bank27>.2s
    umlal2 v<scratch31>.2d, v<bank26>.4s, v<bank27>.4s
    umlal v<scratch31>.2d, v<bank26>.2s, v<scratch28>.2s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v20.2d, v<scratch31>.2d, #56
    ushr v21.2d, v<scratch31>.2d, #8
    adcs x<db1>, x<bd1>, x<bd4>
    adcs x<db2>, x<bd2>, x<bd5>
    csetm x<borrow_b>, cs
    and x<masked_a>, x<db0>, x<borrow_a>
    and x<masked_b>, x<da0>, x<borrow_b>
    umull2 v<acc1>.2d, v<ga1>.4s, v<bank14>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<bank14>.2s
    umlal2 v<acc1>.2d, v<bank26>.4s, v<bank15>.4s
    umlal v<acc1>.2d, v<bank26>.2s, v<bank15>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v21.2d, v<acc1>.2d, #20
    cmp x0, x0
    adcs x<correction>, x<masked_a>, x<masked_b>
    fmov d<bank12>, x<correction>
    and x<masked_a>, x<db1>, x<borrow_a>
    and x<masked_b>, x<da1>, x<borrow_b>
    umull v<scratch31>.2d, v<ga2>.2s, v<bank27>.2s
    umlal2 v<scratch31>.2d, v<ga1>.4s, v<bank27>.4s
    umlal v<scratch31>.2d, v<ga1>.2s, v<scratch28>.2s
    umlal2 v<scratch31>.2d, v<bank26>.4s, v<scratch28>.4s
    umlal v<scratch31>.2d, v<bank26>.2s, v<scratch29>.2s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v21.2d, v<scratch31>.2d, #48
    ushr v22.2d, v<scratch31>.2d, #16
    adcs x<correction>, x<masked_a>, x<masked_b>
    ins v<bank12>.d[1], x<correction>
    and x<masked_a>, x<db2>, x<borrow_a>
    and x<masked_b>, x<da2>, x<borrow_b>
    adc x30, x<masked_a>, x<masked_b>
    subs x<leaf_da>, x<ai1>, x<ai0>
    umull2 v<acc1>.2d, v<ga2>.4s, v<bank14>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<bank14>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<bank15>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<bank15>.2s
    umlal2 v<acc1>.2d, v<bank26>.4s, v<bank16>.4s
    umlal v<acc1>.2d, v<bank26>.2s, v<bank16>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v22.2d, v<acc1>.2d, #12
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<bd1>, x<bd0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umull v<scratch31>.2d, v<ga3>.2s, v<bank27>.2s
    umlal2 v<scratch31>.2d, v<ga2>.4s, v<bank27>.4s
    umlal v<scratch31>.2d, v<ga2>.2s, v<scratch28>.2s
    umlal2 v<scratch31>.2d, v<ga1>.4s, v<scratch28>.4s
    umlal v<scratch31>.2d, v<ga1>.2s, v<scratch29>.2s
    umlal2 v<scratch31>.2d, v<bank26>.4s, v<scratch29>.4s
    umlal v<scratch31>.2d, v<bank26>.2s, v<scratch30>.2s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v22.2d, v<scratch31>.2d, #40
    ushr v23.2d, v<scratch31>.2d, #24
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product0>, x<ai0>, x<bd0>
    umulh x<product1>, x<ai0>, x<bd0>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    umull2 v<acc1>.2d, v<ga3>.4s, v<bank14>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<bank14>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<bank15>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<bank15>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<bank16>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<bank16>.2s
    umlal2 v<acc1>.2d, v<bank26>.4s, v<bank17>.4s
    umlal v<acc1>.2d, v<bank26>.2s, v<bank17>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v23.2d, v<acc1>.2d, #4
    mul x<product2>, x<ai1>, x<bd1>
    umulh x<product3>, x<ai1>, x<bd1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product2>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product3>
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product1>, x<product1>, x<leaf_cross0>
    adcs x<product2>, x<product2>, x<leaf_cross1>
    adc x<product3>, x<product3>, x<leaf_cross2>
    umull v<scratch31>.2d, v<ga4>.2s, v<bank27>.2s
    umlal2 v<scratch31>.2d, v<ga3>.4s, v<bank27>.4s
    umlal v<scratch31>.2d, v<ga3>.2s, v<scratch28>.2s
    umlal2 v<scratch31>.2d, v<ga2>.4s, v<scratch28>.4s
    umlal v<scratch31>.2d, v<ga2>.2s, v<scratch29>.2s
    umlal2 v<scratch31>.2d, v<ga1>.4s, v<scratch29>.4s
    umlal v<scratch31>.2d, v<ga1>.2s, v<scratch30>.2s
    umlal2 v<scratch31>.2d, v<bank26>.4s, v<scratch30>.4s
    umlal v<scratch31>.2d, v<bank26>.2s, v<gb4>.2s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v23.2d, v<scratch31>.2d, #32
    mul x<leaf_lo>, x<ai0>, x<bd2>
    umulh x<leaf_carry>, x<ai0>, x<bd2>
    mul x<leaf_mid>, x<ai1>, x<bd2>
    umulh x<leaf_hi>, x<ai1>, x<bd2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adc x<product4>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<bd0>, x<ai2>
    umull2 v<acc1>.2d, v<ga4>.4s, v<bank14>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<bank14>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<bank15>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<bank15>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<bank16>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<bank16>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<bank17>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<bank17>.2s
    umlal2 v<acc1>.2d, v<bank26>.4s, v<bank18>.4s
    umlal v<acc1>.2d, v<bank26>.2s, v<bank18>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v23.2d, v<acc1>.2d, #60
    ushr v24.2d, v<acc1>.2d, #4
    umulh x<leaf_carry>, x<bd0>, x<ai2>
    mul x<leaf_mid>, x<bd1>, x<ai2>
    umulh x<leaf_hi>, x<bd1>, x<ai2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adcs x<product4>, x<product4>, x<leaf_hi>
    adc x<product5>, xzr, xzr
    mul x<leaf_lo>, x<ai2>, x<bd2>
    umulh x<leaf_hi>, x<ai2>, x<bd2>
    umull v<scratch31>.2d, v<ga5>.2s, v<bank27>.2s
    umlal2 v<scratch31>.2d, v<ga4>.4s, v<bank27>.4s
    umlal v<scratch31>.2d, v<ga4>.2s, v<scratch28>.2s
    umlal2 v<scratch31>.2d, v<ga3>.4s, v<scratch28>.4s
    umlal v<scratch31>.2d, v<ga3>.2s, v<scratch29>.2s
    umlal2 v<scratch31>.2d, v<ga2>.4s, v<scratch29>.4s
    umlal v<scratch31>.2d, v<ga2>.2s, v<scratch30>.2s
    umlal2 v<scratch31>.2d, v<ga1>.4s, v<scratch30>.4s
    umlal v<scratch31>.2d, v<ga1>.2s, v<gb4>.2s
    umlal2 v<scratch31>.2d, v<bank26>.4s, v<gb4>.4s
    umlal v<scratch31>.2d, v<bank26>.2s, v<gb5>.2s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v24.2d, v<scratch31>.2d, #24
    adds x<product4>, x<product4>, x<leaf_lo>
    adc x<product5>, x<product5>, x<leaf_hi>
    subs x<leaf_da>, x<ai4>, x<ai3>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<bd4>, x<bd3>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    umull2 v<acc1>.2d, v<ga5>.4s, v<bank14>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<bank14>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<bank15>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<bank15>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<bank16>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<bank16>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<bank17>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<bank17>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<bank18>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<bank18>.2s
    umlal2 v<acc1>.2d, v<bank26>.4s, v<bank19>.4s
    umlal v<acc1>.2d, v<bank26>.2s, v<bank19>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v24.2d, v<acc1>.2d, #52
    ushr v25.2d, v<acc1>.2d, #12
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product6>, x<ai3>, x<bd3>
    umulh x<product7>, x<ai3>, x<bd3>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product6>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product7>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<product8>, x<ai4>, x<bd4>
    umulh x<product9>, x<ai4>, x<bd4>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product8>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product9>
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    umull2 v<scratch31>.2d, v<ga5>.4s, v<bank27>.4s
    umlal v<scratch31>.2d, v<ga5>.2s, v<scratch28>.2s
    umlal2 v<scratch31>.2d, v<ga4>.4s, v<scratch28>.4s
    umlal v<scratch31>.2d, v<ga4>.2s, v<scratch29>.2s
    umlal2 v<scratch31>.2d, v<ga3>.4s, v<scratch29>.4s
    umlal v<scratch31>.2d, v<ga3>.2s, v<scratch30>.2s
    umlal2 v<scratch31>.2d, v<ga2>.4s, v<scratch30>.4s
    umlal v<scratch31>.2d, v<ga2>.2s, v<gb4>.2s
    umlal2 v<scratch31>.2d, v<ga1>.4s, v<gb4>.4s
    umlal v<scratch31>.2d, v<ga1>.2s, v<gb5>.2s
    umlal2 v<scratch31>.2d, v<bank26>.4s, v<gb5>.4s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v25.2d, v<scratch31>.2d, #16
    adds x<product7>, x<product7>, x<leaf_cross0>
    adcs x<product8>, x<product8>, x<leaf_cross1>
    adc x<product9>, x<product9>, x<leaf_cross2>
    mul x<leaf_lo>, x<ai3>, x<bd5>
    umulh x<leaf_carry>, x<ai3>, x<bd5>
    mul x<leaf_mid>, x<ai4>, x<bd5>
    umulh x<leaf_hi>, x<ai4>, x<bd5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, xzr
    umull2 v<acc1>.2d, v<ga5>.4s, v<bank15>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<bank15>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<bank16>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<bank16>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<bank17>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<bank17>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<bank18>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<bank18>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<bank19>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<bank19>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v25.2d, v<acc1>.2d, #44
    ushr v<bank26>.2d, v<acc1>.2d, #20
    movi v<bank15>.4s, #48
    movi v<bank14>.2d, #0xffffffff
    uzp1 v<even>.4s, v20.4s, v21.4s
    uzp2 v<odd>.4s, v20.4s, v21.4s
    and v20.16b, v25.16b, v<bank14>.16b
    ushr v<carry0>.2d, v25.2d, #32
    umlal v20.2d, v<even>.2s, v<bank15>.2s
    umlal v<carry0>.2d, v<odd>.2s, v<bank15>.2s
    usra v<carry0>.2d, v20.2d, #32
    sli v20.2d, v<carry0>.2d, #32
    mul x<leaf_lo>, x<bd3>, x<ai5>
    umulh x<leaf_carry>, x<bd3>, x<ai5>
    mul x<leaf_mid>, x<bd4>, x<ai5>
    umulh x<leaf_hi>, x<bd4>, x<ai5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, x<product10>
    madd x<product10>, x<ai5>, x<bd5>, x<product10>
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
    umull2 v<scratch31>.2d, v<ga5>.4s, v<scratch28>.4s
    umlal v<scratch31>.2d, v<ga5>.2s, v<scratch29>.2s
    umlal2 v<scratch31>.2d, v<ga4>.4s, v<scratch29>.4s
    umlal v<scratch31>.2d, v<ga4>.2s, v<scratch30>.2s
    umlal2 v<scratch31>.2d, v<ga3>.4s, v<scratch30>.4s
    umlal v<scratch31>.2d, v<ga3>.2s, v<gb4>.2s
    umlal2 v<scratch31>.2d, v<ga2>.4s, v<gb4>.4s
    umlal v<scratch31>.2d, v<ga2>.2s, v<gb5>.2s
    umlal2 v<scratch31>.2d, v<ga1>.4s, v<gb5>.4s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v<bank26>.2d, v<scratch31>.2d, #8
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<middle0>, x<da0>, x<db0>
    umulh x<middle1>, x<da0>, x<db0>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<middle0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<middle1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<middle2>, x<da1>, x<db1>
    umulh x<middle3>, x<da1>, x<db1>
    umull2 v<acc1>.2d, v<ga5>.4s, v<bank16>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<bank16>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<bank17>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<bank17>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<bank18>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<bank18>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<bank19>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<bank19>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v<bank26>.2d, v<acc1>.2d, #36
    and v21.16b, v<bank26>.16b, v<bank14>.16b
    ushr v<carry1>.2d, v<bank26>.2d, #32
    umlal2 v21.2d, v<even>.4s, v<bank15>.4s
    umlal2 v<carry1>.2d, v<odd>.4s, v<bank15>.4s
    usra v21.2d, v<carry0>.2d, #32
    usra v<carry1>.2d, v21.2d, #32
    sli v21.2d, v<carry1>.2d, #32
    adds x<leaf_cross0>, x<leaf_cross0>, x<middle2>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<middle3>
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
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
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    adc x<middle4>, x<leaf_hi>, xzr
    umull2 v<scratch31>.2d, v<ga5>.4s, v<scratch29>.4s
    umlal v<scratch31>.2d, v<ga5>.2s, v<scratch30>.2s
    umlal2 v<scratch31>.2d, v<ga4>.4s, v<scratch30>.4s
    umlal v<scratch31>.2d, v<ga4>.2s, v<gb4>.2s
    umlal2 v<scratch31>.2d, v<ga3>.4s, v<gb4>.4s
    umlal v<scratch31>.2d, v<ga3>.2s, v<gb5>.2s
    umlal2 v<scratch31>.2d, v<ga2>.4s, v<gb5>.4s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    orr v<bank27>.16b, v<scratch31>.16b, v<scratch31>.16b
    mul x<leaf_lo>, x<db0>, x<da2>
    umulh x<leaf_carry>, x<db0>, x<da2>
    mul x<leaf_mid>, x<db1>, x<da2>
    umulh x<leaf_hi>, x<db1>, x<da2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    umull2 v<acc1>.2d, v<ga5>.4s, v<bank17>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<bank17>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<bank18>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<bank18>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<bank19>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<bank19>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v<bank27>.2d, v<acc1>.2d, #28
    adcs x<middle4>, x<middle4>, x<leaf_hi>
    adc x<middle5>, xzr, xzr
    mul x<leaf_lo>, x<da2>, x<db2>
    umulh x<leaf_hi>, x<da2>, x<db2>
    adds x<middle4>, x<middle4>, x<leaf_lo>
    adc x<middle5>, x<middle5>, x<leaf_hi>
    subs x<middle0>, x<middle0>, x<product0>
    umull2 v<scratch31>.2d, v<ga5>.4s, v<scratch30>.4s
    umlal v<scratch31>.2d, v<ga5>.2s, v<gb4>.2s
    umlal2 v<scratch31>.2d, v<ga4>.4s, v<gb4>.4s
    umlal v<scratch31>.2d, v<ga4>.2s, v<gb5>.2s
    umlal2 v<scratch31>.2d, v<ga3>.4s, v<gb5>.4s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v<bank27>.2d, v<scratch31>.2d, #56
    ushr v<scratch28>.2d, v<scratch31>.2d, #8
    uzp1 v<even>.4s, v22.4s, v23.4s
    uzp2 v<odd>.4s, v22.4s, v23.4s
    and v22.16b, v<bank27>.16b, v<bank14>.16b
    ushr v<carry0>.2d, v<bank27>.2d, #32
    umlal v22.2d, v<even>.2s, v<bank15>.2s
    umlal v<carry0>.2d, v<odd>.2s, v<bank15>.2s
    usra v22.2d, v<carry1>.2d, #32
    usra v<carry0>.2d, v22.2d, #32
    sli v22.2d, v<carry0>.2d, #32
    sbcs x<middle1>, x<middle1>, x<product1>
    sbcs x<middle2>, x<middle2>, x<product2>
    sbcs x<middle3>, x<middle3>, x<product3>
    sbcs x<middle4>, x<middle4>, x<product4>
    sbc x<middle5>, x<middle5>, x<product5>
    subs x<middle0>, x<middle0>, x<product6>
    sbcs x<middle1>, x<middle1>, x<product7>
    sbcs x<middle2>, x<middle2>, x<product8>
    sbcs x<middle3>, x<middle3>, x<product9>
    sbcs x<middle4>, x<middle4>, x<product10>
    sbc x<middle5>, x<middle5>, xzr
    umov x<correction>, v<bank12>.d[0]
    adds x<middle3>, x<middle3>, x<correction>
    umov x<correction>, v<bank12>.d[1]
    umull2 v<acc1>.2d, v<ga5>.4s, v<bank18>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<bank18>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<bank19>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<bank19>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v<scratch28>.2d, v<acc1>.2d, #20
    adcs x<middle4>, x<middle4>, x<correction>
    adc x<middle5>, x<middle5>, x30
    adds x<product3>, x<product3>, x<middle0>
    adcs x<product4>, x<product4>, x<middle1>
    adcs x<product5>, x<product5>, x<middle2>
    umull2 v<scratch31>.2d, v<ga5>.4s, v<gb4>.4s
    umlal v<scratch31>.2d, v<ga5>.2s, v<gb5>.2s
    umlal2 v<scratch31>.2d, v<ga4>.4s, v<gb5>.4s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v<scratch28>.2d, v<scratch31>.2d, #48
    ushr v<scratch29>.2d, v<scratch31>.2d, #16
    and v23.16b, v<scratch28>.16b, v<bank14>.16b
    ushr v<carry1>.2d, v<scratch28>.2d, #32
    umlal2 v23.2d, v<even>.4s, v<bank15>.4s
    umlal2 v<carry1>.2d, v<odd>.4s, v<bank15>.4s
    usra v23.2d, v<carry0>.2d, #32
    usra v<carry1>.2d, v23.2d, #32
    sli v23.2d, v<carry1>.2d, #32
    adcs x<product6>, x<product6>, x<middle3>
    adcs x<product7>, x<product7>, x<middle4>
    adcs x<product8>, x<product8>, x<middle5>
    adcs x<product9>, x<product9>, xzr
    adc x<product10>, x<product10>, xzr
    mov x<modulus_top_plus_one>, #48
    mul x<fold_part>, x<product0>, x<modulus_top_plus_one>
    adds x<product5>, x<product5>, x<fold_part>
    mul x<fold_part>, x<product1>, x<modulus_top_plus_one>
    adcs x<product6>, x<product6>, x<fold_part>
    mul x<fold_part>, x<product2>, x<modulus_top_plus_one>
    umull2 v<acc1>.2d, v<ga5>.4s, v<bank19>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<bank19>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v<scratch29>.2d, v<acc1>.2d, #12
    adcs x<product7>, x<product7>, x<fold_part>
    mul x<fold_part>, x<product3>, x<modulus_top_plus_one>
    adcs x<product8>, x<product8>, x<fold_part>
    umull2 v<scratch31>.2d, v<ga5>.4s, v<gb5>.4s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v<scratch29>.2d, v<scratch31>.2d, #40
    ushr v<scratch30>.2d, v<scratch31>.2d, #24
    uzp1 v<even>.4s, v24.4s, v24.4s
    uzp2 v<odd>.4s, v24.4s, v24.4s
    and v24.16b, v<scratch29>.16b, v<bank14>.16b
    ushr v<carry0>.2d, v<scratch29>.2d, #32
    umlal v24.2d, v<even>.2s, v<bank15>.2s
    umlal v<carry0>.2d, v<odd>.2s, v<bank15>.2s
    usra v24.2d, v<carry1>.2d, #32
    usra v<carry0>.2d, v24.2d, #32
    sli v24.2d, v<carry0>.2d, #32
    usra v<scratch30>.2d, v<carry0>.2d, #32
    mul x<fold_part>, x<product4>, x<modulus_top_plus_one>
    adcs x<product9>, x<product9>, x<fold_part>
    adc x<product10>, x<product10>, xzr
    umulh x<fold_part>, x<product0>, x<modulus_top_plus_one>
    adds x<product6>, x<product6>, x<fold_part>
    umulh x<fold_part>, x<product1>, x<modulus_top_plus_one>
    adcs x<product7>, x<product7>, x<fold_part>
    umulh x<fold_part>, x<product2>, x<modulus_top_plus_one>
    adcs x<product8>, x<product8>, x<fold_part>
    umulh x<fold_part>, x<product3>, x<modulus_top_plus_one>
    adcs x<product9>, x<product9>, x<fold_part>
    umulh x<fold_part>, x<product4>, x<modulus_top_plus_one>
    adc x<product10>, x<product10>, x<fold_part>
    umov x<term>, v20.d[0]
    adds x<total0>, x<product5>, x<term>
    umov x<term>, v21.d[0]
    adcs x<total1>, x<product6>, x<term>
    umov x<term>, v22.d[0]
    adcs x<total2>, x<product7>, x<term>
    umov x<term>, v23.d[0]
    adcs x<total3>, x<product8>, x<term>
    umov x<term>, v24.d[0]
    adcs x<total4>, x<product9>, x<term>
    umov x<term>, v<scratch30>.d[0]
    adc x<total5>, x<product10>, x<term>
    mul x<fold_part>, x<total0>, x<modulus_top_plus_one>
    umulh x<fold_top>, x<total0>, x<modulus_top_plus_one>
    adds x<total5>, x<total5>, x<fold_part>
    adc x<fold_top>, x<fold_top>, xzr

    // If S >= 48*2^320, subtract 48*2^320. Otherwise restore X = S-1.
    cmp x<fold_top>, #48
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    sbcs x<total1>, x<total1>, xzr
    sbcs x<total2>, x<total2>, xzr
    sbcs x<total3>, x<total3>, xzr
    sbcs x<total4>, x<total4>, xzr
    sbcs x<total5>, x<total5>, xzr
    sbc x<fold_top>, x<fold_top>, xzr
    sub x<fold_top>, x<fold_top>, x<top_correction>
    stp x<total1>, x<total2>, [x0, #192] // @slothy:writes=[batch_word24,batch_word25]
    stp x<total3>, x<total4>, [x0, #208] // @slothy:writes=[batch_word26,batch_word27]
    stp x<total5>, x<fold_top>, [x0, #224] // @slothy:writes=[batch_word28,batch_word29]
    umov x<term>, v20.d[1]
    adds x<total0>, x<product5>, x<term>
    umov x<term>, v21.d[1]
    adcs x<total1>, x<product6>, x<term>
    umov x<term>, v22.d[1]
    adcs x<total2>, x<product7>, x<term>
    umov x<term>, v23.d[1]
    adcs x<total3>, x<product8>, x<term>
    umov x<term>, v24.d[1]
    ldr q<next_block0>, [x1, #288] // @slothy:reads=[batch_word36,batch_word37]
    add x<slot1_3>, x1, #288
    ldr q<next_block1>, [x<slot1_3>, #14] // @slothy:reads=[batch_word37,batch_word38,batch_word39]
    ldr q<next_block2>, [x<slot1_3>, #28] // @slothy:reads=[batch_word39,batch_word40,batch_word41]
    tbl v<next_digit>.16b, {v<next_block0>.16b}, v28.16b
    ushl v<next_digit>.4s, v<next_digit>.4s, v29.4s
    and v20.16b, v<next_digit>.16b, v30.16b
    tbl v<next_digit>.16b, {v<next_block1>.16b}, v28.16b
    ushl v<next_digit>.4s, v<next_digit>.4s, v29.4s
    and v21.16b, v<next_digit>.16b, v30.16b
    tbl v<next_digit>.16b, {v<next_block2>.16b}, v28.16b
    ushl v<next_digit>.4s, v<next_digit>.4s, v29.4s
    and v22.16b, v<next_digit>.16b, v30.16b
    ldr q<next_block0>, [x1, #336] // @slothy:reads=[batch_word42,batch_word43]
    ldr q<next_block1>, [x<slot1_3>, #62] // @slothy:reads=[batch_word43,batch_word44,batch_word45]
    ldr q<next_block2>, [x<slot1_3>, #76] // @slothy:reads=[batch_word45,batch_word46,batch_word47]
    tbl v<next_digit>.16b, {v<next_block0>.16b}, v28.16b
    ushl v<next_digit>.4s, v<next_digit>.4s, v29.4s
    and v23.16b, v<next_digit>.16b, v30.16b
    tbl v<next_digit>.16b, {v<next_block1>.16b}, v28.16b
    ushl v<next_digit>.4s, v<next_digit>.4s, v29.4s
    and v24.16b, v<next_digit>.16b, v30.16b
    tbl v<next_digit>.16b, {v<next_block2>.16b}, v28.16b
    ushl v<next_digit>.4s, v<next_digit>.4s, v29.4s
    and v25.16b, v<next_digit>.16b, v30.16b
    adcs x<total4>, x<product9>, x<term>
    umov x<term>, v<scratch30>.d[1]
    adc x<total5>, x<product10>, x<term>
    mul x<fold_part>, x<total0>, x<modulus_top_plus_one>
    umulh x<fold_top>, x<total0>, x<modulus_top_plus_one>
    adds x<total5>, x<total5>, x<fold_part>
    adc x<fold_top>, x<fold_top>, xzr

    // If S >= 48*2^320, subtract 48*2^320. Otherwise restore X = S-1.
    cmp x<fold_top>, #48
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    sbcs x<total1>, x<total1>, xzr
    sbcs x<total2>, x<total2>, xzr
    sbcs x<total3>, x<total3>, xzr
    sbcs x<total4>, x<total4>, xzr
    sbcs x<total5>, x<total5>, xzr
    sbc x<fold_top>, x<fold_top>, xzr
    sub x<fold_top>, x<fold_top>, x<top_correction>
    stp x<total1>, x<total2>, [x0, #240] // @slothy:writes=[batch_word30,batch_word31]
    stp x<total3>, x<total4>, [x0, #256] // @slothy:writes=[batch_word32,batch_word33]
    stp x<total5>, x<fold_top>, [x0, #272] // @slothy:writes=[batch_word34,batch_word35]
slothy_zone2_end:

slothy_zone3_begin:
    ldr q<block0>, [x2, #288] // @slothy:reads=[batch_word36,batch_word37]
    add x<slot2_3>, x2, #288
    ldr q<block1>, [x<slot2_3>, #14] // @slothy:reads=[batch_word37,batch_word38,batch_word39]
    ldr q<block2>, [x<slot2_3>, #28] // @slothy:reads=[batch_word39,batch_word40,batch_word41]
    tbl v<digit>.16b, {v<block0>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<b0>.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block1>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<b1>.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block2>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<b2>.16b, v<digit>.16b, v30.16b
    ldr q<block0>, [x2, #336] // @slothy:reads=[batch_word42,batch_word43]
    ldr q<block1>, [x<slot2_3>, #62] // @slothy:reads=[batch_word43,batch_word44,batch_word45]
    ldr q<block2>, [x<slot2_3>, #76] // @slothy:reads=[batch_word45,batch_word46,batch_word47]
    tbl v<digit>.16b, {v<block0>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<v0>.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block1>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<v1>.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block2>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<v2>.16b, v<digit>.16b, v30.16b
    shl v<scratch30>.4s, v30.4s, #2
    sub v<neg_u>.4s, v<scratch30>.4s, v23.4s
    add v<sum>.4s, v<b0>.4s, v<v0>.4s
    sub v<diff>.4s, v<scratch30>.4s, v<b0>.4s
    add v<diff>.4s, v<diff>.4s, v<v0>.4s
    zip1 v<bank26>.4s, v<neg_u>.4s, v20.4s
    zip1 v<bank27>.4s, v<sum>.4s, v<diff>.4s
    ext v<bank14>.16b, v<bank27>.16b, v<bank27>.16b, #8
    zip2 v<ga1>.4s, v<neg_u>.4s, v20.4s
    zip2 v<scratch28>.4s, v<sum>.4s, v<diff>.4s
    ext v<bank15>.16b, v<scratch28>.16b, v<scratch28>.16b, #8
    sub v<neg_u>.4s, v<scratch30>.4s, v24.4s
    add v<sum>.4s, v<b1>.4s, v<v1>.4s
    sub v<diff>.4s, v<scratch30>.4s, v<b1>.4s
    add v<diff>.4s, v<diff>.4s, v<v1>.4s
    zip1 v<ga2>.4s, v<neg_u>.4s, v21.4s
    zip1 v<scratch29>.4s, v<sum>.4s, v<diff>.4s
    ext v<bank16>.16b, v<scratch29>.16b, v<scratch29>.16b, #8
    zip2 v<ga3>.4s, v<neg_u>.4s, v21.4s
    zip2 v<scratch30>.4s, v<sum>.4s, v<diff>.4s
    ext v<bank17>.16b, v<scratch30>.16b, v<scratch30>.16b, #8
    sub v<neg_u>.4s, v31.4s, v25.4s
    add v<sum>.4s, v<b2>.4s, v<v2>.4s
    sub v<diff>.4s, v31.4s, v<b2>.4s
    add v<diff>.4s, v<diff>.4s, v<v2>.4s
    zip1 v<ga4>.4s, v<neg_u>.4s, v22.4s
    zip1 v<gb4>.4s, v<sum>.4s, v<diff>.4s
    ext v<bank18>.16b, v<gb4>.16b, v<gb4>.16b, #8
    zip2 v<ga5>.4s, v<neg_u>.4s, v22.4s
    zip2 v<gb5>.4s, v<sum>.4s, v<diff>.4s
    ext v<bank19>.16b, v<gb5>.16b, v<gb5>.16b, #8
    ldp x<scalar_real0>, x<scalar_real1>, [x1, #288] // @slothy:reads=[batch_word36,batch_word37]
    ldp x<scalar_real2>, x<scalar_real3>, [x1, #304] // @slothy:reads=[batch_word38,batch_word39]
    ldp x<scalar_real4>, x<scalar_real5>, [x1, #320] // @slothy:reads=[batch_word40,batch_word41]
    ldp x<scalar_imag0>, x<scalar_imag1>, [x1, #336] // @slothy:reads=[batch_word42,batch_word43]
    ldp x<scalar_imag2>, x<scalar_imag3>, [x1, #352] // @slothy:reads=[batch_word44,batch_word45]
    ldp x<scalar_imag4>, x<scalar_imag5>, [x1, #368] // @slothy:reads=[batch_word46,batch_word47]
    adds x<ai0>, x<scalar_real0>, x<scalar_imag0>
    adcs x<ai1>, x<scalar_real1>, x<scalar_imag1>
    adcs x<ai2>, x<scalar_real2>, x<scalar_imag2>
    adcs x<ai3>, x<scalar_real3>, x<scalar_imag3>
    adcs x<ai4>, x<scalar_real4>, x<scalar_imag4>
    adc x<ai5>, x<scalar_real5>, x<scalar_imag5>
    ldp x<bd0>, x<bd1>, [x2, #288] // @slothy:reads=[batch_word36,batch_word37]
    ldp x<bd2>, x<bd3>, [x2, #304] // @slothy:reads=[batch_word38,batch_word39]
    ldp x<bd4>, x<bd5>, [x2, #320] // @slothy:reads=[batch_word40,batch_word41]
    umull v<scratch31>.2d, v<bank26>.2s, v<bank27>.2s
    orr v20.16b, v<scratch31>.16b, v<scratch31>.16b
    adds x<da0>, x<ai0>, x<ai3>
    umull2 v<acc1>.2d, v<bank26>.4s, v<bank14>.4s
    umlal v<acc1>.2d, v<bank26>.2s, v<bank14>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v20.2d, v<acc1>.2d, #28
    adcs x<da1>, x<ai1>, x<ai4>
    adcs x<da2>, x<ai2>, x<ai5>
    csetm x<borrow_a>, cs
    adds x<db0>, x<bd0>, x<bd3>
    umull v<scratch31>.2d, v<ga1>.2s, v<bank27>.2s
    umlal2 v<scratch31>.2d, v<bank26>.4s, v<bank27>.4s
    umlal v<scratch31>.2d, v<bank26>.2s, v<scratch28>.2s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v20.2d, v<scratch31>.2d, #56
    ushr v21.2d, v<scratch31>.2d, #8
    adcs x<db1>, x<bd1>, x<bd4>
    adcs x<db2>, x<bd2>, x<bd5>
    csetm x<borrow_b>, cs
    and x<masked_a>, x<db0>, x<borrow_a>
    and x<masked_b>, x<da0>, x<borrow_b>
    umull2 v<acc1>.2d, v<ga1>.4s, v<bank14>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<bank14>.2s
    umlal2 v<acc1>.2d, v<bank26>.4s, v<bank15>.4s
    umlal v<acc1>.2d, v<bank26>.2s, v<bank15>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v21.2d, v<acc1>.2d, #20
    cmp x0, x0
    adcs x<correction>, x<masked_a>, x<masked_b>
    fmov d<bank12>, x<correction>
    and x<masked_a>, x<db1>, x<borrow_a>
    and x<masked_b>, x<da1>, x<borrow_b>
    umull v<scratch31>.2d, v<ga2>.2s, v<bank27>.2s
    umlal2 v<scratch31>.2d, v<ga1>.4s, v<bank27>.4s
    umlal v<scratch31>.2d, v<ga1>.2s, v<scratch28>.2s
    umlal2 v<scratch31>.2d, v<bank26>.4s, v<scratch28>.4s
    umlal v<scratch31>.2d, v<bank26>.2s, v<scratch29>.2s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v21.2d, v<scratch31>.2d, #48
    ushr v22.2d, v<scratch31>.2d, #16
    adcs x<correction>, x<masked_a>, x<masked_b>
    ins v<bank12>.d[1], x<correction>
    and x<masked_a>, x<db2>, x<borrow_a>
    and x<masked_b>, x<da2>, x<borrow_b>
    adc x30, x<masked_a>, x<masked_b>
    subs x<leaf_da>, x<ai1>, x<ai0>
    umull2 v<acc1>.2d, v<ga2>.4s, v<bank14>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<bank14>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<bank15>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<bank15>.2s
    umlal2 v<acc1>.2d, v<bank26>.4s, v<bank16>.4s
    umlal v<acc1>.2d, v<bank26>.2s, v<bank16>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v22.2d, v<acc1>.2d, #12
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<bd1>, x<bd0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umull v<scratch31>.2d, v<ga3>.2s, v<bank27>.2s
    umlal2 v<scratch31>.2d, v<ga2>.4s, v<bank27>.4s
    umlal v<scratch31>.2d, v<ga2>.2s, v<scratch28>.2s
    umlal2 v<scratch31>.2d, v<ga1>.4s, v<scratch28>.4s
    umlal v<scratch31>.2d, v<ga1>.2s, v<scratch29>.2s
    umlal2 v<scratch31>.2d, v<bank26>.4s, v<scratch29>.4s
    umlal v<scratch31>.2d, v<bank26>.2s, v<scratch30>.2s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v22.2d, v<scratch31>.2d, #40
    ushr v23.2d, v<scratch31>.2d, #24
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product0>, x<ai0>, x<bd0>
    umulh x<product1>, x<ai0>, x<bd0>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    umull2 v<acc1>.2d, v<ga3>.4s, v<bank14>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<bank14>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<bank15>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<bank15>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<bank16>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<bank16>.2s
    umlal2 v<acc1>.2d, v<bank26>.4s, v<bank17>.4s
    umlal v<acc1>.2d, v<bank26>.2s, v<bank17>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v23.2d, v<acc1>.2d, #4
    mul x<product2>, x<ai1>, x<bd1>
    umulh x<product3>, x<ai1>, x<bd1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product2>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product3>
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x<product1>, x<product1>, x<leaf_cross0>
    adcs x<product2>, x<product2>, x<leaf_cross1>
    adc x<product3>, x<product3>, x<leaf_cross2>
    umull v<scratch31>.2d, v<ga4>.2s, v<bank27>.2s
    umlal2 v<scratch31>.2d, v<ga3>.4s, v<bank27>.4s
    umlal v<scratch31>.2d, v<ga3>.2s, v<scratch28>.2s
    umlal2 v<scratch31>.2d, v<ga2>.4s, v<scratch28>.4s
    umlal v<scratch31>.2d, v<ga2>.2s, v<scratch29>.2s
    umlal2 v<scratch31>.2d, v<ga1>.4s, v<scratch29>.4s
    umlal v<scratch31>.2d, v<ga1>.2s, v<scratch30>.2s
    umlal2 v<scratch31>.2d, v<bank26>.4s, v<scratch30>.4s
    umlal v<scratch31>.2d, v<bank26>.2s, v<gb4>.2s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v23.2d, v<scratch31>.2d, #32
    mul x<leaf_lo>, x<ai0>, x<bd2>
    umulh x<leaf_carry>, x<ai0>, x<bd2>
    mul x<leaf_mid>, x<ai1>, x<bd2>
    umulh x<leaf_hi>, x<ai1>, x<bd2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adc x<product4>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<bd0>, x<ai2>
    umull2 v<acc1>.2d, v<ga4>.4s, v<bank14>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<bank14>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<bank15>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<bank15>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<bank16>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<bank16>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<bank17>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<bank17>.2s
    umlal2 v<acc1>.2d, v<bank26>.4s, v<bank18>.4s
    umlal v<acc1>.2d, v<bank26>.2s, v<bank18>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v23.2d, v<acc1>.2d, #60
    ushr v24.2d, v<acc1>.2d, #4
    umulh x<leaf_carry>, x<bd0>, x<ai2>
    mul x<leaf_mid>, x<bd1>, x<ai2>
    umulh x<leaf_hi>, x<bd1>, x<ai2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adcs x<product4>, x<product4>, x<leaf_hi>
    adc x<product5>, xzr, xzr
    mul x<leaf_lo>, x<ai2>, x<bd2>
    umulh x<leaf_hi>, x<ai2>, x<bd2>
    umull v<scratch31>.2d, v<ga5>.2s, v<bank27>.2s
    umlal2 v<scratch31>.2d, v<ga4>.4s, v<bank27>.4s
    umlal v<scratch31>.2d, v<ga4>.2s, v<scratch28>.2s
    umlal2 v<scratch31>.2d, v<ga3>.4s, v<scratch28>.4s
    umlal v<scratch31>.2d, v<ga3>.2s, v<scratch29>.2s
    umlal2 v<scratch31>.2d, v<ga2>.4s, v<scratch29>.4s
    umlal v<scratch31>.2d, v<ga2>.2s, v<scratch30>.2s
    umlal2 v<scratch31>.2d, v<ga1>.4s, v<scratch30>.4s
    umlal v<scratch31>.2d, v<ga1>.2s, v<gb4>.2s
    umlal2 v<scratch31>.2d, v<bank26>.4s, v<gb4>.4s
    umlal v<scratch31>.2d, v<bank26>.2s, v<gb5>.2s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v24.2d, v<scratch31>.2d, #24
    adds x<product4>, x<product4>, x<leaf_lo>
    adc x<product5>, x<product5>, x<leaf_hi>
    subs x<leaf_da>, x<ai4>, x<ai3>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<bd4>, x<bd3>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    umull2 v<acc1>.2d, v<ga5>.4s, v<bank14>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<bank14>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<bank15>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<bank15>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<bank16>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<bank16>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<bank17>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<bank17>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<bank18>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<bank18>.2s
    umlal2 v<acc1>.2d, v<bank26>.4s, v<bank19>.4s
    umlal v<acc1>.2d, v<bank26>.2s, v<bank19>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v24.2d, v<acc1>.2d, #52
    ushr v25.2d, v<acc1>.2d, #12
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product6>, x<ai3>, x<bd3>
    umulh x<product7>, x<ai3>, x<bd3>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product6>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product7>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<product8>, x<ai4>, x<bd4>
    umulh x<product9>, x<ai4>, x<bd4>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product8>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product9>
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    umull2 v<scratch31>.2d, v<ga5>.4s, v<bank27>.4s
    umlal v<scratch31>.2d, v<ga5>.2s, v<scratch28>.2s
    umlal2 v<scratch31>.2d, v<ga4>.4s, v<scratch28>.4s
    umlal v<scratch31>.2d, v<ga4>.2s, v<scratch29>.2s
    umlal2 v<scratch31>.2d, v<ga3>.4s, v<scratch29>.4s
    umlal v<scratch31>.2d, v<ga3>.2s, v<scratch30>.2s
    umlal2 v<scratch31>.2d, v<ga2>.4s, v<scratch30>.4s
    umlal v<scratch31>.2d, v<ga2>.2s, v<gb4>.2s
    umlal2 v<scratch31>.2d, v<ga1>.4s, v<gb4>.4s
    umlal v<scratch31>.2d, v<ga1>.2s, v<gb5>.2s
    umlal2 v<scratch31>.2d, v<bank26>.4s, v<gb5>.4s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v25.2d, v<scratch31>.2d, #16
    adds x<product7>, x<product7>, x<leaf_cross0>
    adcs x<product8>, x<product8>, x<leaf_cross1>
    adc x<product9>, x<product9>, x<leaf_cross2>
    mul x<leaf_lo>, x<ai3>, x<bd5>
    umulh x<leaf_carry>, x<ai3>, x<bd5>
    mul x<leaf_mid>, x<ai4>, x<bd5>
    umulh x<leaf_hi>, x<ai4>, x<bd5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, xzr
    umull2 v<acc1>.2d, v<ga5>.4s, v<bank15>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<bank15>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<bank16>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<bank16>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<bank17>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<bank17>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<bank18>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<bank18>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<bank19>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<bank19>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v25.2d, v<acc1>.2d, #44
    ushr v<bank26>.2d, v<acc1>.2d, #20
    movi v<bank15>.4s, #48
    movi v<bank14>.2d, #0xffffffff
    uzp1 v<even>.4s, v20.4s, v21.4s
    uzp2 v<odd>.4s, v20.4s, v21.4s
    and v20.16b, v25.16b, v<bank14>.16b
    ushr v<carry0>.2d, v25.2d, #32
    umlal v20.2d, v<even>.2s, v<bank15>.2s
    umlal v<carry0>.2d, v<odd>.2s, v<bank15>.2s
    usra v<carry0>.2d, v20.2d, #32
    sli v20.2d, v<carry0>.2d, #32
    mul x<leaf_lo>, x<bd3>, x<ai5>
    umulh x<leaf_carry>, x<bd3>, x<ai5>
    mul x<leaf_mid>, x<bd4>, x<ai5>
    umulh x<leaf_hi>, x<bd4>, x<ai5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, x<product10>
    madd x<product10>, x<ai5>, x<bd5>, x<product10>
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
    umull2 v<scratch31>.2d, v<ga5>.4s, v<scratch28>.4s
    umlal v<scratch31>.2d, v<ga5>.2s, v<scratch29>.2s
    umlal2 v<scratch31>.2d, v<ga4>.4s, v<scratch29>.4s
    umlal v<scratch31>.2d, v<ga4>.2s, v<scratch30>.2s
    umlal2 v<scratch31>.2d, v<ga3>.4s, v<scratch30>.4s
    umlal v<scratch31>.2d, v<ga3>.2s, v<gb4>.2s
    umlal2 v<scratch31>.2d, v<ga2>.4s, v<gb4>.4s
    umlal v<scratch31>.2d, v<ga2>.2s, v<gb5>.2s
    umlal2 v<scratch31>.2d, v<ga1>.4s, v<gb5>.4s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v<bank26>.2d, v<scratch31>.2d, #8
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<middle0>, x<da0>, x<db0>
    umulh x<middle1>, x<da0>, x<db0>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<middle0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<middle1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<middle2>, x<da1>, x<db1>
    umulh x<middle3>, x<da1>, x<db1>
    umull2 v<acc1>.2d, v<ga5>.4s, v<bank16>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<bank16>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<bank17>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<bank17>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<bank18>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<bank18>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<bank19>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<bank19>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v<bank26>.2d, v<acc1>.2d, #36
    and v21.16b, v<bank26>.16b, v<bank14>.16b
    ushr v<carry1>.2d, v<bank26>.2d, #32
    umlal2 v21.2d, v<even>.4s, v<bank15>.4s
    umlal2 v<carry1>.2d, v<odd>.4s, v<bank15>.4s
    usra v21.2d, v<carry0>.2d, #32
    usra v<carry1>.2d, v21.2d, #32
    sli v21.2d, v<carry1>.2d, #32
    adds x<leaf_cross0>, x<leaf_cross0>, x<middle2>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<middle3>
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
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
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    adc x<middle4>, x<leaf_hi>, xzr
    umull2 v<scratch31>.2d, v<ga5>.4s, v<scratch29>.4s
    umlal v<scratch31>.2d, v<ga5>.2s, v<scratch30>.2s
    umlal2 v<scratch31>.2d, v<ga4>.4s, v<scratch30>.4s
    umlal v<scratch31>.2d, v<ga4>.2s, v<gb4>.2s
    umlal2 v<scratch31>.2d, v<ga3>.4s, v<gb4>.4s
    umlal v<scratch31>.2d, v<ga3>.2s, v<gb5>.2s
    umlal2 v<scratch31>.2d, v<ga2>.4s, v<gb5>.4s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    orr v<bank27>.16b, v<scratch31>.16b, v<scratch31>.16b
    mul x<leaf_lo>, x<db0>, x<da2>
    umulh x<leaf_carry>, x<db0>, x<da2>
    mul x<leaf_mid>, x<db1>, x<da2>
    umulh x<leaf_hi>, x<db1>, x<da2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    umull2 v<acc1>.2d, v<ga5>.4s, v<bank17>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<bank17>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<bank18>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<bank18>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<bank19>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<bank19>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v<bank27>.2d, v<acc1>.2d, #28
    adcs x<middle4>, x<middle4>, x<leaf_hi>
    adc x<middle5>, xzr, xzr
    mul x<leaf_lo>, x<da2>, x<db2>
    umulh x<leaf_hi>, x<da2>, x<db2>
    adds x<middle4>, x<middle4>, x<leaf_lo>
    adc x<middle5>, x<middle5>, x<leaf_hi>
    subs x<middle0>, x<middle0>, x<product0>
    umull2 v<scratch31>.2d, v<ga5>.4s, v<scratch30>.4s
    umlal v<scratch31>.2d, v<ga5>.2s, v<gb4>.2s
    umlal2 v<scratch31>.2d, v<ga4>.4s, v<gb4>.4s
    umlal v<scratch31>.2d, v<ga4>.2s, v<gb5>.2s
    umlal2 v<scratch31>.2d, v<ga3>.4s, v<gb5>.4s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v<bank27>.2d, v<scratch31>.2d, #56
    ushr v<scratch28>.2d, v<scratch31>.2d, #8
    uzp1 v<even>.4s, v22.4s, v23.4s
    uzp2 v<odd>.4s, v22.4s, v23.4s
    and v22.16b, v<bank27>.16b, v<bank14>.16b
    ushr v<carry0>.2d, v<bank27>.2d, #32
    umlal v22.2d, v<even>.2s, v<bank15>.2s
    umlal v<carry0>.2d, v<odd>.2s, v<bank15>.2s
    usra v22.2d, v<carry1>.2d, #32
    usra v<carry0>.2d, v22.2d, #32
    sli v22.2d, v<carry0>.2d, #32
    sbcs x<middle1>, x<middle1>, x<product1>
    sbcs x<middle2>, x<middle2>, x<product2>
    sbcs x<middle3>, x<middle3>, x<product3>
    sbcs x<middle4>, x<middle4>, x<product4>
    sbc x<middle5>, x<middle5>, x<product5>
    subs x<middle0>, x<middle0>, x<product6>
    sbcs x<middle1>, x<middle1>, x<product7>
    sbcs x<middle2>, x<middle2>, x<product8>
    sbcs x<middle3>, x<middle3>, x<product9>
    sbcs x<middle4>, x<middle4>, x<product10>
    sbc x<middle5>, x<middle5>, xzr
    umov x<correction>, v<bank12>.d[0]
    adds x<middle3>, x<middle3>, x<correction>
    umov x<correction>, v<bank12>.d[1]
    umull2 v<acc1>.2d, v<ga5>.4s, v<bank18>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<bank18>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<bank19>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<bank19>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v<scratch28>.2d, v<acc1>.2d, #20
    adcs x<middle4>, x<middle4>, x<correction>
    adc x<middle5>, x<middle5>, x30
    adds x<product3>, x<product3>, x<middle0>
    adcs x<product4>, x<product4>, x<middle1>
    adcs x<product5>, x<product5>, x<middle2>
    umull2 v<scratch31>.2d, v<ga5>.4s, v<gb4>.4s
    umlal v<scratch31>.2d, v<ga5>.2s, v<gb5>.2s
    umlal2 v<scratch31>.2d, v<ga4>.4s, v<gb5>.4s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v<scratch28>.2d, v<scratch31>.2d, #48
    ushr v<scratch29>.2d, v<scratch31>.2d, #16
    and v23.16b, v<scratch28>.16b, v<bank14>.16b
    ushr v<carry1>.2d, v<scratch28>.2d, #32
    umlal2 v23.2d, v<even>.4s, v<bank15>.4s
    umlal2 v<carry1>.2d, v<odd>.4s, v<bank15>.4s
    usra v23.2d, v<carry0>.2d, #32
    usra v<carry1>.2d, v23.2d, #32
    sli v23.2d, v<carry1>.2d, #32
    adcs x<product6>, x<product6>, x<middle3>
    adcs x<product7>, x<product7>, x<middle4>
    adcs x<product8>, x<product8>, x<middle5>
    adcs x<product9>, x<product9>, xzr
    adc x<product10>, x<product10>, xzr
    mov x<modulus_top_plus_one>, #48
    mul x<fold_part>, x<product0>, x<modulus_top_plus_one>
    adds x<product5>, x<product5>, x<fold_part>
    mul x<fold_part>, x<product1>, x<modulus_top_plus_one>
    adcs x<product6>, x<product6>, x<fold_part>
    mul x<fold_part>, x<product2>, x<modulus_top_plus_one>
    umull2 v<acc1>.2d, v<ga5>.4s, v<bank19>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<bank19>.2s
    usra v<acc1>.2d, v<scratch31>.2d, #28
    sli v<scratch29>.2d, v<acc1>.2d, #12
    adcs x<product7>, x<product7>, x<fold_part>
    mul x<fold_part>, x<product3>, x<modulus_top_plus_one>
    adcs x<product8>, x<product8>, x<fold_part>
    umull2 v<scratch31>.2d, v<ga5>.4s, v<gb5>.4s
    usra v<scratch31>.2d, v<acc1>.2d, #28
    sli v<scratch29>.2d, v<scratch31>.2d, #40
    ushr v<scratch30>.2d, v<scratch31>.2d, #24
    uzp1 v<even>.4s, v24.4s, v24.4s
    uzp2 v<odd>.4s, v24.4s, v24.4s
    and v24.16b, v<scratch29>.16b, v<bank14>.16b
    ushr v<carry0>.2d, v<scratch29>.2d, #32
    umlal v24.2d, v<even>.2s, v<bank15>.2s
    umlal v<carry0>.2d, v<odd>.2s, v<bank15>.2s
    usra v24.2d, v<carry1>.2d, #32
    usra v<carry0>.2d, v24.2d, #32
    sli v24.2d, v<carry0>.2d, #32
    usra v<scratch30>.2d, v<carry0>.2d, #32
    mul x<fold_part>, x<product4>, x<modulus_top_plus_one>
    adcs x<product9>, x<product9>, x<fold_part>
    adc x<product10>, x<product10>, xzr
    umulh x<fold_part>, x<product0>, x<modulus_top_plus_one>
    adds x<product6>, x<product6>, x<fold_part>
    umulh x<fold_part>, x<product1>, x<modulus_top_plus_one>
    adcs x<product7>, x<product7>, x<fold_part>
    umulh x<fold_part>, x<product2>, x<modulus_top_plus_one>
    adcs x<product8>, x<product8>, x<fold_part>
    umulh x<fold_part>, x<product3>, x<modulus_top_plus_one>
    adcs x<product9>, x<product9>, x<fold_part>
    umulh x<fold_part>, x<product4>, x<modulus_top_plus_one>
    adc x<product10>, x<product10>, x<fold_part>
    umov x<term>, v20.d[0]
    adds x<total0>, x<product5>, x<term>
    umov x<term>, v21.d[0]
    adcs x<total1>, x<product6>, x<term>
    umov x<term>, v22.d[0]
    adcs x<total2>, x<product7>, x<term>
    umov x<term>, v23.d[0]
    adcs x<total3>, x<product8>, x<term>
    umov x<term>, v24.d[0]
    adcs x<total4>, x<product9>, x<term>
    umov x<term>, v<scratch30>.d[0]
    adc x<total5>, x<product10>, x<term>
    mul x<fold_part>, x<total0>, x<modulus_top_plus_one>
    umulh x<fold_top>, x<total0>, x<modulus_top_plus_one>
    adds x<total5>, x<total5>, x<fold_part>
    adc x<fold_top>, x<fold_top>, xzr

    // If S >= 48*2^320, subtract 48*2^320. Otherwise restore X = S-1.
    cmp x<fold_top>, #48
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    sbcs x<total1>, x<total1>, xzr
    sbcs x<total2>, x<total2>, xzr
    sbcs x<total3>, x<total3>, xzr
    sbcs x<total4>, x<total4>, xzr
    sbcs x<total5>, x<total5>, xzr
    sbc x<fold_top>, x<fold_top>, xzr
    sub x<fold_top>, x<fold_top>, x<top_correction>
    stp x<total1>, x<total2>, [x0, #288] // @slothy:writes=[batch_word36,batch_word37]
    stp x<total3>, x<total4>, [x0, #304] // @slothy:writes=[batch_word38,batch_word39]
    stp x<total5>, x<fold_top>, [x0, #320] // @slothy:writes=[batch_word40,batch_word41]
    umov x<term>, v20.d[1]
    adds x<total0>, x<product5>, x<term>
    umov x<term>, v21.d[1]
    adcs x<total1>, x<product6>, x<term>
    umov x<term>, v22.d[1]
    adcs x<total2>, x<product7>, x<term>
    umov x<term>, v23.d[1]
    adcs x<total3>, x<product8>, x<term>
    umov x<term>, v24.d[1]
    adcs x<total4>, x<product9>, x<term>
    umov x<term>, v<scratch30>.d[1]
    adc x<total5>, x<product10>, x<term>
    mul x<fold_part>, x<total0>, x<modulus_top_plus_one>
    umulh x<fold_top>, x<total0>, x<modulus_top_plus_one>
    adds x<total5>, x<total5>, x<fold_part>
    adc x<fold_top>, x<fold_top>, xzr

    // If S >= 48*2^320, subtract 48*2^320. Otherwise restore X = S-1.
    cmp x<fold_top>, #48
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    sbcs x<total1>, x<total1>, xzr
    sbcs x<total2>, x<total2>, xzr
    sbcs x<total3>, x<total3>, xzr
    sbcs x<total4>, x<total4>, xzr
    sbcs x<total5>, x<total5>, xzr
    sbc x<fold_top>, x<fold_top>, xzr
    sub x<fold_top>, x<fold_top>, x<top_correction>
    stp x<total1>, x<total2>, [x0, #336] // @slothy:writes=[batch_word42,batch_word43]
    stp x<total3>, x<total4>, [x0, #352] // @slothy:writes=[batch_word44,batch_word45]
    stp x<total5>, x<fold_top>, [x0, #368] // @slothy:writes=[batch_word46,batch_word47]
slothy_zone3_end:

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
.size fe3t2p324m1_xp2a1_montmul4_ulazy2p_ucano, .-fe3t2p324m1_xp2a1_montmul4_ulazy2p_ucano
.section .rodata
.p2align 6
.Lmont_controls28:
.quad 0x0605040303020100, 0x0d0c0b0a0a090807
.quad 0xfffffffc00000000, 0xfffffffc00000000
.quad 0x0fffffff0fffffff, 0x0fffffff0fffffff
.quad 0x3ffffffc3ffffffc, 0x000bfffc3ffffffc
.section .note.GNU-stack,"",%progbits
