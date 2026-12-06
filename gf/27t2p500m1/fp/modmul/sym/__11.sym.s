// @id: gf_fp_27t2p500m1_modmul__11
// @tags: fp, neon, radix30, canonical, fmov-pack, carry-flags
// @parent: gf_fp_27t2p500m1_modmul__7
// @note: Keep each local 34-bit carry independent and propagate a single NZCV carry between adjacent 60-bit chunks.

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
    movi v<neon_zero>.16b, #0
    ext v<neon_first>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    ext v<neon_shift0>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    ext v<neon_shift1>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    ext v<neon_shift2>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    ext v<neon_shift3>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4

    // Coefficients 0 and 1.
    umull v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right0>.s[1]
    umov x<even>, v<neon_sum0>.d[0]
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #30
    and x<chunk>, x<even>, #0x3fffffff
    bfi x<chunk>, x<odd>, #30, #30
    lsr x<local_carry0>, x<odd>, #30
    mov x<product0>, x<chunk>

    // Coefficients 2 and 3.
    umull2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right0>.s[3]
    umov x<even>, v<neon_sum0>.d[0]
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #30
    and x<chunk>, x<even>, #0x3fffffff
    bfi x<chunk>, x<odd>, #30, #30
    lsr x<local_carry1>, x<odd>, #30
    orr x<biased_chunk>, x<chunk>, #0xf000000000000000
    adds x<chunk>, x<biased_chunk>, x<local_carry0>
    and x<chunk>, x<chunk>, #0xfffffffffffffff
    orr x<product0>, x<product0>, x<chunk>, lsl #60
    lsr x<product1>, x<chunk>, #4

    // Coefficients 4 and 5.
    umull v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right1>.s[1]
    umov x<even>, v<neon_sum0>.d[0]
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #30
    and x<chunk>, x<even>, #0x3fffffff
    bfi x<chunk>, x<odd>, #30, #30
    lsr x<local_carry2>, x<odd>, #30
    orr x<biased_chunk>, x<chunk>, #0xf000000000000000
    adcs x<chunk>, x<biased_chunk>, x<local_carry1>
    and x<chunk>, x<chunk>, #0xfffffffffffffff
    orr x<product1>, x<product1>, x<chunk>, lsl #56
    lsr x<product2>, x<chunk>, #8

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
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #30
    and x<chunk>, x<even>, #0x3fffffff
    bfi x<chunk>, x<odd>, #30, #30
    lsr x<local_carry3>, x<odd>, #30
    orr x<biased_chunk>, x<chunk>, #0xf000000000000000
    adcs x<chunk>, x<biased_chunk>, x<local_carry2>
    and x<chunk>, x<chunk>, #0xfffffffffffffff
    orr x<product2>, x<product2>, x<chunk>, lsl #52
    lsr x<product3>, x<chunk>, #12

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
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #30
    and x<chunk>, x<even>, #0x3fffffff
    bfi x<chunk>, x<odd>, #30, #30
    lsr x<local_carry4>, x<odd>, #30
    orr x<biased_chunk>, x<chunk>, #0xf000000000000000
    adcs x<chunk>, x<biased_chunk>, x<local_carry3>
    and x<chunk>, x<chunk>, #0xfffffffffffffff
    orr x<product3>, x<product3>, x<chunk>, lsl #48
    lsr x<product4>, x<chunk>, #16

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
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #30
    and x<chunk>, x<even>, #0x3fffffff
    bfi x<chunk>, x<odd>, #30, #30
    lsr x<local_carry5>, x<odd>, #30
    orr x<biased_chunk>, x<chunk>, #0xf000000000000000
    adcs x<chunk>, x<biased_chunk>, x<local_carry4>
    and x<chunk>, x<chunk>, #0xfffffffffffffff
    orr x<product4>, x<product4>, x<chunk>, lsl #44
    lsr x<product5>, x<chunk>, #20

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
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #30
    and x<chunk>, x<even>, #0x3fffffff
    bfi x<chunk>, x<odd>, #30, #30
    lsr x<local_carry6>, x<odd>, #30
    orr x<biased_chunk>, x<chunk>, #0xf000000000000000
    adcs x<chunk>, x<biased_chunk>, x<local_carry5>
    and x<chunk>, x<chunk>, #0xfffffffffffffff
    orr x<product5>, x<product5>, x<chunk>, lsl #40
    lsr x<product6>, x<chunk>, #24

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
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #30
    and x<chunk>, x<even>, #0x3fffffff
    bfi x<chunk>, x<odd>, #30, #30
    lsr x<local_carry7>, x<odd>, #30
    orr x<biased_chunk>, x<chunk>, #0xf000000000000000
    adcs x<chunk>, x<biased_chunk>, x<local_carry6>
    and x<chunk>, x<chunk>, #0xfffffffffffffff
    orr x<product6>, x<product6>, x<chunk>, lsl #36
    lsr x<product7>, x<chunk>, #28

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
    umov x<even>, v<neon_sum0>.d[0]
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #30
    and x<chunk>, x<even>, #0x3fffffff
    bfi x<chunk>, x<odd>, #30, #30
    lsr x<local_carry8>, x<odd>, #30
    orr x<biased_chunk>, x<chunk>, #0xf000000000000000
    adcs x<chunk>, x<biased_chunk>, x<local_carry7>
    and x<chunk>, x<chunk>, #0xfffffffffffffff
    orr x<product7>, x<product7>, x<chunk>, lsl #32
    mov x<raw_chunk8>, x<chunk>

    // Coefficients 18 and 19.
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right0>.s[2]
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
    umov x<even>, v<neon_sum0>.d[0]
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #30
    and x<chunk>, x<even>, #0x3fffffff
    bfi x<chunk>, x<odd>, #30, #30
    lsr x<local_carry9>, x<odd>, #30
    orr x<biased_chunk>, x<chunk>, #0xf000000000000000
    adcs x<chunk>, x<biased_chunk>, x<local_carry8>
    and x<chunk>, x<chunk>, #0xfffffffffffffff
    mov x<raw_chunk9>, x<chunk>

    // Coefficients 20 and 21.
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right1>.s[0]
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
    umov x<even>, v<neon_sum0>.d[0]
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #30
    and x<chunk>, x<even>, #0x3fffffff
    bfi x<chunk>, x<odd>, #30, #30
    lsr x<local_carry10>, x<odd>, #30
    orr x<biased_chunk>, x<chunk>, #0xf000000000000000
    adcs x<chunk>, x<biased_chunk>, x<local_carry9>
    and x<chunk>, x<chunk>, #0xfffffffffffffff
    mov x<raw_chunk10>, x<chunk>

    // Coefficients 22 and 23.
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right1>.s[2]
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
    umov x<even>, v<neon_sum0>.d[0]
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #30
    and x<chunk>, x<even>, #0x3fffffff
    bfi x<chunk>, x<odd>, #30, #30
    lsr x<local_carry11>, x<odd>, #30
    orr x<biased_chunk>, x<chunk>, #0xf000000000000000
    adcs x<chunk>, x<biased_chunk>, x<local_carry10>
    and x<chunk>, x<chunk>, #0xfffffffffffffff
    mov x<raw_chunk11>, x<chunk>

    // Coefficients 24 and 25.
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right2>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right3>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right4>.s[0]
    umov x<even>, v<neon_sum0>.d[0]
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #30
    and x<chunk>, x<even>, #0x3fffffff
    bfi x<chunk>, x<odd>, #30, #30
    lsr x<local_carry12>, x<odd>, #30
    orr x<biased_chunk>, x<chunk>, #0xf000000000000000
    adcs x<chunk>, x<biased_chunk>, x<local_carry11>
    and x<chunk>, x<chunk>, #0xfffffffffffffff
    mov x<raw_chunk12>, x<chunk>

    // Coefficients 26 and 27.
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right2>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right3>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right4>.s[0]
    umov x<even>, v<neon_sum0>.d[0]
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #30
    and x<chunk>, x<even>, #0x3fffffff
    bfi x<chunk>, x<odd>, #30, #30
    lsr x<local_carry13>, x<odd>, #30
    orr x<biased_chunk>, x<chunk>, #0xf000000000000000
    adcs x<chunk>, x<biased_chunk>, x<local_carry12>
    and x<chunk>, x<chunk>, #0xfffffffffffffff
    mov x<raw_chunk13>, x<chunk>

    // Coefficients 28 and 29.
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right3>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right4>.s[0]
    umov x<even>, v<neon_sum0>.d[0]
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #30
    and x<chunk>, x<even>, #0x3fffffff
    bfi x<chunk>, x<odd>, #30, #30
    lsr x<local_carry14>, x<odd>, #30
    orr x<biased_chunk>, x<chunk>, #0xf000000000000000
    adcs x<chunk>, x<biased_chunk>, x<local_carry13>
    and x<chunk>, x<chunk>, #0xfffffffffffffff
    mov x<raw_chunk14>, x<chunk>

    // Coefficients 30 and 31.
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right3>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right4>.s[0]
    umov x<even>, v<neon_sum0>.d[0]
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #30
    and x<chunk>, x<even>, #0x3fffffff
    bfi x<chunk>, x<odd>, #30, #30
    lsr x<local_carry15>, x<odd>, #30
    orr x<biased_chunk>, x<chunk>, #0xf000000000000000
    adcs x<chunk>, x<biased_chunk>, x<local_carry14>
    and x<chunk>, x<chunk>, #0xfffffffffffffff
    mov x<raw_chunk15>, x<chunk>

    // Coefficients 32 and 33.
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right4>.s[0]
    umov x<even>, v<neon_sum0>.d[0]
    adc x<even>, x<even>, x<local_carry15>
    mov x<raw_chunk16>, x<even>
    // A 64-bit radix step contributes -2 modulo 27. Fold each word at bit 54.
    mov x<inverse>, #0xda13
    movk x<inverse>, #0x684b, lsl #16
    movk x<inverse>, #0xa12f, lsl #32
    movk x<inverse>, #0x84bd, lsl #48
    lsl x<reciprocal>, x<inverse>, #1
    mov x<bias>, #0x3600000000000000
    lsr x<high_word>, x<raw_chunk15>, #48
    orr x<high_word>, x<high_word>, x<raw_chunk16>, lsl #12
    and x<folded>, x<high_word>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<high_word>, lsr #54
    mov x<suffix>, x<folded>
    umulh x<quotient7>, x<high_word>, x<reciprocal>
    lsr x<high_word>, x<raw_chunk14>, #44
    orr x<high_word>, x<high_word>, x<raw_chunk15>, lsl #16
    and x<folded>, x<high_word>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<high_word>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased_suffix>, x<suffix>, x<bias>
    umulh x<suffix_quotient>, x<biased_suffix>, x<reciprocal>
    sub x<difference>, x<high_word>, x<biased_suffix>
    madd x<quotient6>, x<difference>, x<inverse>, x<suffix_quotient>
    lsr x<high_word>, x<raw_chunk13>, #40
    orr x<high_word>, x<high_word>, x<raw_chunk14>, lsl #20
    and x<folded>, x<high_word>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<high_word>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased_suffix>, x<suffix>, x<bias>
    umulh x<suffix_quotient>, x<biased_suffix>, x<reciprocal>
    sub x<difference>, x<high_word>, x<biased_suffix>
    madd x<quotient5>, x<difference>, x<inverse>, x<suffix_quotient>
    lsr x<high_word>, x<raw_chunk12>, #36
    orr x<high_word>, x<high_word>, x<raw_chunk13>, lsl #24
    and x<folded>, x<high_word>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<high_word>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased_suffix>, x<suffix>, x<bias>
    umulh x<suffix_quotient>, x<biased_suffix>, x<reciprocal>
    sub x<difference>, x<high_word>, x<biased_suffix>
    madd x<quotient4>, x<difference>, x<inverse>, x<suffix_quotient>
    lsr x<high_word>, x<raw_chunk11>, #32
    orr x<high_word>, x<high_word>, x<raw_chunk12>, lsl #28
    and x<folded>, x<high_word>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<high_word>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased_suffix>, x<suffix>, x<bias>
    umulh x<suffix_quotient>, x<biased_suffix>, x<reciprocal>
    sub x<difference>, x<high_word>, x<biased_suffix>
    madd x<quotient3>, x<difference>, x<inverse>, x<suffix_quotient>
    lsr x<high_word>, x<raw_chunk10>, #28
    orr x<high_word>, x<high_word>, x<raw_chunk11>, lsl #32
    and x<folded>, x<high_word>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<high_word>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased_suffix>, x<suffix>, x<bias>
    umulh x<suffix_quotient>, x<biased_suffix>, x<reciprocal>
    sub x<difference>, x<high_word>, x<biased_suffix>
    madd x<quotient2>, x<difference>, x<inverse>, x<suffix_quotient>
    lsr x<high_word>, x<raw_chunk9>, #24
    orr x<high_word>, x<high_word>, x<raw_chunk10>, lsl #36
    and x<folded>, x<high_word>, #0x3fffffffffffff
    add x<folded>, x<folded>, x<high_word>, lsr #54
    sub x<suffix>, x<folded>, x<suffix>, lsl #1
    add x<biased_suffix>, x<suffix>, x<bias>
    umulh x<suffix_quotient>, x<biased_suffix>, x<reciprocal>
    sub x<difference>, x<high_word>, x<biased_suffix>
    madd x<quotient1>, x<difference>, x<inverse>, x<suffix_quotient>
    lsr x<high_word>, x<raw_chunk8>, #20
    orr x<high_word>, x<high_word>, x<raw_chunk9>, lsl #40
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
    // Form F+1. Its top limb alone decides the canonical correction.
    cmp x<product0>, x<product0>
    adcs x<product0>, x<product0>, x<quotient0>
    adcs x<product1>, x<product1>, x<quotient1>
    adcs x<product2>, x<product2>, x<quotient2>
    adcs x<product3>, x<product3>, x<quotient3>
    adcs x<product4>, x<product4>, x<quotient4>
    adcs x<product5>, x<product5>, x<quotient5>
    adcs x<product6>, x<product6>, x<quotient6>
    adc x<product7>, x<product7>, x<quotient7>
    mov x<modulus_top>, #0x1b0000000000000
    cmp x<product7>, x<modulus_top>
    csel x<correction>, x<modulus_top>, xzr, cs
    sbcs x<product0>, x<product0>, xzr
    sbcs x<product1>, x<product1>, xzr
    sbcs x<product2>, x<product2>, xzr
    sbcs x<product3>, x<product3>, xzr
    sbcs x<product4>, x<product4>, xzr
    sbcs x<product5>, x<product5>, xzr
    sbcs x<product6>, x<product6>, xzr
    sbc x<product7>, x<product7>, xzr
    sub x<product7>, x<product7>, x<correction>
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
