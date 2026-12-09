// @id: gf_fp2_17t2p664m1_xp2a1_montsqr_ulazy2p_ucano__15
// @tags: fp2, montgomery, square, shift-only-sparse-cios, ulazy2p-ucano, fmov-pack
// @parent: gf_fp2_17t2p664m1_xp2a1_montsqr_ulazy2p_ucano__14
// @note: Replace the sparse Montgomery multiply with the factor-17 shift formula. Use register imaginary input preparation and advance the high correction independently.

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
    ldp x<input_real0>, x<input_real1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<input_real2>, x<input_real3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<input_real4>, x<input_real5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<input_real6>, x<input_real7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<input_real8>, x<input_real9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldr x<input_real10>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<input_imag0>, x<input_imag1>, [x1, #88] // @slothy:reads=[field_buffers]
    ldp x<input_imag2>, x<input_imag3>, [x1, #104] // @slothy:reads=[field_buffers]
    ldp x<input_imag4>, x<input_imag5>, [x1, #120] // @slothy:reads=[field_buffers]
    ldp x<input_imag6>, x<input_imag7>, [x1, #136] // @slothy:reads=[field_buffers]
    ldp x<input_imag8>, x<input_imag9>, [x1, #152] // @slothy:reads=[field_buffers]
    ldr x<input_imag10>, [x1, #168] // @slothy:reads=[field_buffers]
    adds x<packed_word0>, x<input_real0>, x<input_imag0>
    fmov d<sum0>, x<packed_word0>
    adcs x<packed_word1>, x<input_real1>, x<input_imag1>
    fmov d<sum1>, x<packed_word1>
    adcs x<packed_word0>, x<input_real2>, x<input_imag2>
    fmov d<sum2>, x<packed_word0>
    adcs x<packed_word1>, x<input_real3>, x<input_imag3>
    fmov d<sum3>, x<packed_word1>
    adcs x<packed_word0>, x<input_real4>, x<input_imag4>
    fmov d<sum4>, x<packed_word0>
    adcs x<packed_word1>, x<input_real5>, x<input_imag5>
    fmov d<sum5>, x<packed_word1>
    adcs x<packed_word0>, x<input_real6>, x<input_imag6>
    fmov d<sum6>, x<packed_word0>
    adcs x<packed_word1>, x<input_real7>, x<input_imag7>
    fmov d<sum7>, x<packed_word1>
    adcs x<packed_word0>, x<input_real8>, x<input_imag8>
    fmov d<sum8>, x<packed_word0>
    adcs x<packed_word1>, x<input_real9>, x<input_imag9>
    fmov d<sum9>, x<packed_word1>
    adc x<packed_word0>, x<input_real10>, x<input_imag10>
    fmov d<sum10>, x<packed_word0>
    lsl x<packed_word0>, x<input_real0>, #1
    fmov d<twice0>, x<packed_word0>
    extr x<packed_word1>, x<input_real1>, x<input_real0>, #63
    fmov d<twice1>, x<packed_word1>
    extr x<packed_word0>, x<input_real2>, x<input_real1>, #63
    fmov d<twice2>, x<packed_word0>
    extr x<packed_word1>, x<input_real3>, x<input_real2>, #63
    fmov d<twice3>, x<packed_word1>
    extr x<packed_word0>, x<input_real4>, x<input_real3>, #63
    fmov d<twice4>, x<packed_word0>
    extr x<packed_word1>, x<input_real5>, x<input_real4>, #63
    fmov d<twice5>, x<packed_word1>
    extr x<packed_word0>, x<input_real6>, x<input_real5>, #63
    fmov d<twice6>, x<packed_word0>
    extr x<packed_word1>, x<input_real7>, x<input_real6>, #63
    fmov d<twice7>, x<packed_word1>
    extr x<packed_word0>, x<input_real8>, x<input_real7>, #63
    fmov d<twice8>, x<packed_word0>
    extr x<packed_word1>, x<input_real9>, x<input_real8>, #63
    fmov d<twice9>, x<packed_word1>
    extr x<packed_word0>, x<input_real10>, x<input_real9>, #63
    fmov d<twice10>, x<packed_word0>
    subs x<input_real0>, x<input_real0>, x<input_imag0>
    sbcs x<input_real1>, x<input_real1>, x<input_imag1>
    sbcs x<input_real2>, x<input_real2>, x<input_imag2>
    sbcs x<input_real3>, x<input_real3>, x<input_imag3>
    sbcs x<input_real4>, x<input_real4>, x<input_imag4>
    sbcs x<input_real5>, x<input_real5>, x<input_imag5>
    sbcs x<input_real6>, x<input_real6>, x<input_imag6>
    sbcs x<input_real7>, x<input_real7>, x<input_imag7>
    sbcs x<input_real8>, x<input_real8>, x<input_imag8>
    sbcs x<input_real9>, x<input_real9>, x<input_imag9>
    sbc x<input_real10>, x<input_real10>, x<input_imag10>
    subs x<input_real0>, x<input_real0>, #2
    sbcs x<input_real1>, x<input_real1>, xzr
    sbcs x<input_real2>, x<input_real2>, xzr
    sbcs x<input_real3>, x<input_real3>, xzr
    sbcs x<input_real4>, x<input_real4>, xzr
    sbcs x<input_real5>, x<input_real5>, xzr
    sbcs x<input_real6>, x<input_real6>, xzr
    sbcs x<input_real7>, x<input_real7>, xzr
    sbcs x<input_real8>, x<input_real8>, xzr
    sbcs x<input_real9>, x<input_real9>, xzr
    sbc x<input_real10>, x<input_real10>, xzr
    mov x<positive_top>, #0x22000000
    add x<input_real10>, x<input_real10>, x<positive_top>
    mov x2, #0x11000000
    // Apply the sparse correction of native row 0.
    umov x<row_scalar>, v<sum0>.d[0]
    mul x<top17_acc0>, x<input_real0>, x<row_scalar>
    umulh x<top17_acc11>, x<top17_acc0>, x2
    add x<top17_acc0>, x<top17_acc0>, x<top17_acc0>, lsl #4
    lsl x<top17_acc0>, x<top17_acc0>, #24
    mul x<top17_acc1>, x<input_real1>, x<row_scalar>
    mul x<top17_acc2>, x<input_real2>, x<row_scalar>
    mul x<top17_acc3>, x<input_real3>, x<row_scalar>
    mul x<top17_acc4>, x<input_real4>, x<row_scalar>
    mul x<top17_acc5>, x<input_real5>, x<row_scalar>
    mul x<top17_acc6>, x<input_real6>, x<row_scalar>
    mul x<top17_acc7>, x<input_real7>, x<row_scalar>
    mul x<top17_acc8>, x<input_real8>, x<row_scalar>
    mul x<top17_acc9>, x<input_real9>, x<row_scalar>
    mul x<top17_acc10>, x<input_real10>, x<row_scalar>
    adds x<top17_acc10>, x<top17_acc10>, x<top17_acc0>
    adc x<top17_acc11>, x<top17_acc11>, xzr
    umulh x<row_term>, x<input_real0>, x<row_scalar>
    adds x<top17_acc1>, x<top17_acc1>, x<row_term>
    umulh x<row_term>, x<input_real1>, x<row_scalar>
    adcs x<top17_acc2>, x<top17_acc2>, x<row_term>
    umulh x<row_term>, x<input_real2>, x<row_scalar>
    adcs x<top17_acc3>, x<top17_acc3>, x<row_term>
    umulh x<row_term>, x<input_real3>, x<row_scalar>
    adcs x<top17_acc4>, x<top17_acc4>, x<row_term>
    umulh x<row_term>, x<input_real4>, x<row_scalar>
    adcs x<top17_acc5>, x<top17_acc5>, x<row_term>
    umulh x<row_term>, x<input_real5>, x<row_scalar>
    adcs x<top17_acc6>, x<top17_acc6>, x<row_term>
    umulh x<row_term>, x<input_real6>, x<row_scalar>
    adcs x<top17_acc7>, x<top17_acc7>, x<row_term>
    umulh x<row_term>, x<input_real7>, x<row_scalar>
    adcs x<top17_acc8>, x<top17_acc8>, x<row_term>
    umulh x<row_term>, x<input_real8>, x<row_scalar>
    adcs x<top17_acc9>, x<top17_acc9>, x<row_term>
    umulh x<row_term>, x<input_real9>, x<row_scalar>
    adcs x<top17_acc10>, x<top17_acc10>, x<row_term>
    umulh x<row_term>, x<input_real10>, x<row_scalar>
    adc x<top17_acc11>, x<top17_acc11>, x<row_term>
    // Apply the sparse correction of native row 1.
    umov x<row_scalar>, v<sum1>.d[0]
    mul x<row_term>, x<input_real0>, x<row_scalar>
    adds x<top17_acc1>, x<top17_acc1>, x<row_term>
    umulh x<top17_acc0>, x<top17_acc1>, x2
    add x<top17_acc1>, x<top17_acc1>, x<top17_acc1>, lsl #4
    lsl x<top17_acc1>, x<top17_acc1>, #24
    mul x<row_term>, x<input_real1>, x<row_scalar>
    adcs x<top17_acc2>, x<top17_acc2>, x<row_term>
    mul x<row_term>, x<input_real2>, x<row_scalar>
    adcs x<top17_acc3>, x<top17_acc3>, x<row_term>
    mul x<row_term>, x<input_real3>, x<row_scalar>
    adcs x<top17_acc4>, x<top17_acc4>, x<row_term>
    mul x<row_term>, x<input_real4>, x<row_scalar>
    adcs x<top17_acc5>, x<top17_acc5>, x<row_term>
    mul x<row_term>, x<input_real5>, x<row_scalar>
    adcs x<top17_acc6>, x<top17_acc6>, x<row_term>
    mul x<row_term>, x<input_real6>, x<row_scalar>
    adcs x<top17_acc7>, x<top17_acc7>, x<row_term>
    mul x<row_term>, x<input_real7>, x<row_scalar>
    adcs x<top17_acc8>, x<top17_acc8>, x<row_term>
    mul x<row_term>, x<input_real8>, x<row_scalar>
    adcs x<top17_acc9>, x<top17_acc9>, x<row_term>
    mul x<row_term>, x<input_real9>, x<row_scalar>
    adcs x<top17_acc10>, x<top17_acc10>, x<row_term>
    mul x<row_term>, x<input_real10>, x<row_scalar>
    adcs x<top17_acc11>, x<top17_acc11>, x<row_term>
    adc x<top17_acc0>, x<top17_acc0>, xzr
    adds x<top17_acc11>, x<top17_acc11>, x<top17_acc1>
    adc x<top17_acc0>, x<top17_acc0>, xzr
    umulh x<row_term>, x<input_real0>, x<row_scalar>
    adds x<top17_acc2>, x<top17_acc2>, x<row_term>
    umulh x<row_term>, x<input_real1>, x<row_scalar>
    adcs x<top17_acc3>, x<top17_acc3>, x<row_term>
    umulh x<row_term>, x<input_real2>, x<row_scalar>
    adcs x<top17_acc4>, x<top17_acc4>, x<row_term>
    umulh x<row_term>, x<input_real3>, x<row_scalar>
    adcs x<top17_acc5>, x<top17_acc5>, x<row_term>
    umulh x<row_term>, x<input_real4>, x<row_scalar>
    adcs x<top17_acc6>, x<top17_acc6>, x<row_term>
    umulh x<row_term>, x<input_real5>, x<row_scalar>
    adcs x<top17_acc7>, x<top17_acc7>, x<row_term>
    umulh x<row_term>, x<input_real6>, x<row_scalar>
    adcs x<top17_acc8>, x<top17_acc8>, x<row_term>
    umulh x<row_term>, x<input_real7>, x<row_scalar>
    adcs x<top17_acc9>, x<top17_acc9>, x<row_term>
    umulh x<row_term>, x<input_real8>, x<row_scalar>
    adcs x<top17_acc10>, x<top17_acc10>, x<row_term>
    umulh x<row_term>, x<input_real9>, x<row_scalar>
    adcs x<top17_acc11>, x<top17_acc11>, x<row_term>
    umulh x<row_term>, x<input_real10>, x<row_scalar>
    adc x<top17_acc0>, x<top17_acc0>, x<row_term>
    // Apply the sparse correction of native row 2.
    umov x<row_scalar>, v<sum2>.d[0]
    mul x<row_term>, x<input_real0>, x<row_scalar>
    adds x<top17_acc2>, x<top17_acc2>, x<row_term>
    umulh x<top17_acc1>, x<top17_acc2>, x2
    add x<top17_acc2>, x<top17_acc2>, x<top17_acc2>, lsl #4
    lsl x<top17_acc2>, x<top17_acc2>, #24
    mul x<row_term>, x<input_real1>, x<row_scalar>
    adcs x<top17_acc3>, x<top17_acc3>, x<row_term>
    mul x<row_term>, x<input_real2>, x<row_scalar>
    adcs x<top17_acc4>, x<top17_acc4>, x<row_term>
    mul x<row_term>, x<input_real3>, x<row_scalar>
    adcs x<top17_acc5>, x<top17_acc5>, x<row_term>
    mul x<row_term>, x<input_real4>, x<row_scalar>
    adcs x<top17_acc6>, x<top17_acc6>, x<row_term>
    mul x<row_term>, x<input_real5>, x<row_scalar>
    adcs x<top17_acc7>, x<top17_acc7>, x<row_term>
    mul x<row_term>, x<input_real6>, x<row_scalar>
    adcs x<top17_acc8>, x<top17_acc8>, x<row_term>
    mul x<row_term>, x<input_real7>, x<row_scalar>
    adcs x<top17_acc9>, x<top17_acc9>, x<row_term>
    mul x<row_term>, x<input_real8>, x<row_scalar>
    adcs x<top17_acc10>, x<top17_acc10>, x<row_term>
    mul x<row_term>, x<input_real9>, x<row_scalar>
    adcs x<top17_acc11>, x<top17_acc11>, x<row_term>
    mul x<row_term>, x<input_real10>, x<row_scalar>
    adcs x<top17_acc0>, x<top17_acc0>, x<row_term>
    adc x<top17_acc1>, x<top17_acc1>, xzr
    adds x<top17_acc0>, x<top17_acc0>, x<top17_acc2>
    adc x<top17_acc1>, x<top17_acc1>, xzr
    umulh x<row_term>, x<input_real0>, x<row_scalar>
    adds x<top17_acc3>, x<top17_acc3>, x<row_term>
    umulh x<row_term>, x<input_real1>, x<row_scalar>
    adcs x<top17_acc4>, x<top17_acc4>, x<row_term>
    umulh x<row_term>, x<input_real2>, x<row_scalar>
    adcs x<top17_acc5>, x<top17_acc5>, x<row_term>
    umulh x<row_term>, x<input_real3>, x<row_scalar>
    adcs x<top17_acc6>, x<top17_acc6>, x<row_term>
    umulh x<row_term>, x<input_real4>, x<row_scalar>
    adcs x<top17_acc7>, x<top17_acc7>, x<row_term>
    umulh x<row_term>, x<input_real5>, x<row_scalar>
    adcs x<top17_acc8>, x<top17_acc8>, x<row_term>
    umulh x<row_term>, x<input_real6>, x<row_scalar>
    adcs x<top17_acc9>, x<top17_acc9>, x<row_term>
    umulh x<row_term>, x<input_real7>, x<row_scalar>
    adcs x<top17_acc10>, x<top17_acc10>, x<row_term>
    umulh x<row_term>, x<input_real8>, x<row_scalar>
    adcs x<top17_acc11>, x<top17_acc11>, x<row_term>
    umulh x<row_term>, x<input_real9>, x<row_scalar>
    adcs x<top17_acc0>, x<top17_acc0>, x<row_term>
    umulh x<row_term>, x<input_real10>, x<row_scalar>
    adc x<top17_acc1>, x<top17_acc1>, x<row_term>
    // Apply the sparse correction of native row 3.
    umov x<row_scalar>, v<sum3>.d[0]
    mul x<row_term>, x<input_real0>, x<row_scalar>
    adds x<top17_acc3>, x<top17_acc3>, x<row_term>
    umulh x<top17_acc2>, x<top17_acc3>, x2
    add x<top17_acc3>, x<top17_acc3>, x<top17_acc3>, lsl #4
    lsl x<top17_acc3>, x<top17_acc3>, #24
    mul x<row_term>, x<input_real1>, x<row_scalar>
    adcs x<top17_acc4>, x<top17_acc4>, x<row_term>
    mul x<row_term>, x<input_real2>, x<row_scalar>
    adcs x<top17_acc5>, x<top17_acc5>, x<row_term>
    mul x<row_term>, x<input_real3>, x<row_scalar>
    adcs x<top17_acc6>, x<top17_acc6>, x<row_term>
    mul x<row_term>, x<input_real4>, x<row_scalar>
    adcs x<top17_acc7>, x<top17_acc7>, x<row_term>
    mul x<row_term>, x<input_real5>, x<row_scalar>
    adcs x<top17_acc8>, x<top17_acc8>, x<row_term>
    mul x<row_term>, x<input_real6>, x<row_scalar>
    adcs x<top17_acc9>, x<top17_acc9>, x<row_term>
    mul x<row_term>, x<input_real7>, x<row_scalar>
    adcs x<top17_acc10>, x<top17_acc10>, x<row_term>
    mul x<row_term>, x<input_real8>, x<row_scalar>
    adcs x<top17_acc11>, x<top17_acc11>, x<row_term>
    mul x<row_term>, x<input_real9>, x<row_scalar>
    adcs x<top17_acc0>, x<top17_acc0>, x<row_term>
    mul x<row_term>, x<input_real10>, x<row_scalar>
    adcs x<top17_acc1>, x<top17_acc1>, x<row_term>
    adc x<top17_acc2>, x<top17_acc2>, xzr
    adds x<top17_acc1>, x<top17_acc1>, x<top17_acc3>
    adc x<top17_acc2>, x<top17_acc2>, xzr
    umulh x<row_term>, x<input_real0>, x<row_scalar>
    adds x<top17_acc4>, x<top17_acc4>, x<row_term>
    umulh x<row_term>, x<input_real1>, x<row_scalar>
    adcs x<top17_acc5>, x<top17_acc5>, x<row_term>
    umulh x<row_term>, x<input_real2>, x<row_scalar>
    adcs x<top17_acc6>, x<top17_acc6>, x<row_term>
    umulh x<row_term>, x<input_real3>, x<row_scalar>
    adcs x<top17_acc7>, x<top17_acc7>, x<row_term>
    umulh x<row_term>, x<input_real4>, x<row_scalar>
    adcs x<top17_acc8>, x<top17_acc8>, x<row_term>
    umulh x<row_term>, x<input_real5>, x<row_scalar>
    adcs x<top17_acc9>, x<top17_acc9>, x<row_term>
    umulh x<row_term>, x<input_real6>, x<row_scalar>
    adcs x<top17_acc10>, x<top17_acc10>, x<row_term>
    umulh x<row_term>, x<input_real7>, x<row_scalar>
    adcs x<top17_acc11>, x<top17_acc11>, x<row_term>
    umulh x<row_term>, x<input_real8>, x<row_scalar>
    adcs x<top17_acc0>, x<top17_acc0>, x<row_term>
    umulh x<row_term>, x<input_real9>, x<row_scalar>
    adcs x<top17_acc1>, x<top17_acc1>, x<row_term>
    umulh x<row_term>, x<input_real10>, x<row_scalar>
    adc x<top17_acc2>, x<top17_acc2>, x<row_term>
    // Apply the sparse correction of native row 4.
    umov x<row_scalar>, v<sum4>.d[0]
    mul x<row_term>, x<input_real0>, x<row_scalar>
    adds x<top17_acc4>, x<top17_acc4>, x<row_term>
    umulh x<top17_acc3>, x<top17_acc4>, x2
    add x<top17_acc4>, x<top17_acc4>, x<top17_acc4>, lsl #4
    lsl x<top17_acc4>, x<top17_acc4>, #24
    mul x<row_term>, x<input_real1>, x<row_scalar>
    adcs x<top17_acc5>, x<top17_acc5>, x<row_term>
    mul x<row_term>, x<input_real2>, x<row_scalar>
    adcs x<top17_acc6>, x<top17_acc6>, x<row_term>
    mul x<row_term>, x<input_real3>, x<row_scalar>
    adcs x<top17_acc7>, x<top17_acc7>, x<row_term>
    mul x<row_term>, x<input_real4>, x<row_scalar>
    adcs x<top17_acc8>, x<top17_acc8>, x<row_term>
    mul x<row_term>, x<input_real5>, x<row_scalar>
    adcs x<top17_acc9>, x<top17_acc9>, x<row_term>
    mul x<row_term>, x<input_real6>, x<row_scalar>
    adcs x<top17_acc10>, x<top17_acc10>, x<row_term>
    mul x<row_term>, x<input_real7>, x<row_scalar>
    adcs x<top17_acc11>, x<top17_acc11>, x<row_term>
    mul x<row_term>, x<input_real8>, x<row_scalar>
    adcs x<top17_acc0>, x<top17_acc0>, x<row_term>
    mul x<row_term>, x<input_real9>, x<row_scalar>
    adcs x<top17_acc1>, x<top17_acc1>, x<row_term>
    mul x<row_term>, x<input_real10>, x<row_scalar>
    adcs x<top17_acc2>, x<top17_acc2>, x<row_term>
    adc x<top17_acc3>, x<top17_acc3>, xzr
    adds x<top17_acc2>, x<top17_acc2>, x<top17_acc4>
    adc x<top17_acc3>, x<top17_acc3>, xzr
    umulh x<row_term>, x<input_real0>, x<row_scalar>
    adds x<top17_acc5>, x<top17_acc5>, x<row_term>
    umulh x<row_term>, x<input_real1>, x<row_scalar>
    adcs x<top17_acc6>, x<top17_acc6>, x<row_term>
    umulh x<row_term>, x<input_real2>, x<row_scalar>
    adcs x<top17_acc7>, x<top17_acc7>, x<row_term>
    umulh x<row_term>, x<input_real3>, x<row_scalar>
    adcs x<top17_acc8>, x<top17_acc8>, x<row_term>
    umulh x<row_term>, x<input_real4>, x<row_scalar>
    adcs x<top17_acc9>, x<top17_acc9>, x<row_term>
    umulh x<row_term>, x<input_real5>, x<row_scalar>
    adcs x<top17_acc10>, x<top17_acc10>, x<row_term>
    umulh x<row_term>, x<input_real6>, x<row_scalar>
    adcs x<top17_acc11>, x<top17_acc11>, x<row_term>
    umulh x<row_term>, x<input_real7>, x<row_scalar>
    adcs x<top17_acc0>, x<top17_acc0>, x<row_term>
    umulh x<row_term>, x<input_real8>, x<row_scalar>
    adcs x<top17_acc1>, x<top17_acc1>, x<row_term>
    umulh x<row_term>, x<input_real9>, x<row_scalar>
    adcs x<top17_acc2>, x<top17_acc2>, x<row_term>
    umulh x<row_term>, x<input_real10>, x<row_scalar>
    adc x<top17_acc3>, x<top17_acc3>, x<row_term>
    // Apply the sparse correction of native row 5.
    umov x<row_scalar>, v<sum5>.d[0]
    mul x<row_term>, x<input_real0>, x<row_scalar>
    adds x<top17_acc5>, x<top17_acc5>, x<row_term>
    umulh x<top17_acc4>, x<top17_acc5>, x2
    add x<top17_acc5>, x<top17_acc5>, x<top17_acc5>, lsl #4
    lsl x<top17_acc5>, x<top17_acc5>, #24
    mul x<row_term>, x<input_real1>, x<row_scalar>
    adcs x<top17_acc6>, x<top17_acc6>, x<row_term>
    mul x<row_term>, x<input_real2>, x<row_scalar>
    adcs x<top17_acc7>, x<top17_acc7>, x<row_term>
    mul x<row_term>, x<input_real3>, x<row_scalar>
    adcs x<top17_acc8>, x<top17_acc8>, x<row_term>
    mul x<row_term>, x<input_real4>, x<row_scalar>
    adcs x<top17_acc9>, x<top17_acc9>, x<row_term>
    mul x<row_term>, x<input_real5>, x<row_scalar>
    adcs x<top17_acc10>, x<top17_acc10>, x<row_term>
    mul x<row_term>, x<input_real6>, x<row_scalar>
    adcs x<top17_acc11>, x<top17_acc11>, x<row_term>
    mul x<row_term>, x<input_real7>, x<row_scalar>
    adcs x<top17_acc0>, x<top17_acc0>, x<row_term>
    mul x<row_term>, x<input_real8>, x<row_scalar>
    adcs x<top17_acc1>, x<top17_acc1>, x<row_term>
    mul x<row_term>, x<input_real9>, x<row_scalar>
    adcs x<top17_acc2>, x<top17_acc2>, x<row_term>
    mul x<row_term>, x<input_real10>, x<row_scalar>
    adcs x<top17_acc3>, x<top17_acc3>, x<row_term>
    adc x<top17_acc4>, x<top17_acc4>, xzr
    adds x<top17_acc3>, x<top17_acc3>, x<top17_acc5>
    adc x<top17_acc4>, x<top17_acc4>, xzr
    umulh x<row_term>, x<input_real0>, x<row_scalar>
    adds x<top17_acc6>, x<top17_acc6>, x<row_term>
    umulh x<row_term>, x<input_real1>, x<row_scalar>
    adcs x<top17_acc7>, x<top17_acc7>, x<row_term>
    umulh x<row_term>, x<input_real2>, x<row_scalar>
    adcs x<top17_acc8>, x<top17_acc8>, x<row_term>
    umulh x<row_term>, x<input_real3>, x<row_scalar>
    adcs x<top17_acc9>, x<top17_acc9>, x<row_term>
    umulh x<row_term>, x<input_real4>, x<row_scalar>
    adcs x<top17_acc10>, x<top17_acc10>, x<row_term>
    umulh x<row_term>, x<input_real5>, x<row_scalar>
    adcs x<top17_acc11>, x<top17_acc11>, x<row_term>
    umulh x<row_term>, x<input_real6>, x<row_scalar>
    adcs x<top17_acc0>, x<top17_acc0>, x<row_term>
    umulh x<row_term>, x<input_real7>, x<row_scalar>
    adcs x<top17_acc1>, x<top17_acc1>, x<row_term>
    umulh x<row_term>, x<input_real8>, x<row_scalar>
    adcs x<top17_acc2>, x<top17_acc2>, x<row_term>
    umulh x<row_term>, x<input_real9>, x<row_scalar>
    adcs x<top17_acc3>, x<top17_acc3>, x<row_term>
    umulh x<row_term>, x<input_real10>, x<row_scalar>
    adc x<top17_acc4>, x<top17_acc4>, x<row_term>
    // Apply the sparse correction of native row 6.
    umov x<row_scalar>, v<sum6>.d[0]
    mul x<row_term>, x<input_real0>, x<row_scalar>
    adds x<top17_acc6>, x<top17_acc6>, x<row_term>
    umulh x<top17_acc5>, x<top17_acc6>, x2
    add x<top17_acc6>, x<top17_acc6>, x<top17_acc6>, lsl #4
    lsl x<top17_acc6>, x<top17_acc6>, #24
    mul x<row_term>, x<input_real1>, x<row_scalar>
    adcs x<top17_acc7>, x<top17_acc7>, x<row_term>
    mul x<row_term>, x<input_real2>, x<row_scalar>
    adcs x<top17_acc8>, x<top17_acc8>, x<row_term>
    mul x<row_term>, x<input_real3>, x<row_scalar>
    adcs x<top17_acc9>, x<top17_acc9>, x<row_term>
    mul x<row_term>, x<input_real4>, x<row_scalar>
    adcs x<top17_acc10>, x<top17_acc10>, x<row_term>
    mul x<row_term>, x<input_real5>, x<row_scalar>
    adcs x<top17_acc11>, x<top17_acc11>, x<row_term>
    mul x<row_term>, x<input_real6>, x<row_scalar>
    adcs x<top17_acc0>, x<top17_acc0>, x<row_term>
    mul x<row_term>, x<input_real7>, x<row_scalar>
    adcs x<top17_acc1>, x<top17_acc1>, x<row_term>
    mul x<row_term>, x<input_real8>, x<row_scalar>
    adcs x<top17_acc2>, x<top17_acc2>, x<row_term>
    mul x<row_term>, x<input_real9>, x<row_scalar>
    adcs x<top17_acc3>, x<top17_acc3>, x<row_term>
    mul x<row_term>, x<input_real10>, x<row_scalar>
    adcs x<top17_acc4>, x<top17_acc4>, x<row_term>
    adc x<top17_acc5>, x<top17_acc5>, xzr
    adds x<top17_acc4>, x<top17_acc4>, x<top17_acc6>
    adc x<top17_acc5>, x<top17_acc5>, xzr
    umulh x<row_term>, x<input_real0>, x<row_scalar>
    adds x<top17_acc7>, x<top17_acc7>, x<row_term>
    umulh x<row_term>, x<input_real1>, x<row_scalar>
    adcs x<top17_acc8>, x<top17_acc8>, x<row_term>
    umulh x<row_term>, x<input_real2>, x<row_scalar>
    adcs x<top17_acc9>, x<top17_acc9>, x<row_term>
    umulh x<row_term>, x<input_real3>, x<row_scalar>
    adcs x<top17_acc10>, x<top17_acc10>, x<row_term>
    umulh x<row_term>, x<input_real4>, x<row_scalar>
    adcs x<top17_acc11>, x<top17_acc11>, x<row_term>
    umulh x<row_term>, x<input_real5>, x<row_scalar>
    adcs x<top17_acc0>, x<top17_acc0>, x<row_term>
    umulh x<row_term>, x<input_real6>, x<row_scalar>
    adcs x<top17_acc1>, x<top17_acc1>, x<row_term>
    umulh x<row_term>, x<input_real7>, x<row_scalar>
    adcs x<top17_acc2>, x<top17_acc2>, x<row_term>
    umulh x<row_term>, x<input_real8>, x<row_scalar>
    adcs x<top17_acc3>, x<top17_acc3>, x<row_term>
    umulh x<row_term>, x<input_real9>, x<row_scalar>
    adcs x<top17_acc4>, x<top17_acc4>, x<row_term>
    umulh x<row_term>, x<input_real10>, x<row_scalar>
    adc x<top17_acc5>, x<top17_acc5>, x<row_term>
    // Apply the sparse correction of native row 7.
    umov x<row_scalar>, v<sum7>.d[0]
    mul x<row_term>, x<input_real0>, x<row_scalar>
    adds x<top17_acc7>, x<top17_acc7>, x<row_term>
    umulh x<top17_acc6>, x<top17_acc7>, x2
    add x<top17_acc7>, x<top17_acc7>, x<top17_acc7>, lsl #4
    lsl x<top17_acc7>, x<top17_acc7>, #24
    mul x<row_term>, x<input_real1>, x<row_scalar>
    adcs x<top17_acc8>, x<top17_acc8>, x<row_term>
    mul x<row_term>, x<input_real2>, x<row_scalar>
    adcs x<top17_acc9>, x<top17_acc9>, x<row_term>
    mul x<row_term>, x<input_real3>, x<row_scalar>
    adcs x<top17_acc10>, x<top17_acc10>, x<row_term>
    mul x<row_term>, x<input_real4>, x<row_scalar>
    adcs x<top17_acc11>, x<top17_acc11>, x<row_term>
    mul x<row_term>, x<input_real5>, x<row_scalar>
    adcs x<top17_acc0>, x<top17_acc0>, x<row_term>
    mul x<row_term>, x<input_real6>, x<row_scalar>
    adcs x<top17_acc1>, x<top17_acc1>, x<row_term>
    mul x<row_term>, x<input_real7>, x<row_scalar>
    adcs x<top17_acc2>, x<top17_acc2>, x<row_term>
    mul x<row_term>, x<input_real8>, x<row_scalar>
    adcs x<top17_acc3>, x<top17_acc3>, x<row_term>
    mul x<row_term>, x<input_real9>, x<row_scalar>
    adcs x<top17_acc4>, x<top17_acc4>, x<row_term>
    mul x<row_term>, x<input_real10>, x<row_scalar>
    adcs x<top17_acc5>, x<top17_acc5>, x<row_term>
    adc x<top17_acc6>, x<top17_acc6>, xzr
    adds x<top17_acc5>, x<top17_acc5>, x<top17_acc7>
    adc x<top17_acc6>, x<top17_acc6>, xzr
    umulh x<row_term>, x<input_real0>, x<row_scalar>
    adds x<top17_acc8>, x<top17_acc8>, x<row_term>
    umulh x<row_term>, x<input_real1>, x<row_scalar>
    adcs x<top17_acc9>, x<top17_acc9>, x<row_term>
    umulh x<row_term>, x<input_real2>, x<row_scalar>
    adcs x<top17_acc10>, x<top17_acc10>, x<row_term>
    umulh x<row_term>, x<input_real3>, x<row_scalar>
    adcs x<top17_acc11>, x<top17_acc11>, x<row_term>
    umulh x<row_term>, x<input_real4>, x<row_scalar>
    adcs x<top17_acc0>, x<top17_acc0>, x<row_term>
    umulh x<row_term>, x<input_real5>, x<row_scalar>
    adcs x<top17_acc1>, x<top17_acc1>, x<row_term>
    umulh x<row_term>, x<input_real6>, x<row_scalar>
    adcs x<top17_acc2>, x<top17_acc2>, x<row_term>
    umulh x<row_term>, x<input_real7>, x<row_scalar>
    adcs x<top17_acc3>, x<top17_acc3>, x<row_term>
    umulh x<row_term>, x<input_real8>, x<row_scalar>
    adcs x<top17_acc4>, x<top17_acc4>, x<row_term>
    umulh x<row_term>, x<input_real9>, x<row_scalar>
    adcs x<top17_acc5>, x<top17_acc5>, x<row_term>
    umulh x<row_term>, x<input_real10>, x<row_scalar>
    adc x<top17_acc6>, x<top17_acc6>, x<row_term>
    // Apply the sparse correction of native row 8.
    umov x<row_scalar>, v<sum8>.d[0]
    mul x<row_term>, x<input_real0>, x<row_scalar>
    adds x<top17_acc8>, x<top17_acc8>, x<row_term>
    umulh x<top17_acc7>, x<top17_acc8>, x2
    add x<top17_acc8>, x<top17_acc8>, x<top17_acc8>, lsl #4
    lsl x<top17_acc8>, x<top17_acc8>, #24
    mul x<row_term>, x<input_real1>, x<row_scalar>
    adcs x<top17_acc9>, x<top17_acc9>, x<row_term>
    mul x<row_term>, x<input_real2>, x<row_scalar>
    adcs x<top17_acc10>, x<top17_acc10>, x<row_term>
    mul x<row_term>, x<input_real3>, x<row_scalar>
    adcs x<top17_acc11>, x<top17_acc11>, x<row_term>
    mul x<row_term>, x<input_real4>, x<row_scalar>
    adcs x<top17_acc0>, x<top17_acc0>, x<row_term>
    mul x<row_term>, x<input_real5>, x<row_scalar>
    adcs x<top17_acc1>, x<top17_acc1>, x<row_term>
    mul x<row_term>, x<input_real6>, x<row_scalar>
    adcs x<top17_acc2>, x<top17_acc2>, x<row_term>
    mul x<row_term>, x<input_real7>, x<row_scalar>
    adcs x<top17_acc3>, x<top17_acc3>, x<row_term>
    mul x<row_term>, x<input_real8>, x<row_scalar>
    adcs x<top17_acc4>, x<top17_acc4>, x<row_term>
    mul x<row_term>, x<input_real9>, x<row_scalar>
    adcs x<top17_acc5>, x<top17_acc5>, x<row_term>
    mul x<row_term>, x<input_real10>, x<row_scalar>
    adcs x<top17_acc6>, x<top17_acc6>, x<row_term>
    adc x<top17_acc7>, x<top17_acc7>, xzr
    adds x<top17_acc6>, x<top17_acc6>, x<top17_acc8>
    adc x<top17_acc7>, x<top17_acc7>, xzr
    umulh x<row_term>, x<input_real0>, x<row_scalar>
    adds x<top17_acc9>, x<top17_acc9>, x<row_term>
    umulh x<row_term>, x<input_real1>, x<row_scalar>
    adcs x<top17_acc10>, x<top17_acc10>, x<row_term>
    umulh x<row_term>, x<input_real2>, x<row_scalar>
    adcs x<top17_acc11>, x<top17_acc11>, x<row_term>
    umulh x<row_term>, x<input_real3>, x<row_scalar>
    adcs x<top17_acc0>, x<top17_acc0>, x<row_term>
    umulh x<row_term>, x<input_real4>, x<row_scalar>
    adcs x<top17_acc1>, x<top17_acc1>, x<row_term>
    umulh x<row_term>, x<input_real5>, x<row_scalar>
    adcs x<top17_acc2>, x<top17_acc2>, x<row_term>
    umulh x<row_term>, x<input_real6>, x<row_scalar>
    adcs x<top17_acc3>, x<top17_acc3>, x<row_term>
    umulh x<row_term>, x<input_real7>, x<row_scalar>
    adcs x<top17_acc4>, x<top17_acc4>, x<row_term>
    umulh x<row_term>, x<input_real8>, x<row_scalar>
    adcs x<top17_acc5>, x<top17_acc5>, x<row_term>
    umulh x<row_term>, x<input_real9>, x<row_scalar>
    adcs x<top17_acc6>, x<top17_acc6>, x<row_term>
    umulh x<row_term>, x<input_real10>, x<row_scalar>
    adc x<top17_acc7>, x<top17_acc7>, x<row_term>
    // Apply the sparse correction of native row 9.
    umov x<row_scalar>, v<sum9>.d[0]
    mul x<row_term>, x<input_real0>, x<row_scalar>
    adds x<top17_acc9>, x<top17_acc9>, x<row_term>
    umulh x<top17_acc8>, x<top17_acc9>, x2
    add x<top17_acc9>, x<top17_acc9>, x<top17_acc9>, lsl #4
    lsl x<top17_acc9>, x<top17_acc9>, #24
    mul x<row_term>, x<input_real1>, x<row_scalar>
    adcs x<top17_acc10>, x<top17_acc10>, x<row_term>
    mul x<row_term>, x<input_real2>, x<row_scalar>
    adcs x<top17_acc11>, x<top17_acc11>, x<row_term>
    mul x<row_term>, x<input_real3>, x<row_scalar>
    adcs x<top17_acc0>, x<top17_acc0>, x<row_term>
    mul x<row_term>, x<input_real4>, x<row_scalar>
    adcs x<top17_acc1>, x<top17_acc1>, x<row_term>
    mul x<row_term>, x<input_real5>, x<row_scalar>
    adcs x<top17_acc2>, x<top17_acc2>, x<row_term>
    mul x<row_term>, x<input_real6>, x<row_scalar>
    adcs x<top17_acc3>, x<top17_acc3>, x<row_term>
    mul x<row_term>, x<input_real7>, x<row_scalar>
    adcs x<top17_acc4>, x<top17_acc4>, x<row_term>
    mul x<row_term>, x<input_real8>, x<row_scalar>
    adcs x<top17_acc5>, x<top17_acc5>, x<row_term>
    mul x<row_term>, x<input_real9>, x<row_scalar>
    adcs x<top17_acc6>, x<top17_acc6>, x<row_term>
    mul x<row_term>, x<input_real10>, x<row_scalar>
    adcs x<top17_acc7>, x<top17_acc7>, x<row_term>
    adc x<top17_acc8>, x<top17_acc8>, xzr
    adds x<top17_acc7>, x<top17_acc7>, x<top17_acc9>
    adc x<top17_acc8>, x<top17_acc8>, xzr
    umulh x<row_term>, x<input_real0>, x<row_scalar>
    adds x<top17_acc10>, x<top17_acc10>, x<row_term>
    umulh x<row_term>, x<input_real1>, x<row_scalar>
    adcs x<top17_acc11>, x<top17_acc11>, x<row_term>
    umulh x<row_term>, x<input_real2>, x<row_scalar>
    adcs x<top17_acc0>, x<top17_acc0>, x<row_term>
    umulh x<row_term>, x<input_real3>, x<row_scalar>
    adcs x<top17_acc1>, x<top17_acc1>, x<row_term>
    umulh x<row_term>, x<input_real4>, x<row_scalar>
    adcs x<top17_acc2>, x<top17_acc2>, x<row_term>
    umulh x<row_term>, x<input_real5>, x<row_scalar>
    adcs x<top17_acc3>, x<top17_acc3>, x<row_term>
    umulh x<row_term>, x<input_real6>, x<row_scalar>
    adcs x<top17_acc4>, x<top17_acc4>, x<row_term>
    umulh x<row_term>, x<input_real7>, x<row_scalar>
    adcs x<top17_acc5>, x<top17_acc5>, x<row_term>
    umulh x<row_term>, x<input_real8>, x<row_scalar>
    adcs x<top17_acc6>, x<top17_acc6>, x<row_term>
    umulh x<row_term>, x<input_real9>, x<row_scalar>
    adcs x<top17_acc7>, x<top17_acc7>, x<row_term>
    umulh x<row_term>, x<input_real10>, x<row_scalar>
    adc x<top17_acc8>, x<top17_acc8>, x<row_term>
    // Apply the sparse correction of native row 10.
    umov x<row_scalar>, v<sum10>.d[0]
    mul x<row_term>, x<input_real0>, x<row_scalar>
    adds x<top17_acc10>, x<top17_acc10>, x<row_term>
    umulh x<top17_acc9>, x<top17_acc10>, x2
    add x<top17_acc10>, x<top17_acc10>, x<top17_acc10>, lsl #4
    lsl x<top17_acc10>, x<top17_acc10>, #24
    mul x<row_term>, x<input_real1>, x<row_scalar>
    adcs x<top17_acc11>, x<top17_acc11>, x<row_term>
    mul x<row_term>, x<input_real2>, x<row_scalar>
    adcs x<top17_acc0>, x<top17_acc0>, x<row_term>
    mul x<row_term>, x<input_real3>, x<row_scalar>
    adcs x<top17_acc1>, x<top17_acc1>, x<row_term>
    mul x<row_term>, x<input_real4>, x<row_scalar>
    adcs x<top17_acc2>, x<top17_acc2>, x<row_term>
    mul x<row_term>, x<input_real5>, x<row_scalar>
    adcs x<top17_acc3>, x<top17_acc3>, x<row_term>
    mul x<row_term>, x<input_real6>, x<row_scalar>
    adcs x<top17_acc4>, x<top17_acc4>, x<row_term>
    mul x<row_term>, x<input_real7>, x<row_scalar>
    adcs x<top17_acc5>, x<top17_acc5>, x<row_term>
    mul x<row_term>, x<input_real8>, x<row_scalar>
    adcs x<top17_acc6>, x<top17_acc6>, x<row_term>
    mul x<row_term>, x<input_real9>, x<row_scalar>
    adcs x<top17_acc7>, x<top17_acc7>, x<row_term>
    mul x<row_term>, x<input_real10>, x<row_scalar>
    adcs x<top17_acc8>, x<top17_acc8>, x<row_term>
    adc x<top17_acc9>, x<top17_acc9>, xzr
    adds x<top17_acc8>, x<top17_acc8>, x<top17_acc10>
    adc x<top17_acc9>, x<top17_acc9>, xzr
    umulh x<row_term>, x<input_real0>, x<row_scalar>
    adds x<top17_acc11>, x<top17_acc11>, x<row_term>
    umulh x<row_term>, x<input_real1>, x<row_scalar>
    adcs x<top17_acc0>, x<top17_acc0>, x<row_term>
    umulh x<row_term>, x<input_real2>, x<row_scalar>
    adcs x<top17_acc1>, x<top17_acc1>, x<row_term>
    umulh x<row_term>, x<input_real3>, x<row_scalar>
    adcs x<top17_acc2>, x<top17_acc2>, x<row_term>
    umulh x<row_term>, x<input_real4>, x<row_scalar>
    adcs x<top17_acc3>, x<top17_acc3>, x<row_term>
    umulh x<row_term>, x<input_real5>, x<row_scalar>
    adcs x<top17_acc4>, x<top17_acc4>, x<row_term>
    umulh x<row_term>, x<input_real6>, x<row_scalar>
    adcs x<top17_acc5>, x<top17_acc5>, x<row_term>
    umulh x<row_term>, x<input_real7>, x<row_scalar>
    adcs x<top17_acc6>, x<top17_acc6>, x<row_term>
    umulh x<row_term>, x<input_real8>, x<row_scalar>
    adcs x<top17_acc7>, x<top17_acc7>, x<row_term>
    umulh x<row_term>, x<input_real9>, x<row_scalar>
    adcs x<top17_acc8>, x<top17_acc8>, x<row_term>
    adc x<top17_acc9>, x<top17_acc9>, xzr
    ldp x<input_imag0>, x<input_imag1>, [x1, #88] // @slothy:reads=[field_buffers]
    ldp x<input_imag2>, x<input_imag3>, [x1, #104] // @slothy:reads=[field_buffers]
    ldp x<input_imag4>, x<input_imag5>, [x1, #120] // @slothy:reads=[field_buffers]
    ldp x<input_imag6>, x<input_imag7>, [x1, #136] // @slothy:reads=[field_buffers]
    ldp x<input_imag8>, x<input_imag9>, [x1, #152] // @slothy:reads=[field_buffers]
    ldr x<input_imag10>, [x1, #168] // @slothy:reads=[field_buffers]
    mov x2, #0x11000000
    and x<row_term>, x<top17_acc11>, x<top17_acc0>
    and x<row_term>, x<row_term>, x<top17_acc1>
    and x<row_term>, x<row_term>, x<top17_acc2>
    and x<row_term>, x<row_term>, x<top17_acc3>
    and x<row_term>, x<row_term>, x<top17_acc4>
    and x<row_term>, x<row_term>, x<top17_acc5>
    and x<row_term>, x<row_term>, x<top17_acc6>
    and x<row_term>, x<row_term>, x<top17_acc7>
    and x<row_term>, x<row_term>, x<top17_acc8>
    adds x<row_term>, x<row_term>, #1
    adc x<row_scalar>, x<top17_acc9>, xzr
    subs x<row_scalar>, x<row_scalar>, x2
    csel x<top17_acc9>, x<row_scalar>, x<top17_acc9>, cs
    adcs x<top17_acc11>, x<top17_acc11>, xzr
    adcs x<top17_acc0>, x<top17_acc0>, xzr
    adcs x<top17_acc1>, x<top17_acc1>, xzr
    adcs x<top17_acc2>, x<top17_acc2>, xzr
    adcs x<top17_acc3>, x<top17_acc3>, xzr
    adcs x<top17_acc4>, x<top17_acc4>, xzr
    adcs x<top17_acc5>, x<top17_acc5>, xzr
    adcs x<top17_acc6>, x<top17_acc6>, xzr
    adcs x<top17_acc7>, x<top17_acc7>, xzr
    adc x<top17_acc8>, x<top17_acc8>, xzr
    stp x<top17_acc11>, x<top17_acc0>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<top17_acc1>, x<top17_acc2>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<top17_acc3>, x<top17_acc4>, [x0, #32] // @slothy:writes=[field_buffers]
    stp x<top17_acc5>, x<top17_acc6>, [x0, #48] // @slothy:writes=[field_buffers]
    stp x<top17_acc7>, x<top17_acc8>, [x0, #64] // @slothy:writes=[field_buffers]
    str x<top17_acc9>, [x0, #80] // @slothy:writes=[field_buffers]
    mov x2, #0x11000000
    // Apply the sparse correction of native row 0.
    umov x<row_scalar>, v<twice0>.d[0]
    mul x<top17_acc0>, x<input_imag0>, x<row_scalar>
    umulh x<top17_acc11>, x<top17_acc0>, x2
    add x<top17_acc0>, x<top17_acc0>, x<top17_acc0>, lsl #4
    lsl x<top17_acc0>, x<top17_acc0>, #24
    mul x<top17_acc1>, x<input_imag1>, x<row_scalar>
    mul x<top17_acc2>, x<input_imag2>, x<row_scalar>
    mul x<top17_acc3>, x<input_imag3>, x<row_scalar>
    mul x<top17_acc4>, x<input_imag4>, x<row_scalar>
    mul x<top17_acc5>, x<input_imag5>, x<row_scalar>
    mul x<top17_acc6>, x<input_imag6>, x<row_scalar>
    mul x<top17_acc7>, x<input_imag7>, x<row_scalar>
    mul x<top17_acc8>, x<input_imag8>, x<row_scalar>
    mul x<top17_acc9>, x<input_imag9>, x<row_scalar>
    mul x<top17_acc10>, x<input_imag10>, x<row_scalar>
    adds x<top17_acc10>, x<top17_acc10>, x<top17_acc0>
    adc x<top17_acc11>, x<top17_acc11>, xzr
    umulh x<row_term>, x<input_imag0>, x<row_scalar>
    adds x<top17_acc1>, x<top17_acc1>, x<row_term>
    umulh x<row_term>, x<input_imag1>, x<row_scalar>
    adcs x<top17_acc2>, x<top17_acc2>, x<row_term>
    umulh x<row_term>, x<input_imag2>, x<row_scalar>
    adcs x<top17_acc3>, x<top17_acc3>, x<row_term>
    umulh x<row_term>, x<input_imag3>, x<row_scalar>
    adcs x<top17_acc4>, x<top17_acc4>, x<row_term>
    umulh x<row_term>, x<input_imag4>, x<row_scalar>
    adcs x<top17_acc5>, x<top17_acc5>, x<row_term>
    umulh x<row_term>, x<input_imag5>, x<row_scalar>
    adcs x<top17_acc6>, x<top17_acc6>, x<row_term>
    umulh x<row_term>, x<input_imag6>, x<row_scalar>
    adcs x<top17_acc7>, x<top17_acc7>, x<row_term>
    umulh x<row_term>, x<input_imag7>, x<row_scalar>
    adcs x<top17_acc8>, x<top17_acc8>, x<row_term>
    umulh x<row_term>, x<input_imag8>, x<row_scalar>
    adcs x<top17_acc9>, x<top17_acc9>, x<row_term>
    umulh x<row_term>, x<input_imag9>, x<row_scalar>
    adcs x<top17_acc10>, x<top17_acc10>, x<row_term>
    umulh x<row_term>, x<input_imag10>, x<row_scalar>
    adc x<top17_acc11>, x<top17_acc11>, x<row_term>
    // Apply the sparse correction of native row 1.
    umov x<row_scalar>, v<twice1>.d[0]
    mul x<row_term>, x<input_imag0>, x<row_scalar>
    adds x<top17_acc1>, x<top17_acc1>, x<row_term>
    umulh x<top17_acc0>, x<top17_acc1>, x2
    add x<top17_acc1>, x<top17_acc1>, x<top17_acc1>, lsl #4
    lsl x<top17_acc1>, x<top17_acc1>, #24
    mul x<row_term>, x<input_imag1>, x<row_scalar>
    adcs x<top17_acc2>, x<top17_acc2>, x<row_term>
    mul x<row_term>, x<input_imag2>, x<row_scalar>
    adcs x<top17_acc3>, x<top17_acc3>, x<row_term>
    mul x<row_term>, x<input_imag3>, x<row_scalar>
    adcs x<top17_acc4>, x<top17_acc4>, x<row_term>
    mul x<row_term>, x<input_imag4>, x<row_scalar>
    adcs x<top17_acc5>, x<top17_acc5>, x<row_term>
    mul x<row_term>, x<input_imag5>, x<row_scalar>
    adcs x<top17_acc6>, x<top17_acc6>, x<row_term>
    mul x<row_term>, x<input_imag6>, x<row_scalar>
    adcs x<top17_acc7>, x<top17_acc7>, x<row_term>
    mul x<row_term>, x<input_imag7>, x<row_scalar>
    adcs x<top17_acc8>, x<top17_acc8>, x<row_term>
    mul x<row_term>, x<input_imag8>, x<row_scalar>
    adcs x<top17_acc9>, x<top17_acc9>, x<row_term>
    mul x<row_term>, x<input_imag9>, x<row_scalar>
    adcs x<top17_acc10>, x<top17_acc10>, x<row_term>
    mul x<row_term>, x<input_imag10>, x<row_scalar>
    adcs x<top17_acc11>, x<top17_acc11>, x<row_term>
    adc x<top17_acc0>, x<top17_acc0>, xzr
    adds x<top17_acc11>, x<top17_acc11>, x<top17_acc1>
    adc x<top17_acc0>, x<top17_acc0>, xzr
    umulh x<row_term>, x<input_imag0>, x<row_scalar>
    adds x<top17_acc2>, x<top17_acc2>, x<row_term>
    umulh x<row_term>, x<input_imag1>, x<row_scalar>
    adcs x<top17_acc3>, x<top17_acc3>, x<row_term>
    umulh x<row_term>, x<input_imag2>, x<row_scalar>
    adcs x<top17_acc4>, x<top17_acc4>, x<row_term>
    umulh x<row_term>, x<input_imag3>, x<row_scalar>
    adcs x<top17_acc5>, x<top17_acc5>, x<row_term>
    umulh x<row_term>, x<input_imag4>, x<row_scalar>
    adcs x<top17_acc6>, x<top17_acc6>, x<row_term>
    umulh x<row_term>, x<input_imag5>, x<row_scalar>
    adcs x<top17_acc7>, x<top17_acc7>, x<row_term>
    umulh x<row_term>, x<input_imag6>, x<row_scalar>
    adcs x<top17_acc8>, x<top17_acc8>, x<row_term>
    umulh x<row_term>, x<input_imag7>, x<row_scalar>
    adcs x<top17_acc9>, x<top17_acc9>, x<row_term>
    umulh x<row_term>, x<input_imag8>, x<row_scalar>
    adcs x<top17_acc10>, x<top17_acc10>, x<row_term>
    umulh x<row_term>, x<input_imag9>, x<row_scalar>
    adcs x<top17_acc11>, x<top17_acc11>, x<row_term>
    umulh x<row_term>, x<input_imag10>, x<row_scalar>
    adc x<top17_acc0>, x<top17_acc0>, x<row_term>
    // Apply the sparse correction of native row 2.
    umov x<row_scalar>, v<twice2>.d[0]
    mul x<row_term>, x<input_imag0>, x<row_scalar>
    adds x<top17_acc2>, x<top17_acc2>, x<row_term>
    umulh x<top17_acc1>, x<top17_acc2>, x2
    add x<top17_acc2>, x<top17_acc2>, x<top17_acc2>, lsl #4
    lsl x<top17_acc2>, x<top17_acc2>, #24
    mul x<row_term>, x<input_imag1>, x<row_scalar>
    adcs x<top17_acc3>, x<top17_acc3>, x<row_term>
    mul x<row_term>, x<input_imag2>, x<row_scalar>
    adcs x<top17_acc4>, x<top17_acc4>, x<row_term>
    mul x<row_term>, x<input_imag3>, x<row_scalar>
    adcs x<top17_acc5>, x<top17_acc5>, x<row_term>
    mul x<row_term>, x<input_imag4>, x<row_scalar>
    adcs x<top17_acc6>, x<top17_acc6>, x<row_term>
    mul x<row_term>, x<input_imag5>, x<row_scalar>
    adcs x<top17_acc7>, x<top17_acc7>, x<row_term>
    mul x<row_term>, x<input_imag6>, x<row_scalar>
    adcs x<top17_acc8>, x<top17_acc8>, x<row_term>
    mul x<row_term>, x<input_imag7>, x<row_scalar>
    adcs x<top17_acc9>, x<top17_acc9>, x<row_term>
    mul x<row_term>, x<input_imag8>, x<row_scalar>
    adcs x<top17_acc10>, x<top17_acc10>, x<row_term>
    mul x<row_term>, x<input_imag9>, x<row_scalar>
    adcs x<top17_acc11>, x<top17_acc11>, x<row_term>
    mul x<row_term>, x<input_imag10>, x<row_scalar>
    adcs x<top17_acc0>, x<top17_acc0>, x<row_term>
    adc x<top17_acc1>, x<top17_acc1>, xzr
    adds x<top17_acc0>, x<top17_acc0>, x<top17_acc2>
    adc x<top17_acc1>, x<top17_acc1>, xzr
    umulh x<row_term>, x<input_imag0>, x<row_scalar>
    adds x<top17_acc3>, x<top17_acc3>, x<row_term>
    umulh x<row_term>, x<input_imag1>, x<row_scalar>
    adcs x<top17_acc4>, x<top17_acc4>, x<row_term>
    umulh x<row_term>, x<input_imag2>, x<row_scalar>
    adcs x<top17_acc5>, x<top17_acc5>, x<row_term>
    umulh x<row_term>, x<input_imag3>, x<row_scalar>
    adcs x<top17_acc6>, x<top17_acc6>, x<row_term>
    umulh x<row_term>, x<input_imag4>, x<row_scalar>
    adcs x<top17_acc7>, x<top17_acc7>, x<row_term>
    umulh x<row_term>, x<input_imag5>, x<row_scalar>
    adcs x<top17_acc8>, x<top17_acc8>, x<row_term>
    umulh x<row_term>, x<input_imag6>, x<row_scalar>
    adcs x<top17_acc9>, x<top17_acc9>, x<row_term>
    umulh x<row_term>, x<input_imag7>, x<row_scalar>
    adcs x<top17_acc10>, x<top17_acc10>, x<row_term>
    umulh x<row_term>, x<input_imag8>, x<row_scalar>
    adcs x<top17_acc11>, x<top17_acc11>, x<row_term>
    umulh x<row_term>, x<input_imag9>, x<row_scalar>
    adcs x<top17_acc0>, x<top17_acc0>, x<row_term>
    umulh x<row_term>, x<input_imag10>, x<row_scalar>
    adc x<top17_acc1>, x<top17_acc1>, x<row_term>
    // Apply the sparse correction of native row 3.
    umov x<row_scalar>, v<twice3>.d[0]
    mul x<row_term>, x<input_imag0>, x<row_scalar>
    adds x<top17_acc3>, x<top17_acc3>, x<row_term>
    umulh x<top17_acc2>, x<top17_acc3>, x2
    add x<top17_acc3>, x<top17_acc3>, x<top17_acc3>, lsl #4
    lsl x<top17_acc3>, x<top17_acc3>, #24
    mul x<row_term>, x<input_imag1>, x<row_scalar>
    adcs x<top17_acc4>, x<top17_acc4>, x<row_term>
    mul x<row_term>, x<input_imag2>, x<row_scalar>
    adcs x<top17_acc5>, x<top17_acc5>, x<row_term>
    mul x<row_term>, x<input_imag3>, x<row_scalar>
    adcs x<top17_acc6>, x<top17_acc6>, x<row_term>
    mul x<row_term>, x<input_imag4>, x<row_scalar>
    adcs x<top17_acc7>, x<top17_acc7>, x<row_term>
    mul x<row_term>, x<input_imag5>, x<row_scalar>
    adcs x<top17_acc8>, x<top17_acc8>, x<row_term>
    mul x<row_term>, x<input_imag6>, x<row_scalar>
    adcs x<top17_acc9>, x<top17_acc9>, x<row_term>
    mul x<row_term>, x<input_imag7>, x<row_scalar>
    adcs x<top17_acc10>, x<top17_acc10>, x<row_term>
    mul x<row_term>, x<input_imag8>, x<row_scalar>
    adcs x<top17_acc11>, x<top17_acc11>, x<row_term>
    mul x<row_term>, x<input_imag9>, x<row_scalar>
    adcs x<top17_acc0>, x<top17_acc0>, x<row_term>
    mul x<row_term>, x<input_imag10>, x<row_scalar>
    adcs x<top17_acc1>, x<top17_acc1>, x<row_term>
    adc x<top17_acc2>, x<top17_acc2>, xzr
    adds x<top17_acc1>, x<top17_acc1>, x<top17_acc3>
    adc x<top17_acc2>, x<top17_acc2>, xzr
    umulh x<row_term>, x<input_imag0>, x<row_scalar>
    adds x<top17_acc4>, x<top17_acc4>, x<row_term>
    umulh x<row_term>, x<input_imag1>, x<row_scalar>
    adcs x<top17_acc5>, x<top17_acc5>, x<row_term>
    umulh x<row_term>, x<input_imag2>, x<row_scalar>
    adcs x<top17_acc6>, x<top17_acc6>, x<row_term>
    umulh x<row_term>, x<input_imag3>, x<row_scalar>
    adcs x<top17_acc7>, x<top17_acc7>, x<row_term>
    umulh x<row_term>, x<input_imag4>, x<row_scalar>
    adcs x<top17_acc8>, x<top17_acc8>, x<row_term>
    umulh x<row_term>, x<input_imag5>, x<row_scalar>
    adcs x<top17_acc9>, x<top17_acc9>, x<row_term>
    umulh x<row_term>, x<input_imag6>, x<row_scalar>
    adcs x<top17_acc10>, x<top17_acc10>, x<row_term>
    umulh x<row_term>, x<input_imag7>, x<row_scalar>
    adcs x<top17_acc11>, x<top17_acc11>, x<row_term>
    umulh x<row_term>, x<input_imag8>, x<row_scalar>
    adcs x<top17_acc0>, x<top17_acc0>, x<row_term>
    umulh x<row_term>, x<input_imag9>, x<row_scalar>
    adcs x<top17_acc1>, x<top17_acc1>, x<row_term>
    umulh x<row_term>, x<input_imag10>, x<row_scalar>
    adc x<top17_acc2>, x<top17_acc2>, x<row_term>
    // Apply the sparse correction of native row 4.
    umov x<row_scalar>, v<twice4>.d[0]
    mul x<row_term>, x<input_imag0>, x<row_scalar>
    adds x<top17_acc4>, x<top17_acc4>, x<row_term>
    umulh x<top17_acc3>, x<top17_acc4>, x2
    add x<top17_acc4>, x<top17_acc4>, x<top17_acc4>, lsl #4
    lsl x<top17_acc4>, x<top17_acc4>, #24
    mul x<row_term>, x<input_imag1>, x<row_scalar>
    adcs x<top17_acc5>, x<top17_acc5>, x<row_term>
    mul x<row_term>, x<input_imag2>, x<row_scalar>
    adcs x<top17_acc6>, x<top17_acc6>, x<row_term>
    mul x<row_term>, x<input_imag3>, x<row_scalar>
    adcs x<top17_acc7>, x<top17_acc7>, x<row_term>
    mul x<row_term>, x<input_imag4>, x<row_scalar>
    adcs x<top17_acc8>, x<top17_acc8>, x<row_term>
    mul x<row_term>, x<input_imag5>, x<row_scalar>
    adcs x<top17_acc9>, x<top17_acc9>, x<row_term>
    mul x<row_term>, x<input_imag6>, x<row_scalar>
    adcs x<top17_acc10>, x<top17_acc10>, x<row_term>
    mul x<row_term>, x<input_imag7>, x<row_scalar>
    adcs x<top17_acc11>, x<top17_acc11>, x<row_term>
    mul x<row_term>, x<input_imag8>, x<row_scalar>
    adcs x<top17_acc0>, x<top17_acc0>, x<row_term>
    mul x<row_term>, x<input_imag9>, x<row_scalar>
    adcs x<top17_acc1>, x<top17_acc1>, x<row_term>
    mul x<row_term>, x<input_imag10>, x<row_scalar>
    adcs x<top17_acc2>, x<top17_acc2>, x<row_term>
    adc x<top17_acc3>, x<top17_acc3>, xzr
    adds x<top17_acc2>, x<top17_acc2>, x<top17_acc4>
    adc x<top17_acc3>, x<top17_acc3>, xzr
    umulh x<row_term>, x<input_imag0>, x<row_scalar>
    adds x<top17_acc5>, x<top17_acc5>, x<row_term>
    umulh x<row_term>, x<input_imag1>, x<row_scalar>
    adcs x<top17_acc6>, x<top17_acc6>, x<row_term>
    umulh x<row_term>, x<input_imag2>, x<row_scalar>
    adcs x<top17_acc7>, x<top17_acc7>, x<row_term>
    umulh x<row_term>, x<input_imag3>, x<row_scalar>
    adcs x<top17_acc8>, x<top17_acc8>, x<row_term>
    umulh x<row_term>, x<input_imag4>, x<row_scalar>
    adcs x<top17_acc9>, x<top17_acc9>, x<row_term>
    umulh x<row_term>, x<input_imag5>, x<row_scalar>
    adcs x<top17_acc10>, x<top17_acc10>, x<row_term>
    umulh x<row_term>, x<input_imag6>, x<row_scalar>
    adcs x<top17_acc11>, x<top17_acc11>, x<row_term>
    umulh x<row_term>, x<input_imag7>, x<row_scalar>
    adcs x<top17_acc0>, x<top17_acc0>, x<row_term>
    umulh x<row_term>, x<input_imag8>, x<row_scalar>
    adcs x<top17_acc1>, x<top17_acc1>, x<row_term>
    umulh x<row_term>, x<input_imag9>, x<row_scalar>
    adcs x<top17_acc2>, x<top17_acc2>, x<row_term>
    umulh x<row_term>, x<input_imag10>, x<row_scalar>
    adc x<top17_acc3>, x<top17_acc3>, x<row_term>
    // Apply the sparse correction of native row 5.
    umov x<row_scalar>, v<twice5>.d[0]
    mul x<row_term>, x<input_imag0>, x<row_scalar>
    adds x<top17_acc5>, x<top17_acc5>, x<row_term>
    umulh x<top17_acc4>, x<top17_acc5>, x2
    add x<top17_acc5>, x<top17_acc5>, x<top17_acc5>, lsl #4
    lsl x<top17_acc5>, x<top17_acc5>, #24
    mul x<row_term>, x<input_imag1>, x<row_scalar>
    adcs x<top17_acc6>, x<top17_acc6>, x<row_term>
    mul x<row_term>, x<input_imag2>, x<row_scalar>
    adcs x<top17_acc7>, x<top17_acc7>, x<row_term>
    mul x<row_term>, x<input_imag3>, x<row_scalar>
    adcs x<top17_acc8>, x<top17_acc8>, x<row_term>
    mul x<row_term>, x<input_imag4>, x<row_scalar>
    adcs x<top17_acc9>, x<top17_acc9>, x<row_term>
    mul x<row_term>, x<input_imag5>, x<row_scalar>
    adcs x<top17_acc10>, x<top17_acc10>, x<row_term>
    mul x<row_term>, x<input_imag6>, x<row_scalar>
    adcs x<top17_acc11>, x<top17_acc11>, x<row_term>
    mul x<row_term>, x<input_imag7>, x<row_scalar>
    adcs x<top17_acc0>, x<top17_acc0>, x<row_term>
    mul x<row_term>, x<input_imag8>, x<row_scalar>
    adcs x<top17_acc1>, x<top17_acc1>, x<row_term>
    mul x<row_term>, x<input_imag9>, x<row_scalar>
    adcs x<top17_acc2>, x<top17_acc2>, x<row_term>
    mul x<row_term>, x<input_imag10>, x<row_scalar>
    adcs x<top17_acc3>, x<top17_acc3>, x<row_term>
    adc x<top17_acc4>, x<top17_acc4>, xzr
    adds x<top17_acc3>, x<top17_acc3>, x<top17_acc5>
    adc x<top17_acc4>, x<top17_acc4>, xzr
    umulh x<row_term>, x<input_imag0>, x<row_scalar>
    adds x<top17_acc6>, x<top17_acc6>, x<row_term>
    umulh x<row_term>, x<input_imag1>, x<row_scalar>
    adcs x<top17_acc7>, x<top17_acc7>, x<row_term>
    umulh x<row_term>, x<input_imag2>, x<row_scalar>
    adcs x<top17_acc8>, x<top17_acc8>, x<row_term>
    umulh x<row_term>, x<input_imag3>, x<row_scalar>
    adcs x<top17_acc9>, x<top17_acc9>, x<row_term>
    umulh x<row_term>, x<input_imag4>, x<row_scalar>
    adcs x<top17_acc10>, x<top17_acc10>, x<row_term>
    umulh x<row_term>, x<input_imag5>, x<row_scalar>
    adcs x<top17_acc11>, x<top17_acc11>, x<row_term>
    umulh x<row_term>, x<input_imag6>, x<row_scalar>
    adcs x<top17_acc0>, x<top17_acc0>, x<row_term>
    umulh x<row_term>, x<input_imag7>, x<row_scalar>
    adcs x<top17_acc1>, x<top17_acc1>, x<row_term>
    umulh x<row_term>, x<input_imag8>, x<row_scalar>
    adcs x<top17_acc2>, x<top17_acc2>, x<row_term>
    umulh x<row_term>, x<input_imag9>, x<row_scalar>
    adcs x<top17_acc3>, x<top17_acc3>, x<row_term>
    umulh x<row_term>, x<input_imag10>, x<row_scalar>
    adc x<top17_acc4>, x<top17_acc4>, x<row_term>
    // Apply the sparse correction of native row 6.
    umov x<row_scalar>, v<twice6>.d[0]
    mul x<row_term>, x<input_imag0>, x<row_scalar>
    adds x<top17_acc6>, x<top17_acc6>, x<row_term>
    umulh x<top17_acc5>, x<top17_acc6>, x2
    add x<top17_acc6>, x<top17_acc6>, x<top17_acc6>, lsl #4
    lsl x<top17_acc6>, x<top17_acc6>, #24
    mul x<row_term>, x<input_imag1>, x<row_scalar>
    adcs x<top17_acc7>, x<top17_acc7>, x<row_term>
    mul x<row_term>, x<input_imag2>, x<row_scalar>
    adcs x<top17_acc8>, x<top17_acc8>, x<row_term>
    mul x<row_term>, x<input_imag3>, x<row_scalar>
    adcs x<top17_acc9>, x<top17_acc9>, x<row_term>
    mul x<row_term>, x<input_imag4>, x<row_scalar>
    adcs x<top17_acc10>, x<top17_acc10>, x<row_term>
    mul x<row_term>, x<input_imag5>, x<row_scalar>
    adcs x<top17_acc11>, x<top17_acc11>, x<row_term>
    mul x<row_term>, x<input_imag6>, x<row_scalar>
    adcs x<top17_acc0>, x<top17_acc0>, x<row_term>
    mul x<row_term>, x<input_imag7>, x<row_scalar>
    adcs x<top17_acc1>, x<top17_acc1>, x<row_term>
    mul x<row_term>, x<input_imag8>, x<row_scalar>
    adcs x<top17_acc2>, x<top17_acc2>, x<row_term>
    mul x<row_term>, x<input_imag9>, x<row_scalar>
    adcs x<top17_acc3>, x<top17_acc3>, x<row_term>
    mul x<row_term>, x<input_imag10>, x<row_scalar>
    adcs x<top17_acc4>, x<top17_acc4>, x<row_term>
    adc x<top17_acc5>, x<top17_acc5>, xzr
    adds x<top17_acc4>, x<top17_acc4>, x<top17_acc6>
    adc x<top17_acc5>, x<top17_acc5>, xzr
    umulh x<row_term>, x<input_imag0>, x<row_scalar>
    adds x<top17_acc7>, x<top17_acc7>, x<row_term>
    umulh x<row_term>, x<input_imag1>, x<row_scalar>
    adcs x<top17_acc8>, x<top17_acc8>, x<row_term>
    umulh x<row_term>, x<input_imag2>, x<row_scalar>
    adcs x<top17_acc9>, x<top17_acc9>, x<row_term>
    umulh x<row_term>, x<input_imag3>, x<row_scalar>
    adcs x<top17_acc10>, x<top17_acc10>, x<row_term>
    umulh x<row_term>, x<input_imag4>, x<row_scalar>
    adcs x<top17_acc11>, x<top17_acc11>, x<row_term>
    umulh x<row_term>, x<input_imag5>, x<row_scalar>
    adcs x<top17_acc0>, x<top17_acc0>, x<row_term>
    umulh x<row_term>, x<input_imag6>, x<row_scalar>
    adcs x<top17_acc1>, x<top17_acc1>, x<row_term>
    umulh x<row_term>, x<input_imag7>, x<row_scalar>
    adcs x<top17_acc2>, x<top17_acc2>, x<row_term>
    umulh x<row_term>, x<input_imag8>, x<row_scalar>
    adcs x<top17_acc3>, x<top17_acc3>, x<row_term>
    umulh x<row_term>, x<input_imag9>, x<row_scalar>
    adcs x<top17_acc4>, x<top17_acc4>, x<row_term>
    umulh x<row_term>, x<input_imag10>, x<row_scalar>
    adc x<top17_acc5>, x<top17_acc5>, x<row_term>
    // Apply the sparse correction of native row 7.
    umov x<row_scalar>, v<twice7>.d[0]
    mul x<row_term>, x<input_imag0>, x<row_scalar>
    adds x<top17_acc7>, x<top17_acc7>, x<row_term>
    umulh x<top17_acc6>, x<top17_acc7>, x2
    add x<top17_acc7>, x<top17_acc7>, x<top17_acc7>, lsl #4
    lsl x<top17_acc7>, x<top17_acc7>, #24
    mul x<row_term>, x<input_imag1>, x<row_scalar>
    adcs x<top17_acc8>, x<top17_acc8>, x<row_term>
    mul x<row_term>, x<input_imag2>, x<row_scalar>
    adcs x<top17_acc9>, x<top17_acc9>, x<row_term>
    mul x<row_term>, x<input_imag3>, x<row_scalar>
    adcs x<top17_acc10>, x<top17_acc10>, x<row_term>
    mul x<row_term>, x<input_imag4>, x<row_scalar>
    adcs x<top17_acc11>, x<top17_acc11>, x<row_term>
    mul x<row_term>, x<input_imag5>, x<row_scalar>
    adcs x<top17_acc0>, x<top17_acc0>, x<row_term>
    mul x<row_term>, x<input_imag6>, x<row_scalar>
    adcs x<top17_acc1>, x<top17_acc1>, x<row_term>
    mul x<row_term>, x<input_imag7>, x<row_scalar>
    adcs x<top17_acc2>, x<top17_acc2>, x<row_term>
    mul x<row_term>, x<input_imag8>, x<row_scalar>
    adcs x<top17_acc3>, x<top17_acc3>, x<row_term>
    mul x<row_term>, x<input_imag9>, x<row_scalar>
    adcs x<top17_acc4>, x<top17_acc4>, x<row_term>
    mul x<row_term>, x<input_imag10>, x<row_scalar>
    adcs x<top17_acc5>, x<top17_acc5>, x<row_term>
    adc x<top17_acc6>, x<top17_acc6>, xzr
    adds x<top17_acc5>, x<top17_acc5>, x<top17_acc7>
    adc x<top17_acc6>, x<top17_acc6>, xzr
    umulh x<row_term>, x<input_imag0>, x<row_scalar>
    adds x<top17_acc8>, x<top17_acc8>, x<row_term>
    umulh x<row_term>, x<input_imag1>, x<row_scalar>
    adcs x<top17_acc9>, x<top17_acc9>, x<row_term>
    umulh x<row_term>, x<input_imag2>, x<row_scalar>
    adcs x<top17_acc10>, x<top17_acc10>, x<row_term>
    umulh x<row_term>, x<input_imag3>, x<row_scalar>
    adcs x<top17_acc11>, x<top17_acc11>, x<row_term>
    umulh x<row_term>, x<input_imag4>, x<row_scalar>
    adcs x<top17_acc0>, x<top17_acc0>, x<row_term>
    umulh x<row_term>, x<input_imag5>, x<row_scalar>
    adcs x<top17_acc1>, x<top17_acc1>, x<row_term>
    umulh x<row_term>, x<input_imag6>, x<row_scalar>
    adcs x<top17_acc2>, x<top17_acc2>, x<row_term>
    umulh x<row_term>, x<input_imag7>, x<row_scalar>
    adcs x<top17_acc3>, x<top17_acc3>, x<row_term>
    umulh x<row_term>, x<input_imag8>, x<row_scalar>
    adcs x<top17_acc4>, x<top17_acc4>, x<row_term>
    umulh x<row_term>, x<input_imag9>, x<row_scalar>
    adcs x<top17_acc5>, x<top17_acc5>, x<row_term>
    umulh x<row_term>, x<input_imag10>, x<row_scalar>
    adc x<top17_acc6>, x<top17_acc6>, x<row_term>
    // Apply the sparse correction of native row 8.
    umov x<row_scalar>, v<twice8>.d[0]
    mul x<row_term>, x<input_imag0>, x<row_scalar>
    adds x<top17_acc8>, x<top17_acc8>, x<row_term>
    umulh x<top17_acc7>, x<top17_acc8>, x2
    add x<top17_acc8>, x<top17_acc8>, x<top17_acc8>, lsl #4
    lsl x<top17_acc8>, x<top17_acc8>, #24
    mul x<row_term>, x<input_imag1>, x<row_scalar>
    adcs x<top17_acc9>, x<top17_acc9>, x<row_term>
    mul x<row_term>, x<input_imag2>, x<row_scalar>
    adcs x<top17_acc10>, x<top17_acc10>, x<row_term>
    mul x<row_term>, x<input_imag3>, x<row_scalar>
    adcs x<top17_acc11>, x<top17_acc11>, x<row_term>
    mul x<row_term>, x<input_imag4>, x<row_scalar>
    adcs x<top17_acc0>, x<top17_acc0>, x<row_term>
    mul x<row_term>, x<input_imag5>, x<row_scalar>
    adcs x<top17_acc1>, x<top17_acc1>, x<row_term>
    mul x<row_term>, x<input_imag6>, x<row_scalar>
    adcs x<top17_acc2>, x<top17_acc2>, x<row_term>
    mul x<row_term>, x<input_imag7>, x<row_scalar>
    adcs x<top17_acc3>, x<top17_acc3>, x<row_term>
    mul x<row_term>, x<input_imag8>, x<row_scalar>
    adcs x<top17_acc4>, x<top17_acc4>, x<row_term>
    mul x<row_term>, x<input_imag9>, x<row_scalar>
    adcs x<top17_acc5>, x<top17_acc5>, x<row_term>
    mul x<row_term>, x<input_imag10>, x<row_scalar>
    adcs x<top17_acc6>, x<top17_acc6>, x<row_term>
    adc x<top17_acc7>, x<top17_acc7>, xzr
    adds x<top17_acc6>, x<top17_acc6>, x<top17_acc8>
    adc x<top17_acc7>, x<top17_acc7>, xzr
    umulh x<row_term>, x<input_imag0>, x<row_scalar>
    adds x<top17_acc9>, x<top17_acc9>, x<row_term>
    umulh x<row_term>, x<input_imag1>, x<row_scalar>
    adcs x<top17_acc10>, x<top17_acc10>, x<row_term>
    umulh x<row_term>, x<input_imag2>, x<row_scalar>
    adcs x<top17_acc11>, x<top17_acc11>, x<row_term>
    umulh x<row_term>, x<input_imag3>, x<row_scalar>
    adcs x<top17_acc0>, x<top17_acc0>, x<row_term>
    umulh x<row_term>, x<input_imag4>, x<row_scalar>
    adcs x<top17_acc1>, x<top17_acc1>, x<row_term>
    umulh x<row_term>, x<input_imag5>, x<row_scalar>
    adcs x<top17_acc2>, x<top17_acc2>, x<row_term>
    umulh x<row_term>, x<input_imag6>, x<row_scalar>
    adcs x<top17_acc3>, x<top17_acc3>, x<row_term>
    umulh x<row_term>, x<input_imag7>, x<row_scalar>
    adcs x<top17_acc4>, x<top17_acc4>, x<row_term>
    umulh x<row_term>, x<input_imag8>, x<row_scalar>
    adcs x<top17_acc5>, x<top17_acc5>, x<row_term>
    umulh x<row_term>, x<input_imag9>, x<row_scalar>
    adcs x<top17_acc6>, x<top17_acc6>, x<row_term>
    umulh x<row_term>, x<input_imag10>, x<row_scalar>
    adc x<top17_acc7>, x<top17_acc7>, x<row_term>
    // Apply the sparse correction of native row 9.
    umov x<row_scalar>, v<twice9>.d[0]
    mul x<row_term>, x<input_imag0>, x<row_scalar>
    adds x<top17_acc9>, x<top17_acc9>, x<row_term>
    umulh x<top17_acc8>, x<top17_acc9>, x2
    add x<top17_acc9>, x<top17_acc9>, x<top17_acc9>, lsl #4
    lsl x<top17_acc9>, x<top17_acc9>, #24
    mul x<row_term>, x<input_imag1>, x<row_scalar>
    adcs x<top17_acc10>, x<top17_acc10>, x<row_term>
    mul x<row_term>, x<input_imag2>, x<row_scalar>
    adcs x<top17_acc11>, x<top17_acc11>, x<row_term>
    mul x<row_term>, x<input_imag3>, x<row_scalar>
    adcs x<top17_acc0>, x<top17_acc0>, x<row_term>
    mul x<row_term>, x<input_imag4>, x<row_scalar>
    adcs x<top17_acc1>, x<top17_acc1>, x<row_term>
    mul x<row_term>, x<input_imag5>, x<row_scalar>
    adcs x<top17_acc2>, x<top17_acc2>, x<row_term>
    mul x<row_term>, x<input_imag6>, x<row_scalar>
    adcs x<top17_acc3>, x<top17_acc3>, x<row_term>
    mul x<row_term>, x<input_imag7>, x<row_scalar>
    adcs x<top17_acc4>, x<top17_acc4>, x<row_term>
    mul x<row_term>, x<input_imag8>, x<row_scalar>
    adcs x<top17_acc5>, x<top17_acc5>, x<row_term>
    mul x<row_term>, x<input_imag9>, x<row_scalar>
    adcs x<top17_acc6>, x<top17_acc6>, x<row_term>
    mul x<row_term>, x<input_imag10>, x<row_scalar>
    adcs x<top17_acc7>, x<top17_acc7>, x<row_term>
    adc x<top17_acc8>, x<top17_acc8>, xzr
    adds x<top17_acc7>, x<top17_acc7>, x<top17_acc9>
    adc x<top17_acc8>, x<top17_acc8>, xzr
    umulh x<row_term>, x<input_imag0>, x<row_scalar>
    adds x<top17_acc10>, x<top17_acc10>, x<row_term>
    umulh x<row_term>, x<input_imag1>, x<row_scalar>
    adcs x<top17_acc11>, x<top17_acc11>, x<row_term>
    umulh x<row_term>, x<input_imag2>, x<row_scalar>
    adcs x<top17_acc0>, x<top17_acc0>, x<row_term>
    umulh x<row_term>, x<input_imag3>, x<row_scalar>
    adcs x<top17_acc1>, x<top17_acc1>, x<row_term>
    umulh x<row_term>, x<input_imag4>, x<row_scalar>
    adcs x<top17_acc2>, x<top17_acc2>, x<row_term>
    umulh x<row_term>, x<input_imag5>, x<row_scalar>
    adcs x<top17_acc3>, x<top17_acc3>, x<row_term>
    umulh x<row_term>, x<input_imag6>, x<row_scalar>
    adcs x<top17_acc4>, x<top17_acc4>, x<row_term>
    umulh x<row_term>, x<input_imag7>, x<row_scalar>
    adcs x<top17_acc5>, x<top17_acc5>, x<row_term>
    umulh x<row_term>, x<input_imag8>, x<row_scalar>
    adcs x<top17_acc6>, x<top17_acc6>, x<row_term>
    umulh x<row_term>, x<input_imag9>, x<row_scalar>
    adcs x<top17_acc7>, x<top17_acc7>, x<row_term>
    umulh x<row_term>, x<input_imag10>, x<row_scalar>
    adc x<top17_acc8>, x<top17_acc8>, x<row_term>
    // Apply the sparse correction of native row 10.
    umov x<row_scalar>, v<twice10>.d[0]
    mul x<row_term>, x<input_imag0>, x<row_scalar>
    adds x<top17_acc10>, x<top17_acc10>, x<row_term>
    umulh x<top17_acc9>, x<top17_acc10>, x2
    add x<top17_acc10>, x<top17_acc10>, x<top17_acc10>, lsl #4
    lsl x<top17_acc10>, x<top17_acc10>, #24
    mul x<row_term>, x<input_imag1>, x<row_scalar>
    adcs x<top17_acc11>, x<top17_acc11>, x<row_term>
    mul x<row_term>, x<input_imag2>, x<row_scalar>
    adcs x<top17_acc0>, x<top17_acc0>, x<row_term>
    mul x<row_term>, x<input_imag3>, x<row_scalar>
    adcs x<top17_acc1>, x<top17_acc1>, x<row_term>
    mul x<row_term>, x<input_imag4>, x<row_scalar>
    adcs x<top17_acc2>, x<top17_acc2>, x<row_term>
    mul x<row_term>, x<input_imag5>, x<row_scalar>
    adcs x<top17_acc3>, x<top17_acc3>, x<row_term>
    mul x<row_term>, x<input_imag6>, x<row_scalar>
    adcs x<top17_acc4>, x<top17_acc4>, x<row_term>
    mul x<row_term>, x<input_imag7>, x<row_scalar>
    adcs x<top17_acc5>, x<top17_acc5>, x<row_term>
    mul x<row_term>, x<input_imag8>, x<row_scalar>
    adcs x<top17_acc6>, x<top17_acc6>, x<row_term>
    mul x<row_term>, x<input_imag9>, x<row_scalar>
    adcs x<top17_acc7>, x<top17_acc7>, x<row_term>
    mul x<row_term>, x<input_imag10>, x<row_scalar>
    adcs x<top17_acc8>, x<top17_acc8>, x<row_term>
    adc x<top17_acc9>, x<top17_acc9>, xzr
    adds x<top17_acc8>, x<top17_acc8>, x<top17_acc10>
    adc x<top17_acc9>, x<top17_acc9>, xzr
    umulh x<row_term>, x<input_imag0>, x<row_scalar>
    adds x<top17_acc11>, x<top17_acc11>, x<row_term>
    umulh x<row_term>, x<input_imag1>, x<row_scalar>
    adcs x<top17_acc0>, x<top17_acc0>, x<row_term>
    umulh x<row_term>, x<input_imag2>, x<row_scalar>
    adcs x<top17_acc1>, x<top17_acc1>, x<row_term>
    umulh x<row_term>, x<input_imag3>, x<row_scalar>
    adcs x<top17_acc2>, x<top17_acc2>, x<row_term>
    umulh x<row_term>, x<input_imag4>, x<row_scalar>
    adcs x<top17_acc3>, x<top17_acc3>, x<row_term>
    umulh x<row_term>, x<input_imag5>, x<row_scalar>
    adcs x<top17_acc4>, x<top17_acc4>, x<row_term>
    umulh x<row_term>, x<input_imag6>, x<row_scalar>
    adcs x<top17_acc5>, x<top17_acc5>, x<row_term>
    umulh x<row_term>, x<input_imag7>, x<row_scalar>
    adcs x<top17_acc6>, x<top17_acc6>, x<row_term>
    umulh x<row_term>, x<input_imag8>, x<row_scalar>
    adcs x<top17_acc7>, x<top17_acc7>, x<row_term>
    umulh x<row_term>, x<input_imag9>, x<row_scalar>
    adcs x<top17_acc8>, x<top17_acc8>, x<row_term>
    adc x<top17_acc9>, x<top17_acc9>, xzr
    mov x2, #0x11000000
    and x<row_term>, x<top17_acc11>, x<top17_acc0>
    and x<row_term>, x<row_term>, x<top17_acc1>
    and x<row_term>, x<row_term>, x<top17_acc2>
    and x<row_term>, x<row_term>, x<top17_acc3>
    and x<row_term>, x<row_term>, x<top17_acc4>
    and x<row_term>, x<row_term>, x<top17_acc5>
    and x<row_term>, x<row_term>, x<top17_acc6>
    and x<row_term>, x<row_term>, x<top17_acc7>
    and x<row_term>, x<row_term>, x<top17_acc8>
    adds x<row_term>, x<row_term>, #1
    adc x<row_scalar>, x<top17_acc9>, xzr
    subs x<row_scalar>, x<row_scalar>, x2
    csel x<top17_acc9>, x<row_scalar>, x<top17_acc9>, cs
    adcs x<top17_acc11>, x<top17_acc11>, xzr
    adcs x<top17_acc0>, x<top17_acc0>, xzr
    adcs x<top17_acc1>, x<top17_acc1>, xzr
    adcs x<top17_acc2>, x<top17_acc2>, xzr
    adcs x<top17_acc3>, x<top17_acc3>, xzr
    adcs x<top17_acc4>, x<top17_acc4>, xzr
    adcs x<top17_acc5>, x<top17_acc5>, xzr
    adcs x<top17_acc6>, x<top17_acc6>, xzr
    adcs x<top17_acc7>, x<top17_acc7>, xzr
    adc x<top17_acc8>, x<top17_acc8>, xzr
    stp x<top17_acc11>, x<top17_acc0>, [x0, #88] // @slothy:writes=[field_buffers]
    stp x<top17_acc1>, x<top17_acc2>, [x0, #104] // @slothy:writes=[field_buffers]
    stp x<top17_acc3>, x<top17_acc4>, [x0, #120] // @slothy:writes=[field_buffers]
    stp x<top17_acc5>, x<top17_acc6>, [x0, #136] // @slothy:writes=[field_buffers]
    stp x<top17_acc7>, x<top17_acc8>, [x0, #152] // @slothy:writes=[field_buffers]
    str x<top17_acc9>, [x0, #168] // @slothy:writes=[field_buffers]
slothy_zone0_end:

    ldp x27, x28, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #80
    ret
.size fe17t2p664m1_xp2a1_montsqr_ulazy2p_ucano, .-fe17t2p664m1_xp2a1_montsqr_ulazy2p_ucano
.section .note.GNU-stack,"",%progbits
