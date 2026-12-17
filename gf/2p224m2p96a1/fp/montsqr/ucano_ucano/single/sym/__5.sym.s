// @id: gf_sat64_2p224m2p96a1_fp_montsqr__5
// @tags: sat64, fp, montsqr, ucano-ucano, fixed-scratch, neon, fmov-pack
// @parent: gf_sat64_2p224m2p96a1_fp_montsqr__4
// @sat64-recipe: p224-vector-square-segmented-negative-multiplier
// @note: Double all cross terms with a single carry sweep.
// @sat64-frame: 0
// @region-live-gprs: x3, x4

// ABI: x0 = out, x1 = a. Each buffer holds 4 little-endian words.
// Coefficients are canonical modulo 2^224-2^96+1.
// R is 2^256. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe2p224m2p96a1_montsqr
.type fe2p224m2p96a1_montsqr, %function
fe2p224m2p96a1_montsqr:

// Double the combined cross sum and apply a negative Montgomery correction.
slothy_zone0_begin:
    ldp x<a0>, x<a1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr x<a2>, [x1, #16] // @slothy:reads=[field_buffers]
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
    umulh x<low_head>, x<a0>, x<a1>
    mul x<low_next>, x<a0>, x<a2>
    umulh x<low_tail>, x<a0>, x<a2>
    adds x<cross1>, x<low_head>, x<low_next>
    adc x<overlap>, x<low_tail>, xzr
    umov x<middle_lo>, v<short_low0>.d[0]
    umov x<middle_hi>, v<short_high0>.d[0]
    mul x<full_lo>, x<a1>, x<a2>
    umulh x<full_hi>, x<a1>, x<a2>
    adds x<middle_lo>, x<middle_lo>, x<full_lo>
    adcs x<middle_hi>, x<middle_hi>, x<full_hi>
    adc x<middle_top>, xzr, xzr
    umov x<short_lo>, v<short_low0>.d[1]
    umov x<short_hi>, v<short_high0>.d[1]
    umov x<tail_lo>, v<short_low1>.d[0]
    umov x<tail_hi>, v<short_high1>.d[0]
    adds x<short_mid>, x<short_hi>, x<tail_lo>
    adc x<short_top>, x<tail_hi>, xzr
    adds x<cross2>, x<overlap>, x<middle_lo>
    adcs x<cross3>, x<short_lo>, x<middle_hi>
    adcs x<cross4>, x<short_mid>, x<middle_top>
    adc x<cross5>, x<short_top>, xzr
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
    umov x<diagonal>, v<short_low1>.d[1]
    extr x<doubled>, x<cross5>, x<cross4>, #63
    adc x<product6>, x<diagonal>, x<doubled>
    mov x<product7>, #0
    lsl x<shift>, x<product0>, #32
    extr x<inverse_word2>, x<product1>, x<product0>, #32
    extr x<inverse_word3>, x<product2>, x<product1>, #32
    add x<inverse_word3>, x<inverse_word3>, x<product0>
    sub x<inverse_word3>, x<inverse_word3>, x<shift>
    adds x3, x<product1>, x<shift>
    adcs x4, x<product2>, x<inverse_word2>
    adcs x<inverse_top>, x<product3>, x<inverse_word3>
    extr x<t0>, x3, x<product0>, #32
    extr x<t1>, x4, x3, #32
    extr x<t2>, x<inverse_top>, x4, #32
    lsr x<t3>, x<inverse_top>, #32
    sbcs x<quotient0>, x<t2>, x<t0>
    sbcs x<quotient1>, x<t3>, x<t1>
    sbcs x<quotient2>, xzr, x<t2>
    sbc x<quotient3>, xzr, x<t3>
    cmp x<t1>, x<shift>
    adcs x<product4>, x<product4>, x<quotient0>
    adcs x<product5>, x<product5>, x<quotient1>
    adcs x<product6>, x<product6>, x<quotient2>
    adc x<product7>, x<product7>, x<quotient3>
    lsr x<sign_bit>, x<product7>, #63
    asr x<sign_mask>, x<product7>, #63
    lsl x<masked_middle>, x<sign_mask>, #32
    and x<masked_top>, x<sign_mask>, #0xffffffff
    adds x<product4>, x<product4>, x<sign_bit>
    adcs x<product5>, x<product5>, x<masked_middle>
    adcs x<product6>, x<product6>, x<sign_mask>
    adc x<product7>, x<product7>, x<masked_top>
    stp x<product4>, x<product5>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<product6>, x<product7>, [x0, #16] // @slothy:writes=[field_buffers]
slothy_zone0_end:

    ret
.size fe2p224m2p96a1_montsqr, .-fe2p224m2p96a1_montsqr
.section .note.GNU-stack,"",%progbits
