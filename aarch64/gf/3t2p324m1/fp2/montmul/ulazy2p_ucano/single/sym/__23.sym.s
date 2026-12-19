// @id: gf_fp2_3t2p324m1_xp2a1_montmul_ulazy_ucano__23
// @tags: fp2, montgomery, neon, lazy-input, canonical-output, fmov-pack, small-leaves
// @parent: gf_fp2_3t2p324m1_xp2a1_montmul_ulazy_ucano__21
// @note: Use two-digit radix-28 Karatsuba pairs in SIMD beside the nested native Karatsuba leaves.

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
    and v<bank20>.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block1>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<bank21>.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block2>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<bank22>.16b, v<digit>.16b, v30.16b
    ldr q<block0>, [x1, #48] // @slothy:reads=[field_buffers]
    ldr q<block1>, [x1, #62] // @slothy:reads=[field_buffers]
    ldr q<block2>, [x1, #76] // @slothy:reads=[field_buffers]
    tbl v<digit>.16b, {v<block0>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<bank23>.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block1>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<bank24>.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block2>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<bank25>.16b, v<digit>.16b, v30.16b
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
    sub v<neg_u>.4s, v30.4s, v<bank23>.4s
    add v<sum>.4s, v<b0>.4s, v<v0>.4s
    sub v<diff>.4s, v30.4s, v<b0>.4s
    add v<diff>.4s, v<diff>.4s, v<v0>.4s
    zip1 v<ga0>.4s, v<neg_u>.4s, v<bank20>.4s
    zip1 v<gb0>.4s, v<sum>.4s, v<diff>.4s
    zip2 v<ga1>.4s, v<neg_u>.4s, v<bank20>.4s
    zip2 v<gb1>.4s, v<sum>.4s, v<diff>.4s
    sub v<neg_u>.4s, v30.4s, v<bank24>.4s
    add v<sum>.4s, v<b1>.4s, v<v1>.4s
    sub v<diff>.4s, v30.4s, v<b1>.4s
    add v<diff>.4s, v<diff>.4s, v<v1>.4s
    zip1 v<ga2>.4s, v<neg_u>.4s, v<bank21>.4s
    zip1 v<gb2>.4s, v<sum>.4s, v<diff>.4s
    zip2 v<ga3>.4s, v<neg_u>.4s, v<bank21>.4s
    zip2 v<gb3>.4s, v<sum>.4s, v<diff>.4s
    sub v<neg_u>.4s, v31.4s, v<bank25>.4s
    add v<sum>.4s, v<b2>.4s, v<v2>.4s
    sub v<diff>.4s, v31.4s, v<b2>.4s
    add v<diff>.4s, v<diff>.4s, v<v2>.4s
    zip1 v<ga4>.4s, v<neg_u>.4s, v<bank22>.4s
    zip1 v<gb4>.4s, v<sum>.4s, v<diff>.4s
    zip2 v<ga5>.4s, v<neg_u>.4s, v<bank22>.4s
    zip2 v<gb5>.4s, v<sum>.4s, v<diff>.4s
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
    uzp1 v<digit_even>.2d, v<ga0>.2d, v<ga1>.2d
    uzp2 v<digit_odd>.2d, v<ga0>.2d, v<ga1>.2d
    add v<bank26>.4s, v<digit_even>.4s, v<digit_odd>.4s
    uzp1 v<digit_even>.2d, v<gb0>.2d, v<gb1>.2d
    uzp2 v<digit_odd>.2d, v<gb0>.2d, v<gb1>.2d
    add v<bank27>.4s, v<digit_even>.4s, v<digit_odd>.4s
    uzp1 v<digit_even>.2d, v<ga2>.2d, v<ga3>.2d
    uzp2 v<digit_odd>.2d, v<ga2>.2d, v<ga3>.2d
    add v28.4s, v<digit_even>.4s, v<digit_odd>.4s
    uzp1 v<digit_even>.2d, v<gb2>.2d, v<gb3>.2d
    uzp2 v<digit_odd>.2d, v<gb2>.2d, v<gb3>.2d
    add v29.4s, v<digit_even>.4s, v<digit_odd>.4s
    uzp1 v<digit_even>.2d, v<ga4>.2d, v<ga5>.2d
    uzp2 v<digit_odd>.2d, v<ga4>.2d, v<ga5>.2d
    add v30.4s, v<digit_even>.4s, v<digit_odd>.4s
    uzp1 v<digit_even>.2d, v<gb4>.2d, v<gb5>.2d
    uzp2 v<digit_odd>.2d, v<gb4>.2d, v<gb5>.2d
    add v31.4s, v<digit_even>.4s, v<digit_odd>.4s
    umull v<pair_sum_product>.2d, v<bank26>.2s, v<bank27>.2s
    umull v<even_product>.2d, v<ga0>.2s, v<gb0>.2s
    umull2 v<odd_product0>.2d, v<ga0>.4s, v<gb0>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #28
    orr v<bank20>.16b, v<even_product>.16b, v<even_product>.16b
    sli v<bank20>.2d, v<pair_sum_product>.2d, #28
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #28
    adds x<da0>, x<ai0>, x<ai3>
    adcs x<da1>, x<ai1>, x<ai4>
    adcs x<da2>, x<ai2>, x<ai5>
    csetm x<borrow_a>, cs
    adds x<db0>, x<bd0>, x<bd3>
    adcs x<db1>, x<bd1>, x<bd4>
    adcs x<db2>, x<bd2>, x<bd5>
    ext v<swapped>.16b, v<bank27>.16b, v<bank27>.16b, #8
    umull2 v<pair_sum_product>.2d, v<bank26>.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v<bank26>.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga1>.2s, v<gb0>.2s
    umull2 v<odd_product1>.2d, v<ga1>.4s, v<gb0>.4s
    umlal v<even_product>.2d, v<ga0>.2s, v<gb1>.2s
    umlal2 v<odd_product1>.2d, v<ga0>.4s, v<gb1>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #28
    sli v<bank20>.2d, v<even_product>.2d, #56
    ushr v<bank21>.2d, v<even_product>.2d, #8
    sli v<bank21>.2d, v<pair_sum_product>.2d, #20
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #28
    csetm x<borrow_b>, cs
    and x<masked_a>, x<db0>, x<borrow_a>
    and x<masked_b>, x<da0>, x<borrow_b>
    cmp x0, x0
    adcs x<correction>, x<masked_a>, x<masked_b>
    fmov d<bank12>, x<correction>
    and x<masked_a>, x<db1>, x<borrow_a>
    and x<masked_b>, x<da1>, x<borrow_b>
    adcs x<correction>, x<masked_a>, x<masked_b>
    ins v<bank12>.d[1], x<correction>
    and x<masked_a>, x<db2>, x<borrow_a>
    and x<masked_b>, x<da2>, x<borrow_b>
    adc x<correction>, x<masked_a>, x<masked_b>
    umull v<pair_sum_product>.2d, v28.2s, v<bank27>.2s
    umlal2 v<pair_sum_product>.2d, v<bank26>.4s, v<bank27>.4s
    umlal v<pair_sum_product>.2d, v<bank26>.2s, v29.2s
    umull v<even_product>.2d, v<ga2>.2s, v<gb0>.2s
    umull2 v<odd_product0>.2d, v<ga2>.4s, v<gb0>.4s
    umlal v<even_product>.2d, v<ga1>.2s, v<gb1>.2s
    umlal2 v<odd_product0>.2d, v<ga1>.4s, v<gb1>.4s
    umlal v<even_product>.2d, v<ga0>.2s, v<gb2>.2s
    umlal2 v<odd_product0>.2d, v<ga0>.4s, v<gb2>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #28
    sli v<bank21>.2d, v<even_product>.2d, #48
    ushr v<bank22>.2d, v<even_product>.2d, #16
    sli v<bank22>.2d, v<pair_sum_product>.2d, #12
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #28
    dup v<bank13>.2d, x<correction>
    subs x<leaf_da>, x<ai1>, x<ai0>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<bd1>, x<bd0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x1, x<ai0>, x<bd0>
    umulh x2, x<ai0>, x<bd0>
    ext v<swapped>.16b, v<bank27>.16b, v<bank27>.16b, #8
    umull2 v<pair_sum_product>.2d, v28.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v28.2s, v<swapped>.2s
    ext v<swapped>.16b, v29.16b, v29.16b, #8
    umlal2 v<pair_sum_product>.2d, v<bank26>.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v<bank26>.2s, v<swapped>.2s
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
    usra v<pair_sum_product>.2d, v<even_product>.2d, #28
    sli v<bank22>.2d, v<even_product>.2d, #40
    ushr v<bank23>.2d, v<even_product>.2d, #24
    sli v<bank23>.2d, v<pair_sum_product>.2d, #4
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #28
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x1
    adcs x<leaf_cross1>, x<leaf_cross1>, x2
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<product2>, x<ai1>, x<bd1>
    umulh x<product3>, x<ai1>, x<bd1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<product2>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product3>
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    adds x2, x2, x<leaf_cross0>
    adcs x<product2>, x<product2>, x<leaf_cross1>
    adc x<product3>, x<product3>, x<leaf_cross2>
    mul x<leaf_lo>, x<ai0>, x<bd2>
    umulh x<leaf_carry>, x<ai0>, x<bd2>
    mul x<leaf_mid>, x<ai1>, x<bd2>
    umulh x<leaf_hi>, x<ai1>, x<bd2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    umull v<pair_sum_product>.2d, v30.2s, v<bank27>.2s
    umlal2 v<pair_sum_product>.2d, v28.4s, v<bank27>.4s
    umlal v<pair_sum_product>.2d, v28.2s, v29.2s
    umlal2 v<pair_sum_product>.2d, v<bank26>.4s, v29.4s
    umlal v<pair_sum_product>.2d, v<bank26>.2s, v31.2s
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
    usra v<pair_sum_product>.2d, v<even_product>.2d, #28
    sli v<bank23>.2d, v<even_product>.2d, #32
    sli v<bank23>.2d, v<pair_sum_product>.2d, #60
    ushr v<bank24>.2d, v<pair_sum_product>.2d, #4
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #28
    adcs x<product3>, x<product3>, x<leaf_mid>
    adc x<product4>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<bd0>, x<ai2>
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
    adds x<product4>, x<product4>, x<leaf_lo>
    adc x<product5>, x<product5>, x<leaf_hi>
    subs x<leaf_da>, x<ai4>, x<ai3>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<bd4>, x<bd3>
    ext v<swapped>.16b, v<bank27>.16b, v<bank27>.16b, #8
    umull2 v<pair_sum_product>.2d, v30.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v30.2s, v<swapped>.2s
    ext v<swapped>.16b, v29.16b, v29.16b, #8
    umlal2 v<pair_sum_product>.2d, v28.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v28.2s, v<swapped>.2s
    ext v<swapped>.16b, v31.16b, v31.16b, #8
    umlal2 v<pair_sum_product>.2d, v<bank26>.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v<bank26>.2s, v<swapped>.2s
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
    usra v<pair_sum_product>.2d, v<even_product>.2d, #28
    sli v<bank24>.2d, v<even_product>.2d, #24
    sli v<bank24>.2d, v<pair_sum_product>.2d, #52
    ushr v<bank25>.2d, v<pair_sum_product>.2d, #12
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #28
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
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
    adds x<product7>, x<product7>, x<leaf_cross0>
    adcs x<product8>, x<product8>, x<leaf_cross1>
    adc x<product9>, x<product9>, x<leaf_cross2>
    mul x<leaf_lo>, x<ai3>, x<bd5>
    umulh x<leaf_carry>, x<ai3>, x<bd5>
    mul x<leaf_mid>, x<ai4>, x<bd5>
    umull2 v<pair_sum_product>.2d, v30.4s, v<bank27>.4s
    umlal v<pair_sum_product>.2d, v30.2s, v29.2s
    umlal2 v<pair_sum_product>.2d, v28.4s, v29.4s
    umlal v<pair_sum_product>.2d, v28.2s, v31.2s
    umlal2 v<pair_sum_product>.2d, v<bank26>.4s, v31.4s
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
    usra v<pair_sum_product>.2d, v<even_product>.2d, #28
    sli v<bank25>.2d, v<even_product>.2d, #16
    sli v<bank25>.2d, v<pair_sum_product>.2d, #44
    ushr v<bank26>.2d, v<pair_sum_product>.2d, #20
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #28
    movi v<bank15>.4s, #48
    movi v<bank14>.2d, #0xffffffff
    uzp1 v<even>.4s, v<bank20>.4s, v<bank21>.4s
    uzp2 v<odd>.4s, v<bank20>.4s, v<bank21>.4s
    and v<bank20>.16b, v<bank25>.16b, v<bank14>.16b
    ushr v<carry0>.2d, v<bank25>.2d, #32
    umlal v<bank20>.2d, v<even>.2s, v<bank15>.2s
    umlal v<carry0>.2d, v<odd>.2s, v<bank15>.2s
    usra v<carry0>.2d, v<bank20>.2d, #32
    sli v<bank20>.2d, v<carry0>.2d, #32
    umulh x<leaf_hi>, x<ai4>, x<bd5>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product8>, x<product8>, x<leaf_lo>
    adcs x<product9>, x<product9>, x<leaf_mid>
    adc x<product10>, x<leaf_hi>, xzr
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
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<middle0>, x<da0>, x<db0>
    ext v<swapped>.16b, v29.16b, v29.16b, #8
    umull2 v<pair_sum_product>.2d, v30.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v30.2s, v<swapped>.2s
    ext v<swapped>.16b, v31.16b, v31.16b, #8
    umlal2 v<pair_sum_product>.2d, v28.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v28.2s, v<swapped>.2s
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
    usra v<pair_sum_product>.2d, v<even_product>.2d, #28
    sli v<bank26>.2d, v<even_product>.2d, #8
    sli v<bank26>.2d, v<pair_sum_product>.2d, #36
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #28
    and v<bank21>.16b, v<bank26>.16b, v<bank14>.16b
    ushr v<carry1>.2d, v<bank26>.2d, #32
    umlal2 v<bank21>.2d, v<even>.4s, v<bank15>.4s
    umlal2 v<carry1>.2d, v<odd>.4s, v<bank15>.4s
    usra v<bank21>.2d, v<carry0>.2d, #32
    usra v<carry1>.2d, v<bank21>.2d, #32
    sli v<bank21>.2d, v<carry1>.2d, #32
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
    umull2 v<pair_sum_product>.2d, v30.4s, v29.4s
    umlal v<pair_sum_product>.2d, v30.2s, v31.2s
    umlal2 v<pair_sum_product>.2d, v28.4s, v31.4s
    umull v<even_product>.2d, v<ga5>.2s, v<gb3>.2s
    umull2 v<odd_product0>.2d, v<ga5>.4s, v<gb3>.4s
    umlal v<even_product>.2d, v<ga4>.2s, v<gb4>.2s
    umlal2 v<odd_product0>.2d, v<ga4>.4s, v<gb4>.4s
    umlal v<even_product>.2d, v<ga3>.2s, v<gb5>.2s
    umlal2 v<odd_product0>.2d, v<ga3>.4s, v<gb5>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #28
    orr v<bank27>.16b, v<even_product>.16b, v<even_product>.16b
    sli v<bank27>.2d, v<pair_sum_product>.2d, #28
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #28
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
    subs x<middle0>, x<middle0>, x1
    sbcs x<middle1>, x<middle1>, x2
    ext v<swapped>.16b, v31.16b, v31.16b, #8
    umull2 v<pair_sum_product>.2d, v30.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v30.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga5>.2s, v<gb4>.2s
    umull2 v<odd_product1>.2d, v<ga5>.4s, v<gb4>.4s
    umlal v<even_product>.2d, v<ga4>.2s, v<gb5>.2s
    umlal2 v<odd_product1>.2d, v<ga4>.4s, v<gb5>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #28
    sli v<bank27>.2d, v<even_product>.2d, #56
    ushr v28.2d, v<even_product>.2d, #8
    sli v28.2d, v<pair_sum_product>.2d, #20
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #28
    uzp1 v<even>.4s, v<bank22>.4s, v<bank23>.4s
    uzp2 v<odd>.4s, v<bank22>.4s, v<bank23>.4s
    and v<bank22>.16b, v<bank27>.16b, v<bank14>.16b
    ushr v<carry0>.2d, v<bank27>.2d, #32
    umlal v<bank22>.2d, v<even>.2s, v<bank15>.2s
    umlal v<carry0>.2d, v<odd>.2s, v<bank15>.2s
    usra v<bank22>.2d, v<carry1>.2d, #32
    usra v<carry0>.2d, v<bank22>.2d, #32
    sli v<bank22>.2d, v<carry0>.2d, #32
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
    adcs x<middle4>, x<middle4>, x<correction>
    umov x<correction>, v<bank13>.d[0]
    adc x<middle5>, x<middle5>, x<correction>
    adds x<product3>, x<product3>, x<middle0>
    adcs x<product4>, x<product4>, x<middle1>
    adcs x<product5>, x<product5>, x<middle2>
    adcs x<product6>, x<product6>, x<middle3>
    umull2 v<pair_sum_product>.2d, v30.4s, v31.4s
    umull v<even_product>.2d, v<ga5>.2s, v<gb5>.2s
    umull2 v<odd_product0>.2d, v<ga5>.4s, v<gb5>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #28
    sli v28.2d, v<even_product>.2d, #48
    ushr v29.2d, v<even_product>.2d, #16
    sli v29.2d, v<pair_sum_product>.2d, #12
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #28
    sli v29.2d, v<odd_product0>.2d, #40
    ushr v30.2d, v<odd_product0>.2d, #24
    and v<bank23>.16b, v28.16b, v<bank14>.16b
    ushr v<carry1>.2d, v28.2d, #32
    umlal2 v<bank23>.2d, v<even>.4s, v<bank15>.4s
    umlal2 v<carry1>.2d, v<odd>.4s, v<bank15>.4s
    usra v<bank23>.2d, v<carry0>.2d, #32
    usra v<carry1>.2d, v<bank23>.2d, #32
    sli v<bank23>.2d, v<carry1>.2d, #32
    uzp1 v<even>.4s, v<bank24>.4s, v<bank24>.4s
    uzp2 v<odd>.4s, v<bank24>.4s, v<bank24>.4s
    and v<bank24>.16b, v29.16b, v<bank14>.16b
    ushr v<carry0>.2d, v29.2d, #32
    umlal v<bank24>.2d, v<even>.2s, v<bank15>.2s
    umlal v<carry0>.2d, v<odd>.2s, v<bank15>.2s
    usra v<bank24>.2d, v<carry1>.2d, #32
    usra v<carry0>.2d, v<bank24>.2d, #32
    sli v<bank24>.2d, v<carry0>.2d, #32
    usra v30.2d, v<carry0>.2d, #32
    adcs x<product7>, x<product7>, x<middle4>
    adcs x<product8>, x<product8>, x<middle5>
    adcs x<product9>, x<product9>, xzr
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
    mul x<fold_part>, x<product4>, x<modulus_top_plus_one>
    adcs x<product9>, x<product9>, x<fold_part>
    adc x<product10>, x<product10>, xzr
    umulh x<fold_part>, x1, x<modulus_top_plus_one>
    adds x<product6>, x<product6>, x<fold_part>
    umulh x<fold_part>, x2, x<modulus_top_plus_one>
    adcs x<product7>, x<product7>, x<fold_part>
    umulh x<fold_part>, x<product2>, x<modulus_top_plus_one>
    adcs x<product8>, x<product8>, x<fold_part>
    umulh x<fold_part>, x<product3>, x<modulus_top_plus_one>
    adcs x<product9>, x<product9>, x<fold_part>
    umulh x<fold_part>, x<product4>, x<modulus_top_plus_one>
    adc x<product10>, x<product10>, x<fold_part>
    umov x<term>, v<bank20>.d[0]
    adds x<total0>, x<product5>, x<term>
    umov x<term>, v<bank21>.d[0]
    adcs x<total1>, x<product6>, x<term>
    umov x<term>, v<bank22>.d[0]
    adcs x<total2>, x<product7>, x<term>
    umov x<term>, v<bank23>.d[0]
    adcs x<total3>, x<product8>, x<term>
    umov x<term>, v<bank24>.d[0]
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
    umov x<term>, v<bank20>.d[1]
    adds x<total0>, x<product5>, x<term>
    umov x<term>, v<bank21>.d[1]
    adcs x<total1>, x<product6>, x<term>
    umov x<term>, v<bank22>.d[1]
    adcs x<total2>, x<product7>, x<term>
    umov x<term>, v<bank23>.d[1]
    adcs x<total3>, x<product8>, x<term>
    umov x<term>, v<bank24>.d[1]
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
