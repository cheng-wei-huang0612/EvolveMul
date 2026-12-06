// @id: gf_fp2_17t2p664m1_xp2a1_montsqr_ulazy2p_ulazy2p__10
// @tags: fp2, montgomery, square, neon, radix28, lazy-output, split332
// @parent: gf_fp2_17t2p664m1_xp2a1_montsqr_ulazy2p_ulazy2p__2
// @note: Split at bit 332 and fold both products at bit 664 before unsigned modular division. Cache 0 rotated SIMD digit pairs. Keep the high half in native words between interpolation and folding.

// x0 = out, x1 = a. Inputs and outputs are in [0,2p), with eleven words per coefficient.
.text
.p2align 6
.global fe17t2p664m1_xp2a1_montsqr_ulazy2p_ulazy2p
.type fe17t2p664m1_xp2a1_montsqr_ulazy2p_ulazy2p, %function
fe17t2p664m1_xp2a1_montsqr_ulazy2p_ulazy2p:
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
    adcs x<native5>, x<block_a1>, x<block_b1>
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
    ubfx x<digit_l>, x<native0>, #0, #28
    ubfx x<digit_h>, x<native5>, #12, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    dup v<ga0>.2d, x<pair>
    ubfx x<digit_l>, x<native0>, #28, #28
    extr x<digit_h>, x<native6>, x<native5>, #40
    and x<digit_h>, x<digit_h>, #0xfffffff
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<ga0>.d[1], x<pair>
    extr x<digit_l>, x<native1>, x<native0>, #56
    and x<digit_l>, x<digit_l>, #0xfffffff
    ubfx x<digit_h>, x<native6>, #4, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    dup v<ga1>.2d, x<pair>
    ubfx x<digit_l>, x<native1>, #20, #28
    ubfx x<digit_h>, x<native6>, #32, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<ga1>.d[1], x<pair>
    extr x<digit_l>, x<native2>, x<native1>, #48
    and x<digit_l>, x<digit_l>, #0xfffffff
    extr x<digit_h>, x<native7>, x<native6>, #60
    and x<digit_h>, x<digit_h>, #0xfffffff
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    dup v<ga2>.2d, x<pair>
    ubfx x<digit_l>, x<native2>, #12, #28
    ubfx x<digit_h>, x<native7>, #24, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<ga2>.d[1], x<pair>
    extr x<digit_l>, x<native3>, x<native2>, #40
    and x<digit_l>, x<digit_l>, #0xfffffff
    extr x<digit_h>, x<native8>, x<native7>, #52
    and x<digit_h>, x<digit_h>, #0xfffffff
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    dup v<ga3>.2d, x<pair>
    ubfx x<digit_l>, x<native3>, #4, #28
    ubfx x<digit_h>, x<native8>, #16, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<ga3>.d[1], x<pair>
    ubfx x<digit_l>, x<native3>, #32, #28
    extr x<digit_h>, x<native9>, x<native8>, #44
    and x<digit_h>, x<digit_h>, #0xfffffff
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    dup v<ga4>.2d, x<pair>
    extr x<digit_l>, x<native4>, x<native3>, #60
    and x<digit_l>, x<digit_l>, #0xfffffff
    ubfx x<digit_h>, x<native9>, #8, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<ga4>.d[1], x<pair>
    ubfx x<digit_l>, x<native4>, #24, #28
    ubfx x<digit_h>, x<native9>, #36, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    dup v<ga5>.2d, x<pair>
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
    ldp x<block_a0>, x<block_a1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x1, #88] // @slothy:reads=[field_buffers]
    subs x<native0>, x<block_a0>, x<block_b0>
    sbcs x<native1>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x1, #104] // @slothy:reads=[field_buffers]
    sbcs x<native2>, x<block_a0>, x<block_b0>
    sbcs x<native3>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x1, #120] // @slothy:reads=[field_buffers]
    sbcs x<native4>, x<block_a0>, x<block_b0>
    sbcs x<native5>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x1, #136] // @slothy:reads=[field_buffers]
    sbcs x<native6>, x<block_a0>, x<block_b0>
    sbcs x<native7>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x1, #152] // @slothy:reads=[field_buffers]
    sbcs x<native8>, x<block_a0>, x<block_b0>
    sbcs x<native9>, x<block_a1>, x<block_b1>
    ldr x<block_a0>, [x1, #80] // @slothy:reads=[field_buffers]
    ldr x<block_b0>, [x1, #168] // @slothy:reads=[field_buffers]
    sbc x<native10>, x<block_a0>, x<block_b0>
    subs x<native0>, x<native0>, #2
    sbcs x<native1>, x<native1>, xzr
    sbcs x<native2>, x<native2>, xzr
    sbcs x<native3>, x<native3>, xzr
    sbcs x<native4>, x<native4>, xzr
    sbcs x<native5>, x<native5>, xzr
    sbcs x<native6>, x<native6>, xzr
    sbcs x<native7>, x<native7>, xzr
    sbcs x<native8>, x<native8>, xzr
    sbcs x<native9>, x<native9>, xzr
    sbc x<native10>, x<native10>, xzr
    mov x<k>, #0x22000000
    add x<native10>, x<native10>, x<k>
    ubfx x<digit_l>, x<native0>, #0, #28
    ubfx x<digit_h>, x<native5>, #12, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    dup v<gb0>.2d, x<pair>
    ubfx x<digit_l>, x<native0>, #28, #28
    extr x<digit_h>, x<native6>, x<native5>, #40
    and x<digit_h>, x<digit_h>, #0xfffffff
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<gb0>.d[1], x<pair>
    extr x<digit_l>, x<native1>, x<native0>, #56
    and x<digit_l>, x<digit_l>, #0xfffffff
    ubfx x<digit_h>, x<native6>, #4, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    dup v<gb1>.2d, x<pair>
    ubfx x<digit_l>, x<native1>, #20, #28
    ubfx x<digit_h>, x<native6>, #32, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<gb1>.d[1], x<pair>
    extr x<digit_l>, x<native2>, x<native1>, #48
    and x<digit_l>, x<digit_l>, #0xfffffff
    extr x<digit_h>, x<native7>, x<native6>, #60
    and x<digit_h>, x<digit_h>, #0xfffffff
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    dup v<gb2>.2d, x<pair>
    ubfx x<digit_l>, x<native2>, #12, #28
    ubfx x<digit_h>, x<native7>, #24, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<gb2>.d[1], x<pair>
    extr x<digit_l>, x<native3>, x<native2>, #40
    and x<digit_l>, x<digit_l>, #0xfffffff
    extr x<digit_h>, x<native8>, x<native7>, #52
    and x<digit_h>, x<digit_h>, #0xfffffff
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    dup v<gb3>.2d, x<pair>
    ubfx x<digit_l>, x<native3>, #4, #28
    ubfx x<digit_h>, x<native8>, #16, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<gb3>.d[1], x<pair>
    ubfx x<digit_l>, x<native3>, #32, #28
    extr x<digit_h>, x<native9>, x<native8>, #44
    and x<digit_h>, x<digit_h>, #0xfffffff
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    dup v<gb4>.2d, x<pair>
    extr x<digit_l>, x<native4>, x<native3>, #60
    and x<digit_l>, x<digit_l>, #0xfffffff
    ubfx x<digit_h>, x<native9>, #8, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<gb4>.d[1], x<pair>
    ubfx x<digit_l>, x<native4>, #24, #28
    ubfx x<digit_h>, x<native9>, #36, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    dup v<gb5>.2d, x<pair>
    extr x<digit_l>, x<native5>, x<native4>, #52
    and x<digit_l>, x<digit_l>, #0xffffff
    ubfx x<digit_h>, x<native10>, #0, #31
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<gb5>.d[1], x<pair>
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
    umull v<acc0>.2d, v<ga0>.2s, v<gb0>.2s
    orr v6.16b, v<acc0>.16b, v<acc0>.16b
    // Subtractive split at bit 192. Keep the absolute differences in registers.
    ext v<swapped>.16b, v<gb0>.16b, v<gb0>.16b, #8
    umull2 v<acc1>.2d, v<ga0>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga0>.2s, v<swapped>.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v6.2d, v<acc1>.2d, #28
    subs x<da0>, x<left_sum3>, x<left_sum0>
    sbcs x<da1>, x<left_sum4>, x<left_sum1>
    sbcs x<da2>, x<left_sum5>, x<left_sum2>
    csetm x<da_mask>, cc
    umull v<acc0>.2d, v<ga1>.2s, v<gb0>.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v<gb0>.4s
    umlal v<acc0>.2d, v<ga0>.2s, v<gb1>.2s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v6.2d, v<acc0>.2d, #56
    ushr v7.2d, v<acc0>.2d, #8
    eor x<da0>, x<da0>, x<da_mask>
    eor x<da1>, x<da1>, x<da_mask>
    eor x<da2>, x<da2>, x<da_mask>
    and x<da_bit>, x<da_mask>, #1
    adds x<da0>, x<da0>, x<da_bit>
    ext v<swapped>.16b, v<gb0>.16b, v<gb0>.16b, #8
    umull2 v<acc1>.2d, v<ga1>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb1>.16b, v<gb1>.16b, #8
    umlal2 v<acc1>.2d, v<ga0>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga0>.2s, v<swapped>.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v7.2d, v<acc1>.2d, #20
    adcs x<da1>, x<da1>, xzr
    adc x<da2>, x<da2>, xzr
    subs x<db0>, x<right_sum3>, x<right_sum0>
    sbcs x<db1>, x<right_sum4>, x<right_sum1>
    sbcs x<db2>, x<right_sum5>, x<right_sum2>
    csetm x<db_mask>, cc
    eor x<db0>, x<db0>, x<db_mask>
    umull v<acc0>.2d, v<ga2>.2s, v<gb0>.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v<gb0>.4s
    umlal v<acc0>.2d, v<ga1>.2s, v<gb1>.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v<gb1>.4s
    umlal v<acc0>.2d, v<ga0>.2s, v<gb2>.2s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v7.2d, v<acc0>.2d, #48
    ushr v8.2d, v<acc0>.2d, #16
    eor x<db1>, x<db1>, x<db_mask>
    eor x<db2>, x<db2>, x<db_mask>
    and x<db_bit>, x<db_mask>, #1
    adds x<db0>, x<db0>, x<db_bit>
    adcs x<db1>, x<db1>, xzr
    adc x<db2>, x<db2>, xzr
    eon x<negative>, x<da_mask>, x<db_mask>
    ext v<swapped>.16b, v<gb0>.16b, v<gb0>.16b, #8
    umull2 v<acc1>.2d, v<ga2>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb1>.16b, v<gb1>.16b, #8
    umlal2 v<acc1>.2d, v<ga1>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb2>.16b, v<gb2>.16b, #8
    umlal2 v<acc1>.2d, v<ga0>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga0>.2s, v<swapped>.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v8.2d, v<acc1>.2d, #12

    dup v<native_sign>.2d, x<negative>
    subs x<leaf_da>, x<left_sum1>, x<left_sum0>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<right_sum1>, x<right_sum0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    umull v<acc0>.2d, v<ga3>.2s, v<gb0>.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v<gb0>.4s
    umlal v<acc0>.2d, v<ga2>.2s, v<gb1>.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v<gb1>.4s
    umlal v<acc0>.2d, v<ga1>.2s, v<gb2>.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v<gb2>.4s
    umlal v<acc0>.2d, v<ga0>.2s, v<gb3>.2s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v8.2d, v<acc0>.2d, #40
    ushr v9.2d, v<acc0>.2d, #24
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product0>, x<left_sum0>, x<right_sum0>
    umulh x<product1>, x<left_sum0>, x<right_sum0>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product0>
    ext v<swapped>.16b, v<gb0>.16b, v<gb0>.16b, #8
    umull2 v<acc1>.2d, v<ga3>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb1>.16b, v<gb1>.16b, #8
    umlal2 v<acc1>.2d, v<ga2>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb2>.16b, v<gb2>.16b, #8
    umlal2 v<acc1>.2d, v<ga1>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb3>.16b, v<gb3>.16b, #8
    umlal2 v<acc1>.2d, v<ga0>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga0>.2s, v<swapped>.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v9.2d, v<acc1>.2d, #4
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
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
    umull v<acc0>.2d, v<ga4>.2s, v<gb0>.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v<gb0>.4s
    umlal v<acc0>.2d, v<ga3>.2s, v<gb1>.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v<gb1>.4s
    umlal v<acc0>.2d, v<ga2>.2s, v<gb2>.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v<gb2>.4s
    umlal v<acc0>.2d, v<ga1>.2s, v<gb3>.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v<gb3>.4s
    umlal v<acc0>.2d, v<ga0>.2s, v<gb4>.2s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v9.2d, v<acc0>.2d, #32
    mul x<leaf_mid>, x<left_sum1>, x<right_sum2>
    umulh x<leaf_hi>, x<left_sum1>, x<right_sum2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adc x<product4>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<right_sum0>, x<left_sum2>
    umulh x<leaf_carry>, x<right_sum0>, x<left_sum2>
    ext v<swapped>.16b, v<gb0>.16b, v<gb0>.16b, #8
    umull2 v<acc1>.2d, v<ga4>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb1>.16b, v<gb1>.16b, #8
    umlal2 v<acc1>.2d, v<ga3>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb2>.16b, v<gb2>.16b, #8
    umlal2 v<acc1>.2d, v<ga2>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb3>.16b, v<gb3>.16b, #8
    umlal2 v<acc1>.2d, v<ga1>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb4>.16b, v<gb4>.16b, #8
    umlal2 v<acc1>.2d, v<ga0>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga0>.2s, v<swapped>.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v9.2d, v<acc1>.2d, #60
    ushr v10.2d, v<acc1>.2d, #4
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
    umull v<acc0>.2d, v<ga5>.2s, v<gb0>.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v<gb0>.4s
    umlal v<acc0>.2d, v<ga4>.2s, v<gb1>.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v<gb1>.4s
    umlal v<acc0>.2d, v<ga3>.2s, v<gb2>.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v<gb2>.4s
    umlal v<acc0>.2d, v<ga2>.2s, v<gb3>.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v<gb3>.4s
    umlal v<acc0>.2d, v<ga1>.2s, v<gb4>.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v<gb4>.4s
    umlal v<acc0>.2d, v<ga0>.2s, v<gb5>.2s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v10.2d, v<acc0>.2d, #24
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
    ext v<swapped>.16b, v<gb0>.16b, v<gb0>.16b, #8
    umull2 v<acc1>.2d, v<ga5>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb1>.16b, v<gb1>.16b, #8
    umlal2 v<acc1>.2d, v<ga4>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb2>.16b, v<gb2>.16b, #8
    umlal2 v<acc1>.2d, v<ga3>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb3>.16b, v<gb3>.16b, #8
    umlal2 v<acc1>.2d, v<ga2>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb4>.16b, v<gb4>.16b, #8
    umlal2 v<acc1>.2d, v<ga1>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb5>.16b, v<gb5>.16b, #8
    umlal2 v<acc1>.2d, v<ga0>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga0>.2s, v<swapped>.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v10.2d, v<acc1>.2d, #52
    ushr v11.2d, v<acc1>.2d, #12
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product6>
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
    adc x<leaf_hi>, x<leaf_hi>, xzr
    umull2 v<acc0>.2d, v<ga5>.4s, v<gb0>.4s
    umlal v<acc0>.2d, v<ga5>.2s, v<gb1>.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v<gb1>.4s
    umlal v<acc0>.2d, v<ga4>.2s, v<gb2>.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v<gb2>.4s
    umlal v<acc0>.2d, v<ga3>.2s, v<gb3>.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v<gb3>.4s
    umlal v<acc0>.2d, v<ga2>.2s, v<gb4>.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v<gb4>.4s
    umlal v<acc0>.2d, v<ga1>.2s, v<gb5>.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v<gb5>.4s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v11.2d, v<acc0>.2d, #16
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
    ext v<swapped>.16b, v<gb1>.16b, v<gb1>.16b, #8
    umull2 v<acc1>.2d, v<ga5>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb2>.16b, v<gb2>.16b, #8
    umlal2 v<acc1>.2d, v<ga4>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb3>.16b, v<gb3>.16b, #8
    umlal2 v<acc1>.2d, v<ga3>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb4>.16b, v<gb4>.16b, #8
    umlal2 v<acc1>.2d, v<ga2>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb5>.16b, v<gb5>.16b, #8
    umlal2 v<acc1>.2d, v<ga1>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<swapped>.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v11.2d, v<acc1>.2d, #44
    ushr v<paired_word6>.2d, v<acc1>.2d, #20
    adc x<product10>, x<leaf_hi>, x<product10>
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
    umulh x<middle1>, x<da0>, x<db0>
    umull2 v<acc0>.2d, v<ga5>.4s, v<gb1>.4s
    umlal v<acc0>.2d, v<ga5>.2s, v<gb2>.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v<gb2>.4s
    umlal v<acc0>.2d, v<ga4>.2s, v<gb3>.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v<gb3>.4s
    umlal v<acc0>.2d, v<ga3>.2s, v<gb4>.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v<gb4>.4s
    umlal v<acc0>.2d, v<ga2>.2s, v<gb5>.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v<gb5>.4s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v<paired_word6>.2d, v<acc0>.2d, #8
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<middle0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<middle1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<middle2>, x<da1>, x<db1>
    umulh x<middle3>, x<da1>, x<db1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<middle2>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<middle3>
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    ext v<swapped>.16b, v<gb2>.16b, v<gb2>.16b, #8
    umull2 v<acc1>.2d, v<ga5>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb3>.16b, v<gb3>.16b, #8
    umlal2 v<acc1>.2d, v<ga4>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb4>.16b, v<gb4>.16b, #8
    umlal2 v<acc1>.2d, v<ga3>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb5>.16b, v<gb5>.16b, #8
    umlal2 v<acc1>.2d, v<ga2>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<swapped>.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v<paired_word6>.2d, v<acc1>.2d, #36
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
    umull2 v<acc0>.2d, v<ga5>.4s, v<gb2>.4s
    umlal v<acc0>.2d, v<ga5>.2s, v<gb3>.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v<gb3>.4s
    umlal v<acc0>.2d, v<ga4>.2s, v<gb4>.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v<gb4>.4s
    umlal v<acc0>.2d, v<ga3>.2s, v<gb5>.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v<gb5>.4s
    usra v<acc0>.2d, v<acc1>.2d, #28
    orr v<paired_word7>.16b, v<acc0>.16b, v<acc0>.16b
    mul x<leaf_lo>, x<db0>, x<da2>
    umulh x<leaf_carry>, x<db0>, x<da2>
    mul x<leaf_mid>, x<db1>, x<da2>
    umulh x<leaf_hi>, x<db1>, x<da2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    ext v<swapped>.16b, v<gb3>.16b, v<gb3>.16b, #8
    umull2 v<acc1>.2d, v<ga5>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb4>.16b, v<gb4>.16b, #8
    umlal2 v<acc1>.2d, v<ga4>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb5>.16b, v<gb5>.16b, #8
    umlal2 v<acc1>.2d, v<ga3>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<swapped>.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v<paired_word7>.2d, v<acc1>.2d, #28
    adcs x<middle4>, x<middle4>, x<leaf_hi>
    adc x<middle5>, xzr, xzr
    mul x<leaf_lo>, x<da2>, x<db2>
    umulh x<leaf_hi>, x<da2>, x<db2>
    adds x<middle4>, x<middle4>, x<leaf_lo>
    adc x<middle5>, x<middle5>, x<leaf_hi>
    umov x<negative>, v<native_sign>.d[0]
    // Merge the diagonals and signed difference into the middle 384-bit coefficient.
    eor x<middle0>, x<middle0>, x<negative>
    umull2 v<acc0>.2d, v<ga5>.4s, v<gb3>.4s
    umlal v<acc0>.2d, v<ga5>.2s, v<gb4>.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v<gb4>.4s
    umlal v<acc0>.2d, v<ga4>.2s, v<gb5>.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v<gb5>.4s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v<paired_word7>.2d, v<acc0>.2d, #56
    ushr v<paired_word8>.2d, v<acc0>.2d, #8
    eor x<middle1>, x<middle1>, x<negative>
    eor x<middle2>, x<middle2>, x<negative>
    eor x<middle3>, x<middle3>, x<negative>
    eor x<middle4>, x<middle4>, x<negative>
    eor x<middle5>, x<middle5>, x<negative>
    cmp x<negative>, #1
    ext v<swapped>.16b, v<gb4>.16b, v<gb4>.16b, #8
    umull2 v<acc1>.2d, v<ga5>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb5>.16b, v<gb5>.16b, #8
    umlal2 v<acc1>.2d, v<ga4>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<swapped>.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v<paired_word8>.2d, v<acc1>.2d, #20
    adcs x<middle0>, x<middle0>, x<product0>
    adcs x<middle1>, x<middle1>, x<product1>
    adcs x<middle2>, x<middle2>, x<product2>
    adcs x<middle3>, x<middle3>, x<product3>
    adcs x<middle4>, x<middle4>, x<product4>
    adc x<middle5>, x<middle5>, x<product5>
    adds x<middle0>, x<middle0>, x<product6>
    umull2 v<acc0>.2d, v<ga5>.4s, v<gb4>.4s
    umlal v<acc0>.2d, v<ga5>.2s, v<gb5>.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v<gb5>.4s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v<paired_word8>.2d, v<acc0>.2d, #48
    ushr v<paired_word9>.2d, v<acc0>.2d, #16
    adcs x<middle1>, x<middle1>, x<product7>
    adcs x<middle2>, x<middle2>, x<product8>
    adcs x<middle3>, x<middle3>, x<product9>
    adcs x<middle4>, x<middle4>, x<product10>
    adc x<middle5>, x<middle5>, xzr
    ext v<swapped>.16b, v<gb5>.16b, v<gb5>.16b, #8
    umull2 v<acc1>.2d, v<ga5>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<swapped>.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v<paired_word9>.2d, v<acc1>.2d, #12
    adds x<product3>, x<product3>, x<middle0>
    adcs x<product4>, x<product4>, x<middle1>
    adcs x<product5>, x<product5>, x<middle2>
    adcs x<product6>, x<product6>, x<middle3>
    umull2 v<acc0>.2d, v<ga5>.4s, v<gb5>.4s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v<paired_word9>.2d, v<acc0>.2d, #40
    ushr v<paired_word10>.2d, v<acc0>.2d, #24
    adcs x<product7>, x<product7>, x<middle4>
    adcs x<product8>, x<product8>, x<middle5>
    adcs x<product9>, x<product9>, xzr
    adc x<product10>, x<product10>, xzr
    umov x<lower_block0>, v6.d[0]
    subs x<product0>, x<product0>, x<lower_block0>
    umov x<lower_block1>, v7.d[0]
    sbcs x<product1>, x<product1>, x<lower_block1>
    umov x<diagonal>, v8.d[0]
    sbcs x<product2>, x<product2>, x<diagonal>
    umov x<diagonal>, v9.d[0]
    sbcs x<product3>, x<product3>, x<diagonal>
    umov x<diagonal>, v10.d[0]
    sbcs x<product4>, x<product4>, x<diagonal>
    umov x<diagonal>, v11.d[0]
    sbcs x<product5>, x<product5>, x<diagonal>
    umov x<diagonal>, v<paired_word6>.d[0]
    sbcs x<product6>, x<product6>, x<diagonal>
    umov x<diagonal>, v<paired_word7>.d[0]
    sbcs x<product7>, x<product7>, x<diagonal>
    umov x<diagonal>, v<paired_word8>.d[0]
    sbcs x<product8>, x<product8>, x<diagonal>
    umov x<diagonal>, v<paired_word9>.d[0]
    sbcs x<product9>, x<product9>, x<diagonal>
    umov x<diagonal>, v<paired_word10>.d[0]
    sbc x<product10>, x<product10>, x<diagonal>
    umov x<upper_block0>, v6.d[1]
    subs x<product0>, x<product0>, x<upper_block0>
    umov x<upper_block1>, v7.d[1]
    sbcs x<product1>, x<product1>, x<upper_block1>
    umov x<upper_block2>, v8.d[1]
    sbcs x<product2>, x<product2>, x<upper_block2>
    umov x<upper_block3>, v9.d[1]
    sbcs x<product3>, x<product3>, x<upper_block3>
    umov x<upper_block4>, v10.d[1]
    sbcs x<product4>, x<product4>, x<upper_block4>
    umov x<upper_block5>, v11.d[1]
    sbcs x<product5>, x<product5>, x<upper_block5>
    umov x<upper_block6>, v<paired_word6>.d[1]
    sbcs x<product6>, x<product6>, x<upper_block6>
    umov x<upper_block7>, v<paired_word7>.d[1]
    sbcs x<product7>, x<product7>, x<upper_block7>
    umov x<upper_block8>, v<paired_word8>.d[1]
    sbcs x<product8>, x<product8>, x<upper_block8>
    umov x<upper_block9>, v<paired_word9>.d[1]
    sbcs x<product9>, x<product9>, x<upper_block9>
    umov x<upper_block10>, v<paired_word10>.d[1]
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
    umov x<lower_block2>, v8.d[0]
    umov x<lower_block3>, v9.d[0]
    umov x<lower_block4>, v10.d[0]
    umov x<lower_block5>, v11.d[0]
    lsl x<fragment>, x<product0>, #12
    adds x<lower_block5>, x<lower_block5>, x<fragment>
    umov x<lower_block6>, v<paired_word6>.d[0]
    extr x<fragment>, x<product1>, x<product0>, #52
    adcs x<lower_block6>, x<lower_block6>, x<fragment>
    umov x<lower_block7>, v<paired_word7>.d[0]
    extr x<fragment>, x<product2>, x<product1>, #52
    adcs x<lower_block7>, x<lower_block7>, x<fragment>
    umov x<lower_block8>, v<paired_word8>.d[0]
    extr x<fragment>, x<product3>, x<product2>, #52
    adcs x<lower_block8>, x<lower_block8>, x<fragment>
    umov x<lower_block9>, v<paired_word9>.d[0]
    extr x<fragment>, x<product4>, x<product3>, #52
    adcs x<lower_block9>, x<lower_block9>, x<fragment>
    umov x<lower_block10>, v<paired_word10>.d[0]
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
    and x<r>, x<fold0>, #0xffffffffff
    add x<r>, x<r>, x<r>, lsl #4
    lsl x<injection>, x<r>, #48
    lsr x<top>, x<r>, #16
    extr x<residue0>, x<fold1>, x<fold0>, #40
    extr x<residue1>, x<fold2>, x<fold1>, #40
    extr x<residue2>, x<fold3>, x<fold2>, #40
    extr x<residue3>, x<fold4>, x<fold3>, #40
    extr x<residue4>, x<fold5>, x<fold4>, #40
    extr x<residue5>, x<fold6>, x<fold5>, #40
    extr x<residue6>, x<fold7>, x<fold6>, #40
    extr x<residue7>, x<fold8>, x<fold7>, #40
    extr x<residue8>, x<fold9>, x<fold8>, #40
    extr x<residue9>, x<fold10>, x<fold9>, #40
    adds x<residue9>, x<residue9>, x<injection>
    adc x<residue10>, x<top>, xzr
    fmov d0, x<residue0>
    ins v0.d[1], x<residue1>
    fmov d1, x<residue2>
    ins v1.d[1], x<residue3>
    fmov d2, x<residue4>
    ins v2.d[1], x<residue5>
    fmov d3, x<residue6>
    ins v3.d[1], x<residue7>
    fmov d4, x<residue8>
    ins v4.d[1], x<residue9>
    dup v5.2d, x<residue10>
slothy_zone0_end:

slothy_zone1_begin:
    ldp x<native0>, x<native1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<native2>, x<native3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<native4>, x<native5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<native6>, x<native7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<native8>, x<native9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldr x<native10>, [x1, #80] // @slothy:reads=[field_buffers]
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
    ldr d<slo>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr d<shi>, [x1, #41] // @slothy:reads=[field_buffers]
    ushr v<shi>.2d, v<shi>.2d, #4
    zip1 v<slices>.2d, v<slo>.2d, v<shi>.2d
    ushr v<upper_digits>.2d, v<slices>.2d, #28
    uzp1 v<ga0>.4s, v<slices>.4s, v<upper_digits>.4s
    and v<ga0>.16b, v<ga0>.16b, v<digit_mask>.16b
    ldr d<slo>, [x1, #7] // @slothy:reads=[field_buffers]
    ldr d<shi>, [x1, #48] // @slothy:reads=[field_buffers]
    ushr v<shi>.2d, v<shi>.2d, #4
    zip1 v<slices>.2d, v<slo>.2d, v<shi>.2d
    ushr v<upper_digits>.2d, v<slices>.2d, #28
    uzp1 v<ga1>.4s, v<slices>.4s, v<upper_digits>.4s
    and v<ga1>.16b, v<ga1>.16b, v<digit_mask>.16b
    ldr d<slo>, [x1, #14] // @slothy:reads=[field_buffers]
    ldr d<shi>, [x1, #55] // @slothy:reads=[field_buffers]
    ushr v<shi>.2d, v<shi>.2d, #4
    zip1 v<slices>.2d, v<slo>.2d, v<shi>.2d
    ushr v<upper_digits>.2d, v<slices>.2d, #28
    uzp1 v<ga2>.4s, v<slices>.4s, v<upper_digits>.4s
    and v<ga2>.16b, v<ga2>.16b, v<digit_mask>.16b
    ldr d<slo>, [x1, #21] // @slothy:reads=[field_buffers]
    ldr d<shi>, [x1, #62] // @slothy:reads=[field_buffers]
    ushr v<shi>.2d, v<shi>.2d, #4
    zip1 v<slices>.2d, v<slo>.2d, v<shi>.2d
    ushr v<upper_digits>.2d, v<slices>.2d, #28
    uzp1 v<ga3>.4s, v<slices>.4s, v<upper_digits>.4s
    and v<ga3>.16b, v<ga3>.16b, v<digit_mask>.16b
    ldr d<slo>, [x1, #28] // @slothy:reads=[field_buffers]
    ldr d<shi>, [x1, #69] // @slothy:reads=[field_buffers]
    ushr v<shi>.2d, v<shi>.2d, #4
    zip1 v<slices>.2d, v<slo>.2d, v<shi>.2d
    ushr v<upper_digits>.2d, v<slices>.2d, #28
    uzp1 v<ga4>.4s, v<slices>.4s, v<upper_digits>.4s
    and v<ga4>.16b, v<ga4>.16b, v<digit_mask>.16b
    ldr d<slo>, [x1, #35] // @slothy:reads=[field_buffers]
    ldr d<shi>, [x1, #76] // @slothy:reads=[field_buffers]
    ushr v<shi>.2d, v<shi>.2d, #4
    zip1 v<slices>.2d, v<slo>.2d, v<shi>.2d
    ushr v<upper_digits>.2d, v<slices>.2d, #28
    uzp1 v<ga5>.4s, v<slices>.4s, v<upper_digits>.4s
    mov x<mask24>, #0xffffff
    ins v<digit_mask>.s[2], w<mask24>
    mov x<mask31>, #0x7fffffff
    ins v<digit_mask>.s[3], w<mask31>
    and v<ga5>.16b, v<ga5>.16b, v<digit_mask>.16b
    ldp x<native0>, x<native1>, [x1, #88] // @slothy:reads=[field_buffers]
    ldp x<native2>, x<native3>, [x1, #104] // @slothy:reads=[field_buffers]
    ldp x<native4>, x<native5>, [x1, #120] // @slothy:reads=[field_buffers]
    ldp x<native6>, x<native7>, [x1, #136] // @slothy:reads=[field_buffers]
    ldp x<native8>, x<native9>, [x1, #152] // @slothy:reads=[field_buffers]
    ldr x<native10>, [x1, #168] // @slothy:reads=[field_buffers]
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
    ldr d<slo>, [x1, #88] // @slothy:reads=[field_buffers]
    ldr d<shi>, [x1, #129] // @slothy:reads=[field_buffers]
    ushr v<shi>.2d, v<shi>.2d, #4
    zip1 v<slices>.2d, v<slo>.2d, v<shi>.2d
    ushr v<upper_digits>.2d, v<slices>.2d, #28
    uzp1 v<gb0>.4s, v<slices>.4s, v<upper_digits>.4s
    and v<gb0>.16b, v<gb0>.16b, v<digit_mask>.16b
    ldr d<slo>, [x1, #95] // @slothy:reads=[field_buffers]
    ldr d<shi>, [x1, #136] // @slothy:reads=[field_buffers]
    ushr v<shi>.2d, v<shi>.2d, #4
    zip1 v<slices>.2d, v<slo>.2d, v<shi>.2d
    ushr v<upper_digits>.2d, v<slices>.2d, #28
    uzp1 v<gb1>.4s, v<slices>.4s, v<upper_digits>.4s
    and v<gb1>.16b, v<gb1>.16b, v<digit_mask>.16b
    ldr d<slo>, [x1, #102] // @slothy:reads=[field_buffers]
    ldr d<shi>, [x1, #143] // @slothy:reads=[field_buffers]
    ushr v<shi>.2d, v<shi>.2d, #4
    zip1 v<slices>.2d, v<slo>.2d, v<shi>.2d
    ushr v<upper_digits>.2d, v<slices>.2d, #28
    uzp1 v<gb2>.4s, v<slices>.4s, v<upper_digits>.4s
    and v<gb2>.16b, v<gb2>.16b, v<digit_mask>.16b
    ldr d<slo>, [x1, #109] // @slothy:reads=[field_buffers]
    ldr d<shi>, [x1, #150] // @slothy:reads=[field_buffers]
    ushr v<shi>.2d, v<shi>.2d, #4
    zip1 v<slices>.2d, v<slo>.2d, v<shi>.2d
    ushr v<upper_digits>.2d, v<slices>.2d, #28
    uzp1 v<gb3>.4s, v<slices>.4s, v<upper_digits>.4s
    and v<gb3>.16b, v<gb3>.16b, v<digit_mask>.16b
    ldr d<slo>, [x1, #116] // @slothy:reads=[field_buffers]
    ldr d<shi>, [x1, #157] // @slothy:reads=[field_buffers]
    ushr v<shi>.2d, v<shi>.2d, #4
    zip1 v<slices>.2d, v<slo>.2d, v<shi>.2d
    ushr v<upper_digits>.2d, v<slices>.2d, #28
    uzp1 v<gb4>.4s, v<slices>.4s, v<upper_digits>.4s
    and v<gb4>.16b, v<gb4>.16b, v<digit_mask>.16b
    ldr d<slo>, [x1, #123] // @slothy:reads=[field_buffers]
    ldr d<shi>, [x1, #164] // @slothy:reads=[field_buffers]
    ushr v<shi>.2d, v<shi>.2d, #4
    zip1 v<slices>.2d, v<slo>.2d, v<shi>.2d
    ushr v<upper_digits>.2d, v<slices>.2d, #28
    uzp1 v<gb5>.4s, v<slices>.4s, v<upper_digits>.4s
    mov x<mask24>, #0xffffff
    ins v<digit_mask>.s[2], w<mask24>
    mov x<mask31>, #0x7fffffff
    ins v<digit_mask>.s[3], w<mask31>
    and v<gb5>.16b, v<gb5>.16b, v<digit_mask>.16b
    str q0, [x0, #0] // @slothy:writes=[field_buffers]
    str q1, [x0, #16] // @slothy:writes=[field_buffers]
    str q2, [x0, #32] // @slothy:writes=[field_buffers]
    str q3, [x0, #48] // @slothy:writes=[field_buffers]
    str q4, [x0, #64] // @slothy:writes=[field_buffers]
    umov x<last_real>, v5.d[0]
    str x<last_real>, [x0, #80] // @slothy:writes=[field_buffers]
    umull v<acc0>.2d, v<ga0>.2s, v<gb0>.2s
    orr v6.16b, v<acc0>.16b, v<acc0>.16b
    // Subtractive split at bit 192. Keep the absolute differences in registers.
    ext v<swapped>.16b, v<gb0>.16b, v<gb0>.16b, #8
    umull2 v<acc1>.2d, v<ga0>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga0>.2s, v<swapped>.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v6.2d, v<acc1>.2d, #28
    subs x<da0>, x<left_sum3>, x<left_sum0>
    sbcs x<da1>, x<left_sum4>, x<left_sum1>
    sbcs x<da2>, x<left_sum5>, x<left_sum2>
    csetm x<da_mask>, cc
    umull v<acc0>.2d, v<ga1>.2s, v<gb0>.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v<gb0>.4s
    umlal v<acc0>.2d, v<ga0>.2s, v<gb1>.2s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v6.2d, v<acc0>.2d, #56
    ushr v7.2d, v<acc0>.2d, #8
    eor x<da0>, x<da0>, x<da_mask>
    eor x<da1>, x<da1>, x<da_mask>
    eor x<da2>, x<da2>, x<da_mask>
    and x<da_bit>, x<da_mask>, #1
    adds x<da0>, x<da0>, x<da_bit>
    ext v<swapped>.16b, v<gb0>.16b, v<gb0>.16b, #8
    umull2 v<acc1>.2d, v<ga1>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb1>.16b, v<gb1>.16b, #8
    umlal2 v<acc1>.2d, v<ga0>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga0>.2s, v<swapped>.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v7.2d, v<acc1>.2d, #20
    adcs x<da1>, x<da1>, xzr
    adc x<da2>, x<da2>, xzr
    subs x<db0>, x<right_sum3>, x<right_sum0>
    sbcs x<db1>, x<right_sum4>, x<right_sum1>
    sbcs x<db2>, x<right_sum5>, x<right_sum2>
    csetm x<db_mask>, cc
    eor x<db0>, x<db0>, x<db_mask>
    umull v<acc0>.2d, v<ga2>.2s, v<gb0>.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v<gb0>.4s
    umlal v<acc0>.2d, v<ga1>.2s, v<gb1>.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v<gb1>.4s
    umlal v<acc0>.2d, v<ga0>.2s, v<gb2>.2s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v7.2d, v<acc0>.2d, #48
    ushr v8.2d, v<acc0>.2d, #16
    eor x<db1>, x<db1>, x<db_mask>
    eor x<db2>, x<db2>, x<db_mask>
    and x<db_bit>, x<db_mask>, #1
    adds x<db0>, x<db0>, x<db_bit>
    adcs x<db1>, x<db1>, xzr
    adc x<db2>, x<db2>, xzr
    eon x<negative>, x<da_mask>, x<db_mask>
    ext v<swapped>.16b, v<gb0>.16b, v<gb0>.16b, #8
    umull2 v<acc1>.2d, v<ga2>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb1>.16b, v<gb1>.16b, #8
    umlal2 v<acc1>.2d, v<ga1>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb2>.16b, v<gb2>.16b, #8
    umlal2 v<acc1>.2d, v<ga0>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga0>.2s, v<swapped>.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v8.2d, v<acc1>.2d, #12

    dup v<native_sign>.2d, x<negative>
    subs x<leaf_da>, x<left_sum1>, x<left_sum0>
    csetm x<leaf_ma>, cc
    cneg x<leaf_da>, x<leaf_da>, cc
    subs x<leaf_db>, x<right_sum1>, x<right_sum0>
    csetm x<leaf_mb>, cc
    cneg x<leaf_db>, x<leaf_db>, cc
    eon x<leaf_mask>, x<leaf_ma>, x<leaf_mb>
    umull v<acc0>.2d, v<ga3>.2s, v<gb0>.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v<gb0>.4s
    umlal v<acc0>.2d, v<ga2>.2s, v<gb1>.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v<gb1>.4s
    umlal v<acc0>.2d, v<ga1>.2s, v<gb2>.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v<gb2>.4s
    umlal v<acc0>.2d, v<ga0>.2s, v<gb3>.2s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v8.2d, v<acc0>.2d, #40
    ushr v9.2d, v<acc0>.2d, #24
    mul x<leaf_cross0>, x<leaf_da>, x<leaf_db>
    umulh x<leaf_cross1>, x<leaf_da>, x<leaf_db>
    eor x<leaf_cross0>, x<leaf_cross0>, x<leaf_mask>
    eor x<leaf_cross1>, x<leaf_cross1>, x<leaf_mask>
    mul x<product0>, x<left_sum0>, x<right_sum0>
    umulh x<product1>, x<left_sum0>, x<right_sum0>
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product0>
    ext v<swapped>.16b, v<gb0>.16b, v<gb0>.16b, #8
    umull2 v<acc1>.2d, v<ga3>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb1>.16b, v<gb1>.16b, #8
    umlal2 v<acc1>.2d, v<ga2>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb2>.16b, v<gb2>.16b, #8
    umlal2 v<acc1>.2d, v<ga1>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb3>.16b, v<gb3>.16b, #8
    umlal2 v<acc1>.2d, v<ga0>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga0>.2s, v<swapped>.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v9.2d, v<acc1>.2d, #4
    adcs x<leaf_cross1>, x<leaf_cross1>, x<product1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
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
    umull v<acc0>.2d, v<ga4>.2s, v<gb0>.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v<gb0>.4s
    umlal v<acc0>.2d, v<ga3>.2s, v<gb1>.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v<gb1>.4s
    umlal v<acc0>.2d, v<ga2>.2s, v<gb2>.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v<gb2>.4s
    umlal v<acc0>.2d, v<ga1>.2s, v<gb3>.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v<gb3>.4s
    umlal v<acc0>.2d, v<ga0>.2s, v<gb4>.2s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v9.2d, v<acc0>.2d, #32
    mul x<leaf_mid>, x<left_sum1>, x<right_sum2>
    umulh x<leaf_hi>, x<left_sum1>, x<right_sum2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<product2>, x<product2>, x<leaf_lo>
    adcs x<product3>, x<product3>, x<leaf_mid>
    adc x<product4>, x<leaf_hi>, xzr
    mul x<leaf_lo>, x<right_sum0>, x<left_sum2>
    umulh x<leaf_carry>, x<right_sum0>, x<left_sum2>
    ext v<swapped>.16b, v<gb0>.16b, v<gb0>.16b, #8
    umull2 v<acc1>.2d, v<ga4>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb1>.16b, v<gb1>.16b, #8
    umlal2 v<acc1>.2d, v<ga3>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb2>.16b, v<gb2>.16b, #8
    umlal2 v<acc1>.2d, v<ga2>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb3>.16b, v<gb3>.16b, #8
    umlal2 v<acc1>.2d, v<ga1>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb4>.16b, v<gb4>.16b, #8
    umlal2 v<acc1>.2d, v<ga0>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga0>.2s, v<swapped>.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v9.2d, v<acc1>.2d, #60
    ushr v10.2d, v<acc1>.2d, #4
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
    umull v<acc0>.2d, v<ga5>.2s, v<gb0>.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v<gb0>.4s
    umlal v<acc0>.2d, v<ga4>.2s, v<gb1>.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v<gb1>.4s
    umlal v<acc0>.2d, v<ga3>.2s, v<gb2>.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v<gb2>.4s
    umlal v<acc0>.2d, v<ga2>.2s, v<gb3>.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v<gb3>.4s
    umlal v<acc0>.2d, v<ga1>.2s, v<gb4>.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v<gb4>.4s
    umlal v<acc0>.2d, v<ga0>.2s, v<gb5>.2s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v10.2d, v<acc0>.2d, #24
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
    ext v<swapped>.16b, v<gb0>.16b, v<gb0>.16b, #8
    umull2 v<acc1>.2d, v<ga5>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb1>.16b, v<gb1>.16b, #8
    umlal2 v<acc1>.2d, v<ga4>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb2>.16b, v<gb2>.16b, #8
    umlal2 v<acc1>.2d, v<ga3>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb3>.16b, v<gb3>.16b, #8
    umlal2 v<acc1>.2d, v<ga2>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb4>.16b, v<gb4>.16b, #8
    umlal2 v<acc1>.2d, v<ga1>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb5>.16b, v<gb5>.16b, #8
    umlal2 v<acc1>.2d, v<ga0>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga0>.2s, v<swapped>.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v10.2d, v<acc1>.2d, #52
    ushr v11.2d, v<acc1>.2d, #12
    adcs x<leaf_cross0>, x<leaf_cross0>, x<product6>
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
    adc x<leaf_hi>, x<leaf_hi>, xzr
    umull2 v<acc0>.2d, v<ga5>.4s, v<gb0>.4s
    umlal v<acc0>.2d, v<ga5>.2s, v<gb1>.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v<gb1>.4s
    umlal v<acc0>.2d, v<ga4>.2s, v<gb2>.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v<gb2>.4s
    umlal v<acc0>.2d, v<ga3>.2s, v<gb3>.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v<gb3>.4s
    umlal v<acc0>.2d, v<ga2>.2s, v<gb4>.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v<gb4>.4s
    umlal v<acc0>.2d, v<ga1>.2s, v<gb5>.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v<gb5>.4s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v11.2d, v<acc0>.2d, #16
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
    ext v<swapped>.16b, v<gb1>.16b, v<gb1>.16b, #8
    umull2 v<acc1>.2d, v<ga5>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb2>.16b, v<gb2>.16b, #8
    umlal2 v<acc1>.2d, v<ga4>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb3>.16b, v<gb3>.16b, #8
    umlal2 v<acc1>.2d, v<ga3>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb4>.16b, v<gb4>.16b, #8
    umlal2 v<acc1>.2d, v<ga2>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb5>.16b, v<gb5>.16b, #8
    umlal2 v<acc1>.2d, v<ga1>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<swapped>.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v11.2d, v<acc1>.2d, #44
    ushr v<paired_word6>.2d, v<acc1>.2d, #20
    adc x<product10>, x<leaf_hi>, x<product10>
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
    umulh x<middle1>, x<da0>, x<db0>
    umull2 v<acc0>.2d, v<ga5>.4s, v<gb1>.4s
    umlal v<acc0>.2d, v<ga5>.2s, v<gb2>.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v<gb2>.4s
    umlal v<acc0>.2d, v<ga4>.2s, v<gb3>.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v<gb3>.4s
    umlal v<acc0>.2d, v<ga3>.2s, v<gb4>.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v<gb4>.4s
    umlal v<acc0>.2d, v<ga2>.2s, v<gb5>.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v<gb5>.4s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v<paired_word6>.2d, v<acc0>.2d, #8
    cmp x<leaf_mask>, #1
    adcs x<leaf_cross0>, x<leaf_cross0>, x<middle0>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<middle1>
    adc x<leaf_cross2>, x<leaf_mask>, xzr
    mul x<middle2>, x<da1>, x<db1>
    umulh x<middle3>, x<da1>, x<db1>
    adds x<leaf_cross0>, x<leaf_cross0>, x<middle2>
    adcs x<leaf_cross1>, x<leaf_cross1>, x<middle3>
    adc x<leaf_cross2>, x<leaf_cross2>, xzr
    ext v<swapped>.16b, v<gb2>.16b, v<gb2>.16b, #8
    umull2 v<acc1>.2d, v<ga5>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb3>.16b, v<gb3>.16b, #8
    umlal2 v<acc1>.2d, v<ga4>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb4>.16b, v<gb4>.16b, #8
    umlal2 v<acc1>.2d, v<ga3>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb5>.16b, v<gb5>.16b, #8
    umlal2 v<acc1>.2d, v<ga2>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<swapped>.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v<paired_word6>.2d, v<acc1>.2d, #36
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
    umull2 v<acc0>.2d, v<ga5>.4s, v<gb2>.4s
    umlal v<acc0>.2d, v<ga5>.2s, v<gb3>.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v<gb3>.4s
    umlal v<acc0>.2d, v<ga4>.2s, v<gb4>.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v<gb4>.4s
    umlal v<acc0>.2d, v<ga3>.2s, v<gb5>.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v<gb5>.4s
    usra v<acc0>.2d, v<acc1>.2d, #28
    orr v<paired_word7>.16b, v<acc0>.16b, v<acc0>.16b
    mul x<leaf_lo>, x<db0>, x<da2>
    umulh x<leaf_carry>, x<db0>, x<da2>
    mul x<leaf_mid>, x<db1>, x<da2>
    umulh x<leaf_hi>, x<db1>, x<da2>
    adds x<leaf_mid>, x<leaf_mid>, x<leaf_carry>
    adc x<leaf_hi>, x<leaf_hi>, xzr
    adds x<middle2>, x<middle2>, x<leaf_lo>
    adcs x<middle3>, x<middle3>, x<leaf_mid>
    ext v<swapped>.16b, v<gb3>.16b, v<gb3>.16b, #8
    umull2 v<acc1>.2d, v<ga5>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb4>.16b, v<gb4>.16b, #8
    umlal2 v<acc1>.2d, v<ga4>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb5>.16b, v<gb5>.16b, #8
    umlal2 v<acc1>.2d, v<ga3>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<swapped>.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v<paired_word7>.2d, v<acc1>.2d, #28
    adcs x<middle4>, x<middle4>, x<leaf_hi>
    adc x<middle5>, xzr, xzr
    mul x<leaf_lo>, x<da2>, x<db2>
    umulh x<leaf_hi>, x<da2>, x<db2>
    adds x<middle4>, x<middle4>, x<leaf_lo>
    adc x<middle5>, x<middle5>, x<leaf_hi>
    umov x<negative>, v<native_sign>.d[0]
    // Merge the diagonals and signed difference into the middle 384-bit coefficient.
    eor x<middle0>, x<middle0>, x<negative>
    umull2 v<acc0>.2d, v<ga5>.4s, v<gb3>.4s
    umlal v<acc0>.2d, v<ga5>.2s, v<gb4>.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v<gb4>.4s
    umlal v<acc0>.2d, v<ga4>.2s, v<gb5>.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v<gb5>.4s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v<paired_word7>.2d, v<acc0>.2d, #56
    ushr v<paired_word8>.2d, v<acc0>.2d, #8
    eor x<middle1>, x<middle1>, x<negative>
    eor x<middle2>, x<middle2>, x<negative>
    eor x<middle3>, x<middle3>, x<negative>
    eor x<middle4>, x<middle4>, x<negative>
    eor x<middle5>, x<middle5>, x<negative>
    cmp x<negative>, #1
    ext v<swapped>.16b, v<gb4>.16b, v<gb4>.16b, #8
    umull2 v<acc1>.2d, v<ga5>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb5>.16b, v<gb5>.16b, #8
    umlal2 v<acc1>.2d, v<ga4>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<swapped>.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v<paired_word8>.2d, v<acc1>.2d, #20
    adcs x<middle0>, x<middle0>, x<product0>
    adcs x<middle1>, x<middle1>, x<product1>
    adcs x<middle2>, x<middle2>, x<product2>
    adcs x<middle3>, x<middle3>, x<product3>
    adcs x<middle4>, x<middle4>, x<product4>
    adc x<middle5>, x<middle5>, x<product5>
    adds x<middle0>, x<middle0>, x<product6>
    umull2 v<acc0>.2d, v<ga5>.4s, v<gb4>.4s
    umlal v<acc0>.2d, v<ga5>.2s, v<gb5>.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v<gb5>.4s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v<paired_word8>.2d, v<acc0>.2d, #48
    ushr v<paired_word9>.2d, v<acc0>.2d, #16
    adcs x<middle1>, x<middle1>, x<product7>
    adcs x<middle2>, x<middle2>, x<product8>
    adcs x<middle3>, x<middle3>, x<product9>
    adcs x<middle4>, x<middle4>, x<product10>
    adc x<middle5>, x<middle5>, xzr
    ext v<swapped>.16b, v<gb5>.16b, v<gb5>.16b, #8
    umull2 v<acc1>.2d, v<ga5>.4s, v<swapped>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<swapped>.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v<paired_word9>.2d, v<acc1>.2d, #12
    adds x<product3>, x<product3>, x<middle0>
    adcs x<product4>, x<product4>, x<middle1>
    adcs x<product5>, x<product5>, x<middle2>
    adcs x<product6>, x<product6>, x<middle3>
    umull2 v<acc0>.2d, v<ga5>.4s, v<gb5>.4s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v<paired_word9>.2d, v<acc0>.2d, #40
    ushr v<paired_word10>.2d, v<acc0>.2d, #24
    adcs x<product7>, x<product7>, x<middle4>
    adcs x<product8>, x<product8>, x<middle5>
    adcs x<product9>, x<product9>, xzr
    adc x<product10>, x<product10>, xzr
    umov x<lower_block0>, v6.d[0]
    subs x<product0>, x<product0>, x<lower_block0>
    umov x<lower_block1>, v7.d[0]
    sbcs x<product1>, x<product1>, x<lower_block1>
    umov x<diagonal>, v8.d[0]
    sbcs x<product2>, x<product2>, x<diagonal>
    umov x<diagonal>, v9.d[0]
    sbcs x<product3>, x<product3>, x<diagonal>
    umov x<diagonal>, v10.d[0]
    sbcs x<product4>, x<product4>, x<diagonal>
    umov x<diagonal>, v11.d[0]
    sbcs x<product5>, x<product5>, x<diagonal>
    umov x<diagonal>, v<paired_word6>.d[0]
    sbcs x<product6>, x<product6>, x<diagonal>
    umov x<diagonal>, v<paired_word7>.d[0]
    sbcs x<product7>, x<product7>, x<diagonal>
    umov x<diagonal>, v<paired_word8>.d[0]
    sbcs x<product8>, x<product8>, x<diagonal>
    umov x<diagonal>, v<paired_word9>.d[0]
    sbcs x<product9>, x<product9>, x<diagonal>
    umov x<diagonal>, v<paired_word10>.d[0]
    sbc x<product10>, x<product10>, x<diagonal>
    umov x<upper_block0>, v6.d[1]
    subs x<product0>, x<product0>, x<upper_block0>
    umov x<upper_block1>, v7.d[1]
    sbcs x<product1>, x<product1>, x<upper_block1>
    umov x<upper_block2>, v8.d[1]
    sbcs x<product2>, x<product2>, x<upper_block2>
    umov x<upper_block3>, v9.d[1]
    sbcs x<product3>, x<product3>, x<upper_block3>
    umov x<upper_block4>, v10.d[1]
    sbcs x<product4>, x<product4>, x<upper_block4>
    umov x<upper_block5>, v11.d[1]
    sbcs x<product5>, x<product5>, x<upper_block5>
    umov x<upper_block6>, v<paired_word6>.d[1]
    sbcs x<product6>, x<product6>, x<upper_block6>
    umov x<upper_block7>, v<paired_word7>.d[1]
    sbcs x<product7>, x<product7>, x<upper_block7>
    umov x<upper_block8>, v<paired_word8>.d[1]
    sbcs x<product8>, x<product8>, x<upper_block8>
    umov x<upper_block9>, v<paired_word9>.d[1]
    sbcs x<product9>, x<product9>, x<upper_block9>
    umov x<upper_block10>, v<paired_word10>.d[1]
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
    umov x<lower_block2>, v8.d[0]
    umov x<lower_block3>, v9.d[0]
    umov x<lower_block4>, v10.d[0]
    umov x<lower_block5>, v11.d[0]
    lsl x<fragment>, x<product0>, #12
    adds x<lower_block5>, x<lower_block5>, x<fragment>
    umov x<lower_block6>, v<paired_word6>.d[0]
    extr x<fragment>, x<product1>, x<product0>, #52
    adcs x<lower_block6>, x<lower_block6>, x<fragment>
    umov x<lower_block7>, v<paired_word7>.d[0]
    extr x<fragment>, x<product2>, x<product1>, #52
    adcs x<lower_block7>, x<lower_block7>, x<fragment>
    umov x<lower_block8>, v<paired_word8>.d[0]
    extr x<fragment>, x<product3>, x<product2>, #52
    adcs x<lower_block8>, x<lower_block8>, x<fragment>
    umov x<lower_block9>, v<paired_word9>.d[0]
    extr x<fragment>, x<product4>, x<product3>, #52
    adcs x<lower_block9>, x<lower_block9>, x<fragment>
    umov x<lower_block10>, v<paired_word10>.d[0]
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
    and x<r>, x<fold0>, #0x7fffffffff
    add x<r>, x<r>, x<r>, lsl #4
    lsl x<injection>, x<r>, #49
    lsr x<top>, x<r>, #15
    extr x<residue0>, x<fold1>, x<fold0>, #39
    extr x<residue1>, x<fold2>, x<fold1>, #39
    extr x<residue2>, x<fold3>, x<fold2>, #39
    extr x<residue3>, x<fold4>, x<fold3>, #39
    extr x<residue4>, x<fold5>, x<fold4>, #39
    extr x<residue5>, x<fold6>, x<fold5>, #39
    extr x<residue6>, x<fold7>, x<fold6>, #39
    extr x<residue7>, x<fold8>, x<fold7>, #39
    extr x<residue8>, x<fold9>, x<fold8>, #39
    extr x<residue9>, x<fold10>, x<fold9>, #39
    adds x<residue9>, x<residue9>, x<injection>
    adc x<residue10>, x<top>, xzr
    stp x<residue0>, x<residue1>, [x0, #88] // @slothy:writes=[field_buffers]
    stp x<residue2>, x<residue3>, [x0, #104] // @slothy:writes=[field_buffers]
    stp x<residue4>, x<residue5>, [x0, #120] // @slothy:writes=[field_buffers]
    stp x<residue6>, x<residue7>, [x0, #136] // @slothy:writes=[field_buffers]
    stp x<residue8>, x<residue9>, [x0, #152] // @slothy:writes=[field_buffers]
    str x<residue10>, [x0, #168] // @slothy:writes=[field_buffers]
slothy_zone1_end:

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
.size fe17t2p664m1_xp2a1_montsqr_ulazy2p_ulazy2p, .-fe17t2p664m1_xp2a1_montsqr_ulazy2p_ulazy2p
.section .note.GNU-stack,"",%progbits
