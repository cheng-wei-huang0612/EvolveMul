// @id: gf_sat64_2p224m2p96p1_fp_montsqr__2
// @tags: sat64, fp, montsqr, ucano-ucano, fixed-scratch, neon, fmov-pack
// @parent: gf_sat64_2p224m2p96p1_fp_montsqr__1
// @sat64-recipe: p224-vector-cross-square-borrow
// @note: Double all cross terms with a single carry sweep.
// @sat64-frame: 0
// @region-live-gprs: x3, x4

// ABI: x0 = out, x1 = a. Each buffer holds 4 little-endian words.
// Coefficients are canonical modulo 2^224-2^96+1.
// R is 2^256. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe2p224m2p96p1_montsqr
.type fe2p224m2p96p1_montsqr, %function
fe2p224m2p96p1_montsqr:

// Double the combined cross sum and apply the closed-form Montgomery correction.
slothy_zone0_begin:
    ldr x<a0>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr x<a1>, [x1, #8] // @slothy:reads=[field_buffers]
    ldr x<a2>, [x1, #16] // @slothy:reads=[field_buffers]
    ldr x<a3>, [x1, #24] // @slothy:reads=[field_buffers]
    ldr q<short_a0>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr q<short_a1>, [x1, #16] // @slothy:reads=[field_buffers]
    dup v<short_factor>.4s, v<short_a1>.s[2]
    uzp1 v<short_bot>.4s, v<short_a0>.4s, v<short_a0>.4s
    uzp2 v<short_top>.4s, v<short_a0>.4s, v<short_a0>.4s
    umull v<short_low0>.2d, v<short_bot>.2s, v<short_factor>.2s
    umull v<short_high0>.2d, v<short_top>.2s, v<short_factor>.2s
    usra v<short_high0>.2d, v<short_low0>.2d, #32
    sli v<short_low0>.2d, v<short_high0>.2d, #32
    ushr v<short_high0>.2d, v<short_high0>.2d, #32
    uzp1 v<short_bot>.4s, v<short_a1>.4s, v<short_a1>.4s
    uzp2 v<short_top>.4s, v<short_a1>.4s, v<short_a1>.4s
    umull v<short_low1>.2d, v<short_bot>.2s, v<short_factor>.2s
    umull v<short_high1>.2d, v<short_top>.2s, v<short_factor>.2s
    usra v<short_high1>.2d, v<short_low1>.2d, #32
    sli v<short_low1>.2d, v<short_high1>.2d, #32
    ushr v<short_high1>.2d, v<short_high1>.2d, #32
    mul x<cross0>, x<a0>, x<a1>
    umulh x<previous>, x<a0>, x<a1>
    mul x<low>, x<a0>, x<a2>
    umulh x<high>, x<a0>, x<a2>
    adds x<cross1>, x<previous>, x<low>
    mov x<previous>, x<high>
    umov x<low>, v<short_low0>.d[0]
    umov x<high>, v<short_high0>.d[0]
    adcs x<cross2>, x<previous>, x<low>
    mov x<previous>, x<high>
    umov x<low>, v<short_low0>.d[1]
    umov x<high>, v<short_high0>.d[1]
    adcs x<cross3>, x<previous>, x<low>
    mov x<previous>, x<high>
    umov x<low>, v<short_low1>.d[0]
    umov x<high>, v<short_high1>.d[0]
    adcs x<cross4>, x<previous>, x<low>
    mov x<previous>, x<high>
    adc x<cross5>, x<previous>, xzr
    mul x<low>, x<a1>, x<a2>
    umulh x<high>, x<a1>, x<a2>
    adds x<cross2>, x<cross2>, x<low>
    adcs x<cross3>, x<cross3>, x<high>
    adcs x<cross4>, x<cross4>, xzr
    adc x<cross5>, x<cross5>, xzr
    mul x<diagonal>, x<a0>, x<a0>
    mov x<product0>, x<diagonal>
    umulh x<diagonal>, x<a0>, x<a0>
    adds x<product1>, x<diagonal>, x<cross0>, lsl #1
    mul x<diagonal>, x<a1>, x<a1>
    extr x<doubled>, x<cross1>, x<cross0>, #63
    adcs x<product2>, x<diagonal>, x<doubled>
    umulh x<diagonal>, x<a1>, x<a1>
    extr x<doubled>, x<cross2>, x<cross1>, #63
    adcs x<product3>, x<diagonal>, x<doubled>
    mul x<diagonal>, x<a2>, x<a2>
    extr x<doubled>, x<cross3>, x<cross2>, #63
    adcs x<product4>, x<diagonal>, x<doubled>
    umulh x<diagonal>, x<a2>, x<a2>
    extr x<doubled>, x<cross4>, x<cross3>, #63
    adcs x<product5>, x<diagonal>, x<doubled>
    mul x<diagonal>, x<a3>, x<a3>
    extr x<doubled>, x<cross5>, x<cross4>, #63
    adc x<product6>, x<diagonal>, x<doubled>
    mov x<product7>, #0
    lsl x<shift>, x<product0>, #32
    sub x<base_top>, x<shift>, x<product0>
    extr x<source1>, x<product1>, x<product0>, #32
    extr x<source2>, x<product2>, x<product1>, #32
    subs x<base1>, xzr, x<shift>
    sbcs x<base2>, xzr, x<source1>
    sbc x<base_top>, x<base_top>, x<source2>
    subs x3, xzr, x<product0>
    sbcs x4, x<base1>, x<product1>
    sbcs x<m2>, x<base2>, x<product2>
    sbcs x<m3>, x<base_top>, x<product3>
    cset x<e>, cc
    adds x<discard>, x<base_top>, x3, lsl #32
    adc x<e>, x<e>, xzr
    extr x<a0>, x4, x3, #32
    extr x<a1>, x<m2>, x4, #32
    extr x<a2>, x<m3>, x<m2>, #32
    lsr x<a3>, x<m3>, #32
    subs x<a0>, x<a0>, x<a2>
    sbcs x<a1>, x<a1>, x<a3>
    sbcs x<a2>, x<a2>, xzr
    sbc x<a3>, x<a3>, xzr
    adds x<product4>, x<product4>, x<e>
    adcs x<product5>, x<product5>, xzr
    adcs x<product6>, x<product6>, xzr
    adc x<product7>, x<product7>, xzr
    adds x<product4>, x<product4>, x<a0>
    adcs x<product5>, x<product5>, x<a1>
    adcs x<product6>, x<product6>, x<a2>
    adc x<product7>, x<product7>, x<a3>
    subs x<reduced0>, x<product4>, #1
    mov x<modulus_word>, #0xffffffff00000000
    sbcs x<reduced1>, x<product5>, x<modulus_word>
    mov x<modulus_word>, #0xffffffffffffffff
    sbcs x<reduced2>, x<product6>, x<modulus_word>
    mov x<modulus_word>, #0xffffffff
    sbcs x<reduced3>, x<product7>, x<modulus_word>
    csel x<reduced0>, x<reduced0>, x<product4>, cs
    str x<reduced0>, [x0, #0] // @slothy:writes=[field_buffers]
    csel x<reduced1>, x<reduced1>, x<product5>, cs
    str x<reduced1>, [x0, #8] // @slothy:writes=[field_buffers]
    csel x<reduced2>, x<reduced2>, x<product6>, cs
    str x<reduced2>, [x0, #16] // @slothy:writes=[field_buffers]
    csel x<reduced3>, x<reduced3>, x<product7>, cs
    str x<reduced3>, [x0, #24] // @slothy:writes=[field_buffers]
slothy_zone0_end:

    ret
.size fe2p224m2p96p1_montsqr, .-fe2p224m2p96p1_montsqr
.section .note.GNU-stack,"",%progbits
