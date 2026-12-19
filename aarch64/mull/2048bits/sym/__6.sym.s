// @id: mull_2048bits__6
// @tags: comba, scalar, karatsuba, radix128, compact-workspace
// @parent: mull_2048bits__0
// @note: Radix-128 Comba with compact subtractive three-product leaves.
// @region-live-gprs: x3, x4, x5, x6, x7

// ABI: x0 = out[64], x1 = a[32], x2 = b[32]. Inputs are preserved.
.text
.p2align 6
.global mul2048
.type mul2048, %function
mul2048:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone0_begin:
    mov x3, #0
    mov x4, #0
    mov x5, #0
    mov x6, #0
    mov x7, #0
    ldp x<w0>, x<w1>, [x1, #0]
    ldp x<w2>, x<w3>, [x2, #0]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    stp x3, x4, [x0, #0]
    mov x3, x5
    mov x4, x6
    mov x5, x7
    mov x6, #0
    mov x7, #0
slothy_zone0_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone1_begin:
    ldp x<w0>, x<w1>, [x1, #0]
    ldp x<w2>, x<w3>, [x2, #16]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #16]
    ldp x<w2>, x<w3>, [x2, #0]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    stp x3, x4, [x0, #16]
    mov x3, x5
    mov x4, x6
    mov x5, x7
    mov x6, #0
    mov x7, #0
slothy_zone1_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone2_begin:
    ldp x<w0>, x<w1>, [x1, #0]
    ldp x<w2>, x<w3>, [x2, #32]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #16]
    ldp x<w2>, x<w3>, [x2, #16]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #32]
    ldp x<w2>, x<w3>, [x2, #0]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    stp x3, x4, [x0, #32]
    mov x3, x5
    mov x4, x6
    mov x5, x7
    mov x6, #0
    mov x7, #0
slothy_zone2_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone3_begin:
    ldp x<w0>, x<w1>, [x1, #0]
    ldp x<w2>, x<w3>, [x2, #48]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #16]
    ldp x<w2>, x<w3>, [x2, #32]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #32]
    ldp x<w2>, x<w3>, [x2, #16]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone3_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone4_begin:
    ldp x<w0>, x<w1>, [x1, #48]
    ldp x<w2>, x<w3>, [x2, #0]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    stp x3, x4, [x0, #48]
    mov x3, x5
    mov x4, x6
    mov x5, x7
    mov x6, #0
    mov x7, #0
slothy_zone4_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone5_begin:
    ldp x<w0>, x<w1>, [x1, #0]
    ldp x<w2>, x<w3>, [x2, #64]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #16]
    ldp x<w2>, x<w3>, [x2, #48]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #32]
    ldp x<w2>, x<w3>, [x2, #32]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone5_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone6_begin:
    ldp x<w0>, x<w1>, [x1, #48]
    ldp x<w2>, x<w3>, [x2, #16]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #64]
    ldp x<w2>, x<w3>, [x2, #0]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    stp x3, x4, [x0, #64]
    mov x3, x5
    mov x4, x6
    mov x5, x7
    mov x6, #0
    mov x7, #0
slothy_zone6_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone7_begin:
    ldp x<w0>, x<w1>, [x1, #0]
    ldp x<w2>, x<w3>, [x2, #80]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #16]
    ldp x<w2>, x<w3>, [x2, #64]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #32]
    ldp x<w2>, x<w3>, [x2, #48]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone7_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone8_begin:
    ldp x<w0>, x<w1>, [x1, #48]
    ldp x<w2>, x<w3>, [x2, #32]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #64]
    ldp x<w2>, x<w3>, [x2, #16]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #80]
    ldp x<w2>, x<w3>, [x2, #0]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    stp x3, x4, [x0, #80]
    mov x3, x5
    mov x4, x6
    mov x5, x7
    mov x6, #0
    mov x7, #0
slothy_zone8_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone9_begin:
    ldp x<w0>, x<w1>, [x1, #0]
    ldp x<w2>, x<w3>, [x2, #96]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #16]
    ldp x<w2>, x<w3>, [x2, #80]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #32]
    ldp x<w2>, x<w3>, [x2, #64]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone9_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone10_begin:
    ldp x<w0>, x<w1>, [x1, #48]
    ldp x<w2>, x<w3>, [x2, #48]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #64]
    ldp x<w2>, x<w3>, [x2, #32]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #80]
    ldp x<w2>, x<w3>, [x2, #16]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone10_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone11_begin:
    ldp x<w0>, x<w1>, [x1, #96]
    ldp x<w2>, x<w3>, [x2, #0]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    stp x3, x4, [x0, #96]
    mov x3, x5
    mov x4, x6
    mov x5, x7
    mov x6, #0
    mov x7, #0
slothy_zone11_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone12_begin:
    ldp x<w0>, x<w1>, [x1, #0]
    ldp x<w2>, x<w3>, [x2, #112]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #16]
    ldp x<w2>, x<w3>, [x2, #96]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #32]
    ldp x<w2>, x<w3>, [x2, #80]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone12_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone13_begin:
    ldp x<w0>, x<w1>, [x1, #48]
    ldp x<w2>, x<w3>, [x2, #64]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #64]
    ldp x<w2>, x<w3>, [x2, #48]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #80]
    ldp x<w2>, x<w3>, [x2, #32]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone13_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone14_begin:
    ldp x<w0>, x<w1>, [x1, #96]
    ldp x<w2>, x<w3>, [x2, #16]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #112]
    ldp x<w2>, x<w3>, [x2, #0]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    stp x3, x4, [x0, #112]
    mov x3, x5
    mov x4, x6
    mov x5, x7
    mov x6, #0
    mov x7, #0
slothy_zone14_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone15_begin:
    ldp x<w0>, x<w1>, [x1, #0]
    ldp x<w2>, x<w3>, [x2, #128]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #16]
    ldp x<w2>, x<w3>, [x2, #112]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #32]
    ldp x<w2>, x<w3>, [x2, #96]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone15_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone16_begin:
    ldp x<w0>, x<w1>, [x1, #48]
    ldp x<w2>, x<w3>, [x2, #80]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #64]
    ldp x<w2>, x<w3>, [x2, #64]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #80]
    ldp x<w2>, x<w3>, [x2, #48]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone16_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone17_begin:
    ldp x<w0>, x<w1>, [x1, #96]
    ldp x<w2>, x<w3>, [x2, #32]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #112]
    ldp x<w2>, x<w3>, [x2, #16]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #128]
    ldp x<w2>, x<w3>, [x2, #0]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    stp x3, x4, [x0, #128]
    mov x3, x5
    mov x4, x6
    mov x5, x7
    mov x6, #0
    mov x7, #0
slothy_zone17_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone18_begin:
    ldp x<w0>, x<w1>, [x1, #0]
    ldp x<w2>, x<w3>, [x2, #144]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #16]
    ldp x<w2>, x<w3>, [x2, #128]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #32]
    ldp x<w2>, x<w3>, [x2, #112]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone18_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone19_begin:
    ldp x<w0>, x<w1>, [x1, #48]
    ldp x<w2>, x<w3>, [x2, #96]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #64]
    ldp x<w2>, x<w3>, [x2, #80]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #80]
    ldp x<w2>, x<w3>, [x2, #64]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone19_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone20_begin:
    ldp x<w0>, x<w1>, [x1, #96]
    ldp x<w2>, x<w3>, [x2, #48]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #112]
    ldp x<w2>, x<w3>, [x2, #32]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #128]
    ldp x<w2>, x<w3>, [x2, #16]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone20_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone21_begin:
    ldp x<w0>, x<w1>, [x1, #144]
    ldp x<w2>, x<w3>, [x2, #0]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    stp x3, x4, [x0, #144]
    mov x3, x5
    mov x4, x6
    mov x5, x7
    mov x6, #0
    mov x7, #0
slothy_zone21_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone22_begin:
    ldp x<w0>, x<w1>, [x1, #0]
    ldp x<w2>, x<w3>, [x2, #160]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #16]
    ldp x<w2>, x<w3>, [x2, #144]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #32]
    ldp x<w2>, x<w3>, [x2, #128]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone22_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone23_begin:
    ldp x<w0>, x<w1>, [x1, #48]
    ldp x<w2>, x<w3>, [x2, #112]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #64]
    ldp x<w2>, x<w3>, [x2, #96]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #80]
    ldp x<w2>, x<w3>, [x2, #80]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone23_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone24_begin:
    ldp x<w0>, x<w1>, [x1, #96]
    ldp x<w2>, x<w3>, [x2, #64]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #112]
    ldp x<w2>, x<w3>, [x2, #48]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #128]
    ldp x<w2>, x<w3>, [x2, #32]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone24_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone25_begin:
    ldp x<w0>, x<w1>, [x1, #144]
    ldp x<w2>, x<w3>, [x2, #16]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #160]
    ldp x<w2>, x<w3>, [x2, #0]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    stp x3, x4, [x0, #160]
    mov x3, x5
    mov x4, x6
    mov x5, x7
    mov x6, #0
    mov x7, #0
slothy_zone25_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone26_begin:
    ldp x<w0>, x<w1>, [x1, #0]
    ldp x<w2>, x<w3>, [x2, #176]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #16]
    ldp x<w2>, x<w3>, [x2, #160]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #32]
    ldp x<w2>, x<w3>, [x2, #144]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone26_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone27_begin:
    ldp x<w0>, x<w1>, [x1, #48]
    ldp x<w2>, x<w3>, [x2, #128]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #64]
    ldp x<w2>, x<w3>, [x2, #112]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #80]
    ldp x<w2>, x<w3>, [x2, #96]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone27_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone28_begin:
    ldp x<w0>, x<w1>, [x1, #96]
    ldp x<w2>, x<w3>, [x2, #80]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #112]
    ldp x<w2>, x<w3>, [x2, #64]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #128]
    ldp x<w2>, x<w3>, [x2, #48]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone28_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone29_begin:
    ldp x<w0>, x<w1>, [x1, #144]
    ldp x<w2>, x<w3>, [x2, #32]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #160]
    ldp x<w2>, x<w3>, [x2, #16]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #176]
    ldp x<w2>, x<w3>, [x2, #0]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    stp x3, x4, [x0, #176]
    mov x3, x5
    mov x4, x6
    mov x5, x7
    mov x6, #0
    mov x7, #0
slothy_zone29_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone30_begin:
    ldp x<w0>, x<w1>, [x1, #0]
    ldp x<w2>, x<w3>, [x2, #192]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #16]
    ldp x<w2>, x<w3>, [x2, #176]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #32]
    ldp x<w2>, x<w3>, [x2, #160]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone30_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone31_begin:
    ldp x<w0>, x<w1>, [x1, #48]
    ldp x<w2>, x<w3>, [x2, #144]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #64]
    ldp x<w2>, x<w3>, [x2, #128]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #80]
    ldp x<w2>, x<w3>, [x2, #112]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone31_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone32_begin:
    ldp x<w0>, x<w1>, [x1, #96]
    ldp x<w2>, x<w3>, [x2, #96]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #112]
    ldp x<w2>, x<w3>, [x2, #80]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #128]
    ldp x<w2>, x<w3>, [x2, #64]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone32_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone33_begin:
    ldp x<w0>, x<w1>, [x1, #144]
    ldp x<w2>, x<w3>, [x2, #48]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #160]
    ldp x<w2>, x<w3>, [x2, #32]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #176]
    ldp x<w2>, x<w3>, [x2, #16]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone33_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone34_begin:
    ldp x<w0>, x<w1>, [x1, #192]
    ldp x<w2>, x<w3>, [x2, #0]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    stp x3, x4, [x0, #192]
    mov x3, x5
    mov x4, x6
    mov x5, x7
    mov x6, #0
    mov x7, #0
slothy_zone34_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone35_begin:
    ldp x<w0>, x<w1>, [x1, #0]
    ldp x<w2>, x<w3>, [x2, #208]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #16]
    ldp x<w2>, x<w3>, [x2, #192]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #32]
    ldp x<w2>, x<w3>, [x2, #176]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone35_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone36_begin:
    ldp x<w0>, x<w1>, [x1, #48]
    ldp x<w2>, x<w3>, [x2, #160]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #64]
    ldp x<w2>, x<w3>, [x2, #144]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #80]
    ldp x<w2>, x<w3>, [x2, #128]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone36_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone37_begin:
    ldp x<w0>, x<w1>, [x1, #96]
    ldp x<w2>, x<w3>, [x2, #112]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #112]
    ldp x<w2>, x<w3>, [x2, #96]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #128]
    ldp x<w2>, x<w3>, [x2, #80]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone37_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone38_begin:
    ldp x<w0>, x<w1>, [x1, #144]
    ldp x<w2>, x<w3>, [x2, #64]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #160]
    ldp x<w2>, x<w3>, [x2, #48]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #176]
    ldp x<w2>, x<w3>, [x2, #32]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone38_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone39_begin:
    ldp x<w0>, x<w1>, [x1, #192]
    ldp x<w2>, x<w3>, [x2, #16]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #208]
    ldp x<w2>, x<w3>, [x2, #0]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    stp x3, x4, [x0, #208]
    mov x3, x5
    mov x4, x6
    mov x5, x7
    mov x6, #0
    mov x7, #0
slothy_zone39_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone40_begin:
    ldp x<w0>, x<w1>, [x1, #0]
    ldp x<w2>, x<w3>, [x2, #224]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #16]
    ldp x<w2>, x<w3>, [x2, #208]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #32]
    ldp x<w2>, x<w3>, [x2, #192]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone40_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone41_begin:
    ldp x<w0>, x<w1>, [x1, #48]
    ldp x<w2>, x<w3>, [x2, #176]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #64]
    ldp x<w2>, x<w3>, [x2, #160]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #80]
    ldp x<w2>, x<w3>, [x2, #144]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone41_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone42_begin:
    ldp x<w0>, x<w1>, [x1, #96]
    ldp x<w2>, x<w3>, [x2, #128]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #112]
    ldp x<w2>, x<w3>, [x2, #112]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #128]
    ldp x<w2>, x<w3>, [x2, #96]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone42_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone43_begin:
    ldp x<w0>, x<w1>, [x1, #144]
    ldp x<w2>, x<w3>, [x2, #80]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #160]
    ldp x<w2>, x<w3>, [x2, #64]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #176]
    ldp x<w2>, x<w3>, [x2, #48]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone43_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone44_begin:
    ldp x<w0>, x<w1>, [x1, #192]
    ldp x<w2>, x<w3>, [x2, #32]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #208]
    ldp x<w2>, x<w3>, [x2, #16]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #224]
    ldp x<w2>, x<w3>, [x2, #0]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    stp x3, x4, [x0, #224]
    mov x3, x5
    mov x4, x6
    mov x5, x7
    mov x6, #0
    mov x7, #0
slothy_zone44_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone45_begin:
    ldp x<w0>, x<w1>, [x1, #0]
    ldp x<w2>, x<w3>, [x2, #240]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #16]
    ldp x<w2>, x<w3>, [x2, #224]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #32]
    ldp x<w2>, x<w3>, [x2, #208]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone45_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone46_begin:
    ldp x<w0>, x<w1>, [x1, #48]
    ldp x<w2>, x<w3>, [x2, #192]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #64]
    ldp x<w2>, x<w3>, [x2, #176]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #80]
    ldp x<w2>, x<w3>, [x2, #160]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone46_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone47_begin:
    ldp x<w0>, x<w1>, [x1, #96]
    ldp x<w2>, x<w3>, [x2, #144]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #112]
    ldp x<w2>, x<w3>, [x2, #128]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #128]
    ldp x<w2>, x<w3>, [x2, #112]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone47_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone48_begin:
    ldp x<w0>, x<w1>, [x1, #144]
    ldp x<w2>, x<w3>, [x2, #96]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #160]
    ldp x<w2>, x<w3>, [x2, #80]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #176]
    ldp x<w2>, x<w3>, [x2, #64]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone48_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone49_begin:
    ldp x<w0>, x<w1>, [x1, #192]
    ldp x<w2>, x<w3>, [x2, #48]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #208]
    ldp x<w2>, x<w3>, [x2, #32]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #224]
    ldp x<w2>, x<w3>, [x2, #16]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone49_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone50_begin:
    ldp x<w0>, x<w1>, [x1, #240]
    ldp x<w2>, x<w3>, [x2, #0]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    stp x3, x4, [x0, #240]
    mov x3, x5
    mov x4, x6
    mov x5, x7
    mov x6, #0
    mov x7, #0
slothy_zone50_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone51_begin:
    ldp x<w0>, x<w1>, [x1, #16]
    ldp x<w2>, x<w3>, [x2, #240]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #32]
    ldp x<w2>, x<w3>, [x2, #224]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #48]
    ldp x<w2>, x<w3>, [x2, #208]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone51_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone52_begin:
    ldp x<w0>, x<w1>, [x1, #64]
    ldp x<w2>, x<w3>, [x2, #192]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #80]
    ldp x<w2>, x<w3>, [x2, #176]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #96]
    ldp x<w2>, x<w3>, [x2, #160]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone52_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone53_begin:
    ldp x<w0>, x<w1>, [x1, #112]
    ldp x<w2>, x<w3>, [x2, #144]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #128]
    ldp x<w2>, x<w3>, [x2, #128]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #144]
    ldp x<w2>, x<w3>, [x2, #112]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone53_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone54_begin:
    ldp x<w0>, x<w1>, [x1, #160]
    ldp x<w2>, x<w3>, [x2, #96]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #176]
    ldp x<w2>, x<w3>, [x2, #80]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #192]
    ldp x<w2>, x<w3>, [x2, #64]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone54_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone55_begin:
    ldp x<w0>, x<w1>, [x1, #208]
    ldp x<w2>, x<w3>, [x2, #48]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #224]
    ldp x<w2>, x<w3>, [x2, #32]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #240]
    ldp x<w2>, x<w3>, [x2, #16]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    stp x3, x4, [x0, #256]
    mov x3, x5
    mov x4, x6
    mov x5, x7
    mov x6, #0
    mov x7, #0
slothy_zone55_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone56_begin:
    ldp x<w0>, x<w1>, [x1, #32]
    ldp x<w2>, x<w3>, [x2, #240]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #48]
    ldp x<w2>, x<w3>, [x2, #224]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #64]
    ldp x<w2>, x<w3>, [x2, #208]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone56_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone57_begin:
    ldp x<w0>, x<w1>, [x1, #80]
    ldp x<w2>, x<w3>, [x2, #192]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #96]
    ldp x<w2>, x<w3>, [x2, #176]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #112]
    ldp x<w2>, x<w3>, [x2, #160]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone57_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone58_begin:
    ldp x<w0>, x<w1>, [x1, #128]
    ldp x<w2>, x<w3>, [x2, #144]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #144]
    ldp x<w2>, x<w3>, [x2, #128]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #160]
    ldp x<w2>, x<w3>, [x2, #112]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone58_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone59_begin:
    ldp x<w0>, x<w1>, [x1, #176]
    ldp x<w2>, x<w3>, [x2, #96]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #192]
    ldp x<w2>, x<w3>, [x2, #80]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #208]
    ldp x<w2>, x<w3>, [x2, #64]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone59_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone60_begin:
    ldp x<w0>, x<w1>, [x1, #224]
    ldp x<w2>, x<w3>, [x2, #48]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #240]
    ldp x<w2>, x<w3>, [x2, #32]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    stp x3, x4, [x0, #272]
    mov x3, x5
    mov x4, x6
    mov x5, x7
    mov x6, #0
    mov x7, #0
slothy_zone60_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone61_begin:
    ldp x<w0>, x<w1>, [x1, #48]
    ldp x<w2>, x<w3>, [x2, #240]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #64]
    ldp x<w2>, x<w3>, [x2, #224]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #80]
    ldp x<w2>, x<w3>, [x2, #208]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone61_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone62_begin:
    ldp x<w0>, x<w1>, [x1, #96]
    ldp x<w2>, x<w3>, [x2, #192]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #112]
    ldp x<w2>, x<w3>, [x2, #176]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #128]
    ldp x<w2>, x<w3>, [x2, #160]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone62_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone63_begin:
    ldp x<w0>, x<w1>, [x1, #144]
    ldp x<w2>, x<w3>, [x2, #144]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #160]
    ldp x<w2>, x<w3>, [x2, #128]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #176]
    ldp x<w2>, x<w3>, [x2, #112]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone63_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone64_begin:
    ldp x<w0>, x<w1>, [x1, #192]
    ldp x<w2>, x<w3>, [x2, #96]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #208]
    ldp x<w2>, x<w3>, [x2, #80]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #224]
    ldp x<w2>, x<w3>, [x2, #64]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone64_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone65_begin:
    ldp x<w0>, x<w1>, [x1, #240]
    ldp x<w2>, x<w3>, [x2, #48]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    stp x3, x4, [x0, #288]
    mov x3, x5
    mov x4, x6
    mov x5, x7
    mov x6, #0
    mov x7, #0
slothy_zone65_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone66_begin:
    ldp x<w0>, x<w1>, [x1, #64]
    ldp x<w2>, x<w3>, [x2, #240]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #80]
    ldp x<w2>, x<w3>, [x2, #224]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #96]
    ldp x<w2>, x<w3>, [x2, #208]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone66_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone67_begin:
    ldp x<w0>, x<w1>, [x1, #112]
    ldp x<w2>, x<w3>, [x2, #192]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #128]
    ldp x<w2>, x<w3>, [x2, #176]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #144]
    ldp x<w2>, x<w3>, [x2, #160]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone67_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone68_begin:
    ldp x<w0>, x<w1>, [x1, #160]
    ldp x<w2>, x<w3>, [x2, #144]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #176]
    ldp x<w2>, x<w3>, [x2, #128]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #192]
    ldp x<w2>, x<w3>, [x2, #112]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone68_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone69_begin:
    ldp x<w0>, x<w1>, [x1, #208]
    ldp x<w2>, x<w3>, [x2, #96]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #224]
    ldp x<w2>, x<w3>, [x2, #80]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #240]
    ldp x<w2>, x<w3>, [x2, #64]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    stp x3, x4, [x0, #304]
    mov x3, x5
    mov x4, x6
    mov x5, x7
    mov x6, #0
    mov x7, #0
slothy_zone69_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone70_begin:
    ldp x<w0>, x<w1>, [x1, #80]
    ldp x<w2>, x<w3>, [x2, #240]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #96]
    ldp x<w2>, x<w3>, [x2, #224]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #112]
    ldp x<w2>, x<w3>, [x2, #208]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone70_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone71_begin:
    ldp x<w0>, x<w1>, [x1, #128]
    ldp x<w2>, x<w3>, [x2, #192]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #144]
    ldp x<w2>, x<w3>, [x2, #176]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #160]
    ldp x<w2>, x<w3>, [x2, #160]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone71_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone72_begin:
    ldp x<w0>, x<w1>, [x1, #176]
    ldp x<w2>, x<w3>, [x2, #144]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #192]
    ldp x<w2>, x<w3>, [x2, #128]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #208]
    ldp x<w2>, x<w3>, [x2, #112]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone72_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone73_begin:
    ldp x<w0>, x<w1>, [x1, #224]
    ldp x<w2>, x<w3>, [x2, #96]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #240]
    ldp x<w2>, x<w3>, [x2, #80]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    stp x3, x4, [x0, #320]
    mov x3, x5
    mov x4, x6
    mov x5, x7
    mov x6, #0
    mov x7, #0
slothy_zone73_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone74_begin:
    ldp x<w0>, x<w1>, [x1, #96]
    ldp x<w2>, x<w3>, [x2, #240]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #112]
    ldp x<w2>, x<w3>, [x2, #224]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #128]
    ldp x<w2>, x<w3>, [x2, #208]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone74_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone75_begin:
    ldp x<w0>, x<w1>, [x1, #144]
    ldp x<w2>, x<w3>, [x2, #192]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #160]
    ldp x<w2>, x<w3>, [x2, #176]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #176]
    ldp x<w2>, x<w3>, [x2, #160]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone75_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone76_begin:
    ldp x<w0>, x<w1>, [x1, #192]
    ldp x<w2>, x<w3>, [x2, #144]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #208]
    ldp x<w2>, x<w3>, [x2, #128]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #224]
    ldp x<w2>, x<w3>, [x2, #112]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone76_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone77_begin:
    ldp x<w0>, x<w1>, [x1, #240]
    ldp x<w2>, x<w3>, [x2, #96]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    stp x3, x4, [x0, #336]
    mov x3, x5
    mov x4, x6
    mov x5, x7
    mov x6, #0
    mov x7, #0
slothy_zone77_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone78_begin:
    ldp x<w0>, x<w1>, [x1, #112]
    ldp x<w2>, x<w3>, [x2, #240]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #128]
    ldp x<w2>, x<w3>, [x2, #224]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #144]
    ldp x<w2>, x<w3>, [x2, #208]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone78_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone79_begin:
    ldp x<w0>, x<w1>, [x1, #160]
    ldp x<w2>, x<w3>, [x2, #192]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #176]
    ldp x<w2>, x<w3>, [x2, #176]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #192]
    ldp x<w2>, x<w3>, [x2, #160]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone79_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone80_begin:
    ldp x<w0>, x<w1>, [x1, #208]
    ldp x<w2>, x<w3>, [x2, #144]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #224]
    ldp x<w2>, x<w3>, [x2, #128]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #240]
    ldp x<w2>, x<w3>, [x2, #112]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    stp x3, x4, [x0, #352]
    mov x3, x5
    mov x4, x6
    mov x5, x7
    mov x6, #0
    mov x7, #0
slothy_zone80_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone81_begin:
    ldp x<w0>, x<w1>, [x1, #128]
    ldp x<w2>, x<w3>, [x2, #240]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #144]
    ldp x<w2>, x<w3>, [x2, #224]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #160]
    ldp x<w2>, x<w3>, [x2, #208]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone81_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone82_begin:
    ldp x<w0>, x<w1>, [x1, #176]
    ldp x<w2>, x<w3>, [x2, #192]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #192]
    ldp x<w2>, x<w3>, [x2, #176]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #208]
    ldp x<w2>, x<w3>, [x2, #160]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone82_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone83_begin:
    ldp x<w0>, x<w1>, [x1, #224]
    ldp x<w2>, x<w3>, [x2, #144]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #240]
    ldp x<w2>, x<w3>, [x2, #128]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    stp x3, x4, [x0, #368]
    mov x3, x5
    mov x4, x6
    mov x5, x7
    mov x6, #0
    mov x7, #0
slothy_zone83_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone84_begin:
    ldp x<w0>, x<w1>, [x1, #144]
    ldp x<w2>, x<w3>, [x2, #240]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #160]
    ldp x<w2>, x<w3>, [x2, #224]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #176]
    ldp x<w2>, x<w3>, [x2, #208]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone84_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone85_begin:
    ldp x<w0>, x<w1>, [x1, #192]
    ldp x<w2>, x<w3>, [x2, #192]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #208]
    ldp x<w2>, x<w3>, [x2, #176]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #224]
    ldp x<w2>, x<w3>, [x2, #160]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone85_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone86_begin:
    ldp x<w0>, x<w1>, [x1, #240]
    ldp x<w2>, x<w3>, [x2, #144]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    stp x3, x4, [x0, #384]
    mov x3, x5
    mov x4, x6
    mov x5, x7
    mov x6, #0
    mov x7, #0
slothy_zone86_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone87_begin:
    ldp x<w0>, x<w1>, [x1, #160]
    ldp x<w2>, x<w3>, [x2, #240]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #176]
    ldp x<w2>, x<w3>, [x2, #224]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #192]
    ldp x<w2>, x<w3>, [x2, #208]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone87_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone88_begin:
    ldp x<w0>, x<w1>, [x1, #208]
    ldp x<w2>, x<w3>, [x2, #192]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #224]
    ldp x<w2>, x<w3>, [x2, #176]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #240]
    ldp x<w2>, x<w3>, [x2, #160]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    stp x3, x4, [x0, #400]
    mov x3, x5
    mov x4, x6
    mov x5, x7
    mov x6, #0
    mov x7, #0
slothy_zone88_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone89_begin:
    ldp x<w0>, x<w1>, [x1, #176]
    ldp x<w2>, x<w3>, [x2, #240]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #192]
    ldp x<w2>, x<w3>, [x2, #224]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #208]
    ldp x<w2>, x<w3>, [x2, #208]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone89_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone90_begin:
    ldp x<w0>, x<w1>, [x1, #224]
    ldp x<w2>, x<w3>, [x2, #192]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #240]
    ldp x<w2>, x<w3>, [x2, #176]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    stp x3, x4, [x0, #416]
    mov x3, x5
    mov x4, x6
    mov x5, x7
    mov x6, #0
    mov x7, #0
slothy_zone90_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone91_begin:
    ldp x<w0>, x<w1>, [x1, #192]
    ldp x<w2>, x<w3>, [x2, #240]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #208]
    ldp x<w2>, x<w3>, [x2, #224]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #224]
    ldp x<w2>, x<w3>, [x2, #208]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
slothy_zone91_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone92_begin:
    ldp x<w0>, x<w1>, [x1, #240]
    ldp x<w2>, x<w3>, [x2, #192]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    stp x3, x4, [x0, #432]
    mov x3, x5
    mov x4, x6
    mov x5, x7
    mov x6, #0
    mov x7, #0
slothy_zone92_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone93_begin:
    ldp x<w0>, x<w1>, [x1, #208]
    ldp x<w2>, x<w3>, [x2, #240]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #224]
    ldp x<w2>, x<w3>, [x2, #224]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #240]
    ldp x<w2>, x<w3>, [x2, #208]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    stp x3, x4, [x0, #448]
    mov x3, x5
    mov x4, x6
    mov x5, x7
    mov x6, #0
    mov x7, #0
slothy_zone93_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone94_begin:
    ldp x<w0>, x<w1>, [x1, #224]
    ldp x<w2>, x<w3>, [x2, #240]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    ldp x<w0>, x<w1>, [x1, #240]
    ldp x<w2>, x<w3>, [x2, #224]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    stp x3, x4, [x0, #464]
    mov x3, x5
    mov x4, x6
    mov x5, x7
    mov x6, #0
    mov x7, #0
slothy_zone94_end:

    // Accumulate 128-bit radix columns with three-product leaves.
slothy_zone95_begin:
    ldp x<w0>, x<w1>, [x1, #240]
    ldp x<w2>, x<w3>, [x2, #240]
    mul x<w4>, x<w0>, x<w2>
    umulh x<w5>, x<w0>, x<w2>
    mul x<w6>, x<w1>, x<w3>
    umulh x<w7>, x<w1>, x<w3>
    subs x<w0>, x<w1>, x<w0>
    csetm x<w8>, cc
    cneg x<w0>, x<w0>, cc
    subs x<w2>, x<w3>, x<w2>
    csetm x<w9>, cc
    cneg x<w2>, x<w2>, cc
    eon x<w8>, x<w8>, x<w9>
    mul x<w1>, x<w0>, x<w2>
    umulh x<w3>, x<w0>, x<w2>
    eor x<w1>, x<w1>, x<w8>
    eor x<w3>, x<w3>, x<w8>
    and x<w9>, x<w8>, #1
    adds x<w1>, x<w1>, x<w9>
    adcs x<w3>, x<w3>, xzr
    adc x<w9>, x<w8>, xzr
    adds x<w1>, x<w1>, x<w4>
    adcs x<w3>, x<w3>, x<w5>
    adc x<w9>, x<w9>, xzr
    adds x<w1>, x<w1>, x<w6>
    adcs x<w3>, x<w3>, x<w7>
    adc x<w9>, x<w9>, xzr
    adds x<w5>, x<w5>, x<w1>
    adcs x<w6>, x<w6>, x<w3>
    adc x<w7>, x<w7>, x<w9>
    adds x3, x3, x<w4>
    adcs x4, x4, x<w5>
    adcs x5, x5, x<w6>
    adcs x6, x6, x<w7>
    adc x7, x7, xzr
    stp x3, x4, [x0, #480]
    stp x5, x6, [x0, #496]
slothy_zone95_end:
    ret
.size mul2048, .-mul2048
.section .note.GNU-stack,"",%progbits
