// @id: gf_sat64_41t2p758m1_fp2_montmul__5
// @tags: sat64, fp2, montmul, ucano-ucano, fixed-scratch, neon, fmov-pack
// @parent: gf_sat64_41t2p758m1_fp2_montmul__4
// @sat64-recipe: neon-centered-karatsuba-fold-gauss
// @note: Fuse each Gauss component's carry, fold, and short quotient.
// @sat64-frame: 1760
// @sat64-save-x19-x24: yes
// @sat64-save-d8-d15: yes
// @region-live-gprs: x3, x4

// ABI: x0 = out, x1 = a, x2 = b. Each buffer holds 24 little-endian words.
// Coefficients are canonical modulo 41*2^758-1.
// R is 2^768. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe41t2p758m1_xp2a1_montmul
.type fe41t2p758m1_xp2a1_montmul, %function
fe41t2p758m1_xp2a1_montmul:
    sub sp, sp, #1760
    stp x19, x20, [sp, #0]
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp d8, d9, [sp, #48]
    stp d10, d11, [sp, #64]
    stp d12, d13, [sp, #80]
    stp d14, d15, [sp, #96]

// Save the left imaginary coefficient and both signed left combinations.
slothy_zone0_begin:
    movi v<prepared_a0_mask>.16b, #255
    ushr v<prepared_a0_mask>.4s, v<prepared_a0_mask>.4s, #3
    ldr q<prepared_a0_raw0>, [x1, #0] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<prepared_a0_raw0>.16b, v<prepared_a0_raw0>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<prepared_a0_raw0>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a00>.16b, v<digits>.16b, v<prepared_a0_mask>.16b
    ldr q<prepared_a0_raw1>, [x1, #16] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<prepared_a0_raw0>.16b, v<prepared_a0_raw1>.16b, #14
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a01>.16b, v<digits>.16b, v<prepared_a0_mask>.16b
    ldr q<prepared_a0_raw2>, [x1, #32] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<prepared_a0_raw1>.16b, v<prepared_a0_raw2>.16b, #13
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a02>.16b, v<digits>.16b, v<prepared_a0_mask>.16b
    ldr q<prepared_a0_raw3>, [x1, #48] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<prepared_a0_raw2>.16b, v<prepared_a0_raw3>.16b, #11
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a03>.16b, v<digits>.16b, v<prepared_a0_mask>.16b
    ldr q<prepared_a0_raw4>, [x1, #64] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<prepared_a0_raw3>.16b, v<prepared_a0_raw4>.16b, #10
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a04>.16b, v<digits>.16b, v<prepared_a0_mask>.16b
    ldr q<prepared_a0_raw5>, [x1, #80] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<prepared_a0_raw4>.16b, v<prepared_a0_raw5>.16b, #8
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a05>.16b, v<digits>.16b, v<prepared_a0_mask>.16b
    movi v<prepared_a0_zero>.16b, #0
    ext v<group_data>.16b, v<prepared_a0_raw5>.16b, v<prepared_a0_zero>.16b, #7
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a06>.16b, v<digits>.16b, v<prepared_a0_mask>.16b
    movi v<prepared_a1_mask>.16b, #255
    ushr v<prepared_a1_mask>.4s, v<prepared_a1_mask>.4s, #3
    ldr q<prepared_a1_raw0>, [x1, #96] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<prepared_a1_raw0>.16b, v<prepared_a1_raw0>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<prepared_a1_raw0>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a10>.16b, v<digits>.16b, v<prepared_a1_mask>.16b
    ldr q<prepared_a1_raw1>, [x1, #112] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<prepared_a1_raw0>.16b, v<prepared_a1_raw1>.16b, #14
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a11>.16b, v<digits>.16b, v<prepared_a1_mask>.16b
    ldr q<prepared_a1_raw2>, [x1, #128] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<prepared_a1_raw1>.16b, v<prepared_a1_raw2>.16b, #13
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a12>.16b, v<digits>.16b, v<prepared_a1_mask>.16b
    ldr q<prepared_a1_raw3>, [x1, #144] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<prepared_a1_raw2>.16b, v<prepared_a1_raw3>.16b, #11
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a13>.16b, v<digits>.16b, v<prepared_a1_mask>.16b
    ldr q<prepared_a1_raw4>, [x1, #160] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<prepared_a1_raw3>.16b, v<prepared_a1_raw4>.16b, #10
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a14>.16b, v<digits>.16b, v<prepared_a1_mask>.16b
    ldr q<prepared_a1_raw5>, [x1, #176] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<prepared_a1_raw4>.16b, v<prepared_a1_raw5>.16b, #8
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a15>.16b, v<digits>.16b, v<prepared_a1_mask>.16b
    movi v<prepared_a1_zero>.16b, #0
    ext v<group_data>.16b, v<prepared_a1_raw5>.16b, v<prepared_a1_zero>.16b, #7
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a16>.16b, v<digits>.16b, v<prepared_a1_mask>.16b
    str q<prepared_a10>, [sp, #768] // @slothy:writes=[scratch_word96,scratch_word97]
    sub v<prepared_term>.4s, v<prepared_a00>.4s, v<prepared_a10>.4s
    str q<prepared_term>, [sp, #544] // @slothy:writes=[scratch_word68,scratch_word69]
    add v<prepared_term>.4s, v<prepared_a00>.4s, v<prepared_a10>.4s
    str q<prepared_term>, [sp, #656] // @slothy:writes=[scratch_word82,scratch_word83]
    str q<prepared_a11>, [sp, #784] // @slothy:writes=[scratch_word98,scratch_word99]
    sub v<prepared_term>.4s, v<prepared_a01>.4s, v<prepared_a11>.4s
    str q<prepared_term>, [sp, #560] // @slothy:writes=[scratch_word70,scratch_word71]
    add v<prepared_term>.4s, v<prepared_a01>.4s, v<prepared_a11>.4s
    str q<prepared_term>, [sp, #672] // @slothy:writes=[scratch_word84,scratch_word85]
    str q<prepared_a12>, [sp, #800] // @slothy:writes=[scratch_word100,scratch_word101]
    sub v<prepared_term>.4s, v<prepared_a02>.4s, v<prepared_a12>.4s
    str q<prepared_term>, [sp, #576] // @slothy:writes=[scratch_word72,scratch_word73]
    add v<prepared_term>.4s, v<prepared_a02>.4s, v<prepared_a12>.4s
    str q<prepared_term>, [sp, #688] // @slothy:writes=[scratch_word86,scratch_word87]
    str q<prepared_a13>, [sp, #816] // @slothy:writes=[scratch_word102,scratch_word103]
    sub v<prepared_term>.4s, v<prepared_a03>.4s, v<prepared_a13>.4s
    str q<prepared_term>, [sp, #592] // @slothy:writes=[scratch_word74,scratch_word75]
    add v<prepared_term>.4s, v<prepared_a03>.4s, v<prepared_a13>.4s
    str q<prepared_term>, [sp, #704] // @slothy:writes=[scratch_word88,scratch_word89]
    str q<prepared_a14>, [sp, #832] // @slothy:writes=[scratch_word104,scratch_word105]
    sub v<prepared_term>.4s, v<prepared_a04>.4s, v<prepared_a14>.4s
    str q<prepared_term>, [sp, #608] // @slothy:writes=[scratch_word76,scratch_word77]
    add v<prepared_term>.4s, v<prepared_a04>.4s, v<prepared_a14>.4s
    str q<prepared_term>, [sp, #720] // @slothy:writes=[scratch_word90,scratch_word91]
    str q<prepared_a15>, [sp, #848] // @slothy:writes=[scratch_word106,scratch_word107]
    sub v<prepared_term>.4s, v<prepared_a05>.4s, v<prepared_a15>.4s
    str q<prepared_term>, [sp, #624] // @slothy:writes=[scratch_word78,scratch_word79]
    add v<prepared_term>.4s, v<prepared_a05>.4s, v<prepared_a15>.4s
    str q<prepared_term>, [sp, #736] // @slothy:writes=[scratch_word92,scratch_word93]
    str q<prepared_a16>, [sp, #864] // @slothy:writes=[scratch_word108,scratch_word109]
    sub v<prepared_term>.4s, v<prepared_a06>.4s, v<prepared_a16>.4s
    str q<prepared_term>, [sp, #640] // @slothy:writes=[scratch_word80,scratch_word81]
    add v<prepared_term>.4s, v<prepared_a06>.4s, v<prepared_a16>.4s
    str q<prepared_term>, [sp, #752] // @slothy:writes=[scratch_word94,scratch_word95]
slothy_zone0_end:

// Save the two right coefficients and their signed difference.
slothy_zone1_begin:
    movi v<prepared_b0_mask>.16b, #255
    ushr v<prepared_b0_mask>.4s, v<prepared_b0_mask>.4s, #3
    ldr q<prepared_b0_raw0>, [x2, #0] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<prepared_b0_raw0>.16b, v<prepared_b0_raw0>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<prepared_b0_raw0>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b00>.16b, v<digits>.16b, v<prepared_b0_mask>.16b
    ldr q<prepared_b0_raw1>, [x2, #16] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<prepared_b0_raw0>.16b, v<prepared_b0_raw1>.16b, #14
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b01>.16b, v<digits>.16b, v<prepared_b0_mask>.16b
    ldr q<prepared_b0_raw2>, [x2, #32] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<prepared_b0_raw1>.16b, v<prepared_b0_raw2>.16b, #13
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b02>.16b, v<digits>.16b, v<prepared_b0_mask>.16b
    ldr q<prepared_b0_raw3>, [x2, #48] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<prepared_b0_raw2>.16b, v<prepared_b0_raw3>.16b, #11
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b03>.16b, v<digits>.16b, v<prepared_b0_mask>.16b
    ldr q<prepared_b0_raw4>, [x2, #64] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<prepared_b0_raw3>.16b, v<prepared_b0_raw4>.16b, #10
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b04>.16b, v<digits>.16b, v<prepared_b0_mask>.16b
    ldr q<prepared_b0_raw5>, [x2, #80] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<prepared_b0_raw4>.16b, v<prepared_b0_raw5>.16b, #8
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b05>.16b, v<digits>.16b, v<prepared_b0_mask>.16b
    movi v<prepared_b0_zero>.16b, #0
    ext v<group_data>.16b, v<prepared_b0_raw5>.16b, v<prepared_b0_zero>.16b, #7
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b06>.16b, v<digits>.16b, v<prepared_b0_mask>.16b
    movi v<prepared_b1_mask>.16b, #255
    ushr v<prepared_b1_mask>.4s, v<prepared_b1_mask>.4s, #3
    ldr q<prepared_b1_raw0>, [x2, #96] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<prepared_b1_raw0>.16b, v<prepared_b1_raw0>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<prepared_b1_raw0>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b10>.16b, v<digits>.16b, v<prepared_b1_mask>.16b
    ldr q<prepared_b1_raw1>, [x2, #112] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<prepared_b1_raw0>.16b, v<prepared_b1_raw1>.16b, #14
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b11>.16b, v<digits>.16b, v<prepared_b1_mask>.16b
    ldr q<prepared_b1_raw2>, [x2, #128] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<prepared_b1_raw1>.16b, v<prepared_b1_raw2>.16b, #13
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b12>.16b, v<digits>.16b, v<prepared_b1_mask>.16b
    ldr q<prepared_b1_raw3>, [x2, #144] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<prepared_b1_raw2>.16b, v<prepared_b1_raw3>.16b, #11
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b13>.16b, v<digits>.16b, v<prepared_b1_mask>.16b
    ldr q<prepared_b1_raw4>, [x2, #160] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<prepared_b1_raw3>.16b, v<prepared_b1_raw4>.16b, #10
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b14>.16b, v<digits>.16b, v<prepared_b1_mask>.16b
    ldr q<prepared_b1_raw5>, [x2, #176] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<prepared_b1_raw4>.16b, v<prepared_b1_raw5>.16b, #8
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b15>.16b, v<digits>.16b, v<prepared_b1_mask>.16b
    movi v<prepared_b1_zero>.16b, #0
    ext v<group_data>.16b, v<prepared_b1_raw5>.16b, v<prepared_b1_zero>.16b, #7
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b16>.16b, v<digits>.16b, v<prepared_b1_mask>.16b
    str q<prepared_b00>, [sp, #880] // @slothy:writes=[scratch_word110,scratch_word111]
    str q<prepared_b10>, [sp, #992] // @slothy:writes=[scratch_word124,scratch_word125]
    sub v<prepared_term>.4s, v<prepared_b00>.4s, v<prepared_b10>.4s
    str q<prepared_term>, [sp, #1104] // @slothy:writes=[scratch_word138,scratch_word139]
    str q<prepared_b01>, [sp, #896] // @slothy:writes=[scratch_word112,scratch_word113]
    str q<prepared_b11>, [sp, #1008] // @slothy:writes=[scratch_word126,scratch_word127]
    sub v<prepared_term>.4s, v<prepared_b01>.4s, v<prepared_b11>.4s
    str q<prepared_term>, [sp, #1120] // @slothy:writes=[scratch_word140,scratch_word141]
    str q<prepared_b02>, [sp, #912] // @slothy:writes=[scratch_word114,scratch_word115]
    str q<prepared_b12>, [sp, #1024] // @slothy:writes=[scratch_word128,scratch_word129]
    sub v<prepared_term>.4s, v<prepared_b02>.4s, v<prepared_b12>.4s
    str q<prepared_term>, [sp, #1136] // @slothy:writes=[scratch_word142,scratch_word143]
    str q<prepared_b03>, [sp, #928] // @slothy:writes=[scratch_word116,scratch_word117]
    str q<prepared_b13>, [sp, #1040] // @slothy:writes=[scratch_word130,scratch_word131]
    sub v<prepared_term>.4s, v<prepared_b03>.4s, v<prepared_b13>.4s
    str q<prepared_term>, [sp, #1152] // @slothy:writes=[scratch_word144,scratch_word145]
    str q<prepared_b04>, [sp, #944] // @slothy:writes=[scratch_word118,scratch_word119]
    str q<prepared_b14>, [sp, #1056] // @slothy:writes=[scratch_word132,scratch_word133]
    sub v<prepared_term>.4s, v<prepared_b04>.4s, v<prepared_b14>.4s
    str q<prepared_term>, [sp, #1168] // @slothy:writes=[scratch_word146,scratch_word147]
    str q<prepared_b05>, [sp, #960] // @slothy:writes=[scratch_word120,scratch_word121]
    str q<prepared_b15>, [sp, #1072] // @slothy:writes=[scratch_word134,scratch_word135]
    sub v<prepared_term>.4s, v<prepared_b05>.4s, v<prepared_b15>.4s
    str q<prepared_term>, [sp, #1184] // @slothy:writes=[scratch_word148,scratch_word149]
    str q<prepared_b06>, [sp, #976] // @slothy:writes=[scratch_word122,scratch_word123]
    str q<prepared_b16>, [sp, #1088] // @slothy:writes=[scratch_word136,scratch_word137]
    sub v<prepared_term>.4s, v<prepared_b06>.4s, v<prepared_b16>.4s
    str q<prepared_term>, [sp, #1200] // @slothy:writes=[scratch_word150,scratch_word151]
slothy_zone1_end:

// Keep the uncarried coefficients of a1 times the signed difference b0 minus b1.
slothy_zone2_begin:
    movi v<poly_zero>.16b, #0
    ldr q<tile0_left0>, [sp, #768] // @slothy:reads=[scratch_word96,scratch_word97]
    ldr q<tile0_left1>, [sp, #784] // @slothy:reads=[scratch_word98,scratch_word99]
    ldr q<tile0_left2>, [sp, #800] // @slothy:reads=[scratch_word100,scratch_word101]
    ldr q<tile0_left3>, [sp, #816] // @slothy:reads=[scratch_word102,scratch_word103]
    zip1 v<tile0_left3>.2d, v<tile0_left3>.2d, v<poly_zero>.2d
    ldr q<tile0_right0>, [sp, #1104] // @slothy:reads=[scratch_word138,scratch_word139]
    ldr q<tile0_right1>, [sp, #1120] // @slothy:reads=[scratch_word140,scratch_word141]
    ldr q<tile0_right2>, [sp, #1136] // @slothy:reads=[scratch_word142,scratch_word143]
    ldr q<tile0_right3>, [sp, #1152] // @slothy:reads=[scratch_word144,scratch_word145]
    zip1 v<tile0_right3>.2d, v<tile0_right3>.2d, v<poly_zero>.2d
    ext v<tile0_first>.16b, v<poly_zero>.16b, v<tile0_left0>.16b, #12
    ext v<tile0_shift0>.16b, v<tile0_left0>.16b, v<tile0_left1>.16b, #4
    ext v<tile0_shift1>.16b, v<tile0_left1>.16b, v<tile0_left2>.16b, #4
    ext v<tile0_shift2>.16b, v<tile0_left2>.16b, v<tile0_left3>.16b, #4
    ext v<tile0_shift3>.16b, v<tile0_left3>.16b, v<poly_zero>.16b, #4
    smull v<diagonal>.2d, v<tile0_left0>.2s, v<tile0_right0>.s[0]
    smlal v<diagonal>.2d, v<tile0_first>.2s, v<tile0_right0>.s[1]
    str q<diagonal>, [sp, #1216] // @slothy:writes=[scratch_word152,scratch_word153]
    smull2 v<diagonal>.2d, v<tile0_left0>.4s, v<tile0_right0>.s[0]
    smlal v<diagonal>.2d, v<tile0_shift0>.2s, v<tile0_right0>.s[1]
    smlal v<diagonal>.2d, v<tile0_left0>.2s, v<tile0_right0>.s[2]
    smlal v<diagonal>.2d, v<tile0_first>.2s, v<tile0_right0>.s[3]
    str q<diagonal>, [sp, #1232] // @slothy:writes=[scratch_word154,scratch_word155]
    smull v<diagonal>.2d, v<tile0_left1>.2s, v<tile0_right0>.s[0]
    smlal2 v<diagonal>.2d, v<tile0_shift0>.4s, v<tile0_right0>.s[1]
    smlal2 v<diagonal>.2d, v<tile0_left0>.4s, v<tile0_right0>.s[2]
    smlal v<diagonal>.2d, v<tile0_shift0>.2s, v<tile0_right0>.s[3]
    smlal v<diagonal>.2d, v<tile0_left0>.2s, v<tile0_right1>.s[0]
    smlal v<diagonal>.2d, v<tile0_first>.2s, v<tile0_right1>.s[1]
    str q<diagonal>, [sp, #1248] // @slothy:writes=[scratch_word156,scratch_word157]
    smull2 v<diagonal>.2d, v<tile0_left1>.4s, v<tile0_right0>.s[0]
    smlal v<diagonal>.2d, v<tile0_shift1>.2s, v<tile0_right0>.s[1]
    smlal v<diagonal>.2d, v<tile0_left1>.2s, v<tile0_right0>.s[2]
    smlal2 v<diagonal>.2d, v<tile0_shift0>.4s, v<tile0_right0>.s[3]
    smlal2 v<diagonal>.2d, v<tile0_left0>.4s, v<tile0_right1>.s[0]
    smlal v<diagonal>.2d, v<tile0_shift0>.2s, v<tile0_right1>.s[1]
    smlal v<diagonal>.2d, v<tile0_left0>.2s, v<tile0_right1>.s[2]
    smlal v<diagonal>.2d, v<tile0_first>.2s, v<tile0_right1>.s[3]
    str q<diagonal>, [sp, #1264] // @slothy:writes=[scratch_word158,scratch_word159]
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
    str q<diagonal>, [sp, #1280] // @slothy:writes=[scratch_word160,scratch_word161]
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
    str q<diagonal>, [sp, #1296] // @slothy:writes=[scratch_word162,scratch_word163]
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
    str q<diagonal>, [sp, #1312] // @slothy:writes=[scratch_word164,scratch_word165]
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
    str q<diagonal>, [sp, #1328] // @slothy:writes=[scratch_word166,scratch_word167]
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
    str q<diagonal>, [sp, #1344] // @slothy:writes=[scratch_word168,scratch_word169]
    smull v<diagonal>.2d, v<tile0_shift3>.2s, v<tile0_right1>.s[1]
    smlal v<diagonal>.2d, v<tile0_left3>.2s, v<tile0_right1>.s[2]
    smlal2 v<diagonal>.2d, v<tile0_shift2>.4s, v<tile0_right1>.s[3]
    smlal2 v<diagonal>.2d, v<tile0_left2>.4s, v<tile0_right2>.s[0]
    smlal v<diagonal>.2d, v<tile0_shift2>.2s, v<tile0_right2>.s[1]
    smlal v<diagonal>.2d, v<tile0_left2>.2s, v<tile0_right2>.s[2]
    smlal2 v<diagonal>.2d, v<tile0_shift1>.4s, v<tile0_right2>.s[3]
    smlal2 v<diagonal>.2d, v<tile0_left1>.4s, v<tile0_right3>.s[0]
    smlal v<diagonal>.2d, v<tile0_shift1>.2s, v<tile0_right3>.s[1]
    str q<diagonal>, [sp, #1360] // @slothy:writes=[scratch_word170,scratch_word171]
    smull v<diagonal>.2d, v<tile0_shift3>.2s, v<tile0_right1>.s[3]
    smlal v<diagonal>.2d, v<tile0_left3>.2s, v<tile0_right2>.s[0]
    smlal2 v<diagonal>.2d, v<tile0_shift2>.4s, v<tile0_right2>.s[1]
    smlal2 v<diagonal>.2d, v<tile0_left2>.4s, v<tile0_right2>.s[2]
    smlal v<diagonal>.2d, v<tile0_shift2>.2s, v<tile0_right2>.s[3]
    smlal v<diagonal>.2d, v<tile0_left2>.2s, v<tile0_right3>.s[0]
    smlal2 v<diagonal>.2d, v<tile0_shift1>.4s, v<tile0_right3>.s[1]
    str q<diagonal>, [sp, #1376] // @slothy:writes=[scratch_word172,scratch_word173]
    smull v<diagonal>.2d, v<tile0_shift3>.2s, v<tile0_right2>.s[1]
    smlal v<diagonal>.2d, v<tile0_left3>.2s, v<tile0_right2>.s[2]
    smlal2 v<diagonal>.2d, v<tile0_shift2>.4s, v<tile0_right2>.s[3]
    smlal2 v<diagonal>.2d, v<tile0_left2>.4s, v<tile0_right3>.s[0]
    smlal v<diagonal>.2d, v<tile0_shift2>.2s, v<tile0_right3>.s[1]
    str q<diagonal>, [sp, #1392] // @slothy:writes=[scratch_word174,scratch_word175]
    smull v<diagonal>.2d, v<tile0_shift3>.2s, v<tile0_right2>.s[3]
    smlal v<diagonal>.2d, v<tile0_left3>.2s, v<tile0_right3>.s[0]
    smlal2 v<diagonal>.2d, v<tile0_shift2>.4s, v<tile0_right3>.s[1]
    str q<diagonal>, [sp, #1408] // @slothy:writes=[scratch_word176,scratch_word177]
    smull v<diagonal>.2d, v<tile0_shift3>.2s, v<tile0_right3>.s[1]
    str q<diagonal>, [sp, #1424] // @slothy:writes=[scratch_word178,scratch_word179]
    ldr q<slice_low>, [sp, #816] // @slothy:reads=[scratch_word102,scratch_word103]
    ldr q<slice_high>, [sp, #832] // @slothy:reads=[scratch_word104,scratch_word105]
    ext v<tile1_left0>.16b, v<slice_low>.16b, v<slice_high>.16b, #8
    ldr q<slice_low>, [sp, #832] // @slothy:reads=[scratch_word104,scratch_word105]
    ldr q<slice_high>, [sp, #848] // @slothy:reads=[scratch_word106,scratch_word107]
    ext v<tile1_left1>.16b, v<slice_low>.16b, v<slice_high>.16b, #8
    ldr q<slice_low>, [sp, #848] // @slothy:reads=[scratch_word106,scratch_word107]
    ldr q<slice_high>, [sp, #864] // @slothy:reads=[scratch_word108,scratch_word109]
    ext v<tile1_left2>.16b, v<slice_low>.16b, v<slice_high>.16b, #8
    ldr q<slice_low>, [sp, #864] // @slothy:reads=[scratch_word108,scratch_word109]
    ext v<tile1_left3>.16b, v<slice_low>.16b, v<poly_zero>.16b, #8
    ldr q<slice_low>, [sp, #1152] // @slothy:reads=[scratch_word144,scratch_word145]
    ldr q<slice_high>, [sp, #1168] // @slothy:reads=[scratch_word146,scratch_word147]
    ext v<tile1_right0>.16b, v<slice_low>.16b, v<slice_high>.16b, #8
    ldr q<slice_low>, [sp, #1168] // @slothy:reads=[scratch_word146,scratch_word147]
    ldr q<slice_high>, [sp, #1184] // @slothy:reads=[scratch_word148,scratch_word149]
    ext v<tile1_right1>.16b, v<slice_low>.16b, v<slice_high>.16b, #8
    ldr q<slice_low>, [sp, #1184] // @slothy:reads=[scratch_word148,scratch_word149]
    ldr q<slice_high>, [sp, #1200] // @slothy:reads=[scratch_word150,scratch_word151]
    ext v<tile1_right2>.16b, v<slice_low>.16b, v<slice_high>.16b, #8
    ldr q<slice_low>, [sp, #1200] // @slothy:reads=[scratch_word150,scratch_word151]
    ext v<tile1_right3>.16b, v<slice_low>.16b, v<poly_zero>.16b, #8
    ext v<tile1_first>.16b, v<poly_zero>.16b, v<tile1_left0>.16b, #12
    ext v<tile1_shift0>.16b, v<tile1_left0>.16b, v<tile1_left1>.16b, #4
    ext v<tile1_shift1>.16b, v<tile1_left1>.16b, v<tile1_left2>.16b, #4
    ext v<tile1_shift2>.16b, v<tile1_left2>.16b, v<tile1_left3>.16b, #4
    smull v<diagonal>.2d, v<tile1_left0>.2s, v<tile1_right0>.s[0]
    smlal v<diagonal>.2d, v<tile1_first>.2s, v<tile1_right0>.s[1]
    str q<diagonal>, [sp, #1440] // @slothy:writes=[scratch_word180,scratch_word181]
    smull2 v<diagonal>.2d, v<tile1_left0>.4s, v<tile1_right0>.s[0]
    smlal v<diagonal>.2d, v<tile1_shift0>.2s, v<tile1_right0>.s[1]
    smlal v<diagonal>.2d, v<tile1_left0>.2s, v<tile1_right0>.s[2]
    smlal v<diagonal>.2d, v<tile1_first>.2s, v<tile1_right0>.s[3]
    str q<diagonal>, [sp, #1456] // @slothy:writes=[scratch_word182,scratch_word183]
    smull v<diagonal>.2d, v<tile1_left1>.2s, v<tile1_right0>.s[0]
    smlal2 v<diagonal>.2d, v<tile1_shift0>.4s, v<tile1_right0>.s[1]
    smlal2 v<diagonal>.2d, v<tile1_left0>.4s, v<tile1_right0>.s[2]
    smlal v<diagonal>.2d, v<tile1_shift0>.2s, v<tile1_right0>.s[3]
    smlal v<diagonal>.2d, v<tile1_left0>.2s, v<tile1_right1>.s[0]
    smlal v<diagonal>.2d, v<tile1_first>.2s, v<tile1_right1>.s[1]
    str q<diagonal>, [sp, #1472] // @slothy:writes=[scratch_word184,scratch_word185]
    smull2 v<diagonal>.2d, v<tile1_left1>.4s, v<tile1_right0>.s[0]
    smlal v<diagonal>.2d, v<tile1_shift1>.2s, v<tile1_right0>.s[1]
    smlal v<diagonal>.2d, v<tile1_left1>.2s, v<tile1_right0>.s[2]
    smlal2 v<diagonal>.2d, v<tile1_shift0>.4s, v<tile1_right0>.s[3]
    smlal2 v<diagonal>.2d, v<tile1_left0>.4s, v<tile1_right1>.s[0]
    smlal v<diagonal>.2d, v<tile1_shift0>.2s, v<tile1_right1>.s[1]
    smlal v<diagonal>.2d, v<tile1_left0>.2s, v<tile1_right1>.s[2]
    smlal v<diagonal>.2d, v<tile1_first>.2s, v<tile1_right1>.s[3]
    str q<diagonal>, [sp, #1488] // @slothy:writes=[scratch_word186,scratch_word187]
    smull v<diagonal>.2d, v<tile1_left2>.2s, v<tile1_right0>.s[0]
    smlal2 v<diagonal>.2d, v<tile1_shift1>.4s, v<tile1_right0>.s[1]
    smlal2 v<diagonal>.2d, v<tile1_left1>.4s, v<tile1_right0>.s[2]
    smlal v<diagonal>.2d, v<tile1_shift1>.2s, v<tile1_right0>.s[3]
    smlal v<diagonal>.2d, v<tile1_left1>.2s, v<tile1_right1>.s[0]
    smlal2 v<diagonal>.2d, v<tile1_shift0>.4s, v<tile1_right1>.s[1]
    smlal2 v<diagonal>.2d, v<tile1_left0>.4s, v<tile1_right1>.s[2]
    smlal v<diagonal>.2d, v<tile1_shift0>.2s, v<tile1_right1>.s[3]
    smlal v<diagonal>.2d, v<tile1_left0>.2s, v<tile1_right2>.s[0]
    smlal v<diagonal>.2d, v<tile1_first>.2s, v<tile1_right2>.s[1]
    str q<diagonal>, [sp, #1504] // @slothy:writes=[scratch_word188,scratch_word189]
    smull2 v<diagonal>.2d, v<tile1_left2>.4s, v<tile1_right0>.s[0]
    smlal v<diagonal>.2d, v<tile1_shift2>.2s, v<tile1_right0>.s[1]
    smlal v<diagonal>.2d, v<tile1_left2>.2s, v<tile1_right0>.s[2]
    smlal2 v<diagonal>.2d, v<tile1_shift1>.4s, v<tile1_right0>.s[3]
    smlal2 v<diagonal>.2d, v<tile1_left1>.4s, v<tile1_right1>.s[0]
    smlal v<diagonal>.2d, v<tile1_shift1>.2s, v<tile1_right1>.s[1]
    smlal v<diagonal>.2d, v<tile1_left1>.2s, v<tile1_right1>.s[2]
    smlal2 v<diagonal>.2d, v<tile1_shift0>.4s, v<tile1_right1>.s[3]
    smlal2 v<diagonal>.2d, v<tile1_left0>.4s, v<tile1_right2>.s[0]
    smlal v<diagonal>.2d, v<tile1_shift0>.2s, v<tile1_right2>.s[1]
    smlal v<diagonal>.2d, v<tile1_left0>.2s, v<tile1_right2>.s[2]
    smlal v<diagonal>.2d, v<tile1_first>.2s, v<tile1_right2>.s[3]
    str q<diagonal>, [sp, #1520] // @slothy:writes=[scratch_word190,scratch_word191]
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
    str q<diagonal>, [sp, #1536] // @slothy:writes=[scratch_word192,scratch_word193]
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
    str q<diagonal>, [sp, #1552] // @slothy:writes=[scratch_word194,scratch_word195]
    smull v<diagonal>.2d, v<tile1_left3>.2s, v<tile1_right1>.s[0]
    smlal2 v<diagonal>.2d, v<tile1_shift2>.4s, v<tile1_right1>.s[1]
    smlal2 v<diagonal>.2d, v<tile1_left2>.4s, v<tile1_right1>.s[2]
    smlal v<diagonal>.2d, v<tile1_shift2>.2s, v<tile1_right1>.s[3]
    smlal v<diagonal>.2d, v<tile1_left2>.2s, v<tile1_right2>.s[0]
    smlal2 v<diagonal>.2d, v<tile1_shift1>.4s, v<tile1_right2>.s[1]
    smlal2 v<diagonal>.2d, v<tile1_left1>.4s, v<tile1_right2>.s[2]
    smlal v<diagonal>.2d, v<tile1_shift1>.2s, v<tile1_right2>.s[3]
    smlal v<diagonal>.2d, v<tile1_left1>.2s, v<tile1_right3>.s[0]
    str q<diagonal>, [sp, #1568] // @slothy:writes=[scratch_word196,scratch_word197]
    smull v<diagonal>.2d, v<tile1_left3>.2s, v<tile1_right1>.s[2]
    smlal2 v<diagonal>.2d, v<tile1_shift2>.4s, v<tile1_right1>.s[3]
    smlal2 v<diagonal>.2d, v<tile1_left2>.4s, v<tile1_right2>.s[0]
    smlal v<diagonal>.2d, v<tile1_shift2>.2s, v<tile1_right2>.s[1]
    smlal v<diagonal>.2d, v<tile1_left2>.2s, v<tile1_right2>.s[2]
    smlal2 v<diagonal>.2d, v<tile1_shift1>.4s, v<tile1_right2>.s[3]
    smlal2 v<diagonal>.2d, v<tile1_left1>.4s, v<tile1_right3>.s[0]
    str q<diagonal>, [sp, #1584] // @slothy:writes=[scratch_word198,scratch_word199]
    smull v<diagonal>.2d, v<tile1_left3>.2s, v<tile1_right2>.s[0]
    smlal2 v<diagonal>.2d, v<tile1_shift2>.4s, v<tile1_right2>.s[1]
    smlal2 v<diagonal>.2d, v<tile1_left2>.4s, v<tile1_right2>.s[2]
    smlal v<diagonal>.2d, v<tile1_shift2>.2s, v<tile1_right2>.s[3]
    smlal v<diagonal>.2d, v<tile1_left2>.2s, v<tile1_right3>.s[0]
    str q<diagonal>, [sp, #1600] // @slothy:writes=[scratch_word200,scratch_word201]
    smull v<diagonal>.2d, v<tile1_left3>.2s, v<tile1_right2>.s[2]
    smlal2 v<diagonal>.2d, v<tile1_shift2>.4s, v<tile1_right2>.s[3]
    smlal2 v<diagonal>.2d, v<tile1_left2>.4s, v<tile1_right3>.s[0]
    str q<diagonal>, [sp, #1616] // @slothy:writes=[scratch_word202,scratch_word203]
    smull v<diagonal>.2d, v<tile1_left3>.2s, v<tile1_right3>.s[0]
    str q<diagonal>, [sp, #1632] // @slothy:writes=[scratch_word204,scratch_word205]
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
    ldr q<combined>, [sp, #1216] // @slothy:reads=[scratch_word152,scratch_word153]
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    str q<gauss>, [sp, #112] // @slothy:writes=[scratch_word14,scratch_word15]
    ldr q<combined>, [sp, #1232] // @slothy:reads=[scratch_word154,scratch_word155]
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    str q<gauss>, [sp, #128] // @slothy:writes=[scratch_word16,scratch_word17]
    ldr q<combined>, [sp, #1248] // @slothy:reads=[scratch_word156,scratch_word157]
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    str q<gauss>, [sp, #144] // @slothy:writes=[scratch_word18,scratch_word19]
    ldr q<combined>, [sp, #1264] // @slothy:reads=[scratch_word158,scratch_word159]
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    str q<gauss>, [sp, #160] // @slothy:writes=[scratch_word20,scratch_word21]
    ldr q<combined>, [sp, #1280] // @slothy:reads=[scratch_word160,scratch_word161]
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    str q<gauss>, [sp, #176] // @slothy:writes=[scratch_word22,scratch_word23]
    ldr q<combined>, [sp, #1296] // @slothy:reads=[scratch_word162,scratch_word163]
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    str q<gauss>, [sp, #192] // @slothy:writes=[scratch_word24,scratch_word25]
    ldr q<combined>, [sp, #1312] // @slothy:reads=[scratch_word164,scratch_word165]
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    str q<gauss>, [sp, #208] // @slothy:writes=[scratch_word26,scratch_word27]
    ldr q<combined>, [sp, #1328] // @slothy:reads=[scratch_word166,scratch_word167]
    smull v<difference>.2d, v<delta_left0>.2s, v<delta_right0>.s[0]
    smlal v<difference>.2d, v<cross_first>.2s, v<delta_right0>.s[1]
    ldr q<lo>, [sp, #1216] // @slothy:reads=[scratch_word152,scratch_word153]
    ldr q<hi>, [sp, #1440] // @slothy:reads=[scratch_word180,scratch_word181]
    sub v<combined>.2d, v<combined>.2d, v<difference>.2d
    add v<combined>.2d, v<combined>.2d, v<lo>.2d
    add v<combined>.2d, v<combined>.2d, v<hi>.2d
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    str q<gauss>, [sp, #224] // @slothy:writes=[scratch_word28,scratch_word29]
    ldr q<combined>, [sp, #1344] // @slothy:reads=[scratch_word168,scratch_word169]
    smull2 v<difference>.2d, v<delta_left0>.4s, v<delta_right0>.s[0]
    smlal v<difference>.2d, v<cross_shift0>.2s, v<delta_right0>.s[1]
    smlal v<difference>.2d, v<delta_left0>.2s, v<delta_right0>.s[2]
    smlal v<difference>.2d, v<cross_first>.2s, v<delta_right0>.s[3]
    ldr q<lo>, [sp, #1232] // @slothy:reads=[scratch_word154,scratch_word155]
    ldr q<hi>, [sp, #1456] // @slothy:reads=[scratch_word182,scratch_word183]
    sub v<combined>.2d, v<combined>.2d, v<difference>.2d
    add v<combined>.2d, v<combined>.2d, v<lo>.2d
    add v<combined>.2d, v<combined>.2d, v<hi>.2d
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    str q<gauss>, [sp, #240] // @slothy:writes=[scratch_word30,scratch_word31]
    ldr q<combined>, [sp, #1360] // @slothy:reads=[scratch_word170,scratch_word171]
    smull v<difference>.2d, v<delta_left1>.2s, v<delta_right0>.s[0]
    smlal2 v<difference>.2d, v<cross_shift0>.4s, v<delta_right0>.s[1]
    smlal2 v<difference>.2d, v<delta_left0>.4s, v<delta_right0>.s[2]
    smlal v<difference>.2d, v<cross_shift0>.2s, v<delta_right0>.s[3]
    smlal v<difference>.2d, v<delta_left0>.2s, v<delta_right1>.s[0]
    smlal v<difference>.2d, v<cross_first>.2s, v<delta_right1>.s[1]
    ldr q<lo>, [sp, #1248] // @slothy:reads=[scratch_word156,scratch_word157]
    ldr q<hi>, [sp, #1472] // @slothy:reads=[scratch_word184,scratch_word185]
    sub v<combined>.2d, v<combined>.2d, v<difference>.2d
    add v<combined>.2d, v<combined>.2d, v<lo>.2d
    add v<combined>.2d, v<combined>.2d, v<hi>.2d
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    str q<gauss>, [sp, #256] // @slothy:writes=[scratch_word32,scratch_word33]
    ldr q<combined>, [sp, #1376] // @slothy:reads=[scratch_word172,scratch_word173]
    smull2 v<difference>.2d, v<delta_left1>.4s, v<delta_right0>.s[0]
    smlal v<difference>.2d, v<cross_shift1>.2s, v<delta_right0>.s[1]
    smlal v<difference>.2d, v<delta_left1>.2s, v<delta_right0>.s[2]
    smlal2 v<difference>.2d, v<cross_shift0>.4s, v<delta_right0>.s[3]
    smlal2 v<difference>.2d, v<delta_left0>.4s, v<delta_right1>.s[0]
    smlal v<difference>.2d, v<cross_shift0>.2s, v<delta_right1>.s[1]
    smlal v<difference>.2d, v<delta_left0>.2s, v<delta_right1>.s[2]
    smlal v<difference>.2d, v<cross_first>.2s, v<delta_right1>.s[3]
    ldr q<lo>, [sp, #1264] // @slothy:reads=[scratch_word158,scratch_word159]
    ldr q<hi>, [sp, #1488] // @slothy:reads=[scratch_word186,scratch_word187]
    sub v<combined>.2d, v<combined>.2d, v<difference>.2d
    add v<combined>.2d, v<combined>.2d, v<lo>.2d
    add v<combined>.2d, v<combined>.2d, v<hi>.2d
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    str q<gauss>, [sp, #272] // @slothy:writes=[scratch_word34,scratch_word35]
    ldr q<combined>, [sp, #1392] // @slothy:reads=[scratch_word174,scratch_word175]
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
    ldr q<lo>, [sp, #1280] // @slothy:reads=[scratch_word160,scratch_word161]
    ldr q<hi>, [sp, #1504] // @slothy:reads=[scratch_word188,scratch_word189]
    sub v<combined>.2d, v<combined>.2d, v<difference>.2d
    add v<combined>.2d, v<combined>.2d, v<lo>.2d
    add v<combined>.2d, v<combined>.2d, v<hi>.2d
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    str q<gauss>, [sp, #288] // @slothy:writes=[scratch_word36,scratch_word37]
    ldr q<combined>, [sp, #1408] // @slothy:reads=[scratch_word176,scratch_word177]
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
    ldr q<lo>, [sp, #1296] // @slothy:reads=[scratch_word162,scratch_word163]
    ldr q<hi>, [sp, #1520] // @slothy:reads=[scratch_word190,scratch_word191]
    sub v<combined>.2d, v<combined>.2d, v<difference>.2d
    add v<combined>.2d, v<combined>.2d, v<lo>.2d
    add v<combined>.2d, v<combined>.2d, v<hi>.2d
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    str q<gauss>, [sp, #304] // @slothy:writes=[scratch_word38,scratch_word39]
    ldr q<combined>, [sp, #1424] // @slothy:reads=[scratch_word178,scratch_word179]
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
    ldr q<lo>, [sp, #1312] // @slothy:reads=[scratch_word164,scratch_word165]
    ldr q<hi>, [sp, #1536] // @slothy:reads=[scratch_word192,scratch_word193]
    sub v<combined>.2d, v<combined>.2d, v<difference>.2d
    add v<combined>.2d, v<combined>.2d, v<lo>.2d
    add v<combined>.2d, v<combined>.2d, v<hi>.2d
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    str q<gauss>, [sp, #320] // @slothy:writes=[scratch_word40,scratch_word41]
    ldr q<combined>, [sp, #1440] // @slothy:reads=[scratch_word180,scratch_word181]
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
    ldr q<lo>, [sp, #1328] // @slothy:reads=[scratch_word166,scratch_word167]
    ldr q<hi>, [sp, #1552] // @slothy:reads=[scratch_word194,scratch_word195]
    sub v<combined>.2d, v<combined>.2d, v<difference>.2d
    add v<combined>.2d, v<combined>.2d, v<lo>.2d
    add v<combined>.2d, v<combined>.2d, v<hi>.2d
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    str q<gauss>, [sp, #336] // @slothy:writes=[scratch_word42,scratch_word43]
    ldr q<combined>, [sp, #1456] // @slothy:reads=[scratch_word182,scratch_word183]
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
    ldr q<lo>, [sp, #1344] // @slothy:reads=[scratch_word168,scratch_word169]
    ldr q<hi>, [sp, #1568] // @slothy:reads=[scratch_word196,scratch_word197]
    sub v<combined>.2d, v<combined>.2d, v<difference>.2d
    add v<combined>.2d, v<combined>.2d, v<lo>.2d
    add v<combined>.2d, v<combined>.2d, v<hi>.2d
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    str q<gauss>, [sp, #352] // @slothy:writes=[scratch_word44,scratch_word45]
    ldr q<combined>, [sp, #1472] // @slothy:reads=[scratch_word184,scratch_word185]
    smull v<difference>.2d, v<cross_shift3>.2s, v<delta_right1>.s[1]
    smlal v<difference>.2d, v<delta_left3>.2s, v<delta_right1>.s[2]
    smlal2 v<difference>.2d, v<cross_shift2>.4s, v<delta_right1>.s[3]
    smlal2 v<difference>.2d, v<delta_left2>.4s, v<delta_right2>.s[0]
    smlal v<difference>.2d, v<cross_shift2>.2s, v<delta_right2>.s[1]
    smlal v<difference>.2d, v<delta_left2>.2s, v<delta_right2>.s[2]
    smlal2 v<difference>.2d, v<cross_shift1>.4s, v<delta_right2>.s[3]
    smlal2 v<difference>.2d, v<delta_left1>.4s, v<delta_right3>.s[0]
    smlal v<difference>.2d, v<cross_shift1>.2s, v<delta_right3>.s[1]
    ldr q<lo>, [sp, #1360] // @slothy:reads=[scratch_word170,scratch_word171]
    ldr q<hi>, [sp, #1584] // @slothy:reads=[scratch_word198,scratch_word199]
    sub v<combined>.2d, v<combined>.2d, v<difference>.2d
    add v<combined>.2d, v<combined>.2d, v<lo>.2d
    add v<combined>.2d, v<combined>.2d, v<hi>.2d
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    str q<gauss>, [sp, #368] // @slothy:writes=[scratch_word46,scratch_word47]
    ldr q<combined>, [sp, #1488] // @slothy:reads=[scratch_word186,scratch_word187]
    smull v<difference>.2d, v<cross_shift3>.2s, v<delta_right1>.s[3]
    smlal v<difference>.2d, v<delta_left3>.2s, v<delta_right2>.s[0]
    smlal2 v<difference>.2d, v<cross_shift2>.4s, v<delta_right2>.s[1]
    smlal2 v<difference>.2d, v<delta_left2>.4s, v<delta_right2>.s[2]
    smlal v<difference>.2d, v<cross_shift2>.2s, v<delta_right2>.s[3]
    smlal v<difference>.2d, v<delta_left2>.2s, v<delta_right3>.s[0]
    smlal2 v<difference>.2d, v<cross_shift1>.4s, v<delta_right3>.s[1]
    ldr q<lo>, [sp, #1376] // @slothy:reads=[scratch_word172,scratch_word173]
    ldr q<hi>, [sp, #1600] // @slothy:reads=[scratch_word200,scratch_word201]
    sub v<combined>.2d, v<combined>.2d, v<difference>.2d
    add v<combined>.2d, v<combined>.2d, v<lo>.2d
    add v<combined>.2d, v<combined>.2d, v<hi>.2d
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    str q<gauss>, [sp, #384] // @slothy:writes=[scratch_word48,scratch_word49]
    ldr q<combined>, [sp, #1504] // @slothy:reads=[scratch_word188,scratch_word189]
    smull v<difference>.2d, v<cross_shift3>.2s, v<delta_right2>.s[1]
    smlal v<difference>.2d, v<delta_left3>.2s, v<delta_right2>.s[2]
    smlal2 v<difference>.2d, v<cross_shift2>.4s, v<delta_right2>.s[3]
    smlal2 v<difference>.2d, v<delta_left2>.4s, v<delta_right3>.s[0]
    smlal v<difference>.2d, v<cross_shift2>.2s, v<delta_right3>.s[1]
    ldr q<lo>, [sp, #1392] // @slothy:reads=[scratch_word174,scratch_word175]
    ldr q<hi>, [sp, #1616] // @slothy:reads=[scratch_word202,scratch_word203]
    sub v<combined>.2d, v<combined>.2d, v<difference>.2d
    add v<combined>.2d, v<combined>.2d, v<lo>.2d
    add v<combined>.2d, v<combined>.2d, v<hi>.2d
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    str q<gauss>, [sp, #400] // @slothy:writes=[scratch_word50,scratch_word51]
    ldr q<combined>, [sp, #1520] // @slothy:reads=[scratch_word190,scratch_word191]
    smull v<difference>.2d, v<cross_shift3>.2s, v<delta_right2>.s[3]
    smlal v<difference>.2d, v<delta_left3>.2s, v<delta_right3>.s[0]
    smlal2 v<difference>.2d, v<cross_shift2>.4s, v<delta_right3>.s[1]
    ldr q<lo>, [sp, #1408] // @slothy:reads=[scratch_word176,scratch_word177]
    ldr q<hi>, [sp, #1632] // @slothy:reads=[scratch_word204,scratch_word205]
    sub v<combined>.2d, v<combined>.2d, v<difference>.2d
    add v<combined>.2d, v<combined>.2d, v<lo>.2d
    add v<combined>.2d, v<combined>.2d, v<hi>.2d
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    str q<gauss>, [sp, #416] // @slothy:writes=[scratch_word52,scratch_word53]
    ldr q<combined>, [sp, #1536] // @slothy:reads=[scratch_word192,scratch_word193]
    smull v<difference>.2d, v<cross_shift3>.2s, v<delta_right3>.s[1]
    ldr q<lo>, [sp, #1424] // @slothy:reads=[scratch_word178,scratch_word179]
    sub v<combined>.2d, v<combined>.2d, v<difference>.2d
    add v<combined>.2d, v<combined>.2d, v<lo>.2d
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    str q<gauss>, [sp, #432] // @slothy:writes=[scratch_word54,scratch_word55]
    ldr q<combined>, [sp, #1552] // @slothy:reads=[scratch_word194,scratch_word195]
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    str q<gauss>, [sp, #448] // @slothy:writes=[scratch_word56,scratch_word57]
    ldr q<combined>, [sp, #1568] // @slothy:reads=[scratch_word196,scratch_word197]
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    str q<gauss>, [sp, #464] // @slothy:writes=[scratch_word58,scratch_word59]
    ldr q<combined>, [sp, #1584] // @slothy:reads=[scratch_word198,scratch_word199]
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    str q<gauss>, [sp, #480] // @slothy:writes=[scratch_word60,scratch_word61]
    ldr q<combined>, [sp, #1600] // @slothy:reads=[scratch_word200,scratch_word201]
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    str q<gauss>, [sp, #496] // @slothy:writes=[scratch_word62,scratch_word63]
    ldr q<combined>, [sp, #1616] // @slothy:reads=[scratch_word202,scratch_word203]
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    str q<gauss>, [sp, #512] // @slothy:writes=[scratch_word64,scratch_word65]
    ldr q<combined>, [sp, #1632] // @slothy:reads=[scratch_word204,scratch_word205]
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    str q<gauss>, [sp, #528] // @slothy:writes=[scratch_word66,scratch_word67]
slothy_zone2_end:

// Carry and reduce the signed real product within one region.
slothy_zone3_begin:
    movi v<poly_zero>.16b, #0
    ldr q<tile0_left0>, [sp, #544] // @slothy:reads=[scratch_word68,scratch_word69]
    ldr q<tile0_left1>, [sp, #560] // @slothy:reads=[scratch_word70,scratch_word71]
    ldr q<tile0_left2>, [sp, #576] // @slothy:reads=[scratch_word72,scratch_word73]
    ldr q<tile0_left3>, [sp, #592] // @slothy:reads=[scratch_word74,scratch_word75]
    zip1 v<tile0_left3>.2d, v<tile0_left3>.2d, v<poly_zero>.2d
    ldr q<tile0_right0>, [sp, #880] // @slothy:reads=[scratch_word110,scratch_word111]
    ldr q<tile0_right1>, [sp, #896] // @slothy:reads=[scratch_word112,scratch_word113]
    ldr q<tile0_right2>, [sp, #912] // @slothy:reads=[scratch_word114,scratch_word115]
    ldr q<tile0_right3>, [sp, #928] // @slothy:reads=[scratch_word116,scratch_word117]
    zip1 v<tile0_right3>.2d, v<tile0_right3>.2d, v<poly_zero>.2d
    ext v<tile0_first>.16b, v<poly_zero>.16b, v<tile0_left0>.16b, #12
    ext v<tile0_shift0>.16b, v<tile0_left0>.16b, v<tile0_left1>.16b, #4
    ext v<tile0_shift1>.16b, v<tile0_left1>.16b, v<tile0_left2>.16b, #4
    ext v<tile0_shift2>.16b, v<tile0_left2>.16b, v<tile0_left3>.16b, #4
    ext v<tile0_shift3>.16b, v<tile0_left3>.16b, v<poly_zero>.16b, #4
    smull v<diagonal>.2d, v<tile0_left0>.2s, v<tile0_right0>.s[0]
    smlal v<diagonal>.2d, v<tile0_first>.2s, v<tile0_right0>.s[1]
    str q<diagonal>, [sp, #1216] // @slothy:writes=[scratch_word152,scratch_word153]
    smull2 v<diagonal>.2d, v<tile0_left0>.4s, v<tile0_right0>.s[0]
    smlal v<diagonal>.2d, v<tile0_shift0>.2s, v<tile0_right0>.s[1]
    smlal v<diagonal>.2d, v<tile0_left0>.2s, v<tile0_right0>.s[2]
    smlal v<diagonal>.2d, v<tile0_first>.2s, v<tile0_right0>.s[3]
    str q<diagonal>, [sp, #1232] // @slothy:writes=[scratch_word154,scratch_word155]
    smull v<diagonal>.2d, v<tile0_left1>.2s, v<tile0_right0>.s[0]
    smlal2 v<diagonal>.2d, v<tile0_shift0>.4s, v<tile0_right0>.s[1]
    smlal2 v<diagonal>.2d, v<tile0_left0>.4s, v<tile0_right0>.s[2]
    smlal v<diagonal>.2d, v<tile0_shift0>.2s, v<tile0_right0>.s[3]
    smlal v<diagonal>.2d, v<tile0_left0>.2s, v<tile0_right1>.s[0]
    smlal v<diagonal>.2d, v<tile0_first>.2s, v<tile0_right1>.s[1]
    str q<diagonal>, [sp, #1248] // @slothy:writes=[scratch_word156,scratch_word157]
    smull2 v<diagonal>.2d, v<tile0_left1>.4s, v<tile0_right0>.s[0]
    smlal v<diagonal>.2d, v<tile0_shift1>.2s, v<tile0_right0>.s[1]
    smlal v<diagonal>.2d, v<tile0_left1>.2s, v<tile0_right0>.s[2]
    smlal2 v<diagonal>.2d, v<tile0_shift0>.4s, v<tile0_right0>.s[3]
    smlal2 v<diagonal>.2d, v<tile0_left0>.4s, v<tile0_right1>.s[0]
    smlal v<diagonal>.2d, v<tile0_shift0>.2s, v<tile0_right1>.s[1]
    smlal v<diagonal>.2d, v<tile0_left0>.2s, v<tile0_right1>.s[2]
    smlal v<diagonal>.2d, v<tile0_first>.2s, v<tile0_right1>.s[3]
    str q<diagonal>, [sp, #1264] // @slothy:writes=[scratch_word158,scratch_word159]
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
    str q<diagonal>, [sp, #1280] // @slothy:writes=[scratch_word160,scratch_word161]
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
    str q<diagonal>, [sp, #1296] // @slothy:writes=[scratch_word162,scratch_word163]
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
    str q<diagonal>, [sp, #1312] // @slothy:writes=[scratch_word164,scratch_word165]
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
    str q<diagonal>, [sp, #1328] // @slothy:writes=[scratch_word166,scratch_word167]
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
    str q<diagonal>, [sp, #1344] // @slothy:writes=[scratch_word168,scratch_word169]
    smull v<diagonal>.2d, v<tile0_shift3>.2s, v<tile0_right1>.s[1]
    smlal v<diagonal>.2d, v<tile0_left3>.2s, v<tile0_right1>.s[2]
    smlal2 v<diagonal>.2d, v<tile0_shift2>.4s, v<tile0_right1>.s[3]
    smlal2 v<diagonal>.2d, v<tile0_left2>.4s, v<tile0_right2>.s[0]
    smlal v<diagonal>.2d, v<tile0_shift2>.2s, v<tile0_right2>.s[1]
    smlal v<diagonal>.2d, v<tile0_left2>.2s, v<tile0_right2>.s[2]
    smlal2 v<diagonal>.2d, v<tile0_shift1>.4s, v<tile0_right2>.s[3]
    smlal2 v<diagonal>.2d, v<tile0_left1>.4s, v<tile0_right3>.s[0]
    smlal v<diagonal>.2d, v<tile0_shift1>.2s, v<tile0_right3>.s[1]
    str q<diagonal>, [sp, #1360] // @slothy:writes=[scratch_word170,scratch_word171]
    smull v<diagonal>.2d, v<tile0_shift3>.2s, v<tile0_right1>.s[3]
    smlal v<diagonal>.2d, v<tile0_left3>.2s, v<tile0_right2>.s[0]
    smlal2 v<diagonal>.2d, v<tile0_shift2>.4s, v<tile0_right2>.s[1]
    smlal2 v<diagonal>.2d, v<tile0_left2>.4s, v<tile0_right2>.s[2]
    smlal v<diagonal>.2d, v<tile0_shift2>.2s, v<tile0_right2>.s[3]
    smlal v<diagonal>.2d, v<tile0_left2>.2s, v<tile0_right3>.s[0]
    smlal2 v<diagonal>.2d, v<tile0_shift1>.4s, v<tile0_right3>.s[1]
    str q<diagonal>, [sp, #1376] // @slothy:writes=[scratch_word172,scratch_word173]
    smull v<diagonal>.2d, v<tile0_shift3>.2s, v<tile0_right2>.s[1]
    smlal v<diagonal>.2d, v<tile0_left3>.2s, v<tile0_right2>.s[2]
    smlal2 v<diagonal>.2d, v<tile0_shift2>.4s, v<tile0_right2>.s[3]
    smlal2 v<diagonal>.2d, v<tile0_left2>.4s, v<tile0_right3>.s[0]
    smlal v<diagonal>.2d, v<tile0_shift2>.2s, v<tile0_right3>.s[1]
    str q<diagonal>, [sp, #1392] // @slothy:writes=[scratch_word174,scratch_word175]
    smull v<diagonal>.2d, v<tile0_shift3>.2s, v<tile0_right2>.s[3]
    smlal v<diagonal>.2d, v<tile0_left3>.2s, v<tile0_right3>.s[0]
    smlal2 v<diagonal>.2d, v<tile0_shift2>.4s, v<tile0_right3>.s[1]
    str q<diagonal>, [sp, #1408] // @slothy:writes=[scratch_word176,scratch_word177]
    smull v<diagonal>.2d, v<tile0_shift3>.2s, v<tile0_right3>.s[1]
    str q<diagonal>, [sp, #1424] // @slothy:writes=[scratch_word178,scratch_word179]
    ldr q<slice_low>, [sp, #592] // @slothy:reads=[scratch_word74,scratch_word75]
    ldr q<slice_high>, [sp, #608] // @slothy:reads=[scratch_word76,scratch_word77]
    ext v<tile1_left0>.16b, v<slice_low>.16b, v<slice_high>.16b, #8
    ldr q<slice_low>, [sp, #608] // @slothy:reads=[scratch_word76,scratch_word77]
    ldr q<slice_high>, [sp, #624] // @slothy:reads=[scratch_word78,scratch_word79]
    ext v<tile1_left1>.16b, v<slice_low>.16b, v<slice_high>.16b, #8
    ldr q<slice_low>, [sp, #624] // @slothy:reads=[scratch_word78,scratch_word79]
    ldr q<slice_high>, [sp, #640] // @slothy:reads=[scratch_word80,scratch_word81]
    ext v<tile1_left2>.16b, v<slice_low>.16b, v<slice_high>.16b, #8
    ldr q<slice_low>, [sp, #640] // @slothy:reads=[scratch_word80,scratch_word81]
    ext v<tile1_left3>.16b, v<slice_low>.16b, v<poly_zero>.16b, #8
    ldr q<slice_low>, [sp, #928] // @slothy:reads=[scratch_word116,scratch_word117]
    ldr q<slice_high>, [sp, #944] // @slothy:reads=[scratch_word118,scratch_word119]
    ext v<tile1_right0>.16b, v<slice_low>.16b, v<slice_high>.16b, #8
    ldr q<slice_low>, [sp, #944] // @slothy:reads=[scratch_word118,scratch_word119]
    ldr q<slice_high>, [sp, #960] // @slothy:reads=[scratch_word120,scratch_word121]
    ext v<tile1_right1>.16b, v<slice_low>.16b, v<slice_high>.16b, #8
    ldr q<slice_low>, [sp, #960] // @slothy:reads=[scratch_word120,scratch_word121]
    ldr q<slice_high>, [sp, #976] // @slothy:reads=[scratch_word122,scratch_word123]
    ext v<tile1_right2>.16b, v<slice_low>.16b, v<slice_high>.16b, #8
    ldr q<slice_low>, [sp, #976] // @slothy:reads=[scratch_word122,scratch_word123]
    ext v<tile1_right3>.16b, v<slice_low>.16b, v<poly_zero>.16b, #8
    ext v<tile1_first>.16b, v<poly_zero>.16b, v<tile1_left0>.16b, #12
    ext v<tile1_shift0>.16b, v<tile1_left0>.16b, v<tile1_left1>.16b, #4
    ext v<tile1_shift1>.16b, v<tile1_left1>.16b, v<tile1_left2>.16b, #4
    ext v<tile1_shift2>.16b, v<tile1_left2>.16b, v<tile1_left3>.16b, #4
    smull v<diagonal>.2d, v<tile1_left0>.2s, v<tile1_right0>.s[0]
    smlal v<diagonal>.2d, v<tile1_first>.2s, v<tile1_right0>.s[1]
    str q<diagonal>, [sp, #1440] // @slothy:writes=[scratch_word180,scratch_word181]
    smull2 v<diagonal>.2d, v<tile1_left0>.4s, v<tile1_right0>.s[0]
    smlal v<diagonal>.2d, v<tile1_shift0>.2s, v<tile1_right0>.s[1]
    smlal v<diagonal>.2d, v<tile1_left0>.2s, v<tile1_right0>.s[2]
    smlal v<diagonal>.2d, v<tile1_first>.2s, v<tile1_right0>.s[3]
    str q<diagonal>, [sp, #1456] // @slothy:writes=[scratch_word182,scratch_word183]
    smull v<diagonal>.2d, v<tile1_left1>.2s, v<tile1_right0>.s[0]
    smlal2 v<diagonal>.2d, v<tile1_shift0>.4s, v<tile1_right0>.s[1]
    smlal2 v<diagonal>.2d, v<tile1_left0>.4s, v<tile1_right0>.s[2]
    smlal v<diagonal>.2d, v<tile1_shift0>.2s, v<tile1_right0>.s[3]
    smlal v<diagonal>.2d, v<tile1_left0>.2s, v<tile1_right1>.s[0]
    smlal v<diagonal>.2d, v<tile1_first>.2s, v<tile1_right1>.s[1]
    str q<diagonal>, [sp, #1472] // @slothy:writes=[scratch_word184,scratch_word185]
    smull2 v<diagonal>.2d, v<tile1_left1>.4s, v<tile1_right0>.s[0]
    smlal v<diagonal>.2d, v<tile1_shift1>.2s, v<tile1_right0>.s[1]
    smlal v<diagonal>.2d, v<tile1_left1>.2s, v<tile1_right0>.s[2]
    smlal2 v<diagonal>.2d, v<tile1_shift0>.4s, v<tile1_right0>.s[3]
    smlal2 v<diagonal>.2d, v<tile1_left0>.4s, v<tile1_right1>.s[0]
    smlal v<diagonal>.2d, v<tile1_shift0>.2s, v<tile1_right1>.s[1]
    smlal v<diagonal>.2d, v<tile1_left0>.2s, v<tile1_right1>.s[2]
    smlal v<diagonal>.2d, v<tile1_first>.2s, v<tile1_right1>.s[3]
    str q<diagonal>, [sp, #1488] // @slothy:writes=[scratch_word186,scratch_word187]
    smull v<diagonal>.2d, v<tile1_left2>.2s, v<tile1_right0>.s[0]
    smlal2 v<diagonal>.2d, v<tile1_shift1>.4s, v<tile1_right0>.s[1]
    smlal2 v<diagonal>.2d, v<tile1_left1>.4s, v<tile1_right0>.s[2]
    smlal v<diagonal>.2d, v<tile1_shift1>.2s, v<tile1_right0>.s[3]
    smlal v<diagonal>.2d, v<tile1_left1>.2s, v<tile1_right1>.s[0]
    smlal2 v<diagonal>.2d, v<tile1_shift0>.4s, v<tile1_right1>.s[1]
    smlal2 v<diagonal>.2d, v<tile1_left0>.4s, v<tile1_right1>.s[2]
    smlal v<diagonal>.2d, v<tile1_shift0>.2s, v<tile1_right1>.s[3]
    smlal v<diagonal>.2d, v<tile1_left0>.2s, v<tile1_right2>.s[0]
    smlal v<diagonal>.2d, v<tile1_first>.2s, v<tile1_right2>.s[1]
    str q<diagonal>, [sp, #1504] // @slothy:writes=[scratch_word188,scratch_word189]
    smull2 v<diagonal>.2d, v<tile1_left2>.4s, v<tile1_right0>.s[0]
    smlal v<diagonal>.2d, v<tile1_shift2>.2s, v<tile1_right0>.s[1]
    smlal v<diagonal>.2d, v<tile1_left2>.2s, v<tile1_right0>.s[2]
    smlal2 v<diagonal>.2d, v<tile1_shift1>.4s, v<tile1_right0>.s[3]
    smlal2 v<diagonal>.2d, v<tile1_left1>.4s, v<tile1_right1>.s[0]
    smlal v<diagonal>.2d, v<tile1_shift1>.2s, v<tile1_right1>.s[1]
    smlal v<diagonal>.2d, v<tile1_left1>.2s, v<tile1_right1>.s[2]
    smlal2 v<diagonal>.2d, v<tile1_shift0>.4s, v<tile1_right1>.s[3]
    smlal2 v<diagonal>.2d, v<tile1_left0>.4s, v<tile1_right2>.s[0]
    smlal v<diagonal>.2d, v<tile1_shift0>.2s, v<tile1_right2>.s[1]
    smlal v<diagonal>.2d, v<tile1_left0>.2s, v<tile1_right2>.s[2]
    smlal v<diagonal>.2d, v<tile1_first>.2s, v<tile1_right2>.s[3]
    str q<diagonal>, [sp, #1520] // @slothy:writes=[scratch_word190,scratch_word191]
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
    str q<diagonal>, [sp, #1536] // @slothy:writes=[scratch_word192,scratch_word193]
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
    str q<diagonal>, [sp, #1552] // @slothy:writes=[scratch_word194,scratch_word195]
    smull v<diagonal>.2d, v<tile1_left3>.2s, v<tile1_right1>.s[0]
    smlal2 v<diagonal>.2d, v<tile1_shift2>.4s, v<tile1_right1>.s[1]
    smlal2 v<diagonal>.2d, v<tile1_left2>.4s, v<tile1_right1>.s[2]
    smlal v<diagonal>.2d, v<tile1_shift2>.2s, v<tile1_right1>.s[3]
    smlal v<diagonal>.2d, v<tile1_left2>.2s, v<tile1_right2>.s[0]
    smlal2 v<diagonal>.2d, v<tile1_shift1>.4s, v<tile1_right2>.s[1]
    smlal2 v<diagonal>.2d, v<tile1_left1>.4s, v<tile1_right2>.s[2]
    smlal v<diagonal>.2d, v<tile1_shift1>.2s, v<tile1_right2>.s[3]
    smlal v<diagonal>.2d, v<tile1_left1>.2s, v<tile1_right3>.s[0]
    str q<diagonal>, [sp, #1568] // @slothy:writes=[scratch_word196,scratch_word197]
    smull v<diagonal>.2d, v<tile1_left3>.2s, v<tile1_right1>.s[2]
    smlal2 v<diagonal>.2d, v<tile1_shift2>.4s, v<tile1_right1>.s[3]
    smlal2 v<diagonal>.2d, v<tile1_left2>.4s, v<tile1_right2>.s[0]
    smlal v<diagonal>.2d, v<tile1_shift2>.2s, v<tile1_right2>.s[1]
    smlal v<diagonal>.2d, v<tile1_left2>.2s, v<tile1_right2>.s[2]
    smlal2 v<diagonal>.2d, v<tile1_shift1>.4s, v<tile1_right2>.s[3]
    smlal2 v<diagonal>.2d, v<tile1_left1>.4s, v<tile1_right3>.s[0]
    str q<diagonal>, [sp, #1584] // @slothy:writes=[scratch_word198,scratch_word199]
    smull v<diagonal>.2d, v<tile1_left3>.2s, v<tile1_right2>.s[0]
    smlal2 v<diagonal>.2d, v<tile1_shift2>.4s, v<tile1_right2>.s[1]
    smlal2 v<diagonal>.2d, v<tile1_left2>.4s, v<tile1_right2>.s[2]
    smlal v<diagonal>.2d, v<tile1_shift2>.2s, v<tile1_right2>.s[3]
    smlal v<diagonal>.2d, v<tile1_left2>.2s, v<tile1_right3>.s[0]
    str q<diagonal>, [sp, #1600] // @slothy:writes=[scratch_word200,scratch_word201]
    smull v<diagonal>.2d, v<tile1_left3>.2s, v<tile1_right2>.s[2]
    smlal2 v<diagonal>.2d, v<tile1_shift2>.4s, v<tile1_right2>.s[3]
    smlal2 v<diagonal>.2d, v<tile1_left2>.4s, v<tile1_right3>.s[0]
    str q<diagonal>, [sp, #1616] // @slothy:writes=[scratch_word202,scratch_word203]
    smull v<diagonal>.2d, v<tile1_left3>.2s, v<tile1_right3>.s[0]
    str q<diagonal>, [sp, #1632] // @slothy:writes=[scratch_word204,scratch_word205]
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
    ldr q<combined>, [sp, #1216] // @slothy:reads=[scratch_word152,scratch_word153]
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #112] // @slothy:reads=[scratch_word14,scratch_word15]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    asr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #1648] // @slothy:writes=[scratch_word206]
    ldr q<combined>, [sp, #1232] // @slothy:reads=[scratch_word154,scratch_word155]
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #128] // @slothy:reads=[scratch_word16,scratch_word17]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    asr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #1656] // @slothy:writes=[scratch_word207]
    ldr q<combined>, [sp, #1248] // @slothy:reads=[scratch_word156,scratch_word157]
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #144] // @slothy:reads=[scratch_word18,scratch_word19]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    asr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #1664] // @slothy:writes=[scratch_word208]
    ldr q<combined>, [sp, #1264] // @slothy:reads=[scratch_word158,scratch_word159]
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #160] // @slothy:reads=[scratch_word20,scratch_word21]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    asr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #1672] // @slothy:writes=[scratch_word209]
    ldr q<combined>, [sp, #1280] // @slothy:reads=[scratch_word160,scratch_word161]
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #176] // @slothy:reads=[scratch_word22,scratch_word23]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    asr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #1680] // @slothy:writes=[scratch_word210]
    ldr q<combined>, [sp, #1296] // @slothy:reads=[scratch_word162,scratch_word163]
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #192] // @slothy:reads=[scratch_word24,scratch_word25]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    asr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #1688] // @slothy:writes=[scratch_word211]
    ldr q<combined>, [sp, #1312] // @slothy:reads=[scratch_word164,scratch_word165]
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #208] // @slothy:reads=[scratch_word26,scratch_word27]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    asr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #1696] // @slothy:writes=[scratch_word212]
    ldr q<combined>, [sp, #1328] // @slothy:reads=[scratch_word166,scratch_word167]
    smull v<difference>.2d, v<delta_left0>.2s, v<delta_right0>.s[0]
    smlal v<difference>.2d, v<cross_first>.2s, v<delta_right0>.s[1]
    ldr q<lo>, [sp, #1216] // @slothy:reads=[scratch_word152,scratch_word153]
    ldr q<hi>, [sp, #1440] // @slothy:reads=[scratch_word180,scratch_word181]
    sub v<combined>.2d, v<combined>.2d, v<difference>.2d
    add v<combined>.2d, v<combined>.2d, v<lo>.2d
    add v<combined>.2d, v<combined>.2d, v<hi>.2d
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #224] // @slothy:reads=[scratch_word28,scratch_word29]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    asr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #1704] // @slothy:writes=[scratch_word213]
    ldr q<combined>, [sp, #1344] // @slothy:reads=[scratch_word168,scratch_word169]
    smull2 v<difference>.2d, v<delta_left0>.4s, v<delta_right0>.s[0]
    smlal v<difference>.2d, v<cross_shift0>.2s, v<delta_right0>.s[1]
    smlal v<difference>.2d, v<delta_left0>.2s, v<delta_right0>.s[2]
    smlal v<difference>.2d, v<cross_first>.2s, v<delta_right0>.s[3]
    ldr q<lo>, [sp, #1232] // @slothy:reads=[scratch_word154,scratch_word155]
    ldr q<hi>, [sp, #1456] // @slothy:reads=[scratch_word182,scratch_word183]
    sub v<combined>.2d, v<combined>.2d, v<difference>.2d
    add v<combined>.2d, v<combined>.2d, v<lo>.2d
    add v<combined>.2d, v<combined>.2d, v<hi>.2d
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #240] // @slothy:reads=[scratch_word30,scratch_word31]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    asr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #1712] // @slothy:writes=[scratch_word214]
    ldr q<combined>, [sp, #1360] // @slothy:reads=[scratch_word170,scratch_word171]
    smull v<difference>.2d, v<delta_left1>.2s, v<delta_right0>.s[0]
    smlal2 v<difference>.2d, v<cross_shift0>.4s, v<delta_right0>.s[1]
    smlal2 v<difference>.2d, v<delta_left0>.4s, v<delta_right0>.s[2]
    smlal v<difference>.2d, v<cross_shift0>.2s, v<delta_right0>.s[3]
    smlal v<difference>.2d, v<delta_left0>.2s, v<delta_right1>.s[0]
    smlal v<difference>.2d, v<cross_first>.2s, v<delta_right1>.s[1]
    ldr q<lo>, [sp, #1248] // @slothy:reads=[scratch_word156,scratch_word157]
    ldr q<hi>, [sp, #1472] // @slothy:reads=[scratch_word184,scratch_word185]
    sub v<combined>.2d, v<combined>.2d, v<difference>.2d
    add v<combined>.2d, v<combined>.2d, v<lo>.2d
    add v<combined>.2d, v<combined>.2d, v<hi>.2d
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #256] // @slothy:reads=[scratch_word32,scratch_word33]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    asr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #1720] // @slothy:writes=[scratch_word215]
    ldr q<combined>, [sp, #1376] // @slothy:reads=[scratch_word172,scratch_word173]
    smull2 v<difference>.2d, v<delta_left1>.4s, v<delta_right0>.s[0]
    smlal v<difference>.2d, v<cross_shift1>.2s, v<delta_right0>.s[1]
    smlal v<difference>.2d, v<delta_left1>.2s, v<delta_right0>.s[2]
    smlal2 v<difference>.2d, v<cross_shift0>.4s, v<delta_right0>.s[3]
    smlal2 v<difference>.2d, v<delta_left0>.4s, v<delta_right1>.s[0]
    smlal v<difference>.2d, v<cross_shift0>.2s, v<delta_right1>.s[1]
    smlal v<difference>.2d, v<delta_left0>.2s, v<delta_right1>.s[2]
    smlal v<difference>.2d, v<cross_first>.2s, v<delta_right1>.s[3]
    ldr q<lo>, [sp, #1264] // @slothy:reads=[scratch_word158,scratch_word159]
    ldr q<hi>, [sp, #1488] // @slothy:reads=[scratch_word186,scratch_word187]
    sub v<combined>.2d, v<combined>.2d, v<difference>.2d
    add v<combined>.2d, v<combined>.2d, v<lo>.2d
    add v<combined>.2d, v<combined>.2d, v<hi>.2d
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #272] // @slothy:reads=[scratch_word34,scratch_word35]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    asr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #1728] // @slothy:writes=[scratch_word216]
    ldr q<combined>, [sp, #1392] // @slothy:reads=[scratch_word174,scratch_word175]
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
    ldr q<lo>, [sp, #1280] // @slothy:reads=[scratch_word160,scratch_word161]
    ldr q<hi>, [sp, #1504] // @slothy:reads=[scratch_word188,scratch_word189]
    sub v<combined>.2d, v<combined>.2d, v<difference>.2d
    add v<combined>.2d, v<combined>.2d, v<lo>.2d
    add v<combined>.2d, v<combined>.2d, v<hi>.2d
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #288] // @slothy:reads=[scratch_word36,scratch_word37]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    asr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #1736] // @slothy:writes=[scratch_word217]
    ldr q<combined>, [sp, #1408] // @slothy:reads=[scratch_word176,scratch_word177]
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
    ldr q<lo>, [sp, #1296] // @slothy:reads=[scratch_word162,scratch_word163]
    ldr q<hi>, [sp, #1520] // @slothy:reads=[scratch_word190,scratch_word191]
    sub v<combined>.2d, v<combined>.2d, v<difference>.2d
    add v<combined>.2d, v<combined>.2d, v<lo>.2d
    add v<combined>.2d, v<combined>.2d, v<hi>.2d
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #304] // @slothy:reads=[scratch_word38,scratch_word39]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    asr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #1744] // @slothy:writes=[scratch_word218]
    ldr q<combined>, [sp, #1424] // @slothy:reads=[scratch_word178,scratch_word179]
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
    ldr q<lo>, [sp, #1312] // @slothy:reads=[scratch_word164,scratch_word165]
    ldr q<hi>, [sp, #1536] // @slothy:reads=[scratch_word192,scratch_word193]
    sub v<combined>.2d, v<combined>.2d, v<difference>.2d
    add v<combined>.2d, v<combined>.2d, v<lo>.2d
    add v<combined>.2d, v<combined>.2d, v<hi>.2d
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #320] // @slothy:reads=[scratch_word40,scratch_word41]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    ldr d<fold_lower_digits>, [sp, #1648] // @slothy:reads=[scratch_word206]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, #0x2000
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    mov x<fold_word0>, x<fold_chunk>
    ldr q<combined>, [sp, #1440] // @slothy:reads=[scratch_word180,scratch_word181]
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
    ldr q<lo>, [sp, #1328] // @slothy:reads=[scratch_word166,scratch_word167]
    ldr q<hi>, [sp, #1552] // @slothy:reads=[scratch_word194,scratch_word195]
    sub v<combined>.2d, v<combined>.2d, v<difference>.2d
    add v<combined>.2d, v<combined>.2d, v<lo>.2d
    add v<combined>.2d, v<combined>.2d, v<hi>.2d
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #336] // @slothy:reads=[scratch_word42,scratch_word43]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    ldr d<fold_lower_digits>, [sp, #1656] // @slothy:reads=[scratch_word207]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word0>, x<fold_word0>, x<fold_chunk>, lsl #58
    lsr x<fold_word1>, x<fold_chunk>, #6
    ldr q<combined>, [sp, #1456] // @slothy:reads=[scratch_word182,scratch_word183]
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
    ldr q<lo>, [sp, #1344] // @slothy:reads=[scratch_word168,scratch_word169]
    ldr q<hi>, [sp, #1568] // @slothy:reads=[scratch_word196,scratch_word197]
    sub v<combined>.2d, v<combined>.2d, v<difference>.2d
    add v<combined>.2d, v<combined>.2d, v<lo>.2d
    add v<combined>.2d, v<combined>.2d, v<hi>.2d
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #352] // @slothy:reads=[scratch_word44,scratch_word45]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    ldr d<fold_lower_digits>, [sp, #1664] // @slothy:reads=[scratch_word208]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word1>, x<fold_word1>, x<fold_chunk>, lsl #52
    lsr x<fold_word2>, x<fold_chunk>, #12
    ldr q<combined>, [sp, #1472] // @slothy:reads=[scratch_word184,scratch_word185]
    smull v<difference>.2d, v<cross_shift3>.2s, v<delta_right1>.s[1]
    smlal v<difference>.2d, v<delta_left3>.2s, v<delta_right1>.s[2]
    smlal2 v<difference>.2d, v<cross_shift2>.4s, v<delta_right1>.s[3]
    smlal2 v<difference>.2d, v<delta_left2>.4s, v<delta_right2>.s[0]
    smlal v<difference>.2d, v<cross_shift2>.2s, v<delta_right2>.s[1]
    smlal v<difference>.2d, v<delta_left2>.2s, v<delta_right2>.s[2]
    smlal2 v<difference>.2d, v<cross_shift1>.4s, v<delta_right2>.s[3]
    smlal2 v<difference>.2d, v<delta_left1>.4s, v<delta_right3>.s[0]
    smlal v<difference>.2d, v<cross_shift1>.2s, v<delta_right3>.s[1]
    ldr q<lo>, [sp, #1360] // @slothy:reads=[scratch_word170,scratch_word171]
    ldr q<hi>, [sp, #1584] // @slothy:reads=[scratch_word198,scratch_word199]
    sub v<combined>.2d, v<combined>.2d, v<difference>.2d
    add v<combined>.2d, v<combined>.2d, v<lo>.2d
    add v<combined>.2d, v<combined>.2d, v<hi>.2d
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #368] // @slothy:reads=[scratch_word46,scratch_word47]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    ldr d<fold_lower_digits>, [sp, #1672] // @slothy:reads=[scratch_word209]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word2>, x<fold_word2>, x<fold_chunk>, lsl #46
    lsr x<fold_word3>, x<fold_chunk>, #18
    ldr q<combined>, [sp, #1488] // @slothy:reads=[scratch_word186,scratch_word187]
    smull v<difference>.2d, v<cross_shift3>.2s, v<delta_right1>.s[3]
    smlal v<difference>.2d, v<delta_left3>.2s, v<delta_right2>.s[0]
    smlal2 v<difference>.2d, v<cross_shift2>.4s, v<delta_right2>.s[1]
    smlal2 v<difference>.2d, v<delta_left2>.4s, v<delta_right2>.s[2]
    smlal v<difference>.2d, v<cross_shift2>.2s, v<delta_right2>.s[3]
    smlal v<difference>.2d, v<delta_left2>.2s, v<delta_right3>.s[0]
    smlal2 v<difference>.2d, v<cross_shift1>.4s, v<delta_right3>.s[1]
    ldr q<lo>, [sp, #1376] // @slothy:reads=[scratch_word172,scratch_word173]
    ldr q<hi>, [sp, #1600] // @slothy:reads=[scratch_word200,scratch_word201]
    sub v<combined>.2d, v<combined>.2d, v<difference>.2d
    add v<combined>.2d, v<combined>.2d, v<lo>.2d
    add v<combined>.2d, v<combined>.2d, v<hi>.2d
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #384] // @slothy:reads=[scratch_word48,scratch_word49]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    ldr d<fold_lower_digits>, [sp, #1680] // @slothy:reads=[scratch_word210]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word3>, x<fold_word3>, x<fold_chunk>, lsl #40
    lsr x<fold_word4>, x<fold_chunk>, #24
    ldr q<combined>, [sp, #1504] // @slothy:reads=[scratch_word188,scratch_word189]
    smull v<difference>.2d, v<cross_shift3>.2s, v<delta_right2>.s[1]
    smlal v<difference>.2d, v<delta_left3>.2s, v<delta_right2>.s[2]
    smlal2 v<difference>.2d, v<cross_shift2>.4s, v<delta_right2>.s[3]
    smlal2 v<difference>.2d, v<delta_left2>.4s, v<delta_right3>.s[0]
    smlal v<difference>.2d, v<cross_shift2>.2s, v<delta_right3>.s[1]
    ldr q<lo>, [sp, #1392] // @slothy:reads=[scratch_word174,scratch_word175]
    ldr q<hi>, [sp, #1616] // @slothy:reads=[scratch_word202,scratch_word203]
    sub v<combined>.2d, v<combined>.2d, v<difference>.2d
    add v<combined>.2d, v<combined>.2d, v<lo>.2d
    add v<combined>.2d, v<combined>.2d, v<hi>.2d
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #400] // @slothy:reads=[scratch_word50,scratch_word51]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    ldr d<fold_lower_digits>, [sp, #1688] // @slothy:reads=[scratch_word211]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word4>, x<fold_word4>, x<fold_chunk>, lsl #34
    lsr x<fold_word5>, x<fold_chunk>, #30
    ldr q<combined>, [sp, #1520] // @slothy:reads=[scratch_word190,scratch_word191]
    smull v<difference>.2d, v<cross_shift3>.2s, v<delta_right2>.s[3]
    smlal v<difference>.2d, v<delta_left3>.2s, v<delta_right3>.s[0]
    smlal2 v<difference>.2d, v<cross_shift2>.4s, v<delta_right3>.s[1]
    ldr q<lo>, [sp, #1408] // @slothy:reads=[scratch_word176,scratch_word177]
    ldr q<hi>, [sp, #1632] // @slothy:reads=[scratch_word204,scratch_word205]
    sub v<combined>.2d, v<combined>.2d, v<difference>.2d
    add v<combined>.2d, v<combined>.2d, v<lo>.2d
    add v<combined>.2d, v<combined>.2d, v<hi>.2d
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #416] // @slothy:reads=[scratch_word52,scratch_word53]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    ldr d<fold_lower_digits>, [sp, #1696] // @slothy:reads=[scratch_word212]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word5>, x<fold_word5>, x<fold_chunk>, lsl #28
    lsr x<fold_word6>, x<fold_chunk>, #36
    ldr q<combined>, [sp, #1536] // @slothy:reads=[scratch_word192,scratch_word193]
    smull v<difference>.2d, v<cross_shift3>.2s, v<delta_right3>.s[1]
    ldr q<lo>, [sp, #1424] // @slothy:reads=[scratch_word178,scratch_word179]
    sub v<combined>.2d, v<combined>.2d, v<difference>.2d
    add v<combined>.2d, v<combined>.2d, v<lo>.2d
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #432] // @slothy:reads=[scratch_word54,scratch_word55]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    ldr d<fold_lower_digits>, [sp, #1704] // @slothy:reads=[scratch_word213]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word6>, x<fold_word6>, x<fold_chunk>, lsl #22
    lsr x<fold_word7>, x<fold_chunk>, #42
    ldr q<combined>, [sp, #1552] // @slothy:reads=[scratch_word194,scratch_word195]
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #448] // @slothy:reads=[scratch_word56,scratch_word57]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    ldr d<fold_lower_digits>, [sp, #1712] // @slothy:reads=[scratch_word214]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word7>, x<fold_word7>, x<fold_chunk>, lsl #16
    lsr x<fold_word8>, x<fold_chunk>, #48
    ldr q<combined>, [sp, #1568] // @slothy:reads=[scratch_word196,scratch_word197]
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #464] // @slothy:reads=[scratch_word58,scratch_word59]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    ldr d<fold_lower_digits>, [sp, #1720] // @slothy:reads=[scratch_word215]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word8>, x<fold_word8>, x<fold_chunk>, lsl #10
    lsr x<fold_word9>, x<fold_chunk>, #54
    ldr q<combined>, [sp, #1584] // @slothy:reads=[scratch_word198,scratch_word199]
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #480] // @slothy:reads=[scratch_word60,scratch_word61]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    ldr d<fold_lower_digits>, [sp, #1728] // @slothy:reads=[scratch_word216]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word9>, x<fold_word9>, x<fold_chunk>, lsl #4
    ldr q<combined>, [sp, #1600] // @slothy:reads=[scratch_word200,scratch_word201]
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #496] // @slothy:reads=[scratch_word62,scratch_word63]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    ldr d<fold_lower_digits>, [sp, #1736] // @slothy:reads=[scratch_word217]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word9>, x<fold_word9>, x<fold_chunk>, lsl #62
    lsr x<fold_word10>, x<fold_chunk>, #2
    ldr q<combined>, [sp, #1616] // @slothy:reads=[scratch_word202,scratch_word203]
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #512] // @slothy:reads=[scratch_word64,scratch_word65]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    ldr d<fold_lower_digits>, [sp, #1744] // @slothy:reads=[scratch_word218]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word10>, x<fold_word10>, x<fold_chunk>, lsl #56
    lsr x<fold_word11>, x<fold_chunk>, #8
    ldr q<combined>, [sp, #1632] // @slothy:reads=[scratch_word204,scratch_word205]
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #528] // @slothy:reads=[scratch_word66,scratch_word67]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    orr x<fold_word11>, x<fold_word11>, x<fold_even>, lsl #50
    asr x<fold_word12>, x<fold_even>, #14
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
slothy_zone3_end:

// Carry and reduce the nonnegative imaginary product within one region.
slothy_zone4_begin:
    movi v<poly_zero>.16b, #0
    ldr q<tile0_left0>, [sp, #656] // @slothy:reads=[scratch_word82,scratch_word83]
    ldr q<tile0_left1>, [sp, #672] // @slothy:reads=[scratch_word84,scratch_word85]
    ldr q<tile0_left2>, [sp, #688] // @slothy:reads=[scratch_word86,scratch_word87]
    ldr q<tile0_left3>, [sp, #704] // @slothy:reads=[scratch_word88,scratch_word89]
    zip1 v<tile0_left3>.2d, v<tile0_left3>.2d, v<poly_zero>.2d
    ldr q<tile0_right0>, [sp, #992] // @slothy:reads=[scratch_word124,scratch_word125]
    ldr q<tile0_right1>, [sp, #1008] // @slothy:reads=[scratch_word126,scratch_word127]
    ldr q<tile0_right2>, [sp, #1024] // @slothy:reads=[scratch_word128,scratch_word129]
    ldr q<tile0_right3>, [sp, #1040] // @slothy:reads=[scratch_word130,scratch_word131]
    zip1 v<tile0_right3>.2d, v<tile0_right3>.2d, v<poly_zero>.2d
    ext v<tile0_first>.16b, v<poly_zero>.16b, v<tile0_left0>.16b, #12
    ext v<tile0_shift0>.16b, v<tile0_left0>.16b, v<tile0_left1>.16b, #4
    ext v<tile0_shift1>.16b, v<tile0_left1>.16b, v<tile0_left2>.16b, #4
    ext v<tile0_shift2>.16b, v<tile0_left2>.16b, v<tile0_left3>.16b, #4
    ext v<tile0_shift3>.16b, v<tile0_left3>.16b, v<poly_zero>.16b, #4
    smull v<diagonal>.2d, v<tile0_left0>.2s, v<tile0_right0>.s[0]
    smlal v<diagonal>.2d, v<tile0_first>.2s, v<tile0_right0>.s[1]
    str q<diagonal>, [sp, #1216] // @slothy:writes=[scratch_word152,scratch_word153]
    smull2 v<diagonal>.2d, v<tile0_left0>.4s, v<tile0_right0>.s[0]
    smlal v<diagonal>.2d, v<tile0_shift0>.2s, v<tile0_right0>.s[1]
    smlal v<diagonal>.2d, v<tile0_left0>.2s, v<tile0_right0>.s[2]
    smlal v<diagonal>.2d, v<tile0_first>.2s, v<tile0_right0>.s[3]
    str q<diagonal>, [sp, #1232] // @slothy:writes=[scratch_word154,scratch_word155]
    smull v<diagonal>.2d, v<tile0_left1>.2s, v<tile0_right0>.s[0]
    smlal2 v<diagonal>.2d, v<tile0_shift0>.4s, v<tile0_right0>.s[1]
    smlal2 v<diagonal>.2d, v<tile0_left0>.4s, v<tile0_right0>.s[2]
    smlal v<diagonal>.2d, v<tile0_shift0>.2s, v<tile0_right0>.s[3]
    smlal v<diagonal>.2d, v<tile0_left0>.2s, v<tile0_right1>.s[0]
    smlal v<diagonal>.2d, v<tile0_first>.2s, v<tile0_right1>.s[1]
    str q<diagonal>, [sp, #1248] // @slothy:writes=[scratch_word156,scratch_word157]
    smull2 v<diagonal>.2d, v<tile0_left1>.4s, v<tile0_right0>.s[0]
    smlal v<diagonal>.2d, v<tile0_shift1>.2s, v<tile0_right0>.s[1]
    smlal v<diagonal>.2d, v<tile0_left1>.2s, v<tile0_right0>.s[2]
    smlal2 v<diagonal>.2d, v<tile0_shift0>.4s, v<tile0_right0>.s[3]
    smlal2 v<diagonal>.2d, v<tile0_left0>.4s, v<tile0_right1>.s[0]
    smlal v<diagonal>.2d, v<tile0_shift0>.2s, v<tile0_right1>.s[1]
    smlal v<diagonal>.2d, v<tile0_left0>.2s, v<tile0_right1>.s[2]
    smlal v<diagonal>.2d, v<tile0_first>.2s, v<tile0_right1>.s[3]
    str q<diagonal>, [sp, #1264] // @slothy:writes=[scratch_word158,scratch_word159]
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
    str q<diagonal>, [sp, #1280] // @slothy:writes=[scratch_word160,scratch_word161]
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
    str q<diagonal>, [sp, #1296] // @slothy:writes=[scratch_word162,scratch_word163]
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
    str q<diagonal>, [sp, #1312] // @slothy:writes=[scratch_word164,scratch_word165]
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
    str q<diagonal>, [sp, #1328] // @slothy:writes=[scratch_word166,scratch_word167]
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
    str q<diagonal>, [sp, #1344] // @slothy:writes=[scratch_word168,scratch_word169]
    smull v<diagonal>.2d, v<tile0_shift3>.2s, v<tile0_right1>.s[1]
    smlal v<diagonal>.2d, v<tile0_left3>.2s, v<tile0_right1>.s[2]
    smlal2 v<diagonal>.2d, v<tile0_shift2>.4s, v<tile0_right1>.s[3]
    smlal2 v<diagonal>.2d, v<tile0_left2>.4s, v<tile0_right2>.s[0]
    smlal v<diagonal>.2d, v<tile0_shift2>.2s, v<tile0_right2>.s[1]
    smlal v<diagonal>.2d, v<tile0_left2>.2s, v<tile0_right2>.s[2]
    smlal2 v<diagonal>.2d, v<tile0_shift1>.4s, v<tile0_right2>.s[3]
    smlal2 v<diagonal>.2d, v<tile0_left1>.4s, v<tile0_right3>.s[0]
    smlal v<diagonal>.2d, v<tile0_shift1>.2s, v<tile0_right3>.s[1]
    str q<diagonal>, [sp, #1360] // @slothy:writes=[scratch_word170,scratch_word171]
    smull v<diagonal>.2d, v<tile0_shift3>.2s, v<tile0_right1>.s[3]
    smlal v<diagonal>.2d, v<tile0_left3>.2s, v<tile0_right2>.s[0]
    smlal2 v<diagonal>.2d, v<tile0_shift2>.4s, v<tile0_right2>.s[1]
    smlal2 v<diagonal>.2d, v<tile0_left2>.4s, v<tile0_right2>.s[2]
    smlal v<diagonal>.2d, v<tile0_shift2>.2s, v<tile0_right2>.s[3]
    smlal v<diagonal>.2d, v<tile0_left2>.2s, v<tile0_right3>.s[0]
    smlal2 v<diagonal>.2d, v<tile0_shift1>.4s, v<tile0_right3>.s[1]
    str q<diagonal>, [sp, #1376] // @slothy:writes=[scratch_word172,scratch_word173]
    smull v<diagonal>.2d, v<tile0_shift3>.2s, v<tile0_right2>.s[1]
    smlal v<diagonal>.2d, v<tile0_left3>.2s, v<tile0_right2>.s[2]
    smlal2 v<diagonal>.2d, v<tile0_shift2>.4s, v<tile0_right2>.s[3]
    smlal2 v<diagonal>.2d, v<tile0_left2>.4s, v<tile0_right3>.s[0]
    smlal v<diagonal>.2d, v<tile0_shift2>.2s, v<tile0_right3>.s[1]
    str q<diagonal>, [sp, #1392] // @slothy:writes=[scratch_word174,scratch_word175]
    smull v<diagonal>.2d, v<tile0_shift3>.2s, v<tile0_right2>.s[3]
    smlal v<diagonal>.2d, v<tile0_left3>.2s, v<tile0_right3>.s[0]
    smlal2 v<diagonal>.2d, v<tile0_shift2>.4s, v<tile0_right3>.s[1]
    str q<diagonal>, [sp, #1408] // @slothy:writes=[scratch_word176,scratch_word177]
    smull v<diagonal>.2d, v<tile0_shift3>.2s, v<tile0_right3>.s[1]
    str q<diagonal>, [sp, #1424] // @slothy:writes=[scratch_word178,scratch_word179]
    ldr q<slice_low>, [sp, #704] // @slothy:reads=[scratch_word88,scratch_word89]
    ldr q<slice_high>, [sp, #720] // @slothy:reads=[scratch_word90,scratch_word91]
    ext v<tile1_left0>.16b, v<slice_low>.16b, v<slice_high>.16b, #8
    ldr q<slice_low>, [sp, #720] // @slothy:reads=[scratch_word90,scratch_word91]
    ldr q<slice_high>, [sp, #736] // @slothy:reads=[scratch_word92,scratch_word93]
    ext v<tile1_left1>.16b, v<slice_low>.16b, v<slice_high>.16b, #8
    ldr q<slice_low>, [sp, #736] // @slothy:reads=[scratch_word92,scratch_word93]
    ldr q<slice_high>, [sp, #752] // @slothy:reads=[scratch_word94,scratch_word95]
    ext v<tile1_left2>.16b, v<slice_low>.16b, v<slice_high>.16b, #8
    ldr q<slice_low>, [sp, #752] // @slothy:reads=[scratch_word94,scratch_word95]
    ext v<tile1_left3>.16b, v<slice_low>.16b, v<poly_zero>.16b, #8
    ldr q<slice_low>, [sp, #1040] // @slothy:reads=[scratch_word130,scratch_word131]
    ldr q<slice_high>, [sp, #1056] // @slothy:reads=[scratch_word132,scratch_word133]
    ext v<tile1_right0>.16b, v<slice_low>.16b, v<slice_high>.16b, #8
    ldr q<slice_low>, [sp, #1056] // @slothy:reads=[scratch_word132,scratch_word133]
    ldr q<slice_high>, [sp, #1072] // @slothy:reads=[scratch_word134,scratch_word135]
    ext v<tile1_right1>.16b, v<slice_low>.16b, v<slice_high>.16b, #8
    ldr q<slice_low>, [sp, #1072] // @slothy:reads=[scratch_word134,scratch_word135]
    ldr q<slice_high>, [sp, #1088] // @slothy:reads=[scratch_word136,scratch_word137]
    ext v<tile1_right2>.16b, v<slice_low>.16b, v<slice_high>.16b, #8
    ldr q<slice_low>, [sp, #1088] // @slothy:reads=[scratch_word136,scratch_word137]
    ext v<tile1_right3>.16b, v<slice_low>.16b, v<poly_zero>.16b, #8
    ext v<tile1_first>.16b, v<poly_zero>.16b, v<tile1_left0>.16b, #12
    ext v<tile1_shift0>.16b, v<tile1_left0>.16b, v<tile1_left1>.16b, #4
    ext v<tile1_shift1>.16b, v<tile1_left1>.16b, v<tile1_left2>.16b, #4
    ext v<tile1_shift2>.16b, v<tile1_left2>.16b, v<tile1_left3>.16b, #4
    smull v<diagonal>.2d, v<tile1_left0>.2s, v<tile1_right0>.s[0]
    smlal v<diagonal>.2d, v<tile1_first>.2s, v<tile1_right0>.s[1]
    str q<diagonal>, [sp, #1440] // @slothy:writes=[scratch_word180,scratch_word181]
    smull2 v<diagonal>.2d, v<tile1_left0>.4s, v<tile1_right0>.s[0]
    smlal v<diagonal>.2d, v<tile1_shift0>.2s, v<tile1_right0>.s[1]
    smlal v<diagonal>.2d, v<tile1_left0>.2s, v<tile1_right0>.s[2]
    smlal v<diagonal>.2d, v<tile1_first>.2s, v<tile1_right0>.s[3]
    str q<diagonal>, [sp, #1456] // @slothy:writes=[scratch_word182,scratch_word183]
    smull v<diagonal>.2d, v<tile1_left1>.2s, v<tile1_right0>.s[0]
    smlal2 v<diagonal>.2d, v<tile1_shift0>.4s, v<tile1_right0>.s[1]
    smlal2 v<diagonal>.2d, v<tile1_left0>.4s, v<tile1_right0>.s[2]
    smlal v<diagonal>.2d, v<tile1_shift0>.2s, v<tile1_right0>.s[3]
    smlal v<diagonal>.2d, v<tile1_left0>.2s, v<tile1_right1>.s[0]
    smlal v<diagonal>.2d, v<tile1_first>.2s, v<tile1_right1>.s[1]
    str q<diagonal>, [sp, #1472] // @slothy:writes=[scratch_word184,scratch_word185]
    smull2 v<diagonal>.2d, v<tile1_left1>.4s, v<tile1_right0>.s[0]
    smlal v<diagonal>.2d, v<tile1_shift1>.2s, v<tile1_right0>.s[1]
    smlal v<diagonal>.2d, v<tile1_left1>.2s, v<tile1_right0>.s[2]
    smlal2 v<diagonal>.2d, v<tile1_shift0>.4s, v<tile1_right0>.s[3]
    smlal2 v<diagonal>.2d, v<tile1_left0>.4s, v<tile1_right1>.s[0]
    smlal v<diagonal>.2d, v<tile1_shift0>.2s, v<tile1_right1>.s[1]
    smlal v<diagonal>.2d, v<tile1_left0>.2s, v<tile1_right1>.s[2]
    smlal v<diagonal>.2d, v<tile1_first>.2s, v<tile1_right1>.s[3]
    str q<diagonal>, [sp, #1488] // @slothy:writes=[scratch_word186,scratch_word187]
    smull v<diagonal>.2d, v<tile1_left2>.2s, v<tile1_right0>.s[0]
    smlal2 v<diagonal>.2d, v<tile1_shift1>.4s, v<tile1_right0>.s[1]
    smlal2 v<diagonal>.2d, v<tile1_left1>.4s, v<tile1_right0>.s[2]
    smlal v<diagonal>.2d, v<tile1_shift1>.2s, v<tile1_right0>.s[3]
    smlal v<diagonal>.2d, v<tile1_left1>.2s, v<tile1_right1>.s[0]
    smlal2 v<diagonal>.2d, v<tile1_shift0>.4s, v<tile1_right1>.s[1]
    smlal2 v<diagonal>.2d, v<tile1_left0>.4s, v<tile1_right1>.s[2]
    smlal v<diagonal>.2d, v<tile1_shift0>.2s, v<tile1_right1>.s[3]
    smlal v<diagonal>.2d, v<tile1_left0>.2s, v<tile1_right2>.s[0]
    smlal v<diagonal>.2d, v<tile1_first>.2s, v<tile1_right2>.s[1]
    str q<diagonal>, [sp, #1504] // @slothy:writes=[scratch_word188,scratch_word189]
    smull2 v<diagonal>.2d, v<tile1_left2>.4s, v<tile1_right0>.s[0]
    smlal v<diagonal>.2d, v<tile1_shift2>.2s, v<tile1_right0>.s[1]
    smlal v<diagonal>.2d, v<tile1_left2>.2s, v<tile1_right0>.s[2]
    smlal2 v<diagonal>.2d, v<tile1_shift1>.4s, v<tile1_right0>.s[3]
    smlal2 v<diagonal>.2d, v<tile1_left1>.4s, v<tile1_right1>.s[0]
    smlal v<diagonal>.2d, v<tile1_shift1>.2s, v<tile1_right1>.s[1]
    smlal v<diagonal>.2d, v<tile1_left1>.2s, v<tile1_right1>.s[2]
    smlal2 v<diagonal>.2d, v<tile1_shift0>.4s, v<tile1_right1>.s[3]
    smlal2 v<diagonal>.2d, v<tile1_left0>.4s, v<tile1_right2>.s[0]
    smlal v<diagonal>.2d, v<tile1_shift0>.2s, v<tile1_right2>.s[1]
    smlal v<diagonal>.2d, v<tile1_left0>.2s, v<tile1_right2>.s[2]
    smlal v<diagonal>.2d, v<tile1_first>.2s, v<tile1_right2>.s[3]
    str q<diagonal>, [sp, #1520] // @slothy:writes=[scratch_word190,scratch_word191]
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
    str q<diagonal>, [sp, #1536] // @slothy:writes=[scratch_word192,scratch_word193]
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
    str q<diagonal>, [sp, #1552] // @slothy:writes=[scratch_word194,scratch_word195]
    smull v<diagonal>.2d, v<tile1_left3>.2s, v<tile1_right1>.s[0]
    smlal2 v<diagonal>.2d, v<tile1_shift2>.4s, v<tile1_right1>.s[1]
    smlal2 v<diagonal>.2d, v<tile1_left2>.4s, v<tile1_right1>.s[2]
    smlal v<diagonal>.2d, v<tile1_shift2>.2s, v<tile1_right1>.s[3]
    smlal v<diagonal>.2d, v<tile1_left2>.2s, v<tile1_right2>.s[0]
    smlal2 v<diagonal>.2d, v<tile1_shift1>.4s, v<tile1_right2>.s[1]
    smlal2 v<diagonal>.2d, v<tile1_left1>.4s, v<tile1_right2>.s[2]
    smlal v<diagonal>.2d, v<tile1_shift1>.2s, v<tile1_right2>.s[3]
    smlal v<diagonal>.2d, v<tile1_left1>.2s, v<tile1_right3>.s[0]
    str q<diagonal>, [sp, #1568] // @slothy:writes=[scratch_word196,scratch_word197]
    smull v<diagonal>.2d, v<tile1_left3>.2s, v<tile1_right1>.s[2]
    smlal2 v<diagonal>.2d, v<tile1_shift2>.4s, v<tile1_right1>.s[3]
    smlal2 v<diagonal>.2d, v<tile1_left2>.4s, v<tile1_right2>.s[0]
    smlal v<diagonal>.2d, v<tile1_shift2>.2s, v<tile1_right2>.s[1]
    smlal v<diagonal>.2d, v<tile1_left2>.2s, v<tile1_right2>.s[2]
    smlal2 v<diagonal>.2d, v<tile1_shift1>.4s, v<tile1_right2>.s[3]
    smlal2 v<diagonal>.2d, v<tile1_left1>.4s, v<tile1_right3>.s[0]
    str q<diagonal>, [sp, #1584] // @slothy:writes=[scratch_word198,scratch_word199]
    smull v<diagonal>.2d, v<tile1_left3>.2s, v<tile1_right2>.s[0]
    smlal2 v<diagonal>.2d, v<tile1_shift2>.4s, v<tile1_right2>.s[1]
    smlal2 v<diagonal>.2d, v<tile1_left2>.4s, v<tile1_right2>.s[2]
    smlal v<diagonal>.2d, v<tile1_shift2>.2s, v<tile1_right2>.s[3]
    smlal v<diagonal>.2d, v<tile1_left2>.2s, v<tile1_right3>.s[0]
    str q<diagonal>, [sp, #1600] // @slothy:writes=[scratch_word200,scratch_word201]
    smull v<diagonal>.2d, v<tile1_left3>.2s, v<tile1_right2>.s[2]
    smlal2 v<diagonal>.2d, v<tile1_shift2>.4s, v<tile1_right2>.s[3]
    smlal2 v<diagonal>.2d, v<tile1_left2>.4s, v<tile1_right3>.s[0]
    str q<diagonal>, [sp, #1616] // @slothy:writes=[scratch_word202,scratch_word203]
    smull v<diagonal>.2d, v<tile1_left3>.2s, v<tile1_right3>.s[0]
    str q<diagonal>, [sp, #1632] // @slothy:writes=[scratch_word204,scratch_word205]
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
    ldr q<combined>, [sp, #1216] // @slothy:reads=[scratch_word152,scratch_word153]
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #112] // @slothy:reads=[scratch_word14,scratch_word15]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #1648] // @slothy:writes=[scratch_word206]
    ldr q<combined>, [sp, #1232] // @slothy:reads=[scratch_word154,scratch_word155]
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #128] // @slothy:reads=[scratch_word16,scratch_word17]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #1656] // @slothy:writes=[scratch_word207]
    ldr q<combined>, [sp, #1248] // @slothy:reads=[scratch_word156,scratch_word157]
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #144] // @slothy:reads=[scratch_word18,scratch_word19]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #1664] // @slothy:writes=[scratch_word208]
    ldr q<combined>, [sp, #1264] // @slothy:reads=[scratch_word158,scratch_word159]
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #160] // @slothy:reads=[scratch_word20,scratch_word21]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #1672] // @slothy:writes=[scratch_word209]
    ldr q<combined>, [sp, #1280] // @slothy:reads=[scratch_word160,scratch_word161]
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #176] // @slothy:reads=[scratch_word22,scratch_word23]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #1680] // @slothy:writes=[scratch_word210]
    ldr q<combined>, [sp, #1296] // @slothy:reads=[scratch_word162,scratch_word163]
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #192] // @slothy:reads=[scratch_word24,scratch_word25]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #1688] // @slothy:writes=[scratch_word211]
    ldr q<combined>, [sp, #1312] // @slothy:reads=[scratch_word164,scratch_word165]
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #208] // @slothy:reads=[scratch_word26,scratch_word27]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #1696] // @slothy:writes=[scratch_word212]
    ldr q<combined>, [sp, #1328] // @slothy:reads=[scratch_word166,scratch_word167]
    smull v<difference>.2d, v<delta_left0>.2s, v<delta_right0>.s[0]
    smlal v<difference>.2d, v<cross_first>.2s, v<delta_right0>.s[1]
    ldr q<lo>, [sp, #1216] // @slothy:reads=[scratch_word152,scratch_word153]
    ldr q<hi>, [sp, #1440] // @slothy:reads=[scratch_word180,scratch_word181]
    sub v<combined>.2d, v<combined>.2d, v<difference>.2d
    add v<combined>.2d, v<combined>.2d, v<lo>.2d
    add v<combined>.2d, v<combined>.2d, v<hi>.2d
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #224] // @slothy:reads=[scratch_word28,scratch_word29]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #1704] // @slothy:writes=[scratch_word213]
    ldr q<combined>, [sp, #1344] // @slothy:reads=[scratch_word168,scratch_word169]
    smull2 v<difference>.2d, v<delta_left0>.4s, v<delta_right0>.s[0]
    smlal v<difference>.2d, v<cross_shift0>.2s, v<delta_right0>.s[1]
    smlal v<difference>.2d, v<delta_left0>.2s, v<delta_right0>.s[2]
    smlal v<difference>.2d, v<cross_first>.2s, v<delta_right0>.s[3]
    ldr q<lo>, [sp, #1232] // @slothy:reads=[scratch_word154,scratch_word155]
    ldr q<hi>, [sp, #1456] // @slothy:reads=[scratch_word182,scratch_word183]
    sub v<combined>.2d, v<combined>.2d, v<difference>.2d
    add v<combined>.2d, v<combined>.2d, v<lo>.2d
    add v<combined>.2d, v<combined>.2d, v<hi>.2d
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #240] // @slothy:reads=[scratch_word30,scratch_word31]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #1712] // @slothy:writes=[scratch_word214]
    ldr q<combined>, [sp, #1360] // @slothy:reads=[scratch_word170,scratch_word171]
    smull v<difference>.2d, v<delta_left1>.2s, v<delta_right0>.s[0]
    smlal2 v<difference>.2d, v<cross_shift0>.4s, v<delta_right0>.s[1]
    smlal2 v<difference>.2d, v<delta_left0>.4s, v<delta_right0>.s[2]
    smlal v<difference>.2d, v<cross_shift0>.2s, v<delta_right0>.s[3]
    smlal v<difference>.2d, v<delta_left0>.2s, v<delta_right1>.s[0]
    smlal v<difference>.2d, v<cross_first>.2s, v<delta_right1>.s[1]
    ldr q<lo>, [sp, #1248] // @slothy:reads=[scratch_word156,scratch_word157]
    ldr q<hi>, [sp, #1472] // @slothy:reads=[scratch_word184,scratch_word185]
    sub v<combined>.2d, v<combined>.2d, v<difference>.2d
    add v<combined>.2d, v<combined>.2d, v<lo>.2d
    add v<combined>.2d, v<combined>.2d, v<hi>.2d
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #256] // @slothy:reads=[scratch_word32,scratch_word33]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #1720] // @slothy:writes=[scratch_word215]
    ldr q<combined>, [sp, #1376] // @slothy:reads=[scratch_word172,scratch_word173]
    smull2 v<difference>.2d, v<delta_left1>.4s, v<delta_right0>.s[0]
    smlal v<difference>.2d, v<cross_shift1>.2s, v<delta_right0>.s[1]
    smlal v<difference>.2d, v<delta_left1>.2s, v<delta_right0>.s[2]
    smlal2 v<difference>.2d, v<cross_shift0>.4s, v<delta_right0>.s[3]
    smlal2 v<difference>.2d, v<delta_left0>.4s, v<delta_right1>.s[0]
    smlal v<difference>.2d, v<cross_shift0>.2s, v<delta_right1>.s[1]
    smlal v<difference>.2d, v<delta_left0>.2s, v<delta_right1>.s[2]
    smlal v<difference>.2d, v<cross_first>.2s, v<delta_right1>.s[3]
    ldr q<lo>, [sp, #1264] // @slothy:reads=[scratch_word158,scratch_word159]
    ldr q<hi>, [sp, #1488] // @slothy:reads=[scratch_word186,scratch_word187]
    sub v<combined>.2d, v<combined>.2d, v<difference>.2d
    add v<combined>.2d, v<combined>.2d, v<lo>.2d
    add v<combined>.2d, v<combined>.2d, v<hi>.2d
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #272] // @slothy:reads=[scratch_word34,scratch_word35]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #1728] // @slothy:writes=[scratch_word216]
    ldr q<combined>, [sp, #1392] // @slothy:reads=[scratch_word174,scratch_word175]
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
    ldr q<lo>, [sp, #1280] // @slothy:reads=[scratch_word160,scratch_word161]
    ldr q<hi>, [sp, #1504] // @slothy:reads=[scratch_word188,scratch_word189]
    sub v<combined>.2d, v<combined>.2d, v<difference>.2d
    add v<combined>.2d, v<combined>.2d, v<lo>.2d
    add v<combined>.2d, v<combined>.2d, v<hi>.2d
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #288] // @slothy:reads=[scratch_word36,scratch_word37]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #1736] // @slothy:writes=[scratch_word217]
    ldr q<combined>, [sp, #1408] // @slothy:reads=[scratch_word176,scratch_word177]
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
    ldr q<lo>, [sp, #1296] // @slothy:reads=[scratch_word162,scratch_word163]
    ldr q<hi>, [sp, #1520] // @slothy:reads=[scratch_word190,scratch_word191]
    sub v<combined>.2d, v<combined>.2d, v<difference>.2d
    add v<combined>.2d, v<combined>.2d, v<lo>.2d
    add v<combined>.2d, v<combined>.2d, v<hi>.2d
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #304] // @slothy:reads=[scratch_word38,scratch_word39]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #1744] // @slothy:writes=[scratch_word218]
    ldr q<combined>, [sp, #1424] // @slothy:reads=[scratch_word178,scratch_word179]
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
    ldr q<lo>, [sp, #1312] // @slothy:reads=[scratch_word164,scratch_word165]
    ldr q<hi>, [sp, #1536] // @slothy:reads=[scratch_word192,scratch_word193]
    sub v<combined>.2d, v<combined>.2d, v<difference>.2d
    add v<combined>.2d, v<combined>.2d, v<lo>.2d
    add v<combined>.2d, v<combined>.2d, v<hi>.2d
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #320] // @slothy:reads=[scratch_word40,scratch_word41]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    ldr d<fold_lower_digits>, [sp, #1648] // @slothy:reads=[scratch_word206]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, #0x2000
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    mov x<fold_word0>, x<fold_chunk>
    ldr q<combined>, [sp, #1440] // @slothy:reads=[scratch_word180,scratch_word181]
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
    ldr q<lo>, [sp, #1328] // @slothy:reads=[scratch_word166,scratch_word167]
    ldr q<hi>, [sp, #1552] // @slothy:reads=[scratch_word194,scratch_word195]
    sub v<combined>.2d, v<combined>.2d, v<difference>.2d
    add v<combined>.2d, v<combined>.2d, v<lo>.2d
    add v<combined>.2d, v<combined>.2d, v<hi>.2d
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #336] // @slothy:reads=[scratch_word42,scratch_word43]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    ldr d<fold_lower_digits>, [sp, #1656] // @slothy:reads=[scratch_word207]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word0>, x<fold_word0>, x<fold_chunk>, lsl #58
    lsr x<fold_word1>, x<fold_chunk>, #6
    ldr q<combined>, [sp, #1456] // @slothy:reads=[scratch_word182,scratch_word183]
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
    ldr q<lo>, [sp, #1344] // @slothy:reads=[scratch_word168,scratch_word169]
    ldr q<hi>, [sp, #1568] // @slothy:reads=[scratch_word196,scratch_word197]
    sub v<combined>.2d, v<combined>.2d, v<difference>.2d
    add v<combined>.2d, v<combined>.2d, v<lo>.2d
    add v<combined>.2d, v<combined>.2d, v<hi>.2d
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #352] // @slothy:reads=[scratch_word44,scratch_word45]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    ldr d<fold_lower_digits>, [sp, #1664] // @slothy:reads=[scratch_word208]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word1>, x<fold_word1>, x<fold_chunk>, lsl #52
    lsr x<fold_word2>, x<fold_chunk>, #12
    ldr q<combined>, [sp, #1472] // @slothy:reads=[scratch_word184,scratch_word185]
    smull v<difference>.2d, v<cross_shift3>.2s, v<delta_right1>.s[1]
    smlal v<difference>.2d, v<delta_left3>.2s, v<delta_right1>.s[2]
    smlal2 v<difference>.2d, v<cross_shift2>.4s, v<delta_right1>.s[3]
    smlal2 v<difference>.2d, v<delta_left2>.4s, v<delta_right2>.s[0]
    smlal v<difference>.2d, v<cross_shift2>.2s, v<delta_right2>.s[1]
    smlal v<difference>.2d, v<delta_left2>.2s, v<delta_right2>.s[2]
    smlal2 v<difference>.2d, v<cross_shift1>.4s, v<delta_right2>.s[3]
    smlal2 v<difference>.2d, v<delta_left1>.4s, v<delta_right3>.s[0]
    smlal v<difference>.2d, v<cross_shift1>.2s, v<delta_right3>.s[1]
    ldr q<lo>, [sp, #1360] // @slothy:reads=[scratch_word170,scratch_word171]
    ldr q<hi>, [sp, #1584] // @slothy:reads=[scratch_word198,scratch_word199]
    sub v<combined>.2d, v<combined>.2d, v<difference>.2d
    add v<combined>.2d, v<combined>.2d, v<lo>.2d
    add v<combined>.2d, v<combined>.2d, v<hi>.2d
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #368] // @slothy:reads=[scratch_word46,scratch_word47]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    ldr d<fold_lower_digits>, [sp, #1672] // @slothy:reads=[scratch_word209]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word2>, x<fold_word2>, x<fold_chunk>, lsl #46
    lsr x<fold_word3>, x<fold_chunk>, #18
    ldr q<combined>, [sp, #1488] // @slothy:reads=[scratch_word186,scratch_word187]
    smull v<difference>.2d, v<cross_shift3>.2s, v<delta_right1>.s[3]
    smlal v<difference>.2d, v<delta_left3>.2s, v<delta_right2>.s[0]
    smlal2 v<difference>.2d, v<cross_shift2>.4s, v<delta_right2>.s[1]
    smlal2 v<difference>.2d, v<delta_left2>.4s, v<delta_right2>.s[2]
    smlal v<difference>.2d, v<cross_shift2>.2s, v<delta_right2>.s[3]
    smlal v<difference>.2d, v<delta_left2>.2s, v<delta_right3>.s[0]
    smlal2 v<difference>.2d, v<cross_shift1>.4s, v<delta_right3>.s[1]
    ldr q<lo>, [sp, #1376] // @slothy:reads=[scratch_word172,scratch_word173]
    ldr q<hi>, [sp, #1600] // @slothy:reads=[scratch_word200,scratch_word201]
    sub v<combined>.2d, v<combined>.2d, v<difference>.2d
    add v<combined>.2d, v<combined>.2d, v<lo>.2d
    add v<combined>.2d, v<combined>.2d, v<hi>.2d
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #384] // @slothy:reads=[scratch_word48,scratch_word49]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    ldr d<fold_lower_digits>, [sp, #1680] // @slothy:reads=[scratch_word210]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word3>, x<fold_word3>, x<fold_chunk>, lsl #40
    lsr x<fold_word4>, x<fold_chunk>, #24
    ldr q<combined>, [sp, #1504] // @slothy:reads=[scratch_word188,scratch_word189]
    smull v<difference>.2d, v<cross_shift3>.2s, v<delta_right2>.s[1]
    smlal v<difference>.2d, v<delta_left3>.2s, v<delta_right2>.s[2]
    smlal2 v<difference>.2d, v<cross_shift2>.4s, v<delta_right2>.s[3]
    smlal2 v<difference>.2d, v<delta_left2>.4s, v<delta_right3>.s[0]
    smlal v<difference>.2d, v<cross_shift2>.2s, v<delta_right3>.s[1]
    ldr q<lo>, [sp, #1392] // @slothy:reads=[scratch_word174,scratch_word175]
    ldr q<hi>, [sp, #1616] // @slothy:reads=[scratch_word202,scratch_word203]
    sub v<combined>.2d, v<combined>.2d, v<difference>.2d
    add v<combined>.2d, v<combined>.2d, v<lo>.2d
    add v<combined>.2d, v<combined>.2d, v<hi>.2d
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #400] // @slothy:reads=[scratch_word50,scratch_word51]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    ldr d<fold_lower_digits>, [sp, #1688] // @slothy:reads=[scratch_word211]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word4>, x<fold_word4>, x<fold_chunk>, lsl #34
    lsr x<fold_word5>, x<fold_chunk>, #30
    ldr q<combined>, [sp, #1520] // @slothy:reads=[scratch_word190,scratch_word191]
    smull v<difference>.2d, v<cross_shift3>.2s, v<delta_right2>.s[3]
    smlal v<difference>.2d, v<delta_left3>.2s, v<delta_right3>.s[0]
    smlal2 v<difference>.2d, v<cross_shift2>.4s, v<delta_right3>.s[1]
    ldr q<lo>, [sp, #1408] // @slothy:reads=[scratch_word176,scratch_word177]
    ldr q<hi>, [sp, #1632] // @slothy:reads=[scratch_word204,scratch_word205]
    sub v<combined>.2d, v<combined>.2d, v<difference>.2d
    add v<combined>.2d, v<combined>.2d, v<lo>.2d
    add v<combined>.2d, v<combined>.2d, v<hi>.2d
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #416] // @slothy:reads=[scratch_word52,scratch_word53]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    ldr d<fold_lower_digits>, [sp, #1696] // @slothy:reads=[scratch_word212]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word5>, x<fold_word5>, x<fold_chunk>, lsl #28
    lsr x<fold_word6>, x<fold_chunk>, #36
    ldr q<combined>, [sp, #1536] // @slothy:reads=[scratch_word192,scratch_word193]
    smull v<difference>.2d, v<cross_shift3>.2s, v<delta_right3>.s[1]
    ldr q<lo>, [sp, #1424] // @slothy:reads=[scratch_word178,scratch_word179]
    sub v<combined>.2d, v<combined>.2d, v<difference>.2d
    add v<combined>.2d, v<combined>.2d, v<lo>.2d
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #432] // @slothy:reads=[scratch_word54,scratch_word55]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    ldr d<fold_lower_digits>, [sp, #1704] // @slothy:reads=[scratch_word213]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word6>, x<fold_word6>, x<fold_chunk>, lsl #22
    lsr x<fold_word7>, x<fold_chunk>, #42
    ldr q<combined>, [sp, #1552] // @slothy:reads=[scratch_word194,scratch_word195]
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #448] // @slothy:reads=[scratch_word56,scratch_word57]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    ldr d<fold_lower_digits>, [sp, #1712] // @slothy:reads=[scratch_word214]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word7>, x<fold_word7>, x<fold_chunk>, lsl #16
    lsr x<fold_word8>, x<fold_chunk>, #48
    ldr q<combined>, [sp, #1568] // @slothy:reads=[scratch_word196,scratch_word197]
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #464] // @slothy:reads=[scratch_word58,scratch_word59]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    ldr d<fold_lower_digits>, [sp, #1720] // @slothy:reads=[scratch_word215]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word8>, x<fold_word8>, x<fold_chunk>, lsl #10
    lsr x<fold_word9>, x<fold_chunk>, #54
    ldr q<combined>, [sp, #1584] // @slothy:reads=[scratch_word198,scratch_word199]
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #480] // @slothy:reads=[scratch_word60,scratch_word61]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    ldr d<fold_lower_digits>, [sp, #1728] // @slothy:reads=[scratch_word216]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word9>, x<fold_word9>, x<fold_chunk>, lsl #4
    ldr q<combined>, [sp, #1600] // @slothy:reads=[scratch_word200,scratch_word201]
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #496] // @slothy:reads=[scratch_word62,scratch_word63]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    ldr d<fold_lower_digits>, [sp, #1736] // @slothy:reads=[scratch_word217]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word9>, x<fold_word9>, x<fold_chunk>, lsl #62
    lsr x<fold_word10>, x<fold_chunk>, #2
    ldr q<combined>, [sp, #1616] // @slothy:reads=[scratch_word202,scratch_word203]
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #512] // @slothy:reads=[scratch_word64,scratch_word65]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    ldr d<fold_lower_digits>, [sp, #1744] // @slothy:reads=[scratch_word218]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word10>, x<fold_word10>, x<fold_chunk>, lsl #56
    lsr x<fold_word11>, x<fold_chunk>, #8
    ldr q<combined>, [sp, #1632] // @slothy:reads=[scratch_word204,scratch_word205]
    orr v<gauss>.16b, v<combined>.16b, v<combined>.16b
    ldr q<common>, [sp, #528] // @slothy:reads=[scratch_word66,scratch_word67]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<fold_even>, v<gauss>.d[0]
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
    str x<quotient0>, [x0, #96] // @slothy:writes=[field_buffers]
    sbcs x<quotient1>, x<quotient1>, xzr
    str x<quotient1>, [x0, #104] // @slothy:writes=[field_buffers]
    sbcs x<quotient2>, x<quotient2>, xzr
    str x<quotient2>, [x0, #112] // @slothy:writes=[field_buffers]
    sbcs x<quotient3>, x<quotient3>, xzr
    str x<quotient3>, [x0, #120] // @slothy:writes=[field_buffers]
    sbcs x<quotient4>, x<quotient4>, xzr
    str x<quotient4>, [x0, #128] // @slothy:writes=[field_buffers]
    sbcs x<quotient5>, x<quotient5>, xzr
    str x<quotient5>, [x0, #136] // @slothy:writes=[field_buffers]
    sbcs x<quotient6>, x<quotient6>, xzr
    str x<quotient6>, [x0, #144] // @slothy:writes=[field_buffers]
    sbcs x<quotient7>, x<quotient7>, xzr
    str x<quotient7>, [x0, #152] // @slothy:writes=[field_buffers]
    sbcs x<quotient8>, x<quotient8>, xzr
    str x<quotient8>, [x0, #160] // @slothy:writes=[field_buffers]
    sbcs x<quotient9>, x<quotient9>, xzr
    str x<quotient9>, [x0, #168] // @slothy:writes=[field_buffers]
    sbcs x<quotient10>, x<quotient10>, xzr
    str x<quotient10>, [x0, #176] // @slothy:writes=[field_buffers]
    sbc x<quotient11>, x<quotient11>, x4
    str x<quotient11>, [x0, #184] // @slothy:writes=[field_buffers]
slothy_zone4_end:

    ldp x19, x20, [sp, #0]
    ldp x21, x22, [sp, #16]
    ldp x23, x24, [sp, #32]
    ldp d8, d9, [sp, #48]
    ldp d10, d11, [sp, #64]
    ldp d12, d13, [sp, #80]
    ldp d14, d15, [sp, #96]
    add sp, sp, #1760
    ret
.size fe41t2p758m1_xp2a1_montmul, .-fe41t2p758m1_xp2a1_montmul
.section .note.GNU-stack,"",%progbits
