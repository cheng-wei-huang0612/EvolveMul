// @id: gf_fp2_3t2p324m1_xp2a1_montsqr_ulazy2p_ucano__8
// @tags: fp2, montgomery, square, neon, radix28, ulazy2p-ucano, paired-products
// @parent: gf_fp2_3t2p324m1_xp2a1_montsqr_ulazy2p_ucano__7
// @note: Fold each high word against its low partner as soon as convolution retires it.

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
    addp v<left_sum0>.2d, v<left0>.2d, v<left1>.2d
    addp v<left_sum1>.2d, v<left2>.2d, v<left3>.2d
    addp v<left_sum2>.2d, v<left4>.2d, v<left5>.2d
    addp v<right_sum0>.2d, v<right0>.2d, v<right1>.2d
    addp v<right_sum1>.2d, v<right2>.2d, v<right3>.2d
    addp v<right_sum2>.2d, v<right4>.2d, v<right5>.2d
    // Convolve column 0 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left0>.2s, v<right0>.2s
    umull2 v<upper0>.2d, v<left0>.4s, v<right0>.4s
    umull v<cross0>.2d, v<left_sum0>.2s, v<right_sum0>.2s
    sub v<cross0>.2d, v<cross0>.2d, v<accumulator0>.2d
    sub v<cross0>.2d, v<cross0>.2d, v<upper0>.2d
    orr v<wide0>.16b, v<accumulator0>.16b, v<accumulator0>.16b
    // Convolve column 1 with one coefficient in each lane.
    usra v<cross0>.2d, v<accumulator0>.2d, #28
    sli v<wide0>.2d, v<cross0>.2d, #28
    // Convolve column 2 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left1>.2s, v<right0>.2s
    umull2 v<upper1>.2d, v<left1>.4s, v<right0>.4s
    ext v<right_eval>.16b, v<right_sum0>.16b, v<right_sum0>.16b, #8
    umull2 v<cross1>.2d, v<left_sum0>.4s, v<right_eval>.4s
    umlal v<accumulator0>.2d, v<left0>.2s, v<right1>.2s
    umlal2 v<upper1>.2d, v<left0>.4s, v<right1>.4s
    ext v<right_eval>.16b, v<right_sum0>.16b, v<right_sum0>.16b, #8
    umlal v<cross1>.2d, v<left_sum0>.2s, v<right_eval>.2s
    sub v<cross1>.2d, v<cross1>.2d, v<accumulator0>.2d
    sub v<cross1>.2d, v<cross1>.2d, v<upper1>.2d
    add v<accumulator0>.2d, v<accumulator0>.2d, v<upper0>.2d
    usra v<accumulator0>.2d, v<cross0>.2d, #28
    sli v<wide0>.2d, v<accumulator0>.2d, #56
    ushr v<wide1>.2d, v<accumulator0>.2d, #8
    // Convolve column 3 with one coefficient in each lane.
    usra v<cross1>.2d, v<accumulator0>.2d, #28
    sli v<wide1>.2d, v<cross1>.2d, #20
    // Convolve column 4 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left2>.2s, v<right0>.2s
    umull2 v<upper0>.2d, v<left2>.4s, v<right0>.4s
    umull v<cross0>.2d, v<left_sum1>.2s, v<right_sum0>.2s
    umlal v<accumulator0>.2d, v<left1>.2s, v<right1>.2s
    umlal2 v<upper0>.2d, v<left1>.4s, v<right1>.4s
    umlal2 v<cross0>.2d, v<left_sum0>.4s, v<right_sum0>.4s
    umlal v<accumulator0>.2d, v<left0>.2s, v<right2>.2s
    umlal2 v<upper0>.2d, v<left0>.4s, v<right2>.4s
    umlal v<cross0>.2d, v<left_sum0>.2s, v<right_sum1>.2s
    sub v<cross0>.2d, v<cross0>.2d, v<accumulator0>.2d
    sub v<cross0>.2d, v<cross0>.2d, v<upper0>.2d
    add v<accumulator0>.2d, v<accumulator0>.2d, v<upper1>.2d
    usra v<accumulator0>.2d, v<cross1>.2d, #28
    sli v<wide1>.2d, v<accumulator0>.2d, #48
    ushr v<wide2>.2d, v<accumulator0>.2d, #16
    // Convolve column 5 with one coefficient in each lane.
    usra v<cross0>.2d, v<accumulator0>.2d, #28
    sli v<wide2>.2d, v<cross0>.2d, #12
    // Convolve column 6 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left3>.2s, v<right0>.2s
    umull2 v<upper1>.2d, v<left3>.4s, v<right0>.4s
    ext v<right_eval>.16b, v<right_sum0>.16b, v<right_sum0>.16b, #8
    umull2 v<cross1>.2d, v<left_sum1>.4s, v<right_eval>.4s
    umlal v<accumulator0>.2d, v<left2>.2s, v<right1>.2s
    umlal2 v<upper1>.2d, v<left2>.4s, v<right1>.4s
    ext v<right_eval>.16b, v<right_sum0>.16b, v<right_sum0>.16b, #8
    umlal v<cross1>.2d, v<left_sum1>.2s, v<right_eval>.2s
    umlal v<accumulator0>.2d, v<left1>.2s, v<right2>.2s
    umlal2 v<upper1>.2d, v<left1>.4s, v<right2>.4s
    ext v<right_eval>.16b, v<right_sum1>.16b, v<right_sum1>.16b, #8
    umlal2 v<cross1>.2d, v<left_sum0>.4s, v<right_eval>.4s
    umlal v<accumulator0>.2d, v<left0>.2s, v<right3>.2s
    umlal2 v<upper1>.2d, v<left0>.4s, v<right3>.4s
    ext v<right_eval>.16b, v<right_sum1>.16b, v<right_sum1>.16b, #8
    umlal v<cross1>.2d, v<left_sum0>.2s, v<right_eval>.2s
    sub v<cross1>.2d, v<cross1>.2d, v<accumulator0>.2d
    sub v<cross1>.2d, v<cross1>.2d, v<upper1>.2d
    add v<accumulator0>.2d, v<accumulator0>.2d, v<upper0>.2d
    usra v<accumulator0>.2d, v<cross0>.2d, #28
    sli v<wide2>.2d, v<accumulator0>.2d, #40
    ushr v<wide3>.2d, v<accumulator0>.2d, #24
    // Convolve column 7 with one coefficient in each lane.
    usra v<cross1>.2d, v<accumulator0>.2d, #28
    sli v<wide3>.2d, v<cross1>.2d, #4
    // Convolve column 8 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left4>.2s, v<right0>.2s
    umull2 v<upper0>.2d, v<left4>.4s, v<right0>.4s
    umull v<cross0>.2d, v<left_sum2>.2s, v<right_sum0>.2s
    umlal v<accumulator0>.2d, v<left3>.2s, v<right1>.2s
    umlal2 v<upper0>.2d, v<left3>.4s, v<right1>.4s
    umlal2 v<cross0>.2d, v<left_sum1>.4s, v<right_sum0>.4s
    umlal v<accumulator0>.2d, v<left2>.2s, v<right2>.2s
    umlal2 v<upper0>.2d, v<left2>.4s, v<right2>.4s
    umlal v<cross0>.2d, v<left_sum1>.2s, v<right_sum1>.2s
    umlal v<accumulator0>.2d, v<left1>.2s, v<right3>.2s
    umlal2 v<upper0>.2d, v<left1>.4s, v<right3>.4s
    umlal2 v<cross0>.2d, v<left_sum0>.4s, v<right_sum1>.4s
    umlal v<accumulator0>.2d, v<left0>.2s, v<right4>.2s
    umlal2 v<upper0>.2d, v<left0>.4s, v<right4>.4s
    umlal v<cross0>.2d, v<left_sum0>.2s, v<right_sum2>.2s
    sub v<cross0>.2d, v<cross0>.2d, v<accumulator0>.2d
    sub v<cross0>.2d, v<cross0>.2d, v<upper0>.2d
    add v<accumulator0>.2d, v<accumulator0>.2d, v<upper1>.2d
    usra v<accumulator0>.2d, v<cross1>.2d, #28
    sli v<wide3>.2d, v<accumulator0>.2d, #32
    // Convolve column 9 with one coefficient in each lane.
    usra v<cross0>.2d, v<accumulator0>.2d, #28
    sli v<wide3>.2d, v<cross0>.2d, #60
    ushr v<wide4>.2d, v<cross0>.2d, #4
    // Convolve column 10 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left5>.2s, v<right0>.2s
    umull2 v<upper1>.2d, v<left5>.4s, v<right0>.4s
    ext v<right_eval>.16b, v<right_sum0>.16b, v<right_sum0>.16b, #8
    umull2 v<cross1>.2d, v<left_sum2>.4s, v<right_eval>.4s
    umlal v<accumulator0>.2d, v<left4>.2s, v<right1>.2s
    umlal2 v<upper1>.2d, v<left4>.4s, v<right1>.4s
    ext v<right_eval>.16b, v<right_sum0>.16b, v<right_sum0>.16b, #8
    umlal v<cross1>.2d, v<left_sum2>.2s, v<right_eval>.2s
    umlal v<accumulator0>.2d, v<left3>.2s, v<right2>.2s
    umlal2 v<upper1>.2d, v<left3>.4s, v<right2>.4s
    ext v<right_eval>.16b, v<right_sum1>.16b, v<right_sum1>.16b, #8
    umlal2 v<cross1>.2d, v<left_sum1>.4s, v<right_eval>.4s
    umlal v<accumulator0>.2d, v<left2>.2s, v<right3>.2s
    umlal2 v<upper1>.2d, v<left2>.4s, v<right3>.4s
    ext v<right_eval>.16b, v<right_sum1>.16b, v<right_sum1>.16b, #8
    umlal v<cross1>.2d, v<left_sum1>.2s, v<right_eval>.2s
    umlal v<accumulator0>.2d, v<left1>.2s, v<right4>.2s
    umlal2 v<upper1>.2d, v<left1>.4s, v<right4>.4s
    ext v<right_eval>.16b, v<right_sum2>.16b, v<right_sum2>.16b, #8
    umlal2 v<cross1>.2d, v<left_sum0>.4s, v<right_eval>.4s
    umlal v<accumulator0>.2d, v<left0>.2s, v<right5>.2s
    umlal2 v<upper1>.2d, v<left0>.4s, v<right5>.4s
    ext v<right_eval>.16b, v<right_sum2>.16b, v<right_sum2>.16b, #8
    umlal v<cross1>.2d, v<left_sum0>.2s, v<right_eval>.2s
    sub v<cross1>.2d, v<cross1>.2d, v<accumulator0>.2d
    sub v<cross1>.2d, v<cross1>.2d, v<upper1>.2d
    add v<accumulator0>.2d, v<accumulator0>.2d, v<upper0>.2d
    usra v<accumulator0>.2d, v<cross0>.2d, #28
    sli v<wide4>.2d, v<accumulator0>.2d, #24
    // Convolve column 11 with one coefficient in each lane.
    usra v<cross1>.2d, v<accumulator0>.2d, #28
    sli v<wide4>.2d, v<cross1>.2d, #52
    ushr v<wide5>.2d, v<cross1>.2d, #12
    // Convolve column 12 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left5>.2s, v<right1>.2s
    umull2 v<upper0>.2d, v<left5>.4s, v<right1>.4s
    umull2 v<cross0>.2d, v<left_sum2>.4s, v<right_sum0>.4s
    umlal v<accumulator0>.2d, v<left4>.2s, v<right2>.2s
    umlal2 v<upper0>.2d, v<left4>.4s, v<right2>.4s
    umlal v<cross0>.2d, v<left_sum2>.2s, v<right_sum1>.2s
    umlal v<accumulator0>.2d, v<left3>.2s, v<right3>.2s
    umlal2 v<upper0>.2d, v<left3>.4s, v<right3>.4s
    umlal2 v<cross0>.2d, v<left_sum1>.4s, v<right_sum1>.4s
    umlal v<accumulator0>.2d, v<left2>.2s, v<right4>.2s
    umlal2 v<upper0>.2d, v<left2>.4s, v<right4>.4s
    umlal v<cross0>.2d, v<left_sum1>.2s, v<right_sum2>.2s
    umlal v<accumulator0>.2d, v<left1>.2s, v<right5>.2s
    umlal2 v<upper0>.2d, v<left1>.4s, v<right5>.4s
    umlal2 v<cross0>.2d, v<left_sum0>.4s, v<right_sum2>.4s
    sub v<cross0>.2d, v<cross0>.2d, v<accumulator0>.2d
    sub v<cross0>.2d, v<cross0>.2d, v<upper0>.2d
    add v<accumulator0>.2d, v<accumulator0>.2d, v<upper1>.2d
    usra v<accumulator0>.2d, v<cross1>.2d, #28
    sli v<wide5>.2d, v<accumulator0>.2d, #16
    // Convolve column 13 with one coefficient in each lane.
    usra v<cross0>.2d, v<accumulator0>.2d, #28
    sli v<wide5>.2d, v<cross0>.2d, #44
    mov x<scale_factor>, #0x30
    dup v<scale_factor>.4s, w<scale_factor>
    movi v<scale_mask>.2d, #0xffffffff
    uzp1 v<scale_even>.4s, v<wide0>.4s, v<wide0>.4s
    uzp2 v<scale_odd>.4s, v<wide0>.4s, v<wide0>.4s
    and v<folded0>.16b, v<wide5>.16b, v<scale_mask>.16b
    ushr v<scale_carry0>.2d, v<wide5>.2d, #32
    umlal v<folded0>.2d, v<scale_even>.2s, v<scale_factor>.2s
    umlal v<scale_carry0>.2d, v<scale_odd>.2s, v<scale_factor>.2s
    usra v<scale_carry0>.2d, v<folded0>.2d, #32
    sli v<folded0>.2d, v<scale_carry0>.2d, #32
    ushr v<wide6>.2d, v<cross0>.2d, #20
    // Convolve column 14 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left5>.2s, v<right2>.2s
    umull2 v<upper1>.2d, v<left5>.4s, v<right2>.4s
    ext v<right_eval>.16b, v<right_sum1>.16b, v<right_sum1>.16b, #8
    umull2 v<cross1>.2d, v<left_sum2>.4s, v<right_eval>.4s
    umlal v<accumulator0>.2d, v<left4>.2s, v<right3>.2s
    umlal2 v<upper1>.2d, v<left4>.4s, v<right3>.4s
    ext v<right_eval>.16b, v<right_sum1>.16b, v<right_sum1>.16b, #8
    umlal v<cross1>.2d, v<left_sum2>.2s, v<right_eval>.2s
    umlal v<accumulator0>.2d, v<left3>.2s, v<right4>.2s
    umlal2 v<upper1>.2d, v<left3>.4s, v<right4>.4s
    ext v<right_eval>.16b, v<right_sum2>.16b, v<right_sum2>.16b, #8
    umlal2 v<cross1>.2d, v<left_sum1>.4s, v<right_eval>.4s
    umlal v<accumulator0>.2d, v<left2>.2s, v<right5>.2s
    umlal2 v<upper1>.2d, v<left2>.4s, v<right5>.4s
    ext v<right_eval>.16b, v<right_sum2>.16b, v<right_sum2>.16b, #8
    umlal v<cross1>.2d, v<left_sum1>.2s, v<right_eval>.2s
    sub v<cross1>.2d, v<cross1>.2d, v<accumulator0>.2d
    sub v<cross1>.2d, v<cross1>.2d, v<upper1>.2d
    add v<accumulator0>.2d, v<accumulator0>.2d, v<upper0>.2d
    usra v<accumulator0>.2d, v<cross0>.2d, #28
    sli v<wide6>.2d, v<accumulator0>.2d, #8
    // Convolve column 15 with one coefficient in each lane.
    usra v<cross1>.2d, v<accumulator0>.2d, #28
    sli v<wide6>.2d, v<cross1>.2d, #36
    uzp1 v<scale_even>.4s, v<wide1>.4s, v<wide1>.4s
    uzp2 v<scale_odd>.4s, v<wide1>.4s, v<wide1>.4s
    and v<folded1>.16b, v<wide6>.16b, v<scale_mask>.16b
    ushr v<scale_carry1>.2d, v<wide6>.2d, #32
    umlal v<folded1>.2d, v<scale_even>.2s, v<scale_factor>.2s
    umlal v<scale_carry1>.2d, v<scale_odd>.2s, v<scale_factor>.2s
    usra v<folded1>.2d, v<scale_carry0>.2d, #32
    usra v<scale_carry1>.2d, v<folded1>.2d, #32
    sli v<folded1>.2d, v<scale_carry1>.2d, #32
    // Convolve column 16 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left5>.2s, v<right3>.2s
    umull2 v<upper0>.2d, v<left5>.4s, v<right3>.4s
    umull2 v<cross0>.2d, v<left_sum2>.4s, v<right_sum1>.4s
    umlal v<accumulator0>.2d, v<left4>.2s, v<right4>.2s
    umlal2 v<upper0>.2d, v<left4>.4s, v<right4>.4s
    umlal v<cross0>.2d, v<left_sum2>.2s, v<right_sum2>.2s
    umlal v<accumulator0>.2d, v<left3>.2s, v<right5>.2s
    umlal2 v<upper0>.2d, v<left3>.4s, v<right5>.4s
    umlal2 v<cross0>.2d, v<left_sum1>.4s, v<right_sum2>.4s
    sub v<cross0>.2d, v<cross0>.2d, v<accumulator0>.2d
    sub v<cross0>.2d, v<cross0>.2d, v<upper0>.2d
    add v<accumulator0>.2d, v<accumulator0>.2d, v<upper1>.2d
    usra v<accumulator0>.2d, v<cross1>.2d, #28
    orr v<wide7>.16b, v<accumulator0>.16b, v<accumulator0>.16b
    // Convolve column 17 with one coefficient in each lane.
    usra v<cross0>.2d, v<accumulator0>.2d, #28
    sli v<wide7>.2d, v<cross0>.2d, #28
    // Convolve column 18 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left5>.2s, v<right4>.2s
    umull2 v<upper1>.2d, v<left5>.4s, v<right4>.4s
    ext v<right_eval>.16b, v<right_sum2>.16b, v<right_sum2>.16b, #8
    umull2 v<cross1>.2d, v<left_sum2>.4s, v<right_eval>.4s
    umlal v<accumulator0>.2d, v<left4>.2s, v<right5>.2s
    umlal2 v<upper1>.2d, v<left4>.4s, v<right5>.4s
    ext v<right_eval>.16b, v<right_sum2>.16b, v<right_sum2>.16b, #8
    umlal v<cross1>.2d, v<left_sum2>.2s, v<right_eval>.2s
    sub v<cross1>.2d, v<cross1>.2d, v<accumulator0>.2d
    sub v<cross1>.2d, v<cross1>.2d, v<upper1>.2d
    add v<accumulator0>.2d, v<accumulator0>.2d, v<upper0>.2d
    usra v<accumulator0>.2d, v<cross0>.2d, #28
    sli v<wide7>.2d, v<accumulator0>.2d, #56
    uzp1 v<scale_even>.4s, v<wide2>.4s, v<wide2>.4s
    uzp2 v<scale_odd>.4s, v<wide2>.4s, v<wide2>.4s
    and v<folded2>.16b, v<wide7>.16b, v<scale_mask>.16b
    ushr v<scale_carry0>.2d, v<wide7>.2d, #32
    umlal v<folded2>.2d, v<scale_even>.2s, v<scale_factor>.2s
    umlal v<scale_carry0>.2d, v<scale_odd>.2s, v<scale_factor>.2s
    usra v<folded2>.2d, v<scale_carry1>.2d, #32
    usra v<scale_carry0>.2d, v<folded2>.2d, #32
    sli v<folded2>.2d, v<scale_carry0>.2d, #32
    ushr v<wide8>.2d, v<accumulator0>.2d, #8
    // Convolve column 19 with one coefficient in each lane.
    usra v<cross1>.2d, v<accumulator0>.2d, #28
    sli v<wide8>.2d, v<cross1>.2d, #20
    // Convolve column 20 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left5>.2s, v<right5>.2s
    umull2 v<upper0>.2d, v<left5>.4s, v<right5>.4s
    umull2 v<cross0>.2d, v<left_sum2>.4s, v<right_sum2>.4s
    sub v<cross0>.2d, v<cross0>.2d, v<accumulator0>.2d
    sub v<cross0>.2d, v<cross0>.2d, v<upper0>.2d
    add v<accumulator0>.2d, v<accumulator0>.2d, v<upper1>.2d
    usra v<accumulator0>.2d, v<cross1>.2d, #28
    sli v<wide8>.2d, v<accumulator0>.2d, #48
    uzp1 v<scale_even>.4s, v<wide3>.4s, v<wide3>.4s
    uzp2 v<scale_odd>.4s, v<wide3>.4s, v<wide3>.4s
    and v<folded3>.16b, v<wide8>.16b, v<scale_mask>.16b
    ushr v<scale_carry1>.2d, v<wide8>.2d, #32
    umlal v<folded3>.2d, v<scale_even>.2s, v<scale_factor>.2s
    umlal v<scale_carry1>.2d, v<scale_odd>.2s, v<scale_factor>.2s
    usra v<folded3>.2d, v<scale_carry0>.2d, #32
    usra v<scale_carry1>.2d, v<folded3>.2d, #32
    sli v<folded3>.2d, v<scale_carry1>.2d, #32
    ushr v<wide9>.2d, v<accumulator0>.2d, #16
    // Convolve column 21 with one coefficient in each lane.
    usra v<cross0>.2d, v<accumulator0>.2d, #28
    sli v<wide9>.2d, v<cross0>.2d, #12
    // Convolve column 22 with one coefficient in each lane.
    orr v<accumulator0>.16b, v<upper0>.16b, v<upper0>.16b
    usra v<accumulator0>.2d, v<cross0>.2d, #28
    sli v<wide9>.2d, v<accumulator0>.2d, #40
    uzp1 v<scale_even>.4s, v<wide4>.4s, v<wide4>.4s
    uzp2 v<scale_odd>.4s, v<wide4>.4s, v<wide4>.4s
    and v<folded4>.16b, v<wide9>.16b, v<scale_mask>.16b
    ushr v<scale_carry0>.2d, v<wide9>.2d, #32
    umlal v<folded4>.2d, v<scale_even>.2s, v<scale_factor>.2s
    umlal v<scale_carry0>.2d, v<scale_odd>.2s, v<scale_factor>.2s
    usra v<folded4>.2d, v<scale_carry1>.2d, #32
    usra v<scale_carry0>.2d, v<folded4>.2d, #32
    sli v<folded4>.2d, v<scale_carry0>.2d, #32
    ushr v<wide10>.2d, v<accumulator0>.2d, #24
    orr v<folded5>.16b, v<wide10>.16b, v<wide10>.16b
    usra v<folded5>.2d, v<scale_carry0>.2d, #32
    mov x<modulus_top_plus_one>, #0x30
    umov x<fold0>, v<folded0>.d[0]
    umov x<fold1>, v<folded1>.d[0]
    umov x<fold2>, v<folded2>.d[0]
    umov x<fold3>, v<folded3>.d[0]
    umov x<fold4>, v<folded4>.d[0]
    umov x<fold5>, v<folded5>.d[0]
    mul x<inject_low>, x<fold0>, x<modulus_top_plus_one>
    umulh x<inject_high>, x<fold0>, x<modulus_top_plus_one>
    adds x<fold5>, x<fold5>, x<inject_low>
    adc x<inject_high>, x<inject_high>, xzr
    and x<all_ones>, x<fold1>, x<fold2>
    and x<all_ones>, x<all_ones>, x<fold3>
    and x<all_ones>, x<all_ones>, x<fold4>
    and x<all_ones>, x<all_ones>, x<fold5>
    adds x<check_low>, x<all_ones>, #1
    adc x<check_top>, x<inject_high>, xzr
    cmp x<check_top>, #48
    csel x<top_remove>, x<modulus_top_plus_one>, xzr, cs
    adcs x<fold1>, x<fold1>, xzr
    adcs x<fold2>, x<fold2>, xzr
    adcs x<fold3>, x<fold3>, xzr
    adcs x<fold4>, x<fold4>, xzr
    adcs x<fold5>, x<fold5>, xzr
    adc x<inject_high>, x<inject_high>, xzr
    sub x<inject_high>, x<inject_high>, x<top_remove>
    stp x<fold1>, x<fold2>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<fold3>, x<fold4>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<fold5>, x<inject_high>, [x0, #32] // @slothy:writes=[field_buffers]
    umov x<fold0>, v<folded0>.d[1]
    umov x<fold1>, v<folded1>.d[1]
    umov x<fold2>, v<folded2>.d[1]
    umov x<fold3>, v<folded3>.d[1]
    umov x<fold4>, v<folded4>.d[1]
    umov x<fold5>, v<folded5>.d[1]
    mul x<inject_low>, x<fold0>, x<modulus_top_plus_one>
    umulh x<inject_high>, x<fold0>, x<modulus_top_plus_one>
    adds x<fold5>, x<fold5>, x<inject_low>
    adc x<inject_high>, x<inject_high>, xzr
    and x<all_ones>, x<fold1>, x<fold2>
    and x<all_ones>, x<all_ones>, x<fold3>
    and x<all_ones>, x<all_ones>, x<fold4>
    and x<all_ones>, x<all_ones>, x<fold5>
    adds x<check_low>, x<all_ones>, #1
    adc x<check_top>, x<inject_high>, xzr
    cmp x<check_top>, #48
    csel x<top_remove>, x<modulus_top_plus_one>, xzr, cs
    adcs x<fold1>, x<fold1>, xzr
    adcs x<fold2>, x<fold2>, xzr
    adcs x<fold3>, x<fold3>, xzr
    adcs x<fold4>, x<fold4>, xzr
    adcs x<fold5>, x<fold5>, xzr
    adc x<inject_high>, x<inject_high>, xzr
    sub x<inject_high>, x<inject_high>, x<top_remove>
    stp x<fold1>, x<fold2>, [x0, #48] // @slothy:writes=[field_buffers]
    stp x<fold3>, x<fold4>, [x0, #64] // @slothy:writes=[field_buffers]
    stp x<fold5>, x<inject_high>, [x0, #80] // @slothy:writes=[field_buffers]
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
