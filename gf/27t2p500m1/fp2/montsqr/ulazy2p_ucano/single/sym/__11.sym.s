// @id: gf_fp2_27t2p500m1_xp2a1_montsqr_ulazy2p_ucano__11
// @tags: fp2, montgomery, square, neon, radix30, ulazy2p-ucano, paired-products
// @parent: gf_fp2_27t2p500m1_xp2a1_montsqr_ulazy2p_ucano__10
// @note: Pack normalized radix-30 factors and reduce the complete wide products directly.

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
    // Form (a0+a1)*(a0-a1) and 2*a0*a1 modulo p in separate lanes.
    mvni v<radix_mask>.4s, #192, lsl #24
    movi v<input_zero>.16b, #0
    ldp q<raw0>, q<raw1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp q<raw2>, q<raw3>, [x1, #32] // @slothy:reads=[field_buffers]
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
    ldp q<raw0>, q<raw1>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp q<raw2>, q<raw3>, [x1, #96] // @slothy:reads=[field_buffers]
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
    ldp x<factor_x0>, x<factor_x1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<factor_y0>, x<factor_y1>, [x1, #64] // @slothy:reads=[field_buffers]
    adds x<input00>, x<factor_x0>, x<factor_y0>
    adcs x<input01>, x<factor_x1>, x<factor_y1>
    ldp x<factor_x0>, x<factor_x1>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<factor_y0>, x<factor_y1>, [x1, #80] // @slothy:reads=[field_buffers]
    adcs x<input02>, x<factor_x0>, x<factor_y0>
    adcs x<input03>, x<factor_x1>, x<factor_y1>
    ldp x<factor_x0>, x<factor_x1>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<factor_y0>, x<factor_y1>, [x1, #96] // @slothy:reads=[field_buffers]
    adcs x<input04>, x<factor_x0>, x<factor_y0>
    adcs x<input05>, x<factor_x1>, x<factor_y1>
    ldp x<factor_x0>, x<factor_x1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<factor_y0>, x<factor_y1>, [x1, #112] // @slothy:reads=[field_buffers]
    adcs x<input06>, x<factor_x0>, x<factor_y0>
    adc x<input07>, x<factor_x1>, x<factor_y1>
    ubfx x<live_digit0>, x<input00>, #0, #30
    ubfx x<live_digit1>, x<input00>, #30, #30
    extr x<live_digit2>, x<input01>, x<input00>, #60
    and x<live_digit2>, x<live_digit2>, #0x3fffffff
    ubfx x<live_digit3>, x<input01>, #26, #30
    orr x<pack_pair>, x<live_digit0>, x<live_digit1>, lsl #32
    fmov d<sum0>, x<pack_pair>
    orr x<pack_pair>, x<live_digit2>, x<live_digit3>, lsl #32
    ins v<sum0>.d[1], x<pack_pair>
    extr x<live_digit0>, x<input02>, x<input01>, #56
    and x<live_digit0>, x<live_digit0>, #0x3fffffff
    ubfx x<live_digit1>, x<input02>, #22, #30
    extr x<live_digit2>, x<input03>, x<input02>, #52
    and x<live_digit2>, x<live_digit2>, #0x3fffffff
    ubfx x<live_digit3>, x<input03>, #18, #30
    orr x<pack_pair>, x<live_digit0>, x<live_digit1>, lsl #32
    fmov d<sum1>, x<pack_pair>
    orr x<pack_pair>, x<live_digit2>, x<live_digit3>, lsl #32
    ins v<sum1>.d[1], x<pack_pair>
    extr x<live_digit0>, x<input04>, x<input03>, #48
    and x<live_digit0>, x<live_digit0>, #0x3fffffff
    ubfx x<live_digit1>, x<input04>, #14, #30
    extr x<live_digit2>, x<input05>, x<input04>, #44
    and x<live_digit2>, x<live_digit2>, #0x3fffffff
    ubfx x<live_digit3>, x<input05>, #10, #30
    orr x<pack_pair>, x<live_digit0>, x<live_digit1>, lsl #32
    fmov d<sum2>, x<pack_pair>
    orr x<pack_pair>, x<live_digit2>, x<live_digit3>, lsl #32
    ins v<sum2>.d[1], x<pack_pair>
    extr x<live_digit0>, x<input06>, x<input05>, #40
    and x<live_digit0>, x<live_digit0>, #0x3fffffff
    ubfx x<live_digit1>, x<input06>, #6, #30
    extr x<live_digit2>, x<input07>, x<input06>, #36
    and x<live_digit2>, x<live_digit2>, #0x3fffffff
    ubfx x<live_digit3>, x<input07>, #2, #30
    orr x<pack_pair>, x<live_digit0>, x<live_digit1>, lsl #32
    fmov d<sum3>, x<pack_pair>
    orr x<pack_pair>, x<live_digit2>, x<live_digit3>, lsl #32
    ins v<sum3>.d[1], x<pack_pair>
    ubfx x<live_digit0>, x<input07>, #32, #27
    fmov d<sum4>, x<live_digit0>
    mov x<packing_zero>, #0
    ins v<sum4>.d[1], x<packing_zero>
    ldp x<factor_x0>, x<factor_x1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<factor_y0>, x<factor_y1>, [x1, #64] // @slothy:reads=[field_buffers]
    subs x<input00>, x<factor_x0>, x<factor_y0>
    sbcs x<input01>, x<factor_x1>, x<factor_y1>
    ldp x<factor_x0>, x<factor_x1>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<factor_y0>, x<factor_y1>, [x1, #80] // @slothy:reads=[field_buffers]
    sbcs x<input02>, x<factor_x0>, x<factor_y0>
    sbcs x<input03>, x<factor_x1>, x<factor_y1>
    ldp x<factor_x0>, x<factor_x1>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<factor_y0>, x<factor_y1>, [x1, #96] // @slothy:reads=[field_buffers]
    sbcs x<input04>, x<factor_x0>, x<factor_y0>
    sbcs x<input05>, x<factor_x1>, x<factor_y1>
    ldp x<factor_x0>, x<factor_x1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<factor_y0>, x<factor_y1>, [x1, #112] // @slothy:reads=[field_buffers]
    sbcs x<input06>, x<factor_x0>, x<factor_y0>
    sbc x<input07>, x<factor_x1>, x<factor_y1>
    subs x<input00>, x<input00>, #2
    sbcs x<input01>, x<input01>, xzr
    sbcs x<input02>, x<input02>, xzr
    sbcs x<input03>, x<input03>, xzr
    sbcs x<input04>, x<input04>, xzr
    sbcs x<input05>, x<input05>, xzr
    sbcs x<input06>, x<input06>, xzr
    sbc x<input07>, x<input07>, xzr
    mov x<lift>, #0x360000000000000
    add x<input07>, x<input07>, x<lift>
    ubfx x<live_digit0>, x<input00>, #0, #30
    ubfx x<live_digit1>, x<input00>, #30, #30
    extr x<live_digit2>, x<input01>, x<input00>, #60
    and x<live_digit2>, x<live_digit2>, #0x3fffffff
    ubfx x<live_digit3>, x<input01>, #26, #30
    orr x<pack_pair>, x<live_digit0>, x<live_digit1>, lsl #32
    fmov d<difference0>, x<pack_pair>
    orr x<pack_pair>, x<live_digit2>, x<live_digit3>, lsl #32
    ins v<difference0>.d[1], x<pack_pair>
    extr x<live_digit0>, x<input02>, x<input01>, #56
    and x<live_digit0>, x<live_digit0>, #0x3fffffff
    ubfx x<live_digit1>, x<input02>, #22, #30
    extr x<live_digit2>, x<input03>, x<input02>, #52
    and x<live_digit2>, x<live_digit2>, #0x3fffffff
    ubfx x<live_digit3>, x<input03>, #18, #30
    orr x<pack_pair>, x<live_digit0>, x<live_digit1>, lsl #32
    fmov d<difference1>, x<pack_pair>
    orr x<pack_pair>, x<live_digit2>, x<live_digit3>, lsl #32
    ins v<difference1>.d[1], x<pack_pair>
    extr x<live_digit0>, x<input04>, x<input03>, #48
    and x<live_digit0>, x<live_digit0>, #0x3fffffff
    ubfx x<live_digit1>, x<input04>, #14, #30
    extr x<live_digit2>, x<input05>, x<input04>, #44
    and x<live_digit2>, x<live_digit2>, #0x3fffffff
    ubfx x<live_digit3>, x<input05>, #10, #30
    orr x<pack_pair>, x<live_digit0>, x<live_digit1>, lsl #32
    fmov d<difference2>, x<pack_pair>
    orr x<pack_pair>, x<live_digit2>, x<live_digit3>, lsl #32
    ins v<difference2>.d[1], x<pack_pair>
    extr x<live_digit0>, x<input06>, x<input05>, #40
    and x<live_digit0>, x<live_digit0>, #0x3fffffff
    ubfx x<live_digit1>, x<input06>, #6, #30
    extr x<live_digit2>, x<input07>, x<input06>, #36
    and x<live_digit2>, x<live_digit2>, #0x3fffffff
    ubfx x<live_digit3>, x<input07>, #2, #30
    orr x<pack_pair>, x<live_digit0>, x<live_digit1>, lsl #32
    fmov d<difference3>, x<pack_pair>
    orr x<pack_pair>, x<live_digit2>, x<live_digit3>, lsl #32
    ins v<difference3>.d[1], x<pack_pair>
    ubfx x<live_digit0>, x<input07>, #32, #27
    fmov d<difference4>, x<live_digit0>
    mov x<packing_zero>, #0
    ins v<difference4>.d[1], x<packing_zero>
    zip1 v<left0>.4s, v<sum0>.4s, v<a0>.4s
    zip1 v<right0>.4s, v<difference0>.4s, v<b0>.4s
    zip2 v<left1>.4s, v<sum0>.4s, v<a0>.4s
    zip2 v<right1>.4s, v<difference0>.4s, v<b0>.4s
    zip1 v<left2>.4s, v<sum1>.4s, v<a1>.4s
    zip1 v<right2>.4s, v<difference1>.4s, v<b1>.4s
    zip2 v<left3>.4s, v<sum1>.4s, v<a1>.4s
    zip2 v<right3>.4s, v<difference1>.4s, v<b1>.4s
    zip1 v<left4>.4s, v<sum2>.4s, v<a2>.4s
    zip1 v<right4>.4s, v<difference2>.4s, v<b2>.4s
    zip2 v<left5>.4s, v<sum2>.4s, v<a2>.4s
    zip2 v<right5>.4s, v<difference2>.4s, v<b2>.4s
    zip1 v<left6>.4s, v<sum3>.4s, v<a3>.4s
    zip1 v<right6>.4s, v<difference3>.4s, v<b3>.4s
    zip2 v<left7>.4s, v<sum3>.4s, v<a3>.4s
    zip2 v<right7>.4s, v<difference3>.4s, v<b3>.4s
    zip1 v<left8>.4s, v<sum4>.4s, v<a4>.4s
    zip1 v<right8>.4s, v<difference4>.4s, v<b4>.4s
    // Convolve column 0 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left0>.2s, v<right0>.2s
    orr v<wide0>.16b, v<accumulator0>.16b, v<accumulator0>.16b
    // Convolve column 1 with one coefficient in each lane.
    ext v<swapped>.16b, v<right0>.16b, v<right0>.16b, #8
    umull2 v<odd0>.2d, v<left0>.4s, v<swapped>.4s
    umull2 v<odd1>.2d, v<left1>.4s, v<swapped>.4s
    umull2 v<odd2>.2d, v<left2>.4s, v<swapped>.4s
    umlal v<odd0>.2d, v<left0>.2s, v<swapped>.2s
    umlal v<odd1>.2d, v<left1>.2s, v<swapped>.2s
    umlal v<odd2>.2d, v<left2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right1>.16b, v<right1>.16b, #8
    umlal2 v<odd1>.2d, v<left0>.4s, v<swapped>.4s
    umlal2 v<odd2>.2d, v<left1>.4s, v<swapped>.4s
    umlal v<odd1>.2d, v<left0>.2s, v<swapped>.2s
    umlal v<odd2>.2d, v<left1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right2>.16b, v<right2>.16b, #8
    umlal2 v<odd2>.2d, v<left0>.4s, v<swapped>.4s
    umlal v<odd2>.2d, v<left0>.2s, v<swapped>.2s
    usra v<odd0>.2d, v<accumulator0>.2d, #30
    sli v<wide0>.2d, v<odd0>.2d, #30
    // Convolve column 2 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left1>.2s, v<right0>.2s
    umlal2 v<accumulator0>.2d, v<left0>.4s, v<right0>.4s
    umlal v<accumulator0>.2d, v<left0>.2s, v<right1>.2s
    usra v<accumulator0>.2d, v<odd0>.2d, #30
    sli v<wide0>.2d, v<accumulator0>.2d, #60
    umov x<real0>, v<wide0>.d[0]
    umov x<imag0>, v<wide0>.d[1]
    ushr v<wide1>.2d, v<accumulator0>.2d, #4
    // Convolve column 3 with one coefficient in each lane.
    usra v<odd1>.2d, v<accumulator0>.2d, #30
    sli v<wide1>.2d, v<odd1>.2d, #26
    // Convolve column 4 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left2>.2s, v<right0>.2s
    umlal2 v<accumulator0>.2d, v<left1>.4s, v<right0>.4s
    umlal v<accumulator0>.2d, v<left1>.2s, v<right1>.2s
    umlal2 v<accumulator0>.2d, v<left0>.4s, v<right1>.4s
    umlal v<accumulator0>.2d, v<left0>.2s, v<right2>.2s
    usra v<accumulator0>.2d, v<odd1>.2d, #30
    sli v<wide1>.2d, v<accumulator0>.2d, #56
    umov x<real1>, v<wide1>.d[0]
    umov x<imag1>, v<wide1>.d[1]
    ushr v<wide2>.2d, v<accumulator0>.2d, #8
    // Convolve column 5 with one coefficient in each lane.
    usra v<odd2>.2d, v<accumulator0>.2d, #30
    sli v<wide2>.2d, v<odd2>.2d, #22
    // Convolve column 6 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left3>.2s, v<right0>.2s
    umlal2 v<accumulator0>.2d, v<left2>.4s, v<right0>.4s
    umlal v<accumulator0>.2d, v<left2>.2s, v<right1>.2s
    umlal2 v<accumulator0>.2d, v<left1>.4s, v<right1>.4s
    umlal v<accumulator0>.2d, v<left1>.2s, v<right2>.2s
    umlal2 v<accumulator0>.2d, v<left0>.4s, v<right2>.4s
    umlal v<accumulator0>.2d, v<left0>.2s, v<right3>.2s
    usra v<accumulator0>.2d, v<odd2>.2d, #30
    sli v<wide2>.2d, v<accumulator0>.2d, #52
    umov x<real2>, v<wide2>.d[0]
    umov x<imag2>, v<wide2>.d[1]
    ushr v<wide3>.2d, v<accumulator0>.2d, #12
    // Convolve column 7 with one coefficient in each lane.
    ext v<swapped>.16b, v<right0>.16b, v<right0>.16b, #8
    umull2 v<odd0>.2d, v<left3>.4s, v<swapped>.4s
    umull2 v<odd1>.2d, v<left4>.4s, v<swapped>.4s
    umull2 v<odd2>.2d, v<left5>.4s, v<swapped>.4s
    umlal v<odd0>.2d, v<left3>.2s, v<swapped>.2s
    umlal v<odd1>.2d, v<left4>.2s, v<swapped>.2s
    umlal v<odd2>.2d, v<left5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right1>.16b, v<right1>.16b, #8
    umlal2 v<odd0>.2d, v<left2>.4s, v<swapped>.4s
    umlal2 v<odd1>.2d, v<left3>.4s, v<swapped>.4s
    umlal2 v<odd2>.2d, v<left4>.4s, v<swapped>.4s
    umlal v<odd0>.2d, v<left2>.2s, v<swapped>.2s
    umlal v<odd1>.2d, v<left3>.2s, v<swapped>.2s
    umlal v<odd2>.2d, v<left4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right2>.16b, v<right2>.16b, #8
    umlal2 v<odd0>.2d, v<left1>.4s, v<swapped>.4s
    umlal2 v<odd1>.2d, v<left2>.4s, v<swapped>.4s
    umlal2 v<odd2>.2d, v<left3>.4s, v<swapped>.4s
    umlal v<odd0>.2d, v<left1>.2s, v<swapped>.2s
    umlal v<odd1>.2d, v<left2>.2s, v<swapped>.2s
    umlal v<odd2>.2d, v<left3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right3>.16b, v<right3>.16b, #8
    umlal2 v<odd0>.2d, v<left0>.4s, v<swapped>.4s
    umlal2 v<odd1>.2d, v<left1>.4s, v<swapped>.4s
    umlal2 v<odd2>.2d, v<left2>.4s, v<swapped>.4s
    umlal v<odd0>.2d, v<left0>.2s, v<swapped>.2s
    umlal v<odd1>.2d, v<left1>.2s, v<swapped>.2s
    umlal v<odd2>.2d, v<left2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right4>.16b, v<right4>.16b, #8
    umlal2 v<odd1>.2d, v<left0>.4s, v<swapped>.4s
    umlal2 v<odd2>.2d, v<left1>.4s, v<swapped>.4s
    umlal v<odd1>.2d, v<left0>.2s, v<swapped>.2s
    umlal v<odd2>.2d, v<left1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right5>.16b, v<right5>.16b, #8
    umlal2 v<odd2>.2d, v<left0>.4s, v<swapped>.4s
    umlal v<odd2>.2d, v<left0>.2s, v<swapped>.2s
    usra v<odd0>.2d, v<accumulator0>.2d, #30
    sli v<wide3>.2d, v<odd0>.2d, #18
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
    usra v<accumulator0>.2d, v<odd0>.2d, #30
    sli v<wide3>.2d, v<accumulator0>.2d, #48
    ushr v<wide4>.2d, v<accumulator0>.2d, #16
    // Convolve column 9 with one coefficient in each lane.
    usra v<odd1>.2d, v<accumulator0>.2d, #30
    sli v<wide4>.2d, v<odd1>.2d, #14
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
    usra v<accumulator0>.2d, v<odd1>.2d, #30
    sli v<wide4>.2d, v<accumulator0>.2d, #44
    ushr v<wide5>.2d, v<accumulator0>.2d, #20
    // Convolve column 11 with one coefficient in each lane.
    usra v<odd2>.2d, v<accumulator0>.2d, #30
    sli v<wide5>.2d, v<odd2>.2d, #10
    // Convolve column 12 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left6>.2s, v<right0>.2s
    umlal2 v<accumulator0>.2d, v<left5>.4s, v<right0>.4s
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
    umlal v<accumulator0>.2d, v<left0>.2s, v<right6>.2s
    usra v<accumulator0>.2d, v<odd2>.2d, #30
    sli v<wide5>.2d, v<accumulator0>.2d, #40
    ushr v<wide6>.2d, v<accumulator0>.2d, #24
    // Convolve column 13 with one coefficient in each lane.
    ext v<swapped>.16b, v<right0>.16b, v<right0>.16b, #8
    umull2 v<odd0>.2d, v<left6>.4s, v<swapped>.4s
    umull2 v<odd1>.2d, v<left7>.4s, v<swapped>.4s
    umlal v<odd0>.2d, v<left6>.2s, v<swapped>.2s
    umlal v<odd1>.2d, v<left7>.2s, v<swapped>.2s
    umull v<odd2>.2d, v<left8>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right1>.16b, v<right1>.16b, #8
    umlal2 v<odd0>.2d, v<left5>.4s, v<swapped>.4s
    umlal2 v<odd1>.2d, v<left6>.4s, v<swapped>.4s
    umlal2 v<odd2>.2d, v<left7>.4s, v<swapped>.4s
    umlal v<odd0>.2d, v<left5>.2s, v<swapped>.2s
    umlal v<odd1>.2d, v<left6>.2s, v<swapped>.2s
    umlal v<odd2>.2d, v<left7>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right2>.16b, v<right2>.16b, #8
    umlal2 v<odd0>.2d, v<left4>.4s, v<swapped>.4s
    umlal2 v<odd1>.2d, v<left5>.4s, v<swapped>.4s
    umlal2 v<odd2>.2d, v<left6>.4s, v<swapped>.4s
    umlal v<odd0>.2d, v<left4>.2s, v<swapped>.2s
    umlal v<odd1>.2d, v<left5>.2s, v<swapped>.2s
    umlal v<odd2>.2d, v<left6>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right3>.16b, v<right3>.16b, #8
    umlal2 v<odd0>.2d, v<left3>.4s, v<swapped>.4s
    umlal2 v<odd1>.2d, v<left4>.4s, v<swapped>.4s
    umlal2 v<odd2>.2d, v<left5>.4s, v<swapped>.4s
    umlal v<odd0>.2d, v<left3>.2s, v<swapped>.2s
    umlal v<odd1>.2d, v<left4>.2s, v<swapped>.2s
    umlal v<odd2>.2d, v<left5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right4>.16b, v<right4>.16b, #8
    umlal2 v<odd0>.2d, v<left2>.4s, v<swapped>.4s
    umlal2 v<odd1>.2d, v<left3>.4s, v<swapped>.4s
    umlal2 v<odd2>.2d, v<left4>.4s, v<swapped>.4s
    umlal v<odd0>.2d, v<left2>.2s, v<swapped>.2s
    umlal v<odd1>.2d, v<left3>.2s, v<swapped>.2s
    umlal v<odd2>.2d, v<left4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right5>.16b, v<right5>.16b, #8
    umlal2 v<odd0>.2d, v<left1>.4s, v<swapped>.4s
    umlal2 v<odd1>.2d, v<left2>.4s, v<swapped>.4s
    umlal2 v<odd2>.2d, v<left3>.4s, v<swapped>.4s
    umlal v<odd0>.2d, v<left1>.2s, v<swapped>.2s
    umlal v<odd1>.2d, v<left2>.2s, v<swapped>.2s
    umlal v<odd2>.2d, v<left3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right6>.16b, v<right6>.16b, #8
    umlal2 v<odd0>.2d, v<left0>.4s, v<swapped>.4s
    umlal2 v<odd1>.2d, v<left1>.4s, v<swapped>.4s
    umlal2 v<odd2>.2d, v<left2>.4s, v<swapped>.4s
    umlal v<odd0>.2d, v<left0>.2s, v<swapped>.2s
    umlal v<odd1>.2d, v<left1>.2s, v<swapped>.2s
    umlal v<odd2>.2d, v<left2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right7>.16b, v<right7>.16b, #8
    umlal2 v<odd1>.2d, v<left0>.4s, v<swapped>.4s
    umlal2 v<odd2>.2d, v<left1>.4s, v<swapped>.4s
    umlal v<odd1>.2d, v<left0>.2s, v<swapped>.2s
    umlal v<odd2>.2d, v<left1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right8>.16b, v<right8>.16b, #8
    umlal2 v<odd2>.2d, v<left0>.4s, v<swapped>.4s
    usra v<odd0>.2d, v<accumulator0>.2d, #30
    sli v<wide6>.2d, v<odd0>.2d, #6
    // Convolve column 14 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left7>.2s, v<right0>.2s
    umlal2 v<accumulator0>.2d, v<left6>.4s, v<right0>.4s
    umlal v<accumulator0>.2d, v<left6>.2s, v<right1>.2s
    umlal2 v<accumulator0>.2d, v<left5>.4s, v<right1>.4s
    umlal v<accumulator0>.2d, v<left5>.2s, v<right2>.2s
    umlal2 v<accumulator0>.2d, v<left4>.4s, v<right2>.4s
    umlal v<accumulator0>.2d, v<left4>.2s, v<right3>.2s
    umlal2 v<accumulator0>.2d, v<left3>.4s, v<right3>.4s
    umlal v<accumulator0>.2d, v<left3>.2s, v<right4>.2s
    umlal2 v<accumulator0>.2d, v<left2>.4s, v<right4>.4s
    umlal v<accumulator0>.2d, v<left2>.2s, v<right5>.2s
    umlal2 v<accumulator0>.2d, v<left1>.4s, v<right5>.4s
    umlal v<accumulator0>.2d, v<left1>.2s, v<right6>.2s
    umlal2 v<accumulator0>.2d, v<left0>.4s, v<right6>.4s
    umlal v<accumulator0>.2d, v<left0>.2s, v<right7>.2s
    usra v<accumulator0>.2d, v<odd0>.2d, #30
    sli v<wide6>.2d, v<accumulator0>.2d, #36
    ushr v<wide7>.2d, v<accumulator0>.2d, #28
    // Convolve column 15 with one coefficient in each lane.
    usra v<odd1>.2d, v<accumulator0>.2d, #30
    sli v<wide7>.2d, v<odd1>.2d, #2
    // Convolve column 16 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left8>.2s, v<right0>.2s
    umlal2 v<accumulator0>.2d, v<left7>.4s, v<right0>.4s
    umlal v<accumulator0>.2d, v<left7>.2s, v<right1>.2s
    umlal2 v<accumulator0>.2d, v<left6>.4s, v<right1>.4s
    umlal v<accumulator0>.2d, v<left6>.2s, v<right2>.2s
    umlal2 v<accumulator0>.2d, v<left5>.4s, v<right2>.4s
    umlal v<accumulator0>.2d, v<left5>.2s, v<right3>.2s
    umlal2 v<accumulator0>.2d, v<left4>.4s, v<right3>.4s
    umlal v<accumulator0>.2d, v<left4>.2s, v<right4>.2s
    umlal2 v<accumulator0>.2d, v<left3>.4s, v<right4>.4s
    umlal v<accumulator0>.2d, v<left3>.2s, v<right5>.2s
    umlal2 v<accumulator0>.2d, v<left2>.4s, v<right5>.4s
    umlal v<accumulator0>.2d, v<left2>.2s, v<right6>.2s
    umlal2 v<accumulator0>.2d, v<left1>.4s, v<right6>.4s
    umlal v<accumulator0>.2d, v<left1>.2s, v<right7>.2s
    umlal2 v<accumulator0>.2d, v<left0>.4s, v<right7>.4s
    umlal v<accumulator0>.2d, v<left0>.2s, v<right8>.2s
    usra v<accumulator0>.2d, v<odd1>.2d, #30
    sli v<wide7>.2d, v<accumulator0>.2d, #32
    // Convolve column 17 with one coefficient in each lane.
    usra v<odd2>.2d, v<accumulator0>.2d, #30
    sli v<wide7>.2d, v<odd2>.2d, #62
    ushr v<wide8>.2d, v<odd2>.2d, #2
    // Convolve column 18 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left8>.2s, v<right1>.2s
    umlal2 v<accumulator0>.2d, v<left7>.4s, v<right1>.4s
    umlal v<accumulator0>.2d, v<left7>.2s, v<right2>.2s
    umlal2 v<accumulator0>.2d, v<left6>.4s, v<right2>.4s
    umlal v<accumulator0>.2d, v<left6>.2s, v<right3>.2s
    umlal2 v<accumulator0>.2d, v<left5>.4s, v<right3>.4s
    umlal v<accumulator0>.2d, v<left5>.2s, v<right4>.2s
    umlal2 v<accumulator0>.2d, v<left4>.4s, v<right4>.4s
    umlal v<accumulator0>.2d, v<left4>.2s, v<right5>.2s
    umlal2 v<accumulator0>.2d, v<left3>.4s, v<right5>.4s
    umlal v<accumulator0>.2d, v<left3>.2s, v<right6>.2s
    umlal2 v<accumulator0>.2d, v<left2>.4s, v<right6>.4s
    umlal v<accumulator0>.2d, v<left2>.2s, v<right7>.2s
    umlal2 v<accumulator0>.2d, v<left1>.4s, v<right7>.4s
    umlal v<accumulator0>.2d, v<left1>.2s, v<right8>.2s
    usra v<accumulator0>.2d, v<odd2>.2d, #30
    sli v<wide8>.2d, v<accumulator0>.2d, #28
    // Convolve column 19 with one coefficient in each lane.
    ext v<swapped>.16b, v<right1>.16b, v<right1>.16b, #8
    umull v<odd0>.2d, v<left8>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right2>.16b, v<right2>.16b, #8
    umlal2 v<odd0>.2d, v<left7>.4s, v<swapped>.4s
    umlal v<odd0>.2d, v<left7>.2s, v<swapped>.2s
    umull v<odd1>.2d, v<left8>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right3>.16b, v<right3>.16b, #8
    umlal2 v<odd0>.2d, v<left6>.4s, v<swapped>.4s
    umlal2 v<odd1>.2d, v<left7>.4s, v<swapped>.4s
    umlal v<odd0>.2d, v<left6>.2s, v<swapped>.2s
    umlal v<odd1>.2d, v<left7>.2s, v<swapped>.2s
    umull v<odd2>.2d, v<left8>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right4>.16b, v<right4>.16b, #8
    umlal2 v<odd0>.2d, v<left5>.4s, v<swapped>.4s
    umlal2 v<odd1>.2d, v<left6>.4s, v<swapped>.4s
    umlal2 v<odd2>.2d, v<left7>.4s, v<swapped>.4s
    umlal v<odd0>.2d, v<left5>.2s, v<swapped>.2s
    umlal v<odd1>.2d, v<left6>.2s, v<swapped>.2s
    umlal v<odd2>.2d, v<left7>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right5>.16b, v<right5>.16b, #8
    umlal2 v<odd0>.2d, v<left4>.4s, v<swapped>.4s
    umlal2 v<odd1>.2d, v<left5>.4s, v<swapped>.4s
    umlal2 v<odd2>.2d, v<left6>.4s, v<swapped>.4s
    umlal v<odd0>.2d, v<left4>.2s, v<swapped>.2s
    umlal v<odd1>.2d, v<left5>.2s, v<swapped>.2s
    umlal v<odd2>.2d, v<left6>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right6>.16b, v<right6>.16b, #8
    umlal2 v<odd0>.2d, v<left3>.4s, v<swapped>.4s
    umlal2 v<odd1>.2d, v<left4>.4s, v<swapped>.4s
    umlal2 v<odd2>.2d, v<left5>.4s, v<swapped>.4s
    umlal v<odd0>.2d, v<left3>.2s, v<swapped>.2s
    umlal v<odd1>.2d, v<left4>.2s, v<swapped>.2s
    umlal v<odd2>.2d, v<left5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right7>.16b, v<right7>.16b, #8
    umlal2 v<odd0>.2d, v<left2>.4s, v<swapped>.4s
    umlal2 v<odd1>.2d, v<left3>.4s, v<swapped>.4s
    umlal2 v<odd2>.2d, v<left4>.4s, v<swapped>.4s
    umlal v<odd0>.2d, v<left2>.2s, v<swapped>.2s
    umlal v<odd1>.2d, v<left3>.2s, v<swapped>.2s
    umlal v<odd2>.2d, v<left4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right8>.16b, v<right8>.16b, #8
    umlal2 v<odd0>.2d, v<left1>.4s, v<swapped>.4s
    umlal2 v<odd1>.2d, v<left2>.4s, v<swapped>.4s
    umlal2 v<odd2>.2d, v<left3>.4s, v<swapped>.4s
    usra v<odd0>.2d, v<accumulator0>.2d, #30
    sli v<wide8>.2d, v<odd0>.2d, #58
    ushr v<wide9>.2d, v<odd0>.2d, #6
    // Convolve column 20 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left8>.2s, v<right2>.2s
    umlal2 v<accumulator0>.2d, v<left7>.4s, v<right2>.4s
    umlal v<accumulator0>.2d, v<left7>.2s, v<right3>.2s
    umlal2 v<accumulator0>.2d, v<left6>.4s, v<right3>.4s
    umlal v<accumulator0>.2d, v<left6>.2s, v<right4>.2s
    umlal2 v<accumulator0>.2d, v<left5>.4s, v<right4>.4s
    umlal v<accumulator0>.2d, v<left5>.2s, v<right5>.2s
    umlal2 v<accumulator0>.2d, v<left4>.4s, v<right5>.4s
    umlal v<accumulator0>.2d, v<left4>.2s, v<right6>.2s
    umlal2 v<accumulator0>.2d, v<left3>.4s, v<right6>.4s
    umlal v<accumulator0>.2d, v<left3>.2s, v<right7>.2s
    umlal2 v<accumulator0>.2d, v<left2>.4s, v<right7>.4s
    umlal v<accumulator0>.2d, v<left2>.2s, v<right8>.2s
    usra v<accumulator0>.2d, v<odd0>.2d, #30
    sli v<wide9>.2d, v<accumulator0>.2d, #24
    // Convolve column 21 with one coefficient in each lane.
    usra v<odd1>.2d, v<accumulator0>.2d, #30
    sli v<wide9>.2d, v<odd1>.2d, #54
    ushr v<wide10>.2d, v<odd1>.2d, #10
    // Convolve column 22 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left8>.2s, v<right3>.2s
    umlal2 v<accumulator0>.2d, v<left7>.4s, v<right3>.4s
    umlal v<accumulator0>.2d, v<left7>.2s, v<right4>.2s
    umlal2 v<accumulator0>.2d, v<left6>.4s, v<right4>.4s
    umlal v<accumulator0>.2d, v<left6>.2s, v<right5>.2s
    umlal2 v<accumulator0>.2d, v<left5>.4s, v<right5>.4s
    umlal v<accumulator0>.2d, v<left5>.2s, v<right6>.2s
    umlal2 v<accumulator0>.2d, v<left4>.4s, v<right6>.4s
    umlal v<accumulator0>.2d, v<left4>.2s, v<right7>.2s
    umlal2 v<accumulator0>.2d, v<left3>.4s, v<right7>.4s
    umlal v<accumulator0>.2d, v<left3>.2s, v<right8>.2s
    usra v<accumulator0>.2d, v<odd1>.2d, #30
    sli v<wide10>.2d, v<accumulator0>.2d, #20
    // Convolve column 23 with one coefficient in each lane.
    usra v<odd2>.2d, v<accumulator0>.2d, #30
    sli v<wide10>.2d, v<odd2>.2d, #50
    ushr v<wide11>.2d, v<odd2>.2d, #14
    // Convolve column 24 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left8>.2s, v<right4>.2s
    umlal2 v<accumulator0>.2d, v<left7>.4s, v<right4>.4s
    umlal v<accumulator0>.2d, v<left7>.2s, v<right5>.2s
    umlal2 v<accumulator0>.2d, v<left6>.4s, v<right5>.4s
    umlal v<accumulator0>.2d, v<left6>.2s, v<right6>.2s
    umlal2 v<accumulator0>.2d, v<left5>.4s, v<right6>.4s
    umlal v<accumulator0>.2d, v<left5>.2s, v<right7>.2s
    umlal2 v<accumulator0>.2d, v<left4>.4s, v<right7>.4s
    umlal v<accumulator0>.2d, v<left4>.2s, v<right8>.2s
    usra v<accumulator0>.2d, v<odd2>.2d, #30
    sli v<wide11>.2d, v<accumulator0>.2d, #16
    // Convolve column 25 with one coefficient in each lane.
    ext v<swapped>.16b, v<right4>.16b, v<right4>.16b, #8
    umull v<odd0>.2d, v<left8>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right5>.16b, v<right5>.16b, #8
    umlal2 v<odd0>.2d, v<left7>.4s, v<swapped>.4s
    umlal v<odd0>.2d, v<left7>.2s, v<swapped>.2s
    umull v<odd1>.2d, v<left8>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right6>.16b, v<right6>.16b, #8
    umlal2 v<odd0>.2d, v<left6>.4s, v<swapped>.4s
    umlal2 v<odd1>.2d, v<left7>.4s, v<swapped>.4s
    umlal v<odd0>.2d, v<left6>.2s, v<swapped>.2s
    umlal v<odd1>.2d, v<left7>.2s, v<swapped>.2s
    umull v<odd2>.2d, v<left8>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right7>.16b, v<right7>.16b, #8
    umlal2 v<odd0>.2d, v<left5>.4s, v<swapped>.4s
    umlal2 v<odd1>.2d, v<left6>.4s, v<swapped>.4s
    umlal2 v<odd2>.2d, v<left7>.4s, v<swapped>.4s
    umlal v<odd0>.2d, v<left5>.2s, v<swapped>.2s
    umlal v<odd1>.2d, v<left6>.2s, v<swapped>.2s
    umlal v<odd2>.2d, v<left7>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right8>.16b, v<right8>.16b, #8
    umlal2 v<odd0>.2d, v<left4>.4s, v<swapped>.4s
    umlal2 v<odd1>.2d, v<left5>.4s, v<swapped>.4s
    umlal2 v<odd2>.2d, v<left6>.4s, v<swapped>.4s
    usra v<odd0>.2d, v<accumulator0>.2d, #30
    sli v<wide11>.2d, v<odd0>.2d, #46
    ushr v<wide12>.2d, v<odd0>.2d, #18
    // Convolve column 26 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left8>.2s, v<right5>.2s
    umlal2 v<accumulator0>.2d, v<left7>.4s, v<right5>.4s
    umlal v<accumulator0>.2d, v<left7>.2s, v<right6>.2s
    umlal2 v<accumulator0>.2d, v<left6>.4s, v<right6>.4s
    umlal v<accumulator0>.2d, v<left6>.2s, v<right7>.2s
    umlal2 v<accumulator0>.2d, v<left5>.4s, v<right7>.4s
    umlal v<accumulator0>.2d, v<left5>.2s, v<right8>.2s
    usra v<accumulator0>.2d, v<odd0>.2d, #30
    sli v<wide12>.2d, v<accumulator0>.2d, #12
    // Convolve column 27 with one coefficient in each lane.
    usra v<odd1>.2d, v<accumulator0>.2d, #30
    sli v<wide12>.2d, v<odd1>.2d, #42
    ushr v<wide13>.2d, v<odd1>.2d, #22
    // Convolve column 28 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left8>.2s, v<right6>.2s
    umlal2 v<accumulator0>.2d, v<left7>.4s, v<right6>.4s
    umlal v<accumulator0>.2d, v<left7>.2s, v<right7>.2s
    umlal2 v<accumulator0>.2d, v<left6>.4s, v<right7>.4s
    umlal v<accumulator0>.2d, v<left6>.2s, v<right8>.2s
    usra v<accumulator0>.2d, v<odd1>.2d, #30
    sli v<wide13>.2d, v<accumulator0>.2d, #8
    // Convolve column 29 with one coefficient in each lane.
    usra v<odd2>.2d, v<accumulator0>.2d, #30
    sli v<wide13>.2d, v<odd2>.2d, #38
    ushr v<wide14>.2d, v<odd2>.2d, #26
    // Convolve column 30 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left8>.2s, v<right7>.2s
    umlal2 v<accumulator0>.2d, v<left7>.4s, v<right7>.4s
    umlal v<accumulator0>.2d, v<left7>.2s, v<right8>.2s
    usra v<accumulator0>.2d, v<odd2>.2d, #30
    sli v<wide14>.2d, v<accumulator0>.2d, #4
    // Convolve column 31 with one coefficient in each lane.
    ext v<swapped>.16b, v<right7>.16b, v<right7>.16b, #8
    umull v<odd0>.2d, v<left8>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right8>.16b, v<right8>.16b, #8
    umlal2 v<odd0>.2d, v<left7>.4s, v<swapped>.4s
    usra v<odd0>.2d, v<accumulator0>.2d, #30
    sli v<wide14>.2d, v<odd0>.2d, #34
    // Convolve column 32 with one coefficient in each lane.
    umull v<accumulator0>.2d, v<left8>.2s, v<right8>.2s
    usra v<accumulator0>.2d, v<odd0>.2d, #30
    orr v<wide15>.16b, v<accumulator0>.16b, v<accumulator0>.16b
    dup v<hold_imag0>.2d, x<imag0>
    dup v<hold_imag1>.2d, x<imag1>
    dup v<hold_imag2>.2d, x<imag2>
    mov x<modulus_top_plus_one>, #0x1b0000000000000
    umov x<real3>, v<wide3>.d[0]
    umov x<real4>, v<wide4>.d[0]
    umov x<real5>, v<wide5>.d[0]
    umov x<real6>, v<wide6>.d[0]
    umov x<real7>, v<wide7>.d[0]
    umov x<real8>, v<wide8>.d[0]
    umov x<real9>, v<wide9>.d[0]
    umov x<real10>, v<wide10>.d[0]
    umov x<real11>, v<wide11>.d[0]
    umov x<real12>, v<wide12>.d[0]
    umov x<real13>, v<wide13>.d[0]
    umov x<real14>, v<wide14>.d[0]
    umov x<real15>, v<wide15>.d[0]

    // W = 2^64, R = W^8 and p = 121597189939003392*W^7 - 1.
    // m = ((T mod R)*(1+121597189939003392*W^7)) mod R. The carry from its top word is e.
    mul x<partial_mont>, x<real0>, x<modulus_top_plus_one>
    adds x<real7>, x<real7>, x<partial_mont>
    // U = (T + m*p)/R = (T >> 512) + floor(121597189939003392*m/W) + e.
    mul x<partial_mont>, x<real1>, x<modulus_top_plus_one>
    adcs x<real8>, x<real8>, x<partial_mont>
    mul x<partial_mont>, x<real2>, x<modulus_top_plus_one>
    adcs x<real9>, x<real9>, x<partial_mont>
    mul x<partial_mont>, x<real3>, x<modulus_top_plus_one>
    adcs x<real10>, x<real10>, x<partial_mont>
    mul x<partial_mont>, x<real4>, x<modulus_top_plus_one>
    adcs x<real11>, x<real11>, x<partial_mont>
    mul x<partial_mont>, x<real5>, x<modulus_top_plus_one>
    adcs x<real12>, x<real12>, x<partial_mont>
    mul x<partial_mont>, x<real6>, x<modulus_top_plus_one>
    adcs x<real13>, x<real13>, x<partial_mont>
    mul x<partial_mont>, x<real7>, x<modulus_top_plus_one>
    adcs x<real14>, x<real14>, x<partial_mont>
    adc x<real15>, x<real15>, xzr
    // Add the upper halves and bias U by one for the final subtraction.
    umulh x<partial_mont>, x<real0>, x<modulus_top_plus_one>
    add x<partial_mont>, x<partial_mont>, #1
    adds x<real8>, x<real8>, x<partial_mont>
    umulh x<partial_mont>, x<real1>, x<modulus_top_plus_one>
    adcs x<real9>, x<real9>, x<partial_mont>
    umulh x<partial_mont>, x<real2>, x<modulus_top_plus_one>
    adcs x<real10>, x<real10>, x<partial_mont>
    umulh x<partial_mont>, x<real3>, x<modulus_top_plus_one>
    adcs x<real11>, x<real11>, x<partial_mont>
    umulh x<partial_mont>, x<real4>, x<modulus_top_plus_one>
    adcs x<real12>, x<real12>, x<partial_mont>
    umulh x<partial_mont>, x<real5>, x<modulus_top_plus_one>
    adcs x<real13>, x<real13>, x<partial_mont>
    umulh x<partial_mont>, x<real6>, x<modulus_top_plus_one>
    adcs x<real14>, x<real14>, x<partial_mont>
    umulh x<partial_mont>, x<real7>, x<modulus_top_plus_one>
    adc x<real15>, x<real15>, x<partial_mont>

    // If S >= 121597189939003392*2^448, subtract 121597189939003392*2^448. Otherwise restore X = S-1.
    cmp x<real15>, x<modulus_top_plus_one>
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    sbcs x<real8>, x<real8>, xzr
    sbcs x<real9>, x<real9>, xzr
    sbcs x<real10>, x<real10>, xzr
    sbcs x<real11>, x<real11>, xzr
    sbcs x<real12>, x<real12>, xzr
    sbcs x<real13>, x<real13>, xzr
    sbcs x<real14>, x<real14>, xzr
    sbc x<real15>, x<real15>, xzr
    sub x<real15>, x<real15>, x<top_correction>
    stp x<real8>, x<real9>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<real10>, x<real11>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<real12>, x<real13>, [x0, #32] // @slothy:writes=[field_buffers]
    stp x<real14>, x<real15>, [x0, #48] // @slothy:writes=[field_buffers]
    umov x<imag0>, v<hold_imag0>.d[0]
    umov x<imag1>, v<hold_imag1>.d[0]
    umov x<imag2>, v<hold_imag2>.d[0]
    umov x<imag3>, v<wide3>.d[1]
    umov x<imag4>, v<wide4>.d[1]
    umov x<imag5>, v<wide5>.d[1]
    umov x<imag6>, v<wide6>.d[1]
    umov x<imag7>, v<wide7>.d[1]
    umov x<imag8>, v<wide8>.d[1]
    umov x<imag9>, v<wide9>.d[1]
    umov x<imag10>, v<wide10>.d[1]
    umov x<imag11>, v<wide11>.d[1]
    umov x<imag12>, v<wide12>.d[1]
    umov x<imag13>, v<wide13>.d[1]
    umov x<imag14>, v<wide14>.d[1]
    umov x<imag15>, v<wide15>.d[1]
    adds x<imag0>, x<imag0>, x<imag0>
    adcs x<imag1>, x<imag1>, x<imag1>
    adcs x<imag2>, x<imag2>, x<imag2>
    adcs x<imag3>, x<imag3>, x<imag3>
    adcs x<imag4>, x<imag4>, x<imag4>
    adcs x<imag5>, x<imag5>, x<imag5>
    adcs x<imag6>, x<imag6>, x<imag6>
    adcs x<imag7>, x<imag7>, x<imag7>
    adcs x<imag8>, x<imag8>, x<imag8>
    adcs x<imag9>, x<imag9>, x<imag9>
    adcs x<imag10>, x<imag10>, x<imag10>
    adcs x<imag11>, x<imag11>, x<imag11>
    adcs x<imag12>, x<imag12>, x<imag12>
    adcs x<imag13>, x<imag13>, x<imag13>
    adcs x<imag14>, x<imag14>, x<imag14>
    adc x<imag15>, x<imag15>, x<imag15>

    // W = 2^64, R = W^8 and p = 121597189939003392*W^7 - 1.
    // m = ((T mod R)*(1+121597189939003392*W^7)) mod R. The carry from its top word is e.
    mul x<partial_mont>, x<imag0>, x<modulus_top_plus_one>
    adds x<imag7>, x<imag7>, x<partial_mont>
    // U = (T + m*p)/R = (T >> 512) + floor(121597189939003392*m/W) + e.
    mul x<partial_mont>, x<imag1>, x<modulus_top_plus_one>
    adcs x<imag8>, x<imag8>, x<partial_mont>
    mul x<partial_mont>, x<imag2>, x<modulus_top_plus_one>
    adcs x<imag9>, x<imag9>, x<partial_mont>
    mul x<partial_mont>, x<imag3>, x<modulus_top_plus_one>
    adcs x<imag10>, x<imag10>, x<partial_mont>
    mul x<partial_mont>, x<imag4>, x<modulus_top_plus_one>
    adcs x<imag11>, x<imag11>, x<partial_mont>
    mul x<partial_mont>, x<imag5>, x<modulus_top_plus_one>
    adcs x<imag12>, x<imag12>, x<partial_mont>
    mul x<partial_mont>, x<imag6>, x<modulus_top_plus_one>
    adcs x<imag13>, x<imag13>, x<partial_mont>
    mul x<partial_mont>, x<imag7>, x<modulus_top_plus_one>
    adcs x<imag14>, x<imag14>, x<partial_mont>
    adc x<imag15>, x<imag15>, xzr
    // Add the upper halves and bias U by one for the final subtraction.
    umulh x<partial_mont>, x<imag0>, x<modulus_top_plus_one>
    add x<partial_mont>, x<partial_mont>, #1
    adds x<imag8>, x<imag8>, x<partial_mont>
    umulh x<partial_mont>, x<imag1>, x<modulus_top_plus_one>
    adcs x<imag9>, x<imag9>, x<partial_mont>
    umulh x<partial_mont>, x<imag2>, x<modulus_top_plus_one>
    adcs x<imag10>, x<imag10>, x<partial_mont>
    umulh x<partial_mont>, x<imag3>, x<modulus_top_plus_one>
    adcs x<imag11>, x<imag11>, x<partial_mont>
    umulh x<partial_mont>, x<imag4>, x<modulus_top_plus_one>
    adcs x<imag12>, x<imag12>, x<partial_mont>
    umulh x<partial_mont>, x<imag5>, x<modulus_top_plus_one>
    adcs x<imag13>, x<imag13>, x<partial_mont>
    umulh x<partial_mont>, x<imag6>, x<modulus_top_plus_one>
    adcs x<imag14>, x<imag14>, x<partial_mont>
    umulh x<partial_mont>, x<imag7>, x<modulus_top_plus_one>
    adc x<imag15>, x<imag15>, x<partial_mont>

    // If S >= 121597189939003392*2^448, subtract 121597189939003392*2^448. Otherwise restore X = S-1.
    cmp x<imag15>, x<modulus_top_plus_one>
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    sbcs x<imag8>, x<imag8>, xzr
    sbcs x<imag9>, x<imag9>, xzr
    sbcs x<imag10>, x<imag10>, xzr
    sbcs x<imag11>, x<imag11>, xzr
    sbcs x<imag12>, x<imag12>, xzr
    sbcs x<imag13>, x<imag13>, xzr
    sbcs x<imag14>, x<imag14>, xzr
    sbc x<imag15>, x<imag15>, xzr
    sub x<imag15>, x<imag15>, x<top_correction>
    stp x<imag8>, x<imag9>, [x0, #64] // @slothy:writes=[field_buffers]
    stp x<imag10>, x<imag11>, [x0, #80] // @slothy:writes=[field_buffers]
    stp x<imag12>, x<imag13>, [x0, #96] // @slothy:writes=[field_buffers]
    stp x<imag14>, x<imag15>, [x0, #112] // @slothy:writes=[field_buffers]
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
