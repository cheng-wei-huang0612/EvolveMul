// @id: gf_sat64_41t2p758m1_fp_montmul__4
// @tags: sat64, fp, montmul, ucano-ucano, fixed-scratch, neon, fmov-pack
// @parent: gf_sat64_41t2p758m1_fp_montmul__3
// @sat64-recipe: neon-resident-centered-karatsuba-fold-block2
// @note: Keep the folded product and the quotient in registers.
// @sat64-frame: 656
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
    sub sp, sp, #656
    stp x19, x20, [sp, #0]
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp d8, d9, [sp, #48]
    stp d10, d11, [sp, #64]
    stp d12, d13, [sp, #80]
    stp d14, d15, [sp, #96]

// Fold, cancel the small power of two, and canonicalize the resident quotient.
slothy_zone0_begin:
    movi v<poly_zero>.16b, #0
    movi v<tile0_left_mask>.16b, #255
    ushr v<tile0_left_mask>.4s, v<tile0_left_mask>.4s, #3
    ldr q<tile0_left_raw0>, [x1, #0] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<tile0_left_raw0>.16b, v<tile0_left_raw0>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<tile0_left_raw0>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<tile0_left0>.16b, v<digits>.16b, v<tile0_left_mask>.16b
    ldr q<tile0_left_raw1>, [x1, #16] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<tile0_left_raw0>.16b, v<tile0_left_raw1>.16b, #14
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<tile0_left1>.16b, v<digits>.16b, v<tile0_left_mask>.16b
    ldr q<tile0_left_raw2>, [x1, #32] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<tile0_left_raw1>.16b, v<tile0_left_raw2>.16b, #13
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<tile0_left2>.16b, v<digits>.16b, v<tile0_left_mask>.16b
    ldr q<tile0_left_raw3>, [x1, #48] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<tile0_left_raw2>.16b, v<tile0_left_raw3>.16b, #11
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<tile0_left3>.16b, v<digits>.16b, v<tile0_left_mask>.16b
    mov x<zero>, #0
    ins v<tile0_left3>.d[1], x<zero>
    movi v<tile0_right_mask>.16b, #255
    ushr v<tile0_right_mask>.4s, v<tile0_right_mask>.4s, #3
    ldr q<tile0_right_raw0>, [x2, #0] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<tile0_right_raw0>.16b, v<tile0_right_raw0>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<tile0_right_raw0>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<tile0_right0>.16b, v<digits>.16b, v<tile0_right_mask>.16b
    ldr q<tile0_right_raw1>, [x2, #16] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<tile0_right_raw0>.16b, v<tile0_right_raw1>.16b, #14
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<tile0_right1>.16b, v<digits>.16b, v<tile0_right_mask>.16b
    ldr q<tile0_right_raw2>, [x2, #32] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<tile0_right_raw1>.16b, v<tile0_right_raw2>.16b, #13
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<tile0_right2>.16b, v<digits>.16b, v<tile0_right_mask>.16b
    ldr q<tile0_right_raw3>, [x2, #48] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<tile0_right_raw2>.16b, v<tile0_right_raw3>.16b, #11
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<tile0_right3>.16b, v<digits>.16b, v<tile0_right_mask>.16b
    mov x<zero>, #0
    ins v<tile0_right3>.d[1], x<zero>
    ext v<tile0_first>.16b, v<poly_zero>.16b, v<tile0_left0>.16b, #12
    ext v<tile0_shift0>.16b, v<tile0_left0>.16b, v<tile0_left1>.16b, #4
    ext v<tile0_shift1>.16b, v<tile0_left1>.16b, v<tile0_left2>.16b, #4
    ext v<tile0_shift2>.16b, v<tile0_left2>.16b, v<tile0_left3>.16b, #4
    ext v<tile0_shift3>.16b, v<tile0_left3>.16b, v<poly_zero>.16b, #4
    smull v<diagonal>.2d, v<tile0_left0>.2s, v<tile0_right0>.s[0]
    smlal v<diagonal>.2d, v<tile0_first>.2s, v<tile0_right0>.s[1]
    str q<diagonal>, [sp, #112] // @slothy:writes=[scratch_word14,scratch_word15]
    smull2 v<diagonal>.2d, v<tile0_left0>.4s, v<tile0_right0>.s[0]
    smlal v<diagonal>.2d, v<tile0_shift0>.2s, v<tile0_right0>.s[1]
    smlal v<diagonal>.2d, v<tile0_left0>.2s, v<tile0_right0>.s[2]
    smlal v<diagonal>.2d, v<tile0_first>.2s, v<tile0_right0>.s[3]
    str q<diagonal>, [sp, #128] // @slothy:writes=[scratch_word16,scratch_word17]
    smull v<diagonal>.2d, v<tile0_left1>.2s, v<tile0_right0>.s[0]
    smlal2 v<diagonal>.2d, v<tile0_shift0>.4s, v<tile0_right0>.s[1]
    smlal2 v<diagonal>.2d, v<tile0_left0>.4s, v<tile0_right0>.s[2]
    smlal v<diagonal>.2d, v<tile0_shift0>.2s, v<tile0_right0>.s[3]
    smlal v<diagonal>.2d, v<tile0_left0>.2s, v<tile0_right1>.s[0]
    smlal v<diagonal>.2d, v<tile0_first>.2s, v<tile0_right1>.s[1]
    str q<diagonal>, [sp, #144] // @slothy:writes=[scratch_word18,scratch_word19]
    smull2 v<diagonal>.2d, v<tile0_left1>.4s, v<tile0_right0>.s[0]
    smlal v<diagonal>.2d, v<tile0_shift1>.2s, v<tile0_right0>.s[1]
    smlal v<diagonal>.2d, v<tile0_left1>.2s, v<tile0_right0>.s[2]
    smlal2 v<diagonal>.2d, v<tile0_shift0>.4s, v<tile0_right0>.s[3]
    smlal2 v<diagonal>.2d, v<tile0_left0>.4s, v<tile0_right1>.s[0]
    smlal v<diagonal>.2d, v<tile0_shift0>.2s, v<tile0_right1>.s[1]
    smlal v<diagonal>.2d, v<tile0_left0>.2s, v<tile0_right1>.s[2]
    smlal v<diagonal>.2d, v<tile0_first>.2s, v<tile0_right1>.s[3]
    str q<diagonal>, [sp, #160] // @slothy:writes=[scratch_word20,scratch_word21]
    smull v<diagonal>.2d, v<tile0_left2>.2s, v<tile0_right0>.s[0]
    smlal2 v<diagonal>.2d, v<tile0_shift1>.4s, v<tile0_right0>.s[1]
    smlal2 v<diagonal>.2d, v<tile0_left1>.4s, v<tile0_right0>.s[2]
    smlal v<diagonal>.2d, v<tile0_shift1>.2s, v<tile0_right0>.s[3]
    smlal v<diagonal>.2d, v<tile0_left1>.2s, v<tile0_right1>.s[0]
    smlal2 v<diagonal>.2d, v<tile0_shift0>.4s, v<tile0_right1>.s[1]
    smlal2 v<diagonal>.2d, v<tile0_left0>.4s, v<tile0_right1>.s[2]
    smlal v<diagonal>.2d, v<tile0_shift0>.2s, v<tile0_right1>.s[3]
    smlal v<diagonal>.2d, v<tile0_left0>.2s, v<tile0_right2>.s[0]
    smlal v<diagonal>.2d, v<tile0_first>.2s, v<tile0_right2>.s[1]
    str q<diagonal>, [sp, #176] // @slothy:writes=[scratch_word22,scratch_word23]
    smull2 v<diagonal>.2d, v<tile0_left2>.4s, v<tile0_right0>.s[0]
    smlal v<diagonal>.2d, v<tile0_shift2>.2s, v<tile0_right0>.s[1]
    smlal v<diagonal>.2d, v<tile0_left2>.2s, v<tile0_right0>.s[2]
    smlal2 v<diagonal>.2d, v<tile0_shift1>.4s, v<tile0_right0>.s[3]
    smlal2 v<diagonal>.2d, v<tile0_left1>.4s, v<tile0_right1>.s[0]
    smlal v<diagonal>.2d, v<tile0_shift1>.2s, v<tile0_right1>.s[1]
    smlal v<diagonal>.2d, v<tile0_left1>.2s, v<tile0_right1>.s[2]
    smlal2 v<diagonal>.2d, v<tile0_shift0>.4s, v<tile0_right1>.s[3]
    smlal2 v<diagonal>.2d, v<tile0_left0>.4s, v<tile0_right2>.s[0]
    smlal v<diagonal>.2d, v<tile0_shift0>.2s, v<tile0_right2>.s[1]
    smlal v<diagonal>.2d, v<tile0_left0>.2s, v<tile0_right2>.s[2]
    smlal v<diagonal>.2d, v<tile0_first>.2s, v<tile0_right2>.s[3]
    str q<diagonal>, [sp, #192] // @slothy:writes=[scratch_word24,scratch_word25]
    smull v<diagonal>.2d, v<tile0_left3>.2s, v<tile0_right0>.s[0]
    smlal2 v<diagonal>.2d, v<tile0_shift2>.4s, v<tile0_right0>.s[1]
    smlal2 v<diagonal>.2d, v<tile0_left2>.4s, v<tile0_right0>.s[2]
    smlal v<diagonal>.2d, v<tile0_shift2>.2s, v<tile0_right0>.s[3]
    smlal v<diagonal>.2d, v<tile0_left2>.2s, v<tile0_right1>.s[0]
    smlal2 v<diagonal>.2d, v<tile0_shift1>.4s, v<tile0_right1>.s[1]
    smlal2 v<diagonal>.2d, v<tile0_left1>.4s, v<tile0_right1>.s[2]
    smlal v<diagonal>.2d, v<tile0_shift1>.2s, v<tile0_right1>.s[3]
    smlal v<diagonal>.2d, v<tile0_left1>.2s, v<tile0_right2>.s[0]
    smlal2 v<diagonal>.2d, v<tile0_shift0>.4s, v<tile0_right2>.s[1]
    smlal2 v<diagonal>.2d, v<tile0_left0>.4s, v<tile0_right2>.s[2]
    smlal v<diagonal>.2d, v<tile0_shift0>.2s, v<tile0_right2>.s[3]
    smlal v<diagonal>.2d, v<tile0_left0>.2s, v<tile0_right3>.s[0]
    smlal v<diagonal>.2d, v<tile0_first>.2s, v<tile0_right3>.s[1]
    str q<diagonal>, [sp, #208] // @slothy:writes=[scratch_word26,scratch_word27]
    smull v<diagonal>.2d, v<tile0_shift3>.2s, v<tile0_right0>.s[1]
    smlal v<diagonal>.2d, v<tile0_left3>.2s, v<tile0_right0>.s[2]
    smlal2 v<diagonal>.2d, v<tile0_shift2>.4s, v<tile0_right0>.s[3]
    smlal2 v<diagonal>.2d, v<tile0_left2>.4s, v<tile0_right1>.s[0]
    smlal v<diagonal>.2d, v<tile0_shift2>.2s, v<tile0_right1>.s[1]
    smlal v<diagonal>.2d, v<tile0_left2>.2s, v<tile0_right1>.s[2]
    smlal2 v<diagonal>.2d, v<tile0_shift1>.4s, v<tile0_right1>.s[3]
    smlal2 v<diagonal>.2d, v<tile0_left1>.4s, v<tile0_right2>.s[0]
    smlal v<diagonal>.2d, v<tile0_shift1>.2s, v<tile0_right2>.s[1]
    smlal v<diagonal>.2d, v<tile0_left1>.2s, v<tile0_right2>.s[2]
    smlal2 v<diagonal>.2d, v<tile0_shift0>.4s, v<tile0_right2>.s[3]
    smlal2 v<diagonal>.2d, v<tile0_left0>.4s, v<tile0_right3>.s[0]
    smlal v<diagonal>.2d, v<tile0_shift0>.2s, v<tile0_right3>.s[1]
    str q<diagonal>, [sp, #224] // @slothy:writes=[scratch_word28,scratch_word29]
    smull v<diagonal>.2d, v<tile0_shift3>.2s, v<tile0_right0>.s[3]
    smlal v<diagonal>.2d, v<tile0_left3>.2s, v<tile0_right1>.s[0]
    smlal2 v<diagonal>.2d, v<tile0_shift2>.4s, v<tile0_right1>.s[1]
    smlal2 v<diagonal>.2d, v<tile0_left2>.4s, v<tile0_right1>.s[2]
    smlal v<diagonal>.2d, v<tile0_shift2>.2s, v<tile0_right1>.s[3]
    smlal v<diagonal>.2d, v<tile0_left2>.2s, v<tile0_right2>.s[0]
    smlal2 v<diagonal>.2d, v<tile0_shift1>.4s, v<tile0_right2>.s[1]
    smlal2 v<diagonal>.2d, v<tile0_left1>.4s, v<tile0_right2>.s[2]
    smlal v<diagonal>.2d, v<tile0_shift1>.2s, v<tile0_right2>.s[3]
    smlal v<diagonal>.2d, v<tile0_left1>.2s, v<tile0_right3>.s[0]
    smlal2 v<diagonal>.2d, v<tile0_shift0>.4s, v<tile0_right3>.s[1]
    str q<diagonal>, [sp, #240] // @slothy:writes=[scratch_word30,scratch_word31]
    smull v<diagonal>.2d, v<tile0_shift3>.2s, v<tile0_right1>.s[1]
    smlal v<diagonal>.2d, v<tile0_left3>.2s, v<tile0_right1>.s[2]
    smlal2 v<diagonal>.2d, v<tile0_shift2>.4s, v<tile0_right1>.s[3]
    smlal2 v<diagonal>.2d, v<tile0_left2>.4s, v<tile0_right2>.s[0]
    smlal v<diagonal>.2d, v<tile0_shift2>.2s, v<tile0_right2>.s[1]
    smlal v<diagonal>.2d, v<tile0_left2>.2s, v<tile0_right2>.s[2]
    smlal2 v<diagonal>.2d, v<tile0_shift1>.4s, v<tile0_right2>.s[3]
    smlal2 v<diagonal>.2d, v<tile0_left1>.4s, v<tile0_right3>.s[0]
    smlal v<diagonal>.2d, v<tile0_shift1>.2s, v<tile0_right3>.s[1]
    str q<diagonal>, [sp, #256] // @slothy:writes=[scratch_word32,scratch_word33]
    smull v<diagonal>.2d, v<tile0_shift3>.2s, v<tile0_right1>.s[3]
    smlal v<diagonal>.2d, v<tile0_left3>.2s, v<tile0_right2>.s[0]
    smlal2 v<diagonal>.2d, v<tile0_shift2>.4s, v<tile0_right2>.s[1]
    smlal2 v<diagonal>.2d, v<tile0_left2>.4s, v<tile0_right2>.s[2]
    smlal v<diagonal>.2d, v<tile0_shift2>.2s, v<tile0_right2>.s[3]
    smlal v<diagonal>.2d, v<tile0_left2>.2s, v<tile0_right3>.s[0]
    smlal2 v<diagonal>.2d, v<tile0_shift1>.4s, v<tile0_right3>.s[1]
    str q<diagonal>, [sp, #272] // @slothy:writes=[scratch_word34,scratch_word35]
    smull v<diagonal>.2d, v<tile0_shift3>.2s, v<tile0_right2>.s[1]
    smlal v<diagonal>.2d, v<tile0_left3>.2s, v<tile0_right2>.s[2]
    smlal2 v<diagonal>.2d, v<tile0_shift2>.4s, v<tile0_right2>.s[3]
    smlal2 v<diagonal>.2d, v<tile0_left2>.4s, v<tile0_right3>.s[0]
    smlal v<diagonal>.2d, v<tile0_shift2>.2s, v<tile0_right3>.s[1]
    str q<diagonal>, [sp, #288] // @slothy:writes=[scratch_word36,scratch_word37]
    smull v<diagonal>.2d, v<tile0_shift3>.2s, v<tile0_right2>.s[3]
    smlal v<diagonal>.2d, v<tile0_left3>.2s, v<tile0_right3>.s[0]
    smlal2 v<diagonal>.2d, v<tile0_shift2>.4s, v<tile0_right3>.s[1]
    str q<diagonal>, [sp, #304] // @slothy:writes=[scratch_word38,scratch_word39]
    smull v<diagonal>.2d, v<tile0_shift3>.2s, v<tile0_right3>.s[1]
    str q<diagonal>, [sp, #320] // @slothy:writes=[scratch_word40,scratch_word41]
    movi v<tile1_left_mask>.16b, #255
    ushr v<tile1_left_mask>.4s, v<tile1_left_mask>.4s, #3
    ldr q<tile1_left_raw3>, [x1, #48] // @slothy:reads=[field_buffers]
    ldr q<tile1_left_raw4>, [x1, #64] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<tile1_left_raw3>.16b, v<tile1_left_raw4>.16b, #2
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #8
    ushr v<lower_data>.2d, v<group_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<tile1_left0>.16b, v<digits>.16b, v<tile1_left_mask>.16b
    ldr q<tile1_left_raw5>, [x1, #80] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<tile1_left_raw4>.16b, v<tile1_left_raw5>.16b, #1
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #2
    ushr v<upper_data>.2d, v<upper_data>.2d, #4
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<tile1_left1>.16b, v<digits>.16b, v<tile1_left_mask>.16b
    ext v<group_data>.16b, v<tile1_left_raw4>.16b, v<tile1_left_raw5>.16b, #15
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #8
    ushr v<lower_data>.2d, v<group_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<tile1_left2>.16b, v<digits>.16b, v<tile1_left_mask>.16b
    movi v<tile1_left_zero>.16b, #0
    ext v<group_data>.16b, v<tile1_left_raw5>.16b, v<tile1_left_zero>.16b, #14
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #2
    ushr v<upper_data>.2d, v<upper_data>.2d, #4
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<tile1_left3>.16b, v<digits>.16b, v<tile1_left_mask>.16b
    movi v<tile1_right_mask>.16b, #255
    ushr v<tile1_right_mask>.4s, v<tile1_right_mask>.4s, #3
    ldr q<tile1_right_raw3>, [x2, #48] // @slothy:reads=[field_buffers]
    ldr q<tile1_right_raw4>, [x2, #64] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<tile1_right_raw3>.16b, v<tile1_right_raw4>.16b, #2
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #8
    ushr v<lower_data>.2d, v<group_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<tile1_right0>.16b, v<digits>.16b, v<tile1_right_mask>.16b
    ldr q<tile1_right_raw5>, [x2, #80] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<tile1_right_raw4>.16b, v<tile1_right_raw5>.16b, #1
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #2
    ushr v<upper_data>.2d, v<upper_data>.2d, #4
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<tile1_right1>.16b, v<digits>.16b, v<tile1_right_mask>.16b
    ext v<group_data>.16b, v<tile1_right_raw4>.16b, v<tile1_right_raw5>.16b, #15
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #8
    ushr v<lower_data>.2d, v<group_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<tile1_right2>.16b, v<digits>.16b, v<tile1_right_mask>.16b
    movi v<tile1_right_zero>.16b, #0
    ext v<group_data>.16b, v<tile1_right_raw5>.16b, v<tile1_right_zero>.16b, #14
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #2
    ushr v<upper_data>.2d, v<upper_data>.2d, #4
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<tile1_right3>.16b, v<digits>.16b, v<tile1_right_mask>.16b
    ext v<tile1_first>.16b, v<poly_zero>.16b, v<tile1_left0>.16b, #12
    ext v<tile1_shift0>.16b, v<tile1_left0>.16b, v<tile1_left1>.16b, #4
    ext v<tile1_shift1>.16b, v<tile1_left1>.16b, v<tile1_left2>.16b, #4
    ext v<tile1_shift2>.16b, v<tile1_left2>.16b, v<tile1_left3>.16b, #4
    smull v<diag1_0>.2d, v<tile1_left0>.2s, v<tile1_right0>.s[0]
    smlal v<diag1_0>.2d, v<tile1_first>.2s, v<tile1_right0>.s[1]
    smull2 v<diag1_1>.2d, v<tile1_left0>.4s, v<tile1_right0>.s[0]
    smlal v<diag1_1>.2d, v<tile1_shift0>.2s, v<tile1_right0>.s[1]
    smlal v<diag1_1>.2d, v<tile1_left0>.2s, v<tile1_right0>.s[2]
    smlal v<diag1_1>.2d, v<tile1_first>.2s, v<tile1_right0>.s[3]
    smull v<diag1_2>.2d, v<tile1_left1>.2s, v<tile1_right0>.s[0]
    smlal2 v<diag1_2>.2d, v<tile1_shift0>.4s, v<tile1_right0>.s[1]
    smlal2 v<diag1_2>.2d, v<tile1_left0>.4s, v<tile1_right0>.s[2]
    smlal v<diag1_2>.2d, v<tile1_shift0>.2s, v<tile1_right0>.s[3]
    smlal v<diag1_2>.2d, v<tile1_left0>.2s, v<tile1_right1>.s[0]
    smlal v<diag1_2>.2d, v<tile1_first>.2s, v<tile1_right1>.s[1]
    smull2 v<diag1_3>.2d, v<tile1_left1>.4s, v<tile1_right0>.s[0]
    smlal v<diag1_3>.2d, v<tile1_shift1>.2s, v<tile1_right0>.s[1]
    smlal v<diag1_3>.2d, v<tile1_left1>.2s, v<tile1_right0>.s[2]
    smlal2 v<diag1_3>.2d, v<tile1_shift0>.4s, v<tile1_right0>.s[3]
    smlal2 v<diag1_3>.2d, v<tile1_left0>.4s, v<tile1_right1>.s[0]
    smlal v<diag1_3>.2d, v<tile1_shift0>.2s, v<tile1_right1>.s[1]
    smlal v<diag1_3>.2d, v<tile1_left0>.2s, v<tile1_right1>.s[2]
    smlal v<diag1_3>.2d, v<tile1_first>.2s, v<tile1_right1>.s[3]
    smull v<diag1_4>.2d, v<tile1_left2>.2s, v<tile1_right0>.s[0]
    smlal2 v<diag1_4>.2d, v<tile1_shift1>.4s, v<tile1_right0>.s[1]
    smlal2 v<diag1_4>.2d, v<tile1_left1>.4s, v<tile1_right0>.s[2]
    smlal v<diag1_4>.2d, v<tile1_shift1>.2s, v<tile1_right0>.s[3]
    smlal v<diag1_4>.2d, v<tile1_left1>.2s, v<tile1_right1>.s[0]
    smlal2 v<diag1_4>.2d, v<tile1_shift0>.4s, v<tile1_right1>.s[1]
    smlal2 v<diag1_4>.2d, v<tile1_left0>.4s, v<tile1_right1>.s[2]
    smlal v<diag1_4>.2d, v<tile1_shift0>.2s, v<tile1_right1>.s[3]
    smlal v<diag1_4>.2d, v<tile1_left0>.2s, v<tile1_right2>.s[0]
    smlal v<diag1_4>.2d, v<tile1_first>.2s, v<tile1_right2>.s[1]
    smull2 v<diag1_5>.2d, v<tile1_left2>.4s, v<tile1_right0>.s[0]
    smlal v<diag1_5>.2d, v<tile1_shift2>.2s, v<tile1_right0>.s[1]
    smlal v<diag1_5>.2d, v<tile1_left2>.2s, v<tile1_right0>.s[2]
    smlal2 v<diag1_5>.2d, v<tile1_shift1>.4s, v<tile1_right0>.s[3]
    smlal2 v<diag1_5>.2d, v<tile1_left1>.4s, v<tile1_right1>.s[0]
    smlal v<diag1_5>.2d, v<tile1_shift1>.2s, v<tile1_right1>.s[1]
    smlal v<diag1_5>.2d, v<tile1_left1>.2s, v<tile1_right1>.s[2]
    smlal2 v<diag1_5>.2d, v<tile1_shift0>.4s, v<tile1_right1>.s[3]
    smlal2 v<diag1_5>.2d, v<tile1_left0>.4s, v<tile1_right2>.s[0]
    smlal v<diag1_5>.2d, v<tile1_shift0>.2s, v<tile1_right2>.s[1]
    smlal v<diag1_5>.2d, v<tile1_left0>.2s, v<tile1_right2>.s[2]
    smlal v<diag1_5>.2d, v<tile1_first>.2s, v<tile1_right2>.s[3]
    smull v<diagonal>.2d, v<tile1_left3>.2s, v<tile1_right0>.s[0]
    smlal2 v<diagonal>.2d, v<tile1_shift2>.4s, v<tile1_right0>.s[1]
    smlal2 v<diagonal>.2d, v<tile1_left2>.4s, v<tile1_right0>.s[2]
    smlal v<diagonal>.2d, v<tile1_shift2>.2s, v<tile1_right0>.s[3]
    smlal v<diagonal>.2d, v<tile1_left2>.2s, v<tile1_right1>.s[0]
    smlal2 v<diagonal>.2d, v<tile1_shift1>.4s, v<tile1_right1>.s[1]
    smlal2 v<diagonal>.2d, v<tile1_left1>.4s, v<tile1_right1>.s[2]
    smlal v<diagonal>.2d, v<tile1_shift1>.2s, v<tile1_right1>.s[3]
    smlal v<diagonal>.2d, v<tile1_left1>.2s, v<tile1_right2>.s[0]
    smlal2 v<diagonal>.2d, v<tile1_shift0>.4s, v<tile1_right2>.s[1]
    smlal2 v<diagonal>.2d, v<tile1_left0>.4s, v<tile1_right2>.s[2]
    smlal v<diagonal>.2d, v<tile1_shift0>.2s, v<tile1_right2>.s[3]
    smlal v<diagonal>.2d, v<tile1_left0>.2s, v<tile1_right3>.s[0]
    str q<diagonal>, [sp, #432] // @slothy:writes=[scratch_word54,scratch_word55]
    smull v<diagonal>.2d, v<tile1_left3>.2s, v<tile1_right0>.s[2]
    smlal2 v<diagonal>.2d, v<tile1_shift2>.4s, v<tile1_right0>.s[3]
    smlal2 v<diagonal>.2d, v<tile1_left2>.4s, v<tile1_right1>.s[0]
    smlal v<diagonal>.2d, v<tile1_shift2>.2s, v<tile1_right1>.s[1]
    smlal v<diagonal>.2d, v<tile1_left2>.2s, v<tile1_right1>.s[2]
    smlal2 v<diagonal>.2d, v<tile1_shift1>.4s, v<tile1_right1>.s[3]
    smlal2 v<diagonal>.2d, v<tile1_left1>.4s, v<tile1_right2>.s[0]
    smlal v<diagonal>.2d, v<tile1_shift1>.2s, v<tile1_right2>.s[1]
    smlal v<diagonal>.2d, v<tile1_left1>.2s, v<tile1_right2>.s[2]
    smlal2 v<diagonal>.2d, v<tile1_shift0>.4s, v<tile1_right2>.s[3]
    smlal2 v<diagonal>.2d, v<tile1_left0>.4s, v<tile1_right3>.s[0]
    str q<diagonal>, [sp, #448] // @slothy:writes=[scratch_word56,scratch_word57]
    smull v<diagonal>.2d, v<tile1_left3>.2s, v<tile1_right1>.s[0]
    smlal2 v<diagonal>.2d, v<tile1_shift2>.4s, v<tile1_right1>.s[1]
    smlal2 v<diagonal>.2d, v<tile1_left2>.4s, v<tile1_right1>.s[2]
    smlal v<diagonal>.2d, v<tile1_shift2>.2s, v<tile1_right1>.s[3]
    smlal v<diagonal>.2d, v<tile1_left2>.2s, v<tile1_right2>.s[0]
    smlal2 v<diagonal>.2d, v<tile1_shift1>.4s, v<tile1_right2>.s[1]
    smlal2 v<diagonal>.2d, v<tile1_left1>.4s, v<tile1_right2>.s[2]
    smlal v<diagonal>.2d, v<tile1_shift1>.2s, v<tile1_right2>.s[3]
    smlal v<diagonal>.2d, v<tile1_left1>.2s, v<tile1_right3>.s[0]
    str q<diagonal>, [sp, #464] // @slothy:writes=[scratch_word58,scratch_word59]
    smull v<diagonal>.2d, v<tile1_left3>.2s, v<tile1_right1>.s[2]
    smlal2 v<diagonal>.2d, v<tile1_shift2>.4s, v<tile1_right1>.s[3]
    smlal2 v<diagonal>.2d, v<tile1_left2>.4s, v<tile1_right2>.s[0]
    smlal v<diagonal>.2d, v<tile1_shift2>.2s, v<tile1_right2>.s[1]
    smlal v<diagonal>.2d, v<tile1_left2>.2s, v<tile1_right2>.s[2]
    smlal2 v<diagonal>.2d, v<tile1_shift1>.4s, v<tile1_right2>.s[3]
    smlal2 v<diagonal>.2d, v<tile1_left1>.4s, v<tile1_right3>.s[0]
    str q<diagonal>, [sp, #480] // @slothy:writes=[scratch_word60,scratch_word61]
    smull v<diagonal>.2d, v<tile1_left3>.2s, v<tile1_right2>.s[0]
    smlal2 v<diagonal>.2d, v<tile1_shift2>.4s, v<tile1_right2>.s[1]
    smlal2 v<diagonal>.2d, v<tile1_left2>.4s, v<tile1_right2>.s[2]
    smlal v<diagonal>.2d, v<tile1_shift2>.2s, v<tile1_right2>.s[3]
    smlal v<diagonal>.2d, v<tile1_left2>.2s, v<tile1_right3>.s[0]
    str q<diagonal>, [sp, #496] // @slothy:writes=[scratch_word62,scratch_word63]
    smull v<diagonal>.2d, v<tile1_left3>.2s, v<tile1_right2>.s[2]
    smlal2 v<diagonal>.2d, v<tile1_shift2>.4s, v<tile1_right2>.s[3]
    smlal2 v<diagonal>.2d, v<tile1_left2>.4s, v<tile1_right3>.s[0]
    str q<diagonal>, [sp, #512] // @slothy:writes=[scratch_word64,scratch_word65]
    smull v<diagonal>.2d, v<tile1_left3>.2s, v<tile1_right3>.s[0]
    str q<diagonal>, [sp, #528] // @slothy:writes=[scratch_word66,scratch_word67]
    sub v<delta_left0>.4s, v<tile1_left0>.4s, v<tile0_left0>.4s
    sub v<delta_left1>.4s, v<tile1_left1>.4s, v<tile0_left1>.4s
    sub v<delta_left2>.4s, v<tile1_left2>.4s, v<tile0_left2>.4s
    sub v<delta_left3>.4s, v<tile1_left3>.4s, v<tile0_left3>.4s
    sub v<delta_right0>.4s, v<tile1_right0>.4s, v<tile0_right0>.4s
    sub v<delta_right1>.4s, v<tile1_right1>.4s, v<tile0_right1>.4s
    sub v<delta_right2>.4s, v<tile1_right2>.4s, v<tile0_right2>.4s
    sub v<delta_right3>.4s, v<tile1_right3>.4s, v<tile0_right3>.4s
    ext v<cross_first>.16b, v<poly_zero>.16b, v<delta_left0>.16b, #12
    ext v<cross_shift0>.16b, v<delta_left0>.16b, v<delta_left1>.16b, #4
    ext v<cross_shift1>.16b, v<delta_left1>.16b, v<delta_left2>.16b, #4
    ext v<cross_shift2>.16b, v<delta_left2>.16b, v<delta_left3>.16b, #4
    ext v<cross_shift3>.16b, v<delta_left3>.16b, v<poly_zero>.16b, #4
    movz x<fold_scalar_factor>, #656
    dup v<fold_factor>.2s, w<fold_scalar_factor>
    mov x<fold_carry>, #0
    ldr q<blocked_coeff0>, [sp, #112] // @slothy:reads=[scratch_word14,scratch_word15]
    ldr q<blocked_coeff1>, [sp, #128] // @slothy:reads=[scratch_word16,scratch_word17]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #544] // @slothy:writes=[scratch_word68]
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #552] // @slothy:writes=[scratch_word69]
    ldr q<blocked_coeff0>, [sp, #144] // @slothy:reads=[scratch_word18,scratch_word19]
    ldr q<blocked_coeff1>, [sp, #160] // @slothy:reads=[scratch_word20,scratch_word21]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #560] // @slothy:writes=[scratch_word70]
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #568] // @slothy:writes=[scratch_word71]
    ldr q<blocked_coeff0>, [sp, #176] // @slothy:reads=[scratch_word22,scratch_word23]
    ldr q<blocked_coeff1>, [sp, #192] // @slothy:reads=[scratch_word24,scratch_word25]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #576] // @slothy:writes=[scratch_word72]
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #584] // @slothy:writes=[scratch_word73]
    ldr q<blocked_coeff0>, [sp, #208] // @slothy:reads=[scratch_word26,scratch_word27]
    ldr q<blocked_coeff1>, [sp, #224] // @slothy:reads=[scratch_word28,scratch_word29]
    smull v<difference>.2d, v<delta_left0>.2s, v<delta_right0>.s[0]
    smlal v<difference>.2d, v<cross_first>.2s, v<delta_right0>.s[1]
    ldr q<lo>, [sp, #112] // @slothy:reads=[scratch_word14,scratch_word15]
    sub v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<difference>.2d
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<lo>.2d
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<diag1_0>.2d
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #592] // @slothy:writes=[scratch_word74]
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #600] // @slothy:writes=[scratch_word75]
    ldr q<blocked_coeff0>, [sp, #240] // @slothy:reads=[scratch_word30,scratch_word31]
    smull2 v<difference>.2d, v<delta_left0>.4s, v<delta_right0>.s[0]
    smlal v<difference>.2d, v<cross_shift0>.2s, v<delta_right0>.s[1]
    smlal v<difference>.2d, v<delta_left0>.2s, v<delta_right0>.s[2]
    smlal v<difference>.2d, v<cross_first>.2s, v<delta_right0>.s[3]
    ldr q<lo>, [sp, #128] // @slothy:reads=[scratch_word16,scratch_word17]
    sub v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<difference>.2d
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<lo>.2d
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<diag1_1>.2d
    ldr q<blocked_coeff1>, [sp, #256] // @slothy:reads=[scratch_word32,scratch_word33]
    smull v<difference>.2d, v<delta_left1>.2s, v<delta_right0>.s[0]
    smlal2 v<difference>.2d, v<cross_shift0>.4s, v<delta_right0>.s[1]
    smlal2 v<difference>.2d, v<delta_left0>.4s, v<delta_right0>.s[2]
    smlal v<difference>.2d, v<cross_shift0>.2s, v<delta_right0>.s[3]
    smlal v<difference>.2d, v<delta_left0>.2s, v<delta_right1>.s[0]
    smlal v<difference>.2d, v<cross_first>.2s, v<delta_right1>.s[1]
    ldr q<lo>, [sp, #144] // @slothy:reads=[scratch_word18,scratch_word19]
    sub v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<difference>.2d
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<lo>.2d
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<diag1_2>.2d
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #608] // @slothy:writes=[scratch_word76]
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #616] // @slothy:writes=[scratch_word77]
    ldr q<blocked_coeff0>, [sp, #272] // @slothy:reads=[scratch_word34,scratch_word35]
    smull2 v<difference>.2d, v<delta_left1>.4s, v<delta_right0>.s[0]
    smlal v<difference>.2d, v<cross_shift1>.2s, v<delta_right0>.s[1]
    smlal v<difference>.2d, v<delta_left1>.2s, v<delta_right0>.s[2]
    smlal2 v<difference>.2d, v<cross_shift0>.4s, v<delta_right0>.s[3]
    smlal2 v<difference>.2d, v<delta_left0>.4s, v<delta_right1>.s[0]
    smlal v<difference>.2d, v<cross_shift0>.2s, v<delta_right1>.s[1]
    smlal v<difference>.2d, v<delta_left0>.2s, v<delta_right1>.s[2]
    smlal v<difference>.2d, v<cross_first>.2s, v<delta_right1>.s[3]
    ldr q<lo>, [sp, #160] // @slothy:reads=[scratch_word20,scratch_word21]
    sub v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<difference>.2d
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<lo>.2d
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<diag1_3>.2d
    ldr q<blocked_coeff1>, [sp, #288] // @slothy:reads=[scratch_word36,scratch_word37]
    smull v<difference>.2d, v<delta_left2>.2s, v<delta_right0>.s[0]
    smlal2 v<difference>.2d, v<cross_shift1>.4s, v<delta_right0>.s[1]
    smlal2 v<difference>.2d, v<delta_left1>.4s, v<delta_right0>.s[2]
    smlal v<difference>.2d, v<cross_shift1>.2s, v<delta_right0>.s[3]
    smlal v<difference>.2d, v<delta_left1>.2s, v<delta_right1>.s[0]
    smlal2 v<difference>.2d, v<cross_shift0>.4s, v<delta_right1>.s[1]
    smlal2 v<difference>.2d, v<delta_left0>.4s, v<delta_right1>.s[2]
    smlal v<difference>.2d, v<cross_shift0>.2s, v<delta_right1>.s[3]
    smlal v<difference>.2d, v<delta_left0>.2s, v<delta_right2>.s[0]
    smlal v<difference>.2d, v<cross_first>.2s, v<delta_right2>.s[1]
    ldr q<lo>, [sp, #176] // @slothy:reads=[scratch_word22,scratch_word23]
    sub v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<difference>.2d
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<lo>.2d
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<diag1_4>.2d
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #624] // @slothy:writes=[scratch_word78]
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #632] // @slothy:writes=[scratch_word79]
    ldr q<blocked_coeff0>, [sp, #304] // @slothy:reads=[scratch_word38,scratch_word39]
    smull2 v<difference>.2d, v<delta_left2>.4s, v<delta_right0>.s[0]
    smlal v<difference>.2d, v<cross_shift2>.2s, v<delta_right0>.s[1]
    smlal v<difference>.2d, v<delta_left2>.2s, v<delta_right0>.s[2]
    smlal2 v<difference>.2d, v<cross_shift1>.4s, v<delta_right0>.s[3]
    smlal2 v<difference>.2d, v<delta_left1>.4s, v<delta_right1>.s[0]
    smlal v<difference>.2d, v<cross_shift1>.2s, v<delta_right1>.s[1]
    smlal v<difference>.2d, v<delta_left1>.2s, v<delta_right1>.s[2]
    smlal2 v<difference>.2d, v<cross_shift0>.4s, v<delta_right1>.s[3]
    smlal2 v<difference>.2d, v<delta_left0>.4s, v<delta_right2>.s[0]
    smlal v<difference>.2d, v<cross_shift0>.2s, v<delta_right2>.s[1]
    smlal v<difference>.2d, v<delta_left0>.2s, v<delta_right2>.s[2]
    smlal v<difference>.2d, v<cross_first>.2s, v<delta_right2>.s[3]
    ldr q<lo>, [sp, #192] // @slothy:reads=[scratch_word24,scratch_word25]
    sub v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<difference>.2d
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<lo>.2d
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<diag1_5>.2d
    ldr q<blocked_coeff1>, [sp, #320] // @slothy:reads=[scratch_word40,scratch_word41]
    smull v<difference>.2d, v<delta_left3>.2s, v<delta_right0>.s[0]
    smlal2 v<difference>.2d, v<cross_shift2>.4s, v<delta_right0>.s[1]
    smlal2 v<difference>.2d, v<delta_left2>.4s, v<delta_right0>.s[2]
    smlal v<difference>.2d, v<cross_shift2>.2s, v<delta_right0>.s[3]
    smlal v<difference>.2d, v<delta_left2>.2s, v<delta_right1>.s[0]
    smlal2 v<difference>.2d, v<cross_shift1>.4s, v<delta_right1>.s[1]
    smlal2 v<difference>.2d, v<delta_left1>.4s, v<delta_right1>.s[2]
    smlal v<difference>.2d, v<cross_shift1>.2s, v<delta_right1>.s[3]
    smlal v<difference>.2d, v<delta_left1>.2s, v<delta_right2>.s[0]
    smlal2 v<difference>.2d, v<cross_shift0>.4s, v<delta_right2>.s[1]
    smlal2 v<difference>.2d, v<delta_left0>.4s, v<delta_right2>.s[2]
    smlal v<difference>.2d, v<cross_shift0>.2s, v<delta_right2>.s[3]
    smlal v<difference>.2d, v<delta_left0>.2s, v<delta_right3>.s[0]
    smlal v<difference>.2d, v<cross_first>.2s, v<delta_right3>.s[1]
    ldr q<lo>, [sp, #208] // @slothy:reads=[scratch_word26,scratch_word27]
    ldr q<hi>, [sp, #432] // @slothy:reads=[scratch_word54,scratch_word55]
    sub v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<difference>.2d
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<lo>.2d
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<hi>.2d
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #640] // @slothy:writes=[scratch_word80]
    ldr d<fold_lower_digits>, [sp, #544] // @slothy:reads=[scratch_word68]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, #0x2000
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    mov x<fold_word0>, x<fold_chunk>
    smull v<difference>.2d, v<cross_shift3>.2s, v<delta_right0>.s[1]
    smlal v<difference>.2d, v<delta_left3>.2s, v<delta_right0>.s[2]
    smlal2 v<difference>.2d, v<cross_shift2>.4s, v<delta_right0>.s[3]
    smlal2 v<difference>.2d, v<delta_left2>.4s, v<delta_right1>.s[0]
    smlal v<difference>.2d, v<cross_shift2>.2s, v<delta_right1>.s[1]
    smlal v<difference>.2d, v<delta_left2>.2s, v<delta_right1>.s[2]
    smlal2 v<difference>.2d, v<cross_shift1>.4s, v<delta_right1>.s[3]
    smlal2 v<difference>.2d, v<delta_left1>.4s, v<delta_right2>.s[0]
    smlal v<difference>.2d, v<cross_shift1>.2s, v<delta_right2>.s[1]
    smlal v<difference>.2d, v<delta_left1>.2s, v<delta_right2>.s[2]
    smlal2 v<difference>.2d, v<cross_shift0>.4s, v<delta_right2>.s[3]
    smlal2 v<difference>.2d, v<delta_left0>.4s, v<delta_right3>.s[0]
    smlal v<difference>.2d, v<cross_shift0>.2s, v<delta_right3>.s[1]
    ldr q<lo>, [sp, #224] // @slothy:reads=[scratch_word28,scratch_word29]
    ldr q<hi>, [sp, #448] // @slothy:reads=[scratch_word56,scratch_word57]
    sub v<blocked_coeff0>.2d, v<diag1_0>.2d, v<difference>.2d
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<lo>.2d
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<hi>.2d
    smull v<difference>.2d, v<cross_shift3>.2s, v<delta_right0>.s[3]
    smlal v<difference>.2d, v<delta_left3>.2s, v<delta_right1>.s[0]
    smlal2 v<difference>.2d, v<cross_shift2>.4s, v<delta_right1>.s[1]
    smlal2 v<difference>.2d, v<delta_left2>.4s, v<delta_right1>.s[2]
    smlal v<difference>.2d, v<cross_shift2>.2s, v<delta_right1>.s[3]
    smlal v<difference>.2d, v<delta_left2>.2s, v<delta_right2>.s[0]
    smlal2 v<difference>.2d, v<cross_shift1>.4s, v<delta_right2>.s[1]
    smlal2 v<difference>.2d, v<delta_left1>.4s, v<delta_right2>.s[2]
    smlal v<difference>.2d, v<cross_shift1>.2s, v<delta_right2>.s[3]
    smlal v<difference>.2d, v<delta_left1>.2s, v<delta_right3>.s[0]
    smlal2 v<difference>.2d, v<cross_shift0>.4s, v<delta_right3>.s[1]
    ldr q<lo>, [sp, #240] // @slothy:reads=[scratch_word30,scratch_word31]
    ldr q<hi>, [sp, #464] // @slothy:reads=[scratch_word58,scratch_word59]
    sub v<blocked_coeff1>.2d, v<diag1_1>.2d, v<difference>.2d
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<lo>.2d
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<hi>.2d
    ldr d<fold_lower_digits>, [sp, #552] // @slothy:reads=[scratch_word69]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word0>, x<fold_word0>, x<fold_chunk>, lsl #58
    lsr x<fold_word1>, x<fold_chunk>, #6
    ldr d<fold_lower_digits>, [sp, #560] // @slothy:reads=[scratch_word70]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word1>, x<fold_word1>, x<fold_chunk>, lsl #52
    lsr x<fold_word2>, x<fold_chunk>, #12
    smull v<difference>.2d, v<cross_shift3>.2s, v<delta_right1>.s[1]
    smlal v<difference>.2d, v<delta_left3>.2s, v<delta_right1>.s[2]
    smlal2 v<difference>.2d, v<cross_shift2>.4s, v<delta_right1>.s[3]
    smlal2 v<difference>.2d, v<delta_left2>.4s, v<delta_right2>.s[0]
    smlal v<difference>.2d, v<cross_shift2>.2s, v<delta_right2>.s[1]
    smlal v<difference>.2d, v<delta_left2>.2s, v<delta_right2>.s[2]
    smlal2 v<difference>.2d, v<cross_shift1>.4s, v<delta_right2>.s[3]
    smlal2 v<difference>.2d, v<delta_left1>.4s, v<delta_right3>.s[0]
    smlal v<difference>.2d, v<cross_shift1>.2s, v<delta_right3>.s[1]
    ldr q<lo>, [sp, #256] // @slothy:reads=[scratch_word32,scratch_word33]
    ldr q<hi>, [sp, #480] // @slothy:reads=[scratch_word60,scratch_word61]
    sub v<blocked_coeff0>.2d, v<diag1_2>.2d, v<difference>.2d
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<lo>.2d
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<hi>.2d
    smull v<difference>.2d, v<cross_shift3>.2s, v<delta_right1>.s[3]
    smlal v<difference>.2d, v<delta_left3>.2s, v<delta_right2>.s[0]
    smlal2 v<difference>.2d, v<cross_shift2>.4s, v<delta_right2>.s[1]
    smlal2 v<difference>.2d, v<delta_left2>.4s, v<delta_right2>.s[2]
    smlal v<difference>.2d, v<cross_shift2>.2s, v<delta_right2>.s[3]
    smlal v<difference>.2d, v<delta_left2>.2s, v<delta_right3>.s[0]
    smlal2 v<difference>.2d, v<cross_shift1>.4s, v<delta_right3>.s[1]
    ldr q<lo>, [sp, #272] // @slothy:reads=[scratch_word34,scratch_word35]
    ldr q<hi>, [sp, #496] // @slothy:reads=[scratch_word62,scratch_word63]
    sub v<blocked_coeff1>.2d, v<diag1_3>.2d, v<difference>.2d
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<lo>.2d
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<hi>.2d
    ldr d<fold_lower_digits>, [sp, #568] // @slothy:reads=[scratch_word71]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word2>, x<fold_word2>, x<fold_chunk>, lsl #46
    lsr x<fold_word3>, x<fold_chunk>, #18
    ldr d<fold_lower_digits>, [sp, #576] // @slothy:reads=[scratch_word72]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word3>, x<fold_word3>, x<fold_chunk>, lsl #40
    lsr x<fold_word4>, x<fold_chunk>, #24
    smull v<difference>.2d, v<cross_shift3>.2s, v<delta_right2>.s[1]
    smlal v<difference>.2d, v<delta_left3>.2s, v<delta_right2>.s[2]
    smlal2 v<difference>.2d, v<cross_shift2>.4s, v<delta_right2>.s[3]
    smlal2 v<difference>.2d, v<delta_left2>.4s, v<delta_right3>.s[0]
    smlal v<difference>.2d, v<cross_shift2>.2s, v<delta_right3>.s[1]
    ldr q<lo>, [sp, #288] // @slothy:reads=[scratch_word36,scratch_word37]
    ldr q<hi>, [sp, #512] // @slothy:reads=[scratch_word64,scratch_word65]
    sub v<blocked_coeff0>.2d, v<diag1_4>.2d, v<difference>.2d
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<lo>.2d
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<hi>.2d
    smull v<difference>.2d, v<cross_shift3>.2s, v<delta_right2>.s[3]
    smlal v<difference>.2d, v<delta_left3>.2s, v<delta_right3>.s[0]
    smlal2 v<difference>.2d, v<cross_shift2>.4s, v<delta_right3>.s[1]
    ldr q<lo>, [sp, #304] // @slothy:reads=[scratch_word38,scratch_word39]
    ldr q<hi>, [sp, #528] // @slothy:reads=[scratch_word66,scratch_word67]
    sub v<blocked_coeff1>.2d, v<diag1_5>.2d, v<difference>.2d
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<lo>.2d
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<hi>.2d
    ldr d<fold_lower_digits>, [sp, #584] // @slothy:reads=[scratch_word73]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word4>, x<fold_word4>, x<fold_chunk>, lsl #34
    lsr x<fold_word5>, x<fold_chunk>, #30
    ldr d<fold_lower_digits>, [sp, #592] // @slothy:reads=[scratch_word74]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word5>, x<fold_word5>, x<fold_chunk>, lsl #28
    lsr x<fold_word6>, x<fold_chunk>, #36
    ldr q<blocked_coeff0>, [sp, #432] // @slothy:reads=[scratch_word54,scratch_word55]
    smull v<difference>.2d, v<cross_shift3>.2s, v<delta_right3>.s[1]
    ldr q<lo>, [sp, #320] // @slothy:reads=[scratch_word40,scratch_word41]
    sub v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<difference>.2d
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<lo>.2d
    ldr q<blocked_coeff1>, [sp, #448] // @slothy:reads=[scratch_word56,scratch_word57]
    ldr d<fold_lower_digits>, [sp, #600] // @slothy:reads=[scratch_word75]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word6>, x<fold_word6>, x<fold_chunk>, lsl #22
    lsr x<fold_word7>, x<fold_chunk>, #42
    ldr d<fold_lower_digits>, [sp, #608] // @slothy:reads=[scratch_word76]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word7>, x<fold_word7>, x<fold_chunk>, lsl #16
    lsr x<fold_word8>, x<fold_chunk>, #48
    ldr q<blocked_coeff0>, [sp, #464] // @slothy:reads=[scratch_word58,scratch_word59]
    ldr q<blocked_coeff1>, [sp, #480] // @slothy:reads=[scratch_word60,scratch_word61]
    ldr d<fold_lower_digits>, [sp, #616] // @slothy:reads=[scratch_word77]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word8>, x<fold_word8>, x<fold_chunk>, lsl #10
    lsr x<fold_word9>, x<fold_chunk>, #54
    ldr d<fold_lower_digits>, [sp, #624] // @slothy:reads=[scratch_word78]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word9>, x<fold_word9>, x<fold_chunk>, lsl #4
    ldr q<blocked_coeff0>, [sp, #496] // @slothy:reads=[scratch_word62,scratch_word63]
    ldr q<blocked_coeff1>, [sp, #512] // @slothy:reads=[scratch_word64,scratch_word65]
    ldr d<fold_lower_digits>, [sp, #632] // @slothy:reads=[scratch_word79]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word9>, x<fold_word9>, x<fold_chunk>, lsl #62
    lsr x<fold_word10>, x<fold_chunk>, #2
    ldr d<fold_lower_digits>, [sp, #640] // @slothy:reads=[scratch_word80]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word10>, x<fold_word10>, x<fold_chunk>, lsl #56
    lsr x<fold_word11>, x<fold_chunk>, #8
    ldr q<blocked_coeff0>, [sp, #528] // @slothy:reads=[scratch_word66,scratch_word67]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    orr x<fold_word11>, x<fold_word11>, x<fold_even>, lsl #50
    lsr x<fold_word12>, x<fold_even>, #14
    eor x<last_multiplier>, x<fold_word0>, #0x2000
    sbfx x<last_multiplier>, x<last_multiplier>, #0, #14
    mul x<correction_lo>, x<last_multiplier>, x<fold_scalar_factor>
    extr x<quotient0>, x<fold_word1>, x<fold_word0>, #14
    extr x<quotient1>, x<fold_word2>, x<fold_word1>, #14
    extr x<quotient2>, x<fold_word3>, x<fold_word2>, #14
    extr x<quotient3>, x<fold_word4>, x<fold_word3>, #14
    extr x<quotient4>, x<fold_word5>, x<fold_word4>, #14
    extr x<quotient5>, x<fold_word6>, x<fold_word5>, #14
    extr x<quotient6>, x<fold_word7>, x<fold_word6>, #14
    extr x<quotient7>, x<fold_word8>, x<fold_word7>, #14
    extr x<quotient8>, x<fold_word9>, x<fold_word8>, #14
    extr x<quotient9>, x<fold_word10>, x<fold_word9>, #14
    extr x<quotient10>, x<fold_word11>, x<fold_word10>, #14
    extr x<quotient11>, x<fold_word12>, x<fold_word11>, #14
    add x<quotient11>, x<quotient11>, x<correction_lo>, lsl #36
    movz x4, #62912, lsl #48
    and x4, x4, x<quotient11>, asr #63
    lsr x3, x<quotient11>, #63
    subs x<quotient0>, x<quotient0>, x3
    str x<quotient0>, [x0, #0] // @slothy:writes=[field_buffers]
    sbcs x<quotient1>, x<quotient1>, xzr
    str x<quotient1>, [x0, #8] // @slothy:writes=[field_buffers]
    sbcs x<quotient2>, x<quotient2>, xzr
    str x<quotient2>, [x0, #16] // @slothy:writes=[field_buffers]
    sbcs x<quotient3>, x<quotient3>, xzr
    str x<quotient3>, [x0, #24] // @slothy:writes=[field_buffers]
    sbcs x<quotient4>, x<quotient4>, xzr
    str x<quotient4>, [x0, #32] // @slothy:writes=[field_buffers]
    sbcs x<quotient5>, x<quotient5>, xzr
    str x<quotient5>, [x0, #40] // @slothy:writes=[field_buffers]
    sbcs x<quotient6>, x<quotient6>, xzr
    str x<quotient6>, [x0, #48] // @slothy:writes=[field_buffers]
    sbcs x<quotient7>, x<quotient7>, xzr
    str x<quotient7>, [x0, #56] // @slothy:writes=[field_buffers]
    sbcs x<quotient8>, x<quotient8>, xzr
    str x<quotient8>, [x0, #64] // @slothy:writes=[field_buffers]
    sbcs x<quotient9>, x<quotient9>, xzr
    str x<quotient9>, [x0, #72] // @slothy:writes=[field_buffers]
    sbcs x<quotient10>, x<quotient10>, xzr
    str x<quotient10>, [x0, #80] // @slothy:writes=[field_buffers]
    sbc x<quotient11>, x<quotient11>, x4
    str x<quotient11>, [x0, #88] // @slothy:writes=[field_buffers]
slothy_zone0_end:

    ldp x19, x20, [sp, #0]
    ldp x21, x22, [sp, #16]
    ldp x23, x24, [sp, #32]
    ldp d8, d9, [sp, #48]
    ldp d10, d11, [sp, #64]
    ldp d12, d13, [sp, #80]
    ldp d14, d15, [sp, #96]
    add sp, sp, #656
    ret
.size fe41t2p758m1_montmul, .-fe41t2p758m1_montmul
.section .note.GNU-stack,"",%progbits
