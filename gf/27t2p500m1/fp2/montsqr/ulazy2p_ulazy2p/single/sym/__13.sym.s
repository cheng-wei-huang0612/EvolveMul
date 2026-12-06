// @id: gf_fp2_27t2p500m1_xp2a1_montsqr_ulazy2p_ulazy2p__13
// @tags: fp2, montgomery, square, neon, radix30, lazy-output, signed-triangular, streamed-diagonal-sum
// @parent: gf_fp2_27t2p500m1_xp2a1_montsqr_ulazy2p_ulazy2p__0
// @note: Interpolate from three squares and add p only when the real quotient is negative. Cache 8 pre-doubled low digit pairs. Subtract each diagonal sum as the native square retires its corresponding limb.

// x0 = out, x1 = a. Inputs and outputs are in [0,2p), with 8 words per coefficient.
.text
.p2align 6
.global fe27t2p500m1_xp2a1_montsqr_ulazy2p_ulazy2p
.type fe27t2p500m1_xp2a1_montsqr_ulazy2p_ulazy2p, %function
fe27t2p500m1_xp2a1_montsqr_ulazy2p_ulazy2p:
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
    ushr v<radix_mask>.4s, v<radix_mask>.4s, #2
    movi v<input_zero>.16b, #0
    ldr q<raw0>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr q<raw1>, [x1, #16] // @slothy:reads=[field_buffers]
    ldr q<raw2>, [x1, #32] // @slothy:reads=[field_buffers]
    ldr q<raw3>, [x1, #48] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<raw0>.16b, v<raw0>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<raw0>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<a0>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<window>.16b, v<raw0>.16b, v<raw1>.16b, #15
    ext v<upper>.16b, v<window>.16b, v<window>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<window>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<a1>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<window>.16b, v<raw1>.16b, v<raw2>.16b, #14
    ext v<upper>.16b, v<window>.16b, v<window>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<window>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<a2>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<window>.16b, v<raw2>.16b, v<raw3>.16b, #13
    ext v<upper>.16b, v<window>.16b, v<window>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<window>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<a3>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<window>.16b, v<raw3>.16b, v<input_zero>.16b, #12
    ext v<upper>.16b, v<window>.16b, v<window>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<window>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<a4>.16b, v<digits>.16b, v<radix_mask>.16b
    ldr q<raw0>, [x1, #64] // @slothy:reads=[field_buffers]
    ldr q<raw1>, [x1, #80] // @slothy:reads=[field_buffers]
    ldr q<raw2>, [x1, #96] // @slothy:reads=[field_buffers]
    ldr q<raw3>, [x1, #112] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<raw0>.16b, v<raw0>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<raw0>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<b0>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<window>.16b, v<raw0>.16b, v<raw1>.16b, #15
    ext v<upper>.16b, v<window>.16b, v<window>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<window>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<b1>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<window>.16b, v<raw1>.16b, v<raw2>.16b, #14
    ext v<upper>.16b, v<window>.16b, v<window>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<window>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<b2>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<window>.16b, v<raw2>.16b, v<raw3>.16b, #13
    ext v<upper>.16b, v<window>.16b, v<window>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<window>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<b3>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<window>.16b, v<raw3>.16b, v<input_zero>.16b, #12
    ext v<upper>.16b, v<window>.16b, v<window>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<window>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<b4>.16b, v<digits>.16b, v<radix_mask>.16b
    zip1 v<left0>.4s, v<a0>.4s, v<b0>.4s
    shl v<double0>.4s, v<left0>.4s, #1
    zip2 v<left1>.4s, v<a0>.4s, v<b0>.4s
    shl v<double1>.4s, v<left1>.4s, #1
    zip1 v<left2>.4s, v<a1>.4s, v<b1>.4s
    shl v<double2>.4s, v<left2>.4s, #1
    zip2 v<left3>.4s, v<a1>.4s, v<b1>.4s
    shl v<double3>.4s, v<left3>.4s, #1
    zip1 v<left4>.4s, v<a2>.4s, v<b2>.4s
    shl v<double4>.4s, v<left4>.4s, #1
    zip2 v<left5>.4s, v<a2>.4s, v<b2>.4s
    shl v<double5>.4s, v<left5>.4s, #1
    zip1 v<left6>.4s, v<a3>.4s, v<b3>.4s
    shl v<double6>.4s, v<left6>.4s, #1
    zip2 v<left7>.4s, v<a3>.4s, v<b3>.4s
    shl v<double7>.4s, v<left7>.4s, #1
    zip1 v<left8>.4s, v<a4>.4s, v<b4>.4s
    // Convolve column 0 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left0>.2s, v<left0>.2s
    orr v<wide0>.16b, v<accumulator0>.16b, v<accumulator0>.16b
    // Convolve column 1 with one coefficient in each lane.
    ext v<square_swap>.16b, v<double0>.16b, v<double0>.16b, #8
    umull2 v<accumulator1>.2d, v<left0>.4s, v<square_swap>.4s
    usra v<accumulator1>.2d, v<accumulator0>.2d, #30
    sli v<wide0>.2d, v<accumulator1>.2d, #30
    // Convolve column 2 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left1>.2s, v<double0>.2s
    umlal2 v<accumulator0>.2d, v<left0>.4s, v<left0>.4s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #30
    sli v<wide0>.2d, v<accumulator0>.2d, #60
    ushr v<wide1>.2d, v<accumulator0>.2d, #4
    // Convolve column 3 with one coefficient in each lane.
    ext v<square_swap>.16b, v<double0>.16b, v<double0>.16b, #8
    umull2 v<accumulator1>.2d, v<left1>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left1>.2s, v<square_swap>.2s
    usra v<accumulator1>.2d, v<accumulator0>.2d, #30
    sli v<wide1>.2d, v<accumulator1>.2d, #26
    // Convolve column 4 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left2>.2s, v<double0>.2s
    umlal2 v<accumulator0>.2d, v<left1>.4s, v<double0>.4s
    umlal v<accumulator0>.2d, v<left1>.2s, v<left1>.2s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #30
    sli v<wide1>.2d, v<accumulator0>.2d, #56
    ushr v<wide2>.2d, v<accumulator0>.2d, #8
    // Convolve column 5 with one coefficient in each lane.
    ext v<square_swap>.16b, v<double0>.16b, v<double0>.16b, #8
    umull2 v<accumulator1>.2d, v<left2>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left2>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<double1>.16b, v<double1>.16b, #8
    umlal2 v<accumulator1>.2d, v<left1>.4s, v<square_swap>.4s
    usra v<accumulator1>.2d, v<accumulator0>.2d, #30
    sli v<wide2>.2d, v<accumulator1>.2d, #22
    // Convolve column 6 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left3>.2s, v<double0>.2s
    umlal2 v<accumulator0>.2d, v<left2>.4s, v<double0>.4s
    umlal v<accumulator0>.2d, v<left2>.2s, v<double1>.2s
    umlal2 v<accumulator0>.2d, v<left1>.4s, v<left1>.4s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #30
    sli v<wide2>.2d, v<accumulator0>.2d, #52
    ushr v<wide3>.2d, v<accumulator0>.2d, #12
    // Convolve column 7 with one coefficient in each lane.
    ext v<square_swap>.16b, v<double0>.16b, v<double0>.16b, #8
    umull2 v<accumulator1>.2d, v<left3>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left3>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<double1>.16b, v<double1>.16b, #8
    umlal2 v<accumulator1>.2d, v<left2>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left2>.2s, v<square_swap>.2s
    usra v<accumulator1>.2d, v<accumulator0>.2d, #30
    sli v<wide3>.2d, v<accumulator1>.2d, #18
    // Convolve column 8 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left4>.2s, v<double0>.2s
    umlal2 v<accumulator0>.2d, v<left3>.4s, v<double0>.4s
    umlal v<accumulator0>.2d, v<left3>.2s, v<double1>.2s
    umlal2 v<accumulator0>.2d, v<left2>.4s, v<double1>.4s
    umlal v<accumulator0>.2d, v<left2>.2s, v<left2>.2s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #30
    sli v<wide3>.2d, v<accumulator0>.2d, #48
    ushr v<wide4>.2d, v<accumulator0>.2d, #16
    // Convolve column 9 with one coefficient in each lane.
    ext v<square_swap>.16b, v<double0>.16b, v<double0>.16b, #8
    umull2 v<accumulator1>.2d, v<left4>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left4>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<double1>.16b, v<double1>.16b, #8
    umlal2 v<accumulator1>.2d, v<left3>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left3>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<double2>.16b, v<double2>.16b, #8
    umlal2 v<accumulator1>.2d, v<left2>.4s, v<square_swap>.4s
    usra v<accumulator1>.2d, v<accumulator0>.2d, #30
    sli v<wide4>.2d, v<accumulator1>.2d, #14
    // Convolve column 10 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left5>.2s, v<double0>.2s
    umlal2 v<accumulator0>.2d, v<left4>.4s, v<double0>.4s
    umlal v<accumulator0>.2d, v<left4>.2s, v<double1>.2s
    umlal2 v<accumulator0>.2d, v<left3>.4s, v<double1>.4s
    umlal v<accumulator0>.2d, v<left3>.2s, v<double2>.2s
    umlal2 v<accumulator0>.2d, v<left2>.4s, v<left2>.4s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #30
    sli v<wide4>.2d, v<accumulator0>.2d, #44
    ushr v<wide5>.2d, v<accumulator0>.2d, #20
    // Convolve column 11 with one coefficient in each lane.
    ext v<square_swap>.16b, v<double0>.16b, v<double0>.16b, #8
    umull2 v<accumulator1>.2d, v<left5>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left5>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<double1>.16b, v<double1>.16b, #8
    umlal2 v<accumulator1>.2d, v<left4>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left4>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<double2>.16b, v<double2>.16b, #8
    umlal2 v<accumulator1>.2d, v<left3>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left3>.2s, v<square_swap>.2s
    usra v<accumulator1>.2d, v<accumulator0>.2d, #30
    sli v<wide5>.2d, v<accumulator1>.2d, #10
    // Convolve column 12 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left6>.2s, v<double0>.2s
    umlal2 v<accumulator0>.2d, v<left5>.4s, v<double0>.4s
    umlal v<accumulator0>.2d, v<left5>.2s, v<double1>.2s
    umlal2 v<accumulator0>.2d, v<left4>.4s, v<double1>.4s
    umlal v<accumulator0>.2d, v<left4>.2s, v<double2>.2s
    umlal2 v<accumulator0>.2d, v<left3>.4s, v<double2>.4s
    umlal v<accumulator0>.2d, v<left3>.2s, v<left3>.2s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #30
    sli v<wide5>.2d, v<accumulator0>.2d, #40
    ushr v<wide6>.2d, v<accumulator0>.2d, #24
    // Convolve column 13 with one coefficient in each lane.
    ext v<square_swap>.16b, v<double0>.16b, v<double0>.16b, #8
    umull2 v<accumulator1>.2d, v<left6>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left6>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<double1>.16b, v<double1>.16b, #8
    umlal2 v<accumulator1>.2d, v<left5>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left5>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<double2>.16b, v<double2>.16b, #8
    umlal2 v<accumulator1>.2d, v<left4>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left4>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<double3>.16b, v<double3>.16b, #8
    umlal2 v<accumulator1>.2d, v<left3>.4s, v<square_swap>.4s
    usra v<accumulator1>.2d, v<accumulator0>.2d, #30
    sli v<wide6>.2d, v<accumulator1>.2d, #6
    // Convolve column 14 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left7>.2s, v<double0>.2s
    umlal2 v<accumulator0>.2d, v<left6>.4s, v<double0>.4s
    umlal v<accumulator0>.2d, v<left6>.2s, v<double1>.2s
    umlal2 v<accumulator0>.2d, v<left5>.4s, v<double1>.4s
    umlal v<accumulator0>.2d, v<left5>.2s, v<double2>.2s
    umlal2 v<accumulator0>.2d, v<left4>.4s, v<double2>.4s
    umlal v<accumulator0>.2d, v<left4>.2s, v<double3>.2s
    umlal2 v<accumulator0>.2d, v<left3>.4s, v<left3>.4s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #30
    sli v<wide6>.2d, v<accumulator0>.2d, #36
    ushr v<wide7>.2d, v<accumulator0>.2d, #28
    // Convolve column 15 with one coefficient in each lane.
    ext v<square_swap>.16b, v<double0>.16b, v<double0>.16b, #8
    umull2 v<accumulator1>.2d, v<left7>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left7>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<double1>.16b, v<double1>.16b, #8
    umlal2 v<accumulator1>.2d, v<left6>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left6>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<double2>.16b, v<double2>.16b, #8
    umlal2 v<accumulator1>.2d, v<left5>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left5>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<double3>.16b, v<double3>.16b, #8
    umlal2 v<accumulator1>.2d, v<left4>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left4>.2s, v<square_swap>.2s
    usra v<accumulator1>.2d, v<accumulator0>.2d, #30
    sli v<wide7>.2d, v<accumulator1>.2d, #2
    // Convolve column 16 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left8>.2s, v<double0>.2s
    umlal2 v<accumulator0>.2d, v<left7>.4s, v<double0>.4s
    umlal v<accumulator0>.2d, v<left7>.2s, v<double1>.2s
    umlal2 v<accumulator0>.2d, v<left6>.4s, v<double1>.4s
    umlal v<accumulator0>.2d, v<left6>.2s, v<double2>.2s
    umlal2 v<accumulator0>.2d, v<left5>.4s, v<double2>.4s
    umlal v<accumulator0>.2d, v<left5>.2s, v<double3>.2s
    umlal2 v<accumulator0>.2d, v<left4>.4s, v<double3>.4s
    umlal v<accumulator0>.2d, v<left4>.2s, v<left4>.2s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #30
    sli v<wide7>.2d, v<accumulator0>.2d, #32
    // Convolve column 17 with one coefficient in each lane.
    ext v<square_swap>.16b, v<double0>.16b, v<double0>.16b, #8
    umull v<accumulator1>.2d, v<left8>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<double1>.16b, v<double1>.16b, #8
    umlal2 v<accumulator1>.2d, v<left7>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left7>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<double2>.16b, v<double2>.16b, #8
    umlal2 v<accumulator1>.2d, v<left6>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left6>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<double3>.16b, v<double3>.16b, #8
    umlal2 v<accumulator1>.2d, v<left5>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left5>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<double4>.16b, v<double4>.16b, #8
    umlal2 v<accumulator1>.2d, v<left4>.4s, v<square_swap>.4s
    usra v<accumulator1>.2d, v<accumulator0>.2d, #30
    sli v<wide7>.2d, v<accumulator1>.2d, #62
    ushr v<wide8>.2d, v<accumulator1>.2d, #2
    // Convolve column 18 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left8>.2s, v<double1>.2s
    umlal2 v<accumulator0>.2d, v<left7>.4s, v<double1>.4s
    umlal v<accumulator0>.2d, v<left7>.2s, v<double2>.2s
    umlal2 v<accumulator0>.2d, v<left6>.4s, v<double2>.4s
    umlal v<accumulator0>.2d, v<left6>.2s, v<double3>.2s
    umlal2 v<accumulator0>.2d, v<left5>.4s, v<double3>.4s
    umlal v<accumulator0>.2d, v<left5>.2s, v<double4>.2s
    umlal2 v<accumulator0>.2d, v<left4>.4s, v<left4>.4s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #30
    sli v<wide8>.2d, v<accumulator0>.2d, #28
    // Convolve column 19 with one coefficient in each lane.
    ext v<square_swap>.16b, v<double1>.16b, v<double1>.16b, #8
    umull v<accumulator1>.2d, v<left8>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<double2>.16b, v<double2>.16b, #8
    umlal2 v<accumulator1>.2d, v<left7>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left7>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<double3>.16b, v<double3>.16b, #8
    umlal2 v<accumulator1>.2d, v<left6>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left6>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<double4>.16b, v<double4>.16b, #8
    umlal2 v<accumulator1>.2d, v<left5>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left5>.2s, v<square_swap>.2s
    usra v<accumulator1>.2d, v<accumulator0>.2d, #30
    sli v<wide8>.2d, v<accumulator1>.2d, #58
    ushr v<wide9>.2d, v<accumulator1>.2d, #6
    // Convolve column 20 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left8>.2s, v<double2>.2s
    umlal2 v<accumulator0>.2d, v<left7>.4s, v<double2>.4s
    umlal v<accumulator0>.2d, v<left7>.2s, v<double3>.2s
    umlal2 v<accumulator0>.2d, v<left6>.4s, v<double3>.4s
    umlal v<accumulator0>.2d, v<left6>.2s, v<double4>.2s
    umlal2 v<accumulator0>.2d, v<left5>.4s, v<double4>.4s
    umlal v<accumulator0>.2d, v<left5>.2s, v<left5>.2s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #30
    sli v<wide9>.2d, v<accumulator0>.2d, #24
    // Convolve column 21 with one coefficient in each lane.
    ext v<square_swap>.16b, v<double2>.16b, v<double2>.16b, #8
    umull v<accumulator1>.2d, v<left8>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<double3>.16b, v<double3>.16b, #8
    umlal2 v<accumulator1>.2d, v<left7>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left7>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<double4>.16b, v<double4>.16b, #8
    umlal2 v<accumulator1>.2d, v<left6>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left6>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<double5>.16b, v<double5>.16b, #8
    umlal2 v<accumulator1>.2d, v<left5>.4s, v<square_swap>.4s
    usra v<accumulator1>.2d, v<accumulator0>.2d, #30
    sli v<wide9>.2d, v<accumulator1>.2d, #54
    ushr v<wide10>.2d, v<accumulator1>.2d, #10
    // Convolve column 22 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left8>.2s, v<double3>.2s
    umlal2 v<accumulator0>.2d, v<left7>.4s, v<double3>.4s
    umlal v<accumulator0>.2d, v<left7>.2s, v<double4>.2s
    umlal2 v<accumulator0>.2d, v<left6>.4s, v<double4>.4s
    umlal v<accumulator0>.2d, v<left6>.2s, v<double5>.2s
    umlal2 v<accumulator0>.2d, v<left5>.4s, v<left5>.4s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #30
    sli v<wide10>.2d, v<accumulator0>.2d, #20
    // Convolve column 23 with one coefficient in each lane.
    ext v<square_swap>.16b, v<double3>.16b, v<double3>.16b, #8
    umull v<accumulator1>.2d, v<left8>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<double4>.16b, v<double4>.16b, #8
    umlal2 v<accumulator1>.2d, v<left7>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left7>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<double5>.16b, v<double5>.16b, #8
    umlal2 v<accumulator1>.2d, v<left6>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left6>.2s, v<square_swap>.2s
    usra v<accumulator1>.2d, v<accumulator0>.2d, #30
    sli v<wide10>.2d, v<accumulator1>.2d, #50
    ushr v<wide11>.2d, v<accumulator1>.2d, #14
    // Convolve column 24 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left8>.2s, v<double4>.2s
    umlal2 v<accumulator0>.2d, v<left7>.4s, v<double4>.4s
    umlal v<accumulator0>.2d, v<left7>.2s, v<double5>.2s
    umlal2 v<accumulator0>.2d, v<left6>.4s, v<double5>.4s
    umlal v<accumulator0>.2d, v<left6>.2s, v<left6>.2s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #30
    sli v<wide11>.2d, v<accumulator0>.2d, #16
    // Convolve column 25 with one coefficient in each lane.
    ext v<square_swap>.16b, v<double4>.16b, v<double4>.16b, #8
    umull v<accumulator1>.2d, v<left8>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<double5>.16b, v<double5>.16b, #8
    umlal2 v<accumulator1>.2d, v<left7>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left7>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<double6>.16b, v<double6>.16b, #8
    umlal2 v<accumulator1>.2d, v<left6>.4s, v<square_swap>.4s
    usra v<accumulator1>.2d, v<accumulator0>.2d, #30
    sli v<wide11>.2d, v<accumulator1>.2d, #46
    ushr v<wide12>.2d, v<accumulator1>.2d, #18
    // Convolve column 26 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left8>.2s, v<double5>.2s
    umlal2 v<accumulator0>.2d, v<left7>.4s, v<double5>.4s
    umlal v<accumulator0>.2d, v<left7>.2s, v<double6>.2s
    umlal2 v<accumulator0>.2d, v<left6>.4s, v<left6>.4s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #30
    sli v<wide12>.2d, v<accumulator0>.2d, #12
    // Convolve column 27 with one coefficient in each lane.
    ext v<square_swap>.16b, v<double5>.16b, v<double5>.16b, #8
    umull v<accumulator1>.2d, v<left8>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<double6>.16b, v<double6>.16b, #8
    umlal2 v<accumulator1>.2d, v<left7>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left7>.2s, v<square_swap>.2s
    usra v<accumulator1>.2d, v<accumulator0>.2d, #30
    sli v<wide12>.2d, v<accumulator1>.2d, #42
    ushr v<wide13>.2d, v<accumulator1>.2d, #22
    // Convolve column 28 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left8>.2s, v<double6>.2s
    umlal2 v<accumulator0>.2d, v<left7>.4s, v<double6>.4s
    umlal v<accumulator0>.2d, v<left7>.2s, v<left7>.2s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #30
    sli v<wide13>.2d, v<accumulator0>.2d, #8
    // Convolve column 29 with one coefficient in each lane.
    ext v<square_swap>.16b, v<double6>.16b, v<double6>.16b, #8
    umull v<accumulator1>.2d, v<left8>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<double7>.16b, v<double7>.16b, #8
    umlal2 v<accumulator1>.2d, v<left7>.4s, v<square_swap>.4s
    usra v<accumulator1>.2d, v<accumulator0>.2d, #30
    sli v<wide13>.2d, v<accumulator1>.2d, #38
    ushr v<wide14>.2d, v<accumulator1>.2d, #26
    // Convolve column 30 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left8>.2s, v<double7>.2s
    umlal2 v<accumulator0>.2d, v<left7>.4s, v<left7>.4s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #30
    sli v<wide14>.2d, v<accumulator0>.2d, #4
    // Convolve column 31 with one coefficient in each lane.
    ext v<square_swap>.16b, v<double7>.16b, v<double7>.16b, #8
    umull v<accumulator1>.2d, v<left8>.2s, v<square_swap>.2s
    usra v<accumulator1>.2d, v<accumulator0>.2d, #30
    sli v<wide14>.2d, v<accumulator1>.2d, #34
    // Convolve column 32 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left8>.2s, v<left8>.2s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #30
    orr v<wide15>.16b, v<accumulator0>.16b, v<accumulator0>.16b
    mov x<modulus_top_plus_one>, #0x1b0000000000000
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
    sbc x<product15>, x<diagonal_a>, x<diagonal_b>

    // W = 2^64, R = W^8 and p = 121597189939003392*W^7 - 1.
    // m = ((T mod R)*(1+121597189939003392*W^7)) mod R. The carry from its top word is e.
    mul x<partial_mont>, x<product0>, x<modulus_top_plus_one>
    adds x<product7>, x<product7>, x<partial_mont>
    // U = (T + m*p)/R = (T >> 512) + floor(121597189939003392*m/W) + e.
    mul x<partial_mont>, x<product1>, x<modulus_top_plus_one>
    adcs x<product8>, x<product8>, x<partial_mont>
    mul x<partial_mont>, x<product2>, x<modulus_top_plus_one>
    adcs x<product9>, x<product9>, x<partial_mont>
    mul x<partial_mont>, x<product3>, x<modulus_top_plus_one>
    adcs x<product10>, x<product10>, x<partial_mont>
    mul x<partial_mont>, x<product4>, x<modulus_top_plus_one>
    adcs x<product11>, x<product11>, x<partial_mont>
    mul x<partial_mont>, x<product5>, x<modulus_top_plus_one>
    adcs x<product12>, x<product12>, x<partial_mont>
    mul x<partial_mont>, x<product6>, x<modulus_top_plus_one>
    adcs x<product13>, x<product13>, x<partial_mont>
    mul x<partial_mont>, x<product7>, x<modulus_top_plus_one>
    adcs x<product14>, x<product14>, x<partial_mont>
    adc x<product15>, x<product15>, xzr
    // Add the upper halves.
    umulh x<partial_mont>, x<product0>, x<modulus_top_plus_one>
    adds x<product8>, x<product8>, x<partial_mont>
    umulh x<partial_mont>, x<product1>, x<modulus_top_plus_one>
    adcs x<product9>, x<product9>, x<partial_mont>
    umulh x<partial_mont>, x<product2>, x<modulus_top_plus_one>
    adcs x<product10>, x<product10>, x<partial_mont>
    umulh x<partial_mont>, x<product3>, x<modulus_top_plus_one>
    adcs x<product11>, x<product11>, x<partial_mont>
    umulh x<partial_mont>, x<product4>, x<modulus_top_plus_one>
    adcs x<product12>, x<product12>, x<partial_mont>
    umulh x<partial_mont>, x<product5>, x<modulus_top_plus_one>
    adcs x<product13>, x<product13>, x<partial_mont>
    umulh x<partial_mont>, x<product6>, x<modulus_top_plus_one>
    adcs x<product14>, x<product14>, x<partial_mont>
    umulh x<partial_mont>, x<product7>, x<modulus_top_plus_one>
    adc x<product15>, x<product15>, x<partial_mont>
    sbfx x<negative>, x<product15>, #63, #1
    and x<top_restore>, x<modulus_top_plus_one>, x<negative>
    adds x<product8>, x<product8>, x<negative>
    adcs x<product9>, x<product9>, x<negative>
    adcs x<product10>, x<product10>, x<negative>
    adcs x<product11>, x<product11>, x<negative>
    adcs x<product12>, x<product12>, x<negative>
    adcs x<product13>, x<product13>, x<negative>
    adcs x<product14>, x<product14>, x<negative>
    adc x<product15>, x<product15>, x<negative>
    add x<product15>, x<product15>, x<top_restore>
    dup v<real_cache0>.2d, x<product8>
    ins v<real_cache0>.d[1], x<product9>
    dup v<real_cache1>.2d, x<product10>
    ins v<real_cache1>.d[1], x<product11>
    dup v<real_cache2>.2d, x<product12>
    ins v<real_cache2>.d[1], x<product13>
    dup v<real_cache3>.2d, x<product14>
    ins v<real_cache3>.d[1], x<product15>
    ldp x<factor_x0>, x<factor_x1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<factor_y0>, x<factor_y1>, [x1, #64] // @slothy:reads=[field_buffers]
    adds x<sum_for_square0>, x<factor_x0>, x<factor_y0>
    adcs x<sum_for_square1>, x<factor_x1>, x<factor_y1>
    ldp x<factor_x0>, x<factor_x1>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<factor_y0>, x<factor_y1>, [x1, #80] // @slothy:reads=[field_buffers]
    adcs x<sum_for_square2>, x<factor_x0>, x<factor_y0>
    adcs x<sum_for_square3>, x<factor_x1>, x<factor_y1>
    ldp x<factor_x0>, x<factor_x1>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<factor_y0>, x<factor_y1>, [x1, #96] // @slothy:reads=[field_buffers]
    adcs x<sum_for_square4>, x<factor_x0>, x<factor_y0>
    adcs x<sum_for_square5>, x<factor_x1>, x<factor_y1>
    ldp x<factor_x0>, x<factor_x1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<factor_y0>, x<factor_y1>, [x1, #112] // @slothy:reads=[field_buffers]
    adcs x<sum_for_square6>, x<factor_x0>, x<factor_y0>
    adc x<sum_for_square7>, x<factor_x1>, x<factor_y1>
    str q<real_cache0>, [x0, #0] // @slothy:writes=[field_buffers]
    str q<real_cache1>, [x0, #16] // @slothy:writes=[field_buffers]
    str q<real_cache2>, [x0, #32] // @slothy:writes=[field_buffers]
    str q<real_cache3>, [x0, #48] // @slothy:writes=[field_buffers]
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
    mul x<square_low>, x<sum_for_square7>, x<sum_for_square1>
    umulh x<square_mid0>, x<sum_for_square7>, x<sum_for_square1>
    mul x<square_term_low>, x<sum_for_square6>, x<sum_for_square2>
    umulh x<square_term_high>, x<sum_for_square6>, x<sum_for_square2>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid0>, x<square_mid0>, x<square_term_high>
    adc x<square_high0>, xzr, xzr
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
    mul x<square_low>, x<sum_for_square7>, x<sum_for_square2>
    umulh x<square_mid1>, x<sum_for_square7>, x<sum_for_square2>
    mul x<square_term_low>, x<sum_for_square6>, x<sum_for_square3>
    umulh x<square_term_high>, x<sum_for_square6>, x<sum_for_square3>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid1>, x<square_mid1>, x<square_term_high>
    adc x<square_high1>, xzr, xzr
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
    mul x<square_low>, x<sum_for_square7>, x<sum_for_square3>
    umulh x<square_mid0>, x<sum_for_square7>, x<sum_for_square3>
    mul x<square_term_low>, x<sum_for_square6>, x<sum_for_square4>
    umulh x<square_term_high>, x<sum_for_square6>, x<sum_for_square4>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid0>, x<square_mid0>, x<square_term_high>
    adc x<square_high0>, xzr, xzr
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
    mul x<square_low>, x<sum_for_square7>, x<sum_for_square4>
    umulh x<square_mid1>, x<sum_for_square7>, x<sum_for_square4>
    mul x<square_term_low>, x<sum_for_square6>, x<sum_for_square5>
    umulh x<square_term_high>, x<sum_for_square6>, x<sum_for_square5>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid1>, x<square_mid1>, x<square_term_high>
    adc x<square_high1>, xzr, xzr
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
    mul x<square_low>, x<sum_for_square7>, x<sum_for_square5>
    umulh x<square_mid0>, x<sum_for_square7>, x<sum_for_square5>
    lsr x<square_high0>, x<square_mid0>, #63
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
    mul x<square_low>, x<sum_for_square7>, x<sum_for_square6>
    umulh x<square_mid1>, x<sum_for_square7>, x<sum_for_square6>
    lsr x<square_high1>, x<square_mid1>, #63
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
    mul x<square_low>, x<sum_for_square7>, x<sum_for_square7>
    umulh x<square_mid0>, x<sum_for_square7>, x<sum_for_square7>
    mov x<square_high0>, #0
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
    umov x<diagonal_a>, v<wide15>.d[0]
    umov x<diagonal_b>, v<wide15>.d[1]
    cmp x<diagonal_carry>, #1
    adc x<diagonal_sum>, x<diagonal_a>, x<diagonal_b>
    cmp x<subtract_carry>, #1
    sbc x<imag_word>, x<square_mid0>, x<diagonal_sum>
    ins v<imag_cache7>.d[1], x<imag_word>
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

    // W = 2^64, R = W^8 and p = 121597189939003392*W^7 - 1.
    // m = ((T mod R)*(1+121597189939003392*W^7)) mod R. The carry from its top word is e.
    mul x<partial_mont>, x<product0>, x<modulus_top_plus_one>
    adds x<product7>, x<product7>, x<partial_mont>
    // U = (T + m*p)/R = (T >> 512) + floor(121597189939003392*m/W) + e.
    mul x<partial_mont>, x<product1>, x<modulus_top_plus_one>
    adcs x<product8>, x<product8>, x<partial_mont>
    mul x<partial_mont>, x<product2>, x<modulus_top_plus_one>
    adcs x<product9>, x<product9>, x<partial_mont>
    mul x<partial_mont>, x<product3>, x<modulus_top_plus_one>
    adcs x<product10>, x<product10>, x<partial_mont>
    mul x<partial_mont>, x<product4>, x<modulus_top_plus_one>
    adcs x<product11>, x<product11>, x<partial_mont>
    mul x<partial_mont>, x<product5>, x<modulus_top_plus_one>
    adcs x<product12>, x<product12>, x<partial_mont>
    mul x<partial_mont>, x<product6>, x<modulus_top_plus_one>
    adcs x<product13>, x<product13>, x<partial_mont>
    mul x<partial_mont>, x<product7>, x<modulus_top_plus_one>
    adcs x<product14>, x<product14>, x<partial_mont>
    adc x<product15>, x<product15>, xzr
    // Add the upper halves.
    umulh x<partial_mont>, x<product0>, x<modulus_top_plus_one>
    adds x<product8>, x<product8>, x<partial_mont>
    umulh x<partial_mont>, x<product1>, x<modulus_top_plus_one>
    adcs x<product9>, x<product9>, x<partial_mont>
    umulh x<partial_mont>, x<product2>, x<modulus_top_plus_one>
    adcs x<product10>, x<product10>, x<partial_mont>
    umulh x<partial_mont>, x<product3>, x<modulus_top_plus_one>
    adcs x<product11>, x<product11>, x<partial_mont>
    umulh x<partial_mont>, x<product4>, x<modulus_top_plus_one>
    adcs x<product12>, x<product12>, x<partial_mont>
    umulh x<partial_mont>, x<product5>, x<modulus_top_plus_one>
    adcs x<product13>, x<product13>, x<partial_mont>
    umulh x<partial_mont>, x<product6>, x<modulus_top_plus_one>
    adcs x<product14>, x<product14>, x<partial_mont>
    umulh x<partial_mont>, x<product7>, x<modulus_top_plus_one>
    adc x<product15>, x<product15>, x<partial_mont>
    stp x<product8>, x<product9>, [x0, #64] // @slothy:writes=[field_buffers]
    stp x<product10>, x<product11>, [x0, #80] // @slothy:writes=[field_buffers]
    stp x<product12>, x<product13>, [x0, #96] // @slothy:writes=[field_buffers]
    stp x<product14>, x<product15>, [x0, #112] // @slothy:writes=[field_buffers]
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
.size fe27t2p500m1_xp2a1_montsqr_ulazy2p_ulazy2p, .-fe27t2p500m1_xp2a1_montsqr_ulazy2p_ulazy2p
.section .note.GNU-stack,"",%progbits
