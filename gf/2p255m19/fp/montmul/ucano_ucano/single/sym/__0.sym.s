// @id: gf_sat64_2p255m19_fp_montmul__0
// @tags: sat64, fp, montmul, ucano-ucano, fixed-scratch
// @parent:
// @note: Comba product and Montgomery reduction modulo 2^255-19.
// @sat64-frame: 64
// @region-live-gprs: x3, x4

// ABI: x0 = out, x1 = a, x2 = b. Each buffer holds 4 little-endian words.
// Coefficients are canonical modulo 2^255-19.
// R is 2^256. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe25519_montmul
.type fe25519_montmul, %function
fe25519_montmul:
    sub sp, sp, #64

// Form the full product with a three-word Comba column accumulator.
slothy_zone0_begin:
    mov x<upper>, #0
    mov x3, #0
    mov x4, #0
    ldr x<a_word>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #0] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #0] // @slothy:writes=[scratch_word0]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #8] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #8] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #0] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #8] // @slothy:writes=[scratch_word1]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #16] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #8] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #8] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #16] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #0] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #16] // @slothy:writes=[scratch_word2]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #24] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #8] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #16] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #16] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #8] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #24] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #0] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #24] // @slothy:writes=[scratch_word3]
    mov x3, x4
    mov x4, x<upper>
slothy_zone0_end:

// Form the full product with a three-word Comba column accumulator.
slothy_zone1_begin:
    mov x<upper>, #0
    ldr x<a_word>, [x1, #8] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #24] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #16] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #16] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #24] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #8] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #32] // @slothy:writes=[scratch_word4]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [x1, #16] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #24] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    ldr x<a_word>, [x1, #24] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #16] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #40] // @slothy:writes=[scratch_word5]
    mov x3, x4
    mov x4, x<upper>
    mov x<upper>, #0
    ldr x<a_word>, [x1, #24] // @slothy:reads=[field_buffers]
    ldr x<b_word>, [x2, #24] // @slothy:reads=[field_buffers]
    mul x<lo>, x<a_word>, x<b_word>
    umulh x<hi>, x<a_word>, x<b_word>
    adds x3, x3, x<lo>
    adcs x4, x4, x<hi>
    adc x<upper>, x<upper>, xzr
    str x3, [sp, #48] // @slothy:writes=[scratch_word6]
    str x4, [sp, #56] // @slothy:writes=[scratch_word7]
slothy_zone1_end:

// Cancel four low words using 19*q = low + 2^64*h, then conditionally subtract p.
slothy_zone2_begin:
    ldr x<product0>, [sp, #0] // @slothy:reads=[scratch_word0]
    ldr x<product1>, [sp, #8] // @slothy:reads=[scratch_word1]
    ldr x<product2>, [sp, #16] // @slothy:reads=[scratch_word2]
    ldr x<product3>, [sp, #24] // @slothy:reads=[scratch_word3]
    ldr x<product4>, [sp, #32] // @slothy:reads=[scratch_word4]
    ldr x<product5>, [sp, #40] // @slothy:reads=[scratch_word5]
    ldr x<product6>, [sp, #48] // @slothy:reads=[scratch_word6]
    ldr x<product7>, [sp, #56] // @slothy:reads=[scratch_word7]
    movz x<inverse19>, #51739
    movk x<inverse19>, #10347, lsl #16
    movk x<inverse19>, #41391, lsl #32
    movk x<inverse19>, #34492, lsl #48
    mov x<nineteen>, #19
    mul x<digit>, x<product0>, x<inverse19>
    umulh x<correction>, x<digit>, x<nineteen>
    lsl x<shift_lo>, x<digit>, #63
    lsr x<shift_hi>, x<digit>, #1
    adds x<product3>, x<product3>, x<shift_lo>
    adcs x<product4>, x<product4>, x<shift_hi>
    adcs x<product5>, x<product5>, xzr
    adcs x<product6>, x<product6>, xzr
    adc x<product7>, x<product7>, xzr
    subs x<product1>, x<product1>, x<correction>
    sbcs x<product2>, x<product2>, xzr
    sbcs x<product3>, x<product3>, xzr
    sbcs x<product4>, x<product4>, xzr
    sbcs x<product5>, x<product5>, xzr
    sbcs x<product6>, x<product6>, xzr
    sbc x<product7>, x<product7>, xzr
    mul x<digit>, x<product1>, x<inverse19>
    umulh x<correction>, x<digit>, x<nineteen>
    lsl x<shift_lo>, x<digit>, #63
    lsr x<shift_hi>, x<digit>, #1
    adds x<product4>, x<product4>, x<shift_lo>
    adcs x<product5>, x<product5>, x<shift_hi>
    adcs x<product6>, x<product6>, xzr
    adc x<product7>, x<product7>, xzr
    subs x<product2>, x<product2>, x<correction>
    sbcs x<product3>, x<product3>, xzr
    sbcs x<product4>, x<product4>, xzr
    sbcs x<product5>, x<product5>, xzr
    sbcs x<product6>, x<product6>, xzr
    sbc x<product7>, x<product7>, xzr
    mul x<digit>, x<product2>, x<inverse19>
    umulh x<correction>, x<digit>, x<nineteen>
    lsl x<shift_lo>, x<digit>, #63
    lsr x<shift_hi>, x<digit>, #1
    adds x<product5>, x<product5>, x<shift_lo>
    adcs x<product6>, x<product6>, x<shift_hi>
    adc x<product7>, x<product7>, xzr
    subs x<product3>, x<product3>, x<correction>
    sbcs x<product4>, x<product4>, xzr
    sbcs x<product5>, x<product5>, xzr
    sbcs x<product6>, x<product6>, xzr
    sbc x<product7>, x<product7>, xzr
    mul x<digit>, x<product3>, x<inverse19>
    umulh x<correction>, x<digit>, x<nineteen>
    lsl x<shift_lo>, x<digit>, #63
    lsr x<shift_hi>, x<digit>, #1
    adds x<product6>, x<product6>, x<shift_lo>
    adc x<product7>, x<product7>, x<shift_hi>
    subs x<product4>, x<product4>, x<correction>
    sbcs x<product5>, x<product5>, xzr
    sbcs x<product6>, x<product6>, xzr
    sbc x<product7>, x<product7>, xzr
    adds x<reduced0>, x<product4>, #19
    adcs x<reduced1>, x<product5>, xzr
    adcs x<reduced2>, x<product6>, xzr
    adc x<reduced3>, x<product7>, xzr
    mov x<top_bit>, #0x8000000000000000
    subs x<reduced3>, x<reduced3>, x<top_bit>
    csel x<reduced0>, x<reduced0>, x<product4>, cs
    str x<reduced0>, [x0, #0] // @slothy:writes=[field_buffers]
    csel x<reduced1>, x<reduced1>, x<product5>, cs
    str x<reduced1>, [x0, #8] // @slothy:writes=[field_buffers]
    csel x<reduced2>, x<reduced2>, x<product6>, cs
    str x<reduced2>, [x0, #16] // @slothy:writes=[field_buffers]
    csel x<reduced3>, x<reduced3>, x<product7>, cs
    str x<reduced3>, [x0, #24] // @slothy:writes=[field_buffers]
slothy_zone2_end:

    add sp, sp, #64
    ret
.size fe25519_montmul, .-fe25519_montmul
.section .note.GNU-stack,"",%progbits
