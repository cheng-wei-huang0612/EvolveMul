// @id: gf_fp2_3t2p324m1_xp2a1_montsqr_ulazy2p_ucano__4
// @tags: fp2, montgomery, square, neon, radix28, ulazy2p-ucano, paired-products
// @parent: gf_fp2_3t2p324m1_xp2a1_montsqr_ulazy2p_ucano__1
// @note: Forward carries directly between alternating convolution accumulators.

// x0 = out, x1 = a. Inputs are in [0,2p), outputs are in [0,p), and R = 2^384.
.text
.p2align 6
.global fe3t2p324m1_xp2a1_montsqr_ulazy2p_ucano
.type fe3t2p324m1_xp2a1_montsqr_ulazy2p_ucano, %function
fe3t2p324m1_xp2a1_montsqr_ulazy2p_ucano:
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
    movi v<radix_mask>.16b, #255
    ushr v<radix_mask>.4s, v<radix_mask>.4s, #4
    movi v<input_zero>.16b, #0
    mov x<lookup_bits>, #0x100
    movk x<lookup_bits>, #0x302, lsl #16
    movk x<lookup_bits>, #0x403, lsl #32
    movk x<lookup_bits>, #0x605, lsl #48
    fmov d<lookup>, x<lookup_bits>
    mov x<lookup_bits>, #0x807
    movk x<lookup_bits>, #0xa09, lsl #16
    movk x<lookup_bits>, #0xb0a, lsl #32
    movk x<lookup_bits>, #0xd0c, lsl #48
    ins v<lookup>.d[1], x<lookup_bits>
    mov x<lane_shift>, #0xfffffffc00000000
    dup v<lane_shift>.2d, x<lane_shift>
    ldr q<raw0>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr q<raw1>, [x1, #16] // @slothy:reads=[field_buffers]
    ldr q<raw2>, [x1, #32] // @slothy:reads=[field_buffers]
    tbl v<digit>.16b, {v<raw0>.16b}, v<lookup>.16b
    ushl v<digit>.4s, v<digit>.4s, v<lane_shift>.4s
    and v<a0>.16b, v<digit>.16b, v<radix_mask>.16b
    ext v<window>.16b, v<raw0>.16b, v<raw1>.16b, #14
    tbl v<digit>.16b, {v<window>.16b}, v<lookup>.16b
    ushl v<digit>.4s, v<digit>.4s, v<lane_shift>.4s
    and v<a1>.16b, v<digit>.16b, v<radix_mask>.16b
    ext v<window>.16b, v<raw1>.16b, v<raw2>.16b, #12
    tbl v<digit>.16b, {v<window>.16b}, v<lookup>.16b
    ushl v<digit>.4s, v<digit>.4s, v<lane_shift>.4s
    and v<a2>.16b, v<digit>.16b, v<radix_mask>.16b
    ldr q<raw0>, [x1, #48] // @slothy:reads=[field_buffers]
    ldr q<raw1>, [x1, #64] // @slothy:reads=[field_buffers]
    ldr q<raw2>, [x1, #80] // @slothy:reads=[field_buffers]
    tbl v<digit>.16b, {v<raw0>.16b}, v<lookup>.16b
    ushl v<digit>.4s, v<digit>.4s, v<lane_shift>.4s
    and v<b0>.16b, v<digit>.16b, v<radix_mask>.16b
    ext v<window>.16b, v<raw0>.16b, v<raw1>.16b, #14
    tbl v<digit>.16b, {v<window>.16b}, v<lookup>.16b
    ushl v<digit>.4s, v<digit>.4s, v<lane_shift>.4s
    and v<b1>.16b, v<digit>.16b, v<radix_mask>.16b
    ext v<window>.16b, v<raw1>.16b, v<raw2>.16b, #12
    tbl v<digit>.16b, {v<window>.16b}, v<lookup>.16b
    ushl v<digit>.4s, v<digit>.4s, v<lane_shift>.4s
    and v<b2>.16b, v<digit>.16b, v<radix_mask>.16b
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
    mov x<bias_bits>, #0xfffe
    movk x<bias_bits>, #0x1fff, lsl #16
    movk x<bias_bits>, #0xfffe, lsl #32
    movk x<bias_bits>, #0x1fff, lsl #48
    fmov d<bias_top>, x<bias_bits>
    mov x<bias_bits>, #0xfffe
    movk x<bias_bits>, #0x1fff, lsl #16
    movk x<bias_bits>, #0xfffe, lsl #32
    movk x<bias_bits>, #0xb, lsl #48
    ins v<bias_top>.d[1], x<bias_bits>
    add v<difference2>.4s, v<difference2>.4s, v<bias_top>.4s
    shl v<twice_a>.4s, v<a2>.4s, #1
    zip1 v<left4>.4s, v<sum2>.4s, v<twice_a>.4s
    zip1 v<right4>.4s, v<difference2>.4s, v<b2>.4s
    zip2 v<left5>.4s, v<sum2>.4s, v<twice_a>.4s
    zip2 v<right5>.4s, v<difference2>.4s, v<b2>.4s
    // Convolve column 0 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left0>.2s, v<right0>.2s
    orr v<wide0>.16b, v<accumulator0>.16b, v<accumulator0>.16b
    // Convolve column 1 with one coefficient in each lane.
    ext v<swapped>.16b, v<right0>.16b, v<right0>.16b, #8
    umull2 v<accumulator1>.2d, v<left0>.4s, v<swapped>.4s
    umlal v<accumulator1>.2d, v<left0>.2s, v<swapped>.2s
    usra v<accumulator1>.2d, v<accumulator0>.2d, #28
    sli v<wide0>.2d, v<accumulator1>.2d, #28
    // Convolve column 2 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left1>.2s, v<right0>.2s
    umlal2 v<accumulator0>.2d, v<left0>.4s, v<right0>.4s
    umlal v<accumulator0>.2d, v<left0>.2s, v<right1>.2s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #28
    sli v<wide0>.2d, v<accumulator0>.2d, #56
    ushr v<wide1>.2d, v<accumulator0>.2d, #8
    // Convolve column 3 with one coefficient in each lane.
    ext v<swapped>.16b, v<right0>.16b, v<right0>.16b, #8
    umull2 v<accumulator1>.2d, v<left1>.4s, v<swapped>.4s
    umlal v<accumulator1>.2d, v<left1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right1>.16b, v<right1>.16b, #8
    umlal2 v<accumulator1>.2d, v<left0>.4s, v<swapped>.4s
    umlal v<accumulator1>.2d, v<left0>.2s, v<swapped>.2s
    usra v<accumulator1>.2d, v<accumulator0>.2d, #28
    sli v<wide1>.2d, v<accumulator1>.2d, #20
    // Convolve column 4 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left2>.2s, v<right0>.2s
    umlal2 v<accumulator0>.2d, v<left1>.4s, v<right0>.4s
    umlal v<accumulator0>.2d, v<left1>.2s, v<right1>.2s
    umlal2 v<accumulator0>.2d, v<left0>.4s, v<right1>.4s
    umlal v<accumulator0>.2d, v<left0>.2s, v<right2>.2s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #28
    sli v<wide1>.2d, v<accumulator0>.2d, #48
    ushr v<wide2>.2d, v<accumulator0>.2d, #16
    // Convolve column 5 with one coefficient in each lane.
    ext v<swapped>.16b, v<right0>.16b, v<right0>.16b, #8
    umull2 v<accumulator1>.2d, v<left2>.4s, v<swapped>.4s
    umlal v<accumulator1>.2d, v<left2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right1>.16b, v<right1>.16b, #8
    umlal2 v<accumulator1>.2d, v<left1>.4s, v<swapped>.4s
    umlal v<accumulator1>.2d, v<left1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right2>.16b, v<right2>.16b, #8
    umlal2 v<accumulator1>.2d, v<left0>.4s, v<swapped>.4s
    umlal v<accumulator1>.2d, v<left0>.2s, v<swapped>.2s
    usra v<accumulator1>.2d, v<accumulator0>.2d, #28
    sli v<wide2>.2d, v<accumulator1>.2d, #12
    // Convolve column 6 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left3>.2s, v<right0>.2s
    umlal2 v<accumulator0>.2d, v<left2>.4s, v<right0>.4s
    umlal v<accumulator0>.2d, v<left2>.2s, v<right1>.2s
    umlal2 v<accumulator0>.2d, v<left1>.4s, v<right1>.4s
    umlal v<accumulator0>.2d, v<left1>.2s, v<right2>.2s
    umlal2 v<accumulator0>.2d, v<left0>.4s, v<right2>.4s
    umlal v<accumulator0>.2d, v<left0>.2s, v<right3>.2s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #28
    sli v<wide2>.2d, v<accumulator0>.2d, #40
    ushr v<wide3>.2d, v<accumulator0>.2d, #24
    // Convolve column 7 with one coefficient in each lane.
    ext v<swapped>.16b, v<right0>.16b, v<right0>.16b, #8
    umull2 v<accumulator1>.2d, v<left3>.4s, v<swapped>.4s
    umlal v<accumulator1>.2d, v<left3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right1>.16b, v<right1>.16b, #8
    umlal2 v<accumulator1>.2d, v<left2>.4s, v<swapped>.4s
    umlal v<accumulator1>.2d, v<left2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right2>.16b, v<right2>.16b, #8
    umlal2 v<accumulator1>.2d, v<left1>.4s, v<swapped>.4s
    umlal v<accumulator1>.2d, v<left1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right3>.16b, v<right3>.16b, #8
    umlal2 v<accumulator1>.2d, v<left0>.4s, v<swapped>.4s
    umlal v<accumulator1>.2d, v<left0>.2s, v<swapped>.2s
    usra v<accumulator1>.2d, v<accumulator0>.2d, #28
    sli v<wide3>.2d, v<accumulator1>.2d, #4
    // Convolve column 8 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left4>.2s, v<right0>.2s
    umlal2 v<accumulator0>.2d, v<left3>.4s, v<right0>.4s
    umlal v<accumulator0>.2d, v<left3>.2s, v<right1>.2s
    umlal2 v<accumulator0>.2d, v<left2>.4s, v<right1>.4s
    umlal v<accumulator0>.2d, v<left2>.2s, v<right2>.2s
    umlal2 v<accumulator0>.2d, v<left1>.4s, v<right2>.4s
    umlal v<accumulator0>.2d, v<left1>.2s, v<right3>.2s
    umlal2 v<accumulator0>.2d, v<left0>.4s, v<right3>.4s
    umlal v<accumulator0>.2d, v<left0>.2s, v<right4>.2s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #28
    sli v<wide3>.2d, v<accumulator0>.2d, #32
    // Convolve column 9 with one coefficient in each lane.
    ext v<swapped>.16b, v<right0>.16b, v<right0>.16b, #8
    umull2 v<accumulator1>.2d, v<left4>.4s, v<swapped>.4s
    umlal v<accumulator1>.2d, v<left4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right1>.16b, v<right1>.16b, #8
    umlal2 v<accumulator1>.2d, v<left3>.4s, v<swapped>.4s
    umlal v<accumulator1>.2d, v<left3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right2>.16b, v<right2>.16b, #8
    umlal2 v<accumulator1>.2d, v<left2>.4s, v<swapped>.4s
    umlal v<accumulator1>.2d, v<left2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right3>.16b, v<right3>.16b, #8
    umlal2 v<accumulator1>.2d, v<left1>.4s, v<swapped>.4s
    umlal v<accumulator1>.2d, v<left1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right4>.16b, v<right4>.16b, #8
    umlal2 v<accumulator1>.2d, v<left0>.4s, v<swapped>.4s
    umlal v<accumulator1>.2d, v<left0>.2s, v<swapped>.2s
    usra v<accumulator1>.2d, v<accumulator0>.2d, #28
    sli v<wide3>.2d, v<accumulator1>.2d, #60
    ushr v<wide4>.2d, v<accumulator1>.2d, #4
    // Convolve column 10 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left5>.2s, v<right0>.2s
    umlal2 v<accumulator0>.2d, v<left4>.4s, v<right0>.4s
    umlal v<accumulator0>.2d, v<left4>.2s, v<right1>.2s
    umlal2 v<accumulator0>.2d, v<left3>.4s, v<right1>.4s
    umlal v<accumulator0>.2d, v<left3>.2s, v<right2>.2s
    umlal2 v<accumulator0>.2d, v<left2>.4s, v<right2>.4s
    umlal v<accumulator0>.2d, v<left2>.2s, v<right3>.2s
    umlal2 v<accumulator0>.2d, v<left1>.4s, v<right3>.4s
    umlal v<accumulator0>.2d, v<left1>.2s, v<right4>.2s
    umlal2 v<accumulator0>.2d, v<left0>.4s, v<right4>.4s
    umlal v<accumulator0>.2d, v<left0>.2s, v<right5>.2s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #28
    sli v<wide4>.2d, v<accumulator0>.2d, #24
    // Convolve column 11 with one coefficient in each lane.
    ext v<swapped>.16b, v<right0>.16b, v<right0>.16b, #8
    umull2 v<accumulator1>.2d, v<left5>.4s, v<swapped>.4s
    umlal v<accumulator1>.2d, v<left5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right1>.16b, v<right1>.16b, #8
    umlal2 v<accumulator1>.2d, v<left4>.4s, v<swapped>.4s
    umlal v<accumulator1>.2d, v<left4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right2>.16b, v<right2>.16b, #8
    umlal2 v<accumulator1>.2d, v<left3>.4s, v<swapped>.4s
    umlal v<accumulator1>.2d, v<left3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right3>.16b, v<right3>.16b, #8
    umlal2 v<accumulator1>.2d, v<left2>.4s, v<swapped>.4s
    umlal v<accumulator1>.2d, v<left2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right4>.16b, v<right4>.16b, #8
    umlal2 v<accumulator1>.2d, v<left1>.4s, v<swapped>.4s
    umlal v<accumulator1>.2d, v<left1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right5>.16b, v<right5>.16b, #8
    umlal2 v<accumulator1>.2d, v<left0>.4s, v<swapped>.4s
    umlal v<accumulator1>.2d, v<left0>.2s, v<swapped>.2s
    usra v<accumulator1>.2d, v<accumulator0>.2d, #28
    sli v<wide4>.2d, v<accumulator1>.2d, #52
    ushr v<wide5>.2d, v<accumulator1>.2d, #12
    // Convolve column 12 with one coefficient in each lane.
    umull2 v<accumulator0>.2d, v<left5>.4s, v<right0>.4s
    umlal v<accumulator0>.2d, v<left5>.2s, v<right1>.2s
    umlal2 v<accumulator0>.2d, v<left4>.4s, v<right1>.4s
    umlal v<accumulator0>.2d, v<left4>.2s, v<right2>.2s
    umlal2 v<accumulator0>.2d, v<left3>.4s, v<right2>.4s
    umlal v<accumulator0>.2d, v<left3>.2s, v<right3>.2s
    umlal2 v<accumulator0>.2d, v<left2>.4s, v<right3>.4s
    umlal v<accumulator0>.2d, v<left2>.2s, v<right4>.2s
    umlal2 v<accumulator0>.2d, v<left1>.4s, v<right4>.4s
    umlal v<accumulator0>.2d, v<left1>.2s, v<right5>.2s
    umlal2 v<accumulator0>.2d, v<left0>.4s, v<right5>.4s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #28
    sli v<wide5>.2d, v<accumulator0>.2d, #16
    // Convolve column 13 with one coefficient in each lane.
    ext v<swapped>.16b, v<right1>.16b, v<right1>.16b, #8
    umull2 v<accumulator1>.2d, v<left5>.4s, v<swapped>.4s
    umlal v<accumulator1>.2d, v<left5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right2>.16b, v<right2>.16b, #8
    umlal2 v<accumulator1>.2d, v<left4>.4s, v<swapped>.4s
    umlal v<accumulator1>.2d, v<left4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right3>.16b, v<right3>.16b, #8
    umlal2 v<accumulator1>.2d, v<left3>.4s, v<swapped>.4s
    umlal v<accumulator1>.2d, v<left3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right4>.16b, v<right4>.16b, #8
    umlal2 v<accumulator1>.2d, v<left2>.4s, v<swapped>.4s
    umlal v<accumulator1>.2d, v<left2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right5>.16b, v<right5>.16b, #8
    umlal2 v<accumulator1>.2d, v<left1>.4s, v<swapped>.4s
    umlal v<accumulator1>.2d, v<left1>.2s, v<swapped>.2s
    usra v<accumulator1>.2d, v<accumulator0>.2d, #28
    sli v<wide5>.2d, v<accumulator1>.2d, #44
    ushr v<wide6>.2d, v<accumulator1>.2d, #20
    // Convolve column 14 with one coefficient in each lane.
    umull2 v<accumulator0>.2d, v<left5>.4s, v<right1>.4s
    umlal v<accumulator0>.2d, v<left5>.2s, v<right2>.2s
    umlal2 v<accumulator0>.2d, v<left4>.4s, v<right2>.4s
    umlal v<accumulator0>.2d, v<left4>.2s, v<right3>.2s
    umlal2 v<accumulator0>.2d, v<left3>.4s, v<right3>.4s
    umlal v<accumulator0>.2d, v<left3>.2s, v<right4>.2s
    umlal2 v<accumulator0>.2d, v<left2>.4s, v<right4>.4s
    umlal v<accumulator0>.2d, v<left2>.2s, v<right5>.2s
    umlal2 v<accumulator0>.2d, v<left1>.4s, v<right5>.4s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #28
    sli v<wide6>.2d, v<accumulator0>.2d, #8
    // Convolve column 15 with one coefficient in each lane.
    ext v<swapped>.16b, v<right2>.16b, v<right2>.16b, #8
    umull2 v<accumulator1>.2d, v<left5>.4s, v<swapped>.4s
    umlal v<accumulator1>.2d, v<left5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right3>.16b, v<right3>.16b, #8
    umlal2 v<accumulator1>.2d, v<left4>.4s, v<swapped>.4s
    umlal v<accumulator1>.2d, v<left4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right4>.16b, v<right4>.16b, #8
    umlal2 v<accumulator1>.2d, v<left3>.4s, v<swapped>.4s
    umlal v<accumulator1>.2d, v<left3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right5>.16b, v<right5>.16b, #8
    umlal2 v<accumulator1>.2d, v<left2>.4s, v<swapped>.4s
    umlal v<accumulator1>.2d, v<left2>.2s, v<swapped>.2s
    usra v<accumulator1>.2d, v<accumulator0>.2d, #28
    sli v<wide6>.2d, v<accumulator1>.2d, #36
    // Convolve column 16 with one coefficient in each lane.
    umull2 v<accumulator0>.2d, v<left5>.4s, v<right2>.4s
    umlal v<accumulator0>.2d, v<left5>.2s, v<right3>.2s
    umlal2 v<accumulator0>.2d, v<left4>.4s, v<right3>.4s
    umlal v<accumulator0>.2d, v<left4>.2s, v<right4>.2s
    umlal2 v<accumulator0>.2d, v<left3>.4s, v<right4>.4s
    umlal v<accumulator0>.2d, v<left3>.2s, v<right5>.2s
    umlal2 v<accumulator0>.2d, v<left2>.4s, v<right5>.4s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #28
    orr v<wide7>.16b, v<accumulator0>.16b, v<accumulator0>.16b
    // Convolve column 17 with one coefficient in each lane.
    ext v<swapped>.16b, v<right3>.16b, v<right3>.16b, #8
    umull2 v<accumulator1>.2d, v<left5>.4s, v<swapped>.4s
    umlal v<accumulator1>.2d, v<left5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right4>.16b, v<right4>.16b, #8
    umlal2 v<accumulator1>.2d, v<left4>.4s, v<swapped>.4s
    umlal v<accumulator1>.2d, v<left4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right5>.16b, v<right5>.16b, #8
    umlal2 v<accumulator1>.2d, v<left3>.4s, v<swapped>.4s
    umlal v<accumulator1>.2d, v<left3>.2s, v<swapped>.2s
    usra v<accumulator1>.2d, v<accumulator0>.2d, #28
    sli v<wide7>.2d, v<accumulator1>.2d, #28
    // Convolve column 18 with one coefficient in each lane.
    umull2 v<accumulator0>.2d, v<left5>.4s, v<right3>.4s
    umlal v<accumulator0>.2d, v<left5>.2s, v<right4>.2s
    umlal2 v<accumulator0>.2d, v<left4>.4s, v<right4>.4s
    umlal v<accumulator0>.2d, v<left4>.2s, v<right5>.2s
    umlal2 v<accumulator0>.2d, v<left3>.4s, v<right5>.4s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #28
    sli v<wide7>.2d, v<accumulator0>.2d, #56
    ushr v<wide8>.2d, v<accumulator0>.2d, #8
    // Convolve column 19 with one coefficient in each lane.
    ext v<swapped>.16b, v<right4>.16b, v<right4>.16b, #8
    umull2 v<accumulator1>.2d, v<left5>.4s, v<swapped>.4s
    umlal v<accumulator1>.2d, v<left5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right5>.16b, v<right5>.16b, #8
    umlal2 v<accumulator1>.2d, v<left4>.4s, v<swapped>.4s
    umlal v<accumulator1>.2d, v<left4>.2s, v<swapped>.2s
    usra v<accumulator1>.2d, v<accumulator0>.2d, #28
    sli v<wide8>.2d, v<accumulator1>.2d, #20
    // Convolve column 20 with one coefficient in each lane.
    umull2 v<accumulator0>.2d, v<left5>.4s, v<right4>.4s
    umlal v<accumulator0>.2d, v<left5>.2s, v<right5>.2s
    umlal2 v<accumulator0>.2d, v<left4>.4s, v<right5>.4s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #28
    sli v<wide8>.2d, v<accumulator0>.2d, #48
    ushr v<wide9>.2d, v<accumulator0>.2d, #16
    // Convolve column 21 with one coefficient in each lane.
    ext v<swapped>.16b, v<right5>.16b, v<right5>.16b, #8
    umull2 v<accumulator1>.2d, v<left5>.4s, v<swapped>.4s
    umlal v<accumulator1>.2d, v<left5>.2s, v<swapped>.2s
    usra v<accumulator1>.2d, v<accumulator0>.2d, #28
    sli v<wide9>.2d, v<accumulator1>.2d, #12
    // Convolve column 22 with one coefficient in each lane.
    umull2 v<accumulator0>.2d, v<left5>.4s, v<right5>.4s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #28
    sli v<wide9>.2d, v<accumulator0>.2d, #40
    ushr v<wide10>.2d, v<accumulator0>.2d, #24
    mov x<modulus_top_plus_one>, #0x30
    umov x<real0>, v<wide0>.d[0]
    umov x<real1>, v<wide1>.d[0]
    umov x<real2>, v<wide2>.d[0]
    umov x<real3>, v<wide3>.d[0]
    umov x<real4>, v<wide4>.d[0]
    umov x<real5>, v<wide5>.d[0]
    umov x<real6>, v<wide6>.d[0]
    umov x<real7>, v<wide7>.d[0]
    umov x<real8>, v<wide8>.d[0]
    umov x<real9>, v<wide9>.d[0]
    umov x<real10>, v<wide10>.d[0]

    // W = 2^64, R = W^6 and p = 48*W^5 - 1.
    // m = ((T mod R)*(1+48*W^5)) mod R. The carry from its top word is e.
    mul x<partial48>, x<real0>, x<modulus_top_plus_one>
    adds x<real5>, x<real5>, x<partial48>
    // U = (T + m*p)/R = (T >> 384) + floor(48*m/W) + e.
    mul x<partial48>, x<real1>, x<modulus_top_plus_one>
    adcs x<real6>, x<real6>, x<partial48>
    mul x<partial48>, x<real2>, x<modulus_top_plus_one>
    adcs x<real7>, x<real7>, x<partial48>
    mul x<partial48>, x<real3>, x<modulus_top_plus_one>
    adcs x<real8>, x<real8>, x<partial48>
    mul x<partial48>, x<real4>, x<modulus_top_plus_one>
    adcs x<real9>, x<real9>, x<partial48>
    mul x<partial48>, x<real5>, x<modulus_top_plus_one>
    adcs x<real10>, x<real10>, x<partial48>
    adc x<result_top>, xzr, xzr
    // Add the upper halves and bias U by one for the final subtraction.
    umulh x<partial48>, x<real0>, x<modulus_top_plus_one>
    add x<partial48>, x<partial48>, #1
    adds x<real6>, x<real6>, x<partial48>
    umulh x<partial48>, x<real1>, x<modulus_top_plus_one>
    adcs x<real7>, x<real7>, x<partial48>
    umulh x<partial48>, x<real2>, x<modulus_top_plus_one>
    adcs x<real8>, x<real8>, x<partial48>
    umulh x<partial48>, x<real3>, x<modulus_top_plus_one>
    adcs x<real9>, x<real9>, x<partial48>
    umulh x<partial48>, x<real4>, x<modulus_top_plus_one>
    adcs x<real10>, x<real10>, x<partial48>
    umulh x<partial48>, x<real5>, x<modulus_top_plus_one>
    adc x<result_top>, x<result_top>, x<partial48>

    // If S >= 48*2^320, subtract 48*2^320. Otherwise restore X = S-1.
    cmp x<result_top>, #48
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    sbcs x<real6>, x<real6>, xzr
    sbcs x<real7>, x<real7>, xzr
    sbcs x<real8>, x<real8>, xzr
    sbcs x<real9>, x<real9>, xzr
    sbcs x<real10>, x<real10>, xzr
    sbc x<result_top>, x<result_top>, xzr
    sub x<result_top>, x<result_top>, x<top_correction>
    stp x<real6>, x<real7>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<real8>, x<real9>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<real10>, x<result_top>, [x0, #32] // @slothy:writes=[field_buffers]
    umov x<imag0>, v<wide0>.d[1]
    umov x<imag1>, v<wide1>.d[1]
    umov x<imag2>, v<wide2>.d[1]
    umov x<imag3>, v<wide3>.d[1]
    umov x<imag4>, v<wide4>.d[1]
    umov x<imag5>, v<wide5>.d[1]
    umov x<imag6>, v<wide6>.d[1]
    umov x<imag7>, v<wide7>.d[1]
    umov x<imag8>, v<wide8>.d[1]
    umov x<imag9>, v<wide9>.d[1]
    umov x<imag10>, v<wide10>.d[1]

    // W = 2^64, R = W^6 and p = 48*W^5 - 1.
    // m = ((T mod R)*(1+48*W^5)) mod R. The carry from its top word is e.
    mul x<partial48>, x<imag0>, x<modulus_top_plus_one>
    adds x<imag5>, x<imag5>, x<partial48>
    // U = (T + m*p)/R = (T >> 384) + floor(48*m/W) + e.
    mul x<partial48>, x<imag1>, x<modulus_top_plus_one>
    adcs x<imag6>, x<imag6>, x<partial48>
    mul x<partial48>, x<imag2>, x<modulus_top_plus_one>
    adcs x<imag7>, x<imag7>, x<partial48>
    mul x<partial48>, x<imag3>, x<modulus_top_plus_one>
    adcs x<imag8>, x<imag8>, x<partial48>
    mul x<partial48>, x<imag4>, x<modulus_top_plus_one>
    adcs x<imag9>, x<imag9>, x<partial48>
    mul x<partial48>, x<imag5>, x<modulus_top_plus_one>
    adcs x<imag10>, x<imag10>, x<partial48>
    adc x<result_top>, xzr, xzr
    // Add the upper halves and bias U by one for the final subtraction.
    umulh x<partial48>, x<imag0>, x<modulus_top_plus_one>
    add x<partial48>, x<partial48>, #1
    adds x<imag6>, x<imag6>, x<partial48>
    umulh x<partial48>, x<imag1>, x<modulus_top_plus_one>
    adcs x<imag7>, x<imag7>, x<partial48>
    umulh x<partial48>, x<imag2>, x<modulus_top_plus_one>
    adcs x<imag8>, x<imag8>, x<partial48>
    umulh x<partial48>, x<imag3>, x<modulus_top_plus_one>
    adcs x<imag9>, x<imag9>, x<partial48>
    umulh x<partial48>, x<imag4>, x<modulus_top_plus_one>
    adcs x<imag10>, x<imag10>, x<partial48>
    umulh x<partial48>, x<imag5>, x<modulus_top_plus_one>
    adc x<result_top>, x<result_top>, x<partial48>

    // If S >= 48*2^320, subtract 48*2^320. Otherwise restore X = S-1.
    cmp x<result_top>, #48
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    sbcs x<imag6>, x<imag6>, xzr
    sbcs x<imag7>, x<imag7>, xzr
    sbcs x<imag8>, x<imag8>, xzr
    sbcs x<imag9>, x<imag9>, xzr
    sbcs x<imag10>, x<imag10>, xzr
    sbc x<result_top>, x<result_top>, xzr
    sub x<result_top>, x<result_top>, x<top_correction>
    stp x<imag6>, x<imag7>, [x0, #48] // @slothy:writes=[field_buffers]
    stp x<imag8>, x<imag9>, [x0, #64] // @slothy:writes=[field_buffers]
    stp x<imag10>, x<result_top>, [x0, #80] // @slothy:writes=[field_buffers]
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
.size fe3t2p324m1_xp2a1_montsqr_ulazy2p_ucano, .-fe3t2p324m1_xp2a1_montsqr_ulazy2p_ucano
.section .note.GNU-stack,"",%progbits
