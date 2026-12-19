// @id: gf_fp2_27t2p500m1_xp2a1_montsqr_ulazy2p_ucano__19
// @tags: fp2, montgomery, square, cios-row, register-stream, ulazy2p-ucano, fmov-pack
// @parent: gf_fp2_27t2p500m1_xp2a1_montsqr_ulazy2p_ucano__18
// @note: Use tail and tail sparse row folds with lanes streamed words. Recover the original imaginary input via simd.

// x0 = out, x1 = a. Inputs are in [0,2p), outputs are in [0,p), and R = 2^512.
.text
.p2align 6
.global fe27t2p500m1_xp2a1_montsqr_ulazy2p_ucano
.type fe27t2p500m1_xp2a1_montsqr_ulazy2p_ucano, %function
fe27t2p500m1_xp2a1_montsqr_ulazy2p_ucano:
    stp x19, x20, [sp, #-48]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
slothy_zone0_begin:
    ldp x<resident_a0>, x<resident_a1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<resident_a2>, x<resident_a3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<resident_a4>, x<resident_a5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<resident_a6>, x<resident_a7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<resident_b0>, x<resident_b1>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<resident_b2>, x<resident_b3>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<resident_b4>, x<resident_b5>, [x1, #96] // @slothy:reads=[field_buffers]
    ldp x<resident_b6>, x<resident_b7>, [x1, #112] // @slothy:reads=[field_buffers]
    adds x<packed_word0>, x<resident_a0>, x<resident_b0>
    fmov d<sum0>, x<packed_word0>
    adcs x<packed_word1>, x<resident_a1>, x<resident_b1>
    fmov d<sum1>, x<packed_word1>
    adcs x<packed_word0>, x<resident_a2>, x<resident_b2>
    fmov d<sum2>, x<packed_word0>
    adcs x<packed_word1>, x<resident_a3>, x<resident_b3>
    fmov d<sum3>, x<packed_word1>
    adcs x<packed_word0>, x<resident_a4>, x<resident_b4>
    fmov d<sum4>, x<packed_word0>
    adcs x<packed_word1>, x<resident_a5>, x<resident_b5>
    fmov d<sum5>, x<packed_word1>
    adcs x<packed_word0>, x<resident_a6>, x<resident_b6>
    fmov d<sum6>, x<packed_word0>
    adc x<packed_word1>, x<resident_a7>, x<resident_b7>
    fmov d<sum7>, x<packed_word1>
    lsl x<packed_word0>, x<resident_a0>, #1
    fmov d<twice0>, x<packed_word0>
    extr x<packed_word1>, x<resident_a1>, x<resident_a0>, #63
    fmov d<twice1>, x<packed_word1>
    extr x<packed_word0>, x<resident_a2>, x<resident_a1>, #63
    fmov d<twice2>, x<packed_word0>
    extr x<packed_word1>, x<resident_a3>, x<resident_a2>, #63
    fmov d<twice3>, x<packed_word1>
    extr x<packed_word0>, x<resident_a4>, x<resident_a3>, #63
    fmov d<twice4>, x<packed_word0>
    extr x<packed_word1>, x<resident_a5>, x<resident_a4>, #63
    fmov d<twice5>, x<packed_word1>
    extr x<packed_word0>, x<resident_a6>, x<resident_a5>, #63
    fmov d<twice6>, x<packed_word0>
    extr x<packed_word1>, x<resident_a7>, x<resident_a6>, #63
    fmov d<twice7>, x<packed_word1>
    fmov d<original_b0>, x<resident_b0>
    ins v<original_b0>.d[1], x<resident_b1>
    fmov d<original_b1>, x<resident_b2>
    ins v<original_b1>.d[1], x<resident_b3>
    fmov d<original_b2>, x<resident_b4>
    ins v<original_b2>.d[1], x<resident_b5>
    fmov d<original_b3>, x<resident_b6>
    ins v<original_b3>.d[1], x<resident_b7>
    mov x<lift_top>, #0x360000000000000
    subs x<resident_a0>, x<resident_a0>, #2
    sbcs x<resident_a1>, x<resident_a1>, xzr
    sbcs x<resident_a2>, x<resident_a2>, xzr
    sbcs x<resident_a3>, x<resident_a3>, xzr
    sbcs x<resident_a4>, x<resident_a4>, xzr
    sbcs x<resident_a5>, x<resident_a5>, xzr
    sbcs x<resident_a6>, x<resident_a6>, xzr
    sbc x<resident_a7>, x<resident_a7>, xzr
    add x<resident_a7>, x<resident_a7>, x<lift_top>
    subs x<resident_a0>, x<resident_a0>, x<resident_b0>
    sbcs x<resident_a1>, x<resident_a1>, x<resident_b1>
    sbcs x<resident_a2>, x<resident_a2>, x<resident_b2>
    sbcs x<resident_a3>, x<resident_a3>, x<resident_b3>
    sbcs x<resident_a4>, x<resident_a4>, x<resident_b4>
    sbcs x<resident_a5>, x<resident_a5>, x<resident_b5>
    sbcs x<resident_a6>, x<resident_a6>, x<resident_b6>
    sbc x<resident_a7>, x<resident_a7>, x<resident_b7>
    mov x2, #0x1b0000000000000
    // Stream row 0 and retire its low word.
    umov x<row_scalar>, v<sum0>.d[0]
    mul x<cios_state0>, x<resident_a0>, x<row_scalar>
    mul x<cios_state1>, x<resident_a1>, x<row_scalar>
    mul x<cios_state2>, x<resident_a2>, x<row_scalar>
    mul x<cios_state3>, x<resident_a3>, x<row_scalar>
    mul x<cios_state4>, x<resident_a4>, x<row_scalar>
    mul x<cios_state5>, x<resident_a5>, x<row_scalar>
    mul x<cios_state6>, x<resident_a6>, x<row_scalar>
    mul x<cios_state7>, x<resident_a7>, x<row_scalar>
    mov x<cios_state8>, #0
    mul x<extra_fold_low>, x<cios_state0>, x2
    umulh x<cios_state0>, x<cios_state0>, x2
    umulh x<row_term>, x<resident_a6>, x<row_scalar>
    adds x<extra_fold_low>, x<extra_fold_low>, x<row_term>
    umulh x<row_term>, x<resident_a7>, x<row_scalar>
    adc x<cios_state0>, x<cios_state0>, x<row_term>
    umulh x<row_term>, x<resident_a0>, x<row_scalar>
    adds x<cios_state1>, x<cios_state1>, x<row_term>
    umulh x<row_term>, x<resident_a1>, x<row_scalar>
    adcs x<cios_state2>, x<cios_state2>, x<row_term>
    umulh x<row_term>, x<resident_a2>, x<row_scalar>
    adcs x<cios_state3>, x<cios_state3>, x<row_term>
    umulh x<row_term>, x<resident_a3>, x<row_scalar>
    adcs x<cios_state4>, x<cios_state4>, x<row_term>
    umulh x<row_term>, x<resident_a4>, x<row_scalar>
    adcs x<cios_state5>, x<cios_state5>, x<row_term>
    umulh x<row_term>, x<resident_a5>, x<row_scalar>
    adcs x<cios_state6>, x<cios_state6>, x<row_term>
    adcs x<cios_state7>, x<cios_state7>, x<extra_fold_low>
    adc x<cios_state8>, x<cios_state8>, x<cios_state0>
    // Stream row 1 and retire its low word.
    umov x<row_scalar>, v<sum1>.d[0]
    mul x<row_term>, x<resident_a0>, x<row_scalar>
    adds x<cios_state1>, x<cios_state1>, x<row_term>
    mul x<row_term>, x<resident_a1>, x<row_scalar>
    adcs x<cios_state2>, x<cios_state2>, x<row_term>
    mul x<row_term>, x<resident_a2>, x<row_scalar>
    adcs x<cios_state3>, x<cios_state3>, x<row_term>
    mul x<row_term>, x<resident_a3>, x<row_scalar>
    adcs x<cios_state4>, x<cios_state4>, x<row_term>
    mul x<row_term>, x<resident_a4>, x<row_scalar>
    adcs x<cios_state5>, x<cios_state5>, x<row_term>
    mul x<row_term>, x<resident_a5>, x<row_scalar>
    adcs x<cios_state6>, x<cios_state6>, x<row_term>
    mul x<row_term>, x<resident_a6>, x<row_scalar>
    adcs x<cios_state7>, x<cios_state7>, x<row_term>
    mul x<row_term>, x<resident_a7>, x<row_scalar>
    adcs x<cios_state8>, x<cios_state8>, x<row_term>
    adc x<cios_state0>, xzr, xzr
    mul x<extra_fold_low>, x<cios_state1>, x2
    umulh x<cios_state1>, x<cios_state1>, x2
    umulh x<row_term>, x<resident_a6>, x<row_scalar>
    adds x<extra_fold_low>, x<extra_fold_low>, x<row_term>
    umulh x<row_term>, x<resident_a7>, x<row_scalar>
    adc x<cios_state1>, x<cios_state1>, x<row_term>
    umulh x<row_term>, x<resident_a0>, x<row_scalar>
    adds x<cios_state2>, x<cios_state2>, x<row_term>
    umulh x<row_term>, x<resident_a1>, x<row_scalar>
    adcs x<cios_state3>, x<cios_state3>, x<row_term>
    umulh x<row_term>, x<resident_a2>, x<row_scalar>
    adcs x<cios_state4>, x<cios_state4>, x<row_term>
    umulh x<row_term>, x<resident_a3>, x<row_scalar>
    adcs x<cios_state5>, x<cios_state5>, x<row_term>
    umulh x<row_term>, x<resident_a4>, x<row_scalar>
    adcs x<cios_state6>, x<cios_state6>, x<row_term>
    umulh x<row_term>, x<resident_a5>, x<row_scalar>
    adcs x<cios_state7>, x<cios_state7>, x<row_term>
    adcs x<cios_state8>, x<cios_state8>, x<extra_fold_low>
    adc x<cios_state0>, x<cios_state0>, x<cios_state1>
    // Stream row 2 and retire its low word.
    umov x<row_scalar>, v<sum2>.d[0]
    mul x<row_term>, x<resident_a0>, x<row_scalar>
    adds x<cios_state2>, x<cios_state2>, x<row_term>
    mul x<row_term>, x<resident_a1>, x<row_scalar>
    adcs x<cios_state3>, x<cios_state3>, x<row_term>
    mul x<row_term>, x<resident_a2>, x<row_scalar>
    adcs x<cios_state4>, x<cios_state4>, x<row_term>
    mul x<row_term>, x<resident_a3>, x<row_scalar>
    adcs x<cios_state5>, x<cios_state5>, x<row_term>
    mul x<row_term>, x<resident_a4>, x<row_scalar>
    adcs x<cios_state6>, x<cios_state6>, x<row_term>
    mul x<row_term>, x<resident_a5>, x<row_scalar>
    adcs x<cios_state7>, x<cios_state7>, x<row_term>
    mul x<row_term>, x<resident_a6>, x<row_scalar>
    adcs x<cios_state8>, x<cios_state8>, x<row_term>
    mul x<row_term>, x<resident_a7>, x<row_scalar>
    adcs x<cios_state0>, x<cios_state0>, x<row_term>
    adc x<cios_state1>, xzr, xzr
    mul x<extra_fold_low>, x<cios_state2>, x2
    umulh x<cios_state2>, x<cios_state2>, x2
    umulh x<row_term>, x<resident_a6>, x<row_scalar>
    adds x<extra_fold_low>, x<extra_fold_low>, x<row_term>
    umulh x<row_term>, x<resident_a7>, x<row_scalar>
    adc x<cios_state2>, x<cios_state2>, x<row_term>
    umulh x<row_term>, x<resident_a0>, x<row_scalar>
    adds x<cios_state3>, x<cios_state3>, x<row_term>
    umulh x<row_term>, x<resident_a1>, x<row_scalar>
    adcs x<cios_state4>, x<cios_state4>, x<row_term>
    umulh x<row_term>, x<resident_a2>, x<row_scalar>
    adcs x<cios_state5>, x<cios_state5>, x<row_term>
    umulh x<row_term>, x<resident_a3>, x<row_scalar>
    adcs x<cios_state6>, x<cios_state6>, x<row_term>
    umulh x<row_term>, x<resident_a4>, x<row_scalar>
    adcs x<cios_state7>, x<cios_state7>, x<row_term>
    umulh x<row_term>, x<resident_a5>, x<row_scalar>
    adcs x<cios_state8>, x<cios_state8>, x<row_term>
    adcs x<cios_state0>, x<cios_state0>, x<extra_fold_low>
    adc x<cios_state1>, x<cios_state1>, x<cios_state2>
    // Stream row 3 and retire its low word.
    umov x<row_scalar>, v<sum3>.d[0]
    mul x<row_term>, x<resident_a0>, x<row_scalar>
    adds x<cios_state3>, x<cios_state3>, x<row_term>
    mul x<row_term>, x<resident_a1>, x<row_scalar>
    adcs x<cios_state4>, x<cios_state4>, x<row_term>
    mul x<row_term>, x<resident_a2>, x<row_scalar>
    adcs x<cios_state5>, x<cios_state5>, x<row_term>
    mul x<row_term>, x<resident_a3>, x<row_scalar>
    adcs x<cios_state6>, x<cios_state6>, x<row_term>
    mul x<row_term>, x<resident_a4>, x<row_scalar>
    adcs x<cios_state7>, x<cios_state7>, x<row_term>
    mul x<row_term>, x<resident_a5>, x<row_scalar>
    adcs x<cios_state8>, x<cios_state8>, x<row_term>
    mul x<row_term>, x<resident_a6>, x<row_scalar>
    adcs x<cios_state0>, x<cios_state0>, x<row_term>
    mul x<row_term>, x<resident_a7>, x<row_scalar>
    adcs x<cios_state1>, x<cios_state1>, x<row_term>
    adc x<cios_state2>, xzr, xzr
    mul x<extra_fold_low>, x<cios_state3>, x2
    umulh x<cios_state3>, x<cios_state3>, x2
    umulh x<row_term>, x<resident_a6>, x<row_scalar>
    adds x<extra_fold_low>, x<extra_fold_low>, x<row_term>
    umulh x<row_term>, x<resident_a7>, x<row_scalar>
    adc x<cios_state3>, x<cios_state3>, x<row_term>
    umulh x<row_term>, x<resident_a0>, x<row_scalar>
    adds x<cios_state4>, x<cios_state4>, x<row_term>
    umulh x<row_term>, x<resident_a1>, x<row_scalar>
    adcs x<cios_state5>, x<cios_state5>, x<row_term>
    umulh x<row_term>, x<resident_a2>, x<row_scalar>
    adcs x<cios_state6>, x<cios_state6>, x<row_term>
    umulh x<row_term>, x<resident_a3>, x<row_scalar>
    adcs x<cios_state7>, x<cios_state7>, x<row_term>
    umulh x<row_term>, x<resident_a4>, x<row_scalar>
    adcs x<cios_state8>, x<cios_state8>, x<row_term>
    umulh x<row_term>, x<resident_a5>, x<row_scalar>
    adcs x<cios_state0>, x<cios_state0>, x<row_term>
    adcs x<cios_state1>, x<cios_state1>, x<extra_fold_low>
    adc x<cios_state2>, x<cios_state2>, x<cios_state3>
    // Stream row 4 and retire its low word.
    umov x<row_scalar>, v<sum4>.d[0]
    mul x<row_term>, x<resident_a0>, x<row_scalar>
    adds x<cios_state4>, x<cios_state4>, x<row_term>
    mul x<row_term>, x<resident_a1>, x<row_scalar>
    adcs x<cios_state5>, x<cios_state5>, x<row_term>
    mul x<row_term>, x<resident_a2>, x<row_scalar>
    adcs x<cios_state6>, x<cios_state6>, x<row_term>
    mul x<row_term>, x<resident_a3>, x<row_scalar>
    adcs x<cios_state7>, x<cios_state7>, x<row_term>
    mul x<row_term>, x<resident_a4>, x<row_scalar>
    adcs x<cios_state8>, x<cios_state8>, x<row_term>
    mul x<row_term>, x<resident_a5>, x<row_scalar>
    adcs x<cios_state0>, x<cios_state0>, x<row_term>
    mul x<row_term>, x<resident_a6>, x<row_scalar>
    adcs x<cios_state1>, x<cios_state1>, x<row_term>
    mul x<row_term>, x<resident_a7>, x<row_scalar>
    adcs x<cios_state2>, x<cios_state2>, x<row_term>
    adc x<cios_state3>, xzr, xzr
    mul x<extra_fold_low>, x<cios_state4>, x2
    umulh x<cios_state4>, x<cios_state4>, x2
    umulh x<row_term>, x<resident_a6>, x<row_scalar>
    adds x<extra_fold_low>, x<extra_fold_low>, x<row_term>
    umulh x<row_term>, x<resident_a7>, x<row_scalar>
    adc x<cios_state4>, x<cios_state4>, x<row_term>
    umulh x<row_term>, x<resident_a0>, x<row_scalar>
    adds x<cios_state5>, x<cios_state5>, x<row_term>
    umulh x<row_term>, x<resident_a1>, x<row_scalar>
    adcs x<cios_state6>, x<cios_state6>, x<row_term>
    umulh x<row_term>, x<resident_a2>, x<row_scalar>
    adcs x<cios_state7>, x<cios_state7>, x<row_term>
    umulh x<row_term>, x<resident_a3>, x<row_scalar>
    adcs x<cios_state8>, x<cios_state8>, x<row_term>
    umulh x<row_term>, x<resident_a4>, x<row_scalar>
    adcs x<cios_state0>, x<cios_state0>, x<row_term>
    umulh x<row_term>, x<resident_a5>, x<row_scalar>
    adcs x<cios_state1>, x<cios_state1>, x<row_term>
    adcs x<cios_state2>, x<cios_state2>, x<extra_fold_low>
    adc x<cios_state3>, x<cios_state3>, x<cios_state4>
    // Stream row 5 and retire its low word.
    umov x<row_scalar>, v<sum5>.d[0]
    mul x<row_term>, x<resident_a0>, x<row_scalar>
    adds x<cios_state5>, x<cios_state5>, x<row_term>
    mul x<row_term>, x<resident_a1>, x<row_scalar>
    adcs x<cios_state6>, x<cios_state6>, x<row_term>
    mul x<row_term>, x<resident_a2>, x<row_scalar>
    adcs x<cios_state7>, x<cios_state7>, x<row_term>
    mul x<row_term>, x<resident_a3>, x<row_scalar>
    adcs x<cios_state8>, x<cios_state8>, x<row_term>
    mul x<row_term>, x<resident_a4>, x<row_scalar>
    adcs x<cios_state0>, x<cios_state0>, x<row_term>
    mul x<row_term>, x<resident_a5>, x<row_scalar>
    adcs x<cios_state1>, x<cios_state1>, x<row_term>
    mul x<row_term>, x<resident_a6>, x<row_scalar>
    adcs x<cios_state2>, x<cios_state2>, x<row_term>
    mul x<row_term>, x<resident_a7>, x<row_scalar>
    adcs x<cios_state3>, x<cios_state3>, x<row_term>
    adc x<cios_state4>, xzr, xzr
    mul x<extra_fold_low>, x<cios_state5>, x2
    umulh x<cios_state5>, x<cios_state5>, x2
    umulh x<row_term>, x<resident_a6>, x<row_scalar>
    adds x<extra_fold_low>, x<extra_fold_low>, x<row_term>
    umulh x<row_term>, x<resident_a7>, x<row_scalar>
    adc x<cios_state5>, x<cios_state5>, x<row_term>
    umulh x<row_term>, x<resident_a0>, x<row_scalar>
    adds x<cios_state6>, x<cios_state6>, x<row_term>
    umulh x<row_term>, x<resident_a1>, x<row_scalar>
    adcs x<cios_state7>, x<cios_state7>, x<row_term>
    umulh x<row_term>, x<resident_a2>, x<row_scalar>
    adcs x<cios_state8>, x<cios_state8>, x<row_term>
    umulh x<row_term>, x<resident_a3>, x<row_scalar>
    adcs x<cios_state0>, x<cios_state0>, x<row_term>
    umulh x<row_term>, x<resident_a4>, x<row_scalar>
    adcs x<cios_state1>, x<cios_state1>, x<row_term>
    umulh x<row_term>, x<resident_a5>, x<row_scalar>
    adcs x<cios_state2>, x<cios_state2>, x<row_term>
    adcs x<cios_state3>, x<cios_state3>, x<extra_fold_low>
    adc x<cios_state4>, x<cios_state4>, x<cios_state5>
    // Stream row 6 and retire its low word.
    umov x<row_scalar>, v<sum6>.d[0]
    mul x<row_term>, x<resident_a0>, x<row_scalar>
    adds x<cios_state6>, x<cios_state6>, x<row_term>
    mul x<row_term>, x<resident_a1>, x<row_scalar>
    adcs x<cios_state7>, x<cios_state7>, x<row_term>
    mul x<row_term>, x<resident_a2>, x<row_scalar>
    adcs x<cios_state8>, x<cios_state8>, x<row_term>
    mul x<row_term>, x<resident_a3>, x<row_scalar>
    adcs x<cios_state0>, x<cios_state0>, x<row_term>
    mul x<row_term>, x<resident_a4>, x<row_scalar>
    adcs x<cios_state1>, x<cios_state1>, x<row_term>
    mul x<row_term>, x<resident_a5>, x<row_scalar>
    adcs x<cios_state2>, x<cios_state2>, x<row_term>
    mul x<row_term>, x<resident_a6>, x<row_scalar>
    adcs x<cios_state3>, x<cios_state3>, x<row_term>
    mul x<row_term>, x<resident_a7>, x<row_scalar>
    adcs x<cios_state4>, x<cios_state4>, x<row_term>
    adc x<cios_state5>, xzr, xzr
    mul x<extra_fold_low>, x<cios_state6>, x2
    umulh x<cios_state6>, x<cios_state6>, x2
    umulh x<row_term>, x<resident_a6>, x<row_scalar>
    adds x<extra_fold_low>, x<extra_fold_low>, x<row_term>
    umulh x<row_term>, x<resident_a7>, x<row_scalar>
    adc x<cios_state6>, x<cios_state6>, x<row_term>
    umulh x<row_term>, x<resident_a0>, x<row_scalar>
    adds x<cios_state7>, x<cios_state7>, x<row_term>
    umulh x<row_term>, x<resident_a1>, x<row_scalar>
    adcs x<cios_state8>, x<cios_state8>, x<row_term>
    umulh x<row_term>, x<resident_a2>, x<row_scalar>
    adcs x<cios_state0>, x<cios_state0>, x<row_term>
    umulh x<row_term>, x<resident_a3>, x<row_scalar>
    adcs x<cios_state1>, x<cios_state1>, x<row_term>
    umulh x<row_term>, x<resident_a4>, x<row_scalar>
    adcs x<cios_state2>, x<cios_state2>, x<row_term>
    umulh x<row_term>, x<resident_a5>, x<row_scalar>
    adcs x<cios_state3>, x<cios_state3>, x<row_term>
    adcs x<cios_state4>, x<cios_state4>, x<extra_fold_low>
    adc x<cios_state5>, x<cios_state5>, x<cios_state6>
    // Stream row 7 and retire its low word.
    umov x<row_scalar>, v<sum7>.d[0]
    mul x<row_term>, x<resident_a0>, x<row_scalar>
    adds x<cios_state7>, x<cios_state7>, x<row_term>
    mul x<row_term>, x<resident_a1>, x<row_scalar>
    adcs x<cios_state8>, x<cios_state8>, x<row_term>
    mul x<row_term>, x<resident_a2>, x<row_scalar>
    adcs x<cios_state0>, x<cios_state0>, x<row_term>
    mul x<row_term>, x<resident_a3>, x<row_scalar>
    adcs x<cios_state1>, x<cios_state1>, x<row_term>
    mul x<row_term>, x<resident_a4>, x<row_scalar>
    adcs x<cios_state2>, x<cios_state2>, x<row_term>
    mul x<row_term>, x<resident_a5>, x<row_scalar>
    adcs x<cios_state3>, x<cios_state3>, x<row_term>
    mul x<row_term>, x<resident_a6>, x<row_scalar>
    adcs x<cios_state4>, x<cios_state4>, x<row_term>
    mul x<row_term>, x<resident_a7>, x<row_scalar>
    adcs x<cios_state5>, x<cios_state5>, x<row_term>
    adc x<cios_state6>, xzr, xzr
    mul x<extra_fold_low>, x<cios_state7>, x2
    umulh x<cios_state7>, x<cios_state7>, x2
    umulh x<row_term>, x<resident_a6>, x<row_scalar>
    adds x<extra_fold_low>, x<extra_fold_low>, x<row_term>
    umulh x<row_term>, x<resident_a7>, x<row_scalar>
    adc x<cios_state7>, x<cios_state7>, x<row_term>
    umulh x<row_term>, x<resident_a0>, x<row_scalar>
    adds x<cios_state8>, x<cios_state8>, x<row_term>
    umulh x<row_term>, x<resident_a1>, x<row_scalar>
    adcs x<cios_state0>, x<cios_state0>, x<row_term>
    umulh x<row_term>, x<resident_a2>, x<row_scalar>
    adcs x<cios_state1>, x<cios_state1>, x<row_term>
    umulh x<row_term>, x<resident_a3>, x<row_scalar>
    adcs x<cios_state2>, x<cios_state2>, x<row_term>
    umulh x<row_term>, x<resident_a4>, x<row_scalar>
    adcs x<cios_state3>, x<cios_state3>, x<row_term>
    umulh x<row_term>, x<resident_a5>, x<row_scalar>
    adcs x<cios_state4>, x<cios_state4>, x<row_term>
    adcs x<cios_state5>, x<cios_state5>, x<extra_fold_low>
    adc x<cios_state6>, x<cios_state6>, x<cios_state7>
    and x<row_term>, x<cios_state8>, x<cios_state0>
    and x<row_term>, x<row_term>, x<cios_state1>
    and x<row_term>, x<row_term>, x<cios_state2>
    and x<row_term>, x<row_term>, x<cios_state3>
    and x<row_term>, x<row_term>, x<cios_state4>
    and x<row_term>, x<row_term>, x<cios_state5>
    adds x<row_term>, x<row_term>, #1
    adc x<row_scalar>, x<cios_state6>, xzr
    subs x<row_scalar>, x<row_scalar>, x2
    csel x<cios_state6>, x<row_scalar>, x<cios_state6>, cs
    adcs x<cios_state8>, x<cios_state8>, xzr
    adcs x<cios_state0>, x<cios_state0>, xzr
    adcs x<cios_state1>, x<cios_state1>, xzr
    adcs x<cios_state2>, x<cios_state2>, xzr
    adcs x<cios_state3>, x<cios_state3>, xzr
    adcs x<cios_state4>, x<cios_state4>, xzr
    adc x<cios_state5>, x<cios_state5>, xzr
    stp x<cios_state8>, x<cios_state0>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<cios_state1>, x<cios_state2>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<cios_state3>, x<cios_state4>, [x0, #32] // @slothy:writes=[field_buffers]
    stp x<cios_state5>, x<cios_state6>, [x0, #48] // @slothy:writes=[field_buffers]
    umov x<resident_b0>, v<original_b0>.d[0]
    umov x<resident_b1>, v<original_b0>.d[1]
    umov x<resident_b2>, v<original_b1>.d[0]
    umov x<resident_b3>, v<original_b1>.d[1]
    umov x<resident_b4>, v<original_b2>.d[0]
    umov x<resident_b5>, v<original_b2>.d[1]
    umov x<resident_b6>, v<original_b3>.d[0]
    umov x<resident_b7>, v<original_b3>.d[1]
    // Stream row 0 and retire its low word.
    umov x<row_scalar>, v<twice0>.d[0]
    mul x<cios_state0>, x<resident_b0>, x<row_scalar>
    mul x<cios_state1>, x<resident_b1>, x<row_scalar>
    mul x<cios_state2>, x<resident_b2>, x<row_scalar>
    mul x<cios_state3>, x<resident_b3>, x<row_scalar>
    mul x<cios_state4>, x<resident_b4>, x<row_scalar>
    mul x<cios_state5>, x<resident_b5>, x<row_scalar>
    mul x<cios_state6>, x<resident_b6>, x<row_scalar>
    mul x<cios_state7>, x<resident_b7>, x<row_scalar>
    mov x<cios_state8>, #0
    mul x<extra_fold_low>, x<cios_state0>, x2
    umulh x<cios_state0>, x<cios_state0>, x2
    umulh x<row_term>, x<resident_b6>, x<row_scalar>
    adds x<extra_fold_low>, x<extra_fold_low>, x<row_term>
    umulh x<row_term>, x<resident_b7>, x<row_scalar>
    adc x<cios_state0>, x<cios_state0>, x<row_term>
    umulh x<row_term>, x<resident_b0>, x<row_scalar>
    adds x<cios_state1>, x<cios_state1>, x<row_term>
    umulh x<row_term>, x<resident_b1>, x<row_scalar>
    adcs x<cios_state2>, x<cios_state2>, x<row_term>
    umulh x<row_term>, x<resident_b2>, x<row_scalar>
    adcs x<cios_state3>, x<cios_state3>, x<row_term>
    umulh x<row_term>, x<resident_b3>, x<row_scalar>
    adcs x<cios_state4>, x<cios_state4>, x<row_term>
    umulh x<row_term>, x<resident_b4>, x<row_scalar>
    adcs x<cios_state5>, x<cios_state5>, x<row_term>
    umulh x<row_term>, x<resident_b5>, x<row_scalar>
    adcs x<cios_state6>, x<cios_state6>, x<row_term>
    adcs x<cios_state7>, x<cios_state7>, x<extra_fold_low>
    adc x<cios_state8>, x<cios_state8>, x<cios_state0>
    // Stream row 1 and retire its low word.
    umov x<row_scalar>, v<twice1>.d[0]
    mul x<row_term>, x<resident_b0>, x<row_scalar>
    adds x<cios_state1>, x<cios_state1>, x<row_term>
    mul x<row_term>, x<resident_b1>, x<row_scalar>
    adcs x<cios_state2>, x<cios_state2>, x<row_term>
    mul x<row_term>, x<resident_b2>, x<row_scalar>
    adcs x<cios_state3>, x<cios_state3>, x<row_term>
    mul x<row_term>, x<resident_b3>, x<row_scalar>
    adcs x<cios_state4>, x<cios_state4>, x<row_term>
    mul x<row_term>, x<resident_b4>, x<row_scalar>
    adcs x<cios_state5>, x<cios_state5>, x<row_term>
    mul x<row_term>, x<resident_b5>, x<row_scalar>
    adcs x<cios_state6>, x<cios_state6>, x<row_term>
    mul x<row_term>, x<resident_b6>, x<row_scalar>
    adcs x<cios_state7>, x<cios_state7>, x<row_term>
    mul x<row_term>, x<resident_b7>, x<row_scalar>
    adcs x<cios_state8>, x<cios_state8>, x<row_term>
    adc x<cios_state0>, xzr, xzr
    mul x<extra_fold_low>, x<cios_state1>, x2
    umulh x<cios_state1>, x<cios_state1>, x2
    umulh x<row_term>, x<resident_b6>, x<row_scalar>
    adds x<extra_fold_low>, x<extra_fold_low>, x<row_term>
    umulh x<row_term>, x<resident_b7>, x<row_scalar>
    adc x<cios_state1>, x<cios_state1>, x<row_term>
    umulh x<row_term>, x<resident_b0>, x<row_scalar>
    adds x<cios_state2>, x<cios_state2>, x<row_term>
    umulh x<row_term>, x<resident_b1>, x<row_scalar>
    adcs x<cios_state3>, x<cios_state3>, x<row_term>
    umulh x<row_term>, x<resident_b2>, x<row_scalar>
    adcs x<cios_state4>, x<cios_state4>, x<row_term>
    umulh x<row_term>, x<resident_b3>, x<row_scalar>
    adcs x<cios_state5>, x<cios_state5>, x<row_term>
    umulh x<row_term>, x<resident_b4>, x<row_scalar>
    adcs x<cios_state6>, x<cios_state6>, x<row_term>
    umulh x<row_term>, x<resident_b5>, x<row_scalar>
    adcs x<cios_state7>, x<cios_state7>, x<row_term>
    adcs x<cios_state8>, x<cios_state8>, x<extra_fold_low>
    adc x<cios_state0>, x<cios_state0>, x<cios_state1>
    // Stream row 2 and retire its low word.
    umov x<row_scalar>, v<twice2>.d[0]
    mul x<row_term>, x<resident_b0>, x<row_scalar>
    adds x<cios_state2>, x<cios_state2>, x<row_term>
    mul x<row_term>, x<resident_b1>, x<row_scalar>
    adcs x<cios_state3>, x<cios_state3>, x<row_term>
    mul x<row_term>, x<resident_b2>, x<row_scalar>
    adcs x<cios_state4>, x<cios_state4>, x<row_term>
    mul x<row_term>, x<resident_b3>, x<row_scalar>
    adcs x<cios_state5>, x<cios_state5>, x<row_term>
    mul x<row_term>, x<resident_b4>, x<row_scalar>
    adcs x<cios_state6>, x<cios_state6>, x<row_term>
    mul x<row_term>, x<resident_b5>, x<row_scalar>
    adcs x<cios_state7>, x<cios_state7>, x<row_term>
    mul x<row_term>, x<resident_b6>, x<row_scalar>
    adcs x<cios_state8>, x<cios_state8>, x<row_term>
    mul x<row_term>, x<resident_b7>, x<row_scalar>
    adcs x<cios_state0>, x<cios_state0>, x<row_term>
    adc x<cios_state1>, xzr, xzr
    mul x<extra_fold_low>, x<cios_state2>, x2
    umulh x<cios_state2>, x<cios_state2>, x2
    umulh x<row_term>, x<resident_b6>, x<row_scalar>
    adds x<extra_fold_low>, x<extra_fold_low>, x<row_term>
    umulh x<row_term>, x<resident_b7>, x<row_scalar>
    adc x<cios_state2>, x<cios_state2>, x<row_term>
    umulh x<row_term>, x<resident_b0>, x<row_scalar>
    adds x<cios_state3>, x<cios_state3>, x<row_term>
    umulh x<row_term>, x<resident_b1>, x<row_scalar>
    adcs x<cios_state4>, x<cios_state4>, x<row_term>
    umulh x<row_term>, x<resident_b2>, x<row_scalar>
    adcs x<cios_state5>, x<cios_state5>, x<row_term>
    umulh x<row_term>, x<resident_b3>, x<row_scalar>
    adcs x<cios_state6>, x<cios_state6>, x<row_term>
    umulh x<row_term>, x<resident_b4>, x<row_scalar>
    adcs x<cios_state7>, x<cios_state7>, x<row_term>
    umulh x<row_term>, x<resident_b5>, x<row_scalar>
    adcs x<cios_state8>, x<cios_state8>, x<row_term>
    adcs x<cios_state0>, x<cios_state0>, x<extra_fold_low>
    adc x<cios_state1>, x<cios_state1>, x<cios_state2>
    // Stream row 3 and retire its low word.
    umov x<row_scalar>, v<twice3>.d[0]
    mul x<row_term>, x<resident_b0>, x<row_scalar>
    adds x<cios_state3>, x<cios_state3>, x<row_term>
    mul x<row_term>, x<resident_b1>, x<row_scalar>
    adcs x<cios_state4>, x<cios_state4>, x<row_term>
    mul x<row_term>, x<resident_b2>, x<row_scalar>
    adcs x<cios_state5>, x<cios_state5>, x<row_term>
    mul x<row_term>, x<resident_b3>, x<row_scalar>
    adcs x<cios_state6>, x<cios_state6>, x<row_term>
    mul x<row_term>, x<resident_b4>, x<row_scalar>
    adcs x<cios_state7>, x<cios_state7>, x<row_term>
    mul x<row_term>, x<resident_b5>, x<row_scalar>
    adcs x<cios_state8>, x<cios_state8>, x<row_term>
    mul x<row_term>, x<resident_b6>, x<row_scalar>
    adcs x<cios_state0>, x<cios_state0>, x<row_term>
    mul x<row_term>, x<resident_b7>, x<row_scalar>
    adcs x<cios_state1>, x<cios_state1>, x<row_term>
    adc x<cios_state2>, xzr, xzr
    mul x<extra_fold_low>, x<cios_state3>, x2
    umulh x<cios_state3>, x<cios_state3>, x2
    umulh x<row_term>, x<resident_b6>, x<row_scalar>
    adds x<extra_fold_low>, x<extra_fold_low>, x<row_term>
    umulh x<row_term>, x<resident_b7>, x<row_scalar>
    adc x<cios_state3>, x<cios_state3>, x<row_term>
    umulh x<row_term>, x<resident_b0>, x<row_scalar>
    adds x<cios_state4>, x<cios_state4>, x<row_term>
    umulh x<row_term>, x<resident_b1>, x<row_scalar>
    adcs x<cios_state5>, x<cios_state5>, x<row_term>
    umulh x<row_term>, x<resident_b2>, x<row_scalar>
    adcs x<cios_state6>, x<cios_state6>, x<row_term>
    umulh x<row_term>, x<resident_b3>, x<row_scalar>
    adcs x<cios_state7>, x<cios_state7>, x<row_term>
    umulh x<row_term>, x<resident_b4>, x<row_scalar>
    adcs x<cios_state8>, x<cios_state8>, x<row_term>
    umulh x<row_term>, x<resident_b5>, x<row_scalar>
    adcs x<cios_state0>, x<cios_state0>, x<row_term>
    adcs x<cios_state1>, x<cios_state1>, x<extra_fold_low>
    adc x<cios_state2>, x<cios_state2>, x<cios_state3>
    // Stream row 4 and retire its low word.
    umov x<row_scalar>, v<twice4>.d[0]
    mul x<row_term>, x<resident_b0>, x<row_scalar>
    adds x<cios_state4>, x<cios_state4>, x<row_term>
    mul x<row_term>, x<resident_b1>, x<row_scalar>
    adcs x<cios_state5>, x<cios_state5>, x<row_term>
    mul x<row_term>, x<resident_b2>, x<row_scalar>
    adcs x<cios_state6>, x<cios_state6>, x<row_term>
    mul x<row_term>, x<resident_b3>, x<row_scalar>
    adcs x<cios_state7>, x<cios_state7>, x<row_term>
    mul x<row_term>, x<resident_b4>, x<row_scalar>
    adcs x<cios_state8>, x<cios_state8>, x<row_term>
    mul x<row_term>, x<resident_b5>, x<row_scalar>
    adcs x<cios_state0>, x<cios_state0>, x<row_term>
    mul x<row_term>, x<resident_b6>, x<row_scalar>
    adcs x<cios_state1>, x<cios_state1>, x<row_term>
    mul x<row_term>, x<resident_b7>, x<row_scalar>
    adcs x<cios_state2>, x<cios_state2>, x<row_term>
    adc x<cios_state3>, xzr, xzr
    mul x<extra_fold_low>, x<cios_state4>, x2
    umulh x<cios_state4>, x<cios_state4>, x2
    umulh x<row_term>, x<resident_b6>, x<row_scalar>
    adds x<extra_fold_low>, x<extra_fold_low>, x<row_term>
    umulh x<row_term>, x<resident_b7>, x<row_scalar>
    adc x<cios_state4>, x<cios_state4>, x<row_term>
    umulh x<row_term>, x<resident_b0>, x<row_scalar>
    adds x<cios_state5>, x<cios_state5>, x<row_term>
    umulh x<row_term>, x<resident_b1>, x<row_scalar>
    adcs x<cios_state6>, x<cios_state6>, x<row_term>
    umulh x<row_term>, x<resident_b2>, x<row_scalar>
    adcs x<cios_state7>, x<cios_state7>, x<row_term>
    umulh x<row_term>, x<resident_b3>, x<row_scalar>
    adcs x<cios_state8>, x<cios_state8>, x<row_term>
    umulh x<row_term>, x<resident_b4>, x<row_scalar>
    adcs x<cios_state0>, x<cios_state0>, x<row_term>
    umulh x<row_term>, x<resident_b5>, x<row_scalar>
    adcs x<cios_state1>, x<cios_state1>, x<row_term>
    adcs x<cios_state2>, x<cios_state2>, x<extra_fold_low>
    adc x<cios_state3>, x<cios_state3>, x<cios_state4>
    // Stream row 5 and retire its low word.
    umov x<row_scalar>, v<twice5>.d[0]
    mul x<row_term>, x<resident_b0>, x<row_scalar>
    adds x<cios_state5>, x<cios_state5>, x<row_term>
    mul x<row_term>, x<resident_b1>, x<row_scalar>
    adcs x<cios_state6>, x<cios_state6>, x<row_term>
    mul x<row_term>, x<resident_b2>, x<row_scalar>
    adcs x<cios_state7>, x<cios_state7>, x<row_term>
    mul x<row_term>, x<resident_b3>, x<row_scalar>
    adcs x<cios_state8>, x<cios_state8>, x<row_term>
    mul x<row_term>, x<resident_b4>, x<row_scalar>
    adcs x<cios_state0>, x<cios_state0>, x<row_term>
    mul x<row_term>, x<resident_b5>, x<row_scalar>
    adcs x<cios_state1>, x<cios_state1>, x<row_term>
    mul x<row_term>, x<resident_b6>, x<row_scalar>
    adcs x<cios_state2>, x<cios_state2>, x<row_term>
    mul x<row_term>, x<resident_b7>, x<row_scalar>
    adcs x<cios_state3>, x<cios_state3>, x<row_term>
    adc x<cios_state4>, xzr, xzr
    mul x<extra_fold_low>, x<cios_state5>, x2
    umulh x<cios_state5>, x<cios_state5>, x2
    umulh x<row_term>, x<resident_b6>, x<row_scalar>
    adds x<extra_fold_low>, x<extra_fold_low>, x<row_term>
    umulh x<row_term>, x<resident_b7>, x<row_scalar>
    adc x<cios_state5>, x<cios_state5>, x<row_term>
    umulh x<row_term>, x<resident_b0>, x<row_scalar>
    adds x<cios_state6>, x<cios_state6>, x<row_term>
    umulh x<row_term>, x<resident_b1>, x<row_scalar>
    adcs x<cios_state7>, x<cios_state7>, x<row_term>
    umulh x<row_term>, x<resident_b2>, x<row_scalar>
    adcs x<cios_state8>, x<cios_state8>, x<row_term>
    umulh x<row_term>, x<resident_b3>, x<row_scalar>
    adcs x<cios_state0>, x<cios_state0>, x<row_term>
    umulh x<row_term>, x<resident_b4>, x<row_scalar>
    adcs x<cios_state1>, x<cios_state1>, x<row_term>
    umulh x<row_term>, x<resident_b5>, x<row_scalar>
    adcs x<cios_state2>, x<cios_state2>, x<row_term>
    adcs x<cios_state3>, x<cios_state3>, x<extra_fold_low>
    adc x<cios_state4>, x<cios_state4>, x<cios_state5>
    // Stream row 6 and retire its low word.
    umov x<row_scalar>, v<twice6>.d[0]
    mul x<row_term>, x<resident_b0>, x<row_scalar>
    adds x<cios_state6>, x<cios_state6>, x<row_term>
    mul x<row_term>, x<resident_b1>, x<row_scalar>
    adcs x<cios_state7>, x<cios_state7>, x<row_term>
    mul x<row_term>, x<resident_b2>, x<row_scalar>
    adcs x<cios_state8>, x<cios_state8>, x<row_term>
    mul x<row_term>, x<resident_b3>, x<row_scalar>
    adcs x<cios_state0>, x<cios_state0>, x<row_term>
    mul x<row_term>, x<resident_b4>, x<row_scalar>
    adcs x<cios_state1>, x<cios_state1>, x<row_term>
    mul x<row_term>, x<resident_b5>, x<row_scalar>
    adcs x<cios_state2>, x<cios_state2>, x<row_term>
    mul x<row_term>, x<resident_b6>, x<row_scalar>
    adcs x<cios_state3>, x<cios_state3>, x<row_term>
    mul x<row_term>, x<resident_b7>, x<row_scalar>
    adcs x<cios_state4>, x<cios_state4>, x<row_term>
    adc x<cios_state5>, xzr, xzr
    mul x<extra_fold_low>, x<cios_state6>, x2
    umulh x<cios_state6>, x<cios_state6>, x2
    umulh x<row_term>, x<resident_b6>, x<row_scalar>
    adds x<extra_fold_low>, x<extra_fold_low>, x<row_term>
    umulh x<row_term>, x<resident_b7>, x<row_scalar>
    adc x<cios_state6>, x<cios_state6>, x<row_term>
    umulh x<row_term>, x<resident_b0>, x<row_scalar>
    adds x<cios_state7>, x<cios_state7>, x<row_term>
    umulh x<row_term>, x<resident_b1>, x<row_scalar>
    adcs x<cios_state8>, x<cios_state8>, x<row_term>
    umulh x<row_term>, x<resident_b2>, x<row_scalar>
    adcs x<cios_state0>, x<cios_state0>, x<row_term>
    umulh x<row_term>, x<resident_b3>, x<row_scalar>
    adcs x<cios_state1>, x<cios_state1>, x<row_term>
    umulh x<row_term>, x<resident_b4>, x<row_scalar>
    adcs x<cios_state2>, x<cios_state2>, x<row_term>
    umulh x<row_term>, x<resident_b5>, x<row_scalar>
    adcs x<cios_state3>, x<cios_state3>, x<row_term>
    adcs x<cios_state4>, x<cios_state4>, x<extra_fold_low>
    adc x<cios_state5>, x<cios_state5>, x<cios_state6>
    // Stream row 7 and retire its low word.
    umov x<row_scalar>, v<twice7>.d[0]
    mul x<row_term>, x<resident_b0>, x<row_scalar>
    adds x<cios_state7>, x<cios_state7>, x<row_term>
    mul x<row_term>, x<resident_b1>, x<row_scalar>
    adcs x<cios_state8>, x<cios_state8>, x<row_term>
    mul x<row_term>, x<resident_b2>, x<row_scalar>
    adcs x<cios_state0>, x<cios_state0>, x<row_term>
    mul x<row_term>, x<resident_b3>, x<row_scalar>
    adcs x<cios_state1>, x<cios_state1>, x<row_term>
    mul x<row_term>, x<resident_b4>, x<row_scalar>
    adcs x<cios_state2>, x<cios_state2>, x<row_term>
    mul x<row_term>, x<resident_b5>, x<row_scalar>
    adcs x<cios_state3>, x<cios_state3>, x<row_term>
    mul x<row_term>, x<resident_b6>, x<row_scalar>
    adcs x<cios_state4>, x<cios_state4>, x<row_term>
    mul x<row_term>, x<resident_b7>, x<row_scalar>
    adcs x<cios_state5>, x<cios_state5>, x<row_term>
    adc x<cios_state6>, xzr, xzr
    mul x<extra_fold_low>, x<cios_state7>, x2
    umulh x<cios_state7>, x<cios_state7>, x2
    umulh x<row_term>, x<resident_b6>, x<row_scalar>
    adds x<extra_fold_low>, x<extra_fold_low>, x<row_term>
    umulh x<row_term>, x<resident_b7>, x<row_scalar>
    adc x<cios_state7>, x<cios_state7>, x<row_term>
    umulh x<row_term>, x<resident_b0>, x<row_scalar>
    adds x<cios_state8>, x<cios_state8>, x<row_term>
    umulh x<row_term>, x<resident_b1>, x<row_scalar>
    adcs x<cios_state0>, x<cios_state0>, x<row_term>
    umulh x<row_term>, x<resident_b2>, x<row_scalar>
    adcs x<cios_state1>, x<cios_state1>, x<row_term>
    umulh x<row_term>, x<resident_b3>, x<row_scalar>
    adcs x<cios_state2>, x<cios_state2>, x<row_term>
    umulh x<row_term>, x<resident_b4>, x<row_scalar>
    adcs x<cios_state3>, x<cios_state3>, x<row_term>
    umulh x<row_term>, x<resident_b5>, x<row_scalar>
    adcs x<cios_state4>, x<cios_state4>, x<row_term>
    adcs x<cios_state5>, x<cios_state5>, x<extra_fold_low>
    adc x<cios_state6>, x<cios_state6>, x<cios_state7>
    and x<row_term>, x<cios_state8>, x<cios_state0>
    and x<row_term>, x<row_term>, x<cios_state1>
    and x<row_term>, x<row_term>, x<cios_state2>
    and x<row_term>, x<row_term>, x<cios_state3>
    and x<row_term>, x<row_term>, x<cios_state4>
    and x<row_term>, x<row_term>, x<cios_state5>
    adds x<row_term>, x<row_term>, #1
    adc x<row_scalar>, x<cios_state6>, xzr
    subs x<row_scalar>, x<row_scalar>, x2
    csel x<cios_state6>, x<row_scalar>, x<cios_state6>, cs
    adcs x<cios_state8>, x<cios_state8>, xzr
    adcs x<cios_state0>, x<cios_state0>, xzr
    adcs x<cios_state1>, x<cios_state1>, xzr
    adcs x<cios_state2>, x<cios_state2>, xzr
    adcs x<cios_state3>, x<cios_state3>, xzr
    adcs x<cios_state4>, x<cios_state4>, xzr
    adc x<cios_state5>, x<cios_state5>, xzr
    stp x<cios_state8>, x<cios_state0>, [x0, #64] // @slothy:writes=[field_buffers]
    stp x<cios_state1>, x<cios_state2>, [x0, #80] // @slothy:writes=[field_buffers]
    stp x<cios_state3>, x<cios_state4>, [x0, #96] // @slothy:writes=[field_buffers]
    stp x<cios_state5>, x<cios_state6>, [x0, #112] // @slothy:writes=[field_buffers]
slothy_zone0_end:

    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #48
    ret
.size fe27t2p500m1_xp2a1_montsqr_ulazy2p_ucano, .-fe27t2p500m1_xp2a1_montsqr_ulazy2p_ucano
.section .note.GNU-stack,"",%progbits
