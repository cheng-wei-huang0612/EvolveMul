// @id: gf_sat64_117t2p374m1_fp2_montsqr__2
// @tags: sat64, fp2, montsqr, ucano-ucano, fixed-scratch, neon, fmov-pack
// @parent: gf_sat64_117t2p374m1_fp2_montsqr__1
// @sat64-recipe: neon-vector-packed-redc-square-digits28
// @note: Double the imaginary convolution before propagating any carries.
// @sat64-frame: 192
// @region-live-gprs: x3, x4

// ABI: x0 = out, x1 = a. Each buffer holds 12 little-endian words.
// Coefficients are canonical modulo 117*2^374-1.
// R is 2^384. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe117t2p374m1_xp2a1_montsqr
.type fe117t2p374m1_xp2a1_montsqr, %function
fe117t2p374m1_xp2a1_montsqr:
    sub sp, sp, #192

// Prepare the coefficient sum.
slothy_zone0_begin:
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
slothy_zone0_end:

// Lift the difference by p into [1, 2p).
slothy_zone1_begin:
    ldr x<a_word>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #48] // @slothy:reads=[field_buffers]
    subs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #144] // @slothy:writes=[scratch_word18]
    ldr x<a_word>, [x1, #8] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #56] // @slothy:reads=[field_buffers]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #152] // @slothy:writes=[scratch_word19]
    ldr x<a_word>, [x1, #16] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #64] // @slothy:reads=[field_buffers]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #160] // @slothy:writes=[scratch_word20]
    ldr x<a_word>, [x1, #24] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #72] // @slothy:reads=[field_buffers]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #168] // @slothy:writes=[scratch_word21]
    ldr x<a_word>, [x1, #32] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #80] // @slothy:reads=[field_buffers]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #176] // @slothy:writes=[scratch_word22]
    ldr x<a_word>, [x1, #40] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #88] // @slothy:reads=[field_buffers]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #184] // @slothy:writes=[scratch_word23]
    mov x<mask>, #-1
    movz x<top>, #65535
    movk x<top>, #65535, lsl #16
    movk x<top>, #65535, lsl #32
    movk x<top>, #7487, lsl #48
    and x<top>, x<top>, x<mask>
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    adds x<word>, x<word>, x<mask>
    str x<word>, [sp, #144] // @slothy:writes=[scratch_word18]
    ldr x<word>, [sp, #152] // @slothy:reads=[scratch_word19]
    adcs x<word>, x<word>, x<mask>
    str x<word>, [sp, #152] // @slothy:writes=[scratch_word19]
    ldr x<word>, [sp, #160] // @slothy:reads=[scratch_word20]
    adcs x<word>, x<word>, x<mask>
    str x<word>, [sp, #160] // @slothy:writes=[scratch_word20]
    ldr x<word>, [sp, #168] // @slothy:reads=[scratch_word21]
    adcs x<word>, x<word>, x<mask>
    str x<word>, [sp, #168] // @slothy:writes=[scratch_word21]
    ldr x<word>, [sp, #176] // @slothy:reads=[scratch_word22]
    adcs x<word>, x<word>, x<mask>
    str x<word>, [sp, #176] // @slothy:writes=[scratch_word22]
    ldr x<word>, [sp, #184] // @slothy:reads=[scratch_word23]
    adc x<word>, x<word>, x<top>
    str x<word>, [sp, #184] // @slothy:writes=[scratch_word23]
slothy_zone1_end:

// Form the full product with paired radix-2^28 AdvSIMD columns.
slothy_zone2_begin:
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
    ldr q<neon_right_raw0>, [sp, #144] // @slothy:reads=[scratch_word18,scratch_word19]
    ext v<upper_data>.16b, v<neon_right_raw0>.16b, v<neon_right_raw0>.16b, #7
    zip1 v<digits>.2d, v<neon_right_raw0>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_right0>.16b, v<digits>.16b, v<neon_right_mask>.16b
    ldr q<neon_right_raw1>, [sp, #160] // @slothy:reads=[scratch_word20,scratch_word21]
    ext v<group_data>.16b, v<neon_right_raw0>.16b, v<neon_right_raw1>.16b, #14
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_right1>.16b, v<digits>.16b, v<neon_right_mask>.16b
    ldr q<neon_right_raw2>, [sp, #176] // @slothy:reads=[scratch_word22,scratch_word23]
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
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    orr x<partial>, x<partial>, x<even>, lsl #24
    str x<partial>, [sp, #88] // @slothy:writes=[scratch_word11]
slothy_zone2_end:

// Form the sparse Montgomery product halves two limbs at a time.
slothy_zone3_begin:
    movz x3, #117
    ldr x<low_digit>, [sp, #0] // @slothy:reads=[scratch_word0]
    ldr x<top_digit>, [sp, #40] // @slothy:reads=[scratch_word5]
    mul x4, x<low_digit>, x3
    adds x<top_digit>, x<top_digit>, x4, lsl #54
    str x<top_digit>, [sp, #40] // @slothy:writes=[scratch_word5]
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
    umov x4, v<low_pair0>.d[1]
    ldr x<high_0>, [sp, #48] // @slothy:reads=[scratch_word6]
    adcs x<high_0>, x<high_0>, x4
    umov x4, v<low_pair1>.d[0]
    ldr x<high_1>, [sp, #56] // @slothy:reads=[scratch_word7]
    adcs x<high_1>, x<high_1>, x4
    umov x4, v<low_pair1>.d[1]
    ldr x<high_2>, [sp, #64] // @slothy:reads=[scratch_word8]
    adcs x<high_2>, x<high_2>, x4
    umov x4, v<low_pair2>.d[0]
    ldr x<high_3>, [sp, #72] // @slothy:reads=[scratch_word9]
    adcs x<high_3>, x<high_3>, x4
    umov x4, v<low_pair2>.d[1]
    ldr x<high_4>, [sp, #80] // @slothy:reads=[scratch_word10]
    adcs x<high_4>, x<high_4>, x4
    ldr x<high_5>, [sp, #88] // @slothy:reads=[scratch_word11]
    adc x<high_5>, x<high_5>, xzr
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
    adc x<high_5>, x<high_5>, x4
    and x3, x<high_0>, x<high_1>
    and x3, x3, x<high_2>
    and x3, x3, x<high_3>
    and x3, x3, x<high_4>
    adds x3, x3, #1
    adc x4, x<high_5>, xzr
    movz x3, #7488, lsl #48
    subs x4, x4, x3
    csel x<high_5>, x4, x<high_5>, cs
    adcs x<high_0>, x<high_0>, xzr
    str x<high_0>, [sp, #96] // @slothy:writes=[scratch_word12]
    adcs x<high_1>, x<high_1>, xzr
    str x<high_1>, [sp, #104] // @slothy:writes=[scratch_word13]
    adcs x<high_2>, x<high_2>, xzr
    str x<high_2>, [sp, #112] // @slothy:writes=[scratch_word14]
    adcs x<high_3>, x<high_3>, xzr
    str x<high_3>, [sp, #120] // @slothy:writes=[scratch_word15]
    adc x<high_4>, x<high_4>, xzr
    str x<high_4>, [sp, #128] // @slothy:writes=[scratch_word16]
    str x<high_5>, [sp, #136] // @slothy:writes=[scratch_word17]
slothy_zone3_end:

// Double each imaginary convolution coefficient before carrying the native product.
slothy_zone4_begin:
    movi v<neon_left_mask>.16b, #255
    ushr v<neon_left_mask>.4s, v<neon_left_mask>.4s, #4
    ldr q<neon_left_raw0>, [x1, #0] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<neon_left_raw0>.16b, v<neon_left_raw0>.16b, #7
    zip1 v<digits>.2d, v<neon_left_raw0>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_left0>.16b, v<digits>.16b, v<neon_left_mask>.16b
    ldr q<neon_left_raw1>, [x1, #16] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<neon_left_raw0>.16b, v<neon_left_raw1>.16b, #14
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_left1>.16b, v<digits>.16b, v<neon_left_mask>.16b
    ldr q<neon_left_raw2>, [x1, #32] // @slothy:reads=[field_buffers]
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
    ldr q<neon_right_raw0>, [x1, #48] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<neon_right_raw0>.16b, v<neon_right_raw0>.16b, #7
    zip1 v<digits>.2d, v<neon_right_raw0>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_right0>.16b, v<digits>.16b, v<neon_right_mask>.16b
    ldr q<neon_right_raw1>, [x1, #64] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<neon_right_raw0>.16b, v<neon_right_raw1>.16b, #14
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_right1>.16b, v<digits>.16b, v<neon_right_mask>.16b
    ldr q<neon_right_raw2>, [x1, #80] // @slothy:reads=[field_buffers]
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
    shl v<neon_sum0>.2d, v<neon_sum0>.2d, #1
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
    shl v<neon_sum0>.2d, v<neon_sum0>.2d, #1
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
    shl v<neon_sum0>.2d, v<neon_sum0>.2d, #1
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
    shl v<neon_sum0>.2d, v<neon_sum0>.2d, #1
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
    shl v<neon_sum0>.2d, v<neon_sum0>.2d, #1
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
    shl v<neon_sum0>.2d, v<neon_sum0>.2d, #1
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
    shl v<neon_sum0>.2d, v<neon_sum0>.2d, #1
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
    shl v<neon_sum0>.2d, v<neon_sum0>.2d, #1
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
    shl v<neon_sum0>.2d, v<neon_sum0>.2d, #1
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
    shl v<neon_sum0>.2d, v<neon_sum0>.2d, #1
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
    shl v<neon_sum0>.2d, v<neon_sum0>.2d, #1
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
    shl v<neon_sum0>.2d, v<neon_sum0>.2d, #1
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
    shl v<neon_sum0>.2d, v<neon_sum0>.2d, #1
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
    shl v<neon_sum0>.2d, v<neon_sum0>.2d, #1
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    orr x<partial>, x<partial>, x<even>, lsl #24
    str x<partial>, [sp, #88] // @slothy:writes=[scratch_word11]
slothy_zone4_end:

// Form the sparse Montgomery product halves two limbs at a time.
slothy_zone5_begin:
    movz x3, #117
    ldr x<low_digit>, [sp, #0] // @slothy:reads=[scratch_word0]
    ldr x<top_digit>, [sp, #40] // @slothy:reads=[scratch_word5]
    mul x4, x<low_digit>, x3
    adds x<top_digit>, x<top_digit>, x4, lsl #54
    str x<top_digit>, [sp, #40] // @slothy:writes=[scratch_word5]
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
    umov x4, v<low_pair0>.d[1]
    ldr x<high_0>, [sp, #48] // @slothy:reads=[scratch_word6]
    adcs x<high_0>, x<high_0>, x4
    umov x4, v<low_pair1>.d[0]
    ldr x<high_1>, [sp, #56] // @slothy:reads=[scratch_word7]
    adcs x<high_1>, x<high_1>, x4
    umov x4, v<low_pair1>.d[1]
    ldr x<high_2>, [sp, #64] // @slothy:reads=[scratch_word8]
    adcs x<high_2>, x<high_2>, x4
    umov x4, v<low_pair2>.d[0]
    ldr x<high_3>, [sp, #72] // @slothy:reads=[scratch_word9]
    adcs x<high_3>, x<high_3>, x4
    umov x4, v<low_pair2>.d[1]
    ldr x<high_4>, [sp, #80] // @slothy:reads=[scratch_word10]
    adcs x<high_4>, x<high_4>, x4
    ldr x<high_5>, [sp, #88] // @slothy:reads=[scratch_word11]
    adc x<high_5>, x<high_5>, xzr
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
    adc x<high_5>, x<high_5>, x4
    and x3, x<high_0>, x<high_1>
    and x3, x3, x<high_2>
    and x3, x3, x<high_3>
    and x3, x3, x<high_4>
    adds x3, x3, #1
    adc x4, x<high_5>, xzr
    movz x3, #7488, lsl #48
    subs x4, x4, x3
    csel x<high_5>, x4, x<high_5>, cs
    adcs x<high_0>, x<high_0>, xzr
    str x<high_0>, [x0, #48] // @slothy:writes=[field_buffers]
    adcs x<high_1>, x<high_1>, xzr
    str x<high_1>, [x0, #56] // @slothy:writes=[field_buffers]
    adcs x<high_2>, x<high_2>, xzr
    str x<high_2>, [x0, #64] // @slothy:writes=[field_buffers]
    adcs x<high_3>, x<high_3>, xzr
    str x<high_3>, [x0, #72] // @slothy:writes=[field_buffers]
    adc x<high_4>, x<high_4>, xzr
    str x<high_4>, [x0, #80] // @slothy:writes=[field_buffers]
    str x<high_5>, [x0, #88] // @slothy:writes=[field_buffers]
slothy_zone5_end:

// Store the saved real result.
slothy_zone6_begin:
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    str x<word>, [x0, #0] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    str x<word>, [x0, #8] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    str x<word>, [x0, #16] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    str x<word>, [x0, #24] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    str x<word>, [x0, #32] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    str x<word>, [x0, #40] // @slothy:writes=[field_buffers]
slothy_zone6_end:

    add sp, sp, #192
    ret
.size fe117t2p374m1_xp2a1_montsqr, .-fe117t2p374m1_xp2a1_montsqr
.section .note.GNU-stack,"",%progbits
