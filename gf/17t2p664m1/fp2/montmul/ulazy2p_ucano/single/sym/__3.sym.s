// @id: gf_fp2_17t2p664m1_xp2a1_montmul_ulazy2p_ucano__3
// @tags: fp2, montgomery, ulazy2p-ucano, wrap660, fmov-pack
// @parent: gf_fp2_17t2p664m1_xp2a1_montmul_ulazy2p_ucano__2
// @note: Fold the low 22 radix-30 digits into the upper convolution at bit 660 before dividing by 2^44 modulo p.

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
    ldp x<native0>, x<native1>, [x1, #88] // @slothy:reads=[field_buffers]
    ldp x<native2>, x<native3>, [x1, #104] // @slothy:reads=[field_buffers]
    ldp x<native4>, x<native5>, [x1, #120] // @slothy:reads=[field_buffers]
    ldp x<native6>, x<native7>, [x1, #136] // @slothy:reads=[field_buffers]
    ldp x<native8>, x<native9>, [x1, #152] // @slothy:reads=[field_buffers]
    ldr x<native10>, [x1, #168] // @slothy:reads=[field_buffers]
    lsl x<lower_slice>, x<native0>, #2
    lsr x<upper_slice>, x<native0>, #28
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    fmov d<neon_left0>, x<lower_slice>
    extr x<lower_slice>, x<native1>, x<native0>, #58
    lsr x<upper_slice>, x<native1>, #24
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    ins v<neon_left0>.d[1], x<lower_slice>
    srshr v<neon_left0>.4s, v<neon_left0>.4s, #2
    extr x<lower_slice>, x<native2>, x<native1>, #54
    lsr x<upper_slice>, x<native2>, #20
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    fmov d<neon_left1>, x<lower_slice>
    extr x<lower_slice>, x<native3>, x<native2>, #50
    lsr x<upper_slice>, x<native3>, #16
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    ins v<neon_left1>.d[1], x<lower_slice>
    srshr v<neon_left1>.4s, v<neon_left1>.4s, #2
    extr x<lower_slice>, x<native4>, x<native3>, #46
    lsr x<upper_slice>, x<native4>, #12
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    fmov d<neon_left2>, x<lower_slice>
    extr x<lower_slice>, x<native5>, x<native4>, #42
    lsr x<upper_slice>, x<native5>, #8
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    ins v<neon_left2>.d[1], x<lower_slice>
    srshr v<neon_left2>.4s, v<neon_left2>.4s, #2
    extr x<lower_slice>, x<native6>, x<native5>, #38
    lsr x<upper_slice>, x<native6>, #4
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    fmov d<neon_left3>, x<lower_slice>
    extr x<lower_slice>, x<native7>, x<native6>, #34
    lsr x<upper_slice>, x<native7>, #0
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    ins v<neon_left3>.d[1], x<lower_slice>
    srshr v<neon_left3>.4s, v<neon_left3>.4s, #2
    lsr x<lower_slice>, x<native7>, #30
    extr x<upper_slice>, x<native8>, x<native7>, #60
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    fmov d<neon_left4>, x<lower_slice>
    lsr x<lower_slice>, x<native8>, #26
    extr x<upper_slice>, x<native9>, x<native8>, #56
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    ins v<neon_left4>.d[1], x<lower_slice>
    srshr v<neon_left4>.4s, v<neon_left4>.4s, #2
    lsr x<lower_slice>, x<native9>, #22
    extr x<upper_slice>, x<native10>, x<native9>, #52
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    fmov d<neon_left5>, x<lower_slice>
    lsr x<lower_slice>, x<native10>, #18
    mov x<upper_slice>, #0
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    ins v<neon_left5>.d[1], x<lower_slice>
    srshr v<neon_left5>.4s, v<neon_left5>.4s, #2
    ldp x<block_a0>, x<block_a1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x2, #88] // @slothy:reads=[field_buffers]
    subs x<native0>, x<block_a0>, x<block_b0>
    sbcs x<native1>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x2, #104] // @slothy:reads=[field_buffers]
    sbcs x<native2>, x<block_a0>, x<block_b0>
    sbcs x<native3>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x2, #32] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x2, #120] // @slothy:reads=[field_buffers]
    sbcs x<native4>, x<block_a0>, x<block_b0>
    sbcs x<native5>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x2, #48] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x2, #136] // @slothy:reads=[field_buffers]
    sbcs x<native6>, x<block_a0>, x<block_b0>
    sbcs x<native7>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x2, #64] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x2, #152] // @slothy:reads=[field_buffers]
    sbcs x<native8>, x<block_a0>, x<block_b0>
    sbcs x<native9>, x<block_a1>, x<block_b1>
    ldr x<block_a0>, [x2, #80] // @slothy:reads=[field_buffers]
    ldr x<block_b0>, [x2, #168] // @slothy:reads=[field_buffers]
    sbc x<native10>, x<block_a0>, x<block_b0>
    subs x<native0>, x<native0>, #2
    sbcs x<native1>, x<native1>, xzr
    sbcs x<native2>, x<native2>, xzr
    sbcs x<native3>, x<native3>, xzr
    sbcs x<native4>, x<native4>, xzr
    sbcs x<native5>, x<native5>, xzr
    sbcs x<native6>, x<native6>, xzr
    sbcs x<native7>, x<native7>, xzr
    sbcs x<native8>, x<native8>, xzr
    sbcs x<native9>, x<native9>, xzr
    sbc x<native10>, x<native10>, xzr
    mov x<k>, #0x22000000
    add x<native10>, x<native10>, x<k>
    lsl x<lower_slice>, x<native0>, #2
    lsr x<upper_slice>, x<native0>, #28
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    fmov d<neon_right0>, x<lower_slice>
    extr x<lower_slice>, x<native1>, x<native0>, #58
    lsr x<upper_slice>, x<native1>, #24
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    ins v<neon_right0>.d[1], x<lower_slice>
    srshr v<neon_right0>.4s, v<neon_right0>.4s, #2
    extr x<lower_slice>, x<native2>, x<native1>, #54
    lsr x<upper_slice>, x<native2>, #20
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    fmov d<neon_right1>, x<lower_slice>
    extr x<lower_slice>, x<native3>, x<native2>, #50
    lsr x<upper_slice>, x<native3>, #16
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    ins v<neon_right1>.d[1], x<lower_slice>
    srshr v<neon_right1>.4s, v<neon_right1>.4s, #2
    extr x<lower_slice>, x<native4>, x<native3>, #46
    lsr x<upper_slice>, x<native4>, #12
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    fmov d<neon_right2>, x<lower_slice>
    extr x<lower_slice>, x<native5>, x<native4>, #42
    lsr x<upper_slice>, x<native5>, #8
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    ins v<neon_right2>.d[1], x<lower_slice>
    srshr v<neon_right2>.4s, v<neon_right2>.4s, #2
    extr x<lower_slice>, x<native6>, x<native5>, #38
    lsr x<upper_slice>, x<native6>, #4
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    fmov d<neon_right3>, x<lower_slice>
    extr x<lower_slice>, x<native7>, x<native6>, #34
    lsr x<upper_slice>, x<native7>, #0
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    ins v<neon_right3>.d[1], x<lower_slice>
    srshr v<neon_right3>.4s, v<neon_right3>.4s, #2
    lsr x<lower_slice>, x<native7>, #30
    extr x<upper_slice>, x<native8>, x<native7>, #60
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    fmov d<neon_right4>, x<lower_slice>
    lsr x<lower_slice>, x<native8>, #26
    extr x<upper_slice>, x<native9>, x<native8>, #56
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    ins v<neon_right4>.d[1], x<lower_slice>
    srshr v<neon_right4>.4s, v<neon_right4>.4s, #2
    lsr x<lower_slice>, x<native9>, #22
    extr x<upper_slice>, x<native10>, x<native9>, #52
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    fmov d<neon_right5>, x<lower_slice>
    lsr x<lower_slice>, x<native10>, #18
    mov x<upper_slice>, #0
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    ins v<neon_right5>.d[1], x<lower_slice>
    srshr v<neon_right5>.4s, v<neon_right5>.4s, #2
    movi v<neon_zero>.16b, #0
    ext v<neon_first>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    ext v12.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    ext v13.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    ext v14.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    ext v15.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    ext v16.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    ext v17.16b, v<neon_left5>.16b, v<neon_zero>.16b, #4
    mov x<carry>, #0
    smull v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right0>.s[0]
    smlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right0>.s[1]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<odd_word>, v<neon_sum0>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<chunk>, x<even_word>, #0x3fffffff
    bfi x<chunk>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    fmov d0, x<chunk>
    smull2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[0]
    smlal v<neon_sum0>.2d, v12.2s, v<neon_right0>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right0>.s[2]
    smlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right0>.s[3]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<odd_word>, v<neon_sum0>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<chunk>, x<even_word>, #0x3fffffff
    bfi x<chunk>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    ins v0.d[1], x<chunk>
    smull v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[0]
    smlal2 v<neon_sum0>.2d, v12.4s, v<neon_right0>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[2]
    smlal v<neon_sum0>.2d, v12.2s, v<neon_right0>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right1>.s[0]
    smlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right1>.s[1]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<odd_word>, v<neon_sum0>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<chunk>, x<even_word>, #0x3fffffff
    bfi x<chunk>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    fmov d1, x<chunk>
    smull2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right0>.s[0]
    smlal v<neon_sum0>.2d, v13.2s, v<neon_right0>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[2]
    smlal2 v<neon_sum0>.2d, v12.4s, v<neon_right0>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right1>.s[0]
    smlal v<neon_sum0>.2d, v12.2s, v<neon_right1>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right1>.s[2]
    smlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right1>.s[3]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<odd_word>, v<neon_sum0>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<chunk>, x<even_word>, #0x3fffffff
    bfi x<chunk>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    ins v1.d[1], x<chunk>
    smull v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right0>.s[0]
    smlal2 v<neon_sum0>.2d, v13.4s, v<neon_right0>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right0>.s[2]
    smlal v<neon_sum0>.2d, v13.2s, v<neon_right0>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right1>.s[0]
    smlal2 v<neon_sum0>.2d, v12.4s, v<neon_right1>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right1>.s[2]
    smlal v<neon_sum0>.2d, v12.2s, v<neon_right1>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right2>.s[0]
    smlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right2>.s[1]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<odd_word>, v<neon_sum0>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<chunk>, x<even_word>, #0x3fffffff
    bfi x<chunk>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    fmov d2, x<chunk>
    smull2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right0>.s[0]
    smlal v<neon_sum0>.2d, v14.2s, v<neon_right0>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right0>.s[2]
    smlal2 v<neon_sum0>.2d, v13.4s, v<neon_right0>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right1>.s[0]
    smlal v<neon_sum0>.2d, v13.2s, v<neon_right1>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right1>.s[2]
    smlal2 v<neon_sum0>.2d, v12.4s, v<neon_right1>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right2>.s[0]
    smlal v<neon_sum0>.2d, v12.2s, v<neon_right2>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right2>.s[2]
    smlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right2>.s[3]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<odd_word>, v<neon_sum0>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<chunk>, x<even_word>, #0x3fffffff
    bfi x<chunk>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    ins v2.d[1], x<chunk>
    smull v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right0>.s[0]
    smlal2 v<neon_sum0>.2d, v14.4s, v<neon_right0>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right0>.s[2]
    smlal v<neon_sum0>.2d, v14.2s, v<neon_right0>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[0]
    smlal2 v<neon_sum0>.2d, v13.4s, v<neon_right1>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right1>.s[2]
    smlal v<neon_sum0>.2d, v13.2s, v<neon_right1>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right2>.s[0]
    smlal2 v<neon_sum0>.2d, v12.4s, v<neon_right2>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right2>.s[2]
    smlal v<neon_sum0>.2d, v12.2s, v<neon_right2>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right3>.s[0]
    smlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right3>.s[1]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<odd_word>, v<neon_sum0>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<chunk>, x<even_word>, #0x3fffffff
    bfi x<chunk>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    fmov d3, x<chunk>
    smull2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right0>.s[0]
    smlal v<neon_sum0>.2d, v15.2s, v<neon_right0>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right0>.s[2]
    smlal2 v<neon_sum0>.2d, v14.4s, v<neon_right0>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[0]
    smlal v<neon_sum0>.2d, v14.2s, v<neon_right1>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[2]
    smlal2 v<neon_sum0>.2d, v13.4s, v<neon_right1>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right2>.s[0]
    smlal v<neon_sum0>.2d, v13.2s, v<neon_right2>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right2>.s[2]
    smlal2 v<neon_sum0>.2d, v12.4s, v<neon_right2>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right3>.s[0]
    smlal v<neon_sum0>.2d, v12.2s, v<neon_right3>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right3>.s[2]
    smlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right3>.s[3]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<odd_word>, v<neon_sum0>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<chunk>, x<even_word>, #0x3fffffff
    bfi x<chunk>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    ins v3.d[1], x<chunk>
    smull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right0>.s[0]
    smlal2 v<neon_sum0>.2d, v15.4s, v<neon_right0>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right0>.s[2]
    smlal v<neon_sum0>.2d, v15.2s, v<neon_right0>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right1>.s[0]
    smlal2 v<neon_sum0>.2d, v14.4s, v<neon_right1>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[2]
    smlal v<neon_sum0>.2d, v14.2s, v<neon_right1>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right2>.s[0]
    smlal2 v<neon_sum0>.2d, v13.4s, v<neon_right2>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right2>.s[2]
    smlal v<neon_sum0>.2d, v13.2s, v<neon_right2>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right3>.s[0]
    smlal2 v<neon_sum0>.2d, v12.4s, v<neon_right3>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right3>.s[2]
    smlal v<neon_sum0>.2d, v12.2s, v<neon_right3>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right4>.s[0]
    smlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right4>.s[1]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<odd_word>, v<neon_sum0>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<chunk>, x<even_word>, #0x3fffffff
    bfi x<chunk>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    fmov d4, x<chunk>
    smull2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right0>.s[0]
    smlal v<neon_sum0>.2d, v16.2s, v<neon_right0>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right0>.s[2]
    smlal2 v<neon_sum0>.2d, v15.4s, v<neon_right0>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right1>.s[0]
    smlal v<neon_sum0>.2d, v15.2s, v<neon_right1>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right1>.s[2]
    smlal2 v<neon_sum0>.2d, v14.4s, v<neon_right1>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right2>.s[0]
    smlal v<neon_sum0>.2d, v14.2s, v<neon_right2>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right2>.s[2]
    smlal2 v<neon_sum0>.2d, v13.4s, v<neon_right2>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right3>.s[0]
    smlal v<neon_sum0>.2d, v13.2s, v<neon_right3>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right3>.s[2]
    smlal2 v<neon_sum0>.2d, v12.4s, v<neon_right3>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right4>.s[0]
    smlal v<neon_sum0>.2d, v12.2s, v<neon_right4>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right4>.s[2]
    smlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right4>.s[3]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<odd_word>, v<neon_sum0>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<chunk>, x<even_word>, #0x3fffffff
    bfi x<chunk>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    ins v4.d[1], x<chunk>
    smull v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right0>.s[0]
    smlal2 v<neon_sum0>.2d, v16.4s, v<neon_right0>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right0>.s[2]
    smlal v<neon_sum0>.2d, v16.2s, v<neon_right0>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right1>.s[0]
    smlal2 v<neon_sum0>.2d, v15.4s, v<neon_right1>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right1>.s[2]
    smlal v<neon_sum0>.2d, v15.2s, v<neon_right1>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right2>.s[0]
    smlal2 v<neon_sum0>.2d, v14.4s, v<neon_right2>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right2>.s[2]
    smlal v<neon_sum0>.2d, v14.2s, v<neon_right2>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right3>.s[0]
    smlal2 v<neon_sum0>.2d, v13.4s, v<neon_right3>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right3>.s[2]
    smlal v<neon_sum0>.2d, v13.2s, v<neon_right3>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right4>.s[0]
    smlal2 v<neon_sum0>.2d, v12.4s, v<neon_right4>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right4>.s[2]
    smlal v<neon_sum0>.2d, v12.2s, v<neon_right4>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right5>.s[0]
    smlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right5>.s[1]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<odd_word>, v<neon_sum0>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<chunk>, x<even_word>, #0x3fffffff
    bfi x<chunk>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    fmov d5, x<chunk>
    smull2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right0>.s[0]
    smlal v<neon_sum0>.2d, v17.2s, v<neon_right0>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right0>.s[2]
    smlal2 v<neon_sum0>.2d, v16.4s, v<neon_right0>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right1>.s[0]
    smlal v<neon_sum0>.2d, v16.2s, v<neon_right1>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right1>.s[2]
    smlal2 v<neon_sum0>.2d, v15.4s, v<neon_right1>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right2>.s[0]
    smlal v<neon_sum0>.2d, v15.2s, v<neon_right2>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right2>.s[2]
    smlal2 v<neon_sum0>.2d, v14.4s, v<neon_right2>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right3>.s[0]
    smlal v<neon_sum0>.2d, v14.2s, v<neon_right3>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right3>.s[2]
    smlal2 v<neon_sum0>.2d, v13.4s, v<neon_right3>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right4>.s[0]
    smlal v<neon_sum0>.2d, v13.2s, v<neon_right4>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right4>.s[2]
    smlal2 v<neon_sum0>.2d, v12.4s, v<neon_right4>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right5>.s[0]
    smlal v<neon_sum0>.2d, v12.2s, v<neon_right5>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right5>.s[2]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<odd_word>, v<neon_sum0>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<chunk>, x<even_word>, #0x3fffffff
    bfi x<chunk>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    ins v5.d[1], x<chunk>
    smull2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right0>.s[2]
    smlal v<neon_sum0>.2d, v17.2s, v<neon_right0>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right1>.s[0]
    smlal2 v<neon_sum0>.2d, v16.4s, v<neon_right1>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right1>.s[2]
    smlal v<neon_sum0>.2d, v16.2s, v<neon_right1>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right2>.s[0]
    smlal2 v<neon_sum0>.2d, v15.4s, v<neon_right2>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right2>.s[2]
    smlal v<neon_sum0>.2d, v15.2s, v<neon_right2>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right3>.s[0]
    smlal2 v<neon_sum0>.2d, v14.4s, v<neon_right3>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right3>.s[2]
    smlal v<neon_sum0>.2d, v14.2s, v<neon_right3>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right4>.s[0]
    smlal2 v<neon_sum0>.2d, v13.4s, v<neon_right4>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right4>.s[2]
    smlal v<neon_sum0>.2d, v13.2s, v<neon_right4>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right5>.s[0]
    smlal2 v<neon_sum0>.2d, v12.4s, v<neon_right5>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right5>.s[2]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<odd_word>, v<neon_sum0>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<chunk>, x<even_word>, #0x3fffffff
    bfi x<chunk>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    fmov d6, x<chunk>
    smull2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right1>.s[0]
    smlal v<neon_sum0>.2d, v17.2s, v<neon_right1>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right1>.s[2]
    smlal2 v<neon_sum0>.2d, v16.4s, v<neon_right1>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right2>.s[0]
    smlal v<neon_sum0>.2d, v16.2s, v<neon_right2>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right2>.s[2]
    smlal2 v<neon_sum0>.2d, v15.4s, v<neon_right2>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right3>.s[0]
    smlal v<neon_sum0>.2d, v15.2s, v<neon_right3>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right3>.s[2]
    smlal2 v<neon_sum0>.2d, v14.4s, v<neon_right3>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right4>.s[0]
    smlal v<neon_sum0>.2d, v14.2s, v<neon_right4>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right4>.s[2]
    smlal2 v<neon_sum0>.2d, v13.4s, v<neon_right4>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right5>.s[0]
    smlal v<neon_sum0>.2d, v13.2s, v<neon_right5>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right5>.s[2]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<odd_word>, v<neon_sum0>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<chunk>, x<even_word>, #0x3fffffff
    bfi x<chunk>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    ins v6.d[1], x<chunk>
    smull2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right1>.s[2]
    smlal v<neon_sum0>.2d, v17.2s, v<neon_right1>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right2>.s[0]
    smlal2 v<neon_sum0>.2d, v16.4s, v<neon_right2>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right2>.s[2]
    smlal v<neon_sum0>.2d, v16.2s, v<neon_right2>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right3>.s[0]
    smlal2 v<neon_sum0>.2d, v15.4s, v<neon_right3>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right3>.s[2]
    smlal v<neon_sum0>.2d, v15.2s, v<neon_right3>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right4>.s[0]
    smlal2 v<neon_sum0>.2d, v14.4s, v<neon_right4>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right4>.s[2]
    smlal v<neon_sum0>.2d, v14.2s, v<neon_right4>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right5>.s[0]
    smlal2 v<neon_sum0>.2d, v13.4s, v<neon_right5>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right5>.s[2]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<odd_word>, v<neon_sum0>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<chunk>, x<even_word>, #0x3fffffff
    bfi x<chunk>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    fmov d7, x<chunk>
    smull2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right2>.s[0]
    smlal v<neon_sum0>.2d, v17.2s, v<neon_right2>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right2>.s[2]
    smlal2 v<neon_sum0>.2d, v16.4s, v<neon_right2>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right3>.s[0]
    smlal v<neon_sum0>.2d, v16.2s, v<neon_right3>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right3>.s[2]
    smlal2 v<neon_sum0>.2d, v15.4s, v<neon_right3>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right4>.s[0]
    smlal v<neon_sum0>.2d, v15.2s, v<neon_right4>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right4>.s[2]
    smlal2 v<neon_sum0>.2d, v14.4s, v<neon_right4>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right5>.s[0]
    smlal v<neon_sum0>.2d, v14.2s, v<neon_right5>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right5>.s[2]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<odd_word>, v<neon_sum0>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<chunk>, x<even_word>, #0x3fffffff
    bfi x<chunk>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    ins v7.d[1], x<chunk>
    smull2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right2>.s[2]
    smlal v<neon_sum0>.2d, v17.2s, v<neon_right2>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right3>.s[0]
    smlal2 v<neon_sum0>.2d, v16.4s, v<neon_right3>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right3>.s[2]
    smlal v<neon_sum0>.2d, v16.2s, v<neon_right3>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right4>.s[0]
    smlal2 v<neon_sum0>.2d, v15.4s, v<neon_right4>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right4>.s[2]
    smlal v<neon_sum0>.2d, v15.2s, v<neon_right4>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right5>.s[0]
    smlal2 v<neon_sum0>.2d, v14.4s, v<neon_right5>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right5>.s[2]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<odd_word>, v<neon_sum0>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<chunk>, x<even_word>, #0x3fffffff
    bfi x<chunk>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    fmov d8, x<chunk>
    smull2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right3>.s[0]
    smlal v<neon_sum0>.2d, v17.2s, v<neon_right3>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right3>.s[2]
    smlal2 v<neon_sum0>.2d, v16.4s, v<neon_right3>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right4>.s[0]
    smlal v<neon_sum0>.2d, v16.2s, v<neon_right4>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right4>.s[2]
    smlal2 v<neon_sum0>.2d, v15.4s, v<neon_right4>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right5>.s[0]
    smlal v<neon_sum0>.2d, v15.2s, v<neon_right5>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right5>.s[2]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<odd_word>, v<neon_sum0>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<chunk>, x<even_word>, #0x3fffffff
    bfi x<chunk>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    ins v8.d[1], x<chunk>
    smull2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right3>.s[2]
    smlal v<neon_sum0>.2d, v17.2s, v<neon_right3>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right4>.s[0]
    smlal2 v<neon_sum0>.2d, v16.4s, v<neon_right4>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right4>.s[2]
    smlal v<neon_sum0>.2d, v16.2s, v<neon_right4>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right5>.s[0]
    smlal2 v<neon_sum0>.2d, v15.4s, v<neon_right5>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right5>.s[2]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<odd_word>, v<neon_sum0>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<chunk>, x<even_word>, #0x3fffffff
    bfi x<chunk>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    fmov d9, x<chunk>
    smull2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right4>.s[0]
    smlal v<neon_sum0>.2d, v17.2s, v<neon_right4>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right4>.s[2]
    smlal2 v<neon_sum0>.2d, v16.4s, v<neon_right4>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right5>.s[0]
    smlal v<neon_sum0>.2d, v16.2s, v<neon_right5>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right5>.s[2]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<odd_word>, v<neon_sum0>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<chunk>, x<even_word>, #0x3fffffff
    bfi x<chunk>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    ins v9.d[1], x<chunk>
    smull2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right4>.s[2]
    smlal v<neon_sum0>.2d, v17.2s, v<neon_right4>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right5>.s[0]
    smlal2 v<neon_sum0>.2d, v16.4s, v<neon_right5>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right5>.s[2]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<odd_word>, v<neon_sum0>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<chunk>, x<even_word>, #0x3fffffff
    bfi x<chunk>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    fmov d10, x<chunk>
    smull2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right5>.s[0]
    smlal v<neon_sum0>.2d, v17.2s, v<neon_right5>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right5>.s[2]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<odd_word>, v<neon_sum0>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<chunk>, x<even_word>, #0x3fffffff
    bfi x<chunk>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    ins v10.d[1], x<chunk>
    smull2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right5>.s[2]
    umov x<even_word>, v<neon_sum0>.d[0]
    add x<even_word>, x<even_word>, x<carry>
    fmov d11, x<even_word>
slothy_zone0_end:

slothy_zone1_begin:
    ldp x<block_a0>, x<block_a1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x1, #88] // @slothy:reads=[field_buffers]
    subs x<native0>, x<block_a0>, x<block_b0>
    sbcs x<native1>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x1, #104] // @slothy:reads=[field_buffers]
    sbcs x<native2>, x<block_a0>, x<block_b0>
    sbcs x<native3>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x1, #120] // @slothy:reads=[field_buffers]
    sbcs x<native4>, x<block_a0>, x<block_b0>
    sbcs x<native5>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x1, #136] // @slothy:reads=[field_buffers]
    sbcs x<native6>, x<block_a0>, x<block_b0>
    sbcs x<native7>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x1, #152] // @slothy:reads=[field_buffers]
    sbcs x<native8>, x<block_a0>, x<block_b0>
    sbcs x<native9>, x<block_a1>, x<block_b1>
    ldr x<block_a0>, [x1, #80] // @slothy:reads=[field_buffers]
    ldr x<block_b0>, [x1, #168] // @slothy:reads=[field_buffers]
    sbc x<native10>, x<block_a0>, x<block_b0>
    subs x<native0>, x<native0>, #2
    sbcs x<native1>, x<native1>, xzr
    sbcs x<native2>, x<native2>, xzr
    sbcs x<native3>, x<native3>, xzr
    sbcs x<native4>, x<native4>, xzr
    sbcs x<native5>, x<native5>, xzr
    sbcs x<native6>, x<native6>, xzr
    sbcs x<native7>, x<native7>, xzr
    sbcs x<native8>, x<native8>, xzr
    sbcs x<native9>, x<native9>, xzr
    sbc x<native10>, x<native10>, xzr
    mov x<k>, #0x22000000
    add x<native10>, x<native10>, x<k>
    lsl x<lower_slice>, x<native0>, #2
    lsr x<upper_slice>, x<native0>, #28
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    fmov d<neon_left0>, x<lower_slice>
    extr x<lower_slice>, x<native1>, x<native0>, #58
    lsr x<upper_slice>, x<native1>, #24
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    ins v<neon_left0>.d[1], x<lower_slice>
    srshr v<neon_left0>.4s, v<neon_left0>.4s, #2
    extr x<lower_slice>, x<native2>, x<native1>, #54
    lsr x<upper_slice>, x<native2>, #20
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    fmov d<neon_left1>, x<lower_slice>
    extr x<lower_slice>, x<native3>, x<native2>, #50
    lsr x<upper_slice>, x<native3>, #16
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    ins v<neon_left1>.d[1], x<lower_slice>
    srshr v<neon_left1>.4s, v<neon_left1>.4s, #2
    extr x<lower_slice>, x<native4>, x<native3>, #46
    lsr x<upper_slice>, x<native4>, #12
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    fmov d<neon_left2>, x<lower_slice>
    extr x<lower_slice>, x<native5>, x<native4>, #42
    lsr x<upper_slice>, x<native5>, #8
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    ins v<neon_left2>.d[1], x<lower_slice>
    srshr v<neon_left2>.4s, v<neon_left2>.4s, #2
    extr x<lower_slice>, x<native6>, x<native5>, #38
    lsr x<upper_slice>, x<native6>, #4
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    fmov d<neon_left3>, x<lower_slice>
    extr x<lower_slice>, x<native7>, x<native6>, #34
    lsr x<upper_slice>, x<native7>, #0
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    ins v<neon_left3>.d[1], x<lower_slice>
    srshr v<neon_left3>.4s, v<neon_left3>.4s, #2
    lsr x<lower_slice>, x<native7>, #30
    extr x<upper_slice>, x<native8>, x<native7>, #60
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    fmov d<neon_left4>, x<lower_slice>
    lsr x<lower_slice>, x<native8>, #26
    extr x<upper_slice>, x<native9>, x<native8>, #56
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    ins v<neon_left4>.d[1], x<lower_slice>
    srshr v<neon_left4>.4s, v<neon_left4>.4s, #2
    lsr x<lower_slice>, x<native9>, #22
    extr x<upper_slice>, x<native10>, x<native9>, #52
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    fmov d<neon_left5>, x<lower_slice>
    lsr x<lower_slice>, x<native10>, #18
    mov x<upper_slice>, #0
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    ins v<neon_left5>.d[1], x<lower_slice>
    srshr v<neon_left5>.4s, v<neon_left5>.4s, #2
    ldp x<native0>, x<native1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<native2>, x<native3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<native4>, x<native5>, [x2, #32] // @slothy:reads=[field_buffers]
    ldp x<native6>, x<native7>, [x2, #48] // @slothy:reads=[field_buffers]
    ldp x<native8>, x<native9>, [x2, #64] // @slothy:reads=[field_buffers]
    ldr x<native10>, [x2, #80] // @slothy:reads=[field_buffers]
    lsl x<lower_slice>, x<native0>, #2
    lsr x<upper_slice>, x<native0>, #28
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    fmov d<neon_right0>, x<lower_slice>
    extr x<lower_slice>, x<native1>, x<native0>, #58
    lsr x<upper_slice>, x<native1>, #24
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    ins v<neon_right0>.d[1], x<lower_slice>
    srshr v<neon_right0>.4s, v<neon_right0>.4s, #2
    extr x<lower_slice>, x<native2>, x<native1>, #54
    lsr x<upper_slice>, x<native2>, #20
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    fmov d<neon_right1>, x<lower_slice>
    extr x<lower_slice>, x<native3>, x<native2>, #50
    lsr x<upper_slice>, x<native3>, #16
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    ins v<neon_right1>.d[1], x<lower_slice>
    srshr v<neon_right1>.4s, v<neon_right1>.4s, #2
    extr x<lower_slice>, x<native4>, x<native3>, #46
    lsr x<upper_slice>, x<native4>, #12
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    fmov d<neon_right2>, x<lower_slice>
    extr x<lower_slice>, x<native5>, x<native4>, #42
    lsr x<upper_slice>, x<native5>, #8
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    ins v<neon_right2>.d[1], x<lower_slice>
    srshr v<neon_right2>.4s, v<neon_right2>.4s, #2
    extr x<lower_slice>, x<native6>, x<native5>, #38
    lsr x<upper_slice>, x<native6>, #4
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    fmov d<neon_right3>, x<lower_slice>
    extr x<lower_slice>, x<native7>, x<native6>, #34
    lsr x<upper_slice>, x<native7>, #0
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    ins v<neon_right3>.d[1], x<lower_slice>
    srshr v<neon_right3>.4s, v<neon_right3>.4s, #2
    lsr x<lower_slice>, x<native7>, #30
    extr x<upper_slice>, x<native8>, x<native7>, #60
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    fmov d<neon_right4>, x<lower_slice>
    lsr x<lower_slice>, x<native8>, #26
    extr x<upper_slice>, x<native9>, x<native8>, #56
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    ins v<neon_right4>.d[1], x<lower_slice>
    srshr v<neon_right4>.4s, v<neon_right4>.4s, #2
    lsr x<lower_slice>, x<native9>, #22
    extr x<upper_slice>, x<native10>, x<native9>, #52
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    fmov d<neon_right5>, x<lower_slice>
    lsr x<lower_slice>, x<native10>, #18
    mov x<upper_slice>, #0
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    ins v<neon_right5>.d[1], x<lower_slice>
    srshr v<neon_right5>.4s, v<neon_right5>.4s, #2
    movi v<neon_zero>.16b, #0
    ext v<neon_first>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    ext v12.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    ext v13.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    ext v14.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    ext v15.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    ext v16.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    ext v17.16b, v<neon_left5>.16b, v<neon_zero>.16b, #4
    mov x<carry>, #0
    smull v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right0>.s[0]
    smlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right0>.s[1]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<common_chunk>, v0.d[0]
    add x<even_word>, x<even_word>, x<common_chunk>
    umov x<odd_word>, v<neon_sum0>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<low_chunk0>, x<even_word>, #0x3fffffff
    bfi x<low_chunk0>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    smull2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[0]
    smlal v<neon_sum0>.2d, v12.2s, v<neon_right0>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right0>.s[2]
    smlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right0>.s[3]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<common_chunk>, v0.d[1]
    add x<even_word>, x<even_word>, x<common_chunk>
    umov x<odd_word>, v<neon_sum0>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<low_chunk1>, x<even_word>, #0x3fffffff
    bfi x<low_chunk1>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    smull v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[0]
    smlal2 v<neon_sum0>.2d, v12.4s, v<neon_right0>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[2]
    smlal v<neon_sum0>.2d, v12.2s, v<neon_right0>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right1>.s[0]
    smlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right1>.s[1]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<common_chunk>, v1.d[0]
    add x<even_word>, x<even_word>, x<common_chunk>
    umov x<odd_word>, v<neon_sum0>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<low_chunk2>, x<even_word>, #0x3fffffff
    bfi x<low_chunk2>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    smull2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right0>.s[0]
    smlal v<neon_sum0>.2d, v13.2s, v<neon_right0>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[2]
    smlal2 v<neon_sum0>.2d, v12.4s, v<neon_right0>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right1>.s[0]
    smlal v<neon_sum0>.2d, v12.2s, v<neon_right1>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right1>.s[2]
    smlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right1>.s[3]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<common_chunk>, v1.d[1]
    add x<even_word>, x<even_word>, x<common_chunk>
    umov x<odd_word>, v<neon_sum0>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<low_chunk3>, x<even_word>, #0x3fffffff
    bfi x<low_chunk3>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    smull v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right0>.s[0]
    smlal2 v<neon_sum0>.2d, v13.4s, v<neon_right0>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right0>.s[2]
    smlal v<neon_sum0>.2d, v13.2s, v<neon_right0>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right1>.s[0]
    smlal2 v<neon_sum0>.2d, v12.4s, v<neon_right1>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right1>.s[2]
    smlal v<neon_sum0>.2d, v12.2s, v<neon_right1>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right2>.s[0]
    smlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right2>.s[1]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<common_chunk>, v2.d[0]
    add x<even_word>, x<even_word>, x<common_chunk>
    umov x<odd_word>, v<neon_sum0>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<low_chunk4>, x<even_word>, #0x3fffffff
    bfi x<low_chunk4>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    smull2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right0>.s[0]
    smlal v<neon_sum0>.2d, v14.2s, v<neon_right0>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right0>.s[2]
    smlal2 v<neon_sum0>.2d, v13.4s, v<neon_right0>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right1>.s[0]
    smlal v<neon_sum0>.2d, v13.2s, v<neon_right1>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right1>.s[2]
    smlal2 v<neon_sum0>.2d, v12.4s, v<neon_right1>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right2>.s[0]
    smlal v<neon_sum0>.2d, v12.2s, v<neon_right2>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right2>.s[2]
    smlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right2>.s[3]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<common_chunk>, v2.d[1]
    add x<even_word>, x<even_word>, x<common_chunk>
    umov x<odd_word>, v<neon_sum0>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<low_chunk5>, x<even_word>, #0x3fffffff
    bfi x<low_chunk5>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    smull v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right0>.s[0]
    smlal2 v<neon_sum0>.2d, v14.4s, v<neon_right0>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right0>.s[2]
    smlal v<neon_sum0>.2d, v14.2s, v<neon_right0>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[0]
    smlal2 v<neon_sum0>.2d, v13.4s, v<neon_right1>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right1>.s[2]
    smlal v<neon_sum0>.2d, v13.2s, v<neon_right1>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right2>.s[0]
    smlal2 v<neon_sum0>.2d, v12.4s, v<neon_right2>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right2>.s[2]
    smlal v<neon_sum0>.2d, v12.2s, v<neon_right2>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right3>.s[0]
    smlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right3>.s[1]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<common_chunk>, v3.d[0]
    add x<even_word>, x<even_word>, x<common_chunk>
    umov x<odd_word>, v<neon_sum0>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<low_chunk6>, x<even_word>, #0x3fffffff
    bfi x<low_chunk6>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    smull2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right0>.s[0]
    smlal v<neon_sum0>.2d, v15.2s, v<neon_right0>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right0>.s[2]
    smlal2 v<neon_sum0>.2d, v14.4s, v<neon_right0>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[0]
    smlal v<neon_sum0>.2d, v14.2s, v<neon_right1>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[2]
    smlal2 v<neon_sum0>.2d, v13.4s, v<neon_right1>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right2>.s[0]
    smlal v<neon_sum0>.2d, v13.2s, v<neon_right2>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right2>.s[2]
    smlal2 v<neon_sum0>.2d, v12.4s, v<neon_right2>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right3>.s[0]
    smlal v<neon_sum0>.2d, v12.2s, v<neon_right3>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right3>.s[2]
    smlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right3>.s[3]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<common_chunk>, v3.d[1]
    add x<even_word>, x<even_word>, x<common_chunk>
    umov x<odd_word>, v<neon_sum0>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<low_chunk7>, x<even_word>, #0x3fffffff
    bfi x<low_chunk7>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    smull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right0>.s[0]
    smlal2 v<neon_sum0>.2d, v15.4s, v<neon_right0>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right0>.s[2]
    smlal v<neon_sum0>.2d, v15.2s, v<neon_right0>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right1>.s[0]
    smlal2 v<neon_sum0>.2d, v14.4s, v<neon_right1>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[2]
    smlal v<neon_sum0>.2d, v14.2s, v<neon_right1>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right2>.s[0]
    smlal2 v<neon_sum0>.2d, v13.4s, v<neon_right2>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right2>.s[2]
    smlal v<neon_sum0>.2d, v13.2s, v<neon_right2>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right3>.s[0]
    smlal2 v<neon_sum0>.2d, v12.4s, v<neon_right3>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right3>.s[2]
    smlal v<neon_sum0>.2d, v12.2s, v<neon_right3>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right4>.s[0]
    smlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right4>.s[1]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<common_chunk>, v4.d[0]
    add x<even_word>, x<even_word>, x<common_chunk>
    umov x<odd_word>, v<neon_sum0>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<low_chunk8>, x<even_word>, #0x3fffffff
    bfi x<low_chunk8>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    smull2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right0>.s[0]
    smlal v<neon_sum0>.2d, v16.2s, v<neon_right0>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right0>.s[2]
    smlal2 v<neon_sum0>.2d, v15.4s, v<neon_right0>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right1>.s[0]
    smlal v<neon_sum0>.2d, v15.2s, v<neon_right1>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right1>.s[2]
    smlal2 v<neon_sum0>.2d, v14.4s, v<neon_right1>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right2>.s[0]
    smlal v<neon_sum0>.2d, v14.2s, v<neon_right2>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right2>.s[2]
    smlal2 v<neon_sum0>.2d, v13.4s, v<neon_right2>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right3>.s[0]
    smlal v<neon_sum0>.2d, v13.2s, v<neon_right3>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right3>.s[2]
    smlal2 v<neon_sum0>.2d, v12.4s, v<neon_right3>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right4>.s[0]
    smlal v<neon_sum0>.2d, v12.2s, v<neon_right4>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right4>.s[2]
    smlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right4>.s[3]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<common_chunk>, v4.d[1]
    add x<even_word>, x<even_word>, x<common_chunk>
    umov x<odd_word>, v<neon_sum0>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<low_chunk9>, x<even_word>, #0x3fffffff
    bfi x<low_chunk9>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    smull v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right0>.s[0]
    smlal2 v<neon_sum0>.2d, v16.4s, v<neon_right0>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right0>.s[2]
    smlal v<neon_sum0>.2d, v16.2s, v<neon_right0>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right1>.s[0]
    smlal2 v<neon_sum0>.2d, v15.4s, v<neon_right1>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right1>.s[2]
    smlal v<neon_sum0>.2d, v15.2s, v<neon_right1>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right2>.s[0]
    smlal2 v<neon_sum0>.2d, v14.4s, v<neon_right2>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right2>.s[2]
    smlal v<neon_sum0>.2d, v14.2s, v<neon_right2>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right3>.s[0]
    smlal2 v<neon_sum0>.2d, v13.4s, v<neon_right3>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right3>.s[2]
    smlal v<neon_sum0>.2d, v13.2s, v<neon_right3>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right4>.s[0]
    smlal2 v<neon_sum0>.2d, v12.4s, v<neon_right4>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right4>.s[2]
    smlal v<neon_sum0>.2d, v12.2s, v<neon_right4>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right5>.s[0]
    smlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right5>.s[1]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<common_chunk>, v5.d[0]
    add x<even_word>, x<even_word>, x<common_chunk>
    umov x<odd_word>, v<neon_sum0>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<low_chunk10>, x<even_word>, #0x3fffffff
    bfi x<low_chunk10>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    smull2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right0>.s[0]
    smlal v<neon_sum0>.2d, v17.2s, v<neon_right0>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right0>.s[2]
    smlal2 v<neon_sum0>.2d, v16.4s, v<neon_right0>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right1>.s[0]
    smlal v<neon_sum0>.2d, v16.2s, v<neon_right1>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right1>.s[2]
    smlal2 v<neon_sum0>.2d, v15.4s, v<neon_right1>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right2>.s[0]
    smlal v<neon_sum0>.2d, v15.2s, v<neon_right2>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right2>.s[2]
    smlal2 v<neon_sum0>.2d, v14.4s, v<neon_right2>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right3>.s[0]
    smlal v<neon_sum0>.2d, v14.2s, v<neon_right3>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right3>.s[2]
    smlal2 v<neon_sum0>.2d, v13.4s, v<neon_right3>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right4>.s[0]
    smlal v<neon_sum0>.2d, v13.2s, v<neon_right4>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right4>.s[2]
    smlal2 v<neon_sum0>.2d, v12.4s, v<neon_right4>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right5>.s[0]
    smlal v<neon_sum0>.2d, v12.2s, v<neon_right5>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right5>.s[2]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<common_chunk>, v5.d[1]
    add x<even_word>, x<even_word>, x<common_chunk>
    umov x<odd_word>, v<neon_sum0>.d[1]
    and x<digit>, x<low_chunk0>, #0x3fffffff
    add x<scale>, x<digit>, x<digit>, lsl #4
    add x<even_word>, x<even_word>, x<scale>, lsl #4
    lsr x<digit>, x<low_chunk0>, #30
    add x<scale>, x<digit>, x<digit>, lsl #4
    add x<odd_word>, x<odd_word>, x<scale>, lsl #4
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<chunk>, x<even_word>, #0x3fffffff
    bfi x<chunk>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    mov x<product0>, x<chunk>
    smull2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right0>.s[2]
    smlal v<neon_sum0>.2d, v17.2s, v<neon_right0>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right1>.s[0]
    smlal2 v<neon_sum0>.2d, v16.4s, v<neon_right1>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right1>.s[2]
    smlal v<neon_sum0>.2d, v16.2s, v<neon_right1>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right2>.s[0]
    smlal2 v<neon_sum0>.2d, v15.4s, v<neon_right2>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right2>.s[2]
    smlal v<neon_sum0>.2d, v15.2s, v<neon_right2>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right3>.s[0]
    smlal2 v<neon_sum0>.2d, v14.4s, v<neon_right3>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right3>.s[2]
    smlal v<neon_sum0>.2d, v14.2s, v<neon_right3>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right4>.s[0]
    smlal2 v<neon_sum0>.2d, v13.4s, v<neon_right4>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right4>.s[2]
    smlal v<neon_sum0>.2d, v13.2s, v<neon_right4>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right5>.s[0]
    smlal2 v<neon_sum0>.2d, v12.4s, v<neon_right5>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right5>.s[2]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<common_chunk>, v6.d[0]
    add x<even_word>, x<even_word>, x<common_chunk>
    umov x<odd_word>, v<neon_sum0>.d[1]
    and x<digit>, x<low_chunk1>, #0x3fffffff
    add x<scale>, x<digit>, x<digit>, lsl #4
    add x<even_word>, x<even_word>, x<scale>, lsl #4
    lsr x<digit>, x<low_chunk1>, #30
    add x<scale>, x<digit>, x<digit>, lsl #4
    add x<odd_word>, x<odd_word>, x<scale>, lsl #4
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<chunk>, x<even_word>, #0x3fffffff
    bfi x<chunk>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    orr x<product0>, x<product0>, x<chunk>, lsl #60
    lsr x<product1>, x<chunk>, #4
    smull2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right1>.s[0]
    smlal v<neon_sum0>.2d, v17.2s, v<neon_right1>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right1>.s[2]
    smlal2 v<neon_sum0>.2d, v16.4s, v<neon_right1>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right2>.s[0]
    smlal v<neon_sum0>.2d, v16.2s, v<neon_right2>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right2>.s[2]
    smlal2 v<neon_sum0>.2d, v15.4s, v<neon_right2>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right3>.s[0]
    smlal v<neon_sum0>.2d, v15.2s, v<neon_right3>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right3>.s[2]
    smlal2 v<neon_sum0>.2d, v14.4s, v<neon_right3>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right4>.s[0]
    smlal v<neon_sum0>.2d, v14.2s, v<neon_right4>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right4>.s[2]
    smlal2 v<neon_sum0>.2d, v13.4s, v<neon_right4>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right5>.s[0]
    smlal v<neon_sum0>.2d, v13.2s, v<neon_right5>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right5>.s[2]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<common_chunk>, v6.d[1]
    add x<even_word>, x<even_word>, x<common_chunk>
    umov x<odd_word>, v<neon_sum0>.d[1]
    and x<digit>, x<low_chunk2>, #0x3fffffff
    add x<scale>, x<digit>, x<digit>, lsl #4
    add x<even_word>, x<even_word>, x<scale>, lsl #4
    lsr x<digit>, x<low_chunk2>, #30
    add x<scale>, x<digit>, x<digit>, lsl #4
    add x<odd_word>, x<odd_word>, x<scale>, lsl #4
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<chunk>, x<even_word>, #0x3fffffff
    bfi x<chunk>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    orr x<product1>, x<product1>, x<chunk>, lsl #56
    lsr x<product2>, x<chunk>, #8
    smull2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right1>.s[2]
    smlal v<neon_sum0>.2d, v17.2s, v<neon_right1>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right2>.s[0]
    smlal2 v<neon_sum0>.2d, v16.4s, v<neon_right2>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right2>.s[2]
    smlal v<neon_sum0>.2d, v16.2s, v<neon_right2>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right3>.s[0]
    smlal2 v<neon_sum0>.2d, v15.4s, v<neon_right3>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right3>.s[2]
    smlal v<neon_sum0>.2d, v15.2s, v<neon_right3>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right4>.s[0]
    smlal2 v<neon_sum0>.2d, v14.4s, v<neon_right4>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right4>.s[2]
    smlal v<neon_sum0>.2d, v14.2s, v<neon_right4>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right5>.s[0]
    smlal2 v<neon_sum0>.2d, v13.4s, v<neon_right5>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right5>.s[2]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<common_chunk>, v7.d[0]
    add x<even_word>, x<even_word>, x<common_chunk>
    umov x<odd_word>, v<neon_sum0>.d[1]
    and x<digit>, x<low_chunk3>, #0x3fffffff
    add x<scale>, x<digit>, x<digit>, lsl #4
    add x<even_word>, x<even_word>, x<scale>, lsl #4
    lsr x<digit>, x<low_chunk3>, #30
    add x<scale>, x<digit>, x<digit>, lsl #4
    add x<odd_word>, x<odd_word>, x<scale>, lsl #4
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<chunk>, x<even_word>, #0x3fffffff
    bfi x<chunk>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    orr x<product2>, x<product2>, x<chunk>, lsl #52
    lsr x<product3>, x<chunk>, #12
    smull2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right2>.s[0]
    smlal v<neon_sum0>.2d, v17.2s, v<neon_right2>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right2>.s[2]
    smlal2 v<neon_sum0>.2d, v16.4s, v<neon_right2>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right3>.s[0]
    smlal v<neon_sum0>.2d, v16.2s, v<neon_right3>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right3>.s[2]
    smlal2 v<neon_sum0>.2d, v15.4s, v<neon_right3>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right4>.s[0]
    smlal v<neon_sum0>.2d, v15.2s, v<neon_right4>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right4>.s[2]
    smlal2 v<neon_sum0>.2d, v14.4s, v<neon_right4>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right5>.s[0]
    smlal v<neon_sum0>.2d, v14.2s, v<neon_right5>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right5>.s[2]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<common_chunk>, v7.d[1]
    add x<even_word>, x<even_word>, x<common_chunk>
    umov x<odd_word>, v<neon_sum0>.d[1]
    and x<digit>, x<low_chunk4>, #0x3fffffff
    add x<scale>, x<digit>, x<digit>, lsl #4
    add x<even_word>, x<even_word>, x<scale>, lsl #4
    lsr x<digit>, x<low_chunk4>, #30
    add x<scale>, x<digit>, x<digit>, lsl #4
    add x<odd_word>, x<odd_word>, x<scale>, lsl #4
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<chunk>, x<even_word>, #0x3fffffff
    bfi x<chunk>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    orr x<product3>, x<product3>, x<chunk>, lsl #48
    lsr x<product4>, x<chunk>, #16
    smull2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right2>.s[2]
    smlal v<neon_sum0>.2d, v17.2s, v<neon_right2>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right3>.s[0]
    smlal2 v<neon_sum0>.2d, v16.4s, v<neon_right3>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right3>.s[2]
    smlal v<neon_sum0>.2d, v16.2s, v<neon_right3>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right4>.s[0]
    smlal2 v<neon_sum0>.2d, v15.4s, v<neon_right4>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right4>.s[2]
    smlal v<neon_sum0>.2d, v15.2s, v<neon_right4>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right5>.s[0]
    smlal2 v<neon_sum0>.2d, v14.4s, v<neon_right5>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right5>.s[2]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<common_chunk>, v8.d[0]
    add x<even_word>, x<even_word>, x<common_chunk>
    umov x<odd_word>, v<neon_sum0>.d[1]
    and x<digit>, x<low_chunk5>, #0x3fffffff
    add x<scale>, x<digit>, x<digit>, lsl #4
    add x<even_word>, x<even_word>, x<scale>, lsl #4
    lsr x<digit>, x<low_chunk5>, #30
    add x<scale>, x<digit>, x<digit>, lsl #4
    add x<odd_word>, x<odd_word>, x<scale>, lsl #4
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<chunk>, x<even_word>, #0x3fffffff
    bfi x<chunk>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    orr x<product4>, x<product4>, x<chunk>, lsl #44
    lsr x<product5>, x<chunk>, #20
    smull2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right3>.s[0]
    smlal v<neon_sum0>.2d, v17.2s, v<neon_right3>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right3>.s[2]
    smlal2 v<neon_sum0>.2d, v16.4s, v<neon_right3>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right4>.s[0]
    smlal v<neon_sum0>.2d, v16.2s, v<neon_right4>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right4>.s[2]
    smlal2 v<neon_sum0>.2d, v15.4s, v<neon_right4>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right5>.s[0]
    smlal v<neon_sum0>.2d, v15.2s, v<neon_right5>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right5>.s[2]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<common_chunk>, v8.d[1]
    add x<even_word>, x<even_word>, x<common_chunk>
    umov x<odd_word>, v<neon_sum0>.d[1]
    and x<digit>, x<low_chunk6>, #0x3fffffff
    add x<scale>, x<digit>, x<digit>, lsl #4
    add x<even_word>, x<even_word>, x<scale>, lsl #4
    lsr x<digit>, x<low_chunk6>, #30
    add x<scale>, x<digit>, x<digit>, lsl #4
    add x<odd_word>, x<odd_word>, x<scale>, lsl #4
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<chunk>, x<even_word>, #0x3fffffff
    bfi x<chunk>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    orr x<product5>, x<product5>, x<chunk>, lsl #40
    lsr x<product6>, x<chunk>, #24
    smull2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right3>.s[2]
    smlal v<neon_sum0>.2d, v17.2s, v<neon_right3>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right4>.s[0]
    smlal2 v<neon_sum0>.2d, v16.4s, v<neon_right4>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right4>.s[2]
    smlal v<neon_sum0>.2d, v16.2s, v<neon_right4>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right5>.s[0]
    smlal2 v<neon_sum0>.2d, v15.4s, v<neon_right5>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right5>.s[2]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<common_chunk>, v9.d[0]
    add x<even_word>, x<even_word>, x<common_chunk>
    umov x<odd_word>, v<neon_sum0>.d[1]
    and x<digit>, x<low_chunk7>, #0x3fffffff
    add x<scale>, x<digit>, x<digit>, lsl #4
    add x<even_word>, x<even_word>, x<scale>, lsl #4
    lsr x<digit>, x<low_chunk7>, #30
    add x<scale>, x<digit>, x<digit>, lsl #4
    add x<odd_word>, x<odd_word>, x<scale>, lsl #4
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<chunk>, x<even_word>, #0x3fffffff
    bfi x<chunk>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    orr x<product6>, x<product6>, x<chunk>, lsl #36
    lsr x<product7>, x<chunk>, #28
    smull2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right4>.s[0]
    smlal v<neon_sum0>.2d, v17.2s, v<neon_right4>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right4>.s[2]
    smlal2 v<neon_sum0>.2d, v16.4s, v<neon_right4>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right5>.s[0]
    smlal v<neon_sum0>.2d, v16.2s, v<neon_right5>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right5>.s[2]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<common_chunk>, v9.d[1]
    add x<even_word>, x<even_word>, x<common_chunk>
    umov x<odd_word>, v<neon_sum0>.d[1]
    and x<digit>, x<low_chunk8>, #0x3fffffff
    add x<scale>, x<digit>, x<digit>, lsl #4
    add x<even_word>, x<even_word>, x<scale>, lsl #4
    lsr x<digit>, x<low_chunk8>, #30
    add x<scale>, x<digit>, x<digit>, lsl #4
    add x<odd_word>, x<odd_word>, x<scale>, lsl #4
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<chunk>, x<even_word>, #0x3fffffff
    bfi x<chunk>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    orr x<product7>, x<product7>, x<chunk>, lsl #32
    lsr x<product8>, x<chunk>, #32
    smull2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right4>.s[2]
    smlal v<neon_sum0>.2d, v17.2s, v<neon_right4>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right5>.s[0]
    smlal2 v<neon_sum0>.2d, v16.4s, v<neon_right5>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right5>.s[2]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<common_chunk>, v10.d[0]
    add x<even_word>, x<even_word>, x<common_chunk>
    umov x<odd_word>, v<neon_sum0>.d[1]
    and x<digit>, x<low_chunk9>, #0x3fffffff
    add x<scale>, x<digit>, x<digit>, lsl #4
    add x<even_word>, x<even_word>, x<scale>, lsl #4
    lsr x<digit>, x<low_chunk9>, #30
    add x<scale>, x<digit>, x<digit>, lsl #4
    add x<odd_word>, x<odd_word>, x<scale>, lsl #4
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<chunk>, x<even_word>, #0x3fffffff
    bfi x<chunk>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    orr x<product8>, x<product8>, x<chunk>, lsl #28
    lsr x<product9>, x<chunk>, #36
    smull2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right5>.s[0]
    smlal v<neon_sum0>.2d, v17.2s, v<neon_right5>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right5>.s[2]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<common_chunk>, v10.d[1]
    add x<even_word>, x<even_word>, x<common_chunk>
    umov x<odd_word>, v<neon_sum0>.d[1]
    and x<digit>, x<low_chunk10>, #0x3fffffff
    add x<scale>, x<digit>, x<digit>, lsl #4
    add x<even_word>, x<even_word>, x<scale>, lsl #4
    lsr x<digit>, x<low_chunk10>, #30
    add x<scale>, x<digit>, x<digit>, lsl #4
    add x<odd_word>, x<odd_word>, x<scale>, lsl #4
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<chunk>, x<even_word>, #0x3fffffff
    bfi x<chunk>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    orr x<product9>, x<product9>, x<chunk>, lsl #24
    lsr x<product10>, x<chunk>, #40
    smull2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right5>.s[2]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<common_chunk>, v11.d[0]
    add x<even_word>, x<even_word>, x<common_chunk>
    add x<even_word>, x<even_word>, x<carry>
    orr x<product10>, x<product10>, x<even_word>, lsl #20
    and x<r>, x<product0>, #0xfffffffffff
    add x<r>, x<r>, x<r>, lsl #4
    lsl x<injection>, x<r>, #44
    lsr x<top>, x<r>, #20
    extr x<residue0>, x<product1>, x<product0>, #44
    adds x<residue0>, x<residue0>, #1
    extr x<residue1>, x<product2>, x<product1>, #44
    adcs x<residue1>, x<residue1>, xzr
    extr x<residue2>, x<product3>, x<product2>, #44
    adcs x<residue2>, x<residue2>, xzr
    extr x<residue3>, x<product4>, x<product3>, #44
    adcs x<residue3>, x<residue3>, xzr
    extr x<residue4>, x<product5>, x<product4>, #44
    adcs x<residue4>, x<residue4>, xzr
    extr x<residue5>, x<product6>, x<product5>, #44
    adcs x<residue5>, x<residue5>, xzr
    extr x<residue6>, x<product7>, x<product6>, #44
    adcs x<residue6>, x<residue6>, xzr
    extr x<residue7>, x<product8>, x<product7>, #44
    adcs x<residue7>, x<residue7>, xzr
    extr x<residue8>, x<product9>, x<product8>, #44
    adcs x<residue8>, x<residue8>, xzr
    extr x<residue9>, x<product10>, x<product9>, #44
    adcs x<residue9>, x<residue9>, x<injection>
    adc x<residue10>, x<top>, xzr
    mov x<k>, #0x11000000

    // If S >= 285212672*2^640, subtract 285212672*2^640. Otherwise restore X = S-1.
    cmp x<residue10>, x<k>
    csel x<top_correction>, x<k>, xzr, cs
    sbcs x<residue0>, x<residue0>, xzr
    sbcs x<residue1>, x<residue1>, xzr
    sbcs x<residue2>, x<residue2>, xzr
    sbcs x<residue3>, x<residue3>, xzr
    sbcs x<residue4>, x<residue4>, xzr
    sbcs x<residue5>, x<residue5>, xzr
    sbcs x<residue6>, x<residue6>, xzr
    sbcs x<residue7>, x<residue7>, xzr
    sbcs x<residue8>, x<residue8>, xzr
    sbcs x<residue9>, x<residue9>, xzr
    sbc x<residue10>, x<residue10>, xzr
    sub x<residue10>, x<residue10>, x<top_correction>
    fmov d12, x<residue0>
    ins v12.d[1], x<residue1>
    fmov d13, x<residue2>
    ins v13.d[1], x<residue3>
    fmov d14, x<residue4>
    ins v14.d[1], x<residue5>
    fmov d15, x<residue6>
    ins v15.d[1], x<residue7>
    fmov d16, x<residue8>
    ins v16.d[1], x<residue9>
    dup v17.2d, x<residue10>
slothy_zone1_end:

slothy_zone2_begin:
    ldp x<block_a0>, x<block_a1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x1, #88] // @slothy:reads=[field_buffers]
    adds x<native0>, x<block_a0>, x<block_b0>
    adcs x<native1>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x1, #104] // @slothy:reads=[field_buffers]
    adcs x<native2>, x<block_a0>, x<block_b0>
    adcs x<native3>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x1, #120] // @slothy:reads=[field_buffers]
    adcs x<native4>, x<block_a0>, x<block_b0>
    adcs x<native5>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x1, #136] // @slothy:reads=[field_buffers]
    adcs x<native6>, x<block_a0>, x<block_b0>
    adcs x<native7>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x1, #152] // @slothy:reads=[field_buffers]
    adcs x<native8>, x<block_a0>, x<block_b0>
    adcs x<native9>, x<block_a1>, x<block_b1>
    ldr x<block_a0>, [x1, #80] // @slothy:reads=[field_buffers]
    ldr x<block_b0>, [x1, #168] // @slothy:reads=[field_buffers]
    adc x<native10>, x<block_a0>, x<block_b0>
    lsl x<lower_slice>, x<native0>, #2
    lsr x<upper_slice>, x<native0>, #28
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    fmov d<neon_left0>, x<lower_slice>
    extr x<lower_slice>, x<native1>, x<native0>, #58
    lsr x<upper_slice>, x<native1>, #24
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    ins v<neon_left0>.d[1], x<lower_slice>
    srshr v<neon_left0>.4s, v<neon_left0>.4s, #2
    extr x<lower_slice>, x<native2>, x<native1>, #54
    lsr x<upper_slice>, x<native2>, #20
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    fmov d<neon_left1>, x<lower_slice>
    extr x<lower_slice>, x<native3>, x<native2>, #50
    lsr x<upper_slice>, x<native3>, #16
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    ins v<neon_left1>.d[1], x<lower_slice>
    srshr v<neon_left1>.4s, v<neon_left1>.4s, #2
    extr x<lower_slice>, x<native4>, x<native3>, #46
    lsr x<upper_slice>, x<native4>, #12
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    fmov d<neon_left2>, x<lower_slice>
    extr x<lower_slice>, x<native5>, x<native4>, #42
    lsr x<upper_slice>, x<native5>, #8
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    ins v<neon_left2>.d[1], x<lower_slice>
    srshr v<neon_left2>.4s, v<neon_left2>.4s, #2
    extr x<lower_slice>, x<native6>, x<native5>, #38
    lsr x<upper_slice>, x<native6>, #4
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    fmov d<neon_left3>, x<lower_slice>
    extr x<lower_slice>, x<native7>, x<native6>, #34
    lsr x<upper_slice>, x<native7>, #0
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    ins v<neon_left3>.d[1], x<lower_slice>
    srshr v<neon_left3>.4s, v<neon_left3>.4s, #2
    lsr x<lower_slice>, x<native7>, #30
    extr x<upper_slice>, x<native8>, x<native7>, #60
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    fmov d<neon_left4>, x<lower_slice>
    lsr x<lower_slice>, x<native8>, #26
    extr x<upper_slice>, x<native9>, x<native8>, #56
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    ins v<neon_left4>.d[1], x<lower_slice>
    srshr v<neon_left4>.4s, v<neon_left4>.4s, #2
    lsr x<lower_slice>, x<native9>, #22
    extr x<upper_slice>, x<native10>, x<native9>, #52
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    fmov d<neon_left5>, x<lower_slice>
    lsr x<lower_slice>, x<native10>, #18
    mov x<upper_slice>, #0
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    ins v<neon_left5>.d[1], x<lower_slice>
    srshr v<neon_left5>.4s, v<neon_left5>.4s, #2
    ldp x<native0>, x<native1>, [x2, #88] // @slothy:reads=[field_buffers]
    ldp x<native2>, x<native3>, [x2, #104] // @slothy:reads=[field_buffers]
    ldp x<native4>, x<native5>, [x2, #120] // @slothy:reads=[field_buffers]
    ldp x<native6>, x<native7>, [x2, #136] // @slothy:reads=[field_buffers]
    ldp x<native8>, x<native9>, [x2, #152] // @slothy:reads=[field_buffers]
    ldr x<native10>, [x2, #168] // @slothy:reads=[field_buffers]
    lsl x<lower_slice>, x<native0>, #2
    lsr x<upper_slice>, x<native0>, #28
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    fmov d<neon_right0>, x<lower_slice>
    extr x<lower_slice>, x<native1>, x<native0>, #58
    lsr x<upper_slice>, x<native1>, #24
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    ins v<neon_right0>.d[1], x<lower_slice>
    srshr v<neon_right0>.4s, v<neon_right0>.4s, #2
    extr x<lower_slice>, x<native2>, x<native1>, #54
    lsr x<upper_slice>, x<native2>, #20
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    fmov d<neon_right1>, x<lower_slice>
    extr x<lower_slice>, x<native3>, x<native2>, #50
    lsr x<upper_slice>, x<native3>, #16
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    ins v<neon_right1>.d[1], x<lower_slice>
    srshr v<neon_right1>.4s, v<neon_right1>.4s, #2
    extr x<lower_slice>, x<native4>, x<native3>, #46
    lsr x<upper_slice>, x<native4>, #12
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    fmov d<neon_right2>, x<lower_slice>
    extr x<lower_slice>, x<native5>, x<native4>, #42
    lsr x<upper_slice>, x<native5>, #8
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    ins v<neon_right2>.d[1], x<lower_slice>
    srshr v<neon_right2>.4s, v<neon_right2>.4s, #2
    extr x<lower_slice>, x<native6>, x<native5>, #38
    lsr x<upper_slice>, x<native6>, #4
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    fmov d<neon_right3>, x<lower_slice>
    extr x<lower_slice>, x<native7>, x<native6>, #34
    lsr x<upper_slice>, x<native7>, #0
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    ins v<neon_right3>.d[1], x<lower_slice>
    srshr v<neon_right3>.4s, v<neon_right3>.4s, #2
    lsr x<lower_slice>, x<native7>, #30
    extr x<upper_slice>, x<native8>, x<native7>, #60
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    fmov d<neon_right4>, x<lower_slice>
    lsr x<lower_slice>, x<native8>, #26
    extr x<upper_slice>, x<native9>, x<native8>, #56
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    ins v<neon_right4>.d[1], x<lower_slice>
    srshr v<neon_right4>.4s, v<neon_right4>.4s, #2
    lsr x<lower_slice>, x<native9>, #22
    extr x<upper_slice>, x<native10>, x<native9>, #52
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    fmov d<neon_right5>, x<lower_slice>
    lsr x<lower_slice>, x<native10>, #18
    mov x<upper_slice>, #0
    bfi x<lower_slice>, x<upper_slice>, #32, #32
    ins v<neon_right5>.d[1], x<lower_slice>
    srshr v<neon_right5>.4s, v<neon_right5>.4s, #2
    str q12, [x0, #0] // @slothy:writes=[field_buffers]
    str q13, [x0, #16] // @slothy:writes=[field_buffers]
    str q14, [x0, #32] // @slothy:writes=[field_buffers]
    str q15, [x0, #48] // @slothy:writes=[field_buffers]
    str q16, [x0, #64] // @slothy:writes=[field_buffers]
    umov x<last_real>, v17.d[0]
    str x<last_real>, [x0, #80] // @slothy:writes=[field_buffers]
    movi v<neon_zero>.16b, #0
    ext v<neon_first>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    ext v12.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    ext v13.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    ext v14.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    ext v15.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    ext v16.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    ext v17.16b, v<neon_left5>.16b, v<neon_zero>.16b, #4
    mov x<carry>, #0
    smull v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right0>.s[0]
    smlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right0>.s[1]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<common_chunk>, v0.d[0]
    add x<even_word>, x<even_word>, x<common_chunk>
    umov x<odd_word>, v<neon_sum0>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<low_chunk0>, x<even_word>, #0x3fffffff
    bfi x<low_chunk0>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    smull2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[0]
    smlal v<neon_sum0>.2d, v12.2s, v<neon_right0>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right0>.s[2]
    smlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right0>.s[3]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<common_chunk>, v0.d[1]
    add x<even_word>, x<even_word>, x<common_chunk>
    umov x<odd_word>, v<neon_sum0>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<low_chunk1>, x<even_word>, #0x3fffffff
    bfi x<low_chunk1>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    smull v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[0]
    smlal2 v<neon_sum0>.2d, v12.4s, v<neon_right0>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[2]
    smlal v<neon_sum0>.2d, v12.2s, v<neon_right0>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right1>.s[0]
    smlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right1>.s[1]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<common_chunk>, v1.d[0]
    add x<even_word>, x<even_word>, x<common_chunk>
    umov x<odd_word>, v<neon_sum0>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<low_chunk2>, x<even_word>, #0x3fffffff
    bfi x<low_chunk2>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    smull2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right0>.s[0]
    smlal v<neon_sum0>.2d, v13.2s, v<neon_right0>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[2]
    smlal2 v<neon_sum0>.2d, v12.4s, v<neon_right0>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right1>.s[0]
    smlal v<neon_sum0>.2d, v12.2s, v<neon_right1>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right1>.s[2]
    smlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right1>.s[3]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<common_chunk>, v1.d[1]
    add x<even_word>, x<even_word>, x<common_chunk>
    umov x<odd_word>, v<neon_sum0>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<low_chunk3>, x<even_word>, #0x3fffffff
    bfi x<low_chunk3>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    smull v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right0>.s[0]
    smlal2 v<neon_sum0>.2d, v13.4s, v<neon_right0>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right0>.s[2]
    smlal v<neon_sum0>.2d, v13.2s, v<neon_right0>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right1>.s[0]
    smlal2 v<neon_sum0>.2d, v12.4s, v<neon_right1>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right1>.s[2]
    smlal v<neon_sum0>.2d, v12.2s, v<neon_right1>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right2>.s[0]
    smlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right2>.s[1]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<common_chunk>, v2.d[0]
    add x<even_word>, x<even_word>, x<common_chunk>
    umov x<odd_word>, v<neon_sum0>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<low_chunk4>, x<even_word>, #0x3fffffff
    bfi x<low_chunk4>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    smull2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right0>.s[0]
    smlal v<neon_sum0>.2d, v14.2s, v<neon_right0>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right0>.s[2]
    smlal2 v<neon_sum0>.2d, v13.4s, v<neon_right0>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right1>.s[0]
    smlal v<neon_sum0>.2d, v13.2s, v<neon_right1>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right1>.s[2]
    smlal2 v<neon_sum0>.2d, v12.4s, v<neon_right1>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right2>.s[0]
    smlal v<neon_sum0>.2d, v12.2s, v<neon_right2>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right2>.s[2]
    smlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right2>.s[3]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<common_chunk>, v2.d[1]
    add x<even_word>, x<even_word>, x<common_chunk>
    umov x<odd_word>, v<neon_sum0>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<low_chunk5>, x<even_word>, #0x3fffffff
    bfi x<low_chunk5>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    smull v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right0>.s[0]
    smlal2 v<neon_sum0>.2d, v14.4s, v<neon_right0>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right0>.s[2]
    smlal v<neon_sum0>.2d, v14.2s, v<neon_right0>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[0]
    smlal2 v<neon_sum0>.2d, v13.4s, v<neon_right1>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right1>.s[2]
    smlal v<neon_sum0>.2d, v13.2s, v<neon_right1>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right2>.s[0]
    smlal2 v<neon_sum0>.2d, v12.4s, v<neon_right2>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right2>.s[2]
    smlal v<neon_sum0>.2d, v12.2s, v<neon_right2>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right3>.s[0]
    smlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right3>.s[1]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<common_chunk>, v3.d[0]
    add x<even_word>, x<even_word>, x<common_chunk>
    umov x<odd_word>, v<neon_sum0>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<low_chunk6>, x<even_word>, #0x3fffffff
    bfi x<low_chunk6>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    smull2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right0>.s[0]
    smlal v<neon_sum0>.2d, v15.2s, v<neon_right0>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right0>.s[2]
    smlal2 v<neon_sum0>.2d, v14.4s, v<neon_right0>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[0]
    smlal v<neon_sum0>.2d, v14.2s, v<neon_right1>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[2]
    smlal2 v<neon_sum0>.2d, v13.4s, v<neon_right1>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right2>.s[0]
    smlal v<neon_sum0>.2d, v13.2s, v<neon_right2>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right2>.s[2]
    smlal2 v<neon_sum0>.2d, v12.4s, v<neon_right2>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right3>.s[0]
    smlal v<neon_sum0>.2d, v12.2s, v<neon_right3>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right3>.s[2]
    smlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right3>.s[3]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<common_chunk>, v3.d[1]
    add x<even_word>, x<even_word>, x<common_chunk>
    umov x<odd_word>, v<neon_sum0>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<low_chunk7>, x<even_word>, #0x3fffffff
    bfi x<low_chunk7>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    smull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right0>.s[0]
    smlal2 v<neon_sum0>.2d, v15.4s, v<neon_right0>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right0>.s[2]
    smlal v<neon_sum0>.2d, v15.2s, v<neon_right0>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right1>.s[0]
    smlal2 v<neon_sum0>.2d, v14.4s, v<neon_right1>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[2]
    smlal v<neon_sum0>.2d, v14.2s, v<neon_right1>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right2>.s[0]
    smlal2 v<neon_sum0>.2d, v13.4s, v<neon_right2>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right2>.s[2]
    smlal v<neon_sum0>.2d, v13.2s, v<neon_right2>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right3>.s[0]
    smlal2 v<neon_sum0>.2d, v12.4s, v<neon_right3>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right3>.s[2]
    smlal v<neon_sum0>.2d, v12.2s, v<neon_right3>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right4>.s[0]
    smlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right4>.s[1]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<common_chunk>, v4.d[0]
    add x<even_word>, x<even_word>, x<common_chunk>
    umov x<odd_word>, v<neon_sum0>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<low_chunk8>, x<even_word>, #0x3fffffff
    bfi x<low_chunk8>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    smull2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right0>.s[0]
    smlal v<neon_sum0>.2d, v16.2s, v<neon_right0>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right0>.s[2]
    smlal2 v<neon_sum0>.2d, v15.4s, v<neon_right0>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right1>.s[0]
    smlal v<neon_sum0>.2d, v15.2s, v<neon_right1>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right1>.s[2]
    smlal2 v<neon_sum0>.2d, v14.4s, v<neon_right1>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right2>.s[0]
    smlal v<neon_sum0>.2d, v14.2s, v<neon_right2>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right2>.s[2]
    smlal2 v<neon_sum0>.2d, v13.4s, v<neon_right2>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right3>.s[0]
    smlal v<neon_sum0>.2d, v13.2s, v<neon_right3>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right3>.s[2]
    smlal2 v<neon_sum0>.2d, v12.4s, v<neon_right3>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right4>.s[0]
    smlal v<neon_sum0>.2d, v12.2s, v<neon_right4>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right4>.s[2]
    smlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right4>.s[3]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<common_chunk>, v4.d[1]
    add x<even_word>, x<even_word>, x<common_chunk>
    umov x<odd_word>, v<neon_sum0>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<low_chunk9>, x<even_word>, #0x3fffffff
    bfi x<low_chunk9>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    smull v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right0>.s[0]
    smlal2 v<neon_sum0>.2d, v16.4s, v<neon_right0>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right0>.s[2]
    smlal v<neon_sum0>.2d, v16.2s, v<neon_right0>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right1>.s[0]
    smlal2 v<neon_sum0>.2d, v15.4s, v<neon_right1>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right1>.s[2]
    smlal v<neon_sum0>.2d, v15.2s, v<neon_right1>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right2>.s[0]
    smlal2 v<neon_sum0>.2d, v14.4s, v<neon_right2>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right2>.s[2]
    smlal v<neon_sum0>.2d, v14.2s, v<neon_right2>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right3>.s[0]
    smlal2 v<neon_sum0>.2d, v13.4s, v<neon_right3>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right3>.s[2]
    smlal v<neon_sum0>.2d, v13.2s, v<neon_right3>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right4>.s[0]
    smlal2 v<neon_sum0>.2d, v12.4s, v<neon_right4>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right4>.s[2]
    smlal v<neon_sum0>.2d, v12.2s, v<neon_right4>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right5>.s[0]
    smlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right5>.s[1]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<common_chunk>, v5.d[0]
    add x<even_word>, x<even_word>, x<common_chunk>
    umov x<odd_word>, v<neon_sum0>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<low_chunk10>, x<even_word>, #0x3fffffff
    bfi x<low_chunk10>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    smull2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right0>.s[0]
    smlal v<neon_sum0>.2d, v17.2s, v<neon_right0>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right0>.s[2]
    smlal2 v<neon_sum0>.2d, v16.4s, v<neon_right0>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right1>.s[0]
    smlal v<neon_sum0>.2d, v16.2s, v<neon_right1>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right1>.s[2]
    smlal2 v<neon_sum0>.2d, v15.4s, v<neon_right1>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right2>.s[0]
    smlal v<neon_sum0>.2d, v15.2s, v<neon_right2>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right2>.s[2]
    smlal2 v<neon_sum0>.2d, v14.4s, v<neon_right2>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right3>.s[0]
    smlal v<neon_sum0>.2d, v14.2s, v<neon_right3>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right3>.s[2]
    smlal2 v<neon_sum0>.2d, v13.4s, v<neon_right3>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right4>.s[0]
    smlal v<neon_sum0>.2d, v13.2s, v<neon_right4>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right4>.s[2]
    smlal2 v<neon_sum0>.2d, v12.4s, v<neon_right4>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right5>.s[0]
    smlal v<neon_sum0>.2d, v12.2s, v<neon_right5>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right5>.s[2]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<common_chunk>, v5.d[1]
    add x<even_word>, x<even_word>, x<common_chunk>
    umov x<odd_word>, v<neon_sum0>.d[1]
    and x<digit>, x<low_chunk0>, #0x3fffffff
    add x<scale>, x<digit>, x<digit>, lsl #4
    add x<even_word>, x<even_word>, x<scale>, lsl #4
    lsr x<digit>, x<low_chunk0>, #30
    add x<scale>, x<digit>, x<digit>, lsl #4
    add x<odd_word>, x<odd_word>, x<scale>, lsl #4
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<chunk>, x<even_word>, #0x3fffffff
    bfi x<chunk>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    mov x<product0>, x<chunk>
    smull2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right0>.s[2]
    smlal v<neon_sum0>.2d, v17.2s, v<neon_right0>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right1>.s[0]
    smlal2 v<neon_sum0>.2d, v16.4s, v<neon_right1>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right1>.s[2]
    smlal v<neon_sum0>.2d, v16.2s, v<neon_right1>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right2>.s[0]
    smlal2 v<neon_sum0>.2d, v15.4s, v<neon_right2>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right2>.s[2]
    smlal v<neon_sum0>.2d, v15.2s, v<neon_right2>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right3>.s[0]
    smlal2 v<neon_sum0>.2d, v14.4s, v<neon_right3>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right3>.s[2]
    smlal v<neon_sum0>.2d, v14.2s, v<neon_right3>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right4>.s[0]
    smlal2 v<neon_sum0>.2d, v13.4s, v<neon_right4>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right4>.s[2]
    smlal v<neon_sum0>.2d, v13.2s, v<neon_right4>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right5>.s[0]
    smlal2 v<neon_sum0>.2d, v12.4s, v<neon_right5>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right5>.s[2]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<common_chunk>, v6.d[0]
    add x<even_word>, x<even_word>, x<common_chunk>
    umov x<odd_word>, v<neon_sum0>.d[1]
    and x<digit>, x<low_chunk1>, #0x3fffffff
    add x<scale>, x<digit>, x<digit>, lsl #4
    add x<even_word>, x<even_word>, x<scale>, lsl #4
    lsr x<digit>, x<low_chunk1>, #30
    add x<scale>, x<digit>, x<digit>, lsl #4
    add x<odd_word>, x<odd_word>, x<scale>, lsl #4
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<chunk>, x<even_word>, #0x3fffffff
    bfi x<chunk>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    orr x<product0>, x<product0>, x<chunk>, lsl #60
    lsr x<product1>, x<chunk>, #4
    smull2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right1>.s[0]
    smlal v<neon_sum0>.2d, v17.2s, v<neon_right1>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right1>.s[2]
    smlal2 v<neon_sum0>.2d, v16.4s, v<neon_right1>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right2>.s[0]
    smlal v<neon_sum0>.2d, v16.2s, v<neon_right2>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right2>.s[2]
    smlal2 v<neon_sum0>.2d, v15.4s, v<neon_right2>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right3>.s[0]
    smlal v<neon_sum0>.2d, v15.2s, v<neon_right3>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right3>.s[2]
    smlal2 v<neon_sum0>.2d, v14.4s, v<neon_right3>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right4>.s[0]
    smlal v<neon_sum0>.2d, v14.2s, v<neon_right4>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right4>.s[2]
    smlal2 v<neon_sum0>.2d, v13.4s, v<neon_right4>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right5>.s[0]
    smlal v<neon_sum0>.2d, v13.2s, v<neon_right5>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right5>.s[2]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<common_chunk>, v6.d[1]
    add x<even_word>, x<even_word>, x<common_chunk>
    umov x<odd_word>, v<neon_sum0>.d[1]
    and x<digit>, x<low_chunk2>, #0x3fffffff
    add x<scale>, x<digit>, x<digit>, lsl #4
    add x<even_word>, x<even_word>, x<scale>, lsl #4
    lsr x<digit>, x<low_chunk2>, #30
    add x<scale>, x<digit>, x<digit>, lsl #4
    add x<odd_word>, x<odd_word>, x<scale>, lsl #4
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<chunk>, x<even_word>, #0x3fffffff
    bfi x<chunk>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    orr x<product1>, x<product1>, x<chunk>, lsl #56
    lsr x<product2>, x<chunk>, #8
    smull2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right1>.s[2]
    smlal v<neon_sum0>.2d, v17.2s, v<neon_right1>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right2>.s[0]
    smlal2 v<neon_sum0>.2d, v16.4s, v<neon_right2>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right2>.s[2]
    smlal v<neon_sum0>.2d, v16.2s, v<neon_right2>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right3>.s[0]
    smlal2 v<neon_sum0>.2d, v15.4s, v<neon_right3>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right3>.s[2]
    smlal v<neon_sum0>.2d, v15.2s, v<neon_right3>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right4>.s[0]
    smlal2 v<neon_sum0>.2d, v14.4s, v<neon_right4>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right4>.s[2]
    smlal v<neon_sum0>.2d, v14.2s, v<neon_right4>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right5>.s[0]
    smlal2 v<neon_sum0>.2d, v13.4s, v<neon_right5>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right5>.s[2]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<common_chunk>, v7.d[0]
    add x<even_word>, x<even_word>, x<common_chunk>
    umov x<odd_word>, v<neon_sum0>.d[1]
    and x<digit>, x<low_chunk3>, #0x3fffffff
    add x<scale>, x<digit>, x<digit>, lsl #4
    add x<even_word>, x<even_word>, x<scale>, lsl #4
    lsr x<digit>, x<low_chunk3>, #30
    add x<scale>, x<digit>, x<digit>, lsl #4
    add x<odd_word>, x<odd_word>, x<scale>, lsl #4
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<chunk>, x<even_word>, #0x3fffffff
    bfi x<chunk>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    orr x<product2>, x<product2>, x<chunk>, lsl #52
    lsr x<product3>, x<chunk>, #12
    smull2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right2>.s[0]
    smlal v<neon_sum0>.2d, v17.2s, v<neon_right2>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right2>.s[2]
    smlal2 v<neon_sum0>.2d, v16.4s, v<neon_right2>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right3>.s[0]
    smlal v<neon_sum0>.2d, v16.2s, v<neon_right3>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right3>.s[2]
    smlal2 v<neon_sum0>.2d, v15.4s, v<neon_right3>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right4>.s[0]
    smlal v<neon_sum0>.2d, v15.2s, v<neon_right4>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right4>.s[2]
    smlal2 v<neon_sum0>.2d, v14.4s, v<neon_right4>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right5>.s[0]
    smlal v<neon_sum0>.2d, v14.2s, v<neon_right5>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right5>.s[2]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<common_chunk>, v7.d[1]
    add x<even_word>, x<even_word>, x<common_chunk>
    umov x<odd_word>, v<neon_sum0>.d[1]
    and x<digit>, x<low_chunk4>, #0x3fffffff
    add x<scale>, x<digit>, x<digit>, lsl #4
    add x<even_word>, x<even_word>, x<scale>, lsl #4
    lsr x<digit>, x<low_chunk4>, #30
    add x<scale>, x<digit>, x<digit>, lsl #4
    add x<odd_word>, x<odd_word>, x<scale>, lsl #4
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<chunk>, x<even_word>, #0x3fffffff
    bfi x<chunk>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    orr x<product3>, x<product3>, x<chunk>, lsl #48
    lsr x<product4>, x<chunk>, #16
    smull2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right2>.s[2]
    smlal v<neon_sum0>.2d, v17.2s, v<neon_right2>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right3>.s[0]
    smlal2 v<neon_sum0>.2d, v16.4s, v<neon_right3>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right3>.s[2]
    smlal v<neon_sum0>.2d, v16.2s, v<neon_right3>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right4>.s[0]
    smlal2 v<neon_sum0>.2d, v15.4s, v<neon_right4>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right4>.s[2]
    smlal v<neon_sum0>.2d, v15.2s, v<neon_right4>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right5>.s[0]
    smlal2 v<neon_sum0>.2d, v14.4s, v<neon_right5>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right5>.s[2]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<common_chunk>, v8.d[0]
    add x<even_word>, x<even_word>, x<common_chunk>
    umov x<odd_word>, v<neon_sum0>.d[1]
    and x<digit>, x<low_chunk5>, #0x3fffffff
    add x<scale>, x<digit>, x<digit>, lsl #4
    add x<even_word>, x<even_word>, x<scale>, lsl #4
    lsr x<digit>, x<low_chunk5>, #30
    add x<scale>, x<digit>, x<digit>, lsl #4
    add x<odd_word>, x<odd_word>, x<scale>, lsl #4
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<chunk>, x<even_word>, #0x3fffffff
    bfi x<chunk>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    orr x<product4>, x<product4>, x<chunk>, lsl #44
    lsr x<product5>, x<chunk>, #20
    smull2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right3>.s[0]
    smlal v<neon_sum0>.2d, v17.2s, v<neon_right3>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right3>.s[2]
    smlal2 v<neon_sum0>.2d, v16.4s, v<neon_right3>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right4>.s[0]
    smlal v<neon_sum0>.2d, v16.2s, v<neon_right4>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right4>.s[2]
    smlal2 v<neon_sum0>.2d, v15.4s, v<neon_right4>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right5>.s[0]
    smlal v<neon_sum0>.2d, v15.2s, v<neon_right5>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right5>.s[2]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<common_chunk>, v8.d[1]
    add x<even_word>, x<even_word>, x<common_chunk>
    umov x<odd_word>, v<neon_sum0>.d[1]
    and x<digit>, x<low_chunk6>, #0x3fffffff
    add x<scale>, x<digit>, x<digit>, lsl #4
    add x<even_word>, x<even_word>, x<scale>, lsl #4
    lsr x<digit>, x<low_chunk6>, #30
    add x<scale>, x<digit>, x<digit>, lsl #4
    add x<odd_word>, x<odd_word>, x<scale>, lsl #4
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<chunk>, x<even_word>, #0x3fffffff
    bfi x<chunk>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    orr x<product5>, x<product5>, x<chunk>, lsl #40
    lsr x<product6>, x<chunk>, #24
    smull2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right3>.s[2]
    smlal v<neon_sum0>.2d, v17.2s, v<neon_right3>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right4>.s[0]
    smlal2 v<neon_sum0>.2d, v16.4s, v<neon_right4>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right4>.s[2]
    smlal v<neon_sum0>.2d, v16.2s, v<neon_right4>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right5>.s[0]
    smlal2 v<neon_sum0>.2d, v15.4s, v<neon_right5>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right5>.s[2]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<common_chunk>, v9.d[0]
    add x<even_word>, x<even_word>, x<common_chunk>
    umov x<odd_word>, v<neon_sum0>.d[1]
    and x<digit>, x<low_chunk7>, #0x3fffffff
    add x<scale>, x<digit>, x<digit>, lsl #4
    add x<even_word>, x<even_word>, x<scale>, lsl #4
    lsr x<digit>, x<low_chunk7>, #30
    add x<scale>, x<digit>, x<digit>, lsl #4
    add x<odd_word>, x<odd_word>, x<scale>, lsl #4
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<chunk>, x<even_word>, #0x3fffffff
    bfi x<chunk>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    orr x<product6>, x<product6>, x<chunk>, lsl #36
    lsr x<product7>, x<chunk>, #28
    smull2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right4>.s[0]
    smlal v<neon_sum0>.2d, v17.2s, v<neon_right4>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right4>.s[2]
    smlal2 v<neon_sum0>.2d, v16.4s, v<neon_right4>.s[3]
    smlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right5>.s[0]
    smlal v<neon_sum0>.2d, v16.2s, v<neon_right5>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right5>.s[2]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<common_chunk>, v9.d[1]
    add x<even_word>, x<even_word>, x<common_chunk>
    umov x<odd_word>, v<neon_sum0>.d[1]
    and x<digit>, x<low_chunk8>, #0x3fffffff
    add x<scale>, x<digit>, x<digit>, lsl #4
    add x<even_word>, x<even_word>, x<scale>, lsl #4
    lsr x<digit>, x<low_chunk8>, #30
    add x<scale>, x<digit>, x<digit>, lsl #4
    add x<odd_word>, x<odd_word>, x<scale>, lsl #4
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<chunk>, x<even_word>, #0x3fffffff
    bfi x<chunk>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    orr x<product7>, x<product7>, x<chunk>, lsl #32
    lsr x<product8>, x<chunk>, #32
    smull2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right4>.s[2]
    smlal v<neon_sum0>.2d, v17.2s, v<neon_right4>.s[3]
    smlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right5>.s[0]
    smlal2 v<neon_sum0>.2d, v16.4s, v<neon_right5>.s[1]
    smlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right5>.s[2]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<common_chunk>, v10.d[0]
    add x<even_word>, x<even_word>, x<common_chunk>
    umov x<odd_word>, v<neon_sum0>.d[1]
    and x<digit>, x<low_chunk9>, #0x3fffffff
    add x<scale>, x<digit>, x<digit>, lsl #4
    add x<even_word>, x<even_word>, x<scale>, lsl #4
    lsr x<digit>, x<low_chunk9>, #30
    add x<scale>, x<digit>, x<digit>, lsl #4
    add x<odd_word>, x<odd_word>, x<scale>, lsl #4
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<chunk>, x<even_word>, #0x3fffffff
    bfi x<chunk>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    orr x<product8>, x<product8>, x<chunk>, lsl #28
    lsr x<product9>, x<chunk>, #36
    smull2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right5>.s[0]
    smlal v<neon_sum0>.2d, v17.2s, v<neon_right5>.s[1]
    smlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right5>.s[2]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<common_chunk>, v10.d[1]
    add x<even_word>, x<even_word>, x<common_chunk>
    umov x<odd_word>, v<neon_sum0>.d[1]
    and x<digit>, x<low_chunk10>, #0x3fffffff
    add x<scale>, x<digit>, x<digit>, lsl #4
    add x<even_word>, x<even_word>, x<scale>, lsl #4
    lsr x<digit>, x<low_chunk10>, #30
    add x<scale>, x<digit>, x<digit>, lsl #4
    add x<odd_word>, x<odd_word>, x<scale>, lsl #4
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, asr #30
    and x<chunk>, x<even_word>, #0x3fffffff
    bfi x<chunk>, x<odd_word>, #30, #30
    sbfx x<carry>, x<odd_word>, #30, #34
    orr x<product9>, x<product9>, x<chunk>, lsl #24
    lsr x<product10>, x<chunk>, #40
    smull2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right5>.s[2]
    umov x<even_word>, v<neon_sum0>.d[0]
    umov x<common_chunk>, v11.d[0]
    add x<even_word>, x<even_word>, x<common_chunk>
    add x<even_word>, x<even_word>, x<carry>
    orr x<product10>, x<product10>, x<even_word>, lsl #20
    and x<r>, x<product0>, #0xfffffffffff
    add x<r>, x<r>, x<r>, lsl #4
    lsl x<injection>, x<r>, #44
    lsr x<top>, x<r>, #20
    extr x<residue0>, x<product1>, x<product0>, #44
    adds x<residue0>, x<residue0>, #1
    extr x<residue1>, x<product2>, x<product1>, #44
    adcs x<residue1>, x<residue1>, xzr
    extr x<residue2>, x<product3>, x<product2>, #44
    adcs x<residue2>, x<residue2>, xzr
    extr x<residue3>, x<product4>, x<product3>, #44
    adcs x<residue3>, x<residue3>, xzr
    extr x<residue4>, x<product5>, x<product4>, #44
    adcs x<residue4>, x<residue4>, xzr
    extr x<residue5>, x<product6>, x<product5>, #44
    adcs x<residue5>, x<residue5>, xzr
    extr x<residue6>, x<product7>, x<product6>, #44
    adcs x<residue6>, x<residue6>, xzr
    extr x<residue7>, x<product8>, x<product7>, #44
    adcs x<residue7>, x<residue7>, xzr
    extr x<residue8>, x<product9>, x<product8>, #44
    adcs x<residue8>, x<residue8>, xzr
    extr x<residue9>, x<product10>, x<product9>, #44
    adcs x<residue9>, x<residue9>, x<injection>
    adc x<residue10>, x<top>, xzr
    mov x<k>, #0x11000000

    // If S >= 285212672*2^640, subtract 285212672*2^640. Otherwise restore X = S-1.
    cmp x<residue10>, x<k>
    csel x<top_correction>, x<k>, xzr, cs
    sbcs x<residue0>, x<residue0>, xzr
    sbcs x<residue1>, x<residue1>, xzr
    sbcs x<residue2>, x<residue2>, xzr
    sbcs x<residue3>, x<residue3>, xzr
    sbcs x<residue4>, x<residue4>, xzr
    sbcs x<residue5>, x<residue5>, xzr
    sbcs x<residue6>, x<residue6>, xzr
    sbcs x<residue7>, x<residue7>, xzr
    sbcs x<residue8>, x<residue8>, xzr
    sbcs x<residue9>, x<residue9>, xzr
    sbc x<residue10>, x<residue10>, xzr
    sub x<residue10>, x<residue10>, x<top_correction>
    stp x<residue0>, x<residue1>, [x0, #88] // @slothy:writes=[field_buffers]
    stp x<residue2>, x<residue3>, [x0, #104] // @slothy:writes=[field_buffers]
    stp x<residue4>, x<residue5>, [x0, #120] // @slothy:writes=[field_buffers]
    stp x<residue6>, x<residue7>, [x0, #136] // @slothy:writes=[field_buffers]
    stp x<residue8>, x<residue9>, [x0, #152] // @slothy:writes=[field_buffers]
    str x<residue10>, [x0, #168] // @slothy:writes=[field_buffers]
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
