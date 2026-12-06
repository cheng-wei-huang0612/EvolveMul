// @id: gf_fp_27t2p500m1_modmul__12
// @tags: fp, neon, radix27, canonical, fmov-pack, aligned27
// @parent: gf_fp_27t2p500m1_modmul__3
// @note: Split the normalized radix-27 product at bit 486 and divide its native 54-bit chunks before the fourteen-bit final shift.

// x0 = out, x1 = a, x2 = b. Operands and results are canonical.
.text
.p2align 6
.global fe27t2p500m1_mul
.type fe27t2p500m1_mul, %function
fe27t2p500m1_mul:
    stp x19, x20, [sp, #-64]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
slothy_zone0_begin:
    // Four 27-bit digits occupy 13.5 bytes, alternating byte and half-byte starts.
    movi v<radix_mask>.16b, #255
    ushr v<radix_mask>.4s, v<radix_mask>.4s, #5
    movi v<tail_zero>.16b, #0
    ldp q<raw0>, q<raw1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp q<raw2>, q<raw3>, [x1, #32] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<raw0>.16b, v<raw0>.16b, #6
    ushr v<upper>.2d, v<upper>.2d, #6
    zip1 v<pairs>.2d, v<raw0>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #27
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<neon_left0>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<block>.16b, v<raw0>.16b, v<raw1>.16b, #13
    ushr v<lower>.2d, v<block>.2d, #4
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #2
    zip1 v<pairs>.2d, v<lower>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #27
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<neon_left1>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<block>.16b, v<raw1>.16b, v<raw2>.16b, #11
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #6
    ushr v<upper>.2d, v<upper>.2d, #6
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #27
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<neon_left2>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<block>.16b, v<raw2>.16b, v<raw3>.16b, #8
    ushr v<lower>.2d, v<block>.2d, #4
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #2
    zip1 v<pairs>.2d, v<lower>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #27
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<neon_left3>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<block>.16b, v<raw3>.16b, v<tail_zero>.16b, #6
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #6
    ushr v<upper>.2d, v<upper>.2d, #6
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #27
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<neon_left4>.16b, v<digits>.16b, v<radix_mask>.16b
    ldp q<raw0>, q<raw1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp q<raw2>, q<raw3>, [x2, #32] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<raw0>.16b, v<raw0>.16b, #6
    ushr v<upper>.2d, v<upper>.2d, #6
    zip1 v<pairs>.2d, v<raw0>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #27
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<neon_right0>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<block>.16b, v<raw0>.16b, v<raw1>.16b, #13
    ushr v<lower>.2d, v<block>.2d, #4
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #2
    zip1 v<pairs>.2d, v<lower>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #27
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<neon_right1>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<block>.16b, v<raw1>.16b, v<raw2>.16b, #11
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #6
    ushr v<upper>.2d, v<upper>.2d, #6
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #27
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<neon_right2>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<block>.16b, v<raw2>.16b, v<raw3>.16b, #8
    ushr v<lower>.2d, v<block>.2d, #4
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #2
    zip1 v<pairs>.2d, v<lower>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #27
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<neon_right3>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<block>.16b, v<raw3>.16b, v<tail_zero>.16b, #6
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #6
    ushr v<upper>.2d, v<upper>.2d, #6
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #27
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<neon_right4>.16b, v<digits>.16b, v<radix_mask>.16b
    movi v<neon_zero>.16b, #0
    ext v<neon_first>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    ext v<neon_shift0>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    ext v<neon_shift1>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    ext v<neon_shift2>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    ext v<neon_shift3>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    ext v<neon_shift4>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4

    // Coefficients 0 and 1.
    umull v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right0>.s[1]
    umov x<even>, v<neon_sum0>.d[0]
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #27
    and x<chunk>, x<even>, #0x7ffffff
    bfi x<chunk>, x<odd>, #27, #27
    lsr x<carry>, x<odd>, #27
    mov x<product0>, x<chunk>

    // Coefficients 2 and 3.
    umull2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right0>.s[3]
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #27
    and x<chunk>, x<even>, #0x7ffffff
    bfi x<chunk>, x<odd>, #27, #27
    lsr x<carry>, x<odd>, #27
    orr x<product0>, x<product0>, x<chunk>, lsl #54
    lsr x<product1>, x<chunk>, #10

    // Coefficients 4 and 5.
    umull v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right1>.s[1]
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #27
    and x<chunk>, x<even>, #0x7ffffff
    bfi x<chunk>, x<odd>, #27, #27
    lsr x<carry>, x<odd>, #27
    orr x<product1>, x<product1>, x<chunk>, lsl #44
    lsr x<product2>, x<chunk>, #20

    // Coefficients 6 and 7.
    umull2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right1>.s[3]
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #27
    and x<chunk>, x<even>, #0x7ffffff
    bfi x<chunk>, x<odd>, #27, #27
    lsr x<carry>, x<odd>, #27
    orr x<product2>, x<product2>, x<chunk>, lsl #34
    lsr x<product3>, x<chunk>, #30

    // Coefficients 8 and 9.
    umull v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right0>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right1>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right2>.s[1]
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #27
    and x<chunk>, x<even>, #0x7ffffff
    bfi x<chunk>, x<odd>, #27, #27
    lsr x<carry>, x<odd>, #27
    orr x<product3>, x<product3>, x<chunk>, lsl #24
    lsr x<product4>, x<chunk>, #40

    // Coefficients 10 and 11.
    umull2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right0>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right1>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right2>.s[3]
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #27
    and x<chunk>, x<even>, #0x7ffffff
    bfi x<chunk>, x<odd>, #27, #27
    lsr x<carry>, x<odd>, #27
    orr x<product4>, x<product4>, x<chunk>, lsl #14
    lsr x<product5>, x<chunk>, #50

    // Coefficients 12 and 13.
    umull v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right0>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right2>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right3>.s[1]
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #27
    and x<chunk>, x<even>, #0x7ffffff
    bfi x<chunk>, x<odd>, #27, #27
    lsr x<carry>, x<odd>, #27
    orr x<product5>, x<product5>, x<chunk>, lsl #4

    // Coefficients 14 and 15.
    umull2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right0>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right2>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right3>.s[3]
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #27
    and x<chunk>, x<even>, #0x7ffffff
    bfi x<chunk>, x<odd>, #27, #27
    lsr x<carry>, x<odd>, #27
    orr x<product5>, x<product5>, x<chunk>, lsl #58
    lsr x<product6>, x<chunk>, #6

    // Coefficients 16 and 17.
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right0>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right1>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right2>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right3>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right4>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right4>.s[1]
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #27
    and x<chunk>, x<even>, #0x7ffffff
    bfi x<chunk>, x<odd>, #27, #27
    lsr x<carry>, x<odd>, #27
    orr x<product6>, x<product6>, x<chunk>, lsl #48
    lsr x<product7>, x<chunk>, #16

    // Coefficients 18 and 19.
    umull2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift4>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right0>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right1>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right2>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right3>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right4>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right4>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right4>.s[2]
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #27
    and x<chunk>, x<even>, #0x7ffffff
    bfi x<chunk>, x<odd>, #27, #27
    lsr x<carry>, x<odd>, #27
    mov x<raw_chunk9>, x<chunk>

    // Coefficients 20 and 21.
    umull2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift4>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right1>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right2>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right3>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right4>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v<neon_right4>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right4>.s[2]
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #27
    and x<chunk>, x<even>, #0x7ffffff
    bfi x<chunk>, x<odd>, #27, #27
    lsr x<carry>, x<odd>, #27
    mov x<raw_chunk10>, x<chunk>

    // Coefficients 22 and 23.
    umull2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift4>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right1>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right2>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right3>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right4>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v<neon_right4>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right4>.s[2]
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #27
    and x<chunk>, x<even>, #0x7ffffff
    bfi x<chunk>, x<odd>, #27, #27
    lsr x<carry>, x<odd>, #27
    mov x<raw_chunk11>, x<chunk>

    // Coefficients 24 and 25.
    umull2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift4>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right2>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right3>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right4>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right4>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right4>.s[2]
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #27
    and x<chunk>, x<even>, #0x7ffffff
    bfi x<chunk>, x<odd>, #27, #27
    lsr x<carry>, x<odd>, #27
    mov x<raw_chunk12>, x<chunk>

    // Coefficients 26 and 27.
    umull2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift4>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right2>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right3>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right4>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right4>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right4>.s[2]
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #27
    and x<chunk>, x<even>, #0x7ffffff
    bfi x<chunk>, x<odd>, #27, #27
    lsr x<carry>, x<odd>, #27
    mov x<raw_chunk13>, x<chunk>

    // Coefficients 28 and 29.
    umull2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift4>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right3>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right4>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right4>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right4>.s[2]
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #27
    and x<chunk>, x<even>, #0x7ffffff
    bfi x<chunk>, x<odd>, #27, #27
    lsr x<carry>, x<odd>, #27
    mov x<raw_chunk14>, x<chunk>

    // Coefficients 30 and 31.
    umull2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift4>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right3>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right4>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right4>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right4>.s[2]
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #27
    and x<chunk>, x<even>, #0x7ffffff
    bfi x<chunk>, x<odd>, #27, #27
    lsr x<carry>, x<odd>, #27
    mov x<raw_chunk15>, x<chunk>

    // Coefficients 32 and 33.
    umull2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift4>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right4>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right4>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right4>.s[2]
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #27
    and x<chunk>, x<even>, #0x7ffffff
    bfi x<chunk>, x<odd>, #27, #27
    lsr x<carry>, x<odd>, #27
    mov x<raw_chunk16>, x<chunk>

    // Coefficients 34 and 35.
    umull2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right4>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift4>.2s, v<neon_right4>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right4>.s[2]
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #27
    and x<chunk>, x<even>, #0x7ffffff
    bfi x<chunk>, x<odd>, #27, #27
    lsr x<carry>, x<odd>, #27
    mov x<raw_chunk17>, x<chunk>

    // Coefficients 36 and 37.
    umull2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right4>.s[2]
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    mov x<raw_chunk18>, x<even>
    // S_i is the ordinary sum of the radix-2^54 high digits from i upwards.
    mov x<reciprocal>, #0xb426
    movk x<reciprocal>, #0xd097, lsl #16
    movk x<reciprocal>, #0x425e, lsl #32
    movk x<reciprocal>, #0x97b, lsl #48
    mov x<radix_factor>, #0x25ed
    movk x<radix_factor>, #0x97b4, lsl #16
    movk x<radix_factor>, #0x5ed0, lsl #32
    movk x<radix_factor>, #0x2, lsl #48
    mov x<prefix>, x<raw_chunk18>
    umulh x<quotient_digit9>, x<prefix>, x<reciprocal>
    add x<next_prefix>, x<prefix>, x<raw_chunk17>
    umulh x<prefix_quotient>, x<next_prefix>, x<reciprocal>
    madd x<quotient_digit8>, x<prefix>, x<radix_factor>, x<prefix_quotient>
    and x<quotient_digit8>, x<quotient_digit8>, #0x3fffffffffffff
    mov x<prefix>, x<next_prefix>
    add x<next_prefix>, x<prefix>, x<raw_chunk16>
    umulh x<prefix_quotient>, x<next_prefix>, x<reciprocal>
    madd x<quotient_digit7>, x<prefix>, x<radix_factor>, x<prefix_quotient>
    and x<quotient_digit7>, x<quotient_digit7>, #0x3fffffffffffff
    mov x<prefix>, x<next_prefix>
    add x<next_prefix>, x<prefix>, x<raw_chunk15>
    umulh x<prefix_quotient>, x<next_prefix>, x<reciprocal>
    madd x<quotient_digit6>, x<prefix>, x<radix_factor>, x<prefix_quotient>
    and x<quotient_digit6>, x<quotient_digit6>, #0x3fffffffffffff
    mov x<prefix>, x<next_prefix>
    add x<next_prefix>, x<prefix>, x<raw_chunk14>
    umulh x<prefix_quotient>, x<next_prefix>, x<reciprocal>
    madd x<quotient_digit5>, x<prefix>, x<radix_factor>, x<prefix_quotient>
    and x<quotient_digit5>, x<quotient_digit5>, #0x3fffffffffffff
    mov x<prefix>, x<next_prefix>
    add x<next_prefix>, x<prefix>, x<raw_chunk13>
    umulh x<prefix_quotient>, x<next_prefix>, x<reciprocal>
    madd x<quotient_digit4>, x<prefix>, x<radix_factor>, x<prefix_quotient>
    and x<quotient_digit4>, x<quotient_digit4>, #0x3fffffffffffff
    mov x<prefix>, x<next_prefix>
    add x<next_prefix>, x<prefix>, x<raw_chunk12>
    umulh x<prefix_quotient>, x<next_prefix>, x<reciprocal>
    madd x<quotient_digit3>, x<prefix>, x<radix_factor>, x<prefix_quotient>
    and x<quotient_digit3>, x<quotient_digit3>, #0x3fffffffffffff
    mov x<prefix>, x<next_prefix>
    add x<next_prefix>, x<prefix>, x<raw_chunk11>
    umulh x<prefix_quotient>, x<next_prefix>, x<reciprocal>
    madd x<quotient_digit2>, x<prefix>, x<radix_factor>, x<prefix_quotient>
    and x<quotient_digit2>, x<quotient_digit2>, #0x3fffffffffffff
    mov x<prefix>, x<next_prefix>
    add x<next_prefix>, x<prefix>, x<raw_chunk10>
    umulh x<prefix_quotient>, x<next_prefix>, x<reciprocal>
    madd x<quotient_digit1>, x<prefix>, x<radix_factor>, x<prefix_quotient>
    and x<quotient_digit1>, x<quotient_digit1>, #0x3fffffffffffff
    mov x<prefix>, x<next_prefix>
    add x<next_prefix>, x<prefix>, x<raw_chunk9>
    umulh x<prefix_quotient>, x<next_prefix>, x<reciprocal>
    madd x<quotient_digit0>, x<prefix>, x<radix_factor>, x<prefix_quotient>
    and x<quotient_digit0>, x<quotient_digit0>, #0x3fffffffffffff
    mov x<prefix>, x<next_prefix>
    mov x<divisor>, #27
    msub x<remainder>, x<prefix_quotient>, x<divisor>, x<prefix>
    and x<fragment>, x<quotient_digit0>, #0x3fff
    madd x<fragment>, x<fragment>, x<divisor>, x<remainder>
    lsr x<quotient0>, x<quotient_digit0>, #14
    orr x<quotient0>, x<quotient0>, x<quotient_digit1>, lsl #40
    lsr x<quotient1>, x<quotient_digit1>, #24
    orr x<quotient1>, x<quotient1>, x<quotient_digit2>, lsl #30
    lsr x<quotient2>, x<quotient_digit2>, #34
    orr x<quotient2>, x<quotient2>, x<quotient_digit3>, lsl #20
    lsr x<quotient3>, x<quotient_digit3>, #44
    orr x<quotient3>, x<quotient3>, x<quotient_digit4>, lsl #10
    mov x<quotient4>, x<quotient_digit5>
    orr x<quotient4>, x<quotient4>, x<quotient_digit6>, lsl #54
    lsr x<quotient5>, x<quotient_digit6>, #10
    orr x<quotient5>, x<quotient5>, x<quotient_digit7>, lsl #44
    lsr x<quotient6>, x<quotient_digit7>, #20
    orr x<quotient6>, x<quotient6>, x<quotient_digit8>, lsl #34
    lsr x<quotient7>, x<quotient_digit8>, #30
    orr x<quotient7>, x<quotient7>, x<quotient_digit9>, lsl #24
    orr x<product7>, x<product7>, x<fragment>, lsl #38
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

    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #64
    ret
.size fe27t2p500m1_mul, .-fe27t2p500m1_mul
.section .note.GNU-stack,"",%progbits
