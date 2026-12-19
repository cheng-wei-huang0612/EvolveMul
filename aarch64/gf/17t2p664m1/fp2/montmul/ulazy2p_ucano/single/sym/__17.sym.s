// @id: gf_fp2_17t2p664m1_xp2a1_montmul_ulazy2p_ucano__17
// @tags: fp2, montgomery, ulazy2p-ucano, mixed61, fmov-pack
// @parent: gf_fp2_17t2p664m1_xp2a1_montmul_ulazy2p_ucano__15
// @note: Split at bit 335 and convolve eleven alternating 31/30-bit signed digits with one bounded central-column carry split.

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
    ldp x<native0>, x<native1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<native2>, x<native3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<native4>, x<native5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<native6>, x<native7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<native8>, x<native9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldr x<native10>, [x1, #80] // @slothy:reads=[field_buffers]
    lsl x<mixed_lo>, x<native0>, #1
    extr x<mixed_hi>, x<native6>, x<native5>, #14
    and x<mixed_first>, x<mixed_hi>, #0xfffffffffffffffe
    fmov d<mixed_pair>, x<mixed_lo>
    ins v<mixed_pair>.d[1], x<mixed_first>
    ushr v<mixed_odd>.2d, v<mixed_pair>.2d, #30
    srshr v<mixed_even>.4s, v<mixed_pair>.4s, #1
    srshr v<mixed_odd>.4s, v<mixed_odd>.4s, #2
    uzp1 v<ga0>.4s, v<mixed_even>.4s, v<mixed_odd>.4s
    extr x<mixed_lo>, x<native1>, x<native0>, #60
    extr x<mixed_hi>, x<native7>, x<native6>, #11
    fmov d<mixed_pair>, x<mixed_lo>
    ins v<mixed_pair>.d[1], x<mixed_hi>
    ushr v<mixed_odd>.2d, v<mixed_pair>.2d, #30
    srshr v<mixed_even>.4s, v<mixed_pair>.4s, #1
    srshr v<mixed_odd>.4s, v<mixed_odd>.4s, #2
    uzp1 v<ga1>.4s, v<mixed_even>.4s, v<mixed_odd>.4s
    extr x<mixed_lo>, x<native2>, x<native1>, #57
    extr x<mixed_hi>, x<native8>, x<native7>, #8
    fmov d<mixed_pair>, x<mixed_lo>
    ins v<mixed_pair>.d[1], x<mixed_hi>
    ushr v<mixed_odd>.2d, v<mixed_pair>.2d, #30
    srshr v<mixed_even>.4s, v<mixed_pair>.4s, #1
    srshr v<mixed_odd>.4s, v<mixed_odd>.4s, #2
    uzp1 v<ga2>.4s, v<mixed_even>.4s, v<mixed_odd>.4s
    extr x<mixed_lo>, x<native3>, x<native2>, #54
    extr x<mixed_hi>, x<native9>, x<native8>, #5
    fmov d<mixed_pair>, x<mixed_lo>
    ins v<mixed_pair>.d[1], x<mixed_hi>
    ushr v<mixed_odd>.2d, v<mixed_pair>.2d, #30
    srshr v<mixed_even>.4s, v<mixed_pair>.4s, #1
    srshr v<mixed_odd>.4s, v<mixed_odd>.4s, #2
    uzp1 v<ga3>.4s, v<mixed_even>.4s, v<mixed_odd>.4s
    extr x<mixed_lo>, x<native4>, x<native3>, #51
    lsr x<mixed_hi>, x<native9>, #2
    fmov d<mixed_pair>, x<mixed_lo>
    ins v<mixed_pair>.d[1], x<mixed_hi>
    ushr v<mixed_odd>.2d, v<mixed_pair>.2d, #30
    srshr v<mixed_even>.4s, v<mixed_pair>.4s, #1
    srshr v<mixed_odd>.4s, v<mixed_odd>.4s, #2
    uzp1 v<ga4>.4s, v<mixed_even>.4s, v<mixed_odd>.4s
    extr x<mixed_lo>, x<native5>, x<native4>, #48
    and x<mixed_lo>, x<mixed_lo>, #0x7fffffff
    add x<mixed_lo>, x<mixed_lo>, #1
    lsr x<mixed_lo>, x<mixed_lo>, #1
    extr x<mixed_hi>, x<native10>, x<native9>, #63
    and x<mixed_hi>, x<mixed_hi>, #0xffffffff
    add x<mixed_hi>, x<mixed_hi>, #1
    lsr x<mixed_hi>, x<mixed_hi>, #1
    orr x<mixed_last>, x<mixed_lo>, x<mixed_hi>, lsl #32
    dup v<ga5>.2d, x<mixed_last>
    extr x<upper>, x<native6>, x<native5>, #15
    adds x<left_sum0>, x<native0>, x<upper>
    extr x<upper>, x<native7>, x<native6>, #15
    adcs x<left_sum1>, x<native1>, x<upper>
    extr x<upper>, x<native8>, x<native7>, #15
    adcs x<left_sum2>, x<native2>, x<upper>
    extr x<upper>, x<native9>, x<native8>, #15
    adcs x<left_sum3>, x<native3>, x<upper>
    extr x<upper>, x<native10>, x<native9>, #15
    adcs x<left_sum4>, x<native4>, x<upper>
    lsr x<upper>, x<native10>, #15
    and x<lower>, x<native5>, #0x7fff
    adc x<left_sum5>, x<lower>, x<upper>
    ldp x<native0>, x<native1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<native2>, x<native3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<native4>, x<native5>, [x2, #32] // @slothy:reads=[field_buffers]
    ldp x<native6>, x<native7>, [x2, #48] // @slothy:reads=[field_buffers]
    ldp x<native8>, x<native9>, [x2, #64] // @slothy:reads=[field_buffers]
    ldr x<native10>, [x2, #80] // @slothy:reads=[field_buffers]
    lsl x<mixed_lo>, x<native0>, #1
    extr x<mixed_hi>, x<native6>, x<native5>, #14
    and x<mixed_first>, x<mixed_hi>, #0xfffffffffffffffe
    fmov d<mixed_pair>, x<mixed_lo>
    ins v<mixed_pair>.d[1], x<mixed_first>
    ushr v<mixed_odd>.2d, v<mixed_pair>.2d, #30
    srshr v<mixed_even>.4s, v<mixed_pair>.4s, #1
    srshr v<mixed_odd>.4s, v<mixed_odd>.4s, #2
    uzp1 v<gb0>.4s, v<mixed_even>.4s, v<mixed_odd>.4s
    extr x<mixed_lo>, x<native1>, x<native0>, #60
    extr x<mixed_hi>, x<native7>, x<native6>, #11
    fmov d<mixed_pair>, x<mixed_lo>
    ins v<mixed_pair>.d[1], x<mixed_hi>
    ushr v<mixed_odd>.2d, v<mixed_pair>.2d, #30
    srshr v<mixed_even>.4s, v<mixed_pair>.4s, #1
    srshr v<mixed_odd>.4s, v<mixed_odd>.4s, #2
    uzp1 v<gb1>.4s, v<mixed_even>.4s, v<mixed_odd>.4s
    extr x<mixed_lo>, x<native2>, x<native1>, #57
    extr x<mixed_hi>, x<native8>, x<native7>, #8
    fmov d<mixed_pair>, x<mixed_lo>
    ins v<mixed_pair>.d[1], x<mixed_hi>
    ushr v<mixed_odd>.2d, v<mixed_pair>.2d, #30
    srshr v<mixed_even>.4s, v<mixed_pair>.4s, #1
    srshr v<mixed_odd>.4s, v<mixed_odd>.4s, #2
    uzp1 v<gb2>.4s, v<mixed_even>.4s, v<mixed_odd>.4s
    extr x<mixed_lo>, x<native3>, x<native2>, #54
    extr x<mixed_hi>, x<native9>, x<native8>, #5
    fmov d<mixed_pair>, x<mixed_lo>
    ins v<mixed_pair>.d[1], x<mixed_hi>
    ushr v<mixed_odd>.2d, v<mixed_pair>.2d, #30
    srshr v<mixed_even>.4s, v<mixed_pair>.4s, #1
    srshr v<mixed_odd>.4s, v<mixed_odd>.4s, #2
    uzp1 v<gb3>.4s, v<mixed_even>.4s, v<mixed_odd>.4s
    extr x<mixed_lo>, x<native4>, x<native3>, #51
    lsr x<mixed_hi>, x<native9>, #2
    fmov d<mixed_pair>, x<mixed_lo>
    ins v<mixed_pair>.d[1], x<mixed_hi>
    ushr v<mixed_odd>.2d, v<mixed_pair>.2d, #30
    srshr v<mixed_even>.4s, v<mixed_pair>.4s, #1
    srshr v<mixed_odd>.4s, v<mixed_odd>.4s, #2
    uzp1 v<gb4>.4s, v<mixed_even>.4s, v<mixed_odd>.4s
    extr x<mixed_lo>, x<native5>, x<native4>, #48
    and x<mixed_lo>, x<mixed_lo>, #0x7fffffff
    add x<mixed_lo>, x<mixed_lo>, #1
    lsr x<mixed_lo>, x<mixed_lo>, #1
    extr x<mixed_hi>, x<native10>, x<native9>, #63
    and x<mixed_hi>, x<mixed_hi>, #0xffffffff
    add x<mixed_hi>, x<mixed_hi>, #1
    lsr x<mixed_hi>, x<mixed_hi>, #1
    orr x<mixed_last>, x<mixed_lo>, x<mixed_hi>, lsl #32
    dup v<gb5>.2d, x<mixed_last>
    extr x<upper>, x<native6>, x<native5>, #15
    adds x<right_sum0>, x<native0>, x<upper>
    extr x<upper>, x<native7>, x<native6>, #15
    adcs x<right_sum1>, x<native1>, x<upper>
    extr x<upper>, x<native8>, x<native7>, #15
    adcs x<right_sum2>, x<native2>, x<upper>
    extr x<upper>, x<native9>, x<native8>, #15
    adcs x<right_sum3>, x<native3>, x<upper>
    extr x<upper>, x<native10>, x<native9>, #15
    adcs x<right_sum4>, x<native4>, x<upper>
    lsr x<upper>, x<native10>, #15
    and x<lower>, x<native5>, #0x7fff
    adc x<right_sum5>, x<lower>, x<upper>
    movi v6.16b, #0
    mov x<mixed_shift>, #0x100000001
    ins v6.d[1], x<mixed_shift>
    ext v<gs0>.16b, v<gb0>.16b, v<gb0>.16b, #8
    ushl v<gb0>.4s, v<gb0>.4s, v6.4s
    ext v<gs1>.16b, v<gb1>.16b, v<gb1>.16b, #8
    ushl v<gb1>.4s, v<gb1>.4s, v6.4s
    ext v<gs2>.16b, v<gb2>.16b, v<gb2>.16b, #8
    ushl v<gb2>.4s, v<gb2>.4s, v6.4s
    ext v<gs3>.16b, v<gb3>.16b, v<gb3>.16b, #8
    ushl v<gb3>.4s, v<gb3>.4s, v6.4s
    ext v<gs4>.16b, v<gb4>.16b, v<gb4>.16b, #8
    ushl v<gb4>.4s, v<gb4>.4s, v6.4s
    ext v<gs5>.16b, v<gb5>.16b, v<gb5>.16b, #8
    smull v<acc0>.2d, v<ga0>.2s, v<gb0>.2s
    orr v6.16b, v<acc0>.16b, v<acc0>.16b
    // Subtractive split at bit 192. Keep the absolute differences in registers.
    subs x<da0>, x<left_sum3>, x<left_sum0>
    smull2 v<acc1>.2d, v<ga0>.4s, v<gs0>.4s
    smlal v<acc1>.2d, v<ga0>.2s, v<gs0>.2s
    ssra v<acc1>.2d, v<acc0>.2d, #31
    sli v6.2d, v<acc1>.2d, #31
    sbcs x<da1>, x<left_sum4>, x<left_sum1>
    sbcs x<da2>, x<left_sum5>, x<left_sum2>
    csetm x<da_mask>, cc
    eor x<da0>, x<da0>, x<da_mask>
    smull v<acc0>.2d, v<ga1>.2s, v<gb0>.2s
    smlal2 v<acc0>.2d, v<ga0>.4s, v<gb0>.4s
    smlal v<acc0>.2d, v<ga0>.2s, v<gb1>.2s
    ssra v<acc0>.2d, v<acc1>.2d, #30
    sli v6.2d, v<acc0>.2d, #61
    ushr v7.2d, v<acc0>.2d, #3
    eor x<da1>, x<da1>, x<da_mask>
    eor x<da2>, x<da2>, x<da_mask>
    and x<da_bit>, x<da_mask>, #1
    adds x<da0>, x<da0>, x<da_bit>
    adcs x<da1>, x<da1>, xzr
    adc x<da2>, x<da2>, xzr
    smull2 v<acc1>.2d, v<ga1>.4s, v<gs0>.4s
    smlal v<acc1>.2d, v<ga1>.2s, v<gs0>.2s
    smlal2 v<acc1>.2d, v<ga0>.4s, v<gs1>.4s
    smlal v<acc1>.2d, v<ga0>.2s, v<gs1>.2s
    ssra v<acc1>.2d, v<acc0>.2d, #31
    sli v7.2d, v<acc1>.2d, #28
    subs x<db0>, x<right_sum3>, x<right_sum0>
    sbcs x<db1>, x<right_sum4>, x<right_sum1>
    sbcs x<db2>, x<right_sum5>, x<right_sum2>
    csetm x<db_mask>, cc
    eor x<db0>, x<db0>, x<db_mask>
    eor x<db1>, x<db1>, x<db_mask>
    smull v<acc0>.2d, v<ga2>.2s, v<gb0>.2s
    smlal2 v<acc0>.2d, v<ga1>.4s, v<gb0>.4s
    smlal v<acc0>.2d, v<ga1>.2s, v<gb1>.2s
    smlal2 v<acc0>.2d, v<ga0>.4s, v<gb1>.4s
    smlal v<acc0>.2d, v<ga0>.2s, v<gb2>.2s
    ssra v<acc0>.2d, v<acc1>.2d, #30
    sli v7.2d, v<acc0>.2d, #58
    ushr v8.2d, v<acc0>.2d, #6
    eor x<db2>, x<db2>, x<db_mask>
    and x<db_bit>, x<db_mask>, #1
    adds x<db0>, x<db0>, x<db_bit>
    adcs x<db1>, x<db1>, xzr
    adc x<db2>, x<db2>, xzr
    eon x<negative>, x<da_mask>, x<db_mask>

    // Low diagonal.
    smull2 v<acc1>.2d, v<ga2>.4s, v<gs0>.4s
    smlal v<acc1>.2d, v<ga2>.2s, v<gs0>.2s
    smlal2 v<acc1>.2d, v<ga1>.4s, v<gs1>.4s
    smlal v<acc1>.2d, v<ga1>.2s, v<gs1>.2s
    smlal2 v<acc1>.2d, v<ga0>.4s, v<gs2>.4s
    smlal v<acc1>.2d, v<ga0>.2s, v<gs2>.2s
    ssra v<acc1>.2d, v<acc0>.2d, #31
    sli v8.2d, v<acc1>.2d, #25

    // Product row 0, shifted by 0 bits.
    mul x<product0>, x<left_sum0>, x<right_sum0>
    umulh x<row_high0>, x<left_sum0>, x<right_sum0>
    mul x<product1>, x<left_sum0>, x<right_sum1>
    umulh x<row_high1>, x<left_sum0>, x<right_sum1>
    mul x<product2>, x<left_sum0>, x<right_sum2>
    umulh x<row_high2>, x<left_sum0>, x<right_sum2>
    smull v<acc0>.2d, v<ga3>.2s, v<gb0>.2s
    smlal2 v<acc0>.2d, v<ga2>.4s, v<gb0>.4s
    smlal v<acc0>.2d, v<ga2>.2s, v<gb1>.2s
    smlal2 v<acc0>.2d, v<ga1>.4s, v<gb1>.4s
    smlal v<acc0>.2d, v<ga1>.2s, v<gb2>.2s
    smlal2 v<acc0>.2d, v<ga0>.4s, v<gb2>.4s
    smlal v<acc0>.2d, v<ga0>.2s, v<gb3>.2s
    ssra v<acc0>.2d, v<acc1>.2d, #30
    sli v8.2d, v<acc0>.2d, #55
    ushr v9.2d, v<acc0>.2d, #9
    adds x<product1>, x<product1>, x<row_high0>
    adcs x<product2>, x<product2>, x<row_high1>
    adc x<product3>, x<row_high2>, xzr

    // Product row 1, shifted by 64 bits.
    mul x<row_low>, x<left_sum1>, x<right_sum0>
    umulh x<row_high0>, x<left_sum1>, x<right_sum0>
    adds x<product1>, x<product1>, x<row_low>
    mul x<row_low>, x<left_sum1>, x<right_sum1>
    umulh x<row_high1>, x<left_sum1>, x<right_sum1>
    smull2 v<acc1>.2d, v<ga3>.4s, v<gs0>.4s
    smlal v<acc1>.2d, v<ga3>.2s, v<gs0>.2s
    smlal2 v<acc1>.2d, v<ga2>.4s, v<gs1>.4s
    smlal v<acc1>.2d, v<ga2>.2s, v<gs1>.2s
    smlal2 v<acc1>.2d, v<ga1>.4s, v<gs2>.4s
    smlal v<acc1>.2d, v<ga1>.2s, v<gs2>.2s
    smlal2 v<acc1>.2d, v<ga0>.4s, v<gs3>.4s
    smlal v<acc1>.2d, v<ga0>.2s, v<gs3>.2s
    ssra v<acc1>.2d, v<acc0>.2d, #31
    sli v9.2d, v<acc1>.2d, #22
    adcs x<product2>, x<product2>, x<row_low>
    mul x<row_low>, x<left_sum1>, x<right_sum2>
    umulh x<row_high2>, x<left_sum1>, x<right_sum2>
    adcs x<product3>, x<product3>, x<row_low>
    adc x<product4>, xzr, xzr
    adds x<product2>, x<product2>, x<row_high0>
    adcs x<product3>, x<product3>, x<row_high1>
    adc x<product4>, x<product4>, x<row_high2>

    // Product row 2, shifted by 128 bits.
    smull v<acc0>.2d, v<ga4>.2s, v<gb0>.2s
    smlal2 v<acc0>.2d, v<ga3>.4s, v<gb0>.4s
    smlal v<acc0>.2d, v<ga3>.2s, v<gb1>.2s
    smlal2 v<acc0>.2d, v<ga2>.4s, v<gb1>.4s
    smlal v<acc0>.2d, v<ga2>.2s, v<gb2>.2s
    smlal2 v<acc0>.2d, v<ga1>.4s, v<gb2>.4s
    smlal v<acc0>.2d, v<ga1>.2s, v<gb3>.2s
    smlal2 v<acc0>.2d, v<ga0>.4s, v<gb3>.4s
    smlal v<acc0>.2d, v<ga0>.2s, v<gb4>.2s
    ssra v<acc0>.2d, v<acc1>.2d, #30
    sli v9.2d, v<acc0>.2d, #52
    ushr v10.2d, v<acc0>.2d, #12
    mul x<row_low>, x<left_sum2>, x<right_sum0>
    umulh x<row_high0>, x<left_sum2>, x<right_sum0>
    adds x<product2>, x<product2>, x<row_low>
    mul x<row_low>, x<left_sum2>, x<right_sum1>
    umulh x<row_high1>, x<left_sum2>, x<right_sum1>
    adcs x<product3>, x<product3>, x<row_low>
    mul x<row_low>, x<left_sum2>, x<right_sum2>
    umulh x<row_high2>, x<left_sum2>, x<right_sum2>
    adcs x<product4>, x<product4>, x<row_low>
    adc x<product5>, xzr, xzr
    adds x<product3>, x<product3>, x<row_high0>
    adcs x<product4>, x<product4>, x<row_high1>
    smull2 v<acc1>.2d, v<ga4>.4s, v<gs0>.4s
    smlal v<acc1>.2d, v<ga4>.2s, v<gs0>.2s
    smlal2 v<acc1>.2d, v<ga3>.4s, v<gs1>.4s
    smlal v<acc1>.2d, v<ga3>.2s, v<gs1>.2s
    smlal2 v<acc1>.2d, v<ga2>.4s, v<gs2>.4s
    smlal v<acc1>.2d, v<ga2>.2s, v<gs2>.2s
    smlal2 v<acc1>.2d, v<ga1>.4s, v<gs3>.4s
    smlal v<acc1>.2d, v<ga1>.2s, v<gs3>.2s
    smlal2 v<acc1>.2d, v<ga0>.4s, v<gs4>.4s
    smlal v<acc1>.2d, v<ga0>.2s, v<gs4>.2s
    ssra v<acc1>.2d, v<acc0>.2d, #31
    sli v10.2d, v<acc1>.2d, #19
    adc x<product5>, x<product5>, x<row_high2>


    // Product row 0, shifted by 0 bits.
    mul x<product6>, x<left_sum3>, x<right_sum3>
    umulh x<row_high0>, x<left_sum3>, x<right_sum3>
    mul x<product7>, x<left_sum3>, x<right_sum4>
    umulh x<row_high1>, x<left_sum3>, x<right_sum4>
    adds x<product7>, x<product7>, x<row_high0>
    adc x<product8>, x<row_high1>, xzr

    // Product row 1, shifted by 64 bits.
    smull v<acc0>.2d, v<ga5>.2s, v<gb0>.2s
    ssra v<acc0>.2d, v<acc1>.2d, #30
    smlal2 v<acc0>.2d, v<ga4>.4s, v<gb0>.4s
    smlal v<acc0>.2d, v<ga4>.2s, v<gb1>.2s
    smlal2 v<acc0>.2d, v<ga3>.4s, v<gb1>.4s
    smlal v<acc0>.2d, v<ga3>.2s, v<gb2>.2s
    sshr v<acc1>.2d, v<acc0>.2d, #31
    shl v<acc0>.2d, v<acc0>.2d, #33
    ushr v<acc0>.2d, v<acc0>.2d, #33
    smlal2 v<acc0>.2d, v<ga2>.4s, v<gb2>.4s
    smlal v<acc0>.2d, v<ga2>.2s, v<gb3>.2s
    smlal2 v<acc0>.2d, v<ga1>.4s, v<gb3>.4s
    smlal v<acc0>.2d, v<ga1>.2s, v<gb4>.2s
    smlal2 v<acc0>.2d, v<ga0>.4s, v<gb4>.4s
    smlal v<acc0>.2d, v<ga0>.2s, v<gb5>.2s
    sli v10.2d, v<acc0>.2d, #49
    ushr v11.2d, v<acc0>.2d, #15
    mul x<row_low>, x<left_sum4>, x<right_sum3>
    umulh x<row_high0>, x<left_sum4>, x<right_sum3>
    adds x<product7>, x<product7>, x<row_low>
    mul x<row_low>, x<left_sum4>, x<right_sum4>
    umulh x<row_high1>, x<left_sum4>, x<right_sum4>
    adcs x<product8>, x<product8>, x<row_low>
    adc x<product9>, xzr, xzr
    adds x<product8>, x<product8>, x<row_high0>
    adc x<product9>, x<product9>, x<row_high1>
    mul x<fringe0>, x<left_sum3>, x<right_sum5>
    umulh x<small0>, x<left_sum3>, x<right_sum5>
    mul x<fringe1>, x<left_sum4>, x<right_sum5>
    umulh x<upper>, x<left_sum4>, x<right_sum5>
    adds x<product8>, x<product8>, x<fringe0>
    adcs x<product9>, x<product9>, x<fringe1>
    adc x<product10>, x<upper>, xzr
    mul x<fringe0>, x<right_sum3>, x<left_sum5>
    smlal v<acc1>.2d, v<ga5>.2s, v<gs0>.2s
    smlal2 v<acc1>.2d, v<ga4>.4s, v<gs1>.4s
    smlal v<acc1>.2d, v<ga4>.2s, v<gs1>.2s
    smlal2 v<acc1>.2d, v<ga3>.4s, v<gs2>.4s
    smlal v<acc1>.2d, v<ga3>.2s, v<gs2>.2s
    smlal2 v<acc1>.2d, v<ga2>.4s, v<gs3>.4s
    smlal v<acc1>.2d, v<ga2>.2s, v<gs3>.2s
    smlal2 v<acc1>.2d, v<ga1>.4s, v<gs4>.4s
    smlal v<acc1>.2d, v<ga1>.2s, v<gs4>.2s
    smlal2 v<acc1>.2d, v<ga0>.4s, v<gs5>.4s
    ssra v<acc1>.2d, v<acc0>.2d, #31
    sli v11.2d, v<acc1>.2d, #16
    umulh x<small1>, x<right_sum3>, x<left_sum5>
    mul x<fringe1>, x<right_sum4>, x<left_sum5>
    umulh x<upper>, x<right_sum4>, x<left_sum5>
    adds x<product8>, x<product8>, x<fringe0>
    adcs x<product9>, x<product9>, x<fringe1>
    adc x<product10>, x<upper>, x<product10>
    madd x<product10>, x<left_sum5>, x<right_sum5>, x<product10>
    add x<small>, x<small0>, x<small1>
    adds x<product9>, x<product9>, x<small>
    adc x<product10>, x<product10>, xzr
    // Absolute difference product.

    smull v<acc0>.2d, v<ga5>.2s, v<gb1>.2s
    smlal2 v<acc0>.2d, v<ga4>.4s, v<gb1>.4s
    smlal v<acc0>.2d, v<ga4>.2s, v<gb2>.2s
    smlal2 v<acc0>.2d, v<ga3>.4s, v<gb2>.4s
    smlal v<acc0>.2d, v<ga3>.2s, v<gb3>.2s
    smlal2 v<acc0>.2d, v<ga2>.4s, v<gb3>.4s
    smlal v<acc0>.2d, v<ga2>.2s, v<gb4>.2s
    smlal2 v<acc0>.2d, v<ga1>.4s, v<gb4>.4s
    smlal v<acc0>.2d, v<ga1>.2s, v<gb5>.2s
    ssra v<acc0>.2d, v<acc1>.2d, #30
    sli v11.2d, v<acc0>.2d, #46
    ushr v<paired_word6>.2d, v<acc0>.2d, #18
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
    smull v<acc1>.2d, v<ga5>.2s, v<gs1>.2s
    smlal2 v<acc1>.2d, v<ga4>.4s, v<gs2>.4s
    smlal v<acc1>.2d, v<ga4>.2s, v<gs2>.2s
    smlal2 v<acc1>.2d, v<ga3>.4s, v<gs3>.4s
    smlal v<acc1>.2d, v<ga3>.2s, v<gs3>.2s
    smlal2 v<acc1>.2d, v<ga2>.4s, v<gs4>.4s
    smlal v<acc1>.2d, v<ga2>.2s, v<gs4>.2s
    smlal2 v<acc1>.2d, v<ga1>.4s, v<gs5>.4s
    ssra v<acc1>.2d, v<acc0>.2d, #31
    sli v<paired_word6>.2d, v<acc1>.2d, #13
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
    smull v<acc0>.2d, v<ga5>.2s, v<gb2>.2s
    smlal2 v<acc0>.2d, v<ga4>.4s, v<gb2>.4s
    smlal v<acc0>.2d, v<ga4>.2s, v<gb3>.2s
    smlal2 v<acc0>.2d, v<ga3>.4s, v<gb3>.4s
    smlal v<acc0>.2d, v<ga3>.2s, v<gb4>.2s
    smlal2 v<acc0>.2d, v<ga2>.4s, v<gb4>.4s
    smlal v<acc0>.2d, v<ga2>.2s, v<gb5>.2s
    ssra v<acc0>.2d, v<acc1>.2d, #30
    sli v<paired_word6>.2d, v<acc0>.2d, #43
    ushr v<paired_word7>.2d, v<acc0>.2d, #21
    adds x<middle2>, x<middle2>, x<row_high0>
    adcs x<middle3>, x<middle3>, x<row_high1>
    adc x<middle4>, x<middle4>, x<row_high2>

    // Product row 2, shifted by 128 bits.
    mul x<row_low>, x<da2>, x<db0>
    umulh x<row_high0>, x<da2>, x<db0>
    adds x<middle2>, x<middle2>, x<row_low>
    mul x<row_low>, x<da2>, x<db1>
    umulh x<row_high1>, x<da2>, x<db1>
    smull v<acc1>.2d, v<ga5>.2s, v<gs2>.2s
    smlal2 v<acc1>.2d, v<ga4>.4s, v<gs3>.4s
    smlal v<acc1>.2d, v<ga4>.2s, v<gs3>.2s
    smlal2 v<acc1>.2d, v<ga3>.4s, v<gs4>.4s
    smlal v<acc1>.2d, v<ga3>.2s, v<gs4>.2s
    smlal2 v<acc1>.2d, v<ga2>.4s, v<gs5>.4s
    ssra v<acc1>.2d, v<acc0>.2d, #31
    sli v<paired_word7>.2d, v<acc1>.2d, #10
    adcs x<middle3>, x<middle3>, x<row_low>
    mul x<row_low>, x<da2>, x<db2>
    umulh x<row_high2>, x<da2>, x<db2>
    adcs x<middle4>, x<middle4>, x<row_low>
    adc x<middle5>, xzr, xzr
    adds x<middle3>, x<middle3>, x<row_high0>
    adcs x<middle4>, x<middle4>, x<row_high1>
    adc x<middle5>, x<middle5>, x<row_high2>
    smull v<acc0>.2d, v<ga5>.2s, v<gb3>.2s
    smlal2 v<acc0>.2d, v<ga4>.4s, v<gb3>.4s
    smlal v<acc0>.2d, v<ga4>.2s, v<gb4>.2s
    smlal2 v<acc0>.2d, v<ga3>.4s, v<gb4>.4s
    smlal v<acc0>.2d, v<ga3>.2s, v<gb5>.2s
    ssra v<acc0>.2d, v<acc1>.2d, #30
    sli v<paired_word7>.2d, v<acc0>.2d, #40
    ushr v<paired_word8>.2d, v<acc0>.2d, #24

    // Merge the diagonals and signed difference into the middle 384-bit coefficient.
    eor x<middle0>, x<middle0>, x<negative>
    eor x<middle1>, x<middle1>, x<negative>
    eor x<middle2>, x<middle2>, x<negative>
    eor x<middle3>, x<middle3>, x<negative>
    eor x<middle4>, x<middle4>, x<negative>
    eor x<middle5>, x<middle5>, x<negative>
    smull v<acc1>.2d, v<ga5>.2s, v<gs3>.2s
    smlal2 v<acc1>.2d, v<ga4>.4s, v<gs4>.4s
    smlal v<acc1>.2d, v<ga4>.2s, v<gs4>.2s
    smlal2 v<acc1>.2d, v<ga3>.4s, v<gs5>.4s
    ssra v<acc1>.2d, v<acc0>.2d, #31
    sli v<paired_word8>.2d, v<acc1>.2d, #7
    cmp x<negative>, #1
    adcs x<middle0>, x<middle0>, x<product0>
    adcs x<middle1>, x<middle1>, x<product1>
    adcs x<middle2>, x<middle2>, x<product2>
    adcs x<middle3>, x<middle3>, x<product3>
    adcs x<middle4>, x<middle4>, x<product4>
    smull v<acc0>.2d, v<ga5>.2s, v<gb4>.2s
    smlal2 v<acc0>.2d, v<ga4>.4s, v<gb4>.4s
    smlal v<acc0>.2d, v<ga4>.2s, v<gb5>.2s
    ssra v<acc0>.2d, v<acc1>.2d, #30
    sli v<paired_word8>.2d, v<acc0>.2d, #37
    ushr v<paired_word9>.2d, v<acc0>.2d, #27
    adc x<middle5>, x<middle5>, x<product5>
    adds x<middle0>, x<middle0>, x<product6>
    adcs x<middle1>, x<middle1>, x<product7>
    adcs x<middle2>, x<middle2>, x<product8>
    adcs x<middle3>, x<middle3>, x<product9>
    adcs x<middle4>, x<middle4>, x<product10>
    smull v<acc1>.2d, v<ga5>.2s, v<gs4>.2s
    smlal2 v<acc1>.2d, v<ga4>.4s, v<gs5>.4s
    ssra v<acc1>.2d, v<acc0>.2d, #31
    sli v<paired_word9>.2d, v<acc1>.2d, #4
    adc x<middle5>, x<middle5>, xzr
    adds x<product3>, x<product3>, x<middle0>
    adcs x<product4>, x<product4>, x<middle1>
    adcs x<product5>, x<product5>, x<middle2>
    smull v<acc0>.2d, v<ga5>.2s, v<gb5>.2s
    ssra v<acc0>.2d, v<acc1>.2d, #30
    sli v<paired_word9>.2d, v<acc0>.2d, #34
    ushr v<paired_word10>.2d, v<acc0>.2d, #30
    adcs x<product6>, x<product6>, x<middle3>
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
    extr x<upper_block10>, x<upper_block10>, x<upper_block9>, #58
    extr x<upper_block9>, x<upper_block9>, x<upper_block8>, #58
    extr x<upper_block8>, x<upper_block8>, x<upper_block7>, #58
    extr x<upper_block7>, x<upper_block7>, x<upper_block6>, #58
    extr x<upper_block6>, x<upper_block6>, x<upper_block5>, #58
    extr x<upper_block5>, x<upper_block5>, x<upper_block4>, #58
    extr x<upper_block4>, x<upper_block4>, x<upper_block3>, #58
    extr x<upper_block3>, x<upper_block3>, x<upper_block2>, #58
    extr x<upper_block2>, x<upper_block2>, x<upper_block1>, #58
    extr x<upper_block1>, x<upper_block1>, x<upper_block0>, #58
    lsl x<upper_block0>, x<upper_block0>, #6
    extr x<fragment>, x<product6>, x<product5>, #9
    adds x<upper_block0>, x<upper_block0>, x<fragment>
    extr x<fragment>, x<product7>, x<product6>, #9
    adcs x<upper_block1>, x<upper_block1>, x<fragment>
    extr x<fragment>, x<product8>, x<product7>, #9
    adcs x<upper_block2>, x<upper_block2>, x<fragment>
    extr x<fragment>, x<product9>, x<product8>, #9
    adcs x<upper_block3>, x<upper_block3>, x<fragment>
    extr x<fragment>, x<product10>, x<product9>, #9
    adcs x<upper_block4>, x<upper_block4>, x<fragment>
    lsr x<fragment>, x<product10>, #9
    adcs x<upper_block5>, x<upper_block5>, x<fragment>
    adcs x<upper_block6>, x<upper_block6>, xzr
    adcs x<upper_block7>, x<upper_block7>, xzr
    adcs x<upper_block8>, x<upper_block8>, xzr
    adcs x<upper_block9>, x<upper_block9>, xzr
    adc x<upper_block10>, x<upper_block10>, xzr
    and x<product5>, x<product5>, #0x1ff
    umov x<lower_block2>, v8.d[0]
    umov x<lower_block3>, v9.d[0]
    umov x<lower_block4>, v10.d[0]
    umov x<lower_block5>, v11.d[0]
    lsl x<fragment>, x<product0>, #15
    adds x<lower_block5>, x<lower_block5>, x<fragment>
    umov x<lower_block6>, v<paired_word6>.d[0]
    extr x<fragment>, x<product1>, x<product0>, #49
    adcs x<lower_block6>, x<lower_block6>, x<fragment>
    umov x<lower_block7>, v<paired_word7>.d[0]
    extr x<fragment>, x<product2>, x<product1>, #49
    adcs x<lower_block7>, x<lower_block7>, x<fragment>
    umov x<lower_block8>, v<paired_word8>.d[0]
    extr x<fragment>, x<product3>, x<product2>, #49
    adcs x<lower_block8>, x<lower_block8>, x<fragment>
    umov x<lower_block9>, v<paired_word9>.d[0]
    extr x<fragment>, x<product4>, x<product3>, #49
    adcs x<lower_block9>, x<lower_block9>, x<fragment>
    umov x<lower_block10>, v<paired_word10>.d[0]
    extr x<fragment>, x<product5>, x<product4>, #49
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
    ldp x<native0>, x<native1>, [x1, #88] // @slothy:reads=[field_buffers]
    ldp x<native2>, x<native3>, [x1, #104] // @slothy:reads=[field_buffers]
    ldp x<native4>, x<native5>, [x1, #120] // @slothy:reads=[field_buffers]
    ldp x<native6>, x<native7>, [x1, #136] // @slothy:reads=[field_buffers]
    ldp x<native8>, x<native9>, [x1, #152] // @slothy:reads=[field_buffers]
    ldr x<native10>, [x1, #168] // @slothy:reads=[field_buffers]
    lsl x<mixed_lo>, x<native0>, #1
    extr x<mixed_hi>, x<native6>, x<native5>, #14
    and x<mixed_first>, x<mixed_hi>, #0xfffffffffffffffe
    fmov d<mixed_pair>, x<mixed_lo>
    ins v<mixed_pair>.d[1], x<mixed_first>
    ushr v<mixed_odd>.2d, v<mixed_pair>.2d, #30
    srshr v<mixed_even>.4s, v<mixed_pair>.4s, #1
    srshr v<mixed_odd>.4s, v<mixed_odd>.4s, #2
    uzp1 v<ga0>.4s, v<mixed_even>.4s, v<mixed_odd>.4s
    extr x<mixed_lo>, x<native1>, x<native0>, #60
    extr x<mixed_hi>, x<native7>, x<native6>, #11
    fmov d<mixed_pair>, x<mixed_lo>
    ins v<mixed_pair>.d[1], x<mixed_hi>
    ushr v<mixed_odd>.2d, v<mixed_pair>.2d, #30
    srshr v<mixed_even>.4s, v<mixed_pair>.4s, #1
    srshr v<mixed_odd>.4s, v<mixed_odd>.4s, #2
    uzp1 v<ga1>.4s, v<mixed_even>.4s, v<mixed_odd>.4s
    extr x<mixed_lo>, x<native2>, x<native1>, #57
    extr x<mixed_hi>, x<native8>, x<native7>, #8
    fmov d<mixed_pair>, x<mixed_lo>
    ins v<mixed_pair>.d[1], x<mixed_hi>
    ushr v<mixed_odd>.2d, v<mixed_pair>.2d, #30
    srshr v<mixed_even>.4s, v<mixed_pair>.4s, #1
    srshr v<mixed_odd>.4s, v<mixed_odd>.4s, #2
    uzp1 v<ga2>.4s, v<mixed_even>.4s, v<mixed_odd>.4s
    extr x<mixed_lo>, x<native3>, x<native2>, #54
    extr x<mixed_hi>, x<native9>, x<native8>, #5
    fmov d<mixed_pair>, x<mixed_lo>
    ins v<mixed_pair>.d[1], x<mixed_hi>
    ushr v<mixed_odd>.2d, v<mixed_pair>.2d, #30
    srshr v<mixed_even>.4s, v<mixed_pair>.4s, #1
    srshr v<mixed_odd>.4s, v<mixed_odd>.4s, #2
    uzp1 v<ga3>.4s, v<mixed_even>.4s, v<mixed_odd>.4s
    extr x<mixed_lo>, x<native4>, x<native3>, #51
    lsr x<mixed_hi>, x<native9>, #2
    fmov d<mixed_pair>, x<mixed_lo>
    ins v<mixed_pair>.d[1], x<mixed_hi>
    ushr v<mixed_odd>.2d, v<mixed_pair>.2d, #30
    srshr v<mixed_even>.4s, v<mixed_pair>.4s, #1
    srshr v<mixed_odd>.4s, v<mixed_odd>.4s, #2
    uzp1 v<ga4>.4s, v<mixed_even>.4s, v<mixed_odd>.4s
    extr x<mixed_lo>, x<native5>, x<native4>, #48
    and x<mixed_lo>, x<mixed_lo>, #0x7fffffff
    add x<mixed_lo>, x<mixed_lo>, #1
    lsr x<mixed_lo>, x<mixed_lo>, #1
    extr x<mixed_hi>, x<native10>, x<native9>, #63
    and x<mixed_hi>, x<mixed_hi>, #0xffffffff
    add x<mixed_hi>, x<mixed_hi>, #1
    lsr x<mixed_hi>, x<mixed_hi>, #1
    orr x<mixed_last>, x<mixed_lo>, x<mixed_hi>, lsl #32
    dup v<ga5>.2d, x<mixed_last>
    extr x<upper>, x<native6>, x<native5>, #15
    adds x<left_sum0>, x<native0>, x<upper>
    extr x<upper>, x<native7>, x<native6>, #15
    adcs x<left_sum1>, x<native1>, x<upper>
    extr x<upper>, x<native8>, x<native7>, #15
    adcs x<left_sum2>, x<native2>, x<upper>
    extr x<upper>, x<native9>, x<native8>, #15
    adcs x<left_sum3>, x<native3>, x<upper>
    extr x<upper>, x<native10>, x<native9>, #15
    adcs x<left_sum4>, x<native4>, x<upper>
    lsr x<upper>, x<native10>, #15
    and x<lower>, x<native5>, #0x7fff
    adc x<left_sum5>, x<lower>, x<upper>
    ldp x<native0>, x<native1>, [x2, #88] // @slothy:reads=[field_buffers]
    ldp x<native2>, x<native3>, [x2, #104] // @slothy:reads=[field_buffers]
    ldp x<native4>, x<native5>, [x2, #120] // @slothy:reads=[field_buffers]
    ldp x<native6>, x<native7>, [x2, #136] // @slothy:reads=[field_buffers]
    ldp x<native8>, x<native9>, [x2, #152] // @slothy:reads=[field_buffers]
    ldr x<native10>, [x2, #168] // @slothy:reads=[field_buffers]
    lsl x<mixed_lo>, x<native0>, #1
    extr x<mixed_hi>, x<native6>, x<native5>, #14
    and x<mixed_first>, x<mixed_hi>, #0xfffffffffffffffe
    fmov d<mixed_pair>, x<mixed_lo>
    ins v<mixed_pair>.d[1], x<mixed_first>
    ushr v<mixed_odd>.2d, v<mixed_pair>.2d, #30
    srshr v<mixed_even>.4s, v<mixed_pair>.4s, #1
    srshr v<mixed_odd>.4s, v<mixed_odd>.4s, #2
    uzp1 v<gb0>.4s, v<mixed_even>.4s, v<mixed_odd>.4s
    extr x<mixed_lo>, x<native1>, x<native0>, #60
    extr x<mixed_hi>, x<native7>, x<native6>, #11
    fmov d<mixed_pair>, x<mixed_lo>
    ins v<mixed_pair>.d[1], x<mixed_hi>
    ushr v<mixed_odd>.2d, v<mixed_pair>.2d, #30
    srshr v<mixed_even>.4s, v<mixed_pair>.4s, #1
    srshr v<mixed_odd>.4s, v<mixed_odd>.4s, #2
    uzp1 v<gb1>.4s, v<mixed_even>.4s, v<mixed_odd>.4s
    extr x<mixed_lo>, x<native2>, x<native1>, #57
    extr x<mixed_hi>, x<native8>, x<native7>, #8
    fmov d<mixed_pair>, x<mixed_lo>
    ins v<mixed_pair>.d[1], x<mixed_hi>
    ushr v<mixed_odd>.2d, v<mixed_pair>.2d, #30
    srshr v<mixed_even>.4s, v<mixed_pair>.4s, #1
    srshr v<mixed_odd>.4s, v<mixed_odd>.4s, #2
    uzp1 v<gb2>.4s, v<mixed_even>.4s, v<mixed_odd>.4s
    extr x<mixed_lo>, x<native3>, x<native2>, #54
    extr x<mixed_hi>, x<native9>, x<native8>, #5
    fmov d<mixed_pair>, x<mixed_lo>
    ins v<mixed_pair>.d[1], x<mixed_hi>
    ushr v<mixed_odd>.2d, v<mixed_pair>.2d, #30
    srshr v<mixed_even>.4s, v<mixed_pair>.4s, #1
    srshr v<mixed_odd>.4s, v<mixed_odd>.4s, #2
    uzp1 v<gb3>.4s, v<mixed_even>.4s, v<mixed_odd>.4s
    extr x<mixed_lo>, x<native4>, x<native3>, #51
    lsr x<mixed_hi>, x<native9>, #2
    fmov d<mixed_pair>, x<mixed_lo>
    ins v<mixed_pair>.d[1], x<mixed_hi>
    ushr v<mixed_odd>.2d, v<mixed_pair>.2d, #30
    srshr v<mixed_even>.4s, v<mixed_pair>.4s, #1
    srshr v<mixed_odd>.4s, v<mixed_odd>.4s, #2
    uzp1 v<gb4>.4s, v<mixed_even>.4s, v<mixed_odd>.4s
    extr x<mixed_lo>, x<native5>, x<native4>, #48
    and x<mixed_lo>, x<mixed_lo>, #0x7fffffff
    add x<mixed_lo>, x<mixed_lo>, #1
    lsr x<mixed_lo>, x<mixed_lo>, #1
    extr x<mixed_hi>, x<native10>, x<native9>, #63
    and x<mixed_hi>, x<mixed_hi>, #0xffffffff
    add x<mixed_hi>, x<mixed_hi>, #1
    lsr x<mixed_hi>, x<mixed_hi>, #1
    orr x<mixed_last>, x<mixed_lo>, x<mixed_hi>, lsl #32
    dup v<gb5>.2d, x<mixed_last>
    extr x<upper>, x<native6>, x<native5>, #15
    adds x<right_sum0>, x<native0>, x<upper>
    extr x<upper>, x<native7>, x<native6>, #15
    adcs x<right_sum1>, x<native1>, x<upper>
    extr x<upper>, x<native8>, x<native7>, #15
    adcs x<right_sum2>, x<native2>, x<upper>
    extr x<upper>, x<native9>, x<native8>, #15
    adcs x<right_sum3>, x<native3>, x<upper>
    extr x<upper>, x<native10>, x<native9>, #15
    adcs x<right_sum4>, x<native4>, x<upper>
    lsr x<upper>, x<native10>, #15
    and x<lower>, x<native5>, #0x7fff
    adc x<right_sum5>, x<lower>, x<upper>
    movi v6.16b, #0
    mov x<mixed_shift>, #0x100000001
    ins v6.d[1], x<mixed_shift>
    ext v<gs0>.16b, v<gb0>.16b, v<gb0>.16b, #8
    ushl v<gb0>.4s, v<gb0>.4s, v6.4s
    ext v<gs1>.16b, v<gb1>.16b, v<gb1>.16b, #8
    ushl v<gb1>.4s, v<gb1>.4s, v6.4s
    ext v<gs2>.16b, v<gb2>.16b, v<gb2>.16b, #8
    ushl v<gb2>.4s, v<gb2>.4s, v6.4s
    ext v<gs3>.16b, v<gb3>.16b, v<gb3>.16b, #8
    ushl v<gb3>.4s, v<gb3>.4s, v6.4s
    ext v<gs4>.16b, v<gb4>.16b, v<gb4>.16b, #8
    ushl v<gb4>.4s, v<gb4>.4s, v6.4s
    ext v<gs5>.16b, v<gb5>.16b, v<gb5>.16b, #8
    smull v<acc0>.2d, v<ga0>.2s, v<gb0>.2s
    orr v6.16b, v<acc0>.16b, v<acc0>.16b
    // Subtractive split at bit 192. Keep the absolute differences in registers.
    subs x<da0>, x<left_sum3>, x<left_sum0>
    smull2 v<acc1>.2d, v<ga0>.4s, v<gs0>.4s
    smlal v<acc1>.2d, v<ga0>.2s, v<gs0>.2s
    ssra v<acc1>.2d, v<acc0>.2d, #31
    sli v6.2d, v<acc1>.2d, #31
    sbcs x<da1>, x<left_sum4>, x<left_sum1>
    sbcs x<da2>, x<left_sum5>, x<left_sum2>
    csetm x<da_mask>, cc
    eor x<da0>, x<da0>, x<da_mask>
    smull v<acc0>.2d, v<ga1>.2s, v<gb0>.2s
    smlal2 v<acc0>.2d, v<ga0>.4s, v<gb0>.4s
    smlal v<acc0>.2d, v<ga0>.2s, v<gb1>.2s
    ssra v<acc0>.2d, v<acc1>.2d, #30
    sli v6.2d, v<acc0>.2d, #61
    ushr v7.2d, v<acc0>.2d, #3
    eor x<da1>, x<da1>, x<da_mask>
    eor x<da2>, x<da2>, x<da_mask>
    and x<da_bit>, x<da_mask>, #1
    adds x<da0>, x<da0>, x<da_bit>
    adcs x<da1>, x<da1>, xzr
    adc x<da2>, x<da2>, xzr
    smull2 v<acc1>.2d, v<ga1>.4s, v<gs0>.4s
    smlal v<acc1>.2d, v<ga1>.2s, v<gs0>.2s
    smlal2 v<acc1>.2d, v<ga0>.4s, v<gs1>.4s
    smlal v<acc1>.2d, v<ga0>.2s, v<gs1>.2s
    ssra v<acc1>.2d, v<acc0>.2d, #31
    sli v7.2d, v<acc1>.2d, #28
    subs x<db0>, x<right_sum3>, x<right_sum0>
    sbcs x<db1>, x<right_sum4>, x<right_sum1>
    sbcs x<db2>, x<right_sum5>, x<right_sum2>
    csetm x<db_mask>, cc
    eor x<db0>, x<db0>, x<db_mask>
    eor x<db1>, x<db1>, x<db_mask>
    smull v<acc0>.2d, v<ga2>.2s, v<gb0>.2s
    smlal2 v<acc0>.2d, v<ga1>.4s, v<gb0>.4s
    smlal v<acc0>.2d, v<ga1>.2s, v<gb1>.2s
    smlal2 v<acc0>.2d, v<ga0>.4s, v<gb1>.4s
    smlal v<acc0>.2d, v<ga0>.2s, v<gb2>.2s
    ssra v<acc0>.2d, v<acc1>.2d, #30
    sli v7.2d, v<acc0>.2d, #58
    ushr v8.2d, v<acc0>.2d, #6
    eor x<db2>, x<db2>, x<db_mask>
    and x<db_bit>, x<db_mask>, #1
    adds x<db0>, x<db0>, x<db_bit>
    adcs x<db1>, x<db1>, xzr
    adc x<db2>, x<db2>, xzr
    eon x<negative>, x<da_mask>, x<db_mask>

    // Low diagonal.
    smull2 v<acc1>.2d, v<ga2>.4s, v<gs0>.4s
    smlal v<acc1>.2d, v<ga2>.2s, v<gs0>.2s
    smlal2 v<acc1>.2d, v<ga1>.4s, v<gs1>.4s
    smlal v<acc1>.2d, v<ga1>.2s, v<gs1>.2s
    smlal2 v<acc1>.2d, v<ga0>.4s, v<gs2>.4s
    smlal v<acc1>.2d, v<ga0>.2s, v<gs2>.2s
    ssra v<acc1>.2d, v<acc0>.2d, #31
    sli v8.2d, v<acc1>.2d, #25

    // Product row 0, shifted by 0 bits.
    mul x<product0>, x<left_sum0>, x<right_sum0>
    umulh x<row_high0>, x<left_sum0>, x<right_sum0>
    mul x<product1>, x<left_sum0>, x<right_sum1>
    umulh x<row_high1>, x<left_sum0>, x<right_sum1>
    mul x<product2>, x<left_sum0>, x<right_sum2>
    umulh x<row_high2>, x<left_sum0>, x<right_sum2>
    smull v<acc0>.2d, v<ga3>.2s, v<gb0>.2s
    smlal2 v<acc0>.2d, v<ga2>.4s, v<gb0>.4s
    smlal v<acc0>.2d, v<ga2>.2s, v<gb1>.2s
    smlal2 v<acc0>.2d, v<ga1>.4s, v<gb1>.4s
    smlal v<acc0>.2d, v<ga1>.2s, v<gb2>.2s
    smlal2 v<acc0>.2d, v<ga0>.4s, v<gb2>.4s
    smlal v<acc0>.2d, v<ga0>.2s, v<gb3>.2s
    ssra v<acc0>.2d, v<acc1>.2d, #30
    sli v8.2d, v<acc0>.2d, #55
    ushr v9.2d, v<acc0>.2d, #9
    adds x<product1>, x<product1>, x<row_high0>
    adcs x<product2>, x<product2>, x<row_high1>
    adc x<product3>, x<row_high2>, xzr

    // Product row 1, shifted by 64 bits.
    mul x<row_low>, x<left_sum1>, x<right_sum0>
    umulh x<row_high0>, x<left_sum1>, x<right_sum0>
    adds x<product1>, x<product1>, x<row_low>
    mul x<row_low>, x<left_sum1>, x<right_sum1>
    umulh x<row_high1>, x<left_sum1>, x<right_sum1>
    smull2 v<acc1>.2d, v<ga3>.4s, v<gs0>.4s
    smlal v<acc1>.2d, v<ga3>.2s, v<gs0>.2s
    smlal2 v<acc1>.2d, v<ga2>.4s, v<gs1>.4s
    smlal v<acc1>.2d, v<ga2>.2s, v<gs1>.2s
    smlal2 v<acc1>.2d, v<ga1>.4s, v<gs2>.4s
    smlal v<acc1>.2d, v<ga1>.2s, v<gs2>.2s
    smlal2 v<acc1>.2d, v<ga0>.4s, v<gs3>.4s
    smlal v<acc1>.2d, v<ga0>.2s, v<gs3>.2s
    ssra v<acc1>.2d, v<acc0>.2d, #31
    sli v9.2d, v<acc1>.2d, #22
    adcs x<product2>, x<product2>, x<row_low>
    mul x<row_low>, x<left_sum1>, x<right_sum2>
    umulh x<row_high2>, x<left_sum1>, x<right_sum2>
    adcs x<product3>, x<product3>, x<row_low>
    adc x<product4>, xzr, xzr
    adds x<product2>, x<product2>, x<row_high0>
    adcs x<product3>, x<product3>, x<row_high1>
    adc x<product4>, x<product4>, x<row_high2>

    // Product row 2, shifted by 128 bits.
    smull v<acc0>.2d, v<ga4>.2s, v<gb0>.2s
    smlal2 v<acc0>.2d, v<ga3>.4s, v<gb0>.4s
    smlal v<acc0>.2d, v<ga3>.2s, v<gb1>.2s
    smlal2 v<acc0>.2d, v<ga2>.4s, v<gb1>.4s
    smlal v<acc0>.2d, v<ga2>.2s, v<gb2>.2s
    smlal2 v<acc0>.2d, v<ga1>.4s, v<gb2>.4s
    smlal v<acc0>.2d, v<ga1>.2s, v<gb3>.2s
    smlal2 v<acc0>.2d, v<ga0>.4s, v<gb3>.4s
    smlal v<acc0>.2d, v<ga0>.2s, v<gb4>.2s
    ssra v<acc0>.2d, v<acc1>.2d, #30
    sli v9.2d, v<acc0>.2d, #52
    ushr v10.2d, v<acc0>.2d, #12
    mul x<row_low>, x<left_sum2>, x<right_sum0>
    umulh x<row_high0>, x<left_sum2>, x<right_sum0>
    adds x<product2>, x<product2>, x<row_low>
    mul x<row_low>, x<left_sum2>, x<right_sum1>
    umulh x<row_high1>, x<left_sum2>, x<right_sum1>
    adcs x<product3>, x<product3>, x<row_low>
    mul x<row_low>, x<left_sum2>, x<right_sum2>
    umulh x<row_high2>, x<left_sum2>, x<right_sum2>
    adcs x<product4>, x<product4>, x<row_low>
    adc x<product5>, xzr, xzr
    adds x<product3>, x<product3>, x<row_high0>
    adcs x<product4>, x<product4>, x<row_high1>
    smull2 v<acc1>.2d, v<ga4>.4s, v<gs0>.4s
    smlal v<acc1>.2d, v<ga4>.2s, v<gs0>.2s
    smlal2 v<acc1>.2d, v<ga3>.4s, v<gs1>.4s
    smlal v<acc1>.2d, v<ga3>.2s, v<gs1>.2s
    smlal2 v<acc1>.2d, v<ga2>.4s, v<gs2>.4s
    smlal v<acc1>.2d, v<ga2>.2s, v<gs2>.2s
    smlal2 v<acc1>.2d, v<ga1>.4s, v<gs3>.4s
    smlal v<acc1>.2d, v<ga1>.2s, v<gs3>.2s
    smlal2 v<acc1>.2d, v<ga0>.4s, v<gs4>.4s
    smlal v<acc1>.2d, v<ga0>.2s, v<gs4>.2s
    ssra v<acc1>.2d, v<acc0>.2d, #31
    sli v10.2d, v<acc1>.2d, #19
    adc x<product5>, x<product5>, x<row_high2>


    // Product row 0, shifted by 0 bits.
    mul x<product6>, x<left_sum3>, x<right_sum3>
    umulh x<row_high0>, x<left_sum3>, x<right_sum3>
    mul x<product7>, x<left_sum3>, x<right_sum4>
    umulh x<row_high1>, x<left_sum3>, x<right_sum4>
    adds x<product7>, x<product7>, x<row_high0>
    adc x<product8>, x<row_high1>, xzr

    // Product row 1, shifted by 64 bits.
    smull v<acc0>.2d, v<ga5>.2s, v<gb0>.2s
    ssra v<acc0>.2d, v<acc1>.2d, #30
    smlal2 v<acc0>.2d, v<ga4>.4s, v<gb0>.4s
    smlal v<acc0>.2d, v<ga4>.2s, v<gb1>.2s
    smlal2 v<acc0>.2d, v<ga3>.4s, v<gb1>.4s
    smlal v<acc0>.2d, v<ga3>.2s, v<gb2>.2s
    sshr v<acc1>.2d, v<acc0>.2d, #31
    shl v<acc0>.2d, v<acc0>.2d, #33
    ushr v<acc0>.2d, v<acc0>.2d, #33
    smlal2 v<acc0>.2d, v<ga2>.4s, v<gb2>.4s
    smlal v<acc0>.2d, v<ga2>.2s, v<gb3>.2s
    smlal2 v<acc0>.2d, v<ga1>.4s, v<gb3>.4s
    smlal v<acc0>.2d, v<ga1>.2s, v<gb4>.2s
    smlal2 v<acc0>.2d, v<ga0>.4s, v<gb4>.4s
    smlal v<acc0>.2d, v<ga0>.2s, v<gb5>.2s
    sli v10.2d, v<acc0>.2d, #49
    ushr v11.2d, v<acc0>.2d, #15
    mul x<row_low>, x<left_sum4>, x<right_sum3>
    umulh x<row_high0>, x<left_sum4>, x<right_sum3>
    adds x<product7>, x<product7>, x<row_low>
    mul x<row_low>, x<left_sum4>, x<right_sum4>
    umulh x<row_high1>, x<left_sum4>, x<right_sum4>
    adcs x<product8>, x<product8>, x<row_low>
    adc x<product9>, xzr, xzr
    adds x<product8>, x<product8>, x<row_high0>
    adc x<product9>, x<product9>, x<row_high1>
    mul x<fringe0>, x<left_sum3>, x<right_sum5>
    umulh x<small0>, x<left_sum3>, x<right_sum5>
    mul x<fringe1>, x<left_sum4>, x<right_sum5>
    umulh x<upper>, x<left_sum4>, x<right_sum5>
    adds x<product8>, x<product8>, x<fringe0>
    adcs x<product9>, x<product9>, x<fringe1>
    adc x<product10>, x<upper>, xzr
    mul x<fringe0>, x<right_sum3>, x<left_sum5>
    smlal v<acc1>.2d, v<ga5>.2s, v<gs0>.2s
    smlal2 v<acc1>.2d, v<ga4>.4s, v<gs1>.4s
    smlal v<acc1>.2d, v<ga4>.2s, v<gs1>.2s
    smlal2 v<acc1>.2d, v<ga3>.4s, v<gs2>.4s
    smlal v<acc1>.2d, v<ga3>.2s, v<gs2>.2s
    smlal2 v<acc1>.2d, v<ga2>.4s, v<gs3>.4s
    smlal v<acc1>.2d, v<ga2>.2s, v<gs3>.2s
    smlal2 v<acc1>.2d, v<ga1>.4s, v<gs4>.4s
    smlal v<acc1>.2d, v<ga1>.2s, v<gs4>.2s
    smlal2 v<acc1>.2d, v<ga0>.4s, v<gs5>.4s
    ssra v<acc1>.2d, v<acc0>.2d, #31
    sli v11.2d, v<acc1>.2d, #16
    umulh x<small1>, x<right_sum3>, x<left_sum5>
    mul x<fringe1>, x<right_sum4>, x<left_sum5>
    umulh x<upper>, x<right_sum4>, x<left_sum5>
    adds x<product8>, x<product8>, x<fringe0>
    adcs x<product9>, x<product9>, x<fringe1>
    adc x<product10>, x<upper>, x<product10>
    madd x<product10>, x<left_sum5>, x<right_sum5>, x<product10>
    add x<small>, x<small0>, x<small1>
    adds x<product9>, x<product9>, x<small>
    adc x<product10>, x<product10>, xzr
    // Absolute difference product.

    smull v<acc0>.2d, v<ga5>.2s, v<gb1>.2s
    smlal2 v<acc0>.2d, v<ga4>.4s, v<gb1>.4s
    smlal v<acc0>.2d, v<ga4>.2s, v<gb2>.2s
    smlal2 v<acc0>.2d, v<ga3>.4s, v<gb2>.4s
    smlal v<acc0>.2d, v<ga3>.2s, v<gb3>.2s
    smlal2 v<acc0>.2d, v<ga2>.4s, v<gb3>.4s
    smlal v<acc0>.2d, v<ga2>.2s, v<gb4>.2s
    smlal2 v<acc0>.2d, v<ga1>.4s, v<gb4>.4s
    smlal v<acc0>.2d, v<ga1>.2s, v<gb5>.2s
    ssra v<acc0>.2d, v<acc1>.2d, #30
    sli v11.2d, v<acc0>.2d, #46
    ushr v<paired_word6>.2d, v<acc0>.2d, #18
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
    smull v<acc1>.2d, v<ga5>.2s, v<gs1>.2s
    smlal2 v<acc1>.2d, v<ga4>.4s, v<gs2>.4s
    smlal v<acc1>.2d, v<ga4>.2s, v<gs2>.2s
    smlal2 v<acc1>.2d, v<ga3>.4s, v<gs3>.4s
    smlal v<acc1>.2d, v<ga3>.2s, v<gs3>.2s
    smlal2 v<acc1>.2d, v<ga2>.4s, v<gs4>.4s
    smlal v<acc1>.2d, v<ga2>.2s, v<gs4>.2s
    smlal2 v<acc1>.2d, v<ga1>.4s, v<gs5>.4s
    ssra v<acc1>.2d, v<acc0>.2d, #31
    sli v<paired_word6>.2d, v<acc1>.2d, #13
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
    smull v<acc0>.2d, v<ga5>.2s, v<gb2>.2s
    smlal2 v<acc0>.2d, v<ga4>.4s, v<gb2>.4s
    smlal v<acc0>.2d, v<ga4>.2s, v<gb3>.2s
    smlal2 v<acc0>.2d, v<ga3>.4s, v<gb3>.4s
    smlal v<acc0>.2d, v<ga3>.2s, v<gb4>.2s
    smlal2 v<acc0>.2d, v<ga2>.4s, v<gb4>.4s
    smlal v<acc0>.2d, v<ga2>.2s, v<gb5>.2s
    ssra v<acc0>.2d, v<acc1>.2d, #30
    sli v<paired_word6>.2d, v<acc0>.2d, #43
    ushr v<paired_word7>.2d, v<acc0>.2d, #21
    adds x<middle2>, x<middle2>, x<row_high0>
    adcs x<middle3>, x<middle3>, x<row_high1>
    adc x<middle4>, x<middle4>, x<row_high2>

    // Product row 2, shifted by 128 bits.
    mul x<row_low>, x<da2>, x<db0>
    umulh x<row_high0>, x<da2>, x<db0>
    adds x<middle2>, x<middle2>, x<row_low>
    mul x<row_low>, x<da2>, x<db1>
    umulh x<row_high1>, x<da2>, x<db1>
    smull v<acc1>.2d, v<ga5>.2s, v<gs2>.2s
    smlal2 v<acc1>.2d, v<ga4>.4s, v<gs3>.4s
    smlal v<acc1>.2d, v<ga4>.2s, v<gs3>.2s
    smlal2 v<acc1>.2d, v<ga3>.4s, v<gs4>.4s
    smlal v<acc1>.2d, v<ga3>.2s, v<gs4>.2s
    smlal2 v<acc1>.2d, v<ga2>.4s, v<gs5>.4s
    ssra v<acc1>.2d, v<acc0>.2d, #31
    sli v<paired_word7>.2d, v<acc1>.2d, #10
    adcs x<middle3>, x<middle3>, x<row_low>
    mul x<row_low>, x<da2>, x<db2>
    umulh x<row_high2>, x<da2>, x<db2>
    adcs x<middle4>, x<middle4>, x<row_low>
    adc x<middle5>, xzr, xzr
    adds x<middle3>, x<middle3>, x<row_high0>
    adcs x<middle4>, x<middle4>, x<row_high1>
    adc x<middle5>, x<middle5>, x<row_high2>
    smull v<acc0>.2d, v<ga5>.2s, v<gb3>.2s
    smlal2 v<acc0>.2d, v<ga4>.4s, v<gb3>.4s
    smlal v<acc0>.2d, v<ga4>.2s, v<gb4>.2s
    smlal2 v<acc0>.2d, v<ga3>.4s, v<gb4>.4s
    smlal v<acc0>.2d, v<ga3>.2s, v<gb5>.2s
    ssra v<acc0>.2d, v<acc1>.2d, #30
    sli v<paired_word7>.2d, v<acc0>.2d, #40
    ushr v<paired_word8>.2d, v<acc0>.2d, #24

    // Merge the diagonals and signed difference into the middle 384-bit coefficient.
    eor x<middle0>, x<middle0>, x<negative>
    eor x<middle1>, x<middle1>, x<negative>
    eor x<middle2>, x<middle2>, x<negative>
    eor x<middle3>, x<middle3>, x<negative>
    eor x<middle4>, x<middle4>, x<negative>
    eor x<middle5>, x<middle5>, x<negative>
    smull v<acc1>.2d, v<ga5>.2s, v<gs3>.2s
    smlal2 v<acc1>.2d, v<ga4>.4s, v<gs4>.4s
    smlal v<acc1>.2d, v<ga4>.2s, v<gs4>.2s
    smlal2 v<acc1>.2d, v<ga3>.4s, v<gs5>.4s
    ssra v<acc1>.2d, v<acc0>.2d, #31
    sli v<paired_word8>.2d, v<acc1>.2d, #7
    cmp x<negative>, #1
    adcs x<middle0>, x<middle0>, x<product0>
    adcs x<middle1>, x<middle1>, x<product1>
    adcs x<middle2>, x<middle2>, x<product2>
    adcs x<middle3>, x<middle3>, x<product3>
    adcs x<middle4>, x<middle4>, x<product4>
    smull v<acc0>.2d, v<ga5>.2s, v<gb4>.2s
    smlal2 v<acc0>.2d, v<ga4>.4s, v<gb4>.4s
    smlal v<acc0>.2d, v<ga4>.2s, v<gb5>.2s
    ssra v<acc0>.2d, v<acc1>.2d, #30
    sli v<paired_word8>.2d, v<acc0>.2d, #37
    ushr v<paired_word9>.2d, v<acc0>.2d, #27
    adc x<middle5>, x<middle5>, x<product5>
    adds x<middle0>, x<middle0>, x<product6>
    adcs x<middle1>, x<middle1>, x<product7>
    adcs x<middle2>, x<middle2>, x<product8>
    adcs x<middle3>, x<middle3>, x<product9>
    adcs x<middle4>, x<middle4>, x<product10>
    smull v<acc1>.2d, v<ga5>.2s, v<gs4>.2s
    smlal2 v<acc1>.2d, v<ga4>.4s, v<gs5>.4s
    ssra v<acc1>.2d, v<acc0>.2d, #31
    sli v<paired_word9>.2d, v<acc1>.2d, #4
    adc x<middle5>, x<middle5>, xzr
    adds x<product3>, x<product3>, x<middle0>
    adcs x<product4>, x<product4>, x<middle1>
    adcs x<product5>, x<product5>, x<middle2>
    smull v<acc0>.2d, v<ga5>.2s, v<gb5>.2s
    ssra v<acc0>.2d, v<acc1>.2d, #30
    sli v<paired_word9>.2d, v<acc0>.2d, #34
    ushr v<paired_word10>.2d, v<acc0>.2d, #30
    adcs x<product6>, x<product6>, x<middle3>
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
    extr x<upper_block10>, x<upper_block10>, x<upper_block9>, #58
    extr x<upper_block9>, x<upper_block9>, x<upper_block8>, #58
    extr x<upper_block8>, x<upper_block8>, x<upper_block7>, #58
    extr x<upper_block7>, x<upper_block7>, x<upper_block6>, #58
    extr x<upper_block6>, x<upper_block6>, x<upper_block5>, #58
    extr x<upper_block5>, x<upper_block5>, x<upper_block4>, #58
    extr x<upper_block4>, x<upper_block4>, x<upper_block3>, #58
    extr x<upper_block3>, x<upper_block3>, x<upper_block2>, #58
    extr x<upper_block2>, x<upper_block2>, x<upper_block1>, #58
    extr x<upper_block1>, x<upper_block1>, x<upper_block0>, #58
    lsl x<upper_block0>, x<upper_block0>, #6
    extr x<fragment>, x<product6>, x<product5>, #9
    adds x<upper_block0>, x<upper_block0>, x<fragment>
    extr x<fragment>, x<product7>, x<product6>, #9
    adcs x<upper_block1>, x<upper_block1>, x<fragment>
    extr x<fragment>, x<product8>, x<product7>, #9
    adcs x<upper_block2>, x<upper_block2>, x<fragment>
    extr x<fragment>, x<product9>, x<product8>, #9
    adcs x<upper_block3>, x<upper_block3>, x<fragment>
    extr x<fragment>, x<product10>, x<product9>, #9
    adcs x<upper_block4>, x<upper_block4>, x<fragment>
    lsr x<fragment>, x<product10>, #9
    adcs x<upper_block5>, x<upper_block5>, x<fragment>
    adcs x<upper_block6>, x<upper_block6>, xzr
    adcs x<upper_block7>, x<upper_block7>, xzr
    adcs x<upper_block8>, x<upper_block8>, xzr
    adcs x<upper_block9>, x<upper_block9>, xzr
    adc x<upper_block10>, x<upper_block10>, xzr
    and x<product5>, x<product5>, #0x1ff
    umov x<lower_block2>, v8.d[0]
    umov x<lower_block3>, v9.d[0]
    umov x<lower_block4>, v10.d[0]
    umov x<lower_block5>, v11.d[0]
    lsl x<fragment>, x<product0>, #15
    adds x<lower_block5>, x<lower_block5>, x<fragment>
    umov x<lower_block6>, v<paired_word6>.d[0]
    extr x<fragment>, x<product1>, x<product0>, #49
    adcs x<lower_block6>, x<lower_block6>, x<fragment>
    umov x<lower_block7>, v<paired_word7>.d[0]
    extr x<fragment>, x<product2>, x<product1>, #49
    adcs x<lower_block7>, x<lower_block7>, x<fragment>
    umov x<lower_block8>, v<paired_word8>.d[0]
    extr x<fragment>, x<product3>, x<product2>, #49
    adcs x<lower_block8>, x<lower_block8>, x<fragment>
    umov x<lower_block9>, v<paired_word9>.d[0]
    extr x<fragment>, x<product4>, x<product3>, #49
    adcs x<lower_block9>, x<lower_block9>, x<fragment>
    umov x<lower_block10>, v<paired_word10>.d[0]
    extr x<fragment>, x<product5>, x<product4>, #49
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
    umov x<cached0>, v0.d[0]
    adds x<sum_word>, x<cached0>, x<fold0>
    fmov d6, x<sum_word>
    umov x<cached0>, v0.d[1]
    adcs x<sum_word>, x<cached0>, x<fold1>
    ins v6.d[1], x<sum_word>
    umov x<cached0>, v1.d[0]
    adcs x<sum_word>, x<cached0>, x<fold2>
    fmov d7, x<sum_word>
    umov x<cached0>, v1.d[1]
    adcs x<sum_word>, x<cached0>, x<fold3>
    ins v7.d[1], x<sum_word>
    umov x<cached0>, v2.d[0]
    adcs x<sum_word>, x<cached0>, x<fold4>
    fmov d8, x<sum_word>
    umov x<cached0>, v2.d[1]
    adcs x<sum_word>, x<cached0>, x<fold5>
    ins v8.d[1], x<sum_word>
    umov x<cached0>, v3.d[0]
    adcs x<sum_word>, x<cached0>, x<fold6>
    fmov d9, x<sum_word>
    umov x<cached0>, v3.d[1]
    adcs x<sum_word>, x<cached0>, x<fold7>
    ins v9.d[1], x<sum_word>
    umov x<cached0>, v4.d[0]
    adcs x<sum_word>, x<cached0>, x<fold8>
    fmov d10, x<sum_word>
    umov x<cached0>, v4.d[1]
    adcs x<sum_word>, x<cached0>, x<fold9>
    ins v10.d[1], x<sum_word>
    umov x<cached0>, v5.d[0]
    adc x<sum_word>, x<cached0>, x<fold10>
    dup v11.2d, x<sum_word>
    umov x<cached0>, v0.d[0]
    subs x<fold0>, x<cached0>, x<fold0>
    umov x<cached0>, v0.d[1]
    sbcs x<fold1>, x<cached0>, x<fold1>
    umov x<cached0>, v1.d[0]
    sbcs x<fold2>, x<cached0>, x<fold2>
    umov x<cached0>, v1.d[1]
    sbcs x<fold3>, x<cached0>, x<fold3>
    umov x<cached0>, v2.d[0]
    sbcs x<fold4>, x<cached0>, x<fold4>
    umov x<cached0>, v2.d[1]
    sbcs x<fold5>, x<cached0>, x<fold5>
    umov x<cached0>, v3.d[0]
    sbcs x<fold6>, x<cached0>, x<fold6>
    umov x<cached0>, v3.d[1]
    sbcs x<fold7>, x<cached0>, x<fold7>
    umov x<cached0>, v4.d[0]
    sbcs x<fold8>, x<cached0>, x<fold8>
    umov x<cached0>, v4.d[1]
    sbcs x<fold9>, x<cached0>, x<fold9>
    umov x<cached0>, v5.d[0]
    sbcs x<fold10>, x<cached0>, x<fold10>
    and x<r>, x<fold0>, #0xffffffffff
    add x<r>, x<r>, x<r>, lsl #4
    lsl x<injection>, x<r>, #48
    lsr x<top>, x<r>, #16
    mov x<k>, #0x11000000
    csetm x<sign>, cc
    and x<signed_k>, x<sign>, x<k>
    add x<top>, x<top>, x<sign>
    add x<top>, x<top>, x<signed_k>
    extr x<residue0>, x<fold1>, x<fold0>, #40
    adcs x<residue0>, x<residue0>, xzr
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
    orr v0.16b, v6.16b, v6.16b
    orr v1.16b, v7.16b, v7.16b
    orr v2.16b, v8.16b, v8.16b
    orr v3.16b, v9.16b, v9.16b
    orr v4.16b, v10.16b, v10.16b
    orr v5.16b, v11.16b, v11.16b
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
    lsl x<mixed_lo>, x<native0>, #1
    extr x<mixed_hi>, x<native6>, x<native5>, #14
    and x<mixed_first>, x<mixed_hi>, #0xfffffffffffffffe
    fmov d<mixed_pair>, x<mixed_lo>
    ins v<mixed_pair>.d[1], x<mixed_first>
    ushr v<mixed_odd>.2d, v<mixed_pair>.2d, #30
    srshr v<mixed_even>.4s, v<mixed_pair>.4s, #1
    srshr v<mixed_odd>.4s, v<mixed_odd>.4s, #2
    uzp1 v<ga0>.4s, v<mixed_even>.4s, v<mixed_odd>.4s
    extr x<mixed_lo>, x<native1>, x<native0>, #60
    extr x<mixed_hi>, x<native7>, x<native6>, #11
    fmov d<mixed_pair>, x<mixed_lo>
    ins v<mixed_pair>.d[1], x<mixed_hi>
    ushr v<mixed_odd>.2d, v<mixed_pair>.2d, #30
    srshr v<mixed_even>.4s, v<mixed_pair>.4s, #1
    srshr v<mixed_odd>.4s, v<mixed_odd>.4s, #2
    uzp1 v<ga1>.4s, v<mixed_even>.4s, v<mixed_odd>.4s
    extr x<mixed_lo>, x<native2>, x<native1>, #57
    extr x<mixed_hi>, x<native8>, x<native7>, #8
    fmov d<mixed_pair>, x<mixed_lo>
    ins v<mixed_pair>.d[1], x<mixed_hi>
    ushr v<mixed_odd>.2d, v<mixed_pair>.2d, #30
    srshr v<mixed_even>.4s, v<mixed_pair>.4s, #1
    srshr v<mixed_odd>.4s, v<mixed_odd>.4s, #2
    uzp1 v<ga2>.4s, v<mixed_even>.4s, v<mixed_odd>.4s
    extr x<mixed_lo>, x<native3>, x<native2>, #54
    extr x<mixed_hi>, x<native9>, x<native8>, #5
    fmov d<mixed_pair>, x<mixed_lo>
    ins v<mixed_pair>.d[1], x<mixed_hi>
    ushr v<mixed_odd>.2d, v<mixed_pair>.2d, #30
    srshr v<mixed_even>.4s, v<mixed_pair>.4s, #1
    srshr v<mixed_odd>.4s, v<mixed_odd>.4s, #2
    uzp1 v<ga3>.4s, v<mixed_even>.4s, v<mixed_odd>.4s
    extr x<mixed_lo>, x<native4>, x<native3>, #51
    lsr x<mixed_hi>, x<native9>, #2
    fmov d<mixed_pair>, x<mixed_lo>
    ins v<mixed_pair>.d[1], x<mixed_hi>
    ushr v<mixed_odd>.2d, v<mixed_pair>.2d, #30
    srshr v<mixed_even>.4s, v<mixed_pair>.4s, #1
    srshr v<mixed_odd>.4s, v<mixed_odd>.4s, #2
    uzp1 v<ga4>.4s, v<mixed_even>.4s, v<mixed_odd>.4s
    extr x<mixed_lo>, x<native5>, x<native4>, #48
    and x<mixed_lo>, x<mixed_lo>, #0x7fffffff
    add x<mixed_lo>, x<mixed_lo>, #1
    lsr x<mixed_lo>, x<mixed_lo>, #1
    extr x<mixed_hi>, x<native10>, x<native9>, #63
    and x<mixed_hi>, x<mixed_hi>, #0xffffffff
    add x<mixed_hi>, x<mixed_hi>, #1
    lsr x<mixed_hi>, x<mixed_hi>, #1
    orr x<mixed_last>, x<mixed_lo>, x<mixed_hi>, lsl #32
    dup v<ga5>.2d, x<mixed_last>
    extr x<upper>, x<native6>, x<native5>, #15
    adds x<left_sum0>, x<native0>, x<upper>
    extr x<upper>, x<native7>, x<native6>, #15
    adcs x<left_sum1>, x<native1>, x<upper>
    extr x<upper>, x<native8>, x<native7>, #15
    adcs x<left_sum2>, x<native2>, x<upper>
    extr x<upper>, x<native9>, x<native8>, #15
    adcs x<left_sum3>, x<native3>, x<upper>
    extr x<upper>, x<native10>, x<native9>, #15
    adcs x<left_sum4>, x<native4>, x<upper>
    lsr x<upper>, x<native10>, #15
    and x<lower>, x<native5>, #0x7fff
    adc x<left_sum5>, x<lower>, x<upper>
    ldp x<block_a0>, x<block_a1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x2, #88] // @slothy:reads=[field_buffers]
    adds x<native0>, x<block_a0>, x<block_b0>
    adcs x<native1>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x2, #104] // @slothy:reads=[field_buffers]
    adcs x<native2>, x<block_a0>, x<block_b0>
    adcs x<native3>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x2, #32] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x2, #120] // @slothy:reads=[field_buffers]
    adcs x<native4>, x<block_a0>, x<block_b0>
    adcs x<native5>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x2, #48] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x2, #136] // @slothy:reads=[field_buffers]
    adcs x<native6>, x<block_a0>, x<block_b0>
    adcs x<native7>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x2, #64] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x2, #152] // @slothy:reads=[field_buffers]
    adcs x<native8>, x<block_a0>, x<block_b0>
    adcs x<native9>, x<block_a1>, x<block_b1>
    ldr x<block_a0>, [x2, #80] // @slothy:reads=[field_buffers]
    ldr x<block_b0>, [x2, #168] // @slothy:reads=[field_buffers]
    adc x<native10>, x<block_a0>, x<block_b0>
    lsl x<mixed_lo>, x<native0>, #1
    extr x<mixed_hi>, x<native6>, x<native5>, #14
    and x<mixed_first>, x<mixed_hi>, #0xfffffffffffffffe
    fmov d<mixed_pair>, x<mixed_lo>
    ins v<mixed_pair>.d[1], x<mixed_first>
    ushr v<mixed_odd>.2d, v<mixed_pair>.2d, #30
    srshr v<mixed_even>.4s, v<mixed_pair>.4s, #1
    srshr v<mixed_odd>.4s, v<mixed_odd>.4s, #2
    uzp1 v<gb0>.4s, v<mixed_even>.4s, v<mixed_odd>.4s
    extr x<mixed_lo>, x<native1>, x<native0>, #60
    extr x<mixed_hi>, x<native7>, x<native6>, #11
    fmov d<mixed_pair>, x<mixed_lo>
    ins v<mixed_pair>.d[1], x<mixed_hi>
    ushr v<mixed_odd>.2d, v<mixed_pair>.2d, #30
    srshr v<mixed_even>.4s, v<mixed_pair>.4s, #1
    srshr v<mixed_odd>.4s, v<mixed_odd>.4s, #2
    uzp1 v<gb1>.4s, v<mixed_even>.4s, v<mixed_odd>.4s
    extr x<mixed_lo>, x<native2>, x<native1>, #57
    extr x<mixed_hi>, x<native8>, x<native7>, #8
    fmov d<mixed_pair>, x<mixed_lo>
    ins v<mixed_pair>.d[1], x<mixed_hi>
    ushr v<mixed_odd>.2d, v<mixed_pair>.2d, #30
    srshr v<mixed_even>.4s, v<mixed_pair>.4s, #1
    srshr v<mixed_odd>.4s, v<mixed_odd>.4s, #2
    uzp1 v<gb2>.4s, v<mixed_even>.4s, v<mixed_odd>.4s
    extr x<mixed_lo>, x<native3>, x<native2>, #54
    extr x<mixed_hi>, x<native9>, x<native8>, #5
    fmov d<mixed_pair>, x<mixed_lo>
    ins v<mixed_pair>.d[1], x<mixed_hi>
    ushr v<mixed_odd>.2d, v<mixed_pair>.2d, #30
    srshr v<mixed_even>.4s, v<mixed_pair>.4s, #1
    srshr v<mixed_odd>.4s, v<mixed_odd>.4s, #2
    uzp1 v<gb3>.4s, v<mixed_even>.4s, v<mixed_odd>.4s
    extr x<mixed_lo>, x<native4>, x<native3>, #51
    lsr x<mixed_hi>, x<native9>, #2
    fmov d<mixed_pair>, x<mixed_lo>
    ins v<mixed_pair>.d[1], x<mixed_hi>
    ushr v<mixed_odd>.2d, v<mixed_pair>.2d, #30
    srshr v<mixed_even>.4s, v<mixed_pair>.4s, #1
    srshr v<mixed_odd>.4s, v<mixed_odd>.4s, #2
    uzp1 v<gb4>.4s, v<mixed_even>.4s, v<mixed_odd>.4s
    extr x<mixed_lo>, x<native5>, x<native4>, #48
    and x<mixed_lo>, x<mixed_lo>, #0x7fffffff
    add x<mixed_lo>, x<mixed_lo>, #1
    lsr x<mixed_lo>, x<mixed_lo>, #1
    extr x<mixed_hi>, x<native10>, x<native9>, #63
    and x<mixed_hi>, x<mixed_hi>, #0xffffffff
    add x<mixed_hi>, x<mixed_hi>, #1
    lsr x<mixed_hi>, x<mixed_hi>, #1
    orr x<mixed_last>, x<mixed_lo>, x<mixed_hi>, lsl #32
    dup v<gb5>.2d, x<mixed_last>
    extr x<upper>, x<native6>, x<native5>, #15
    adds x<right_sum0>, x<native0>, x<upper>
    extr x<upper>, x<native7>, x<native6>, #15
    adcs x<right_sum1>, x<native1>, x<upper>
    extr x<upper>, x<native8>, x<native7>, #15
    adcs x<right_sum2>, x<native2>, x<upper>
    extr x<upper>, x<native9>, x<native8>, #15
    adcs x<right_sum3>, x<native3>, x<upper>
    extr x<upper>, x<native10>, x<native9>, #15
    adcs x<right_sum4>, x<native4>, x<upper>
    lsr x<upper>, x<native10>, #15
    and x<lower>, x<native5>, #0x7fff
    adc x<right_sum5>, x<lower>, x<upper>
    str q6, [x0, #0] // @slothy:writes=[field_buffers]
    str q7, [x0, #16] // @slothy:writes=[field_buffers]
    str q8, [x0, #32] // @slothy:writes=[field_buffers]
    str q9, [x0, #48] // @slothy:writes=[field_buffers]
    str q10, [x0, #64] // @slothy:writes=[field_buffers]
    umov x<last_real>, v11.d[0]
    str x<last_real>, [x0, #80] // @slothy:writes=[field_buffers]
    movi v6.16b, #0
    mov x<mixed_shift>, #0x100000001
    ins v6.d[1], x<mixed_shift>
    ext v<gs0>.16b, v<gb0>.16b, v<gb0>.16b, #8
    ushl v<gb0>.4s, v<gb0>.4s, v6.4s
    ext v<gs1>.16b, v<gb1>.16b, v<gb1>.16b, #8
    ushl v<gb1>.4s, v<gb1>.4s, v6.4s
    ext v<gs2>.16b, v<gb2>.16b, v<gb2>.16b, #8
    ushl v<gb2>.4s, v<gb2>.4s, v6.4s
    ext v<gs3>.16b, v<gb3>.16b, v<gb3>.16b, #8
    ushl v<gb3>.4s, v<gb3>.4s, v6.4s
    ext v<gs4>.16b, v<gb4>.16b, v<gb4>.16b, #8
    ushl v<gb4>.4s, v<gb4>.4s, v6.4s
    ext v<gs5>.16b, v<gb5>.16b, v<gb5>.16b, #8
    smull v<acc0>.2d, v<ga0>.2s, v<gb0>.2s
    orr v6.16b, v<acc0>.16b, v<acc0>.16b
    // Subtractive split at bit 192. Keep the absolute differences in registers.
    subs x<da0>, x<left_sum3>, x<left_sum0>
    smull2 v<acc1>.2d, v<ga0>.4s, v<gs0>.4s
    smlal v<acc1>.2d, v<ga0>.2s, v<gs0>.2s
    ssra v<acc1>.2d, v<acc0>.2d, #31
    sli v6.2d, v<acc1>.2d, #31
    sbcs x<da1>, x<left_sum4>, x<left_sum1>
    sbcs x<da2>, x<left_sum5>, x<left_sum2>
    csetm x<da_mask>, cc
    eor x<da0>, x<da0>, x<da_mask>
    smull v<acc0>.2d, v<ga1>.2s, v<gb0>.2s
    smlal2 v<acc0>.2d, v<ga0>.4s, v<gb0>.4s
    smlal v<acc0>.2d, v<ga0>.2s, v<gb1>.2s
    ssra v<acc0>.2d, v<acc1>.2d, #30
    sli v6.2d, v<acc0>.2d, #61
    ushr v7.2d, v<acc0>.2d, #3
    eor x<da1>, x<da1>, x<da_mask>
    eor x<da2>, x<da2>, x<da_mask>
    and x<da_bit>, x<da_mask>, #1
    adds x<da0>, x<da0>, x<da_bit>
    adcs x<da1>, x<da1>, xzr
    adc x<da2>, x<da2>, xzr
    smull2 v<acc1>.2d, v<ga1>.4s, v<gs0>.4s
    smlal v<acc1>.2d, v<ga1>.2s, v<gs0>.2s
    smlal2 v<acc1>.2d, v<ga0>.4s, v<gs1>.4s
    smlal v<acc1>.2d, v<ga0>.2s, v<gs1>.2s
    ssra v<acc1>.2d, v<acc0>.2d, #31
    sli v7.2d, v<acc1>.2d, #28
    subs x<db0>, x<right_sum3>, x<right_sum0>
    sbcs x<db1>, x<right_sum4>, x<right_sum1>
    sbcs x<db2>, x<right_sum5>, x<right_sum2>
    csetm x<db_mask>, cc
    eor x<db0>, x<db0>, x<db_mask>
    eor x<db1>, x<db1>, x<db_mask>
    smull v<acc0>.2d, v<ga2>.2s, v<gb0>.2s
    smlal2 v<acc0>.2d, v<ga1>.4s, v<gb0>.4s
    smlal v<acc0>.2d, v<ga1>.2s, v<gb1>.2s
    smlal2 v<acc0>.2d, v<ga0>.4s, v<gb1>.4s
    smlal v<acc0>.2d, v<ga0>.2s, v<gb2>.2s
    ssra v<acc0>.2d, v<acc1>.2d, #30
    sli v7.2d, v<acc0>.2d, #58
    ushr v8.2d, v<acc0>.2d, #6
    eor x<db2>, x<db2>, x<db_mask>
    and x<db_bit>, x<db_mask>, #1
    adds x<db0>, x<db0>, x<db_bit>
    adcs x<db1>, x<db1>, xzr
    adc x<db2>, x<db2>, xzr
    eon x<negative>, x<da_mask>, x<db_mask>

    // Low diagonal.
    smull2 v<acc1>.2d, v<ga2>.4s, v<gs0>.4s
    smlal v<acc1>.2d, v<ga2>.2s, v<gs0>.2s
    smlal2 v<acc1>.2d, v<ga1>.4s, v<gs1>.4s
    smlal v<acc1>.2d, v<ga1>.2s, v<gs1>.2s
    smlal2 v<acc1>.2d, v<ga0>.4s, v<gs2>.4s
    smlal v<acc1>.2d, v<ga0>.2s, v<gs2>.2s
    ssra v<acc1>.2d, v<acc0>.2d, #31
    sli v8.2d, v<acc1>.2d, #25

    // Product row 0, shifted by 0 bits.
    mul x<product0>, x<left_sum0>, x<right_sum0>
    umulh x<row_high0>, x<left_sum0>, x<right_sum0>
    mul x<product1>, x<left_sum0>, x<right_sum1>
    umulh x<row_high1>, x<left_sum0>, x<right_sum1>
    mul x<product2>, x<left_sum0>, x<right_sum2>
    umulh x<row_high2>, x<left_sum0>, x<right_sum2>
    smull v<acc0>.2d, v<ga3>.2s, v<gb0>.2s
    smlal2 v<acc0>.2d, v<ga2>.4s, v<gb0>.4s
    smlal v<acc0>.2d, v<ga2>.2s, v<gb1>.2s
    smlal2 v<acc0>.2d, v<ga1>.4s, v<gb1>.4s
    smlal v<acc0>.2d, v<ga1>.2s, v<gb2>.2s
    smlal2 v<acc0>.2d, v<ga0>.4s, v<gb2>.4s
    smlal v<acc0>.2d, v<ga0>.2s, v<gb3>.2s
    ssra v<acc0>.2d, v<acc1>.2d, #30
    sli v8.2d, v<acc0>.2d, #55
    ushr v9.2d, v<acc0>.2d, #9
    adds x<product1>, x<product1>, x<row_high0>
    adcs x<product2>, x<product2>, x<row_high1>
    adc x<product3>, x<row_high2>, xzr

    // Product row 1, shifted by 64 bits.
    mul x<row_low>, x<left_sum1>, x<right_sum0>
    umulh x<row_high0>, x<left_sum1>, x<right_sum0>
    adds x<product1>, x<product1>, x<row_low>
    mul x<row_low>, x<left_sum1>, x<right_sum1>
    umulh x<row_high1>, x<left_sum1>, x<right_sum1>
    smull2 v<acc1>.2d, v<ga3>.4s, v<gs0>.4s
    smlal v<acc1>.2d, v<ga3>.2s, v<gs0>.2s
    smlal2 v<acc1>.2d, v<ga2>.4s, v<gs1>.4s
    smlal v<acc1>.2d, v<ga2>.2s, v<gs1>.2s
    smlal2 v<acc1>.2d, v<ga1>.4s, v<gs2>.4s
    smlal v<acc1>.2d, v<ga1>.2s, v<gs2>.2s
    smlal2 v<acc1>.2d, v<ga0>.4s, v<gs3>.4s
    smlal v<acc1>.2d, v<ga0>.2s, v<gs3>.2s
    ssra v<acc1>.2d, v<acc0>.2d, #31
    sli v9.2d, v<acc1>.2d, #22
    adcs x<product2>, x<product2>, x<row_low>
    mul x<row_low>, x<left_sum1>, x<right_sum2>
    umulh x<row_high2>, x<left_sum1>, x<right_sum2>
    adcs x<product3>, x<product3>, x<row_low>
    adc x<product4>, xzr, xzr
    adds x<product2>, x<product2>, x<row_high0>
    adcs x<product3>, x<product3>, x<row_high1>
    adc x<product4>, x<product4>, x<row_high2>

    // Product row 2, shifted by 128 bits.
    smull v<acc0>.2d, v<ga4>.2s, v<gb0>.2s
    smlal2 v<acc0>.2d, v<ga3>.4s, v<gb0>.4s
    smlal v<acc0>.2d, v<ga3>.2s, v<gb1>.2s
    smlal2 v<acc0>.2d, v<ga2>.4s, v<gb1>.4s
    smlal v<acc0>.2d, v<ga2>.2s, v<gb2>.2s
    smlal2 v<acc0>.2d, v<ga1>.4s, v<gb2>.4s
    smlal v<acc0>.2d, v<ga1>.2s, v<gb3>.2s
    smlal2 v<acc0>.2d, v<ga0>.4s, v<gb3>.4s
    smlal v<acc0>.2d, v<ga0>.2s, v<gb4>.2s
    ssra v<acc0>.2d, v<acc1>.2d, #30
    sli v9.2d, v<acc0>.2d, #52
    ushr v10.2d, v<acc0>.2d, #12
    mul x<row_low>, x<left_sum2>, x<right_sum0>
    umulh x<row_high0>, x<left_sum2>, x<right_sum0>
    adds x<product2>, x<product2>, x<row_low>
    mul x<row_low>, x<left_sum2>, x<right_sum1>
    umulh x<row_high1>, x<left_sum2>, x<right_sum1>
    adcs x<product3>, x<product3>, x<row_low>
    mul x<row_low>, x<left_sum2>, x<right_sum2>
    umulh x<row_high2>, x<left_sum2>, x<right_sum2>
    adcs x<product4>, x<product4>, x<row_low>
    adc x<product5>, xzr, xzr
    adds x<product3>, x<product3>, x<row_high0>
    adcs x<product4>, x<product4>, x<row_high1>
    smull2 v<acc1>.2d, v<ga4>.4s, v<gs0>.4s
    smlal v<acc1>.2d, v<ga4>.2s, v<gs0>.2s
    smlal2 v<acc1>.2d, v<ga3>.4s, v<gs1>.4s
    smlal v<acc1>.2d, v<ga3>.2s, v<gs1>.2s
    smlal2 v<acc1>.2d, v<ga2>.4s, v<gs2>.4s
    smlal v<acc1>.2d, v<ga2>.2s, v<gs2>.2s
    smlal2 v<acc1>.2d, v<ga1>.4s, v<gs3>.4s
    smlal v<acc1>.2d, v<ga1>.2s, v<gs3>.2s
    smlal2 v<acc1>.2d, v<ga0>.4s, v<gs4>.4s
    smlal v<acc1>.2d, v<ga0>.2s, v<gs4>.2s
    ssra v<acc1>.2d, v<acc0>.2d, #31
    sli v10.2d, v<acc1>.2d, #19
    adc x<product5>, x<product5>, x<row_high2>


    // Product row 0, shifted by 0 bits.
    mul x<product6>, x<left_sum3>, x<right_sum3>
    umulh x<row_high0>, x<left_sum3>, x<right_sum3>
    mul x<product7>, x<left_sum3>, x<right_sum4>
    umulh x<row_high1>, x<left_sum3>, x<right_sum4>
    adds x<product7>, x<product7>, x<row_high0>
    adc x<product8>, x<row_high1>, xzr

    // Product row 1, shifted by 64 bits.
    smull v<acc0>.2d, v<ga5>.2s, v<gb0>.2s
    ssra v<acc0>.2d, v<acc1>.2d, #30
    smlal2 v<acc0>.2d, v<ga4>.4s, v<gb0>.4s
    smlal v<acc0>.2d, v<ga4>.2s, v<gb1>.2s
    smlal2 v<acc0>.2d, v<ga3>.4s, v<gb1>.4s
    smlal v<acc0>.2d, v<ga3>.2s, v<gb2>.2s
    sshr v<acc1>.2d, v<acc0>.2d, #31
    shl v<acc0>.2d, v<acc0>.2d, #33
    ushr v<acc0>.2d, v<acc0>.2d, #33
    smlal2 v<acc0>.2d, v<ga2>.4s, v<gb2>.4s
    smlal v<acc0>.2d, v<ga2>.2s, v<gb3>.2s
    smlal2 v<acc0>.2d, v<ga1>.4s, v<gb3>.4s
    smlal v<acc0>.2d, v<ga1>.2s, v<gb4>.2s
    smlal2 v<acc0>.2d, v<ga0>.4s, v<gb4>.4s
    smlal v<acc0>.2d, v<ga0>.2s, v<gb5>.2s
    sli v10.2d, v<acc0>.2d, #49
    ushr v11.2d, v<acc0>.2d, #15
    mul x<row_low>, x<left_sum4>, x<right_sum3>
    umulh x<row_high0>, x<left_sum4>, x<right_sum3>
    adds x<product7>, x<product7>, x<row_low>
    mul x<row_low>, x<left_sum4>, x<right_sum4>
    umulh x<row_high1>, x<left_sum4>, x<right_sum4>
    adcs x<product8>, x<product8>, x<row_low>
    adc x<product9>, xzr, xzr
    adds x<product8>, x<product8>, x<row_high0>
    adc x<product9>, x<product9>, x<row_high1>
    mul x<fringe0>, x<left_sum3>, x<right_sum5>
    umulh x<small0>, x<left_sum3>, x<right_sum5>
    mul x<fringe1>, x<left_sum4>, x<right_sum5>
    umulh x<upper>, x<left_sum4>, x<right_sum5>
    adds x<product8>, x<product8>, x<fringe0>
    adcs x<product9>, x<product9>, x<fringe1>
    adc x<product10>, x<upper>, xzr
    mul x<fringe0>, x<right_sum3>, x<left_sum5>
    smlal v<acc1>.2d, v<ga5>.2s, v<gs0>.2s
    smlal2 v<acc1>.2d, v<ga4>.4s, v<gs1>.4s
    smlal v<acc1>.2d, v<ga4>.2s, v<gs1>.2s
    smlal2 v<acc1>.2d, v<ga3>.4s, v<gs2>.4s
    smlal v<acc1>.2d, v<ga3>.2s, v<gs2>.2s
    smlal2 v<acc1>.2d, v<ga2>.4s, v<gs3>.4s
    smlal v<acc1>.2d, v<ga2>.2s, v<gs3>.2s
    smlal2 v<acc1>.2d, v<ga1>.4s, v<gs4>.4s
    smlal v<acc1>.2d, v<ga1>.2s, v<gs4>.2s
    smlal2 v<acc1>.2d, v<ga0>.4s, v<gs5>.4s
    ssra v<acc1>.2d, v<acc0>.2d, #31
    sli v11.2d, v<acc1>.2d, #16
    umulh x<small1>, x<right_sum3>, x<left_sum5>
    mul x<fringe1>, x<right_sum4>, x<left_sum5>
    umulh x<upper>, x<right_sum4>, x<left_sum5>
    adds x<product8>, x<product8>, x<fringe0>
    adcs x<product9>, x<product9>, x<fringe1>
    adc x<product10>, x<upper>, x<product10>
    madd x<product10>, x<left_sum5>, x<right_sum5>, x<product10>
    add x<small>, x<small0>, x<small1>
    adds x<product9>, x<product9>, x<small>
    adc x<product10>, x<product10>, xzr
    // Absolute difference product.

    smull v<acc0>.2d, v<ga5>.2s, v<gb1>.2s
    smlal2 v<acc0>.2d, v<ga4>.4s, v<gb1>.4s
    smlal v<acc0>.2d, v<ga4>.2s, v<gb2>.2s
    smlal2 v<acc0>.2d, v<ga3>.4s, v<gb2>.4s
    smlal v<acc0>.2d, v<ga3>.2s, v<gb3>.2s
    smlal2 v<acc0>.2d, v<ga2>.4s, v<gb3>.4s
    smlal v<acc0>.2d, v<ga2>.2s, v<gb4>.2s
    smlal2 v<acc0>.2d, v<ga1>.4s, v<gb4>.4s
    smlal v<acc0>.2d, v<ga1>.2s, v<gb5>.2s
    ssra v<acc0>.2d, v<acc1>.2d, #30
    sli v11.2d, v<acc0>.2d, #46
    ushr v<paired_word6>.2d, v<acc0>.2d, #18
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
    smull v<acc1>.2d, v<ga5>.2s, v<gs1>.2s
    smlal2 v<acc1>.2d, v<ga4>.4s, v<gs2>.4s
    smlal v<acc1>.2d, v<ga4>.2s, v<gs2>.2s
    smlal2 v<acc1>.2d, v<ga3>.4s, v<gs3>.4s
    smlal v<acc1>.2d, v<ga3>.2s, v<gs3>.2s
    smlal2 v<acc1>.2d, v<ga2>.4s, v<gs4>.4s
    smlal v<acc1>.2d, v<ga2>.2s, v<gs4>.2s
    smlal2 v<acc1>.2d, v<ga1>.4s, v<gs5>.4s
    ssra v<acc1>.2d, v<acc0>.2d, #31
    sli v<paired_word6>.2d, v<acc1>.2d, #13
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
    smull v<acc0>.2d, v<ga5>.2s, v<gb2>.2s
    smlal2 v<acc0>.2d, v<ga4>.4s, v<gb2>.4s
    smlal v<acc0>.2d, v<ga4>.2s, v<gb3>.2s
    smlal2 v<acc0>.2d, v<ga3>.4s, v<gb3>.4s
    smlal v<acc0>.2d, v<ga3>.2s, v<gb4>.2s
    smlal2 v<acc0>.2d, v<ga2>.4s, v<gb4>.4s
    smlal v<acc0>.2d, v<ga2>.2s, v<gb5>.2s
    ssra v<acc0>.2d, v<acc1>.2d, #30
    sli v<paired_word6>.2d, v<acc0>.2d, #43
    ushr v<paired_word7>.2d, v<acc0>.2d, #21
    adds x<middle2>, x<middle2>, x<row_high0>
    adcs x<middle3>, x<middle3>, x<row_high1>
    adc x<middle4>, x<middle4>, x<row_high2>

    // Product row 2, shifted by 128 bits.
    mul x<row_low>, x<da2>, x<db0>
    umulh x<row_high0>, x<da2>, x<db0>
    adds x<middle2>, x<middle2>, x<row_low>
    mul x<row_low>, x<da2>, x<db1>
    umulh x<row_high1>, x<da2>, x<db1>
    smull v<acc1>.2d, v<ga5>.2s, v<gs2>.2s
    smlal2 v<acc1>.2d, v<ga4>.4s, v<gs3>.4s
    smlal v<acc1>.2d, v<ga4>.2s, v<gs3>.2s
    smlal2 v<acc1>.2d, v<ga3>.4s, v<gs4>.4s
    smlal v<acc1>.2d, v<ga3>.2s, v<gs4>.2s
    smlal2 v<acc1>.2d, v<ga2>.4s, v<gs5>.4s
    ssra v<acc1>.2d, v<acc0>.2d, #31
    sli v<paired_word7>.2d, v<acc1>.2d, #10
    adcs x<middle3>, x<middle3>, x<row_low>
    mul x<row_low>, x<da2>, x<db2>
    umulh x<row_high2>, x<da2>, x<db2>
    adcs x<middle4>, x<middle4>, x<row_low>
    adc x<middle5>, xzr, xzr
    adds x<middle3>, x<middle3>, x<row_high0>
    adcs x<middle4>, x<middle4>, x<row_high1>
    adc x<middle5>, x<middle5>, x<row_high2>
    smull v<acc0>.2d, v<ga5>.2s, v<gb3>.2s
    smlal2 v<acc0>.2d, v<ga4>.4s, v<gb3>.4s
    smlal v<acc0>.2d, v<ga4>.2s, v<gb4>.2s
    smlal2 v<acc0>.2d, v<ga3>.4s, v<gb4>.4s
    smlal v<acc0>.2d, v<ga3>.2s, v<gb5>.2s
    ssra v<acc0>.2d, v<acc1>.2d, #30
    sli v<paired_word7>.2d, v<acc0>.2d, #40
    ushr v<paired_word8>.2d, v<acc0>.2d, #24

    // Merge the diagonals and signed difference into the middle 384-bit coefficient.
    eor x<middle0>, x<middle0>, x<negative>
    eor x<middle1>, x<middle1>, x<negative>
    eor x<middle2>, x<middle2>, x<negative>
    eor x<middle3>, x<middle3>, x<negative>
    eor x<middle4>, x<middle4>, x<negative>
    eor x<middle5>, x<middle5>, x<negative>
    smull v<acc1>.2d, v<ga5>.2s, v<gs3>.2s
    smlal2 v<acc1>.2d, v<ga4>.4s, v<gs4>.4s
    smlal v<acc1>.2d, v<ga4>.2s, v<gs4>.2s
    smlal2 v<acc1>.2d, v<ga3>.4s, v<gs5>.4s
    ssra v<acc1>.2d, v<acc0>.2d, #31
    sli v<paired_word8>.2d, v<acc1>.2d, #7
    cmp x<negative>, #1
    adcs x<middle0>, x<middle0>, x<product0>
    adcs x<middle1>, x<middle1>, x<product1>
    adcs x<middle2>, x<middle2>, x<product2>
    adcs x<middle3>, x<middle3>, x<product3>
    adcs x<middle4>, x<middle4>, x<product4>
    smull v<acc0>.2d, v<ga5>.2s, v<gb4>.2s
    smlal2 v<acc0>.2d, v<ga4>.4s, v<gb4>.4s
    smlal v<acc0>.2d, v<ga4>.2s, v<gb5>.2s
    ssra v<acc0>.2d, v<acc1>.2d, #30
    sli v<paired_word8>.2d, v<acc0>.2d, #37
    ushr v<paired_word9>.2d, v<acc0>.2d, #27
    adc x<middle5>, x<middle5>, x<product5>
    adds x<middle0>, x<middle0>, x<product6>
    adcs x<middle1>, x<middle1>, x<product7>
    adcs x<middle2>, x<middle2>, x<product8>
    adcs x<middle3>, x<middle3>, x<product9>
    adcs x<middle4>, x<middle4>, x<product10>
    smull v<acc1>.2d, v<ga5>.2s, v<gs4>.2s
    smlal2 v<acc1>.2d, v<ga4>.4s, v<gs5>.4s
    ssra v<acc1>.2d, v<acc0>.2d, #31
    sli v<paired_word9>.2d, v<acc1>.2d, #4
    adc x<middle5>, x<middle5>, xzr
    adds x<product3>, x<product3>, x<middle0>
    adcs x<product4>, x<product4>, x<middle1>
    adcs x<product5>, x<product5>, x<middle2>
    smull v<acc0>.2d, v<ga5>.2s, v<gb5>.2s
    ssra v<acc0>.2d, v<acc1>.2d, #30
    sli v<paired_word9>.2d, v<acc0>.2d, #34
    ushr v<paired_word10>.2d, v<acc0>.2d, #30
    adcs x<product6>, x<product6>, x<middle3>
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
    extr x<upper_block10>, x<upper_block10>, x<upper_block9>, #58
    extr x<upper_block9>, x<upper_block9>, x<upper_block8>, #58
    extr x<upper_block8>, x<upper_block8>, x<upper_block7>, #58
    extr x<upper_block7>, x<upper_block7>, x<upper_block6>, #58
    extr x<upper_block6>, x<upper_block6>, x<upper_block5>, #58
    extr x<upper_block5>, x<upper_block5>, x<upper_block4>, #58
    extr x<upper_block4>, x<upper_block4>, x<upper_block3>, #58
    extr x<upper_block3>, x<upper_block3>, x<upper_block2>, #58
    extr x<upper_block2>, x<upper_block2>, x<upper_block1>, #58
    extr x<upper_block1>, x<upper_block1>, x<upper_block0>, #58
    lsl x<upper_block0>, x<upper_block0>, #6
    extr x<fragment>, x<product6>, x<product5>, #9
    adds x<upper_block0>, x<upper_block0>, x<fragment>
    extr x<fragment>, x<product7>, x<product6>, #9
    adcs x<upper_block1>, x<upper_block1>, x<fragment>
    extr x<fragment>, x<product8>, x<product7>, #9
    adcs x<upper_block2>, x<upper_block2>, x<fragment>
    extr x<fragment>, x<product9>, x<product8>, #9
    adcs x<upper_block3>, x<upper_block3>, x<fragment>
    extr x<fragment>, x<product10>, x<product9>, #9
    adcs x<upper_block4>, x<upper_block4>, x<fragment>
    lsr x<fragment>, x<product10>, #9
    adcs x<upper_block5>, x<upper_block5>, x<fragment>
    adcs x<upper_block6>, x<upper_block6>, xzr
    adcs x<upper_block7>, x<upper_block7>, xzr
    adcs x<upper_block8>, x<upper_block8>, xzr
    adcs x<upper_block9>, x<upper_block9>, xzr
    adc x<upper_block10>, x<upper_block10>, xzr
    and x<product5>, x<product5>, #0x1ff
    umov x<lower_block2>, v8.d[0]
    umov x<lower_block3>, v9.d[0]
    umov x<lower_block4>, v10.d[0]
    umov x<lower_block5>, v11.d[0]
    lsl x<fragment>, x<product0>, #15
    adds x<lower_block5>, x<lower_block5>, x<fragment>
    umov x<lower_block6>, v<paired_word6>.d[0]
    extr x<fragment>, x<product1>, x<product0>, #49
    adcs x<lower_block6>, x<lower_block6>, x<fragment>
    umov x<lower_block7>, v<paired_word7>.d[0]
    extr x<fragment>, x<product2>, x<product1>, #49
    adcs x<lower_block7>, x<lower_block7>, x<fragment>
    umov x<lower_block8>, v<paired_word8>.d[0]
    extr x<fragment>, x<product3>, x<product2>, #49
    adcs x<lower_block8>, x<lower_block8>, x<fragment>
    umov x<lower_block9>, v<paired_word9>.d[0]
    extr x<fragment>, x<product4>, x<product3>, #49
    adcs x<lower_block9>, x<lower_block9>, x<fragment>
    umov x<lower_block10>, v<paired_word10>.d[0]
    extr x<fragment>, x<product5>, x<product4>, #49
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
    umov x<cached0>, v0.d[0]
    subs x<fold0>, x<fold0>, x<cached0>
    umov x<cached0>, v0.d[1]
    sbcs x<fold1>, x<fold1>, x<cached0>
    umov x<cached0>, v1.d[0]
    sbcs x<fold2>, x<fold2>, x<cached0>
    umov x<cached0>, v1.d[1]
    sbcs x<fold3>, x<fold3>, x<cached0>
    umov x<cached0>, v2.d[0]
    sbcs x<fold4>, x<fold4>, x<cached0>
    umov x<cached0>, v2.d[1]
    sbcs x<fold5>, x<fold5>, x<cached0>
    umov x<cached0>, v3.d[0]
    sbcs x<fold6>, x<fold6>, x<cached0>
    umov x<cached0>, v3.d[1]
    sbcs x<fold7>, x<fold7>, x<cached0>
    umov x<cached0>, v4.d[0]
    sbcs x<fold8>, x<fold8>, x<cached0>
    umov x<cached0>, v4.d[1]
    sbcs x<fold9>, x<fold9>, x<cached0>
    umov x<cached0>, v5.d[0]
    sbcs x<fold10>, x<fold10>, x<cached0>
    and x<r>, x<fold0>, #0xffffffffff
    add x<r>, x<r>, x<r>, lsl #4
    lsl x<injection>, x<r>, #48
    lsr x<top>, x<r>, #16
    mov x<k>, #0x11000000
    csetm x<sign>, cc
    and x<signed_k>, x<sign>, x<k>
    add x<top>, x<top>, x<sign>
    add x<top>, x<top>, x<signed_k>
    extr x<residue0>, x<fold1>, x<fold0>, #40
    adcs x<residue0>, x<residue0>, xzr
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
