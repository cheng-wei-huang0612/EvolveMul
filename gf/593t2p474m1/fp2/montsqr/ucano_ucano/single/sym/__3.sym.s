// @id: gf_sat64_593t2p474m1_fp2_montsqr__3
// @tags: sat64, fp2, montsqr, ucano-ucano, fixed-scratch, neon, fmov-pack
// @parent: gf_sat64_593t2p474m1_fp2_montsqr__2
// @sat64-recipe: neon-direct-cached-square-sum
// @note: Square Fp2 using a signed difference of uncarried real squares.
// @sat64-frame: 560
// @region-live-gprs: x3, x4

// ABI: x0 = out, x1 = a. Each buffer holds 16 little-endian words.
// Coefficients are canonical modulo 593*2^474-1.
// R is 2^512. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe593t2p474m1_xp2a1_montsqr
.type fe593t2p474m1_xp2a1_montsqr, %function
fe593t2p474m1_xp2a1_montsqr:
    sub sp, sp, #560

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
    str q<unpacked0>, [sp, #400] // @slothy:writes=[scratch_word50,scratch_word51]
    str q<unpacked1>, [sp, #416] // @slothy:writes=[scratch_word52,scratch_word53]
    str q<unpacked2>, [sp, #432] // @slothy:writes=[scratch_word54,scratch_word55]
    str q<unpacked3>, [sp, #448] // @slothy:writes=[scratch_word56,scratch_word57]
    str q<unpacked4>, [sp, #464] // @slothy:writes=[scratch_word58,scratch_word59]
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
    str q<unpacked0>, [sp, #480] // @slothy:writes=[scratch_word60,scratch_word61]
    str q<unpacked1>, [sp, #496] // @slothy:writes=[scratch_word62,scratch_word63]
    str q<unpacked2>, [sp, #512] // @slothy:writes=[scratch_word64,scratch_word65]
    str q<unpacked3>, [sp, #528] // @slothy:writes=[scratch_word66,scratch_word67]
    str q<unpacked4>, [sp, #544] // @slothy:writes=[scratch_word68,scratch_word69]
slothy_zone0_end:

// Save the real input square as uncarried coefficient pairs.
slothy_zone1_begin:
    ldr q<neon_left0>, [sp, #400] // @slothy:reads=[scratch_word50,scratch_word51]
    ldr q<neon_left1>, [sp, #416] // @slothy:reads=[scratch_word52,scratch_word53]
    ldr q<neon_left2>, [sp, #432] // @slothy:reads=[scratch_word54,scratch_word55]
    ldr q<neon_left3>, [sp, #448] // @slothy:reads=[scratch_word56,scratch_word57]
    ldr q<neon_left4>, [sp, #464] // @slothy:reads=[scratch_word58,scratch_word59]
    shl v<neon_right0>.4s, v<neon_left0>.4s, #1
    shl v<neon_right1>.4s, v<neon_left1>.4s, #1
    shl v<neon_right2>.4s, v<neon_left2>.4s, #1
    shl v<neon_right3>.4s, v<neon_left3>.4s, #1
    movi v<neon_zero>.16b, #0
    ext v<neon_first>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    mov x<diag_shift>, #0x100000000
    dup v<diag_shift>.2d, x<diag_shift>
    ushl v<diagonal>.4s, v<neon_left0>.4s, v<diag_shift>.4s
    umull v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left0>.s[0]
    str q<neon_sum0>, [sp, #128] // @slothy:writes=[scratch_word16,scratch_word17]
    umull2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left0>.s[1]
    str q<neon_sum0>, [sp, #144] // @slothy:writes=[scratch_word18,scratch_word19]
    umull v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[0]
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[1]
    ushl v<diagonal>.4s, v<neon_left0>.4s, v<diag_shift>.4s
    umlal2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left0>.s[2]
    str q<neon_sum0>, [sp, #160] // @slothy:writes=[scratch_word20,scratch_word21]
    umull2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[2]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left0>.s[3]
    str q<neon_sum0>, [sp, #176] // @slothy:writes=[scratch_word22,scratch_word23]
    umull v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[3]
    ushl v<diagonal>.4s, v<neon_left1>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left1>.s[0]
    str q<neon_sum0>, [sp, #192] // @slothy:writes=[scratch_word24,scratch_word25]
    umull2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right0>.s[2]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right1>.s[0]
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left1>.s[1]
    str q<neon_sum0>, [sp, #208] // @slothy:writes=[scratch_word26,scratch_word27]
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
    str q<neon_sum0>, [sp, #224] // @slothy:writes=[scratch_word28,scratch_word29]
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
    str q<neon_sum0>, [sp, #240] // @slothy:writes=[scratch_word30,scratch_word31]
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
    str q<neon_sum0>, [sp, #256] // @slothy:writes=[scratch_word32,scratch_word33]
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right0>.s[2]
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
    str q<neon_sum0>, [sp, #272] // @slothy:writes=[scratch_word34,scratch_word35]
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right1>.s[0]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right2>.s[0]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[1]
    ushl v<diagonal>.4s, v<neon_left2>.4s, v<diag_shift>.4s
    umlal2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left2>.s[2]
    str q<neon_sum0>, [sp, #288] // @slothy:writes=[scratch_word36,scratch_word37]
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right1>.s[2]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right2>.s[2]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left2>.s[3]
    str q<neon_sum0>, [sp, #304] // @slothy:writes=[scratch_word38,scratch_word39]
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right2>.s[0]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[3]
    ushl v<diagonal>.4s, v<neon_left3>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left3>.s[0]
    str q<neon_sum0>, [sp, #320] // @slothy:writes=[scratch_word40,scratch_word41]
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right2>.s[2]
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right3>.s[0]
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left3>.s[1]
    str q<neon_sum0>, [sp, #336] // @slothy:writes=[scratch_word42,scratch_word43]
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right3>.s[0]
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right3>.s[1]
    ushl v<diagonal>.4s, v<neon_left3>.4s, v<diag_shift>.4s
    umlal2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left3>.s[2]
    str q<neon_sum0>, [sp, #352] // @slothy:writes=[scratch_word44,scratch_word45]
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right3>.s[2]
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left3>.s[3]
    str q<neon_sum0>, [sp, #368] // @slothy:writes=[scratch_word46,scratch_word47]
    ushl v<diagonal>.4s, v<neon_left4>.4s, v<diag_shift>.4s
    umull v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left4>.s[0]
    str q<neon_sum0>, [sp, #384] // @slothy:writes=[scratch_word48,scratch_word49]
slothy_zone1_end:

// Carry the signed difference of the two input squares.
slothy_zone2_begin:
    ldr q<neon_left0>, [sp, #480] // @slothy:reads=[scratch_word60,scratch_word61]
    ldr q<neon_left1>, [sp, #496] // @slothy:reads=[scratch_word62,scratch_word63]
    ldr q<neon_left2>, [sp, #512] // @slothy:reads=[scratch_word64,scratch_word65]
    ldr q<neon_left3>, [sp, #528] // @slothy:reads=[scratch_word66,scratch_word67]
    ldr q<neon_left4>, [sp, #544] // @slothy:reads=[scratch_word68,scratch_word69]
    shl v<neon_right0>.4s, v<neon_left0>.4s, #1
    shl v<neon_right1>.4s, v<neon_left1>.4s, #1
    shl v<neon_right2>.4s, v<neon_left2>.4s, #1
    shl v<neon_right3>.4s, v<neon_left3>.4s, #1
    movi v<neon_zero>.16b, #0
    ext v<neon_first>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    mov x<diag_shift>, #0x100000000
    dup v<diag_shift>.2d, x<diag_shift>
    mov x<carry>, #0
    ushl v<diagonal>.4s, v<neon_left0>.4s, v<diag_shift>.4s
    umull v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left0>.s[0]
    ldr q<first_square>, [sp, #128] // @slothy:reads=[scratch_word16,scratch_word17]
    add v<square_sum>.2d, v<first_square>.2d, v<neon_sum0>.2d
    str q<square_sum>, [sp, #128] // @slothy:writes=[scratch_word16,scratch_word17]
    sub v<neon_sum0>.2d, v<first_square>.2d, v<neon_sum0>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    mov x<partial>, x<chunk>
    umull2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left0>.s[1]
    ldr q<first_square>, [sp, #144] // @slothy:reads=[scratch_word18,scratch_word19]
    add v<square_sum>.2d, v<first_square>.2d, v<neon_sum0>.2d
    str q<square_sum>, [sp, #144] // @slothy:writes=[scratch_word18,scratch_word19]
    sub v<neon_sum0>.2d, v<first_square>.2d, v<neon_sum0>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #58
    str x<partial>, [sp, #0] // @slothy:writes=[scratch_word0]
    lsr x<partial>, x<chunk>, #6
    umull v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[0]
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[1]
    ushl v<diagonal>.4s, v<neon_left0>.4s, v<diag_shift>.4s
    umlal2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left0>.s[2]
    ldr q<first_square>, [sp, #160] // @slothy:reads=[scratch_word20,scratch_word21]
    add v<square_sum>.2d, v<first_square>.2d, v<neon_sum0>.2d
    str q<square_sum>, [sp, #160] // @slothy:writes=[scratch_word20,scratch_word21]
    sub v<neon_sum0>.2d, v<first_square>.2d, v<neon_sum0>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #52
    str x<partial>, [sp, #8] // @slothy:writes=[scratch_word1]
    lsr x<partial>, x<chunk>, #12
    umull2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[2]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left0>.s[3]
    ldr q<first_square>, [sp, #176] // @slothy:reads=[scratch_word22,scratch_word23]
    add v<square_sum>.2d, v<first_square>.2d, v<neon_sum0>.2d
    str q<square_sum>, [sp, #176] // @slothy:writes=[scratch_word22,scratch_word23]
    sub v<neon_sum0>.2d, v<first_square>.2d, v<neon_sum0>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #46
    str x<partial>, [sp, #16] // @slothy:writes=[scratch_word2]
    lsr x<partial>, x<chunk>, #18
    umull v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[3]
    ushl v<diagonal>.4s, v<neon_left1>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left1>.s[0]
    ldr q<first_square>, [sp, #192] // @slothy:reads=[scratch_word24,scratch_word25]
    add v<square_sum>.2d, v<first_square>.2d, v<neon_sum0>.2d
    str q<square_sum>, [sp, #192] // @slothy:writes=[scratch_word24,scratch_word25]
    sub v<neon_sum0>.2d, v<first_square>.2d, v<neon_sum0>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #40
    str x<partial>, [sp, #24] // @slothy:writes=[scratch_word3]
    lsr x<partial>, x<chunk>, #24
    umull2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right0>.s[2]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right1>.s[0]
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left1>.s[1]
    ldr q<first_square>, [sp, #208] // @slothy:reads=[scratch_word26,scratch_word27]
    add v<square_sum>.2d, v<first_square>.2d, v<neon_sum0>.2d
    str q<square_sum>, [sp, #208] // @slothy:writes=[scratch_word26,scratch_word27]
    sub v<neon_sum0>.2d, v<first_square>.2d, v<neon_sum0>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #34
    str x<partial>, [sp, #32] // @slothy:writes=[scratch_word4]
    lsr x<partial>, x<chunk>, #30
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
    ldr q<first_square>, [sp, #224] // @slothy:reads=[scratch_word28,scratch_word29]
    add v<square_sum>.2d, v<first_square>.2d, v<neon_sum0>.2d
    str q<square_sum>, [sp, #224] // @slothy:writes=[scratch_word28,scratch_word29]
    sub v<neon_sum0>.2d, v<first_square>.2d, v<neon_sum0>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #28
    str x<partial>, [sp, #40] // @slothy:writes=[scratch_word5]
    lsr x<partial>, x<chunk>, #36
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
    ldr q<first_square>, [sp, #240] // @slothy:reads=[scratch_word30,scratch_word31]
    add v<square_sum>.2d, v<first_square>.2d, v<neon_sum0>.2d
    str q<square_sum>, [sp, #240] // @slothy:writes=[scratch_word30,scratch_word31]
    sub v<neon_sum0>.2d, v<first_square>.2d, v<neon_sum0>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #22
    str x<partial>, [sp, #48] // @slothy:writes=[scratch_word6]
    lsr x<partial>, x<chunk>, #42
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
    ldr q<first_square>, [sp, #256] // @slothy:reads=[scratch_word32,scratch_word33]
    add v<square_sum>.2d, v<first_square>.2d, v<neon_sum0>.2d
    str q<square_sum>, [sp, #256] // @slothy:writes=[scratch_word32,scratch_word33]
    sub v<neon_sum0>.2d, v<first_square>.2d, v<neon_sum0>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #16
    str x<partial>, [sp, #56] // @slothy:writes=[scratch_word7]
    lsr x<partial>, x<chunk>, #48
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right0>.s[2]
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
    ldr q<first_square>, [sp, #272] // @slothy:reads=[scratch_word34,scratch_word35]
    add v<square_sum>.2d, v<first_square>.2d, v<neon_sum0>.2d
    str q<square_sum>, [sp, #272] // @slothy:writes=[scratch_word34,scratch_word35]
    sub v<neon_sum0>.2d, v<first_square>.2d, v<neon_sum0>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #10
    str x<partial>, [sp, #64] // @slothy:writes=[scratch_word8]
    lsr x<partial>, x<chunk>, #54
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right1>.s[0]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right2>.s[0]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[1]
    ushl v<diagonal>.4s, v<neon_left2>.4s, v<diag_shift>.4s
    umlal2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left2>.s[2]
    ldr q<first_square>, [sp, #288] // @slothy:reads=[scratch_word36,scratch_word37]
    add v<square_sum>.2d, v<first_square>.2d, v<neon_sum0>.2d
    str q<square_sum>, [sp, #288] // @slothy:writes=[scratch_word36,scratch_word37]
    sub v<neon_sum0>.2d, v<first_square>.2d, v<neon_sum0>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #4
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right1>.s[2]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right2>.s[2]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left2>.s[3]
    ldr q<first_square>, [sp, #304] // @slothy:reads=[scratch_word38,scratch_word39]
    add v<square_sum>.2d, v<first_square>.2d, v<neon_sum0>.2d
    str q<square_sum>, [sp, #304] // @slothy:writes=[scratch_word38,scratch_word39]
    sub v<neon_sum0>.2d, v<first_square>.2d, v<neon_sum0>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #62
    str x<partial>, [sp, #72] // @slothy:writes=[scratch_word9]
    lsr x<partial>, x<chunk>, #2
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right2>.s[0]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[3]
    ushl v<diagonal>.4s, v<neon_left3>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left3>.s[0]
    ldr q<first_square>, [sp, #320] // @slothy:reads=[scratch_word40,scratch_word41]
    add v<square_sum>.2d, v<first_square>.2d, v<neon_sum0>.2d
    str q<square_sum>, [sp, #320] // @slothy:writes=[scratch_word40,scratch_word41]
    sub v<neon_sum0>.2d, v<first_square>.2d, v<neon_sum0>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #56
    str x<partial>, [sp, #80] // @slothy:writes=[scratch_word10]
    lsr x<partial>, x<chunk>, #8
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right2>.s[2]
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right3>.s[0]
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left3>.s[1]
    ldr q<first_square>, [sp, #336] // @slothy:reads=[scratch_word42,scratch_word43]
    add v<square_sum>.2d, v<first_square>.2d, v<neon_sum0>.2d
    str q<square_sum>, [sp, #336] // @slothy:writes=[scratch_word42,scratch_word43]
    sub v<neon_sum0>.2d, v<first_square>.2d, v<neon_sum0>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #50
    str x<partial>, [sp, #88] // @slothy:writes=[scratch_word11]
    lsr x<partial>, x<chunk>, #14
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right3>.s[0]
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right3>.s[1]
    ushl v<diagonal>.4s, v<neon_left3>.4s, v<diag_shift>.4s
    umlal2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left3>.s[2]
    ldr q<first_square>, [sp, #352] // @slothy:reads=[scratch_word44,scratch_word45]
    add v<square_sum>.2d, v<first_square>.2d, v<neon_sum0>.2d
    str q<square_sum>, [sp, #352] // @slothy:writes=[scratch_word44,scratch_word45]
    sub v<neon_sum0>.2d, v<first_square>.2d, v<neon_sum0>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #44
    str x<partial>, [sp, #96] // @slothy:writes=[scratch_word12]
    lsr x<partial>, x<chunk>, #20
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right3>.s[2]
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left3>.s[3]
    ldr q<first_square>, [sp, #368] // @slothy:reads=[scratch_word46,scratch_word47]
    add v<square_sum>.2d, v<first_square>.2d, v<neon_sum0>.2d
    str q<square_sum>, [sp, #368] // @slothy:writes=[scratch_word46,scratch_word47]
    sub v<neon_sum0>.2d, v<first_square>.2d, v<neon_sum0>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #38
    str x<partial>, [sp, #104] // @slothy:writes=[scratch_word13]
    lsr x<partial>, x<chunk>, #26
    ushl v<diagonal>.4s, v<neon_left4>.4s, v<diag_shift>.4s
    umull v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left4>.s[0]
    ldr q<first_square>, [sp, #384] // @slothy:reads=[scratch_word48,scratch_word49]
    add v<square_sum>.2d, v<first_square>.2d, v<neon_sum0>.2d
    str q<square_sum>, [sp, #384] // @slothy:writes=[scratch_word48,scratch_word49]
    sub v<neon_sum0>.2d, v<first_square>.2d, v<neon_sum0>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    orr x<partial>, x<partial>, x<even>, lsl #32
    str x<partial>, [sp, #112] // @slothy:writes=[scratch_word14]
    asr x<partial>, x<even>, #32
    str x<partial>, [sp, #120] // @slothy:writes=[scratch_word15]
slothy_zone2_end:

// Reduce the signed real product and correct its sign without branches.
slothy_zone3_begin:
    movz x3, #593
    ldr x<low_digit>, [sp, #0] // @slothy:reads=[scratch_word0]
    ldr x<top_digit>, [sp, #56] // @slothy:reads=[scratch_word7]
    mul x4, x<low_digit>, x3
    adds x<top_digit>, x<top_digit>, x4, lsl #26
    str x<top_digit>, [sp, #56] // @slothy:writes=[scratch_word7]
    orr x3, x3, x3, lsl #32
    dup v<factor>.2d, x3
    ldr q<digits>, [sp, #0] // @slothy:reads=[scratch_word0,scratch_word1]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<cross>.2d, v<top>.2d, #32
    add v<low_pair0>.2d, v<bottom>.2d, v<cross>.2d
    shl v<low_pair0>.2d, v<low_pair0>.2d, #26
    ushr v<bottom>.2d, v<bottom>.2d, #32
    add v<high_pair0>.2d, v<top>.2d, v<bottom>.2d
    ushr v<high_pair0>.2d, v<high_pair0>.2d, #6
    ldr q<digits>, [sp, #16] // @slothy:reads=[scratch_word2,scratch_word3]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<cross>.2d, v<top>.2d, #32
    add v<low_pair1>.2d, v<bottom>.2d, v<cross>.2d
    shl v<low_pair1>.2d, v<low_pair1>.2d, #26
    ushr v<bottom>.2d, v<bottom>.2d, #32
    add v<high_pair1>.2d, v<top>.2d, v<bottom>.2d
    ushr v<high_pair1>.2d, v<high_pair1>.2d, #6
    ldr q<digits>, [sp, #32] // @slothy:reads=[scratch_word4,scratch_word5]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<cross>.2d, v<top>.2d, #32
    add v<low_pair2>.2d, v<bottom>.2d, v<cross>.2d
    shl v<low_pair2>.2d, v<low_pair2>.2d, #26
    ushr v<bottom>.2d, v<bottom>.2d, #32
    add v<high_pair2>.2d, v<top>.2d, v<bottom>.2d
    ushr v<high_pair2>.2d, v<high_pair2>.2d, #6
    ldr q<digits>, [sp, #48] // @slothy:reads=[scratch_word6,scratch_word7]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<cross>.2d, v<top>.2d, #32
    add v<low_pair3>.2d, v<bottom>.2d, v<cross>.2d
    shl v<low_pair3>.2d, v<low_pair3>.2d, #26
    ushr v<bottom>.2d, v<bottom>.2d, #32
    add v<high_pair3>.2d, v<top>.2d, v<bottom>.2d
    ushr v<high_pair3>.2d, v<high_pair3>.2d, #6
    umov x4, v<low_pair0>.d[1]
    ldr x<high_0>, [sp, #64] // @slothy:reads=[scratch_word8]
    adcs x<high_0>, x<high_0>, x4
    umov x4, v<low_pair1>.d[0]
    ldr x<high_1>, [sp, #72] // @slothy:reads=[scratch_word9]
    adcs x<high_1>, x<high_1>, x4
    umov x4, v<low_pair1>.d[1]
    ldr x<high_2>, [sp, #80] // @slothy:reads=[scratch_word10]
    adcs x<high_2>, x<high_2>, x4
    umov x4, v<low_pair2>.d[0]
    ldr x<high_3>, [sp, #88] // @slothy:reads=[scratch_word11]
    adcs x<high_3>, x<high_3>, x4
    umov x4, v<low_pair2>.d[1]
    ldr x<high_4>, [sp, #96] // @slothy:reads=[scratch_word12]
    adcs x<high_4>, x<high_4>, x4
    umov x4, v<low_pair3>.d[0]
    ldr x<high_5>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<high_5>, x<high_5>, x4
    umov x4, v<low_pair3>.d[1]
    ldr x<high_6>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<high_6>, x<high_6>, x4
    ldr x<high_7>, [sp, #120] // @slothy:reads=[scratch_word15]
    adc x<high_7>, x<high_7>, xzr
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
    adc x<high_7>, x<high_7>, x4
    and x3, x<high_0>, x<high_1>
    and x3, x3, x<high_2>
    and x3, x3, x<high_3>
    and x3, x3, x<high_4>
    and x3, x3, x<high_5>
    and x3, x3, x<high_6>
    adds x3, x3, #1
    adc x4, x<high_7>, xzr
    movz x<modulus_top>, #17408, lsl #16
    movk x<modulus_top>, #9, lsl #32
    subs x4, x4, x<modulus_top>
    cset x4, cs
    asr x3, x<high_7>, #63
    orr x4, x4, x3
    msub x<high_7>, x4, x<modulus_top>, x<high_7>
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
    adc x<high_7>, x<high_7>, x3
    str x<high_7>, [x0, #56] // @slothy:writes=[field_buffers]
slothy_zone3_end:

// Square the uncarried input sum and cancel the two individual squares.
slothy_zone4_begin:
    ldr q<neon_left0>, [sp, #400] // @slothy:reads=[scratch_word50,scratch_word51]
    ldr q<neon_left1>, [sp, #416] // @slothy:reads=[scratch_word52,scratch_word53]
    ldr q<neon_left2>, [sp, #432] // @slothy:reads=[scratch_word54,scratch_word55]
    ldr q<neon_left3>, [sp, #448] // @slothy:reads=[scratch_word56,scratch_word57]
    ldr q<neon_left4>, [sp, #464] // @slothy:reads=[scratch_word58,scratch_word59]
    ldr q<neon_extra0>, [sp, #480] // @slothy:reads=[scratch_word60,scratch_word61]
    ldr q<neon_extra1>, [sp, #496] // @slothy:reads=[scratch_word62,scratch_word63]
    ldr q<neon_extra2>, [sp, #512] // @slothy:reads=[scratch_word64,scratch_word65]
    ldr q<neon_extra3>, [sp, #528] // @slothy:reads=[scratch_word66,scratch_word67]
    ldr q<neon_extra4>, [sp, #544] // @slothy:reads=[scratch_word68,scratch_word69]
    add v<neon_left0>.4s, v<neon_left0>.4s, v<neon_extra0>.4s
    add v<neon_left1>.4s, v<neon_left1>.4s, v<neon_extra1>.4s
    add v<neon_left2>.4s, v<neon_left2>.4s, v<neon_extra2>.4s
    add v<neon_left3>.4s, v<neon_left3>.4s, v<neon_extra3>.4s
    add v<neon_left4>.4s, v<neon_left4>.4s, v<neon_extra4>.4s
    shl v<neon_right0>.4s, v<neon_left0>.4s, #1
    shl v<neon_right1>.4s, v<neon_left1>.4s, #1
    shl v<neon_right2>.4s, v<neon_left2>.4s, #1
    shl v<neon_right3>.4s, v<neon_left3>.4s, #1
    movi v<neon_zero>.16b, #0
    ext v<neon_first>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    mov x<diag_shift>, #0x100000000
    dup v<diag_shift>.2d, x<diag_shift>
    mov x<carry>, #0
    ushl v<diagonal>.4s, v<neon_left0>.4s, v<diag_shift>.4s
    umull v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left0>.s[0]
    ldr q<square_sum>, [sp, #128] // @slothy:reads=[scratch_word16,scratch_word17]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<square_sum>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    mov x<partial>, x<chunk>
    umull2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left0>.s[1]
    ldr q<square_sum>, [sp, #144] // @slothy:reads=[scratch_word18,scratch_word19]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<square_sum>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #58
    str x<partial>, [sp, #0] // @slothy:writes=[scratch_word0]
    lsr x<partial>, x<chunk>, #6
    umull v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[0]
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[1]
    ushl v<diagonal>.4s, v<neon_left0>.4s, v<diag_shift>.4s
    umlal2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left0>.s[2]
    ldr q<square_sum>, [sp, #160] // @slothy:reads=[scratch_word20,scratch_word21]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<square_sum>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #52
    str x<partial>, [sp, #8] // @slothy:writes=[scratch_word1]
    lsr x<partial>, x<chunk>, #12
    umull2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[2]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left0>.s[3]
    ldr q<square_sum>, [sp, #176] // @slothy:reads=[scratch_word22,scratch_word23]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<square_sum>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #46
    str x<partial>, [sp, #16] // @slothy:writes=[scratch_word2]
    lsr x<partial>, x<chunk>, #18
    umull v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[3]
    ushl v<diagonal>.4s, v<neon_left1>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left1>.s[0]
    ldr q<square_sum>, [sp, #192] // @slothy:reads=[scratch_word24,scratch_word25]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<square_sum>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #40
    str x<partial>, [sp, #24] // @slothy:writes=[scratch_word3]
    lsr x<partial>, x<chunk>, #24
    umull2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right0>.s[2]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right1>.s[0]
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left1>.s[1]
    ldr q<square_sum>, [sp, #208] // @slothy:reads=[scratch_word26,scratch_word27]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<square_sum>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #34
    str x<partial>, [sp, #32] // @slothy:writes=[scratch_word4]
    lsr x<partial>, x<chunk>, #30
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
    ldr q<square_sum>, [sp, #224] // @slothy:reads=[scratch_word28,scratch_word29]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<square_sum>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #28
    str x<partial>, [sp, #40] // @slothy:writes=[scratch_word5]
    lsr x<partial>, x<chunk>, #36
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
    ldr q<square_sum>, [sp, #240] // @slothy:reads=[scratch_word30,scratch_word31]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<square_sum>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #22
    str x<partial>, [sp, #48] // @slothy:writes=[scratch_word6]
    lsr x<partial>, x<chunk>, #42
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
    ldr q<square_sum>, [sp, #256] // @slothy:reads=[scratch_word32,scratch_word33]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<square_sum>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #16
    str x<partial>, [sp, #56] // @slothy:writes=[scratch_word7]
    lsr x<partial>, x<chunk>, #48
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right0>.s[2]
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
    ldr q<square_sum>, [sp, #272] // @slothy:reads=[scratch_word34,scratch_word35]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<square_sum>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #10
    str x<partial>, [sp, #64] // @slothy:writes=[scratch_word8]
    lsr x<partial>, x<chunk>, #54
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right1>.s[0]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right2>.s[0]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[1]
    ushl v<diagonal>.4s, v<neon_left2>.4s, v<diag_shift>.4s
    umlal2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left2>.s[2]
    ldr q<square_sum>, [sp, #288] // @slothy:reads=[scratch_word36,scratch_word37]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<square_sum>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #4
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right1>.s[2]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right2>.s[2]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left2>.s[3]
    ldr q<square_sum>, [sp, #304] // @slothy:reads=[scratch_word38,scratch_word39]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<square_sum>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #62
    str x<partial>, [sp, #72] // @slothy:writes=[scratch_word9]
    lsr x<partial>, x<chunk>, #2
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right2>.s[0]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[3]
    ushl v<diagonal>.4s, v<neon_left3>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left3>.s[0]
    ldr q<square_sum>, [sp, #320] // @slothy:reads=[scratch_word40,scratch_word41]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<square_sum>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #56
    str x<partial>, [sp, #80] // @slothy:writes=[scratch_word10]
    lsr x<partial>, x<chunk>, #8
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right2>.s[2]
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right3>.s[0]
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left3>.s[1]
    ldr q<square_sum>, [sp, #336] // @slothy:reads=[scratch_word42,scratch_word43]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<square_sum>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #50
    str x<partial>, [sp, #88] // @slothy:writes=[scratch_word11]
    lsr x<partial>, x<chunk>, #14
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right3>.s[0]
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right3>.s[1]
    ushl v<diagonal>.4s, v<neon_left3>.4s, v<diag_shift>.4s
    umlal2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left3>.s[2]
    ldr q<square_sum>, [sp, #352] // @slothy:reads=[scratch_word44,scratch_word45]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<square_sum>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #44
    str x<partial>, [sp, #96] // @slothy:writes=[scratch_word12]
    lsr x<partial>, x<chunk>, #20
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right3>.s[2]
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left3>.s[3]
    ldr q<square_sum>, [sp, #368] // @slothy:reads=[scratch_word46,scratch_word47]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<square_sum>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #38
    str x<partial>, [sp, #104] // @slothy:writes=[scratch_word13]
    lsr x<partial>, x<chunk>, #26
    ushl v<diagonal>.4s, v<neon_left4>.4s, v<diag_shift>.4s
    umull v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left4>.s[0]
    ldr q<square_sum>, [sp, #384] // @slothy:reads=[scratch_word48,scratch_word49]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<square_sum>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    orr x<partial>, x<partial>, x<even>, lsl #32
    str x<partial>, [sp, #112] // @slothy:writes=[scratch_word14]
    lsr x<partial>, x<even>, #32
    str x<partial>, [sp, #120] // @slothy:writes=[scratch_word15]
slothy_zone4_end:

// Form the sparse Montgomery product halves two limbs at a time.
slothy_zone5_begin:
    movz x3, #593
    ldr x<low_digit>, [sp, #0] // @slothy:reads=[scratch_word0]
    ldr x<top_digit>, [sp, #56] // @slothy:reads=[scratch_word7]
    mul x4, x<low_digit>, x3
    adds x<top_digit>, x<top_digit>, x4, lsl #26
    str x<top_digit>, [sp, #56] // @slothy:writes=[scratch_word7]
    orr x3, x3, x3, lsl #32
    dup v<factor>.2d, x3
    ldr q<digits>, [sp, #0] // @slothy:reads=[scratch_word0,scratch_word1]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<cross>.2d, v<top>.2d, #32
    add v<low_pair0>.2d, v<bottom>.2d, v<cross>.2d
    shl v<low_pair0>.2d, v<low_pair0>.2d, #26
    ushr v<bottom>.2d, v<bottom>.2d, #32
    add v<high_pair0>.2d, v<top>.2d, v<bottom>.2d
    ushr v<high_pair0>.2d, v<high_pair0>.2d, #6
    ldr q<digits>, [sp, #16] // @slothy:reads=[scratch_word2,scratch_word3]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<cross>.2d, v<top>.2d, #32
    add v<low_pair1>.2d, v<bottom>.2d, v<cross>.2d
    shl v<low_pair1>.2d, v<low_pair1>.2d, #26
    ushr v<bottom>.2d, v<bottom>.2d, #32
    add v<high_pair1>.2d, v<top>.2d, v<bottom>.2d
    ushr v<high_pair1>.2d, v<high_pair1>.2d, #6
    ldr q<digits>, [sp, #32] // @slothy:reads=[scratch_word4,scratch_word5]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<cross>.2d, v<top>.2d, #32
    add v<low_pair2>.2d, v<bottom>.2d, v<cross>.2d
    shl v<low_pair2>.2d, v<low_pair2>.2d, #26
    ushr v<bottom>.2d, v<bottom>.2d, #32
    add v<high_pair2>.2d, v<top>.2d, v<bottom>.2d
    ushr v<high_pair2>.2d, v<high_pair2>.2d, #6
    ldr q<digits>, [sp, #48] // @slothy:reads=[scratch_word6,scratch_word7]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<cross>.2d, v<top>.2d, #32
    add v<low_pair3>.2d, v<bottom>.2d, v<cross>.2d
    shl v<low_pair3>.2d, v<low_pair3>.2d, #26
    ushr v<bottom>.2d, v<bottom>.2d, #32
    add v<high_pair3>.2d, v<top>.2d, v<bottom>.2d
    ushr v<high_pair3>.2d, v<high_pair3>.2d, #6
    umov x4, v<low_pair0>.d[1]
    ldr x<high_0>, [sp, #64] // @slothy:reads=[scratch_word8]
    adcs x<high_0>, x<high_0>, x4
    umov x4, v<low_pair1>.d[0]
    ldr x<high_1>, [sp, #72] // @slothy:reads=[scratch_word9]
    adcs x<high_1>, x<high_1>, x4
    umov x4, v<low_pair1>.d[1]
    ldr x<high_2>, [sp, #80] // @slothy:reads=[scratch_word10]
    adcs x<high_2>, x<high_2>, x4
    umov x4, v<low_pair2>.d[0]
    ldr x<high_3>, [sp, #88] // @slothy:reads=[scratch_word11]
    adcs x<high_3>, x<high_3>, x4
    umov x4, v<low_pair2>.d[1]
    ldr x<high_4>, [sp, #96] // @slothy:reads=[scratch_word12]
    adcs x<high_4>, x<high_4>, x4
    umov x4, v<low_pair3>.d[0]
    ldr x<high_5>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<high_5>, x<high_5>, x4
    umov x4, v<low_pair3>.d[1]
    ldr x<high_6>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<high_6>, x<high_6>, x4
    ldr x<high_7>, [sp, #120] // @slothy:reads=[scratch_word15]
    adc x<high_7>, x<high_7>, xzr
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
    adc x<high_7>, x<high_7>, x4
    and x3, x<high_0>, x<high_1>
    and x3, x3, x<high_2>
    and x3, x3, x<high_3>
    and x3, x3, x<high_4>
    and x3, x3, x<high_5>
    and x3, x3, x<high_6>
    adds x3, x3, #1
    adc x4, x<high_7>, xzr
    movz x3, #17408, lsl #16
    movk x3, #9, lsl #32
    subs x4, x4, x3
    csel x<high_7>, x4, x<high_7>, cs
    adcs x<high_0>, x<high_0>, xzr
    str x<high_0>, [x0, #64] // @slothy:writes=[field_buffers]
    adcs x<high_1>, x<high_1>, xzr
    str x<high_1>, [x0, #72] // @slothy:writes=[field_buffers]
    adcs x<high_2>, x<high_2>, xzr
    str x<high_2>, [x0, #80] // @slothy:writes=[field_buffers]
    adcs x<high_3>, x<high_3>, xzr
    str x<high_3>, [x0, #88] // @slothy:writes=[field_buffers]
    adcs x<high_4>, x<high_4>, xzr
    str x<high_4>, [x0, #96] // @slothy:writes=[field_buffers]
    adcs x<high_5>, x<high_5>, xzr
    str x<high_5>, [x0, #104] // @slothy:writes=[field_buffers]
    adc x<high_6>, x<high_6>, xzr
    str x<high_6>, [x0, #112] // @slothy:writes=[field_buffers]
    str x<high_7>, [x0, #120] // @slothy:writes=[field_buffers]
slothy_zone5_end:

    add sp, sp, #560
    ret
.size fe593t2p474m1_xp2a1_montsqr, .-fe593t2p474m1_xp2a1_montsqr
.section .note.GNU-stack,"",%progbits
