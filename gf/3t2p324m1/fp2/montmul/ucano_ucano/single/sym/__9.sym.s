// @id: gf_fp2_3t2p324m1_xp2a1_montmul__9
// @tags: fp2, montgomery, neon, canonical, fmov-pack, split160
// @parent: gf_fp2_3t2p324m1_xp2a1_montmul__2
// @note: Split the scalar product at bit 160 so the two positive Karatsuba sums fit in three words.

// p = 3 * 2^324 - 1. Each coefficient is six canonical little-endian uint64_t limbs.
// x0 = out, x1 = a, x2 = b. The constant coefficient comes first.
// The memory tag orders the input loads before the output stores for in-place calls.
.text
.p2align 6
.global fe3t2p324m1_xp2a1_montmul
.type fe3t2p324m1_xp2a1_montmul, %function
fe3t2p324m1_xp2a1_montmul:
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
    movz x<index>, #256
    movk x<index>, #770, lsl #16
    movk x<index>, #1284, lsl #32
    movk x<index>, #1798, lsl #48
    fmov d31, x<index>
    movz x<index>, #2055
    movk x<index>, #2569, lsl #16
    movk x<index>, #3083, lsl #32
    movk x<index>, #3597, lsl #48
    ins v31.d[1], x<index>
    movi v12.16b, #0
    mov x<lane_shift>, #0xfffffffffffffffc
    ins v12.d[1], x<lane_shift>
    movi v13.16b, #255
    ushr v13.4s, v13.4s, #2
    mov x<low30>, #0x3fffffff
    dup v11.2d, x<low30>
    mov x<top_digit>, #50331648
    sub x<top_digit>, x<top_digit>, #1
    orr v10.16b, v13.16b, v13.16b
    ins v10.s[2], w<top_digit>
    ldp q<block0>, q<block16>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr q<block32>, [x1, #32] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<block0>.16b, v<block16>.16b, #15
    ext v<block2>.16b, v<block16>.16b, v<block32>.16b, #14
    tbl v<pairs>.16b, {v<block0>.16b}, v31.16b
    ushl v<pairs>.2d, v<pairs>.2d, v12.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v20.16b, v<digits>.16b, v13.16b
    tbl v<pairs>.16b, {v<block1>.16b}, v31.16b
    ushl v<pairs>.2d, v<pairs>.2d, v12.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v21.16b, v<digits>.16b, v13.16b
    tbl v<pairs>.16b, {v<block2>.16b}, v31.16b
    ushl v<pairs>.2d, v<pairs>.2d, v12.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v22.16b, v<digits>.16b, v13.16b
    ldp q<block0>, q<block16>, [x1, #48] // @slothy:reads=[field_buffers]
    ldr q<block32>, [x1, #80] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<block0>.16b, v<block16>.16b, #15
    ext v<block2>.16b, v<block16>.16b, v<block32>.16b, #14
    tbl v<pairs>.16b, {v<block0>.16b}, v31.16b
    ushl v<pairs>.2d, v<pairs>.2d, v12.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v23.16b, v<digits>.16b, v13.16b
    tbl v<pairs>.16b, {v<block1>.16b}, v31.16b
    ushl v<pairs>.2d, v<pairs>.2d, v12.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v24.16b, v<digits>.16b, v13.16b
    tbl v<pairs>.16b, {v<block2>.16b}, v31.16b
    ushl v<pairs>.2d, v<pairs>.2d, v12.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v25.16b, v<digits>.16b, v13.16b
    ldp q<block0>, q<block16>, [x2, #0] // @slothy:reads=[field_buffers]
    ldr q<block32>, [x2, #32] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<block0>.16b, v<block16>.16b, #15
    ext v<block2>.16b, v<block16>.16b, v<block32>.16b, #14
    tbl v<pairs>.16b, {v<block0>.16b}, v31.16b
    ushl v<pairs>.2d, v<pairs>.2d, v12.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<b0>.16b, v<digits>.16b, v13.16b
    tbl v<pairs>.16b, {v<block1>.16b}, v31.16b
    ushl v<pairs>.2d, v<pairs>.2d, v12.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<b1>.16b, v<digits>.16b, v13.16b
    tbl v<pairs>.16b, {v<block2>.16b}, v31.16b
    ushl v<pairs>.2d, v<pairs>.2d, v12.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<b2>.16b, v<digits>.16b, v13.16b
    ldp q<block0>, q<block16>, [x2, #48] // @slothy:reads=[field_buffers]
    ldr q<block32>, [x2, #80] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<block0>.16b, v<block16>.16b, #15
    ext v<block2>.16b, v<block16>.16b, v<block32>.16b, #14
    tbl v<pairs>.16b, {v<block0>.16b}, v31.16b
    ushl v<pairs>.2d, v<pairs>.2d, v12.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<v0>.16b, v<digits>.16b, v13.16b
    tbl v<pairs>.16b, {v<block1>.16b}, v31.16b
    ushl v<pairs>.2d, v<pairs>.2d, v12.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<v1>.16b, v<digits>.16b, v13.16b
    tbl v<pairs>.16b, {v<block2>.16b}, v31.16b
    ushl v<pairs>.2d, v<pairs>.2d, v12.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<v2>.16b, v<digits>.16b, v13.16b
    sub v<neg_u>.4s, v13.4s, v23.4s
    add v<sum>.4s, v<b0>.4s, v<v0>.4s
    sub v<diff>.4s, v13.4s, v<b0>.4s
    add v<diff>.4s, v<diff>.4s, v<v0>.4s
    zip1 v26.4s, v<neg_u>.4s, v20.4s
    zip1 v27.4s, v<sum>.4s, v<diff>.4s
    zip2 v<ga1>.4s, v<neg_u>.4s, v20.4s
    zip2 v28.4s, v<sum>.4s, v<diff>.4s
    sub v<neg_u>.4s, v13.4s, v24.4s
    add v<sum>.4s, v<b1>.4s, v<v1>.4s
    sub v<diff>.4s, v13.4s, v<b1>.4s
    add v<diff>.4s, v<diff>.4s, v<v1>.4s
    zip1 v<ga2>.4s, v<neg_u>.4s, v21.4s
    zip1 v29.4s, v<sum>.4s, v<diff>.4s
    zip2 v<ga3>.4s, v<neg_u>.4s, v21.4s
    zip2 v30.4s, v<sum>.4s, v<diff>.4s
    sub v<neg_u>.4s, v10.4s, v25.4s
    add v<sum>.4s, v<b2>.4s, v<v2>.4s
    sub v<diff>.4s, v10.4s, v<b2>.4s
    add v<diff>.4s, v<diff>.4s, v<v2>.4s
    zip1 v<ga4>.4s, v<neg_u>.4s, v22.4s
    zip1 v<gb4>.4s, v<sum>.4s, v<diff>.4s
    zip2 v<ga5>.4s, v<neg_u>.4s, v22.4s
    zip2 v<gb5>.4s, v<sum>.4s, v<diff>.4s
    ext v14.16b, v28.16b, v28.16b, #8
    ext v15.16b, v29.16b, v29.16b, #8
    ext v16.16b, v30.16b, v30.16b, #8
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
    umull v<column>.2d, v26.2s, v27.2s
    ushr v<signed_carry>.2d, v<column>.2d, #30
    orr v20.16b, v<column>.16b, v<column>.16b
    ext v19.16b, v27.16b, v27.16b, #8
    umull2 v<column>.2d, v26.4s, v19.4s
    umlal v<column>.2d, v26.2s, v19.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    sli v20.2d, v<column>.2d, #30
    umull v<column>.2d, v<ga1>.2s, v27.2s
    umlal2 v<column>.2d, v26.4s, v27.4s
    umlal v<column>.2d, v26.2s, v28.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    sli v20.2d, v<column>.2d, #60
    ushr v21.2d, v<column>.2d, #4
    ext v19.16b, v27.16b, v27.16b, #8
    umull2 v<column>.2d, v<ga1>.4s, v19.4s
    umlal v<column>.2d, v<ga1>.2s, v19.2s
    umlal2 v<column>.2d, v26.4s, v14.4s
    umlal v<column>.2d, v26.2s, v14.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    sli v21.2d, v<column>.2d, #26
    umull v<column>.2d, v<ga2>.2s, v27.2s
    umlal2 v<column>.2d, v<ga1>.4s, v27.4s
    umlal v<column>.2d, v<ga1>.2s, v28.2s
    umlal2 v<column>.2d, v26.4s, v28.4s
    umlal v<column>.2d, v26.2s, v29.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    sli v21.2d, v<column>.2d, #56
    ushr v22.2d, v<column>.2d, #8
    and x<a_low_top>, x<ai2>, #0xffffffff
    extr x<a_high0>, x<ai3>, x<ai2>, #32
    extr x<a_high1>, x<ai4>, x<ai3>, #32
    extr x<a_high2>, x<ai5>, x<ai4>, #32
    adds x<a_sum0>, x<ai0>, x<a_high0>
    adcs x<a_sum1>, x<ai1>, x<a_high1>
    adc x<a_sum2>, x<a_low_top>, x<a_high2>
    and x<b_low_top>, x<bd2>, #0xffffffff
    extr x<b_high0>, x<bd3>, x<bd2>, #32
    extr x<b_high1>, x<bd4>, x<bd3>, #32
    extr x<b_high2>, x<bd5>, x<bd4>, #32
    adds x<b_sum0>, x<bd0>, x<b_high0>
    adcs x<b_sum1>, x<bd1>, x<b_high1>
    adc x<b_sum2>, x<b_low_top>, x<b_high2>
    ext v19.16b, v27.16b, v27.16b, #8
    umull2 v<column>.2d, v<ga2>.4s, v19.4s
    umlal v<column>.2d, v<ga2>.2s, v19.2s
    umlal2 v<column>.2d, v<ga1>.4s, v14.4s
    umlal v<column>.2d, v<ga1>.2s, v14.2s
    umlal2 v<column>.2d, v26.4s, v15.4s
    umlal v<column>.2d, v26.2s, v15.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    sli v22.2d, v<column>.2d, #22
    umull v<column>.2d, v<ga3>.2s, v27.2s
    umlal2 v<column>.2d, v<ga2>.4s, v27.4s
    umlal v<column>.2d, v<ga2>.2s, v28.2s
    umlal2 v<column>.2d, v<ga1>.4s, v28.4s
    umlal v<column>.2d, v<ga1>.2s, v29.2s
    umlal2 v<column>.2d, v26.4s, v29.4s
    umlal v<column>.2d, v26.2s, v30.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    sli v22.2d, v<column>.2d, #52
    ushr v23.2d, v<column>.2d, #12
    ext v19.16b, v27.16b, v27.16b, #8
    umull2 v<column>.2d, v<ga3>.4s, v19.4s
    umlal v<column>.2d, v<ga3>.2s, v19.2s
    umlal2 v<column>.2d, v<ga2>.4s, v14.4s
    umlal v<column>.2d, v<ga2>.2s, v14.2s
    umlal2 v<column>.2d, v<ga1>.4s, v15.4s
    umlal v<column>.2d, v<ga1>.2s, v15.2s
    umlal2 v<column>.2d, v26.4s, v16.4s
    umlal v<column>.2d, v26.2s, v16.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    sli v23.2d, v<column>.2d, #18
    umull v<column>.2d, v<ga4>.2s, v27.2s
    umlal2 v<column>.2d, v<ga3>.4s, v27.4s
    umlal v<column>.2d, v<ga3>.2s, v28.2s
    umlal2 v<column>.2d, v<ga2>.4s, v28.4s
    umlal v<column>.2d, v<ga2>.2s, v29.2s
    umlal2 v<column>.2d, v<ga1>.4s, v29.4s
    umlal v<column>.2d, v<ga1>.2s, v30.2s
    ushr v<early_carry>.2d, v<column>.2d, #30
    and v<column>.16b, v<column>.16b, v11.16b
    umlal2 v<column>.2d, v26.4s, v30.4s
    umlal v<column>.2d, v26.2s, v<gb4>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    add v<signed_carry>.2d, v<signed_carry>.2d, v<early_carry>.2d
    sli v23.2d, v<column>.2d, #48
    ushr v24.2d, v<column>.2d, #16

    // Product row 0, shifted by 0 bits.
    mul x<product0>, x<ai0>, x<bd0>
    umulh x<row_high0>, x<ai0>, x<bd0>
    mul x<product1>, x<ai0>, x<bd1>
    umulh x<row_high1>, x<ai0>, x<bd1>
    mul x<product2>, x<ai0>, x<b_low_top>
    umulh x<row_high2>, x<ai0>, x<b_low_top>
    adds x<product1>, x<product1>, x<row_high0>
    adcs x<product2>, x<product2>, x<row_high1>
    adc x<product3>, x<row_high2>, xzr

    // Product row 1, shifted by 64 bits.
    mul x<row_low>, x<ai1>, x<bd0>
    umulh x<row_high0>, x<ai1>, x<bd0>
    adds x<product1>, x<product1>, x<row_low>
    mul x<row_low>, x<ai1>, x<bd1>
    umulh x<row_high1>, x<ai1>, x<bd1>
    adcs x<product2>, x<product2>, x<row_low>
    mul x<row_low>, x<ai1>, x<b_low_top>
    umulh x<row_high2>, x<ai1>, x<b_low_top>
    adcs x<product3>, x<product3>, x<row_low>
    adc x<product4>, xzr, xzr
    adds x<product2>, x<product2>, x<row_high0>
    adcs x<product3>, x<product3>, x<row_high1>
    adc x<product4>, x<product4>, x<row_high2>

    // Product row 2, shifted by 128 bits.
    mul x<row_low>, x<a_low_top>, x<bd0>
    umulh x<row_high0>, x<a_low_top>, x<bd0>
    adds x<product2>, x<product2>, x<row_low>
    mul x<row_low>, x<a_low_top>, x<bd1>
    umulh x<row_high1>, x<a_low_top>, x<bd1>
    adcs x<product3>, x<product3>, x<row_low>
    mul x<row_low>, x<a_low_top>, x<b_low_top>
    adcs x<product4>, x<product4>, x<row_low>
    adds x<product3>, x<product3>, x<row_high0>
    adc x<product4>, x<product4>, x<row_high1>
    ext v19.16b, v27.16b, v27.16b, #8
    umull2 v<column>.2d, v<ga4>.4s, v19.4s
    umlal v<column>.2d, v<ga4>.2s, v19.2s
    umlal2 v<column>.2d, v<ga3>.4s, v14.4s
    umlal v<column>.2d, v<ga3>.2s, v14.2s
    umlal2 v<column>.2d, v<ga2>.4s, v15.4s
    umlal v<column>.2d, v<ga2>.2s, v15.2s
    umlal2 v<column>.2d, v<ga1>.4s, v16.4s
    ushr v<early_carry>.2d, v<column>.2d, #30
    and v<column>.16b, v<column>.16b, v11.16b
    umlal v<column>.2d, v<ga1>.2s, v16.2s
    ext v19.16b, v<gb4>.16b, v<gb4>.16b, #8
    umlal2 v<column>.2d, v26.4s, v19.4s
    umlal v<column>.2d, v26.2s, v19.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    add v<signed_carry>.2d, v<signed_carry>.2d, v<early_carry>.2d
    sli v24.2d, v<column>.2d, #14
    umull v<column>.2d, v<ga5>.2s, v27.2s
    umlal2 v<column>.2d, v<ga4>.4s, v27.4s
    umlal v<column>.2d, v<ga4>.2s, v28.2s
    umlal2 v<column>.2d, v<ga3>.4s, v28.4s
    umlal v<column>.2d, v<ga3>.2s, v29.2s
    umlal2 v<column>.2d, v<ga2>.4s, v29.4s
    umlal v<column>.2d, v<ga2>.2s, v30.2s
    ushr v<early_carry>.2d, v<column>.2d, #30
    and v<column>.16b, v<column>.16b, v11.16b
    umlal2 v<column>.2d, v<ga1>.4s, v30.4s
    umlal v<column>.2d, v<ga1>.2s, v<gb4>.2s
    umlal2 v<column>.2d, v26.4s, v<gb4>.4s
    umlal v<column>.2d, v26.2s, v<gb5>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    add v<signed_carry>.2d, v<signed_carry>.2d, v<early_carry>.2d
    sli v24.2d, v<column>.2d, #44
    ushr v25.2d, v<column>.2d, #20
    ext v19.16b, v27.16b, v27.16b, #8
    umull v<column>.2d, v<ga5>.2s, v19.2s
    umlal2 v<column>.2d, v<ga4>.4s, v14.4s
    umlal v<column>.2d, v<ga4>.2s, v14.2s
    umlal2 v<column>.2d, v<ga3>.4s, v15.4s
    umlal v<column>.2d, v<ga3>.2s, v15.2s
    umlal2 v<column>.2d, v<ga2>.4s, v16.4s
    umlal v<column>.2d, v<ga2>.2s, v16.2s
    ext v19.16b, v<gb4>.16b, v<gb4>.16b, #8
    ushr v<early_carry>.2d, v<column>.2d, #30
    and v<column>.16b, v<column>.16b, v11.16b
    umlal2 v<column>.2d, v<ga1>.4s, v19.4s
    umlal v<column>.2d, v<ga1>.2s, v19.2s
    ext v19.16b, v<gb5>.16b, v<gb5>.16b, #8
    umlal2 v<column>.2d, v26.4s, v19.4s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    add v<signed_carry>.2d, v<signed_carry>.2d, v<early_carry>.2d
    sli v25.2d, v<column>.2d, #10
    umull v<column>.2d, v<ga5>.2s, v28.2s
    umlal2 v<column>.2d, v<ga4>.4s, v28.4s
    umlal v<column>.2d, v<ga4>.2s, v29.2s
    umlal2 v<column>.2d, v<ga3>.4s, v29.4s
    umlal v<column>.2d, v<ga3>.2s, v30.2s
    umlal2 v<column>.2d, v<ga2>.4s, v30.4s
    umlal v<column>.2d, v<ga2>.2s, v<gb4>.2s
    ushr v<early_carry>.2d, v<column>.2d, #30
    and v<column>.16b, v<column>.16b, v11.16b
    umlal2 v<column>.2d, v<ga1>.4s, v<gb4>.4s
    umlal v<column>.2d, v<ga1>.2s, v<gb5>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    add v<signed_carry>.2d, v<signed_carry>.2d, v<early_carry>.2d
    sli v25.2d, v<column>.2d, #40
    ushr v26.2d, v<column>.2d, #24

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

    // Product row 1, shifted by 64 bits.
    mul x<row_low>, x<a_high1>, x<b_high0>
    umulh x<row_high0>, x<a_high1>, x<b_high0>
    adds x<product6>, x<product6>, x<row_low>
    mul x<row_low>, x<a_high1>, x<b_high1>
    umulh x<row_high1>, x<a_high1>, x<b_high1>
    adcs x<product7>, x<product7>, x<row_low>
    mul x<row_low>, x<a_high1>, x<b_high2>
    umulh x<row_high2>, x<a_high1>, x<b_high2>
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
    mul x<row_low>, x<a_high2>, x<b_high2>
    umulh x<row_high2>, x<a_high2>, x<b_high2>
    adcs x<product9>, x<product9>, x<row_low>
    adc x<product10>, xzr, xzr
    adds x<product8>, x<product8>, x<row_high0>
    adcs x<product9>, x<product9>, x<row_high1>
    adc x<product10>, x<product10>, x<row_high2>
    umull v<column>.2d, v<ga5>.2s, v14.2s
    umlal2 v<column>.2d, v<ga4>.4s, v15.4s
    umlal v<column>.2d, v<ga4>.2s, v15.2s
    umlal2 v<column>.2d, v<ga3>.4s, v16.4s
    umlal v<column>.2d, v<ga3>.2s, v16.2s
    ext v19.16b, v<gb4>.16b, v<gb4>.16b, #8
    umlal2 v<column>.2d, v<ga2>.4s, v19.4s
    umlal v<column>.2d, v<ga2>.2s, v19.2s
    ext v19.16b, v<gb5>.16b, v<gb5>.16b, #8
    umlal2 v<column>.2d, v<ga1>.4s, v19.4s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    sli v26.2d, v<column>.2d, #6
    umull v<column>.2d, v<ga5>.2s, v29.2s
    umlal2 v<column>.2d, v<ga4>.4s, v29.4s
    umlal v<column>.2d, v<ga4>.2s, v30.2s
    umlal2 v<column>.2d, v<ga3>.4s, v30.4s
    umlal v<column>.2d, v<ga3>.2s, v<gb4>.2s
    umlal2 v<column>.2d, v<ga2>.4s, v<gb4>.4s
    umlal v<column>.2d, v<ga2>.2s, v<gb5>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    sli v26.2d, v<column>.2d, #36
    ushr v27.2d, v<column>.2d, #28
    umull v<column>.2d, v<ga5>.2s, v15.2s
    umlal2 v<column>.2d, v<ga4>.4s, v16.4s
    umlal v<column>.2d, v<ga4>.2s, v16.2s
    ext v19.16b, v<gb4>.16b, v<gb4>.16b, #8
    umlal2 v<column>.2d, v<ga3>.4s, v19.4s
    umlal v<column>.2d, v<ga3>.2s, v19.2s
    ext v19.16b, v<gb5>.16b, v<gb5>.16b, #8
    umlal2 v<column>.2d, v<ga2>.4s, v19.4s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    sli v27.2d, v<column>.2d, #2
    umull v<column>.2d, v<ga5>.2s, v30.2s
    umlal2 v<column>.2d, v<ga4>.4s, v30.4s
    umlal v<column>.2d, v<ga4>.2s, v<gb4>.2s
    umlal2 v<column>.2d, v<ga3>.4s, v<gb4>.4s
    umlal v<column>.2d, v<ga3>.2s, v<gb5>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    sli v27.2d, v<column>.2d, #32

    // Product row 0, shifted by 0 bits.
    mul x<middle0>, x<a_sum0>, x<b_sum0>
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
    umulh x<row_high0>, x<a_sum1>, x<b_sum0>
    adds x<middle1>, x<middle1>, x<row_low>
    mul x<row_low>, x<a_sum1>, x<b_sum1>
    umulh x<row_high1>, x<a_sum1>, x<b_sum1>
    adcs x<middle2>, x<middle2>, x<row_low>
    mul x<row_low>, x<a_sum1>, x<b_sum2>
    umulh x<row_high2>, x<a_sum1>, x<b_sum2>
    adcs x<middle3>, x<middle3>, x<row_low>
    adc x<middle4>, xzr, xzr
    adds x<middle2>, x<middle2>, x<row_high0>
    adcs x<middle3>, x<middle3>, x<row_high1>
    adc x<middle4>, x<middle4>, x<row_high2>

    // Product row 2, shifted by 128 bits.
    mul x<row_low>, x<a_sum2>, x<b_sum0>
    umulh x<row_high0>, x<a_sum2>, x<b_sum0>
    adds x<middle2>, x<middle2>, x<row_low>
    mul x<row_low>, x<a_sum2>, x<b_sum1>
    umulh x<row_high1>, x<a_sum2>, x<b_sum1>
    adcs x<middle3>, x<middle3>, x<row_low>
    mul x<row_low>, x<a_sum2>, x<b_sum2>
    umulh x<row_high2>, x<a_sum2>, x<b_sum2>
    adcs x<middle4>, x<middle4>, x<row_low>
    adc x<middle5>, xzr, xzr
    adds x<middle3>, x<middle3>, x<row_high0>
    adcs x<middle4>, x<middle4>, x<row_high1>
    adc x<middle5>, x<middle5>, x<row_high2>
    umull v<column>.2d, v<ga5>.2s, v16.2s
    ext v19.16b, v<gb4>.16b, v<gb4>.16b, #8
    umlal2 v<column>.2d, v<ga4>.4s, v19.4s
    umlal v<column>.2d, v<ga4>.2s, v19.2s
    ext v19.16b, v<gb5>.16b, v<gb5>.16b, #8
    umlal2 v<column>.2d, v<ga3>.4s, v19.4s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    sli v27.2d, v<column>.2d, #62
    ushr v28.2d, v<column>.2d, #2
    umull v<column>.2d, v<ga5>.2s, v<gb4>.2s
    umlal2 v<column>.2d, v<ga4>.4s, v<gb4>.4s
    umlal v<column>.2d, v<ga4>.2s, v<gb5>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    sli v28.2d, v<column>.2d, #28
    ext v19.16b, v<gb4>.16b, v<gb4>.16b, #8
    umull v<column>.2d, v<ga5>.2s, v19.2s
    ext v19.16b, v<gb5>.16b, v<gb5>.16b, #8
    umlal2 v<column>.2d, v<ga4>.4s, v19.4s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    sli v28.2d, v<column>.2d, #58
    ushr v29.2d, v<column>.2d, #6
    umull v<column>.2d, v<ga5>.2s, v<gb5>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sli v29.2d, v<column>.2d, #24
    ushr v30.2d, v<column>.2d, #40
    subs x<middle0>, x<middle0>, x<product0>
    sbcs x<middle1>, x<middle1>, x<product1>
    sbcs x<middle2>, x<middle2>, x<product2>
    sbcs x<middle3>, x<middle3>, x<product3>
    sbcs x<middle4>, x<middle4>, x<product4>
    sbc x<middle5>, x<middle5>, xzr
    subs x<middle0>, x<middle0>, x<product5>
    sbcs x<middle1>, x<middle1>, x<product6>
    sbcs x<middle2>, x<middle2>, x<product7>
    sbcs x<middle3>, x<middle3>, x<product8>
    sbcs x<middle4>, x<middle4>, x<product9>
    sbc x<middle5>, x<middle5>, x<product10>
    lsl x<shifted0>, x<middle0>, #32
    extr x<shifted1>, x<middle1>, x<middle0>, #32
    extr x<shifted2>, x<middle2>, x<middle1>, #32
    extr x<shifted3>, x<middle3>, x<middle2>, #32
    extr x<shifted4>, x<middle4>, x<middle3>, #32
    extr x<shifted5>, x<middle5>, x<middle4>, #32
    adds x<product2>, x<product2>, x<shifted0>
    adcs x<product3>, x<product3>, x<shifted1>
    adcs x<product4>, x<product4>, x<shifted2>
    adcs x<product5>, x<product5>, x<shifted3>
    adcs x<product6>, x<product6>, x<shifted4>
    adcs x<product7>, x<product7>, x<shifted5>
    adcs x<product8>, x<product8>, xzr
    adcs x<product9>, x<product9>, xzr
    adc x<product10>, x<product10>, xzr
    mov x<modulus_top_plus_one>, #48
    umov x<diagonal>, v20.d[0]
    adds x<dividend0>, x<diagonal>, x<product0>
    umov x<diagonal>, v21.d[0]
    adcs x<dividend1>, x<diagonal>, x<product1>
    umov x<diagonal>, v22.d[0]
    adcs x<dividend2>, x<diagonal>, x<product2>
    umov x<diagonal>, v23.d[0]
    adcs x<dividend3>, x<diagonal>, x<product3>
    umov x<diagonal>, v24.d[0]
    adcs x<dividend4>, x<diagonal>, x<product4>
    umov x<diagonal>, v25.d[0]
    adcs x<dividend5>, x<diagonal>, x<product5>
    umov x<diagonal>, v26.d[0]
    adcs x<dividend6>, x<diagonal>, x<product6>
    umov x<diagonal>, v27.d[0]
    adcs x<dividend7>, x<diagonal>, x<product7>
    umov x<diagonal>, v28.d[0]
    adcs x<dividend8>, x<diagonal>, x<product8>
    umov x<diagonal>, v29.d[0]
    adcs x<dividend9>, x<diagonal>, x<product9>
    umov x<diagonal>, v30.d[0]
    adc x<dividend10>, x<diagonal>, x<product10>

    // W = 2^64, R = W^6 and p = 48*W^5 - 1.
    // m = ((T mod R)*(1+48*W^5)) mod R. The carry from its top word is e.
    mul x<partial48>, x<dividend0>, x<modulus_top_plus_one>
    adds x<dividend5>, x<dividend5>, x<partial48>
    // U = (T + m*p)/R = (T >> 384) + floor(48*m/W) + e.
    mul x<partial48>, x<dividend1>, x<modulus_top_plus_one>
    adcs x<dividend6>, x<dividend6>, x<partial48>
    mul x<partial48>, x<dividend2>, x<modulus_top_plus_one>
    adcs x<dividend7>, x<dividend7>, x<partial48>
    mul x<partial48>, x<dividend3>, x<modulus_top_plus_one>
    adcs x<dividend8>, x<dividend8>, x<partial48>
    mul x<partial48>, x<dividend4>, x<modulus_top_plus_one>
    adcs x<dividend9>, x<dividend9>, x<partial48>
    mul x<partial48>, x<dividend5>, x<modulus_top_plus_one>
    adcs x<dividend10>, x<dividend10>, x<partial48>
    adc x<result_top>, xzr, xzr
    // Add the upper halves and bias U by one for the final subtraction.
    umulh x<partial48>, x<dividend0>, x<modulus_top_plus_one>
    add x<partial48>, x<partial48>, #1
    adds x<dividend6>, x<dividend6>, x<partial48>
    umulh x<partial48>, x<dividend1>, x<modulus_top_plus_one>
    adcs x<dividend7>, x<dividend7>, x<partial48>
    umulh x<partial48>, x<dividend2>, x<modulus_top_plus_one>
    adcs x<dividend8>, x<dividend8>, x<partial48>
    umulh x<partial48>, x<dividend3>, x<modulus_top_plus_one>
    adcs x<dividend9>, x<dividend9>, x<partial48>
    umulh x<partial48>, x<dividend4>, x<modulus_top_plus_one>
    adcs x<dividend10>, x<dividend10>, x<partial48>
    umulh x<partial48>, x<dividend5>, x<modulus_top_plus_one>
    adc x<result_top>, x<result_top>, x<partial48>

    // If S >= 48*2^320, subtract 48*2^320. Otherwise restore X = S-1.
    cmp x<result_top>, #48
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    sbcs x<dividend6>, x<dividend6>, xzr
    sbcs x<dividend7>, x<dividend7>, xzr
    sbcs x<dividend8>, x<dividend8>, xzr
    sbcs x<dividend9>, x<dividend9>, xzr
    sbcs x<dividend10>, x<dividend10>, xzr
    sbc x<result_top>, x<result_top>, xzr
    sub x<result_top>, x<result_top>, x<top_correction>
    stp x<dividend6>, x<dividend7>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<dividend8>, x<dividend9>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<dividend10>, x<result_top>, [x0, #32] // @slothy:writes=[field_buffers]
    mov x<modulus_top_plus_one>, #48
    umov x<diagonal>, v20.d[1]
    adds x<dividend0>, x<diagonal>, x<product0>
    umov x<diagonal>, v21.d[1]
    adcs x<dividend1>, x<diagonal>, x<product1>
    umov x<diagonal>, v22.d[1]
    adcs x<dividend2>, x<diagonal>, x<product2>
    umov x<diagonal>, v23.d[1]
    adcs x<dividend3>, x<diagonal>, x<product3>
    umov x<diagonal>, v24.d[1]
    adcs x<dividend4>, x<diagonal>, x<product4>
    umov x<diagonal>, v25.d[1]
    adcs x<dividend5>, x<diagonal>, x<product5>
    umov x<diagonal>, v26.d[1]
    adcs x<dividend6>, x<diagonal>, x<product6>
    umov x<diagonal>, v27.d[1]
    adcs x<dividend7>, x<diagonal>, x<product7>
    umov x<diagonal>, v28.d[1]
    adcs x<dividend8>, x<diagonal>, x<product8>
    umov x<diagonal>, v29.d[1]
    adcs x<dividend9>, x<diagonal>, x<product9>
    umov x<diagonal>, v30.d[1]
    adc x<dividend10>, x<diagonal>, x<product10>

    // W = 2^64, R = W^6 and p = 48*W^5 - 1.
    // m = ((T mod R)*(1+48*W^5)) mod R. The carry from its top word is e.
    mul x<partial48>, x<dividend0>, x<modulus_top_plus_one>
    adds x<dividend5>, x<dividend5>, x<partial48>
    // U = (T + m*p)/R = (T >> 384) + floor(48*m/W) + e.
    mul x<partial48>, x<dividend1>, x<modulus_top_plus_one>
    adcs x<dividend6>, x<dividend6>, x<partial48>
    mul x<partial48>, x<dividend2>, x<modulus_top_plus_one>
    adcs x<dividend7>, x<dividend7>, x<partial48>
    mul x<partial48>, x<dividend3>, x<modulus_top_plus_one>
    adcs x<dividend8>, x<dividend8>, x<partial48>
    mul x<partial48>, x<dividend4>, x<modulus_top_plus_one>
    adcs x<dividend9>, x<dividend9>, x<partial48>
    mul x<partial48>, x<dividend5>, x<modulus_top_plus_one>
    adcs x<dividend10>, x<dividend10>, x<partial48>
    adc x<result_top>, xzr, xzr
    // Add the upper halves and bias U by one for the final subtraction.
    umulh x<partial48>, x<dividend0>, x<modulus_top_plus_one>
    add x<partial48>, x<partial48>, #1
    adds x<dividend6>, x<dividend6>, x<partial48>
    umulh x<partial48>, x<dividend1>, x<modulus_top_plus_one>
    adcs x<dividend7>, x<dividend7>, x<partial48>
    umulh x<partial48>, x<dividend2>, x<modulus_top_plus_one>
    adcs x<dividend8>, x<dividend8>, x<partial48>
    umulh x<partial48>, x<dividend3>, x<modulus_top_plus_one>
    adcs x<dividend9>, x<dividend9>, x<partial48>
    umulh x<partial48>, x<dividend4>, x<modulus_top_plus_one>
    adcs x<dividend10>, x<dividend10>, x<partial48>
    umulh x<partial48>, x<dividend5>, x<modulus_top_plus_one>
    adc x<result_top>, x<result_top>, x<partial48>

    // If S >= 48*2^320, subtract 48*2^320. Otherwise restore X = S-1.
    cmp x<result_top>, #48
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    sbcs x<dividend6>, x<dividend6>, xzr
    sbcs x<dividend7>, x<dividend7>, xzr
    sbcs x<dividend8>, x<dividend8>, xzr
    sbcs x<dividend9>, x<dividend9>, xzr
    sbcs x<dividend10>, x<dividend10>, xzr
    sbc x<result_top>, x<result_top>, xzr
    sub x<result_top>, x<result_top>, x<top_correction>
    stp x<dividend6>, x<dividend7>, [x0, #48] // @slothy:writes=[field_buffers]
    stp x<dividend8>, x<dividend9>, [x0, #64] // @slothy:writes=[field_buffers]
    stp x<dividend10>, x<result_top>, [x0, #80] // @slothy:writes=[field_buffers]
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
.size fe3t2p324m1_xp2a1_montmul, .-fe3t2p324m1_xp2a1_montmul
.section .note.GNU-stack,"",%progbits
