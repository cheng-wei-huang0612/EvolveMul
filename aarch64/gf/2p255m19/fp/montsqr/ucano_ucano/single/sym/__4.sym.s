// @id: gf_sat64_2p255m19_fp_montsqr__4
// @tags: sat64, fp, montsqr, ucano-ucano, scalar, canonical, neon
// @parent: gf_sat64_2p255m19_fp_montsqr__0
// @note: Keep the pairs-a3-0-all-split-doubleearly product in registers with pipe-second-3-upper cancellation and mask correction.
// @p25519-recipe: pairs-a3-0-all-split-doubleearly:pipe-second-3-upper:mask
// @sat64-frame: 32
// @sat64-save-x19-x22: yes

// Four canonical little-endian limbs. Exact aliases read the values at entry.
.text
.p2align 6
.global fe25519_montsqr
.type fe25519_montsqr, %function
fe25519_montsqr:
    sub sp, sp, #32
    stp x19, x20, [sp, #0]
    stp x21, x22, [sp, #16]
slothy_zone0_begin:
    ldp x<a0>, x<a1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<a2>, x<a3>, [x1, #16] // @slothy:reads=[field_buffers]
    // Widen a0*a0 and a1*a1 in parallel.
    ldr q<raw0>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr q<raw1>, [x1, #16] // @slothy:reads=[field_buffers]
    uzp1 v<lower>.4s, v<raw0>.4s, v<raw1>.4s
    uzp2 v<upper>.4s, v<raw0>.4s, v<raw1>.4s
    umull v<pair0lo>.2d, v<lower>.2s, v<lower>.2s
    umull v<pair0hi>.2d, v<upper>.2s, v<upper>.2s
    ushr v<middle>.2d, v<pair0lo>.2d, #33
    umlal v<middle>.2d, v<lower>.2s, v<upper>.2s
    usra v<pair0hi>.2d, v<middle>.2d, #31
    sli v<pair0lo>.2d, v<middle>.2d, #33
    umov x<product0>, v<pair0lo>.d[0]
    // Start exact division when the first product word is final.
    movz x<inv>, #51739
    movk x<inv>, #10347, lsl #16
    movk x<inv>, #41391, lsl #32
    movk x<inv>, #34492, lsl #48
    mov x<factor>, #19
    mul x<cancel0>, x<product0>, x<inv>
    lsr x<qtop>, x<cancel0>, #32
    add x<wide19>, x<qtop>, x<qtop>, lsl #3
    add x<wide19>, x<qtop>, x<wide19>, lsl #1
    add x<wide19>, x<wide19>, #18
    sub x<wide19>, x<wide19>, x<product0>, lsr #32
    lsr x<high>, x<wide19>, #32
    umov x<first_sqr_high>, v<pair0hi>.d[0]
    // Square the low 192 bits, keeping the three cross products separate.
    mul x<cross1>, x<a0>, x<a1>
    umulh x<cross2>, x<a0>, x<a1>
    mul x<cross_low>, x<a0>, x<a2>
    umulh x<cross_high>, x<a0>, x<a2>
    adds x<cross2>, x<cross2>, x<cross_low>
    adc x<cross3>, x<cross_high>, xzr
    mul x<cross_low>, x<a1>, x<a2>
    umulh x<cross_high>, x<a1>, x<a2>
    adds x<cross3>, x<cross3>, x<cross_low>
    adc x<cross4>, x<cross_high>, xzr
    lsl x<product1>, x<cross1>, #1
    extr x<product2>, x<cross2>, x<cross1>, #63
    extr x<product3>, x<cross3>, x<cross2>, #63
    extr x<product4>, x<cross4>, x<cross3>, #63
    lsr x<product5>, x<cross4>, #63
    adds x<product1>, x<product1>, x<first_sqr_high>
    sub x<diff1>, x<product1>, x<high>
    mul x<cancel1>, x<diff1>, x<inv>
    lsr x<qtop>, x<cancel1>, #32
    add x<wide19>, x<qtop>, x<qtop>, lsl #3
    add x<wide19>, x<qtop>, x<wide19>, lsl #1
    add x<wide19>, x<wide19>, #18
    sub x<wide19>, x<wide19>, x<diff1>, lsr #32
    lsr x<next>, x<wide19>, #32
    extr x<quotient0>, x<cancel1>, x<cancel0>, #1
    umov x<diagonal_low>, v<pair0lo>.d[1]
    umov x<diagonal_high>, v<pair0hi>.d[1]
    adcs x<product2>, x<product2>, x<diagonal_low>
    adcs x<product3>, x<product3>, x<diagonal_high>
    // Widen a2*a2 and a3*a3 in parallel.
    umull2 v<pair1lo>.2d, v<lower>.4s, v<lower>.4s
    umull2 v<pair1hi>.2d, v<upper>.4s, v<upper>.4s
    ushr v<middle>.2d, v<pair1lo>.2d, #33
    umlal2 v<middle>.2d, v<lower>.4s, v<upper>.4s
    usra v<pair1hi>.2d, v<middle>.2d, #31
    sli v<pair1lo>.2d, v<middle>.2d, #33
    umov x<diagonal_low>, v<pair1lo>.d[0]
    umov x<diagonal_high>, v<pair1hi>.d[0]
    adcs x<product4>, x<product4>, x<diagonal_low>
    adc x<product5>, x<product5>, x<diagonal_high>
    // Canonical a3 is below 2^63, so its double fits in one word.
    lsl x<twice_top>, x<a3>, #1
    mul x<top_low>, x<a0>, x<twice_top>
    umulh x<top_high0>, x<a0>, x<twice_top>
    adds x<product3>, x<product3>, x<top_low>
    mul x<top_low>, x<a1>, x<twice_top>
    umulh x<top_high1>, x<a1>, x<twice_top>
    adcs x<product4>, x<product4>, x<top_low>
    mul x<top_low>, x<a2>, x<twice_top>
    umulh x<top_high2>, x<a2>, x<twice_top>
    adcs x<product5>, x<product5>, x<top_low>
    umov x<product6>, v<pair1lo>.d[1]
    umov x<product7>, v<pair1hi>.d[1]
    adc x<product6>, x<product6>, xzr
    adds x<product4>, x<product4>, x<top_high0>
    adcs x<product5>, x<product5>, x<top_high1>
    adcs x<product6>, x<product6>, x<top_high2>
    adc x<product7>, x<product7>, xzr
    lsr x<wrap>, x<product3>, #63
    and x<wrap>, x<wrap>, x<product0>
    eor x<product3>, x<product3>, x<product0>, lsl #63
    cmp x<product1>, x<high>
    sbcs x<diff2>, x<product2>, x<next>
    mul x<cancel2>, x<diff2>, x<inv>
    umulh x<high>, x<cancel2>, x<factor>
    extr x<quotient1>, x<cancel2>, x<cancel1>, #1
    sbcs x<diff3>, x<product3>, x<high>
    mul x<cancel3>, x<diff3>, x<inv>
    umulh x<high>, x<cancel3>, x<factor>
    extr x<quotient2>, x<cancel3>, x<cancel2>, #1
    lsr x<quotient3>, x<cancel3>, #1
    add x<fix>, x<wrap>, #19
    sbc x<fix>, x<fix>, x<high>
    adds x<product4>, x<product4>, x<fix>
    adcs x<product5>, x<product5>, xzr
    adcs x<product6>, x<product6>, xzr
    adc x<product7>, x<product7>, xzr
    adds x<product4>, x<product4>, x<quotient0>
    adcs x<product5>, x<product5>, x<quotient1>
    adcs x<product6>, x<product6>, x<quotient2>
    adc x<product7>, x<product7>, x<quotient3>
    mov x<gap>, #19
    cmp x<product7>, #0
    csel x<gap>, x<gap>, xzr, pl
    subs x<product4>, x<product4>, x<gap>
    sbcs x<product5>, x<product5>, xzr
    sbcs x<product6>, x<product6>, xzr
    sbc x<product7>, x<product7>, xzr
    and x<product7>, x<product7>, #0x7fffffffffffffff
    stp x<product4>, x<product5>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<product6>, x<product7>, [x0, #16] // @slothy:writes=[field_buffers]
slothy_zone0_end:
    ldp x19, x20, [sp, #0]
    ldp x21, x22, [sp, #16]
    add sp, sp, #32
    ret
.size fe25519_montsqr, .-fe25519_montsqr
.section .note.GNU-stack,"",%progbits
