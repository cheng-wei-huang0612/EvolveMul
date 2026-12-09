// @id: gf_fp2_27t2p500m1_xp2a1_montsqr_ulazy2p_ulazy2p__18
// @tags: fp2, montgomery, square, signed-triangular, ulazy2p-ulazy2p, fmov-pack
// @parent: gf_fp2_27t2p500m1_xp2a1_montsqr_ulazy2p_ulazy2p__15
// @note: Stripe the rows-first native square with the fringe packed square. Use rodata windows, 2 predoubled digit groups, and the fused signed repair.

// x0 = out, x1 = a. Inputs are in [0,2p), outputs are in [0,2p), and R = 2^512.
.text
.p2align 6
.global fe27t2p500m1_xp2a1_montsqr_ulazy2p_ulazy2p
.type fe27t2p500m1_xp2a1_montsqr_ulazy2p_ulazy2p, %function
fe27t2p500m1_xp2a1_montsqr_ulazy2p_ulazy2p:
    stp x19, x20, [sp, #-128]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp d8, d9, [sp, #64]
    stp d10, d11, [sp, #80]
    stp d12, d13, [sp, #96]
    stp d14, d15, [sp, #112]
    adrp x3, .Lmont_controls28
    add x3, x3, :lo12:.Lmont_controls28
    ldp q28, q29, [x3]
    ldp q30, q31, [x3, #32]
slothy_zone0_begin:
    ldr q<window>, [x1, #0] // @slothy:reads=[field_buffers]
    tbl v<pairs>.16b, {v<window>.16b}, v28.16b
    ushl v<pairs>.2d, v<pairs>.2d, v29.2d
    ushl v<digits>.4s, v<pairs>.4s, v30.4s
    ushr v<a0>.4s, v<digits>.4s, #2
    ldr q<window>, [x1, #15] // @slothy:reads=[field_buffers]
    tbl v<pairs>.16b, {v<window>.16b}, v28.16b
    ushl v<pairs>.2d, v<pairs>.2d, v29.2d
    ushl v<digits>.4s, v<pairs>.4s, v30.4s
    ushr v<a1>.4s, v<digits>.4s, #2
    ldr q<window>, [x1, #30] // @slothy:reads=[field_buffers]
    tbl v<pairs>.16b, {v<window>.16b}, v28.16b
    ushl v<pairs>.2d, v<pairs>.2d, v29.2d
    ushl v<digits>.4s, v<pairs>.4s, v30.4s
    ushr v<a2>.4s, v<digits>.4s, #2
    ldr q<window>, [x1, #45] // @slothy:reads=[field_buffers]
    tbl v<pairs>.16b, {v<window>.16b}, v28.16b
    ushl v<pairs>.2d, v<pairs>.2d, v29.2d
    ushl v<digits>.4s, v<pairs>.4s, v30.4s
    ushr v<a3>.4s, v<digits>.4s, #2
    ldr d<a4>, [x1, #56] // @slothy:reads=[field_buffers]
    ushr v<a4>.2d, v<a4>.2d, #32
    ldr q<window>, [x1, #64] // @slothy:reads=[field_buffers]
    tbl v<pairs>.16b, {v<window>.16b}, v28.16b
    ushl v<pairs>.2d, v<pairs>.2d, v29.2d
    ushl v<digits>.4s, v<pairs>.4s, v30.4s
    ushr v<b0>.4s, v<digits>.4s, #2
    ldr q<window>, [x1, #79] // @slothy:reads=[field_buffers]
    tbl v<pairs>.16b, {v<window>.16b}, v28.16b
    ushl v<pairs>.2d, v<pairs>.2d, v29.2d
    ushl v<digits>.4s, v<pairs>.4s, v30.4s
    ushr v<b1>.4s, v<digits>.4s, #2
    ldr q<window>, [x1, #94] // @slothy:reads=[field_buffers]
    tbl v<pairs>.16b, {v<window>.16b}, v28.16b
    ushl v<pairs>.2d, v<pairs>.2d, v29.2d
    ushl v<digits>.4s, v<pairs>.4s, v30.4s
    ushr v<b2>.4s, v<digits>.4s, #2
    ldr q<window>, [x1, #109] // @slothy:reads=[field_buffers]
    tbl v<pairs>.16b, {v<window>.16b}, v28.16b
    ushl v<pairs>.2d, v<pairs>.2d, v29.2d
    ushl v<digits>.4s, v<pairs>.4s, v30.4s
    ushr v<b3>.4s, v<digits>.4s, #2
    ldr d<b4>, [x1, #120] // @slothy:reads=[field_buffers]
    ushr v<b4>.2d, v<b4>.2d, #32
    zip1 v<plane_input0>.4s, v<a0>.4s, v<b0>.4s
    shl v<plane_double0>.4s, v<plane_input0>.4s, #1
    zip2 v<plane_input1>.4s, v<a0>.4s, v<b0>.4s
    shl v<plane_double1>.4s, v<plane_input1>.4s, #1
    zip1 v<plane_input2>.4s, v<a1>.4s, v<b1>.4s
    zip2 v<plane_input3>.4s, v<a1>.4s, v<b1>.4s
    zip1 v<plane_input4>.4s, v<a2>.4s, v<b2>.4s
    zip2 v<plane_input5>.4s, v<a2>.4s, v<b2>.4s
    zip1 v<plane_input6>.4s, v<a3>.4s, v<b3>.4s
    zip2 v<plane_input7>.4s, v<a3>.4s, v<b3>.4s
    zip1 v<plane_input8>.4s, v<a4>.4s, v<b4>.4s
    addp v<plane_sum0>.2d, v<plane_input0>.2d, v<plane_input1>.2d
    shl v<plane_sum_double0>.4s, v<plane_sum0>.4s, #1
    addp v<plane_sum1>.2d, v<plane_input2>.2d, v<plane_input3>.2d
    addp v<plane_sum2>.2d, v<plane_input4>.2d, v<plane_input5>.2d
    addp v<plane_sum3>.2d, v<plane_input6>.2d, v<plane_input7>.2d
    addp v<plane_sum4>.2d, v<plane_input8>.2d, v<plane_input8>.2d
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
    // Triangular digit pair 0.
    umull v<even_plane>.2d, v<plane_input0>.2s, v<plane_input0>.2s
    umull2 v<odd_plane0>.2d, v<plane_input0>.4s, v<plane_input0>.4s
    ext v<mixed_turn>.16b, v<plane_double0>.16b, v<plane_double0>.16b, #8
    umull v<mixed_plane>.2d, v<plane_input0>.2s, v<mixed_turn>.2s
    usra v<mixed_plane>.2d, v<even_plane>.2d, #30
    usra v<odd_plane0>.2d, v<mixed_plane>.2d, #30
    orr v<wide0>.16b, v<even_plane>.16b, v<even_plane>.16b
    sli v<wide0>.2d, v<mixed_plane>.2d, #30
    // Retire square word pair 0 after the off-diagonal row.
    mul x<off_diagonal1>, x<sum_for_square0>, x<sum_for_square1>
    mul x<off_diagonal2>, x<sum_for_square0>, x<sum_for_square2>
    mul x<off_diagonal3>, x<sum_for_square0>, x<sum_for_square3>
    mul x<off_diagonal4>, x<sum_for_square0>, x<sum_for_square4>
    // Triangular digit pair 1.
    umull v<even_plane>.2d, v<plane_input1>.2s, v<plane_double0>.2s
    umull2 v<odd_plane1>.2d, v<plane_input1>.4s, v<plane_double0>.4s
    ext v<mixed_turn>.16b, v<plane_double0>.16b, v<plane_double0>.16b, #8
    umull v<mixed_plane>.2d, v<plane_input1>.2s, v<mixed_turn>.2s
    ext v<mixed_turn>.16b, v<plane_double1>.16b, v<plane_double1>.16b, #8
    umlal v<mixed_plane>.2d, v<plane_input0>.2s, v<mixed_turn>.2s
    add v<even_plane>.2d, v<even_plane>.2d, v<odd_plane0>.2d
    usra v<mixed_plane>.2d, v<even_plane>.2d, #30
    usra v<odd_plane1>.2d, v<mixed_plane>.2d, #30
    sli v<wide0>.2d, v<even_plane>.2d, #60
    ushr v<wide1>.2d, v<even_plane>.2d, #4
    sli v<wide1>.2d, v<mixed_plane>.2d, #26
    mul x<off_diagonal5>, x<sum_for_square0>, x<sum_for_square5>
    mul x<off_diagonal6>, x<sum_for_square0>, x<sum_for_square6>
    mul x<off_diagonal7>, x<sum_for_square0>, x<sum_for_square7>
    umulh x<row_temp>, x<sum_for_square0>, x<sum_for_square1>
    adds x<off_diagonal2>, x<off_diagonal2>, x<row_temp>
    umulh x<row_temp>, x<sum_for_square0>, x<sum_for_square2>
    adcs x<off_diagonal3>, x<off_diagonal3>, x<row_temp>
    umulh x<row_temp>, x<sum_for_square0>, x<sum_for_square3>
    // Triangular digit pair 2.
    umull v<even_plane>.2d, v<plane_input2>.2s, v<plane_double0>.2s
    umlal v<even_plane>.2d, v<plane_input1>.2s, v<plane_input1>.2s
    umull2 v<odd_plane0>.2d, v<plane_input2>.4s, v<plane_double0>.4s
    umlal2 v<odd_plane0>.2d, v<plane_input1>.4s, v<plane_input1>.4s
    umull v<mixed_plane>.2d, v<plane_sum1>.2s, v<plane_sum_double0>.2s
    umlal2 v<mixed_plane>.2d, v<plane_sum0>.4s, v<plane_sum0>.4s
    sub v<mixed_plane>.2d, v<mixed_plane>.2d, v<even_plane>.2d
    sub v<mixed_plane>.2d, v<mixed_plane>.2d, v<odd_plane0>.2d
    add v<even_plane>.2d, v<even_plane>.2d, v<odd_plane1>.2d
    usra v<mixed_plane>.2d, v<even_plane>.2d, #30
    usra v<odd_plane0>.2d, v<mixed_plane>.2d, #30
    sli v<wide1>.2d, v<even_plane>.2d, #56
    ushr v<wide2>.2d, v<even_plane>.2d, #8
    sli v<wide2>.2d, v<mixed_plane>.2d, #22
    adcs x<off_diagonal4>, x<off_diagonal4>, x<row_temp>
    umulh x<row_temp>, x<sum_for_square0>, x<sum_for_square4>
    adcs x<off_diagonal5>, x<off_diagonal5>, x<row_temp>
    umulh x<row_temp>, x<sum_for_square0>, x<sum_for_square5>
    adcs x<off_diagonal6>, x<off_diagonal6>, x<row_temp>
    umulh x<row_temp>, x<sum_for_square0>, x<sum_for_square6>
    adcs x<off_diagonal7>, x<off_diagonal7>, x<row_temp>
    umulh x<off_diagonal8>, x<sum_for_square0>, x<sum_for_square7>
    adc x<off_diagonal8>, x<off_diagonal8>, xzr
    // Triangular digit pair 3.
    umull v<even_plane>.2d, v<plane_input3>.2s, v<plane_double0>.2s
    umlal v<even_plane>.2d, v<plane_input2>.2s, v<plane_double1>.2s
    umull2 v<odd_plane1>.2d, v<plane_input3>.4s, v<plane_double0>.4s
    umlal2 v<odd_plane1>.2d, v<plane_input2>.4s, v<plane_double1>.4s
    ext v<plane_turn>.16b, v<plane_sum_double0>.16b, v<plane_sum_double0>.16b, #8
    umull2 v<mixed_plane>.2d, v<plane_sum1>.4s, v<plane_turn>.4s
    ext v<plane_turn>.16b, v<plane_sum_double0>.16b, v<plane_sum_double0>.16b, #8
    umlal v<mixed_plane>.2d, v<plane_sum1>.2s, v<plane_turn>.2s
    sub v<mixed_plane>.2d, v<mixed_plane>.2d, v<even_plane>.2d
    sub v<mixed_plane>.2d, v<mixed_plane>.2d, v<odd_plane1>.2d
    add v<even_plane>.2d, v<even_plane>.2d, v<odd_plane0>.2d
    usra v<mixed_plane>.2d, v<even_plane>.2d, #30
    usra v<odd_plane1>.2d, v<mixed_plane>.2d, #30
    sli v<wide2>.2d, v<even_plane>.2d, #52
    ushr v<wide3>.2d, v<even_plane>.2d, #12
    sli v<wide3>.2d, v<mixed_plane>.2d, #18
    lsl x<retired1>, x<off_diagonal1>, #1
    mul x<retired0>, x<sum_for_square0>, x<sum_for_square0>
    umulh x<square_high>, x<sum_for_square0>, x<sum_for_square0>
    adds x<retired1>, x<retired1>, x<square_high>
    cset x<diagonal_carry>, cs
    fmov d<native_square0>, x<retired0>
    ins v<native_square0>.d[1], x<retired1>
    // Retire square word pair 1 after the off-diagonal row.
    mul x<row_temp>, x<sum_for_square1>, x<sum_for_square2>
    adds x<off_diagonal3>, x<off_diagonal3>, x<row_temp>
    mul x<row_temp>, x<sum_for_square1>, x<sum_for_square3>
    // Triangular digit pair 4.
    umull v<even_plane>.2d, v<plane_input4>.2s, v<plane_double0>.2s
    umlal v<even_plane>.2d, v<plane_input3>.2s, v<plane_double1>.2s
    umlal v<even_plane>.2d, v<plane_input2>.2s, v<plane_input2>.2s
    umull2 v<odd_plane0>.2d, v<plane_input4>.4s, v<plane_double0>.4s
    umlal2 v<odd_plane0>.2d, v<plane_input3>.4s, v<plane_double1>.4s
    umlal2 v<odd_plane0>.2d, v<plane_input2>.4s, v<plane_input2>.4s
    umull v<mixed_plane>.2d, v<plane_sum2>.2s, v<plane_sum_double0>.2s
    umlal2 v<mixed_plane>.2d, v<plane_sum1>.4s, v<plane_sum_double0>.4s
    umlal v<mixed_plane>.2d, v<plane_sum1>.2s, v<plane_sum1>.2s
    sub v<mixed_plane>.2d, v<mixed_plane>.2d, v<even_plane>.2d
    sub v<mixed_plane>.2d, v<mixed_plane>.2d, v<odd_plane0>.2d
    add v<even_plane>.2d, v<even_plane>.2d, v<odd_plane1>.2d
    usra v<mixed_plane>.2d, v<even_plane>.2d, #30
    usra v<odd_plane0>.2d, v<mixed_plane>.2d, #30
    sli v<wide3>.2d, v<even_plane>.2d, #48
    ushr v<wide4>.2d, v<even_plane>.2d, #16
    sli v<wide4>.2d, v<mixed_plane>.2d, #14
    adcs x<off_diagonal4>, x<off_diagonal4>, x<row_temp>
    mul x<row_temp>, x<sum_for_square1>, x<sum_for_square4>
    adcs x<off_diagonal5>, x<off_diagonal5>, x<row_temp>
    mul x<row_temp>, x<sum_for_square1>, x<sum_for_square5>
    adcs x<off_diagonal6>, x<off_diagonal6>, x<row_temp>
    mul x<row_temp>, x<sum_for_square1>, x<sum_for_square6>
    adcs x<off_diagonal7>, x<off_diagonal7>, x<row_temp>
    mul x<row_temp>, x<sum_for_square1>, x<sum_for_square7>
    adcs x<off_diagonal8>, x<off_diagonal8>, x<row_temp>
    adc x<off_diagonal9>, xzr, xzr
    umulh x<row_temp>, x<sum_for_square1>, x<sum_for_square2>
    // Triangular digit pair 5.
    umull v<even_plane>.2d, v<plane_input5>.2s, v<plane_input0>.2s
    umlal v<even_plane>.2d, v<plane_input4>.2s, v<plane_input1>.2s
    umlal v<even_plane>.2d, v<plane_input3>.2s, v<plane_input2>.2s
    shl v<even_plane>.2d, v<even_plane>.2d, #1
    umull2 v<odd_plane1>.2d, v<plane_input5>.4s, v<plane_input0>.4s
    umlal2 v<odd_plane1>.2d, v<plane_input4>.4s, v<plane_input1>.4s
    umlal2 v<odd_plane1>.2d, v<plane_input3>.4s, v<plane_input2>.4s
    shl v<odd_plane1>.2d, v<odd_plane1>.2d, #1
    ext v<plane_turn>.16b, v<plane_sum0>.16b, v<plane_sum0>.16b, #8
    umull2 v<mixed_plane>.2d, v<plane_sum2>.4s, v<plane_turn>.4s
    ext v<plane_turn>.16b, v<plane_sum0>.16b, v<plane_sum0>.16b, #8
    umlal v<mixed_plane>.2d, v<plane_sum2>.2s, v<plane_turn>.2s
    ext v<plane_turn>.16b, v<plane_sum1>.16b, v<plane_sum1>.16b, #8
    umlal2 v<mixed_plane>.2d, v<plane_sum1>.4s, v<plane_turn>.4s
    shl v<mixed_plane>.2d, v<mixed_plane>.2d, #1
    sub v<mixed_plane>.2d, v<mixed_plane>.2d, v<even_plane>.2d
    sub v<mixed_plane>.2d, v<mixed_plane>.2d, v<odd_plane1>.2d
    add v<even_plane>.2d, v<even_plane>.2d, v<odd_plane0>.2d
    usra v<mixed_plane>.2d, v<even_plane>.2d, #30
    usra v<odd_plane1>.2d, v<mixed_plane>.2d, #30
    sli v<wide4>.2d, v<even_plane>.2d, #44
    ushr v<wide5>.2d, v<even_plane>.2d, #20
    sli v<wide5>.2d, v<mixed_plane>.2d, #10
    adds x<off_diagonal4>, x<off_diagonal4>, x<row_temp>
    umulh x<row_temp>, x<sum_for_square1>, x<sum_for_square3>
    adcs x<off_diagonal5>, x<off_diagonal5>, x<row_temp>
    umulh x<row_temp>, x<sum_for_square1>, x<sum_for_square4>
    adcs x<off_diagonal6>, x<off_diagonal6>, x<row_temp>
    umulh x<row_temp>, x<sum_for_square1>, x<sum_for_square5>
    adcs x<off_diagonal7>, x<off_diagonal7>, x<row_temp>
    umulh x<row_temp>, x<sum_for_square1>, x<sum_for_square6>
    adcs x<off_diagonal8>, x<off_diagonal8>, x<row_temp>
    umulh x<row_temp>, x<sum_for_square1>, x<sum_for_square7>
    adc x<off_diagonal9>, x<off_diagonal9>, x<row_temp>
    extr x<retired0>, x<off_diagonal2>, x<off_diagonal1>, #63
    extr x<retired1>, x<off_diagonal3>, x<off_diagonal2>, #63
    mul x<square_low>, x<sum_for_square1>, x<sum_for_square1>
    umulh x<square_high>, x<sum_for_square1>, x<sum_for_square1>
    // Triangular digit pair 6.
    umull v<even_plane>.2d, v<plane_input6>.2s, v<plane_input0>.2s
    umlal v<even_plane>.2d, v<plane_input5>.2s, v<plane_input1>.2s
    umlal v<even_plane>.2d, v<plane_input4>.2s, v<plane_input2>.2s
    shl v<even_plane>.2d, v<even_plane>.2d, #1
    umlal v<even_plane>.2d, v<plane_input3>.2s, v<plane_input3>.2s
    umull2 v<odd_plane0>.2d, v<plane_input6>.4s, v<plane_input0>.4s
    umlal2 v<odd_plane0>.2d, v<plane_input5>.4s, v<plane_input1>.4s
    umlal2 v<odd_plane0>.2d, v<plane_input4>.4s, v<plane_input2>.4s
    shl v<odd_plane0>.2d, v<odd_plane0>.2d, #1
    umlal2 v<odd_plane0>.2d, v<plane_input3>.4s, v<plane_input3>.4s
    umull v<mixed_plane>.2d, v<plane_sum3>.2s, v<plane_sum0>.2s
    umlal2 v<mixed_plane>.2d, v<plane_sum2>.4s, v<plane_sum0>.4s
    umlal v<mixed_plane>.2d, v<plane_sum2>.2s, v<plane_sum1>.2s
    shl v<mixed_plane>.2d, v<mixed_plane>.2d, #1
    umlal2 v<mixed_plane>.2d, v<plane_sum1>.4s, v<plane_sum1>.4s
    sub v<mixed_plane>.2d, v<mixed_plane>.2d, v<even_plane>.2d
    sub v<mixed_plane>.2d, v<mixed_plane>.2d, v<odd_plane0>.2d
    add v<even_plane>.2d, v<even_plane>.2d, v<odd_plane1>.2d
    usra v<mixed_plane>.2d, v<even_plane>.2d, #30
    usra v<odd_plane0>.2d, v<mixed_plane>.2d, #30
    sli v<wide5>.2d, v<even_plane>.2d, #40
    ushr v<wide6>.2d, v<even_plane>.2d, #24
    sli v<wide6>.2d, v<mixed_plane>.2d, #6
    cmp x<diagonal_carry>, #1
    adcs x<retired0>, x<retired0>, x<square_low>
    adcs x<retired1>, x<retired1>, x<square_high>
    cset x<diagonal_carry>, cs
    fmov d<native_square1>, x<retired0>
    ins v<native_square1>.d[1], x<retired1>
    // Retire square word pair 2 after the off-diagonal row.
    mul x<row_temp>, x<sum_for_square2>, x<sum_for_square3>
    adds x<off_diagonal5>, x<off_diagonal5>, x<row_temp>
    mul x<row_temp>, x<sum_for_square2>, x<sum_for_square4>
    adcs x<off_diagonal6>, x<off_diagonal6>, x<row_temp>
    mul x<row_temp>, x<sum_for_square2>, x<sum_for_square5>
    adcs x<off_diagonal7>, x<off_diagonal7>, x<row_temp>
    mul x<row_temp>, x<sum_for_square2>, x<sum_for_square6>
    // Triangular digit pair 7.
    umull v<even_plane>.2d, v<plane_input7>.2s, v<plane_input0>.2s
    umlal v<even_plane>.2d, v<plane_input6>.2s, v<plane_input1>.2s
    umlal v<even_plane>.2d, v<plane_input5>.2s, v<plane_input2>.2s
    umlal v<even_plane>.2d, v<plane_input4>.2s, v<plane_input3>.2s
    shl v<even_plane>.2d, v<even_plane>.2d, #1
    umull2 v<odd_plane1>.2d, v<plane_input7>.4s, v<plane_input0>.4s
    umlal2 v<odd_plane1>.2d, v<plane_input6>.4s, v<plane_input1>.4s
    umlal2 v<odd_plane1>.2d, v<plane_input5>.4s, v<plane_input2>.4s
    umlal2 v<odd_plane1>.2d, v<plane_input4>.4s, v<plane_input3>.4s
    shl v<odd_plane1>.2d, v<odd_plane1>.2d, #1
    ext v<plane_turn>.16b, v<plane_sum0>.16b, v<plane_sum0>.16b, #8
    umull2 v<mixed_plane>.2d, v<plane_sum3>.4s, v<plane_turn>.4s
    ext v<plane_turn>.16b, v<plane_sum0>.16b, v<plane_sum0>.16b, #8
    umlal v<mixed_plane>.2d, v<plane_sum3>.2s, v<plane_turn>.2s
    ext v<plane_turn>.16b, v<plane_sum1>.16b, v<plane_sum1>.16b, #8
    umlal2 v<mixed_plane>.2d, v<plane_sum2>.4s, v<plane_turn>.4s
    ext v<plane_turn>.16b, v<plane_sum1>.16b, v<plane_sum1>.16b, #8
    umlal v<mixed_plane>.2d, v<plane_sum2>.2s, v<plane_turn>.2s
    shl v<mixed_plane>.2d, v<mixed_plane>.2d, #1
    sub v<mixed_plane>.2d, v<mixed_plane>.2d, v<even_plane>.2d
    sub v<mixed_plane>.2d, v<mixed_plane>.2d, v<odd_plane1>.2d
    add v<even_plane>.2d, v<even_plane>.2d, v<odd_plane0>.2d
    usra v<mixed_plane>.2d, v<even_plane>.2d, #30
    usra v<odd_plane1>.2d, v<mixed_plane>.2d, #30
    sli v<wide6>.2d, v<even_plane>.2d, #36
    ushr v<wide7>.2d, v<even_plane>.2d, #28
    sli v<wide7>.2d, v<mixed_plane>.2d, #2
    adcs x<off_diagonal8>, x<off_diagonal8>, x<row_temp>
    mul x<row_temp>, x<sum_for_square2>, x<sum_for_square7>
    adcs x<off_diagonal9>, x<off_diagonal9>, x<row_temp>
    adc x<off_diagonal10>, xzr, xzr
    umulh x<row_temp>, x<sum_for_square2>, x<sum_for_square3>
    adds x<off_diagonal6>, x<off_diagonal6>, x<row_temp>
    umulh x<row_temp>, x<sum_for_square2>, x<sum_for_square4>
    adcs x<off_diagonal7>, x<off_diagonal7>, x<row_temp>
    umulh x<row_temp>, x<sum_for_square2>, x<sum_for_square5>
    adcs x<off_diagonal8>, x<off_diagonal8>, x<row_temp>
    umulh x<row_temp>, x<sum_for_square2>, x<sum_for_square6>
    adcs x<off_diagonal9>, x<off_diagonal9>, x<row_temp>
    umulh x<row_temp>, x<sum_for_square2>, x<sum_for_square7>
    adc x<off_diagonal10>, x<off_diagonal10>, x<row_temp>
    extr x<retired0>, x<off_diagonal4>, x<off_diagonal3>, #63
    extr x<retired1>, x<off_diagonal5>, x<off_diagonal4>, #63
    mul x<square_low>, x<sum_for_square2>, x<sum_for_square2>
    umulh x<square_high>, x<sum_for_square2>, x<sum_for_square2>
    // Triangular digit pair 8.
    umull v<even_plane>.2d, v<plane_input8>.2s, v<plane_input0>.2s
    umlal v<even_plane>.2d, v<plane_input7>.2s, v<plane_input1>.2s
    umlal v<even_plane>.2d, v<plane_input6>.2s, v<plane_input2>.2s
    umlal v<even_plane>.2d, v<plane_input5>.2s, v<plane_input3>.2s
    shl v<even_plane>.2d, v<even_plane>.2d, #1
    umlal v<even_plane>.2d, v<plane_input4>.2s, v<plane_input4>.2s
    umull2 v<odd_plane0>.2d, v<plane_input7>.4s, v<plane_input1>.4s
    umlal2 v<odd_plane0>.2d, v<plane_input6>.4s, v<plane_input2>.4s
    umlal2 v<odd_plane0>.2d, v<plane_input5>.4s, v<plane_input3>.4s
    shl v<odd_plane0>.2d, v<odd_plane0>.2d, #1
    umlal2 v<odd_plane0>.2d, v<plane_input4>.4s, v<plane_input4>.4s
    umull v<mixed_plane>.2d, v<plane_sum4>.2s, v<plane_sum0>.2s
    umlal2 v<mixed_plane>.2d, v<plane_sum3>.4s, v<plane_sum0>.4s
    umlal v<mixed_plane>.2d, v<plane_sum3>.2s, v<plane_sum1>.2s
    umlal2 v<mixed_plane>.2d, v<plane_sum2>.4s, v<plane_sum1>.4s
    shl v<mixed_plane>.2d, v<mixed_plane>.2d, #1
    umlal v<mixed_plane>.2d, v<plane_sum2>.2s, v<plane_sum2>.2s
    sub v<mixed_plane>.2d, v<mixed_plane>.2d, v<even_plane>.2d
    sub v<mixed_plane>.2d, v<mixed_plane>.2d, v<odd_plane0>.2d
    add v<even_plane>.2d, v<even_plane>.2d, v<odd_plane1>.2d
    usra v<mixed_plane>.2d, v<even_plane>.2d, #30
    usra v<odd_plane0>.2d, v<mixed_plane>.2d, #30
    sli v<wide7>.2d, v<even_plane>.2d, #32
    sli v<wide7>.2d, v<mixed_plane>.2d, #62
    ushr v<wide8>.2d, v<mixed_plane>.2d, #2
    cmp x<diagonal_carry>, #1
    adcs x<retired0>, x<retired0>, x<square_low>
    adcs x<retired1>, x<retired1>, x<square_high>
    cset x<diagonal_carry>, cs
    fmov d<native_square2>, x<retired0>
    ins v<native_square2>.d[1], x<retired1>
    // Retire square word pair 3 after the off-diagonal row.
    mul x<row_temp>, x<sum_for_square3>, x<sum_for_square4>
    adds x<off_diagonal7>, x<off_diagonal7>, x<row_temp>
    mul x<row_temp>, x<sum_for_square3>, x<sum_for_square5>
    adcs x<off_diagonal8>, x<off_diagonal8>, x<row_temp>
    mul x<row_temp>, x<sum_for_square3>, x<sum_for_square6>
    adcs x<off_diagonal9>, x<off_diagonal9>, x<row_temp>
    mul x<row_temp>, x<sum_for_square3>, x<sum_for_square7>
    adcs x<off_diagonal10>, x<off_diagonal10>, x<row_temp>
    adc x<off_diagonal11>, xzr, xzr
    // Triangular digit pair 9.
    umull v<even_plane>.2d, v<plane_input8>.2s, v<plane_input1>.2s
    umlal v<even_plane>.2d, v<plane_input7>.2s, v<plane_input2>.2s
    umlal v<even_plane>.2d, v<plane_input6>.2s, v<plane_input3>.2s
    umlal v<even_plane>.2d, v<plane_input5>.2s, v<plane_input4>.2s
    shl v<even_plane>.2d, v<even_plane>.2d, #1
    umull2 v<odd_plane1>.2d, v<plane_input7>.4s, v<plane_input2>.4s
    umlal2 v<odd_plane1>.2d, v<plane_input6>.4s, v<plane_input3>.4s
    umlal2 v<odd_plane1>.2d, v<plane_input5>.4s, v<plane_input4>.4s
    shl v<odd_plane1>.2d, v<odd_plane1>.2d, #1
    ext v<plane_turn>.16b, v<plane_sum0>.16b, v<plane_sum0>.16b, #8
    umull v<mixed_plane>.2d, v<plane_sum4>.2s, v<plane_turn>.2s
    ext v<plane_turn>.16b, v<plane_sum1>.16b, v<plane_sum1>.16b, #8
    umlal2 v<mixed_plane>.2d, v<plane_sum3>.4s, v<plane_turn>.4s
    ext v<plane_turn>.16b, v<plane_sum1>.16b, v<plane_sum1>.16b, #8
    umlal v<mixed_plane>.2d, v<plane_sum3>.2s, v<plane_turn>.2s
    ext v<plane_turn>.16b, v<plane_sum2>.16b, v<plane_sum2>.16b, #8
    umlal2 v<mixed_plane>.2d, v<plane_sum2>.4s, v<plane_turn>.4s
    shl v<mixed_plane>.2d, v<mixed_plane>.2d, #1
    sub v<mixed_plane>.2d, v<mixed_plane>.2d, v<even_plane>.2d
    sub v<mixed_plane>.2d, v<mixed_plane>.2d, v<odd_plane1>.2d
    add v<even_plane>.2d, v<even_plane>.2d, v<odd_plane0>.2d
    usra v<mixed_plane>.2d, v<even_plane>.2d, #30
    usra v<odd_plane1>.2d, v<mixed_plane>.2d, #30
    sli v<wide8>.2d, v<even_plane>.2d, #28
    sli v<wide8>.2d, v<mixed_plane>.2d, #58
    ushr v<wide9>.2d, v<mixed_plane>.2d, #6
    umulh x<row_temp>, x<sum_for_square3>, x<sum_for_square4>
    adds x<off_diagonal8>, x<off_diagonal8>, x<row_temp>
    umulh x<row_temp>, x<sum_for_square3>, x<sum_for_square5>
    adcs x<off_diagonal9>, x<off_diagonal9>, x<row_temp>
    umulh x<row_temp>, x<sum_for_square3>, x<sum_for_square6>
    adcs x<off_diagonal10>, x<off_diagonal10>, x<row_temp>
    umulh x<row_temp>, x<sum_for_square3>, x<sum_for_square7>
    adc x<off_diagonal11>, x<off_diagonal11>, x<row_temp>
    extr x<retired0>, x<off_diagonal6>, x<off_diagonal5>, #63
    extr x<retired1>, x<off_diagonal7>, x<off_diagonal6>, #63
    mul x<square_low>, x<sum_for_square3>, x<sum_for_square3>
    umulh x<square_high>, x<sum_for_square3>, x<sum_for_square3>
    cmp x<diagonal_carry>, #1
    adcs x<retired0>, x<retired0>, x<square_low>
    adcs x<retired1>, x<retired1>, x<square_high>
    cset x<diagonal_carry>, cs
    // Triangular digit pair 10.
    umull v<even_plane>.2d, v<plane_input8>.2s, v<plane_input2>.2s
    umlal v<even_plane>.2d, v<plane_input7>.2s, v<plane_input3>.2s
    umlal v<even_plane>.2d, v<plane_input6>.2s, v<plane_input4>.2s
    shl v<even_plane>.2d, v<even_plane>.2d, #1
    umlal v<even_plane>.2d, v<plane_input5>.2s, v<plane_input5>.2s
    umull2 v<odd_plane0>.2d, v<plane_input7>.4s, v<plane_input3>.4s
    umlal2 v<odd_plane0>.2d, v<plane_input6>.4s, v<plane_input4>.4s
    shl v<odd_plane0>.2d, v<odd_plane0>.2d, #1
    umlal2 v<odd_plane0>.2d, v<plane_input5>.4s, v<plane_input5>.4s
    umull v<mixed_plane>.2d, v<plane_sum4>.2s, v<plane_sum1>.2s
    umlal2 v<mixed_plane>.2d, v<plane_sum3>.4s, v<plane_sum1>.4s
    umlal v<mixed_plane>.2d, v<plane_sum3>.2s, v<plane_sum2>.2s
    shl v<mixed_plane>.2d, v<mixed_plane>.2d, #1
    umlal2 v<mixed_plane>.2d, v<plane_sum2>.4s, v<plane_sum2>.4s
    sub v<mixed_plane>.2d, v<mixed_plane>.2d, v<even_plane>.2d
    sub v<mixed_plane>.2d, v<mixed_plane>.2d, v<odd_plane0>.2d
    add v<even_plane>.2d, v<even_plane>.2d, v<odd_plane1>.2d
    usra v<mixed_plane>.2d, v<even_plane>.2d, #30
    usra v<odd_plane0>.2d, v<mixed_plane>.2d, #30
    sli v<wide9>.2d, v<even_plane>.2d, #24
    sli v<wide9>.2d, v<mixed_plane>.2d, #54
    ushr v<wide10>.2d, v<mixed_plane>.2d, #10
    fmov d<native_square3>, x<retired0>
    ins v<native_square3>.d[1], x<retired1>
    // Retire square word pair 4 after the off-diagonal row.
    mul x<row_temp>, x<sum_for_square4>, x<sum_for_square5>
    adds x<off_diagonal9>, x<off_diagonal9>, x<row_temp>
    mul x<row_temp>, x<sum_for_square4>, x<sum_for_square6>
    adcs x<off_diagonal10>, x<off_diagonal10>, x<row_temp>
    mul x<row_temp>, x<sum_for_square4>, x<sum_for_square7>
    adcs x<off_diagonal11>, x<off_diagonal11>, x<row_temp>
    adc x<off_diagonal12>, xzr, xzr
    umulh x<row_temp>, x<sum_for_square4>, x<sum_for_square5>
    adds x<off_diagonal10>, x<off_diagonal10>, x<row_temp>
    umulh x<row_temp>, x<sum_for_square4>, x<sum_for_square6>
    adcs x<off_diagonal11>, x<off_diagonal11>, x<row_temp>
    // Triangular digit pair 11.
    umull v<even_plane>.2d, v<plane_input8>.2s, v<plane_input3>.2s
    umlal v<even_plane>.2d, v<plane_input7>.2s, v<plane_input4>.2s
    umlal v<even_plane>.2d, v<plane_input6>.2s, v<plane_input5>.2s
    shl v<even_plane>.2d, v<even_plane>.2d, #1
    umull2 v<odd_plane1>.2d, v<plane_input7>.4s, v<plane_input4>.4s
    umlal2 v<odd_plane1>.2d, v<plane_input6>.4s, v<plane_input5>.4s
    shl v<odd_plane1>.2d, v<odd_plane1>.2d, #1
    ext v<plane_turn>.16b, v<plane_sum1>.16b, v<plane_sum1>.16b, #8
    umull v<mixed_plane>.2d, v<plane_sum4>.2s, v<plane_turn>.2s
    ext v<plane_turn>.16b, v<plane_sum2>.16b, v<plane_sum2>.16b, #8
    umlal2 v<mixed_plane>.2d, v<plane_sum3>.4s, v<plane_turn>.4s
    ext v<plane_turn>.16b, v<plane_sum2>.16b, v<plane_sum2>.16b, #8
    umlal v<mixed_plane>.2d, v<plane_sum3>.2s, v<plane_turn>.2s
    shl v<mixed_plane>.2d, v<mixed_plane>.2d, #1
    sub v<mixed_plane>.2d, v<mixed_plane>.2d, v<even_plane>.2d
    sub v<mixed_plane>.2d, v<mixed_plane>.2d, v<odd_plane1>.2d
    add v<even_plane>.2d, v<even_plane>.2d, v<odd_plane0>.2d
    usra v<mixed_plane>.2d, v<even_plane>.2d, #30
    usra v<odd_plane1>.2d, v<mixed_plane>.2d, #30
    sli v<wide10>.2d, v<even_plane>.2d, #20
    sli v<wide10>.2d, v<mixed_plane>.2d, #50
    ushr v<wide11>.2d, v<mixed_plane>.2d, #14
    umulh x<row_temp>, x<sum_for_square4>, x<sum_for_square7>
    adc x<off_diagonal12>, x<off_diagonal12>, x<row_temp>
    extr x<retired0>, x<off_diagonal8>, x<off_diagonal7>, #63
    extr x<retired1>, x<off_diagonal9>, x<off_diagonal8>, #63
    mul x<square_low>, x<sum_for_square4>, x<sum_for_square4>
    umulh x<square_high>, x<sum_for_square4>, x<sum_for_square4>
    cmp x<diagonal_carry>, #1
    adcs x<retired0>, x<retired0>, x<square_low>
    adcs x<retired1>, x<retired1>, x<square_high>
    cset x<diagonal_carry>, cs
    fmov d<native_square4>, x<retired0>
    ins v<native_square4>.d[1], x<retired1>
    // Retire square word pair 5 after the off-diagonal row.
    mul x<row_temp>, x<sum_for_square5>, x<sum_for_square6>
    // Triangular digit pair 12.
    umull v<even_plane>.2d, v<plane_input8>.2s, v<plane_input4>.2s
    umlal v<even_plane>.2d, v<plane_input7>.2s, v<plane_input5>.2s
    shl v<even_plane>.2d, v<even_plane>.2d, #1
    umlal v<even_plane>.2d, v<plane_input6>.2s, v<plane_input6>.2s
    umull2 v<odd_plane0>.2d, v<plane_input7>.4s, v<plane_input5>.4s
    shl v<odd_plane0>.2d, v<odd_plane0>.2d, #1
    umlal2 v<odd_plane0>.2d, v<plane_input6>.4s, v<plane_input6>.4s
    umull v<mixed_plane>.2d, v<plane_sum4>.2s, v<plane_sum2>.2s
    umlal2 v<mixed_plane>.2d, v<plane_sum3>.4s, v<plane_sum2>.4s
    shl v<mixed_plane>.2d, v<mixed_plane>.2d, #1
    umlal v<mixed_plane>.2d, v<plane_sum3>.2s, v<plane_sum3>.2s
    sub v<mixed_plane>.2d, v<mixed_plane>.2d, v<even_plane>.2d
    sub v<mixed_plane>.2d, v<mixed_plane>.2d, v<odd_plane0>.2d
    add v<even_plane>.2d, v<even_plane>.2d, v<odd_plane1>.2d
    usra v<mixed_plane>.2d, v<even_plane>.2d, #30
    usra v<odd_plane0>.2d, v<mixed_plane>.2d, #30
    sli v<wide11>.2d, v<even_plane>.2d, #16
    sli v<wide11>.2d, v<mixed_plane>.2d, #46
    ushr v<wide12>.2d, v<mixed_plane>.2d, #18
    adds x<off_diagonal11>, x<off_diagonal11>, x<row_temp>
    mul x<row_temp>, x<sum_for_square5>, x<sum_for_square7>
    adcs x<off_diagonal12>, x<off_diagonal12>, x<row_temp>
    adc x<off_diagonal13>, xzr, xzr
    umulh x<row_temp>, x<sum_for_square5>, x<sum_for_square6>
    adds x<off_diagonal12>, x<off_diagonal12>, x<row_temp>
    umulh x<row_temp>, x<sum_for_square5>, x<sum_for_square7>
    adc x<off_diagonal13>, x<off_diagonal13>, x<row_temp>
    extr x<retired0>, x<off_diagonal10>, x<off_diagonal9>, #63
    extr x<retired1>, x<off_diagonal11>, x<off_diagonal10>, #63
    mul x<square_low>, x<sum_for_square5>, x<sum_for_square5>
    umulh x<square_high>, x<sum_for_square5>, x<sum_for_square5>
    cmp x<diagonal_carry>, #1
    // Triangular digit pair 13.
    umull v<even_plane>.2d, v<plane_input8>.2s, v<plane_input5>.2s
    umlal v<even_plane>.2d, v<plane_input7>.2s, v<plane_input6>.2s
    shl v<even_plane>.2d, v<even_plane>.2d, #1
    umull2 v<odd_plane1>.2d, v<plane_input7>.4s, v<plane_input6>.4s
    shl v<odd_plane1>.2d, v<odd_plane1>.2d, #1
    ext v<plane_turn>.16b, v<plane_sum2>.16b, v<plane_sum2>.16b, #8
    umull v<mixed_plane>.2d, v<plane_sum4>.2s, v<plane_turn>.2s
    ext v<plane_turn>.16b, v<plane_sum3>.16b, v<plane_sum3>.16b, #8
    umlal2 v<mixed_plane>.2d, v<plane_sum3>.4s, v<plane_turn>.4s
    shl v<mixed_plane>.2d, v<mixed_plane>.2d, #1
    sub v<mixed_plane>.2d, v<mixed_plane>.2d, v<even_plane>.2d
    sub v<mixed_plane>.2d, v<mixed_plane>.2d, v<odd_plane1>.2d
    add v<even_plane>.2d, v<even_plane>.2d, v<odd_plane0>.2d
    usra v<mixed_plane>.2d, v<even_plane>.2d, #30
    usra v<odd_plane1>.2d, v<mixed_plane>.2d, #30
    sli v<wide12>.2d, v<even_plane>.2d, #12
    sli v<wide12>.2d, v<mixed_plane>.2d, #42
    ushr v<wide13>.2d, v<mixed_plane>.2d, #22
    adcs x<retired0>, x<retired0>, x<square_low>
    adcs x<retired1>, x<retired1>, x<square_high>
    cset x<diagonal_carry>, cs
    fmov d<native_square5>, x<retired0>
    ins v<native_square5>.d[1], x<retired1>
    // Retire square word pair 6 after the off-diagonal row.
    mul x<row_temp>, x<sum_for_square6>, x<sum_for_square7>
    adds x<off_diagonal13>, x<off_diagonal13>, x<row_temp>
    adc x<off_diagonal14>, xzr, xzr
    umulh x<row_temp>, x<sum_for_square6>, x<sum_for_square7>
    adds x<off_diagonal14>, x<off_diagonal14>, x<row_temp>
    // Triangular digit pair 14.
    umull v<even_plane>.2d, v<plane_input8>.2s, v<plane_input6>.2s
    shl v<even_plane>.2d, v<even_plane>.2d, #1
    umlal v<even_plane>.2d, v<plane_input7>.2s, v<plane_input7>.2s
    umull2 v<odd_plane0>.2d, v<plane_input7>.4s, v<plane_input7>.4s
    ext v<mixed_turn>.16b, v<plane_input6>.16b, v<plane_input6>.16b, #8
    umull v<mixed_plane>.2d, v<plane_input8>.2s, v<mixed_turn>.2s
    ext v<mixed_turn>.16b, v<plane_input7>.16b, v<plane_input7>.16b, #8
    umlal v<mixed_plane>.2d, v<plane_input7>.2s, v<mixed_turn>.2s
    shl v<mixed_plane>.2d, v<mixed_plane>.2d, #1
    add v<even_plane>.2d, v<even_plane>.2d, v<odd_plane1>.2d
    usra v<mixed_plane>.2d, v<even_plane>.2d, #30
    usra v<odd_plane0>.2d, v<mixed_plane>.2d, #30
    sli v<wide13>.2d, v<even_plane>.2d, #8
    sli v<wide13>.2d, v<mixed_plane>.2d, #38
    ushr v<wide14>.2d, v<mixed_plane>.2d, #26
    extr x<retired0>, x<off_diagonal12>, x<off_diagonal11>, #63
    extr x<retired1>, x<off_diagonal13>, x<off_diagonal12>, #63
    mul x<square_low>, x<sum_for_square6>, x<sum_for_square6>
    umulh x<square_high>, x<sum_for_square6>, x<sum_for_square6>
    cmp x<diagonal_carry>, #1
    adcs x<retired0>, x<retired0>, x<square_low>
    adcs x<retired1>, x<retired1>, x<square_high>
    cset x<diagonal_carry>, cs
    fmov d<native_square6>, x<retired0>
    ins v<native_square6>.d[1], x<retired1>
    // Triangular digit pair 15.
    umull v<even_plane>.2d, v<plane_input8>.2s, v<plane_input7>.2s
    shl v<even_plane>.2d, v<even_plane>.2d, #1
    ext v<mixed_turn>.16b, v<plane_input7>.16b, v<plane_input7>.16b, #8
    umull v<mixed_plane>.2d, v<plane_input8>.2s, v<mixed_turn>.2s
    shl v<mixed_plane>.2d, v<mixed_plane>.2d, #1
    add v<even_plane>.2d, v<even_plane>.2d, v<odd_plane0>.2d
    usra v<mixed_plane>.2d, v<even_plane>.2d, #30
    ushr v<odd_plane1>.2d, v<mixed_plane>.2d, #30
    sli v<wide14>.2d, v<even_plane>.2d, #4
    sli v<wide14>.2d, v<mixed_plane>.2d, #34
    // Retire square word pair 7 after the off-diagonal row.
    extr x<retired0>, x<off_diagonal14>, x<off_diagonal13>, #63
    lsr x<retired1>, x<off_diagonal14>, #63
    mul x<square_low>, x<sum_for_square7>, x<sum_for_square7>
    umulh x<square_high>, x<sum_for_square7>, x<sum_for_square7>
    cmp x<diagonal_carry>, #1
    adcs x<retired0>, x<retired0>, x<square_low>
    // Triangular digit pair 16.
    umull v<even_plane>.2d, v<plane_input8>.2s, v<plane_input8>.2s
    add v<even_plane>.2d, v<even_plane>.2d, v<odd_plane1>.2d
    orr v<wide15>.16b, v<even_plane>.16b, v<even_plane>.16b
    adc x<retired1>, x<retired1>, x<square_high>
    fmov d<native_square7>, x<retired0>
    ins v<native_square7>.d[1], x<retired1>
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
    sbfx x<sign_correction>, x<product15>, #63, #1
    adds x<product8>, x<product8>, x<sign_correction>
    adcs x<product9>, x<product9>, x<sign_correction>
    adcs x<product10>, x<product10>, x<sign_correction>
    adcs x<product11>, x<product11>, x<sign_correction>
    adcs x<product12>, x<product12>, x<sign_correction>
    adcs x<product13>, x<product13>, x<sign_correction>
    adcs x<product14>, x<product14>, x<sign_correction>
    adc x<product15>, x<product15>, x<sign_correction>
    msub x<product15>, x<sign_correction>, x<modulus_top_plus_one>, x<product15>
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

    ldp d14, d15, [sp, #112]
    ldp d12, d13, [sp, #96]
    ldp d10, d11, [sp, #80]
    ldp d8, d9, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #128
    ret
.size fe27t2p500m1_xp2a1_montsqr_ulazy2p_ulazy2p, .-fe27t2p500m1_xp2a1_montsqr_ulazy2p_ulazy2p
.section .rodata
.p2align 6
.Lmont_controls28:
.quad 0x0706050403020100, 0x0e0d0c0b0a090807
.quad 0x0000000000000002, 0xfffffffffffffffe
.quad 0x0000000200000000, 0x0000000200000000
.quad 0x0000000000000000, 0x0000000000000000

.section .note.GNU-stack,"",%progbits
