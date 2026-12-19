// @id: gf_fp2_3t2p324m1_xp2a1_montmul_ulazy2p_ulazy2p__4
// @tags: fp2, montgomery, neon, lazy-input, lazy-output, fmov-pack, nested-split, fold-without-unit, paired-output
// @parent: gf_fp2_3t2p324m1_xp2a1_montmul_ulazy2p_ulazy2p__3
// @note: Add and rotate both folded Gauss quotients in SIMD and transpose only at the stores.

// x0 = out, x1 = a, x2 = b. Inputs and outputs use [0,2p). R = 2^384.
// The real coefficient comes first, with little-endian 64-bit words.
.text
.p2align 6
.global fe3t2p324m1_xp2a1_montmul_ulazy2p_ulazy2p
.type fe3t2p324m1_xp2a1_montmul_ulazy2p_ulazy2p, %function
fe3t2p324m1_xp2a1_montmul_ulazy2p_ulazy2p:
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
    adds x<da0>, x<ai0>, x<ai3>
    umull2 v<acc1>.2d, v26.4s, v14.4s
    umlal v<acc1>.2d, v26.2s, v14.2s
    usra v<acc1>.2d, v31.2d, #28
    sli v20.2d, v<acc1>.2d, #28
    adcs x<da1>, x<ai1>, x<ai4>
    adcs x<da2>, x<ai2>, x<ai5>
    csetm x<borrow_a>, cs
    adds x<db0>, x<bd0>, x<bd3>
    umull v31.2d, v<ga1>.2s, v27.2s
    umlal2 v31.2d, v26.4s, v27.4s
    umlal v31.2d, v26.2s, v28.2s
    usra v31.2d, v<acc1>.2d, #28
    sli v20.2d, v31.2d, #56
    ushr v21.2d, v31.2d, #8
    adcs x<db1>, x<bd1>, x<bd4>
    adcs x<db2>, x<bd2>, x<bd5>
    csetm x<borrow_b>, cs
    and x<masked_a>, x<db0>, x<borrow_a>
    and x<masked_b>, x<da0>, x<borrow_b>
    umull2 v<acc1>.2d, v<ga1>.4s, v14.4s
    umlal v<acc1>.2d, v<ga1>.2s, v14.2s
    umlal2 v<acc1>.2d, v26.4s, v15.4s
    umlal v<acc1>.2d, v26.2s, v15.2s
    usra v<acc1>.2d, v31.2d, #28
    sli v21.2d, v<acc1>.2d, #20
    adds x<correction>, x<masked_a>, x<masked_b>
    fmov d12, x<correction>
    and x<masked_a>, x<db1>, x<borrow_a>
    and x<masked_b>, x<da1>, x<borrow_b>
    umull v31.2d, v<ga2>.2s, v27.2s
    umlal2 v31.2d, v<ga1>.4s, v27.4s
    umlal v31.2d, v<ga1>.2s, v28.2s
    umlal2 v31.2d, v26.4s, v28.4s
    umlal v31.2d, v26.2s, v29.2s
    usra v31.2d, v<acc1>.2d, #28
    sli v21.2d, v31.2d, #48
    ushr v22.2d, v31.2d, #16
    adcs x<correction>, x<masked_a>, x<masked_b>
    ins v12.d[1], x<correction>
    and x<masked_a>, x<db2>, x<borrow_a>
    and x<masked_b>, x<da2>, x<borrow_b>
    adc x<correction>, x<masked_a>, x<masked_b>
    dup v13.2d, x<correction>
    subs x<leaf_da>, x<ai1>, x<ai0>
    umull2 v<acc1>.2d, v<ga2>.4s, v14.4s
    umlal v<acc1>.2d, v<ga2>.2s, v14.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v15.4s
    umlal v<acc1>.2d, v<ga1>.2s, v15.2s
    umlal2 v<acc1>.2d, v26.4s, v16.4s
    umlal v<acc1>.2d, v26.2s, v16.2s
    usra v<acc1>.2d, v31.2d, #28
    sli v22.2d, v<acc1>.2d, #12
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<bd1>, x<bd0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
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
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x1, x<ai0>, x<bd0>
    umulh x2, x<ai0>, x<bd0>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x1
    adcs x<leaf_cross1>, x<leaf_cross1>, x2
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    umull2 v<acc1>.2d, v<ga3>.4s, v14.4s
    umull v<half_column>.2d, v<ga3>.2s, v14.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v15.4s
    umlal v<half_column>.2d, v<ga2>.2s, v15.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v16.4s
    umlal v<half_column>.2d, v<ga1>.2s, v16.2s
    umlal2 v<acc1>.2d, v26.4s, v17.4s
    umlal v<half_column>.2d, v26.2s, v17.2s
    add v<acc1>.2d, v<acc1>.2d, v<half_column>.2d
    usra v<acc1>.2d, v31.2d, #28
    sli v23.2d, v<acc1>.2d, #4
    mul x<product2>, x<ai1>, x<bd1>
    umulh x<product3>, x<ai1>, x<bd1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product2>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product3>
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x2, x2, x<leaf_cross0>
    adcs x<product2>, x<product2>, x<leaf_cross1>
    adc x<product3>, x<product3>, x<leaf_cross2>
    mul x<leaf_lo>, x<ai0>, x<bd2>
    umull v31.2d, v<ga4>.2s, v27.2s
    umull2 v<half_column>.2d, v<ga3>.4s, v27.4s
    umlal v31.2d, v<ga3>.2s, v28.2s
    umlal2 v<half_column>.2d, v<ga2>.4s, v28.4s
    umlal v31.2d, v<ga2>.2s, v29.2s
    umlal2 v<half_column>.2d, v<ga1>.4s, v29.4s
    umlal v31.2d, v<ga1>.2s, v30.2s
    umlal2 v<half_column>.2d, v26.4s, v30.4s
    umlal v31.2d, v26.2s, v<gb4>.2s
    add v31.2d, v31.2d, v<half_column>.2d
    usra v31.2d, v<acc1>.2d, #28
    sli v23.2d, v31.2d, #32
    umulh x<leaf_carry>, x<ai0>, x<bd2>
    mul x<leaf_mid>, x<ai1>, x<bd2>
    umulh x<leaf_hi>, x<ai1>, x<bd2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adc x<product4>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<bd0>, x<ai2>
    umulh x<leaf_carry>, x<bd0>, x<ai2>
    umull2 v<acc1>.2d, v<ga4>.4s, v14.4s
    umull v<half_column>.2d, v<ga4>.2s, v14.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v15.4s
    umlal v<half_column>.2d, v<ga3>.2s, v15.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v16.4s
    umlal v<half_column>.2d, v<ga2>.2s, v16.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v17.4s
    umlal v<half_column>.2d, v<ga1>.2s, v17.2s
    umlal2 v<acc1>.2d, v26.4s, v18.4s
    umlal v<half_column>.2d, v26.2s, v18.2s
    add v<acc1>.2d, v<acc1>.2d, v<half_column>.2d
    usra v<acc1>.2d, v31.2d, #28
    sli v23.2d, v<acc1>.2d, #60
    ushr v24.2d, v<acc1>.2d, #4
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
    adds x<product4>, x<product4>, x<leaf_lo>
    umull v31.2d, v<ga5>.2s, v27.2s
    umull2 v<half_column>.2d, v<ga4>.4s, v27.4s
    umlal v31.2d, v<ga4>.2s, v28.2s
    umlal2 v<half_column>.2d, v<ga3>.4s, v28.4s
    umlal v31.2d, v<ga3>.2s, v29.2s
    umlal2 v<half_column>.2d, v<ga2>.4s, v29.4s
    umlal v31.2d, v<ga2>.2s, v30.2s
    umlal2 v<half_column>.2d, v<ga1>.4s, v30.4s
    umlal v31.2d, v<ga1>.2s, v<gb4>.2s
    umlal2 v<half_column>.2d, v26.4s, v<gb4>.4s
    umlal v31.2d, v26.2s, v<gb5>.2s
    add v31.2d, v31.2d, v<half_column>.2d
    usra v31.2d, v<acc1>.2d, #28
    sli v24.2d, v31.2d, #24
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
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    umull2 v<acc1>.2d, v<ga5>.4s, v14.4s
    umull v<half_column>.2d, v<ga5>.2s, v14.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v15.4s
    umlal v<half_column>.2d, v<ga4>.2s, v15.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v16.4s
    umlal v<half_column>.2d, v<ga3>.2s, v16.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v17.4s
    umlal v<half_column>.2d, v<ga2>.2s, v17.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v18.4s
    umlal v<half_column>.2d, v<ga1>.2s, v18.2s
    umlal2 v<acc1>.2d, v26.4s, v19.4s
    umlal v<half_column>.2d, v26.2s, v19.2s
    add v<acc1>.2d, v<acc1>.2d, v<half_column>.2d
    usra v<acc1>.2d, v31.2d, #28
    sli v24.2d, v<acc1>.2d, #52
    ushr v25.2d, v<acc1>.2d, #12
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
    adds x<product7>, x<product7>, x<leaf_cross0>
    adcs x<product8>, x<product8>, x<leaf_cross1>
    umull2 v31.2d, v<ga5>.4s, v27.4s
    umull v<half_column>.2d, v<ga5>.2s, v28.2s
    umlal2 v31.2d, v<ga4>.4s, v28.4s
    umlal v<half_column>.2d, v<ga4>.2s, v29.2s
    umlal2 v31.2d, v<ga3>.4s, v29.4s
    umlal v<half_column>.2d, v<ga3>.2s, v30.2s
    umlal2 v31.2d, v<ga2>.4s, v30.4s
    umlal v<half_column>.2d, v<ga2>.2s, v<gb4>.2s
    umlal2 v31.2d, v<ga1>.4s, v<gb4>.4s
    umlal v<half_column>.2d, v<ga1>.2s, v<gb5>.2s
    umlal2 v31.2d, v26.4s, v<gb5>.4s
    add v31.2d, v31.2d, v<half_column>.2d
    usra v31.2d, v<acc1>.2d, #28
    sli v25.2d, v31.2d, #16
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
    mul x<leaf_lo>, x<bd3>, x<ai5>
    umull2 v<acc1>.2d, v<ga5>.4s, v15.4s
    umull v<half_column>.2d, v<ga5>.2s, v15.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v16.4s
    umlal v<half_column>.2d, v<ga4>.2s, v16.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v17.4s
    umlal v<half_column>.2d, v<ga3>.2s, v17.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v18.4s
    umlal v<half_column>.2d, v<ga2>.2s, v18.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v19.4s
    umlal v<half_column>.2d, v<ga1>.2s, v19.2s
    add v<acc1>.2d, v<acc1>.2d, v<half_column>.2d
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
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    umull2 v31.2d, v<ga5>.4s, v28.4s
    umull v<half_column>.2d, v<ga5>.2s, v29.2s
    umlal2 v31.2d, v<ga4>.4s, v29.4s
    umlal v<half_column>.2d, v<ga4>.2s, v30.2s
    umlal2 v31.2d, v<ga3>.4s, v30.4s
    umlal v<half_column>.2d, v<ga3>.2s, v<gb4>.2s
    umlal2 v31.2d, v<ga2>.4s, v<gb4>.4s
    umlal v<half_column>.2d, v<ga2>.2s, v<gb5>.2s
    umlal2 v31.2d, v<ga1>.4s, v<gb5>.4s
    add v31.2d, v31.2d, v<half_column>.2d
    usra v31.2d, v<acc1>.2d, #28
    sli v26.2d, v31.2d, #8
    mul x<middle0>, x<da0>, x<db0>
    umulh x<middle1>, x<da0>, x<db0>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<middle0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<middle1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<middle2>, x<da1>, x<db1>
    umulh x<middle3>, x<da1>, x<db1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<middle2>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<middle3>
    umull2 v<acc1>.2d, v<ga5>.4s, v16.4s
    umull v<half_column>.2d, v<ga5>.2s, v16.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v17.4s
    umlal v<half_column>.2d, v<ga4>.2s, v17.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v18.4s
    umlal v<half_column>.2d, v<ga3>.2s, v18.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v19.4s
    umlal v<half_column>.2d, v<ga2>.2s, v19.2s
    add v<acc1>.2d, v<acc1>.2d, v<half_column>.2d
    usra v<acc1>.2d, v31.2d, #28
    sli v26.2d, v<acc1>.2d, #36
    and v21.16b, v26.16b, v14.16b
    ushr v<carry1>.2d, v26.2d, #32
    umlal2 v21.2d, v<even>.4s, v15.4s
    umlal2 v<carry1>.2d, v<odd>.4s, v15.4s
    usra v21.2d, v<carry0>.2d, #32
    usra v<carry1>.2d, v21.2d, #32
    sli v21.2d, v<carry1>.2d, #32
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
    mul x<leaf_lo>, x<db0>, x<da2>
    umulh x<leaf_carry>, x<db0>, x<da2>
    umull2 v31.2d, v<ga5>.4s, v29.4s
    umlal v31.2d, v<ga5>.2s, v30.2s
    umlal2 v31.2d, v<ga4>.4s, v30.4s
    umlal v31.2d, v<ga4>.2s, v<gb4>.2s
    umlal2 v31.2d, v<ga3>.4s, v<gb4>.4s
    umlal v31.2d, v<ga3>.2s, v<gb5>.2s
    umlal2 v31.2d, v<ga2>.4s, v<gb5>.4s
    usra v31.2d, v<acc1>.2d, #28
    orr v27.16b, v31.16b, v31.16b
    mul x<leaf_mid>, x<db1>, x<da2>
    umulh x<leaf_hi>, x<db1>, x<da2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    adcs x<middle4>, x<middle4>, x<leaf_hi>
    adc x<middle5>, xzr, xzr
    umull2 v<acc1>.2d, v<ga5>.4s, v17.4s
    umlal v<acc1>.2d, v<ga5>.2s, v17.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v18.4s
    umlal v<acc1>.2d, v<ga4>.2s, v18.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v19.4s
    umlal v<acc1>.2d, v<ga3>.2s, v19.2s
    usra v<acc1>.2d, v31.2d, #28
    sli v27.2d, v<acc1>.2d, #28
    mul x<leaf_lo>, x<da2>, x<db2>
    umulh x<leaf_hi>, x<da2>, x<db2>
    adds x<middle4>, x<middle4>, x<leaf_lo>
    adc x<middle5>, x<middle5>, x<leaf_hi>
    subs x<middle0>, x<middle0>, x1
    sbcs x<middle1>, x<middle1>, x2
    sbcs x<middle2>, x<middle2>, x<product2>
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
    sbcs x<middle3>, x<middle3>, x<product3>
    sbcs x<middle4>, x<middle4>, x<product4>
    sbc x<middle5>, x<middle5>, x<product5>
    subs x<middle0>, x<middle0>, x<product6>
    sbcs x<middle1>, x<middle1>, x<product7>
    sbcs x<middle2>, x<middle2>, x<product8>
    sbcs x<middle3>, x<middle3>, x<product9>
    sbcs x<middle4>, x<middle4>, x<product10>
    sbc x<middle5>, x<middle5>, xzr
    umov x<correction>, v12.d[0]
    adds x<middle3>, x<middle3>, x<correction>
    umov x<correction>, v12.d[1]
    adcs x<middle4>, x<middle4>, x<correction>
    umov x<correction>, v13.d[0]
    adc x<middle5>, x<middle5>, x<correction>
    umull2 v<acc1>.2d, v<ga5>.4s, v18.4s
    umlal v<acc1>.2d, v<ga5>.2s, v18.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v19.4s
    umlal v<acc1>.2d, v<ga4>.2s, v19.2s
    usra v<acc1>.2d, v31.2d, #28
    sli v28.2d, v<acc1>.2d, #20
    adds x<product3>, x<product3>, x<middle0>
    adcs x<product4>, x<product4>, x<middle1>
    adcs x<product5>, x<product5>, x<middle2>
    adcs x<product6>, x<product6>, x<middle3>
    adcs x<product7>, x<product7>, x<middle4>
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
    adcs x<product8>, x<product8>, x<middle5>
    adcs x<product9>, x<product9>, xzr
    adc x<product10>, x<product10>, xzr
    lsl x<shift_word>, x1, #1
    adds x<triple0>, x<shift_word>, x1
    extr x<shift_word>, x2, x1, #63
    adcs x<triple1>, x<shift_word>, x2
    extr x<shift_word>, x<product2>, x2, #63
    adcs x<triple2>, x<shift_word>, x<product2>
    extr x<shift_word>, x<product3>, x<product2>, #63
    adcs x<triple3>, x<shift_word>, x<product3>
    extr x<shift_word>, x<product4>, x<product3>, #63
    umull2 v<acc1>.2d, v<ga5>.4s, v19.4s
    umlal v<acc1>.2d, v<ga5>.2s, v19.2s
    usra v<acc1>.2d, v31.2d, #28
    sli v29.2d, v<acc1>.2d, #12
    adcs x<triple4>, x<shift_word>, x<product4>
    lsr x<shift_word>, x<product4>, #63
    adc x<triple5>, x<shift_word>, xzr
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
    lsl x<shift_word>, x<triple0>, #4
    adds x<product5>, x<product5>, x<shift_word>
    extr x<shift_word>, x<triple1>, x<triple0>, #60
    adcs x<product6>, x<product6>, x<shift_word>
    extr x<shift_word>, x<triple2>, x<triple1>, #60
    adcs x<product7>, x<product7>, x<shift_word>
    extr x<shift_word>, x<triple3>, x<triple2>, #60
    adcs x<product8>, x<product8>, x<shift_word>
    extr x<shift_word>, x<triple4>, x<triple3>, #60
    adcs x<product9>, x<product9>, x<shift_word>
    extr x<shift_word>, x<triple5>, x<triple4>, #60
    adc x<product10>, x<product10>, x<shift_word>
    dup v<common_fold>.2d, x<product5>
    add v<combined0>.2d, v20.2d, v<common_fold>.2d
    cmhi v<previous_carry>.2d, v20.2d, v<combined0>.2d
    dup v<common_fold>.2d, x<product6>
    add v<combined1>.2d, v21.2d, v<common_fold>.2d
    sub v<with_carry>.2d, v<combined1>.2d, v<previous_carry>.2d
    cmhi v<carried>.2d, v<combined1>.2d, v<with_carry>.2d
    cmhi v<previous_carry>.2d, v21.2d, v<combined1>.2d
    orr v<previous_carry>.16b, v<previous_carry>.16b, v<carried>.16b
    orr v<combined1>.16b, v<with_carry>.16b, v<with_carry>.16b
    dup v<common_fold>.2d, x<product7>
    add v<combined2>.2d, v22.2d, v<common_fold>.2d
    sub v<with_carry>.2d, v<combined2>.2d, v<previous_carry>.2d
    cmhi v<carried>.2d, v<combined2>.2d, v<with_carry>.2d
    cmhi v<previous_carry>.2d, v22.2d, v<combined2>.2d
    orr v<previous_carry>.16b, v<previous_carry>.16b, v<carried>.16b
    orr v<combined2>.16b, v<with_carry>.16b, v<with_carry>.16b
    dup v<common_fold>.2d, x<product8>
    add v<combined3>.2d, v23.2d, v<common_fold>.2d
    sub v<with_carry>.2d, v<combined3>.2d, v<previous_carry>.2d
    cmhi v<carried>.2d, v<combined3>.2d, v<with_carry>.2d
    cmhi v<previous_carry>.2d, v23.2d, v<combined3>.2d
    orr v<previous_carry>.16b, v<previous_carry>.16b, v<carried>.16b
    orr v<combined3>.16b, v<with_carry>.16b, v<with_carry>.16b
    dup v<common_fold>.2d, x<product9>
    add v<combined4>.2d, v24.2d, v<common_fold>.2d
    sub v<with_carry>.2d, v<combined4>.2d, v<previous_carry>.2d
    cmhi v<carried>.2d, v<combined4>.2d, v<with_carry>.2d
    cmhi v<previous_carry>.2d, v24.2d, v<combined4>.2d
    orr v<previous_carry>.16b, v<previous_carry>.16b, v<carried>.16b
    orr v<combined4>.16b, v<with_carry>.16b, v<with_carry>.16b
    dup v<common_fold>.2d, x<product10>
    add v<combined5>.2d, v30.2d, v<common_fold>.2d
    sub v<with_carry>.2d, v<combined5>.2d, v<previous_carry>.2d
    orr v<combined5>.16b, v<with_carry>.16b, v<with_carry>.16b
    movi v<word_factor>.4s, #48
    uzp1 v<low_halves>.4s, v<combined0>.4s, v<combined0>.4s
    uzp2 v<high_halves>.4s, v<combined0>.4s, v<combined0>.4s
    umull v<scaled_low>.2d, v<low_halves>.2s, v<word_factor>.2s
    umull v<scaled_high>.2d, v<high_halves>.2s, v<word_factor>.2s
    usra v<scaled_high>.2d, v<scaled_low>.2d, #32
    sli v<scaled_low>.2d, v<scaled_high>.2d, #32
    ushr v<scaled_high>.2d, v<scaled_high>.2d, #32
    add v<end_word>.2d, v<combined5>.2d, v<scaled_low>.2d
    cmhi v<end_carry>.2d, v<combined5>.2d, v<end_word>.2d
    sub v<scaling_top>.2d, v<scaled_high>.2d, v<end_carry>.2d
    zip1 v<store_pair>.2d, v<combined1>.2d, v<combined2>.2d
    str q<store_pair>, [x0, #0] // @slothy:writes=[field_buffers]
    zip2 v<store_pair>.2d, v<combined1>.2d, v<combined2>.2d
    str q<store_pair>, [x0, #48] // @slothy:writes=[field_buffers]
    zip1 v<store_pair>.2d, v<combined3>.2d, v<combined4>.2d
    str q<store_pair>, [x0, #16] // @slothy:writes=[field_buffers]
    zip2 v<store_pair>.2d, v<combined3>.2d, v<combined4>.2d
    str q<store_pair>, [x0, #64] // @slothy:writes=[field_buffers]
    zip1 v<store_pair>.2d, v<end_word>.2d, v<scaling_top>.2d
    str q<store_pair>, [x0, #32] // @slothy:writes=[field_buffers]
    zip2 v<store_pair>.2d, v<end_word>.2d, v<scaling_top>.2d
    str q<store_pair>, [x0, #80] // @slothy:writes=[field_buffers]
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
.size fe3t2p324m1_xp2a1_montmul_ulazy2p_ulazy2p, .-fe3t2p324m1_xp2a1_montmul_ulazy2p_ulazy2p
.section .rodata
.p2align 6
.Lmont_controls28:
.quad 0x0605040303020100, 0x0d0c0b0a0a090807
.quad 0xfffffffc00000000, 0xfffffffc00000000
.quad 0x0fffffff0fffffff, 0x0fffffff0fffffff
.quad 0x3ffffffc3ffffffc, 0x000bfffc3ffffffc
.section .note.GNU-stack,"",%progbits
