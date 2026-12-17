// @id: gf_sat64_41t2p758m1_fp_montmul__7
// @tags: sat64, fp, montmul, ucano-ucano, fixed-scratch, neon, fmov-pack
// @parent: gf_sat64_41t2p758m1_fp_montmul__5
// @parent-recipe: neon-direct-quotient-centered-karatsuba-fold-digits29-rotation2-direct-windows-compact-tail2-raw-low-fold-both-block3
// @transform: zip32-0-shift1-word1
// @transform: T1039/views/0.1
// @note: Share invariant register views across their consumers and remove 2 repeated definitions. Combine split high words with UZP1. Keep the folded product and the quotient in registers.
// @sat64-frame: 752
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
    sub sp, sp, #752
    stp x19, x20, [sp, #0]
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp d8, d9, [sp, #48]
    stp d10, d11, [sp, #64]
    stp d12, d13, [sp, #80]
    stp d14, d15, [sp, #96]

// Fold, cancel the small power of two, and canonicalize the resident quotient.
slothy_zone0_begin:
    movi v<hold_view0>.16b, #0
    movi v<tile0_left_mask>.16b, #255
    ushr v<tile0_left_mask>.4s, v<tile0_left_mask>.4s, #3
    ldr q<group_data>, [x1, #0] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<tile0_left0>.16b, v<digits>.16b, v<tile0_left_mask>.16b
    ldr q<group_data>, [x1, #14] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<tile0_left1>.16b, v<digits>.16b, v<tile0_left_mask>.16b
    ldr q<group_data>, [x1, #29] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<tile0_left2>.16b, v<digits>.16b, v<tile0_left_mask>.16b
    ldr q<group_data>, [x1, #43] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<tile0_left3>.16b, v<digits>.16b, v<tile0_left_mask>.16b
    mov x<hold_view1>, #0
    ins v<tile0_left3>.d[1], x<hold_view1>
    movi v<tile0_right_mask>.16b, #255
    ushr v<tile0_right_mask>.4s, v<tile0_right_mask>.4s, #3
    ldr q<group_data>, [x2, #0] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<tile0_right0>.16b, v<digits>.16b, v<tile0_right_mask>.16b
    ldr q<group_data>, [x2, #14] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<tile0_right1>.16b, v<digits>.16b, v<tile0_right_mask>.16b
    ldr q<group_data>, [x2, #29] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<tile0_right2>.16b, v<digits>.16b, v<tile0_right_mask>.16b
    ldr q<group_data>, [x2, #43] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<tile0_right3>.16b, v<digits>.16b, v<tile0_right_mask>.16b
    ins v<tile0_right3>.d[1], x<hold_view1>
    ext v<tile0_first>.16b, v<hold_view0>.16b, v<tile0_left0>.16b, #12
    ext v<tile0_shift0>.16b, v<tile0_left0>.16b, v<tile0_left1>.16b, #4
    ext v<tile0_shift1>.16b, v<tile0_left1>.16b, v<tile0_left2>.16b, #4
    ext v<tile0_shift2>.16b, v<tile0_left2>.16b, v<tile0_left3>.16b, #4
    ext v<tile0_shift3>.16b, v<tile0_left3>.16b, v<hold_view0>.16b, #4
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
    ldr q<group_data>, [x1, #50] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #8
    ushr v<lower_data>.2d, v<group_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<tile1_left0>.16b, v<digits>.16b, v<tile1_left_mask>.16b
    ldr q<group_data>, [x1, #65] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #2
    ushr v<upper_data>.2d, v<upper_data>.2d, #4
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<tile1_left1>.16b, v<digits>.16b, v<tile1_left_mask>.16b
    ldr q<group_data>, [x1, #79] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #8
    ushr v<lower_data>.2d, v<group_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<tile1_left2>.16b, v<digits>.16b, v<tile1_left_mask>.16b
    ldr d<tile1_left3>, [x1, #88] // @slothy:reads=[field_buffers]
    ushr v<tile1_left3>.2d, v<tile1_left3>.2d, #50
    movi v<tile1_right_mask>.16b, #255
    ushr v<tile1_right_mask>.4s, v<tile1_right_mask>.4s, #3
    ldr q<group_data>, [x2, #50] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #8
    ushr v<lower_data>.2d, v<group_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<tile1_right0>.16b, v<digits>.16b, v<tile1_right_mask>.16b
    ldr q<group_data>, [x2, #65] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #2
    ushr v<upper_data>.2d, v<upper_data>.2d, #4
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<tile1_right1>.16b, v<digits>.16b, v<tile1_right_mask>.16b
    ldr q<group_data>, [x2, #79] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #8
    ushr v<lower_data>.2d, v<group_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<tile1_right2>.16b, v<digits>.16b, v<tile1_right_mask>.16b
    ldr d<tile1_right3>, [x2, #88] // @slothy:reads=[field_buffers]
    ushr v<tile1_right3>.2d, v<tile1_right3>.2d, #50
    ext v<tile1_first>.16b, v<hold_view0>.16b, v<tile1_left0>.16b, #12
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
    smull v<diag1_6>.2d, v<tile1_left3>.2s, v<tile1_right0>.s[0]
    smlal2 v<diag1_6>.2d, v<tile1_shift2>.4s, v<tile1_right0>.s[1]
    smlal2 v<diag1_6>.2d, v<tile1_left2>.4s, v<tile1_right0>.s[2]
    smlal v<diag1_6>.2d, v<tile1_shift2>.2s, v<tile1_right0>.s[3]
    smlal v<diag1_6>.2d, v<tile1_left2>.2s, v<tile1_right1>.s[0]
    smlal2 v<diag1_6>.2d, v<tile1_shift1>.4s, v<tile1_right1>.s[1]
    smlal2 v<diag1_6>.2d, v<tile1_left1>.4s, v<tile1_right1>.s[2]
    smlal v<diag1_6>.2d, v<tile1_shift1>.2s, v<tile1_right1>.s[3]
    smlal v<diag1_6>.2d, v<tile1_left1>.2s, v<tile1_right2>.s[0]
    smlal2 v<diag1_6>.2d, v<tile1_shift0>.4s, v<tile1_right2>.s[1]
    smlal2 v<diag1_6>.2d, v<tile1_left0>.4s, v<tile1_right2>.s[2]
    smlal v<diag1_6>.2d, v<tile1_shift0>.2s, v<tile1_right2>.s[3]
    smlal v<diag1_6>.2d, v<tile1_left0>.2s, v<tile1_right3>.s[0]
    smull v<diag1_7>.2d, v<tile1_left3>.2s, v<tile1_right0>.s[2]
    smlal2 v<diag1_7>.2d, v<tile1_shift2>.4s, v<tile1_right0>.s[3]
    smlal2 v<diag1_7>.2d, v<tile1_left2>.4s, v<tile1_right1>.s[0]
    smlal v<diag1_7>.2d, v<tile1_shift2>.2s, v<tile1_right1>.s[1]
    smlal v<diag1_7>.2d, v<tile1_left2>.2s, v<tile1_right1>.s[2]
    smlal2 v<diag1_7>.2d, v<tile1_shift1>.4s, v<tile1_right1>.s[3]
    smlal2 v<diag1_7>.2d, v<tile1_left1>.4s, v<tile1_right2>.s[0]
    smlal v<diag1_7>.2d, v<tile1_shift1>.2s, v<tile1_right2>.s[1]
    smlal v<diag1_7>.2d, v<tile1_left1>.2s, v<tile1_right2>.s[2]
    smlal2 v<diag1_7>.2d, v<tile1_shift0>.4s, v<tile1_right2>.s[3]
    smlal2 v<diag1_7>.2d, v<tile1_left0>.4s, v<tile1_right3>.s[0]
    smull v<diag1_8>.2d, v<tile1_left3>.2s, v<tile1_right1>.s[0]
    smlal2 v<diag1_8>.2d, v<tile1_shift2>.4s, v<tile1_right1>.s[1]
    smlal2 v<diag1_8>.2d, v<tile1_left2>.4s, v<tile1_right1>.s[2]
    smlal v<diag1_8>.2d, v<tile1_shift2>.2s, v<tile1_right1>.s[3]
    smlal v<diag1_8>.2d, v<tile1_left2>.2s, v<tile1_right2>.s[0]
    smlal2 v<diag1_8>.2d, v<tile1_shift1>.4s, v<tile1_right2>.s[1]
    smlal2 v<diag1_8>.2d, v<tile1_left1>.4s, v<tile1_right2>.s[2]
    smlal v<diag1_8>.2d, v<tile1_shift1>.2s, v<tile1_right2>.s[3]
    smlal v<diag1_8>.2d, v<tile1_left1>.2s, v<tile1_right3>.s[0]
    smull v<diag1_9>.2d, v<tile1_left3>.2s, v<tile1_right1>.s[2]
    smlal2 v<diag1_9>.2d, v<tile1_shift2>.4s, v<tile1_right1>.s[3]
    smlal2 v<diag1_9>.2d, v<tile1_left2>.4s, v<tile1_right2>.s[0]
    smlal v<diag1_9>.2d, v<tile1_shift2>.2s, v<tile1_right2>.s[1]
    smlal v<diag1_9>.2d, v<tile1_left2>.2s, v<tile1_right2>.s[2]
    smlal2 v<diag1_9>.2d, v<tile1_shift1>.4s, v<tile1_right2>.s[3]
    smlal2 v<diag1_9>.2d, v<tile1_left1>.4s, v<tile1_right3>.s[0]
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
    ext v<cross_first>.16b, v<hold_view0>.16b, v<delta_left0>.16b, #12
    ext v<cross_shift0>.16b, v<delta_left0>.16b, v<delta_left1>.16b, #4
    ext v<cross_shift1>.16b, v<delta_left1>.16b, v<delta_left2>.16b, #4
    ext v<cross_shift2>.16b, v<delta_left2>.16b, v<delta_left3>.16b, #4
    ext v<cross_shift3>.16b, v<delta_left3>.16b, v<hold_view0>.16b, #4
    movz x<fold_scalar_factor>, #656
    dup v<fold_factor>.4s, w<fold_scalar_factor>
    shl v<fold_high_factor>.4s, v<fold_factor>.4s, #3
    ldr q<blocked_coeff0>, [sp, #112] // @slothy:reads=[scratch_word14,scratch_word15]
    ldr q<blocked_coeff1>, [sp, #128] // @slothy:reads=[scratch_word16,scratch_word17]
    ldr q<blocked_coeff2>, [sp, #144] // @slothy:reads=[scratch_word18,scratch_word19]
    str q<blocked_coeff0>, [sp, #544] // @slothy:writes=[scratch_word68,scratch_word69]
    str q<blocked_coeff1>, [sp, #560] // @slothy:writes=[scratch_word70,scratch_word71]
    str q<blocked_coeff2>, [sp, #576] // @slothy:writes=[scratch_word72,scratch_word73]
    ldr q<blocked_coeff0>, [sp, #160] // @slothy:reads=[scratch_word20,scratch_word21]
    ldr q<blocked_coeff1>, [sp, #176] // @slothy:reads=[scratch_word22,scratch_word23]
    ldr q<blocked_coeff2>, [sp, #192] // @slothy:reads=[scratch_word24,scratch_word25]
    str q<blocked_coeff0>, [sp, #592] // @slothy:writes=[scratch_word74,scratch_word75]
    str q<blocked_coeff1>, [sp, #608] // @slothy:writes=[scratch_word76,scratch_word77]
    str q<blocked_coeff2>, [sp, #624] // @slothy:writes=[scratch_word78,scratch_word79]
    ldr q<blocked_coeff0>, [sp, #208] // @slothy:reads=[scratch_word26,scratch_word27]
    ldr q<blocked_coeff1>, [sp, #224] // @slothy:reads=[scratch_word28,scratch_word29]
    smull v<difference>.2d, v<delta_left0>.2s, v<delta_right0>.s[0]
    smlal v<difference>.2d, v<cross_first>.2s, v<delta_right0>.s[1]
    ldr q<lo>, [sp, #112] // @slothy:reads=[scratch_word14,scratch_word15]
    sub v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<difference>.2d
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<lo>.2d
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<diag1_0>.2d
    ldr q<blocked_coeff2>, [sp, #240] // @slothy:reads=[scratch_word30,scratch_word31]
    smull2 v<difference>.2d, v<delta_left0>.4s, v<delta_right0>.s[0]
    smlal v<difference>.2d, v<cross_shift0>.2s, v<delta_right0>.s[1]
    smlal v<difference>.2d, v<delta_left0>.2s, v<delta_right0>.s[2]
    smlal v<difference>.2d, v<cross_first>.2s, v<delta_right0>.s[3]
    ldr q<lo>, [sp, #128] // @slothy:reads=[scratch_word16,scratch_word17]
    sub v<blocked_coeff2>.2d, v<blocked_coeff2>.2d, v<difference>.2d
    add v<blocked_coeff2>.2d, v<blocked_coeff2>.2d, v<lo>.2d
    add v<blocked_coeff2>.2d, v<blocked_coeff2>.2d, v<diag1_1>.2d
    str q<blocked_coeff0>, [sp, #640] // @slothy:writes=[scratch_word80,scratch_word81]
    str q<blocked_coeff1>, [sp, #656] // @slothy:writes=[scratch_word82,scratch_word83]
    str q<blocked_coeff2>, [sp, #672] // @slothy:writes=[scratch_word84,scratch_word85]
    ldr q<blocked_coeff0>, [sp, #256] // @slothy:reads=[scratch_word32,scratch_word33]
    smull v<difference>.2d, v<delta_left1>.2s, v<delta_right0>.s[0]
    smlal2 v<difference>.2d, v<cross_shift0>.4s, v<delta_right0>.s[1]
    smlal2 v<difference>.2d, v<delta_left0>.4s, v<delta_right0>.s[2]
    smlal v<difference>.2d, v<cross_shift0>.2s, v<delta_right0>.s[3]
    smlal v<difference>.2d, v<delta_left0>.2s, v<delta_right1>.s[0]
    smlal v<difference>.2d, v<cross_first>.2s, v<delta_right1>.s[1]
    ldr q<lo>, [sp, #144] // @slothy:reads=[scratch_word18,scratch_word19]
    sub v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<difference>.2d
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<lo>.2d
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<diag1_2>.2d
    ldr q<blocked_coeff1>, [sp, #272] // @slothy:reads=[scratch_word34,scratch_word35]
    smull2 v<difference>.2d, v<delta_left1>.4s, v<delta_right0>.s[0]
    smlal v<difference>.2d, v<cross_shift1>.2s, v<delta_right0>.s[1]
    smlal v<difference>.2d, v<delta_left1>.2s, v<delta_right0>.s[2]
    smlal2 v<difference>.2d, v<cross_shift0>.4s, v<delta_right0>.s[3]
    smlal2 v<difference>.2d, v<delta_left0>.4s, v<delta_right1>.s[0]
    smlal v<difference>.2d, v<cross_shift0>.2s, v<delta_right1>.s[1]
    smlal v<difference>.2d, v<delta_left0>.2s, v<delta_right1>.s[2]
    smlal v<difference>.2d, v<cross_first>.2s, v<delta_right1>.s[3]
    ldr q<lo>, [sp, #160] // @slothy:reads=[scratch_word20,scratch_word21]
    sub v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<difference>.2d
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<lo>.2d
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<diag1_3>.2d
    ldr q<blocked_coeff2>, [sp, #288] // @slothy:reads=[scratch_word36,scratch_word37]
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
    sub v<blocked_coeff2>.2d, v<blocked_coeff2>.2d, v<difference>.2d
    add v<blocked_coeff2>.2d, v<blocked_coeff2>.2d, v<lo>.2d
    add v<blocked_coeff2>.2d, v<blocked_coeff2>.2d, v<diag1_4>.2d
    str q<blocked_coeff0>, [sp, #688] // @slothy:writes=[scratch_word86,scratch_word87]
    str q<blocked_coeff1>, [sp, #704] // @slothy:writes=[scratch_word88,scratch_word89]
    str q<blocked_coeff2>, [sp, #720] // @slothy:writes=[scratch_word90,scratch_word91]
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
    sub v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<difference>.2d
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<lo>.2d
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<diag1_6>.2d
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
    sub v<blocked_coeff2>.2d, v<diag1_0>.2d, v<difference>.2d
    add v<blocked_coeff2>.2d, v<blocked_coeff2>.2d, v<lo>.2d
    add v<blocked_coeff2>.2d, v<blocked_coeff2>.2d, v<diag1_7>.2d
    str q<blocked_coeff0>, [sp, #736] // @slothy:writes=[scratch_word92,scratch_word93]
    umov w<fold_edge>, v<blocked_coeff0>.s[3]
    lsl x<fold_carry>, x<fold_edge>, #3
    ldr q<fold_raw0>, [sp, #544] // @slothy:reads=[scratch_word68,scratch_word69]
    ext v<fold_high>.16b, v<hold_view0>.16b, v<fold_raw0>.16b, #12
    uzp1 v<fold_both>.4s, v<fold_raw0>.4s, v<fold_high>.4s
    umlal v<blocked_coeff1>.2d, v<fold_both>.2s, v<fold_factor>.2s
    umlal2 v<blocked_coeff1>.2d, v<fold_both>.4s, v<fold_high_factor>.4s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, #0x2000
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    lsl x<fold_remainder>, x<fold_chunk>, #50
    lsr x<fold_word0>, x<fold_chunk>, #14
    ldr q<fold_raw1>, [sp, #560] // @slothy:reads=[scratch_word70,scratch_word71]
    ext v<fold_high>.16b, v<fold_raw0>.16b, v<fold_raw1>.16b, #12
    uzp1 v<fold_both>.4s, v<fold_raw1>.4s, v<fold_high>.4s
    umlal v<blocked_coeff2>.2d, v<fold_both>.2s, v<fold_factor>.2s
    umlal2 v<blocked_coeff2>.2d, v<fold_both>.4s, v<fold_high_factor>.4s
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word0>, x<fold_chunk>, #44, #20
    lsr x<fold_word1>, x<fold_chunk>, #20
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
    sub v<blocked_coeff0>.2d, v<diag1_1>.2d, v<difference>.2d
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<lo>.2d
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<diag1_8>.2d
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
    sub v<blocked_coeff1>.2d, v<diag1_2>.2d, v<difference>.2d
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<lo>.2d
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<diag1_9>.2d
    smull v<difference>.2d, v<cross_shift3>.2s, v<delta_right1>.s[3]
    smlal v<difference>.2d, v<delta_left3>.2s, v<delta_right2>.s[0]
    smlal2 v<difference>.2d, v<cross_shift2>.4s, v<delta_right2>.s[1]
    smlal2 v<difference>.2d, v<delta_left2>.4s, v<delta_right2>.s[2]
    smlal v<difference>.2d, v<cross_shift2>.2s, v<delta_right2>.s[3]
    smlal v<difference>.2d, v<delta_left2>.2s, v<delta_right3>.s[0]
    smlal2 v<difference>.2d, v<cross_shift1>.4s, v<delta_right3>.s[1]
    ldr q<lo>, [sp, #272] // @slothy:reads=[scratch_word34,scratch_word35]
    ldr q<hi>, [sp, #496] // @slothy:reads=[scratch_word62,scratch_word63]
    sub v<blocked_coeff2>.2d, v<diag1_3>.2d, v<difference>.2d
    add v<blocked_coeff2>.2d, v<blocked_coeff2>.2d, v<lo>.2d
    add v<blocked_coeff2>.2d, v<blocked_coeff2>.2d, v<hi>.2d
    ldr q<fold_raw0>, [sp, #576] // @slothy:reads=[scratch_word72,scratch_word73]
    ext v<fold_high>.16b, v<fold_raw1>.16b, v<fold_raw0>.16b, #12
    uzp1 v<fold_both>.4s, v<fold_raw0>.4s, v<fold_high>.4s
    umlal v<blocked_coeff0>.2d, v<fold_both>.2s, v<fold_factor>.2s
    umlal2 v<blocked_coeff0>.2d, v<fold_both>.4s, v<fold_high_factor>.4s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word1>, x<fold_chunk>, #38, #26
    lsr x<fold_word2>, x<fold_chunk>, #26
    ldr q<fold_raw1>, [sp, #592] // @slothy:reads=[scratch_word74,scratch_word75]
    ext v<fold_high>.16b, v<fold_raw0>.16b, v<fold_raw1>.16b, #12
    uzp1 v<fold_both>.4s, v<fold_raw1>.4s, v<fold_high>.4s
    umlal v<blocked_coeff1>.2d, v<fold_both>.2s, v<fold_factor>.2s
    umlal2 v<blocked_coeff1>.2d, v<fold_both>.4s, v<fold_high_factor>.4s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word2>, x<fold_chunk>, #32, #32
    lsr x<fold_word3>, x<fold_chunk>, #32
    ldr q<fold_raw0>, [sp, #608] // @slothy:reads=[scratch_word76,scratch_word77]
    ext v<fold_high>.16b, v<fold_raw1>.16b, v<fold_raw0>.16b, #12
    uzp1 v<fold_both>.4s, v<fold_raw0>.4s, v<fold_high>.4s
    umlal v<blocked_coeff2>.2d, v<fold_both>.2s, v<fold_factor>.2s
    umlal2 v<blocked_coeff2>.2d, v<fold_both>.4s, v<fold_high_factor>.4s
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word3>, x<fold_chunk>, #26, #38
    lsr x<fold_word4>, x<fold_chunk>, #38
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
    smull v<difference>.2d, v<cross_shift3>.2s, v<delta_right3>.s[1]
    ldr q<lo>, [sp, #320] // @slothy:reads=[scratch_word40,scratch_word41]
    sub v<blocked_coeff2>.2d, v<diag1_6>.2d, v<difference>.2d
    add v<blocked_coeff2>.2d, v<blocked_coeff2>.2d, v<lo>.2d
    ldr q<fold_raw1>, [sp, #624] // @slothy:reads=[scratch_word78,scratch_word79]
    ext v<fold_high>.16b, v<fold_raw0>.16b, v<fold_raw1>.16b, #12
    uzp1 v<fold_both>.4s, v<fold_raw1>.4s, v<fold_high>.4s
    umlal v<blocked_coeff0>.2d, v<fold_both>.2s, v<fold_factor>.2s
    umlal2 v<blocked_coeff0>.2d, v<fold_both>.4s, v<fold_high_factor>.4s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word4>, x<fold_chunk>, #20, #44
    lsr x<fold_word5>, x<fold_chunk>, #44
    ldr q<fold_raw0>, [sp, #640] // @slothy:reads=[scratch_word80,scratch_word81]
    ext v<fold_high>.16b, v<fold_raw1>.16b, v<fold_raw0>.16b, #12
    uzp1 v<fold_both>.4s, v<fold_raw0>.4s, v<fold_high>.4s
    umlal v<blocked_coeff1>.2d, v<fold_both>.2s, v<fold_factor>.2s
    umlal2 v<blocked_coeff1>.2d, v<fold_both>.4s, v<fold_high_factor>.4s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word5>, x<fold_chunk>, #14, #50
    lsr x<fold_word6>, x<fold_chunk>, #50
    ldr q<fold_raw1>, [sp, #656] // @slothy:reads=[scratch_word82,scratch_word83]
    ext v<fold_high>.16b, v<fold_raw0>.16b, v<fold_raw1>.16b, #12
    uzp1 v<fold_both>.4s, v<fold_raw1>.4s, v<fold_high>.4s
    umlal v<blocked_coeff2>.2d, v<fold_both>.2s, v<fold_factor>.2s
    umlal2 v<blocked_coeff2>.2d, v<fold_both>.4s, v<fold_high_factor>.4s
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word6>, x<fold_chunk>, #8, #56
    lsr x<fold_word7>, x<fold_chunk>, #56
    ldr q<fold_raw0>, [sp, #672] // @slothy:reads=[scratch_word84,scratch_word85]
    ext v<fold_high>.16b, v<fold_raw1>.16b, v<fold_raw0>.16b, #12
    uzp1 v<fold_both>.4s, v<fold_raw0>.4s, v<fold_high>.4s
    umlal v<diag1_7>.2d, v<fold_both>.2s, v<fold_factor>.2s
    umlal2 v<diag1_7>.2d, v<fold_both>.4s, v<fold_high_factor>.4s
    umov x<fold_even>, v<diag1_7>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<diag1_7>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word7>, x<fold_chunk>, #2, #58
    ldr q<fold_raw1>, [sp, #688] // @slothy:reads=[scratch_word86,scratch_word87]
    ext v<fold_high>.16b, v<fold_raw0>.16b, v<fold_raw1>.16b, #12
    uzp1 v<fold_both>.4s, v<fold_raw1>.4s, v<fold_high>.4s
    umlal v<diag1_8>.2d, v<fold_both>.2s, v<fold_factor>.2s
    umlal2 v<diag1_8>.2d, v<fold_both>.4s, v<fold_high_factor>.4s
    umov x<fold_even>, v<diag1_8>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<diag1_8>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word7>, x<fold_chunk>, #60, #4
    lsr x<fold_word8>, x<fold_chunk>, #4
    ldr q<fold_raw0>, [sp, #704] // @slothy:reads=[scratch_word88,scratch_word89]
    ext v<fold_high>.16b, v<fold_raw1>.16b, v<fold_raw0>.16b, #12
    uzp1 v<fold_both>.4s, v<fold_raw0>.4s, v<fold_high>.4s
    umlal v<diag1_9>.2d, v<fold_both>.2s, v<fold_factor>.2s
    umlal2 v<diag1_9>.2d, v<fold_both>.4s, v<fold_high_factor>.4s
    umov x<fold_even>, v<diag1_9>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<diag1_9>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word8>, x<fold_chunk>, #54, #10
    lsr x<fold_word9>, x<fold_chunk>, #10
    ldr q<blocked_coeff0>, [sp, #496] // @slothy:reads=[scratch_word62,scratch_word63]
    ldr q<blocked_coeff1>, [sp, #512] // @slothy:reads=[scratch_word64,scratch_word65]
    ldr q<blocked_coeff2>, [sp, #528] // @slothy:reads=[scratch_word66,scratch_word67]
    ldr q<fold_raw1>, [sp, #720] // @slothy:reads=[scratch_word90,scratch_word91]
    ext v<fold_high>.16b, v<fold_raw0>.16b, v<fold_raw1>.16b, #12
    uzp1 v<fold_both>.4s, v<fold_raw1>.4s, v<fold_high>.4s
    umlal v<blocked_coeff0>.2d, v<fold_both>.2s, v<fold_factor>.2s
    umlal2 v<blocked_coeff0>.2d, v<fold_both>.4s, v<fold_high_factor>.4s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word9>, x<fold_chunk>, #48, #16
    lsr x<fold_word10>, x<fold_chunk>, #16
    ldr q<fold_raw0>, [sp, #736] // @slothy:reads=[scratch_word92,scratch_word93]
    ext v<fold_high>.16b, v<fold_raw1>.16b, v<fold_raw0>.16b, #12
    uzp1 v<fold_both>.4s, v<fold_raw0>.4s, v<fold_high>.4s
    umlal v<blocked_coeff1>.2d, v<fold_both>.2s, v<fold_factor>.2s
    umlal2 v<blocked_coeff1>.2d, v<fold_both>.4s, v<fold_high_factor>.4s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word10>, x<fold_chunk>, #42, #22
    lsr x<fold_word11>, x<fold_chunk>, #22
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    bfi x<fold_word11>, x<fold_even>, #36, #28
    eor x<last_multiplier>, x<fold_remainder>, #0x8000000000000000
    asr x<last_multiplier>, x<last_multiplier>, #50
    mul x<correction_lo>, x<last_multiplier>, x<fold_scalar_factor>
    add x<fold_word11>, x<fold_word11>, x<correction_lo>, lsl #36
    movz x4, #62912, lsl #48
    and x4, x4, x<fold_word11>, asr #63
    lsr x3, x<fold_word11>, #63
    subs x<fold_word0>, x<fold_word0>, x3
    str x<fold_word0>, [x0, #0] // @slothy:writes=[field_buffers]
    sbcs x<fold_word1>, x<fold_word1>, xzr
    str x<fold_word1>, [x0, #8] // @slothy:writes=[field_buffers]
    sbcs x<fold_word2>, x<fold_word2>, xzr
    str x<fold_word2>, [x0, #16] // @slothy:writes=[field_buffers]
    sbcs x<fold_word3>, x<fold_word3>, xzr
    str x<fold_word3>, [x0, #24] // @slothy:writes=[field_buffers]
    sbcs x<fold_word4>, x<fold_word4>, xzr
    str x<fold_word4>, [x0, #32] // @slothy:writes=[field_buffers]
    sbcs x<fold_word5>, x<fold_word5>, xzr
    str x<fold_word5>, [x0, #40] // @slothy:writes=[field_buffers]
    sbcs x<fold_word6>, x<fold_word6>, xzr
    str x<fold_word6>, [x0, #48] // @slothy:writes=[field_buffers]
    sbcs x<fold_word7>, x<fold_word7>, xzr
    str x<fold_word7>, [x0, #56] // @slothy:writes=[field_buffers]
    sbcs x<fold_word8>, x<fold_word8>, xzr
    str x<fold_word8>, [x0, #64] // @slothy:writes=[field_buffers]
    sbcs x<fold_word9>, x<fold_word9>, xzr
    str x<fold_word9>, [x0, #72] // @slothy:writes=[field_buffers]
    sbcs x<fold_word10>, x<fold_word10>, xzr
    str x<fold_word10>, [x0, #80] // @slothy:writes=[field_buffers]
    sbc x<fold_word11>, x<fold_word11>, x4
    str x<fold_word11>, [x0, #88] // @slothy:writes=[field_buffers]
slothy_zone0_end:

    ldp x19, x20, [sp, #0]
    ldp x21, x22, [sp, #16]
    ldp x23, x24, [sp, #32]
    ldp d8, d9, [sp, #48]
    ldp d10, d11, [sp, #64]
    ldp d12, d13, [sp, #80]
    ldp d14, d15, [sp, #96]
    add sp, sp, #752
    ret
.size fe41t2p758m1_montmul, .-fe41t2p758m1_montmul
.section .note.GNU-stack,"",%progbits
