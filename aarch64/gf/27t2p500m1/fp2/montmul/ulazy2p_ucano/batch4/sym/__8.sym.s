// @id: gf_fp2_4x_27t2p500m1_xp2a1_montmul_ulazy2p_ucano__8
// @tags: fp2, batch4, montgomery, ulazy2p-ucano, raw-unreduced, fmov-pack
// @parent: gf_fp2_4x_27t2p500m1_xp2a1_montmul_ulazy2p_ucano__2
// @note: Offset the two raw diagonal residues by one and two and combine all three redundant Montgomery residues before canonicalization.

// x0 = out, x1 = a, x2 = b. Each buffer holds four consecutive Fp2 elements. Eight little-endian words per coefficient. Inputs are in [0,2p), outputs in [0,p), and R = 2^512.
.text
.p2align 6
.global fe27t2p500m1_xp2a1_montmul4_ulazy2p_ucano
.type fe27t2p500m1_xp2a1_montmul4_ulazy2p_ucano, %function
fe27t2p500m1_xp2a1_montmul4_ulazy2p_ucano:
    stp x19, x20, [sp, #-160]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
    stp d8, d9, [sp, #80]
    stp d10, d11, [sp, #96]
    stp d12, d13, [sp, #112]
    stp d14, d15, [sp, #128]
    str x30, [sp, #144]
    mov x30, #4
.Lfp2_mul4_loop:
slothy_zone0_begin:
    ldp x<native_left0>, x<native_left1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<native_left2>, x<native_left3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<native_left4>, x<native_left5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<native_left6>, x<native_left7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<native_left_imag0>, x<native_left_imag1>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<native_left_imag2>, x<native_left_imag3>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<native_left_imag4>, x<native_left_imag5>, [x1, #96] // @slothy:reads=[field_buffers]
    ldp x<native_left_imag6>, x<native_left_imag7>, [x1, #112] // @slothy:reads=[field_buffers]
    adds x<native_left0>, x<native_left0>, x<native_left_imag0>
    adcs x<native_left1>, x<native_left1>, x<native_left_imag1>
    adcs x<native_left2>, x<native_left2>, x<native_left_imag2>
    adcs x<native_left3>, x<native_left3>, x<native_left_imag3>
    adcs x<native_left4>, x<native_left4>, x<native_left_imag4>
    adcs x<native_left5>, x<native_left5>, x<native_left_imag5>
    adcs x<native_left6>, x<native_left6>, x<native_left_imag6>
    adc x<native_left7>, x<native_left7>, x<native_left_imag7>
    ldp x<native_right0>, x<native_right1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<native_right2>, x<native_right3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<native_right4>, x<native_right5>, [x2, #32] // @slothy:reads=[field_buffers]
    ldp x<native_right6>, x<native_right7>, [x2, #48] // @slothy:reads=[field_buffers]
    ldp x<native_right_imag0>, x<native_right_imag1>, [x2, #64] // @slothy:reads=[field_buffers]
    ldp x<native_right_imag2>, x<native_right_imag3>, [x2, #80] // @slothy:reads=[field_buffers]
    ldp x<native_right_imag4>, x<native_right_imag5>, [x2, #96] // @slothy:reads=[field_buffers]
    ldp x<native_right_imag6>, x<native_right_imag7>, [x2, #112] // @slothy:reads=[field_buffers]
    adds x<native_right0>, x<native_right0>, x<native_right_imag0>
    adcs x<native_right1>, x<native_right1>, x<native_right_imag1>
    adcs x<native_right2>, x<native_right2>, x<native_right_imag2>
    adcs x<native_right3>, x<native_right3>, x<native_right_imag3>
    adcs x<native_right4>, x<native_right4>, x<native_right_imag4>
    adcs x<native_right5>, x<native_right5>, x<native_right_imag5>
    adcs x<native_right6>, x<native_right6>, x<native_right_imag6>
    adc x<native_right7>, x<native_right7>, x<native_right_imag7>
    mul x<column0>, x<native_left0>, x<native_right0>
    umulh x<column1>, x<native_left0>, x<native_right0>
    fmov d<raw_common0>, x<column0>
    mul x<lo_product>, x<native_left0>, x<native_right1>
    umulh x<hi_product>, x<native_left0>, x<native_right1>
    adds x<column1>, x<column1>, x<lo_product>
    adc x<column2>, xzr, x<hi_product>
    mul x<lo_product>, x<native_left1>, x<native_right0>
    umulh x<hi_product>, x<native_left1>, x<native_right0>
    adds x<column1>, x<column1>, x<lo_product>
    adcs x<column2>, x<column2>, x<hi_product>
    adc x<column0>, xzr, xzr
    ins v<raw_common0>.d[1], x<column1>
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
    fmov d<raw_common1>, x<column2>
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
    ins v<raw_common1>.d[1], x<column0>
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
    fmov d<raw_common2>, x<column1>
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
    ins v<raw_common2>.d[1], x<column2>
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
    fmov d<raw_common3>, x<column0>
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
    ins v<raw_common3>.d[1], x<column1>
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
    fmov d<raw_common4>, x<column2>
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
    ins v<raw_common4>.d[1], x<column0>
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
    fmov d<raw_common5>, x<column1>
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
    ins v<raw_common5>.d[1], x<column2>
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
    fmov d<raw_common6>, x<column0>
    mul x<lo_product>, x<native_left6>, x<native_right7>
    umulh x<hi_product>, x<native_left6>, x<native_right7>
    adds x<column1>, x<column1>, x<lo_product>
    adc x<column2>, x<column2>, x<hi_product>
    mul x<lo_product>, x<native_left7>, x<native_right6>
    umulh x<hi_product>, x<native_left7>, x<native_right6>
    adds x<column1>, x<column1>, x<lo_product>
    adc x<column2>, x<column2>, x<hi_product>
    ins v<raw_common6>.d[1], x<column1>
    mul x<lo_product>, x<native_left7>, x<native_right7>
    umulh x<hi_product>, x<native_left7>, x<native_right7>
    adds x<column2>, x<column2>, x<lo_product>
    adc x<column0>, xzr, x<hi_product>
    fmov d<raw_common7>, x<column2>
    ins v<raw_common7>.d[1], x<column0>
    umov x<native_common0>, v<raw_common0>.d[0]
    umov x<native_common1>, v<raw_common0>.d[1]
    umov x<native_common2>, v<raw_common1>.d[0]
    umov x<native_common3>, v<raw_common1>.d[1]
    umov x<native_common4>, v<raw_common2>.d[0]
    umov x<native_common5>, v<raw_common2>.d[1]
    umov x<native_common6>, v<raw_common3>.d[0]
    umov x<native_common7>, v<raw_common3>.d[1]
    umov x<native_common8>, v<raw_common4>.d[0]
    umov x<native_common9>, v<raw_common4>.d[1]
    umov x<native_common10>, v<raw_common5>.d[0]
    umov x<native_common11>, v<raw_common5>.d[1]
    umov x<native_common12>, v<raw_common6>.d[0]
    umov x<native_common13>, v<raw_common6>.d[1]
    umov x<native_common14>, v<raw_common7>.d[0]
    umov x<native_common15>, v<raw_common7>.d[1]
    mov x<modulus_top_plus_one>, #0x1b0000000000000

    // W = 2^64, R = W^8 and p = 121597189939003392*W^7 - 1.
    // m = ((T mod R)*(1+121597189939003392*W^7)) mod R. The carry from its top word is e.
    mul x<partial_mont>, x<native_common0>, x<modulus_top_plus_one>
    adds x<native_common7>, x<native_common7>, x<partial_mont>
    // U = (T + m*p)/R = (T >> 512) + floor(121597189939003392*m/W) + e.
    mul x<partial_mont>, x<native_common1>, x<modulus_top_plus_one>
    adcs x<native_common8>, x<native_common8>, x<partial_mont>
    mul x<partial_mont>, x<native_common2>, x<modulus_top_plus_one>
    adcs x<native_common9>, x<native_common9>, x<partial_mont>
    mul x<partial_mont>, x<native_common3>, x<modulus_top_plus_one>
    adcs x<native_common10>, x<native_common10>, x<partial_mont>
    mul x<partial_mont>, x<native_common4>, x<modulus_top_plus_one>
    adcs x<native_common11>, x<native_common11>, x<partial_mont>
    mul x<partial_mont>, x<native_common5>, x<modulus_top_plus_one>
    adcs x<native_common12>, x<native_common12>, x<partial_mont>
    mul x<partial_mont>, x<native_common6>, x<modulus_top_plus_one>
    adcs x<native_common13>, x<native_common13>, x<partial_mont>
    mul x<partial_mont>, x<native_common7>, x<modulus_top_plus_one>
    adcs x<native_common14>, x<native_common14>, x<partial_mont>
    adc x<native_common15>, x<native_common15>, xzr
    // Add the upper halves and bias U by one for the final subtraction.
    umulh x<partial_mont>, x<native_common0>, x<modulus_top_plus_one>
    add x<partial_mont>, x<partial_mont>, #1
    adds x<native_common8>, x<native_common8>, x<partial_mont>
    umulh x<partial_mont>, x<native_common1>, x<modulus_top_plus_one>
    adcs x<native_common9>, x<native_common9>, x<partial_mont>
    umulh x<partial_mont>, x<native_common2>, x<modulus_top_plus_one>
    adcs x<native_common10>, x<native_common10>, x<partial_mont>
    umulh x<partial_mont>, x<native_common3>, x<modulus_top_plus_one>
    adcs x<native_common11>, x<native_common11>, x<partial_mont>
    umulh x<partial_mont>, x<native_common4>, x<modulus_top_plus_one>
    adcs x<native_common12>, x<native_common12>, x<partial_mont>
    umulh x<partial_mont>, x<native_common5>, x<modulus_top_plus_one>
    adcs x<native_common13>, x<native_common13>, x<partial_mont>
    umulh x<partial_mont>, x<native_common6>, x<modulus_top_plus_one>
    adcs x<native_common14>, x<native_common14>, x<partial_mont>
    umulh x<partial_mont>, x<native_common7>, x<modulus_top_plus_one>
    adc x<native_common15>, x<native_common15>, x<partial_mont>
    movi v<radix_mask>.16b, #255
    ushr v<radix_mask>.4s, v<radix_mask>.4s, #2
    movi v<pack_zero>.16b, #0
    ldp q16, q17, [x1, #0] // @slothy:reads=[field_buffers]
    ldp q18, q19, [x1, #32] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v16.16b, v16.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v16.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v24.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v16.16b, v17.16b, #15
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v26.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v17.16b, v18.16b, #14
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v28.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v18.16b, v19.16b, #13
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v30.16b, v<digits>.16b, v<radix_mask>.16b
    ext v20.16b, v19.16b, v<pack_zero>.16b, #12
    ldp q16, q17, [x1, #64] // @slothy:reads=[field_buffers]
    ldp q18, q19, [x1, #96] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v16.16b, v16.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v16.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v25.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v16.16b, v17.16b, #15
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v27.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v17.16b, v18.16b, #14
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v29.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v18.16b, v19.16b, #13
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v31.16b, v<digits>.16b, v<radix_mask>.16b
    ext v21.16b, v19.16b, v<pack_zero>.16b, #12
    zip1 v<paired_left0>.4s, v24.4s, v25.4s
    zip2 v<paired_left1>.4s, v24.4s, v25.4s
    zip1 v<paired_left2>.4s, v26.4s, v27.4s
    zip2 v<paired_left3>.4s, v26.4s, v27.4s
    zip1 v<paired_left4>.4s, v28.4s, v29.4s
    zip2 v<paired_left5>.4s, v28.4s, v29.4s
    zip1 v<paired_left6>.4s, v30.4s, v31.4s
    zip2 v<paired_left7>.4s, v30.4s, v31.4s
    zip1 v<paired_left8>.4s, v20.4s, v21.4s
    ldp q16, q17, [x2, #0] // @slothy:reads=[field_buffers]
    ldp q18, q19, [x2, #32] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v16.16b, v16.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v16.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v24.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v16.16b, v17.16b, #15
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v26.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v17.16b, v18.16b, #14
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v28.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v18.16b, v19.16b, #13
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v30.16b, v<digits>.16b, v<radix_mask>.16b
    ext v20.16b, v19.16b, v<pack_zero>.16b, #12
    ldp q16, q17, [x2, #64] // @slothy:reads=[field_buffers]
    ldp q18, q19, [x2, #96] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v16.16b, v16.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v16.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v25.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v16.16b, v17.16b, #15
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v27.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v17.16b, v18.16b, #14
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v29.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v18.16b, v19.16b, #13
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v31.16b, v<digits>.16b, v<radix_mask>.16b
    ext v21.16b, v19.16b, v<pack_zero>.16b, #12
    zip1 v<lower_pair>.4s, v24.4s, v25.4s
    zip2 v25.4s, v24.4s, v25.4s
    orr v24.16b, v<lower_pair>.16b, v<lower_pair>.16b
    zip1 v<lower_pair>.4s, v26.4s, v27.4s
    zip2 v27.4s, v26.4s, v27.4s
    orr v26.16b, v<lower_pair>.16b, v<lower_pair>.16b
    zip1 v<lower_pair>.4s, v28.4s, v29.4s
    zip2 v29.4s, v28.4s, v29.4s
    orr v28.16b, v<lower_pair>.16b, v<lower_pair>.16b
    zip1 v<lower_pair>.4s, v30.4s, v31.4s
    zip2 v31.4s, v30.4s, v31.4s
    orr v30.16b, v<lower_pair>.16b, v<lower_pair>.16b
    zip1 v<paired_right_top>.4s, v20.4s, v21.4s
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
    mov x<four>, #4
    dup v<four>.2d, x<four>
    mov x<eight>, #8
    ins v<four>.d[1], x<eight>
    add v<odd>.2d, v<odd>.2d, v<four>.2d
    usra v<odd>.2d, v<even>.2d, #30
    sli v<even>.2d, v<odd>.2d, #30
    uzp1 v24.4s, v<even>.4s, v<even>.4s
    ushr v16.2d, v<even>.2d, #32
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
    umull v<even>.2d, v<paired_left8>.2s, v29.2s
    umlal2 v<even>.2d, v<paired_left7>.4s, v29.4s
    umlal v<even>.2d, v<paired_left7>.2s, v30.2s
    umlal2 v<even>.2d, v<paired_left6>.4s, v30.4s
    umlal v<even>.2d, v<paired_left6>.2s, v31.2s
    umlal2 v<even>.2d, v<paired_left5>.4s, v31.4s
    umlal v<even>.2d, v<paired_left5>.2s, v<paired_right_top>.2s
    umlal v<even>.2d, v21.2s, v<scale>.2s
    usra v<even>.2d, v<odd>.2d, #30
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
    umull v<even>.2d, v<paired_left8>.2s, v30.2s
    umlal2 v<even>.2d, v<paired_left7>.4s, v30.4s
    umlal v<even>.2d, v<paired_left7>.2s, v31.2s
    umlal2 v<even>.2d, v<paired_left6>.4s, v31.4s
    umlal v<even>.2d, v<paired_left6>.2s, v<paired_right_top>.2s
    umlal v<even>.2d, v22.2s, v<scale>.2s
    usra v<even>.2d, v<odd>.2d, #30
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
    umull v<even>.2d, v<paired_left8>.2s, v31.2s
    umlal2 v<even>.2d, v<paired_left7>.4s, v31.4s
    umlal v<even>.2d, v<paired_left7>.2s, v<paired_right_top>.2s
    umlal v<even>.2d, v23.2s, v<scale>.2s
    usra v<even>.2d, v<odd>.2d, #30
    ext v<rotated>.16b, v31.16b, v31.16b, #8
    umull v<odd>.2d, v<paired_left8>.2s, v<rotated>.2s
    ext v<rotated>.16b, v<paired_right_top>.16b, v<paired_right_top>.16b, #8
    umlal2 v<odd>.2d, v<paired_left7>.4s, v<rotated>.4s
    umlal2 v<odd>.2d, v23.4s, v<scale>.4s
    usra v<odd>.2d, v<even>.2d, #30
    sli v<even>.2d, v<odd>.2d, #30
    sli v22.2d, v<even>.2d, #4
    umull v<even>.2d, v<paired_left8>.2s, v<paired_right_top>.2s
    usra v<even>.2d, v<odd>.2d, #30
    orr v23.16b, v<even>.16b, v<even>.16b
    movi v<factor27>.4s, #27
    umull v<rotated>.2d, v24.2s, v<factor27>.2s
    shl v<rotated>.2d, v<rotated>.2d, #20
    add v23.2d, v23.2d, v<rotated>.2d
    umov x<raw_result0>, v16.d[1]
    umov x<raw_result1>, v17.d[1]
    umov x<raw_result2>, v18.d[1]
    umov x<raw_result3>, v19.d[1]
    umov x<raw_result4>, v20.d[1]
    umov x<raw_result5>, v21.d[1]
    umov x<raw_result6>, v22.d[1]
    umov x<raw_result7>, v23.d[1]
    mov x<double_top>, #0x360000000000000
    cmp x<raw_result7>, x<double_top>
    sbcs x<native_common8>, x<native_common8>, x<raw_result0>
    sbcs x<native_common9>, x<native_common9>, x<raw_result1>
    sbcs x<native_common10>, x<native_common10>, x<raw_result2>
    sbcs x<native_common11>, x<native_common11>, x<raw_result3>
    sbcs x<native_common12>, x<native_common12>, x<raw_result4>
    sbcs x<native_common13>, x<native_common13>, x<raw_result5>
    sbcs x<native_common14>, x<native_common14>, x<raw_result6>
    sbc x<native_common15>, x<native_common15>, x<raw_result7>
    cmp x<raw_result7>, x<double_top>
    umov x<raw_diagonal>, v16.d[0]
    sbcs x<raw_result0>, x<raw_diagonal>, x<raw_result0>
    umov x<raw_diagonal>, v17.d[0]
    sbcs x<raw_result1>, x<raw_diagonal>, x<raw_result1>
    umov x<raw_diagonal>, v18.d[0]
    sbcs x<raw_result2>, x<raw_diagonal>, x<raw_result2>
    umov x<raw_diagonal>, v19.d[0]
    sbcs x<raw_result3>, x<raw_diagonal>, x<raw_result3>
    umov x<raw_diagonal>, v20.d[0]
    sbcs x<raw_result4>, x<raw_diagonal>, x<raw_result4>
    umov x<raw_diagonal>, v21.d[0]
    sbcs x<raw_result5>, x<raw_diagonal>, x<raw_result5>
    umov x<raw_diagonal>, v22.d[0]
    sbcs x<raw_result6>, x<raw_diagonal>, x<raw_result6>
    umov x<raw_diagonal>, v23.d[0]
    sbc x<raw_result7>, x<raw_diagonal>, x<raw_result7>
    add x<raw_result7>, x<raw_result7>, x<double_top>
    lsr x<units>, x<raw_result7>, #52
    add x<nine>, x<units>, x<units>, lsl #3
    add x<nineteen>, x<units>, x<nine>, lsl #1
    lsr x<count>, x<nineteen>, #9
    mov x<modulus_top>, #0x1b0000000000000
    msub x<raw_result7>, x<count>, x<modulus_top>, x<raw_result7>
    add x<count>, x<count>, #1
    adds x<raw_result0>, x<raw_result0>, x<count>
    adcs x<raw_result1>, x<raw_result1>, xzr
    adcs x<raw_result2>, x<raw_result2>, xzr
    adcs x<raw_result3>, x<raw_result3>, xzr
    adcs x<raw_result4>, x<raw_result4>, xzr
    adcs x<raw_result5>, x<raw_result5>, xzr
    adcs x<raw_result6>, x<raw_result6>, xzr
    adc x<raw_result7>, x<raw_result7>, xzr
    cmp x<raw_result7>, x<modulus_top>
    csel x<correction>, x<modulus_top>, xzr, cs
    sbcs x<raw_result0>, x<raw_result0>, xzr
    sbcs x<raw_result1>, x<raw_result1>, xzr
    sbcs x<raw_result2>, x<raw_result2>, xzr
    sbcs x<raw_result3>, x<raw_result3>, xzr
    sbcs x<raw_result4>, x<raw_result4>, xzr
    sbcs x<raw_result5>, x<raw_result5>, xzr
    sbcs x<raw_result6>, x<raw_result6>, xzr
    sbc x<raw_result7>, x<raw_result7>, xzr
    sub x<raw_result7>, x<raw_result7>, x<correction>
    stp x<raw_result0>, x<raw_result1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<raw_result2>, x<raw_result3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<raw_result4>, x<raw_result5>, [x0, #32] // @slothy:writes=[field_buffers]
    stp x<raw_result6>, x<raw_result7>, [x0, #48] // @slothy:writes=[field_buffers]
    cmp x<raw_result7>, x<double_top>
    umov x<raw_diagonal>, v16.d[0]
    sbcs x<native_common8>, x<native_common8>, x<raw_diagonal>
    umov x<raw_diagonal>, v17.d[0]
    sbcs x<native_common9>, x<native_common9>, x<raw_diagonal>
    umov x<raw_diagonal>, v18.d[0]
    sbcs x<native_common10>, x<native_common10>, x<raw_diagonal>
    umov x<raw_diagonal>, v19.d[0]
    sbcs x<native_common11>, x<native_common11>, x<raw_diagonal>
    umov x<raw_diagonal>, v20.d[0]
    sbcs x<native_common12>, x<native_common12>, x<raw_diagonal>
    umov x<raw_diagonal>, v21.d[0]
    sbcs x<native_common13>, x<native_common13>, x<raw_diagonal>
    umov x<raw_diagonal>, v22.d[0]
    sbcs x<native_common14>, x<native_common14>, x<raw_diagonal>
    umov x<raw_diagonal>, v23.d[0]
    sbc x<native_common15>, x<native_common15>, x<raw_diagonal>
    add x<native_common15>, x<native_common15>, x<double_top>, lsl #1
    lsr x<units>, x<native_common15>, #52
    add x<nine>, x<units>, x<units>, lsl #3
    add x<nineteen>, x<units>, x<nine>, lsl #1
    lsr x<count>, x<nineteen>, #9
    mov x<modulus_top>, #0x1b0000000000000
    msub x<native_common15>, x<count>, x<modulus_top>, x<native_common15>
    add x<count>, x<count>, #1
    adds x<native_common8>, x<native_common8>, x<count>
    adcs x<native_common9>, x<native_common9>, xzr
    adcs x<native_common10>, x<native_common10>, xzr
    adcs x<native_common11>, x<native_common11>, xzr
    adcs x<native_common12>, x<native_common12>, xzr
    adcs x<native_common13>, x<native_common13>, xzr
    adcs x<native_common14>, x<native_common14>, xzr
    adc x<native_common15>, x<native_common15>, xzr
    cmp x<native_common15>, x<modulus_top>
    csel x<correction>, x<modulus_top>, xzr, cs
    sbcs x<native_common8>, x<native_common8>, xzr
    sbcs x<native_common9>, x<native_common9>, xzr
    sbcs x<native_common10>, x<native_common10>, xzr
    sbcs x<native_common11>, x<native_common11>, xzr
    sbcs x<native_common12>, x<native_common12>, xzr
    sbcs x<native_common13>, x<native_common13>, xzr
    sbcs x<native_common14>, x<native_common14>, xzr
    sbc x<native_common15>, x<native_common15>, xzr
    sub x<native_common15>, x<native_common15>, x<correction>
    stp x<native_common8>, x<native_common9>, [x0, #64] // @slothy:writes=[field_buffers]
    stp x<native_common10>, x<native_common11>, [x0, #80] // @slothy:writes=[field_buffers]
    stp x<native_common12>, x<native_common13>, [x0, #96] // @slothy:writes=[field_buffers]
    stp x<native_common14>, x<native_common15>, [x0, #112] // @slothy:writes=[field_buffers]
slothy_zone0_end:
    add x0, x0, #128
    add x1, x1, #128
    add x2, x2, #128
    subs x30, x30, #1
    b.ne .Lfp2_mul4_loop
    ldr x30, [sp, #144]
    ldp d14, d15, [sp, #128]
    ldp d12, d13, [sp, #112]
    ldp d10, d11, [sp, #96]
    ldp d8, d9, [sp, #80]
    ldp x27, x28, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #160
    ret
.size fe27t2p500m1_xp2a1_montmul4_ulazy2p_ucano, .-fe27t2p500m1_xp2a1_montmul4_ulazy2p_ucano
.section .note.GNU-stack,"",%progbits
