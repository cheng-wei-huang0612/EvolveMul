// @id: gf_sat64_41t2p758m1_fp2_montsqr__2
// @tags: sat64, fp2, montsqr, ucano-ucano, fixed-scratch, neon, fmov-pack
// @parent: gf_sat64_41t2p758m1_fp2_montsqr__1
// @sat64-recipe: neon-three-squares
// @note: Square Fp2 using a signed difference of uncarried real squares.
// @sat64-frame: 1152
// @region-live-gprs: x3, x4

// ABI: x0 = out, x1 = a. Each buffer holds 24 little-endian words.
// Coefficients are canonical modulo 41*2^758-1.
// R is 2^768. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe41t2p758m1_xp2a1_montsqr
.type fe41t2p758m1_xp2a1_montsqr, %function
fe41t2p758m1_xp2a1_montsqr:
    sub sp, sp, #1152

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
    ubfx x<neon_left_digit0>, x<neon_left_input7>, #16, #29
    ldr x<neon_left_input8>, [x1, #64] // @slothy:reads=[field_buffers]
    extr x<neon_left_digit1>, x<neon_left_input8>, x<neon_left_input7>, #45
    and x<neon_left_digit1>, x<neon_left_digit1>, #0x1fffffff
    ubfx x<neon_left_digit2>, x<neon_left_input8>, #10, #29
    ldr x<neon_left_input9>, [x1, #72] // @slothy:reads=[field_buffers]
    extr x<neon_left_digit3>, x<neon_left_input9>, x<neon_left_input8>, #39
    and x<neon_left_digit3>, x<neon_left_digit3>, #0x1fffffff
    orr x<packed>, x<neon_left_digit0>, x<neon_left_digit1>, lsl #32
    fmov d<neon_left4>, x<packed>
    orr x<packed>, x<neon_left_digit2>, x<neon_left_digit3>, lsl #32
    ins v<neon_left4>.d[1], x<packed>
    ubfx x<neon_left_digit0>, x<neon_left_input9>, #4, #29
    ubfx x<neon_left_digit1>, x<neon_left_input9>, #33, #29
    ldr x<neon_left_input10>, [x1, #80] // @slothy:reads=[field_buffers]
    extr x<neon_left_digit2>, x<neon_left_input10>, x<neon_left_input9>, #62
    and x<neon_left_digit2>, x<neon_left_digit2>, #0x1fffffff
    ubfx x<neon_left_digit3>, x<neon_left_input10>, #27, #29
    orr x<packed>, x<neon_left_digit0>, x<neon_left_digit1>, lsl #32
    fmov d<neon_left5>, x<packed>
    orr x<packed>, x<neon_left_digit2>, x<neon_left_digit3>, lsl #32
    ins v<neon_left5>.d[1], x<packed>
    ldr x<neon_left_input11>, [x1, #88] // @slothy:reads=[field_buffers]
    extr x<neon_left_digit0>, x<neon_left_input11>, x<neon_left_input10>, #56
    and x<neon_left_digit0>, x<neon_left_digit0>, #0x1fffffff
    ubfx x<neon_left_digit1>, x<neon_left_input11>, #21, #29
    ubfx x<neon_left_digit2>, x<neon_left_input11>, #50, #11
    orr x<packed>, x<neon_left_digit0>, x<neon_left_digit1>, lsl #32
    fmov d<neon_left6>, x<packed>
    ins v<neon_left6>.d[1], x<neon_left_digit2>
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
slothy_zone0_end:

// Carry the two input squares' difference, lifted by p squared.
slothy_zone1_begin:
    ldr x<neon_left_input0>, [x1, #96] // @slothy:reads=[field_buffers]
    ubfx x<neon_left_digit0>, x<neon_left_input0>, #0, #29
    ubfx x<neon_left_digit1>, x<neon_left_input0>, #29, #29
    ldr x<neon_left_input1>, [x1, #104] // @slothy:reads=[field_buffers]
    extr x<neon_left_digit2>, x<neon_left_input1>, x<neon_left_input0>, #58
    and x<neon_left_digit2>, x<neon_left_digit2>, #0x1fffffff
    ubfx x<neon_left_digit3>, x<neon_left_input1>, #23, #29
    orr x<packed>, x<neon_left_digit0>, x<neon_left_digit1>, lsl #32
    fmov d<neon_left0>, x<packed>
    orr x<packed>, x<neon_left_digit2>, x<neon_left_digit3>, lsl #32
    ins v<neon_left0>.d[1], x<packed>
    ldr x<neon_left_input2>, [x1, #112] // @slothy:reads=[field_buffers]
    extr x<neon_left_digit0>, x<neon_left_input2>, x<neon_left_input1>, #52
    and x<neon_left_digit0>, x<neon_left_digit0>, #0x1fffffff
    ubfx x<neon_left_digit1>, x<neon_left_input2>, #17, #29
    ldr x<neon_left_input3>, [x1, #120] // @slothy:reads=[field_buffers]
    extr x<neon_left_digit2>, x<neon_left_input3>, x<neon_left_input2>, #46
    and x<neon_left_digit2>, x<neon_left_digit2>, #0x1fffffff
    ubfx x<neon_left_digit3>, x<neon_left_input3>, #11, #29
    orr x<packed>, x<neon_left_digit0>, x<neon_left_digit1>, lsl #32
    fmov d<neon_left1>, x<packed>
    orr x<packed>, x<neon_left_digit2>, x<neon_left_digit3>, lsl #32
    ins v<neon_left1>.d[1], x<packed>
    ldr x<neon_left_input4>, [x1, #128] // @slothy:reads=[field_buffers]
    extr x<neon_left_digit0>, x<neon_left_input4>, x<neon_left_input3>, #40
    and x<neon_left_digit0>, x<neon_left_digit0>, #0x1fffffff
    ubfx x<neon_left_digit1>, x<neon_left_input4>, #5, #29
    ubfx x<neon_left_digit2>, x<neon_left_input4>, #34, #29
    ldr x<neon_left_input5>, [x1, #136] // @slothy:reads=[field_buffers]
    extr x<neon_left_digit3>, x<neon_left_input5>, x<neon_left_input4>, #63
    and x<neon_left_digit3>, x<neon_left_digit3>, #0x1fffffff
    orr x<packed>, x<neon_left_digit0>, x<neon_left_digit1>, lsl #32
    fmov d<neon_left2>, x<packed>
    orr x<packed>, x<neon_left_digit2>, x<neon_left_digit3>, lsl #32
    ins v<neon_left2>.d[1], x<packed>
    ubfx x<neon_left_digit0>, x<neon_left_input5>, #28, #29
    ldr x<neon_left_input6>, [x1, #144] // @slothy:reads=[field_buffers]
    extr x<neon_left_digit1>, x<neon_left_input6>, x<neon_left_input5>, #57
    and x<neon_left_digit1>, x<neon_left_digit1>, #0x1fffffff
    ubfx x<neon_left_digit2>, x<neon_left_input6>, #22, #29
    ldr x<neon_left_input7>, [x1, #152] // @slothy:reads=[field_buffers]
    extr x<neon_left_digit3>, x<neon_left_input7>, x<neon_left_input6>, #51
    and x<neon_left_digit3>, x<neon_left_digit3>, #0x1fffffff
    orr x<packed>, x<neon_left_digit0>, x<neon_left_digit1>, lsl #32
    fmov d<neon_left3>, x<packed>
    orr x<packed>, x<neon_left_digit2>, x<neon_left_digit3>, lsl #32
    ins v<neon_left3>.d[1], x<packed>
    ubfx x<neon_left_digit0>, x<neon_left_input7>, #16, #29
    ldr x<neon_left_input8>, [x1, #160] // @slothy:reads=[field_buffers]
    extr x<neon_left_digit1>, x<neon_left_input8>, x<neon_left_input7>, #45
    and x<neon_left_digit1>, x<neon_left_digit1>, #0x1fffffff
    ubfx x<neon_left_digit2>, x<neon_left_input8>, #10, #29
    ldr x<neon_left_input9>, [x1, #168] // @slothy:reads=[field_buffers]
    extr x<neon_left_digit3>, x<neon_left_input9>, x<neon_left_input8>, #39
    and x<neon_left_digit3>, x<neon_left_digit3>, #0x1fffffff
    orr x<packed>, x<neon_left_digit0>, x<neon_left_digit1>, lsl #32
    fmov d<neon_left4>, x<packed>
    orr x<packed>, x<neon_left_digit2>, x<neon_left_digit3>, lsl #32
    ins v<neon_left4>.d[1], x<packed>
    ubfx x<neon_left_digit0>, x<neon_left_input9>, #4, #29
    ubfx x<neon_left_digit1>, x<neon_left_input9>, #33, #29
    ldr x<neon_left_input10>, [x1, #176] // @slothy:reads=[field_buffers]
    extr x<neon_left_digit2>, x<neon_left_input10>, x<neon_left_input9>, #62
    and x<neon_left_digit2>, x<neon_left_digit2>, #0x1fffffff
    ubfx x<neon_left_digit3>, x<neon_left_input10>, #27, #29
    orr x<packed>, x<neon_left_digit0>, x<neon_left_digit1>, lsl #32
    fmov d<neon_left5>, x<packed>
    orr x<packed>, x<neon_left_digit2>, x<neon_left_digit3>, lsl #32
    ins v<neon_left5>.d[1], x<packed>
    ldr x<neon_left_input11>, [x1, #184] // @slothy:reads=[field_buffers]
    extr x<neon_left_digit0>, x<neon_left_input11>, x<neon_left_input10>, #56
    and x<neon_left_digit0>, x<neon_left_digit0>, #0x1fffffff
    ubfx x<neon_left_digit1>, x<neon_left_input11>, #21, #29
    ubfx x<neon_left_digit2>, x<neon_left_input11>, #50, #11
    orr x<packed>, x<neon_left_digit0>, x<neon_left_digit1>, lsl #32
    fmov d<neon_left6>, x<packed>
    ins v<neon_left6>.d[1], x<neon_left_digit2>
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
    umull v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left0>.s[0]
    str q<neon_sum0>, [sp, #624] // @slothy:writes=[scratch_word78,scratch_word79]
    ldr q<first_square>, [sp, #192] // @slothy:reads=[scratch_word24,scratch_word25]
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
    str q<neon_sum0>, [sp, #640] // @slothy:writes=[scratch_word80,scratch_word81]
    ldr q<first_square>, [sp, #208] // @slothy:reads=[scratch_word26,scratch_word27]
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
    str q<neon_sum0>, [sp, #656] // @slothy:writes=[scratch_word82,scratch_word83]
    ldr q<first_square>, [sp, #224] // @slothy:reads=[scratch_word28,scratch_word29]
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
    str q<neon_sum0>, [sp, #672] // @slothy:writes=[scratch_word84,scratch_word85]
    ldr q<first_square>, [sp, #240] // @slothy:reads=[scratch_word30,scratch_word31]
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
    str q<neon_sum0>, [sp, #688] // @slothy:writes=[scratch_word86,scratch_word87]
    ldr q<first_square>, [sp, #256] // @slothy:reads=[scratch_word32,scratch_word33]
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
    str q<neon_sum0>, [sp, #704] // @slothy:writes=[scratch_word88,scratch_word89]
    ldr q<first_square>, [sp, #272] // @slothy:reads=[scratch_word34,scratch_word35]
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
    str q<neon_sum0>, [sp, #720] // @slothy:writes=[scratch_word90,scratch_word91]
    ldr q<first_square>, [sp, #288] // @slothy:reads=[scratch_word36,scratch_word37]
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
    str q<neon_sum0>, [sp, #736] // @slothy:writes=[scratch_word92,scratch_word93]
    ldr q<first_square>, [sp, #304] // @slothy:reads=[scratch_word38,scratch_word39]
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
    str q<neon_sum0>, [sp, #752] // @slothy:writes=[scratch_word94,scratch_word95]
    ldr q<first_square>, [sp, #320] // @slothy:reads=[scratch_word40,scratch_word41]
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
    str q<neon_sum0>, [sp, #768] // @slothy:writes=[scratch_word96,scratch_word97]
    ldr q<first_square>, [sp, #336] // @slothy:reads=[scratch_word42,scratch_word43]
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
    str q<neon_sum0>, [sp, #784] // @slothy:writes=[scratch_word98,scratch_word99]
    ldr q<first_square>, [sp, #352] // @slothy:reads=[scratch_word44,scratch_word45]
    sub v<neon_sum0>.2d, v<first_square>.2d, v<neon_sum0>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #4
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
    str q<neon_sum0>, [sp, #800] // @slothy:writes=[scratch_word100,scratch_word101]
    ldr q<first_square>, [sp, #368] // @slothy:reads=[scratch_word46,scratch_word47]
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
    str q<neon_sum0>, [sp, #816] // @slothy:writes=[scratch_word102,scratch_word103]
    ldr q<first_square>, [sp, #384] // @slothy:reads=[scratch_word48,scratch_word49]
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
    str q<neon_sum0>, [sp, #832] // @slothy:writes=[scratch_word104,scratch_word105]
    ldr q<first_square>, [sp, #400] // @slothy:reads=[scratch_word50,scratch_word51]
    sub v<neon_sum0>.2d, v<first_square>.2d, v<neon_sum0>.2d
    umov x<even>, v<neon_sum0>.d[0]
    movz x<digit_bias>, #64224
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
    str q<neon_sum0>, [sp, #848] // @slothy:writes=[scratch_word106,scratch_word107]
    ldr q<first_square>, [sp, #416] // @slothy:reads=[scratch_word52,scratch_word53]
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
    str q<neon_sum0>, [sp, #864] // @slothy:writes=[scratch_word108,scratch_word109]
    ldr q<first_square>, [sp, #432] // @slothy:reads=[scratch_word54,scratch_word55]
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
    str q<neon_sum0>, [sp, #880] // @slothy:writes=[scratch_word110,scratch_word111]
    ldr q<first_square>, [sp, #448] // @slothy:reads=[scratch_word56,scratch_word57]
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
    orr x<partial>, x<partial>, x<chunk>, lsl #32
    str x<partial>, [sp, #112] // @slothy:writes=[scratch_word14]
    lsr x<partial>, x<chunk>, #32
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
    str q<neon_sum0>, [sp, #896] // @slothy:writes=[scratch_word112,scratch_word113]
    ldr q<first_square>, [sp, #464] // @slothy:reads=[scratch_word58,scratch_word59]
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
    orr x<partial>, x<partial>, x<chunk>, lsl #26
    str x<partial>, [sp, #120] // @slothy:writes=[scratch_word15]
    lsr x<partial>, x<chunk>, #38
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
    str q<neon_sum0>, [sp, #912] // @slothy:writes=[scratch_word114,scratch_word115]
    ldr q<first_square>, [sp, #480] // @slothy:reads=[scratch_word60,scratch_word61]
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
    orr x<partial>, x<partial>, x<chunk>, lsl #20
    str x<partial>, [sp, #128] // @slothy:writes=[scratch_word16]
    lsr x<partial>, x<chunk>, #44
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
    str q<neon_sum0>, [sp, #928] // @slothy:writes=[scratch_word116,scratch_word117]
    ldr q<first_square>, [sp, #496] // @slothy:reads=[scratch_word62,scratch_word63]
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
    orr x<partial>, x<partial>, x<chunk>, lsl #14
    str x<partial>, [sp, #136] // @slothy:writes=[scratch_word17]
    lsr x<partial>, x<chunk>, #50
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
    str q<neon_sum0>, [sp, #944] // @slothy:writes=[scratch_word118,scratch_word119]
    ldr q<first_square>, [sp, #512] // @slothy:reads=[scratch_word64,scratch_word65]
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
    orr x<partial>, x<partial>, x<chunk>, lsl #8
    str x<partial>, [sp, #144] // @slothy:writes=[scratch_word18]
    lsr x<partial>, x<chunk>, #56
    umull2 v<neon_sum0>.2d, v<neon_left6>.4s, v<neon_right4>.s[0]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right4>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left6>.2s, v<neon_right4>.s[2]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right4>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right5>.s[0]
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left5>.s[1]
    str q<neon_sum0>, [sp, #960] // @slothy:writes=[scratch_word120,scratch_word121]
    ldr q<first_square>, [sp, #528] // @slothy:reads=[scratch_word66,scratch_word67]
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
    orr x<partial>, x<partial>, x<chunk>, lsl #2
    umull2 v<neon_sum0>.2d, v<neon_left6>.4s, v<neon_right4>.s[2]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right4>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left6>.2s, v<neon_right5>.s[0]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right5>.s[1]
    ushl v<diagonal>.4s, v<neon_left5>.4s, v<diag_shift>.4s
    umlal2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left5>.s[2]
    str q<neon_sum0>, [sp, #976] // @slothy:writes=[scratch_word122,scratch_word123]
    ldr q<first_square>, [sp, #544] // @slothy:reads=[scratch_word68,scratch_word69]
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
    orr x<partial>, x<partial>, x<chunk>, lsl #60
    str x<partial>, [sp, #152] // @slothy:writes=[scratch_word19]
    lsr x<partial>, x<chunk>, #4
    umull2 v<neon_sum0>.2d, v<neon_left6>.4s, v<neon_right5>.s[0]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right5>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left6>.2s, v<neon_right5>.s[2]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left5>.s[3]
    str q<neon_sum0>, [sp, #992] // @slothy:writes=[scratch_word124,scratch_word125]
    ldr q<first_square>, [sp, #560] // @slothy:reads=[scratch_word70,scratch_word71]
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
    orr x<partial>, x<partial>, x<chunk>, lsl #54
    str x<partial>, [sp, #160] // @slothy:writes=[scratch_word20]
    lsr x<partial>, x<chunk>, #10
    umull2 v<neon_sum0>.2d, v<neon_left6>.4s, v<neon_right5>.s[2]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right5>.s[3]
    ushl v<diagonal>.4s, v<neon_left6>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left6>.s[0]
    str q<neon_sum0>, [sp, #1008] // @slothy:writes=[scratch_word126,scratch_word127]
    ldr q<first_square>, [sp, #576] // @slothy:reads=[scratch_word72,scratch_word73]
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
    orr x<partial>, x<partial>, x<chunk>, lsl #48
    str x<partial>, [sp, #168] // @slothy:writes=[scratch_word21]
    lsr x<partial>, x<chunk>, #16
    umull2 v<neon_sum0>.2d, v<neon_left6>.4s, v<neon_right6>.s[0]
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left6>.s[1]
    str q<neon_sum0>, [sp, #1024] // @slothy:writes=[scratch_word128,scratch_word129]
    ldr q<first_square>, [sp, #592] // @slothy:reads=[scratch_word74,scratch_word75]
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
    orr x<partial>, x<partial>, x<chunk>, lsl #42
    str x<partial>, [sp, #176] // @slothy:writes=[scratch_word22]
    lsr x<partial>, x<chunk>, #22
    ushl v<diagonal>.4s, v<neon_left6>.4s, v<diag_shift>.4s
    umull2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left6>.s[2]
    str q<neon_sum0>, [sp, #1040] // @slothy:writes=[scratch_word130,scratch_word131]
    ldr q<first_square>, [sp, #608] // @slothy:reads=[scratch_word76,scratch_word77]
    sub v<neon_sum0>.2d, v<first_square>.2d, v<neon_sum0>.2d
    umov x<even>, v<neon_sum0>.d[0]
    movz x<digit_bias>, #37119
    movk x<digit_bias>, #6, lsl #16
    add x<even>, x<even>, x<digit_bias>
    add x<even>, x<even>, x<carry>
    orr x<partial>, x<partial>, x<even>, lsl #36
    str x<partial>, [sp, #184] // @slothy:writes=[scratch_word23]
slothy_zone1_end:

// Add the top-digit bias and low halves of M times D.
slothy_zone2_begin:
    movz x<factor>, #2624, lsl #48
    ldr x<low>, [sp, #0] // @slothy:reads=[scratch_word0]
    ldr x<top>, [sp, #88] // @slothy:reads=[scratch_word11]
    mul x<correction>, x<low>, x<factor>
    adds x<top>, x<top>, x<correction>
    str x<top>, [sp, #88] // @slothy:writes=[scratch_word11]
    ldr x<digit>, [sp, #8] // @slothy:reads=[scratch_word1]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #96] // @slothy:writes=[scratch_word12]
    ldr x<digit>, [sp, #16] // @slothy:reads=[scratch_word2]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #104] // @slothy:writes=[scratch_word13]
    ldr x<digit>, [sp, #24] // @slothy:reads=[scratch_word3]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
    ldr x<digit>, [sp, #32] // @slothy:reads=[scratch_word4]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
    ldr x<digit>, [sp, #40] // @slothy:reads=[scratch_word5]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #128] // @slothy:writes=[scratch_word16]
    ldr x<digit>, [sp, #48] // @slothy:reads=[scratch_word6]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #136] // @slothy:writes=[scratch_word17]
    ldr x<digit>, [sp, #56] // @slothy:reads=[scratch_word7]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #144] // @slothy:writes=[scratch_word18]
    ldr x<digit>, [sp, #64] // @slothy:reads=[scratch_word8]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #152] // @slothy:reads=[scratch_word19]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #152] // @slothy:writes=[scratch_word19]
    ldr x<digit>, [sp, #72] // @slothy:reads=[scratch_word9]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #160] // @slothy:reads=[scratch_word20]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #160] // @slothy:writes=[scratch_word20]
    ldr x<digit>, [sp, #80] // @slothy:reads=[scratch_word10]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #168] // @slothy:reads=[scratch_word21]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #168] // @slothy:writes=[scratch_word21]
    ldr x<digit>, [sp, #88] // @slothy:reads=[scratch_word11]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #176] // @slothy:reads=[scratch_word22]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #176] // @slothy:writes=[scratch_word22]
    ldr x<word>, [sp, #184] // @slothy:reads=[scratch_word23]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #184] // @slothy:writes=[scratch_word23]
slothy_zone2_end:

// Add the high halves of M times D.
slothy_zone3_begin:
    movz x<factor>, #2624, lsl #48
    ldr x<digit>, [sp, #0] // @slothy:reads=[scratch_word0]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    adds x<word>, x<word>, x<hi>
    str x<word>, [sp, #96] // @slothy:writes=[scratch_word12]
    ldr x<digit>, [sp, #8] // @slothy:reads=[scratch_word1]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #104] // @slothy:writes=[scratch_word13]
    ldr x<digit>, [sp, #16] // @slothy:reads=[scratch_word2]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
    ldr x<digit>, [sp, #24] // @slothy:reads=[scratch_word3]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
    ldr x<digit>, [sp, #32] // @slothy:reads=[scratch_word4]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #128] // @slothy:writes=[scratch_word16]
    ldr x<digit>, [sp, #40] // @slothy:reads=[scratch_word5]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #136] // @slothy:writes=[scratch_word17]
    ldr x<digit>, [sp, #48] // @slothy:reads=[scratch_word6]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #144] // @slothy:writes=[scratch_word18]
    ldr x<digit>, [sp, #56] // @slothy:reads=[scratch_word7]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #152] // @slothy:reads=[scratch_word19]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #152] // @slothy:writes=[scratch_word19]
    ldr x<digit>, [sp, #64] // @slothy:reads=[scratch_word8]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #160] // @slothy:reads=[scratch_word20]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #160] // @slothy:writes=[scratch_word20]
    ldr x<digit>, [sp, #72] // @slothy:reads=[scratch_word9]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #168] // @slothy:reads=[scratch_word21]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #168] // @slothy:writes=[scratch_word21]
    ldr x<digit>, [sp, #80] // @slothy:reads=[scratch_word10]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #176] // @slothy:reads=[scratch_word22]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #176] // @slothy:writes=[scratch_word22]
    ldr x<digit>, [sp, #88] // @slothy:reads=[scratch_word11]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #184] // @slothy:reads=[scratch_word23]
    adc x<word>, x<word>, x<hi>
    str x<word>, [sp, #184] // @slothy:writes=[scratch_word23]
slothy_zone3_end:

// Subtract p exactly when the REDC result is at least p.
slothy_zone4_begin:
    ldr x<all_ones>, [sp, #96] // @slothy:reads=[scratch_word12]
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #152] // @slothy:reads=[scratch_word19]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #160] // @slothy:reads=[scratch_word20]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #168] // @slothy:reads=[scratch_word21]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #176] // @slothy:reads=[scratch_word22]
    and x<all_ones>, x<all_ones>, x<word>
    movz x<d_const>, #2624, lsl #48
    adds x<discard>, x<all_ones>, #1
    ldr x<top>, [sp, #184] // @slothy:reads=[scratch_word23]
    adc x<biased>, x<top>, xzr
    subs x<corrected>, x<biased>, x<d_const>
    csel x<result_top>, x<corrected>, x<top>, cs
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #1056] // @slothy:writes=[scratch_word132]
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #1064] // @slothy:writes=[scratch_word133]
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #1072] // @slothy:writes=[scratch_word134]
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #1080] // @slothy:writes=[scratch_word135]
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #1088] // @slothy:writes=[scratch_word136]
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #1096] // @slothy:writes=[scratch_word137]
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #1104] // @slothy:writes=[scratch_word138]
    ldr x<word>, [sp, #152] // @slothy:reads=[scratch_word19]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #1112] // @slothy:writes=[scratch_word139]
    ldr x<word>, [sp, #160] // @slothy:reads=[scratch_word20]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #1120] // @slothy:writes=[scratch_word140]
    ldr x<word>, [sp, #168] // @slothy:reads=[scratch_word21]
    adcs x<word>, x<word>, xzr
    str x<word>, [sp, #1128] // @slothy:writes=[scratch_word141]
    ldr x<word>, [sp, #176] // @slothy:reads=[scratch_word22]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #1136] // @slothy:writes=[scratch_word142]
    str x<result_top>, [sp, #1144] // @slothy:writes=[scratch_word143]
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
    ubfx x<neon_left_digit0>, x<neon_left_input7>, #16, #29
    ldr x<neon_left_input8>, [x1, #64] // @slothy:reads=[field_buffers]
    extr x<neon_left_digit1>, x<neon_left_input8>, x<neon_left_input7>, #45
    and x<neon_left_digit1>, x<neon_left_digit1>, #0x1fffffff
    ubfx x<neon_left_digit2>, x<neon_left_input8>, #10, #29
    ldr x<neon_left_input9>, [x1, #72] // @slothy:reads=[field_buffers]
    extr x<neon_left_digit3>, x<neon_left_input9>, x<neon_left_input8>, #39
    and x<neon_left_digit3>, x<neon_left_digit3>, #0x1fffffff
    orr x<packed>, x<neon_left_digit0>, x<neon_left_digit1>, lsl #32
    fmov d<neon_left4>, x<packed>
    orr x<packed>, x<neon_left_digit2>, x<neon_left_digit3>, lsl #32
    ins v<neon_left4>.d[1], x<packed>
    ubfx x<neon_left_digit0>, x<neon_left_input9>, #4, #29
    ubfx x<neon_left_digit1>, x<neon_left_input9>, #33, #29
    ldr x<neon_left_input10>, [x1, #80] // @slothy:reads=[field_buffers]
    extr x<neon_left_digit2>, x<neon_left_input10>, x<neon_left_input9>, #62
    and x<neon_left_digit2>, x<neon_left_digit2>, #0x1fffffff
    ubfx x<neon_left_digit3>, x<neon_left_input10>, #27, #29
    orr x<packed>, x<neon_left_digit0>, x<neon_left_digit1>, lsl #32
    fmov d<neon_left5>, x<packed>
    orr x<packed>, x<neon_left_digit2>, x<neon_left_digit3>, lsl #32
    ins v<neon_left5>.d[1], x<packed>
    ldr x<neon_left_input11>, [x1, #88] // @slothy:reads=[field_buffers]
    extr x<neon_left_digit0>, x<neon_left_input11>, x<neon_left_input10>, #56
    and x<neon_left_digit0>, x<neon_left_digit0>, #0x1fffffff
    ubfx x<neon_left_digit1>, x<neon_left_input11>, #21, #29
    ubfx x<neon_left_digit2>, x<neon_left_input11>, #50, #11
    orr x<packed>, x<neon_left_digit0>, x<neon_left_digit1>, lsl #32
    fmov d<neon_left6>, x<packed>
    ins v<neon_left6>.d[1], x<neon_left_digit2>
    ldr x<neon_extra_input0>, [x1, #96] // @slothy:reads=[field_buffers]
    ubfx x<neon_extra_digit0>, x<neon_extra_input0>, #0, #29
    ubfx x<neon_extra_digit1>, x<neon_extra_input0>, #29, #29
    ldr x<neon_extra_input1>, [x1, #104] // @slothy:reads=[field_buffers]
    extr x<neon_extra_digit2>, x<neon_extra_input1>, x<neon_extra_input0>, #58
    and x<neon_extra_digit2>, x<neon_extra_digit2>, #0x1fffffff
    ubfx x<neon_extra_digit3>, x<neon_extra_input1>, #23, #29
    orr x<packed>, x<neon_extra_digit0>, x<neon_extra_digit1>, lsl #32
    fmov d<neon_extra0>, x<packed>
    orr x<packed>, x<neon_extra_digit2>, x<neon_extra_digit3>, lsl #32
    ins v<neon_extra0>.d[1], x<packed>
    ldr x<neon_extra_input2>, [x1, #112] // @slothy:reads=[field_buffers]
    extr x<neon_extra_digit0>, x<neon_extra_input2>, x<neon_extra_input1>, #52
    and x<neon_extra_digit0>, x<neon_extra_digit0>, #0x1fffffff
    ubfx x<neon_extra_digit1>, x<neon_extra_input2>, #17, #29
    ldr x<neon_extra_input3>, [x1, #120] // @slothy:reads=[field_buffers]
    extr x<neon_extra_digit2>, x<neon_extra_input3>, x<neon_extra_input2>, #46
    and x<neon_extra_digit2>, x<neon_extra_digit2>, #0x1fffffff
    ubfx x<neon_extra_digit3>, x<neon_extra_input3>, #11, #29
    orr x<packed>, x<neon_extra_digit0>, x<neon_extra_digit1>, lsl #32
    fmov d<neon_extra1>, x<packed>
    orr x<packed>, x<neon_extra_digit2>, x<neon_extra_digit3>, lsl #32
    ins v<neon_extra1>.d[1], x<packed>
    ldr x<neon_extra_input4>, [x1, #128] // @slothy:reads=[field_buffers]
    extr x<neon_extra_digit0>, x<neon_extra_input4>, x<neon_extra_input3>, #40
    and x<neon_extra_digit0>, x<neon_extra_digit0>, #0x1fffffff
    ubfx x<neon_extra_digit1>, x<neon_extra_input4>, #5, #29
    ubfx x<neon_extra_digit2>, x<neon_extra_input4>, #34, #29
    ldr x<neon_extra_input5>, [x1, #136] // @slothy:reads=[field_buffers]
    extr x<neon_extra_digit3>, x<neon_extra_input5>, x<neon_extra_input4>, #63
    and x<neon_extra_digit3>, x<neon_extra_digit3>, #0x1fffffff
    orr x<packed>, x<neon_extra_digit0>, x<neon_extra_digit1>, lsl #32
    fmov d<neon_extra2>, x<packed>
    orr x<packed>, x<neon_extra_digit2>, x<neon_extra_digit3>, lsl #32
    ins v<neon_extra2>.d[1], x<packed>
    ubfx x<neon_extra_digit0>, x<neon_extra_input5>, #28, #29
    ldr x<neon_extra_input6>, [x1, #144] // @slothy:reads=[field_buffers]
    extr x<neon_extra_digit1>, x<neon_extra_input6>, x<neon_extra_input5>, #57
    and x<neon_extra_digit1>, x<neon_extra_digit1>, #0x1fffffff
    ubfx x<neon_extra_digit2>, x<neon_extra_input6>, #22, #29
    ldr x<neon_extra_input7>, [x1, #152] // @slothy:reads=[field_buffers]
    extr x<neon_extra_digit3>, x<neon_extra_input7>, x<neon_extra_input6>, #51
    and x<neon_extra_digit3>, x<neon_extra_digit3>, #0x1fffffff
    orr x<packed>, x<neon_extra_digit0>, x<neon_extra_digit1>, lsl #32
    fmov d<neon_extra3>, x<packed>
    orr x<packed>, x<neon_extra_digit2>, x<neon_extra_digit3>, lsl #32
    ins v<neon_extra3>.d[1], x<packed>
    ubfx x<neon_extra_digit0>, x<neon_extra_input7>, #16, #29
    ldr x<neon_extra_input8>, [x1, #160] // @slothy:reads=[field_buffers]
    extr x<neon_extra_digit1>, x<neon_extra_input8>, x<neon_extra_input7>, #45
    and x<neon_extra_digit1>, x<neon_extra_digit1>, #0x1fffffff
    ubfx x<neon_extra_digit2>, x<neon_extra_input8>, #10, #29
    ldr x<neon_extra_input9>, [x1, #168] // @slothy:reads=[field_buffers]
    extr x<neon_extra_digit3>, x<neon_extra_input9>, x<neon_extra_input8>, #39
    and x<neon_extra_digit3>, x<neon_extra_digit3>, #0x1fffffff
    orr x<packed>, x<neon_extra_digit0>, x<neon_extra_digit1>, lsl #32
    fmov d<neon_extra4>, x<packed>
    orr x<packed>, x<neon_extra_digit2>, x<neon_extra_digit3>, lsl #32
    ins v<neon_extra4>.d[1], x<packed>
    ubfx x<neon_extra_digit0>, x<neon_extra_input9>, #4, #29
    ubfx x<neon_extra_digit1>, x<neon_extra_input9>, #33, #29
    ldr x<neon_extra_input10>, [x1, #176] // @slothy:reads=[field_buffers]
    extr x<neon_extra_digit2>, x<neon_extra_input10>, x<neon_extra_input9>, #62
    and x<neon_extra_digit2>, x<neon_extra_digit2>, #0x1fffffff
    ubfx x<neon_extra_digit3>, x<neon_extra_input10>, #27, #29
    orr x<packed>, x<neon_extra_digit0>, x<neon_extra_digit1>, lsl #32
    fmov d<neon_extra5>, x<packed>
    orr x<packed>, x<neon_extra_digit2>, x<neon_extra_digit3>, lsl #32
    ins v<neon_extra5>.d[1], x<packed>
    ldr x<neon_extra_input11>, [x1, #184] // @slothy:reads=[field_buffers]
    extr x<neon_extra_digit0>, x<neon_extra_input11>, x<neon_extra_input10>, #56
    and x<neon_extra_digit0>, x<neon_extra_digit0>, #0x1fffffff
    ubfx x<neon_extra_digit1>, x<neon_extra_input11>, #21, #29
    ubfx x<neon_extra_digit2>, x<neon_extra_input11>, #50, #11
    orr x<packed>, x<neon_extra_digit0>, x<neon_extra_digit1>, lsl #32
    fmov d<neon_extra6>, x<packed>
    ins v<neon_extra6>.d[1], x<neon_extra_digit2>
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
    umull v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left0>.s[0]
    ldr q<first_square>, [sp, #192] // @slothy:reads=[scratch_word24,scratch_word25]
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
    mov x<partial>, x<chunk>
    umull2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left0>.s[1]
    ldr q<first_square>, [sp, #208] // @slothy:reads=[scratch_word26,scratch_word27]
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
    orr x<partial>, x<partial>, x<chunk>, lsl #58
    str x<partial>, [sp, #0] // @slothy:writes=[scratch_word0]
    lsr x<partial>, x<chunk>, #6
    umull v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[0]
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[1]
    ushl v<diagonal>.4s, v<neon_left0>.4s, v<diag_shift>.4s
    umlal2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left0>.s[2]
    ldr q<first_square>, [sp, #224] // @slothy:reads=[scratch_word28,scratch_word29]
    ldr q<second_square>, [sp, #656] // @slothy:reads=[scratch_word82,scratch_word83]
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
    ldr q<first_square>, [sp, #240] // @slothy:reads=[scratch_word30,scratch_word31]
    ldr q<second_square>, [sp, #672] // @slothy:reads=[scratch_word84,scratch_word85]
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
    ldr q<first_square>, [sp, #256] // @slothy:reads=[scratch_word32,scratch_word33]
    ldr q<second_square>, [sp, #688] // @slothy:reads=[scratch_word86,scratch_word87]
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
    ldr q<first_square>, [sp, #272] // @slothy:reads=[scratch_word34,scratch_word35]
    ldr q<second_square>, [sp, #704] // @slothy:reads=[scratch_word88,scratch_word89]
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
    ldr q<first_square>, [sp, #288] // @slothy:reads=[scratch_word36,scratch_word37]
    ldr q<second_square>, [sp, #720] // @slothy:reads=[scratch_word90,scratch_word91]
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
    ldr q<first_square>, [sp, #304] // @slothy:reads=[scratch_word38,scratch_word39]
    ldr q<second_square>, [sp, #736] // @slothy:reads=[scratch_word92,scratch_word93]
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
    ldr q<first_square>, [sp, #320] // @slothy:reads=[scratch_word40,scratch_word41]
    ldr q<second_square>, [sp, #752] // @slothy:reads=[scratch_word94,scratch_word95]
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
    ldr q<first_square>, [sp, #336] // @slothy:reads=[scratch_word42,scratch_word43]
    ldr q<second_square>, [sp, #768] // @slothy:reads=[scratch_word96,scratch_word97]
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
    ldr q<first_square>, [sp, #352] // @slothy:reads=[scratch_word44,scratch_word45]
    ldr q<second_square>, [sp, #784] // @slothy:reads=[scratch_word98,scratch_word99]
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
    ldr q<first_square>, [sp, #368] // @slothy:reads=[scratch_word46,scratch_word47]
    ldr q<second_square>, [sp, #800] // @slothy:reads=[scratch_word100,scratch_word101]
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
    ldr q<first_square>, [sp, #384] // @slothy:reads=[scratch_word48,scratch_word49]
    ldr q<second_square>, [sp, #816] // @slothy:reads=[scratch_word102,scratch_word103]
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
    ldr q<first_square>, [sp, #400] // @slothy:reads=[scratch_word50,scratch_word51]
    ldr q<second_square>, [sp, #832] // @slothy:reads=[scratch_word104,scratch_word105]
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
    ldr q<first_square>, [sp, #416] // @slothy:reads=[scratch_word52,scratch_word53]
    ldr q<second_square>, [sp, #848] // @slothy:reads=[scratch_word106,scratch_word107]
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
    ldr q<first_square>, [sp, #432] // @slothy:reads=[scratch_word54,scratch_word55]
    ldr q<second_square>, [sp, #864] // @slothy:reads=[scratch_word108,scratch_word109]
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
    ldr q<first_square>, [sp, #448] // @slothy:reads=[scratch_word56,scratch_word57]
    ldr q<second_square>, [sp, #880] // @slothy:reads=[scratch_word110,scratch_word111]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<first_square>.2d
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<second_square>.2d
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
    ldr q<first_square>, [sp, #464] // @slothy:reads=[scratch_word58,scratch_word59]
    ldr q<second_square>, [sp, #896] // @slothy:reads=[scratch_word112,scratch_word113]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<first_square>.2d
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<second_square>.2d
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
    ldr q<first_square>, [sp, #480] // @slothy:reads=[scratch_word60,scratch_word61]
    ldr q<second_square>, [sp, #912] // @slothy:reads=[scratch_word114,scratch_word115]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<first_square>.2d
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<second_square>.2d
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
    ldr q<first_square>, [sp, #496] // @slothy:reads=[scratch_word62,scratch_word63]
    ldr q<second_square>, [sp, #928] // @slothy:reads=[scratch_word116,scratch_word117]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<first_square>.2d
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<second_square>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #14
    str x<partial>, [sp, #136] // @slothy:writes=[scratch_word17]
    lsr x<partial>, x<chunk>, #50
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
    ldr q<first_square>, [sp, #512] // @slothy:reads=[scratch_word64,scratch_word65]
    ldr q<second_square>, [sp, #944] // @slothy:reads=[scratch_word118,scratch_word119]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<first_square>.2d
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<second_square>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #8
    str x<partial>, [sp, #144] // @slothy:writes=[scratch_word18]
    lsr x<partial>, x<chunk>, #56
    umull2 v<neon_sum0>.2d, v<neon_left6>.4s, v<neon_right4>.s[0]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right4>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left6>.2s, v<neon_right4>.s[2]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right4>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right5>.s[0]
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left5>.s[1]
    ldr q<first_square>, [sp, #528] // @slothy:reads=[scratch_word66,scratch_word67]
    ldr q<second_square>, [sp, #960] // @slothy:reads=[scratch_word120,scratch_word121]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<first_square>.2d
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<second_square>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #2
    umull2 v<neon_sum0>.2d, v<neon_left6>.4s, v<neon_right4>.s[2]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right4>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left6>.2s, v<neon_right5>.s[0]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right5>.s[1]
    ushl v<diagonal>.4s, v<neon_left5>.4s, v<diag_shift>.4s
    umlal2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left5>.s[2]
    ldr q<first_square>, [sp, #544] // @slothy:reads=[scratch_word68,scratch_word69]
    ldr q<second_square>, [sp, #976] // @slothy:reads=[scratch_word122,scratch_word123]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<first_square>.2d
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<second_square>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #60
    str x<partial>, [sp, #152] // @slothy:writes=[scratch_word19]
    lsr x<partial>, x<chunk>, #4
    umull2 v<neon_sum0>.2d, v<neon_left6>.4s, v<neon_right5>.s[0]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right5>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left6>.2s, v<neon_right5>.s[2]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left5>.s[3]
    ldr q<first_square>, [sp, #560] // @slothy:reads=[scratch_word70,scratch_word71]
    ldr q<second_square>, [sp, #992] // @slothy:reads=[scratch_word124,scratch_word125]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<first_square>.2d
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<second_square>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #54
    str x<partial>, [sp, #160] // @slothy:writes=[scratch_word20]
    lsr x<partial>, x<chunk>, #10
    umull2 v<neon_sum0>.2d, v<neon_left6>.4s, v<neon_right5>.s[2]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right5>.s[3]
    ushl v<diagonal>.4s, v<neon_left6>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left6>.s[0]
    ldr q<first_square>, [sp, #576] // @slothy:reads=[scratch_word72,scratch_word73]
    ldr q<second_square>, [sp, #1008] // @slothy:reads=[scratch_word126,scratch_word127]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<first_square>.2d
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<second_square>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #48
    str x<partial>, [sp, #168] // @slothy:writes=[scratch_word21]
    lsr x<partial>, x<chunk>, #16
    umull2 v<neon_sum0>.2d, v<neon_left6>.4s, v<neon_right6>.s[0]
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left6>.s[1]
    ldr q<first_square>, [sp, #592] // @slothy:reads=[scratch_word74,scratch_word75]
    ldr q<second_square>, [sp, #1024] // @slothy:reads=[scratch_word128,scratch_word129]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<first_square>.2d
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<second_square>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #42
    str x<partial>, [sp, #176] // @slothy:writes=[scratch_word22]
    lsr x<partial>, x<chunk>, #22
    ushl v<diagonal>.4s, v<neon_left6>.4s, v<diag_shift>.4s
    umull2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left6>.s[2]
    ldr q<first_square>, [sp, #608] // @slothy:reads=[scratch_word76,scratch_word77]
    ldr q<second_square>, [sp, #1040] // @slothy:reads=[scratch_word130,scratch_word131]
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<first_square>.2d
    sub v<neon_sum0>.2d, v<neon_sum0>.2d, v<second_square>.2d
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    orr x<partial>, x<partial>, x<even>, lsl #36
    str x<partial>, [sp, #184] // @slothy:writes=[scratch_word23]
slothy_zone5_end:

// Add the top-digit bias and low halves of M times D.
slothy_zone6_begin:
    movz x<factor>, #2624, lsl #48
    ldr x<low>, [sp, #0] // @slothy:reads=[scratch_word0]
    ldr x<top>, [sp, #88] // @slothy:reads=[scratch_word11]
    mul x<correction>, x<low>, x<factor>
    adds x<top>, x<top>, x<correction>
    str x<top>, [sp, #88] // @slothy:writes=[scratch_word11]
    ldr x<digit>, [sp, #8] // @slothy:reads=[scratch_word1]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #96] // @slothy:writes=[scratch_word12]
    ldr x<digit>, [sp, #16] // @slothy:reads=[scratch_word2]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #104] // @slothy:writes=[scratch_word13]
    ldr x<digit>, [sp, #24] // @slothy:reads=[scratch_word3]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
    ldr x<digit>, [sp, #32] // @slothy:reads=[scratch_word4]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
    ldr x<digit>, [sp, #40] // @slothy:reads=[scratch_word5]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #128] // @slothy:writes=[scratch_word16]
    ldr x<digit>, [sp, #48] // @slothy:reads=[scratch_word6]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #136] // @slothy:writes=[scratch_word17]
    ldr x<digit>, [sp, #56] // @slothy:reads=[scratch_word7]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #144] // @slothy:writes=[scratch_word18]
    ldr x<digit>, [sp, #64] // @slothy:reads=[scratch_word8]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #152] // @slothy:reads=[scratch_word19]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #152] // @slothy:writes=[scratch_word19]
    ldr x<digit>, [sp, #72] // @slothy:reads=[scratch_word9]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #160] // @slothy:reads=[scratch_word20]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #160] // @slothy:writes=[scratch_word20]
    ldr x<digit>, [sp, #80] // @slothy:reads=[scratch_word10]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #168] // @slothy:reads=[scratch_word21]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #168] // @slothy:writes=[scratch_word21]
    ldr x<digit>, [sp, #88] // @slothy:reads=[scratch_word11]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #176] // @slothy:reads=[scratch_word22]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #176] // @slothy:writes=[scratch_word22]
    ldr x<word>, [sp, #184] // @slothy:reads=[scratch_word23]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #184] // @slothy:writes=[scratch_word23]
slothy_zone6_end:

// Add the high halves of M times D.
slothy_zone7_begin:
    movz x<factor>, #2624, lsl #48
    ldr x<digit>, [sp, #0] // @slothy:reads=[scratch_word0]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    adds x<word>, x<word>, x<hi>
    str x<word>, [sp, #96] // @slothy:writes=[scratch_word12]
    ldr x<digit>, [sp, #8] // @slothy:reads=[scratch_word1]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #104] // @slothy:writes=[scratch_word13]
    ldr x<digit>, [sp, #16] // @slothy:reads=[scratch_word2]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
    ldr x<digit>, [sp, #24] // @slothy:reads=[scratch_word3]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
    ldr x<digit>, [sp, #32] // @slothy:reads=[scratch_word4]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #128] // @slothy:writes=[scratch_word16]
    ldr x<digit>, [sp, #40] // @slothy:reads=[scratch_word5]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #136] // @slothy:writes=[scratch_word17]
    ldr x<digit>, [sp, #48] // @slothy:reads=[scratch_word6]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #144] // @slothy:writes=[scratch_word18]
    ldr x<digit>, [sp, #56] // @slothy:reads=[scratch_word7]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #152] // @slothy:reads=[scratch_word19]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #152] // @slothy:writes=[scratch_word19]
    ldr x<digit>, [sp, #64] // @slothy:reads=[scratch_word8]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #160] // @slothy:reads=[scratch_word20]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #160] // @slothy:writes=[scratch_word20]
    ldr x<digit>, [sp, #72] // @slothy:reads=[scratch_word9]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #168] // @slothy:reads=[scratch_word21]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #168] // @slothy:writes=[scratch_word21]
    ldr x<digit>, [sp, #80] // @slothy:reads=[scratch_word10]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #176] // @slothy:reads=[scratch_word22]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #176] // @slothy:writes=[scratch_word22]
    ldr x<digit>, [sp, #88] // @slothy:reads=[scratch_word11]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #184] // @slothy:reads=[scratch_word23]
    adc x<word>, x<word>, x<hi>
    str x<word>, [sp, #184] // @slothy:writes=[scratch_word23]
slothy_zone7_end:

// Subtract p exactly when the REDC result is at least p.
slothy_zone8_begin:
    ldr x<all_ones>, [sp, #96] // @slothy:reads=[scratch_word12]
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #152] // @slothy:reads=[scratch_word19]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #160] // @slothy:reads=[scratch_word20]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #168] // @slothy:reads=[scratch_word21]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #176] // @slothy:reads=[scratch_word22]
    and x<all_ones>, x<all_ones>, x<word>
    movz x<d_const>, #2624, lsl #48
    adds x<discard>, x<all_ones>, #1
    ldr x<top>, [sp, #184] // @slothy:reads=[scratch_word23]
    adc x<biased>, x<top>, xzr
    subs x<corrected>, x<biased>, x<d_const>
    csel x<result_top>, x<corrected>, x<top>, cs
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
    adcs x<word>, x<word>, xzr
    str x<word>, [x0, #128] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    adcs x<word>, x<word>, xzr
    str x<word>, [x0, #136] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    adcs x<word>, x<word>, xzr
    str x<word>, [x0, #144] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #152] // @slothy:reads=[scratch_word19]
    adcs x<word>, x<word>, xzr
    str x<word>, [x0, #152] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #160] // @slothy:reads=[scratch_word20]
    adcs x<word>, x<word>, xzr
    str x<word>, [x0, #160] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #168] // @slothy:reads=[scratch_word21]
    adcs x<word>, x<word>, xzr
    str x<word>, [x0, #168] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #176] // @slothy:reads=[scratch_word22]
    adc x<word>, x<word>, xzr
    str x<word>, [x0, #176] // @slothy:writes=[field_buffers]
    str x<result_top>, [x0, #184] // @slothy:writes=[field_buffers]
slothy_zone8_end:

// Store the saved real result.
slothy_zone9_begin:
    ldr x<word>, [sp, #1056] // @slothy:reads=[scratch_word132]
    str x<word>, [x0, #0] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #1064] // @slothy:reads=[scratch_word133]
    str x<word>, [x0, #8] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #1072] // @slothy:reads=[scratch_word134]
    str x<word>, [x0, #16] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #1080] // @slothy:reads=[scratch_word135]
    str x<word>, [x0, #24] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #1088] // @slothy:reads=[scratch_word136]
    str x<word>, [x0, #32] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #1096] // @slothy:reads=[scratch_word137]
    str x<word>, [x0, #40] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #1104] // @slothy:reads=[scratch_word138]
    str x<word>, [x0, #48] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #1112] // @slothy:reads=[scratch_word139]
    str x<word>, [x0, #56] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #1120] // @slothy:reads=[scratch_word140]
    str x<word>, [x0, #64] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #1128] // @slothy:reads=[scratch_word141]
    str x<word>, [x0, #72] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #1136] // @slothy:reads=[scratch_word142]
    str x<word>, [x0, #80] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #1144] // @slothy:reads=[scratch_word143]
    str x<word>, [x0, #88] // @slothy:writes=[field_buffers]
slothy_zone9_end:

    add sp, sp, #1152
    ret
.size fe41t2p758m1_xp2a1_montsqr, .-fe41t2p758m1_xp2a1_montsqr
.section .note.GNU-stack,"",%progbits
