// @id: gf_sat64_593t2p474m1_fp2_montsqr__2
// @tags: sat64, fp2, montsqr, ucano-ucano, fixed-scratch, neon, fmov-pack
// @parent: gf_sat64_593t2p474m1_fp2_montsqr__1
// @sat64-recipe: neon-three-squares
// @note: Square Fp2 using a signed difference of uncarried real squares.
// @sat64-frame: 736
// @region-live-gprs: x3, x4

// ABI: x0 = out, x1 = a. Each buffer holds 16 little-endian words.
// Coefficients are canonical modulo 593*2^474-1.
// R is 2^512. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe593t2p474m1_xp2a1_montsqr
.type fe593t2p474m1_xp2a1_montsqr, %function
fe593t2p474m1_xp2a1_montsqr:
    sub sp, sp, #736

// Save the real input square as uncarried coefficient pairs.
slothy_zone0_begin:
    ldr x<neon_left_input0>, [x1, #0] // @slothy:reads=[field_buffers]
    ubfx x<neon_left_digit0>, x<neon_left_input0>, #0, #29
    ubfx x<neon_left_digit1>, x<neon_left_input0>, #29, #29
    ldr x<neon_left_input1>, [x1, #8] // @slothy:reads=[field_buffers]
    extr x<neon_left_digit2>, x<neon_left_input1>, x<neon_left_input0>, #58
    and x<neon_left_digit2>, x<neon_left_digit2>, #0x1fffffff
    ubfx x<neon_left_digit3>, x<neon_left_input1>, #23, #29
    orr x<packed>, x<neon_left_digit0>, x<neon_left_digit1>, lsl #32
    fmov d<neon_left0>, x<packed>
    orr x<packed>, x<neon_left_digit2>, x<neon_left_digit3>, lsl #32
    ins v<neon_left0>.d[1], x<packed>
    ldr x<neon_left_input2>, [x1, #16] // @slothy:reads=[field_buffers]
    extr x<neon_left_digit0>, x<neon_left_input2>, x<neon_left_input1>, #52
    and x<neon_left_digit0>, x<neon_left_digit0>, #0x1fffffff
    ubfx x<neon_left_digit1>, x<neon_left_input2>, #17, #29
    ldr x<neon_left_input3>, [x1, #24] // @slothy:reads=[field_buffers]
    extr x<neon_left_digit2>, x<neon_left_input3>, x<neon_left_input2>, #46
    and x<neon_left_digit2>, x<neon_left_digit2>, #0x1fffffff
    ubfx x<neon_left_digit3>, x<neon_left_input3>, #11, #29
    orr x<packed>, x<neon_left_digit0>, x<neon_left_digit1>, lsl #32
    fmov d<neon_left1>, x<packed>
    orr x<packed>, x<neon_left_digit2>, x<neon_left_digit3>, lsl #32
    ins v<neon_left1>.d[1], x<packed>
    ldr x<neon_left_input4>, [x1, #32] // @slothy:reads=[field_buffers]
    extr x<neon_left_digit0>, x<neon_left_input4>, x<neon_left_input3>, #40
    and x<neon_left_digit0>, x<neon_left_digit0>, #0x1fffffff
    ubfx x<neon_left_digit1>, x<neon_left_input4>, #5, #29
    ubfx x<neon_left_digit2>, x<neon_left_input4>, #34, #29
    ldr x<neon_left_input5>, [x1, #40] // @slothy:reads=[field_buffers]
    extr x<neon_left_digit3>, x<neon_left_input5>, x<neon_left_input4>, #63
    and x<neon_left_digit3>, x<neon_left_digit3>, #0x1fffffff
    orr x<packed>, x<neon_left_digit0>, x<neon_left_digit1>, lsl #32
    fmov d<neon_left2>, x<packed>
    orr x<packed>, x<neon_left_digit2>, x<neon_left_digit3>, lsl #32
    ins v<neon_left2>.d[1], x<packed>
    ubfx x<neon_left_digit0>, x<neon_left_input5>, #28, #29
    ldr x<neon_left_input6>, [x1, #48] // @slothy:reads=[field_buffers]
    extr x<neon_left_digit1>, x<neon_left_input6>, x<neon_left_input5>, #57
    and x<neon_left_digit1>, x<neon_left_digit1>, #0x1fffffff
    ubfx x<neon_left_digit2>, x<neon_left_input6>, #22, #29
    ldr x<neon_left_input7>, [x1, #56] // @slothy:reads=[field_buffers]
    extr x<neon_left_digit3>, x<neon_left_input7>, x<neon_left_input6>, #51
    and x<neon_left_digit3>, x<neon_left_digit3>, #0x1fffffff
    orr x<packed>, x<neon_left_digit0>, x<neon_left_digit1>, lsl #32
    fmov d<neon_left3>, x<packed>
    orr x<packed>, x<neon_left_digit2>, x<neon_left_digit3>, lsl #32
    ins v<neon_left3>.d[1], x<packed>
    ubfx x<neon_left_digit0>, x<neon_left_input7>, #16, #21
    fmov d<neon_left4>, x<neon_left_digit0>
    mov x<packed>, #0
    ins v<neon_left4>.d[1], x<packed>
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
slothy_zone0_end:

// Carry the two input squares' difference, lifted by p squared.
slothy_zone1_begin:
    ldr x<neon_left_input0>, [x1, #64] // @slothy:reads=[field_buffers]
    ubfx x<neon_left_digit0>, x<neon_left_input0>, #0, #29
    ubfx x<neon_left_digit1>, x<neon_left_input0>, #29, #29
    ldr x<neon_left_input1>, [x1, #72] // @slothy:reads=[field_buffers]
    extr x<neon_left_digit2>, x<neon_left_input1>, x<neon_left_input0>, #58
    and x<neon_left_digit2>, x<neon_left_digit2>, #0x1fffffff
    ubfx x<neon_left_digit3>, x<neon_left_input1>, #23, #29
    orr x<packed>, x<neon_left_digit0>, x<neon_left_digit1>, lsl #32
    fmov d<neon_left0>, x<packed>
    orr x<packed>, x<neon_left_digit2>, x<neon_left_digit3>, lsl #32
    ins v<neon_left0>.d[1], x<packed>
    ldr x<neon_left_input2>, [x1, #80] // @slothy:reads=[field_buffers]
    extr x<neon_left_digit0>, x<neon_left_input2>, x<neon_left_input1>, #52
    and x<neon_left_digit0>, x<neon_left_digit0>, #0x1fffffff
    ubfx x<neon_left_digit1>, x<neon_left_input2>, #17, #29
    ldr x<neon_left_input3>, [x1, #88] // @slothy:reads=[field_buffers]
    extr x<neon_left_digit2>, x<neon_left_input3>, x<neon_left_input2>, #46
    and x<neon_left_digit2>, x<neon_left_digit2>, #0x1fffffff
    ubfx x<neon_left_digit3>, x<neon_left_input3>, #11, #29
    orr x<packed>, x<neon_left_digit0>, x<neon_left_digit1>, lsl #32
    fmov d<neon_left1>, x<packed>
    orr x<packed>, x<neon_left_digit2>, x<neon_left_digit3>, lsl #32
    ins v<neon_left1>.d[1], x<packed>
    ldr x<neon_left_input4>, [x1, #96] // @slothy:reads=[field_buffers]
    extr x<neon_left_digit0>, x<neon_left_input4>, x<neon_left_input3>, #40
    and x<neon_left_digit0>, x<neon_left_digit0>, #0x1fffffff
    ubfx x<neon_left_digit1>, x<neon_left_input4>, #5, #29
    ubfx x<neon_left_digit2>, x<neon_left_input4>, #34, #29
    ldr x<neon_left_input5>, [x1, #104] // @slothy:reads=[field_buffers]
    extr x<neon_left_digit3>, x<neon_left_input5>, x<neon_left_input4>, #63
    and x<neon_left_digit3>, x<neon_left_digit3>, #0x1fffffff
    orr x<packed>, x<neon_left_digit0>, x<neon_left_digit1>, lsl #32
    fmov d<neon_left2>, x<packed>
    orr x<packed>, x<neon_left_digit2>, x<neon_left_digit3>, lsl #32
    ins v<neon_left2>.d[1], x<packed>
    ubfx x<neon_left_digit0>, x<neon_left_input5>, #28, #29
    ldr x<neon_left_input6>, [x1, #112] // @slothy:reads=[field_buffers]
    extr x<neon_left_digit1>, x<neon_left_input6>, x<neon_left_input5>, #57
    and x<neon_left_digit1>, x<neon_left_digit1>, #0x1fffffff
    ubfx x<neon_left_digit2>, x<neon_left_input6>, #22, #29
    ldr x<neon_left_input7>, [x1, #120] // @slothy:reads=[field_buffers]
    extr x<neon_left_digit3>, x<neon_left_input7>, x<neon_left_input6>, #51
    and x<neon_left_digit3>, x<neon_left_digit3>, #0x1fffffff
    orr x<packed>, x<neon_left_digit0>, x<neon_left_digit1>, lsl #32
    fmov d<neon_left3>, x<packed>
    orr x<packed>, x<neon_left_digit2>, x<neon_left_digit3>, lsl #32
    ins v<neon_left3>.d[1], x<packed>
    ubfx x<neon_left_digit0>, x<neon_left_input7>, #16, #21
    fmov d<neon_left4>, x<neon_left_digit0>
    mov x<packed>, #0
    ins v<neon_left4>.d[1], x<packed>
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
    str q<neon_sum0>, [sp, #400] // @slothy:writes=[scratch_word50,scratch_word51]
    ldr q<first_square>, [sp, #128] // @slothy:reads=[scratch_word16,scratch_word17]
    sub v<neon_sum0>.2d, v<first_square>.2d, v<neon_sum0>.2d
    umov x<even>, v<neon_sum0>.d[0]
    movz x<digit_bias>, #1
    add x<even>, x<even>, x<digit_bias>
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
    str q<neon_sum0>, [sp, #416] // @slothy:writes=[scratch_word52,scratch_word53]
    ldr q<first_square>, [sp, #144] // @slothy:reads=[scratch_word18,scratch_word19]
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
    str q<neon_sum0>, [sp, #432] // @slothy:writes=[scratch_word54,scratch_word55]
    ldr q<first_square>, [sp, #160] // @slothy:reads=[scratch_word20,scratch_word21]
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
    str q<neon_sum0>, [sp, #448] // @slothy:writes=[scratch_word56,scratch_word57]
    ldr q<first_square>, [sp, #176] // @slothy:reads=[scratch_word22,scratch_word23]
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
    str q<neon_sum0>, [sp, #464] // @slothy:writes=[scratch_word58,scratch_word59]
    ldr q<first_square>, [sp, #192] // @slothy:reads=[scratch_word24,scratch_word25]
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
    str q<neon_sum0>, [sp, #480] // @slothy:writes=[scratch_word60,scratch_word61]
    ldr q<first_square>, [sp, #208] // @slothy:reads=[scratch_word26,scratch_word27]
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
    str q<neon_sum0>, [sp, #496] // @slothy:writes=[scratch_word62,scratch_word63]
    ldr q<first_square>, [sp, #224] // @slothy:reads=[scratch_word28,scratch_word29]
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
    str q<neon_sum0>, [sp, #512] // @slothy:writes=[scratch_word64,scratch_word65]
    ldr q<first_square>, [sp, #240] // @slothy:reads=[scratch_word30,scratch_word31]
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
    str q<neon_sum0>, [sp, #528] // @slothy:writes=[scratch_word66,scratch_word67]
    ldr q<first_square>, [sp, #256] // @slothy:reads=[scratch_word32,scratch_word33]
    sub v<neon_sum0>.2d, v<first_square>.2d, v<neon_sum0>.2d
    umov x<even>, v<neon_sum0>.d[0]
    movz x<digit_bias>, #30720
    movk x<digit_bias>, #8173, lsl #16
    add x<even>, x<even>, x<digit_bias>
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    movz x<digit_bias>, #65535
    movk x<digit_bias>, #8191, lsl #16
    add x<odd>, x<odd>, x<digit_bias>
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
    str q<neon_sum0>, [sp, #544] // @slothy:writes=[scratch_word68,scratch_word69]
    ldr q<first_square>, [sp, #272] // @slothy:reads=[scratch_word34,scratch_word35]
    sub v<neon_sum0>.2d, v<first_square>.2d, v<neon_sum0>.2d
    umov x<even>, v<neon_sum0>.d[0]
    movz x<digit_bias>, #65535
    movk x<digit_bias>, #8191, lsl #16
    add x<even>, x<even>, x<digit_bias>
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    movz x<digit_bias>, #65535
    movk x<digit_bias>, #8191, lsl #16
    add x<odd>, x<odd>, x<digit_bias>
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
    str q<neon_sum0>, [sp, #560] // @slothy:writes=[scratch_word70,scratch_word71]
    ldr q<first_square>, [sp, #288] // @slothy:reads=[scratch_word36,scratch_word37]
    sub v<neon_sum0>.2d, v<first_square>.2d, v<neon_sum0>.2d
    umov x<even>, v<neon_sum0>.d[0]
    movz x<digit_bias>, #65535
    movk x<digit_bias>, #8191, lsl #16
    add x<even>, x<even>, x<digit_bias>
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    movz x<digit_bias>, #65535
    movk x<digit_bias>, #8191, lsl #16
    add x<odd>, x<odd>, x<digit_bias>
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
    str q<neon_sum0>, [sp, #576] // @slothy:writes=[scratch_word72,scratch_word73]
    ldr q<first_square>, [sp, #304] // @slothy:reads=[scratch_word38,scratch_word39]
    sub v<neon_sum0>.2d, v<first_square>.2d, v<neon_sum0>.2d
    umov x<even>, v<neon_sum0>.d[0]
    movz x<digit_bias>, #65535
    movk x<digit_bias>, #8191, lsl #16
    add x<even>, x<even>, x<digit_bias>
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    movz x<digit_bias>, #65535
    movk x<digit_bias>, #8191, lsl #16
    add x<odd>, x<odd>, x<digit_bias>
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
    str q<neon_sum0>, [sp, #592] // @slothy:writes=[scratch_word74,scratch_word75]
    ldr q<first_square>, [sp, #320] // @slothy:reads=[scratch_word40,scratch_word41]
    sub v<neon_sum0>.2d, v<first_square>.2d, v<neon_sum0>.2d
    umov x<even>, v<neon_sum0>.d[0]
    movz x<digit_bias>, #65535
    movk x<digit_bias>, #8191, lsl #16
    add x<even>, x<even>, x<digit_bias>
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    movz x<digit_bias>, #65535
    movk x<digit_bias>, #8191, lsl #16
    add x<odd>, x<odd>, x<digit_bias>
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
    str q<neon_sum0>, [sp, #608] // @slothy:writes=[scratch_word76,scratch_word77]
    ldr q<first_square>, [sp, #336] // @slothy:reads=[scratch_word42,scratch_word43]
    sub v<neon_sum0>.2d, v<first_square>.2d, v<neon_sum0>.2d
    umov x<even>, v<neon_sum0>.d[0]
    movz x<digit_bias>, #65535
    movk x<digit_bias>, #8191, lsl #16
    add x<even>, x<even>, x<digit_bias>
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    movz x<digit_bias>, #65535
    movk x<digit_bias>, #8191, lsl #16
    add x<odd>, x<odd>, x<digit_bias>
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
    str q<neon_sum0>, [sp, #624] // @slothy:writes=[scratch_word78,scratch_word79]
    ldr q<first_square>, [sp, #352] // @slothy:reads=[scratch_word44,scratch_word45]
    sub v<neon_sum0>.2d, v<first_square>.2d, v<neon_sum0>.2d
    umov x<even>, v<neon_sum0>.d[0]
    movz x<digit_bias>, #65535
    movk x<digit_bias>, #8191, lsl #16
    add x<even>, x<even>, x<digit_bias>
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    movz x<digit_bias>, #65535
    movk x<digit_bias>, #8191, lsl #16
    add x<odd>, x<odd>, x<digit_bias>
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
    str q<neon_sum0>, [sp, #640] // @slothy:writes=[scratch_word80,scratch_word81]
    ldr q<first_square>, [sp, #368] // @slothy:reads=[scratch_word46,scratch_word47]
    sub v<neon_sum0>.2d, v<first_square>.2d, v<neon_sum0>.2d
    umov x<even>, v<neon_sum0>.d[0]
    movz x<digit_bias>, #65535
    movk x<digit_bias>, #8191, lsl #16
    add x<even>, x<even>, x<digit_bias>
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    movz x<digit_bias>, #65535
    movk x<digit_bias>, #8191, lsl #16
    add x<odd>, x<odd>, x<digit_bias>
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #38
    str x<partial>, [sp, #104] // @slothy:writes=[scratch_word13]
    lsr x<partial>, x<chunk>, #26
    ushl v<diagonal>.4s, v<neon_left4>.4s, v<diag_shift>.4s
    umull v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left4>.s[0]
    str q<neon_sum0>, [sp, #656] // @slothy:writes=[scratch_word82,scratch_word83]
    ldr q<first_square>, [sp, #384] // @slothy:reads=[scratch_word48,scratch_word49]
    sub v<neon_sum0>.2d, v<first_square>.2d, v<neon_sum0>.2d
    umov x<even>, v<neon_sum0>.d[0]
    movz x<digit_bias>, #65535
    movk x<digit_bias>, #55823, lsl #16
    movk x<digit_bias>, #85, lsl #32
    add x<even>, x<even>, x<digit_bias>
    add x<even>, x<even>, x<carry>
    orr x<partial>, x<partial>, x<even>, lsl #32
    str x<partial>, [sp, #112] // @slothy:writes=[scratch_word14]
    lsr x<partial>, x<even>, #32
    str x<partial>, [sp, #120] // @slothy:writes=[scratch_word15]
slothy_zone1_end:

// Add the top-digit bias and low halves of M times D.
slothy_zone2_begin:
    movz x<factor>, #17408, lsl #16
    movk x<factor>, #9, lsl #32
    ldr x<low>, [sp, #0] // @slothy:reads=[scratch_word0]
    ldr x<top>, [sp, #56] // @slothy:reads=[scratch_word7]
    mul x<correction>, x<low>, x<factor>
    adds x<top>, x<top>, x<correction>
    str x<top>, [sp, #56] // @slothy:writes=[scratch_word7]
    ldr x<digit>, [sp, #8] // @slothy:reads=[scratch_word1]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #64] // @slothy:reads=[scratch_word8]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #64] // @slothy:writes=[scratch_word8]
    ldr x<digit>, [sp, #16] // @slothy:reads=[scratch_word2]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #72] // @slothy:reads=[scratch_word9]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #72] // @slothy:writes=[scratch_word9]
    ldr x<digit>, [sp, #24] // @slothy:reads=[scratch_word3]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #80] // @slothy:reads=[scratch_word10]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #80] // @slothy:writes=[scratch_word10]
    ldr x<digit>, [sp, #32] // @slothy:reads=[scratch_word4]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #88] // @slothy:reads=[scratch_word11]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #88] // @slothy:writes=[scratch_word11]
    ldr x<digit>, [sp, #40] // @slothy:reads=[scratch_word5]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #96] // @slothy:writes=[scratch_word12]
    ldr x<digit>, [sp, #48] // @slothy:reads=[scratch_word6]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #104] // @slothy:writes=[scratch_word13]
    ldr x<digit>, [sp, #56] // @slothy:reads=[scratch_word7]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
slothy_zone2_end:

// Add the high halves of M times D.
slothy_zone3_begin:
    movz x<factor>, #17408, lsl #16
    movk x<factor>, #9, lsl #32
    ldr x<digit>, [sp, #0] // @slothy:reads=[scratch_word0]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #64] // @slothy:reads=[scratch_word8]
    adds x<word>, x<word>, x<hi>
    str x<word>, [sp, #64] // @slothy:writes=[scratch_word8]
    ldr x<digit>, [sp, #8] // @slothy:reads=[scratch_word1]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #72] // @slothy:reads=[scratch_word9]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #72] // @slothy:writes=[scratch_word9]
    ldr x<digit>, [sp, #16] // @slothy:reads=[scratch_word2]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #80] // @slothy:reads=[scratch_word10]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #80] // @slothy:writes=[scratch_word10]
    ldr x<digit>, [sp, #24] // @slothy:reads=[scratch_word3]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #88] // @slothy:reads=[scratch_word11]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #88] // @slothy:writes=[scratch_word11]
    ldr x<digit>, [sp, #32] // @slothy:reads=[scratch_word4]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #96] // @slothy:writes=[scratch_word12]
    ldr x<digit>, [sp, #40] // @slothy:reads=[scratch_word5]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #104] // @slothy:writes=[scratch_word13]
    ldr x<digit>, [sp, #48] // @slothy:reads=[scratch_word6]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
    ldr x<digit>, [sp, #56] // @slothy:reads=[scratch_word7]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adc x<word>, x<word>, x<hi>
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
slothy_zone3_end:

// Subtract p exactly when the REDC result is at least p.
slothy_zone4_begin:
    ldr x<all_ones>, [sp, #64] // @slothy:reads=[scratch_word8]
    ldr x<word>, [sp, #72] // @slothy:reads=[scratch_word9]
    and x<all_ones>, x<all_ones>, x<word>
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
    movz x<d_const>, #17408, lsl #16
    movk x<d_const>, #9, lsl #32
    adds x<discard>, x<all_ones>, #1
    ldr x<top>, [sp, #120] // @slothy:reads=[scratch_word15]
    adc x<biased>, x<top>, xzr
    subs x<corrected>, x<biased>, x<d_const>
    csel x<result_top>, x<corrected>, x<top>, cs
    ldr x<word>, [sp, #64] // @slothy:reads=[scratch_word8]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #672] // @slothy:writes=[scratch_word84]
    ldr x<word>, [sp, #72] // @slothy:reads=[scratch_word9]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #680] // @slothy:writes=[scratch_word85]
    ldr x<word>, [sp, #80] // @slothy:reads=[scratch_word10]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #688] // @slothy:writes=[scratch_word86]
    ldr x<word>, [sp, #88] // @slothy:reads=[scratch_word11]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #696] // @slothy:writes=[scratch_word87]
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #704] // @slothy:writes=[scratch_word88]
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #712] // @slothy:writes=[scratch_word89]
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #720] // @slothy:writes=[scratch_word90]
    str x<result_top>, [sp, #728] // @slothy:writes=[scratch_word91]
slothy_zone4_end:

// Square the uncarried input sum and cancel the two individual squares.
slothy_zone5_begin:
    ldr x<neon_left_input0>, [x1, #0] // @slothy:reads=[field_buffers]
    ubfx x<neon_left_digit0>, x<neon_left_input0>, #0, #29
    ubfx x<neon_left_digit1>, x<neon_left_input0>, #29, #29
    ldr x<neon_left_input1>, [x1, #8] // @slothy:reads=[field_buffers]
    extr x<neon_left_digit2>, x<neon_left_input1>, x<neon_left_input0>, #58
    and x<neon_left_digit2>, x<neon_left_digit2>, #0x1fffffff
    ubfx x<neon_left_digit3>, x<neon_left_input1>, #23, #29
    orr x<packed>, x<neon_left_digit0>, x<neon_left_digit1>, lsl #32
    fmov d<neon_left0>, x<packed>
    orr x<packed>, x<neon_left_digit2>, x<neon_left_digit3>, lsl #32
    ins v<neon_left0>.d[1], x<packed>
    ldr x<neon_left_input2>, [x1, #16] // @slothy:reads=[field_buffers]
    extr x<neon_left_digit0>, x<neon_left_input2>, x<neon_left_input1>, #52
    and x<neon_left_digit0>, x<neon_left_digit0>, #0x1fffffff
    ubfx x<neon_left_digit1>, x<neon_left_input2>, #17, #29
    ldr x<neon_left_input3>, [x1, #24] // @slothy:reads=[field_buffers]
    extr x<neon_left_digit2>, x<neon_left_input3>, x<neon_left_input2>, #46
    and x<neon_left_digit2>, x<neon_left_digit2>, #0x1fffffff
    ubfx x<neon_left_digit3>, x<neon_left_input3>, #11, #29
    orr x<packed>, x<neon_left_digit0>, x<neon_left_digit1>, lsl #32
    fmov d<neon_left1>, x<packed>
    orr x<packed>, x<neon_left_digit2>, x<neon_left_digit3>, lsl #32
    ins v<neon_left1>.d[1], x<packed>
    ldr x<neon_left_input4>, [x1, #32] // @slothy:reads=[field_buffers]
    extr x<neon_left_digit0>, x<neon_left_input4>, x<neon_left_input3>, #40
    and x<neon_left_digit0>, x<neon_left_digit0>, #0x1fffffff
    ubfx x<neon_left_digit1>, x<neon_left_input4>, #5, #29
    ubfx x<neon_left_digit2>, x<neon_left_input4>, #34, #29
    ldr x<neon_left_input5>, [x1, #40] // @slothy:reads=[field_buffers]
    extr x<neon_left_digit3>, x<neon_left_input5>, x<neon_left_input4>, #63
    and x<neon_left_digit3>, x<neon_left_digit3>, #0x1fffffff
    orr x<packed>, x<neon_left_digit0>, x<neon_left_digit1>, lsl #32
    fmov d<neon_left2>, x<packed>
    orr x<packed>, x<neon_left_digit2>, x<neon_left_digit3>, lsl #32
    ins v<neon_left2>.d[1], x<packed>
    ubfx x<neon_left_digit0>, x<neon_left_input5>, #28, #29
    ldr x<neon_left_input6>, [x1, #48] // @slothy:reads=[field_buffers]
    extr x<neon_left_digit1>, x<neon_left_input6>, x<neon_left_input5>, #57
    and x<neon_left_digit1>, x<neon_left_digit1>, #0x1fffffff
    ubfx x<neon_left_digit2>, x<neon_left_input6>, #22, #29
    ldr x<neon_left_input7>, [x1, #56] // @slothy:reads=[field_buffers]
    extr x<neon_left_digit3>, x<neon_left_input7>, x<neon_left_input6>, #51
    and x<neon_left_digit3>, x<neon_left_digit3>, #0x1fffffff
    orr x<packed>, x<neon_left_digit0>, x<neon_left_digit1>, lsl #32
    fmov d<neon_left3>, x<packed>
    orr x<packed>, x<neon_left_digit2>, x<neon_left_digit3>, lsl #32
    ins v<neon_left3>.d[1], x<packed>
    ubfx x<neon_left_digit0>, x<neon_left_input7>, #16, #21
    fmov d<neon_left4>, x<neon_left_digit0>
    mov x<packed>, #0
    ins v<neon_left4>.d[1], x<packed>
    ldr x<neon_extra_input0>, [x1, #64] // @slothy:reads=[field_buffers]
    ubfx x<neon_extra_digit0>, x<neon_extra_input0>, #0, #29
    ubfx x<neon_extra_digit1>, x<neon_extra_input0>, #29, #29
    ldr x<neon_extra_input1>, [x1, #72] // @slothy:reads=[field_buffers]
    extr x<neon_extra_digit2>, x<neon_extra_input1>, x<neon_extra_input0>, #58
    and x<neon_extra_digit2>, x<neon_extra_digit2>, #0x1fffffff
    ubfx x<neon_extra_digit3>, x<neon_extra_input1>, #23, #29
    orr x<packed>, x<neon_extra_digit0>, x<neon_extra_digit1>, lsl #32
    fmov d<neon_extra0>, x<packed>
    orr x<packed>, x<neon_extra_digit2>, x<neon_extra_digit3>, lsl #32
    ins v<neon_extra0>.d[1], x<packed>
    ldr x<neon_extra_input2>, [x1, #80] // @slothy:reads=[field_buffers]
    extr x<neon_extra_digit0>, x<neon_extra_input2>, x<neon_extra_input1>, #52
    and x<neon_extra_digit0>, x<neon_extra_digit0>, #0x1fffffff
    ubfx x<neon_extra_digit1>, x<neon_extra_input2>, #17, #29
    ldr x<neon_extra_input3>, [x1, #88] // @slothy:reads=[field_buffers]
    extr x<neon_extra_digit2>, x<neon_extra_input3>, x<neon_extra_input2>, #46
    and x<neon_extra_digit2>, x<neon_extra_digit2>, #0x1fffffff
    ubfx x<neon_extra_digit3>, x<neon_extra_input3>, #11, #29
    orr x<packed>, x<neon_extra_digit0>, x<neon_extra_digit1>, lsl #32
    fmov d<neon_extra1>, x<packed>
    orr x<packed>, x<neon_extra_digit2>, x<neon_extra_digit3>, lsl #32
    ins v<neon_extra1>.d[1], x<packed>
    ldr x<neon_extra_input4>, [x1, #96] // @slothy:reads=[field_buffers]
    extr x<neon_extra_digit0>, x<neon_extra_input4>, x<neon_extra_input3>, #40
    and x<neon_extra_digit0>, x<neon_extra_digit0>, #0x1fffffff
    ubfx x<neon_extra_digit1>, x<neon_extra_input4>, #5, #29
    ubfx x<neon_extra_digit2>, x<neon_extra_input4>, #34, #29
    ldr x<neon_extra_input5>, [x1, #104] // @slothy:reads=[field_buffers]
    extr x<neon_extra_digit3>, x<neon_extra_input5>, x<neon_extra_input4>, #63
    and x<neon_extra_digit3>, x<neon_extra_digit3>, #0x1fffffff
    orr x<packed>, x<neon_extra_digit0>, x<neon_extra_digit1>, lsl #32
    fmov d<neon_extra2>, x<packed>
    orr x<packed>, x<neon_extra_digit2>, x<neon_extra_digit3>, lsl #32
    ins v<neon_extra2>.d[1], x<packed>
    ubfx x<neon_extra_digit0>, x<neon_extra_input5>, #28, #29
    ldr x<neon_extra_input6>, [x1, #112] // @slothy:reads=[field_buffers]
    extr x<neon_extra_digit1>, x<neon_extra_input6>, x<neon_extra_input5>, #57
    and x<neon_extra_digit1>, x<neon_extra_digit1>, #0x1fffffff
    ubfx x<neon_extra_digit2>, x<neon_extra_input6>, #22, #29
    ldr x<neon_extra_input7>, [x1, #120] // @slothy:reads=[field_buffers]
    extr x<neon_extra_digit3>, x<neon_extra_input7>, x<neon_extra_input6>, #51
    and x<neon_extra_digit3>, x<neon_extra_digit3>, #0x1fffffff
    orr x<packed>, x<neon_extra_digit0>, x<neon_extra_digit1>, lsl #32
    fmov d<neon_extra3>, x<packed>
    orr x<packed>, x<neon_extra_digit2>, x<neon_extra_digit3>, lsl #32
    ins v<neon_extra3>.d[1], x<packed>
    ubfx x<neon_extra_digit0>, x<neon_extra_input7>, #16, #21
    fmov d<neon_extra4>, x<neon_extra_digit0>
    mov x<packed>, #0
    ins v<neon_extra4>.d[1], x<packed>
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
    ldr q<first_square>, [sp, #128] // @slothy:reads=[scratch_word16,scratch_word17]
    ldr q<second_square>, [sp, #400] // @slothy:reads=[scratch_word50,scratch_word51]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<first_square>.2d
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<second_square>.2d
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
    ldr q<first_square>, [sp, #144] // @slothy:reads=[scratch_word18,scratch_word19]
    ldr q<second_square>, [sp, #416] // @slothy:reads=[scratch_word52,scratch_word53]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<first_square>.2d
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<second_square>.2d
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
    ldr q<first_square>, [sp, #160] // @slothy:reads=[scratch_word20,scratch_word21]
    ldr q<second_square>, [sp, #432] // @slothy:reads=[scratch_word54,scratch_word55]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<first_square>.2d
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<second_square>.2d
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
    ldr q<first_square>, [sp, #176] // @slothy:reads=[scratch_word22,scratch_word23]
    ldr q<second_square>, [sp, #448] // @slothy:reads=[scratch_word56,scratch_word57]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<first_square>.2d
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<second_square>.2d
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
    ldr q<first_square>, [sp, #192] // @slothy:reads=[scratch_word24,scratch_word25]
    ldr q<second_square>, [sp, #464] // @slothy:reads=[scratch_word58,scratch_word59]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<first_square>.2d
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<second_square>.2d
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
    ldr q<first_square>, [sp, #208] // @slothy:reads=[scratch_word26,scratch_word27]
    ldr q<second_square>, [sp, #480] // @slothy:reads=[scratch_word60,scratch_word61]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<first_square>.2d
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<second_square>.2d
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
    ldr q<first_square>, [sp, #224] // @slothy:reads=[scratch_word28,scratch_word29]
    ldr q<second_square>, [sp, #496] // @slothy:reads=[scratch_word62,scratch_word63]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<first_square>.2d
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<second_square>.2d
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
    ldr q<first_square>, [sp, #240] // @slothy:reads=[scratch_word30,scratch_word31]
    ldr q<second_square>, [sp, #512] // @slothy:reads=[scratch_word64,scratch_word65]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<first_square>.2d
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<second_square>.2d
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
    ldr q<first_square>, [sp, #256] // @slothy:reads=[scratch_word32,scratch_word33]
    ldr q<second_square>, [sp, #528] // @slothy:reads=[scratch_word66,scratch_word67]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<first_square>.2d
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<second_square>.2d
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
    ldr q<first_square>, [sp, #272] // @slothy:reads=[scratch_word34,scratch_word35]
    ldr q<second_square>, [sp, #544] // @slothy:reads=[scratch_word68,scratch_word69]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<first_square>.2d
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<second_square>.2d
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
    ldr q<first_square>, [sp, #288] // @slothy:reads=[scratch_word36,scratch_word37]
    ldr q<second_square>, [sp, #560] // @slothy:reads=[scratch_word70,scratch_word71]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<first_square>.2d
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<second_square>.2d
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
    ldr q<first_square>, [sp, #304] // @slothy:reads=[scratch_word38,scratch_word39]
    ldr q<second_square>, [sp, #576] // @slothy:reads=[scratch_word72,scratch_word73]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<first_square>.2d
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<second_square>.2d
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
    ldr q<first_square>, [sp, #320] // @slothy:reads=[scratch_word40,scratch_word41]
    ldr q<second_square>, [sp, #592] // @slothy:reads=[scratch_word74,scratch_word75]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<first_square>.2d
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<second_square>.2d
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
    ldr q<first_square>, [sp, #336] // @slothy:reads=[scratch_word42,scratch_word43]
    ldr q<second_square>, [sp, #608] // @slothy:reads=[scratch_word76,scratch_word77]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<first_square>.2d
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<second_square>.2d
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
    ldr q<first_square>, [sp, #352] // @slothy:reads=[scratch_word44,scratch_word45]
    ldr q<second_square>, [sp, #624] // @slothy:reads=[scratch_word78,scratch_word79]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<first_square>.2d
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<second_square>.2d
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
    ldr q<first_square>, [sp, #368] // @slothy:reads=[scratch_word46,scratch_word47]
    ldr q<second_square>, [sp, #640] // @slothy:reads=[scratch_word80,scratch_word81]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<first_square>.2d
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<second_square>.2d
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
    ldr q<first_square>, [sp, #384] // @slothy:reads=[scratch_word48,scratch_word49]
    ldr q<second_square>, [sp, #656] // @slothy:reads=[scratch_word82,scratch_word83]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<first_square>.2d
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<second_square>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    orr x<partial>, x<partial>, x<even>, lsl #32
    str x<partial>, [sp, #112] // @slothy:writes=[scratch_word14]
    lsr x<partial>, x<even>, #32
    str x<partial>, [sp, #120] // @slothy:writes=[scratch_word15]
slothy_zone5_end:

// Add the top-digit bias and low halves of M times D.
slothy_zone6_begin:
    movz x<factor>, #17408, lsl #16
    movk x<factor>, #9, lsl #32
    ldr x<low>, [sp, #0] // @slothy:reads=[scratch_word0]
    ldr x<top>, [sp, #56] // @slothy:reads=[scratch_word7]
    mul x<correction>, x<low>, x<factor>
    adds x<top>, x<top>, x<correction>
    str x<top>, [sp, #56] // @slothy:writes=[scratch_word7]
    ldr x<digit>, [sp, #8] // @slothy:reads=[scratch_word1]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #64] // @slothy:reads=[scratch_word8]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #64] // @slothy:writes=[scratch_word8]
    ldr x<digit>, [sp, #16] // @slothy:reads=[scratch_word2]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #72] // @slothy:reads=[scratch_word9]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #72] // @slothy:writes=[scratch_word9]
    ldr x<digit>, [sp, #24] // @slothy:reads=[scratch_word3]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #80] // @slothy:reads=[scratch_word10]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #80] // @slothy:writes=[scratch_word10]
    ldr x<digit>, [sp, #32] // @slothy:reads=[scratch_word4]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #88] // @slothy:reads=[scratch_word11]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #88] // @slothy:writes=[scratch_word11]
    ldr x<digit>, [sp, #40] // @slothy:reads=[scratch_word5]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #96] // @slothy:writes=[scratch_word12]
    ldr x<digit>, [sp, #48] // @slothy:reads=[scratch_word6]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #104] // @slothy:writes=[scratch_word13]
    ldr x<digit>, [sp, #56] // @slothy:reads=[scratch_word7]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
slothy_zone6_end:

// Add the high halves of M times D.
slothy_zone7_begin:
    movz x<factor>, #17408, lsl #16
    movk x<factor>, #9, lsl #32
    ldr x<digit>, [sp, #0] // @slothy:reads=[scratch_word0]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #64] // @slothy:reads=[scratch_word8]
    adds x<word>, x<word>, x<hi>
    str x<word>, [sp, #64] // @slothy:writes=[scratch_word8]
    ldr x<digit>, [sp, #8] // @slothy:reads=[scratch_word1]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #72] // @slothy:reads=[scratch_word9]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #72] // @slothy:writes=[scratch_word9]
    ldr x<digit>, [sp, #16] // @slothy:reads=[scratch_word2]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #80] // @slothy:reads=[scratch_word10]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #80] // @slothy:writes=[scratch_word10]
    ldr x<digit>, [sp, #24] // @slothy:reads=[scratch_word3]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #88] // @slothy:reads=[scratch_word11]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #88] // @slothy:writes=[scratch_word11]
    ldr x<digit>, [sp, #32] // @slothy:reads=[scratch_word4]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #96] // @slothy:writes=[scratch_word12]
    ldr x<digit>, [sp, #40] // @slothy:reads=[scratch_word5]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #104] // @slothy:writes=[scratch_word13]
    ldr x<digit>, [sp, #48] // @slothy:reads=[scratch_word6]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
    ldr x<digit>, [sp, #56] // @slothy:reads=[scratch_word7]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adc x<word>, x<word>, x<hi>
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
slothy_zone7_end:

// Subtract p exactly when the REDC result is at least p.
slothy_zone8_begin:
    ldr x<all_ones>, [sp, #64] // @slothy:reads=[scratch_word8]
    ldr x<word>, [sp, #72] // @slothy:reads=[scratch_word9]
    and x<all_ones>, x<all_ones>, x<word>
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
    movz x<d_const>, #17408, lsl #16
    movk x<d_const>, #9, lsl #32
    adds x<discard>, x<all_ones>, #1
    ldr x<top>, [sp, #120] // @slothy:reads=[scratch_word15]
    adc x<biased>, x<top>, xzr
    subs x<corrected>, x<biased>, x<d_const>
    csel x<result_top>, x<corrected>, x<top>, cs
    ldr x<word>, [sp, #64] // @slothy:reads=[scratch_word8]
    adcs x<word>, x<word>, xzr
    str x<word>, [x0, #64] // @slothy:writes=[field_buffers]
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
    adc x<word>, x<word>, xzr
    str x<word>, [x0, #112] // @slothy:writes=[field_buffers]
    str x<result_top>, [x0, #120] // @slothy:writes=[field_buffers]
slothy_zone8_end:

// Store the saved real result.
slothy_zone9_begin:
    ldr x<word>, [sp, #672] // @slothy:reads=[scratch_word84]
    str x<word>, [x0, #0] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #680] // @slothy:reads=[scratch_word85]
    str x<word>, [x0, #8] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #688] // @slothy:reads=[scratch_word86]
    str x<word>, [x0, #16] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #696] // @slothy:reads=[scratch_word87]
    str x<word>, [x0, #24] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #704] // @slothy:reads=[scratch_word88]
    str x<word>, [x0, #32] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #712] // @slothy:reads=[scratch_word89]
    str x<word>, [x0, #40] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #720] // @slothy:reads=[scratch_word90]
    str x<word>, [x0, #48] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #728] // @slothy:reads=[scratch_word91]
    str x<word>, [x0, #56] // @slothy:writes=[field_buffers]
slothy_zone9_end:

    add sp, sp, #736
    ret
.size fe593t2p474m1_xp2a1_montsqr, .-fe593t2p474m1_xp2a1_montsqr
.section .note.GNU-stack,"",%progbits
