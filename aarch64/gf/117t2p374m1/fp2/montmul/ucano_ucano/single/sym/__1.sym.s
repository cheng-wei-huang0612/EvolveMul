// @id: gf_sat64_117t2p374m1_fp2_montmul__1
// @tags: sat64, fp2, montmul, ucano-ucano, fixed-scratch, neon, fmov-pack
// @parent: gf_sat64_117t2p374m1_fp2_montmul__0
// @sat64-recipe: neon-raw-packed-gauss-digits28
// @note: Combine and reduce two Gauss terms before carrying their digits.
// @sat64-frame: 416
// @region-live-gprs: x3, x4

// ABI: x0 = out, x1 = a, x2 = b. Each buffer holds 12 little-endian words.
// Coefficients are canonical modulo 117*2^374-1.
// R is 2^384. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe117t2p374m1_xp2a1_montmul
.type fe117t2p374m1_xp2a1_montmul, %function
fe117t2p374m1_xp2a1_montmul:
    sub sp, sp, #416

// Lift the difference by p into [1, 2p).
slothy_zone0_begin:
    ldr x<a_word>, [x2, #0] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #48] // @slothy:reads=[field_buffers]
    subs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #96] // @slothy:writes=[scratch_word12]
    ldr x<a_word>, [x2, #8] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #56] // @slothy:reads=[field_buffers]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #104] // @slothy:writes=[scratch_word13]
    ldr x<a_word>, [x2, #16] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
    ldr x<a_word>, [x2, #24] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #72] // @slothy:reads=[field_buffers]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
    ldr x<a_word>, [x2, #32] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #128] // @slothy:writes=[scratch_word16]
    ldr x<a_word>, [x2, #40] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #88] // @slothy:reads=[field_buffers]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #136] // @slothy:writes=[scratch_word17]
    mov x<mask>, #-1
    movz x<top>, #65535
    movk x<top>, #65535, lsl #16
    movk x<top>, #65535, lsl #32
    movk x<top>, #7487, lsl #48
    and x<top>, x<top>, x<mask>
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    adds x<word>, x<word>, x<mask>
    str x<word>, [sp, #96] // @slothy:writes=[scratch_word12]
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<word>, x<word>, x<mask>
    str x<word>, [sp, #104] // @slothy:writes=[scratch_word13]
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<word>, x<word>, x<mask>
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adcs x<word>, x<word>, x<mask>
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    adcs x<word>, x<word>, x<mask>
    str x<word>, [sp, #128] // @slothy:writes=[scratch_word16]
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    adc x<word>, x<word>, x<top>
    str x<word>, [sp, #136] // @slothy:writes=[scratch_word17]
slothy_zone0_end:

// Cache the common Gauss term as exact paired coefficients with no carry propagation.
slothy_zone1_begin:
    movi v<neon_left_mask>.16b, #255
    ushr v<neon_left_mask>.4s, v<neon_left_mask>.4s, #4
    ldr q<neon_left_raw0>, [x1, #48] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<neon_left_raw0>.16b, v<neon_left_raw0>.16b, #7
    zip1 v<digits>.2d, v<neon_left_raw0>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_left0>.16b, v<digits>.16b, v<neon_left_mask>.16b
    ldr q<neon_left_raw1>, [x1, #64] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<neon_left_raw0>.16b, v<neon_left_raw1>.16b, #14
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_left1>.16b, v<digits>.16b, v<neon_left_mask>.16b
    ldr q<neon_left_raw2>, [x1, #80] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<neon_left_raw1>.16b, v<neon_left_raw2>.16b, #12
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_left2>.16b, v<digits>.16b, v<neon_left_mask>.16b
    movi v<neon_left_zero>.16b, #0
    ext v<group_data>.16b, v<neon_left_raw2>.16b, v<neon_left_zero>.16b, #10
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_left3>.16b, v<digits>.16b, v<neon_left_mask>.16b
    movi v<neon_right_mask>.16b, #255
    ushr v<neon_right_mask>.4s, v<neon_right_mask>.4s, #4
    ldr q<neon_right_raw0>, [sp, #96] // @slothy:reads=[scratch_word12,scratch_word13]
    ext v<upper_data>.16b, v<neon_right_raw0>.16b, v<neon_right_raw0>.16b, #7
    zip1 v<digits>.2d, v<neon_right_raw0>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_right0>.16b, v<digits>.16b, v<neon_right_mask>.16b
    ldr q<neon_right_raw1>, [sp, #112] // @slothy:reads=[scratch_word14,scratch_word15]
    ext v<group_data>.16b, v<neon_right_raw0>.16b, v<neon_right_raw1>.16b, #14
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_right1>.16b, v<digits>.16b, v<neon_right_mask>.16b
    ldr q<neon_right_raw2>, [sp, #128] // @slothy:reads=[scratch_word16,scratch_word17]
    ext v<group_data>.16b, v<neon_right_raw1>.16b, v<neon_right_raw2>.16b, #12
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_right2>.16b, v<digits>.16b, v<neon_right_mask>.16b
    movi v<neon_right_zero>.16b, #0
    ext v<group_data>.16b, v<neon_right_raw2>.16b, v<neon_right_zero>.16b, #10
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_right3>.16b, v<digits>.16b, v<neon_right_mask>.16b
    movi v<neon_zero>.16b, #0
    ext v<neon_first>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    umull v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right0>.s[1]
    str q<neon_sum0>, [sp, #192] // @slothy:writes=[scratch_word24,scratch_word25]
    umull2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right0>.s[3]
    str q<neon_sum0>, [sp, #208] // @slothy:writes=[scratch_word26,scratch_word27]
    umull v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[0]
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right1>.s[1]
    str q<neon_sum0>, [sp, #224] // @slothy:writes=[scratch_word28,scratch_word29]
    umull2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[2]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right1>.s[3]
    str q<neon_sum0>, [sp, #240] // @slothy:writes=[scratch_word30,scratch_word31]
    umull v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right1>.s[0]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right2>.s[1]
    str q<neon_sum0>, [sp, #256] // @slothy:writes=[scratch_word32,scratch_word33]
    umull2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right0>.s[2]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right1>.s[2]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right2>.s[3]
    str q<neon_sum0>, [sp, #272] // @slothy:writes=[scratch_word34,scratch_word35]
    umull v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[0]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right2>.s[0]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right3>.s[1]
    str q<neon_sum0>, [sp, #288] // @slothy:writes=[scratch_word36,scratch_word37]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_zero>.16b, #4
    umull v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right0>.s[2]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[2]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right2>.s[2]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[1]
    str q<neon_sum0>, [sp, #304] // @slothy:writes=[scratch_word38,scratch_word39]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_zero>.16b, #4
    umull v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right1>.s[0]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right2>.s[0]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right3>.s[0]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right3>.s[1]
    str q<neon_sum0>, [sp, #320] // @slothy:writes=[scratch_word40,scratch_word41]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_zero>.16b, #4
    umull v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right1>.s[2]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right2>.s[2]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[1]
    str q<neon_sum0>, [sp, #336] // @slothy:writes=[scratch_word42,scratch_word43]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_zero>.16b, #4
    umull v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right2>.s[0]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right3>.s[0]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right3>.s[1]
    str q<neon_sum0>, [sp, #352] // @slothy:writes=[scratch_word44,scratch_word45]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_zero>.16b, #4
    umull v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right2>.s[2]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[1]
    str q<neon_sum0>, [sp, #368] // @slothy:writes=[scratch_word46,scratch_word47]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_zero>.16b, #4
    umull v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right3>.s[0]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right3>.s[1]
    str q<neon_sum0>, [sp, #384] // @slothy:writes=[scratch_word48,scratch_word49]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_zero>.16b, #4
    umull v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[1]
    str q<neon_sum0>, [sp, #400] // @slothy:writes=[scratch_word50,scratch_word51]
slothy_zone1_end:

// Lift the difference by p into [1, 2p).
slothy_zone2_begin:
    ldr x<a_word>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #48] // @slothy:reads=[field_buffers]
    subs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #96] // @slothy:writes=[scratch_word12]
    ldr x<a_word>, [x1, #8] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #56] // @slothy:reads=[field_buffers]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #104] // @slothy:writes=[scratch_word13]
    ldr x<a_word>, [x1, #16] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #64] // @slothy:reads=[field_buffers]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
    ldr x<a_word>, [x1, #24] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #72] // @slothy:reads=[field_buffers]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
    ldr x<a_word>, [x1, #32] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #80] // @slothy:reads=[field_buffers]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #128] // @slothy:writes=[scratch_word16]
    ldr x<a_word>, [x1, #40] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #88] // @slothy:reads=[field_buffers]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #136] // @slothy:writes=[scratch_word17]
    mov x<mask>, #-1
    movz x<top>, #65535
    movk x<top>, #65535, lsl #16
    movk x<top>, #65535, lsl #32
    movk x<top>, #7487, lsl #48
    and x<top>, x<top>, x<mask>
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    adds x<word>, x<word>, x<mask>
    str x<word>, [sp, #96] // @slothy:writes=[scratch_word12]
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<word>, x<word>, x<mask>
    str x<word>, [sp, #104] // @slothy:writes=[scratch_word13]
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<word>, x<word>, x<mask>
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adcs x<word>, x<word>, x<mask>
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    adcs x<word>, x<word>, x<mask>
    str x<word>, [sp, #128] // @slothy:writes=[scratch_word16]
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    adc x<word>, x<word>, x<top>
    str x<word>, [sp, #136] // @slothy:writes=[scratch_word17]
slothy_zone2_end:

// Add the common Gauss term before propagating carries.
slothy_zone3_begin:
    movi v<neon_left_mask>.16b, #255
    ushr v<neon_left_mask>.4s, v<neon_left_mask>.4s, #4
    ldr q<neon_left_raw0>, [sp, #96] // @slothy:reads=[scratch_word12,scratch_word13]
    ext v<upper_data>.16b, v<neon_left_raw0>.16b, v<neon_left_raw0>.16b, #7
    zip1 v<digits>.2d, v<neon_left_raw0>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_left0>.16b, v<digits>.16b, v<neon_left_mask>.16b
    ldr q<neon_left_raw1>, [sp, #112] // @slothy:reads=[scratch_word14,scratch_word15]
    ext v<group_data>.16b, v<neon_left_raw0>.16b, v<neon_left_raw1>.16b, #14
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_left1>.16b, v<digits>.16b, v<neon_left_mask>.16b
    ldr q<neon_left_raw2>, [sp, #128] // @slothy:reads=[scratch_word16,scratch_word17]
    ext v<group_data>.16b, v<neon_left_raw1>.16b, v<neon_left_raw2>.16b, #12
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_left2>.16b, v<digits>.16b, v<neon_left_mask>.16b
    movi v<neon_left_zero>.16b, #0
    ext v<group_data>.16b, v<neon_left_raw2>.16b, v<neon_left_zero>.16b, #10
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_left3>.16b, v<digits>.16b, v<neon_left_mask>.16b
    movi v<neon_right_mask>.16b, #255
    ushr v<neon_right_mask>.4s, v<neon_right_mask>.4s, #4
    ldr q<neon_right_raw0>, [x2, #0] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<neon_right_raw0>.16b, v<neon_right_raw0>.16b, #7
    zip1 v<digits>.2d, v<neon_right_raw0>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_right0>.16b, v<digits>.16b, v<neon_right_mask>.16b
    ldr q<neon_right_raw1>, [x2, #16] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<neon_right_raw0>.16b, v<neon_right_raw1>.16b, #14
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_right1>.16b, v<digits>.16b, v<neon_right_mask>.16b
    ldr q<neon_right_raw2>, [x2, #32] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<neon_right_raw1>.16b, v<neon_right_raw2>.16b, #12
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_right2>.16b, v<digits>.16b, v<neon_right_mask>.16b
    movi v<neon_right_zero>.16b, #0
    ext v<group_data>.16b, v<neon_right_raw2>.16b, v<neon_right_zero>.16b, #10
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_right3>.16b, v<digits>.16b, v<neon_right_mask>.16b
    movi v<neon_zero>.16b, #0
    ext v<neon_first>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    mov x<carry>, #0
    umull v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right0>.s[1]
    ldr q<shared_raw>, [sp, #192] // @slothy:reads=[scratch_word24,scratch_word25]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #28
    and x<chunk>, x<even>, #0xfffffff
    bfi x<chunk>, x<odd>, #28, #28
    lsr x<carry>, x<odd>, #28
    mov x<partial>, x<chunk>
    umull2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right0>.s[3]
    ldr q<shared_raw>, [sp, #208] // @slothy:reads=[scratch_word26,scratch_word27]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #28
    and x<chunk>, x<even>, #0xfffffff
    bfi x<chunk>, x<odd>, #28, #28
    lsr x<carry>, x<odd>, #28
    orr x<partial>, x<partial>, x<chunk>, lsl #56
    str x<partial>, [sp, #0] // @slothy:writes=[scratch_word0]
    lsr x<partial>, x<chunk>, #8
    umull v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[0]
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right1>.s[1]
    ldr q<shared_raw>, [sp, #224] // @slothy:reads=[scratch_word28,scratch_word29]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #28
    and x<chunk>, x<even>, #0xfffffff
    bfi x<chunk>, x<odd>, #28, #28
    lsr x<carry>, x<odd>, #28
    orr x<partial>, x<partial>, x<chunk>, lsl #48
    str x<partial>, [sp, #8] // @slothy:writes=[scratch_word1]
    lsr x<partial>, x<chunk>, #16
    umull2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[2]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right1>.s[3]
    ldr q<shared_raw>, [sp, #240] // @slothy:reads=[scratch_word30,scratch_word31]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #28
    and x<chunk>, x<even>, #0xfffffff
    bfi x<chunk>, x<odd>, #28, #28
    lsr x<carry>, x<odd>, #28
    orr x<partial>, x<partial>, x<chunk>, lsl #40
    str x<partial>, [sp, #16] // @slothy:writes=[scratch_word2]
    lsr x<partial>, x<chunk>, #24
    umull v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right1>.s[0]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right2>.s[1]
    ldr q<shared_raw>, [sp, #256] // @slothy:reads=[scratch_word32,scratch_word33]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #28
    and x<chunk>, x<even>, #0xfffffff
    bfi x<chunk>, x<odd>, #28, #28
    lsr x<carry>, x<odd>, #28
    orr x<partial>, x<partial>, x<chunk>, lsl #32
    str x<partial>, [sp, #24] // @slothy:writes=[scratch_word3]
    lsr x<partial>, x<chunk>, #32
    umull2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right0>.s[2]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right1>.s[2]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right2>.s[3]
    ldr q<shared_raw>, [sp, #272] // @slothy:reads=[scratch_word34,scratch_word35]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #28
    and x<chunk>, x<even>, #0xfffffff
    bfi x<chunk>, x<odd>, #28, #28
    lsr x<carry>, x<odd>, #28
    orr x<partial>, x<partial>, x<chunk>, lsl #24
    str x<partial>, [sp, #32] // @slothy:writes=[scratch_word4]
    lsr x<partial>, x<chunk>, #40
    umull v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[0]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right2>.s[0]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right3>.s[1]
    ldr q<shared_raw>, [sp, #288] // @slothy:reads=[scratch_word36,scratch_word37]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #28
    and x<chunk>, x<even>, #0xfffffff
    bfi x<chunk>, x<odd>, #28, #28
    lsr x<carry>, x<odd>, #28
    orr x<partial>, x<partial>, x<chunk>, lsl #16
    str x<partial>, [sp, #40] // @slothy:writes=[scratch_word5]
    lsr x<partial>, x<chunk>, #48
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_zero>.16b, #4
    umull v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right0>.s[2]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[2]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right2>.s[2]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[1]
    ldr q<shared_raw>, [sp, #304] // @slothy:reads=[scratch_word38,scratch_word39]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #28
    and x<chunk>, x<even>, #0xfffffff
    bfi x<chunk>, x<odd>, #28, #28
    lsr x<carry>, x<odd>, #28
    orr x<partial>, x<partial>, x<chunk>, lsl #8
    str x<partial>, [sp, #48] // @slothy:writes=[scratch_word6]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_zero>.16b, #4
    umull v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right1>.s[0]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right2>.s[0]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right3>.s[0]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right3>.s[1]
    ldr q<shared_raw>, [sp, #320] // @slothy:reads=[scratch_word40,scratch_word41]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #28
    and x<chunk>, x<even>, #0xfffffff
    bfi x<chunk>, x<odd>, #28, #28
    lsr x<carry>, x<odd>, #28
    mov x<partial>, x<chunk>
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_zero>.16b, #4
    umull v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right1>.s[2]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right2>.s[2]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[1]
    ldr q<shared_raw>, [sp, #336] // @slothy:reads=[scratch_word42,scratch_word43]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #28
    and x<chunk>, x<even>, #0xfffffff
    bfi x<chunk>, x<odd>, #28, #28
    lsr x<carry>, x<odd>, #28
    orr x<partial>, x<partial>, x<chunk>, lsl #56
    str x<partial>, [sp, #56] // @slothy:writes=[scratch_word7]
    lsr x<partial>, x<chunk>, #8
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_zero>.16b, #4
    umull v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right2>.s[0]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right3>.s[0]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right3>.s[1]
    ldr q<shared_raw>, [sp, #352] // @slothy:reads=[scratch_word44,scratch_word45]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #28
    and x<chunk>, x<even>, #0xfffffff
    bfi x<chunk>, x<odd>, #28, #28
    lsr x<carry>, x<odd>, #28
    orr x<partial>, x<partial>, x<chunk>, lsl #48
    str x<partial>, [sp, #64] // @slothy:writes=[scratch_word8]
    lsr x<partial>, x<chunk>, #16
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_zero>.16b, #4
    umull v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right2>.s[2]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[1]
    ldr q<shared_raw>, [sp, #368] // @slothy:reads=[scratch_word46,scratch_word47]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #28
    and x<chunk>, x<even>, #0xfffffff
    bfi x<chunk>, x<odd>, #28, #28
    lsr x<carry>, x<odd>, #28
    orr x<partial>, x<partial>, x<chunk>, lsl #40
    str x<partial>, [sp, #72] // @slothy:writes=[scratch_word9]
    lsr x<partial>, x<chunk>, #24
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_zero>.16b, #4
    umull v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right3>.s[0]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right3>.s[1]
    ldr q<shared_raw>, [sp, #384] // @slothy:reads=[scratch_word48,scratch_word49]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #28
    and x<chunk>, x<even>, #0xfffffff
    bfi x<chunk>, x<odd>, #28, #28
    lsr x<carry>, x<odd>, #28
    orr x<partial>, x<partial>, x<chunk>, lsl #32
    str x<partial>, [sp, #80] // @slothy:writes=[scratch_word10]
    lsr x<partial>, x<chunk>, #32
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_zero>.16b, #4
    umull v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[1]
    ldr q<shared_raw>, [sp, #400] // @slothy:reads=[scratch_word50,scratch_word51]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    orr x<partial>, x<partial>, x<even>, lsl #24
    str x<partial>, [sp, #88] // @slothy:writes=[scratch_word11]
slothy_zone3_end:

// Add the top-digit bias and low halves of M times D.
slothy_zone4_begin:
    movz x<factor>, #7488, lsl #48
    ldr x<low>, [sp, #0] // @slothy:reads=[scratch_word0]
    ldr x<top>, [sp, #40] // @slothy:reads=[scratch_word5]
    mul x<correction>, x<low>, x<factor>
    adds x<top>, x<top>, x<correction>
    str x<top>, [sp, #40] // @slothy:writes=[scratch_word5]
    ldr x<digit>, [sp, #8] // @slothy:reads=[scratch_word1]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #48] // @slothy:reads=[scratch_word6]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #48] // @slothy:writes=[scratch_word6]
    ldr x<digit>, [sp, #16] // @slothy:reads=[scratch_word2]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #56] // @slothy:reads=[scratch_word7]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #56] // @slothy:writes=[scratch_word7]
    ldr x<digit>, [sp, #24] // @slothy:reads=[scratch_word3]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #64] // @slothy:reads=[scratch_word8]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #64] // @slothy:writes=[scratch_word8]
    ldr x<digit>, [sp, #32] // @slothy:reads=[scratch_word4]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #72] // @slothy:reads=[scratch_word9]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #72] // @slothy:writes=[scratch_word9]
    ldr x<digit>, [sp, #40] // @slothy:reads=[scratch_word5]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #80] // @slothy:reads=[scratch_word10]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #80] // @slothy:writes=[scratch_word10]
    ldr x<word>, [sp, #88] // @slothy:reads=[scratch_word11]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #88] // @slothy:writes=[scratch_word11]
slothy_zone4_end:

// Add the high halves of M times D.
slothy_zone5_begin:
    movz x<factor>, #7488, lsl #48
    ldr x<digit>, [sp, #0] // @slothy:reads=[scratch_word0]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #48] // @slothy:reads=[scratch_word6]
    adds x<word>, x<word>, x<hi>
    str x<word>, [sp, #48] // @slothy:writes=[scratch_word6]
    ldr x<digit>, [sp, #8] // @slothy:reads=[scratch_word1]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #56] // @slothy:reads=[scratch_word7]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #56] // @slothy:writes=[scratch_word7]
    ldr x<digit>, [sp, #16] // @slothy:reads=[scratch_word2]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #64] // @slothy:reads=[scratch_word8]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #64] // @slothy:writes=[scratch_word8]
    ldr x<digit>, [sp, #24] // @slothy:reads=[scratch_word3]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #72] // @slothy:reads=[scratch_word9]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #72] // @slothy:writes=[scratch_word9]
    ldr x<digit>, [sp, #32] // @slothy:reads=[scratch_word4]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #80] // @slothy:reads=[scratch_word10]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #80] // @slothy:writes=[scratch_word10]
    ldr x<digit>, [sp, #40] // @slothy:reads=[scratch_word5]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #88] // @slothy:reads=[scratch_word11]
    adc x<word>, x<word>, x<hi>
    str x<word>, [sp, #88] // @slothy:writes=[scratch_word11]
slothy_zone5_end:

// Subtract p exactly when the REDC result is at least p.
slothy_zone6_begin:
    ldr x<all_ones>, [sp, #48] // @slothy:reads=[scratch_word6]
    ldr x<word>, [sp, #56] // @slothy:reads=[scratch_word7]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #64] // @slothy:reads=[scratch_word8]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #72] // @slothy:reads=[scratch_word9]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #80] // @slothy:reads=[scratch_word10]
    and x<all_ones>, x<all_ones>, x<word>
    movz x<d_const>, #7488, lsl #48
    adds x<discard>, x<all_ones>, #1
    ldr x<top>, [sp, #88] // @slothy:reads=[scratch_word11]
    adc x<biased>, x<top>, xzr
    subs x<corrected>, x<biased>, x<d_const>
    csel x<result_top>, x<corrected>, x<top>, cs
    ldr x<word>, [sp, #48] // @slothy:reads=[scratch_word6]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #144] // @slothy:writes=[scratch_word18]
    ldr x<word>, [sp, #56] // @slothy:reads=[scratch_word7]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #152] // @slothy:writes=[scratch_word19]
    ldr x<word>, [sp, #64] // @slothy:reads=[scratch_word8]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #160] // @slothy:writes=[scratch_word20]
    ldr x<word>, [sp, #72] // @slothy:reads=[scratch_word9]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #168] // @slothy:writes=[scratch_word21]
    ldr x<word>, [sp, #80] // @slothy:reads=[scratch_word10]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #176] // @slothy:writes=[scratch_word22]
    str x<result_top>, [sp, #184] // @slothy:writes=[scratch_word23]
slothy_zone6_end:

// Form the left coefficient sum for the imaginary term.
slothy_zone7_begin:
    ldr x<a_word>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #48] // @slothy:reads=[field_buffers]
    adds x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #96] // @slothy:writes=[scratch_word12]
    ldr x<a_word>, [x1, #8] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #56] // @slothy:reads=[field_buffers]
    adcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #104] // @slothy:writes=[scratch_word13]
    ldr x<a_word>, [x1, #16] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #64] // @slothy:reads=[field_buffers]
    adcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
    ldr x<a_word>, [x1, #24] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #72] // @slothy:reads=[field_buffers]
    adcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
    ldr x<a_word>, [x1, #32] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #80] // @slothy:reads=[field_buffers]
    adcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #128] // @slothy:writes=[scratch_word16]
    ldr x<a_word>, [x1, #40] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #88] // @slothy:reads=[field_buffers]
    adc x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #136] // @slothy:writes=[scratch_word17]
slothy_zone7_end:

// Add the common Gauss term before propagating carries.
slothy_zone8_begin:
    movi v<neon_left_mask>.16b, #255
    ushr v<neon_left_mask>.4s, v<neon_left_mask>.4s, #4
    ldr q<neon_left_raw0>, [sp, #96] // @slothy:reads=[scratch_word12,scratch_word13]
    ext v<upper_data>.16b, v<neon_left_raw0>.16b, v<neon_left_raw0>.16b, #7
    zip1 v<digits>.2d, v<neon_left_raw0>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_left0>.16b, v<digits>.16b, v<neon_left_mask>.16b
    ldr q<neon_left_raw1>, [sp, #112] // @slothy:reads=[scratch_word14,scratch_word15]
    ext v<group_data>.16b, v<neon_left_raw0>.16b, v<neon_left_raw1>.16b, #14
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_left1>.16b, v<digits>.16b, v<neon_left_mask>.16b
    ldr q<neon_left_raw2>, [sp, #128] // @slothy:reads=[scratch_word16,scratch_word17]
    ext v<group_data>.16b, v<neon_left_raw1>.16b, v<neon_left_raw2>.16b, #12
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_left2>.16b, v<digits>.16b, v<neon_left_mask>.16b
    movi v<neon_left_zero>.16b, #0
    ext v<group_data>.16b, v<neon_left_raw2>.16b, v<neon_left_zero>.16b, #10
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_left3>.16b, v<digits>.16b, v<neon_left_mask>.16b
    movi v<neon_right_mask>.16b, #255
    ushr v<neon_right_mask>.4s, v<neon_right_mask>.4s, #4
    ldr q<neon_right_raw0>, [x2, #48] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<neon_right_raw0>.16b, v<neon_right_raw0>.16b, #7
    zip1 v<digits>.2d, v<neon_right_raw0>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_right0>.16b, v<digits>.16b, v<neon_right_mask>.16b
    ldr q<neon_right_raw1>, [x2, #64] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<neon_right_raw0>.16b, v<neon_right_raw1>.16b, #14
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_right1>.16b, v<digits>.16b, v<neon_right_mask>.16b
    ldr q<neon_right_raw2>, [x2, #80] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<neon_right_raw1>.16b, v<neon_right_raw2>.16b, #12
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_right2>.16b, v<digits>.16b, v<neon_right_mask>.16b
    movi v<neon_right_zero>.16b, #0
    ext v<group_data>.16b, v<neon_right_raw2>.16b, v<neon_right_zero>.16b, #10
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_right3>.16b, v<digits>.16b, v<neon_right_mask>.16b
    movi v<neon_zero>.16b, #0
    ext v<neon_first>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    mov x<carry>, #0
    umull v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right0>.s[1]
    ldr q<shared_raw>, [sp, #192] // @slothy:reads=[scratch_word24,scratch_word25]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #28
    and x<chunk>, x<even>, #0xfffffff
    bfi x<chunk>, x<odd>, #28, #28
    lsr x<carry>, x<odd>, #28
    mov x<partial>, x<chunk>
    umull2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right0>.s[3]
    ldr q<shared_raw>, [sp, #208] // @slothy:reads=[scratch_word26,scratch_word27]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #28
    and x<chunk>, x<even>, #0xfffffff
    bfi x<chunk>, x<odd>, #28, #28
    lsr x<carry>, x<odd>, #28
    orr x<partial>, x<partial>, x<chunk>, lsl #56
    str x<partial>, [sp, #0] // @slothy:writes=[scratch_word0]
    lsr x<partial>, x<chunk>, #8
    umull v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[0]
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right1>.s[1]
    ldr q<shared_raw>, [sp, #224] // @slothy:reads=[scratch_word28,scratch_word29]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #28
    and x<chunk>, x<even>, #0xfffffff
    bfi x<chunk>, x<odd>, #28, #28
    lsr x<carry>, x<odd>, #28
    orr x<partial>, x<partial>, x<chunk>, lsl #48
    str x<partial>, [sp, #8] // @slothy:writes=[scratch_word1]
    lsr x<partial>, x<chunk>, #16
    umull2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[2]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right1>.s[3]
    ldr q<shared_raw>, [sp, #240] // @slothy:reads=[scratch_word30,scratch_word31]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #28
    and x<chunk>, x<even>, #0xfffffff
    bfi x<chunk>, x<odd>, #28, #28
    lsr x<carry>, x<odd>, #28
    orr x<partial>, x<partial>, x<chunk>, lsl #40
    str x<partial>, [sp, #16] // @slothy:writes=[scratch_word2]
    lsr x<partial>, x<chunk>, #24
    umull v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right1>.s[0]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right2>.s[1]
    ldr q<shared_raw>, [sp, #256] // @slothy:reads=[scratch_word32,scratch_word33]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #28
    and x<chunk>, x<even>, #0xfffffff
    bfi x<chunk>, x<odd>, #28, #28
    lsr x<carry>, x<odd>, #28
    orr x<partial>, x<partial>, x<chunk>, lsl #32
    str x<partial>, [sp, #24] // @slothy:writes=[scratch_word3]
    lsr x<partial>, x<chunk>, #32
    umull2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right0>.s[2]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right1>.s[2]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right2>.s[3]
    ldr q<shared_raw>, [sp, #272] // @slothy:reads=[scratch_word34,scratch_word35]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #28
    and x<chunk>, x<even>, #0xfffffff
    bfi x<chunk>, x<odd>, #28, #28
    lsr x<carry>, x<odd>, #28
    orr x<partial>, x<partial>, x<chunk>, lsl #24
    str x<partial>, [sp, #32] // @slothy:writes=[scratch_word4]
    lsr x<partial>, x<chunk>, #40
    umull v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[0]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right2>.s[0]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right3>.s[1]
    ldr q<shared_raw>, [sp, #288] // @slothy:reads=[scratch_word36,scratch_word37]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #28
    and x<chunk>, x<even>, #0xfffffff
    bfi x<chunk>, x<odd>, #28, #28
    lsr x<carry>, x<odd>, #28
    orr x<partial>, x<partial>, x<chunk>, lsl #16
    str x<partial>, [sp, #40] // @slothy:writes=[scratch_word5]
    lsr x<partial>, x<chunk>, #48
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_zero>.16b, #4
    umull v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right0>.s[2]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[2]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right2>.s[2]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[1]
    ldr q<shared_raw>, [sp, #304] // @slothy:reads=[scratch_word38,scratch_word39]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #28
    and x<chunk>, x<even>, #0xfffffff
    bfi x<chunk>, x<odd>, #28, #28
    lsr x<carry>, x<odd>, #28
    orr x<partial>, x<partial>, x<chunk>, lsl #8
    str x<partial>, [sp, #48] // @slothy:writes=[scratch_word6]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_zero>.16b, #4
    umull v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right1>.s[0]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right2>.s[0]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right3>.s[0]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right3>.s[1]
    ldr q<shared_raw>, [sp, #320] // @slothy:reads=[scratch_word40,scratch_word41]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #28
    and x<chunk>, x<even>, #0xfffffff
    bfi x<chunk>, x<odd>, #28, #28
    lsr x<carry>, x<odd>, #28
    mov x<partial>, x<chunk>
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_zero>.16b, #4
    umull v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right1>.s[2]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right2>.s[2]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[1]
    ldr q<shared_raw>, [sp, #336] // @slothy:reads=[scratch_word42,scratch_word43]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #28
    and x<chunk>, x<even>, #0xfffffff
    bfi x<chunk>, x<odd>, #28, #28
    lsr x<carry>, x<odd>, #28
    orr x<partial>, x<partial>, x<chunk>, lsl #56
    str x<partial>, [sp, #56] // @slothy:writes=[scratch_word7]
    lsr x<partial>, x<chunk>, #8
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_zero>.16b, #4
    umull v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right2>.s[0]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right3>.s[0]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right3>.s[1]
    ldr q<shared_raw>, [sp, #352] // @slothy:reads=[scratch_word44,scratch_word45]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #28
    and x<chunk>, x<even>, #0xfffffff
    bfi x<chunk>, x<odd>, #28, #28
    lsr x<carry>, x<odd>, #28
    orr x<partial>, x<partial>, x<chunk>, lsl #48
    str x<partial>, [sp, #64] // @slothy:writes=[scratch_word8]
    lsr x<partial>, x<chunk>, #16
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_zero>.16b, #4
    umull v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right2>.s[2]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[1]
    ldr q<shared_raw>, [sp, #368] // @slothy:reads=[scratch_word46,scratch_word47]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #28
    and x<chunk>, x<even>, #0xfffffff
    bfi x<chunk>, x<odd>, #28, #28
    lsr x<carry>, x<odd>, #28
    orr x<partial>, x<partial>, x<chunk>, lsl #40
    str x<partial>, [sp, #72] // @slothy:writes=[scratch_word9]
    lsr x<partial>, x<chunk>, #24
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_zero>.16b, #4
    umull v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right3>.s[0]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right3>.s[1]
    ldr q<shared_raw>, [sp, #384] // @slothy:reads=[scratch_word48,scratch_word49]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #28
    and x<chunk>, x<even>, #0xfffffff
    bfi x<chunk>, x<odd>, #28, #28
    lsr x<carry>, x<odd>, #28
    orr x<partial>, x<partial>, x<chunk>, lsl #32
    str x<partial>, [sp, #80] // @slothy:writes=[scratch_word10]
    lsr x<partial>, x<chunk>, #32
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_zero>.16b, #4
    umull v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[1]
    ldr q<shared_raw>, [sp, #400] // @slothy:reads=[scratch_word50,scratch_word51]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    orr x<partial>, x<partial>, x<even>, lsl #24
    str x<partial>, [sp, #88] // @slothy:writes=[scratch_word11]
slothy_zone8_end:

// Add the top-digit bias and low halves of M times D.
slothy_zone9_begin:
    movz x<factor>, #7488, lsl #48
    ldr x<low>, [sp, #0] // @slothy:reads=[scratch_word0]
    ldr x<top>, [sp, #40] // @slothy:reads=[scratch_word5]
    mul x<correction>, x<low>, x<factor>
    adds x<top>, x<top>, x<correction>
    str x<top>, [sp, #40] // @slothy:writes=[scratch_word5]
    ldr x<digit>, [sp, #8] // @slothy:reads=[scratch_word1]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #48] // @slothy:reads=[scratch_word6]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #48] // @slothy:writes=[scratch_word6]
    ldr x<digit>, [sp, #16] // @slothy:reads=[scratch_word2]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #56] // @slothy:reads=[scratch_word7]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #56] // @slothy:writes=[scratch_word7]
    ldr x<digit>, [sp, #24] // @slothy:reads=[scratch_word3]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #64] // @slothy:reads=[scratch_word8]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #64] // @slothy:writes=[scratch_word8]
    ldr x<digit>, [sp, #32] // @slothy:reads=[scratch_word4]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #72] // @slothy:reads=[scratch_word9]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #72] // @slothy:writes=[scratch_word9]
    ldr x<digit>, [sp, #40] // @slothy:reads=[scratch_word5]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #80] // @slothy:reads=[scratch_word10]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #80] // @slothy:writes=[scratch_word10]
    ldr x<word>, [sp, #88] // @slothy:reads=[scratch_word11]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #88] // @slothy:writes=[scratch_word11]
slothy_zone9_end:

// Add the high halves of M times D.
slothy_zone10_begin:
    movz x<factor>, #7488, lsl #48
    ldr x<digit>, [sp, #0] // @slothy:reads=[scratch_word0]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #48] // @slothy:reads=[scratch_word6]
    adds x<word>, x<word>, x<hi>
    str x<word>, [sp, #48] // @slothy:writes=[scratch_word6]
    ldr x<digit>, [sp, #8] // @slothy:reads=[scratch_word1]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #56] // @slothy:reads=[scratch_word7]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #56] // @slothy:writes=[scratch_word7]
    ldr x<digit>, [sp, #16] // @slothy:reads=[scratch_word2]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #64] // @slothy:reads=[scratch_word8]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #64] // @slothy:writes=[scratch_word8]
    ldr x<digit>, [sp, #24] // @slothy:reads=[scratch_word3]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #72] // @slothy:reads=[scratch_word9]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #72] // @slothy:writes=[scratch_word9]
    ldr x<digit>, [sp, #32] // @slothy:reads=[scratch_word4]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #80] // @slothy:reads=[scratch_word10]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #80] // @slothy:writes=[scratch_word10]
    ldr x<digit>, [sp, #40] // @slothy:reads=[scratch_word5]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #88] // @slothy:reads=[scratch_word11]
    adc x<word>, x<word>, x<hi>
    str x<word>, [sp, #88] // @slothy:writes=[scratch_word11]
slothy_zone10_end:

// Subtract p exactly when the REDC result is at least p.
slothy_zone11_begin:
    ldr x<all_ones>, [sp, #48] // @slothy:reads=[scratch_word6]
    ldr x<word>, [sp, #56] // @slothy:reads=[scratch_word7]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #64] // @slothy:reads=[scratch_word8]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #72] // @slothy:reads=[scratch_word9]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #80] // @slothy:reads=[scratch_word10]
    and x<all_ones>, x<all_ones>, x<word>
    movz x<d_const>, #7488, lsl #48
    adds x<discard>, x<all_ones>, #1
    ldr x<top>, [sp, #88] // @slothy:reads=[scratch_word11]
    adc x<biased>, x<top>, xzr
    subs x<corrected>, x<biased>, x<d_const>
    csel x<result_top>, x<corrected>, x<top>, cs
    ldr x<word>, [sp, #48] // @slothy:reads=[scratch_word6]
    adcs x<word>, x<word>, xzr
    str x<word>, [x0, #48] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #56] // @slothy:reads=[scratch_word7]
    adcs x<word>, x<word>, xzr
    str x<word>, [x0, #56] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #64] // @slothy:reads=[scratch_word8]
    adcs x<word>, x<word>, xzr
    str x<word>, [x0, #64] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #72] // @slothy:reads=[scratch_word9]
    adcs x<word>, x<word>, xzr
    str x<word>, [x0, #72] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #80] // @slothy:reads=[scratch_word10]
    adc x<word>, x<word>, xzr
    str x<word>, [x0, #80] // @slothy:writes=[field_buffers]
    str x<result_top>, [x0, #88] // @slothy:writes=[field_buffers]
slothy_zone11_end:

// Store the real coefficient after all caller input loads.
slothy_zone12_begin:
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    str x<word>, [x0, #0] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #152] // @slothy:reads=[scratch_word19]
    str x<word>, [x0, #8] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #160] // @slothy:reads=[scratch_word20]
    str x<word>, [x0, #16] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #168] // @slothy:reads=[scratch_word21]
    str x<word>, [x0, #24] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #176] // @slothy:reads=[scratch_word22]
    str x<word>, [x0, #32] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #184] // @slothy:reads=[scratch_word23]
    str x<word>, [x0, #40] // @slothy:writes=[field_buffers]
slothy_zone12_end:

    add sp, sp, #416
    ret
.size fe117t2p374m1_xp2a1_montmul, .-fe117t2p374m1_xp2a1_montmul
.section .note.GNU-stack,"",%progbits
