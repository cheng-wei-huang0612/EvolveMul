// @id: gf_fp2_3t2p324m1_xp2a1_montsqr_ulazy2p_ucano__14
// @tags: fp2, montgomery, square, ulazy2p-ucano, scalar, word-cios, fmov-pack
// @parent: gf_fp2_3t2p324m1_xp2a1_montsqr_ulazy2p_ucano__13
// @note: Reload the imaginary coefficient before the first store and keep the streams in registers.

// x0 = out, x1 = a. Inputs are in [0,2p), outputs are in [0,p), and R = 2^384.
.text
.p2align 6
.global fe3t2p324m1_xp2a1_montsqr_ulazy2p_ucano
.type fe3t2p324m1_xp2a1_montsqr_ulazy2p_ucano, %function
fe3t2p324m1_xp2a1_montsqr_ulazy2p_ucano:
slothy_zone0_begin:
    ldp x<real0>, x<real1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<real2>, x<real3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<real4>, x<real5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<imag0>, x<imag1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<imag2>, x<imag3>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<imag4>, x<imag5>, [x1, #80] // @slothy:reads=[field_buffers]
    adds x<prep0>, x<real0>, x<real0>
    adcs x<prep1>, x<real1>, x<real1>
    fmov d<twice0>, x<prep0>
    ins v<twice0>.d[1], x<prep1>
    adcs x<prep0>, x<real2>, x<real2>
    adcs x<prep1>, x<real3>, x<real3>
    fmov d<twice1>, x<prep0>
    ins v<twice1>.d[1], x<prep1>
    adcs x<prep0>, x<real4>, x<real4>
    adc x<prep1>, x<real5>, x<real5>
    fmov d<twice2>, x<prep0>
    ins v<twice2>.d[1], x<prep1>
    adds x<prep0>, x<real0>, x<imag0>
    adcs x<prep1>, x<real1>, x<imag1>
    fmov d<sum0>, x<prep0>
    ins v<sum0>.d[1], x<prep1>
    adcs x<prep0>, x<real2>, x<imag2>
    adcs x<prep1>, x<real3>, x<imag3>
    fmov d<sum1>, x<prep0>
    ins v<sum1>.d[1], x<prep1>
    adcs x<prep0>, x<real4>, x<imag4>
    adc x<prep1>, x<real5>, x<imag5>
    fmov d<sum2>, x<prep0>
    ins v<sum2>.d[1], x<prep1>
    mov x<lift_top>, #0x60
    subs x<real0>, x<real0>, #2
    sbcs x<real1>, x<real1>, xzr
    sbcs x<real2>, x<real2>, xzr
    sbcs x<real3>, x<real3>, xzr
    sbcs x<real4>, x<real4>, xzr
    sbc x<real5>, x<real5>, xzr
    add x<real5>, x<real5>, x<lift_top>
    subs x<real0>, x<real0>, x<imag0>
    sbcs x<real1>, x<real1>, x<imag1>
    sbcs x<real2>, x<real2>, x<imag2>
    sbcs x<real3>, x<real3>, x<imag3>
    sbcs x<real4>, x<real4>, x<imag4>
    sbc x<real5>, x<real5>, x<imag5>
    mov x2, #0x30
    // Stream limb 0 and apply a one-word REDC step.
    umov x<row_scalar>, v<sum0>.d[0]
    mul x<acc0>, x<real0>, x<row_scalar>
    mul x<acc1>, x<real1>, x<row_scalar>
    mul x<acc2>, x<real2>, x<row_scalar>
    mul x<acc3>, x<real3>, x<row_scalar>
    mul x<acc4>, x<real4>, x<row_scalar>
    mul x<acc5>, x<real5>, x<row_scalar>
    umulh x<row_term>, x<real0>, x<row_scalar>
    adds x<acc1>, x<acc1>, x<row_term>
    umulh x<row_term>, x<real1>, x<row_scalar>
    adcs x<acc2>, x<acc2>, x<row_term>
    umulh x<row_term>, x<real2>, x<row_scalar>
    adcs x<acc3>, x<acc3>, x<row_term>
    umulh x<row_term>, x<real3>, x<row_scalar>
    adcs x<acc4>, x<acc4>, x<row_term>
    umulh x<row_term>, x<real4>, x<row_scalar>
    adcs x<acc5>, x<acc5>, x<row_term>
    umulh x<acc6>, x<real5>, x<row_scalar>
    adc x<acc6>, x<acc6>, xzr
    mul x<row_scalar>, x<acc0>, x2
    umulh x<row_term>, x<acc0>, x2
    adds x<acc5>, x<acc5>, x<row_scalar>
    adc x<acc6>, x<acc6>, x<row_term>
    // Stream limb 1 and apply a one-word REDC step.
    umov x<row_scalar>, v<sum0>.d[1]
    mul x<row_term>, x<real0>, x<row_scalar>
    adds x<acc1>, x<acc1>, x<row_term>
    mul x<row_term>, x<real1>, x<row_scalar>
    adcs x<acc2>, x<acc2>, x<row_term>
    mul x<row_term>, x<real2>, x<row_scalar>
    adcs x<acc3>, x<acc3>, x<row_term>
    mul x<row_term>, x<real3>, x<row_scalar>
    adcs x<acc4>, x<acc4>, x<row_term>
    mul x<row_term>, x<real4>, x<row_scalar>
    adcs x<acc5>, x<acc5>, x<row_term>
    mul x<row_term>, x<real5>, x<row_scalar>
    adcs x<acc6>, x<acc6>, x<row_term>
    adc x<acc0>, xzr, xzr
    umulh x<row_term>, x<real0>, x<row_scalar>
    adds x<acc2>, x<acc2>, x<row_term>
    umulh x<row_term>, x<real1>, x<row_scalar>
    adcs x<acc3>, x<acc3>, x<row_term>
    umulh x<row_term>, x<real2>, x<row_scalar>
    adcs x<acc4>, x<acc4>, x<row_term>
    umulh x<row_term>, x<real3>, x<row_scalar>
    adcs x<acc5>, x<acc5>, x<row_term>
    umulh x<row_term>, x<real4>, x<row_scalar>
    adcs x<acc6>, x<acc6>, x<row_term>
    umulh x<row_term>, x<real5>, x<row_scalar>
    adc x<acc0>, x<acc0>, x<row_term>
    mul x<row_scalar>, x<acc1>, x2
    umulh x<row_term>, x<acc1>, x2
    adds x<acc6>, x<acc6>, x<row_scalar>
    adc x<acc0>, x<acc0>, x<row_term>
    // Stream limb 2 and apply a one-word REDC step.
    umov x<row_scalar>, v<sum1>.d[0]
    mul x<row_term>, x<real0>, x<row_scalar>
    adds x<acc2>, x<acc2>, x<row_term>
    mul x<row_term>, x<real1>, x<row_scalar>
    adcs x<acc3>, x<acc3>, x<row_term>
    mul x<row_term>, x<real2>, x<row_scalar>
    adcs x<acc4>, x<acc4>, x<row_term>
    mul x<row_term>, x<real3>, x<row_scalar>
    adcs x<acc5>, x<acc5>, x<row_term>
    mul x<row_term>, x<real4>, x<row_scalar>
    adcs x<acc6>, x<acc6>, x<row_term>
    mul x<row_term>, x<real5>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    adc x<acc1>, xzr, xzr
    umulh x<row_term>, x<real0>, x<row_scalar>
    adds x<acc3>, x<acc3>, x<row_term>
    umulh x<row_term>, x<real1>, x<row_scalar>
    adcs x<acc4>, x<acc4>, x<row_term>
    umulh x<row_term>, x<real2>, x<row_scalar>
    adcs x<acc5>, x<acc5>, x<row_term>
    umulh x<row_term>, x<real3>, x<row_scalar>
    adcs x<acc6>, x<acc6>, x<row_term>
    umulh x<row_term>, x<real4>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    umulh x<row_term>, x<real5>, x<row_scalar>
    adc x<acc1>, x<acc1>, x<row_term>
    mul x<row_scalar>, x<acc2>, x2
    umulh x<row_term>, x<acc2>, x2
    adds x<acc0>, x<acc0>, x<row_scalar>
    adc x<acc1>, x<acc1>, x<row_term>
    // Stream limb 3 and apply a one-word REDC step.
    umov x<row_scalar>, v<sum1>.d[1]
    mul x<row_term>, x<real0>, x<row_scalar>
    adds x<acc3>, x<acc3>, x<row_term>
    mul x<row_term>, x<real1>, x<row_scalar>
    adcs x<acc4>, x<acc4>, x<row_term>
    mul x<row_term>, x<real2>, x<row_scalar>
    adcs x<acc5>, x<acc5>, x<row_term>
    mul x<row_term>, x<real3>, x<row_scalar>
    adcs x<acc6>, x<acc6>, x<row_term>
    mul x<row_term>, x<real4>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    mul x<row_term>, x<real5>, x<row_scalar>
    adcs x<acc1>, x<acc1>, x<row_term>
    adc x<acc2>, xzr, xzr
    umulh x<row_term>, x<real0>, x<row_scalar>
    adds x<acc4>, x<acc4>, x<row_term>
    umulh x<row_term>, x<real1>, x<row_scalar>
    adcs x<acc5>, x<acc5>, x<row_term>
    umulh x<row_term>, x<real2>, x<row_scalar>
    adcs x<acc6>, x<acc6>, x<row_term>
    umulh x<row_term>, x<real3>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    umulh x<row_term>, x<real4>, x<row_scalar>
    adcs x<acc1>, x<acc1>, x<row_term>
    umulh x<row_term>, x<real5>, x<row_scalar>
    adc x<acc2>, x<acc2>, x<row_term>
    mul x<row_scalar>, x<acc3>, x2
    umulh x<row_term>, x<acc3>, x2
    adds x<acc1>, x<acc1>, x<row_scalar>
    adc x<acc2>, x<acc2>, x<row_term>
    // Stream limb 4 and apply a one-word REDC step.
    umov x<row_scalar>, v<sum2>.d[0]
    mul x<row_term>, x<real0>, x<row_scalar>
    adds x<acc4>, x<acc4>, x<row_term>
    mul x<row_term>, x<real1>, x<row_scalar>
    adcs x<acc5>, x<acc5>, x<row_term>
    mul x<row_term>, x<real2>, x<row_scalar>
    adcs x<acc6>, x<acc6>, x<row_term>
    mul x<row_term>, x<real3>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    mul x<row_term>, x<real4>, x<row_scalar>
    adcs x<acc1>, x<acc1>, x<row_term>
    mul x<row_term>, x<real5>, x<row_scalar>
    adcs x<acc2>, x<acc2>, x<row_term>
    adc x<acc3>, xzr, xzr
    umulh x<row_term>, x<real0>, x<row_scalar>
    adds x<acc5>, x<acc5>, x<row_term>
    umulh x<row_term>, x<real1>, x<row_scalar>
    adcs x<acc6>, x<acc6>, x<row_term>
    umulh x<row_term>, x<real2>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    umulh x<row_term>, x<real3>, x<row_scalar>
    adcs x<acc1>, x<acc1>, x<row_term>
    umulh x<row_term>, x<real4>, x<row_scalar>
    adcs x<acc2>, x<acc2>, x<row_term>
    umulh x<row_term>, x<real5>, x<row_scalar>
    adc x<acc3>, x<acc3>, x<row_term>
    mul x<row_scalar>, x<acc4>, x2
    umulh x<row_term>, x<acc4>, x2
    adds x<acc2>, x<acc2>, x<row_scalar>
    adc x<acc3>, x<acc3>, x<row_term>
    // Stream limb 5 and apply a one-word REDC step.
    umov x<row_scalar>, v<sum2>.d[1]
    mul x<row_term>, x<real0>, x<row_scalar>
    adds x<acc5>, x<acc5>, x<row_term>
    mul x<row_term>, x<real1>, x<row_scalar>
    adcs x<acc6>, x<acc6>, x<row_term>
    mul x<row_term>, x<real2>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    mul x<row_term>, x<real3>, x<row_scalar>
    adcs x<acc1>, x<acc1>, x<row_term>
    mul x<row_term>, x<real4>, x<row_scalar>
    adcs x<acc2>, x<acc2>, x<row_term>
    mul x<row_term>, x<real5>, x<row_scalar>
    adcs x<acc3>, x<acc3>, x<row_term>
    adc x<acc4>, xzr, xzr
    umulh x<row_term>, x<real0>, x<row_scalar>
    adds x<acc6>, x<acc6>, x<row_term>
    umulh x<row_term>, x<real1>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    umulh x<row_term>, x<real2>, x<row_scalar>
    adcs x<acc1>, x<acc1>, x<row_term>
    umulh x<row_term>, x<real3>, x<row_scalar>
    adcs x<acc2>, x<acc2>, x<row_term>
    umulh x<row_term>, x<real4>, x<row_scalar>
    adcs x<acc3>, x<acc3>, x<row_term>
    umulh x<row_term>, x<real5>, x<row_scalar>
    adc x<acc4>, x<acc4>, x<row_term>
    mul x<row_scalar>, x<acc5>, x2
    umulh x<row_term>, x<acc5>, x2
    adds x<acc3>, x<acc3>, x<row_scalar>
    adc x<acc4>, x<acc4>, x<row_term>
    ldp x<real0>, x<real1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<real2>, x<real3>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<real4>, x<real5>, [x1, #80] // @slothy:reads=[field_buffers]
    and x<row_term>, x<acc6>, x<acc0>
    and x<row_term>, x<row_term>, x<acc1>
    and x<row_term>, x<row_term>, x<acc2>
    and x<row_term>, x<row_term>, x<acc3>
    adds x<row_term>, x<row_term>, #1
    adc x<row_scalar>, x<acc4>, xzr
    subs x<row_scalar>, x<row_scalar>, x2
    csel x<acc4>, x<row_scalar>, x<acc4>, cs
    adcs x<acc6>, x<acc6>, xzr
    adcs x<acc0>, x<acc0>, xzr
    adcs x<acc1>, x<acc1>, xzr
    adcs x<acc2>, x<acc2>, xzr
    adc x<acc3>, x<acc3>, xzr
    stp x<acc6>, x<acc0>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<acc1>, x<acc2>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<acc3>, x<acc4>, [x0, #32] // @slothy:writes=[field_buffers]
    // Stream limb 0 and apply a one-word REDC step.
    umov x<row_scalar>, v<twice0>.d[0]
    mul x<acc0>, x<real0>, x<row_scalar>
    mul x<acc1>, x<real1>, x<row_scalar>
    mul x<acc2>, x<real2>, x<row_scalar>
    mul x<acc3>, x<real3>, x<row_scalar>
    mul x<acc4>, x<real4>, x<row_scalar>
    mul x<acc5>, x<real5>, x<row_scalar>
    umulh x<row_term>, x<real0>, x<row_scalar>
    adds x<acc1>, x<acc1>, x<row_term>
    umulh x<row_term>, x<real1>, x<row_scalar>
    adcs x<acc2>, x<acc2>, x<row_term>
    umulh x<row_term>, x<real2>, x<row_scalar>
    adcs x<acc3>, x<acc3>, x<row_term>
    umulh x<row_term>, x<real3>, x<row_scalar>
    adcs x<acc4>, x<acc4>, x<row_term>
    umulh x<row_term>, x<real4>, x<row_scalar>
    adcs x<acc5>, x<acc5>, x<row_term>
    umulh x<acc6>, x<real5>, x<row_scalar>
    adc x<acc6>, x<acc6>, xzr
    mul x<row_scalar>, x<acc0>, x2
    umulh x<row_term>, x<acc0>, x2
    adds x<acc5>, x<acc5>, x<row_scalar>
    adc x<acc6>, x<acc6>, x<row_term>
    // Stream limb 1 and apply a one-word REDC step.
    umov x<row_scalar>, v<twice0>.d[1]
    mul x<row_term>, x<real0>, x<row_scalar>
    adds x<acc1>, x<acc1>, x<row_term>
    mul x<row_term>, x<real1>, x<row_scalar>
    adcs x<acc2>, x<acc2>, x<row_term>
    mul x<row_term>, x<real2>, x<row_scalar>
    adcs x<acc3>, x<acc3>, x<row_term>
    mul x<row_term>, x<real3>, x<row_scalar>
    adcs x<acc4>, x<acc4>, x<row_term>
    mul x<row_term>, x<real4>, x<row_scalar>
    adcs x<acc5>, x<acc5>, x<row_term>
    mul x<row_term>, x<real5>, x<row_scalar>
    adcs x<acc6>, x<acc6>, x<row_term>
    adc x<acc0>, xzr, xzr
    umulh x<row_term>, x<real0>, x<row_scalar>
    adds x<acc2>, x<acc2>, x<row_term>
    umulh x<row_term>, x<real1>, x<row_scalar>
    adcs x<acc3>, x<acc3>, x<row_term>
    umulh x<row_term>, x<real2>, x<row_scalar>
    adcs x<acc4>, x<acc4>, x<row_term>
    umulh x<row_term>, x<real3>, x<row_scalar>
    adcs x<acc5>, x<acc5>, x<row_term>
    umulh x<row_term>, x<real4>, x<row_scalar>
    adcs x<acc6>, x<acc6>, x<row_term>
    umulh x<row_term>, x<real5>, x<row_scalar>
    adc x<acc0>, x<acc0>, x<row_term>
    mul x<row_scalar>, x<acc1>, x2
    umulh x<row_term>, x<acc1>, x2
    adds x<acc6>, x<acc6>, x<row_scalar>
    adc x<acc0>, x<acc0>, x<row_term>
    // Stream limb 2 and apply a one-word REDC step.
    umov x<row_scalar>, v<twice1>.d[0]
    mul x<row_term>, x<real0>, x<row_scalar>
    adds x<acc2>, x<acc2>, x<row_term>
    mul x<row_term>, x<real1>, x<row_scalar>
    adcs x<acc3>, x<acc3>, x<row_term>
    mul x<row_term>, x<real2>, x<row_scalar>
    adcs x<acc4>, x<acc4>, x<row_term>
    mul x<row_term>, x<real3>, x<row_scalar>
    adcs x<acc5>, x<acc5>, x<row_term>
    mul x<row_term>, x<real4>, x<row_scalar>
    adcs x<acc6>, x<acc6>, x<row_term>
    mul x<row_term>, x<real5>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    adc x<acc1>, xzr, xzr
    umulh x<row_term>, x<real0>, x<row_scalar>
    adds x<acc3>, x<acc3>, x<row_term>
    umulh x<row_term>, x<real1>, x<row_scalar>
    adcs x<acc4>, x<acc4>, x<row_term>
    umulh x<row_term>, x<real2>, x<row_scalar>
    adcs x<acc5>, x<acc5>, x<row_term>
    umulh x<row_term>, x<real3>, x<row_scalar>
    adcs x<acc6>, x<acc6>, x<row_term>
    umulh x<row_term>, x<real4>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    umulh x<row_term>, x<real5>, x<row_scalar>
    adc x<acc1>, x<acc1>, x<row_term>
    mul x<row_scalar>, x<acc2>, x2
    umulh x<row_term>, x<acc2>, x2
    adds x<acc0>, x<acc0>, x<row_scalar>
    adc x<acc1>, x<acc1>, x<row_term>
    // Stream limb 3 and apply a one-word REDC step.
    umov x<row_scalar>, v<twice1>.d[1]
    mul x<row_term>, x<real0>, x<row_scalar>
    adds x<acc3>, x<acc3>, x<row_term>
    mul x<row_term>, x<real1>, x<row_scalar>
    adcs x<acc4>, x<acc4>, x<row_term>
    mul x<row_term>, x<real2>, x<row_scalar>
    adcs x<acc5>, x<acc5>, x<row_term>
    mul x<row_term>, x<real3>, x<row_scalar>
    adcs x<acc6>, x<acc6>, x<row_term>
    mul x<row_term>, x<real4>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    mul x<row_term>, x<real5>, x<row_scalar>
    adcs x<acc1>, x<acc1>, x<row_term>
    adc x<acc2>, xzr, xzr
    umulh x<row_term>, x<real0>, x<row_scalar>
    adds x<acc4>, x<acc4>, x<row_term>
    umulh x<row_term>, x<real1>, x<row_scalar>
    adcs x<acc5>, x<acc5>, x<row_term>
    umulh x<row_term>, x<real2>, x<row_scalar>
    adcs x<acc6>, x<acc6>, x<row_term>
    umulh x<row_term>, x<real3>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    umulh x<row_term>, x<real4>, x<row_scalar>
    adcs x<acc1>, x<acc1>, x<row_term>
    umulh x<row_term>, x<real5>, x<row_scalar>
    adc x<acc2>, x<acc2>, x<row_term>
    mul x<row_scalar>, x<acc3>, x2
    umulh x<row_term>, x<acc3>, x2
    adds x<acc1>, x<acc1>, x<row_scalar>
    adc x<acc2>, x<acc2>, x<row_term>
    // Stream limb 4 and apply a one-word REDC step.
    umov x<row_scalar>, v<twice2>.d[0]
    mul x<row_term>, x<real0>, x<row_scalar>
    adds x<acc4>, x<acc4>, x<row_term>
    mul x<row_term>, x<real1>, x<row_scalar>
    adcs x<acc5>, x<acc5>, x<row_term>
    mul x<row_term>, x<real2>, x<row_scalar>
    adcs x<acc6>, x<acc6>, x<row_term>
    mul x<row_term>, x<real3>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    mul x<row_term>, x<real4>, x<row_scalar>
    adcs x<acc1>, x<acc1>, x<row_term>
    mul x<row_term>, x<real5>, x<row_scalar>
    adcs x<acc2>, x<acc2>, x<row_term>
    adc x<acc3>, xzr, xzr
    umulh x<row_term>, x<real0>, x<row_scalar>
    adds x<acc5>, x<acc5>, x<row_term>
    umulh x<row_term>, x<real1>, x<row_scalar>
    adcs x<acc6>, x<acc6>, x<row_term>
    umulh x<row_term>, x<real2>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    umulh x<row_term>, x<real3>, x<row_scalar>
    adcs x<acc1>, x<acc1>, x<row_term>
    umulh x<row_term>, x<real4>, x<row_scalar>
    adcs x<acc2>, x<acc2>, x<row_term>
    umulh x<row_term>, x<real5>, x<row_scalar>
    adc x<acc3>, x<acc3>, x<row_term>
    mul x<row_scalar>, x<acc4>, x2
    umulh x<row_term>, x<acc4>, x2
    adds x<acc2>, x<acc2>, x<row_scalar>
    adc x<acc3>, x<acc3>, x<row_term>
    // Stream limb 5 and apply a one-word REDC step.
    umov x<row_scalar>, v<twice2>.d[1]
    mul x<row_term>, x<real0>, x<row_scalar>
    adds x<acc5>, x<acc5>, x<row_term>
    mul x<row_term>, x<real1>, x<row_scalar>
    adcs x<acc6>, x<acc6>, x<row_term>
    mul x<row_term>, x<real2>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    mul x<row_term>, x<real3>, x<row_scalar>
    adcs x<acc1>, x<acc1>, x<row_term>
    mul x<row_term>, x<real4>, x<row_scalar>
    adcs x<acc2>, x<acc2>, x<row_term>
    mul x<row_term>, x<real5>, x<row_scalar>
    adcs x<acc3>, x<acc3>, x<row_term>
    adc x<acc4>, xzr, xzr
    umulh x<row_term>, x<real0>, x<row_scalar>
    adds x<acc6>, x<acc6>, x<row_term>
    umulh x<row_term>, x<real1>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    umulh x<row_term>, x<real2>, x<row_scalar>
    adcs x<acc1>, x<acc1>, x<row_term>
    umulh x<row_term>, x<real3>, x<row_scalar>
    adcs x<acc2>, x<acc2>, x<row_term>
    umulh x<row_term>, x<real4>, x<row_scalar>
    adcs x<acc3>, x<acc3>, x<row_term>
    umulh x<row_term>, x<real5>, x<row_scalar>
    adc x<acc4>, x<acc4>, x<row_term>
    mul x<row_scalar>, x<acc5>, x2
    umulh x<row_term>, x<acc5>, x2
    adds x<acc3>, x<acc3>, x<row_scalar>
    adc x<acc4>, x<acc4>, x<row_term>
    and x<row_term>, x<acc6>, x<acc0>
    and x<row_term>, x<row_term>, x<acc1>
    and x<row_term>, x<row_term>, x<acc2>
    and x<row_term>, x<row_term>, x<acc3>
    adds x<row_term>, x<row_term>, #1
    adc x<row_scalar>, x<acc4>, xzr
    subs x<row_scalar>, x<row_scalar>, x2
    csel x<acc4>, x<row_scalar>, x<acc4>, cs
    adcs x<acc6>, x<acc6>, xzr
    adcs x<acc0>, x<acc0>, xzr
    adcs x<acc1>, x<acc1>, xzr
    adcs x<acc2>, x<acc2>, xzr
    adc x<acc3>, x<acc3>, xzr
    stp x<acc6>, x<acc0>, [x0, #48] // @slothy:writes=[field_buffers]
    stp x<acc1>, x<acc2>, [x0, #64] // @slothy:writes=[field_buffers]
    stp x<acc3>, x<acc4>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone0_end:
    ret
.size fe3t2p324m1_xp2a1_montsqr_ulazy2p_ucano, .-fe3t2p324m1_xp2a1_montsqr_ulazy2p_ucano
.section .note.GNU-stack,"",%progbits
