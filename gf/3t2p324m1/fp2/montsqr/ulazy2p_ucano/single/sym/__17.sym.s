// @id: gf_fp2_3t2p324m1_xp2a1_montsqr_ulazy2p_ucano__17
// @tags: fp2, montgomery, square, twisted-stream, radix27, ulazy2p-ucano, fmov-pack, signed-center
// @parent: gf_fp2_3t2p324m1_xp2a1_montsqr_ulazy2p_ucano__16
// @note: Place signed differences above the nonnegative imaginary stream, use a centered Montgomery quotient and restore p only for negative outputs.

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
    tbl v<radix_pairs>.16b, {v<window0>.16b}, v28.16b
    ushl v<radix_pairs>.2d, v<radix_pairs>.2d, v30.2d
    ushr v<radix_odd>.2d, v<radix_pairs>.2d, #27
    trn1 v<digit_groups>.4s, v<radix_pairs>.4s, v<radix_odd>.4s
    and v<a0>.16b, v<digit_groups>.16b, v<digit27>.16b
    ldr q<part>, [x1, #13] // @slothy:reads=[field_buffers]
    tbl v<radix_pairs>.16b, {v<part>.16b}, v29.16b
    ushl v<radix_pairs>.2d, v<radix_pairs>.2d, v31.2d
    ushr v<radix_odd>.2d, v<radix_pairs>.2d, #27
    trn1 v<digit_groups>.4s, v<radix_pairs>.4s, v<radix_odd>.4s
    and v<a1>.16b, v<digit_groups>.16b, v<digit27>.16b
    ldr q<part>, [x1, #27] // @slothy:reads=[field_buffers]
    tbl v<radix_pairs>.16b, {v<part>.16b}, v28.16b
    ushl v<radix_pairs>.2d, v<radix_pairs>.2d, v30.2d
    ushr v<radix_odd>.2d, v<radix_pairs>.2d, #27
    trn1 v<digit_groups>.4s, v<radix_pairs>.4s, v<radix_odd>.4s
    and v<a2>.16b, v<digit_groups>.16b, v<digit27_last>.16b
    ldr q<window0>, [x1, #48] // @slothy:reads=[field_buffers]
    tbl v<radix_pairs>.16b, {v<window0>.16b}, v28.16b
    ushl v<radix_pairs>.2d, v<radix_pairs>.2d, v30.2d
    ushr v<radix_odd>.2d, v<radix_pairs>.2d, #27
    trn1 v<digit_groups>.4s, v<radix_pairs>.4s, v<radix_odd>.4s
    and v<b0>.16b, v<digit_groups>.16b, v<digit27>.16b
    ldr q<part>, [x1, #61] // @slothy:reads=[field_buffers]
    tbl v<radix_pairs>.16b, {v<part>.16b}, v29.16b
    ushl v<radix_pairs>.2d, v<radix_pairs>.2d, v31.2d
    ushr v<radix_odd>.2d, v<radix_pairs>.2d, #27
    trn1 v<digit_groups>.4s, v<radix_pairs>.4s, v<radix_odd>.4s
    and v<b1>.16b, v<digit_groups>.16b, v<digit27>.16b
    ldr q<part>, [x1, #75] // @slothy:reads=[field_buffers]
    tbl v<radix_pairs>.16b, {v<part>.16b}, v28.16b
    ushl v<radix_pairs>.2d, v<radix_pairs>.2d, v30.2d
    ushr v<radix_odd>.2d, v<radix_pairs>.2d, #27
    trn1 v<digit_groups>.4s, v<radix_pairs>.4s, v<radix_odd>.4s
    and v<b2>.16b, v<digit_groups>.16b, v<digit27_last>.16b
    // Use low lanes for the nonnegative imaginary stream and high lanes for the real difference.
    add v<sum>.4s, v<a0>.4s, v<b0>.4s
    sub v<difference>.4s, v<a0>.4s, v<b0>.4s
    zip1 v<left0>.4s, v<a0>.4s, v<sum>.4s
    zip2 v<left1>.4s, v<a0>.4s, v<sum>.4s
    zip1 v<right0>.4s, v<b0>.4s, v<difference>.4s
    zip2 v<right1>.4s, v<b0>.4s, v<difference>.4s
    add v<sum>.4s, v<a1>.4s, v<b1>.4s
    sub v<difference>.4s, v<a1>.4s, v<b1>.4s
    zip1 v<left2>.4s, v<a1>.4s, v<sum>.4s
    zip2 v<left3>.4s, v<a1>.4s, v<sum>.4s
    zip1 v<right2>.4s, v<b1>.4s, v<difference>.4s
    zip2 v<right3>.4s, v<b1>.4s, v<difference>.4s
    add v<sum>.4s, v<a2>.4s, v<b2>.4s
    sub v<difference>.4s, v<a2>.4s, v<b2>.4s
    zip1 v<left4>.4s, v<a2>.4s, v<sum>.4s
    zip2 v<left5>.4s, v<a2>.4s, v<sum>.4s
    zip1 v<right4>.4s, v<b2>.4s, v<difference>.4s
    zip2 v<right5>.4s, v<b2>.4s, v<difference>.4s
    addp v<left_summary0>.2d, v<left0>.2d, v<left1>.2d
    addp v<left_summary1>.2d, v<left2>.2d, v<left3>.2d
    addp v<left_summary2>.2d, v<left4>.2d, v<left5>.2d
    addp v<right_summary0>.2d, v<right0>.2d, v<right1>.2d
    addp v<right_summary1>.2d, v<right2>.2d, v<right3>.2d
    addp v<right_summary2>.2d, v<right4>.2d, v<right5>.2d
    movi v<twist_multiplier>.4s, #3
    smull v<stream_even>.2d, v<left5>.2s, v<right0>.2s
    smull2 v<seam_carry>.2d, v<left5>.4s, v<right0>.4s
    ext v<once_rotated>.16b, v<right_summary0>.16b, v<right_summary0>.16b, #8
    smull2 v<stream_odd>.2d, v<left_summary2>.4s, v<once_rotated>.4s
    smlal v<stream_even>.2d, v<left4>.2s, v<right1>.2s
    smlal2 v<seam_carry>.2d, v<left4>.4s, v<right1>.4s
    smlal v<stream_odd>.2d, v<left_summary2>.2s, v<once_rotated>.2s
    smlal v<stream_even>.2d, v<left3>.2s, v<right2>.2s
    smlal2 v<seam_carry>.2d, v<left3>.4s, v<right2>.4s
    ext v<once_rotated>.16b, v<right_summary1>.16b, v<right_summary1>.16b, #8
    smlal2 v<stream_odd>.2d, v<left_summary1>.4s, v<once_rotated>.4s
    smlal v<stream_even>.2d, v<left2>.2s, v<right3>.2s
    smlal2 v<seam_carry>.2d, v<left2>.4s, v<right3>.4s
    smlal v<stream_odd>.2d, v<left_summary1>.2s, v<once_rotated>.2s
    smlal v<stream_even>.2d, v<left1>.2s, v<right4>.2s
    smlal2 v<seam_carry>.2d, v<left1>.4s, v<right4>.4s
    ext v<once_rotated>.16b, v<right_summary2>.16b, v<right_summary2>.16b, #8
    smlal2 v<stream_odd>.2d, v<left_summary0>.4s, v<once_rotated>.4s
    smlal v<stream_even>.2d, v<left0>.2s, v<right5>.2s
    smlal2 v<seam_carry>.2d, v<left0>.4s, v<right5>.4s
    smlal v<stream_odd>.2d, v<left_summary0>.2s, v<once_rotated>.2s
    sub v<stream_odd>.2d, v<stream_odd>.2d, v<stream_even>.2d
    sub v<stream_odd>.2d, v<stream_odd>.2d, v<seam_carry>.2d
    shl v<small_scale>.2d, v<stream_even>.2d, #1
    add v<carry_end_even>.2d, v<stream_even>.2d, v<small_scale>.2d
    shl v<small_scale>.2d, v<stream_odd>.2d, #1
    add v<carry_end_odd>.2d, v<stream_odd>.2d, v<small_scale>.2d
    mul v<right0>.4s, v<right0>.4s, v<twist_multiplier>.4s
    addp v<right_summary0>.2d, v<right0>.2d, v<right1>.2d
    smull v<stream_even>.2d, v<left0>.2s, v<right0>.2s
    smull2 v<stream_upper0>.2d, v<left0>.4s, v<right0>.4s
    smull v<stream_odd>.2d, v<left_summary0>.2s, v<right_summary0>.2s
    smlal v<stream_even>.2d, v<left5>.2s, v<right1>.2s
    smlal2 v<stream_upper0>.2d, v<left5>.4s, v<right1>.4s
    smlal2 v<stream_odd>.2d, v<left_summary2>.4s, v<right_summary0>.4s
    smlal v<stream_even>.2d, v<left4>.2s, v<right2>.2s
    smlal2 v<stream_upper0>.2d, v<left4>.4s, v<right2>.4s
    smlal v<stream_odd>.2d, v<left_summary2>.2s, v<right_summary1>.2s
    smlal v<stream_even>.2d, v<left3>.2s, v<right3>.2s
    smlal2 v<stream_upper0>.2d, v<left3>.4s, v<right3>.4s
    smlal2 v<stream_odd>.2d, v<left_summary1>.4s, v<right_summary1>.4s
    smlal v<stream_even>.2d, v<left2>.2s, v<right4>.2s
    smlal2 v<stream_upper0>.2d, v<left2>.4s, v<right4>.4s
    smlal v<stream_odd>.2d, v<left_summary1>.2s, v<right_summary2>.2s
    smlal v<stream_even>.2d, v<left1>.2s, v<right5>.2s
    smlal2 v<stream_upper0>.2d, v<left1>.4s, v<right5>.4s
    smlal2 v<stream_odd>.2d, v<left_summary0>.4s, v<right_summary2>.4s
    sub v<stream_odd>.2d, v<stream_odd>.2d, v<stream_even>.2d
    sub v<stream_odd>.2d, v<stream_odd>.2d, v<stream_upper0>.2d
    add v<stream_even>.2d, v<stream_even>.2d, v<seam_carry>.2d
    // Round the short quotient to the nearest integer before its signed injection.
    mov x<real_round>, #0x800000000000000
    dup v<half_divisor>.2d, x<real_round>
    mov x<imag_round>, #0x400000000000000
    ins v<half_divisor>.d[0], x<imag_round>
    add v<stream_even>.2d, v<stream_even>.2d, v<half_divisor>.2d
    ssra v<stream_odd>.2d, v<stream_even>.2d, #27
    ssra v<stream_upper0>.2d, v<stream_odd>.2d, #27
    orr v<folded0>.16b, v<stream_even>.16b, v<stream_even>.16b
    sli v<folded0>.2d, v<stream_odd>.2d, #27
    mul v<right1>.4s, v<right1>.4s, v<twist_multiplier>.4s
    addp v<right_summary0>.2d, v<right0>.2d, v<right1>.2d
    smull v<stream_even>.2d, v<left1>.2s, v<right0>.2s
    smull2 v<stream_upper1>.2d, v<left1>.4s, v<right0>.4s
    ext v<once_rotated>.16b, v<right_summary0>.16b, v<right_summary0>.16b, #8
    smull2 v<stream_odd>.2d, v<left_summary0>.4s, v<once_rotated>.4s
    smlal v<stream_even>.2d, v<left0>.2s, v<right1>.2s
    smlal2 v<stream_upper1>.2d, v<left0>.4s, v<right1>.4s
    smlal v<stream_odd>.2d, v<left_summary0>.2s, v<once_rotated>.2s
    smlal v<stream_even>.2d, v<left5>.2s, v<right2>.2s
    smlal2 v<stream_upper1>.2d, v<left5>.4s, v<right2>.4s
    ext v<once_rotated>.16b, v<right_summary1>.16b, v<right_summary1>.16b, #8
    smlal2 v<stream_odd>.2d, v<left_summary2>.4s, v<once_rotated>.4s
    smlal v<stream_even>.2d, v<left4>.2s, v<right3>.2s
    smlal2 v<stream_upper1>.2d, v<left4>.4s, v<right3>.4s
    smlal v<stream_odd>.2d, v<left_summary2>.2s, v<once_rotated>.2s
    smlal v<stream_even>.2d, v<left3>.2s, v<right4>.2s
    smlal2 v<stream_upper1>.2d, v<left3>.4s, v<right4>.4s
    ext v<once_rotated>.16b, v<right_summary2>.16b, v<right_summary2>.16b, #8
    smlal2 v<stream_odd>.2d, v<left_summary1>.4s, v<once_rotated>.4s
    smlal v<stream_even>.2d, v<left2>.2s, v<right5>.2s
    smlal2 v<stream_upper1>.2d, v<left2>.4s, v<right5>.4s
    smlal v<stream_odd>.2d, v<left_summary1>.2s, v<once_rotated>.2s
    sub v<stream_odd>.2d, v<stream_odd>.2d, v<stream_even>.2d
    sub v<stream_odd>.2d, v<stream_odd>.2d, v<stream_upper1>.2d
    add v<stream_even>.2d, v<stream_even>.2d, v<stream_upper0>.2d
    ssra v<stream_odd>.2d, v<stream_even>.2d, #27
    ssra v<stream_upper1>.2d, v<stream_odd>.2d, #27
    sli v<folded0>.2d, v<stream_even>.2d, #54
    umov x<stream_word_0_0>, v<folded0>.d[1]
    eor x<balanced_0>, x<stream_word_0_0>, #0x800000000000000
    sbfx x<balanced_0>, x<balanced_0>, #0, #60
    add x<triple_0>, x<balanced_0>, x<balanced_0>, lsl #1
    lsl x<injected_lo_0>, x<triple_0>, #8
    asr x<injected_hi_0>, x<triple_0>, #56
    umov x<stream_word_1_0>, v<folded0>.d[0]
    eor x<balanced_1>, x<stream_word_1_0>, #0x400000000000000
    sbfx x<balanced_1>, x<balanced_1>, #0, #59
    add x<triple_1>, x<balanced_1>, x<balanced_1>, lsl #1
    lsl x<injected_lo_1>, x<triple_1>, #9
    asr x<injected_hi_1>, x<triple_1>, #55
    ushr v<folded1>.2d, v<stream_even>.2d, #10
    sli v<folded1>.2d, v<stream_odd>.2d, #17
    mul v<right2>.4s, v<right2>.4s, v<twist_multiplier>.4s
    addp v<right_summary1>.2d, v<right2>.2d, v<right3>.2d
    smull v<stream_even>.2d, v<left2>.2s, v<right0>.2s
    smull2 v<stream_upper0>.2d, v<left2>.4s, v<right0>.4s
    smull v<stream_odd>.2d, v<left_summary1>.2s, v<right_summary0>.2s
    smlal v<stream_even>.2d, v<left1>.2s, v<right1>.2s
    smlal2 v<stream_upper0>.2d, v<left1>.4s, v<right1>.4s
    smlal2 v<stream_odd>.2d, v<left_summary0>.4s, v<right_summary0>.4s
    smlal v<stream_even>.2d, v<left0>.2s, v<right2>.2s
    smlal2 v<stream_upper0>.2d, v<left0>.4s, v<right2>.4s
    smlal v<stream_odd>.2d, v<left_summary0>.2s, v<right_summary1>.2s
    smlal v<stream_even>.2d, v<left5>.2s, v<right3>.2s
    smlal2 v<stream_upper0>.2d, v<left5>.4s, v<right3>.4s
    smlal2 v<stream_odd>.2d, v<left_summary2>.4s, v<right_summary1>.4s
    smlal v<stream_even>.2d, v<left4>.2s, v<right4>.2s
    smlal2 v<stream_upper0>.2d, v<left4>.4s, v<right4>.4s
    smlal v<stream_odd>.2d, v<left_summary2>.2s, v<right_summary2>.2s
    smlal v<stream_even>.2d, v<left3>.2s, v<right5>.2s
    smlal2 v<stream_upper0>.2d, v<left3>.4s, v<right5>.4s
    smlal2 v<stream_odd>.2d, v<left_summary1>.4s, v<right_summary2>.4s
    sub v<stream_odd>.2d, v<stream_odd>.2d, v<stream_even>.2d
    sub v<stream_odd>.2d, v<stream_odd>.2d, v<stream_upper0>.2d
    add v<stream_even>.2d, v<stream_even>.2d, v<stream_upper1>.2d
    ssra v<stream_odd>.2d, v<stream_even>.2d, #27
    ssra v<stream_upper0>.2d, v<stream_odd>.2d, #27
    sli v<folded1>.2d, v<stream_even>.2d, #44
    umov x<stream_word_0_1>, v<folded1>.d[1]
    extr x<native_quotient_00>, x<stream_word_0_1>, x<stream_word_0_0>, #60
    umov x<stream_word_1_1>, v<folded1>.d[0]
    extr x<native_quotient_10>, x<stream_word_1_1>, x<stream_word_1_0>, #59
    ushr v<folded2>.2d, v<stream_even>.2d, #20
    sli v<folded2>.2d, v<stream_odd>.2d, #7
    mul v<right3>.4s, v<right3>.4s, v<twist_multiplier>.4s
    addp v<right_summary1>.2d, v<right2>.2d, v<right3>.2d
    smull v<stream_even>.2d, v<left3>.2s, v<right0>.2s
    smull2 v<stream_upper1>.2d, v<left3>.4s, v<right0>.4s
    ext v<once_rotated>.16b, v<right_summary0>.16b, v<right_summary0>.16b, #8
    smull2 v<stream_odd>.2d, v<left_summary1>.4s, v<once_rotated>.4s
    smlal v<stream_even>.2d, v<left2>.2s, v<right1>.2s
    smlal2 v<stream_upper1>.2d, v<left2>.4s, v<right1>.4s
    smlal v<stream_odd>.2d, v<left_summary1>.2s, v<once_rotated>.2s
    smlal v<stream_even>.2d, v<left1>.2s, v<right2>.2s
    smlal2 v<stream_upper1>.2d, v<left1>.4s, v<right2>.4s
    ext v<once_rotated>.16b, v<right_summary1>.16b, v<right_summary1>.16b, #8
    smlal2 v<stream_odd>.2d, v<left_summary0>.4s, v<once_rotated>.4s
    smlal v<stream_even>.2d, v<left0>.2s, v<right3>.2s
    smlal2 v<stream_upper1>.2d, v<left0>.4s, v<right3>.4s
    smlal v<stream_odd>.2d, v<left_summary0>.2s, v<once_rotated>.2s
    smlal v<stream_even>.2d, v<left5>.2s, v<right4>.2s
    smlal2 v<stream_upper1>.2d, v<left5>.4s, v<right4>.4s
    ext v<once_rotated>.16b, v<right_summary2>.16b, v<right_summary2>.16b, #8
    smlal2 v<stream_odd>.2d, v<left_summary2>.4s, v<once_rotated>.4s
    smlal v<stream_even>.2d, v<left4>.2s, v<right5>.2s
    smlal2 v<stream_upper1>.2d, v<left4>.4s, v<right5>.4s
    smlal v<stream_odd>.2d, v<left_summary2>.2s, v<once_rotated>.2s
    sub v<stream_odd>.2d, v<stream_odd>.2d, v<stream_even>.2d
    sub v<stream_odd>.2d, v<stream_odd>.2d, v<stream_upper1>.2d
    add v<stream_even>.2d, v<stream_even>.2d, v<stream_upper0>.2d
    ssra v<stream_odd>.2d, v<stream_even>.2d, #27
    ssra v<stream_upper1>.2d, v<stream_odd>.2d, #27
    sli v<folded2>.2d, v<stream_even>.2d, #34
    sli v<folded2>.2d, v<stream_odd>.2d, #61
    umov x<stream_word_0_0>, v<folded2>.d[1]
    extr x<native_quotient_01>, x<stream_word_0_0>, x<stream_word_0_1>, #60
    umov x<stream_word_1_0>, v<folded2>.d[0]
    extr x<native_quotient_11>, x<stream_word_1_0>, x<stream_word_1_1>, #59
    ushr v<folded3>.2d, v<stream_odd>.2d, #3
    mul v<right4>.4s, v<right4>.4s, v<twist_multiplier>.4s
    addp v<right_summary2>.2d, v<right4>.2d, v<right5>.2d
    smull v<stream_even>.2d, v<left4>.2s, v<right0>.2s
    smull2 v<stream_upper0>.2d, v<left4>.4s, v<right0>.4s
    smull v<stream_odd>.2d, v<left_summary2>.2s, v<right_summary0>.2s
    smlal v<stream_even>.2d, v<left3>.2s, v<right1>.2s
    smlal2 v<stream_upper0>.2d, v<left3>.4s, v<right1>.4s
    smlal2 v<stream_odd>.2d, v<left_summary1>.4s, v<right_summary0>.4s
    smlal v<stream_even>.2d, v<left2>.2s, v<right2>.2s
    smlal2 v<stream_upper0>.2d, v<left2>.4s, v<right2>.4s
    smlal v<stream_odd>.2d, v<left_summary1>.2s, v<right_summary1>.2s
    smlal v<stream_even>.2d, v<left1>.2s, v<right3>.2s
    smlal2 v<stream_upper0>.2d, v<left1>.4s, v<right3>.4s
    smlal2 v<stream_odd>.2d, v<left_summary0>.4s, v<right_summary1>.4s
    smlal v<stream_even>.2d, v<left0>.2s, v<right4>.2s
    smlal2 v<stream_upper0>.2d, v<left0>.4s, v<right4>.4s
    smlal v<stream_odd>.2d, v<left_summary0>.2s, v<right_summary2>.2s
    smlal v<stream_even>.2d, v<left5>.2s, v<right5>.2s
    smlal2 v<stream_upper0>.2d, v<left5>.4s, v<right5>.4s
    smlal2 v<stream_odd>.2d, v<left_summary2>.4s, v<right_summary2>.4s
    sub v<stream_odd>.2d, v<stream_odd>.2d, v<stream_even>.2d
    sub v<stream_odd>.2d, v<stream_odd>.2d, v<stream_upper0>.2d
    add v<stream_even>.2d, v<stream_even>.2d, v<stream_upper1>.2d
    ssra v<stream_odd>.2d, v<stream_even>.2d, #27
    ssra v<stream_upper0>.2d, v<stream_odd>.2d, #27
    sli v<folded3>.2d, v<stream_even>.2d, #24
    sli v<folded3>.2d, v<stream_odd>.2d, #51
    umov x<stream_word_0_1>, v<folded3>.d[1]
    extr x<native_quotient_02>, x<stream_word_0_1>, x<stream_word_0_0>, #60
    umov x<stream_word_1_1>, v<folded3>.d[0]
    extr x<native_quotient_12>, x<stream_word_1_1>, x<stream_word_1_0>, #59
    ushr v<folded4>.2d, v<stream_odd>.2d, #13
    add v<carry_end_even>.2d, v<carry_end_even>.2d, v<stream_upper0>.2d
    ssra v<carry_end_odd>.2d, v<carry_end_even>.2d, #27
    sli v<folded4>.2d, v<carry_end_even>.2d, #14
    sli v<folded4>.2d, v<carry_end_odd>.2d, #41
    umov x<stream_word_0_0>, v<folded4>.d[1]
    extr x<native_quotient_03>, x<stream_word_0_0>, x<stream_word_0_1>, #60
    umov x<stream_word_1_0>, v<folded4>.d[0]
    extr x<native_quotient_13>, x<stream_word_1_0>, x<stream_word_1_1>, #59
    sshr v<folded5>.2d, v<carry_end_odd>.2d, #23
    umov x<stream_word_0_1>, v<folded5>.d[1]
    extr x<native_quotient_04>, x<stream_word_0_1>, x<stream_word_0_0>, #60
    umov x<stream_word_1_1>, v<folded5>.d[0]
    extr x<native_quotient_14>, x<stream_word_1_1>, x<stream_word_1_0>, #59
    // |U| < p. Restore p on the negative path with one masked subtract chain.
    mov x<minus_top>, #-48
    asr x<native_quotient_05>, x<stream_word_0_1>, #60
    adds x<native_quotient_04>, x<native_quotient_04>, x<injected_lo_0>
    adc x<native_quotient_05>, x<native_quotient_05>, x<injected_hi_0>
    and x<negative_top>, x<minus_top>, x<native_quotient_05>, asr #63
    lsr x<is_negative>, x<native_quotient_05>, #63
    subs x<native_quotient_00>, x<native_quotient_00>, x<is_negative>
    sbcs x<native_quotient_01>, x<native_quotient_01>, xzr
    sbcs x<native_quotient_02>, x<native_quotient_02>, xzr
    sbcs x<native_quotient_03>, x<native_quotient_03>, xzr
    sbcs x<native_quotient_04>, x<native_quotient_04>, xzr
    sbc x<native_quotient_05>, x<native_quotient_05>, x<negative_top>
    stp x<native_quotient_00>, x<native_quotient_01>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<native_quotient_02>, x<native_quotient_03>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<native_quotient_04>, x<native_quotient_05>, [x0, #32] // @slothy:writes=[field_buffers]
    asr x<native_quotient_15>, x<stream_word_1_1>, #59
    adds x<native_quotient_14>, x<native_quotient_14>, x<injected_lo_1>
    adc x<native_quotient_15>, x<native_quotient_15>, x<injected_hi_1>
    and x<negative_top>, x<minus_top>, x<native_quotient_15>, asr #63
    lsr x<is_negative>, x<native_quotient_15>, #63
    subs x<native_quotient_10>, x<native_quotient_10>, x<is_negative>
    sbcs x<native_quotient_11>, x<native_quotient_11>, xzr
    sbcs x<native_quotient_12>, x<native_quotient_12>, xzr
    sbcs x<native_quotient_13>, x<native_quotient_13>, xzr
    sbcs x<native_quotient_14>, x<native_quotient_14>, xzr
    sbc x<native_quotient_15>, x<native_quotient_15>, x<negative_top>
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
