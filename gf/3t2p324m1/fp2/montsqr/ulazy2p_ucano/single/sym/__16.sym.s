// @id: gf_fp2_3t2p324m1_xp2a1_montsqr_ulazy2p_ucano__16
// @tags: fp2, montgomery, square, twisted-stream, radix27, ulazy2p-ucano, fmov-pack
// @parent: gf_fp2_3t2p324m1_xp2a1_montsqr_ulazy2p_ucano__15
// @note: Retire complete folded words into two native quotient streams and overlap the sparse injection with the remaining Karatsuba columns. Forward each upper coefficient directly to the next group.

// x0 = out, x1 = a. Inputs are in [0,2p), outputs are in [0,p), and R = 2^384.
.text
.p2align 6
.global fe3t2p324m1_xp2a1_montsqr_ulazy2p_ucano
.type fe3t2p324m1_xp2a1_montsqr_ulazy2p_ucano, %function
fe3t2p324m1_xp2a1_montsqr_ulazy2p_ucano:
    stp x19, x20, [sp, #-112]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp d8, d9, [sp, #48]
    stp d10, d11, [sp, #64]
    stp d12, d13, [sp, #80]
    stp d14, d15, [sp, #96]
    adrp x3, .Lmont_controls28
    add x3, x3, :lo12:.Lmont_controls28
    ldp q28, q29, [x3]
    ldp q30, q31, [x3, #32]
slothy_zone0_begin:
    movi v<digit27>.16b, #255
    ushr v<digit27>.4s, v<digit27>.4s, #5
    orr v<digit27_last>.16b, v<digit27>.16b, v<digit27>.16b
    mov x<narrow_max>, #0x3fffffff
    ins v<digit27_last>.s[3], w<narrow_max>
    ldr q<window0>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr q<window1>, [x1, #16] // @slothy:reads=[field_buffers]
    ldr q<window2>, [x1, #32] // @slothy:reads=[field_buffers]
    tbl v<radix_pairs>.16b, {v<window0>.16b}, v28.16b
    ushl v<radix_pairs>.2d, v<radix_pairs>.2d, v30.2d
    ushr v<radix_odd>.2d, v<radix_pairs>.2d, #27
    trn1 v<digit_groups>.4s, v<radix_pairs>.4s, v<radix_odd>.4s
    and v<a0>.16b, v<digit_groups>.16b, v<digit27>.16b
    ext v<part>.16b, v<window0>.16b, v<window1>.16b, #13
    tbl v<radix_pairs>.16b, {v<part>.16b}, v29.16b
    ushl v<radix_pairs>.2d, v<radix_pairs>.2d, v31.2d
    ushr v<radix_odd>.2d, v<radix_pairs>.2d, #27
    trn1 v<digit_groups>.4s, v<radix_pairs>.4s, v<radix_odd>.4s
    and v<a1>.16b, v<digit_groups>.16b, v<digit27>.16b
    ext v<part>.16b, v<window1>.16b, v<window2>.16b, #11
    tbl v<radix_pairs>.16b, {v<part>.16b}, v28.16b
    ushl v<radix_pairs>.2d, v<radix_pairs>.2d, v30.2d
    ushr v<radix_odd>.2d, v<radix_pairs>.2d, #27
    trn1 v<digit_groups>.4s, v<radix_pairs>.4s, v<radix_odd>.4s
    and v<a2>.16b, v<digit_groups>.16b, v<digit27_last>.16b
    ldr q<window0>, [x1, #48] // @slothy:reads=[field_buffers]
    ldr q<window1>, [x1, #64] // @slothy:reads=[field_buffers]
    ldr q<window2>, [x1, #80] // @slothy:reads=[field_buffers]
    tbl v<radix_pairs>.16b, {v<window0>.16b}, v28.16b
    ushl v<radix_pairs>.2d, v<radix_pairs>.2d, v30.2d
    ushr v<radix_odd>.2d, v<radix_pairs>.2d, #27
    trn1 v<digit_groups>.4s, v<radix_pairs>.4s, v<radix_odd>.4s
    and v<b0>.16b, v<digit_groups>.16b, v<digit27>.16b
    ext v<part>.16b, v<window0>.16b, v<window1>.16b, #13
    tbl v<radix_pairs>.16b, {v<part>.16b}, v29.16b
    ushl v<radix_pairs>.2d, v<radix_pairs>.2d, v31.2d
    ushr v<radix_odd>.2d, v<radix_pairs>.2d, #27
    trn1 v<digit_groups>.4s, v<radix_pairs>.4s, v<radix_odd>.4s
    and v<b1>.16b, v<digit_groups>.16b, v<digit27>.16b
    ext v<part>.16b, v<window1>.16b, v<window2>.16b, #11
    tbl v<radix_pairs>.16b, {v<part>.16b}, v28.16b
    ushl v<radix_pairs>.2d, v<radix_pairs>.2d, v30.2d
    ushr v<radix_odd>.2d, v<radix_pairs>.2d, #27
    trn1 v<digit_groups>.4s, v<radix_pairs>.4s, v<radix_odd>.4s
    and v<b2>.16b, v<digit_groups>.16b, v<digit27_last>.16b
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
    umull v<stream_even>.2d, v<left5>.2s, v<right0>.2s
    umull2 v<seam_carry>.2d, v<left5>.4s, v<right0>.4s
    ext v<once_rotated>.16b, v<right_summary0>.16b, v<right_summary0>.16b, #8
    umull2 v<stream_odd>.2d, v<left_summary2>.4s, v<once_rotated>.4s
    umlal v<stream_even>.2d, v<left4>.2s, v<right1>.2s
    umlal2 v<seam_carry>.2d, v<left4>.4s, v<right1>.4s
    umlal v<stream_odd>.2d, v<left_summary2>.2s, v<once_rotated>.2s
    umlal v<stream_even>.2d, v<left3>.2s, v<right2>.2s
    umlal2 v<seam_carry>.2d, v<left3>.4s, v<right2>.4s
    ext v<once_rotated>.16b, v<right_summary1>.16b, v<right_summary1>.16b, #8
    umlal2 v<stream_odd>.2d, v<left_summary1>.4s, v<once_rotated>.4s
    umlal v<stream_even>.2d, v<left2>.2s, v<right3>.2s
    umlal2 v<seam_carry>.2d, v<left2>.4s, v<right3>.4s
    umlal v<stream_odd>.2d, v<left_summary1>.2s, v<once_rotated>.2s
    umlal v<stream_even>.2d, v<left1>.2s, v<right4>.2s
    umlal2 v<seam_carry>.2d, v<left1>.4s, v<right4>.4s
    ext v<once_rotated>.16b, v<right_summary2>.16b, v<right_summary2>.16b, #8
    umlal2 v<stream_odd>.2d, v<left_summary0>.4s, v<once_rotated>.4s
    umlal v<stream_even>.2d, v<left0>.2s, v<right5>.2s
    umlal2 v<seam_carry>.2d, v<left0>.4s, v<right5>.4s
    umlal v<stream_odd>.2d, v<left_summary0>.2s, v<once_rotated>.2s
    sub v<stream_odd>.2d, v<stream_odd>.2d, v<stream_even>.2d
    sub v<stream_odd>.2d, v<stream_odd>.2d, v<seam_carry>.2d
    shl v<small_scale>.2d, v<stream_even>.2d, #1
    add v<carry_end_even>.2d, v<stream_even>.2d, v<small_scale>.2d
    shl v<small_scale>.2d, v<stream_odd>.2d, #1
    add v<carry_end_odd>.2d, v<stream_odd>.2d, v<small_scale>.2d
    mul v<right0>.4s, v<right0>.4s, v<twist_multiplier>.4s
    addp v<right_summary0>.2d, v<right0>.2d, v<right1>.2d
    umull v<stream_even>.2d, v<left0>.2s, v<right0>.2s
    umull2 v<stream_upper0>.2d, v<left0>.4s, v<right0>.4s
    umull v<stream_odd>.2d, v<left_summary0>.2s, v<right_summary0>.2s
    umlal v<stream_even>.2d, v<left5>.2s, v<right1>.2s
    umlal2 v<stream_upper0>.2d, v<left5>.4s, v<right1>.4s
    umlal2 v<stream_odd>.2d, v<left_summary2>.4s, v<right_summary0>.4s
    umlal v<stream_even>.2d, v<left4>.2s, v<right2>.2s
    umlal2 v<stream_upper0>.2d, v<left4>.4s, v<right2>.4s
    umlal v<stream_odd>.2d, v<left_summary2>.2s, v<right_summary1>.2s
    umlal v<stream_even>.2d, v<left3>.2s, v<right3>.2s
    umlal2 v<stream_upper0>.2d, v<left3>.4s, v<right3>.4s
    umlal2 v<stream_odd>.2d, v<left_summary1>.4s, v<right_summary1>.4s
    umlal v<stream_even>.2d, v<left2>.2s, v<right4>.2s
    umlal2 v<stream_upper0>.2d, v<left2>.4s, v<right4>.4s
    umlal v<stream_odd>.2d, v<left_summary1>.2s, v<right_summary2>.2s
    umlal v<stream_even>.2d, v<left1>.2s, v<right5>.2s
    umlal2 v<stream_upper0>.2d, v<left1>.4s, v<right5>.4s
    umlal2 v<stream_odd>.2d, v<left_summary0>.4s, v<right_summary2>.4s
    sub v<stream_odd>.2d, v<stream_odd>.2d, v<stream_even>.2d
    sub v<stream_odd>.2d, v<stream_odd>.2d, v<stream_upper0>.2d
    add v<stream_even>.2d, v<stream_even>.2d, v<seam_carry>.2d
    usra v<stream_odd>.2d, v<stream_even>.2d, #27
    usra v<stream_upper0>.2d, v<stream_odd>.2d, #27
    orr v<folded0>.16b, v<stream_even>.16b, v<stream_even>.16b
    sli v<folded0>.2d, v<stream_odd>.2d, #27
    mul v<right1>.4s, v<right1>.4s, v<twist_multiplier>.4s
    addp v<right_summary0>.2d, v<right0>.2d, v<right1>.2d
    umull v<stream_even>.2d, v<left1>.2s, v<right0>.2s
    umull2 v<stream_upper1>.2d, v<left1>.4s, v<right0>.4s
    ext v<once_rotated>.16b, v<right_summary0>.16b, v<right_summary0>.16b, #8
    umull2 v<stream_odd>.2d, v<left_summary0>.4s, v<once_rotated>.4s
    umlal v<stream_even>.2d, v<left0>.2s, v<right1>.2s
    umlal2 v<stream_upper1>.2d, v<left0>.4s, v<right1>.4s
    umlal v<stream_odd>.2d, v<left_summary0>.2s, v<once_rotated>.2s
    umlal v<stream_even>.2d, v<left5>.2s, v<right2>.2s
    umlal2 v<stream_upper1>.2d, v<left5>.4s, v<right2>.4s
    ext v<once_rotated>.16b, v<right_summary1>.16b, v<right_summary1>.16b, #8
    umlal2 v<stream_odd>.2d, v<left_summary2>.4s, v<once_rotated>.4s
    umlal v<stream_even>.2d, v<left4>.2s, v<right3>.2s
    umlal2 v<stream_upper1>.2d, v<left4>.4s, v<right3>.4s
    umlal v<stream_odd>.2d, v<left_summary2>.2s, v<once_rotated>.2s
    umlal v<stream_even>.2d, v<left3>.2s, v<right4>.2s
    umlal2 v<stream_upper1>.2d, v<left3>.4s, v<right4>.4s
    ext v<once_rotated>.16b, v<right_summary2>.16b, v<right_summary2>.16b, #8
    umlal2 v<stream_odd>.2d, v<left_summary1>.4s, v<once_rotated>.4s
    umlal v<stream_even>.2d, v<left2>.2s, v<right5>.2s
    umlal2 v<stream_upper1>.2d, v<left2>.4s, v<right5>.4s
    umlal v<stream_odd>.2d, v<left_summary1>.2s, v<once_rotated>.2s
    sub v<stream_odd>.2d, v<stream_odd>.2d, v<stream_even>.2d
    sub v<stream_odd>.2d, v<stream_odd>.2d, v<stream_upper1>.2d
    add v<stream_even>.2d, v<stream_even>.2d, v<stream_upper0>.2d
    usra v<stream_odd>.2d, v<stream_even>.2d, #27
    usra v<stream_upper1>.2d, v<stream_odd>.2d, #27
    sli v<folded0>.2d, v<stream_even>.2d, #54
    umov x<stream_word_0_0>, v<folded0>.d[0]
    and x<low_res_0>, x<stream_word_0_0>, #0xfffffffffffffff
    mov x<mod_scale>, #0x300
    mul x<injected_lo_0>, x<low_res_0>, x<mod_scale>
    umulh x<injected_hi_0>, x<low_res_0>, x<mod_scale>
    umov x<stream_word_1_0>, v<folded0>.d[1]
    and x<low_res_1>, x<stream_word_1_0>, #0x7ffffffffffffff
    mov x<mod_scale>, #0x600
    mul x<injected_lo_1>, x<low_res_1>, x<mod_scale>
    umulh x<injected_hi_1>, x<low_res_1>, x<mod_scale>
    ushr v<folded1>.2d, v<stream_even>.2d, #10
    sli v<folded1>.2d, v<stream_odd>.2d, #17
    mul v<right2>.4s, v<right2>.4s, v<twist_multiplier>.4s
    addp v<right_summary1>.2d, v<right2>.2d, v<right3>.2d
    umull v<stream_even>.2d, v<left2>.2s, v<right0>.2s
    umull2 v<stream_upper0>.2d, v<left2>.4s, v<right0>.4s
    umull v<stream_odd>.2d, v<left_summary1>.2s, v<right_summary0>.2s
    umlal v<stream_even>.2d, v<left1>.2s, v<right1>.2s
    umlal2 v<stream_upper0>.2d, v<left1>.4s, v<right1>.4s
    umlal2 v<stream_odd>.2d, v<left_summary0>.4s, v<right_summary0>.4s
    umlal v<stream_even>.2d, v<left0>.2s, v<right2>.2s
    umlal2 v<stream_upper0>.2d, v<left0>.4s, v<right2>.4s
    umlal v<stream_odd>.2d, v<left_summary0>.2s, v<right_summary1>.2s
    umlal v<stream_even>.2d, v<left5>.2s, v<right3>.2s
    umlal2 v<stream_upper0>.2d, v<left5>.4s, v<right3>.4s
    umlal2 v<stream_odd>.2d, v<left_summary2>.4s, v<right_summary1>.4s
    umlal v<stream_even>.2d, v<left4>.2s, v<right4>.2s
    umlal2 v<stream_upper0>.2d, v<left4>.4s, v<right4>.4s
    umlal v<stream_odd>.2d, v<left_summary2>.2s, v<right_summary2>.2s
    umlal v<stream_even>.2d, v<left3>.2s, v<right5>.2s
    umlal2 v<stream_upper0>.2d, v<left3>.4s, v<right5>.4s
    umlal2 v<stream_odd>.2d, v<left_summary1>.4s, v<right_summary2>.4s
    sub v<stream_odd>.2d, v<stream_odd>.2d, v<stream_even>.2d
    sub v<stream_odd>.2d, v<stream_odd>.2d, v<stream_upper0>.2d
    add v<stream_even>.2d, v<stream_even>.2d, v<stream_upper1>.2d
    usra v<stream_odd>.2d, v<stream_even>.2d, #27
    usra v<stream_upper0>.2d, v<stream_odd>.2d, #27
    sli v<folded1>.2d, v<stream_even>.2d, #44
    umov x<stream_word_0_1>, v<folded1>.d[0]
    extr x<native_quotient_00>, x<stream_word_0_1>, x<stream_word_0_0>, #60
    umov x<stream_word_1_1>, v<folded1>.d[1]
    extr x<native_quotient_10>, x<stream_word_1_1>, x<stream_word_1_0>, #59
    ushr v<folded2>.2d, v<stream_even>.2d, #20
    sli v<folded2>.2d, v<stream_odd>.2d, #7
    mul v<right3>.4s, v<right3>.4s, v<twist_multiplier>.4s
    addp v<right_summary1>.2d, v<right2>.2d, v<right3>.2d
    umull v<stream_even>.2d, v<left3>.2s, v<right0>.2s
    umull2 v<stream_upper1>.2d, v<left3>.4s, v<right0>.4s
    ext v<once_rotated>.16b, v<right_summary0>.16b, v<right_summary0>.16b, #8
    umull2 v<stream_odd>.2d, v<left_summary1>.4s, v<once_rotated>.4s
    umlal v<stream_even>.2d, v<left2>.2s, v<right1>.2s
    umlal2 v<stream_upper1>.2d, v<left2>.4s, v<right1>.4s
    umlal v<stream_odd>.2d, v<left_summary1>.2s, v<once_rotated>.2s
    umlal v<stream_even>.2d, v<left1>.2s, v<right2>.2s
    umlal2 v<stream_upper1>.2d, v<left1>.4s, v<right2>.4s
    ext v<once_rotated>.16b, v<right_summary1>.16b, v<right_summary1>.16b, #8
    umlal2 v<stream_odd>.2d, v<left_summary0>.4s, v<once_rotated>.4s
    umlal v<stream_even>.2d, v<left0>.2s, v<right3>.2s
    umlal2 v<stream_upper1>.2d, v<left0>.4s, v<right3>.4s
    umlal v<stream_odd>.2d, v<left_summary0>.2s, v<once_rotated>.2s
    umlal v<stream_even>.2d, v<left5>.2s, v<right4>.2s
    umlal2 v<stream_upper1>.2d, v<left5>.4s, v<right4>.4s
    ext v<once_rotated>.16b, v<right_summary2>.16b, v<right_summary2>.16b, #8
    umlal2 v<stream_odd>.2d, v<left_summary2>.4s, v<once_rotated>.4s
    umlal v<stream_even>.2d, v<left4>.2s, v<right5>.2s
    umlal2 v<stream_upper1>.2d, v<left4>.4s, v<right5>.4s
    umlal v<stream_odd>.2d, v<left_summary2>.2s, v<once_rotated>.2s
    sub v<stream_odd>.2d, v<stream_odd>.2d, v<stream_even>.2d
    sub v<stream_odd>.2d, v<stream_odd>.2d, v<stream_upper1>.2d
    add v<stream_even>.2d, v<stream_even>.2d, v<stream_upper0>.2d
    usra v<stream_odd>.2d, v<stream_even>.2d, #27
    usra v<stream_upper1>.2d, v<stream_odd>.2d, #27
    sli v<folded2>.2d, v<stream_even>.2d, #34
    sli v<folded2>.2d, v<stream_odd>.2d, #61
    umov x<stream_word_0_0>, v<folded2>.d[0]
    extr x<native_quotient_01>, x<stream_word_0_0>, x<stream_word_0_1>, #60
    umov x<stream_word_1_0>, v<folded2>.d[1]
    extr x<native_quotient_11>, x<stream_word_1_0>, x<stream_word_1_1>, #59
    ushr v<folded3>.2d, v<stream_odd>.2d, #3
    mul v<right4>.4s, v<right4>.4s, v<twist_multiplier>.4s
    addp v<right_summary2>.2d, v<right4>.2d, v<right5>.2d
    umull v<stream_even>.2d, v<left4>.2s, v<right0>.2s
    umull2 v<stream_upper0>.2d, v<left4>.4s, v<right0>.4s
    umull v<stream_odd>.2d, v<left_summary2>.2s, v<right_summary0>.2s
    umlal v<stream_even>.2d, v<left3>.2s, v<right1>.2s
    umlal2 v<stream_upper0>.2d, v<left3>.4s, v<right1>.4s
    umlal2 v<stream_odd>.2d, v<left_summary1>.4s, v<right_summary0>.4s
    umlal v<stream_even>.2d, v<left2>.2s, v<right2>.2s
    umlal2 v<stream_upper0>.2d, v<left2>.4s, v<right2>.4s
    umlal v<stream_odd>.2d, v<left_summary1>.2s, v<right_summary1>.2s
    umlal v<stream_even>.2d, v<left1>.2s, v<right3>.2s
    umlal2 v<stream_upper0>.2d, v<left1>.4s, v<right3>.4s
    umlal2 v<stream_odd>.2d, v<left_summary0>.4s, v<right_summary1>.4s
    umlal v<stream_even>.2d, v<left0>.2s, v<right4>.2s
    umlal2 v<stream_upper0>.2d, v<left0>.4s, v<right4>.4s
    umlal v<stream_odd>.2d, v<left_summary0>.2s, v<right_summary2>.2s
    umlal v<stream_even>.2d, v<left5>.2s, v<right5>.2s
    umlal2 v<stream_upper0>.2d, v<left5>.4s, v<right5>.4s
    umlal2 v<stream_odd>.2d, v<left_summary2>.4s, v<right_summary2>.4s
    sub v<stream_odd>.2d, v<stream_odd>.2d, v<stream_even>.2d
    sub v<stream_odd>.2d, v<stream_odd>.2d, v<stream_upper0>.2d
    add v<stream_even>.2d, v<stream_even>.2d, v<stream_upper1>.2d
    usra v<stream_odd>.2d, v<stream_even>.2d, #27
    usra v<stream_upper0>.2d, v<stream_odd>.2d, #27
    sli v<folded3>.2d, v<stream_even>.2d, #24
    sli v<folded3>.2d, v<stream_odd>.2d, #51
    umov x<stream_word_0_1>, v<folded3>.d[0]
    extr x<native_quotient_02>, x<stream_word_0_1>, x<stream_word_0_0>, #60
    umov x<stream_word_1_1>, v<folded3>.d[1]
    extr x<native_quotient_12>, x<stream_word_1_1>, x<stream_word_1_0>, #59
    ushr v<folded4>.2d, v<stream_odd>.2d, #13
    add v<carry_end_even>.2d, v<carry_end_even>.2d, v<stream_upper0>.2d
    usra v<carry_end_odd>.2d, v<carry_end_even>.2d, #27
    sli v<folded4>.2d, v<carry_end_even>.2d, #14
    sli v<folded4>.2d, v<carry_end_odd>.2d, #41
    umov x<stream_word_0_0>, v<folded4>.d[0]
    extr x<native_quotient_03>, x<stream_word_0_0>, x<stream_word_0_1>, #60
    umov x<stream_word_1_0>, v<folded4>.d[1]
    extr x<native_quotient_13>, x<stream_word_1_0>, x<stream_word_1_1>, #59
    ushr v<folded5>.2d, v<carry_end_odd>.2d, #23
    umov x<stream_word_0_1>, v<folded5>.d[0]
    extr x<native_quotient_04>, x<stream_word_0_1>, x<stream_word_0_0>, #60
    umov x<stream_word_1_1>, v<folded5>.d[1]
    extr x<native_quotient_14>, x<stream_word_1_1>, x<stream_word_1_0>, #59
    mov x<modulus_top_plus_one>, #0x30
    lsr x<native_quotient_05>, x<stream_word_0_1>, #60
    adds x<native_quotient_04>, x<native_quotient_04>, x<injected_lo_0>
    adc x<native_quotient_05>, x<native_quotient_05>, x<injected_hi_0>
    and x<all_ones>, x<native_quotient_00>, x<native_quotient_01>
    and x<all_ones>, x<all_ones>, x<native_quotient_02>
    and x<all_ones>, x<all_ones>, x<native_quotient_03>
    and x<all_ones>, x<all_ones>, x<native_quotient_04>
    adds x<check_low>, x<all_ones>, #1
    adc x<check_top>, x<native_quotient_05>, xzr
    cmp x<check_top>, #48
    csel x<top_remove>, x<modulus_top_plus_one>, xzr, cs
    adcs x<native_quotient_00>, x<native_quotient_00>, xzr
    adcs x<native_quotient_01>, x<native_quotient_01>, xzr
    adcs x<native_quotient_02>, x<native_quotient_02>, xzr
    adcs x<native_quotient_03>, x<native_quotient_03>, xzr
    adcs x<native_quotient_04>, x<native_quotient_04>, xzr
    adc x<native_quotient_05>, x<native_quotient_05>, xzr
    sub x<native_quotient_05>, x<native_quotient_05>, x<top_remove>
    stp x<native_quotient_00>, x<native_quotient_01>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<native_quotient_02>, x<native_quotient_03>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<native_quotient_04>, x<native_quotient_05>, [x0, #32] // @slothy:writes=[field_buffers]
    lsr x<native_quotient_15>, x<stream_word_1_1>, #59
    adds x<native_quotient_14>, x<native_quotient_14>, x<injected_lo_1>
    adc x<native_quotient_15>, x<native_quotient_15>, x<injected_hi_1>
    and x<all_ones>, x<native_quotient_10>, x<native_quotient_11>
    and x<all_ones>, x<all_ones>, x<native_quotient_12>
    and x<all_ones>, x<all_ones>, x<native_quotient_13>
    and x<all_ones>, x<all_ones>, x<native_quotient_14>
    adds x<check_low>, x<all_ones>, #1
    adc x<check_top>, x<native_quotient_15>, xzr
    cmp x<check_top>, #48
    csel x<top_remove>, x<modulus_top_plus_one>, xzr, cs
    adcs x<native_quotient_10>, x<native_quotient_10>, xzr
    adcs x<native_quotient_11>, x<native_quotient_11>, xzr
    adcs x<native_quotient_12>, x<native_quotient_12>, xzr
    adcs x<native_quotient_13>, x<native_quotient_13>, xzr
    adcs x<native_quotient_14>, x<native_quotient_14>, xzr
    adc x<native_quotient_15>, x<native_quotient_15>, xzr
    sub x<native_quotient_15>, x<native_quotient_15>, x<top_remove>
    stp x<native_quotient_10>, x<native_quotient_11>, [x0, #48] // @slothy:writes=[field_buffers]
    stp x<native_quotient_12>, x<native_quotient_13>, [x0, #64] // @slothy:writes=[field_buffers]
    stp x<native_quotient_14>, x<native_quotient_15>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone0_end:

    ldp d14, d15, [sp, #96]
    ldp d12, d13, [sp, #80]
    ldp d10, d11, [sp, #64]
    ldp d8, d9, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #112
    ret
.size fe3t2p324m1_xp2a1_montsqr_ulazy2p_ucano, .-fe3t2p324m1_xp2a1_montsqr_ulazy2p_ucano
.section .rodata
.p2align 6
.Lmont_controls28:
.quad 0x0706050403020100, 0x0d0c0b0a09080706
.quad 0x0706050403020100, 0x0e0d0c0b0a090807
.quad 0x0000000000000000, 0xfffffffffffffffa
.quad 0xfffffffffffffffc, 0xfffffffffffffffe

.section .note.GNU-stack,"",%progbits
