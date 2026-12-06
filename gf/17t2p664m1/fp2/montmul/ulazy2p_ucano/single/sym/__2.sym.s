// @id: gf_fp2_17t2p664m1_xp2a1_montmul_ulazy2p_ucano__2
// @tags: fp2, montgomery, ulazy2p-ucano, fold664, fmov-pack
// @parent: gf_fp2_17t2p664m1_xp2a1_montmul_ulazy2p_ucano__1
// @note: Fold each wide product at bit 664 and apply one inverse power of two to each sum.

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
    movi v<digit_mask>.16b, #255
    ushr v<digit_mask>.4s, v<digit_mask>.4s, #4
    ldr q<block>, [x1, #88] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<left0>.16b, v<digits>.16b, v<digit_mask>.16b
    ldr q<block>, [x1, #102] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<left1>.16b, v<digits>.16b, v<digit_mask>.16b
    ldr q<block>, [x1, #116] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<left2>.16b, v<digits>.16b, v<digit_mask>.16b
    ldr q<block>, [x1, #130] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<left3>.16b, v<digits>.16b, v<digit_mask>.16b
    ldr q<block>, [x1, #144] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<left4>.16b, v<digits>.16b, v<digit_mask>.16b
    ldr q<block>, [x1, #158] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<left5>.16b, v<digits>.16b, v<digit_mask>.16b
    movi v<digit_mask>.16b, #255
    ushr v<digit_mask>.4s, v<digit_mask>.4s, #4
    mov x<bias_digit>, #0x1ffffffe
    ldr q<block>, [x2, #0] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<right0>.16b, v<digits>.16b, v<digit_mask>.16b
    ldr q<block>, [x2, #88] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<other>.16b, v<digits>.16b, v<digit_mask>.16b
    dup v<lift>.4s, w<bias_digit>
    sub x<first_bias>, x<bias_digit>, #1
    orr x<first_bias>, x<first_bias>, x<bias_digit>, lsl #32
    ins v<lift>.d[0], x<first_bias>
    sub v<right0>.4s, v<right0>.4s, v<other>.4s
    add v<right0>.4s, v<right0>.4s, v<lift>.4s
    ldr q<block>, [x2, #14] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<right1>.16b, v<digits>.16b, v<digit_mask>.16b
    ldr q<block>, [x2, #102] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<other>.16b, v<digits>.16b, v<digit_mask>.16b
    dup v<lift>.4s, w<bias_digit>
    sub v<right1>.4s, v<right1>.4s, v<other>.4s
    add v<right1>.4s, v<right1>.4s, v<lift>.4s
    ldr q<block>, [x2, #28] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<right2>.16b, v<digits>.16b, v<digit_mask>.16b
    ldr q<block>, [x2, #116] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<other>.16b, v<digits>.16b, v<digit_mask>.16b
    dup v<lift>.4s, w<bias_digit>
    sub v<right2>.4s, v<right2>.4s, v<other>.4s
    add v<right2>.4s, v<right2>.4s, v<lift>.4s
    ldr q<block>, [x2, #42] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<right3>.16b, v<digits>.16b, v<digit_mask>.16b
    ldr q<block>, [x2, #130] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<other>.16b, v<digits>.16b, v<digit_mask>.16b
    dup v<lift>.4s, w<bias_digit>
    sub v<right3>.4s, v<right3>.4s, v<other>.4s
    add v<right3>.4s, v<right3>.4s, v<lift>.4s
    ldr q<block>, [x2, #56] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<right4>.16b, v<digits>.16b, v<digit_mask>.16b
    ldr q<block>, [x2, #144] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<other>.16b, v<digits>.16b, v<digit_mask>.16b
    dup v<lift>.4s, w<bias_digit>
    sub v<right4>.4s, v<right4>.4s, v<other>.4s
    add v<right4>.4s, v<right4>.4s, v<lift>.4s
    ldr q<block>, [x2, #70] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<right5>.16b, v<digits>.16b, v<digit_mask>.16b
    ldr q<block>, [x2, #158] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<other>.16b, v<digits>.16b, v<digit_mask>.16b
    dup v<lift>.4s, w<bias_digit>
    mov x<last_bias>, #0x3300000
    sub x<last_bias>, x<last_bias>, #2
    orr x<last_bias>, x<bias_digit>, x<last_bias>, lsl #32
    ins v<lift>.d[1], x<last_bias>
    sub v<right5>.4s, v<right5>.4s, v<other>.4s
    add v<right5>.4s, v<right5>.4s, v<lift>.4s
    mov x<carry>, #0
    movi v<odd_sum1>.16b, #0
    umull v<even_sum>.2d, v<left0>.2s, v<right0>.s[0]
    umull v<odd_sum0>.2d, v<left0>.2s, v<right0>.s[1]
    ext v<joined>.16b, v<odd_sum1>.16b, v<odd_sum0>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product0>, x<product0>, x<chunk>, lsl #56
    lsr x<product1>, x<chunk>, #8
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product1>, x<product1>, x<chunk>, lsl #48
    lsr x<product2>, x<chunk>, #16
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product2>, x<product2>, x<chunk>, lsl #40
    lsr x<product3>, x<chunk>, #24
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product3>, x<product3>, x<chunk>, lsl #32
    lsr x<product4>, x<chunk>, #32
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product4>, x<product4>, x<chunk>, lsl #24
    lsr x<product5>, x<chunk>, #40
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product5>, x<product5>, x<chunk>, lsl #16
    lsr x<product6>, x<chunk>, #48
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product6>, x<product6>, x<chunk>, lsl #8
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    mov x<product7>, x<chunk>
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product7>, x<product7>, x<chunk>, lsl #56
    lsr x<product8>, x<chunk>, #8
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product8>, x<product8>, x<chunk>, lsl #48
    lsr x<product9>, x<chunk>, #16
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product9>, x<product9>, x<chunk>, lsl #40
    lsr x<product10>, x<chunk>, #24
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product10>, x<product10>, x<chunk>, lsl #32
    lsr x<product11>, x<chunk>, #32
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product11>, x<product11>, x<chunk>, lsl #24
    lsr x<product12>, x<chunk>, #40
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product12>, x<product12>, x<chunk>, lsl #16
    lsr x<product13>, x<chunk>, #48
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product13>, x<product13>, x<chunk>, lsl #8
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    mov x<product14>, x<chunk>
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product14>, x<product14>, x<chunk>, lsl #56
    lsr x<product15>, x<chunk>, #8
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product15>, x<product15>, x<chunk>, lsl #48
    lsr x<product16>, x<chunk>, #16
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product16>, x<product16>, x<chunk>, lsl #40
    lsr x<product17>, x<chunk>, #24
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product17>, x<product17>, x<chunk>, lsl #32
    lsr x<product18>, x<chunk>, #32
    umull2 v<even_sum>.2d, v<left5>.4s, v<right5>.s[0]
    umull2 v<odd_sum1>.2d, v<left5>.4s, v<right5>.s[1]
    umlal v<even_sum>.2d, v<left5>.2s, v<right5>.s[2]
    umlal v<odd_sum1>.2d, v<left5>.2s, v<right5>.s[3]
    ext v<joined>.16b, v<odd_sum0>.16b, v<odd_sum1>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product18>, x<product18>, x<chunk>, lsl #24
    lsr x<product19>, x<chunk>, #40
    umull2 v<even_sum>.2d, v<left5>.4s, v<right5>.s[2]
    umull2 v<odd_sum0>.2d, v<left5>.4s, v<right5>.s[3]
    ext v<joined>.16b, v<odd_sum1>.16b, v<odd_sum0>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product19>, x<product19>, x<chunk>, lsl #16
    lsr x<product20>, x<chunk>, #48
    umov x<even_word>, v<odd_sum0>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    orr x<product20>, x<product20>, x<even_word>, lsl #8
    and x<low_top>, x<product10>, #0xffffff
    extr x<fragment>, x<product11>, x<product10>, #24
    adds x<fold0>, x<product0>, x<fragment>
    extr x<fragment>, x<product12>, x<product11>, #24
    adcs x<fold1>, x<product1>, x<fragment>
    extr x<fragment>, x<product13>, x<product12>, #24
    adcs x<fold2>, x<product2>, x<fragment>
    extr x<fragment>, x<product14>, x<product13>, #24
    adcs x<fold3>, x<product3>, x<fragment>
    extr x<fragment>, x<product15>, x<product14>, #24
    adcs x<fold4>, x<product4>, x<fragment>
    extr x<fragment>, x<product16>, x<product15>, #24
    adcs x<fold5>, x<product5>, x<fragment>
    extr x<fragment>, x<product17>, x<product16>, #24
    adcs x<fold6>, x<product6>, x<fragment>
    extr x<fragment>, x<product18>, x<product17>, #24
    adcs x<fold7>, x<product7>, x<fragment>
    extr x<fragment>, x<product19>, x<product18>, #24
    adcs x<fold8>, x<product8>, x<fragment>
    extr x<fragment>, x<product20>, x<product19>, #24
    adcs x<fold9>, x<product9>, x<fragment>
    lsr x<fragment>, x<product20>, #24
    adc x<fold10>, x<low_top>, x<fragment>
    lsl x<fragment>, x<product0>, #4
    adds x<fold0>, x<fold0>, x<fragment>
    extr x<fragment>, x<product1>, x<product0>, #60
    adcs x<fold1>, x<fold1>, x<fragment>
    extr x<fragment>, x<product2>, x<product1>, #60
    adcs x<fold2>, x<fold2>, x<fragment>
    extr x<fragment>, x<product3>, x<product2>, #60
    adcs x<fold3>, x<fold3>, x<fragment>
    extr x<fragment>, x<product4>, x<product3>, #60
    adcs x<fold4>, x<fold4>, x<fragment>
    extr x<fragment>, x<product5>, x<product4>, #60
    adcs x<fold5>, x<fold5>, x<fragment>
    extr x<fragment>, x<product6>, x<product5>, #60
    adcs x<fold6>, x<fold6>, x<fragment>
    extr x<fragment>, x<product7>, x<product6>, #60
    adcs x<fold7>, x<fold7>, x<fragment>
    extr x<fragment>, x<product8>, x<product7>, #60
    adcs x<fold8>, x<fold8>, x<fragment>
    extr x<fragment>, x<product9>, x<product8>, #60
    adcs x<fold9>, x<fold9>, x<fragment>
    extr x<fragment>, x<low_top>, x<product9>, #60
    adc x<fold10>, x<fold10>, x<fragment>
    fmov d0, x<fold0>
    ins v0.d[1], x<fold1>
    fmov d1, x<fold2>
    ins v1.d[1], x<fold3>
    fmov d2, x<fold4>
    ins v2.d[1], x<fold5>
    fmov d3, x<fold6>
    ins v3.d[1], x<fold7>
    fmov d4, x<fold8>
    ins v4.d[1], x<fold9>
    dup v5.2d, x<fold10>
slothy_zone0_end:

slothy_zone1_begin:
    movi v<digit_mask>.16b, #255
    ushr v<digit_mask>.4s, v<digit_mask>.4s, #4
    mov x<bias_digit>, #0x1ffffffe
    ldr q<block>, [x1, #0] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<left0>.16b, v<digits>.16b, v<digit_mask>.16b
    ldr q<block>, [x1, #88] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<other>.16b, v<digits>.16b, v<digit_mask>.16b
    dup v<lift>.4s, w<bias_digit>
    sub x<first_bias>, x<bias_digit>, #1
    orr x<first_bias>, x<first_bias>, x<bias_digit>, lsl #32
    ins v<lift>.d[0], x<first_bias>
    sub v<left0>.4s, v<left0>.4s, v<other>.4s
    add v<left0>.4s, v<left0>.4s, v<lift>.4s
    ldr q<block>, [x1, #14] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<left1>.16b, v<digits>.16b, v<digit_mask>.16b
    ldr q<block>, [x1, #102] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<other>.16b, v<digits>.16b, v<digit_mask>.16b
    dup v<lift>.4s, w<bias_digit>
    sub v<left1>.4s, v<left1>.4s, v<other>.4s
    add v<left1>.4s, v<left1>.4s, v<lift>.4s
    ldr q<block>, [x1, #28] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<left2>.16b, v<digits>.16b, v<digit_mask>.16b
    ldr q<block>, [x1, #116] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<other>.16b, v<digits>.16b, v<digit_mask>.16b
    dup v<lift>.4s, w<bias_digit>
    sub v<left2>.4s, v<left2>.4s, v<other>.4s
    add v<left2>.4s, v<left2>.4s, v<lift>.4s
    ldr q<block>, [x1, #42] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<left3>.16b, v<digits>.16b, v<digit_mask>.16b
    ldr q<block>, [x1, #130] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<other>.16b, v<digits>.16b, v<digit_mask>.16b
    dup v<lift>.4s, w<bias_digit>
    sub v<left3>.4s, v<left3>.4s, v<other>.4s
    add v<left3>.4s, v<left3>.4s, v<lift>.4s
    ldr q<block>, [x1, #56] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<left4>.16b, v<digits>.16b, v<digit_mask>.16b
    ldr q<block>, [x1, #144] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<other>.16b, v<digits>.16b, v<digit_mask>.16b
    dup v<lift>.4s, w<bias_digit>
    sub v<left4>.4s, v<left4>.4s, v<other>.4s
    add v<left4>.4s, v<left4>.4s, v<lift>.4s
    ldr q<block>, [x1, #70] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<left5>.16b, v<digits>.16b, v<digit_mask>.16b
    ldr q<block>, [x1, #158] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<other>.16b, v<digits>.16b, v<digit_mask>.16b
    dup v<lift>.4s, w<bias_digit>
    mov x<last_bias>, #0x3300000
    sub x<last_bias>, x<last_bias>, #2
    orr x<last_bias>, x<bias_digit>, x<last_bias>, lsl #32
    ins v<lift>.d[1], x<last_bias>
    sub v<left5>.4s, v<left5>.4s, v<other>.4s
    add v<left5>.4s, v<left5>.4s, v<lift>.4s
    movi v<digit_mask>.16b, #255
    ushr v<digit_mask>.4s, v<digit_mask>.4s, #4
    ldr q<block>, [x2, #0] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<right0>.16b, v<digits>.16b, v<digit_mask>.16b
    ldr q<block>, [x2, #14] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<right1>.16b, v<digits>.16b, v<digit_mask>.16b
    ldr q<block>, [x2, #28] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<right2>.16b, v<digits>.16b, v<digit_mask>.16b
    ldr q<block>, [x2, #42] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<right3>.16b, v<digits>.16b, v<digit_mask>.16b
    ldr q<block>, [x2, #56] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<right4>.16b, v<digits>.16b, v<digit_mask>.16b
    ldr q<block>, [x2, #70] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<right5>.16b, v<digits>.16b, v<digit_mask>.16b
    mov x<carry>, #0
    movi v<odd_sum1>.16b, #0
    umull v<even_sum>.2d, v<left0>.2s, v<right0>.s[0]
    umull v<odd_sum0>.2d, v<left0>.2s, v<right0>.s[1]
    ext v<joined>.16b, v<odd_sum1>.16b, v<odd_sum0>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product0>, x<product0>, x<chunk>, lsl #56
    lsr x<product1>, x<chunk>, #8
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product1>, x<product1>, x<chunk>, lsl #48
    lsr x<product2>, x<chunk>, #16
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product2>, x<product2>, x<chunk>, lsl #40
    lsr x<product3>, x<chunk>, #24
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product3>, x<product3>, x<chunk>, lsl #32
    lsr x<product4>, x<chunk>, #32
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product4>, x<product4>, x<chunk>, lsl #24
    lsr x<product5>, x<chunk>, #40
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product5>, x<product5>, x<chunk>, lsl #16
    lsr x<product6>, x<chunk>, #48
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product6>, x<product6>, x<chunk>, lsl #8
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    mov x<product7>, x<chunk>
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product7>, x<product7>, x<chunk>, lsl #56
    lsr x<product8>, x<chunk>, #8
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product8>, x<product8>, x<chunk>, lsl #48
    lsr x<product9>, x<chunk>, #16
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product9>, x<product9>, x<chunk>, lsl #40
    lsr x<product10>, x<chunk>, #24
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product10>, x<product10>, x<chunk>, lsl #32
    lsr x<product11>, x<chunk>, #32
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product11>, x<product11>, x<chunk>, lsl #24
    lsr x<product12>, x<chunk>, #40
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product12>, x<product12>, x<chunk>, lsl #16
    lsr x<product13>, x<chunk>, #48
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product13>, x<product13>, x<chunk>, lsl #8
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    mov x<product14>, x<chunk>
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product14>, x<product14>, x<chunk>, lsl #56
    lsr x<product15>, x<chunk>, #8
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product15>, x<product15>, x<chunk>, lsl #48
    lsr x<product16>, x<chunk>, #16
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product16>, x<product16>, x<chunk>, lsl #40
    lsr x<product17>, x<chunk>, #24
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product17>, x<product17>, x<chunk>, lsl #32
    lsr x<product18>, x<chunk>, #32
    umull2 v<even_sum>.2d, v<left5>.4s, v<right5>.s[0]
    umull2 v<odd_sum1>.2d, v<left5>.4s, v<right5>.s[1]
    umlal v<even_sum>.2d, v<left5>.2s, v<right5>.s[2]
    umlal v<odd_sum1>.2d, v<left5>.2s, v<right5>.s[3]
    ext v<joined>.16b, v<odd_sum0>.16b, v<odd_sum1>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product18>, x<product18>, x<chunk>, lsl #24
    lsr x<product19>, x<chunk>, #40
    umull2 v<even_sum>.2d, v<left5>.4s, v<right5>.s[2]
    umull2 v<odd_sum0>.2d, v<left5>.4s, v<right5>.s[3]
    ext v<joined>.16b, v<odd_sum1>.16b, v<odd_sum0>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product19>, x<product19>, x<chunk>, lsl #16
    lsr x<product20>, x<chunk>, #48
    umov x<even_word>, v<odd_sum0>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    orr x<product20>, x<product20>, x<even_word>, lsl #8
    and x<low_top>, x<product10>, #0xffffff
    extr x<fragment>, x<product11>, x<product10>, #24
    adds x<fold0>, x<product0>, x<fragment>
    extr x<fragment>, x<product12>, x<product11>, #24
    adcs x<fold1>, x<product1>, x<fragment>
    extr x<fragment>, x<product13>, x<product12>, #24
    adcs x<fold2>, x<product2>, x<fragment>
    extr x<fragment>, x<product14>, x<product13>, #24
    adcs x<fold3>, x<product3>, x<fragment>
    extr x<fragment>, x<product15>, x<product14>, #24
    adcs x<fold4>, x<product4>, x<fragment>
    extr x<fragment>, x<product16>, x<product15>, #24
    adcs x<fold5>, x<product5>, x<fragment>
    extr x<fragment>, x<product17>, x<product16>, #24
    adcs x<fold6>, x<product6>, x<fragment>
    extr x<fragment>, x<product18>, x<product17>, #24
    adcs x<fold7>, x<product7>, x<fragment>
    extr x<fragment>, x<product19>, x<product18>, #24
    adcs x<fold8>, x<product8>, x<fragment>
    extr x<fragment>, x<product20>, x<product19>, #24
    adcs x<fold9>, x<product9>, x<fragment>
    lsr x<fragment>, x<product20>, #24
    adc x<fold10>, x<low_top>, x<fragment>
    lsl x<fragment>, x<product0>, #4
    adds x<fold0>, x<fold0>, x<fragment>
    extr x<fragment>, x<product1>, x<product0>, #60
    adcs x<fold1>, x<fold1>, x<fragment>
    extr x<fragment>, x<product2>, x<product1>, #60
    adcs x<fold2>, x<fold2>, x<fragment>
    extr x<fragment>, x<product3>, x<product2>, #60
    adcs x<fold3>, x<fold3>, x<fragment>
    extr x<fragment>, x<product4>, x<product3>, #60
    adcs x<fold4>, x<fold4>, x<fragment>
    extr x<fragment>, x<product5>, x<product4>, #60
    adcs x<fold5>, x<fold5>, x<fragment>
    extr x<fragment>, x<product6>, x<product5>, #60
    adcs x<fold6>, x<fold6>, x<fragment>
    extr x<fragment>, x<product7>, x<product6>, #60
    adcs x<fold7>, x<fold7>, x<fragment>
    extr x<fragment>, x<product8>, x<product7>, #60
    adcs x<fold8>, x<fold8>, x<fragment>
    extr x<fragment>, x<product9>, x<product8>, #60
    adcs x<fold9>, x<fold9>, x<fragment>
    extr x<fragment>, x<low_top>, x<product9>, #60
    adc x<fold10>, x<fold10>, x<fragment>
    umov x<cached0>, v0.d[0]
    adds x<fold0>, x<cached0>, x<fold0>
    umov x<cached0>, v0.d[1]
    adcs x<fold1>, x<cached0>, x<fold1>
    umov x<cached0>, v1.d[0]
    adcs x<fold2>, x<cached0>, x<fold2>
    umov x<cached0>, v1.d[1]
    adcs x<fold3>, x<cached0>, x<fold3>
    umov x<cached0>, v2.d[0]
    adcs x<fold4>, x<cached0>, x<fold4>
    umov x<cached0>, v2.d[1]
    adcs x<fold5>, x<cached0>, x<fold5>
    umov x<cached0>, v3.d[0]
    adcs x<fold6>, x<cached0>, x<fold6>
    umov x<cached0>, v3.d[1]
    adcs x<fold7>, x<cached0>, x<fold7>
    umov x<cached0>, v4.d[0]
    adcs x<fold8>, x<cached0>, x<fold8>
    umov x<cached0>, v4.d[1]
    adcs x<fold9>, x<cached0>, x<fold9>
    umov x<cached0>, v5.d[0]
    adc x<fold10>, x<cached0>, x<fold10>
    and x<r>, x<fold0>, #0xffffffffff
    add x<r>, x<r>, x<r>, lsl #4
    lsl x<injection>, x<r>, #48
    lsr x<top>, x<r>, #16
    extr x<residue0>, x<fold1>, x<fold0>, #40
    adds x<residue0>, x<residue0>, #1
    extr x<residue1>, x<fold2>, x<fold1>, #40
    adcs x<residue1>, x<residue1>, xzr
    extr x<residue2>, x<fold3>, x<fold2>, #40
    adcs x<residue2>, x<residue2>, xzr
    extr x<residue3>, x<fold4>, x<fold3>, #40
    adcs x<residue3>, x<residue3>, xzr
    extr x<residue4>, x<fold5>, x<fold4>, #40
    adcs x<residue4>, x<residue4>, xzr
    extr x<residue5>, x<fold6>, x<fold5>, #40
    adcs x<residue5>, x<residue5>, xzr
    extr x<residue6>, x<fold7>, x<fold6>, #40
    adcs x<residue6>, x<residue6>, xzr
    extr x<residue7>, x<fold8>, x<fold7>, #40
    adcs x<residue7>, x<residue7>, xzr
    extr x<residue8>, x<fold9>, x<fold8>, #40
    adcs x<residue8>, x<residue8>, xzr
    extr x<residue9>, x<fold10>, x<fold9>, #40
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
    fmov d6, x<residue0>
    ins v6.d[1], x<residue1>
    fmov d7, x<residue2>
    ins v7.d[1], x<residue3>
    fmov d8, x<residue4>
    ins v8.d[1], x<residue5>
    fmov d9, x<residue6>
    ins v9.d[1], x<residue7>
    fmov d10, x<residue8>
    ins v10.d[1], x<residue9>
    dup v11.2d, x<residue10>
slothy_zone1_end:

slothy_zone2_begin:
    movi v<digit_mask>.16b, #255
    ushr v<digit_mask>.4s, v<digit_mask>.4s, #4
    ldr q<block>, [x1, #0] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<left0>.16b, v<digits>.16b, v<digit_mask>.16b
    ldr q<block>, [x1, #88] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<other>.16b, v<digits>.16b, v<digit_mask>.16b
    add v<left0>.4s, v<left0>.4s, v<other>.4s
    ldr q<block>, [x1, #14] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<left1>.16b, v<digits>.16b, v<digit_mask>.16b
    ldr q<block>, [x1, #102] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<other>.16b, v<digits>.16b, v<digit_mask>.16b
    add v<left1>.4s, v<left1>.4s, v<other>.4s
    ldr q<block>, [x1, #28] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<left2>.16b, v<digits>.16b, v<digit_mask>.16b
    ldr q<block>, [x1, #116] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<other>.16b, v<digits>.16b, v<digit_mask>.16b
    add v<left2>.4s, v<left2>.4s, v<other>.4s
    ldr q<block>, [x1, #42] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<left3>.16b, v<digits>.16b, v<digit_mask>.16b
    ldr q<block>, [x1, #130] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<other>.16b, v<digits>.16b, v<digit_mask>.16b
    add v<left3>.4s, v<left3>.4s, v<other>.4s
    ldr q<block>, [x1, #56] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<left4>.16b, v<digits>.16b, v<digit_mask>.16b
    ldr q<block>, [x1, #144] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<other>.16b, v<digits>.16b, v<digit_mask>.16b
    add v<left4>.4s, v<left4>.4s, v<other>.4s
    ldr q<block>, [x1, #70] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<left5>.16b, v<digits>.16b, v<digit_mask>.16b
    ldr q<block>, [x1, #158] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<other>.16b, v<digits>.16b, v<digit_mask>.16b
    add v<left5>.4s, v<left5>.4s, v<other>.4s
    movi v<digit_mask>.16b, #255
    ushr v<digit_mask>.4s, v<digit_mask>.4s, #4
    ldr q<block>, [x2, #88] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<right0>.16b, v<digits>.16b, v<digit_mask>.16b
    ldr q<block>, [x2, #102] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<right1>.16b, v<digits>.16b, v<digit_mask>.16b
    ldr q<block>, [x2, #116] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<right2>.16b, v<digits>.16b, v<digit_mask>.16b
    ldr q<block>, [x2, #130] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<right3>.16b, v<digits>.16b, v<digit_mask>.16b
    ldr q<block>, [x2, #144] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<right4>.16b, v<digits>.16b, v<digit_mask>.16b
    ldr q<block>, [x2, #158] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<block>.16b, v<block>.16b, #7
    zip1 v<pairs>.2d, v<block>.2d, v<upper>.2d
    ushr v<odds>.2d, v<pairs>.2d, #28
    trn1 v<digits>.4s, v<pairs>.4s, v<odds>.4s
    and v<right5>.16b, v<digits>.16b, v<digit_mask>.16b
    mov x<carry>, #0
    movi v<odd_sum1>.16b, #0
    umull v<even_sum>.2d, v<left0>.2s, v<right0>.s[0]
    umull v<odd_sum0>.2d, v<left0>.2s, v<right0>.s[1]
    ext v<joined>.16b, v<odd_sum1>.16b, v<odd_sum0>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product0>, x<product0>, x<chunk>, lsl #56
    lsr x<product1>, x<chunk>, #8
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product1>, x<product1>, x<chunk>, lsl #48
    lsr x<product2>, x<chunk>, #16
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product2>, x<product2>, x<chunk>, lsl #40
    lsr x<product3>, x<chunk>, #24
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product3>, x<product3>, x<chunk>, lsl #32
    lsr x<product4>, x<chunk>, #32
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product4>, x<product4>, x<chunk>, lsl #24
    lsr x<product5>, x<chunk>, #40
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product5>, x<product5>, x<chunk>, lsl #16
    lsr x<product6>, x<chunk>, #48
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product6>, x<product6>, x<chunk>, lsl #8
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    mov x<product7>, x<chunk>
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product7>, x<product7>, x<chunk>, lsl #56
    lsr x<product8>, x<chunk>, #8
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product8>, x<product8>, x<chunk>, lsl #48
    lsr x<product9>, x<chunk>, #16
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product9>, x<product9>, x<chunk>, lsl #40
    lsr x<product10>, x<chunk>, #24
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product10>, x<product10>, x<chunk>, lsl #32
    lsr x<product11>, x<chunk>, #32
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product11>, x<product11>, x<chunk>, lsl #24
    lsr x<product12>, x<chunk>, #40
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product12>, x<product12>, x<chunk>, lsl #16
    lsr x<product13>, x<chunk>, #48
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product13>, x<product13>, x<chunk>, lsl #8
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    mov x<product14>, x<chunk>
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product14>, x<product14>, x<chunk>, lsl #56
    lsr x<product15>, x<chunk>, #8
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product15>, x<product15>, x<chunk>, lsl #48
    lsr x<product16>, x<chunk>, #16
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product16>, x<product16>, x<chunk>, lsl #40
    lsr x<product17>, x<chunk>, #24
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
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product17>, x<product17>, x<chunk>, lsl #32
    lsr x<product18>, x<chunk>, #32
    umull2 v<even_sum>.2d, v<left5>.4s, v<right5>.s[0]
    umull2 v<odd_sum1>.2d, v<left5>.4s, v<right5>.s[1]
    umlal v<even_sum>.2d, v<left5>.2s, v<right5>.s[2]
    umlal v<odd_sum1>.2d, v<left5>.2s, v<right5>.s[3]
    ext v<joined>.16b, v<odd_sum0>.16b, v<odd_sum1>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product18>, x<product18>, x<chunk>, lsl #24
    lsr x<product19>, x<chunk>, #40
    umull2 v<even_sum>.2d, v<left5>.4s, v<right5>.s[2]
    umull2 v<odd_sum0>.2d, v<left5>.4s, v<right5>.s[3]
    ext v<joined>.16b, v<odd_sum1>.16b, v<odd_sum0>.16b, #8
    add v<joined>.2d, v<joined>.2d, v<even_sum>.2d
    umov x<even_word>, v<joined>.d[0]
    umov x<odd_word>, v<joined>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    add x<odd_word>, x<odd_word>, x<even_word>, lsr #28
    and x<chunk>, x<even_word>, #0xfffffff
    bfi x<chunk>, x<odd_word>, #28, #28
    lsr x<carry>, x<odd_word>, #28
    orr x<product19>, x<product19>, x<chunk>, lsl #16
    lsr x<product20>, x<chunk>, #48
    umov x<even_word>, v<odd_sum0>.d[1]
    add x<even_word>, x<even_word>, x<carry>
    orr x<product20>, x<product20>, x<even_word>, lsl #8
    and x<low_top>, x<product10>, #0xffffff
    extr x<fragment>, x<product11>, x<product10>, #24
    adds x<fold0>, x<product0>, x<fragment>
    extr x<fragment>, x<product12>, x<product11>, #24
    adcs x<fold1>, x<product1>, x<fragment>
    extr x<fragment>, x<product13>, x<product12>, #24
    adcs x<fold2>, x<product2>, x<fragment>
    extr x<fragment>, x<product14>, x<product13>, #24
    adcs x<fold3>, x<product3>, x<fragment>
    extr x<fragment>, x<product15>, x<product14>, #24
    adcs x<fold4>, x<product4>, x<fragment>
    extr x<fragment>, x<product16>, x<product15>, #24
    adcs x<fold5>, x<product5>, x<fragment>
    extr x<fragment>, x<product17>, x<product16>, #24
    adcs x<fold6>, x<product6>, x<fragment>
    extr x<fragment>, x<product18>, x<product17>, #24
    adcs x<fold7>, x<product7>, x<fragment>
    extr x<fragment>, x<product19>, x<product18>, #24
    adcs x<fold8>, x<product8>, x<fragment>
    extr x<fragment>, x<product20>, x<product19>, #24
    adcs x<fold9>, x<product9>, x<fragment>
    lsr x<fragment>, x<product20>, #24
    adc x<fold10>, x<low_top>, x<fragment>
    lsl x<fragment>, x<product0>, #4
    adds x<fold0>, x<fold0>, x<fragment>
    extr x<fragment>, x<product1>, x<product0>, #60
    adcs x<fold1>, x<fold1>, x<fragment>
    extr x<fragment>, x<product2>, x<product1>, #60
    adcs x<fold2>, x<fold2>, x<fragment>
    extr x<fragment>, x<product3>, x<product2>, #60
    adcs x<fold3>, x<fold3>, x<fragment>
    extr x<fragment>, x<product4>, x<product3>, #60
    adcs x<fold4>, x<fold4>, x<fragment>
    extr x<fragment>, x<product5>, x<product4>, #60
    adcs x<fold5>, x<fold5>, x<fragment>
    extr x<fragment>, x<product6>, x<product5>, #60
    adcs x<fold6>, x<fold6>, x<fragment>
    extr x<fragment>, x<product7>, x<product6>, #60
    adcs x<fold7>, x<fold7>, x<fragment>
    extr x<fragment>, x<product8>, x<product7>, #60
    adcs x<fold8>, x<fold8>, x<fragment>
    extr x<fragment>, x<product9>, x<product8>, #60
    adcs x<fold9>, x<fold9>, x<fragment>
    extr x<fragment>, x<low_top>, x<product9>, #60
    adc x<fold10>, x<fold10>, x<fragment>
    umov x<cached0>, v0.d[0]
    adds x<fold0>, x<cached0>, x<fold0>
    umov x<cached0>, v0.d[1]
    adcs x<fold1>, x<cached0>, x<fold1>
    umov x<cached0>, v1.d[0]
    adcs x<fold2>, x<cached0>, x<fold2>
    umov x<cached0>, v1.d[1]
    adcs x<fold3>, x<cached0>, x<fold3>
    umov x<cached0>, v2.d[0]
    adcs x<fold4>, x<cached0>, x<fold4>
    umov x<cached0>, v2.d[1]
    adcs x<fold5>, x<cached0>, x<fold5>
    umov x<cached0>, v3.d[0]
    adcs x<fold6>, x<cached0>, x<fold6>
    umov x<cached0>, v3.d[1]
    adcs x<fold7>, x<cached0>, x<fold7>
    umov x<cached0>, v4.d[0]
    adcs x<fold8>, x<cached0>, x<fold8>
    umov x<cached0>, v4.d[1]
    adcs x<fold9>, x<cached0>, x<fold9>
    umov x<cached0>, v5.d[0]
    adc x<fold10>, x<cached0>, x<fold10>
    and x<r>, x<fold0>, #0xffffffffff
    add x<r>, x<r>, x<r>, lsl #4
    lsl x<injection>, x<r>, #48
    lsr x<top>, x<r>, #16
    extr x<residue0>, x<fold1>, x<fold0>, #40
    adds x<residue0>, x<residue0>, #1
    extr x<residue1>, x<fold2>, x<fold1>, #40
    adcs x<residue1>, x<residue1>, xzr
    extr x<residue2>, x<fold3>, x<fold2>, #40
    adcs x<residue2>, x<residue2>, xzr
    extr x<residue3>, x<fold4>, x<fold3>, #40
    adcs x<residue3>, x<residue3>, xzr
    extr x<residue4>, x<fold5>, x<fold4>, #40
    adcs x<residue4>, x<residue4>, xzr
    extr x<residue5>, x<fold6>, x<fold5>, #40
    adcs x<residue5>, x<residue5>, xzr
    extr x<residue6>, x<fold7>, x<fold6>, #40
    adcs x<residue6>, x<residue6>, xzr
    extr x<residue7>, x<fold8>, x<fold7>, #40
    adcs x<residue7>, x<residue7>, xzr
    extr x<residue8>, x<fold9>, x<fold8>, #40
    adcs x<residue8>, x<residue8>, xzr
    extr x<residue9>, x<fold10>, x<fold9>, #40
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
    str q6, [x0, #0] // @slothy:writes=[field_buffers]
    str q7, [x0, #16] // @slothy:writes=[field_buffers]
    str q8, [x0, #32] // @slothy:writes=[field_buffers]
    str q9, [x0, #48] // @slothy:writes=[field_buffers]
    str q10, [x0, #64] // @slothy:writes=[field_buffers]
    stp x<residue0>, x<residue1>, [x0, #88] // @slothy:writes=[field_buffers]
    stp x<residue2>, x<residue3>, [x0, #104] // @slothy:writes=[field_buffers]
    stp x<residue4>, x<residue5>, [x0, #120] // @slothy:writes=[field_buffers]
    stp x<residue6>, x<residue7>, [x0, #136] // @slothy:writes=[field_buffers]
    stp x<residue8>, x<residue9>, [x0, #152] // @slothy:writes=[field_buffers]
    umov x<last_real>, v11.d[0]
    str x<last_real>, [x0, #80] // @slothy:writes=[field_buffers]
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
