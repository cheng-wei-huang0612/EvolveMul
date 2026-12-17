// @id: gf_sat64_593t2p474m1_fp2_montsqr__7
// @tags: sat64, fp2, montsqr, ucano-ucano, fixed-scratch, neon, fmov-pack
// @parent: gf_sat64_593t2p474m1_fp2_montsqr__6
// @parent-recipe: neon-paired-output-fold-fp2-square-digits29-unbiased-output-square-inputs-live-paired-quotient-packed-paired-rotations6-pair-windows-compact-tail3-block3
// @transform: T1339/views/0.1.2.3.4
// @note: Share invariant register views across their consumers and remove 26 repeated definitions. Keep the factored square products in separate lanes through the fold.
// @sat64-frame: 240
// @sat64-save-x19-x24: yes
// @sat64-save-d8-d15: yes
// @region-live-gprs: x3, x4

// ABI: x0 = out, x1 = a. Each buffer holds 16 little-endian words.
// Coefficients are canonical modulo 593*2^474-1.
// R is 2^512. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe593t2p474m1_xp2a1_montsqr
.type fe593t2p474m1_xp2a1_montsqr, %function
fe593t2p474m1_xp2a1_montsqr:
    sub sp, sp, #240
    stp x19, x20, [sp, #0]
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp d8, d9, [sp, #48]
    stp d10, d11, [sp, #64]
    stp d12, d13, [sp, #80]
    stp d14, d15, [sp, #96]

// Convolve and fold both components of the square in separate SIMD lanes.
slothy_zone0_begin:
    mvni v<hold_view0>.4s, #224, lsl #24
    ldr d<digit_pair_low>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x1, #7] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #2
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<square_real0>.16b, v<digits>.16b, v<hold_view0>.16b
    ldr d<digit_pair_low>, [x1, #14] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x1, #21] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_low>.2d, v<digit_pair_low>.2d, #4
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #6
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<square_real1>.16b, v<digits>.16b, v<hold_view0>.16b
    ldr d<digit_pair_low>, [x1, #29] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x1, #36] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #2
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<square_real2>.16b, v<digits>.16b, v<hold_view0>.16b
    ldr d<digit_pair_low>, [x1, #43] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x1, #50] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_low>.2d, v<digit_pair_low>.2d, #4
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #6
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<square_real3>.16b, v<digits>.16b, v<hold_view0>.16b
    ldr d<square_real4>, [x1, #56] // @slothy:reads=[field_buffers]
    ushr v<square_real4>.2d, v<square_real4>.2d, #16
    ldr d<digit_pair_low>, [x1, #64] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x1, #71] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #2
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<square_imag0>.16b, v<digits>.16b, v<hold_view0>.16b
    ldr d<digit_pair_low>, [x1, #78] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x1, #85] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_low>.2d, v<digit_pair_low>.2d, #4
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #6
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<square_imag1>.16b, v<digits>.16b, v<hold_view0>.16b
    ldr d<digit_pair_low>, [x1, #93] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x1, #100] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #2
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<square_imag2>.16b, v<digits>.16b, v<hold_view0>.16b
    ldr d<digit_pair_low>, [x1, #107] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x1, #114] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_low>.2d, v<digit_pair_low>.2d, #4
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #6
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<square_imag3>.16b, v<digits>.16b, v<hold_view0>.16b
    ldr d<square_imag4>, [x1, #120] // @slothy:reads=[field_buffers]
    ushr v<square_imag4>.2d, v<square_imag4>.2d, #16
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
    sub v<square_difference4>.4s, v<square_real4>.4s, v<square_imag4>.4s
    shl v<square_double4>.4s, v<square_real4>.4s, #1
    add v<square_sum4>.4s, v<square_real4>.4s, v<square_imag4>.4s
    movz x<paired_fold_factor>, #17408
    movk x<paired_fold_factor>, #9, lsl #16
    movz x<paired_fold_round>, #4, lsl #16
    dup v<paired_fold_factor>.4s, w<paired_fold_factor>
    movi v<paired_fold_round>.16b, #0
    ins v<paired_fold_round>.d[0], x<paired_fold_round>
    zip1 v<paired_left0>.4s, v<square_difference0>.4s, v<square_double0>.4s
    zip2 v<paired_left1>.4s, v<square_difference0>.4s, v<square_double0>.4s
    zip1 v<paired_left2>.4s, v<square_difference1>.4s, v<square_double1>.4s
    zip2 v<paired_left3>.4s, v<square_difference1>.4s, v<square_double1>.4s
    zip1 v<paired_left4>.4s, v<square_difference2>.4s, v<square_double2>.4s
    zip2 v<paired_left5>.4s, v<square_difference2>.4s, v<square_double2>.4s
    zip1 v<paired_left6>.4s, v<square_difference3>.4s, v<square_double3>.4s
    zip2 v<paired_left7>.4s, v<square_difference3>.4s, v<square_double3>.4s
    zip1 v<paired_left8>.4s, v<square_difference4>.4s, v<square_double4>.4s
    zip1 v<paired_right0>.4s, v<square_sum0>.4s, v<square_imag0>.4s
    zip2 v<paired_right1>.4s, v<square_sum0>.4s, v<square_imag0>.4s
    zip1 v<paired_right2>.4s, v<square_sum1>.4s, v<square_imag1>.4s
    zip2 v<paired_right3>.4s, v<square_sum1>.4s, v<square_imag1>.4s
    zip1 v<paired_right4>.4s, v<square_sum2>.4s, v<square_imag2>.4s
    zip2 v<paired_right5>.4s, v<square_sum2>.4s, v<square_imag2>.4s
    zip1 v<paired_right6>.4s, v<square_sum3>.4s, v<square_imag3>.4s
    zip2 v<paired_right7>.4s, v<square_sum3>.4s, v<square_imag3>.4s
    zip1 v<paired_right8>.4s, v<square_sum4>.4s, v<square_imag4>.4s
    ext v<paired_rotated1>.16b, v<paired_right1>.16b, v<paired_right1>.16b, #8
    ext v<paired_rotated2>.16b, v<paired_right2>.16b, v<paired_right2>.16b, #8
    ext v<paired_rotated3>.16b, v<paired_right3>.16b, v<paired_right3>.16b, #8
    ext v<paired_rotated4>.16b, v<paired_right4>.16b, v<paired_right4>.16b, #8
    ext v<paired_rotated5>.16b, v<paired_right5>.16b, v<paired_right5>.16b, #8
    ext v<paired_rotated6>.16b, v<paired_right6>.16b, v<paired_right6>.16b, #8
    smull v<paired_column0>.2d, v<paired_left0>.2s, v<paired_right0>.2s
    ext v<hold_view1>.16b, v<paired_right0>.16b, v<paired_right0>.16b, #8
    smull2 v<paired_column1>.2d, v<paired_left0>.4s, v<hold_view1>.4s
    smlal v<paired_column1>.2d, v<paired_left0>.2s, v<hold_view1>.2s
    ssra v<paired_column1>.2d, v<paired_column0>.2d, #29
    uzp1 v<paired_digits>.4s, v<paired_column0>.4s, v<paired_column1>.4s
    and v<paired_digits>.16b, v<paired_digits>.16b, v<hold_view0>.16b
    str q<paired_digits>, [sp, #112] // @slothy:writes=[scratch_word14,scratch_word15]
    smull v<paired_column0>.2d, v<paired_left1>.2s, v<paired_right0>.2s
    smlal2 v<paired_column0>.2d, v<paired_left0>.4s, v<paired_right0>.4s
    smlal v<paired_column0>.2d, v<paired_left0>.2s, v<paired_right1>.2s
    ssra v<paired_column0>.2d, v<paired_column1>.2d, #29
    smull2 v<paired_column1>.2d, v<paired_left1>.4s, v<hold_view1>.4s
    smlal v<paired_column1>.2d, v<paired_left1>.2s, v<hold_view1>.2s
    smlal2 v<paired_column1>.2d, v<paired_left0>.4s, v<paired_rotated1>.4s
    smlal v<paired_column1>.2d, v<paired_left0>.2s, v<paired_rotated1>.2s
    ssra v<paired_column1>.2d, v<paired_column0>.2d, #29
    uzp1 v<paired_digits>.4s, v<paired_column0>.4s, v<paired_column1>.4s
    and v<paired_digits>.16b, v<paired_digits>.16b, v<hold_view0>.16b
    str q<paired_digits>, [sp, #128] // @slothy:writes=[scratch_word16,scratch_word17]
    smull v<paired_column0>.2d, v<paired_left2>.2s, v<paired_right0>.2s
    smlal2 v<paired_column0>.2d, v<paired_left1>.4s, v<paired_right0>.4s
    smlal v<paired_column0>.2d, v<paired_left1>.2s, v<paired_right1>.2s
    smlal2 v<paired_column0>.2d, v<paired_left0>.4s, v<paired_right1>.4s
    smlal v<paired_column0>.2d, v<paired_left0>.2s, v<paired_right2>.2s
    ssra v<paired_column0>.2d, v<paired_column1>.2d, #29
    smull2 v<paired_column1>.2d, v<paired_left2>.4s, v<hold_view1>.4s
    smlal v<paired_column1>.2d, v<paired_left2>.2s, v<hold_view1>.2s
    smlal2 v<paired_column1>.2d, v<paired_left1>.4s, v<paired_rotated1>.4s
    smlal v<paired_column1>.2d, v<paired_left1>.2s, v<paired_rotated1>.2s
    smlal2 v<paired_column1>.2d, v<paired_left0>.4s, v<paired_rotated2>.4s
    smlal v<paired_column1>.2d, v<paired_left0>.2s, v<paired_rotated2>.2s
    ssra v<paired_column1>.2d, v<paired_column0>.2d, #29
    uzp1 v<paired_digits>.4s, v<paired_column0>.4s, v<paired_column1>.4s
    and v<paired_digits>.16b, v<paired_digits>.16b, v<hold_view0>.16b
    str q<paired_digits>, [sp, #144] // @slothy:writes=[scratch_word18,scratch_word19]
    smull v<paired_column0>.2d, v<paired_left3>.2s, v<paired_right0>.2s
    smlal2 v<paired_column0>.2d, v<paired_left2>.4s, v<paired_right0>.4s
    smlal v<paired_column0>.2d, v<paired_left2>.2s, v<paired_right1>.2s
    smlal2 v<paired_column0>.2d, v<paired_left1>.4s, v<paired_right1>.4s
    smlal v<paired_column0>.2d, v<paired_left1>.2s, v<paired_right2>.2s
    smlal2 v<paired_column0>.2d, v<paired_left0>.4s, v<paired_right2>.4s
    smlal v<paired_column0>.2d, v<paired_left0>.2s, v<paired_right3>.2s
    ssra v<paired_column0>.2d, v<paired_column1>.2d, #29
    smull2 v<paired_column1>.2d, v<paired_left3>.4s, v<hold_view1>.4s
    smlal v<paired_column1>.2d, v<paired_left3>.2s, v<hold_view1>.2s
    smlal2 v<paired_column1>.2d, v<paired_left2>.4s, v<paired_rotated1>.4s
    smlal v<paired_column1>.2d, v<paired_left2>.2s, v<paired_rotated1>.2s
    smlal2 v<paired_column1>.2d, v<paired_left1>.4s, v<paired_rotated2>.4s
    smlal v<paired_column1>.2d, v<paired_left1>.2s, v<paired_rotated2>.2s
    smlal2 v<paired_column1>.2d, v<paired_left0>.4s, v<paired_rotated3>.4s
    smlal v<paired_column1>.2d, v<paired_left0>.2s, v<paired_rotated3>.2s
    ssra v<paired_column1>.2d, v<paired_column0>.2d, #29
    uzp1 v<paired_digits>.4s, v<paired_column0>.4s, v<paired_column1>.4s
    and v<paired_digits>.16b, v<paired_digits>.16b, v<hold_view0>.16b
    str q<paired_digits>, [sp, #160] // @slothy:writes=[scratch_word20,scratch_word21]
    smull v<paired_column0>.2d, v<paired_left4>.2s, v<paired_right0>.2s
    smlal2 v<paired_column0>.2d, v<paired_left3>.4s, v<paired_right0>.4s
    smlal v<paired_column0>.2d, v<paired_left3>.2s, v<paired_right1>.2s
    smlal2 v<paired_column0>.2d, v<paired_left2>.4s, v<paired_right1>.4s
    smlal v<paired_column0>.2d, v<paired_left2>.2s, v<paired_right2>.2s
    smlal2 v<paired_column0>.2d, v<paired_left1>.4s, v<paired_right2>.4s
    smlal v<paired_column0>.2d, v<paired_left1>.2s, v<paired_right3>.2s
    smlal2 v<paired_column0>.2d, v<paired_left0>.4s, v<paired_right3>.4s
    smlal v<paired_column0>.2d, v<paired_left0>.2s, v<paired_right4>.2s
    ssra v<paired_column0>.2d, v<paired_column1>.2d, #29
    smull2 v<paired_column1>.2d, v<paired_left4>.4s, v<hold_view1>.4s
    smlal v<paired_column1>.2d, v<paired_left4>.2s, v<hold_view1>.2s
    smlal2 v<paired_column1>.2d, v<paired_left3>.4s, v<paired_rotated1>.4s
    smlal v<paired_column1>.2d, v<paired_left3>.2s, v<paired_rotated1>.2s
    smlal2 v<paired_column1>.2d, v<paired_left2>.4s, v<paired_rotated2>.4s
    smlal v<paired_column1>.2d, v<paired_left2>.2s, v<paired_rotated2>.2s
    smlal2 v<paired_column1>.2d, v<paired_left1>.4s, v<paired_rotated3>.4s
    smlal v<paired_column1>.2d, v<paired_left1>.2s, v<paired_rotated3>.2s
    smlal2 v<paired_column1>.2d, v<paired_left0>.4s, v<paired_rotated4>.4s
    smlal v<paired_column1>.2d, v<paired_left0>.2s, v<paired_rotated4>.2s
    ssra v<paired_column1>.2d, v<paired_column0>.2d, #29
    uzp1 v<paired_digits>.4s, v<paired_column0>.4s, v<paired_column1>.4s
    and v<paired_digits>.16b, v<paired_digits>.16b, v<hold_view0>.16b
    str q<paired_digits>, [sp, #176] // @slothy:writes=[scratch_word22,scratch_word23]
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
    ssra v<paired_column0>.2d, v<paired_column1>.2d, #29
    smull2 v<paired_column1>.2d, v<paired_left5>.4s, v<hold_view1>.4s
    smlal v<paired_column1>.2d, v<paired_left5>.2s, v<hold_view1>.2s
    smlal2 v<paired_column1>.2d, v<paired_left4>.4s, v<paired_rotated1>.4s
    smlal v<paired_column1>.2d, v<paired_left4>.2s, v<paired_rotated1>.2s
    smlal2 v<paired_column1>.2d, v<paired_left3>.4s, v<paired_rotated2>.4s
    smlal v<paired_column1>.2d, v<paired_left3>.2s, v<paired_rotated2>.2s
    smlal2 v<paired_column1>.2d, v<paired_left2>.4s, v<paired_rotated3>.4s
    smlal v<paired_column1>.2d, v<paired_left2>.2s, v<paired_rotated3>.2s
    smlal2 v<paired_column1>.2d, v<paired_left1>.4s, v<paired_rotated4>.4s
    smlal v<paired_column1>.2d, v<paired_left1>.2s, v<paired_rotated4>.2s
    smlal2 v<paired_column1>.2d, v<paired_left0>.4s, v<paired_rotated5>.4s
    smlal v<paired_column1>.2d, v<paired_left0>.2s, v<paired_rotated5>.2s
    ssra v<paired_column1>.2d, v<paired_column0>.2d, #29
    uzp1 v<paired_digits>.4s, v<paired_column0>.4s, v<paired_column1>.4s
    and v<paired_digits>.16b, v<paired_digits>.16b, v<hold_view0>.16b
    str q<paired_digits>, [sp, #192] // @slothy:writes=[scratch_word24,scratch_word25]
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
    ssra v<paired_column0>.2d, v<paired_column1>.2d, #29
    smull2 v<paired_column1>.2d, v<paired_left6>.4s, v<hold_view1>.4s
    smlal v<paired_column1>.2d, v<paired_left6>.2s, v<hold_view1>.2s
    smlal2 v<paired_column1>.2d, v<paired_left5>.4s, v<paired_rotated1>.4s
    smlal v<paired_column1>.2d, v<paired_left5>.2s, v<paired_rotated1>.2s
    smlal2 v<paired_column1>.2d, v<paired_left4>.4s, v<paired_rotated2>.4s
    smlal v<paired_column1>.2d, v<paired_left4>.2s, v<paired_rotated2>.2s
    smlal2 v<paired_column1>.2d, v<paired_left3>.4s, v<paired_rotated3>.4s
    smlal v<paired_column1>.2d, v<paired_left3>.2s, v<paired_rotated3>.2s
    smlal2 v<paired_column1>.2d, v<paired_left2>.4s, v<paired_rotated4>.4s
    smlal v<paired_column1>.2d, v<paired_left2>.2s, v<paired_rotated4>.2s
    smlal2 v<paired_column1>.2d, v<paired_left1>.4s, v<paired_rotated5>.4s
    smlal v<paired_column1>.2d, v<paired_left1>.2s, v<paired_rotated5>.2s
    smlal2 v<paired_column1>.2d, v<paired_left0>.4s, v<paired_rotated6>.4s
    smlal v<paired_column1>.2d, v<paired_left0>.2s, v<paired_rotated6>.2s
    ssra v<paired_column1>.2d, v<paired_column0>.2d, #29
    uzp1 v<paired_digits>.4s, v<paired_column0>.4s, v<paired_column1>.4s
    and v<paired_digits>.16b, v<paired_digits>.16b, v<hold_view0>.16b
    str q<paired_digits>, [sp, #208] // @slothy:writes=[scratch_word26,scratch_word27]
    smull v<paired_column0>.2d, v<paired_left7>.2s, v<paired_right0>.2s
    smlal2 v<paired_column0>.2d, v<paired_left6>.4s, v<paired_right0>.4s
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
    smlal v<paired_column0>.2d, v<paired_left0>.2s, v<paired_right7>.2s
    ssra v<paired_column0>.2d, v<paired_column1>.2d, #29
    smull2 v<paired_column1>.2d, v<paired_left7>.4s, v<hold_view1>.4s
    smlal v<paired_column1>.2d, v<paired_left7>.2s, v<hold_view1>.2s
    smlal2 v<paired_column1>.2d, v<paired_left6>.4s, v<paired_rotated1>.4s
    smlal v<paired_column1>.2d, v<paired_left6>.2s, v<paired_rotated1>.2s
    smlal2 v<paired_column1>.2d, v<paired_left5>.4s, v<paired_rotated2>.4s
    smlal v<paired_column1>.2d, v<paired_left5>.2s, v<paired_rotated2>.2s
    smlal2 v<paired_column1>.2d, v<paired_left4>.4s, v<paired_rotated3>.4s
    smlal v<paired_column1>.2d, v<paired_left4>.2s, v<paired_rotated3>.2s
    smlal2 v<paired_column1>.2d, v<paired_left3>.4s, v<paired_rotated4>.4s
    smlal v<paired_column1>.2d, v<paired_left3>.2s, v<paired_rotated4>.2s
    smlal2 v<paired_column1>.2d, v<paired_left2>.4s, v<paired_rotated5>.4s
    smlal v<paired_column1>.2d, v<paired_left2>.2s, v<paired_rotated5>.2s
    smlal2 v<paired_column1>.2d, v<paired_left1>.4s, v<paired_rotated6>.4s
    smlal v<paired_column1>.2d, v<paired_left1>.2s, v<paired_rotated6>.2s
    ext v<hold_view2>.16b, v<paired_right7>.16b, v<paired_right7>.16b, #8
    smlal2 v<paired_column1>.2d, v<paired_left0>.4s, v<hold_view2>.4s
    smlal v<paired_column1>.2d, v<paired_left0>.2s, v<hold_view2>.2s
    ssra v<paired_column1>.2d, v<paired_column0>.2d, #29
    uzp1 v<paired_digits>.4s, v<paired_column0>.4s, v<paired_column1>.4s
    and v<paired_digits>.16b, v<paired_digits>.16b, v<hold_view0>.16b
    str q<paired_digits>, [sp, #224] // @slothy:writes=[scratch_word28,scratch_word29]
    ldr q<paired_lower>, [sp, #112] // @slothy:reads=[scratch_word14,scratch_word15]
    smull v<paired_column0>.2d, v<paired_left8>.2s, v<paired_right0>.2s
    smlal2 v<paired_column0>.2d, v<paired_left7>.4s, v<paired_right0>.4s
    smlal v<paired_column0>.2d, v<paired_left7>.2s, v<paired_right1>.2s
    smlal2 v<paired_column0>.2d, v<paired_left6>.4s, v<paired_right1>.4s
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
    smlal v<paired_column0>.2d, v<paired_left1>.2s, v<paired_right7>.2s
    smlal2 v<paired_column0>.2d, v<paired_left0>.4s, v<paired_right7>.4s
    smlal v<paired_column0>.2d, v<paired_left0>.2s, v<paired_right8>.2s
    smlal v<paired_column0>.2d, v<paired_lower>.2s, v<paired_fold_factor>.2s
    ssra v<paired_column0>.2d, v<paired_column1>.2d, #29
    shl v<paired_remainder>.2d, v<paired_column0>.2d, #16
    smull v<paired_column1>.2d, v<paired_left8>.2s, v<hold_view1>.2s
    smlal2 v<paired_column1>.2d, v<paired_left7>.4s, v<paired_rotated1>.4s
    smlal v<paired_column1>.2d, v<paired_left7>.2s, v<paired_rotated1>.2s
    smlal2 v<paired_column1>.2d, v<paired_left6>.4s, v<paired_rotated2>.4s
    smlal v<paired_column1>.2d, v<paired_left6>.2s, v<paired_rotated2>.2s
    smlal2 v<paired_column1>.2d, v<paired_left5>.4s, v<paired_rotated3>.4s
    smlal v<paired_column1>.2d, v<paired_left5>.2s, v<paired_rotated3>.2s
    smlal2 v<paired_column1>.2d, v<paired_left4>.4s, v<paired_rotated4>.4s
    smlal v<paired_column1>.2d, v<paired_left4>.2s, v<paired_rotated4>.2s
    smlal2 v<paired_column1>.2d, v<paired_left3>.4s, v<paired_rotated5>.4s
    smlal v<paired_column1>.2d, v<paired_left3>.2s, v<paired_rotated5>.2s
    smlal2 v<paired_column1>.2d, v<paired_left2>.4s, v<paired_rotated6>.4s
    smlal v<paired_column1>.2d, v<paired_left2>.2s, v<paired_rotated6>.2s
    smlal2 v<paired_column1>.2d, v<paired_left1>.4s, v<hold_view2>.4s
    smlal v<paired_column1>.2d, v<paired_left1>.2s, v<hold_view2>.2s
    ext v<hold_view3>.16b, v<paired_right8>.16b, v<paired_right8>.16b, #8
    smlal2 v<paired_column1>.2d, v<paired_left0>.4s, v<hold_view3>.4s
    smlal2 v<paired_column1>.2d, v<paired_lower>.4s, v<paired_fold_factor>.4s
    add v<paired_column1>.2d, v<paired_column1>.2d, v<paired_fold_round>.2d
    ssra v<paired_column1>.2d, v<paired_column0>.2d, #29
    sli v<paired_remainder>.2d, v<paired_column1>.2d, #45
    ushr v<paired_quotient_head>.2d, v<paired_column1>.2d, #19
    orr v<paired_word0>.16b, v<paired_quotient_head>.16b, v<paired_quotient_head>.16b
    ldr q<paired_lower>, [sp, #128] // @slothy:reads=[scratch_word16,scratch_word17]
    smull v<paired_column0>.2d, v<paired_left8>.2s, v<paired_right1>.2s
    smlal2 v<paired_column0>.2d, v<paired_left7>.4s, v<paired_right1>.4s
    smlal v<paired_column0>.2d, v<paired_left7>.2s, v<paired_right2>.2s
    smlal2 v<paired_column0>.2d, v<paired_left6>.4s, v<paired_right2>.4s
    smlal v<paired_column0>.2d, v<paired_left6>.2s, v<paired_right3>.2s
    smlal2 v<paired_column0>.2d, v<paired_left5>.4s, v<paired_right3>.4s
    smlal v<paired_column0>.2d, v<paired_left5>.2s, v<paired_right4>.2s
    smlal2 v<paired_column0>.2d, v<paired_left4>.4s, v<paired_right4>.4s
    smlal v<paired_column0>.2d, v<paired_left4>.2s, v<paired_right5>.2s
    smlal2 v<paired_column0>.2d, v<paired_left3>.4s, v<paired_right5>.4s
    smlal v<paired_column0>.2d, v<paired_left3>.2s, v<paired_right6>.2s
    smlal2 v<paired_column0>.2d, v<paired_left2>.4s, v<paired_right6>.4s
    smlal v<paired_column0>.2d, v<paired_left2>.2s, v<paired_right7>.2s
    smlal2 v<paired_column0>.2d, v<paired_left1>.4s, v<paired_right7>.4s
    smlal v<paired_column0>.2d, v<paired_left1>.2s, v<paired_right8>.2s
    smlal v<paired_column0>.2d, v<paired_lower>.2s, v<paired_fold_factor>.2s
    ssra v<paired_column0>.2d, v<paired_column1>.2d, #29
    sli v<paired_word0>.2d, v<paired_column0>.2d, #10
    smull v<paired_column1>.2d, v<paired_left8>.2s, v<paired_rotated1>.2s
    smlal2 v<paired_column1>.2d, v<paired_left7>.4s, v<paired_rotated2>.4s
    smlal v<paired_column1>.2d, v<paired_left7>.2s, v<paired_rotated2>.2s
    smlal2 v<paired_column1>.2d, v<paired_left6>.4s, v<paired_rotated3>.4s
    smlal v<paired_column1>.2d, v<paired_left6>.2s, v<paired_rotated3>.2s
    smlal2 v<paired_column1>.2d, v<paired_left5>.4s, v<paired_rotated4>.4s
    smlal v<paired_column1>.2d, v<paired_left5>.2s, v<paired_rotated4>.2s
    smlal2 v<paired_column1>.2d, v<paired_left4>.4s, v<paired_rotated5>.4s
    smlal v<paired_column1>.2d, v<paired_left4>.2s, v<paired_rotated5>.2s
    smlal2 v<paired_column1>.2d, v<paired_left3>.4s, v<paired_rotated6>.4s
    smlal v<paired_column1>.2d, v<paired_left3>.2s, v<paired_rotated6>.2s
    smlal2 v<paired_column1>.2d, v<paired_left2>.4s, v<hold_view2>.4s
    smlal v<paired_column1>.2d, v<paired_left2>.2s, v<hold_view2>.2s
    smlal2 v<paired_column1>.2d, v<paired_left1>.4s, v<hold_view3>.4s
    smlal2 v<paired_column1>.2d, v<paired_lower>.4s, v<paired_fold_factor>.4s
    ssra v<paired_column1>.2d, v<paired_column0>.2d, #29
    sli v<paired_word0>.2d, v<paired_column1>.2d, #39
    ushr v<paired_word1>.2d, v<paired_column1>.2d, #25
    ldr q<paired_lower>, [sp, #144] // @slothy:reads=[scratch_word18,scratch_word19]
    smull v<paired_column0>.2d, v<paired_left8>.2s, v<paired_right2>.2s
    smlal2 v<paired_column0>.2d, v<paired_left7>.4s, v<paired_right2>.4s
    smlal v<paired_column0>.2d, v<paired_left7>.2s, v<paired_right3>.2s
    smlal2 v<paired_column0>.2d, v<paired_left6>.4s, v<paired_right3>.4s
    smlal v<paired_column0>.2d, v<paired_left6>.2s, v<paired_right4>.2s
    smlal2 v<paired_column0>.2d, v<paired_left5>.4s, v<paired_right4>.4s
    smlal v<paired_column0>.2d, v<paired_left5>.2s, v<paired_right5>.2s
    smlal2 v<paired_column0>.2d, v<paired_left4>.4s, v<paired_right5>.4s
    smlal v<paired_column0>.2d, v<paired_left4>.2s, v<paired_right6>.2s
    smlal2 v<paired_column0>.2d, v<paired_left3>.4s, v<paired_right6>.4s
    smlal v<paired_column0>.2d, v<paired_left3>.2s, v<paired_right7>.2s
    smlal2 v<paired_column0>.2d, v<paired_left2>.4s, v<paired_right7>.4s
    smlal v<paired_column0>.2d, v<paired_left2>.2s, v<paired_right8>.2s
    smlal v<paired_column0>.2d, v<paired_lower>.2s, v<paired_fold_factor>.2s
    ssra v<paired_column0>.2d, v<paired_column1>.2d, #29
    sli v<paired_word1>.2d, v<paired_column0>.2d, #4
    smull v<paired_column1>.2d, v<paired_left8>.2s, v<paired_rotated2>.2s
    smlal2 v<paired_column1>.2d, v<paired_left7>.4s, v<paired_rotated3>.4s
    smlal v<paired_column1>.2d, v<paired_left7>.2s, v<paired_rotated3>.2s
    smlal2 v<paired_column1>.2d, v<paired_left6>.4s, v<paired_rotated4>.4s
    smlal v<paired_column1>.2d, v<paired_left6>.2s, v<paired_rotated4>.2s
    smlal2 v<paired_column1>.2d, v<paired_left5>.4s, v<paired_rotated5>.4s
    smlal v<paired_column1>.2d, v<paired_left5>.2s, v<paired_rotated5>.2s
    smlal2 v<paired_column1>.2d, v<paired_left4>.4s, v<paired_rotated6>.4s
    smlal v<paired_column1>.2d, v<paired_left4>.2s, v<paired_rotated6>.2s
    smlal2 v<paired_column1>.2d, v<paired_left3>.4s, v<hold_view2>.4s
    smlal v<paired_column1>.2d, v<paired_left3>.2s, v<hold_view2>.2s
    smlal2 v<paired_column1>.2d, v<paired_left2>.4s, v<hold_view3>.4s
    smlal2 v<paired_column1>.2d, v<paired_lower>.4s, v<paired_fold_factor>.4s
    ssra v<paired_column1>.2d, v<paired_column0>.2d, #29
    sli v<paired_word1>.2d, v<paired_column1>.2d, #33
    ldr q<paired_lower>, [sp, #160] // @slothy:reads=[scratch_word20,scratch_word21]
    smull v<paired_column0>.2d, v<paired_left8>.2s, v<paired_right3>.2s
    smlal2 v<paired_column0>.2d, v<paired_left7>.4s, v<paired_right3>.4s
    smlal v<paired_column0>.2d, v<paired_left7>.2s, v<paired_right4>.2s
    smlal2 v<paired_column0>.2d, v<paired_left6>.4s, v<paired_right4>.4s
    smlal v<paired_column0>.2d, v<paired_left6>.2s, v<paired_right5>.2s
    smlal2 v<paired_column0>.2d, v<paired_left5>.4s, v<paired_right5>.4s
    smlal v<paired_column0>.2d, v<paired_left5>.2s, v<paired_right6>.2s
    smlal2 v<paired_column0>.2d, v<paired_left4>.4s, v<paired_right6>.4s
    smlal v<paired_column0>.2d, v<paired_left4>.2s, v<paired_right7>.2s
    smlal2 v<paired_column0>.2d, v<paired_left3>.4s, v<paired_right7>.4s
    smlal v<paired_column0>.2d, v<paired_left3>.2s, v<paired_right8>.2s
    smlal v<paired_column0>.2d, v<paired_lower>.2s, v<paired_fold_factor>.2s
    ssra v<paired_column0>.2d, v<paired_column1>.2d, #29
    sli v<paired_word1>.2d, v<paired_column0>.2d, #62
    ushr v<paired_word2>.2d, v<paired_column0>.2d, #2
    smull v<paired_column1>.2d, v<paired_left8>.2s, v<paired_rotated3>.2s
    smlal2 v<paired_column1>.2d, v<paired_left7>.4s, v<paired_rotated4>.4s
    smlal v<paired_column1>.2d, v<paired_left7>.2s, v<paired_rotated4>.2s
    smlal2 v<paired_column1>.2d, v<paired_left6>.4s, v<paired_rotated5>.4s
    smlal v<paired_column1>.2d, v<paired_left6>.2s, v<paired_rotated5>.2s
    smlal2 v<paired_column1>.2d, v<paired_left5>.4s, v<paired_rotated6>.4s
    smlal v<paired_column1>.2d, v<paired_left5>.2s, v<paired_rotated6>.2s
    smlal2 v<paired_column1>.2d, v<paired_left4>.4s, v<hold_view2>.4s
    smlal v<paired_column1>.2d, v<paired_left4>.2s, v<hold_view2>.2s
    smlal2 v<paired_column1>.2d, v<paired_left3>.4s, v<hold_view3>.4s
    smlal2 v<paired_column1>.2d, v<paired_lower>.4s, v<paired_fold_factor>.4s
    ssra v<paired_column1>.2d, v<paired_column0>.2d, #29
    sli v<paired_word2>.2d, v<paired_column1>.2d, #27
    ldr q<paired_lower>, [sp, #176] // @slothy:reads=[scratch_word22,scratch_word23]
    smull v<paired_column0>.2d, v<paired_left8>.2s, v<paired_right4>.2s
    smlal2 v<paired_column0>.2d, v<paired_left7>.4s, v<paired_right4>.4s
    smlal v<paired_column0>.2d, v<paired_left7>.2s, v<paired_right5>.2s
    smlal2 v<paired_column0>.2d, v<paired_left6>.4s, v<paired_right5>.4s
    smlal v<paired_column0>.2d, v<paired_left6>.2s, v<paired_right6>.2s
    smlal2 v<paired_column0>.2d, v<paired_left5>.4s, v<paired_right6>.4s
    smlal v<paired_column0>.2d, v<paired_left5>.2s, v<paired_right7>.2s
    smlal2 v<paired_column0>.2d, v<paired_left4>.4s, v<paired_right7>.4s
    smlal v<paired_column0>.2d, v<paired_left4>.2s, v<paired_right8>.2s
    smlal v<paired_column0>.2d, v<paired_lower>.2s, v<paired_fold_factor>.2s
    ssra v<paired_column0>.2d, v<paired_column1>.2d, #29
    sli v<paired_word2>.2d, v<paired_column0>.2d, #56
    ushr v<paired_word3>.2d, v<paired_column0>.2d, #8
    smull v<paired_column1>.2d, v<paired_left8>.2s, v<paired_rotated4>.2s
    smlal2 v<paired_column1>.2d, v<paired_left7>.4s, v<paired_rotated5>.4s
    smlal v<paired_column1>.2d, v<paired_left7>.2s, v<paired_rotated5>.2s
    smlal2 v<paired_column1>.2d, v<paired_left6>.4s, v<paired_rotated6>.4s
    smlal v<paired_column1>.2d, v<paired_left6>.2s, v<paired_rotated6>.2s
    smlal2 v<paired_column1>.2d, v<paired_left5>.4s, v<hold_view2>.4s
    smlal v<paired_column1>.2d, v<paired_left5>.2s, v<hold_view2>.2s
    smlal2 v<paired_column1>.2d, v<paired_left4>.4s, v<hold_view3>.4s
    smlal2 v<paired_column1>.2d, v<paired_lower>.4s, v<paired_fold_factor>.4s
    ssra v<paired_column1>.2d, v<paired_column0>.2d, #29
    sli v<paired_word3>.2d, v<paired_column1>.2d, #21
    ldr q<paired_lower>, [sp, #192] // @slothy:reads=[scratch_word24,scratch_word25]
    smull v<paired_column0>.2d, v<paired_left8>.2s, v<paired_right5>.2s
    smlal2 v<paired_column0>.2d, v<paired_left7>.4s, v<paired_right5>.4s
    smlal v<paired_column0>.2d, v<paired_left7>.2s, v<paired_right6>.2s
    smlal2 v<paired_column0>.2d, v<paired_left6>.4s, v<paired_right6>.4s
    smlal v<paired_column0>.2d, v<paired_left6>.2s, v<paired_right7>.2s
    smlal2 v<paired_column0>.2d, v<paired_left5>.4s, v<paired_right7>.4s
    smlal v<paired_column0>.2d, v<paired_left5>.2s, v<paired_right8>.2s
    smlal v<paired_column0>.2d, v<paired_lower>.2s, v<paired_fold_factor>.2s
    ssra v<paired_column0>.2d, v<paired_column1>.2d, #29
    sli v<paired_word3>.2d, v<paired_column0>.2d, #50
    ushr v<paired_word4>.2d, v<paired_column0>.2d, #14
    smull v<paired_column1>.2d, v<paired_left8>.2s, v<paired_rotated5>.2s
    smlal2 v<paired_column1>.2d, v<paired_left7>.4s, v<paired_rotated6>.4s
    smlal v<paired_column1>.2d, v<paired_left7>.2s, v<paired_rotated6>.2s
    smlal2 v<paired_column1>.2d, v<paired_left6>.4s, v<hold_view2>.4s
    smlal v<paired_column1>.2d, v<paired_left6>.2s, v<hold_view2>.2s
    smlal2 v<paired_column1>.2d, v<paired_left5>.4s, v<hold_view3>.4s
    smlal2 v<paired_column1>.2d, v<paired_lower>.4s, v<paired_fold_factor>.4s
    ssra v<paired_column1>.2d, v<paired_column0>.2d, #29
    sli v<paired_word4>.2d, v<paired_column1>.2d, #15
    ldr q<paired_lower>, [sp, #208] // @slothy:reads=[scratch_word26,scratch_word27]
    smull v<paired_column0>.2d, v<paired_left8>.2s, v<paired_right6>.2s
    smlal2 v<paired_column0>.2d, v<paired_left7>.4s, v<paired_right6>.4s
    smlal v<paired_column0>.2d, v<paired_left7>.2s, v<paired_right7>.2s
    smlal2 v<paired_column0>.2d, v<paired_left6>.4s, v<paired_right7>.4s
    smlal v<paired_column0>.2d, v<paired_left6>.2s, v<paired_right8>.2s
    smlal v<paired_column0>.2d, v<paired_lower>.2s, v<paired_fold_factor>.2s
    ssra v<paired_column0>.2d, v<paired_column1>.2d, #29
    sli v<paired_word4>.2d, v<paired_column0>.2d, #44
    ushr v<paired_word5>.2d, v<paired_column0>.2d, #20
    smull v<paired_column1>.2d, v<paired_left8>.2s, v<paired_rotated6>.2s
    smlal2 v<paired_column1>.2d, v<paired_left7>.4s, v<hold_view2>.4s
    smlal v<paired_column1>.2d, v<paired_left7>.2s, v<hold_view2>.2s
    smlal2 v<paired_column1>.2d, v<paired_left6>.4s, v<hold_view3>.4s
    smlal2 v<paired_column1>.2d, v<paired_lower>.4s, v<paired_fold_factor>.4s
    ssra v<paired_column1>.2d, v<paired_column0>.2d, #29
    sli v<paired_word5>.2d, v<paired_column1>.2d, #9
    ldr q<paired_lower>, [sp, #224] // @slothy:reads=[scratch_word28,scratch_word29]
    smull v<paired_column0>.2d, v<paired_left8>.2s, v<paired_right7>.2s
    smlal2 v<paired_column0>.2d, v<paired_left7>.4s, v<paired_right7>.4s
    smlal v<paired_column0>.2d, v<paired_left7>.2s, v<paired_right8>.2s
    smlal v<paired_column0>.2d, v<paired_lower>.2s, v<paired_fold_factor>.2s
    ssra v<paired_column0>.2d, v<paired_column1>.2d, #29
    sli v<paired_word5>.2d, v<paired_column0>.2d, #38
    ushr v<paired_word6>.2d, v<paired_column0>.2d, #26
    smull v<paired_column1>.2d, v<paired_left8>.2s, v<hold_view2>.2s
    smlal2 v<paired_column1>.2d, v<paired_left7>.4s, v<hold_view3>.4s
    smlal2 v<paired_column1>.2d, v<paired_lower>.4s, v<paired_fold_factor>.4s
    ssra v<paired_column1>.2d, v<paired_column0>.2d, #29
    sli v<paired_word6>.2d, v<paired_column1>.2d, #3
    smull v<paired_column0>.2d, v<paired_left8>.2s, v<paired_right8>.2s
    ssra v<paired_column0>.2d, v<paired_column1>.2d, #29
    sli v<paired_word6>.2d, v<paired_column0>.2d, #32
    sshr v<paired_word7>.2d, v<paired_column0>.2d, #32
    umov x<fold_remainder>, v<paired_remainder>.d[0]
    umov x<fold_word0>, v<paired_word0>.d[0]
    umov x<fold_word1>, v<paired_word1>.d[0]
    umov x<fold_word2>, v<paired_word2>.d[0]
    umov x<fold_word3>, v<paired_word3>.d[0]
    umov x<fold_word4>, v<paired_word4>.d[0]
    umov x<fold_word5>, v<paired_word5>.d[0]
    umov x<fold_word6>, v<paired_word6>.d[0]
    umov x<fold_word7>, v<paired_word7>.d[0]
    eor x<last_multiplier>, x<fold_remainder>, #0x8000000000000000
    asr x<last_multiplier>, x<last_multiplier>, #16
    movz x<hold_view4>, #593
    mul x<correction_lo>, x<last_multiplier>, x<hold_view4>
    asr x<correction_hi>, x<correction_lo>, #22
    adds x<fold_word6>, x<fold_word6>, x<correction_lo>, lsl #42
    adc x<fold_word7>, x<fold_word7>, x<correction_hi>
    movz x4, #48128, lsl #16
    movk x4, #65526, lsl #32
    movk x4, #65535, lsl #48
    and x4, x4, x<fold_word7>, asr #63
    lsr x3, x<fold_word7>, #63
    subs x<fold_word0>, x<fold_word0>, x3
    sbcs x<fold_word1>, x<fold_word1>, xzr
    stp x<fold_word0>, x<fold_word1>, [x0, #0] // @slothy:writes=[field_buffers]
    sbcs x<fold_word2>, x<fold_word2>, xzr
    sbcs x<fold_word3>, x<fold_word3>, xzr
    stp x<fold_word2>, x<fold_word3>, [x0, #16] // @slothy:writes=[field_buffers]
    sbcs x<fold_word4>, x<fold_word4>, xzr
    sbcs x<fold_word5>, x<fold_word5>, xzr
    stp x<fold_word4>, x<fold_word5>, [x0, #32] // @slothy:writes=[field_buffers]
    sbcs x<fold_word6>, x<fold_word6>, xzr
    sbc x<fold_word7>, x<fold_word7>, x4
    stp x<fold_word6>, x<fold_word7>, [x0, #48] // @slothy:writes=[field_buffers]
    umov x<fold_remainder>, v<paired_remainder>.d[1]
    umov x<fold_word0>, v<paired_word0>.d[1]
    umov x<fold_word1>, v<paired_word1>.d[1]
    umov x<fold_word2>, v<paired_word2>.d[1]
    umov x<fold_word3>, v<paired_word3>.d[1]
    umov x<fold_word4>, v<paired_word4>.d[1]
    umov x<fold_word5>, v<paired_word5>.d[1]
    umov x<fold_word6>, v<paired_word6>.d[1]
    umov x<fold_word7>, v<paired_word7>.d[1]
    asr x<last_multiplier>, x<fold_remainder>, #16
    mul x<correction_lo>, x<last_multiplier>, x<hold_view4>
    asr x<correction_hi>, x<correction_lo>, #22
    adds x<fold_word6>, x<fold_word6>, x<correction_lo>, lsl #42
    adc x<fold_word7>, x<fold_word7>, x<correction_hi>
    movz x4, #65535
    movk x4, #17407, lsl #16
    movk x4, #9, lsl #32
    and x4, x4, x<fold_word7>, asr #63
    asr x3, x<fold_word7>, #63
    adds x<remainder_carry>, x<fold_remainder>, x<fold_remainder>
    adcs x<fold_word0>, x<fold_word0>, x3
    adcs x<fold_word1>, x<fold_word1>, x3
    stp x<fold_word0>, x<fold_word1>, [x0, #64] // @slothy:writes=[field_buffers]
    adcs x<fold_word2>, x<fold_word2>, x3
    adcs x<fold_word3>, x<fold_word3>, x3
    stp x<fold_word2>, x<fold_word3>, [x0, #80] // @slothy:writes=[field_buffers]
    adcs x<fold_word4>, x<fold_word4>, x3
    adcs x<fold_word5>, x<fold_word5>, x3
    stp x<fold_word4>, x<fold_word5>, [x0, #96] // @slothy:writes=[field_buffers]
    adcs x<fold_word6>, x<fold_word6>, x3
    adc x<fold_word7>, x<fold_word7>, x4
    stp x<fold_word6>, x<fold_word7>, [x0, #112] // @slothy:writes=[field_buffers]
slothy_zone0_end:

    ldp x19, x20, [sp, #0]
    ldp x21, x22, [sp, #16]
    ldp x23, x24, [sp, #32]
    ldp d8, d9, [sp, #48]
    ldp d10, d11, [sp, #64]
    ldp d12, d13, [sp, #80]
    ldp d14, d15, [sp, #96]
    add sp, sp, #240
    ret
.size fe593t2p474m1_xp2a1_montsqr, .-fe593t2p474m1_xp2a1_montsqr
.section .note.GNU-stack,"",%progbits
