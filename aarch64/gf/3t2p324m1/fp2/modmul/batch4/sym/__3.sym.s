// @id: gf_fp2_4x_3t2p324m1_xp2a1_modmul__3
// @tags: fp2, batch, canonical, neon, fmov-pack, paired-reduction
// @parent: gf_fp2_4x_3t2p324m1_xp2a1_modmul__2
// @note: Use split scalar Gauss multiplication and reduce both coefficients together in each iteration.

// x0 = out, x1 = a, x2 = b. Operands and results are canonical.
.text
.p2align 6
.global fe3t2p324m1_xp2a1_mul4
.type fe3t2p324m1_xp2a1_mul4, %function
fe3t2p324m1_xp2a1_mul4:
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
    mov x<digit_shift>, #0xfffffffc00000000
    dup v29.2d, x<digit_shift>
    movi v30.16b, #255
    ushr v30.4s, v30.4s, #4
    movz x<index>, #256
    movk x<index>, #770, lsl #16
    movk x<index>, #1027, lsl #32
    movk x<index>, #1541, lsl #48
    fmov d28, x<index>
    movz x<index>, #2055
    movk x<index>, #2569, lsl #16
    movk x<index>, #2826, lsl #32
    movk x<index>, #3340, lsl #48
    ins v28.d[1], x<index>
    ldp q<block0>, q<block16>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr q<block32>, [x1, #32] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<block0>.16b, v<block16>.16b, #14
    ext v<block2>.16b, v<block16>.16b, v<block32>.16b, #12
    tbl v<digit>.16b, {v<block0>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<a0>.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block1>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<a1>.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block2>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<a2>.16b, v<digit>.16b, v30.16b
    ldp q<block0>, q<block16>, [x1, #48] // @slothy:reads=[field_buffers]
    ldr q<block32>, [x1, #80] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<block0>.16b, v<block16>.16b, #14
    ext v<block2>.16b, v<block16>.16b, v<block32>.16b, #12
    tbl v<digit>.16b, {v<block0>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<u0>.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block1>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<u1>.16b, v<digit>.16b, v30.16b
    tbl v<digit>.16b, {v<block2>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<u2>.16b, v<digit>.16b, v30.16b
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
    sub v<ad>.4s, v<a0>.4s, v<u0>.4s
    add v<as>.4s, v<a0>.4s, v<u0>.4s
    zip1 v<ga0>.4s, v<ad>.4s, v<as>.4s
    zip1 v<gb0>.4s, v<b0>.4s, v<v0>.4s
    zip2 v<ga1>.4s, v<ad>.4s, v<as>.4s
    zip2 v<gb1>.4s, v<b0>.4s, v<v0>.4s
    sub v<ad>.4s, v<a1>.4s, v<u1>.4s
    add v<as>.4s, v<a1>.4s, v<u1>.4s
    zip1 v<ga2>.4s, v<ad>.4s, v<as>.4s
    zip1 v<gb2>.4s, v<b1>.4s, v<v1>.4s
    zip2 v<ga3>.4s, v<ad>.4s, v<as>.4s
    zip2 v<gb3>.4s, v<b1>.4s, v<v1>.4s
    sub v<ad>.4s, v<a2>.4s, v<u2>.4s
    add v<as>.4s, v<a2>.4s, v<u2>.4s
    zip1 v<ga4>.4s, v<ad>.4s, v<as>.4s
    zip1 v<gb4>.4s, v<b2>.4s, v<v2>.4s
    zip2 v<ga5>.4s, v<ad>.4s, v<as>.4s
    zip2 v<gb5>.4s, v<b2>.4s, v<v2>.4s
    ldp x<br0>, x<br1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<br2>, x<br3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<br4>, x<br5>, [x2, #32] // @slothy:reads=[field_buffers]
    ldp x<bi0>, x<bi1>, [x2, #48] // @slothy:reads=[field_buffers]
    ldp x<bi2>, x<bi3>, [x2, #64] // @slothy:reads=[field_buffers]
    ldp x<bi4>, x<bi5>, [x2, #80] // @slothy:reads=[field_buffers]
    cmp x<br5>, #48
    sbcs x<bd0>, x<br0>, x<bi0>
    sbcs x<bd1>, x<br1>, x<bi1>
    sbcs x<bd2>, x<br2>, x<bi2>
    sbcs x<bd3>, x<br3>, x<bi3>
    sbcs x<bd4>, x<br4>, x<bi4>
    sbc x<bd5>, x<br5>, x<bi5>
    add x<bd5>, x<bd5>, #48
    ldp x<ai0>, x<ai1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<ai2>, x<ai3>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<ai4>, x<ai5>, [x1, #80] // @slothy:reads=[field_buffers]
    smull v<column>.2d, v<ga0>.2s, v<gb0>.2s
    sshr v<signed_carry>.2d, v<column>.2d, #28
    orr v20.16b, v<column>.16b, v<column>.16b
    ext v<swapped>.16b, v<gb0>.16b, v<gb0>.16b, #8
    smull2 v<column>.2d, v<ga0>.4s, v<swapped>.4s
    smlal v<column>.2d, v<ga0>.2s, v<swapped>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #28
    sli v20.2d, v<column>.2d, #28
    smull v<column>.2d, v<ga1>.2s, v<gb0>.2s
    smlal2 v<column>.2d, v<ga0>.4s, v<gb0>.4s
    smlal v<column>.2d, v<ga0>.2s, v<gb1>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #28
    sli v20.2d, v<column>.2d, #56
    sshr v21.2d, v<column>.2d, #8
    ext v<swapped>.16b, v<gb0>.16b, v<gb0>.16b, #8
    smull2 v<column>.2d, v<ga1>.4s, v<swapped>.4s
    smlal v<column>.2d, v<ga1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb1>.16b, v<gb1>.16b, #8
    smlal2 v<column>.2d, v<ga0>.4s, v<swapped>.4s
    smlal v<column>.2d, v<ga0>.2s, v<swapped>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #28
    sli v21.2d, v<column>.2d, #20
    smull v<column>.2d, v<ga2>.2s, v<gb0>.2s
    smlal2 v<column>.2d, v<ga1>.4s, v<gb0>.4s
    smlal v<column>.2d, v<ga1>.2s, v<gb1>.2s
    smlal2 v<column>.2d, v<ga0>.4s, v<gb1>.4s
    smlal v<column>.2d, v<ga0>.2s, v<gb2>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #28
    sli v21.2d, v<column>.2d, #48
    sshr v22.2d, v<column>.2d, #16
    // Subtractive split at bit 192. Keep the absolute differences in registers.
    subs x<da0>, x<ai3>, x<ai0>
    sbcs x<da1>, x<ai4>, x<ai1>
    sbcs x<da2>, x<ai5>, x<ai2>
    csetm x<da_mask>, cc
    eor x<da0>, x<da0>, x<da_mask>
    eor x<da1>, x<da1>, x<da_mask>
    eor x<da2>, x<da2>, x<da_mask>
    and x<da_bit>, x<da_mask>, #1
    adds x<da0>, x<da0>, x<da_bit>
    adcs x<da1>, x<da1>, xzr
    adc x<da2>, x<da2>, xzr
    subs x<db0>, x<bd3>, x<bd0>
    sbcs x<db1>, x<bd4>, x<bd1>
    sbcs x<db2>, x<bd5>, x<bd2>
    csetm x<db_mask>, cc
    eor x<db0>, x<db0>, x<db_mask>
    eor x<db1>, x<db1>, x<db_mask>
    eor x<db2>, x<db2>, x<db_mask>
    and x<db_bit>, x<db_mask>, #1
    adds x<db0>, x<db0>, x<db_bit>
    adcs x<db1>, x<db1>, xzr
    adc x<db2>, x<db2>, xzr
    eon x<negative>, x<da_mask>, x<db_mask>

    ext v<swapped>.16b, v<gb0>.16b, v<gb0>.16b, #8
    smull2 v<column>.2d, v<ga2>.4s, v<swapped>.4s
    smlal v<column>.2d, v<ga2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb1>.16b, v<gb1>.16b, #8
    smlal2 v<column>.2d, v<ga1>.4s, v<swapped>.4s
    smlal v<column>.2d, v<ga1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb2>.16b, v<gb2>.16b, #8
    smlal2 v<column>.2d, v<ga0>.4s, v<swapped>.4s
    smlal v<column>.2d, v<ga0>.2s, v<swapped>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #28
    sli v22.2d, v<column>.2d, #12
    smull v<column>.2d, v<ga3>.2s, v<gb0>.2s
    smlal2 v<column>.2d, v<ga2>.4s, v<gb0>.4s
    smlal v<column>.2d, v<ga2>.2s, v<gb1>.2s
    smlal2 v<column>.2d, v<ga1>.4s, v<gb1>.4s
    smlal v<column>.2d, v<ga1>.2s, v<gb2>.2s
    smlal2 v<column>.2d, v<ga0>.4s, v<gb2>.4s
    smlal v<column>.2d, v<ga0>.2s, v<gb3>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #28
    sli v22.2d, v<column>.2d, #40
    sshr v23.2d, v<column>.2d, #24
    ext v<swapped>.16b, v<gb0>.16b, v<gb0>.16b, #8
    smull2 v<column>.2d, v<ga3>.4s, v<swapped>.4s
    smlal v<column>.2d, v<ga3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb1>.16b, v<gb1>.16b, #8
    smlal2 v<column>.2d, v<ga2>.4s, v<swapped>.4s
    smlal v<column>.2d, v<ga2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb2>.16b, v<gb2>.16b, #8
    smlal2 v<column>.2d, v<ga1>.4s, v<swapped>.4s
    smlal v<column>.2d, v<ga1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb3>.16b, v<gb3>.16b, #8
    smlal2 v<column>.2d, v<ga0>.4s, v<swapped>.4s
    smlal v<column>.2d, v<ga0>.2s, v<swapped>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #28
    sli v23.2d, v<column>.2d, #4
    smull v<column>.2d, v<ga4>.2s, v<gb0>.2s
    smlal2 v<column>.2d, v<ga3>.4s, v<gb0>.4s
    smlal v<column>.2d, v<ga3>.2s, v<gb1>.2s
    smlal2 v<column>.2d, v<ga2>.4s, v<gb1>.4s
    smlal v<column>.2d, v<ga2>.2s, v<gb2>.2s
    smlal2 v<column>.2d, v<ga1>.4s, v<gb2>.4s
    smlal v<column>.2d, v<ga1>.2s, v<gb3>.2s
    smlal2 v<column>.2d, v<ga0>.4s, v<gb3>.4s
    smlal v<column>.2d, v<ga0>.2s, v<gb4>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #28
    sli v23.2d, v<column>.2d, #32
    // Low diagonal.

    // Product row 0, shifted by 0 bits.
    mul x<product0>, x<ai0>, x<bd0>
    umulh x<row_high0>, x<ai0>, x<bd0>
    mul x<product1>, x<ai0>, x<bd1>
    umulh x<row_high1>, x<ai0>, x<bd1>
    mul x<product2>, x<ai0>, x<bd2>
    umulh x<row_high2>, x<ai0>, x<bd2>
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
    mul x<row_low>, x<ai1>, x<bd2>
    umulh x<row_high2>, x<ai1>, x<bd2>
    adcs x<product3>, x<product3>, x<row_low>
    adc x<product4>, xzr, xzr
    adds x<product2>, x<product2>, x<row_high0>
    adcs x<product3>, x<product3>, x<row_high1>
    adc x<product4>, x<product4>, x<row_high2>

    // Product row 2, shifted by 128 bits.
    mul x<row_low>, x<ai2>, x<bd0>
    umulh x<row_high0>, x<ai2>, x<bd0>
    adds x<product2>, x<product2>, x<row_low>
    mul x<row_low>, x<ai2>, x<bd1>
    umulh x<row_high1>, x<ai2>, x<bd1>
    adcs x<product3>, x<product3>, x<row_low>
    mul x<row_low>, x<ai2>, x<bd2>
    umulh x<row_high2>, x<ai2>, x<bd2>
    adcs x<product4>, x<product4>, x<row_low>
    adc x<product5>, xzr, xzr
    adds x<product3>, x<product3>, x<row_high0>
    adcs x<product4>, x<product4>, x<row_high1>
    adc x<product5>, x<product5>, x<row_high2>

    ext v<swapped>.16b, v<gb0>.16b, v<gb0>.16b, #8
    smull2 v<column>.2d, v<ga4>.4s, v<swapped>.4s
    smlal v<column>.2d, v<ga4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb1>.16b, v<gb1>.16b, #8
    smlal2 v<column>.2d, v<ga3>.4s, v<swapped>.4s
    smlal v<column>.2d, v<ga3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb2>.16b, v<gb2>.16b, #8
    smlal2 v<column>.2d, v<ga2>.4s, v<swapped>.4s
    smlal v<column>.2d, v<ga2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb3>.16b, v<gb3>.16b, #8
    smlal2 v<column>.2d, v<ga1>.4s, v<swapped>.4s
    smlal v<column>.2d, v<ga1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb4>.16b, v<gb4>.16b, #8
    smlal2 v<column>.2d, v<ga0>.4s, v<swapped>.4s
    smlal v<column>.2d, v<ga0>.2s, v<swapped>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #28
    sli v23.2d, v<column>.2d, #60
    sshr v24.2d, v<column>.2d, #4
    smull v<column>.2d, v<ga5>.2s, v<gb0>.2s
    smlal2 v<column>.2d, v<ga4>.4s, v<gb0>.4s
    smlal v<column>.2d, v<ga4>.2s, v<gb1>.2s
    smlal2 v<column>.2d, v<ga3>.4s, v<gb1>.4s
    smlal v<column>.2d, v<ga3>.2s, v<gb2>.2s
    smlal2 v<column>.2d, v<ga2>.4s, v<gb2>.4s
    smlal v<column>.2d, v<ga2>.2s, v<gb3>.2s
    smlal2 v<column>.2d, v<ga1>.4s, v<gb3>.4s
    smlal v<column>.2d, v<ga1>.2s, v<gb4>.2s
    smlal2 v<column>.2d, v<ga0>.4s, v<gb4>.4s
    smlal v<column>.2d, v<ga0>.2s, v<gb5>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #28
    sli v24.2d, v<column>.2d, #24
    ext v<swapped>.16b, v<gb0>.16b, v<gb0>.16b, #8
    smull2 v<column>.2d, v<ga5>.4s, v<swapped>.4s
    smlal v<column>.2d, v<ga5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb1>.16b, v<gb1>.16b, #8
    smlal2 v<column>.2d, v<ga4>.4s, v<swapped>.4s
    smlal v<column>.2d, v<ga4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb2>.16b, v<gb2>.16b, #8
    smlal2 v<column>.2d, v<ga3>.4s, v<swapped>.4s
    smlal v<column>.2d, v<ga3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb3>.16b, v<gb3>.16b, #8
    smlal2 v<column>.2d, v<ga2>.4s, v<swapped>.4s
    smlal v<column>.2d, v<ga2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb4>.16b, v<gb4>.16b, #8
    smlal2 v<column>.2d, v<ga1>.4s, v<swapped>.4s
    smlal v<column>.2d, v<ga1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb5>.16b, v<gb5>.16b, #8
    smlal2 v<column>.2d, v<ga0>.4s, v<swapped>.4s
    smlal v<column>.2d, v<ga0>.2s, v<swapped>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #28
    sli v24.2d, v<column>.2d, #52
    sshr v25.2d, v<column>.2d, #12
    smull2 v<column>.2d, v<ga5>.4s, v<gb0>.4s
    smlal v<column>.2d, v<ga5>.2s, v<gb1>.2s
    smlal2 v<column>.2d, v<ga4>.4s, v<gb1>.4s
    smlal v<column>.2d, v<ga4>.2s, v<gb2>.2s
    smlal2 v<column>.2d, v<ga3>.4s, v<gb2>.4s
    smlal v<column>.2d, v<ga3>.2s, v<gb3>.2s
    smlal2 v<column>.2d, v<ga2>.4s, v<gb3>.4s
    smlal v<column>.2d, v<ga2>.2s, v<gb4>.2s
    smlal2 v<column>.2d, v<ga1>.4s, v<gb4>.4s
    smlal v<column>.2d, v<ga1>.2s, v<gb5>.2s
    smlal2 v<column>.2d, v<ga0>.4s, v<gb5>.4s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #28
    sli v25.2d, v<column>.2d, #16
    // The upper inputs are smaller than 2^135, so their product fits in five words.

    // Product row 0, shifted by 0 bits.
    mul x<product6>, x<ai3>, x<bd3>
    umulh x<row_high0>, x<ai3>, x<bd3>
    mul x<product7>, x<ai3>, x<bd4>
    umulh x<row_high1>, x<ai3>, x<bd4>
    mul x<product8>, x<ai3>, x<bd5>
    umulh x<row_high2>, x<ai3>, x<bd5>
    adds x<product7>, x<product7>, x<row_high0>
    adcs x<product8>, x<product8>, x<row_high1>
    adc x<product9>, x<row_high2>, xzr

    // Product row 1, shifted by 64 bits.
    mul x<row_low>, x<ai4>, x<bd3>
    umulh x<row_high0>, x<ai4>, x<bd3>
    adds x<product7>, x<product7>, x<row_low>
    mul x<row_low>, x<ai4>, x<bd4>
    umulh x<row_high1>, x<ai4>, x<bd4>
    adcs x<product8>, x<product8>, x<row_low>
    mul x<row_low>, x<ai4>, x<bd5>
    umulh x<row_high2>, x<ai4>, x<bd5>
    adcs x<product9>, x<product9>, x<row_low>
    adc x<product10>, xzr, xzr
    adds x<product8>, x<product8>, x<row_high0>
    adcs x<product9>, x<product9>, x<row_high1>
    adc x<product10>, x<product10>, x<row_high2>

    // Product row 2, shifted by 128 bits.
    mul x<row_low>, x<ai5>, x<bd3>
    umulh x<row_high0>, x<ai5>, x<bd3>
    adds x<product8>, x<product8>, x<row_low>
    mul x<row_low>, x<ai5>, x<bd4>
    umulh x<row_high1>, x<ai5>, x<bd4>
    adcs x<product9>, x<product9>, x<row_low>
    mul x<row_low>, x<ai5>, x<bd5>
    adcs x<product10>, x<product10>, x<row_low>
    adds x<product9>, x<product9>, x<row_high0>
    adc x<product10>, x<product10>, x<row_high1>

    ext v<swapped>.16b, v<gb1>.16b, v<gb1>.16b, #8
    smull2 v<column>.2d, v<ga5>.4s, v<swapped>.4s
    smlal v<column>.2d, v<ga5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb2>.16b, v<gb2>.16b, #8
    smlal2 v<column>.2d, v<ga4>.4s, v<swapped>.4s
    smlal v<column>.2d, v<ga4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb3>.16b, v<gb3>.16b, #8
    smlal2 v<column>.2d, v<ga3>.4s, v<swapped>.4s
    smlal v<column>.2d, v<ga3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb4>.16b, v<gb4>.16b, #8
    smlal2 v<column>.2d, v<ga2>.4s, v<swapped>.4s
    smlal v<column>.2d, v<ga2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb5>.16b, v<gb5>.16b, #8
    smlal2 v<column>.2d, v<ga1>.4s, v<swapped>.4s
    smlal v<column>.2d, v<ga1>.2s, v<swapped>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #28
    sli v25.2d, v<column>.2d, #44
    sshr v26.2d, v<column>.2d, #20
    smull2 v<column>.2d, v<ga5>.4s, v<gb1>.4s
    smlal v<column>.2d, v<ga5>.2s, v<gb2>.2s
    smlal2 v<column>.2d, v<ga4>.4s, v<gb2>.4s
    smlal v<column>.2d, v<ga4>.2s, v<gb3>.2s
    smlal2 v<column>.2d, v<ga3>.4s, v<gb3>.4s
    smlal v<column>.2d, v<ga3>.2s, v<gb4>.2s
    smlal2 v<column>.2d, v<ga2>.4s, v<gb4>.4s
    smlal v<column>.2d, v<ga2>.2s, v<gb5>.2s
    smlal2 v<column>.2d, v<ga1>.4s, v<gb5>.4s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #28
    sli v26.2d, v<column>.2d, #8
    ext v<swapped>.16b, v<gb2>.16b, v<gb2>.16b, #8
    smull2 v<column>.2d, v<ga5>.4s, v<swapped>.4s
    smlal v<column>.2d, v<ga5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb3>.16b, v<gb3>.16b, #8
    smlal2 v<column>.2d, v<ga4>.4s, v<swapped>.4s
    smlal v<column>.2d, v<ga4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb4>.16b, v<gb4>.16b, #8
    smlal2 v<column>.2d, v<ga3>.4s, v<swapped>.4s
    smlal v<column>.2d, v<ga3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb5>.16b, v<gb5>.16b, #8
    smlal2 v<column>.2d, v<ga2>.4s, v<swapped>.4s
    smlal v<column>.2d, v<ga2>.2s, v<swapped>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #28
    sli v26.2d, v<column>.2d, #36
    smull2 v<column>.2d, v<ga5>.4s, v<gb2>.4s
    smlal v<column>.2d, v<ga5>.2s, v<gb3>.2s
    smlal2 v<column>.2d, v<ga4>.4s, v<gb3>.4s
    smlal v<column>.2d, v<ga4>.2s, v<gb4>.2s
    smlal2 v<column>.2d, v<ga3>.4s, v<gb4>.4s
    smlal v<column>.2d, v<ga3>.2s, v<gb5>.2s
    smlal2 v<column>.2d, v<ga2>.4s, v<gb5>.4s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #28
    orr v27.16b, v<column>.16b, v<column>.16b
    // Absolute difference product.

    // Product row 0, shifted by 0 bits.
    mul x<middle0>, x<da0>, x<db0>
    umulh x<row_high0>, x<da0>, x<db0>
    mul x<middle1>, x<da0>, x<db1>
    umulh x<row_high1>, x<da0>, x<db1>
    mul x<middle2>, x<da0>, x<db2>
    umulh x<row_high2>, x<da0>, x<db2>
    adds x<middle1>, x<middle1>, x<row_high0>
    adcs x<middle2>, x<middle2>, x<row_high1>
    adc x<middle3>, x<row_high2>, xzr

    // Product row 1, shifted by 64 bits.
    mul x<row_low>, x<da1>, x<db0>
    umulh x<row_high0>, x<da1>, x<db0>
    adds x<middle1>, x<middle1>, x<row_low>
    mul x<row_low>, x<da1>, x<db1>
    umulh x<row_high1>, x<da1>, x<db1>
    adcs x<middle2>, x<middle2>, x<row_low>
    mul x<row_low>, x<da1>, x<db2>
    umulh x<row_high2>, x<da1>, x<db2>
    adcs x<middle3>, x<middle3>, x<row_low>
    adc x<middle4>, xzr, xzr
    adds x<middle2>, x<middle2>, x<row_high0>
    adcs x<middle3>, x<middle3>, x<row_high1>
    adc x<middle4>, x<middle4>, x<row_high2>

    // Product row 2, shifted by 128 bits.
    mul x<row_low>, x<da2>, x<db0>
    umulh x<row_high0>, x<da2>, x<db0>
    adds x<middle2>, x<middle2>, x<row_low>
    mul x<row_low>, x<da2>, x<db1>
    umulh x<row_high1>, x<da2>, x<db1>
    adcs x<middle3>, x<middle3>, x<row_low>
    mul x<row_low>, x<da2>, x<db2>
    umulh x<row_high2>, x<da2>, x<db2>
    adcs x<middle4>, x<middle4>, x<row_low>
    adc x<middle5>, xzr, xzr
    adds x<middle3>, x<middle3>, x<row_high0>
    adcs x<middle4>, x<middle4>, x<row_high1>
    adc x<middle5>, x<middle5>, x<row_high2>

    ext v<swapped>.16b, v<gb3>.16b, v<gb3>.16b, #8
    smull2 v<column>.2d, v<ga5>.4s, v<swapped>.4s
    smlal v<column>.2d, v<ga5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb4>.16b, v<gb4>.16b, #8
    smlal2 v<column>.2d, v<ga4>.4s, v<swapped>.4s
    smlal v<column>.2d, v<ga4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb5>.16b, v<gb5>.16b, #8
    smlal2 v<column>.2d, v<ga3>.4s, v<swapped>.4s
    smlal v<column>.2d, v<ga3>.2s, v<swapped>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #28
    sli v27.2d, v<column>.2d, #28
    smull2 v<column>.2d, v<ga5>.4s, v<gb3>.4s
    smlal v<column>.2d, v<ga5>.2s, v<gb4>.2s
    smlal2 v<column>.2d, v<ga4>.4s, v<gb4>.4s
    smlal v<column>.2d, v<ga4>.2s, v<gb5>.2s
    smlal2 v<column>.2d, v<ga3>.4s, v<gb5>.4s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #28
    sli v27.2d, v<column>.2d, #56
    sshr v28.2d, v<column>.2d, #8
    ext v<swapped>.16b, v<gb4>.16b, v<gb4>.16b, #8
    smull2 v<column>.2d, v<ga5>.4s, v<swapped>.4s
    smlal v<column>.2d, v<ga5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb5>.16b, v<gb5>.16b, #8
    smlal2 v<column>.2d, v<ga4>.4s, v<swapped>.4s
    smlal v<column>.2d, v<ga4>.2s, v<swapped>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #28
    sli v28.2d, v<column>.2d, #20
    smull2 v<column>.2d, v<ga5>.4s, v<gb4>.4s
    smlal v<column>.2d, v<ga5>.2s, v<gb5>.2s
    smlal2 v<column>.2d, v<ga4>.4s, v<gb5>.4s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #28
    sli v28.2d, v<column>.2d, #48
    sshr v29.2d, v<column>.2d, #16
    ext v<swapped>.16b, v<gb5>.16b, v<gb5>.16b, #8
    smull2 v<column>.2d, v<ga5>.4s, v<swapped>.4s
    smlal v<column>.2d, v<ga5>.2s, v<swapped>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sshr v<signed_carry>.2d, v<column>.2d, #28
    sli v29.2d, v<column>.2d, #12
    smull2 v<column>.2d, v<ga5>.4s, v<gb5>.4s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sli v29.2d, v<column>.2d, #40
    sshr v30.2d, v<column>.2d, #24
    // Merge the diagonals and signed difference into the middle 384-bit coefficient.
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
    fmov d14, x<product0>
    ins v14.d[1], x<product1>
    fmov d15, x<product2>
    ins v15.d[1], x<product3>
    fmov d16, x<product4>
    ins v16.d[1], x<product5>
    fmov d17, x<product6>
    ins v17.d[1], x<product7>
    fmov d18, x<product8>
    ins v18.d[1], x<product9>
    dup v19.2d, x<product10>
slothy_zone0_end:

slothy_zone1_begin:
    umov x<shared0>, v14.d[0]
    umov x<part>, v20.d[0]
    adds x<r_product0>, x<shared0>, x<part>
    fmov d<r_low0>, x<r_product0>
    umov x<shared1>, v14.d[1]
    umov x<part>, v21.d[0]
    adcs x<r_product1>, x<shared1>, x<part>
    ins v<r_low0>.d[1], x<r_product1>
    umov x<shared2>, v15.d[0]
    umov x<part>, v22.d[0]
    adcs x<r_product2>, x<shared2>, x<part>
    fmov d<r_low1>, x<r_product2>
    umov x<shared3>, v15.d[1]
    umov x<part>, v23.d[0]
    adcs x<r_product3>, x<shared3>, x<part>
    ins v<r_low1>.d[1], x<r_product3>
    umov x<shared4>, v16.d[0]
    umov x<part>, v24.d[0]
    adcs x<r_product4>, x<shared4>, x<part>
    dup v<r_low2>.2d, x<r_product4>
    umov x<shared5>, v16.d[1]
    umov x<part>, v25.d[0]
    adcs x<r_product5>, x<shared5>, x<part>
    umov x<shared6>, v17.d[0]
    umov x<part>, v26.d[0]
    adcs x<r_product6>, x<shared6>, x<part>
    umov x<shared7>, v17.d[1]
    umov x<part>, v27.d[0]
    adcs x<r_product7>, x<shared7>, x<part>
    umov x<shared8>, v18.d[0]
    umov x<part>, v28.d[0]
    adcs x<r_product8>, x<shared8>, x<part>
    umov x<shared9>, v18.d[1]
    umov x<part>, v29.d[0]
    adcs x<r_product9>, x<shared9>, x<part>
    umov x<shared10>, v19.d[0]
    umov x<part>, v30.d[0]
    adc x<r_product10>, x<shared10>, x<part>
    umov x<part>, v20.d[1]
    adds x<i_product0>, x<shared0>, x<part>
    fmov d<i_low0>, x<i_product0>
    umov x<part>, v21.d[1]
    adcs x<i_product1>, x<shared1>, x<part>
    ins v<i_low0>.d[1], x<i_product1>
    umov x<part>, v22.d[1]
    adcs x<i_product2>, x<shared2>, x<part>
    fmov d<i_low1>, x<i_product2>
    umov x<part>, v23.d[1]
    adcs x<i_product3>, x<shared3>, x<part>
    ins v<i_low1>.d[1], x<i_product3>
    umov x<part>, v24.d[1]
    adcs x<i_product4>, x<shared4>, x<part>
    dup v<i_low2>.2d, x<i_product4>
    umov x<part>, v25.d[1]
    adcs x<i_product5>, x<shared5>, x<part>
    umov x<part>, v26.d[1]
    adcs x<i_product6>, x<shared6>, x<part>
    umov x<part>, v27.d[1]
    adcs x<i_product7>, x<shared7>, x<part>
    umov x<part>, v28.d[1]
    adcs x<i_product8>, x<shared8>, x<part>
    umov x<part>, v29.d[1]
    adcs x<i_product9>, x<shared9>, x<part>
    umov x<part>, v30.d[1]
    adc x<i_product10>, x<shared10>, x<part>
    // B = 2^64. End-around sums preserve each suffix modulo 3, since 3 divides B-1.
    mov x<reciprocal3>, #0xaaaaaaaaaaaaaaaa
    add x<reciprocal3>, x<reciprocal3>, #1
    adds x<r_suffix4>, x<r_product9>, x<r_product10>
    adc x<r_suffix4>, x<r_suffix4>, xzr
    adds x<i_suffix4>, x<i_product9>, x<i_product10>
    adc x<i_suffix4>, x<i_suffix4>, xzr
    adds x<r_pair23>, x<r_product7>, x<r_product8>
    adc x<r_pair23>, x<r_pair23>, xzr
    adds x<i_pair23>, x<i_product7>, x<i_product8>
    adc x<i_pair23>, x<i_pair23>, xzr
    adds x<r_pair01>, x<r_product5>, x<r_product6>
    adc x<r_pair01>, x<r_pair01>, xzr
    adds x<i_pair01>, x<i_product5>, x<i_product6>
    adc x<i_pair01>, x<i_pair01>, xzr
    adds x<r_suffix3>, x<r_product8>, x<r_suffix4>
    adc x<r_suffix3>, x<r_suffix3>, xzr
    adds x<i_suffix3>, x<i_product8>, x<i_suffix4>
    adc x<i_suffix3>, x<i_suffix3>, xzr
    adds x<r_suffix2>, x<r_pair23>, x<r_suffix4>
    adc x<r_suffix2>, x<r_suffix2>, xzr
    adds x<i_suffix2>, x<i_pair23>, x<i_suffix4>
    adc x<i_suffix2>, x<i_suffix2>, xzr
    adds x<r_suffix1>, x<r_product6>, x<r_suffix2>
    adc x<r_suffix1>, x<r_suffix1>, xzr
    adds x<i_suffix1>, x<i_product6>, x<i_suffix2>
    adc x<i_suffix1>, x<i_suffix1>, xzr
    adds x<r_suffix0>, x<r_pair01>, x<r_suffix2>
    adc x<r_suffix0>, x<r_suffix0>, xzr
    adds x<i_suffix0>, x<i_pair01>, x<i_suffix2>
    adc x<i_suffix0>, x<i_suffix0>, xzr
    umulh x<r_quotient5>, x<r_product10>, x<reciprocal3>
    lsr x<r_quotient5>, x<r_quotient5>, #1
    umulh x<i_quotient5>, x<i_product10>, x<reciprocal3>
    lsr x<i_quotient5>, x<i_quotient5>, #1
    umulh x<r_quotient4>, x<r_suffix4>, x<reciprocal3>
    lsr x<r_quotient4>, x<r_quotient4>, #1
    sub x<r_suffix_delta>, x<r_product9>, x<r_suffix4>
    madd x<r_quotient4>, x<r_suffix_delta>, x<reciprocal3>, x<r_quotient4>
    umulh x<i_quotient4>, x<i_suffix4>, x<reciprocal3>
    lsr x<i_quotient4>, x<i_quotient4>, #1
    sub x<i_suffix_delta>, x<i_product9>, x<i_suffix4>
    madd x<i_quotient4>, x<i_suffix_delta>, x<reciprocal3>, x<i_quotient4>
    umulh x<r_quotient3>, x<r_suffix3>, x<reciprocal3>
    lsr x<r_quotient3>, x<r_quotient3>, #1
    sub x<r_suffix_delta>, x<r_product8>, x<r_suffix3>
    madd x<r_quotient3>, x<r_suffix_delta>, x<reciprocal3>, x<r_quotient3>
    umulh x<i_quotient3>, x<i_suffix3>, x<reciprocal3>
    lsr x<i_quotient3>, x<i_quotient3>, #1
    sub x<i_suffix_delta>, x<i_product8>, x<i_suffix3>
    madd x<i_quotient3>, x<i_suffix_delta>, x<reciprocal3>, x<i_quotient3>
    umulh x<r_quotient2>, x<r_suffix2>, x<reciprocal3>
    lsr x<r_quotient2>, x<r_quotient2>, #1
    sub x<r_suffix_delta>, x<r_product7>, x<r_suffix2>
    madd x<r_quotient2>, x<r_suffix_delta>, x<reciprocal3>, x<r_quotient2>
    umulh x<i_quotient2>, x<i_suffix2>, x<reciprocal3>
    lsr x<i_quotient2>, x<i_quotient2>, #1
    sub x<i_suffix_delta>, x<i_product7>, x<i_suffix2>
    madd x<i_quotient2>, x<i_suffix_delta>, x<reciprocal3>, x<i_quotient2>
    umulh x<r_quotient1>, x<r_suffix1>, x<reciprocal3>
    lsr x<r_quotient1>, x<r_quotient1>, #1
    sub x<r_suffix_delta>, x<r_product6>, x<r_suffix1>
    madd x<r_quotient1>, x<r_suffix_delta>, x<reciprocal3>, x<r_quotient1>
    umulh x<i_quotient1>, x<i_suffix1>, x<reciprocal3>
    lsr x<i_quotient1>, x<i_quotient1>, #1
    sub x<i_suffix_delta>, x<i_product6>, x<i_suffix1>
    madd x<i_quotient1>, x<i_suffix_delta>, x<reciprocal3>, x<i_quotient1>
    umulh x<r_quotient0>, x<r_suffix0>, x<reciprocal3>
    lsr x<r_quotient0>, x<r_quotient0>, #1
    add x<r_triple>, x<r_quotient0>, x<r_quotient0>, lsl #1
    sub x<r_remainder>, x<r_suffix0>, x<r_triple>
    sub x<r_suffix_delta>, x<r_product5>, x<r_suffix0>
    madd x<r_quotient0>, x<r_suffix_delta>, x<reciprocal3>, x<r_quotient0>
    umulh x<i_quotient0>, x<i_suffix0>, x<reciprocal3>
    lsr x<i_quotient0>, x<i_quotient0>, #1
    add x<i_triple>, x<i_quotient0>, x<i_quotient0>, lsl #1
    sub x<i_remainder>, x<i_suffix0>, x<i_triple>
    sub x<i_suffix_delta>, x<i_product5>, x<i_suffix0>
    madd x<i_quotient0>, x<i_suffix_delta>, x<reciprocal3>, x<i_quotient0>
    umov x<r_product0>, v<r_low0>.d[0]
    umov x<r_product1>, v<r_low0>.d[1]
    umov x<r_product2>, v<r_low1>.d[0]
    umov x<r_product3>, v<r_low1>.d[1]
    umov x<r_product4>, v<r_low2>.d[0]

    // Split at bit 320 using p = 48*2^320-1.

    // A division by 3 followed by a four-bit shift gives the quotient by 48.
    and x<r_quotient_low4>, x<r_quotient0>, #0xf
    add x<r_quotient_triple>, x<r_quotient_low4>, x<r_quotient_low4>, lsl #1
    add x<r_product5>, x<r_quotient_triple>, x<r_remainder>
    extr x<r_quotient480>, x<r_quotient1>, x<r_quotient0>, #4
    extr x<r_quotient481>, x<r_quotient2>, x<r_quotient1>, #4
    extr x<r_quotient482>, x<r_quotient3>, x<r_quotient2>, #4
    extr x<r_quotient483>, x<r_quotient4>, x<r_quotient3>, #4
    extr x<r_quotient484>, x<r_quotient5>, x<r_quotient4>, #4
    lsr x<r_quotient485>, x<r_quotient5>, #4
    adds x<r_product0>, x<r_product0>, x<r_quotient480>
    adcs x<r_product1>, x<r_product1>, x<r_quotient481>
    adcs x<r_product2>, x<r_product2>, x<r_quotient482>
    adcs x<r_product3>, x<r_product3>, x<r_quotient483>
    adcs x<r_product4>, x<r_product4>, x<r_quotient484>
    adc x<r_product5>, x<r_product5>, x<r_quotient485>
    mov x<r_magic48>, #171
    mul x<r_top_div48>, x<r_product5>, x<r_magic48>
    lsr x<r_top_div48>, x<r_top_div48>, #13
    add x<r_triple_top>, x<r_top_div48>, x<r_top_div48>, lsl #1
    sub x<r_product5>, x<r_product5>, x<r_triple_top>, lsl #4

    // P = L + r*2^324 <= p, and Q is a single word.
    // P+Q >= p exactly when P[1..5] = p[1..5] and Q >= UINT64_MAX-P[0].
    mov x<r_all_ones>, #0xffffffffffffffff
    mov x<r_modulus_top_plus_one>, #48
    and x<r_upper_pair_lo>, x<r_product1>, x<r_product2>
    and x<r_upper_pair_hi>, x<r_product3>, x<r_product4>
    and x<r_upper_ones>, x<r_upper_pair_lo>, x<r_upper_pair_hi>
    eor x<r_threshold>, x<r_product0>, x<r_all_ones>
    cmp x<r_product5>, #47
    ccmp x<r_upper_ones>, x<r_all_ones>, #0, eq
    ccmp x<r_top_div48>, x<r_threshold>, #0, eq
    csel x<r_top_correction>, x<r_modulus_top_plus_one>, xzr, cs
    adcs x<r_product0>, x<r_product0>, x<r_top_div48>
    adcs x<r_product1>, x<r_product1>, xzr
    adcs x<r_product2>, x<r_product2>, xzr
    adcs x<r_product3>, x<r_product3>, xzr
    adcs x<r_product4>, x<r_product4>, xzr
    adc x<r_product5>, x<r_product5>, xzr
    sub x<r_product5>, x<r_product5>, x<r_top_correction>
    stp x<r_product0>, x<r_product1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<r_product2>, x<r_product3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<r_product4>, x<r_product5>, [x0, #32] // @slothy:writes=[field_buffers]
    umov x<i_product0>, v<i_low0>.d[0]
    umov x<i_product1>, v<i_low0>.d[1]
    umov x<i_product2>, v<i_low1>.d[0]
    umov x<i_product3>, v<i_low1>.d[1]
    umov x<i_product4>, v<i_low2>.d[0]

    // Split at bit 320 using p = 48*2^320-1.

    // A division by 3 followed by a four-bit shift gives the quotient by 48.
    and x<i_quotient_low4>, x<i_quotient0>, #0xf
    add x<i_quotient_triple>, x<i_quotient_low4>, x<i_quotient_low4>, lsl #1
    add x<i_product5>, x<i_quotient_triple>, x<i_remainder>
    extr x<i_quotient480>, x<i_quotient1>, x<i_quotient0>, #4
    extr x<i_quotient481>, x<i_quotient2>, x<i_quotient1>, #4
    extr x<i_quotient482>, x<i_quotient3>, x<i_quotient2>, #4
    extr x<i_quotient483>, x<i_quotient4>, x<i_quotient3>, #4
    extr x<i_quotient484>, x<i_quotient5>, x<i_quotient4>, #4
    lsr x<i_quotient485>, x<i_quotient5>, #4
    adds x<i_product0>, x<i_product0>, x<i_quotient480>
    adcs x<i_product1>, x<i_product1>, x<i_quotient481>
    adcs x<i_product2>, x<i_product2>, x<i_quotient482>
    adcs x<i_product3>, x<i_product3>, x<i_quotient483>
    adcs x<i_product4>, x<i_product4>, x<i_quotient484>
    adc x<i_product5>, x<i_product5>, x<i_quotient485>
    mov x<i_magic48>, #171
    mul x<i_top_div48>, x<i_product5>, x<i_magic48>
    lsr x<i_top_div48>, x<i_top_div48>, #13
    add x<i_triple_top>, x<i_top_div48>, x<i_top_div48>, lsl #1
    sub x<i_product5>, x<i_product5>, x<i_triple_top>, lsl #4

    // P = L + r*2^324 <= p, and Q is a single word.
    // P+Q >= p exactly when P[1..5] = p[1..5] and Q >= UINT64_MAX-P[0].
    mov x<i_all_ones>, #0xffffffffffffffff
    mov x<i_modulus_top_plus_one>, #48
    and x<i_upper_pair_lo>, x<i_product1>, x<i_product2>
    and x<i_upper_pair_hi>, x<i_product3>, x<i_product4>
    and x<i_upper_ones>, x<i_upper_pair_lo>, x<i_upper_pair_hi>
    eor x<i_threshold>, x<i_product0>, x<i_all_ones>
    cmp x<i_product5>, #47
    ccmp x<i_upper_ones>, x<i_all_ones>, #0, eq
    ccmp x<i_top_div48>, x<i_threshold>, #0, eq
    csel x<i_top_correction>, x<i_modulus_top_plus_one>, xzr, cs
    adcs x<i_product0>, x<i_product0>, x<i_top_div48>
    adcs x<i_product1>, x<i_product1>, xzr
    adcs x<i_product2>, x<i_product2>, xzr
    adcs x<i_product3>, x<i_product3>, xzr
    adcs x<i_product4>, x<i_product4>, xzr
    adc x<i_product5>, x<i_product5>, xzr
    sub x<i_product5>, x<i_product5>, x<i_top_correction>
    stp x<i_product0>, x<i_product1>, [x0, #48] // @slothy:writes=[field_buffers]
    stp x<i_product2>, x<i_product3>, [x0, #64] // @slothy:writes=[field_buffers]
    stp x<i_product4>, x<i_product5>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone1_end:
    add x0, x0, #96
    add x1, x1, #96
    add x2, x2, #96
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
.size fe3t2p324m1_xp2a1_mul4, .-fe3t2p324m1_xp2a1_mul4
.section .note.GNU-stack,"",%progbits
