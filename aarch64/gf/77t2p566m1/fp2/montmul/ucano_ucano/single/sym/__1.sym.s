// @id: gf_sat64_77t2p566m1_fp2_montmul__1
// @tags: sat64, fp2, montmul, ucano-ucano, fixed-scratch, neon, fmov-pack
// @parent: gf_sat64_77t2p566m1_fp2_montmul__0
// @sat64-recipe: neon-raw-gauss
// @note: Combine and reduce two Gauss terms before carrying their digits.
// @sat64-frame: 608
// @region-live-gprs: x3, x4

// ABI: x0 = out, x1 = a, x2 = b. Each buffer holds 18 little-endian words.
// Coefficients are canonical modulo 77*2^566-1.
// R is 2^576. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe77t2p566m1_xp2a1_montmul
.type fe77t2p566m1_xp2a1_montmul, %function
fe77t2p566m1_xp2a1_montmul:
    sub sp, sp, #608

// Lift the difference by p into [1, 2p).
slothy_zone0_begin:
    ldr x<a_word>, [x2, #0] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #72] // @slothy:reads=[field_buffers]
    subs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #144] // @slothy:writes=[scratch_word18]
    ldr x<a_word>, [x2, #8] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #152] // @slothy:writes=[scratch_word19]
    ldr x<a_word>, [x2, #16] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #88] // @slothy:reads=[field_buffers]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #160] // @slothy:writes=[scratch_word20]
    ldr x<a_word>, [x2, #24] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #96] // @slothy:reads=[field_buffers]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #168] // @slothy:writes=[scratch_word21]
    ldr x<a_word>, [x2, #32] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #104] // @slothy:reads=[field_buffers]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #176] // @slothy:writes=[scratch_word22]
    ldr x<a_word>, [x2, #40] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #112] // @slothy:reads=[field_buffers]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #184] // @slothy:writes=[scratch_word23]
    ldr x<a_word>, [x2, #48] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #120] // @slothy:reads=[field_buffers]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #192] // @slothy:writes=[scratch_word24]
    ldr x<a_word>, [x2, #56] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #128] // @slothy:reads=[field_buffers]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #200] // @slothy:writes=[scratch_word25]
    ldr x<a_word>, [x2, #64] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #136] // @slothy:reads=[field_buffers]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #208] // @slothy:writes=[scratch_word26]
    mov x<mask>, #-1
    movz x<top>, #65535
    movk x<top>, #65535, lsl #16
    movk x<top>, #65535, lsl #32
    movk x<top>, #4927, lsl #48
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
    adcs x<word>, x<word>, x<mask>
    str x<word>, [sp, #184] // @slothy:writes=[scratch_word23]
    ldr x<word>, [sp, #192] // @slothy:reads=[scratch_word24]
    adcs x<word>, x<word>, x<mask>
    str x<word>, [sp, #192] // @slothy:writes=[scratch_word24]
    ldr x<word>, [sp, #200] // @slothy:reads=[scratch_word25]
    adcs x<word>, x<word>, x<mask>
    str x<word>, [sp, #200] // @slothy:writes=[scratch_word25]
    ldr x<word>, [sp, #208] // @slothy:reads=[scratch_word26]
    adc x<word>, x<word>, x<top>
    str x<word>, [sp, #208] // @slothy:writes=[scratch_word26]
slothy_zone0_end:

// Cache the common Gauss term as exact paired coefficients with no carry propagation.
slothy_zone1_begin:
    ldr x<neon_left_input0>, [x1, #72] // @slothy:reads=[field_buffers]
    ubfx x<neon_left_digit0>, x<neon_left_input0>, #0, #29
    ubfx x<neon_left_digit1>, x<neon_left_input0>, #29, #29
    ldr x<neon_left_input1>, [x1, #80] // @slothy:reads=[field_buffers]
    extr x<neon_left_digit2>, x<neon_left_input1>, x<neon_left_input0>, #58
    and x<neon_left_digit2>, x<neon_left_digit2>, #0x1fffffff
    ubfx x<neon_left_digit3>, x<neon_left_input1>, #23, #29
    orr x<packed>, x<neon_left_digit0>, x<neon_left_digit1>, lsl #32
    fmov d<neon_left0>, x<packed>
    orr x<packed>, x<neon_left_digit2>, x<neon_left_digit3>, lsl #32
    ins v<neon_left0>.d[1], x<packed>
    ldr x<neon_left_input2>, [x1, #88] // @slothy:reads=[field_buffers]
    extr x<neon_left_digit0>, x<neon_left_input2>, x<neon_left_input1>, #52
    and x<neon_left_digit0>, x<neon_left_digit0>, #0x1fffffff
    ubfx x<neon_left_digit1>, x<neon_left_input2>, #17, #29
    ldr x<neon_left_input3>, [x1, #96] // @slothy:reads=[field_buffers]
    extr x<neon_left_digit2>, x<neon_left_input3>, x<neon_left_input2>, #46
    and x<neon_left_digit2>, x<neon_left_digit2>, #0x1fffffff
    ubfx x<neon_left_digit3>, x<neon_left_input3>, #11, #29
    orr x<packed>, x<neon_left_digit0>, x<neon_left_digit1>, lsl #32
    fmov d<neon_left1>, x<packed>
    orr x<packed>, x<neon_left_digit2>, x<neon_left_digit3>, lsl #32
    ins v<neon_left1>.d[1], x<packed>
    ldr x<neon_left_input4>, [x1, #104] // @slothy:reads=[field_buffers]
    extr x<neon_left_digit0>, x<neon_left_input4>, x<neon_left_input3>, #40
    and x<neon_left_digit0>, x<neon_left_digit0>, #0x1fffffff
    ubfx x<neon_left_digit1>, x<neon_left_input4>, #5, #29
    ubfx x<neon_left_digit2>, x<neon_left_input4>, #34, #29
    ldr x<neon_left_input5>, [x1, #112] // @slothy:reads=[field_buffers]
    extr x<neon_left_digit3>, x<neon_left_input5>, x<neon_left_input4>, #63
    and x<neon_left_digit3>, x<neon_left_digit3>, #0x1fffffff
    orr x<packed>, x<neon_left_digit0>, x<neon_left_digit1>, lsl #32
    fmov d<neon_left2>, x<packed>
    orr x<packed>, x<neon_left_digit2>, x<neon_left_digit3>, lsl #32
    ins v<neon_left2>.d[1], x<packed>
    ubfx x<neon_left_digit0>, x<neon_left_input5>, #28, #29
    ldr x<neon_left_input6>, [x1, #120] // @slothy:reads=[field_buffers]
    extr x<neon_left_digit1>, x<neon_left_input6>, x<neon_left_input5>, #57
    and x<neon_left_digit1>, x<neon_left_digit1>, #0x1fffffff
    ubfx x<neon_left_digit2>, x<neon_left_input6>, #22, #29
    ldr x<neon_left_input7>, [x1, #128] // @slothy:reads=[field_buffers]
    extr x<neon_left_digit3>, x<neon_left_input7>, x<neon_left_input6>, #51
    and x<neon_left_digit3>, x<neon_left_digit3>, #0x1fffffff
    orr x<packed>, x<neon_left_digit0>, x<neon_left_digit1>, lsl #32
    fmov d<neon_left3>, x<packed>
    orr x<packed>, x<neon_left_digit2>, x<neon_left_digit3>, lsl #32
    ins v<neon_left3>.d[1], x<packed>
    ubfx x<neon_left_digit0>, x<neon_left_input7>, #16, #29
    ldr x<neon_left_input8>, [x1, #136] // @slothy:reads=[field_buffers]
    extr x<neon_left_digit1>, x<neon_left_input8>, x<neon_left_input7>, #45
    and x<neon_left_digit1>, x<neon_left_digit1>, #0x1fffffff
    ubfx x<neon_left_digit2>, x<neon_left_input8>, #10, #29
    ubfx x<neon_left_digit3>, x<neon_left_input8>, #39, #23
    orr x<packed>, x<neon_left_digit0>, x<neon_left_digit1>, lsl #32
    fmov d<neon_left4>, x<packed>
    orr x<packed>, x<neon_left_digit2>, x<neon_left_digit3>, lsl #32
    ins v<neon_left4>.d[1], x<packed>
    ldr x<neon_right_input0>, [sp, #144] // @slothy:reads=[scratch_word18]
    ubfx x<neon_right_digit0>, x<neon_right_input0>, #0, #29
    ubfx x<neon_right_digit1>, x<neon_right_input0>, #29, #29
    ldr x<neon_right_input1>, [sp, #152] // @slothy:reads=[scratch_word19]
    extr x<neon_right_digit2>, x<neon_right_input1>, x<neon_right_input0>, #58
    and x<neon_right_digit2>, x<neon_right_digit2>, #0x1fffffff
    ubfx x<neon_right_digit3>, x<neon_right_input1>, #23, #29
    orr x<packed>, x<neon_right_digit0>, x<neon_right_digit1>, lsl #32
    fmov d<neon_right0>, x<packed>
    orr x<packed>, x<neon_right_digit2>, x<neon_right_digit3>, lsl #32
    ins v<neon_right0>.d[1], x<packed>
    ldr x<neon_right_input2>, [sp, #160] // @slothy:reads=[scratch_word20]
    extr x<neon_right_digit0>, x<neon_right_input2>, x<neon_right_input1>, #52
    and x<neon_right_digit0>, x<neon_right_digit0>, #0x1fffffff
    ubfx x<neon_right_digit1>, x<neon_right_input2>, #17, #29
    ldr x<neon_right_input3>, [sp, #168] // @slothy:reads=[scratch_word21]
    extr x<neon_right_digit2>, x<neon_right_input3>, x<neon_right_input2>, #46
    and x<neon_right_digit2>, x<neon_right_digit2>, #0x1fffffff
    ubfx x<neon_right_digit3>, x<neon_right_input3>, #11, #29
    orr x<packed>, x<neon_right_digit0>, x<neon_right_digit1>, lsl #32
    fmov d<neon_right1>, x<packed>
    orr x<packed>, x<neon_right_digit2>, x<neon_right_digit3>, lsl #32
    ins v<neon_right1>.d[1], x<packed>
    ldr x<neon_right_input4>, [sp, #176] // @slothy:reads=[scratch_word22]
    extr x<neon_right_digit0>, x<neon_right_input4>, x<neon_right_input3>, #40
    and x<neon_right_digit0>, x<neon_right_digit0>, #0x1fffffff
    ubfx x<neon_right_digit1>, x<neon_right_input4>, #5, #29
    ubfx x<neon_right_digit2>, x<neon_right_input4>, #34, #29
    ldr x<neon_right_input5>, [sp, #184] // @slothy:reads=[scratch_word23]
    extr x<neon_right_digit3>, x<neon_right_input5>, x<neon_right_input4>, #63
    and x<neon_right_digit3>, x<neon_right_digit3>, #0x1fffffff
    orr x<packed>, x<neon_right_digit0>, x<neon_right_digit1>, lsl #32
    fmov d<neon_right2>, x<packed>
    orr x<packed>, x<neon_right_digit2>, x<neon_right_digit3>, lsl #32
    ins v<neon_right2>.d[1], x<packed>
    ubfx x<neon_right_digit0>, x<neon_right_input5>, #28, #29
    ldr x<neon_right_input6>, [sp, #192] // @slothy:reads=[scratch_word24]
    extr x<neon_right_digit1>, x<neon_right_input6>, x<neon_right_input5>, #57
    and x<neon_right_digit1>, x<neon_right_digit1>, #0x1fffffff
    ubfx x<neon_right_digit2>, x<neon_right_input6>, #22, #29
    ldr x<neon_right_input7>, [sp, #200] // @slothy:reads=[scratch_word25]
    extr x<neon_right_digit3>, x<neon_right_input7>, x<neon_right_input6>, #51
    and x<neon_right_digit3>, x<neon_right_digit3>, #0x1fffffff
    orr x<packed>, x<neon_right_digit0>, x<neon_right_digit1>, lsl #32
    fmov d<neon_right3>, x<packed>
    orr x<packed>, x<neon_right_digit2>, x<neon_right_digit3>, lsl #32
    ins v<neon_right3>.d[1], x<packed>
    ubfx x<neon_right_digit0>, x<neon_right_input7>, #16, #29
    ldr x<neon_right_input8>, [sp, #208] // @slothy:reads=[scratch_word26]
    extr x<neon_right_digit1>, x<neon_right_input8>, x<neon_right_input7>, #45
    and x<neon_right_digit1>, x<neon_right_digit1>, #0x1fffffff
    ubfx x<neon_right_digit2>, x<neon_right_input8>, #10, #29
    ubfx x<neon_right_digit3>, x<neon_right_input8>, #39, #23
    orr x<packed>, x<neon_right_digit0>, x<neon_right_digit1>, lsl #32
    fmov d<neon_right4>, x<packed>
    orr x<packed>, x<neon_right_digit2>, x<neon_right_digit3>, lsl #32
    ins v<neon_right4>.d[1], x<packed>
    movi v<neon_zero>.16b, #0
    ext v<neon_first>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    umull v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right0>.s[1]
    str q<neon_sum0>, [sp, #288] // @slothy:writes=[scratch_word36,scratch_word37]
    umull2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right0>.s[3]
    str q<neon_sum0>, [sp, #304] // @slothy:writes=[scratch_word38,scratch_word39]
    umull v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[0]
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right1>.s[1]
    str q<neon_sum0>, [sp, #320] // @slothy:writes=[scratch_word40,scratch_word41]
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
    str q<neon_sum0>, [sp, #336] // @slothy:writes=[scratch_word42,scratch_word43]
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
    str q<neon_sum0>, [sp, #352] // @slothy:writes=[scratch_word44,scratch_word45]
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
    str q<neon_sum0>, [sp, #368] // @slothy:writes=[scratch_word46,scratch_word47]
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
    str q<neon_sum0>, [sp, #384] // @slothy:writes=[scratch_word48,scratch_word49]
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
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right2>.s[2]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right3>.s[3]
    str q<neon_sum0>, [sp, #400] // @slothy:writes=[scratch_word50,scratch_word51]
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
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right2>.s[0]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right3>.s[0]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right4>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right4>.s[1]
    str q<neon_sum0>, [sp, #416] // @slothy:writes=[scratch_word52,scratch_word53]
    umull2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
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
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right2>.s[2]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right3>.s[2]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right4>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right4>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right4>.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right4>.s[3]
    str q<neon_sum0>, [sp, #432] // @slothy:writes=[scratch_word54,scratch_word55]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[1]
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
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right3>.s[0]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right4>.s[0]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right4>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right4>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right4>.s[3]
    str q<neon_sum0>, [sp, #448] // @slothy:writes=[scratch_word56,scratch_word57]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right1>.s[2]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right2>.s[2]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right3>.s[2]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right4>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right4>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right4>.s[2]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right4>.s[3]
    str q<neon_sum0>, [sp, #464] // @slothy:writes=[scratch_word58,scratch_word59]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right2>.s[0]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right3>.s[0]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right4>.s[0]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right4>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right4>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right4>.s[3]
    str q<neon_sum0>, [sp, #480] // @slothy:writes=[scratch_word60,scratch_word61]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right2>.s[2]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right3>.s[2]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right4>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right4>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right4>.s[2]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right4>.s[3]
    str q<neon_sum0>, [sp, #496] // @slothy:writes=[scratch_word62,scratch_word63]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right3>.s[0]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right4>.s[0]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right4>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right4>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right4>.s[3]
    str q<neon_sum0>, [sp, #512] // @slothy:writes=[scratch_word64,scratch_word65]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right3>.s[2]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right4>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right4>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right4>.s[2]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right4>.s[3]
    str q<neon_sum0>, [sp, #528] // @slothy:writes=[scratch_word66,scratch_word67]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right4>.s[0]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right4>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right4>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right4>.s[3]
    str q<neon_sum0>, [sp, #544] // @slothy:writes=[scratch_word68,scratch_word69]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right4>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right4>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right4>.s[2]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right4>.s[3]
    str q<neon_sum0>, [sp, #560] // @slothy:writes=[scratch_word70,scratch_word71]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right4>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right4>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right4>.s[3]
    str q<neon_sum0>, [sp, #576] // @slothy:writes=[scratch_word72,scratch_word73]
    umull2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right4>.s[3]
    str q<neon_sum0>, [sp, #592] // @slothy:writes=[scratch_word74,scratch_word75]
slothy_zone1_end:

// Lift the difference by p into [1, 2p).
slothy_zone2_begin:
    ldr x<a_word>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #72] // @slothy:reads=[field_buffers]
    subs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #144] // @slothy:writes=[scratch_word18]
    ldr x<a_word>, [x1, #8] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #80] // @slothy:reads=[field_buffers]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #152] // @slothy:writes=[scratch_word19]
    ldr x<a_word>, [x1, #16] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #88] // @slothy:reads=[field_buffers]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #160] // @slothy:writes=[scratch_word20]
    ldr x<a_word>, [x1, #24] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #96] // @slothy:reads=[field_buffers]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #168] // @slothy:writes=[scratch_word21]
    ldr x<a_word>, [x1, #32] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #104] // @slothy:reads=[field_buffers]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #176] // @slothy:writes=[scratch_word22]
    ldr x<a_word>, [x1, #40] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #112] // @slothy:reads=[field_buffers]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #184] // @slothy:writes=[scratch_word23]
    ldr x<a_word>, [x1, #48] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #120] // @slothy:reads=[field_buffers]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #192] // @slothy:writes=[scratch_word24]
    ldr x<a_word>, [x1, #56] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #128] // @slothy:reads=[field_buffers]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #200] // @slothy:writes=[scratch_word25]
    ldr x<a_word>, [x1, #64] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #136] // @slothy:reads=[field_buffers]
    sbcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #208] // @slothy:writes=[scratch_word26]
    mov x<mask>, #-1
    movz x<top>, #65535
    movk x<top>, #65535, lsl #16
    movk x<top>, #65535, lsl #32
    movk x<top>, #4927, lsl #48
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
    adcs x<word>, x<word>, x<mask>
    str x<word>, [sp, #184] // @slothy:writes=[scratch_word23]
    ldr x<word>, [sp, #192] // @slothy:reads=[scratch_word24]
    adcs x<word>, x<word>, x<mask>
    str x<word>, [sp, #192] // @slothy:writes=[scratch_word24]
    ldr x<word>, [sp, #200] // @slothy:reads=[scratch_word25]
    adcs x<word>, x<word>, x<mask>
    str x<word>, [sp, #200] // @slothy:writes=[scratch_word25]
    ldr x<word>, [sp, #208] // @slothy:reads=[scratch_word26]
    adc x<word>, x<word>, x<top>
    str x<word>, [sp, #208] // @slothy:writes=[scratch_word26]
slothy_zone2_end:

// Add the common Gauss term before propagating carries.
slothy_zone3_begin:
    ldr x<neon_left_input0>, [sp, #144] // @slothy:reads=[scratch_word18]
    ubfx x<neon_left_digit0>, x<neon_left_input0>, #0, #29
    ubfx x<neon_left_digit1>, x<neon_left_input0>, #29, #29
    ldr x<neon_left_input1>, [sp, #152] // @slothy:reads=[scratch_word19]
    extr x<neon_left_digit2>, x<neon_left_input1>, x<neon_left_input0>, #58
    and x<neon_left_digit2>, x<neon_left_digit2>, #0x1fffffff
    ubfx x<neon_left_digit3>, x<neon_left_input1>, #23, #29
    orr x<packed>, x<neon_left_digit0>, x<neon_left_digit1>, lsl #32
    fmov d<neon_left0>, x<packed>
    orr x<packed>, x<neon_left_digit2>, x<neon_left_digit3>, lsl #32
    ins v<neon_left0>.d[1], x<packed>
    ldr x<neon_left_input2>, [sp, #160] // @slothy:reads=[scratch_word20]
    extr x<neon_left_digit0>, x<neon_left_input2>, x<neon_left_input1>, #52
    and x<neon_left_digit0>, x<neon_left_digit0>, #0x1fffffff
    ubfx x<neon_left_digit1>, x<neon_left_input2>, #17, #29
    ldr x<neon_left_input3>, [sp, #168] // @slothy:reads=[scratch_word21]
    extr x<neon_left_digit2>, x<neon_left_input3>, x<neon_left_input2>, #46
    and x<neon_left_digit2>, x<neon_left_digit2>, #0x1fffffff
    ubfx x<neon_left_digit3>, x<neon_left_input3>, #11, #29
    orr x<packed>, x<neon_left_digit0>, x<neon_left_digit1>, lsl #32
    fmov d<neon_left1>, x<packed>
    orr x<packed>, x<neon_left_digit2>, x<neon_left_digit3>, lsl #32
    ins v<neon_left1>.d[1], x<packed>
    ldr x<neon_left_input4>, [sp, #176] // @slothy:reads=[scratch_word22]
    extr x<neon_left_digit0>, x<neon_left_input4>, x<neon_left_input3>, #40
    and x<neon_left_digit0>, x<neon_left_digit0>, #0x1fffffff
    ubfx x<neon_left_digit1>, x<neon_left_input4>, #5, #29
    ubfx x<neon_left_digit2>, x<neon_left_input4>, #34, #29
    ldr x<neon_left_input5>, [sp, #184] // @slothy:reads=[scratch_word23]
    extr x<neon_left_digit3>, x<neon_left_input5>, x<neon_left_input4>, #63
    and x<neon_left_digit3>, x<neon_left_digit3>, #0x1fffffff
    orr x<packed>, x<neon_left_digit0>, x<neon_left_digit1>, lsl #32
    fmov d<neon_left2>, x<packed>
    orr x<packed>, x<neon_left_digit2>, x<neon_left_digit3>, lsl #32
    ins v<neon_left2>.d[1], x<packed>
    ubfx x<neon_left_digit0>, x<neon_left_input5>, #28, #29
    ldr x<neon_left_input6>, [sp, #192] // @slothy:reads=[scratch_word24]
    extr x<neon_left_digit1>, x<neon_left_input6>, x<neon_left_input5>, #57
    and x<neon_left_digit1>, x<neon_left_digit1>, #0x1fffffff
    ubfx x<neon_left_digit2>, x<neon_left_input6>, #22, #29
    ldr x<neon_left_input7>, [sp, #200] // @slothy:reads=[scratch_word25]
    extr x<neon_left_digit3>, x<neon_left_input7>, x<neon_left_input6>, #51
    and x<neon_left_digit3>, x<neon_left_digit3>, #0x1fffffff
    orr x<packed>, x<neon_left_digit0>, x<neon_left_digit1>, lsl #32
    fmov d<neon_left3>, x<packed>
    orr x<packed>, x<neon_left_digit2>, x<neon_left_digit3>, lsl #32
    ins v<neon_left3>.d[1], x<packed>
    ubfx x<neon_left_digit0>, x<neon_left_input7>, #16, #29
    ldr x<neon_left_input8>, [sp, #208] // @slothy:reads=[scratch_word26]
    extr x<neon_left_digit1>, x<neon_left_input8>, x<neon_left_input7>, #45
    and x<neon_left_digit1>, x<neon_left_digit1>, #0x1fffffff
    ubfx x<neon_left_digit2>, x<neon_left_input8>, #10, #29
    ubfx x<neon_left_digit3>, x<neon_left_input8>, #39, #23
    orr x<packed>, x<neon_left_digit0>, x<neon_left_digit1>, lsl #32
    fmov d<neon_left4>, x<packed>
    orr x<packed>, x<neon_left_digit2>, x<neon_left_digit3>, lsl #32
    ins v<neon_left4>.d[1], x<packed>
    ldr x<neon_right_input0>, [x2, #0] // @slothy:reads=[field_buffers]
    ubfx x<neon_right_digit0>, x<neon_right_input0>, #0, #29
    ubfx x<neon_right_digit1>, x<neon_right_input0>, #29, #29
    ldr x<neon_right_input1>, [x2, #8] // @slothy:reads=[field_buffers]
    extr x<neon_right_digit2>, x<neon_right_input1>, x<neon_right_input0>, #58
    and x<neon_right_digit2>, x<neon_right_digit2>, #0x1fffffff
    ubfx x<neon_right_digit3>, x<neon_right_input1>, #23, #29
    orr x<packed>, x<neon_right_digit0>, x<neon_right_digit1>, lsl #32
    fmov d<neon_right0>, x<packed>
    orr x<packed>, x<neon_right_digit2>, x<neon_right_digit3>, lsl #32
    ins v<neon_right0>.d[1], x<packed>
    ldr x<neon_right_input2>, [x2, #16] // @slothy:reads=[field_buffers]
    extr x<neon_right_digit0>, x<neon_right_input2>, x<neon_right_input1>, #52
    and x<neon_right_digit0>, x<neon_right_digit0>, #0x1fffffff
    ubfx x<neon_right_digit1>, x<neon_right_input2>, #17, #29
    ldr x<neon_right_input3>, [x2, #24] // @slothy:reads=[field_buffers]
    extr x<neon_right_digit2>, x<neon_right_input3>, x<neon_right_input2>, #46
    and x<neon_right_digit2>, x<neon_right_digit2>, #0x1fffffff
    ubfx x<neon_right_digit3>, x<neon_right_input3>, #11, #29
    orr x<packed>, x<neon_right_digit0>, x<neon_right_digit1>, lsl #32
    fmov d<neon_right1>, x<packed>
    orr x<packed>, x<neon_right_digit2>, x<neon_right_digit3>, lsl #32
    ins v<neon_right1>.d[1], x<packed>
    ldr x<neon_right_input4>, [x2, #32] // @slothy:reads=[field_buffers]
    extr x<neon_right_digit0>, x<neon_right_input4>, x<neon_right_input3>, #40
    and x<neon_right_digit0>, x<neon_right_digit0>, #0x1fffffff
    ubfx x<neon_right_digit1>, x<neon_right_input4>, #5, #29
    ubfx x<neon_right_digit2>, x<neon_right_input4>, #34, #29
    ldr x<neon_right_input5>, [x2, #40] // @slothy:reads=[field_buffers]
    extr x<neon_right_digit3>, x<neon_right_input5>, x<neon_right_input4>, #63
    and x<neon_right_digit3>, x<neon_right_digit3>, #0x1fffffff
    orr x<packed>, x<neon_right_digit0>, x<neon_right_digit1>, lsl #32
    fmov d<neon_right2>, x<packed>
    orr x<packed>, x<neon_right_digit2>, x<neon_right_digit3>, lsl #32
    ins v<neon_right2>.d[1], x<packed>
    ubfx x<neon_right_digit0>, x<neon_right_input5>, #28, #29
    ldr x<neon_right_input6>, [x2, #48] // @slothy:reads=[field_buffers]
    extr x<neon_right_digit1>, x<neon_right_input6>, x<neon_right_input5>, #57
    and x<neon_right_digit1>, x<neon_right_digit1>, #0x1fffffff
    ubfx x<neon_right_digit2>, x<neon_right_input6>, #22, #29
    ldr x<neon_right_input7>, [x2, #56] // @slothy:reads=[field_buffers]
    extr x<neon_right_digit3>, x<neon_right_input7>, x<neon_right_input6>, #51
    and x<neon_right_digit3>, x<neon_right_digit3>, #0x1fffffff
    orr x<packed>, x<neon_right_digit0>, x<neon_right_digit1>, lsl #32
    fmov d<neon_right3>, x<packed>
    orr x<packed>, x<neon_right_digit2>, x<neon_right_digit3>, lsl #32
    ins v<neon_right3>.d[1], x<packed>
    ubfx x<neon_right_digit0>, x<neon_right_input7>, #16, #29
    ldr x<neon_right_input8>, [x2, #64] // @slothy:reads=[field_buffers]
    extr x<neon_right_digit1>, x<neon_right_input8>, x<neon_right_input7>, #45
    and x<neon_right_digit1>, x<neon_right_digit1>, #0x1fffffff
    ubfx x<neon_right_digit2>, x<neon_right_input8>, #10, #29
    ubfx x<neon_right_digit3>, x<neon_right_input8>, #39, #23
    orr x<packed>, x<neon_right_digit0>, x<neon_right_digit1>, lsl #32
    fmov d<neon_right4>, x<packed>
    orr x<packed>, x<neon_right_digit2>, x<neon_right_digit3>, lsl #32
    ins v<neon_right4>.d[1], x<packed>
    movi v<neon_zero>.16b, #0
    ext v<neon_first>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    mov x<carry>, #0
    umull v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right0>.s[1]
    ldr q<shared_raw>, [sp, #288] // @slothy:reads=[scratch_word36,scratch_word37]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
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
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right0>.s[3]
    ldr q<shared_raw>, [sp, #304] // @slothy:reads=[scratch_word38,scratch_word39]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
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
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right1>.s[1]
    ldr q<shared_raw>, [sp, #320] // @slothy:reads=[scratch_word40,scratch_word41]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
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
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right1>.s[3]
    ldr q<shared_raw>, [sp, #336] // @slothy:reads=[scratch_word42,scratch_word43]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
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
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right1>.s[0]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right2>.s[1]
    ldr q<shared_raw>, [sp, #352] // @slothy:reads=[scratch_word44,scratch_word45]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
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
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right1>.s[2]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right2>.s[3]
    ldr q<shared_raw>, [sp, #368] // @slothy:reads=[scratch_word46,scratch_word47]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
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
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right2>.s[0]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right3>.s[1]
    ldr q<shared_raw>, [sp, #384] // @slothy:reads=[scratch_word48,scratch_word49]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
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
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right2>.s[2]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right3>.s[3]
    ldr q<shared_raw>, [sp, #400] // @slothy:reads=[scratch_word50,scratch_word51]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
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
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right2>.s[0]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right3>.s[0]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right4>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right4>.s[1]
    ldr q<shared_raw>, [sp, #416] // @slothy:reads=[scratch_word52,scratch_word53]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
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
    umull2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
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
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right2>.s[2]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right3>.s[2]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right4>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right4>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right4>.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right4>.s[3]
    ldr q<shared_raw>, [sp, #432] // @slothy:reads=[scratch_word54,scratch_word55]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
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
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[1]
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
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right3>.s[0]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right4>.s[0]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right4>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right4>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right4>.s[3]
    ldr q<shared_raw>, [sp, #448] // @slothy:reads=[scratch_word56,scratch_word57]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #4
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right1>.s[2]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right2>.s[2]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right3>.s[2]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right4>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right4>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right4>.s[2]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right4>.s[3]
    ldr q<shared_raw>, [sp, #464] // @slothy:reads=[scratch_word58,scratch_word59]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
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
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right2>.s[0]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right3>.s[0]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right4>.s[0]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right4>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right4>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right4>.s[3]
    ldr q<shared_raw>, [sp, #480] // @slothy:reads=[scratch_word60,scratch_word61]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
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
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right2>.s[2]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right3>.s[2]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right4>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right4>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right4>.s[2]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right4>.s[3]
    ldr q<shared_raw>, [sp, #496] // @slothy:reads=[scratch_word62,scratch_word63]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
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
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right3>.s[0]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right4>.s[0]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right4>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right4>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right4>.s[3]
    ldr q<shared_raw>, [sp, #512] // @slothy:reads=[scratch_word64,scratch_word65]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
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
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right3>.s[2]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right4>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right4>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right4>.s[2]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right4>.s[3]
    ldr q<shared_raw>, [sp, #528] // @slothy:reads=[scratch_word66,scratch_word67]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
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
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right4>.s[0]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right4>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right4>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right4>.s[3]
    ldr q<shared_raw>, [sp, #544] // @slothy:reads=[scratch_word68,scratch_word69]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #32
    str x<partial>, [sp, #112] // @slothy:writes=[scratch_word14]
    lsr x<partial>, x<chunk>, #32
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right4>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right4>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right4>.s[2]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right4>.s[3]
    ldr q<shared_raw>, [sp, #560] // @slothy:reads=[scratch_word70,scratch_word71]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #26
    str x<partial>, [sp, #120] // @slothy:writes=[scratch_word15]
    lsr x<partial>, x<chunk>, #38
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right4>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right4>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right4>.s[3]
    ldr q<shared_raw>, [sp, #576] // @slothy:reads=[scratch_word72,scratch_word73]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #20
    str x<partial>, [sp, #128] // @slothy:writes=[scratch_word16]
    lsr x<partial>, x<chunk>, #44
    umull2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right4>.s[3]
    ldr q<shared_raw>, [sp, #592] // @slothy:reads=[scratch_word74,scratch_word75]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    orr x<partial>, x<partial>, x<even>, lsl #14
    str x<partial>, [sp, #136] // @slothy:writes=[scratch_word17]
slothy_zone3_end:

// Add the top-digit bias and low halves of M times D.
slothy_zone4_begin:
    movz x<factor>, #4928, lsl #48
    ldr x<low>, [sp, #0] // @slothy:reads=[scratch_word0]
    ldr x<top>, [sp, #64] // @slothy:reads=[scratch_word8]
    mul x<correction>, x<low>, x<factor>
    adds x<top>, x<top>, x<correction>
    str x<top>, [sp, #64] // @slothy:writes=[scratch_word8]
    ldr x<digit>, [sp, #8] // @slothy:reads=[scratch_word1]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #72] // @slothy:reads=[scratch_word9]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #72] // @slothy:writes=[scratch_word9]
    ldr x<digit>, [sp, #16] // @slothy:reads=[scratch_word2]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #80] // @slothy:reads=[scratch_word10]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #80] // @slothy:writes=[scratch_word10]
    ldr x<digit>, [sp, #24] // @slothy:reads=[scratch_word3]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #88] // @slothy:reads=[scratch_word11]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #88] // @slothy:writes=[scratch_word11]
    ldr x<digit>, [sp, #32] // @slothy:reads=[scratch_word4]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #96] // @slothy:writes=[scratch_word12]
    ldr x<digit>, [sp, #40] // @slothy:reads=[scratch_word5]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #104] // @slothy:writes=[scratch_word13]
    ldr x<digit>, [sp, #48] // @slothy:reads=[scratch_word6]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
    ldr x<digit>, [sp, #56] // @slothy:reads=[scratch_word7]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
    ldr x<digit>, [sp, #64] // @slothy:reads=[scratch_word8]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #128] // @slothy:writes=[scratch_word16]
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #136] // @slothy:writes=[scratch_word17]
slothy_zone4_end:

// Add the high halves of M times D.
slothy_zone5_begin:
    movz x<factor>, #4928, lsl #48
    ldr x<digit>, [sp, #0] // @slothy:reads=[scratch_word0]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #72] // @slothy:reads=[scratch_word9]
    adds x<word>, x<word>, x<hi>
    str x<word>, [sp, #72] // @slothy:writes=[scratch_word9]
    ldr x<digit>, [sp, #8] // @slothy:reads=[scratch_word1]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #80] // @slothy:reads=[scratch_word10]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #80] // @slothy:writes=[scratch_word10]
    ldr x<digit>, [sp, #16] // @slothy:reads=[scratch_word2]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #88] // @slothy:reads=[scratch_word11]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #88] // @slothy:writes=[scratch_word11]
    ldr x<digit>, [sp, #24] // @slothy:reads=[scratch_word3]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #96] // @slothy:writes=[scratch_word12]
    ldr x<digit>, [sp, #32] // @slothy:reads=[scratch_word4]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #104] // @slothy:writes=[scratch_word13]
    ldr x<digit>, [sp, #40] // @slothy:reads=[scratch_word5]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
    ldr x<digit>, [sp, #48] // @slothy:reads=[scratch_word6]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
    ldr x<digit>, [sp, #56] // @slothy:reads=[scratch_word7]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #128] // @slothy:writes=[scratch_word16]
    ldr x<digit>, [sp, #64] // @slothy:reads=[scratch_word8]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    adc x<word>, x<word>, x<hi>
    str x<word>, [sp, #136] // @slothy:writes=[scratch_word17]
slothy_zone5_end:

// Subtract p exactly when the REDC result is at least p.
slothy_zone6_begin:
    ldr x<all_ones>, [sp, #72] // @slothy:reads=[scratch_word9]
    ldr x<word>, [sp, #80] // @slothy:reads=[scratch_word10]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #88] // @slothy:reads=[scratch_word11]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    and x<all_ones>, x<all_ones>, x<word>
    movz x<d_const>, #4928, lsl #48
    adds x<discard>, x<all_ones>, #1
    ldr x<top>, [sp, #136] // @slothy:reads=[scratch_word17]
    adc x<biased>, x<top>, xzr
    subs x<corrected>, x<biased>, x<d_const>
    csel x<result_top>, x<corrected>, x<top>, cs
    ldr x<word>, [sp, #72] // @slothy:reads=[scratch_word9]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #216] // @slothy:writes=[scratch_word27]
    ldr x<word>, [sp, #80] // @slothy:reads=[scratch_word10]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #224] // @slothy:writes=[scratch_word28]
    ldr x<word>, [sp, #88] // @slothy:reads=[scratch_word11]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #232] // @slothy:writes=[scratch_word29]
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #240] // @slothy:writes=[scratch_word30]
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #248] // @slothy:writes=[scratch_word31]
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #256] // @slothy:writes=[scratch_word32]
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #264] // @slothy:writes=[scratch_word33]
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #272] // @slothy:writes=[scratch_word34]
    str x<result_top>, [sp, #280] // @slothy:writes=[scratch_word35]
slothy_zone6_end:

// Form the left coefficient sum for the imaginary term.
slothy_zone7_begin:
    ldr x<a_word>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #72] // @slothy:reads=[field_buffers]
    adds x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #144] // @slothy:writes=[scratch_word18]
    ldr x<a_word>, [x1, #8] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #80] // @slothy:reads=[field_buffers]
    adcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #152] // @slothy:writes=[scratch_word19]
    ldr x<a_word>, [x1, #16] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #88] // @slothy:reads=[field_buffers]
    adcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #160] // @slothy:writes=[scratch_word20]
    ldr x<a_word>, [x1, #24] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #96] // @slothy:reads=[field_buffers]
    adcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #168] // @slothy:writes=[scratch_word21]
    ldr x<a_word>, [x1, #32] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #104] // @slothy:reads=[field_buffers]
    adcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #176] // @slothy:writes=[scratch_word22]
    ldr x<a_word>, [x1, #40] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #112] // @slothy:reads=[field_buffers]
    adcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #184] // @slothy:writes=[scratch_word23]
    ldr x<a_word>, [x1, #48] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #120] // @slothy:reads=[field_buffers]
    adcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #192] // @slothy:writes=[scratch_word24]
    ldr x<a_word>, [x1, #56] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #128] // @slothy:reads=[field_buffers]
    adcs x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #200] // @slothy:writes=[scratch_word25]
    ldr x<a_word>, [x1, #64] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x1, #136] // @slothy:reads=[field_buffers]
    adc x<word>, x<a_word>, x<b_word>
    str x<word>, [sp, #208] // @slothy:writes=[scratch_word26]
slothy_zone7_end:

// Add the common Gauss term before propagating carries.
slothy_zone8_begin:
    ldr x<neon_left_input0>, [sp, #144] // @slothy:reads=[scratch_word18]
    ubfx x<neon_left_digit0>, x<neon_left_input0>, #0, #29
    ubfx x<neon_left_digit1>, x<neon_left_input0>, #29, #29
    ldr x<neon_left_input1>, [sp, #152] // @slothy:reads=[scratch_word19]
    extr x<neon_left_digit2>, x<neon_left_input1>, x<neon_left_input0>, #58
    and x<neon_left_digit2>, x<neon_left_digit2>, #0x1fffffff
    ubfx x<neon_left_digit3>, x<neon_left_input1>, #23, #29
    orr x<packed>, x<neon_left_digit0>, x<neon_left_digit1>, lsl #32
    fmov d<neon_left0>, x<packed>
    orr x<packed>, x<neon_left_digit2>, x<neon_left_digit3>, lsl #32
    ins v<neon_left0>.d[1], x<packed>
    ldr x<neon_left_input2>, [sp, #160] // @slothy:reads=[scratch_word20]
    extr x<neon_left_digit0>, x<neon_left_input2>, x<neon_left_input1>, #52
    and x<neon_left_digit0>, x<neon_left_digit0>, #0x1fffffff
    ubfx x<neon_left_digit1>, x<neon_left_input2>, #17, #29
    ldr x<neon_left_input3>, [sp, #168] // @slothy:reads=[scratch_word21]
    extr x<neon_left_digit2>, x<neon_left_input3>, x<neon_left_input2>, #46
    and x<neon_left_digit2>, x<neon_left_digit2>, #0x1fffffff
    ubfx x<neon_left_digit3>, x<neon_left_input3>, #11, #29
    orr x<packed>, x<neon_left_digit0>, x<neon_left_digit1>, lsl #32
    fmov d<neon_left1>, x<packed>
    orr x<packed>, x<neon_left_digit2>, x<neon_left_digit3>, lsl #32
    ins v<neon_left1>.d[1], x<packed>
    ldr x<neon_left_input4>, [sp, #176] // @slothy:reads=[scratch_word22]
    extr x<neon_left_digit0>, x<neon_left_input4>, x<neon_left_input3>, #40
    and x<neon_left_digit0>, x<neon_left_digit0>, #0x1fffffff
    ubfx x<neon_left_digit1>, x<neon_left_input4>, #5, #29
    ubfx x<neon_left_digit2>, x<neon_left_input4>, #34, #29
    ldr x<neon_left_input5>, [sp, #184] // @slothy:reads=[scratch_word23]
    extr x<neon_left_digit3>, x<neon_left_input5>, x<neon_left_input4>, #63
    and x<neon_left_digit3>, x<neon_left_digit3>, #0x1fffffff
    orr x<packed>, x<neon_left_digit0>, x<neon_left_digit1>, lsl #32
    fmov d<neon_left2>, x<packed>
    orr x<packed>, x<neon_left_digit2>, x<neon_left_digit3>, lsl #32
    ins v<neon_left2>.d[1], x<packed>
    ubfx x<neon_left_digit0>, x<neon_left_input5>, #28, #29
    ldr x<neon_left_input6>, [sp, #192] // @slothy:reads=[scratch_word24]
    extr x<neon_left_digit1>, x<neon_left_input6>, x<neon_left_input5>, #57
    and x<neon_left_digit1>, x<neon_left_digit1>, #0x1fffffff
    ubfx x<neon_left_digit2>, x<neon_left_input6>, #22, #29
    ldr x<neon_left_input7>, [sp, #200] // @slothy:reads=[scratch_word25]
    extr x<neon_left_digit3>, x<neon_left_input7>, x<neon_left_input6>, #51
    and x<neon_left_digit3>, x<neon_left_digit3>, #0x1fffffff
    orr x<packed>, x<neon_left_digit0>, x<neon_left_digit1>, lsl #32
    fmov d<neon_left3>, x<packed>
    orr x<packed>, x<neon_left_digit2>, x<neon_left_digit3>, lsl #32
    ins v<neon_left3>.d[1], x<packed>
    ubfx x<neon_left_digit0>, x<neon_left_input7>, #16, #29
    ldr x<neon_left_input8>, [sp, #208] // @slothy:reads=[scratch_word26]
    extr x<neon_left_digit1>, x<neon_left_input8>, x<neon_left_input7>, #45
    and x<neon_left_digit1>, x<neon_left_digit1>, #0x1fffffff
    ubfx x<neon_left_digit2>, x<neon_left_input8>, #10, #29
    ubfx x<neon_left_digit3>, x<neon_left_input8>, #39, #23
    orr x<packed>, x<neon_left_digit0>, x<neon_left_digit1>, lsl #32
    fmov d<neon_left4>, x<packed>
    orr x<packed>, x<neon_left_digit2>, x<neon_left_digit3>, lsl #32
    ins v<neon_left4>.d[1], x<packed>
    ldr x<neon_right_input0>, [x2, #72] // @slothy:reads=[field_buffers]
    ubfx x<neon_right_digit0>, x<neon_right_input0>, #0, #29
    ubfx x<neon_right_digit1>, x<neon_right_input0>, #29, #29
    ldr x<neon_right_input1>, [x2, #80] // @slothy:reads=[field_buffers]
    extr x<neon_right_digit2>, x<neon_right_input1>, x<neon_right_input0>, #58
    and x<neon_right_digit2>, x<neon_right_digit2>, #0x1fffffff
    ubfx x<neon_right_digit3>, x<neon_right_input1>, #23, #29
    orr x<packed>, x<neon_right_digit0>, x<neon_right_digit1>, lsl #32
    fmov d<neon_right0>, x<packed>
    orr x<packed>, x<neon_right_digit2>, x<neon_right_digit3>, lsl #32
    ins v<neon_right0>.d[1], x<packed>
    ldr x<neon_right_input2>, [x2, #88] // @slothy:reads=[field_buffers]
    extr x<neon_right_digit0>, x<neon_right_input2>, x<neon_right_input1>, #52
    and x<neon_right_digit0>, x<neon_right_digit0>, #0x1fffffff
    ubfx x<neon_right_digit1>, x<neon_right_input2>, #17, #29
    ldr x<neon_right_input3>, [x2, #96] // @slothy:reads=[field_buffers]
    extr x<neon_right_digit2>, x<neon_right_input3>, x<neon_right_input2>, #46
    and x<neon_right_digit2>, x<neon_right_digit2>, #0x1fffffff
    ubfx x<neon_right_digit3>, x<neon_right_input3>, #11, #29
    orr x<packed>, x<neon_right_digit0>, x<neon_right_digit1>, lsl #32
    fmov d<neon_right1>, x<packed>
    orr x<packed>, x<neon_right_digit2>, x<neon_right_digit3>, lsl #32
    ins v<neon_right1>.d[1], x<packed>
    ldr x<neon_right_input4>, [x2, #104] // @slothy:reads=[field_buffers]
    extr x<neon_right_digit0>, x<neon_right_input4>, x<neon_right_input3>, #40
    and x<neon_right_digit0>, x<neon_right_digit0>, #0x1fffffff
    ubfx x<neon_right_digit1>, x<neon_right_input4>, #5, #29
    ubfx x<neon_right_digit2>, x<neon_right_input4>, #34, #29
    ldr x<neon_right_input5>, [x2, #112] // @slothy:reads=[field_buffers]
    extr x<neon_right_digit3>, x<neon_right_input5>, x<neon_right_input4>, #63
    and x<neon_right_digit3>, x<neon_right_digit3>, #0x1fffffff
    orr x<packed>, x<neon_right_digit0>, x<neon_right_digit1>, lsl #32
    fmov d<neon_right2>, x<packed>
    orr x<packed>, x<neon_right_digit2>, x<neon_right_digit3>, lsl #32
    ins v<neon_right2>.d[1], x<packed>
    ubfx x<neon_right_digit0>, x<neon_right_input5>, #28, #29
    ldr x<neon_right_input6>, [x2, #120] // @slothy:reads=[field_buffers]
    extr x<neon_right_digit1>, x<neon_right_input6>, x<neon_right_input5>, #57
    and x<neon_right_digit1>, x<neon_right_digit1>, #0x1fffffff
    ubfx x<neon_right_digit2>, x<neon_right_input6>, #22, #29
    ldr x<neon_right_input7>, [x2, #128] // @slothy:reads=[field_buffers]
    extr x<neon_right_digit3>, x<neon_right_input7>, x<neon_right_input6>, #51
    and x<neon_right_digit3>, x<neon_right_digit3>, #0x1fffffff
    orr x<packed>, x<neon_right_digit0>, x<neon_right_digit1>, lsl #32
    fmov d<neon_right3>, x<packed>
    orr x<packed>, x<neon_right_digit2>, x<neon_right_digit3>, lsl #32
    ins v<neon_right3>.d[1], x<packed>
    ubfx x<neon_right_digit0>, x<neon_right_input7>, #16, #29
    ldr x<neon_right_input8>, [x2, #136] // @slothy:reads=[field_buffers]
    extr x<neon_right_digit1>, x<neon_right_input8>, x<neon_right_input7>, #45
    and x<neon_right_digit1>, x<neon_right_digit1>, #0x1fffffff
    ubfx x<neon_right_digit2>, x<neon_right_input8>, #10, #29
    ubfx x<neon_right_digit3>, x<neon_right_input8>, #39, #23
    orr x<packed>, x<neon_right_digit0>, x<neon_right_digit1>, lsl #32
    fmov d<neon_right4>, x<packed>
    orr x<packed>, x<neon_right_digit2>, x<neon_right_digit3>, lsl #32
    ins v<neon_right4>.d[1], x<packed>
    movi v<neon_zero>.16b, #0
    ext v<neon_first>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    mov x<carry>, #0
    umull v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right0>.s[1]
    ldr q<shared_raw>, [sp, #288] // @slothy:reads=[scratch_word36,scratch_word37]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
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
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right0>.s[3]
    ldr q<shared_raw>, [sp, #304] // @slothy:reads=[scratch_word38,scratch_word39]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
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
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right1>.s[1]
    ldr q<shared_raw>, [sp, #320] // @slothy:reads=[scratch_word40,scratch_word41]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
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
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right1>.s[3]
    ldr q<shared_raw>, [sp, #336] // @slothy:reads=[scratch_word42,scratch_word43]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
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
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right1>.s[0]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right2>.s[1]
    ldr q<shared_raw>, [sp, #352] // @slothy:reads=[scratch_word44,scratch_word45]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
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
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right1>.s[2]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right2>.s[3]
    ldr q<shared_raw>, [sp, #368] // @slothy:reads=[scratch_word46,scratch_word47]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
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
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right2>.s[0]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right3>.s[1]
    ldr q<shared_raw>, [sp, #384] // @slothy:reads=[scratch_word48,scratch_word49]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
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
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right2>.s[2]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right3>.s[3]
    ldr q<shared_raw>, [sp, #400] // @slothy:reads=[scratch_word50,scratch_word51]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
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
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right2>.s[0]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right3>.s[0]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right4>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right4>.s[1]
    ldr q<shared_raw>, [sp, #416] // @slothy:reads=[scratch_word52,scratch_word53]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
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
    umull2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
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
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right2>.s[2]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right3>.s[2]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right4>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right4>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right4>.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right4>.s[3]
    ldr q<shared_raw>, [sp, #432] // @slothy:reads=[scratch_word54,scratch_word55]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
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
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[1]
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
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right3>.s[0]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right4>.s[0]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right4>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right4>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right4>.s[3]
    ldr q<shared_raw>, [sp, #448] // @slothy:reads=[scratch_word56,scratch_word57]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #4
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right1>.s[2]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right2>.s[2]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right3>.s[2]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right4>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right4>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right4>.s[2]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right4>.s[3]
    ldr q<shared_raw>, [sp, #464] // @slothy:reads=[scratch_word58,scratch_word59]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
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
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right2>.s[0]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right3>.s[0]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right4>.s[0]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right4>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right4>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right4>.s[3]
    ldr q<shared_raw>, [sp, #480] // @slothy:reads=[scratch_word60,scratch_word61]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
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
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right2>.s[2]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right3>.s[2]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right4>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right4>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right4>.s[2]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right4>.s[3]
    ldr q<shared_raw>, [sp, #496] // @slothy:reads=[scratch_word62,scratch_word63]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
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
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right3>.s[0]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right4>.s[0]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right4>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right4>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right4>.s[3]
    ldr q<shared_raw>, [sp, #512] // @slothy:reads=[scratch_word64,scratch_word65]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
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
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right3>.s[2]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right4>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right4>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right4>.s[2]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right4>.s[3]
    ldr q<shared_raw>, [sp, #528] // @slothy:reads=[scratch_word66,scratch_word67]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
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
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right4>.s[0]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right4>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right4>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right4>.s[3]
    ldr q<shared_raw>, [sp, #544] // @slothy:reads=[scratch_word68,scratch_word69]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #32
    str x<partial>, [sp, #112] // @slothy:writes=[scratch_word14]
    lsr x<partial>, x<chunk>, #32
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right4>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right4>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right4>.s[2]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right4>.s[3]
    ldr q<shared_raw>, [sp, #560] // @slothy:reads=[scratch_word70,scratch_word71]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #26
    str x<partial>, [sp, #120] // @slothy:writes=[scratch_word15]
    lsr x<partial>, x<chunk>, #38
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    umull2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right4>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right4>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right4>.s[3]
    ldr q<shared_raw>, [sp, #576] // @slothy:reads=[scratch_word72,scratch_word73]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #20
    str x<partial>, [sp, #128] // @slothy:writes=[scratch_word16]
    lsr x<partial>, x<chunk>, #44
    umull2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right4>.s[3]
    ldr q<shared_raw>, [sp, #592] // @slothy:reads=[scratch_word74,scratch_word75]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<shared_raw>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    orr x<partial>, x<partial>, x<even>, lsl #14
    str x<partial>, [sp, #136] // @slothy:writes=[scratch_word17]
slothy_zone8_end:

// Add the top-digit bias and low halves of M times D.
slothy_zone9_begin:
    movz x<factor>, #4928, lsl #48
    ldr x<low>, [sp, #0] // @slothy:reads=[scratch_word0]
    ldr x<top>, [sp, #64] // @slothy:reads=[scratch_word8]
    mul x<correction>, x<low>, x<factor>
    adds x<top>, x<top>, x<correction>
    str x<top>, [sp, #64] // @slothy:writes=[scratch_word8]
    ldr x<digit>, [sp, #8] // @slothy:reads=[scratch_word1]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #72] // @slothy:reads=[scratch_word9]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #72] // @slothy:writes=[scratch_word9]
    ldr x<digit>, [sp, #16] // @slothy:reads=[scratch_word2]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #80] // @slothy:reads=[scratch_word10]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #80] // @slothy:writes=[scratch_word10]
    ldr x<digit>, [sp, #24] // @slothy:reads=[scratch_word3]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #88] // @slothy:reads=[scratch_word11]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #88] // @slothy:writes=[scratch_word11]
    ldr x<digit>, [sp, #32] // @slothy:reads=[scratch_word4]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #96] // @slothy:writes=[scratch_word12]
    ldr x<digit>, [sp, #40] // @slothy:reads=[scratch_word5]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #104] // @slothy:writes=[scratch_word13]
    ldr x<digit>, [sp, #48] // @slothy:reads=[scratch_word6]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
    ldr x<digit>, [sp, #56] // @slothy:reads=[scratch_word7]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
    ldr x<digit>, [sp, #64] // @slothy:reads=[scratch_word8]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #128] // @slothy:writes=[scratch_word16]
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #136] // @slothy:writes=[scratch_word17]
slothy_zone9_end:

// Add the high halves of M times D.
slothy_zone10_begin:
    movz x<factor>, #4928, lsl #48
    ldr x<digit>, [sp, #0] // @slothy:reads=[scratch_word0]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #72] // @slothy:reads=[scratch_word9]
    adds x<word>, x<word>, x<hi>
    str x<word>, [sp, #72] // @slothy:writes=[scratch_word9]
    ldr x<digit>, [sp, #8] // @slothy:reads=[scratch_word1]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #80] // @slothy:reads=[scratch_word10]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #80] // @slothy:writes=[scratch_word10]
    ldr x<digit>, [sp, #16] // @slothy:reads=[scratch_word2]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #88] // @slothy:reads=[scratch_word11]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #88] // @slothy:writes=[scratch_word11]
    ldr x<digit>, [sp, #24] // @slothy:reads=[scratch_word3]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #96] // @slothy:writes=[scratch_word12]
    ldr x<digit>, [sp, #32] // @slothy:reads=[scratch_word4]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #104] // @slothy:writes=[scratch_word13]
    ldr x<digit>, [sp, #40] // @slothy:reads=[scratch_word5]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
    ldr x<digit>, [sp, #48] // @slothy:reads=[scratch_word6]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
    ldr x<digit>, [sp, #56] // @slothy:reads=[scratch_word7]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #128] // @slothy:writes=[scratch_word16]
    ldr x<digit>, [sp, #64] // @slothy:reads=[scratch_word8]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    adc x<word>, x<word>, x<hi>
    str x<word>, [sp, #136] // @slothy:writes=[scratch_word17]
slothy_zone10_end:

// Subtract p exactly when the REDC result is at least p.
slothy_zone11_begin:
    ldr x<all_ones>, [sp, #72] // @slothy:reads=[scratch_word9]
    ldr x<word>, [sp, #80] // @slothy:reads=[scratch_word10]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #88] // @slothy:reads=[scratch_word11]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    and x<all_ones>, x<all_ones>, x<word>
    movz x<d_const>, #4928, lsl #48
    adds x<discard>, x<all_ones>, #1
    ldr x<top>, [sp, #136] // @slothy:reads=[scratch_word17]
    adc x<biased>, x<top>, xzr
    subs x<corrected>, x<biased>, x<d_const>
    csel x<result_top>, x<corrected>, x<top>, cs
    ldr x<word>, [sp, #72] // @slothy:reads=[scratch_word9]
    adcs x<word>, x<word>, xzr
    str x<word>, [x0, #72] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #80] // @slothy:reads=[scratch_word10]
    adcs x<word>, x<word>, xzr
    str x<word>, [x0, #80] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #88] // @slothy:reads=[scratch_word11]
    adcs x<word>, x<word>, xzr
    str x<word>, [x0, #88] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    adcs x<word>, x<word>, xzr
    str x<word>, [x0, #96] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<word>, x<word>, xzr
    str x<word>, [x0, #104] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<word>, x<word>, xzr
    str x<word>, [x0, #112] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adcs x<word>, x<word>, xzr
    str x<word>, [x0, #120] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    adc x<word>, x<word>, xzr
    str x<word>, [x0, #128] // @slothy:writes=[field_buffers]
    str x<result_top>, [x0, #136] // @slothy:writes=[field_buffers]
slothy_zone11_end:

// Store the real coefficient after all caller input loads.
slothy_zone12_begin:
    ldr x<word>, [sp, #216] // @slothy:reads=[scratch_word27]
    str x<word>, [x0, #0] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #224] // @slothy:reads=[scratch_word28]
    str x<word>, [x0, #8] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #232] // @slothy:reads=[scratch_word29]
    str x<word>, [x0, #16] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #240] // @slothy:reads=[scratch_word30]
    str x<word>, [x0, #24] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #248] // @slothy:reads=[scratch_word31]
    str x<word>, [x0, #32] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #256] // @slothy:reads=[scratch_word32]
    str x<word>, [x0, #40] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #264] // @slothy:reads=[scratch_word33]
    str x<word>, [x0, #48] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #272] // @slothy:reads=[scratch_word34]
    str x<word>, [x0, #56] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #280] // @slothy:reads=[scratch_word35]
    str x<word>, [x0, #64] // @slothy:writes=[field_buffers]
slothy_zone12_end:

    add sp, sp, #608
    ret
.size fe77t2p566m1_xp2a1_montmul, .-fe77t2p566m1_xp2a1_montmul
.section .note.GNU-stack,"",%progbits
