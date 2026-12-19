// @id: gf_fp2_17t2p664m1_xp2a1_montsqr_ulazy2p_ucano__2
// @tags: fp2, montgomery, square, neon, radix28, ulazy2p-ucano, paired-products
// @parent: gf_fp2_17t2p664m1_xp2a1_montsqr_ulazy2p_ucano__1
// @note: Share vector input loads with the two streaming radix-28 folds.

// x0 = out, x1 = a. Inputs are in [0,2p), outputs are in [0,p), and R = 2^704.
.text
.p2align 6
.global fe17t2p664m1_xp2a1_montsqr_ulazy2p_ucano
.type fe17t2p664m1_xp2a1_montsqr_ulazy2p_ucano, %function
fe17t2p664m1_xp2a1_montsqr_ulazy2p_ucano:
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
    // Fold at bit 644 with multiplier 17825792, then divide by 2^60 modulo p.
    movi v<radix_mask>.16b, #255
    ushr v<radix_mask>.4s, v<radix_mask>.4s, #4
    movi v<input_zero>.16b, #0
    ldr q<raw0>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr q<raw1>, [x1, #16] // @slothy:reads=[field_buffers]
    ldr q<raw2>, [x1, #32] // @slothy:reads=[field_buffers]
    ldr q<raw3>, [x1, #48] // @slothy:reads=[field_buffers]
    ldr q<raw4>, [x1, #64] // @slothy:reads=[field_buffers]
    ldr d<raw5>, [x1, #80] // @slothy:reads=[field_buffers]
    ext v<second>.16b, v<raw0>.16b, v<raw0>.16b, #7
    zip1 v<pairs>.2d, v<raw0>.2d, v<second>.2d
    ushr v<odd_digits>.2d, v<pairs>.2d, #28
    trn1 v<digit>.4s, v<pairs>.4s, v<odd_digits>.4s
    and v<a0>.16b, v<digit>.16b, v<radix_mask>.16b
    ext v<window>.16b, v<raw0>.16b, v<raw1>.16b, #14
    ext v<second>.16b, v<window>.16b, v<window>.16b, #7
    zip1 v<pairs>.2d, v<window>.2d, v<second>.2d
    ushr v<odd_digits>.2d, v<pairs>.2d, #28
    trn1 v<digit>.4s, v<pairs>.4s, v<odd_digits>.4s
    and v<a1>.16b, v<digit>.16b, v<radix_mask>.16b
    ext v<window>.16b, v<raw1>.16b, v<raw2>.16b, #12
    ext v<second>.16b, v<window>.16b, v<window>.16b, #7
    zip1 v<pairs>.2d, v<window>.2d, v<second>.2d
    ushr v<odd_digits>.2d, v<pairs>.2d, #28
    trn1 v<digit>.4s, v<pairs>.4s, v<odd_digits>.4s
    and v<a2>.16b, v<digit>.16b, v<radix_mask>.16b
    ext v<window>.16b, v<raw2>.16b, v<raw3>.16b, #10
    ext v<second>.16b, v<window>.16b, v<window>.16b, #7
    zip1 v<pairs>.2d, v<window>.2d, v<second>.2d
    ushr v<odd_digits>.2d, v<pairs>.2d, #28
    trn1 v<digit>.4s, v<pairs>.4s, v<odd_digits>.4s
    and v<a3>.16b, v<digit>.16b, v<radix_mask>.16b
    ext v<window>.16b, v<raw3>.16b, v<raw4>.16b, #8
    ext v<second>.16b, v<window>.16b, v<window>.16b, #7
    zip1 v<pairs>.2d, v<window>.2d, v<second>.2d
    ushr v<odd_digits>.2d, v<pairs>.2d, #28
    trn1 v<digit>.4s, v<pairs>.4s, v<odd_digits>.4s
    and v<a4>.16b, v<digit>.16b, v<radix_mask>.16b
    ext v<window>.16b, v<raw4>.16b, v<raw5>.16b, #6
    ext v<second>.16b, v<window>.16b, v<window>.16b, #7
    zip1 v<pairs>.2d, v<window>.2d, v<second>.2d
    ushr v<odd_digits>.2d, v<pairs>.2d, #28
    trn1 v<digit>.4s, v<pairs>.4s, v<odd_digits>.4s
    and v<a5>.16b, v<digit>.16b, v<radix_mask>.16b
    ldr q<raw0>, [x1, #88] // @slothy:reads=[field_buffers]
    ldr q<raw1>, [x1, #104] // @slothy:reads=[field_buffers]
    ldr q<raw2>, [x1, #120] // @slothy:reads=[field_buffers]
    ldr q<raw3>, [x1, #136] // @slothy:reads=[field_buffers]
    ldr q<raw4>, [x1, #152] // @slothy:reads=[field_buffers]
    ldr d<raw5>, [x1, #168] // @slothy:reads=[field_buffers]
    ext v<second>.16b, v<raw0>.16b, v<raw0>.16b, #7
    zip1 v<pairs>.2d, v<raw0>.2d, v<second>.2d
    ushr v<odd_digits>.2d, v<pairs>.2d, #28
    trn1 v<digit>.4s, v<pairs>.4s, v<odd_digits>.4s
    and v<b0>.16b, v<digit>.16b, v<radix_mask>.16b
    ext v<window>.16b, v<raw0>.16b, v<raw1>.16b, #14
    ext v<second>.16b, v<window>.16b, v<window>.16b, #7
    zip1 v<pairs>.2d, v<window>.2d, v<second>.2d
    ushr v<odd_digits>.2d, v<pairs>.2d, #28
    trn1 v<digit>.4s, v<pairs>.4s, v<odd_digits>.4s
    and v<b1>.16b, v<digit>.16b, v<radix_mask>.16b
    ext v<window>.16b, v<raw1>.16b, v<raw2>.16b, #12
    ext v<second>.16b, v<window>.16b, v<window>.16b, #7
    zip1 v<pairs>.2d, v<window>.2d, v<second>.2d
    ushr v<odd_digits>.2d, v<pairs>.2d, #28
    trn1 v<digit>.4s, v<pairs>.4s, v<odd_digits>.4s
    and v<b2>.16b, v<digit>.16b, v<radix_mask>.16b
    ext v<window>.16b, v<raw2>.16b, v<raw3>.16b, #10
    ext v<second>.16b, v<window>.16b, v<window>.16b, #7
    zip1 v<pairs>.2d, v<window>.2d, v<second>.2d
    ushr v<odd_digits>.2d, v<pairs>.2d, #28
    trn1 v<digit>.4s, v<pairs>.4s, v<odd_digits>.4s
    and v<b3>.16b, v<digit>.16b, v<radix_mask>.16b
    ext v<window>.16b, v<raw3>.16b, v<raw4>.16b, #8
    ext v<second>.16b, v<window>.16b, v<window>.16b, #7
    zip1 v<pairs>.2d, v<window>.2d, v<second>.2d
    ushr v<odd_digits>.2d, v<pairs>.2d, #28
    trn1 v<digit>.4s, v<pairs>.4s, v<odd_digits>.4s
    and v<b4>.16b, v<digit>.16b, v<radix_mask>.16b
    ext v<window>.16b, v<raw4>.16b, v<raw5>.16b, #6
    ext v<second>.16b, v<window>.16b, v<window>.16b, #7
    zip1 v<pairs>.2d, v<window>.2d, v<second>.2d
    ushr v<odd_digits>.2d, v<pairs>.2d, #28
    trn1 v<digit>.4s, v<pairs>.4s, v<odd_digits>.4s
    and v<b5>.16b, v<digit>.16b, v<radix_mask>.16b
    add v<sum0>.4s, v<a0>.4s, v<b0>.4s
    sub v<difference0>.4s, v<a0>.4s, v<b0>.4s
    mov x<bias_bits>, #0xfffc
    movk x<bias_bits>, #0x1fff, lsl #16
    movk x<bias_bits>, #0xfffe, lsl #32
    movk x<bias_bits>, #0x1fff, lsl #48
    fmov d<bias_top>, x<bias_bits>
    mov x<bias_bits>, #0xfffe
    movk x<bias_bits>, #0x1fff, lsl #16
    movk x<bias_bits>, #0xfffe, lsl #32
    movk x<bias_bits>, #0x1fff, lsl #48
    ins v<bias_top>.d[1], x<bias_bits>
    add v<difference0>.4s, v<difference0>.4s, v<bias_top>.4s
    shl v<twice_a>.4s, v<a0>.4s, #1
    zip1 v<left0>.4s, v<sum0>.4s, v<twice_a>.4s
    zip1 v<right0>.4s, v<difference0>.4s, v<b0>.4s
    zip2 v<left1>.4s, v<sum0>.4s, v<twice_a>.4s
    zip2 v<right1>.4s, v<difference0>.4s, v<b0>.4s
    add v<sum1>.4s, v<a1>.4s, v<b1>.4s
    sub v<difference1>.4s, v<a1>.4s, v<b1>.4s
    mov x<bias_bits>, #0xfffe
    movk x<bias_bits>, #0x1fff, lsl #16
    movk x<bias_bits>, #0xfffe, lsl #32
    movk x<bias_bits>, #0x1fff, lsl #48
    fmov d<bias_top>, x<bias_bits>
    mov x<bias_bits>, #0xfffe
    movk x<bias_bits>, #0x1fff, lsl #16
    movk x<bias_bits>, #0xfffe, lsl #32
    movk x<bias_bits>, #0x1fff, lsl #48
    ins v<bias_top>.d[1], x<bias_bits>
    add v<difference1>.4s, v<difference1>.4s, v<bias_top>.4s
    shl v<twice_a>.4s, v<a1>.4s, #1
    zip1 v<left2>.4s, v<sum1>.4s, v<twice_a>.4s
    zip1 v<right2>.4s, v<difference1>.4s, v<b1>.4s
    zip2 v<left3>.4s, v<sum1>.4s, v<twice_a>.4s
    zip2 v<right3>.4s, v<difference1>.4s, v<b1>.4s
    add v<sum2>.4s, v<a2>.4s, v<b2>.4s
    sub v<difference2>.4s, v<a2>.4s, v<b2>.4s
    add v<difference2>.4s, v<difference2>.4s, v<bias_top>.4s
    shl v<twice_a>.4s, v<a2>.4s, #1
    zip1 v<left4>.4s, v<sum2>.4s, v<twice_a>.4s
    zip1 v<right4>.4s, v<difference2>.4s, v<b2>.4s
    zip2 v<left5>.4s, v<sum2>.4s, v<twice_a>.4s
    zip2 v<right5>.4s, v<difference2>.4s, v<b2>.4s
    add v<sum3>.4s, v<a3>.4s, v<b3>.4s
    sub v<difference3>.4s, v<a3>.4s, v<b3>.4s
    add v<difference3>.4s, v<difference3>.4s, v<bias_top>.4s
    shl v<twice_a>.4s, v<a3>.4s, #1
    zip1 v<left6>.4s, v<sum3>.4s, v<twice_a>.4s
    zip1 v<right6>.4s, v<difference3>.4s, v<b3>.4s
    zip2 v<left7>.4s, v<sum3>.4s, v<twice_a>.4s
    zip2 v<right7>.4s, v<difference3>.4s, v<b3>.4s
    add v<sum4>.4s, v<a4>.4s, v<b4>.4s
    sub v<difference4>.4s, v<a4>.4s, v<b4>.4s
    add v<difference4>.4s, v<difference4>.4s, v<bias_top>.4s
    shl v<twice_a>.4s, v<a4>.4s, #1
    zip1 v<left8>.4s, v<sum4>.4s, v<twice_a>.4s
    zip1 v<right8>.4s, v<difference4>.4s, v<b4>.4s
    zip2 v<left9>.4s, v<sum4>.4s, v<twice_a>.4s
    zip2 v<right9>.4s, v<difference4>.4s, v<b4>.4s
    add v<sum5>.4s, v<a5>.4s, v<b5>.4s
    sub v<difference5>.4s, v<a5>.4s, v<b5>.4s
    mov x<bias_bits>, #0xfffe
    movk x<bias_bits>, #0x1fff, lsl #16
    movk x<bias_bits>, #0xfffe, lsl #32
    movk x<bias_bits>, #0x1fff, lsl #48
    fmov d<bias_top>, x<bias_bits>
    mov x<bias_bits>, #0xfffe
    movk x<bias_bits>, #0x1fff, lsl #16
    movk x<bias_bits>, #0xfffe, lsl #32
    movk x<bias_bits>, #0x43f, lsl #48
    ins v<bias_top>.d[1], x<bias_bits>
    add v<difference5>.4s, v<difference5>.4s, v<bias_top>.4s
    shl v<twice_a>.4s, v<a5>.4s, #1
    zip1 v<left10>.4s, v<sum5>.4s, v<twice_a>.4s
    zip1 v<right10>.4s, v<difference5>.4s, v<b5>.4s
    zip2 v<left11>.4s, v<sum5>.4s, v<twice_a>.4s
    zip2 v<right11>.4s, v<difference5>.4s, v<b5>.4s
    movi v<fold_mask>.16b, #255
    ushr v<fold_mask>.4s, v<fold_mask>.4s, #4
    // Accumulate column 0 of both products.
    umull v<column0>.2d, v<left0>.2s, v<right0>.2s
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    // Accumulate column 1 of both products.
    ext v<swapped>.16b, v<right0>.16b, v<right0>.16b, #8
    umull2 v<column0>.2d, v<left0>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left0>.2s, v<swapped>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    uzp1 v<low0>.4s, v<previous>.4s, v<column0>.4s
    and v<low0>.16b, v<low0>.16b, v<fold_mask>.16b
    umov x<held_low0>, v<low0>.d[0]
    umov x<held_high0>, v<low0>.d[1]
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    // Accumulate column 2 of both products.
    umull v<column0>.2d, v<left1>.2s, v<right0>.2s
    umlal2 v<column0>.2d, v<left0>.4s, v<right0>.4s
    umlal v<column0>.2d, v<left0>.2s, v<right1>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    // Accumulate column 3 of both products.
    ext v<swapped>.16b, v<right0>.16b, v<right0>.16b, #8
    umull2 v<column0>.2d, v<left1>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right1>.16b, v<right1>.16b, #8
    umlal2 v<column0>.2d, v<left0>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left0>.2s, v<swapped>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    uzp1 v<low1>.4s, v<previous>.4s, v<column0>.4s
    and v<low1>.16b, v<low1>.16b, v<fold_mask>.16b
    umov x<held_low1>, v<low1>.d[0]
    umov x<held_high1>, v<low1>.d[1]
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    // Accumulate column 4 of both products.
    umull v<column0>.2d, v<left2>.2s, v<right0>.2s
    umlal2 v<column0>.2d, v<left1>.4s, v<right0>.4s
    umlal v<column0>.2d, v<left1>.2s, v<right1>.2s
    umlal2 v<column0>.2d, v<left0>.4s, v<right1>.4s
    umlal v<column0>.2d, v<left0>.2s, v<right2>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    // Accumulate column 5 of both products.
    ext v<swapped>.16b, v<right0>.16b, v<right0>.16b, #8
    umull2 v<column0>.2d, v<left2>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right1>.16b, v<right1>.16b, #8
    umlal2 v<column0>.2d, v<left1>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right2>.16b, v<right2>.16b, #8
    umlal2 v<column0>.2d, v<left0>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left0>.2s, v<swapped>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    uzp1 v<low2>.4s, v<previous>.4s, v<column0>.4s
    and v<low2>.16b, v<low2>.16b, v<fold_mask>.16b
    umov x<held_low2>, v<low2>.d[0]
    umov x<held_high2>, v<low2>.d[1]
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    // Accumulate column 6 of both products.
    umull v<column0>.2d, v<left3>.2s, v<right0>.2s
    umlal2 v<column0>.2d, v<left2>.4s, v<right0>.4s
    umlal v<column0>.2d, v<left2>.2s, v<right1>.2s
    umlal2 v<column0>.2d, v<left1>.4s, v<right1>.4s
    umlal v<column0>.2d, v<left1>.2s, v<right2>.2s
    umlal2 v<column0>.2d, v<left0>.4s, v<right2>.4s
    umlal v<column0>.2d, v<left0>.2s, v<right3>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    // Accumulate column 7 of both products.
    ext v<swapped>.16b, v<right0>.16b, v<right0>.16b, #8
    umull2 v<column0>.2d, v<left3>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right1>.16b, v<right1>.16b, #8
    umlal2 v<column0>.2d, v<left2>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right2>.16b, v<right2>.16b, #8
    umlal2 v<column0>.2d, v<left1>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right3>.16b, v<right3>.16b, #8
    umlal2 v<column0>.2d, v<left0>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left0>.2s, v<swapped>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    uzp1 v<low3>.4s, v<previous>.4s, v<column0>.4s
    and v<low3>.16b, v<low3>.16b, v<fold_mask>.16b
    umov x<held_low3>, v<low3>.d[0]
    umov x<held_high3>, v<low3>.d[1]
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    // Accumulate column 8 of both products.
    umull v<column0>.2d, v<left4>.2s, v<right0>.2s
    umlal2 v<column0>.2d, v<left3>.4s, v<right0>.4s
    umlal v<column0>.2d, v<left3>.2s, v<right1>.2s
    umlal2 v<column0>.2d, v<left2>.4s, v<right1>.4s
    umlal v<column0>.2d, v<left2>.2s, v<right2>.2s
    umlal2 v<column0>.2d, v<left1>.4s, v<right2>.4s
    umlal v<column0>.2d, v<left1>.2s, v<right3>.2s
    umlal2 v<column0>.2d, v<left0>.4s, v<right3>.4s
    umlal v<column0>.2d, v<left0>.2s, v<right4>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    // Accumulate column 9 of both products.
    ext v<swapped>.16b, v<right0>.16b, v<right0>.16b, #8
    umull2 v<column0>.2d, v<left4>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right1>.16b, v<right1>.16b, #8
    umlal2 v<column0>.2d, v<left3>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right2>.16b, v<right2>.16b, #8
    umlal2 v<column0>.2d, v<left2>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right3>.16b, v<right3>.16b, #8
    umlal2 v<column0>.2d, v<left1>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right4>.16b, v<right4>.16b, #8
    umlal2 v<column0>.2d, v<left0>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left0>.2s, v<swapped>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    uzp1 v<low4>.4s, v<previous>.4s, v<column0>.4s
    and v<low4>.16b, v<low4>.16b, v<fold_mask>.16b
    umov x<held_low4>, v<low4>.d[0]
    umov x<held_high4>, v<low4>.d[1]
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    // Accumulate column 10 of both products.
    umull v<column0>.2d, v<left5>.2s, v<right0>.2s
    umlal2 v<column0>.2d, v<left4>.4s, v<right0>.4s
    umlal v<column0>.2d, v<left4>.2s, v<right1>.2s
    umlal2 v<column0>.2d, v<left3>.4s, v<right1>.4s
    umlal v<column0>.2d, v<left3>.2s, v<right2>.2s
    umlal2 v<column0>.2d, v<left2>.4s, v<right2>.4s
    umlal v<column0>.2d, v<left2>.2s, v<right3>.2s
    umlal2 v<column0>.2d, v<left1>.4s, v<right3>.4s
    umlal v<column0>.2d, v<left1>.2s, v<right4>.2s
    umlal2 v<column0>.2d, v<left0>.4s, v<right4>.4s
    umlal v<column0>.2d, v<left0>.2s, v<right5>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    // Accumulate column 11 of both products.
    ext v<swapped>.16b, v<right0>.16b, v<right0>.16b, #8
    umull2 v<column0>.2d, v<left5>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right1>.16b, v<right1>.16b, #8
    umlal2 v<column0>.2d, v<left4>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right2>.16b, v<right2>.16b, #8
    umlal2 v<column0>.2d, v<left3>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right3>.16b, v<right3>.16b, #8
    umlal2 v<column0>.2d, v<left2>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right4>.16b, v<right4>.16b, #8
    umlal2 v<column0>.2d, v<left1>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right5>.16b, v<right5>.16b, #8
    umlal2 v<column0>.2d, v<left0>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left0>.2s, v<swapped>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    uzp1 v<low5>.4s, v<previous>.4s, v<column0>.4s
    and v<low5>.16b, v<low5>.16b, v<fold_mask>.16b
    umov x<held_low5>, v<low5>.d[0]
    umov x<held_high5>, v<low5>.d[1]
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    // Accumulate column 12 of both products.
    umull v<column0>.2d, v<left6>.2s, v<right0>.2s
    umlal2 v<column0>.2d, v<left5>.4s, v<right0>.4s
    umlal v<column0>.2d, v<left5>.2s, v<right1>.2s
    umlal2 v<column0>.2d, v<left4>.4s, v<right1>.4s
    umlal v<column0>.2d, v<left4>.2s, v<right2>.2s
    umlal2 v<column0>.2d, v<left3>.4s, v<right2>.4s
    umlal v<column0>.2d, v<left3>.2s, v<right3>.2s
    umlal2 v<column0>.2d, v<left2>.4s, v<right3>.4s
    umlal v<column0>.2d, v<left2>.2s, v<right4>.2s
    umlal2 v<column0>.2d, v<left1>.4s, v<right4>.4s
    umlal v<column0>.2d, v<left1>.2s, v<right5>.2s
    umlal2 v<column0>.2d, v<left0>.4s, v<right5>.4s
    umlal v<column0>.2d, v<left0>.2s, v<right6>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    // Accumulate column 13 of both products.
    ext v<swapped>.16b, v<right0>.16b, v<right0>.16b, #8
    umull2 v<column0>.2d, v<left6>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left6>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right1>.16b, v<right1>.16b, #8
    umlal2 v<column0>.2d, v<left5>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right2>.16b, v<right2>.16b, #8
    umlal2 v<column0>.2d, v<left4>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right3>.16b, v<right3>.16b, #8
    umlal2 v<column0>.2d, v<left3>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right4>.16b, v<right4>.16b, #8
    umlal2 v<column0>.2d, v<left2>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right5>.16b, v<right5>.16b, #8
    umlal2 v<column0>.2d, v<left1>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right6>.16b, v<right6>.16b, #8
    umlal2 v<column0>.2d, v<left0>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left0>.2s, v<swapped>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    uzp1 v<low6>.4s, v<previous>.4s, v<column0>.4s
    and v<low6>.16b, v<low6>.16b, v<fold_mask>.16b
    umov x<held_low6>, v<low6>.d[0]
    umov x<held_high6>, v<low6>.d[1]
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    // Accumulate column 14 of both products.
    umull v<column0>.2d, v<left7>.2s, v<right0>.2s
    umlal2 v<column0>.2d, v<left6>.4s, v<right0>.4s
    umlal v<column0>.2d, v<left6>.2s, v<right1>.2s
    umlal2 v<column0>.2d, v<left5>.4s, v<right1>.4s
    umlal v<column0>.2d, v<left5>.2s, v<right2>.2s
    umlal2 v<column0>.2d, v<left4>.4s, v<right2>.4s
    umlal v<column0>.2d, v<left4>.2s, v<right3>.2s
    umlal2 v<column0>.2d, v<left3>.4s, v<right3>.4s
    umlal v<column0>.2d, v<left3>.2s, v<right4>.2s
    umlal2 v<column0>.2d, v<left2>.4s, v<right4>.4s
    umlal v<column0>.2d, v<left2>.2s, v<right5>.2s
    umlal2 v<column0>.2d, v<left1>.4s, v<right5>.4s
    umlal v<column0>.2d, v<left1>.2s, v<right6>.2s
    umlal2 v<column0>.2d, v<left0>.4s, v<right6>.4s
    umlal v<column0>.2d, v<left0>.2s, v<right7>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    // Accumulate column 15 of both products.
    ext v<swapped>.16b, v<right0>.16b, v<right0>.16b, #8
    umull2 v<column0>.2d, v<left7>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left7>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right1>.16b, v<right1>.16b, #8
    umlal2 v<column0>.2d, v<left6>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left6>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right2>.16b, v<right2>.16b, #8
    umlal2 v<column0>.2d, v<left5>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right3>.16b, v<right3>.16b, #8
    umlal2 v<column0>.2d, v<left4>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right4>.16b, v<right4>.16b, #8
    umlal2 v<column0>.2d, v<left3>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right5>.16b, v<right5>.16b, #8
    umlal2 v<column0>.2d, v<left2>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right6>.16b, v<right6>.16b, #8
    umlal2 v<column0>.2d, v<left1>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right7>.16b, v<right7>.16b, #8
    umlal2 v<column0>.2d, v<left0>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left0>.2s, v<swapped>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    uzp1 v<low7>.4s, v<previous>.4s, v<column0>.4s
    and v<low7>.16b, v<low7>.16b, v<fold_mask>.16b
    umov x<held_low7>, v<low7>.d[0]
    umov x<held_high7>, v<low7>.d[1]
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    // Accumulate column 16 of both products.
    umull v<column0>.2d, v<left8>.2s, v<right0>.2s
    umlal2 v<column0>.2d, v<left7>.4s, v<right0>.4s
    umlal v<column0>.2d, v<left7>.2s, v<right1>.2s
    umlal2 v<column0>.2d, v<left6>.4s, v<right1>.4s
    umlal v<column0>.2d, v<left6>.2s, v<right2>.2s
    umlal2 v<column0>.2d, v<left5>.4s, v<right2>.4s
    umlal v<column0>.2d, v<left5>.2s, v<right3>.2s
    umlal2 v<column0>.2d, v<left4>.4s, v<right3>.4s
    umlal v<column0>.2d, v<left4>.2s, v<right4>.2s
    umlal2 v<column0>.2d, v<left3>.4s, v<right4>.4s
    umlal v<column0>.2d, v<left3>.2s, v<right5>.2s
    umlal2 v<column0>.2d, v<left2>.4s, v<right5>.4s
    umlal v<column0>.2d, v<left2>.2s, v<right6>.2s
    umlal2 v<column0>.2d, v<left1>.4s, v<right6>.4s
    umlal v<column0>.2d, v<left1>.2s, v<right7>.2s
    umlal2 v<column0>.2d, v<left0>.4s, v<right7>.4s
    umlal v<column0>.2d, v<left0>.2s, v<right8>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    // Accumulate column 17 of both products.
    ext v<swapped>.16b, v<right0>.16b, v<right0>.16b, #8
    umull2 v<column0>.2d, v<left8>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left8>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right1>.16b, v<right1>.16b, #8
    umlal2 v<column0>.2d, v<left7>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left7>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right2>.16b, v<right2>.16b, #8
    umlal2 v<column0>.2d, v<left6>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left6>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right3>.16b, v<right3>.16b, #8
    umlal2 v<column0>.2d, v<left5>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right4>.16b, v<right4>.16b, #8
    umlal2 v<column0>.2d, v<left4>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right5>.16b, v<right5>.16b, #8
    umlal2 v<column0>.2d, v<left3>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right6>.16b, v<right6>.16b, #8
    umlal2 v<column0>.2d, v<left2>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right7>.16b, v<right7>.16b, #8
    umlal2 v<column0>.2d, v<left1>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right8>.16b, v<right8>.16b, #8
    umlal2 v<column0>.2d, v<left0>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left0>.2s, v<swapped>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    uzp1 v<low8>.4s, v<previous>.4s, v<column0>.4s
    and v<low8>.16b, v<low8>.16b, v<fold_mask>.16b
    umov x<held_low8>, v<low8>.d[0]
    umov x<held_high8>, v<low8>.d[1]
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    // Accumulate column 18 of both products.
    umull v<column0>.2d, v<left9>.2s, v<right0>.2s
    umlal2 v<column0>.2d, v<left8>.4s, v<right0>.4s
    umlal v<column0>.2d, v<left8>.2s, v<right1>.2s
    umlal2 v<column0>.2d, v<left7>.4s, v<right1>.4s
    umlal v<column0>.2d, v<left7>.2s, v<right2>.2s
    umlal2 v<column0>.2d, v<left6>.4s, v<right2>.4s
    umlal v<column0>.2d, v<left6>.2s, v<right3>.2s
    umlal2 v<column0>.2d, v<left5>.4s, v<right3>.4s
    umlal v<column0>.2d, v<left5>.2s, v<right4>.2s
    umlal2 v<column0>.2d, v<left4>.4s, v<right4>.4s
    umlal v<column0>.2d, v<left4>.2s, v<right5>.2s
    umlal2 v<column0>.2d, v<left3>.4s, v<right5>.4s
    umlal v<column0>.2d, v<left3>.2s, v<right6>.2s
    umlal2 v<column0>.2d, v<left2>.4s, v<right6>.4s
    umlal v<column0>.2d, v<left2>.2s, v<right7>.2s
    umlal2 v<column0>.2d, v<left1>.4s, v<right7>.4s
    umlal v<column0>.2d, v<left1>.2s, v<right8>.2s
    umlal2 v<column0>.2d, v<left0>.4s, v<right8>.4s
    umlal v<column0>.2d, v<left0>.2s, v<right9>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    // Accumulate column 19 of both products.
    ext v<swapped>.16b, v<right0>.16b, v<right0>.16b, #8
    umull2 v<column0>.2d, v<left9>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left9>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right1>.16b, v<right1>.16b, #8
    umlal2 v<column0>.2d, v<left8>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left8>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right2>.16b, v<right2>.16b, #8
    umlal2 v<column0>.2d, v<left7>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left7>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right3>.16b, v<right3>.16b, #8
    umlal2 v<column0>.2d, v<left6>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left6>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right4>.16b, v<right4>.16b, #8
    umlal2 v<column0>.2d, v<left5>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right5>.16b, v<right5>.16b, #8
    umlal2 v<column0>.2d, v<left4>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right6>.16b, v<right6>.16b, #8
    umlal2 v<column0>.2d, v<left3>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right7>.16b, v<right7>.16b, #8
    umlal2 v<column0>.2d, v<left2>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right8>.16b, v<right8>.16b, #8
    umlal2 v<column0>.2d, v<left1>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right9>.16b, v<right9>.16b, #8
    umlal2 v<column0>.2d, v<left0>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left0>.2s, v<swapped>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    uzp1 v<low9>.4s, v<previous>.4s, v<column0>.4s
    and v<low9>.16b, v<low9>.16b, v<fold_mask>.16b
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    // Accumulate column 20 of both products.
    umull v<column0>.2d, v<left10>.2s, v<right0>.2s
    umlal2 v<column0>.2d, v<left9>.4s, v<right0>.4s
    umlal v<column0>.2d, v<left9>.2s, v<right1>.2s
    umlal2 v<column0>.2d, v<left8>.4s, v<right1>.4s
    umlal v<column0>.2d, v<left8>.2s, v<right2>.2s
    umlal2 v<column0>.2d, v<left7>.4s, v<right2>.4s
    umlal v<column0>.2d, v<left7>.2s, v<right3>.2s
    umlal2 v<column0>.2d, v<left6>.4s, v<right3>.4s
    umlal v<column0>.2d, v<left6>.2s, v<right4>.2s
    umlal2 v<column0>.2d, v<left5>.4s, v<right4>.4s
    umlal v<column0>.2d, v<left5>.2s, v<right5>.2s
    umlal2 v<column0>.2d, v<left4>.4s, v<right5>.4s
    umlal v<column0>.2d, v<left4>.2s, v<right6>.2s
    umlal2 v<column0>.2d, v<left3>.4s, v<right6>.4s
    umlal v<column0>.2d, v<left3>.2s, v<right7>.2s
    umlal2 v<column0>.2d, v<left2>.4s, v<right7>.4s
    umlal v<column0>.2d, v<left2>.2s, v<right8>.2s
    umlal2 v<column0>.2d, v<left1>.4s, v<right8>.4s
    umlal v<column0>.2d, v<left1>.2s, v<right9>.2s
    umlal2 v<column0>.2d, v<left0>.4s, v<right9>.4s
    umlal v<column0>.2d, v<left0>.2s, v<right10>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    // Accumulate column 21 of both products.
    ext v<swapped>.16b, v<right0>.16b, v<right0>.16b, #8
    umull2 v<column0>.2d, v<left10>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left10>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right1>.16b, v<right1>.16b, #8
    umlal2 v<column0>.2d, v<left9>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left9>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right2>.16b, v<right2>.16b, #8
    umlal2 v<column0>.2d, v<left8>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left8>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right3>.16b, v<right3>.16b, #8
    umlal2 v<column0>.2d, v<left7>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left7>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right4>.16b, v<right4>.16b, #8
    umlal2 v<column0>.2d, v<left6>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left6>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right5>.16b, v<right5>.16b, #8
    umlal2 v<column0>.2d, v<left5>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right6>.16b, v<right6>.16b, #8
    umlal2 v<column0>.2d, v<left4>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right7>.16b, v<right7>.16b, #8
    umlal2 v<column0>.2d, v<left3>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right8>.16b, v<right8>.16b, #8
    umlal2 v<column0>.2d, v<left2>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right9>.16b, v<right9>.16b, #8
    umlal2 v<column0>.2d, v<left1>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right10>.16b, v<right10>.16b, #8
    umlal2 v<column0>.2d, v<left0>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left0>.2s, v<swapped>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    uzp1 v<low10>.4s, v<previous>.4s, v<column0>.4s
    and v<low10>.16b, v<low10>.16b, v<fold_mask>.16b
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    // Accumulate column 22 of both products.
    umull v<column0>.2d, v<left11>.2s, v<right0>.2s
    umlal2 v<column0>.2d, v<left10>.4s, v<right0>.4s
    umlal v<column0>.2d, v<left10>.2s, v<right1>.2s
    umlal2 v<column0>.2d, v<left9>.4s, v<right1>.4s
    umlal v<column0>.2d, v<left9>.2s, v<right2>.2s
    umlal2 v<column0>.2d, v<left8>.4s, v<right2>.4s
    umlal v<column0>.2d, v<left8>.2s, v<right3>.2s
    umlal2 v<column0>.2d, v<left7>.4s, v<right3>.4s
    umlal v<column0>.2d, v<left7>.2s, v<right4>.2s
    umlal2 v<column0>.2d, v<left6>.4s, v<right4>.4s
    umlal v<column0>.2d, v<left6>.2s, v<right5>.2s
    umlal2 v<column0>.2d, v<left5>.4s, v<right5>.4s
    umlal v<column0>.2d, v<left5>.2s, v<right6>.2s
    umlal2 v<column0>.2d, v<left4>.4s, v<right6>.4s
    umlal v<column0>.2d, v<left4>.2s, v<right7>.2s
    umlal2 v<column0>.2d, v<left3>.4s, v<right7>.4s
    umlal v<column0>.2d, v<left3>.2s, v<right8>.2s
    umlal2 v<column0>.2d, v<left2>.4s, v<right8>.4s
    umlal v<column0>.2d, v<left2>.2s, v<right9>.2s
    umlal2 v<column0>.2d, v<left1>.4s, v<right9>.4s
    umlal v<column0>.2d, v<left1>.2s, v<right10>.2s
    umlal2 v<column0>.2d, v<left0>.4s, v<right10>.4s
    umlal v<column0>.2d, v<left0>.2s, v<right11>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    uzp1 v<low11>.4s, v<column0>.4s, v<column0>.4s
    and v<low11>.16b, v<low11>.16b, v<fold_mask>.16b
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    mov x<fold_factor>, #0x0
    movk x<fold_factor>, #0x110, lsl #16
    dup v<fold_factor>.4s, w<fold_factor>
    // Accumulate column 23 of both products.
    ext v<swapped>.16b, v<right0>.16b, v<right0>.16b, #8
    umull2 v<column0>.2d, v<left11>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left11>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right1>.16b, v<right1>.16b, #8
    umlal2 v<column0>.2d, v<left10>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left10>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right2>.16b, v<right2>.16b, #8
    umlal2 v<column0>.2d, v<left9>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left9>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right3>.16b, v<right3>.16b, #8
    umlal2 v<column0>.2d, v<left8>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left8>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right4>.16b, v<right4>.16b, #8
    umlal2 v<column0>.2d, v<left7>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left7>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right5>.16b, v<right5>.16b, #8
    umlal2 v<column0>.2d, v<left6>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left6>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right6>.16b, v<right6>.16b, #8
    umlal2 v<column0>.2d, v<left5>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right7>.16b, v<right7>.16b, #8
    umlal2 v<column0>.2d, v<left4>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right8>.16b, v<right8>.16b, #8
    umlal2 v<column0>.2d, v<left3>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right9>.16b, v<right9>.16b, #8
    umlal2 v<column0>.2d, v<left2>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right10>.16b, v<right10>.16b, #8
    umlal2 v<column0>.2d, v<left1>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right11>.16b, v<right11>.16b, #8
    umlal2 v<column0>.2d, v<left0>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left0>.2s, v<swapped>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    fmov d<restored_low>, x<held_low0>
    ins v<restored_low>.d[1], x<held_high0>
    umlal v<column0>.2d, v<restored_low>.2s, v<fold_factor>.2s
    orr v<folded0>.16b, v<column0>.16b, v<column0>.16b
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    // Accumulate column 24 of both products.
    umull2 v<column0>.2d, v<left11>.4s, v<right0>.4s
    umlal v<column0>.2d, v<left11>.2s, v<right1>.2s
    umlal2 v<column0>.2d, v<left10>.4s, v<right1>.4s
    umlal v<column0>.2d, v<left10>.2s, v<right2>.2s
    umlal2 v<column0>.2d, v<left9>.4s, v<right2>.4s
    umlal v<column0>.2d, v<left9>.2s, v<right3>.2s
    umlal2 v<column0>.2d, v<left8>.4s, v<right3>.4s
    umlal v<column0>.2d, v<left8>.2s, v<right4>.2s
    umlal2 v<column0>.2d, v<left7>.4s, v<right4>.4s
    umlal v<column0>.2d, v<left7>.2s, v<right5>.2s
    umlal2 v<column0>.2d, v<left6>.4s, v<right5>.4s
    umlal v<column0>.2d, v<left6>.2s, v<right6>.2s
    umlal2 v<column0>.2d, v<left5>.4s, v<right6>.4s
    umlal v<column0>.2d, v<left5>.2s, v<right7>.2s
    umlal2 v<column0>.2d, v<left4>.4s, v<right7>.4s
    umlal v<column0>.2d, v<left4>.2s, v<right8>.2s
    umlal2 v<column0>.2d, v<left3>.4s, v<right8>.4s
    umlal v<column0>.2d, v<left3>.2s, v<right9>.2s
    umlal2 v<column0>.2d, v<left2>.4s, v<right9>.4s
    umlal v<column0>.2d, v<left2>.2s, v<right10>.2s
    umlal2 v<column0>.2d, v<left1>.4s, v<right10>.4s
    umlal v<column0>.2d, v<left1>.2s, v<right11>.2s
    umlal2 v<column0>.2d, v<left0>.4s, v<right11>.4s
    usra v<column0>.2d, v<previous>.2d, #28
    umlal2 v<column0>.2d, v<restored_low>.4s, v<fold_factor>.4s
    sli v<folded0>.2d, v<column0>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    // Accumulate column 25 of both products.
    ext v<swapped>.16b, v<right1>.16b, v<right1>.16b, #8
    umull2 v<column0>.2d, v<left11>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left11>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right2>.16b, v<right2>.16b, #8
    umlal2 v<column0>.2d, v<left10>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left10>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right3>.16b, v<right3>.16b, #8
    umlal2 v<column0>.2d, v<left9>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left9>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right4>.16b, v<right4>.16b, #8
    umlal2 v<column0>.2d, v<left8>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left8>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right5>.16b, v<right5>.16b, #8
    umlal2 v<column0>.2d, v<left7>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left7>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right6>.16b, v<right6>.16b, #8
    umlal2 v<column0>.2d, v<left6>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left6>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right7>.16b, v<right7>.16b, #8
    umlal2 v<column0>.2d, v<left5>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right8>.16b, v<right8>.16b, #8
    umlal2 v<column0>.2d, v<left4>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right9>.16b, v<right9>.16b, #8
    umlal2 v<column0>.2d, v<left3>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right10>.16b, v<right10>.16b, #8
    umlal2 v<column0>.2d, v<left2>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right11>.16b, v<right11>.16b, #8
    umlal2 v<column0>.2d, v<left1>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left1>.2s, v<swapped>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    fmov d<restored_low>, x<held_low1>
    ins v<restored_low>.d[1], x<held_high1>
    umlal v<column0>.2d, v<restored_low>.2s, v<fold_factor>.2s
    sli v<folded0>.2d, v<column0>.2d, #56
    ushr v<folded1>.2d, v<column0>.2d, #8
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    // Accumulate column 26 of both products.
    umull2 v<column0>.2d, v<left11>.4s, v<right1>.4s
    umlal v<column0>.2d, v<left11>.2s, v<right2>.2s
    umlal2 v<column0>.2d, v<left10>.4s, v<right2>.4s
    umlal v<column0>.2d, v<left10>.2s, v<right3>.2s
    umlal2 v<column0>.2d, v<left9>.4s, v<right3>.4s
    umlal v<column0>.2d, v<left9>.2s, v<right4>.2s
    umlal2 v<column0>.2d, v<left8>.4s, v<right4>.4s
    umlal v<column0>.2d, v<left8>.2s, v<right5>.2s
    umlal2 v<column0>.2d, v<left7>.4s, v<right5>.4s
    umlal v<column0>.2d, v<left7>.2s, v<right6>.2s
    umlal2 v<column0>.2d, v<left6>.4s, v<right6>.4s
    umlal v<column0>.2d, v<left6>.2s, v<right7>.2s
    umlal2 v<column0>.2d, v<left5>.4s, v<right7>.4s
    umlal v<column0>.2d, v<left5>.2s, v<right8>.2s
    umlal2 v<column0>.2d, v<left4>.4s, v<right8>.4s
    umlal v<column0>.2d, v<left4>.2s, v<right9>.2s
    umlal2 v<column0>.2d, v<left3>.4s, v<right9>.4s
    umlal v<column0>.2d, v<left3>.2s, v<right10>.2s
    umlal2 v<column0>.2d, v<left2>.4s, v<right10>.4s
    umlal v<column0>.2d, v<left2>.2s, v<right11>.2s
    umlal2 v<column0>.2d, v<left1>.4s, v<right11>.4s
    usra v<column0>.2d, v<previous>.2d, #28
    umlal2 v<column0>.2d, v<restored_low>.4s, v<fold_factor>.4s
    sli v<folded1>.2d, v<column0>.2d, #20
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    // Accumulate column 27 of both products.
    ext v<swapped>.16b, v<right2>.16b, v<right2>.16b, #8
    umull2 v<column0>.2d, v<left11>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left11>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right3>.16b, v<right3>.16b, #8
    umlal2 v<column0>.2d, v<left10>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left10>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right4>.16b, v<right4>.16b, #8
    umlal2 v<column0>.2d, v<left9>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left9>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right5>.16b, v<right5>.16b, #8
    umlal2 v<column0>.2d, v<left8>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left8>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right6>.16b, v<right6>.16b, #8
    umlal2 v<column0>.2d, v<left7>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left7>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right7>.16b, v<right7>.16b, #8
    umlal2 v<column0>.2d, v<left6>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left6>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right8>.16b, v<right8>.16b, #8
    umlal2 v<column0>.2d, v<left5>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right9>.16b, v<right9>.16b, #8
    umlal2 v<column0>.2d, v<left4>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right10>.16b, v<right10>.16b, #8
    umlal2 v<column0>.2d, v<left3>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right11>.16b, v<right11>.16b, #8
    umlal2 v<column0>.2d, v<left2>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left2>.2s, v<swapped>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    fmov d<restored_low>, x<held_low2>
    ins v<restored_low>.d[1], x<held_high2>
    umlal v<column0>.2d, v<restored_low>.2s, v<fold_factor>.2s
    sli v<folded1>.2d, v<column0>.2d, #48
    ushr v<folded2>.2d, v<column0>.2d, #16
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    // Accumulate column 28 of both products.
    umull2 v<column0>.2d, v<left11>.4s, v<right2>.4s
    umlal v<column0>.2d, v<left11>.2s, v<right3>.2s
    umlal2 v<column0>.2d, v<left10>.4s, v<right3>.4s
    umlal v<column0>.2d, v<left10>.2s, v<right4>.2s
    umlal2 v<column0>.2d, v<left9>.4s, v<right4>.4s
    umlal v<column0>.2d, v<left9>.2s, v<right5>.2s
    umlal2 v<column0>.2d, v<left8>.4s, v<right5>.4s
    umlal v<column0>.2d, v<left8>.2s, v<right6>.2s
    umlal2 v<column0>.2d, v<left7>.4s, v<right6>.4s
    umlal v<column0>.2d, v<left7>.2s, v<right7>.2s
    umlal2 v<column0>.2d, v<left6>.4s, v<right7>.4s
    umlal v<column0>.2d, v<left6>.2s, v<right8>.2s
    umlal2 v<column0>.2d, v<left5>.4s, v<right8>.4s
    umlal v<column0>.2d, v<left5>.2s, v<right9>.2s
    umlal2 v<column0>.2d, v<left4>.4s, v<right9>.4s
    umlal v<column0>.2d, v<left4>.2s, v<right10>.2s
    umlal2 v<column0>.2d, v<left3>.4s, v<right10>.4s
    umlal v<column0>.2d, v<left3>.2s, v<right11>.2s
    umlal2 v<column0>.2d, v<left2>.4s, v<right11>.4s
    usra v<column0>.2d, v<previous>.2d, #28
    umlal2 v<column0>.2d, v<restored_low>.4s, v<fold_factor>.4s
    sli v<folded2>.2d, v<column0>.2d, #12
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    // Accumulate column 29 of both products.
    ext v<swapped>.16b, v<right3>.16b, v<right3>.16b, #8
    umull2 v<column0>.2d, v<left11>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left11>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right4>.16b, v<right4>.16b, #8
    umlal2 v<column0>.2d, v<left10>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left10>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right5>.16b, v<right5>.16b, #8
    umlal2 v<column0>.2d, v<left9>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left9>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right6>.16b, v<right6>.16b, #8
    umlal2 v<column0>.2d, v<left8>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left8>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right7>.16b, v<right7>.16b, #8
    umlal2 v<column0>.2d, v<left7>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left7>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right8>.16b, v<right8>.16b, #8
    umlal2 v<column0>.2d, v<left6>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left6>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right9>.16b, v<right9>.16b, #8
    umlal2 v<column0>.2d, v<left5>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right10>.16b, v<right10>.16b, #8
    umlal2 v<column0>.2d, v<left4>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right11>.16b, v<right11>.16b, #8
    umlal2 v<column0>.2d, v<left3>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left3>.2s, v<swapped>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    fmov d<restored_low>, x<held_low3>
    ins v<restored_low>.d[1], x<held_high3>
    umlal v<column0>.2d, v<restored_low>.2s, v<fold_factor>.2s
    sli v<folded2>.2d, v<column0>.2d, #40
    ushr v<folded3>.2d, v<column0>.2d, #24
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    // Accumulate column 30 of both products.
    umull2 v<column0>.2d, v<left11>.4s, v<right3>.4s
    umlal v<column0>.2d, v<left11>.2s, v<right4>.2s
    umlal2 v<column0>.2d, v<left10>.4s, v<right4>.4s
    umlal v<column0>.2d, v<left10>.2s, v<right5>.2s
    umlal2 v<column0>.2d, v<left9>.4s, v<right5>.4s
    umlal v<column0>.2d, v<left9>.2s, v<right6>.2s
    umlal2 v<column0>.2d, v<left8>.4s, v<right6>.4s
    umlal v<column0>.2d, v<left8>.2s, v<right7>.2s
    umlal2 v<column0>.2d, v<left7>.4s, v<right7>.4s
    umlal v<column0>.2d, v<left7>.2s, v<right8>.2s
    umlal2 v<column0>.2d, v<left6>.4s, v<right8>.4s
    umlal v<column0>.2d, v<left6>.2s, v<right9>.2s
    umlal2 v<column0>.2d, v<left5>.4s, v<right9>.4s
    umlal v<column0>.2d, v<left5>.2s, v<right10>.2s
    umlal2 v<column0>.2d, v<left4>.4s, v<right10>.4s
    umlal v<column0>.2d, v<left4>.2s, v<right11>.2s
    umlal2 v<column0>.2d, v<left3>.4s, v<right11>.4s
    usra v<column0>.2d, v<previous>.2d, #28
    umlal2 v<column0>.2d, v<restored_low>.4s, v<fold_factor>.4s
    sli v<folded3>.2d, v<column0>.2d, #4
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    // Accumulate column 31 of both products.
    ext v<swapped>.16b, v<right4>.16b, v<right4>.16b, #8
    umull2 v<column0>.2d, v<left11>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left11>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right5>.16b, v<right5>.16b, #8
    umlal2 v<column0>.2d, v<left10>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left10>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right6>.16b, v<right6>.16b, #8
    umlal2 v<column0>.2d, v<left9>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left9>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right7>.16b, v<right7>.16b, #8
    umlal2 v<column0>.2d, v<left8>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left8>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right8>.16b, v<right8>.16b, #8
    umlal2 v<column0>.2d, v<left7>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left7>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right9>.16b, v<right9>.16b, #8
    umlal2 v<column0>.2d, v<left6>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left6>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right10>.16b, v<right10>.16b, #8
    umlal2 v<column0>.2d, v<left5>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right11>.16b, v<right11>.16b, #8
    umlal2 v<column0>.2d, v<left4>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left4>.2s, v<swapped>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    fmov d<restored_low>, x<held_low4>
    ins v<restored_low>.d[1], x<held_high4>
    umlal v<column0>.2d, v<restored_low>.2s, v<fold_factor>.2s
    sli v<folded3>.2d, v<column0>.2d, #32
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    // Accumulate column 32 of both products.
    umull2 v<column0>.2d, v<left11>.4s, v<right4>.4s
    umlal v<column0>.2d, v<left11>.2s, v<right5>.2s
    umlal2 v<column0>.2d, v<left10>.4s, v<right5>.4s
    umlal v<column0>.2d, v<left10>.2s, v<right6>.2s
    umlal2 v<column0>.2d, v<left9>.4s, v<right6>.4s
    umlal v<column0>.2d, v<left9>.2s, v<right7>.2s
    umlal2 v<column0>.2d, v<left8>.4s, v<right7>.4s
    umlal v<column0>.2d, v<left8>.2s, v<right8>.2s
    umlal2 v<column0>.2d, v<left7>.4s, v<right8>.4s
    umlal v<column0>.2d, v<left7>.2s, v<right9>.2s
    umlal2 v<column0>.2d, v<left6>.4s, v<right9>.4s
    umlal v<column0>.2d, v<left6>.2s, v<right10>.2s
    umlal2 v<column0>.2d, v<left5>.4s, v<right10>.4s
    umlal v<column0>.2d, v<left5>.2s, v<right11>.2s
    umlal2 v<column0>.2d, v<left4>.4s, v<right11>.4s
    usra v<column0>.2d, v<previous>.2d, #28
    umlal2 v<column0>.2d, v<restored_low>.4s, v<fold_factor>.4s
    sli v<folded3>.2d, v<column0>.2d, #60
    ushr v<folded4>.2d, v<column0>.2d, #4
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    // Accumulate column 33 of both products.
    ext v<swapped>.16b, v<right5>.16b, v<right5>.16b, #8
    umull2 v<column0>.2d, v<left11>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left11>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right6>.16b, v<right6>.16b, #8
    umlal2 v<column0>.2d, v<left10>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left10>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right7>.16b, v<right7>.16b, #8
    umlal2 v<column0>.2d, v<left9>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left9>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right8>.16b, v<right8>.16b, #8
    umlal2 v<column0>.2d, v<left8>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left8>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right9>.16b, v<right9>.16b, #8
    umlal2 v<column0>.2d, v<left7>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left7>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right10>.16b, v<right10>.16b, #8
    umlal2 v<column0>.2d, v<left6>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left6>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right11>.16b, v<right11>.16b, #8
    umlal2 v<column0>.2d, v<left5>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left5>.2s, v<swapped>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    fmov d<restored_low>, x<held_low5>
    ins v<restored_low>.d[1], x<held_high5>
    umlal v<column0>.2d, v<restored_low>.2s, v<fold_factor>.2s
    sli v<folded4>.2d, v<column0>.2d, #24
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    // Accumulate column 34 of both products.
    umull2 v<column0>.2d, v<left11>.4s, v<right5>.4s
    umlal v<column0>.2d, v<left11>.2s, v<right6>.2s
    umlal2 v<column0>.2d, v<left10>.4s, v<right6>.4s
    umlal v<column0>.2d, v<left10>.2s, v<right7>.2s
    umlal2 v<column0>.2d, v<left9>.4s, v<right7>.4s
    umlal v<column0>.2d, v<left9>.2s, v<right8>.2s
    umlal2 v<column0>.2d, v<left8>.4s, v<right8>.4s
    umlal v<column0>.2d, v<left8>.2s, v<right9>.2s
    umlal2 v<column0>.2d, v<left7>.4s, v<right9>.4s
    umlal v<column0>.2d, v<left7>.2s, v<right10>.2s
    umlal2 v<column0>.2d, v<left6>.4s, v<right10>.4s
    umlal v<column0>.2d, v<left6>.2s, v<right11>.2s
    umlal2 v<column0>.2d, v<left5>.4s, v<right11>.4s
    usra v<column0>.2d, v<previous>.2d, #28
    umlal2 v<column0>.2d, v<restored_low>.4s, v<fold_factor>.4s
    sli v<folded4>.2d, v<column0>.2d, #52
    ushr v<folded5>.2d, v<column0>.2d, #12
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    // Accumulate column 35 of both products.
    ext v<swapped>.16b, v<right6>.16b, v<right6>.16b, #8
    umull2 v<column0>.2d, v<left11>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left11>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right7>.16b, v<right7>.16b, #8
    umlal2 v<column0>.2d, v<left10>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left10>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right8>.16b, v<right8>.16b, #8
    umlal2 v<column0>.2d, v<left9>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left9>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right9>.16b, v<right9>.16b, #8
    umlal2 v<column0>.2d, v<left8>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left8>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right10>.16b, v<right10>.16b, #8
    umlal2 v<column0>.2d, v<left7>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left7>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right11>.16b, v<right11>.16b, #8
    umlal2 v<column0>.2d, v<left6>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left6>.2s, v<swapped>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    fmov d<restored_low>, x<held_low6>
    ins v<restored_low>.d[1], x<held_high6>
    umlal v<column0>.2d, v<restored_low>.2s, v<fold_factor>.2s
    sli v<folded5>.2d, v<column0>.2d, #16
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    // Accumulate column 36 of both products.
    umull2 v<column0>.2d, v<left11>.4s, v<right6>.4s
    umlal v<column0>.2d, v<left11>.2s, v<right7>.2s
    umlal2 v<column0>.2d, v<left10>.4s, v<right7>.4s
    umlal v<column0>.2d, v<left10>.2s, v<right8>.2s
    umlal2 v<column0>.2d, v<left9>.4s, v<right8>.4s
    umlal v<column0>.2d, v<left9>.2s, v<right9>.2s
    umlal2 v<column0>.2d, v<left8>.4s, v<right9>.4s
    umlal v<column0>.2d, v<left8>.2s, v<right10>.2s
    umlal2 v<column0>.2d, v<left7>.4s, v<right10>.4s
    umlal v<column0>.2d, v<left7>.2s, v<right11>.2s
    umlal2 v<column0>.2d, v<left6>.4s, v<right11>.4s
    usra v<column0>.2d, v<previous>.2d, #28
    umlal2 v<column0>.2d, v<restored_low>.4s, v<fold_factor>.4s
    sli v<folded5>.2d, v<column0>.2d, #44
    ushr v<folded6>.2d, v<column0>.2d, #20
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    // Accumulate column 37 of both products.
    ext v<swapped>.16b, v<right7>.16b, v<right7>.16b, #8
    umull2 v<column0>.2d, v<left11>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left11>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right8>.16b, v<right8>.16b, #8
    umlal2 v<column0>.2d, v<left10>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left10>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right9>.16b, v<right9>.16b, #8
    umlal2 v<column0>.2d, v<left9>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left9>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right10>.16b, v<right10>.16b, #8
    umlal2 v<column0>.2d, v<left8>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left8>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right11>.16b, v<right11>.16b, #8
    umlal2 v<column0>.2d, v<left7>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left7>.2s, v<swapped>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    fmov d<restored_low>, x<held_low7>
    ins v<restored_low>.d[1], x<held_high7>
    umlal v<column0>.2d, v<restored_low>.2s, v<fold_factor>.2s
    sli v<folded6>.2d, v<column0>.2d, #8
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    // Accumulate column 38 of both products.
    umull2 v<column0>.2d, v<left11>.4s, v<right7>.4s
    umlal v<column0>.2d, v<left11>.2s, v<right8>.2s
    umlal2 v<column0>.2d, v<left10>.4s, v<right8>.4s
    umlal v<column0>.2d, v<left10>.2s, v<right9>.2s
    umlal2 v<column0>.2d, v<left9>.4s, v<right9>.4s
    umlal v<column0>.2d, v<left9>.2s, v<right10>.2s
    umlal2 v<column0>.2d, v<left8>.4s, v<right10>.4s
    umlal v<column0>.2d, v<left8>.2s, v<right11>.2s
    umlal2 v<column0>.2d, v<left7>.4s, v<right11>.4s
    usra v<column0>.2d, v<previous>.2d, #28
    umlal2 v<column0>.2d, v<restored_low>.4s, v<fold_factor>.4s
    sli v<folded6>.2d, v<column0>.2d, #36
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    // Accumulate column 39 of both products.
    ext v<swapped>.16b, v<right8>.16b, v<right8>.16b, #8
    umull2 v<column0>.2d, v<left11>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left11>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right9>.16b, v<right9>.16b, #8
    umlal2 v<column0>.2d, v<left10>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left10>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right10>.16b, v<right10>.16b, #8
    umlal2 v<column0>.2d, v<left9>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left9>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right11>.16b, v<right11>.16b, #8
    umlal2 v<column0>.2d, v<left8>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left8>.2s, v<swapped>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    fmov d<restored_low>, x<held_low8>
    ins v<restored_low>.d[1], x<held_high8>
    umlal v<column0>.2d, v<restored_low>.2s, v<fold_factor>.2s
    orr v<folded7>.16b, v<column0>.16b, v<column0>.16b
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    // Accumulate column 40 of both products.
    umull2 v<column0>.2d, v<left11>.4s, v<right8>.4s
    umlal v<column0>.2d, v<left11>.2s, v<right9>.2s
    umlal2 v<column0>.2d, v<left10>.4s, v<right9>.4s
    umlal v<column0>.2d, v<left10>.2s, v<right10>.2s
    umlal2 v<column0>.2d, v<left9>.4s, v<right10>.4s
    umlal v<column0>.2d, v<left9>.2s, v<right11>.2s
    umlal2 v<column0>.2d, v<left8>.4s, v<right11>.4s
    usra v<column0>.2d, v<previous>.2d, #28
    umlal2 v<column0>.2d, v<restored_low>.4s, v<fold_factor>.4s
    sli v<folded7>.2d, v<column0>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    // Accumulate column 41 of both products.
    ext v<swapped>.16b, v<right9>.16b, v<right9>.16b, #8
    umull2 v<column0>.2d, v<left11>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left11>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right10>.16b, v<right10>.16b, #8
    umlal2 v<column0>.2d, v<left10>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left10>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right11>.16b, v<right11>.16b, #8
    umlal2 v<column0>.2d, v<left9>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left9>.2s, v<swapped>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    umlal v<column0>.2d, v<low9>.2s, v<fold_factor>.2s
    sli v<folded7>.2d, v<column0>.2d, #56
    ushr v<folded8>.2d, v<column0>.2d, #8
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    // Accumulate column 42 of both products.
    umull2 v<column0>.2d, v<left11>.4s, v<right9>.4s
    umlal v<column0>.2d, v<left11>.2s, v<right10>.2s
    umlal2 v<column0>.2d, v<left10>.4s, v<right10>.4s
    umlal v<column0>.2d, v<left10>.2s, v<right11>.2s
    umlal2 v<column0>.2d, v<left9>.4s, v<right11>.4s
    usra v<column0>.2d, v<previous>.2d, #28
    umlal2 v<column0>.2d, v<low9>.4s, v<fold_factor>.4s
    sli v<folded8>.2d, v<column0>.2d, #20
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    // Accumulate column 43 of both products.
    ext v<swapped>.16b, v<right10>.16b, v<right10>.16b, #8
    umull2 v<column0>.2d, v<left11>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left11>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right11>.16b, v<right11>.16b, #8
    umlal2 v<column0>.2d, v<left10>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left10>.2s, v<swapped>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    umlal v<column0>.2d, v<low10>.2s, v<fold_factor>.2s
    sli v<folded8>.2d, v<column0>.2d, #48
    ushr v<folded9>.2d, v<column0>.2d, #16
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    // Accumulate column 44 of both products.
    umull2 v<column0>.2d, v<left11>.4s, v<right10>.4s
    umlal v<column0>.2d, v<left11>.2s, v<right11>.2s
    umlal2 v<column0>.2d, v<left10>.4s, v<right11>.4s
    usra v<column0>.2d, v<previous>.2d, #28
    umlal2 v<column0>.2d, v<low10>.4s, v<fold_factor>.4s
    sli v<folded9>.2d, v<column0>.2d, #12
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    // Accumulate column 45 of both products.
    ext v<swapped>.16b, v<right11>.16b, v<right11>.16b, #8
    umull2 v<column0>.2d, v<left11>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left11>.2s, v<swapped>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    umlal v<column0>.2d, v<low11>.2s, v<fold_factor>.2s
    sli v<folded9>.2d, v<column0>.2d, #40
    ushr v<folded10>.2d, v<column0>.2d, #24
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    // Accumulate column 46 of both products.
    umull2 v<column0>.2d, v<left11>.4s, v<right11>.4s
    usra v<column0>.2d, v<previous>.2d, #28
    sli v<folded10>.2d, v<column0>.2d, #4
    mov x<modulus_top_plus_one>, #0x11000000
    umov x<fold0>, v<folded0>.d[0]
    umov x<fold1>, v<folded1>.d[0]
    umov x<fold2>, v<folded2>.d[0]
    umov x<fold3>, v<folded3>.d[0]
    umov x<fold4>, v<folded4>.d[0]
    umov x<fold5>, v<folded5>.d[0]
    umov x<fold6>, v<folded6>.d[0]
    umov x<fold7>, v<folded7>.d[0]
    umov x<fold8>, v<folded8>.d[0]
    umov x<fold9>, v<folded9>.d[0]
    umov x<fold10>, v<folded10>.d[0]
    and x<remainder>, x<fold0>, #0xfffffffffffffff
    mov x<prime_factor>, #17
    mul x<inject_low>, x<remainder>, x<prime_factor>
    umulh x<inject_high>, x<remainder>, x<prime_factor>
    extr x<quotient0>, x<fold1>, x<fold0>, #60
    extr x<quotient1>, x<fold2>, x<fold1>, #60
    extr x<quotient2>, x<fold3>, x<fold2>, #60
    extr x<quotient3>, x<fold4>, x<fold3>, #60
    extr x<quotient4>, x<fold5>, x<fold4>, #60
    extr x<quotient5>, x<fold6>, x<fold5>, #60
    extr x<quotient6>, x<fold7>, x<fold6>, #60
    extr x<quotient7>, x<fold8>, x<fold7>, #60
    extr x<quotient8>, x<fold9>, x<fold8>, #60
    extr x<quotient9>, x<fold10>, x<fold9>, #60
    lsr x<quotient10>, x<fold10>, #60
    lsl x<inject0>, x<inject_low>, #28
    extr x<inject1>, x<inject_high>, x<inject_low>, #36
    cmp x<inject_low>, x<inject_low>
    adcs x<result0>, x<quotient0>, xzr
    adcs x<result1>, x<quotient1>, xzr
    adcs x<result2>, x<quotient2>, xzr
    adcs x<result3>, x<quotient3>, xzr
    adcs x<result4>, x<quotient4>, xzr
    adcs x<result5>, x<quotient5>, xzr
    adcs x<result6>, x<quotient6>, xzr
    adcs x<result7>, x<quotient7>, xzr
    adcs x<result8>, x<quotient8>, xzr
    adcs x<result9>, x<quotient9>, x<inject0>
    adc x<result10>, x<quotient10>, x<inject1>

    // If S >= 285212672*2^640, subtract 285212672*2^640. Otherwise restore X = S-1.
    cmp x<result10>, x<modulus_top_plus_one>
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    sbcs x<result0>, x<result0>, xzr
    sbcs x<result1>, x<result1>, xzr
    sbcs x<result2>, x<result2>, xzr
    sbcs x<result3>, x<result3>, xzr
    sbcs x<result4>, x<result4>, xzr
    sbcs x<result5>, x<result5>, xzr
    sbcs x<result6>, x<result6>, xzr
    sbcs x<result7>, x<result7>, xzr
    sbcs x<result8>, x<result8>, xzr
    sbcs x<result9>, x<result9>, xzr
    sbc x<result10>, x<result10>, xzr
    sub x<result10>, x<result10>, x<top_correction>
    stp x<result0>, x<result1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<result2>, x<result3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<result4>, x<result5>, [x0, #32] // @slothy:writes=[field_buffers]
    stp x<result6>, x<result7>, [x0, #48] // @slothy:writes=[field_buffers]
    stp x<result8>, x<result9>, [x0, #64] // @slothy:writes=[field_buffers]
    str x<result10>, [x0, #80] // @slothy:writes=[field_buffers]
    umov x<fold0>, v<folded0>.d[1]
    umov x<fold1>, v<folded1>.d[1]
    umov x<fold2>, v<folded2>.d[1]
    umov x<fold3>, v<folded3>.d[1]
    umov x<fold4>, v<folded4>.d[1]
    umov x<fold5>, v<folded5>.d[1]
    umov x<fold6>, v<folded6>.d[1]
    umov x<fold7>, v<folded7>.d[1]
    umov x<fold8>, v<folded8>.d[1]
    umov x<fold9>, v<folded9>.d[1]
    umov x<fold10>, v<folded10>.d[1]
    and x<remainder>, x<fold0>, #0xfffffffffffffff
    mov x<prime_factor>, #17
    mul x<inject_low>, x<remainder>, x<prime_factor>
    umulh x<inject_high>, x<remainder>, x<prime_factor>
    extr x<quotient0>, x<fold1>, x<fold0>, #60
    extr x<quotient1>, x<fold2>, x<fold1>, #60
    extr x<quotient2>, x<fold3>, x<fold2>, #60
    extr x<quotient3>, x<fold4>, x<fold3>, #60
    extr x<quotient4>, x<fold5>, x<fold4>, #60
    extr x<quotient5>, x<fold6>, x<fold5>, #60
    extr x<quotient6>, x<fold7>, x<fold6>, #60
    extr x<quotient7>, x<fold8>, x<fold7>, #60
    extr x<quotient8>, x<fold9>, x<fold8>, #60
    extr x<quotient9>, x<fold10>, x<fold9>, #60
    lsr x<quotient10>, x<fold10>, #60
    lsl x<inject0>, x<inject_low>, #28
    extr x<inject1>, x<inject_high>, x<inject_low>, #36
    cmp x<inject_low>, x<inject_low>
    adcs x<result0>, x<quotient0>, xzr
    adcs x<result1>, x<quotient1>, xzr
    adcs x<result2>, x<quotient2>, xzr
    adcs x<result3>, x<quotient3>, xzr
    adcs x<result4>, x<quotient4>, xzr
    adcs x<result5>, x<quotient5>, xzr
    adcs x<result6>, x<quotient6>, xzr
    adcs x<result7>, x<quotient7>, xzr
    adcs x<result8>, x<quotient8>, xzr
    adcs x<result9>, x<quotient9>, x<inject0>
    adc x<result10>, x<quotient10>, x<inject1>

    // If S >= 285212672*2^640, subtract 285212672*2^640. Otherwise restore X = S-1.
    cmp x<result10>, x<modulus_top_plus_one>
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    sbcs x<result0>, x<result0>, xzr
    sbcs x<result1>, x<result1>, xzr
    sbcs x<result2>, x<result2>, xzr
    sbcs x<result3>, x<result3>, xzr
    sbcs x<result4>, x<result4>, xzr
    sbcs x<result5>, x<result5>, xzr
    sbcs x<result6>, x<result6>, xzr
    sbcs x<result7>, x<result7>, xzr
    sbcs x<result8>, x<result8>, xzr
    sbcs x<result9>, x<result9>, xzr
    sbc x<result10>, x<result10>, xzr
    sub x<result10>, x<result10>, x<top_correction>
    stp x<result0>, x<result1>, [x0, #88] // @slothy:writes=[field_buffers]
    stp x<result2>, x<result3>, [x0, #104] // @slothy:writes=[field_buffers]
    stp x<result4>, x<result5>, [x0, #120] // @slothy:writes=[field_buffers]
    stp x<result6>, x<result7>, [x0, #136] // @slothy:writes=[field_buffers]
    stp x<result8>, x<result9>, [x0, #152] // @slothy:writes=[field_buffers]
    str x<result10>, [x0, #168] // @slothy:writes=[field_buffers]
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
.size fe17t2p664m1_xp2a1_montsqr_ulazy2p_ucano, .-fe17t2p664m1_xp2a1_montsqr_ulazy2p_ucano
.section .note.GNU-stack,"",%progbits
