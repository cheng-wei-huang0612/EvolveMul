// @id: gf_sat64_2p256m2p224a2p192a2p96m1_fp_montmul__0
// @tags: sat64, fp, montmul, ucano-ucano, fixed-scratch
// @parent:
// @note: Comba product and sparse P-256 Montgomery reduction.
// @sat64-frame: 64
// @region-live-gprs: x3, x4

// ABI: x0 = out, x1 = a, x2 = b. Each buffer holds 4 little-endian words.
// Coefficients are canonical modulo 2^256-2^224+2^192+2^96-1.
// R is 2^256. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe2p256m2p224a2p192a2p96m1_montmul
.type fe2p256m2p224a2p192a2p96m1_montmul, %function
fe2p256m2p224a2p192a2p96m1_montmul:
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

// Cancel a low word. Carry x3 belongs to the next window's highest word.
slothy_zone2_begin:
    ldr x<digit>, [sp, #0] // @slothy:reads=[scratch_word0]
    lsl x<delta0>, x<digit>, #32
    lsr x<delta1>, x<digit>, #32
    subs x<delta2>, x<digit>, x<delta0>
    sbc x<delta3>, x<digit>, x<delta1>
    ldr x<word>, [sp, #8] // @slothy:reads=[scratch_word1]
    adds x<word>, x<word>, x<delta0>
    str x<word>, [sp, #8] // @slothy:writes=[scratch_word1]
    ldr x<word>, [sp, #16] // @slothy:reads=[scratch_word2]
    adcs x<word>, x<word>, x<delta1>
    str x<word>, [sp, #16] // @slothy:writes=[scratch_word2]
    ldr x<word>, [sp, #24] // @slothy:reads=[scratch_word3]
    adcs x<word>, x<word>, x<delta2>
    str x<word>, [sp, #24] // @slothy:writes=[scratch_word3]
    ldr x<word>, [sp, #32] // @slothy:reads=[scratch_word4]
    adcs x<word>, x<word>, x<delta3>
    str x<word>, [sp, #32] // @slothy:writes=[scratch_word4]
    cset x3, cs
    ldr x<digit>, [sp, #8] // @slothy:reads=[scratch_word1]
    lsl x<delta0>, x<digit>, #32
    lsr x<delta1>, x<digit>, #32
    subs x<delta2>, x<digit>, x<delta0>
    sbc x<delta3>, x<digit>, x<delta1>
    add x<delta3>, x<delta3>, x3
    ldr x<word>, [sp, #16] // @slothy:reads=[scratch_word2]
    adds x<word>, x<word>, x<delta0>
    str x<word>, [sp, #16] // @slothy:writes=[scratch_word2]
    ldr x<word>, [sp, #24] // @slothy:reads=[scratch_word3]
    adcs x<word>, x<word>, x<delta1>
    str x<word>, [sp, #24] // @slothy:writes=[scratch_word3]
    ldr x<word>, [sp, #32] // @slothy:reads=[scratch_word4]
    adcs x<word>, x<word>, x<delta2>
    str x<word>, [sp, #32] // @slothy:writes=[scratch_word4]
    ldr x<word>, [sp, #40] // @slothy:reads=[scratch_word5]
    adcs x<word>, x<word>, x<delta3>
    str x<word>, [sp, #40] // @slothy:writes=[scratch_word5]
    cset x3, cs
    ldr x<digit>, [sp, #16] // @slothy:reads=[scratch_word2]
    lsl x<delta0>, x<digit>, #32
    lsr x<delta1>, x<digit>, #32
    subs x<delta2>, x<digit>, x<delta0>
    sbc x<delta3>, x<digit>, x<delta1>
    add x<delta3>, x<delta3>, x3
    ldr x<word>, [sp, #24] // @slothy:reads=[scratch_word3]
    adds x<word>, x<word>, x<delta0>
    str x<word>, [sp, #24] // @slothy:writes=[scratch_word3]
    ldr x<word>, [sp, #32] // @slothy:reads=[scratch_word4]
    adcs x<word>, x<word>, x<delta1>
    str x<word>, [sp, #32] // @slothy:writes=[scratch_word4]
    ldr x<word>, [sp, #40] // @slothy:reads=[scratch_word5]
    adcs x<word>, x<word>, x<delta2>
    str x<word>, [sp, #40] // @slothy:writes=[scratch_word5]
    ldr x<word>, [sp, #48] // @slothy:reads=[scratch_word6]
    adcs x<word>, x<word>, x<delta3>
    str x<word>, [sp, #48] // @slothy:writes=[scratch_word6]
    cset x3, cs
    ldr x<digit>, [sp, #24] // @slothy:reads=[scratch_word3]
    lsl x<delta0>, x<digit>, #32
    lsr x<delta1>, x<digit>, #32
    subs x<delta2>, x<digit>, x<delta0>
    sbc x<delta3>, x<digit>, x<delta1>
    add x<delta3>, x<delta3>, x3
    ldr x<word>, [sp, #32] // @slothy:reads=[scratch_word4]
    adds x<word>, x<word>, x<delta0>
    str x<word>, [sp, #32] // @slothy:writes=[scratch_word4]
    ldr x<word>, [sp, #40] // @slothy:reads=[scratch_word5]
    adcs x<word>, x<word>, x<delta1>
    str x<word>, [sp, #40] // @slothy:writes=[scratch_word5]
    ldr x<word>, [sp, #48] // @slothy:reads=[scratch_word6]
    adcs x<word>, x<word>, x<delta2>
    str x<word>, [sp, #48] // @slothy:writes=[scratch_word6]
    ldr x<word>, [sp, #56] // @slothy:reads=[scratch_word7]
    adcs x<word>, x<word>, x<delta3>
    str x<word>, [sp, #56] // @slothy:writes=[scratch_word7]
    cset x3, cs
slothy_zone2_end:

// Subtract p across n+1 words and select the canonical representative.
slothy_zone3_begin:
    ldr x<original>, [sp, #32] // @slothy:reads=[scratch_word4]
    mov x<modulus>, #0xffffffffffffffff
    subs x<reduced0>, x<original>, x<modulus>
    ldr x<original>, [sp, #40] // @slothy:reads=[scratch_word5]
    mov x<modulus>, #0xffffffff
    sbcs x<reduced1>, x<original>, x<modulus>
    ldr x<original>, [sp, #48] // @slothy:reads=[scratch_word6]
    mov x<modulus>, #0x0
    sbcs x<reduced2>, x<original>, x<modulus>
    ldr x<original>, [sp, #56] // @slothy:reads=[scratch_word7]
    mov x<modulus>, #0xffffffff00000001
    sbcs x<reduced3>, x<original>, x<modulus>
    sbcs x<discard>, x3, xzr
    ldr x<original>, [sp, #32] // @slothy:reads=[scratch_word4]
    csel x<result>, x<reduced0>, x<original>, cs
    str x<result>, [x0, #0] // @slothy:writes=[field_buffers]
    ldr x<original>, [sp, #40] // @slothy:reads=[scratch_word5]
    csel x<result>, x<reduced1>, x<original>, cs
    str x<result>, [x0, #8] // @slothy:writes=[field_buffers]
    ldr x<original>, [sp, #48] // @slothy:reads=[scratch_word6]
    csel x<result>, x<reduced2>, x<original>, cs
    str x<result>, [x0, #16] // @slothy:writes=[field_buffers]
    ldr x<original>, [sp, #56] // @slothy:reads=[scratch_word7]
    csel x<result>, x<reduced3>, x<original>, cs
    str x<result>, [x0, #24] // @slothy:writes=[field_buffers]
slothy_zone3_end:

    add sp, sp, #64
    ret
.size fe2p256m2p224a2p192a2p96m1_montmul, .-fe2p256m2p224a2p192a2p96m1_montmul
.section .note.GNU-stack,"",%progbits
