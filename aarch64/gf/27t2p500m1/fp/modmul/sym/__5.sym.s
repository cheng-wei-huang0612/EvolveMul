// @id: gf_fp_27t2p500m1_modmul__5
// @tags: fp, neon, radix30, canonical, fmov-pack, karatsuba
// @parent: gf_fp_27t2p500m1_modmul__4
// @note: Split the radix-30 polynomials after eight digits and form their cross coefficients with a signed difference product.

// x0 = out, x1 = a, x2 = b. Operands and results are canonical.
.text
.p2align 6
.global fe27t2p500m1_mul
.type fe27t2p500m1_mul, %function
fe27t2p500m1_mul:
    stp x19, x20, [sp, #-128]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp d8, d9, [sp, #64]
    stp d10, d11, [sp, #80]
    stp d12, d13, [sp, #96]
    stp d14, d15, [sp, #112]
slothy_zone0_begin:
    // Four 30-bit digits occupy 15 bytes. Realign the four blocks in registers.
    movi v<radix_mask>.16b, #255
    ushr v<radix_mask>.4s, v<radix_mask>.4s, #2
    movi v<tail_zero>.16b, #0
    ldp q<raw0>, q<raw1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp q<raw2>, q<raw3>, [x1, #32] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<raw0>.16b, v<raw0>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<raw0>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<neon_left0>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<block>.16b, v<raw0>.16b, v<raw1>.16b, #15
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<neon_left1>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<block>.16b, v<raw1>.16b, v<raw2>.16b, #14
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<neon_left2>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<block>.16b, v<raw2>.16b, v<raw3>.16b, #13
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<neon_left3>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<neon_left4>.16b, v<raw3>.16b, v<tail_zero>.16b, #12
    ldp q<raw0>, q<raw1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp q<raw2>, q<raw3>, [x2, #32] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<raw0>.16b, v<raw0>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<raw0>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<neon_right0>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<block>.16b, v<raw0>.16b, v<raw1>.16b, #15
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<neon_right1>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<block>.16b, v<raw1>.16b, v<raw2>.16b, #14
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<neon_right2>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<block>.16b, v<raw2>.16b, v<raw3>.16b, #13
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<neon_right3>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<neon_right4>.16b, v<raw3>.16b, v<tail_zero>.16b, #12
    // A = A0 + u^8*A1. Accumulation modulo 2^64 preserves every final unsigned column.
    movi v<poly_zero>.16b, #0
    ext v<low_first>.16b, v<poly_zero>.16b, v<neon_left0>.16b, #12
    ext v<low_shift0>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    ext v<low_shift1>.16b, v<neon_left1>.16b, v<poly_zero>.16b, #4
    smull v<poly_low0>.2d, v<neon_left0>.2s, v<neon_right0>.s[0]
    smlal v<poly_low0>.2d, v<low_first>.2s, v<neon_right0>.s[1]
    smull2 v<poly_low1>.2d, v<neon_left0>.4s, v<neon_right0>.s[0]
    smlal v<poly_low1>.2d, v<low_shift0>.2s, v<neon_right0>.s[1]
    smlal v<poly_low1>.2d, v<neon_left0>.2s, v<neon_right0>.s[2]
    smlal v<poly_low1>.2d, v<low_first>.2s, v<neon_right0>.s[3]
    smull v<poly_low2>.2d, v<neon_left1>.2s, v<neon_right0>.s[0]
    smlal2 v<poly_low2>.2d, v<low_shift0>.4s, v<neon_right0>.s[1]
    smlal2 v<poly_low2>.2d, v<neon_left0>.4s, v<neon_right0>.s[2]
    smlal v<poly_low2>.2d, v<low_shift0>.2s, v<neon_right0>.s[3]
    smlal v<poly_low2>.2d, v<neon_left0>.2s, v<neon_right1>.s[0]
    smlal v<poly_low2>.2d, v<low_first>.2s, v<neon_right1>.s[1]
    smull2 v<poly_low3>.2d, v<neon_left1>.4s, v<neon_right0>.s[0]
    smlal v<poly_low3>.2d, v<low_shift1>.2s, v<neon_right0>.s[1]
    smlal v<poly_low3>.2d, v<neon_left1>.2s, v<neon_right0>.s[2]
    smlal2 v<poly_low3>.2d, v<low_shift0>.4s, v<neon_right0>.s[3]
    smlal2 v<poly_low3>.2d, v<neon_left0>.4s, v<neon_right1>.s[0]
    smlal v<poly_low3>.2d, v<low_shift0>.2s, v<neon_right1>.s[1]
    smlal v<poly_low3>.2d, v<neon_left0>.2s, v<neon_right1>.s[2]
    smlal v<poly_low3>.2d, v<low_first>.2s, v<neon_right1>.s[3]
    smull2 v<poly_low4>.2d, v<low_shift1>.4s, v<neon_right0>.s[1]
    smlal2 v<poly_low4>.2d, v<neon_left1>.4s, v<neon_right0>.s[2]
    smlal v<poly_low4>.2d, v<low_shift1>.2s, v<neon_right0>.s[3]
    smlal v<poly_low4>.2d, v<neon_left1>.2s, v<neon_right1>.s[0]
    smlal2 v<poly_low4>.2d, v<low_shift0>.4s, v<neon_right1>.s[1]
    smlal2 v<poly_low4>.2d, v<neon_left0>.4s, v<neon_right1>.s[2]
    smlal v<poly_low4>.2d, v<low_shift0>.2s, v<neon_right1>.s[3]
    smull2 v<poly_low5>.2d, v<low_shift1>.4s, v<neon_right0>.s[3]
    smlal2 v<poly_low5>.2d, v<neon_left1>.4s, v<neon_right1>.s[0]
    smlal v<poly_low5>.2d, v<low_shift1>.2s, v<neon_right1>.s[1]
    smlal v<poly_low5>.2d, v<neon_left1>.2s, v<neon_right1>.s[2]
    smlal2 v<poly_low5>.2d, v<low_shift0>.4s, v<neon_right1>.s[3]
    smull2 v<poly_low6>.2d, v<low_shift1>.4s, v<neon_right1>.s[1]
    smlal2 v<poly_low6>.2d, v<neon_left1>.4s, v<neon_right1>.s[2]
    smlal v<poly_low6>.2d, v<low_shift1>.2s, v<neon_right1>.s[3]
    smull2 v<poly_low7>.2d, v<low_shift1>.4s, v<neon_right1>.s[3]
    sub v<left_difference0>.4s, v<neon_left2>.4s, v<neon_left0>.4s
    sub v<left_difference1>.4s, v<neon_left3>.4s, v<neon_left1>.4s
    sub v<right_difference0>.4s, v<neon_right2>.4s, v<neon_right0>.4s
    sub v<right_difference1>.4s, v<neon_right3>.4s, v<neon_right1>.4s
    ext v<high_first>.16b, v<poly_zero>.16b, v<neon_left2>.16b, #12
    ext v<high_shift0>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    ext v<high_shift1>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    smull v<poly_high0>.2d, v<neon_left2>.2s, v<neon_right2>.s[0]
    smlal v<poly_high0>.2d, v<high_first>.2s, v<neon_right2>.s[1]
    smull2 v<poly_high1>.2d, v<neon_left2>.4s, v<neon_right2>.s[0]
    smlal v<poly_high1>.2d, v<high_shift0>.2s, v<neon_right2>.s[1]
    smlal v<poly_high1>.2d, v<neon_left2>.2s, v<neon_right2>.s[2]
    smlal v<poly_high1>.2d, v<high_first>.2s, v<neon_right2>.s[3]
    smull v<poly_high2>.2d, v<neon_left3>.2s, v<neon_right2>.s[0]
    smlal2 v<poly_high2>.2d, v<high_shift0>.4s, v<neon_right2>.s[1]
    smlal2 v<poly_high2>.2d, v<neon_left2>.4s, v<neon_right2>.s[2]
    smlal v<poly_high2>.2d, v<high_shift0>.2s, v<neon_right2>.s[3]
    smlal v<poly_high2>.2d, v<neon_left2>.2s, v<neon_right3>.s[0]
    smlal v<poly_high2>.2d, v<high_first>.2s, v<neon_right3>.s[1]
    smull2 v<poly_high3>.2d, v<neon_left3>.4s, v<neon_right2>.s[0]
    smlal v<poly_high3>.2d, v<high_shift1>.2s, v<neon_right2>.s[1]
    smlal v<poly_high3>.2d, v<neon_left3>.2s, v<neon_right2>.s[2]
    smlal2 v<poly_high3>.2d, v<high_shift0>.4s, v<neon_right2>.s[3]
    smlal2 v<poly_high3>.2d, v<neon_left2>.4s, v<neon_right3>.s[0]
    smlal v<poly_high3>.2d, v<high_shift0>.2s, v<neon_right3>.s[1]
    smlal v<poly_high3>.2d, v<neon_left2>.2s, v<neon_right3>.s[2]
    smlal v<poly_high3>.2d, v<high_first>.2s, v<neon_right3>.s[3]
    smull v<poly_high4>.2d, v<neon_left4>.2s, v<neon_right2>.s[0]
    smlal2 v<poly_high4>.2d, v<high_shift1>.4s, v<neon_right2>.s[1]
    smlal2 v<poly_high4>.2d, v<neon_left3>.4s, v<neon_right2>.s[2]
    smlal v<poly_high4>.2d, v<high_shift1>.2s, v<neon_right2>.s[3]
    smlal v<poly_high4>.2d, v<neon_left3>.2s, v<neon_right3>.s[0]
    smlal2 v<poly_high4>.2d, v<high_shift0>.4s, v<neon_right3>.s[1]
    smlal2 v<poly_high4>.2d, v<neon_left2>.4s, v<neon_right3>.s[2]
    smlal v<poly_high4>.2d, v<high_shift0>.2s, v<neon_right3>.s[3]
    smlal v<poly_high4>.2d, v<neon_left2>.2s, v<neon_right4>.s[0]
    smull v<poly_high5>.2d, v<neon_left4>.2s, v<neon_right2>.s[2]
    smlal2 v<poly_high5>.2d, v<high_shift1>.4s, v<neon_right2>.s[3]
    smlal2 v<poly_high5>.2d, v<neon_left3>.4s, v<neon_right3>.s[0]
    smlal v<poly_high5>.2d, v<high_shift1>.2s, v<neon_right3>.s[1]
    smlal v<poly_high5>.2d, v<neon_left3>.2s, v<neon_right3>.s[2]
    smlal2 v<poly_high5>.2d, v<high_shift0>.4s, v<neon_right3>.s[3]
    smlal2 v<poly_high5>.2d, v<neon_left2>.4s, v<neon_right4>.s[0]
    smull v<poly_high6>.2d, v<neon_left4>.2s, v<neon_right3>.s[0]
    smlal2 v<poly_high6>.2d, v<high_shift1>.4s, v<neon_right3>.s[1]
    smlal2 v<poly_high6>.2d, v<neon_left3>.4s, v<neon_right3>.s[2]
    smlal v<poly_high6>.2d, v<high_shift1>.2s, v<neon_right3>.s[3]
    smlal v<poly_high6>.2d, v<neon_left3>.2s, v<neon_right4>.s[0]
    smull v<poly_high7>.2d, v<neon_left4>.2s, v<neon_right3>.s[2]
    smlal2 v<poly_high7>.2d, v<high_shift1>.4s, v<neon_right3>.s[3]
    smlal2 v<poly_high7>.2d, v<neon_left3>.4s, v<neon_right4>.s[0]
    smull v<poly_high8>.2d, v<neon_left4>.2s, v<neon_right4>.s[0]
    ext v<difference_first>.16b, v<poly_zero>.16b, v<left_difference0>.16b, #12
    ext v<difference_shift0>.16b, v<left_difference0>.16b, v<left_difference1>.16b, #4
    ext v<difference_shift1>.16b, v<left_difference1>.16b, v<neon_left4>.16b, #4

    // Coefficients 0 and 1.
    umov x<even>, v<poly_low0>.d[0]
    umov x<odd>, v<poly_low0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #30
    and x<chunk>, x<even>, #0x3fffffff
    bfi x<chunk>, x<odd>, #30, #30
    lsr x<carry>, x<odd>, #30
    mov x<product0>, x<chunk>

    // Coefficients 2 and 3.
    umov x<even>, v<poly_low1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<poly_low1>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #30
    and x<chunk>, x<even>, #0x3fffffff
    bfi x<chunk>, x<odd>, #30, #30
    lsr x<carry>, x<odd>, #30
    orr x<product0>, x<product0>, x<chunk>, lsl #60
    lsr x<product1>, x<chunk>, #4

    // Coefficients 4 and 5.
    umov x<even>, v<poly_low2>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<poly_low2>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #30
    and x<chunk>, x<even>, #0x3fffffff
    bfi x<chunk>, x<odd>, #30, #30
    lsr x<carry>, x<odd>, #30
    orr x<product1>, x<product1>, x<chunk>, lsl #56
    lsr x<product2>, x<chunk>, #8

    // Coefficients 6 and 7.
    umov x<even>, v<poly_low3>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<poly_low3>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #30
    and x<chunk>, x<even>, #0x3fffffff
    bfi x<chunk>, x<odd>, #30, #30
    lsr x<carry>, x<odd>, #30
    orr x<product2>, x<product2>, x<chunk>, lsl #52
    lsr x<product3>, x<chunk>, #12

    // Coefficients 8 and 9.
    smull v<poly_difference>.2d, v<left_difference0>.2s, v<right_difference0>.s[0]
    smlal v<poly_difference>.2d, v<difference_first>.2s, v<right_difference0>.s[1]
    sub v<combined>.2d, v<poly_low0>.2d, v<poly_difference>.2d
    add v<combined>.2d, v<combined>.2d, v<poly_high0>.2d
    add v<combined>.2d, v<combined>.2d, v<poly_low4>.2d
    umov x<even>, v<combined>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<combined>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #30
    and x<chunk>, x<even>, #0x3fffffff
    bfi x<chunk>, x<odd>, #30, #30
    lsr x<carry>, x<odd>, #30
    orr x<product3>, x<product3>, x<chunk>, lsl #48
    lsr x<product4>, x<chunk>, #16

    // Coefficients 10 and 11.
    smull2 v<poly_difference>.2d, v<left_difference0>.4s, v<right_difference0>.s[0]
    smlal v<poly_difference>.2d, v<difference_shift0>.2s, v<right_difference0>.s[1]
    smlal v<poly_difference>.2d, v<left_difference0>.2s, v<right_difference0>.s[2]
    smlal v<poly_difference>.2d, v<difference_first>.2s, v<right_difference0>.s[3]
    sub v<combined>.2d, v<poly_low1>.2d, v<poly_difference>.2d
    add v<combined>.2d, v<combined>.2d, v<poly_high1>.2d
    add v<combined>.2d, v<combined>.2d, v<poly_low5>.2d
    umov x<even>, v<combined>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<combined>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #30
    and x<chunk>, x<even>, #0x3fffffff
    bfi x<chunk>, x<odd>, #30, #30
    lsr x<carry>, x<odd>, #30
    orr x<product4>, x<product4>, x<chunk>, lsl #44
    lsr x<product5>, x<chunk>, #20

    // Coefficients 12 and 13.
    smull v<poly_difference>.2d, v<left_difference1>.2s, v<right_difference0>.s[0]
    smlal2 v<poly_difference>.2d, v<difference_shift0>.4s, v<right_difference0>.s[1]
    smlal2 v<poly_difference>.2d, v<left_difference0>.4s, v<right_difference0>.s[2]
    smlal v<poly_difference>.2d, v<difference_shift0>.2s, v<right_difference0>.s[3]
    smlal v<poly_difference>.2d, v<left_difference0>.2s, v<right_difference1>.s[0]
    smlal v<poly_difference>.2d, v<difference_first>.2s, v<right_difference1>.s[1]
    sub v<combined>.2d, v<poly_low2>.2d, v<poly_difference>.2d
    add v<combined>.2d, v<combined>.2d, v<poly_high2>.2d
    add v<combined>.2d, v<combined>.2d, v<poly_low6>.2d
    umov x<even>, v<combined>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<combined>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #30
    and x<chunk>, x<even>, #0x3fffffff
    bfi x<chunk>, x<odd>, #30, #30
    lsr x<carry>, x<odd>, #30
    orr x<product5>, x<product5>, x<chunk>, lsl #40
    lsr x<product6>, x<chunk>, #24

    // Coefficients 14 and 15.
    smull2 v<poly_difference>.2d, v<left_difference1>.4s, v<right_difference0>.s[0]
    smlal v<poly_difference>.2d, v<difference_shift1>.2s, v<right_difference0>.s[1]
    smlal v<poly_difference>.2d, v<left_difference1>.2s, v<right_difference0>.s[2]
    smlal2 v<poly_difference>.2d, v<difference_shift0>.4s, v<right_difference0>.s[3]
    smlal2 v<poly_difference>.2d, v<left_difference0>.4s, v<right_difference1>.s[0]
    smlal v<poly_difference>.2d, v<difference_shift0>.2s, v<right_difference1>.s[1]
    smlal v<poly_difference>.2d, v<left_difference0>.2s, v<right_difference1>.s[2]
    smlal v<poly_difference>.2d, v<difference_first>.2s, v<right_difference1>.s[3]
    sub v<combined>.2d, v<poly_low3>.2d, v<poly_difference>.2d
    add v<combined>.2d, v<combined>.2d, v<poly_high3>.2d
    add v<combined>.2d, v<combined>.2d, v<poly_low7>.2d
    umov x<even>, v<combined>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<combined>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #30
    and x<chunk>, x<even>, #0x3fffffff
    bfi x<chunk>, x<odd>, #30, #30
    lsr x<carry>, x<odd>, #30
    orr x<product6>, x<product6>, x<chunk>, lsl #36
    lsr x<product7>, x<chunk>, #28

    // Coefficients 16 and 17.
    smull v<poly_difference>.2d, v<neon_left4>.2s, v<right_difference0>.s[0]
    smlal2 v<poly_difference>.2d, v<difference_shift1>.4s, v<right_difference0>.s[1]
    smlal2 v<poly_difference>.2d, v<left_difference1>.4s, v<right_difference0>.s[2]
    smlal v<poly_difference>.2d, v<difference_shift1>.2s, v<right_difference0>.s[3]
    smlal v<poly_difference>.2d, v<left_difference1>.2s, v<right_difference1>.s[0]
    smlal2 v<poly_difference>.2d, v<difference_shift0>.4s, v<right_difference1>.s[1]
    smlal2 v<poly_difference>.2d, v<left_difference0>.4s, v<right_difference1>.s[2]
    smlal v<poly_difference>.2d, v<difference_shift0>.2s, v<right_difference1>.s[3]
    smlal v<poly_difference>.2d, v<left_difference0>.2s, v<neon_right4>.s[0]
    sub v<combined>.2d, v<poly_low4>.2d, v<poly_difference>.2d
    add v<combined>.2d, v<combined>.2d, v<poly_high4>.2d
    add v<combined>.2d, v<combined>.2d, v<poly_high0>.2d
    umov x<even>, v<combined>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<combined>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #30
    and x<chunk>, x<even>, #0x3fffffff
    bfi x<chunk>, x<odd>, #30, #30
    lsr x<carry>, x<odd>, #30
    orr x<product7>, x<product7>, x<chunk>, lsl #32
    lsr x<product8>, x<chunk>, #32

    // Coefficients 18 and 19.
    smull v<poly_difference>.2d, v<neon_left4>.2s, v<right_difference0>.s[2]
    smlal2 v<poly_difference>.2d, v<difference_shift1>.4s, v<right_difference0>.s[3]
    smlal2 v<poly_difference>.2d, v<left_difference1>.4s, v<right_difference1>.s[0]
    smlal v<poly_difference>.2d, v<difference_shift1>.2s, v<right_difference1>.s[1]
    smlal v<poly_difference>.2d, v<left_difference1>.2s, v<right_difference1>.s[2]
    smlal2 v<poly_difference>.2d, v<difference_shift0>.4s, v<right_difference1>.s[3]
    smlal2 v<poly_difference>.2d, v<left_difference0>.4s, v<neon_right4>.s[0]
    sub v<combined>.2d, v<poly_low5>.2d, v<poly_difference>.2d
    add v<combined>.2d, v<combined>.2d, v<poly_high5>.2d
    add v<combined>.2d, v<combined>.2d, v<poly_high1>.2d
    umov x<even>, v<combined>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<combined>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #30
    and x<chunk>, x<even>, #0x3fffffff
    bfi x<chunk>, x<odd>, #30, #30
    lsr x<carry>, x<odd>, #30
    orr x<product8>, x<product8>, x<chunk>, lsl #28
    lsr x<product9>, x<chunk>, #36

    // Coefficients 20 and 21.
    smull v<poly_difference>.2d, v<neon_left4>.2s, v<right_difference1>.s[0]
    smlal2 v<poly_difference>.2d, v<difference_shift1>.4s, v<right_difference1>.s[1]
    smlal2 v<poly_difference>.2d, v<left_difference1>.4s, v<right_difference1>.s[2]
    smlal v<poly_difference>.2d, v<difference_shift1>.2s, v<right_difference1>.s[3]
    smlal v<poly_difference>.2d, v<left_difference1>.2s, v<neon_right4>.s[0]
    sub v<combined>.2d, v<poly_low6>.2d, v<poly_difference>.2d
    add v<combined>.2d, v<combined>.2d, v<poly_high6>.2d
    add v<combined>.2d, v<combined>.2d, v<poly_high2>.2d
    umov x<even>, v<combined>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<combined>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #30
    and x<chunk>, x<even>, #0x3fffffff
    bfi x<chunk>, x<odd>, #30, #30
    lsr x<carry>, x<odd>, #30
    orr x<product9>, x<product9>, x<chunk>, lsl #24
    lsr x<product10>, x<chunk>, #40

    // Coefficients 22 and 23.
    smull v<poly_difference>.2d, v<neon_left4>.2s, v<right_difference1>.s[2]
    smlal2 v<poly_difference>.2d, v<difference_shift1>.4s, v<right_difference1>.s[3]
    smlal2 v<poly_difference>.2d, v<left_difference1>.4s, v<neon_right4>.s[0]
    sub v<combined>.2d, v<poly_low7>.2d, v<poly_difference>.2d
    add v<combined>.2d, v<combined>.2d, v<poly_high7>.2d
    add v<combined>.2d, v<combined>.2d, v<poly_high3>.2d
    umov x<even>, v<combined>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<combined>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #30
    and x<chunk>, x<even>, #0x3fffffff
    bfi x<chunk>, x<odd>, #30, #30
    lsr x<carry>, x<odd>, #30
    orr x<product10>, x<product10>, x<chunk>, lsl #20
    lsr x<product11>, x<chunk>, #44

    // Coefficients 24 and 25.
    umov x<even>, v<poly_high4>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<poly_high4>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #30
    and x<chunk>, x<even>, #0x3fffffff
    bfi x<chunk>, x<odd>, #30, #30
    lsr x<carry>, x<odd>, #30
    orr x<product11>, x<product11>, x<chunk>, lsl #16
    lsr x<product12>, x<chunk>, #48

    // Coefficients 26 and 27.
    umov x<even>, v<poly_high5>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<poly_high5>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #30
    and x<chunk>, x<even>, #0x3fffffff
    bfi x<chunk>, x<odd>, #30, #30
    lsr x<carry>, x<odd>, #30
    orr x<product12>, x<product12>, x<chunk>, lsl #12
    lsr x<product13>, x<chunk>, #52

    // Coefficients 28 and 29.
    umov x<even>, v<poly_high6>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<poly_high6>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #30
    and x<chunk>, x<even>, #0x3fffffff
    bfi x<chunk>, x<odd>, #30, #30
    lsr x<carry>, x<odd>, #30
    orr x<product13>, x<product13>, x<chunk>, lsl #8
    lsr x<product14>, x<chunk>, #56

    // Coefficients 30 and 31.
    umov x<even>, v<poly_high7>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<poly_high7>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #30
    and x<chunk>, x<even>, #0x3fffffff
    bfi x<chunk>, x<odd>, #30, #30
    lsr x<carry>, x<odd>, #30
    orr x<product14>, x<product14>, x<chunk>, lsl #4

    // Coefficients 32 and 33.
    umov x<even>, v<poly_high8>.d[0]
    add x<even>, x<even>, x<carry>
    mov x<product15>, x<even>
    // A 64-bit radix step contributes -2 modulo 27. Fold each word at bit 54.
    mov x<reciprocal>, #0xb426
    movk x<reciprocal>, #0xd097, lsl #16
    movk x<reciprocal>, #0x425e, lsl #32
    movk x<reciprocal>, #0x97b, lsl #48
    mov x<inverse>, #0xda13
    movk x<inverse>, #0x684b, lsl #16
    movk x<inverse>, #0xa12f, lsl #32
    movk x<inverse>, #0x84bd, lsl #48
    mov x<bias>, #0x3600000000000000
    extr x<high_word>, x<product15>, x<product14>, #52
    and x<folded>, x<high_word>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<high_word>, lsr #54
    mov x<suffix>, x<folded>
    add x<biased_suffix>, x<suffix>, x<bias>
    umulh x<suffix_quotient>, x<biased_suffix>, x<reciprocal>
    sub x<difference>, x<high_word>, x<biased_suffix>
    madd x<quotient7>, x<difference>, x<inverse>, x<suffix_quotient>
    extr x<high_word>, x<product14>, x<product13>, #52
    and x<folded>, x<high_word>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<high_word>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased_suffix>, x<suffix>, x<bias>
    umulh x<suffix_quotient>, x<biased_suffix>, x<reciprocal>
    sub x<difference>, x<high_word>, x<biased_suffix>
    madd x<quotient6>, x<difference>, x<inverse>, x<suffix_quotient>
    extr x<high_word>, x<product13>, x<product12>, #52
    and x<folded>, x<high_word>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<high_word>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased_suffix>, x<suffix>, x<bias>
    umulh x<suffix_quotient>, x<biased_suffix>, x<reciprocal>
    sub x<difference>, x<high_word>, x<biased_suffix>
    madd x<quotient5>, x<difference>, x<inverse>, x<suffix_quotient>
    extr x<high_word>, x<product12>, x<product11>, #52
    and x<folded>, x<high_word>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<high_word>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased_suffix>, x<suffix>, x<bias>
    umulh x<suffix_quotient>, x<biased_suffix>, x<reciprocal>
    sub x<difference>, x<high_word>, x<biased_suffix>
    madd x<quotient4>, x<difference>, x<inverse>, x<suffix_quotient>
    extr x<high_word>, x<product11>, x<product10>, #52
    and x<folded>, x<high_word>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<high_word>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased_suffix>, x<suffix>, x<bias>
    umulh x<suffix_quotient>, x<biased_suffix>, x<reciprocal>
    sub x<difference>, x<high_word>, x<biased_suffix>
    madd x<quotient3>, x<difference>, x<inverse>, x<suffix_quotient>
    extr x<high_word>, x<product10>, x<product9>, #52
    and x<folded>, x<high_word>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<high_word>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased_suffix>, x<suffix>, x<bias>
    umulh x<suffix_quotient>, x<biased_suffix>, x<reciprocal>
    sub x<difference>, x<high_word>, x<biased_suffix>
    madd x<quotient2>, x<difference>, x<inverse>, x<suffix_quotient>
    extr x<high_word>, x<product9>, x<product8>, #52
    and x<folded>, x<high_word>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<high_word>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased_suffix>, x<suffix>, x<bias>
    umulh x<suffix_quotient>, x<biased_suffix>, x<reciprocal>
    sub x<difference>, x<high_word>, x<biased_suffix>
    madd x<quotient1>, x<difference>, x<inverse>, x<suffix_quotient>
    extr x<high_word>, x<product8>, x<product7>, #52
    and x<folded>, x<high_word>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<high_word>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased_suffix>, x<suffix>, x<bias>
    umulh x<suffix_quotient>, x<biased_suffix>, x<reciprocal>
    sub x<difference>, x<high_word>, x<biased_suffix>
    madd x<quotient0>, x<difference>, x<inverse>, x<suffix_quotient>
    mov x<divisor>, #27
    msub x<remainder>, x<suffix_quotient>, x<divisor>, x<biased_suffix>
    and x<product7>, x<product7>, #0xfffffffffffff
    orr x<product7>, x<product7>, x<remainder>, lsl #52
    adds x<product0>, x<product0>, x<quotient0>
    adcs x<product1>, x<product1>, x<quotient1>
    adcs x<product2>, x<product2>, x<quotient2>
    adcs x<product3>, x<product3>, x<quotient3>
    adcs x<product4>, x<product4>, x<quotient4>
    adcs x<product5>, x<product5>, x<quotient5>
    adcs x<product6>, x<product6>, x<quotient6>
    adc x<product7>, x<product7>, x<quotient7>
    adds x<reduced0>, x<product0>, #1
    adcs x<reduced1>, x<product1>, xzr
    adcs x<reduced2>, x<product2>, xzr
    adcs x<reduced3>, x<product3>, xzr
    adcs x<reduced4>, x<product4>, xzr
    adcs x<reduced5>, x<product5>, xzr
    adcs x<reduced6>, x<product6>, xzr
    adc x<reduced7>, x<product7>, xzr
    mov x<modulus_top_plus_one>, #0x1b0000000000000
    subs x<reduced7>, x<reduced7>, x<modulus_top_plus_one>
    csel x<product0>, x<reduced0>, x<product0>, cs
    csel x<product1>, x<reduced1>, x<product1>, cs
    csel x<product2>, x<reduced2>, x<product2>, cs
    csel x<product3>, x<reduced3>, x<product3>, cs
    csel x<product4>, x<reduced4>, x<product4>, cs
    csel x<product5>, x<reduced5>, x<product5>, cs
    csel x<product6>, x<reduced6>, x<product6>, cs
    csel x<product7>, x<reduced7>, x<product7>, cs
    stp x<product0>, x<product1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<product2>, x<product3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<product4>, x<product5>, [x0, #32] // @slothy:writes=[field_buffers]
    stp x<product6>, x<product7>, [x0, #48] // @slothy:writes=[field_buffers]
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
.size fe27t2p500m1_mul, .-fe27t2p500m1_mul
.section .note.GNU-stack,"",%progbits
