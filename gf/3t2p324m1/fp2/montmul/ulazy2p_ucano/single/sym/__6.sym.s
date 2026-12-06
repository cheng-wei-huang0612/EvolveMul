// @id: gf_fp2_3t2p324m1_xp2a1_montmul_ulazy_ucano__6
// @tags: fp2, montgomery, neon, lazy-input, canonical-output, fmov-pack, split160-shared
// @parent: gf_fp2_3t2p324m1_xp2a1_montmul_ulazy_ucano__4
// @note: Combine a positive bit-160 scalar split with one shared fold and place its unit bias in the fold.

// p = 3 * 2^324 - 1. Inputs are unsigned below 2p and outputs are canonical. Each coefficient uses six little-endian uint64_t limbs.
// x0 = out, x1 = a, x2 = b. The constant coefficient comes first.
// The memory tag orders the input loads before the output stores for in-place calls.
.text
.p2align 6
.global fe3t2p324m1_xp2a1_montmul_ulazy_ucano
.type fe3t2p324m1_xp2a1_montmul_ulazy_ucano, %function
fe3t2p324m1_xp2a1_montmul_ulazy_ucano:
    stp x19, x20, [sp, #-144]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
    stp d8, d9, [sp, #80]
    stp d10, d11, [sp, #96]
    stp d12, d13, [sp, #112]
    stp d14, d15, [sp, #128]
    adrp x3, .Lmont_index28
    ldr q28, [x3, :lo12:.Lmont_index28]
slothy_zone0_begin:
    mov x<digit_shift>, #0xfffffffc00000000
    dup v29.2d, x<digit_shift>
    movi v30.16b, #255
    ushr v30.4s, v30.4s, #4
    ldp q<block0>, q<block16>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr q<block32>, [x1, #32] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<block0>.16b, v<block16>.16b, #14
    ext v<block2>.16b, v<block16>.16b, v<block32>.16b, #12
    tbl v<digit>.16b, {v<block0>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v20.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block1>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v21.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block2>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v22.16b, v<digit>.16b, v30.16b
    ldp q<block0>, q<block16>, [x1, #48] // @slothy:reads=[field_buffers]
    ldr q<block32>, [x1, #80] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<block0>.16b, v<block16>.16b, #14
    ext v<block2>.16b, v<block16>.16b, v<block32>.16b, #12
    tbl v<digit>.16b, {v<block0>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v23.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block1>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v24.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block2>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v25.16b, v<digit>.16b, v30.16b
    ldp q<block0>, q<block16>, [x2, #0] // @slothy:reads=[field_buffers]
    ldr q<block32>, [x2, #32] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<block0>.16b, v<block16>.16b, #14
    ext v<block2>.16b, v<block16>.16b, v<block32>.16b, #12
    tbl v<digit>.16b, {v<block0>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<b0>.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block1>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<b1>.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block2>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<b2>.16b, v<digit>.16b, v30.16b
    ldp q<block0>, q<block16>, [x2, #48] // @slothy:reads=[field_buffers]
    ldr q<block32>, [x2, #80] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<block0>.16b, v<block16>.16b, #14
    ext v<block2>.16b, v<block16>.16b, v<block32>.16b, #12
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
    mov x<top_digit>, #786432
    sub x<top_digit>, x<top_digit>, #4
    orr v31.16b, v30.16b, v30.16b
    ins v31.s[3], w<top_digit>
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
    and x<a_low_top>, x<ai2>, #0xffffffff
    umull2 v<acc1>.2d, v26.4s, v14.4s
    umlal v<acc1>.2d, v26.2s, v14.2s
    usra v<acc1>.2d, v31.2d, #28
    sli v20.2d, v<acc1>.2d, #28
    extr x<a_high0>, x<ai3>, x<ai2>, #32
    extr x<a_high1>, x<ai4>, x<ai3>, #32
    extr x<a_high2>, x<ai5>, x<ai4>, #32
    umull v31.2d, v<ga1>.2s, v27.2s
    umlal2 v31.2d, v26.4s, v27.4s
    umlal v31.2d, v26.2s, v28.2s
    usra v31.2d, v<acc1>.2d, #28
    sli v20.2d, v31.2d, #56
    ushr v21.2d, v31.2d, #8
    adds x<a_sum0>, x<ai0>, x<a_high0>
    adcs x<a_sum1>, x<ai1>, x<a_high1>
    adc x<a_sum2>, x<a_low_top>, x<a_high2>
    and x<b_low_top>, x<bd2>, #0xffffffff
    extr x<b_high0>, x<bd3>, x<bd2>, #32
    umull2 v<acc1>.2d, v<ga1>.4s, v14.4s
    umlal v<acc1>.2d, v<ga1>.2s, v14.2s
    umlal2 v<acc1>.2d, v26.4s, v15.4s
    umlal v<acc1>.2d, v26.2s, v15.2s
    usra v<acc1>.2d, v31.2d, #28
    sli v21.2d, v<acc1>.2d, #20
    extr x<b_high1>, x<bd4>, x<bd3>, #32
    extr x<b_high2>, x<bd5>, x<bd4>, #32
    adds x<b_sum0>, x<bd0>, x<b_high0>
    adcs x<b_sum1>, x<bd1>, x<b_high1>
    adc x<b_sum2>, x<b_low_top>, x<b_high2>
    umull v31.2d, v<ga2>.2s, v27.2s
    umlal2 v31.2d, v<ga1>.4s, v27.4s
    umlal v31.2d, v<ga1>.2s, v28.2s
    umlal2 v31.2d, v26.4s, v28.4s
    umlal v31.2d, v26.2s, v29.2s
    usra v31.2d, v<acc1>.2d, #28
    sli v21.2d, v31.2d, #48
    ushr v22.2d, v31.2d, #16

    // Product row 0, shifted by 0 bits.
    mul x<product0>, x<ai0>, x<bd0>
    umulh x<row_high0>, x<ai0>, x<bd0>
    mul x<product1>, x<ai0>, x<bd1>
    umulh x<row_high1>, x<ai0>, x<bd1>
    mul x<product2>, x<ai0>, x<b_low_top>
    umull2 v<acc1>.2d, v<ga2>.4s, v14.4s
    umlal v<acc1>.2d, v<ga2>.2s, v14.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v15.4s
    umlal v<acc1>.2d, v<ga1>.2s, v15.2s
    umlal2 v<acc1>.2d, v26.4s, v16.4s
    umlal v<acc1>.2d, v26.2s, v16.2s
    usra v<acc1>.2d, v31.2d, #28
    sli v22.2d, v<acc1>.2d, #12
    umulh x<row_high2>, x<ai0>, x<b_low_top>
    adds x<product1>, x<product1>, x<row_high0>
    adcs x<product2>, x<product2>, x<row_high1>
    adc x<product3>, x<row_high2>, xzr

    // Product row 1, shifted by 64 bits.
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
    mul x<row_low>, x<ai1>, x<bd0>
    umulh x<row_high0>, x<ai1>, x<bd0>
    adds x<product1>, x<product1>, x<row_low>
    mul x<row_low>, x<ai1>, x<bd1>
    umulh x<row_high1>, x<ai1>, x<bd1>
    adcs x<product2>, x<product2>, x<row_low>
    mul x<row_low>, x<ai1>, x<b_low_top>
    umulh x<row_high2>, x<ai1>, x<b_low_top>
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
    adcs x<product3>, x<product3>, x<row_low>
    adc x<product4>, xzr, xzr
    adds x<product2>, x<product2>, x<row_high0>
    adcs x<product3>, x<product3>, x<row_high1>
    adc x<product4>, x<product4>, x<row_high2>

    // Product row 2, shifted by 128 bits.
    mul x<row_low>, x<a_low_top>, x<bd0>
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
    umulh x<row_high0>, x<a_low_top>, x<bd0>
    adds x<product2>, x<product2>, x<row_low>
    mul x<row_low>, x<a_low_top>, x<bd1>
    umulh x<row_high1>, x<a_low_top>, x<bd1>
    adcs x<product3>, x<product3>, x<row_low>
    mul x<row_low>, x<a_low_top>, x<b_low_top>
    adcs x<product4>, x<product4>, x<row_low>
    adds x<product3>, x<product3>, x<row_high0>
    adc x<product4>, x<product4>, x<row_high1>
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

    // Product row 0, shifted by 0 bits.
    mul x<product5>, x<a_high0>, x<b_high0>
    umulh x<row_high0>, x<a_high0>, x<b_high0>
    mul x<product6>, x<a_high0>, x<b_high1>
    umulh x<row_high1>, x<a_high0>, x<b_high1>
    mul x<product7>, x<a_high0>, x<b_high2>
    umulh x<row_high2>, x<a_high0>, x<b_high2>
    adds x<product6>, x<product6>, x<row_high0>
    adcs x<product7>, x<product7>, x<row_high1>
    adc x<product8>, x<row_high2>, xzr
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

    // Product row 1, shifted by 64 bits.
    mul x<row_low>, x<a_high1>, x<b_high0>
    umulh x<row_high0>, x<a_high1>, x<b_high0>
    adds x<product6>, x<product6>, x<row_low>
    mul x<row_low>, x<a_high1>, x<b_high1>
    umulh x<row_high1>, x<a_high1>, x<b_high1>
    adcs x<product7>, x<product7>, x<row_low>
    mul x<row_low>, x<a_high1>, x<b_high2>
    umulh x<row_high2>, x<a_high1>, x<b_high2>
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
    adcs x<product8>, x<product8>, x<row_low>
    adc x<product9>, xzr, xzr
    adds x<product7>, x<product7>, x<row_high0>
    adcs x<product8>, x<product8>, x<row_high1>
    adc x<product9>, x<product9>, x<row_high2>

    // Product row 2, shifted by 128 bits.
    mul x<row_low>, x<a_high2>, x<b_high0>
    umulh x<row_high0>, x<a_high2>, x<b_high0>
    adds x<product7>, x<product7>, x<row_low>
    mul x<row_low>, x<a_high2>, x<b_high1>
    umulh x<row_high1>, x<a_high2>, x<b_high1>
    adcs x<product8>, x<product8>, x<row_low>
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
    mul x<row_low>, x<a_high2>, x<b_high2>
    umulh x<row_high2>, x<a_high2>, x<b_high2>
    adcs x<product9>, x<product9>, x<row_low>
    adc x<product10>, xzr, xzr
    adds x<product8>, x<product8>, x<row_high0>
    adcs x<product9>, x<product9>, x<row_high1>
    adc x<product10>, x<product10>, x<row_high2>

    // Product row 0, shifted by 0 bits.
    mul x<middle0>, x<a_sum0>, x<b_sum0>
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
    umulh x<row_high0>, x<a_sum0>, x<b_sum0>
    mul x<middle1>, x<a_sum0>, x<b_sum1>
    umulh x<row_high1>, x<a_sum0>, x<b_sum1>
    mul x<middle2>, x<a_sum0>, x<b_sum2>
    umulh x<row_high2>, x<a_sum0>, x<b_sum2>
    adds x<middle1>, x<middle1>, x<row_high0>
    adcs x<middle2>, x<middle2>, x<row_high1>
    adc x<middle3>, x<row_high2>, xzr

    // Product row 1, shifted by 64 bits.
    mul x<row_low>, x<a_sum1>, x<b_sum0>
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
    umulh x<row_high0>, x<a_sum1>, x<b_sum0>
    adds x<middle1>, x<middle1>, x<row_low>
    mul x<row_low>, x<a_sum1>, x<b_sum1>
    umulh x<row_high1>, x<a_sum1>, x<b_sum1>
    adcs x<middle2>, x<middle2>, x<row_low>
    mul x<row_low>, x<a_sum1>, x<b_sum2>
    umulh x<row_high2>, x<a_sum1>, x<b_sum2>
    adcs x<middle3>, x<middle3>, x<row_low>
    adc x<middle4>, xzr, xzr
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
    adds x<middle2>, x<middle2>, x<row_high0>
    adcs x<middle3>, x<middle3>, x<row_high1>
    adc x<middle4>, x<middle4>, x<row_high2>

    // Product row 2, shifted by 128 bits.
    mul x<row_low>, x<a_sum2>, x<b_sum0>
    umulh x<row_high0>, x<a_sum2>, x<b_sum0>
    adds x<middle2>, x<middle2>, x<row_low>
    umull2 v31.2d, v<ga5>.4s, v29.4s
    umlal v31.2d, v<ga5>.2s, v30.2s
    umlal2 v31.2d, v<ga4>.4s, v30.4s
    umlal v31.2d, v<ga4>.2s, v<gb4>.2s
    umlal2 v31.2d, v<ga3>.4s, v<gb4>.4s
    umlal v31.2d, v<ga3>.2s, v<gb5>.2s
    umlal2 v31.2d, v<ga2>.4s, v<gb5>.4s
    usra v31.2d, v<acc1>.2d, #28
    orr v27.16b, v31.16b, v31.16b
    mul x<row_low>, x<a_sum2>, x<b_sum1>
    umulh x<row_high1>, x<a_sum2>, x<b_sum1>
    adcs x<middle3>, x<middle3>, x<row_low>
    mul x<row_low>, x<a_sum2>, x<b_sum2>
    umulh x<row_high2>, x<a_sum2>, x<b_sum2>
    adcs x<middle4>, x<middle4>, x<row_low>
    adc x<middle5>, xzr, xzr
    umull2 v<acc1>.2d, v<ga5>.4s, v17.4s
    umlal v<acc1>.2d, v<ga5>.2s, v17.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v18.4s
    umlal v<acc1>.2d, v<ga4>.2s, v18.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v19.4s
    umlal v<acc1>.2d, v<ga3>.2s, v19.2s
    usra v<acc1>.2d, v31.2d, #28
    sli v27.2d, v<acc1>.2d, #28
    adds x<middle3>, x<middle3>, x<row_high0>
    adcs x<middle4>, x<middle4>, x<row_high1>
    adc x<middle5>, x<middle5>, x<row_high2>
    subs x<middle0>, x<middle0>, x<product0>
    sbcs x<middle1>, x<middle1>, x<product1>
    sbcs x<middle2>, x<middle2>, x<product2>
    sbcs x<middle3>, x<middle3>, x<product3>
    umull2 v31.2d, v<ga5>.4s, v30.4s
    umlal v31.2d, v<ga5>.2s, v<gb4>.2s
    umlal2 v31.2d, v<ga4>.4s, v<gb4>.4s
    umlal v31.2d, v<ga4>.2s, v<gb5>.2s
    umlal2 v31.2d, v<ga3>.4s, v<gb5>.4s
    usra v31.2d, v<acc1>.2d, #28
    sli v27.2d, v31.2d, #56
    ushr v28.2d, v31.2d, #8
    sbcs x<middle4>, x<middle4>, x<product4>
    sbc x<middle5>, x<middle5>, xzr
    subs x<middle0>, x<middle0>, x<product5>
    sbcs x<middle1>, x<middle1>, x<product6>
    sbcs x<middle2>, x<middle2>, x<product7>
    sbcs x<middle3>, x<middle3>, x<product8>
    umull2 v<acc1>.2d, v<ga5>.4s, v18.4s
    umlal v<acc1>.2d, v<ga5>.2s, v18.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v19.4s
    umlal v<acc1>.2d, v<ga4>.2s, v19.2s
    usra v<acc1>.2d, v31.2d, #28
    sli v28.2d, v<acc1>.2d, #20
    sbcs x<middle4>, x<middle4>, x<product9>
    sbc x<middle5>, x<middle5>, x<product10>
    lsl x<shifted0>, x<middle0>, #32
    extr x<shifted1>, x<middle1>, x<middle0>, #32
    extr x<shifted2>, x<middle2>, x<middle1>, #32
    umull2 v31.2d, v<ga5>.4s, v<gb4>.4s
    umlal v31.2d, v<ga5>.2s, v<gb5>.2s
    umlal2 v31.2d, v<ga4>.4s, v<gb5>.4s
    usra v31.2d, v<acc1>.2d, #28
    sli v28.2d, v31.2d, #48
    ushr v29.2d, v31.2d, #16
    extr x<shifted3>, x<middle3>, x<middle2>, #32
    extr x<shifted4>, x<middle4>, x<middle3>, #32
    extr x<shifted5>, x<middle5>, x<middle4>, #32
    adds x<product2>, x<product2>, x<shifted0>
    adcs x<product3>, x<product3>, x<shifted1>
    umull2 v<acc1>.2d, v<ga5>.4s, v19.4s
    umlal v<acc1>.2d, v<ga5>.2s, v19.2s
    usra v<acc1>.2d, v31.2d, #28
    sli v29.2d, v<acc1>.2d, #12
    adcs x<product4>, x<product4>, x<shifted2>
    adcs x<product5>, x<product5>, x<shifted3>
    adcs x<product6>, x<product6>, x<shifted4>
    umull2 v31.2d, v<ga5>.4s, v<gb5>.4s
    usra v31.2d, v<acc1>.2d, #28
    sli v29.2d, v31.2d, #40
    ushr v30.2d, v31.2d, #24
    adcs x<product7>, x<product7>, x<shifted5>
    adcs x<product8>, x<product8>, xzr
    adcs x<product9>, x<product9>, xzr
    adc x<product10>, x<product10>, xzr
    mov x<modulus_top_plus_one>, #48
    mul x<fold_part>, x<product0>, x<modulus_top_plus_one>
    adds x<product5>, x<product5>, x<fold_part>
    mul x<fold_part>, x<product1>, x<modulus_top_plus_one>
    adcs x<product6>, x<product6>, x<fold_part>
    mul x<fold_part>, x<product2>, x<modulus_top_plus_one>
    adcs x<product7>, x<product7>, x<fold_part>
    mul x<fold_part>, x<product3>, x<modulus_top_plus_one>
    adcs x<product8>, x<product8>, x<fold_part>
    mul x<fold_part>, x<product4>, x<modulus_top_plus_one>
    adcs x<product9>, x<product9>, x<fold_part>
    adc x<product10>, x<product10>, xzr
    umulh x<fold_part>, x<product0>, x<modulus_top_plus_one>
    add x<fold_part>, x<fold_part>, #1
    adds x<product6>, x<product6>, x<fold_part>
    umulh x<fold_part>, x<product1>, x<modulus_top_plus_one>
    adcs x<product7>, x<product7>, x<fold_part>
    umulh x<fold_part>, x<product2>, x<modulus_top_plus_one>
    adcs x<product8>, x<product8>, x<fold_part>
    umulh x<fold_part>, x<product3>, x<modulus_top_plus_one>
    adcs x<product9>, x<product9>, x<fold_part>
    umulh x<fold_part>, x<product4>, x<modulus_top_plus_one>
    adc x<product10>, x<product10>, x<fold_part>
    movi v<factor>.4s, #48
    mov x<mask32>, #0xffffffff
    dup v<mask>.2d, x<mask32>
    uzp1 v<even>.4s, v20.4s, v20.4s
    uzp2 v<odd>.4s, v20.4s, v20.4s
    and v20.16b, v25.16b, v<mask>.16b
    ushr v<carry0>.2d, v25.2d, #32
    umlal v20.2d, v<even>.2s, v<factor>.2s
    umlal v<carry0>.2d, v<odd>.2s, v<factor>.2s
    usra v<carry0>.2d, v20.2d, #32
    sli v20.2d, v<carry0>.2d, #32
    uzp1 v<even>.4s, v21.4s, v21.4s
    uzp2 v<odd>.4s, v21.4s, v21.4s
    and v21.16b, v26.16b, v<mask>.16b
    ushr v<carry1>.2d, v26.2d, #32
    umlal v21.2d, v<even>.2s, v<factor>.2s
    umlal v<carry1>.2d, v<odd>.2s, v<factor>.2s
    usra v21.2d, v<carry0>.2d, #32
    usra v<carry1>.2d, v21.2d, #32
    sli v21.2d, v<carry1>.2d, #32
    uzp1 v<even>.4s, v22.4s, v22.4s
    uzp2 v<odd>.4s, v22.4s, v22.4s
    and v22.16b, v27.16b, v<mask>.16b
    ushr v<carry0>.2d, v27.2d, #32
    umlal v22.2d, v<even>.2s, v<factor>.2s
    umlal v<carry0>.2d, v<odd>.2s, v<factor>.2s
    usra v22.2d, v<carry1>.2d, #32
    usra v<carry0>.2d, v22.2d, #32
    sli v22.2d, v<carry0>.2d, #32
    uzp1 v<even>.4s, v23.4s, v23.4s
    uzp2 v<odd>.4s, v23.4s, v23.4s
    and v23.16b, v28.16b, v<mask>.16b
    ushr v<carry1>.2d, v28.2d, #32
    umlal v23.2d, v<even>.2s, v<factor>.2s
    umlal v<carry1>.2d, v<odd>.2s, v<factor>.2s
    usra v23.2d, v<carry0>.2d, #32
    usra v<carry1>.2d, v23.2d, #32
    sli v23.2d, v<carry1>.2d, #32
    uzp1 v<even>.4s, v24.4s, v24.4s
    uzp2 v<odd>.4s, v24.4s, v24.4s
    and v24.16b, v29.16b, v<mask>.16b
    ushr v<carry0>.2d, v29.2d, #32
    umlal v24.2d, v<even>.2s, v<factor>.2s
    umlal v<carry0>.2d, v<odd>.2s, v<factor>.2s
    usra v24.2d, v<carry1>.2d, #32
    usra v<carry0>.2d, v24.2d, #32
    sli v24.2d, v<carry0>.2d, #32
    orr v25.16b, v30.16b, v30.16b
    usra v25.2d, v<carry0>.2d, #32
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
    umov x<term>, v25.d[0]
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
    umov x<term>, v25.d[1]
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
.size fe3t2p324m1_xp2a1_montmul_ulazy_ucano, .-fe3t2p324m1_xp2a1_montmul_ulazy_ucano
.section .rodata
.p2align 4
.Lmont_index28:
.quad 0x0605040303020100, 0x0d0c0b0a0a090807
.section .note.GNU-stack,"",%progbits
