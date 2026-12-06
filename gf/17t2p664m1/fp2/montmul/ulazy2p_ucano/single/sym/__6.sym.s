// @id: gf_fp2_17t2p664m1_xp2a1_montmul_ulazy2p_ucano__6
// @tags: fp2, montgomery, ulazy2p-ucano, scalar-low, fmov-pack
// @parent: gf_fp2_17t2p664m1_xp2a1_montmul_ulazy2p_ucano__5
// @note: Multiply the native low halves while SIMD convolves the high halves and their uncarried digit sums.

// x0 = out, x1 = a, x2 = b. Eleven little-endian words per coefficient, inputs in [0,2p), outputs in [0,p), R = 2^704.
.text
.p2align 6
.global fe17t2p664m1_xp2a1_montmul_ulazy2p_ucano
.type fe17t2p664m1_xp2a1_montmul_ulazy2p_ucano, %function
fe17t2p664m1_xp2a1_montmul_ulazy2p_ucano:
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
    ldp x<left_sum0>, x<left_sum1>, [x1, #88] // @slothy:reads=[field_buffers]
    ldp x<left_sum2>, x<left_sum3>, [x1, #104] // @slothy:reads=[field_buffers]
    ldp x<left_sum4>, x<native5>, [x1, #120] // @slothy:reads=[field_buffers]
    ldp x<native6>, x<native7>, [x1, #136] // @slothy:reads=[field_buffers]
    ldp x<native8>, x<native9>, [x1, #152] // @slothy:reads=[field_buffers]
    ldr x<native10>, [x1, #168] // @slothy:reads=[field_buffers]
    ubfx x<digit_l>, x<left_sum0>, #0, #28
    ubfx x<digit_h>, x<native5>, #12, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d<ga0>, x<pair>
    ubfx x<digit_l>, x<left_sum0>, #28, #28
    extr x<digit_h>, x<native6>, x<native5>, #40
    and x<digit_h>, x<digit_h>, #0xfffffff
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<ga0>.d[1], x<pair>
    extr x<digit_l>, x<left_sum1>, x<left_sum0>, #56
    and x<digit_l>, x<digit_l>, #0xfffffff
    ubfx x<digit_h>, x<native6>, #4, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d<ga1>, x<pair>
    ubfx x<digit_l>, x<left_sum1>, #20, #28
    ubfx x<digit_h>, x<native6>, #32, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<ga1>.d[1], x<pair>
    extr x<digit_l>, x<left_sum2>, x<left_sum1>, #48
    and x<digit_l>, x<digit_l>, #0xfffffff
    extr x<digit_h>, x<native7>, x<native6>, #60
    and x<digit_h>, x<digit_h>, #0xfffffff
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d<ga2>, x<pair>
    ubfx x<digit_l>, x<left_sum2>, #12, #28
    ubfx x<digit_h>, x<native7>, #24, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<ga2>.d[1], x<pair>
    extr x<digit_l>, x<left_sum3>, x<left_sum2>, #40
    and x<digit_l>, x<digit_l>, #0xfffffff
    extr x<digit_h>, x<native8>, x<native7>, #52
    and x<digit_h>, x<digit_h>, #0xfffffff
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d<ga3>, x<pair>
    ubfx x<digit_l>, x<left_sum3>, #4, #28
    ubfx x<digit_h>, x<native8>, #16, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<ga3>.d[1], x<pair>
    ubfx x<digit_l>, x<left_sum3>, #32, #28
    extr x<digit_h>, x<native9>, x<native8>, #44
    and x<digit_h>, x<digit_h>, #0xfffffff
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d<ga4>, x<pair>
    extr x<digit_l>, x<left_sum4>, x<left_sum3>, #60
    and x<digit_l>, x<digit_l>, #0xfffffff
    ubfx x<digit_h>, x<native9>, #8, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<ga4>.d[1], x<pair>
    ubfx x<digit_l>, x<left_sum4>, #24, #28
    ubfx x<digit_h>, x<native9>, #36, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d<ga5>, x<pair>
    extr x<digit_l>, x<native5>, x<left_sum4>, #52
    and x<digit_l>, x<digit_l>, #0xffffff
    ubfx x<digit_h>, x<native10>, #0, #31
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<ga5>.d[1], x<pair>
    and x<left_sum5>, x<native5>, #0xfff
    ushr v<other_digit>.2d, v<ga0>.2d, #32
    add v<ga0>.4s, v<ga0>.4s, v<other_digit>.4s
    ushr v<other_digit>.2d, v<ga1>.2d, #32
    add v<ga1>.4s, v<ga1>.4s, v<other_digit>.4s
    ushr v<other_digit>.2d, v<ga2>.2d, #32
    add v<ga2>.4s, v<ga2>.4s, v<other_digit>.4s
    ushr v<other_digit>.2d, v<ga3>.2d, #32
    add v<ga3>.4s, v<ga3>.4s, v<other_digit>.4s
    ushr v<other_digit>.2d, v<ga4>.2d, #32
    add v<ga4>.4s, v<ga4>.4s, v<other_digit>.4s
    ushr v<other_digit>.2d, v<ga5>.2d, #32
    add v<ga5>.4s, v<ga5>.4s, v<other_digit>.4s
    ldp x<block_a0>, x<block_a1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x2, #88] // @slothy:reads=[field_buffers]
    subs x<right_sum0>, x<block_a0>, x<block_b0>
    sbcs x<right_sum1>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x2, #104] // @slothy:reads=[field_buffers]
    sbcs x<right_sum2>, x<block_a0>, x<block_b0>
    sbcs x<right_sum3>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x2, #32] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x2, #120] // @slothy:reads=[field_buffers]
    sbcs x<right_sum4>, x<block_a0>, x<block_b0>
    sbcs x<native5>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x2, #48] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x2, #136] // @slothy:reads=[field_buffers]
    sbcs x<native6>, x<block_a0>, x<block_b0>
    sbcs x<native7>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x2, #64] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x2, #152] // @slothy:reads=[field_buffers]
    sbcs x<native8>, x<block_a0>, x<block_b0>
    sbcs x<native9>, x<block_a1>, x<block_b1>
    ldr x<block_a0>, [x2, #80] // @slothy:reads=[field_buffers]
    ldr x<block_b0>, [x2, #168] // @slothy:reads=[field_buffers]
    sbc x<native10>, x<block_a0>, x<block_b0>
    subs x<right_sum0>, x<right_sum0>, #2
    sbcs x<right_sum1>, x<right_sum1>, xzr
    sbcs x<right_sum2>, x<right_sum2>, xzr
    sbcs x<right_sum3>, x<right_sum3>, xzr
    sbcs x<right_sum4>, x<right_sum4>, xzr
    sbcs x<native5>, x<native5>, xzr
    sbcs x<native6>, x<native6>, xzr
    sbcs x<native7>, x<native7>, xzr
    sbcs x<native8>, x<native8>, xzr
    sbcs x<native9>, x<native9>, xzr
    sbc x<native10>, x<native10>, xzr
    mov x<k>, #0x22000000
    add x<native10>, x<native10>, x<k>
    ubfx x<digit_l>, x<right_sum0>, #0, #28
    ubfx x<digit_h>, x<native5>, #12, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d<gb0>, x<pair>
    ubfx x<digit_l>, x<right_sum0>, #28, #28
    extr x<digit_h>, x<native6>, x<native5>, #40
    and x<digit_h>, x<digit_h>, #0xfffffff
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<gb0>.d[1], x<pair>
    extr x<digit_l>, x<right_sum1>, x<right_sum0>, #56
    and x<digit_l>, x<digit_l>, #0xfffffff
    ubfx x<digit_h>, x<native6>, #4, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d<gb1>, x<pair>
    ubfx x<digit_l>, x<right_sum1>, #20, #28
    ubfx x<digit_h>, x<native6>, #32, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<gb1>.d[1], x<pair>
    extr x<digit_l>, x<right_sum2>, x<right_sum1>, #48
    and x<digit_l>, x<digit_l>, #0xfffffff
    extr x<digit_h>, x<native7>, x<native6>, #60
    and x<digit_h>, x<digit_h>, #0xfffffff
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d<gb2>, x<pair>
    ubfx x<digit_l>, x<right_sum2>, #12, #28
    ubfx x<digit_h>, x<native7>, #24, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<gb2>.d[1], x<pair>
    extr x<digit_l>, x<right_sum3>, x<right_sum2>, #40
    and x<digit_l>, x<digit_l>, #0xfffffff
    extr x<digit_h>, x<native8>, x<native7>, #52
    and x<digit_h>, x<digit_h>, #0xfffffff
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d<gb3>, x<pair>
    ubfx x<digit_l>, x<right_sum3>, #4, #28
    ubfx x<digit_h>, x<native8>, #16, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<gb3>.d[1], x<pair>
    ubfx x<digit_l>, x<right_sum3>, #32, #28
    extr x<digit_h>, x<native9>, x<native8>, #44
    and x<digit_h>, x<digit_h>, #0xfffffff
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d<gb4>, x<pair>
    extr x<digit_l>, x<right_sum4>, x<right_sum3>, #60
    and x<digit_l>, x<digit_l>, #0xfffffff
    ubfx x<digit_h>, x<native9>, #8, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<gb4>.d[1], x<pair>
    ubfx x<digit_l>, x<right_sum4>, #24, #28
    ubfx x<digit_h>, x<native9>, #36, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d<gb5>, x<pair>
    extr x<digit_l>, x<native5>, x<right_sum4>, #52
    and x<digit_l>, x<digit_l>, #0xffffff
    ubfx x<digit_h>, x<native10>, #0, #31
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<gb5>.d[1], x<pair>
    and x<right_sum5>, x<native5>, #0xfff
    ushr v<other_digit>.2d, v<gb0>.2d, #32
    add v<gb0>.4s, v<gb0>.4s, v<other_digit>.4s
    ushr v<other_digit>.2d, v<gb1>.2d, #32
    add v<gb1>.4s, v<gb1>.4s, v<other_digit>.4s
    ushr v<other_digit>.2d, v<gb2>.2d, #32
    add v<gb2>.4s, v<gb2>.4s, v<other_digit>.4s
    ushr v<other_digit>.2d, v<gb3>.2d, #32
    add v<gb3>.4s, v<gb3>.4s, v<other_digit>.4s
    ushr v<other_digit>.2d, v<gb4>.2d, #32
    add v<gb4>.4s, v<gb4>.4s, v<other_digit>.4s
    ushr v<other_digit>.2d, v<gb5>.2d, #32
    add v<gb5>.4s, v<gb5>.4s, v<other_digit>.4s
    ext v<gs0>.16b, v<gb0>.16b, v<gb0>.16b, #8
    ext v<gs1>.16b, v<gb1>.16b, v<gb1>.16b, #8
    ext v<gs2>.16b, v<gb2>.16b, v<gb2>.16b, #8
    ext v<gs3>.16b, v<gb3>.16b, v<gb3>.16b, #8
    ext v<gs4>.16b, v<gb4>.16b, v<gb4>.16b, #8
    ext v<gs5>.16b, v<gb5>.16b, v<gb5>.16b, #8
    umull v<acc0>.2d, v<ga0>.2s, v<gb0>.2s
    orr v6.16b, v<acc0>.16b, v<acc0>.16b
    // Subtractive split at bit 192. Keep the absolute differences in registers.
    umull2 v<acc1>.2d, v<ga0>.4s, v<gs0>.4s
    umlal v<acc1>.2d, v<ga0>.2s, v<gs0>.2s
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
    umull2 v<acc1>.2d, v<ga1>.4s, v<gs0>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<gs0>.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v<gs1>.4s
    umlal v<acc1>.2d, v<ga0>.2s, v<gs1>.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v7.2d, v<acc1>.2d, #20
    adcs x<da1>, x<da1>, xzr
    adc x<da2>, x<da2>, xzr
    subs x<db0>, x<right_sum3>, x<right_sum0>
    sbcs x<db1>, x<right_sum4>, x<right_sum1>
    sbcs x<db2>, x<right_sum5>, x<right_sum2>
    csetm x<db_mask>, cc
    umull v<acc0>.2d, v<ga2>.2s, v<gb0>.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v<gb0>.4s
    umlal v<acc0>.2d, v<ga1>.2s, v<gb1>.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v<gb1>.4s
    umlal v<acc0>.2d, v<ga0>.2s, v<gb2>.2s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v7.2d, v<acc0>.2d, #48
    ushr v8.2d, v<acc0>.2d, #16
    eor x<db0>, x<db0>, x<db_mask>
    eor x<db1>, x<db1>, x<db_mask>
    eor x<db2>, x<db2>, x<db_mask>
    and x<db_bit>, x<db_mask>, #1
    adds x<db0>, x<db0>, x<db_bit>
    adcs x<db1>, x<db1>, xzr
    adc x<db2>, x<db2>, xzr
    umull2 v<acc1>.2d, v<ga2>.4s, v<gs0>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<gs0>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<gs1>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<gs1>.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v<gs2>.4s
    umlal v<acc1>.2d, v<ga0>.2s, v<gs2>.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v8.2d, v<acc1>.2d, #12
    eon x<negative>, x<da_mask>, x<db_mask>

    // Low diagonal.

    // Product row 0, shifted by 0 bits.
    mul x<product0>, x<left_sum0>, x<right_sum0>
    umulh x<row_high0>, x<left_sum0>, x<right_sum0>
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
    mul x<product1>, x<left_sum0>, x<right_sum1>
    umulh x<row_high1>, x<left_sum0>, x<right_sum1>
    mul x<product2>, x<left_sum0>, x<right_sum2>
    umulh x<row_high2>, x<left_sum0>, x<right_sum2>
    adds x<product1>, x<product1>, x<row_high0>
    adcs x<product2>, x<product2>, x<row_high1>
    adc x<product3>, x<row_high2>, xzr

    // Product row 1, shifted by 64 bits.
    umull2 v<acc1>.2d, v<ga3>.4s, v<gs0>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<gs0>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<gs1>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<gs1>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<gs2>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<gs2>.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v<gs3>.4s
    umlal v<acc1>.2d, v<ga0>.2s, v<gs3>.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v9.2d, v<acc1>.2d, #4
    mul x<row_low>, x<left_sum1>, x<right_sum0>
    umulh x<row_high0>, x<left_sum1>, x<right_sum0>
    adds x<product1>, x<product1>, x<row_low>
    mul x<row_low>, x<left_sum1>, x<right_sum1>
    umulh x<row_high1>, x<left_sum1>, x<right_sum1>
    adcs x<product2>, x<product2>, x<row_low>
    mul x<row_low>, x<left_sum1>, x<right_sum2>
    umulh x<row_high2>, x<left_sum1>, x<right_sum2>
    adcs x<product3>, x<product3>, x<row_low>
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
    adc x<product4>, xzr, xzr
    adds x<product2>, x<product2>, x<row_high0>
    adcs x<product3>, x<product3>, x<row_high1>
    adc x<product4>, x<product4>, x<row_high2>

    // Product row 2, shifted by 128 bits.
    mul x<row_low>, x<left_sum2>, x<right_sum0>
    umulh x<row_high0>, x<left_sum2>, x<right_sum0>
    adds x<product2>, x<product2>, x<row_low>
    mul x<row_low>, x<left_sum2>, x<right_sum1>
    umull2 v<acc1>.2d, v<ga4>.4s, v<gs0>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<gs0>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<gs1>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<gs1>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<gs2>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<gs2>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<gs3>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<gs3>.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v<gs4>.4s
    umlal v<acc1>.2d, v<ga0>.2s, v<gs4>.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v9.2d, v<acc1>.2d, #60
    ushr v10.2d, v<acc1>.2d, #4
    umulh x<row_high1>, x<left_sum2>, x<right_sum1>
    adcs x<product3>, x<product3>, x<row_low>
    mul x<row_low>, x<left_sum2>, x<right_sum2>
    umulh x<row_high2>, x<left_sum2>, x<right_sum2>
    adcs x<product4>, x<product4>, x<row_low>
    adc x<product5>, xzr, xzr
    adds x<product3>, x<product3>, x<row_high0>
    adcs x<product4>, x<product4>, x<row_high1>
    adc x<product5>, x<product5>, x<row_high2>

    // The upper inputs are smaller than 2^150, so their product fits in five words.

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
    // Product row 0, shifted by 0 bits.
    mul x<product6>, x<left_sum3>, x<right_sum3>
    umulh x<row_high0>, x<left_sum3>, x<right_sum3>
    mul x<product7>, x<left_sum3>, x<right_sum4>
    umulh x<row_high1>, x<left_sum3>, x<right_sum4>
    mul x<product8>, x<left_sum3>, x<right_sum5>
    umulh x<row_high2>, x<left_sum3>, x<right_sum5>
    adds x<product7>, x<product7>, x<row_high0>
    adcs x<product8>, x<product8>, x<row_high1>
    adc x<product9>, x<row_high2>, xzr

    // Product row 1, shifted by 64 bits.
    umull2 v<acc1>.2d, v<ga5>.4s, v<gs0>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<gs0>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<gs1>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<gs1>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<gs2>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<gs2>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<gs3>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<gs3>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<gs4>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<gs4>.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v<gs5>.4s
    umlal v<acc1>.2d, v<ga0>.2s, v<gs5>.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v10.2d, v<acc1>.2d, #52
    ushr v11.2d, v<acc1>.2d, #12
    mul x<row_low>, x<left_sum4>, x<right_sum3>
    umulh x<row_high0>, x<left_sum4>, x<right_sum3>
    adds x<product7>, x<product7>, x<row_low>
    mul x<row_low>, x<left_sum4>, x<right_sum4>
    umulh x<row_high1>, x<left_sum4>, x<right_sum4>
    adcs x<product8>, x<product8>, x<row_low>
    mul x<row_low>, x<left_sum4>, x<right_sum5>
    umulh x<row_high2>, x<left_sum4>, x<right_sum5>
    adcs x<product9>, x<product9>, x<row_low>
    adc x<product10>, xzr, xzr
    adds x<product8>, x<product8>, x<row_high0>
    adcs x<product9>, x<product9>, x<row_high1>
    adc x<product10>, x<product10>, x<row_high2>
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

    // Product row 2, shifted by 128 bits.
    mul x<row_low>, x<left_sum5>, x<right_sum3>
    umulh x<row_high0>, x<left_sum5>, x<right_sum3>
    adds x<product8>, x<product8>, x<row_low>
    mul x<row_low>, x<left_sum5>, x<right_sum4>
    umulh x<row_high1>, x<left_sum5>, x<right_sum4>
    adcs x<product9>, x<product9>, x<row_low>
    mul x<row_low>, x<left_sum5>, x<right_sum5>
    adcs x<product10>, x<product10>, x<row_low>
    adds x<product9>, x<product9>, x<row_high0>
    adc x<product10>, x<product10>, x<row_high1>
    umull2 v<acc1>.2d, v<ga5>.4s, v<gs1>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<gs1>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<gs2>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<gs2>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<gs3>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<gs3>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<gs4>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<gs4>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<gs5>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<gs5>.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v11.2d, v<acc1>.2d, #44
    ushr v<paired_word6>.2d, v<acc1>.2d, #20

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
    adc x<middle3>, x<row_high2>, xzr

    // Product row 1, shifted by 64 bits.
    mul x<row_low>, x<da1>, x<db0>
    umulh x<row_high0>, x<da1>, x<db0>
    adds x<middle1>, x<middle1>, x<row_low>
    mul x<row_low>, x<da1>, x<db1>
    umulh x<row_high1>, x<da1>, x<db1>
    adcs x<middle2>, x<middle2>, x<row_low>
    mul x<row_low>, x<da1>, x<db2>
    umull2 v<acc1>.2d, v<ga5>.4s, v<gs2>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<gs2>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<gs3>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<gs3>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<gs4>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<gs4>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<gs5>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<gs5>.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v<paired_word6>.2d, v<acc1>.2d, #36
    umulh x<row_high2>, x<da1>, x<db2>
    adcs x<middle3>, x<middle3>, x<row_low>
    adc x<middle4>, xzr, xzr
    adds x<middle2>, x<middle2>, x<row_high0>
    adcs x<middle3>, x<middle3>, x<row_high1>
    adc x<middle4>, x<middle4>, x<row_high2>

    // Product row 2, shifted by 128 bits.
    mul x<row_low>, x<da2>, x<db0>
    umull2 v<acc0>.2d, v<ga5>.4s, v<gb2>.4s
    umlal v<acc0>.2d, v<ga5>.2s, v<gb3>.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v<gb3>.4s
    umlal v<acc0>.2d, v<ga4>.2s, v<gb4>.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v<gb4>.4s
    umlal v<acc0>.2d, v<ga3>.2s, v<gb5>.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v<gb5>.4s
    usra v<acc0>.2d, v<acc1>.2d, #28
    orr v<paired_word7>.16b, v<acc0>.16b, v<acc0>.16b
    umulh x<row_high0>, x<da2>, x<db0>
    adds x<middle2>, x<middle2>, x<row_low>
    mul x<row_low>, x<da2>, x<db1>
    umulh x<row_high1>, x<da2>, x<db1>
    adcs x<middle3>, x<middle3>, x<row_low>
    mul x<row_low>, x<da2>, x<db2>
    umulh x<row_high2>, x<da2>, x<db2>
    adcs x<middle4>, x<middle4>, x<row_low>
    umull2 v<acc1>.2d, v<ga5>.4s, v<gs3>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<gs3>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<gs4>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<gs4>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<gs5>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<gs5>.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v<paired_word7>.2d, v<acc1>.2d, #28
    adc x<middle5>, xzr, xzr
    adds x<middle3>, x<middle3>, x<row_high0>
    adcs x<middle4>, x<middle4>, x<row_high1>
    adc x<middle5>, x<middle5>, x<row_high2>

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
    adcs x<middle0>, x<middle0>, x<product0>
    umull2 v<acc1>.2d, v<ga5>.4s, v<gs4>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<gs4>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<gs5>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<gs5>.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v<paired_word8>.2d, v<acc1>.2d, #20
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
    umull2 v<acc1>.2d, v<ga5>.4s, v<gs5>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<gs5>.2s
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
    umov x<pair_z>, v6.d[0]
    subs x<cross0>, x<pair_z>, x<product0>
    umov x<pair_z>, v7.d[0]
    sbcs x<cross1>, x<pair_z>, x<product1>
    umov x<pair_z>, v8.d[0]
    sbcs x<cross2>, x<pair_z>, x<product2>
    umov x<pair_z>, v9.d[0]
    sbcs x<cross3>, x<pair_z>, x<product3>
    umov x<pair_z>, v10.d[0]
    sbcs x<cross4>, x<pair_z>, x<product4>
    umov x<pair_z>, v11.d[0]
    sbcs x<cross5>, x<pair_z>, x<product5>
    umov x<pair_z>, v<paired_word6>.d[0]
    sbcs x<cross6>, x<pair_z>, x<product6>
    umov x<pair_z>, v<paired_word7>.d[0]
    sbcs x<cross7>, x<pair_z>, x<product7>
    umov x<pair_z>, v<paired_word8>.d[0]
    sbcs x<cross8>, x<pair_z>, x<product8>
    umov x<pair_z>, v<paired_word9>.d[0]
    sbcs x<cross9>, x<pair_z>, x<product9>
    umov x<pair_z>, v<paired_word10>.d[0]
    sbc x<cross10>, x<pair_z>, x<product10>
    umov x<pair_diag>, v6.d[1]
    subs x<cross0>, x<cross0>, x<pair_diag>
    umov x<pair_diag>, v7.d[1]
    sbcs x<cross1>, x<cross1>, x<pair_diag>
    umov x<pair_diag>, v8.d[1]
    sbcs x<cross2>, x<cross2>, x<pair_diag>
    umov x<pair_diag>, v9.d[1]
    sbcs x<cross3>, x<cross3>, x<pair_diag>
    umov x<pair_diag>, v10.d[1]
    sbcs x<cross4>, x<cross4>, x<pair_diag>
    umov x<pair_diag>, v11.d[1]
    sbcs x<cross5>, x<cross5>, x<pair_diag>
    umov x<pair_diag>, v<paired_word6>.d[1]
    sbcs x<cross6>, x<cross6>, x<pair_diag>
    umov x<pair_diag>, v<paired_word7>.d[1]
    sbcs x<cross7>, x<cross7>, x<pair_diag>
    umov x<pair_diag>, v<paired_word8>.d[1]
    sbcs x<cross8>, x<cross8>, x<pair_diag>
    umov x<pair_diag>, v<paired_word9>.d[1]
    sbcs x<cross9>, x<cross9>, x<pair_diag>
    umov x<pair_diag>, v<paired_word10>.d[1]
    sbc x<cross10>, x<cross10>, x<pair_diag>
    and x<mid_top>, x<cross5>, #0xfff
    lsl x<piece>, x<cross0>, #12
    adds x<product5>, x<product5>, x<piece>
    extr x<piece>, x<cross1>, x<cross0>, #52
    adcs x<product6>, x<product6>, x<piece>
    extr x<piece>, x<cross2>, x<cross1>, #52
    adcs x<product7>, x<product7>, x<piece>
    extr x<piece>, x<cross3>, x<cross2>, #52
    adcs x<product8>, x<product8>, x<piece>
    extr x<piece>, x<cross4>, x<cross3>, #52
    adcs x<product9>, x<product9>, x<piece>
    extr x<piece>, x<mid_top>, x<cross4>, #52
    adc x<product10>, x<product10>, x<piece>
    umov x<part_h0>, v6.d[1]
    extr x<piece>, x<cross6>, x<cross5>, #12
    adds x<part_h0>, x<part_h0>, x<piece>
    umov x<part_h1>, v7.d[1]
    extr x<piece>, x<cross7>, x<cross6>, #12
    adcs x<part_h1>, x<part_h1>, x<piece>
    umov x<part_h2>, v8.d[1]
    extr x<piece>, x<cross8>, x<cross7>, #12
    adcs x<part_h2>, x<part_h2>, x<piece>
    umov x<part_h3>, v9.d[1]
    extr x<piece>, x<cross9>, x<cross8>, #12
    adcs x<part_h3>, x<part_h3>, x<piece>
    umov x<part_h4>, v10.d[1]
    extr x<piece>, x<cross10>, x<cross9>, #12
    adcs x<part_h4>, x<part_h4>, x<piece>
    umov x<part_h5>, v11.d[1]
    lsr x<piece>, x<cross10>, #12
    adcs x<part_h5>, x<part_h5>, x<piece>
    umov x<part_h6>, v<paired_word6>.d[1]
    adcs x<part_h6>, x<part_h6>, xzr
    umov x<part_h7>, v<paired_word7>.d[1]
    adcs x<part_h7>, x<part_h7>, xzr
    umov x<part_h8>, v<paired_word8>.d[1]
    adcs x<part_h8>, x<part_h8>, xzr
    umov x<part_h9>, v<paired_word9>.d[1]
    adcs x<part_h9>, x<part_h9>, xzr
    umov x<part_h10>, v<paired_word10>.d[1]
    adc x<part_h10>, x<part_h10>, xzr
    adds x<fold0>, x<product0>, x<part_h0>
    adcs x<fold1>, x<product1>, x<part_h1>
    adcs x<fold2>, x<product2>, x<part_h2>
    adcs x<fold3>, x<product3>, x<part_h3>
    adcs x<fold4>, x<product4>, x<part_h4>
    adcs x<fold5>, x<product5>, x<part_h5>
    adcs x<fold6>, x<product6>, x<part_h6>
    adcs x<fold7>, x<product7>, x<part_h7>
    adcs x<fold8>, x<product8>, x<part_h8>
    adcs x<fold9>, x<product9>, x<part_h9>
    adc x<fold10>, x<product10>, x<part_h10>
    lsl x<piece>, x<product0>, #4
    adds x<fold0>, x<fold0>, x<piece>
    extr x<piece>, x<product1>, x<product0>, #60
    adcs x<fold1>, x<fold1>, x<piece>
    extr x<piece>, x<product2>, x<product1>, #60
    adcs x<fold2>, x<fold2>, x<piece>
    extr x<piece>, x<product3>, x<product2>, #60
    adcs x<fold3>, x<fold3>, x<piece>
    extr x<piece>, x<product4>, x<product3>, #60
    adcs x<fold4>, x<fold4>, x<piece>
    extr x<piece>, x<product5>, x<product4>, #60
    adcs x<fold5>, x<fold5>, x<piece>
    extr x<piece>, x<product6>, x<product5>, #60
    adcs x<fold6>, x<fold6>, x<piece>
    extr x<piece>, x<product7>, x<product6>, #60
    adcs x<fold7>, x<fold7>, x<piece>
    extr x<piece>, x<product8>, x<product7>, #60
    adcs x<fold8>, x<fold8>, x<piece>
    extr x<piece>, x<product9>, x<product8>, #60
    adcs x<fold9>, x<fold9>, x<piece>
    extr x<piece>, x<product10>, x<product9>, #60
    adc x<fold10>, x<fold10>, x<piece>
    fmov d0, x<fold0>
    ins v0.d[1], x<fold1>
    fmov d1, x<fold2>
    ins v1.d[1], x<fold3>
    fmov d2, x<fold4>
    ins v2.d[1], x<fold5>
    fmov d3, x<fold6>
    ins v3.d[1], x<fold7>
    fmov d4, x<fold8>
    ins v4.d[1], x<fold9>
    dup v5.2d, x<fold10>
slothy_zone0_end:

slothy_zone1_begin:
    ldp x<block_a0>, x<block_a1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x1, #88] // @slothy:reads=[field_buffers]
    subs x<left_sum0>, x<block_a0>, x<block_b0>
    sbcs x<left_sum1>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x1, #104] // @slothy:reads=[field_buffers]
    sbcs x<left_sum2>, x<block_a0>, x<block_b0>
    sbcs x<left_sum3>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x1, #120] // @slothy:reads=[field_buffers]
    sbcs x<left_sum4>, x<block_a0>, x<block_b0>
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
    subs x<left_sum0>, x<left_sum0>, #2
    sbcs x<left_sum1>, x<left_sum1>, xzr
    sbcs x<left_sum2>, x<left_sum2>, xzr
    sbcs x<left_sum3>, x<left_sum3>, xzr
    sbcs x<left_sum4>, x<left_sum4>, xzr
    sbcs x<native5>, x<native5>, xzr
    sbcs x<native6>, x<native6>, xzr
    sbcs x<native7>, x<native7>, xzr
    sbcs x<native8>, x<native8>, xzr
    sbcs x<native9>, x<native9>, xzr
    sbc x<native10>, x<native10>, xzr
    mov x<k>, #0x22000000
    add x<native10>, x<native10>, x<k>
    ubfx x<digit_l>, x<left_sum0>, #0, #28
    ubfx x<digit_h>, x<native5>, #12, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d<ga0>, x<pair>
    ubfx x<digit_l>, x<left_sum0>, #28, #28
    extr x<digit_h>, x<native6>, x<native5>, #40
    and x<digit_h>, x<digit_h>, #0xfffffff
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<ga0>.d[1], x<pair>
    extr x<digit_l>, x<left_sum1>, x<left_sum0>, #56
    and x<digit_l>, x<digit_l>, #0xfffffff
    ubfx x<digit_h>, x<native6>, #4, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d<ga1>, x<pair>
    ubfx x<digit_l>, x<left_sum1>, #20, #28
    ubfx x<digit_h>, x<native6>, #32, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<ga1>.d[1], x<pair>
    extr x<digit_l>, x<left_sum2>, x<left_sum1>, #48
    and x<digit_l>, x<digit_l>, #0xfffffff
    extr x<digit_h>, x<native7>, x<native6>, #60
    and x<digit_h>, x<digit_h>, #0xfffffff
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d<ga2>, x<pair>
    ubfx x<digit_l>, x<left_sum2>, #12, #28
    ubfx x<digit_h>, x<native7>, #24, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<ga2>.d[1], x<pair>
    extr x<digit_l>, x<left_sum3>, x<left_sum2>, #40
    and x<digit_l>, x<digit_l>, #0xfffffff
    extr x<digit_h>, x<native8>, x<native7>, #52
    and x<digit_h>, x<digit_h>, #0xfffffff
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d<ga3>, x<pair>
    ubfx x<digit_l>, x<left_sum3>, #4, #28
    ubfx x<digit_h>, x<native8>, #16, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<ga3>.d[1], x<pair>
    ubfx x<digit_l>, x<left_sum3>, #32, #28
    extr x<digit_h>, x<native9>, x<native8>, #44
    and x<digit_h>, x<digit_h>, #0xfffffff
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d<ga4>, x<pair>
    extr x<digit_l>, x<left_sum4>, x<left_sum3>, #60
    and x<digit_l>, x<digit_l>, #0xfffffff
    ubfx x<digit_h>, x<native9>, #8, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<ga4>.d[1], x<pair>
    ubfx x<digit_l>, x<left_sum4>, #24, #28
    ubfx x<digit_h>, x<native9>, #36, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d<ga5>, x<pair>
    extr x<digit_l>, x<native5>, x<left_sum4>, #52
    and x<digit_l>, x<digit_l>, #0xffffff
    ubfx x<digit_h>, x<native10>, #0, #31
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<ga5>.d[1], x<pair>
    and x<left_sum5>, x<native5>, #0xfff
    ushr v<other_digit>.2d, v<ga0>.2d, #32
    add v<ga0>.4s, v<ga0>.4s, v<other_digit>.4s
    ushr v<other_digit>.2d, v<ga1>.2d, #32
    add v<ga1>.4s, v<ga1>.4s, v<other_digit>.4s
    ushr v<other_digit>.2d, v<ga2>.2d, #32
    add v<ga2>.4s, v<ga2>.4s, v<other_digit>.4s
    ushr v<other_digit>.2d, v<ga3>.2d, #32
    add v<ga3>.4s, v<ga3>.4s, v<other_digit>.4s
    ushr v<other_digit>.2d, v<ga4>.2d, #32
    add v<ga4>.4s, v<ga4>.4s, v<other_digit>.4s
    ushr v<other_digit>.2d, v<ga5>.2d, #32
    add v<ga5>.4s, v<ga5>.4s, v<other_digit>.4s
    ldp x<right_sum0>, x<right_sum1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<right_sum2>, x<right_sum3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<right_sum4>, x<native5>, [x2, #32] // @slothy:reads=[field_buffers]
    ldp x<native6>, x<native7>, [x2, #48] // @slothy:reads=[field_buffers]
    ldp x<native8>, x<native9>, [x2, #64] // @slothy:reads=[field_buffers]
    ldr x<native10>, [x2, #80] // @slothy:reads=[field_buffers]
    ubfx x<digit_l>, x<right_sum0>, #0, #28
    ubfx x<digit_h>, x<native5>, #12, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d<gb0>, x<pair>
    ubfx x<digit_l>, x<right_sum0>, #28, #28
    extr x<digit_h>, x<native6>, x<native5>, #40
    and x<digit_h>, x<digit_h>, #0xfffffff
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<gb0>.d[1], x<pair>
    extr x<digit_l>, x<right_sum1>, x<right_sum0>, #56
    and x<digit_l>, x<digit_l>, #0xfffffff
    ubfx x<digit_h>, x<native6>, #4, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d<gb1>, x<pair>
    ubfx x<digit_l>, x<right_sum1>, #20, #28
    ubfx x<digit_h>, x<native6>, #32, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<gb1>.d[1], x<pair>
    extr x<digit_l>, x<right_sum2>, x<right_sum1>, #48
    and x<digit_l>, x<digit_l>, #0xfffffff
    extr x<digit_h>, x<native7>, x<native6>, #60
    and x<digit_h>, x<digit_h>, #0xfffffff
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d<gb2>, x<pair>
    ubfx x<digit_l>, x<right_sum2>, #12, #28
    ubfx x<digit_h>, x<native7>, #24, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<gb2>.d[1], x<pair>
    extr x<digit_l>, x<right_sum3>, x<right_sum2>, #40
    and x<digit_l>, x<digit_l>, #0xfffffff
    extr x<digit_h>, x<native8>, x<native7>, #52
    and x<digit_h>, x<digit_h>, #0xfffffff
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d<gb3>, x<pair>
    ubfx x<digit_l>, x<right_sum3>, #4, #28
    ubfx x<digit_h>, x<native8>, #16, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<gb3>.d[1], x<pair>
    ubfx x<digit_l>, x<right_sum3>, #32, #28
    extr x<digit_h>, x<native9>, x<native8>, #44
    and x<digit_h>, x<digit_h>, #0xfffffff
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d<gb4>, x<pair>
    extr x<digit_l>, x<right_sum4>, x<right_sum3>, #60
    and x<digit_l>, x<digit_l>, #0xfffffff
    ubfx x<digit_h>, x<native9>, #8, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<gb4>.d[1], x<pair>
    ubfx x<digit_l>, x<right_sum4>, #24, #28
    ubfx x<digit_h>, x<native9>, #36, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d<gb5>, x<pair>
    extr x<digit_l>, x<native5>, x<right_sum4>, #52
    and x<digit_l>, x<digit_l>, #0xffffff
    ubfx x<digit_h>, x<native10>, #0, #31
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<gb5>.d[1], x<pair>
    and x<right_sum5>, x<native5>, #0xfff
    ushr v<other_digit>.2d, v<gb0>.2d, #32
    add v<gb0>.4s, v<gb0>.4s, v<other_digit>.4s
    ushr v<other_digit>.2d, v<gb1>.2d, #32
    add v<gb1>.4s, v<gb1>.4s, v<other_digit>.4s
    ushr v<other_digit>.2d, v<gb2>.2d, #32
    add v<gb2>.4s, v<gb2>.4s, v<other_digit>.4s
    ushr v<other_digit>.2d, v<gb3>.2d, #32
    add v<gb3>.4s, v<gb3>.4s, v<other_digit>.4s
    ushr v<other_digit>.2d, v<gb4>.2d, #32
    add v<gb4>.4s, v<gb4>.4s, v<other_digit>.4s
    ushr v<other_digit>.2d, v<gb5>.2d, #32
    add v<gb5>.4s, v<gb5>.4s, v<other_digit>.4s
    ext v<gs0>.16b, v<gb0>.16b, v<gb0>.16b, #8
    ext v<gs1>.16b, v<gb1>.16b, v<gb1>.16b, #8
    ext v<gs2>.16b, v<gb2>.16b, v<gb2>.16b, #8
    ext v<gs3>.16b, v<gb3>.16b, v<gb3>.16b, #8
    ext v<gs4>.16b, v<gb4>.16b, v<gb4>.16b, #8
    ext v<gs5>.16b, v<gb5>.16b, v<gb5>.16b, #8
    umull v<acc0>.2d, v<ga0>.2s, v<gb0>.2s
    orr v6.16b, v<acc0>.16b, v<acc0>.16b
    // Subtractive split at bit 192. Keep the absolute differences in registers.
    umull2 v<acc1>.2d, v<ga0>.4s, v<gs0>.4s
    umlal v<acc1>.2d, v<ga0>.2s, v<gs0>.2s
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
    umull2 v<acc1>.2d, v<ga1>.4s, v<gs0>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<gs0>.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v<gs1>.4s
    umlal v<acc1>.2d, v<ga0>.2s, v<gs1>.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v7.2d, v<acc1>.2d, #20
    adcs x<da1>, x<da1>, xzr
    adc x<da2>, x<da2>, xzr
    subs x<db0>, x<right_sum3>, x<right_sum0>
    sbcs x<db1>, x<right_sum4>, x<right_sum1>
    sbcs x<db2>, x<right_sum5>, x<right_sum2>
    csetm x<db_mask>, cc
    umull v<acc0>.2d, v<ga2>.2s, v<gb0>.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v<gb0>.4s
    umlal v<acc0>.2d, v<ga1>.2s, v<gb1>.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v<gb1>.4s
    umlal v<acc0>.2d, v<ga0>.2s, v<gb2>.2s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v7.2d, v<acc0>.2d, #48
    ushr v8.2d, v<acc0>.2d, #16
    eor x<db0>, x<db0>, x<db_mask>
    eor x<db1>, x<db1>, x<db_mask>
    eor x<db2>, x<db2>, x<db_mask>
    and x<db_bit>, x<db_mask>, #1
    adds x<db0>, x<db0>, x<db_bit>
    adcs x<db1>, x<db1>, xzr
    adc x<db2>, x<db2>, xzr
    umull2 v<acc1>.2d, v<ga2>.4s, v<gs0>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<gs0>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<gs1>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<gs1>.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v<gs2>.4s
    umlal v<acc1>.2d, v<ga0>.2s, v<gs2>.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v8.2d, v<acc1>.2d, #12
    eon x<negative>, x<da_mask>, x<db_mask>

    // Low diagonal.

    // Product row 0, shifted by 0 bits.
    mul x<product0>, x<left_sum0>, x<right_sum0>
    umulh x<row_high0>, x<left_sum0>, x<right_sum0>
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
    mul x<product1>, x<left_sum0>, x<right_sum1>
    umulh x<row_high1>, x<left_sum0>, x<right_sum1>
    mul x<product2>, x<left_sum0>, x<right_sum2>
    umulh x<row_high2>, x<left_sum0>, x<right_sum2>
    adds x<product1>, x<product1>, x<row_high0>
    adcs x<product2>, x<product2>, x<row_high1>
    adc x<product3>, x<row_high2>, xzr

    // Product row 1, shifted by 64 bits.
    umull2 v<acc1>.2d, v<ga3>.4s, v<gs0>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<gs0>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<gs1>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<gs1>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<gs2>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<gs2>.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v<gs3>.4s
    umlal v<acc1>.2d, v<ga0>.2s, v<gs3>.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v9.2d, v<acc1>.2d, #4
    mul x<row_low>, x<left_sum1>, x<right_sum0>
    umulh x<row_high0>, x<left_sum1>, x<right_sum0>
    adds x<product1>, x<product1>, x<row_low>
    mul x<row_low>, x<left_sum1>, x<right_sum1>
    umulh x<row_high1>, x<left_sum1>, x<right_sum1>
    adcs x<product2>, x<product2>, x<row_low>
    mul x<row_low>, x<left_sum1>, x<right_sum2>
    umulh x<row_high2>, x<left_sum1>, x<right_sum2>
    adcs x<product3>, x<product3>, x<row_low>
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
    adc x<product4>, xzr, xzr
    adds x<product2>, x<product2>, x<row_high0>
    adcs x<product3>, x<product3>, x<row_high1>
    adc x<product4>, x<product4>, x<row_high2>

    // Product row 2, shifted by 128 bits.
    mul x<row_low>, x<left_sum2>, x<right_sum0>
    umulh x<row_high0>, x<left_sum2>, x<right_sum0>
    adds x<product2>, x<product2>, x<row_low>
    mul x<row_low>, x<left_sum2>, x<right_sum1>
    umull2 v<acc1>.2d, v<ga4>.4s, v<gs0>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<gs0>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<gs1>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<gs1>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<gs2>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<gs2>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<gs3>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<gs3>.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v<gs4>.4s
    umlal v<acc1>.2d, v<ga0>.2s, v<gs4>.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v9.2d, v<acc1>.2d, #60
    ushr v10.2d, v<acc1>.2d, #4
    umulh x<row_high1>, x<left_sum2>, x<right_sum1>
    adcs x<product3>, x<product3>, x<row_low>
    mul x<row_low>, x<left_sum2>, x<right_sum2>
    umulh x<row_high2>, x<left_sum2>, x<right_sum2>
    adcs x<product4>, x<product4>, x<row_low>
    adc x<product5>, xzr, xzr
    adds x<product3>, x<product3>, x<row_high0>
    adcs x<product4>, x<product4>, x<row_high1>
    adc x<product5>, x<product5>, x<row_high2>

    // The upper inputs are smaller than 2^150, so their product fits in five words.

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
    // Product row 0, shifted by 0 bits.
    mul x<product6>, x<left_sum3>, x<right_sum3>
    umulh x<row_high0>, x<left_sum3>, x<right_sum3>
    mul x<product7>, x<left_sum3>, x<right_sum4>
    umulh x<row_high1>, x<left_sum3>, x<right_sum4>
    mul x<product8>, x<left_sum3>, x<right_sum5>
    umulh x<row_high2>, x<left_sum3>, x<right_sum5>
    adds x<product7>, x<product7>, x<row_high0>
    adcs x<product8>, x<product8>, x<row_high1>
    adc x<product9>, x<row_high2>, xzr

    // Product row 1, shifted by 64 bits.
    umull2 v<acc1>.2d, v<ga5>.4s, v<gs0>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<gs0>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<gs1>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<gs1>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<gs2>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<gs2>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<gs3>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<gs3>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<gs4>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<gs4>.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v<gs5>.4s
    umlal v<acc1>.2d, v<ga0>.2s, v<gs5>.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v10.2d, v<acc1>.2d, #52
    ushr v11.2d, v<acc1>.2d, #12
    mul x<row_low>, x<left_sum4>, x<right_sum3>
    umulh x<row_high0>, x<left_sum4>, x<right_sum3>
    adds x<product7>, x<product7>, x<row_low>
    mul x<row_low>, x<left_sum4>, x<right_sum4>
    umulh x<row_high1>, x<left_sum4>, x<right_sum4>
    adcs x<product8>, x<product8>, x<row_low>
    mul x<row_low>, x<left_sum4>, x<right_sum5>
    umulh x<row_high2>, x<left_sum4>, x<right_sum5>
    adcs x<product9>, x<product9>, x<row_low>
    adc x<product10>, xzr, xzr
    adds x<product8>, x<product8>, x<row_high0>
    adcs x<product9>, x<product9>, x<row_high1>
    adc x<product10>, x<product10>, x<row_high2>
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

    // Product row 2, shifted by 128 bits.
    mul x<row_low>, x<left_sum5>, x<right_sum3>
    umulh x<row_high0>, x<left_sum5>, x<right_sum3>
    adds x<product8>, x<product8>, x<row_low>
    mul x<row_low>, x<left_sum5>, x<right_sum4>
    umulh x<row_high1>, x<left_sum5>, x<right_sum4>
    adcs x<product9>, x<product9>, x<row_low>
    mul x<row_low>, x<left_sum5>, x<right_sum5>
    adcs x<product10>, x<product10>, x<row_low>
    adds x<product9>, x<product9>, x<row_high0>
    adc x<product10>, x<product10>, x<row_high1>
    umull2 v<acc1>.2d, v<ga5>.4s, v<gs1>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<gs1>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<gs2>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<gs2>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<gs3>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<gs3>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<gs4>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<gs4>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<gs5>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<gs5>.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v11.2d, v<acc1>.2d, #44
    ushr v<paired_word6>.2d, v<acc1>.2d, #20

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
    adc x<middle3>, x<row_high2>, xzr

    // Product row 1, shifted by 64 bits.
    mul x<row_low>, x<da1>, x<db0>
    umulh x<row_high0>, x<da1>, x<db0>
    adds x<middle1>, x<middle1>, x<row_low>
    mul x<row_low>, x<da1>, x<db1>
    umulh x<row_high1>, x<da1>, x<db1>
    adcs x<middle2>, x<middle2>, x<row_low>
    mul x<row_low>, x<da1>, x<db2>
    umull2 v<acc1>.2d, v<ga5>.4s, v<gs2>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<gs2>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<gs3>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<gs3>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<gs4>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<gs4>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<gs5>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<gs5>.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v<paired_word6>.2d, v<acc1>.2d, #36
    umulh x<row_high2>, x<da1>, x<db2>
    adcs x<middle3>, x<middle3>, x<row_low>
    adc x<middle4>, xzr, xzr
    adds x<middle2>, x<middle2>, x<row_high0>
    adcs x<middle3>, x<middle3>, x<row_high1>
    adc x<middle4>, x<middle4>, x<row_high2>

    // Product row 2, shifted by 128 bits.
    mul x<row_low>, x<da2>, x<db0>
    umull2 v<acc0>.2d, v<ga5>.4s, v<gb2>.4s
    umlal v<acc0>.2d, v<ga5>.2s, v<gb3>.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v<gb3>.4s
    umlal v<acc0>.2d, v<ga4>.2s, v<gb4>.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v<gb4>.4s
    umlal v<acc0>.2d, v<ga3>.2s, v<gb5>.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v<gb5>.4s
    usra v<acc0>.2d, v<acc1>.2d, #28
    orr v<paired_word7>.16b, v<acc0>.16b, v<acc0>.16b
    umulh x<row_high0>, x<da2>, x<db0>
    adds x<middle2>, x<middle2>, x<row_low>
    mul x<row_low>, x<da2>, x<db1>
    umulh x<row_high1>, x<da2>, x<db1>
    adcs x<middle3>, x<middle3>, x<row_low>
    mul x<row_low>, x<da2>, x<db2>
    umulh x<row_high2>, x<da2>, x<db2>
    adcs x<middle4>, x<middle4>, x<row_low>
    umull2 v<acc1>.2d, v<ga5>.4s, v<gs3>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<gs3>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<gs4>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<gs4>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<gs5>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<gs5>.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v<paired_word7>.2d, v<acc1>.2d, #28
    adc x<middle5>, xzr, xzr
    adds x<middle3>, x<middle3>, x<row_high0>
    adcs x<middle4>, x<middle4>, x<row_high1>
    adc x<middle5>, x<middle5>, x<row_high2>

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
    adcs x<middle0>, x<middle0>, x<product0>
    umull2 v<acc1>.2d, v<ga5>.4s, v<gs4>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<gs4>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<gs5>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<gs5>.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v<paired_word8>.2d, v<acc1>.2d, #20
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
    umull2 v<acc1>.2d, v<ga5>.4s, v<gs5>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<gs5>.2s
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
    umov x<pair_z>, v6.d[0]
    subs x<cross0>, x<pair_z>, x<product0>
    umov x<pair_z>, v7.d[0]
    sbcs x<cross1>, x<pair_z>, x<product1>
    umov x<pair_z>, v8.d[0]
    sbcs x<cross2>, x<pair_z>, x<product2>
    umov x<pair_z>, v9.d[0]
    sbcs x<cross3>, x<pair_z>, x<product3>
    umov x<pair_z>, v10.d[0]
    sbcs x<cross4>, x<pair_z>, x<product4>
    umov x<pair_z>, v11.d[0]
    sbcs x<cross5>, x<pair_z>, x<product5>
    umov x<pair_z>, v<paired_word6>.d[0]
    sbcs x<cross6>, x<pair_z>, x<product6>
    umov x<pair_z>, v<paired_word7>.d[0]
    sbcs x<cross7>, x<pair_z>, x<product7>
    umov x<pair_z>, v<paired_word8>.d[0]
    sbcs x<cross8>, x<pair_z>, x<product8>
    umov x<pair_z>, v<paired_word9>.d[0]
    sbcs x<cross9>, x<pair_z>, x<product9>
    umov x<pair_z>, v<paired_word10>.d[0]
    sbc x<cross10>, x<pair_z>, x<product10>
    umov x<pair_diag>, v6.d[1]
    subs x<cross0>, x<cross0>, x<pair_diag>
    umov x<pair_diag>, v7.d[1]
    sbcs x<cross1>, x<cross1>, x<pair_diag>
    umov x<pair_diag>, v8.d[1]
    sbcs x<cross2>, x<cross2>, x<pair_diag>
    umov x<pair_diag>, v9.d[1]
    sbcs x<cross3>, x<cross3>, x<pair_diag>
    umov x<pair_diag>, v10.d[1]
    sbcs x<cross4>, x<cross4>, x<pair_diag>
    umov x<pair_diag>, v11.d[1]
    sbcs x<cross5>, x<cross5>, x<pair_diag>
    umov x<pair_diag>, v<paired_word6>.d[1]
    sbcs x<cross6>, x<cross6>, x<pair_diag>
    umov x<pair_diag>, v<paired_word7>.d[1]
    sbcs x<cross7>, x<cross7>, x<pair_diag>
    umov x<pair_diag>, v<paired_word8>.d[1]
    sbcs x<cross8>, x<cross8>, x<pair_diag>
    umov x<pair_diag>, v<paired_word9>.d[1]
    sbcs x<cross9>, x<cross9>, x<pair_diag>
    umov x<pair_diag>, v<paired_word10>.d[1]
    sbc x<cross10>, x<cross10>, x<pair_diag>
    and x<mid_top>, x<cross5>, #0xfff
    lsl x<piece>, x<cross0>, #12
    adds x<product5>, x<product5>, x<piece>
    extr x<piece>, x<cross1>, x<cross0>, #52
    adcs x<product6>, x<product6>, x<piece>
    extr x<piece>, x<cross2>, x<cross1>, #52
    adcs x<product7>, x<product7>, x<piece>
    extr x<piece>, x<cross3>, x<cross2>, #52
    adcs x<product8>, x<product8>, x<piece>
    extr x<piece>, x<cross4>, x<cross3>, #52
    adcs x<product9>, x<product9>, x<piece>
    extr x<piece>, x<mid_top>, x<cross4>, #52
    adc x<product10>, x<product10>, x<piece>
    umov x<part_h0>, v6.d[1]
    extr x<piece>, x<cross6>, x<cross5>, #12
    adds x<part_h0>, x<part_h0>, x<piece>
    umov x<part_h1>, v7.d[1]
    extr x<piece>, x<cross7>, x<cross6>, #12
    adcs x<part_h1>, x<part_h1>, x<piece>
    umov x<part_h2>, v8.d[1]
    extr x<piece>, x<cross8>, x<cross7>, #12
    adcs x<part_h2>, x<part_h2>, x<piece>
    umov x<part_h3>, v9.d[1]
    extr x<piece>, x<cross9>, x<cross8>, #12
    adcs x<part_h3>, x<part_h3>, x<piece>
    umov x<part_h4>, v10.d[1]
    extr x<piece>, x<cross10>, x<cross9>, #12
    adcs x<part_h4>, x<part_h4>, x<piece>
    umov x<part_h5>, v11.d[1]
    lsr x<piece>, x<cross10>, #12
    adcs x<part_h5>, x<part_h5>, x<piece>
    umov x<part_h6>, v<paired_word6>.d[1]
    adcs x<part_h6>, x<part_h6>, xzr
    umov x<part_h7>, v<paired_word7>.d[1]
    adcs x<part_h7>, x<part_h7>, xzr
    umov x<part_h8>, v<paired_word8>.d[1]
    adcs x<part_h8>, x<part_h8>, xzr
    umov x<part_h9>, v<paired_word9>.d[1]
    adcs x<part_h9>, x<part_h9>, xzr
    umov x<part_h10>, v<paired_word10>.d[1]
    adc x<part_h10>, x<part_h10>, xzr
    adds x<fold0>, x<product0>, x<part_h0>
    adcs x<fold1>, x<product1>, x<part_h1>
    adcs x<fold2>, x<product2>, x<part_h2>
    adcs x<fold3>, x<product3>, x<part_h3>
    adcs x<fold4>, x<product4>, x<part_h4>
    adcs x<fold5>, x<product5>, x<part_h5>
    adcs x<fold6>, x<product6>, x<part_h6>
    adcs x<fold7>, x<product7>, x<part_h7>
    adcs x<fold8>, x<product8>, x<part_h8>
    adcs x<fold9>, x<product9>, x<part_h9>
    adc x<fold10>, x<product10>, x<part_h10>
    lsl x<piece>, x<product0>, #4
    adds x<fold0>, x<fold0>, x<piece>
    extr x<piece>, x<product1>, x<product0>, #60
    adcs x<fold1>, x<fold1>, x<piece>
    extr x<piece>, x<product2>, x<product1>, #60
    adcs x<fold2>, x<fold2>, x<piece>
    extr x<piece>, x<product3>, x<product2>, #60
    adcs x<fold3>, x<fold3>, x<piece>
    extr x<piece>, x<product4>, x<product3>, #60
    adcs x<fold4>, x<fold4>, x<piece>
    extr x<piece>, x<product5>, x<product4>, #60
    adcs x<fold5>, x<fold5>, x<piece>
    extr x<piece>, x<product6>, x<product5>, #60
    adcs x<fold6>, x<fold6>, x<piece>
    extr x<piece>, x<product7>, x<product6>, #60
    adcs x<fold7>, x<fold7>, x<piece>
    extr x<piece>, x<product8>, x<product7>, #60
    adcs x<fold8>, x<fold8>, x<piece>
    extr x<piece>, x<product9>, x<product8>, #60
    adcs x<fold9>, x<fold9>, x<piece>
    extr x<piece>, x<product10>, x<product9>, #60
    adc x<fold10>, x<fold10>, x<piece>
    umov x<cached0>, v0.d[0]
    adds x<fold0>, x<cached0>, x<fold0>
    umov x<cached0>, v0.d[1]
    adcs x<fold1>, x<cached0>, x<fold1>
    umov x<cached0>, v1.d[0]
    adcs x<fold2>, x<cached0>, x<fold2>
    umov x<cached0>, v1.d[1]
    adcs x<fold3>, x<cached0>, x<fold3>
    umov x<cached0>, v2.d[0]
    adcs x<fold4>, x<cached0>, x<fold4>
    umov x<cached0>, v2.d[1]
    adcs x<fold5>, x<cached0>, x<fold5>
    umov x<cached0>, v3.d[0]
    adcs x<fold6>, x<cached0>, x<fold6>
    umov x<cached0>, v3.d[1]
    adcs x<fold7>, x<cached0>, x<fold7>
    umov x<cached0>, v4.d[0]
    adcs x<fold8>, x<cached0>, x<fold8>
    umov x<cached0>, v4.d[1]
    adcs x<fold9>, x<cached0>, x<fold9>
    umov x<cached0>, v5.d[0]
    adc x<fold10>, x<cached0>, x<fold10>
    and x<r>, x<fold0>, #0xffffffffff
    add x<r>, x<r>, x<r>, lsl #4
    lsl x<injection>, x<r>, #48
    lsr x<top>, x<r>, #16
    extr x<residue0>, x<fold1>, x<fold0>, #40
    adds x<residue0>, x<residue0>, #1
    extr x<residue1>, x<fold2>, x<fold1>, #40
    adcs x<residue1>, x<residue1>, xzr
    extr x<residue2>, x<fold3>, x<fold2>, #40
    adcs x<residue2>, x<residue2>, xzr
    extr x<residue3>, x<fold4>, x<fold3>, #40
    adcs x<residue3>, x<residue3>, xzr
    extr x<residue4>, x<fold5>, x<fold4>, #40
    adcs x<residue4>, x<residue4>, xzr
    extr x<residue5>, x<fold6>, x<fold5>, #40
    adcs x<residue5>, x<residue5>, xzr
    extr x<residue6>, x<fold7>, x<fold6>, #40
    adcs x<residue6>, x<residue6>, xzr
    extr x<residue7>, x<fold8>, x<fold7>, #40
    adcs x<residue7>, x<residue7>, xzr
    extr x<residue8>, x<fold9>, x<fold8>, #40
    adcs x<residue8>, x<residue8>, xzr
    extr x<residue9>, x<fold10>, x<fold9>, #40
    adcs x<residue9>, x<residue9>, x<injection>
    adc x<residue10>, x<top>, xzr
    mov x<k>, #0x11000000

    // If S >= 285212672*2^640, subtract 285212672*2^640. Otherwise restore X = S-1.
    cmp x<residue10>, x<k>
    csel x<top_correction>, x<k>, xzr, cs
    sbcs x<residue0>, x<residue0>, xzr
    sbcs x<residue1>, x<residue1>, xzr
    sbcs x<residue2>, x<residue2>, xzr
    sbcs x<residue3>, x<residue3>, xzr
    sbcs x<residue4>, x<residue4>, xzr
    sbcs x<residue5>, x<residue5>, xzr
    sbcs x<residue6>, x<residue6>, xzr
    sbcs x<residue7>, x<residue7>, xzr
    sbcs x<residue8>, x<residue8>, xzr
    sbcs x<residue9>, x<residue9>, xzr
    sbc x<residue10>, x<residue10>, xzr
    sub x<residue10>, x<residue10>, x<top_correction>
    fmov d6, x<residue0>
    ins v6.d[1], x<residue1>
    fmov d7, x<residue2>
    ins v7.d[1], x<residue3>
    fmov d8, x<residue4>
    ins v8.d[1], x<residue5>
    fmov d9, x<residue6>
    ins v9.d[1], x<residue7>
    fmov d10, x<residue8>
    ins v10.d[1], x<residue9>
    dup v11.2d, x<residue10>
slothy_zone1_end:

slothy_zone2_begin:
    ldp x<block_a0>, x<block_a1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x1, #88] // @slothy:reads=[field_buffers]
    adds x<left_sum0>, x<block_a0>, x<block_b0>
    adcs x<left_sum1>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x1, #104] // @slothy:reads=[field_buffers]
    adcs x<left_sum2>, x<block_a0>, x<block_b0>
    adcs x<left_sum3>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x1, #120] // @slothy:reads=[field_buffers]
    adcs x<left_sum4>, x<block_a0>, x<block_b0>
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
    ubfx x<digit_l>, x<left_sum0>, #0, #28
    ubfx x<digit_h>, x<native5>, #12, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d<ga0>, x<pair>
    ubfx x<digit_l>, x<left_sum0>, #28, #28
    extr x<digit_h>, x<native6>, x<native5>, #40
    and x<digit_h>, x<digit_h>, #0xfffffff
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<ga0>.d[1], x<pair>
    extr x<digit_l>, x<left_sum1>, x<left_sum0>, #56
    and x<digit_l>, x<digit_l>, #0xfffffff
    ubfx x<digit_h>, x<native6>, #4, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d<ga1>, x<pair>
    ubfx x<digit_l>, x<left_sum1>, #20, #28
    ubfx x<digit_h>, x<native6>, #32, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<ga1>.d[1], x<pair>
    extr x<digit_l>, x<left_sum2>, x<left_sum1>, #48
    and x<digit_l>, x<digit_l>, #0xfffffff
    extr x<digit_h>, x<native7>, x<native6>, #60
    and x<digit_h>, x<digit_h>, #0xfffffff
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d<ga2>, x<pair>
    ubfx x<digit_l>, x<left_sum2>, #12, #28
    ubfx x<digit_h>, x<native7>, #24, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<ga2>.d[1], x<pair>
    extr x<digit_l>, x<left_sum3>, x<left_sum2>, #40
    and x<digit_l>, x<digit_l>, #0xfffffff
    extr x<digit_h>, x<native8>, x<native7>, #52
    and x<digit_h>, x<digit_h>, #0xfffffff
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d<ga3>, x<pair>
    ubfx x<digit_l>, x<left_sum3>, #4, #28
    ubfx x<digit_h>, x<native8>, #16, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<ga3>.d[1], x<pair>
    ubfx x<digit_l>, x<left_sum3>, #32, #28
    extr x<digit_h>, x<native9>, x<native8>, #44
    and x<digit_h>, x<digit_h>, #0xfffffff
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d<ga4>, x<pair>
    extr x<digit_l>, x<left_sum4>, x<left_sum3>, #60
    and x<digit_l>, x<digit_l>, #0xfffffff
    ubfx x<digit_h>, x<native9>, #8, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<ga4>.d[1], x<pair>
    ubfx x<digit_l>, x<left_sum4>, #24, #28
    ubfx x<digit_h>, x<native9>, #36, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d<ga5>, x<pair>
    extr x<digit_l>, x<native5>, x<left_sum4>, #52
    and x<digit_l>, x<digit_l>, #0xffffff
    ubfx x<digit_h>, x<native10>, #0, #31
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<ga5>.d[1], x<pair>
    and x<left_sum5>, x<native5>, #0xfff
    ushr v<other_digit>.2d, v<ga0>.2d, #32
    add v<ga0>.4s, v<ga0>.4s, v<other_digit>.4s
    ushr v<other_digit>.2d, v<ga1>.2d, #32
    add v<ga1>.4s, v<ga1>.4s, v<other_digit>.4s
    ushr v<other_digit>.2d, v<ga2>.2d, #32
    add v<ga2>.4s, v<ga2>.4s, v<other_digit>.4s
    ushr v<other_digit>.2d, v<ga3>.2d, #32
    add v<ga3>.4s, v<ga3>.4s, v<other_digit>.4s
    ushr v<other_digit>.2d, v<ga4>.2d, #32
    add v<ga4>.4s, v<ga4>.4s, v<other_digit>.4s
    ushr v<other_digit>.2d, v<ga5>.2d, #32
    add v<ga5>.4s, v<ga5>.4s, v<other_digit>.4s
    ldp x<right_sum0>, x<right_sum1>, [x2, #88] // @slothy:reads=[field_buffers]
    ldp x<right_sum2>, x<right_sum3>, [x2, #104] // @slothy:reads=[field_buffers]
    ldp x<right_sum4>, x<native5>, [x2, #120] // @slothy:reads=[field_buffers]
    ldp x<native6>, x<native7>, [x2, #136] // @slothy:reads=[field_buffers]
    ldp x<native8>, x<native9>, [x2, #152] // @slothy:reads=[field_buffers]
    ldr x<native10>, [x2, #168] // @slothy:reads=[field_buffers]
    ubfx x<digit_l>, x<right_sum0>, #0, #28
    ubfx x<digit_h>, x<native5>, #12, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d<gb0>, x<pair>
    ubfx x<digit_l>, x<right_sum0>, #28, #28
    extr x<digit_h>, x<native6>, x<native5>, #40
    and x<digit_h>, x<digit_h>, #0xfffffff
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<gb0>.d[1], x<pair>
    extr x<digit_l>, x<right_sum1>, x<right_sum0>, #56
    and x<digit_l>, x<digit_l>, #0xfffffff
    ubfx x<digit_h>, x<native6>, #4, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d<gb1>, x<pair>
    ubfx x<digit_l>, x<right_sum1>, #20, #28
    ubfx x<digit_h>, x<native6>, #32, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<gb1>.d[1], x<pair>
    extr x<digit_l>, x<right_sum2>, x<right_sum1>, #48
    and x<digit_l>, x<digit_l>, #0xfffffff
    extr x<digit_h>, x<native7>, x<native6>, #60
    and x<digit_h>, x<digit_h>, #0xfffffff
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d<gb2>, x<pair>
    ubfx x<digit_l>, x<right_sum2>, #12, #28
    ubfx x<digit_h>, x<native7>, #24, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<gb2>.d[1], x<pair>
    extr x<digit_l>, x<right_sum3>, x<right_sum2>, #40
    and x<digit_l>, x<digit_l>, #0xfffffff
    extr x<digit_h>, x<native8>, x<native7>, #52
    and x<digit_h>, x<digit_h>, #0xfffffff
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d<gb3>, x<pair>
    ubfx x<digit_l>, x<right_sum3>, #4, #28
    ubfx x<digit_h>, x<native8>, #16, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<gb3>.d[1], x<pair>
    ubfx x<digit_l>, x<right_sum3>, #32, #28
    extr x<digit_h>, x<native9>, x<native8>, #44
    and x<digit_h>, x<digit_h>, #0xfffffff
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d<gb4>, x<pair>
    extr x<digit_l>, x<right_sum4>, x<right_sum3>, #60
    and x<digit_l>, x<digit_l>, #0xfffffff
    ubfx x<digit_h>, x<native9>, #8, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<gb4>.d[1], x<pair>
    ubfx x<digit_l>, x<right_sum4>, #24, #28
    ubfx x<digit_h>, x<native9>, #36, #28
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    fmov d<gb5>, x<pair>
    extr x<digit_l>, x<native5>, x<right_sum4>, #52
    and x<digit_l>, x<digit_l>, #0xffffff
    ubfx x<digit_h>, x<native10>, #0, #31
    orr x<pair>, x<digit_l>, x<digit_h>, lsl #32
    ins v<gb5>.d[1], x<pair>
    and x<right_sum5>, x<native5>, #0xfff
    ushr v<other_digit>.2d, v<gb0>.2d, #32
    add v<gb0>.4s, v<gb0>.4s, v<other_digit>.4s
    ushr v<other_digit>.2d, v<gb1>.2d, #32
    add v<gb1>.4s, v<gb1>.4s, v<other_digit>.4s
    ushr v<other_digit>.2d, v<gb2>.2d, #32
    add v<gb2>.4s, v<gb2>.4s, v<other_digit>.4s
    ushr v<other_digit>.2d, v<gb3>.2d, #32
    add v<gb3>.4s, v<gb3>.4s, v<other_digit>.4s
    ushr v<other_digit>.2d, v<gb4>.2d, #32
    add v<gb4>.4s, v<gb4>.4s, v<other_digit>.4s
    ushr v<other_digit>.2d, v<gb5>.2d, #32
    add v<gb5>.4s, v<gb5>.4s, v<other_digit>.4s
    str q6, [x0, #0] // @slothy:writes=[field_buffers]
    str q7, [x0, #16] // @slothy:writes=[field_buffers]
    str q8, [x0, #32] // @slothy:writes=[field_buffers]
    str q9, [x0, #48] // @slothy:writes=[field_buffers]
    str q10, [x0, #64] // @slothy:writes=[field_buffers]
    umov x<last_real>, v11.d[0]
    str x<last_real>, [x0, #80] // @slothy:writes=[field_buffers]
    ext v<gs0>.16b, v<gb0>.16b, v<gb0>.16b, #8
    ext v<gs1>.16b, v<gb1>.16b, v<gb1>.16b, #8
    ext v<gs2>.16b, v<gb2>.16b, v<gb2>.16b, #8
    ext v<gs3>.16b, v<gb3>.16b, v<gb3>.16b, #8
    ext v<gs4>.16b, v<gb4>.16b, v<gb4>.16b, #8
    ext v<gs5>.16b, v<gb5>.16b, v<gb5>.16b, #8
    umull v<acc0>.2d, v<ga0>.2s, v<gb0>.2s
    orr v6.16b, v<acc0>.16b, v<acc0>.16b
    // Subtractive split at bit 192. Keep the absolute differences in registers.
    umull2 v<acc1>.2d, v<ga0>.4s, v<gs0>.4s
    umlal v<acc1>.2d, v<ga0>.2s, v<gs0>.2s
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
    umull2 v<acc1>.2d, v<ga1>.4s, v<gs0>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<gs0>.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v<gs1>.4s
    umlal v<acc1>.2d, v<ga0>.2s, v<gs1>.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v7.2d, v<acc1>.2d, #20
    adcs x<da1>, x<da1>, xzr
    adc x<da2>, x<da2>, xzr
    subs x<db0>, x<right_sum3>, x<right_sum0>
    sbcs x<db1>, x<right_sum4>, x<right_sum1>
    sbcs x<db2>, x<right_sum5>, x<right_sum2>
    csetm x<db_mask>, cc
    umull v<acc0>.2d, v<ga2>.2s, v<gb0>.2s
    umlal2 v<acc0>.2d, v<ga1>.4s, v<gb0>.4s
    umlal v<acc0>.2d, v<ga1>.2s, v<gb1>.2s
    umlal2 v<acc0>.2d, v<ga0>.4s, v<gb1>.4s
    umlal v<acc0>.2d, v<ga0>.2s, v<gb2>.2s
    usra v<acc0>.2d, v<acc1>.2d, #28
    sli v7.2d, v<acc0>.2d, #48
    ushr v8.2d, v<acc0>.2d, #16
    eor x<db0>, x<db0>, x<db_mask>
    eor x<db1>, x<db1>, x<db_mask>
    eor x<db2>, x<db2>, x<db_mask>
    and x<db_bit>, x<db_mask>, #1
    adds x<db0>, x<db0>, x<db_bit>
    adcs x<db1>, x<db1>, xzr
    adc x<db2>, x<db2>, xzr
    umull2 v<acc1>.2d, v<ga2>.4s, v<gs0>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<gs0>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<gs1>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<gs1>.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v<gs2>.4s
    umlal v<acc1>.2d, v<ga0>.2s, v<gs2>.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v8.2d, v<acc1>.2d, #12
    eon x<negative>, x<da_mask>, x<db_mask>

    // Low diagonal.

    // Product row 0, shifted by 0 bits.
    mul x<product0>, x<left_sum0>, x<right_sum0>
    umulh x<row_high0>, x<left_sum0>, x<right_sum0>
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
    mul x<product1>, x<left_sum0>, x<right_sum1>
    umulh x<row_high1>, x<left_sum0>, x<right_sum1>
    mul x<product2>, x<left_sum0>, x<right_sum2>
    umulh x<row_high2>, x<left_sum0>, x<right_sum2>
    adds x<product1>, x<product1>, x<row_high0>
    adcs x<product2>, x<product2>, x<row_high1>
    adc x<product3>, x<row_high2>, xzr

    // Product row 1, shifted by 64 bits.
    umull2 v<acc1>.2d, v<ga3>.4s, v<gs0>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<gs0>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<gs1>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<gs1>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<gs2>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<gs2>.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v<gs3>.4s
    umlal v<acc1>.2d, v<ga0>.2s, v<gs3>.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v9.2d, v<acc1>.2d, #4
    mul x<row_low>, x<left_sum1>, x<right_sum0>
    umulh x<row_high0>, x<left_sum1>, x<right_sum0>
    adds x<product1>, x<product1>, x<row_low>
    mul x<row_low>, x<left_sum1>, x<right_sum1>
    umulh x<row_high1>, x<left_sum1>, x<right_sum1>
    adcs x<product2>, x<product2>, x<row_low>
    mul x<row_low>, x<left_sum1>, x<right_sum2>
    umulh x<row_high2>, x<left_sum1>, x<right_sum2>
    adcs x<product3>, x<product3>, x<row_low>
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
    adc x<product4>, xzr, xzr
    adds x<product2>, x<product2>, x<row_high0>
    adcs x<product3>, x<product3>, x<row_high1>
    adc x<product4>, x<product4>, x<row_high2>

    // Product row 2, shifted by 128 bits.
    mul x<row_low>, x<left_sum2>, x<right_sum0>
    umulh x<row_high0>, x<left_sum2>, x<right_sum0>
    adds x<product2>, x<product2>, x<row_low>
    mul x<row_low>, x<left_sum2>, x<right_sum1>
    umull2 v<acc1>.2d, v<ga4>.4s, v<gs0>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<gs0>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<gs1>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<gs1>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<gs2>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<gs2>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<gs3>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<gs3>.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v<gs4>.4s
    umlal v<acc1>.2d, v<ga0>.2s, v<gs4>.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v9.2d, v<acc1>.2d, #60
    ushr v10.2d, v<acc1>.2d, #4
    umulh x<row_high1>, x<left_sum2>, x<right_sum1>
    adcs x<product3>, x<product3>, x<row_low>
    mul x<row_low>, x<left_sum2>, x<right_sum2>
    umulh x<row_high2>, x<left_sum2>, x<right_sum2>
    adcs x<product4>, x<product4>, x<row_low>
    adc x<product5>, xzr, xzr
    adds x<product3>, x<product3>, x<row_high0>
    adcs x<product4>, x<product4>, x<row_high1>
    adc x<product5>, x<product5>, x<row_high2>

    // The upper inputs are smaller than 2^150, so their product fits in five words.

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
    // Product row 0, shifted by 0 bits.
    mul x<product6>, x<left_sum3>, x<right_sum3>
    umulh x<row_high0>, x<left_sum3>, x<right_sum3>
    mul x<product7>, x<left_sum3>, x<right_sum4>
    umulh x<row_high1>, x<left_sum3>, x<right_sum4>
    mul x<product8>, x<left_sum3>, x<right_sum5>
    umulh x<row_high2>, x<left_sum3>, x<right_sum5>
    adds x<product7>, x<product7>, x<row_high0>
    adcs x<product8>, x<product8>, x<row_high1>
    adc x<product9>, x<row_high2>, xzr

    // Product row 1, shifted by 64 bits.
    umull2 v<acc1>.2d, v<ga5>.4s, v<gs0>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<gs0>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<gs1>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<gs1>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<gs2>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<gs2>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<gs3>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<gs3>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<gs4>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<gs4>.2s
    umlal2 v<acc1>.2d, v<ga0>.4s, v<gs5>.4s
    umlal v<acc1>.2d, v<ga0>.2s, v<gs5>.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v10.2d, v<acc1>.2d, #52
    ushr v11.2d, v<acc1>.2d, #12
    mul x<row_low>, x<left_sum4>, x<right_sum3>
    umulh x<row_high0>, x<left_sum4>, x<right_sum3>
    adds x<product7>, x<product7>, x<row_low>
    mul x<row_low>, x<left_sum4>, x<right_sum4>
    umulh x<row_high1>, x<left_sum4>, x<right_sum4>
    adcs x<product8>, x<product8>, x<row_low>
    mul x<row_low>, x<left_sum4>, x<right_sum5>
    umulh x<row_high2>, x<left_sum4>, x<right_sum5>
    adcs x<product9>, x<product9>, x<row_low>
    adc x<product10>, xzr, xzr
    adds x<product8>, x<product8>, x<row_high0>
    adcs x<product9>, x<product9>, x<row_high1>
    adc x<product10>, x<product10>, x<row_high2>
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

    // Product row 2, shifted by 128 bits.
    mul x<row_low>, x<left_sum5>, x<right_sum3>
    umulh x<row_high0>, x<left_sum5>, x<right_sum3>
    adds x<product8>, x<product8>, x<row_low>
    mul x<row_low>, x<left_sum5>, x<right_sum4>
    umulh x<row_high1>, x<left_sum5>, x<right_sum4>
    adcs x<product9>, x<product9>, x<row_low>
    mul x<row_low>, x<left_sum5>, x<right_sum5>
    adcs x<product10>, x<product10>, x<row_low>
    adds x<product9>, x<product9>, x<row_high0>
    adc x<product10>, x<product10>, x<row_high1>
    umull2 v<acc1>.2d, v<ga5>.4s, v<gs1>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<gs1>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<gs2>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<gs2>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<gs3>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<gs3>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<gs4>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<gs4>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<gs5>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<gs5>.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v11.2d, v<acc1>.2d, #44
    ushr v<paired_word6>.2d, v<acc1>.2d, #20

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
    adc x<middle3>, x<row_high2>, xzr

    // Product row 1, shifted by 64 bits.
    mul x<row_low>, x<da1>, x<db0>
    umulh x<row_high0>, x<da1>, x<db0>
    adds x<middle1>, x<middle1>, x<row_low>
    mul x<row_low>, x<da1>, x<db1>
    umulh x<row_high1>, x<da1>, x<db1>
    adcs x<middle2>, x<middle2>, x<row_low>
    mul x<row_low>, x<da1>, x<db2>
    umull2 v<acc1>.2d, v<ga5>.4s, v<gs2>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<gs2>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<gs3>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<gs3>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<gs4>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<gs4>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<gs5>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<gs5>.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v<paired_word6>.2d, v<acc1>.2d, #36
    umulh x<row_high2>, x<da1>, x<db2>
    adcs x<middle3>, x<middle3>, x<row_low>
    adc x<middle4>, xzr, xzr
    adds x<middle2>, x<middle2>, x<row_high0>
    adcs x<middle3>, x<middle3>, x<row_high1>
    adc x<middle4>, x<middle4>, x<row_high2>

    // Product row 2, shifted by 128 bits.
    mul x<row_low>, x<da2>, x<db0>
    umull2 v<acc0>.2d, v<ga5>.4s, v<gb2>.4s
    umlal v<acc0>.2d, v<ga5>.2s, v<gb3>.2s
    umlal2 v<acc0>.2d, v<ga4>.4s, v<gb3>.4s
    umlal v<acc0>.2d, v<ga4>.2s, v<gb4>.2s
    umlal2 v<acc0>.2d, v<ga3>.4s, v<gb4>.4s
    umlal v<acc0>.2d, v<ga3>.2s, v<gb5>.2s
    umlal2 v<acc0>.2d, v<ga2>.4s, v<gb5>.4s
    usra v<acc0>.2d, v<acc1>.2d, #28
    orr v<paired_word7>.16b, v<acc0>.16b, v<acc0>.16b
    umulh x<row_high0>, x<da2>, x<db0>
    adds x<middle2>, x<middle2>, x<row_low>
    mul x<row_low>, x<da2>, x<db1>
    umulh x<row_high1>, x<da2>, x<db1>
    adcs x<middle3>, x<middle3>, x<row_low>
    mul x<row_low>, x<da2>, x<db2>
    umulh x<row_high2>, x<da2>, x<db2>
    adcs x<middle4>, x<middle4>, x<row_low>
    umull2 v<acc1>.2d, v<ga5>.4s, v<gs3>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<gs3>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<gs4>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<gs4>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<gs5>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<gs5>.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v<paired_word7>.2d, v<acc1>.2d, #28
    adc x<middle5>, xzr, xzr
    adds x<middle3>, x<middle3>, x<row_high0>
    adcs x<middle4>, x<middle4>, x<row_high1>
    adc x<middle5>, x<middle5>, x<row_high2>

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
    adcs x<middle0>, x<middle0>, x<product0>
    umull2 v<acc1>.2d, v<ga5>.4s, v<gs4>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<gs4>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<gs5>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<gs5>.2s
    usra v<acc1>.2d, v<acc0>.2d, #28
    sli v<paired_word8>.2d, v<acc1>.2d, #20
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
    umull2 v<acc1>.2d, v<ga5>.4s, v<gs5>.4s
    umlal v<acc1>.2d, v<ga5>.2s, v<gs5>.2s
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
    umov x<pair_z>, v6.d[0]
    subs x<cross0>, x<pair_z>, x<product0>
    umov x<pair_z>, v7.d[0]
    sbcs x<cross1>, x<pair_z>, x<product1>
    umov x<pair_z>, v8.d[0]
    sbcs x<cross2>, x<pair_z>, x<product2>
    umov x<pair_z>, v9.d[0]
    sbcs x<cross3>, x<pair_z>, x<product3>
    umov x<pair_z>, v10.d[0]
    sbcs x<cross4>, x<pair_z>, x<product4>
    umov x<pair_z>, v11.d[0]
    sbcs x<cross5>, x<pair_z>, x<product5>
    umov x<pair_z>, v<paired_word6>.d[0]
    sbcs x<cross6>, x<pair_z>, x<product6>
    umov x<pair_z>, v<paired_word7>.d[0]
    sbcs x<cross7>, x<pair_z>, x<product7>
    umov x<pair_z>, v<paired_word8>.d[0]
    sbcs x<cross8>, x<pair_z>, x<product8>
    umov x<pair_z>, v<paired_word9>.d[0]
    sbcs x<cross9>, x<pair_z>, x<product9>
    umov x<pair_z>, v<paired_word10>.d[0]
    sbc x<cross10>, x<pair_z>, x<product10>
    umov x<pair_diag>, v6.d[1]
    subs x<cross0>, x<cross0>, x<pair_diag>
    umov x<pair_diag>, v7.d[1]
    sbcs x<cross1>, x<cross1>, x<pair_diag>
    umov x<pair_diag>, v8.d[1]
    sbcs x<cross2>, x<cross2>, x<pair_diag>
    umov x<pair_diag>, v9.d[1]
    sbcs x<cross3>, x<cross3>, x<pair_diag>
    umov x<pair_diag>, v10.d[1]
    sbcs x<cross4>, x<cross4>, x<pair_diag>
    umov x<pair_diag>, v11.d[1]
    sbcs x<cross5>, x<cross5>, x<pair_diag>
    umov x<pair_diag>, v<paired_word6>.d[1]
    sbcs x<cross6>, x<cross6>, x<pair_diag>
    umov x<pair_diag>, v<paired_word7>.d[1]
    sbcs x<cross7>, x<cross7>, x<pair_diag>
    umov x<pair_diag>, v<paired_word8>.d[1]
    sbcs x<cross8>, x<cross8>, x<pair_diag>
    umov x<pair_diag>, v<paired_word9>.d[1]
    sbcs x<cross9>, x<cross9>, x<pair_diag>
    umov x<pair_diag>, v<paired_word10>.d[1]
    sbc x<cross10>, x<cross10>, x<pair_diag>
    and x<mid_top>, x<cross5>, #0xfff
    lsl x<piece>, x<cross0>, #12
    adds x<product5>, x<product5>, x<piece>
    extr x<piece>, x<cross1>, x<cross0>, #52
    adcs x<product6>, x<product6>, x<piece>
    extr x<piece>, x<cross2>, x<cross1>, #52
    adcs x<product7>, x<product7>, x<piece>
    extr x<piece>, x<cross3>, x<cross2>, #52
    adcs x<product8>, x<product8>, x<piece>
    extr x<piece>, x<cross4>, x<cross3>, #52
    adcs x<product9>, x<product9>, x<piece>
    extr x<piece>, x<mid_top>, x<cross4>, #52
    adc x<product10>, x<product10>, x<piece>
    umov x<part_h0>, v6.d[1]
    extr x<piece>, x<cross6>, x<cross5>, #12
    adds x<part_h0>, x<part_h0>, x<piece>
    umov x<part_h1>, v7.d[1]
    extr x<piece>, x<cross7>, x<cross6>, #12
    adcs x<part_h1>, x<part_h1>, x<piece>
    umov x<part_h2>, v8.d[1]
    extr x<piece>, x<cross8>, x<cross7>, #12
    adcs x<part_h2>, x<part_h2>, x<piece>
    umov x<part_h3>, v9.d[1]
    extr x<piece>, x<cross9>, x<cross8>, #12
    adcs x<part_h3>, x<part_h3>, x<piece>
    umov x<part_h4>, v10.d[1]
    extr x<piece>, x<cross10>, x<cross9>, #12
    adcs x<part_h4>, x<part_h4>, x<piece>
    umov x<part_h5>, v11.d[1]
    lsr x<piece>, x<cross10>, #12
    adcs x<part_h5>, x<part_h5>, x<piece>
    umov x<part_h6>, v<paired_word6>.d[1]
    adcs x<part_h6>, x<part_h6>, xzr
    umov x<part_h7>, v<paired_word7>.d[1]
    adcs x<part_h7>, x<part_h7>, xzr
    umov x<part_h8>, v<paired_word8>.d[1]
    adcs x<part_h8>, x<part_h8>, xzr
    umov x<part_h9>, v<paired_word9>.d[1]
    adcs x<part_h9>, x<part_h9>, xzr
    umov x<part_h10>, v<paired_word10>.d[1]
    adc x<part_h10>, x<part_h10>, xzr
    adds x<fold0>, x<product0>, x<part_h0>
    adcs x<fold1>, x<product1>, x<part_h1>
    adcs x<fold2>, x<product2>, x<part_h2>
    adcs x<fold3>, x<product3>, x<part_h3>
    adcs x<fold4>, x<product4>, x<part_h4>
    adcs x<fold5>, x<product5>, x<part_h5>
    adcs x<fold6>, x<product6>, x<part_h6>
    adcs x<fold7>, x<product7>, x<part_h7>
    adcs x<fold8>, x<product8>, x<part_h8>
    adcs x<fold9>, x<product9>, x<part_h9>
    adc x<fold10>, x<product10>, x<part_h10>
    lsl x<piece>, x<product0>, #4
    adds x<fold0>, x<fold0>, x<piece>
    extr x<piece>, x<product1>, x<product0>, #60
    adcs x<fold1>, x<fold1>, x<piece>
    extr x<piece>, x<product2>, x<product1>, #60
    adcs x<fold2>, x<fold2>, x<piece>
    extr x<piece>, x<product3>, x<product2>, #60
    adcs x<fold3>, x<fold3>, x<piece>
    extr x<piece>, x<product4>, x<product3>, #60
    adcs x<fold4>, x<fold4>, x<piece>
    extr x<piece>, x<product5>, x<product4>, #60
    adcs x<fold5>, x<fold5>, x<piece>
    extr x<piece>, x<product6>, x<product5>, #60
    adcs x<fold6>, x<fold6>, x<piece>
    extr x<piece>, x<product7>, x<product6>, #60
    adcs x<fold7>, x<fold7>, x<piece>
    extr x<piece>, x<product8>, x<product7>, #60
    adcs x<fold8>, x<fold8>, x<piece>
    extr x<piece>, x<product9>, x<product8>, #60
    adcs x<fold9>, x<fold9>, x<piece>
    extr x<piece>, x<product10>, x<product9>, #60
    adc x<fold10>, x<fold10>, x<piece>
    umov x<cached0>, v0.d[0]
    adds x<fold0>, x<cached0>, x<fold0>
    umov x<cached0>, v0.d[1]
    adcs x<fold1>, x<cached0>, x<fold1>
    umov x<cached0>, v1.d[0]
    adcs x<fold2>, x<cached0>, x<fold2>
    umov x<cached0>, v1.d[1]
    adcs x<fold3>, x<cached0>, x<fold3>
    umov x<cached0>, v2.d[0]
    adcs x<fold4>, x<cached0>, x<fold4>
    umov x<cached0>, v2.d[1]
    adcs x<fold5>, x<cached0>, x<fold5>
    umov x<cached0>, v3.d[0]
    adcs x<fold6>, x<cached0>, x<fold6>
    umov x<cached0>, v3.d[1]
    adcs x<fold7>, x<cached0>, x<fold7>
    umov x<cached0>, v4.d[0]
    adcs x<fold8>, x<cached0>, x<fold8>
    umov x<cached0>, v4.d[1]
    adcs x<fold9>, x<cached0>, x<fold9>
    umov x<cached0>, v5.d[0]
    adc x<fold10>, x<cached0>, x<fold10>
    and x<r>, x<fold0>, #0xffffffffff
    add x<r>, x<r>, x<r>, lsl #4
    lsl x<injection>, x<r>, #48
    lsr x<top>, x<r>, #16
    extr x<residue0>, x<fold1>, x<fold0>, #40
    adds x<residue0>, x<residue0>, #1
    extr x<residue1>, x<fold2>, x<fold1>, #40
    adcs x<residue1>, x<residue1>, xzr
    extr x<residue2>, x<fold3>, x<fold2>, #40
    adcs x<residue2>, x<residue2>, xzr
    extr x<residue3>, x<fold4>, x<fold3>, #40
    adcs x<residue3>, x<residue3>, xzr
    extr x<residue4>, x<fold5>, x<fold4>, #40
    adcs x<residue4>, x<residue4>, xzr
    extr x<residue5>, x<fold6>, x<fold5>, #40
    adcs x<residue5>, x<residue5>, xzr
    extr x<residue6>, x<fold7>, x<fold6>, #40
    adcs x<residue6>, x<residue6>, xzr
    extr x<residue7>, x<fold8>, x<fold7>, #40
    adcs x<residue7>, x<residue7>, xzr
    extr x<residue8>, x<fold9>, x<fold8>, #40
    adcs x<residue8>, x<residue8>, xzr
    extr x<residue9>, x<fold10>, x<fold9>, #40
    adcs x<residue9>, x<residue9>, x<injection>
    adc x<residue10>, x<top>, xzr
    mov x<k>, #0x11000000

    // If S >= 285212672*2^640, subtract 285212672*2^640. Otherwise restore X = S-1.
    cmp x<residue10>, x<k>
    csel x<top_correction>, x<k>, xzr, cs
    sbcs x<residue0>, x<residue0>, xzr
    sbcs x<residue1>, x<residue1>, xzr
    sbcs x<residue2>, x<residue2>, xzr
    sbcs x<residue3>, x<residue3>, xzr
    sbcs x<residue4>, x<residue4>, xzr
    sbcs x<residue5>, x<residue5>, xzr
    sbcs x<residue6>, x<residue6>, xzr
    sbcs x<residue7>, x<residue7>, xzr
    sbcs x<residue8>, x<residue8>, xzr
    sbcs x<residue9>, x<residue9>, xzr
    sbc x<residue10>, x<residue10>, xzr
    sub x<residue10>, x<residue10>, x<top_correction>
    stp x<residue0>, x<residue1>, [x0, #88] // @slothy:writes=[field_buffers]
    stp x<residue2>, x<residue3>, [x0, #104] // @slothy:writes=[field_buffers]
    stp x<residue4>, x<residue5>, [x0, #120] // @slothy:writes=[field_buffers]
    stp x<residue6>, x<residue7>, [x0, #136] // @slothy:writes=[field_buffers]
    stp x<residue8>, x<residue9>, [x0, #152] // @slothy:writes=[field_buffers]
    str x<residue10>, [x0, #168] // @slothy:writes=[field_buffers]
slothy_zone2_end:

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
.size fe17t2p664m1_xp2a1_montmul_ulazy2p_ucano, .-fe17t2p664m1_xp2a1_montmul_ulazy2p_ucano
.section .note.GNU-stack,"",%progbits
