// @id: gf_sat64_633t2p308m1_fp2_montsqr__11
// @tags: sat64, fp2, montsqr, ucano-ucano, fixed-scratch, neon, fmov-pack, split-columns
// @parent: gf_sat64_633t2p308m1_fp2_montsqr__10
// @parent-recipe: neon-paired-output-fold-fp2-square-digits29-unbiased-output-madd-quotient-square-inputs-live-paired-quotient-packed-paired-rotations4-compact-tail3-block2
// @transform: acc/stripe/-1/all
// @note: Use independent widening sums in 1 long column and rejoin each pair modulo 2^64 before its first consumer.
// @sat64-frame: 144
// @sat64-save-d8-d15: yes
// @region-live-gprs: x3, x4

// ABI: x0 = out, x1 = a. Each buffer holds 10 little-endian words.
// Coefficients are canonical modulo 633*2^308-1.
// R is 2^320. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe633t2p308m1_xp2a1_montsqr
.type fe633t2p308m1_xp2a1_montsqr, %function
fe633t2p308m1_xp2a1_montsqr:
    sub sp, sp, #144
    stp d8, d9, [sp, #0]
    stp d10, d11, [sp, #16]
    stp d12, d13, [sp, #32]
    stp d14, d15, [sp, #48]

// Convolve and fold both components of the square in separate SIMD lanes.
slothy_zone0_begin:
    mvni v<square_real_mask>.4s, #224, lsl #24
    ldr q<square_real_raw0>, [x1, #0] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<square_real_raw0>.16b, v<square_real_raw0>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<square_real_raw0>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<square_real0>.16b, v<digits>.16b, v<square_real_mask>.16b
    ldr q<square_real_raw1>, [x1, #16] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<square_real_raw0>.16b, v<square_real_raw1>.16b, #14
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<square_real1>.16b, v<digits>.16b, v<square_real_mask>.16b
    ldp x<packed_tail_low>, x<packed_tail_high>, [x1, #24] // @slothy:reads=[field_buffers]
    extr x<packed_tail_aligned>, x<packed_tail_high>, x<packed_tail_low>, #40
    and x<packed_tail>, x<packed_tail_aligned>, #0x1fffffff
    ubfx x<packed_tail_second>, x<packed_tail_aligned>, #29, #29
    orr x<packed_tail>, x<packed_tail>, x<packed_tail_second>, lsl #32
    ubfx x<packed_tail_third>, x<packed_tail_high>, #34, #29
    fmov d<square_real2>, x<packed_tail>
    ins v<square_real2>.d[1], x<packed_tail_third>
    mvni v<square_imag_mask>.4s, #224, lsl #24
    ldr q<square_imag_raw0>, [x1, #40] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<square_imag_raw0>.16b, v<square_imag_raw0>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<square_imag_raw0>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<square_imag0>.16b, v<digits>.16b, v<square_imag_mask>.16b
    ldr q<square_imag_raw1>, [x1, #56] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<square_imag_raw0>.16b, v<square_imag_raw1>.16b, #14
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<square_imag1>.16b, v<digits>.16b, v<square_imag_mask>.16b
    ldp x<packed_tail_low>, x<packed_tail_high>, [x1, #64] // @slothy:reads=[field_buffers]
    extr x<packed_tail_aligned>, x<packed_tail_high>, x<packed_tail_low>, #40
    and x<packed_tail>, x<packed_tail_aligned>, #0x1fffffff
    ubfx x<packed_tail_second>, x<packed_tail_aligned>, #29, #29
    orr x<packed_tail>, x<packed_tail>, x<packed_tail_second>, lsl #32
    ubfx x<packed_tail_third>, x<packed_tail_high>, #34, #29
    fmov d<square_imag2>, x<packed_tail>
    ins v<square_imag2>.d[1], x<packed_tail_third>
    sub v<square_difference0>.4s, v<square_real0>.4s, v<square_imag0>.4s
    shl v<square_double0>.4s, v<square_real0>.4s, #1
    add v<square_sum0>.4s, v<square_real0>.4s, v<square_imag0>.4s
    sub v<square_difference1>.4s, v<square_real1>.4s, v<square_imag1>.4s
    shl v<square_double1>.4s, v<square_real1>.4s, #1
    add v<square_sum1>.4s, v<square_real1>.4s, v<square_imag1>.4s
    sub v<square_difference2>.4s, v<square_real2>.4s, v<square_imag2>.4s
    shl v<square_double2>.4s, v<square_real2>.4s, #1
    add v<square_sum2>.4s, v<square_real2>.4s, v<square_imag2>.4s
    movz x<paired_fold_factor>, #2532, lsl #16
    movz x<paired_fold_round>, #1
    dup v<paired_fold_factor>.4s, w<paired_fold_factor>
    movi v<paired_fold_round>.16b, #0
    ins v<paired_fold_round>.d[0], x<paired_fold_round>
    mvni v<paired_fold_mask>.4s, #224, lsl #24
    zip1 v<paired_left0>.4s, v<square_difference0>.4s, v<square_double0>.4s
    zip2 v<paired_left1>.4s, v<square_difference0>.4s, v<square_double0>.4s
    zip1 v<paired_left2>.4s, v<square_difference1>.4s, v<square_double1>.4s
    zip2 v<paired_left3>.4s, v<square_difference1>.4s, v<square_double1>.4s
    zip1 v<paired_left4>.4s, v<square_difference2>.4s, v<square_double2>.4s
    zip2 v<paired_left5>.4s, v<square_difference2>.4s, v<square_double2>.4s
    zip1 v<paired_right0>.4s, v<square_sum0>.4s, v<square_imag0>.4s
    zip2 v<paired_right1>.4s, v<square_sum0>.4s, v<square_imag0>.4s
    zip1 v<paired_right2>.4s, v<square_sum1>.4s, v<square_imag1>.4s
    zip2 v<paired_right3>.4s, v<square_sum1>.4s, v<square_imag1>.4s
    zip1 v<paired_right4>.4s, v<square_sum2>.4s, v<square_imag2>.4s
    zip2 v<paired_right5>.4s, v<square_sum2>.4s, v<square_imag2>.4s
    ext v<paired_rotated1>.16b, v<paired_right1>.16b, v<paired_right1>.16b, #8
    ext v<paired_rotated2>.16b, v<paired_right2>.16b, v<paired_right2>.16b, #8
    ext v<paired_rotated3>.16b, v<paired_right3>.16b, v<paired_right3>.16b, #8
    ext v<paired_rotated4>.16b, v<paired_right4>.16b, v<paired_right4>.16b, #8
    smull v<paired_column0>.2d, v<paired_left0>.2s, v<paired_right0>.2s
    ext v<paired_swap>.16b, v<paired_right0>.16b, v<paired_right0>.16b, #8
    smull2 v<paired_column1>.2d, v<paired_left0>.4s, v<paired_swap>.4s
    smlal v<paired_column1>.2d, v<paired_left0>.2s, v<paired_swap>.2s
    ssra v<paired_column1>.2d, v<paired_column0>.2d, #29
    uzp1 v<paired_digits>.4s, v<paired_column0>.4s, v<paired_column1>.4s
    and v<paired_digits>.16b, v<paired_digits>.16b, v<paired_fold_mask>.16b
    str q<paired_digits>, [sp, #64] // @slothy:writes=[scratch_word8,scratch_word9]
    smull v<paired_column0>.2d, v<paired_left1>.2s, v<paired_right0>.2s
    smlal2 v<paired_column0>.2d, v<paired_left0>.4s, v<paired_right0>.4s
    smlal v<paired_column0>.2d, v<paired_left0>.2s, v<paired_right1>.2s
    ssra v<paired_column0>.2d, v<paired_column1>.2d, #29
    ext v<paired_swap>.16b, v<paired_right0>.16b, v<paired_right0>.16b, #8
    smull2 v<paired_column1>.2d, v<paired_left1>.4s, v<paired_swap>.4s
    smlal v<paired_column1>.2d, v<paired_left1>.2s, v<paired_swap>.2s
    smlal2 v<paired_column1>.2d, v<paired_left0>.4s, v<paired_rotated1>.4s
    smlal v<paired_column1>.2d, v<paired_left0>.2s, v<paired_rotated1>.2s
    ssra v<paired_column1>.2d, v<paired_column0>.2d, #29
    uzp1 v<paired_digits>.4s, v<paired_column0>.4s, v<paired_column1>.4s
    and v<paired_digits>.16b, v<paired_digits>.16b, v<paired_fold_mask>.16b
    str q<paired_digits>, [sp, #80] // @slothy:writes=[scratch_word10,scratch_word11]
    smull v<paired_column0>.2d, v<paired_left2>.2s, v<paired_right0>.2s
    smlal2 v<paired_column0>.2d, v<paired_left1>.4s, v<paired_right0>.4s
    smlal v<paired_column0>.2d, v<paired_left1>.2s, v<paired_right1>.2s
    smlal2 v<paired_column0>.2d, v<paired_left0>.4s, v<paired_right1>.4s
    smlal v<paired_column0>.2d, v<paired_left0>.2s, v<paired_right2>.2s
    ssra v<paired_column0>.2d, v<paired_column1>.2d, #29
    ext v<paired_swap>.16b, v<paired_right0>.16b, v<paired_right0>.16b, #8
    smull2 v<paired_column1>.2d, v<paired_left2>.4s, v<paired_swap>.4s
    smlal v<paired_column1>.2d, v<paired_left2>.2s, v<paired_swap>.2s
    smlal2 v<paired_column1>.2d, v<paired_left1>.4s, v<paired_rotated1>.4s
    smlal v<paired_column1>.2d, v<paired_left1>.2s, v<paired_rotated1>.2s
    smlal2 v<paired_column1>.2d, v<paired_left0>.4s, v<paired_rotated2>.4s
    smlal v<paired_column1>.2d, v<paired_left0>.2s, v<paired_rotated2>.2s
    ssra v<paired_column1>.2d, v<paired_column0>.2d, #29
    uzp1 v<paired_digits>.4s, v<paired_column0>.4s, v<paired_column1>.4s
    and v<paired_digits>.16b, v<paired_digits>.16b, v<paired_fold_mask>.16b
    str q<paired_digits>, [sp, #96] // @slothy:writes=[scratch_word12,scratch_word13]
    smull v<paired_column0>.2d, v<paired_left3>.2s, v<paired_right0>.2s
    smlal2 v<paired_column0>.2d, v<paired_left2>.4s, v<paired_right0>.4s
    smlal v<paired_column0>.2d, v<paired_left2>.2s, v<paired_right1>.2s
    smlal2 v<paired_column0>.2d, v<paired_left1>.4s, v<paired_right1>.4s
    smlal v<paired_column0>.2d, v<paired_left1>.2s, v<paired_right2>.2s
    smlal2 v<paired_column0>.2d, v<paired_left0>.4s, v<paired_right2>.4s
    smlal v<paired_column0>.2d, v<paired_left0>.2s, v<paired_right3>.2s
    ssra v<paired_column0>.2d, v<paired_column1>.2d, #29
    ext v<paired_swap>.16b, v<paired_right0>.16b, v<paired_right0>.16b, #8
    smull2 v<paired_column1>.2d, v<paired_left3>.4s, v<paired_swap>.4s
    smlal v<paired_column1>.2d, v<paired_left3>.2s, v<paired_swap>.2s
    smlal2 v<paired_column1>.2d, v<paired_left2>.4s, v<paired_rotated1>.4s
    smlal v<paired_column1>.2d, v<paired_left2>.2s, v<paired_rotated1>.2s
    smlal2 v<paired_column1>.2d, v<paired_left1>.4s, v<paired_rotated2>.4s
    smlal v<paired_column1>.2d, v<paired_left1>.2s, v<paired_rotated2>.2s
    smlal2 v<paired_column1>.2d, v<paired_left0>.4s, v<paired_rotated3>.4s
    smlal v<paired_column1>.2d, v<paired_left0>.2s, v<paired_rotated3>.2s
    ssra v<paired_column1>.2d, v<paired_column0>.2d, #29
    uzp1 v<paired_digits>.4s, v<paired_column0>.4s, v<paired_column1>.4s
    and v<paired_digits>.16b, v<paired_digits>.16b, v<paired_fold_mask>.16b
    str q<paired_digits>, [sp, #112] // @slothy:writes=[scratch_word14,scratch_word15]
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
    ext v<paired_swap>.16b, v<paired_right0>.16b, v<paired_right0>.16b, #8
    smull2 v<paired_column1>.2d, v<paired_left4>.4s, v<paired_swap>.4s
    smlal v<paired_column1>.2d, v<paired_left4>.2s, v<paired_swap>.2s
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
    and v<paired_digits>.16b, v<paired_digits>.16b, v<paired_fold_mask>.16b
    str q<paired_digits>, [sp, #128] // @slothy:writes=[scratch_word16,scratch_word17]
    ldr q<paired_lower>, [sp, #64] // @slothy:reads=[scratch_word8,scratch_word9]
    smull v<paired_column0>.2d, v<paired_left5>.2s, v<paired_right0>.2s
    smull2 v<partial_lane1>.2d, v<paired_left4>.4s, v<paired_right0>.4s
    smlal v<paired_column0>.2d, v<paired_left4>.2s, v<paired_right1>.2s
    smlal2 v<partial_lane1>.2d, v<paired_left3>.4s, v<paired_right1>.4s
    smlal v<paired_column0>.2d, v<paired_left3>.2s, v<paired_right2>.2s
    smlal2 v<partial_lane1>.2d, v<paired_left2>.4s, v<paired_right2>.4s
    smlal v<paired_column0>.2d, v<paired_left2>.2s, v<paired_right3>.2s
    smlal2 v<partial_lane1>.2d, v<paired_left1>.4s, v<paired_right3>.4s
    smlal v<paired_column0>.2d, v<paired_left1>.2s, v<paired_right4>.2s
    smlal2 v<partial_lane1>.2d, v<paired_left0>.4s, v<paired_right4>.4s
    smlal v<paired_column0>.2d, v<paired_left0>.2s, v<paired_right5>.2s
    smlal v<partial_lane1>.2d, v<paired_lower>.2s, v<paired_fold_factor>.2s
    add v<paired_column0>.2d, v<paired_column0>.2d, v<partial_lane1>.2d
    ssra v<paired_column0>.2d, v<paired_column1>.2d, #29
    shl v<paired_remainder>.2d, v<paired_column0>.2d, #34
    ext v<paired_swap>.16b, v<paired_right0>.16b, v<paired_right0>.16b, #8
    smull v<paired_column1>.2d, v<paired_left5>.2s, v<paired_swap>.2s
    smlal2 v<paired_column1>.2d, v<paired_left4>.4s, v<paired_rotated1>.4s
    smlal v<paired_column1>.2d, v<paired_left4>.2s, v<paired_rotated1>.2s
    smlal2 v<paired_column1>.2d, v<paired_left3>.4s, v<paired_rotated2>.4s
    smlal v<paired_column1>.2d, v<paired_left3>.2s, v<paired_rotated2>.2s
    smlal2 v<paired_column1>.2d, v<paired_left2>.4s, v<paired_rotated3>.4s
    smlal v<paired_column1>.2d, v<paired_left2>.2s, v<paired_rotated3>.2s
    smlal2 v<paired_column1>.2d, v<paired_left1>.4s, v<paired_rotated4>.4s
    smlal v<paired_column1>.2d, v<paired_left1>.2s, v<paired_rotated4>.2s
    ext v<paired_swap>.16b, v<paired_right5>.16b, v<paired_right5>.16b, #8
    smlal2 v<paired_column1>.2d, v<paired_left0>.4s, v<paired_swap>.4s
    smlal2 v<paired_column1>.2d, v<paired_lower>.4s, v<paired_fold_factor>.4s
    add v<paired_column1>.2d, v<paired_column1>.2d, v<paired_fold_round>.2d
    ssra v<paired_column1>.2d, v<paired_column0>.2d, #29
    sli v<paired_remainder>.2d, v<paired_column1>.2d, #63
    ushr v<paired_quotient_head>.2d, v<paired_column1>.2d, #1
    orr v<paired_word0>.16b, v<paired_quotient_head>.16b, v<paired_quotient_head>.16b
    ldr q<paired_lower>, [sp, #80] // @slothy:reads=[scratch_word10,scratch_word11]
    smull v<paired_column0>.2d, v<paired_left5>.2s, v<paired_right1>.2s
    smlal2 v<paired_column0>.2d, v<paired_left4>.4s, v<paired_right1>.4s
    smlal v<paired_column0>.2d, v<paired_left4>.2s, v<paired_right2>.2s
    smlal2 v<paired_column0>.2d, v<paired_left3>.4s, v<paired_right2>.4s
    smlal v<paired_column0>.2d, v<paired_left3>.2s, v<paired_right3>.2s
    smlal2 v<paired_column0>.2d, v<paired_left2>.4s, v<paired_right3>.4s
    smlal v<paired_column0>.2d, v<paired_left2>.2s, v<paired_right4>.2s
    smlal2 v<paired_column0>.2d, v<paired_left1>.4s, v<paired_right4>.4s
    smlal v<paired_column0>.2d, v<paired_left1>.2s, v<paired_right5>.2s
    smlal v<paired_column0>.2d, v<paired_lower>.2s, v<paired_fold_factor>.2s
    ssra v<paired_column0>.2d, v<paired_column1>.2d, #29
    sli v<paired_word0>.2d, v<paired_column0>.2d, #28
    smull v<paired_column1>.2d, v<paired_left5>.2s, v<paired_rotated1>.2s
    smlal2 v<paired_column1>.2d, v<paired_left4>.4s, v<paired_rotated2>.4s
    smlal v<paired_column1>.2d, v<paired_left4>.2s, v<paired_rotated2>.2s
    smlal2 v<paired_column1>.2d, v<paired_left3>.4s, v<paired_rotated3>.4s
    smlal v<paired_column1>.2d, v<paired_left3>.2s, v<paired_rotated3>.2s
    smlal2 v<paired_column1>.2d, v<paired_left2>.4s, v<paired_rotated4>.4s
    smlal v<paired_column1>.2d, v<paired_left2>.2s, v<paired_rotated4>.2s
    ext v<paired_swap>.16b, v<paired_right5>.16b, v<paired_right5>.16b, #8
    smlal2 v<paired_column1>.2d, v<paired_left1>.4s, v<paired_swap>.4s
    smlal2 v<paired_column1>.2d, v<paired_lower>.4s, v<paired_fold_factor>.4s
    ssra v<paired_column1>.2d, v<paired_column0>.2d, #29
    sli v<paired_word0>.2d, v<paired_column1>.2d, #57
    ushr v<paired_word1>.2d, v<paired_column1>.2d, #7
    ldr q<paired_lower>, [sp, #96] // @slothy:reads=[scratch_word12,scratch_word13]
    smull v<paired_column0>.2d, v<paired_left5>.2s, v<paired_right2>.2s
    smlal2 v<paired_column0>.2d, v<paired_left4>.4s, v<paired_right2>.4s
    smlal v<paired_column0>.2d, v<paired_left4>.2s, v<paired_right3>.2s
    smlal2 v<paired_column0>.2d, v<paired_left3>.4s, v<paired_right3>.4s
    smlal v<paired_column0>.2d, v<paired_left3>.2s, v<paired_right4>.2s
    smlal2 v<paired_column0>.2d, v<paired_left2>.4s, v<paired_right4>.4s
    smlal v<paired_column0>.2d, v<paired_left2>.2s, v<paired_right5>.2s
    smlal v<paired_column0>.2d, v<paired_lower>.2s, v<paired_fold_factor>.2s
    ssra v<paired_column0>.2d, v<paired_column1>.2d, #29
    sli v<paired_word1>.2d, v<paired_column0>.2d, #22
    smull v<paired_column1>.2d, v<paired_left5>.2s, v<paired_rotated2>.2s
    smlal2 v<paired_column1>.2d, v<paired_left4>.4s, v<paired_rotated3>.4s
    smlal v<paired_column1>.2d, v<paired_left4>.2s, v<paired_rotated3>.2s
    smlal2 v<paired_column1>.2d, v<paired_left3>.4s, v<paired_rotated4>.4s
    smlal v<paired_column1>.2d, v<paired_left3>.2s, v<paired_rotated4>.2s
    ext v<paired_swap>.16b, v<paired_right5>.16b, v<paired_right5>.16b, #8
    smlal2 v<paired_column1>.2d, v<paired_left2>.4s, v<paired_swap>.4s
    smlal2 v<paired_column1>.2d, v<paired_lower>.4s, v<paired_fold_factor>.4s
    ssra v<paired_column1>.2d, v<paired_column0>.2d, #29
    sli v<paired_word1>.2d, v<paired_column1>.2d, #51
    ushr v<paired_word2>.2d, v<paired_column1>.2d, #13
    ldr q<paired_lower>, [sp, #112] // @slothy:reads=[scratch_word14,scratch_word15]
    smull v<paired_column0>.2d, v<paired_left5>.2s, v<paired_right3>.2s
    smlal2 v<paired_column0>.2d, v<paired_left4>.4s, v<paired_right3>.4s
    smlal v<paired_column0>.2d, v<paired_left4>.2s, v<paired_right4>.2s
    smlal2 v<paired_column0>.2d, v<paired_left3>.4s, v<paired_right4>.4s
    smlal v<paired_column0>.2d, v<paired_left3>.2s, v<paired_right5>.2s
    smlal v<paired_column0>.2d, v<paired_lower>.2s, v<paired_fold_factor>.2s
    ssra v<paired_column0>.2d, v<paired_column1>.2d, #29
    sli v<paired_word2>.2d, v<paired_column0>.2d, #16
    smull v<paired_column1>.2d, v<paired_left5>.2s, v<paired_rotated3>.2s
    smlal2 v<paired_column1>.2d, v<paired_left4>.4s, v<paired_rotated4>.4s
    smlal v<paired_column1>.2d, v<paired_left4>.2s, v<paired_rotated4>.2s
    ext v<paired_swap>.16b, v<paired_right5>.16b, v<paired_right5>.16b, #8
    smlal2 v<paired_column1>.2d, v<paired_left3>.4s, v<paired_swap>.4s
    smlal2 v<paired_column1>.2d, v<paired_lower>.4s, v<paired_fold_factor>.4s
    ssra v<paired_column1>.2d, v<paired_column0>.2d, #29
    sli v<paired_word2>.2d, v<paired_column1>.2d, #45
    ushr v<paired_word3>.2d, v<paired_column1>.2d, #19
    ldr q<paired_lower>, [sp, #128] // @slothy:reads=[scratch_word16,scratch_word17]
    smull v<paired_column0>.2d, v<paired_left5>.2s, v<paired_right4>.2s
    smlal2 v<paired_column0>.2d, v<paired_left4>.4s, v<paired_right4>.4s
    smlal v<paired_column0>.2d, v<paired_left4>.2s, v<paired_right5>.2s
    smlal v<paired_column0>.2d, v<paired_lower>.2s, v<paired_fold_factor>.2s
    ssra v<paired_column0>.2d, v<paired_column1>.2d, #29
    sli v<paired_word3>.2d, v<paired_column0>.2d, #10
    smull v<paired_column1>.2d, v<paired_left5>.2s, v<paired_rotated4>.2s
    ext v<paired_swap>.16b, v<paired_right5>.16b, v<paired_right5>.16b, #8
    smlal2 v<paired_column1>.2d, v<paired_left4>.4s, v<paired_swap>.4s
    smlal2 v<paired_column1>.2d, v<paired_lower>.4s, v<paired_fold_factor>.4s
    ssra v<paired_column1>.2d, v<paired_column0>.2d, #29
    sli v<paired_word3>.2d, v<paired_column1>.2d, #39
    ushr v<paired_word4>.2d, v<paired_column1>.2d, #25
    smull v<paired_column0>.2d, v<paired_left5>.2s, v<paired_right5>.2s
    ssra v<paired_column0>.2d, v<paired_column1>.2d, #29
    sli v<paired_word4>.2d, v<paired_column0>.2d, #4
    umov x<fold_remainder>, v<paired_remainder>.d[0]
    umov x<fold_word0>, v<paired_word0>.d[0]
    umov x<fold_word1>, v<paired_word1>.d[0]
    umov x<fold_word2>, v<paired_word2>.d[0]
    umov x<fold_word3>, v<paired_word3>.d[0]
    umov x<fold_word4>, v<paired_word4>.d[0]
    eor x<last_multiplier>, x<fold_remainder>, #0x8000000000000000
    asr x<last_multiplier>, x<last_multiplier>, #34
    movz x<quotient_factor>, #40512, lsl #16
    madd x<fold_word4>, x<last_multiplier>, x<quotient_factor>, x<fold_word4>
    movz x4, #55408, lsl #48
    and x4, x4, x<fold_word4>, asr #63
    lsr x3, x<fold_word4>, #63
    subs x<fold_word0>, x<fold_word0>, x3
    sbcs x<fold_word1>, x<fold_word1>, xzr
    stp x<fold_word0>, x<fold_word1>, [x0, #0] // @slothy:writes=[field_buffers]
    sbcs x<fold_word2>, x<fold_word2>, xzr
    sbcs x<fold_word3>, x<fold_word3>, xzr
    stp x<fold_word2>, x<fold_word3>, [x0, #16] // @slothy:writes=[field_buffers]
    sbc x<fold_word4>, x<fold_word4>, x4
    str x<fold_word4>, [x0, #32] // @slothy:writes=[field_buffers]
    umov x<fold_remainder>, v<paired_remainder>.d[1]
    umov x<fold_word0>, v<paired_word0>.d[1]
    umov x<fold_word1>, v<paired_word1>.d[1]
    umov x<fold_word2>, v<paired_word2>.d[1]
    umov x<fold_word3>, v<paired_word3>.d[1]
    umov x<fold_word4>, v<paired_word4>.d[1]
    asr x<last_multiplier>, x<fold_remainder>, #34
    movz x<quotient_factor>, #40512, lsl #16
    madd x<fold_word4>, x<last_multiplier>, x<quotient_factor>, x<fold_word4>
    movz x4, #65535
    movk x4, #65535, lsl #16
    movk x4, #65535, lsl #32
    movk x4, #10127, lsl #48
    and x4, x4, x<fold_word4>, asr #63
    asr x3, x<fold_word4>, #63
    adds x<remainder_carry>, x<fold_remainder>, x<fold_remainder>
    adcs x<fold_word0>, x<fold_word0>, x3
    adcs x<fold_word1>, x<fold_word1>, x3
    stp x<fold_word0>, x<fold_word1>, [x0, #40] // @slothy:writes=[field_buffers]
    adcs x<fold_word2>, x<fold_word2>, x3
    adcs x<fold_word3>, x<fold_word3>, x3
    stp x<fold_word2>, x<fold_word3>, [x0, #56] // @slothy:writes=[field_buffers]
    adc x<fold_word4>, x<fold_word4>, x4
    str x<fold_word4>, [x0, #72] // @slothy:writes=[field_buffers]
slothy_zone0_end:

    ldp d8, d9, [sp, #0]
    ldp d10, d11, [sp, #16]
    ldp d12, d13, [sp, #32]
    ldp d14, d15, [sp, #48]
    add sp, sp, #144
    ret
.size fe633t2p308m1_xp2a1_montsqr, .-fe633t2p308m1_xp2a1_montsqr
.section .note.GNU-stack,"",%progbits
