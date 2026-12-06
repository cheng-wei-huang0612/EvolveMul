// @id: gf_fp2_3t2p324m1_xp2a1_montsqr_ulazy2p_ucano__10
// @tags: fp2, montgomery, square, neon, raw-fold, radix27, ulazy2p-ucano
// @parent: gf_fp2_3t2p324m1_xp2a1_montsqr_ulazy2p_ucano__7
// @note: Fold the low and high raw columns together before normalizing their carries.

// x0 = out, x1 = a. Inputs are in [0,2p), outputs are in [0,p), and R = 2^384.
.text
.p2align 6
.global fe3t2p324m1_xp2a1_montsqr_ulazy2p_ucano
.type fe3t2p324m1_xp2a1_montsqr_ulazy2p_ucano, %function
fe3t2p324m1_xp2a1_montsqr_ulazy2p_ucano:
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
    movi v<radix_mask>.16b, #255
    ushr v<radix_mask>.4s, v<radix_mask>.4s, #5
    movi v<pack_zero>.16b, #0

    // Unpack four 27-bit digits from each vector block.
    ldp q<unpack0>, q<unpack1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr q<unpack2>, [x1, #32] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<unpack0>.16b, v<unpack1>.16b, #13
    ext v<block2>.16b, v<unpack1>.16b, v<unpack2>.16b, #11
    ext v<high_pair>.16b, v<unpack0>.16b, v<unpack0>.16b, #6
    ushr v<high_pair>.2d, v<high_pair>.2d, #6
    zip1 v<digit_pairs>.2d, v<unpack0>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #27
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<a0>.16b, v<digits>.16b, v<radix_mask>.16b
    ushr v<low_pair>.2d, v<block1>.2d, #4
    ext v<high_pair>.16b, v<block1>.16b, v<block1>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #2
    zip1 v<digit_pairs>.2d, v<low_pair>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #27
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<a1>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<high_pair>.16b, v<block2>.16b, v<block2>.16b, #6
    ushr v<high_pair>.2d, v<high_pair>.2d, #6
    zip1 v<digit_pairs>.2d, v<block2>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #27
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<a2>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<last_digit>.16b, v<unpack2>.16b, v<pack_zero>.16b, #8
    ushr v<a3>.2d, v<last_digit>.2d, #4

    // Unpack four 27-bit digits from each vector block.
    ldp q<unpack0>, q<unpack1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldr q<unpack2>, [x1, #80] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<unpack0>.16b, v<unpack1>.16b, #13
    ext v<block2>.16b, v<unpack1>.16b, v<unpack2>.16b, #11
    ext v<high_pair>.16b, v<unpack0>.16b, v<unpack0>.16b, #6
    ushr v<high_pair>.2d, v<high_pair>.2d, #6
    zip1 v<digit_pairs>.2d, v<unpack0>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #27
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<b0>.16b, v<digits>.16b, v<radix_mask>.16b
    ushr v<low_pair>.2d, v<block1>.2d, #4
    ext v<high_pair>.16b, v<block1>.16b, v<block1>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #2
    zip1 v<digit_pairs>.2d, v<low_pair>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #27
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<b1>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<high_pair>.16b, v<block2>.16b, v<block2>.16b, #6
    ushr v<high_pair>.2d, v<high_pair>.2d, #6
    zip1 v<digit_pairs>.2d, v<block2>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #27
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<b2>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<last_digit>.16b, v<unpack2>.16b, v<pack_zero>.16b, #8
    ushr v<b3>.2d, v<last_digit>.2d, #4
    add v<sum0>.4s, v<a0>.4s, v<b0>.4s
    sub v<difference0>.4s, v<a0>.4s, v<b0>.4s
    mov x<bias_bits>, #0xfffc
    movk x<bias_bits>, #0xfff, lsl #16
    movk x<bias_bits>, #0xfffe, lsl #32
    movk x<bias_bits>, #0xfff, lsl #48
    fmov d<bias_top>, x<bias_bits>
    mov x<bias_bits>, #0xfffe
    movk x<bias_bits>, #0xfff, lsl #16
    movk x<bias_bits>, #0xfffe, lsl #32
    movk x<bias_bits>, #0xfff, lsl #48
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
    movk x<bias_bits>, #0xfff, lsl #16
    movk x<bias_bits>, #0xfffe, lsl #32
    movk x<bias_bits>, #0xfff, lsl #48
    fmov d<bias_top>, x<bias_bits>
    mov x<bias_bits>, #0xfffe
    movk x<bias_bits>, #0xfff, lsl #16
    movk x<bias_bits>, #0xfffe, lsl #32
    movk x<bias_bits>, #0xfff, lsl #48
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
    mov x<bias_bits>, #0xa
    fmov d<bias_top>, x<bias_bits>
    mov x<bias_bits>, #0x0
    ins v<bias_top>.d[1], x<bias_bits>
    add v<difference3>.4s, v<difference3>.4s, v<bias_top>.4s
    shl v<twice_a>.4s, v<a3>.4s, #1
    zip1 v<left6>.4s, v<sum3>.4s, v<twice_a>.4s
    zip1 v<right6>.4s, v<difference3>.4s, v<b3>.4s
    // Fold raw column 0 before forwarding its carry.
    umull v<accumulator0>.2d, v<left6>.2s, v<right0>.2s
    umlal2 v<accumulator0>.2d, v<left5>.4s, v<right0>.4s
    umlal v<accumulator0>.2d, v<left5>.2s, v<right1>.2s
    umlal2 v<accumulator0>.2d, v<left4>.4s, v<right1>.4s
    umlal v<accumulator0>.2d, v<left4>.2s, v<right2>.2s
    umlal2 v<accumulator0>.2d, v<left3>.4s, v<right2>.4s
    umlal v<accumulator0>.2d, v<left3>.2s, v<right3>.2s
    umlal2 v<accumulator0>.2d, v<left2>.4s, v<right3>.4s
    umlal v<accumulator0>.2d, v<left2>.2s, v<right4>.2s
    umlal2 v<accumulator0>.2d, v<left1>.4s, v<right4>.4s
    umlal v<accumulator0>.2d, v<left1>.2s, v<right5>.2s
    umlal2 v<accumulator0>.2d, v<left0>.4s, v<right5>.4s
    umlal v<accumulator0>.2d, v<left0>.2s, v<right6>.2s
    umull v<raw_low>.2d, v<left0>.2s, v<right0>.2s
    shl v<scale_temp>.2d, v<raw_low>.2d, #1
    add v<raw_low>.2d, v<raw_low>.2d, v<scale_temp>.2d
    add v<accumulator0>.2d, v<accumulator0>.2d, v<raw_low>.2d
    orr v<raw_fold0>.16b, v<accumulator0>.16b, v<accumulator0>.16b
    // Fold raw column 1 before forwarding its carry.
    ext v<swapped>.16b, v<right0>.16b, v<right0>.16b, #8
    umull v<accumulator1>.2d, v<left6>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right1>.16b, v<right1>.16b, #8
    umlal2 v<accumulator1>.2d, v<left5>.4s, v<swapped>.4s
    umlal v<accumulator1>.2d, v<left5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right2>.16b, v<right2>.16b, #8
    umlal2 v<accumulator1>.2d, v<left4>.4s, v<swapped>.4s
    umlal v<accumulator1>.2d, v<left4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right3>.16b, v<right3>.16b, #8
    umlal2 v<accumulator1>.2d, v<left3>.4s, v<swapped>.4s
    umlal v<accumulator1>.2d, v<left3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right4>.16b, v<right4>.16b, #8
    umlal2 v<accumulator1>.2d, v<left2>.4s, v<swapped>.4s
    umlal v<accumulator1>.2d, v<left2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right5>.16b, v<right5>.16b, #8
    umlal2 v<accumulator1>.2d, v<left1>.4s, v<swapped>.4s
    umlal v<accumulator1>.2d, v<left1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right6>.16b, v<right6>.16b, #8
    umlal2 v<accumulator1>.2d, v<left0>.4s, v<swapped>.4s
    ext v<swapped>.16b, v<right0>.16b, v<right0>.16b, #8
    umull2 v<raw_low>.2d, v<left0>.4s, v<swapped>.4s
    umlal v<raw_low>.2d, v<left0>.2s, v<swapped>.2s
    shl v<scale_temp>.2d, v<raw_low>.2d, #1
    add v<raw_low>.2d, v<raw_low>.2d, v<scale_temp>.2d
    add v<accumulator1>.2d, v<accumulator1>.2d, v<raw_low>.2d
    usra v<accumulator1>.2d, v<accumulator0>.2d, #27
    sli v<raw_fold0>.2d, v<accumulator1>.2d, #27
    // Fold raw column 2 before forwarding its carry.
    umull v<accumulator0>.2d, v<left6>.2s, v<right1>.2s
    umlal2 v<accumulator0>.2d, v<left5>.4s, v<right1>.4s
    umlal v<accumulator0>.2d, v<left5>.2s, v<right2>.2s
    umlal2 v<accumulator0>.2d, v<left4>.4s, v<right2>.4s
    umlal v<accumulator0>.2d, v<left4>.2s, v<right3>.2s
    umlal2 v<accumulator0>.2d, v<left3>.4s, v<right3>.4s
    umlal v<accumulator0>.2d, v<left3>.2s, v<right4>.2s
    umlal2 v<accumulator0>.2d, v<left2>.4s, v<right4>.4s
    umlal v<accumulator0>.2d, v<left2>.2s, v<right5>.2s
    umlal2 v<accumulator0>.2d, v<left1>.4s, v<right5>.4s
    umlal v<accumulator0>.2d, v<left1>.2s, v<right6>.2s
    umull v<raw_low>.2d, v<left1>.2s, v<right0>.2s
    umlal2 v<raw_low>.2d, v<left0>.4s, v<right0>.4s
    umlal v<raw_low>.2d, v<left0>.2s, v<right1>.2s
    shl v<scale_temp>.2d, v<raw_low>.2d, #1
    add v<raw_low>.2d, v<raw_low>.2d, v<scale_temp>.2d
    add v<accumulator0>.2d, v<accumulator0>.2d, v<raw_low>.2d
    usra v<accumulator0>.2d, v<accumulator1>.2d, #27
    sli v<raw_fold0>.2d, v<accumulator0>.2d, #54
    ushr v<raw_fold1>.2d, v<accumulator0>.2d, #10
    // Fold raw column 3 before forwarding its carry.
    ext v<swapped>.16b, v<right1>.16b, v<right1>.16b, #8
    umull v<accumulator1>.2d, v<left6>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right2>.16b, v<right2>.16b, #8
    umlal2 v<accumulator1>.2d, v<left5>.4s, v<swapped>.4s
    umlal v<accumulator1>.2d, v<left5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right3>.16b, v<right3>.16b, #8
    umlal2 v<accumulator1>.2d, v<left4>.4s, v<swapped>.4s
    umlal v<accumulator1>.2d, v<left4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right4>.16b, v<right4>.16b, #8
    umlal2 v<accumulator1>.2d, v<left3>.4s, v<swapped>.4s
    umlal v<accumulator1>.2d, v<left3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right5>.16b, v<right5>.16b, #8
    umlal2 v<accumulator1>.2d, v<left2>.4s, v<swapped>.4s
    umlal v<accumulator1>.2d, v<left2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right6>.16b, v<right6>.16b, #8
    umlal2 v<accumulator1>.2d, v<left1>.4s, v<swapped>.4s
    ext v<swapped>.16b, v<right0>.16b, v<right0>.16b, #8
    umull2 v<raw_low>.2d, v<left1>.4s, v<swapped>.4s
    umlal v<raw_low>.2d, v<left1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right1>.16b, v<right1>.16b, #8
    umlal2 v<raw_low>.2d, v<left0>.4s, v<swapped>.4s
    umlal v<raw_low>.2d, v<left0>.2s, v<swapped>.2s
    shl v<scale_temp>.2d, v<raw_low>.2d, #1
    add v<raw_low>.2d, v<raw_low>.2d, v<scale_temp>.2d
    add v<accumulator1>.2d, v<accumulator1>.2d, v<raw_low>.2d
    usra v<accumulator1>.2d, v<accumulator0>.2d, #27
    sli v<raw_fold1>.2d, v<accumulator1>.2d, #17
    // Fold raw column 4 before forwarding its carry.
    umull v<accumulator0>.2d, v<left6>.2s, v<right2>.2s
    umlal2 v<accumulator0>.2d, v<left5>.4s, v<right2>.4s
    umlal v<accumulator0>.2d, v<left5>.2s, v<right3>.2s
    umlal2 v<accumulator0>.2d, v<left4>.4s, v<right3>.4s
    umlal v<accumulator0>.2d, v<left4>.2s, v<right4>.2s
    umlal2 v<accumulator0>.2d, v<left3>.4s, v<right4>.4s
    umlal v<accumulator0>.2d, v<left3>.2s, v<right5>.2s
    umlal2 v<accumulator0>.2d, v<left2>.4s, v<right5>.4s
    umlal v<accumulator0>.2d, v<left2>.2s, v<right6>.2s
    umull v<raw_low>.2d, v<left2>.2s, v<right0>.2s
    umlal2 v<raw_low>.2d, v<left1>.4s, v<right0>.4s
    umlal v<raw_low>.2d, v<left1>.2s, v<right1>.2s
    umlal2 v<raw_low>.2d, v<left0>.4s, v<right1>.4s
    umlal v<raw_low>.2d, v<left0>.2s, v<right2>.2s
    shl v<scale_temp>.2d, v<raw_low>.2d, #1
    add v<raw_low>.2d, v<raw_low>.2d, v<scale_temp>.2d
    add v<accumulator0>.2d, v<accumulator0>.2d, v<raw_low>.2d
    usra v<accumulator0>.2d, v<accumulator1>.2d, #27
    sli v<raw_fold1>.2d, v<accumulator0>.2d, #44
    ushr v<raw_fold2>.2d, v<accumulator0>.2d, #20
    // Fold raw column 5 before forwarding its carry.
    ext v<swapped>.16b, v<right2>.16b, v<right2>.16b, #8
    umull v<accumulator1>.2d, v<left6>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right3>.16b, v<right3>.16b, #8
    umlal2 v<accumulator1>.2d, v<left5>.4s, v<swapped>.4s
    umlal v<accumulator1>.2d, v<left5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right4>.16b, v<right4>.16b, #8
    umlal2 v<accumulator1>.2d, v<left4>.4s, v<swapped>.4s
    umlal v<accumulator1>.2d, v<left4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right5>.16b, v<right5>.16b, #8
    umlal2 v<accumulator1>.2d, v<left3>.4s, v<swapped>.4s
    umlal v<accumulator1>.2d, v<left3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right6>.16b, v<right6>.16b, #8
    umlal2 v<accumulator1>.2d, v<left2>.4s, v<swapped>.4s
    ext v<swapped>.16b, v<right0>.16b, v<right0>.16b, #8
    umull2 v<raw_low>.2d, v<left2>.4s, v<swapped>.4s
    umlal v<raw_low>.2d, v<left2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right1>.16b, v<right1>.16b, #8
    umlal2 v<raw_low>.2d, v<left1>.4s, v<swapped>.4s
    umlal v<raw_low>.2d, v<left1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right2>.16b, v<right2>.16b, #8
    umlal2 v<raw_low>.2d, v<left0>.4s, v<swapped>.4s
    umlal v<raw_low>.2d, v<left0>.2s, v<swapped>.2s
    shl v<scale_temp>.2d, v<raw_low>.2d, #1
    add v<raw_low>.2d, v<raw_low>.2d, v<scale_temp>.2d
    add v<accumulator1>.2d, v<accumulator1>.2d, v<raw_low>.2d
    usra v<accumulator1>.2d, v<accumulator0>.2d, #27
    sli v<raw_fold2>.2d, v<accumulator1>.2d, #7
    // Fold raw column 6 before forwarding its carry.
    umull v<accumulator0>.2d, v<left6>.2s, v<right3>.2s
    umlal2 v<accumulator0>.2d, v<left5>.4s, v<right3>.4s
    umlal v<accumulator0>.2d, v<left5>.2s, v<right4>.2s
    umlal2 v<accumulator0>.2d, v<left4>.4s, v<right4>.4s
    umlal v<accumulator0>.2d, v<left4>.2s, v<right5>.2s
    umlal2 v<accumulator0>.2d, v<left3>.4s, v<right5>.4s
    umlal v<accumulator0>.2d, v<left3>.2s, v<right6>.2s
    umull v<raw_low>.2d, v<left3>.2s, v<right0>.2s
    umlal2 v<raw_low>.2d, v<left2>.4s, v<right0>.4s
    umlal v<raw_low>.2d, v<left2>.2s, v<right1>.2s
    umlal2 v<raw_low>.2d, v<left1>.4s, v<right1>.4s
    umlal v<raw_low>.2d, v<left1>.2s, v<right2>.2s
    umlal2 v<raw_low>.2d, v<left0>.4s, v<right2>.4s
    umlal v<raw_low>.2d, v<left0>.2s, v<right3>.2s
    shl v<scale_temp>.2d, v<raw_low>.2d, #1
    add v<raw_low>.2d, v<raw_low>.2d, v<scale_temp>.2d
    add v<accumulator0>.2d, v<accumulator0>.2d, v<raw_low>.2d
    usra v<accumulator0>.2d, v<accumulator1>.2d, #27
    sli v<raw_fold2>.2d, v<accumulator0>.2d, #34
    // Fold raw column 7 before forwarding its carry.
    ext v<swapped>.16b, v<right3>.16b, v<right3>.16b, #8
    umull v<accumulator1>.2d, v<left6>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right4>.16b, v<right4>.16b, #8
    umlal2 v<accumulator1>.2d, v<left5>.4s, v<swapped>.4s
    umlal v<accumulator1>.2d, v<left5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right5>.16b, v<right5>.16b, #8
    umlal2 v<accumulator1>.2d, v<left4>.4s, v<swapped>.4s
    umlal v<accumulator1>.2d, v<left4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right6>.16b, v<right6>.16b, #8
    umlal2 v<accumulator1>.2d, v<left3>.4s, v<swapped>.4s
    ext v<swapped>.16b, v<right0>.16b, v<right0>.16b, #8
    umull2 v<raw_low>.2d, v<left3>.4s, v<swapped>.4s
    umlal v<raw_low>.2d, v<left3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right1>.16b, v<right1>.16b, #8
    umlal2 v<raw_low>.2d, v<left2>.4s, v<swapped>.4s
    umlal v<raw_low>.2d, v<left2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right2>.16b, v<right2>.16b, #8
    umlal2 v<raw_low>.2d, v<left1>.4s, v<swapped>.4s
    umlal v<raw_low>.2d, v<left1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right3>.16b, v<right3>.16b, #8
    umlal2 v<raw_low>.2d, v<left0>.4s, v<swapped>.4s
    umlal v<raw_low>.2d, v<left0>.2s, v<swapped>.2s
    shl v<scale_temp>.2d, v<raw_low>.2d, #1
    add v<raw_low>.2d, v<raw_low>.2d, v<scale_temp>.2d
    add v<accumulator1>.2d, v<accumulator1>.2d, v<raw_low>.2d
    usra v<accumulator1>.2d, v<accumulator0>.2d, #27
    sli v<raw_fold2>.2d, v<accumulator1>.2d, #61
    ushr v<raw_fold3>.2d, v<accumulator1>.2d, #3
    // Fold raw column 8 before forwarding its carry.
    umull v<accumulator0>.2d, v<left6>.2s, v<right4>.2s
    umlal2 v<accumulator0>.2d, v<left5>.4s, v<right4>.4s
    umlal v<accumulator0>.2d, v<left5>.2s, v<right5>.2s
    umlal2 v<accumulator0>.2d, v<left4>.4s, v<right5>.4s
    umlal v<accumulator0>.2d, v<left4>.2s, v<right6>.2s
    umull v<raw_low>.2d, v<left4>.2s, v<right0>.2s
    umlal2 v<raw_low>.2d, v<left3>.4s, v<right0>.4s
    umlal v<raw_low>.2d, v<left3>.2s, v<right1>.2s
    umlal2 v<raw_low>.2d, v<left2>.4s, v<right1>.4s
    umlal v<raw_low>.2d, v<left2>.2s, v<right2>.2s
    umlal2 v<raw_low>.2d, v<left1>.4s, v<right2>.4s
    umlal v<raw_low>.2d, v<left1>.2s, v<right3>.2s
    umlal2 v<raw_low>.2d, v<left0>.4s, v<right3>.4s
    umlal v<raw_low>.2d, v<left0>.2s, v<right4>.2s
    shl v<scale_temp>.2d, v<raw_low>.2d, #1
    add v<raw_low>.2d, v<raw_low>.2d, v<scale_temp>.2d
    add v<accumulator0>.2d, v<accumulator0>.2d, v<raw_low>.2d
    usra v<accumulator0>.2d, v<accumulator1>.2d, #27
    sli v<raw_fold3>.2d, v<accumulator0>.2d, #24
    // Fold raw column 9 before forwarding its carry.
    ext v<swapped>.16b, v<right4>.16b, v<right4>.16b, #8
    umull v<accumulator1>.2d, v<left6>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right5>.16b, v<right5>.16b, #8
    umlal2 v<accumulator1>.2d, v<left5>.4s, v<swapped>.4s
    umlal v<accumulator1>.2d, v<left5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right6>.16b, v<right6>.16b, #8
    umlal2 v<accumulator1>.2d, v<left4>.4s, v<swapped>.4s
    ext v<swapped>.16b, v<right0>.16b, v<right0>.16b, #8
    umull2 v<raw_low>.2d, v<left4>.4s, v<swapped>.4s
    umlal v<raw_low>.2d, v<left4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right1>.16b, v<right1>.16b, #8
    umlal2 v<raw_low>.2d, v<left3>.4s, v<swapped>.4s
    umlal v<raw_low>.2d, v<left3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right2>.16b, v<right2>.16b, #8
    umlal2 v<raw_low>.2d, v<left2>.4s, v<swapped>.4s
    umlal v<raw_low>.2d, v<left2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right3>.16b, v<right3>.16b, #8
    umlal2 v<raw_low>.2d, v<left1>.4s, v<swapped>.4s
    umlal v<raw_low>.2d, v<left1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right4>.16b, v<right4>.16b, #8
    umlal2 v<raw_low>.2d, v<left0>.4s, v<swapped>.4s
    umlal v<raw_low>.2d, v<left0>.2s, v<swapped>.2s
    shl v<scale_temp>.2d, v<raw_low>.2d, #1
    add v<raw_low>.2d, v<raw_low>.2d, v<scale_temp>.2d
    add v<accumulator1>.2d, v<accumulator1>.2d, v<raw_low>.2d
    usra v<accumulator1>.2d, v<accumulator0>.2d, #27
    sli v<raw_fold3>.2d, v<accumulator1>.2d, #51
    ushr v<raw_fold4>.2d, v<accumulator1>.2d, #13
    // Fold raw column 10 before forwarding its carry.
    umull v<accumulator0>.2d, v<left6>.2s, v<right5>.2s
    umlal2 v<accumulator0>.2d, v<left5>.4s, v<right5>.4s
    umlal v<accumulator0>.2d, v<left5>.2s, v<right6>.2s
    umull v<raw_low>.2d, v<left5>.2s, v<right0>.2s
    umlal2 v<raw_low>.2d, v<left4>.4s, v<right0>.4s
    umlal v<raw_low>.2d, v<left4>.2s, v<right1>.2s
    umlal2 v<raw_low>.2d, v<left3>.4s, v<right1>.4s
    umlal v<raw_low>.2d, v<left3>.2s, v<right2>.2s
    umlal2 v<raw_low>.2d, v<left2>.4s, v<right2>.4s
    umlal v<raw_low>.2d, v<left2>.2s, v<right3>.2s
    umlal2 v<raw_low>.2d, v<left1>.4s, v<right3>.4s
    umlal v<raw_low>.2d, v<left1>.2s, v<right4>.2s
    umlal2 v<raw_low>.2d, v<left0>.4s, v<right4>.4s
    umlal v<raw_low>.2d, v<left0>.2s, v<right5>.2s
    shl v<scale_temp>.2d, v<raw_low>.2d, #1
    add v<raw_low>.2d, v<raw_low>.2d, v<scale_temp>.2d
    add v<accumulator0>.2d, v<accumulator0>.2d, v<raw_low>.2d
    usra v<accumulator0>.2d, v<accumulator1>.2d, #27
    sli v<raw_fold4>.2d, v<accumulator0>.2d, #14
    // Fold raw column 11 before forwarding its carry.
    ext v<swapped>.16b, v<right5>.16b, v<right5>.16b, #8
    umull v<accumulator1>.2d, v<left6>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right6>.16b, v<right6>.16b, #8
    umlal2 v<accumulator1>.2d, v<left5>.4s, v<swapped>.4s
    ext v<swapped>.16b, v<right0>.16b, v<right0>.16b, #8
    umull2 v<raw_low>.2d, v<left5>.4s, v<swapped>.4s
    umlal v<raw_low>.2d, v<left5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right1>.16b, v<right1>.16b, #8
    umlal2 v<raw_low>.2d, v<left4>.4s, v<swapped>.4s
    umlal v<raw_low>.2d, v<left4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right2>.16b, v<right2>.16b, #8
    umlal2 v<raw_low>.2d, v<left3>.4s, v<swapped>.4s
    umlal v<raw_low>.2d, v<left3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right3>.16b, v<right3>.16b, #8
    umlal2 v<raw_low>.2d, v<left2>.4s, v<swapped>.4s
    umlal v<raw_low>.2d, v<left2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right4>.16b, v<right4>.16b, #8
    umlal2 v<raw_low>.2d, v<left1>.4s, v<swapped>.4s
    umlal v<raw_low>.2d, v<left1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right5>.16b, v<right5>.16b, #8
    umlal2 v<raw_low>.2d, v<left0>.4s, v<swapped>.4s
    umlal v<raw_low>.2d, v<left0>.2s, v<swapped>.2s
    shl v<scale_temp>.2d, v<raw_low>.2d, #1
    add v<raw_low>.2d, v<raw_low>.2d, v<scale_temp>.2d
    add v<accumulator1>.2d, v<accumulator1>.2d, v<raw_low>.2d
    usra v<accumulator1>.2d, v<accumulator0>.2d, #27
    sli v<raw_fold4>.2d, v<accumulator1>.2d, #41
    ushr v<raw_fold5>.2d, v<accumulator1>.2d, #23
    // Fold raw column 12 before forwarding its carry.
    umull v<accumulator0>.2d, v<left6>.2s, v<right6>.2s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #27
    sli v<raw_fold5>.2d, v<accumulator0>.2d, #4
    mov x<modulus_top_plus_one>, #0x30
    umov x<fold0>, v<raw_fold0>.d[0]
    umov x<fold1>, v<raw_fold1>.d[0]
    umov x<fold2>, v<raw_fold2>.d[0]
    umov x<fold3>, v<raw_fold3>.d[0]
    umov x<fold4>, v<raw_fold4>.d[0]
    umov x<fold5>, v<raw_fold5>.d[0]
    and x<remainder>, x<fold0>, #0xfffffffffffffff
    mov x<prime_factor>, #3
    mul x<inject_low>, x<remainder>, x<prime_factor>
    extr x<quotient0>, x<fold1>, x<fold0>, #60
    extr x<quotient1>, x<fold2>, x<fold1>, #60
    extr x<quotient2>, x<fold3>, x<fold2>, #60
    extr x<quotient3>, x<fold4>, x<fold3>, #60
    extr x<quotient4>, x<fold5>, x<fold4>, #60
    lsr x<quotient5>, x<fold5>, #60
    lsl x<inject0>, x<inject_low>, #8
    lsr x<inject1>, x<inject_low>, #56
    cmp x<inject_low>, x<inject_low>
    adcs x<result0>, x<quotient0>, xzr
    adcs x<result1>, x<quotient1>, xzr
    adcs x<result2>, x<quotient2>, xzr
    adcs x<result3>, x<quotient3>, xzr
    adcs x<result4>, x<quotient4>, x<inject0>
    adc x<result5>, x<quotient5>, x<inject1>

    // If S >= 48*2^320, subtract 48*2^320. Otherwise restore X = S-1.
    cmp x<result5>, #48
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    sbcs x<result0>, x<result0>, xzr
    sbcs x<result1>, x<result1>, xzr
    sbcs x<result2>, x<result2>, xzr
    sbcs x<result3>, x<result3>, xzr
    sbcs x<result4>, x<result4>, xzr
    sbc x<result5>, x<result5>, xzr
    sub x<result5>, x<result5>, x<top_correction>
    stp x<result0>, x<result1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<result2>, x<result3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<result4>, x<result5>, [x0, #32] // @slothy:writes=[field_buffers]
    umov x<fold0>, v<raw_fold0>.d[1]
    umov x<fold1>, v<raw_fold1>.d[1]
    umov x<fold2>, v<raw_fold2>.d[1]
    umov x<fold3>, v<raw_fold3>.d[1]
    umov x<fold4>, v<raw_fold4>.d[1]
    umov x<fold5>, v<raw_fold5>.d[1]
    and x<remainder>, x<fold0>, #0xfffffffffffffff
    mov x<prime_factor>, #3
    mul x<inject_low>, x<remainder>, x<prime_factor>
    extr x<quotient0>, x<fold1>, x<fold0>, #60
    extr x<quotient1>, x<fold2>, x<fold1>, #60
    extr x<quotient2>, x<fold3>, x<fold2>, #60
    extr x<quotient3>, x<fold4>, x<fold3>, #60
    extr x<quotient4>, x<fold5>, x<fold4>, #60
    lsr x<quotient5>, x<fold5>, #60
    lsl x<inject0>, x<inject_low>, #8
    lsr x<inject1>, x<inject_low>, #56
    cmp x<inject_low>, x<inject_low>
    adcs x<result0>, x<quotient0>, xzr
    adcs x<result1>, x<quotient1>, xzr
    adcs x<result2>, x<quotient2>, xzr
    adcs x<result3>, x<quotient3>, xzr
    adcs x<result4>, x<quotient4>, x<inject0>
    adc x<result5>, x<quotient5>, x<inject1>

    // If S >= 48*2^320, subtract 48*2^320. Otherwise restore X = S-1.
    cmp x<result5>, #48
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    sbcs x<result0>, x<result0>, xzr
    sbcs x<result1>, x<result1>, xzr
    sbcs x<result2>, x<result2>, xzr
    sbcs x<result3>, x<result3>, xzr
    sbcs x<result4>, x<result4>, xzr
    sbc x<result5>, x<result5>, xzr
    sub x<result5>, x<result5>, x<top_correction>
    stp x<result0>, x<result1>, [x0, #48] // @slothy:writes=[field_buffers]
    stp x<result2>, x<result3>, [x0, #64] // @slothy:writes=[field_buffers]
    stp x<result4>, x<result5>, [x0, #80] // @slothy:writes=[field_buffers]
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
.size fe3t2p324m1_xp2a1_montsqr_ulazy2p_ucano, .-fe3t2p324m1_xp2a1_montsqr_ulazy2p_ucano
.section .note.GNU-stack,"",%progbits
