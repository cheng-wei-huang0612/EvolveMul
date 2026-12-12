// @id: gf_sat64_41t2p758m1_fp2_montsqr__3
// @tags: sat64, fp2, montsqr, ucano-ucano, fixed-scratch, neon, fmov-pack
// @parent: gf_sat64_41t2p758m1_fp2_montsqr__2
// @sat64-recipe: neon-direct-cached-square-sum-block3
// @note: Square Fp2 using a signed difference of uncarried real squares.
// @sat64-frame: 848
// @region-live-gprs: x3, x4

// ABI: x0 = out, x1 = a. Each buffer holds 24 little-endian words.
// Coefficients are canonical modulo 41*2^758-1.
// R is 2^768. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe41t2p758m1_xp2a1_montsqr
.type fe41t2p758m1_xp2a1_montsqr, %function
fe41t2p758m1_xp2a1_montsqr:
    sub sp, sp, #848

// Unpack both coefficients once for the three square convolutions.
slothy_zone0_begin:
    movi v<unpacked_mask>.16b, #255
    ushr v<unpacked_mask>.4s, v<unpacked_mask>.4s, #3
    ldr q<unpacked_raw0>, [x1, #0] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<unpacked_raw0>.16b, v<unpacked_raw0>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<unpacked_raw0>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<unpacked0>.16b, v<digits>.16b, v<unpacked_mask>.16b
    ldr q<unpacked_raw1>, [x1, #16] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<unpacked_raw0>.16b, v<unpacked_raw1>.16b, #14
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<unpacked1>.16b, v<digits>.16b, v<unpacked_mask>.16b
    ldr q<unpacked_raw2>, [x1, #32] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<unpacked_raw1>.16b, v<unpacked_raw2>.16b, #13
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<unpacked2>.16b, v<digits>.16b, v<unpacked_mask>.16b
    ldr q<unpacked_raw3>, [x1, #48] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<unpacked_raw2>.16b, v<unpacked_raw3>.16b, #11
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<unpacked3>.16b, v<digits>.16b, v<unpacked_mask>.16b
    ldr q<unpacked_raw4>, [x1, #64] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<unpacked_raw3>.16b, v<unpacked_raw4>.16b, #10
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<unpacked4>.16b, v<digits>.16b, v<unpacked_mask>.16b
    ldr q<unpacked_raw5>, [x1, #80] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<unpacked_raw4>.16b, v<unpacked_raw5>.16b, #8
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<unpacked5>.16b, v<digits>.16b, v<unpacked_mask>.16b
    movi v<unpacked_zero>.16b, #0
    ext v<group_data>.16b, v<unpacked_raw5>.16b, v<unpacked_zero>.16b, #7
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<unpacked6>.16b, v<digits>.16b, v<unpacked_mask>.16b
    str q<unpacked0>, [sp, #624] // @slothy:writes=[scratch_word78,scratch_word79]
    str q<unpacked1>, [sp, #640] // @slothy:writes=[scratch_word80,scratch_word81]
    str q<unpacked2>, [sp, #656] // @slothy:writes=[scratch_word82,scratch_word83]
    str q<unpacked3>, [sp, #672] // @slothy:writes=[scratch_word84,scratch_word85]
    str q<unpacked4>, [sp, #688] // @slothy:writes=[scratch_word86,scratch_word87]
    str q<unpacked5>, [sp, #704] // @slothy:writes=[scratch_word88,scratch_word89]
    str q<unpacked6>, [sp, #720] // @slothy:writes=[scratch_word90,scratch_word91]
    movi v<unpacked_mask>.16b, #255
    ushr v<unpacked_mask>.4s, v<unpacked_mask>.4s, #3
    ldr q<unpacked_raw0>, [x1, #96] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<unpacked_raw0>.16b, v<unpacked_raw0>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<unpacked_raw0>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<unpacked0>.16b, v<digits>.16b, v<unpacked_mask>.16b
    ldr q<unpacked_raw1>, [x1, #112] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<unpacked_raw0>.16b, v<unpacked_raw1>.16b, #14
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<unpacked1>.16b, v<digits>.16b, v<unpacked_mask>.16b
    ldr q<unpacked_raw2>, [x1, #128] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<unpacked_raw1>.16b, v<unpacked_raw2>.16b, #13
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<unpacked2>.16b, v<digits>.16b, v<unpacked_mask>.16b
    ldr q<unpacked_raw3>, [x1, #144] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<unpacked_raw2>.16b, v<unpacked_raw3>.16b, #11
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<unpacked3>.16b, v<digits>.16b, v<unpacked_mask>.16b
    ldr q<unpacked_raw4>, [x1, #160] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<unpacked_raw3>.16b, v<unpacked_raw4>.16b, #10
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<unpacked4>.16b, v<digits>.16b, v<unpacked_mask>.16b
    ldr q<unpacked_raw5>, [x1, #176] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<unpacked_raw4>.16b, v<unpacked_raw5>.16b, #8
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<unpacked5>.16b, v<digits>.16b, v<unpacked_mask>.16b
    movi v<unpacked_zero>.16b, #0
    ext v<group_data>.16b, v<unpacked_raw5>.16b, v<unpacked_zero>.16b, #7
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<unpacked6>.16b, v<digits>.16b, v<unpacked_mask>.16b
    str q<unpacked0>, [sp, #736] // @slothy:writes=[scratch_word92,scratch_word93]
    str q<unpacked1>, [sp, #752] // @slothy:writes=[scratch_word94,scratch_word95]
    str q<unpacked2>, [sp, #768] // @slothy:writes=[scratch_word96,scratch_word97]
    str q<unpacked3>, [sp, #784] // @slothy:writes=[scratch_word98,scratch_word99]
    str q<unpacked4>, [sp, #800] // @slothy:writes=[scratch_word100,scratch_word101]
    str q<unpacked5>, [sp, #816] // @slothy:writes=[scratch_word102,scratch_word103]
    str q<unpacked6>, [sp, #832] // @slothy:writes=[scratch_word104,scratch_word105]
slothy_zone0_end:

// Save the real input square as uncarried coefficient pairs.
slothy_zone1_begin:
    ldr q<neon_left0>, [sp, #624] // @slothy:reads=[scratch_word78,scratch_word79]
    ldr q<neon_left1>, [sp, #640] // @slothy:reads=[scratch_word80,scratch_word81]
    ldr q<neon_left2>, [sp, #656] // @slothy:reads=[scratch_word82,scratch_word83]
    ldr q<neon_left3>, [sp, #672] // @slothy:reads=[scratch_word84,scratch_word85]
    ldr q<neon_left4>, [sp, #688] // @slothy:reads=[scratch_word86,scratch_word87]
    ldr q<neon_left5>, [sp, #704] // @slothy:reads=[scratch_word88,scratch_word89]
    ldr q<neon_left6>, [sp, #720] // @slothy:reads=[scratch_word90,scratch_word91]
    shl v<neon_right0>.4s, v<neon_left0>.4s, #1
    shl v<neon_right1>.4s, v<neon_left1>.4s, #1
    shl v<neon_right2>.4s, v<neon_left2>.4s, #1
    shl v<neon_right3>.4s, v<neon_left3>.4s, #1
    shl v<neon_right4>.4s, v<neon_left4>.4s, #1
    shl v<neon_right5>.4s, v<neon_left5>.4s, #1
    shl v<neon_right6>.4s, v<neon_left6>.4s, #1
    movi v<neon_zero>.16b, #0
    ext v<neon_first>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    mov x<diag_shift>, #0x100000000
    dup v<diag_shift>.2d, x<diag_shift>
    ushl v<diagonal>.4s, v<neon_left0>.4s, v<diag_shift>.4s
    umull v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left0>.s[0]
    str q<neon_sum0>, [sp, #192] // @slothy:writes=[scratch_word24,scratch_word25]
    umull2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left0>.s[1]
    str q<neon_sum0>, [sp, #208] // @slothy:writes=[scratch_word26,scratch_word27]
    umull v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[0]
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[1]
    ushl v<diagonal>.4s, v<neon_left0>.4s, v<diag_shift>.4s
    umlal2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left0>.s[2]
    str q<neon_sum0>, [sp, #224] // @slothy:writes=[scratch_word28,scratch_word29]
    umull2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[2]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left0>.s[3]
    str q<neon_sum0>, [sp, #240] // @slothy:writes=[scratch_word30,scratch_word31]
    umull v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[3]
    ushl v<diagonal>.4s, v<neon_left1>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left1>.s[0]
    str q<neon_sum0>, [sp, #256] // @slothy:writes=[scratch_word32,scratch_word33]
    umull2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right0>.s[2]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right1>.s[0]
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left1>.s[1]
    str q<neon_sum0>, [sp, #272] // @slothy:writes=[scratch_word34,scratch_word35]
    umull v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[0]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[1]
    ushl v<diagonal>.4s, v<neon_left1>.4s, v<diag_shift>.4s
    umlal2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left1>.s[2]
    str q<neon_sum0>, [sp, #288] // @slothy:writes=[scratch_word36,scratch_word37]
    umull2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right0>.s[2]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[2]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left1>.s[3]
    str q<neon_sum0>, [sp, #304] // @slothy:writes=[scratch_word38,scratch_word39]
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right1>.s[0]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[3]
    ushl v<diagonal>.4s, v<neon_left2>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left2>.s[0]
    str q<neon_sum0>, [sp, #320] // @slothy:writes=[scratch_word40,scratch_word41]
    umull2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right0>.s[2]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right1>.s[2]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right2>.s[0]
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left2>.s[1]
    str q<neon_sum0>, [sp, #336] // @slothy:writes=[scratch_word42,scratch_word43]
    umull v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right1>.s[0]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right2>.s[0]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[1]
    ushl v<diagonal>.4s, v<neon_left2>.4s, v<diag_shift>.4s
    umlal2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left2>.s[2]
    str q<neon_sum0>, [sp, #352] // @slothy:writes=[scratch_word44,scratch_word45]
    umull2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right0>.s[2]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right1>.s[2]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right2>.s[2]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left2>.s[3]
    str q<neon_sum0>, [sp, #368] // @slothy:writes=[scratch_word46,scratch_word47]
    umull v<neon_sum0>.2d, v<neon_left6>.2s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right1>.s[0]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right2>.s[0]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[3]
    ushl v<diagonal>.4s, v<neon_left3>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left3>.s[0]
    str q<neon_sum0>, [sp, #384] // @slothy:writes=[scratch_word48,scratch_word49]
    umull2 v<neon_sum0>.2d, v<neon_left6>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left6>.2s, v<neon_right0>.s[2]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right1>.s[2]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right2>.s[2]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right3>.s[0]
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left3>.s[1]
    str q<neon_sum0>, [sp, #400] // @slothy:writes=[scratch_word50,scratch_word51]
    umull2 v<neon_sum0>.2d, v<neon_left6>.4s, v<neon_right0>.s[2]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left6>.2s, v<neon_right1>.s[0]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right2>.s[0]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right3>.s[0]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right3>.s[1]
    ushl v<diagonal>.4s, v<neon_left3>.4s, v<diag_shift>.4s
    umlal2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left3>.s[2]
    str q<neon_sum0>, [sp, #416] // @slothy:writes=[scratch_word52,scratch_word53]
    umull2 v<neon_sum0>.2d, v<neon_left6>.4s, v<neon_right1>.s[0]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left6>.2s, v<neon_right1>.s[2]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right2>.s[2]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right3>.s[2]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left3>.s[3]
    str q<neon_sum0>, [sp, #432] // @slothy:writes=[scratch_word54,scratch_word55]
    umull2 v<neon_sum0>.2d, v<neon_left6>.4s, v<neon_right1>.s[2]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left6>.2s, v<neon_right2>.s[0]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right3>.s[0]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[3]
    ushl v<diagonal>.4s, v<neon_left4>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left4>.s[0]
    str q<neon_sum0>, [sp, #448] // @slothy:writes=[scratch_word56,scratch_word57]
    umull2 v<neon_sum0>.2d, v<neon_left6>.4s, v<neon_right2>.s[0]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left6>.2s, v<neon_right2>.s[2]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right3>.s[2]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right4>.s[0]
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left4>.s[1]
    str q<neon_sum0>, [sp, #464] // @slothy:writes=[scratch_word58,scratch_word59]
    umull2 v<neon_sum0>.2d, v<neon_left6>.4s, v<neon_right2>.s[2]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left6>.2s, v<neon_right3>.s[0]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right4>.s[0]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right4>.s[1]
    ushl v<diagonal>.4s, v<neon_left4>.4s, v<diag_shift>.4s
    umlal2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left4>.s[2]
    str q<neon_sum0>, [sp, #480] // @slothy:writes=[scratch_word60,scratch_word61]
    umull2 v<neon_sum0>.2d, v<neon_left6>.4s, v<neon_right3>.s[0]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left6>.2s, v<neon_right3>.s[2]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right4>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right4>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right4>.s[2]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left4>.s[3]
    str q<neon_sum0>, [sp, #496] // @slothy:writes=[scratch_word62,scratch_word63]
    umull2 v<neon_sum0>.2d, v<neon_left6>.4s, v<neon_right3>.s[2]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left6>.2s, v<neon_right4>.s[0]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right4>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right4>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right4>.s[3]
    ushl v<diagonal>.4s, v<neon_left5>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left5>.s[0]
    str q<neon_sum0>, [sp, #512] // @slothy:writes=[scratch_word64,scratch_word65]
    umull2 v<neon_sum0>.2d, v<neon_left6>.4s, v<neon_right4>.s[0]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right4>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left6>.2s, v<neon_right4>.s[2]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right4>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right5>.s[0]
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left5>.s[1]
    str q<neon_sum0>, [sp, #528] // @slothy:writes=[scratch_word66,scratch_word67]
    umull2 v<neon_sum0>.2d, v<neon_left6>.4s, v<neon_right4>.s[2]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right4>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left6>.2s, v<neon_right5>.s[0]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right5>.s[1]
    ushl v<diagonal>.4s, v<neon_left5>.4s, v<diag_shift>.4s
    umlal2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left5>.s[2]
    str q<neon_sum0>, [sp, #544] // @slothy:writes=[scratch_word68,scratch_word69]
    umull2 v<neon_sum0>.2d, v<neon_left6>.4s, v<neon_right5>.s[0]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right5>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left6>.2s, v<neon_right5>.s[2]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left5>.s[3]
    str q<neon_sum0>, [sp, #560] // @slothy:writes=[scratch_word70,scratch_word71]
    umull2 v<neon_sum0>.2d, v<neon_left6>.4s, v<neon_right5>.s[2]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right5>.s[3]
    ushl v<diagonal>.4s, v<neon_left6>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left6>.s[0]
    str q<neon_sum0>, [sp, #576] // @slothy:writes=[scratch_word72,scratch_word73]
    umull2 v<neon_sum0>.2d, v<neon_left6>.4s, v<neon_right6>.s[0]
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left6>.s[1]
    str q<neon_sum0>, [sp, #592] // @slothy:writes=[scratch_word74,scratch_word75]
    ushl v<diagonal>.4s, v<neon_left6>.4s, v<diag_shift>.4s
    umull2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left6>.s[2]
    str q<neon_sum0>, [sp, #608] // @slothy:writes=[scratch_word76,scratch_word77]
slothy_zone1_end:

// Carry the signed difference of the two input squares.
slothy_zone2_begin:
    ldr q<neon_left0>, [sp, #736] // @slothy:reads=[scratch_word92,scratch_word93]
    ldr q<neon_left1>, [sp, #752] // @slothy:reads=[scratch_word94,scratch_word95]
    ldr q<neon_left2>, [sp, #768] // @slothy:reads=[scratch_word96,scratch_word97]
    ldr q<neon_left3>, [sp, #784] // @slothy:reads=[scratch_word98,scratch_word99]
    ldr q<neon_left4>, [sp, #800] // @slothy:reads=[scratch_word100,scratch_word101]
    ldr q<neon_left5>, [sp, #816] // @slothy:reads=[scratch_word102,scratch_word103]
    ldr q<neon_left6>, [sp, #832] // @slothy:reads=[scratch_word104,scratch_word105]
    shl v<neon_right0>.4s, v<neon_left0>.4s, #1
    shl v<neon_right1>.4s, v<neon_left1>.4s, #1
    shl v<neon_right2>.4s, v<neon_left2>.4s, #1
    shl v<neon_right3>.4s, v<neon_left3>.4s, #1
    shl v<neon_right4>.4s, v<neon_left4>.4s, #1
    shl v<neon_right5>.4s, v<neon_left5>.4s, #1
    shl v<neon_right6>.4s, v<neon_left6>.4s, #1
    movi v<neon_zero>.16b, #0
    ext v<neon_first>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    mov x<diag_shift>, #0x100000000
    dup v<diag_shift>.2d, x<diag_shift>
    mov x<carry>, #0
    ushl v<diagonal>.4s, v<neon_left0>.4s, v<diag_shift>.4s
    umull v<blocked_coeff0>.2d, v<diagonal>.2s, v<neon_left0>.s[0]
    ldr q<first_square>, [sp, #192] // @slothy:reads=[scratch_word24,scratch_word25]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff0>.2d
    str q<square_sum>, [sp, #192] // @slothy:writes=[scratch_word24,scratch_word25]
    sub v<blocked_coeff0>.2d, v<first_square>.2d, v<blocked_coeff0>.2d
    umull2 v<blocked_coeff1>.2d, v<neon_left0>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff1>.2d, v<diagonal>.2s, v<neon_left0>.s[1]
    ldr q<first_square>, [sp, #208] // @slothy:reads=[scratch_word26,scratch_word27]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff1>.2d
    str q<square_sum>, [sp, #208] // @slothy:writes=[scratch_word26,scratch_word27]
    sub v<blocked_coeff1>.2d, v<first_square>.2d, v<blocked_coeff1>.2d
    umull v<blocked_coeff2>.2d, v<neon_left1>.2s, v<neon_right0>.s[0]
    umlal2 v<blocked_coeff2>.2d, v<rotated>.4s, v<neon_right0>.s[1]
    ushl v<diagonal>.4s, v<neon_left0>.4s, v<diag_shift>.4s
    umlal2 v<blocked_coeff2>.2d, v<diagonal>.4s, v<neon_left0>.s[2]
    ldr q<first_square>, [sp, #224] // @slothy:reads=[scratch_word28,scratch_word29]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff2>.2d
    str q<square_sum>, [sp, #224] // @slothy:writes=[scratch_word28,scratch_word29]
    sub v<blocked_coeff2>.2d, v<first_square>.2d, v<blocked_coeff2>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    mov x<partial>, x<chunk>
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #58
    str x<partial>, [sp, #0] // @slothy:writes=[scratch_word0]
    lsr x<partial>, x<chunk>, #6
    umov x<even>, v<blocked_coeff2>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff2>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #52
    str x<partial>, [sp, #8] // @slothy:writes=[scratch_word1]
    lsr x<partial>, x<chunk>, #12
    umull2 v<blocked_coeff0>.2d, v<neon_left1>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal v<blocked_coeff0>.2d, v<rotated>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff0>.2d, v<neon_left1>.2s, v<neon_right0>.s[2]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal2 v<blocked_coeff0>.2d, v<diagonal>.4s, v<neon_left0>.s[3]
    ldr q<first_square>, [sp, #240] // @slothy:reads=[scratch_word30,scratch_word31]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff0>.2d
    str q<square_sum>, [sp, #240] // @slothy:writes=[scratch_word30,scratch_word31]
    sub v<blocked_coeff0>.2d, v<first_square>.2d, v<blocked_coeff0>.2d
    umull v<blocked_coeff1>.2d, v<neon_left2>.2s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<blocked_coeff1>.2d, v<rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<blocked_coeff1>.2d, v<neon_left1>.4s, v<neon_right0>.s[2]
    umlal v<blocked_coeff1>.2d, v<rotated>.2s, v<neon_right0>.s[3]
    ushl v<diagonal>.4s, v<neon_left1>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff1>.2d, v<diagonal>.2s, v<neon_left1>.s[0]
    ldr q<first_square>, [sp, #256] // @slothy:reads=[scratch_word32,scratch_word33]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff1>.2d
    str q<square_sum>, [sp, #256] // @slothy:writes=[scratch_word32,scratch_word33]
    sub v<blocked_coeff1>.2d, v<first_square>.2d, v<blocked_coeff1>.2d
    umull2 v<blocked_coeff2>.2d, v<neon_left2>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal v<blocked_coeff2>.2d, v<rotated>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff2>.2d, v<neon_left2>.2s, v<neon_right0>.s[2]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<blocked_coeff2>.2d, v<rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<blocked_coeff2>.2d, v<neon_left1>.4s, v<neon_right1>.s[0]
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff2>.2d, v<diagonal>.2s, v<neon_left1>.s[1]
    ldr q<first_square>, [sp, #272] // @slothy:reads=[scratch_word34,scratch_word35]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff2>.2d
    str q<square_sum>, [sp, #272] // @slothy:writes=[scratch_word34,scratch_word35]
    sub v<blocked_coeff2>.2d, v<first_square>.2d, v<blocked_coeff2>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #46
    str x<partial>, [sp, #16] // @slothy:writes=[scratch_word2]
    lsr x<partial>, x<chunk>, #18
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #40
    str x<partial>, [sp, #24] // @slothy:writes=[scratch_word3]
    lsr x<partial>, x<chunk>, #24
    umov x<even>, v<blocked_coeff2>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff2>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #34
    str x<partial>, [sp, #32] // @slothy:writes=[scratch_word4]
    lsr x<partial>, x<chunk>, #30
    umull v<blocked_coeff0>.2d, v<neon_left3>.2s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<blocked_coeff0>.2d, v<rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left2>.4s, v<neon_right0>.s[2]
    umlal v<blocked_coeff0>.2d, v<rotated>.2s, v<neon_right0>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left2>.2s, v<neon_right1>.s[0]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<blocked_coeff0>.2d, v<rotated>.4s, v<neon_right1>.s[1]
    ushl v<diagonal>.4s, v<neon_left1>.4s, v<diag_shift>.4s
    umlal2 v<blocked_coeff0>.2d, v<diagonal>.4s, v<neon_left1>.s[2]
    ldr q<first_square>, [sp, #288] // @slothy:reads=[scratch_word36,scratch_word37]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff0>.2d
    str q<square_sum>, [sp, #288] // @slothy:writes=[scratch_word36,scratch_word37]
    sub v<blocked_coeff0>.2d, v<first_square>.2d, v<blocked_coeff0>.2d
    umull2 v<blocked_coeff1>.2d, v<neon_left3>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal v<blocked_coeff1>.2d, v<rotated>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left3>.2s, v<neon_right0>.s[2]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<blocked_coeff1>.2d, v<rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left2>.4s, v<neon_right1>.s[0]
    umlal v<blocked_coeff1>.2d, v<rotated>.2s, v<neon_right1>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left2>.2s, v<neon_right1>.s[2]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal2 v<blocked_coeff1>.2d, v<diagonal>.4s, v<neon_left1>.s[3]
    ldr q<first_square>, [sp, #304] // @slothy:reads=[scratch_word38,scratch_word39]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff1>.2d
    str q<square_sum>, [sp, #304] // @slothy:writes=[scratch_word38,scratch_word39]
    sub v<blocked_coeff1>.2d, v<first_square>.2d, v<blocked_coeff1>.2d
    umull v<blocked_coeff2>.2d, v<neon_left4>.2s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<blocked_coeff2>.2d, v<rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<blocked_coeff2>.2d, v<neon_left3>.4s, v<neon_right0>.s[2]
    umlal v<blocked_coeff2>.2d, v<rotated>.2s, v<neon_right0>.s[3]
    umlal v<blocked_coeff2>.2d, v<neon_left3>.2s, v<neon_right1>.s[0]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<blocked_coeff2>.2d, v<rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<blocked_coeff2>.2d, v<neon_left2>.4s, v<neon_right1>.s[2]
    umlal v<blocked_coeff2>.2d, v<rotated>.2s, v<neon_right1>.s[3]
    ushl v<diagonal>.4s, v<neon_left2>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff2>.2d, v<diagonal>.2s, v<neon_left2>.s[0]
    ldr q<first_square>, [sp, #320] // @slothy:reads=[scratch_word40,scratch_word41]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff2>.2d
    str q<square_sum>, [sp, #320] // @slothy:writes=[scratch_word40,scratch_word41]
    sub v<blocked_coeff2>.2d, v<first_square>.2d, v<blocked_coeff2>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #28
    str x<partial>, [sp, #40] // @slothy:writes=[scratch_word5]
    lsr x<partial>, x<chunk>, #36
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #22
    str x<partial>, [sp, #48] // @slothy:writes=[scratch_word6]
    lsr x<partial>, x<chunk>, #42
    umov x<even>, v<blocked_coeff2>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff2>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #16
    str x<partial>, [sp, #56] // @slothy:writes=[scratch_word7]
    lsr x<partial>, x<chunk>, #48
    umull2 v<blocked_coeff0>.2d, v<neon_left4>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal v<blocked_coeff0>.2d, v<rotated>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff0>.2d, v<neon_left4>.2s, v<neon_right0>.s[2]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<blocked_coeff0>.2d, v<rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<blocked_coeff0>.2d, v<neon_left3>.4s, v<neon_right1>.s[0]
    umlal v<blocked_coeff0>.2d, v<rotated>.2s, v<neon_right1>.s[1]
    umlal v<blocked_coeff0>.2d, v<neon_left3>.2s, v<neon_right1>.s[2]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<blocked_coeff0>.2d, v<rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<blocked_coeff0>.2d, v<neon_left2>.4s, v<neon_right2>.s[0]
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff0>.2d, v<diagonal>.2s, v<neon_left2>.s[1]
    ldr q<first_square>, [sp, #336] // @slothy:reads=[scratch_word42,scratch_word43]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff0>.2d
    str q<square_sum>, [sp, #336] // @slothy:writes=[scratch_word42,scratch_word43]
    sub v<blocked_coeff0>.2d, v<first_square>.2d, v<blocked_coeff0>.2d
    umull v<blocked_coeff1>.2d, v<neon_left5>.2s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<blocked_coeff1>.2d, v<rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<blocked_coeff1>.2d, v<neon_left4>.4s, v<neon_right0>.s[2]
    umlal v<blocked_coeff1>.2d, v<rotated>.2s, v<neon_right0>.s[3]
    umlal v<blocked_coeff1>.2d, v<neon_left4>.2s, v<neon_right1>.s[0]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<blocked_coeff1>.2d, v<rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<blocked_coeff1>.2d, v<neon_left3>.4s, v<neon_right1>.s[2]
    umlal v<blocked_coeff1>.2d, v<rotated>.2s, v<neon_right1>.s[3]
    umlal v<blocked_coeff1>.2d, v<neon_left3>.2s, v<neon_right2>.s[0]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<blocked_coeff1>.2d, v<rotated>.4s, v<neon_right2>.s[1]
    ushl v<diagonal>.4s, v<neon_left2>.4s, v<diag_shift>.4s
    umlal2 v<blocked_coeff1>.2d, v<diagonal>.4s, v<neon_left2>.s[2]
    ldr q<first_square>, [sp, #352] // @slothy:reads=[scratch_word44,scratch_word45]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff1>.2d
    str q<square_sum>, [sp, #352] // @slothy:writes=[scratch_word44,scratch_word45]
    sub v<blocked_coeff1>.2d, v<first_square>.2d, v<blocked_coeff1>.2d
    umull2 v<blocked_coeff2>.2d, v<neon_left5>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    umlal v<blocked_coeff2>.2d, v<rotated>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff2>.2d, v<neon_left5>.2s, v<neon_right0>.s[2]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<blocked_coeff2>.2d, v<rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<blocked_coeff2>.2d, v<neon_left4>.4s, v<neon_right1>.s[0]
    umlal v<blocked_coeff2>.2d, v<rotated>.2s, v<neon_right1>.s[1]
    umlal v<blocked_coeff2>.2d, v<neon_left4>.2s, v<neon_right1>.s[2]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<blocked_coeff2>.2d, v<rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<blocked_coeff2>.2d, v<neon_left3>.4s, v<neon_right2>.s[0]
    umlal v<blocked_coeff2>.2d, v<rotated>.2s, v<neon_right2>.s[1]
    umlal v<blocked_coeff2>.2d, v<neon_left3>.2s, v<neon_right2>.s[2]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal2 v<blocked_coeff2>.2d, v<diagonal>.4s, v<neon_left2>.s[3]
    ldr q<first_square>, [sp, #368] // @slothy:reads=[scratch_word46,scratch_word47]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff2>.2d
    str q<square_sum>, [sp, #368] // @slothy:writes=[scratch_word46,scratch_word47]
    sub v<blocked_coeff2>.2d, v<first_square>.2d, v<blocked_coeff2>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #10
    str x<partial>, [sp, #64] // @slothy:writes=[scratch_word8]
    lsr x<partial>, x<chunk>, #54
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #4
    umov x<even>, v<blocked_coeff2>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff2>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #62
    str x<partial>, [sp, #72] // @slothy:writes=[scratch_word9]
    lsr x<partial>, x<chunk>, #2
    umull v<blocked_coeff0>.2d, v<neon_left6>.2s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    umlal2 v<blocked_coeff0>.2d, v<rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left5>.4s, v<neon_right0>.s[2]
    umlal v<blocked_coeff0>.2d, v<rotated>.2s, v<neon_right0>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left5>.2s, v<neon_right1>.s[0]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<blocked_coeff0>.2d, v<rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left4>.4s, v<neon_right1>.s[2]
    umlal v<blocked_coeff0>.2d, v<rotated>.2s, v<neon_right1>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left4>.2s, v<neon_right2>.s[0]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<blocked_coeff0>.2d, v<rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left3>.4s, v<neon_right2>.s[2]
    umlal v<blocked_coeff0>.2d, v<rotated>.2s, v<neon_right2>.s[3]
    ushl v<diagonal>.4s, v<neon_left3>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff0>.2d, v<diagonal>.2s, v<neon_left3>.s[0]
    ldr q<first_square>, [sp, #384] // @slothy:reads=[scratch_word48,scratch_word49]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff0>.2d
    str q<square_sum>, [sp, #384] // @slothy:writes=[scratch_word48,scratch_word49]
    sub v<blocked_coeff0>.2d, v<first_square>.2d, v<blocked_coeff0>.2d
    umull2 v<blocked_coeff1>.2d, v<neon_left6>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<blocked_coeff1>.2d, v<rotated>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left6>.2s, v<neon_right0>.s[2]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    umlal2 v<blocked_coeff1>.2d, v<rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left5>.4s, v<neon_right1>.s[0]
    umlal v<blocked_coeff1>.2d, v<rotated>.2s, v<neon_right1>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left5>.2s, v<neon_right1>.s[2]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<blocked_coeff1>.2d, v<rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left4>.4s, v<neon_right2>.s[0]
    umlal v<blocked_coeff1>.2d, v<rotated>.2s, v<neon_right2>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left4>.2s, v<neon_right2>.s[2]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<blocked_coeff1>.2d, v<rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left3>.4s, v<neon_right3>.s[0]
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff1>.2d, v<diagonal>.2s, v<neon_left3>.s[1]
    ldr q<first_square>, [sp, #400] // @slothy:reads=[scratch_word50,scratch_word51]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff1>.2d
    str q<square_sum>, [sp, #400] // @slothy:writes=[scratch_word50,scratch_word51]
    sub v<blocked_coeff1>.2d, v<first_square>.2d, v<blocked_coeff1>.2d
    umull2 v<blocked_coeff2>.2d, v<neon_left6>.4s, v<neon_right0>.s[2]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<blocked_coeff2>.2d, v<rotated>.2s, v<neon_right0>.s[3]
    umlal v<blocked_coeff2>.2d, v<neon_left6>.2s, v<neon_right1>.s[0]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    umlal2 v<blocked_coeff2>.2d, v<rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<blocked_coeff2>.2d, v<neon_left5>.4s, v<neon_right1>.s[2]
    umlal v<blocked_coeff2>.2d, v<rotated>.2s, v<neon_right1>.s[3]
    umlal v<blocked_coeff2>.2d, v<neon_left5>.2s, v<neon_right2>.s[0]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<blocked_coeff2>.2d, v<rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<blocked_coeff2>.2d, v<neon_left4>.4s, v<neon_right2>.s[2]
    umlal v<blocked_coeff2>.2d, v<rotated>.2s, v<neon_right2>.s[3]
    umlal v<blocked_coeff2>.2d, v<neon_left4>.2s, v<neon_right3>.s[0]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<blocked_coeff2>.2d, v<rotated>.4s, v<neon_right3>.s[1]
    ushl v<diagonal>.4s, v<neon_left3>.4s, v<diag_shift>.4s
    umlal2 v<blocked_coeff2>.2d, v<diagonal>.4s, v<neon_left3>.s[2]
    ldr q<first_square>, [sp, #416] // @slothy:reads=[scratch_word52,scratch_word53]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff2>.2d
    str q<square_sum>, [sp, #416] // @slothy:writes=[scratch_word52,scratch_word53]
    sub v<blocked_coeff2>.2d, v<first_square>.2d, v<blocked_coeff2>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #56
    str x<partial>, [sp, #80] // @slothy:writes=[scratch_word10]
    lsr x<partial>, x<chunk>, #8
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #50
    str x<partial>, [sp, #88] // @slothy:writes=[scratch_word11]
    lsr x<partial>, x<chunk>, #14
    umov x<even>, v<blocked_coeff2>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff2>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #44
    str x<partial>, [sp, #96] // @slothy:writes=[scratch_word12]
    lsr x<partial>, x<chunk>, #20
    umull2 v<blocked_coeff0>.2d, v<neon_left6>.4s, v<neon_right1>.s[0]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<blocked_coeff0>.2d, v<rotated>.2s, v<neon_right1>.s[1]
    umlal v<blocked_coeff0>.2d, v<neon_left6>.2s, v<neon_right1>.s[2]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    umlal2 v<blocked_coeff0>.2d, v<rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<blocked_coeff0>.2d, v<neon_left5>.4s, v<neon_right2>.s[0]
    umlal v<blocked_coeff0>.2d, v<rotated>.2s, v<neon_right2>.s[1]
    umlal v<blocked_coeff0>.2d, v<neon_left5>.2s, v<neon_right2>.s[2]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<blocked_coeff0>.2d, v<rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<blocked_coeff0>.2d, v<neon_left4>.4s, v<neon_right3>.s[0]
    umlal v<blocked_coeff0>.2d, v<rotated>.2s, v<neon_right3>.s[1]
    umlal v<blocked_coeff0>.2d, v<neon_left4>.2s, v<neon_right3>.s[2]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal2 v<blocked_coeff0>.2d, v<diagonal>.4s, v<neon_left3>.s[3]
    ldr q<first_square>, [sp, #432] // @slothy:reads=[scratch_word54,scratch_word55]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff0>.2d
    str q<square_sum>, [sp, #432] // @slothy:writes=[scratch_word54,scratch_word55]
    sub v<blocked_coeff0>.2d, v<first_square>.2d, v<blocked_coeff0>.2d
    umull2 v<blocked_coeff1>.2d, v<neon_left6>.4s, v<neon_right1>.s[2]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<blocked_coeff1>.2d, v<rotated>.2s, v<neon_right1>.s[3]
    umlal v<blocked_coeff1>.2d, v<neon_left6>.2s, v<neon_right2>.s[0]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    umlal2 v<blocked_coeff1>.2d, v<rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<blocked_coeff1>.2d, v<neon_left5>.4s, v<neon_right2>.s[2]
    umlal v<blocked_coeff1>.2d, v<rotated>.2s, v<neon_right2>.s[3]
    umlal v<blocked_coeff1>.2d, v<neon_left5>.2s, v<neon_right3>.s[0]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<blocked_coeff1>.2d, v<rotated>.4s, v<neon_right3>.s[1]
    umlal2 v<blocked_coeff1>.2d, v<neon_left4>.4s, v<neon_right3>.s[2]
    umlal v<blocked_coeff1>.2d, v<rotated>.2s, v<neon_right3>.s[3]
    ushl v<diagonal>.4s, v<neon_left4>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff1>.2d, v<diagonal>.2s, v<neon_left4>.s[0]
    ldr q<first_square>, [sp, #448] // @slothy:reads=[scratch_word56,scratch_word57]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff1>.2d
    str q<square_sum>, [sp, #448] // @slothy:writes=[scratch_word56,scratch_word57]
    sub v<blocked_coeff1>.2d, v<first_square>.2d, v<blocked_coeff1>.2d
    umull2 v<blocked_coeff2>.2d, v<neon_left6>.4s, v<neon_right2>.s[0]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<blocked_coeff2>.2d, v<rotated>.2s, v<neon_right2>.s[1]
    umlal v<blocked_coeff2>.2d, v<neon_left6>.2s, v<neon_right2>.s[2]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    umlal2 v<blocked_coeff2>.2d, v<rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<blocked_coeff2>.2d, v<neon_left5>.4s, v<neon_right3>.s[0]
    umlal v<blocked_coeff2>.2d, v<rotated>.2s, v<neon_right3>.s[1]
    umlal v<blocked_coeff2>.2d, v<neon_left5>.2s, v<neon_right3>.s[2]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<blocked_coeff2>.2d, v<rotated>.4s, v<neon_right3>.s[3]
    umlal2 v<blocked_coeff2>.2d, v<neon_left4>.4s, v<neon_right4>.s[0]
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff2>.2d, v<diagonal>.2s, v<neon_left4>.s[1]
    ldr q<first_square>, [sp, #464] // @slothy:reads=[scratch_word58,scratch_word59]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff2>.2d
    str q<square_sum>, [sp, #464] // @slothy:writes=[scratch_word58,scratch_word59]
    sub v<blocked_coeff2>.2d, v<first_square>.2d, v<blocked_coeff2>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #38
    str x<partial>, [sp, #104] // @slothy:writes=[scratch_word13]
    lsr x<partial>, x<chunk>, #26
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #32
    str x<partial>, [sp, #112] // @slothy:writes=[scratch_word14]
    lsr x<partial>, x<chunk>, #32
    umov x<even>, v<blocked_coeff2>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff2>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #26
    str x<partial>, [sp, #120] // @slothy:writes=[scratch_word15]
    lsr x<partial>, x<chunk>, #38
    umull2 v<blocked_coeff0>.2d, v<neon_left6>.4s, v<neon_right2>.s[2]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<blocked_coeff0>.2d, v<rotated>.2s, v<neon_right2>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left6>.2s, v<neon_right3>.s[0]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    umlal2 v<blocked_coeff0>.2d, v<rotated>.4s, v<neon_right3>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left5>.4s, v<neon_right3>.s[2]
    umlal v<blocked_coeff0>.2d, v<rotated>.2s, v<neon_right3>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left5>.2s, v<neon_right4>.s[0]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<blocked_coeff0>.2d, v<rotated>.4s, v<neon_right4>.s[1]
    ushl v<diagonal>.4s, v<neon_left4>.4s, v<diag_shift>.4s
    umlal2 v<blocked_coeff0>.2d, v<diagonal>.4s, v<neon_left4>.s[2]
    ldr q<first_square>, [sp, #480] // @slothy:reads=[scratch_word60,scratch_word61]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff0>.2d
    str q<square_sum>, [sp, #480] // @slothy:writes=[scratch_word60,scratch_word61]
    sub v<blocked_coeff0>.2d, v<first_square>.2d, v<blocked_coeff0>.2d
    umull2 v<blocked_coeff1>.2d, v<neon_left6>.4s, v<neon_right3>.s[0]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<blocked_coeff1>.2d, v<rotated>.2s, v<neon_right3>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left6>.2s, v<neon_right3>.s[2]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    umlal2 v<blocked_coeff1>.2d, v<rotated>.4s, v<neon_right3>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left5>.4s, v<neon_right4>.s[0]
    umlal v<blocked_coeff1>.2d, v<rotated>.2s, v<neon_right4>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left5>.2s, v<neon_right4>.s[2]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal2 v<blocked_coeff1>.2d, v<diagonal>.4s, v<neon_left4>.s[3]
    ldr q<first_square>, [sp, #496] // @slothy:reads=[scratch_word62,scratch_word63]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff1>.2d
    str q<square_sum>, [sp, #496] // @slothy:writes=[scratch_word62,scratch_word63]
    sub v<blocked_coeff1>.2d, v<first_square>.2d, v<blocked_coeff1>.2d
    umull2 v<blocked_coeff2>.2d, v<neon_left6>.4s, v<neon_right3>.s[2]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<blocked_coeff2>.2d, v<rotated>.2s, v<neon_right3>.s[3]
    umlal v<blocked_coeff2>.2d, v<neon_left6>.2s, v<neon_right4>.s[0]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    umlal2 v<blocked_coeff2>.2d, v<rotated>.4s, v<neon_right4>.s[1]
    umlal2 v<blocked_coeff2>.2d, v<neon_left5>.4s, v<neon_right4>.s[2]
    umlal v<blocked_coeff2>.2d, v<rotated>.2s, v<neon_right4>.s[3]
    ushl v<diagonal>.4s, v<neon_left5>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff2>.2d, v<diagonal>.2s, v<neon_left5>.s[0]
    ldr q<first_square>, [sp, #512] // @slothy:reads=[scratch_word64,scratch_word65]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff2>.2d
    str q<square_sum>, [sp, #512] // @slothy:writes=[scratch_word64,scratch_word65]
    sub v<blocked_coeff2>.2d, v<first_square>.2d, v<blocked_coeff2>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #20
    str x<partial>, [sp, #128] // @slothy:writes=[scratch_word16]
    lsr x<partial>, x<chunk>, #44
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #14
    str x<partial>, [sp, #136] // @slothy:writes=[scratch_word17]
    lsr x<partial>, x<chunk>, #50
    umov x<even>, v<blocked_coeff2>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff2>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #8
    str x<partial>, [sp, #144] // @slothy:writes=[scratch_word18]
    lsr x<partial>, x<chunk>, #56
    umull2 v<blocked_coeff0>.2d, v<neon_left6>.4s, v<neon_right4>.s[0]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<blocked_coeff0>.2d, v<rotated>.2s, v<neon_right4>.s[1]
    umlal v<blocked_coeff0>.2d, v<neon_left6>.2s, v<neon_right4>.s[2]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    umlal2 v<blocked_coeff0>.2d, v<rotated>.4s, v<neon_right4>.s[3]
    umlal2 v<blocked_coeff0>.2d, v<neon_left5>.4s, v<neon_right5>.s[0]
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff0>.2d, v<diagonal>.2s, v<neon_left5>.s[1]
    ldr q<first_square>, [sp, #528] // @slothy:reads=[scratch_word66,scratch_word67]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff0>.2d
    str q<square_sum>, [sp, #528] // @slothy:writes=[scratch_word66,scratch_word67]
    sub v<blocked_coeff0>.2d, v<first_square>.2d, v<blocked_coeff0>.2d
    umull2 v<blocked_coeff1>.2d, v<neon_left6>.4s, v<neon_right4>.s[2]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<blocked_coeff1>.2d, v<rotated>.2s, v<neon_right4>.s[3]
    umlal v<blocked_coeff1>.2d, v<neon_left6>.2s, v<neon_right5>.s[0]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    umlal2 v<blocked_coeff1>.2d, v<rotated>.4s, v<neon_right5>.s[1]
    ushl v<diagonal>.4s, v<neon_left5>.4s, v<diag_shift>.4s
    umlal2 v<blocked_coeff1>.2d, v<diagonal>.4s, v<neon_left5>.s[2]
    ldr q<first_square>, [sp, #544] // @slothy:reads=[scratch_word68,scratch_word69]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff1>.2d
    str q<square_sum>, [sp, #544] // @slothy:writes=[scratch_word68,scratch_word69]
    sub v<blocked_coeff1>.2d, v<first_square>.2d, v<blocked_coeff1>.2d
    umull2 v<blocked_coeff2>.2d, v<neon_left6>.4s, v<neon_right5>.s[0]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<blocked_coeff2>.2d, v<rotated>.2s, v<neon_right5>.s[1]
    umlal v<blocked_coeff2>.2d, v<neon_left6>.2s, v<neon_right5>.s[2]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal2 v<blocked_coeff2>.2d, v<diagonal>.4s, v<neon_left5>.s[3]
    ldr q<first_square>, [sp, #560] // @slothy:reads=[scratch_word70,scratch_word71]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff2>.2d
    str q<square_sum>, [sp, #560] // @slothy:writes=[scratch_word70,scratch_word71]
    sub v<blocked_coeff2>.2d, v<first_square>.2d, v<blocked_coeff2>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #2
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #60
    str x<partial>, [sp, #152] // @slothy:writes=[scratch_word19]
    lsr x<partial>, x<chunk>, #4
    umov x<even>, v<blocked_coeff2>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff2>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #54
    str x<partial>, [sp, #160] // @slothy:writes=[scratch_word20]
    lsr x<partial>, x<chunk>, #10
    umull2 v<blocked_coeff0>.2d, v<neon_left6>.4s, v<neon_right5>.s[2]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<blocked_coeff0>.2d, v<rotated>.2s, v<neon_right5>.s[3]
    ushl v<diagonal>.4s, v<neon_left6>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff0>.2d, v<diagonal>.2s, v<neon_left6>.s[0]
    ldr q<first_square>, [sp, #576] // @slothy:reads=[scratch_word72,scratch_word73]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff0>.2d
    str q<square_sum>, [sp, #576] // @slothy:writes=[scratch_word72,scratch_word73]
    sub v<blocked_coeff0>.2d, v<first_square>.2d, v<blocked_coeff0>.2d
    umull2 v<blocked_coeff1>.2d, v<neon_left6>.4s, v<neon_right6>.s[0]
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff1>.2d, v<diagonal>.2s, v<neon_left6>.s[1]
    ldr q<first_square>, [sp, #592] // @slothy:reads=[scratch_word74,scratch_word75]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff1>.2d
    str q<square_sum>, [sp, #592] // @slothy:writes=[scratch_word74,scratch_word75]
    sub v<blocked_coeff1>.2d, v<first_square>.2d, v<blocked_coeff1>.2d
    ushl v<diagonal>.4s, v<neon_left6>.4s, v<diag_shift>.4s
    umull2 v<blocked_coeff2>.2d, v<diagonal>.4s, v<neon_left6>.s[2]
    ldr q<first_square>, [sp, #608] // @slothy:reads=[scratch_word76,scratch_word77]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff2>.2d
    str q<square_sum>, [sp, #608] // @slothy:writes=[scratch_word76,scratch_word77]
    sub v<blocked_coeff2>.2d, v<first_square>.2d, v<blocked_coeff2>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #48
    str x<partial>, [sp, #168] // @slothy:writes=[scratch_word21]
    lsr x<partial>, x<chunk>, #16
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #42
    str x<partial>, [sp, #176] // @slothy:writes=[scratch_word22]
    lsr x<partial>, x<chunk>, #22
    umov x<even>, v<blocked_coeff2>.d[0]
    add x<even>, x<even>, x<carry>
    orr x<partial>, x<partial>, x<even>, lsl #36
    str x<partial>, [sp, #184] // @slothy:writes=[scratch_word23]
slothy_zone2_end:

// Reduce the signed real product and correct its sign without branches.
slothy_zone3_begin:
    movz x3, #41
    ldr x<low_digit>, [sp, #0] // @slothy:reads=[scratch_word0]
    ldr x<top_digit>, [sp, #88] // @slothy:reads=[scratch_word11]
    mul x4, x<low_digit>, x3
    adds x<top_digit>, x<top_digit>, x4, lsl #54
    str x<top_digit>, [sp, #88] // @slothy:writes=[scratch_word11]
    orr x3, x3, x3, lsl #32
    dup v<factor>.2d, x3
    ldr q<digits>, [sp, #0] // @slothy:reads=[scratch_word0,scratch_word1]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair0>.2d, v<bottom>.2d, #54
    ushr v<high_pair0>.2d, v<bottom>.2d, #10
    shl v<top>.2d, v<top>.2d, #22
    add v<high_pair0>.2d, v<high_pair0>.2d, v<top>.2d
    ldr q<digits>, [sp, #16] // @slothy:reads=[scratch_word2,scratch_word3]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair1>.2d, v<bottom>.2d, #54
    ushr v<high_pair1>.2d, v<bottom>.2d, #10
    shl v<top>.2d, v<top>.2d, #22
    add v<high_pair1>.2d, v<high_pair1>.2d, v<top>.2d
    ldr q<digits>, [sp, #32] // @slothy:reads=[scratch_word4,scratch_word5]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair2>.2d, v<bottom>.2d, #54
    ushr v<high_pair2>.2d, v<bottom>.2d, #10
    shl v<top>.2d, v<top>.2d, #22
    add v<high_pair2>.2d, v<high_pair2>.2d, v<top>.2d
    ldr q<digits>, [sp, #48] // @slothy:reads=[scratch_word6,scratch_word7]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair3>.2d, v<bottom>.2d, #54
    ushr v<high_pair3>.2d, v<bottom>.2d, #10
    shl v<top>.2d, v<top>.2d, #22
    add v<high_pair3>.2d, v<high_pair3>.2d, v<top>.2d
    ldr q<digits>, [sp, #64] // @slothy:reads=[scratch_word8,scratch_word9]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair4>.2d, v<bottom>.2d, #54
    ushr v<high_pair4>.2d, v<bottom>.2d, #10
    shl v<top>.2d, v<top>.2d, #22
    add v<high_pair4>.2d, v<high_pair4>.2d, v<top>.2d
    ldr q<digits>, [sp, #80] // @slothy:reads=[scratch_word10,scratch_word11]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair5>.2d, v<bottom>.2d, #54
    ushr v<high_pair5>.2d, v<bottom>.2d, #10
    shl v<top>.2d, v<top>.2d, #22
    add v<high_pair5>.2d, v<high_pair5>.2d, v<top>.2d
    umov x4, v<low_pair0>.d[1]
    ldr x<high_0>, [sp, #96] // @slothy:reads=[scratch_word12]
    adcs x<high_0>, x<high_0>, x4
    umov x4, v<low_pair1>.d[0]
    ldr x<high_1>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<high_1>, x<high_1>, x4
    umov x4, v<low_pair1>.d[1]
    ldr x<high_2>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<high_2>, x<high_2>, x4
    umov x4, v<low_pair2>.d[0]
    ldr x<high_3>, [sp, #120] // @slothy:reads=[scratch_word15]
    adcs x<high_3>, x<high_3>, x4
    umov x4, v<low_pair2>.d[1]
    ldr x<high_4>, [sp, #128] // @slothy:reads=[scratch_word16]
    adcs x<high_4>, x<high_4>, x4
    umov x4, v<low_pair3>.d[0]
    ldr x<high_5>, [sp, #136] // @slothy:reads=[scratch_word17]
    adcs x<high_5>, x<high_5>, x4
    umov x4, v<low_pair3>.d[1]
    ldr x<high_6>, [sp, #144] // @slothy:reads=[scratch_word18]
    adcs x<high_6>, x<high_6>, x4
    umov x4, v<low_pair4>.d[0]
    ldr x<high_7>, [sp, #152] // @slothy:reads=[scratch_word19]
    adcs x<high_7>, x<high_7>, x4
    umov x4, v<low_pair4>.d[1]
    ldr x<high_8>, [sp, #160] // @slothy:reads=[scratch_word20]
    adcs x<high_8>, x<high_8>, x4
    umov x4, v<low_pair5>.d[0]
    ldr x<high_9>, [sp, #168] // @slothy:reads=[scratch_word21]
    adcs x<high_9>, x<high_9>, x4
    umov x4, v<low_pair5>.d[1]
    ldr x<high_10>, [sp, #176] // @slothy:reads=[scratch_word22]
    adcs x<high_10>, x<high_10>, x4
    ldr x<high_11>, [sp, #184] // @slothy:reads=[scratch_word23]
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
    movz x<modulus_top>, #2624, lsl #48
    subs x4, x4, x<modulus_top>
    cset x4, cs
    asr x3, x<high_11>, #63
    orr x4, x4, x3
    msub x<high_11>, x4, x<modulus_top>, x<high_11>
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
    adcs x<high_9>, x<high_9>, x3
    str x<high_9>, [x0, #72] // @slothy:writes=[field_buffers]
    adcs x<high_10>, x<high_10>, x3
    str x<high_10>, [x0, #80] // @slothy:writes=[field_buffers]
    adc x<high_11>, x<high_11>, x3
    str x<high_11>, [x0, #88] // @slothy:writes=[field_buffers]
slothy_zone3_end:

// Square the uncarried input sum and cancel the two individual squares.
slothy_zone4_begin:
    ldr q<neon_left0>, [sp, #624] // @slothy:reads=[scratch_word78,scratch_word79]
    ldr q<neon_left1>, [sp, #640] // @slothy:reads=[scratch_word80,scratch_word81]
    ldr q<neon_left2>, [sp, #656] // @slothy:reads=[scratch_word82,scratch_word83]
    ldr q<neon_left3>, [sp, #672] // @slothy:reads=[scratch_word84,scratch_word85]
    ldr q<neon_left4>, [sp, #688] // @slothy:reads=[scratch_word86,scratch_word87]
    ldr q<neon_left5>, [sp, #704] // @slothy:reads=[scratch_word88,scratch_word89]
    ldr q<neon_left6>, [sp, #720] // @slothy:reads=[scratch_word90,scratch_word91]
    ldr q<neon_extra0>, [sp, #736] // @slothy:reads=[scratch_word92,scratch_word93]
    ldr q<neon_extra1>, [sp, #752] // @slothy:reads=[scratch_word94,scratch_word95]
    ldr q<neon_extra2>, [sp, #768] // @slothy:reads=[scratch_word96,scratch_word97]
    ldr q<neon_extra3>, [sp, #784] // @slothy:reads=[scratch_word98,scratch_word99]
    ldr q<neon_extra4>, [sp, #800] // @slothy:reads=[scratch_word100,scratch_word101]
    ldr q<neon_extra5>, [sp, #816] // @slothy:reads=[scratch_word102,scratch_word103]
    ldr q<neon_extra6>, [sp, #832] // @slothy:reads=[scratch_word104,scratch_word105]
    add v<neon_left0>.4s, v<neon_left0>.4s, v<neon_extra0>.4s
    add v<neon_left1>.4s, v<neon_left1>.4s, v<neon_extra1>.4s
    add v<neon_left2>.4s, v<neon_left2>.4s, v<neon_extra2>.4s
    add v<neon_left3>.4s, v<neon_left3>.4s, v<neon_extra3>.4s
    add v<neon_left4>.4s, v<neon_left4>.4s, v<neon_extra4>.4s
    add v<neon_left5>.4s, v<neon_left5>.4s, v<neon_extra5>.4s
    add v<neon_left6>.4s, v<neon_left6>.4s, v<neon_extra6>.4s
    shl v<neon_right0>.4s, v<neon_left0>.4s, #1
    shl v<neon_right1>.4s, v<neon_left1>.4s, #1
    shl v<neon_right2>.4s, v<neon_left2>.4s, #1
    shl v<neon_right3>.4s, v<neon_left3>.4s, #1
    shl v<neon_right4>.4s, v<neon_left4>.4s, #1
    shl v<neon_right5>.4s, v<neon_left5>.4s, #1
    shl v<neon_right6>.4s, v<neon_left6>.4s, #1
    movi v<neon_zero>.16b, #0
    ext v<neon_first>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    mov x<diag_shift>, #0x100000000
    dup v<diag_shift>.2d, x<diag_shift>
    mov x<carry>, #0
    ushl v<diagonal>.4s, v<neon_left0>.4s, v<diag_shift>.4s
    umull v<blocked_coeff0>.2d, v<diagonal>.2s, v<neon_left0>.s[0]
    ldr q<square_sum>, [sp, #192] // @slothy:reads=[scratch_word24,scratch_word25]
    sub v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<square_sum>.2d
    umull2 v<blocked_coeff1>.2d, v<neon_left0>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff1>.2d, v<diagonal>.2s, v<neon_left0>.s[1]
    ldr q<square_sum>, [sp, #208] // @slothy:reads=[scratch_word26,scratch_word27]
    sub v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<square_sum>.2d
    umull v<blocked_coeff2>.2d, v<neon_left1>.2s, v<neon_right0>.s[0]
    umlal2 v<blocked_coeff2>.2d, v<rotated>.4s, v<neon_right0>.s[1]
    ushl v<diagonal>.4s, v<neon_left0>.4s, v<diag_shift>.4s
    umlal2 v<blocked_coeff2>.2d, v<diagonal>.4s, v<neon_left0>.s[2]
    ldr q<square_sum>, [sp, #224] // @slothy:reads=[scratch_word28,scratch_word29]
    sub v<blocked_coeff2>.2d, v<blocked_coeff2>.2d, v<square_sum>.2d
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
    str x<partial>, [sp, #0] // @slothy:writes=[scratch_word0]
    lsr x<partial>, x<chunk>, #6
    umov x<even>, v<blocked_coeff2>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff2>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #52
    str x<partial>, [sp, #8] // @slothy:writes=[scratch_word1]
    lsr x<partial>, x<chunk>, #12
    umull2 v<blocked_coeff0>.2d, v<neon_left1>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal v<blocked_coeff0>.2d, v<rotated>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff0>.2d, v<neon_left1>.2s, v<neon_right0>.s[2]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal2 v<blocked_coeff0>.2d, v<diagonal>.4s, v<neon_left0>.s[3]
    ldr q<square_sum>, [sp, #240] // @slothy:reads=[scratch_word30,scratch_word31]
    sub v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<square_sum>.2d
    umull v<blocked_coeff1>.2d, v<neon_left2>.2s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<blocked_coeff1>.2d, v<rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<blocked_coeff1>.2d, v<neon_left1>.4s, v<neon_right0>.s[2]
    umlal v<blocked_coeff1>.2d, v<rotated>.2s, v<neon_right0>.s[3]
    ushl v<diagonal>.4s, v<neon_left1>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff1>.2d, v<diagonal>.2s, v<neon_left1>.s[0]
    ldr q<square_sum>, [sp, #256] // @slothy:reads=[scratch_word32,scratch_word33]
    sub v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<square_sum>.2d
    umull2 v<blocked_coeff2>.2d, v<neon_left2>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal v<blocked_coeff2>.2d, v<rotated>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff2>.2d, v<neon_left2>.2s, v<neon_right0>.s[2]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<blocked_coeff2>.2d, v<rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<blocked_coeff2>.2d, v<neon_left1>.4s, v<neon_right1>.s[0]
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff2>.2d, v<diagonal>.2s, v<neon_left1>.s[1]
    ldr q<square_sum>, [sp, #272] // @slothy:reads=[scratch_word34,scratch_word35]
    sub v<blocked_coeff2>.2d, v<blocked_coeff2>.2d, v<square_sum>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #46
    str x<partial>, [sp, #16] // @slothy:writes=[scratch_word2]
    lsr x<partial>, x<chunk>, #18
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #40
    str x<partial>, [sp, #24] // @slothy:writes=[scratch_word3]
    lsr x<partial>, x<chunk>, #24
    umov x<even>, v<blocked_coeff2>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff2>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #34
    str x<partial>, [sp, #32] // @slothy:writes=[scratch_word4]
    lsr x<partial>, x<chunk>, #30
    umull v<blocked_coeff0>.2d, v<neon_left3>.2s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<blocked_coeff0>.2d, v<rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left2>.4s, v<neon_right0>.s[2]
    umlal v<blocked_coeff0>.2d, v<rotated>.2s, v<neon_right0>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left2>.2s, v<neon_right1>.s[0]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<blocked_coeff0>.2d, v<rotated>.4s, v<neon_right1>.s[1]
    ushl v<diagonal>.4s, v<neon_left1>.4s, v<diag_shift>.4s
    umlal2 v<blocked_coeff0>.2d, v<diagonal>.4s, v<neon_left1>.s[2]
    ldr q<square_sum>, [sp, #288] // @slothy:reads=[scratch_word36,scratch_word37]
    sub v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<square_sum>.2d
    umull2 v<blocked_coeff1>.2d, v<neon_left3>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal v<blocked_coeff1>.2d, v<rotated>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left3>.2s, v<neon_right0>.s[2]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<blocked_coeff1>.2d, v<rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left2>.4s, v<neon_right1>.s[0]
    umlal v<blocked_coeff1>.2d, v<rotated>.2s, v<neon_right1>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left2>.2s, v<neon_right1>.s[2]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal2 v<blocked_coeff1>.2d, v<diagonal>.4s, v<neon_left1>.s[3]
    ldr q<square_sum>, [sp, #304] // @slothy:reads=[scratch_word38,scratch_word39]
    sub v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<square_sum>.2d
    umull v<blocked_coeff2>.2d, v<neon_left4>.2s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<blocked_coeff2>.2d, v<rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<blocked_coeff2>.2d, v<neon_left3>.4s, v<neon_right0>.s[2]
    umlal v<blocked_coeff2>.2d, v<rotated>.2s, v<neon_right0>.s[3]
    umlal v<blocked_coeff2>.2d, v<neon_left3>.2s, v<neon_right1>.s[0]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<blocked_coeff2>.2d, v<rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<blocked_coeff2>.2d, v<neon_left2>.4s, v<neon_right1>.s[2]
    umlal v<blocked_coeff2>.2d, v<rotated>.2s, v<neon_right1>.s[3]
    ushl v<diagonal>.4s, v<neon_left2>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff2>.2d, v<diagonal>.2s, v<neon_left2>.s[0]
    ldr q<square_sum>, [sp, #320] // @slothy:reads=[scratch_word40,scratch_word41]
    sub v<blocked_coeff2>.2d, v<blocked_coeff2>.2d, v<square_sum>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #28
    str x<partial>, [sp, #40] // @slothy:writes=[scratch_word5]
    lsr x<partial>, x<chunk>, #36
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #22
    str x<partial>, [sp, #48] // @slothy:writes=[scratch_word6]
    lsr x<partial>, x<chunk>, #42
    umov x<even>, v<blocked_coeff2>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff2>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #16
    str x<partial>, [sp, #56] // @slothy:writes=[scratch_word7]
    lsr x<partial>, x<chunk>, #48
    umull2 v<blocked_coeff0>.2d, v<neon_left4>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal v<blocked_coeff0>.2d, v<rotated>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff0>.2d, v<neon_left4>.2s, v<neon_right0>.s[2]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<blocked_coeff0>.2d, v<rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<blocked_coeff0>.2d, v<neon_left3>.4s, v<neon_right1>.s[0]
    umlal v<blocked_coeff0>.2d, v<rotated>.2s, v<neon_right1>.s[1]
    umlal v<blocked_coeff0>.2d, v<neon_left3>.2s, v<neon_right1>.s[2]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<blocked_coeff0>.2d, v<rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<blocked_coeff0>.2d, v<neon_left2>.4s, v<neon_right2>.s[0]
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff0>.2d, v<diagonal>.2s, v<neon_left2>.s[1]
    ldr q<square_sum>, [sp, #336] // @slothy:reads=[scratch_word42,scratch_word43]
    sub v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<square_sum>.2d
    umull v<blocked_coeff1>.2d, v<neon_left5>.2s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<blocked_coeff1>.2d, v<rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<blocked_coeff1>.2d, v<neon_left4>.4s, v<neon_right0>.s[2]
    umlal v<blocked_coeff1>.2d, v<rotated>.2s, v<neon_right0>.s[3]
    umlal v<blocked_coeff1>.2d, v<neon_left4>.2s, v<neon_right1>.s[0]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<blocked_coeff1>.2d, v<rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<blocked_coeff1>.2d, v<neon_left3>.4s, v<neon_right1>.s[2]
    umlal v<blocked_coeff1>.2d, v<rotated>.2s, v<neon_right1>.s[3]
    umlal v<blocked_coeff1>.2d, v<neon_left3>.2s, v<neon_right2>.s[0]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<blocked_coeff1>.2d, v<rotated>.4s, v<neon_right2>.s[1]
    ushl v<diagonal>.4s, v<neon_left2>.4s, v<diag_shift>.4s
    umlal2 v<blocked_coeff1>.2d, v<diagonal>.4s, v<neon_left2>.s[2]
    ldr q<square_sum>, [sp, #352] // @slothy:reads=[scratch_word44,scratch_word45]
    sub v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<square_sum>.2d
    umull2 v<blocked_coeff2>.2d, v<neon_left5>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    umlal v<blocked_coeff2>.2d, v<rotated>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff2>.2d, v<neon_left5>.2s, v<neon_right0>.s[2]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<blocked_coeff2>.2d, v<rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<blocked_coeff2>.2d, v<neon_left4>.4s, v<neon_right1>.s[0]
    umlal v<blocked_coeff2>.2d, v<rotated>.2s, v<neon_right1>.s[1]
    umlal v<blocked_coeff2>.2d, v<neon_left4>.2s, v<neon_right1>.s[2]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<blocked_coeff2>.2d, v<rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<blocked_coeff2>.2d, v<neon_left3>.4s, v<neon_right2>.s[0]
    umlal v<blocked_coeff2>.2d, v<rotated>.2s, v<neon_right2>.s[1]
    umlal v<blocked_coeff2>.2d, v<neon_left3>.2s, v<neon_right2>.s[2]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal2 v<blocked_coeff2>.2d, v<diagonal>.4s, v<neon_left2>.s[3]
    ldr q<square_sum>, [sp, #368] // @slothy:reads=[scratch_word46,scratch_word47]
    sub v<blocked_coeff2>.2d, v<blocked_coeff2>.2d, v<square_sum>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #10
    str x<partial>, [sp, #64] // @slothy:writes=[scratch_word8]
    lsr x<partial>, x<chunk>, #54
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #4
    umov x<even>, v<blocked_coeff2>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff2>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #62
    str x<partial>, [sp, #72] // @slothy:writes=[scratch_word9]
    lsr x<partial>, x<chunk>, #2
    umull v<blocked_coeff0>.2d, v<neon_left6>.2s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    umlal2 v<blocked_coeff0>.2d, v<rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left5>.4s, v<neon_right0>.s[2]
    umlal v<blocked_coeff0>.2d, v<rotated>.2s, v<neon_right0>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left5>.2s, v<neon_right1>.s[0]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<blocked_coeff0>.2d, v<rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left4>.4s, v<neon_right1>.s[2]
    umlal v<blocked_coeff0>.2d, v<rotated>.2s, v<neon_right1>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left4>.2s, v<neon_right2>.s[0]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<blocked_coeff0>.2d, v<rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left3>.4s, v<neon_right2>.s[2]
    umlal v<blocked_coeff0>.2d, v<rotated>.2s, v<neon_right2>.s[3]
    ushl v<diagonal>.4s, v<neon_left3>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff0>.2d, v<diagonal>.2s, v<neon_left3>.s[0]
    ldr q<square_sum>, [sp, #384] // @slothy:reads=[scratch_word48,scratch_word49]
    sub v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<square_sum>.2d
    umull2 v<blocked_coeff1>.2d, v<neon_left6>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<blocked_coeff1>.2d, v<rotated>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left6>.2s, v<neon_right0>.s[2]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    umlal2 v<blocked_coeff1>.2d, v<rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left5>.4s, v<neon_right1>.s[0]
    umlal v<blocked_coeff1>.2d, v<rotated>.2s, v<neon_right1>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left5>.2s, v<neon_right1>.s[2]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<blocked_coeff1>.2d, v<rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left4>.4s, v<neon_right2>.s[0]
    umlal v<blocked_coeff1>.2d, v<rotated>.2s, v<neon_right2>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left4>.2s, v<neon_right2>.s[2]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<blocked_coeff1>.2d, v<rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left3>.4s, v<neon_right3>.s[0]
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff1>.2d, v<diagonal>.2s, v<neon_left3>.s[1]
    ldr q<square_sum>, [sp, #400] // @slothy:reads=[scratch_word50,scratch_word51]
    sub v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<square_sum>.2d
    umull2 v<blocked_coeff2>.2d, v<neon_left6>.4s, v<neon_right0>.s[2]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<blocked_coeff2>.2d, v<rotated>.2s, v<neon_right0>.s[3]
    umlal v<blocked_coeff2>.2d, v<neon_left6>.2s, v<neon_right1>.s[0]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    umlal2 v<blocked_coeff2>.2d, v<rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<blocked_coeff2>.2d, v<neon_left5>.4s, v<neon_right1>.s[2]
    umlal v<blocked_coeff2>.2d, v<rotated>.2s, v<neon_right1>.s[3]
    umlal v<blocked_coeff2>.2d, v<neon_left5>.2s, v<neon_right2>.s[0]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<blocked_coeff2>.2d, v<rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<blocked_coeff2>.2d, v<neon_left4>.4s, v<neon_right2>.s[2]
    umlal v<blocked_coeff2>.2d, v<rotated>.2s, v<neon_right2>.s[3]
    umlal v<blocked_coeff2>.2d, v<neon_left4>.2s, v<neon_right3>.s[0]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<blocked_coeff2>.2d, v<rotated>.4s, v<neon_right3>.s[1]
    ushl v<diagonal>.4s, v<neon_left3>.4s, v<diag_shift>.4s
    umlal2 v<blocked_coeff2>.2d, v<diagonal>.4s, v<neon_left3>.s[2]
    ldr q<square_sum>, [sp, #416] // @slothy:reads=[scratch_word52,scratch_word53]
    sub v<blocked_coeff2>.2d, v<blocked_coeff2>.2d, v<square_sum>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #56
    str x<partial>, [sp, #80] // @slothy:writes=[scratch_word10]
    lsr x<partial>, x<chunk>, #8
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #50
    str x<partial>, [sp, #88] // @slothy:writes=[scratch_word11]
    lsr x<partial>, x<chunk>, #14
    umov x<even>, v<blocked_coeff2>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff2>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #44
    str x<partial>, [sp, #96] // @slothy:writes=[scratch_word12]
    lsr x<partial>, x<chunk>, #20
    umull2 v<blocked_coeff0>.2d, v<neon_left6>.4s, v<neon_right1>.s[0]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<blocked_coeff0>.2d, v<rotated>.2s, v<neon_right1>.s[1]
    umlal v<blocked_coeff0>.2d, v<neon_left6>.2s, v<neon_right1>.s[2]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    umlal2 v<blocked_coeff0>.2d, v<rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<blocked_coeff0>.2d, v<neon_left5>.4s, v<neon_right2>.s[0]
    umlal v<blocked_coeff0>.2d, v<rotated>.2s, v<neon_right2>.s[1]
    umlal v<blocked_coeff0>.2d, v<neon_left5>.2s, v<neon_right2>.s[2]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<blocked_coeff0>.2d, v<rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<blocked_coeff0>.2d, v<neon_left4>.4s, v<neon_right3>.s[0]
    umlal v<blocked_coeff0>.2d, v<rotated>.2s, v<neon_right3>.s[1]
    umlal v<blocked_coeff0>.2d, v<neon_left4>.2s, v<neon_right3>.s[2]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal2 v<blocked_coeff0>.2d, v<diagonal>.4s, v<neon_left3>.s[3]
    ldr q<square_sum>, [sp, #432] // @slothy:reads=[scratch_word54,scratch_word55]
    sub v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<square_sum>.2d
    umull2 v<blocked_coeff1>.2d, v<neon_left6>.4s, v<neon_right1>.s[2]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<blocked_coeff1>.2d, v<rotated>.2s, v<neon_right1>.s[3]
    umlal v<blocked_coeff1>.2d, v<neon_left6>.2s, v<neon_right2>.s[0]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    umlal2 v<blocked_coeff1>.2d, v<rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<blocked_coeff1>.2d, v<neon_left5>.4s, v<neon_right2>.s[2]
    umlal v<blocked_coeff1>.2d, v<rotated>.2s, v<neon_right2>.s[3]
    umlal v<blocked_coeff1>.2d, v<neon_left5>.2s, v<neon_right3>.s[0]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<blocked_coeff1>.2d, v<rotated>.4s, v<neon_right3>.s[1]
    umlal2 v<blocked_coeff1>.2d, v<neon_left4>.4s, v<neon_right3>.s[2]
    umlal v<blocked_coeff1>.2d, v<rotated>.2s, v<neon_right3>.s[3]
    ushl v<diagonal>.4s, v<neon_left4>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff1>.2d, v<diagonal>.2s, v<neon_left4>.s[0]
    ldr q<square_sum>, [sp, #448] // @slothy:reads=[scratch_word56,scratch_word57]
    sub v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<square_sum>.2d
    umull2 v<blocked_coeff2>.2d, v<neon_left6>.4s, v<neon_right2>.s[0]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<blocked_coeff2>.2d, v<rotated>.2s, v<neon_right2>.s[1]
    umlal v<blocked_coeff2>.2d, v<neon_left6>.2s, v<neon_right2>.s[2]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    umlal2 v<blocked_coeff2>.2d, v<rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<blocked_coeff2>.2d, v<neon_left5>.4s, v<neon_right3>.s[0]
    umlal v<blocked_coeff2>.2d, v<rotated>.2s, v<neon_right3>.s[1]
    umlal v<blocked_coeff2>.2d, v<neon_left5>.2s, v<neon_right3>.s[2]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<blocked_coeff2>.2d, v<rotated>.4s, v<neon_right3>.s[3]
    umlal2 v<blocked_coeff2>.2d, v<neon_left4>.4s, v<neon_right4>.s[0]
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff2>.2d, v<diagonal>.2s, v<neon_left4>.s[1]
    ldr q<square_sum>, [sp, #464] // @slothy:reads=[scratch_word58,scratch_word59]
    sub v<blocked_coeff2>.2d, v<blocked_coeff2>.2d, v<square_sum>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #38
    str x<partial>, [sp, #104] // @slothy:writes=[scratch_word13]
    lsr x<partial>, x<chunk>, #26
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #32
    str x<partial>, [sp, #112] // @slothy:writes=[scratch_word14]
    lsr x<partial>, x<chunk>, #32
    umov x<even>, v<blocked_coeff2>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff2>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #26
    str x<partial>, [sp, #120] // @slothy:writes=[scratch_word15]
    lsr x<partial>, x<chunk>, #38
    umull2 v<blocked_coeff0>.2d, v<neon_left6>.4s, v<neon_right2>.s[2]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<blocked_coeff0>.2d, v<rotated>.2s, v<neon_right2>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left6>.2s, v<neon_right3>.s[0]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    umlal2 v<blocked_coeff0>.2d, v<rotated>.4s, v<neon_right3>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left5>.4s, v<neon_right3>.s[2]
    umlal v<blocked_coeff0>.2d, v<rotated>.2s, v<neon_right3>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left5>.2s, v<neon_right4>.s[0]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<blocked_coeff0>.2d, v<rotated>.4s, v<neon_right4>.s[1]
    ushl v<diagonal>.4s, v<neon_left4>.4s, v<diag_shift>.4s
    umlal2 v<blocked_coeff0>.2d, v<diagonal>.4s, v<neon_left4>.s[2]
    ldr q<square_sum>, [sp, #480] // @slothy:reads=[scratch_word60,scratch_word61]
    sub v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<square_sum>.2d
    umull2 v<blocked_coeff1>.2d, v<neon_left6>.4s, v<neon_right3>.s[0]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<blocked_coeff1>.2d, v<rotated>.2s, v<neon_right3>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left6>.2s, v<neon_right3>.s[2]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    umlal2 v<blocked_coeff1>.2d, v<rotated>.4s, v<neon_right3>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left5>.4s, v<neon_right4>.s[0]
    umlal v<blocked_coeff1>.2d, v<rotated>.2s, v<neon_right4>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left5>.2s, v<neon_right4>.s[2]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal2 v<blocked_coeff1>.2d, v<diagonal>.4s, v<neon_left4>.s[3]
    ldr q<square_sum>, [sp, #496] // @slothy:reads=[scratch_word62,scratch_word63]
    sub v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<square_sum>.2d
    umull2 v<blocked_coeff2>.2d, v<neon_left6>.4s, v<neon_right3>.s[2]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<blocked_coeff2>.2d, v<rotated>.2s, v<neon_right3>.s[3]
    umlal v<blocked_coeff2>.2d, v<neon_left6>.2s, v<neon_right4>.s[0]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    umlal2 v<blocked_coeff2>.2d, v<rotated>.4s, v<neon_right4>.s[1]
    umlal2 v<blocked_coeff2>.2d, v<neon_left5>.4s, v<neon_right4>.s[2]
    umlal v<blocked_coeff2>.2d, v<rotated>.2s, v<neon_right4>.s[3]
    ushl v<diagonal>.4s, v<neon_left5>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff2>.2d, v<diagonal>.2s, v<neon_left5>.s[0]
    ldr q<square_sum>, [sp, #512] // @slothy:reads=[scratch_word64,scratch_word65]
    sub v<blocked_coeff2>.2d, v<blocked_coeff2>.2d, v<square_sum>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #20
    str x<partial>, [sp, #128] // @slothy:writes=[scratch_word16]
    lsr x<partial>, x<chunk>, #44
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #14
    str x<partial>, [sp, #136] // @slothy:writes=[scratch_word17]
    lsr x<partial>, x<chunk>, #50
    umov x<even>, v<blocked_coeff2>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff2>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #8
    str x<partial>, [sp, #144] // @slothy:writes=[scratch_word18]
    lsr x<partial>, x<chunk>, #56
    umull2 v<blocked_coeff0>.2d, v<neon_left6>.4s, v<neon_right4>.s[0]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<blocked_coeff0>.2d, v<rotated>.2s, v<neon_right4>.s[1]
    umlal v<blocked_coeff0>.2d, v<neon_left6>.2s, v<neon_right4>.s[2]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    umlal2 v<blocked_coeff0>.2d, v<rotated>.4s, v<neon_right4>.s[3]
    umlal2 v<blocked_coeff0>.2d, v<neon_left5>.4s, v<neon_right5>.s[0]
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff0>.2d, v<diagonal>.2s, v<neon_left5>.s[1]
    ldr q<square_sum>, [sp, #528] // @slothy:reads=[scratch_word66,scratch_word67]
    sub v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<square_sum>.2d
    umull2 v<blocked_coeff1>.2d, v<neon_left6>.4s, v<neon_right4>.s[2]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<blocked_coeff1>.2d, v<rotated>.2s, v<neon_right4>.s[3]
    umlal v<blocked_coeff1>.2d, v<neon_left6>.2s, v<neon_right5>.s[0]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    umlal2 v<blocked_coeff1>.2d, v<rotated>.4s, v<neon_right5>.s[1]
    ushl v<diagonal>.4s, v<neon_left5>.4s, v<diag_shift>.4s
    umlal2 v<blocked_coeff1>.2d, v<diagonal>.4s, v<neon_left5>.s[2]
    ldr q<square_sum>, [sp, #544] // @slothy:reads=[scratch_word68,scratch_word69]
    sub v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<square_sum>.2d
    umull2 v<blocked_coeff2>.2d, v<neon_left6>.4s, v<neon_right5>.s[0]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<blocked_coeff2>.2d, v<rotated>.2s, v<neon_right5>.s[1]
    umlal v<blocked_coeff2>.2d, v<neon_left6>.2s, v<neon_right5>.s[2]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal2 v<blocked_coeff2>.2d, v<diagonal>.4s, v<neon_left5>.s[3]
    ldr q<square_sum>, [sp, #560] // @slothy:reads=[scratch_word70,scratch_word71]
    sub v<blocked_coeff2>.2d, v<blocked_coeff2>.2d, v<square_sum>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #2
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #60
    str x<partial>, [sp, #152] // @slothy:writes=[scratch_word19]
    lsr x<partial>, x<chunk>, #4
    umov x<even>, v<blocked_coeff2>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff2>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #54
    str x<partial>, [sp, #160] // @slothy:writes=[scratch_word20]
    lsr x<partial>, x<chunk>, #10
    umull2 v<blocked_coeff0>.2d, v<neon_left6>.4s, v<neon_right5>.s[2]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<blocked_coeff0>.2d, v<rotated>.2s, v<neon_right5>.s[3]
    ushl v<diagonal>.4s, v<neon_left6>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff0>.2d, v<diagonal>.2s, v<neon_left6>.s[0]
    ldr q<square_sum>, [sp, #576] // @slothy:reads=[scratch_word72,scratch_word73]
    sub v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<square_sum>.2d
    umull2 v<blocked_coeff1>.2d, v<neon_left6>.4s, v<neon_right6>.s[0]
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff1>.2d, v<diagonal>.2s, v<neon_left6>.s[1]
    ldr q<square_sum>, [sp, #592] // @slothy:reads=[scratch_word74,scratch_word75]
    sub v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<square_sum>.2d
    ushl v<diagonal>.4s, v<neon_left6>.4s, v<diag_shift>.4s
    umull2 v<blocked_coeff2>.2d, v<diagonal>.4s, v<neon_left6>.s[2]
    ldr q<square_sum>, [sp, #608] // @slothy:reads=[scratch_word76,scratch_word77]
    sub v<blocked_coeff2>.2d, v<blocked_coeff2>.2d, v<square_sum>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #48
    str x<partial>, [sp, #168] // @slothy:writes=[scratch_word21]
    lsr x<partial>, x<chunk>, #16
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #42
    str x<partial>, [sp, #176] // @slothy:writes=[scratch_word22]
    lsr x<partial>, x<chunk>, #22
    umov x<even>, v<blocked_coeff2>.d[0]
    add x<even>, x<even>, x<carry>
    orr x<partial>, x<partial>, x<even>, lsl #36
    str x<partial>, [sp, #184] // @slothy:writes=[scratch_word23]
slothy_zone4_end:

// Form the sparse Montgomery product halves two limbs at a time.
slothy_zone5_begin:
    movz x3, #41
    ldr x<low_digit>, [sp, #0] // @slothy:reads=[scratch_word0]
    ldr x<top_digit>, [sp, #88] // @slothy:reads=[scratch_word11]
    mul x4, x<low_digit>, x3
    adds x<top_digit>, x<top_digit>, x4, lsl #54
    str x<top_digit>, [sp, #88] // @slothy:writes=[scratch_word11]
    orr x3, x3, x3, lsl #32
    dup v<factor>.2d, x3
    ldr q<digits>, [sp, #0] // @slothy:reads=[scratch_word0,scratch_word1]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair0>.2d, v<bottom>.2d, #54
    ushr v<high_pair0>.2d, v<bottom>.2d, #10
    shl v<top>.2d, v<top>.2d, #22
    add v<high_pair0>.2d, v<high_pair0>.2d, v<top>.2d
    ldr q<digits>, [sp, #16] // @slothy:reads=[scratch_word2,scratch_word3]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair1>.2d, v<bottom>.2d, #54
    ushr v<high_pair1>.2d, v<bottom>.2d, #10
    shl v<top>.2d, v<top>.2d, #22
    add v<high_pair1>.2d, v<high_pair1>.2d, v<top>.2d
    ldr q<digits>, [sp, #32] // @slothy:reads=[scratch_word4,scratch_word5]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair2>.2d, v<bottom>.2d, #54
    ushr v<high_pair2>.2d, v<bottom>.2d, #10
    shl v<top>.2d, v<top>.2d, #22
    add v<high_pair2>.2d, v<high_pair2>.2d, v<top>.2d
    ldr q<digits>, [sp, #48] // @slothy:reads=[scratch_word6,scratch_word7]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair3>.2d, v<bottom>.2d, #54
    ushr v<high_pair3>.2d, v<bottom>.2d, #10
    shl v<top>.2d, v<top>.2d, #22
    add v<high_pair3>.2d, v<high_pair3>.2d, v<top>.2d
    ldr q<digits>, [sp, #64] // @slothy:reads=[scratch_word8,scratch_word9]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair4>.2d, v<bottom>.2d, #54
    ushr v<high_pair4>.2d, v<bottom>.2d, #10
    shl v<top>.2d, v<top>.2d, #22
    add v<high_pair4>.2d, v<high_pair4>.2d, v<top>.2d
    ldr q<digits>, [sp, #80] // @slothy:reads=[scratch_word10,scratch_word11]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair5>.2d, v<bottom>.2d, #54
    ushr v<high_pair5>.2d, v<bottom>.2d, #10
    shl v<top>.2d, v<top>.2d, #22
    add v<high_pair5>.2d, v<high_pair5>.2d, v<top>.2d
    umov x4, v<low_pair0>.d[1]
    ldr x<high_0>, [sp, #96] // @slothy:reads=[scratch_word12]
    adcs x<high_0>, x<high_0>, x4
    umov x4, v<low_pair1>.d[0]
    ldr x<high_1>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<high_1>, x<high_1>, x4
    umov x4, v<low_pair1>.d[1]
    ldr x<high_2>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<high_2>, x<high_2>, x4
    umov x4, v<low_pair2>.d[0]
    ldr x<high_3>, [sp, #120] // @slothy:reads=[scratch_word15]
    adcs x<high_3>, x<high_3>, x4
    umov x4, v<low_pair2>.d[1]
    ldr x<high_4>, [sp, #128] // @slothy:reads=[scratch_word16]
    adcs x<high_4>, x<high_4>, x4
    umov x4, v<low_pair3>.d[0]
    ldr x<high_5>, [sp, #136] // @slothy:reads=[scratch_word17]
    adcs x<high_5>, x<high_5>, x4
    umov x4, v<low_pair3>.d[1]
    ldr x<high_6>, [sp, #144] // @slothy:reads=[scratch_word18]
    adcs x<high_6>, x<high_6>, x4
    umov x4, v<low_pair4>.d[0]
    ldr x<high_7>, [sp, #152] // @slothy:reads=[scratch_word19]
    adcs x<high_7>, x<high_7>, x4
    umov x4, v<low_pair4>.d[1]
    ldr x<high_8>, [sp, #160] // @slothy:reads=[scratch_word20]
    adcs x<high_8>, x<high_8>, x4
    umov x4, v<low_pair5>.d[0]
    ldr x<high_9>, [sp, #168] // @slothy:reads=[scratch_word21]
    adcs x<high_9>, x<high_9>, x4
    umov x4, v<low_pair5>.d[1]
    ldr x<high_10>, [sp, #176] // @slothy:reads=[scratch_word22]
    adcs x<high_10>, x<high_10>, x4
    ldr x<high_11>, [sp, #184] // @slothy:reads=[scratch_word23]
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
    str x<high_0>, [x0, #96] // @slothy:writes=[field_buffers]
    adcs x<high_1>, x<high_1>, xzr
    str x<high_1>, [x0, #104] // @slothy:writes=[field_buffers]
    adcs x<high_2>, x<high_2>, xzr
    str x<high_2>, [x0, #112] // @slothy:writes=[field_buffers]
    adcs x<high_3>, x<high_3>, xzr
    str x<high_3>, [x0, #120] // @slothy:writes=[field_buffers]
    adcs x<high_4>, x<high_4>, xzr
    str x<high_4>, [x0, #128] // @slothy:writes=[field_buffers]
    adcs x<high_5>, x<high_5>, xzr
    str x<high_5>, [x0, #136] // @slothy:writes=[field_buffers]
    adcs x<high_6>, x<high_6>, xzr
    str x<high_6>, [x0, #144] // @slothy:writes=[field_buffers]
    adcs x<high_7>, x<high_7>, xzr
    str x<high_7>, [x0, #152] // @slothy:writes=[field_buffers]
    adcs x<high_8>, x<high_8>, xzr
    str x<high_8>, [x0, #160] // @slothy:writes=[field_buffers]
    adcs x<high_9>, x<high_9>, xzr
    str x<high_9>, [x0, #168] // @slothy:writes=[field_buffers]
    adc x<high_10>, x<high_10>, xzr
    str x<high_10>, [x0, #176] // @slothy:writes=[field_buffers]
    str x<high_11>, [x0, #184] // @slothy:writes=[field_buffers]
slothy_zone5_end:

    add sp, sp, #848
    ret
.size fe41t2p758m1_xp2a1_montsqr, .-fe41t2p758m1_xp2a1_montsqr
.section .note.GNU-stack,"",%progbits
