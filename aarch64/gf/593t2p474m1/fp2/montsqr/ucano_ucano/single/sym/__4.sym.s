// @id: gf_sat64_593t2p474m1_fp2_montsqr__4
// @tags: sat64, fp2, montsqr, ucano-ucano, fixed-scratch, neon, fmov-pack
// @parent: gf_sat64_593t2p474m1_fp2_montsqr__3
// @sat64-recipe: neon-resident-budgeted-centered-fold-three-squares-block3
// @note: Fold and reduce both components using resident scalar words.
// @sat64-frame: 608
// @sat64-save-x19-x24: yes
// @sat64-save-d8-d15: yes
// @region-live-gprs: x3, x4

// ABI: x0 = out, x1 = a. Each buffer holds 16 little-endian words.
// Coefficients are canonical modulo 593*2^474-1.
// R is 2^512. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe593t2p474m1_xp2a1_montsqr
.type fe593t2p474m1_xp2a1_montsqr, %function
fe593t2p474m1_xp2a1_montsqr:
    sub sp, sp, #608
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
    movi v<unpacked_zero>.16b, #0
    ext v<group_data>.16b, v<unpacked_raw3>.16b, v<unpacked_zero>.16b, #10
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<unpacked4>.16b, v<digits>.16b, v<unpacked_mask>.16b
    str q<unpacked0>, [sp, #384] // @slothy:writes=[scratch_word48,scratch_word49]
    str q<unpacked1>, [sp, #400] // @slothy:writes=[scratch_word50,scratch_word51]
    str q<unpacked2>, [sp, #416] // @slothy:writes=[scratch_word52,scratch_word53]
    str q<unpacked3>, [sp, #432] // @slothy:writes=[scratch_word54,scratch_word55]
    str q<unpacked4>, [sp, #448] // @slothy:writes=[scratch_word56,scratch_word57]
    movi v<unpacked_mask>.16b, #255
    ushr v<unpacked_mask>.4s, v<unpacked_mask>.4s, #3
    ldr q<unpacked_raw0>, [x1, #64] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<unpacked_raw0>.16b, v<unpacked_raw0>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<unpacked_raw0>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<unpacked0>.16b, v<digits>.16b, v<unpacked_mask>.16b
    ldr q<unpacked_raw1>, [x1, #80] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<unpacked_raw0>.16b, v<unpacked_raw1>.16b, #14
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<unpacked1>.16b, v<digits>.16b, v<unpacked_mask>.16b
    ldr q<unpacked_raw2>, [x1, #96] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<unpacked_raw1>.16b, v<unpacked_raw2>.16b, #13
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<unpacked2>.16b, v<digits>.16b, v<unpacked_mask>.16b
    ldr q<unpacked_raw3>, [x1, #112] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<unpacked_raw2>.16b, v<unpacked_raw3>.16b, #11
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<unpacked3>.16b, v<digits>.16b, v<unpacked_mask>.16b
    movi v<unpacked_zero>.16b, #0
    ext v<group_data>.16b, v<unpacked_raw3>.16b, v<unpacked_zero>.16b, #10
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<unpacked4>.16b, v<digits>.16b, v<unpacked_mask>.16b
    str q<unpacked0>, [sp, #464] // @slothy:writes=[scratch_word58,scratch_word59]
    str q<unpacked1>, [sp, #480] // @slothy:writes=[scratch_word60,scratch_word61]
    str q<unpacked2>, [sp, #496] // @slothy:writes=[scratch_word62,scratch_word63]
    str q<unpacked3>, [sp, #512] // @slothy:writes=[scratch_word64,scratch_word65]
    str q<unpacked4>, [sp, #528] // @slothy:writes=[scratch_word66,scratch_word67]
slothy_zone0_end:

// Save the real input square as uncarried coefficient pairs.
slothy_zone1_begin:
    ldr q<neon_left0>, [sp, #384] // @slothy:reads=[scratch_word48,scratch_word49]
    ldr q<neon_left1>, [sp, #400] // @slothy:reads=[scratch_word50,scratch_word51]
    ldr q<neon_left2>, [sp, #416] // @slothy:reads=[scratch_word52,scratch_word53]
    ldr q<neon_left3>, [sp, #432] // @slothy:reads=[scratch_word54,scratch_word55]
    ldr q<neon_left4>, [sp, #448] // @slothy:reads=[scratch_word56,scratch_word57]
    shl v<neon_right0>.4s, v<neon_left0>.4s, #1
    shl v<neon_right1>.4s, v<neon_left1>.4s, #1
    shl v<neon_right2>.4s, v<neon_left2>.4s, #1
    shl v<neon_right3>.4s, v<neon_left3>.4s, #1
    ext v<neon_shift0>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    ext v<neon_shift1>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    ext v<neon_shift2>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    ext v<neon_shift3>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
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
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right0>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right1>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right2>.s[0]
    ushl v<neon_shift2_diag>.4s, v<neon_shift2>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<neon_shift2_diag>.2s, v<neon_left2>.s[1]
    str q<neon_sum0>, [sp, #256] // @slothy:writes=[scratch_word32,scratch_word33]
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right1>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right2>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2_diag>.4s, v<neon_left2>.s[2]
    str q<neon_sum0>, [sp, #272] // @slothy:writes=[scratch_word34,scratch_word35]
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right1>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right2>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift2_diag>.4s, v<neon_left2>.s[3]
    str q<neon_sum0>, [sp, #288] // @slothy:writes=[scratch_word36,scratch_word37]
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right2>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right2>.s[3]
    ushl v<neon_left3_diag>.4s, v<neon_left3>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<neon_left3_diag>.2s, v<neon_left3>.s[0]
    str q<neon_sum0>, [sp, #304] // @slothy:writes=[scratch_word38,scratch_word39]
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right2>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right3>.s[0]
    ushl v<neon_shift3_diag>.4s, v<neon_shift3>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<neon_shift3_diag>.2s, v<neon_left3>.s[1]
    str q<neon_sum0>, [sp, #320] // @slothy:writes=[scratch_word40,scratch_word41]
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right3>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3_diag>.4s, v<neon_left3>.s[2]
    str q<neon_sum0>, [sp, #336] // @slothy:writes=[scratch_word42,scratch_word43]
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right3>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift3_diag>.4s, v<neon_left3>.s[3]
    str q<neon_sum0>, [sp, #352] // @slothy:writes=[scratch_word44,scratch_word45]
    ushl v<neon_left4_diag>.4s, v<neon_left4>.4s, v<diag_shift>.4s
    umull v<neon_sum0>.2d, v<neon_left4_diag>.2s, v<neon_left4>.s[0]
    str q<neon_sum0>, [sp, #368] // @slothy:writes=[scratch_word46,scratch_word47]
slothy_zone1_end:

// Carry the signed difference of the two input squares.
slothy_zone2_begin:
    ldr q<neon_left0>, [sp, #464] // @slothy:reads=[scratch_word58,scratch_word59]
    ldr q<neon_left1>, [sp, #480] // @slothy:reads=[scratch_word60,scratch_word61]
    ldr q<neon_left2>, [sp, #496] // @slothy:reads=[scratch_word62,scratch_word63]
    ldr q<neon_left3>, [sp, #512] // @slothy:reads=[scratch_word64,scratch_word65]
    ldr q<neon_left4>, [sp, #528] // @slothy:reads=[scratch_word66,scratch_word67]
    shl v<neon_right0>.4s, v<neon_left0>.4s, #1
    shl v<neon_right1>.4s, v<neon_left1>.4s, #1
    shl v<neon_right2>.4s, v<neon_left2>.4s, #1
    shl v<neon_right3>.4s, v<neon_left3>.4s, #1
    ext v<neon_shift0>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    ext v<neon_shift1>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    ext v<neon_shift2>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    ext v<neon_shift3>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    mov x<diag_shift>, #0x100000000
    dup v<diag_shift>.2d, x<diag_shift>
    movz x<fold_scalar_factor>, #17408
    movk x<fold_scalar_factor>, #9, lsl #16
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
    str x<fold_chunk>, [sp, #544] // @slothy:writes=[scratch_word68]
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    asr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #552] // @slothy:writes=[scratch_word69]
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    asr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #560] // @slothy:writes=[scratch_word70]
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
    str x<fold_chunk>, [sp, #568] // @slothy:writes=[scratch_word71]
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    asr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #576] // @slothy:writes=[scratch_word72]
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    asr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #584] // @slothy:writes=[scratch_word73]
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
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    asr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #592] // @slothy:writes=[scratch_word74]
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    asr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #600] // @slothy:writes=[scratch_word75]
    umull v<blocked_coeff0>.2d, v<neon_left4>.2s, v<neon_right0>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift3>.4s, v<neon_right0>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left3>.4s, v<neon_right0>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift3>.2s, v<neon_right0>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left3>.2s, v<neon_right1>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift2>.4s, v<neon_right1>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left2>.4s, v<neon_right1>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift2>.2s, v<neon_right1>.s[3]
    ushl v<neon_left2_diag>.4s, v<neon_left2>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff0>.2d, v<neon_left2_diag>.2s, v<neon_left2>.s[0]
    ldr q<first_square>, [sp, #240] // @slothy:reads=[scratch_word30,scratch_word31]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff0>.2d
    str q<square_sum>, [sp, #240] // @slothy:writes=[scratch_word30,scratch_word31]
    sub v<blocked_coeff0>.2d, v<first_square>.2d, v<blocked_coeff0>.2d
    umull v<blocked_coeff1>.2d, v<neon_left4>.2s, v<neon_right0>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift3>.4s, v<neon_right0>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left3>.4s, v<neon_right1>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift3>.2s, v<neon_right1>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left3>.2s, v<neon_right1>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift2>.4s, v<neon_right1>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left2>.4s, v<neon_right2>.s[0]
    ushl v<neon_shift2_diag>.4s, v<neon_shift2>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff1>.2d, v<neon_shift2_diag>.2s, v<neon_left2>.s[1]
    ldr q<first_square>, [sp, #256] // @slothy:reads=[scratch_word32,scratch_word33]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff1>.2d
    str q<square_sum>, [sp, #256] // @slothy:writes=[scratch_word32,scratch_word33]
    sub v<blocked_coeff1>.2d, v<first_square>.2d, v<blocked_coeff1>.2d
    ldr d<fold_lower_digits>, [sp, #544] // @slothy:reads=[scratch_word68]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, #0x40000
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    mov x<fold_word0>, x<fold_chunk>
    ldr d<fold_lower_digits>, [sp, #552] // @slothy:reads=[scratch_word69]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word0>, x<fold_word0>, x<fold_chunk>, lsl #58
    lsr x<fold_word1>, x<fold_chunk>, #6
    umull v<blocked_coeff0>.2d, v<neon_left4>.2s, v<neon_right1>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift3>.4s, v<neon_right1>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left3>.4s, v<neon_right1>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift3>.2s, v<neon_right1>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left3>.2s, v<neon_right2>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift2>.4s, v<neon_right2>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left2_diag>.4s, v<neon_left2>.s[2]
    ldr q<first_square>, [sp, #272] // @slothy:reads=[scratch_word34,scratch_word35]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff0>.2d
    str q<square_sum>, [sp, #272] // @slothy:writes=[scratch_word34,scratch_word35]
    sub v<blocked_coeff0>.2d, v<first_square>.2d, v<blocked_coeff0>.2d
    umull v<blocked_coeff1>.2d, v<neon_left4>.2s, v<neon_right1>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift3>.4s, v<neon_right1>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left3>.4s, v<neon_right2>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift3>.2s, v<neon_right2>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left3>.2s, v<neon_right2>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift2_diag>.4s, v<neon_left2>.s[3]
    ldr q<first_square>, [sp, #288] // @slothy:reads=[scratch_word36,scratch_word37]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff1>.2d
    str q<square_sum>, [sp, #288] // @slothy:writes=[scratch_word36,scratch_word37]
    sub v<blocked_coeff1>.2d, v<first_square>.2d, v<blocked_coeff1>.2d
    umull v<blocked_coeff2>.2d, v<neon_left4>.2s, v<neon_right2>.s[0]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift3>.4s, v<neon_right2>.s[1]
    umlal2 v<blocked_coeff2>.2d, v<neon_left3>.4s, v<neon_right2>.s[2]
    umlal v<blocked_coeff2>.2d, v<neon_shift3>.2s, v<neon_right2>.s[3]
    ushl v<neon_left3_diag>.4s, v<neon_left3>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff2>.2d, v<neon_left3_diag>.2s, v<neon_left3>.s[0]
    ldr q<first_square>, [sp, #304] // @slothy:reads=[scratch_word38,scratch_word39]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff2>.2d
    str q<square_sum>, [sp, #304] // @slothy:writes=[scratch_word38,scratch_word39]
    sub v<blocked_coeff2>.2d, v<first_square>.2d, v<blocked_coeff2>.2d
    ldr d<fold_lower_digits>, [sp, #560] // @slothy:reads=[scratch_word70]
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
    ldr d<fold_lower_digits>, [sp, #568] // @slothy:reads=[scratch_word71]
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
    ldr d<fold_lower_digits>, [sp, #576] // @slothy:reads=[scratch_word72]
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
    umull v<blocked_coeff0>.2d, v<neon_left4>.2s, v<neon_right2>.s[2]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift3>.4s, v<neon_right2>.s[3]
    umlal2 v<blocked_coeff0>.2d, v<neon_left3>.4s, v<neon_right3>.s[0]
    ushl v<neon_shift3_diag>.4s, v<neon_shift3>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff0>.2d, v<neon_shift3_diag>.2s, v<neon_left3>.s[1]
    ldr q<first_square>, [sp, #320] // @slothy:reads=[scratch_word40,scratch_word41]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff0>.2d
    str q<square_sum>, [sp, #320] // @slothy:writes=[scratch_word40,scratch_word41]
    sub v<blocked_coeff0>.2d, v<first_square>.2d, v<blocked_coeff0>.2d
    umull v<blocked_coeff1>.2d, v<neon_left4>.2s, v<neon_right3>.s[0]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift3>.4s, v<neon_right3>.s[1]
    umlal2 v<blocked_coeff1>.2d, v<neon_left3_diag>.4s, v<neon_left3>.s[2]
    ldr q<first_square>, [sp, #336] // @slothy:reads=[scratch_word42,scratch_word43]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff1>.2d
    str q<square_sum>, [sp, #336] // @slothy:writes=[scratch_word42,scratch_word43]
    sub v<blocked_coeff1>.2d, v<first_square>.2d, v<blocked_coeff1>.2d
    umull v<blocked_coeff2>.2d, v<neon_left4>.2s, v<neon_right3>.s[2]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift3_diag>.4s, v<neon_left3>.s[3]
    ldr q<first_square>, [sp, #352] // @slothy:reads=[scratch_word44,scratch_word45]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff2>.2d
    str q<square_sum>, [sp, #352] // @slothy:writes=[scratch_word44,scratch_word45]
    sub v<blocked_coeff2>.2d, v<first_square>.2d, v<blocked_coeff2>.2d
    ldr d<fold_lower_digits>, [sp, #584] // @slothy:reads=[scratch_word73]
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
    ldr d<fold_lower_digits>, [sp, #592] // @slothy:reads=[scratch_word74]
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
    ldr d<fold_lower_digits>, [sp, #600] // @slothy:reads=[scratch_word75]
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
    ushl v<neon_left4_diag>.4s, v<neon_left4>.4s, v<diag_shift>.4s
    umull v<blocked_coeff0>.2d, v<neon_left4_diag>.2s, v<neon_left4>.s[0]
    ldr q<first_square>, [sp, #368] // @slothy:reads=[scratch_word46,scratch_word47]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff0>.2d
    str q<square_sum>, [sp, #368] // @slothy:writes=[scratch_word46,scratch_word47]
    sub v<blocked_coeff0>.2d, v<first_square>.2d, v<blocked_coeff0>.2d
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    orr x<fold_word7>, x<fold_word7>, x<fold_even>, lsl #16
    asr x<fold_sign>, x<fold_even>, #63
    mov x<fold_word8>, x<fold_sign>
    eor x<last_multiplier>, x<fold_word0>, #0x800000000000
    sbfx x<last_multiplier>, x<last_multiplier>, #0, #48
    movz x<quotient_factor>, #593
    mul x<correction_lo>, x<last_multiplier>, x<quotient_factor>
    asr x<correction_hi>, x<correction_lo>, #22
    extr x<quotient0>, x<fold_word1>, x<fold_word0>, #48
    extr x<quotient1>, x<fold_word2>, x<fold_word1>, #48
    extr x<quotient2>, x<fold_word3>, x<fold_word2>, #48
    extr x<quotient3>, x<fold_word4>, x<fold_word3>, #48
    extr x<quotient4>, x<fold_word5>, x<fold_word4>, #48
    extr x<quotient5>, x<fold_word6>, x<fold_word5>, #48
    extr x<quotient6>, x<fold_word7>, x<fold_word6>, #48
    adds x<quotient6>, x<quotient6>, x<correction_lo>, lsl #42
    extr x<quotient7>, x<fold_word8>, x<fold_word7>, #48
    adc x<quotient7>, x<quotient7>, x<correction_hi>
    movz x4, #48128, lsl #16
    movk x4, #65526, lsl #32
    movk x4, #65535, lsl #48
    and x4, x4, x<quotient7>, asr #63
    lsr x3, x<quotient7>, #63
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
    sbc x<quotient7>, x<quotient7>, x4
    str x<quotient7>, [x0, #56] // @slothy:writes=[field_buffers]
slothy_zone2_end:

// Square the uncarried input sum and cancel the two individual squares.
slothy_zone3_begin:
    ldr q<neon_left0>, [sp, #384] // @slothy:reads=[scratch_word48,scratch_word49]
    ldr q<neon_left1>, [sp, #400] // @slothy:reads=[scratch_word50,scratch_word51]
    ldr q<neon_left2>, [sp, #416] // @slothy:reads=[scratch_word52,scratch_word53]
    ldr q<neon_left3>, [sp, #432] // @slothy:reads=[scratch_word54,scratch_word55]
    ldr q<neon_left4>, [sp, #448] // @slothy:reads=[scratch_word56,scratch_word57]
    ldr q<neon_extra0>, [sp, #464] // @slothy:reads=[scratch_word58,scratch_word59]
    ldr q<neon_extra1>, [sp, #480] // @slothy:reads=[scratch_word60,scratch_word61]
    ldr q<neon_extra2>, [sp, #496] // @slothy:reads=[scratch_word62,scratch_word63]
    ldr q<neon_extra3>, [sp, #512] // @slothy:reads=[scratch_word64,scratch_word65]
    ldr q<neon_extra4>, [sp, #528] // @slothy:reads=[scratch_word66,scratch_word67]
    add v<neon_left0>.4s, v<neon_left0>.4s, v<neon_extra0>.4s
    add v<neon_left1>.4s, v<neon_left1>.4s, v<neon_extra1>.4s
    add v<neon_left2>.4s, v<neon_left2>.4s, v<neon_extra2>.4s
    add v<neon_left3>.4s, v<neon_left3>.4s, v<neon_extra3>.4s
    add v<neon_left4>.4s, v<neon_left4>.4s, v<neon_extra4>.4s
    shl v<neon_right0>.4s, v<neon_left0>.4s, #1
    shl v<neon_right1>.4s, v<neon_left1>.4s, #1
    shl v<neon_right2>.4s, v<neon_left2>.4s, #1
    shl v<neon_right3>.4s, v<neon_left3>.4s, #1
    ext v<neon_shift0>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    ext v<neon_shift1>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    ext v<neon_shift2>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    ext v<neon_shift3>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    mov x<diag_shift>, #0x100000000
    dup v<diag_shift>.2d, x<diag_shift>
    movz x<fold_scalar_factor>, #17408
    movk x<fold_scalar_factor>, #9, lsl #16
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
    str x<fold_chunk>, [sp, #544] // @slothy:writes=[scratch_word68]
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #552] // @slothy:writes=[scratch_word69]
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #560] // @slothy:writes=[scratch_word70]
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
    str x<fold_chunk>, [sp, #568] // @slothy:writes=[scratch_word71]
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #576] // @slothy:writes=[scratch_word72]
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #584] // @slothy:writes=[scratch_word73]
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
    str x<fold_chunk>, [sp, #592] // @slothy:writes=[scratch_word74]
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #600] // @slothy:writes=[scratch_word75]
    ldr d<fold_lower_digits>, [sp, #544] // @slothy:reads=[scratch_word68]
    umlal v<blocked_coeff2>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, #0x40000
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    mov x<fold_word0>, x<fold_chunk>
    umull v<blocked_coeff0>.2d, v<neon_left4>.2s, v<neon_right0>.s[2]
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
    umull v<blocked_coeff1>.2d, v<neon_left4>.2s, v<neon_right1>.s[0]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift3>.4s, v<neon_right1>.s[1]
    umlal2 v<blocked_coeff1>.2d, v<neon_left3>.4s, v<neon_right1>.s[2]
    umlal v<blocked_coeff1>.2d, v<neon_shift3>.2s, v<neon_right1>.s[3]
    umlal v<blocked_coeff1>.2d, v<neon_left3>.2s, v<neon_right2>.s[0]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift2>.4s, v<neon_right2>.s[1]
    umlal2 v<blocked_coeff1>.2d, v<neon_left2_diag>.4s, v<neon_left2>.s[2]
    ldr q<square_sum>, [sp, #272] // @slothy:reads=[scratch_word34,scratch_word35]
    sub v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<square_sum>.2d
    umull v<blocked_coeff2>.2d, v<neon_left4>.2s, v<neon_right1>.s[2]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift3>.4s, v<neon_right1>.s[3]
    umlal2 v<blocked_coeff2>.2d, v<neon_left3>.4s, v<neon_right2>.s[0]
    umlal v<blocked_coeff2>.2d, v<neon_shift3>.2s, v<neon_right2>.s[1]
    umlal v<blocked_coeff2>.2d, v<neon_left3>.2s, v<neon_right2>.s[2]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift2_diag>.4s, v<neon_left2>.s[3]
    ldr q<square_sum>, [sp, #288] // @slothy:reads=[scratch_word36,scratch_word37]
    sub v<blocked_coeff2>.2d, v<blocked_coeff2>.2d, v<square_sum>.2d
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
    ldr d<fold_lower_digits>, [sp, #568] // @slothy:reads=[scratch_word71]
    umlal v<blocked_coeff2>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word2>, x<fold_word2>, x<fold_chunk>, lsl #46
    lsr x<fold_word3>, x<fold_chunk>, #18
    umull v<blocked_coeff0>.2d, v<neon_left4>.2s, v<neon_right2>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift3>.4s, v<neon_right2>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left3>.4s, v<neon_right2>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift3>.2s, v<neon_right2>.s[3]
    ushl v<neon_left3_diag>.4s, v<neon_left3>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff0>.2d, v<neon_left3_diag>.2s, v<neon_left3>.s[0]
    ldr q<square_sum>, [sp, #304] // @slothy:reads=[scratch_word38,scratch_word39]
    sub v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<square_sum>.2d
    umull v<blocked_coeff1>.2d, v<neon_left4>.2s, v<neon_right2>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift3>.4s, v<neon_right2>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left3>.4s, v<neon_right3>.s[0]
    ushl v<neon_shift3_diag>.4s, v<neon_shift3>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff1>.2d, v<neon_shift3_diag>.2s, v<neon_left3>.s[1]
    ldr q<square_sum>, [sp, #320] // @slothy:reads=[scratch_word40,scratch_word41]
    sub v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<square_sum>.2d
    umull v<blocked_coeff2>.2d, v<neon_left4>.2s, v<neon_right3>.s[0]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift3>.4s, v<neon_right3>.s[1]
    umlal2 v<blocked_coeff2>.2d, v<neon_left3_diag>.4s, v<neon_left3>.s[2]
    ldr q<square_sum>, [sp, #336] // @slothy:reads=[scratch_word42,scratch_word43]
    sub v<blocked_coeff2>.2d, v<blocked_coeff2>.2d, v<square_sum>.2d
    ldr d<fold_lower_digits>, [sp, #576] // @slothy:reads=[scratch_word72]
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
    ldr d<fold_lower_digits>, [sp, #584] // @slothy:reads=[scratch_word73]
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
    ldr d<fold_lower_digits>, [sp, #592] // @slothy:reads=[scratch_word74]
    umlal v<blocked_coeff2>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word5>, x<fold_word5>, x<fold_chunk>, lsl #28
    lsr x<fold_word6>, x<fold_chunk>, #36
    umull v<blocked_coeff0>.2d, v<neon_left4>.2s, v<neon_right3>.s[2]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift3_diag>.4s, v<neon_left3>.s[3]
    ldr q<square_sum>, [sp, #352] // @slothy:reads=[scratch_word44,scratch_word45]
    sub v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<square_sum>.2d
    ushl v<neon_left4_diag>.4s, v<neon_left4>.4s, v<diag_shift>.4s
    umull v<blocked_coeff1>.2d, v<neon_left4_diag>.2s, v<neon_left4>.s[0]
    ldr q<square_sum>, [sp, #368] // @slothy:reads=[scratch_word46,scratch_word47]
    sub v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<square_sum>.2d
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
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    orr x<fold_word7>, x<fold_word7>, x<fold_even>, lsl #16
    mov x<fold_word8>, #0
    eor x<last_multiplier>, x<fold_word0>, #0x800000000000
    sbfx x<last_multiplier>, x<last_multiplier>, #0, #48
    movz x<quotient_factor>, #593
    mul x<correction_lo>, x<last_multiplier>, x<quotient_factor>
    asr x<correction_hi>, x<correction_lo>, #22
    extr x<quotient0>, x<fold_word1>, x<fold_word0>, #48
    extr x<quotient1>, x<fold_word2>, x<fold_word1>, #48
    extr x<quotient2>, x<fold_word3>, x<fold_word2>, #48
    extr x<quotient3>, x<fold_word4>, x<fold_word3>, #48
    extr x<quotient4>, x<fold_word5>, x<fold_word4>, #48
    extr x<quotient5>, x<fold_word6>, x<fold_word5>, #48
    extr x<quotient6>, x<fold_word7>, x<fold_word6>, #48
    adds x<quotient6>, x<quotient6>, x<correction_lo>, lsl #42
    extr x<quotient7>, x<fold_word8>, x<fold_word7>, #48
    adc x<quotient7>, x<quotient7>, x<correction_hi>
    movz x4, #48128, lsl #16
    movk x4, #65526, lsl #32
    movk x4, #65535, lsl #48
    and x4, x4, x<quotient7>, asr #63
    lsr x3, x<quotient7>, #63
    subs x<quotient0>, x<quotient0>, x3
    str x<quotient0>, [x0, #64] // @slothy:writes=[field_buffers]
    sbcs x<quotient1>, x<quotient1>, xzr
    str x<quotient1>, [x0, #72] // @slothy:writes=[field_buffers]
    sbcs x<quotient2>, x<quotient2>, xzr
    str x<quotient2>, [x0, #80] // @slothy:writes=[field_buffers]
    sbcs x<quotient3>, x<quotient3>, xzr
    str x<quotient3>, [x0, #88] // @slothy:writes=[field_buffers]
    sbcs x<quotient4>, x<quotient4>, xzr
    str x<quotient4>, [x0, #96] // @slothy:writes=[field_buffers]
    sbcs x<quotient5>, x<quotient5>, xzr
    str x<quotient5>, [x0, #104] // @slothy:writes=[field_buffers]
    sbcs x<quotient6>, x<quotient6>, xzr
    str x<quotient6>, [x0, #112] // @slothy:writes=[field_buffers]
    sbc x<quotient7>, x<quotient7>, x4
    str x<quotient7>, [x0, #120] // @slothy:writes=[field_buffers]
slothy_zone3_end:

    ldp x19, x20, [sp, #0]
    ldp x21, x22, [sp, #16]
    ldp x23, x24, [sp, #32]
    ldp d8, d9, [sp, #48]
    ldp d10, d11, [sp, #64]
    ldp d12, d13, [sp, #80]
    ldp d14, d15, [sp, #96]
    add sp, sp, #608
    ret
.size fe593t2p474m1_xp2a1_montsqr, .-fe593t2p474m1_xp2a1_montsqr
.section .note.GNU-stack,"",%progbits
