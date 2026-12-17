// @id: gf_sat64_117t2p374m1_fp2_montsqr__8
// @tags: sat64, fp2, montsqr, ucano-ucano, fixed-scratch, neon, fmov-pack
// @parent: gf_sat64_117t2p374m1_fp2_montsqr__7
// @parent-recipe: neon-odd-paired-output-fold-fp2-square-digits28-madd-quotient-square-inputs-live-paired-output-transpose-paired-quotient-packed-paired-rotations2-vector-paired-finish-pair-windows-tail-pair-windows-compact-tail2-block3
// @transform: base921/second/last/64
// @transform: T1753/views/0.1.2.3.4.5
// @note: Share invariant register views across their consumers and remove 32 repeated definitions. Keep 7 fold groups across the split in vector registers. Keep the factored square products in separate lanes through the fold.
// @sat64-frame: 64
// @sat64-save-d8-d15: yes
// @region-live-gprs: x3, x4

// ABI: x0 = out, x1 = a. Each buffer holds 12 little-endian words.
// Coefficients are canonical modulo 117*2^374-1.
// R is 2^384. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe117t2p374m1_xp2a1_montsqr
.type fe117t2p374m1_xp2a1_montsqr, %function
fe117t2p374m1_xp2a1_montsqr:
    sub sp, sp, #64
    stp d8, d9, [sp, #0]
    stp d10, d11, [sp, #16]
    stp d12, d13, [sp, #32]
    stp d14, d15, [sp, #48]

// Convolve and fold both components of the square in separate SIMD lanes.
slothy_zone0_begin:
    mvni v<hold_view0>.4s, #240, lsl #24
    ldr d<digit_pair_low>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x1, #7] // @slothy:reads=[field_buffers]
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<square_real0>.16b, v<digits>.16b, v<hold_view0>.16b
    ldr d<digit_pair_low>, [x1, #14] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x1, #21] // @slothy:reads=[field_buffers]
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<square_real1>.16b, v<digits>.16b, v<hold_view0>.16b
    ldr d<digit_pair_low>, [x1, #28] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x1, #35] // @slothy:reads=[field_buffers]
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<square_real2>.16b, v<digits>.16b, v<hold_view0>.16b
    ldr x<packed_tail_low>, [x1, #40] // @slothy:reads=[field_buffers]
    ubfx x<packed_tail>, x<packed_tail_low>, #16, #28
    lsr x<packed_tail_second>, x<packed_tail_low>, #44
    bfi x<packed_tail>, x<packed_tail_second>, #32, #18
    movi v<square_real3>.16b, #0
    ins v<square_real3>.d[0], x<packed_tail>
    ldr d<digit_pair_low>, [x1, #48] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x1, #55] // @slothy:reads=[field_buffers]
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<square_imag0>.16b, v<digits>.16b, v<hold_view0>.16b
    ldr d<digit_pair_low>, [x1, #62] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x1, #69] // @slothy:reads=[field_buffers]
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<square_imag1>.16b, v<digits>.16b, v<hold_view0>.16b
    ldr d<digit_pair_low>, [x1, #76] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x1, #83] // @slothy:reads=[field_buffers]
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<square_imag2>.16b, v<digits>.16b, v<hold_view0>.16b
    ldr x<packed_tail_low>, [x1, #88] // @slothy:reads=[field_buffers]
    ubfx x<packed_tail>, x<packed_tail_low>, #16, #28
    lsr x<packed_tail_second>, x<packed_tail_low>, #44
    bfi x<packed_tail>, x<packed_tail_second>, #32, #18
    movi v<square_imag3>.16b, #0
    ins v<square_imag3>.d[0], x<packed_tail>
    sub v<square_difference0>.4s, v<square_real0>.4s, v<square_imag0>.4s
    shl v<square_double0>.4s, v<square_real0>.4s, #1
    add v<square_sum0>.4s, v<square_real0>.4s, v<square_imag0>.4s
    sub v<square_difference1>.4s, v<square_real1>.4s, v<square_imag1>.4s
    shl v<square_double1>.4s, v<square_real1>.4s, #1
    add v<square_sum1>.4s, v<square_real1>.4s, v<square_imag1>.4s
    sub v<square_difference2>.4s, v<square_real2>.4s, v<square_imag2>.4s
    shl v<square_double2>.4s, v<square_real2>.4s, #1
    add v<square_sum2>.4s, v<square_real2>.4s, v<square_imag2>.4s
    sub v<square_difference3>.4s, v<square_real3>.4s, v<square_imag3>.4s
    shl v<square_double3>.4s, v<square_real3>.4s, #1
    add v<square_sum3>.4s, v<square_real3>.4s, v<square_imag3>.4s
    movz x<paired_fold_factor>, #54272
    movk x<paired_fold_factor>, #1, lsl #16
    movz x<paired_fold_round>, #8, lsl #16
    dup v<paired_fold_factor>.4s, w<paired_fold_factor>
    dup v<paired_fold_round>.2d, x<paired_fold_round>
    zip1 v<paired_left0>.4s, v<square_sum0>.4s, v<square_imag0>.4s
    zip2 v<paired_left1>.4s, v<square_sum0>.4s, v<square_imag0>.4s
    zip1 v<paired_left2>.4s, v<square_sum1>.4s, v<square_imag1>.4s
    zip2 v<paired_left3>.4s, v<square_sum1>.4s, v<square_imag1>.4s
    zip1 v<paired_left4>.4s, v<square_sum2>.4s, v<square_imag2>.4s
    zip2 v<paired_left5>.4s, v<square_sum2>.4s, v<square_imag2>.4s
    zip1 v<paired_left6>.4s, v<square_sum3>.4s, v<square_imag3>.4s
    zip1 v<paired_right0>.4s, v<square_difference0>.4s, v<square_double0>.4s
    zip2 v<paired_right1>.4s, v<square_difference0>.4s, v<square_double0>.4s
    zip1 v<paired_right2>.4s, v<square_difference1>.4s, v<square_double1>.4s
    zip2 v<paired_right3>.4s, v<square_difference1>.4s, v<square_double1>.4s
    zip1 v<paired_right4>.4s, v<square_difference2>.4s, v<square_double2>.4s
    zip2 v<paired_right5>.4s, v<square_difference2>.4s, v<square_double2>.4s
    zip1 v<paired_right6>.4s, v<square_difference3>.4s, v<square_double3>.4s
    ext v<paired_rotated2>.16b, v<paired_right2>.16b, v<paired_right2>.16b, #8
    ext v<paired_rotated3>.16b, v<paired_right3>.16b, v<paired_right3>.16b, #8
    smull v<paired_column0>.2d, v<paired_left0>.2s, v<paired_right0>.2s
    ext v<hold_view1>.16b, v<paired_right0>.16b, v<paired_right0>.16b, #8
    smull2 v<paired_column1>.2d, v<paired_left0>.4s, v<hold_view1>.4s
    smlal v<paired_column1>.2d, v<paired_left0>.2s, v<hold_view1>.2s
    ssra v<paired_column1>.2d, v<paired_column0>.2d, #28
    uzp1 v<paired_digits>.4s, v<paired_column0>.4s, v<paired_column1>.4s
    and v<kept_digits_117>.16b, v<paired_digits>.16b, v<hold_view0>.16b
    smull v<paired_column0>.2d, v<paired_left1>.2s, v<paired_right0>.2s
    smlal2 v<paired_column0>.2d, v<paired_left0>.4s, v<paired_right0>.4s
    smlal v<paired_column0>.2d, v<paired_left0>.2s, v<paired_right1>.2s
    ssra v<paired_column0>.2d, v<paired_column1>.2d, #28
    smull2 v<paired_column1>.2d, v<paired_left1>.4s, v<hold_view1>.4s
    smlal v<paired_column1>.2d, v<paired_left1>.2s, v<hold_view1>.2s
    ext v<hold_view2>.16b, v<paired_right1>.16b, v<paired_right1>.16b, #8
    smlal2 v<paired_column1>.2d, v<paired_left0>.4s, v<hold_view2>.4s
    smlal v<paired_column1>.2d, v<paired_left0>.2s, v<hold_view2>.2s
    ssra v<paired_column1>.2d, v<paired_column0>.2d, #28
    uzp1 v<paired_digits>.4s, v<paired_column0>.4s, v<paired_column1>.4s
    and v<kept_digits_131>.16b, v<paired_digits>.16b, v<hold_view0>.16b
    smull v<paired_column0>.2d, v<paired_left2>.2s, v<paired_right0>.2s
    smlal2 v<paired_column0>.2d, v<paired_left1>.4s, v<paired_right0>.4s
    smlal v<paired_column0>.2d, v<paired_left1>.2s, v<paired_right1>.2s
    smlal2 v<paired_column0>.2d, v<paired_left0>.4s, v<paired_right1>.4s
    smlal v<paired_column0>.2d, v<paired_left0>.2s, v<paired_right2>.2s
    ssra v<paired_column0>.2d, v<paired_column1>.2d, #28
    smull2 v<paired_column1>.2d, v<paired_left2>.4s, v<hold_view1>.4s
    smlal v<paired_column1>.2d, v<paired_left2>.2s, v<hold_view1>.2s
    smlal2 v<paired_column1>.2d, v<paired_left1>.4s, v<hold_view2>.4s
    smlal v<paired_column1>.2d, v<paired_left1>.2s, v<hold_view2>.2s
    smlal2 v<paired_column1>.2d, v<paired_left0>.4s, v<paired_rotated2>.4s
    smlal v<paired_column1>.2d, v<paired_left0>.2s, v<paired_rotated2>.2s
    ssra v<paired_column1>.2d, v<paired_column0>.2d, #28
    uzp1 v<paired_digits>.4s, v<paired_column0>.4s, v<paired_column1>.4s
    and v<kept_digits_149>.16b, v<paired_digits>.16b, v<hold_view0>.16b
    smull v<paired_column0>.2d, v<paired_left3>.2s, v<paired_right0>.2s
    smlal2 v<paired_column0>.2d, v<paired_left2>.4s, v<paired_right0>.4s
    smlal v<paired_column0>.2d, v<paired_left2>.2s, v<paired_right1>.2s
    smlal2 v<paired_column0>.2d, v<paired_left1>.4s, v<paired_right1>.4s
    smlal v<paired_column0>.2d, v<paired_left1>.2s, v<paired_right2>.2s
    smlal2 v<paired_column0>.2d, v<paired_left0>.4s, v<paired_right2>.4s
    smlal v<paired_column0>.2d, v<paired_left0>.2s, v<paired_right3>.2s
    ssra v<paired_column0>.2d, v<paired_column1>.2d, #28
    smull2 v<paired_column1>.2d, v<paired_left3>.4s, v<hold_view1>.4s
    smlal v<paired_column1>.2d, v<paired_left3>.2s, v<hold_view1>.2s
    smlal2 v<paired_column1>.2d, v<paired_left2>.4s, v<hold_view2>.4s
    smlal v<paired_column1>.2d, v<paired_left2>.2s, v<hold_view2>.2s
    smlal2 v<paired_column1>.2d, v<paired_left1>.4s, v<paired_rotated2>.4s
    smlal v<paired_column1>.2d, v<paired_left1>.2s, v<paired_rotated2>.2s
    smlal2 v<paired_column1>.2d, v<paired_left0>.4s, v<paired_rotated3>.4s
    smlal v<paired_column1>.2d, v<paired_left0>.2s, v<paired_rotated3>.2s
    ssra v<paired_column1>.2d, v<paired_column0>.2d, #28
    uzp1 v<paired_digits>.4s, v<paired_column0>.4s, v<paired_column1>.4s
    and v<kept_digits_171>.16b, v<paired_digits>.16b, v<hold_view0>.16b
    smull v<paired_column0>.2d, v<paired_left4>.2s, v<paired_right0>.2s
    smlal2 v<paired_column0>.2d, v<paired_left3>.4s, v<paired_right0>.4s
    smlal v<paired_column0>.2d, v<paired_left3>.2s, v<paired_right1>.2s
    smlal2 v<paired_column0>.2d, v<paired_left2>.4s, v<paired_right1>.4s
    smlal v<paired_column0>.2d, v<paired_left2>.2s, v<paired_right2>.2s
    smlal2 v<paired_column0>.2d, v<paired_left1>.4s, v<paired_right2>.4s
    smlal v<paired_column0>.2d, v<paired_left1>.2s, v<paired_right3>.2s
    smlal2 v<paired_column0>.2d, v<paired_left0>.4s, v<paired_right3>.4s
    smlal v<paired_column0>.2d, v<paired_left0>.2s, v<paired_right4>.2s
    ssra v<paired_column0>.2d, v<paired_column1>.2d, #28
    smull2 v<paired_column1>.2d, v<paired_left4>.4s, v<hold_view1>.4s
    smlal v<paired_column1>.2d, v<paired_left4>.2s, v<hold_view1>.2s
    smlal2 v<paired_column1>.2d, v<paired_left3>.4s, v<hold_view2>.4s
    smlal v<paired_column1>.2d, v<paired_left3>.2s, v<hold_view2>.2s
    smlal2 v<paired_column1>.2d, v<paired_left2>.4s, v<paired_rotated2>.4s
    smlal v<paired_column1>.2d, v<paired_left2>.2s, v<paired_rotated2>.2s
    smlal2 v<paired_column1>.2d, v<paired_left1>.4s, v<paired_rotated3>.4s
    smlal v<paired_column1>.2d, v<paired_left1>.2s, v<paired_rotated3>.2s
    ext v<hold_view3>.16b, v<paired_right4>.16b, v<paired_right4>.16b, #8
    smlal2 v<paired_column1>.2d, v<paired_left0>.4s, v<hold_view3>.4s
    smlal v<paired_column1>.2d, v<paired_left0>.2s, v<hold_view3>.2s
    ssra v<paired_column1>.2d, v<paired_column0>.2d, #28
    uzp1 v<paired_digits>.4s, v<paired_column0>.4s, v<paired_column1>.4s
    and v<kept_digits_198>.16b, v<paired_digits>.16b, v<hold_view0>.16b
    smull v<paired_column0>.2d, v<paired_left5>.2s, v<paired_right0>.2s
    smlal2 v<paired_column0>.2d, v<paired_left4>.4s, v<paired_right0>.4s
    smlal v<paired_column0>.2d, v<paired_left4>.2s, v<paired_right1>.2s
    smlal2 v<paired_column0>.2d, v<paired_left3>.4s, v<paired_right1>.4s
    smlal v<paired_column0>.2d, v<paired_left3>.2s, v<paired_right2>.2s
    smlal2 v<paired_column0>.2d, v<paired_left2>.4s, v<paired_right2>.4s
    smlal v<paired_column0>.2d, v<paired_left2>.2s, v<paired_right3>.2s
    smlal2 v<paired_column0>.2d, v<paired_left1>.4s, v<paired_right3>.4s
    smlal v<paired_column0>.2d, v<paired_left1>.2s, v<paired_right4>.2s
    smlal2 v<paired_column0>.2d, v<paired_left0>.4s, v<paired_right4>.4s
    smlal v<paired_column0>.2d, v<paired_left0>.2s, v<paired_right5>.2s
    ssra v<paired_column0>.2d, v<paired_column1>.2d, #28
    smull2 v<paired_column1>.2d, v<paired_left5>.4s, v<hold_view1>.4s
    smlal v<paired_column1>.2d, v<paired_left5>.2s, v<hold_view1>.2s
    smlal2 v<paired_column1>.2d, v<paired_left4>.4s, v<hold_view2>.4s
    smlal v<paired_column1>.2d, v<paired_left4>.2s, v<hold_view2>.2s
    smlal2 v<paired_column1>.2d, v<paired_left3>.4s, v<paired_rotated2>.4s
    smlal v<paired_column1>.2d, v<paired_left3>.2s, v<paired_rotated2>.2s
    smlal2 v<paired_column1>.2d, v<paired_left2>.4s, v<paired_rotated3>.4s
    smlal v<paired_column1>.2d, v<paired_left2>.2s, v<paired_rotated3>.2s
    smlal2 v<paired_column1>.2d, v<paired_left1>.4s, v<hold_view3>.4s
    smlal v<paired_column1>.2d, v<paired_left1>.2s, v<hold_view3>.2s
    ext v<hold_view4>.16b, v<paired_right5>.16b, v<paired_right5>.16b, #8
    smlal2 v<paired_column1>.2d, v<paired_left0>.4s, v<hold_view4>.4s
    smlal v<paired_column1>.2d, v<paired_left0>.2s, v<hold_view4>.2s
    ssra v<paired_column1>.2d, v<paired_column0>.2d, #28
    uzp1 v<paired_digits>.4s, v<paired_column0>.4s, v<paired_column1>.4s
    and v<kept_digits_230>.16b, v<paired_digits>.16b, v<hold_view0>.16b
    smull v<paired_column0>.2d, v<paired_left6>.2s, v<paired_right0>.2s
    smlal2 v<paired_column0>.2d, v<paired_left5>.4s, v<paired_right0>.4s
    smlal v<paired_column0>.2d, v<paired_left5>.2s, v<paired_right1>.2s
    smlal2 v<paired_column0>.2d, v<paired_left4>.4s, v<paired_right1>.4s
    smlal v<paired_column0>.2d, v<paired_left4>.2s, v<paired_right2>.2s
    smlal2 v<paired_column0>.2d, v<paired_left3>.4s, v<paired_right2>.4s
    smlal v<paired_column0>.2d, v<paired_left3>.2s, v<paired_right3>.2s
    smlal2 v<paired_column0>.2d, v<paired_left2>.4s, v<paired_right3>.4s
    smlal v<paired_column0>.2d, v<paired_left2>.2s, v<paired_right4>.2s
    smlal2 v<paired_column0>.2d, v<paired_left1>.4s, v<paired_right4>.4s
    smlal v<paired_column0>.2d, v<paired_left1>.2s, v<paired_right5>.2s
    smlal2 v<paired_column0>.2d, v<paired_left0>.4s, v<paired_right5>.4s
    smlal v<paired_column0>.2d, v<paired_left0>.2s, v<paired_right6>.2s
    ssra v<paired_column0>.2d, v<paired_column1>.2d, #28
    uzp1 v<paired_digits>.4s, v<paired_column0>.4s, v<paired_column0>.4s
    and v<kept_digits_247>.16b, v<paired_digits>.16b, v<hold_view0>.16b
    smull2 v<paired_column1>.2d, v<paired_left6>.4s, v<hold_view1>.4s
    smlal v<paired_column1>.2d, v<paired_left6>.2s, v<hold_view1>.2s
    smlal2 v<paired_column1>.2d, v<paired_left5>.4s, v<hold_view2>.4s
    smlal v<paired_column1>.2d, v<paired_left5>.2s, v<hold_view2>.2s
    smlal2 v<paired_column1>.2d, v<paired_left4>.4s, v<paired_rotated2>.4s
    smlal v<paired_column1>.2d, v<paired_left4>.2s, v<paired_rotated2>.2s
    smlal2 v<paired_column1>.2d, v<paired_left3>.4s, v<paired_rotated3>.4s
    smlal v<paired_column1>.2d, v<paired_left3>.2s, v<paired_rotated3>.2s
    smlal2 v<paired_column1>.2d, v<paired_left2>.4s, v<hold_view3>.4s
    smlal v<paired_column1>.2d, v<paired_left2>.2s, v<hold_view3>.2s
    smlal2 v<paired_column1>.2d, v<paired_left1>.4s, v<hold_view4>.4s
    smlal v<paired_column1>.2d, v<paired_left1>.2s, v<hold_view4>.2s
    ext v<hold_view5>.16b, v<paired_right6>.16b, v<paired_right6>.16b, #8
    smlal2 v<paired_column1>.2d, v<paired_left0>.4s, v<hold_view5>.4s
    smlal v<paired_column1>.2d, v<paired_left0>.2s, v<hold_view5>.2s
    smlal v<paired_column1>.2d, v<kept_digits_117>.2s, v<paired_fold_factor>.2s
    add v<paired_column1>.2d, v<paired_column1>.2d, v<paired_fold_round>.2d
    ssra v<paired_column1>.2d, v<paired_column0>.2d, #28
    shl v<paired_remainder>.2d, v<paired_column1>.2d, #44
    ushr v<paired_quotient_head>.2d, v<paired_column1>.2d, #20
    orr v<paired_word0>.16b, v<paired_quotient_head>.16b, v<paired_quotient_head>.16b
    smull2 v<paired_column0>.2d, v<paired_left6>.4s, v<paired_right0>.4s
    smlal v<paired_column0>.2d, v<paired_left6>.2s, v<paired_right1>.2s
    smlal2 v<paired_column0>.2d, v<paired_left5>.4s, v<paired_right1>.4s
    smlal v<paired_column0>.2d, v<paired_left5>.2s, v<paired_right2>.2s
    smlal2 v<paired_column0>.2d, v<paired_left4>.4s, v<paired_right2>.4s
    smlal v<paired_column0>.2d, v<paired_left4>.2s, v<paired_right3>.2s
    smlal2 v<paired_column0>.2d, v<paired_left3>.4s, v<paired_right3>.4s
    smlal v<paired_column0>.2d, v<paired_left3>.2s, v<paired_right4>.2s
    smlal2 v<paired_column0>.2d, v<paired_left2>.4s, v<paired_right4>.4s
    smlal v<paired_column0>.2d, v<paired_left2>.2s, v<paired_right5>.2s
    smlal2 v<paired_column0>.2d, v<paired_left1>.4s, v<paired_right5>.4s
    smlal v<paired_column0>.2d, v<paired_left1>.2s, v<paired_right6>.2s
    smlal2 v<paired_column0>.2d, v<paired_left0>.4s, v<paired_right6>.4s
    smlal2 v<paired_column0>.2d, v<kept_digits_117>.4s, v<paired_fold_factor>.4s
    ssra v<paired_column0>.2d, v<paired_column1>.2d, #28
    sli v<paired_word0>.2d, v<paired_column0>.2d, #8
    smull2 v<paired_column1>.2d, v<paired_left6>.4s, v<hold_view2>.4s
    smlal v<paired_column1>.2d, v<paired_left6>.2s, v<hold_view2>.2s
    smlal2 v<paired_column1>.2d, v<paired_left5>.4s, v<paired_rotated2>.4s
    smlal v<paired_column1>.2d, v<paired_left5>.2s, v<paired_rotated2>.2s
    smlal2 v<paired_column1>.2d, v<paired_left4>.4s, v<paired_rotated3>.4s
    smlal v<paired_column1>.2d, v<paired_left4>.2s, v<paired_rotated3>.2s
    smlal2 v<paired_column1>.2d, v<paired_left3>.4s, v<hold_view3>.4s
    smlal v<paired_column1>.2d, v<paired_left3>.2s, v<hold_view3>.2s
    smlal2 v<paired_column1>.2d, v<paired_left2>.4s, v<hold_view4>.4s
    smlal v<paired_column1>.2d, v<paired_left2>.2s, v<hold_view4>.2s
    smlal2 v<paired_column1>.2d, v<paired_left1>.4s, v<hold_view5>.4s
    smlal v<paired_column1>.2d, v<paired_left1>.2s, v<hold_view5>.2s
    smlal v<paired_column1>.2d, v<kept_digits_131>.2s, v<paired_fold_factor>.2s
    ssra v<paired_column1>.2d, v<paired_column0>.2d, #28
    sli v<paired_word0>.2d, v<paired_column1>.2d, #36
    smull2 v<paired_column0>.2d, v<paired_left6>.4s, v<paired_right1>.4s
    smlal v<paired_column0>.2d, v<paired_left6>.2s, v<paired_right2>.2s
    smlal2 v<paired_column0>.2d, v<paired_left5>.4s, v<paired_right2>.4s
    smlal v<paired_column0>.2d, v<paired_left5>.2s, v<paired_right3>.2s
    smlal2 v<paired_column0>.2d, v<paired_left4>.4s, v<paired_right3>.4s
    smlal v<paired_column0>.2d, v<paired_left4>.2s, v<paired_right4>.2s
    smlal2 v<paired_column0>.2d, v<paired_left3>.4s, v<paired_right4>.4s
    smlal v<paired_column0>.2d, v<paired_left3>.2s, v<paired_right5>.2s
    smlal2 v<paired_column0>.2d, v<paired_left2>.4s, v<paired_right5>.4s
    smlal v<paired_column0>.2d, v<paired_left2>.2s, v<paired_right6>.2s
    smlal2 v<paired_column0>.2d, v<paired_left1>.4s, v<paired_right6>.4s
    smlal2 v<paired_column0>.2d, v<kept_digits_131>.4s, v<paired_fold_factor>.4s
    ssra v<paired_column0>.2d, v<paired_column1>.2d, #28
    orr v<paired_word1>.16b, v<paired_column0>.16b, v<paired_column0>.16b
    smull2 v<paired_column1>.2d, v<paired_left6>.4s, v<paired_rotated2>.4s
    smlal v<paired_column1>.2d, v<paired_left6>.2s, v<paired_rotated2>.2s
    smlal2 v<paired_column1>.2d, v<paired_left5>.4s, v<paired_rotated3>.4s
    smlal v<paired_column1>.2d, v<paired_left5>.2s, v<paired_rotated3>.2s
    smlal2 v<paired_column1>.2d, v<paired_left4>.4s, v<hold_view3>.4s
    smlal v<paired_column1>.2d, v<paired_left4>.2s, v<hold_view3>.2s
    smlal2 v<paired_column1>.2d, v<paired_left3>.4s, v<hold_view4>.4s
    smlal v<paired_column1>.2d, v<paired_left3>.2s, v<hold_view4>.2s
    smlal2 v<paired_column1>.2d, v<paired_left2>.4s, v<hold_view5>.4s
    smlal v<paired_column1>.2d, v<paired_left2>.2s, v<hold_view5>.2s
    smlal v<paired_column1>.2d, v<kept_digits_149>.2s, v<paired_fold_factor>.2s
    ssra v<paired_column1>.2d, v<paired_column0>.2d, #28
    sli v<paired_word1>.2d, v<paired_column1>.2d, #28
    smull2 v<paired_column0>.2d, v<paired_left6>.4s, v<paired_right2>.4s
    smlal v<paired_column0>.2d, v<paired_left6>.2s, v<paired_right3>.2s
    smlal2 v<paired_column0>.2d, v<paired_left5>.4s, v<paired_right3>.4s
    smlal v<paired_column0>.2d, v<paired_left5>.2s, v<paired_right4>.2s
    smlal2 v<paired_column0>.2d, v<paired_left4>.4s, v<paired_right4>.4s
    smlal v<paired_column0>.2d, v<paired_left4>.2s, v<paired_right5>.2s
    smlal2 v<paired_column0>.2d, v<paired_left3>.4s, v<paired_right5>.4s
    smlal v<paired_column0>.2d, v<paired_left3>.2s, v<paired_right6>.2s
    smlal2 v<paired_column0>.2d, v<paired_left2>.4s, v<paired_right6>.4s
    smlal2 v<paired_column0>.2d, v<kept_digits_149>.4s, v<paired_fold_factor>.4s
    ssra v<paired_column0>.2d, v<paired_column1>.2d, #28
    sli v<paired_word1>.2d, v<paired_column0>.2d, #56
    ushr v<paired_word2>.2d, v<paired_column0>.2d, #8
    smull2 v<paired_column1>.2d, v<paired_left6>.4s, v<paired_rotated3>.4s
    smlal v<paired_column1>.2d, v<paired_left6>.2s, v<paired_rotated3>.2s
    smlal2 v<paired_column1>.2d, v<paired_left5>.4s, v<hold_view3>.4s
    smlal v<paired_column1>.2d, v<paired_left5>.2s, v<hold_view3>.2s
    smlal2 v<paired_column1>.2d, v<paired_left4>.4s, v<hold_view4>.4s
    smlal v<paired_column1>.2d, v<paired_left4>.2s, v<hold_view4>.2s
    smlal2 v<paired_column1>.2d, v<paired_left3>.4s, v<hold_view5>.4s
    smlal v<paired_column1>.2d, v<paired_left3>.2s, v<hold_view5>.2s
    smlal v<paired_column1>.2d, v<kept_digits_171>.2s, v<paired_fold_factor>.2s
    ssra v<paired_column1>.2d, v<paired_column0>.2d, #28
    sli v<paired_word2>.2d, v<paired_column1>.2d, #20
    smull2 v<paired_column0>.2d, v<paired_left6>.4s, v<paired_right3>.4s
    smlal v<paired_column0>.2d, v<paired_left6>.2s, v<paired_right4>.2s
    smlal2 v<paired_column0>.2d, v<paired_left5>.4s, v<paired_right4>.4s
    smlal v<paired_column0>.2d, v<paired_left5>.2s, v<paired_right5>.2s
    smlal2 v<paired_column0>.2d, v<paired_left4>.4s, v<paired_right5>.4s
    smlal v<paired_column0>.2d, v<paired_left4>.2s, v<paired_right6>.2s
    smlal2 v<paired_column0>.2d, v<paired_left3>.4s, v<paired_right6>.4s
    smlal2 v<paired_column0>.2d, v<kept_digits_171>.4s, v<paired_fold_factor>.4s
    ssra v<paired_column0>.2d, v<paired_column1>.2d, #28
    sli v<paired_word2>.2d, v<paired_column0>.2d, #48
    ushr v<paired_word3>.2d, v<paired_column0>.2d, #16
    smull2 v<paired_column1>.2d, v<paired_left6>.4s, v<hold_view3>.4s
    smlal v<paired_column1>.2d, v<paired_left6>.2s, v<hold_view3>.2s
    smlal2 v<paired_column1>.2d, v<paired_left5>.4s, v<hold_view4>.4s
    smlal v<paired_column1>.2d, v<paired_left5>.2s, v<hold_view4>.2s
    smlal2 v<paired_column1>.2d, v<paired_left4>.4s, v<hold_view5>.4s
    smlal v<paired_column1>.2d, v<paired_left4>.2s, v<hold_view5>.2s
    smlal v<paired_column1>.2d, v<kept_digits_198>.2s, v<paired_fold_factor>.2s
    ssra v<paired_column1>.2d, v<paired_column0>.2d, #28
    sli v<paired_word3>.2d, v<paired_column1>.2d, #12
    smull2 v<paired_column0>.2d, v<paired_left6>.4s, v<paired_right4>.4s
    smlal v<paired_column0>.2d, v<paired_left6>.2s, v<paired_right5>.2s
    smlal2 v<paired_column0>.2d, v<paired_left5>.4s, v<paired_right5>.4s
    smlal v<paired_column0>.2d, v<paired_left5>.2s, v<paired_right6>.2s
    smlal2 v<paired_column0>.2d, v<paired_left4>.4s, v<paired_right6>.4s
    smlal2 v<paired_column0>.2d, v<kept_digits_198>.4s, v<paired_fold_factor>.4s
    ssra v<paired_column0>.2d, v<paired_column1>.2d, #28
    sli v<paired_word3>.2d, v<paired_column0>.2d, #40
    ushr v<paired_word4>.2d, v<paired_column0>.2d, #24
    smull2 v<paired_column1>.2d, v<paired_left6>.4s, v<hold_view4>.4s
    smlal v<paired_column1>.2d, v<paired_left6>.2s, v<hold_view4>.2s
    smlal2 v<paired_column1>.2d, v<paired_left5>.4s, v<hold_view5>.4s
    smlal v<paired_column1>.2d, v<paired_left5>.2s, v<hold_view5>.2s
    smlal v<paired_column1>.2d, v<kept_digits_230>.2s, v<paired_fold_factor>.2s
    ssra v<paired_column1>.2d, v<paired_column0>.2d, #28
    sli v<paired_word4>.2d, v<paired_column1>.2d, #4
    smull2 v<paired_column0>.2d, v<paired_left6>.4s, v<paired_right5>.4s
    smlal v<paired_column0>.2d, v<paired_left6>.2s, v<paired_right6>.2s
    smlal2 v<paired_column0>.2d, v<paired_left5>.4s, v<paired_right6>.4s
    smlal2 v<paired_column0>.2d, v<kept_digits_230>.4s, v<paired_fold_factor>.4s
    ssra v<paired_column0>.2d, v<paired_column1>.2d, #28
    sli v<paired_word4>.2d, v<paired_column0>.2d, #32
    smull2 v<paired_column1>.2d, v<paired_left6>.4s, v<hold_view5>.4s
    smlal v<paired_column1>.2d, v<paired_left6>.2s, v<hold_view5>.2s
    smlal v<paired_column1>.2d, v<kept_digits_247>.2s, v<paired_fold_factor>.2s
    ssra v<paired_column1>.2d, v<paired_column0>.2d, #28
    sli v<paired_word4>.2d, v<paired_column1>.2d, #60
    ushr v<paired_word5>.2d, v<paired_column1>.2d, #4
    smull2 v<paired_column0>.2d, v<paired_left6>.4s, v<paired_right6>.4s
    ssra v<paired_column0>.2d, v<paired_column1>.2d, #28
    sli v<paired_word5>.2d, v<paired_column0>.2d, #24
    movz x<paired_sign_bit>, #32768, lsl #48
    dup v<paired_sign_bit>.2d, x<paired_sign_bit>
    eor v<paired_short_digit>.16b, v<paired_remainder>.16b, v<paired_sign_bit>.16b
    sshr v<paired_short_digit>.2d, v<paired_short_digit>.2d, #44
    uzp1 v<paired_short_digit>.4s, v<paired_short_digit>.4s, v<paired_short_digit>.4s
    smull v<paired_adjustment>.2d, v<paired_short_digit>.2s, v<paired_fold_factor>.2s
    shl v<paired_adjustment>.2d, v<paired_adjustment>.2d, #24
    add v<paired_word5>.2d, v<paired_word5>.2d, v<paired_adjustment>.2d
    sshr v<paired_borrow>.2d, v<paired_word5>.2d, #63
    movz x<paired_modulus_top>, #7488, lsl #48
    dup v<paired_modulus_top>.2d, x<paired_modulus_top>
    and v<paired_modulus_top>.16b, v<paired_modulus_top>.16b, v<paired_borrow>.16b
    add v<paired_result0>.2d, v<paired_word0>.2d, v<paired_borrow>.2d
    cmhi v<paired_borrow>.2d, v<paired_result0>.2d, v<paired_word0>.2d
    add v<paired_result1>.2d, v<paired_word1>.2d, v<paired_borrow>.2d
    cmhi v<paired_borrow>.2d, v<paired_result1>.2d, v<paired_word1>.2d
    zip1 v<paired_out_real>.2d, v<paired_result0>.2d, v<paired_result1>.2d
    zip2 v<paired_out_imag>.2d, v<paired_result0>.2d, v<paired_result1>.2d
    str q<paired_out_real>, [x0, #0] // @slothy:writes=[field_buffers]
    str q<paired_out_imag>, [x0, #48] // @slothy:writes=[field_buffers]
    add v<paired_result0>.2d, v<paired_word2>.2d, v<paired_borrow>.2d
    cmhi v<paired_borrow>.2d, v<paired_result0>.2d, v<paired_word2>.2d
    add v<paired_result1>.2d, v<paired_word3>.2d, v<paired_borrow>.2d
    cmhi v<paired_borrow>.2d, v<paired_result1>.2d, v<paired_word3>.2d
    zip1 v<paired_out_real>.2d, v<paired_result0>.2d, v<paired_result1>.2d
    zip2 v<paired_out_imag>.2d, v<paired_result0>.2d, v<paired_result1>.2d
    str q<paired_out_real>, [x0, #16] // @slothy:writes=[field_buffers]
    str q<paired_out_imag>, [x0, #64] // @slothy:writes=[field_buffers]
    add v<paired_result0>.2d, v<paired_word4>.2d, v<paired_borrow>.2d
    cmhi v<paired_borrow>.2d, v<paired_result0>.2d, v<paired_word4>.2d
    add v<paired_word5>.2d, v<paired_word5>.2d, v<paired_modulus_top>.2d
    add v<paired_result1>.2d, v<paired_word5>.2d, v<paired_borrow>.2d
    zip1 v<paired_out_real>.2d, v<paired_result0>.2d, v<paired_result1>.2d
    zip2 v<paired_out_imag>.2d, v<paired_result0>.2d, v<paired_result1>.2d
    str q<paired_out_real>, [x0, #32] // @slothy:writes=[field_buffers]
    str q<paired_out_imag>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone0_end:

    ldp d8, d9, [sp, #0]
    ldp d10, d11, [sp, #16]
    ldp d12, d13, [sp, #32]
    ldp d14, d15, [sp, #48]
    add sp, sp, #64
    ret
.size fe117t2p374m1_xp2a1_montsqr, .-fe117t2p374m1_xp2a1_montsqr
.section .note.GNU-stack,"",%progbits
