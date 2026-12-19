// @id: gf_fp2_3t2p324m1_xp2a1_montsqr_ulazy2p_ulazy2p__17
// @tags: fp2, montgomery, square, radix28, paired-signed-diagonal, word-cios, ulazy2p-ulazy2p, fmov-pack
// @parent: gf_fp2_3t2p324m1_xp2a1_montsqr_ulazy2p_ulazy2p__7
// @note: Subtract the diagonal squares before the signed SIMD carry passes, banking two finished low-lane words per vector. Compute the imaginary coefficient with a scalar CIOS cross product beside the SIMD real product. Cache 6 groups of doubled square digits and table-pack the inputs.

// x0 = out, x1 = a. Inputs are in [0,2p), outputs are in [0,2p), and R = 2^384.
.text
.p2align 6
.global fe3t2p324m1_xp2a1_montsqr_ulazy2p_ulazy2p
.type fe3t2p324m1_xp2a1_montsqr_ulazy2p_ulazy2p, %function
fe3t2p324m1_xp2a1_montsqr_ulazy2p_ulazy2p:
    stp x19, x20, [sp, #-96]!
    stp x21, x22, [sp, #16]
    stp d8, d9, [sp, #32]
    stp d10, d11, [sp, #48]
    stp d12, d13, [sp, #64]
    stp d14, d15, [sp, #80]
    adrp x3, .Lmont_controls28
    add x3, x3, :lo12:.Lmont_controls28
    ldp q28, q29, [x3]
    ldp q30, q31, [x3, #32]
slothy_zone0_begin:
    ldr q<window>, [x1, #0] // @slothy:reads=[field_buffers]
    tbl v<digit>.16b, {v<window>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<a0>.16b, v<digit>.16b, v30.16b
    ldr q<window>, [x1, #14] // @slothy:reads=[field_buffers]
    tbl v<digit>.16b, {v<window>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<a1>.16b, v<digit>.16b, v30.16b
    ldr q<window>, [x1, #28] // @slothy:reads=[field_buffers]
    tbl v<digit>.16b, {v<window>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<a2>.16b, v<digit>.16b, v30.16b
    ldr q<window>, [x1, #48] // @slothy:reads=[field_buffers]
    tbl v<digit>.16b, {v<window>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<b0>.16b, v<digit>.16b, v30.16b
    ldr q<window>, [x1, #62] // @slothy:reads=[field_buffers]
    tbl v<digit>.16b, {v<window>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<b1>.16b, v<digit>.16b, v30.16b
    ldr q<window>, [x1, #76] // @slothy:reads=[field_buffers]
    tbl v<digit>.16b, {v<window>.16b}, v28.16b
    ushl v<digit>.4s, v<digit>.4s, v29.4s
    and v<b2>.16b, v<digit>.16b, v30.16b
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
    ldp x<original_a0>, x<original_a1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<original_a2>, x<original_a3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<original_a4>, x<original_a5>, [x1, #32] // @slothy:reads=[field_buffers]
    lsl x<shifted_input0>, x<original_a0>, #1
    fmov d<twice0>, x<shifted_input0>
    extr x<shifted_input1>, x<original_a1>, x<original_a0>, #63
    ins v<twice0>.d[1], x<shifted_input1>
    extr x<shifted_input0>, x<original_a2>, x<original_a1>, #63
    fmov d<twice1>, x<shifted_input0>
    extr x<shifted_input1>, x<original_a3>, x<original_a2>, #63
    ins v<twice1>.d[1], x<shifted_input1>
    extr x<shifted_input0>, x<original_a4>, x<original_a3>, #63
    fmov d<twice2>, x<shifted_input0>
    extr x<shifted_input1>, x<original_a5>, x<original_a4>, #63
    ins v<twice2>.d[1], x<shifted_input1>
    ldp x<original_b0>, x<original_b1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<original_b2>, x<original_b3>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<original_b4>, x<original_b5>, [x1, #80] // @slothy:reads=[field_buffers]
    mov x2, #0x30
    // SIMD signed real column 0.
    umull v<accumulator0>.2d, v<left0>.2s, v<left0>.2s
    ext v<cross_lane>.16b, v<accumulator0>.16b, v<accumulator0>.16b, #8
    sub v<delta0>.2d, v<accumulator0>.2d, v<cross_lane>.2d
    orr v<partial0>.16b, v<delta0>.16b, v<delta0>.16b
    // SIMD signed real column 1.
    ext v<square_swap>.16b, v<double0>.16b, v<double0>.16b, #8
    umull2 v<accumulator1>.2d, v<left0>.4s, v<square_swap>.4s
    ext v<cross_lane>.16b, v<accumulator1>.16b, v<accumulator1>.16b, #8
    sub v<delta1>.2d, v<accumulator1>.2d, v<cross_lane>.2d
    ssra v<delta1>.2d, v<delta0>.2d, #28
    sli v<partial0>.2d, v<delta1>.2d, #28
    // SIMD signed real column 2.
    umull v<accumulator0>.2d, v<left1>.2s, v<double0>.2s
    umlal2 v<accumulator0>.2d, v<left0>.4s, v<left0>.4s
    ext v<cross_lane>.16b, v<accumulator0>.16b, v<accumulator0>.16b, #8
    sub v<delta0>.2d, v<accumulator0>.2d, v<cross_lane>.2d
    ssra v<delta0>.2d, v<delta1>.2d, #28
    sli v<partial0>.2d, v<delta0>.2d, #56
    orr v<real_stream0>.16b, v<partial0>.16b, v<partial0>.16b
    sshr v<partial1>.2d, v<delta0>.2d, #8
    // Stream limb 0 and apply a one-word REDC step.
    umov x<row_scalar>, v<twice0>.d[0]
    mul x<acc0>, x<original_b0>, x<row_scalar>
    mul x<acc1>, x<original_b1>, x<row_scalar>
    mul x<acc2>, x<original_b2>, x<row_scalar>
    mul x<acc3>, x<original_b3>, x<row_scalar>
    mul x<acc4>, x<original_b4>, x<row_scalar>
    mul x<acc5>, x<original_b5>, x<row_scalar>
    umulh x<row_term>, x<original_b0>, x<row_scalar>
    adds x<acc1>, x<acc1>, x<row_term>
    umulh x<row_term>, x<original_b1>, x<row_scalar>
    adcs x<acc2>, x<acc2>, x<row_term>
    umulh x<row_term>, x<original_b2>, x<row_scalar>
    adcs x<acc3>, x<acc3>, x<row_term>
    umulh x<row_term>, x<original_b3>, x<row_scalar>
    adcs x<acc4>, x<acc4>, x<row_term>
    umulh x<row_term>, x<original_b4>, x<row_scalar>
    adcs x<acc5>, x<acc5>, x<row_term>
    umulh x<acc6>, x<original_b5>, x<row_scalar>
    adc x<acc6>, x<acc6>, xzr
    mul x<row_scalar>, x<acc0>, x2
    umulh x<row_term>, x<acc0>, x2
    adds x<acc5>, x<acc5>, x<row_scalar>
    adc x<acc6>, x<acc6>, x<row_term>
    // SIMD signed real column 3.
    ext v<square_swap>.16b, v<double0>.16b, v<double0>.16b, #8
    umull2 v<accumulator1>.2d, v<left1>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left1>.2s, v<square_swap>.2s
    ext v<cross_lane>.16b, v<accumulator1>.16b, v<accumulator1>.16b, #8
    sub v<delta1>.2d, v<accumulator1>.2d, v<cross_lane>.2d
    ssra v<delta1>.2d, v<delta0>.2d, #28
    sli v<partial1>.2d, v<delta1>.2d, #20
    // SIMD signed real column 4.
    umull v<accumulator0>.2d, v<left2>.2s, v<double0>.2s
    umlal2 v<accumulator0>.2d, v<left1>.4s, v<double0>.4s
    umlal v<accumulator0>.2d, v<left1>.2s, v<left1>.2s
    ext v<cross_lane>.16b, v<accumulator0>.16b, v<accumulator0>.16b, #8
    sub v<delta0>.2d, v<accumulator0>.2d, v<cross_lane>.2d
    ssra v<delta0>.2d, v<delta1>.2d, #28
    sli v<partial1>.2d, v<delta0>.2d, #48
    zip1 v<real_stream0>.2d, v<real_stream0>.2d, v<partial1>.2d
    sshr v<partial0>.2d, v<delta0>.2d, #16
    // SIMD signed real column 5.
    ext v<square_swap>.16b, v<double0>.16b, v<double0>.16b, #8
    umull2 v<accumulator1>.2d, v<left2>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left2>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<double1>.16b, v<double1>.16b, #8
    umlal2 v<accumulator1>.2d, v<left1>.4s, v<square_swap>.4s
    ext v<cross_lane>.16b, v<accumulator1>.16b, v<accumulator1>.16b, #8
    sub v<delta1>.2d, v<accumulator1>.2d, v<cross_lane>.2d
    ssra v<delta1>.2d, v<delta0>.2d, #28
    sli v<partial0>.2d, v<delta1>.2d, #12
    // SIMD signed real column 6.
    umull v<accumulator0>.2d, v<left3>.2s, v<double0>.2s
    umlal2 v<accumulator0>.2d, v<left2>.4s, v<double0>.4s
    umlal v<accumulator0>.2d, v<left2>.2s, v<double1>.2s
    umlal2 v<accumulator0>.2d, v<left1>.4s, v<left1>.4s
    ext v<cross_lane>.16b, v<accumulator0>.16b, v<accumulator0>.16b, #8
    sub v<delta0>.2d, v<accumulator0>.2d, v<cross_lane>.2d
    ssra v<delta0>.2d, v<delta1>.2d, #28
    sli v<partial0>.2d, v<delta0>.2d, #40
    orr v<real_stream1>.16b, v<partial0>.16b, v<partial0>.16b
    sshr v<partial1>.2d, v<delta0>.2d, #24
    // Stream limb 1 and apply a one-word REDC step.
    umov x<row_scalar>, v<twice0>.d[1]
    mul x<row_term>, x<original_b0>, x<row_scalar>
    adds x<acc1>, x<acc1>, x<row_term>
    mul x<row_term>, x<original_b1>, x<row_scalar>
    adcs x<acc2>, x<acc2>, x<row_term>
    mul x<row_term>, x<original_b2>, x<row_scalar>
    adcs x<acc3>, x<acc3>, x<row_term>
    mul x<row_term>, x<original_b3>, x<row_scalar>
    adcs x<acc4>, x<acc4>, x<row_term>
    mul x<row_term>, x<original_b4>, x<row_scalar>
    adcs x<acc5>, x<acc5>, x<row_term>
    mul x<row_term>, x<original_b5>, x<row_scalar>
    adcs x<acc6>, x<acc6>, x<row_term>
    adc x<acc0>, xzr, xzr
    umulh x<row_term>, x<original_b0>, x<row_scalar>
    adds x<acc2>, x<acc2>, x<row_term>
    umulh x<row_term>, x<original_b1>, x<row_scalar>
    adcs x<acc3>, x<acc3>, x<row_term>
    umulh x<row_term>, x<original_b2>, x<row_scalar>
    adcs x<acc4>, x<acc4>, x<row_term>
    umulh x<row_term>, x<original_b3>, x<row_scalar>
    adcs x<acc5>, x<acc5>, x<row_term>
    umulh x<row_term>, x<original_b4>, x<row_scalar>
    adcs x<acc6>, x<acc6>, x<row_term>
    umulh x<row_term>, x<original_b5>, x<row_scalar>
    adc x<acc0>, x<acc0>, x<row_term>
    mul x<row_scalar>, x<acc1>, x2
    umulh x<row_term>, x<acc1>, x2
    adds x<acc6>, x<acc6>, x<row_scalar>
    adc x<acc0>, x<acc0>, x<row_term>
    // SIMD signed real column 7.
    ext v<square_swap>.16b, v<double0>.16b, v<double0>.16b, #8
    umull2 v<accumulator1>.2d, v<left3>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left3>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<double1>.16b, v<double1>.16b, #8
    umlal2 v<accumulator1>.2d, v<left2>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left2>.2s, v<square_swap>.2s
    ext v<cross_lane>.16b, v<accumulator1>.16b, v<accumulator1>.16b, #8
    sub v<delta1>.2d, v<accumulator1>.2d, v<cross_lane>.2d
    ssra v<delta1>.2d, v<delta0>.2d, #28
    sli v<partial1>.2d, v<delta1>.2d, #4
    // SIMD signed real column 8.
    umull v<accumulator0>.2d, v<left4>.2s, v<double0>.2s
    umlal2 v<accumulator0>.2d, v<left3>.4s, v<double0>.4s
    umlal v<accumulator0>.2d, v<left3>.2s, v<double1>.2s
    umlal2 v<accumulator0>.2d, v<left2>.4s, v<double1>.4s
    umlal v<accumulator0>.2d, v<left2>.2s, v<left2>.2s
    ext v<cross_lane>.16b, v<accumulator0>.16b, v<accumulator0>.16b, #8
    sub v<delta0>.2d, v<accumulator0>.2d, v<cross_lane>.2d
    ssra v<delta0>.2d, v<delta1>.2d, #28
    sli v<partial1>.2d, v<delta0>.2d, #32
    // SIMD signed real column 9.
    ext v<square_swap>.16b, v<double0>.16b, v<double0>.16b, #8
    umull2 v<accumulator1>.2d, v<left4>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left4>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<double1>.16b, v<double1>.16b, #8
    umlal2 v<accumulator1>.2d, v<left3>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left3>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<double2>.16b, v<double2>.16b, #8
    umlal2 v<accumulator1>.2d, v<left2>.4s, v<square_swap>.4s
    ext v<cross_lane>.16b, v<accumulator1>.16b, v<accumulator1>.16b, #8
    sub v<delta1>.2d, v<accumulator1>.2d, v<cross_lane>.2d
    ssra v<delta1>.2d, v<delta0>.2d, #28
    sli v<partial1>.2d, v<delta1>.2d, #60
    zip1 v<real_stream1>.2d, v<real_stream1>.2d, v<partial1>.2d
    sshr v<partial0>.2d, v<delta1>.2d, #4
    // SIMD signed real column 10.
    umull v<accumulator0>.2d, v<left5>.2s, v<double0>.2s
    umlal2 v<accumulator0>.2d, v<left4>.4s, v<double0>.4s
    umlal v<accumulator0>.2d, v<left4>.2s, v<double1>.2s
    umlal2 v<accumulator0>.2d, v<left3>.4s, v<double1>.4s
    umlal v<accumulator0>.2d, v<left3>.2s, v<double2>.2s
    umlal2 v<accumulator0>.2d, v<left2>.4s, v<left2>.4s
    ext v<cross_lane>.16b, v<accumulator0>.16b, v<accumulator0>.16b, #8
    sub v<delta0>.2d, v<accumulator0>.2d, v<cross_lane>.2d
    ssra v<delta0>.2d, v<delta1>.2d, #28
    sli v<partial0>.2d, v<delta0>.2d, #24
    // Stream limb 2 and apply a one-word REDC step.
    umov x<row_scalar>, v<twice1>.d[0]
    mul x<row_term>, x<original_b0>, x<row_scalar>
    adds x<acc2>, x<acc2>, x<row_term>
    mul x<row_term>, x<original_b1>, x<row_scalar>
    adcs x<acc3>, x<acc3>, x<row_term>
    mul x<row_term>, x<original_b2>, x<row_scalar>
    adcs x<acc4>, x<acc4>, x<row_term>
    mul x<row_term>, x<original_b3>, x<row_scalar>
    adcs x<acc5>, x<acc5>, x<row_term>
    mul x<row_term>, x<original_b4>, x<row_scalar>
    adcs x<acc6>, x<acc6>, x<row_term>
    mul x<row_term>, x<original_b5>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    adc x<acc1>, xzr, xzr
    umulh x<row_term>, x<original_b0>, x<row_scalar>
    adds x<acc3>, x<acc3>, x<row_term>
    umulh x<row_term>, x<original_b1>, x<row_scalar>
    adcs x<acc4>, x<acc4>, x<row_term>
    umulh x<row_term>, x<original_b2>, x<row_scalar>
    adcs x<acc5>, x<acc5>, x<row_term>
    umulh x<row_term>, x<original_b3>, x<row_scalar>
    adcs x<acc6>, x<acc6>, x<row_term>
    umulh x<row_term>, x<original_b4>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    umulh x<row_term>, x<original_b5>, x<row_scalar>
    adc x<acc1>, x<acc1>, x<row_term>
    mul x<row_scalar>, x<acc2>, x2
    umulh x<row_term>, x<acc2>, x2
    adds x<acc0>, x<acc0>, x<row_scalar>
    adc x<acc1>, x<acc1>, x<row_term>
    // SIMD signed real column 11.
    ext v<square_swap>.16b, v<double0>.16b, v<double0>.16b, #8
    umull2 v<accumulator1>.2d, v<left5>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left5>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<double1>.16b, v<double1>.16b, #8
    umlal2 v<accumulator1>.2d, v<left4>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left4>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<double2>.16b, v<double2>.16b, #8
    umlal2 v<accumulator1>.2d, v<left3>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left3>.2s, v<square_swap>.2s
    ext v<cross_lane>.16b, v<accumulator1>.16b, v<accumulator1>.16b, #8
    sub v<delta1>.2d, v<accumulator1>.2d, v<cross_lane>.2d
    ssra v<delta1>.2d, v<delta0>.2d, #28
    sli v<partial0>.2d, v<delta1>.2d, #52
    orr v<real_stream2>.16b, v<partial0>.16b, v<partial0>.16b
    sshr v<partial1>.2d, v<delta1>.2d, #12
    // SIMD signed real column 12.
    umull2 v<accumulator0>.2d, v<left5>.4s, v<double0>.4s
    umlal v<accumulator0>.2d, v<left5>.2s, v<double1>.2s
    umlal2 v<accumulator0>.2d, v<left4>.4s, v<double1>.4s
    umlal v<accumulator0>.2d, v<left4>.2s, v<double2>.2s
    umlal2 v<accumulator0>.2d, v<left3>.4s, v<double2>.4s
    umlal v<accumulator0>.2d, v<left3>.2s, v<left3>.2s
    ext v<cross_lane>.16b, v<accumulator0>.16b, v<accumulator0>.16b, #8
    sub v<delta0>.2d, v<accumulator0>.2d, v<cross_lane>.2d
    ssra v<delta0>.2d, v<delta1>.2d, #28
    sli v<partial1>.2d, v<delta0>.2d, #16
    // SIMD signed real column 13.
    ext v<square_swap>.16b, v<double1>.16b, v<double1>.16b, #8
    umull2 v<accumulator1>.2d, v<left5>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left5>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<double2>.16b, v<double2>.16b, #8
    umlal2 v<accumulator1>.2d, v<left4>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left4>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<double3>.16b, v<double3>.16b, #8
    umlal2 v<accumulator1>.2d, v<left3>.4s, v<square_swap>.4s
    ext v<cross_lane>.16b, v<accumulator1>.16b, v<accumulator1>.16b, #8
    sub v<delta1>.2d, v<accumulator1>.2d, v<cross_lane>.2d
    ssra v<delta1>.2d, v<delta0>.2d, #28
    sli v<partial1>.2d, v<delta1>.2d, #44
    zip1 v<real_stream2>.2d, v<real_stream2>.2d, v<partial1>.2d
    sshr v<partial0>.2d, v<delta1>.2d, #20
    // SIMD signed real column 14.
    umull2 v<accumulator0>.2d, v<left5>.4s, v<double1>.4s
    umlal v<accumulator0>.2d, v<left5>.2s, v<double2>.2s
    umlal2 v<accumulator0>.2d, v<left4>.4s, v<double2>.4s
    umlal v<accumulator0>.2d, v<left4>.2s, v<double3>.2s
    umlal2 v<accumulator0>.2d, v<left3>.4s, v<left3>.4s
    ext v<cross_lane>.16b, v<accumulator0>.16b, v<accumulator0>.16b, #8
    sub v<delta0>.2d, v<accumulator0>.2d, v<cross_lane>.2d
    ssra v<delta0>.2d, v<delta1>.2d, #28
    sli v<partial0>.2d, v<delta0>.2d, #8
    // Stream limb 3 and apply a one-word REDC step.
    umov x<row_scalar>, v<twice1>.d[1]
    mul x<row_term>, x<original_b0>, x<row_scalar>
    adds x<acc3>, x<acc3>, x<row_term>
    mul x<row_term>, x<original_b1>, x<row_scalar>
    adcs x<acc4>, x<acc4>, x<row_term>
    mul x<row_term>, x<original_b2>, x<row_scalar>
    adcs x<acc5>, x<acc5>, x<row_term>
    mul x<row_term>, x<original_b3>, x<row_scalar>
    adcs x<acc6>, x<acc6>, x<row_term>
    mul x<row_term>, x<original_b4>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    mul x<row_term>, x<original_b5>, x<row_scalar>
    adcs x<acc1>, x<acc1>, x<row_term>
    adc x<acc2>, xzr, xzr
    umulh x<row_term>, x<original_b0>, x<row_scalar>
    adds x<acc4>, x<acc4>, x<row_term>
    umulh x<row_term>, x<original_b1>, x<row_scalar>
    adcs x<acc5>, x<acc5>, x<row_term>
    umulh x<row_term>, x<original_b2>, x<row_scalar>
    adcs x<acc6>, x<acc6>, x<row_term>
    umulh x<row_term>, x<original_b3>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    umulh x<row_term>, x<original_b4>, x<row_scalar>
    adcs x<acc1>, x<acc1>, x<row_term>
    umulh x<row_term>, x<original_b5>, x<row_scalar>
    adc x<acc2>, x<acc2>, x<row_term>
    mul x<row_scalar>, x<acc3>, x2
    umulh x<row_term>, x<acc3>, x2
    adds x<acc1>, x<acc1>, x<row_scalar>
    adc x<acc2>, x<acc2>, x<row_term>
    // SIMD signed real column 15.
    ext v<square_swap>.16b, v<double2>.16b, v<double2>.16b, #8
    umull2 v<accumulator1>.2d, v<left5>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left5>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<double3>.16b, v<double3>.16b, #8
    umlal2 v<accumulator1>.2d, v<left4>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left4>.2s, v<square_swap>.2s
    ext v<cross_lane>.16b, v<accumulator1>.16b, v<accumulator1>.16b, #8
    sub v<delta1>.2d, v<accumulator1>.2d, v<cross_lane>.2d
    ssra v<delta1>.2d, v<delta0>.2d, #28
    sli v<partial0>.2d, v<delta1>.2d, #36
    orr v<real_stream3>.16b, v<partial0>.16b, v<partial0>.16b
    // SIMD signed real column 16.
    umull2 v<accumulator0>.2d, v<left5>.4s, v<double2>.4s
    umlal v<accumulator0>.2d, v<left5>.2s, v<double3>.2s
    umlal2 v<accumulator0>.2d, v<left4>.4s, v<double3>.4s
    umlal v<accumulator0>.2d, v<left4>.2s, v<left4>.2s
    ext v<cross_lane>.16b, v<accumulator0>.16b, v<accumulator0>.16b, #8
    sub v<delta0>.2d, v<accumulator0>.2d, v<cross_lane>.2d
    ssra v<delta0>.2d, v<delta1>.2d, #28
    orr v<partial1>.16b, v<delta0>.16b, v<delta0>.16b
    // SIMD signed real column 17.
    ext v<square_swap>.16b, v<double3>.16b, v<double3>.16b, #8
    umull2 v<accumulator1>.2d, v<left5>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left5>.2s, v<square_swap>.2s
    ext v<square_swap>.16b, v<double4>.16b, v<double4>.16b, #8
    umlal2 v<accumulator1>.2d, v<left4>.4s, v<square_swap>.4s
    ext v<cross_lane>.16b, v<accumulator1>.16b, v<accumulator1>.16b, #8
    sub v<delta1>.2d, v<accumulator1>.2d, v<cross_lane>.2d
    ssra v<delta1>.2d, v<delta0>.2d, #28
    sli v<partial1>.2d, v<delta1>.2d, #28
    // SIMD signed real column 18.
    umull2 v<accumulator0>.2d, v<left5>.4s, v<double3>.4s
    umlal v<accumulator0>.2d, v<left5>.2s, v<double4>.2s
    umlal2 v<accumulator0>.2d, v<left4>.4s, v<left4>.4s
    ext v<cross_lane>.16b, v<accumulator0>.16b, v<accumulator0>.16b, #8
    sub v<delta0>.2d, v<accumulator0>.2d, v<cross_lane>.2d
    ssra v<delta0>.2d, v<delta1>.2d, #28
    sli v<partial1>.2d, v<delta0>.2d, #56
    zip1 v<real_stream3>.2d, v<real_stream3>.2d, v<partial1>.2d
    sshr v<partial0>.2d, v<delta0>.2d, #8
    // Stream limb 4 and apply a one-word REDC step.
    umov x<row_scalar>, v<twice2>.d[0]
    mul x<row_term>, x<original_b0>, x<row_scalar>
    adds x<acc4>, x<acc4>, x<row_term>
    mul x<row_term>, x<original_b1>, x<row_scalar>
    adcs x<acc5>, x<acc5>, x<row_term>
    mul x<row_term>, x<original_b2>, x<row_scalar>
    adcs x<acc6>, x<acc6>, x<row_term>
    mul x<row_term>, x<original_b3>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    mul x<row_term>, x<original_b4>, x<row_scalar>
    adcs x<acc1>, x<acc1>, x<row_term>
    mul x<row_term>, x<original_b5>, x<row_scalar>
    adcs x<acc2>, x<acc2>, x<row_term>
    adc x<acc3>, xzr, xzr
    umulh x<row_term>, x<original_b0>, x<row_scalar>
    adds x<acc5>, x<acc5>, x<row_term>
    umulh x<row_term>, x<original_b1>, x<row_scalar>
    adcs x<acc6>, x<acc6>, x<row_term>
    umulh x<row_term>, x<original_b2>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    umulh x<row_term>, x<original_b3>, x<row_scalar>
    adcs x<acc1>, x<acc1>, x<row_term>
    umulh x<row_term>, x<original_b4>, x<row_scalar>
    adcs x<acc2>, x<acc2>, x<row_term>
    umulh x<row_term>, x<original_b5>, x<row_scalar>
    adc x<acc3>, x<acc3>, x<row_term>
    mul x<row_scalar>, x<acc4>, x2
    umulh x<row_term>, x<acc4>, x2
    adds x<acc2>, x<acc2>, x<row_scalar>
    adc x<acc3>, x<acc3>, x<row_term>
    // SIMD signed real column 19.
    ext v<square_swap>.16b, v<double4>.16b, v<double4>.16b, #8
    umull2 v<accumulator1>.2d, v<left5>.4s, v<square_swap>.4s
    umlal v<accumulator1>.2d, v<left5>.2s, v<square_swap>.2s
    ext v<cross_lane>.16b, v<accumulator1>.16b, v<accumulator1>.16b, #8
    sub v<delta1>.2d, v<accumulator1>.2d, v<cross_lane>.2d
    ssra v<delta1>.2d, v<delta0>.2d, #28
    sli v<partial0>.2d, v<delta1>.2d, #20
    // SIMD signed real column 20.
    umull2 v<accumulator0>.2d, v<left5>.4s, v<double4>.4s
    umlal v<accumulator0>.2d, v<left5>.2s, v<left5>.2s
    ext v<cross_lane>.16b, v<accumulator0>.16b, v<accumulator0>.16b, #8
    sub v<delta0>.2d, v<accumulator0>.2d, v<cross_lane>.2d
    ssra v<delta0>.2d, v<delta1>.2d, #28
    sli v<partial0>.2d, v<delta0>.2d, #48
    orr v<real_stream4>.16b, v<partial0>.16b, v<partial0>.16b
    sshr v<partial1>.2d, v<delta0>.2d, #16
    // SIMD signed real column 21.
    ext v<square_swap>.16b, v<double5>.16b, v<double5>.16b, #8
    umull2 v<accumulator1>.2d, v<left5>.4s, v<square_swap>.4s
    ext v<cross_lane>.16b, v<accumulator1>.16b, v<accumulator1>.16b, #8
    sub v<delta1>.2d, v<accumulator1>.2d, v<cross_lane>.2d
    ssra v<delta1>.2d, v<delta0>.2d, #28
    sli v<partial1>.2d, v<delta1>.2d, #12
    // SIMD signed real column 22.
    umull2 v<accumulator0>.2d, v<left5>.4s, v<left5>.4s
    ext v<cross_lane>.16b, v<accumulator0>.16b, v<accumulator0>.16b, #8
    sub v<delta0>.2d, v<accumulator0>.2d, v<cross_lane>.2d
    ssra v<delta0>.2d, v<delta1>.2d, #28
    sli v<partial1>.2d, v<delta0>.2d, #40
    zip1 v<real_stream4>.2d, v<real_stream4>.2d, v<partial1>.2d
    sshr v<partial0>.2d, v<delta0>.2d, #24
    orr v<real_stream5>.16b, v<partial0>.16b, v<partial0>.16b
    sshr v<sign_extension>.2d, v<partial0>.2d, #63
    zip1 v<real_stream5>.2d, v<real_stream5>.2d, v<sign_extension>.2d
    // Stream limb 5 and apply a one-word REDC step.
    umov x<row_scalar>, v<twice2>.d[1]
    mul x<row_term>, x<original_b0>, x<row_scalar>
    adds x<acc5>, x<acc5>, x<row_term>
    mul x<row_term>, x<original_b1>, x<row_scalar>
    adcs x<acc6>, x<acc6>, x<row_term>
    mul x<row_term>, x<original_b2>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    mul x<row_term>, x<original_b3>, x<row_scalar>
    adcs x<acc1>, x<acc1>, x<row_term>
    mul x<row_term>, x<original_b4>, x<row_scalar>
    adcs x<acc2>, x<acc2>, x<row_term>
    mul x<row_term>, x<original_b5>, x<row_scalar>
    adcs x<acc3>, x<acc3>, x<row_term>
    adc x<acc4>, xzr, xzr
    umulh x<row_term>, x<original_b0>, x<row_scalar>
    adds x<acc6>, x<acc6>, x<row_term>
    umulh x<row_term>, x<original_b1>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    umulh x<row_term>, x<original_b2>, x<row_scalar>
    adcs x<acc1>, x<acc1>, x<row_term>
    umulh x<row_term>, x<original_b3>, x<row_scalar>
    adcs x<acc2>, x<acc2>, x<row_term>
    umulh x<row_term>, x<original_b4>, x<row_scalar>
    adcs x<acc3>, x<acc3>, x<row_term>
    umulh x<row_term>, x<original_b5>, x<row_scalar>
    adc x<acc4>, x<acc4>, x<row_term>
    mul x<row_scalar>, x<acc5>, x2
    umulh x<row_term>, x<acc5>, x2
    adds x<acc3>, x<acc3>, x<row_scalar>
    adc x<acc4>, x<acc4>, x<row_term>
    stp x<acc6>, x<acc0>, [x0, #48] // @slothy:writes=[field_buffers]
    stp x<acc1>, x<acc2>, [x0, #64] // @slothy:writes=[field_buffers]
    stp x<acc3>, x<acc4>, [x0, #80] // @slothy:writes=[field_buffers]
    umov x<signed_native_product0>, v<real_stream0>.d[0]
    umov x<signed_native_product1>, v<real_stream0>.d[1]
    umov x<signed_native_product2>, v<real_stream1>.d[0]
    umov x<signed_native_product3>, v<real_stream1>.d[1]
    umov x<signed_native_product4>, v<real_stream2>.d[0]
    umov x<signed_native_product5>, v<real_stream2>.d[1]
    umov x<signed_native_product6>, v<real_stream3>.d[0]
    umov x<signed_native_product7>, v<real_stream3>.d[1]
    umov x<signed_native_product8>, v<real_stream4>.d[0]
    umov x<signed_native_product9>, v<real_stream4>.d[1]
    umov x<signed_native_product10>, v<real_stream5>.d[0]
    umov x<signed_native_product11>, v<real_stream5>.d[1]
    mov x<modulus_top_plus_one>, #0x30

    // W = 2^64, R = W^6 and p = 48*W^5 - 1.
    // m = ((T mod R)*(1+48*W^5)) mod R. The carry from its top word is e.
    mul x<partial48>, x<signed_native_product0>, x<modulus_top_plus_one>
    adds x<signed_native_product5>, x<signed_native_product5>, x<partial48>
    // U = (T + m*p)/R = (T >> 384) + floor(48*m/W) + e.
    mul x<partial48>, x<signed_native_product1>, x<modulus_top_plus_one>
    adcs x<signed_native_product6>, x<signed_native_product6>, x<partial48>
    mul x<partial48>, x<signed_native_product2>, x<modulus_top_plus_one>
    adcs x<signed_native_product7>, x<signed_native_product7>, x<partial48>
    mul x<partial48>, x<signed_native_product3>, x<modulus_top_plus_one>
    adcs x<signed_native_product8>, x<signed_native_product8>, x<partial48>
    mul x<partial48>, x<signed_native_product4>, x<modulus_top_plus_one>
    adcs x<signed_native_product9>, x<signed_native_product9>, x<partial48>
    mul x<partial48>, x<signed_native_product5>, x<modulus_top_plus_one>
    adcs x<signed_native_product10>, x<signed_native_product10>, x<partial48>
    adc x<signed_native_product11>, x<signed_native_product11>, xzr
    // Add the upper halves.
    umulh x<partial48>, x<signed_native_product0>, x<modulus_top_plus_one>
    adds x<signed_native_product6>, x<signed_native_product6>, x<partial48>
    umulh x<partial48>, x<signed_native_product1>, x<modulus_top_plus_one>
    adcs x<signed_native_product7>, x<signed_native_product7>, x<partial48>
    umulh x<partial48>, x<signed_native_product2>, x<modulus_top_plus_one>
    adcs x<signed_native_product8>, x<signed_native_product8>, x<partial48>
    umulh x<partial48>, x<signed_native_product3>, x<modulus_top_plus_one>
    adcs x<signed_native_product9>, x<signed_native_product9>, x<partial48>
    umulh x<partial48>, x<signed_native_product4>, x<modulus_top_plus_one>
    adcs x<signed_native_product10>, x<signed_native_product10>, x<partial48>
    umulh x<partial48>, x<signed_native_product5>, x<modulus_top_plus_one>
    adc x<signed_native_product11>, x<signed_native_product11>, x<partial48>
    sbfx x<negative>, x<signed_native_product11>, #63, #1
    and x<top_restore>, x<modulus_top_plus_one>, x<negative>
    adds x<signed_native_product6>, x<signed_native_product6>, x<negative>
    adcs x<signed_native_product7>, x<signed_native_product7>, x<negative>
    adcs x<signed_native_product8>, x<signed_native_product8>, x<negative>
    adcs x<signed_native_product9>, x<signed_native_product9>, x<negative>
    adcs x<signed_native_product10>, x<signed_native_product10>, x<negative>
    adc x<signed_native_product11>, x<signed_native_product11>, x<negative>
    add x<signed_native_product11>, x<signed_native_product11>, x<top_restore>
    stp x<signed_native_product6>, x<signed_native_product7>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<signed_native_product8>, x<signed_native_product9>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<signed_native_product10>, x<signed_native_product11>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone0_end:

    ldp d14, d15, [sp, #80]
    ldp d12, d13, [sp, #64]
    ldp d10, d11, [sp, #48]
    ldp d8, d9, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #96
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
