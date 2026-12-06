// @id: gf_fp2_3t2p324m1_xp2a1_modmul__13
// @tags: fp2, karatsuba, neon, canonical, fmov-pack, unsigned-gauss
// @parent: gf_fp2_3t2p324m1_xp2a1_modmul__12
// @note: Form both Gauss diagonals as positive integers and use eleven unsigned radix-30 digits beside the split scalar product.

// p = 3 * 2^324 - 1. Each coefficient is six canonical little-endian uint64_t limbs.
// x0 = out, x1 = a, x2 = b. The constant coefficient comes first.
// The memory tag orders the input loads before the output stores for in-place calls.
.text
.p2align 6
.global fe3t2p324m1_xp2a1_mul
.type fe3t2p324m1_xp2a1_mul, %function
fe3t2p324m1_xp2a1_mul:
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
    ldp x<ar0>, x<ar1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<ar2>, x<ar3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<ar4>, x<ar5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<ai0>, x<ai1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<ai2>, x<ai3>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<ai4>, x<ai5>, [x1, #80] // @slothy:reads=[field_buffers]
    adds x<aplus0>, x<ar0>, x<ai0>
    adcs x<aplus1>, x<ar1>, x<ai1>
    adcs x<aplus2>, x<ar2>, x<ai2>
    adcs x<aplus3>, x<ar3>, x<ai3>
    adcs x<aplus4>, x<ar4>, x<ai4>
    adc x<aplus5>, x<ar5>, x<ai5>
    cmp x<ar5>, #48
    sbcs x<aminus0>, x<ar0>, x<ai0>
    sbcs x<aminus1>, x<ar1>, x<ai1>
    sbcs x<aminus2>, x<ar2>, x<ai2>
    sbcs x<aminus3>, x<ar3>, x<ai3>
    sbcs x<aminus4>, x<ar4>, x<ai4>
    sbc x<aminus5>, x<ar5>, x<ai5>
    add x<aminus5>, x<aminus5>, #48
    ubfx x<lo>, x<aminus0>, #0, #30
    ubfx x<hi>, x<aplus0>, #0, #30
    orr x<digit_pair>, x<lo>, x<hi>, lsl #32
    fmov d<ga0>, x<digit_pair>
    ubfx x<lo>, x<aminus0>, #30, #30
    ubfx x<hi>, x<aplus0>, #30, #30
    orr x<digit_pair>, x<lo>, x<hi>, lsl #32
    ins v<ga0>.d[1], x<digit_pair>
    extr x<lo>, x<aminus1>, x<aminus0>, #60
    and x<lo>, x<lo>, #0x3fffffff
    extr x<hi>, x<aplus1>, x<aplus0>, #60
    and x<hi>, x<hi>, #0x3fffffff
    orr x<digit_pair>, x<lo>, x<hi>, lsl #32
    fmov d<ga1>, x<digit_pair>
    ubfx x<lo>, x<aminus1>, #26, #30
    ubfx x<hi>, x<aplus1>, #26, #30
    orr x<digit_pair>, x<lo>, x<hi>, lsl #32
    ins v<ga1>.d[1], x<digit_pair>
    extr x<lo>, x<aminus2>, x<aminus1>, #56
    and x<lo>, x<lo>, #0x3fffffff
    extr x<hi>, x<aplus2>, x<aplus1>, #56
    and x<hi>, x<hi>, #0x3fffffff
    orr x<digit_pair>, x<lo>, x<hi>, lsl #32
    fmov d<ga2>, x<digit_pair>
    ubfx x<lo>, x<aminus2>, #22, #30
    ubfx x<hi>, x<aplus2>, #22, #30
    orr x<digit_pair>, x<lo>, x<hi>, lsl #32
    ins v<ga2>.d[1], x<digit_pair>
    extr x<lo>, x<aminus3>, x<aminus2>, #52
    and x<lo>, x<lo>, #0x3fffffff
    extr x<hi>, x<aplus3>, x<aplus2>, #52
    and x<hi>, x<hi>, #0x3fffffff
    orr x<digit_pair>, x<lo>, x<hi>, lsl #32
    fmov d<ga3>, x<digit_pair>
    ubfx x<lo>, x<aminus3>, #18, #30
    ubfx x<hi>, x<aplus3>, #18, #30
    orr x<digit_pair>, x<lo>, x<hi>, lsl #32
    ins v<ga3>.d[1], x<digit_pair>
    extr x<lo>, x<aminus4>, x<aminus3>, #48
    and x<lo>, x<lo>, #0x3fffffff
    extr x<hi>, x<aplus4>, x<aplus3>, #48
    and x<hi>, x<hi>, #0x3fffffff
    orr x<digit_pair>, x<lo>, x<hi>, lsl #32
    fmov d<ga4>, x<digit_pair>
    ubfx x<lo>, x<aminus4>, #14, #30
    ubfx x<hi>, x<aplus4>, #14, #30
    orr x<digit_pair>, x<lo>, x<hi>, lsl #32
    ins v<ga4>.d[1], x<digit_pair>
    extr x<lo>, x<aminus5>, x<aminus4>, #44
    and x<lo>, x<lo>, #0x7ffffff
    extr x<hi>, x<aplus5>, x<aplus4>, #44
    and x<hi>, x<hi>, #0x7ffffff
    orr x<digit_pair>, x<lo>, x<hi>, lsl #32
    dup v<ga5>.2d, x<digit_pair>
    movi v30.16b, #255
    ushr v30.4s, v30.4s, #2

    // A 120-bit block contains four radix-2^30 digits.
    ldp q<unpack0>, q<unpack1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldr q<unpack2>, [x2, #32] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<unpack0>.16b, v<unpack1>.16b, #15
    ext v<block2>.16b, v<unpack1>.16b, v<unpack2>.16b, #14
    ext v<high_pair>.16b, v<unpack0>.16b, v<unpack0>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #4
    zip1 v<digit_pairs>.2d, v<unpack0>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #30
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<b0>.16b, v<digits>.16b, v30.16b
    ext v<high_pair>.16b, v<block1>.16b, v<block1>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #4
    zip1 v<digit_pairs>.2d, v<block1>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #30
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<b1>.16b, v<digits>.16b, v30.16b
    ext v<high_pair>.16b, v<block2>.16b, v<block2>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #4
    zip1 v<digit_pairs>.2d, v<block2>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #30
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<b2>.16b, v<digits>.16b, v30.16b

    // A 120-bit block contains four radix-2^30 digits.
    ldp q<unpack0>, q<unpack1>, [x2, #48] // @slothy:reads=[field_buffers]
    ldr q<unpack2>, [x2, #80] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<unpack0>.16b, v<unpack1>.16b, #15
    ext v<block2>.16b, v<unpack1>.16b, v<unpack2>.16b, #14
    ext v<high_pair>.16b, v<unpack0>.16b, v<unpack0>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #4
    zip1 v<digit_pairs>.2d, v<unpack0>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #30
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<v0>.16b, v<digits>.16b, v30.16b
    ext v<high_pair>.16b, v<block1>.16b, v<block1>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #4
    zip1 v<digit_pairs>.2d, v<block1>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #30
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<v1>.16b, v<digits>.16b, v30.16b
    ext v<high_pair>.16b, v<block2>.16b, v<block2>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #4
    zip1 v<digit_pairs>.2d, v<block2>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #30
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<v2>.16b, v<digits>.16b, v30.16b
    zip1 v<gb0>.4s, v<b0>.4s, v<v0>.4s
    zip2 v<gb1>.4s, v<b0>.4s, v<v0>.4s
    zip1 v<gb2>.4s, v<b1>.4s, v<v1>.4s
    zip2 v<gb3>.4s, v<b1>.4s, v<v1>.4s
    zip1 v<gb4>.4s, v<b2>.4s, v<v2>.4s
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
    umull v<column>.2d, v<ga0>.2s, v<gb0>.2s
    ushr v<signed_carry>.2d, v<column>.2d, #30
    orr v20.16b, v<column>.16b, v<column>.16b
    ext v<swapped>.16b, v<gb0>.16b, v<gb0>.16b, #8
    umull2 v<column>.2d, v<ga0>.4s, v<swapped>.4s
    umlal v<column>.2d, v<ga0>.2s, v<swapped>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    sli v20.2d, v<column>.2d, #30
    umull v<column>.2d, v<ga1>.2s, v<gb0>.2s
    umlal2 v<column>.2d, v<ga0>.4s, v<gb0>.4s
    umlal v<column>.2d, v<ga0>.2s, v<gb1>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    sli v20.2d, v<column>.2d, #60
    ushr v21.2d, v<column>.2d, #4
    ext v<swapped>.16b, v<gb0>.16b, v<gb0>.16b, #8
    umull2 v<column>.2d, v<ga1>.4s, v<swapped>.4s
    umlal v<column>.2d, v<ga1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb1>.16b, v<gb1>.16b, #8
    umlal2 v<column>.2d, v<ga0>.4s, v<swapped>.4s
    umlal v<column>.2d, v<ga0>.2s, v<swapped>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    sli v21.2d, v<column>.2d, #26
    umull v<column>.2d, v<ga2>.2s, v<gb0>.2s
    umlal2 v<column>.2d, v<ga1>.4s, v<gb0>.4s
    umlal v<column>.2d, v<ga1>.2s, v<gb1>.2s
    umlal2 v<column>.2d, v<ga0>.4s, v<gb1>.4s
    umlal v<column>.2d, v<ga0>.2s, v<gb2>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    sli v21.2d, v<column>.2d, #56
    ushr v22.2d, v<column>.2d, #8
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
    umull2 v<column>.2d, v<ga2>.4s, v<swapped>.4s
    umlal v<column>.2d, v<ga2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb1>.16b, v<gb1>.16b, #8
    umlal2 v<column>.2d, v<ga1>.4s, v<swapped>.4s
    umlal v<column>.2d, v<ga1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb2>.16b, v<gb2>.16b, #8
    umlal2 v<column>.2d, v<ga0>.4s, v<swapped>.4s
    umlal v<column>.2d, v<ga0>.2s, v<swapped>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    sli v22.2d, v<column>.2d, #22
    umull v<column>.2d, v<ga3>.2s, v<gb0>.2s
    umlal2 v<column>.2d, v<ga2>.4s, v<gb0>.4s
    umlal v<column>.2d, v<ga2>.2s, v<gb1>.2s
    umlal2 v<column>.2d, v<ga1>.4s, v<gb1>.4s
    umlal v<column>.2d, v<ga1>.2s, v<gb2>.2s
    umlal2 v<column>.2d, v<ga0>.4s, v<gb2>.4s
    umlal v<column>.2d, v<ga0>.2s, v<gb3>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    sli v22.2d, v<column>.2d, #52
    ushr v23.2d, v<column>.2d, #12
    ext v<swapped>.16b, v<gb0>.16b, v<gb0>.16b, #8
    umull2 v<column>.2d, v<ga3>.4s, v<swapped>.4s
    umlal v<column>.2d, v<ga3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb1>.16b, v<gb1>.16b, #8
    umlal2 v<column>.2d, v<ga2>.4s, v<swapped>.4s
    umlal v<column>.2d, v<ga2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb2>.16b, v<gb2>.16b, #8
    umlal2 v<column>.2d, v<ga1>.4s, v<swapped>.4s
    umlal v<column>.2d, v<ga1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb3>.16b, v<gb3>.16b, #8
    umlal2 v<column>.2d, v<ga0>.4s, v<swapped>.4s
    umlal v<column>.2d, v<ga0>.2s, v<swapped>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    sli v23.2d, v<column>.2d, #18
    umull v<column>.2d, v<ga4>.2s, v<gb0>.2s
    umlal2 v<column>.2d, v<ga3>.4s, v<gb0>.4s
    umlal v<column>.2d, v<ga3>.2s, v<gb1>.2s
    umlal2 v<column>.2d, v<ga2>.4s, v<gb1>.4s
    umlal v<column>.2d, v<ga2>.2s, v<gb2>.2s
    umlal2 v<column>.2d, v<ga1>.4s, v<gb2>.4s
    umlal v<column>.2d, v<ga1>.2s, v<gb3>.2s
    umlal2 v<column>.2d, v<ga0>.4s, v<gb3>.4s
    umlal v<column>.2d, v<ga0>.2s, v<gb4>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    sli v23.2d, v<column>.2d, #48
    ushr v24.2d, v<column>.2d, #16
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
    umull2 v<column>.2d, v<ga4>.4s, v<swapped>.4s
    umlal v<column>.2d, v<ga4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb1>.16b, v<gb1>.16b, #8
    umlal2 v<column>.2d, v<ga3>.4s, v<swapped>.4s
    umlal v<column>.2d, v<ga3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb2>.16b, v<gb2>.16b, #8
    umlal2 v<column>.2d, v<ga2>.4s, v<swapped>.4s
    umlal v<column>.2d, v<ga2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb3>.16b, v<gb3>.16b, #8
    umlal2 v<column>.2d, v<ga1>.4s, v<swapped>.4s
    umlal v<column>.2d, v<ga1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb4>.16b, v<gb4>.16b, #8
    umlal2 v<column>.2d, v<ga0>.4s, v<swapped>.4s
    umlal v<column>.2d, v<ga0>.2s, v<swapped>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    sli v24.2d, v<column>.2d, #14
    umull v<column>.2d, v<ga5>.2s, v<gb0>.2s
    umlal2 v<column>.2d, v<ga4>.4s, v<gb0>.4s
    umlal v<column>.2d, v<ga4>.2s, v<gb1>.2s
    umlal2 v<column>.2d, v<ga3>.4s, v<gb1>.4s
    umlal v<column>.2d, v<ga3>.2s, v<gb2>.2s
    umlal2 v<column>.2d, v<ga2>.4s, v<gb2>.4s
    umlal v<column>.2d, v<ga2>.2s, v<gb3>.2s
    umlal2 v<column>.2d, v<ga1>.4s, v<gb3>.4s
    umlal v<column>.2d, v<ga1>.2s, v<gb4>.2s
    umlal2 v<column>.2d, v<ga0>.4s, v<gb4>.4s
    umlal v<column>.2d, v<ga0>.2s, v<gb5>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    sli v24.2d, v<column>.2d, #44
    ushr v25.2d, v<column>.2d, #20
    ext v<swapped>.16b, v<gb0>.16b, v<gb0>.16b, #8
    umull v<column>.2d, v<ga5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb1>.16b, v<gb1>.16b, #8
    umlal2 v<column>.2d, v<ga4>.4s, v<swapped>.4s
    umlal v<column>.2d, v<ga4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb2>.16b, v<gb2>.16b, #8
    umlal2 v<column>.2d, v<ga3>.4s, v<swapped>.4s
    umlal v<column>.2d, v<ga3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb3>.16b, v<gb3>.16b, #8
    umlal2 v<column>.2d, v<ga2>.4s, v<swapped>.4s
    umlal v<column>.2d, v<ga2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb4>.16b, v<gb4>.16b, #8
    umlal2 v<column>.2d, v<ga1>.4s, v<swapped>.4s
    umlal v<column>.2d, v<ga1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb5>.16b, v<gb5>.16b, #8
    umlal2 v<column>.2d, v<ga0>.4s, v<swapped>.4s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    sli v25.2d, v<column>.2d, #10
    umull v<column>.2d, v<ga5>.2s, v<gb1>.2s
    umlal2 v<column>.2d, v<ga4>.4s, v<gb1>.4s
    umlal v<column>.2d, v<ga4>.2s, v<gb2>.2s
    umlal2 v<column>.2d, v<ga3>.4s, v<gb2>.4s
    umlal v<column>.2d, v<ga3>.2s, v<gb3>.2s
    umlal2 v<column>.2d, v<ga2>.4s, v<gb3>.4s
    umlal v<column>.2d, v<ga2>.2s, v<gb4>.2s
    umlal2 v<column>.2d, v<ga1>.4s, v<gb4>.4s
    umlal v<column>.2d, v<ga1>.2s, v<gb5>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    sli v25.2d, v<column>.2d, #40
    ushr v26.2d, v<column>.2d, #24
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
    umull v<column>.2d, v<ga5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb2>.16b, v<gb2>.16b, #8
    umlal2 v<column>.2d, v<ga4>.4s, v<swapped>.4s
    umlal v<column>.2d, v<ga4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb3>.16b, v<gb3>.16b, #8
    umlal2 v<column>.2d, v<ga3>.4s, v<swapped>.4s
    umlal v<column>.2d, v<ga3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb4>.16b, v<gb4>.16b, #8
    umlal2 v<column>.2d, v<ga2>.4s, v<swapped>.4s
    umlal v<column>.2d, v<ga2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb5>.16b, v<gb5>.16b, #8
    umlal2 v<column>.2d, v<ga1>.4s, v<swapped>.4s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    sli v26.2d, v<column>.2d, #6
    umull v<column>.2d, v<ga5>.2s, v<gb2>.2s
    umlal2 v<column>.2d, v<ga4>.4s, v<gb2>.4s
    umlal v<column>.2d, v<ga4>.2s, v<gb3>.2s
    umlal2 v<column>.2d, v<ga3>.4s, v<gb3>.4s
    umlal v<column>.2d, v<ga3>.2s, v<gb4>.2s
    umlal2 v<column>.2d, v<ga2>.4s, v<gb4>.4s
    umlal v<column>.2d, v<ga2>.2s, v<gb5>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    sli v26.2d, v<column>.2d, #36
    ushr v27.2d, v<column>.2d, #28
    ext v<swapped>.16b, v<gb2>.16b, v<gb2>.16b, #8
    umull v<column>.2d, v<ga5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb3>.16b, v<gb3>.16b, #8
    umlal2 v<column>.2d, v<ga4>.4s, v<swapped>.4s
    umlal v<column>.2d, v<ga4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb4>.16b, v<gb4>.16b, #8
    umlal2 v<column>.2d, v<ga3>.4s, v<swapped>.4s
    umlal v<column>.2d, v<ga3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb5>.16b, v<gb5>.16b, #8
    umlal2 v<column>.2d, v<ga2>.4s, v<swapped>.4s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    sli v27.2d, v<column>.2d, #2
    umull v<column>.2d, v<ga5>.2s, v<gb3>.2s
    umlal2 v<column>.2d, v<ga4>.4s, v<gb3>.4s
    umlal v<column>.2d, v<ga4>.2s, v<gb4>.2s
    umlal2 v<column>.2d, v<ga3>.4s, v<gb4>.4s
    umlal v<column>.2d, v<ga3>.2s, v<gb5>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    sli v27.2d, v<column>.2d, #32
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
    umull v<column>.2d, v<ga5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb4>.16b, v<gb4>.16b, #8
    umlal2 v<column>.2d, v<ga4>.4s, v<swapped>.4s
    umlal v<column>.2d, v<ga4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb5>.16b, v<gb5>.16b, #8
    umlal2 v<column>.2d, v<ga3>.4s, v<swapped>.4s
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
    ext v<swapped>.16b, v<gb4>.16b, v<gb4>.16b, #8
    umull v<column>.2d, v<ga5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb5>.16b, v<gb5>.16b, #8
    umlal2 v<column>.2d, v<ga4>.4s, v<swapped>.4s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    sli v28.2d, v<column>.2d, #58
    ushr v29.2d, v<column>.2d, #6
    umull v<column>.2d, v<ga5>.2s, v<gb5>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sli v29.2d, v<column>.2d, #24
    ushr v30.2d, v<column>.2d, #40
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
    umov x<product0>, v20.d[0]
    umov x<product1>, v21.d[0]
    umov x<product2>, v22.d[0]
    umov x<product3>, v23.d[0]
    umov x<product4>, v24.d[0]
    umov x<product5>, v25.d[0]
    umov x<product6>, v26.d[0]
    umov x<product7>, v27.d[0]
    umov x<product8>, v28.d[0]
    umov x<product9>, v29.d[0]
    umov x<product10>, v30.d[0]
    umov x<cached0>, v14.d[0]
    adds x<product0>, x<cached0>, x<product0>
    umov x<cached0>, v14.d[1]
    adcs x<product1>, x<cached0>, x<product1>
    umov x<cached0>, v15.d[0]
    adcs x<product2>, x<cached0>, x<product2>
    umov x<cached0>, v15.d[1]
    adcs x<product3>, x<cached0>, x<product3>
    umov x<cached0>, v16.d[0]
    adcs x<product4>, x<cached0>, x<product4>
    umov x<cached0>, v16.d[1]
    adcs x<product5>, x<cached0>, x<product5>
    umov x<cached0>, v17.d[0]
    adcs x<product6>, x<cached0>, x<product6>
    umov x<cached0>, v17.d[1]
    adcs x<product7>, x<cached0>, x<product7>
    umov x<cached0>, v18.d[0]
    adcs x<product8>, x<cached0>, x<product8>
    umov x<cached0>, v18.d[1]
    adcs x<product9>, x<cached0>, x<product9>
    umov x<cached0>, v19.d[0]
    adc x<product10>, x<cached0>, x<product10>

    // Split at bit 320 using p = 48*2^320-1.

    // Sum the independent word residues because 2^64 is 1 modulo 3.
    // Two bits per table entry give the exact remainder of each suffix.
    // Each quotient word is (h_i - suffix_remainder) * inverse(3) modulo 2^64.
    mov x<reciprocal3>, #0xaaaaaaaaaaaaaaaa
    add x<reciprocal3>, x<reciprocal3>, #1
    movz x<residue_table>, #0x4924
    movk x<residue_table>, #0x92, lsl #16
    umulh x<quotient5>, x<product10>, x<reciprocal3>
    lsr x<quotient5>, x<quotient5>, #1
    add x<triple>, x<quotient5>, x<quotient5>, lsl #1
    sub x<word_residue>, x<product10>, x<triple>
    lsl x<residue_index>, x<word_residue>, #1
    umulh x<word_third>, x<product9>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<product9>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient4>, x<product9>, x<remainder>
    mul x<quotient4>, x<quotient4>, x<reciprocal3>
    umulh x<word_third>, x<product8>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<product8>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient3>, x<product8>, x<remainder>
    mul x<quotient3>, x<quotient3>, x<reciprocal3>
    umulh x<word_third>, x<product7>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<product7>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient2>, x<product7>, x<remainder>
    mul x<quotient2>, x<quotient2>, x<reciprocal3>
    umulh x<word_third>, x<product6>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<product6>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient1>, x<product6>, x<remainder>
    mul x<quotient1>, x<quotient1>, x<reciprocal3>
    umulh x<word_third>, x<product5>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<product5>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient0>, x<product5>, x<remainder>
    mul x<quotient0>, x<quotient0>, x<reciprocal3>

    // A division by 3 followed by a four-bit shift gives the quotient by 48.
    and x<quotient_low4>, x<quotient0>, #0xf
    add x<quotient_triple>, x<quotient_low4>, x<quotient_low4>, lsl #1
    add x<product5>, x<quotient_triple>, x<remainder>
    extr x<quotient480>, x<quotient1>, x<quotient0>, #4
    extr x<quotient481>, x<quotient2>, x<quotient1>, #4
    extr x<quotient482>, x<quotient3>, x<quotient2>, #4
    extr x<quotient483>, x<quotient4>, x<quotient3>, #4
    extr x<quotient484>, x<quotient5>, x<quotient4>, #4
    lsr x<quotient485>, x<quotient5>, #4
    adds x<product0>, x<product0>, x<quotient480>
    adcs x<product1>, x<product1>, x<quotient481>
    adcs x<product2>, x<product2>, x<quotient482>
    adcs x<product3>, x<product3>, x<quotient483>
    adcs x<product4>, x<product4>, x<quotient484>
    adc x<product5>, x<product5>, x<quotient485>
    mov x<magic48>, #171
    mul x<top_div48>, x<product5>, x<magic48>
    lsr x<top_div48>, x<top_div48>, #13
    add x<triple_top>, x<top_div48>, x<top_div48>, lsl #1
    sub x<product5>, x<product5>, x<triple_top>, lsl #4

    // P = L + r*2^324 <= p, and Q is a single word.
    // P+Q >= p exactly when P[1..5] = p[1..5] and Q >= UINT64_MAX-P[0].
    mov x<all_ones>, #0xffffffffffffffff
    mov x<modulus_top_plus_one>, #48
    and x<upper_pair_lo>, x<product1>, x<product2>
    and x<upper_pair_hi>, x<product3>, x<product4>
    and x<upper_ones>, x<upper_pair_lo>, x<upper_pair_hi>
    eor x<threshold>, x<product0>, x<all_ones>
    cmp x<product5>, #47
    ccmp x<upper_ones>, x<all_ones>, #0, eq
    ccmp x<top_div48>, x<threshold>, #0, eq
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    adcs x<product0>, x<product0>, x<top_div48>
    adcs x<product1>, x<product1>, xzr
    adcs x<product2>, x<product2>, xzr
    adcs x<product3>, x<product3>, xzr
    adcs x<product4>, x<product4>, xzr
    adc x<product5>, x<product5>, xzr
    sub x<product5>, x<product5>, x<top_correction>
    stp x<product0>, x<product1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<product2>, x<product3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<product4>, x<product5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone1_end:

slothy_zone2_begin:
    umov x<product0>, v20.d[1]
    umov x<product1>, v21.d[1]
    umov x<product2>, v22.d[1]
    umov x<product3>, v23.d[1]
    umov x<product4>, v24.d[1]
    umov x<product5>, v25.d[1]
    umov x<product6>, v26.d[1]
    umov x<product7>, v27.d[1]
    umov x<product8>, v28.d[1]
    umov x<product9>, v29.d[1]
    umov x<product10>, v30.d[1]
    umov x<cached0>, v14.d[0]
    adds x<product0>, x<cached0>, x<product0>
    umov x<cached0>, v14.d[1]
    adcs x<product1>, x<cached0>, x<product1>
    umov x<cached0>, v15.d[0]
    adcs x<product2>, x<cached0>, x<product2>
    umov x<cached0>, v15.d[1]
    adcs x<product3>, x<cached0>, x<product3>
    umov x<cached0>, v16.d[0]
    adcs x<product4>, x<cached0>, x<product4>
    umov x<cached0>, v16.d[1]
    adcs x<product5>, x<cached0>, x<product5>
    umov x<cached0>, v17.d[0]
    adcs x<product6>, x<cached0>, x<product6>
    umov x<cached0>, v17.d[1]
    adcs x<product7>, x<cached0>, x<product7>
    umov x<cached0>, v18.d[0]
    adcs x<product8>, x<cached0>, x<product8>
    umov x<cached0>, v18.d[1]
    adcs x<product9>, x<cached0>, x<product9>
    umov x<cached0>, v19.d[0]
    adc x<product10>, x<cached0>, x<product10>

    // Split at bit 320 using p = 48*2^320-1.

    // Sum the independent word residues because 2^64 is 1 modulo 3.
    // Two bits per table entry give the exact remainder of each suffix.
    // Each quotient word is (h_i - suffix_remainder) * inverse(3) modulo 2^64.
    mov x<reciprocal3>, #0xaaaaaaaaaaaaaaaa
    add x<reciprocal3>, x<reciprocal3>, #1
    movz x<residue_table>, #0x4924
    movk x<residue_table>, #0x92, lsl #16
    umulh x<quotient5>, x<product10>, x<reciprocal3>
    lsr x<quotient5>, x<quotient5>, #1
    add x<triple>, x<quotient5>, x<quotient5>, lsl #1
    sub x<word_residue>, x<product10>, x<triple>
    lsl x<residue_index>, x<word_residue>, #1
    umulh x<word_third>, x<product9>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<product9>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient4>, x<product9>, x<remainder>
    mul x<quotient4>, x<quotient4>, x<reciprocal3>
    umulh x<word_third>, x<product8>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<product8>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient3>, x<product8>, x<remainder>
    mul x<quotient3>, x<quotient3>, x<reciprocal3>
    umulh x<word_third>, x<product7>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<product7>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient2>, x<product7>, x<remainder>
    mul x<quotient2>, x<quotient2>, x<reciprocal3>
    umulh x<word_third>, x<product6>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<product6>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient1>, x<product6>, x<remainder>
    mul x<quotient1>, x<quotient1>, x<reciprocal3>
    umulh x<word_third>, x<product5>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<product5>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient0>, x<product5>, x<remainder>
    mul x<quotient0>, x<quotient0>, x<reciprocal3>

    // A division by 3 followed by a four-bit shift gives the quotient by 48.
    and x<quotient_low4>, x<quotient0>, #0xf
    add x<quotient_triple>, x<quotient_low4>, x<quotient_low4>, lsl #1
    add x<product5>, x<quotient_triple>, x<remainder>
    extr x<quotient480>, x<quotient1>, x<quotient0>, #4
    extr x<quotient481>, x<quotient2>, x<quotient1>, #4
    extr x<quotient482>, x<quotient3>, x<quotient2>, #4
    extr x<quotient483>, x<quotient4>, x<quotient3>, #4
    extr x<quotient484>, x<quotient5>, x<quotient4>, #4
    lsr x<quotient485>, x<quotient5>, #4
    adds x<product0>, x<product0>, x<quotient480>
    adcs x<product1>, x<product1>, x<quotient481>
    adcs x<product2>, x<product2>, x<quotient482>
    adcs x<product3>, x<product3>, x<quotient483>
    adcs x<product4>, x<product4>, x<quotient484>
    adc x<product5>, x<product5>, x<quotient485>
    mov x<magic48>, #171
    mul x<top_div48>, x<product5>, x<magic48>
    lsr x<top_div48>, x<top_div48>, #13
    add x<triple_top>, x<top_div48>, x<top_div48>, lsl #1
    sub x<product5>, x<product5>, x<triple_top>, lsl #4

    // P = L + r*2^324 <= p, and Q is a single word.
    // P+Q >= p exactly when P[1..5] = p[1..5] and Q >= UINT64_MAX-P[0].
    mov x<all_ones>, #0xffffffffffffffff
    mov x<modulus_top_plus_one>, #48
    and x<upper_pair_lo>, x<product1>, x<product2>
    and x<upper_pair_hi>, x<product3>, x<product4>
    and x<upper_ones>, x<upper_pair_lo>, x<upper_pair_hi>
    eor x<threshold>, x<product0>, x<all_ones>
    cmp x<product5>, #47
    ccmp x<upper_ones>, x<all_ones>, #0, eq
    ccmp x<top_div48>, x<threshold>, #0, eq
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    adcs x<product0>, x<product0>, x<top_div48>
    adcs x<product1>, x<product1>, xzr
    adcs x<product2>, x<product2>, xzr
    adcs x<product3>, x<product3>, xzr
    adcs x<product4>, x<product4>, xzr
    adc x<product5>, x<product5>, xzr
    sub x<product5>, x<product5>, x<top_correction>
    stp x<product0>, x<product1>, [x0, #48] // @slothy:writes=[field_buffers]
    stp x<product2>, x<product3>, [x0, #64] // @slothy:writes=[field_buffers]
    stp x<product4>, x<product5>, [x0, #80] // @slothy:writes=[field_buffers]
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
.size fe3t2p324m1_xp2a1_mul, .-fe3t2p324m1_xp2a1_mul
.section .note.GNU-stack,"",%progbits
