// @id: gf_sat64_41t2p758m1_fp_montmul__2
// @tags: sat64, fp, montmul, ucano-ucano, fixed-scratch, neon, fmov-pack
// @parent: gf_sat64_41t2p758m1_fp_montmul__1
// @sat64-recipe: neon-parity-block2
// @note: Full Comba product and sparse Montgomery reduction.
// @sat64-frame: 480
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
    sub sp, sp, #480
    stp d8, d9, [sp, #0]
    stp d10, d11, [sp, #16]
    stp d12, d13, [sp, #32]
    stp d14, d15, [sp, #48]

// Form the full product with paired radix-2^29 AdvSIMD columns.
slothy_zone0_begin:
    movi v<poly_zero>.16b, #0
    movi v<par_a_mask>.16b, #255
    ushr v<par_a_mask>.4s, v<par_a_mask>.4s, #3
    ldr q<par_a_raw0>, [x1, #0] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<par_a_raw0>.16b, v<par_a_raw0>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<par_a_raw0>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<par_a0>.16b, v<digits>.16b, v<par_a_mask>.16b
    ldr q<par_a_raw1>, [x1, #16] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<par_a_raw0>.16b, v<par_a_raw1>.16b, #14
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<par_a1>.16b, v<digits>.16b, v<par_a_mask>.16b
    ldr q<par_a_raw2>, [x1, #32] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<par_a_raw1>.16b, v<par_a_raw2>.16b, #13
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<par_a2>.16b, v<digits>.16b, v<par_a_mask>.16b
    ldr q<par_a_raw3>, [x1, #48] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<par_a_raw2>.16b, v<par_a_raw3>.16b, #11
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<par_a3>.16b, v<digits>.16b, v<par_a_mask>.16b
    ldr q<par_a_raw4>, [x1, #64] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<par_a_raw3>.16b, v<par_a_raw4>.16b, #10
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<par_a4>.16b, v<digits>.16b, v<par_a_mask>.16b
    ldr q<par_a_raw5>, [x1, #80] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<par_a_raw4>.16b, v<par_a_raw5>.16b, #8
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<par_a5>.16b, v<digits>.16b, v<par_a_mask>.16b
    movi v<par_a_zero>.16b, #0
    ext v<group_data>.16b, v<par_a_raw5>.16b, v<par_a_zero>.16b, #7
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<par_a6>.16b, v<digits>.16b, v<par_a_mask>.16b
    movi v<par_b_mask>.16b, #255
    ushr v<par_b_mask>.4s, v<par_b_mask>.4s, #3
    ldr q<par_b_raw0>, [x2, #0] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<par_b_raw0>.16b, v<par_b_raw0>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<par_b_raw0>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<par_b0>.16b, v<digits>.16b, v<par_b_mask>.16b
    ldr q<par_b_raw1>, [x2, #16] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<par_b_raw0>.16b, v<par_b_raw1>.16b, #14
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<par_b1>.16b, v<digits>.16b, v<par_b_mask>.16b
    ldr q<par_b_raw2>, [x2, #32] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<par_b_raw1>.16b, v<par_b_raw2>.16b, #13
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<par_b2>.16b, v<digits>.16b, v<par_b_mask>.16b
    ldr q<par_b_raw3>, [x2, #48] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<par_b_raw2>.16b, v<par_b_raw3>.16b, #11
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<par_b3>.16b, v<digits>.16b, v<par_b_mask>.16b
    ldr q<par_b_raw4>, [x2, #64] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<par_b_raw3>.16b, v<par_b_raw4>.16b, #10
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<par_b4>.16b, v<digits>.16b, v<par_b_mask>.16b
    ldr q<par_b_raw5>, [x2, #80] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<par_b_raw4>.16b, v<par_b_raw5>.16b, #8
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<par_b5>.16b, v<digits>.16b, v<par_b_mask>.16b
    movi v<par_b_zero>.16b, #0
    ext v<group_data>.16b, v<par_b_raw5>.16b, v<par_b_zero>.16b, #7
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<par_b6>.16b, v<digits>.16b, v<par_b_mask>.16b
    uzp1 v<par_even>.4s, v<par_a0>.4s, v<par_a1>.4s
    uzp2 v<par_odd>.4s, v<par_a0>.4s, v<par_a1>.4s
    sub v<par_delta0_0>.4s, v<par_even>.4s, v<par_odd>.4s
    uzp1 v<par_even>.4s, v<par_a2>.4s, v<par_a3>.4s
    uzp2 v<par_odd>.4s, v<par_a2>.4s, v<par_a3>.4s
    sub v<par_delta0_1>.4s, v<par_even>.4s, v<par_odd>.4s
    uzp1 v<par_even>.4s, v<par_a4>.4s, v<par_a5>.4s
    uzp2 v<par_odd>.4s, v<par_a4>.4s, v<par_a5>.4s
    sub v<par_delta0_2>.4s, v<par_even>.4s, v<par_odd>.4s
    uzp1 v<par_even>.4s, v<par_a6>.4s, v<poly_zero>.4s
    uzp2 v<par_odd>.4s, v<par_a6>.4s, v<poly_zero>.4s
    sub v<par_delta0_3>.4s, v<par_even>.4s, v<par_odd>.4s
    uzp1 v<par_even>.4s, v<par_b0>.4s, v<par_b1>.4s
    uzp2 v<par_odd>.4s, v<par_b0>.4s, v<par_b1>.4s
    sub v<par_delta1_0>.4s, v<par_even>.4s, v<par_odd>.4s
    uzp1 v<par_even>.4s, v<par_b2>.4s, v<par_b3>.4s
    uzp2 v<par_odd>.4s, v<par_b2>.4s, v<par_b3>.4s
    sub v<par_delta1_1>.4s, v<par_even>.4s, v<par_odd>.4s
    uzp1 v<par_even>.4s, v<par_b4>.4s, v<par_b5>.4s
    uzp2 v<par_odd>.4s, v<par_b4>.4s, v<par_b5>.4s
    sub v<par_delta1_2>.4s, v<par_even>.4s, v<par_odd>.4s
    uzp1 v<par_even>.4s, v<par_b6>.4s, v<poly_zero>.4s
    uzp2 v<par_odd>.4s, v<par_b6>.4s, v<poly_zero>.4s
    sub v<par_delta1_3>.4s, v<par_even>.4s, v<par_odd>.4s
    ext v<parity_delta_first>.16b, v<poly_zero>.16b, v<par_delta0_0>.16b, #12
    ext v<parity_delta_shift0>.16b, v<par_delta0_0>.16b, v<par_delta0_1>.16b, #4
    ext v<parity_delta_shift1>.16b, v<par_delta0_1>.16b, v<par_delta0_2>.16b, #4
    ext v<parity_delta_shift2>.16b, v<par_delta0_2>.16b, v<par_delta0_3>.16b, #4
    ext v<parity_delta_shift3>.16b, v<par_delta0_3>.16b, v<poly_zero>.16b, #4
    smull v<par_difference>.2d, v<par_delta0_0>.2s, v<par_delta1_0>.s[0]
    smlal v<par_difference>.2d, v<parity_delta_first>.2s, v<par_delta1_0>.s[1]
    str q<par_difference>, [sp, #256] // @slothy:writes=[scratch_word32,scratch_word33]
    smull2 v<par_difference>.2d, v<par_delta0_0>.4s, v<par_delta1_0>.s[0]
    smlal v<par_difference>.2d, v<parity_delta_shift0>.2s, v<par_delta1_0>.s[1]
    smlal v<par_difference>.2d, v<par_delta0_0>.2s, v<par_delta1_0>.s[2]
    smlal v<par_difference>.2d, v<parity_delta_first>.2s, v<par_delta1_0>.s[3]
    str q<par_difference>, [sp, #272] // @slothy:writes=[scratch_word34,scratch_word35]
    smull v<par_difference>.2d, v<par_delta0_1>.2s, v<par_delta1_0>.s[0]
    smlal2 v<par_difference>.2d, v<parity_delta_shift0>.4s, v<par_delta1_0>.s[1]
    smlal2 v<par_difference>.2d, v<par_delta0_0>.4s, v<par_delta1_0>.s[2]
    smlal v<par_difference>.2d, v<parity_delta_shift0>.2s, v<par_delta1_0>.s[3]
    smlal v<par_difference>.2d, v<par_delta0_0>.2s, v<par_delta1_1>.s[0]
    smlal v<par_difference>.2d, v<parity_delta_first>.2s, v<par_delta1_1>.s[1]
    str q<par_difference>, [sp, #288] // @slothy:writes=[scratch_word36,scratch_word37]
    smull2 v<par_difference>.2d, v<par_delta0_1>.4s, v<par_delta1_0>.s[0]
    smlal v<par_difference>.2d, v<parity_delta_shift1>.2s, v<par_delta1_0>.s[1]
    smlal v<par_difference>.2d, v<par_delta0_1>.2s, v<par_delta1_0>.s[2]
    smlal2 v<par_difference>.2d, v<parity_delta_shift0>.4s, v<par_delta1_0>.s[3]
    smlal2 v<par_difference>.2d, v<par_delta0_0>.4s, v<par_delta1_1>.s[0]
    smlal v<par_difference>.2d, v<parity_delta_shift0>.2s, v<par_delta1_1>.s[1]
    smlal v<par_difference>.2d, v<par_delta0_0>.2s, v<par_delta1_1>.s[2]
    smlal v<par_difference>.2d, v<parity_delta_first>.2s, v<par_delta1_1>.s[3]
    str q<par_difference>, [sp, #304] // @slothy:writes=[scratch_word38,scratch_word39]
    smull v<par_difference>.2d, v<par_delta0_2>.2s, v<par_delta1_0>.s[0]
    smlal2 v<par_difference>.2d, v<parity_delta_shift1>.4s, v<par_delta1_0>.s[1]
    smlal2 v<par_difference>.2d, v<par_delta0_1>.4s, v<par_delta1_0>.s[2]
    smlal v<par_difference>.2d, v<parity_delta_shift1>.2s, v<par_delta1_0>.s[3]
    smlal v<par_difference>.2d, v<par_delta0_1>.2s, v<par_delta1_1>.s[0]
    smlal2 v<par_difference>.2d, v<parity_delta_shift0>.4s, v<par_delta1_1>.s[1]
    smlal2 v<par_difference>.2d, v<par_delta0_0>.4s, v<par_delta1_1>.s[2]
    smlal v<par_difference>.2d, v<parity_delta_shift0>.2s, v<par_delta1_1>.s[3]
    smlal v<par_difference>.2d, v<par_delta0_0>.2s, v<par_delta1_2>.s[0]
    smlal v<par_difference>.2d, v<parity_delta_first>.2s, v<par_delta1_2>.s[1]
    str q<par_difference>, [sp, #320] // @slothy:writes=[scratch_word40,scratch_word41]
    smull2 v<par_difference>.2d, v<par_delta0_2>.4s, v<par_delta1_0>.s[0]
    smlal v<par_difference>.2d, v<parity_delta_shift2>.2s, v<par_delta1_0>.s[1]
    smlal v<par_difference>.2d, v<par_delta0_2>.2s, v<par_delta1_0>.s[2]
    smlal2 v<par_difference>.2d, v<parity_delta_shift1>.4s, v<par_delta1_0>.s[3]
    smlal2 v<par_difference>.2d, v<par_delta0_1>.4s, v<par_delta1_1>.s[0]
    smlal v<par_difference>.2d, v<parity_delta_shift1>.2s, v<par_delta1_1>.s[1]
    smlal v<par_difference>.2d, v<par_delta0_1>.2s, v<par_delta1_1>.s[2]
    smlal2 v<par_difference>.2d, v<parity_delta_shift0>.4s, v<par_delta1_1>.s[3]
    smlal2 v<par_difference>.2d, v<par_delta0_0>.4s, v<par_delta1_2>.s[0]
    smlal v<par_difference>.2d, v<parity_delta_shift0>.2s, v<par_delta1_2>.s[1]
    smlal v<par_difference>.2d, v<par_delta0_0>.2s, v<par_delta1_2>.s[2]
    smlal v<par_difference>.2d, v<parity_delta_first>.2s, v<par_delta1_2>.s[3]
    str q<par_difference>, [sp, #336] // @slothy:writes=[scratch_word42,scratch_word43]
    smull v<par_difference>.2d, v<par_delta0_3>.2s, v<par_delta1_0>.s[0]
    smlal2 v<par_difference>.2d, v<parity_delta_shift2>.4s, v<par_delta1_0>.s[1]
    smlal2 v<par_difference>.2d, v<par_delta0_2>.4s, v<par_delta1_0>.s[2]
    smlal v<par_difference>.2d, v<parity_delta_shift2>.2s, v<par_delta1_0>.s[3]
    smlal v<par_difference>.2d, v<par_delta0_2>.2s, v<par_delta1_1>.s[0]
    smlal2 v<par_difference>.2d, v<parity_delta_shift1>.4s, v<par_delta1_1>.s[1]
    smlal2 v<par_difference>.2d, v<par_delta0_1>.4s, v<par_delta1_1>.s[2]
    smlal v<par_difference>.2d, v<parity_delta_shift1>.2s, v<par_delta1_1>.s[3]
    smlal v<par_difference>.2d, v<par_delta0_1>.2s, v<par_delta1_2>.s[0]
    smlal2 v<par_difference>.2d, v<parity_delta_shift0>.4s, v<par_delta1_2>.s[1]
    smlal2 v<par_difference>.2d, v<par_delta0_0>.4s, v<par_delta1_2>.s[2]
    smlal v<par_difference>.2d, v<parity_delta_shift0>.2s, v<par_delta1_2>.s[3]
    smlal v<par_difference>.2d, v<par_delta0_0>.2s, v<par_delta1_3>.s[0]
    smlal v<par_difference>.2d, v<parity_delta_first>.2s, v<par_delta1_3>.s[1]
    str q<par_difference>, [sp, #352] // @slothy:writes=[scratch_word44,scratch_word45]
    smull v<par_difference>.2d, v<parity_delta_shift3>.2s, v<par_delta1_0>.s[1]
    smlal v<par_difference>.2d, v<par_delta0_3>.2s, v<par_delta1_0>.s[2]
    smlal2 v<par_difference>.2d, v<parity_delta_shift2>.4s, v<par_delta1_0>.s[3]
    smlal2 v<par_difference>.2d, v<par_delta0_2>.4s, v<par_delta1_1>.s[0]
    smlal v<par_difference>.2d, v<parity_delta_shift2>.2s, v<par_delta1_1>.s[1]
    smlal v<par_difference>.2d, v<par_delta0_2>.2s, v<par_delta1_1>.s[2]
    smlal2 v<par_difference>.2d, v<parity_delta_shift1>.4s, v<par_delta1_1>.s[3]
    smlal2 v<par_difference>.2d, v<par_delta0_1>.4s, v<par_delta1_2>.s[0]
    smlal v<par_difference>.2d, v<parity_delta_shift1>.2s, v<par_delta1_2>.s[1]
    smlal v<par_difference>.2d, v<par_delta0_1>.2s, v<par_delta1_2>.s[2]
    smlal2 v<par_difference>.2d, v<parity_delta_shift0>.4s, v<par_delta1_2>.s[3]
    smlal2 v<par_difference>.2d, v<par_delta0_0>.4s, v<par_delta1_3>.s[0]
    smlal v<par_difference>.2d, v<parity_delta_shift0>.2s, v<par_delta1_3>.s[1]
    str q<par_difference>, [sp, #368] // @slothy:writes=[scratch_word46,scratch_word47]
    smull v<par_difference>.2d, v<parity_delta_shift3>.2s, v<par_delta1_0>.s[3]
    smlal v<par_difference>.2d, v<par_delta0_3>.2s, v<par_delta1_1>.s[0]
    smlal2 v<par_difference>.2d, v<parity_delta_shift2>.4s, v<par_delta1_1>.s[1]
    smlal2 v<par_difference>.2d, v<par_delta0_2>.4s, v<par_delta1_1>.s[2]
    smlal v<par_difference>.2d, v<parity_delta_shift2>.2s, v<par_delta1_1>.s[3]
    smlal v<par_difference>.2d, v<par_delta0_2>.2s, v<par_delta1_2>.s[0]
    smlal2 v<par_difference>.2d, v<parity_delta_shift1>.4s, v<par_delta1_2>.s[1]
    smlal2 v<par_difference>.2d, v<par_delta0_1>.4s, v<par_delta1_2>.s[2]
    smlal v<par_difference>.2d, v<parity_delta_shift1>.2s, v<par_delta1_2>.s[3]
    smlal v<par_difference>.2d, v<par_delta0_1>.2s, v<par_delta1_3>.s[0]
    smlal2 v<par_difference>.2d, v<parity_delta_shift0>.4s, v<par_delta1_3>.s[1]
    str q<par_difference>, [sp, #384] // @slothy:writes=[scratch_word48,scratch_word49]
    smull v<par_difference>.2d, v<parity_delta_shift3>.2s, v<par_delta1_1>.s[1]
    smlal v<par_difference>.2d, v<par_delta0_3>.2s, v<par_delta1_1>.s[2]
    smlal2 v<par_difference>.2d, v<parity_delta_shift2>.4s, v<par_delta1_1>.s[3]
    smlal2 v<par_difference>.2d, v<par_delta0_2>.4s, v<par_delta1_2>.s[0]
    smlal v<par_difference>.2d, v<parity_delta_shift2>.2s, v<par_delta1_2>.s[1]
    smlal v<par_difference>.2d, v<par_delta0_2>.2s, v<par_delta1_2>.s[2]
    smlal2 v<par_difference>.2d, v<parity_delta_shift1>.4s, v<par_delta1_2>.s[3]
    smlal2 v<par_difference>.2d, v<par_delta0_1>.4s, v<par_delta1_3>.s[0]
    smlal v<par_difference>.2d, v<parity_delta_shift1>.2s, v<par_delta1_3>.s[1]
    str q<par_difference>, [sp, #400] // @slothy:writes=[scratch_word50,scratch_word51]
    smull v<par_difference>.2d, v<parity_delta_shift3>.2s, v<par_delta1_1>.s[3]
    smlal v<par_difference>.2d, v<par_delta0_3>.2s, v<par_delta1_2>.s[0]
    smlal2 v<par_difference>.2d, v<parity_delta_shift2>.4s, v<par_delta1_2>.s[1]
    smlal2 v<par_difference>.2d, v<par_delta0_2>.4s, v<par_delta1_2>.s[2]
    smlal v<par_difference>.2d, v<parity_delta_shift2>.2s, v<par_delta1_2>.s[3]
    smlal v<par_difference>.2d, v<par_delta0_2>.2s, v<par_delta1_3>.s[0]
    smlal2 v<par_difference>.2d, v<parity_delta_shift1>.4s, v<par_delta1_3>.s[1]
    str q<par_difference>, [sp, #416] // @slothy:writes=[scratch_word52,scratch_word53]
    smull v<par_difference>.2d, v<parity_delta_shift3>.2s, v<par_delta1_2>.s[1]
    smlal v<par_difference>.2d, v<par_delta0_3>.2s, v<par_delta1_2>.s[2]
    smlal2 v<par_difference>.2d, v<parity_delta_shift2>.4s, v<par_delta1_2>.s[3]
    smlal2 v<par_difference>.2d, v<par_delta0_2>.4s, v<par_delta1_3>.s[0]
    smlal v<par_difference>.2d, v<parity_delta_shift2>.2s, v<par_delta1_3>.s[1]
    str q<par_difference>, [sp, #432] // @slothy:writes=[scratch_word54,scratch_word55]
    smull v<par_difference>.2d, v<parity_delta_shift3>.2s, v<par_delta1_2>.s[3]
    smlal v<par_difference>.2d, v<par_delta0_3>.2s, v<par_delta1_3>.s[0]
    smlal2 v<par_difference>.2d, v<parity_delta_shift2>.4s, v<par_delta1_3>.s[1]
    str q<par_difference>, [sp, #448] // @slothy:writes=[scratch_word56,scratch_word57]
    smull v<par_difference>.2d, v<parity_delta_shift3>.2s, v<par_delta1_3>.s[1]
    str q<par_difference>, [sp, #464] // @slothy:writes=[scratch_word58,scratch_word59]
    ext v<parity_rot0>.16b, v<par_b0>.16b, v<par_b0>.16b, #8
    ext v<parity_rot1>.16b, v<par_b1>.16b, v<par_b1>.16b, #8
    ext v<parity_rot2>.16b, v<par_b2>.16b, v<par_b2>.16b, #8
    ext v<parity_rot3>.16b, v<par_b3>.16b, v<par_b3>.16b, #8
    ext v<parity_rot4>.16b, v<par_b4>.16b, v<par_b4>.16b, #8
    ext v<parity_rot5>.16b, v<par_b5>.16b, v<par_b5>.16b, #8
    ext v<parity_rot6>.16b, v<par_b6>.16b, v<par_b6>.16b, #8
    mov x<carry>, #0
    smull v<par_diagonal0>.2d, v<par_a0>.2s, v<par_b0>.2s
    ldr q<par_difference>, [sp, #256] // @slothy:reads=[scratch_word32,scratch_word33]
    ext v<par_overlap>.16b, v<poly_zero>.16b, v<par_diagonal0>.16b, #8
    add v<blocked_coeff0>.2d, v<par_diagonal0>.2d, v<par_overlap>.2d
    zip1 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<par_correction>.2d
    smull v<par_diagonal1>.2d, v<par_a0>.2s, v<parity_rot0>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a0>.4s, v<parity_rot0>.4s
    ldr q<par_difference>, [sp, #256] // @slothy:reads=[scratch_word32,scratch_word33]
    ext v<par_overlap>.16b, v<par_diagonal0>.16b, v<par_diagonal1>.16b, #8
    add v<blocked_coeff1>.2d, v<par_diagonal1>.2d, v<par_overlap>.2d
    zip2 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<par_correction>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    mov x<partial>, x<chunk>
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #58
    str x<partial>, [sp, #64] // @slothy:writes=[scratch_word8]
    lsr x<partial>, x<chunk>, #6
    smull v<par_diagonal0>.2d, v<par_a0>.2s, v<par_b1>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a0>.4s, v<par_b0>.4s
    smlal v<par_diagonal0>.2d, v<par_a1>.2s, v<par_b0>.2s
    ldr q<par_difference>, [sp, #272] // @slothy:reads=[scratch_word34,scratch_word35]
    ext v<par_overlap>.16b, v<par_diagonal1>.16b, v<par_diagonal0>.16b, #8
    add v<blocked_coeff0>.2d, v<par_diagonal0>.2d, v<par_overlap>.2d
    zip1 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<par_correction>.2d
    smull v<par_diagonal1>.2d, v<par_a0>.2s, v<parity_rot1>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a0>.4s, v<parity_rot1>.4s
    smlal v<par_diagonal1>.2d, v<par_a1>.2s, v<parity_rot0>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a1>.4s, v<parity_rot0>.4s
    ldr q<par_difference>, [sp, #272] // @slothy:reads=[scratch_word34,scratch_word35]
    ext v<par_overlap>.16b, v<par_diagonal0>.16b, v<par_diagonal1>.16b, #8
    add v<blocked_coeff1>.2d, v<par_diagonal1>.2d, v<par_overlap>.2d
    zip2 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<par_correction>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #52
    str x<partial>, [sp, #72] // @slothy:writes=[scratch_word9]
    lsr x<partial>, x<chunk>, #12
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #46
    str x<partial>, [sp, #80] // @slothy:writes=[scratch_word10]
    lsr x<partial>, x<chunk>, #18
    smull v<par_diagonal0>.2d, v<par_a0>.2s, v<par_b2>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a0>.4s, v<par_b1>.4s
    smlal v<par_diagonal0>.2d, v<par_a1>.2s, v<par_b1>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a1>.4s, v<par_b0>.4s
    smlal v<par_diagonal0>.2d, v<par_a2>.2s, v<par_b0>.2s
    ldr q<par_difference>, [sp, #288] // @slothy:reads=[scratch_word36,scratch_word37]
    ext v<par_overlap>.16b, v<par_diagonal1>.16b, v<par_diagonal0>.16b, #8
    add v<blocked_coeff0>.2d, v<par_diagonal0>.2d, v<par_overlap>.2d
    zip1 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<par_correction>.2d
    smull v<par_diagonal1>.2d, v<par_a0>.2s, v<parity_rot2>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a0>.4s, v<parity_rot2>.4s
    smlal v<par_diagonal1>.2d, v<par_a1>.2s, v<parity_rot1>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a1>.4s, v<parity_rot1>.4s
    smlal v<par_diagonal1>.2d, v<par_a2>.2s, v<parity_rot0>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a2>.4s, v<parity_rot0>.4s
    ldr q<par_difference>, [sp, #288] // @slothy:reads=[scratch_word36,scratch_word37]
    ext v<par_overlap>.16b, v<par_diagonal0>.16b, v<par_diagonal1>.16b, #8
    add v<blocked_coeff1>.2d, v<par_diagonal1>.2d, v<par_overlap>.2d
    zip2 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<par_correction>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #40
    str x<partial>, [sp, #88] // @slothy:writes=[scratch_word11]
    lsr x<partial>, x<chunk>, #24
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #34
    str x<partial>, [sp, #96] // @slothy:writes=[scratch_word12]
    lsr x<partial>, x<chunk>, #30
    smull v<par_diagonal0>.2d, v<par_a0>.2s, v<par_b3>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a0>.4s, v<par_b2>.4s
    smlal v<par_diagonal0>.2d, v<par_a1>.2s, v<par_b2>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a1>.4s, v<par_b1>.4s
    smlal v<par_diagonal0>.2d, v<par_a2>.2s, v<par_b1>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a2>.4s, v<par_b0>.4s
    smlal v<par_diagonal0>.2d, v<par_a3>.2s, v<par_b0>.2s
    ldr q<par_difference>, [sp, #304] // @slothy:reads=[scratch_word38,scratch_word39]
    ext v<par_overlap>.16b, v<par_diagonal1>.16b, v<par_diagonal0>.16b, #8
    add v<blocked_coeff0>.2d, v<par_diagonal0>.2d, v<par_overlap>.2d
    zip1 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<par_correction>.2d
    smull v<par_diagonal1>.2d, v<par_a0>.2s, v<parity_rot3>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a0>.4s, v<parity_rot3>.4s
    smlal v<par_diagonal1>.2d, v<par_a1>.2s, v<parity_rot2>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a1>.4s, v<parity_rot2>.4s
    smlal v<par_diagonal1>.2d, v<par_a2>.2s, v<parity_rot1>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a2>.4s, v<parity_rot1>.4s
    smlal v<par_diagonal1>.2d, v<par_a3>.2s, v<parity_rot0>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a3>.4s, v<parity_rot0>.4s
    ldr q<par_difference>, [sp, #304] // @slothy:reads=[scratch_word38,scratch_word39]
    ext v<par_overlap>.16b, v<par_diagonal0>.16b, v<par_diagonal1>.16b, #8
    add v<blocked_coeff1>.2d, v<par_diagonal1>.2d, v<par_overlap>.2d
    zip2 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<par_correction>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #28
    str x<partial>, [sp, #104] // @slothy:writes=[scratch_word13]
    lsr x<partial>, x<chunk>, #36
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #22
    str x<partial>, [sp, #112] // @slothy:writes=[scratch_word14]
    lsr x<partial>, x<chunk>, #42
    smull v<par_diagonal0>.2d, v<par_a0>.2s, v<par_b4>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a0>.4s, v<par_b3>.4s
    smlal v<par_diagonal0>.2d, v<par_a1>.2s, v<par_b3>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a1>.4s, v<par_b2>.4s
    smlal v<par_diagonal0>.2d, v<par_a2>.2s, v<par_b2>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a2>.4s, v<par_b1>.4s
    smlal v<par_diagonal0>.2d, v<par_a3>.2s, v<par_b1>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a3>.4s, v<par_b0>.4s
    smlal v<par_diagonal0>.2d, v<par_a4>.2s, v<par_b0>.2s
    ldr q<par_difference>, [sp, #320] // @slothy:reads=[scratch_word40,scratch_word41]
    ext v<par_overlap>.16b, v<par_diagonal1>.16b, v<par_diagonal0>.16b, #8
    add v<blocked_coeff0>.2d, v<par_diagonal0>.2d, v<par_overlap>.2d
    zip1 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<par_correction>.2d
    smull v<par_diagonal1>.2d, v<par_a0>.2s, v<parity_rot4>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a0>.4s, v<parity_rot4>.4s
    smlal v<par_diagonal1>.2d, v<par_a1>.2s, v<parity_rot3>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a1>.4s, v<parity_rot3>.4s
    smlal v<par_diagonal1>.2d, v<par_a2>.2s, v<parity_rot2>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a2>.4s, v<parity_rot2>.4s
    smlal v<par_diagonal1>.2d, v<par_a3>.2s, v<parity_rot1>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a3>.4s, v<parity_rot1>.4s
    smlal v<par_diagonal1>.2d, v<par_a4>.2s, v<parity_rot0>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a4>.4s, v<parity_rot0>.4s
    ldr q<par_difference>, [sp, #320] // @slothy:reads=[scratch_word40,scratch_word41]
    ext v<par_overlap>.16b, v<par_diagonal0>.16b, v<par_diagonal1>.16b, #8
    add v<blocked_coeff1>.2d, v<par_diagonal1>.2d, v<par_overlap>.2d
    zip2 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<par_correction>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #16
    str x<partial>, [sp, #120] // @slothy:writes=[scratch_word15]
    lsr x<partial>, x<chunk>, #48
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #10
    str x<partial>, [sp, #128] // @slothy:writes=[scratch_word16]
    lsr x<partial>, x<chunk>, #54
    smull v<par_diagonal0>.2d, v<par_a0>.2s, v<par_b5>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a0>.4s, v<par_b4>.4s
    smlal v<par_diagonal0>.2d, v<par_a1>.2s, v<par_b4>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a1>.4s, v<par_b3>.4s
    smlal v<par_diagonal0>.2d, v<par_a2>.2s, v<par_b3>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a2>.4s, v<par_b2>.4s
    smlal v<par_diagonal0>.2d, v<par_a3>.2s, v<par_b2>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a3>.4s, v<par_b1>.4s
    smlal v<par_diagonal0>.2d, v<par_a4>.2s, v<par_b1>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a4>.4s, v<par_b0>.4s
    smlal v<par_diagonal0>.2d, v<par_a5>.2s, v<par_b0>.2s
    ldr q<par_difference>, [sp, #336] // @slothy:reads=[scratch_word42,scratch_word43]
    ext v<par_overlap>.16b, v<par_diagonal1>.16b, v<par_diagonal0>.16b, #8
    add v<blocked_coeff0>.2d, v<par_diagonal0>.2d, v<par_overlap>.2d
    zip1 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<par_correction>.2d
    smull v<par_diagonal1>.2d, v<par_a0>.2s, v<parity_rot5>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a0>.4s, v<parity_rot5>.4s
    smlal v<par_diagonal1>.2d, v<par_a1>.2s, v<parity_rot4>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a1>.4s, v<parity_rot4>.4s
    smlal v<par_diagonal1>.2d, v<par_a2>.2s, v<parity_rot3>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a2>.4s, v<parity_rot3>.4s
    smlal v<par_diagonal1>.2d, v<par_a3>.2s, v<parity_rot2>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a3>.4s, v<parity_rot2>.4s
    smlal v<par_diagonal1>.2d, v<par_a4>.2s, v<parity_rot1>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a4>.4s, v<parity_rot1>.4s
    smlal v<par_diagonal1>.2d, v<par_a5>.2s, v<parity_rot0>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a5>.4s, v<parity_rot0>.4s
    ldr q<par_difference>, [sp, #336] // @slothy:reads=[scratch_word42,scratch_word43]
    ext v<par_overlap>.16b, v<par_diagonal0>.16b, v<par_diagonal1>.16b, #8
    add v<blocked_coeff1>.2d, v<par_diagonal1>.2d, v<par_overlap>.2d
    zip2 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<par_correction>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #4
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #62
    str x<partial>, [sp, #136] // @slothy:writes=[scratch_word17]
    lsr x<partial>, x<chunk>, #2
    smull v<par_diagonal0>.2d, v<par_a0>.2s, v<par_b6>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a0>.4s, v<par_b5>.4s
    smlal v<par_diagonal0>.2d, v<par_a1>.2s, v<par_b5>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a1>.4s, v<par_b4>.4s
    smlal v<par_diagonal0>.2d, v<par_a2>.2s, v<par_b4>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a2>.4s, v<par_b3>.4s
    smlal v<par_diagonal0>.2d, v<par_a3>.2s, v<par_b3>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a3>.4s, v<par_b2>.4s
    smlal v<par_diagonal0>.2d, v<par_a4>.2s, v<par_b2>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a4>.4s, v<par_b1>.4s
    smlal v<par_diagonal0>.2d, v<par_a5>.2s, v<par_b1>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a5>.4s, v<par_b0>.4s
    smlal v<par_diagonal0>.2d, v<par_a6>.2s, v<par_b0>.2s
    ldr q<par_difference>, [sp, #352] // @slothy:reads=[scratch_word44,scratch_word45]
    ext v<par_overlap>.16b, v<par_diagonal1>.16b, v<par_diagonal0>.16b, #8
    add v<blocked_coeff0>.2d, v<par_diagonal0>.2d, v<par_overlap>.2d
    zip1 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<par_correction>.2d
    smull v<par_diagonal1>.2d, v<par_a0>.2s, v<parity_rot6>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a0>.4s, v<parity_rot6>.4s
    smlal v<par_diagonal1>.2d, v<par_a1>.2s, v<parity_rot5>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a1>.4s, v<parity_rot5>.4s
    smlal v<par_diagonal1>.2d, v<par_a2>.2s, v<parity_rot4>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a2>.4s, v<parity_rot4>.4s
    smlal v<par_diagonal1>.2d, v<par_a3>.2s, v<parity_rot3>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a3>.4s, v<parity_rot3>.4s
    smlal v<par_diagonal1>.2d, v<par_a4>.2s, v<parity_rot2>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a4>.4s, v<parity_rot2>.4s
    smlal v<par_diagonal1>.2d, v<par_a5>.2s, v<parity_rot1>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a5>.4s, v<parity_rot1>.4s
    smlal v<par_diagonal1>.2d, v<par_a6>.2s, v<parity_rot0>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a6>.4s, v<parity_rot0>.4s
    ldr q<par_difference>, [sp, #352] // @slothy:reads=[scratch_word44,scratch_word45]
    ext v<par_overlap>.16b, v<par_diagonal0>.16b, v<par_diagonal1>.16b, #8
    add v<blocked_coeff1>.2d, v<par_diagonal1>.2d, v<par_overlap>.2d
    zip2 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<par_correction>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #56
    str x<partial>, [sp, #144] // @slothy:writes=[scratch_word18]
    lsr x<partial>, x<chunk>, #8
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #50
    str x<partial>, [sp, #152] // @slothy:writes=[scratch_word19]
    lsr x<partial>, x<chunk>, #14
    smull2 v<par_diagonal0>.2d, v<par_a0>.4s, v<par_b6>.4s
    smlal v<par_diagonal0>.2d, v<par_a1>.2s, v<par_b6>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a1>.4s, v<par_b5>.4s
    smlal v<par_diagonal0>.2d, v<par_a2>.2s, v<par_b5>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a2>.4s, v<par_b4>.4s
    smlal v<par_diagonal0>.2d, v<par_a3>.2s, v<par_b4>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a3>.4s, v<par_b3>.4s
    smlal v<par_diagonal0>.2d, v<par_a4>.2s, v<par_b3>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a4>.4s, v<par_b2>.4s
    smlal v<par_diagonal0>.2d, v<par_a5>.2s, v<par_b2>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a5>.4s, v<par_b1>.4s
    smlal v<par_diagonal0>.2d, v<par_a6>.2s, v<par_b1>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a6>.4s, v<par_b0>.4s
    ldr q<par_difference>, [sp, #368] // @slothy:reads=[scratch_word46,scratch_word47]
    ext v<par_overlap>.16b, v<par_diagonal1>.16b, v<par_diagonal0>.16b, #8
    add v<blocked_coeff0>.2d, v<par_diagonal0>.2d, v<par_overlap>.2d
    zip1 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<par_correction>.2d
    smull v<par_diagonal1>.2d, v<par_a1>.2s, v<parity_rot6>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a1>.4s, v<parity_rot6>.4s
    smlal v<par_diagonal1>.2d, v<par_a2>.2s, v<parity_rot5>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a2>.4s, v<parity_rot5>.4s
    smlal v<par_diagonal1>.2d, v<par_a3>.2s, v<parity_rot4>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a3>.4s, v<parity_rot4>.4s
    smlal v<par_diagonal1>.2d, v<par_a4>.2s, v<parity_rot3>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a4>.4s, v<parity_rot3>.4s
    smlal v<par_diagonal1>.2d, v<par_a5>.2s, v<parity_rot2>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a5>.4s, v<parity_rot2>.4s
    smlal v<par_diagonal1>.2d, v<par_a6>.2s, v<parity_rot1>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a6>.4s, v<parity_rot1>.4s
    ldr q<par_difference>, [sp, #368] // @slothy:reads=[scratch_word46,scratch_word47]
    ext v<par_overlap>.16b, v<par_diagonal0>.16b, v<par_diagonal1>.16b, #8
    add v<blocked_coeff1>.2d, v<par_diagonal1>.2d, v<par_overlap>.2d
    zip2 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<par_correction>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #44
    str x<partial>, [sp, #160] // @slothy:writes=[scratch_word20]
    lsr x<partial>, x<chunk>, #20
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #38
    str x<partial>, [sp, #168] // @slothy:writes=[scratch_word21]
    lsr x<partial>, x<chunk>, #26
    smull2 v<par_diagonal0>.2d, v<par_a1>.4s, v<par_b6>.4s
    smlal v<par_diagonal0>.2d, v<par_a2>.2s, v<par_b6>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a2>.4s, v<par_b5>.4s
    smlal v<par_diagonal0>.2d, v<par_a3>.2s, v<par_b5>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a3>.4s, v<par_b4>.4s
    smlal v<par_diagonal0>.2d, v<par_a4>.2s, v<par_b4>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a4>.4s, v<par_b3>.4s
    smlal v<par_diagonal0>.2d, v<par_a5>.2s, v<par_b3>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a5>.4s, v<par_b2>.4s
    smlal v<par_diagonal0>.2d, v<par_a6>.2s, v<par_b2>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a6>.4s, v<par_b1>.4s
    ldr q<par_difference>, [sp, #384] // @slothy:reads=[scratch_word48,scratch_word49]
    ext v<par_overlap>.16b, v<par_diagonal1>.16b, v<par_diagonal0>.16b, #8
    add v<blocked_coeff0>.2d, v<par_diagonal0>.2d, v<par_overlap>.2d
    zip1 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<par_correction>.2d
    smull v<par_diagonal1>.2d, v<par_a2>.2s, v<parity_rot6>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a2>.4s, v<parity_rot6>.4s
    smlal v<par_diagonal1>.2d, v<par_a3>.2s, v<parity_rot5>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a3>.4s, v<parity_rot5>.4s
    smlal v<par_diagonal1>.2d, v<par_a4>.2s, v<parity_rot4>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a4>.4s, v<parity_rot4>.4s
    smlal v<par_diagonal1>.2d, v<par_a5>.2s, v<parity_rot3>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a5>.4s, v<parity_rot3>.4s
    smlal v<par_diagonal1>.2d, v<par_a6>.2s, v<parity_rot2>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a6>.4s, v<parity_rot2>.4s
    ldr q<par_difference>, [sp, #384] // @slothy:reads=[scratch_word48,scratch_word49]
    ext v<par_overlap>.16b, v<par_diagonal0>.16b, v<par_diagonal1>.16b, #8
    add v<blocked_coeff1>.2d, v<par_diagonal1>.2d, v<par_overlap>.2d
    zip2 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<par_correction>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #32
    str x<partial>, [sp, #176] // @slothy:writes=[scratch_word22]
    lsr x<partial>, x<chunk>, #32
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #26
    str x<partial>, [sp, #184] // @slothy:writes=[scratch_word23]
    lsr x<partial>, x<chunk>, #38
    smull2 v<par_diagonal0>.2d, v<par_a2>.4s, v<par_b6>.4s
    smlal v<par_diagonal0>.2d, v<par_a3>.2s, v<par_b6>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a3>.4s, v<par_b5>.4s
    smlal v<par_diagonal0>.2d, v<par_a4>.2s, v<par_b5>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a4>.4s, v<par_b4>.4s
    smlal v<par_diagonal0>.2d, v<par_a5>.2s, v<par_b4>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a5>.4s, v<par_b3>.4s
    smlal v<par_diagonal0>.2d, v<par_a6>.2s, v<par_b3>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a6>.4s, v<par_b2>.4s
    ldr q<par_difference>, [sp, #400] // @slothy:reads=[scratch_word50,scratch_word51]
    ext v<par_overlap>.16b, v<par_diagonal1>.16b, v<par_diagonal0>.16b, #8
    add v<blocked_coeff0>.2d, v<par_diagonal0>.2d, v<par_overlap>.2d
    zip1 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<par_correction>.2d
    smull v<par_diagonal1>.2d, v<par_a3>.2s, v<parity_rot6>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a3>.4s, v<parity_rot6>.4s
    smlal v<par_diagonal1>.2d, v<par_a4>.2s, v<parity_rot5>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a4>.4s, v<parity_rot5>.4s
    smlal v<par_diagonal1>.2d, v<par_a5>.2s, v<parity_rot4>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a5>.4s, v<parity_rot4>.4s
    smlal v<par_diagonal1>.2d, v<par_a6>.2s, v<parity_rot3>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a6>.4s, v<parity_rot3>.4s
    ldr q<par_difference>, [sp, #400] // @slothy:reads=[scratch_word50,scratch_word51]
    ext v<par_overlap>.16b, v<par_diagonal0>.16b, v<par_diagonal1>.16b, #8
    add v<blocked_coeff1>.2d, v<par_diagonal1>.2d, v<par_overlap>.2d
    zip2 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<par_correction>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #20
    str x<partial>, [sp, #192] // @slothy:writes=[scratch_word24]
    lsr x<partial>, x<chunk>, #44
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #14
    str x<partial>, [sp, #200] // @slothy:writes=[scratch_word25]
    lsr x<partial>, x<chunk>, #50
    smull2 v<par_diagonal0>.2d, v<par_a3>.4s, v<par_b6>.4s
    smlal v<par_diagonal0>.2d, v<par_a4>.2s, v<par_b6>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a4>.4s, v<par_b5>.4s
    smlal v<par_diagonal0>.2d, v<par_a5>.2s, v<par_b5>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a5>.4s, v<par_b4>.4s
    smlal v<par_diagonal0>.2d, v<par_a6>.2s, v<par_b4>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a6>.4s, v<par_b3>.4s
    ldr q<par_difference>, [sp, #416] // @slothy:reads=[scratch_word52,scratch_word53]
    ext v<par_overlap>.16b, v<par_diagonal1>.16b, v<par_diagonal0>.16b, #8
    add v<blocked_coeff0>.2d, v<par_diagonal0>.2d, v<par_overlap>.2d
    zip1 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<par_correction>.2d
    smull v<par_diagonal1>.2d, v<par_a4>.2s, v<parity_rot6>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a4>.4s, v<parity_rot6>.4s
    smlal v<par_diagonal1>.2d, v<par_a5>.2s, v<parity_rot5>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a5>.4s, v<parity_rot5>.4s
    smlal v<par_diagonal1>.2d, v<par_a6>.2s, v<parity_rot4>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a6>.4s, v<parity_rot4>.4s
    ldr q<par_difference>, [sp, #416] // @slothy:reads=[scratch_word52,scratch_word53]
    ext v<par_overlap>.16b, v<par_diagonal0>.16b, v<par_diagonal1>.16b, #8
    add v<blocked_coeff1>.2d, v<par_diagonal1>.2d, v<par_overlap>.2d
    zip2 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<par_correction>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #8
    str x<partial>, [sp, #208] // @slothy:writes=[scratch_word26]
    lsr x<partial>, x<chunk>, #56
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #2
    smull2 v<par_diagonal0>.2d, v<par_a4>.4s, v<par_b6>.4s
    smlal v<par_diagonal0>.2d, v<par_a5>.2s, v<par_b6>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a5>.4s, v<par_b5>.4s
    smlal v<par_diagonal0>.2d, v<par_a6>.2s, v<par_b5>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a6>.4s, v<par_b4>.4s
    ldr q<par_difference>, [sp, #432] // @slothy:reads=[scratch_word54,scratch_word55]
    ext v<par_overlap>.16b, v<par_diagonal1>.16b, v<par_diagonal0>.16b, #8
    add v<blocked_coeff0>.2d, v<par_diagonal0>.2d, v<par_overlap>.2d
    zip1 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<par_correction>.2d
    smull v<par_diagonal1>.2d, v<par_a5>.2s, v<parity_rot6>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a5>.4s, v<parity_rot6>.4s
    smlal v<par_diagonal1>.2d, v<par_a6>.2s, v<parity_rot5>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a6>.4s, v<parity_rot5>.4s
    ldr q<par_difference>, [sp, #432] // @slothy:reads=[scratch_word54,scratch_word55]
    ext v<par_overlap>.16b, v<par_diagonal0>.16b, v<par_diagonal1>.16b, #8
    add v<blocked_coeff1>.2d, v<par_diagonal1>.2d, v<par_overlap>.2d
    zip2 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<par_correction>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #60
    str x<partial>, [sp, #216] // @slothy:writes=[scratch_word27]
    lsr x<partial>, x<chunk>, #4
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #54
    str x<partial>, [sp, #224] // @slothy:writes=[scratch_word28]
    lsr x<partial>, x<chunk>, #10
    smull2 v<par_diagonal0>.2d, v<par_a5>.4s, v<par_b6>.4s
    smlal v<par_diagonal0>.2d, v<par_a6>.2s, v<par_b6>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a6>.4s, v<par_b5>.4s
    ldr q<par_difference>, [sp, #448] // @slothy:reads=[scratch_word56,scratch_word57]
    ext v<par_overlap>.16b, v<par_diagonal1>.16b, v<par_diagonal0>.16b, #8
    add v<blocked_coeff0>.2d, v<par_diagonal0>.2d, v<par_overlap>.2d
    zip1 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<par_correction>.2d
    smull v<par_diagonal1>.2d, v<par_a6>.2s, v<parity_rot6>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a6>.4s, v<parity_rot6>.4s
    ldr q<par_difference>, [sp, #448] // @slothy:reads=[scratch_word56,scratch_word57]
    ext v<par_overlap>.16b, v<par_diagonal0>.16b, v<par_diagonal1>.16b, #8
    add v<blocked_coeff1>.2d, v<par_diagonal1>.2d, v<par_overlap>.2d
    zip2 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<par_correction>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #48
    str x<partial>, [sp, #232] // @slothy:writes=[scratch_word29]
    lsr x<partial>, x<chunk>, #16
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #42
    str x<partial>, [sp, #240] // @slothy:writes=[scratch_word30]
    lsr x<partial>, x<chunk>, #22
    smull2 v<par_diagonal0>.2d, v<par_a6>.4s, v<par_b6>.4s
    ldr q<par_difference>, [sp, #464] // @slothy:reads=[scratch_word58,scratch_word59]
    ext v<par_overlap>.16b, v<par_diagonal1>.16b, v<par_diagonal0>.16b, #8
    add v<blocked_coeff0>.2d, v<par_diagonal0>.2d, v<par_overlap>.2d
    zip1 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<par_correction>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    orr x<partial>, x<partial>, x<even>, lsl #36
    str x<partial>, [sp, #248] // @slothy:writes=[scratch_word31]
slothy_zone0_end:

// Form the sparse Montgomery product halves two limbs at a time.
slothy_zone1_begin:
    movz x3, #41
    ldr x<low_digit>, [sp, #64] // @slothy:reads=[scratch_word8]
    ldr x<top_digit>, [sp, #152] // @slothy:reads=[scratch_word19]
    mul x4, x<low_digit>, x3
    adds x<top_digit>, x<top_digit>, x4, lsl #54
    str x<top_digit>, [sp, #152] // @slothy:writes=[scratch_word19]
    orr x3, x3, x3, lsl #32
    dup v<factor>.2d, x3
    ldr q<digits>, [sp, #64] // @slothy:reads=[scratch_word8,scratch_word9]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair0>.2d, v<bottom>.2d, #54
    ushr v<high_pair0>.2d, v<bottom>.2d, #10
    shl v<top>.2d, v<top>.2d, #22
    add v<high_pair0>.2d, v<high_pair0>.2d, v<top>.2d
    ldr q<digits>, [sp, #80] // @slothy:reads=[scratch_word10,scratch_word11]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair1>.2d, v<bottom>.2d, #54
    ushr v<high_pair1>.2d, v<bottom>.2d, #10
    shl v<top>.2d, v<top>.2d, #22
    add v<high_pair1>.2d, v<high_pair1>.2d, v<top>.2d
    ldr q<digits>, [sp, #96] // @slothy:reads=[scratch_word12,scratch_word13]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair2>.2d, v<bottom>.2d, #54
    ushr v<high_pair2>.2d, v<bottom>.2d, #10
    shl v<top>.2d, v<top>.2d, #22
    add v<high_pair2>.2d, v<high_pair2>.2d, v<top>.2d
    ldr q<digits>, [sp, #112] // @slothy:reads=[scratch_word14,scratch_word15]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair3>.2d, v<bottom>.2d, #54
    ushr v<high_pair3>.2d, v<bottom>.2d, #10
    shl v<top>.2d, v<top>.2d, #22
    add v<high_pair3>.2d, v<high_pair3>.2d, v<top>.2d
    ldr q<digits>, [sp, #128] // @slothy:reads=[scratch_word16,scratch_word17]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair4>.2d, v<bottom>.2d, #54
    ushr v<high_pair4>.2d, v<bottom>.2d, #10
    shl v<top>.2d, v<top>.2d, #22
    add v<high_pair4>.2d, v<high_pair4>.2d, v<top>.2d
    ldr q<digits>, [sp, #144] // @slothy:reads=[scratch_word18,scratch_word19]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair5>.2d, v<bottom>.2d, #54
    ushr v<high_pair5>.2d, v<bottom>.2d, #10
    shl v<top>.2d, v<top>.2d, #22
    add v<high_pair5>.2d, v<high_pair5>.2d, v<top>.2d
    umov x4, v<low_pair0>.d[1]
    ldr x<high_0>, [sp, #160] // @slothy:reads=[scratch_word20]
    adcs x<high_0>, x<high_0>, x4
    umov x4, v<low_pair1>.d[0]
    ldr x<high_1>, [sp, #168] // @slothy:reads=[scratch_word21]
    adcs x<high_1>, x<high_1>, x4
    umov x4, v<low_pair1>.d[1]
    ldr x<high_2>, [sp, #176] // @slothy:reads=[scratch_word22]
    adcs x<high_2>, x<high_2>, x4
    umov x4, v<low_pair2>.d[0]
    ldr x<high_3>, [sp, #184] // @slothy:reads=[scratch_word23]
    adcs x<high_3>, x<high_3>, x4
    umov x4, v<low_pair2>.d[1]
    ldr x<high_4>, [sp, #192] // @slothy:reads=[scratch_word24]
    adcs x<high_4>, x<high_4>, x4
    umov x4, v<low_pair3>.d[0]
    ldr x<high_5>, [sp, #200] // @slothy:reads=[scratch_word25]
    adcs x<high_5>, x<high_5>, x4
    umov x4, v<low_pair3>.d[1]
    ldr x<high_6>, [sp, #208] // @slothy:reads=[scratch_word26]
    adcs x<high_6>, x<high_6>, x4
    umov x4, v<low_pair4>.d[0]
    ldr x<high_7>, [sp, #216] // @slothy:reads=[scratch_word27]
    adcs x<high_7>, x<high_7>, x4
    umov x4, v<low_pair4>.d[1]
    ldr x<high_8>, [sp, #224] // @slothy:reads=[scratch_word28]
    adcs x<high_8>, x<high_8>, x4
    umov x4, v<low_pair5>.d[0]
    ldr x<high_9>, [sp, #232] // @slothy:reads=[scratch_word29]
    adcs x<high_9>, x<high_9>, x4
    umov x4, v<low_pair5>.d[1]
    ldr x<high_10>, [sp, #240] // @slothy:reads=[scratch_word30]
    adcs x<high_10>, x<high_10>, x4
    ldr x<high_11>, [sp, #248] // @slothy:reads=[scratch_word31]
    adc x<high_11>, x<high_11>, xzr
    umov x4, v<high_pair0>.d[0]
    adds x<high_0>, x<high_0>, x4
    umov x4, v<high_pair0>.d[1]
    adcs x<high_1>, x<high_1>, x4
    umov x4, v<high_pair1>.d[0]
    adcs x<high_2>, x<high_2>, x4
    umov x4, v<high_pair1>.d[1]
    adcs x<high_3>, x<high_3>, x4
    umov x4, v<high_pair2>.d[0]
    adcs x<high_4>, x<high_4>, x4
    umov x4, v<high_pair2>.d[1]
    adcs x<high_5>, x<high_5>, x4
    umov x4, v<high_pair3>.d[0]
    adcs x<high_6>, x<high_6>, x4
    umov x4, v<high_pair3>.d[1]
    adcs x<high_7>, x<high_7>, x4
    umov x4, v<high_pair4>.d[0]
    adcs x<high_8>, x<high_8>, x4
    umov x4, v<high_pair4>.d[1]
    adcs x<high_9>, x<high_9>, x4
    umov x4, v<high_pair5>.d[0]
    adcs x<high_10>, x<high_10>, x4
    umov x4, v<high_pair5>.d[1]
    adc x<high_11>, x<high_11>, x4
    and x3, x<high_0>, x<high_1>
    and x3, x3, x<high_2>
    and x3, x3, x<high_3>
    and x3, x3, x<high_4>
    and x3, x3, x<high_5>
    and x3, x3, x<high_6>
    and x3, x3, x<high_7>
    and x3, x3, x<high_8>
    and x3, x3, x<high_9>
    and x3, x3, x<high_10>
    adds x3, x3, #1
    adc x4, x<high_11>, xzr
    movz x3, #2624, lsl #48
    subs x4, x4, x3
    csel x<high_11>, x4, x<high_11>, cs
    adcs x<high_0>, x<high_0>, xzr
    str x<high_0>, [x0, #0] // @slothy:writes=[field_buffers]
    adcs x<high_1>, x<high_1>, xzr
    str x<high_1>, [x0, #8] // @slothy:writes=[field_buffers]
    adcs x<high_2>, x<high_2>, xzr
    str x<high_2>, [x0, #16] // @slothy:writes=[field_buffers]
    adcs x<high_3>, x<high_3>, xzr
    str x<high_3>, [x0, #24] // @slothy:writes=[field_buffers]
    adcs x<high_4>, x<high_4>, xzr
    str x<high_4>, [x0, #32] // @slothy:writes=[field_buffers]
    adcs x<high_5>, x<high_5>, xzr
    str x<high_5>, [x0, #40] // @slothy:writes=[field_buffers]
    adcs x<high_6>, x<high_6>, xzr
    str x<high_6>, [x0, #48] // @slothy:writes=[field_buffers]
    adcs x<high_7>, x<high_7>, xzr
    str x<high_7>, [x0, #56] // @slothy:writes=[field_buffers]
    adcs x<high_8>, x<high_8>, xzr
    str x<high_8>, [x0, #64] // @slothy:writes=[field_buffers]
    adcs x<high_9>, x<high_9>, xzr
    str x<high_9>, [x0, #72] // @slothy:writes=[field_buffers]
    adc x<high_10>, x<high_10>, xzr
    str x<high_10>, [x0, #80] // @slothy:writes=[field_buffers]
    str x<high_11>, [x0, #88] // @slothy:writes=[field_buffers]
slothy_zone1_end:

    ldp d8, d9, [sp, #0]
    ldp d10, d11, [sp, #16]
    ldp d12, d13, [sp, #32]
    ldp d14, d15, [sp, #48]
    add sp, sp, #480
    ret
.size fe41t2p758m1_montmul, .-fe41t2p758m1_montmul
.section .note.GNU-stack,"",%progbits
