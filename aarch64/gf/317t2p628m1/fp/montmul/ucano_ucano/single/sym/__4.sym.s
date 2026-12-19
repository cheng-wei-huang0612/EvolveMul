// @id: gf_sat64_317t2p628m1_fp_montmul__4
// @tags: sat64, fp, montmul, ucano-ucano, fixed-scratch, neon, fmov-pack
// @parent: gf_sat64_317t2p628m1_fp_montmul__3
// @sat64-recipe: neon-offset-resident-centered-karatsuba-fold-block2
// @note: Keep the folded product and the quotient in registers.
// @sat64-frame: 560
// @sat64-save-x19-x24: yes
// @sat64-save-d8-d15: yes
// @region-live-gprs: x3, x4

// ABI: x0 = out, x1 = a, x2 = b. Each buffer holds 10 little-endian words.
// Coefficients are canonical modulo 317*2^628-1.
// R is 2^640. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe317t2p628m1_montmul
.type fe317t2p628m1_montmul, %function
fe317t2p628m1_montmul:
    sub sp, sp, #560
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
    mov x<zero>, #0
    ins v<tile0_left2>.d[1], x<zero>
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
    mov x<zero>, #0
    ins v<tile0_right2>.d[1], x<zero>
    ext v<tile0_first>.16b, v<poly_zero>.16b, v<tile0_left0>.16b, #12
    ext v<tile0_shift0>.16b, v<tile0_left0>.16b, v<tile0_left1>.16b, #4
    ext v<tile0_shift1>.16b, v<tile0_left1>.16b, v<tile0_left2>.16b, #4
    ext v<tile0_shift2>.16b, v<tile0_left2>.16b, v<poly_zero>.16b, #4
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
    smull v<diagonal>.2d, v<tile0_shift2>.2s, v<tile0_right0>.s[1]
    smlal v<diagonal>.2d, v<tile0_left2>.2s, v<tile0_right0>.s[2]
    smlal2 v<diagonal>.2d, v<tile0_shift1>.4s, v<tile0_right0>.s[3]
    smlal2 v<diagonal>.2d, v<tile0_left1>.4s, v<tile0_right1>.s[0]
    smlal v<diagonal>.2d, v<tile0_shift1>.2s, v<tile0_right1>.s[1]
    smlal v<diagonal>.2d, v<tile0_left1>.2s, v<tile0_right1>.s[2]
    smlal2 v<diagonal>.2d, v<tile0_shift0>.4s, v<tile0_right1>.s[3]
    smlal2 v<diagonal>.2d, v<tile0_left0>.4s, v<tile0_right2>.s[0]
    smlal v<diagonal>.2d, v<tile0_shift0>.2s, v<tile0_right2>.s[1]
    str q<diagonal>, [sp, #192] // @slothy:writes=[scratch_word24,scratch_word25]
    smull v<diagonal>.2d, v<tile0_shift2>.2s, v<tile0_right0>.s[3]
    smlal v<diagonal>.2d, v<tile0_left2>.2s, v<tile0_right1>.s[0]
    smlal2 v<diagonal>.2d, v<tile0_shift1>.4s, v<tile0_right1>.s[1]
    smlal2 v<diagonal>.2d, v<tile0_left1>.4s, v<tile0_right1>.s[2]
    smlal v<diagonal>.2d, v<tile0_shift1>.2s, v<tile0_right1>.s[3]
    smlal v<diagonal>.2d, v<tile0_left1>.2s, v<tile0_right2>.s[0]
    smlal2 v<diagonal>.2d, v<tile0_shift0>.4s, v<tile0_right2>.s[1]
    str q<diagonal>, [sp, #208] // @slothy:writes=[scratch_word26,scratch_word27]
    smull v<diagonal>.2d, v<tile0_shift2>.2s, v<tile0_right1>.s[1]
    smlal v<diagonal>.2d, v<tile0_left2>.2s, v<tile0_right1>.s[2]
    smlal2 v<diagonal>.2d, v<tile0_shift1>.4s, v<tile0_right1>.s[3]
    smlal2 v<diagonal>.2d, v<tile0_left1>.4s, v<tile0_right2>.s[0]
    smlal v<diagonal>.2d, v<tile0_shift1>.2s, v<tile0_right2>.s[1]
    str q<diagonal>, [sp, #224] // @slothy:writes=[scratch_word28,scratch_word29]
    smull v<diagonal>.2d, v<tile0_shift2>.2s, v<tile0_right1>.s[3]
    smlal v<diagonal>.2d, v<tile0_left2>.2s, v<tile0_right2>.s[0]
    smlal2 v<diagonal>.2d, v<tile0_shift1>.4s, v<tile0_right2>.s[1]
    str q<diagonal>, [sp, #240] // @slothy:writes=[scratch_word30,scratch_word31]
    smull v<diagonal>.2d, v<tile0_shift2>.2s, v<tile0_right2>.s[1]
    str q<diagonal>, [sp, #256] // @slothy:writes=[scratch_word32,scratch_word33]
    movi v<tile1_left_mask>.16b, #255
    ushr v<tile1_left_mask>.4s, v<tile1_left_mask>.4s, #3
    ldr q<tile1_left_raw2>, [x1, #32] // @slothy:reads=[field_buffers]
    ldr q<tile1_left_raw3>, [x1, #48] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<tile1_left_raw2>.16b, v<tile1_left_raw3>.16b, #4
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #2
    ushr v<upper_data>.2d, v<upper_data>.2d, #4
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<tile1_left0>.16b, v<digits>.16b, v<tile1_left_mask>.16b
    ldr q<tile1_left_raw4>, [x1, #64] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<tile1_left_raw3>.16b, v<tile1_left_raw4>.16b, #2
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #8
    ushr v<lower_data>.2d, v<group_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<tile1_left1>.16b, v<digits>.16b, v<tile1_left_mask>.16b
    movi v<tile1_left_zero>.16b, #0
    ext v<group_data>.16b, v<tile1_left_raw4>.16b, v<tile1_left_zero>.16b, #1
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #2
    ushr v<upper_data>.2d, v<upper_data>.2d, #4
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<tile1_left2>.16b, v<digits>.16b, v<tile1_left_mask>.16b
    movi v<tile1_right_mask>.16b, #255
    ushr v<tile1_right_mask>.4s, v<tile1_right_mask>.4s, #3
    ldr q<tile1_right_raw2>, [x2, #32] // @slothy:reads=[field_buffers]
    ldr q<tile1_right_raw3>, [x2, #48] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<tile1_right_raw2>.16b, v<tile1_right_raw3>.16b, #4
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #2
    ushr v<upper_data>.2d, v<upper_data>.2d, #4
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<tile1_right0>.16b, v<digits>.16b, v<tile1_right_mask>.16b
    ldr q<tile1_right_raw4>, [x2, #64] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<tile1_right_raw3>.16b, v<tile1_right_raw4>.16b, #2
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #8
    ushr v<lower_data>.2d, v<group_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<tile1_right1>.16b, v<digits>.16b, v<tile1_right_mask>.16b
    movi v<tile1_right_zero>.16b, #0
    ext v<group_data>.16b, v<tile1_right_raw4>.16b, v<tile1_right_zero>.16b, #1
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #2
    ushr v<upper_data>.2d, v<upper_data>.2d, #4
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<tile1_right2>.16b, v<digits>.16b, v<tile1_right_mask>.16b
    ext v<tile1_first>.16b, v<poly_zero>.16b, v<tile1_left0>.16b, #12
    ext v<tile1_shift0>.16b, v<tile1_left0>.16b, v<tile1_left1>.16b, #4
    ext v<tile1_shift1>.16b, v<tile1_left1>.16b, v<tile1_left2>.16b, #4
    ext v<tile1_shift2>.16b, v<tile1_left2>.16b, v<poly_zero>.16b, #4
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
    smull2 v<diagonal>.2d, v<tile1_shift2>.4s, v<tile1_right0>.s[1]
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
    str q<diagonal>, [sp, #368] // @slothy:writes=[scratch_word46,scratch_word47]
    smull2 v<diagonal>.2d, v<tile1_shift2>.4s, v<tile1_right0>.s[3]
    smlal2 v<diagonal>.2d, v<tile1_left2>.4s, v<tile1_right1>.s[0]
    smlal v<diagonal>.2d, v<tile1_shift2>.2s, v<tile1_right1>.s[1]
    smlal v<diagonal>.2d, v<tile1_left2>.2s, v<tile1_right1>.s[2]
    smlal2 v<diagonal>.2d, v<tile1_shift1>.4s, v<tile1_right1>.s[3]
    smlal2 v<diagonal>.2d, v<tile1_left1>.4s, v<tile1_right2>.s[0]
    smlal v<diagonal>.2d, v<tile1_shift1>.2s, v<tile1_right2>.s[1]
    smlal v<diagonal>.2d, v<tile1_left1>.2s, v<tile1_right2>.s[2]
    smlal2 v<diagonal>.2d, v<tile1_shift0>.4s, v<tile1_right2>.s[3]
    str q<diagonal>, [sp, #384] // @slothy:writes=[scratch_word48,scratch_word49]
    smull2 v<diagonal>.2d, v<tile1_shift2>.4s, v<tile1_right1>.s[1]
    smlal2 v<diagonal>.2d, v<tile1_left2>.4s, v<tile1_right1>.s[2]
    smlal v<diagonal>.2d, v<tile1_shift2>.2s, v<tile1_right1>.s[3]
    smlal v<diagonal>.2d, v<tile1_left2>.2s, v<tile1_right2>.s[0]
    smlal2 v<diagonal>.2d, v<tile1_shift1>.4s, v<tile1_right2>.s[1]
    smlal2 v<diagonal>.2d, v<tile1_left1>.4s, v<tile1_right2>.s[2]
    smlal v<diagonal>.2d, v<tile1_shift1>.2s, v<tile1_right2>.s[3]
    str q<diagonal>, [sp, #400] // @slothy:writes=[scratch_word50,scratch_word51]
    smull2 v<diagonal>.2d, v<tile1_shift2>.4s, v<tile1_right1>.s[3]
    smlal2 v<diagonal>.2d, v<tile1_left2>.4s, v<tile1_right2>.s[0]
    smlal v<diagonal>.2d, v<tile1_shift2>.2s, v<tile1_right2>.s[1]
    smlal v<diagonal>.2d, v<tile1_left2>.2s, v<tile1_right2>.s[2]
    smlal2 v<diagonal>.2d, v<tile1_shift1>.4s, v<tile1_right2>.s[3]
    str q<diagonal>, [sp, #416] // @slothy:writes=[scratch_word52,scratch_word53]
    smull2 v<diagonal>.2d, v<tile1_shift2>.4s, v<tile1_right2>.s[1]
    smlal2 v<diagonal>.2d, v<tile1_left2>.4s, v<tile1_right2>.s[2]
    smlal v<diagonal>.2d, v<tile1_shift2>.2s, v<tile1_right2>.s[3]
    str q<diagonal>, [sp, #432] // @slothy:writes=[scratch_word54,scratch_word55]
    smull2 v<diagonal>.2d, v<tile1_shift2>.4s, v<tile1_right2>.s[3]
    str q<diagonal>, [sp, #448] // @slothy:writes=[scratch_word56,scratch_word57]
    sub v<delta_left0>.4s, v<tile1_left0>.4s, v<tile0_left0>.4s
    sub v<delta_left1>.4s, v<tile1_left1>.4s, v<tile0_left1>.4s
    sub v<delta_left2>.4s, v<tile1_left2>.4s, v<tile0_left2>.4s
    sub v<delta_right0>.4s, v<tile1_right0>.4s, v<tile0_right0>.4s
    sub v<delta_right1>.4s, v<tile1_right1>.4s, v<tile0_right1>.4s
    sub v<delta_right2>.4s, v<tile1_right2>.4s, v<tile0_right2>.4s
    ext v<cross_first>.16b, v<poly_zero>.16b, v<delta_left0>.16b, #12
    ext v<cross_shift0>.16b, v<delta_left0>.16b, v<delta_left1>.16b, #4
    ext v<cross_shift1>.16b, v<delta_left1>.16b, v<delta_left2>.16b, #4
    ext v<cross_shift2>.16b, v<delta_left2>.16b, v<poly_zero>.16b, #4
    movz x<fold_scalar_factor>, #317, lsl #48
    movz x<fold_unshifted_factor>, #2536, lsl #16
    dup v<fold_factor>.2s, w<fold_unshifted_factor>
    mov x<fold_carry>, #0
    mov x<fold_delayed>, #0
    ldr q<blocked_coeff0>, [sp, #112] // @slothy:reads=[scratch_word14,scratch_word15]
    ldr q<blocked_coeff1>, [sp, #128] // @slothy:reads=[scratch_word16,scratch_word17]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #464] // @slothy:writes=[scratch_word58]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    lsr x<fold_carry>, x<fold_odd>, #29
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #472] // @slothy:writes=[scratch_word59]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    lsr x<fold_carry>, x<fold_odd>, #29
    ldr q<blocked_coeff0>, [sp, #144] // @slothy:reads=[scratch_word18,scratch_word19]
    ldr q<blocked_coeff1>, [sp, #160] // @slothy:reads=[scratch_word20,scratch_word21]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #480] // @slothy:writes=[scratch_word60]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    lsr x<fold_carry>, x<fold_odd>, #29
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #488] // @slothy:writes=[scratch_word61]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    lsr x<fold_carry>, x<fold_odd>, #29
    ldr q<blocked_coeff0>, [sp, #176] // @slothy:reads=[scratch_word22,scratch_word23]
    ldr q<blocked_coeff1>, [sp, #192] // @slothy:reads=[scratch_word24,scratch_word25]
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
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #496] // @slothy:writes=[scratch_word62]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    lsr x<fold_carry>, x<fold_odd>, #29
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #504] // @slothy:writes=[scratch_word63]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    lsr x<fold_carry>, x<fold_odd>, #29
    ldr q<blocked_coeff0>, [sp, #208] // @slothy:reads=[scratch_word26,scratch_word27]
    smull2 v<difference>.2d, v<delta_left0>.4s, v<delta_right0>.s[0]
    smlal v<difference>.2d, v<cross_shift0>.2s, v<delta_right0>.s[1]
    smlal v<difference>.2d, v<delta_left0>.2s, v<delta_right0>.s[2]
    smlal v<difference>.2d, v<cross_first>.2s, v<delta_right0>.s[3]
    ldr q<lo>, [sp, #128] // @slothy:reads=[scratch_word16,scratch_word17]
    sub v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<difference>.2d
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<lo>.2d
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<diag1_1>.2d
    ldr q<blocked_coeff1>, [sp, #224] // @slothy:reads=[scratch_word28,scratch_word29]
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
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #512] // @slothy:writes=[scratch_word64]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    lsr x<fold_carry>, x<fold_odd>, #29
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #520] // @slothy:writes=[scratch_word65]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    lsr x<fold_carry>, x<fold_odd>, #29
    ldr q<blocked_coeff0>, [sp, #240] // @slothy:reads=[scratch_word30,scratch_word31]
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
    ldr q<blocked_coeff1>, [sp, #256] // @slothy:reads=[scratch_word32,scratch_word33]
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
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #528] // @slothy:writes=[scratch_word66]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    lsr x<fold_carry>, x<fold_odd>, #29
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #536] // @slothy:writes=[scratch_word67]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    lsr x<fold_carry>, x<fold_odd>, #29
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
    sub v<blocked_coeff0>.2d, v<diag1_0>.2d, v<difference>.2d
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<lo>.2d
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<diag1_5>.2d
    smull2 v<difference>.2d, v<cross_shift2>.4s, v<delta_right0>.s[1]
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
    ldr q<lo>, [sp, #208] // @slothy:reads=[scratch_word26,scratch_word27]
    ldr q<hi>, [sp, #368] // @slothy:reads=[scratch_word46,scratch_word47]
    sub v<blocked_coeff1>.2d, v<diag1_1>.2d, v<difference>.2d
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<lo>.2d
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<hi>.2d
    str x<fold_delayed>, [sp, #544] // @slothy:writes=[scratch_word68]
    ldr d<fold_lower_digits>, [sp, #464] // @slothy:reads=[scratch_word58]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    mov x<fold_word0>, x<fold_chunk>
    ldr d<fold_lower_digits>, [sp, #472] // @slothy:reads=[scratch_word59]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, #0x2
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word0>, x<fold_word0>, x<fold_chunk>, lsl #58
    lsr x<fold_word1>, x<fold_chunk>, #6
    smull2 v<difference>.2d, v<cross_shift2>.4s, v<delta_right0>.s[3]
    smlal2 v<difference>.2d, v<delta_left2>.4s, v<delta_right1>.s[0]
    smlal v<difference>.2d, v<cross_shift2>.2s, v<delta_right1>.s[1]
    smlal v<difference>.2d, v<delta_left2>.2s, v<delta_right1>.s[2]
    smlal2 v<difference>.2d, v<cross_shift1>.4s, v<delta_right1>.s[3]
    smlal2 v<difference>.2d, v<delta_left1>.4s, v<delta_right2>.s[0]
    smlal v<difference>.2d, v<cross_shift1>.2s, v<delta_right2>.s[1]
    smlal v<difference>.2d, v<delta_left1>.2s, v<delta_right2>.s[2]
    smlal2 v<difference>.2d, v<cross_shift0>.4s, v<delta_right2>.s[3]
    ldr q<lo>, [sp, #224] // @slothy:reads=[scratch_word28,scratch_word29]
    ldr q<hi>, [sp, #384] // @slothy:reads=[scratch_word48,scratch_word49]
    sub v<blocked_coeff0>.2d, v<diag1_2>.2d, v<difference>.2d
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<lo>.2d
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<hi>.2d
    smull2 v<difference>.2d, v<cross_shift2>.4s, v<delta_right1>.s[1]
    smlal2 v<difference>.2d, v<delta_left2>.4s, v<delta_right1>.s[2]
    smlal v<difference>.2d, v<cross_shift2>.2s, v<delta_right1>.s[3]
    smlal v<difference>.2d, v<delta_left2>.2s, v<delta_right2>.s[0]
    smlal2 v<difference>.2d, v<cross_shift1>.4s, v<delta_right2>.s[1]
    smlal2 v<difference>.2d, v<delta_left1>.4s, v<delta_right2>.s[2]
    smlal v<difference>.2d, v<cross_shift1>.2s, v<delta_right2>.s[3]
    ldr q<lo>, [sp, #240] // @slothy:reads=[scratch_word30,scratch_word31]
    ldr q<hi>, [sp, #400] // @slothy:reads=[scratch_word50,scratch_word51]
    sub v<blocked_coeff1>.2d, v<diag1_3>.2d, v<difference>.2d
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<lo>.2d
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<hi>.2d
    ldr d<fold_lower_digits>, [sp, #480] // @slothy:reads=[scratch_word60]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word1>, x<fold_word1>, x<fold_chunk>, lsl #52
    lsr x<fold_word2>, x<fold_chunk>, #12
    ldr d<fold_lower_digits>, [sp, #488] // @slothy:reads=[scratch_word61]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word2>, x<fold_word2>, x<fold_chunk>, lsl #46
    lsr x<fold_word3>, x<fold_chunk>, #18
    smull2 v<difference>.2d, v<cross_shift2>.4s, v<delta_right1>.s[3]
    smlal2 v<difference>.2d, v<delta_left2>.4s, v<delta_right2>.s[0]
    smlal v<difference>.2d, v<cross_shift2>.2s, v<delta_right2>.s[1]
    smlal v<difference>.2d, v<delta_left2>.2s, v<delta_right2>.s[2]
    smlal2 v<difference>.2d, v<cross_shift1>.4s, v<delta_right2>.s[3]
    ldr q<lo>, [sp, #256] // @slothy:reads=[scratch_word32,scratch_word33]
    ldr q<hi>, [sp, #416] // @slothy:reads=[scratch_word52,scratch_word53]
    sub v<blocked_coeff0>.2d, v<diag1_4>.2d, v<difference>.2d
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<lo>.2d
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<hi>.2d
    smull2 v<difference>.2d, v<cross_shift2>.4s, v<delta_right2>.s[1]
    smlal2 v<difference>.2d, v<delta_left2>.4s, v<delta_right2>.s[2]
    smlal v<difference>.2d, v<cross_shift2>.2s, v<delta_right2>.s[3]
    ldr q<hi>, [sp, #432] // @slothy:reads=[scratch_word54,scratch_word55]
    sub v<blocked_coeff1>.2d, v<diag1_5>.2d, v<difference>.2d
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<hi>.2d
    ldr d<fold_lower_digits>, [sp, #496] // @slothy:reads=[scratch_word62]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word3>, x<fold_word3>, x<fold_chunk>, lsl #40
    lsr x<fold_word4>, x<fold_chunk>, #24
    ldr d<fold_lower_digits>, [sp, #504] // @slothy:reads=[scratch_word63]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word4>, x<fold_word4>, x<fold_chunk>, lsl #34
    lsr x<fold_word5>, x<fold_chunk>, #30
    ldr q<blocked_coeff0>, [sp, #368] // @slothy:reads=[scratch_word46,scratch_word47]
    smull2 v<difference>.2d, v<cross_shift2>.4s, v<delta_right2>.s[3]
    ldr q<hi>, [sp, #448] // @slothy:reads=[scratch_word56,scratch_word57]
    sub v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<difference>.2d
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<hi>.2d
    ldr q<blocked_coeff1>, [sp, #384] // @slothy:reads=[scratch_word48,scratch_word49]
    ldr d<fold_lower_digits>, [sp, #512] // @slothy:reads=[scratch_word64]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word5>, x<fold_word5>, x<fold_chunk>, lsl #28
    lsr x<fold_word6>, x<fold_chunk>, #36
    ldr d<fold_lower_digits>, [sp, #520] // @slothy:reads=[scratch_word65]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word6>, x<fold_word6>, x<fold_chunk>, lsl #22
    lsr x<fold_word7>, x<fold_chunk>, #42
    ldr q<blocked_coeff0>, [sp, #400] // @slothy:reads=[scratch_word50,scratch_word51]
    ldr q<blocked_coeff1>, [sp, #416] // @slothy:reads=[scratch_word52,scratch_word53]
    ldr d<fold_lower_digits>, [sp, #528] // @slothy:reads=[scratch_word66]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word7>, x<fold_word7>, x<fold_chunk>, lsl #16
    lsr x<fold_word8>, x<fold_chunk>, #48
    ldr d<fold_lower_digits>, [sp, #536] // @slothy:reads=[scratch_word67]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word8>, x<fold_word8>, x<fold_chunk>, lsl #10
    lsr x<fold_word9>, x<fold_chunk>, #54
    ldr q<blocked_coeff0>, [sp, #432] // @slothy:reads=[scratch_word54,scratch_word55]
    ldr q<blocked_coeff1>, [sp, #448] // @slothy:reads=[scratch_word56,scratch_word57]
    ldr d<fold_lower_digits>, [sp, #544] // @slothy:reads=[scratch_word68]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word9>, x<fold_word9>, x<fold_chunk>, lsl #4
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    orr x<fold_word9>, x<fold_word9>, x<fold_even>, lsl #62
    lsr x<fold_word10>, x<fold_even>, #2
    eor x<last_multiplier>, x<fold_word0>, #0x800000000000000
    sbfx x<last_multiplier>, x<last_multiplier>, #0, #60
    mul x<correction_lo>, x<last_multiplier>, x<fold_scalar_factor>
    smulh x<correction_hi>, x<last_multiplier>, x<fold_scalar_factor>
    extr x<correction_hi>, x<correction_hi>, x<correction_lo>, #56
    extr x<quotient0>, x<fold_word1>, x<fold_word0>, #60
    extr x<quotient1>, x<fold_word2>, x<fold_word1>, #60
    extr x<quotient2>, x<fold_word3>, x<fold_word2>, #60
    extr x<quotient3>, x<fold_word4>, x<fold_word3>, #60
    extr x<quotient4>, x<fold_word5>, x<fold_word4>, #60
    extr x<quotient5>, x<fold_word6>, x<fold_word5>, #60
    extr x<quotient6>, x<fold_word7>, x<fold_word6>, #60
    extr x<quotient7>, x<fold_word8>, x<fold_word7>, #60
    extr x<quotient8>, x<fold_word9>, x<fold_word8>, #60
    adds x<quotient8>, x<quotient8>, x<correction_lo>, lsl #8
    extr x<quotient9>, x<fold_word10>, x<fold_word9>, #60
    adc x<quotient9>, x<quotient9>, x<correction_hi>
    movz x4, #60464, lsl #48
    and x4, x4, x<quotient9>, asr #63
    lsr x3, x<quotient9>, #63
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
    sbc x<quotient9>, x<quotient9>, x4
    str x<quotient9>, [x0, #72] // @slothy:writes=[field_buffers]
slothy_zone0_end:

    ldp x19, x20, [sp, #0]
    ldp x21, x22, [sp, #16]
    ldp x23, x24, [sp, #32]
    ldp d8, d9, [sp, #48]
    ldp d10, d11, [sp, #64]
    ldp d12, d13, [sp, #80]
    ldp d14, d15, [sp, #96]
    add sp, sp, #560
    ret
.size fe317t2p628m1_montmul, .-fe317t2p628m1_montmul
.section .note.GNU-stack,"",%progbits
