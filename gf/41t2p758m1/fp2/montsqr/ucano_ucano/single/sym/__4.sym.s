// @id: gf_sat64_41t2p758m1_fp2_montsqr__4
// @tags: sat64, fp2, montsqr, ucano-ucano, fixed-scratch, neon, fmov-pack
// @parent: gf_sat64_41t2p758m1_fp2_montsqr__3
// @sat64-recipe: neon-resident-shared-view-fold-three-squares-block3
// @note: Fold and reduce both components using resident scalar words.
// @sat64-frame: 880
// @sat64-save-x19-x24: yes
// @sat64-save-d8-d15: yes
// @region-live-gprs: x3, x4

// ABI: x0 = out, x1 = a. Each buffer holds 24 little-endian words.
// Coefficients are canonical modulo 41*2^758-1.
// R is 2^768. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe41t2p758m1_xp2a1_montsqr
.type fe41t2p758m1_xp2a1_montsqr, %function
fe41t2p758m1_xp2a1_montsqr:
    sub sp, sp, #880
    stp x19, x20, [sp, #0]
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp d8, d9, [sp, #48]
    stp d10, d11, [sp, #64]
    stp d12, d13, [sp, #80]
    stp d14, d15, [sp, #96]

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
    str q<unpacked0>, [sp, #544] // @slothy:writes=[scratch_word68,scratch_word69]
    str q<unpacked1>, [sp, #560] // @slothy:writes=[scratch_word70,scratch_word71]
    str q<unpacked2>, [sp, #576] // @slothy:writes=[scratch_word72,scratch_word73]
    str q<unpacked3>, [sp, #592] // @slothy:writes=[scratch_word74,scratch_word75]
    str q<unpacked4>, [sp, #608] // @slothy:writes=[scratch_word76,scratch_word77]
    str q<unpacked5>, [sp, #624] // @slothy:writes=[scratch_word78,scratch_word79]
    str q<unpacked6>, [sp, #640] // @slothy:writes=[scratch_word80,scratch_word81]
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
    str q<unpacked0>, [sp, #656] // @slothy:writes=[scratch_word82,scratch_word83]
    str q<unpacked1>, [sp, #672] // @slothy:writes=[scratch_word84,scratch_word85]
    str q<unpacked2>, [sp, #688] // @slothy:writes=[scratch_word86,scratch_word87]
    str q<unpacked3>, [sp, #704] // @slothy:writes=[scratch_word88,scratch_word89]
    str q<unpacked4>, [sp, #720] // @slothy:writes=[scratch_word90,scratch_word91]
    str q<unpacked5>, [sp, #736] // @slothy:writes=[scratch_word92,scratch_word93]
    str q<unpacked6>, [sp, #752] // @slothy:writes=[scratch_word94,scratch_word95]
slothy_zone0_end:

// Save the real input square as uncarried coefficient pairs.
slothy_zone1_begin:
    ldr q<neon_left0>, [sp, #544] // @slothy:reads=[scratch_word68,scratch_word69]
    ldr q<neon_left1>, [sp, #560] // @slothy:reads=[scratch_word70,scratch_word71]
    ldr q<neon_left2>, [sp, #576] // @slothy:reads=[scratch_word72,scratch_word73]
    ldr q<neon_left3>, [sp, #592] // @slothy:reads=[scratch_word74,scratch_word75]
    ldr q<neon_left4>, [sp, #608] // @slothy:reads=[scratch_word76,scratch_word77]
    ldr q<neon_left5>, [sp, #624] // @slothy:reads=[scratch_word78,scratch_word79]
    ldr q<neon_left6>, [sp, #640] // @slothy:reads=[scratch_word80,scratch_word81]
    shl v<neon_right0>.4s, v<neon_left0>.4s, #1
    shl v<neon_right1>.4s, v<neon_left1>.4s, #1
    shl v<neon_right2>.4s, v<neon_left2>.4s, #1
    shl v<neon_right3>.4s, v<neon_left3>.4s, #1
    shl v<neon_right4>.4s, v<neon_left4>.4s, #1
    shl v<neon_right5>.4s, v<neon_left5>.4s, #1
    shl v<neon_right6>.4s, v<neon_left6>.4s, #1
    movi v<neon_zero>.16b, #0
    ext v<neon_shift0>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    ext v<neon_shift1>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    ext v<neon_shift2>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    ext v<neon_shift3>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    ext v<neon_shift4>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    ext v<neon_shift5>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    ext v<neon_shift6>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    mov x<diag_shift>, #0x100000000
    dup v<diag_shift>.2d, x<diag_shift>
    ushl v<neon_left0_diag>.4s, v<neon_left0>.4s, v<diag_shift>.4s
    umull v<neon_sum0>.2d, v<neon_left0_diag>.2s, v<neon_left0>.s[0]
    str q<neon_sum0>, [sp, #112] // @slothy:writes=[scratch_word14,scratch_word15]
    umull2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[0]
    ushl v<neon_shift0_diag>.4s, v<neon_shift0>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<neon_shift0_diag>.2s, v<neon_left0>.s[1]
    str q<neon_sum0>, [sp, #128] // @slothy:writes=[scratch_word16,scratch_word17]
    umull v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0_diag>.4s, v<neon_left0>.s[2]
    str q<neon_sum0>, [sp, #144] // @slothy:writes=[scratch_word18,scratch_word19]
    umull2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift0_diag>.4s, v<neon_left0>.s[3]
    str q<neon_sum0>, [sp, #160] // @slothy:writes=[scratch_word20,scratch_word21]
    umull v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right0>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v<neon_right0>.s[3]
    ushl v<neon_left1_diag>.4s, v<neon_left1>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<neon_left1_diag>.2s, v<neon_left1>.s[0]
    str q<neon_sum0>, [sp, #176] // @slothy:writes=[scratch_word22,scratch_word23]
    umull2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right0>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right1>.s[0]
    ushl v<neon_shift1_diag>.4s, v<neon_shift1>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<neon_shift1_diag>.2s, v<neon_left1>.s[1]
    str q<neon_sum0>, [sp, #192] // @slothy:writes=[scratch_word24,scratch_word25]
    umull v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right0>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1_diag>.4s, v<neon_left1>.s[2]
    str q<neon_sum0>, [sp, #208] // @slothy:writes=[scratch_word26,scratch_word27]
    umull2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right0>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift1_diag>.4s, v<neon_left1>.s[3]
    str q<neon_sum0>, [sp, #224] // @slothy:writes=[scratch_word28,scratch_word29]
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right0>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right1>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right1>.s[3]
    ushl v<neon_left2_diag>.4s, v<neon_left2>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<neon_left2_diag>.2s, v<neon_left2>.s[0]
    str q<neon_sum0>, [sp, #240] // @slothy:writes=[scratch_word30,scratch_word31]
    umull2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift4>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right0>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right1>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right2>.s[0]
    ushl v<neon_shift2_diag>.4s, v<neon_shift2>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<neon_shift2_diag>.2s, v<neon_left2>.s[1]
    str q<neon_sum0>, [sp, #256] // @slothy:writes=[scratch_word32,scratch_word33]
    umull v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right0>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift4>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift4>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right1>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right2>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2_diag>.4s, v<neon_left2>.s[2]
    str q<neon_sum0>, [sp, #272] // @slothy:writes=[scratch_word34,scratch_word35]
    umull2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift5>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right0>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift4>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift4>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right1>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right2>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift2_diag>.4s, v<neon_left2>.s[3]
    str q<neon_sum0>, [sp, #288] // @slothy:writes=[scratch_word36,scratch_word37]
    umull v<neon_sum0>.2d, v<neon_left6>.2s, v<neon_right0>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift5>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift5>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right1>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift4>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift4>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right2>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right2>.s[3]
    ushl v<neon_left3_diag>.4s, v<neon_left3>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<neon_left3_diag>.2s, v<neon_left3>.s[0]
    str q<neon_sum0>, [sp, #304] // @slothy:writes=[scratch_word38,scratch_word39]
    umull2 v<neon_sum0>.2d, v<neon_left6>.4s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift6>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left6>.2s, v<neon_right0>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift5>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift5>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right1>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift4>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift4>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right2>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right3>.s[0]
    ushl v<neon_shift3_diag>.4s, v<neon_shift3>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<neon_shift3_diag>.2s, v<neon_left3>.s[1]
    str q<neon_sum0>, [sp, #320] // @slothy:writes=[scratch_word40,scratch_word41]
    umull2 v<neon_sum0>.2d, v<neon_left6>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift6>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left6>.2s, v<neon_right1>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift5>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift5>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right2>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift4>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift4>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right3>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3_diag>.4s, v<neon_left3>.s[2]
    str q<neon_sum0>, [sp, #336] // @slothy:writes=[scratch_word42,scratch_word43]
    umull2 v<neon_sum0>.2d, v<neon_left6>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift6>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left6>.2s, v<neon_right1>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift5>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift5>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right2>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift4>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift4>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right3>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift3_diag>.4s, v<neon_left3>.s[3]
    str q<neon_sum0>, [sp, #352] // @slothy:writes=[scratch_word44,scratch_word45]
    umull2 v<neon_sum0>.2d, v<neon_left6>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift6>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left6>.2s, v<neon_right2>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift5>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift5>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right3>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift4>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift4>.2s, v<neon_right3>.s[3]
    ushl v<neon_left4_diag>.4s, v<neon_left4>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<neon_left4_diag>.2s, v<neon_left4>.s[0]
    str q<neon_sum0>, [sp, #368] // @slothy:writes=[scratch_word46,scratch_word47]
    umull2 v<neon_sum0>.2d, v<neon_left6>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift6>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left6>.2s, v<neon_right2>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift5>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift5>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right3>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift4>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right4>.s[0]
    ushl v<neon_shift4_diag>.4s, v<neon_shift4>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<neon_shift4_diag>.2s, v<neon_left4>.s[1]
    str q<neon_sum0>, [sp, #384] // @slothy:writes=[scratch_word48,scratch_word49]
    umull2 v<neon_sum0>.2d, v<neon_left6>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift6>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left6>.2s, v<neon_right3>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift5>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift5>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right4>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift4>.4s, v<neon_right4>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left4_diag>.4s, v<neon_left4>.s[2]
    str q<neon_sum0>, [sp, #400] // @slothy:writes=[scratch_word50,scratch_word51]
    umull2 v<neon_sum0>.2d, v<neon_left6>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift6>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left6>.2s, v<neon_right3>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift5>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right4>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift5>.2s, v<neon_right4>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right4>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift4_diag>.4s, v<neon_left4>.s[3]
    str q<neon_sum0>, [sp, #416] // @slothy:writes=[scratch_word52,scratch_word53]
    umull2 v<neon_sum0>.2d, v<neon_left6>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift6>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left6>.2s, v<neon_right4>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift5>.4s, v<neon_right4>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right4>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift5>.2s, v<neon_right4>.s[3]
    ushl v<neon_left5_diag>.4s, v<neon_left5>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<neon_left5_diag>.2s, v<neon_left5>.s[0]
    str q<neon_sum0>, [sp, #432] // @slothy:writes=[scratch_word54,scratch_word55]
    umull2 v<neon_sum0>.2d, v<neon_left6>.4s, v<neon_right4>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift6>.2s, v<neon_right4>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left6>.2s, v<neon_right4>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift5>.4s, v<neon_right4>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right5>.s[0]
    ushl v<neon_shift5_diag>.4s, v<neon_shift5>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<neon_shift5_diag>.2s, v<neon_left5>.s[1]
    str q<neon_sum0>, [sp, #448] // @slothy:writes=[scratch_word56,scratch_word57]
    umull2 v<neon_sum0>.2d, v<neon_left6>.4s, v<neon_right4>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift6>.2s, v<neon_right4>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left6>.2s, v<neon_right5>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift5>.4s, v<neon_right5>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left5_diag>.4s, v<neon_left5>.s[2]
    str q<neon_sum0>, [sp, #464] // @slothy:writes=[scratch_word58,scratch_word59]
    umull2 v<neon_sum0>.2d, v<neon_left6>.4s, v<neon_right5>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift6>.2s, v<neon_right5>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left6>.2s, v<neon_right5>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift5_diag>.4s, v<neon_left5>.s[3]
    str q<neon_sum0>, [sp, #480] // @slothy:writes=[scratch_word60,scratch_word61]
    umull2 v<neon_sum0>.2d, v<neon_left6>.4s, v<neon_right5>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift6>.2s, v<neon_right5>.s[3]
    ushl v<neon_left6_diag>.4s, v<neon_left6>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<neon_left6_diag>.2s, v<neon_left6>.s[0]
    str q<neon_sum0>, [sp, #496] // @slothy:writes=[scratch_word62,scratch_word63]
    umull2 v<neon_sum0>.2d, v<neon_left6>.4s, v<neon_right6>.s[0]
    ushl v<neon_shift6_diag>.4s, v<neon_shift6>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<neon_shift6_diag>.2s, v<neon_left6>.s[1]
    str q<neon_sum0>, [sp, #512] // @slothy:writes=[scratch_word64,scratch_word65]
    umull2 v<neon_sum0>.2d, v<neon_left6_diag>.4s, v<neon_left6>.s[2]
    str q<neon_sum0>, [sp, #528] // @slothy:writes=[scratch_word66,scratch_word67]
slothy_zone1_end:

// Carry the signed difference of the two input squares.
slothy_zone2_begin:
    ldr q<neon_left0>, [sp, #656] // @slothy:reads=[scratch_word82,scratch_word83]
    ldr q<neon_left1>, [sp, #672] // @slothy:reads=[scratch_word84,scratch_word85]
    ldr q<neon_left2>, [sp, #688] // @slothy:reads=[scratch_word86,scratch_word87]
    ldr q<neon_left3>, [sp, #704] // @slothy:reads=[scratch_word88,scratch_word89]
    ldr q<neon_left4>, [sp, #720] // @slothy:reads=[scratch_word90,scratch_word91]
    ldr q<neon_left5>, [sp, #736] // @slothy:reads=[scratch_word92,scratch_word93]
    ldr q<neon_left6>, [sp, #752] // @slothy:reads=[scratch_word94,scratch_word95]
    shl v<neon_right0>.4s, v<neon_left0>.4s, #1
    shl v<neon_right1>.4s, v<neon_left1>.4s, #1
    shl v<neon_right2>.4s, v<neon_left2>.4s, #1
    shl v<neon_right3>.4s, v<neon_left3>.4s, #1
    shl v<neon_right4>.4s, v<neon_left4>.4s, #1
    shl v<neon_right5>.4s, v<neon_left5>.4s, #1
    shl v<neon_right6>.4s, v<neon_left6>.4s, #1
    movi v<neon_zero>.16b, #0
    ext v<neon_shift0>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    ext v<neon_shift1>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    ext v<neon_shift2>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    ext v<neon_shift3>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    ext v<neon_shift4>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    ext v<neon_shift5>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    ext v<neon_shift6>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    mov x<diag_shift>, #0x100000000
    dup v<diag_shift>.2d, x<diag_shift>
    movz x<fold_scalar_factor>, #656
    dup v<fold_factor>.2s, w<fold_scalar_factor>
    mov x<fold_carry>, #0
    ushl v<neon_left0_diag>.4s, v<neon_left0>.4s, v<diag_shift>.4s
    umull v<blocked_coeff0>.2d, v<neon_left0_diag>.2s, v<neon_left0>.s[0]
    ldr q<first_square>, [sp, #112] // @slothy:reads=[scratch_word14,scratch_word15]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff0>.2d
    str q<square_sum>, [sp, #112] // @slothy:writes=[scratch_word14,scratch_word15]
    sub v<blocked_coeff0>.2d, v<first_square>.2d, v<blocked_coeff0>.2d
    umull2 v<blocked_coeff1>.2d, v<neon_left0>.4s, v<neon_right0>.s[0]
    ushl v<neon_shift0_diag>.4s, v<neon_shift0>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff1>.2d, v<neon_shift0_diag>.2s, v<neon_left0>.s[1]
    ldr q<first_square>, [sp, #128] // @slothy:reads=[scratch_word16,scratch_word17]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff1>.2d
    str q<square_sum>, [sp, #128] // @slothy:writes=[scratch_word16,scratch_word17]
    sub v<blocked_coeff1>.2d, v<first_square>.2d, v<blocked_coeff1>.2d
    umull v<blocked_coeff2>.2d, v<neon_left1>.2s, v<neon_right0>.s[0]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift0>.4s, v<neon_right0>.s[1]
    umlal2 v<blocked_coeff2>.2d, v<neon_left0_diag>.4s, v<neon_left0>.s[2]
    ldr q<first_square>, [sp, #144] // @slothy:reads=[scratch_word18,scratch_word19]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff2>.2d
    str q<square_sum>, [sp, #144] // @slothy:writes=[scratch_word18,scratch_word19]
    sub v<blocked_coeff2>.2d, v<first_square>.2d, v<blocked_coeff2>.2d
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    asr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #768] // @slothy:writes=[scratch_word96]
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    asr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #776] // @slothy:writes=[scratch_word97]
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    asr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #784] // @slothy:writes=[scratch_word98]
    umull2 v<blocked_coeff0>.2d, v<neon_left1>.4s, v<neon_right0>.s[0]
    umlal v<blocked_coeff0>.2d, v<neon_shift1>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff0>.2d, v<neon_left1>.2s, v<neon_right0>.s[2]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift0_diag>.4s, v<neon_left0>.s[3]
    ldr q<first_square>, [sp, #160] // @slothy:reads=[scratch_word20,scratch_word21]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff0>.2d
    str q<square_sum>, [sp, #160] // @slothy:writes=[scratch_word20,scratch_word21]
    sub v<blocked_coeff0>.2d, v<first_square>.2d, v<blocked_coeff0>.2d
    umull v<blocked_coeff1>.2d, v<neon_left2>.2s, v<neon_right0>.s[0]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift1>.4s, v<neon_right0>.s[1]
    umlal2 v<blocked_coeff1>.2d, v<neon_left1>.4s, v<neon_right0>.s[2]
    umlal v<blocked_coeff1>.2d, v<neon_shift1>.2s, v<neon_right0>.s[3]
    ushl v<neon_left1_diag>.4s, v<neon_left1>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff1>.2d, v<neon_left1_diag>.2s, v<neon_left1>.s[0]
    ldr q<first_square>, [sp, #176] // @slothy:reads=[scratch_word22,scratch_word23]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff1>.2d
    str q<square_sum>, [sp, #176] // @slothy:writes=[scratch_word22,scratch_word23]
    sub v<blocked_coeff1>.2d, v<first_square>.2d, v<blocked_coeff1>.2d
    umull2 v<blocked_coeff2>.2d, v<neon_left2>.4s, v<neon_right0>.s[0]
    umlal v<blocked_coeff2>.2d, v<neon_shift2>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff2>.2d, v<neon_left2>.2s, v<neon_right0>.s[2]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift1>.4s, v<neon_right0>.s[3]
    umlal2 v<blocked_coeff2>.2d, v<neon_left1>.4s, v<neon_right1>.s[0]
    ushl v<neon_shift1_diag>.4s, v<neon_shift1>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff2>.2d, v<neon_shift1_diag>.2s, v<neon_left1>.s[1]
    ldr q<first_square>, [sp, #192] // @slothy:reads=[scratch_word24,scratch_word25]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff2>.2d
    str q<square_sum>, [sp, #192] // @slothy:writes=[scratch_word24,scratch_word25]
    sub v<blocked_coeff2>.2d, v<first_square>.2d, v<blocked_coeff2>.2d
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    asr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #792] // @slothy:writes=[scratch_word99]
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    asr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #800] // @slothy:writes=[scratch_word100]
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    asr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #808] // @slothy:writes=[scratch_word101]
    umull v<blocked_coeff0>.2d, v<neon_left3>.2s, v<neon_right0>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift2>.4s, v<neon_right0>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left2>.4s, v<neon_right0>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift2>.2s, v<neon_right0>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left2>.2s, v<neon_right1>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift1>.4s, v<neon_right1>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left1_diag>.4s, v<neon_left1>.s[2]
    ldr q<first_square>, [sp, #208] // @slothy:reads=[scratch_word26,scratch_word27]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff0>.2d
    str q<square_sum>, [sp, #208] // @slothy:writes=[scratch_word26,scratch_word27]
    sub v<blocked_coeff0>.2d, v<first_square>.2d, v<blocked_coeff0>.2d
    umull2 v<blocked_coeff1>.2d, v<neon_left3>.4s, v<neon_right0>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift3>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left3>.2s, v<neon_right0>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift2>.4s, v<neon_right0>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left2>.4s, v<neon_right1>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift2>.2s, v<neon_right1>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left2>.2s, v<neon_right1>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift1_diag>.4s, v<neon_left1>.s[3]
    ldr q<first_square>, [sp, #224] // @slothy:reads=[scratch_word28,scratch_word29]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff1>.2d
    str q<square_sum>, [sp, #224] // @slothy:writes=[scratch_word28,scratch_word29]
    sub v<blocked_coeff1>.2d, v<first_square>.2d, v<blocked_coeff1>.2d
    umull v<blocked_coeff2>.2d, v<neon_left4>.2s, v<neon_right0>.s[0]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift3>.4s, v<neon_right0>.s[1]
    umlal2 v<blocked_coeff2>.2d, v<neon_left3>.4s, v<neon_right0>.s[2]
    umlal v<blocked_coeff2>.2d, v<neon_shift3>.2s, v<neon_right0>.s[3]
    umlal v<blocked_coeff2>.2d, v<neon_left3>.2s, v<neon_right1>.s[0]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift2>.4s, v<neon_right1>.s[1]
    umlal2 v<blocked_coeff2>.2d, v<neon_left2>.4s, v<neon_right1>.s[2]
    umlal v<blocked_coeff2>.2d, v<neon_shift2>.2s, v<neon_right1>.s[3]
    ushl v<neon_left2_diag>.4s, v<neon_left2>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff2>.2d, v<neon_left2_diag>.2s, v<neon_left2>.s[0]
    ldr q<first_square>, [sp, #240] // @slothy:reads=[scratch_word30,scratch_word31]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff2>.2d
    str q<square_sum>, [sp, #240] // @slothy:writes=[scratch_word30,scratch_word31]
    sub v<blocked_coeff2>.2d, v<first_square>.2d, v<blocked_coeff2>.2d
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    asr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #816] // @slothy:writes=[scratch_word102]
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    asr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #824] // @slothy:writes=[scratch_word103]
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    asr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #832] // @slothy:writes=[scratch_word104]
    umull2 v<blocked_coeff0>.2d, v<neon_left4>.4s, v<neon_right0>.s[0]
    umlal v<blocked_coeff0>.2d, v<neon_shift4>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff0>.2d, v<neon_left4>.2s, v<neon_right0>.s[2]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift3>.4s, v<neon_right0>.s[3]
    umlal2 v<blocked_coeff0>.2d, v<neon_left3>.4s, v<neon_right1>.s[0]
    umlal v<blocked_coeff0>.2d, v<neon_shift3>.2s, v<neon_right1>.s[1]
    umlal v<blocked_coeff0>.2d, v<neon_left3>.2s, v<neon_right1>.s[2]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift2>.4s, v<neon_right1>.s[3]
    umlal2 v<blocked_coeff0>.2d, v<neon_left2>.4s, v<neon_right2>.s[0]
    ushl v<neon_shift2_diag>.4s, v<neon_shift2>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff0>.2d, v<neon_shift2_diag>.2s, v<neon_left2>.s[1]
    ldr q<first_square>, [sp, #256] // @slothy:reads=[scratch_word32,scratch_word33]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff0>.2d
    str q<square_sum>, [sp, #256] // @slothy:writes=[scratch_word32,scratch_word33]
    sub v<blocked_coeff0>.2d, v<first_square>.2d, v<blocked_coeff0>.2d
    umull v<blocked_coeff1>.2d, v<neon_left5>.2s, v<neon_right0>.s[0]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift4>.4s, v<neon_right0>.s[1]
    umlal2 v<blocked_coeff1>.2d, v<neon_left4>.4s, v<neon_right0>.s[2]
    umlal v<blocked_coeff1>.2d, v<neon_shift4>.2s, v<neon_right0>.s[3]
    umlal v<blocked_coeff1>.2d, v<neon_left4>.2s, v<neon_right1>.s[0]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift3>.4s, v<neon_right1>.s[1]
    umlal2 v<blocked_coeff1>.2d, v<neon_left3>.4s, v<neon_right1>.s[2]
    umlal v<blocked_coeff1>.2d, v<neon_shift3>.2s, v<neon_right1>.s[3]
    umlal v<blocked_coeff1>.2d, v<neon_left3>.2s, v<neon_right2>.s[0]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift2>.4s, v<neon_right2>.s[1]
    umlal2 v<blocked_coeff1>.2d, v<neon_left2_diag>.4s, v<neon_left2>.s[2]
    ldr q<first_square>, [sp, #272] // @slothy:reads=[scratch_word34,scratch_word35]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff1>.2d
    str q<square_sum>, [sp, #272] // @slothy:writes=[scratch_word34,scratch_word35]
    sub v<blocked_coeff1>.2d, v<first_square>.2d, v<blocked_coeff1>.2d
    umull2 v<blocked_coeff2>.2d, v<neon_left5>.4s, v<neon_right0>.s[0]
    umlal v<blocked_coeff2>.2d, v<neon_shift5>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff2>.2d, v<neon_left5>.2s, v<neon_right0>.s[2]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift4>.4s, v<neon_right0>.s[3]
    umlal2 v<blocked_coeff2>.2d, v<neon_left4>.4s, v<neon_right1>.s[0]
    umlal v<blocked_coeff2>.2d, v<neon_shift4>.2s, v<neon_right1>.s[1]
    umlal v<blocked_coeff2>.2d, v<neon_left4>.2s, v<neon_right1>.s[2]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift3>.4s, v<neon_right1>.s[3]
    umlal2 v<blocked_coeff2>.2d, v<neon_left3>.4s, v<neon_right2>.s[0]
    umlal v<blocked_coeff2>.2d, v<neon_shift3>.2s, v<neon_right2>.s[1]
    umlal v<blocked_coeff2>.2d, v<neon_left3>.2s, v<neon_right2>.s[2]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift2_diag>.4s, v<neon_left2>.s[3]
    ldr q<first_square>, [sp, #288] // @slothy:reads=[scratch_word36,scratch_word37]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff2>.2d
    str q<square_sum>, [sp, #288] // @slothy:writes=[scratch_word36,scratch_word37]
    sub v<blocked_coeff2>.2d, v<first_square>.2d, v<blocked_coeff2>.2d
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    asr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #840] // @slothy:writes=[scratch_word105]
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    asr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #848] // @slothy:writes=[scratch_word106]
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    asr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #856] // @slothy:writes=[scratch_word107]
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
    ushl v<neon_left3_diag>.4s, v<neon_left3>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff0>.2d, v<neon_left3_diag>.2s, v<neon_left3>.s[0]
    ldr q<first_square>, [sp, #304] // @slothy:reads=[scratch_word38,scratch_word39]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff0>.2d
    str q<square_sum>, [sp, #304] // @slothy:writes=[scratch_word38,scratch_word39]
    sub v<blocked_coeff0>.2d, v<first_square>.2d, v<blocked_coeff0>.2d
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
    ushl v<neon_shift3_diag>.4s, v<neon_shift3>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff1>.2d, v<neon_shift3_diag>.2s, v<neon_left3>.s[1]
    ldr q<first_square>, [sp, #320] // @slothy:reads=[scratch_word40,scratch_word41]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff1>.2d
    str q<square_sum>, [sp, #320] // @slothy:writes=[scratch_word40,scratch_word41]
    sub v<blocked_coeff1>.2d, v<first_square>.2d, v<blocked_coeff1>.2d
    umull2 v<blocked_coeff2>.2d, v<neon_left6>.4s, v<neon_right0>.s[2]
    umlal v<blocked_coeff2>.2d, v<neon_shift6>.2s, v<neon_right0>.s[3]
    umlal v<blocked_coeff2>.2d, v<neon_left6>.2s, v<neon_right1>.s[0]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift5>.4s, v<neon_right1>.s[1]
    umlal2 v<blocked_coeff2>.2d, v<neon_left5>.4s, v<neon_right1>.s[2]
    umlal v<blocked_coeff2>.2d, v<neon_shift5>.2s, v<neon_right1>.s[3]
    umlal v<blocked_coeff2>.2d, v<neon_left5>.2s, v<neon_right2>.s[0]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift4>.4s, v<neon_right2>.s[1]
    umlal2 v<blocked_coeff2>.2d, v<neon_left4>.4s, v<neon_right2>.s[2]
    umlal v<blocked_coeff2>.2d, v<neon_shift4>.2s, v<neon_right2>.s[3]
    umlal v<blocked_coeff2>.2d, v<neon_left4>.2s, v<neon_right3>.s[0]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift3>.4s, v<neon_right3>.s[1]
    umlal2 v<blocked_coeff2>.2d, v<neon_left3_diag>.4s, v<neon_left3>.s[2]
    ldr q<first_square>, [sp, #336] // @slothy:reads=[scratch_word42,scratch_word43]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff2>.2d
    str q<square_sum>, [sp, #336] // @slothy:writes=[scratch_word42,scratch_word43]
    sub v<blocked_coeff2>.2d, v<first_square>.2d, v<blocked_coeff2>.2d
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    asr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #864] // @slothy:writes=[scratch_word108]
    ldr d<fold_lower_digits>, [sp, #768] // @slothy:reads=[scratch_word96]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    mov x<fold_word0>, x<fold_chunk>
    ldr d<fold_lower_digits>, [sp, #776] // @slothy:reads=[scratch_word97]
    umlal v<blocked_coeff2>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word0>, x<fold_word0>, x<fold_chunk>, lsl #58
    lsr x<fold_word1>, x<fold_chunk>, #6
    umull2 v<blocked_coeff0>.2d, v<neon_left6>.4s, v<neon_right1>.s[0]
    umlal v<blocked_coeff0>.2d, v<neon_shift6>.2s, v<neon_right1>.s[1]
    umlal v<blocked_coeff0>.2d, v<neon_left6>.2s, v<neon_right1>.s[2]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift5>.4s, v<neon_right1>.s[3]
    umlal2 v<blocked_coeff0>.2d, v<neon_left5>.4s, v<neon_right2>.s[0]
    umlal v<blocked_coeff0>.2d, v<neon_shift5>.2s, v<neon_right2>.s[1]
    umlal v<blocked_coeff0>.2d, v<neon_left5>.2s, v<neon_right2>.s[2]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift4>.4s, v<neon_right2>.s[3]
    umlal2 v<blocked_coeff0>.2d, v<neon_left4>.4s, v<neon_right3>.s[0]
    umlal v<blocked_coeff0>.2d, v<neon_shift4>.2s, v<neon_right3>.s[1]
    umlal v<blocked_coeff0>.2d, v<neon_left4>.2s, v<neon_right3>.s[2]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift3_diag>.4s, v<neon_left3>.s[3]
    ldr q<first_square>, [sp, #352] // @slothy:reads=[scratch_word44,scratch_word45]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff0>.2d
    str q<square_sum>, [sp, #352] // @slothy:writes=[scratch_word44,scratch_word45]
    sub v<blocked_coeff0>.2d, v<first_square>.2d, v<blocked_coeff0>.2d
    umull2 v<blocked_coeff1>.2d, v<neon_left6>.4s, v<neon_right1>.s[2]
    umlal v<blocked_coeff1>.2d, v<neon_shift6>.2s, v<neon_right1>.s[3]
    umlal v<blocked_coeff1>.2d, v<neon_left6>.2s, v<neon_right2>.s[0]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift5>.4s, v<neon_right2>.s[1]
    umlal2 v<blocked_coeff1>.2d, v<neon_left5>.4s, v<neon_right2>.s[2]
    umlal v<blocked_coeff1>.2d, v<neon_shift5>.2s, v<neon_right2>.s[3]
    umlal v<blocked_coeff1>.2d, v<neon_left5>.2s, v<neon_right3>.s[0]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift4>.4s, v<neon_right3>.s[1]
    umlal2 v<blocked_coeff1>.2d, v<neon_left4>.4s, v<neon_right3>.s[2]
    umlal v<blocked_coeff1>.2d, v<neon_shift4>.2s, v<neon_right3>.s[3]
    ushl v<neon_left4_diag>.4s, v<neon_left4>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff1>.2d, v<neon_left4_diag>.2s, v<neon_left4>.s[0]
    ldr q<first_square>, [sp, #368] // @slothy:reads=[scratch_word46,scratch_word47]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff1>.2d
    str q<square_sum>, [sp, #368] // @slothy:writes=[scratch_word46,scratch_word47]
    sub v<blocked_coeff1>.2d, v<first_square>.2d, v<blocked_coeff1>.2d
    umull2 v<blocked_coeff2>.2d, v<neon_left6>.4s, v<neon_right2>.s[0]
    umlal v<blocked_coeff2>.2d, v<neon_shift6>.2s, v<neon_right2>.s[1]
    umlal v<blocked_coeff2>.2d, v<neon_left6>.2s, v<neon_right2>.s[2]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift5>.4s, v<neon_right2>.s[3]
    umlal2 v<blocked_coeff2>.2d, v<neon_left5>.4s, v<neon_right3>.s[0]
    umlal v<blocked_coeff2>.2d, v<neon_shift5>.2s, v<neon_right3>.s[1]
    umlal v<blocked_coeff2>.2d, v<neon_left5>.2s, v<neon_right3>.s[2]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift4>.4s, v<neon_right3>.s[3]
    umlal2 v<blocked_coeff2>.2d, v<neon_left4>.4s, v<neon_right4>.s[0]
    ushl v<neon_shift4_diag>.4s, v<neon_shift4>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff2>.2d, v<neon_shift4_diag>.2s, v<neon_left4>.s[1]
    ldr q<first_square>, [sp, #384] // @slothy:reads=[scratch_word48,scratch_word49]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff2>.2d
    str q<square_sum>, [sp, #384] // @slothy:writes=[scratch_word48,scratch_word49]
    sub v<blocked_coeff2>.2d, v<first_square>.2d, v<blocked_coeff2>.2d
    ldr d<fold_lower_digits>, [sp, #784] // @slothy:reads=[scratch_word98]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word1>, x<fold_word1>, x<fold_chunk>, lsl #52
    lsr x<fold_word2>, x<fold_chunk>, #12
    ldr d<fold_lower_digits>, [sp, #792] // @slothy:reads=[scratch_word99]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word2>, x<fold_word2>, x<fold_chunk>, lsl #46
    lsr x<fold_word3>, x<fold_chunk>, #18
    ldr d<fold_lower_digits>, [sp, #800] // @slothy:reads=[scratch_word100]
    umlal v<blocked_coeff2>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word3>, x<fold_word3>, x<fold_chunk>, lsl #40
    lsr x<fold_word4>, x<fold_chunk>, #24
    umull2 v<blocked_coeff0>.2d, v<neon_left6>.4s, v<neon_right2>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift6>.2s, v<neon_right2>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left6>.2s, v<neon_right3>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift5>.4s, v<neon_right3>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left5>.4s, v<neon_right3>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift5>.2s, v<neon_right3>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left5>.2s, v<neon_right4>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift4>.4s, v<neon_right4>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left4_diag>.4s, v<neon_left4>.s[2]
    ldr q<first_square>, [sp, #400] // @slothy:reads=[scratch_word50,scratch_word51]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff0>.2d
    str q<square_sum>, [sp, #400] // @slothy:writes=[scratch_word50,scratch_word51]
    sub v<blocked_coeff0>.2d, v<first_square>.2d, v<blocked_coeff0>.2d
    umull2 v<blocked_coeff1>.2d, v<neon_left6>.4s, v<neon_right3>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift6>.2s, v<neon_right3>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left6>.2s, v<neon_right3>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift5>.4s, v<neon_right3>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left5>.4s, v<neon_right4>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift5>.2s, v<neon_right4>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left5>.2s, v<neon_right4>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift4_diag>.4s, v<neon_left4>.s[3]
    ldr q<first_square>, [sp, #416] // @slothy:reads=[scratch_word52,scratch_word53]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff1>.2d
    str q<square_sum>, [sp, #416] // @slothy:writes=[scratch_word52,scratch_word53]
    sub v<blocked_coeff1>.2d, v<first_square>.2d, v<blocked_coeff1>.2d
    umull2 v<blocked_coeff2>.2d, v<neon_left6>.4s, v<neon_right3>.s[2]
    umlal v<blocked_coeff2>.2d, v<neon_shift6>.2s, v<neon_right3>.s[3]
    umlal v<blocked_coeff2>.2d, v<neon_left6>.2s, v<neon_right4>.s[0]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift5>.4s, v<neon_right4>.s[1]
    umlal2 v<blocked_coeff2>.2d, v<neon_left5>.4s, v<neon_right4>.s[2]
    umlal v<blocked_coeff2>.2d, v<neon_shift5>.2s, v<neon_right4>.s[3]
    ushl v<neon_left5_diag>.4s, v<neon_left5>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff2>.2d, v<neon_left5_diag>.2s, v<neon_left5>.s[0]
    ldr q<first_square>, [sp, #432] // @slothy:reads=[scratch_word54,scratch_word55]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff2>.2d
    str q<square_sum>, [sp, #432] // @slothy:writes=[scratch_word54,scratch_word55]
    sub v<blocked_coeff2>.2d, v<first_square>.2d, v<blocked_coeff2>.2d
    ldr d<fold_lower_digits>, [sp, #808] // @slothy:reads=[scratch_word101]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word4>, x<fold_word4>, x<fold_chunk>, lsl #34
    lsr x<fold_word5>, x<fold_chunk>, #30
    ldr d<fold_lower_digits>, [sp, #816] // @slothy:reads=[scratch_word102]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word5>, x<fold_word5>, x<fold_chunk>, lsl #28
    lsr x<fold_word6>, x<fold_chunk>, #36
    ldr d<fold_lower_digits>, [sp, #824] // @slothy:reads=[scratch_word103]
    umlal v<blocked_coeff2>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word6>, x<fold_word6>, x<fold_chunk>, lsl #22
    lsr x<fold_word7>, x<fold_chunk>, #42
    umull2 v<blocked_coeff0>.2d, v<neon_left6>.4s, v<neon_right4>.s[0]
    umlal v<blocked_coeff0>.2d, v<neon_shift6>.2s, v<neon_right4>.s[1]
    umlal v<blocked_coeff0>.2d, v<neon_left6>.2s, v<neon_right4>.s[2]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift5>.4s, v<neon_right4>.s[3]
    umlal2 v<blocked_coeff0>.2d, v<neon_left5>.4s, v<neon_right5>.s[0]
    ushl v<neon_shift5_diag>.4s, v<neon_shift5>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff0>.2d, v<neon_shift5_diag>.2s, v<neon_left5>.s[1]
    ldr q<first_square>, [sp, #448] // @slothy:reads=[scratch_word56,scratch_word57]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff0>.2d
    str q<square_sum>, [sp, #448] // @slothy:writes=[scratch_word56,scratch_word57]
    sub v<blocked_coeff0>.2d, v<first_square>.2d, v<blocked_coeff0>.2d
    umull2 v<blocked_coeff1>.2d, v<neon_left6>.4s, v<neon_right4>.s[2]
    umlal v<blocked_coeff1>.2d, v<neon_shift6>.2s, v<neon_right4>.s[3]
    umlal v<blocked_coeff1>.2d, v<neon_left6>.2s, v<neon_right5>.s[0]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift5>.4s, v<neon_right5>.s[1]
    umlal2 v<blocked_coeff1>.2d, v<neon_left5_diag>.4s, v<neon_left5>.s[2]
    ldr q<first_square>, [sp, #464] // @slothy:reads=[scratch_word58,scratch_word59]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff1>.2d
    str q<square_sum>, [sp, #464] // @slothy:writes=[scratch_word58,scratch_word59]
    sub v<blocked_coeff1>.2d, v<first_square>.2d, v<blocked_coeff1>.2d
    umull2 v<blocked_coeff2>.2d, v<neon_left6>.4s, v<neon_right5>.s[0]
    umlal v<blocked_coeff2>.2d, v<neon_shift6>.2s, v<neon_right5>.s[1]
    umlal v<blocked_coeff2>.2d, v<neon_left6>.2s, v<neon_right5>.s[2]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift5_diag>.4s, v<neon_left5>.s[3]
    ldr q<first_square>, [sp, #480] // @slothy:reads=[scratch_word60,scratch_word61]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff2>.2d
    str q<square_sum>, [sp, #480] // @slothy:writes=[scratch_word60,scratch_word61]
    sub v<blocked_coeff2>.2d, v<first_square>.2d, v<blocked_coeff2>.2d
    ldr d<fold_lower_digits>, [sp, #832] // @slothy:reads=[scratch_word104]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word7>, x<fold_word7>, x<fold_chunk>, lsl #16
    lsr x<fold_word8>, x<fold_chunk>, #48
    ldr d<fold_lower_digits>, [sp, #840] // @slothy:reads=[scratch_word105]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word8>, x<fold_word8>, x<fold_chunk>, lsl #10
    lsr x<fold_word9>, x<fold_chunk>, #54
    ldr d<fold_lower_digits>, [sp, #848] // @slothy:reads=[scratch_word106]
    umlal v<blocked_coeff2>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word9>, x<fold_word9>, x<fold_chunk>, lsl #4
    umull2 v<blocked_coeff0>.2d, v<neon_left6>.4s, v<neon_right5>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift6>.2s, v<neon_right5>.s[3]
    ushl v<neon_left6_diag>.4s, v<neon_left6>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff0>.2d, v<neon_left6_diag>.2s, v<neon_left6>.s[0]
    ldr q<first_square>, [sp, #496] // @slothy:reads=[scratch_word62,scratch_word63]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff0>.2d
    str q<square_sum>, [sp, #496] // @slothy:writes=[scratch_word62,scratch_word63]
    sub v<blocked_coeff0>.2d, v<first_square>.2d, v<blocked_coeff0>.2d
    umull2 v<blocked_coeff1>.2d, v<neon_left6>.4s, v<neon_right6>.s[0]
    ushl v<neon_shift6_diag>.4s, v<neon_shift6>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff1>.2d, v<neon_shift6_diag>.2s, v<neon_left6>.s[1]
    ldr q<first_square>, [sp, #512] // @slothy:reads=[scratch_word64,scratch_word65]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff1>.2d
    str q<square_sum>, [sp, #512] // @slothy:writes=[scratch_word64,scratch_word65]
    sub v<blocked_coeff1>.2d, v<first_square>.2d, v<blocked_coeff1>.2d
    umull2 v<blocked_coeff2>.2d, v<neon_left6_diag>.4s, v<neon_left6>.s[2]
    ldr q<first_square>, [sp, #528] // @slothy:reads=[scratch_word66,scratch_word67]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff2>.2d
    str q<square_sum>, [sp, #528] // @slothy:writes=[scratch_word66,scratch_word67]
    sub v<blocked_coeff2>.2d, v<first_square>.2d, v<blocked_coeff2>.2d
    ldr d<fold_lower_digits>, [sp, #856] // @slothy:reads=[scratch_word107]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word9>, x<fold_word9>, x<fold_chunk>, lsl #62
    lsr x<fold_word10>, x<fold_chunk>, #2
    ldr d<fold_lower_digits>, [sp, #864] // @slothy:reads=[scratch_word108]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word10>, x<fold_word10>, x<fold_chunk>, lsl #56
    lsr x<fold_word11>, x<fold_chunk>, #8
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    orr x<fold_word11>, x<fold_word11>, x<fold_even>, lsl #50
    asr x<fold_word12>, x<fold_even>, #14
    and x<last_multiplier>, x<fold_word0>, #0x3fff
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
    and x3, x<quotient0>, x<quotient1>
    and x3, x3, x<quotient2>
    and x3, x3, x<quotient3>
    and x3, x3, x<quotient4>
    and x3, x3, x<quotient5>
    and x3, x3, x<quotient6>
    and x3, x3, x<quotient7>
    and x3, x3, x<quotient8>
    and x3, x3, x<quotient9>
    and x3, x3, x<quotient10>
    adds x3, x3, #1
    adc x4, x<quotient11>, xzr
    movz x<modulus_top>, #2624, lsl #48
    subs x4, x4, x<modulus_top>
    cset x4, cs
    asr x3, x<quotient11>, #63
    orr x4, x4, x3
    msub x<quotient11>, x4, x<modulus_top>, x<quotient11>
    adds x<quotient0>, x<quotient0>, x4
    str x<quotient0>, [x0, #0] // @slothy:writes=[field_buffers]
    adcs x<quotient1>, x<quotient1>, x3
    str x<quotient1>, [x0, #8] // @slothy:writes=[field_buffers]
    adcs x<quotient2>, x<quotient2>, x3
    str x<quotient2>, [x0, #16] // @slothy:writes=[field_buffers]
    adcs x<quotient3>, x<quotient3>, x3
    str x<quotient3>, [x0, #24] // @slothy:writes=[field_buffers]
    adcs x<quotient4>, x<quotient4>, x3
    str x<quotient4>, [x0, #32] // @slothy:writes=[field_buffers]
    adcs x<quotient5>, x<quotient5>, x3
    str x<quotient5>, [x0, #40] // @slothy:writes=[field_buffers]
    adcs x<quotient6>, x<quotient6>, x3
    str x<quotient6>, [x0, #48] // @slothy:writes=[field_buffers]
    adcs x<quotient7>, x<quotient7>, x3
    str x<quotient7>, [x0, #56] // @slothy:writes=[field_buffers]
    adcs x<quotient8>, x<quotient8>, x3
    str x<quotient8>, [x0, #64] // @slothy:writes=[field_buffers]
    adcs x<quotient9>, x<quotient9>, x3
    str x<quotient9>, [x0, #72] // @slothy:writes=[field_buffers]
    adcs x<quotient10>, x<quotient10>, x3
    str x<quotient10>, [x0, #80] // @slothy:writes=[field_buffers]
    adc x<quotient11>, x<quotient11>, x3
    str x<quotient11>, [x0, #88] // @slothy:writes=[field_buffers]
slothy_zone2_end:

// Square the uncarried input sum and cancel the two individual squares.
slothy_zone3_begin:
    ldr q<neon_left0>, [sp, #544] // @slothy:reads=[scratch_word68,scratch_word69]
    ldr q<neon_left1>, [sp, #560] // @slothy:reads=[scratch_word70,scratch_word71]
    ldr q<neon_left2>, [sp, #576] // @slothy:reads=[scratch_word72,scratch_word73]
    ldr q<neon_left3>, [sp, #592] // @slothy:reads=[scratch_word74,scratch_word75]
    ldr q<neon_left4>, [sp, #608] // @slothy:reads=[scratch_word76,scratch_word77]
    ldr q<neon_left5>, [sp, #624] // @slothy:reads=[scratch_word78,scratch_word79]
    ldr q<neon_left6>, [sp, #640] // @slothy:reads=[scratch_word80,scratch_word81]
    ldr q<neon_extra0>, [sp, #656] // @slothy:reads=[scratch_word82,scratch_word83]
    ldr q<neon_extra1>, [sp, #672] // @slothy:reads=[scratch_word84,scratch_word85]
    ldr q<neon_extra2>, [sp, #688] // @slothy:reads=[scratch_word86,scratch_word87]
    ldr q<neon_extra3>, [sp, #704] // @slothy:reads=[scratch_word88,scratch_word89]
    ldr q<neon_extra4>, [sp, #720] // @slothy:reads=[scratch_word90,scratch_word91]
    ldr q<neon_extra5>, [sp, #736] // @slothy:reads=[scratch_word92,scratch_word93]
    ldr q<neon_extra6>, [sp, #752] // @slothy:reads=[scratch_word94,scratch_word95]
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
    ext v<neon_shift0>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    ext v<neon_shift1>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    ext v<neon_shift2>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    ext v<neon_shift3>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    ext v<neon_shift4>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    ext v<neon_shift5>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    ext v<neon_shift6>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    mov x<diag_shift>, #0x100000000
    dup v<diag_shift>.2d, x<diag_shift>
    movz x<fold_scalar_factor>, #656
    dup v<fold_factor>.2s, w<fold_scalar_factor>
    mov x<fold_carry>, #0
    ushl v<neon_left0_diag>.4s, v<neon_left0>.4s, v<diag_shift>.4s
    umull v<blocked_coeff0>.2d, v<neon_left0_diag>.2s, v<neon_left0>.s[0]
    ldr q<square_sum>, [sp, #112] // @slothy:reads=[scratch_word14,scratch_word15]
    sub v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<square_sum>.2d
    umull2 v<blocked_coeff1>.2d, v<neon_left0>.4s, v<neon_right0>.s[0]
    ushl v<neon_shift0_diag>.4s, v<neon_shift0>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff1>.2d, v<neon_shift0_diag>.2s, v<neon_left0>.s[1]
    ldr q<square_sum>, [sp, #128] // @slothy:reads=[scratch_word16,scratch_word17]
    sub v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<square_sum>.2d
    umull v<blocked_coeff2>.2d, v<neon_left1>.2s, v<neon_right0>.s[0]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift0>.4s, v<neon_right0>.s[1]
    umlal2 v<blocked_coeff2>.2d, v<neon_left0_diag>.4s, v<neon_left0>.s[2]
    ldr q<square_sum>, [sp, #144] // @slothy:reads=[scratch_word18,scratch_word19]
    sub v<blocked_coeff2>.2d, v<blocked_coeff2>.2d, v<square_sum>.2d
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #768] // @slothy:writes=[scratch_word96]
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #776] // @slothy:writes=[scratch_word97]
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #784] // @slothy:writes=[scratch_word98]
    umull2 v<blocked_coeff0>.2d, v<neon_left1>.4s, v<neon_right0>.s[0]
    umlal v<blocked_coeff0>.2d, v<neon_shift1>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff0>.2d, v<neon_left1>.2s, v<neon_right0>.s[2]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift0_diag>.4s, v<neon_left0>.s[3]
    ldr q<square_sum>, [sp, #160] // @slothy:reads=[scratch_word20,scratch_word21]
    sub v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<square_sum>.2d
    umull v<blocked_coeff1>.2d, v<neon_left2>.2s, v<neon_right0>.s[0]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift1>.4s, v<neon_right0>.s[1]
    umlal2 v<blocked_coeff1>.2d, v<neon_left1>.4s, v<neon_right0>.s[2]
    umlal v<blocked_coeff1>.2d, v<neon_shift1>.2s, v<neon_right0>.s[3]
    ushl v<neon_left1_diag>.4s, v<neon_left1>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff1>.2d, v<neon_left1_diag>.2s, v<neon_left1>.s[0]
    ldr q<square_sum>, [sp, #176] // @slothy:reads=[scratch_word22,scratch_word23]
    sub v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<square_sum>.2d
    umull2 v<blocked_coeff2>.2d, v<neon_left2>.4s, v<neon_right0>.s[0]
    umlal v<blocked_coeff2>.2d, v<neon_shift2>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff2>.2d, v<neon_left2>.2s, v<neon_right0>.s[2]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift1>.4s, v<neon_right0>.s[3]
    umlal2 v<blocked_coeff2>.2d, v<neon_left1>.4s, v<neon_right1>.s[0]
    ushl v<neon_shift1_diag>.4s, v<neon_shift1>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff2>.2d, v<neon_shift1_diag>.2s, v<neon_left1>.s[1]
    ldr q<square_sum>, [sp, #192] // @slothy:reads=[scratch_word24,scratch_word25]
    sub v<blocked_coeff2>.2d, v<blocked_coeff2>.2d, v<square_sum>.2d
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #792] // @slothy:writes=[scratch_word99]
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #800] // @slothy:writes=[scratch_word100]
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #808] // @slothy:writes=[scratch_word101]
    umull v<blocked_coeff0>.2d, v<neon_left3>.2s, v<neon_right0>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift2>.4s, v<neon_right0>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left2>.4s, v<neon_right0>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift2>.2s, v<neon_right0>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left2>.2s, v<neon_right1>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift1>.4s, v<neon_right1>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left1_diag>.4s, v<neon_left1>.s[2]
    ldr q<square_sum>, [sp, #208] // @slothy:reads=[scratch_word26,scratch_word27]
    sub v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<square_sum>.2d
    umull2 v<blocked_coeff1>.2d, v<neon_left3>.4s, v<neon_right0>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift3>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left3>.2s, v<neon_right0>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift2>.4s, v<neon_right0>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left2>.4s, v<neon_right1>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift2>.2s, v<neon_right1>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left2>.2s, v<neon_right1>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift1_diag>.4s, v<neon_left1>.s[3]
    ldr q<square_sum>, [sp, #224] // @slothy:reads=[scratch_word28,scratch_word29]
    sub v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<square_sum>.2d
    umull v<blocked_coeff2>.2d, v<neon_left4>.2s, v<neon_right0>.s[0]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift3>.4s, v<neon_right0>.s[1]
    umlal2 v<blocked_coeff2>.2d, v<neon_left3>.4s, v<neon_right0>.s[2]
    umlal v<blocked_coeff2>.2d, v<neon_shift3>.2s, v<neon_right0>.s[3]
    umlal v<blocked_coeff2>.2d, v<neon_left3>.2s, v<neon_right1>.s[0]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift2>.4s, v<neon_right1>.s[1]
    umlal2 v<blocked_coeff2>.2d, v<neon_left2>.4s, v<neon_right1>.s[2]
    umlal v<blocked_coeff2>.2d, v<neon_shift2>.2s, v<neon_right1>.s[3]
    ushl v<neon_left2_diag>.4s, v<neon_left2>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff2>.2d, v<neon_left2_diag>.2s, v<neon_left2>.s[0]
    ldr q<square_sum>, [sp, #240] // @slothy:reads=[scratch_word30,scratch_word31]
    sub v<blocked_coeff2>.2d, v<blocked_coeff2>.2d, v<square_sum>.2d
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #816] // @slothy:writes=[scratch_word102]
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #824] // @slothy:writes=[scratch_word103]
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #832] // @slothy:writes=[scratch_word104]
    umull2 v<blocked_coeff0>.2d, v<neon_left4>.4s, v<neon_right0>.s[0]
    umlal v<blocked_coeff0>.2d, v<neon_shift4>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff0>.2d, v<neon_left4>.2s, v<neon_right0>.s[2]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift3>.4s, v<neon_right0>.s[3]
    umlal2 v<blocked_coeff0>.2d, v<neon_left3>.4s, v<neon_right1>.s[0]
    umlal v<blocked_coeff0>.2d, v<neon_shift3>.2s, v<neon_right1>.s[1]
    umlal v<blocked_coeff0>.2d, v<neon_left3>.2s, v<neon_right1>.s[2]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift2>.4s, v<neon_right1>.s[3]
    umlal2 v<blocked_coeff0>.2d, v<neon_left2>.4s, v<neon_right2>.s[0]
    ushl v<neon_shift2_diag>.4s, v<neon_shift2>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff0>.2d, v<neon_shift2_diag>.2s, v<neon_left2>.s[1]
    ldr q<square_sum>, [sp, #256] // @slothy:reads=[scratch_word32,scratch_word33]
    sub v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<square_sum>.2d
    umull v<blocked_coeff1>.2d, v<neon_left5>.2s, v<neon_right0>.s[0]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift4>.4s, v<neon_right0>.s[1]
    umlal2 v<blocked_coeff1>.2d, v<neon_left4>.4s, v<neon_right0>.s[2]
    umlal v<blocked_coeff1>.2d, v<neon_shift4>.2s, v<neon_right0>.s[3]
    umlal v<blocked_coeff1>.2d, v<neon_left4>.2s, v<neon_right1>.s[0]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift3>.4s, v<neon_right1>.s[1]
    umlal2 v<blocked_coeff1>.2d, v<neon_left3>.4s, v<neon_right1>.s[2]
    umlal v<blocked_coeff1>.2d, v<neon_shift3>.2s, v<neon_right1>.s[3]
    umlal v<blocked_coeff1>.2d, v<neon_left3>.2s, v<neon_right2>.s[0]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift2>.4s, v<neon_right2>.s[1]
    umlal2 v<blocked_coeff1>.2d, v<neon_left2_diag>.4s, v<neon_left2>.s[2]
    ldr q<square_sum>, [sp, #272] // @slothy:reads=[scratch_word34,scratch_word35]
    sub v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<square_sum>.2d
    umull2 v<blocked_coeff2>.2d, v<neon_left5>.4s, v<neon_right0>.s[0]
    umlal v<blocked_coeff2>.2d, v<neon_shift5>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff2>.2d, v<neon_left5>.2s, v<neon_right0>.s[2]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift4>.4s, v<neon_right0>.s[3]
    umlal2 v<blocked_coeff2>.2d, v<neon_left4>.4s, v<neon_right1>.s[0]
    umlal v<blocked_coeff2>.2d, v<neon_shift4>.2s, v<neon_right1>.s[1]
    umlal v<blocked_coeff2>.2d, v<neon_left4>.2s, v<neon_right1>.s[2]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift3>.4s, v<neon_right1>.s[3]
    umlal2 v<blocked_coeff2>.2d, v<neon_left3>.4s, v<neon_right2>.s[0]
    umlal v<blocked_coeff2>.2d, v<neon_shift3>.2s, v<neon_right2>.s[1]
    umlal v<blocked_coeff2>.2d, v<neon_left3>.2s, v<neon_right2>.s[2]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift2_diag>.4s, v<neon_left2>.s[3]
    ldr q<square_sum>, [sp, #288] // @slothy:reads=[scratch_word36,scratch_word37]
    sub v<blocked_coeff2>.2d, v<blocked_coeff2>.2d, v<square_sum>.2d
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #840] // @slothy:writes=[scratch_word105]
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #848] // @slothy:writes=[scratch_word106]
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #856] // @slothy:writes=[scratch_word107]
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
    ushl v<neon_left3_diag>.4s, v<neon_left3>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff0>.2d, v<neon_left3_diag>.2s, v<neon_left3>.s[0]
    ldr q<square_sum>, [sp, #304] // @slothy:reads=[scratch_word38,scratch_word39]
    sub v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<square_sum>.2d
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
    ushl v<neon_shift3_diag>.4s, v<neon_shift3>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff1>.2d, v<neon_shift3_diag>.2s, v<neon_left3>.s[1]
    ldr q<square_sum>, [sp, #320] // @slothy:reads=[scratch_word40,scratch_word41]
    sub v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<square_sum>.2d
    umull2 v<blocked_coeff2>.2d, v<neon_left6>.4s, v<neon_right0>.s[2]
    umlal v<blocked_coeff2>.2d, v<neon_shift6>.2s, v<neon_right0>.s[3]
    umlal v<blocked_coeff2>.2d, v<neon_left6>.2s, v<neon_right1>.s[0]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift5>.4s, v<neon_right1>.s[1]
    umlal2 v<blocked_coeff2>.2d, v<neon_left5>.4s, v<neon_right1>.s[2]
    umlal v<blocked_coeff2>.2d, v<neon_shift5>.2s, v<neon_right1>.s[3]
    umlal v<blocked_coeff2>.2d, v<neon_left5>.2s, v<neon_right2>.s[0]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift4>.4s, v<neon_right2>.s[1]
    umlal2 v<blocked_coeff2>.2d, v<neon_left4>.4s, v<neon_right2>.s[2]
    umlal v<blocked_coeff2>.2d, v<neon_shift4>.2s, v<neon_right2>.s[3]
    umlal v<blocked_coeff2>.2d, v<neon_left4>.2s, v<neon_right3>.s[0]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift3>.4s, v<neon_right3>.s[1]
    umlal2 v<blocked_coeff2>.2d, v<neon_left3_diag>.4s, v<neon_left3>.s[2]
    ldr q<square_sum>, [sp, #336] // @slothy:reads=[scratch_word42,scratch_word43]
    sub v<blocked_coeff2>.2d, v<blocked_coeff2>.2d, v<square_sum>.2d
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #864] // @slothy:writes=[scratch_word108]
    ldr d<fold_lower_digits>, [sp, #768] // @slothy:reads=[scratch_word96]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    mov x<fold_word0>, x<fold_chunk>
    ldr d<fold_lower_digits>, [sp, #776] // @slothy:reads=[scratch_word97]
    umlal v<blocked_coeff2>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word0>, x<fold_word0>, x<fold_chunk>, lsl #58
    lsr x<fold_word1>, x<fold_chunk>, #6
    umull2 v<blocked_coeff0>.2d, v<neon_left6>.4s, v<neon_right1>.s[0]
    umlal v<blocked_coeff0>.2d, v<neon_shift6>.2s, v<neon_right1>.s[1]
    umlal v<blocked_coeff0>.2d, v<neon_left6>.2s, v<neon_right1>.s[2]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift5>.4s, v<neon_right1>.s[3]
    umlal2 v<blocked_coeff0>.2d, v<neon_left5>.4s, v<neon_right2>.s[0]
    umlal v<blocked_coeff0>.2d, v<neon_shift5>.2s, v<neon_right2>.s[1]
    umlal v<blocked_coeff0>.2d, v<neon_left5>.2s, v<neon_right2>.s[2]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift4>.4s, v<neon_right2>.s[3]
    umlal2 v<blocked_coeff0>.2d, v<neon_left4>.4s, v<neon_right3>.s[0]
    umlal v<blocked_coeff0>.2d, v<neon_shift4>.2s, v<neon_right3>.s[1]
    umlal v<blocked_coeff0>.2d, v<neon_left4>.2s, v<neon_right3>.s[2]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift3_diag>.4s, v<neon_left3>.s[3]
    ldr q<square_sum>, [sp, #352] // @slothy:reads=[scratch_word44,scratch_word45]
    sub v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<square_sum>.2d
    umull2 v<blocked_coeff1>.2d, v<neon_left6>.4s, v<neon_right1>.s[2]
    umlal v<blocked_coeff1>.2d, v<neon_shift6>.2s, v<neon_right1>.s[3]
    umlal v<blocked_coeff1>.2d, v<neon_left6>.2s, v<neon_right2>.s[0]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift5>.4s, v<neon_right2>.s[1]
    umlal2 v<blocked_coeff1>.2d, v<neon_left5>.4s, v<neon_right2>.s[2]
    umlal v<blocked_coeff1>.2d, v<neon_shift5>.2s, v<neon_right2>.s[3]
    umlal v<blocked_coeff1>.2d, v<neon_left5>.2s, v<neon_right3>.s[0]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift4>.4s, v<neon_right3>.s[1]
    umlal2 v<blocked_coeff1>.2d, v<neon_left4>.4s, v<neon_right3>.s[2]
    umlal v<blocked_coeff1>.2d, v<neon_shift4>.2s, v<neon_right3>.s[3]
    ushl v<neon_left4_diag>.4s, v<neon_left4>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff1>.2d, v<neon_left4_diag>.2s, v<neon_left4>.s[0]
    ldr q<square_sum>, [sp, #368] // @slothy:reads=[scratch_word46,scratch_word47]
    sub v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<square_sum>.2d
    umull2 v<blocked_coeff2>.2d, v<neon_left6>.4s, v<neon_right2>.s[0]
    umlal v<blocked_coeff2>.2d, v<neon_shift6>.2s, v<neon_right2>.s[1]
    umlal v<blocked_coeff2>.2d, v<neon_left6>.2s, v<neon_right2>.s[2]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift5>.4s, v<neon_right2>.s[3]
    umlal2 v<blocked_coeff2>.2d, v<neon_left5>.4s, v<neon_right3>.s[0]
    umlal v<blocked_coeff2>.2d, v<neon_shift5>.2s, v<neon_right3>.s[1]
    umlal v<blocked_coeff2>.2d, v<neon_left5>.2s, v<neon_right3>.s[2]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift4>.4s, v<neon_right3>.s[3]
    umlal2 v<blocked_coeff2>.2d, v<neon_left4>.4s, v<neon_right4>.s[0]
    ushl v<neon_shift4_diag>.4s, v<neon_shift4>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff2>.2d, v<neon_shift4_diag>.2s, v<neon_left4>.s[1]
    ldr q<square_sum>, [sp, #384] // @slothy:reads=[scratch_word48,scratch_word49]
    sub v<blocked_coeff2>.2d, v<blocked_coeff2>.2d, v<square_sum>.2d
    ldr d<fold_lower_digits>, [sp, #784] // @slothy:reads=[scratch_word98]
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
    ldr d<fold_lower_digits>, [sp, #792] // @slothy:reads=[scratch_word99]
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
    ldr d<fold_lower_digits>, [sp, #800] // @slothy:reads=[scratch_word100]
    umlal v<blocked_coeff2>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word3>, x<fold_word3>, x<fold_chunk>, lsl #40
    lsr x<fold_word4>, x<fold_chunk>, #24
    umull2 v<blocked_coeff0>.2d, v<neon_left6>.4s, v<neon_right2>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift6>.2s, v<neon_right2>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left6>.2s, v<neon_right3>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift5>.4s, v<neon_right3>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left5>.4s, v<neon_right3>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift5>.2s, v<neon_right3>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left5>.2s, v<neon_right4>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift4>.4s, v<neon_right4>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left4_diag>.4s, v<neon_left4>.s[2]
    ldr q<square_sum>, [sp, #400] // @slothy:reads=[scratch_word50,scratch_word51]
    sub v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<square_sum>.2d
    umull2 v<blocked_coeff1>.2d, v<neon_left6>.4s, v<neon_right3>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift6>.2s, v<neon_right3>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left6>.2s, v<neon_right3>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift5>.4s, v<neon_right3>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left5>.4s, v<neon_right4>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift5>.2s, v<neon_right4>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left5>.2s, v<neon_right4>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift4_diag>.4s, v<neon_left4>.s[3]
    ldr q<square_sum>, [sp, #416] // @slothy:reads=[scratch_word52,scratch_word53]
    sub v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<square_sum>.2d
    umull2 v<blocked_coeff2>.2d, v<neon_left6>.4s, v<neon_right3>.s[2]
    umlal v<blocked_coeff2>.2d, v<neon_shift6>.2s, v<neon_right3>.s[3]
    umlal v<blocked_coeff2>.2d, v<neon_left6>.2s, v<neon_right4>.s[0]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift5>.4s, v<neon_right4>.s[1]
    umlal2 v<blocked_coeff2>.2d, v<neon_left5>.4s, v<neon_right4>.s[2]
    umlal v<blocked_coeff2>.2d, v<neon_shift5>.2s, v<neon_right4>.s[3]
    ushl v<neon_left5_diag>.4s, v<neon_left5>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff2>.2d, v<neon_left5_diag>.2s, v<neon_left5>.s[0]
    ldr q<square_sum>, [sp, #432] // @slothy:reads=[scratch_word54,scratch_word55]
    sub v<blocked_coeff2>.2d, v<blocked_coeff2>.2d, v<square_sum>.2d
    ldr d<fold_lower_digits>, [sp, #808] // @slothy:reads=[scratch_word101]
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
    ldr d<fold_lower_digits>, [sp, #816] // @slothy:reads=[scratch_word102]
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
    ldr d<fold_lower_digits>, [sp, #824] // @slothy:reads=[scratch_word103]
    umlal v<blocked_coeff2>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word6>, x<fold_word6>, x<fold_chunk>, lsl #22
    lsr x<fold_word7>, x<fold_chunk>, #42
    umull2 v<blocked_coeff0>.2d, v<neon_left6>.4s, v<neon_right4>.s[0]
    umlal v<blocked_coeff0>.2d, v<neon_shift6>.2s, v<neon_right4>.s[1]
    umlal v<blocked_coeff0>.2d, v<neon_left6>.2s, v<neon_right4>.s[2]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift5>.4s, v<neon_right4>.s[3]
    umlal2 v<blocked_coeff0>.2d, v<neon_left5>.4s, v<neon_right5>.s[0]
    ushl v<neon_shift5_diag>.4s, v<neon_shift5>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff0>.2d, v<neon_shift5_diag>.2s, v<neon_left5>.s[1]
    ldr q<square_sum>, [sp, #448] // @slothy:reads=[scratch_word56,scratch_word57]
    sub v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<square_sum>.2d
    umull2 v<blocked_coeff1>.2d, v<neon_left6>.4s, v<neon_right4>.s[2]
    umlal v<blocked_coeff1>.2d, v<neon_shift6>.2s, v<neon_right4>.s[3]
    umlal v<blocked_coeff1>.2d, v<neon_left6>.2s, v<neon_right5>.s[0]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift5>.4s, v<neon_right5>.s[1]
    umlal2 v<blocked_coeff1>.2d, v<neon_left5_diag>.4s, v<neon_left5>.s[2]
    ldr q<square_sum>, [sp, #464] // @slothy:reads=[scratch_word58,scratch_word59]
    sub v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<square_sum>.2d
    umull2 v<blocked_coeff2>.2d, v<neon_left6>.4s, v<neon_right5>.s[0]
    umlal v<blocked_coeff2>.2d, v<neon_shift6>.2s, v<neon_right5>.s[1]
    umlal v<blocked_coeff2>.2d, v<neon_left6>.2s, v<neon_right5>.s[2]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift5_diag>.4s, v<neon_left5>.s[3]
    ldr q<square_sum>, [sp, #480] // @slothy:reads=[scratch_word60,scratch_word61]
    sub v<blocked_coeff2>.2d, v<blocked_coeff2>.2d, v<square_sum>.2d
    ldr d<fold_lower_digits>, [sp, #832] // @slothy:reads=[scratch_word104]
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
    ldr d<fold_lower_digits>, [sp, #840] // @slothy:reads=[scratch_word105]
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
    ldr d<fold_lower_digits>, [sp, #848] // @slothy:reads=[scratch_word106]
    umlal v<blocked_coeff2>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word9>, x<fold_word9>, x<fold_chunk>, lsl #4
    umull2 v<blocked_coeff0>.2d, v<neon_left6>.4s, v<neon_right5>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift6>.2s, v<neon_right5>.s[3]
    ushl v<neon_left6_diag>.4s, v<neon_left6>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff0>.2d, v<neon_left6_diag>.2s, v<neon_left6>.s[0]
    ldr q<square_sum>, [sp, #496] // @slothy:reads=[scratch_word62,scratch_word63]
    sub v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<square_sum>.2d
    umull2 v<blocked_coeff1>.2d, v<neon_left6>.4s, v<neon_right6>.s[0]
    ushl v<neon_shift6_diag>.4s, v<neon_shift6>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff1>.2d, v<neon_shift6_diag>.2s, v<neon_left6>.s[1]
    ldr q<square_sum>, [sp, #512] // @slothy:reads=[scratch_word64,scratch_word65]
    sub v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<square_sum>.2d
    umull2 v<blocked_coeff2>.2d, v<neon_left6_diag>.4s, v<neon_left6>.s[2]
    ldr q<square_sum>, [sp, #528] // @slothy:reads=[scratch_word66,scratch_word67]
    sub v<blocked_coeff2>.2d, v<blocked_coeff2>.2d, v<square_sum>.2d
    ldr d<fold_lower_digits>, [sp, #856] // @slothy:reads=[scratch_word107]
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
    ldr d<fold_lower_digits>, [sp, #864] // @slothy:reads=[scratch_word108]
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
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    orr x<fold_word11>, x<fold_word11>, x<fold_even>, lsl #50
    lsr x<fold_word12>, x<fold_even>, #14
    and x<last_multiplier>, x<fold_word0>, #0x3fff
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
    and x3, x<quotient0>, x<quotient1>
    and x3, x3, x<quotient2>
    and x3, x3, x<quotient3>
    and x3, x3, x<quotient4>
    and x3, x3, x<quotient5>
    and x3, x3, x<quotient6>
    and x3, x3, x<quotient7>
    and x3, x3, x<quotient8>
    and x3, x3, x<quotient9>
    and x3, x3, x<quotient10>
    adds x3, x3, #1
    adc x4, x<quotient11>, xzr
    movz x3, #2624, lsl #48
    subs x4, x4, x3
    csel x<quotient11>, x4, x<quotient11>, cs
    adcs x<quotient0>, x<quotient0>, xzr
    str x<quotient0>, [x0, #96] // @slothy:writes=[field_buffers]
    adcs x<quotient1>, x<quotient1>, xzr
    str x<quotient1>, [x0, #104] // @slothy:writes=[field_buffers]
    adcs x<quotient2>, x<quotient2>, xzr
    str x<quotient2>, [x0, #112] // @slothy:writes=[field_buffers]
    adcs x<quotient3>, x<quotient3>, xzr
    str x<quotient3>, [x0, #120] // @slothy:writes=[field_buffers]
    adcs x<quotient4>, x<quotient4>, xzr
    str x<quotient4>, [x0, #128] // @slothy:writes=[field_buffers]
    adcs x<quotient5>, x<quotient5>, xzr
    str x<quotient5>, [x0, #136] // @slothy:writes=[field_buffers]
    adcs x<quotient6>, x<quotient6>, xzr
    str x<quotient6>, [x0, #144] // @slothy:writes=[field_buffers]
    adcs x<quotient7>, x<quotient7>, xzr
    str x<quotient7>, [x0, #152] // @slothy:writes=[field_buffers]
    adcs x<quotient8>, x<quotient8>, xzr
    str x<quotient8>, [x0, #160] // @slothy:writes=[field_buffers]
    adcs x<quotient9>, x<quotient9>, xzr
    str x<quotient9>, [x0, #168] // @slothy:writes=[field_buffers]
    adc x<quotient10>, x<quotient10>, xzr
    str x<quotient10>, [x0, #176] // @slothy:writes=[field_buffers]
    str x<quotient11>, [x0, #184] // @slothy:writes=[field_buffers]
slothy_zone3_end:

    ldp x19, x20, [sp, #0]
    ldp x21, x22, [sp, #16]
    ldp x23, x24, [sp, #32]
    ldp d8, d9, [sp, #48]
    ldp d10, d11, [sp, #64]
    ldp d12, d13, [sp, #80]
    ldp d14, d15, [sp, #96]
    add sp, sp, #880
    ret
.size fe41t2p758m1_xp2a1_montsqr, .-fe41t2p758m1_xp2a1_montsqr
.section .note.GNU-stack,"",%progbits
