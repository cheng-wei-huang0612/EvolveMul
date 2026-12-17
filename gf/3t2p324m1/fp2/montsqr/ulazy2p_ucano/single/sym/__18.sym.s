// @id: gf_fp2_3t2p324m1_xp2a1_montsqr_ulazy2p_ucano__18
// @tags: fp2, montgomery, square, twisted-stream, radix27, ulazy2p-ucano, fmov-pack, aligned-center
// @parent: gf_fp2_3t2p324m1_xp2a1_montsqr_ulazy2p_ucano__16
// @note: Double one factor before the paired convolution. Pack the centered quotient directly at bit 60 to eliminate both EXTR chains. Reuse all four unpacking controls in the paired product.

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
    shl v<twice_a>.4s, v<b0>.4s, #1
    zip1 v<left0>.4s, v<twice_a>.4s, v<difference>.4s
    zip2 v<left1>.4s, v<twice_a>.4s, v<difference>.4s
    zip1 v<right0>.4s, v<a0>.4s, v<sum>.4s
    zip2 v<right1>.4s, v<a0>.4s, v<sum>.4s
    add v<sum>.4s, v<a1>.4s, v<b1>.4s
    sub v<difference>.4s, v<a1>.4s, v<b1>.4s
    shl v<twice_a>.4s, v<b1>.4s, #1
    zip1 v<left2>.4s, v<twice_a>.4s, v<difference>.4s
    zip2 v<left3>.4s, v<twice_a>.4s, v<difference>.4s
    zip1 v<right2>.4s, v<a1>.4s, v<sum>.4s
    zip2 v<right3>.4s, v<a1>.4s, v<sum>.4s
    add v<sum>.4s, v<a2>.4s, v<b2>.4s
    sub v<difference>.4s, v<a2>.4s, v<b2>.4s
    shl v<twice_a>.4s, v<b2>.4s, #1
    zip1 v<left4>.4s, v<twice_a>.4s, v<difference>.4s
    zip2 v<left5>.4s, v<twice_a>.4s, v<difference>.4s
    zip1 v<right4>.4s, v<a2>.4s, v<sum>.4s
    zip2 v<right5>.4s, v<a2>.4s, v<sum>.4s
    // The table controls expire after input extraction. Reuse v28 through v31 here.
    addp v28.2d, v<left0>.2d, v<left1>.2d
    addp v<left_summary1>.2d, v<left2>.2d, v<left3>.2d
    addp v<left_summary2>.2d, v<left4>.2d, v<left5>.2d
    addp v<right_summary0>.2d, v<right0>.2d, v<right1>.2d
    addp v<right_summary1>.2d, v<right2>.2d, v<right3>.2d
    addp v<right_summary2>.2d, v<right4>.2d, v<right5>.2d
    movi v29.4s, #3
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
    smlal2 v<stream_odd>.2d, v28.4s, v<once_rotated>.4s
    smlal v<stream_even>.2d, v<left0>.2s, v<right5>.2s
    smlal2 v<seam_carry>.2d, v<left0>.4s, v<right5>.4s
    smlal v<stream_odd>.2d, v28.2s, v<once_rotated>.2s
    sub v<stream_odd>.2d, v<stream_odd>.2d, v<stream_even>.2d
    sub v<stream_odd>.2d, v<stream_odd>.2d, v<seam_carry>.2d
    shl v<small_scale>.2d, v<stream_even>.2d, #1
    add v30.2d, v<stream_even>.2d, v<small_scale>.2d
    shl v<small_scale>.2d, v<stream_odd>.2d, #1
    add v31.2d, v<stream_odd>.2d, v<small_scale>.2d
    mul v<right0>.4s, v<right0>.4s, v29.4s
    addp v<right_summary0>.2d, v<right0>.2d, v<right1>.2d
    smull v<stream_even>.2d, v<left0>.2s, v<right0>.2s
    smull2 v<stream_upper0>.2d, v<left0>.4s, v<right0>.4s
    smull v<stream_odd>.2d, v28.2s, v<right_summary0>.2s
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
    smlal2 v<stream_odd>.2d, v28.4s, v<right_summary2>.4s
    sub v<stream_odd>.2d, v<stream_odd>.2d, v<stream_even>.2d
    sub v<stream_odd>.2d, v<stream_odd>.2d, v<stream_upper0>.2d
    add v<stream_even>.2d, v<stream_even>.2d, v<seam_carry>.2d
    // Round the short quotient to the nearest integer before its signed injection.
    mov x<real_round>, #0x800000000000000
    dup v<half_divisor>.2d, x<real_round>
    add v<stream_even>.2d, v<stream_even>.2d, v<half_divisor>.2d
    ssra v<stream_odd>.2d, v<stream_even>.2d, #27
    ssra v<stream_upper0>.2d, v<stream_odd>.2d, #27
    shl v<packed0>.2d, v<stream_even>.2d, #4
    sli v<packed0>.2d, v<stream_odd>.2d, #31
    mul v<right1>.4s, v<right1>.4s, v29.4s
    addp v<right_summary0>.2d, v<right0>.2d, v<right1>.2d
    smull v<stream_even>.2d, v<left1>.2s, v<right0>.2s
    smull2 v<stream_upper1>.2d, v<left1>.4s, v<right0>.4s
    ext v<once_rotated>.16b, v<right_summary0>.16b, v<right_summary0>.16b, #8
    smull2 v<stream_odd>.2d, v28.4s, v<once_rotated>.4s
    smlal v<stream_even>.2d, v<left0>.2s, v<right1>.2s
    smlal2 v<stream_upper1>.2d, v<left0>.4s, v<right1>.4s
    smlal v<stream_odd>.2d, v28.2s, v<once_rotated>.2s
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
    sli v<packed0>.2d, v<stream_even>.2d, #58
    ushr v<packed1>.2d, v<stream_even>.2d, #6
    sli v<packed1>.2d, v<stream_odd>.2d, #21
    mul v<right2>.4s, v<right2>.4s, v29.4s
    addp v<right_summary1>.2d, v<right2>.2d, v<right3>.2d
    smull v<stream_even>.2d, v<left2>.2s, v<right0>.2s
    smull2 v<stream_upper0>.2d, v<left2>.4s, v<right0>.4s
    smull v<stream_odd>.2d, v<left_summary1>.2s, v<right_summary0>.2s
    smlal v<stream_even>.2d, v<left1>.2s, v<right1>.2s
    smlal2 v<stream_upper0>.2d, v<left1>.4s, v<right1>.4s
    smlal2 v<stream_odd>.2d, v28.4s, v<right_summary0>.4s
    smlal v<stream_even>.2d, v<left0>.2s, v<right2>.2s
    smlal2 v<stream_upper0>.2d, v<left0>.4s, v<right2>.4s
    smlal v<stream_odd>.2d, v28.2s, v<right_summary1>.2s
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
    sli v<packed1>.2d, v<stream_even>.2d, #48
    ushr v<packed2>.2d, v<stream_even>.2d, #16
    sli v<packed2>.2d, v<stream_odd>.2d, #11
    mul v<right3>.4s, v<right3>.4s, v29.4s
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
    smlal2 v<stream_odd>.2d, v28.4s, v<once_rotated>.4s
    smlal v<stream_even>.2d, v<left0>.2s, v<right3>.2s
    smlal2 v<stream_upper1>.2d, v<left0>.4s, v<right3>.4s
    smlal v<stream_odd>.2d, v28.2s, v<once_rotated>.2s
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
    sli v<packed2>.2d, v<stream_even>.2d, #38
    ushr v<packed3>.2d, v<stream_even>.2d, #26
    sli v<packed3>.2d, v<stream_odd>.2d, #1
    mul v<right4>.4s, v<right4>.4s, v29.4s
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
    smlal2 v<stream_odd>.2d, v28.4s, v<right_summary1>.4s
    smlal v<stream_even>.2d, v<left0>.2s, v<right4>.2s
    smlal2 v<stream_upper0>.2d, v<left0>.4s, v<right4>.4s
    smlal v<stream_odd>.2d, v28.2s, v<right_summary2>.2s
    smlal v<stream_even>.2d, v<left5>.2s, v<right5>.2s
    smlal2 v<stream_upper0>.2d, v<left5>.4s, v<right5>.4s
    smlal2 v<stream_odd>.2d, v<left_summary2>.4s, v<right_summary2>.4s
    sub v<stream_odd>.2d, v<stream_odd>.2d, v<stream_even>.2d
    sub v<stream_odd>.2d, v<stream_odd>.2d, v<stream_upper0>.2d
    add v<stream_even>.2d, v<stream_even>.2d, v<stream_upper1>.2d
    ssra v<stream_odd>.2d, v<stream_even>.2d, #27
    ssra v<stream_upper0>.2d, v<stream_odd>.2d, #27
    sli v<packed3>.2d, v<stream_even>.2d, #28
    sli v<packed3>.2d, v<stream_odd>.2d, #55
    ushr v<packed4>.2d, v<stream_odd>.2d, #9
    add v30.2d, v30.2d, v<stream_upper0>.2d
    ssra v31.2d, v30.2d, #27
    sli v<packed4>.2d, v30.2d, #18
    sli v<packed4>.2d, v31.2d, #45
    sshr v<packed5>.2d, v31.2d, #19
    mov x<word_scale>, #48
    umov x<center_0>, v<packed0>.d[1]
    eor x<center_0>, x<center_0>, #0x8000000000000000
    mul x<injected_lo_0>, x<center_0>, x<word_scale>
    smulh x<injected_hi_0>, x<center_0>, x<word_scale>
    umov x<native_quotient_00>, v<packed1>.d[1]
    umov x<native_quotient_01>, v<packed2>.d[1]
    umov x<native_quotient_02>, v<packed3>.d[1]
    umov x<native_quotient_03>, v<packed4>.d[1]
    umov x<native_quotient_04>, v<packed5>.d[1]
    umov x<center_1>, v<packed0>.d[0]
    eor x<center_1>, x<center_1>, #0x8000000000000000
    mul x<injected_lo_1>, x<center_1>, x<word_scale>
    smulh x<injected_hi_1>, x<center_1>, x<word_scale>
    umov x<native_quotient_10>, v<packed1>.d[0]
    umov x<native_quotient_11>, v<packed2>.d[0]
    umov x<native_quotient_12>, v<packed3>.d[0]
    umov x<native_quotient_13>, v<packed4>.d[0]
    umov x<native_quotient_14>, v<packed5>.d[0]
    // |U| < p. Restore p on the negative path with one masked subtract chain.
    mov x<minus_top>, #-48
    asr x<native_quotient_05>, x<native_quotient_04>, #63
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
    asr x<native_quotient_15>, x<native_quotient_14>, #63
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
