// @id: gf_sat64_2p255m19_fp_montsqr__2
// @tags: sat64, fp, montsqr, ucano-ucano, scalar, canonical, neon
// @parent: gf_sat64_2p255m19_fp_montsqr__0
// @note: Keep the pairs-b3-c7-none-split product in registers with fold cancellation and mask correction.
// @p25519-recipe: pairs-b3-c7-none-split:fold:mask
// @sat64-frame: 0

// Four canonical little-endian limbs. Exact aliases read the values at entry.
.text
.p2align 6
.global fe25519_montsqr
.type fe25519_montsqr, %function
fe25519_montsqr:
slothy_zone0_begin:
    ldp x<a0>, x<a1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<a2>, x<a3>, [x1, #16] // @slothy:reads=[field_buffers]
    // Accumulate one copy of each off-diagonal product.
    // Widen a0*a1 and a0*a2 in parallel.
    ldr q<raw0>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr q<raw1>, [x1, #16] // @slothy:reads=[field_buffers]
    uzp1 v<lower>.4s, v<raw0>.4s, v<raw1>.4s
    uzp2 v<upper>.4s, v<raw0>.4s, v<raw1>.4s
    ext v<lower12>.16b, v<lower>.16b, v<lower>.16b, #4
    ext v<upper12>.16b, v<upper>.16b, v<upper>.16b, #4
    umull v<pair2lo>.2d, v<lower12>.2s, v<lower>.s[0]
    umull v<pair2hi>.2d, v<upper12>.2s, v<upper>.s[0]
    movi v<mask>.2d, #0xffffffff
    ushr v<cross>.2d, v<pair2lo>.2d, #32
    umlal v<cross>.2d, v<lower12>.2s, v<upper>.s[0]
    and v<middle>.16b, v<cross>.16b, v<mask>.16b
    umlal v<middle>.2d, v<upper12>.2s, v<lower>.s[0]
    usra v<pair2hi>.2d, v<cross>.2d, #32
    usra v<pair2hi>.2d, v<middle>.2d, #32
    mul x<cross1>, x<a0>, x<a1>
    umov x<cross2>, v<pair2hi>.d[0]
    mul x<cross_low>, x<a0>, x<a2>
    umov x<cross_high>, v<pair2hi>.d[1]
    adds x<cross2>, x<cross2>, x<cross_low>
    adc x<cross3>, x<cross_high>, xzr
    // Widen a0*a3 and a1*a2 in parallel.
    rev64 v<lower32>.4s, v<lower>.4s
    rev64 v<upper32>.4s, v<upper>.4s
    ext v<lower32swap>.16b, v<lower32>.16b, v<lower32>.16b, #8
    umull v<pair3lo>.2d, v<lower>.2s, v<lower32swap>.2s
    ext v<upper32swap>.16b, v<upper32>.16b, v<upper32>.16b, #8
    umull v<pair3hi>.2d, v<upper>.2s, v<upper32swap>.2s
    ushr v<cross>.2d, v<pair3lo>.2d, #32
    umlal v<cross>.2d, v<lower>.2s, v<upper32swap>.2s
    and v<middle>.16b, v<cross>.16b, v<mask>.16b
    umlal v<middle>.2d, v<upper>.2s, v<lower32swap>.2s
    usra v<pair3hi>.2d, v<cross>.2d, #32
    usra v<pair3hi>.2d, v<middle>.2d, #32
    mul x<cross_low>, x<a0>, x<a3>
    umov x<cross_high>, v<pair3hi>.d[0]
    adds x<cross3>, x<cross3>, x<cross_low>
    adc x<cross4>, x<cross_high>, xzr
    mul x<cross_low>, x<a1>, x<a2>
    umov x<cross_high>, v<pair3hi>.d[1]
    adds x<cross3>, x<cross3>, x<cross_low>
    adcs x<cross4>, x<cross4>, x<cross_high>
    adc x<cross5>, xzr, xzr
    // Widen a1*a3 and a2*a3 in parallel.
    umull v<pair4lo>.2d, v<lower12>.2s, v<lower>.s[3]
    umull v<pair4hi>.2d, v<upper12>.2s, v<upper>.s[3]
    ushr v<cross>.2d, v<pair4lo>.2d, #32
    umlal v<cross>.2d, v<lower12>.2s, v<upper>.s[3]
    and v<middle>.16b, v<cross>.16b, v<mask>.16b
    umlal v<middle>.2d, v<upper12>.2s, v<lower>.s[3]
    usra v<pair4hi>.2d, v<cross>.2d, #32
    usra v<pair4hi>.2d, v<middle>.2d, #32
    mul x<cross_low>, x<a1>, x<a3>
    umov x<cross_high>, v<pair4hi>.d[0]
    adds x<cross4>, x<cross4>, x<cross_low>
    adc x<cross5>, x<cross5>, x<cross_high>
    mul x<cross_low>, x<a2>, x<a3>
    umov x<cross_high>, v<pair4hi>.d[1]
    adds x<cross5>, x<cross5>, x<cross_low>
    adc x<cross6>, x<cross_high>, xzr
    // Double the cross terms, then add the four diagonal squares.
    lsl x<product1>, x<cross1>, #1
    extr x<product2>, x<cross2>, x<cross1>, #63
    extr x<product3>, x<cross3>, x<cross2>, #63
    extr x<product4>, x<cross4>, x<cross3>, #63
    extr x<product5>, x<cross5>, x<cross4>, #63
    extr x<product6>, x<cross6>, x<cross5>, #63
    lsr x<product7>, x<cross6>, #63
    // Widen a0*a0 and a2*a2 in parallel.
    uzp1 v<lower02>.4s, v<lower>.4s, v<lower>.4s
    uzp1 v<upper02>.4s, v<upper>.4s, v<upper>.4s
    umull v<pair0lo>.2d, v<lower02>.2s, v<lower02>.2s
    umull v<pair0hi>.2d, v<upper02>.2s, v<upper02>.2s
    ushr v<middle>.2d, v<pair0lo>.2d, #33
    umlal v<middle>.2d, v<lower02>.2s, v<upper02>.2s
    usra v<pair0hi>.2d, v<middle>.2d, #31
    mul x<product0>, x<a0>, x<a0>
    umov x<square_high>, v<pair0hi>.d[0]
    adds x<product1>, x<product1>, x<square_high>
    // Widen a1*a1 and a3*a3 in parallel.
    uzp2 v<lower13>.4s, v<lower>.4s, v<lower>.4s
    uzp2 v<upper13>.4s, v<upper>.4s, v<upper>.4s
    umull v<pair1lo>.2d, v<lower13>.2s, v<lower13>.2s
    umull v<pair1hi>.2d, v<upper13>.2s, v<upper13>.2s
    ushr v<middle>.2d, v<pair1lo>.2d, #33
    umlal v<middle>.2d, v<lower13>.2s, v<upper13>.2s
    usra v<pair1hi>.2d, v<middle>.2d, #31
    mul x<square_low>, x<a1>, x<a1>
    umov x<square_high>, v<pair1hi>.d[0]
    adcs x<product2>, x<product2>, x<square_low>
    adcs x<product3>, x<product3>, x<square_high>
    mul x<square_low>, x<a2>, x<a2>
    umov x<square_high>, v<pair0hi>.d[1]
    adcs x<product4>, x<product4>, x<square_low>
    adcs x<product5>, x<product5>, x<square_high>
    mul x<square_low>, x<a3>, x<a3>
    umov x<square_high>, v<pair1hi>.d[1]
    adcs x<product6>, x<product6>, x<square_low>
    adc x<product7>, x<product7>, x<square_high>
    // Recover 19*Q one word at a time. SBCS carries the unabsorbed borrow.
    movz x<inv>, #51739
    movk x<inv>, #10347, lsl #16
    movk x<inv>, #41391, lsl #32
    movk x<inv>, #34492, lsl #48
    mov x<factor>, #19
    lsr x<wrap>, x<product3>, #63
    and x<wrap>, x<wrap>, x<product0>
    eor x<product3>, x<product3>, x<product0>, lsl #63
    mul x<cancel0>, x<product0>, x<inv>
    umulh x<high>, x<cancel0>, x<factor>
    subs x<product1>, x<product1>, x<high>
    mul x<cancel1>, x<product1>, x<inv>
    umulh x<high>, x<cancel1>, x<factor>
    sbcs x<product2>, x<product2>, x<high>
    mul x<cancel2>, x<product2>, x<inv>
    umulh x<high>, x<cancel2>, x<factor>
    sbcs x<product3>, x<product3>, x<high>
    mul x<cancel3>, x<product3>, x<inv>
    umulh x<high>, x<cancel3>, x<factor>
    add x<fix>, x<wrap>, #19
    sbc x<fix>, x<fix>, x<high>
    extr x<quotient0>, x<cancel1>, x<cancel0>, #1
    extr x<quotient1>, x<cancel2>, x<cancel1>, #1
    extr x<quotient2>, x<cancel3>, x<cancel2>, #1
    lsr x<quotient3>, x<cancel3>, #1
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
    ret
.size fe25519_montsqr, .-fe25519_montsqr
.section .note.GNU-stack,"",%progbits
