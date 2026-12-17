// @id: gf_sat64_41t2p758m1_fp_montmul__6
// @tags: sat64, fp, montmul, ucano-ucano, fixed-scratch, neon, fmov-pack
// @parent: gf_sat64_41t2p758m1_fp_montmul__5
// @sat64-recipe: neon-direct-tail-quotient-uncarried-column-fold-digits29-pair-windows-block2
// @note: Keep the folded product and the quotient in registers.
// @sat64-frame: 320
// @sat64-save-x19-x24: yes
// @sat64-save-d8-d15: yes
// @region-live-gprs: x3, x4

// ABI: x0 = out, x1 = a, x2 = b. Each buffer holds 12 little-endian words.
// Coefficients are canonical modulo 41*2^758-1.
// R is 2^768. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe41t2p758m1_montmul
.type fe41t2p758m1_montmul, %function
fe41t2p758m1_montmul:
    sub sp, sp, #320
    stp x19, x20, [sp, #0]
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp d8, d9, [sp, #48]
    stp d10, d11, [sp, #64]
    stp d12, d13, [sp, #80]
    stp d14, d15, [sp, #96]

// Fold, cancel the small power of two, and canonicalize the resident quotient.
slothy_zone0_begin:
    mvni v<neon_left_mask>.4s, #224, lsl #24
    ldr d<digit_pair_low>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x1, #7] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #2
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_left0>.16b, v<digits>.16b, v<neon_left_mask>.16b
    ldr d<digit_pair_low>, [x1, #14] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x1, #21] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_low>.2d, v<digit_pair_low>.2d, #4
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #6
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_left1>.16b, v<digits>.16b, v<neon_left_mask>.16b
    ldr d<digit_pair_low>, [x1, #29] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x1, #36] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #2
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_left2>.16b, v<digits>.16b, v<neon_left_mask>.16b
    ldr d<digit_pair_low>, [x1, #43] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x1, #50] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_low>.2d, v<digit_pair_low>.2d, #4
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #6
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_left3>.16b, v<digits>.16b, v<neon_left_mask>.16b
    ldr d<digit_pair_low>, [x1, #58] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x1, #65] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #2
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_left4>.16b, v<digits>.16b, v<neon_left_mask>.16b
    ldr d<digit_pair_low>, [x1, #72] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x1, #79] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_low>.2d, v<digit_pair_low>.2d, #4
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #6
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_left5>.16b, v<digits>.16b, v<neon_left_mask>.16b
    ldr q<neon_left_raw5>, [x1, #80] // @slothy:reads=[field_buffers]
    movi v<neon_left_zero>.16b, #0
    ext v<group_data>.16b, v<neon_left_raw5>.16b, v<neon_left_zero>.16b, #7
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_left6>.16b, v<digits>.16b, v<neon_left_mask>.16b
    mvni v<neon_right_mask>.4s, #224, lsl #24
    ldr d<digit_pair_low>, [x2, #0] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x2, #7] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #2
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_right0>.16b, v<digits>.16b, v<neon_right_mask>.16b
    ldr d<digit_pair_low>, [x2, #14] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x2, #21] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_low>.2d, v<digit_pair_low>.2d, #4
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #6
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_right1>.16b, v<digits>.16b, v<neon_right_mask>.16b
    ldr d<digit_pair_low>, [x2, #29] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x2, #36] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #2
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_right2>.16b, v<digits>.16b, v<neon_right_mask>.16b
    ldr d<digit_pair_low>, [x2, #43] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x2, #50] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_low>.2d, v<digit_pair_low>.2d, #4
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #6
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_right3>.16b, v<digits>.16b, v<neon_right_mask>.16b
    ldr d<digit_pair_low>, [x2, #58] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x2, #65] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #2
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_right4>.16b, v<digits>.16b, v<neon_right_mask>.16b
    ldr d<digit_pair_low>, [x2, #72] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x2, #79] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_low>.2d, v<digit_pair_low>.2d, #4
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #6
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_right5>.16b, v<digits>.16b, v<neon_right_mask>.16b
    ldr q<neon_right_raw5>, [x2, #80] // @slothy:reads=[field_buffers]
    movi v<neon_right_zero>.16b, #0
    ext v<group_data>.16b, v<neon_right_raw5>.16b, v<neon_right_zero>.16b, #7
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_right6>.16b, v<digits>.16b, v<neon_right_mask>.16b
    movi v<neon_zero>.16b, #0
    ext v<neon_first>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    ext v<neon_shift0>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    ext v<neon_shift1>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    ext v<neon_shift2>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    ext v<neon_shift3>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    ext v<neon_shift4>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    ext v<neon_shift5>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    ext v<neon_shift6>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    movz x<fold_scalar_factor>, #656
    dup v<fold_factor>.2s, w<fold_scalar_factor>
    movz x<fold_high_factor>, #5248
    dup v<fold_high_factor>.2s, w<fold_high_factor>
    umull v<blocked_coeff0>.2d, v<neon_left0>.2s, v<neon_right0>.s[0]
    umlal v<blocked_coeff0>.2d, v<neon_first>.2s, v<neon_right0>.s[1]
    umull2 v<blocked_coeff1>.2d, v<neon_left0>.4s, v<neon_right0>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift0>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left0>.2s, v<neon_right0>.s[2]
    umlal v<blocked_coeff1>.2d, v<neon_first>.2s, v<neon_right0>.s[3]
    str q<blocked_coeff0>, [sp, #112] // @slothy:writes=[scratch_word14,scratch_word15]
    str q<blocked_coeff1>, [sp, #128] // @slothy:writes=[scratch_word16,scratch_word17]
    umull v<blocked_coeff0>.2d, v<neon_left1>.2s, v<neon_right0>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift0>.4s, v<neon_right0>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left0>.4s, v<neon_right0>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift0>.2s, v<neon_right0>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left0>.2s, v<neon_right1>.s[0]
    umlal v<blocked_coeff0>.2d, v<neon_first>.2s, v<neon_right1>.s[1]
    umull2 v<blocked_coeff1>.2d, v<neon_left1>.4s, v<neon_right0>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift1>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left1>.2s, v<neon_right0>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift0>.4s, v<neon_right0>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left0>.4s, v<neon_right1>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift0>.2s, v<neon_right1>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left0>.2s, v<neon_right1>.s[2]
    umlal v<blocked_coeff1>.2d, v<neon_first>.2s, v<neon_right1>.s[3]
    str q<blocked_coeff0>, [sp, #144] // @slothy:writes=[scratch_word18,scratch_word19]
    str q<blocked_coeff1>, [sp, #160] // @slothy:writes=[scratch_word20,scratch_word21]
    umull v<blocked_coeff0>.2d, v<neon_left2>.2s, v<neon_right0>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift1>.4s, v<neon_right0>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left1>.4s, v<neon_right0>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift1>.2s, v<neon_right0>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left1>.2s, v<neon_right1>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift0>.4s, v<neon_right1>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left0>.4s, v<neon_right1>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift0>.2s, v<neon_right1>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left0>.2s, v<neon_right2>.s[0]
    umlal v<blocked_coeff0>.2d, v<neon_first>.2s, v<neon_right2>.s[1]
    umull2 v<blocked_coeff1>.2d, v<neon_left2>.4s, v<neon_right0>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift2>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left2>.2s, v<neon_right0>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift1>.4s, v<neon_right0>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left1>.4s, v<neon_right1>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift1>.2s, v<neon_right1>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left1>.2s, v<neon_right1>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift0>.4s, v<neon_right1>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left0>.4s, v<neon_right2>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift0>.2s, v<neon_right2>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left0>.2s, v<neon_right2>.s[2]
    umlal v<blocked_coeff1>.2d, v<neon_first>.2s, v<neon_right2>.s[3]
    str q<blocked_coeff0>, [sp, #176] // @slothy:writes=[scratch_word22,scratch_word23]
    str q<blocked_coeff1>, [sp, #192] // @slothy:writes=[scratch_word24,scratch_word25]
    umull v<blocked_coeff0>.2d, v<neon_left3>.2s, v<neon_right0>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift2>.4s, v<neon_right0>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left2>.4s, v<neon_right0>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift2>.2s, v<neon_right0>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left2>.2s, v<neon_right1>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift1>.4s, v<neon_right1>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left1>.4s, v<neon_right1>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift1>.2s, v<neon_right1>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left1>.2s, v<neon_right2>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift0>.4s, v<neon_right2>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left0>.4s, v<neon_right2>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift0>.2s, v<neon_right2>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left0>.2s, v<neon_right3>.s[0]
    umlal v<blocked_coeff0>.2d, v<neon_first>.2s, v<neon_right3>.s[1]
    umull2 v<blocked_coeff1>.2d, v<neon_left3>.4s, v<neon_right0>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift3>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left3>.2s, v<neon_right0>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift2>.4s, v<neon_right0>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left2>.4s, v<neon_right1>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift2>.2s, v<neon_right1>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left2>.2s, v<neon_right1>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift1>.4s, v<neon_right1>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left1>.4s, v<neon_right2>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift1>.2s, v<neon_right2>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left1>.2s, v<neon_right2>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift0>.4s, v<neon_right2>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left0>.4s, v<neon_right3>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift0>.2s, v<neon_right3>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left0>.2s, v<neon_right3>.s[2]
    umlal v<blocked_coeff1>.2d, v<neon_first>.2s, v<neon_right3>.s[3]
    str q<blocked_coeff0>, [sp, #208] // @slothy:writes=[scratch_word26,scratch_word27]
    str q<blocked_coeff1>, [sp, #224] // @slothy:writes=[scratch_word28,scratch_word29]
    umull v<blocked_coeff0>.2d, v<neon_left4>.2s, v<neon_right0>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift3>.4s, v<neon_right0>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left3>.4s, v<neon_right0>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift3>.2s, v<neon_right0>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left3>.2s, v<neon_right1>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift2>.4s, v<neon_right1>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left2>.4s, v<neon_right1>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift2>.2s, v<neon_right1>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left2>.2s, v<neon_right2>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift1>.4s, v<neon_right2>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left1>.4s, v<neon_right2>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift1>.2s, v<neon_right2>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left1>.2s, v<neon_right3>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift0>.4s, v<neon_right3>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left0>.4s, v<neon_right3>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift0>.2s, v<neon_right3>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left0>.2s, v<neon_right4>.s[0]
    umlal v<blocked_coeff0>.2d, v<neon_first>.2s, v<neon_right4>.s[1]
    umull2 v<blocked_coeff1>.2d, v<neon_left4>.4s, v<neon_right0>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift4>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left4>.2s, v<neon_right0>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift3>.4s, v<neon_right0>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left3>.4s, v<neon_right1>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift3>.2s, v<neon_right1>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left3>.2s, v<neon_right1>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift2>.4s, v<neon_right1>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left2>.4s, v<neon_right2>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift2>.2s, v<neon_right2>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left2>.2s, v<neon_right2>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift1>.4s, v<neon_right2>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left1>.4s, v<neon_right3>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift1>.2s, v<neon_right3>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left1>.2s, v<neon_right3>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift0>.4s, v<neon_right3>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left0>.4s, v<neon_right4>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift0>.2s, v<neon_right4>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left0>.2s, v<neon_right4>.s[2]
    umlal v<blocked_coeff1>.2d, v<neon_first>.2s, v<neon_right4>.s[3]
    str q<blocked_coeff0>, [sp, #240] // @slothy:writes=[scratch_word30,scratch_word31]
    str q<blocked_coeff1>, [sp, #256] // @slothy:writes=[scratch_word32,scratch_word33]
    umull v<blocked_coeff0>.2d, v<neon_left5>.2s, v<neon_right0>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift4>.4s, v<neon_right0>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left4>.4s, v<neon_right0>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift4>.2s, v<neon_right0>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left4>.2s, v<neon_right1>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift3>.4s, v<neon_right1>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left3>.4s, v<neon_right1>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift3>.2s, v<neon_right1>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left3>.2s, v<neon_right2>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift2>.4s, v<neon_right2>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left2>.4s, v<neon_right2>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift2>.2s, v<neon_right2>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left2>.2s, v<neon_right3>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift1>.4s, v<neon_right3>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left1>.4s, v<neon_right3>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift1>.2s, v<neon_right3>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left1>.2s, v<neon_right4>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift0>.4s, v<neon_right4>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left0>.4s, v<neon_right4>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift0>.2s, v<neon_right4>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left0>.2s, v<neon_right5>.s[0]
    umlal v<blocked_coeff0>.2d, v<neon_first>.2s, v<neon_right5>.s[1]
    umull2 v<blocked_coeff1>.2d, v<neon_left5>.4s, v<neon_right0>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift5>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left5>.2s, v<neon_right0>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift4>.4s, v<neon_right0>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left4>.4s, v<neon_right1>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift4>.2s, v<neon_right1>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left4>.2s, v<neon_right1>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift3>.4s, v<neon_right1>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left3>.4s, v<neon_right2>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift3>.2s, v<neon_right2>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left3>.2s, v<neon_right2>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift2>.4s, v<neon_right2>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left2>.4s, v<neon_right3>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift2>.2s, v<neon_right3>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left2>.2s, v<neon_right3>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift1>.4s, v<neon_right3>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left1>.4s, v<neon_right4>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift1>.2s, v<neon_right4>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left1>.2s, v<neon_right4>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift0>.4s, v<neon_right4>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left0>.4s, v<neon_right5>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift0>.2s, v<neon_right5>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left0>.2s, v<neon_right5>.s[2]
    umlal v<blocked_coeff1>.2d, v<neon_first>.2s, v<neon_right5>.s[3]
    str q<blocked_coeff0>, [sp, #272] // @slothy:writes=[scratch_word34,scratch_word35]
    str q<blocked_coeff1>, [sp, #288] // @slothy:writes=[scratch_word36,scratch_word37]
    umull v<blocked_coeff0>.2d, v<neon_left6>.2s, v<neon_right0>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift5>.4s, v<neon_right0>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left5>.4s, v<neon_right0>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift5>.2s, v<neon_right0>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left5>.2s, v<neon_right1>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift4>.4s, v<neon_right1>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left4>.4s, v<neon_right1>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift4>.2s, v<neon_right1>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left4>.2s, v<neon_right2>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift3>.4s, v<neon_right2>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left3>.4s, v<neon_right2>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift3>.2s, v<neon_right2>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left3>.2s, v<neon_right3>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift2>.4s, v<neon_right3>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left2>.4s, v<neon_right3>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift2>.2s, v<neon_right3>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left2>.2s, v<neon_right4>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift1>.4s, v<neon_right4>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left1>.4s, v<neon_right4>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift1>.2s, v<neon_right4>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left1>.2s, v<neon_right5>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift0>.4s, v<neon_right5>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left0>.4s, v<neon_right5>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift0>.2s, v<neon_right5>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left0>.2s, v<neon_right6>.s[0]
    umlal v<blocked_coeff0>.2d, v<neon_first>.2s, v<neon_right6>.s[1]
    umull2 v<blocked_coeff1>.2d, v<neon_left6>.4s, v<neon_right0>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift6>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left6>.2s, v<neon_right0>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift5>.4s, v<neon_right0>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left5>.4s, v<neon_right1>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift5>.2s, v<neon_right1>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left5>.2s, v<neon_right1>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift4>.4s, v<neon_right1>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left4>.4s, v<neon_right2>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift4>.2s, v<neon_right2>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left4>.2s, v<neon_right2>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift3>.4s, v<neon_right2>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left3>.4s, v<neon_right3>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift3>.2s, v<neon_right3>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left3>.2s, v<neon_right3>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift2>.4s, v<neon_right3>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left2>.4s, v<neon_right4>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift2>.2s, v<neon_right4>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left2>.2s, v<neon_right4>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift1>.4s, v<neon_right4>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left1>.4s, v<neon_right5>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift1>.2s, v<neon_right5>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left1>.2s, v<neon_right5>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift0>.4s, v<neon_right5>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left0>.4s, v<neon_right6>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift0>.2s, v<neon_right6>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left0>.2s, v<neon_right6>.s[2]
    str q<blocked_coeff0>, [sp, #304] // @slothy:writes=[scratch_word38,scratch_word39]
    umov x<fold_edge>, v<blocked_coeff0>.d[1]
    lsr x<fold_edge>, x<fold_edge>, #32
    lsl x<fold_carry>, x<fold_edge>, #3
    movi v<fold_raw1>.16b, #0
    ldr q<fold_raw0>, [sp, #112] // @slothy:reads=[scratch_word14,scratch_word15]
    ext v<fold_high>.16b, v<fold_raw1>.16b, v<fold_raw0>.16b, #12
    uzp1 v<fold_low>.4s, v<fold_raw0>.4s, v<fold_raw0>.4s
    uzp1 v<fold_high>.4s, v<fold_high>.4s, v<fold_high>.4s
    umlal v<blocked_coeff1>.2d, v<fold_low>.2s, v<fold_factor>.2s
    umlal v<blocked_coeff1>.2d, v<fold_high>.2s, v<fold_high_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, #0x2000
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    lsr x<fold_carry>, x<fold_odd>, #29
    lsl x<fold_remainder>, x<fold_chunk>, #50
    lsr x<fold_word0>, x<fold_chunk>, #14
    umull2 v<blocked_coeff0>.2d, v<neon_left6>.4s, v<neon_right0>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift6>.2s, v<neon_right0>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left6>.2s, v<neon_right1>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift5>.4s, v<neon_right1>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left5>.4s, v<neon_right1>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift5>.2s, v<neon_right1>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left5>.2s, v<neon_right2>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift4>.4s, v<neon_right2>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left4>.4s, v<neon_right2>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift4>.2s, v<neon_right2>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left4>.2s, v<neon_right3>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift3>.4s, v<neon_right3>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left3>.4s, v<neon_right3>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift3>.2s, v<neon_right3>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left3>.2s, v<neon_right4>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift2>.4s, v<neon_right4>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left2>.4s, v<neon_right4>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift2>.2s, v<neon_right4>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left2>.2s, v<neon_right5>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift1>.4s, v<neon_right5>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left1>.4s, v<neon_right5>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift1>.2s, v<neon_right5>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left1>.2s, v<neon_right6>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift0>.4s, v<neon_right6>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left0>.4s, v<neon_right6>.s[2]
    umull2 v<blocked_coeff1>.2d, v<neon_left6>.4s, v<neon_right1>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift6>.2s, v<neon_right1>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left6>.2s, v<neon_right1>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift5>.4s, v<neon_right1>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left5>.4s, v<neon_right2>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift5>.2s, v<neon_right2>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left5>.2s, v<neon_right2>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift4>.4s, v<neon_right2>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left4>.4s, v<neon_right3>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift4>.2s, v<neon_right3>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left4>.2s, v<neon_right3>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift3>.4s, v<neon_right3>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left3>.4s, v<neon_right4>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift3>.2s, v<neon_right4>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left3>.2s, v<neon_right4>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift2>.4s, v<neon_right4>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left2>.4s, v<neon_right5>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift2>.2s, v<neon_right5>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left2>.2s, v<neon_right5>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift1>.4s, v<neon_right5>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left1>.4s, v<neon_right6>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift1>.2s, v<neon_right6>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left1>.2s, v<neon_right6>.s[2]
    ldr q<fold_raw1>, [sp, #128] // @slothy:reads=[scratch_word16,scratch_word17]
    ext v<fold_high>.16b, v<fold_raw0>.16b, v<fold_raw1>.16b, #12
    uzp1 v<fold_low>.4s, v<fold_raw1>.4s, v<fold_raw1>.4s
    uzp1 v<fold_high>.4s, v<fold_high>.4s, v<fold_high>.4s
    umlal v<blocked_coeff0>.2d, v<fold_low>.2s, v<fold_factor>.2s
    umlal v<blocked_coeff0>.2d, v<fold_high>.2s, v<fold_high_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word0>, x<fold_chunk>, #44, #20
    lsr x<fold_word1>, x<fold_chunk>, #20
    ldr q<fold_raw0>, [sp, #144] // @slothy:reads=[scratch_word18,scratch_word19]
    ext v<fold_high>.16b, v<fold_raw1>.16b, v<fold_raw0>.16b, #12
    uzp1 v<fold_low>.4s, v<fold_raw0>.4s, v<fold_raw0>.4s
    uzp1 v<fold_high>.4s, v<fold_high>.4s, v<fold_high>.4s
    umlal v<blocked_coeff1>.2d, v<fold_low>.2s, v<fold_factor>.2s
    umlal v<blocked_coeff1>.2d, v<fold_high>.2s, v<fold_high_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word1>, x<fold_chunk>, #38, #26
    lsr x<fold_word2>, x<fold_chunk>, #26
    umull2 v<blocked_coeff0>.2d, v<neon_left6>.4s, v<neon_right1>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift6>.2s, v<neon_right1>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left6>.2s, v<neon_right2>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift5>.4s, v<neon_right2>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left5>.4s, v<neon_right2>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift5>.2s, v<neon_right2>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left5>.2s, v<neon_right3>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift4>.4s, v<neon_right3>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left4>.4s, v<neon_right3>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift4>.2s, v<neon_right3>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left4>.2s, v<neon_right4>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift3>.4s, v<neon_right4>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left3>.4s, v<neon_right4>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift3>.2s, v<neon_right4>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left3>.2s, v<neon_right5>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift2>.4s, v<neon_right5>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left2>.4s, v<neon_right5>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift2>.2s, v<neon_right5>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left2>.2s, v<neon_right6>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift1>.4s, v<neon_right6>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left1>.4s, v<neon_right6>.s[2]
    umull2 v<blocked_coeff1>.2d, v<neon_left6>.4s, v<neon_right2>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift6>.2s, v<neon_right2>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left6>.2s, v<neon_right2>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift5>.4s, v<neon_right2>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left5>.4s, v<neon_right3>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift5>.2s, v<neon_right3>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left5>.2s, v<neon_right3>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift4>.4s, v<neon_right3>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left4>.4s, v<neon_right4>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift4>.2s, v<neon_right4>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left4>.2s, v<neon_right4>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift3>.4s, v<neon_right4>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left3>.4s, v<neon_right5>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift3>.2s, v<neon_right5>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left3>.2s, v<neon_right5>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift2>.4s, v<neon_right5>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left2>.4s, v<neon_right6>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift2>.2s, v<neon_right6>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left2>.2s, v<neon_right6>.s[2]
    ldr q<fold_raw1>, [sp, #160] // @slothy:reads=[scratch_word20,scratch_word21]
    ext v<fold_high>.16b, v<fold_raw0>.16b, v<fold_raw1>.16b, #12
    uzp1 v<fold_low>.4s, v<fold_raw1>.4s, v<fold_raw1>.4s
    uzp1 v<fold_high>.4s, v<fold_high>.4s, v<fold_high>.4s
    umlal v<blocked_coeff0>.2d, v<fold_low>.2s, v<fold_factor>.2s
    umlal v<blocked_coeff0>.2d, v<fold_high>.2s, v<fold_high_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word2>, x<fold_chunk>, #32, #32
    lsr x<fold_word3>, x<fold_chunk>, #32
    ldr q<fold_raw0>, [sp, #176] // @slothy:reads=[scratch_word22,scratch_word23]
    ext v<fold_high>.16b, v<fold_raw1>.16b, v<fold_raw0>.16b, #12
    uzp1 v<fold_low>.4s, v<fold_raw0>.4s, v<fold_raw0>.4s
    uzp1 v<fold_high>.4s, v<fold_high>.4s, v<fold_high>.4s
    umlal v<blocked_coeff1>.2d, v<fold_low>.2s, v<fold_factor>.2s
    umlal v<blocked_coeff1>.2d, v<fold_high>.2s, v<fold_high_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word3>, x<fold_chunk>, #26, #38
    lsr x<fold_word4>, x<fold_chunk>, #38
    umull2 v<blocked_coeff0>.2d, v<neon_left6>.4s, v<neon_right2>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift6>.2s, v<neon_right2>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left6>.2s, v<neon_right3>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift5>.4s, v<neon_right3>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left5>.4s, v<neon_right3>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift5>.2s, v<neon_right3>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left5>.2s, v<neon_right4>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift4>.4s, v<neon_right4>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left4>.4s, v<neon_right4>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift4>.2s, v<neon_right4>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left4>.2s, v<neon_right5>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift3>.4s, v<neon_right5>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left3>.4s, v<neon_right5>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift3>.2s, v<neon_right5>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left3>.2s, v<neon_right6>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift2>.4s, v<neon_right6>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left2>.4s, v<neon_right6>.s[2]
    umull2 v<blocked_coeff1>.2d, v<neon_left6>.4s, v<neon_right3>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift6>.2s, v<neon_right3>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left6>.2s, v<neon_right3>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift5>.4s, v<neon_right3>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left5>.4s, v<neon_right4>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift5>.2s, v<neon_right4>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left5>.2s, v<neon_right4>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift4>.4s, v<neon_right4>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left4>.4s, v<neon_right5>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift4>.2s, v<neon_right5>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left4>.2s, v<neon_right5>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift3>.4s, v<neon_right5>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left3>.4s, v<neon_right6>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift3>.2s, v<neon_right6>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left3>.2s, v<neon_right6>.s[2]
    ldr q<fold_raw1>, [sp, #192] // @slothy:reads=[scratch_word24,scratch_word25]
    ext v<fold_high>.16b, v<fold_raw0>.16b, v<fold_raw1>.16b, #12
    uzp1 v<fold_low>.4s, v<fold_raw1>.4s, v<fold_raw1>.4s
    uzp1 v<fold_high>.4s, v<fold_high>.4s, v<fold_high>.4s
    umlal v<blocked_coeff0>.2d, v<fold_low>.2s, v<fold_factor>.2s
    umlal v<blocked_coeff0>.2d, v<fold_high>.2s, v<fold_high_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word4>, x<fold_chunk>, #20, #44
    lsr x<fold_word5>, x<fold_chunk>, #44
    ldr q<fold_raw0>, [sp, #208] // @slothy:reads=[scratch_word26,scratch_word27]
    ext v<fold_high>.16b, v<fold_raw1>.16b, v<fold_raw0>.16b, #12
    uzp1 v<fold_low>.4s, v<fold_raw0>.4s, v<fold_raw0>.4s
    uzp1 v<fold_high>.4s, v<fold_high>.4s, v<fold_high>.4s
    umlal v<blocked_coeff1>.2d, v<fold_low>.2s, v<fold_factor>.2s
    umlal v<blocked_coeff1>.2d, v<fold_high>.2s, v<fold_high_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word5>, x<fold_chunk>, #14, #50
    lsr x<fold_word6>, x<fold_chunk>, #50
    umull2 v<blocked_coeff0>.2d, v<neon_left6>.4s, v<neon_right3>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift6>.2s, v<neon_right3>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left6>.2s, v<neon_right4>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift5>.4s, v<neon_right4>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left5>.4s, v<neon_right4>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift5>.2s, v<neon_right4>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left5>.2s, v<neon_right5>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift4>.4s, v<neon_right5>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left4>.4s, v<neon_right5>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift4>.2s, v<neon_right5>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left4>.2s, v<neon_right6>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift3>.4s, v<neon_right6>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left3>.4s, v<neon_right6>.s[2]
    umull2 v<blocked_coeff1>.2d, v<neon_left6>.4s, v<neon_right4>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift6>.2s, v<neon_right4>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left6>.2s, v<neon_right4>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift5>.4s, v<neon_right4>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left5>.4s, v<neon_right5>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift5>.2s, v<neon_right5>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left5>.2s, v<neon_right5>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift4>.4s, v<neon_right5>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left4>.4s, v<neon_right6>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift4>.2s, v<neon_right6>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left4>.2s, v<neon_right6>.s[2]
    ldr q<fold_raw1>, [sp, #224] // @slothy:reads=[scratch_word28,scratch_word29]
    ext v<fold_high>.16b, v<fold_raw0>.16b, v<fold_raw1>.16b, #12
    uzp1 v<fold_low>.4s, v<fold_raw1>.4s, v<fold_raw1>.4s
    uzp1 v<fold_high>.4s, v<fold_high>.4s, v<fold_high>.4s
    umlal v<blocked_coeff0>.2d, v<fold_low>.2s, v<fold_factor>.2s
    umlal v<blocked_coeff0>.2d, v<fold_high>.2s, v<fold_high_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word6>, x<fold_chunk>, #8, #56
    lsr x<fold_word7>, x<fold_chunk>, #56
    ldr q<fold_raw0>, [sp, #240] // @slothy:reads=[scratch_word30,scratch_word31]
    ext v<fold_high>.16b, v<fold_raw1>.16b, v<fold_raw0>.16b, #12
    uzp1 v<fold_low>.4s, v<fold_raw0>.4s, v<fold_raw0>.4s
    uzp1 v<fold_high>.4s, v<fold_high>.4s, v<fold_high>.4s
    umlal v<blocked_coeff1>.2d, v<fold_low>.2s, v<fold_factor>.2s
    umlal v<blocked_coeff1>.2d, v<fold_high>.2s, v<fold_high_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word7>, x<fold_chunk>, #2, #58
    umull2 v<blocked_coeff0>.2d, v<neon_left6>.4s, v<neon_right4>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift6>.2s, v<neon_right4>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left6>.2s, v<neon_right5>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift5>.4s, v<neon_right5>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left5>.4s, v<neon_right5>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift5>.2s, v<neon_right5>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left5>.2s, v<neon_right6>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift4>.4s, v<neon_right6>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left4>.4s, v<neon_right6>.s[2]
    umull2 v<blocked_coeff1>.2d, v<neon_left6>.4s, v<neon_right5>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift6>.2s, v<neon_right5>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left6>.2s, v<neon_right5>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift5>.4s, v<neon_right5>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left5>.4s, v<neon_right6>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift5>.2s, v<neon_right6>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left5>.2s, v<neon_right6>.s[2]
    ldr q<fold_raw1>, [sp, #256] // @slothy:reads=[scratch_word32,scratch_word33]
    ext v<fold_high>.16b, v<fold_raw0>.16b, v<fold_raw1>.16b, #12
    uzp1 v<fold_low>.4s, v<fold_raw1>.4s, v<fold_raw1>.4s
    uzp1 v<fold_high>.4s, v<fold_high>.4s, v<fold_high>.4s
    umlal v<blocked_coeff0>.2d, v<fold_low>.2s, v<fold_factor>.2s
    umlal v<blocked_coeff0>.2d, v<fold_high>.2s, v<fold_high_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word7>, x<fold_chunk>, #60, #4
    lsr x<fold_word8>, x<fold_chunk>, #4
    ldr q<fold_raw0>, [sp, #272] // @slothy:reads=[scratch_word34,scratch_word35]
    ext v<fold_high>.16b, v<fold_raw1>.16b, v<fold_raw0>.16b, #12
    uzp1 v<fold_low>.4s, v<fold_raw0>.4s, v<fold_raw0>.4s
    uzp1 v<fold_high>.4s, v<fold_high>.4s, v<fold_high>.4s
    umlal v<blocked_coeff1>.2d, v<fold_low>.2s, v<fold_factor>.2s
    umlal v<blocked_coeff1>.2d, v<fold_high>.2s, v<fold_high_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word8>, x<fold_chunk>, #54, #10
    lsr x<fold_word9>, x<fold_chunk>, #10
    umull2 v<blocked_coeff0>.2d, v<neon_left6>.4s, v<neon_right5>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift6>.2s, v<neon_right5>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left6>.2s, v<neon_right6>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift5>.4s, v<neon_right6>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left5>.4s, v<neon_right6>.s[2]
    umull2 v<blocked_coeff1>.2d, v<neon_left6>.4s, v<neon_right6>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift6>.2s, v<neon_right6>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left6>.2s, v<neon_right6>.s[2]
    ldr q<fold_raw1>, [sp, #288] // @slothy:reads=[scratch_word36,scratch_word37]
    ext v<fold_high>.16b, v<fold_raw0>.16b, v<fold_raw1>.16b, #12
    uzp1 v<fold_low>.4s, v<fold_raw1>.4s, v<fold_raw1>.4s
    uzp1 v<fold_high>.4s, v<fold_high>.4s, v<fold_high>.4s
    umlal v<blocked_coeff0>.2d, v<fold_low>.2s, v<fold_factor>.2s
    umlal v<blocked_coeff0>.2d, v<fold_high>.2s, v<fold_high_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word9>, x<fold_chunk>, #48, #16
    lsr x<fold_word10>, x<fold_chunk>, #16
    ldr q<fold_raw0>, [sp, #304] // @slothy:reads=[scratch_word38,scratch_word39]
    ext v<fold_high>.16b, v<fold_raw1>.16b, v<fold_raw0>.16b, #12
    uzp1 v<fold_low>.4s, v<fold_raw0>.4s, v<fold_raw0>.4s
    uzp1 v<fold_high>.4s, v<fold_high>.4s, v<fold_high>.4s
    umlal v<blocked_coeff1>.2d, v<fold_low>.2s, v<fold_factor>.2s
    umlal v<blocked_coeff1>.2d, v<fold_high>.2s, v<fold_high_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word10>, x<fold_chunk>, #42, #22
    lsr x<fold_word11>, x<fold_chunk>, #22
    umull2 v<blocked_coeff0>.2d, v<neon_left6>.4s, v<neon_right6>.s[2]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    bfi x<fold_word11>, x<fold_even>, #36, #28
    eor x<last_multiplier>, x<fold_remainder>, #0x8000000000000000
    asr x<last_multiplier>, x<last_multiplier>, #50
    movz x<quotient_factor>, #41
    mul x<correction_lo>, x<last_multiplier>, x<quotient_factor>
    add x<fold_word11>, x<fold_word11>, x<correction_lo>, lsl #40
    movz x4, #62912, lsl #48
    and x4, x4, x<fold_word11>, asr #63
    lsr x3, x<fold_word11>, #63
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
    sbcs x<fold_word7>, x<fold_word7>, xzr
    stp x<fold_word6>, x<fold_word7>, [x0, #48] // @slothy:writes=[field_buffers]
    sbcs x<fold_word8>, x<fold_word8>, xzr
    sbcs x<fold_word9>, x<fold_word9>, xzr
    stp x<fold_word8>, x<fold_word9>, [x0, #64] // @slothy:writes=[field_buffers]
    sbcs x<fold_word10>, x<fold_word10>, xzr
    sbc x<fold_word11>, x<fold_word11>, x4
    stp x<fold_word10>, x<fold_word11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone0_end:

    ldp x19, x20, [sp, #0]
    ldp x21, x22, [sp, #16]
    ldp x23, x24, [sp, #32]
    ldp d8, d9, [sp, #48]
    ldp d10, d11, [sp, #64]
    ldp d12, d13, [sp, #80]
    ldp d14, d15, [sp, #96]
    add sp, sp, #320
    ret
.size fe41t2p758m1_montmul, .-fe41t2p758m1_montmul
.section .note.GNU-stack,"",%progbits
