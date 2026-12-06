// @id: gf_fp2_4x_27t2p500m1_xp2a1_montmul_ulazy2p_ucano__6
// @tags: fp2, batch4, montgomery, ulazy2p-ucano, paired-native-fold, fmov-pack
// @parent: gf_fp2_4x_27t2p500m1_xp2a1_montmul_ulazy2p_ucano__4
// @note: Compute and fold the two common products in the integer unit before the two independent-slot vector diagonals.

// x0 = out, x1 = a, x2 = b. Each buffer holds four consecutive Fp2 elements. Eight little-endian words per coefficient. Inputs are in [0,2p), outputs in [0,p), and R = 2^512.
.text
.p2align 6
.global fe27t2p500m1_xp2a1_montmul4_ulazy2p_ucano
.type fe27t2p500m1_xp2a1_montmul4_ulazy2p_ucano, %function
fe27t2p500m1_xp2a1_montmul4_ulazy2p_ucano:
    stp x19, x20, [sp, #-144]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
    stp d8, d9, [sp, #80]
    stp d10, d11, [sp, #96]
    stp d12, d13, [sp, #112]
    stp d14, d15, [sp, #128]
    mov x25, #2
.Lfp2_mul4_loop:
slothy_zone0_begin:
    ldp x<native_left0>, x<native_left1>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<native_left2>, x<native_left3>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<native_left4>, x<native_left5>, [x1, #96] // @slothy:reads=[field_buffers]
    ldp x<native_left6>, x<native_left7>, [x1, #112] // @slothy:reads=[field_buffers]
    ldp x<native_right0>, x<native_right1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<native_right2>, x<native_right3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<native_right4>, x<native_right5>, [x2, #32] // @slothy:reads=[field_buffers]
    ldp x<native_right6>, x<native_right7>, [x2, #48] // @slothy:reads=[field_buffers]
    subs x<native_right0>, x<native_right0>, #2
    sbcs x<native_right1>, x<native_right1>, xzr
    sbcs x<native_right2>, x<native_right2>, xzr
    sbcs x<native_right3>, x<native_right3>, xzr
    sbcs x<native_right4>, x<native_right4>, xzr
    sbcs x<native_right5>, x<native_right5>, xzr
    sbcs x<native_right6>, x<native_right6>, xzr
    sbc x<native_right7>, x<native_right7>, xzr
    mov x<lift>, #0x360000000000000
    add x<native_right7>, x<native_right7>, x<lift>
    ldp x<imag_rhs0>, x<imag_rhs1>, [x2, #64] // @slothy:reads=[field_buffers]
    subs x<native_right0>, x<native_right0>, x<imag_rhs0>
    sbcs x<native_right1>, x<native_right1>, x<imag_rhs1>
    ldp x<imag_rhs0>, x<imag_rhs1>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<native_right2>, x<native_right2>, x<imag_rhs0>
    sbcs x<native_right3>, x<native_right3>, x<imag_rhs1>
    ldp x<imag_rhs0>, x<imag_rhs1>, [x2, #96] // @slothy:reads=[field_buffers]
    sbcs x<native_right4>, x<native_right4>, x<imag_rhs0>
    sbcs x<native_right5>, x<native_right5>, x<imag_rhs1>
    ldp x<imag_rhs0>, x<imag_rhs1>, [x2, #112] // @slothy:reads=[field_buffers]
    sbcs x<native_right6>, x<native_right6>, x<imag_rhs0>
    sbc x<native_right7>, x<native_right7>, x<imag_rhs1>
    mul x<column0>, x<native_left0>, x<native_right0>
    umulh x<column1>, x<native_left0>, x<native_right0>
    mov x<native0>, x<column0>
    and x<shared_chunk>, x<native0>, #0xfffffffffffffff
    dup v24.2d, x<shared_chunk>
    mul x<lo_product>, x<native_left0>, x<native_right1>
    umulh x<hi_product>, x<native_left0>, x<native_right1>
    adds x<column1>, x<column1>, x<lo_product>
    adc x<column2>, xzr, x<hi_product>
    mul x<lo_product>, x<native_left1>, x<native_right0>
    umulh x<hi_product>, x<native_left1>, x<native_right0>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, xzr, xzr
    mov x<native1>, x<column1>
    extr x<shared_chunk>, x<native1>, x<native0>, #60
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    ins v24.d[1], x<shared_chunk>
    mul x<lo_product>, x<native_left0>, x<native_right2>
    umulh x<hi_product>, x<native_left0>, x<native_right2>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, xzr, xzr
    mul x<lo_product>, x<native_left1>, x<native_right1>
    umulh x<hi_product>, x<native_left1>, x<native_right1>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<native_left2>, x<native_right0>
    umulh x<hi_product>, x<native_left2>, x<native_right0>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mov x<native0>, x<column2>
    extr x<shared_chunk>, x<native0>, x<native1>, #56
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    dup v25.2d, x<shared_chunk>
    mul x<lo_product>, x<native_left0>, x<native_right3>
    umulh x<hi_product>, x<native_left0>, x<native_right3>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, xzr, xzr
    mul x<lo_product>, x<native_left1>, x<native_right2>
    umulh x<hi_product>, x<native_left1>, x<native_right2>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<native_left2>, x<native_right1>
    umulh x<hi_product>, x<native_left2>, x<native_right1>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<native_left3>, x<native_right0>
    umulh x<hi_product>, x<native_left3>, x<native_right0>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mov x<native1>, x<column0>
    extr x<shared_chunk>, x<native1>, x<native0>, #52
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    ins v25.d[1], x<shared_chunk>
    mul x<lo_product>, x<native_left0>, x<native_right4>
    umulh x<hi_product>, x<native_left0>, x<native_right4>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, xzr, xzr
    mul x<lo_product>, x<native_left1>, x<native_right3>
    umulh x<hi_product>, x<native_left1>, x<native_right3>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<native_left2>, x<native_right2>
    umulh x<hi_product>, x<native_left2>, x<native_right2>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<native_left3>, x<native_right1>
    umulh x<hi_product>, x<native_left3>, x<native_right1>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<native_left4>, x<native_right0>
    umulh x<hi_product>, x<native_left4>, x<native_right0>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mov x<native0>, x<column1>
    extr x<shared_chunk>, x<native0>, x<native1>, #48
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    dup v26.2d, x<shared_chunk>
    mul x<lo_product>, x<native_left0>, x<native_right5>
    umulh x<hi_product>, x<native_left0>, x<native_right5>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, xzr, xzr
    mul x<lo_product>, x<native_left1>, x<native_right4>
    umulh x<hi_product>, x<native_left1>, x<native_right4>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<native_left2>, x<native_right3>
    umulh x<hi_product>, x<native_left2>, x<native_right3>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<native_left3>, x<native_right2>
    umulh x<hi_product>, x<native_left3>, x<native_right2>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<native_left4>, x<native_right1>
    umulh x<hi_product>, x<native_left4>, x<native_right1>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<native_left5>, x<native_right0>
    umulh x<hi_product>, x<native_left5>, x<native_right0>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mov x<native1>, x<column2>
    extr x<shared_chunk>, x<native1>, x<native0>, #44
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    ins v26.d[1], x<shared_chunk>
    mul x<lo_product>, x<native_left0>, x<native_right6>
    umulh x<hi_product>, x<native_left0>, x<native_right6>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, xzr, xzr
    mul x<lo_product>, x<native_left1>, x<native_right5>
    umulh x<hi_product>, x<native_left1>, x<native_right5>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<native_left2>, x<native_right4>
    umulh x<hi_product>, x<native_left2>, x<native_right4>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<native_left3>, x<native_right3>
    umulh x<hi_product>, x<native_left3>, x<native_right3>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<native_left4>, x<native_right2>
    umulh x<hi_product>, x<native_left4>, x<native_right2>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<native_left5>, x<native_right1>
    umulh x<hi_product>, x<native_left5>, x<native_right1>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<native_left6>, x<native_right0>
    umulh x<hi_product>, x<native_left6>, x<native_right0>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mov x<native0>, x<column0>
    extr x<shared_chunk>, x<native0>, x<native1>, #40
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    dup v27.2d, x<shared_chunk>
    mul x<lo_product>, x<native_left0>, x<native_right7>
    umulh x<hi_product>, x<native_left0>, x<native_right7>
    adds x<column1>, x<column1>, x<lo_product>
    adc x<column2>, x<column2>, x<hi_product>
    mul x<lo_product>, x<native_left7>, x<native_right0>
    umulh x<hi_product>, x<native_left7>, x<native_right0>
    adds x<column1>, x<column1>, x<lo_product>
    adc x<column2>, x<column2>, x<hi_product>
    mul x<lo_product>, x<native_left1>, x<native_right6>
    umulh x<hi_product>, x<native_left1>, x<native_right6>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, xzr, xzr
    mul x<lo_product>, x<native_left2>, x<native_right5>
    umulh x<hi_product>, x<native_left2>, x<native_right5>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<native_left3>, x<native_right4>
    umulh x<hi_product>, x<native_left3>, x<native_right4>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<native_left4>, x<native_right3>
    umulh x<hi_product>, x<native_left4>, x<native_right3>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<native_left5>, x<native_right2>
    umulh x<hi_product>, x<native_left5>, x<native_right2>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<native_left6>, x<native_right1>
    umulh x<hi_product>, x<native_left6>, x<native_right1>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mov x<native1>, x<column1>
    extr x<shared_chunk>, x<native1>, x<native0>, #36
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    ins v27.d[1], x<shared_chunk>
    adds x<column2>, x<column2>, #1
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<native_left1>, x<native_right7>
    umulh x<hi_product>, x<native_left1>, x<native_right7>
    adds x<column2>, x<column2>, x<lo_product>
    adc x<column0>, x<column0>, x<hi_product>
    mul x<lo_product>, x<native_left7>, x<native_right1>
    umulh x<hi_product>, x<native_left7>, x<native_right1>
    adds x<column2>, x<column2>, x<lo_product>
    adc x<column0>, x<column0>, x<hi_product>
    mul x<lo_product>, x<native_left2>, x<native_right6>
    umulh x<hi_product>, x<native_left2>, x<native_right6>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, xzr, xzr
    mul x<lo_product>, x<native_left3>, x<native_right5>
    umulh x<hi_product>, x<native_left3>, x<native_right5>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<native_left4>, x<native_right4>
    umulh x<hi_product>, x<native_left4>, x<native_right4>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<native_left5>, x<native_right3>
    umulh x<hi_product>, x<native_left5>, x<native_right3>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<native_left6>, x<native_right2>
    umulh x<hi_product>, x<native_left6>, x<native_right2>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mov x<native0>, x<column2>
    extr x<shared_chunk>, x<native0>, x<native1>, #32
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    mov x<fold_scale>, #0x1b00000
    umov x<folded_low>, v24.d[0]
    mul x<fold_chunk>, x<folded_low>, x<fold_scale>
    umulh x<fold_high>, x<folded_low>, x<fold_scale>
    adds x<fold_chunk>, x<fold_chunk>, x<shared_chunk>
    adc x<fold_high>, x<fold_high>, xzr
    extr x<fold_carry>, x<fold_high>, x<fold_chunk>, #60
    and x<fold_chunk>, x<fold_chunk>, #0xfffffffffffffff
    dup v16.2d, x<fold_chunk>
    mul x<lo_product>, x<native_left2>, x<native_right7>
    umulh x<hi_product>, x<native_left2>, x<native_right7>
    adds x<column0>, x<column0>, x<lo_product>
    adc x<column1>, x<column1>, x<hi_product>
    mul x<lo_product>, x<native_left7>, x<native_right2>
    umulh x<hi_product>, x<native_left7>, x<native_right2>
    adds x<column0>, x<column0>, x<lo_product>
    adc x<column1>, x<column1>, x<hi_product>
    mul x<lo_product>, x<native_left3>, x<native_right6>
    umulh x<hi_product>, x<native_left3>, x<native_right6>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, xzr, xzr
    mul x<lo_product>, x<native_left4>, x<native_right5>
    umulh x<hi_product>, x<native_left4>, x<native_right5>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<native_left5>, x<native_right4>
    umulh x<hi_product>, x<native_left5>, x<native_right4>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<native_left6>, x<native_right3>
    umulh x<hi_product>, x<native_left6>, x<native_right3>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mov x<native1>, x<column0>
    extr x<shared_chunk>, x<native1>, x<native0>, #28
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    umov x<folded_low>, v24.d[1]
    mul x<fold_chunk>, x<folded_low>, x<fold_scale>
    umulh x<fold_high>, x<folded_low>, x<fold_scale>
    adds x<fold_chunk>, x<fold_chunk>, x<shared_chunk>
    adc x<fold_high>, x<fold_high>, xzr
    adds x<fold_chunk>, x<fold_chunk>, x<fold_carry>
    adc x<fold_high>, x<fold_high>, xzr
    extr x<fold_carry>, x<fold_high>, x<fold_chunk>, #60
    and x<fold_chunk>, x<fold_chunk>, #0xfffffffffffffff
    dup v17.2d, x<fold_chunk>
    mul x<lo_product>, x<native_left3>, x<native_right7>
    umulh x<hi_product>, x<native_left3>, x<native_right7>
    adds x<column1>, x<column1>, x<lo_product>
    adc x<column2>, x<column2>, x<hi_product>
    mul x<lo_product>, x<native_left7>, x<native_right3>
    umulh x<hi_product>, x<native_left7>, x<native_right3>
    adds x<column1>, x<column1>, x<lo_product>
    adc x<column2>, x<column2>, x<hi_product>
    mul x<lo_product>, x<native_left4>, x<native_right6>
    umulh x<hi_product>, x<native_left4>, x<native_right6>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, xzr, xzr
    mul x<lo_product>, x<native_left5>, x<native_right5>
    umulh x<hi_product>, x<native_left5>, x<native_right5>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<native_left6>, x<native_right4>
    umulh x<hi_product>, x<native_left6>, x<native_right4>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mov x<native0>, x<column1>
    extr x<shared_chunk>, x<native0>, x<native1>, #24
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    umov x<folded_low>, v25.d[0]
    mul x<fold_chunk>, x<folded_low>, x<fold_scale>
    umulh x<fold_high>, x<folded_low>, x<fold_scale>
    adds x<fold_chunk>, x<fold_chunk>, x<shared_chunk>
    adc x<fold_high>, x<fold_high>, xzr
    adds x<fold_chunk>, x<fold_chunk>, x<fold_carry>
    adc x<fold_high>, x<fold_high>, xzr
    extr x<fold_carry>, x<fold_high>, x<fold_chunk>, #60
    and x<fold_chunk>, x<fold_chunk>, #0xfffffffffffffff
    dup v18.2d, x<fold_chunk>
    mul x<lo_product>, x<native_left4>, x<native_right7>
    umulh x<hi_product>, x<native_left4>, x<native_right7>
    adds x<column2>, x<column2>, x<lo_product>
    adc x<column0>, x<column0>, x<hi_product>
    mul x<lo_product>, x<native_left7>, x<native_right4>
    umulh x<hi_product>, x<native_left7>, x<native_right4>
    adds x<column2>, x<column2>, x<lo_product>
    adc x<column0>, x<column0>, x<hi_product>
    mul x<lo_product>, x<native_left5>, x<native_right6>
    umulh x<hi_product>, x<native_left5>, x<native_right6>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, xzr, xzr
    mul x<lo_product>, x<native_left6>, x<native_right5>
    umulh x<hi_product>, x<native_left6>, x<native_right5>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mov x<native1>, x<column2>
    extr x<shared_chunk>, x<native1>, x<native0>, #20
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    umov x<folded_low>, v25.d[1]
    mul x<fold_chunk>, x<folded_low>, x<fold_scale>
    umulh x<fold_high>, x<folded_low>, x<fold_scale>
    adds x<fold_chunk>, x<fold_chunk>, x<shared_chunk>
    adc x<fold_high>, x<fold_high>, xzr
    adds x<fold_chunk>, x<fold_chunk>, x<fold_carry>
    adc x<fold_high>, x<fold_high>, xzr
    extr x<fold_carry>, x<fold_high>, x<fold_chunk>, #60
    and x<fold_chunk>, x<fold_chunk>, #0xfffffffffffffff
    dup v19.2d, x<fold_chunk>
    mul x<lo_product>, x<native_left5>, x<native_right7>
    umulh x<hi_product>, x<native_left5>, x<native_right7>
    adds x<column0>, x<column0>, x<lo_product>
    adc x<column1>, x<column1>, x<hi_product>
    mul x<lo_product>, x<native_left7>, x<native_right5>
    umulh x<hi_product>, x<native_left7>, x<native_right5>
    adds x<column0>, x<column0>, x<lo_product>
    adc x<column1>, x<column1>, x<hi_product>
    mul x<lo_product>, x<native_left6>, x<native_right6>
    umulh x<hi_product>, x<native_left6>, x<native_right6>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, xzr, xzr
    mov x<native0>, x<column0>
    extr x<shared_chunk>, x<native0>, x<native1>, #16
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    umov x<folded_low>, v26.d[0]
    mul x<fold_chunk>, x<folded_low>, x<fold_scale>
    umulh x<fold_high>, x<folded_low>, x<fold_scale>
    adds x<fold_chunk>, x<fold_chunk>, x<shared_chunk>
    adc x<fold_high>, x<fold_high>, xzr
    adds x<fold_chunk>, x<fold_chunk>, x<fold_carry>
    adc x<fold_high>, x<fold_high>, xzr
    extr x<fold_carry>, x<fold_high>, x<fold_chunk>, #60
    and x<fold_chunk>, x<fold_chunk>, #0xfffffffffffffff
    dup v20.2d, x<fold_chunk>
    mul x<lo_product>, x<native_left6>, x<native_right7>
    umulh x<hi_product>, x<native_left6>, x<native_right7>
    adds x<column1>, x<column1>, x<lo_product>
    adc x<column2>, x<column2>, x<hi_product>
    mul x<lo_product>, x<native_left7>, x<native_right6>
    umulh x<hi_product>, x<native_left7>, x<native_right6>
    adds x<column1>, x<column1>, x<lo_product>
    adc x<column2>, x<column2>, x<hi_product>
    mov x<native1>, x<column1>
    extr x<shared_chunk>, x<native1>, x<native0>, #12
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    umov x<folded_low>, v26.d[1]
    mul x<fold_chunk>, x<folded_low>, x<fold_scale>
    umulh x<fold_high>, x<folded_low>, x<fold_scale>
    adds x<fold_chunk>, x<fold_chunk>, x<shared_chunk>
    adc x<fold_high>, x<fold_high>, xzr
    adds x<fold_chunk>, x<fold_chunk>, x<fold_carry>
    adc x<fold_high>, x<fold_high>, xzr
    extr x<fold_carry>, x<fold_high>, x<fold_chunk>, #60
    and x<fold_chunk>, x<fold_chunk>, #0xfffffffffffffff
    dup v21.2d, x<fold_chunk>
    mul x<lo_product>, x<native_left7>, x<native_right7>
    umulh x<hi_product>, x<native_left7>, x<native_right7>
    adds x<column2>, x<column2>, x<lo_product>
    adc x<column0>, xzr, x<hi_product>
    mov x<native0>, x<column2>
    extr x<shared_chunk>, x<native0>, x<native1>, #8
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    umov x<folded_low>, v27.d[0]
    mul x<fold_chunk>, x<folded_low>, x<fold_scale>
    umulh x<fold_high>, x<folded_low>, x<fold_scale>
    adds x<fold_chunk>, x<fold_chunk>, x<shared_chunk>
    adc x<fold_high>, x<fold_high>, xzr
    adds x<fold_chunk>, x<fold_chunk>, x<fold_carry>
    adc x<fold_high>, x<fold_high>, xzr
    extr x<fold_carry>, x<fold_high>, x<fold_chunk>, #60
    and x<fold_chunk>, x<fold_chunk>, #0xfffffffffffffff
    dup v22.2d, x<fold_chunk>
    lsr x<shared_chunk>, x<native0>, #4
    umov x<folded_low>, v27.d[1]
    mul x<fold_chunk>, x<folded_low>, x<fold_scale>
    umulh x<fold_high>, x<folded_low>, x<fold_scale>
    adds x<fold_chunk>, x<fold_chunk>, x<shared_chunk>
    adc x<fold_high>, x<fold_high>, xzr
    adds x<fold_chunk>, x<fold_chunk>, x<fold_carry>
    adc x<fold_high>, x<fold_high>, xzr
    extr x<fold_carry>, x<fold_high>, x<fold_chunk>, #60
    and x<fold_chunk>, x<fold_chunk>, #0xfffffffffffffff
    dup v23.2d, x<fold_chunk>
    mov x<native1>, x<column0>
    add x<fold_chunk>, x<native1>, x<fold_carry>
    dup v15.2d, x<fold_chunk>
    ldp x<native_left0>, x<native_left1>, [x1, #192] // @slothy:reads=[field_buffers]
    ldp x<native_left2>, x<native_left3>, [x1, #208] // @slothy:reads=[field_buffers]
    ldp x<native_left4>, x<native_left5>, [x1, #224] // @slothy:reads=[field_buffers]
    ldp x<native_left6>, x<native_left7>, [x1, #240] // @slothy:reads=[field_buffers]
    ldp x<native_right0>, x<native_right1>, [x2, #128] // @slothy:reads=[field_buffers]
    ldp x<native_right2>, x<native_right3>, [x2, #144] // @slothy:reads=[field_buffers]
    ldp x<native_right4>, x<native_right5>, [x2, #160] // @slothy:reads=[field_buffers]
    ldp x<native_right6>, x<native_right7>, [x2, #176] // @slothy:reads=[field_buffers]
    subs x<native_right0>, x<native_right0>, #2
    sbcs x<native_right1>, x<native_right1>, xzr
    sbcs x<native_right2>, x<native_right2>, xzr
    sbcs x<native_right3>, x<native_right3>, xzr
    sbcs x<native_right4>, x<native_right4>, xzr
    sbcs x<native_right5>, x<native_right5>, xzr
    sbcs x<native_right6>, x<native_right6>, xzr
    sbc x<native_right7>, x<native_right7>, xzr
    mov x<lift>, #0x360000000000000
    add x<native_right7>, x<native_right7>, x<lift>
    ldp x<imag_rhs0>, x<imag_rhs1>, [x2, #192] // @slothy:reads=[field_buffers]
    subs x<native_right0>, x<native_right0>, x<imag_rhs0>
    sbcs x<native_right1>, x<native_right1>, x<imag_rhs1>
    ldp x<imag_rhs0>, x<imag_rhs1>, [x2, #208] // @slothy:reads=[field_buffers]
    sbcs x<native_right2>, x<native_right2>, x<imag_rhs0>
    sbcs x<native_right3>, x<native_right3>, x<imag_rhs1>
    ldp x<imag_rhs0>, x<imag_rhs1>, [x2, #224] // @slothy:reads=[field_buffers]
    sbcs x<native_right4>, x<native_right4>, x<imag_rhs0>
    sbcs x<native_right5>, x<native_right5>, x<imag_rhs1>
    ldp x<imag_rhs0>, x<imag_rhs1>, [x2, #240] // @slothy:reads=[field_buffers]
    sbcs x<native_right6>, x<native_right6>, x<imag_rhs0>
    sbc x<native_right7>, x<native_right7>, x<imag_rhs1>
    mul x<column0>, x<native_left0>, x<native_right0>
    umulh x<column1>, x<native_left0>, x<native_right0>
    mov x<native0>, x<column0>
    and x<shared_chunk>, x<native0>, #0xfffffffffffffff
    dup v24.2d, x<shared_chunk>
    mul x<lo_product>, x<native_left0>, x<native_right1>
    umulh x<hi_product>, x<native_left0>, x<native_right1>
    adds x<column1>, x<column1>, x<lo_product>
    adc x<column2>, xzr, x<hi_product>
    mul x<lo_product>, x<native_left1>, x<native_right0>
    umulh x<hi_product>, x<native_left1>, x<native_right0>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, xzr, xzr
    mov x<native1>, x<column1>
    extr x<shared_chunk>, x<native1>, x<native0>, #60
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    ins v24.d[1], x<shared_chunk>
    mul x<lo_product>, x<native_left0>, x<native_right2>
    umulh x<hi_product>, x<native_left0>, x<native_right2>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, xzr, xzr
    mul x<lo_product>, x<native_left1>, x<native_right1>
    umulh x<hi_product>, x<native_left1>, x<native_right1>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<native_left2>, x<native_right0>
    umulh x<hi_product>, x<native_left2>, x<native_right0>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mov x<native0>, x<column2>
    extr x<shared_chunk>, x<native0>, x<native1>, #56
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    dup v25.2d, x<shared_chunk>
    mul x<lo_product>, x<native_left0>, x<native_right3>
    umulh x<hi_product>, x<native_left0>, x<native_right3>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, xzr, xzr
    mul x<lo_product>, x<native_left1>, x<native_right2>
    umulh x<hi_product>, x<native_left1>, x<native_right2>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<native_left2>, x<native_right1>
    umulh x<hi_product>, x<native_left2>, x<native_right1>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<native_left3>, x<native_right0>
    umulh x<hi_product>, x<native_left3>, x<native_right0>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mov x<native1>, x<column0>
    extr x<shared_chunk>, x<native1>, x<native0>, #52
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    ins v25.d[1], x<shared_chunk>
    mul x<lo_product>, x<native_left0>, x<native_right4>
    umulh x<hi_product>, x<native_left0>, x<native_right4>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, xzr, xzr
    mul x<lo_product>, x<native_left1>, x<native_right3>
    umulh x<hi_product>, x<native_left1>, x<native_right3>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<native_left2>, x<native_right2>
    umulh x<hi_product>, x<native_left2>, x<native_right2>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<native_left3>, x<native_right1>
    umulh x<hi_product>, x<native_left3>, x<native_right1>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<native_left4>, x<native_right0>
    umulh x<hi_product>, x<native_left4>, x<native_right0>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mov x<native0>, x<column1>
    extr x<shared_chunk>, x<native0>, x<native1>, #48
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    dup v26.2d, x<shared_chunk>
    mul x<lo_product>, x<native_left0>, x<native_right5>
    umulh x<hi_product>, x<native_left0>, x<native_right5>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, xzr, xzr
    mul x<lo_product>, x<native_left1>, x<native_right4>
    umulh x<hi_product>, x<native_left1>, x<native_right4>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<native_left2>, x<native_right3>
    umulh x<hi_product>, x<native_left2>, x<native_right3>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<native_left3>, x<native_right2>
    umulh x<hi_product>, x<native_left3>, x<native_right2>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<native_left4>, x<native_right1>
    umulh x<hi_product>, x<native_left4>, x<native_right1>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<native_left5>, x<native_right0>
    umulh x<hi_product>, x<native_left5>, x<native_right0>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mov x<native1>, x<column2>
    extr x<shared_chunk>, x<native1>, x<native0>, #44
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    ins v26.d[1], x<shared_chunk>
    mul x<lo_product>, x<native_left0>, x<native_right6>
    umulh x<hi_product>, x<native_left0>, x<native_right6>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, xzr, xzr
    mul x<lo_product>, x<native_left1>, x<native_right5>
    umulh x<hi_product>, x<native_left1>, x<native_right5>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<native_left2>, x<native_right4>
    umulh x<hi_product>, x<native_left2>, x<native_right4>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<native_left3>, x<native_right3>
    umulh x<hi_product>, x<native_left3>, x<native_right3>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<native_left4>, x<native_right2>
    umulh x<hi_product>, x<native_left4>, x<native_right2>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<native_left5>, x<native_right1>
    umulh x<hi_product>, x<native_left5>, x<native_right1>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<native_left6>, x<native_right0>
    umulh x<hi_product>, x<native_left6>, x<native_right0>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mov x<native0>, x<column0>
    extr x<shared_chunk>, x<native0>, x<native1>, #40
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    dup v27.2d, x<shared_chunk>
    mul x<lo_product>, x<native_left0>, x<native_right7>
    umulh x<hi_product>, x<native_left0>, x<native_right7>
    adds x<column1>, x<column1>, x<lo_product>
    adc x<column2>, x<column2>, x<hi_product>
    mul x<lo_product>, x<native_left7>, x<native_right0>
    umulh x<hi_product>, x<native_left7>, x<native_right0>
    adds x<column1>, x<column1>, x<lo_product>
    adc x<column2>, x<column2>, x<hi_product>
    mul x<lo_product>, x<native_left1>, x<native_right6>
    umulh x<hi_product>, x<native_left1>, x<native_right6>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, xzr, xzr
    mul x<lo_product>, x<native_left2>, x<native_right5>
    umulh x<hi_product>, x<native_left2>, x<native_right5>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<native_left3>, x<native_right4>
    umulh x<hi_product>, x<native_left3>, x<native_right4>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<native_left4>, x<native_right3>
    umulh x<hi_product>, x<native_left4>, x<native_right3>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<native_left5>, x<native_right2>
    umulh x<hi_product>, x<native_left5>, x<native_right2>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<native_left6>, x<native_right1>
    umulh x<hi_product>, x<native_left6>, x<native_right1>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mov x<native1>, x<column1>
    extr x<shared_chunk>, x<native1>, x<native0>, #36
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    ins v27.d[1], x<shared_chunk>
    adds x<column2>, x<column2>, #1
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<native_left1>, x<native_right7>
    umulh x<hi_product>, x<native_left1>, x<native_right7>
    adds x<column2>, x<column2>, x<lo_product>
    adc x<column0>, x<column0>, x<hi_product>
    mul x<lo_product>, x<native_left7>, x<native_right1>
    umulh x<hi_product>, x<native_left7>, x<native_right1>
    adds x<column2>, x<column2>, x<lo_product>
    adc x<column0>, x<column0>, x<hi_product>
    mul x<lo_product>, x<native_left2>, x<native_right6>
    umulh x<hi_product>, x<native_left2>, x<native_right6>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, xzr, xzr
    mul x<lo_product>, x<native_left3>, x<native_right5>
    umulh x<hi_product>, x<native_left3>, x<native_right5>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<native_left4>, x<native_right4>
    umulh x<hi_product>, x<native_left4>, x<native_right4>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<native_left5>, x<native_right3>
    umulh x<hi_product>, x<native_left5>, x<native_right3>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mul x<lo_product>, x<native_left6>, x<native_right2>
    umulh x<hi_product>, x<native_left6>, x<native_right2>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mov x<native0>, x<column2>
    extr x<shared_chunk>, x<native0>, x<native1>, #32
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    mov x<fold_scale>, #0x1b00000
    umov x<folded_low>, v24.d[0]
    mul x<fold_chunk>, x<folded_low>, x<fold_scale>
    umulh x<fold_high>, x<folded_low>, x<fold_scale>
    adds x<fold_chunk>, x<fold_chunk>, x<shared_chunk>
    adc x<fold_high>, x<fold_high>, xzr
    extr x<fold_carry>, x<fold_high>, x<fold_chunk>, #60
    and x<fold_chunk>, x<fold_chunk>, #0xfffffffffffffff
    ins v16.d[1], x<fold_chunk>
    mul x<lo_product>, x<native_left2>, x<native_right7>
    umulh x<hi_product>, x<native_left2>, x<native_right7>
    adds x<column0>, x<column0>, x<lo_product>
    adc x<column1>, x<column1>, x<hi_product>
    mul x<lo_product>, x<native_left7>, x<native_right2>
    umulh x<hi_product>, x<native_left7>, x<native_right2>
    adds x<column0>, x<column0>, x<lo_product>
    adc x<column1>, x<column1>, x<hi_product>
    mul x<lo_product>, x<native_left3>, x<native_right6>
    umulh x<hi_product>, x<native_left3>, x<native_right6>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, xzr, xzr
    mul x<lo_product>, x<native_left4>, x<native_right5>
    umulh x<hi_product>, x<native_left4>, x<native_right5>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<native_left5>, x<native_right4>
    umulh x<hi_product>, x<native_left5>, x<native_right4>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mul x<lo_product>, x<native_left6>, x<native_right3>
    umulh x<hi_product>, x<native_left6>, x<native_right3>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, x<column2>, xzr
    mov x<native1>, x<column0>
    extr x<shared_chunk>, x<native1>, x<native0>, #28
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    umov x<folded_low>, v24.d[1]
    mul x<fold_chunk>, x<folded_low>, x<fold_scale>
    umulh x<fold_high>, x<folded_low>, x<fold_scale>
    adds x<fold_chunk>, x<fold_chunk>, x<shared_chunk>
    adc x<fold_high>, x<fold_high>, xzr
    adds x<fold_chunk>, x<fold_chunk>, x<fold_carry>
    adc x<fold_high>, x<fold_high>, xzr
    extr x<fold_carry>, x<fold_high>, x<fold_chunk>, #60
    and x<fold_chunk>, x<fold_chunk>, #0xfffffffffffffff
    ins v17.d[1], x<fold_chunk>
    mul x<lo_product>, x<native_left3>, x<native_right7>
    umulh x<hi_product>, x<native_left3>, x<native_right7>
    adds x<column1>, x<column1>, x<lo_product>
    adc x<column2>, x<column2>, x<hi_product>
    mul x<lo_product>, x<native_left7>, x<native_right3>
    umulh x<hi_product>, x<native_left7>, x<native_right3>
    adds x<column1>, x<column1>, x<lo_product>
    adc x<column2>, x<column2>, x<hi_product>
    mul x<lo_product>, x<native_left4>, x<native_right6>
    umulh x<hi_product>, x<native_left4>, x<native_right6>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, xzr, xzr
    mul x<lo_product>, x<native_left5>, x<native_right5>
    umulh x<hi_product>, x<native_left5>, x<native_right5>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mul x<lo_product>, x<native_left6>, x<native_right4>
    umulh x<hi_product>, x<native_left6>, x<native_right4>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, x<column0>, xzr
    mov x<native0>, x<column1>
    extr x<shared_chunk>, x<native0>, x<native1>, #24
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    umov x<folded_low>, v25.d[0]
    mul x<fold_chunk>, x<folded_low>, x<fold_scale>
    umulh x<fold_high>, x<folded_low>, x<fold_scale>
    adds x<fold_chunk>, x<fold_chunk>, x<shared_chunk>
    adc x<fold_high>, x<fold_high>, xzr
    adds x<fold_chunk>, x<fold_chunk>, x<fold_carry>
    adc x<fold_high>, x<fold_high>, xzr
    extr x<fold_carry>, x<fold_high>, x<fold_chunk>, #60
    and x<fold_chunk>, x<fold_chunk>, #0xfffffffffffffff
    ins v18.d[1], x<fold_chunk>
    mul x<lo_product>, x<native_left4>, x<native_right7>
    umulh x<hi_product>, x<native_left4>, x<native_right7>
    adds x<column2>, x<column2>, x<lo_product>
    adc x<column0>, x<column0>, x<hi_product>
    mul x<lo_product>, x<native_left7>, x<native_right4>
    umulh x<hi_product>, x<native_left7>, x<native_right4>
    adds x<column2>, x<column2>, x<lo_product>
    adc x<column0>, x<column0>, x<hi_product>
    mul x<lo_product>, x<native_left5>, x<native_right6>
    umulh x<hi_product>, x<native_left5>, x<native_right6>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, xzr, xzr
    mul x<lo_product>, x<native_left6>, x<native_right5>
    umulh x<hi_product>, x<native_left6>, x<native_right5>
    adds x<column2>, x<column2>, x<lo_product>
    adcs x<column0>, x<column0>, x<hi_product>
    adc x<column1>, x<column1>, xzr
    mov x<native1>, x<column2>
    extr x<shared_chunk>, x<native1>, x<native0>, #20
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    umov x<folded_low>, v25.d[1]
    mul x<fold_chunk>, x<folded_low>, x<fold_scale>
    umulh x<fold_high>, x<folded_low>, x<fold_scale>
    adds x<fold_chunk>, x<fold_chunk>, x<shared_chunk>
    adc x<fold_high>, x<fold_high>, xzr
    adds x<fold_chunk>, x<fold_chunk>, x<fold_carry>
    adc x<fold_high>, x<fold_high>, xzr
    extr x<fold_carry>, x<fold_high>, x<fold_chunk>, #60
    and x<fold_chunk>, x<fold_chunk>, #0xfffffffffffffff
    ins v19.d[1], x<fold_chunk>
    mul x<lo_product>, x<native_left5>, x<native_right7>
    umulh x<hi_product>, x<native_left5>, x<native_right7>
    adds x<column0>, x<column0>, x<lo_product>
    adc x<column1>, x<column1>, x<hi_product>
    mul x<lo_product>, x<native_left7>, x<native_right5>
    umulh x<hi_product>, x<native_left7>, x<native_right5>
    adds x<column0>, x<column0>, x<lo_product>
    adc x<column1>, x<column1>, x<hi_product>
    mul x<lo_product>, x<native_left6>, x<native_right6>
    umulh x<hi_product>, x<native_left6>, x<native_right6>
    adds x<column0>, x<column0>, x<lo_product>
    adcs x<column1>, x<column1>, x<hi_product>
    adc x<column2>, xzr, xzr
    mov x<native0>, x<column0>
    extr x<shared_chunk>, x<native0>, x<native1>, #16
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    umov x<folded_low>, v26.d[0]
    mul x<fold_chunk>, x<folded_low>, x<fold_scale>
    umulh x<fold_high>, x<folded_low>, x<fold_scale>
    adds x<fold_chunk>, x<fold_chunk>, x<shared_chunk>
    adc x<fold_high>, x<fold_high>, xzr
    adds x<fold_chunk>, x<fold_chunk>, x<fold_carry>
    adc x<fold_high>, x<fold_high>, xzr
    extr x<fold_carry>, x<fold_high>, x<fold_chunk>, #60
    and x<fold_chunk>, x<fold_chunk>, #0xfffffffffffffff
    ins v20.d[1], x<fold_chunk>
    mul x<lo_product>, x<native_left6>, x<native_right7>
    umulh x<hi_product>, x<native_left6>, x<native_right7>
    adds x<column1>, x<column1>, x<lo_product>
    adc x<column2>, x<column2>, x<hi_product>
    mul x<lo_product>, x<native_left7>, x<native_right6>
    umulh x<hi_product>, x<native_left7>, x<native_right6>
    adds x<column1>, x<column1>, x<lo_product>
    adc x<column2>, x<column2>, x<hi_product>
    mov x<native1>, x<column1>
    extr x<shared_chunk>, x<native1>, x<native0>, #12
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    umov x<folded_low>, v26.d[1]
    mul x<fold_chunk>, x<folded_low>, x<fold_scale>
    umulh x<fold_high>, x<folded_low>, x<fold_scale>
    adds x<fold_chunk>, x<fold_chunk>, x<shared_chunk>
    adc x<fold_high>, x<fold_high>, xzr
    adds x<fold_chunk>, x<fold_chunk>, x<fold_carry>
    adc x<fold_high>, x<fold_high>, xzr
    extr x<fold_carry>, x<fold_high>, x<fold_chunk>, #60
    and x<fold_chunk>, x<fold_chunk>, #0xfffffffffffffff
    ins v21.d[1], x<fold_chunk>
    mul x<lo_product>, x<native_left7>, x<native_right7>
    umulh x<hi_product>, x<native_left7>, x<native_right7>
    adds x<column2>, x<column2>, x<lo_product>
    adc x<column0>, xzr, x<hi_product>
    mov x<native0>, x<column2>
    extr x<shared_chunk>, x<native0>, x<native1>, #8
    and x<shared_chunk>, x<shared_chunk>, #0xfffffffffffffff
    umov x<folded_low>, v27.d[0]
    mul x<fold_chunk>, x<folded_low>, x<fold_scale>
    umulh x<fold_high>, x<folded_low>, x<fold_scale>
    adds x<fold_chunk>, x<fold_chunk>, x<shared_chunk>
    adc x<fold_high>, x<fold_high>, xzr
    adds x<fold_chunk>, x<fold_chunk>, x<fold_carry>
    adc x<fold_high>, x<fold_high>, xzr
    extr x<fold_carry>, x<fold_high>, x<fold_chunk>, #60
    and x<fold_chunk>, x<fold_chunk>, #0xfffffffffffffff
    ins v22.d[1], x<fold_chunk>
    lsr x<shared_chunk>, x<native0>, #4
    umov x<folded_low>, v27.d[1]
    mul x<fold_chunk>, x<folded_low>, x<fold_scale>
    umulh x<fold_high>, x<folded_low>, x<fold_scale>
    adds x<fold_chunk>, x<fold_chunk>, x<shared_chunk>
    adc x<fold_high>, x<fold_high>, xzr
    adds x<fold_chunk>, x<fold_chunk>, x<fold_carry>
    adc x<fold_high>, x<fold_high>, xzr
    extr x<fold_carry>, x<fold_high>, x<fold_chunk>, #60
    and x<fold_chunk>, x<fold_chunk>, #0xfffffffffffffff
    ins v23.d[1], x<fold_chunk>
    mov x<native1>, x<column0>
    add x<fold_chunk>, x<native1>, x<fold_carry>
    ins v15.d[1], x<fold_chunk>
slothy_zone0_end:

slothy_zone1_begin:
    ldp x<slot_a0>, x<slot_a1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<slot_a2>, x<slot_a3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<slot_a4>, x<slot_a5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<slot_a6>, x<slot_a7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<slot_a_imag0>, x<slot_a_imag1>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<slot_a_imag2>, x<slot_a_imag3>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<slot_a_imag4>, x<slot_a_imag5>, [x1, #96] // @slothy:reads=[field_buffers]
    ldp x<slot_a_imag6>, x<slot_a_imag7>, [x1, #112] // @slothy:reads=[field_buffers]
    mov x<lift_top>, #0x360000000000000
    subs x<slot_a0>, x<slot_a0>, #2
    sbcs x<slot_a1>, x<slot_a1>, xzr
    sbcs x<slot_a2>, x<slot_a2>, xzr
    sbcs x<slot_a3>, x<slot_a3>, xzr
    sbcs x<slot_a4>, x<slot_a4>, xzr
    sbcs x<slot_a5>, x<slot_a5>, xzr
    sbcs x<slot_a6>, x<slot_a6>, xzr
    sbc x<slot_a7>, x<slot_a7>, xzr
    add x<slot_a7>, x<slot_a7>, x<lift_top>
    subs x<slot_a0>, x<slot_a0>, x<slot_a_imag0>
    sbcs x<slot_a1>, x<slot_a1>, x<slot_a_imag1>
    sbcs x<slot_a2>, x<slot_a2>, x<slot_a_imag2>
    sbcs x<slot_a3>, x<slot_a3>, x<slot_a_imag3>
    sbcs x<slot_a4>, x<slot_a4>, x<slot_a_imag4>
    sbcs x<slot_a5>, x<slot_a5>, x<slot_a_imag5>
    sbcs x<slot_a6>, x<slot_a6>, x<slot_a_imag6>
    sbc x<slot_a7>, x<slot_a7>, x<slot_a_imag7>
    fmov d<first_factor0>, x<slot_a0>
    ins v<first_factor0>.d[1], x<slot_a1>
    fmov d<first_factor1>, x<slot_a2>
    ins v<first_factor1>.d[1], x<slot_a3>
    fmov d<first_factor2>, x<slot_a4>
    ins v<first_factor2>.d[1], x<slot_a5>
    fmov d<first_factor3>, x<slot_a6>
    ins v<first_factor3>.d[1], x<slot_a7>
    ldp x<slot_b0>, x<slot_b1>, [x1, #128] // @slothy:reads=[field_buffers]
    ldp x<slot_b2>, x<slot_b3>, [x1, #144] // @slothy:reads=[field_buffers]
    ldp x<slot_b4>, x<slot_b5>, [x1, #160] // @slothy:reads=[field_buffers]
    ldp x<slot_b6>, x<slot_b7>, [x1, #176] // @slothy:reads=[field_buffers]
    ldp x<slot_b_imag0>, x<slot_b_imag1>, [x1, #192] // @slothy:reads=[field_buffers]
    ldp x<slot_b_imag2>, x<slot_b_imag3>, [x1, #208] // @slothy:reads=[field_buffers]
    ldp x<slot_b_imag4>, x<slot_b_imag5>, [x1, #224] // @slothy:reads=[field_buffers]
    ldp x<slot_b_imag6>, x<slot_b_imag7>, [x1, #240] // @slothy:reads=[field_buffers]
    mov x<lift_top>, #0x360000000000000
    subs x<slot_b0>, x<slot_b0>, #2
    sbcs x<slot_b1>, x<slot_b1>, xzr
    sbcs x<slot_b2>, x<slot_b2>, xzr
    sbcs x<slot_b3>, x<slot_b3>, xzr
    sbcs x<slot_b4>, x<slot_b4>, xzr
    sbcs x<slot_b5>, x<slot_b5>, xzr
    sbcs x<slot_b6>, x<slot_b6>, xzr
    sbc x<slot_b7>, x<slot_b7>, xzr
    add x<slot_b7>, x<slot_b7>, x<lift_top>
    subs x<slot_b0>, x<slot_b0>, x<slot_b_imag0>
    sbcs x<slot_b1>, x<slot_b1>, x<slot_b_imag1>
    sbcs x<slot_b2>, x<slot_b2>, x<slot_b_imag2>
    sbcs x<slot_b3>, x<slot_b3>, x<slot_b_imag3>
    sbcs x<slot_b4>, x<slot_b4>, x<slot_b_imag4>
    sbcs x<slot_b5>, x<slot_b5>, x<slot_b_imag5>
    sbcs x<slot_b6>, x<slot_b6>, x<slot_b_imag6>
    sbc x<slot_b7>, x<slot_b7>, x<slot_b_imag7>
    umov x<slot_a0>, v<first_factor0>.d[0]
    umov x<slot_a1>, v<first_factor0>.d[1]
    umov x<slot_a2>, v<first_factor1>.d[0]
    umov x<slot_a3>, v<first_factor1>.d[1]
    umov x<slot_a4>, v<first_factor2>.d[0]
    umov x<slot_a5>, v<first_factor2>.d[1]
    umov x<slot_a6>, v<first_factor3>.d[0]
    umov x<slot_a7>, v<first_factor3>.d[1]
    ubfx x<first_digit>, x<slot_a0>, #0, #30
    ubfx x<second_digit>, x<slot_b0>, #0, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d<paired_left0>, x<digit_pair>
    ubfx x<first_digit>, x<slot_a0>, #30, #30
    ubfx x<second_digit>, x<slot_b0>, #30, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v<paired_left0>.d[1], x<digit_pair>
    extr x<first_digit>, x<slot_a1>, x<slot_a0>, #60
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<slot_b1>, x<slot_b0>, #60
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d<paired_left1>, x<digit_pair>
    ubfx x<first_digit>, x<slot_a1>, #26, #30
    ubfx x<second_digit>, x<slot_b1>, #26, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v<paired_left1>.d[1], x<digit_pair>
    extr x<first_digit>, x<slot_a2>, x<slot_a1>, #56
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<slot_b2>, x<slot_b1>, #56
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d<paired_left2>, x<digit_pair>
    ubfx x<first_digit>, x<slot_a2>, #22, #30
    ubfx x<second_digit>, x<slot_b2>, #22, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v<paired_left2>.d[1], x<digit_pair>
    extr x<first_digit>, x<slot_a3>, x<slot_a2>, #52
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<slot_b3>, x<slot_b2>, #52
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d<paired_left3>, x<digit_pair>
    ubfx x<first_digit>, x<slot_a3>, #18, #30
    ubfx x<second_digit>, x<slot_b3>, #18, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v<paired_left3>.d[1], x<digit_pair>
    extr x<first_digit>, x<slot_a4>, x<slot_a3>, #48
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<slot_b4>, x<slot_b3>, #48
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d<paired_left4>, x<digit_pair>
    ubfx x<first_digit>, x<slot_a4>, #14, #30
    ubfx x<second_digit>, x<slot_b4>, #14, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v<paired_left4>.d[1], x<digit_pair>
    extr x<first_digit>, x<slot_a5>, x<slot_a4>, #44
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<slot_b5>, x<slot_b4>, #44
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d<paired_left5>, x<digit_pair>
    ubfx x<first_digit>, x<slot_a5>, #10, #30
    ubfx x<second_digit>, x<slot_b5>, #10, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v<paired_left5>.d[1], x<digit_pair>
    extr x<first_digit>, x<slot_a6>, x<slot_a5>, #40
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<slot_b6>, x<slot_b5>, #40
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d<paired_left6>, x<digit_pair>
    ubfx x<first_digit>, x<slot_a6>, #6, #30
    ubfx x<second_digit>, x<slot_b6>, #6, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v<paired_left6>.d[1], x<digit_pair>
    extr x<first_digit>, x<slot_a7>, x<slot_a6>, #36
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<slot_b7>, x<slot_b6>, #36
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d<paired_left7>, x<digit_pair>
    ubfx x<first_digit>, x<slot_a7>, #2, #30
    ubfx x<second_digit>, x<slot_b7>, #2, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v<paired_left7>.d[1], x<digit_pair>
    ubfx x<first_digit>, x<slot_a7>, #32, #27
    ubfx x<second_digit>, x<slot_b7>, #32, #27
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    dup v<paired_left8>.2d, x<digit_pair>
    ldp x<slot_a0>, x<slot_a1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<slot_a2>, x<slot_a3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<slot_a4>, x<slot_a5>, [x2, #32] // @slothy:reads=[field_buffers]
    ldp x<slot_a6>, x<slot_a7>, [x2, #48] // @slothy:reads=[field_buffers]
    ldp x<slot_b0>, x<slot_b1>, [x2, #128] // @slothy:reads=[field_buffers]
    ldp x<slot_b2>, x<slot_b3>, [x2, #144] // @slothy:reads=[field_buffers]
    ldp x<slot_b4>, x<slot_b5>, [x2, #160] // @slothy:reads=[field_buffers]
    ldp x<slot_b6>, x<slot_b7>, [x2, #176] // @slothy:reads=[field_buffers]
    ubfx x<first_digit>, x<slot_a0>, #0, #30
    ubfx x<second_digit>, x<slot_b0>, #0, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d24, x<digit_pair>
    ubfx x<first_digit>, x<slot_a0>, #30, #30
    ubfx x<second_digit>, x<slot_b0>, #30, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v24.d[1], x<digit_pair>
    extr x<first_digit>, x<slot_a1>, x<slot_a0>, #60
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<slot_b1>, x<slot_b0>, #60
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d25, x<digit_pair>
    ubfx x<first_digit>, x<slot_a1>, #26, #30
    ubfx x<second_digit>, x<slot_b1>, #26, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v25.d[1], x<digit_pair>
    extr x<first_digit>, x<slot_a2>, x<slot_a1>, #56
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<slot_b2>, x<slot_b1>, #56
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d26, x<digit_pair>
    ubfx x<first_digit>, x<slot_a2>, #22, #30
    ubfx x<second_digit>, x<slot_b2>, #22, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v26.d[1], x<digit_pair>
    extr x<first_digit>, x<slot_a3>, x<slot_a2>, #52
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<slot_b3>, x<slot_b2>, #52
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d27, x<digit_pair>
    ubfx x<first_digit>, x<slot_a3>, #18, #30
    ubfx x<second_digit>, x<slot_b3>, #18, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v27.d[1], x<digit_pair>
    extr x<first_digit>, x<slot_a4>, x<slot_a3>, #48
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<slot_b4>, x<slot_b3>, #48
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d28, x<digit_pair>
    ubfx x<first_digit>, x<slot_a4>, #14, #30
    ubfx x<second_digit>, x<slot_b4>, #14, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v28.d[1], x<digit_pair>
    extr x<first_digit>, x<slot_a5>, x<slot_a4>, #44
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<slot_b5>, x<slot_b4>, #44
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d29, x<digit_pair>
    ubfx x<first_digit>, x<slot_a5>, #10, #30
    ubfx x<second_digit>, x<slot_b5>, #10, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v29.d[1], x<digit_pair>
    extr x<first_digit>, x<slot_a6>, x<slot_a5>, #40
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<slot_b6>, x<slot_b5>, #40
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d30, x<digit_pair>
    ubfx x<first_digit>, x<slot_a6>, #6, #30
    ubfx x<second_digit>, x<slot_b6>, #6, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v30.d[1], x<digit_pair>
    extr x<first_digit>, x<slot_a7>, x<slot_a6>, #36
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<slot_b7>, x<slot_b6>, #36
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d31, x<digit_pair>
    ubfx x<first_digit>, x<slot_a7>, #2, #30
    ubfx x<second_digit>, x<slot_b7>, #2, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v31.d[1], x<digit_pair>
    ubfx x<first_digit>, x<slot_a7>, #32, #26
    ubfx x<second_digit>, x<slot_b7>, #32, #26
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    dup v<paired_right_top>.2d, x<digit_pair>
    umov x<common0_0>, v16.d[0]
    umov x<common0_1>, v16.d[1]
    umov x<common1_0>, v17.d[0]
    umov x<common1_1>, v17.d[1]
    umov x<common2_0>, v18.d[0]
    umov x<common2_1>, v18.d[1]
    umov x<common3_0>, v19.d[0]
    umov x<common3_1>, v19.d[1]
    umov x<common4_0>, v20.d[0]
    umov x<common4_1>, v20.d[1]
    umov x<common5_0>, v21.d[0]
    umov x<common5_1>, v21.d[1]
    umov x<common6_0>, v22.d[0]
    umov x<common6_1>, v22.d[1]
    umov x<common7_0>, v23.d[0]
    umov x<common7_1>, v23.d[1]
    umov x<common8_0>, v15.d[0]
    umov x<common8_1>, v15.d[1]
    movi v<digit_mask>.16b, #255
    ushr v<digit_mask>.4s, v<digit_mask>.4s, #2
    umull v<even>.2d, v<paired_left0>.2s, v24.2s
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull2 v<odd>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<odd>.2d, v<even>.2d, #30
    uzp1 v<even>.4s, v<even>.4s, v<odd>.4s
    and v16.16b, v<even>.16b, v<digit_mask>.16b
    umull v<even>.2d, v<paired_left1>.2s, v24.2s
    umlal2 v<even>.2d, v<paired_left0>.4s, v24.4s
    umlal v<even>.2d, v<paired_left0>.2s, v25.2s
    usra v<even>.2d, v<odd>.2d, #30
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull2 v<odd>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umlal2 v<odd>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<odd>.2d, v<even>.2d, #30
    uzp1 v<even>.4s, v<even>.4s, v<odd>.4s
    and v17.16b, v<even>.16b, v<digit_mask>.16b
    umull v<even>.2d, v<paired_left2>.2s, v24.2s
    umlal2 v<even>.2d, v<paired_left1>.4s, v24.4s
    umlal v<even>.2d, v<paired_left1>.2s, v25.2s
    umlal2 v<even>.2d, v<paired_left0>.4s, v25.4s
    umlal v<even>.2d, v<paired_left0>.2s, v26.2s
    usra v<even>.2d, v<odd>.2d, #30
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull2 v<odd>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umlal2 v<odd>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umlal2 v<odd>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<odd>.2d, v<even>.2d, #30
    uzp1 v<even>.4s, v<even>.4s, v<odd>.4s
    and v18.16b, v<even>.16b, v<digit_mask>.16b
    umull v<even>.2d, v<paired_left3>.2s, v24.2s
    umlal2 v<even>.2d, v<paired_left2>.4s, v24.4s
    umlal v<even>.2d, v<paired_left2>.2s, v25.2s
    umlal2 v<even>.2d, v<paired_left1>.4s, v25.4s
    umlal v<even>.2d, v<paired_left1>.2s, v26.2s
    umlal2 v<even>.2d, v<paired_left0>.4s, v26.4s
    umlal v<even>.2d, v<paired_left0>.2s, v27.2s
    usra v<even>.2d, v<odd>.2d, #30
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull2 v<odd>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umlal2 v<odd>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umlal2 v<odd>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<odd>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<odd>.2d, v<even>.2d, #30
    uzp1 v<even>.4s, v<even>.4s, v<odd>.4s
    and v19.16b, v<even>.16b, v<digit_mask>.16b
    umull v<even>.2d, v<paired_left4>.2s, v24.2s
    umlal2 v<even>.2d, v<paired_left3>.4s, v24.4s
    umlal v<even>.2d, v<paired_left3>.2s, v25.2s
    umlal2 v<even>.2d, v<paired_left2>.4s, v25.4s
    umlal v<even>.2d, v<paired_left2>.2s, v26.2s
    umlal2 v<even>.2d, v<paired_left1>.4s, v26.4s
    umlal v<even>.2d, v<paired_left1>.2s, v27.2s
    umlal2 v<even>.2d, v<paired_left0>.4s, v27.4s
    umlal v<even>.2d, v<paired_left0>.2s, v28.2s
    usra v<even>.2d, v<odd>.2d, #30
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull2 v<odd>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umlal2 v<odd>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umlal2 v<odd>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<odd>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    umlal2 v<odd>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<odd>.2d, v<even>.2d, #30
    uzp1 v<even>.4s, v<even>.4s, v<odd>.4s
    and v20.16b, v<even>.16b, v<digit_mask>.16b
    umull v<even>.2d, v<paired_left5>.2s, v24.2s
    umlal2 v<even>.2d, v<paired_left4>.4s, v24.4s
    umlal v<even>.2d, v<paired_left4>.2s, v25.2s
    umlal2 v<even>.2d, v<paired_left3>.4s, v25.4s
    umlal v<even>.2d, v<paired_left3>.2s, v26.2s
    umlal2 v<even>.2d, v<paired_left2>.4s, v26.4s
    umlal v<even>.2d, v<paired_left2>.2s, v27.2s
    umlal2 v<even>.2d, v<paired_left1>.4s, v27.4s
    umlal v<even>.2d, v<paired_left1>.2s, v28.2s
    umlal2 v<even>.2d, v<paired_left0>.4s, v28.4s
    umlal v<even>.2d, v<paired_left0>.2s, v29.2s
    usra v<even>.2d, v<odd>.2d, #30
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull2 v<odd>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umlal2 v<odd>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umlal2 v<odd>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<odd>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    umlal2 v<odd>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umlal2 v<odd>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<odd>.2d, v<even>.2d, #30
    uzp1 v<even>.4s, v<even>.4s, v<odd>.4s
    and v21.16b, v<even>.16b, v<digit_mask>.16b
    umull v<even>.2d, v<paired_left6>.2s, v24.2s
    umlal2 v<even>.2d, v<paired_left5>.4s, v24.4s
    umlal v<even>.2d, v<paired_left5>.2s, v25.2s
    umlal2 v<even>.2d, v<paired_left4>.4s, v25.4s
    umlal v<even>.2d, v<paired_left4>.2s, v26.2s
    umlal2 v<even>.2d, v<paired_left3>.4s, v26.4s
    umlal v<even>.2d, v<paired_left3>.2s, v27.2s
    umlal2 v<even>.2d, v<paired_left2>.4s, v27.4s
    umlal v<even>.2d, v<paired_left2>.2s, v28.2s
    umlal2 v<even>.2d, v<paired_left1>.4s, v28.4s
    umlal v<even>.2d, v<paired_left1>.2s, v29.2s
    umlal2 v<even>.2d, v<paired_left0>.4s, v29.4s
    umlal v<even>.2d, v<paired_left0>.2s, v30.2s
    usra v<even>.2d, v<odd>.2d, #30
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull2 v<odd>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umlal2 v<odd>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umlal2 v<odd>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<odd>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    umlal2 v<odd>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umlal2 v<odd>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umlal2 v<odd>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<odd>.2d, v<even>.2d, #30
    uzp1 v<even>.4s, v<even>.4s, v<odd>.4s
    and v22.16b, v<even>.16b, v<digit_mask>.16b
    umull v<even>.2d, v<paired_left7>.2s, v24.2s
    umlal2 v<even>.2d, v<paired_left6>.4s, v24.4s
    umlal v<even>.2d, v<paired_left6>.2s, v25.2s
    umlal2 v<even>.2d, v<paired_left5>.4s, v25.4s
    umlal v<even>.2d, v<paired_left5>.2s, v26.2s
    umlal2 v<even>.2d, v<paired_left4>.4s, v26.4s
    umlal v<even>.2d, v<paired_left4>.2s, v27.2s
    umlal2 v<even>.2d, v<paired_left3>.4s, v27.4s
    umlal v<even>.2d, v<paired_left3>.2s, v28.2s
    umlal2 v<even>.2d, v<paired_left2>.4s, v28.4s
    umlal v<even>.2d, v<paired_left2>.2s, v29.2s
    umlal2 v<even>.2d, v<paired_left1>.4s, v29.4s
    umlal v<even>.2d, v<paired_left1>.2s, v30.2s
    umlal2 v<even>.2d, v<paired_left0>.4s, v30.4s
    umlal v<even>.2d, v<paired_left0>.2s, v31.2s
    usra v<even>.2d, v<odd>.2d, #30
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull2 v<odd>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umlal2 v<odd>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umlal2 v<odd>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<odd>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    umlal2 v<odd>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umlal2 v<odd>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umlal2 v<odd>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umlal2 v<odd>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<odd>.2d, v<even>.2d, #30
    uzp1 v<even>.4s, v<even>.4s, v<odd>.4s
    and v23.16b, v<even>.16b, v<digit_mask>.16b
    fmov d<shared_bits>, x<common0_0>
    ins v<shared_bits>.d[1], x<common0_1>
    umull v<even>.2d, v<paired_left8>.2s, v24.2s
    umlal2 v<even>.2d, v<paired_left7>.4s, v24.4s
    umlal v<even>.2d, v<paired_left7>.2s, v25.2s
    umlal2 v<even>.2d, v<paired_left6>.4s, v25.4s
    umlal v<even>.2d, v<paired_left6>.2s, v26.2s
    umlal2 v<even>.2d, v<paired_left5>.4s, v26.4s
    umlal v<even>.2d, v<paired_left5>.2s, v27.2s
    umlal2 v<even>.2d, v<paired_left4>.4s, v27.4s
    umlal v<even>.2d, v<paired_left4>.2s, v28.2s
    umlal2 v<even>.2d, v<paired_left3>.4s, v28.4s
    umlal v<even>.2d, v<paired_left3>.2s, v29.2s
    umlal2 v<even>.2d, v<paired_left2>.4s, v29.4s
    umlal v<even>.2d, v<paired_left2>.2s, v30.2s
    umlal2 v<even>.2d, v<paired_left1>.4s, v30.4s
    umlal v<even>.2d, v<paired_left1>.2s, v31.2s
    umlal2 v<even>.2d, v<paired_left0>.4s, v31.4s
    umlal v<even>.2d, v<paired_left0>.2s, v<paired_right_top>.2s
    mov x<scale>, #0x1b00000
    dup v<scale>.4s, w<scale>
    umlal v<even>.2d, v16.2s, v<scale>.2s
    usra v<even>.2d, v<odd>.2d, #30
    shl v<low_digit>.2d, v<shared_bits>.2d, #34
    ushr v<low_digit>.2d, v<low_digit>.2d, #34
    add v<even>.2d, v<even>.2d, v<low_digit>.2d
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull v<odd>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umlal2 v<odd>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umlal2 v<odd>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<odd>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    umlal2 v<odd>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umlal2 v<odd>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umlal2 v<odd>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umlal2 v<odd>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<odd>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal2 v<odd>.2d, v16.4s, v<scale>.4s
    usra v<odd>.2d, v<shared_bits>.2d, #30
    usra v<odd>.2d, v<even>.2d, #30
    sli v<even>.2d, v<odd>.2d, #30
    uzp1 v24.4s, v<even>.4s, v<even>.4s
    ushr v16.2d, v<even>.2d, #32
    fmov d<shared_bits>, x<common1_0>
    ins v<shared_bits>.d[1], x<common1_1>
    umull v<even>.2d, v<paired_left8>.2s, v25.2s
    umlal2 v<even>.2d, v<paired_left7>.4s, v25.4s
    umlal v<even>.2d, v<paired_left7>.2s, v26.2s
    umlal2 v<even>.2d, v<paired_left6>.4s, v26.4s
    umlal v<even>.2d, v<paired_left6>.2s, v27.2s
    umlal2 v<even>.2d, v<paired_left5>.4s, v27.4s
    umlal v<even>.2d, v<paired_left5>.2s, v28.2s
    umlal2 v<even>.2d, v<paired_left4>.4s, v28.4s
    umlal v<even>.2d, v<paired_left4>.2s, v29.2s
    umlal2 v<even>.2d, v<paired_left3>.4s, v29.4s
    umlal v<even>.2d, v<paired_left3>.2s, v30.2s
    umlal2 v<even>.2d, v<paired_left2>.4s, v30.4s
    umlal v<even>.2d, v<paired_left2>.2s, v31.2s
    umlal2 v<even>.2d, v<paired_left1>.4s, v31.4s
    umlal v<even>.2d, v<paired_left1>.2s, v<paired_right_top>.2s
    umlal v<even>.2d, v17.2s, v<scale>.2s
    usra v<even>.2d, v<odd>.2d, #30
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umull v<odd>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umlal2 v<odd>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<odd>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    umlal2 v<odd>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umlal2 v<odd>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umlal2 v<odd>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umlal2 v<odd>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<odd>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal2 v<odd>.2d, v17.4s, v<scale>.4s
    usra v<odd>.2d, v<even>.2d, #30
    sli v<even>.2d, v<odd>.2d, #30
    sli v16.2d, v<even>.2d, #28
    ushr v17.2d, v<even>.2d, #36
    fmov d<shared_bits>, x<common2_0>
    ins v<shared_bits>.d[1], x<common2_1>
    umull v<even>.2d, v<paired_left8>.2s, v26.2s
    umlal2 v<even>.2d, v<paired_left7>.4s, v26.4s
    umlal v<even>.2d, v<paired_left7>.2s, v27.2s
    umlal2 v<even>.2d, v<paired_left6>.4s, v27.4s
    umlal v<even>.2d, v<paired_left6>.2s, v28.2s
    umlal2 v<even>.2d, v<paired_left5>.4s, v28.4s
    umlal v<even>.2d, v<paired_left5>.2s, v29.2s
    umlal2 v<even>.2d, v<paired_left4>.4s, v29.4s
    umlal v<even>.2d, v<paired_left4>.2s, v30.2s
    umlal2 v<even>.2d, v<paired_left3>.4s, v30.4s
    umlal v<even>.2d, v<paired_left3>.2s, v31.2s
    umlal2 v<even>.2d, v<paired_left2>.4s, v31.4s
    umlal v<even>.2d, v<paired_left2>.2s, v<paired_right_top>.2s
    umlal v<even>.2d, v18.2s, v<scale>.2s
    usra v<even>.2d, v<odd>.2d, #30
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umull v<odd>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<odd>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    umlal2 v<odd>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umlal2 v<odd>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umlal2 v<odd>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umlal2 v<odd>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<odd>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal2 v<odd>.2d, v18.4s, v<scale>.4s
    usra v<odd>.2d, v<even>.2d, #30
    sli v<even>.2d, v<odd>.2d, #30
    sli v17.2d, v<even>.2d, #24
    ushr v18.2d, v<even>.2d, #40
    fmov d<shared_bits>, x<common3_0>
    ins v<shared_bits>.d[1], x<common3_1>
    umull v<even>.2d, v<paired_left8>.2s, v27.2s
    umlal2 v<even>.2d, v<paired_left7>.4s, v27.4s
    umlal v<even>.2d, v<paired_left7>.2s, v28.2s
    umlal2 v<even>.2d, v<paired_left6>.4s, v28.4s
    umlal v<even>.2d, v<paired_left6>.2s, v29.2s
    umlal2 v<even>.2d, v<paired_left5>.4s, v29.4s
    umlal v<even>.2d, v<paired_left5>.2s, v30.2s
    umlal2 v<even>.2d, v<paired_left4>.4s, v30.4s
    umlal v<even>.2d, v<paired_left4>.2s, v31.2s
    umlal2 v<even>.2d, v<paired_left3>.4s, v31.4s
    umlal v<even>.2d, v<paired_left3>.2s, v<paired_right_top>.2s
    umlal v<even>.2d, v19.2s, v<scale>.2s
    usra v<even>.2d, v<odd>.2d, #30
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umull v<odd>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    umlal2 v<odd>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umlal2 v<odd>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umlal2 v<odd>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umlal2 v<odd>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<odd>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal2 v<odd>.2d, v19.4s, v<scale>.4s
    usra v<odd>.2d, v<even>.2d, #30
    sli v<even>.2d, v<odd>.2d, #30
    sli v18.2d, v<even>.2d, #20
    ushr v19.2d, v<even>.2d, #44
    fmov d<shared_bits>, x<common4_0>
    ins v<shared_bits>.d[1], x<common4_1>
    umull v<even>.2d, v<paired_left8>.2s, v28.2s
    umlal2 v<even>.2d, v<paired_left7>.4s, v28.4s
    umlal v<even>.2d, v<paired_left7>.2s, v29.2s
    umlal2 v<even>.2d, v<paired_left6>.4s, v29.4s
    umlal v<even>.2d, v<paired_left6>.2s, v30.2s
    umlal2 v<even>.2d, v<paired_left5>.4s, v30.4s
    umlal v<even>.2d, v<paired_left5>.2s, v31.2s
    umlal2 v<even>.2d, v<paired_left4>.4s, v31.4s
    umlal v<even>.2d, v<paired_left4>.2s, v<paired_right_top>.2s
    umlal v<even>.2d, v20.2s, v<scale>.2s
    usra v<even>.2d, v<odd>.2d, #30
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    umull v<odd>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umlal2 v<odd>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umlal2 v<odd>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umlal2 v<odd>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<odd>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal2 v<odd>.2d, v20.4s, v<scale>.4s
    usra v<odd>.2d, v<even>.2d, #30
    sli v<even>.2d, v<odd>.2d, #30
    sli v19.2d, v<even>.2d, #16
    ushr v20.2d, v<even>.2d, #48
    fmov d<shared_bits>, x<common5_0>
    ins v<shared_bits>.d[1], x<common5_1>
    umull v<even>.2d, v<paired_left8>.2s, v29.2s
    umlal2 v<even>.2d, v<paired_left7>.4s, v29.4s
    umlal v<even>.2d, v<paired_left7>.2s, v30.2s
    umlal2 v<even>.2d, v<paired_left6>.4s, v30.4s
    umlal v<even>.2d, v<paired_left6>.2s, v31.2s
    umlal2 v<even>.2d, v<paired_left5>.4s, v31.4s
    umlal v<even>.2d, v<paired_left5>.2s, v<paired_right_top>.2s
    umlal v<even>.2d, v21.2s, v<scale>.2s
    usra v<even>.2d, v<odd>.2d, #30
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umull v<odd>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umlal2 v<odd>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umlal2 v<odd>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<odd>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal2 v<odd>.2d, v21.4s, v<scale>.4s
    usra v<odd>.2d, v<even>.2d, #30
    sli v<even>.2d, v<odd>.2d, #30
    sli v20.2d, v<even>.2d, #12
    ushr v21.2d, v<even>.2d, #52
    fmov d<shared_bits>, x<common6_0>
    ins v<shared_bits>.d[1], x<common6_1>
    umull v<even>.2d, v<paired_left8>.2s, v30.2s
    umlal2 v<even>.2d, v<paired_left7>.4s, v30.4s
    umlal v<even>.2d, v<paired_left7>.2s, v31.2s
    umlal2 v<even>.2d, v<paired_left6>.4s, v31.4s
    umlal v<even>.2d, v<paired_left6>.2s, v<paired_right_top>.2s
    umlal v<even>.2d, v22.2s, v<scale>.2s
    usra v<even>.2d, v<odd>.2d, #30
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umull v<odd>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umlal2 v<odd>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<odd>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal2 v<odd>.2d, v22.4s, v<scale>.4s
    usra v<odd>.2d, v<even>.2d, #30
    sli v<even>.2d, v<odd>.2d, #30
    sli v21.2d, v<even>.2d, #8
    ushr v22.2d, v<even>.2d, #56
    fmov d<shared_bits>, x<common7_0>
    ins v<shared_bits>.d[1], x<common7_1>
    umull v<even>.2d, v<paired_left8>.2s, v31.2s
    umlal2 v<even>.2d, v<paired_left7>.4s, v31.4s
    umlal v<even>.2d, v<paired_left7>.2s, v<paired_right_top>.2s
    umlal v<even>.2d, v23.2s, v<scale>.2s
    usra v<even>.2d, v<odd>.2d, #30
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umull v<odd>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<odd>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal2 v<odd>.2d, v23.4s, v<scale>.4s
    usra v<odd>.2d, v<even>.2d, #30
    sli v<even>.2d, v<odd>.2d, #30
    sli v22.2d, v<even>.2d, #4
    fmov d<shared_bits>, x<common8_0>
    ins v<shared_bits>.d[1], x<common8_1>
    umull v<even>.2d, v<paired_left8>.2s, v<paired_right_top>.2s
    usra v<even>.2d, v<odd>.2d, #30
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    orr v23.16b, v<even>.16b, v<even>.16b
    movi v<factor27>.4s, #27
    umull v<rotated>.2d, v24.2s, v<factor27>.2s
    shl v<rotated>.2d, v<rotated>.2d, #20
    add v23.2d, v23.2d, v<rotated>.2d
    mov x<threshold>, #0x1b0000000000000
    dup v<threshold>.2d, x<threshold>
    cmhi v<borrow>.2d, v<threshold>.2d, v23.2d
    and v<uncorrected>.16b, v<borrow>.16b, v<threshold>.16b
    sub v23.2d, v23.2d, v<threshold>.2d
    add v23.2d, v23.2d, v<uncorrected>.2d
    ushr v<borrow_bit>.2d, v<borrow>.2d, #63
    orr v<low_pair>.16b, v16.16b, v17.16b
    orr v<upper_pair>.16b, v18.16b, v19.16b
    orr v<prefix>.16b, v<low_pair>.16b, v<upper_pair>.16b
    cmhi v<upper_borrow>.2d, v<borrow_bit>.2d, v<prefix>.2d
    add v<limb0>.2d, v16.2d, v<borrow>.2d
    cmhi v<borrow>.2d, v<limb0>.2d, v16.2d
    add v<limb1>.2d, v17.2d, v<borrow>.2d
    cmhi v<borrow>.2d, v<limb1>.2d, v17.2d
    zip1 v<out0>.2d, v<limb0>.2d, v<limb1>.2d
    orr v24.16b, v<out0>.16b, v<out0>.16b
    zip2 v<out1>.2d, v<limb0>.2d, v<limb1>.2d
    orr v28.16b, v<out1>.16b, v<out1>.16b
    add v<limb0>.2d, v18.2d, v<borrow>.2d
    cmhi v<borrow>.2d, v<limb0>.2d, v18.2d
    add v<limb1>.2d, v19.2d, v<borrow>.2d
    zip1 v<out0>.2d, v<limb0>.2d, v<limb1>.2d
    orr v25.16b, v<out0>.16b, v<out0>.16b
    zip2 v<out1>.2d, v<limb0>.2d, v<limb1>.2d
    orr v29.16b, v<out1>.16b, v<out1>.16b
    add v<limb0>.2d, v20.2d, v<upper_borrow>.2d
    cmhi v<upper_borrow>.2d, v<limb0>.2d, v20.2d
    add v<limb1>.2d, v21.2d, v<upper_borrow>.2d
    cmhi v<upper_borrow>.2d, v<limb1>.2d, v21.2d
    zip1 v<out0>.2d, v<limb0>.2d, v<limb1>.2d
    orr v26.16b, v<out0>.16b, v<out0>.16b
    zip2 v<out1>.2d, v<limb0>.2d, v<limb1>.2d
    orr v30.16b, v<out1>.16b, v<out1>.16b
    add v<limb0>.2d, v22.2d, v<upper_borrow>.2d
    cmhi v<upper_borrow>.2d, v<limb0>.2d, v22.2d
    add v<limb1>.2d, v23.2d, v<upper_borrow>.2d
    zip1 v<out0>.2d, v<limb0>.2d, v<limb1>.2d
    orr v27.16b, v<out0>.16b, v<out0>.16b
    zip2 v<out1>.2d, v<limb0>.2d, v<limb1>.2d
    orr v31.16b, v<out1>.16b, v<out1>.16b
    fmov d16, x<common0_0>
    ins v16.d[1], x<common0_1>
    fmov d17, x<common1_0>
    ins v17.d[1], x<common1_1>
    fmov d18, x<common2_0>
    ins v18.d[1], x<common2_1>
    fmov d19, x<common3_0>
    ins v19.d[1], x<common3_1>
    fmov d20, x<common4_0>
    ins v20.d[1], x<common4_1>
    fmov d21, x<common5_0>
    ins v21.d[1], x<common5_1>
    fmov d22, x<common6_0>
    ins v22.d[1], x<common6_1>
    fmov d23, x<common7_0>
    ins v23.d[1], x<common7_1>
    fmov d15, x<common8_0>
    ins v15.d[1], x<common8_1>
slothy_zone1_end:

slothy_zone2_begin:
    ldp x<slot_a0>, x<slot_a1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<slot_a2>, x<slot_a3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<slot_a4>, x<slot_a5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<slot_a6>, x<slot_a7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<slot_a_imag0>, x<slot_a_imag1>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<slot_a_imag2>, x<slot_a_imag3>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<slot_a_imag4>, x<slot_a_imag5>, [x1, #96] // @slothy:reads=[field_buffers]
    ldp x<slot_a_imag6>, x<slot_a_imag7>, [x1, #112] // @slothy:reads=[field_buffers]
    adds x<slot_a0>, x<slot_a0>, x<slot_a_imag0>
    adcs x<slot_a1>, x<slot_a1>, x<slot_a_imag1>
    adcs x<slot_a2>, x<slot_a2>, x<slot_a_imag2>
    adcs x<slot_a3>, x<slot_a3>, x<slot_a_imag3>
    adcs x<slot_a4>, x<slot_a4>, x<slot_a_imag4>
    adcs x<slot_a5>, x<slot_a5>, x<slot_a_imag5>
    adcs x<slot_a6>, x<slot_a6>, x<slot_a_imag6>
    adc x<slot_a7>, x<slot_a7>, x<slot_a_imag7>
    fmov d<first_factor0>, x<slot_a0>
    ins v<first_factor0>.d[1], x<slot_a1>
    fmov d<first_factor1>, x<slot_a2>
    ins v<first_factor1>.d[1], x<slot_a3>
    fmov d<first_factor2>, x<slot_a4>
    ins v<first_factor2>.d[1], x<slot_a5>
    fmov d<first_factor3>, x<slot_a6>
    ins v<first_factor3>.d[1], x<slot_a7>
    ldp x<slot_b0>, x<slot_b1>, [x1, #128] // @slothy:reads=[field_buffers]
    ldp x<slot_b2>, x<slot_b3>, [x1, #144] // @slothy:reads=[field_buffers]
    ldp x<slot_b4>, x<slot_b5>, [x1, #160] // @slothy:reads=[field_buffers]
    ldp x<slot_b6>, x<slot_b7>, [x1, #176] // @slothy:reads=[field_buffers]
    ldp x<slot_b_imag0>, x<slot_b_imag1>, [x1, #192] // @slothy:reads=[field_buffers]
    ldp x<slot_b_imag2>, x<slot_b_imag3>, [x1, #208] // @slothy:reads=[field_buffers]
    ldp x<slot_b_imag4>, x<slot_b_imag5>, [x1, #224] // @slothy:reads=[field_buffers]
    ldp x<slot_b_imag6>, x<slot_b_imag7>, [x1, #240] // @slothy:reads=[field_buffers]
    adds x<slot_b0>, x<slot_b0>, x<slot_b_imag0>
    adcs x<slot_b1>, x<slot_b1>, x<slot_b_imag1>
    adcs x<slot_b2>, x<slot_b2>, x<slot_b_imag2>
    adcs x<slot_b3>, x<slot_b3>, x<slot_b_imag3>
    adcs x<slot_b4>, x<slot_b4>, x<slot_b_imag4>
    adcs x<slot_b5>, x<slot_b5>, x<slot_b_imag5>
    adcs x<slot_b6>, x<slot_b6>, x<slot_b_imag6>
    adc x<slot_b7>, x<slot_b7>, x<slot_b_imag7>
    umov x<slot_a0>, v<first_factor0>.d[0]
    umov x<slot_a1>, v<first_factor0>.d[1]
    umov x<slot_a2>, v<first_factor1>.d[0]
    umov x<slot_a3>, v<first_factor1>.d[1]
    umov x<slot_a4>, v<first_factor2>.d[0]
    umov x<slot_a5>, v<first_factor2>.d[1]
    umov x<slot_a6>, v<first_factor3>.d[0]
    umov x<slot_a7>, v<first_factor3>.d[1]
    ubfx x<first_digit>, x<slot_a0>, #0, #30
    ubfx x<second_digit>, x<slot_b0>, #0, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d<paired_left0>, x<digit_pair>
    ubfx x<first_digit>, x<slot_a0>, #30, #30
    ubfx x<second_digit>, x<slot_b0>, #30, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v<paired_left0>.d[1], x<digit_pair>
    extr x<first_digit>, x<slot_a1>, x<slot_a0>, #60
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<slot_b1>, x<slot_b0>, #60
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d<paired_left1>, x<digit_pair>
    ubfx x<first_digit>, x<slot_a1>, #26, #30
    ubfx x<second_digit>, x<slot_b1>, #26, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v<paired_left1>.d[1], x<digit_pair>
    extr x<first_digit>, x<slot_a2>, x<slot_a1>, #56
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<slot_b2>, x<slot_b1>, #56
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d<paired_left2>, x<digit_pair>
    ubfx x<first_digit>, x<slot_a2>, #22, #30
    ubfx x<second_digit>, x<slot_b2>, #22, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v<paired_left2>.d[1], x<digit_pair>
    extr x<first_digit>, x<slot_a3>, x<slot_a2>, #52
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<slot_b3>, x<slot_b2>, #52
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d<paired_left3>, x<digit_pair>
    ubfx x<first_digit>, x<slot_a3>, #18, #30
    ubfx x<second_digit>, x<slot_b3>, #18, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v<paired_left3>.d[1], x<digit_pair>
    extr x<first_digit>, x<slot_a4>, x<slot_a3>, #48
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<slot_b4>, x<slot_b3>, #48
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d<paired_left4>, x<digit_pair>
    ubfx x<first_digit>, x<slot_a4>, #14, #30
    ubfx x<second_digit>, x<slot_b4>, #14, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v<paired_left4>.d[1], x<digit_pair>
    extr x<first_digit>, x<slot_a5>, x<slot_a4>, #44
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<slot_b5>, x<slot_b4>, #44
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d<paired_left5>, x<digit_pair>
    ubfx x<first_digit>, x<slot_a5>, #10, #30
    ubfx x<second_digit>, x<slot_b5>, #10, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v<paired_left5>.d[1], x<digit_pair>
    extr x<first_digit>, x<slot_a6>, x<slot_a5>, #40
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<slot_b6>, x<slot_b5>, #40
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d<paired_left6>, x<digit_pair>
    ubfx x<first_digit>, x<slot_a6>, #6, #30
    ubfx x<second_digit>, x<slot_b6>, #6, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v<paired_left6>.d[1], x<digit_pair>
    extr x<first_digit>, x<slot_a7>, x<slot_a6>, #36
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<slot_b7>, x<slot_b6>, #36
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d<paired_left7>, x<digit_pair>
    ubfx x<first_digit>, x<slot_a7>, #2, #30
    ubfx x<second_digit>, x<slot_b7>, #2, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v<paired_left7>.d[1], x<digit_pair>
    ubfx x<first_digit>, x<slot_a7>, #32, #27
    ubfx x<second_digit>, x<slot_b7>, #32, #27
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    dup v<paired_left8>.2d, x<digit_pair>
    str q24, [x0, #0] // @slothy:writes=[field_buffers]
    str q25, [x0, #16] // @slothy:writes=[field_buffers]
    str q26, [x0, #32] // @slothy:writes=[field_buffers]
    str q27, [x0, #48] // @slothy:writes=[field_buffers]
    str q28, [x0, #128] // @slothy:writes=[field_buffers]
    str q29, [x0, #144] // @slothy:writes=[field_buffers]
    str q30, [x0, #160] // @slothy:writes=[field_buffers]
    str q31, [x0, #176] // @slothy:writes=[field_buffers]
    ldp x<slot_a0>, x<slot_a1>, [x2, #64] // @slothy:reads=[field_buffers]
    ldp x<slot_a2>, x<slot_a3>, [x2, #80] // @slothy:reads=[field_buffers]
    ldp x<slot_a4>, x<slot_a5>, [x2, #96] // @slothy:reads=[field_buffers]
    ldp x<slot_a6>, x<slot_a7>, [x2, #112] // @slothy:reads=[field_buffers]
    ldp x<slot_b0>, x<slot_b1>, [x2, #192] // @slothy:reads=[field_buffers]
    ldp x<slot_b2>, x<slot_b3>, [x2, #208] // @slothy:reads=[field_buffers]
    ldp x<slot_b4>, x<slot_b5>, [x2, #224] // @slothy:reads=[field_buffers]
    ldp x<slot_b6>, x<slot_b7>, [x2, #240] // @slothy:reads=[field_buffers]
    ubfx x<first_digit>, x<slot_a0>, #0, #30
    ubfx x<second_digit>, x<slot_b0>, #0, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d24, x<digit_pair>
    ubfx x<first_digit>, x<slot_a0>, #30, #30
    ubfx x<second_digit>, x<slot_b0>, #30, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v24.d[1], x<digit_pair>
    extr x<first_digit>, x<slot_a1>, x<slot_a0>, #60
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<slot_b1>, x<slot_b0>, #60
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d25, x<digit_pair>
    ubfx x<first_digit>, x<slot_a1>, #26, #30
    ubfx x<second_digit>, x<slot_b1>, #26, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v25.d[1], x<digit_pair>
    extr x<first_digit>, x<slot_a2>, x<slot_a1>, #56
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<slot_b2>, x<slot_b1>, #56
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d26, x<digit_pair>
    ubfx x<first_digit>, x<slot_a2>, #22, #30
    ubfx x<second_digit>, x<slot_b2>, #22, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v26.d[1], x<digit_pair>
    extr x<first_digit>, x<slot_a3>, x<slot_a2>, #52
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<slot_b3>, x<slot_b2>, #52
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d27, x<digit_pair>
    ubfx x<first_digit>, x<slot_a3>, #18, #30
    ubfx x<second_digit>, x<slot_b3>, #18, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v27.d[1], x<digit_pair>
    extr x<first_digit>, x<slot_a4>, x<slot_a3>, #48
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<slot_b4>, x<slot_b3>, #48
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d28, x<digit_pair>
    ubfx x<first_digit>, x<slot_a4>, #14, #30
    ubfx x<second_digit>, x<slot_b4>, #14, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v28.d[1], x<digit_pair>
    extr x<first_digit>, x<slot_a5>, x<slot_a4>, #44
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<slot_b5>, x<slot_b4>, #44
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d29, x<digit_pair>
    ubfx x<first_digit>, x<slot_a5>, #10, #30
    ubfx x<second_digit>, x<slot_b5>, #10, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v29.d[1], x<digit_pair>
    extr x<first_digit>, x<slot_a6>, x<slot_a5>, #40
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<slot_b6>, x<slot_b5>, #40
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d30, x<digit_pair>
    ubfx x<first_digit>, x<slot_a6>, #6, #30
    ubfx x<second_digit>, x<slot_b6>, #6, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v30.d[1], x<digit_pair>
    extr x<first_digit>, x<slot_a7>, x<slot_a6>, #36
    and x<first_digit>, x<first_digit>, #0x3fffffff
    extr x<second_digit>, x<slot_b7>, x<slot_b6>, #36
    and x<second_digit>, x<second_digit>, #0x3fffffff
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    fmov d31, x<digit_pair>
    ubfx x<first_digit>, x<slot_a7>, #2, #30
    ubfx x<second_digit>, x<slot_b7>, #2, #30
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    ins v31.d[1], x<digit_pair>
    ubfx x<first_digit>, x<slot_a7>, #32, #26
    ubfx x<second_digit>, x<slot_b7>, #32, #26
    orr x<digit_pair>, x<first_digit>, x<second_digit>, lsl #32
    dup v<paired_right_top>.2d, x<digit_pair>
    umov x<common0_0>, v16.d[0]
    umov x<common0_1>, v16.d[1]
    umov x<common1_0>, v17.d[0]
    umov x<common1_1>, v17.d[1]
    umov x<common2_0>, v18.d[0]
    umov x<common2_1>, v18.d[1]
    umov x<common3_0>, v19.d[0]
    umov x<common3_1>, v19.d[1]
    umov x<common4_0>, v20.d[0]
    umov x<common4_1>, v20.d[1]
    umov x<common5_0>, v21.d[0]
    umov x<common5_1>, v21.d[1]
    umov x<common6_0>, v22.d[0]
    umov x<common6_1>, v22.d[1]
    umov x<common7_0>, v23.d[0]
    umov x<common7_1>, v23.d[1]
    umov x<common8_0>, v15.d[0]
    umov x<common8_1>, v15.d[1]
    movi v<digit_mask>.16b, #255
    ushr v<digit_mask>.4s, v<digit_mask>.4s, #2
    umull v<even>.2d, v<paired_left0>.2s, v24.2s
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull2 v<odd>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<odd>.2d, v<even>.2d, #30
    uzp1 v<even>.4s, v<even>.4s, v<odd>.4s
    and v16.16b, v<even>.16b, v<digit_mask>.16b
    umull v<even>.2d, v<paired_left1>.2s, v24.2s
    umlal2 v<even>.2d, v<paired_left0>.4s, v24.4s
    umlal v<even>.2d, v<paired_left0>.2s, v25.2s
    usra v<even>.2d, v<odd>.2d, #30
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull2 v<odd>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umlal2 v<odd>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<odd>.2d, v<even>.2d, #30
    uzp1 v<even>.4s, v<even>.4s, v<odd>.4s
    and v17.16b, v<even>.16b, v<digit_mask>.16b
    umull v<even>.2d, v<paired_left2>.2s, v24.2s
    umlal2 v<even>.2d, v<paired_left1>.4s, v24.4s
    umlal v<even>.2d, v<paired_left1>.2s, v25.2s
    umlal2 v<even>.2d, v<paired_left0>.4s, v25.4s
    umlal v<even>.2d, v<paired_left0>.2s, v26.2s
    usra v<even>.2d, v<odd>.2d, #30
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull2 v<odd>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umlal2 v<odd>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umlal2 v<odd>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<odd>.2d, v<even>.2d, #30
    uzp1 v<even>.4s, v<even>.4s, v<odd>.4s
    and v18.16b, v<even>.16b, v<digit_mask>.16b
    umull v<even>.2d, v<paired_left3>.2s, v24.2s
    umlal2 v<even>.2d, v<paired_left2>.4s, v24.4s
    umlal v<even>.2d, v<paired_left2>.2s, v25.2s
    umlal2 v<even>.2d, v<paired_left1>.4s, v25.4s
    umlal v<even>.2d, v<paired_left1>.2s, v26.2s
    umlal2 v<even>.2d, v<paired_left0>.4s, v26.4s
    umlal v<even>.2d, v<paired_left0>.2s, v27.2s
    usra v<even>.2d, v<odd>.2d, #30
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull2 v<odd>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umlal2 v<odd>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umlal2 v<odd>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<odd>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<odd>.2d, v<even>.2d, #30
    uzp1 v<even>.4s, v<even>.4s, v<odd>.4s
    and v19.16b, v<even>.16b, v<digit_mask>.16b
    umull v<even>.2d, v<paired_left4>.2s, v24.2s
    umlal2 v<even>.2d, v<paired_left3>.4s, v24.4s
    umlal v<even>.2d, v<paired_left3>.2s, v25.2s
    umlal2 v<even>.2d, v<paired_left2>.4s, v25.4s
    umlal v<even>.2d, v<paired_left2>.2s, v26.2s
    umlal2 v<even>.2d, v<paired_left1>.4s, v26.4s
    umlal v<even>.2d, v<paired_left1>.2s, v27.2s
    umlal2 v<even>.2d, v<paired_left0>.4s, v27.4s
    umlal v<even>.2d, v<paired_left0>.2s, v28.2s
    usra v<even>.2d, v<odd>.2d, #30
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull2 v<odd>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umlal2 v<odd>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umlal2 v<odd>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<odd>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    umlal2 v<odd>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<odd>.2d, v<even>.2d, #30
    uzp1 v<even>.4s, v<even>.4s, v<odd>.4s
    and v20.16b, v<even>.16b, v<digit_mask>.16b
    umull v<even>.2d, v<paired_left5>.2s, v24.2s
    umlal2 v<even>.2d, v<paired_left4>.4s, v24.4s
    umlal v<even>.2d, v<paired_left4>.2s, v25.2s
    umlal2 v<even>.2d, v<paired_left3>.4s, v25.4s
    umlal v<even>.2d, v<paired_left3>.2s, v26.2s
    umlal2 v<even>.2d, v<paired_left2>.4s, v26.4s
    umlal v<even>.2d, v<paired_left2>.2s, v27.2s
    umlal2 v<even>.2d, v<paired_left1>.4s, v27.4s
    umlal v<even>.2d, v<paired_left1>.2s, v28.2s
    umlal2 v<even>.2d, v<paired_left0>.4s, v28.4s
    umlal v<even>.2d, v<paired_left0>.2s, v29.2s
    usra v<even>.2d, v<odd>.2d, #30
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull2 v<odd>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umlal2 v<odd>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umlal2 v<odd>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<odd>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    umlal2 v<odd>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umlal2 v<odd>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<odd>.2d, v<even>.2d, #30
    uzp1 v<even>.4s, v<even>.4s, v<odd>.4s
    and v21.16b, v<even>.16b, v<digit_mask>.16b
    umull v<even>.2d, v<paired_left6>.2s, v24.2s
    umlal2 v<even>.2d, v<paired_left5>.4s, v24.4s
    umlal v<even>.2d, v<paired_left5>.2s, v25.2s
    umlal2 v<even>.2d, v<paired_left4>.4s, v25.4s
    umlal v<even>.2d, v<paired_left4>.2s, v26.2s
    umlal2 v<even>.2d, v<paired_left3>.4s, v26.4s
    umlal v<even>.2d, v<paired_left3>.2s, v27.2s
    umlal2 v<even>.2d, v<paired_left2>.4s, v27.4s
    umlal v<even>.2d, v<paired_left2>.2s, v28.2s
    umlal2 v<even>.2d, v<paired_left1>.4s, v28.4s
    umlal v<even>.2d, v<paired_left1>.2s, v29.2s
    umlal2 v<even>.2d, v<paired_left0>.4s, v29.4s
    umlal v<even>.2d, v<paired_left0>.2s, v30.2s
    usra v<even>.2d, v<odd>.2d, #30
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull2 v<odd>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umlal2 v<odd>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umlal2 v<odd>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<odd>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    umlal2 v<odd>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umlal2 v<odd>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umlal2 v<odd>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<odd>.2d, v<even>.2d, #30
    uzp1 v<even>.4s, v<even>.4s, v<odd>.4s
    and v22.16b, v<even>.16b, v<digit_mask>.16b
    umull v<even>.2d, v<paired_left7>.2s, v24.2s
    umlal2 v<even>.2d, v<paired_left6>.4s, v24.4s
    umlal v<even>.2d, v<paired_left6>.2s, v25.2s
    umlal2 v<even>.2d, v<paired_left5>.4s, v25.4s
    umlal v<even>.2d, v<paired_left5>.2s, v26.2s
    umlal2 v<even>.2d, v<paired_left4>.4s, v26.4s
    umlal v<even>.2d, v<paired_left4>.2s, v27.2s
    umlal2 v<even>.2d, v<paired_left3>.4s, v27.4s
    umlal v<even>.2d, v<paired_left3>.2s, v28.2s
    umlal2 v<even>.2d, v<paired_left2>.4s, v28.4s
    umlal v<even>.2d, v<paired_left2>.2s, v29.2s
    umlal2 v<even>.2d, v<paired_left1>.4s, v29.4s
    umlal v<even>.2d, v<paired_left1>.2s, v30.2s
    umlal2 v<even>.2d, v<paired_left0>.4s, v30.4s
    umlal v<even>.2d, v<paired_left0>.2s, v31.2s
    usra v<even>.2d, v<odd>.2d, #30
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull2 v<odd>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umlal2 v<odd>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umlal2 v<odd>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<odd>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    umlal2 v<odd>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umlal2 v<odd>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umlal2 v<odd>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umlal2 v<odd>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left0>.2s, v<rotated>.2s
    usra v<odd>.2d, v<even>.2d, #30
    uzp1 v<even>.4s, v<even>.4s, v<odd>.4s
    and v23.16b, v<even>.16b, v<digit_mask>.16b
    fmov d<shared_bits>, x<common0_0>
    ins v<shared_bits>.d[1], x<common0_1>
    umull v<even>.2d, v<paired_left8>.2s, v24.2s
    umlal2 v<even>.2d, v<paired_left7>.4s, v24.4s
    umlal v<even>.2d, v<paired_left7>.2s, v25.2s
    umlal2 v<even>.2d, v<paired_left6>.4s, v25.4s
    umlal v<even>.2d, v<paired_left6>.2s, v26.2s
    umlal2 v<even>.2d, v<paired_left5>.4s, v26.4s
    umlal v<even>.2d, v<paired_left5>.2s, v27.2s
    umlal2 v<even>.2d, v<paired_left4>.4s, v27.4s
    umlal v<even>.2d, v<paired_left4>.2s, v28.2s
    umlal2 v<even>.2d, v<paired_left3>.4s, v28.4s
    umlal v<even>.2d, v<paired_left3>.2s, v29.2s
    umlal2 v<even>.2d, v<paired_left2>.4s, v29.4s
    umlal v<even>.2d, v<paired_left2>.2s, v30.2s
    umlal2 v<even>.2d, v<paired_left1>.4s, v30.4s
    umlal v<even>.2d, v<paired_left1>.2s, v31.2s
    umlal2 v<even>.2d, v<paired_left0>.4s, v31.4s
    umlal v<even>.2d, v<paired_left0>.2s, v<paired_right_top>.2s
    mov x<scale>, #0x1b00000
    dup v<scale>.4s, w<scale>
    umlal v<even>.2d, v16.2s, v<scale>.2s
    usra v<even>.2d, v<odd>.2d, #30
    shl v<low_digit>.2d, v<shared_bits>.2d, #34
    ushr v<low_digit>.2d, v<low_digit>.2d, #34
    add v<even>.2d, v<even>.2d, v<low_digit>.2d
    ext v<rotated>.16b, v24.16b, v24.16b, #8
    umull v<odd>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umlal2 v<odd>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umlal2 v<odd>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<odd>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    umlal2 v<odd>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umlal2 v<odd>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umlal2 v<odd>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umlal2 v<odd>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left1>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<odd>.2d, v<paired_left0>.4s, v<rotated>.4s
    umlal2 v<odd>.2d, v16.4s, v<scale>.4s
    usra v<odd>.2d, v<shared_bits>.2d, #30
    usra v<odd>.2d, v<even>.2d, #30
    sli v<even>.2d, v<odd>.2d, #30
    uzp1 v24.4s, v<even>.4s, v<even>.4s
    ushr v16.2d, v<even>.2d, #32
    fmov d<shared_bits>, x<common1_0>
    ins v<shared_bits>.d[1], x<common1_1>
    umull v<even>.2d, v<paired_left8>.2s, v25.2s
    umlal2 v<even>.2d, v<paired_left7>.4s, v25.4s
    umlal v<even>.2d, v<paired_left7>.2s, v26.2s
    umlal2 v<even>.2d, v<paired_left6>.4s, v26.4s
    umlal v<even>.2d, v<paired_left6>.2s, v27.2s
    umlal2 v<even>.2d, v<paired_left5>.4s, v27.4s
    umlal v<even>.2d, v<paired_left5>.2s, v28.2s
    umlal2 v<even>.2d, v<paired_left4>.4s, v28.4s
    umlal v<even>.2d, v<paired_left4>.2s, v29.2s
    umlal2 v<even>.2d, v<paired_left3>.4s, v29.4s
    umlal v<even>.2d, v<paired_left3>.2s, v30.2s
    umlal2 v<even>.2d, v<paired_left2>.4s, v30.4s
    umlal v<even>.2d, v<paired_left2>.2s, v31.2s
    umlal2 v<even>.2d, v<paired_left1>.4s, v31.4s
    umlal v<even>.2d, v<paired_left1>.2s, v<paired_right_top>.2s
    umlal v<even>.2d, v17.2s, v<scale>.2s
    usra v<even>.2d, v<odd>.2d, #30
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    ext v<rotated>.16b, v25.16b, v25.16b, #8
    umull v<odd>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umlal2 v<odd>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<odd>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    umlal2 v<odd>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umlal2 v<odd>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umlal2 v<odd>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umlal2 v<odd>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left2>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<odd>.2d, v<paired_left1>.4s, v<rotated>.4s
    umlal2 v<odd>.2d, v17.4s, v<scale>.4s
    usra v<odd>.2d, v<even>.2d, #30
    sli v<even>.2d, v<odd>.2d, #30
    sli v16.2d, v<even>.2d, #28
    ushr v17.2d, v<even>.2d, #36
    fmov d<shared_bits>, x<common2_0>
    ins v<shared_bits>.d[1], x<common2_1>
    umull v<even>.2d, v<paired_left8>.2s, v26.2s
    umlal2 v<even>.2d, v<paired_left7>.4s, v26.4s
    umlal v<even>.2d, v<paired_left7>.2s, v27.2s
    umlal2 v<even>.2d, v<paired_left6>.4s, v27.4s
    umlal v<even>.2d, v<paired_left6>.2s, v28.2s
    umlal2 v<even>.2d, v<paired_left5>.4s, v28.4s
    umlal v<even>.2d, v<paired_left5>.2s, v29.2s
    umlal2 v<even>.2d, v<paired_left4>.4s, v29.4s
    umlal v<even>.2d, v<paired_left4>.2s, v30.2s
    umlal2 v<even>.2d, v<paired_left3>.4s, v30.4s
    umlal v<even>.2d, v<paired_left3>.2s, v31.2s
    umlal2 v<even>.2d, v<paired_left2>.4s, v31.4s
    umlal v<even>.2d, v<paired_left2>.2s, v<paired_right_top>.2s
    umlal v<even>.2d, v18.2s, v<scale>.2s
    usra v<even>.2d, v<odd>.2d, #30
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    ext v<rotated>.16b, v26.16b, v26.16b, #8
    umull v<odd>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umlal2 v<odd>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    umlal2 v<odd>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umlal2 v<odd>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umlal2 v<odd>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umlal2 v<odd>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left3>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<odd>.2d, v<paired_left2>.4s, v<rotated>.4s
    umlal2 v<odd>.2d, v18.4s, v<scale>.4s
    usra v<odd>.2d, v<even>.2d, #30
    sli v<even>.2d, v<odd>.2d, #30
    sli v17.2d, v<even>.2d, #24
    ushr v18.2d, v<even>.2d, #40
    fmov d<shared_bits>, x<common3_0>
    ins v<shared_bits>.d[1], x<common3_1>
    umull v<even>.2d, v<paired_left8>.2s, v27.2s
    umlal2 v<even>.2d, v<paired_left7>.4s, v27.4s
    umlal v<even>.2d, v<paired_left7>.2s, v28.2s
    umlal2 v<even>.2d, v<paired_left6>.4s, v28.4s
    umlal v<even>.2d, v<paired_left6>.2s, v29.2s
    umlal2 v<even>.2d, v<paired_left5>.4s, v29.4s
    umlal v<even>.2d, v<paired_left5>.2s, v30.2s
    umlal2 v<even>.2d, v<paired_left4>.4s, v30.4s
    umlal v<even>.2d, v<paired_left4>.2s, v31.2s
    umlal2 v<even>.2d, v<paired_left3>.4s, v31.4s
    umlal v<even>.2d, v<paired_left3>.2s, v<paired_right_top>.2s
    umlal v<even>.2d, v19.2s, v<scale>.2s
    usra v<even>.2d, v<odd>.2d, #30
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    ext v<rotated>.16b, v27.16b, v27.16b, #8
    umull v<odd>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    umlal2 v<odd>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umlal2 v<odd>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umlal2 v<odd>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umlal2 v<odd>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left4>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<odd>.2d, v<paired_left3>.4s, v<rotated>.4s
    umlal2 v<odd>.2d, v19.4s, v<scale>.4s
    usra v<odd>.2d, v<even>.2d, #30
    sli v<even>.2d, v<odd>.2d, #30
    sli v18.2d, v<even>.2d, #20
    ushr v19.2d, v<even>.2d, #44
    fmov d<shared_bits>, x<common4_0>
    ins v<shared_bits>.d[1], x<common4_1>
    umull v<even>.2d, v<paired_left8>.2s, v28.2s
    umlal2 v<even>.2d, v<paired_left7>.4s, v28.4s
    umlal v<even>.2d, v<paired_left7>.2s, v29.2s
    umlal2 v<even>.2d, v<paired_left6>.4s, v29.4s
    umlal v<even>.2d, v<paired_left6>.2s, v30.2s
    umlal2 v<even>.2d, v<paired_left5>.4s, v30.4s
    umlal v<even>.2d, v<paired_left5>.2s, v31.2s
    umlal2 v<even>.2d, v<paired_left4>.4s, v31.4s
    umlal v<even>.2d, v<paired_left4>.2s, v<paired_right_top>.2s
    umlal v<even>.2d, v20.2s, v<scale>.2s
    usra v<even>.2d, v<odd>.2d, #30
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    ext v<rotated>.16b, v28.16b, v28.16b, #8
    umull v<odd>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umlal2 v<odd>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umlal2 v<odd>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umlal2 v<odd>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left5>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<odd>.2d, v<paired_left4>.4s, v<rotated>.4s
    umlal2 v<odd>.2d, v20.4s, v<scale>.4s
    usra v<odd>.2d, v<even>.2d, #30
    sli v<even>.2d, v<odd>.2d, #30
    sli v19.2d, v<even>.2d, #16
    ushr v20.2d, v<even>.2d, #48
    fmov d<shared_bits>, x<common5_0>
    ins v<shared_bits>.d[1], x<common5_1>
    umull v<even>.2d, v<paired_left8>.2s, v29.2s
    umlal2 v<even>.2d, v<paired_left7>.4s, v29.4s
    umlal v<even>.2d, v<paired_left7>.2s, v30.2s
    umlal2 v<even>.2d, v<paired_left6>.4s, v30.4s
    umlal v<even>.2d, v<paired_left6>.2s, v31.2s
    umlal2 v<even>.2d, v<paired_left5>.4s, v31.4s
    umlal v<even>.2d, v<paired_left5>.2s, v<paired_right_top>.2s
    umlal v<even>.2d, v21.2s, v<scale>.2s
    usra v<even>.2d, v<odd>.2d, #30
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    ext v<rotated>.16b, v29.16b, v29.16b, #8
    umull v<odd>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umlal2 v<odd>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umlal2 v<odd>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left6>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<odd>.2d, v<paired_left5>.4s, v<rotated>.4s
    umlal2 v<odd>.2d, v21.4s, v<scale>.4s
    usra v<odd>.2d, v<even>.2d, #30
    sli v<even>.2d, v<odd>.2d, #30
    sli v20.2d, v<even>.2d, #12
    ushr v21.2d, v<even>.2d, #52
    fmov d<shared_bits>, x<common6_0>
    ins v<shared_bits>.d[1], x<common6_1>
    umull v<even>.2d, v<paired_left8>.2s, v30.2s
    umlal2 v<even>.2d, v<paired_left7>.4s, v30.4s
    umlal v<even>.2d, v<paired_left7>.2s, v31.2s
    umlal2 v<even>.2d, v<paired_left6>.4s, v31.4s
    umlal v<even>.2d, v<paired_left6>.2s, v<paired_right_top>.2s
    umlal v<even>.2d, v22.2s, v<scale>.2s
    usra v<even>.2d, v<odd>.2d, #30
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    ext v<rotated>.16b, v30.16b, v30.16b, #8
    umull v<odd>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umlal2 v<odd>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal v<odd>.2d, v<paired_left7>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<odd>.2d, v<paired_left6>.4s, v<rotated>.4s
    umlal2 v<odd>.2d, v22.4s, v<scale>.4s
    usra v<odd>.2d, v<even>.2d, #30
    sli v<even>.2d, v<odd>.2d, #30
    sli v21.2d, v<even>.2d, #8
    ushr v22.2d, v<even>.2d, #56
    fmov d<shared_bits>, x<common7_0>
    ins v<shared_bits>.d[1], x<common7_1>
    umull v<even>.2d, v<paired_left8>.2s, v31.2s
    umlal2 v<even>.2d, v<paired_left7>.4s, v31.4s
    umlal v<even>.2d, v<paired_left7>.2s, v<paired_right_top>.2s
    umlal v<even>.2d, v23.2s, v<scale>.2s
    usra v<even>.2d, v<odd>.2d, #30
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umull v<odd>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<odd>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal2 v<odd>.2d, v23.4s, v<scale>.4s
    usra v<odd>.2d, v<even>.2d, #30
    sli v<even>.2d, v<odd>.2d, #30
    sli v22.2d, v<even>.2d, #4
    fmov d<shared_bits>, x<common8_0>
    ins v<shared_bits>.d[1], x<common8_1>
    umull v<even>.2d, v<paired_left8>.2s, v<paired_right_top>.2s
    usra v<even>.2d, v<odd>.2d, #30
    add v<even>.2d, v<even>.2d, v<shared_bits>.2d
    orr v23.16b, v<even>.16b, v<even>.16b
    movi v<factor27>.4s, #27
    umull v<rotated>.2d, v24.2s, v<factor27>.2s
    shl v<rotated>.2d, v<rotated>.2d, #20
    add v23.2d, v23.2d, v<rotated>.2d
    mov x<threshold>, #0x1b0000000000000
    dup v<threshold>.2d, x<threshold>
    cmhi v<borrow>.2d, v<threshold>.2d, v23.2d
    and v<uncorrected>.16b, v<borrow>.16b, v<threshold>.16b
    sub v23.2d, v23.2d, v<threshold>.2d
    add v23.2d, v23.2d, v<uncorrected>.2d
    ushr v<borrow_bit>.2d, v<borrow>.2d, #63
    orr v<low_pair>.16b, v16.16b, v17.16b
    orr v<upper_pair>.16b, v18.16b, v19.16b
    orr v<prefix>.16b, v<low_pair>.16b, v<upper_pair>.16b
    cmhi v<upper_borrow>.2d, v<borrow_bit>.2d, v<prefix>.2d
    add v<limb0>.2d, v16.2d, v<borrow>.2d
    cmhi v<borrow>.2d, v<limb0>.2d, v16.2d
    add v<limb1>.2d, v17.2d, v<borrow>.2d
    cmhi v<borrow>.2d, v<limb1>.2d, v17.2d
    zip1 v<out0>.2d, v<limb0>.2d, v<limb1>.2d
    str q<out0>, [x0, #64] // @slothy:writes=[field_buffers]
    zip2 v<out1>.2d, v<limb0>.2d, v<limb1>.2d
    str q<out1>, [x0, #192] // @slothy:writes=[field_buffers]
    add v<limb0>.2d, v18.2d, v<borrow>.2d
    cmhi v<borrow>.2d, v<limb0>.2d, v18.2d
    add v<limb1>.2d, v19.2d, v<borrow>.2d
    zip1 v<out0>.2d, v<limb0>.2d, v<limb1>.2d
    str q<out0>, [x0, #80] // @slothy:writes=[field_buffers]
    zip2 v<out1>.2d, v<limb0>.2d, v<limb1>.2d
    str q<out1>, [x0, #208] // @slothy:writes=[field_buffers]
    add v<limb0>.2d, v20.2d, v<upper_borrow>.2d
    cmhi v<upper_borrow>.2d, v<limb0>.2d, v20.2d
    add v<limb1>.2d, v21.2d, v<upper_borrow>.2d
    cmhi v<upper_borrow>.2d, v<limb1>.2d, v21.2d
    zip1 v<out0>.2d, v<limb0>.2d, v<limb1>.2d
    str q<out0>, [x0, #96] // @slothy:writes=[field_buffers]
    zip2 v<out1>.2d, v<limb0>.2d, v<limb1>.2d
    str q<out1>, [x0, #224] // @slothy:writes=[field_buffers]
    add v<limb0>.2d, v22.2d, v<upper_borrow>.2d
    cmhi v<upper_borrow>.2d, v<limb0>.2d, v22.2d
    add v<limb1>.2d, v23.2d, v<upper_borrow>.2d
    zip1 v<out0>.2d, v<limb0>.2d, v<limb1>.2d
    str q<out0>, [x0, #112] // @slothy:writes=[field_buffers]
    zip2 v<out1>.2d, v<limb0>.2d, v<limb1>.2d
    str q<out1>, [x0, #240] // @slothy:writes=[field_buffers]
slothy_zone2_end:
    add x0, x0, #256
    add x1, x1, #256
    add x2, x2, #256
    subs x25, x25, #1
    b.ne .Lfp2_mul4_loop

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
.size fe27t2p500m1_xp2a1_montmul4_ulazy2p_ucano, .-fe27t2p500m1_xp2a1_montmul4_ulazy2p_ucano
.section .note.GNU-stack,"",%progbits
