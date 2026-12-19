// @id: gf_fp2_3t2p324m1_xp2a1_montmul_ulazy_ucano__1
// @tags: fp2, montgomery, neon, lazy-input, canonical-output, fmov-pack, signed-live
// @parent: gf_fp2_3t2p324m1_xp2a1_montmul_ulazy_ucano__0
// @note: Fuse both REDCs with the signed columns and keep the eleven shared words in GPRs.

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
    // Add 2p before subtracting the other lazy input.
    subs x<bd0>, x<br0>, #2
    sbcs x<bd1>, x<br1>, xzr
    sbcs x<bd2>, x<br2>, xzr
    sbcs x<bd3>, x<br3>, xzr
    sbcs x<bd4>, x<br4>, xzr
    sbc x<bd5>, x<br5>, xzr
    add x<bd5>, x<bd5>, #96
    subs x<bd0>, x<bd0>, x<bi0>
    sbcs x<bd1>, x<bd1>, x<bi1>
    sbcs x<bd2>, x<bd2>, x<bi2>
    sbcs x<bd3>, x<bd3>, x<bi3>
    sbcs x<bd4>, x<bd4>, x<bi4>
    sbc x<bd5>, x<bd5>, x<bi5>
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
    // The upper inputs are smaller than 2^136, so their product fits in five words.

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
.size fe3t2p324m1_xp2a1_montmul_ulazy_ucano, .-fe3t2p324m1_xp2a1_montmul_ulazy_ucano
.section .note.GNU-stack,"",%progbits
