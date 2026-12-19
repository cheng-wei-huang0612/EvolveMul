// @id: gf_fp2_17t2p664m1_xp2a1_montmul_ulazy2p_ucano__1
// @tags: fp2, montgomery, ulazy2p-ucano, parity, fmov-pack
// @parent: gf_fp2_17t2p664m1_xp2a1_montmul_ulazy2p_ucano__0
// @note: Accumulate even and odd multiplier digits separately and join adjacent columns once per pair.

// x0 = out, x1 = a, x2 = b. Eleven little-endian words per coefficient, inputs in [0,2p), outputs in [0,p), R = 2^704.
.text
.p2align 6
.global fe17t2p664m1_xp2a1_montmul_ulazy2p_ucano
.type fe17t2p664m1_xp2a1_montmul_ulazy2p_ucano, %function
fe17t2p664m1_xp2a1_montmul_ulazy2p_ucano:
    stp x19, x20, [sp, #-144]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
    stp d8, d9, [sp, #80]
    stp d10, d11, [sp, #96]
    stp d12, d13, [sp, #112]
    stp d14, d15, [sp, #128]
slothy_zone0_begin:
    ldp x<operand0>, x<operand1>, [x1, #88] // @slothy:reads=[field_buffers]
    ldp x<operand2>, x<operand3>, [x1, #104] // @slothy:reads=[field_buffers]
    ldp x<operand4>, x<operand5>, [x1, #120] // @slothy:reads=[field_buffers]
    ldp x<operand6>, x<operand7>, [x1, #136] // @slothy:reads=[field_buffers]
    ldp x<operand8>, x<operand9>, [x1, #152] // @slothy:reads=[field_buffers]
    ldr x<operand10>, [x1, #168] // @slothy:reads=[field_buffers]
    ubfx x<digit_digit0>, x<operand0>, #0, #29
    ubfx x<digit_digit1>, x<operand0>, #29, #29
    extr x<digit_digit2>, x<operand1>, x<operand0>, #58
    and x<digit_digit2>, x<digit_digit2>, #0x1fffffff
    ubfx x<digit_digit3>, x<operand1>, #23, #29
    extr x<digit_digit4>, x<operand2>, x<operand1>, #52
    and x<digit_digit4>, x<digit_digit4>, #0x1fffffff
    ubfx x<digit_digit5>, x<operand2>, #17, #29
    extr x<digit_digit6>, x<operand3>, x<operand2>, #46
    and x<digit_digit6>, x<digit_digit6>, #0x1fffffff
    ubfx x<digit_digit7>, x<operand3>, #11, #29
    extr x<digit_digit8>, x<operand4>, x<operand3>, #40
    and x<digit_digit8>, x<digit_digit8>, #0x1fffffff
    ubfx x<digit_digit9>, x<operand4>, #5, #29
    ubfx x<digit_digit10>, x<operand4>, #34, #29
    extr x<digit_digit11>, x<operand5>, x<operand4>, #63
    and x<digit_digit11>, x<digit_digit11>, #0x1fffffff
    ubfx x<digit_digit12>, x<operand5>, #28, #29
    extr x<digit_digit13>, x<operand6>, x<operand5>, #57
    and x<digit_digit13>, x<digit_digit13>, #0x1fffffff
    ubfx x<digit_digit14>, x<operand6>, #22, #29
    extr x<digit_digit15>, x<operand7>, x<operand6>, #51
    and x<digit_digit15>, x<digit_digit15>, #0x1fffffff
    ubfx x<digit_digit16>, x<operand7>, #16, #29
    extr x<digit_digit17>, x<operand8>, x<operand7>, #45
    and x<digit_digit17>, x<digit_digit17>, #0x1fffffff
    ubfx x<digit_digit18>, x<operand8>, #10, #29
    extr x<digit_digit19>, x<operand9>, x<operand8>, #39
    and x<digit_digit19>, x<digit_digit19>, #0x1fffffff
    ubfx x<digit_digit20>, x<operand9>, #4, #29
    ubfx x<digit_digit21>, x<operand9>, #33, #29
    extr x<digit_digit22>, x<operand10>, x<operand9>, #62
    and x<digit_digit22>, x<digit_digit22>, #0x1fffffff
    ubfx x<digit_digit23>, x<operand10>, #27, #4
    orr x<pack_pair>, x<digit_digit0>, x<digit_digit1>, lsl #32
    fmov d<left0>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit2>, x<digit_digit3>, lsl #32
    ins v<left0>.d[1], x<pack_pair>
    orr x<pack_pair>, x<digit_digit4>, x<digit_digit5>, lsl #32
    fmov d<left1>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit6>, x<digit_digit7>, lsl #32
    ins v<left1>.d[1], x<pack_pair>
    orr x<pack_pair>, x<digit_digit8>, x<digit_digit9>, lsl #32
    fmov d<left2>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit10>, x<digit_digit11>, lsl #32
    ins v<left2>.d[1], x<pack_pair>
    orr x<pack_pair>, x<digit_digit12>, x<digit_digit13>, lsl #32
    fmov d<left3>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit14>, x<digit_digit15>, lsl #32
    ins v<left3>.d[1], x<pack_pair>
    orr x<pack_pair>, x<digit_digit16>, x<digit_digit17>, lsl #32
    fmov d<left4>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit18>, x<digit_digit19>, lsl #32
    ins v<left4>.d[1], x<pack_pair>
    orr x<pack_pair>, x<digit_digit20>, x<digit_digit21>, lsl #32
    fmov d<left5>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit22>, x<digit_digit23>, lsl #32
    ins v<left5>.d[1], x<pack_pair>
    ldp x<operand0>, x<operand1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<operand2>, x<operand3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<operand4>, x<operand5>, [x2, #32] // @slothy:reads=[field_buffers]
    ldp x<operand6>, x<operand7>, [x2, #48] // @slothy:reads=[field_buffers]
    ldp x<operand8>, x<operand9>, [x2, #64] // @slothy:reads=[field_buffers]
    ldr x<operand10>, [x2, #80] // @slothy:reads=[field_buffers]
    ldp x<other0>, x<other1>, [x2, #88] // @slothy:reads=[field_buffers]
    ldp x<other2>, x<other3>, [x2, #104] // @slothy:reads=[field_buffers]
    ldp x<other4>, x<other5>, [x2, #120] // @slothy:reads=[field_buffers]
    ldp x<other6>, x<other7>, [x2, #136] // @slothy:reads=[field_buffers]
    ldp x<other8>, x<other9>, [x2, #152] // @slothy:reads=[field_buffers]
    ldr x<other10>, [x2, #168] // @slothy:reads=[field_buffers]
    mov x<lift_top>, #0x22000000
    subs x<operand0>, x<operand0>, #2
    sbcs x<operand1>, x<operand1>, xzr
    sbcs x<operand2>, x<operand2>, xzr
    sbcs x<operand3>, x<operand3>, xzr
    sbcs x<operand4>, x<operand4>, xzr
    sbcs x<operand5>, x<operand5>, xzr
    sbcs x<operand6>, x<operand6>, xzr
    sbcs x<operand7>, x<operand7>, xzr
    sbcs x<operand8>, x<operand8>, xzr
    sbcs x<operand9>, x<operand9>, xzr
    sbc x<operand10>, x<operand10>, xzr
    add x<operand10>, x<operand10>, x<lift_top>
    subs x<operand0>, x<operand0>, x<other0>
    sbcs x<operand1>, x<operand1>, x<other1>
    sbcs x<operand2>, x<operand2>, x<other2>
    sbcs x<operand3>, x<operand3>, x<other3>
    sbcs x<operand4>, x<operand4>, x<other4>
    sbcs x<operand5>, x<operand5>, x<other5>
    sbcs x<operand6>, x<operand6>, x<other6>
    sbcs x<operand7>, x<operand7>, x<other7>
    sbcs x<operand8>, x<operand8>, x<other8>
    sbcs x<operand9>, x<operand9>, x<other9>
    sbc x<operand10>, x<operand10>, x<other10>
    ubfx x<digit_digit0>, x<operand0>, #0, #29
    ubfx x<digit_digit1>, x<operand0>, #29, #29
    extr x<digit_digit2>, x<operand1>, x<operand0>, #58
    and x<digit_digit2>, x<digit_digit2>, #0x1fffffff
    ubfx x<digit_digit3>, x<operand1>, #23, #29
    extr x<digit_digit4>, x<operand2>, x<operand1>, #52
    and x<digit_digit4>, x<digit_digit4>, #0x1fffffff
    ubfx x<digit_digit5>, x<operand2>, #17, #29
    extr x<digit_digit6>, x<operand3>, x<operand2>, #46
    and x<digit_digit6>, x<digit_digit6>, #0x1fffffff
    ubfx x<digit_digit7>, x<operand3>, #11, #29
    extr x<digit_digit8>, x<operand4>, x<operand3>, #40
    and x<digit_digit8>, x<digit_digit8>, #0x1fffffff
    ubfx x<digit_digit9>, x<operand4>, #5, #29
    ubfx x<digit_digit10>, x<operand4>, #34, #29
    extr x<digit_digit11>, x<operand5>, x<operand4>, #63
    and x<digit_digit11>, x<digit_digit11>, #0x1fffffff
    ubfx x<digit_digit12>, x<operand5>, #28, #29
    extr x<digit_digit13>, x<operand6>, x<operand5>, #57
    and x<digit_digit13>, x<digit_digit13>, #0x1fffffff
    ubfx x<digit_digit14>, x<operand6>, #22, #29
    extr x<digit_digit15>, x<operand7>, x<operand6>, #51
    and x<digit_digit15>, x<digit_digit15>, #0x1fffffff
    ubfx x<digit_digit16>, x<operand7>, #16, #29
    extr x<digit_digit17>, x<operand8>, x<operand7>, #45
    and x<digit_digit17>, x<digit_digit17>, #0x1fffffff
    ubfx x<digit_digit18>, x<operand8>, #10, #29
    extr x<digit_digit19>, x<operand9>, x<operand8>, #39
    and x<digit_digit19>, x<digit_digit19>, #0x1fffffff
    ubfx x<digit_digit20>, x<operand9>, #4, #29
    ubfx x<digit_digit21>, x<operand9>, #33, #29
    extr x<digit_digit22>, x<operand10>, x<operand9>, #62
    and x<digit_digit22>, x<digit_digit22>, #0x1fffffff
    ubfx x<digit_digit23>, x<operand10>, #27, #4
    orr x<pack_pair>, x<digit_digit0>, x<digit_digit1>, lsl #32
    fmov d<right0>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit2>, x<digit_digit3>, lsl #32
    ins v<right0>.d[1], x<pack_pair>
    orr x<pack_pair>, x<digit_digit4>, x<digit_digit5>, lsl #32
    fmov d<right1>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit6>, x<digit_digit7>, lsl #32
    ins v<right1>.d[1], x<pack_pair>
    orr x<pack_pair>, x<digit_digit8>, x<digit_digit9>, lsl #32
    fmov d<right2>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit10>, x<digit_digit11>, lsl #32
    ins v<right2>.d[1], x<pack_pair>
    orr x<pack_pair>, x<digit_digit12>, x<digit_digit13>, lsl #32
    fmov d<right3>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit14>, x<digit_digit15>, lsl #32
    ins v<right3>.d[1], x<pack_pair>
    orr x<pack_pair>, x<digit_digit16>, x<digit_digit17>, lsl #32
    fmov d<right4>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit18>, x<digit_digit19>, lsl #32
    ins v<right4>.d[1], x<pack_pair>
    orr x<pack_pair>, x<digit_digit20>, x<digit_digit21>, lsl #32
    fmov d<right5>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit22>, x<digit_digit23>, lsl #32
    ins v<right5>.d[1], x<pack_pair>
    mov x<carry>, #0
    movi v<odd_sum1>.16b, #0
    umull v<even_sum>.2d, v<left0>.2s, v<right0>.s[0]
    umull v<odd_sum0>.2d, v<left0>.2s, v<right0>.s[1]
    ext v<joined>.16b, v<odd_sum1>.16b, v<odd_sum0>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    mov x<product0>, x<chunk>
    umull2 v<even_sum>.2d, v<left0>.4s, v<right0>.s[0]
    umull2 v<odd_sum1>.2d, v<left0>.4s, v<right0>.s[1]
    umlal v<even_sum>.2d, v<left0>.2s, v<right0>.s[2]
    umlal v<odd_sum1>.2d, v<left0>.2s, v<right0>.s[3]
    ext v<joined>.16b, v<odd_sum0>.16b, v<odd_sum1>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product0>, x<product0>, x<chunk>, lsl #58
    lsr x<product1>, x<chunk>, #6
    umull v<even_sum>.2d, v<left1>.2s, v<right0>.s[0]
    umull v<odd_sum0>.2d, v<left1>.2s, v<right0>.s[1]
    umlal2 v<even_sum>.2d, v<left0>.4s, v<right0>.s[2]
    umlal2 v<odd_sum0>.2d, v<left0>.4s, v<right0>.s[3]
    umlal v<even_sum>.2d, v<left0>.2s, v<right1>.s[0]
    umlal v<odd_sum0>.2d, v<left0>.2s, v<right1>.s[1]
    ext v<joined>.16b, v<odd_sum1>.16b, v<odd_sum0>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product1>, x<product1>, x<chunk>, lsl #52
    lsr x<product2>, x<chunk>, #12
    umull2 v<even_sum>.2d, v<left1>.4s, v<right0>.s[0]
    umull2 v<odd_sum1>.2d, v<left1>.4s, v<right0>.s[1]
    umlal v<even_sum>.2d, v<left1>.2s, v<right0>.s[2]
    umlal v<odd_sum1>.2d, v<left1>.2s, v<right0>.s[3]
    umlal2 v<even_sum>.2d, v<left0>.4s, v<right1>.s[0]
    umlal2 v<odd_sum1>.2d, v<left0>.4s, v<right1>.s[1]
    umlal v<even_sum>.2d, v<left0>.2s, v<right1>.s[2]
    umlal v<odd_sum1>.2d, v<left0>.2s, v<right1>.s[3]
    ext v<joined>.16b, v<odd_sum0>.16b, v<odd_sum1>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product2>, x<product2>, x<chunk>, lsl #46
    lsr x<product3>, x<chunk>, #18
    umull v<even_sum>.2d, v<left2>.2s, v<right0>.s[0]
    umull v<odd_sum0>.2d, v<left2>.2s, v<right0>.s[1]
    umlal2 v<even_sum>.2d, v<left1>.4s, v<right0>.s[2]
    umlal2 v<odd_sum0>.2d, v<left1>.4s, v<right0>.s[3]
    umlal v<even_sum>.2d, v<left1>.2s, v<right1>.s[0]
    umlal v<odd_sum0>.2d, v<left1>.2s, v<right1>.s[1]
    umlal2 v<even_sum>.2d, v<left0>.4s, v<right1>.s[2]
    umlal2 v<odd_sum0>.2d, v<left0>.4s, v<right1>.s[3]
    umlal v<even_sum>.2d, v<left0>.2s, v<right2>.s[0]
    umlal v<odd_sum0>.2d, v<left0>.2s, v<right2>.s[1]
    ext v<joined>.16b, v<odd_sum1>.16b, v<odd_sum0>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product3>, x<product3>, x<chunk>, lsl #40
    lsr x<product4>, x<chunk>, #24
    umull2 v<even_sum>.2d, v<left2>.4s, v<right0>.s[0]
    umull2 v<odd_sum1>.2d, v<left2>.4s, v<right0>.s[1]
    umlal v<even_sum>.2d, v<left2>.2s, v<right0>.s[2]
    umlal v<odd_sum1>.2d, v<left2>.2s, v<right0>.s[3]
    umlal2 v<even_sum>.2d, v<left1>.4s, v<right1>.s[0]
    umlal2 v<odd_sum1>.2d, v<left1>.4s, v<right1>.s[1]
    umlal v<even_sum>.2d, v<left1>.2s, v<right1>.s[2]
    umlal v<odd_sum1>.2d, v<left1>.2s, v<right1>.s[3]
    umlal2 v<even_sum>.2d, v<left0>.4s, v<right2>.s[0]
    umlal2 v<odd_sum1>.2d, v<left0>.4s, v<right2>.s[1]
    umlal v<even_sum>.2d, v<left0>.2s, v<right2>.s[2]
    umlal v<odd_sum1>.2d, v<left0>.2s, v<right2>.s[3]
    ext v<joined>.16b, v<odd_sum0>.16b, v<odd_sum1>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product4>, x<product4>, x<chunk>, lsl #34
    lsr x<product5>, x<chunk>, #30
    umull v<even_sum>.2d, v<left3>.2s, v<right0>.s[0]
    umull v<odd_sum0>.2d, v<left3>.2s, v<right0>.s[1]
    umlal2 v<even_sum>.2d, v<left2>.4s, v<right0>.s[2]
    umlal2 v<odd_sum0>.2d, v<left2>.4s, v<right0>.s[3]
    umlal v<even_sum>.2d, v<left2>.2s, v<right1>.s[0]
    umlal v<odd_sum0>.2d, v<left2>.2s, v<right1>.s[1]
    umlal2 v<even_sum>.2d, v<left1>.4s, v<right1>.s[2]
    umlal2 v<odd_sum0>.2d, v<left1>.4s, v<right1>.s[3]
    umlal v<even_sum>.2d, v<left1>.2s, v<right2>.s[0]
    umlal v<odd_sum0>.2d, v<left1>.2s, v<right2>.s[1]
    umlal2 v<even_sum>.2d, v<left0>.4s, v<right2>.s[2]
    umlal2 v<odd_sum0>.2d, v<left0>.4s, v<right2>.s[3]
    umlal v<even_sum>.2d, v<left0>.2s, v<right3>.s[0]
    umlal v<odd_sum0>.2d, v<left0>.2s, v<right3>.s[1]
    ext v<joined>.16b, v<odd_sum1>.16b, v<odd_sum0>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product5>, x<product5>, x<chunk>, lsl #28
    lsr x<product6>, x<chunk>, #36
    umull2 v<even_sum>.2d, v<left3>.4s, v<right0>.s[0]
    umull2 v<odd_sum1>.2d, v<left3>.4s, v<right0>.s[1]
    umlal v<even_sum>.2d, v<left3>.2s, v<right0>.s[2]
    umlal v<odd_sum1>.2d, v<left3>.2s, v<right0>.s[3]
    umlal2 v<even_sum>.2d, v<left2>.4s, v<right1>.s[0]
    umlal2 v<odd_sum1>.2d, v<left2>.4s, v<right1>.s[1]
    umlal v<even_sum>.2d, v<left2>.2s, v<right1>.s[2]
    umlal v<odd_sum1>.2d, v<left2>.2s, v<right1>.s[3]
    umlal2 v<even_sum>.2d, v<left1>.4s, v<right2>.s[0]
    umlal2 v<odd_sum1>.2d, v<left1>.4s, v<right2>.s[1]
    umlal v<even_sum>.2d, v<left1>.2s, v<right2>.s[2]
    umlal v<odd_sum1>.2d, v<left1>.2s, v<right2>.s[3]
    umlal2 v<even_sum>.2d, v<left0>.4s, v<right3>.s[0]
    umlal2 v<odd_sum1>.2d, v<left0>.4s, v<right3>.s[1]
    umlal v<even_sum>.2d, v<left0>.2s, v<right3>.s[2]
    umlal v<odd_sum1>.2d, v<left0>.2s, v<right3>.s[3]
    ext v<joined>.16b, v<odd_sum0>.16b, v<odd_sum1>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product6>, x<product6>, x<chunk>, lsl #22
    lsr x<product7>, x<chunk>, #42
    umull v<even_sum>.2d, v<left4>.2s, v<right0>.s[0]
    umull v<odd_sum0>.2d, v<left4>.2s, v<right0>.s[1]
    umlal2 v<even_sum>.2d, v<left3>.4s, v<right0>.s[2]
    umlal2 v<odd_sum0>.2d, v<left3>.4s, v<right0>.s[3]
    umlal v<even_sum>.2d, v<left3>.2s, v<right1>.s[0]
    umlal v<odd_sum0>.2d, v<left3>.2s, v<right1>.s[1]
    umlal2 v<even_sum>.2d, v<left2>.4s, v<right1>.s[2]
    umlal2 v<odd_sum0>.2d, v<left2>.4s, v<right1>.s[3]
    umlal v<even_sum>.2d, v<left2>.2s, v<right2>.s[0]
    umlal v<odd_sum0>.2d, v<left2>.2s, v<right2>.s[1]
    umlal2 v<even_sum>.2d, v<left1>.4s, v<right2>.s[2]
    umlal2 v<odd_sum0>.2d, v<left1>.4s, v<right2>.s[3]
    umlal v<even_sum>.2d, v<left1>.2s, v<right3>.s[0]
    umlal v<odd_sum0>.2d, v<left1>.2s, v<right3>.s[1]
    umlal2 v<even_sum>.2d, v<left0>.4s, v<right3>.s[2]
    umlal2 v<odd_sum0>.2d, v<left0>.4s, v<right3>.s[3]
    umlal v<even_sum>.2d, v<left0>.2s, v<right4>.s[0]
    umlal v<odd_sum0>.2d, v<left0>.2s, v<right4>.s[1]
    ext v<joined>.16b, v<odd_sum1>.16b, v<odd_sum0>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product7>, x<product7>, x<chunk>, lsl #16
    lsr x<product8>, x<chunk>, #48
    umull2 v<even_sum>.2d, v<left4>.4s, v<right0>.s[0]
    umull2 v<odd_sum1>.2d, v<left4>.4s, v<right0>.s[1]
    umlal v<even_sum>.2d, v<left4>.2s, v<right0>.s[2]
    umlal v<odd_sum1>.2d, v<left4>.2s, v<right0>.s[3]
    umlal2 v<even_sum>.2d, v<left3>.4s, v<right1>.s[0]
    umlal2 v<odd_sum1>.2d, v<left3>.4s, v<right1>.s[1]
    umlal v<even_sum>.2d, v<left3>.2s, v<right1>.s[2]
    umlal v<odd_sum1>.2d, v<left3>.2s, v<right1>.s[3]
    umlal2 v<even_sum>.2d, v<left2>.4s, v<right2>.s[0]
    umlal2 v<odd_sum1>.2d, v<left2>.4s, v<right2>.s[1]
    umlal v<even_sum>.2d, v<left2>.2s, v<right2>.s[2]
    umlal v<odd_sum1>.2d, v<left2>.2s, v<right2>.s[3]
    umlal2 v<even_sum>.2d, v<left1>.4s, v<right3>.s[0]
    umlal2 v<odd_sum1>.2d, v<left1>.4s, v<right3>.s[1]
    umlal v<even_sum>.2d, v<left1>.2s, v<right3>.s[2]
    umlal v<odd_sum1>.2d, v<left1>.2s, v<right3>.s[3]
    umlal2 v<even_sum>.2d, v<left0>.4s, v<right4>.s[0]
    umlal2 v<odd_sum1>.2d, v<left0>.4s, v<right4>.s[1]
    umlal v<even_sum>.2d, v<left0>.2s, v<right4>.s[2]
    umlal v<odd_sum1>.2d, v<left0>.2s, v<right4>.s[3]
    ext v<joined>.16b, v<odd_sum0>.16b, v<odd_sum1>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product8>, x<product8>, x<chunk>, lsl #10
    lsr x<product9>, x<chunk>, #54
    umull v<even_sum>.2d, v<left5>.2s, v<right0>.s[0]
    umull v<odd_sum0>.2d, v<left5>.2s, v<right0>.s[1]
    umlal2 v<even_sum>.2d, v<left4>.4s, v<right0>.s[2]
    umlal2 v<odd_sum0>.2d, v<left4>.4s, v<right0>.s[3]
    umlal v<even_sum>.2d, v<left4>.2s, v<right1>.s[0]
    umlal v<odd_sum0>.2d, v<left4>.2s, v<right1>.s[1]
    umlal2 v<even_sum>.2d, v<left3>.4s, v<right1>.s[2]
    umlal2 v<odd_sum0>.2d, v<left3>.4s, v<right1>.s[3]
    umlal v<even_sum>.2d, v<left3>.2s, v<right2>.s[0]
    umlal v<odd_sum0>.2d, v<left3>.2s, v<right2>.s[1]
    umlal2 v<even_sum>.2d, v<left2>.4s, v<right2>.s[2]
    umlal2 v<odd_sum0>.2d, v<left2>.4s, v<right2>.s[3]
    umlal v<even_sum>.2d, v<left2>.2s, v<right3>.s[0]
    umlal v<odd_sum0>.2d, v<left2>.2s, v<right3>.s[1]
    umlal2 v<even_sum>.2d, v<left1>.4s, v<right3>.s[2]
    umlal2 v<odd_sum0>.2d, v<left1>.4s, v<right3>.s[3]
    umlal v<even_sum>.2d, v<left1>.2s, v<right4>.s[0]
    umlal v<odd_sum0>.2d, v<left1>.2s, v<right4>.s[1]
    umlal2 v<even_sum>.2d, v<left0>.4s, v<right4>.s[2]
    umlal2 v<odd_sum0>.2d, v<left0>.4s, v<right4>.s[3]
    umlal v<even_sum>.2d, v<left0>.2s, v<right5>.s[0]
    umlal v<odd_sum0>.2d, v<left0>.2s, v<right5>.s[1]
    ext v<joined>.16b, v<odd_sum1>.16b, v<odd_sum0>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product9>, x<product9>, x<chunk>, lsl #4
    umull2 v<even_sum>.2d, v<left5>.4s, v<right0>.s[0]
    umull2 v<odd_sum1>.2d, v<left5>.4s, v<right0>.s[1]
    umlal v<even_sum>.2d, v<left5>.2s, v<right0>.s[2]
    umlal v<odd_sum1>.2d, v<left5>.2s, v<right0>.s[3]
    umlal2 v<even_sum>.2d, v<left4>.4s, v<right1>.s[0]
    umlal2 v<odd_sum1>.2d, v<left4>.4s, v<right1>.s[1]
    umlal v<even_sum>.2d, v<left4>.2s, v<right1>.s[2]
    umlal v<odd_sum1>.2d, v<left4>.2s, v<right1>.s[3]
    umlal2 v<even_sum>.2d, v<left3>.4s, v<right2>.s[0]
    umlal2 v<odd_sum1>.2d, v<left3>.4s, v<right2>.s[1]
    umlal v<even_sum>.2d, v<left3>.2s, v<right2>.s[2]
    umlal v<odd_sum1>.2d, v<left3>.2s, v<right2>.s[3]
    umlal2 v<even_sum>.2d, v<left2>.4s, v<right3>.s[0]
    umlal2 v<odd_sum1>.2d, v<left2>.4s, v<right3>.s[1]
    umlal v<even_sum>.2d, v<left2>.2s, v<right3>.s[2]
    umlal v<odd_sum1>.2d, v<left2>.2s, v<right3>.s[3]
    umlal2 v<even_sum>.2d, v<left1>.4s, v<right4>.s[0]
    umlal2 v<odd_sum1>.2d, v<left1>.4s, v<right4>.s[1]
    umlal v<even_sum>.2d, v<left1>.2s, v<right4>.s[2]
    umlal v<odd_sum1>.2d, v<left1>.2s, v<right4>.s[3]
    umlal2 v<even_sum>.2d, v<left0>.4s, v<right5>.s[0]
    umlal2 v<odd_sum1>.2d, v<left0>.4s, v<right5>.s[1]
    umlal v<even_sum>.2d, v<left0>.2s, v<right5>.s[2]
    umlal v<odd_sum1>.2d, v<left0>.2s, v<right5>.s[3]
    ext v<joined>.16b, v<odd_sum0>.16b, v<odd_sum1>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product9>, x<product9>, x<chunk>, lsl #62
    lsr x<product10>, x<chunk>, #2
    umull2 v<even_sum>.2d, v<left5>.4s, v<right0>.s[2]
    umull2 v<odd_sum0>.2d, v<left5>.4s, v<right0>.s[3]
    umlal v<even_sum>.2d, v<left5>.2s, v<right1>.s[0]
    umlal v<odd_sum0>.2d, v<left5>.2s, v<right1>.s[1]
    umlal2 v<even_sum>.2d, v<left4>.4s, v<right1>.s[2]
    umlal2 v<odd_sum0>.2d, v<left4>.4s, v<right1>.s[3]
    umlal v<even_sum>.2d, v<left4>.2s, v<right2>.s[0]
    umlal v<odd_sum0>.2d, v<left4>.2s, v<right2>.s[1]
    umlal2 v<even_sum>.2d, v<left3>.4s, v<right2>.s[2]
    umlal2 v<odd_sum0>.2d, v<left3>.4s, v<right2>.s[3]
    umlal v<even_sum>.2d, v<left3>.2s, v<right3>.s[0]
    umlal v<odd_sum0>.2d, v<left3>.2s, v<right3>.s[1]
    umlal2 v<even_sum>.2d, v<left2>.4s, v<right3>.s[2]
    umlal2 v<odd_sum0>.2d, v<left2>.4s, v<right3>.s[3]
    umlal v<even_sum>.2d, v<left2>.2s, v<right4>.s[0]
    umlal v<odd_sum0>.2d, v<left2>.2s, v<right4>.s[1]
    umlal2 v<even_sum>.2d, v<left1>.4s, v<right4>.s[2]
    umlal2 v<odd_sum0>.2d, v<left1>.4s, v<right4>.s[3]
    umlal v<even_sum>.2d, v<left1>.2s, v<right5>.s[0]
    umlal v<odd_sum0>.2d, v<left1>.2s, v<right5>.s[1]
    umlal2 v<even_sum>.2d, v<left0>.4s, v<right5>.s[2]
    umlal2 v<odd_sum0>.2d, v<left0>.4s, v<right5>.s[3]
    ext v<joined>.16b, v<odd_sum1>.16b, v<odd_sum0>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product10>, x<product10>, x<chunk>, lsl #56
    lsr x<product11>, x<chunk>, #8
    umull2 v<even_sum>.2d, v<left5>.4s, v<right1>.s[0]
    umull2 v<odd_sum1>.2d, v<left5>.4s, v<right1>.s[1]
    umlal v<even_sum>.2d, v<left5>.2s, v<right1>.s[2]
    umlal v<odd_sum1>.2d, v<left5>.2s, v<right1>.s[3]
    umlal2 v<even_sum>.2d, v<left4>.4s, v<right2>.s[0]
    umlal2 v<odd_sum1>.2d, v<left4>.4s, v<right2>.s[1]
    umlal v<even_sum>.2d, v<left4>.2s, v<right2>.s[2]
    umlal v<odd_sum1>.2d, v<left4>.2s, v<right2>.s[3]
    umlal2 v<even_sum>.2d, v<left3>.4s, v<right3>.s[0]
    umlal2 v<odd_sum1>.2d, v<left3>.4s, v<right3>.s[1]
    umlal v<even_sum>.2d, v<left3>.2s, v<right3>.s[2]
    umlal v<odd_sum1>.2d, v<left3>.2s, v<right3>.s[3]
    umlal2 v<even_sum>.2d, v<left2>.4s, v<right4>.s[0]
    umlal2 v<odd_sum1>.2d, v<left2>.4s, v<right4>.s[1]
    umlal v<even_sum>.2d, v<left2>.2s, v<right4>.s[2]
    umlal v<odd_sum1>.2d, v<left2>.2s, v<right4>.s[3]
    umlal2 v<even_sum>.2d, v<left1>.4s, v<right5>.s[0]
    umlal2 v<odd_sum1>.2d, v<left1>.4s, v<right5>.s[1]
    umlal v<even_sum>.2d, v<left1>.2s, v<right5>.s[2]
    umlal v<odd_sum1>.2d, v<left1>.2s, v<right5>.s[3]
    ext v<joined>.16b, v<odd_sum0>.16b, v<odd_sum1>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product11>, x<product11>, x<chunk>, lsl #50
    lsr x<product12>, x<chunk>, #14
    umull2 v<even_sum>.2d, v<left5>.4s, v<right1>.s[2]
    umull2 v<odd_sum0>.2d, v<left5>.4s, v<right1>.s[3]
    umlal v<even_sum>.2d, v<left5>.2s, v<right2>.s[0]
    umlal v<odd_sum0>.2d, v<left5>.2s, v<right2>.s[1]
    umlal2 v<even_sum>.2d, v<left4>.4s, v<right2>.s[2]
    umlal2 v<odd_sum0>.2d, v<left4>.4s, v<right2>.s[3]
    umlal v<even_sum>.2d, v<left4>.2s, v<right3>.s[0]
    umlal v<odd_sum0>.2d, v<left4>.2s, v<right3>.s[1]
    umlal2 v<even_sum>.2d, v<left3>.4s, v<right3>.s[2]
    umlal2 v<odd_sum0>.2d, v<left3>.4s, v<right3>.s[3]
    umlal v<even_sum>.2d, v<left3>.2s, v<right4>.s[0]
    umlal v<odd_sum0>.2d, v<left3>.2s, v<right4>.s[1]
    umlal2 v<even_sum>.2d, v<left2>.4s, v<right4>.s[2]
    umlal2 v<odd_sum0>.2d, v<left2>.4s, v<right4>.s[3]
    umlal v<even_sum>.2d, v<left2>.2s, v<right5>.s[0]
    umlal v<odd_sum0>.2d, v<left2>.2s, v<right5>.s[1]
    umlal2 v<even_sum>.2d, v<left1>.4s, v<right5>.s[2]
    umlal2 v<odd_sum0>.2d, v<left1>.4s, v<right5>.s[3]
    ext v<joined>.16b, v<odd_sum1>.16b, v<odd_sum0>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product12>, x<product12>, x<chunk>, lsl #44
    lsr x<product13>, x<chunk>, #20
    umull2 v<even_sum>.2d, v<left5>.4s, v<right2>.s[0]
    umull2 v<odd_sum1>.2d, v<left5>.4s, v<right2>.s[1]
    umlal v<even_sum>.2d, v<left5>.2s, v<right2>.s[2]
    umlal v<odd_sum1>.2d, v<left5>.2s, v<right2>.s[3]
    umlal2 v<even_sum>.2d, v<left4>.4s, v<right3>.s[0]
    umlal2 v<odd_sum1>.2d, v<left4>.4s, v<right3>.s[1]
    umlal v<even_sum>.2d, v<left4>.2s, v<right3>.s[2]
    umlal v<odd_sum1>.2d, v<left4>.2s, v<right3>.s[3]
    umlal2 v<even_sum>.2d, v<left3>.4s, v<right4>.s[0]
    umlal2 v<odd_sum1>.2d, v<left3>.4s, v<right4>.s[1]
    umlal v<even_sum>.2d, v<left3>.2s, v<right4>.s[2]
    umlal v<odd_sum1>.2d, v<left3>.2s, v<right4>.s[3]
    umlal2 v<even_sum>.2d, v<left2>.4s, v<right5>.s[0]
    umlal2 v<odd_sum1>.2d, v<left2>.4s, v<right5>.s[1]
    umlal v<even_sum>.2d, v<left2>.2s, v<right5>.s[2]
    umlal v<odd_sum1>.2d, v<left2>.2s, v<right5>.s[3]
    ext v<joined>.16b, v<odd_sum0>.16b, v<odd_sum1>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product13>, x<product13>, x<chunk>, lsl #38
    lsr x<product14>, x<chunk>, #26
    umull2 v<even_sum>.2d, v<left5>.4s, v<right2>.s[2]
    umull2 v<odd_sum0>.2d, v<left5>.4s, v<right2>.s[3]
    umlal v<even_sum>.2d, v<left5>.2s, v<right3>.s[0]
    umlal v<odd_sum0>.2d, v<left5>.2s, v<right3>.s[1]
    umlal2 v<even_sum>.2d, v<left4>.4s, v<right3>.s[2]
    umlal2 v<odd_sum0>.2d, v<left4>.4s, v<right3>.s[3]
    umlal v<even_sum>.2d, v<left4>.2s, v<right4>.s[0]
    umlal v<odd_sum0>.2d, v<left4>.2s, v<right4>.s[1]
    umlal2 v<even_sum>.2d, v<left3>.4s, v<right4>.s[2]
    umlal2 v<odd_sum0>.2d, v<left3>.4s, v<right4>.s[3]
    umlal v<even_sum>.2d, v<left3>.2s, v<right5>.s[0]
    umlal v<odd_sum0>.2d, v<left3>.2s, v<right5>.s[1]
    umlal2 v<even_sum>.2d, v<left2>.4s, v<right5>.s[2]
    umlal2 v<odd_sum0>.2d, v<left2>.4s, v<right5>.s[3]
    ext v<joined>.16b, v<odd_sum1>.16b, v<odd_sum0>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product14>, x<product14>, x<chunk>, lsl #32
    lsr x<product15>, x<chunk>, #32
    umull2 v<even_sum>.2d, v<left5>.4s, v<right3>.s[0]
    umull2 v<odd_sum1>.2d, v<left5>.4s, v<right3>.s[1]
    umlal v<even_sum>.2d, v<left5>.2s, v<right3>.s[2]
    umlal v<odd_sum1>.2d, v<left5>.2s, v<right3>.s[3]
    umlal2 v<even_sum>.2d, v<left4>.4s, v<right4>.s[0]
    umlal2 v<odd_sum1>.2d, v<left4>.4s, v<right4>.s[1]
    umlal v<even_sum>.2d, v<left4>.2s, v<right4>.s[2]
    umlal v<odd_sum1>.2d, v<left4>.2s, v<right4>.s[3]
    umlal2 v<even_sum>.2d, v<left3>.4s, v<right5>.s[0]
    umlal2 v<odd_sum1>.2d, v<left3>.4s, v<right5>.s[1]
    umlal v<even_sum>.2d, v<left3>.2s, v<right5>.s[2]
    umlal v<odd_sum1>.2d, v<left3>.2s, v<right5>.s[3]
    ext v<joined>.16b, v<odd_sum0>.16b, v<odd_sum1>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product15>, x<product15>, x<chunk>, lsl #26
    lsr x<product16>, x<chunk>, #38
    umull2 v<even_sum>.2d, v<left5>.4s, v<right3>.s[2]
    umull2 v<odd_sum0>.2d, v<left5>.4s, v<right3>.s[3]
    umlal v<even_sum>.2d, v<left5>.2s, v<right4>.s[0]
    umlal v<odd_sum0>.2d, v<left5>.2s, v<right4>.s[1]
    umlal2 v<even_sum>.2d, v<left4>.4s, v<right4>.s[2]
    umlal2 v<odd_sum0>.2d, v<left4>.4s, v<right4>.s[3]
    umlal v<even_sum>.2d, v<left4>.2s, v<right5>.s[0]
    umlal v<odd_sum0>.2d, v<left4>.2s, v<right5>.s[1]
    umlal2 v<even_sum>.2d, v<left3>.4s, v<right5>.s[2]
    umlal2 v<odd_sum0>.2d, v<left3>.4s, v<right5>.s[3]
    ext v<joined>.16b, v<odd_sum1>.16b, v<odd_sum0>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product16>, x<product16>, x<chunk>, lsl #20
    lsr x<product17>, x<chunk>, #44
    umull2 v<even_sum>.2d, v<left5>.4s, v<right4>.s[0]
    umull2 v<odd_sum1>.2d, v<left5>.4s, v<right4>.s[1]
    umlal v<even_sum>.2d, v<left5>.2s, v<right4>.s[2]
    umlal v<odd_sum1>.2d, v<left5>.2s, v<right4>.s[3]
    umlal2 v<even_sum>.2d, v<left4>.4s, v<right5>.s[0]
    umlal2 v<odd_sum1>.2d, v<left4>.4s, v<right5>.s[1]
    umlal v<even_sum>.2d, v<left4>.2s, v<right5>.s[2]
    umlal v<odd_sum1>.2d, v<left4>.2s, v<right5>.s[3]
    ext v<joined>.16b, v<odd_sum0>.16b, v<odd_sum1>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product17>, x<product17>, x<chunk>, lsl #14
    lsr x<product18>, x<chunk>, #50
    umull2 v<even_sum>.2d, v<left5>.4s, v<right4>.s[2]
    umull2 v<odd_sum0>.2d, v<left5>.4s, v<right4>.s[3]
    umlal v<even_sum>.2d, v<left5>.2s, v<right5>.s[0]
    umlal v<odd_sum0>.2d, v<left5>.2s, v<right5>.s[1]
    umlal2 v<even_sum>.2d, v<left4>.4s, v<right5>.s[2]
    umlal2 v<odd_sum0>.2d, v<left4>.4s, v<right5>.s[3]
    ext v<joined>.16b, v<odd_sum1>.16b, v<odd_sum0>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product18>, x<product18>, x<chunk>, lsl #8
    lsr x<product19>, x<chunk>, #56
    umull2 v<even_sum>.2d, v<left5>.4s, v<right5>.s[0]
    umull2 v<odd_sum1>.2d, v<left5>.4s, v<right5>.s[1]
    umlal v<even_sum>.2d, v<left5>.2s, v<right5>.s[2]
    umlal v<odd_sum1>.2d, v<left5>.2s, v<right5>.s[3]
    ext v<joined>.16b, v<odd_sum0>.16b, v<odd_sum1>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product19>, x<product19>, x<chunk>, lsl #2
    umull2 v<even_sum>.2d, v<left5>.4s, v<right5>.s[2]
    umull2 v<odd_sum0>.2d, v<left5>.4s, v<right5>.s[3]
    ext v<joined>.16b, v<odd_sum1>.16b, v<odd_sum0>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product19>, x<product19>, x<chunk>, lsl #60
    lsr x<product20>, x<chunk>, #4
    umov x<even_word>, v<odd_sum0>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    orr x<product20>, x<product20>, x<even_word>, lsl #54
    fmov d0, x<product0>
    ins v0.d[1], x<product1>
    fmov d1, x<product2>
    ins v1.d[1], x<product3>
    fmov d2, x<product4>
    ins v2.d[1], x<product5>
    fmov d3, x<product6>
    ins v3.d[1], x<product7>
    fmov d4, x<product8>
    ins v4.d[1], x<product9>
    fmov d5, x<product10>
    ins v5.d[1], x<product11>
    fmov d6, x<product12>
    ins v6.d[1], x<product13>
    fmov d7, x<product14>
    ins v7.d[1], x<product15>
    fmov d8, x<product16>
    ins v8.d[1], x<product17>
    fmov d9, x<product18>
    ins v9.d[1], x<product19>
    dup v10.2d, x<product20>
slothy_zone0_end:

slothy_zone1_begin:
    ldp x<operand0>, x<operand1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<operand2>, x<operand3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<operand4>, x<operand5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<operand6>, x<operand7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<operand8>, x<operand9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldr x<operand10>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<other0>, x<other1>, [x1, #88] // @slothy:reads=[field_buffers]
    ldp x<other2>, x<other3>, [x1, #104] // @slothy:reads=[field_buffers]
    ldp x<other4>, x<other5>, [x1, #120] // @slothy:reads=[field_buffers]
    ldp x<other6>, x<other7>, [x1, #136] // @slothy:reads=[field_buffers]
    ldp x<other8>, x<other9>, [x1, #152] // @slothy:reads=[field_buffers]
    ldr x<other10>, [x1, #168] // @slothy:reads=[field_buffers]
    mov x<lift_top>, #0x22000000
    subs x<operand0>, x<operand0>, #2
    sbcs x<operand1>, x<operand1>, xzr
    sbcs x<operand2>, x<operand2>, xzr
    sbcs x<operand3>, x<operand3>, xzr
    sbcs x<operand4>, x<operand4>, xzr
    sbcs x<operand5>, x<operand5>, xzr
    sbcs x<operand6>, x<operand6>, xzr
    sbcs x<operand7>, x<operand7>, xzr
    sbcs x<operand8>, x<operand8>, xzr
    sbcs x<operand9>, x<operand9>, xzr
    sbc x<operand10>, x<operand10>, xzr
    add x<operand10>, x<operand10>, x<lift_top>
    subs x<operand0>, x<operand0>, x<other0>
    sbcs x<operand1>, x<operand1>, x<other1>
    sbcs x<operand2>, x<operand2>, x<other2>
    sbcs x<operand3>, x<operand3>, x<other3>
    sbcs x<operand4>, x<operand4>, x<other4>
    sbcs x<operand5>, x<operand5>, x<other5>
    sbcs x<operand6>, x<operand6>, x<other6>
    sbcs x<operand7>, x<operand7>, x<other7>
    sbcs x<operand8>, x<operand8>, x<other8>
    sbcs x<operand9>, x<operand9>, x<other9>
    sbc x<operand10>, x<operand10>, x<other10>
    ubfx x<digit_digit0>, x<operand0>, #0, #29
    ubfx x<digit_digit1>, x<operand0>, #29, #29
    extr x<digit_digit2>, x<operand1>, x<operand0>, #58
    and x<digit_digit2>, x<digit_digit2>, #0x1fffffff
    ubfx x<digit_digit3>, x<operand1>, #23, #29
    extr x<digit_digit4>, x<operand2>, x<operand1>, #52
    and x<digit_digit4>, x<digit_digit4>, #0x1fffffff
    ubfx x<digit_digit5>, x<operand2>, #17, #29
    extr x<digit_digit6>, x<operand3>, x<operand2>, #46
    and x<digit_digit6>, x<digit_digit6>, #0x1fffffff
    ubfx x<digit_digit7>, x<operand3>, #11, #29
    extr x<digit_digit8>, x<operand4>, x<operand3>, #40
    and x<digit_digit8>, x<digit_digit8>, #0x1fffffff
    ubfx x<digit_digit9>, x<operand4>, #5, #29
    ubfx x<digit_digit10>, x<operand4>, #34, #29
    extr x<digit_digit11>, x<operand5>, x<operand4>, #63
    and x<digit_digit11>, x<digit_digit11>, #0x1fffffff
    ubfx x<digit_digit12>, x<operand5>, #28, #29
    extr x<digit_digit13>, x<operand6>, x<operand5>, #57
    and x<digit_digit13>, x<digit_digit13>, #0x1fffffff
    ubfx x<digit_digit14>, x<operand6>, #22, #29
    extr x<digit_digit15>, x<operand7>, x<operand6>, #51
    and x<digit_digit15>, x<digit_digit15>, #0x1fffffff
    ubfx x<digit_digit16>, x<operand7>, #16, #29
    extr x<digit_digit17>, x<operand8>, x<operand7>, #45
    and x<digit_digit17>, x<digit_digit17>, #0x1fffffff
    ubfx x<digit_digit18>, x<operand8>, #10, #29
    extr x<digit_digit19>, x<operand9>, x<operand8>, #39
    and x<digit_digit19>, x<digit_digit19>, #0x1fffffff
    ubfx x<digit_digit20>, x<operand9>, #4, #29
    ubfx x<digit_digit21>, x<operand9>, #33, #29
    extr x<digit_digit22>, x<operand10>, x<operand9>, #62
    and x<digit_digit22>, x<digit_digit22>, #0x1fffffff
    ubfx x<digit_digit23>, x<operand10>, #27, #4
    orr x<pack_pair>, x<digit_digit0>, x<digit_digit1>, lsl #32
    fmov d<left0>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit2>, x<digit_digit3>, lsl #32
    ins v<left0>.d[1], x<pack_pair>
    orr x<pack_pair>, x<digit_digit4>, x<digit_digit5>, lsl #32
    fmov d<left1>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit6>, x<digit_digit7>, lsl #32
    ins v<left1>.d[1], x<pack_pair>
    orr x<pack_pair>, x<digit_digit8>, x<digit_digit9>, lsl #32
    fmov d<left2>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit10>, x<digit_digit11>, lsl #32
    ins v<left2>.d[1], x<pack_pair>
    orr x<pack_pair>, x<digit_digit12>, x<digit_digit13>, lsl #32
    fmov d<left3>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit14>, x<digit_digit15>, lsl #32
    ins v<left3>.d[1], x<pack_pair>
    orr x<pack_pair>, x<digit_digit16>, x<digit_digit17>, lsl #32
    fmov d<left4>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit18>, x<digit_digit19>, lsl #32
    ins v<left4>.d[1], x<pack_pair>
    orr x<pack_pair>, x<digit_digit20>, x<digit_digit21>, lsl #32
    fmov d<left5>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit22>, x<digit_digit23>, lsl #32
    ins v<left5>.d[1], x<pack_pair>
    ldp x<operand0>, x<operand1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<operand2>, x<operand3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<operand4>, x<operand5>, [x2, #32] // @slothy:reads=[field_buffers]
    ldp x<operand6>, x<operand7>, [x2, #48] // @slothy:reads=[field_buffers]
    ldp x<operand8>, x<operand9>, [x2, #64] // @slothy:reads=[field_buffers]
    ldr x<operand10>, [x2, #80] // @slothy:reads=[field_buffers]
    ubfx x<digit_digit0>, x<operand0>, #0, #29
    ubfx x<digit_digit1>, x<operand0>, #29, #29
    extr x<digit_digit2>, x<operand1>, x<operand0>, #58
    and x<digit_digit2>, x<digit_digit2>, #0x1fffffff
    ubfx x<digit_digit3>, x<operand1>, #23, #29
    extr x<digit_digit4>, x<operand2>, x<operand1>, #52
    and x<digit_digit4>, x<digit_digit4>, #0x1fffffff
    ubfx x<digit_digit5>, x<operand2>, #17, #29
    extr x<digit_digit6>, x<operand3>, x<operand2>, #46
    and x<digit_digit6>, x<digit_digit6>, #0x1fffffff
    ubfx x<digit_digit7>, x<operand3>, #11, #29
    extr x<digit_digit8>, x<operand4>, x<operand3>, #40
    and x<digit_digit8>, x<digit_digit8>, #0x1fffffff
    ubfx x<digit_digit9>, x<operand4>, #5, #29
    ubfx x<digit_digit10>, x<operand4>, #34, #29
    extr x<digit_digit11>, x<operand5>, x<operand4>, #63
    and x<digit_digit11>, x<digit_digit11>, #0x1fffffff
    ubfx x<digit_digit12>, x<operand5>, #28, #29
    extr x<digit_digit13>, x<operand6>, x<operand5>, #57
    and x<digit_digit13>, x<digit_digit13>, #0x1fffffff
    ubfx x<digit_digit14>, x<operand6>, #22, #29
    extr x<digit_digit15>, x<operand7>, x<operand6>, #51
    and x<digit_digit15>, x<digit_digit15>, #0x1fffffff
    ubfx x<digit_digit16>, x<operand7>, #16, #29
    extr x<digit_digit17>, x<operand8>, x<operand7>, #45
    and x<digit_digit17>, x<digit_digit17>, #0x1fffffff
    ubfx x<digit_digit18>, x<operand8>, #10, #29
    extr x<digit_digit19>, x<operand9>, x<operand8>, #39
    and x<digit_digit19>, x<digit_digit19>, #0x1fffffff
    ubfx x<digit_digit20>, x<operand9>, #4, #29
    ubfx x<digit_digit21>, x<operand9>, #33, #29
    extr x<digit_digit22>, x<operand10>, x<operand9>, #62
    and x<digit_digit22>, x<digit_digit22>, #0x1fffffff
    ubfx x<digit_digit23>, x<operand10>, #27, #4
    orr x<pack_pair>, x<digit_digit0>, x<digit_digit1>, lsl #32
    fmov d<right0>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit2>, x<digit_digit3>, lsl #32
    ins v<right0>.d[1], x<pack_pair>
    orr x<pack_pair>, x<digit_digit4>, x<digit_digit5>, lsl #32
    fmov d<right1>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit6>, x<digit_digit7>, lsl #32
    ins v<right1>.d[1], x<pack_pair>
    orr x<pack_pair>, x<digit_digit8>, x<digit_digit9>, lsl #32
    fmov d<right2>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit10>, x<digit_digit11>, lsl #32
    ins v<right2>.d[1], x<pack_pair>
    orr x<pack_pair>, x<digit_digit12>, x<digit_digit13>, lsl #32
    fmov d<right3>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit14>, x<digit_digit15>, lsl #32
    ins v<right3>.d[1], x<pack_pair>
    orr x<pack_pair>, x<digit_digit16>, x<digit_digit17>, lsl #32
    fmov d<right4>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit18>, x<digit_digit19>, lsl #32
    ins v<right4>.d[1], x<pack_pair>
    orr x<pack_pair>, x<digit_digit20>, x<digit_digit21>, lsl #32
    fmov d<right5>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit22>, x<digit_digit23>, lsl #32
    ins v<right5>.d[1], x<pack_pair>
    mov x<carry>, #0
    movi v<odd_sum1>.16b, #0
    umull v<even_sum>.2d, v<left0>.2s, v<right0>.s[0]
    umull v<odd_sum0>.2d, v<left0>.2s, v<right0>.s[1]
    ext v<joined>.16b, v<odd_sum1>.16b, v<odd_sum0>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    mov x<product0>, x<chunk>
    umull2 v<even_sum>.2d, v<left0>.4s, v<right0>.s[0]
    umull2 v<odd_sum1>.2d, v<left0>.4s, v<right0>.s[1]
    umlal v<even_sum>.2d, v<left0>.2s, v<right0>.s[2]
    umlal v<odd_sum1>.2d, v<left0>.2s, v<right0>.s[3]
    ext v<joined>.16b, v<odd_sum0>.16b, v<odd_sum1>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product0>, x<product0>, x<chunk>, lsl #58
    lsr x<product1>, x<chunk>, #6
    umull v<even_sum>.2d, v<left1>.2s, v<right0>.s[0]
    umull v<odd_sum0>.2d, v<left1>.2s, v<right0>.s[1]
    umlal2 v<even_sum>.2d, v<left0>.4s, v<right0>.s[2]
    umlal2 v<odd_sum0>.2d, v<left0>.4s, v<right0>.s[3]
    umlal v<even_sum>.2d, v<left0>.2s, v<right1>.s[0]
    umlal v<odd_sum0>.2d, v<left0>.2s, v<right1>.s[1]
    ext v<joined>.16b, v<odd_sum1>.16b, v<odd_sum0>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product1>, x<product1>, x<chunk>, lsl #52
    lsr x<product2>, x<chunk>, #12
    umull2 v<even_sum>.2d, v<left1>.4s, v<right0>.s[0]
    umull2 v<odd_sum1>.2d, v<left1>.4s, v<right0>.s[1]
    umlal v<even_sum>.2d, v<left1>.2s, v<right0>.s[2]
    umlal v<odd_sum1>.2d, v<left1>.2s, v<right0>.s[3]
    umlal2 v<even_sum>.2d, v<left0>.4s, v<right1>.s[0]
    umlal2 v<odd_sum1>.2d, v<left0>.4s, v<right1>.s[1]
    umlal v<even_sum>.2d, v<left0>.2s, v<right1>.s[2]
    umlal v<odd_sum1>.2d, v<left0>.2s, v<right1>.s[3]
    ext v<joined>.16b, v<odd_sum0>.16b, v<odd_sum1>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product2>, x<product2>, x<chunk>, lsl #46
    lsr x<product3>, x<chunk>, #18
    umull v<even_sum>.2d, v<left2>.2s, v<right0>.s[0]
    umull v<odd_sum0>.2d, v<left2>.2s, v<right0>.s[1]
    umlal2 v<even_sum>.2d, v<left1>.4s, v<right0>.s[2]
    umlal2 v<odd_sum0>.2d, v<left1>.4s, v<right0>.s[3]
    umlal v<even_sum>.2d, v<left1>.2s, v<right1>.s[0]
    umlal v<odd_sum0>.2d, v<left1>.2s, v<right1>.s[1]
    umlal2 v<even_sum>.2d, v<left0>.4s, v<right1>.s[2]
    umlal2 v<odd_sum0>.2d, v<left0>.4s, v<right1>.s[3]
    umlal v<even_sum>.2d, v<left0>.2s, v<right2>.s[0]
    umlal v<odd_sum0>.2d, v<left0>.2s, v<right2>.s[1]
    ext v<joined>.16b, v<odd_sum1>.16b, v<odd_sum0>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product3>, x<product3>, x<chunk>, lsl #40
    lsr x<product4>, x<chunk>, #24
    umull2 v<even_sum>.2d, v<left2>.4s, v<right0>.s[0]
    umull2 v<odd_sum1>.2d, v<left2>.4s, v<right0>.s[1]
    umlal v<even_sum>.2d, v<left2>.2s, v<right0>.s[2]
    umlal v<odd_sum1>.2d, v<left2>.2s, v<right0>.s[3]
    umlal2 v<even_sum>.2d, v<left1>.4s, v<right1>.s[0]
    umlal2 v<odd_sum1>.2d, v<left1>.4s, v<right1>.s[1]
    umlal v<even_sum>.2d, v<left1>.2s, v<right1>.s[2]
    umlal v<odd_sum1>.2d, v<left1>.2s, v<right1>.s[3]
    umlal2 v<even_sum>.2d, v<left0>.4s, v<right2>.s[0]
    umlal2 v<odd_sum1>.2d, v<left0>.4s, v<right2>.s[1]
    umlal v<even_sum>.2d, v<left0>.2s, v<right2>.s[2]
    umlal v<odd_sum1>.2d, v<left0>.2s, v<right2>.s[3]
    ext v<joined>.16b, v<odd_sum0>.16b, v<odd_sum1>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product4>, x<product4>, x<chunk>, lsl #34
    lsr x<product5>, x<chunk>, #30
    umull v<even_sum>.2d, v<left3>.2s, v<right0>.s[0]
    umull v<odd_sum0>.2d, v<left3>.2s, v<right0>.s[1]
    umlal2 v<even_sum>.2d, v<left2>.4s, v<right0>.s[2]
    umlal2 v<odd_sum0>.2d, v<left2>.4s, v<right0>.s[3]
    umlal v<even_sum>.2d, v<left2>.2s, v<right1>.s[0]
    umlal v<odd_sum0>.2d, v<left2>.2s, v<right1>.s[1]
    umlal2 v<even_sum>.2d, v<left1>.4s, v<right1>.s[2]
    umlal2 v<odd_sum0>.2d, v<left1>.4s, v<right1>.s[3]
    umlal v<even_sum>.2d, v<left1>.2s, v<right2>.s[0]
    umlal v<odd_sum0>.2d, v<left1>.2s, v<right2>.s[1]
    umlal2 v<even_sum>.2d, v<left0>.4s, v<right2>.s[2]
    umlal2 v<odd_sum0>.2d, v<left0>.4s, v<right2>.s[3]
    umlal v<even_sum>.2d, v<left0>.2s, v<right3>.s[0]
    umlal v<odd_sum0>.2d, v<left0>.2s, v<right3>.s[1]
    ext v<joined>.16b, v<odd_sum1>.16b, v<odd_sum0>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product5>, x<product5>, x<chunk>, lsl #28
    lsr x<product6>, x<chunk>, #36
    umull2 v<even_sum>.2d, v<left3>.4s, v<right0>.s[0]
    umull2 v<odd_sum1>.2d, v<left3>.4s, v<right0>.s[1]
    umlal v<even_sum>.2d, v<left3>.2s, v<right0>.s[2]
    umlal v<odd_sum1>.2d, v<left3>.2s, v<right0>.s[3]
    umlal2 v<even_sum>.2d, v<left2>.4s, v<right1>.s[0]
    umlal2 v<odd_sum1>.2d, v<left2>.4s, v<right1>.s[1]
    umlal v<even_sum>.2d, v<left2>.2s, v<right1>.s[2]
    umlal v<odd_sum1>.2d, v<left2>.2s, v<right1>.s[3]
    umlal2 v<even_sum>.2d, v<left1>.4s, v<right2>.s[0]
    umlal2 v<odd_sum1>.2d, v<left1>.4s, v<right2>.s[1]
    umlal v<even_sum>.2d, v<left1>.2s, v<right2>.s[2]
    umlal v<odd_sum1>.2d, v<left1>.2s, v<right2>.s[3]
    umlal2 v<even_sum>.2d, v<left0>.4s, v<right3>.s[0]
    umlal2 v<odd_sum1>.2d, v<left0>.4s, v<right3>.s[1]
    umlal v<even_sum>.2d, v<left0>.2s, v<right3>.s[2]
    umlal v<odd_sum1>.2d, v<left0>.2s, v<right3>.s[3]
    ext v<joined>.16b, v<odd_sum0>.16b, v<odd_sum1>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product6>, x<product6>, x<chunk>, lsl #22
    lsr x<product7>, x<chunk>, #42
    umull v<even_sum>.2d, v<left4>.2s, v<right0>.s[0]
    umull v<odd_sum0>.2d, v<left4>.2s, v<right0>.s[1]
    umlal2 v<even_sum>.2d, v<left3>.4s, v<right0>.s[2]
    umlal2 v<odd_sum0>.2d, v<left3>.4s, v<right0>.s[3]
    umlal v<even_sum>.2d, v<left3>.2s, v<right1>.s[0]
    umlal v<odd_sum0>.2d, v<left3>.2s, v<right1>.s[1]
    umlal2 v<even_sum>.2d, v<left2>.4s, v<right1>.s[2]
    umlal2 v<odd_sum0>.2d, v<left2>.4s, v<right1>.s[3]
    umlal v<even_sum>.2d, v<left2>.2s, v<right2>.s[0]
    umlal v<odd_sum0>.2d, v<left2>.2s, v<right2>.s[1]
    umlal2 v<even_sum>.2d, v<left1>.4s, v<right2>.s[2]
    umlal2 v<odd_sum0>.2d, v<left1>.4s, v<right2>.s[3]
    umlal v<even_sum>.2d, v<left1>.2s, v<right3>.s[0]
    umlal v<odd_sum0>.2d, v<left1>.2s, v<right3>.s[1]
    umlal2 v<even_sum>.2d, v<left0>.4s, v<right3>.s[2]
    umlal2 v<odd_sum0>.2d, v<left0>.4s, v<right3>.s[3]
    umlal v<even_sum>.2d, v<left0>.2s, v<right4>.s[0]
    umlal v<odd_sum0>.2d, v<left0>.2s, v<right4>.s[1]
    ext v<joined>.16b, v<odd_sum1>.16b, v<odd_sum0>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product7>, x<product7>, x<chunk>, lsl #16
    lsr x<product8>, x<chunk>, #48
    umull2 v<even_sum>.2d, v<left4>.4s, v<right0>.s[0]
    umull2 v<odd_sum1>.2d, v<left4>.4s, v<right0>.s[1]
    umlal v<even_sum>.2d, v<left4>.2s, v<right0>.s[2]
    umlal v<odd_sum1>.2d, v<left4>.2s, v<right0>.s[3]
    umlal2 v<even_sum>.2d, v<left3>.4s, v<right1>.s[0]
    umlal2 v<odd_sum1>.2d, v<left3>.4s, v<right1>.s[1]
    umlal v<even_sum>.2d, v<left3>.2s, v<right1>.s[2]
    umlal v<odd_sum1>.2d, v<left3>.2s, v<right1>.s[3]
    umlal2 v<even_sum>.2d, v<left2>.4s, v<right2>.s[0]
    umlal2 v<odd_sum1>.2d, v<left2>.4s, v<right2>.s[1]
    umlal v<even_sum>.2d, v<left2>.2s, v<right2>.s[2]
    umlal v<odd_sum1>.2d, v<left2>.2s, v<right2>.s[3]
    umlal2 v<even_sum>.2d, v<left1>.4s, v<right3>.s[0]
    umlal2 v<odd_sum1>.2d, v<left1>.4s, v<right3>.s[1]
    umlal v<even_sum>.2d, v<left1>.2s, v<right3>.s[2]
    umlal v<odd_sum1>.2d, v<left1>.2s, v<right3>.s[3]
    umlal2 v<even_sum>.2d, v<left0>.4s, v<right4>.s[0]
    umlal2 v<odd_sum1>.2d, v<left0>.4s, v<right4>.s[1]
    umlal v<even_sum>.2d, v<left0>.2s, v<right4>.s[2]
    umlal v<odd_sum1>.2d, v<left0>.2s, v<right4>.s[3]
    ext v<joined>.16b, v<odd_sum0>.16b, v<odd_sum1>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product8>, x<product8>, x<chunk>, lsl #10
    lsr x<product9>, x<chunk>, #54
    umull v<even_sum>.2d, v<left5>.2s, v<right0>.s[0]
    umull v<odd_sum0>.2d, v<left5>.2s, v<right0>.s[1]
    umlal2 v<even_sum>.2d, v<left4>.4s, v<right0>.s[2]
    umlal2 v<odd_sum0>.2d, v<left4>.4s, v<right0>.s[3]
    umlal v<even_sum>.2d, v<left4>.2s, v<right1>.s[0]
    umlal v<odd_sum0>.2d, v<left4>.2s, v<right1>.s[1]
    umlal2 v<even_sum>.2d, v<left3>.4s, v<right1>.s[2]
    umlal2 v<odd_sum0>.2d, v<left3>.4s, v<right1>.s[3]
    umlal v<even_sum>.2d, v<left3>.2s, v<right2>.s[0]
    umlal v<odd_sum0>.2d, v<left3>.2s, v<right2>.s[1]
    umlal2 v<even_sum>.2d, v<left2>.4s, v<right2>.s[2]
    umlal2 v<odd_sum0>.2d, v<left2>.4s, v<right2>.s[3]
    umlal v<even_sum>.2d, v<left2>.2s, v<right3>.s[0]
    umlal v<odd_sum0>.2d, v<left2>.2s, v<right3>.s[1]
    umlal2 v<even_sum>.2d, v<left1>.4s, v<right3>.s[2]
    umlal2 v<odd_sum0>.2d, v<left1>.4s, v<right3>.s[3]
    umlal v<even_sum>.2d, v<left1>.2s, v<right4>.s[0]
    umlal v<odd_sum0>.2d, v<left1>.2s, v<right4>.s[1]
    umlal2 v<even_sum>.2d, v<left0>.4s, v<right4>.s[2]
    umlal2 v<odd_sum0>.2d, v<left0>.4s, v<right4>.s[3]
    umlal v<even_sum>.2d, v<left0>.2s, v<right5>.s[0]
    umlal v<odd_sum0>.2d, v<left0>.2s, v<right5>.s[1]
    ext v<joined>.16b, v<odd_sum1>.16b, v<odd_sum0>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product9>, x<product9>, x<chunk>, lsl #4
    umull2 v<even_sum>.2d, v<left5>.4s, v<right0>.s[0]
    umull2 v<odd_sum1>.2d, v<left5>.4s, v<right0>.s[1]
    umlal v<even_sum>.2d, v<left5>.2s, v<right0>.s[2]
    umlal v<odd_sum1>.2d, v<left5>.2s, v<right0>.s[3]
    umlal2 v<even_sum>.2d, v<left4>.4s, v<right1>.s[0]
    umlal2 v<odd_sum1>.2d, v<left4>.4s, v<right1>.s[1]
    umlal v<even_sum>.2d, v<left4>.2s, v<right1>.s[2]
    umlal v<odd_sum1>.2d, v<left4>.2s, v<right1>.s[3]
    umlal2 v<even_sum>.2d, v<left3>.4s, v<right2>.s[0]
    umlal2 v<odd_sum1>.2d, v<left3>.4s, v<right2>.s[1]
    umlal v<even_sum>.2d, v<left3>.2s, v<right2>.s[2]
    umlal v<odd_sum1>.2d, v<left3>.2s, v<right2>.s[3]
    umlal2 v<even_sum>.2d, v<left2>.4s, v<right3>.s[0]
    umlal2 v<odd_sum1>.2d, v<left2>.4s, v<right3>.s[1]
    umlal v<even_sum>.2d, v<left2>.2s, v<right3>.s[2]
    umlal v<odd_sum1>.2d, v<left2>.2s, v<right3>.s[3]
    umlal2 v<even_sum>.2d, v<left1>.4s, v<right4>.s[0]
    umlal2 v<odd_sum1>.2d, v<left1>.4s, v<right4>.s[1]
    umlal v<even_sum>.2d, v<left1>.2s, v<right4>.s[2]
    umlal v<odd_sum1>.2d, v<left1>.2s, v<right4>.s[3]
    umlal2 v<even_sum>.2d, v<left0>.4s, v<right5>.s[0]
    umlal2 v<odd_sum1>.2d, v<left0>.4s, v<right5>.s[1]
    umlal v<even_sum>.2d, v<left0>.2s, v<right5>.s[2]
    umlal v<odd_sum1>.2d, v<left0>.2s, v<right5>.s[3]
    ext v<joined>.16b, v<odd_sum0>.16b, v<odd_sum1>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product9>, x<product9>, x<chunk>, lsl #62
    lsr x<product10>, x<chunk>, #2
    umull2 v<even_sum>.2d, v<left5>.4s, v<right0>.s[2]
    umull2 v<odd_sum0>.2d, v<left5>.4s, v<right0>.s[3]
    umlal v<even_sum>.2d, v<left5>.2s, v<right1>.s[0]
    umlal v<odd_sum0>.2d, v<left5>.2s, v<right1>.s[1]
    umlal2 v<even_sum>.2d, v<left4>.4s, v<right1>.s[2]
    umlal2 v<odd_sum0>.2d, v<left4>.4s, v<right1>.s[3]
    umlal v<even_sum>.2d, v<left4>.2s, v<right2>.s[0]
    umlal v<odd_sum0>.2d, v<left4>.2s, v<right2>.s[1]
    umlal2 v<even_sum>.2d, v<left3>.4s, v<right2>.s[2]
    umlal2 v<odd_sum0>.2d, v<left3>.4s, v<right2>.s[3]
    umlal v<even_sum>.2d, v<left3>.2s, v<right3>.s[0]
    umlal v<odd_sum0>.2d, v<left3>.2s, v<right3>.s[1]
    umlal2 v<even_sum>.2d, v<left2>.4s, v<right3>.s[2]
    umlal2 v<odd_sum0>.2d, v<left2>.4s, v<right3>.s[3]
    umlal v<even_sum>.2d, v<left2>.2s, v<right4>.s[0]
    umlal v<odd_sum0>.2d, v<left2>.2s, v<right4>.s[1]
    umlal2 v<even_sum>.2d, v<left1>.4s, v<right4>.s[2]
    umlal2 v<odd_sum0>.2d, v<left1>.4s, v<right4>.s[3]
    umlal v<even_sum>.2d, v<left1>.2s, v<right5>.s[0]
    umlal v<odd_sum0>.2d, v<left1>.2s, v<right5>.s[1]
    umlal2 v<even_sum>.2d, v<left0>.4s, v<right5>.s[2]
    umlal2 v<odd_sum0>.2d, v<left0>.4s, v<right5>.s[3]
    ext v<joined>.16b, v<odd_sum1>.16b, v<odd_sum0>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product10>, x<product10>, x<chunk>, lsl #56
    lsr x<product11>, x<chunk>, #8
    umull2 v<even_sum>.2d, v<left5>.4s, v<right1>.s[0]
    umull2 v<odd_sum1>.2d, v<left5>.4s, v<right1>.s[1]
    umlal v<even_sum>.2d, v<left5>.2s, v<right1>.s[2]
    umlal v<odd_sum1>.2d, v<left5>.2s, v<right1>.s[3]
    umlal2 v<even_sum>.2d, v<left4>.4s, v<right2>.s[0]
    umlal2 v<odd_sum1>.2d, v<left4>.4s, v<right2>.s[1]
    umlal v<even_sum>.2d, v<left4>.2s, v<right2>.s[2]
    umlal v<odd_sum1>.2d, v<left4>.2s, v<right2>.s[3]
    umlal2 v<even_sum>.2d, v<left3>.4s, v<right3>.s[0]
    umlal2 v<odd_sum1>.2d, v<left3>.4s, v<right3>.s[1]
    umlal v<even_sum>.2d, v<left3>.2s, v<right3>.s[2]
    umlal v<odd_sum1>.2d, v<left3>.2s, v<right3>.s[3]
    umlal2 v<even_sum>.2d, v<left2>.4s, v<right4>.s[0]
    umlal2 v<odd_sum1>.2d, v<left2>.4s, v<right4>.s[1]
    umlal v<even_sum>.2d, v<left2>.2s, v<right4>.s[2]
    umlal v<odd_sum1>.2d, v<left2>.2s, v<right4>.s[3]
    umlal2 v<even_sum>.2d, v<left1>.4s, v<right5>.s[0]
    umlal2 v<odd_sum1>.2d, v<left1>.4s, v<right5>.s[1]
    umlal v<even_sum>.2d, v<left1>.2s, v<right5>.s[2]
    umlal v<odd_sum1>.2d, v<left1>.2s, v<right5>.s[3]
    ext v<joined>.16b, v<odd_sum0>.16b, v<odd_sum1>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product11>, x<product11>, x<chunk>, lsl #50
    lsr x<product12>, x<chunk>, #14
    umull2 v<even_sum>.2d, v<left5>.4s, v<right1>.s[2]
    umull2 v<odd_sum0>.2d, v<left5>.4s, v<right1>.s[3]
    umlal v<even_sum>.2d, v<left5>.2s, v<right2>.s[0]
    umlal v<odd_sum0>.2d, v<left5>.2s, v<right2>.s[1]
    umlal2 v<even_sum>.2d, v<left4>.4s, v<right2>.s[2]
    umlal2 v<odd_sum0>.2d, v<left4>.4s, v<right2>.s[3]
    umlal v<even_sum>.2d, v<left4>.2s, v<right3>.s[0]
    umlal v<odd_sum0>.2d, v<left4>.2s, v<right3>.s[1]
    umlal2 v<even_sum>.2d, v<left3>.4s, v<right3>.s[2]
    umlal2 v<odd_sum0>.2d, v<left3>.4s, v<right3>.s[3]
    umlal v<even_sum>.2d, v<left3>.2s, v<right4>.s[0]
    umlal v<odd_sum0>.2d, v<left3>.2s, v<right4>.s[1]
    umlal2 v<even_sum>.2d, v<left2>.4s, v<right4>.s[2]
    umlal2 v<odd_sum0>.2d, v<left2>.4s, v<right4>.s[3]
    umlal v<even_sum>.2d, v<left2>.2s, v<right5>.s[0]
    umlal v<odd_sum0>.2d, v<left2>.2s, v<right5>.s[1]
    umlal2 v<even_sum>.2d, v<left1>.4s, v<right5>.s[2]
    umlal2 v<odd_sum0>.2d, v<left1>.4s, v<right5>.s[3]
    ext v<joined>.16b, v<odd_sum1>.16b, v<odd_sum0>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product12>, x<product12>, x<chunk>, lsl #44
    lsr x<product13>, x<chunk>, #20
    umull2 v<even_sum>.2d, v<left5>.4s, v<right2>.s[0]
    umull2 v<odd_sum1>.2d, v<left5>.4s, v<right2>.s[1]
    umlal v<even_sum>.2d, v<left5>.2s, v<right2>.s[2]
    umlal v<odd_sum1>.2d, v<left5>.2s, v<right2>.s[3]
    umlal2 v<even_sum>.2d, v<left4>.4s, v<right3>.s[0]
    umlal2 v<odd_sum1>.2d, v<left4>.4s, v<right3>.s[1]
    umlal v<even_sum>.2d, v<left4>.2s, v<right3>.s[2]
    umlal v<odd_sum1>.2d, v<left4>.2s, v<right3>.s[3]
    umlal2 v<even_sum>.2d, v<left3>.4s, v<right4>.s[0]
    umlal2 v<odd_sum1>.2d, v<left3>.4s, v<right4>.s[1]
    umlal v<even_sum>.2d, v<left3>.2s, v<right4>.s[2]
    umlal v<odd_sum1>.2d, v<left3>.2s, v<right4>.s[3]
    umlal2 v<even_sum>.2d, v<left2>.4s, v<right5>.s[0]
    umlal2 v<odd_sum1>.2d, v<left2>.4s, v<right5>.s[1]
    umlal v<even_sum>.2d, v<left2>.2s, v<right5>.s[2]
    umlal v<odd_sum1>.2d, v<left2>.2s, v<right5>.s[3]
    ext v<joined>.16b, v<odd_sum0>.16b, v<odd_sum1>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product13>, x<product13>, x<chunk>, lsl #38
    lsr x<product14>, x<chunk>, #26
    umull2 v<even_sum>.2d, v<left5>.4s, v<right2>.s[2]
    umull2 v<odd_sum0>.2d, v<left5>.4s, v<right2>.s[3]
    umlal v<even_sum>.2d, v<left5>.2s, v<right3>.s[0]
    umlal v<odd_sum0>.2d, v<left5>.2s, v<right3>.s[1]
    umlal2 v<even_sum>.2d, v<left4>.4s, v<right3>.s[2]
    umlal2 v<odd_sum0>.2d, v<left4>.4s, v<right3>.s[3]
    umlal v<even_sum>.2d, v<left4>.2s, v<right4>.s[0]
    umlal v<odd_sum0>.2d, v<left4>.2s, v<right4>.s[1]
    umlal2 v<even_sum>.2d, v<left3>.4s, v<right4>.s[2]
    umlal2 v<odd_sum0>.2d, v<left3>.4s, v<right4>.s[3]
    umlal v<even_sum>.2d, v<left3>.2s, v<right5>.s[0]
    umlal v<odd_sum0>.2d, v<left3>.2s, v<right5>.s[1]
    umlal2 v<even_sum>.2d, v<left2>.4s, v<right5>.s[2]
    umlal2 v<odd_sum0>.2d, v<left2>.4s, v<right5>.s[3]
    ext v<joined>.16b, v<odd_sum1>.16b, v<odd_sum0>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product14>, x<product14>, x<chunk>, lsl #32
    lsr x<product15>, x<chunk>, #32
    umull2 v<even_sum>.2d, v<left5>.4s, v<right3>.s[0]
    umull2 v<odd_sum1>.2d, v<left5>.4s, v<right3>.s[1]
    umlal v<even_sum>.2d, v<left5>.2s, v<right3>.s[2]
    umlal v<odd_sum1>.2d, v<left5>.2s, v<right3>.s[3]
    umlal2 v<even_sum>.2d, v<left4>.4s, v<right4>.s[0]
    umlal2 v<odd_sum1>.2d, v<left4>.4s, v<right4>.s[1]
    umlal v<even_sum>.2d, v<left4>.2s, v<right4>.s[2]
    umlal v<odd_sum1>.2d, v<left4>.2s, v<right4>.s[3]
    umlal2 v<even_sum>.2d, v<left3>.4s, v<right5>.s[0]
    umlal2 v<odd_sum1>.2d, v<left3>.4s, v<right5>.s[1]
    umlal v<even_sum>.2d, v<left3>.2s, v<right5>.s[2]
    umlal v<odd_sum1>.2d, v<left3>.2s, v<right5>.s[3]
    ext v<joined>.16b, v<odd_sum0>.16b, v<odd_sum1>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product15>, x<product15>, x<chunk>, lsl #26
    lsr x<product16>, x<chunk>, #38
    umull2 v<even_sum>.2d, v<left5>.4s, v<right3>.s[2]
    umull2 v<odd_sum0>.2d, v<left5>.4s, v<right3>.s[3]
    umlal v<even_sum>.2d, v<left5>.2s, v<right4>.s[0]
    umlal v<odd_sum0>.2d, v<left5>.2s, v<right4>.s[1]
    umlal2 v<even_sum>.2d, v<left4>.4s, v<right4>.s[2]
    umlal2 v<odd_sum0>.2d, v<left4>.4s, v<right4>.s[3]
    umlal v<even_sum>.2d, v<left4>.2s, v<right5>.s[0]
    umlal v<odd_sum0>.2d, v<left4>.2s, v<right5>.s[1]
    umlal2 v<even_sum>.2d, v<left3>.4s, v<right5>.s[2]
    umlal2 v<odd_sum0>.2d, v<left3>.4s, v<right5>.s[3]
    ext v<joined>.16b, v<odd_sum1>.16b, v<odd_sum0>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product16>, x<product16>, x<chunk>, lsl #20
    lsr x<product17>, x<chunk>, #44
    umull2 v<even_sum>.2d, v<left5>.4s, v<right4>.s[0]
    umull2 v<odd_sum1>.2d, v<left5>.4s, v<right4>.s[1]
    umlal v<even_sum>.2d, v<left5>.2s, v<right4>.s[2]
    umlal v<odd_sum1>.2d, v<left5>.2s, v<right4>.s[3]
    umlal2 v<even_sum>.2d, v<left4>.4s, v<right5>.s[0]
    umlal2 v<odd_sum1>.2d, v<left4>.4s, v<right5>.s[1]
    umlal v<even_sum>.2d, v<left4>.2s, v<right5>.s[2]
    umlal v<odd_sum1>.2d, v<left4>.2s, v<right5>.s[3]
    ext v<joined>.16b, v<odd_sum0>.16b, v<odd_sum1>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product17>, x<product17>, x<chunk>, lsl #14
    lsr x<product18>, x<chunk>, #50
    umull2 v<even_sum>.2d, v<left5>.4s, v<right4>.s[2]
    umull2 v<odd_sum0>.2d, v<left5>.4s, v<right4>.s[3]
    umlal v<even_sum>.2d, v<left5>.2s, v<right5>.s[0]
    umlal v<odd_sum0>.2d, v<left5>.2s, v<right5>.s[1]
    umlal2 v<even_sum>.2d, v<left4>.4s, v<right5>.s[2]
    umlal2 v<odd_sum0>.2d, v<left4>.4s, v<right5>.s[3]
    ext v<joined>.16b, v<odd_sum1>.16b, v<odd_sum0>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product18>, x<product18>, x<chunk>, lsl #8
    lsr x<product19>, x<chunk>, #56
    umull2 v<even_sum>.2d, v<left5>.4s, v<right5>.s[0]
    umull2 v<odd_sum1>.2d, v<left5>.4s, v<right5>.s[1]
    umlal v<even_sum>.2d, v<left5>.2s, v<right5>.s[2]
    umlal v<odd_sum1>.2d, v<left5>.2s, v<right5>.s[3]
    ext v<joined>.16b, v<odd_sum0>.16b, v<odd_sum1>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product19>, x<product19>, x<chunk>, lsl #2
    umull2 v<even_sum>.2d, v<left5>.4s, v<right5>.s[2]
    umull2 v<odd_sum0>.2d, v<left5>.4s, v<right5>.s[3]
    ext v<joined>.16b, v<odd_sum1>.16b, v<odd_sum0>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product19>, x<product19>, x<chunk>, lsl #60
    lsr x<product20>, x<chunk>, #4
    umov x<even_word>, v<odd_sum0>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    orr x<product20>, x<product20>, x<even_word>, lsl #54
    umov x<cached0>, v0.d[0]
    adds x<product0>, x<cached0>, x<product0>
    umov x<cached0>, v0.d[1]
    adcs x<product1>, x<cached0>, x<product1>
    umov x<cached0>, v1.d[0]
    adcs x<product2>, x<cached0>, x<product2>
    umov x<cached0>, v1.d[1]
    adcs x<product3>, x<cached0>, x<product3>
    umov x<cached0>, v2.d[0]
    adcs x<product4>, x<cached0>, x<product4>
    umov x<cached0>, v2.d[1]
    adcs x<product5>, x<cached0>, x<product5>
    umov x<cached0>, v3.d[0]
    adcs x<product6>, x<cached0>, x<product6>
    umov x<cached0>, v3.d[1]
    adcs x<product7>, x<cached0>, x<product7>
    umov x<cached0>, v4.d[0]
    adcs x<product8>, x<cached0>, x<product8>
    umov x<cached0>, v4.d[1]
    adcs x<product9>, x<cached0>, x<product9>
    umov x<cached0>, v5.d[0]
    adcs x<product10>, x<cached0>, x<product10>
    umov x<cached0>, v5.d[1]
    adcs x<product11>, x<cached0>, x<product11>
    umov x<cached0>, v6.d[0]
    adcs x<product12>, x<cached0>, x<product12>
    umov x<cached0>, v6.d[1]
    adcs x<product13>, x<cached0>, x<product13>
    umov x<cached0>, v7.d[0]
    adcs x<product14>, x<cached0>, x<product14>
    umov x<cached0>, v7.d[1]
    adcs x<product15>, x<cached0>, x<product15>
    umov x<cached0>, v8.d[0]
    adcs x<product16>, x<cached0>, x<product16>
    umov x<cached0>, v8.d[1]
    adcs x<product17>, x<cached0>, x<product17>
    umov x<cached0>, v9.d[0]
    adcs x<product18>, x<cached0>, x<product18>
    umov x<cached0>, v9.d[1]
    adcs x<product19>, x<cached0>, x<product19>
    umov x<cached0>, v10.d[0]
    adc x<product20>, x<cached0>, x<product20>
    mov x<modulus_top_plus_one>, #0x11000000

    // W = 2^64, R = W^11 and p = 285212672*W^10 - 1.
    // m = ((T mod R)*(1+285212672*W^10)) mod R. The carry from its top word is e.
    mul x<partial_mont>, x<product0>, x<modulus_top_plus_one>
    adds x<product10>, x<product10>, x<partial_mont>
    // U = (T + m*p)/R = (T >> 704) + floor(285212672*m/W) + e.
    mul x<partial_mont>, x<product1>, x<modulus_top_plus_one>
    adcs x<product11>, x<product11>, x<partial_mont>
    mul x<partial_mont>, x<product2>, x<modulus_top_plus_one>
    adcs x<product12>, x<product12>, x<partial_mont>
    mul x<partial_mont>, x<product3>, x<modulus_top_plus_one>
    adcs x<product13>, x<product13>, x<partial_mont>
    mul x<partial_mont>, x<product4>, x<modulus_top_plus_one>
    adcs x<product14>, x<product14>, x<partial_mont>
    mul x<partial_mont>, x<product5>, x<modulus_top_plus_one>
    adcs x<product15>, x<product15>, x<partial_mont>
    mul x<partial_mont>, x<product6>, x<modulus_top_plus_one>
    adcs x<product16>, x<product16>, x<partial_mont>
    mul x<partial_mont>, x<product7>, x<modulus_top_plus_one>
    adcs x<product17>, x<product17>, x<partial_mont>
    mul x<partial_mont>, x<product8>, x<modulus_top_plus_one>
    adcs x<product18>, x<product18>, x<partial_mont>
    mul x<partial_mont>, x<product9>, x<modulus_top_plus_one>
    adcs x<product19>, x<product19>, x<partial_mont>
    mul x<partial_mont>, x<product10>, x<modulus_top_plus_one>
    adcs x<product20>, x<product20>, x<partial_mont>
    adc x<result_top>, xzr, xzr
    // Add the upper halves and bias U by one for the final subtraction.
    umulh x<partial_mont>, x<product0>, x<modulus_top_plus_one>
    add x<partial_mont>, x<partial_mont>, #1
    adds x<product11>, x<product11>, x<partial_mont>
    umulh x<partial_mont>, x<product1>, x<modulus_top_plus_one>
    adcs x<product12>, x<product12>, x<partial_mont>
    umulh x<partial_mont>, x<product2>, x<modulus_top_plus_one>
    adcs x<product13>, x<product13>, x<partial_mont>
    umulh x<partial_mont>, x<product3>, x<modulus_top_plus_one>
    adcs x<product14>, x<product14>, x<partial_mont>
    umulh x<partial_mont>, x<product4>, x<modulus_top_plus_one>
    adcs x<product15>, x<product15>, x<partial_mont>
    umulh x<partial_mont>, x<product5>, x<modulus_top_plus_one>
    adcs x<product16>, x<product16>, x<partial_mont>
    umulh x<partial_mont>, x<product6>, x<modulus_top_plus_one>
    adcs x<product17>, x<product17>, x<partial_mont>
    umulh x<partial_mont>, x<product7>, x<modulus_top_plus_one>
    adcs x<product18>, x<product18>, x<partial_mont>
    umulh x<partial_mont>, x<product8>, x<modulus_top_plus_one>
    adcs x<product19>, x<product19>, x<partial_mont>
    umulh x<partial_mont>, x<product9>, x<modulus_top_plus_one>
    adcs x<product20>, x<product20>, x<partial_mont>
    umulh x<partial_mont>, x<product10>, x<modulus_top_plus_one>
    adc x<result_top>, x<result_top>, x<partial_mont>

    // If S >= 285212672*2^640, subtract 285212672*2^640. Otherwise restore X = S-1.
    cmp x<result_top>, x<modulus_top_plus_one>
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    sbcs x<product11>, x<product11>, xzr
    sbcs x<product12>, x<product12>, xzr
    sbcs x<product13>, x<product13>, xzr
    sbcs x<product14>, x<product14>, xzr
    sbcs x<product15>, x<product15>, xzr
    sbcs x<product16>, x<product16>, xzr
    sbcs x<product17>, x<product17>, xzr
    sbcs x<product18>, x<product18>, xzr
    sbcs x<product19>, x<product19>, xzr
    sbcs x<product20>, x<product20>, xzr
    sbc x<result_top>, x<result_top>, xzr
    sub x<result_top>, x<result_top>, x<top_correction>
    fmov d11, x<product11>
    ins v11.d[1], x<product12>
    fmov d12, x<product13>
    ins v12.d[1], x<product14>
    fmov d13, x<product15>
    ins v13.d[1], x<product16>
    fmov d14, x<product17>
    ins v14.d[1], x<product18>
    fmov d15, x<product19>
    ins v15.d[1], x<product20>
    dup v16.2d, x<result_top>
slothy_zone1_end:

slothy_zone2_begin:
    ldp x<operand0>, x<operand1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<operand2>, x<operand3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<operand4>, x<operand5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<operand6>, x<operand7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<operand8>, x<operand9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldr x<operand10>, [x1, #80] // @slothy:reads=[field_buffers]
    ldp x<other0>, x<other1>, [x1, #88] // @slothy:reads=[field_buffers]
    ldp x<other2>, x<other3>, [x1, #104] // @slothy:reads=[field_buffers]
    ldp x<other4>, x<other5>, [x1, #120] // @slothy:reads=[field_buffers]
    ldp x<other6>, x<other7>, [x1, #136] // @slothy:reads=[field_buffers]
    ldp x<other8>, x<other9>, [x1, #152] // @slothy:reads=[field_buffers]
    ldr x<other10>, [x1, #168] // @slothy:reads=[field_buffers]
    adds x<operand0>, x<operand0>, x<other0>
    adcs x<operand1>, x<operand1>, x<other1>
    adcs x<operand2>, x<operand2>, x<other2>
    adcs x<operand3>, x<operand3>, x<other3>
    adcs x<operand4>, x<operand4>, x<other4>
    adcs x<operand5>, x<operand5>, x<other5>
    adcs x<operand6>, x<operand6>, x<other6>
    adcs x<operand7>, x<operand7>, x<other7>
    adcs x<operand8>, x<operand8>, x<other8>
    adcs x<operand9>, x<operand9>, x<other9>
    adc x<operand10>, x<operand10>, x<other10>
    ubfx x<digit_digit0>, x<operand0>, #0, #29
    ubfx x<digit_digit1>, x<operand0>, #29, #29
    extr x<digit_digit2>, x<operand1>, x<operand0>, #58
    and x<digit_digit2>, x<digit_digit2>, #0x1fffffff
    ubfx x<digit_digit3>, x<operand1>, #23, #29
    extr x<digit_digit4>, x<operand2>, x<operand1>, #52
    and x<digit_digit4>, x<digit_digit4>, #0x1fffffff
    ubfx x<digit_digit5>, x<operand2>, #17, #29
    extr x<digit_digit6>, x<operand3>, x<operand2>, #46
    and x<digit_digit6>, x<digit_digit6>, #0x1fffffff
    ubfx x<digit_digit7>, x<operand3>, #11, #29
    extr x<digit_digit8>, x<operand4>, x<operand3>, #40
    and x<digit_digit8>, x<digit_digit8>, #0x1fffffff
    ubfx x<digit_digit9>, x<operand4>, #5, #29
    ubfx x<digit_digit10>, x<operand4>, #34, #29
    extr x<digit_digit11>, x<operand5>, x<operand4>, #63
    and x<digit_digit11>, x<digit_digit11>, #0x1fffffff
    ubfx x<digit_digit12>, x<operand5>, #28, #29
    extr x<digit_digit13>, x<operand6>, x<operand5>, #57
    and x<digit_digit13>, x<digit_digit13>, #0x1fffffff
    ubfx x<digit_digit14>, x<operand6>, #22, #29
    extr x<digit_digit15>, x<operand7>, x<operand6>, #51
    and x<digit_digit15>, x<digit_digit15>, #0x1fffffff
    ubfx x<digit_digit16>, x<operand7>, #16, #29
    extr x<digit_digit17>, x<operand8>, x<operand7>, #45
    and x<digit_digit17>, x<digit_digit17>, #0x1fffffff
    ubfx x<digit_digit18>, x<operand8>, #10, #29
    extr x<digit_digit19>, x<operand9>, x<operand8>, #39
    and x<digit_digit19>, x<digit_digit19>, #0x1fffffff
    ubfx x<digit_digit20>, x<operand9>, #4, #29
    ubfx x<digit_digit21>, x<operand9>, #33, #29
    extr x<digit_digit22>, x<operand10>, x<operand9>, #62
    and x<digit_digit22>, x<digit_digit22>, #0x1fffffff
    ubfx x<digit_digit23>, x<operand10>, #27, #4
    orr x<pack_pair>, x<digit_digit0>, x<digit_digit1>, lsl #32
    fmov d<left0>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit2>, x<digit_digit3>, lsl #32
    ins v<left0>.d[1], x<pack_pair>
    orr x<pack_pair>, x<digit_digit4>, x<digit_digit5>, lsl #32
    fmov d<left1>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit6>, x<digit_digit7>, lsl #32
    ins v<left1>.d[1], x<pack_pair>
    orr x<pack_pair>, x<digit_digit8>, x<digit_digit9>, lsl #32
    fmov d<left2>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit10>, x<digit_digit11>, lsl #32
    ins v<left2>.d[1], x<pack_pair>
    orr x<pack_pair>, x<digit_digit12>, x<digit_digit13>, lsl #32
    fmov d<left3>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit14>, x<digit_digit15>, lsl #32
    ins v<left3>.d[1], x<pack_pair>
    orr x<pack_pair>, x<digit_digit16>, x<digit_digit17>, lsl #32
    fmov d<left4>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit18>, x<digit_digit19>, lsl #32
    ins v<left4>.d[1], x<pack_pair>
    orr x<pack_pair>, x<digit_digit20>, x<digit_digit21>, lsl #32
    fmov d<left5>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit22>, x<digit_digit23>, lsl #32
    ins v<left5>.d[1], x<pack_pair>
    ldp x<operand0>, x<operand1>, [x2, #88] // @slothy:reads=[field_buffers]
    ldp x<operand2>, x<operand3>, [x2, #104] // @slothy:reads=[field_buffers]
    ldp x<operand4>, x<operand5>, [x2, #120] // @slothy:reads=[field_buffers]
    ldp x<operand6>, x<operand7>, [x2, #136] // @slothy:reads=[field_buffers]
    ldp x<operand8>, x<operand9>, [x2, #152] // @slothy:reads=[field_buffers]
    ldr x<operand10>, [x2, #168] // @slothy:reads=[field_buffers]
    ubfx x<digit_digit0>, x<operand0>, #0, #29
    ubfx x<digit_digit1>, x<operand0>, #29, #29
    extr x<digit_digit2>, x<operand1>, x<operand0>, #58
    and x<digit_digit2>, x<digit_digit2>, #0x1fffffff
    ubfx x<digit_digit3>, x<operand1>, #23, #29
    extr x<digit_digit4>, x<operand2>, x<operand1>, #52
    and x<digit_digit4>, x<digit_digit4>, #0x1fffffff
    ubfx x<digit_digit5>, x<operand2>, #17, #29
    extr x<digit_digit6>, x<operand3>, x<operand2>, #46
    and x<digit_digit6>, x<digit_digit6>, #0x1fffffff
    ubfx x<digit_digit7>, x<operand3>, #11, #29
    extr x<digit_digit8>, x<operand4>, x<operand3>, #40
    and x<digit_digit8>, x<digit_digit8>, #0x1fffffff
    ubfx x<digit_digit9>, x<operand4>, #5, #29
    ubfx x<digit_digit10>, x<operand4>, #34, #29
    extr x<digit_digit11>, x<operand5>, x<operand4>, #63
    and x<digit_digit11>, x<digit_digit11>, #0x1fffffff
    ubfx x<digit_digit12>, x<operand5>, #28, #29
    extr x<digit_digit13>, x<operand6>, x<operand5>, #57
    and x<digit_digit13>, x<digit_digit13>, #0x1fffffff
    ubfx x<digit_digit14>, x<operand6>, #22, #29
    extr x<digit_digit15>, x<operand7>, x<operand6>, #51
    and x<digit_digit15>, x<digit_digit15>, #0x1fffffff
    ubfx x<digit_digit16>, x<operand7>, #16, #29
    extr x<digit_digit17>, x<operand8>, x<operand7>, #45
    and x<digit_digit17>, x<digit_digit17>, #0x1fffffff
    ubfx x<digit_digit18>, x<operand8>, #10, #29
    extr x<digit_digit19>, x<operand9>, x<operand8>, #39
    and x<digit_digit19>, x<digit_digit19>, #0x1fffffff
    ubfx x<digit_digit20>, x<operand9>, #4, #29
    ubfx x<digit_digit21>, x<operand9>, #33, #29
    extr x<digit_digit22>, x<operand10>, x<operand9>, #62
    and x<digit_digit22>, x<digit_digit22>, #0x1fffffff
    ubfx x<digit_digit23>, x<operand10>, #27, #4
    orr x<pack_pair>, x<digit_digit0>, x<digit_digit1>, lsl #32
    fmov d<right0>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit2>, x<digit_digit3>, lsl #32
    ins v<right0>.d[1], x<pack_pair>
    orr x<pack_pair>, x<digit_digit4>, x<digit_digit5>, lsl #32
    fmov d<right1>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit6>, x<digit_digit7>, lsl #32
    ins v<right1>.d[1], x<pack_pair>
    orr x<pack_pair>, x<digit_digit8>, x<digit_digit9>, lsl #32
    fmov d<right2>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit10>, x<digit_digit11>, lsl #32
    ins v<right2>.d[1], x<pack_pair>
    orr x<pack_pair>, x<digit_digit12>, x<digit_digit13>, lsl #32
    fmov d<right3>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit14>, x<digit_digit15>, lsl #32
    ins v<right3>.d[1], x<pack_pair>
    orr x<pack_pair>, x<digit_digit16>, x<digit_digit17>, lsl #32
    fmov d<right4>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit18>, x<digit_digit19>, lsl #32
    ins v<right4>.d[1], x<pack_pair>
    orr x<pack_pair>, x<digit_digit20>, x<digit_digit21>, lsl #32
    fmov d<right5>, x<pack_pair>
    orr x<pack_pair>, x<digit_digit22>, x<digit_digit23>, lsl #32
    ins v<right5>.d[1], x<pack_pair>
    mov x<carry>, #0
    movi v<odd_sum1>.16b, #0
    umull v<even_sum>.2d, v<left0>.2s, v<right0>.s[0]
    umull v<odd_sum0>.2d, v<left0>.2s, v<right0>.s[1]
    ext v<joined>.16b, v<odd_sum1>.16b, v<odd_sum0>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    mov x<product0>, x<chunk>
    umull2 v<even_sum>.2d, v<left0>.4s, v<right0>.s[0]
    umull2 v<odd_sum1>.2d, v<left0>.4s, v<right0>.s[1]
    umlal v<even_sum>.2d, v<left0>.2s, v<right0>.s[2]
    umlal v<odd_sum1>.2d, v<left0>.2s, v<right0>.s[3]
    ext v<joined>.16b, v<odd_sum0>.16b, v<odd_sum1>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product0>, x<product0>, x<chunk>, lsl #58
    lsr x<product1>, x<chunk>, #6
    umull v<even_sum>.2d, v<left1>.2s, v<right0>.s[0]
    umull v<odd_sum0>.2d, v<left1>.2s, v<right0>.s[1]
    umlal2 v<even_sum>.2d, v<left0>.4s, v<right0>.s[2]
    umlal2 v<odd_sum0>.2d, v<left0>.4s, v<right0>.s[3]
    umlal v<even_sum>.2d, v<left0>.2s, v<right1>.s[0]
    umlal v<odd_sum0>.2d, v<left0>.2s, v<right1>.s[1]
    ext v<joined>.16b, v<odd_sum1>.16b, v<odd_sum0>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product1>, x<product1>, x<chunk>, lsl #52
    lsr x<product2>, x<chunk>, #12
    umull2 v<even_sum>.2d, v<left1>.4s, v<right0>.s[0]
    umull2 v<odd_sum1>.2d, v<left1>.4s, v<right0>.s[1]
    umlal v<even_sum>.2d, v<left1>.2s, v<right0>.s[2]
    umlal v<odd_sum1>.2d, v<left1>.2s, v<right0>.s[3]
    umlal2 v<even_sum>.2d, v<left0>.4s, v<right1>.s[0]
    umlal2 v<odd_sum1>.2d, v<left0>.4s, v<right1>.s[1]
    umlal v<even_sum>.2d, v<left0>.2s, v<right1>.s[2]
    umlal v<odd_sum1>.2d, v<left0>.2s, v<right1>.s[3]
    ext v<joined>.16b, v<odd_sum0>.16b, v<odd_sum1>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product2>, x<product2>, x<chunk>, lsl #46
    lsr x<product3>, x<chunk>, #18
    umull v<even_sum>.2d, v<left2>.2s, v<right0>.s[0]
    umull v<odd_sum0>.2d, v<left2>.2s, v<right0>.s[1]
    umlal2 v<even_sum>.2d, v<left1>.4s, v<right0>.s[2]
    umlal2 v<odd_sum0>.2d, v<left1>.4s, v<right0>.s[3]
    umlal v<even_sum>.2d, v<left1>.2s, v<right1>.s[0]
    umlal v<odd_sum0>.2d, v<left1>.2s, v<right1>.s[1]
    umlal2 v<even_sum>.2d, v<left0>.4s, v<right1>.s[2]
    umlal2 v<odd_sum0>.2d, v<left0>.4s, v<right1>.s[3]
    umlal v<even_sum>.2d, v<left0>.2s, v<right2>.s[0]
    umlal v<odd_sum0>.2d, v<left0>.2s, v<right2>.s[1]
    ext v<joined>.16b, v<odd_sum1>.16b, v<odd_sum0>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product3>, x<product3>, x<chunk>, lsl #40
    lsr x<product4>, x<chunk>, #24
    umull2 v<even_sum>.2d, v<left2>.4s, v<right0>.s[0]
    umull2 v<odd_sum1>.2d, v<left2>.4s, v<right0>.s[1]
    umlal v<even_sum>.2d, v<left2>.2s, v<right0>.s[2]
    umlal v<odd_sum1>.2d, v<left2>.2s, v<right0>.s[3]
    umlal2 v<even_sum>.2d, v<left1>.4s, v<right1>.s[0]
    umlal2 v<odd_sum1>.2d, v<left1>.4s, v<right1>.s[1]
    umlal v<even_sum>.2d, v<left1>.2s, v<right1>.s[2]
    umlal v<odd_sum1>.2d, v<left1>.2s, v<right1>.s[3]
    umlal2 v<even_sum>.2d, v<left0>.4s, v<right2>.s[0]
    umlal2 v<odd_sum1>.2d, v<left0>.4s, v<right2>.s[1]
    umlal v<even_sum>.2d, v<left0>.2s, v<right2>.s[2]
    umlal v<odd_sum1>.2d, v<left0>.2s, v<right2>.s[3]
    ext v<joined>.16b, v<odd_sum0>.16b, v<odd_sum1>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product4>, x<product4>, x<chunk>, lsl #34
    lsr x<product5>, x<chunk>, #30
    umull v<even_sum>.2d, v<left3>.2s, v<right0>.s[0]
    umull v<odd_sum0>.2d, v<left3>.2s, v<right0>.s[1]
    umlal2 v<even_sum>.2d, v<left2>.4s, v<right0>.s[2]
    umlal2 v<odd_sum0>.2d, v<left2>.4s, v<right0>.s[3]
    umlal v<even_sum>.2d, v<left2>.2s, v<right1>.s[0]
    umlal v<odd_sum0>.2d, v<left2>.2s, v<right1>.s[1]
    umlal2 v<even_sum>.2d, v<left1>.4s, v<right1>.s[2]
    umlal2 v<odd_sum0>.2d, v<left1>.4s, v<right1>.s[3]
    umlal v<even_sum>.2d, v<left1>.2s, v<right2>.s[0]
    umlal v<odd_sum0>.2d, v<left1>.2s, v<right2>.s[1]
    umlal2 v<even_sum>.2d, v<left0>.4s, v<right2>.s[2]
    umlal2 v<odd_sum0>.2d, v<left0>.4s, v<right2>.s[3]
    umlal v<even_sum>.2d, v<left0>.2s, v<right3>.s[0]
    umlal v<odd_sum0>.2d, v<left0>.2s, v<right3>.s[1]
    ext v<joined>.16b, v<odd_sum1>.16b, v<odd_sum0>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product5>, x<product5>, x<chunk>, lsl #28
    lsr x<product6>, x<chunk>, #36
    umull2 v<even_sum>.2d, v<left3>.4s, v<right0>.s[0]
    umull2 v<odd_sum1>.2d, v<left3>.4s, v<right0>.s[1]
    umlal v<even_sum>.2d, v<left3>.2s, v<right0>.s[2]
    umlal v<odd_sum1>.2d, v<left3>.2s, v<right0>.s[3]
    umlal2 v<even_sum>.2d, v<left2>.4s, v<right1>.s[0]
    umlal2 v<odd_sum1>.2d, v<left2>.4s, v<right1>.s[1]
    umlal v<even_sum>.2d, v<left2>.2s, v<right1>.s[2]
    umlal v<odd_sum1>.2d, v<left2>.2s, v<right1>.s[3]
    umlal2 v<even_sum>.2d, v<left1>.4s, v<right2>.s[0]
    umlal2 v<odd_sum1>.2d, v<left1>.4s, v<right2>.s[1]
    umlal v<even_sum>.2d, v<left1>.2s, v<right2>.s[2]
    umlal v<odd_sum1>.2d, v<left1>.2s, v<right2>.s[3]
    umlal2 v<even_sum>.2d, v<left0>.4s, v<right3>.s[0]
    umlal2 v<odd_sum1>.2d, v<left0>.4s, v<right3>.s[1]
    umlal v<even_sum>.2d, v<left0>.2s, v<right3>.s[2]
    umlal v<odd_sum1>.2d, v<left0>.2s, v<right3>.s[3]
    ext v<joined>.16b, v<odd_sum0>.16b, v<odd_sum1>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product6>, x<product6>, x<chunk>, lsl #22
    lsr x<product7>, x<chunk>, #42
    umull v<even_sum>.2d, v<left4>.2s, v<right0>.s[0]
    umull v<odd_sum0>.2d, v<left4>.2s, v<right0>.s[1]
    umlal2 v<even_sum>.2d, v<left3>.4s, v<right0>.s[2]
    umlal2 v<odd_sum0>.2d, v<left3>.4s, v<right0>.s[3]
    umlal v<even_sum>.2d, v<left3>.2s, v<right1>.s[0]
    umlal v<odd_sum0>.2d, v<left3>.2s, v<right1>.s[1]
    umlal2 v<even_sum>.2d, v<left2>.4s, v<right1>.s[2]
    umlal2 v<odd_sum0>.2d, v<left2>.4s, v<right1>.s[3]
    umlal v<even_sum>.2d, v<left2>.2s, v<right2>.s[0]
    umlal v<odd_sum0>.2d, v<left2>.2s, v<right2>.s[1]
    umlal2 v<even_sum>.2d, v<left1>.4s, v<right2>.s[2]
    umlal2 v<odd_sum0>.2d, v<left1>.4s, v<right2>.s[3]
    umlal v<even_sum>.2d, v<left1>.2s, v<right3>.s[0]
    umlal v<odd_sum0>.2d, v<left1>.2s, v<right3>.s[1]
    umlal2 v<even_sum>.2d, v<left0>.4s, v<right3>.s[2]
    umlal2 v<odd_sum0>.2d, v<left0>.4s, v<right3>.s[3]
    umlal v<even_sum>.2d, v<left0>.2s, v<right4>.s[0]
    umlal v<odd_sum0>.2d, v<left0>.2s, v<right4>.s[1]
    ext v<joined>.16b, v<odd_sum1>.16b, v<odd_sum0>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product7>, x<product7>, x<chunk>, lsl #16
    lsr x<product8>, x<chunk>, #48
    umull2 v<even_sum>.2d, v<left4>.4s, v<right0>.s[0]
    umull2 v<odd_sum1>.2d, v<left4>.4s, v<right0>.s[1]
    umlal v<even_sum>.2d, v<left4>.2s, v<right0>.s[2]
    umlal v<odd_sum1>.2d, v<left4>.2s, v<right0>.s[3]
    umlal2 v<even_sum>.2d, v<left3>.4s, v<right1>.s[0]
    umlal2 v<odd_sum1>.2d, v<left3>.4s, v<right1>.s[1]
    umlal v<even_sum>.2d, v<left3>.2s, v<right1>.s[2]
    umlal v<odd_sum1>.2d, v<left3>.2s, v<right1>.s[3]
    umlal2 v<even_sum>.2d, v<left2>.4s, v<right2>.s[0]
    umlal2 v<odd_sum1>.2d, v<left2>.4s, v<right2>.s[1]
    umlal v<even_sum>.2d, v<left2>.2s, v<right2>.s[2]
    umlal v<odd_sum1>.2d, v<left2>.2s, v<right2>.s[3]
    umlal2 v<even_sum>.2d, v<left1>.4s, v<right3>.s[0]
    umlal2 v<odd_sum1>.2d, v<left1>.4s, v<right3>.s[1]
    umlal v<even_sum>.2d, v<left1>.2s, v<right3>.s[2]
    umlal v<odd_sum1>.2d, v<left1>.2s, v<right3>.s[3]
    umlal2 v<even_sum>.2d, v<left0>.4s, v<right4>.s[0]
    umlal2 v<odd_sum1>.2d, v<left0>.4s, v<right4>.s[1]
    umlal v<even_sum>.2d, v<left0>.2s, v<right4>.s[2]
    umlal v<odd_sum1>.2d, v<left0>.2s, v<right4>.s[3]
    ext v<joined>.16b, v<odd_sum0>.16b, v<odd_sum1>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product8>, x<product8>, x<chunk>, lsl #10
    lsr x<product9>, x<chunk>, #54
    umull v<even_sum>.2d, v<left5>.2s, v<right0>.s[0]
    umull v<odd_sum0>.2d, v<left5>.2s, v<right0>.s[1]
    umlal2 v<even_sum>.2d, v<left4>.4s, v<right0>.s[2]
    umlal2 v<odd_sum0>.2d, v<left4>.4s, v<right0>.s[3]
    umlal v<even_sum>.2d, v<left4>.2s, v<right1>.s[0]
    umlal v<odd_sum0>.2d, v<left4>.2s, v<right1>.s[1]
    umlal2 v<even_sum>.2d, v<left3>.4s, v<right1>.s[2]
    umlal2 v<odd_sum0>.2d, v<left3>.4s, v<right1>.s[3]
    umlal v<even_sum>.2d, v<left3>.2s, v<right2>.s[0]
    umlal v<odd_sum0>.2d, v<left3>.2s, v<right2>.s[1]
    umlal2 v<even_sum>.2d, v<left2>.4s, v<right2>.s[2]
    umlal2 v<odd_sum0>.2d, v<left2>.4s, v<right2>.s[3]
    umlal v<even_sum>.2d, v<left2>.2s, v<right3>.s[0]
    umlal v<odd_sum0>.2d, v<left2>.2s, v<right3>.s[1]
    umlal2 v<even_sum>.2d, v<left1>.4s, v<right3>.s[2]
    umlal2 v<odd_sum0>.2d, v<left1>.4s, v<right3>.s[3]
    umlal v<even_sum>.2d, v<left1>.2s, v<right4>.s[0]
    umlal v<odd_sum0>.2d, v<left1>.2s, v<right4>.s[1]
    umlal2 v<even_sum>.2d, v<left0>.4s, v<right4>.s[2]
    umlal2 v<odd_sum0>.2d, v<left0>.4s, v<right4>.s[3]
    umlal v<even_sum>.2d, v<left0>.2s, v<right5>.s[0]
    umlal v<odd_sum0>.2d, v<left0>.2s, v<right5>.s[1]
    ext v<joined>.16b, v<odd_sum1>.16b, v<odd_sum0>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product9>, x<product9>, x<chunk>, lsl #4
    umull2 v<even_sum>.2d, v<left5>.4s, v<right0>.s[0]
    umull2 v<odd_sum1>.2d, v<left5>.4s, v<right0>.s[1]
    umlal v<even_sum>.2d, v<left5>.2s, v<right0>.s[2]
    umlal v<odd_sum1>.2d, v<left5>.2s, v<right0>.s[3]
    umlal2 v<even_sum>.2d, v<left4>.4s, v<right1>.s[0]
    umlal2 v<odd_sum1>.2d, v<left4>.4s, v<right1>.s[1]
    umlal v<even_sum>.2d, v<left4>.2s, v<right1>.s[2]
    umlal v<odd_sum1>.2d, v<left4>.2s, v<right1>.s[3]
    umlal2 v<even_sum>.2d, v<left3>.4s, v<right2>.s[0]
    umlal2 v<odd_sum1>.2d, v<left3>.4s, v<right2>.s[1]
    umlal v<even_sum>.2d, v<left3>.2s, v<right2>.s[2]
    umlal v<odd_sum1>.2d, v<left3>.2s, v<right2>.s[3]
    umlal2 v<even_sum>.2d, v<left2>.4s, v<right3>.s[0]
    umlal2 v<odd_sum1>.2d, v<left2>.4s, v<right3>.s[1]
    umlal v<even_sum>.2d, v<left2>.2s, v<right3>.s[2]
    umlal v<odd_sum1>.2d, v<left2>.2s, v<right3>.s[3]
    umlal2 v<even_sum>.2d, v<left1>.4s, v<right4>.s[0]
    umlal2 v<odd_sum1>.2d, v<left1>.4s, v<right4>.s[1]
    umlal v<even_sum>.2d, v<left1>.2s, v<right4>.s[2]
    umlal v<odd_sum1>.2d, v<left1>.2s, v<right4>.s[3]
    umlal2 v<even_sum>.2d, v<left0>.4s, v<right5>.s[0]
    umlal2 v<odd_sum1>.2d, v<left0>.4s, v<right5>.s[1]
    umlal v<even_sum>.2d, v<left0>.2s, v<right5>.s[2]
    umlal v<odd_sum1>.2d, v<left0>.2s, v<right5>.s[3]
    ext v<joined>.16b, v<odd_sum0>.16b, v<odd_sum1>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product9>, x<product9>, x<chunk>, lsl #62
    lsr x<product10>, x<chunk>, #2
    umull2 v<even_sum>.2d, v<left5>.4s, v<right0>.s[2]
    umull2 v<odd_sum0>.2d, v<left5>.4s, v<right0>.s[3]
    umlal v<even_sum>.2d, v<left5>.2s, v<right1>.s[0]
    umlal v<odd_sum0>.2d, v<left5>.2s, v<right1>.s[1]
    umlal2 v<even_sum>.2d, v<left4>.4s, v<right1>.s[2]
    umlal2 v<odd_sum0>.2d, v<left4>.4s, v<right1>.s[3]
    umlal v<even_sum>.2d, v<left4>.2s, v<right2>.s[0]
    umlal v<odd_sum0>.2d, v<left4>.2s, v<right2>.s[1]
    umlal2 v<even_sum>.2d, v<left3>.4s, v<right2>.s[2]
    umlal2 v<odd_sum0>.2d, v<left3>.4s, v<right2>.s[3]
    umlal v<even_sum>.2d, v<left3>.2s, v<right3>.s[0]
    umlal v<odd_sum0>.2d, v<left3>.2s, v<right3>.s[1]
    umlal2 v<even_sum>.2d, v<left2>.4s, v<right3>.s[2]
    umlal2 v<odd_sum0>.2d, v<left2>.4s, v<right3>.s[3]
    umlal v<even_sum>.2d, v<left2>.2s, v<right4>.s[0]
    umlal v<odd_sum0>.2d, v<left2>.2s, v<right4>.s[1]
    umlal2 v<even_sum>.2d, v<left1>.4s, v<right4>.s[2]
    umlal2 v<odd_sum0>.2d, v<left1>.4s, v<right4>.s[3]
    umlal v<even_sum>.2d, v<left1>.2s, v<right5>.s[0]
    umlal v<odd_sum0>.2d, v<left1>.2s, v<right5>.s[1]
    umlal2 v<even_sum>.2d, v<left0>.4s, v<right5>.s[2]
    umlal2 v<odd_sum0>.2d, v<left0>.4s, v<right5>.s[3]
    ext v<joined>.16b, v<odd_sum1>.16b, v<odd_sum0>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product10>, x<product10>, x<chunk>, lsl #56
    lsr x<product11>, x<chunk>, #8
    umull2 v<even_sum>.2d, v<left5>.4s, v<right1>.s[0]
    umull2 v<odd_sum1>.2d, v<left5>.4s, v<right1>.s[1]
    umlal v<even_sum>.2d, v<left5>.2s, v<right1>.s[2]
    umlal v<odd_sum1>.2d, v<left5>.2s, v<right1>.s[3]
    umlal2 v<even_sum>.2d, v<left4>.4s, v<right2>.s[0]
    umlal2 v<odd_sum1>.2d, v<left4>.4s, v<right2>.s[1]
    umlal v<even_sum>.2d, v<left4>.2s, v<right2>.s[2]
    umlal v<odd_sum1>.2d, v<left4>.2s, v<right2>.s[3]
    umlal2 v<even_sum>.2d, v<left3>.4s, v<right3>.s[0]
    umlal2 v<odd_sum1>.2d, v<left3>.4s, v<right3>.s[1]
    umlal v<even_sum>.2d, v<left3>.2s, v<right3>.s[2]
    umlal v<odd_sum1>.2d, v<left3>.2s, v<right3>.s[3]
    umlal2 v<even_sum>.2d, v<left2>.4s, v<right4>.s[0]
    umlal2 v<odd_sum1>.2d, v<left2>.4s, v<right4>.s[1]
    umlal v<even_sum>.2d, v<left2>.2s, v<right4>.s[2]
    umlal v<odd_sum1>.2d, v<left2>.2s, v<right4>.s[3]
    umlal2 v<even_sum>.2d, v<left1>.4s, v<right5>.s[0]
    umlal2 v<odd_sum1>.2d, v<left1>.4s, v<right5>.s[1]
    umlal v<even_sum>.2d, v<left1>.2s, v<right5>.s[2]
    umlal v<odd_sum1>.2d, v<left1>.2s, v<right5>.s[3]
    ext v<joined>.16b, v<odd_sum0>.16b, v<odd_sum1>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product11>, x<product11>, x<chunk>, lsl #50
    lsr x<product12>, x<chunk>, #14
    umull2 v<even_sum>.2d, v<left5>.4s, v<right1>.s[2]
    umull2 v<odd_sum0>.2d, v<left5>.4s, v<right1>.s[3]
    umlal v<even_sum>.2d, v<left5>.2s, v<right2>.s[0]
    umlal v<odd_sum0>.2d, v<left5>.2s, v<right2>.s[1]
    umlal2 v<even_sum>.2d, v<left4>.4s, v<right2>.s[2]
    umlal2 v<odd_sum0>.2d, v<left4>.4s, v<right2>.s[3]
    umlal v<even_sum>.2d, v<left4>.2s, v<right3>.s[0]
    umlal v<odd_sum0>.2d, v<left4>.2s, v<right3>.s[1]
    umlal2 v<even_sum>.2d, v<left3>.4s, v<right3>.s[2]
    umlal2 v<odd_sum0>.2d, v<left3>.4s, v<right3>.s[3]
    umlal v<even_sum>.2d, v<left3>.2s, v<right4>.s[0]
    umlal v<odd_sum0>.2d, v<left3>.2s, v<right4>.s[1]
    umlal2 v<even_sum>.2d, v<left2>.4s, v<right4>.s[2]
    umlal2 v<odd_sum0>.2d, v<left2>.4s, v<right4>.s[3]
    umlal v<even_sum>.2d, v<left2>.2s, v<right5>.s[0]
    umlal v<odd_sum0>.2d, v<left2>.2s, v<right5>.s[1]
    umlal2 v<even_sum>.2d, v<left1>.4s, v<right5>.s[2]
    umlal2 v<odd_sum0>.2d, v<left1>.4s, v<right5>.s[3]
    ext v<joined>.16b, v<odd_sum1>.16b, v<odd_sum0>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product12>, x<product12>, x<chunk>, lsl #44
    lsr x<product13>, x<chunk>, #20
    umull2 v<even_sum>.2d, v<left5>.4s, v<right2>.s[0]
    umull2 v<odd_sum1>.2d, v<left5>.4s, v<right2>.s[1]
    umlal v<even_sum>.2d, v<left5>.2s, v<right2>.s[2]
    umlal v<odd_sum1>.2d, v<left5>.2s, v<right2>.s[3]
    umlal2 v<even_sum>.2d, v<left4>.4s, v<right3>.s[0]
    umlal2 v<odd_sum1>.2d, v<left4>.4s, v<right3>.s[1]
    umlal v<even_sum>.2d, v<left4>.2s, v<right3>.s[2]
    umlal v<odd_sum1>.2d, v<left4>.2s, v<right3>.s[3]
    umlal2 v<even_sum>.2d, v<left3>.4s, v<right4>.s[0]
    umlal2 v<odd_sum1>.2d, v<left3>.4s, v<right4>.s[1]
    umlal v<even_sum>.2d, v<left3>.2s, v<right4>.s[2]
    umlal v<odd_sum1>.2d, v<left3>.2s, v<right4>.s[3]
    umlal2 v<even_sum>.2d, v<left2>.4s, v<right5>.s[0]
    umlal2 v<odd_sum1>.2d, v<left2>.4s, v<right5>.s[1]
    umlal v<even_sum>.2d, v<left2>.2s, v<right5>.s[2]
    umlal v<odd_sum1>.2d, v<left2>.2s, v<right5>.s[3]
    ext v<joined>.16b, v<odd_sum0>.16b, v<odd_sum1>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product13>, x<product13>, x<chunk>, lsl #38
    lsr x<product14>, x<chunk>, #26
    umull2 v<even_sum>.2d, v<left5>.4s, v<right2>.s[2]
    umull2 v<odd_sum0>.2d, v<left5>.4s, v<right2>.s[3]
    umlal v<even_sum>.2d, v<left5>.2s, v<right3>.s[0]
    umlal v<odd_sum0>.2d, v<left5>.2s, v<right3>.s[1]
    umlal2 v<even_sum>.2d, v<left4>.4s, v<right3>.s[2]
    umlal2 v<odd_sum0>.2d, v<left4>.4s, v<right3>.s[3]
    umlal v<even_sum>.2d, v<left4>.2s, v<right4>.s[0]
    umlal v<odd_sum0>.2d, v<left4>.2s, v<right4>.s[1]
    umlal2 v<even_sum>.2d, v<left3>.4s, v<right4>.s[2]
    umlal2 v<odd_sum0>.2d, v<left3>.4s, v<right4>.s[3]
    umlal v<even_sum>.2d, v<left3>.2s, v<right5>.s[0]
    umlal v<odd_sum0>.2d, v<left3>.2s, v<right5>.s[1]
    umlal2 v<even_sum>.2d, v<left2>.4s, v<right5>.s[2]
    umlal2 v<odd_sum0>.2d, v<left2>.4s, v<right5>.s[3]
    ext v<joined>.16b, v<odd_sum1>.16b, v<odd_sum0>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product14>, x<product14>, x<chunk>, lsl #32
    lsr x<product15>, x<chunk>, #32
    umull2 v<even_sum>.2d, v<left5>.4s, v<right3>.s[0]
    umull2 v<odd_sum1>.2d, v<left5>.4s, v<right3>.s[1]
    umlal v<even_sum>.2d, v<left5>.2s, v<right3>.s[2]
    umlal v<odd_sum1>.2d, v<left5>.2s, v<right3>.s[3]
    umlal2 v<even_sum>.2d, v<left4>.4s, v<right4>.s[0]
    umlal2 v<odd_sum1>.2d, v<left4>.4s, v<right4>.s[1]
    umlal v<even_sum>.2d, v<left4>.2s, v<right4>.s[2]
    umlal v<odd_sum1>.2d, v<left4>.2s, v<right4>.s[3]
    umlal2 v<even_sum>.2d, v<left3>.4s, v<right5>.s[0]
    umlal2 v<odd_sum1>.2d, v<left3>.4s, v<right5>.s[1]
    umlal v<even_sum>.2d, v<left3>.2s, v<right5>.s[2]
    umlal v<odd_sum1>.2d, v<left3>.2s, v<right5>.s[3]
    ext v<joined>.16b, v<odd_sum0>.16b, v<odd_sum1>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product15>, x<product15>, x<chunk>, lsl #26
    lsr x<product16>, x<chunk>, #38
    umull2 v<even_sum>.2d, v<left5>.4s, v<right3>.s[2]
    umull2 v<odd_sum0>.2d, v<left5>.4s, v<right3>.s[3]
    umlal v<even_sum>.2d, v<left5>.2s, v<right4>.s[0]
    umlal v<odd_sum0>.2d, v<left5>.2s, v<right4>.s[1]
    umlal2 v<even_sum>.2d, v<left4>.4s, v<right4>.s[2]
    umlal2 v<odd_sum0>.2d, v<left4>.4s, v<right4>.s[3]
    umlal v<even_sum>.2d, v<left4>.2s, v<right5>.s[0]
    umlal v<odd_sum0>.2d, v<left4>.2s, v<right5>.s[1]
    umlal2 v<even_sum>.2d, v<left3>.4s, v<right5>.s[2]
    umlal2 v<odd_sum0>.2d, v<left3>.4s, v<right5>.s[3]
    ext v<joined>.16b, v<odd_sum1>.16b, v<odd_sum0>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product16>, x<product16>, x<chunk>, lsl #20
    lsr x<product17>, x<chunk>, #44
    umull2 v<even_sum>.2d, v<left5>.4s, v<right4>.s[0]
    umull2 v<odd_sum1>.2d, v<left5>.4s, v<right4>.s[1]
    umlal v<even_sum>.2d, v<left5>.2s, v<right4>.s[2]
    umlal v<odd_sum1>.2d, v<left5>.2s, v<right4>.s[3]
    umlal2 v<even_sum>.2d, v<left4>.4s, v<right5>.s[0]
    umlal2 v<odd_sum1>.2d, v<left4>.4s, v<right5>.s[1]
    umlal v<even_sum>.2d, v<left4>.2s, v<right5>.s[2]
    umlal v<odd_sum1>.2d, v<left4>.2s, v<right5>.s[3]
    ext v<joined>.16b, v<odd_sum0>.16b, v<odd_sum1>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product17>, x<product17>, x<chunk>, lsl #14
    lsr x<product18>, x<chunk>, #50
    umull2 v<even_sum>.2d, v<left5>.4s, v<right4>.s[2]
    umull2 v<odd_sum0>.2d, v<left5>.4s, v<right4>.s[3]
    umlal v<even_sum>.2d, v<left5>.2s, v<right5>.s[0]
    umlal v<odd_sum0>.2d, v<left5>.2s, v<right5>.s[1]
    umlal2 v<even_sum>.2d, v<left4>.4s, v<right5>.s[2]
    umlal2 v<odd_sum0>.2d, v<left4>.4s, v<right5>.s[3]
    ext v<joined>.16b, v<odd_sum1>.16b, v<odd_sum0>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product18>, x<product18>, x<chunk>, lsl #8
    lsr x<product19>, x<chunk>, #56
    umull2 v<even_sum>.2d, v<left5>.4s, v<right5>.s[0]
    umull2 v<odd_sum1>.2d, v<left5>.4s, v<right5>.s[1]
    umlal v<even_sum>.2d, v<left5>.2s, v<right5>.s[2]
    umlal v<odd_sum1>.2d, v<left5>.2s, v<right5>.s[3]
    ext v<joined>.16b, v<odd_sum0>.16b, v<odd_sum1>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product19>, x<product19>, x<chunk>, lsl #2
    umull2 v<even_sum>.2d, v<left5>.4s, v<right5>.s[2]
    umull2 v<odd_sum0>.2d, v<left5>.4s, v<right5>.s[3]
    ext v<joined>.16b, v<odd_sum1>.16b, v<odd_sum0>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #29
    and x<chunk>, x<even_word>, #0x1fffffff
    bfi x<chunk>, x<odd_word>, #29, #29
    lsr x<carry>, x<odd_word>, #29
    orr x<product19>, x<product19>, x<chunk>, lsl #60
    lsr x<product20>, x<chunk>, #4
    umov x<even_word>, v<odd_sum0>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    orr x<product20>, x<product20>, x<even_word>, lsl #54
    umov x<cached0>, v0.d[0]
    adds x<product0>, x<cached0>, x<product0>
    umov x<cached0>, v0.d[1]
    adcs x<product1>, x<cached0>, x<product1>
    umov x<cached0>, v1.d[0]
    adcs x<product2>, x<cached0>, x<product2>
    umov x<cached0>, v1.d[1]
    adcs x<product3>, x<cached0>, x<product3>
    umov x<cached0>, v2.d[0]
    adcs x<product4>, x<cached0>, x<product4>
    umov x<cached0>, v2.d[1]
    adcs x<product5>, x<cached0>, x<product5>
    umov x<cached0>, v3.d[0]
    adcs x<product6>, x<cached0>, x<product6>
    umov x<cached0>, v3.d[1]
    adcs x<product7>, x<cached0>, x<product7>
    umov x<cached0>, v4.d[0]
    adcs x<product8>, x<cached0>, x<product8>
    umov x<cached0>, v4.d[1]
    adcs x<product9>, x<cached0>, x<product9>
    umov x<cached0>, v5.d[0]
    adcs x<product10>, x<cached0>, x<product10>
    umov x<cached0>, v5.d[1]
    adcs x<product11>, x<cached0>, x<product11>
    umov x<cached0>, v6.d[0]
    adcs x<product12>, x<cached0>, x<product12>
    umov x<cached0>, v6.d[1]
    adcs x<product13>, x<cached0>, x<product13>
    umov x<cached0>, v7.d[0]
    adcs x<product14>, x<cached0>, x<product14>
    umov x<cached0>, v7.d[1]
    adcs x<product15>, x<cached0>, x<product15>
    umov x<cached0>, v8.d[0]
    adcs x<product16>, x<cached0>, x<product16>
    umov x<cached0>, v8.d[1]
    adcs x<product17>, x<cached0>, x<product17>
    umov x<cached0>, v9.d[0]
    adcs x<product18>, x<cached0>, x<product18>
    umov x<cached0>, v9.d[1]
    adcs x<product19>, x<cached0>, x<product19>
    umov x<cached0>, v10.d[0]
    adc x<product20>, x<cached0>, x<product20>
    mov x<modulus_top_plus_one>, #0x11000000

    // W = 2^64, R = W^11 and p = 285212672*W^10 - 1.
    // m = ((T mod R)*(1+285212672*W^10)) mod R. The carry from its top word is e.
    mul x<partial_mont>, x<product0>, x<modulus_top_plus_one>
    adds x<product10>, x<product10>, x<partial_mont>
    // U = (T + m*p)/R = (T >> 704) + floor(285212672*m/W) + e.
    mul x<partial_mont>, x<product1>, x<modulus_top_plus_one>
    adcs x<product11>, x<product11>, x<partial_mont>
    mul x<partial_mont>, x<product2>, x<modulus_top_plus_one>
    adcs x<product12>, x<product12>, x<partial_mont>
    mul x<partial_mont>, x<product3>, x<modulus_top_plus_one>
    adcs x<product13>, x<product13>, x<partial_mont>
    mul x<partial_mont>, x<product4>, x<modulus_top_plus_one>
    adcs x<product14>, x<product14>, x<partial_mont>
    mul x<partial_mont>, x<product5>, x<modulus_top_plus_one>
    adcs x<product15>, x<product15>, x<partial_mont>
    mul x<partial_mont>, x<product6>, x<modulus_top_plus_one>
    adcs x<product16>, x<product16>, x<partial_mont>
    mul x<partial_mont>, x<product7>, x<modulus_top_plus_one>
    adcs x<product17>, x<product17>, x<partial_mont>
    mul x<partial_mont>, x<product8>, x<modulus_top_plus_one>
    adcs x<product18>, x<product18>, x<partial_mont>
    mul x<partial_mont>, x<product9>, x<modulus_top_plus_one>
    adcs x<product19>, x<product19>, x<partial_mont>
    mul x<partial_mont>, x<product10>, x<modulus_top_plus_one>
    adcs x<product20>, x<product20>, x<partial_mont>
    adc x<result_top>, xzr, xzr
    // Add the upper halves and bias U by one for the final subtraction.
    umulh x<partial_mont>, x<product0>, x<modulus_top_plus_one>
    add x<partial_mont>, x<partial_mont>, #1
    adds x<product11>, x<product11>, x<partial_mont>
    umulh x<partial_mont>, x<product1>, x<modulus_top_plus_one>
    adcs x<product12>, x<product12>, x<partial_mont>
    umulh x<partial_mont>, x<product2>, x<modulus_top_plus_one>
    adcs x<product13>, x<product13>, x<partial_mont>
    umulh x<partial_mont>, x<product3>, x<modulus_top_plus_one>
    adcs x<product14>, x<product14>, x<partial_mont>
    umulh x<partial_mont>, x<product4>, x<modulus_top_plus_one>
    adcs x<product15>, x<product15>, x<partial_mont>
    umulh x<partial_mont>, x<product5>, x<modulus_top_plus_one>
    adcs x<product16>, x<product16>, x<partial_mont>
    umulh x<partial_mont>, x<product6>, x<modulus_top_plus_one>
    adcs x<product17>, x<product17>, x<partial_mont>
    umulh x<partial_mont>, x<product7>, x<modulus_top_plus_one>
    adcs x<product18>, x<product18>, x<partial_mont>
    umulh x<partial_mont>, x<product8>, x<modulus_top_plus_one>
    adcs x<product19>, x<product19>, x<partial_mont>
    umulh x<partial_mont>, x<product9>, x<modulus_top_plus_one>
    adcs x<product20>, x<product20>, x<partial_mont>
    umulh x<partial_mont>, x<product10>, x<modulus_top_plus_one>
    adc x<result_top>, x<result_top>, x<partial_mont>

    // If S >= 285212672*2^640, subtract 285212672*2^640. Otherwise restore X = S-1.
    cmp x<result_top>, x<modulus_top_plus_one>
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    sbcs x<product11>, x<product11>, xzr
    sbcs x<product12>, x<product12>, xzr
    sbcs x<product13>, x<product13>, xzr
    sbcs x<product14>, x<product14>, xzr
    sbcs x<product15>, x<product15>, xzr
    sbcs x<product16>, x<product16>, xzr
    sbcs x<product17>, x<product17>, xzr
    sbcs x<product18>, x<product18>, xzr
    sbcs x<product19>, x<product19>, xzr
    sbcs x<product20>, x<product20>, xzr
    sbc x<result_top>, x<result_top>, xzr
    sub x<result_top>, x<result_top>, x<top_correction>
    str q11, [x0, #0] // @slothy:writes=[field_buffers]
    str q12, [x0, #16] // @slothy:writes=[field_buffers]
    str q13, [x0, #32] // @slothy:writes=[field_buffers]
    str q14, [x0, #48] // @slothy:writes=[field_buffers]
    str q15, [x0, #64] // @slothy:writes=[field_buffers]
    stp x<product11>, x<product12>, [x0, #88] // @slothy:writes=[field_buffers]
    stp x<product13>, x<product14>, [x0, #104] // @slothy:writes=[field_buffers]
    stp x<product15>, x<product16>, [x0, #120] // @slothy:writes=[field_buffers]
    stp x<product17>, x<product18>, [x0, #136] // @slothy:writes=[field_buffers]
    stp x<product19>, x<product20>, [x0, #152] // @slothy:writes=[field_buffers]
    umov x<last_real>, v16.d[0]
    str x<last_real>, [x0, #80] // @slothy:writes=[field_buffers]
    str x<result_top>, [x0, #168] // @slothy:writes=[field_buffers]
slothy_zone2_end:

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
.size fe17t2p664m1_xp2a1_montmul_ulazy2p_ucano, .-fe17t2p664m1_xp2a1_montmul_ulazy2p_ucano
.section .note.GNU-stack,"",%progbits
