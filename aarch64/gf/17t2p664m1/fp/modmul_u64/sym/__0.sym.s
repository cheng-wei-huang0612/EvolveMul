// @id: gf_fp_17t2p664m1_modmul_u64__0
// @tags: fp, fold, fmov-pack
// @parent: 
// @note: Multiply a canonical residue by a full unsigned word.

// x0 = out. x1 = a, x2 = unsigned word. Field elements are canonical 11-word residues.
.text
.p2align 6
.global fe17t2p664m1_mul_u64
.type fe17t2p664m1_mul_u64, %function
fe17t2p664m1_mul_u64:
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
    ldr x<word_input>, [x1, #0] // @slothy:reads=[field_buffers]
    mul x<product0>, x<word_input>, x2
    umulh x<word_carry>, x<word_input>, x2
    ldr x<word_input>, [x1, #8] // @slothy:reads=[field_buffers]
    mul x<product1>, x<word_input>, x2
    umulh x<word_high>, x<word_input>, x2
    adds x<product1>, x<product1>, x<word_carry>
    adc x<word_carry>, x<word_high>, xzr
    ldr x<word_input>, [x1, #16] // @slothy:reads=[field_buffers]
    mul x<product2>, x<word_input>, x2
    umulh x<word_high>, x<word_input>, x2
    adds x<product2>, x<product2>, x<word_carry>
    adc x<word_carry>, x<word_high>, xzr
    ldr x<word_input>, [x1, #24] // @slothy:reads=[field_buffers]
    mul x<product3>, x<word_input>, x2
    umulh x<word_high>, x<word_input>, x2
    adds x<product3>, x<product3>, x<word_carry>
    adc x<word_carry>, x<word_high>, xzr
    ldr x<word_input>, [x1, #32] // @slothy:reads=[field_buffers]
    mul x<product4>, x<word_input>, x2
    umulh x<word_high>, x<word_input>, x2
    adds x<product4>, x<product4>, x<word_carry>
    adc x<word_carry>, x<word_high>, xzr
    ldr x<word_input>, [x1, #40] // @slothy:reads=[field_buffers]
    mul x<product5>, x<word_input>, x2
    umulh x<word_high>, x<word_input>, x2
    adds x<product5>, x<product5>, x<word_carry>
    adc x<word_carry>, x<word_high>, xzr
    ldr x<word_input>, [x1, #48] // @slothy:reads=[field_buffers]
    mul x<product6>, x<word_input>, x2
    umulh x<word_high>, x<word_input>, x2
    adds x<product6>, x<product6>, x<word_carry>
    adc x<word_carry>, x<word_high>, xzr
    ldr x<word_input>, [x1, #56] // @slothy:reads=[field_buffers]
    mul x<product7>, x<word_input>, x2
    umulh x<word_high>, x<word_input>, x2
    adds x<product7>, x<product7>, x<word_carry>
    adc x<word_carry>, x<word_high>, xzr
    ldr x<word_input>, [x1, #64] // @slothy:reads=[field_buffers]
    mul x<product8>, x<word_input>, x2
    umulh x<word_high>, x<word_input>, x2
    adds x<product8>, x<product8>, x<word_carry>
    adc x<word_carry>, x<word_high>, xzr
    ldr x<word_input>, [x1, #72] // @slothy:reads=[field_buffers]
    mul x<product9>, x<word_input>, x2
    umulh x<word_high>, x<word_input>, x2
    adds x<product9>, x<product9>, x<word_carry>
    adc x<word_carry>, x<word_high>, xzr
    ldr x<word_input>, [x1, #80] // @slothy:reads=[field_buffers]
    mul x<product10>, x<word_input>, x2
    umulh x<word_high>, x<word_input>, x2
    adds x<product10>, x<product10>, x<word_carry>
    adc x<word_carry>, x<word_high>, xzr
    mov x<product11>, x<word_carry>

    // Cache the high words before the radix-2^54 long division.
    fmov d<fold_high0>, x<product10>
    ins v<fold_high0>.d[1], x<product11>
    mov x<fold_reciprocal>, #0xf10
    movk x<fold_reciprocal>, #0xf0f, lsl #16
    movk x<fold_reciprocal>, #0xf0f, lsl #32
    movk x<fold_reciprocal>, #0xf0f, lsl #48
    mov x<fold_divisor>, #17
    mov x<fold_rem>, #0
    umov x<fold_word>, v<fold_high0>.d[1]
    ubfx x<fold_digit>, x<fold_word>, #14, #15
    orr x<fold_digit>, x<fold_digit>, x<fold_rem>, lsl #54
    umulh x<fold_quotient>, x<fold_digit>, x<fold_reciprocal>
    msub x<fold_rem>, x<fold_quotient>, x<fold_divisor>, x<fold_digit>
    fmov d<fold_q0>, x<fold_quotient>
    umov x<fold_word>, v<fold_high0>.d[0]
    umov x<fold_next>, v<fold_high0>.d[1]
    extr x<fold_digit>, x<fold_next>, x<fold_word>, #24
    and x<fold_digit>, x<fold_digit>, #0x3fffffffffffff
    orr x<fold_digit>, x<fold_digit>, x<fold_rem>, lsl #54
    umulh x<fold_quotient>, x<fold_digit>, x<fold_reciprocal>
    msub x<fold_rem>, x<fold_quotient>, x<fold_divisor>, x<fold_digit>
    ins v<fold_q0>.d[1], x<fold_quotient>

    // T = L + 2^k H. If H = cQ + r, then T is L + 2^k r + Q modulo p.
    and x<product10>, x<product10>, #0xffffff
    orr x<product10>, x<product10>, x<fold_rem>, lsl #24
    umov x<fold_quotient_word>, v<fold_q0>.d[1]
    umov x<fold_fragment>, v<fold_q0>.d[0]
    orr x<fold_quotient_word>, x<fold_quotient_word>, x<fold_fragment>, lsl #54
    adds x<product0>, x<product0>, x<fold_quotient_word>
    umov x<fold_quotient_word>, v<fold_q0>.d[0]
    lsr x<fold_quotient_word>, x<fold_quotient_word>, #10
    adcs x<product1>, x<product1>, x<fold_quotient_word>
    adcs x<product2>, x<product2>, xzr
    adcs x<product3>, x<product3>, xzr
    adcs x<product4>, x<product4>, xzr
    adcs x<product5>, x<product5>, xzr
    adcs x<product6>, x<product6>, xzr
    adcs x<product7>, x<product7>, xzr
    adcs x<product8>, x<product8>, xzr
    adcs x<product9>, x<product9>, xzr
    adc x<product10>, x<product10>, xzr
    mov x<fold_modulus_top>, #0x11000000
    adds x<product0>, x<product0>, #1
    adcs x<product1>, x<product1>, xzr
    adcs x<product2>, x<product2>, xzr
    adcs x<product3>, x<product3>, xzr
    adcs x<product4>, x<product4>, xzr
    adcs x<product5>, x<product5>, xzr
    adcs x<product6>, x<product6>, xzr
    adcs x<product7>, x<product7>, xzr
    adcs x<product8>, x<product8>, xzr
    adcs x<product9>, x<product9>, xzr
    adc x<product10>, x<product10>, xzr

    // If S >= 285212672*2^640, subtract 285212672*2^640. Otherwise restore X = S-1.
    cmp x<product10>, x<fold_modulus_top>
    csel x<top_correction>, x<fold_modulus_top>, xzr, cs
    sbcs x<product0>, x<product0>, xzr
    sbcs x<product1>, x<product1>, xzr
    sbcs x<product2>, x<product2>, xzr
    sbcs x<product3>, x<product3>, xzr
    sbcs x<product4>, x<product4>, xzr
    sbcs x<product5>, x<product5>, xzr
    sbcs x<product6>, x<product6>, xzr
    sbcs x<product7>, x<product7>, xzr
    sbcs x<product8>, x<product8>, xzr
    sbcs x<product9>, x<product9>, xzr
    sbc x<product10>, x<product10>, xzr
    sub x<product10>, x<product10>, x<top_correction>
    stp x<product0>, x<product1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<product2>, x<product3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<product4>, x<product5>, [x0, #32] // @slothy:writes=[field_buffers]
    stp x<product6>, x<product7>, [x0, #48] // @slothy:writes=[field_buffers]
    stp x<product8>, x<product9>, [x0, #64] // @slothy:writes=[field_buffers]
    str x<product10>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone0_end:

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
.size fe17t2p664m1_mul_u64, .-fe17t2p664m1_mul_u64
.section .note.GNU-stack,"",%progbits
