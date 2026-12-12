// @id: gf_sat64_317t2p628m1_fp2_montmul__3
// @tags: sat64, fp2, montmul, ucano-ucano, fixed-scratch, neon, fmov-pack
// @parent: gf_sat64_317t2p628m1_fp2_montmul__2
// @sat64-recipe: neon-direct-parity-gauss
// @note: Use signed input differences directly in the Gauss products.
// @sat64-frame: 1328
// @sat64-save-d8-d15: yes
// @region-live-gprs: x3, x4

// ABI: x0 = out, x1 = a, x2 = b. Each buffer holds 20 little-endian words.
// Coefficients are canonical modulo 317*2^628-1.
// R is 2^640. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe317t2p628m1_xp2a1_montmul
.type fe317t2p628m1_xp2a1_montmul, %function
fe317t2p628m1_xp2a1_montmul:
    sub sp, sp, #1328
    stp d8, d9, [sp, #0]
    stp d10, d11, [sp, #16]
    stp d12, d13, [sp, #32]
    stp d14, d15, [sp, #48]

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
    movi v<prepared_a0_zero>.16b, #0
    ext v<group_data>.16b, v<prepared_a0_raw4>.16b, v<prepared_a0_zero>.16b, #8
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a05>.16b, v<digits>.16b, v<prepared_a0_mask>.16b
    movi v<prepared_a1_mask>.16b, #255
    ushr v<prepared_a1_mask>.4s, v<prepared_a1_mask>.4s, #3
    ldr q<prepared_a1_raw0>, [x1, #80] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<prepared_a1_raw0>.16b, v<prepared_a1_raw0>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<prepared_a1_raw0>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a10>.16b, v<digits>.16b, v<prepared_a1_mask>.16b
    ldr q<prepared_a1_raw1>, [x1, #96] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<prepared_a1_raw0>.16b, v<prepared_a1_raw1>.16b, #14
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a11>.16b, v<digits>.16b, v<prepared_a1_mask>.16b
    ldr q<prepared_a1_raw2>, [x1, #112] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<prepared_a1_raw1>.16b, v<prepared_a1_raw2>.16b, #13
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a12>.16b, v<digits>.16b, v<prepared_a1_mask>.16b
    ldr q<prepared_a1_raw3>, [x1, #128] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<prepared_a1_raw2>.16b, v<prepared_a1_raw3>.16b, #11
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a13>.16b, v<digits>.16b, v<prepared_a1_mask>.16b
    ldr q<prepared_a1_raw4>, [x1, #144] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<prepared_a1_raw3>.16b, v<prepared_a1_raw4>.16b, #10
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a14>.16b, v<digits>.16b, v<prepared_a1_mask>.16b
    movi v<prepared_a1_zero>.16b, #0
    ext v<group_data>.16b, v<prepared_a1_raw4>.16b, v<prepared_a1_zero>.16b, #8
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a15>.16b, v<digits>.16b, v<prepared_a1_mask>.16b
    str q<prepared_a10>, [sp, #768] // @slothy:writes=[scratch_word96,scratch_word97]
    sub v<prepared_term>.4s, v<prepared_a00>.4s, v<prepared_a10>.4s
    str q<prepared_term>, [sp, #576] // @slothy:writes=[scratch_word72,scratch_word73]
    add v<prepared_term>.4s, v<prepared_a00>.4s, v<prepared_a10>.4s
    str q<prepared_term>, [sp, #672] // @slothy:writes=[scratch_word84,scratch_word85]
    str q<prepared_a11>, [sp, #784] // @slothy:writes=[scratch_word98,scratch_word99]
    sub v<prepared_term>.4s, v<prepared_a01>.4s, v<prepared_a11>.4s
    str q<prepared_term>, [sp, #592] // @slothy:writes=[scratch_word74,scratch_word75]
    add v<prepared_term>.4s, v<prepared_a01>.4s, v<prepared_a11>.4s
    str q<prepared_term>, [sp, #688] // @slothy:writes=[scratch_word86,scratch_word87]
    str q<prepared_a12>, [sp, #800] // @slothy:writes=[scratch_word100,scratch_word101]
    sub v<prepared_term>.4s, v<prepared_a02>.4s, v<prepared_a12>.4s
    str q<prepared_term>, [sp, #608] // @slothy:writes=[scratch_word76,scratch_word77]
    add v<prepared_term>.4s, v<prepared_a02>.4s, v<prepared_a12>.4s
    str q<prepared_term>, [sp, #704] // @slothy:writes=[scratch_word88,scratch_word89]
    str q<prepared_a13>, [sp, #816] // @slothy:writes=[scratch_word102,scratch_word103]
    sub v<prepared_term>.4s, v<prepared_a03>.4s, v<prepared_a13>.4s
    str q<prepared_term>, [sp, #624] // @slothy:writes=[scratch_word78,scratch_word79]
    add v<prepared_term>.4s, v<prepared_a03>.4s, v<prepared_a13>.4s
    str q<prepared_term>, [sp, #720] // @slothy:writes=[scratch_word90,scratch_word91]
    str q<prepared_a14>, [sp, #832] // @slothy:writes=[scratch_word104,scratch_word105]
    sub v<prepared_term>.4s, v<prepared_a04>.4s, v<prepared_a14>.4s
    str q<prepared_term>, [sp, #640] // @slothy:writes=[scratch_word80,scratch_word81]
    add v<prepared_term>.4s, v<prepared_a04>.4s, v<prepared_a14>.4s
    str q<prepared_term>, [sp, #736] // @slothy:writes=[scratch_word92,scratch_word93]
    str q<prepared_a15>, [sp, #848] // @slothy:writes=[scratch_word106,scratch_word107]
    sub v<prepared_term>.4s, v<prepared_a05>.4s, v<prepared_a15>.4s
    str q<prepared_term>, [sp, #656] // @slothy:writes=[scratch_word82,scratch_word83]
    add v<prepared_term>.4s, v<prepared_a05>.4s, v<prepared_a15>.4s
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
    movi v<prepared_b0_zero>.16b, #0
    ext v<group_data>.16b, v<prepared_b0_raw4>.16b, v<prepared_b0_zero>.16b, #8
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b05>.16b, v<digits>.16b, v<prepared_b0_mask>.16b
    movi v<prepared_b1_mask>.16b, #255
    ushr v<prepared_b1_mask>.4s, v<prepared_b1_mask>.4s, #3
    ldr q<prepared_b1_raw0>, [x2, #80] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<prepared_b1_raw0>.16b, v<prepared_b1_raw0>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<prepared_b1_raw0>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b10>.16b, v<digits>.16b, v<prepared_b1_mask>.16b
    ldr q<prepared_b1_raw1>, [x2, #96] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<prepared_b1_raw0>.16b, v<prepared_b1_raw1>.16b, #14
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b11>.16b, v<digits>.16b, v<prepared_b1_mask>.16b
    ldr q<prepared_b1_raw2>, [x2, #112] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<prepared_b1_raw1>.16b, v<prepared_b1_raw2>.16b, #13
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b12>.16b, v<digits>.16b, v<prepared_b1_mask>.16b
    ldr q<prepared_b1_raw3>, [x2, #128] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<prepared_b1_raw2>.16b, v<prepared_b1_raw3>.16b, #11
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b13>.16b, v<digits>.16b, v<prepared_b1_mask>.16b
    ldr q<prepared_b1_raw4>, [x2, #144] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<prepared_b1_raw3>.16b, v<prepared_b1_raw4>.16b, #10
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b14>.16b, v<digits>.16b, v<prepared_b1_mask>.16b
    movi v<prepared_b1_zero>.16b, #0
    ext v<group_data>.16b, v<prepared_b1_raw4>.16b, v<prepared_b1_zero>.16b, #8
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b15>.16b, v<digits>.16b, v<prepared_b1_mask>.16b
    str q<prepared_b00>, [sp, #864] // @slothy:writes=[scratch_word108,scratch_word109]
    str q<prepared_b10>, [sp, #960] // @slothy:writes=[scratch_word120,scratch_word121]
    sub v<prepared_term>.4s, v<prepared_b00>.4s, v<prepared_b10>.4s
    str q<prepared_term>, [sp, #1056] // @slothy:writes=[scratch_word132,scratch_word133]
    str q<prepared_b01>, [sp, #880] // @slothy:writes=[scratch_word110,scratch_word111]
    str q<prepared_b11>, [sp, #976] // @slothy:writes=[scratch_word122,scratch_word123]
    sub v<prepared_term>.4s, v<prepared_b01>.4s, v<prepared_b11>.4s
    str q<prepared_term>, [sp, #1072] // @slothy:writes=[scratch_word134,scratch_word135]
    str q<prepared_b02>, [sp, #896] // @slothy:writes=[scratch_word112,scratch_word113]
    str q<prepared_b12>, [sp, #992] // @slothy:writes=[scratch_word124,scratch_word125]
    sub v<prepared_term>.4s, v<prepared_b02>.4s, v<prepared_b12>.4s
    str q<prepared_term>, [sp, #1088] // @slothy:writes=[scratch_word136,scratch_word137]
    str q<prepared_b03>, [sp, #912] // @slothy:writes=[scratch_word114,scratch_word115]
    str q<prepared_b13>, [sp, #1008] // @slothy:writes=[scratch_word126,scratch_word127]
    sub v<prepared_term>.4s, v<prepared_b03>.4s, v<prepared_b13>.4s
    str q<prepared_term>, [sp, #1104] // @slothy:writes=[scratch_word138,scratch_word139]
    str q<prepared_b04>, [sp, #928] // @slothy:writes=[scratch_word116,scratch_word117]
    str q<prepared_b14>, [sp, #1024] // @slothy:writes=[scratch_word128,scratch_word129]
    sub v<prepared_term>.4s, v<prepared_b04>.4s, v<prepared_b14>.4s
    str q<prepared_term>, [sp, #1120] // @slothy:writes=[scratch_word140,scratch_word141]
    str q<prepared_b05>, [sp, #944] // @slothy:writes=[scratch_word118,scratch_word119]
    str q<prepared_b15>, [sp, #1040] // @slothy:writes=[scratch_word130,scratch_word131]
    sub v<prepared_term>.4s, v<prepared_b05>.4s, v<prepared_b15>.4s
    str q<prepared_term>, [sp, #1136] // @slothy:writes=[scratch_word142,scratch_word143]
slothy_zone1_end:

// Keep the uncarried coefficients of a1 times the signed difference b0 minus b1.
slothy_zone2_begin:
    movi v<poly_zero>.16b, #0
    ldr q<par_a0>, [sp, #768] // @slothy:reads=[scratch_word96,scratch_word97]
    ldr q<par_a1>, [sp, #784] // @slothy:reads=[scratch_word98,scratch_word99]
    ldr q<par_a2>, [sp, #800] // @slothy:reads=[scratch_word100,scratch_word101]
    ldr q<par_a3>, [sp, #816] // @slothy:reads=[scratch_word102,scratch_word103]
    ldr q<par_a4>, [sp, #832] // @slothy:reads=[scratch_word104,scratch_word105]
    ldr q<par_a5>, [sp, #848] // @slothy:reads=[scratch_word106,scratch_word107]
    zip1 v<par_a5>.2d, v<par_a5>.2d, v<poly_zero>.2d
    ldr q<par_b0>, [sp, #1056] // @slothy:reads=[scratch_word132,scratch_word133]
    ldr q<par_b1>, [sp, #1072] // @slothy:reads=[scratch_word134,scratch_word135]
    ldr q<par_b2>, [sp, #1088] // @slothy:reads=[scratch_word136,scratch_word137]
    ldr q<par_b3>, [sp, #1104] // @slothy:reads=[scratch_word138,scratch_word139]
    ldr q<par_b4>, [sp, #1120] // @slothy:reads=[scratch_word140,scratch_word141]
    ldr q<par_b5>, [sp, #1136] // @slothy:reads=[scratch_word142,scratch_word143]
    zip1 v<par_b5>.2d, v<par_b5>.2d, v<poly_zero>.2d
    uzp1 v<par_even>.4s, v<par_a0>.4s, v<par_a1>.4s
    uzp2 v<par_odd>.4s, v<par_a0>.4s, v<par_a1>.4s
    sub v<par_delta0_0>.4s, v<par_even>.4s, v<par_odd>.4s
    uzp1 v<par_even>.4s, v<par_a2>.4s, v<par_a3>.4s
    uzp2 v<par_odd>.4s, v<par_a2>.4s, v<par_a3>.4s
    sub v<par_delta0_1>.4s, v<par_even>.4s, v<par_odd>.4s
    uzp1 v<par_even>.4s, v<par_a4>.4s, v<par_a5>.4s
    uzp2 v<par_odd>.4s, v<par_a4>.4s, v<par_a5>.4s
    sub v<par_delta0_2>.4s, v<par_even>.4s, v<par_odd>.4s
    uzp1 v<par_even>.4s, v<par_b0>.4s, v<par_b1>.4s
    uzp2 v<par_odd>.4s, v<par_b0>.4s, v<par_b1>.4s
    sub v<par_delta1_0>.4s, v<par_even>.4s, v<par_odd>.4s
    uzp1 v<par_even>.4s, v<par_b2>.4s, v<par_b3>.4s
    uzp2 v<par_odd>.4s, v<par_b2>.4s, v<par_b3>.4s
    sub v<par_delta1_1>.4s, v<par_even>.4s, v<par_odd>.4s
    uzp1 v<par_even>.4s, v<par_b4>.4s, v<par_b5>.4s
    uzp2 v<par_odd>.4s, v<par_b4>.4s, v<par_b5>.4s
    sub v<par_delta1_2>.4s, v<par_even>.4s, v<par_odd>.4s
    ext v<parity_delta_first>.16b, v<poly_zero>.16b, v<par_delta0_0>.16b, #12
    ext v<parity_delta_shift0>.16b, v<par_delta0_0>.16b, v<par_delta0_1>.16b, #4
    ext v<parity_delta_shift1>.16b, v<par_delta0_1>.16b, v<par_delta0_2>.16b, #4
    ext v<parity_delta_shift2>.16b, v<par_delta0_2>.16b, v<poly_zero>.16b, #4
    smull v<par_difference>.2d, v<par_delta0_0>.2s, v<par_delta1_0>.s[0]
    smlal v<par_difference>.2d, v<parity_delta_first>.2s, v<par_delta1_0>.s[1]
    str q<par_difference>, [sp, #1152] // @slothy:writes=[scratch_word144,scratch_word145]
    smull2 v<par_difference>.2d, v<par_delta0_0>.4s, v<par_delta1_0>.s[0]
    smlal v<par_difference>.2d, v<parity_delta_shift0>.2s, v<par_delta1_0>.s[1]
    smlal v<par_difference>.2d, v<par_delta0_0>.2s, v<par_delta1_0>.s[2]
    smlal v<par_difference>.2d, v<parity_delta_first>.2s, v<par_delta1_0>.s[3]
    str q<par_difference>, [sp, #1168] // @slothy:writes=[scratch_word146,scratch_word147]
    smull v<par_difference>.2d, v<par_delta0_1>.2s, v<par_delta1_0>.s[0]
    smlal2 v<par_difference>.2d, v<parity_delta_shift0>.4s, v<par_delta1_0>.s[1]
    smlal2 v<par_difference>.2d, v<par_delta0_0>.4s, v<par_delta1_0>.s[2]
    smlal v<par_difference>.2d, v<parity_delta_shift0>.2s, v<par_delta1_0>.s[3]
    smlal v<par_difference>.2d, v<par_delta0_0>.2s, v<par_delta1_1>.s[0]
    smlal v<par_difference>.2d, v<parity_delta_first>.2s, v<par_delta1_1>.s[1]
    str q<par_difference>, [sp, #1184] // @slothy:writes=[scratch_word148,scratch_word149]
    smull2 v<par_difference>.2d, v<par_delta0_1>.4s, v<par_delta1_0>.s[0]
    smlal v<par_difference>.2d, v<parity_delta_shift1>.2s, v<par_delta1_0>.s[1]
    smlal v<par_difference>.2d, v<par_delta0_1>.2s, v<par_delta1_0>.s[2]
    smlal2 v<par_difference>.2d, v<parity_delta_shift0>.4s, v<par_delta1_0>.s[3]
    smlal2 v<par_difference>.2d, v<par_delta0_0>.4s, v<par_delta1_1>.s[0]
    smlal v<par_difference>.2d, v<parity_delta_shift0>.2s, v<par_delta1_1>.s[1]
    smlal v<par_difference>.2d, v<par_delta0_0>.2s, v<par_delta1_1>.s[2]
    smlal v<par_difference>.2d, v<parity_delta_first>.2s, v<par_delta1_1>.s[3]
    str q<par_difference>, [sp, #1200] // @slothy:writes=[scratch_word150,scratch_word151]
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
    str q<par_difference>, [sp, #1216] // @slothy:writes=[scratch_word152,scratch_word153]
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
    str q<par_difference>, [sp, #1232] // @slothy:writes=[scratch_word154,scratch_word155]
    smull2 v<par_difference>.2d, v<par_delta0_2>.4s, v<par_delta1_0>.s[2]
    smlal v<par_difference>.2d, v<parity_delta_shift2>.2s, v<par_delta1_0>.s[3]
    smlal v<par_difference>.2d, v<par_delta0_2>.2s, v<par_delta1_1>.s[0]
    smlal2 v<par_difference>.2d, v<parity_delta_shift1>.4s, v<par_delta1_1>.s[1]
    smlal2 v<par_difference>.2d, v<par_delta0_1>.4s, v<par_delta1_1>.s[2]
    smlal v<par_difference>.2d, v<parity_delta_shift1>.2s, v<par_delta1_1>.s[3]
    smlal v<par_difference>.2d, v<par_delta0_1>.2s, v<par_delta1_2>.s[0]
    smlal2 v<par_difference>.2d, v<parity_delta_shift0>.4s, v<par_delta1_2>.s[1]
    smlal2 v<par_difference>.2d, v<par_delta0_0>.4s, v<par_delta1_2>.s[2]
    str q<par_difference>, [sp, #1248] // @slothy:writes=[scratch_word156,scratch_word157]
    smull2 v<par_difference>.2d, v<par_delta0_2>.4s, v<par_delta1_1>.s[0]
    smlal v<par_difference>.2d, v<parity_delta_shift2>.2s, v<par_delta1_1>.s[1]
    smlal v<par_difference>.2d, v<par_delta0_2>.2s, v<par_delta1_1>.s[2]
    smlal2 v<par_difference>.2d, v<parity_delta_shift1>.4s, v<par_delta1_1>.s[3]
    smlal2 v<par_difference>.2d, v<par_delta0_1>.4s, v<par_delta1_2>.s[0]
    smlal v<par_difference>.2d, v<parity_delta_shift1>.2s, v<par_delta1_2>.s[1]
    smlal v<par_difference>.2d, v<par_delta0_1>.2s, v<par_delta1_2>.s[2]
    str q<par_difference>, [sp, #1264] // @slothy:writes=[scratch_word158,scratch_word159]
    smull2 v<par_difference>.2d, v<par_delta0_2>.4s, v<par_delta1_1>.s[2]
    smlal v<par_difference>.2d, v<parity_delta_shift2>.2s, v<par_delta1_1>.s[3]
    smlal v<par_difference>.2d, v<par_delta0_2>.2s, v<par_delta1_2>.s[0]
    smlal2 v<par_difference>.2d, v<parity_delta_shift1>.4s, v<par_delta1_2>.s[1]
    smlal2 v<par_difference>.2d, v<par_delta0_1>.4s, v<par_delta1_2>.s[2]
    str q<par_difference>, [sp, #1280] // @slothy:writes=[scratch_word160,scratch_word161]
    smull2 v<par_difference>.2d, v<par_delta0_2>.4s, v<par_delta1_2>.s[0]
    smlal v<par_difference>.2d, v<parity_delta_shift2>.2s, v<par_delta1_2>.s[1]
    smlal v<par_difference>.2d, v<par_delta0_2>.2s, v<par_delta1_2>.s[2]
    str q<par_difference>, [sp, #1296] // @slothy:writes=[scratch_word162,scratch_word163]
    smull2 v<par_difference>.2d, v<par_delta0_2>.4s, v<par_delta1_2>.s[2]
    str q<par_difference>, [sp, #1312] // @slothy:writes=[scratch_word164,scratch_word165]
    ext v<parity_rot0>.16b, v<par_b0>.16b, v<par_b0>.16b, #8
    ext v<parity_rot1>.16b, v<par_b1>.16b, v<par_b1>.16b, #8
    ext v<parity_rot2>.16b, v<par_b2>.16b, v<par_b2>.16b, #8
    ext v<parity_rot3>.16b, v<par_b3>.16b, v<par_b3>.16b, #8
    ext v<parity_rot4>.16b, v<par_b4>.16b, v<par_b4>.16b, #8
    ext v<parity_rot5>.16b, v<par_b5>.16b, v<par_b5>.16b, #8
    smull v<par_diagonal0>.2d, v<par_a0>.2s, v<par_b0>.2s
    ldr q<par_difference>, [sp, #1152] // @slothy:reads=[scratch_word144,scratch_word145]
    ext v<par_overlap>.16b, v<poly_zero>.16b, v<par_diagonal0>.16b, #8
    add v<par_combined>.2d, v<par_diagonal0>.2d, v<par_overlap>.2d
    zip1 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    str q<gauss>, [sp, #224] // @slothy:writes=[scratch_word28,scratch_word29]
    smull v<par_diagonal1>.2d, v<par_a0>.2s, v<parity_rot0>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a0>.4s, v<parity_rot0>.4s
    ldr q<par_difference>, [sp, #1152] // @slothy:reads=[scratch_word144,scratch_word145]
    ext v<par_overlap>.16b, v<par_diagonal0>.16b, v<par_diagonal1>.16b, #8
    add v<par_combined>.2d, v<par_diagonal1>.2d, v<par_overlap>.2d
    zip2 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    str q<gauss>, [sp, #240] // @slothy:writes=[scratch_word30,scratch_word31]
    smull v<par_diagonal0>.2d, v<par_a0>.2s, v<par_b1>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a0>.4s, v<par_b0>.4s
    smlal v<par_diagonal0>.2d, v<par_a1>.2s, v<par_b0>.2s
    ldr q<par_difference>, [sp, #1168] // @slothy:reads=[scratch_word146,scratch_word147]
    ext v<par_overlap>.16b, v<par_diagonal1>.16b, v<par_diagonal0>.16b, #8
    add v<par_combined>.2d, v<par_diagonal0>.2d, v<par_overlap>.2d
    zip1 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    str q<gauss>, [sp, #256] // @slothy:writes=[scratch_word32,scratch_word33]
    smull v<par_diagonal1>.2d, v<par_a0>.2s, v<parity_rot1>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a0>.4s, v<parity_rot1>.4s
    smlal v<par_diagonal1>.2d, v<par_a1>.2s, v<parity_rot0>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a1>.4s, v<parity_rot0>.4s
    ldr q<par_difference>, [sp, #1168] // @slothy:reads=[scratch_word146,scratch_word147]
    ext v<par_overlap>.16b, v<par_diagonal0>.16b, v<par_diagonal1>.16b, #8
    add v<par_combined>.2d, v<par_diagonal1>.2d, v<par_overlap>.2d
    zip2 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    str q<gauss>, [sp, #272] // @slothy:writes=[scratch_word34,scratch_word35]
    smull v<par_diagonal0>.2d, v<par_a0>.2s, v<par_b2>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a0>.4s, v<par_b1>.4s
    smlal v<par_diagonal0>.2d, v<par_a1>.2s, v<par_b1>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a1>.4s, v<par_b0>.4s
    smlal v<par_diagonal0>.2d, v<par_a2>.2s, v<par_b0>.2s
    ldr q<par_difference>, [sp, #1184] // @slothy:reads=[scratch_word148,scratch_word149]
    ext v<par_overlap>.16b, v<par_diagonal1>.16b, v<par_diagonal0>.16b, #8
    add v<par_combined>.2d, v<par_diagonal0>.2d, v<par_overlap>.2d
    zip1 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    str q<gauss>, [sp, #288] // @slothy:writes=[scratch_word36,scratch_word37]
    smull v<par_diagonal1>.2d, v<par_a0>.2s, v<parity_rot2>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a0>.4s, v<parity_rot2>.4s
    smlal v<par_diagonal1>.2d, v<par_a1>.2s, v<parity_rot1>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a1>.4s, v<parity_rot1>.4s
    smlal v<par_diagonal1>.2d, v<par_a2>.2s, v<parity_rot0>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a2>.4s, v<parity_rot0>.4s
    ldr q<par_difference>, [sp, #1184] // @slothy:reads=[scratch_word148,scratch_word149]
    ext v<par_overlap>.16b, v<par_diagonal0>.16b, v<par_diagonal1>.16b, #8
    add v<par_combined>.2d, v<par_diagonal1>.2d, v<par_overlap>.2d
    zip2 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    str q<gauss>, [sp, #304] // @slothy:writes=[scratch_word38,scratch_word39]
    smull v<par_diagonal0>.2d, v<par_a0>.2s, v<par_b3>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a0>.4s, v<par_b2>.4s
    smlal v<par_diagonal0>.2d, v<par_a1>.2s, v<par_b2>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a1>.4s, v<par_b1>.4s
    smlal v<par_diagonal0>.2d, v<par_a2>.2s, v<par_b1>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a2>.4s, v<par_b0>.4s
    smlal v<par_diagonal0>.2d, v<par_a3>.2s, v<par_b0>.2s
    ldr q<par_difference>, [sp, #1200] // @slothy:reads=[scratch_word150,scratch_word151]
    ext v<par_overlap>.16b, v<par_diagonal1>.16b, v<par_diagonal0>.16b, #8
    add v<par_combined>.2d, v<par_diagonal0>.2d, v<par_overlap>.2d
    zip1 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    str q<gauss>, [sp, #320] // @slothy:writes=[scratch_word40,scratch_word41]
    smull v<par_diagonal1>.2d, v<par_a0>.2s, v<parity_rot3>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a0>.4s, v<parity_rot3>.4s
    smlal v<par_diagonal1>.2d, v<par_a1>.2s, v<parity_rot2>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a1>.4s, v<parity_rot2>.4s
    smlal v<par_diagonal1>.2d, v<par_a2>.2s, v<parity_rot1>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a2>.4s, v<parity_rot1>.4s
    smlal v<par_diagonal1>.2d, v<par_a3>.2s, v<parity_rot0>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a3>.4s, v<parity_rot0>.4s
    ldr q<par_difference>, [sp, #1200] // @slothy:reads=[scratch_word150,scratch_word151]
    ext v<par_overlap>.16b, v<par_diagonal0>.16b, v<par_diagonal1>.16b, #8
    add v<par_combined>.2d, v<par_diagonal1>.2d, v<par_overlap>.2d
    zip2 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    str q<gauss>, [sp, #336] // @slothy:writes=[scratch_word42,scratch_word43]
    smull v<par_diagonal0>.2d, v<par_a0>.2s, v<par_b4>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a0>.4s, v<par_b3>.4s
    smlal v<par_diagonal0>.2d, v<par_a1>.2s, v<par_b3>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a1>.4s, v<par_b2>.4s
    smlal v<par_diagonal0>.2d, v<par_a2>.2s, v<par_b2>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a2>.4s, v<par_b1>.4s
    smlal v<par_diagonal0>.2d, v<par_a3>.2s, v<par_b1>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a3>.4s, v<par_b0>.4s
    smlal v<par_diagonal0>.2d, v<par_a4>.2s, v<par_b0>.2s
    ldr q<par_difference>, [sp, #1216] // @slothy:reads=[scratch_word152,scratch_word153]
    ext v<par_overlap>.16b, v<par_diagonal1>.16b, v<par_diagonal0>.16b, #8
    add v<par_combined>.2d, v<par_diagonal0>.2d, v<par_overlap>.2d
    zip1 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    str q<gauss>, [sp, #352] // @slothy:writes=[scratch_word44,scratch_word45]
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
    ldr q<par_difference>, [sp, #1216] // @slothy:reads=[scratch_word152,scratch_word153]
    ext v<par_overlap>.16b, v<par_diagonal0>.16b, v<par_diagonal1>.16b, #8
    add v<par_combined>.2d, v<par_diagonal1>.2d, v<par_overlap>.2d
    zip2 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    str q<gauss>, [sp, #368] // @slothy:writes=[scratch_word46,scratch_word47]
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
    ldr q<par_difference>, [sp, #1232] // @slothy:reads=[scratch_word154,scratch_word155]
    ext v<par_overlap>.16b, v<par_diagonal1>.16b, v<par_diagonal0>.16b, #8
    add v<par_combined>.2d, v<par_diagonal0>.2d, v<par_overlap>.2d
    zip1 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    str q<gauss>, [sp, #384] // @slothy:writes=[scratch_word48,scratch_word49]
    smull2 v<par_diagonal1>.2d, v<par_a0>.4s, v<parity_rot5>.4s
    smlal v<par_diagonal1>.2d, v<par_a1>.2s, v<parity_rot4>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a1>.4s, v<parity_rot4>.4s
    smlal v<par_diagonal1>.2d, v<par_a2>.2s, v<parity_rot3>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a2>.4s, v<parity_rot3>.4s
    smlal v<par_diagonal1>.2d, v<par_a3>.2s, v<parity_rot2>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a3>.4s, v<parity_rot2>.4s
    smlal v<par_diagonal1>.2d, v<par_a4>.2s, v<parity_rot1>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a4>.4s, v<parity_rot1>.4s
    smlal v<par_diagonal1>.2d, v<par_a5>.2s, v<parity_rot0>.2s
    ldr q<par_difference>, [sp, #1232] // @slothy:reads=[scratch_word154,scratch_word155]
    ext v<par_overlap>.16b, v<par_diagonal0>.16b, v<par_diagonal1>.16b, #8
    add v<par_combined>.2d, v<par_diagonal1>.2d, v<par_overlap>.2d
    zip2 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    str q<gauss>, [sp, #400] // @slothy:writes=[scratch_word50,scratch_word51]
    smull v<par_diagonal0>.2d, v<par_a1>.2s, v<par_b5>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a1>.4s, v<par_b4>.4s
    smlal v<par_diagonal0>.2d, v<par_a2>.2s, v<par_b4>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a2>.4s, v<par_b3>.4s
    smlal v<par_diagonal0>.2d, v<par_a3>.2s, v<par_b3>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a3>.4s, v<par_b2>.4s
    smlal v<par_diagonal0>.2d, v<par_a4>.2s, v<par_b2>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a4>.4s, v<par_b1>.4s
    smlal v<par_diagonal0>.2d, v<par_a5>.2s, v<par_b1>.2s
    ldr q<par_difference>, [sp, #1248] // @slothy:reads=[scratch_word156,scratch_word157]
    ext v<par_overlap>.16b, v<par_diagonal1>.16b, v<par_diagonal0>.16b, #8
    add v<par_combined>.2d, v<par_diagonal0>.2d, v<par_overlap>.2d
    zip1 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    str q<gauss>, [sp, #416] // @slothy:writes=[scratch_word52,scratch_word53]
    smull2 v<par_diagonal1>.2d, v<par_a1>.4s, v<parity_rot5>.4s
    smlal v<par_diagonal1>.2d, v<par_a2>.2s, v<parity_rot4>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a2>.4s, v<parity_rot4>.4s
    smlal v<par_diagonal1>.2d, v<par_a3>.2s, v<parity_rot3>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a3>.4s, v<parity_rot3>.4s
    smlal v<par_diagonal1>.2d, v<par_a4>.2s, v<parity_rot2>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a4>.4s, v<parity_rot2>.4s
    smlal v<par_diagonal1>.2d, v<par_a5>.2s, v<parity_rot1>.2s
    ldr q<par_difference>, [sp, #1248] // @slothy:reads=[scratch_word156,scratch_word157]
    ext v<par_overlap>.16b, v<par_diagonal0>.16b, v<par_diagonal1>.16b, #8
    add v<par_combined>.2d, v<par_diagonal1>.2d, v<par_overlap>.2d
    zip2 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    str q<gauss>, [sp, #432] // @slothy:writes=[scratch_word54,scratch_word55]
    smull v<par_diagonal0>.2d, v<par_a2>.2s, v<par_b5>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a2>.4s, v<par_b4>.4s
    smlal v<par_diagonal0>.2d, v<par_a3>.2s, v<par_b4>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a3>.4s, v<par_b3>.4s
    smlal v<par_diagonal0>.2d, v<par_a4>.2s, v<par_b3>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a4>.4s, v<par_b2>.4s
    smlal v<par_diagonal0>.2d, v<par_a5>.2s, v<par_b2>.2s
    ldr q<par_difference>, [sp, #1264] // @slothy:reads=[scratch_word158,scratch_word159]
    ext v<par_overlap>.16b, v<par_diagonal1>.16b, v<par_diagonal0>.16b, #8
    add v<par_combined>.2d, v<par_diagonal0>.2d, v<par_overlap>.2d
    zip1 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    str q<gauss>, [sp, #448] // @slothy:writes=[scratch_word56,scratch_word57]
    smull2 v<par_diagonal1>.2d, v<par_a2>.4s, v<parity_rot5>.4s
    smlal v<par_diagonal1>.2d, v<par_a3>.2s, v<parity_rot4>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a3>.4s, v<parity_rot4>.4s
    smlal v<par_diagonal1>.2d, v<par_a4>.2s, v<parity_rot3>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a4>.4s, v<parity_rot3>.4s
    smlal v<par_diagonal1>.2d, v<par_a5>.2s, v<parity_rot2>.2s
    ldr q<par_difference>, [sp, #1264] // @slothy:reads=[scratch_word158,scratch_word159]
    ext v<par_overlap>.16b, v<par_diagonal0>.16b, v<par_diagonal1>.16b, #8
    add v<par_combined>.2d, v<par_diagonal1>.2d, v<par_overlap>.2d
    zip2 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    str q<gauss>, [sp, #464] // @slothy:writes=[scratch_word58,scratch_word59]
    smull v<par_diagonal0>.2d, v<par_a3>.2s, v<par_b5>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a3>.4s, v<par_b4>.4s
    smlal v<par_diagonal0>.2d, v<par_a4>.2s, v<par_b4>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a4>.4s, v<par_b3>.4s
    smlal v<par_diagonal0>.2d, v<par_a5>.2s, v<par_b3>.2s
    ldr q<par_difference>, [sp, #1280] // @slothy:reads=[scratch_word160,scratch_word161]
    ext v<par_overlap>.16b, v<par_diagonal1>.16b, v<par_diagonal0>.16b, #8
    add v<par_combined>.2d, v<par_diagonal0>.2d, v<par_overlap>.2d
    zip1 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    str q<gauss>, [sp, #480] // @slothy:writes=[scratch_word60,scratch_word61]
    smull2 v<par_diagonal1>.2d, v<par_a3>.4s, v<parity_rot5>.4s
    smlal v<par_diagonal1>.2d, v<par_a4>.2s, v<parity_rot4>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a4>.4s, v<parity_rot4>.4s
    smlal v<par_diagonal1>.2d, v<par_a5>.2s, v<parity_rot3>.2s
    ldr q<par_difference>, [sp, #1280] // @slothy:reads=[scratch_word160,scratch_word161]
    ext v<par_overlap>.16b, v<par_diagonal0>.16b, v<par_diagonal1>.16b, #8
    add v<par_combined>.2d, v<par_diagonal1>.2d, v<par_overlap>.2d
    zip2 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    str q<gauss>, [sp, #496] // @slothy:writes=[scratch_word62,scratch_word63]
    smull v<par_diagonal0>.2d, v<par_a4>.2s, v<par_b5>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a4>.4s, v<par_b4>.4s
    smlal v<par_diagonal0>.2d, v<par_a5>.2s, v<par_b4>.2s
    ldr q<par_difference>, [sp, #1296] // @slothy:reads=[scratch_word162,scratch_word163]
    ext v<par_overlap>.16b, v<par_diagonal1>.16b, v<par_diagonal0>.16b, #8
    add v<par_combined>.2d, v<par_diagonal0>.2d, v<par_overlap>.2d
    zip1 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    str q<gauss>, [sp, #512] // @slothy:writes=[scratch_word64,scratch_word65]
    smull2 v<par_diagonal1>.2d, v<par_a4>.4s, v<parity_rot5>.4s
    smlal v<par_diagonal1>.2d, v<par_a5>.2s, v<parity_rot4>.2s
    ldr q<par_difference>, [sp, #1296] // @slothy:reads=[scratch_word162,scratch_word163]
    ext v<par_overlap>.16b, v<par_diagonal0>.16b, v<par_diagonal1>.16b, #8
    add v<par_combined>.2d, v<par_diagonal1>.2d, v<par_overlap>.2d
    zip2 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    str q<gauss>, [sp, #528] // @slothy:writes=[scratch_word66,scratch_word67]
    smull v<par_diagonal0>.2d, v<par_a5>.2s, v<par_b5>.2s
    ldr q<par_difference>, [sp, #1312] // @slothy:reads=[scratch_word164,scratch_word165]
    ext v<par_overlap>.16b, v<par_diagonal1>.16b, v<par_diagonal0>.16b, #8
    add v<par_combined>.2d, v<par_diagonal0>.2d, v<par_overlap>.2d
    zip1 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    str q<gauss>, [sp, #544] // @slothy:writes=[scratch_word68,scratch_word69]
    movi v<par_diagonal1>.16b, #0
    ldr q<par_difference>, [sp, #1312] // @slothy:reads=[scratch_word164,scratch_word165]
    ext v<par_overlap>.16b, v<par_diagonal0>.16b, v<par_diagonal1>.16b, #8
    add v<par_combined>.2d, v<par_diagonal1>.2d, v<par_overlap>.2d
    zip2 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    str q<gauss>, [sp, #560] // @slothy:writes=[scratch_word70,scratch_word71]
slothy_zone2_end:

// Carry the signed real product after adding the common Gauss term.
slothy_zone3_begin:
    movi v<poly_zero>.16b, #0
    ldr q<par_a0>, [sp, #576] // @slothy:reads=[scratch_word72,scratch_word73]
    ldr q<par_a1>, [sp, #592] // @slothy:reads=[scratch_word74,scratch_word75]
    ldr q<par_a2>, [sp, #608] // @slothy:reads=[scratch_word76,scratch_word77]
    ldr q<par_a3>, [sp, #624] // @slothy:reads=[scratch_word78,scratch_word79]
    ldr q<par_a4>, [sp, #640] // @slothy:reads=[scratch_word80,scratch_word81]
    ldr q<par_a5>, [sp, #656] // @slothy:reads=[scratch_word82,scratch_word83]
    zip1 v<par_a5>.2d, v<par_a5>.2d, v<poly_zero>.2d
    ldr q<par_b0>, [sp, #864] // @slothy:reads=[scratch_word108,scratch_word109]
    ldr q<par_b1>, [sp, #880] // @slothy:reads=[scratch_word110,scratch_word111]
    ldr q<par_b2>, [sp, #896] // @slothy:reads=[scratch_word112,scratch_word113]
    ldr q<par_b3>, [sp, #912] // @slothy:reads=[scratch_word114,scratch_word115]
    ldr q<par_b4>, [sp, #928] // @slothy:reads=[scratch_word116,scratch_word117]
    ldr q<par_b5>, [sp, #944] // @slothy:reads=[scratch_word118,scratch_word119]
    zip1 v<par_b5>.2d, v<par_b5>.2d, v<poly_zero>.2d
    uzp1 v<par_even>.4s, v<par_a0>.4s, v<par_a1>.4s
    uzp2 v<par_odd>.4s, v<par_a0>.4s, v<par_a1>.4s
    sub v<par_delta0_0>.4s, v<par_even>.4s, v<par_odd>.4s
    uzp1 v<par_even>.4s, v<par_a2>.4s, v<par_a3>.4s
    uzp2 v<par_odd>.4s, v<par_a2>.4s, v<par_a3>.4s
    sub v<par_delta0_1>.4s, v<par_even>.4s, v<par_odd>.4s
    uzp1 v<par_even>.4s, v<par_a4>.4s, v<par_a5>.4s
    uzp2 v<par_odd>.4s, v<par_a4>.4s, v<par_a5>.4s
    sub v<par_delta0_2>.4s, v<par_even>.4s, v<par_odd>.4s
    uzp1 v<par_even>.4s, v<par_b0>.4s, v<par_b1>.4s
    uzp2 v<par_odd>.4s, v<par_b0>.4s, v<par_b1>.4s
    sub v<par_delta1_0>.4s, v<par_even>.4s, v<par_odd>.4s
    uzp1 v<par_even>.4s, v<par_b2>.4s, v<par_b3>.4s
    uzp2 v<par_odd>.4s, v<par_b2>.4s, v<par_b3>.4s
    sub v<par_delta1_1>.4s, v<par_even>.4s, v<par_odd>.4s
    uzp1 v<par_even>.4s, v<par_b4>.4s, v<par_b5>.4s
    uzp2 v<par_odd>.4s, v<par_b4>.4s, v<par_b5>.4s
    sub v<par_delta1_2>.4s, v<par_even>.4s, v<par_odd>.4s
    ext v<parity_delta_first>.16b, v<poly_zero>.16b, v<par_delta0_0>.16b, #12
    ext v<parity_delta_shift0>.16b, v<par_delta0_0>.16b, v<par_delta0_1>.16b, #4
    ext v<parity_delta_shift1>.16b, v<par_delta0_1>.16b, v<par_delta0_2>.16b, #4
    ext v<parity_delta_shift2>.16b, v<par_delta0_2>.16b, v<poly_zero>.16b, #4
    smull v<par_difference>.2d, v<par_delta0_0>.2s, v<par_delta1_0>.s[0]
    smlal v<par_difference>.2d, v<parity_delta_first>.2s, v<par_delta1_0>.s[1]
    str q<par_difference>, [sp, #1152] // @slothy:writes=[scratch_word144,scratch_word145]
    smull2 v<par_difference>.2d, v<par_delta0_0>.4s, v<par_delta1_0>.s[0]
    smlal v<par_difference>.2d, v<parity_delta_shift0>.2s, v<par_delta1_0>.s[1]
    smlal v<par_difference>.2d, v<par_delta0_0>.2s, v<par_delta1_0>.s[2]
    smlal v<par_difference>.2d, v<parity_delta_first>.2s, v<par_delta1_0>.s[3]
    str q<par_difference>, [sp, #1168] // @slothy:writes=[scratch_word146,scratch_word147]
    smull v<par_difference>.2d, v<par_delta0_1>.2s, v<par_delta1_0>.s[0]
    smlal2 v<par_difference>.2d, v<parity_delta_shift0>.4s, v<par_delta1_0>.s[1]
    smlal2 v<par_difference>.2d, v<par_delta0_0>.4s, v<par_delta1_0>.s[2]
    smlal v<par_difference>.2d, v<parity_delta_shift0>.2s, v<par_delta1_0>.s[3]
    smlal v<par_difference>.2d, v<par_delta0_0>.2s, v<par_delta1_1>.s[0]
    smlal v<par_difference>.2d, v<parity_delta_first>.2s, v<par_delta1_1>.s[1]
    str q<par_difference>, [sp, #1184] // @slothy:writes=[scratch_word148,scratch_word149]
    smull2 v<par_difference>.2d, v<par_delta0_1>.4s, v<par_delta1_0>.s[0]
    smlal v<par_difference>.2d, v<parity_delta_shift1>.2s, v<par_delta1_0>.s[1]
    smlal v<par_difference>.2d, v<par_delta0_1>.2s, v<par_delta1_0>.s[2]
    smlal2 v<par_difference>.2d, v<parity_delta_shift0>.4s, v<par_delta1_0>.s[3]
    smlal2 v<par_difference>.2d, v<par_delta0_0>.4s, v<par_delta1_1>.s[0]
    smlal v<par_difference>.2d, v<parity_delta_shift0>.2s, v<par_delta1_1>.s[1]
    smlal v<par_difference>.2d, v<par_delta0_0>.2s, v<par_delta1_1>.s[2]
    smlal v<par_difference>.2d, v<parity_delta_first>.2s, v<par_delta1_1>.s[3]
    str q<par_difference>, [sp, #1200] // @slothy:writes=[scratch_word150,scratch_word151]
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
    str q<par_difference>, [sp, #1216] // @slothy:writes=[scratch_word152,scratch_word153]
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
    str q<par_difference>, [sp, #1232] // @slothy:writes=[scratch_word154,scratch_word155]
    smull2 v<par_difference>.2d, v<par_delta0_2>.4s, v<par_delta1_0>.s[2]
    smlal v<par_difference>.2d, v<parity_delta_shift2>.2s, v<par_delta1_0>.s[3]
    smlal v<par_difference>.2d, v<par_delta0_2>.2s, v<par_delta1_1>.s[0]
    smlal2 v<par_difference>.2d, v<parity_delta_shift1>.4s, v<par_delta1_1>.s[1]
    smlal2 v<par_difference>.2d, v<par_delta0_1>.4s, v<par_delta1_1>.s[2]
    smlal v<par_difference>.2d, v<parity_delta_shift1>.2s, v<par_delta1_1>.s[3]
    smlal v<par_difference>.2d, v<par_delta0_1>.2s, v<par_delta1_2>.s[0]
    smlal2 v<par_difference>.2d, v<parity_delta_shift0>.4s, v<par_delta1_2>.s[1]
    smlal2 v<par_difference>.2d, v<par_delta0_0>.4s, v<par_delta1_2>.s[2]
    str q<par_difference>, [sp, #1248] // @slothy:writes=[scratch_word156,scratch_word157]
    smull2 v<par_difference>.2d, v<par_delta0_2>.4s, v<par_delta1_1>.s[0]
    smlal v<par_difference>.2d, v<parity_delta_shift2>.2s, v<par_delta1_1>.s[1]
    smlal v<par_difference>.2d, v<par_delta0_2>.2s, v<par_delta1_1>.s[2]
    smlal2 v<par_difference>.2d, v<parity_delta_shift1>.4s, v<par_delta1_1>.s[3]
    smlal2 v<par_difference>.2d, v<par_delta0_1>.4s, v<par_delta1_2>.s[0]
    smlal v<par_difference>.2d, v<parity_delta_shift1>.2s, v<par_delta1_2>.s[1]
    smlal v<par_difference>.2d, v<par_delta0_1>.2s, v<par_delta1_2>.s[2]
    str q<par_difference>, [sp, #1264] // @slothy:writes=[scratch_word158,scratch_word159]
    smull2 v<par_difference>.2d, v<par_delta0_2>.4s, v<par_delta1_1>.s[2]
    smlal v<par_difference>.2d, v<parity_delta_shift2>.2s, v<par_delta1_1>.s[3]
    smlal v<par_difference>.2d, v<par_delta0_2>.2s, v<par_delta1_2>.s[0]
    smlal2 v<par_difference>.2d, v<parity_delta_shift1>.4s, v<par_delta1_2>.s[1]
    smlal2 v<par_difference>.2d, v<par_delta0_1>.4s, v<par_delta1_2>.s[2]
    str q<par_difference>, [sp, #1280] // @slothy:writes=[scratch_word160,scratch_word161]
    smull2 v<par_difference>.2d, v<par_delta0_2>.4s, v<par_delta1_2>.s[0]
    smlal v<par_difference>.2d, v<parity_delta_shift2>.2s, v<par_delta1_2>.s[1]
    smlal v<par_difference>.2d, v<par_delta0_2>.2s, v<par_delta1_2>.s[2]
    str q<par_difference>, [sp, #1296] // @slothy:writes=[scratch_word162,scratch_word163]
    smull2 v<par_difference>.2d, v<par_delta0_2>.4s, v<par_delta1_2>.s[2]
    str q<par_difference>, [sp, #1312] // @slothy:writes=[scratch_word164,scratch_word165]
    ext v<parity_rot0>.16b, v<par_b0>.16b, v<par_b0>.16b, #8
    ext v<parity_rot1>.16b, v<par_b1>.16b, v<par_b1>.16b, #8
    ext v<parity_rot2>.16b, v<par_b2>.16b, v<par_b2>.16b, #8
    ext v<parity_rot3>.16b, v<par_b3>.16b, v<par_b3>.16b, #8
    ext v<parity_rot4>.16b, v<par_b4>.16b, v<par_b4>.16b, #8
    ext v<parity_rot5>.16b, v<par_b5>.16b, v<par_b5>.16b, #8
    mov x<carry>, #0
    smull v<par_diagonal0>.2d, v<par_a0>.2s, v<par_b0>.2s
    ldr q<par_difference>, [sp, #1152] // @slothy:reads=[scratch_word144,scratch_word145]
    ext v<par_overlap>.16b, v<poly_zero>.16b, v<par_diagonal0>.16b, #8
    add v<par_combined>.2d, v<par_diagonal0>.2d, v<par_overlap>.2d
    zip1 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    ldr q<common>, [sp, #224] // @slothy:reads=[scratch_word28,scratch_word29]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<even>, v<gauss>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<gauss>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    mov x<partial>, x<chunk>
    smull v<par_diagonal1>.2d, v<par_a0>.2s, v<parity_rot0>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a0>.4s, v<parity_rot0>.4s
    ldr q<par_difference>, [sp, #1152] // @slothy:reads=[scratch_word144,scratch_word145]
    ext v<par_overlap>.16b, v<par_diagonal0>.16b, v<par_diagonal1>.16b, #8
    add v<par_combined>.2d, v<par_diagonal1>.2d, v<par_overlap>.2d
    zip2 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    ldr q<common>, [sp, #240] // @slothy:reads=[scratch_word30,scratch_word31]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<even>, v<gauss>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<gauss>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #58
    str x<partial>, [sp, #64] // @slothy:writes=[scratch_word8]
    lsr x<partial>, x<chunk>, #6
    smull v<par_diagonal0>.2d, v<par_a0>.2s, v<par_b1>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a0>.4s, v<par_b0>.4s
    smlal v<par_diagonal0>.2d, v<par_a1>.2s, v<par_b0>.2s
    ldr q<par_difference>, [sp, #1168] // @slothy:reads=[scratch_word146,scratch_word147]
    ext v<par_overlap>.16b, v<par_diagonal1>.16b, v<par_diagonal0>.16b, #8
    add v<par_combined>.2d, v<par_diagonal0>.2d, v<par_overlap>.2d
    zip1 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    ldr q<common>, [sp, #256] // @slothy:reads=[scratch_word32,scratch_word33]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<even>, v<gauss>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<gauss>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #52
    str x<partial>, [sp, #72] // @slothy:writes=[scratch_word9]
    lsr x<partial>, x<chunk>, #12
    smull v<par_diagonal1>.2d, v<par_a0>.2s, v<parity_rot1>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a0>.4s, v<parity_rot1>.4s
    smlal v<par_diagonal1>.2d, v<par_a1>.2s, v<parity_rot0>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a1>.4s, v<parity_rot0>.4s
    ldr q<par_difference>, [sp, #1168] // @slothy:reads=[scratch_word146,scratch_word147]
    ext v<par_overlap>.16b, v<par_diagonal0>.16b, v<par_diagonal1>.16b, #8
    add v<par_combined>.2d, v<par_diagonal1>.2d, v<par_overlap>.2d
    zip2 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    ldr q<common>, [sp, #272] // @slothy:reads=[scratch_word34,scratch_word35]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<even>, v<gauss>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<gauss>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #46
    str x<partial>, [sp, #80] // @slothy:writes=[scratch_word10]
    lsr x<partial>, x<chunk>, #18
    smull v<par_diagonal0>.2d, v<par_a0>.2s, v<par_b2>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a0>.4s, v<par_b1>.4s
    smlal v<par_diagonal0>.2d, v<par_a1>.2s, v<par_b1>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a1>.4s, v<par_b0>.4s
    smlal v<par_diagonal0>.2d, v<par_a2>.2s, v<par_b0>.2s
    ldr q<par_difference>, [sp, #1184] // @slothy:reads=[scratch_word148,scratch_word149]
    ext v<par_overlap>.16b, v<par_diagonal1>.16b, v<par_diagonal0>.16b, #8
    add v<par_combined>.2d, v<par_diagonal0>.2d, v<par_overlap>.2d
    zip1 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    ldr q<common>, [sp, #288] // @slothy:reads=[scratch_word36,scratch_word37]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<even>, v<gauss>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<gauss>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #40
    str x<partial>, [sp, #88] // @slothy:writes=[scratch_word11]
    lsr x<partial>, x<chunk>, #24
    smull v<par_diagonal1>.2d, v<par_a0>.2s, v<parity_rot2>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a0>.4s, v<parity_rot2>.4s
    smlal v<par_diagonal1>.2d, v<par_a1>.2s, v<parity_rot1>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a1>.4s, v<parity_rot1>.4s
    smlal v<par_diagonal1>.2d, v<par_a2>.2s, v<parity_rot0>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a2>.4s, v<parity_rot0>.4s
    ldr q<par_difference>, [sp, #1184] // @slothy:reads=[scratch_word148,scratch_word149]
    ext v<par_overlap>.16b, v<par_diagonal0>.16b, v<par_diagonal1>.16b, #8
    add v<par_combined>.2d, v<par_diagonal1>.2d, v<par_overlap>.2d
    zip2 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    ldr q<common>, [sp, #304] // @slothy:reads=[scratch_word38,scratch_word39]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<even>, v<gauss>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<gauss>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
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
    ldr q<par_difference>, [sp, #1200] // @slothy:reads=[scratch_word150,scratch_word151]
    ext v<par_overlap>.16b, v<par_diagonal1>.16b, v<par_diagonal0>.16b, #8
    add v<par_combined>.2d, v<par_diagonal0>.2d, v<par_overlap>.2d
    zip1 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    ldr q<common>, [sp, #320] // @slothy:reads=[scratch_word40,scratch_word41]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<even>, v<gauss>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<gauss>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #28
    str x<partial>, [sp, #104] // @slothy:writes=[scratch_word13]
    lsr x<partial>, x<chunk>, #36
    smull v<par_diagonal1>.2d, v<par_a0>.2s, v<parity_rot3>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a0>.4s, v<parity_rot3>.4s
    smlal v<par_diagonal1>.2d, v<par_a1>.2s, v<parity_rot2>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a1>.4s, v<parity_rot2>.4s
    smlal v<par_diagonal1>.2d, v<par_a2>.2s, v<parity_rot1>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a2>.4s, v<parity_rot1>.4s
    smlal v<par_diagonal1>.2d, v<par_a3>.2s, v<parity_rot0>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a3>.4s, v<parity_rot0>.4s
    ldr q<par_difference>, [sp, #1200] // @slothy:reads=[scratch_word150,scratch_word151]
    ext v<par_overlap>.16b, v<par_diagonal0>.16b, v<par_diagonal1>.16b, #8
    add v<par_combined>.2d, v<par_diagonal1>.2d, v<par_overlap>.2d
    zip2 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    ldr q<common>, [sp, #336] // @slothy:reads=[scratch_word42,scratch_word43]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<even>, v<gauss>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<gauss>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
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
    ldr q<par_difference>, [sp, #1216] // @slothy:reads=[scratch_word152,scratch_word153]
    ext v<par_overlap>.16b, v<par_diagonal1>.16b, v<par_diagonal0>.16b, #8
    add v<par_combined>.2d, v<par_diagonal0>.2d, v<par_overlap>.2d
    zip1 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    ldr q<common>, [sp, #352] // @slothy:reads=[scratch_word44,scratch_word45]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<even>, v<gauss>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<gauss>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #16
    str x<partial>, [sp, #120] // @slothy:writes=[scratch_word15]
    lsr x<partial>, x<chunk>, #48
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
    ldr q<par_difference>, [sp, #1216] // @slothy:reads=[scratch_word152,scratch_word153]
    ext v<par_overlap>.16b, v<par_diagonal0>.16b, v<par_diagonal1>.16b, #8
    add v<par_combined>.2d, v<par_diagonal1>.2d, v<par_overlap>.2d
    zip2 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    ldr q<common>, [sp, #368] // @slothy:reads=[scratch_word46,scratch_word47]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<even>, v<gauss>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<gauss>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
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
    ldr q<par_difference>, [sp, #1232] // @slothy:reads=[scratch_word154,scratch_word155]
    ext v<par_overlap>.16b, v<par_diagonal1>.16b, v<par_diagonal0>.16b, #8
    add v<par_combined>.2d, v<par_diagonal0>.2d, v<par_overlap>.2d
    zip1 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    ldr q<common>, [sp, #384] // @slothy:reads=[scratch_word48,scratch_word49]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<even>, v<gauss>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<gauss>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #4
    smull2 v<par_diagonal1>.2d, v<par_a0>.4s, v<parity_rot5>.4s
    smlal v<par_diagonal1>.2d, v<par_a1>.2s, v<parity_rot4>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a1>.4s, v<parity_rot4>.4s
    smlal v<par_diagonal1>.2d, v<par_a2>.2s, v<parity_rot3>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a2>.4s, v<parity_rot3>.4s
    smlal v<par_diagonal1>.2d, v<par_a3>.2s, v<parity_rot2>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a3>.4s, v<parity_rot2>.4s
    smlal v<par_diagonal1>.2d, v<par_a4>.2s, v<parity_rot1>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a4>.4s, v<parity_rot1>.4s
    smlal v<par_diagonal1>.2d, v<par_a5>.2s, v<parity_rot0>.2s
    ldr q<par_difference>, [sp, #1232] // @slothy:reads=[scratch_word154,scratch_word155]
    ext v<par_overlap>.16b, v<par_diagonal0>.16b, v<par_diagonal1>.16b, #8
    add v<par_combined>.2d, v<par_diagonal1>.2d, v<par_overlap>.2d
    zip2 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    ldr q<common>, [sp, #400] // @slothy:reads=[scratch_word50,scratch_word51]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<even>, v<gauss>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<gauss>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #62
    str x<partial>, [sp, #136] // @slothy:writes=[scratch_word17]
    lsr x<partial>, x<chunk>, #2
    smull v<par_diagonal0>.2d, v<par_a1>.2s, v<par_b5>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a1>.4s, v<par_b4>.4s
    smlal v<par_diagonal0>.2d, v<par_a2>.2s, v<par_b4>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a2>.4s, v<par_b3>.4s
    smlal v<par_diagonal0>.2d, v<par_a3>.2s, v<par_b3>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a3>.4s, v<par_b2>.4s
    smlal v<par_diagonal0>.2d, v<par_a4>.2s, v<par_b2>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a4>.4s, v<par_b1>.4s
    smlal v<par_diagonal0>.2d, v<par_a5>.2s, v<par_b1>.2s
    ldr q<par_difference>, [sp, #1248] // @slothy:reads=[scratch_word156,scratch_word157]
    ext v<par_overlap>.16b, v<par_diagonal1>.16b, v<par_diagonal0>.16b, #8
    add v<par_combined>.2d, v<par_diagonal0>.2d, v<par_overlap>.2d
    zip1 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    ldr q<common>, [sp, #416] // @slothy:reads=[scratch_word52,scratch_word53]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<even>, v<gauss>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<gauss>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #56
    str x<partial>, [sp, #144] // @slothy:writes=[scratch_word18]
    lsr x<partial>, x<chunk>, #8
    smull2 v<par_diagonal1>.2d, v<par_a1>.4s, v<parity_rot5>.4s
    smlal v<par_diagonal1>.2d, v<par_a2>.2s, v<parity_rot4>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a2>.4s, v<parity_rot4>.4s
    smlal v<par_diagonal1>.2d, v<par_a3>.2s, v<parity_rot3>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a3>.4s, v<parity_rot3>.4s
    smlal v<par_diagonal1>.2d, v<par_a4>.2s, v<parity_rot2>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a4>.4s, v<parity_rot2>.4s
    smlal v<par_diagonal1>.2d, v<par_a5>.2s, v<parity_rot1>.2s
    ldr q<par_difference>, [sp, #1248] // @slothy:reads=[scratch_word156,scratch_word157]
    ext v<par_overlap>.16b, v<par_diagonal0>.16b, v<par_diagonal1>.16b, #8
    add v<par_combined>.2d, v<par_diagonal1>.2d, v<par_overlap>.2d
    zip2 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    ldr q<common>, [sp, #432] // @slothy:reads=[scratch_word54,scratch_word55]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<even>, v<gauss>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<gauss>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #50
    str x<partial>, [sp, #152] // @slothy:writes=[scratch_word19]
    lsr x<partial>, x<chunk>, #14
    smull v<par_diagonal0>.2d, v<par_a2>.2s, v<par_b5>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a2>.4s, v<par_b4>.4s
    smlal v<par_diagonal0>.2d, v<par_a3>.2s, v<par_b4>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a3>.4s, v<par_b3>.4s
    smlal v<par_diagonal0>.2d, v<par_a4>.2s, v<par_b3>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a4>.4s, v<par_b2>.4s
    smlal v<par_diagonal0>.2d, v<par_a5>.2s, v<par_b2>.2s
    ldr q<par_difference>, [sp, #1264] // @slothy:reads=[scratch_word158,scratch_word159]
    ext v<par_overlap>.16b, v<par_diagonal1>.16b, v<par_diagonal0>.16b, #8
    add v<par_combined>.2d, v<par_diagonal0>.2d, v<par_overlap>.2d
    zip1 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    ldr q<common>, [sp, #448] // @slothy:reads=[scratch_word56,scratch_word57]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<even>, v<gauss>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<gauss>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #44
    str x<partial>, [sp, #160] // @slothy:writes=[scratch_word20]
    lsr x<partial>, x<chunk>, #20
    smull2 v<par_diagonal1>.2d, v<par_a2>.4s, v<parity_rot5>.4s
    smlal v<par_diagonal1>.2d, v<par_a3>.2s, v<parity_rot4>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a3>.4s, v<parity_rot4>.4s
    smlal v<par_diagonal1>.2d, v<par_a4>.2s, v<parity_rot3>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a4>.4s, v<parity_rot3>.4s
    smlal v<par_diagonal1>.2d, v<par_a5>.2s, v<parity_rot2>.2s
    ldr q<par_difference>, [sp, #1264] // @slothy:reads=[scratch_word158,scratch_word159]
    ext v<par_overlap>.16b, v<par_diagonal0>.16b, v<par_diagonal1>.16b, #8
    add v<par_combined>.2d, v<par_diagonal1>.2d, v<par_overlap>.2d
    zip2 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    ldr q<common>, [sp, #464] // @slothy:reads=[scratch_word58,scratch_word59]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<even>, v<gauss>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<gauss>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #38
    str x<partial>, [sp, #168] // @slothy:writes=[scratch_word21]
    lsr x<partial>, x<chunk>, #26
    smull v<par_diagonal0>.2d, v<par_a3>.2s, v<par_b5>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a3>.4s, v<par_b4>.4s
    smlal v<par_diagonal0>.2d, v<par_a4>.2s, v<par_b4>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a4>.4s, v<par_b3>.4s
    smlal v<par_diagonal0>.2d, v<par_a5>.2s, v<par_b3>.2s
    ldr q<par_difference>, [sp, #1280] // @slothy:reads=[scratch_word160,scratch_word161]
    ext v<par_overlap>.16b, v<par_diagonal1>.16b, v<par_diagonal0>.16b, #8
    add v<par_combined>.2d, v<par_diagonal0>.2d, v<par_overlap>.2d
    zip1 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    ldr q<common>, [sp, #480] // @slothy:reads=[scratch_word60,scratch_word61]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<even>, v<gauss>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<gauss>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #32
    str x<partial>, [sp, #176] // @slothy:writes=[scratch_word22]
    lsr x<partial>, x<chunk>, #32
    smull2 v<par_diagonal1>.2d, v<par_a3>.4s, v<parity_rot5>.4s
    smlal v<par_diagonal1>.2d, v<par_a4>.2s, v<parity_rot4>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a4>.4s, v<parity_rot4>.4s
    smlal v<par_diagonal1>.2d, v<par_a5>.2s, v<parity_rot3>.2s
    ldr q<par_difference>, [sp, #1280] // @slothy:reads=[scratch_word160,scratch_word161]
    ext v<par_overlap>.16b, v<par_diagonal0>.16b, v<par_diagonal1>.16b, #8
    add v<par_combined>.2d, v<par_diagonal1>.2d, v<par_overlap>.2d
    zip2 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    ldr q<common>, [sp, #496] // @slothy:reads=[scratch_word62,scratch_word63]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<even>, v<gauss>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<gauss>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #26
    str x<partial>, [sp, #184] // @slothy:writes=[scratch_word23]
    lsr x<partial>, x<chunk>, #38
    smull v<par_diagonal0>.2d, v<par_a4>.2s, v<par_b5>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a4>.4s, v<par_b4>.4s
    smlal v<par_diagonal0>.2d, v<par_a5>.2s, v<par_b4>.2s
    ldr q<par_difference>, [sp, #1296] // @slothy:reads=[scratch_word162,scratch_word163]
    ext v<par_overlap>.16b, v<par_diagonal1>.16b, v<par_diagonal0>.16b, #8
    add v<par_combined>.2d, v<par_diagonal0>.2d, v<par_overlap>.2d
    zip1 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    ldr q<common>, [sp, #512] // @slothy:reads=[scratch_word64,scratch_word65]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<even>, v<gauss>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<gauss>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #20
    str x<partial>, [sp, #192] // @slothy:writes=[scratch_word24]
    lsr x<partial>, x<chunk>, #44
    smull2 v<par_diagonal1>.2d, v<par_a4>.4s, v<parity_rot5>.4s
    smlal v<par_diagonal1>.2d, v<par_a5>.2s, v<parity_rot4>.2s
    ldr q<par_difference>, [sp, #1296] // @slothy:reads=[scratch_word162,scratch_word163]
    ext v<par_overlap>.16b, v<par_diagonal0>.16b, v<par_diagonal1>.16b, #8
    add v<par_combined>.2d, v<par_diagonal1>.2d, v<par_overlap>.2d
    zip2 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    ldr q<common>, [sp, #528] // @slothy:reads=[scratch_word66,scratch_word67]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<even>, v<gauss>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<gauss>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #14
    str x<partial>, [sp, #200] // @slothy:writes=[scratch_word25]
    lsr x<partial>, x<chunk>, #50
    smull v<par_diagonal0>.2d, v<par_a5>.2s, v<par_b5>.2s
    ldr q<par_difference>, [sp, #1312] // @slothy:reads=[scratch_word164,scratch_word165]
    ext v<par_overlap>.16b, v<par_diagonal1>.16b, v<par_diagonal0>.16b, #8
    add v<par_combined>.2d, v<par_diagonal0>.2d, v<par_overlap>.2d
    zip1 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    ldr q<common>, [sp, #544] // @slothy:reads=[scratch_word68,scratch_word69]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<even>, v<gauss>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<gauss>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #8
    str x<partial>, [sp, #208] // @slothy:writes=[scratch_word26]
    lsr x<partial>, x<chunk>, #56
    movi v<par_diagonal1>.16b, #0
    ldr q<par_difference>, [sp, #1312] // @slothy:reads=[scratch_word164,scratch_word165]
    ext v<par_overlap>.16b, v<par_diagonal0>.16b, v<par_diagonal1>.16b, #8
    add v<par_combined>.2d, v<par_diagonal1>.2d, v<par_overlap>.2d
    zip2 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    ldr q<common>, [sp, #560] // @slothy:reads=[scratch_word70,scratch_word71]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<even>, v<gauss>.d[0]
    add x<even>, x<even>, x<carry>
    orr x<partial>, x<partial>, x<even>, lsl #2
    str x<partial>, [sp, #216] // @slothy:writes=[scratch_word27]
slothy_zone3_end:

// Reduce the signed real product and correct its sign without branches.
slothy_zone4_begin:
    movz x3, #317
    ldr x<low_digit>, [sp, #64] // @slothy:reads=[scratch_word8]
    ldr x<top_digit>, [sp, #136] // @slothy:reads=[scratch_word17]
    mul x4, x<low_digit>, x3
    adds x<top_digit>, x<top_digit>, x4, lsl #52
    str x<top_digit>, [sp, #136] // @slothy:writes=[scratch_word17]
    orr x3, x3, x3, lsl #32
    dup v<factor>.2d, x3
    ldr q<digits>, [sp, #64] // @slothy:reads=[scratch_word8,scratch_word9]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair0>.2d, v<bottom>.2d, #52
    ushr v<high_pair0>.2d, v<bottom>.2d, #12
    shl v<top>.2d, v<top>.2d, #20
    add v<high_pair0>.2d, v<high_pair0>.2d, v<top>.2d
    ldr q<digits>, [sp, #80] // @slothy:reads=[scratch_word10,scratch_word11]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair1>.2d, v<bottom>.2d, #52
    ushr v<high_pair1>.2d, v<bottom>.2d, #12
    shl v<top>.2d, v<top>.2d, #20
    add v<high_pair1>.2d, v<high_pair1>.2d, v<top>.2d
    ldr q<digits>, [sp, #96] // @slothy:reads=[scratch_word12,scratch_word13]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair2>.2d, v<bottom>.2d, #52
    ushr v<high_pair2>.2d, v<bottom>.2d, #12
    shl v<top>.2d, v<top>.2d, #20
    add v<high_pair2>.2d, v<high_pair2>.2d, v<top>.2d
    ldr q<digits>, [sp, #112] // @slothy:reads=[scratch_word14,scratch_word15]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair3>.2d, v<bottom>.2d, #52
    ushr v<high_pair3>.2d, v<bottom>.2d, #12
    shl v<top>.2d, v<top>.2d, #20
    add v<high_pair3>.2d, v<high_pair3>.2d, v<top>.2d
    ldr q<digits>, [sp, #128] // @slothy:reads=[scratch_word16,scratch_word17]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair4>.2d, v<bottom>.2d, #52
    ushr v<high_pair4>.2d, v<bottom>.2d, #12
    shl v<top>.2d, v<top>.2d, #20
    add v<high_pair4>.2d, v<high_pair4>.2d, v<top>.2d
    umov x4, v<low_pair0>.d[1]
    ldr x<high_0>, [sp, #144] // @slothy:reads=[scratch_word18]
    adcs x<high_0>, x<high_0>, x4
    umov x4, v<low_pair1>.d[0]
    ldr x<high_1>, [sp, #152] // @slothy:reads=[scratch_word19]
    adcs x<high_1>, x<high_1>, x4
    umov x4, v<low_pair1>.d[1]
    ldr x<high_2>, [sp, #160] // @slothy:reads=[scratch_word20]
    adcs x<high_2>, x<high_2>, x4
    umov x4, v<low_pair2>.d[0]
    ldr x<high_3>, [sp, #168] // @slothy:reads=[scratch_word21]
    adcs x<high_3>, x<high_3>, x4
    umov x4, v<low_pair2>.d[1]
    ldr x<high_4>, [sp, #176] // @slothy:reads=[scratch_word22]
    adcs x<high_4>, x<high_4>, x4
    umov x4, v<low_pair3>.d[0]
    ldr x<high_5>, [sp, #184] // @slothy:reads=[scratch_word23]
    adcs x<high_5>, x<high_5>, x4
    umov x4, v<low_pair3>.d[1]
    ldr x<high_6>, [sp, #192] // @slothy:reads=[scratch_word24]
    adcs x<high_6>, x<high_6>, x4
    umov x4, v<low_pair4>.d[0]
    ldr x<high_7>, [sp, #200] // @slothy:reads=[scratch_word25]
    adcs x<high_7>, x<high_7>, x4
    umov x4, v<low_pair4>.d[1]
    ldr x<high_8>, [sp, #208] // @slothy:reads=[scratch_word26]
    adcs x<high_8>, x<high_8>, x4
    ldr x<high_9>, [sp, #216] // @slothy:reads=[scratch_word27]
    adc x<high_9>, x<high_9>, xzr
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
    adc x<high_9>, x<high_9>, x4
    and x3, x<high_0>, x<high_1>
    and x3, x3, x<high_2>
    and x3, x3, x<high_3>
    and x3, x3, x<high_4>
    and x3, x3, x<high_5>
    and x3, x3, x<high_6>
    and x3, x3, x<high_7>
    and x3, x3, x<high_8>
    adds x3, x3, #1
    adc x4, x<high_9>, xzr
    movz x<modulus_top>, #5072, lsl #48
    subs x4, x4, x<modulus_top>
    cset x4, cs
    asr x3, x<high_9>, #63
    orr x4, x4, x3
    msub x<high_9>, x4, x<modulus_top>, x<high_9>
    adds x<high_0>, x<high_0>, x4
    str x<high_0>, [x0, #0] // @slothy:writes=[field_buffers]
    adcs x<high_1>, x<high_1>, x3
    str x<high_1>, [x0, #8] // @slothy:writes=[field_buffers]
    adcs x<high_2>, x<high_2>, x3
    str x<high_2>, [x0, #16] // @slothy:writes=[field_buffers]
    adcs x<high_3>, x<high_3>, x3
    str x<high_3>, [x0, #24] // @slothy:writes=[field_buffers]
    adcs x<high_4>, x<high_4>, x3
    str x<high_4>, [x0, #32] // @slothy:writes=[field_buffers]
    adcs x<high_5>, x<high_5>, x3
    str x<high_5>, [x0, #40] // @slothy:writes=[field_buffers]
    adcs x<high_6>, x<high_6>, x3
    str x<high_6>, [x0, #48] // @slothy:writes=[field_buffers]
    adcs x<high_7>, x<high_7>, x3
    str x<high_7>, [x0, #56] // @slothy:writes=[field_buffers]
    adcs x<high_8>, x<high_8>, x3
    str x<high_8>, [x0, #64] // @slothy:writes=[field_buffers]
    adc x<high_9>, x<high_9>, x3
    str x<high_9>, [x0, #72] // @slothy:writes=[field_buffers]
slothy_zone4_end:

// Carry the nonnegative imaginary Gauss product after adding the shared term.
slothy_zone5_begin:
    movi v<poly_zero>.16b, #0
    ldr q<par_a0>, [sp, #672] // @slothy:reads=[scratch_word84,scratch_word85]
    ldr q<par_a1>, [sp, #688] // @slothy:reads=[scratch_word86,scratch_word87]
    ldr q<par_a2>, [sp, #704] // @slothy:reads=[scratch_word88,scratch_word89]
    ldr q<par_a3>, [sp, #720] // @slothy:reads=[scratch_word90,scratch_word91]
    ldr q<par_a4>, [sp, #736] // @slothy:reads=[scratch_word92,scratch_word93]
    ldr q<par_a5>, [sp, #752] // @slothy:reads=[scratch_word94,scratch_word95]
    zip1 v<par_a5>.2d, v<par_a5>.2d, v<poly_zero>.2d
    ldr q<par_b0>, [sp, #960] // @slothy:reads=[scratch_word120,scratch_word121]
    ldr q<par_b1>, [sp, #976] // @slothy:reads=[scratch_word122,scratch_word123]
    ldr q<par_b2>, [sp, #992] // @slothy:reads=[scratch_word124,scratch_word125]
    ldr q<par_b3>, [sp, #1008] // @slothy:reads=[scratch_word126,scratch_word127]
    ldr q<par_b4>, [sp, #1024] // @slothy:reads=[scratch_word128,scratch_word129]
    ldr q<par_b5>, [sp, #1040] // @slothy:reads=[scratch_word130,scratch_word131]
    zip1 v<par_b5>.2d, v<par_b5>.2d, v<poly_zero>.2d
    uzp1 v<par_even>.4s, v<par_a0>.4s, v<par_a1>.4s
    uzp2 v<par_odd>.4s, v<par_a0>.4s, v<par_a1>.4s
    sub v<par_delta0_0>.4s, v<par_even>.4s, v<par_odd>.4s
    uzp1 v<par_even>.4s, v<par_a2>.4s, v<par_a3>.4s
    uzp2 v<par_odd>.4s, v<par_a2>.4s, v<par_a3>.4s
    sub v<par_delta0_1>.4s, v<par_even>.4s, v<par_odd>.4s
    uzp1 v<par_even>.4s, v<par_a4>.4s, v<par_a5>.4s
    uzp2 v<par_odd>.4s, v<par_a4>.4s, v<par_a5>.4s
    sub v<par_delta0_2>.4s, v<par_even>.4s, v<par_odd>.4s
    uzp1 v<par_even>.4s, v<par_b0>.4s, v<par_b1>.4s
    uzp2 v<par_odd>.4s, v<par_b0>.4s, v<par_b1>.4s
    sub v<par_delta1_0>.4s, v<par_even>.4s, v<par_odd>.4s
    uzp1 v<par_even>.4s, v<par_b2>.4s, v<par_b3>.4s
    uzp2 v<par_odd>.4s, v<par_b2>.4s, v<par_b3>.4s
    sub v<par_delta1_1>.4s, v<par_even>.4s, v<par_odd>.4s
    uzp1 v<par_even>.4s, v<par_b4>.4s, v<par_b5>.4s
    uzp2 v<par_odd>.4s, v<par_b4>.4s, v<par_b5>.4s
    sub v<par_delta1_2>.4s, v<par_even>.4s, v<par_odd>.4s
    ext v<parity_delta_first>.16b, v<poly_zero>.16b, v<par_delta0_0>.16b, #12
    ext v<parity_delta_shift0>.16b, v<par_delta0_0>.16b, v<par_delta0_1>.16b, #4
    ext v<parity_delta_shift1>.16b, v<par_delta0_1>.16b, v<par_delta0_2>.16b, #4
    ext v<parity_delta_shift2>.16b, v<par_delta0_2>.16b, v<poly_zero>.16b, #4
    smull v<par_difference>.2d, v<par_delta0_0>.2s, v<par_delta1_0>.s[0]
    smlal v<par_difference>.2d, v<parity_delta_first>.2s, v<par_delta1_0>.s[1]
    str q<par_difference>, [sp, #1152] // @slothy:writes=[scratch_word144,scratch_word145]
    smull2 v<par_difference>.2d, v<par_delta0_0>.4s, v<par_delta1_0>.s[0]
    smlal v<par_difference>.2d, v<parity_delta_shift0>.2s, v<par_delta1_0>.s[1]
    smlal v<par_difference>.2d, v<par_delta0_0>.2s, v<par_delta1_0>.s[2]
    smlal v<par_difference>.2d, v<parity_delta_first>.2s, v<par_delta1_0>.s[3]
    str q<par_difference>, [sp, #1168] // @slothy:writes=[scratch_word146,scratch_word147]
    smull v<par_difference>.2d, v<par_delta0_1>.2s, v<par_delta1_0>.s[0]
    smlal2 v<par_difference>.2d, v<parity_delta_shift0>.4s, v<par_delta1_0>.s[1]
    smlal2 v<par_difference>.2d, v<par_delta0_0>.4s, v<par_delta1_0>.s[2]
    smlal v<par_difference>.2d, v<parity_delta_shift0>.2s, v<par_delta1_0>.s[3]
    smlal v<par_difference>.2d, v<par_delta0_0>.2s, v<par_delta1_1>.s[0]
    smlal v<par_difference>.2d, v<parity_delta_first>.2s, v<par_delta1_1>.s[1]
    str q<par_difference>, [sp, #1184] // @slothy:writes=[scratch_word148,scratch_word149]
    smull2 v<par_difference>.2d, v<par_delta0_1>.4s, v<par_delta1_0>.s[0]
    smlal v<par_difference>.2d, v<parity_delta_shift1>.2s, v<par_delta1_0>.s[1]
    smlal v<par_difference>.2d, v<par_delta0_1>.2s, v<par_delta1_0>.s[2]
    smlal2 v<par_difference>.2d, v<parity_delta_shift0>.4s, v<par_delta1_0>.s[3]
    smlal2 v<par_difference>.2d, v<par_delta0_0>.4s, v<par_delta1_1>.s[0]
    smlal v<par_difference>.2d, v<parity_delta_shift0>.2s, v<par_delta1_1>.s[1]
    smlal v<par_difference>.2d, v<par_delta0_0>.2s, v<par_delta1_1>.s[2]
    smlal v<par_difference>.2d, v<parity_delta_first>.2s, v<par_delta1_1>.s[3]
    str q<par_difference>, [sp, #1200] // @slothy:writes=[scratch_word150,scratch_word151]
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
    str q<par_difference>, [sp, #1216] // @slothy:writes=[scratch_word152,scratch_word153]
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
    str q<par_difference>, [sp, #1232] // @slothy:writes=[scratch_word154,scratch_word155]
    smull2 v<par_difference>.2d, v<par_delta0_2>.4s, v<par_delta1_0>.s[2]
    smlal v<par_difference>.2d, v<parity_delta_shift2>.2s, v<par_delta1_0>.s[3]
    smlal v<par_difference>.2d, v<par_delta0_2>.2s, v<par_delta1_1>.s[0]
    smlal2 v<par_difference>.2d, v<parity_delta_shift1>.4s, v<par_delta1_1>.s[1]
    smlal2 v<par_difference>.2d, v<par_delta0_1>.4s, v<par_delta1_1>.s[2]
    smlal v<par_difference>.2d, v<parity_delta_shift1>.2s, v<par_delta1_1>.s[3]
    smlal v<par_difference>.2d, v<par_delta0_1>.2s, v<par_delta1_2>.s[0]
    smlal2 v<par_difference>.2d, v<parity_delta_shift0>.4s, v<par_delta1_2>.s[1]
    smlal2 v<par_difference>.2d, v<par_delta0_0>.4s, v<par_delta1_2>.s[2]
    str q<par_difference>, [sp, #1248] // @slothy:writes=[scratch_word156,scratch_word157]
    smull2 v<par_difference>.2d, v<par_delta0_2>.4s, v<par_delta1_1>.s[0]
    smlal v<par_difference>.2d, v<parity_delta_shift2>.2s, v<par_delta1_1>.s[1]
    smlal v<par_difference>.2d, v<par_delta0_2>.2s, v<par_delta1_1>.s[2]
    smlal2 v<par_difference>.2d, v<parity_delta_shift1>.4s, v<par_delta1_1>.s[3]
    smlal2 v<par_difference>.2d, v<par_delta0_1>.4s, v<par_delta1_2>.s[0]
    smlal v<par_difference>.2d, v<parity_delta_shift1>.2s, v<par_delta1_2>.s[1]
    smlal v<par_difference>.2d, v<par_delta0_1>.2s, v<par_delta1_2>.s[2]
    str q<par_difference>, [sp, #1264] // @slothy:writes=[scratch_word158,scratch_word159]
    smull2 v<par_difference>.2d, v<par_delta0_2>.4s, v<par_delta1_1>.s[2]
    smlal v<par_difference>.2d, v<parity_delta_shift2>.2s, v<par_delta1_1>.s[3]
    smlal v<par_difference>.2d, v<par_delta0_2>.2s, v<par_delta1_2>.s[0]
    smlal2 v<par_difference>.2d, v<parity_delta_shift1>.4s, v<par_delta1_2>.s[1]
    smlal2 v<par_difference>.2d, v<par_delta0_1>.4s, v<par_delta1_2>.s[2]
    str q<par_difference>, [sp, #1280] // @slothy:writes=[scratch_word160,scratch_word161]
    smull2 v<par_difference>.2d, v<par_delta0_2>.4s, v<par_delta1_2>.s[0]
    smlal v<par_difference>.2d, v<parity_delta_shift2>.2s, v<par_delta1_2>.s[1]
    smlal v<par_difference>.2d, v<par_delta0_2>.2s, v<par_delta1_2>.s[2]
    str q<par_difference>, [sp, #1296] // @slothy:writes=[scratch_word162,scratch_word163]
    smull2 v<par_difference>.2d, v<par_delta0_2>.4s, v<par_delta1_2>.s[2]
    str q<par_difference>, [sp, #1312] // @slothy:writes=[scratch_word164,scratch_word165]
    ext v<parity_rot0>.16b, v<par_b0>.16b, v<par_b0>.16b, #8
    ext v<parity_rot1>.16b, v<par_b1>.16b, v<par_b1>.16b, #8
    ext v<parity_rot2>.16b, v<par_b2>.16b, v<par_b2>.16b, #8
    ext v<parity_rot3>.16b, v<par_b3>.16b, v<par_b3>.16b, #8
    ext v<parity_rot4>.16b, v<par_b4>.16b, v<par_b4>.16b, #8
    ext v<parity_rot5>.16b, v<par_b5>.16b, v<par_b5>.16b, #8
    mov x<carry>, #0
    smull v<par_diagonal0>.2d, v<par_a0>.2s, v<par_b0>.2s
    ldr q<par_difference>, [sp, #1152] // @slothy:reads=[scratch_word144,scratch_word145]
    ext v<par_overlap>.16b, v<poly_zero>.16b, v<par_diagonal0>.16b, #8
    add v<par_combined>.2d, v<par_diagonal0>.2d, v<par_overlap>.2d
    zip1 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    ldr q<common>, [sp, #224] // @slothy:reads=[scratch_word28,scratch_word29]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<even>, v<gauss>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<gauss>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    mov x<partial>, x<chunk>
    smull v<par_diagonal1>.2d, v<par_a0>.2s, v<parity_rot0>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a0>.4s, v<parity_rot0>.4s
    ldr q<par_difference>, [sp, #1152] // @slothy:reads=[scratch_word144,scratch_word145]
    ext v<par_overlap>.16b, v<par_diagonal0>.16b, v<par_diagonal1>.16b, #8
    add v<par_combined>.2d, v<par_diagonal1>.2d, v<par_overlap>.2d
    zip2 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    ldr q<common>, [sp, #240] // @slothy:reads=[scratch_word30,scratch_word31]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<even>, v<gauss>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<gauss>.d[1]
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
    ldr q<par_difference>, [sp, #1168] // @slothy:reads=[scratch_word146,scratch_word147]
    ext v<par_overlap>.16b, v<par_diagonal1>.16b, v<par_diagonal0>.16b, #8
    add v<par_combined>.2d, v<par_diagonal0>.2d, v<par_overlap>.2d
    zip1 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    ldr q<common>, [sp, #256] // @slothy:reads=[scratch_word32,scratch_word33]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<even>, v<gauss>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<gauss>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #52
    str x<partial>, [sp, #72] // @slothy:writes=[scratch_word9]
    lsr x<partial>, x<chunk>, #12
    smull v<par_diagonal1>.2d, v<par_a0>.2s, v<parity_rot1>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a0>.4s, v<parity_rot1>.4s
    smlal v<par_diagonal1>.2d, v<par_a1>.2s, v<parity_rot0>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a1>.4s, v<parity_rot0>.4s
    ldr q<par_difference>, [sp, #1168] // @slothy:reads=[scratch_word146,scratch_word147]
    ext v<par_overlap>.16b, v<par_diagonal0>.16b, v<par_diagonal1>.16b, #8
    add v<par_combined>.2d, v<par_diagonal1>.2d, v<par_overlap>.2d
    zip2 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    ldr q<common>, [sp, #272] // @slothy:reads=[scratch_word34,scratch_word35]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<even>, v<gauss>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<gauss>.d[1]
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
    ldr q<par_difference>, [sp, #1184] // @slothy:reads=[scratch_word148,scratch_word149]
    ext v<par_overlap>.16b, v<par_diagonal1>.16b, v<par_diagonal0>.16b, #8
    add v<par_combined>.2d, v<par_diagonal0>.2d, v<par_overlap>.2d
    zip1 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    ldr q<common>, [sp, #288] // @slothy:reads=[scratch_word36,scratch_word37]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<even>, v<gauss>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<gauss>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #40
    str x<partial>, [sp, #88] // @slothy:writes=[scratch_word11]
    lsr x<partial>, x<chunk>, #24
    smull v<par_diagonal1>.2d, v<par_a0>.2s, v<parity_rot2>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a0>.4s, v<parity_rot2>.4s
    smlal v<par_diagonal1>.2d, v<par_a1>.2s, v<parity_rot1>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a1>.4s, v<parity_rot1>.4s
    smlal v<par_diagonal1>.2d, v<par_a2>.2s, v<parity_rot0>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a2>.4s, v<parity_rot0>.4s
    ldr q<par_difference>, [sp, #1184] // @slothy:reads=[scratch_word148,scratch_word149]
    ext v<par_overlap>.16b, v<par_diagonal0>.16b, v<par_diagonal1>.16b, #8
    add v<par_combined>.2d, v<par_diagonal1>.2d, v<par_overlap>.2d
    zip2 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    ldr q<common>, [sp, #304] // @slothy:reads=[scratch_word38,scratch_word39]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<even>, v<gauss>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<gauss>.d[1]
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
    ldr q<par_difference>, [sp, #1200] // @slothy:reads=[scratch_word150,scratch_word151]
    ext v<par_overlap>.16b, v<par_diagonal1>.16b, v<par_diagonal0>.16b, #8
    add v<par_combined>.2d, v<par_diagonal0>.2d, v<par_overlap>.2d
    zip1 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    ldr q<common>, [sp, #320] // @slothy:reads=[scratch_word40,scratch_word41]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<even>, v<gauss>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<gauss>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #28
    str x<partial>, [sp, #104] // @slothy:writes=[scratch_word13]
    lsr x<partial>, x<chunk>, #36
    smull v<par_diagonal1>.2d, v<par_a0>.2s, v<parity_rot3>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a0>.4s, v<parity_rot3>.4s
    smlal v<par_diagonal1>.2d, v<par_a1>.2s, v<parity_rot2>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a1>.4s, v<parity_rot2>.4s
    smlal v<par_diagonal1>.2d, v<par_a2>.2s, v<parity_rot1>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a2>.4s, v<parity_rot1>.4s
    smlal v<par_diagonal1>.2d, v<par_a3>.2s, v<parity_rot0>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a3>.4s, v<parity_rot0>.4s
    ldr q<par_difference>, [sp, #1200] // @slothy:reads=[scratch_word150,scratch_word151]
    ext v<par_overlap>.16b, v<par_diagonal0>.16b, v<par_diagonal1>.16b, #8
    add v<par_combined>.2d, v<par_diagonal1>.2d, v<par_overlap>.2d
    zip2 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    ldr q<common>, [sp, #336] // @slothy:reads=[scratch_word42,scratch_word43]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<even>, v<gauss>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<gauss>.d[1]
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
    ldr q<par_difference>, [sp, #1216] // @slothy:reads=[scratch_word152,scratch_word153]
    ext v<par_overlap>.16b, v<par_diagonal1>.16b, v<par_diagonal0>.16b, #8
    add v<par_combined>.2d, v<par_diagonal0>.2d, v<par_overlap>.2d
    zip1 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    ldr q<common>, [sp, #352] // @slothy:reads=[scratch_word44,scratch_word45]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<even>, v<gauss>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<gauss>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #16
    str x<partial>, [sp, #120] // @slothy:writes=[scratch_word15]
    lsr x<partial>, x<chunk>, #48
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
    ldr q<par_difference>, [sp, #1216] // @slothy:reads=[scratch_word152,scratch_word153]
    ext v<par_overlap>.16b, v<par_diagonal0>.16b, v<par_diagonal1>.16b, #8
    add v<par_combined>.2d, v<par_diagonal1>.2d, v<par_overlap>.2d
    zip2 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    ldr q<common>, [sp, #368] // @slothy:reads=[scratch_word46,scratch_word47]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<even>, v<gauss>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<gauss>.d[1]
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
    ldr q<par_difference>, [sp, #1232] // @slothy:reads=[scratch_word154,scratch_word155]
    ext v<par_overlap>.16b, v<par_diagonal1>.16b, v<par_diagonal0>.16b, #8
    add v<par_combined>.2d, v<par_diagonal0>.2d, v<par_overlap>.2d
    zip1 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    ldr q<common>, [sp, #384] // @slothy:reads=[scratch_word48,scratch_word49]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<even>, v<gauss>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<gauss>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #4
    smull2 v<par_diagonal1>.2d, v<par_a0>.4s, v<parity_rot5>.4s
    smlal v<par_diagonal1>.2d, v<par_a1>.2s, v<parity_rot4>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a1>.4s, v<parity_rot4>.4s
    smlal v<par_diagonal1>.2d, v<par_a2>.2s, v<parity_rot3>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a2>.4s, v<parity_rot3>.4s
    smlal v<par_diagonal1>.2d, v<par_a3>.2s, v<parity_rot2>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a3>.4s, v<parity_rot2>.4s
    smlal v<par_diagonal1>.2d, v<par_a4>.2s, v<parity_rot1>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a4>.4s, v<parity_rot1>.4s
    smlal v<par_diagonal1>.2d, v<par_a5>.2s, v<parity_rot0>.2s
    ldr q<par_difference>, [sp, #1232] // @slothy:reads=[scratch_word154,scratch_word155]
    ext v<par_overlap>.16b, v<par_diagonal0>.16b, v<par_diagonal1>.16b, #8
    add v<par_combined>.2d, v<par_diagonal1>.2d, v<par_overlap>.2d
    zip2 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    ldr q<common>, [sp, #400] // @slothy:reads=[scratch_word50,scratch_word51]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<even>, v<gauss>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<gauss>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #62
    str x<partial>, [sp, #136] // @slothy:writes=[scratch_word17]
    lsr x<partial>, x<chunk>, #2
    smull v<par_diagonal0>.2d, v<par_a1>.2s, v<par_b5>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a1>.4s, v<par_b4>.4s
    smlal v<par_diagonal0>.2d, v<par_a2>.2s, v<par_b4>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a2>.4s, v<par_b3>.4s
    smlal v<par_diagonal0>.2d, v<par_a3>.2s, v<par_b3>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a3>.4s, v<par_b2>.4s
    smlal v<par_diagonal0>.2d, v<par_a4>.2s, v<par_b2>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a4>.4s, v<par_b1>.4s
    smlal v<par_diagonal0>.2d, v<par_a5>.2s, v<par_b1>.2s
    ldr q<par_difference>, [sp, #1248] // @slothy:reads=[scratch_word156,scratch_word157]
    ext v<par_overlap>.16b, v<par_diagonal1>.16b, v<par_diagonal0>.16b, #8
    add v<par_combined>.2d, v<par_diagonal0>.2d, v<par_overlap>.2d
    zip1 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    ldr q<common>, [sp, #416] // @slothy:reads=[scratch_word52,scratch_word53]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<even>, v<gauss>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<gauss>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #56
    str x<partial>, [sp, #144] // @slothy:writes=[scratch_word18]
    lsr x<partial>, x<chunk>, #8
    smull2 v<par_diagonal1>.2d, v<par_a1>.4s, v<parity_rot5>.4s
    smlal v<par_diagonal1>.2d, v<par_a2>.2s, v<parity_rot4>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a2>.4s, v<parity_rot4>.4s
    smlal v<par_diagonal1>.2d, v<par_a3>.2s, v<parity_rot3>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a3>.4s, v<parity_rot3>.4s
    smlal v<par_diagonal1>.2d, v<par_a4>.2s, v<parity_rot2>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a4>.4s, v<parity_rot2>.4s
    smlal v<par_diagonal1>.2d, v<par_a5>.2s, v<parity_rot1>.2s
    ldr q<par_difference>, [sp, #1248] // @slothy:reads=[scratch_word156,scratch_word157]
    ext v<par_overlap>.16b, v<par_diagonal0>.16b, v<par_diagonal1>.16b, #8
    add v<par_combined>.2d, v<par_diagonal1>.2d, v<par_overlap>.2d
    zip2 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    ldr q<common>, [sp, #432] // @slothy:reads=[scratch_word54,scratch_word55]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<even>, v<gauss>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<gauss>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #50
    str x<partial>, [sp, #152] // @slothy:writes=[scratch_word19]
    lsr x<partial>, x<chunk>, #14
    smull v<par_diagonal0>.2d, v<par_a2>.2s, v<par_b5>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a2>.4s, v<par_b4>.4s
    smlal v<par_diagonal0>.2d, v<par_a3>.2s, v<par_b4>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a3>.4s, v<par_b3>.4s
    smlal v<par_diagonal0>.2d, v<par_a4>.2s, v<par_b3>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a4>.4s, v<par_b2>.4s
    smlal v<par_diagonal0>.2d, v<par_a5>.2s, v<par_b2>.2s
    ldr q<par_difference>, [sp, #1264] // @slothy:reads=[scratch_word158,scratch_word159]
    ext v<par_overlap>.16b, v<par_diagonal1>.16b, v<par_diagonal0>.16b, #8
    add v<par_combined>.2d, v<par_diagonal0>.2d, v<par_overlap>.2d
    zip1 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    ldr q<common>, [sp, #448] // @slothy:reads=[scratch_word56,scratch_word57]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<even>, v<gauss>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<gauss>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #44
    str x<partial>, [sp, #160] // @slothy:writes=[scratch_word20]
    lsr x<partial>, x<chunk>, #20
    smull2 v<par_diagonal1>.2d, v<par_a2>.4s, v<parity_rot5>.4s
    smlal v<par_diagonal1>.2d, v<par_a3>.2s, v<parity_rot4>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a3>.4s, v<parity_rot4>.4s
    smlal v<par_diagonal1>.2d, v<par_a4>.2s, v<parity_rot3>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a4>.4s, v<parity_rot3>.4s
    smlal v<par_diagonal1>.2d, v<par_a5>.2s, v<parity_rot2>.2s
    ldr q<par_difference>, [sp, #1264] // @slothy:reads=[scratch_word158,scratch_word159]
    ext v<par_overlap>.16b, v<par_diagonal0>.16b, v<par_diagonal1>.16b, #8
    add v<par_combined>.2d, v<par_diagonal1>.2d, v<par_overlap>.2d
    zip2 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    ldr q<common>, [sp, #464] // @slothy:reads=[scratch_word58,scratch_word59]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<even>, v<gauss>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<gauss>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #38
    str x<partial>, [sp, #168] // @slothy:writes=[scratch_word21]
    lsr x<partial>, x<chunk>, #26
    smull v<par_diagonal0>.2d, v<par_a3>.2s, v<par_b5>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a3>.4s, v<par_b4>.4s
    smlal v<par_diagonal0>.2d, v<par_a4>.2s, v<par_b4>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a4>.4s, v<par_b3>.4s
    smlal v<par_diagonal0>.2d, v<par_a5>.2s, v<par_b3>.2s
    ldr q<par_difference>, [sp, #1280] // @slothy:reads=[scratch_word160,scratch_word161]
    ext v<par_overlap>.16b, v<par_diagonal1>.16b, v<par_diagonal0>.16b, #8
    add v<par_combined>.2d, v<par_diagonal0>.2d, v<par_overlap>.2d
    zip1 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    ldr q<common>, [sp, #480] // @slothy:reads=[scratch_word60,scratch_word61]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<even>, v<gauss>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<gauss>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #32
    str x<partial>, [sp, #176] // @slothy:writes=[scratch_word22]
    lsr x<partial>, x<chunk>, #32
    smull2 v<par_diagonal1>.2d, v<par_a3>.4s, v<parity_rot5>.4s
    smlal v<par_diagonal1>.2d, v<par_a4>.2s, v<parity_rot4>.2s
    smlal2 v<par_diagonal1>.2d, v<par_a4>.4s, v<parity_rot4>.4s
    smlal v<par_diagonal1>.2d, v<par_a5>.2s, v<parity_rot3>.2s
    ldr q<par_difference>, [sp, #1280] // @slothy:reads=[scratch_word160,scratch_word161]
    ext v<par_overlap>.16b, v<par_diagonal0>.16b, v<par_diagonal1>.16b, #8
    add v<par_combined>.2d, v<par_diagonal1>.2d, v<par_overlap>.2d
    zip2 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    ldr q<common>, [sp, #496] // @slothy:reads=[scratch_word62,scratch_word63]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<even>, v<gauss>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<gauss>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #26
    str x<partial>, [sp, #184] // @slothy:writes=[scratch_word23]
    lsr x<partial>, x<chunk>, #38
    smull v<par_diagonal0>.2d, v<par_a4>.2s, v<par_b5>.2s
    smlal2 v<par_diagonal0>.2d, v<par_a4>.4s, v<par_b4>.4s
    smlal v<par_diagonal0>.2d, v<par_a5>.2s, v<par_b4>.2s
    ldr q<par_difference>, [sp, #1296] // @slothy:reads=[scratch_word162,scratch_word163]
    ext v<par_overlap>.16b, v<par_diagonal1>.16b, v<par_diagonal0>.16b, #8
    add v<par_combined>.2d, v<par_diagonal0>.2d, v<par_overlap>.2d
    zip1 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    ldr q<common>, [sp, #512] // @slothy:reads=[scratch_word64,scratch_word65]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<even>, v<gauss>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<gauss>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #20
    str x<partial>, [sp, #192] // @slothy:writes=[scratch_word24]
    lsr x<partial>, x<chunk>, #44
    smull2 v<par_diagonal1>.2d, v<par_a4>.4s, v<parity_rot5>.4s
    smlal v<par_diagonal1>.2d, v<par_a5>.2s, v<parity_rot4>.2s
    ldr q<par_difference>, [sp, #1296] // @slothy:reads=[scratch_word162,scratch_word163]
    ext v<par_overlap>.16b, v<par_diagonal0>.16b, v<par_diagonal1>.16b, #8
    add v<par_combined>.2d, v<par_diagonal1>.2d, v<par_overlap>.2d
    zip2 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    ldr q<common>, [sp, #528] // @slothy:reads=[scratch_word66,scratch_word67]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<even>, v<gauss>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<gauss>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #14
    str x<partial>, [sp, #200] // @slothy:writes=[scratch_word25]
    lsr x<partial>, x<chunk>, #50
    smull v<par_diagonal0>.2d, v<par_a5>.2s, v<par_b5>.2s
    ldr q<par_difference>, [sp, #1312] // @slothy:reads=[scratch_word164,scratch_word165]
    ext v<par_overlap>.16b, v<par_diagonal1>.16b, v<par_diagonal0>.16b, #8
    add v<par_combined>.2d, v<par_diagonal0>.2d, v<par_overlap>.2d
    zip1 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    ldr q<common>, [sp, #544] // @slothy:reads=[scratch_word68,scratch_word69]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<even>, v<gauss>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<gauss>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #8
    str x<partial>, [sp, #208] // @slothy:writes=[scratch_word26]
    lsr x<partial>, x<chunk>, #56
    movi v<par_diagonal1>.16b, #0
    ldr q<par_difference>, [sp, #1312] // @slothy:reads=[scratch_word164,scratch_word165]
    ext v<par_overlap>.16b, v<par_diagonal0>.16b, v<par_diagonal1>.16b, #8
    add v<par_combined>.2d, v<par_diagonal1>.2d, v<par_overlap>.2d
    zip2 v<par_correction>.2d, v<poly_zero>.2d, v<par_difference>.2d
    sub v<par_combined>.2d, v<par_combined>.2d, v<par_correction>.2d
    orr v<gauss>.16b, v<par_combined>.16b, v<par_combined>.16b
    ldr q<common>, [sp, #560] // @slothy:reads=[scratch_word70,scratch_word71]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<even>, v<gauss>.d[0]
    add x<even>, x<even>, x<carry>
    orr x<partial>, x<partial>, x<even>, lsl #2
    str x<partial>, [sp, #216] // @slothy:writes=[scratch_word27]
slothy_zone5_end:

// Form the sparse Montgomery product halves two limbs at a time.
slothy_zone6_begin:
    movz x3, #317
    ldr x<low_digit>, [sp, #64] // @slothy:reads=[scratch_word8]
    ldr x<top_digit>, [sp, #136] // @slothy:reads=[scratch_word17]
    mul x4, x<low_digit>, x3
    adds x<top_digit>, x<top_digit>, x4, lsl #52
    str x<top_digit>, [sp, #136] // @slothy:writes=[scratch_word17]
    orr x3, x3, x3, lsl #32
    dup v<factor>.2d, x3
    ldr q<digits>, [sp, #64] // @slothy:reads=[scratch_word8,scratch_word9]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair0>.2d, v<bottom>.2d, #52
    ushr v<high_pair0>.2d, v<bottom>.2d, #12
    shl v<top>.2d, v<top>.2d, #20
    add v<high_pair0>.2d, v<high_pair0>.2d, v<top>.2d
    ldr q<digits>, [sp, #80] // @slothy:reads=[scratch_word10,scratch_word11]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair1>.2d, v<bottom>.2d, #52
    ushr v<high_pair1>.2d, v<bottom>.2d, #12
    shl v<top>.2d, v<top>.2d, #20
    add v<high_pair1>.2d, v<high_pair1>.2d, v<top>.2d
    ldr q<digits>, [sp, #96] // @slothy:reads=[scratch_word12,scratch_word13]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair2>.2d, v<bottom>.2d, #52
    ushr v<high_pair2>.2d, v<bottom>.2d, #12
    shl v<top>.2d, v<top>.2d, #20
    add v<high_pair2>.2d, v<high_pair2>.2d, v<top>.2d
    ldr q<digits>, [sp, #112] // @slothy:reads=[scratch_word14,scratch_word15]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair3>.2d, v<bottom>.2d, #52
    ushr v<high_pair3>.2d, v<bottom>.2d, #12
    shl v<top>.2d, v<top>.2d, #20
    add v<high_pair3>.2d, v<high_pair3>.2d, v<top>.2d
    ldr q<digits>, [sp, #128] // @slothy:reads=[scratch_word16,scratch_word17]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair4>.2d, v<bottom>.2d, #52
    ushr v<high_pair4>.2d, v<bottom>.2d, #12
    shl v<top>.2d, v<top>.2d, #20
    add v<high_pair4>.2d, v<high_pair4>.2d, v<top>.2d
    umov x4, v<low_pair0>.d[1]
    ldr x<high_0>, [sp, #144] // @slothy:reads=[scratch_word18]
    adcs x<high_0>, x<high_0>, x4
    umov x4, v<low_pair1>.d[0]
    ldr x<high_1>, [sp, #152] // @slothy:reads=[scratch_word19]
    adcs x<high_1>, x<high_1>, x4
    umov x4, v<low_pair1>.d[1]
    ldr x<high_2>, [sp, #160] // @slothy:reads=[scratch_word20]
    adcs x<high_2>, x<high_2>, x4
    umov x4, v<low_pair2>.d[0]
    ldr x<high_3>, [sp, #168] // @slothy:reads=[scratch_word21]
    adcs x<high_3>, x<high_3>, x4
    umov x4, v<low_pair2>.d[1]
    ldr x<high_4>, [sp, #176] // @slothy:reads=[scratch_word22]
    adcs x<high_4>, x<high_4>, x4
    umov x4, v<low_pair3>.d[0]
    ldr x<high_5>, [sp, #184] // @slothy:reads=[scratch_word23]
    adcs x<high_5>, x<high_5>, x4
    umov x4, v<low_pair3>.d[1]
    ldr x<high_6>, [sp, #192] // @slothy:reads=[scratch_word24]
    adcs x<high_6>, x<high_6>, x4
    umov x4, v<low_pair4>.d[0]
    ldr x<high_7>, [sp, #200] // @slothy:reads=[scratch_word25]
    adcs x<high_7>, x<high_7>, x4
    umov x4, v<low_pair4>.d[1]
    ldr x<high_8>, [sp, #208] // @slothy:reads=[scratch_word26]
    adcs x<high_8>, x<high_8>, x4
    ldr x<high_9>, [sp, #216] // @slothy:reads=[scratch_word27]
    adc x<high_9>, x<high_9>, xzr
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
    adc x<high_9>, x<high_9>, x4
    and x3, x<high_0>, x<high_1>
    and x3, x3, x<high_2>
    and x3, x3, x<high_3>
    and x3, x3, x<high_4>
    and x3, x3, x<high_5>
    and x3, x3, x<high_6>
    and x3, x3, x<high_7>
    and x3, x3, x<high_8>
    adds x3, x3, #1
    adc x4, x<high_9>, xzr
    movz x3, #5072, lsl #48
    subs x4, x4, x3
    csel x<high_9>, x4, x<high_9>, cs
    adcs x<high_0>, x<high_0>, xzr
    str x<high_0>, [x0, #80] // @slothy:writes=[field_buffers]
    adcs x<high_1>, x<high_1>, xzr
    str x<high_1>, [x0, #88] // @slothy:writes=[field_buffers]
    adcs x<high_2>, x<high_2>, xzr
    str x<high_2>, [x0, #96] // @slothy:writes=[field_buffers]
    adcs x<high_3>, x<high_3>, xzr
    str x<high_3>, [x0, #104] // @slothy:writes=[field_buffers]
    adcs x<high_4>, x<high_4>, xzr
    str x<high_4>, [x0, #112] // @slothy:writes=[field_buffers]
    adcs x<high_5>, x<high_5>, xzr
    str x<high_5>, [x0, #120] // @slothy:writes=[field_buffers]
    adcs x<high_6>, x<high_6>, xzr
    str x<high_6>, [x0, #128] // @slothy:writes=[field_buffers]
    adcs x<high_7>, x<high_7>, xzr
    str x<high_7>, [x0, #136] // @slothy:writes=[field_buffers]
    adc x<high_8>, x<high_8>, xzr
    str x<high_8>, [x0, #144] // @slothy:writes=[field_buffers]
    str x<high_9>, [x0, #152] // @slothy:writes=[field_buffers]
slothy_zone6_end:

    ldp d8, d9, [sp, #0]
    ldp d10, d11, [sp, #16]
    ldp d12, d13, [sp, #32]
    ldp d14, d15, [sp, #48]
    add sp, sp, #1328
    ret
.size fe317t2p628m1_xp2a1_montmul, .-fe317t2p628m1_xp2a1_montmul
.section .note.GNU-stack,"",%progbits
