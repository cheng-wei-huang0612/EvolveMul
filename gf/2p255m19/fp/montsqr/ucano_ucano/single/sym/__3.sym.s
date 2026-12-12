// @id: gf_sat64_2p255m19_fp_montsqr__3
// @tags: sat64, fp, montsqr, ucano-ucano, scalar, canonical, neon
// @parent: gf_sat64_2p255m19_fp_montsqr__0
// @note: Keep the pairs-a3-f2-all-split-parallelearly product in registers with pipe-first-3-upper cancellation and mask correction.
// @p25519-recipe: pairs-a3-f2-all-split-parallelearly:pipe-first-3-upper:mask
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
    umov x<product1>, v<pair0hi>.d[0]
    // Accumulate the low, middle and high groups separately.
    mul x<cross1>, x<a0>, x<a1>
    umulh x<lowHi>, x<a0>, x<a1>
    // Widen a0*a2 and a1*a3 in parallel.
    ext v<lowerswap>.16b, v<lower>.16b, v<lower>.16b, #8
    umull v<pair2lo>.2d, v<lower>.2s, v<lowerswap>.2s
    ext v<upperswap>.16b, v<upper>.16b, v<upper>.16b, #8
    umull v<pair2hi>.2d, v<upper>.2s, v<upperswap>.2s
    movi v<mask>.2d, #0xffffffff
    ushr v<cross>.2d, v<pair2lo>.2d, #32
    umlal v<cross>.2d, v<lower>.2s, v<upperswap>.2s
    and v<middle>.16b, v<cross>.16b, v<mask>.16b
    umlal v<middle>.2d, v<upper>.2s, v<lowerswap>.2s
    usra v<pair2hi>.2d, v<cross>.2d, #32
    usra v<pair2hi>.2d, v<middle>.2d, #32
    sli v<pair2lo>.2d, v<middle>.2d, #32
    umov x<lowLo>, v<pair2lo>.d[0]
    umov x<lowTop>, v<pair2hi>.d[0]
    adds x<cross2>, x<lowHi>, x<lowLo>
    adc x<overlap>, x<lowTop>, xzr
    mul x<midLo>, x<a0>, x<a3>
    umulh x<midHi>, x<a0>, x<a3>
    mul x<peerLo>, x<a1>, x<a2>
    umulh x<peerHi>, x<a1>, x<a2>
    adds x<midLo>, x<midLo>, x<peerLo>
    adcs x<midHi>, x<midHi>, x<peerHi>
    adc x<midTop>, xzr, xzr
    umov x<offLo>, v<pair2lo>.d[1]
    umov x<offHi>, v<pair2hi>.d[1]
    mul x<tailLo>, x<a2>, x<a3>
    umulh x<tailHi>, x<a2>, x<a3>
    adds x<tailLo>, x<tailLo>, x<offHi>
    adc x<tailHi>, x<tailHi>, xzr
    adds x<cross3>, x<overlap>, x<midLo>
    adcs x<cross4>, x<offLo>, x<midHi>
    adcs x<cross5>, x<tailLo>, x<midTop>
    adc x<cross6>, x<tailHi>, xzr
    // The top input is below 2^63. The doubled cross sum fits in seven limbs.
    adds x<product1>, x<product1>, x<cross1>, lsl #1
    umov x<product2>, v<pair0lo>.d[1]
    umov x<product3>, v<pair0hi>.d[1]
    extr x<doubled>, x<cross2>, x<cross1>, #63
    adcs x<product2>, x<product2>, x<doubled>
    extr x<doubled>, x<cross3>, x<cross2>, #63
    adcs x<product3>, x<product3>, x<doubled>
    // Widen a2*a2 and a3*a3 in parallel.
    umull2 v<pair1lo>.2d, v<lower>.4s, v<lower>.4s
    umull2 v<pair1hi>.2d, v<upper>.4s, v<upper>.4s
    ushr v<middle>.2d, v<pair1lo>.2d, #33
    umlal2 v<middle>.2d, v<lower>.4s, v<upper>.4s
    usra v<pair1hi>.2d, v<middle>.2d, #31
    sli v<pair1lo>.2d, v<middle>.2d, #33
    umov x<product4>, v<pair1lo>.d[0]
    umov x<product5>, v<pair1hi>.d[0]
    extr x<doubled>, x<cross4>, x<cross3>, #63
    adcs x<product4>, x<product4>, x<doubled>
    extr x<doubled>, x<cross5>, x<cross4>, #63
    adcs x<product5>, x<product5>, x<doubled>
    umov x<product6>, v<pair1lo>.d[1]
    umov x<product7>, v<pair1hi>.d[1]
    extr x<doubled>, x<cross6>, x<cross5>, #63
    adcs x<product6>, x<product6>, x<doubled>
    adc x<product7>, x<product7>, xzr
    subs x<diff1>, x<product1>, x<high>
    cset x<debt>, cc
    mul x<cancel1>, x<diff1>, x<inv>
    lsr x<qtop>, x<cancel1>, #32
    add x<wide19>, x<qtop>, x<qtop>, lsl #3
    add x<wide19>, x<qtop>, x<wide19>, lsl #1
    add x<wide19>, x<wide19>, #18
    sub x<wide19>, x<wide19>, x<diff1>, lsr #32
    lsr x<high>, x<wide19>, #32
    add x<high>, x<high>, x<debt>
    extr x<quotient0>, x<cancel1>, x<cancel0>, #1
    lsr x<wrap>, x<product3>, #63
    and x<wrap>, x<wrap>, x<product0>
    eor x<product3>, x<product3>, x<product0>, lsl #63
    subs x<diff2>, x<product2>, x<high>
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
