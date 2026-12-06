// @id: gf_fp2_17t2p664m1_xp2a1_montsqr_ulazy2p_ucano__1
// @tags: fp2, montgomery, square, neon, radix28, ulazy2p-ucano, paired-products
// @parent: gf_fp2_17t2p664m1_xp2a1_montsqr_ulazy2p_ucano__0
// @note: Share a two-lane convolution with a redundant unsigned 4p lift.

// x0 = out, x1 = a. Inputs are in [0,2p), outputs are in [0,p), and R = 2^704.
.text
.p2align 6
.global fe17t2p664m1_xp2a1_montsqr_ulazy2p_ucano
.type fe17t2p664m1_xp2a1_montsqr_ulazy2p_ucano, %function
fe17t2p664m1_xp2a1_montsqr_ulazy2p_ucano:
    stp x19, x20, [sp, #-144]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
    stp d8, d9, [sp, #80]
    stp d10, d11, [sp, #96]
    stp d12, d13, [sp, #112]
    stp d14, d15, [sp, #128]
slothy_zone0_begin:
    // Form (a0+a1)*(a0-a1) and 2*a0*a1 modulo p in separate lanes.
    ldp x<input00>, x<input01>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<input02>, x<input03>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<input04>, x<input05>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<input06>, x<input07>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<input08>, x<input09>, [x1, #64] // @slothy:reads=[field_buffers]
    ldr x<input010>, [x1, #80] // @slothy:reads=[field_buffers]
    ubfx x<a_digit0>, x<input00>, #0, #28
    ubfx x<a_digit1>, x<input00>, #28, #28
    extr x<a_digit2>, x<input01>, x<input00>, #56
    and x<a_digit2>, x<a_digit2>, #0xfffffff
    ubfx x<a_digit3>, x<input01>, #20, #28
    extr x<a_digit4>, x<input02>, x<input01>, #48
    and x<a_digit4>, x<a_digit4>, #0xfffffff
    ubfx x<a_digit5>, x<input02>, #12, #28
    extr x<a_digit6>, x<input03>, x<input02>, #40
    and x<a_digit6>, x<a_digit6>, #0xfffffff
    ubfx x<a_digit7>, x<input03>, #4, #28
    ubfx x<a_digit8>, x<input03>, #32, #28
    extr x<a_digit9>, x<input04>, x<input03>, #60
    and x<a_digit9>, x<a_digit9>, #0xfffffff
    ubfx x<a_digit10>, x<input04>, #24, #28
    extr x<a_digit11>, x<input05>, x<input04>, #52
    and x<a_digit11>, x<a_digit11>, #0xfffffff
    ubfx x<a_digit12>, x<input05>, #16, #28
    extr x<a_digit13>, x<input06>, x<input05>, #44
    and x<a_digit13>, x<a_digit13>, #0xfffffff
    ubfx x<a_digit14>, x<input06>, #8, #28
    ubfx x<a_digit15>, x<input06>, #36, #28
    ubfx x<a_digit16>, x<input07>, #0, #28
    ubfx x<a_digit17>, x<input07>, #28, #28
    extr x<a_digit18>, x<input08>, x<input07>, #56
    and x<a_digit18>, x<a_digit18>, #0xfffffff
    ubfx x<a_digit19>, x<input08>, #20, #28
    extr x<a_digit20>, x<input09>, x<input08>, #48
    and x<a_digit20>, x<a_digit20>, #0xfffffff
    ubfx x<a_digit21>, x<input09>, #12, #28
    extr x<a_digit22>, x<input010>, x<input09>, #40
    and x<a_digit22>, x<a_digit22>, #0xfffffff
    ubfx x<a_digit23>, x<input010>, #4, #27
    orr x<pack_pair>, x<a_digit0>, x<a_digit1>, lsl #32
    fmov d<a0>, x<pack_pair>
    orr x<pack_pair>, x<a_digit2>, x<a_digit3>, lsl #32
    ins v<a0>.d[1], x<pack_pair>
    orr x<pack_pair>, x<a_digit4>, x<a_digit5>, lsl #32
    fmov d<a1>, x<pack_pair>
    orr x<pack_pair>, x<a_digit6>, x<a_digit7>, lsl #32
    ins v<a1>.d[1], x<pack_pair>
    orr x<pack_pair>, x<a_digit8>, x<a_digit9>, lsl #32
    fmov d<a2>, x<pack_pair>
    orr x<pack_pair>, x<a_digit10>, x<a_digit11>, lsl #32
    ins v<a2>.d[1], x<pack_pair>
    orr x<pack_pair>, x<a_digit12>, x<a_digit13>, lsl #32
    fmov d<a3>, x<pack_pair>
    orr x<pack_pair>, x<a_digit14>, x<a_digit15>, lsl #32
    ins v<a3>.d[1], x<pack_pair>
    orr x<pack_pair>, x<a_digit16>, x<a_digit17>, lsl #32
    fmov d<a4>, x<pack_pair>
    orr x<pack_pair>, x<a_digit18>, x<a_digit19>, lsl #32
    ins v<a4>.d[1], x<pack_pair>
    orr x<pack_pair>, x<a_digit20>, x<a_digit21>, lsl #32
    fmov d<a5>, x<pack_pair>
    orr x<pack_pair>, x<a_digit22>, x<a_digit23>, lsl #32
    ins v<a5>.d[1], x<pack_pair>
    ldp x<input10>, x<input11>, [x1, #88] // @slothy:reads=[field_buffers]
    ldp x<input12>, x<input13>, [x1, #104] // @slothy:reads=[field_buffers]
    ldp x<input14>, x<input15>, [x1, #120] // @slothy:reads=[field_buffers]
    ldp x<input16>, x<input17>, [x1, #136] // @slothy:reads=[field_buffers]
    ldp x<input18>, x<input19>, [x1, #152] // @slothy:reads=[field_buffers]
    ldr x<input110>, [x1, #168] // @slothy:reads=[field_buffers]
    ubfx x<b_digit0>, x<input10>, #0, #28
    ubfx x<b_digit1>, x<input10>, #28, #28
    extr x<b_digit2>, x<input11>, x<input10>, #56
    and x<b_digit2>, x<b_digit2>, #0xfffffff
    ubfx x<b_digit3>, x<input11>, #20, #28
    extr x<b_digit4>, x<input12>, x<input11>, #48
    and x<b_digit4>, x<b_digit4>, #0xfffffff
    ubfx x<b_digit5>, x<input12>, #12, #28
    extr x<b_digit6>, x<input13>, x<input12>, #40
    and x<b_digit6>, x<b_digit6>, #0xfffffff
    ubfx x<b_digit7>, x<input13>, #4, #28
    ubfx x<b_digit8>, x<input13>, #32, #28
    extr x<b_digit9>, x<input14>, x<input13>, #60
    and x<b_digit9>, x<b_digit9>, #0xfffffff
    ubfx x<b_digit10>, x<input14>, #24, #28
    extr x<b_digit11>, x<input15>, x<input14>, #52
    and x<b_digit11>, x<b_digit11>, #0xfffffff
    ubfx x<b_digit12>, x<input15>, #16, #28
    extr x<b_digit13>, x<input16>, x<input15>, #44
    and x<b_digit13>, x<b_digit13>, #0xfffffff
    ubfx x<b_digit14>, x<input16>, #8, #28
    ubfx x<b_digit15>, x<input16>, #36, #28
    ubfx x<b_digit16>, x<input17>, #0, #28
    ubfx x<b_digit17>, x<input17>, #28, #28
    extr x<b_digit18>, x<input18>, x<input17>, #56
    and x<b_digit18>, x<b_digit18>, #0xfffffff
    ubfx x<b_digit19>, x<input18>, #20, #28
    extr x<b_digit20>, x<input19>, x<input18>, #48
    and x<b_digit20>, x<b_digit20>, #0xfffffff
    ubfx x<b_digit21>, x<input19>, #12, #28
    extr x<b_digit22>, x<input110>, x<input19>, #40
    and x<b_digit22>, x<b_digit22>, #0xfffffff
    ubfx x<b_digit23>, x<input110>, #4, #27
    orr x<pack_pair>, x<b_digit0>, x<b_digit1>, lsl #32
    fmov d<b0>, x<pack_pair>
    orr x<pack_pair>, x<b_digit2>, x<b_digit3>, lsl #32
    ins v<b0>.d[1], x<pack_pair>
    orr x<pack_pair>, x<b_digit4>, x<b_digit5>, lsl #32
    fmov d<b1>, x<pack_pair>
    orr x<pack_pair>, x<b_digit6>, x<b_digit7>, lsl #32
    ins v<b1>.d[1], x<pack_pair>
    orr x<pack_pair>, x<b_digit8>, x<b_digit9>, lsl #32
    fmov d<b2>, x<pack_pair>
    orr x<pack_pair>, x<b_digit10>, x<b_digit11>, lsl #32
    ins v<b2>.d[1], x<pack_pair>
    orr x<pack_pair>, x<b_digit12>, x<b_digit13>, lsl #32
    fmov d<b3>, x<pack_pair>
    orr x<pack_pair>, x<b_digit14>, x<b_digit15>, lsl #32
    ins v<b3>.d[1], x<pack_pair>
    orr x<pack_pair>, x<b_digit16>, x<b_digit17>, lsl #32
    fmov d<b4>, x<pack_pair>
    orr x<pack_pair>, x<b_digit18>, x<b_digit19>, lsl #32
    ins v<b4>.d[1], x<pack_pair>
    orr x<pack_pair>, x<b_digit20>, x<b_digit21>, lsl #32
    fmov d<b5>, x<pack_pair>
    orr x<pack_pair>, x<b_digit22>, x<b_digit23>, lsl #32
    ins v<b5>.d[1], x<pack_pair>
    add v<sum0>.4s, v<a0>.4s, v<b0>.4s
    sub v<difference0>.4s, v<a0>.4s, v<b0>.4s
    mov x<bias_bits>, #0xfffc
    movk x<bias_bits>, #0x1fff, lsl #16
    movk x<bias_bits>, #0xfffe, lsl #32
    movk x<bias_bits>, #0x1fff, lsl #48
    fmov d<bias_top>, x<bias_bits>
    mov x<bias_bits>, #0xfffe
    movk x<bias_bits>, #0x1fff, lsl #16
    movk x<bias_bits>, #0xfffe, lsl #32
    movk x<bias_bits>, #0x1fff, lsl #48
    ins v<bias_top>.d[1], x<bias_bits>
    add v<difference0>.4s, v<difference0>.4s, v<bias_top>.4s
    shl v<twice_a>.4s, v<a0>.4s, #1
    zip1 v<left0>.4s, v<sum0>.4s, v<twice_a>.4s
    zip1 v<right0>.4s, v<difference0>.4s, v<b0>.4s
    zip2 v<left1>.4s, v<sum0>.4s, v<twice_a>.4s
    zip2 v<right1>.4s, v<difference0>.4s, v<b0>.4s
    add v<sum1>.4s, v<a1>.4s, v<b1>.4s
    sub v<difference1>.4s, v<a1>.4s, v<b1>.4s
    mov x<bias_bits>, #0xfffe
    movk x<bias_bits>, #0x1fff, lsl #16
    movk x<bias_bits>, #0xfffe, lsl #32
    movk x<bias_bits>, #0x1fff, lsl #48
    fmov d<bias_top>, x<bias_bits>
    mov x<bias_bits>, #0xfffe
    movk x<bias_bits>, #0x1fff, lsl #16
    movk x<bias_bits>, #0xfffe, lsl #32
    movk x<bias_bits>, #0x1fff, lsl #48
    ins v<bias_top>.d[1], x<bias_bits>
    add v<difference1>.4s, v<difference1>.4s, v<bias_top>.4s
    shl v<twice_a>.4s, v<a1>.4s, #1
    zip1 v<left2>.4s, v<sum1>.4s, v<twice_a>.4s
    zip1 v<right2>.4s, v<difference1>.4s, v<b1>.4s
    zip2 v<left3>.4s, v<sum1>.4s, v<twice_a>.4s
    zip2 v<right3>.4s, v<difference1>.4s, v<b1>.4s
    add v<sum2>.4s, v<a2>.4s, v<b2>.4s
    sub v<difference2>.4s, v<a2>.4s, v<b2>.4s
    add v<difference2>.4s, v<difference2>.4s, v<bias_top>.4s
    shl v<twice_a>.4s, v<a2>.4s, #1
    zip1 v<left4>.4s, v<sum2>.4s, v<twice_a>.4s
    zip1 v<right4>.4s, v<difference2>.4s, v<b2>.4s
    zip2 v<left5>.4s, v<sum2>.4s, v<twice_a>.4s
    zip2 v<right5>.4s, v<difference2>.4s, v<b2>.4s
    add v<sum3>.4s, v<a3>.4s, v<b3>.4s
    sub v<difference3>.4s, v<a3>.4s, v<b3>.4s
    add v<difference3>.4s, v<difference3>.4s, v<bias_top>.4s
    shl v<twice_a>.4s, v<a3>.4s, #1
    zip1 v<left6>.4s, v<sum3>.4s, v<twice_a>.4s
    zip1 v<right6>.4s, v<difference3>.4s, v<b3>.4s
    zip2 v<left7>.4s, v<sum3>.4s, v<twice_a>.4s
    zip2 v<right7>.4s, v<difference3>.4s, v<b3>.4s
    add v<sum4>.4s, v<a4>.4s, v<b4>.4s
    sub v<difference4>.4s, v<a4>.4s, v<b4>.4s
    add v<difference4>.4s, v<difference4>.4s, v<bias_top>.4s
    shl v<twice_a>.4s, v<a4>.4s, #1
    zip1 v<left8>.4s, v<sum4>.4s, v<twice_a>.4s
    zip1 v<right8>.4s, v<difference4>.4s, v<b4>.4s
    zip2 v<left9>.4s, v<sum4>.4s, v<twice_a>.4s
    zip2 v<right9>.4s, v<difference4>.4s, v<b4>.4s
    add v<sum5>.4s, v<a5>.4s, v<b5>.4s
    sub v<difference5>.4s, v<a5>.4s, v<b5>.4s
    mov x<bias_bits>, #0xfffe
    movk x<bias_bits>, #0x1fff, lsl #16
    movk x<bias_bits>, #0xfffe, lsl #32
    movk x<bias_bits>, #0x1fff, lsl #48
    fmov d<bias_top>, x<bias_bits>
    mov x<bias_bits>, #0xfffe
    movk x<bias_bits>, #0x1fff, lsl #16
    movk x<bias_bits>, #0xfffe, lsl #32
    movk x<bias_bits>, #0x43f, lsl #48
    ins v<bias_top>.d[1], x<bias_bits>
    add v<difference5>.4s, v<difference5>.4s, v<bias_top>.4s
    shl v<twice_a>.4s, v<a5>.4s, #1
    zip1 v<left10>.4s, v<sum5>.4s, v<twice_a>.4s
    zip1 v<right10>.4s, v<difference5>.4s, v<b5>.4s
    zip2 v<left11>.4s, v<sum5>.4s, v<twice_a>.4s
    zip2 v<right11>.4s, v<difference5>.4s, v<b5>.4s
    // Convolve column 0 with one coefficient in each lane.
    umull v<column0>.2d, v<left0>.2s, v<right0>.2s
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    orr v<wide0>.16b, v<column0>.16b, v<column0>.16b
    // Convolve column 1 with one coefficient in each lane.
    ext v<swapped>.16b, v<right0>.16b, v<right0>.16b, #8
    umull2 v<column0>.2d, v<left0>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left0>.2s, v<swapped>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    sli v<wide0>.2d, v<column0>.2d, #28
    // Convolve column 2 with one coefficient in each lane.
    umull v<column0>.2d, v<left1>.2s, v<right0>.2s
    umlal2 v<column0>.2d, v<left0>.4s, v<right0>.4s
    umlal v<column0>.2d, v<left0>.2s, v<right1>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    sli v<wide0>.2d, v<column0>.2d, #56
    umov x<real0>, v<wide0>.d[0]
    umov x<imag0>, v<wide0>.d[1]
    ushr v<wide1>.2d, v<column0>.2d, #8
    // Convolve column 3 with one coefficient in each lane.
    ext v<swapped>.16b, v<right0>.16b, v<right0>.16b, #8
    umull2 v<column0>.2d, v<left1>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right1>.16b, v<right1>.16b, #8
    umlal2 v<column0>.2d, v<left0>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left0>.2s, v<swapped>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    sli v<wide1>.2d, v<column0>.2d, #20
    // Convolve column 4 with one coefficient in each lane.
    umull v<column0>.2d, v<left2>.2s, v<right0>.2s
    umlal2 v<column0>.2d, v<left1>.4s, v<right0>.4s
    umlal v<column0>.2d, v<left1>.2s, v<right1>.2s
    umlal2 v<column0>.2d, v<left0>.4s, v<right1>.4s
    umlal v<column0>.2d, v<left0>.2s, v<right2>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    sli v<wide1>.2d, v<column0>.2d, #48
    umov x<real1>, v<wide1>.d[0]
    umov x<imag1>, v<wide1>.d[1]
    ushr v<wide2>.2d, v<column0>.2d, #16
    // Convolve column 5 with one coefficient in each lane.
    ext v<swapped>.16b, v<right0>.16b, v<right0>.16b, #8
    umull2 v<column0>.2d, v<left2>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right1>.16b, v<right1>.16b, #8
    umlal2 v<column0>.2d, v<left1>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right2>.16b, v<right2>.16b, #8
    umlal2 v<column0>.2d, v<left0>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left0>.2s, v<swapped>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    sli v<wide2>.2d, v<column0>.2d, #12
    // Convolve column 6 with one coefficient in each lane.
    umull v<column0>.2d, v<left3>.2s, v<right0>.2s
    umlal2 v<column0>.2d, v<left2>.4s, v<right0>.4s
    umlal v<column0>.2d, v<left2>.2s, v<right1>.2s
    umlal2 v<column0>.2d, v<left1>.4s, v<right1>.4s
    umlal v<column0>.2d, v<left1>.2s, v<right2>.2s
    umlal2 v<column0>.2d, v<left0>.4s, v<right2>.4s
    umlal v<column0>.2d, v<left0>.2s, v<right3>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    sli v<wide2>.2d, v<column0>.2d, #40
    umov x<real2>, v<wide2>.d[0]
    umov x<imag2>, v<wide2>.d[1]
    ushr v<wide3>.2d, v<column0>.2d, #24
    // Convolve column 7 with one coefficient in each lane.
    ext v<swapped>.16b, v<right0>.16b, v<right0>.16b, #8
    umull2 v<column0>.2d, v<left3>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right1>.16b, v<right1>.16b, #8
    umlal2 v<column0>.2d, v<left2>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right2>.16b, v<right2>.16b, #8
    umlal2 v<column0>.2d, v<left1>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right3>.16b, v<right3>.16b, #8
    umlal2 v<column0>.2d, v<left0>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left0>.2s, v<swapped>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    sli v<wide3>.2d, v<column0>.2d, #4
    // Convolve column 8 with one coefficient in each lane.
    umull v<column0>.2d, v<left4>.2s, v<right0>.2s
    umlal2 v<column0>.2d, v<left3>.4s, v<right0>.4s
    umlal v<column0>.2d, v<left3>.2s, v<right1>.2s
    umlal2 v<column0>.2d, v<left2>.4s, v<right1>.4s
    umlal v<column0>.2d, v<left2>.2s, v<right2>.2s
    umlal2 v<column0>.2d, v<left1>.4s, v<right2>.4s
    umlal v<column0>.2d, v<left1>.2s, v<right3>.2s
    umlal2 v<column0>.2d, v<left0>.4s, v<right3>.4s
    umlal v<column0>.2d, v<left0>.2s, v<right4>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    sli v<wide3>.2d, v<column0>.2d, #32
    // Convolve column 9 with one coefficient in each lane.
    ext v<swapped>.16b, v<right0>.16b, v<right0>.16b, #8
    umull2 v<column0>.2d, v<left4>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right1>.16b, v<right1>.16b, #8
    umlal2 v<column0>.2d, v<left3>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right2>.16b, v<right2>.16b, #8
    umlal2 v<column0>.2d, v<left2>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right3>.16b, v<right3>.16b, #8
    umlal2 v<column0>.2d, v<left1>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right4>.16b, v<right4>.16b, #8
    umlal2 v<column0>.2d, v<left0>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left0>.2s, v<swapped>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    sli v<wide3>.2d, v<column0>.2d, #60
    umov x<real3>, v<wide3>.d[0]
    umov x<imag3>, v<wide3>.d[1]
    ushr v<wide4>.2d, v<column0>.2d, #4
    // Convolve column 10 with one coefficient in each lane.
    umull v<column0>.2d, v<left5>.2s, v<right0>.2s
    umlal2 v<column0>.2d, v<left4>.4s, v<right0>.4s
    umlal v<column0>.2d, v<left4>.2s, v<right1>.2s
    umlal2 v<column0>.2d, v<left3>.4s, v<right1>.4s
    umlal v<column0>.2d, v<left3>.2s, v<right2>.2s
    umlal2 v<column0>.2d, v<left2>.4s, v<right2>.4s
    umlal v<column0>.2d, v<left2>.2s, v<right3>.2s
    umlal2 v<column0>.2d, v<left1>.4s, v<right3>.4s
    umlal v<column0>.2d, v<left1>.2s, v<right4>.2s
    umlal2 v<column0>.2d, v<left0>.4s, v<right4>.4s
    umlal v<column0>.2d, v<left0>.2s, v<right5>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    sli v<wide4>.2d, v<column0>.2d, #24
    // Convolve column 11 with one coefficient in each lane.
    ext v<swapped>.16b, v<right0>.16b, v<right0>.16b, #8
    umull2 v<column0>.2d, v<left5>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right1>.16b, v<right1>.16b, #8
    umlal2 v<column0>.2d, v<left4>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right2>.16b, v<right2>.16b, #8
    umlal2 v<column0>.2d, v<left3>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right3>.16b, v<right3>.16b, #8
    umlal2 v<column0>.2d, v<left2>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right4>.16b, v<right4>.16b, #8
    umlal2 v<column0>.2d, v<left1>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right5>.16b, v<right5>.16b, #8
    umlal2 v<column0>.2d, v<left0>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left0>.2s, v<swapped>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    sli v<wide4>.2d, v<column0>.2d, #52
    umov x<real4>, v<wide4>.d[0]
    umov x<imag4>, v<wide4>.d[1]
    ushr v<wide5>.2d, v<column0>.2d, #12
    // Convolve column 12 with one coefficient in each lane.
    umull v<column0>.2d, v<left6>.2s, v<right0>.2s
    umlal2 v<column0>.2d, v<left5>.4s, v<right0>.4s
    umlal v<column0>.2d, v<left5>.2s, v<right1>.2s
    umlal2 v<column0>.2d, v<left4>.4s, v<right1>.4s
    umlal v<column0>.2d, v<left4>.2s, v<right2>.2s
    umlal2 v<column0>.2d, v<left3>.4s, v<right2>.4s
    umlal v<column0>.2d, v<left3>.2s, v<right3>.2s
    umlal2 v<column0>.2d, v<left2>.4s, v<right3>.4s
    umlal v<column0>.2d, v<left2>.2s, v<right4>.2s
    umlal2 v<column0>.2d, v<left1>.4s, v<right4>.4s
    umlal v<column0>.2d, v<left1>.2s, v<right5>.2s
    umlal2 v<column0>.2d, v<left0>.4s, v<right5>.4s
    umlal v<column0>.2d, v<left0>.2s, v<right6>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    sli v<wide5>.2d, v<column0>.2d, #16
    // Convolve column 13 with one coefficient in each lane.
    ext v<swapped>.16b, v<right0>.16b, v<right0>.16b, #8
    umull2 v<column0>.2d, v<left6>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left6>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right1>.16b, v<right1>.16b, #8
    umlal2 v<column0>.2d, v<left5>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right2>.16b, v<right2>.16b, #8
    umlal2 v<column0>.2d, v<left4>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right3>.16b, v<right3>.16b, #8
    umlal2 v<column0>.2d, v<left3>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right4>.16b, v<right4>.16b, #8
    umlal2 v<column0>.2d, v<left2>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right5>.16b, v<right5>.16b, #8
    umlal2 v<column0>.2d, v<left1>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right6>.16b, v<right6>.16b, #8
    umlal2 v<column0>.2d, v<left0>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left0>.2s, v<swapped>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    sli v<wide5>.2d, v<column0>.2d, #44
    umov x<real5>, v<wide5>.d[0]
    umov x<imag5>, v<wide5>.d[1]
    ushr v<wide6>.2d, v<column0>.2d, #20
    // Convolve column 14 with one coefficient in each lane.
    umull v<column0>.2d, v<left7>.2s, v<right0>.2s
    umlal2 v<column0>.2d, v<left6>.4s, v<right0>.4s
    umlal v<column0>.2d, v<left6>.2s, v<right1>.2s
    umlal2 v<column0>.2d, v<left5>.4s, v<right1>.4s
    umlal v<column0>.2d, v<left5>.2s, v<right2>.2s
    umlal2 v<column0>.2d, v<left4>.4s, v<right2>.4s
    umlal v<column0>.2d, v<left4>.2s, v<right3>.2s
    umlal2 v<column0>.2d, v<left3>.4s, v<right3>.4s
    umlal v<column0>.2d, v<left3>.2s, v<right4>.2s
    umlal2 v<column0>.2d, v<left2>.4s, v<right4>.4s
    umlal v<column0>.2d, v<left2>.2s, v<right5>.2s
    umlal2 v<column0>.2d, v<left1>.4s, v<right5>.4s
    umlal v<column0>.2d, v<left1>.2s, v<right6>.2s
    umlal2 v<column0>.2d, v<left0>.4s, v<right6>.4s
    umlal v<column0>.2d, v<left0>.2s, v<right7>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    sli v<wide6>.2d, v<column0>.2d, #8
    // Convolve column 15 with one coefficient in each lane.
    ext v<swapped>.16b, v<right0>.16b, v<right0>.16b, #8
    umull2 v<column0>.2d, v<left7>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left7>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right1>.16b, v<right1>.16b, #8
    umlal2 v<column0>.2d, v<left6>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left6>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right2>.16b, v<right2>.16b, #8
    umlal2 v<column0>.2d, v<left5>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right3>.16b, v<right3>.16b, #8
    umlal2 v<column0>.2d, v<left4>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right4>.16b, v<right4>.16b, #8
    umlal2 v<column0>.2d, v<left3>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right5>.16b, v<right5>.16b, #8
    umlal2 v<column0>.2d, v<left2>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right6>.16b, v<right6>.16b, #8
    umlal2 v<column0>.2d, v<left1>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right7>.16b, v<right7>.16b, #8
    umlal2 v<column0>.2d, v<left0>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left0>.2s, v<swapped>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    sli v<wide6>.2d, v<column0>.2d, #36
    umov x<real6>, v<wide6>.d[0]
    umov x<imag6>, v<wide6>.d[1]
    // Convolve column 16 with one coefficient in each lane.
    umull v<column0>.2d, v<left8>.2s, v<right0>.2s
    umlal2 v<column0>.2d, v<left7>.4s, v<right0>.4s
    umlal v<column0>.2d, v<left7>.2s, v<right1>.2s
    umlal2 v<column0>.2d, v<left6>.4s, v<right1>.4s
    umlal v<column0>.2d, v<left6>.2s, v<right2>.2s
    umlal2 v<column0>.2d, v<left5>.4s, v<right2>.4s
    umlal v<column0>.2d, v<left5>.2s, v<right3>.2s
    umlal2 v<column0>.2d, v<left4>.4s, v<right3>.4s
    umlal v<column0>.2d, v<left4>.2s, v<right4>.2s
    umlal2 v<column0>.2d, v<left3>.4s, v<right4>.4s
    umlal v<column0>.2d, v<left3>.2s, v<right5>.2s
    umlal2 v<column0>.2d, v<left2>.4s, v<right5>.4s
    umlal v<column0>.2d, v<left2>.2s, v<right6>.2s
    umlal2 v<column0>.2d, v<left1>.4s, v<right6>.4s
    umlal v<column0>.2d, v<left1>.2s, v<right7>.2s
    umlal2 v<column0>.2d, v<left0>.4s, v<right7>.4s
    umlal v<column0>.2d, v<left0>.2s, v<right8>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    orr v<wide7>.16b, v<column0>.16b, v<column0>.16b
    // Convolve column 17 with one coefficient in each lane.
    ext v<swapped>.16b, v<right0>.16b, v<right0>.16b, #8
    umull2 v<column0>.2d, v<left8>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left8>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right1>.16b, v<right1>.16b, #8
    umlal2 v<column0>.2d, v<left7>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left7>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right2>.16b, v<right2>.16b, #8
    umlal2 v<column0>.2d, v<left6>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left6>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right3>.16b, v<right3>.16b, #8
    umlal2 v<column0>.2d, v<left5>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right4>.16b, v<right4>.16b, #8
    umlal2 v<column0>.2d, v<left4>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right5>.16b, v<right5>.16b, #8
    umlal2 v<column0>.2d, v<left3>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right6>.16b, v<right6>.16b, #8
    umlal2 v<column0>.2d, v<left2>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right7>.16b, v<right7>.16b, #8
    umlal2 v<column0>.2d, v<left1>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right8>.16b, v<right8>.16b, #8
    umlal2 v<column0>.2d, v<left0>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left0>.2s, v<swapped>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    sli v<wide7>.2d, v<column0>.2d, #28
    // Convolve column 18 with one coefficient in each lane.
    umull v<column0>.2d, v<left9>.2s, v<right0>.2s
    umlal2 v<column0>.2d, v<left8>.4s, v<right0>.4s
    umlal v<column0>.2d, v<left8>.2s, v<right1>.2s
    umlal2 v<column0>.2d, v<left7>.4s, v<right1>.4s
    umlal v<column0>.2d, v<left7>.2s, v<right2>.2s
    umlal2 v<column0>.2d, v<left6>.4s, v<right2>.4s
    umlal v<column0>.2d, v<left6>.2s, v<right3>.2s
    umlal2 v<column0>.2d, v<left5>.4s, v<right3>.4s
    umlal v<column0>.2d, v<left5>.2s, v<right4>.2s
    umlal2 v<column0>.2d, v<left4>.4s, v<right4>.4s
    umlal v<column0>.2d, v<left4>.2s, v<right5>.2s
    umlal2 v<column0>.2d, v<left3>.4s, v<right5>.4s
    umlal v<column0>.2d, v<left3>.2s, v<right6>.2s
    umlal2 v<column0>.2d, v<left2>.4s, v<right6>.4s
    umlal v<column0>.2d, v<left2>.2s, v<right7>.2s
    umlal2 v<column0>.2d, v<left1>.4s, v<right7>.4s
    umlal v<column0>.2d, v<left1>.2s, v<right8>.2s
    umlal2 v<column0>.2d, v<left0>.4s, v<right8>.4s
    umlal v<column0>.2d, v<left0>.2s, v<right9>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    sli v<wide7>.2d, v<column0>.2d, #56
    ushr v<wide8>.2d, v<column0>.2d, #8
    // Convolve column 19 with one coefficient in each lane.
    ext v<swapped>.16b, v<right0>.16b, v<right0>.16b, #8
    umull2 v<column0>.2d, v<left9>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left9>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right1>.16b, v<right1>.16b, #8
    umlal2 v<column0>.2d, v<left8>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left8>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right2>.16b, v<right2>.16b, #8
    umlal2 v<column0>.2d, v<left7>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left7>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right3>.16b, v<right3>.16b, #8
    umlal2 v<column0>.2d, v<left6>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left6>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right4>.16b, v<right4>.16b, #8
    umlal2 v<column0>.2d, v<left5>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right5>.16b, v<right5>.16b, #8
    umlal2 v<column0>.2d, v<left4>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right6>.16b, v<right6>.16b, #8
    umlal2 v<column0>.2d, v<left3>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right7>.16b, v<right7>.16b, #8
    umlal2 v<column0>.2d, v<left2>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right8>.16b, v<right8>.16b, #8
    umlal2 v<column0>.2d, v<left1>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right9>.16b, v<right9>.16b, #8
    umlal2 v<column0>.2d, v<left0>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left0>.2s, v<swapped>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    sli v<wide8>.2d, v<column0>.2d, #20
    // Convolve column 20 with one coefficient in each lane.
    umull v<column0>.2d, v<left10>.2s, v<right0>.2s
    umlal2 v<column0>.2d, v<left9>.4s, v<right0>.4s
    umlal v<column0>.2d, v<left9>.2s, v<right1>.2s
    umlal2 v<column0>.2d, v<left8>.4s, v<right1>.4s
    umlal v<column0>.2d, v<left8>.2s, v<right2>.2s
    umlal2 v<column0>.2d, v<left7>.4s, v<right2>.4s
    umlal v<column0>.2d, v<left7>.2s, v<right3>.2s
    umlal2 v<column0>.2d, v<left6>.4s, v<right3>.4s
    umlal v<column0>.2d, v<left6>.2s, v<right4>.2s
    umlal2 v<column0>.2d, v<left5>.4s, v<right4>.4s
    umlal v<column0>.2d, v<left5>.2s, v<right5>.2s
    umlal2 v<column0>.2d, v<left4>.4s, v<right5>.4s
    umlal v<column0>.2d, v<left4>.2s, v<right6>.2s
    umlal2 v<column0>.2d, v<left3>.4s, v<right6>.4s
    umlal v<column0>.2d, v<left3>.2s, v<right7>.2s
    umlal2 v<column0>.2d, v<left2>.4s, v<right7>.4s
    umlal v<column0>.2d, v<left2>.2s, v<right8>.2s
    umlal2 v<column0>.2d, v<left1>.4s, v<right8>.4s
    umlal v<column0>.2d, v<left1>.2s, v<right9>.2s
    umlal2 v<column0>.2d, v<left0>.4s, v<right9>.4s
    umlal v<column0>.2d, v<left0>.2s, v<right10>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    sli v<wide8>.2d, v<column0>.2d, #48
    ushr v<wide9>.2d, v<column0>.2d, #16
    // Convolve column 21 with one coefficient in each lane.
    ext v<swapped>.16b, v<right0>.16b, v<right0>.16b, #8
    umull2 v<column0>.2d, v<left10>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left10>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right1>.16b, v<right1>.16b, #8
    umlal2 v<column0>.2d, v<left9>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left9>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right2>.16b, v<right2>.16b, #8
    umlal2 v<column0>.2d, v<left8>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left8>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right3>.16b, v<right3>.16b, #8
    umlal2 v<column0>.2d, v<left7>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left7>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right4>.16b, v<right4>.16b, #8
    umlal2 v<column0>.2d, v<left6>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left6>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right5>.16b, v<right5>.16b, #8
    umlal2 v<column0>.2d, v<left5>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right6>.16b, v<right6>.16b, #8
    umlal2 v<column0>.2d, v<left4>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right7>.16b, v<right7>.16b, #8
    umlal2 v<column0>.2d, v<left3>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right8>.16b, v<right8>.16b, #8
    umlal2 v<column0>.2d, v<left2>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right9>.16b, v<right9>.16b, #8
    umlal2 v<column0>.2d, v<left1>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right10>.16b, v<right10>.16b, #8
    umlal2 v<column0>.2d, v<left0>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left0>.2s, v<swapped>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    sli v<wide9>.2d, v<column0>.2d, #12
    // Convolve column 22 with one coefficient in each lane.
    umull v<column0>.2d, v<left11>.2s, v<right0>.2s
    umlal2 v<column0>.2d, v<left10>.4s, v<right0>.4s
    umlal v<column0>.2d, v<left10>.2s, v<right1>.2s
    umlal2 v<column0>.2d, v<left9>.4s, v<right1>.4s
    umlal v<column0>.2d, v<left9>.2s, v<right2>.2s
    umlal2 v<column0>.2d, v<left8>.4s, v<right2>.4s
    umlal v<column0>.2d, v<left8>.2s, v<right3>.2s
    umlal2 v<column0>.2d, v<left7>.4s, v<right3>.4s
    umlal v<column0>.2d, v<left7>.2s, v<right4>.2s
    umlal2 v<column0>.2d, v<left6>.4s, v<right4>.4s
    umlal v<column0>.2d, v<left6>.2s, v<right5>.2s
    umlal2 v<column0>.2d, v<left5>.4s, v<right5>.4s
    umlal v<column0>.2d, v<left5>.2s, v<right6>.2s
    umlal2 v<column0>.2d, v<left4>.4s, v<right6>.4s
    umlal v<column0>.2d, v<left4>.2s, v<right7>.2s
    umlal2 v<column0>.2d, v<left3>.4s, v<right7>.4s
    umlal v<column0>.2d, v<left3>.2s, v<right8>.2s
    umlal2 v<column0>.2d, v<left2>.4s, v<right8>.4s
    umlal v<column0>.2d, v<left2>.2s, v<right9>.2s
    umlal2 v<column0>.2d, v<left1>.4s, v<right9>.4s
    umlal v<column0>.2d, v<left1>.2s, v<right10>.2s
    umlal2 v<column0>.2d, v<left0>.4s, v<right10>.4s
    umlal v<column0>.2d, v<left0>.2s, v<right11>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    sli v<wide9>.2d, v<column0>.2d, #40
    ushr v<wide10>.2d, v<column0>.2d, #24
    // Convolve column 23 with one coefficient in each lane.
    ext v<swapped>.16b, v<right0>.16b, v<right0>.16b, #8
    umull2 v<column0>.2d, v<left11>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left11>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right1>.16b, v<right1>.16b, #8
    umlal2 v<column0>.2d, v<left10>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left10>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right2>.16b, v<right2>.16b, #8
    umlal2 v<column0>.2d, v<left9>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left9>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right3>.16b, v<right3>.16b, #8
    umlal2 v<column0>.2d, v<left8>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left8>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right4>.16b, v<right4>.16b, #8
    umlal2 v<column0>.2d, v<left7>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left7>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right5>.16b, v<right5>.16b, #8
    umlal2 v<column0>.2d, v<left6>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left6>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right6>.16b, v<right6>.16b, #8
    umlal2 v<column0>.2d, v<left5>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right7>.16b, v<right7>.16b, #8
    umlal2 v<column0>.2d, v<left4>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right8>.16b, v<right8>.16b, #8
    umlal2 v<column0>.2d, v<left3>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right9>.16b, v<right9>.16b, #8
    umlal2 v<column0>.2d, v<left2>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right10>.16b, v<right10>.16b, #8
    umlal2 v<column0>.2d, v<left1>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right11>.16b, v<right11>.16b, #8
    umlal2 v<column0>.2d, v<left0>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left0>.2s, v<swapped>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    sli v<wide10>.2d, v<column0>.2d, #4
    // Convolve column 24 with one coefficient in each lane.
    umull2 v<column0>.2d, v<left11>.4s, v<right0>.4s
    umlal v<column0>.2d, v<left11>.2s, v<right1>.2s
    umlal2 v<column0>.2d, v<left10>.4s, v<right1>.4s
    umlal v<column0>.2d, v<left10>.2s, v<right2>.2s
    umlal2 v<column0>.2d, v<left9>.4s, v<right2>.4s
    umlal v<column0>.2d, v<left9>.2s, v<right3>.2s
    umlal2 v<column0>.2d, v<left8>.4s, v<right3>.4s
    umlal v<column0>.2d, v<left8>.2s, v<right4>.2s
    umlal2 v<column0>.2d, v<left7>.4s, v<right4>.4s
    umlal v<column0>.2d, v<left7>.2s, v<right5>.2s
    umlal2 v<column0>.2d, v<left6>.4s, v<right5>.4s
    umlal v<column0>.2d, v<left6>.2s, v<right6>.2s
    umlal2 v<column0>.2d, v<left5>.4s, v<right6>.4s
    umlal v<column0>.2d, v<left5>.2s, v<right7>.2s
    umlal2 v<column0>.2d, v<left4>.4s, v<right7>.4s
    umlal v<column0>.2d, v<left4>.2s, v<right8>.2s
    umlal2 v<column0>.2d, v<left3>.4s, v<right8>.4s
    umlal v<column0>.2d, v<left3>.2s, v<right9>.2s
    umlal2 v<column0>.2d, v<left2>.4s, v<right9>.4s
    umlal v<column0>.2d, v<left2>.2s, v<right10>.2s
    umlal2 v<column0>.2d, v<left1>.4s, v<right10>.4s
    umlal v<column0>.2d, v<left1>.2s, v<right11>.2s
    umlal2 v<column0>.2d, v<left0>.4s, v<right11>.4s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    sli v<wide10>.2d, v<column0>.2d, #32
    // Convolve column 25 with one coefficient in each lane.
    ext v<swapped>.16b, v<right1>.16b, v<right1>.16b, #8
    umull2 v<column0>.2d, v<left11>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left11>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right2>.16b, v<right2>.16b, #8
    umlal2 v<column0>.2d, v<left10>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left10>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right3>.16b, v<right3>.16b, #8
    umlal2 v<column0>.2d, v<left9>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left9>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right4>.16b, v<right4>.16b, #8
    umlal2 v<column0>.2d, v<left8>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left8>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right5>.16b, v<right5>.16b, #8
    umlal2 v<column0>.2d, v<left7>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left7>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right6>.16b, v<right6>.16b, #8
    umlal2 v<column0>.2d, v<left6>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left6>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right7>.16b, v<right7>.16b, #8
    umlal2 v<column0>.2d, v<left5>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right8>.16b, v<right8>.16b, #8
    umlal2 v<column0>.2d, v<left4>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right9>.16b, v<right9>.16b, #8
    umlal2 v<column0>.2d, v<left3>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right10>.16b, v<right10>.16b, #8
    umlal2 v<column0>.2d, v<left2>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right11>.16b, v<right11>.16b, #8
    umlal2 v<column0>.2d, v<left1>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left1>.2s, v<swapped>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    sli v<wide10>.2d, v<column0>.2d, #60
    ushr v<wide11>.2d, v<column0>.2d, #4
    // Convolve column 26 with one coefficient in each lane.
    umull2 v<column0>.2d, v<left11>.4s, v<right1>.4s
    umlal v<column0>.2d, v<left11>.2s, v<right2>.2s
    umlal2 v<column0>.2d, v<left10>.4s, v<right2>.4s
    umlal v<column0>.2d, v<left10>.2s, v<right3>.2s
    umlal2 v<column0>.2d, v<left9>.4s, v<right3>.4s
    umlal v<column0>.2d, v<left9>.2s, v<right4>.2s
    umlal2 v<column0>.2d, v<left8>.4s, v<right4>.4s
    umlal v<column0>.2d, v<left8>.2s, v<right5>.2s
    umlal2 v<column0>.2d, v<left7>.4s, v<right5>.4s
    umlal v<column0>.2d, v<left7>.2s, v<right6>.2s
    umlal2 v<column0>.2d, v<left6>.4s, v<right6>.4s
    umlal v<column0>.2d, v<left6>.2s, v<right7>.2s
    umlal2 v<column0>.2d, v<left5>.4s, v<right7>.4s
    umlal v<column0>.2d, v<left5>.2s, v<right8>.2s
    umlal2 v<column0>.2d, v<left4>.4s, v<right8>.4s
    umlal v<column0>.2d, v<left4>.2s, v<right9>.2s
    umlal2 v<column0>.2d, v<left3>.4s, v<right9>.4s
    umlal v<column0>.2d, v<left3>.2s, v<right10>.2s
    umlal2 v<column0>.2d, v<left2>.4s, v<right10>.4s
    umlal v<column0>.2d, v<left2>.2s, v<right11>.2s
    umlal2 v<column0>.2d, v<left1>.4s, v<right11>.4s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    sli v<wide11>.2d, v<column0>.2d, #24
    // Convolve column 27 with one coefficient in each lane.
    ext v<swapped>.16b, v<right2>.16b, v<right2>.16b, #8
    umull2 v<column0>.2d, v<left11>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left11>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right3>.16b, v<right3>.16b, #8
    umlal2 v<column0>.2d, v<left10>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left10>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right4>.16b, v<right4>.16b, #8
    umlal2 v<column0>.2d, v<left9>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left9>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right5>.16b, v<right5>.16b, #8
    umlal2 v<column0>.2d, v<left8>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left8>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right6>.16b, v<right6>.16b, #8
    umlal2 v<column0>.2d, v<left7>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left7>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right7>.16b, v<right7>.16b, #8
    umlal2 v<column0>.2d, v<left6>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left6>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right8>.16b, v<right8>.16b, #8
    umlal2 v<column0>.2d, v<left5>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right9>.16b, v<right9>.16b, #8
    umlal2 v<column0>.2d, v<left4>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right10>.16b, v<right10>.16b, #8
    umlal2 v<column0>.2d, v<left3>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right11>.16b, v<right11>.16b, #8
    umlal2 v<column0>.2d, v<left2>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left2>.2s, v<swapped>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    sli v<wide11>.2d, v<column0>.2d, #52
    ushr v<wide12>.2d, v<column0>.2d, #12
    // Convolve column 28 with one coefficient in each lane.
    umull2 v<column0>.2d, v<left11>.4s, v<right2>.4s
    umlal v<column0>.2d, v<left11>.2s, v<right3>.2s
    umlal2 v<column0>.2d, v<left10>.4s, v<right3>.4s
    umlal v<column0>.2d, v<left10>.2s, v<right4>.2s
    umlal2 v<column0>.2d, v<left9>.4s, v<right4>.4s
    umlal v<column0>.2d, v<left9>.2s, v<right5>.2s
    umlal2 v<column0>.2d, v<left8>.4s, v<right5>.4s
    umlal v<column0>.2d, v<left8>.2s, v<right6>.2s
    umlal2 v<column0>.2d, v<left7>.4s, v<right6>.4s
    umlal v<column0>.2d, v<left7>.2s, v<right7>.2s
    umlal2 v<column0>.2d, v<left6>.4s, v<right7>.4s
    umlal v<column0>.2d, v<left6>.2s, v<right8>.2s
    umlal2 v<column0>.2d, v<left5>.4s, v<right8>.4s
    umlal v<column0>.2d, v<left5>.2s, v<right9>.2s
    umlal2 v<column0>.2d, v<left4>.4s, v<right9>.4s
    umlal v<column0>.2d, v<left4>.2s, v<right10>.2s
    umlal2 v<column0>.2d, v<left3>.4s, v<right10>.4s
    umlal v<column0>.2d, v<left3>.2s, v<right11>.2s
    umlal2 v<column0>.2d, v<left2>.4s, v<right11>.4s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    sli v<wide12>.2d, v<column0>.2d, #16
    // Convolve column 29 with one coefficient in each lane.
    ext v<swapped>.16b, v<right3>.16b, v<right3>.16b, #8
    umull2 v<column0>.2d, v<left11>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left11>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right4>.16b, v<right4>.16b, #8
    umlal2 v<column0>.2d, v<left10>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left10>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right5>.16b, v<right5>.16b, #8
    umlal2 v<column0>.2d, v<left9>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left9>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right6>.16b, v<right6>.16b, #8
    umlal2 v<column0>.2d, v<left8>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left8>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right7>.16b, v<right7>.16b, #8
    umlal2 v<column0>.2d, v<left7>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left7>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right8>.16b, v<right8>.16b, #8
    umlal2 v<column0>.2d, v<left6>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left6>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right9>.16b, v<right9>.16b, #8
    umlal2 v<column0>.2d, v<left5>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right10>.16b, v<right10>.16b, #8
    umlal2 v<column0>.2d, v<left4>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right11>.16b, v<right11>.16b, #8
    umlal2 v<column0>.2d, v<left3>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left3>.2s, v<swapped>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    sli v<wide12>.2d, v<column0>.2d, #44
    ushr v<wide13>.2d, v<column0>.2d, #20
    // Convolve column 30 with one coefficient in each lane.
    umull2 v<column0>.2d, v<left11>.4s, v<right3>.4s
    umlal v<column0>.2d, v<left11>.2s, v<right4>.2s
    umlal2 v<column0>.2d, v<left10>.4s, v<right4>.4s
    umlal v<column0>.2d, v<left10>.2s, v<right5>.2s
    umlal2 v<column0>.2d, v<left9>.4s, v<right5>.4s
    umlal v<column0>.2d, v<left9>.2s, v<right6>.2s
    umlal2 v<column0>.2d, v<left8>.4s, v<right6>.4s
    umlal v<column0>.2d, v<left8>.2s, v<right7>.2s
    umlal2 v<column0>.2d, v<left7>.4s, v<right7>.4s
    umlal v<column0>.2d, v<left7>.2s, v<right8>.2s
    umlal2 v<column0>.2d, v<left6>.4s, v<right8>.4s
    umlal v<column0>.2d, v<left6>.2s, v<right9>.2s
    umlal2 v<column0>.2d, v<left5>.4s, v<right9>.4s
    umlal v<column0>.2d, v<left5>.2s, v<right10>.2s
    umlal2 v<column0>.2d, v<left4>.4s, v<right10>.4s
    umlal v<column0>.2d, v<left4>.2s, v<right11>.2s
    umlal2 v<column0>.2d, v<left3>.4s, v<right11>.4s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    sli v<wide13>.2d, v<column0>.2d, #8
    // Convolve column 31 with one coefficient in each lane.
    ext v<swapped>.16b, v<right4>.16b, v<right4>.16b, #8
    umull2 v<column0>.2d, v<left11>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left11>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right5>.16b, v<right5>.16b, #8
    umlal2 v<column0>.2d, v<left10>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left10>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right6>.16b, v<right6>.16b, #8
    umlal2 v<column0>.2d, v<left9>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left9>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right7>.16b, v<right7>.16b, #8
    umlal2 v<column0>.2d, v<left8>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left8>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right8>.16b, v<right8>.16b, #8
    umlal2 v<column0>.2d, v<left7>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left7>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right9>.16b, v<right9>.16b, #8
    umlal2 v<column0>.2d, v<left6>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left6>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right10>.16b, v<right10>.16b, #8
    umlal2 v<column0>.2d, v<left5>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right11>.16b, v<right11>.16b, #8
    umlal2 v<column0>.2d, v<left4>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left4>.2s, v<swapped>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    sli v<wide13>.2d, v<column0>.2d, #36
    // Convolve column 32 with one coefficient in each lane.
    umull2 v<column0>.2d, v<left11>.4s, v<right4>.4s
    umlal v<column0>.2d, v<left11>.2s, v<right5>.2s
    umlal2 v<column0>.2d, v<left10>.4s, v<right5>.4s
    umlal v<column0>.2d, v<left10>.2s, v<right6>.2s
    umlal2 v<column0>.2d, v<left9>.4s, v<right6>.4s
    umlal v<column0>.2d, v<left9>.2s, v<right7>.2s
    umlal2 v<column0>.2d, v<left8>.4s, v<right7>.4s
    umlal v<column0>.2d, v<left8>.2s, v<right8>.2s
    umlal2 v<column0>.2d, v<left7>.4s, v<right8>.4s
    umlal v<column0>.2d, v<left7>.2s, v<right9>.2s
    umlal2 v<column0>.2d, v<left6>.4s, v<right9>.4s
    umlal v<column0>.2d, v<left6>.2s, v<right10>.2s
    umlal2 v<column0>.2d, v<left5>.4s, v<right10>.4s
    umlal v<column0>.2d, v<left5>.2s, v<right11>.2s
    umlal2 v<column0>.2d, v<left4>.4s, v<right11>.4s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    orr v<wide14>.16b, v<column0>.16b, v<column0>.16b
    // Convolve column 33 with one coefficient in each lane.
    ext v<swapped>.16b, v<right5>.16b, v<right5>.16b, #8
    umull2 v<column0>.2d, v<left11>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left11>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right6>.16b, v<right6>.16b, #8
    umlal2 v<column0>.2d, v<left10>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left10>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right7>.16b, v<right7>.16b, #8
    umlal2 v<column0>.2d, v<left9>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left9>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right8>.16b, v<right8>.16b, #8
    umlal2 v<column0>.2d, v<left8>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left8>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right9>.16b, v<right9>.16b, #8
    umlal2 v<column0>.2d, v<left7>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left7>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right10>.16b, v<right10>.16b, #8
    umlal2 v<column0>.2d, v<left6>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left6>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right11>.16b, v<right11>.16b, #8
    umlal2 v<column0>.2d, v<left5>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left5>.2s, v<swapped>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    sli v<wide14>.2d, v<column0>.2d, #28
    // Convolve column 34 with one coefficient in each lane.
    umull2 v<column0>.2d, v<left11>.4s, v<right5>.4s
    umlal v<column0>.2d, v<left11>.2s, v<right6>.2s
    umlal2 v<column0>.2d, v<left10>.4s, v<right6>.4s
    umlal v<column0>.2d, v<left10>.2s, v<right7>.2s
    umlal2 v<column0>.2d, v<left9>.4s, v<right7>.4s
    umlal v<column0>.2d, v<left9>.2s, v<right8>.2s
    umlal2 v<column0>.2d, v<left8>.4s, v<right8>.4s
    umlal v<column0>.2d, v<left8>.2s, v<right9>.2s
    umlal2 v<column0>.2d, v<left7>.4s, v<right9>.4s
    umlal v<column0>.2d, v<left7>.2s, v<right10>.2s
    umlal2 v<column0>.2d, v<left6>.4s, v<right10>.4s
    umlal v<column0>.2d, v<left6>.2s, v<right11>.2s
    umlal2 v<column0>.2d, v<left5>.4s, v<right11>.4s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    sli v<wide14>.2d, v<column0>.2d, #56
    ushr v<wide15>.2d, v<column0>.2d, #8
    // Convolve column 35 with one coefficient in each lane.
    ext v<swapped>.16b, v<right6>.16b, v<right6>.16b, #8
    umull2 v<column0>.2d, v<left11>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left11>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right7>.16b, v<right7>.16b, #8
    umlal2 v<column0>.2d, v<left10>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left10>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right8>.16b, v<right8>.16b, #8
    umlal2 v<column0>.2d, v<left9>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left9>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right9>.16b, v<right9>.16b, #8
    umlal2 v<column0>.2d, v<left8>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left8>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right10>.16b, v<right10>.16b, #8
    umlal2 v<column0>.2d, v<left7>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left7>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right11>.16b, v<right11>.16b, #8
    umlal2 v<column0>.2d, v<left6>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left6>.2s, v<swapped>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    sli v<wide15>.2d, v<column0>.2d, #20
    // Convolve column 36 with one coefficient in each lane.
    umull2 v<column0>.2d, v<left11>.4s, v<right6>.4s
    umlal v<column0>.2d, v<left11>.2s, v<right7>.2s
    umlal2 v<column0>.2d, v<left10>.4s, v<right7>.4s
    umlal v<column0>.2d, v<left10>.2s, v<right8>.2s
    umlal2 v<column0>.2d, v<left9>.4s, v<right8>.4s
    umlal v<column0>.2d, v<left9>.2s, v<right9>.2s
    umlal2 v<column0>.2d, v<left8>.4s, v<right9>.4s
    umlal v<column0>.2d, v<left8>.2s, v<right10>.2s
    umlal2 v<column0>.2d, v<left7>.4s, v<right10>.4s
    umlal v<column0>.2d, v<left7>.2s, v<right11>.2s
    umlal2 v<column0>.2d, v<left6>.4s, v<right11>.4s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    sli v<wide15>.2d, v<column0>.2d, #48
    ushr v<wide16>.2d, v<column0>.2d, #16
    // Convolve column 37 with one coefficient in each lane.
    ext v<swapped>.16b, v<right7>.16b, v<right7>.16b, #8
    umull2 v<column0>.2d, v<left11>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left11>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right8>.16b, v<right8>.16b, #8
    umlal2 v<column0>.2d, v<left10>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left10>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right9>.16b, v<right9>.16b, #8
    umlal2 v<column0>.2d, v<left9>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left9>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right10>.16b, v<right10>.16b, #8
    umlal2 v<column0>.2d, v<left8>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left8>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right11>.16b, v<right11>.16b, #8
    umlal2 v<column0>.2d, v<left7>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left7>.2s, v<swapped>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    sli v<wide16>.2d, v<column0>.2d, #12
    // Convolve column 38 with one coefficient in each lane.
    umull2 v<column0>.2d, v<left11>.4s, v<right7>.4s
    umlal v<column0>.2d, v<left11>.2s, v<right8>.2s
    umlal2 v<column0>.2d, v<left10>.4s, v<right8>.4s
    umlal v<column0>.2d, v<left10>.2s, v<right9>.2s
    umlal2 v<column0>.2d, v<left9>.4s, v<right9>.4s
    umlal v<column0>.2d, v<left9>.2s, v<right10>.2s
    umlal2 v<column0>.2d, v<left8>.4s, v<right10>.4s
    umlal v<column0>.2d, v<left8>.2s, v<right11>.2s
    umlal2 v<column0>.2d, v<left7>.4s, v<right11>.4s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    sli v<wide16>.2d, v<column0>.2d, #40
    ushr v<wide17>.2d, v<column0>.2d, #24
    // Convolve column 39 with one coefficient in each lane.
    ext v<swapped>.16b, v<right8>.16b, v<right8>.16b, #8
    umull2 v<column0>.2d, v<left11>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left11>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right9>.16b, v<right9>.16b, #8
    umlal2 v<column0>.2d, v<left10>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left10>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right10>.16b, v<right10>.16b, #8
    umlal2 v<column0>.2d, v<left9>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left9>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right11>.16b, v<right11>.16b, #8
    umlal2 v<column0>.2d, v<left8>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left8>.2s, v<swapped>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    sli v<wide17>.2d, v<column0>.2d, #4
    // Convolve column 40 with one coefficient in each lane.
    umull2 v<column0>.2d, v<left11>.4s, v<right8>.4s
    umlal v<column0>.2d, v<left11>.2s, v<right9>.2s
    umlal2 v<column0>.2d, v<left10>.4s, v<right9>.4s
    umlal v<column0>.2d, v<left10>.2s, v<right10>.2s
    umlal2 v<column0>.2d, v<left9>.4s, v<right10>.4s
    umlal v<column0>.2d, v<left9>.2s, v<right11>.2s
    umlal2 v<column0>.2d, v<left8>.4s, v<right11>.4s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    sli v<wide17>.2d, v<column0>.2d, #32
    // Convolve column 41 with one coefficient in each lane.
    ext v<swapped>.16b, v<right9>.16b, v<right9>.16b, #8
    umull2 v<column0>.2d, v<left11>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left11>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right10>.16b, v<right10>.16b, #8
    umlal2 v<column0>.2d, v<left10>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left10>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right11>.16b, v<right11>.16b, #8
    umlal2 v<column0>.2d, v<left9>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left9>.2s, v<swapped>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    sli v<wide17>.2d, v<column0>.2d, #60
    ushr v<wide18>.2d, v<column0>.2d, #4
    // Convolve column 42 with one coefficient in each lane.
    umull2 v<column0>.2d, v<left11>.4s, v<right9>.4s
    umlal v<column0>.2d, v<left11>.2s, v<right10>.2s
    umlal2 v<column0>.2d, v<left10>.4s, v<right10>.4s
    umlal v<column0>.2d, v<left10>.2s, v<right11>.2s
    umlal2 v<column0>.2d, v<left9>.4s, v<right11>.4s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    sli v<wide18>.2d, v<column0>.2d, #24
    // Convolve column 43 with one coefficient in each lane.
    ext v<swapped>.16b, v<right10>.16b, v<right10>.16b, #8
    umull2 v<column0>.2d, v<left11>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left11>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right11>.16b, v<right11>.16b, #8
    umlal2 v<column0>.2d, v<left10>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left10>.2s, v<swapped>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    sli v<wide18>.2d, v<column0>.2d, #52
    ushr v<wide19>.2d, v<column0>.2d, #12
    // Convolve column 44 with one coefficient in each lane.
    umull2 v<column0>.2d, v<left11>.4s, v<right10>.4s
    umlal v<column0>.2d, v<left11>.2s, v<right11>.2s
    umlal2 v<column0>.2d, v<left10>.4s, v<right11>.4s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    sli v<wide19>.2d, v<column0>.2d, #16
    // Convolve column 45 with one coefficient in each lane.
    ext v<swapped>.16b, v<right11>.16b, v<right11>.16b, #8
    umull2 v<column0>.2d, v<left11>.4s, v<swapped>.4s
    umlal v<column0>.2d, v<left11>.2s, v<swapped>.2s
    usra v<column0>.2d, v<previous>.2d, #28
    orr v<previous>.16b, v<column0>.16b, v<column0>.16b
    sli v<wide19>.2d, v<column0>.2d, #44
    ushr v<wide20>.2d, v<column0>.2d, #20
    // Convolve column 46 with one coefficient in each lane.
    umull2 v<column0>.2d, v<left11>.4s, v<right11>.4s
    usra v<column0>.2d, v<previous>.2d, #28
    sli v<wide20>.2d, v<column0>.2d, #8
    dup v<hold_imag0>.2d, x<imag0>
    dup v<hold_imag1>.2d, x<imag1>
    dup v<hold_imag2>.2d, x<imag2>
    dup v<hold_imag3>.2d, x<imag3>
    dup v<hold_imag4>.2d, x<imag4>
    dup v<hold_imag5>.2d, x<imag5>
    dup v<hold_imag6>.2d, x<imag6>
    mov x<modulus_top_plus_one>, #0x11000000
    umov x<real7>, v<wide7>.d[0]
    umov x<real8>, v<wide8>.d[0]
    umov x<real9>, v<wide9>.d[0]
    umov x<real10>, v<wide10>.d[0]
    umov x<real11>, v<wide11>.d[0]
    umov x<real12>, v<wide12>.d[0]
    umov x<real13>, v<wide13>.d[0]
    umov x<real14>, v<wide14>.d[0]
    umov x<real15>, v<wide15>.d[0]
    umov x<real16>, v<wide16>.d[0]
    umov x<real17>, v<wide17>.d[0]
    umov x<real18>, v<wide18>.d[0]
    umov x<real19>, v<wide19>.d[0]
    umov x<real20>, v<wide20>.d[0]

    // W = 2^64, R = W^11 and p = 285212672*W^10 - 1.
    // m = ((T mod R)*(1+285212672*W^10)) mod R. The carry from its top word is e.
    mul x<partial_mont>, x<real0>, x<modulus_top_plus_one>
    adds x<real10>, x<real10>, x<partial_mont>
    // U = (T + m*p)/R = (T >> 704) + floor(285212672*m/W) + e.
    mul x<partial_mont>, x<real1>, x<modulus_top_plus_one>
    adcs x<real11>, x<real11>, x<partial_mont>
    mul x<partial_mont>, x<real2>, x<modulus_top_plus_one>
    adcs x<real12>, x<real12>, x<partial_mont>
    mul x<partial_mont>, x<real3>, x<modulus_top_plus_one>
    adcs x<real13>, x<real13>, x<partial_mont>
    mul x<partial_mont>, x<real4>, x<modulus_top_plus_one>
    adcs x<real14>, x<real14>, x<partial_mont>
    mul x<partial_mont>, x<real5>, x<modulus_top_plus_one>
    adcs x<real15>, x<real15>, x<partial_mont>
    mul x<partial_mont>, x<real6>, x<modulus_top_plus_one>
    adcs x<real16>, x<real16>, x<partial_mont>
    mul x<partial_mont>, x<real7>, x<modulus_top_plus_one>
    adcs x<real17>, x<real17>, x<partial_mont>
    mul x<partial_mont>, x<real8>, x<modulus_top_plus_one>
    adcs x<real18>, x<real18>, x<partial_mont>
    mul x<partial_mont>, x<real9>, x<modulus_top_plus_one>
    adcs x<real19>, x<real19>, x<partial_mont>
    mul x<partial_mont>, x<real10>, x<modulus_top_plus_one>
    adcs x<real20>, x<real20>, x<partial_mont>
    adc x<result_top>, xzr, xzr
    // Add the upper halves and bias U by one for the final subtraction.
    umulh x<partial_mont>, x<real0>, x<modulus_top_plus_one>
    add x<partial_mont>, x<partial_mont>, #1
    adds x<real11>, x<real11>, x<partial_mont>
    umulh x<partial_mont>, x<real1>, x<modulus_top_plus_one>
    adcs x<real12>, x<real12>, x<partial_mont>
    umulh x<partial_mont>, x<real2>, x<modulus_top_plus_one>
    adcs x<real13>, x<real13>, x<partial_mont>
    umulh x<partial_mont>, x<real3>, x<modulus_top_plus_one>
    adcs x<real14>, x<real14>, x<partial_mont>
    umulh x<partial_mont>, x<real4>, x<modulus_top_plus_one>
    adcs x<real15>, x<real15>, x<partial_mont>
    umulh x<partial_mont>, x<real5>, x<modulus_top_plus_one>
    adcs x<real16>, x<real16>, x<partial_mont>
    umulh x<partial_mont>, x<real6>, x<modulus_top_plus_one>
    adcs x<real17>, x<real17>, x<partial_mont>
    umulh x<partial_mont>, x<real7>, x<modulus_top_plus_one>
    adcs x<real18>, x<real18>, x<partial_mont>
    umulh x<partial_mont>, x<real8>, x<modulus_top_plus_one>
    adcs x<real19>, x<real19>, x<partial_mont>
    umulh x<partial_mont>, x<real9>, x<modulus_top_plus_one>
    adcs x<real20>, x<real20>, x<partial_mont>
    umulh x<partial_mont>, x<real10>, x<modulus_top_plus_one>
    adc x<result_top>, x<result_top>, x<partial_mont>

    // If S >= 285212672*2^640, subtract 285212672*2^640. Otherwise restore X = S-1.
    cmp x<result_top>, x<modulus_top_plus_one>
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    sbcs x<real11>, x<real11>, xzr
    sbcs x<real12>, x<real12>, xzr
    sbcs x<real13>, x<real13>, xzr
    sbcs x<real14>, x<real14>, xzr
    sbcs x<real15>, x<real15>, xzr
    sbcs x<real16>, x<real16>, xzr
    sbcs x<real17>, x<real17>, xzr
    sbcs x<real18>, x<real18>, xzr
    sbcs x<real19>, x<real19>, xzr
    sbcs x<real20>, x<real20>, xzr
    sbc x<result_top>, x<result_top>, xzr
    sub x<result_top>, x<result_top>, x<top_correction>
    stp x<real11>, x<real12>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<real13>, x<real14>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<real15>, x<real16>, [x0, #32] // @slothy:writes=[field_buffers]
    stp x<real17>, x<real18>, [x0, #48] // @slothy:writes=[field_buffers]
    stp x<real19>, x<real20>, [x0, #64] // @slothy:writes=[field_buffers]
    str x<result_top>, [x0, #80] // @slothy:writes=[field_buffers]
    umov x<imag0>, v<hold_imag0>.d[0]
    umov x<imag1>, v<hold_imag1>.d[0]
    umov x<imag2>, v<hold_imag2>.d[0]
    umov x<imag3>, v<hold_imag3>.d[0]
    umov x<imag4>, v<hold_imag4>.d[0]
    umov x<imag5>, v<hold_imag5>.d[0]
    umov x<imag6>, v<hold_imag6>.d[0]
    umov x<imag7>, v<wide7>.d[1]
    umov x<imag8>, v<wide8>.d[1]
    umov x<imag9>, v<wide9>.d[1]
    umov x<imag10>, v<wide10>.d[1]
    umov x<imag11>, v<wide11>.d[1]
    umov x<imag12>, v<wide12>.d[1]
    umov x<imag13>, v<wide13>.d[1]
    umov x<imag14>, v<wide14>.d[1]
    umov x<imag15>, v<wide15>.d[1]
    umov x<imag16>, v<wide16>.d[1]
    umov x<imag17>, v<wide17>.d[1]
    umov x<imag18>, v<wide18>.d[1]
    umov x<imag19>, v<wide19>.d[1]
    umov x<imag20>, v<wide20>.d[1]

    // W = 2^64, R = W^11 and p = 285212672*W^10 - 1.
    // m = ((T mod R)*(1+285212672*W^10)) mod R. The carry from its top word is e.
    mul x<partial_mont>, x<imag0>, x<modulus_top_plus_one>
    adds x<imag10>, x<imag10>, x<partial_mont>
    // U = (T + m*p)/R = (T >> 704) + floor(285212672*m/W) + e.
    mul x<partial_mont>, x<imag1>, x<modulus_top_plus_one>
    adcs x<imag11>, x<imag11>, x<partial_mont>
    mul x<partial_mont>, x<imag2>, x<modulus_top_plus_one>
    adcs x<imag12>, x<imag12>, x<partial_mont>
    mul x<partial_mont>, x<imag3>, x<modulus_top_plus_one>
    adcs x<imag13>, x<imag13>, x<partial_mont>
    mul x<partial_mont>, x<imag4>, x<modulus_top_plus_one>
    adcs x<imag14>, x<imag14>, x<partial_mont>
    mul x<partial_mont>, x<imag5>, x<modulus_top_plus_one>
    adcs x<imag15>, x<imag15>, x<partial_mont>
    mul x<partial_mont>, x<imag6>, x<modulus_top_plus_one>
    adcs x<imag16>, x<imag16>, x<partial_mont>
    mul x<partial_mont>, x<imag7>, x<modulus_top_plus_one>
    adcs x<imag17>, x<imag17>, x<partial_mont>
    mul x<partial_mont>, x<imag8>, x<modulus_top_plus_one>
    adcs x<imag18>, x<imag18>, x<partial_mont>
    mul x<partial_mont>, x<imag9>, x<modulus_top_plus_one>
    adcs x<imag19>, x<imag19>, x<partial_mont>
    mul x<partial_mont>, x<imag10>, x<modulus_top_plus_one>
    adcs x<imag20>, x<imag20>, x<partial_mont>
    adc x<result_top>, xzr, xzr
    // Add the upper halves and bias U by one for the final subtraction.
    umulh x<partial_mont>, x<imag0>, x<modulus_top_plus_one>
    add x<partial_mont>, x<partial_mont>, #1
    adds x<imag11>, x<imag11>, x<partial_mont>
    umulh x<partial_mont>, x<imag1>, x<modulus_top_plus_one>
    adcs x<imag12>, x<imag12>, x<partial_mont>
    umulh x<partial_mont>, x<imag2>, x<modulus_top_plus_one>
    adcs x<imag13>, x<imag13>, x<partial_mont>
    umulh x<partial_mont>, x<imag3>, x<modulus_top_plus_one>
    adcs x<imag14>, x<imag14>, x<partial_mont>
    umulh x<partial_mont>, x<imag4>, x<modulus_top_plus_one>
    adcs x<imag15>, x<imag15>, x<partial_mont>
    umulh x<partial_mont>, x<imag5>, x<modulus_top_plus_one>
    adcs x<imag16>, x<imag16>, x<partial_mont>
    umulh x<partial_mont>, x<imag6>, x<modulus_top_plus_one>
    adcs x<imag17>, x<imag17>, x<partial_mont>
    umulh x<partial_mont>, x<imag7>, x<modulus_top_plus_one>
    adcs x<imag18>, x<imag18>, x<partial_mont>
    umulh x<partial_mont>, x<imag8>, x<modulus_top_plus_one>
    adcs x<imag19>, x<imag19>, x<partial_mont>
    umulh x<partial_mont>, x<imag9>, x<modulus_top_plus_one>
    adcs x<imag20>, x<imag20>, x<partial_mont>
    umulh x<partial_mont>, x<imag10>, x<modulus_top_plus_one>
    adc x<result_top>, x<result_top>, x<partial_mont>

    // If S >= 285212672*2^640, subtract 285212672*2^640. Otherwise restore X = S-1.
    cmp x<result_top>, x<modulus_top_plus_one>
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    sbcs x<imag11>, x<imag11>, xzr
    sbcs x<imag12>, x<imag12>, xzr
    sbcs x<imag13>, x<imag13>, xzr
    sbcs x<imag14>, x<imag14>, xzr
    sbcs x<imag15>, x<imag15>, xzr
    sbcs x<imag16>, x<imag16>, xzr
    sbcs x<imag17>, x<imag17>, xzr
    sbcs x<imag18>, x<imag18>, xzr
    sbcs x<imag19>, x<imag19>, xzr
    sbcs x<imag20>, x<imag20>, xzr
    sbc x<result_top>, x<result_top>, xzr
    sub x<result_top>, x<result_top>, x<top_correction>
    stp x<imag11>, x<imag12>, [x0, #88] // @slothy:writes=[field_buffers]
    stp x<imag13>, x<imag14>, [x0, #104] // @slothy:writes=[field_buffers]
    stp x<imag15>, x<imag16>, [x0, #120] // @slothy:writes=[field_buffers]
    stp x<imag17>, x<imag18>, [x0, #136] // @slothy:writes=[field_buffers]
    stp x<imag19>, x<imag20>, [x0, #152] // @slothy:writes=[field_buffers]
    str x<result_top>, [x0, #168] // @slothy:writes=[field_buffers]
slothy_zone0_end:

    ldp d14, d15, [sp, #128]
    ldp d12, d13, [sp, #112]
    ldp d10, d11, [sp, #96]
    ldp d8, d9, [sp, #80]
    ldp x27, x28, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #144
    ret
.size fe17t2p664m1_xp2a1_montsqr_ulazy2p_ucano, .-fe17t2p664m1_xp2a1_montsqr_ulazy2p_ucano
.section .note.GNU-stack,"",%progbits
