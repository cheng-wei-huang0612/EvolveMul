// @id: gf_sat64_2p224m2p96a1_fp_montsqr__1
// @tags: sat64, fp, montsqr, ucano-ucano, fixed-scratch
// @parent: gf_sat64_2p224m2p96a1_fp_montsqr__0
// @sat64-recipe: p224-register-comba
// @note: Keep the full P-224 scalar product and paired REDC in registers.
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

// Form seven product words and cancel both Montgomery pairs in registers.
slothy_zone0_begin:
    ldr x<a0>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr x<a1>, [x1, #8] // @slothy:reads=[field_buffers]
    ldr x<a2>, [x1, #16] // @slothy:reads=[field_buffers]
    ldr x<a3>, [x1, #24] // @slothy:reads=[field_buffers]
    mul x<product0>, x<a0>, x<a0>
    umulh x3, x<a0>, x<a0>
    mov x4, #0
    mov x<upper>, #0
    mul x<lo>, x<a0>, x<a1>
    umulh x<hi>, x<a0>, x<a1>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    mov x<product1>, x3
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    mul x<lo>, x<a0>, x<a2>
    umulh x<hi>, x<a0>, x<a2>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    mul x<lo>, x<a1>, x<a1>
    umulh x<hi>, x<a1>, x<a1>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    mov x<product2>, x3
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    mul x<lo>, x<a0>, x<a3>
    umulh x<hi>, x<a0>, x<a3>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    mul x<lo>, x<a1>, x<a2>
    umulh x<hi>, x<a1>, x<a2>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    mov x<product3>, x3
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    mul x<lo>, x<a1>, x<a3>
    umulh x<hi>, x<a1>, x<a3>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    mul x<lo>, x<a2>, x<a2>
    umulh x<hi>, x<a2>, x<a2>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    mov x<product4>, x3
    mov x3, x4
    mov x4, x<upper>
    mul x<lo>, x<a2>, x<a3>
    umulh x<hi>, x<a2>, x<a3>
    adds x3, x3, x<lo>
    adc x4, x4, x<hi>
    adds x3, x3, x<lo>
    adc x4, x4, x<hi>
    mov x<product5>, x3
    mov x3, x4
    mul x<lo>, x<a3>, x<a3>
    add x<product6>, x3, x<lo>
    mov x<product7>, #0
    mov x<zero>, #0
    subs x3, x<zero>, x<product0>
    sbc x4, x<zero>, x<product1>
    lsl x<correction>, x<product0>, #32
    sub x4, x4, x<correction>
    lsl x<shift0>, x3, #32
    extr x<shift1>, x4, x3, #32
    lsr x<shift2>, x4, #32
    subs x4, x4, x<shift0>
    sbcs x<add2>, x<zero>, x<shift1>
    sbcs x<add3>, x<shift0>, x<shift2>
    sbcs x<add4>, x<shift1>, xzr
    sbc x<add5>, x<shift2>, xzr
    adds x<discard>, x<product0>, x3
    adcs x<discard>, x<product1>, x4
    adcs x<product2>, x<product2>, x<add2>
    adcs x<product3>, x<product3>, x<add3>
    adcs x<product4>, x<product4>, x<add4>
    adcs x<product5>, x<product5>, x<add5>
    adcs x<product6>, x<product6>, xzr
    adc x<product7>, x<product7>, xzr
    mov x<zero>, #0
    subs x3, x<zero>, x<product2>
    sbc x4, x<zero>, x<product3>
    lsl x<correction>, x<product2>, #32
    sub x4, x4, x<correction>
    lsl x<shift0>, x3, #32
    extr x<shift1>, x4, x3, #32
    lsr x<shift2>, x4, #32
    subs x4, x4, x<shift0>
    sbcs x<add2>, x<zero>, x<shift1>
    sbcs x<add3>, x<shift0>, x<shift2>
    sbcs x<add4>, x<shift1>, xzr
    sbc x<add5>, x<shift2>, xzr
    adds x<discard>, x<product2>, x3
    adcs x<discard>, x<product3>, x4
    adcs x<product4>, x<product4>, x<add2>
    adcs x<product5>, x<product5>, x<add3>
    adcs x<product6>, x<product6>, x<add4>
    adc x<product7>, x<product7>, x<add5>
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
.size fe2p224m2p96a1_montsqr, .-fe2p224m2p96a1_montsqr
.section .note.GNU-stack,"",%progbits
