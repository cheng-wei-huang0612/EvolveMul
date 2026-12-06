// @id: gf_fp2_3t2p324m1_xp2a1_montmul_ulazy_ucano__14
// @tags: fp2, montgomery, neon, lazy-input, canonical-output, fmov-pack, fold160
// @parent: gf_fp2_3t2p324m1_xp2a1_montmul_ulazy_ucano__11
// @note: Split the scalar product at bit 160 and forward its central carry into the bit-320 fold.

// x0 = out, x1 = a, x2 = b. Each buffer holds one Fp2 element. Each coefficient uses six 64-bit words. Inputs are below 2p, outputs are canonical, and R = 2^384.
.text
.p2align 6
.global fe3t2p324m1_xp2a1_montmul_ulazy_ucano
.type fe3t2p324m1_xp2a1_montmul_ulazy_ucano, %function
fe3t2p324m1_xp2a1_montmul_ulazy_ucano:
    stp x19, x20, [sp, #-128]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp d8, d9, [sp, #64]
    stp d10, d11, [sp, #80]
    stp d12, d13, [sp, #96]
    stp d14, d15, [sp, #112]
    adrp x3, .Lmont_controls28
    add x3, x3, :lo12:.Lmont_controls28
    ldp q28, q29, [x3]
    ldp q30, q31, [x3, #32]
slothy_zone0_begin:
    ldr q<block0>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr q<block1>, [x1, #14] // @slothy:reads=[field_buffers]
    ldr q<block2>, [x1, #28] // @slothy:reads=[field_buffers]
    tbl v<digit>.16b, {v<block0>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v20.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block1>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v21.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block2>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v22.16b, v<digit>.16b, v30.16b
    ldr q<block0>, [x1, #48] // @slothy:reads=[field_buffers]
    ldr q<block1>, [x1, #62] // @slothy:reads=[field_buffers]
    ldr q<block2>, [x1, #76] // @slothy:reads=[field_buffers]
    tbl v<digit>.16b, {v<block0>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v23.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block1>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v24.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block2>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v25.16b, v<digit>.16b, v30.16b
    ldr q<block0>, [x2, #0] // @slothy:reads=[field_buffers]
    ldr q<block1>, [x2, #14] // @slothy:reads=[field_buffers]
    ldr q<block2>, [x2, #28] // @slothy:reads=[field_buffers]
    tbl v<digit>.16b, {v<block0>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<b0>.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block1>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<b1>.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block2>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<b2>.16b, v<digit>.16b, v30.16b
    ldr q<block0>, [x2, #48] // @slothy:reads=[field_buffers]
    ldr q<block1>, [x2, #62] // @slothy:reads=[field_buffers]
    ldr q<block2>, [x2, #76] // @slothy:reads=[field_buffers]
    tbl v<digit>.16b, {v<block0>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<v0>.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block1>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<v1>.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block2>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<v2>.16b, v<digit>.16b, v30.16b
    shl v30.4s, v30.4s, #2
    sub v<neg_u>.4s, v30.4s, v23.4s
    add v<sum>.4s, v<b0>.4s, v<v0>.4s
    sub v<diff>.4s, v30.4s, v<b0>.4s
    add v<diff>.4s, v<diff>.4s, v<v0>.4s
    zip1 v26.4s, v<neg_u>.4s, v20.4s
    zip1 v27.4s, v<sum>.4s, v<diff>.4s
    ext v14.16b, v27.16b, v27.16b, #8
    zip2 v<ga1>.4s, v<neg_u>.4s, v20.4s
    zip2 v28.4s, v<sum>.4s, v<diff>.4s
    ext v15.16b, v28.16b, v28.16b, #8
    sub v<neg_u>.4s, v30.4s, v24.4s
    add v<sum>.4s, v<b1>.4s, v<v1>.4s
    sub v<diff>.4s, v30.4s, v<b1>.4s
    add v<diff>.4s, v<diff>.4s, v<v1>.4s
    zip1 v<ga2>.4s, v<neg_u>.4s, v21.4s
    zip1 v29.4s, v<sum>.4s, v<diff>.4s
    ext v16.16b, v29.16b, v29.16b, #8
    zip2 v<ga3>.4s, v<neg_u>.4s, v21.4s
    zip2 v30.4s, v<sum>.4s, v<diff>.4s
    ext v17.16b, v30.16b, v30.16b, #8
    sub v<neg_u>.4s, v31.4s, v25.4s
    add v<sum>.4s, v<b2>.4s, v<v2>.4s
    sub v<diff>.4s, v31.4s, v<b2>.4s
    add v<diff>.4s, v<diff>.4s, v<v2>.4s
    zip1 v<ga4>.4s, v<neg_u>.4s, v22.4s
    zip1 v<gb4>.4s, v<sum>.4s, v<diff>.4s
    ext v18.16b, v<gb4>.16b, v<gb4>.16b, #8
    zip2 v<ga5>.4s, v<neg_u>.4s, v22.4s
    zip2 v<gb5>.4s, v<sum>.4s, v<diff>.4s
    ext v19.16b, v<gb5>.16b, v<gb5>.16b, #8
    ldp x<scalar_real0>, x<scalar_real1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<scalar_real2>, x<scalar_real3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<scalar_real4>, x<scalar_real5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<scalar_imag0>, x<scalar_imag1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<scalar_imag2>, x<scalar_imag3>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<scalar_imag4>, x<scalar_imag5>, [x1, #80] // @slothy:reads=[field_buffers]
    adds x<ai0>, x<scalar_real0>, x<scalar_imag0>
    adcs x<ai1>, x<scalar_real1>, x<scalar_imag1>
    adcs x<ai2>, x<scalar_real2>, x<scalar_imag2>
    adcs x<ai3>, x<scalar_real3>, x<scalar_imag3>
    adcs x<ai4>, x<scalar_real4>, x<scalar_imag4>
    adc x<ai5>, x<scalar_real5>, x<scalar_imag5>
    ldp x<bd0>, x<bd1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<bd2>, x<bd3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<bd4>, x<bd5>, [x2, #32] // @slothy:reads=[field_buffers]
    umull v31.2d, v26.2s, v27.2s
    orr v20.16b, v31.16b, v31.16b
    and x<left_lo32>, x<ai2>, #0xffffffff
    umull2 v<acc1>.2d, v26.4s, v14.4s
    umlal v<acc1>.2d, v26.2s, v14.2s
    usra v<acc1>.2d, v31.2d, #28
    sli v20.2d, v<acc1>.2d, #28
    extr x<left_hi0>, x<ai3>, x<ai2>, #32
    extr x<left_hi1>, x<ai4>, x<ai3>, #32
    extr x<left_hi2>, x<ai5>, x<ai4>, #32
    umull v31.2d, v<ga1>.2s, v27.2s
    umlal2 v31.2d, v26.4s, v27.4s
    umlal v31.2d, v26.2s, v28.2s
    usra v31.2d, v<acc1>.2d, #28
    sli v20.2d, v31.2d, #56
    ushr v21.2d, v31.2d, #8
    adds x<left_sum0>, x<ai0>, x<left_hi0>
    adcs x<left_sum1>, x<ai1>, x<left_hi1>
    adc x<left_sum2>, x<left_lo32>, x<left_hi2>
    and x<right_lo32>, x<bd2>, #0xffffffff
    extr x<right_hi0>, x<bd3>, x<bd2>, #32
    umull2 v<acc1>.2d, v<ga1>.4s, v14.4s
    umlal v<acc1>.2d, v<ga1>.2s, v14.2s
    umlal2 v<acc1>.2d, v26.4s, v15.4s
    umlal v<acc1>.2d, v26.2s, v15.2s
    usra v<acc1>.2d, v31.2d, #28
    sli v21.2d, v<acc1>.2d, #20
    extr x<right_hi1>, x<bd4>, x<bd3>, #32
    extr x<right_hi2>, x<bd5>, x<bd4>, #32
    adds x<right_sum0>, x<bd0>, x<right_hi0>
    adcs x<right_sum1>, x<bd1>, x<right_hi1>
    umull v31.2d, v<ga2>.2s, v27.2s
    umlal2 v31.2d, v<ga1>.4s, v27.4s
    umlal v31.2d, v<ga1>.2s, v28.2s
    umlal2 v31.2d, v26.4s, v28.4s
    umlal v31.2d, v26.2s, v29.2s
    usra v31.2d, v<acc1>.2d, #28
    sli v21.2d, v31.2d, #48
    ushr v22.2d, v31.2d, #16
    adc x<right_sum2>, x<right_lo32>, x<right_hi2>

    // Product row 0, shifted by 0 bits.
    mul x1, x<ai0>, x<bd0>
    umulh x<row_high0>, x<ai0>, x<bd0>
    mul x2, x<ai0>, x<bd1>
    umull2 v<acc1>.2d, v<ga2>.4s, v14.4s
    umlal v<acc1>.2d, v<ga2>.2s, v14.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v15.4s
    umlal v<acc1>.2d, v<ga1>.2s, v15.2s
    umlal2 v<acc1>.2d, v26.4s, v16.4s
    umlal v<acc1>.2d, v26.2s, v16.2s
    usra v<acc1>.2d, v31.2d, #28
    sli v22.2d, v<acc1>.2d, #12
    umulh x<row_high1>, x<ai0>, x<bd1>
    mul x<product2>, x<ai0>, x<right_lo32>
    umulh x<row_high2>, x<ai0>, x<right_lo32>
    adds x2, x2, x<row_high0>
    adcs x<product2>, x<product2>, x<row_high1>
    adc x<product3>, x<row_high2>, xzr
    umull v31.2d, v<ga3>.2s, v27.2s
    umlal2 v31.2d, v<ga2>.4s, v27.4s
    umlal v31.2d, v<ga2>.2s, v28.2s
    umlal2 v31.2d, v<ga1>.4s, v28.4s
    umlal v31.2d, v<ga1>.2s, v29.2s
    umlal2 v31.2d, v26.4s, v29.4s
    umlal v31.2d, v26.2s, v30.2s
    usra v31.2d, v<acc1>.2d, #28
    sli v22.2d, v31.2d, #40
    ushr v23.2d, v31.2d, #24

    // Product row 1, shifted by 64 bits.
    mul x<row_low>, x<ai1>, x<bd0>
    umulh x<row_high0>, x<ai1>, x<bd0>
    adds x2, x2, x<row_low>
    mul x<row_low>, x<ai1>, x<bd1>
    umulh x<row_high1>, x<ai1>, x<bd1>
    adcs x<product2>, x<product2>, x<row_low>
    umull2 v<acc1>.2d, v<ga3>.4s, v14.4s
    umlal v<acc1>.2d, v<ga3>.2s, v14.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v15.4s
    umlal v<acc1>.2d, v<ga2>.2s, v15.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v16.4s
    umlal v<acc1>.2d, v<ga1>.2s, v16.2s
    umlal2 v<acc1>.2d, v26.4s, v17.4s
    umlal v<acc1>.2d, v26.2s, v17.2s
    usra v<acc1>.2d, v31.2d, #28
    sli v23.2d, v<acc1>.2d, #4
    mul x<row_low>, x<ai1>, x<right_lo32>
    umulh x<row_high2>, x<ai1>, x<right_lo32>
    adcs x<product3>, x<product3>, x<row_low>
    adc x<product4>, xzr, xzr
    adds x<product2>, x<product2>, x<row_high0>
    adcs x<product3>, x<product3>, x<row_high1>
    adc x<product4>, x<product4>, x<row_high2>

    umull v31.2d, v<ga4>.2s, v27.2s
    umlal2 v31.2d, v<ga3>.4s, v27.4s
    umlal v31.2d, v<ga3>.2s, v28.2s
    umlal2 v31.2d, v<ga2>.4s, v28.4s
    umlal v31.2d, v<ga2>.2s, v29.2s
    umlal2 v31.2d, v<ga1>.4s, v29.4s
    umlal v31.2d, v<ga1>.2s, v30.2s
    umlal2 v31.2d, v26.4s, v30.4s
    umlal v31.2d, v26.2s, v<gb4>.2s
    usra v31.2d, v<acc1>.2d, #28
    sli v23.2d, v31.2d, #32
    // Product row 2, shifted by 128 bits.
    mul x<row_low>, x<left_lo32>, x<bd0>
    umulh x<row_high0>, x<left_lo32>, x<bd0>
    adds x<product2>, x<product2>, x<row_low>
    mul x<row_low>, x<left_lo32>, x<bd1>
    umulh x<row_high1>, x<left_lo32>, x<bd1>
    adcs x<product3>, x<product3>, x<row_low>
    mul x<row_low>, x<left_lo32>, x<right_lo32>
    umull2 v<acc1>.2d, v<ga4>.4s, v14.4s
    umlal v<acc1>.2d, v<ga4>.2s, v14.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v15.4s
    umlal v<acc1>.2d, v<ga3>.2s, v15.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v16.4s
    umlal v<acc1>.2d, v<ga2>.2s, v16.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v17.4s
    umlal v<acc1>.2d, v<ga1>.2s, v17.2s
    umlal2 v<acc1>.2d, v26.4s, v18.4s
    umlal v<acc1>.2d, v26.2s, v18.2s
    usra v<acc1>.2d, v31.2d, #28
    sli v23.2d, v<acc1>.2d, #60
    ushr v24.2d, v<acc1>.2d, #4
    adcs x<product4>, x<product4>, x<row_low>
    adds x<product3>, x<product3>, x<row_high0>
    adc x<product4>, x<product4>, x<row_high1>

    // Product row 0, shifted by 0 bits.
    mul x<product5>, x<left_hi0>, x<right_hi0>
    umulh x<row_high0>, x<left_hi0>, x<right_hi0>
    mul x<product6>, x<left_hi0>, x<right_hi1>
    umulh x<row_high1>, x<left_hi0>, x<right_hi1>
    mul x<product7>, x<left_hi0>, x<right_hi2>
    umull v31.2d, v<ga5>.2s, v27.2s
    umlal2 v31.2d, v<ga4>.4s, v27.4s
    umlal v31.2d, v<ga4>.2s, v28.2s
    umlal2 v31.2d, v<ga3>.4s, v28.4s
    umlal v31.2d, v<ga3>.2s, v29.2s
    umlal2 v31.2d, v<ga2>.4s, v29.4s
    umlal v31.2d, v<ga2>.2s, v30.2s
    umlal2 v31.2d, v<ga1>.4s, v30.4s
    umlal v31.2d, v<ga1>.2s, v<gb4>.2s
    umlal2 v31.2d, v26.4s, v<gb4>.4s
    umlal v31.2d, v26.2s, v<gb5>.2s
    usra v31.2d, v<acc1>.2d, #28
    sli v24.2d, v31.2d, #24
    umulh x<row_high2>, x<left_hi0>, x<right_hi2>
    adds x<product6>, x<product6>, x<row_high0>
    adcs x<product7>, x<product7>, x<row_high1>
    adc x<product8>, x<row_high2>, xzr

    // Product row 1, shifted by 64 bits.
    mul x<row_low>, x<left_hi1>, x<right_hi0>
    umulh x<row_high0>, x<left_hi1>, x<right_hi0>
    adds x<product6>, x<product6>, x<row_low>
    mul x<row_low>, x<left_hi1>, x<right_hi1>
    umull2 v<acc1>.2d, v<ga5>.4s, v14.4s
    umlal v<acc1>.2d, v<ga5>.2s, v14.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v15.4s
    umlal v<acc1>.2d, v<ga4>.2s, v15.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v16.4s
    umlal v<acc1>.2d, v<ga3>.2s, v16.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v17.4s
    umlal v<acc1>.2d, v<ga2>.2s, v17.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v18.4s
    umlal v<acc1>.2d, v<ga1>.2s, v18.2s
    umlal2 v<acc1>.2d, v26.4s, v19.4s
    umlal v<acc1>.2d, v26.2s, v19.2s
    usra v<acc1>.2d, v31.2d, #28
    sli v24.2d, v<acc1>.2d, #52
    ushr v25.2d, v<acc1>.2d, #12
    umulh x<row_high1>, x<left_hi1>, x<right_hi1>
    adcs x<product7>, x<product7>, x<row_low>
    mul x<row_low>, x<left_hi1>, x<right_hi2>
    umulh x<row_high2>, x<left_hi1>, x<right_hi2>
    adcs x<product8>, x<product8>, x<row_low>
    adc x<product9>, xzr, xzr
    adds x<product7>, x<product7>, x<row_high0>
    adcs x<product8>, x<product8>, x<row_high1>
    adc x<product9>, x<product9>, x<row_high2>

    // Product row 2, shifted by 128 bits.
    umull2 v31.2d, v<ga5>.4s, v27.4s
    umlal v31.2d, v<ga5>.2s, v28.2s
    umlal2 v31.2d, v<ga4>.4s, v28.4s
    umlal v31.2d, v<ga4>.2s, v29.2s
    umlal2 v31.2d, v<ga3>.4s, v29.4s
    umlal v31.2d, v<ga3>.2s, v30.2s
    umlal2 v31.2d, v<ga2>.4s, v30.4s
    umlal v31.2d, v<ga2>.2s, v<gb4>.2s
    umlal2 v31.2d, v<ga1>.4s, v<gb4>.4s
    umlal v31.2d, v<ga1>.2s, v<gb5>.2s
    umlal2 v31.2d, v26.4s, v<gb5>.4s
    usra v31.2d, v<acc1>.2d, #28
    sli v25.2d, v31.2d, #16
    mul x<row_low>, x<left_hi2>, x<right_hi0>
    umulh x<row_high0>, x<left_hi2>, x<right_hi0>
    adds x<product7>, x<product7>, x<row_low>
    mul x<row_low>, x<left_hi2>, x<right_hi1>
    umulh x<row_high1>, x<left_hi2>, x<right_hi1>
    adcs x<product8>, x<product8>, x<row_low>
    mul x<row_low>, x<left_hi2>, x<right_hi2>
    umulh x<row_high2>, x<left_hi2>, x<right_hi2>
    adcs x<product9>, x<product9>, x<row_low>
    adc x<product10>, xzr, xzr
    umull2 v<acc1>.2d, v<ga5>.4s, v15.4s
    umlal v<acc1>.2d, v<ga5>.2s, v15.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v16.4s
    umlal v<acc1>.2d, v<ga4>.2s, v16.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v17.4s
    umlal v<acc1>.2d, v<ga3>.2s, v17.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v18.4s
    umlal v<acc1>.2d, v<ga2>.2s, v18.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v19.4s
    umlal v<acc1>.2d, v<ga1>.2s, v19.2s
    usra v<acc1>.2d, v31.2d, #28
    sli v25.2d, v<acc1>.2d, #44
    ushr v26.2d, v<acc1>.2d, #20
    movi v15.4s, #48
    movi v14.2d, #0xffffffff
    uzp1 v<even>.4s, v20.4s, v21.4s
    uzp2 v<odd>.4s, v20.4s, v21.4s
    and v20.16b, v25.16b, v14.16b
    ushr v<carry0>.2d, v25.2d, #32
    umlal v20.2d, v<even>.2s, v15.2s
    umlal v<carry0>.2d, v<odd>.2s, v15.2s
    usra v<carry0>.2d, v20.2d, #32
    sli v20.2d, v<carry0>.2d, #32
    adds x<product8>, x<product8>, x<row_high0>
    adcs x<product9>, x<product9>, x<row_high1>
    adc x<product10>, x<product10>, x<row_high2>

    // Product row 0, shifted by 0 bits.
    mul x<middle1600>, x<left_sum0>, x<right_sum0>
    umulh x<row_high0>, x<left_sum0>, x<right_sum0>
    mul x<middle1601>, x<left_sum0>, x<right_sum1>
    umulh x<row_high1>, x<left_sum0>, x<right_sum1>
    mul x<middle1602>, x<left_sum0>, x<right_sum2>
    umulh x<row_high2>, x<left_sum0>, x<right_sum2>
    adds x<middle1601>, x<middle1601>, x<row_high0>
    adcs x<middle1602>, x<middle1602>, x<row_high1>
    adc x<middle1603>, x<row_high2>, xzr

    // Product row 1, shifted by 64 bits.
    mul x<row_low>, x<left_sum1>, x<right_sum0>
    umulh x<row_high0>, x<left_sum1>, x<right_sum0>
    umull2 v31.2d, v<ga5>.4s, v28.4s
    umlal v31.2d, v<ga5>.2s, v29.2s
    umlal2 v31.2d, v<ga4>.4s, v29.4s
    umlal v31.2d, v<ga4>.2s, v30.2s
    umlal2 v31.2d, v<ga3>.4s, v30.4s
    umlal v31.2d, v<ga3>.2s, v<gb4>.2s
    umlal2 v31.2d, v<ga2>.4s, v<gb4>.4s
    umlal v31.2d, v<ga2>.2s, v<gb5>.2s
    umlal2 v31.2d, v<ga1>.4s, v<gb5>.4s
    usra v31.2d, v<acc1>.2d, #28
    sli v26.2d, v31.2d, #8
    adds x<middle1601>, x<middle1601>, x<row_low>
    mul x<row_low>, x<left_sum1>, x<right_sum1>
    umulh x<row_high1>, x<left_sum1>, x<right_sum1>
    adcs x<middle1602>, x<middle1602>, x<row_low>
    mul x<row_low>, x<left_sum1>, x<right_sum2>
    umulh x<row_high2>, x<left_sum1>, x<right_sum2>
    adcs x<middle1603>, x<middle1603>, x<row_low>
    adc x<middle1604>, xzr, xzr
    umull2 v<acc1>.2d, v<ga5>.4s, v16.4s
    umlal v<acc1>.2d, v<ga5>.2s, v16.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v17.4s
    umlal v<acc1>.2d, v<ga4>.2s, v17.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v18.4s
    umlal v<acc1>.2d, v<ga3>.2s, v18.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v19.4s
    umlal v<acc1>.2d, v<ga2>.2s, v19.2s
    usra v<acc1>.2d, v31.2d, #28
    sli v26.2d, v<acc1>.2d, #36
    and v21.16b, v26.16b, v14.16b
    ushr v<carry1>.2d, v26.2d, #32
    umlal2 v21.2d, v<even>.4s, v15.4s
    umlal2 v<carry1>.2d, v<odd>.4s, v15.4s
    usra v21.2d, v<carry0>.2d, #32
    usra v<carry1>.2d, v21.2d, #32
    sli v21.2d, v<carry1>.2d, #32
    adds x<middle1602>, x<middle1602>, x<row_high0>
    adcs x<middle1603>, x<middle1603>, x<row_high1>
    adc x<middle1604>, x<middle1604>, x<row_high2>

    // Product row 2, shifted by 128 bits.
    mul x<row_low>, x<left_sum2>, x<right_sum0>
    umulh x<row_high0>, x<left_sum2>, x<right_sum0>
    adds x<middle1602>, x<middle1602>, x<row_low>
    mul x<row_low>, x<left_sum2>, x<right_sum1>
    umulh x<row_high1>, x<left_sum2>, x<right_sum1>
    adcs x<middle1603>, x<middle1603>, x<row_low>
    mul x<row_low>, x<left_sum2>, x<right_sum2>
    umulh x<row_high2>, x<left_sum2>, x<right_sum2>
    umull2 v31.2d, v<ga5>.4s, v29.4s
    umlal v31.2d, v<ga5>.2s, v30.2s
    umlal2 v31.2d, v<ga4>.4s, v30.4s
    umlal v31.2d, v<ga4>.2s, v<gb4>.2s
    umlal2 v31.2d, v<ga3>.4s, v<gb4>.4s
    umlal v31.2d, v<ga3>.2s, v<gb5>.2s
    umlal2 v31.2d, v<ga2>.4s, v<gb5>.4s
    usra v31.2d, v<acc1>.2d, #28
    orr v27.16b, v31.16b, v31.16b
    adcs x<middle1604>, x<middle1604>, x<row_low>
    adc x<middle1605>, xzr, xzr
    adds x<middle1603>, x<middle1603>, x<row_high0>
    adcs x<middle1604>, x<middle1604>, x<row_high1>
    adc x<middle1605>, x<middle1605>, x<row_high2>
    subs x<middle1600>, x<middle1600>, x1
    sbcs x<middle1601>, x<middle1601>, x2
    umull2 v<acc1>.2d, v<ga5>.4s, v17.4s
    umlal v<acc1>.2d, v<ga5>.2s, v17.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v18.4s
    umlal v<acc1>.2d, v<ga4>.2s, v18.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v19.4s
    umlal v<acc1>.2d, v<ga3>.2s, v19.2s
    usra v<acc1>.2d, v31.2d, #28
    sli v27.2d, v<acc1>.2d, #28
    sbcs x<middle1602>, x<middle1602>, x<product2>
    sbcs x<middle1603>, x<middle1603>, x<product3>
    sbcs x<middle1604>, x<middle1604>, x<product4>
    sbc x<middle1605>, x<middle1605>, xzr
    subs x<middle1600>, x<middle1600>, x<product5>
    sbcs x<middle1601>, x<middle1601>, x<product6>
    umull2 v31.2d, v<ga5>.4s, v30.4s
    umlal v31.2d, v<ga5>.2s, v<gb4>.2s
    umlal2 v31.2d, v<ga4>.4s, v<gb4>.4s
    umlal v31.2d, v<ga4>.2s, v<gb5>.2s
    umlal2 v31.2d, v<ga3>.4s, v<gb5>.4s
    usra v31.2d, v<acc1>.2d, #28
    sli v27.2d, v31.2d, #56
    ushr v28.2d, v31.2d, #8
    uzp1 v<even>.4s, v22.4s, v23.4s
    uzp2 v<odd>.4s, v22.4s, v23.4s
    and v22.16b, v27.16b, v14.16b
    ushr v<carry0>.2d, v27.2d, #32
    umlal v22.2d, v<even>.2s, v15.2s
    umlal v<carry0>.2d, v<odd>.2s, v15.2s
    usra v22.2d, v<carry1>.2d, #32
    usra v<carry0>.2d, v22.2d, #32
    sli v22.2d, v<carry0>.2d, #32
    sbcs x<middle1602>, x<middle1602>, x<product7>
    sbcs x<middle1603>, x<middle1603>, x<product8>
    sbcs x<middle1604>, x<middle1604>, x<product9>
    sbc x<middle1605>, x<middle1605>, x<product10>
    extr x<cross_hi0>, x<middle1603>, x<middle1602>, #32
    extr x<cross_hi1>, x<middle1604>, x<middle1603>, #32
    extr x<cross_hi2>, x<middle1605>, x<middle1604>, #32
    lsl x<shifted>, x<middle1600>, #32
    adds x<product2>, x<product2>, x<shifted>
    extr x<shifted>, x<middle1601>, x<middle1600>, #32
    adcs x<product3>, x<product3>, x<shifted>
    extr x<shifted>, x<middle1602>, x<middle1601>, #32
    adcs x<product4>, x<product4>, x<shifted>
    umull2 v<acc1>.2d, v<ga5>.4s, v18.4s
    umlal v<acc1>.2d, v<ga5>.2s, v18.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v19.4s
    umlal v<acc1>.2d, v<ga4>.2s, v19.2s
    usra v<acc1>.2d, v31.2d, #28
    sli v28.2d, v<acc1>.2d, #20
    adcs x<product5>, x<product5>, x<cross_hi0>
    adcs x<product6>, x<product6>, x<cross_hi1>
    adcs x<product7>, x<product7>, x<cross_hi2>
    adcs x<product8>, x<product8>, xzr
    adcs x<product9>, x<product9>, xzr
    umull2 v31.2d, v<ga5>.4s, v<gb4>.4s
    umlal v31.2d, v<ga5>.2s, v<gb5>.2s
    umlal2 v31.2d, v<ga4>.4s, v<gb5>.4s
    usra v31.2d, v<acc1>.2d, #28
    sli v28.2d, v31.2d, #48
    ushr v29.2d, v31.2d, #16
    and v23.16b, v28.16b, v14.16b
    ushr v<carry1>.2d, v28.2d, #32
    umlal2 v23.2d, v<even>.4s, v15.4s
    umlal2 v<carry1>.2d, v<odd>.4s, v15.4s
    usra v23.2d, v<carry0>.2d, #32
    usra v<carry1>.2d, v23.2d, #32
    sli v23.2d, v<carry1>.2d, #32
    adc x<product10>, x<product10>, xzr
    mov x<modulus_top_plus_one>, #48
    mul x<fold_part>, x1, x<modulus_top_plus_one>
    adds x<product5>, x<product5>, x<fold_part>
    mul x<fold_part>, x2, x<modulus_top_plus_one>
    adcs x<product6>, x<product6>, x<fold_part>
    mul x<fold_part>, x<product2>, x<modulus_top_plus_one>
    adcs x<product7>, x<product7>, x<fold_part>
    mul x<fold_part>, x<product3>, x<modulus_top_plus_one>
    adcs x<product8>, x<product8>, x<fold_part>
    umull2 v<acc1>.2d, v<ga5>.4s, v19.4s
    umlal v<acc1>.2d, v<ga5>.2s, v19.2s
    usra v<acc1>.2d, v31.2d, #28
    sli v29.2d, v<acc1>.2d, #12
    mul x<fold_part>, x<product4>, x<modulus_top_plus_one>
    adcs x<product9>, x<product9>, x<fold_part>
    adc x<product10>, x<product10>, xzr
    umull2 v31.2d, v<ga5>.4s, v<gb5>.4s
    usra v31.2d, v<acc1>.2d, #28
    sli v29.2d, v31.2d, #40
    ushr v30.2d, v31.2d, #24
    uzp1 v<even>.4s, v24.4s, v24.4s
    uzp2 v<odd>.4s, v24.4s, v24.4s
    and v24.16b, v29.16b, v14.16b
    ushr v<carry0>.2d, v29.2d, #32
    umlal v24.2d, v<even>.2s, v15.2s
    umlal v<carry0>.2d, v<odd>.2s, v15.2s
    usra v24.2d, v<carry1>.2d, #32
    usra v<carry0>.2d, v24.2d, #32
    sli v24.2d, v<carry0>.2d, #32
    usra v30.2d, v<carry0>.2d, #32
    umulh x<fold_part>, x1, x<modulus_top_plus_one>
    add x<fold_part>, x<fold_part>, #1
    adds x<product6>, x<product6>, x<fold_part>
    umulh x<fold_part>, x2, x<modulus_top_plus_one>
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
    umov x<term>, v30.d[0]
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
    stp x<total1>, x<total2>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<total3>, x<total4>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<total5>, x<fold_top>, [x0, #32] // @slothy:writes=[field_buffers]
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
    umov x<term>, v30.d[1]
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
    stp x<total1>, x<total2>, [x0, #48] // @slothy:writes=[field_buffers]
    stp x<total3>, x<total4>, [x0, #64] // @slothy:writes=[field_buffers]
    stp x<total5>, x<fold_top>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone0_end:

    ldp d14, d15, [sp, #112]
    ldp d12, d13, [sp, #96]
    ldp d10, d11, [sp, #80]
    ldp d8, d9, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #128
    ret
.size fe3t2p324m1_xp2a1_montmul_ulazy_ucano, .-fe3t2p324m1_xp2a1_montmul_ulazy_ucano
.section .rodata
.p2align 6
.Lmont_controls28:
.quad 0x0605040303020100, 0x0d0c0b0a0a090807
.quad 0xfffffffc00000000, 0xfffffffc00000000
.quad 0x0fffffff0fffffff, 0x0fffffff0fffffff
.quad 0x3ffffffc3ffffffc, 0x000bfffc3ffffffc
.section .note.GNU-stack,"",%progbits
