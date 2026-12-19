// @id: gf_fp2_17t2p664m1_xp2a1_montsqr_ulazy2p_ucano__14
// @tags: fp2, montgomery, square, ulazy2p-ucano, scalar, word-cios, fmov-pack
// @parent: gf_fp2_17t2p664m1_xp2a1_montsqr_ulazy2p_ucano__13
// @note: Build the doubled operand from independent adjacent-limb EXTR slices, freeing the flags and the serial carry chain for the real operand.

// x0 = out, x1 = a. Inputs are in [0,2p), outputs are in [0,p), and R = 2^704.
.text
.p2align 6
.global fe17t2p664m1_xp2a1_montsqr_ulazy2p_ucano
.type fe17t2p664m1_xp2a1_montsqr_ulazy2p_ucano, %function
fe17t2p664m1_xp2a1_montsqr_ulazy2p_ucano:
    stp x19, x20, [sp, #-80]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
slothy_zone0_begin:
    ldp x<real0>, x<real1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<real2>, x<real3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<real4>, x<real5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<real6>, x<real7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<real8>, x<real9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldr x<real10>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<imag0>, x<imag1>, [x1, #88] // @slothy:reads=[field_buffers]
    ldp x<imag2>, x<imag3>, [x1, #104] // @slothy:reads=[field_buffers]
    ldp x<imag4>, x<imag5>, [x1, #120] // @slothy:reads=[field_buffers]
    ldp x<imag6>, x<imag7>, [x1, #136] // @slothy:reads=[field_buffers]
    ldp x<imag8>, x<imag9>, [x1, #152] // @slothy:reads=[field_buffers]
    ldr x<imag10>, [x1, #168] // @slothy:reads=[field_buffers]
    lsl x<prep0>, x<real0>, #1
    fmov d<twice0>, x<prep0>
    extr x<prep1>, x<real1>, x<real0>, #63
    ins v<twice0>.d[1], x<prep1>
    extr x<prep0>, x<real2>, x<real1>, #63
    fmov d<twice1>, x<prep0>
    extr x<prep1>, x<real3>, x<real2>, #63
    ins v<twice1>.d[1], x<prep1>
    extr x<prep0>, x<real4>, x<real3>, #63
    fmov d<twice2>, x<prep0>
    extr x<prep1>, x<real5>, x<real4>, #63
    ins v<twice2>.d[1], x<prep1>
    extr x<prep0>, x<real6>, x<real5>, #63
    fmov d<twice3>, x<prep0>
    extr x<prep1>, x<real7>, x<real6>, #63
    ins v<twice3>.d[1], x<prep1>
    extr x<prep0>, x<real8>, x<real7>, #63
    fmov d<twice4>, x<prep0>
    extr x<prep1>, x<real9>, x<real8>, #63
    ins v<twice4>.d[1], x<prep1>
    extr x<prep0>, x<real10>, x<real9>, #63
    dup v<twice5>.2d, x<prep0>
    adds x<prep0>, x<real0>, x<imag0>
    adcs x<prep1>, x<real1>, x<imag1>
    fmov d<sum0>, x<prep0>
    ins v<sum0>.d[1], x<prep1>
    adcs x<prep0>, x<real2>, x<imag2>
    adcs x<prep1>, x<real3>, x<imag3>
    fmov d<sum1>, x<prep0>
    ins v<sum1>.d[1], x<prep1>
    adcs x<prep0>, x<real4>, x<imag4>
    adcs x<prep1>, x<real5>, x<imag5>
    fmov d<sum2>, x<prep0>
    ins v<sum2>.d[1], x<prep1>
    adcs x<prep0>, x<real6>, x<imag6>
    adcs x<prep1>, x<real7>, x<imag7>
    fmov d<sum3>, x<prep0>
    ins v<sum3>.d[1], x<prep1>
    adcs x<prep0>, x<real8>, x<imag8>
    adcs x<prep1>, x<real9>, x<imag9>
    fmov d<sum4>, x<prep0>
    ins v<sum4>.d[1], x<prep1>
    adc x<prep0>, x<real10>, x<imag10>
    dup v<sum5>.2d, x<prep0>
    mov x<lift_top>, #0x22000000
    subs x<real0>, x<real0>, #2
    sbcs x<real1>, x<real1>, xzr
    sbcs x<real2>, x<real2>, xzr
    sbcs x<real3>, x<real3>, xzr
    sbcs x<real4>, x<real4>, xzr
    sbcs x<real5>, x<real5>, xzr
    sbcs x<real6>, x<real6>, xzr
    sbcs x<real7>, x<real7>, xzr
    sbcs x<real8>, x<real8>, xzr
    sbcs x<real9>, x<real9>, xzr
    sbc x<real10>, x<real10>, xzr
    add x<real10>, x<real10>, x<lift_top>
    subs x<real0>, x<real0>, x<imag0>
    sbcs x<real1>, x<real1>, x<imag1>
    sbcs x<real2>, x<real2>, x<imag2>
    sbcs x<real3>, x<real3>, x<imag3>
    sbcs x<real4>, x<real4>, x<imag4>
    sbcs x<real5>, x<real5>, x<imag5>
    sbcs x<real6>, x<real6>, x<imag6>
    sbcs x<real7>, x<real7>, x<imag7>
    sbcs x<real8>, x<real8>, x<imag8>
    sbcs x<real9>, x<real9>, x<imag9>
    sbc x<real10>, x<real10>, x<imag10>
    mov x2, #0x11000000
    // Stream limb 0 and apply a one-word REDC step.
    umov x<row_scalar>, v<sum0>.d[0]
    mul x<acc0>, x<real0>, x<row_scalar>
    mul x<acc1>, x<real1>, x<row_scalar>
    mul x<acc2>, x<real2>, x<row_scalar>
    mul x<acc3>, x<real3>, x<row_scalar>
    mul x<acc4>, x<real4>, x<row_scalar>
    mul x<acc5>, x<real5>, x<row_scalar>
    mul x<acc6>, x<real6>, x<row_scalar>
    mul x<acc7>, x<real7>, x<row_scalar>
    mul x<acc8>, x<real8>, x<row_scalar>
    mul x<acc9>, x<real9>, x<row_scalar>
    mul x<acc10>, x<real10>, x<row_scalar>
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
    umulh x<row_term>, x<real5>, x<row_scalar>
    adcs x<acc6>, x<acc6>, x<row_term>
    umulh x<row_term>, x<real6>, x<row_scalar>
    adcs x<acc7>, x<acc7>, x<row_term>
    umulh x<row_term>, x<real7>, x<row_scalar>
    adcs x<acc8>, x<acc8>, x<row_term>
    umulh x<row_term>, x<real8>, x<row_scalar>
    adcs x<acc9>, x<acc9>, x<row_term>
    umulh x<row_term>, x<real9>, x<row_scalar>
    adcs x<acc10>, x<acc10>, x<row_term>
    umulh x<acc11>, x<real10>, x<row_scalar>
    adc x<acc11>, x<acc11>, xzr
    mul x<row_scalar>, x<acc0>, x2
    umulh x<row_term>, x<acc0>, x2
    adds x<acc10>, x<acc10>, x<row_scalar>
    adc x<acc11>, x<acc11>, x<row_term>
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
    mul x<row_term>, x<real6>, x<row_scalar>
    adcs x<acc7>, x<acc7>, x<row_term>
    mul x<row_term>, x<real7>, x<row_scalar>
    adcs x<acc8>, x<acc8>, x<row_term>
    mul x<row_term>, x<real8>, x<row_scalar>
    adcs x<acc9>, x<acc9>, x<row_term>
    mul x<row_term>, x<real9>, x<row_scalar>
    adcs x<acc10>, x<acc10>, x<row_term>
    mul x<row_term>, x<real10>, x<row_scalar>
    adcs x<acc11>, x<acc11>, x<row_term>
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
    adcs x<acc7>, x<acc7>, x<row_term>
    umulh x<row_term>, x<real6>, x<row_scalar>
    adcs x<acc8>, x<acc8>, x<row_term>
    umulh x<row_term>, x<real7>, x<row_scalar>
    adcs x<acc9>, x<acc9>, x<row_term>
    umulh x<row_term>, x<real8>, x<row_scalar>
    adcs x<acc10>, x<acc10>, x<row_term>
    umulh x<row_term>, x<real9>, x<row_scalar>
    adcs x<acc11>, x<acc11>, x<row_term>
    umulh x<row_term>, x<real10>, x<row_scalar>
    adc x<acc0>, x<acc0>, x<row_term>
    mul x<row_scalar>, x<acc1>, x2
    umulh x<row_term>, x<acc1>, x2
    adds x<acc11>, x<acc11>, x<row_scalar>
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
    adcs x<acc7>, x<acc7>, x<row_term>
    mul x<row_term>, x<real6>, x<row_scalar>
    adcs x<acc8>, x<acc8>, x<row_term>
    mul x<row_term>, x<real7>, x<row_scalar>
    adcs x<acc9>, x<acc9>, x<row_term>
    mul x<row_term>, x<real8>, x<row_scalar>
    adcs x<acc10>, x<acc10>, x<row_term>
    mul x<row_term>, x<real9>, x<row_scalar>
    adcs x<acc11>, x<acc11>, x<row_term>
    mul x<row_term>, x<real10>, x<row_scalar>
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
    adcs x<acc7>, x<acc7>, x<row_term>
    umulh x<row_term>, x<real5>, x<row_scalar>
    adcs x<acc8>, x<acc8>, x<row_term>
    umulh x<row_term>, x<real6>, x<row_scalar>
    adcs x<acc9>, x<acc9>, x<row_term>
    umulh x<row_term>, x<real7>, x<row_scalar>
    adcs x<acc10>, x<acc10>, x<row_term>
    umulh x<row_term>, x<real8>, x<row_scalar>
    adcs x<acc11>, x<acc11>, x<row_term>
    umulh x<row_term>, x<real9>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    umulh x<row_term>, x<real10>, x<row_scalar>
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
    adcs x<acc7>, x<acc7>, x<row_term>
    mul x<row_term>, x<real5>, x<row_scalar>
    adcs x<acc8>, x<acc8>, x<row_term>
    mul x<row_term>, x<real6>, x<row_scalar>
    adcs x<acc9>, x<acc9>, x<row_term>
    mul x<row_term>, x<real7>, x<row_scalar>
    adcs x<acc10>, x<acc10>, x<row_term>
    mul x<row_term>, x<real8>, x<row_scalar>
    adcs x<acc11>, x<acc11>, x<row_term>
    mul x<row_term>, x<real9>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    mul x<row_term>, x<real10>, x<row_scalar>
    adcs x<acc1>, x<acc1>, x<row_term>
    adc x<acc2>, xzr, xzr
    umulh x<row_term>, x<real0>, x<row_scalar>
    adds x<acc4>, x<acc4>, x<row_term>
    umulh x<row_term>, x<real1>, x<row_scalar>
    adcs x<acc5>, x<acc5>, x<row_term>
    umulh x<row_term>, x<real2>, x<row_scalar>
    adcs x<acc6>, x<acc6>, x<row_term>
    umulh x<row_term>, x<real3>, x<row_scalar>
    adcs x<acc7>, x<acc7>, x<row_term>
    umulh x<row_term>, x<real4>, x<row_scalar>
    adcs x<acc8>, x<acc8>, x<row_term>
    umulh x<row_term>, x<real5>, x<row_scalar>
    adcs x<acc9>, x<acc9>, x<row_term>
    umulh x<row_term>, x<real6>, x<row_scalar>
    adcs x<acc10>, x<acc10>, x<row_term>
    umulh x<row_term>, x<real7>, x<row_scalar>
    adcs x<acc11>, x<acc11>, x<row_term>
    umulh x<row_term>, x<real8>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    umulh x<row_term>, x<real9>, x<row_scalar>
    adcs x<acc1>, x<acc1>, x<row_term>
    umulh x<row_term>, x<real10>, x<row_scalar>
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
    adcs x<acc7>, x<acc7>, x<row_term>
    mul x<row_term>, x<real4>, x<row_scalar>
    adcs x<acc8>, x<acc8>, x<row_term>
    mul x<row_term>, x<real5>, x<row_scalar>
    adcs x<acc9>, x<acc9>, x<row_term>
    mul x<row_term>, x<real6>, x<row_scalar>
    adcs x<acc10>, x<acc10>, x<row_term>
    mul x<row_term>, x<real7>, x<row_scalar>
    adcs x<acc11>, x<acc11>, x<row_term>
    mul x<row_term>, x<real8>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    mul x<row_term>, x<real9>, x<row_scalar>
    adcs x<acc1>, x<acc1>, x<row_term>
    mul x<row_term>, x<real10>, x<row_scalar>
    adcs x<acc2>, x<acc2>, x<row_term>
    adc x<acc3>, xzr, xzr
    umulh x<row_term>, x<real0>, x<row_scalar>
    adds x<acc5>, x<acc5>, x<row_term>
    umulh x<row_term>, x<real1>, x<row_scalar>
    adcs x<acc6>, x<acc6>, x<row_term>
    umulh x<row_term>, x<real2>, x<row_scalar>
    adcs x<acc7>, x<acc7>, x<row_term>
    umulh x<row_term>, x<real3>, x<row_scalar>
    adcs x<acc8>, x<acc8>, x<row_term>
    umulh x<row_term>, x<real4>, x<row_scalar>
    adcs x<acc9>, x<acc9>, x<row_term>
    umulh x<row_term>, x<real5>, x<row_scalar>
    adcs x<acc10>, x<acc10>, x<row_term>
    umulh x<row_term>, x<real6>, x<row_scalar>
    adcs x<acc11>, x<acc11>, x<row_term>
    umulh x<row_term>, x<real7>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    umulh x<row_term>, x<real8>, x<row_scalar>
    adcs x<acc1>, x<acc1>, x<row_term>
    umulh x<row_term>, x<real9>, x<row_scalar>
    adcs x<acc2>, x<acc2>, x<row_term>
    umulh x<row_term>, x<real10>, x<row_scalar>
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
    adcs x<acc7>, x<acc7>, x<row_term>
    mul x<row_term>, x<real3>, x<row_scalar>
    adcs x<acc8>, x<acc8>, x<row_term>
    mul x<row_term>, x<real4>, x<row_scalar>
    adcs x<acc9>, x<acc9>, x<row_term>
    mul x<row_term>, x<real5>, x<row_scalar>
    adcs x<acc10>, x<acc10>, x<row_term>
    mul x<row_term>, x<real6>, x<row_scalar>
    adcs x<acc11>, x<acc11>, x<row_term>
    mul x<row_term>, x<real7>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    mul x<row_term>, x<real8>, x<row_scalar>
    adcs x<acc1>, x<acc1>, x<row_term>
    mul x<row_term>, x<real9>, x<row_scalar>
    adcs x<acc2>, x<acc2>, x<row_term>
    mul x<row_term>, x<real10>, x<row_scalar>
    adcs x<acc3>, x<acc3>, x<row_term>
    adc x<acc4>, xzr, xzr
    umulh x<row_term>, x<real0>, x<row_scalar>
    adds x<acc6>, x<acc6>, x<row_term>
    umulh x<row_term>, x<real1>, x<row_scalar>
    adcs x<acc7>, x<acc7>, x<row_term>
    umulh x<row_term>, x<real2>, x<row_scalar>
    adcs x<acc8>, x<acc8>, x<row_term>
    umulh x<row_term>, x<real3>, x<row_scalar>
    adcs x<acc9>, x<acc9>, x<row_term>
    umulh x<row_term>, x<real4>, x<row_scalar>
    adcs x<acc10>, x<acc10>, x<row_term>
    umulh x<row_term>, x<real5>, x<row_scalar>
    adcs x<acc11>, x<acc11>, x<row_term>
    umulh x<row_term>, x<real6>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    umulh x<row_term>, x<real7>, x<row_scalar>
    adcs x<acc1>, x<acc1>, x<row_term>
    umulh x<row_term>, x<real8>, x<row_scalar>
    adcs x<acc2>, x<acc2>, x<row_term>
    umulh x<row_term>, x<real9>, x<row_scalar>
    adcs x<acc3>, x<acc3>, x<row_term>
    umulh x<row_term>, x<real10>, x<row_scalar>
    adc x<acc4>, x<acc4>, x<row_term>
    mul x<row_scalar>, x<acc5>, x2
    umulh x<row_term>, x<acc5>, x2
    adds x<acc3>, x<acc3>, x<row_scalar>
    adc x<acc4>, x<acc4>, x<row_term>
    // Stream limb 6 and apply a one-word REDC step.
    umov x<row_scalar>, v<sum3>.d[0]
    mul x<row_term>, x<real0>, x<row_scalar>
    adds x<acc6>, x<acc6>, x<row_term>
    mul x<row_term>, x<real1>, x<row_scalar>
    adcs x<acc7>, x<acc7>, x<row_term>
    mul x<row_term>, x<real2>, x<row_scalar>
    adcs x<acc8>, x<acc8>, x<row_term>
    mul x<row_term>, x<real3>, x<row_scalar>
    adcs x<acc9>, x<acc9>, x<row_term>
    mul x<row_term>, x<real4>, x<row_scalar>
    adcs x<acc10>, x<acc10>, x<row_term>
    mul x<row_term>, x<real5>, x<row_scalar>
    adcs x<acc11>, x<acc11>, x<row_term>
    mul x<row_term>, x<real6>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    mul x<row_term>, x<real7>, x<row_scalar>
    adcs x<acc1>, x<acc1>, x<row_term>
    mul x<row_term>, x<real8>, x<row_scalar>
    adcs x<acc2>, x<acc2>, x<row_term>
    mul x<row_term>, x<real9>, x<row_scalar>
    adcs x<acc3>, x<acc3>, x<row_term>
    mul x<row_term>, x<real10>, x<row_scalar>
    adcs x<acc4>, x<acc4>, x<row_term>
    adc x<acc5>, xzr, xzr
    umulh x<row_term>, x<real0>, x<row_scalar>
    adds x<acc7>, x<acc7>, x<row_term>
    umulh x<row_term>, x<real1>, x<row_scalar>
    adcs x<acc8>, x<acc8>, x<row_term>
    umulh x<row_term>, x<real2>, x<row_scalar>
    adcs x<acc9>, x<acc9>, x<row_term>
    umulh x<row_term>, x<real3>, x<row_scalar>
    adcs x<acc10>, x<acc10>, x<row_term>
    umulh x<row_term>, x<real4>, x<row_scalar>
    adcs x<acc11>, x<acc11>, x<row_term>
    umulh x<row_term>, x<real5>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    umulh x<row_term>, x<real6>, x<row_scalar>
    adcs x<acc1>, x<acc1>, x<row_term>
    umulh x<row_term>, x<real7>, x<row_scalar>
    adcs x<acc2>, x<acc2>, x<row_term>
    umulh x<row_term>, x<real8>, x<row_scalar>
    adcs x<acc3>, x<acc3>, x<row_term>
    umulh x<row_term>, x<real9>, x<row_scalar>
    adcs x<acc4>, x<acc4>, x<row_term>
    umulh x<row_term>, x<real10>, x<row_scalar>
    adc x<acc5>, x<acc5>, x<row_term>
    mul x<row_scalar>, x<acc6>, x2
    umulh x<row_term>, x<acc6>, x2
    adds x<acc4>, x<acc4>, x<row_scalar>
    adc x<acc5>, x<acc5>, x<row_term>
    // Stream limb 7 and apply a one-word REDC step.
    umov x<row_scalar>, v<sum3>.d[1]
    mul x<row_term>, x<real0>, x<row_scalar>
    adds x<acc7>, x<acc7>, x<row_term>
    mul x<row_term>, x<real1>, x<row_scalar>
    adcs x<acc8>, x<acc8>, x<row_term>
    mul x<row_term>, x<real2>, x<row_scalar>
    adcs x<acc9>, x<acc9>, x<row_term>
    mul x<row_term>, x<real3>, x<row_scalar>
    adcs x<acc10>, x<acc10>, x<row_term>
    mul x<row_term>, x<real4>, x<row_scalar>
    adcs x<acc11>, x<acc11>, x<row_term>
    mul x<row_term>, x<real5>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    mul x<row_term>, x<real6>, x<row_scalar>
    adcs x<acc1>, x<acc1>, x<row_term>
    mul x<row_term>, x<real7>, x<row_scalar>
    adcs x<acc2>, x<acc2>, x<row_term>
    mul x<row_term>, x<real8>, x<row_scalar>
    adcs x<acc3>, x<acc3>, x<row_term>
    mul x<row_term>, x<real9>, x<row_scalar>
    adcs x<acc4>, x<acc4>, x<row_term>
    mul x<row_term>, x<real10>, x<row_scalar>
    adcs x<acc5>, x<acc5>, x<row_term>
    adc x<acc6>, xzr, xzr
    umulh x<row_term>, x<real0>, x<row_scalar>
    adds x<acc8>, x<acc8>, x<row_term>
    umulh x<row_term>, x<real1>, x<row_scalar>
    adcs x<acc9>, x<acc9>, x<row_term>
    umulh x<row_term>, x<real2>, x<row_scalar>
    adcs x<acc10>, x<acc10>, x<row_term>
    umulh x<row_term>, x<real3>, x<row_scalar>
    adcs x<acc11>, x<acc11>, x<row_term>
    umulh x<row_term>, x<real4>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    umulh x<row_term>, x<real5>, x<row_scalar>
    adcs x<acc1>, x<acc1>, x<row_term>
    umulh x<row_term>, x<real6>, x<row_scalar>
    adcs x<acc2>, x<acc2>, x<row_term>
    umulh x<row_term>, x<real7>, x<row_scalar>
    adcs x<acc3>, x<acc3>, x<row_term>
    umulh x<row_term>, x<real8>, x<row_scalar>
    adcs x<acc4>, x<acc4>, x<row_term>
    umulh x<row_term>, x<real9>, x<row_scalar>
    adcs x<acc5>, x<acc5>, x<row_term>
    umulh x<row_term>, x<real10>, x<row_scalar>
    adc x<acc6>, x<acc6>, x<row_term>
    mul x<row_scalar>, x<acc7>, x2
    umulh x<row_term>, x<acc7>, x2
    adds x<acc5>, x<acc5>, x<row_scalar>
    adc x<acc6>, x<acc6>, x<row_term>
    // Stream limb 8 and apply a one-word REDC step.
    umov x<row_scalar>, v<sum4>.d[0]
    mul x<row_term>, x<real0>, x<row_scalar>
    adds x<acc8>, x<acc8>, x<row_term>
    mul x<row_term>, x<real1>, x<row_scalar>
    adcs x<acc9>, x<acc9>, x<row_term>
    mul x<row_term>, x<real2>, x<row_scalar>
    adcs x<acc10>, x<acc10>, x<row_term>
    mul x<row_term>, x<real3>, x<row_scalar>
    adcs x<acc11>, x<acc11>, x<row_term>
    mul x<row_term>, x<real4>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    mul x<row_term>, x<real5>, x<row_scalar>
    adcs x<acc1>, x<acc1>, x<row_term>
    mul x<row_term>, x<real6>, x<row_scalar>
    adcs x<acc2>, x<acc2>, x<row_term>
    mul x<row_term>, x<real7>, x<row_scalar>
    adcs x<acc3>, x<acc3>, x<row_term>
    mul x<row_term>, x<real8>, x<row_scalar>
    adcs x<acc4>, x<acc4>, x<row_term>
    mul x<row_term>, x<real9>, x<row_scalar>
    adcs x<acc5>, x<acc5>, x<row_term>
    mul x<row_term>, x<real10>, x<row_scalar>
    adcs x<acc6>, x<acc6>, x<row_term>
    adc x<acc7>, xzr, xzr
    umulh x<row_term>, x<real0>, x<row_scalar>
    adds x<acc9>, x<acc9>, x<row_term>
    umulh x<row_term>, x<real1>, x<row_scalar>
    adcs x<acc10>, x<acc10>, x<row_term>
    umulh x<row_term>, x<real2>, x<row_scalar>
    adcs x<acc11>, x<acc11>, x<row_term>
    umulh x<row_term>, x<real3>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    umulh x<row_term>, x<real4>, x<row_scalar>
    adcs x<acc1>, x<acc1>, x<row_term>
    umulh x<row_term>, x<real5>, x<row_scalar>
    adcs x<acc2>, x<acc2>, x<row_term>
    umulh x<row_term>, x<real6>, x<row_scalar>
    adcs x<acc3>, x<acc3>, x<row_term>
    umulh x<row_term>, x<real7>, x<row_scalar>
    adcs x<acc4>, x<acc4>, x<row_term>
    umulh x<row_term>, x<real8>, x<row_scalar>
    adcs x<acc5>, x<acc5>, x<row_term>
    umulh x<row_term>, x<real9>, x<row_scalar>
    adcs x<acc6>, x<acc6>, x<row_term>
    umulh x<row_term>, x<real10>, x<row_scalar>
    adc x<acc7>, x<acc7>, x<row_term>
    mul x<row_scalar>, x<acc8>, x2
    umulh x<row_term>, x<acc8>, x2
    adds x<acc6>, x<acc6>, x<row_scalar>
    adc x<acc7>, x<acc7>, x<row_term>
    // Stream limb 9 and apply a one-word REDC step.
    umov x<row_scalar>, v<sum4>.d[1]
    mul x<row_term>, x<real0>, x<row_scalar>
    adds x<acc9>, x<acc9>, x<row_term>
    mul x<row_term>, x<real1>, x<row_scalar>
    adcs x<acc10>, x<acc10>, x<row_term>
    mul x<row_term>, x<real2>, x<row_scalar>
    adcs x<acc11>, x<acc11>, x<row_term>
    mul x<row_term>, x<real3>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    mul x<row_term>, x<real4>, x<row_scalar>
    adcs x<acc1>, x<acc1>, x<row_term>
    mul x<row_term>, x<real5>, x<row_scalar>
    adcs x<acc2>, x<acc2>, x<row_term>
    mul x<row_term>, x<real6>, x<row_scalar>
    adcs x<acc3>, x<acc3>, x<row_term>
    mul x<row_term>, x<real7>, x<row_scalar>
    adcs x<acc4>, x<acc4>, x<row_term>
    mul x<row_term>, x<real8>, x<row_scalar>
    adcs x<acc5>, x<acc5>, x<row_term>
    mul x<row_term>, x<real9>, x<row_scalar>
    adcs x<acc6>, x<acc6>, x<row_term>
    mul x<row_term>, x<real10>, x<row_scalar>
    adcs x<acc7>, x<acc7>, x<row_term>
    adc x<acc8>, xzr, xzr
    umulh x<row_term>, x<real0>, x<row_scalar>
    adds x<acc10>, x<acc10>, x<row_term>
    umulh x<row_term>, x<real1>, x<row_scalar>
    adcs x<acc11>, x<acc11>, x<row_term>
    umulh x<row_term>, x<real2>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    umulh x<row_term>, x<real3>, x<row_scalar>
    adcs x<acc1>, x<acc1>, x<row_term>
    umulh x<row_term>, x<real4>, x<row_scalar>
    adcs x<acc2>, x<acc2>, x<row_term>
    umulh x<row_term>, x<real5>, x<row_scalar>
    adcs x<acc3>, x<acc3>, x<row_term>
    umulh x<row_term>, x<real6>, x<row_scalar>
    adcs x<acc4>, x<acc4>, x<row_term>
    umulh x<row_term>, x<real7>, x<row_scalar>
    adcs x<acc5>, x<acc5>, x<row_term>
    umulh x<row_term>, x<real8>, x<row_scalar>
    adcs x<acc6>, x<acc6>, x<row_term>
    umulh x<row_term>, x<real9>, x<row_scalar>
    adcs x<acc7>, x<acc7>, x<row_term>
    umulh x<row_term>, x<real10>, x<row_scalar>
    adc x<acc8>, x<acc8>, x<row_term>
    mul x<row_scalar>, x<acc9>, x2
    umulh x<row_term>, x<acc9>, x2
    adds x<acc7>, x<acc7>, x<row_scalar>
    adc x<acc8>, x<acc8>, x<row_term>
    // Stream limb 10 and apply a one-word REDC step.
    umov x<row_scalar>, v<sum5>.d[0]
    mul x<row_term>, x<real0>, x<row_scalar>
    adds x<acc10>, x<acc10>, x<row_term>
    mul x<row_term>, x<real1>, x<row_scalar>
    adcs x<acc11>, x<acc11>, x<row_term>
    mul x<row_term>, x<real2>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    mul x<row_term>, x<real3>, x<row_scalar>
    adcs x<acc1>, x<acc1>, x<row_term>
    mul x<row_term>, x<real4>, x<row_scalar>
    adcs x<acc2>, x<acc2>, x<row_term>
    mul x<row_term>, x<real5>, x<row_scalar>
    adcs x<acc3>, x<acc3>, x<row_term>
    mul x<row_term>, x<real6>, x<row_scalar>
    adcs x<acc4>, x<acc4>, x<row_term>
    mul x<row_term>, x<real7>, x<row_scalar>
    adcs x<acc5>, x<acc5>, x<row_term>
    mul x<row_term>, x<real8>, x<row_scalar>
    adcs x<acc6>, x<acc6>, x<row_term>
    mul x<row_term>, x<real9>, x<row_scalar>
    adcs x<acc7>, x<acc7>, x<row_term>
    mul x<row_term>, x<real10>, x<row_scalar>
    adcs x<acc8>, x<acc8>, x<row_term>
    adc x<acc9>, xzr, xzr
    umulh x<row_term>, x<real0>, x<row_scalar>
    adds x<acc11>, x<acc11>, x<row_term>
    umulh x<row_term>, x<real1>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    umulh x<row_term>, x<real2>, x<row_scalar>
    adcs x<acc1>, x<acc1>, x<row_term>
    umulh x<row_term>, x<real3>, x<row_scalar>
    adcs x<acc2>, x<acc2>, x<row_term>
    umulh x<row_term>, x<real4>, x<row_scalar>
    adcs x<acc3>, x<acc3>, x<row_term>
    umulh x<row_term>, x<real5>, x<row_scalar>
    adcs x<acc4>, x<acc4>, x<row_term>
    umulh x<row_term>, x<real6>, x<row_scalar>
    adcs x<acc5>, x<acc5>, x<row_term>
    umulh x<row_term>, x<real7>, x<row_scalar>
    adcs x<acc6>, x<acc6>, x<row_term>
    umulh x<row_term>, x<real8>, x<row_scalar>
    adcs x<acc7>, x<acc7>, x<row_term>
    umulh x<row_term>, x<real9>, x<row_scalar>
    adcs x<acc8>, x<acc8>, x<row_term>
    umulh x<row_term>, x<real10>, x<row_scalar>
    adc x<acc9>, x<acc9>, x<row_term>
    mul x<row_scalar>, x<acc10>, x2
    umulh x<row_term>, x<acc10>, x2
    adds x<acc8>, x<acc8>, x<row_scalar>
    adc x<acc9>, x<acc9>, x<row_term>
    ldp x<real0>, x<real1>, [x1, #88] // @slothy:reads=[field_buffers]
    ldp x<real2>, x<real3>, [x1, #104] // @slothy:reads=[field_buffers]
    ldp x<real4>, x<real5>, [x1, #120] // @slothy:reads=[field_buffers]
    ldp x<real6>, x<real7>, [x1, #136] // @slothy:reads=[field_buffers]
    ldp x<real8>, x<real9>, [x1, #152] // @slothy:reads=[field_buffers]
    ldr x<real10>, [x1, #168] // @slothy:reads=[field_buffers]
    and x<row_term>, x<acc11>, x<acc0>
    and x<row_term>, x<row_term>, x<acc1>
    and x<row_term>, x<row_term>, x<acc2>
    and x<row_term>, x<row_term>, x<acc3>
    and x<row_term>, x<row_term>, x<acc4>
    and x<row_term>, x<row_term>, x<acc5>
    and x<row_term>, x<row_term>, x<acc6>
    and x<row_term>, x<row_term>, x<acc7>
    and x<row_term>, x<row_term>, x<acc8>
    adds x<row_term>, x<row_term>, #1
    adc x<row_scalar>, x<acc9>, xzr
    subs x<row_scalar>, x<row_scalar>, x2
    csel x<acc9>, x<row_scalar>, x<acc9>, cs
    adcs x<acc11>, x<acc11>, xzr
    adcs x<acc0>, x<acc0>, xzr
    adcs x<acc1>, x<acc1>, xzr
    adcs x<acc2>, x<acc2>, xzr
    adcs x<acc3>, x<acc3>, xzr
    adcs x<acc4>, x<acc4>, xzr
    adcs x<acc5>, x<acc5>, xzr
    adcs x<acc6>, x<acc6>, xzr
    adcs x<acc7>, x<acc7>, xzr
    adc x<acc8>, x<acc8>, xzr
    stp x<acc11>, x<acc0>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<acc1>, x<acc2>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<acc3>, x<acc4>, [x0, #32] // @slothy:writes=[field_buffers]
    stp x<acc5>, x<acc6>, [x0, #48] // @slothy:writes=[field_buffers]
    stp x<acc7>, x<acc8>, [x0, #64] // @slothy:writes=[field_buffers]
    str x<acc9>, [x0, #80] // @slothy:writes=[field_buffers]
    // Stream limb 0 and apply a one-word REDC step.
    umov x<row_scalar>, v<twice0>.d[0]
    mul x<acc0>, x<real0>, x<row_scalar>
    mul x<acc1>, x<real1>, x<row_scalar>
    mul x<acc2>, x<real2>, x<row_scalar>
    mul x<acc3>, x<real3>, x<row_scalar>
    mul x<acc4>, x<real4>, x<row_scalar>
    mul x<acc5>, x<real5>, x<row_scalar>
    mul x<acc6>, x<real6>, x<row_scalar>
    mul x<acc7>, x<real7>, x<row_scalar>
    mul x<acc8>, x<real8>, x<row_scalar>
    mul x<acc9>, x<real9>, x<row_scalar>
    mul x<acc10>, x<real10>, x<row_scalar>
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
    umulh x<row_term>, x<real5>, x<row_scalar>
    adcs x<acc6>, x<acc6>, x<row_term>
    umulh x<row_term>, x<real6>, x<row_scalar>
    adcs x<acc7>, x<acc7>, x<row_term>
    umulh x<row_term>, x<real7>, x<row_scalar>
    adcs x<acc8>, x<acc8>, x<row_term>
    umulh x<row_term>, x<real8>, x<row_scalar>
    adcs x<acc9>, x<acc9>, x<row_term>
    umulh x<row_term>, x<real9>, x<row_scalar>
    adcs x<acc10>, x<acc10>, x<row_term>
    umulh x<acc11>, x<real10>, x<row_scalar>
    adc x<acc11>, x<acc11>, xzr
    mul x<row_scalar>, x<acc0>, x2
    umulh x<row_term>, x<acc0>, x2
    adds x<acc10>, x<acc10>, x<row_scalar>
    adc x<acc11>, x<acc11>, x<row_term>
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
    mul x<row_term>, x<real6>, x<row_scalar>
    adcs x<acc7>, x<acc7>, x<row_term>
    mul x<row_term>, x<real7>, x<row_scalar>
    adcs x<acc8>, x<acc8>, x<row_term>
    mul x<row_term>, x<real8>, x<row_scalar>
    adcs x<acc9>, x<acc9>, x<row_term>
    mul x<row_term>, x<real9>, x<row_scalar>
    adcs x<acc10>, x<acc10>, x<row_term>
    mul x<row_term>, x<real10>, x<row_scalar>
    adcs x<acc11>, x<acc11>, x<row_term>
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
    adcs x<acc7>, x<acc7>, x<row_term>
    umulh x<row_term>, x<real6>, x<row_scalar>
    adcs x<acc8>, x<acc8>, x<row_term>
    umulh x<row_term>, x<real7>, x<row_scalar>
    adcs x<acc9>, x<acc9>, x<row_term>
    umulh x<row_term>, x<real8>, x<row_scalar>
    adcs x<acc10>, x<acc10>, x<row_term>
    umulh x<row_term>, x<real9>, x<row_scalar>
    adcs x<acc11>, x<acc11>, x<row_term>
    umulh x<row_term>, x<real10>, x<row_scalar>
    adc x<acc0>, x<acc0>, x<row_term>
    mul x<row_scalar>, x<acc1>, x2
    umulh x<row_term>, x<acc1>, x2
    adds x<acc11>, x<acc11>, x<row_scalar>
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
    adcs x<acc7>, x<acc7>, x<row_term>
    mul x<row_term>, x<real6>, x<row_scalar>
    adcs x<acc8>, x<acc8>, x<row_term>
    mul x<row_term>, x<real7>, x<row_scalar>
    adcs x<acc9>, x<acc9>, x<row_term>
    mul x<row_term>, x<real8>, x<row_scalar>
    adcs x<acc10>, x<acc10>, x<row_term>
    mul x<row_term>, x<real9>, x<row_scalar>
    adcs x<acc11>, x<acc11>, x<row_term>
    mul x<row_term>, x<real10>, x<row_scalar>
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
    adcs x<acc7>, x<acc7>, x<row_term>
    umulh x<row_term>, x<real5>, x<row_scalar>
    adcs x<acc8>, x<acc8>, x<row_term>
    umulh x<row_term>, x<real6>, x<row_scalar>
    adcs x<acc9>, x<acc9>, x<row_term>
    umulh x<row_term>, x<real7>, x<row_scalar>
    adcs x<acc10>, x<acc10>, x<row_term>
    umulh x<row_term>, x<real8>, x<row_scalar>
    adcs x<acc11>, x<acc11>, x<row_term>
    umulh x<row_term>, x<real9>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    umulh x<row_term>, x<real10>, x<row_scalar>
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
    adcs x<acc7>, x<acc7>, x<row_term>
    mul x<row_term>, x<real5>, x<row_scalar>
    adcs x<acc8>, x<acc8>, x<row_term>
    mul x<row_term>, x<real6>, x<row_scalar>
    adcs x<acc9>, x<acc9>, x<row_term>
    mul x<row_term>, x<real7>, x<row_scalar>
    adcs x<acc10>, x<acc10>, x<row_term>
    mul x<row_term>, x<real8>, x<row_scalar>
    adcs x<acc11>, x<acc11>, x<row_term>
    mul x<row_term>, x<real9>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    mul x<row_term>, x<real10>, x<row_scalar>
    adcs x<acc1>, x<acc1>, x<row_term>
    adc x<acc2>, xzr, xzr
    umulh x<row_term>, x<real0>, x<row_scalar>
    adds x<acc4>, x<acc4>, x<row_term>
    umulh x<row_term>, x<real1>, x<row_scalar>
    adcs x<acc5>, x<acc5>, x<row_term>
    umulh x<row_term>, x<real2>, x<row_scalar>
    adcs x<acc6>, x<acc6>, x<row_term>
    umulh x<row_term>, x<real3>, x<row_scalar>
    adcs x<acc7>, x<acc7>, x<row_term>
    umulh x<row_term>, x<real4>, x<row_scalar>
    adcs x<acc8>, x<acc8>, x<row_term>
    umulh x<row_term>, x<real5>, x<row_scalar>
    adcs x<acc9>, x<acc9>, x<row_term>
    umulh x<row_term>, x<real6>, x<row_scalar>
    adcs x<acc10>, x<acc10>, x<row_term>
    umulh x<row_term>, x<real7>, x<row_scalar>
    adcs x<acc11>, x<acc11>, x<row_term>
    umulh x<row_term>, x<real8>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    umulh x<row_term>, x<real9>, x<row_scalar>
    adcs x<acc1>, x<acc1>, x<row_term>
    umulh x<row_term>, x<real10>, x<row_scalar>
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
    adcs x<acc7>, x<acc7>, x<row_term>
    mul x<row_term>, x<real4>, x<row_scalar>
    adcs x<acc8>, x<acc8>, x<row_term>
    mul x<row_term>, x<real5>, x<row_scalar>
    adcs x<acc9>, x<acc9>, x<row_term>
    mul x<row_term>, x<real6>, x<row_scalar>
    adcs x<acc10>, x<acc10>, x<row_term>
    mul x<row_term>, x<real7>, x<row_scalar>
    adcs x<acc11>, x<acc11>, x<row_term>
    mul x<row_term>, x<real8>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    mul x<row_term>, x<real9>, x<row_scalar>
    adcs x<acc1>, x<acc1>, x<row_term>
    mul x<row_term>, x<real10>, x<row_scalar>
    adcs x<acc2>, x<acc2>, x<row_term>
    adc x<acc3>, xzr, xzr
    umulh x<row_term>, x<real0>, x<row_scalar>
    adds x<acc5>, x<acc5>, x<row_term>
    umulh x<row_term>, x<real1>, x<row_scalar>
    adcs x<acc6>, x<acc6>, x<row_term>
    umulh x<row_term>, x<real2>, x<row_scalar>
    adcs x<acc7>, x<acc7>, x<row_term>
    umulh x<row_term>, x<real3>, x<row_scalar>
    adcs x<acc8>, x<acc8>, x<row_term>
    umulh x<row_term>, x<real4>, x<row_scalar>
    adcs x<acc9>, x<acc9>, x<row_term>
    umulh x<row_term>, x<real5>, x<row_scalar>
    adcs x<acc10>, x<acc10>, x<row_term>
    umulh x<row_term>, x<real6>, x<row_scalar>
    adcs x<acc11>, x<acc11>, x<row_term>
    umulh x<row_term>, x<real7>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    umulh x<row_term>, x<real8>, x<row_scalar>
    adcs x<acc1>, x<acc1>, x<row_term>
    umulh x<row_term>, x<real9>, x<row_scalar>
    adcs x<acc2>, x<acc2>, x<row_term>
    umulh x<row_term>, x<real10>, x<row_scalar>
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
    adcs x<acc7>, x<acc7>, x<row_term>
    mul x<row_term>, x<real3>, x<row_scalar>
    adcs x<acc8>, x<acc8>, x<row_term>
    mul x<row_term>, x<real4>, x<row_scalar>
    adcs x<acc9>, x<acc9>, x<row_term>
    mul x<row_term>, x<real5>, x<row_scalar>
    adcs x<acc10>, x<acc10>, x<row_term>
    mul x<row_term>, x<real6>, x<row_scalar>
    adcs x<acc11>, x<acc11>, x<row_term>
    mul x<row_term>, x<real7>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    mul x<row_term>, x<real8>, x<row_scalar>
    adcs x<acc1>, x<acc1>, x<row_term>
    mul x<row_term>, x<real9>, x<row_scalar>
    adcs x<acc2>, x<acc2>, x<row_term>
    mul x<row_term>, x<real10>, x<row_scalar>
    adcs x<acc3>, x<acc3>, x<row_term>
    adc x<acc4>, xzr, xzr
    umulh x<row_term>, x<real0>, x<row_scalar>
    adds x<acc6>, x<acc6>, x<row_term>
    umulh x<row_term>, x<real1>, x<row_scalar>
    adcs x<acc7>, x<acc7>, x<row_term>
    umulh x<row_term>, x<real2>, x<row_scalar>
    adcs x<acc8>, x<acc8>, x<row_term>
    umulh x<row_term>, x<real3>, x<row_scalar>
    adcs x<acc9>, x<acc9>, x<row_term>
    umulh x<row_term>, x<real4>, x<row_scalar>
    adcs x<acc10>, x<acc10>, x<row_term>
    umulh x<row_term>, x<real5>, x<row_scalar>
    adcs x<acc11>, x<acc11>, x<row_term>
    umulh x<row_term>, x<real6>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    umulh x<row_term>, x<real7>, x<row_scalar>
    adcs x<acc1>, x<acc1>, x<row_term>
    umulh x<row_term>, x<real8>, x<row_scalar>
    adcs x<acc2>, x<acc2>, x<row_term>
    umulh x<row_term>, x<real9>, x<row_scalar>
    adcs x<acc3>, x<acc3>, x<row_term>
    umulh x<row_term>, x<real10>, x<row_scalar>
    adc x<acc4>, x<acc4>, x<row_term>
    mul x<row_scalar>, x<acc5>, x2
    umulh x<row_term>, x<acc5>, x2
    adds x<acc3>, x<acc3>, x<row_scalar>
    adc x<acc4>, x<acc4>, x<row_term>
    // Stream limb 6 and apply a one-word REDC step.
    umov x<row_scalar>, v<twice3>.d[0]
    mul x<row_term>, x<real0>, x<row_scalar>
    adds x<acc6>, x<acc6>, x<row_term>
    mul x<row_term>, x<real1>, x<row_scalar>
    adcs x<acc7>, x<acc7>, x<row_term>
    mul x<row_term>, x<real2>, x<row_scalar>
    adcs x<acc8>, x<acc8>, x<row_term>
    mul x<row_term>, x<real3>, x<row_scalar>
    adcs x<acc9>, x<acc9>, x<row_term>
    mul x<row_term>, x<real4>, x<row_scalar>
    adcs x<acc10>, x<acc10>, x<row_term>
    mul x<row_term>, x<real5>, x<row_scalar>
    adcs x<acc11>, x<acc11>, x<row_term>
    mul x<row_term>, x<real6>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    mul x<row_term>, x<real7>, x<row_scalar>
    adcs x<acc1>, x<acc1>, x<row_term>
    mul x<row_term>, x<real8>, x<row_scalar>
    adcs x<acc2>, x<acc2>, x<row_term>
    mul x<row_term>, x<real9>, x<row_scalar>
    adcs x<acc3>, x<acc3>, x<row_term>
    mul x<row_term>, x<real10>, x<row_scalar>
    adcs x<acc4>, x<acc4>, x<row_term>
    adc x<acc5>, xzr, xzr
    umulh x<row_term>, x<real0>, x<row_scalar>
    adds x<acc7>, x<acc7>, x<row_term>
    umulh x<row_term>, x<real1>, x<row_scalar>
    adcs x<acc8>, x<acc8>, x<row_term>
    umulh x<row_term>, x<real2>, x<row_scalar>
    adcs x<acc9>, x<acc9>, x<row_term>
    umulh x<row_term>, x<real3>, x<row_scalar>
    adcs x<acc10>, x<acc10>, x<row_term>
    umulh x<row_term>, x<real4>, x<row_scalar>
    adcs x<acc11>, x<acc11>, x<row_term>
    umulh x<row_term>, x<real5>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    umulh x<row_term>, x<real6>, x<row_scalar>
    adcs x<acc1>, x<acc1>, x<row_term>
    umulh x<row_term>, x<real7>, x<row_scalar>
    adcs x<acc2>, x<acc2>, x<row_term>
    umulh x<row_term>, x<real8>, x<row_scalar>
    adcs x<acc3>, x<acc3>, x<row_term>
    umulh x<row_term>, x<real9>, x<row_scalar>
    adcs x<acc4>, x<acc4>, x<row_term>
    umulh x<row_term>, x<real10>, x<row_scalar>
    adc x<acc5>, x<acc5>, x<row_term>
    mul x<row_scalar>, x<acc6>, x2
    umulh x<row_term>, x<acc6>, x2
    adds x<acc4>, x<acc4>, x<row_scalar>
    adc x<acc5>, x<acc5>, x<row_term>
    // Stream limb 7 and apply a one-word REDC step.
    umov x<row_scalar>, v<twice3>.d[1]
    mul x<row_term>, x<real0>, x<row_scalar>
    adds x<acc7>, x<acc7>, x<row_term>
    mul x<row_term>, x<real1>, x<row_scalar>
    adcs x<acc8>, x<acc8>, x<row_term>
    mul x<row_term>, x<real2>, x<row_scalar>
    adcs x<acc9>, x<acc9>, x<row_term>
    mul x<row_term>, x<real3>, x<row_scalar>
    adcs x<acc10>, x<acc10>, x<row_term>
    mul x<row_term>, x<real4>, x<row_scalar>
    adcs x<acc11>, x<acc11>, x<row_term>
    mul x<row_term>, x<real5>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    mul x<row_term>, x<real6>, x<row_scalar>
    adcs x<acc1>, x<acc1>, x<row_term>
    mul x<row_term>, x<real7>, x<row_scalar>
    adcs x<acc2>, x<acc2>, x<row_term>
    mul x<row_term>, x<real8>, x<row_scalar>
    adcs x<acc3>, x<acc3>, x<row_term>
    mul x<row_term>, x<real9>, x<row_scalar>
    adcs x<acc4>, x<acc4>, x<row_term>
    mul x<row_term>, x<real10>, x<row_scalar>
    adcs x<acc5>, x<acc5>, x<row_term>
    adc x<acc6>, xzr, xzr
    umulh x<row_term>, x<real0>, x<row_scalar>
    adds x<acc8>, x<acc8>, x<row_term>
    umulh x<row_term>, x<real1>, x<row_scalar>
    adcs x<acc9>, x<acc9>, x<row_term>
    umulh x<row_term>, x<real2>, x<row_scalar>
    adcs x<acc10>, x<acc10>, x<row_term>
    umulh x<row_term>, x<real3>, x<row_scalar>
    adcs x<acc11>, x<acc11>, x<row_term>
    umulh x<row_term>, x<real4>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    umulh x<row_term>, x<real5>, x<row_scalar>
    adcs x<acc1>, x<acc1>, x<row_term>
    umulh x<row_term>, x<real6>, x<row_scalar>
    adcs x<acc2>, x<acc2>, x<row_term>
    umulh x<row_term>, x<real7>, x<row_scalar>
    adcs x<acc3>, x<acc3>, x<row_term>
    umulh x<row_term>, x<real8>, x<row_scalar>
    adcs x<acc4>, x<acc4>, x<row_term>
    umulh x<row_term>, x<real9>, x<row_scalar>
    adcs x<acc5>, x<acc5>, x<row_term>
    umulh x<row_term>, x<real10>, x<row_scalar>
    adc x<acc6>, x<acc6>, x<row_term>
    mul x<row_scalar>, x<acc7>, x2
    umulh x<row_term>, x<acc7>, x2
    adds x<acc5>, x<acc5>, x<row_scalar>
    adc x<acc6>, x<acc6>, x<row_term>
    // Stream limb 8 and apply a one-word REDC step.
    umov x<row_scalar>, v<twice4>.d[0]
    mul x<row_term>, x<real0>, x<row_scalar>
    adds x<acc8>, x<acc8>, x<row_term>
    mul x<row_term>, x<real1>, x<row_scalar>
    adcs x<acc9>, x<acc9>, x<row_term>
    mul x<row_term>, x<real2>, x<row_scalar>
    adcs x<acc10>, x<acc10>, x<row_term>
    mul x<row_term>, x<real3>, x<row_scalar>
    adcs x<acc11>, x<acc11>, x<row_term>
    mul x<row_term>, x<real4>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    mul x<row_term>, x<real5>, x<row_scalar>
    adcs x<acc1>, x<acc1>, x<row_term>
    mul x<row_term>, x<real6>, x<row_scalar>
    adcs x<acc2>, x<acc2>, x<row_term>
    mul x<row_term>, x<real7>, x<row_scalar>
    adcs x<acc3>, x<acc3>, x<row_term>
    mul x<row_term>, x<real8>, x<row_scalar>
    adcs x<acc4>, x<acc4>, x<row_term>
    mul x<row_term>, x<real9>, x<row_scalar>
    adcs x<acc5>, x<acc5>, x<row_term>
    mul x<row_term>, x<real10>, x<row_scalar>
    adcs x<acc6>, x<acc6>, x<row_term>
    adc x<acc7>, xzr, xzr
    umulh x<row_term>, x<real0>, x<row_scalar>
    adds x<acc9>, x<acc9>, x<row_term>
    umulh x<row_term>, x<real1>, x<row_scalar>
    adcs x<acc10>, x<acc10>, x<row_term>
    umulh x<row_term>, x<real2>, x<row_scalar>
    adcs x<acc11>, x<acc11>, x<row_term>
    umulh x<row_term>, x<real3>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    umulh x<row_term>, x<real4>, x<row_scalar>
    adcs x<acc1>, x<acc1>, x<row_term>
    umulh x<row_term>, x<real5>, x<row_scalar>
    adcs x<acc2>, x<acc2>, x<row_term>
    umulh x<row_term>, x<real6>, x<row_scalar>
    adcs x<acc3>, x<acc3>, x<row_term>
    umulh x<row_term>, x<real7>, x<row_scalar>
    adcs x<acc4>, x<acc4>, x<row_term>
    umulh x<row_term>, x<real8>, x<row_scalar>
    adcs x<acc5>, x<acc5>, x<row_term>
    umulh x<row_term>, x<real9>, x<row_scalar>
    adcs x<acc6>, x<acc6>, x<row_term>
    umulh x<row_term>, x<real10>, x<row_scalar>
    adc x<acc7>, x<acc7>, x<row_term>
    mul x<row_scalar>, x<acc8>, x2
    umulh x<row_term>, x<acc8>, x2
    adds x<acc6>, x<acc6>, x<row_scalar>
    adc x<acc7>, x<acc7>, x<row_term>
    // Stream limb 9 and apply a one-word REDC step.
    umov x<row_scalar>, v<twice4>.d[1]
    mul x<row_term>, x<real0>, x<row_scalar>
    adds x<acc9>, x<acc9>, x<row_term>
    mul x<row_term>, x<real1>, x<row_scalar>
    adcs x<acc10>, x<acc10>, x<row_term>
    mul x<row_term>, x<real2>, x<row_scalar>
    adcs x<acc11>, x<acc11>, x<row_term>
    mul x<row_term>, x<real3>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    mul x<row_term>, x<real4>, x<row_scalar>
    adcs x<acc1>, x<acc1>, x<row_term>
    mul x<row_term>, x<real5>, x<row_scalar>
    adcs x<acc2>, x<acc2>, x<row_term>
    mul x<row_term>, x<real6>, x<row_scalar>
    adcs x<acc3>, x<acc3>, x<row_term>
    mul x<row_term>, x<real7>, x<row_scalar>
    adcs x<acc4>, x<acc4>, x<row_term>
    mul x<row_term>, x<real8>, x<row_scalar>
    adcs x<acc5>, x<acc5>, x<row_term>
    mul x<row_term>, x<real9>, x<row_scalar>
    adcs x<acc6>, x<acc6>, x<row_term>
    mul x<row_term>, x<real10>, x<row_scalar>
    adcs x<acc7>, x<acc7>, x<row_term>
    adc x<acc8>, xzr, xzr
    umulh x<row_term>, x<real0>, x<row_scalar>
    adds x<acc10>, x<acc10>, x<row_term>
    umulh x<row_term>, x<real1>, x<row_scalar>
    adcs x<acc11>, x<acc11>, x<row_term>
    umulh x<row_term>, x<real2>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    umulh x<row_term>, x<real3>, x<row_scalar>
    adcs x<acc1>, x<acc1>, x<row_term>
    umulh x<row_term>, x<real4>, x<row_scalar>
    adcs x<acc2>, x<acc2>, x<row_term>
    umulh x<row_term>, x<real5>, x<row_scalar>
    adcs x<acc3>, x<acc3>, x<row_term>
    umulh x<row_term>, x<real6>, x<row_scalar>
    adcs x<acc4>, x<acc4>, x<row_term>
    umulh x<row_term>, x<real7>, x<row_scalar>
    adcs x<acc5>, x<acc5>, x<row_term>
    umulh x<row_term>, x<real8>, x<row_scalar>
    adcs x<acc6>, x<acc6>, x<row_term>
    umulh x<row_term>, x<real9>, x<row_scalar>
    adcs x<acc7>, x<acc7>, x<row_term>
    umulh x<row_term>, x<real10>, x<row_scalar>
    adc x<acc8>, x<acc8>, x<row_term>
    mul x<row_scalar>, x<acc9>, x2
    umulh x<row_term>, x<acc9>, x2
    adds x<acc7>, x<acc7>, x<row_scalar>
    adc x<acc8>, x<acc8>, x<row_term>
    // Stream limb 10 and apply a one-word REDC step.
    umov x<row_scalar>, v<twice5>.d[0]
    mul x<row_term>, x<real0>, x<row_scalar>
    adds x<acc10>, x<acc10>, x<row_term>
    mul x<row_term>, x<real1>, x<row_scalar>
    adcs x<acc11>, x<acc11>, x<row_term>
    mul x<row_term>, x<real2>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    mul x<row_term>, x<real3>, x<row_scalar>
    adcs x<acc1>, x<acc1>, x<row_term>
    mul x<row_term>, x<real4>, x<row_scalar>
    adcs x<acc2>, x<acc2>, x<row_term>
    mul x<row_term>, x<real5>, x<row_scalar>
    adcs x<acc3>, x<acc3>, x<row_term>
    mul x<row_term>, x<real6>, x<row_scalar>
    adcs x<acc4>, x<acc4>, x<row_term>
    mul x<row_term>, x<real7>, x<row_scalar>
    adcs x<acc5>, x<acc5>, x<row_term>
    mul x<row_term>, x<real8>, x<row_scalar>
    adcs x<acc6>, x<acc6>, x<row_term>
    mul x<row_term>, x<real9>, x<row_scalar>
    adcs x<acc7>, x<acc7>, x<row_term>
    mul x<row_term>, x<real10>, x<row_scalar>
    adcs x<acc8>, x<acc8>, x<row_term>
    adc x<acc9>, xzr, xzr
    umulh x<row_term>, x<real0>, x<row_scalar>
    adds x<acc11>, x<acc11>, x<row_term>
    umulh x<row_term>, x<real1>, x<row_scalar>
    adcs x<acc0>, x<acc0>, x<row_term>
    umulh x<row_term>, x<real2>, x<row_scalar>
    adcs x<acc1>, x<acc1>, x<row_term>
    umulh x<row_term>, x<real3>, x<row_scalar>
    adcs x<acc2>, x<acc2>, x<row_term>
    umulh x<row_term>, x<real4>, x<row_scalar>
    adcs x<acc3>, x<acc3>, x<row_term>
    umulh x<row_term>, x<real5>, x<row_scalar>
    adcs x<acc4>, x<acc4>, x<row_term>
    umulh x<row_term>, x<real6>, x<row_scalar>
    adcs x<acc5>, x<acc5>, x<row_term>
    umulh x<row_term>, x<real7>, x<row_scalar>
    adcs x<acc6>, x<acc6>, x<row_term>
    umulh x<row_term>, x<real8>, x<row_scalar>
    adcs x<acc7>, x<acc7>, x<row_term>
    umulh x<row_term>, x<real9>, x<row_scalar>
    adcs x<acc8>, x<acc8>, x<row_term>
    umulh x<row_term>, x<real10>, x<row_scalar>
    adc x<acc9>, x<acc9>, x<row_term>
    mul x<row_scalar>, x<acc10>, x2
    umulh x<row_term>, x<acc10>, x2
    adds x<acc8>, x<acc8>, x<row_scalar>
    adc x<acc9>, x<acc9>, x<row_term>
    and x<row_term>, x<acc11>, x<acc0>
    and x<row_term>, x<row_term>, x<acc1>
    and x<row_term>, x<row_term>, x<acc2>
    and x<row_term>, x<row_term>, x<acc3>
    and x<row_term>, x<row_term>, x<acc4>
    and x<row_term>, x<row_term>, x<acc5>
    and x<row_term>, x<row_term>, x<acc6>
    and x<row_term>, x<row_term>, x<acc7>
    and x<row_term>, x<row_term>, x<acc8>
    adds x<row_term>, x<row_term>, #1
    adc x<row_scalar>, x<acc9>, xzr
    subs x<row_scalar>, x<row_scalar>, x2
    csel x<acc9>, x<row_scalar>, x<acc9>, cs
    adcs x<acc11>, x<acc11>, xzr
    adcs x<acc0>, x<acc0>, xzr
    adcs x<acc1>, x<acc1>, xzr
    adcs x<acc2>, x<acc2>, xzr
    adcs x<acc3>, x<acc3>, xzr
    adcs x<acc4>, x<acc4>, xzr
    adcs x<acc5>, x<acc5>, xzr
    adcs x<acc6>, x<acc6>, xzr
    adcs x<acc7>, x<acc7>, xzr
    adc x<acc8>, x<acc8>, xzr
    stp x<acc11>, x<acc0>, [x0, #88] // @slothy:writes=[field_buffers]
    stp x<acc1>, x<acc2>, [x0, #104] // @slothy:writes=[field_buffers]
    stp x<acc3>, x<acc4>, [x0, #120] // @slothy:writes=[field_buffers]
    stp x<acc5>, x<acc6>, [x0, #136] // @slothy:writes=[field_buffers]
    stp x<acc7>, x<acc8>, [x0, #152] // @slothy:writes=[field_buffers]
    str x<acc9>, [x0, #168] // @slothy:writes=[field_buffers]
slothy_zone0_end:

    ldp x27, x28, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #80
    ret
.size fe17t2p664m1_xp2a1_montsqr_ulazy2p_ucano, .-fe17t2p664m1_xp2a1_montsqr_ulazy2p_ucano
.section .note.GNU-stack,"",%progbits
