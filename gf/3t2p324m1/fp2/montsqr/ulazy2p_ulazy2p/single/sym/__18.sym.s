// @id: gf_fp2_3t2p324m1_xp2a1_montsqr_ulazy2p_ulazy2p__18
// @tags: fp2, montgomery, square, radix27, twisted-pair, ulazy2p-ulazy2p, fmov-pack
// @parent: gf_fp2_3t2p324m1_xp2a1_montsqr_ulazy2p_ulazy2p__17
// @note: Compute the terminal Karatsuba pair before the main sweep. Scale each right pair in place by 3 as its unscaled lifetime ends, and accumulate direct and wrapped columns together before applying the Montgomery quotient.

// x0 = out, x1 = a. Inputs are in [0,2p), outputs are in [0,2p), and R = 2^384.
.text
.p2align 6
.global fe3t2p324m1_xp2a1_montsqr_ulazy2p_ulazy2p
.type fe3t2p324m1_xp2a1_montsqr_ulazy2p_ulazy2p, %function
fe3t2p324m1_xp2a1_montsqr_ulazy2p_ulazy2p:
    stp x19, x20, [sp, #-112]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp d8, d9, [sp, #48]
    stp d10, d11, [sp, #64]
    stp d12, d13, [sp, #80]
    stp d14, d15, [sp, #96]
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
    movi v<extension_zero>.16b, #0
    shl v<extension>.4s, v<a3>.4s, #27
    ext v<extension>.16b, v<extension_zero>.16b, v<extension>.16b, #4
    orr v<a2>.16b, v<a2>.16b, v<extension>.16b
    shl v<extension>.4s, v<b3>.4s, #27
    ext v<extension>.16b, v<extension_zero>.16b, v<extension>.16b, #4
    orr v<b2>.16b, v<b2>.16b, v<extension>.16b
    movi v<digit_bias>.16b, #255
    ushr v<digit_bias>.4s, v<digit_bias>.4s, #4
    movi v<bias_unit>.4s, #1
    sub v<digit_bias>.4s, v<digit_bias>.4s, v<bias_unit>.4s
    orr v<first_bias>.16b, v<digit_bias>.16b, v<digit_bias>.16b
    orr v<last_bias>.16b, v<digit_bias>.16b, v<digit_bias>.16b
    mov x<bias_word>, #0xfffd
    movk x<bias_word>, #0xfff, lsl #16
    ins v<first_bias>.s[0], w<bias_word>
    mov x<bias_word>, #0xfffe
    movk x<bias_word>, #0x47ff, lsl #16
    ins v<last_bias>.s[3], w<bias_word>
    add v<sum>.4s, v<a0>.4s, v<b0>.4s
    sub v<difference>.4s, v<a0>.4s, v<b0>.4s
    add v<difference>.4s, v<difference>.4s, v<first_bias>.4s
    zip1 v<left0>.4s, v<sum>.4s, v<a0>.4s
    zip2 v<left1>.4s, v<sum>.4s, v<a0>.4s
    zip1 v<right0>.4s, v<difference>.4s, v<b0>.4s
    zip2 v<right1>.4s, v<difference>.4s, v<b0>.4s
    add v<sum>.4s, v<a1>.4s, v<b1>.4s
    sub v<difference>.4s, v<a1>.4s, v<b1>.4s
    add v<difference>.4s, v<difference>.4s, v<digit_bias>.4s
    zip1 v<left2>.4s, v<sum>.4s, v<a1>.4s
    zip2 v<left3>.4s, v<sum>.4s, v<a1>.4s
    zip1 v<right2>.4s, v<difference>.4s, v<b1>.4s
    zip2 v<right3>.4s, v<difference>.4s, v<b1>.4s
    add v<sum>.4s, v<a2>.4s, v<b2>.4s
    sub v<difference>.4s, v<a2>.4s, v<b2>.4s
    add v<difference>.4s, v<difference>.4s, v<last_bias>.4s
    zip1 v<left4>.4s, v<sum>.4s, v<a2>.4s
    zip2 v<left5>.4s, v<sum>.4s, v<a2>.4s
    zip1 v<right4>.4s, v<difference>.4s, v<b2>.4s
    zip2 v<right5>.4s, v<difference>.4s, v<b2>.4s
    addp v<left_summary0>.2d, v<left0>.2d, v<left1>.2d
    addp v<left_summary1>.2d, v<left2>.2d, v<left3>.2d
    addp v<left_summary2>.2d, v<left4>.2d, v<left5>.2d
    addp v<right_summary0>.2d, v<right0>.2d, v<right1>.2d
    addp v<right_summary1>.2d, v<right2>.2d, v<right3>.2d
    addp v<right_summary2>.2d, v<right4>.2d, v<right5>.2d
    movi v<twist_multiplier>.4s, #3
    // Compute the unscaled terminal group before mutating the right bank.
    umull v<twist_even>.2d, v<left5>.2s, v<right0>.2s
    umull2 v<twist_upper>.2d, v<left5>.4s, v<right0>.4s
    ext v<twisted_rotated>.16b, v<right_summary0>.16b, v<right_summary0>.16b, #8
    umull2 v<twist_middle>.2d, v<left_summary2>.4s, v<twisted_rotated>.4s
    umlal v<twist_even>.2d, v<left4>.2s, v<right1>.2s
    umlal2 v<twist_upper>.2d, v<left4>.4s, v<right1>.4s
    ext v<twisted_rotated>.16b, v<right_summary0>.16b, v<right_summary0>.16b, #8
    umlal v<twist_middle>.2d, v<left_summary2>.2s, v<twisted_rotated>.2s
    umlal v<twist_even>.2d, v<left3>.2s, v<right2>.2s
    umlal2 v<twist_upper>.2d, v<left3>.4s, v<right2>.4s
    ext v<twisted_rotated>.16b, v<right_summary1>.16b, v<right_summary1>.16b, #8
    umlal2 v<twist_middle>.2d, v<left_summary1>.4s, v<twisted_rotated>.4s
    umlal v<twist_even>.2d, v<left2>.2s, v<right3>.2s
    umlal2 v<twist_upper>.2d, v<left2>.4s, v<right3>.4s
    ext v<twisted_rotated>.16b, v<right_summary1>.16b, v<right_summary1>.16b, #8
    umlal v<twist_middle>.2d, v<left_summary1>.2s, v<twisted_rotated>.2s
    umlal v<twist_even>.2d, v<left1>.2s, v<right4>.2s
    umlal2 v<twist_upper>.2d, v<left1>.4s, v<right4>.4s
    ext v<twisted_rotated>.16b, v<right_summary2>.16b, v<right_summary2>.16b, #8
    umlal2 v<twist_middle>.2d, v<left_summary0>.4s, v<twisted_rotated>.4s
    umlal v<twist_even>.2d, v<left0>.2s, v<right5>.2s
    umlal2 v<twist_upper>.2d, v<left0>.4s, v<right5>.4s
    ext v<twisted_rotated>.16b, v<right_summary2>.16b, v<right_summary2>.16b, #8
    umlal v<twist_middle>.2d, v<left_summary0>.2s, v<twisted_rotated>.2s
    sub v<twist_middle>.2d, v<twist_middle>.2d, v<twist_even>.2d
    sub v<twist_middle>.2d, v<twist_middle>.2d, v<twist_upper>.2d
    shl v<small_scale>.2d, v<twist_even>.2d, #1
    add v<end_even>.2d, v<twist_even>.2d, v<small_scale>.2d
    shl v<small_scale>.2d, v<twist_middle>.2d, #1
    add v<end_odd>.2d, v<twist_middle>.2d, v<small_scale>.2d
    orr v<twist_previous>.16b, v<twist_upper>.16b, v<twist_upper>.16b
    // Rotate the prime seam to pair 0.
    mul v<right0>.4s, v<right0>.4s, v<twist_multiplier>.4s
    addp v<right_summary0>.2d, v<right0>.2d, v<right1>.2d
    umull v<twist_even>.2d, v<left0>.2s, v<right0>.2s
    umull2 v<twist_upper>.2d, v<left0>.4s, v<right0>.4s
    umull v<twist_middle>.2d, v<left_summary0>.2s, v<right_summary0>.2s
    umlal v<twist_even>.2d, v<left5>.2s, v<right1>.2s
    umlal2 v<twist_upper>.2d, v<left5>.4s, v<right1>.4s
    umlal2 v<twist_middle>.2d, v<left_summary2>.4s, v<right_summary0>.4s
    umlal v<twist_even>.2d, v<left4>.2s, v<right2>.2s
    umlal2 v<twist_upper>.2d, v<left4>.4s, v<right2>.4s
    umlal v<twist_middle>.2d, v<left_summary2>.2s, v<right_summary1>.2s
    umlal v<twist_even>.2d, v<left3>.2s, v<right3>.2s
    umlal2 v<twist_upper>.2d, v<left3>.4s, v<right3>.4s
    umlal2 v<twist_middle>.2d, v<left_summary1>.4s, v<right_summary1>.4s
    umlal v<twist_even>.2d, v<left2>.2s, v<right4>.2s
    umlal2 v<twist_upper>.2d, v<left2>.4s, v<right4>.4s
    umlal v<twist_middle>.2d, v<left_summary1>.2s, v<right_summary2>.2s
    umlal v<twist_even>.2d, v<left1>.2s, v<right5>.2s
    umlal2 v<twist_upper>.2d, v<left1>.4s, v<right5>.4s
    umlal2 v<twist_middle>.2d, v<left_summary0>.4s, v<right_summary2>.4s
    sub v<twist_middle>.2d, v<twist_middle>.2d, v<twist_even>.2d
    sub v<twist_middle>.2d, v<twist_middle>.2d, v<twist_upper>.2d
    add v<twist_even>.2d, v<twist_even>.2d, v<twist_previous>.2d
    usra v<twist_middle>.2d, v<twist_even>.2d, #27
    orr v<twist_previous>.16b, v<twist_upper>.16b, v<twist_upper>.16b
    usra v<twist_previous>.2d, v<twist_middle>.2d, #27
    orr v<folded0>.16b, v<twist_even>.16b, v<twist_even>.16b
    sli v<folded0>.2d, v<twist_middle>.2d, #27
    // Rotate the prime seam to pair 1.
    mul v<right1>.4s, v<right1>.4s, v<twist_multiplier>.4s
    addp v<right_summary0>.2d, v<right0>.2d, v<right1>.2d
    umull v<twist_even>.2d, v<left1>.2s, v<right0>.2s
    umull2 v<twist_upper>.2d, v<left1>.4s, v<right0>.4s
    ext v<twisted_rotated>.16b, v<right_summary0>.16b, v<right_summary0>.16b, #8
    umull2 v<twist_middle>.2d, v<left_summary0>.4s, v<twisted_rotated>.4s
    umlal v<twist_even>.2d, v<left0>.2s, v<right1>.2s
    umlal2 v<twist_upper>.2d, v<left0>.4s, v<right1>.4s
    ext v<twisted_rotated>.16b, v<right_summary0>.16b, v<right_summary0>.16b, #8
    umlal v<twist_middle>.2d, v<left_summary0>.2s, v<twisted_rotated>.2s
    umlal v<twist_even>.2d, v<left5>.2s, v<right2>.2s
    umlal2 v<twist_upper>.2d, v<left5>.4s, v<right2>.4s
    ext v<twisted_rotated>.16b, v<right_summary1>.16b, v<right_summary1>.16b, #8
    umlal2 v<twist_middle>.2d, v<left_summary2>.4s, v<twisted_rotated>.4s
    umlal v<twist_even>.2d, v<left4>.2s, v<right3>.2s
    umlal2 v<twist_upper>.2d, v<left4>.4s, v<right3>.4s
    ext v<twisted_rotated>.16b, v<right_summary1>.16b, v<right_summary1>.16b, #8
    umlal v<twist_middle>.2d, v<left_summary2>.2s, v<twisted_rotated>.2s
    umlal v<twist_even>.2d, v<left3>.2s, v<right4>.2s
    umlal2 v<twist_upper>.2d, v<left3>.4s, v<right4>.4s
    ext v<twisted_rotated>.16b, v<right_summary2>.16b, v<right_summary2>.16b, #8
    umlal2 v<twist_middle>.2d, v<left_summary1>.4s, v<twisted_rotated>.4s
    umlal v<twist_even>.2d, v<left2>.2s, v<right5>.2s
    umlal2 v<twist_upper>.2d, v<left2>.4s, v<right5>.4s
    ext v<twisted_rotated>.16b, v<right_summary2>.16b, v<right_summary2>.16b, #8
    umlal v<twist_middle>.2d, v<left_summary1>.2s, v<twisted_rotated>.2s
    sub v<twist_middle>.2d, v<twist_middle>.2d, v<twist_even>.2d
    sub v<twist_middle>.2d, v<twist_middle>.2d, v<twist_upper>.2d
    add v<twist_even>.2d, v<twist_even>.2d, v<twist_previous>.2d
    usra v<twist_middle>.2d, v<twist_even>.2d, #27
    orr v<twist_previous>.16b, v<twist_upper>.16b, v<twist_upper>.16b
    usra v<twist_previous>.2d, v<twist_middle>.2d, #27
    sli v<folded0>.2d, v<twist_even>.2d, #54
    ushr v<folded1>.2d, v<twist_even>.2d, #10
    sli v<folded1>.2d, v<twist_middle>.2d, #17
    // Rotate the prime seam to pair 2.
    mul v<right2>.4s, v<right2>.4s, v<twist_multiplier>.4s
    addp v<right_summary1>.2d, v<right2>.2d, v<right3>.2d
    umull v<twist_even>.2d, v<left2>.2s, v<right0>.2s
    umull2 v<twist_upper>.2d, v<left2>.4s, v<right0>.4s
    umull v<twist_middle>.2d, v<left_summary1>.2s, v<right_summary0>.2s
    umlal v<twist_even>.2d, v<left1>.2s, v<right1>.2s
    umlal2 v<twist_upper>.2d, v<left1>.4s, v<right1>.4s
    umlal2 v<twist_middle>.2d, v<left_summary0>.4s, v<right_summary0>.4s
    umlal v<twist_even>.2d, v<left0>.2s, v<right2>.2s
    umlal2 v<twist_upper>.2d, v<left0>.4s, v<right2>.4s
    umlal v<twist_middle>.2d, v<left_summary0>.2s, v<right_summary1>.2s
    umlal v<twist_even>.2d, v<left5>.2s, v<right3>.2s
    umlal2 v<twist_upper>.2d, v<left5>.4s, v<right3>.4s
    umlal2 v<twist_middle>.2d, v<left_summary2>.4s, v<right_summary1>.4s
    umlal v<twist_even>.2d, v<left4>.2s, v<right4>.2s
    umlal2 v<twist_upper>.2d, v<left4>.4s, v<right4>.4s
    umlal v<twist_middle>.2d, v<left_summary2>.2s, v<right_summary2>.2s
    umlal v<twist_even>.2d, v<left3>.2s, v<right5>.2s
    umlal2 v<twist_upper>.2d, v<left3>.4s, v<right5>.4s
    umlal2 v<twist_middle>.2d, v<left_summary1>.4s, v<right_summary2>.4s
    sub v<twist_middle>.2d, v<twist_middle>.2d, v<twist_even>.2d
    sub v<twist_middle>.2d, v<twist_middle>.2d, v<twist_upper>.2d
    add v<twist_even>.2d, v<twist_even>.2d, v<twist_previous>.2d
    usra v<twist_middle>.2d, v<twist_even>.2d, #27
    orr v<twist_previous>.16b, v<twist_upper>.16b, v<twist_upper>.16b
    usra v<twist_previous>.2d, v<twist_middle>.2d, #27
    sli v<folded1>.2d, v<twist_even>.2d, #44
    ushr v<folded2>.2d, v<twist_even>.2d, #20
    sli v<folded2>.2d, v<twist_middle>.2d, #7
    // Rotate the prime seam to pair 3.
    mul v<right3>.4s, v<right3>.4s, v<twist_multiplier>.4s
    addp v<right_summary1>.2d, v<right2>.2d, v<right3>.2d
    umull v<twist_even>.2d, v<left3>.2s, v<right0>.2s
    umull2 v<twist_upper>.2d, v<left3>.4s, v<right0>.4s
    ext v<twisted_rotated>.16b, v<right_summary0>.16b, v<right_summary0>.16b, #8
    umull2 v<twist_middle>.2d, v<left_summary1>.4s, v<twisted_rotated>.4s
    umlal v<twist_even>.2d, v<left2>.2s, v<right1>.2s
    umlal2 v<twist_upper>.2d, v<left2>.4s, v<right1>.4s
    ext v<twisted_rotated>.16b, v<right_summary0>.16b, v<right_summary0>.16b, #8
    umlal v<twist_middle>.2d, v<left_summary1>.2s, v<twisted_rotated>.2s
    umlal v<twist_even>.2d, v<left1>.2s, v<right2>.2s
    umlal2 v<twist_upper>.2d, v<left1>.4s, v<right2>.4s
    ext v<twisted_rotated>.16b, v<right_summary1>.16b, v<right_summary1>.16b, #8
    umlal2 v<twist_middle>.2d, v<left_summary0>.4s, v<twisted_rotated>.4s
    umlal v<twist_even>.2d, v<left0>.2s, v<right3>.2s
    umlal2 v<twist_upper>.2d, v<left0>.4s, v<right3>.4s
    ext v<twisted_rotated>.16b, v<right_summary1>.16b, v<right_summary1>.16b, #8
    umlal v<twist_middle>.2d, v<left_summary0>.2s, v<twisted_rotated>.2s
    umlal v<twist_even>.2d, v<left5>.2s, v<right4>.2s
    umlal2 v<twist_upper>.2d, v<left5>.4s, v<right4>.4s
    ext v<twisted_rotated>.16b, v<right_summary2>.16b, v<right_summary2>.16b, #8
    umlal2 v<twist_middle>.2d, v<left_summary2>.4s, v<twisted_rotated>.4s
    umlal v<twist_even>.2d, v<left4>.2s, v<right5>.2s
    umlal2 v<twist_upper>.2d, v<left4>.4s, v<right5>.4s
    ext v<twisted_rotated>.16b, v<right_summary2>.16b, v<right_summary2>.16b, #8
    umlal v<twist_middle>.2d, v<left_summary2>.2s, v<twisted_rotated>.2s
    sub v<twist_middle>.2d, v<twist_middle>.2d, v<twist_even>.2d
    sub v<twist_middle>.2d, v<twist_middle>.2d, v<twist_upper>.2d
    add v<twist_even>.2d, v<twist_even>.2d, v<twist_previous>.2d
    usra v<twist_middle>.2d, v<twist_even>.2d, #27
    orr v<twist_previous>.16b, v<twist_upper>.16b, v<twist_upper>.16b
    usra v<twist_previous>.2d, v<twist_middle>.2d, #27
    sli v<folded2>.2d, v<twist_even>.2d, #34
    sli v<folded2>.2d, v<twist_middle>.2d, #61
    ushr v<folded3>.2d, v<twist_middle>.2d, #3
    // Rotate the prime seam to pair 4.
    mul v<right4>.4s, v<right4>.4s, v<twist_multiplier>.4s
    addp v<right_summary2>.2d, v<right4>.2d, v<right5>.2d
    umull v<twist_even>.2d, v<left4>.2s, v<right0>.2s
    umull2 v<twist_upper>.2d, v<left4>.4s, v<right0>.4s
    umull v<twist_middle>.2d, v<left_summary2>.2s, v<right_summary0>.2s
    umlal v<twist_even>.2d, v<left3>.2s, v<right1>.2s
    umlal2 v<twist_upper>.2d, v<left3>.4s, v<right1>.4s
    umlal2 v<twist_middle>.2d, v<left_summary1>.4s, v<right_summary0>.4s
    umlal v<twist_even>.2d, v<left2>.2s, v<right2>.2s
    umlal2 v<twist_upper>.2d, v<left2>.4s, v<right2>.4s
    umlal v<twist_middle>.2d, v<left_summary1>.2s, v<right_summary1>.2s
    umlal v<twist_even>.2d, v<left1>.2s, v<right3>.2s
    umlal2 v<twist_upper>.2d, v<left1>.4s, v<right3>.4s
    umlal2 v<twist_middle>.2d, v<left_summary0>.4s, v<right_summary1>.4s
    umlal v<twist_even>.2d, v<left0>.2s, v<right4>.2s
    umlal2 v<twist_upper>.2d, v<left0>.4s, v<right4>.4s
    umlal v<twist_middle>.2d, v<left_summary0>.2s, v<right_summary2>.2s
    umlal v<twist_even>.2d, v<left5>.2s, v<right5>.2s
    umlal2 v<twist_upper>.2d, v<left5>.4s, v<right5>.4s
    umlal2 v<twist_middle>.2d, v<left_summary2>.4s, v<right_summary2>.4s
    sub v<twist_middle>.2d, v<twist_middle>.2d, v<twist_even>.2d
    sub v<twist_middle>.2d, v<twist_middle>.2d, v<twist_upper>.2d
    add v<twist_even>.2d, v<twist_even>.2d, v<twist_previous>.2d
    usra v<twist_middle>.2d, v<twist_even>.2d, #27
    orr v<twist_previous>.16b, v<twist_upper>.16b, v<twist_upper>.16b
    usra v<twist_previous>.2d, v<twist_middle>.2d, #27
    sli v<folded3>.2d, v<twist_even>.2d, #24
    sli v<folded3>.2d, v<twist_middle>.2d, #51
    ushr v<folded4>.2d, v<twist_middle>.2d, #13
    add v<end_even>.2d, v<end_even>.2d, v<twist_previous>.2d
    usra v<end_odd>.2d, v<end_even>.2d, #27
    sli v<folded4>.2d, v<end_even>.2d, #14
    sli v<folded4>.2d, v<end_odd>.2d, #41
    ushr v<folded5>.2d, v<end_odd>.2d, #23
    umov x<folded_lane0>, v<folded0>.d[0]
    umov x<folded_lane1>, v<folded1>.d[0]
    umov x<folded_lane2>, v<folded2>.d[0]
    umov x<folded_lane3>, v<folded3>.d[0]
    umov x<folded_lane4>, v<folded4>.d[0]
    umov x<folded_lane5>, v<folded5>.d[0]
    and x<remainder>, x<folded_lane0>, #0xfffffffffffffff
    mov x<prime_factor>, #3
    mul x<inject_low>, x<remainder>, x<prime_factor>
    extr x<quotient0>, x<folded_lane1>, x<folded_lane0>, #60
    extr x<quotient1>, x<folded_lane2>, x<folded_lane1>, #60
    extr x<quotient2>, x<folded_lane3>, x<folded_lane2>, #60
    extr x<quotient3>, x<folded_lane4>, x<folded_lane3>, #60
    extr x<quotient4>, x<folded_lane5>, x<folded_lane4>, #60
    lsr x<quotient5>, x<folded_lane5>, #60
    lsl x<inject0>, x<inject_low>, #8
    lsr x<inject1>, x<inject_low>, #56
    adds x<result4>, x<quotient4>, x<inject0>
    adc x<result5>, x<quotient5>, x<inject1>
    stp x<quotient0>, x<quotient1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<quotient2>, x<quotient3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<result4>, x<result5>, [x0, #32] // @slothy:writes=[field_buffers]
    umov x<folded_lane0>, v<folded0>.d[1]
    umov x<folded_lane1>, v<folded1>.d[1]
    umov x<folded_lane2>, v<folded2>.d[1]
    umov x<folded_lane3>, v<folded3>.d[1]
    umov x<folded_lane4>, v<folded4>.d[1]
    umov x<folded_lane5>, v<folded5>.d[1]
    and x<remainder>, x<folded_lane0>, #0x7ffffffffffffff
    mov x<prime_factor>, #3
    mul x<inject_low>, x<remainder>, x<prime_factor>
    extr x<quotient0>, x<folded_lane1>, x<folded_lane0>, #59
    extr x<quotient1>, x<folded_lane2>, x<folded_lane1>, #59
    extr x<quotient2>, x<folded_lane3>, x<folded_lane2>, #59
    extr x<quotient3>, x<folded_lane4>, x<folded_lane3>, #59
    extr x<quotient4>, x<folded_lane5>, x<folded_lane4>, #59
    lsr x<quotient5>, x<folded_lane5>, #59
    lsl x<inject0>, x<inject_low>, #9
    lsr x<inject1>, x<inject_low>, #55
    adds x<result4>, x<quotient4>, x<inject0>
    adc x<result5>, x<quotient5>, x<inject1>
    stp x<quotient0>, x<quotient1>, [x0, #48] // @slothy:writes=[field_buffers]
    stp x<quotient2>, x<quotient3>, [x0, #64] // @slothy:writes=[field_buffers]
    stp x<result4>, x<result5>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone0_end:

    ldp d14, d15, [sp, #96]
    ldp d12, d13, [sp, #80]
    ldp d10, d11, [sp, #64]
    ldp d8, d9, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #112
    ret
.size fe3t2p324m1_xp2a1_montsqr_ulazy2p_ulazy2p, .-fe3t2p324m1_xp2a1_montsqr_ulazy2p_ulazy2p
.section .note.GNU-stack,"",%progbits
