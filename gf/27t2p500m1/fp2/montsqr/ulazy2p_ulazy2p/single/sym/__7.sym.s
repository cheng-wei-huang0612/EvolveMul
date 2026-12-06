// @id: gf_fp2_27t2p500m1_xp2a1_montsqr_ulazy2p_ulazy2p__7
// @tags: fp2, montgomery, square, neon, radix30, ulazy2p-ulazy2p, paired-products, direct-quotient, smaller-frame, paired-square-quotient
// @parent: gf_fp2_27t2p500m1_xp2a1_montsqr_ulazy2p_ulazy2p__6
// @note: Extract both folded quotients in SIMD, inject the residues in parallel and store transposed pairs.

// x0 = out, x1 = a. Inputs and outputs use [0,2p). R = 2^512.
// The real coefficient comes first, with little-endian 64-bit words.
.text
.p2align 6
.global fe27t2p500m1_xp2a1_montsqr_ulazy2p_ulazy2p
.type fe27t2p500m1_xp2a1_montsqr_ulazy2p_ulazy2p, %function
fe27t2p500m1_xp2a1_montsqr_ulazy2p_ulazy2p:
    stp d8, d9, [sp, #-64]!
    stp d10, d11, [sp, #16]
    stp d12, d13, [sp, #32]
    stp d14, d15, [sp, #48]
slothy_zone0_begin:
    // Fold at bit 480 with multiplier 28311552, then divide by 2^32 modulo p.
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
    movi v<fold_mask>.16b, #255
    ushr v<fold_mask>.4s, v<fold_mask>.4s, #2
    // Accumulate column 0 of both products.
    umull v<accumulator0>.2d, v<left0>.2s, v<right0>.2s
    // Accumulate column 1 of both products.
    ext v<swapped>.16b, v<right0>.16b, v<right0>.16b, #8
    umull2 v<odd0>.2d, v<left0>.4s, v<swapped>.4s
    umull2 v<odd1>.2d, v<left1>.4s, v<swapped>.4s
    umull2 v<odd2>.2d, v<left2>.4s, v<swapped>.4s
    umull2 v<odd3>.2d, v<left3>.4s, v<swapped>.4s
    umlal v<odd0>.2d, v<left0>.2s, v<swapped>.2s
    umlal v<odd1>.2d, v<left1>.2s, v<swapped>.2s
    umlal v<odd2>.2d, v<left2>.2s, v<swapped>.2s
    umlal v<odd3>.2d, v<left3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right1>.16b, v<right1>.16b, #8
    umlal2 v<odd1>.2d, v<left0>.4s, v<swapped>.4s
    umlal2 v<odd2>.2d, v<left1>.4s, v<swapped>.4s
    umlal2 v<odd3>.2d, v<left2>.4s, v<swapped>.4s
    umlal v<odd1>.2d, v<left0>.2s, v<swapped>.2s
    umlal v<odd2>.2d, v<left1>.2s, v<swapped>.2s
    umlal v<odd3>.2d, v<left2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right2>.16b, v<right2>.16b, #8
    umlal2 v<odd2>.2d, v<left0>.4s, v<swapped>.4s
    umlal2 v<odd3>.2d, v<left1>.4s, v<swapped>.4s
    umlal v<odd2>.2d, v<left0>.2s, v<swapped>.2s
    umlal v<odd3>.2d, v<left1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right3>.16b, v<right3>.16b, #8
    umlal2 v<odd3>.2d, v<left0>.4s, v<swapped>.4s
    umlal v<odd3>.2d, v<left0>.2s, v<swapped>.2s
    usra v<odd0>.2d, v<accumulator0>.2d, #30
    uzp1 v<low0>.4s, v<accumulator0>.4s, v<odd0>.4s
    and v<low0>.16b, v<low0>.16b, v<fold_mask>.16b
    umov x<held_low0>, v<low0>.d[0]
    umov x<held_high0>, v<low0>.d[1]
    // Accumulate column 2 of both products.
    umull v<accumulator0>.2d, v<left1>.2s, v<right0>.2s
    umlal2 v<accumulator0>.2d, v<left0>.4s, v<right0>.4s
    umlal v<accumulator0>.2d, v<left0>.2s, v<right1>.2s
    usra v<accumulator0>.2d, v<odd0>.2d, #30
    // Accumulate column 3 of both products.
    usra v<odd1>.2d, v<accumulator0>.2d, #30
    uzp1 v<low1>.4s, v<accumulator0>.4s, v<odd1>.4s
    and v<low1>.16b, v<low1>.16b, v<fold_mask>.16b
    umov x<held_low1>, v<low1>.d[0]
    umov x<held_high1>, v<low1>.d[1]
    // Accumulate column 4 of both products.
    umull v<accumulator0>.2d, v<left2>.2s, v<right0>.2s
    umlal2 v<accumulator0>.2d, v<left1>.4s, v<right0>.4s
    umlal v<accumulator0>.2d, v<left1>.2s, v<right1>.2s
    umlal2 v<accumulator0>.2d, v<left0>.4s, v<right1>.4s
    umlal v<accumulator0>.2d, v<left0>.2s, v<right2>.2s
    usra v<accumulator0>.2d, v<odd1>.2d, #30
    // Accumulate column 5 of both products.
    usra v<odd2>.2d, v<accumulator0>.2d, #30
    uzp1 v<low2>.4s, v<accumulator0>.4s, v<odd2>.4s
    and v<low2>.16b, v<low2>.16b, v<fold_mask>.16b
    umov x<held_low2>, v<low2>.d[0]
    umov x<held_high2>, v<low2>.d[1]
    // Accumulate column 6 of both products.
    umull v<accumulator0>.2d, v<left3>.2s, v<right0>.2s
    umlal2 v<accumulator0>.2d, v<left2>.4s, v<right0>.4s
    umlal v<accumulator0>.2d, v<left2>.2s, v<right1>.2s
    umlal2 v<accumulator0>.2d, v<left1>.4s, v<right1>.4s
    umlal v<accumulator0>.2d, v<left1>.2s, v<right2>.2s
    umlal2 v<accumulator0>.2d, v<left0>.4s, v<right2>.4s
    umlal v<accumulator0>.2d, v<left0>.2s, v<right3>.2s
    usra v<accumulator0>.2d, v<odd2>.2d, #30
    // Accumulate column 7 of both products.
    usra v<odd3>.2d, v<accumulator0>.2d, #30
    uzp1 v<low3>.4s, v<accumulator0>.4s, v<odd3>.4s
    and v<low3>.16b, v<low3>.16b, v<fold_mask>.16b
    umov x<held_low3>, v<low3>.d[0]
    umov x<held_high3>, v<low3>.d[1]
    // Accumulate column 8 of both products.
    umull v<accumulator0>.2d, v<left4>.2s, v<right0>.2s
    umlal2 v<accumulator0>.2d, v<left3>.4s, v<right0>.4s
    umlal v<accumulator0>.2d, v<left3>.2s, v<right1>.2s
    umlal2 v<accumulator0>.2d, v<left2>.4s, v<right1>.4s
    umlal v<accumulator0>.2d, v<left2>.2s, v<right2>.2s
    umlal2 v<accumulator0>.2d, v<left1>.4s, v<right2>.4s
    umlal v<accumulator0>.2d, v<left1>.2s, v<right3>.2s
    umlal2 v<accumulator0>.2d, v<left0>.4s, v<right3>.4s
    umlal v<accumulator0>.2d, v<left0>.2s, v<right4>.2s
    usra v<accumulator0>.2d, v<odd3>.2d, #30
    // Accumulate column 9 of both products.
    ext v<swapped>.16b, v<right0>.16b, v<right0>.16b, #8
    umull2 v<odd0>.2d, v<left4>.4s, v<swapped>.4s
    umull2 v<odd1>.2d, v<left5>.4s, v<swapped>.4s
    umull2 v<odd2>.2d, v<left6>.4s, v<swapped>.4s
    umlal v<odd0>.2d, v<left4>.2s, v<swapped>.2s
    umlal v<odd1>.2d, v<left5>.2s, v<swapped>.2s
    umlal v<odd2>.2d, v<left6>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right1>.16b, v<right1>.16b, #8
    umlal2 v<odd0>.2d, v<left3>.4s, v<swapped>.4s
    umlal2 v<odd1>.2d, v<left4>.4s, v<swapped>.4s
    umlal2 v<odd2>.2d, v<left5>.4s, v<swapped>.4s
    umlal v<odd0>.2d, v<left3>.2s, v<swapped>.2s
    umlal v<odd1>.2d, v<left4>.2s, v<swapped>.2s
    umlal v<odd2>.2d, v<left5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right2>.16b, v<right2>.16b, #8
    umlal2 v<odd0>.2d, v<left2>.4s, v<swapped>.4s
    umlal2 v<odd1>.2d, v<left3>.4s, v<swapped>.4s
    umlal2 v<odd2>.2d, v<left4>.4s, v<swapped>.4s
    umlal v<odd0>.2d, v<left2>.2s, v<swapped>.2s
    umlal v<odd1>.2d, v<left3>.2s, v<swapped>.2s
    umlal v<odd2>.2d, v<left4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right3>.16b, v<right3>.16b, #8
    umlal2 v<odd0>.2d, v<left1>.4s, v<swapped>.4s
    umlal2 v<odd1>.2d, v<left2>.4s, v<swapped>.4s
    umlal2 v<odd2>.2d, v<left3>.4s, v<swapped>.4s
    umlal v<odd0>.2d, v<left1>.2s, v<swapped>.2s
    umlal v<odd1>.2d, v<left2>.2s, v<swapped>.2s
    umlal v<odd2>.2d, v<left3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right4>.16b, v<right4>.16b, #8
    umlal2 v<odd0>.2d, v<left0>.4s, v<swapped>.4s
    umlal2 v<odd1>.2d, v<left1>.4s, v<swapped>.4s
    umlal2 v<odd2>.2d, v<left2>.4s, v<swapped>.4s
    umlal v<odd0>.2d, v<left0>.2s, v<swapped>.2s
    umlal v<odd1>.2d, v<left1>.2s, v<swapped>.2s
    umlal v<odd2>.2d, v<left2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right5>.16b, v<right5>.16b, #8
    umlal2 v<odd1>.2d, v<left0>.4s, v<swapped>.4s
    umlal2 v<odd2>.2d, v<left1>.4s, v<swapped>.4s
    umlal v<odd1>.2d, v<left0>.2s, v<swapped>.2s
    umlal v<odd2>.2d, v<left1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right6>.16b, v<right6>.16b, #8
    umlal2 v<odd2>.2d, v<left0>.4s, v<swapped>.4s
    umlal v<odd2>.2d, v<left0>.2s, v<swapped>.2s
    usra v<odd0>.2d, v<accumulator0>.2d, #30
    uzp1 v<low4>.4s, v<accumulator0>.4s, v<odd0>.4s
    and v<low4>.16b, v<low4>.16b, v<fold_mask>.16b
    // Accumulate column 10 of both products.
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
    usra v<accumulator0>.2d, v<odd0>.2d, #30
    // Accumulate column 11 of both products.
    usra v<odd1>.2d, v<accumulator0>.2d, #30
    uzp1 v<low5>.4s, v<accumulator0>.4s, v<odd1>.4s
    and v<low5>.16b, v<low5>.16b, v<fold_mask>.16b
    // Accumulate column 12 of both products.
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
    usra v<accumulator0>.2d, v<odd1>.2d, #30
    // Accumulate column 13 of both products.
    usra v<odd2>.2d, v<accumulator0>.2d, #30
    uzp1 v<low6>.4s, v<accumulator0>.4s, v<odd2>.4s
    and v<low6>.16b, v<low6>.16b, v<fold_mask>.16b
    // Accumulate column 14 of both products.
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
    usra v<accumulator0>.2d, v<odd2>.2d, #30
    // Accumulate column 15 of both products.
    ext v<swapped>.16b, v<right0>.16b, v<right0>.16b, #8
    umull2 v<odd3>.2d, v<left7>.4s, v<swapped>.4s
    umlal v<odd3>.2d, v<left7>.2s, v<swapped>.2s
    umull v<odd0>.2d, v<left8>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right1>.16b, v<right1>.16b, #8
    umlal2 v<odd3>.2d, v<left6>.4s, v<swapped>.4s
    umlal2 v<odd0>.2d, v<left7>.4s, v<swapped>.4s
    umlal v<odd3>.2d, v<left6>.2s, v<swapped>.2s
    umlal v<odd0>.2d, v<left7>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right2>.16b, v<right2>.16b, #8
    umlal2 v<odd3>.2d, v<left5>.4s, v<swapped>.4s
    umlal2 v<odd0>.2d, v<left6>.4s, v<swapped>.4s
    umlal v<odd3>.2d, v<left5>.2s, v<swapped>.2s
    umlal v<odd0>.2d, v<left6>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right3>.16b, v<right3>.16b, #8
    umlal2 v<odd3>.2d, v<left4>.4s, v<swapped>.4s
    umlal2 v<odd0>.2d, v<left5>.4s, v<swapped>.4s
    umlal v<odd3>.2d, v<left4>.2s, v<swapped>.2s
    umlal v<odd0>.2d, v<left5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right4>.16b, v<right4>.16b, #8
    umlal2 v<odd3>.2d, v<left3>.4s, v<swapped>.4s
    umlal2 v<odd0>.2d, v<left4>.4s, v<swapped>.4s
    umlal v<odd3>.2d, v<left3>.2s, v<swapped>.2s
    umlal v<odd0>.2d, v<left4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right5>.16b, v<right5>.16b, #8
    umlal2 v<odd3>.2d, v<left2>.4s, v<swapped>.4s
    umlal2 v<odd0>.2d, v<left3>.4s, v<swapped>.4s
    umlal v<odd3>.2d, v<left2>.2s, v<swapped>.2s
    umlal v<odd0>.2d, v<left3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right6>.16b, v<right6>.16b, #8
    umlal2 v<odd3>.2d, v<left1>.4s, v<swapped>.4s
    umlal2 v<odd0>.2d, v<left2>.4s, v<swapped>.4s
    umlal v<odd3>.2d, v<left1>.2s, v<swapped>.2s
    umlal v<odd0>.2d, v<left2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right7>.16b, v<right7>.16b, #8
    umlal2 v<odd3>.2d, v<left0>.4s, v<swapped>.4s
    umlal2 v<odd0>.2d, v<left1>.4s, v<swapped>.4s
    umlal v<odd3>.2d, v<left0>.2s, v<swapped>.2s
    umlal v<odd0>.2d, v<left1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right8>.16b, v<right8>.16b, #8
    umlal2 v<odd0>.2d, v<left0>.4s, v<swapped>.4s
    usra v<odd3>.2d, v<accumulator0>.2d, #30
    uzp1 v<low7>.4s, v<accumulator0>.4s, v<odd3>.4s
    and v<low7>.16b, v<low7>.16b, v<fold_mask>.16b
    mov x<fold_factor>, #0x0
    movk x<fold_factor>, #0x1b0, lsl #16
    dup v<fold_factor>.4s, w<fold_factor>
    // Accumulate column 16 of both products.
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
    usra v<accumulator0>.2d, v<odd3>.2d, #30
    fmov d<restored_low>, x<held_low0>
    ins v<restored_low>.d[1], x<held_high0>
    umlal v<accumulator0>.2d, v<restored_low>.2s, v<fold_factor>.2s
    orr v<folded0>.16b, v<accumulator0>.16b, v<accumulator0>.16b
    // Accumulate column 17 of both products.
    usra v<odd0>.2d, v<accumulator0>.2d, #30
    umlal2 v<odd0>.2d, v<restored_low>.4s, v<fold_factor>.4s
    sli v<folded0>.2d, v<odd0>.2d, #30
    // Accumulate column 18 of both products.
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
    usra v<accumulator0>.2d, v<odd0>.2d, #30
    fmov d<restored_low>, x<held_low1>
    ins v<restored_low>.d[1], x<held_high1>
    umlal v<accumulator0>.2d, v<restored_low>.2s, v<fold_factor>.2s
    sli v<folded0>.2d, v<accumulator0>.2d, #60
    ushr v<folded1>.2d, v<accumulator0>.2d, #4
    // Accumulate column 19 of both products.
    ext v<swapped>.16b, v<right1>.16b, v<right1>.16b, #8
    umull v<odd1>.2d, v<left8>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right2>.16b, v<right2>.16b, #8
    umlal2 v<odd1>.2d, v<left7>.4s, v<swapped>.4s
    umlal v<odd1>.2d, v<left7>.2s, v<swapped>.2s
    umull v<odd2>.2d, v<left8>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right3>.16b, v<right3>.16b, #8
    umlal2 v<odd1>.2d, v<left6>.4s, v<swapped>.4s
    umlal2 v<odd2>.2d, v<left7>.4s, v<swapped>.4s
    umlal v<odd1>.2d, v<left6>.2s, v<swapped>.2s
    umlal v<odd2>.2d, v<left7>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right4>.16b, v<right4>.16b, #8
    umlal2 v<odd1>.2d, v<left5>.4s, v<swapped>.4s
    umlal2 v<odd2>.2d, v<left6>.4s, v<swapped>.4s
    umlal v<odd1>.2d, v<left5>.2s, v<swapped>.2s
    umlal v<odd2>.2d, v<left6>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right5>.16b, v<right5>.16b, #8
    umlal2 v<odd1>.2d, v<left4>.4s, v<swapped>.4s
    umlal2 v<odd2>.2d, v<left5>.4s, v<swapped>.4s
    umlal v<odd1>.2d, v<left4>.2s, v<swapped>.2s
    umlal v<odd2>.2d, v<left5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right6>.16b, v<right6>.16b, #8
    umlal2 v<odd1>.2d, v<left3>.4s, v<swapped>.4s
    umlal2 v<odd2>.2d, v<left4>.4s, v<swapped>.4s
    umlal v<odd1>.2d, v<left3>.2s, v<swapped>.2s
    umlal v<odd2>.2d, v<left4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right7>.16b, v<right7>.16b, #8
    umlal2 v<odd1>.2d, v<left2>.4s, v<swapped>.4s
    umlal2 v<odd2>.2d, v<left3>.4s, v<swapped>.4s
    umlal v<odd1>.2d, v<left2>.2s, v<swapped>.2s
    umlal v<odd2>.2d, v<left3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right8>.16b, v<right8>.16b, #8
    umlal2 v<odd1>.2d, v<left1>.4s, v<swapped>.4s
    umlal2 v<odd2>.2d, v<left2>.4s, v<swapped>.4s
    usra v<odd1>.2d, v<accumulator0>.2d, #30
    umlal2 v<odd1>.2d, v<restored_low>.4s, v<fold_factor>.4s
    sli v<folded1>.2d, v<odd1>.2d, #26
    // Accumulate column 20 of both products.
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
    usra v<accumulator0>.2d, v<odd1>.2d, #30
    fmov d<restored_low>, x<held_low2>
    ins v<restored_low>.d[1], x<held_high2>
    umlal v<accumulator0>.2d, v<restored_low>.2s, v<fold_factor>.2s
    sli v<folded1>.2d, v<accumulator0>.2d, #56
    ushr v<folded2>.2d, v<accumulator0>.2d, #8
    // Accumulate column 21 of both products.
    usra v<odd2>.2d, v<accumulator0>.2d, #30
    umlal2 v<odd2>.2d, v<restored_low>.4s, v<fold_factor>.4s
    sli v<folded2>.2d, v<odd2>.2d, #22
    // Accumulate column 22 of both products.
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
    usra v<accumulator0>.2d, v<odd2>.2d, #30
    fmov d<restored_low>, x<held_low3>
    ins v<restored_low>.d[1], x<held_high3>
    umlal v<accumulator0>.2d, v<restored_low>.2s, v<fold_factor>.2s
    sli v<folded2>.2d, v<accumulator0>.2d, #52
    ushr v<folded3>.2d, v<accumulator0>.2d, #12
    // Accumulate column 23 of both products.
    ext v<swapped>.16b, v<right3>.16b, v<right3>.16b, #8
    umull v<odd3>.2d, v<left8>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right4>.16b, v<right4>.16b, #8
    umlal2 v<odd3>.2d, v<left7>.4s, v<swapped>.4s
    umlal v<odd3>.2d, v<left7>.2s, v<swapped>.2s
    umull v<odd0>.2d, v<left8>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right5>.16b, v<right5>.16b, #8
    umlal2 v<odd3>.2d, v<left6>.4s, v<swapped>.4s
    umlal2 v<odd0>.2d, v<left7>.4s, v<swapped>.4s
    umlal v<odd3>.2d, v<left6>.2s, v<swapped>.2s
    umlal v<odd0>.2d, v<left7>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right6>.16b, v<right6>.16b, #8
    umlal2 v<odd3>.2d, v<left5>.4s, v<swapped>.4s
    umlal2 v<odd0>.2d, v<left6>.4s, v<swapped>.4s
    umlal v<odd3>.2d, v<left5>.2s, v<swapped>.2s
    umlal v<odd0>.2d, v<left6>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right7>.16b, v<right7>.16b, #8
    umlal2 v<odd3>.2d, v<left4>.4s, v<swapped>.4s
    umlal2 v<odd0>.2d, v<left5>.4s, v<swapped>.4s
    umlal v<odd3>.2d, v<left4>.2s, v<swapped>.2s
    umlal v<odd0>.2d, v<left5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right8>.16b, v<right8>.16b, #8
    umlal2 v<odd3>.2d, v<left3>.4s, v<swapped>.4s
    umlal2 v<odd0>.2d, v<left4>.4s, v<swapped>.4s
    usra v<odd3>.2d, v<accumulator0>.2d, #30
    umlal2 v<odd3>.2d, v<restored_low>.4s, v<fold_factor>.4s
    sli v<folded3>.2d, v<odd3>.2d, #18
    // Accumulate column 24 of both products.
    umull v<accumulator0>.2d, v<left8>.2s, v<right4>.2s
    umlal2 v<accumulator0>.2d, v<left7>.4s, v<right4>.4s
    umlal v<accumulator0>.2d, v<left7>.2s, v<right5>.2s
    umlal2 v<accumulator0>.2d, v<left6>.4s, v<right5>.4s
    umlal v<accumulator0>.2d, v<left6>.2s, v<right6>.2s
    umlal2 v<accumulator0>.2d, v<left5>.4s, v<right6>.4s
    umlal v<accumulator0>.2d, v<left5>.2s, v<right7>.2s
    umlal2 v<accumulator0>.2d, v<left4>.4s, v<right7>.4s
    umlal v<accumulator0>.2d, v<left4>.2s, v<right8>.2s
    usra v<accumulator0>.2d, v<odd3>.2d, #30
    umlal v<accumulator0>.2d, v<low4>.2s, v<fold_factor>.2s
    sli v<folded3>.2d, v<accumulator0>.2d, #48
    ushr v<folded4>.2d, v<accumulator0>.2d, #16
    // Accumulate column 25 of both products.
    usra v<odd0>.2d, v<accumulator0>.2d, #30
    umlal2 v<odd0>.2d, v<low4>.4s, v<fold_factor>.4s
    sli v<folded4>.2d, v<odd0>.2d, #14
    // Accumulate column 26 of both products.
    umull v<accumulator0>.2d, v<left8>.2s, v<right5>.2s
    umlal2 v<accumulator0>.2d, v<left7>.4s, v<right5>.4s
    umlal v<accumulator0>.2d, v<left7>.2s, v<right6>.2s
    umlal2 v<accumulator0>.2d, v<left6>.4s, v<right6>.4s
    umlal v<accumulator0>.2d, v<left6>.2s, v<right7>.2s
    umlal2 v<accumulator0>.2d, v<left5>.4s, v<right7>.4s
    umlal v<accumulator0>.2d, v<left5>.2s, v<right8>.2s
    usra v<accumulator0>.2d, v<odd0>.2d, #30
    umlal v<accumulator0>.2d, v<low5>.2s, v<fold_factor>.2s
    sli v<folded4>.2d, v<accumulator0>.2d, #44
    ushr v<folded5>.2d, v<accumulator0>.2d, #20
    // Accumulate column 27 of both products.
    ext v<swapped>.16b, v<right5>.16b, v<right5>.16b, #8
    umull v<odd1>.2d, v<left8>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right6>.16b, v<right6>.16b, #8
    umlal2 v<odd1>.2d, v<left7>.4s, v<swapped>.4s
    umlal v<odd1>.2d, v<left7>.2s, v<swapped>.2s
    umull v<odd2>.2d, v<left8>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right7>.16b, v<right7>.16b, #8
    umlal2 v<odd1>.2d, v<left6>.4s, v<swapped>.4s
    umlal2 v<odd2>.2d, v<left7>.4s, v<swapped>.4s
    umlal v<odd1>.2d, v<left6>.2s, v<swapped>.2s
    umlal v<odd2>.2d, v<left7>.2s, v<swapped>.2s
    umull v<odd3>.2d, v<left8>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<right8>.16b, v<right8>.16b, #8
    umlal2 v<odd1>.2d, v<left5>.4s, v<swapped>.4s
    umlal2 v<odd2>.2d, v<left6>.4s, v<swapped>.4s
    umlal2 v<odd3>.2d, v<left7>.4s, v<swapped>.4s
    usra v<odd1>.2d, v<accumulator0>.2d, #30
    umlal2 v<odd1>.2d, v<low5>.4s, v<fold_factor>.4s
    sli v<folded5>.2d, v<odd1>.2d, #10
    // Accumulate column 28 of both products.
    umull v<accumulator0>.2d, v<left8>.2s, v<right6>.2s
    umlal2 v<accumulator0>.2d, v<left7>.4s, v<right6>.4s
    umlal v<accumulator0>.2d, v<left7>.2s, v<right7>.2s
    umlal2 v<accumulator0>.2d, v<left6>.4s, v<right7>.4s
    umlal v<accumulator0>.2d, v<left6>.2s, v<right8>.2s
    usra v<accumulator0>.2d, v<odd1>.2d, #30
    umlal v<accumulator0>.2d, v<low6>.2s, v<fold_factor>.2s
    sli v<folded5>.2d, v<accumulator0>.2d, #40
    ushr v<folded6>.2d, v<accumulator0>.2d, #24
    // Accumulate column 29 of both products.
    usra v<odd2>.2d, v<accumulator0>.2d, #30
    umlal2 v<odd2>.2d, v<low6>.4s, v<fold_factor>.4s
    sli v<folded6>.2d, v<odd2>.2d, #6
    // Accumulate column 30 of both products.
    umull v<accumulator0>.2d, v<left8>.2s, v<right7>.2s
    umlal2 v<accumulator0>.2d, v<left7>.4s, v<right7>.4s
    umlal v<accumulator0>.2d, v<left7>.2s, v<right8>.2s
    usra v<accumulator0>.2d, v<odd2>.2d, #30
    umlal v<accumulator0>.2d, v<low7>.2s, v<fold_factor>.2s
    sli v<folded6>.2d, v<accumulator0>.2d, #36
    ushr v<folded7>.2d, v<accumulator0>.2d, #28
    // Accumulate column 31 of both products.
    usra v<odd3>.2d, v<accumulator0>.2d, #30
    umlal2 v<odd3>.2d, v<low7>.4s, v<fold_factor>.4s
    sli v<folded7>.2d, v<odd3>.2d, #2
    // Accumulate column 32 of both products.
    umull v<accumulator0>.2d, v<left8>.2s, v<right8>.2s
    usra v<accumulator0>.2d, v<odd3>.2d, #30
    sli v<folded7>.2d, v<accumulator0>.2d, #32
    ushr v<folded8>.2d, v<accumulator0>.2d, #32
    mov x<shift_real>, #-32
    mov x<shift_imag>, #-31
    dup v<shift_right>.2d, x<shift_real>
    ins v<shift_right>.d[1], x<shift_imag>
    mov x<shift_real>, #32
    mov x<shift_imag>, #33
    dup v<shift_left>.2d, x<shift_real>
    ins v<shift_left>.d[1], x<shift_imag>
    movi v<remainder_mask>.2d, #0xffffffff
    mov x<imag_mask>, #0x7fffffff
    ins v<remainder_mask>.d[1], x<imag_mask>
    and v<remainder_pair>.16b, v<folded0>.16b, v<remainder_mask>.16b
    uzp1 v<remainder_pair>.4s, v<remainder_pair>.4s, v<remainder_pair>.4s
    mov x<packed_scale_bits>, #0x1b00000
    movk x<packed_scale_bits>, #0x360, lsl #48
    fmov d<packed_scale>, x<packed_scale_bits>
    umull v<injected_top>.2d, v<remainder_pair>.2s, v<packed_scale>.2s
    ushl v<wide_result0>.2d, v<folded0>.2d, v<shift_right>.2d
    ushl v<upper_word>.2d, v<folded1>.2d, v<shift_left>.2d
    orr v<wide_result0>.16b, v<wide_result0>.16b, v<upper_word>.16b
    ushl v<wide_result1>.2d, v<folded1>.2d, v<shift_right>.2d
    ushl v<upper_word>.2d, v<folded2>.2d, v<shift_left>.2d
    orr v<wide_result1>.16b, v<wide_result1>.16b, v<upper_word>.16b
    ushl v<wide_result2>.2d, v<folded2>.2d, v<shift_right>.2d
    ushl v<upper_word>.2d, v<folded3>.2d, v<shift_left>.2d
    orr v<wide_result2>.16b, v<wide_result2>.16b, v<upper_word>.16b
    ushl v<wide_result3>.2d, v<folded3>.2d, v<shift_right>.2d
    ushl v<upper_word>.2d, v<folded4>.2d, v<shift_left>.2d
    orr v<wide_result3>.16b, v<wide_result3>.16b, v<upper_word>.16b
    ushl v<wide_result4>.2d, v<folded4>.2d, v<shift_right>.2d
    ushl v<upper_word>.2d, v<folded5>.2d, v<shift_left>.2d
    orr v<wide_result4>.16b, v<wide_result4>.16b, v<upper_word>.16b
    ushl v<wide_result5>.2d, v<folded5>.2d, v<shift_right>.2d
    ushl v<upper_word>.2d, v<folded6>.2d, v<shift_left>.2d
    orr v<wide_result5>.16b, v<wide_result5>.16b, v<upper_word>.16b
    ushl v<wide_result6>.2d, v<folded6>.2d, v<shift_right>.2d
    ushl v<upper_word>.2d, v<folded7>.2d, v<shift_left>.2d
    orr v<wide_result6>.16b, v<wide_result6>.16b, v<upper_word>.16b
    ushl v<wide_result7>.2d, v<folded7>.2d, v<shift_right>.2d
    ushl v<upper_word>.2d, v<folded8>.2d, v<shift_left>.2d
    orr v<wide_result7>.16b, v<wide_result7>.16b, v<upper_word>.16b
    add v<wide_result7>.2d, v<wide_result7>.2d, v<injected_top>.2d
    zip1 v<store_first>.2d, v<wide_result0>.2d, v<wide_result1>.2d
    zip1 v<store_second>.2d, v<wide_result2>.2d, v<wide_result3>.2d
    stp q<store_first>, q<store_second>, [x0, #0] // @slothy:writes=[field_buffers]
    zip2 v<store_first>.2d, v<wide_result0>.2d, v<wide_result1>.2d
    zip2 v<store_second>.2d, v<wide_result2>.2d, v<wide_result3>.2d
    stp q<store_first>, q<store_second>, [x0, #64] // @slothy:writes=[field_buffers]
    zip1 v<store_first>.2d, v<wide_result4>.2d, v<wide_result5>.2d
    zip1 v<store_second>.2d, v<wide_result6>.2d, v<wide_result7>.2d
    stp q<store_first>, q<store_second>, [x0, #32] // @slothy:writes=[field_buffers]
    zip2 v<store_first>.2d, v<wide_result4>.2d, v<wide_result5>.2d
    zip2 v<store_second>.2d, v<wide_result6>.2d, v<wide_result7>.2d
    stp q<store_first>, q<store_second>, [x0, #96] // @slothy:writes=[field_buffers]
slothy_zone0_end:

    ldp d14, d15, [sp, #48]
    ldp d12, d13, [sp, #32]
    ldp d10, d11, [sp, #16]
    ldp d8, d9, [sp], #64
    ret
.size fe27t2p500m1_xp2a1_montsqr_ulazy2p_ulazy2p, .-fe27t2p500m1_xp2a1_montsqr_ulazy2p_ulazy2p
.section .note.GNU-stack,"",%progbits
