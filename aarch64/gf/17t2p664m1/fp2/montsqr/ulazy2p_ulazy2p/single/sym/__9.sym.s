// @id: gf_fp2_17t2p664m1_xp2a1_montsqr_ulazy2p_ulazy2p__9
// @tags: fp2, montgomery, square, neon, radix28, lazy-output, signed-triangular, streamed-diagonal-sum
// @parent: gf_fp2_17t2p664m1_xp2a1_montsqr_ulazy2p_ulazy2p__0
// @note: Interpolate from three squares and add p only when the real quotient is negative. Subtract each diagonal sum as the native square retires its corresponding limb.

// x0 = out, x1 = a. Inputs and outputs are in [0,2p), with 11 words per coefficient.
.text
.p2align 6
.global fe17t2p664m1_xp2a1_montsqr_ulazy2p_ulazy2p
.type fe17t2p664m1_xp2a1_montsqr_ulazy2p_ulazy2p, %function
fe17t2p664m1_xp2a1_montsqr_ulazy2p_ulazy2p:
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
    movi v<radix_mask>.16b, #255
    ushr v<radix_mask>.4s, v<radix_mask>.4s, #4
    movi v<input_zero>.16b, #0
    ldr q<raw0>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr q<raw1>, [x1, #16] // @slothy:reads=[field_buffers]
    ldr q<raw2>, [x1, #32] // @slothy:reads=[field_buffers]
    ldr q<raw3>, [x1, #48] // @slothy:reads=[field_buffers]
    ldr q<raw4>, [x1, #64] // @slothy:reads=[field_buffers]
    ldr d<raw5>, [x1, #80] // @slothy:reads=[field_buffers]
    ext v<second>.16b, v<raw0>.16b, v<raw0>.16b, #7
    zip1 v<pairs>.2d, v<raw0>.2d, v<second>.2d
    ushr v<odd_digits>.2d, v<pairs>.2d, #28
    trn1 v<digit>.4s, v<pairs>.4s, v<odd_digits>.4s
    and v<a0>.16b, v<digit>.16b, v<radix_mask>.16b
    ext v<window>.16b, v<raw0>.16b, v<raw1>.16b, #14
    ext v<second>.16b, v<window>.16b, v<window>.16b, #7
    zip1 v<pairs>.2d, v<window>.2d, v<second>.2d
    ushr v<odd_digits>.2d, v<pairs>.2d, #28
    trn1 v<digit>.4s, v<pairs>.4s, v<odd_digits>.4s
    and v<a1>.16b, v<digit>.16b, v<radix_mask>.16b
    ext v<window>.16b, v<raw1>.16b, v<raw2>.16b, #12
    ext v<second>.16b, v<window>.16b, v<window>.16b, #7
    zip1 v<pairs>.2d, v<window>.2d, v<second>.2d
    ushr v<odd_digits>.2d, v<pairs>.2d, #28
    trn1 v<digit>.4s, v<pairs>.4s, v<odd_digits>.4s
    and v<a2>.16b, v<digit>.16b, v<radix_mask>.16b
    ext v<window>.16b, v<raw2>.16b, v<raw3>.16b, #10
    ext v<second>.16b, v<window>.16b, v<window>.16b, #7
    zip1 v<pairs>.2d, v<window>.2d, v<second>.2d
    ushr v<odd_digits>.2d, v<pairs>.2d, #28
    trn1 v<digit>.4s, v<pairs>.4s, v<odd_digits>.4s
    and v<a3>.16b, v<digit>.16b, v<radix_mask>.16b
    ext v<window>.16b, v<raw3>.16b, v<raw4>.16b, #8
    ext v<second>.16b, v<window>.16b, v<window>.16b, #7
    zip1 v<pairs>.2d, v<window>.2d, v<second>.2d
    ushr v<odd_digits>.2d, v<pairs>.2d, #28
    trn1 v<digit>.4s, v<pairs>.4s, v<odd_digits>.4s
    and v<a4>.16b, v<digit>.16b, v<radix_mask>.16b
    ext v<window>.16b, v<raw4>.16b, v<raw5>.16b, #6
    ext v<second>.16b, v<window>.16b, v<window>.16b, #7
    zip1 v<pairs>.2d, v<window>.2d, v<second>.2d
    ushr v<odd_digits>.2d, v<pairs>.2d, #28
    trn1 v<digit>.4s, v<pairs>.4s, v<odd_digits>.4s
    and v<a5>.16b, v<digit>.16b, v<radix_mask>.16b
    ldr q<raw0>, [x1, #88] // @slothy:reads=[field_buffers]
    ldr q<raw1>, [x1, #104] // @slothy:reads=[field_buffers]
    ldr q<raw2>, [x1, #120] // @slothy:reads=[field_buffers]
    ldr q<raw3>, [x1, #136] // @slothy:reads=[field_buffers]
    ldr q<raw4>, [x1, #152] // @slothy:reads=[field_buffers]
    ldr d<raw5>, [x1, #168] // @slothy:reads=[field_buffers]
    ext v<second>.16b, v<raw0>.16b, v<raw0>.16b, #7
    zip1 v<pairs>.2d, v<raw0>.2d, v<second>.2d
    ushr v<odd_digits>.2d, v<pairs>.2d, #28
    trn1 v<digit>.4s, v<pairs>.4s, v<odd_digits>.4s
    and v<b0>.16b, v<digit>.16b, v<radix_mask>.16b
    ext v<window>.16b, v<raw0>.16b, v<raw1>.16b, #14
    ext v<second>.16b, v<window>.16b, v<window>.16b, #7
    zip1 v<pairs>.2d, v<window>.2d, v<second>.2d
    ushr v<odd_digits>.2d, v<pairs>.2d, #28
    trn1 v<digit>.4s, v<pairs>.4s, v<odd_digits>.4s
    and v<b1>.16b, v<digit>.16b, v<radix_mask>.16b
    ext v<window>.16b, v<raw1>.16b, v<raw2>.16b, #12
    ext v<second>.16b, v<window>.16b, v<window>.16b, #7
    zip1 v<pairs>.2d, v<window>.2d, v<second>.2d
    ushr v<odd_digits>.2d, v<pairs>.2d, #28
    trn1 v<digit>.4s, v<pairs>.4s, v<odd_digits>.4s
    and v<b2>.16b, v<digit>.16b, v<radix_mask>.16b
    ext v<window>.16b, v<raw2>.16b, v<raw3>.16b, #10
    ext v<second>.16b, v<window>.16b, v<window>.16b, #7
    zip1 v<pairs>.2d, v<window>.2d, v<second>.2d
    ushr v<odd_digits>.2d, v<pairs>.2d, #28
    trn1 v<digit>.4s, v<pairs>.4s, v<odd_digits>.4s
    and v<b3>.16b, v<digit>.16b, v<radix_mask>.16b
    ext v<window>.16b, v<raw3>.16b, v<raw4>.16b, #8
    ext v<second>.16b, v<window>.16b, v<window>.16b, #7
    zip1 v<pairs>.2d, v<window>.2d, v<second>.2d
    ushr v<odd_digits>.2d, v<pairs>.2d, #28
    trn1 v<digit>.4s, v<pairs>.4s, v<odd_digits>.4s
    and v<b4>.16b, v<digit>.16b, v<radix_mask>.16b
    ext v<window>.16b, v<raw4>.16b, v<raw5>.16b, #6
    ext v<second>.16b, v<window>.16b, v<window>.16b, #7
    zip1 v<pairs>.2d, v<window>.2d, v<second>.2d
    ushr v<odd_digits>.2d, v<pairs>.2d, #28
    trn1 v<digit>.4s, v<pairs>.4s, v<odd_digits>.4s
    and v<b5>.16b, v<digit>.16b, v<radix_mask>.16b
    zip1 v<left0>.4s, v<a0>.4s, v<b0>.4s
    zip2 v<left1>.4s, v<a0>.4s, v<b0>.4s
    zip1 v<left2>.4s, v<a1>.4s, v<b1>.4s
    zip2 v<left3>.4s, v<a1>.4s, v<b1>.4s
    zip1 v<left4>.4s, v<a2>.4s, v<b2>.4s
    zip2 v<left5>.4s, v<a2>.4s, v<b2>.4s
    zip1 v<left6>.4s, v<a3>.4s, v<b3>.4s
    zip2 v<left7>.4s, v<a3>.4s, v<b3>.4s
    zip1 v<left8>.4s, v<a4>.4s, v<b4>.4s
    zip2 v<left9>.4s, v<a4>.4s, v<b4>.4s
    zip1 v<left10>.4s, v<a5>.4s, v<b5>.4s
    zip2 v<left11>.4s, v<a5>.4s, v<b5>.4s
    // Convolve column 0 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left0>.2s, v<left0>.2s
    orr v<wide0>.16b, v<accumulator0>.16b, v<accumulator0>.16b
    // Convolve column 1 with one coefficient in each lane.
    ext v<square_swap>.16b, v<left0>.16b, v<left0>.16b, #8
    umull2 v<accumulator1>.2d, v<left0>.4s, v<square_swap>.4s
    shl v<accumulator1>.2d, v<accumulator1>.2d, #1
    usra v<accumulator1>.2d, v<accumulator0>.2d, #28
    sli v<wide0>.2d, v<accumulator1>.2d, #28
    // Convolve column 2 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left1>.2s, v<left0>.2s
    shl v<accumulator0>.2d, v<accumulator0>.2d, #1
    umlal2 v<accumulator0>.2d, v<left0>.4s, v<left0>.4s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #28
    sli v<wide0>.2d, v<accumulator0>.2d, #56
    ushr v<wide1>.2d, v<accumulator0>.2d, #8
    // Convolve column 3 with one coefficient in each lane.
    ext v<square_swap>.16b, v<left0>.16b, v<left0>.16b, #8
    umull2 v<accumulator1>.2d, v<left1>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left1>.2s, v<square_swap>.2s
    shl v<accumulator1>.2d, v<accumulator1>.2d, #1
    usra v<accumulator1>.2d, v<accumulator0>.2d, #28
    sli v<wide1>.2d, v<accumulator1>.2d, #20
    // Convolve column 4 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left2>.2s, v<left0>.2s
    umlal2 v<accumulator0>.2d, v<left1>.4s, v<left0>.4s
    shl v<accumulator0>.2d, v<accumulator0>.2d, #1
    umlal v<accumulator0>.2d, v<left1>.2s, v<left1>.2s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #28
    sli v<wide1>.2d, v<accumulator0>.2d, #48
    ushr v<wide2>.2d, v<accumulator0>.2d, #16
    // Convolve column 5 with one coefficient in each lane.
    ext v<square_swap>.16b, v<left0>.16b, v<left0>.16b, #8
    umull2 v<accumulator1>.2d, v<left2>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left2>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left1>.16b, v<left1>.16b, #8
    umlal2 v<accumulator1>.2d, v<left1>.4s, v<square_swap>.4s
    shl v<accumulator1>.2d, v<accumulator1>.2d, #1
    usra v<accumulator1>.2d, v<accumulator0>.2d, #28
    sli v<wide2>.2d, v<accumulator1>.2d, #12
    // Convolve column 6 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left3>.2s, v<left0>.2s
    umlal2 v<accumulator0>.2d, v<left2>.4s, v<left0>.4s
    umlal v<accumulator0>.2d, v<left2>.2s, v<left1>.2s
    shl v<accumulator0>.2d, v<accumulator0>.2d, #1
    umlal2 v<accumulator0>.2d, v<left1>.4s, v<left1>.4s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #28
    sli v<wide2>.2d, v<accumulator0>.2d, #40
    ushr v<wide3>.2d, v<accumulator0>.2d, #24
    // Convolve column 7 with one coefficient in each lane.
    ext v<square_swap>.16b, v<left0>.16b, v<left0>.16b, #8
    umull2 v<accumulator1>.2d, v<left3>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left3>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left1>.16b, v<left1>.16b, #8
    umlal2 v<accumulator1>.2d, v<left2>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left2>.2s, v<square_swap>.2s
    shl v<accumulator1>.2d, v<accumulator1>.2d, #1
    usra v<accumulator1>.2d, v<accumulator0>.2d, #28
    sli v<wide3>.2d, v<accumulator1>.2d, #4
    // Convolve column 8 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left4>.2s, v<left0>.2s
    umlal2 v<accumulator0>.2d, v<left3>.4s, v<left0>.4s
    umlal v<accumulator0>.2d, v<left3>.2s, v<left1>.2s
    umlal2 v<accumulator0>.2d, v<left2>.4s, v<left1>.4s
    shl v<accumulator0>.2d, v<accumulator0>.2d, #1
    umlal v<accumulator0>.2d, v<left2>.2s, v<left2>.2s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #28
    sli v<wide3>.2d, v<accumulator0>.2d, #32
    // Convolve column 9 with one coefficient in each lane.
    ext v<square_swap>.16b, v<left0>.16b, v<left0>.16b, #8
    umull2 v<accumulator1>.2d, v<left4>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left4>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left1>.16b, v<left1>.16b, #8
    umlal2 v<accumulator1>.2d, v<left3>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left3>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left2>.16b, v<left2>.16b, #8
    umlal2 v<accumulator1>.2d, v<left2>.4s, v<square_swap>.4s
    shl v<accumulator1>.2d, v<accumulator1>.2d, #1
    usra v<accumulator1>.2d, v<accumulator0>.2d, #28
    sli v<wide3>.2d, v<accumulator1>.2d, #60
    ushr v<wide4>.2d, v<accumulator1>.2d, #4
    // Convolve column 10 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left5>.2s, v<left0>.2s
    umlal2 v<accumulator0>.2d, v<left4>.4s, v<left0>.4s
    umlal v<accumulator0>.2d, v<left4>.2s, v<left1>.2s
    umlal2 v<accumulator0>.2d, v<left3>.4s, v<left1>.4s
    umlal v<accumulator0>.2d, v<left3>.2s, v<left2>.2s
    shl v<accumulator0>.2d, v<accumulator0>.2d, #1
    umlal2 v<accumulator0>.2d, v<left2>.4s, v<left2>.4s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #28
    sli v<wide4>.2d, v<accumulator0>.2d, #24
    // Convolve column 11 with one coefficient in each lane.
    ext v<square_swap>.16b, v<left0>.16b, v<left0>.16b, #8
    umull2 v<accumulator1>.2d, v<left5>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left5>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left1>.16b, v<left1>.16b, #8
    umlal2 v<accumulator1>.2d, v<left4>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left4>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left2>.16b, v<left2>.16b, #8
    umlal2 v<accumulator1>.2d, v<left3>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left3>.2s, v<square_swap>.2s
    shl v<accumulator1>.2d, v<accumulator1>.2d, #1
    usra v<accumulator1>.2d, v<accumulator0>.2d, #28
    sli v<wide4>.2d, v<accumulator1>.2d, #52
    ushr v<wide5>.2d, v<accumulator1>.2d, #12
    // Convolve column 12 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left6>.2s, v<left0>.2s
    umlal2 v<accumulator0>.2d, v<left5>.4s, v<left0>.4s
    umlal v<accumulator0>.2d, v<left5>.2s, v<left1>.2s
    umlal2 v<accumulator0>.2d, v<left4>.4s, v<left1>.4s
    umlal v<accumulator0>.2d, v<left4>.2s, v<left2>.2s
    umlal2 v<accumulator0>.2d, v<left3>.4s, v<left2>.4s
    shl v<accumulator0>.2d, v<accumulator0>.2d, #1
    umlal v<accumulator0>.2d, v<left3>.2s, v<left3>.2s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #28
    sli v<wide5>.2d, v<accumulator0>.2d, #16
    // Convolve column 13 with one coefficient in each lane.
    ext v<square_swap>.16b, v<left0>.16b, v<left0>.16b, #8
    umull2 v<accumulator1>.2d, v<left6>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left6>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left1>.16b, v<left1>.16b, #8
    umlal2 v<accumulator1>.2d, v<left5>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left5>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left2>.16b, v<left2>.16b, #8
    umlal2 v<accumulator1>.2d, v<left4>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left4>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left3>.16b, v<left3>.16b, #8
    umlal2 v<accumulator1>.2d, v<left3>.4s, v<square_swap>.4s
    shl v<accumulator1>.2d, v<accumulator1>.2d, #1
    usra v<accumulator1>.2d, v<accumulator0>.2d, #28
    sli v<wide5>.2d, v<accumulator1>.2d, #44
    ushr v<wide6>.2d, v<accumulator1>.2d, #20
    // Convolve column 14 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left7>.2s, v<left0>.2s
    umlal2 v<accumulator0>.2d, v<left6>.4s, v<left0>.4s
    umlal v<accumulator0>.2d, v<left6>.2s, v<left1>.2s
    umlal2 v<accumulator0>.2d, v<left5>.4s, v<left1>.4s
    umlal v<accumulator0>.2d, v<left5>.2s, v<left2>.2s
    umlal2 v<accumulator0>.2d, v<left4>.4s, v<left2>.4s
    umlal v<accumulator0>.2d, v<left4>.2s, v<left3>.2s
    shl v<accumulator0>.2d, v<accumulator0>.2d, #1
    umlal2 v<accumulator0>.2d, v<left3>.4s, v<left3>.4s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #28
    sli v<wide6>.2d, v<accumulator0>.2d, #8
    // Convolve column 15 with one coefficient in each lane.
    ext v<square_swap>.16b, v<left0>.16b, v<left0>.16b, #8
    umull2 v<accumulator1>.2d, v<left7>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left7>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left1>.16b, v<left1>.16b, #8
    umlal2 v<accumulator1>.2d, v<left6>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left6>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left2>.16b, v<left2>.16b, #8
    umlal2 v<accumulator1>.2d, v<left5>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left5>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left3>.16b, v<left3>.16b, #8
    umlal2 v<accumulator1>.2d, v<left4>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left4>.2s, v<square_swap>.2s
    shl v<accumulator1>.2d, v<accumulator1>.2d, #1
    usra v<accumulator1>.2d, v<accumulator0>.2d, #28
    sli v<wide6>.2d, v<accumulator1>.2d, #36
    // Convolve column 16 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left8>.2s, v<left0>.2s
    umlal2 v<accumulator0>.2d, v<left7>.4s, v<left0>.4s
    umlal v<accumulator0>.2d, v<left7>.2s, v<left1>.2s
    umlal2 v<accumulator0>.2d, v<left6>.4s, v<left1>.4s
    umlal v<accumulator0>.2d, v<left6>.2s, v<left2>.2s
    umlal2 v<accumulator0>.2d, v<left5>.4s, v<left2>.4s
    umlal v<accumulator0>.2d, v<left5>.2s, v<left3>.2s
    umlal2 v<accumulator0>.2d, v<left4>.4s, v<left3>.4s
    shl v<accumulator0>.2d, v<accumulator0>.2d, #1
    umlal v<accumulator0>.2d, v<left4>.2s, v<left4>.2s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #28
    orr v<wide7>.16b, v<accumulator0>.16b, v<accumulator0>.16b
    // Convolve column 17 with one coefficient in each lane.
    ext v<square_swap>.16b, v<left0>.16b, v<left0>.16b, #8
    umull2 v<accumulator1>.2d, v<left8>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left8>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left1>.16b, v<left1>.16b, #8
    umlal2 v<accumulator1>.2d, v<left7>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left7>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left2>.16b, v<left2>.16b, #8
    umlal2 v<accumulator1>.2d, v<left6>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left6>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left3>.16b, v<left3>.16b, #8
    umlal2 v<accumulator1>.2d, v<left5>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left5>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left4>.16b, v<left4>.16b, #8
    umlal2 v<accumulator1>.2d, v<left4>.4s, v<square_swap>.4s
    shl v<accumulator1>.2d, v<accumulator1>.2d, #1
    usra v<accumulator1>.2d, v<accumulator0>.2d, #28
    sli v<wide7>.2d, v<accumulator1>.2d, #28
    // Convolve column 18 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left9>.2s, v<left0>.2s
    umlal2 v<accumulator0>.2d, v<left8>.4s, v<left0>.4s
    umlal v<accumulator0>.2d, v<left8>.2s, v<left1>.2s
    umlal2 v<accumulator0>.2d, v<left7>.4s, v<left1>.4s
    umlal v<accumulator0>.2d, v<left7>.2s, v<left2>.2s
    umlal2 v<accumulator0>.2d, v<left6>.4s, v<left2>.4s
    umlal v<accumulator0>.2d, v<left6>.2s, v<left3>.2s
    umlal2 v<accumulator0>.2d, v<left5>.4s, v<left3>.4s
    umlal v<accumulator0>.2d, v<left5>.2s, v<left4>.2s
    shl v<accumulator0>.2d, v<accumulator0>.2d, #1
    umlal2 v<accumulator0>.2d, v<left4>.4s, v<left4>.4s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #28
    sli v<wide7>.2d, v<accumulator0>.2d, #56
    ushr v<wide8>.2d, v<accumulator0>.2d, #8
    // Convolve column 19 with one coefficient in each lane.
    ext v<square_swap>.16b, v<left0>.16b, v<left0>.16b, #8
    umull2 v<accumulator1>.2d, v<left9>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left9>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left1>.16b, v<left1>.16b, #8
    umlal2 v<accumulator1>.2d, v<left8>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left8>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left2>.16b, v<left2>.16b, #8
    umlal2 v<accumulator1>.2d, v<left7>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left7>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left3>.16b, v<left3>.16b, #8
    umlal2 v<accumulator1>.2d, v<left6>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left6>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left4>.16b, v<left4>.16b, #8
    umlal2 v<accumulator1>.2d, v<left5>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left5>.2s, v<square_swap>.2s
    shl v<accumulator1>.2d, v<accumulator1>.2d, #1
    usra v<accumulator1>.2d, v<accumulator0>.2d, #28
    sli v<wide8>.2d, v<accumulator1>.2d, #20
    // Convolve column 20 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left10>.2s, v<left0>.2s
    umlal2 v<accumulator0>.2d, v<left9>.4s, v<left0>.4s
    umlal v<accumulator0>.2d, v<left9>.2s, v<left1>.2s
    umlal2 v<accumulator0>.2d, v<left8>.4s, v<left1>.4s
    umlal v<accumulator0>.2d, v<left8>.2s, v<left2>.2s
    umlal2 v<accumulator0>.2d, v<left7>.4s, v<left2>.4s
    umlal v<accumulator0>.2d, v<left7>.2s, v<left3>.2s
    umlal2 v<accumulator0>.2d, v<left6>.4s, v<left3>.4s
    umlal v<accumulator0>.2d, v<left6>.2s, v<left4>.2s
    umlal2 v<accumulator0>.2d, v<left5>.4s, v<left4>.4s
    shl v<accumulator0>.2d, v<accumulator0>.2d, #1
    umlal v<accumulator0>.2d, v<left5>.2s, v<left5>.2s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #28
    sli v<wide8>.2d, v<accumulator0>.2d, #48
    ushr v<wide9>.2d, v<accumulator0>.2d, #16
    // Convolve column 21 with one coefficient in each lane.
    ext v<square_swap>.16b, v<left0>.16b, v<left0>.16b, #8
    umull2 v<accumulator1>.2d, v<left10>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left10>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left1>.16b, v<left1>.16b, #8
    umlal2 v<accumulator1>.2d, v<left9>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left9>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left2>.16b, v<left2>.16b, #8
    umlal2 v<accumulator1>.2d, v<left8>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left8>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left3>.16b, v<left3>.16b, #8
    umlal2 v<accumulator1>.2d, v<left7>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left7>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left4>.16b, v<left4>.16b, #8
    umlal2 v<accumulator1>.2d, v<left6>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left6>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left5>.16b, v<left5>.16b, #8
    umlal2 v<accumulator1>.2d, v<left5>.4s, v<square_swap>.4s
    shl v<accumulator1>.2d, v<accumulator1>.2d, #1
    usra v<accumulator1>.2d, v<accumulator0>.2d, #28
    sli v<wide9>.2d, v<accumulator1>.2d, #12
    // Convolve column 22 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left11>.2s, v<left0>.2s
    umlal2 v<accumulator0>.2d, v<left10>.4s, v<left0>.4s
    umlal v<accumulator0>.2d, v<left10>.2s, v<left1>.2s
    umlal2 v<accumulator0>.2d, v<left9>.4s, v<left1>.4s
    umlal v<accumulator0>.2d, v<left9>.2s, v<left2>.2s
    umlal2 v<accumulator0>.2d, v<left8>.4s, v<left2>.4s
    umlal v<accumulator0>.2d, v<left8>.2s, v<left3>.2s
    umlal2 v<accumulator0>.2d, v<left7>.4s, v<left3>.4s
    umlal v<accumulator0>.2d, v<left7>.2s, v<left4>.2s
    umlal2 v<accumulator0>.2d, v<left6>.4s, v<left4>.4s
    umlal v<accumulator0>.2d, v<left6>.2s, v<left5>.2s
    shl v<accumulator0>.2d, v<accumulator0>.2d, #1
    umlal2 v<accumulator0>.2d, v<left5>.4s, v<left5>.4s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #28
    sli v<wide9>.2d, v<accumulator0>.2d, #40
    ushr v<wide10>.2d, v<accumulator0>.2d, #24
    // Convolve column 23 with one coefficient in each lane.
    ext v<square_swap>.16b, v<left0>.16b, v<left0>.16b, #8
    umull2 v<accumulator1>.2d, v<left11>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left11>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left1>.16b, v<left1>.16b, #8
    umlal2 v<accumulator1>.2d, v<left10>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left10>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left2>.16b, v<left2>.16b, #8
    umlal2 v<accumulator1>.2d, v<left9>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left9>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left3>.16b, v<left3>.16b, #8
    umlal2 v<accumulator1>.2d, v<left8>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left8>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left4>.16b, v<left4>.16b, #8
    umlal2 v<accumulator1>.2d, v<left7>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left7>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left5>.16b, v<left5>.16b, #8
    umlal2 v<accumulator1>.2d, v<left6>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left6>.2s, v<square_swap>.2s
    shl v<accumulator1>.2d, v<accumulator1>.2d, #1
    usra v<accumulator1>.2d, v<accumulator0>.2d, #28
    sli v<wide10>.2d, v<accumulator1>.2d, #4
    // Convolve column 24 with one coefficient in each lane.
    umull2 v<accumulator0>.2d, v<left11>.4s, v<left0>.4s
    umlal v<accumulator0>.2d, v<left11>.2s, v<left1>.2s
    umlal2 v<accumulator0>.2d, v<left10>.4s, v<left1>.4s
    umlal v<accumulator0>.2d, v<left10>.2s, v<left2>.2s
    umlal2 v<accumulator0>.2d, v<left9>.4s, v<left2>.4s
    umlal v<accumulator0>.2d, v<left9>.2s, v<left3>.2s
    umlal2 v<accumulator0>.2d, v<left8>.4s, v<left3>.4s
    umlal v<accumulator0>.2d, v<left8>.2s, v<left4>.2s
    umlal2 v<accumulator0>.2d, v<left7>.4s, v<left4>.4s
    umlal v<accumulator0>.2d, v<left7>.2s, v<left5>.2s
    umlal2 v<accumulator0>.2d, v<left6>.4s, v<left5>.4s
    shl v<accumulator0>.2d, v<accumulator0>.2d, #1
    umlal v<accumulator0>.2d, v<left6>.2s, v<left6>.2s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #28
    sli v<wide10>.2d, v<accumulator0>.2d, #32
    // Convolve column 25 with one coefficient in each lane.
    ext v<square_swap>.16b, v<left1>.16b, v<left1>.16b, #8
    umull2 v<accumulator1>.2d, v<left11>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left11>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left2>.16b, v<left2>.16b, #8
    umlal2 v<accumulator1>.2d, v<left10>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left10>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left3>.16b, v<left3>.16b, #8
    umlal2 v<accumulator1>.2d, v<left9>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left9>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left4>.16b, v<left4>.16b, #8
    umlal2 v<accumulator1>.2d, v<left8>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left8>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left5>.16b, v<left5>.16b, #8
    umlal2 v<accumulator1>.2d, v<left7>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left7>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left6>.16b, v<left6>.16b, #8
    umlal2 v<accumulator1>.2d, v<left6>.4s, v<square_swap>.4s
    shl v<accumulator1>.2d, v<accumulator1>.2d, #1
    usra v<accumulator1>.2d, v<accumulator0>.2d, #28
    sli v<wide10>.2d, v<accumulator1>.2d, #60
    ushr v<wide11>.2d, v<accumulator1>.2d, #4
    // Convolve column 26 with one coefficient in each lane.
    umull2 v<accumulator0>.2d, v<left11>.4s, v<left1>.4s
    umlal v<accumulator0>.2d, v<left11>.2s, v<left2>.2s
    umlal2 v<accumulator0>.2d, v<left10>.4s, v<left2>.4s
    umlal v<accumulator0>.2d, v<left10>.2s, v<left3>.2s
    umlal2 v<accumulator0>.2d, v<left9>.4s, v<left3>.4s
    umlal v<accumulator0>.2d, v<left9>.2s, v<left4>.2s
    umlal2 v<accumulator0>.2d, v<left8>.4s, v<left4>.4s
    umlal v<accumulator0>.2d, v<left8>.2s, v<left5>.2s
    umlal2 v<accumulator0>.2d, v<left7>.4s, v<left5>.4s
    umlal v<accumulator0>.2d, v<left7>.2s, v<left6>.2s
    shl v<accumulator0>.2d, v<accumulator0>.2d, #1
    umlal2 v<accumulator0>.2d, v<left6>.4s, v<left6>.4s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #28
    sli v<wide11>.2d, v<accumulator0>.2d, #24
    // Convolve column 27 with one coefficient in each lane.
    ext v<square_swap>.16b, v<left2>.16b, v<left2>.16b, #8
    umull2 v<accumulator1>.2d, v<left11>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left11>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left3>.16b, v<left3>.16b, #8
    umlal2 v<accumulator1>.2d, v<left10>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left10>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left4>.16b, v<left4>.16b, #8
    umlal2 v<accumulator1>.2d, v<left9>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left9>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left5>.16b, v<left5>.16b, #8
    umlal2 v<accumulator1>.2d, v<left8>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left8>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left6>.16b, v<left6>.16b, #8
    umlal2 v<accumulator1>.2d, v<left7>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left7>.2s, v<square_swap>.2s
    shl v<accumulator1>.2d, v<accumulator1>.2d, #1
    usra v<accumulator1>.2d, v<accumulator0>.2d, #28
    sli v<wide11>.2d, v<accumulator1>.2d, #52
    ushr v<wide12>.2d, v<accumulator1>.2d, #12
    // Convolve column 28 with one coefficient in each lane.
    umull2 v<accumulator0>.2d, v<left11>.4s, v<left2>.4s
    umlal v<accumulator0>.2d, v<left11>.2s, v<left3>.2s
    umlal2 v<accumulator0>.2d, v<left10>.4s, v<left3>.4s
    umlal v<accumulator0>.2d, v<left10>.2s, v<left4>.2s
    umlal2 v<accumulator0>.2d, v<left9>.4s, v<left4>.4s
    umlal v<accumulator0>.2d, v<left9>.2s, v<left5>.2s
    umlal2 v<accumulator0>.2d, v<left8>.4s, v<left5>.4s
    umlal v<accumulator0>.2d, v<left8>.2s, v<left6>.2s
    umlal2 v<accumulator0>.2d, v<left7>.4s, v<left6>.4s
    shl v<accumulator0>.2d, v<accumulator0>.2d, #1
    umlal v<accumulator0>.2d, v<left7>.2s, v<left7>.2s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #28
    sli v<wide12>.2d, v<accumulator0>.2d, #16
    // Convolve column 29 with one coefficient in each lane.
    ext v<square_swap>.16b, v<left3>.16b, v<left3>.16b, #8
    umull2 v<accumulator1>.2d, v<left11>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left11>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left4>.16b, v<left4>.16b, #8
    umlal2 v<accumulator1>.2d, v<left10>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left10>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left5>.16b, v<left5>.16b, #8
    umlal2 v<accumulator1>.2d, v<left9>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left9>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left6>.16b, v<left6>.16b, #8
    umlal2 v<accumulator1>.2d, v<left8>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left8>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left7>.16b, v<left7>.16b, #8
    umlal2 v<accumulator1>.2d, v<left7>.4s, v<square_swap>.4s
    shl v<accumulator1>.2d, v<accumulator1>.2d, #1
    usra v<accumulator1>.2d, v<accumulator0>.2d, #28
    sli v<wide12>.2d, v<accumulator1>.2d, #44
    ushr v<wide13>.2d, v<accumulator1>.2d, #20
    // Convolve column 30 with one coefficient in each lane.
    umull2 v<accumulator0>.2d, v<left11>.4s, v<left3>.4s
    umlal v<accumulator0>.2d, v<left11>.2s, v<left4>.2s
    umlal2 v<accumulator0>.2d, v<left10>.4s, v<left4>.4s
    umlal v<accumulator0>.2d, v<left10>.2s, v<left5>.2s
    umlal2 v<accumulator0>.2d, v<left9>.4s, v<left5>.4s
    umlal v<accumulator0>.2d, v<left9>.2s, v<left6>.2s
    umlal2 v<accumulator0>.2d, v<left8>.4s, v<left6>.4s
    umlal v<accumulator0>.2d, v<left8>.2s, v<left7>.2s
    shl v<accumulator0>.2d, v<accumulator0>.2d, #1
    umlal2 v<accumulator0>.2d, v<left7>.4s, v<left7>.4s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #28
    sli v<wide13>.2d, v<accumulator0>.2d, #8
    // Convolve column 31 with one coefficient in each lane.
    ext v<square_swap>.16b, v<left4>.16b, v<left4>.16b, #8
    umull2 v<accumulator1>.2d, v<left11>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left11>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left5>.16b, v<left5>.16b, #8
    umlal2 v<accumulator1>.2d, v<left10>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left10>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left6>.16b, v<left6>.16b, #8
    umlal2 v<accumulator1>.2d, v<left9>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left9>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left7>.16b, v<left7>.16b, #8
    umlal2 v<accumulator1>.2d, v<left8>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left8>.2s, v<square_swap>.2s
    shl v<accumulator1>.2d, v<accumulator1>.2d, #1
    usra v<accumulator1>.2d, v<accumulator0>.2d, #28
    sli v<wide13>.2d, v<accumulator1>.2d, #36
    // Convolve column 32 with one coefficient in each lane.
    umull2 v<accumulator0>.2d, v<left11>.4s, v<left4>.4s
    umlal v<accumulator0>.2d, v<left11>.2s, v<left5>.2s
    umlal2 v<accumulator0>.2d, v<left10>.4s, v<left5>.4s
    umlal v<accumulator0>.2d, v<left10>.2s, v<left6>.2s
    umlal2 v<accumulator0>.2d, v<left9>.4s, v<left6>.4s
    umlal v<accumulator0>.2d, v<left9>.2s, v<left7>.2s
    umlal2 v<accumulator0>.2d, v<left8>.4s, v<left7>.4s
    shl v<accumulator0>.2d, v<accumulator0>.2d, #1
    umlal v<accumulator0>.2d, v<left8>.2s, v<left8>.2s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #28
    orr v<wide14>.16b, v<accumulator0>.16b, v<accumulator0>.16b
    // Convolve column 33 with one coefficient in each lane.
    ext v<square_swap>.16b, v<left5>.16b, v<left5>.16b, #8
    umull2 v<accumulator1>.2d, v<left11>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left11>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left6>.16b, v<left6>.16b, #8
    umlal2 v<accumulator1>.2d, v<left10>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left10>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left7>.16b, v<left7>.16b, #8
    umlal2 v<accumulator1>.2d, v<left9>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left9>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left8>.16b, v<left8>.16b, #8
    umlal2 v<accumulator1>.2d, v<left8>.4s, v<square_swap>.4s
    shl v<accumulator1>.2d, v<accumulator1>.2d, #1
    usra v<accumulator1>.2d, v<accumulator0>.2d, #28
    sli v<wide14>.2d, v<accumulator1>.2d, #28
    // Convolve column 34 with one coefficient in each lane.
    umull2 v<accumulator0>.2d, v<left11>.4s, v<left5>.4s
    umlal v<accumulator0>.2d, v<left11>.2s, v<left6>.2s
    umlal2 v<accumulator0>.2d, v<left10>.4s, v<left6>.4s
    umlal v<accumulator0>.2d, v<left10>.2s, v<left7>.2s
    umlal2 v<accumulator0>.2d, v<left9>.4s, v<left7>.4s
    umlal v<accumulator0>.2d, v<left9>.2s, v<left8>.2s
    shl v<accumulator0>.2d, v<accumulator0>.2d, #1
    umlal2 v<accumulator0>.2d, v<left8>.4s, v<left8>.4s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #28
    sli v<wide14>.2d, v<accumulator0>.2d, #56
    ushr v<wide15>.2d, v<accumulator0>.2d, #8
    // Convolve column 35 with one coefficient in each lane.
    ext v<square_swap>.16b, v<left6>.16b, v<left6>.16b, #8
    umull2 v<accumulator1>.2d, v<left11>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left11>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left7>.16b, v<left7>.16b, #8
    umlal2 v<accumulator1>.2d, v<left10>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left10>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left8>.16b, v<left8>.16b, #8
    umlal2 v<accumulator1>.2d, v<left9>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left9>.2s, v<square_swap>.2s
    shl v<accumulator1>.2d, v<accumulator1>.2d, #1
    usra v<accumulator1>.2d, v<accumulator0>.2d, #28
    sli v<wide15>.2d, v<accumulator1>.2d, #20
    // Convolve column 36 with one coefficient in each lane.
    umull2 v<accumulator0>.2d, v<left11>.4s, v<left6>.4s
    umlal v<accumulator0>.2d, v<left11>.2s, v<left7>.2s
    umlal2 v<accumulator0>.2d, v<left10>.4s, v<left7>.4s
    umlal v<accumulator0>.2d, v<left10>.2s, v<left8>.2s
    umlal2 v<accumulator0>.2d, v<left9>.4s, v<left8>.4s
    shl v<accumulator0>.2d, v<accumulator0>.2d, #1
    umlal v<accumulator0>.2d, v<left9>.2s, v<left9>.2s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #28
    sli v<wide15>.2d, v<accumulator0>.2d, #48
    ushr v<wide16>.2d, v<accumulator0>.2d, #16
    // Convolve column 37 with one coefficient in each lane.
    ext v<square_swap>.16b, v<left7>.16b, v<left7>.16b, #8
    umull2 v<accumulator1>.2d, v<left11>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left11>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left8>.16b, v<left8>.16b, #8
    umlal2 v<accumulator1>.2d, v<left10>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left10>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left9>.16b, v<left9>.16b, #8
    umlal2 v<accumulator1>.2d, v<left9>.4s, v<square_swap>.4s
    shl v<accumulator1>.2d, v<accumulator1>.2d, #1
    usra v<accumulator1>.2d, v<accumulator0>.2d, #28
    sli v<wide16>.2d, v<accumulator1>.2d, #12
    // Convolve column 38 with one coefficient in each lane.
    umull2 v<accumulator0>.2d, v<left11>.4s, v<left7>.4s
    umlal v<accumulator0>.2d, v<left11>.2s, v<left8>.2s
    umlal2 v<accumulator0>.2d, v<left10>.4s, v<left8>.4s
    umlal v<accumulator0>.2d, v<left10>.2s, v<left9>.2s
    shl v<accumulator0>.2d, v<accumulator0>.2d, #1
    umlal2 v<accumulator0>.2d, v<left9>.4s, v<left9>.4s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #28
    sli v<wide16>.2d, v<accumulator0>.2d, #40
    ushr v<wide17>.2d, v<accumulator0>.2d, #24
    // Convolve column 39 with one coefficient in each lane.
    ext v<square_swap>.16b, v<left8>.16b, v<left8>.16b, #8
    umull2 v<accumulator1>.2d, v<left11>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left11>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left9>.16b, v<left9>.16b, #8
    umlal2 v<accumulator1>.2d, v<left10>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left10>.2s, v<square_swap>.2s
    shl v<accumulator1>.2d, v<accumulator1>.2d, #1
    usra v<accumulator1>.2d, v<accumulator0>.2d, #28
    sli v<wide17>.2d, v<accumulator1>.2d, #4
    // Convolve column 40 with one coefficient in each lane.
    umull2 v<accumulator0>.2d, v<left11>.4s, v<left8>.4s
    umlal v<accumulator0>.2d, v<left11>.2s, v<left9>.2s
    umlal2 v<accumulator0>.2d, v<left10>.4s, v<left9>.4s
    shl v<accumulator0>.2d, v<accumulator0>.2d, #1
    umlal v<accumulator0>.2d, v<left10>.2s, v<left10>.2s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #28
    sli v<wide17>.2d, v<accumulator0>.2d, #32
    // Convolve column 41 with one coefficient in each lane.
    ext v<square_swap>.16b, v<left9>.16b, v<left9>.16b, #8
    umull2 v<accumulator1>.2d, v<left11>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left11>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left10>.16b, v<left10>.16b, #8
    umlal2 v<accumulator1>.2d, v<left10>.4s, v<square_swap>.4s
    shl v<accumulator1>.2d, v<accumulator1>.2d, #1
    usra v<accumulator1>.2d, v<accumulator0>.2d, #28
    sli v<wide17>.2d, v<accumulator1>.2d, #60
    ushr v<wide18>.2d, v<accumulator1>.2d, #4
    // Convolve column 42 with one coefficient in each lane.
    umull2 v<accumulator0>.2d, v<left11>.4s, v<left9>.4s
    umlal v<accumulator0>.2d, v<left11>.2s, v<left10>.2s
    shl v<accumulator0>.2d, v<accumulator0>.2d, #1
    umlal2 v<accumulator0>.2d, v<left10>.4s, v<left10>.4s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #28
    sli v<wide18>.2d, v<accumulator0>.2d, #24
    // Convolve column 43 with one coefficient in each lane.
    ext v<square_swap>.16b, v<left10>.16b, v<left10>.16b, #8
    umull2 v<accumulator1>.2d, v<left11>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left11>.2s, v<square_swap>.2s
    shl v<accumulator1>.2d, v<accumulator1>.2d, #1
    usra v<accumulator1>.2d, v<accumulator0>.2d, #28
    sli v<wide18>.2d, v<accumulator1>.2d, #52
    ushr v<wide19>.2d, v<accumulator1>.2d, #12
    // Convolve column 44 with one coefficient in each lane.
    umull2 v<accumulator0>.2d, v<left11>.4s, v<left10>.4s
    shl v<accumulator0>.2d, v<accumulator0>.2d, #1
    umlal v<accumulator0>.2d, v<left11>.2s, v<left11>.2s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #28
    sli v<wide19>.2d, v<accumulator0>.2d, #16
    // Convolve column 45 with one coefficient in each lane.
    ext v<square_swap>.16b, v<left11>.16b, v<left11>.16b, #8
    umull2 v<accumulator1>.2d, v<left11>.4s, v<square_swap>.4s
    shl v<accumulator1>.2d, v<accumulator1>.2d, #1
    usra v<accumulator1>.2d, v<accumulator0>.2d, #28
    sli v<wide19>.2d, v<accumulator1>.2d, #44
    ushr v<wide20>.2d, v<accumulator1>.2d, #20
    // Convolve column 46 with one coefficient in each lane.
    umull2 v<accumulator0>.2d, v<left11>.4s, v<left11>.4s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #28
    sli v<wide20>.2d, v<accumulator0>.2d, #8
    ushr v<wide21>.2d, v<accumulator0>.2d, #56
    mov x<modulus_top_plus_one>, #0x11000000
    umov x<diagonal_a>, v<wide0>.d[0]
    umov x<diagonal_b>, v<wide0>.d[1]
    subs x<product0>, x<diagonal_a>, x<diagonal_b>
    umov x<diagonal_a>, v<wide1>.d[0]
    umov x<diagonal_b>, v<wide1>.d[1]
    sbcs x<product1>, x<diagonal_a>, x<diagonal_b>
    umov x<diagonal_a>, v<wide2>.d[0]
    umov x<diagonal_b>, v<wide2>.d[1]
    sbcs x<product2>, x<diagonal_a>, x<diagonal_b>
    umov x<diagonal_a>, v<wide3>.d[0]
    umov x<diagonal_b>, v<wide3>.d[1]
    sbcs x<product3>, x<diagonal_a>, x<diagonal_b>
    umov x<diagonal_a>, v<wide4>.d[0]
    umov x<diagonal_b>, v<wide4>.d[1]
    sbcs x<product4>, x<diagonal_a>, x<diagonal_b>
    umov x<diagonal_a>, v<wide5>.d[0]
    umov x<diagonal_b>, v<wide5>.d[1]
    sbcs x<product5>, x<diagonal_a>, x<diagonal_b>
    umov x<diagonal_a>, v<wide6>.d[0]
    umov x<diagonal_b>, v<wide6>.d[1]
    sbcs x<product6>, x<diagonal_a>, x<diagonal_b>
    umov x<diagonal_a>, v<wide7>.d[0]
    umov x<diagonal_b>, v<wide7>.d[1]
    sbcs x<product7>, x<diagonal_a>, x<diagonal_b>
    umov x<diagonal_a>, v<wide8>.d[0]
    umov x<diagonal_b>, v<wide8>.d[1]
    sbcs x<product8>, x<diagonal_a>, x<diagonal_b>
    umov x<diagonal_a>, v<wide9>.d[0]
    umov x<diagonal_b>, v<wide9>.d[1]
    sbcs x<product9>, x<diagonal_a>, x<diagonal_b>
    umov x<diagonal_a>, v<wide10>.d[0]
    umov x<diagonal_b>, v<wide10>.d[1]
    sbcs x<product10>, x<diagonal_a>, x<diagonal_b>
    umov x<diagonal_a>, v<wide11>.d[0]
    umov x<diagonal_b>, v<wide11>.d[1]
    sbcs x<product11>, x<diagonal_a>, x<diagonal_b>
    umov x<diagonal_a>, v<wide12>.d[0]
    umov x<diagonal_b>, v<wide12>.d[1]
    sbcs x<product12>, x<diagonal_a>, x<diagonal_b>
    umov x<diagonal_a>, v<wide13>.d[0]
    umov x<diagonal_b>, v<wide13>.d[1]
    sbcs x<product13>, x<diagonal_a>, x<diagonal_b>
    umov x<diagonal_a>, v<wide14>.d[0]
    umov x<diagonal_b>, v<wide14>.d[1]
    sbcs x<product14>, x<diagonal_a>, x<diagonal_b>
    umov x<diagonal_a>, v<wide15>.d[0]
    umov x<diagonal_b>, v<wide15>.d[1]
    sbcs x<product15>, x<diagonal_a>, x<diagonal_b>
    umov x<diagonal_a>, v<wide16>.d[0]
    umov x<diagonal_b>, v<wide16>.d[1]
    sbcs x<product16>, x<diagonal_a>, x<diagonal_b>
    umov x<diagonal_a>, v<wide17>.d[0]
    umov x<diagonal_b>, v<wide17>.d[1]
    sbcs x<product17>, x<diagonal_a>, x<diagonal_b>
    umov x<diagonal_a>, v<wide18>.d[0]
    umov x<diagonal_b>, v<wide18>.d[1]
    sbcs x<product18>, x<diagonal_a>, x<diagonal_b>
    umov x<diagonal_a>, v<wide19>.d[0]
    umov x<diagonal_b>, v<wide19>.d[1]
    sbcs x<product19>, x<diagonal_a>, x<diagonal_b>
    umov x<diagonal_a>, v<wide20>.d[0]
    umov x<diagonal_b>, v<wide20>.d[1]
    sbcs x<product20>, x<diagonal_a>, x<diagonal_b>
    umov x<diagonal_a>, v<wide21>.d[0]
    umov x<diagonal_b>, v<wide21>.d[1]
    sbc x<product21>, x<diagonal_a>, x<diagonal_b>

    // W = 2^64, R = W^11 and p = 285212672*W^10 - 1.
    // m = ((T mod R)*(1+285212672*W^10)) mod R. The carry from its top word is e.
    mul x<partial_mont>, x<product0>, x<modulus_top_plus_one>
    adds x<product10>, x<product10>, x<partial_mont>
    // U = (T + m*p)/R = (T >> 704) + floor(285212672*m/W) + e.
    mul x<partial_mont>, x<product1>, x<modulus_top_plus_one>
    adcs x<product11>, x<product11>, x<partial_mont>
    mul x<partial_mont>, x<product2>, x<modulus_top_plus_one>
    adcs x<product12>, x<product12>, x<partial_mont>
    mul x<partial_mont>, x<product3>, x<modulus_top_plus_one>
    adcs x<product13>, x<product13>, x<partial_mont>
    mul x<partial_mont>, x<product4>, x<modulus_top_plus_one>
    adcs x<product14>, x<product14>, x<partial_mont>
    mul x<partial_mont>, x<product5>, x<modulus_top_plus_one>
    adcs x<product15>, x<product15>, x<partial_mont>
    mul x<partial_mont>, x<product6>, x<modulus_top_plus_one>
    adcs x<product16>, x<product16>, x<partial_mont>
    mul x<partial_mont>, x<product7>, x<modulus_top_plus_one>
    adcs x<product17>, x<product17>, x<partial_mont>
    mul x<partial_mont>, x<product8>, x<modulus_top_plus_one>
    adcs x<product18>, x<product18>, x<partial_mont>
    mul x<partial_mont>, x<product9>, x<modulus_top_plus_one>
    adcs x<product19>, x<product19>, x<partial_mont>
    mul x<partial_mont>, x<product10>, x<modulus_top_plus_one>
    adcs x<product20>, x<product20>, x<partial_mont>
    adc x<product21>, x<product21>, xzr
    // Add the upper halves.
    umulh x<partial_mont>, x<product0>, x<modulus_top_plus_one>
    adds x<product11>, x<product11>, x<partial_mont>
    umulh x<partial_mont>, x<product1>, x<modulus_top_plus_one>
    adcs x<product12>, x<product12>, x<partial_mont>
    umulh x<partial_mont>, x<product2>, x<modulus_top_plus_one>
    adcs x<product13>, x<product13>, x<partial_mont>
    umulh x<partial_mont>, x<product3>, x<modulus_top_plus_one>
    adcs x<product14>, x<product14>, x<partial_mont>
    umulh x<partial_mont>, x<product4>, x<modulus_top_plus_one>
    adcs x<product15>, x<product15>, x<partial_mont>
    umulh x<partial_mont>, x<product5>, x<modulus_top_plus_one>
    adcs x<product16>, x<product16>, x<partial_mont>
    umulh x<partial_mont>, x<product6>, x<modulus_top_plus_one>
    adcs x<product17>, x<product17>, x<partial_mont>
    umulh x<partial_mont>, x<product7>, x<modulus_top_plus_one>
    adcs x<product18>, x<product18>, x<partial_mont>
    umulh x<partial_mont>, x<product8>, x<modulus_top_plus_one>
    adcs x<product19>, x<product19>, x<partial_mont>
    umulh x<partial_mont>, x<product9>, x<modulus_top_plus_one>
    adcs x<product20>, x<product20>, x<partial_mont>
    umulh x<partial_mont>, x<product10>, x<modulus_top_plus_one>
    adc x<product21>, x<product21>, x<partial_mont>
    sbfx x<negative>, x<product21>, #63, #1
    and x<top_restore>, x<modulus_top_plus_one>, x<negative>
    adds x<product11>, x<product11>, x<negative>
    adcs x<product12>, x<product12>, x<negative>
    adcs x<product13>, x<product13>, x<negative>
    adcs x<product14>, x<product14>, x<negative>
    adcs x<product15>, x<product15>, x<negative>
    adcs x<product16>, x<product16>, x<negative>
    adcs x<product17>, x<product17>, x<negative>
    adcs x<product18>, x<product18>, x<negative>
    adcs x<product19>, x<product19>, x<negative>
    adcs x<product20>, x<product20>, x<negative>
    adc x<product21>, x<product21>, x<negative>
    add x<product21>, x<product21>, x<top_restore>
    dup v<real_cache0>.2d, x<product11>
    ins v<real_cache0>.d[1], x<product12>
    dup v<real_cache1>.2d, x<product13>
    ins v<real_cache1>.d[1], x<product14>
    dup v<real_cache2>.2d, x<product15>
    ins v<real_cache2>.d[1], x<product16>
    dup v<real_cache3>.2d, x<product17>
    ins v<real_cache3>.d[1], x<product18>
    dup v<real_cache4>.2d, x<product19>
    ins v<real_cache4>.d[1], x<product20>
    dup v<real_cache5>.2d, x<product21>
    ldp x<factor_x0>, x<factor_x1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<factor_y0>, x<factor_y1>, [x1, #88] // @slothy:reads=[field_buffers]
    adds x<sum_for_square0>, x<factor_x0>, x<factor_y0>
    adcs x<sum_for_square1>, x<factor_x1>, x<factor_y1>
    ldp x<factor_x0>, x<factor_x1>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<factor_y0>, x<factor_y1>, [x1, #104] // @slothy:reads=[field_buffers]
    adcs x<sum_for_square2>, x<factor_x0>, x<factor_y0>
    adcs x<sum_for_square3>, x<factor_x1>, x<factor_y1>
    ldp x<factor_x0>, x<factor_x1>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<factor_y0>, x<factor_y1>, [x1, #120] // @slothy:reads=[field_buffers]
    adcs x<sum_for_square4>, x<factor_x0>, x<factor_y0>
    adcs x<sum_for_square5>, x<factor_x1>, x<factor_y1>
    ldp x<factor_x0>, x<factor_x1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<factor_y0>, x<factor_y1>, [x1, #136] // @slothy:reads=[field_buffers]
    adcs x<sum_for_square6>, x<factor_x0>, x<factor_y0>
    adcs x<sum_for_square7>, x<factor_x1>, x<factor_y1>
    ldp x<factor_x0>, x<factor_x1>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<factor_y0>, x<factor_y1>, [x1, #152] // @slothy:reads=[field_buffers]
    adcs x<sum_for_square8>, x<factor_x0>, x<factor_y0>
    adcs x<sum_for_square9>, x<factor_x1>, x<factor_y1>
    ldr x<factor_x0>, [x1, #80] // @slothy:reads=[field_buffers]
    ldr x<factor_y0>, [x1, #168] // @slothy:reads=[field_buffers]
    adc x<sum_for_square10>, x<factor_x0>, x<factor_y0>
    str q<real_cache0>, [x0, #0] // @slothy:writes=[field_buffers]
    str q<real_cache1>, [x0, #16] // @slothy:writes=[field_buffers]
    str q<real_cache2>, [x0, #32] // @slothy:writes=[field_buffers]
    str q<real_cache3>, [x0, #48] // @slothy:writes=[field_buffers]
    str q<real_cache4>, [x0, #64] // @slothy:writes=[field_buffers]
    umov x<last_real>, v<real_cache5>.d[0]
    str x<last_real>, [x0, #80] // @slothy:writes=[field_buffers]
    // Native square column 0.
    mul x<square_low>, x<sum_for_square0>, x<sum_for_square0>
    umulh x<square_mid0>, x<sum_for_square0>, x<sum_for_square0>
    mov x<square_high0>, #0
    umov x<diagonal_a>, v<wide0>.d[0]
    umov x<diagonal_b>, v<wide0>.d[1]
    adds x<diagonal_sum>, x<diagonal_a>, x<diagonal_b>
    cset x<diagonal_carry>, cs
    subs x<imag_word>, x<square_low>, x<diagonal_sum>
    cset x<subtract_carry>, cs
    dup v<imag_cache0>.2d, x<imag_word>
    // Native square column 1.
    mul x<square_low>, x<sum_for_square1>, x<sum_for_square0>
    umulh x<square_mid1>, x<sum_for_square1>, x<sum_for_square0>
    lsr x<square_high1>, x<square_mid1>, #63
    extr x<square_mid1>, x<square_mid1>, x<square_low>, #63
    lsl x<square_low>, x<square_low>, #1
    adds x<square_low>, x<square_low>, x<square_mid0>
    adcs x<square_mid1>, x<square_mid1>, x<square_high0>
    adc x<square_high1>, x<square_high1>, xzr
    umov x<diagonal_a>, v<wide1>.d[0]
    umov x<diagonal_b>, v<wide1>.d[1]
    cmp x<diagonal_carry>, #1
    adcs x<diagonal_sum>, x<diagonal_a>, x<diagonal_b>
    cset x<diagonal_carry>, cs
    cmp x<subtract_carry>, #1
    sbcs x<imag_word>, x<square_low>, x<diagonal_sum>
    cset x<subtract_carry>, cs
    ins v<imag_cache0>.d[1], x<imag_word>
    // Native square column 2.
    mul x<square_low>, x<sum_for_square2>, x<sum_for_square0>
    umulh x<square_mid0>, x<sum_for_square2>, x<sum_for_square0>
    lsr x<square_high0>, x<square_mid0>, #63
    extr x<square_mid0>, x<square_mid0>, x<square_low>, #63
    lsl x<square_low>, x<square_low>, #1
    mul x<square_term_low>, x<sum_for_square1>, x<sum_for_square1>
    umulh x<square_term_high>, x<sum_for_square1>, x<sum_for_square1>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid0>, x<square_mid0>, x<square_term_high>
    adc x<square_high0>, x<square_high0>, xzr
    adds x<square_low>, x<square_low>, x<square_mid1>
    adcs x<square_mid0>, x<square_mid0>, x<square_high1>
    adc x<square_high0>, x<square_high0>, xzr
    umov x<diagonal_a>, v<wide2>.d[0]
    umov x<diagonal_b>, v<wide2>.d[1]
    cmp x<diagonal_carry>, #1
    adcs x<diagonal_sum>, x<diagonal_a>, x<diagonal_b>
    cset x<diagonal_carry>, cs
    cmp x<subtract_carry>, #1
    sbcs x<imag_word>, x<square_low>, x<diagonal_sum>
    cset x<subtract_carry>, cs
    dup v<imag_cache1>.2d, x<imag_word>
    // Native square column 3.
    mul x<square_low>, x<sum_for_square3>, x<sum_for_square0>
    umulh x<square_mid1>, x<sum_for_square3>, x<sum_for_square0>
    mul x<square_term_low>, x<sum_for_square2>, x<sum_for_square1>
    umulh x<square_term_high>, x<sum_for_square2>, x<sum_for_square1>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid1>, x<square_mid1>, x<square_term_high>
    adc x<square_high1>, xzr, xzr
    extr x<square_high1>, x<square_high1>, x<square_mid1>, #63
    extr x<square_mid1>, x<square_mid1>, x<square_low>, #63
    lsl x<square_low>, x<square_low>, #1
    adds x<square_low>, x<square_low>, x<square_mid0>
    adcs x<square_mid1>, x<square_mid1>, x<square_high0>
    adc x<square_high1>, x<square_high1>, xzr
    umov x<diagonal_a>, v<wide3>.d[0]
    umov x<diagonal_b>, v<wide3>.d[1]
    cmp x<diagonal_carry>, #1
    adcs x<diagonal_sum>, x<diagonal_a>, x<diagonal_b>
    cset x<diagonal_carry>, cs
    cmp x<subtract_carry>, #1
    sbcs x<imag_word>, x<square_low>, x<diagonal_sum>
    cset x<subtract_carry>, cs
    ins v<imag_cache1>.d[1], x<imag_word>
    // Native square column 4.
    mul x<square_low>, x<sum_for_square4>, x<sum_for_square0>
    umulh x<square_mid0>, x<sum_for_square4>, x<sum_for_square0>
    mul x<square_term_low>, x<sum_for_square3>, x<sum_for_square1>
    umulh x<square_term_high>, x<sum_for_square3>, x<sum_for_square1>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid0>, x<square_mid0>, x<square_term_high>
    adc x<square_high0>, xzr, xzr
    extr x<square_high0>, x<square_high0>, x<square_mid0>, #63
    extr x<square_mid0>, x<square_mid0>, x<square_low>, #63
    lsl x<square_low>, x<square_low>, #1
    mul x<square_term_low>, x<sum_for_square2>, x<sum_for_square2>
    umulh x<square_term_high>, x<sum_for_square2>, x<sum_for_square2>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid0>, x<square_mid0>, x<square_term_high>
    adc x<square_high0>, x<square_high0>, xzr
    adds x<square_low>, x<square_low>, x<square_mid1>
    adcs x<square_mid0>, x<square_mid0>, x<square_high1>
    adc x<square_high0>, x<square_high0>, xzr
    umov x<diagonal_a>, v<wide4>.d[0]
    umov x<diagonal_b>, v<wide4>.d[1]
    cmp x<diagonal_carry>, #1
    adcs x<diagonal_sum>, x<diagonal_a>, x<diagonal_b>
    cset x<diagonal_carry>, cs
    cmp x<subtract_carry>, #1
    sbcs x<imag_word>, x<square_low>, x<diagonal_sum>
    cset x<subtract_carry>, cs
    dup v<imag_cache2>.2d, x<imag_word>
    // Native square column 5.
    mul x<square_low>, x<sum_for_square5>, x<sum_for_square0>
    umulh x<square_mid1>, x<sum_for_square5>, x<sum_for_square0>
    mul x<square_term_low>, x<sum_for_square4>, x<sum_for_square1>
    umulh x<square_term_high>, x<sum_for_square4>, x<sum_for_square1>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid1>, x<square_mid1>, x<square_term_high>
    adc x<square_high1>, xzr, xzr
    mul x<square_term_low>, x<sum_for_square3>, x<sum_for_square2>
    umulh x<square_term_high>, x<sum_for_square3>, x<sum_for_square2>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid1>, x<square_mid1>, x<square_term_high>
    adc x<square_high1>, x<square_high1>, xzr
    extr x<square_high1>, x<square_high1>, x<square_mid1>, #63
    extr x<square_mid1>, x<square_mid1>, x<square_low>, #63
    lsl x<square_low>, x<square_low>, #1
    adds x<square_low>, x<square_low>, x<square_mid0>
    adcs x<square_mid1>, x<square_mid1>, x<square_high0>
    adc x<square_high1>, x<square_high1>, xzr
    umov x<diagonal_a>, v<wide5>.d[0]
    umov x<diagonal_b>, v<wide5>.d[1]
    cmp x<diagonal_carry>, #1
    adcs x<diagonal_sum>, x<diagonal_a>, x<diagonal_b>
    cset x<diagonal_carry>, cs
    cmp x<subtract_carry>, #1
    sbcs x<imag_word>, x<square_low>, x<diagonal_sum>
    cset x<subtract_carry>, cs
    ins v<imag_cache2>.d[1], x<imag_word>
    // Native square column 6.
    mul x<square_low>, x<sum_for_square6>, x<sum_for_square0>
    umulh x<square_mid0>, x<sum_for_square6>, x<sum_for_square0>
    mul x<square_term_low>, x<sum_for_square5>, x<sum_for_square1>
    umulh x<square_term_high>, x<sum_for_square5>, x<sum_for_square1>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid0>, x<square_mid0>, x<square_term_high>
    adc x<square_high0>, xzr, xzr
    mul x<square_term_low>, x<sum_for_square4>, x<sum_for_square2>
    umulh x<square_term_high>, x<sum_for_square4>, x<sum_for_square2>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid0>, x<square_mid0>, x<square_term_high>
    adc x<square_high0>, x<square_high0>, xzr
    extr x<square_high0>, x<square_high0>, x<square_mid0>, #63
    extr x<square_mid0>, x<square_mid0>, x<square_low>, #63
    lsl x<square_low>, x<square_low>, #1
    mul x<square_term_low>, x<sum_for_square3>, x<sum_for_square3>
    umulh x<square_term_high>, x<sum_for_square3>, x<sum_for_square3>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid0>, x<square_mid0>, x<square_term_high>
    adc x<square_high0>, x<square_high0>, xzr
    adds x<square_low>, x<square_low>, x<square_mid1>
    adcs x<square_mid0>, x<square_mid0>, x<square_high1>
    adc x<square_high0>, x<square_high0>, xzr
    umov x<diagonal_a>, v<wide6>.d[0]
    umov x<diagonal_b>, v<wide6>.d[1]
    cmp x<diagonal_carry>, #1
    adcs x<diagonal_sum>, x<diagonal_a>, x<diagonal_b>
    cset x<diagonal_carry>, cs
    cmp x<subtract_carry>, #1
    sbcs x<imag_word>, x<square_low>, x<diagonal_sum>
    cset x<subtract_carry>, cs
    dup v<imag_cache3>.2d, x<imag_word>
    // Native square column 7.
    mul x<square_low>, x<sum_for_square7>, x<sum_for_square0>
    umulh x<square_mid1>, x<sum_for_square7>, x<sum_for_square0>
    mul x<square_term_low>, x<sum_for_square6>, x<sum_for_square1>
    umulh x<square_term_high>, x<sum_for_square6>, x<sum_for_square1>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid1>, x<square_mid1>, x<square_term_high>
    adc x<square_high1>, xzr, xzr
    mul x<square_term_low>, x<sum_for_square5>, x<sum_for_square2>
    umulh x<square_term_high>, x<sum_for_square5>, x<sum_for_square2>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid1>, x<square_mid1>, x<square_term_high>
    adc x<square_high1>, x<square_high1>, xzr
    mul x<square_term_low>, x<sum_for_square4>, x<sum_for_square3>
    umulh x<square_term_high>, x<sum_for_square4>, x<sum_for_square3>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid1>, x<square_mid1>, x<square_term_high>
    adc x<square_high1>, x<square_high1>, xzr
    extr x<square_high1>, x<square_high1>, x<square_mid1>, #63
    extr x<square_mid1>, x<square_mid1>, x<square_low>, #63
    lsl x<square_low>, x<square_low>, #1
    adds x<square_low>, x<square_low>, x<square_mid0>
    adcs x<square_mid1>, x<square_mid1>, x<square_high0>
    adc x<square_high1>, x<square_high1>, xzr
    umov x<diagonal_a>, v<wide7>.d[0]
    umov x<diagonal_b>, v<wide7>.d[1]
    cmp x<diagonal_carry>, #1
    adcs x<diagonal_sum>, x<diagonal_a>, x<diagonal_b>
    cset x<diagonal_carry>, cs
    cmp x<subtract_carry>, #1
    sbcs x<imag_word>, x<square_low>, x<diagonal_sum>
    cset x<subtract_carry>, cs
    ins v<imag_cache3>.d[1], x<imag_word>
    // Native square column 8.
    mul x<square_low>, x<sum_for_square8>, x<sum_for_square0>
    umulh x<square_mid0>, x<sum_for_square8>, x<sum_for_square0>
    mul x<square_term_low>, x<sum_for_square7>, x<sum_for_square1>
    umulh x<square_term_high>, x<sum_for_square7>, x<sum_for_square1>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid0>, x<square_mid0>, x<square_term_high>
    adc x<square_high0>, xzr, xzr
    mul x<square_term_low>, x<sum_for_square6>, x<sum_for_square2>
    umulh x<square_term_high>, x<sum_for_square6>, x<sum_for_square2>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid0>, x<square_mid0>, x<square_term_high>
    adc x<square_high0>, x<square_high0>, xzr
    mul x<square_term_low>, x<sum_for_square5>, x<sum_for_square3>
    umulh x<square_term_high>, x<sum_for_square5>, x<sum_for_square3>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid0>, x<square_mid0>, x<square_term_high>
    adc x<square_high0>, x<square_high0>, xzr
    extr x<square_high0>, x<square_high0>, x<square_mid0>, #63
    extr x<square_mid0>, x<square_mid0>, x<square_low>, #63
    lsl x<square_low>, x<square_low>, #1
    mul x<square_term_low>, x<sum_for_square4>, x<sum_for_square4>
    umulh x<square_term_high>, x<sum_for_square4>, x<sum_for_square4>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid0>, x<square_mid0>, x<square_term_high>
    adc x<square_high0>, x<square_high0>, xzr
    adds x<square_low>, x<square_low>, x<square_mid1>
    adcs x<square_mid0>, x<square_mid0>, x<square_high1>
    adc x<square_high0>, x<square_high0>, xzr
    umov x<diagonal_a>, v<wide8>.d[0]
    umov x<diagonal_b>, v<wide8>.d[1]
    cmp x<diagonal_carry>, #1
    adcs x<diagonal_sum>, x<diagonal_a>, x<diagonal_b>
    cset x<diagonal_carry>, cs
    cmp x<subtract_carry>, #1
    sbcs x<imag_word>, x<square_low>, x<diagonal_sum>
    cset x<subtract_carry>, cs
    dup v<imag_cache4>.2d, x<imag_word>
    // Native square column 9.
    mul x<square_low>, x<sum_for_square9>, x<sum_for_square0>
    umulh x<square_mid1>, x<sum_for_square9>, x<sum_for_square0>
    mul x<square_term_low>, x<sum_for_square8>, x<sum_for_square1>
    umulh x<square_term_high>, x<sum_for_square8>, x<sum_for_square1>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid1>, x<square_mid1>, x<square_term_high>
    adc x<square_high1>, xzr, xzr
    mul x<square_term_low>, x<sum_for_square7>, x<sum_for_square2>
    umulh x<square_term_high>, x<sum_for_square7>, x<sum_for_square2>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid1>, x<square_mid1>, x<square_term_high>
    adc x<square_high1>, x<square_high1>, xzr
    mul x<square_term_low>, x<sum_for_square6>, x<sum_for_square3>
    umulh x<square_term_high>, x<sum_for_square6>, x<sum_for_square3>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid1>, x<square_mid1>, x<square_term_high>
    adc x<square_high1>, x<square_high1>, xzr
    mul x<square_term_low>, x<sum_for_square5>, x<sum_for_square4>
    umulh x<square_term_high>, x<sum_for_square5>, x<sum_for_square4>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid1>, x<square_mid1>, x<square_term_high>
    adc x<square_high1>, x<square_high1>, xzr
    extr x<square_high1>, x<square_high1>, x<square_mid1>, #63
    extr x<square_mid1>, x<square_mid1>, x<square_low>, #63
    lsl x<square_low>, x<square_low>, #1
    adds x<square_low>, x<square_low>, x<square_mid0>
    adcs x<square_mid1>, x<square_mid1>, x<square_high0>
    adc x<square_high1>, x<square_high1>, xzr
    umov x<diagonal_a>, v<wide9>.d[0]
    umov x<diagonal_b>, v<wide9>.d[1]
    cmp x<diagonal_carry>, #1
    adcs x<diagonal_sum>, x<diagonal_a>, x<diagonal_b>
    cset x<diagonal_carry>, cs
    cmp x<subtract_carry>, #1
    sbcs x<imag_word>, x<square_low>, x<diagonal_sum>
    cset x<subtract_carry>, cs
    ins v<imag_cache4>.d[1], x<imag_word>
    // Native square column 10.
    mul x<square_low>, x<sum_for_square10>, x<sum_for_square0>
    umulh x<square_mid0>, x<sum_for_square10>, x<sum_for_square0>
    mul x<square_term_low>, x<sum_for_square9>, x<sum_for_square1>
    umulh x<square_term_high>, x<sum_for_square9>, x<sum_for_square1>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid0>, x<square_mid0>, x<square_term_high>
    adc x<square_high0>, xzr, xzr
    mul x<square_term_low>, x<sum_for_square8>, x<sum_for_square2>
    umulh x<square_term_high>, x<sum_for_square8>, x<sum_for_square2>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid0>, x<square_mid0>, x<square_term_high>
    adc x<square_high0>, x<square_high0>, xzr
    mul x<square_term_low>, x<sum_for_square7>, x<sum_for_square3>
    umulh x<square_term_high>, x<sum_for_square7>, x<sum_for_square3>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid0>, x<square_mid0>, x<square_term_high>
    adc x<square_high0>, x<square_high0>, xzr
    mul x<square_term_low>, x<sum_for_square6>, x<sum_for_square4>
    umulh x<square_term_high>, x<sum_for_square6>, x<sum_for_square4>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid0>, x<square_mid0>, x<square_term_high>
    adc x<square_high0>, x<square_high0>, xzr
    extr x<square_high0>, x<square_high0>, x<square_mid0>, #63
    extr x<square_mid0>, x<square_mid0>, x<square_low>, #63
    lsl x<square_low>, x<square_low>, #1
    mul x<square_term_low>, x<sum_for_square5>, x<sum_for_square5>
    umulh x<square_term_high>, x<sum_for_square5>, x<sum_for_square5>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid0>, x<square_mid0>, x<square_term_high>
    adc x<square_high0>, x<square_high0>, xzr
    adds x<square_low>, x<square_low>, x<square_mid1>
    adcs x<square_mid0>, x<square_mid0>, x<square_high1>
    adc x<square_high0>, x<square_high0>, xzr
    umov x<diagonal_a>, v<wide10>.d[0]
    umov x<diagonal_b>, v<wide10>.d[1]
    cmp x<diagonal_carry>, #1
    adcs x<diagonal_sum>, x<diagonal_a>, x<diagonal_b>
    cset x<diagonal_carry>, cs
    cmp x<subtract_carry>, #1
    sbcs x<imag_word>, x<square_low>, x<diagonal_sum>
    cset x<subtract_carry>, cs
    dup v<imag_cache5>.2d, x<imag_word>
    // Native square column 11.
    mul x<square_low>, x<sum_for_square10>, x<sum_for_square1>
    umulh x<square_mid1>, x<sum_for_square10>, x<sum_for_square1>
    mul x<square_term_low>, x<sum_for_square9>, x<sum_for_square2>
    umulh x<square_term_high>, x<sum_for_square9>, x<sum_for_square2>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid1>, x<square_mid1>, x<square_term_high>
    adc x<square_high1>, xzr, xzr
    mul x<square_term_low>, x<sum_for_square8>, x<sum_for_square3>
    umulh x<square_term_high>, x<sum_for_square8>, x<sum_for_square3>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid1>, x<square_mid1>, x<square_term_high>
    adc x<square_high1>, x<square_high1>, xzr
    mul x<square_term_low>, x<sum_for_square7>, x<sum_for_square4>
    umulh x<square_term_high>, x<sum_for_square7>, x<sum_for_square4>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid1>, x<square_mid1>, x<square_term_high>
    adc x<square_high1>, x<square_high1>, xzr
    mul x<square_term_low>, x<sum_for_square6>, x<sum_for_square5>
    umulh x<square_term_high>, x<sum_for_square6>, x<sum_for_square5>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid1>, x<square_mid1>, x<square_term_high>
    adc x<square_high1>, x<square_high1>, xzr
    extr x<square_high1>, x<square_high1>, x<square_mid1>, #63
    extr x<square_mid1>, x<square_mid1>, x<square_low>, #63
    lsl x<square_low>, x<square_low>, #1
    adds x<square_low>, x<square_low>, x<square_mid0>
    adcs x<square_mid1>, x<square_mid1>, x<square_high0>
    adc x<square_high1>, x<square_high1>, xzr
    umov x<diagonal_a>, v<wide11>.d[0]
    umov x<diagonal_b>, v<wide11>.d[1]
    cmp x<diagonal_carry>, #1
    adcs x<diagonal_sum>, x<diagonal_a>, x<diagonal_b>
    cset x<diagonal_carry>, cs
    cmp x<subtract_carry>, #1
    sbcs x<imag_word>, x<square_low>, x<diagonal_sum>
    cset x<subtract_carry>, cs
    ins v<imag_cache5>.d[1], x<imag_word>
    // Native square column 12.
    mul x<square_low>, x<sum_for_square10>, x<sum_for_square2>
    umulh x<square_mid0>, x<sum_for_square10>, x<sum_for_square2>
    mul x<square_term_low>, x<sum_for_square9>, x<sum_for_square3>
    umulh x<square_term_high>, x<sum_for_square9>, x<sum_for_square3>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid0>, x<square_mid0>, x<square_term_high>
    adc x<square_high0>, xzr, xzr
    mul x<square_term_low>, x<sum_for_square8>, x<sum_for_square4>
    umulh x<square_term_high>, x<sum_for_square8>, x<sum_for_square4>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid0>, x<square_mid0>, x<square_term_high>
    adc x<square_high0>, x<square_high0>, xzr
    mul x<square_term_low>, x<sum_for_square7>, x<sum_for_square5>
    umulh x<square_term_high>, x<sum_for_square7>, x<sum_for_square5>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid0>, x<square_mid0>, x<square_term_high>
    adc x<square_high0>, x<square_high0>, xzr
    extr x<square_high0>, x<square_high0>, x<square_mid0>, #63
    extr x<square_mid0>, x<square_mid0>, x<square_low>, #63
    lsl x<square_low>, x<square_low>, #1
    mul x<square_term_low>, x<sum_for_square6>, x<sum_for_square6>
    umulh x<square_term_high>, x<sum_for_square6>, x<sum_for_square6>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid0>, x<square_mid0>, x<square_term_high>
    adc x<square_high0>, x<square_high0>, xzr
    adds x<square_low>, x<square_low>, x<square_mid1>
    adcs x<square_mid0>, x<square_mid0>, x<square_high1>
    adc x<square_high0>, x<square_high0>, xzr
    umov x<diagonal_a>, v<wide12>.d[0]
    umov x<diagonal_b>, v<wide12>.d[1]
    cmp x<diagonal_carry>, #1
    adcs x<diagonal_sum>, x<diagonal_a>, x<diagonal_b>
    cset x<diagonal_carry>, cs
    cmp x<subtract_carry>, #1
    sbcs x<imag_word>, x<square_low>, x<diagonal_sum>
    cset x<subtract_carry>, cs
    dup v<imag_cache6>.2d, x<imag_word>
    // Native square column 13.
    mul x<square_low>, x<sum_for_square10>, x<sum_for_square3>
    umulh x<square_mid1>, x<sum_for_square10>, x<sum_for_square3>
    mul x<square_term_low>, x<sum_for_square9>, x<sum_for_square4>
    umulh x<square_term_high>, x<sum_for_square9>, x<sum_for_square4>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid1>, x<square_mid1>, x<square_term_high>
    adc x<square_high1>, xzr, xzr
    mul x<square_term_low>, x<sum_for_square8>, x<sum_for_square5>
    umulh x<square_term_high>, x<sum_for_square8>, x<sum_for_square5>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid1>, x<square_mid1>, x<square_term_high>
    adc x<square_high1>, x<square_high1>, xzr
    mul x<square_term_low>, x<sum_for_square7>, x<sum_for_square6>
    umulh x<square_term_high>, x<sum_for_square7>, x<sum_for_square6>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid1>, x<square_mid1>, x<square_term_high>
    adc x<square_high1>, x<square_high1>, xzr
    extr x<square_high1>, x<square_high1>, x<square_mid1>, #63
    extr x<square_mid1>, x<square_mid1>, x<square_low>, #63
    lsl x<square_low>, x<square_low>, #1
    adds x<square_low>, x<square_low>, x<square_mid0>
    adcs x<square_mid1>, x<square_mid1>, x<square_high0>
    adc x<square_high1>, x<square_high1>, xzr
    umov x<diagonal_a>, v<wide13>.d[0]
    umov x<diagonal_b>, v<wide13>.d[1]
    cmp x<diagonal_carry>, #1
    adcs x<diagonal_sum>, x<diagonal_a>, x<diagonal_b>
    cset x<diagonal_carry>, cs
    cmp x<subtract_carry>, #1
    sbcs x<imag_word>, x<square_low>, x<diagonal_sum>
    cset x<subtract_carry>, cs
    ins v<imag_cache6>.d[1], x<imag_word>
    // Native square column 14.
    mul x<square_low>, x<sum_for_square10>, x<sum_for_square4>
    umulh x<square_mid0>, x<sum_for_square10>, x<sum_for_square4>
    mul x<square_term_low>, x<sum_for_square9>, x<sum_for_square5>
    umulh x<square_term_high>, x<sum_for_square9>, x<sum_for_square5>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid0>, x<square_mid0>, x<square_term_high>
    adc x<square_high0>, xzr, xzr
    mul x<square_term_low>, x<sum_for_square8>, x<sum_for_square6>
    umulh x<square_term_high>, x<sum_for_square8>, x<sum_for_square6>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid0>, x<square_mid0>, x<square_term_high>
    adc x<square_high0>, x<square_high0>, xzr
    extr x<square_high0>, x<square_high0>, x<square_mid0>, #63
    extr x<square_mid0>, x<square_mid0>, x<square_low>, #63
    lsl x<square_low>, x<square_low>, #1
    mul x<square_term_low>, x<sum_for_square7>, x<sum_for_square7>
    umulh x<square_term_high>, x<sum_for_square7>, x<sum_for_square7>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid0>, x<square_mid0>, x<square_term_high>
    adc x<square_high0>, x<square_high0>, xzr
    adds x<square_low>, x<square_low>, x<square_mid1>
    adcs x<square_mid0>, x<square_mid0>, x<square_high1>
    adc x<square_high0>, x<square_high0>, xzr
    umov x<diagonal_a>, v<wide14>.d[0]
    umov x<diagonal_b>, v<wide14>.d[1]
    cmp x<diagonal_carry>, #1
    adcs x<diagonal_sum>, x<diagonal_a>, x<diagonal_b>
    cset x<diagonal_carry>, cs
    cmp x<subtract_carry>, #1
    sbcs x<imag_word>, x<square_low>, x<diagonal_sum>
    cset x<subtract_carry>, cs
    dup v<imag_cache7>.2d, x<imag_word>
    // Native square column 15.
    mul x<square_low>, x<sum_for_square10>, x<sum_for_square5>
    umulh x<square_mid1>, x<sum_for_square10>, x<sum_for_square5>
    mul x<square_term_low>, x<sum_for_square9>, x<sum_for_square6>
    umulh x<square_term_high>, x<sum_for_square9>, x<sum_for_square6>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid1>, x<square_mid1>, x<square_term_high>
    adc x<square_high1>, xzr, xzr
    mul x<square_term_low>, x<sum_for_square8>, x<sum_for_square7>
    umulh x<square_term_high>, x<sum_for_square8>, x<sum_for_square7>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid1>, x<square_mid1>, x<square_term_high>
    adc x<square_high1>, x<square_high1>, xzr
    extr x<square_high1>, x<square_high1>, x<square_mid1>, #63
    extr x<square_mid1>, x<square_mid1>, x<square_low>, #63
    lsl x<square_low>, x<square_low>, #1
    adds x<square_low>, x<square_low>, x<square_mid0>
    adcs x<square_mid1>, x<square_mid1>, x<square_high0>
    adc x<square_high1>, x<square_high1>, xzr
    umov x<diagonal_a>, v<wide15>.d[0]
    umov x<diagonal_b>, v<wide15>.d[1]
    cmp x<diagonal_carry>, #1
    adcs x<diagonal_sum>, x<diagonal_a>, x<diagonal_b>
    cset x<diagonal_carry>, cs
    cmp x<subtract_carry>, #1
    sbcs x<imag_word>, x<square_low>, x<diagonal_sum>
    cset x<subtract_carry>, cs
    ins v<imag_cache7>.d[1], x<imag_word>
    // Native square column 16.
    mul x<square_low>, x<sum_for_square10>, x<sum_for_square6>
    umulh x<square_mid0>, x<sum_for_square10>, x<sum_for_square6>
    mul x<square_term_low>, x<sum_for_square9>, x<sum_for_square7>
    umulh x<square_term_high>, x<sum_for_square9>, x<sum_for_square7>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid0>, x<square_mid0>, x<square_term_high>
    adc x<square_high0>, xzr, xzr
    extr x<square_high0>, x<square_high0>, x<square_mid0>, #63
    extr x<square_mid0>, x<square_mid0>, x<square_low>, #63
    lsl x<square_low>, x<square_low>, #1
    mul x<square_term_low>, x<sum_for_square8>, x<sum_for_square8>
    umulh x<square_term_high>, x<sum_for_square8>, x<sum_for_square8>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid0>, x<square_mid0>, x<square_term_high>
    adc x<square_high0>, x<square_high0>, xzr
    adds x<square_low>, x<square_low>, x<square_mid1>
    adcs x<square_mid0>, x<square_mid0>, x<square_high1>
    adc x<square_high0>, x<square_high0>, xzr
    umov x<diagonal_a>, v<wide16>.d[0]
    umov x<diagonal_b>, v<wide16>.d[1]
    cmp x<diagonal_carry>, #1
    adcs x<diagonal_sum>, x<diagonal_a>, x<diagonal_b>
    cset x<diagonal_carry>, cs
    cmp x<subtract_carry>, #1
    sbcs x<imag_word>, x<square_low>, x<diagonal_sum>
    cset x<subtract_carry>, cs
    dup v<imag_cache8>.2d, x<imag_word>
    // Native square column 17.
    mul x<square_low>, x<sum_for_square10>, x<sum_for_square7>
    umulh x<square_mid1>, x<sum_for_square10>, x<sum_for_square7>
    mul x<square_term_low>, x<sum_for_square9>, x<sum_for_square8>
    umulh x<square_term_high>, x<sum_for_square9>, x<sum_for_square8>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid1>, x<square_mid1>, x<square_term_high>
    adc x<square_high1>, xzr, xzr
    extr x<square_high1>, x<square_high1>, x<square_mid1>, #63
    extr x<square_mid1>, x<square_mid1>, x<square_low>, #63
    lsl x<square_low>, x<square_low>, #1
    adds x<square_low>, x<square_low>, x<square_mid0>
    adcs x<square_mid1>, x<square_mid1>, x<square_high0>
    adc x<square_high1>, x<square_high1>, xzr
    umov x<diagonal_a>, v<wide17>.d[0]
    umov x<diagonal_b>, v<wide17>.d[1]
    cmp x<diagonal_carry>, #1
    adcs x<diagonal_sum>, x<diagonal_a>, x<diagonal_b>
    cset x<diagonal_carry>, cs
    cmp x<subtract_carry>, #1
    sbcs x<imag_word>, x<square_low>, x<diagonal_sum>
    cset x<subtract_carry>, cs
    ins v<imag_cache8>.d[1], x<imag_word>
    // Native square column 18.
    mul x<square_low>, x<sum_for_square10>, x<sum_for_square8>
    umulh x<square_mid0>, x<sum_for_square10>, x<sum_for_square8>
    lsr x<square_high0>, x<square_mid0>, #63
    extr x<square_mid0>, x<square_mid0>, x<square_low>, #63
    lsl x<square_low>, x<square_low>, #1
    mul x<square_term_low>, x<sum_for_square9>, x<sum_for_square9>
    umulh x<square_term_high>, x<sum_for_square9>, x<sum_for_square9>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid0>, x<square_mid0>, x<square_term_high>
    adc x<square_high0>, x<square_high0>, xzr
    adds x<square_low>, x<square_low>, x<square_mid1>
    adcs x<square_mid0>, x<square_mid0>, x<square_high1>
    adc x<square_high0>, x<square_high0>, xzr
    umov x<diagonal_a>, v<wide18>.d[0]
    umov x<diagonal_b>, v<wide18>.d[1]
    cmp x<diagonal_carry>, #1
    adcs x<diagonal_sum>, x<diagonal_a>, x<diagonal_b>
    cset x<diagonal_carry>, cs
    cmp x<subtract_carry>, #1
    sbcs x<imag_word>, x<square_low>, x<diagonal_sum>
    cset x<subtract_carry>, cs
    dup v<imag_cache9>.2d, x<imag_word>
    // Native square column 19.
    mul x<square_low>, x<sum_for_square10>, x<sum_for_square9>
    umulh x<square_mid1>, x<sum_for_square10>, x<sum_for_square9>
    lsr x<square_high1>, x<square_mid1>, #63
    extr x<square_mid1>, x<square_mid1>, x<square_low>, #63
    lsl x<square_low>, x<square_low>, #1
    adds x<square_low>, x<square_low>, x<square_mid0>
    adcs x<square_mid1>, x<square_mid1>, x<square_high0>
    adc x<square_high1>, x<square_high1>, xzr
    umov x<diagonal_a>, v<wide19>.d[0]
    umov x<diagonal_b>, v<wide19>.d[1]
    cmp x<diagonal_carry>, #1
    adcs x<diagonal_sum>, x<diagonal_a>, x<diagonal_b>
    cset x<diagonal_carry>, cs
    cmp x<subtract_carry>, #1
    sbcs x<imag_word>, x<square_low>, x<diagonal_sum>
    cset x<subtract_carry>, cs
    ins v<imag_cache9>.d[1], x<imag_word>
    // Native square column 20.
    mul x<square_low>, x<sum_for_square10>, x<sum_for_square10>
    umulh x<square_mid0>, x<sum_for_square10>, x<sum_for_square10>
    mov x<square_high0>, #0
    adds x<square_low>, x<square_low>, x<square_mid1>
    adcs x<square_mid0>, x<square_mid0>, x<square_high1>
    adc x<square_high0>, x<square_high0>, xzr
    umov x<diagonal_a>, v<wide20>.d[0]
    umov x<diagonal_b>, v<wide20>.d[1]
    cmp x<diagonal_carry>, #1
    adcs x<diagonal_sum>, x<diagonal_a>, x<diagonal_b>
    cset x<diagonal_carry>, cs
    cmp x<subtract_carry>, #1
    sbcs x<imag_word>, x<square_low>, x<diagonal_sum>
    cset x<subtract_carry>, cs
    dup v<imag_cache10>.2d, x<imag_word>
    // Native square column 21.
    umov x<diagonal_a>, v<wide21>.d[0]
    umov x<diagonal_b>, v<wide21>.d[1]
    cmp x<diagonal_carry>, #1
    adc x<diagonal_sum>, x<diagonal_a>, x<diagonal_b>
    cmp x<subtract_carry>, #1
    sbc x<imag_word>, x<square_mid0>, x<diagonal_sum>
    ins v<imag_cache10>.d[1], x<imag_word>
    umov x<product0>, v<imag_cache0>.d[0]
    umov x<product1>, v<imag_cache0>.d[1]
    umov x<product2>, v<imag_cache1>.d[0]
    umov x<product3>, v<imag_cache1>.d[1]
    umov x<product4>, v<imag_cache2>.d[0]
    umov x<product5>, v<imag_cache2>.d[1]
    umov x<product6>, v<imag_cache3>.d[0]
    umov x<product7>, v<imag_cache3>.d[1]
    umov x<product8>, v<imag_cache4>.d[0]
    umov x<product9>, v<imag_cache4>.d[1]
    umov x<product10>, v<imag_cache5>.d[0]
    umov x<product11>, v<imag_cache5>.d[1]
    umov x<product12>, v<imag_cache6>.d[0]
    umov x<product13>, v<imag_cache6>.d[1]
    umov x<product14>, v<imag_cache7>.d[0]
    umov x<product15>, v<imag_cache7>.d[1]
    umov x<product16>, v<imag_cache8>.d[0]
    umov x<product17>, v<imag_cache8>.d[1]
    umov x<product18>, v<imag_cache9>.d[0]
    umov x<product19>, v<imag_cache9>.d[1]
    umov x<product20>, v<imag_cache10>.d[0]
    umov x<product21>, v<imag_cache10>.d[1]

    // W = 2^64, R = W^11 and p = 285212672*W^10 - 1.
    // m = ((T mod R)*(1+285212672*W^10)) mod R. The carry from its top word is e.
    mul x<partial_mont>, x<product0>, x<modulus_top_plus_one>
    adds x<product10>, x<product10>, x<partial_mont>
    // U = (T + m*p)/R = (T >> 704) + floor(285212672*m/W) + e.
    mul x<partial_mont>, x<product1>, x<modulus_top_plus_one>
    adcs x<product11>, x<product11>, x<partial_mont>
    mul x<partial_mont>, x<product2>, x<modulus_top_plus_one>
    adcs x<product12>, x<product12>, x<partial_mont>
    mul x<partial_mont>, x<product3>, x<modulus_top_plus_one>
    adcs x<product13>, x<product13>, x<partial_mont>
    mul x<partial_mont>, x<product4>, x<modulus_top_plus_one>
    adcs x<product14>, x<product14>, x<partial_mont>
    mul x<partial_mont>, x<product5>, x<modulus_top_plus_one>
    adcs x<product15>, x<product15>, x<partial_mont>
    mul x<partial_mont>, x<product6>, x<modulus_top_plus_one>
    adcs x<product16>, x<product16>, x<partial_mont>
    mul x<partial_mont>, x<product7>, x<modulus_top_plus_one>
    adcs x<product17>, x<product17>, x<partial_mont>
    mul x<partial_mont>, x<product8>, x<modulus_top_plus_one>
    adcs x<product18>, x<product18>, x<partial_mont>
    mul x<partial_mont>, x<product9>, x<modulus_top_plus_one>
    adcs x<product19>, x<product19>, x<partial_mont>
    mul x<partial_mont>, x<product10>, x<modulus_top_plus_one>
    adcs x<product20>, x<product20>, x<partial_mont>
    adc x<product21>, x<product21>, xzr
    // Add the upper halves.
    umulh x<partial_mont>, x<product0>, x<modulus_top_plus_one>
    adds x<product11>, x<product11>, x<partial_mont>
    umulh x<partial_mont>, x<product1>, x<modulus_top_plus_one>
    adcs x<product12>, x<product12>, x<partial_mont>
    umulh x<partial_mont>, x<product2>, x<modulus_top_plus_one>
    adcs x<product13>, x<product13>, x<partial_mont>
    umulh x<partial_mont>, x<product3>, x<modulus_top_plus_one>
    adcs x<product14>, x<product14>, x<partial_mont>
    umulh x<partial_mont>, x<product4>, x<modulus_top_plus_one>
    adcs x<product15>, x<product15>, x<partial_mont>
    umulh x<partial_mont>, x<product5>, x<modulus_top_plus_one>
    adcs x<product16>, x<product16>, x<partial_mont>
    umulh x<partial_mont>, x<product6>, x<modulus_top_plus_one>
    adcs x<product17>, x<product17>, x<partial_mont>
    umulh x<partial_mont>, x<product7>, x<modulus_top_plus_one>
    adcs x<product18>, x<product18>, x<partial_mont>
    umulh x<partial_mont>, x<product8>, x<modulus_top_plus_one>
    adcs x<product19>, x<product19>, x<partial_mont>
    umulh x<partial_mont>, x<product9>, x<modulus_top_plus_one>
    adcs x<product20>, x<product20>, x<partial_mont>
    umulh x<partial_mont>, x<product10>, x<modulus_top_plus_one>
    adc x<product21>, x<product21>, x<partial_mont>
    stp x<product11>, x<product12>, [x0, #88] // @slothy:writes=[field_buffers]
    stp x<product13>, x<product14>, [x0, #104] // @slothy:writes=[field_buffers]
    stp x<product15>, x<product16>, [x0, #120] // @slothy:writes=[field_buffers]
    stp x<product17>, x<product18>, [x0, #136] // @slothy:writes=[field_buffers]
    stp x<product19>, x<product20>, [x0, #152] // @slothy:writes=[field_buffers]
    str x<product21>, [x0, #168] // @slothy:writes=[field_buffers]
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
.size fe17t2p664m1_xp2a1_montsqr_ulazy2p_ulazy2p, .-fe17t2p664m1_xp2a1_montsqr_ulazy2p_ulazy2p
.section .note.GNU-stack,"",%progbits
