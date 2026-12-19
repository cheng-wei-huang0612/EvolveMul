// @id: gf_fp2_27t2p500m1_xp2a1_montsqr_ulazy2p_ucano__12
// @tags: fp2, montgomery, square, neon, radix30, ulazy2p-ucano, symmetric
// @parent: gf_fp2_27t2p500m1_xp2a1_montsqr_ulazy2p_ucano__11
// @note: Reduce the triangular convolution to radix-30 digits with bounds for the short terminal digit.

// x0 = out, x1 = a. Inputs are in [0,2p), outputs are in [0,p), and R = 2^512.
.text
.p2align 6
.global fe27t2p500m1_xp2a1_montsqr_ulazy2p_ucano
.type fe27t2p500m1_xp2a1_montsqr_ulazy2p_ucano, %function
fe27t2p500m1_xp2a1_montsqr_ulazy2p_ucano:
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
    zip2 v<left1>.4s, v<a0>.4s, v<b0>.4s
    zip1 v<left2>.4s, v<a1>.4s, v<b1>.4s
    zip2 v<left3>.4s, v<a1>.4s, v<b1>.4s
    zip1 v<left4>.4s, v<a2>.4s, v<b2>.4s
    zip2 v<left5>.4s, v<a2>.4s, v<b2>.4s
    zip1 v<left6>.4s, v<a3>.4s, v<b3>.4s
    zip2 v<left7>.4s, v<a3>.4s, v<b3>.4s
    zip1 v<left8>.4s, v<a4>.4s, v<b4>.4s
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
    // Convolve column 0 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left0>.2s, v<left0>.2s
    orr v<wide0>.16b, v<accumulator0>.16b, v<accumulator0>.16b
    // Native square column 0.
    mul x<square_low>, x<sum_for_square0>, x<sum_for_square0>
    // Convolve column 1 with one coefficient in each lane.
    ext v<square_swap>.16b, v<left0>.16b, v<left0>.16b, #8
    umull2 v<accumulator1>.2d, v<left0>.4s, v<square_swap>.4s
    shl v<accumulator1>.2d, v<accumulator1>.2d, #1
    usra v<accumulator1>.2d, v<accumulator0>.2d, #30
    sli v<wide0>.2d, v<accumulator1>.2d, #30
    umulh x<square_mid0>, x<sum_for_square0>, x<sum_for_square0>
    mov x<square_high0>, #0
    fmov d<native_square0>, x<square_low>
    // Native square column 1.
    // Convolve column 2 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left1>.2s, v<left0>.2s
    shl v<accumulator0>.2d, v<accumulator0>.2d, #1
    umlal2 v<accumulator0>.2d, v<left0>.4s, v<left0>.4s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #30
    sli v<wide0>.2d, v<accumulator0>.2d, #60
    ushr v<wide1>.2d, v<accumulator0>.2d, #4
    mul x<square_low>, x<sum_for_square1>, x<sum_for_square0>
    umulh x<square_mid1>, x<sum_for_square1>, x<sum_for_square0>
    lsr x<square_high1>, x<square_mid1>, #63
    extr x<square_mid1>, x<square_mid1>, x<square_low>, #63
    lsl x<square_low>, x<square_low>, #1
    // Convolve column 3 with one coefficient in each lane.
    ext v<square_swap>.16b, v<left0>.16b, v<left0>.16b, #8
    umull2 v<accumulator1>.2d, v<left1>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left1>.2s, v<square_swap>.2s
    shl v<accumulator1>.2d, v<accumulator1>.2d, #1
    usra v<accumulator1>.2d, v<accumulator0>.2d, #30
    sli v<wide1>.2d, v<accumulator1>.2d, #26
    adds x<square_low>, x<square_low>, x<square_mid0>
    adcs x<square_mid1>, x<square_mid1>, x<square_high0>
    adc x<square_high1>, x<square_high1>, xzr
    ins v<native_square0>.d[1], x<square_low>
    // Native square column 2.
    // Convolve column 4 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left2>.2s, v<left0>.2s
    umlal2 v<accumulator0>.2d, v<left1>.4s, v<left0>.4s
    shl v<accumulator0>.2d, v<accumulator0>.2d, #1
    umlal v<accumulator0>.2d, v<left1>.2s, v<left1>.2s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #30
    sli v<wide1>.2d, v<accumulator0>.2d, #56
    ushr v<wide2>.2d, v<accumulator0>.2d, #8
    mul x<square_low>, x<sum_for_square2>, x<sum_for_square0>
    umulh x<square_mid0>, x<sum_for_square2>, x<sum_for_square0>
    lsr x<square_high0>, x<square_mid0>, #63
    extr x<square_mid0>, x<square_mid0>, x<square_low>, #63
    lsl x<square_low>, x<square_low>, #1
    mul x<square_term_low>, x<sum_for_square1>, x<sum_for_square1>
    // Convolve column 5 with one coefficient in each lane.
    ext v<square_swap>.16b, v<left0>.16b, v<left0>.16b, #8
    umull2 v<accumulator1>.2d, v<left2>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left2>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left1>.16b, v<left1>.16b, #8
    umlal2 v<accumulator1>.2d, v<left1>.4s, v<square_swap>.4s
    shl v<accumulator1>.2d, v<accumulator1>.2d, #1
    usra v<accumulator1>.2d, v<accumulator0>.2d, #30
    sli v<wide2>.2d, v<accumulator1>.2d, #22
    umulh x<square_term_high>, x<sum_for_square1>, x<sum_for_square1>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid0>, x<square_mid0>, x<square_term_high>
    adc x<square_high0>, x<square_high0>, xzr
    adds x<square_low>, x<square_low>, x<square_mid1>
    adcs x<square_mid0>, x<square_mid0>, x<square_high1>
    adc x<square_high0>, x<square_high0>, xzr
    // Convolve column 6 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left3>.2s, v<left0>.2s
    umlal2 v<accumulator0>.2d, v<left2>.4s, v<left0>.4s
    umlal v<accumulator0>.2d, v<left2>.2s, v<left1>.2s
    shl v<accumulator0>.2d, v<accumulator0>.2d, #1
    umlal2 v<accumulator0>.2d, v<left1>.4s, v<left1>.4s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #30
    sli v<wide2>.2d, v<accumulator0>.2d, #52
    ushr v<wide3>.2d, v<accumulator0>.2d, #12
    fmov d<native_square1>, x<square_low>
    // Native square column 3.
    mul x<square_low>, x<sum_for_square3>, x<sum_for_square0>
    umulh x<square_mid1>, x<sum_for_square3>, x<sum_for_square0>
    mul x<square_term_low>, x<sum_for_square2>, x<sum_for_square1>
    umulh x<square_term_high>, x<sum_for_square2>, x<sum_for_square1>
    adds x<square_low>, x<square_low>, x<square_term_low>
    // Convolve column 7 with one coefficient in each lane.
    ext v<square_swap>.16b, v<left0>.16b, v<left0>.16b, #8
    umull2 v<accumulator1>.2d, v<left3>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left3>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left1>.16b, v<left1>.16b, #8
    umlal2 v<accumulator1>.2d, v<left2>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left2>.2s, v<square_swap>.2s
    shl v<accumulator1>.2d, v<accumulator1>.2d, #1
    usra v<accumulator1>.2d, v<accumulator0>.2d, #30
    sli v<wide3>.2d, v<accumulator1>.2d, #18
    adcs x<square_mid1>, x<square_mid1>, x<square_term_high>
    adc x<square_high1>, xzr, xzr
    extr x<square_high1>, x<square_high1>, x<square_mid1>, #63
    extr x<square_mid1>, x<square_mid1>, x<square_low>, #63
    lsl x<square_low>, x<square_low>, #1
    adds x<square_low>, x<square_low>, x<square_mid0>
    adcs x<square_mid1>, x<square_mid1>, x<square_high0>
    // Convolve column 8 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left4>.2s, v<left0>.2s
    umlal2 v<accumulator0>.2d, v<left3>.4s, v<left0>.4s
    umlal v<accumulator0>.2d, v<left3>.2s, v<left1>.2s
    umlal2 v<accumulator0>.2d, v<left2>.4s, v<left1>.4s
    shl v<accumulator0>.2d, v<accumulator0>.2d, #1
    umlal v<accumulator0>.2d, v<left2>.2s, v<left2>.2s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #30
    sli v<wide3>.2d, v<accumulator0>.2d, #48
    ushr v<wide4>.2d, v<accumulator0>.2d, #16
    adc x<square_high1>, x<square_high1>, xzr
    ins v<native_square1>.d[1], x<square_low>
    // Native square column 4.
    mul x<square_low>, x<sum_for_square4>, x<sum_for_square0>
    umulh x<square_mid0>, x<sum_for_square4>, x<sum_for_square0>
    mul x<square_term_low>, x<sum_for_square3>, x<sum_for_square1>
    umulh x<square_term_high>, x<sum_for_square3>, x<sum_for_square1>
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
    usra v<accumulator1>.2d, v<accumulator0>.2d, #30
    sli v<wide4>.2d, v<accumulator1>.2d, #14
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid0>, x<square_mid0>, x<square_term_high>
    adc x<square_high0>, xzr, xzr
    extr x<square_high0>, x<square_high0>, x<square_mid0>, #63
    extr x<square_mid0>, x<square_mid0>, x<square_low>, #63
    lsl x<square_low>, x<square_low>, #1
    mul x<square_term_low>, x<sum_for_square2>, x<sum_for_square2>
    umulh x<square_term_high>, x<sum_for_square2>, x<sum_for_square2>
    adds x<square_low>, x<square_low>, x<square_term_low>
    // Convolve column 10 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left5>.2s, v<left0>.2s
    umlal2 v<accumulator0>.2d, v<left4>.4s, v<left0>.4s
    umlal v<accumulator0>.2d, v<left4>.2s, v<left1>.2s
    umlal2 v<accumulator0>.2d, v<left3>.4s, v<left1>.4s
    umlal v<accumulator0>.2d, v<left3>.2s, v<left2>.2s
    shl v<accumulator0>.2d, v<accumulator0>.2d, #1
    umlal2 v<accumulator0>.2d, v<left2>.4s, v<left2>.4s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #30
    sli v<wide4>.2d, v<accumulator0>.2d, #44
    ushr v<wide5>.2d, v<accumulator0>.2d, #20
    adcs x<square_mid0>, x<square_mid0>, x<square_term_high>
    adc x<square_high0>, x<square_high0>, xzr
    adds x<square_low>, x<square_low>, x<square_mid1>
    adcs x<square_mid0>, x<square_mid0>, x<square_high1>
    adc x<square_high0>, x<square_high0>, xzr
    fmov d<native_square2>, x<square_low>
    // Native square column 5.
    mul x<square_low>, x<sum_for_square5>, x<sum_for_square0>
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
    usra v<accumulator1>.2d, v<accumulator0>.2d, #30
    sli v<wide5>.2d, v<accumulator1>.2d, #10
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
    // Convolve column 12 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left6>.2s, v<left0>.2s
    umlal2 v<accumulator0>.2d, v<left5>.4s, v<left0>.4s
    umlal v<accumulator0>.2d, v<left5>.2s, v<left1>.2s
    umlal2 v<accumulator0>.2d, v<left4>.4s, v<left1>.4s
    umlal v<accumulator0>.2d, v<left4>.2s, v<left2>.2s
    umlal2 v<accumulator0>.2d, v<left3>.4s, v<left2>.4s
    shl v<accumulator0>.2d, v<accumulator0>.2d, #1
    umlal v<accumulator0>.2d, v<left3>.2s, v<left3>.2s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #30
    sli v<wide5>.2d, v<accumulator0>.2d, #40
    ushr v<wide6>.2d, v<accumulator0>.2d, #24
    adc x<square_high1>, x<square_high1>, xzr
    extr x<square_high1>, x<square_high1>, x<square_mid1>, #63
    extr x<square_mid1>, x<square_mid1>, x<square_low>, #63
    lsl x<square_low>, x<square_low>, #1
    adds x<square_low>, x<square_low>, x<square_mid0>
    adcs x<square_mid1>, x<square_mid1>, x<square_high0>
    adc x<square_high1>, x<square_high1>, xzr
    ins v<native_square2>.d[1], x<square_low>
    // Native square column 6.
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
    usra v<accumulator1>.2d, v<accumulator0>.2d, #30
    sli v<wide6>.2d, v<accumulator1>.2d, #6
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
    usra v<accumulator0>.2d, v<accumulator1>.2d, #30
    sli v<wide6>.2d, v<accumulator0>.2d, #36
    ushr v<wide7>.2d, v<accumulator0>.2d, #28
    adc x<square_high0>, x<square_high0>, xzr
    extr x<square_high0>, x<square_high0>, x<square_mid0>, #63
    extr x<square_mid0>, x<square_mid0>, x<square_low>, #63
    lsl x<square_low>, x<square_low>, #1
    mul x<square_term_low>, x<sum_for_square3>, x<sum_for_square3>
    umulh x<square_term_high>, x<sum_for_square3>, x<sum_for_square3>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid0>, x<square_mid0>, x<square_term_high>
    adc x<square_high0>, x<square_high0>, xzr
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
    usra v<accumulator1>.2d, v<accumulator0>.2d, #30
    sli v<wide7>.2d, v<accumulator1>.2d, #2
    adds x<square_low>, x<square_low>, x<square_mid1>
    adcs x<square_mid0>, x<square_mid0>, x<square_high1>
    adc x<square_high0>, x<square_high0>, xzr
    fmov d<native_square3>, x<square_low>
    // Native square column 7.
    mul x<square_low>, x<sum_for_square7>, x<sum_for_square0>
    umulh x<square_mid1>, x<sum_for_square7>, x<sum_for_square0>
    mul x<square_term_low>, x<sum_for_square6>, x<sum_for_square1>
    umulh x<square_term_high>, x<sum_for_square6>, x<sum_for_square1>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid1>, x<square_mid1>, x<square_term_high>
    adc x<square_high1>, xzr, xzr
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
    usra v<accumulator0>.2d, v<accumulator1>.2d, #30
    sli v<wide7>.2d, v<accumulator0>.2d, #32
    mul x<square_term_low>, x<sum_for_square5>, x<sum_for_square2>
    umulh x<square_term_high>, x<sum_for_square5>, x<sum_for_square2>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid1>, x<square_mid1>, x<square_term_high>
    adc x<square_high1>, x<square_high1>, xzr
    mul x<square_term_low>, x<sum_for_square4>, x<sum_for_square3>
    umulh x<square_term_high>, x<sum_for_square4>, x<sum_for_square3>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid1>, x<square_mid1>, x<square_term_high>
    // Convolve column 17 with one coefficient in each lane.
    ext v<square_swap>.16b, v<left0>.16b, v<left0>.16b, #8
    umull v<accumulator1>.2d, v<left8>.2s, v<square_swap>.2s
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
    usra v<accumulator1>.2d, v<accumulator0>.2d, #30
    sli v<wide7>.2d, v<accumulator1>.2d, #62
    ushr v<wide8>.2d, v<accumulator1>.2d, #2
    adc x<square_high1>, x<square_high1>, xzr
    extr x<square_high1>, x<square_high1>, x<square_mid1>, #63
    extr x<square_mid1>, x<square_mid1>, x<square_low>, #63
    lsl x<square_low>, x<square_low>, #1
    adds x<square_low>, x<square_low>, x<square_mid0>
    adcs x<square_mid1>, x<square_mid1>, x<square_high0>
    adc x<square_high1>, x<square_high1>, xzr
    ins v<native_square3>.d[1], x<square_low>
    // Native square column 8.
    mul x<square_low>, x<sum_for_square7>, x<sum_for_square1>
    umulh x<square_mid0>, x<sum_for_square7>, x<sum_for_square1>
    mul x<square_term_low>, x<sum_for_square6>, x<sum_for_square2>
    umulh x<square_term_high>, x<sum_for_square6>, x<sum_for_square2>
    adds x<square_low>, x<square_low>, x<square_term_low>
    // Convolve column 18 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left8>.2s, v<left1>.2s
    umlal2 v<accumulator0>.2d, v<left7>.4s, v<left1>.4s
    umlal v<accumulator0>.2d, v<left7>.2s, v<left2>.2s
    umlal2 v<accumulator0>.2d, v<left6>.4s, v<left2>.4s
    umlal v<accumulator0>.2d, v<left6>.2s, v<left3>.2s
    umlal2 v<accumulator0>.2d, v<left5>.4s, v<left3>.4s
    umlal v<accumulator0>.2d, v<left5>.2s, v<left4>.2s
    shl v<accumulator0>.2d, v<accumulator0>.2d, #1
    umlal2 v<accumulator0>.2d, v<left4>.4s, v<left4>.4s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #30
    sli v<wide8>.2d, v<accumulator0>.2d, #28
    adcs x<square_mid0>, x<square_mid0>, x<square_term_high>
    adc x<square_high0>, xzr, xzr
    mul x<square_term_low>, x<sum_for_square5>, x<sum_for_square3>
    umulh x<square_term_high>, x<sum_for_square5>, x<sum_for_square3>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid0>, x<square_mid0>, x<square_term_high>
    adc x<square_high0>, x<square_high0>, xzr
    extr x<square_high0>, x<square_high0>, x<square_mid0>, #63
    extr x<square_mid0>, x<square_mid0>, x<square_low>, #63
    // Convolve column 19 with one coefficient in each lane.
    ext v<square_swap>.16b, v<left1>.16b, v<left1>.16b, #8
    umull v<accumulator1>.2d, v<left8>.2s, v<square_swap>.2s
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
    usra v<accumulator1>.2d, v<accumulator0>.2d, #30
    sli v<wide8>.2d, v<accumulator1>.2d, #58
    ushr v<wide9>.2d, v<accumulator1>.2d, #6
    lsl x<square_low>, x<square_low>, #1
    mul x<square_term_low>, x<sum_for_square4>, x<sum_for_square4>
    umulh x<square_term_high>, x<sum_for_square4>, x<sum_for_square4>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid0>, x<square_mid0>, x<square_term_high>
    adc x<square_high0>, x<square_high0>, xzr
    adds x<square_low>, x<square_low>, x<square_mid1>
    adcs x<square_mid0>, x<square_mid0>, x<square_high1>
    adc x<square_high0>, x<square_high0>, xzr
    fmov d<native_square4>, x<square_low>
    // Native square column 9.
    // Convolve column 20 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left8>.2s, v<left2>.2s
    umlal2 v<accumulator0>.2d, v<left7>.4s, v<left2>.4s
    umlal v<accumulator0>.2d, v<left7>.2s, v<left3>.2s
    umlal2 v<accumulator0>.2d, v<left6>.4s, v<left3>.4s
    umlal v<accumulator0>.2d, v<left6>.2s, v<left4>.2s
    umlal2 v<accumulator0>.2d, v<left5>.4s, v<left4>.4s
    shl v<accumulator0>.2d, v<accumulator0>.2d, #1
    umlal v<accumulator0>.2d, v<left5>.2s, v<left5>.2s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #30
    sli v<wide9>.2d, v<accumulator0>.2d, #24
    mul x<square_low>, x<sum_for_square7>, x<sum_for_square2>
    umulh x<square_mid1>, x<sum_for_square7>, x<sum_for_square2>
    mul x<square_term_low>, x<sum_for_square6>, x<sum_for_square3>
    umulh x<square_term_high>, x<sum_for_square6>, x<sum_for_square3>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid1>, x<square_mid1>, x<square_term_high>
    adc x<square_high1>, xzr, xzr
    mul x<square_term_low>, x<sum_for_square5>, x<sum_for_square4>
    // Convolve column 21 with one coefficient in each lane.
    ext v<square_swap>.16b, v<left2>.16b, v<left2>.16b, #8
    umull v<accumulator1>.2d, v<left8>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left3>.16b, v<left3>.16b, #8
    umlal2 v<accumulator1>.2d, v<left7>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left7>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left4>.16b, v<left4>.16b, #8
    umlal2 v<accumulator1>.2d, v<left6>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left6>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left5>.16b, v<left5>.16b, #8
    umlal2 v<accumulator1>.2d, v<left5>.4s, v<square_swap>.4s
    shl v<accumulator1>.2d, v<accumulator1>.2d, #1
    usra v<accumulator1>.2d, v<accumulator0>.2d, #30
    sli v<wide9>.2d, v<accumulator1>.2d, #54
    ushr v<wide10>.2d, v<accumulator1>.2d, #10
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
    ins v<native_square4>.d[1], x<square_low>
    // Convolve column 22 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left8>.2s, v<left3>.2s
    umlal2 v<accumulator0>.2d, v<left7>.4s, v<left3>.4s
    umlal v<accumulator0>.2d, v<left7>.2s, v<left4>.2s
    umlal2 v<accumulator0>.2d, v<left6>.4s, v<left4>.4s
    umlal v<accumulator0>.2d, v<left6>.2s, v<left5>.2s
    shl v<accumulator0>.2d, v<accumulator0>.2d, #1
    umlal2 v<accumulator0>.2d, v<left5>.4s, v<left5>.4s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #30
    sli v<wide10>.2d, v<accumulator0>.2d, #20
    // Native square column 10.
    mul x<square_low>, x<sum_for_square7>, x<sum_for_square3>
    umulh x<square_mid0>, x<sum_for_square7>, x<sum_for_square3>
    mul x<square_term_low>, x<sum_for_square6>, x<sum_for_square4>
    umulh x<square_term_high>, x<sum_for_square6>, x<sum_for_square4>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid0>, x<square_mid0>, x<square_term_high>
    adc x<square_high0>, xzr, xzr
    // Convolve column 23 with one coefficient in each lane.
    ext v<square_swap>.16b, v<left3>.16b, v<left3>.16b, #8
    umull v<accumulator1>.2d, v<left8>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left4>.16b, v<left4>.16b, #8
    umlal2 v<accumulator1>.2d, v<left7>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left7>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left5>.16b, v<left5>.16b, #8
    umlal2 v<accumulator1>.2d, v<left6>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left6>.2s, v<square_swap>.2s
    shl v<accumulator1>.2d, v<accumulator1>.2d, #1
    usra v<accumulator1>.2d, v<accumulator0>.2d, #30
    sli v<wide10>.2d, v<accumulator1>.2d, #50
    ushr v<wide11>.2d, v<accumulator1>.2d, #14
    extr x<square_high0>, x<square_high0>, x<square_mid0>, #63
    extr x<square_mid0>, x<square_mid0>, x<square_low>, #63
    lsl x<square_low>, x<square_low>, #1
    mul x<square_term_low>, x<sum_for_square5>, x<sum_for_square5>
    umulh x<square_term_high>, x<sum_for_square5>, x<sum_for_square5>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid0>, x<square_mid0>, x<square_term_high>
    adc x<square_high0>, x<square_high0>, xzr
    adds x<square_low>, x<square_low>, x<square_mid1>
    // Convolve column 24 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left8>.2s, v<left4>.2s
    umlal2 v<accumulator0>.2d, v<left7>.4s, v<left4>.4s
    umlal v<accumulator0>.2d, v<left7>.2s, v<left5>.2s
    umlal2 v<accumulator0>.2d, v<left6>.4s, v<left5>.4s
    shl v<accumulator0>.2d, v<accumulator0>.2d, #1
    umlal v<accumulator0>.2d, v<left6>.2s, v<left6>.2s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #30
    sli v<wide11>.2d, v<accumulator0>.2d, #16
    adcs x<square_mid0>, x<square_mid0>, x<square_high1>
    adc x<square_high0>, x<square_high0>, xzr
    fmov d<native_square5>, x<square_low>
    // Native square column 11.
    mul x<square_low>, x<sum_for_square7>, x<sum_for_square4>
    umulh x<square_mid1>, x<sum_for_square7>, x<sum_for_square4>
    mul x<square_term_low>, x<sum_for_square6>, x<sum_for_square5>
    // Convolve column 25 with one coefficient in each lane.
    ext v<square_swap>.16b, v<left4>.16b, v<left4>.16b, #8
    umull v<accumulator1>.2d, v<left8>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left5>.16b, v<left5>.16b, #8
    umlal2 v<accumulator1>.2d, v<left7>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left7>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left6>.16b, v<left6>.16b, #8
    umlal2 v<accumulator1>.2d, v<left6>.4s, v<square_swap>.4s
    shl v<accumulator1>.2d, v<accumulator1>.2d, #1
    usra v<accumulator1>.2d, v<accumulator0>.2d, #30
    sli v<wide11>.2d, v<accumulator1>.2d, #46
    ushr v<wide12>.2d, v<accumulator1>.2d, #18
    umulh x<square_term_high>, x<sum_for_square6>, x<sum_for_square5>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid1>, x<square_mid1>, x<square_term_high>
    adc x<square_high1>, xzr, xzr
    extr x<square_high1>, x<square_high1>, x<square_mid1>, #63
    extr x<square_mid1>, x<square_mid1>, x<square_low>, #63
    lsl x<square_low>, x<square_low>, #1
    adds x<square_low>, x<square_low>, x<square_mid0>
    adcs x<square_mid1>, x<square_mid1>, x<square_high0>
    // Convolve column 26 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left8>.2s, v<left5>.2s
    umlal2 v<accumulator0>.2d, v<left7>.4s, v<left5>.4s
    umlal v<accumulator0>.2d, v<left7>.2s, v<left6>.2s
    shl v<accumulator0>.2d, v<accumulator0>.2d, #1
    umlal2 v<accumulator0>.2d, v<left6>.4s, v<left6>.4s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #30
    sli v<wide12>.2d, v<accumulator0>.2d, #12
    adc x<square_high1>, x<square_high1>, xzr
    ins v<native_square5>.d[1], x<square_low>
    // Native square column 12.
    mul x<square_low>, x<sum_for_square7>, x<sum_for_square5>
    umulh x<square_mid0>, x<sum_for_square7>, x<sum_for_square5>
    lsr x<square_high0>, x<square_mid0>, #63
    // Convolve column 27 with one coefficient in each lane.
    ext v<square_swap>.16b, v<left5>.16b, v<left5>.16b, #8
    umull v<accumulator1>.2d, v<left8>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left6>.16b, v<left6>.16b, #8
    umlal2 v<accumulator1>.2d, v<left7>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left7>.2s, v<square_swap>.2s
    shl v<accumulator1>.2d, v<accumulator1>.2d, #1
    usra v<accumulator1>.2d, v<accumulator0>.2d, #30
    sli v<wide12>.2d, v<accumulator1>.2d, #42
    ushr v<wide13>.2d, v<accumulator1>.2d, #22
    extr x<square_mid0>, x<square_mid0>, x<square_low>, #63
    lsl x<square_low>, x<square_low>, #1
    mul x<square_term_low>, x<sum_for_square6>, x<sum_for_square6>
    umulh x<square_term_high>, x<sum_for_square6>, x<sum_for_square6>
    adds x<square_low>, x<square_low>, x<square_term_low>
    adcs x<square_mid0>, x<square_mid0>, x<square_term_high>
    adc x<square_high0>, x<square_high0>, xzr
    // Convolve column 28 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left8>.2s, v<left6>.2s
    umlal2 v<accumulator0>.2d, v<left7>.4s, v<left6>.4s
    shl v<accumulator0>.2d, v<accumulator0>.2d, #1
    umlal v<accumulator0>.2d, v<left7>.2s, v<left7>.2s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #30
    sli v<wide13>.2d, v<accumulator0>.2d, #8
    adds x<square_low>, x<square_low>, x<square_mid1>
    adcs x<square_mid0>, x<square_mid0>, x<square_high1>
    adc x<square_high0>, x<square_high0>, xzr
    fmov d<native_square6>, x<square_low>
    // Native square column 13.
    // Convolve column 29 with one coefficient in each lane.
    ext v<square_swap>.16b, v<left6>.16b, v<left6>.16b, #8
    umull v<accumulator1>.2d, v<left8>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<left7>.16b, v<left7>.16b, #8
    umlal2 v<accumulator1>.2d, v<left7>.4s, v<square_swap>.4s
    shl v<accumulator1>.2d, v<accumulator1>.2d, #1
    usra v<accumulator1>.2d, v<accumulator0>.2d, #30
    sli v<wide13>.2d, v<accumulator1>.2d, #38
    ushr v<wide14>.2d, v<accumulator1>.2d, #26
    mul x<square_low>, x<sum_for_square7>, x<sum_for_square6>
    umulh x<square_mid1>, x<sum_for_square7>, x<sum_for_square6>
    lsr x<square_high1>, x<square_mid1>, #63
    extr x<square_mid1>, x<square_mid1>, x<square_low>, #63
    lsl x<square_low>, x<square_low>, #1
    adds x<square_low>, x<square_low>, x<square_mid0>
    adcs x<square_mid1>, x<square_mid1>, x<square_high0>
    // Convolve column 30 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left8>.2s, v<left7>.2s
    shl v<accumulator0>.2d, v<accumulator0>.2d, #1
    umlal2 v<accumulator0>.2d, v<left7>.4s, v<left7>.4s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #30
    sli v<wide14>.2d, v<accumulator0>.2d, #4
    adc x<square_high1>, x<square_high1>, xzr
    ins v<native_square6>.d[1], x<square_low>
    // Native square column 14.
    mul x<square_low>, x<sum_for_square7>, x<sum_for_square7>
    // Convolve column 31 with one coefficient in each lane.
    ext v<square_swap>.16b, v<left7>.16b, v<left7>.16b, #8
    umull v<accumulator1>.2d, v<left8>.2s, v<square_swap>.2s
    shl v<accumulator1>.2d, v<accumulator1>.2d, #1
    usra v<accumulator1>.2d, v<accumulator0>.2d, #30
    sli v<wide14>.2d, v<accumulator1>.2d, #34
    umulh x<square_mid0>, x<sum_for_square7>, x<sum_for_square7>
    mov x<square_high0>, #0
    adds x<square_low>, x<square_low>, x<square_mid1>
    adcs x<square_mid0>, x<square_mid0>, x<square_high1>
    adc x<square_high0>, x<square_high0>, xzr
    // Convolve column 32 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left8>.2s, v<left8>.2s
    usra v<accumulator0>.2d, v<accumulator1>.2d, #30
    orr v<wide15>.16b, v<accumulator0>.16b, v<accumulator0>.16b
    fmov d<native_square7>, x<square_low>
    // Native square column 15.
    ins v<native_square7>.d[1], x<square_mid0>
    mov x<modulus_top_plus_one>, #0x1b0000000000000
    umov x<square_a>, v<wide0>.d[0]
    umov x<square_b>, v<wide0>.d[1]
    subs x<product0>, x<square_a>, x<square_b>
    umov x<square_a>, v<wide1>.d[0]
    umov x<square_b>, v<wide1>.d[1]
    sbcs x<product1>, x<square_a>, x<square_b>
    umov x<square_a>, v<wide2>.d[0]
    umov x<square_b>, v<wide2>.d[1]
    sbcs x<product2>, x<square_a>, x<square_b>
    umov x<square_a>, v<wide3>.d[0]
    umov x<square_b>, v<wide3>.d[1]
    sbcs x<product3>, x<square_a>, x<square_b>
    umov x<square_a>, v<wide4>.d[0]
    umov x<square_b>, v<wide4>.d[1]
    sbcs x<product4>, x<square_a>, x<square_b>
    umov x<square_a>, v<wide5>.d[0]
    umov x<square_b>, v<wide5>.d[1]
    sbcs x<product5>, x<square_a>, x<square_b>
    umov x<square_a>, v<wide6>.d[0]
    umov x<square_b>, v<wide6>.d[1]
    sbcs x<product6>, x<square_a>, x<square_b>
    umov x<square_a>, v<wide7>.d[0]
    umov x<square_b>, v<wide7>.d[1]
    sbcs x<product7>, x<square_a>, x<square_b>
    umov x<square_a>, v<wide8>.d[0]
    umov x<square_b>, v<wide8>.d[1]
    sbcs x<product8>, x<square_a>, x<square_b>
    umov x<square_a>, v<wide9>.d[0]
    umov x<square_b>, v<wide9>.d[1]
    sbcs x<product9>, x<square_a>, x<square_b>
    umov x<square_a>, v<wide10>.d[0]
    umov x<square_b>, v<wide10>.d[1]
    sbcs x<product10>, x<square_a>, x<square_b>
    umov x<square_a>, v<wide11>.d[0]
    umov x<square_b>, v<wide11>.d[1]
    sbcs x<product11>, x<square_a>, x<square_b>
    umov x<square_a>, v<wide12>.d[0]
    umov x<square_b>, v<wide12>.d[1]
    sbcs x<product12>, x<square_a>, x<square_b>
    umov x<square_a>, v<wide13>.d[0]
    umov x<square_b>, v<wide13>.d[1]
    sbcs x<product13>, x<square_a>, x<square_b>
    umov x<square_a>, v<wide14>.d[0]
    umov x<square_b>, v<wide14>.d[1]
    sbcs x<product14>, x<square_a>, x<square_b>
    umov x<square_a>, v<wide15>.d[0]
    umov x<square_b>, v<wide15>.d[1]
    sbc x<product15>, x<square_a>, x<square_b>
    mov x<bias_limb>, #0x4
    adds x<product0>, x<product0>, x<bias_limb>
    adcs x<product1>, x<product1>, xzr
    adcs x<product2>, x<product2>, xzr
    adcs x<product3>, x<product3>, xzr
    adcs x<product4>, x<product4>, xzr
    adcs x<product5>, x<product5>, xzr
    adcs x<product6>, x<product6>, xzr
    mov x<bias_limb>, #0x0
    movk x<bias_limb>, #0xf280, lsl #48
    adcs x<product7>, x<product7>, x<bias_limb>
    mov x<bias_limb>, #0xffff
    movk x<bias_limb>, #0xffff, lsl #16
    movk x<bias_limb>, #0xffff, lsl #32
    movk x<bias_limb>, #0xffff, lsl #48
    adcs x<product8>, x<product8>, x<bias_limb>
    mov x<bias_limb>, #0xffff
    movk x<bias_limb>, #0xffff, lsl #16
    movk x<bias_limb>, #0xffff, lsl #32
    movk x<bias_limb>, #0xffff, lsl #48
    adcs x<product9>, x<product9>, x<bias_limb>
    mov x<bias_limb>, #0xffff
    movk x<bias_limb>, #0xffff, lsl #16
    movk x<bias_limb>, #0xffff, lsl #32
    movk x<bias_limb>, #0xffff, lsl #48
    adcs x<product10>, x<product10>, x<bias_limb>
    mov x<bias_limb>, #0xffff
    movk x<bias_limb>, #0xffff, lsl #16
    movk x<bias_limb>, #0xffff, lsl #32
    movk x<bias_limb>, #0xffff, lsl #48
    adcs x<product11>, x<product11>, x<bias_limb>
    mov x<bias_limb>, #0xffff
    movk x<bias_limb>, #0xffff, lsl #16
    movk x<bias_limb>, #0xffff, lsl #32
    movk x<bias_limb>, #0xffff, lsl #48
    adcs x<product12>, x<product12>, x<bias_limb>
    mov x<bias_limb>, #0xffff
    movk x<bias_limb>, #0xffff, lsl #16
    movk x<bias_limb>, #0xffff, lsl #32
    movk x<bias_limb>, #0xffff, lsl #48
    adcs x<product13>, x<product13>, x<bias_limb>
    mov x<bias_limb>, #0xffff
    movk x<bias_limb>, #0xffff, lsl #16
    movk x<bias_limb>, #0xffff, lsl #32
    movk x<bias_limb>, #0xffff, lsl #48
    adcs x<product14>, x<product14>, x<bias_limb>
    mov x<bias_limb>, #0xffff
    movk x<bias_limb>, #0xffff, lsl #16
    movk x<bias_limb>, #0x63ff, lsl #32
    movk x<bias_limb>, #0xb, lsl #48
    adc x<product15>, x<product15>, x<bias_limb>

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
    // Add the upper halves and bias U by one for the final subtraction.
    umulh x<partial_mont>, x<product0>, x<modulus_top_plus_one>
    add x<partial_mont>, x<partial_mont>, #1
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

    // If S >= 121597189939003392*2^448, subtract 121597189939003392*2^448. Otherwise restore X = S-1.
    cmp x<product15>, x<modulus_top_plus_one>
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    sbcs x<product8>, x<product8>, xzr
    sbcs x<product9>, x<product9>, xzr
    sbcs x<product10>, x<product10>, xzr
    sbcs x<product11>, x<product11>, xzr
    sbcs x<product12>, x<product12>, xzr
    sbcs x<product13>, x<product13>, xzr
    sbcs x<product14>, x<product14>, xzr
    sbc x<product15>, x<product15>, xzr
    sub x<product15>, x<product15>, x<top_correction>
    stp x<product8>, x<product9>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<product10>, x<product11>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<product12>, x<product13>, [x0, #32] // @slothy:writes=[field_buffers]
    stp x<product14>, x<product15>, [x0, #48] // @slothy:writes=[field_buffers]
    umov x<product0>, v<native_square0>.d[0]
    umov x<product1>, v<native_square0>.d[1]
    umov x<product2>, v<native_square1>.d[0]
    umov x<product3>, v<native_square1>.d[1]
    umov x<product4>, v<native_square2>.d[0]
    umov x<product5>, v<native_square2>.d[1]
    umov x<product6>, v<native_square3>.d[0]
    umov x<product7>, v<native_square3>.d[1]
    umov x<product8>, v<native_square4>.d[0]
    umov x<product9>, v<native_square4>.d[1]
    umov x<product10>, v<native_square5>.d[0]
    umov x<product11>, v<native_square5>.d[1]
    umov x<product12>, v<native_square6>.d[0]
    umov x<product13>, v<native_square6>.d[1]
    umov x<product14>, v<native_square7>.d[0]
    umov x<product15>, v<native_square7>.d[1]
    umov x<diagonal>, v<wide0>.d[0]
    subs x<product0>, x<product0>, x<diagonal>
    umov x<diagonal>, v<wide1>.d[0]
    sbcs x<product1>, x<product1>, x<diagonal>
    umov x<diagonal>, v<wide2>.d[0]
    sbcs x<product2>, x<product2>, x<diagonal>
    umov x<diagonal>, v<wide3>.d[0]
    sbcs x<product3>, x<product3>, x<diagonal>
    umov x<diagonal>, v<wide4>.d[0]
    sbcs x<product4>, x<product4>, x<diagonal>
    umov x<diagonal>, v<wide5>.d[0]
    sbcs x<product5>, x<product5>, x<diagonal>
    umov x<diagonal>, v<wide6>.d[0]
    sbcs x<product6>, x<product6>, x<diagonal>
    umov x<diagonal>, v<wide7>.d[0]
    sbcs x<product7>, x<product7>, x<diagonal>
    umov x<diagonal>, v<wide8>.d[0]
    sbcs x<product8>, x<product8>, x<diagonal>
    umov x<diagonal>, v<wide9>.d[0]
    sbcs x<product9>, x<product9>, x<diagonal>
    umov x<diagonal>, v<wide10>.d[0]
    sbcs x<product10>, x<product10>, x<diagonal>
    umov x<diagonal>, v<wide11>.d[0]
    sbcs x<product11>, x<product11>, x<diagonal>
    umov x<diagonal>, v<wide12>.d[0]
    sbcs x<product12>, x<product12>, x<diagonal>
    umov x<diagonal>, v<wide13>.d[0]
    sbcs x<product13>, x<product13>, x<diagonal>
    umov x<diagonal>, v<wide14>.d[0]
    sbcs x<product14>, x<product14>, x<diagonal>
    umov x<diagonal>, v<wide15>.d[0]
    sbc x<product15>, x<product15>, x<diagonal>
    umov x<diagonal>, v<wide0>.d[1]
    subs x<product0>, x<product0>, x<diagonal>
    umov x<diagonal>, v<wide1>.d[1]
    sbcs x<product1>, x<product1>, x<diagonal>
    umov x<diagonal>, v<wide2>.d[1]
    sbcs x<product2>, x<product2>, x<diagonal>
    umov x<diagonal>, v<wide3>.d[1]
    sbcs x<product3>, x<product3>, x<diagonal>
    umov x<diagonal>, v<wide4>.d[1]
    sbcs x<product4>, x<product4>, x<diagonal>
    umov x<diagonal>, v<wide5>.d[1]
    sbcs x<product5>, x<product5>, x<diagonal>
    umov x<diagonal>, v<wide6>.d[1]
    sbcs x<product6>, x<product6>, x<diagonal>
    umov x<diagonal>, v<wide7>.d[1]
    sbcs x<product7>, x<product7>, x<diagonal>
    umov x<diagonal>, v<wide8>.d[1]
    sbcs x<product8>, x<product8>, x<diagonal>
    umov x<diagonal>, v<wide9>.d[1]
    sbcs x<product9>, x<product9>, x<diagonal>
    umov x<diagonal>, v<wide10>.d[1]
    sbcs x<product10>, x<product10>, x<diagonal>
    umov x<diagonal>, v<wide11>.d[1]
    sbcs x<product11>, x<product11>, x<diagonal>
    umov x<diagonal>, v<wide12>.d[1]
    sbcs x<product12>, x<product12>, x<diagonal>
    umov x<diagonal>, v<wide13>.d[1]
    sbcs x<product13>, x<product13>, x<diagonal>
    umov x<diagonal>, v<wide14>.d[1]
    sbcs x<product14>, x<product14>, x<diagonal>
    umov x<diagonal>, v<wide15>.d[1]
    sbc x<product15>, x<product15>, x<diagonal>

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
    // Add the upper halves and bias U by one for the final subtraction.
    umulh x<partial_mont>, x<product0>, x<modulus_top_plus_one>
    add x<partial_mont>, x<partial_mont>, #1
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

    // If S >= 121597189939003392*2^448, subtract 121597189939003392*2^448. Otherwise restore X = S-1.
    cmp x<product15>, x<modulus_top_plus_one>
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    sbcs x<product8>, x<product8>, xzr
    sbcs x<product9>, x<product9>, xzr
    sbcs x<product10>, x<product10>, xzr
    sbcs x<product11>, x<product11>, xzr
    sbcs x<product12>, x<product12>, xzr
    sbcs x<product13>, x<product13>, xzr
    sbcs x<product14>, x<product14>, xzr
    sbc x<product15>, x<product15>, xzr
    sub x<product15>, x<product15>, x<top_correction>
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
.size fe27t2p500m1_xp2a1_montsqr_ulazy2p_ucano, .-fe27t2p500m1_xp2a1_montsqr_ulazy2p_ucano
.section .note.GNU-stack,"",%progbits
