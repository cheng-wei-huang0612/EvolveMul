// @id: gf_fp2_3t2p324m1_xp2a1_montsqr_ulazy2p_ulazy2p__15
// @tags: fp2, montgomery, square, neon, radix28, ulazy2p-ulazy2p, paired-products, smaller-frame, paired-word-quotient, read-only-controls, shift-word-fold
// @parent: gf_fp2_3t2p324m1_xp2a1_montsqr_ulazy2p_ulazy2p__14
// @note: Form each bit-320 fold word using a full-width vector triple and unsigned carries.

// x0 = out, x1 = a. Inputs and outputs use [0,2p). R = 2^384.
// The real coefficient comes first, with little-endian 64-bit words.
.text
.p2align 6
.global fe3t2p324m1_xp2a1_montsqr_ulazy2p_ulazy2p
.type fe3t2p324m1_xp2a1_montsqr_ulazy2p_ulazy2p, %function
fe3t2p324m1_xp2a1_montsqr_ulazy2p_ulazy2p:
    stp d8, d9, [sp, #-64]!
    stp d10, d11, [sp, #16]
    stp d12, d13, [sp, #32]
    stp d14, d15, [sp, #48]
    adrp x3, .Lmont_controls28
    add x3, x3, :lo12:.Lmont_controls28
    ldp q28, q29, [x3]
    ldp q30, q31, [x3, #32]
slothy_zone0_begin:
    // Form (a0+a1)*(a0-a1) and 2*a0*a1 modulo p in separate lanes.
    ldr q<raw0>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr q<raw1>, [x1, #16] // @slothy:reads=[field_buffers]
    ldr q<raw2>, [x1, #32] // @slothy:reads=[field_buffers]
    tbl v<digit>.16b, {v<raw0>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<a0>.16b, v<digit>.16b, v30.16b
    ext v<window>.16b, v<raw0>.16b, v<raw1>.16b, #14
    tbl v<digit>.16b, {v<window>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<a1>.16b, v<digit>.16b, v30.16b
    ext v<window>.16b, v<raw1>.16b, v<raw2>.16b, #12
    tbl v<digit>.16b, {v<window>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<a2>.16b, v<digit>.16b, v30.16b
    ldr q<raw0>, [x1, #48] // @slothy:reads=[field_buffers]
    ldr q<raw1>, [x1, #64] // @slothy:reads=[field_buffers]
    ldr q<raw2>, [x1, #80] // @slothy:reads=[field_buffers]
    tbl v<digit>.16b, {v<raw0>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<b0>.16b, v<digit>.16b, v30.16b
    ext v<window>.16b, v<raw0>.16b, v<raw1>.16b, #14
    tbl v<digit>.16b, {v<window>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<b1>.16b, v<digit>.16b, v30.16b
    ext v<window>.16b, v<raw1>.16b, v<raw2>.16b, #12
    tbl v<digit>.16b, {v<window>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<b2>.16b, v<digit>.16b, v30.16b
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
    add v<difference1>.4s, v<difference1>.4s, v31.4s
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
    shl v<triple_low>.2d, v<wide0>.2d, #1
    add v<triple_low>.2d, v<triple_low>.2d, v<wide0>.2d
    ushr v<triple_high>.2d, v<wide0>.2d, #63
    cmhi v<triple_carry>.2d, v<wide0>.2d, v<triple_low>.2d
    sub v<triple_high>.2d, v<triple_high>.2d, v<triple_carry>.2d
    shl v<scaled_high>.2d, v<triple_high>.2d, #4
    sri v<scaled_high>.2d, v<triple_low>.2d, #60
    shl v<scaled_low>.2d, v<triple_low>.2d, #4
    add v<folded0>.2d, v<wide5>.2d, v<scaled_low>.2d
    cmhi v<fold_generate>.2d, v<wide5>.2d, v<folded0>.2d
    sub v<scale_carry0>.2d, v<scaled_high>.2d, v<fold_generate>.2d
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
    shl v<triple_low>.2d, v<wide1>.2d, #1
    add v<triple_low>.2d, v<triple_low>.2d, v<wide1>.2d
    ushr v<triple_high>.2d, v<wide1>.2d, #63
    cmhi v<triple_carry>.2d, v<wide1>.2d, v<triple_low>.2d
    sub v<triple_high>.2d, v<triple_high>.2d, v<triple_carry>.2d
    shl v<scaled_high>.2d, v<triple_high>.2d, #4
    sri v<scaled_high>.2d, v<triple_low>.2d, #60
    shl v<scaled_low>.2d, v<triple_low>.2d, #4
    add v<first_sum>.2d, v<wide6>.2d, v<scaled_low>.2d
    cmhi v<fold_generate>.2d, v<wide6>.2d, v<first_sum>.2d
    sub v<scale_carry1>.2d, v<scaled_high>.2d, v<fold_generate>.2d
    add v<folded1>.2d, v<first_sum>.2d, v<scale_carry0>.2d
    cmhi v<fold_generate>.2d, v<first_sum>.2d, v<folded1>.2d
    sub v<scale_carry1>.2d, v<scale_carry1>.2d, v<fold_generate>.2d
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
    shl v<triple_low>.2d, v<wide2>.2d, #1
    add v<triple_low>.2d, v<triple_low>.2d, v<wide2>.2d
    ushr v<triple_high>.2d, v<wide2>.2d, #63
    cmhi v<triple_carry>.2d, v<wide2>.2d, v<triple_low>.2d
    sub v<triple_high>.2d, v<triple_high>.2d, v<triple_carry>.2d
    shl v<scaled_high>.2d, v<triple_high>.2d, #4
    sri v<scaled_high>.2d, v<triple_low>.2d, #60
    shl v<scaled_low>.2d, v<triple_low>.2d, #4
    add v<first_sum>.2d, v<wide7>.2d, v<scaled_low>.2d
    cmhi v<fold_generate>.2d, v<wide7>.2d, v<first_sum>.2d
    sub v<scale_carry0>.2d, v<scaled_high>.2d, v<fold_generate>.2d
    add v<folded2>.2d, v<first_sum>.2d, v<scale_carry1>.2d
    cmhi v<fold_generate>.2d, v<first_sum>.2d, v<folded2>.2d
    sub v<scale_carry0>.2d, v<scale_carry0>.2d, v<fold_generate>.2d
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
    shl v<triple_low>.2d, v<wide3>.2d, #1
    add v<triple_low>.2d, v<triple_low>.2d, v<wide3>.2d
    ushr v<triple_high>.2d, v<wide3>.2d, #63
    cmhi v<triple_carry>.2d, v<wide3>.2d, v<triple_low>.2d
    sub v<triple_high>.2d, v<triple_high>.2d, v<triple_carry>.2d
    shl v<scaled_high>.2d, v<triple_high>.2d, #4
    sri v<scaled_high>.2d, v<triple_low>.2d, #60
    shl v<scaled_low>.2d, v<triple_low>.2d, #4
    add v<first_sum>.2d, v<wide8>.2d, v<scaled_low>.2d
    cmhi v<fold_generate>.2d, v<wide8>.2d, v<first_sum>.2d
    sub v<scale_carry1>.2d, v<scaled_high>.2d, v<fold_generate>.2d
    add v<folded3>.2d, v<first_sum>.2d, v<scale_carry0>.2d
    cmhi v<fold_generate>.2d, v<first_sum>.2d, v<folded3>.2d
    sub v<scale_carry1>.2d, v<scale_carry1>.2d, v<fold_generate>.2d
    ushr v<wide9>.2d, v<accumulator0>.2d, #16
    // Convolve column 21 with one coefficient in each lane.
    usra v<cross0>.2d, v<accumulator0>.2d, #28
    sli v<wide9>.2d, v<cross0>.2d, #12
    // Convolve column 22 with one coefficient in each lane.
    orr v<accumulator0>.16b, v<upper0>.16b, v<upper0>.16b
    usra v<accumulator0>.2d, v<cross0>.2d, #28
    sli v<wide9>.2d, v<accumulator0>.2d, #40
    shl v<triple_low>.2d, v<wide4>.2d, #1
    add v<triple_low>.2d, v<triple_low>.2d, v<wide4>.2d
    ushr v<triple_high>.2d, v<wide4>.2d, #63
    cmhi v<triple_carry>.2d, v<wide4>.2d, v<triple_low>.2d
    sub v<triple_high>.2d, v<triple_high>.2d, v<triple_carry>.2d
    shl v<scaled_high>.2d, v<triple_high>.2d, #4
    sri v<scaled_high>.2d, v<triple_low>.2d, #60
    shl v<scaled_low>.2d, v<triple_low>.2d, #4
    add v<first_sum>.2d, v<wide9>.2d, v<scaled_low>.2d
    cmhi v<fold_generate>.2d, v<wide9>.2d, v<first_sum>.2d
    sub v<scale_carry0>.2d, v<scaled_high>.2d, v<fold_generate>.2d
    add v<folded4>.2d, v<first_sum>.2d, v<scale_carry1>.2d
    cmhi v<fold_generate>.2d, v<first_sum>.2d, v<folded4>.2d
    sub v<scale_carry0>.2d, v<scale_carry0>.2d, v<fold_generate>.2d
    ushr v<wide10>.2d, v<accumulator0>.2d, #24
    add v<folded5>.2d, v<wide10>.2d, v<scale_carry0>.2d
    uzp1 v<low_halves>.4s, v<folded0>.4s, v<folded0>.4s
    uzp2 v<high_halves>.4s, v<folded0>.4s, v<folded0>.4s
    umull v<scaled_low>.2d, v<low_halves>.2s, v<scale_factor>.2s
    umull v<scaled_high>.2d, v<high_halves>.2s, v<scale_factor>.2s
    usra v<scaled_high>.2d, v<scaled_low>.2d, #32
    sli v<scaled_low>.2d, v<scaled_high>.2d, #32
    ushr v<scaled_high>.2d, v<scaled_high>.2d, #32
    add v<end_word>.2d, v<folded5>.2d, v<scaled_low>.2d
    cmhi v<end_carry>.2d, v<folded5>.2d, v<end_word>.2d
    sub v<scaling_top>.2d, v<scaled_high>.2d, v<end_carry>.2d
    zip1 v<store_pair>.2d, v<folded1>.2d, v<folded2>.2d
    str q<store_pair>, [x0, #0] // @slothy:writes=[field_buffers]
    zip2 v<store_pair>.2d, v<folded1>.2d, v<folded2>.2d
    str q<store_pair>, [x0, #48] // @slothy:writes=[field_buffers]
    zip1 v<store_pair>.2d, v<folded3>.2d, v<folded4>.2d
    str q<store_pair>, [x0, #16] // @slothy:writes=[field_buffers]
    zip2 v<store_pair>.2d, v<folded3>.2d, v<folded4>.2d
    str q<store_pair>, [x0, #64] // @slothy:writes=[field_buffers]
    zip1 v<store_pair>.2d, v<end_word>.2d, v<scaling_top>.2d
    str q<store_pair>, [x0, #32] // @slothy:writes=[field_buffers]
    zip2 v<store_pair>.2d, v<end_word>.2d, v<scaling_top>.2d
    str q<store_pair>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone0_end:

    ldp d14, d15, [sp, #48]
    ldp d12, d13, [sp, #32]
    ldp d10, d11, [sp, #16]
    ldp d8, d9, [sp], #64
    ret
.size fe3t2p324m1_xp2a1_montsqr_ulazy2p_ulazy2p, .-fe3t2p324m1_xp2a1_montsqr_ulazy2p_ulazy2p
.section .rodata
.p2align 6
.Lmont_controls28:
.quad 0x0605040303020100, 0x0d0c0b0a0a090807
.quad 0xfffffffc00000000, 0xfffffffc00000000
.quad 0x0fffffff0fffffff, 0x0fffffff0fffffff
.quad 0x1ffffffe1ffffffe, 0x1ffffffe1ffffffe
.section .note.GNU-stack,"",%progbits
