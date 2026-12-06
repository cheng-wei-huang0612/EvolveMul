// @id: gf_fp2_4x_27t2p500m1_xp2a1_montmul_ulazy2p_ucano__14
// @tags: fp2, batch4, montgomery, ulazy2p-ucano, paired-split64, fmov-pack
// @parent: gf_fp2_4x_27t2p500m1_xp2a1_montmul_ulazy2p_ucano__7
// @note: Use the recursive 256-bit multiplication leaf in both native common factors before their shared two-slot vector fold.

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
    ldp x<slot_br0>, x<slot_br1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<slot_br2>, x<slot_br3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<slot_br4>, x<slot_br5>, [x2, #32] // @slothy:reads=[field_buffers]
    ldp x<slot_br6>, x<slot_br7>, [x2, #48] // @slothy:reads=[field_buffers]
    ldp x<slot_br_imag0>, x<slot_br_imag1>, [x2, #64] // @slothy:reads=[field_buffers]
    ldp x<slot_br_imag2>, x<slot_br_imag3>, [x2, #80] // @slothy:reads=[field_buffers]
    ldp x<slot_br_imag4>, x<slot_br_imag5>, [x2, #96] // @slothy:reads=[field_buffers]
    ldp x<slot_br_imag6>, x<slot_br_imag7>, [x2, #112] // @slothy:reads=[field_buffers]
    mov x<lift_top>, #0x360000000000000
    subs x<slot_br0>, x<slot_br0>, #2
    sbcs x<slot_br1>, x<slot_br1>, xzr
    sbcs x<slot_br2>, x<slot_br2>, xzr
    sbcs x<slot_br3>, x<slot_br3>, xzr
    sbcs x<slot_br4>, x<slot_br4>, xzr
    sbcs x<slot_br5>, x<slot_br5>, xzr
    sbcs x<slot_br6>, x<slot_br6>, xzr
    sbc x<slot_br7>, x<slot_br7>, xzr
    add x<slot_br7>, x<slot_br7>, x<lift_top>
    subs x<slot_br0>, x<slot_br0>, x<slot_br_imag0>
    sbcs x<slot_br1>, x<slot_br1>, x<slot_br_imag1>
    sbcs x<slot_br2>, x<slot_br2>, x<slot_br_imag2>
    sbcs x<slot_br3>, x<slot_br3>, x<slot_br_imag3>
    sbcs x<slot_br4>, x<slot_br4>, x<slot_br_imag4>
    sbcs x<slot_br5>, x<slot_br5>, x<slot_br_imag5>
    sbcs x<slot_br6>, x<slot_br6>, x<slot_br_imag6>
    sbc x<slot_br7>, x<slot_br7>, x<slot_br_imag7>
    fmov d<factor0>, x<slot_br0>
    ins v<factor0>.d[1], x<slot_br1>
    fmov d<factor1>, x<slot_br2>
    ins v<factor1>.d[1], x<slot_br3>
    fmov d<factor2>, x<slot_br4>
    ins v<factor2>.d[1], x<slot_br5>
    fmov d<factor3>, x<slot_br6>
    ins v<factor3>.d[1], x<slot_br7>
    subs x<db0>, x<slot_br0>, x<slot_br4>
    sbcs x<db1>, x<slot_br1>, x<slot_br5>
    sbcs x<db2>, x<slot_br2>, x<slot_br6>
    sbcs x<db3>, x<slot_br3>, x<slot_br7>
    csetm x<db_mask>, cc
    eor x<db0>, x<db0>, x<db_mask>
    eor x<db1>, x<db1>, x<db_mask>
    eor x<db2>, x<db2>, x<db_mask>
    eor x<db3>, x<db3>, x<db_mask>
    cmp x<db_mask>, #1
    adcs x<db0>, x<db0>, xzr
    adcs x<db1>, x<db1>, xzr
    adcs x<db2>, x<db2>, xzr
    adc x<db3>, x<db3>, xzr
    ldp x<a0>, x<a1>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<a2>, x<a3>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<a4>, x<a5>, [x1, #96] // @slothy:reads=[field_buffers]
    ldp x<a6>, x<a7>, [x1, #112] // @slothy:reads=[field_buffers]
    subs x<da0>, x<a4>, x<a0>
    sbcs x<da1>, x<a5>, x<a1>
    sbcs x<da2>, x<a6>, x<a2>
    sbcs x<da3>, x<a7>, x<a3>
    csetm x<da_mask>, cc
    eor x<da0>, x<da0>, x<da_mask>
    eor x<da1>, x<da1>, x<da_mask>
    eor x<da2>, x<da2>, x<da_mask>
    eor x<da3>, x<da3>, x<da_mask>
    cmp x<da_mask>, #1
    adcs x<da0>, x<da0>, xzr
    adcs x<da1>, x<da1>, xzr
    adcs x<da2>, x<da2>, xzr
    adc x<da3>, x<da3>, xzr
    eor x<signed_mask>, x<da_mask>, x<db_mask>
    subs x<leaf4_adiff0>, x<da2>, x<da0>
    sbcs x<leaf4_adiff1>, x<da3>, x<da1>
    csetm x<leaf4_asign>, cc
    eor x<leaf4_adiff0>, x<leaf4_adiff0>, x<leaf4_asign>
    eor x<leaf4_adiff1>, x<leaf4_adiff1>, x<leaf4_asign>
    and x<leaf4_abit>, x<leaf4_asign>, #1
    adds x<leaf4_adiff0>, x<leaf4_adiff0>, x<leaf4_abit>
    adc x<leaf4_adiff1>, x<leaf4_adiff1>, xzr
    subs x<leaf4_bdiff0>, x<db2>, x<db0>
    sbcs x<leaf4_bdiff1>, x<db3>, x<db1>
    csetm x<leaf4_bsign>, cc
    eor x<leaf4_bdiff0>, x<leaf4_bdiff0>, x<leaf4_bsign>
    eor x<leaf4_bdiff1>, x<leaf4_bdiff1>, x<leaf4_bsign>
    and x<leaf4_bbit>, x<leaf4_bsign>, #1
    adds x<leaf4_bdiff0>, x<leaf4_bdiff0>, x<leaf4_bbit>
    adc x<leaf4_bdiff1>, x<leaf4_bdiff1>, xzr
    eon x<leaf4_negative>, x<leaf4_asign>, x<leaf4_bsign>
    mul x<magnitude0>, x<da0>, x<db0>
    umulh x<magnitude1>, x<da0>, x<db0>
    mul x<magnitude2>, x<da1>, x<db1>
    umulh x<magnitude3>, x<da1>, x<db1>
    subs x<leaf4_lowda>, x<da1>, x<da0>
    csetm x<leaf4_lowsa>, cc
    cneg x<leaf4_lowda>, x<leaf4_lowda>, cc
    subs x<leaf4_lowdb>, x<db1>, x<db0>
    csetm x<leaf4_lowsb>, cc
    cneg x<leaf4_lowdb>, x<leaf4_lowdb>, cc
    eon x<leaf4_lowneg>, x<leaf4_lowsa>, x<leaf4_lowsb>
    mul x<leaf4_lowz0>, x<leaf4_lowda>, x<leaf4_lowdb>
    umulh x<leaf4_lowz1>, x<leaf4_lowda>, x<leaf4_lowdb>
    eor x<leaf4_lowz0>, x<leaf4_lowz0>, x<leaf4_lowneg>
    eor x<leaf4_lowz1>, x<leaf4_lowz1>, x<leaf4_lowneg>
    and x<leaf4_lowbit>, x<leaf4_lowneg>, #1
    adds x<leaf4_lowz0>, x<leaf4_lowz0>, x<leaf4_lowbit>
    adcs x<leaf4_lowz1>, x<leaf4_lowz1>, xzr
    adc x<leaf4_lowz2>, x<leaf4_lowneg>, xzr
    adds x<leaf4_lowz0>, x<leaf4_lowz0>, x<magnitude0>
    adcs x<leaf4_lowz1>, x<leaf4_lowz1>, x<magnitude1>
    adc x<leaf4_lowz2>, x<leaf4_lowz2>, xzr
    adds x<leaf4_lowz0>, x<leaf4_lowz0>, x<magnitude2>
    adcs x<leaf4_lowz1>, x<leaf4_lowz1>, x<magnitude3>
    adc x<leaf4_lowz2>, x<leaf4_lowz2>, xzr
    adds x<magnitude1>, x<magnitude1>, x<leaf4_lowz0>
    adcs x<magnitude2>, x<magnitude2>, x<leaf4_lowz1>
    adc x<magnitude3>, x<magnitude3>, x<leaf4_lowz2>
    mul x<magnitude4>, x<da2>, x<db2>
    umulh x<magnitude5>, x<da2>, x<db2>
    mul x<magnitude6>, x<da3>, x<db3>
    umulh x<magnitude7>, x<da3>, x<db3>
    subs x<leaf4_highda>, x<da3>, x<da2>
    csetm x<leaf4_highsa>, cc
    cneg x<leaf4_highda>, x<leaf4_highda>, cc
    subs x<leaf4_highdb>, x<db3>, x<db2>
    csetm x<leaf4_highsb>, cc
    cneg x<leaf4_highdb>, x<leaf4_highdb>, cc
    eon x<leaf4_highneg>, x<leaf4_highsa>, x<leaf4_highsb>
    mul x<leaf4_highz0>, x<leaf4_highda>, x<leaf4_highdb>
    umulh x<leaf4_highz1>, x<leaf4_highda>, x<leaf4_highdb>
    eor x<leaf4_highz0>, x<leaf4_highz0>, x<leaf4_highneg>
    eor x<leaf4_highz1>, x<leaf4_highz1>, x<leaf4_highneg>
    and x<leaf4_highbit>, x<leaf4_highneg>, #1
    adds x<leaf4_highz0>, x<leaf4_highz0>, x<leaf4_highbit>
    adcs x<leaf4_highz1>, x<leaf4_highz1>, xzr
    adc x<leaf4_highz2>, x<leaf4_highneg>, xzr
    adds x<leaf4_highz0>, x<leaf4_highz0>, x<magnitude4>
    adcs x<leaf4_highz1>, x<leaf4_highz1>, x<magnitude5>
    adc x<leaf4_highz2>, x<leaf4_highz2>, xzr
    adds x<leaf4_highz0>, x<leaf4_highz0>, x<magnitude6>
    adcs x<leaf4_highz1>, x<leaf4_highz1>, x<magnitude7>
    adc x<leaf4_highz2>, x<leaf4_highz2>, xzr
    adds x<magnitude5>, x<magnitude5>, x<leaf4_highz0>
    adcs x<magnitude6>, x<magnitude6>, x<leaf4_highz1>
    adc x<magnitude7>, x<magnitude7>, x<leaf4_highz2>
    mul x<leaf4_cross0>, x<leaf4_adiff0>, x<leaf4_bdiff0>
    umulh x<leaf4_cross1>, x<leaf4_adiff0>, x<leaf4_bdiff0>
    mul x<leaf4_cross2>, x<leaf4_adiff1>, x<leaf4_bdiff1>
    umulh x<leaf4_cross3>, x<leaf4_adiff1>, x<leaf4_bdiff1>
    subs x<leaf4_crossda>, x<leaf4_adiff1>, x<leaf4_adiff0>
    csetm x<leaf4_crosssa>, cc
    cneg x<leaf4_crossda>, x<leaf4_crossda>, cc
    subs x<leaf4_crossdb>, x<leaf4_bdiff1>, x<leaf4_bdiff0>
    csetm x<leaf4_crosssb>, cc
    cneg x<leaf4_crossdb>, x<leaf4_crossdb>, cc
    eon x<leaf4_crossneg>, x<leaf4_crosssa>, x<leaf4_crosssb>
    mul x<leaf4_crossz0>, x<leaf4_crossda>, x<leaf4_crossdb>
    umulh x<leaf4_crossz1>, x<leaf4_crossda>, x<leaf4_crossdb>
    eor x<leaf4_crossz0>, x<leaf4_crossz0>, x<leaf4_crossneg>
    eor x<leaf4_crossz1>, x<leaf4_crossz1>, x<leaf4_crossneg>
    and x<leaf4_crossbit>, x<leaf4_crossneg>, #1
    adds x<leaf4_crossz0>, x<leaf4_crossz0>, x<leaf4_crossbit>
    adcs x<leaf4_crossz1>, x<leaf4_crossz1>, xzr
    adc x<leaf4_crossz2>, x<leaf4_crossneg>, xzr
    adds x<leaf4_crossz0>, x<leaf4_crossz0>, x<leaf4_cross0>
    adcs x<leaf4_crossz1>, x<leaf4_crossz1>, x<leaf4_cross1>
    adc x<leaf4_crossz2>, x<leaf4_crossz2>, xzr
    adds x<leaf4_crossz0>, x<leaf4_crossz0>, x<leaf4_cross2>
    adcs x<leaf4_crossz1>, x<leaf4_crossz1>, x<leaf4_cross3>
    adc x<leaf4_crossz2>, x<leaf4_crossz2>, xzr
    adds x<leaf4_cross1>, x<leaf4_cross1>, x<leaf4_crossz0>
    adcs x<leaf4_cross2>, x<leaf4_cross2>, x<leaf4_crossz1>
    adc x<leaf4_cross3>, x<leaf4_cross3>, x<leaf4_crossz2>
    eor x<leaf4_cross0>, x<leaf4_cross0>, x<leaf4_negative>
    eor x<leaf4_cross1>, x<leaf4_cross1>, x<leaf4_negative>
    eor x<leaf4_cross2>, x<leaf4_cross2>, x<leaf4_negative>
    eor x<leaf4_cross3>, x<leaf4_cross3>, x<leaf4_negative>
    and x<leaf4_negbit>, x<leaf4_negative>, #1
    adds x<leaf4_cross0>, x<leaf4_cross0>, x<leaf4_negbit>
    adcs x<leaf4_cross1>, x<leaf4_cross1>, xzr
    adcs x<leaf4_cross2>, x<leaf4_cross2>, xzr
    adcs x<leaf4_cross3>, x<leaf4_cross3>, xzr
    adc x<leaf4_cross4>, x<leaf4_negative>, xzr
    adds x<leaf4_cross0>, x<leaf4_cross0>, x<magnitude0>
    adcs x<leaf4_cross1>, x<leaf4_cross1>, x<magnitude1>
    adcs x<leaf4_cross2>, x<leaf4_cross2>, x<magnitude2>
    adcs x<leaf4_cross3>, x<leaf4_cross3>, x<magnitude3>
    adc x<leaf4_cross4>, x<leaf4_cross4>, xzr
    adds x<leaf4_cross0>, x<leaf4_cross0>, x<magnitude4>
    adcs x<leaf4_cross1>, x<leaf4_cross1>, x<magnitude5>
    adcs x<leaf4_cross2>, x<leaf4_cross2>, x<magnitude6>
    adcs x<leaf4_cross3>, x<leaf4_cross3>, x<magnitude7>
    adc x<leaf4_cross4>, x<leaf4_cross4>, xzr
    adds x<magnitude2>, x<magnitude2>, x<leaf4_cross0>
    adcs x<magnitude3>, x<magnitude3>, x<leaf4_cross1>
    adcs x<magnitude4>, x<magnitude4>, x<leaf4_cross2>
    adcs x<magnitude5>, x<magnitude5>, x<leaf4_cross3>
    adcs x<magnitude6>, x<magnitude6>, x<leaf4_cross4>
    adc x<magnitude7>, x<magnitude7>, xzr
    fmov d<middle0>, x<magnitude0>
    ins v<middle0>.d[1], x<magnitude1>
    fmov d<middle1>, x<magnitude2>
    ins v<middle1>.d[1], x<magnitude3>
    fmov d<middle2>, x<magnitude4>
    ins v<middle2>.d[1], x<magnitude5>
    fmov d<middle3>, x<magnitude6>
    ins v<middle3>.d[1], x<magnitude7>
    ldp x<half_a0>, x<half_a1>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<half_a2>, x<half_a3>, [x1, #80] // @slothy:reads=[field_buffers]
    umov x<half_b0>, v<factor0>.d[0]
    umov x<half_b1>, v<factor0>.d[1]
    umov x<half_b2>, v<factor1>.d[0]
    umov x<half_b3>, v<factor1>.d[1]
    subs x<leaf4_adiff0>, x<half_a2>, x<half_a0>
    sbcs x<leaf4_adiff1>, x<half_a3>, x<half_a1>
    csetm x<leaf4_asign>, cc
    eor x<leaf4_adiff0>, x<leaf4_adiff0>, x<leaf4_asign>
    eor x<leaf4_adiff1>, x<leaf4_adiff1>, x<leaf4_asign>
    and x<leaf4_abit>, x<leaf4_asign>, #1
    adds x<leaf4_adiff0>, x<leaf4_adiff0>, x<leaf4_abit>
    adc x<leaf4_adiff1>, x<leaf4_adiff1>, xzr
    subs x<leaf4_bdiff0>, x<half_b2>, x<half_b0>
    sbcs x<leaf4_bdiff1>, x<half_b3>, x<half_b1>
    csetm x<leaf4_bsign>, cc
    eor x<leaf4_bdiff0>, x<leaf4_bdiff0>, x<leaf4_bsign>
    eor x<leaf4_bdiff1>, x<leaf4_bdiff1>, x<leaf4_bsign>
    and x<leaf4_bbit>, x<leaf4_bsign>, #1
    adds x<leaf4_bdiff0>, x<leaf4_bdiff0>, x<leaf4_bbit>
    adc x<leaf4_bdiff1>, x<leaf4_bdiff1>, xzr
    eon x<leaf4_negative>, x<leaf4_asign>, x<leaf4_bsign>
    mul x<diagonal0>, x<half_a0>, x<half_b0>
    umulh x<diagonal1>, x<half_a0>, x<half_b0>
    mul x<diagonal2>, x<half_a1>, x<half_b1>
    umulh x<diagonal3>, x<half_a1>, x<half_b1>
    subs x<leaf4_lowda>, x<half_a1>, x<half_a0>
    csetm x<leaf4_lowsa>, cc
    cneg x<leaf4_lowda>, x<leaf4_lowda>, cc
    subs x<leaf4_lowdb>, x<half_b1>, x<half_b0>
    csetm x<leaf4_lowsb>, cc
    cneg x<leaf4_lowdb>, x<leaf4_lowdb>, cc
    eon x<leaf4_lowneg>, x<leaf4_lowsa>, x<leaf4_lowsb>
    mul x<leaf4_lowz0>, x<leaf4_lowda>, x<leaf4_lowdb>
    umulh x<leaf4_lowz1>, x<leaf4_lowda>, x<leaf4_lowdb>
    eor x<leaf4_lowz0>, x<leaf4_lowz0>, x<leaf4_lowneg>
    eor x<leaf4_lowz1>, x<leaf4_lowz1>, x<leaf4_lowneg>
    and x<leaf4_lowbit>, x<leaf4_lowneg>, #1
    adds x<leaf4_lowz0>, x<leaf4_lowz0>, x<leaf4_lowbit>
    adcs x<leaf4_lowz1>, x<leaf4_lowz1>, xzr
    adc x<leaf4_lowz2>, x<leaf4_lowneg>, xzr
    adds x<leaf4_lowz0>, x<leaf4_lowz0>, x<diagonal0>
    adcs x<leaf4_lowz1>, x<leaf4_lowz1>, x<diagonal1>
    adc x<leaf4_lowz2>, x<leaf4_lowz2>, xzr
    adds x<leaf4_lowz0>, x<leaf4_lowz0>, x<diagonal2>
    adcs x<leaf4_lowz1>, x<leaf4_lowz1>, x<diagonal3>
    adc x<leaf4_lowz2>, x<leaf4_lowz2>, xzr
    adds x<diagonal1>, x<diagonal1>, x<leaf4_lowz0>
    adcs x<diagonal2>, x<diagonal2>, x<leaf4_lowz1>
    adc x<diagonal3>, x<diagonal3>, x<leaf4_lowz2>
    mul x<diagonal4>, x<half_a2>, x<half_b2>
    umulh x<diagonal5>, x<half_a2>, x<half_b2>
    mul x<diagonal6>, x<half_a3>, x<half_b3>
    umulh x<diagonal7>, x<half_a3>, x<half_b3>
    subs x<leaf4_highda>, x<half_a3>, x<half_a2>
    csetm x<leaf4_highsa>, cc
    cneg x<leaf4_highda>, x<leaf4_highda>, cc
    subs x<leaf4_highdb>, x<half_b3>, x<half_b2>
    csetm x<leaf4_highsb>, cc
    cneg x<leaf4_highdb>, x<leaf4_highdb>, cc
    eon x<leaf4_highneg>, x<leaf4_highsa>, x<leaf4_highsb>
    mul x<leaf4_highz0>, x<leaf4_highda>, x<leaf4_highdb>
    umulh x<leaf4_highz1>, x<leaf4_highda>, x<leaf4_highdb>
    eor x<leaf4_highz0>, x<leaf4_highz0>, x<leaf4_highneg>
    eor x<leaf4_highz1>, x<leaf4_highz1>, x<leaf4_highneg>
    and x<leaf4_highbit>, x<leaf4_highneg>, #1
    adds x<leaf4_highz0>, x<leaf4_highz0>, x<leaf4_highbit>
    adcs x<leaf4_highz1>, x<leaf4_highz1>, xzr
    adc x<leaf4_highz2>, x<leaf4_highneg>, xzr
    adds x<leaf4_highz0>, x<leaf4_highz0>, x<diagonal4>
    adcs x<leaf4_highz1>, x<leaf4_highz1>, x<diagonal5>
    adc x<leaf4_highz2>, x<leaf4_highz2>, xzr
    adds x<leaf4_highz0>, x<leaf4_highz0>, x<diagonal6>
    adcs x<leaf4_highz1>, x<leaf4_highz1>, x<diagonal7>
    adc x<leaf4_highz2>, x<leaf4_highz2>, xzr
    adds x<diagonal5>, x<diagonal5>, x<leaf4_highz0>
    adcs x<diagonal6>, x<diagonal6>, x<leaf4_highz1>
    adc x<diagonal7>, x<diagonal7>, x<leaf4_highz2>
    mul x<leaf4_cross0>, x<leaf4_adiff0>, x<leaf4_bdiff0>
    umulh x<leaf4_cross1>, x<leaf4_adiff0>, x<leaf4_bdiff0>
    mul x<leaf4_cross2>, x<leaf4_adiff1>, x<leaf4_bdiff1>
    umulh x<leaf4_cross3>, x<leaf4_adiff1>, x<leaf4_bdiff1>
    subs x<leaf4_crossda>, x<leaf4_adiff1>, x<leaf4_adiff0>
    csetm x<leaf4_crosssa>, cc
    cneg x<leaf4_crossda>, x<leaf4_crossda>, cc
    subs x<leaf4_crossdb>, x<leaf4_bdiff1>, x<leaf4_bdiff0>
    csetm x<leaf4_crosssb>, cc
    cneg x<leaf4_crossdb>, x<leaf4_crossdb>, cc
    eon x<leaf4_crossneg>, x<leaf4_crosssa>, x<leaf4_crosssb>
    mul x<leaf4_crossz0>, x<leaf4_crossda>, x<leaf4_crossdb>
    umulh x<leaf4_crossz1>, x<leaf4_crossda>, x<leaf4_crossdb>
    eor x<leaf4_crossz0>, x<leaf4_crossz0>, x<leaf4_crossneg>
    eor x<leaf4_crossz1>, x<leaf4_crossz1>, x<leaf4_crossneg>
    and x<leaf4_crossbit>, x<leaf4_crossneg>, #1
    adds x<leaf4_crossz0>, x<leaf4_crossz0>, x<leaf4_crossbit>
    adcs x<leaf4_crossz1>, x<leaf4_crossz1>, xzr
    adc x<leaf4_crossz2>, x<leaf4_crossneg>, xzr
    adds x<leaf4_crossz0>, x<leaf4_crossz0>, x<leaf4_cross0>
    adcs x<leaf4_crossz1>, x<leaf4_crossz1>, x<leaf4_cross1>
    adc x<leaf4_crossz2>, x<leaf4_crossz2>, xzr
    adds x<leaf4_crossz0>, x<leaf4_crossz0>, x<leaf4_cross2>
    adcs x<leaf4_crossz1>, x<leaf4_crossz1>, x<leaf4_cross3>
    adc x<leaf4_crossz2>, x<leaf4_crossz2>, xzr
    adds x<leaf4_cross1>, x<leaf4_cross1>, x<leaf4_crossz0>
    adcs x<leaf4_cross2>, x<leaf4_cross2>, x<leaf4_crossz1>
    adc x<leaf4_cross3>, x<leaf4_cross3>, x<leaf4_crossz2>
    eor x<leaf4_cross0>, x<leaf4_cross0>, x<leaf4_negative>
    eor x<leaf4_cross1>, x<leaf4_cross1>, x<leaf4_negative>
    eor x<leaf4_cross2>, x<leaf4_cross2>, x<leaf4_negative>
    eor x<leaf4_cross3>, x<leaf4_cross3>, x<leaf4_negative>
    and x<leaf4_negbit>, x<leaf4_negative>, #1
    adds x<leaf4_cross0>, x<leaf4_cross0>, x<leaf4_negbit>
    adcs x<leaf4_cross1>, x<leaf4_cross1>, xzr
    adcs x<leaf4_cross2>, x<leaf4_cross2>, xzr
    adcs x<leaf4_cross3>, x<leaf4_cross3>, xzr
    adc x<leaf4_cross4>, x<leaf4_negative>, xzr
    adds x<leaf4_cross0>, x<leaf4_cross0>, x<diagonal0>
    adcs x<leaf4_cross1>, x<leaf4_cross1>, x<diagonal1>
    adcs x<leaf4_cross2>, x<leaf4_cross2>, x<diagonal2>
    adcs x<leaf4_cross3>, x<leaf4_cross3>, x<diagonal3>
    adc x<leaf4_cross4>, x<leaf4_cross4>, xzr
    adds x<leaf4_cross0>, x<leaf4_cross0>, x<diagonal4>
    adcs x<leaf4_cross1>, x<leaf4_cross1>, x<diagonal5>
    adcs x<leaf4_cross2>, x<leaf4_cross2>, x<diagonal6>
    adcs x<leaf4_cross3>, x<leaf4_cross3>, x<diagonal7>
    adc x<leaf4_cross4>, x<leaf4_cross4>, xzr
    adds x<diagonal2>, x<diagonal2>, x<leaf4_cross0>
    adcs x<diagonal3>, x<diagonal3>, x<leaf4_cross1>
    adcs x<diagonal4>, x<diagonal4>, x<leaf4_cross2>
    adcs x<diagonal5>, x<diagonal5>, x<leaf4_cross3>
    adcs x<diagonal6>, x<diagonal6>, x<leaf4_cross4>
    adc x<diagonal7>, x<diagonal7>, xzr
    cmp x<signed_mask>, #1
    umov x<old_middle>, v<middle0>.d[0]
    eor x<old_middle>, x<old_middle>, x<signed_mask>
    adcs x<term>, x<diagonal0>, x<old_middle>
    ins v<middle0>.d[0], x<term>
    mov x<common0>, x<diagonal0>
    umov x<old_middle>, v<middle0>.d[1]
    eor x<old_middle>, x<old_middle>, x<signed_mask>
    adcs x<term>, x<diagonal1>, x<old_middle>
    ins v<middle0>.d[1], x<term>
    mov x<common1>, x<diagonal1>
    umov x<old_middle>, v<middle1>.d[0]
    eor x<old_middle>, x<old_middle>, x<signed_mask>
    adcs x<term>, x<diagonal2>, x<old_middle>
    ins v<middle1>.d[0], x<term>
    mov x<common2>, x<diagonal2>
    umov x<old_middle>, v<middle1>.d[1]
    eor x<old_middle>, x<old_middle>, x<signed_mask>
    adcs x<term>, x<diagonal3>, x<old_middle>
    ins v<middle1>.d[1], x<term>
    mov x<common3>, x<diagonal3>
    umov x<old_middle>, v<middle2>.d[0]
    eor x<old_middle>, x<old_middle>, x<signed_mask>
    adcs x<term>, x<diagonal4>, x<old_middle>
    ins v<middle2>.d[0], x<term>
    fmov d<lowdiag0>, x<diagonal4>
    umov x<old_middle>, v<middle2>.d[1]
    eor x<old_middle>, x<old_middle>, x<signed_mask>
    adcs x<term>, x<diagonal5>, x<old_middle>
    ins v<middle2>.d[1], x<term>
    ins v<lowdiag0>.d[1], x<diagonal5>
    umov x<old_middle>, v<middle3>.d[0]
    eor x<old_middle>, x<old_middle>, x<signed_mask>
    adcs x<term>, x<diagonal6>, x<old_middle>
    ins v<middle3>.d[0], x<term>
    fmov d<lowdiag1>, x<diagonal6>
    umov x<old_middle>, v<middle3>.d[1]
    eor x<old_middle>, x<old_middle>, x<signed_mask>
    adc x<term>, x<diagonal7>, x<old_middle>
    ins v<middle3>.d[1], x<term>
    ins v<lowdiag1>.d[1], x<diagonal7>
    ldp x<half_a0>, x<half_a1>, [x1, #96] // @slothy:reads=[field_buffers]
    ldp x<half_a2>, x<half_a3>, [x1, #112] // @slothy:reads=[field_buffers]
    umov x<half_b0>, v<factor2>.d[0]
    umov x<half_b1>, v<factor2>.d[1]
    umov x<half_b2>, v<factor3>.d[0]
    umov x<half_b3>, v<factor3>.d[1]
    subs x<leaf4_adiff0>, x<half_a2>, x<half_a0>
    sbcs x<leaf4_adiff1>, x<half_a3>, x<half_a1>
    csetm x<leaf4_asign>, cc
    eor x<leaf4_adiff0>, x<leaf4_adiff0>, x<leaf4_asign>
    eor x<leaf4_adiff1>, x<leaf4_adiff1>, x<leaf4_asign>
    and x<leaf4_abit>, x<leaf4_asign>, #1
    adds x<leaf4_adiff0>, x<leaf4_adiff0>, x<leaf4_abit>
    adc x<leaf4_adiff1>, x<leaf4_adiff1>, xzr
    subs x<leaf4_bdiff0>, x<half_b2>, x<half_b0>
    sbcs x<leaf4_bdiff1>, x<half_b3>, x<half_b1>
    csetm x<leaf4_bsign>, cc
    eor x<leaf4_bdiff0>, x<leaf4_bdiff0>, x<leaf4_bsign>
    eor x<leaf4_bdiff1>, x<leaf4_bdiff1>, x<leaf4_bsign>
    and x<leaf4_bbit>, x<leaf4_bsign>, #1
    adds x<leaf4_bdiff0>, x<leaf4_bdiff0>, x<leaf4_bbit>
    adc x<leaf4_bdiff1>, x<leaf4_bdiff1>, xzr
    eon x<leaf4_negative>, x<leaf4_asign>, x<leaf4_bsign>
    mul x<diagonal0>, x<half_a0>, x<half_b0>
    umulh x<diagonal1>, x<half_a0>, x<half_b0>
    mul x<diagonal2>, x<half_a1>, x<half_b1>
    umulh x<diagonal3>, x<half_a1>, x<half_b1>
    subs x<leaf4_lowda>, x<half_a1>, x<half_a0>
    csetm x<leaf4_lowsa>, cc
    cneg x<leaf4_lowda>, x<leaf4_lowda>, cc
    subs x<leaf4_lowdb>, x<half_b1>, x<half_b0>
    csetm x<leaf4_lowsb>, cc
    cneg x<leaf4_lowdb>, x<leaf4_lowdb>, cc
    eon x<leaf4_lowneg>, x<leaf4_lowsa>, x<leaf4_lowsb>
    mul x<leaf4_lowz0>, x<leaf4_lowda>, x<leaf4_lowdb>
    umulh x<leaf4_lowz1>, x<leaf4_lowda>, x<leaf4_lowdb>
    eor x<leaf4_lowz0>, x<leaf4_lowz0>, x<leaf4_lowneg>
    eor x<leaf4_lowz1>, x<leaf4_lowz1>, x<leaf4_lowneg>
    and x<leaf4_lowbit>, x<leaf4_lowneg>, #1
    adds x<leaf4_lowz0>, x<leaf4_lowz0>, x<leaf4_lowbit>
    adcs x<leaf4_lowz1>, x<leaf4_lowz1>, xzr
    adc x<leaf4_lowz2>, x<leaf4_lowneg>, xzr
    adds x<leaf4_lowz0>, x<leaf4_lowz0>, x<diagonal0>
    adcs x<leaf4_lowz1>, x<leaf4_lowz1>, x<diagonal1>
    adc x<leaf4_lowz2>, x<leaf4_lowz2>, xzr
    adds x<leaf4_lowz0>, x<leaf4_lowz0>, x<diagonal2>
    adcs x<leaf4_lowz1>, x<leaf4_lowz1>, x<diagonal3>
    adc x<leaf4_lowz2>, x<leaf4_lowz2>, xzr
    adds x<diagonal1>, x<diagonal1>, x<leaf4_lowz0>
    adcs x<diagonal2>, x<diagonal2>, x<leaf4_lowz1>
    adc x<diagonal3>, x<diagonal3>, x<leaf4_lowz2>
    mul x<diagonal4>, x<half_a2>, x<half_b2>
    umulh x<diagonal5>, x<half_a2>, x<half_b2>
    mul x<diagonal6>, x<half_a3>, x<half_b3>
    umulh x<diagonal7>, x<half_a3>, x<half_b3>
    subs x<leaf4_highda>, x<half_a3>, x<half_a2>
    csetm x<leaf4_highsa>, cc
    cneg x<leaf4_highda>, x<leaf4_highda>, cc
    subs x<leaf4_highdb>, x<half_b3>, x<half_b2>
    csetm x<leaf4_highsb>, cc
    cneg x<leaf4_highdb>, x<leaf4_highdb>, cc
    eon x<leaf4_highneg>, x<leaf4_highsa>, x<leaf4_highsb>
    mul x<leaf4_highz0>, x<leaf4_highda>, x<leaf4_highdb>
    umulh x<leaf4_highz1>, x<leaf4_highda>, x<leaf4_highdb>
    eor x<leaf4_highz0>, x<leaf4_highz0>, x<leaf4_highneg>
    eor x<leaf4_highz1>, x<leaf4_highz1>, x<leaf4_highneg>
    and x<leaf4_highbit>, x<leaf4_highneg>, #1
    adds x<leaf4_highz0>, x<leaf4_highz0>, x<leaf4_highbit>
    adcs x<leaf4_highz1>, x<leaf4_highz1>, xzr
    adc x<leaf4_highz2>, x<leaf4_highneg>, xzr
    adds x<leaf4_highz0>, x<leaf4_highz0>, x<diagonal4>
    adcs x<leaf4_highz1>, x<leaf4_highz1>, x<diagonal5>
    adc x<leaf4_highz2>, x<leaf4_highz2>, xzr
    adds x<leaf4_highz0>, x<leaf4_highz0>, x<diagonal6>
    adcs x<leaf4_highz1>, x<leaf4_highz1>, x<diagonal7>
    adc x<leaf4_highz2>, x<leaf4_highz2>, xzr
    adds x<diagonal5>, x<diagonal5>, x<leaf4_highz0>
    adcs x<diagonal6>, x<diagonal6>, x<leaf4_highz1>
    adc x<diagonal7>, x<diagonal7>, x<leaf4_highz2>
    mul x<leaf4_cross0>, x<leaf4_adiff0>, x<leaf4_bdiff0>
    umulh x<leaf4_cross1>, x<leaf4_adiff0>, x<leaf4_bdiff0>
    mul x<leaf4_cross2>, x<leaf4_adiff1>, x<leaf4_bdiff1>
    umulh x<leaf4_cross3>, x<leaf4_adiff1>, x<leaf4_bdiff1>
    subs x<leaf4_crossda>, x<leaf4_adiff1>, x<leaf4_adiff0>
    csetm x<leaf4_crosssa>, cc
    cneg x<leaf4_crossda>, x<leaf4_crossda>, cc
    subs x<leaf4_crossdb>, x<leaf4_bdiff1>, x<leaf4_bdiff0>
    csetm x<leaf4_crosssb>, cc
    cneg x<leaf4_crossdb>, x<leaf4_crossdb>, cc
    eon x<leaf4_crossneg>, x<leaf4_crosssa>, x<leaf4_crosssb>
    mul x<leaf4_crossz0>, x<leaf4_crossda>, x<leaf4_crossdb>
    umulh x<leaf4_crossz1>, x<leaf4_crossda>, x<leaf4_crossdb>
    eor x<leaf4_crossz0>, x<leaf4_crossz0>, x<leaf4_crossneg>
    eor x<leaf4_crossz1>, x<leaf4_crossz1>, x<leaf4_crossneg>
    and x<leaf4_crossbit>, x<leaf4_crossneg>, #1
    adds x<leaf4_crossz0>, x<leaf4_crossz0>, x<leaf4_crossbit>
    adcs x<leaf4_crossz1>, x<leaf4_crossz1>, xzr
    adc x<leaf4_crossz2>, x<leaf4_crossneg>, xzr
    adds x<leaf4_crossz0>, x<leaf4_crossz0>, x<leaf4_cross0>
    adcs x<leaf4_crossz1>, x<leaf4_crossz1>, x<leaf4_cross1>
    adc x<leaf4_crossz2>, x<leaf4_crossz2>, xzr
    adds x<leaf4_crossz0>, x<leaf4_crossz0>, x<leaf4_cross2>
    adcs x<leaf4_crossz1>, x<leaf4_crossz1>, x<leaf4_cross3>
    adc x<leaf4_crossz2>, x<leaf4_crossz2>, xzr
    adds x<leaf4_cross1>, x<leaf4_cross1>, x<leaf4_crossz0>
    adcs x<leaf4_cross2>, x<leaf4_cross2>, x<leaf4_crossz1>
    adc x<leaf4_cross3>, x<leaf4_cross3>, x<leaf4_crossz2>
    eor x<leaf4_cross0>, x<leaf4_cross0>, x<leaf4_negative>
    eor x<leaf4_cross1>, x<leaf4_cross1>, x<leaf4_negative>
    eor x<leaf4_cross2>, x<leaf4_cross2>, x<leaf4_negative>
    eor x<leaf4_cross3>, x<leaf4_cross3>, x<leaf4_negative>
    and x<leaf4_negbit>, x<leaf4_negative>, #1
    adds x<leaf4_cross0>, x<leaf4_cross0>, x<leaf4_negbit>
    adcs x<leaf4_cross1>, x<leaf4_cross1>, xzr
    adcs x<leaf4_cross2>, x<leaf4_cross2>, xzr
    adcs x<leaf4_cross3>, x<leaf4_cross3>, xzr
    adc x<leaf4_cross4>, x<leaf4_negative>, xzr
    adds x<leaf4_cross0>, x<leaf4_cross0>, x<diagonal0>
    adcs x<leaf4_cross1>, x<leaf4_cross1>, x<diagonal1>
    adcs x<leaf4_cross2>, x<leaf4_cross2>, x<diagonal2>
    adcs x<leaf4_cross3>, x<leaf4_cross3>, x<diagonal3>
    adc x<leaf4_cross4>, x<leaf4_cross4>, xzr
    adds x<leaf4_cross0>, x<leaf4_cross0>, x<diagonal4>
    adcs x<leaf4_cross1>, x<leaf4_cross1>, x<diagonal5>
    adcs x<leaf4_cross2>, x<leaf4_cross2>, x<diagonal6>
    adcs x<leaf4_cross3>, x<leaf4_cross3>, x<diagonal7>
    adc x<leaf4_cross4>, x<leaf4_cross4>, xzr
    adds x<diagonal2>, x<diagonal2>, x<leaf4_cross0>
    adcs x<diagonal3>, x<diagonal3>, x<leaf4_cross1>
    adcs x<diagonal4>, x<diagonal4>, x<leaf4_cross2>
    adcs x<diagonal5>, x<diagonal5>, x<leaf4_cross3>
    adcs x<diagonal6>, x<diagonal6>, x<leaf4_cross4>
    adc x<diagonal7>, x<diagonal7>, xzr
    umov x<old_middle>, v<middle0>.d[0]
    adds x<term>, x<diagonal0>, x<old_middle>
    ins v<middle0>.d[0], x<term>
    umov x<old_middle>, v<middle0>.d[1]
    adcs x<term>, x<diagonal1>, x<old_middle>
    ins v<middle0>.d[1], x<term>
    umov x<old_middle>, v<middle1>.d[0]
    adcs x<term>, x<diagonal2>, x<old_middle>
    ins v<middle1>.d[0], x<term>
    umov x<old_middle>, v<middle1>.d[1]
    adcs x<term>, x<diagonal3>, x<old_middle>
    ins v<middle1>.d[1], x<term>
    umov x<old_middle>, v<middle2>.d[0]
    adcs x<term>, x<diagonal4>, x<old_middle>
    ins v<middle2>.d[0], x<term>
    umov x<old_middle>, v<middle2>.d[1]
    adcs x<term>, x<diagonal5>, x<old_middle>
    ins v<middle2>.d[1], x<term>
    umov x<old_middle>, v<middle3>.d[0]
    adcs x<term>, x<diagonal6>, x<old_middle>
    ins v<middle3>.d[0], x<term>
    umov x<old_middle>, v<middle3>.d[1]
    adc x<term>, x<diagonal7>, x<old_middle>
    ins v<middle3>.d[1], x<term>
    umov x<diagonal_low>, v<lowdiag0>.d[0]
    umov x<part>, v<middle0>.d[0]
    adds x<low_word>, x<diagonal_low>, x<part>
    mov x<common4>, x<low_word>
    umov x<diagonal_low>, v<lowdiag0>.d[1]
    umov x<part>, v<middle0>.d[1]
    adcs x<low_word>, x<diagonal_low>, x<part>
    mov x<common5>, x<low_word>
    umov x<diagonal_low>, v<lowdiag1>.d[0]
    umov x<part>, v<middle1>.d[0]
    adcs x<low_word>, x<diagonal_low>, x<part>
    mov x<common6>, x<low_word>
    umov x<diagonal_low>, v<lowdiag1>.d[1]
    umov x<part>, v<middle1>.d[1]
    adcs x<low_word>, x<diagonal_low>, x<part>
    mov x<common7>, x<low_word>
    umov x<part>, v<middle2>.d[0]
    adcs x<common8>, x<diagonal0>, x<part>
    umov x<part>, v<middle2>.d[1]
    adcs x<common9>, x<diagonal1>, x<part>
    umov x<part>, v<middle3>.d[0]
    adcs x<common10>, x<diagonal2>, x<part>
    umov x<part>, v<middle3>.d[1]
    adcs x<common11>, x<diagonal3>, x<part>
    adcs x<common12>, x<diagonal4>, xzr
    adcs x<common13>, x<diagonal5>, xzr
    adcs x<common14>, x<diagonal6>, xzr
    adc x<common15>, x<diagonal7>, xzr
    and x<common_slice>, x<common0>, #0xfffffffffffffff
    dup v16.2d, x<common_slice>
    extr x<common_slice>, x<common1>, x<common0>, #60
    and x<common_slice>, x<common_slice>, #0xfffffffffffffff
    dup v17.2d, x<common_slice>
    extr x<common_slice>, x<common2>, x<common1>, #56
    and x<common_slice>, x<common_slice>, #0xfffffffffffffff
    dup v18.2d, x<common_slice>
    extr x<common_slice>, x<common3>, x<common2>, #52
    and x<common_slice>, x<common_slice>, #0xfffffffffffffff
    dup v19.2d, x<common_slice>
    extr x<common_slice>, x<common4>, x<common3>, #48
    and x<common_slice>, x<common_slice>, #0xfffffffffffffff
    dup v20.2d, x<common_slice>
    extr x<common_slice>, x<common5>, x<common4>, #44
    and x<common_slice>, x<common_slice>, #0xfffffffffffffff
    dup v21.2d, x<common_slice>
    extr x<common_slice>, x<common6>, x<common5>, #40
    and x<common_slice>, x<common_slice>, #0xfffffffffffffff
    dup v22.2d, x<common_slice>
    extr x<common_slice>, x<common7>, x<common6>, #36
    and x<common_slice>, x<common_slice>, #0xfffffffffffffff
    dup v23.2d, x<common_slice>
    extr x<common_slice>, x<common8>, x<common7>, #32
    and x<common_slice>, x<common_slice>, #0xfffffffffffffff
    mov x<unit>, #0x100000000
    add x<biased_part>, x<common_slice>, x<unit>
    dup v24.2d, x<biased_part>
    extr x<common_slice>, x<common9>, x<common8>, #28
    and x<common_slice>, x<common_slice>, #0xfffffffffffffff
    dup v25.2d, x<common_slice>
    extr x<common_slice>, x<common10>, x<common9>, #24
    and x<common_slice>, x<common_slice>, #0xfffffffffffffff
    dup v26.2d, x<common_slice>
    extr x<common_slice>, x<common11>, x<common10>, #20
    and x<common_slice>, x<common_slice>, #0xfffffffffffffff
    dup v27.2d, x<common_slice>
    extr x<common_slice>, x<common12>, x<common11>, #16
    and x<common_slice>, x<common_slice>, #0xfffffffffffffff
    dup v28.2d, x<common_slice>
    extr x<common_slice>, x<common13>, x<common12>, #12
    and x<common_slice>, x<common_slice>, #0xfffffffffffffff
    dup v29.2d, x<common_slice>
    extr x<common_slice>, x<common14>, x<common13>, #8
    and x<common_slice>, x<common_slice>, #0xfffffffffffffff
    dup v30.2d, x<common_slice>
    lsr x<common_slice>, x<common14>, #4
    dup v31.2d, x<common_slice>
    dup v15.2d, x<common15>
    ldp x<slot_br0>, x<slot_br1>, [x2, #128] // @slothy:reads=[field_buffers]
    ldp x<slot_br2>, x<slot_br3>, [x2, #144] // @slothy:reads=[field_buffers]
    ldp x<slot_br4>, x<slot_br5>, [x2, #160] // @slothy:reads=[field_buffers]
    ldp x<slot_br6>, x<slot_br7>, [x2, #176] // @slothy:reads=[field_buffers]
    ldp x<slot_br_imag0>, x<slot_br_imag1>, [x2, #192] // @slothy:reads=[field_buffers]
    ldp x<slot_br_imag2>, x<slot_br_imag3>, [x2, #208] // @slothy:reads=[field_buffers]
    ldp x<slot_br_imag4>, x<slot_br_imag5>, [x2, #224] // @slothy:reads=[field_buffers]
    ldp x<slot_br_imag6>, x<slot_br_imag7>, [x2, #240] // @slothy:reads=[field_buffers]
    mov x<lift_top>, #0x360000000000000
    subs x<slot_br0>, x<slot_br0>, #2
    sbcs x<slot_br1>, x<slot_br1>, xzr
    sbcs x<slot_br2>, x<slot_br2>, xzr
    sbcs x<slot_br3>, x<slot_br3>, xzr
    sbcs x<slot_br4>, x<slot_br4>, xzr
    sbcs x<slot_br5>, x<slot_br5>, xzr
    sbcs x<slot_br6>, x<slot_br6>, xzr
    sbc x<slot_br7>, x<slot_br7>, xzr
    add x<slot_br7>, x<slot_br7>, x<lift_top>
    subs x<slot_br0>, x<slot_br0>, x<slot_br_imag0>
    sbcs x<slot_br1>, x<slot_br1>, x<slot_br_imag1>
    sbcs x<slot_br2>, x<slot_br2>, x<slot_br_imag2>
    sbcs x<slot_br3>, x<slot_br3>, x<slot_br_imag3>
    sbcs x<slot_br4>, x<slot_br4>, x<slot_br_imag4>
    sbcs x<slot_br5>, x<slot_br5>, x<slot_br_imag5>
    sbcs x<slot_br6>, x<slot_br6>, x<slot_br_imag6>
    sbc x<slot_br7>, x<slot_br7>, x<slot_br_imag7>
    fmov d<factor0>, x<slot_br0>
    ins v<factor0>.d[1], x<slot_br1>
    fmov d<factor1>, x<slot_br2>
    ins v<factor1>.d[1], x<slot_br3>
    fmov d<factor2>, x<slot_br4>
    ins v<factor2>.d[1], x<slot_br5>
    fmov d<factor3>, x<slot_br6>
    ins v<factor3>.d[1], x<slot_br7>
    subs x<db0>, x<slot_br0>, x<slot_br4>
    sbcs x<db1>, x<slot_br1>, x<slot_br5>
    sbcs x<db2>, x<slot_br2>, x<slot_br6>
    sbcs x<db3>, x<slot_br3>, x<slot_br7>
    csetm x<db_mask>, cc
    eor x<db0>, x<db0>, x<db_mask>
    eor x<db1>, x<db1>, x<db_mask>
    eor x<db2>, x<db2>, x<db_mask>
    eor x<db3>, x<db3>, x<db_mask>
    cmp x<db_mask>, #1
    adcs x<db0>, x<db0>, xzr
    adcs x<db1>, x<db1>, xzr
    adcs x<db2>, x<db2>, xzr
    adc x<db3>, x<db3>, xzr
    ldp x<a0>, x<a1>, [x1, #192] // @slothy:reads=[field_buffers]
    ldp x<a2>, x<a3>, [x1, #208] // @slothy:reads=[field_buffers]
    ldp x<a4>, x<a5>, [x1, #224] // @slothy:reads=[field_buffers]
    ldp x<a6>, x<a7>, [x1, #240] // @slothy:reads=[field_buffers]
    subs x<da0>, x<a4>, x<a0>
    sbcs x<da1>, x<a5>, x<a1>
    sbcs x<da2>, x<a6>, x<a2>
    sbcs x<da3>, x<a7>, x<a3>
    csetm x<da_mask>, cc
    eor x<da0>, x<da0>, x<da_mask>
    eor x<da1>, x<da1>, x<da_mask>
    eor x<da2>, x<da2>, x<da_mask>
    eor x<da3>, x<da3>, x<da_mask>
    cmp x<da_mask>, #1
    adcs x<da0>, x<da0>, xzr
    adcs x<da1>, x<da1>, xzr
    adcs x<da2>, x<da2>, xzr
    adc x<da3>, x<da3>, xzr
    eor x<signed_mask>, x<da_mask>, x<db_mask>
    subs x<leaf4_adiff0>, x<da2>, x<da0>
    sbcs x<leaf4_adiff1>, x<da3>, x<da1>
    csetm x<leaf4_asign>, cc
    eor x<leaf4_adiff0>, x<leaf4_adiff0>, x<leaf4_asign>
    eor x<leaf4_adiff1>, x<leaf4_adiff1>, x<leaf4_asign>
    and x<leaf4_abit>, x<leaf4_asign>, #1
    adds x<leaf4_adiff0>, x<leaf4_adiff0>, x<leaf4_abit>
    adc x<leaf4_adiff1>, x<leaf4_adiff1>, xzr
    subs x<leaf4_bdiff0>, x<db2>, x<db0>
    sbcs x<leaf4_bdiff1>, x<db3>, x<db1>
    csetm x<leaf4_bsign>, cc
    eor x<leaf4_bdiff0>, x<leaf4_bdiff0>, x<leaf4_bsign>
    eor x<leaf4_bdiff1>, x<leaf4_bdiff1>, x<leaf4_bsign>
    and x<leaf4_bbit>, x<leaf4_bsign>, #1
    adds x<leaf4_bdiff0>, x<leaf4_bdiff0>, x<leaf4_bbit>
    adc x<leaf4_bdiff1>, x<leaf4_bdiff1>, xzr
    eon x<leaf4_negative>, x<leaf4_asign>, x<leaf4_bsign>
    mul x<magnitude0>, x<da0>, x<db0>
    umulh x<magnitude1>, x<da0>, x<db0>
    mul x<magnitude2>, x<da1>, x<db1>
    umulh x<magnitude3>, x<da1>, x<db1>
    subs x<leaf4_lowda>, x<da1>, x<da0>
    csetm x<leaf4_lowsa>, cc
    cneg x<leaf4_lowda>, x<leaf4_lowda>, cc
    subs x<leaf4_lowdb>, x<db1>, x<db0>
    csetm x<leaf4_lowsb>, cc
    cneg x<leaf4_lowdb>, x<leaf4_lowdb>, cc
    eon x<leaf4_lowneg>, x<leaf4_lowsa>, x<leaf4_lowsb>
    mul x<leaf4_lowz0>, x<leaf4_lowda>, x<leaf4_lowdb>
    umulh x<leaf4_lowz1>, x<leaf4_lowda>, x<leaf4_lowdb>
    eor x<leaf4_lowz0>, x<leaf4_lowz0>, x<leaf4_lowneg>
    eor x<leaf4_lowz1>, x<leaf4_lowz1>, x<leaf4_lowneg>
    and x<leaf4_lowbit>, x<leaf4_lowneg>, #1
    adds x<leaf4_lowz0>, x<leaf4_lowz0>, x<leaf4_lowbit>
    adcs x<leaf4_lowz1>, x<leaf4_lowz1>, xzr
    adc x<leaf4_lowz2>, x<leaf4_lowneg>, xzr
    adds x<leaf4_lowz0>, x<leaf4_lowz0>, x<magnitude0>
    adcs x<leaf4_lowz1>, x<leaf4_lowz1>, x<magnitude1>
    adc x<leaf4_lowz2>, x<leaf4_lowz2>, xzr
    adds x<leaf4_lowz0>, x<leaf4_lowz0>, x<magnitude2>
    adcs x<leaf4_lowz1>, x<leaf4_lowz1>, x<magnitude3>
    adc x<leaf4_lowz2>, x<leaf4_lowz2>, xzr
    adds x<magnitude1>, x<magnitude1>, x<leaf4_lowz0>
    adcs x<magnitude2>, x<magnitude2>, x<leaf4_lowz1>
    adc x<magnitude3>, x<magnitude3>, x<leaf4_lowz2>
    mul x<magnitude4>, x<da2>, x<db2>
    umulh x<magnitude5>, x<da2>, x<db2>
    mul x<magnitude6>, x<da3>, x<db3>
    umulh x<magnitude7>, x<da3>, x<db3>
    subs x<leaf4_highda>, x<da3>, x<da2>
    csetm x<leaf4_highsa>, cc
    cneg x<leaf4_highda>, x<leaf4_highda>, cc
    subs x<leaf4_highdb>, x<db3>, x<db2>
    csetm x<leaf4_highsb>, cc
    cneg x<leaf4_highdb>, x<leaf4_highdb>, cc
    eon x<leaf4_highneg>, x<leaf4_highsa>, x<leaf4_highsb>
    mul x<leaf4_highz0>, x<leaf4_highda>, x<leaf4_highdb>
    umulh x<leaf4_highz1>, x<leaf4_highda>, x<leaf4_highdb>
    eor x<leaf4_highz0>, x<leaf4_highz0>, x<leaf4_highneg>
    eor x<leaf4_highz1>, x<leaf4_highz1>, x<leaf4_highneg>
    and x<leaf4_highbit>, x<leaf4_highneg>, #1
    adds x<leaf4_highz0>, x<leaf4_highz0>, x<leaf4_highbit>
    adcs x<leaf4_highz1>, x<leaf4_highz1>, xzr
    adc x<leaf4_highz2>, x<leaf4_highneg>, xzr
    adds x<leaf4_highz0>, x<leaf4_highz0>, x<magnitude4>
    adcs x<leaf4_highz1>, x<leaf4_highz1>, x<magnitude5>
    adc x<leaf4_highz2>, x<leaf4_highz2>, xzr
    adds x<leaf4_highz0>, x<leaf4_highz0>, x<magnitude6>
    adcs x<leaf4_highz1>, x<leaf4_highz1>, x<magnitude7>
    adc x<leaf4_highz2>, x<leaf4_highz2>, xzr
    adds x<magnitude5>, x<magnitude5>, x<leaf4_highz0>
    adcs x<magnitude6>, x<magnitude6>, x<leaf4_highz1>
    adc x<magnitude7>, x<magnitude7>, x<leaf4_highz2>
    mul x<leaf4_cross0>, x<leaf4_adiff0>, x<leaf4_bdiff0>
    umulh x<leaf4_cross1>, x<leaf4_adiff0>, x<leaf4_bdiff0>
    mul x<leaf4_cross2>, x<leaf4_adiff1>, x<leaf4_bdiff1>
    umulh x<leaf4_cross3>, x<leaf4_adiff1>, x<leaf4_bdiff1>
    subs x<leaf4_crossda>, x<leaf4_adiff1>, x<leaf4_adiff0>
    csetm x<leaf4_crosssa>, cc
    cneg x<leaf4_crossda>, x<leaf4_crossda>, cc
    subs x<leaf4_crossdb>, x<leaf4_bdiff1>, x<leaf4_bdiff0>
    csetm x<leaf4_crosssb>, cc
    cneg x<leaf4_crossdb>, x<leaf4_crossdb>, cc
    eon x<leaf4_crossneg>, x<leaf4_crosssa>, x<leaf4_crosssb>
    mul x<leaf4_crossz0>, x<leaf4_crossda>, x<leaf4_crossdb>
    umulh x<leaf4_crossz1>, x<leaf4_crossda>, x<leaf4_crossdb>
    eor x<leaf4_crossz0>, x<leaf4_crossz0>, x<leaf4_crossneg>
    eor x<leaf4_crossz1>, x<leaf4_crossz1>, x<leaf4_crossneg>
    and x<leaf4_crossbit>, x<leaf4_crossneg>, #1
    adds x<leaf4_crossz0>, x<leaf4_crossz0>, x<leaf4_crossbit>
    adcs x<leaf4_crossz1>, x<leaf4_crossz1>, xzr
    adc x<leaf4_crossz2>, x<leaf4_crossneg>, xzr
    adds x<leaf4_crossz0>, x<leaf4_crossz0>, x<leaf4_cross0>
    adcs x<leaf4_crossz1>, x<leaf4_crossz1>, x<leaf4_cross1>
    adc x<leaf4_crossz2>, x<leaf4_crossz2>, xzr
    adds x<leaf4_crossz0>, x<leaf4_crossz0>, x<leaf4_cross2>
    adcs x<leaf4_crossz1>, x<leaf4_crossz1>, x<leaf4_cross3>
    adc x<leaf4_crossz2>, x<leaf4_crossz2>, xzr
    adds x<leaf4_cross1>, x<leaf4_cross1>, x<leaf4_crossz0>
    adcs x<leaf4_cross2>, x<leaf4_cross2>, x<leaf4_crossz1>
    adc x<leaf4_cross3>, x<leaf4_cross3>, x<leaf4_crossz2>
    eor x<leaf4_cross0>, x<leaf4_cross0>, x<leaf4_negative>
    eor x<leaf4_cross1>, x<leaf4_cross1>, x<leaf4_negative>
    eor x<leaf4_cross2>, x<leaf4_cross2>, x<leaf4_negative>
    eor x<leaf4_cross3>, x<leaf4_cross3>, x<leaf4_negative>
    and x<leaf4_negbit>, x<leaf4_negative>, #1
    adds x<leaf4_cross0>, x<leaf4_cross0>, x<leaf4_negbit>
    adcs x<leaf4_cross1>, x<leaf4_cross1>, xzr
    adcs x<leaf4_cross2>, x<leaf4_cross2>, xzr
    adcs x<leaf4_cross3>, x<leaf4_cross3>, xzr
    adc x<leaf4_cross4>, x<leaf4_negative>, xzr
    adds x<leaf4_cross0>, x<leaf4_cross0>, x<magnitude0>
    adcs x<leaf4_cross1>, x<leaf4_cross1>, x<magnitude1>
    adcs x<leaf4_cross2>, x<leaf4_cross2>, x<magnitude2>
    adcs x<leaf4_cross3>, x<leaf4_cross3>, x<magnitude3>
    adc x<leaf4_cross4>, x<leaf4_cross4>, xzr
    adds x<leaf4_cross0>, x<leaf4_cross0>, x<magnitude4>
    adcs x<leaf4_cross1>, x<leaf4_cross1>, x<magnitude5>
    adcs x<leaf4_cross2>, x<leaf4_cross2>, x<magnitude6>
    adcs x<leaf4_cross3>, x<leaf4_cross3>, x<magnitude7>
    adc x<leaf4_cross4>, x<leaf4_cross4>, xzr
    adds x<magnitude2>, x<magnitude2>, x<leaf4_cross0>
    adcs x<magnitude3>, x<magnitude3>, x<leaf4_cross1>
    adcs x<magnitude4>, x<magnitude4>, x<leaf4_cross2>
    adcs x<magnitude5>, x<magnitude5>, x<leaf4_cross3>
    adcs x<magnitude6>, x<magnitude6>, x<leaf4_cross4>
    adc x<magnitude7>, x<magnitude7>, xzr
    fmov d<middle0>, x<magnitude0>
    ins v<middle0>.d[1], x<magnitude1>
    fmov d<middle1>, x<magnitude2>
    ins v<middle1>.d[1], x<magnitude3>
    fmov d<middle2>, x<magnitude4>
    ins v<middle2>.d[1], x<magnitude5>
    fmov d<middle3>, x<magnitude6>
    ins v<middle3>.d[1], x<magnitude7>
    ldp x<half_a0>, x<half_a1>, [x1, #192] // @slothy:reads=[field_buffers]
    ldp x<half_a2>, x<half_a3>, [x1, #208] // @slothy:reads=[field_buffers]
    umov x<half_b0>, v<factor0>.d[0]
    umov x<half_b1>, v<factor0>.d[1]
    umov x<half_b2>, v<factor1>.d[0]
    umov x<half_b3>, v<factor1>.d[1]
    subs x<leaf4_adiff0>, x<half_a2>, x<half_a0>
    sbcs x<leaf4_adiff1>, x<half_a3>, x<half_a1>
    csetm x<leaf4_asign>, cc
    eor x<leaf4_adiff0>, x<leaf4_adiff0>, x<leaf4_asign>
    eor x<leaf4_adiff1>, x<leaf4_adiff1>, x<leaf4_asign>
    and x<leaf4_abit>, x<leaf4_asign>, #1
    adds x<leaf4_adiff0>, x<leaf4_adiff0>, x<leaf4_abit>
    adc x<leaf4_adiff1>, x<leaf4_adiff1>, xzr
    subs x<leaf4_bdiff0>, x<half_b2>, x<half_b0>
    sbcs x<leaf4_bdiff1>, x<half_b3>, x<half_b1>
    csetm x<leaf4_bsign>, cc
    eor x<leaf4_bdiff0>, x<leaf4_bdiff0>, x<leaf4_bsign>
    eor x<leaf4_bdiff1>, x<leaf4_bdiff1>, x<leaf4_bsign>
    and x<leaf4_bbit>, x<leaf4_bsign>, #1
    adds x<leaf4_bdiff0>, x<leaf4_bdiff0>, x<leaf4_bbit>
    adc x<leaf4_bdiff1>, x<leaf4_bdiff1>, xzr
    eon x<leaf4_negative>, x<leaf4_asign>, x<leaf4_bsign>
    mul x<diagonal0>, x<half_a0>, x<half_b0>
    umulh x<diagonal1>, x<half_a0>, x<half_b0>
    mul x<diagonal2>, x<half_a1>, x<half_b1>
    umulh x<diagonal3>, x<half_a1>, x<half_b1>
    subs x<leaf4_lowda>, x<half_a1>, x<half_a0>
    csetm x<leaf4_lowsa>, cc
    cneg x<leaf4_lowda>, x<leaf4_lowda>, cc
    subs x<leaf4_lowdb>, x<half_b1>, x<half_b0>
    csetm x<leaf4_lowsb>, cc
    cneg x<leaf4_lowdb>, x<leaf4_lowdb>, cc
    eon x<leaf4_lowneg>, x<leaf4_lowsa>, x<leaf4_lowsb>
    mul x<leaf4_lowz0>, x<leaf4_lowda>, x<leaf4_lowdb>
    umulh x<leaf4_lowz1>, x<leaf4_lowda>, x<leaf4_lowdb>
    eor x<leaf4_lowz0>, x<leaf4_lowz0>, x<leaf4_lowneg>
    eor x<leaf4_lowz1>, x<leaf4_lowz1>, x<leaf4_lowneg>
    and x<leaf4_lowbit>, x<leaf4_lowneg>, #1
    adds x<leaf4_lowz0>, x<leaf4_lowz0>, x<leaf4_lowbit>
    adcs x<leaf4_lowz1>, x<leaf4_lowz1>, xzr
    adc x<leaf4_lowz2>, x<leaf4_lowneg>, xzr
    adds x<leaf4_lowz0>, x<leaf4_lowz0>, x<diagonal0>
    adcs x<leaf4_lowz1>, x<leaf4_lowz1>, x<diagonal1>
    adc x<leaf4_lowz2>, x<leaf4_lowz2>, xzr
    adds x<leaf4_lowz0>, x<leaf4_lowz0>, x<diagonal2>
    adcs x<leaf4_lowz1>, x<leaf4_lowz1>, x<diagonal3>
    adc x<leaf4_lowz2>, x<leaf4_lowz2>, xzr
    adds x<diagonal1>, x<diagonal1>, x<leaf4_lowz0>
    adcs x<diagonal2>, x<diagonal2>, x<leaf4_lowz1>
    adc x<diagonal3>, x<diagonal3>, x<leaf4_lowz2>
    mul x<diagonal4>, x<half_a2>, x<half_b2>
    umulh x<diagonal5>, x<half_a2>, x<half_b2>
    mul x<diagonal6>, x<half_a3>, x<half_b3>
    umulh x<diagonal7>, x<half_a3>, x<half_b3>
    subs x<leaf4_highda>, x<half_a3>, x<half_a2>
    csetm x<leaf4_highsa>, cc
    cneg x<leaf4_highda>, x<leaf4_highda>, cc
    subs x<leaf4_highdb>, x<half_b3>, x<half_b2>
    csetm x<leaf4_highsb>, cc
    cneg x<leaf4_highdb>, x<leaf4_highdb>, cc
    eon x<leaf4_highneg>, x<leaf4_highsa>, x<leaf4_highsb>
    mul x<leaf4_highz0>, x<leaf4_highda>, x<leaf4_highdb>
    umulh x<leaf4_highz1>, x<leaf4_highda>, x<leaf4_highdb>
    eor x<leaf4_highz0>, x<leaf4_highz0>, x<leaf4_highneg>
    eor x<leaf4_highz1>, x<leaf4_highz1>, x<leaf4_highneg>
    and x<leaf4_highbit>, x<leaf4_highneg>, #1
    adds x<leaf4_highz0>, x<leaf4_highz0>, x<leaf4_highbit>
    adcs x<leaf4_highz1>, x<leaf4_highz1>, xzr
    adc x<leaf4_highz2>, x<leaf4_highneg>, xzr
    adds x<leaf4_highz0>, x<leaf4_highz0>, x<diagonal4>
    adcs x<leaf4_highz1>, x<leaf4_highz1>, x<diagonal5>
    adc x<leaf4_highz2>, x<leaf4_highz2>, xzr
    adds x<leaf4_highz0>, x<leaf4_highz0>, x<diagonal6>
    adcs x<leaf4_highz1>, x<leaf4_highz1>, x<diagonal7>
    adc x<leaf4_highz2>, x<leaf4_highz2>, xzr
    adds x<diagonal5>, x<diagonal5>, x<leaf4_highz0>
    adcs x<diagonal6>, x<diagonal6>, x<leaf4_highz1>
    adc x<diagonal7>, x<diagonal7>, x<leaf4_highz2>
    mul x<leaf4_cross0>, x<leaf4_adiff0>, x<leaf4_bdiff0>
    umulh x<leaf4_cross1>, x<leaf4_adiff0>, x<leaf4_bdiff0>
    mul x<leaf4_cross2>, x<leaf4_adiff1>, x<leaf4_bdiff1>
    umulh x<leaf4_cross3>, x<leaf4_adiff1>, x<leaf4_bdiff1>
    subs x<leaf4_crossda>, x<leaf4_adiff1>, x<leaf4_adiff0>
    csetm x<leaf4_crosssa>, cc
    cneg x<leaf4_crossda>, x<leaf4_crossda>, cc
    subs x<leaf4_crossdb>, x<leaf4_bdiff1>, x<leaf4_bdiff0>
    csetm x<leaf4_crosssb>, cc
    cneg x<leaf4_crossdb>, x<leaf4_crossdb>, cc
    eon x<leaf4_crossneg>, x<leaf4_crosssa>, x<leaf4_crosssb>
    mul x<leaf4_crossz0>, x<leaf4_crossda>, x<leaf4_crossdb>
    umulh x<leaf4_crossz1>, x<leaf4_crossda>, x<leaf4_crossdb>
    eor x<leaf4_crossz0>, x<leaf4_crossz0>, x<leaf4_crossneg>
    eor x<leaf4_crossz1>, x<leaf4_crossz1>, x<leaf4_crossneg>
    and x<leaf4_crossbit>, x<leaf4_crossneg>, #1
    adds x<leaf4_crossz0>, x<leaf4_crossz0>, x<leaf4_crossbit>
    adcs x<leaf4_crossz1>, x<leaf4_crossz1>, xzr
    adc x<leaf4_crossz2>, x<leaf4_crossneg>, xzr
    adds x<leaf4_crossz0>, x<leaf4_crossz0>, x<leaf4_cross0>
    adcs x<leaf4_crossz1>, x<leaf4_crossz1>, x<leaf4_cross1>
    adc x<leaf4_crossz2>, x<leaf4_crossz2>, xzr
    adds x<leaf4_crossz0>, x<leaf4_crossz0>, x<leaf4_cross2>
    adcs x<leaf4_crossz1>, x<leaf4_crossz1>, x<leaf4_cross3>
    adc x<leaf4_crossz2>, x<leaf4_crossz2>, xzr
    adds x<leaf4_cross1>, x<leaf4_cross1>, x<leaf4_crossz0>
    adcs x<leaf4_cross2>, x<leaf4_cross2>, x<leaf4_crossz1>
    adc x<leaf4_cross3>, x<leaf4_cross3>, x<leaf4_crossz2>
    eor x<leaf4_cross0>, x<leaf4_cross0>, x<leaf4_negative>
    eor x<leaf4_cross1>, x<leaf4_cross1>, x<leaf4_negative>
    eor x<leaf4_cross2>, x<leaf4_cross2>, x<leaf4_negative>
    eor x<leaf4_cross3>, x<leaf4_cross3>, x<leaf4_negative>
    and x<leaf4_negbit>, x<leaf4_negative>, #1
    adds x<leaf4_cross0>, x<leaf4_cross0>, x<leaf4_negbit>
    adcs x<leaf4_cross1>, x<leaf4_cross1>, xzr
    adcs x<leaf4_cross2>, x<leaf4_cross2>, xzr
    adcs x<leaf4_cross3>, x<leaf4_cross3>, xzr
    adc x<leaf4_cross4>, x<leaf4_negative>, xzr
    adds x<leaf4_cross0>, x<leaf4_cross0>, x<diagonal0>
    adcs x<leaf4_cross1>, x<leaf4_cross1>, x<diagonal1>
    adcs x<leaf4_cross2>, x<leaf4_cross2>, x<diagonal2>
    adcs x<leaf4_cross3>, x<leaf4_cross3>, x<diagonal3>
    adc x<leaf4_cross4>, x<leaf4_cross4>, xzr
    adds x<leaf4_cross0>, x<leaf4_cross0>, x<diagonal4>
    adcs x<leaf4_cross1>, x<leaf4_cross1>, x<diagonal5>
    adcs x<leaf4_cross2>, x<leaf4_cross2>, x<diagonal6>
    adcs x<leaf4_cross3>, x<leaf4_cross3>, x<diagonal7>
    adc x<leaf4_cross4>, x<leaf4_cross4>, xzr
    adds x<diagonal2>, x<diagonal2>, x<leaf4_cross0>
    adcs x<diagonal3>, x<diagonal3>, x<leaf4_cross1>
    adcs x<diagonal4>, x<diagonal4>, x<leaf4_cross2>
    adcs x<diagonal5>, x<diagonal5>, x<leaf4_cross3>
    adcs x<diagonal6>, x<diagonal6>, x<leaf4_cross4>
    adc x<diagonal7>, x<diagonal7>, xzr
    cmp x<signed_mask>, #1
    umov x<old_middle>, v<middle0>.d[0]
    eor x<old_middle>, x<old_middle>, x<signed_mask>
    adcs x<term>, x<diagonal0>, x<old_middle>
    ins v<middle0>.d[0], x<term>
    mov x<common0>, x<diagonal0>
    umov x<old_middle>, v<middle0>.d[1]
    eor x<old_middle>, x<old_middle>, x<signed_mask>
    adcs x<term>, x<diagonal1>, x<old_middle>
    ins v<middle0>.d[1], x<term>
    mov x<common1>, x<diagonal1>
    umov x<old_middle>, v<middle1>.d[0]
    eor x<old_middle>, x<old_middle>, x<signed_mask>
    adcs x<term>, x<diagonal2>, x<old_middle>
    ins v<middle1>.d[0], x<term>
    mov x<common2>, x<diagonal2>
    umov x<old_middle>, v<middle1>.d[1]
    eor x<old_middle>, x<old_middle>, x<signed_mask>
    adcs x<term>, x<diagonal3>, x<old_middle>
    ins v<middle1>.d[1], x<term>
    mov x<common3>, x<diagonal3>
    umov x<old_middle>, v<middle2>.d[0]
    eor x<old_middle>, x<old_middle>, x<signed_mask>
    adcs x<term>, x<diagonal4>, x<old_middle>
    ins v<middle2>.d[0], x<term>
    fmov d<lowdiag0>, x<diagonal4>
    umov x<old_middle>, v<middle2>.d[1]
    eor x<old_middle>, x<old_middle>, x<signed_mask>
    adcs x<term>, x<diagonal5>, x<old_middle>
    ins v<middle2>.d[1], x<term>
    ins v<lowdiag0>.d[1], x<diagonal5>
    umov x<old_middle>, v<middle3>.d[0]
    eor x<old_middle>, x<old_middle>, x<signed_mask>
    adcs x<term>, x<diagonal6>, x<old_middle>
    ins v<middle3>.d[0], x<term>
    fmov d<lowdiag1>, x<diagonal6>
    umov x<old_middle>, v<middle3>.d[1]
    eor x<old_middle>, x<old_middle>, x<signed_mask>
    adc x<term>, x<diagonal7>, x<old_middle>
    ins v<middle3>.d[1], x<term>
    ins v<lowdiag1>.d[1], x<diagonal7>
    ldp x<half_a0>, x<half_a1>, [x1, #224] // @slothy:reads=[field_buffers]
    ldp x<half_a2>, x<half_a3>, [x1, #240] // @slothy:reads=[field_buffers]
    umov x<half_b0>, v<factor2>.d[0]
    umov x<half_b1>, v<factor2>.d[1]
    umov x<half_b2>, v<factor3>.d[0]
    umov x<half_b3>, v<factor3>.d[1]
    subs x<leaf4_adiff0>, x<half_a2>, x<half_a0>
    sbcs x<leaf4_adiff1>, x<half_a3>, x<half_a1>
    csetm x<leaf4_asign>, cc
    eor x<leaf4_adiff0>, x<leaf4_adiff0>, x<leaf4_asign>
    eor x<leaf4_adiff1>, x<leaf4_adiff1>, x<leaf4_asign>
    and x<leaf4_abit>, x<leaf4_asign>, #1
    adds x<leaf4_adiff0>, x<leaf4_adiff0>, x<leaf4_abit>
    adc x<leaf4_adiff1>, x<leaf4_adiff1>, xzr
    subs x<leaf4_bdiff0>, x<half_b2>, x<half_b0>
    sbcs x<leaf4_bdiff1>, x<half_b3>, x<half_b1>
    csetm x<leaf4_bsign>, cc
    eor x<leaf4_bdiff0>, x<leaf4_bdiff0>, x<leaf4_bsign>
    eor x<leaf4_bdiff1>, x<leaf4_bdiff1>, x<leaf4_bsign>
    and x<leaf4_bbit>, x<leaf4_bsign>, #1
    adds x<leaf4_bdiff0>, x<leaf4_bdiff0>, x<leaf4_bbit>
    adc x<leaf4_bdiff1>, x<leaf4_bdiff1>, xzr
    eon x<leaf4_negative>, x<leaf4_asign>, x<leaf4_bsign>
    mul x<diagonal0>, x<half_a0>, x<half_b0>
    umulh x<diagonal1>, x<half_a0>, x<half_b0>
    mul x<diagonal2>, x<half_a1>, x<half_b1>
    umulh x<diagonal3>, x<half_a1>, x<half_b1>
    subs x<leaf4_lowda>, x<half_a1>, x<half_a0>
    csetm x<leaf4_lowsa>, cc
    cneg x<leaf4_lowda>, x<leaf4_lowda>, cc
    subs x<leaf4_lowdb>, x<half_b1>, x<half_b0>
    csetm x<leaf4_lowsb>, cc
    cneg x<leaf4_lowdb>, x<leaf4_lowdb>, cc
    eon x<leaf4_lowneg>, x<leaf4_lowsa>, x<leaf4_lowsb>
    mul x<leaf4_lowz0>, x<leaf4_lowda>, x<leaf4_lowdb>
    umulh x<leaf4_lowz1>, x<leaf4_lowda>, x<leaf4_lowdb>
    eor x<leaf4_lowz0>, x<leaf4_lowz0>, x<leaf4_lowneg>
    eor x<leaf4_lowz1>, x<leaf4_lowz1>, x<leaf4_lowneg>
    and x<leaf4_lowbit>, x<leaf4_lowneg>, #1
    adds x<leaf4_lowz0>, x<leaf4_lowz0>, x<leaf4_lowbit>
    adcs x<leaf4_lowz1>, x<leaf4_lowz1>, xzr
    adc x<leaf4_lowz2>, x<leaf4_lowneg>, xzr
    adds x<leaf4_lowz0>, x<leaf4_lowz0>, x<diagonal0>
    adcs x<leaf4_lowz1>, x<leaf4_lowz1>, x<diagonal1>
    adc x<leaf4_lowz2>, x<leaf4_lowz2>, xzr
    adds x<leaf4_lowz0>, x<leaf4_lowz0>, x<diagonal2>
    adcs x<leaf4_lowz1>, x<leaf4_lowz1>, x<diagonal3>
    adc x<leaf4_lowz2>, x<leaf4_lowz2>, xzr
    adds x<diagonal1>, x<diagonal1>, x<leaf4_lowz0>
    adcs x<diagonal2>, x<diagonal2>, x<leaf4_lowz1>
    adc x<diagonal3>, x<diagonal3>, x<leaf4_lowz2>
    mul x<diagonal4>, x<half_a2>, x<half_b2>
    umulh x<diagonal5>, x<half_a2>, x<half_b2>
    mul x<diagonal6>, x<half_a3>, x<half_b3>
    umulh x<diagonal7>, x<half_a3>, x<half_b3>
    subs x<leaf4_highda>, x<half_a3>, x<half_a2>
    csetm x<leaf4_highsa>, cc
    cneg x<leaf4_highda>, x<leaf4_highda>, cc
    subs x<leaf4_highdb>, x<half_b3>, x<half_b2>
    csetm x<leaf4_highsb>, cc
    cneg x<leaf4_highdb>, x<leaf4_highdb>, cc
    eon x<leaf4_highneg>, x<leaf4_highsa>, x<leaf4_highsb>
    mul x<leaf4_highz0>, x<leaf4_highda>, x<leaf4_highdb>
    umulh x<leaf4_highz1>, x<leaf4_highda>, x<leaf4_highdb>
    eor x<leaf4_highz0>, x<leaf4_highz0>, x<leaf4_highneg>
    eor x<leaf4_highz1>, x<leaf4_highz1>, x<leaf4_highneg>
    and x<leaf4_highbit>, x<leaf4_highneg>, #1
    adds x<leaf4_highz0>, x<leaf4_highz0>, x<leaf4_highbit>
    adcs x<leaf4_highz1>, x<leaf4_highz1>, xzr
    adc x<leaf4_highz2>, x<leaf4_highneg>, xzr
    adds x<leaf4_highz0>, x<leaf4_highz0>, x<diagonal4>
    adcs x<leaf4_highz1>, x<leaf4_highz1>, x<diagonal5>
    adc x<leaf4_highz2>, x<leaf4_highz2>, xzr
    adds x<leaf4_highz0>, x<leaf4_highz0>, x<diagonal6>
    adcs x<leaf4_highz1>, x<leaf4_highz1>, x<diagonal7>
    adc x<leaf4_highz2>, x<leaf4_highz2>, xzr
    adds x<diagonal5>, x<diagonal5>, x<leaf4_highz0>
    adcs x<diagonal6>, x<diagonal6>, x<leaf4_highz1>
    adc x<diagonal7>, x<diagonal7>, x<leaf4_highz2>
    mul x<leaf4_cross0>, x<leaf4_adiff0>, x<leaf4_bdiff0>
    umulh x<leaf4_cross1>, x<leaf4_adiff0>, x<leaf4_bdiff0>
    mul x<leaf4_cross2>, x<leaf4_adiff1>, x<leaf4_bdiff1>
    umulh x<leaf4_cross3>, x<leaf4_adiff1>, x<leaf4_bdiff1>
    subs x<leaf4_crossda>, x<leaf4_adiff1>, x<leaf4_adiff0>
    csetm x<leaf4_crosssa>, cc
    cneg x<leaf4_crossda>, x<leaf4_crossda>, cc
    subs x<leaf4_crossdb>, x<leaf4_bdiff1>, x<leaf4_bdiff0>
    csetm x<leaf4_crosssb>, cc
    cneg x<leaf4_crossdb>, x<leaf4_crossdb>, cc
    eon x<leaf4_crossneg>, x<leaf4_crosssa>, x<leaf4_crosssb>
    mul x<leaf4_crossz0>, x<leaf4_crossda>, x<leaf4_crossdb>
    umulh x<leaf4_crossz1>, x<leaf4_crossda>, x<leaf4_crossdb>
    eor x<leaf4_crossz0>, x<leaf4_crossz0>, x<leaf4_crossneg>
    eor x<leaf4_crossz1>, x<leaf4_crossz1>, x<leaf4_crossneg>
    and x<leaf4_crossbit>, x<leaf4_crossneg>, #1
    adds x<leaf4_crossz0>, x<leaf4_crossz0>, x<leaf4_crossbit>
    adcs x<leaf4_crossz1>, x<leaf4_crossz1>, xzr
    adc x<leaf4_crossz2>, x<leaf4_crossneg>, xzr
    adds x<leaf4_crossz0>, x<leaf4_crossz0>, x<leaf4_cross0>
    adcs x<leaf4_crossz1>, x<leaf4_crossz1>, x<leaf4_cross1>
    adc x<leaf4_crossz2>, x<leaf4_crossz2>, xzr
    adds x<leaf4_crossz0>, x<leaf4_crossz0>, x<leaf4_cross2>
    adcs x<leaf4_crossz1>, x<leaf4_crossz1>, x<leaf4_cross3>
    adc x<leaf4_crossz2>, x<leaf4_crossz2>, xzr
    adds x<leaf4_cross1>, x<leaf4_cross1>, x<leaf4_crossz0>
    adcs x<leaf4_cross2>, x<leaf4_cross2>, x<leaf4_crossz1>
    adc x<leaf4_cross3>, x<leaf4_cross3>, x<leaf4_crossz2>
    eor x<leaf4_cross0>, x<leaf4_cross0>, x<leaf4_negative>
    eor x<leaf4_cross1>, x<leaf4_cross1>, x<leaf4_negative>
    eor x<leaf4_cross2>, x<leaf4_cross2>, x<leaf4_negative>
    eor x<leaf4_cross3>, x<leaf4_cross3>, x<leaf4_negative>
    and x<leaf4_negbit>, x<leaf4_negative>, #1
    adds x<leaf4_cross0>, x<leaf4_cross0>, x<leaf4_negbit>
    adcs x<leaf4_cross1>, x<leaf4_cross1>, xzr
    adcs x<leaf4_cross2>, x<leaf4_cross2>, xzr
    adcs x<leaf4_cross3>, x<leaf4_cross3>, xzr
    adc x<leaf4_cross4>, x<leaf4_negative>, xzr
    adds x<leaf4_cross0>, x<leaf4_cross0>, x<diagonal0>
    adcs x<leaf4_cross1>, x<leaf4_cross1>, x<diagonal1>
    adcs x<leaf4_cross2>, x<leaf4_cross2>, x<diagonal2>
    adcs x<leaf4_cross3>, x<leaf4_cross3>, x<diagonal3>
    adc x<leaf4_cross4>, x<leaf4_cross4>, xzr
    adds x<leaf4_cross0>, x<leaf4_cross0>, x<diagonal4>
    adcs x<leaf4_cross1>, x<leaf4_cross1>, x<diagonal5>
    adcs x<leaf4_cross2>, x<leaf4_cross2>, x<diagonal6>
    adcs x<leaf4_cross3>, x<leaf4_cross3>, x<diagonal7>
    adc x<leaf4_cross4>, x<leaf4_cross4>, xzr
    adds x<diagonal2>, x<diagonal2>, x<leaf4_cross0>
    adcs x<diagonal3>, x<diagonal3>, x<leaf4_cross1>
    adcs x<diagonal4>, x<diagonal4>, x<leaf4_cross2>
    adcs x<diagonal5>, x<diagonal5>, x<leaf4_cross3>
    adcs x<diagonal6>, x<diagonal6>, x<leaf4_cross4>
    adc x<diagonal7>, x<diagonal7>, xzr
    umov x<old_middle>, v<middle0>.d[0]
    adds x<term>, x<diagonal0>, x<old_middle>
    ins v<middle0>.d[0], x<term>
    umov x<old_middle>, v<middle0>.d[1]
    adcs x<term>, x<diagonal1>, x<old_middle>
    ins v<middle0>.d[1], x<term>
    umov x<old_middle>, v<middle1>.d[0]
    adcs x<term>, x<diagonal2>, x<old_middle>
    ins v<middle1>.d[0], x<term>
    umov x<old_middle>, v<middle1>.d[1]
    adcs x<term>, x<diagonal3>, x<old_middle>
    ins v<middle1>.d[1], x<term>
    umov x<old_middle>, v<middle2>.d[0]
    adcs x<term>, x<diagonal4>, x<old_middle>
    ins v<middle2>.d[0], x<term>
    umov x<old_middle>, v<middle2>.d[1]
    adcs x<term>, x<diagonal5>, x<old_middle>
    ins v<middle2>.d[1], x<term>
    umov x<old_middle>, v<middle3>.d[0]
    adcs x<term>, x<diagonal6>, x<old_middle>
    ins v<middle3>.d[0], x<term>
    umov x<old_middle>, v<middle3>.d[1]
    adc x<term>, x<diagonal7>, x<old_middle>
    ins v<middle3>.d[1], x<term>
    umov x<diagonal_low>, v<lowdiag0>.d[0]
    umov x<part>, v<middle0>.d[0]
    adds x<low_word>, x<diagonal_low>, x<part>
    mov x<common4>, x<low_word>
    umov x<diagonal_low>, v<lowdiag0>.d[1]
    umov x<part>, v<middle0>.d[1]
    adcs x<low_word>, x<diagonal_low>, x<part>
    mov x<common5>, x<low_word>
    umov x<diagonal_low>, v<lowdiag1>.d[0]
    umov x<part>, v<middle1>.d[0]
    adcs x<low_word>, x<diagonal_low>, x<part>
    mov x<common6>, x<low_word>
    umov x<diagonal_low>, v<lowdiag1>.d[1]
    umov x<part>, v<middle1>.d[1]
    adcs x<low_word>, x<diagonal_low>, x<part>
    mov x<common7>, x<low_word>
    umov x<part>, v<middle2>.d[0]
    adcs x<common8>, x<diagonal0>, x<part>
    umov x<part>, v<middle2>.d[1]
    adcs x<common9>, x<diagonal1>, x<part>
    umov x<part>, v<middle3>.d[0]
    adcs x<common10>, x<diagonal2>, x<part>
    umov x<part>, v<middle3>.d[1]
    adcs x<common11>, x<diagonal3>, x<part>
    adcs x<common12>, x<diagonal4>, xzr
    adcs x<common13>, x<diagonal5>, xzr
    adcs x<common14>, x<diagonal6>, xzr
    adc x<common15>, x<diagonal7>, xzr
    and x<common_slice>, x<common0>, #0xfffffffffffffff
    ins v16.d[1], x<common_slice>
    extr x<common_slice>, x<common1>, x<common0>, #60
    and x<common_slice>, x<common_slice>, #0xfffffffffffffff
    ins v17.d[1], x<common_slice>
    extr x<common_slice>, x<common2>, x<common1>, #56
    and x<common_slice>, x<common_slice>, #0xfffffffffffffff
    ins v18.d[1], x<common_slice>
    extr x<common_slice>, x<common3>, x<common2>, #52
    and x<common_slice>, x<common_slice>, #0xfffffffffffffff
    ins v19.d[1], x<common_slice>
    extr x<common_slice>, x<common4>, x<common3>, #48
    and x<common_slice>, x<common_slice>, #0xfffffffffffffff
    ins v20.d[1], x<common_slice>
    extr x<common_slice>, x<common5>, x<common4>, #44
    and x<common_slice>, x<common_slice>, #0xfffffffffffffff
    ins v21.d[1], x<common_slice>
    extr x<common_slice>, x<common6>, x<common5>, #40
    and x<common_slice>, x<common_slice>, #0xfffffffffffffff
    ins v22.d[1], x<common_slice>
    extr x<common_slice>, x<common7>, x<common6>, #36
    and x<common_slice>, x<common_slice>, #0xfffffffffffffff
    ins v23.d[1], x<common_slice>
    extr x<common_slice>, x<common8>, x<common7>, #32
    and x<common_slice>, x<common_slice>, #0xfffffffffffffff
    mov x<unit>, #0x100000000
    add x<biased_part>, x<common_slice>, x<unit>
    ins v24.d[1], x<biased_part>
    movi v<ones>.16b, #255
    ushr v<digit_mask>.4s, v<ones>.4s, #2
    ushr v<chunk_mask>.2d, v<ones>.2d, #4
    mov x<fold_word>, #0x1b00000
    dup v<fold_factor>.4s, w<fold_word>
    uzp1 v<lo32>.4s, v16.4s, v16.4s
    and v<lo32>.16b, v<lo32>.16b, v<digit_mask>.16b
    ushr v<hi32>.2d, v16.2d, #30
    uzp1 v<hi32>.4s, v<hi32>.4s, v<hi32>.4s
    umlal v24.2d, v<lo32>.2s, v<fold_factor>.2s
    umull v<second>.2d, v<hi32>.2s, v<fold_factor>.2s
    usra v<second>.2d, v24.2d, #30
    sli v24.2d, v<second>.2d, #30
    and v16.16b, v24.16b, v<chunk_mask>.16b
    ushr v<fold_carry>.2d, v<second>.2d, #30
    extr x<common_slice>, x<common9>, x<common8>, #28
    and x<common_slice>, x<common_slice>, #0xfffffffffffffff
    ins v25.d[1], x<common_slice>
    uzp1 v<lo32>.4s, v17.4s, v17.4s
    and v<lo32>.16b, v<lo32>.16b, v<digit_mask>.16b
    ushr v<hi32>.2d, v17.2d, #30
    uzp1 v<hi32>.4s, v<hi32>.4s, v<hi32>.4s
    umlal v25.2d, v<lo32>.2s, v<fold_factor>.2s
    add v25.2d, v25.2d, v<fold_carry>.2d
    umull v<second>.2d, v<hi32>.2s, v<fold_factor>.2s
    usra v<second>.2d, v25.2d, #30
    sli v25.2d, v<second>.2d, #30
    and v17.16b, v25.16b, v<chunk_mask>.16b
    ushr v<fold_carry>.2d, v<second>.2d, #30
    extr x<common_slice>, x<common10>, x<common9>, #24
    and x<common_slice>, x<common_slice>, #0xfffffffffffffff
    ins v26.d[1], x<common_slice>
    uzp1 v<lo32>.4s, v18.4s, v18.4s
    and v<lo32>.16b, v<lo32>.16b, v<digit_mask>.16b
    ushr v<hi32>.2d, v18.2d, #30
    uzp1 v<hi32>.4s, v<hi32>.4s, v<hi32>.4s
    umlal v26.2d, v<lo32>.2s, v<fold_factor>.2s
    add v26.2d, v26.2d, v<fold_carry>.2d
    umull v<second>.2d, v<hi32>.2s, v<fold_factor>.2s
    usra v<second>.2d, v26.2d, #30
    sli v26.2d, v<second>.2d, #30
    and v18.16b, v26.16b, v<chunk_mask>.16b
    ushr v<fold_carry>.2d, v<second>.2d, #30
    extr x<common_slice>, x<common11>, x<common10>, #20
    and x<common_slice>, x<common_slice>, #0xfffffffffffffff
    ins v27.d[1], x<common_slice>
    uzp1 v<lo32>.4s, v19.4s, v19.4s
    and v<lo32>.16b, v<lo32>.16b, v<digit_mask>.16b
    ushr v<hi32>.2d, v19.2d, #30
    uzp1 v<hi32>.4s, v<hi32>.4s, v<hi32>.4s
    umlal v27.2d, v<lo32>.2s, v<fold_factor>.2s
    add v27.2d, v27.2d, v<fold_carry>.2d
    umull v<second>.2d, v<hi32>.2s, v<fold_factor>.2s
    usra v<second>.2d, v27.2d, #30
    sli v27.2d, v<second>.2d, #30
    and v19.16b, v27.16b, v<chunk_mask>.16b
    ushr v<fold_carry>.2d, v<second>.2d, #30
    extr x<common_slice>, x<common12>, x<common11>, #16
    and x<common_slice>, x<common_slice>, #0xfffffffffffffff
    ins v28.d[1], x<common_slice>
    uzp1 v<lo32>.4s, v20.4s, v20.4s
    and v<lo32>.16b, v<lo32>.16b, v<digit_mask>.16b
    ushr v<hi32>.2d, v20.2d, #30
    uzp1 v<hi32>.4s, v<hi32>.4s, v<hi32>.4s
    umlal v28.2d, v<lo32>.2s, v<fold_factor>.2s
    add v28.2d, v28.2d, v<fold_carry>.2d
    umull v<second>.2d, v<hi32>.2s, v<fold_factor>.2s
    usra v<second>.2d, v28.2d, #30
    sli v28.2d, v<second>.2d, #30
    and v20.16b, v28.16b, v<chunk_mask>.16b
    ushr v<fold_carry>.2d, v<second>.2d, #30
    extr x<common_slice>, x<common13>, x<common12>, #12
    and x<common_slice>, x<common_slice>, #0xfffffffffffffff
    ins v29.d[1], x<common_slice>
    uzp1 v<lo32>.4s, v21.4s, v21.4s
    and v<lo32>.16b, v<lo32>.16b, v<digit_mask>.16b
    ushr v<hi32>.2d, v21.2d, #30
    uzp1 v<hi32>.4s, v<hi32>.4s, v<hi32>.4s
    umlal v29.2d, v<lo32>.2s, v<fold_factor>.2s
    add v29.2d, v29.2d, v<fold_carry>.2d
    umull v<second>.2d, v<hi32>.2s, v<fold_factor>.2s
    usra v<second>.2d, v29.2d, #30
    sli v29.2d, v<second>.2d, #30
    and v21.16b, v29.16b, v<chunk_mask>.16b
    ushr v<fold_carry>.2d, v<second>.2d, #30
    extr x<common_slice>, x<common14>, x<common13>, #8
    and x<common_slice>, x<common_slice>, #0xfffffffffffffff
    ins v30.d[1], x<common_slice>
    uzp1 v<lo32>.4s, v22.4s, v22.4s
    and v<lo32>.16b, v<lo32>.16b, v<digit_mask>.16b
    ushr v<hi32>.2d, v22.2d, #30
    uzp1 v<hi32>.4s, v<hi32>.4s, v<hi32>.4s
    umlal v30.2d, v<lo32>.2s, v<fold_factor>.2s
    add v30.2d, v30.2d, v<fold_carry>.2d
    umull v<second>.2d, v<hi32>.2s, v<fold_factor>.2s
    usra v<second>.2d, v30.2d, #30
    sli v30.2d, v<second>.2d, #30
    and v22.16b, v30.16b, v<chunk_mask>.16b
    ushr v<fold_carry>.2d, v<second>.2d, #30
    lsr x<common_slice>, x<common14>, #4
    ins v31.d[1], x<common_slice>
    uzp1 v<lo32>.4s, v23.4s, v23.4s
    and v<lo32>.16b, v<lo32>.16b, v<digit_mask>.16b
    ushr v<hi32>.2d, v23.2d, #30
    uzp1 v<hi32>.4s, v<hi32>.4s, v<hi32>.4s
    umlal v31.2d, v<lo32>.2s, v<fold_factor>.2s
    add v31.2d, v31.2d, v<fold_carry>.2d
    umull v<second>.2d, v<hi32>.2s, v<fold_factor>.2s
    usra v<second>.2d, v31.2d, #30
    sli v31.2d, v<second>.2d, #30
    and v23.16b, v31.16b, v<chunk_mask>.16b
    ushr v<fold_carry>.2d, v<second>.2d, #30
    ins v15.d[1], x<common15>
    add v15.2d, v15.2d, v<fold_carry>.2d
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
