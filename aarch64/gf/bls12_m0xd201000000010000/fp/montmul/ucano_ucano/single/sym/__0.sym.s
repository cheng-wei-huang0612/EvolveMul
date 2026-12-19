// @id: gf_bls12_m0xd201000000010000_fp_montmul__0
// @tags: bls12-381, fp, montmul, ucano-ucano
// @parent:
// @note: Six CIOS rows. Each row adds a digit product and cancels its low limb.
// @frame-bytes: 64

// ABI: x0 = out, x1 = a, x2 = b. Each buffer holds 1 canonical 6-limb Montgomery coefficient.
// R = 2^384. Exact aliases are supported. Other buffer pairs must be disjoint.
// x19-x24 hold p, x25 holds -1/p modulo 2^64. x18 is never used.

.text
.p2align 4
.global febls12_m0xd201000000010000_montmul
.type febls12_m0xd201000000010000_montmul, %function
febls12_m0xd201000000010000_montmul:
    sub sp, sp, #64
    stp x19, x20, [sp, #0]
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    adrp x16, .Lconstants
    add x16, x16, :lo12:.Lconstants
    ldp x19, x20, [x16, #0]
    ldp x21, x22, [x16, #16]
    ldp x23, x24, [x16, #32]
    ldr x25, [x16, #48]

slothy_zone0_begin:
    ldp x<left_0>, x<left_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<left_2>, x<left_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<left_4>, x<left_5>, [x1, #32] // @slothy:reads=[field_buffers]
    // Row 0. Add a * b[0], then cancel limb 0 with m * p.
    ldr x<digit>, [x2, #0] // @slothy:reads=[field_buffers]
    mul x<sum_0>, x<digit>, x<left_0>
    mul x<sum_1>, x<digit>, x<left_1>
    mul x<sum_2>, x<digit>, x<left_2>
    mul x<sum_3>, x<digit>, x<left_3>
    mul x<sum_4>, x<digit>, x<left_4>
    mul x<sum_5>, x<digit>, x<left_5>
    umulh x<partial>, x<digit>, x<left_0>
    adds x<sum_1>, x<sum_1>, x<partial>
    umulh x<partial>, x<digit>, x<left_1>
    adcs x<sum_2>, x<sum_2>, x<partial>
    umulh x<partial>, x<digit>, x<left_2>
    adcs x<sum_3>, x<sum_3>, x<partial>
    umulh x<partial>, x<digit>, x<left_3>
    adcs x<sum_4>, x<sum_4>, x<partial>
    umulh x<partial>, x<digit>, x<left_4>
    adcs x<sum_5>, x<sum_5>, x<partial>
    umulh x<partial>, x<digit>, x<left_5>
    adc x<sum_6>, xzr, x<partial>
    mul x<digit>, x<sum_0>, x25
    mul x<partial>, x<digit>, x19
    adds x<sum_0>, x<sum_0>, x<partial>
    mul x<partial>, x<digit>, x20
    adcs x<sum_1>, x<sum_1>, x<partial>
    mul x<partial>, x<digit>, x21
    adcs x<sum_2>, x<sum_2>, x<partial>
    mul x<partial>, x<digit>, x22
    adcs x<sum_3>, x<sum_3>, x<partial>
    mul x<partial>, x<digit>, x23
    adcs x<sum_4>, x<sum_4>, x<partial>
    mul x<partial>, x<digit>, x24
    adcs x<sum_5>, x<sum_5>, x<partial>
    adc x<sum_6>, x<sum_6>, xzr
    umulh x<partial>, x<digit>, x19
    adds x<sum_1>, x<sum_1>, x<partial>
    umulh x<partial>, x<digit>, x20
    adcs x<sum_2>, x<sum_2>, x<partial>
    umulh x<partial>, x<digit>, x21
    adcs x<sum_3>, x<sum_3>, x<partial>
    umulh x<partial>, x<digit>, x22
    adcs x<sum_4>, x<sum_4>, x<partial>
    umulh x<partial>, x<digit>, x23
    adcs x<sum_5>, x<sum_5>, x<partial>
    umulh x<partial>, x<digit>, x24
    adc x<sum_6>, x<sum_6>, x<partial>
    // Row 1. Add a * b[1], then cancel limb 1 with m * p.
    ldr x<digit>, [x2, #8] // @slothy:reads=[field_buffers]
    mul x<partial>, x<digit>, x<left_0>
    adds x<sum_1>, x<sum_1>, x<partial>
    mul x<partial>, x<digit>, x<left_1>
    adcs x<sum_2>, x<sum_2>, x<partial>
    mul x<partial>, x<digit>, x<left_2>
    adcs x<sum_3>, x<sum_3>, x<partial>
    mul x<partial>, x<digit>, x<left_3>
    adcs x<sum_4>, x<sum_4>, x<partial>
    mul x<partial>, x<digit>, x<left_4>
    adcs x<sum_5>, x<sum_5>, x<partial>
    mul x<partial>, x<digit>, x<left_5>
    adcs x<sum_6>, x<sum_6>, x<partial>
    adc x<sum_7>, xzr, xzr
    umulh x<partial>, x<digit>, x<left_0>
    adds x<sum_2>, x<sum_2>, x<partial>
    umulh x<partial>, x<digit>, x<left_1>
    adcs x<sum_3>, x<sum_3>, x<partial>
    umulh x<partial>, x<digit>, x<left_2>
    adcs x<sum_4>, x<sum_4>, x<partial>
    umulh x<partial>, x<digit>, x<left_3>
    adcs x<sum_5>, x<sum_5>, x<partial>
    umulh x<partial>, x<digit>, x<left_4>
    adcs x<sum_6>, x<sum_6>, x<partial>
    umulh x<partial>, x<digit>, x<left_5>
    adc x<sum_7>, x<sum_7>, x<partial>
    mul x<digit>, x<sum_1>, x25
    mul x<partial>, x<digit>, x19
    adds x<sum_1>, x<sum_1>, x<partial>
    mul x<partial>, x<digit>, x20
    adcs x<sum_2>, x<sum_2>, x<partial>
    mul x<partial>, x<digit>, x21
    adcs x<sum_3>, x<sum_3>, x<partial>
    mul x<partial>, x<digit>, x22
    adcs x<sum_4>, x<sum_4>, x<partial>
    mul x<partial>, x<digit>, x23
    adcs x<sum_5>, x<sum_5>, x<partial>
    mul x<partial>, x<digit>, x24
    adcs x<sum_6>, x<sum_6>, x<partial>
    adc x<sum_7>, x<sum_7>, xzr
    umulh x<partial>, x<digit>, x19
    adds x<sum_2>, x<sum_2>, x<partial>
    umulh x<partial>, x<digit>, x20
    adcs x<sum_3>, x<sum_3>, x<partial>
    umulh x<partial>, x<digit>, x21
    adcs x<sum_4>, x<sum_4>, x<partial>
    umulh x<partial>, x<digit>, x22
    adcs x<sum_5>, x<sum_5>, x<partial>
    umulh x<partial>, x<digit>, x23
    adcs x<sum_6>, x<sum_6>, x<partial>
    umulh x<partial>, x<digit>, x24
    adc x<sum_7>, x<sum_7>, x<partial>
    // Row 2. Add a * b[2], then cancel limb 2 with m * p.
    ldr x<digit>, [x2, #16] // @slothy:reads=[field_buffers]
    mul x<partial>, x<digit>, x<left_0>
    adds x<sum_2>, x<sum_2>, x<partial>
    mul x<partial>, x<digit>, x<left_1>
    adcs x<sum_3>, x<sum_3>, x<partial>
    mul x<partial>, x<digit>, x<left_2>
    adcs x<sum_4>, x<sum_4>, x<partial>
    mul x<partial>, x<digit>, x<left_3>
    adcs x<sum_5>, x<sum_5>, x<partial>
    mul x<partial>, x<digit>, x<left_4>
    adcs x<sum_6>, x<sum_6>, x<partial>
    mul x<partial>, x<digit>, x<left_5>
    adcs x<sum_7>, x<sum_7>, x<partial>
    adc x<sum_8>, xzr, xzr
    umulh x<partial>, x<digit>, x<left_0>
    adds x<sum_3>, x<sum_3>, x<partial>
    umulh x<partial>, x<digit>, x<left_1>
    adcs x<sum_4>, x<sum_4>, x<partial>
    umulh x<partial>, x<digit>, x<left_2>
    adcs x<sum_5>, x<sum_5>, x<partial>
    umulh x<partial>, x<digit>, x<left_3>
    adcs x<sum_6>, x<sum_6>, x<partial>
    umulh x<partial>, x<digit>, x<left_4>
    adcs x<sum_7>, x<sum_7>, x<partial>
    umulh x<partial>, x<digit>, x<left_5>
    adc x<sum_8>, x<sum_8>, x<partial>
    mul x<digit>, x<sum_2>, x25
    mul x<partial>, x<digit>, x19
    adds x<sum_2>, x<sum_2>, x<partial>
    mul x<partial>, x<digit>, x20
    adcs x<sum_3>, x<sum_3>, x<partial>
    mul x<partial>, x<digit>, x21
    adcs x<sum_4>, x<sum_4>, x<partial>
    mul x<partial>, x<digit>, x22
    adcs x<sum_5>, x<sum_5>, x<partial>
    mul x<partial>, x<digit>, x23
    adcs x<sum_6>, x<sum_6>, x<partial>
    mul x<partial>, x<digit>, x24
    adcs x<sum_7>, x<sum_7>, x<partial>
    adc x<sum_8>, x<sum_8>, xzr
    umulh x<partial>, x<digit>, x19
    adds x<sum_3>, x<sum_3>, x<partial>
    umulh x<partial>, x<digit>, x20
    adcs x<sum_4>, x<sum_4>, x<partial>
    umulh x<partial>, x<digit>, x21
    adcs x<sum_5>, x<sum_5>, x<partial>
    umulh x<partial>, x<digit>, x22
    adcs x<sum_6>, x<sum_6>, x<partial>
    umulh x<partial>, x<digit>, x23
    adcs x<sum_7>, x<sum_7>, x<partial>
    umulh x<partial>, x<digit>, x24
    adc x<sum_8>, x<sum_8>, x<partial>
    // Row 3. Add a * b[3], then cancel limb 3 with m * p.
    ldr x<digit>, [x2, #24] // @slothy:reads=[field_buffers]
    mul x<partial>, x<digit>, x<left_0>
    adds x<sum_3>, x<sum_3>, x<partial>
    mul x<partial>, x<digit>, x<left_1>
    adcs x<sum_4>, x<sum_4>, x<partial>
    mul x<partial>, x<digit>, x<left_2>
    adcs x<sum_5>, x<sum_5>, x<partial>
    mul x<partial>, x<digit>, x<left_3>
    adcs x<sum_6>, x<sum_6>, x<partial>
    mul x<partial>, x<digit>, x<left_4>
    adcs x<sum_7>, x<sum_7>, x<partial>
    mul x<partial>, x<digit>, x<left_5>
    adcs x<sum_8>, x<sum_8>, x<partial>
    adc x<sum_9>, xzr, xzr
    umulh x<partial>, x<digit>, x<left_0>
    adds x<sum_4>, x<sum_4>, x<partial>
    umulh x<partial>, x<digit>, x<left_1>
    adcs x<sum_5>, x<sum_5>, x<partial>
    umulh x<partial>, x<digit>, x<left_2>
    adcs x<sum_6>, x<sum_6>, x<partial>
    umulh x<partial>, x<digit>, x<left_3>
    adcs x<sum_7>, x<sum_7>, x<partial>
    umulh x<partial>, x<digit>, x<left_4>
    adcs x<sum_8>, x<sum_8>, x<partial>
    umulh x<partial>, x<digit>, x<left_5>
    adc x<sum_9>, x<sum_9>, x<partial>
    mul x<digit>, x<sum_3>, x25
    mul x<partial>, x<digit>, x19
    adds x<sum_3>, x<sum_3>, x<partial>
    mul x<partial>, x<digit>, x20
    adcs x<sum_4>, x<sum_4>, x<partial>
    mul x<partial>, x<digit>, x21
    adcs x<sum_5>, x<sum_5>, x<partial>
    mul x<partial>, x<digit>, x22
    adcs x<sum_6>, x<sum_6>, x<partial>
    mul x<partial>, x<digit>, x23
    adcs x<sum_7>, x<sum_7>, x<partial>
    mul x<partial>, x<digit>, x24
    adcs x<sum_8>, x<sum_8>, x<partial>
    adc x<sum_9>, x<sum_9>, xzr
    umulh x<partial>, x<digit>, x19
    adds x<sum_4>, x<sum_4>, x<partial>
    umulh x<partial>, x<digit>, x20
    adcs x<sum_5>, x<sum_5>, x<partial>
    umulh x<partial>, x<digit>, x21
    adcs x<sum_6>, x<sum_6>, x<partial>
    umulh x<partial>, x<digit>, x22
    adcs x<sum_7>, x<sum_7>, x<partial>
    umulh x<partial>, x<digit>, x23
    adcs x<sum_8>, x<sum_8>, x<partial>
    umulh x<partial>, x<digit>, x24
    adc x<sum_9>, x<sum_9>, x<partial>
    // Row 4. Add a * b[4], then cancel limb 4 with m * p.
    ldr x<digit>, [x2, #32] // @slothy:reads=[field_buffers]
    mul x<partial>, x<digit>, x<left_0>
    adds x<sum_4>, x<sum_4>, x<partial>
    mul x<partial>, x<digit>, x<left_1>
    adcs x<sum_5>, x<sum_5>, x<partial>
    mul x<partial>, x<digit>, x<left_2>
    adcs x<sum_6>, x<sum_6>, x<partial>
    mul x<partial>, x<digit>, x<left_3>
    adcs x<sum_7>, x<sum_7>, x<partial>
    mul x<partial>, x<digit>, x<left_4>
    adcs x<sum_8>, x<sum_8>, x<partial>
    mul x<partial>, x<digit>, x<left_5>
    adcs x<sum_9>, x<sum_9>, x<partial>
    adc x<sum_10>, xzr, xzr
    umulh x<partial>, x<digit>, x<left_0>
    adds x<sum_5>, x<sum_5>, x<partial>
    umulh x<partial>, x<digit>, x<left_1>
    adcs x<sum_6>, x<sum_6>, x<partial>
    umulh x<partial>, x<digit>, x<left_2>
    adcs x<sum_7>, x<sum_7>, x<partial>
    umulh x<partial>, x<digit>, x<left_3>
    adcs x<sum_8>, x<sum_8>, x<partial>
    umulh x<partial>, x<digit>, x<left_4>
    adcs x<sum_9>, x<sum_9>, x<partial>
    umulh x<partial>, x<digit>, x<left_5>
    adc x<sum_10>, x<sum_10>, x<partial>
    mul x<digit>, x<sum_4>, x25
    mul x<partial>, x<digit>, x19
    adds x<sum_4>, x<sum_4>, x<partial>
    mul x<partial>, x<digit>, x20
    adcs x<sum_5>, x<sum_5>, x<partial>
    mul x<partial>, x<digit>, x21
    adcs x<sum_6>, x<sum_6>, x<partial>
    mul x<partial>, x<digit>, x22
    adcs x<sum_7>, x<sum_7>, x<partial>
    mul x<partial>, x<digit>, x23
    adcs x<sum_8>, x<sum_8>, x<partial>
    mul x<partial>, x<digit>, x24
    adcs x<sum_9>, x<sum_9>, x<partial>
    adc x<sum_10>, x<sum_10>, xzr
    umulh x<partial>, x<digit>, x19
    adds x<sum_5>, x<sum_5>, x<partial>
    umulh x<partial>, x<digit>, x20
    adcs x<sum_6>, x<sum_6>, x<partial>
    umulh x<partial>, x<digit>, x21
    adcs x<sum_7>, x<sum_7>, x<partial>
    umulh x<partial>, x<digit>, x22
    adcs x<sum_8>, x<sum_8>, x<partial>
    umulh x<partial>, x<digit>, x23
    adcs x<sum_9>, x<sum_9>, x<partial>
    umulh x<partial>, x<digit>, x24
    adc x<sum_10>, x<sum_10>, x<partial>
    // Row 5. Add a * b[5], then cancel limb 5 with m * p.
    ldr x<digit>, [x2, #40] // @slothy:reads=[field_buffers]
    mul x<partial>, x<digit>, x<left_0>
    adds x<sum_5>, x<sum_5>, x<partial>
    mul x<partial>, x<digit>, x<left_1>
    adcs x<sum_6>, x<sum_6>, x<partial>
    mul x<partial>, x<digit>, x<left_2>
    adcs x<sum_7>, x<sum_7>, x<partial>
    mul x<partial>, x<digit>, x<left_3>
    adcs x<sum_8>, x<sum_8>, x<partial>
    mul x<partial>, x<digit>, x<left_4>
    adcs x<sum_9>, x<sum_9>, x<partial>
    mul x<partial>, x<digit>, x<left_5>
    adcs x<sum_10>, x<sum_10>, x<partial>
    adc x<sum_11>, xzr, xzr
    umulh x<partial>, x<digit>, x<left_0>
    adds x<sum_6>, x<sum_6>, x<partial>
    umulh x<partial>, x<digit>, x<left_1>
    adcs x<sum_7>, x<sum_7>, x<partial>
    umulh x<partial>, x<digit>, x<left_2>
    adcs x<sum_8>, x<sum_8>, x<partial>
    umulh x<partial>, x<digit>, x<left_3>
    adcs x<sum_9>, x<sum_9>, x<partial>
    umulh x<partial>, x<digit>, x<left_4>
    adcs x<sum_10>, x<sum_10>, x<partial>
    umulh x<partial>, x<digit>, x<left_5>
    adc x<sum_11>, x<sum_11>, x<partial>
    mul x<digit>, x<sum_5>, x25
    mul x<partial>, x<digit>, x19
    adds x<sum_5>, x<sum_5>, x<partial>
    mul x<partial>, x<digit>, x20
    adcs x<sum_6>, x<sum_6>, x<partial>
    mul x<partial>, x<digit>, x21
    adcs x<sum_7>, x<sum_7>, x<partial>
    mul x<partial>, x<digit>, x22
    adcs x<sum_8>, x<sum_8>, x<partial>
    mul x<partial>, x<digit>, x23
    adcs x<sum_9>, x<sum_9>, x<partial>
    mul x<partial>, x<digit>, x24
    adcs x<sum_10>, x<sum_10>, x<partial>
    adc x<sum_11>, x<sum_11>, xzr
    umulh x<partial>, x<digit>, x19
    adds x<sum_6>, x<sum_6>, x<partial>
    umulh x<partial>, x<digit>, x20
    adcs x<sum_7>, x<sum_7>, x<partial>
    umulh x<partial>, x<digit>, x21
    adcs x<sum_8>, x<sum_8>, x<partial>
    umulh x<partial>, x<digit>, x22
    adcs x<sum_9>, x<sum_9>, x<partial>
    umulh x<partial>, x<digit>, x23
    adcs x<sum_10>, x<sum_10>, x<partial>
    umulh x<partial>, x<digit>, x24
    adc x<sum_11>, x<sum_11>, x<partial>
    subs x<diff_0>, x<sum_6>, x19
    sbcs x<diff_1>, x<sum_7>, x20
    sbcs x<diff_2>, x<sum_8>, x21
    sbcs x<diff_3>, x<sum_9>, x22
    sbcs x<diff_4>, x<sum_10>, x23
    sbcs x<diff_5>, x<sum_11>, x24
    csel x<sum_6>, x<diff_0>, x<sum_6>, cs
    csel x<sum_7>, x<diff_1>, x<sum_7>, cs
    csel x<sum_8>, x<diff_2>, x<sum_8>, cs
    csel x<sum_9>, x<diff_3>, x<sum_9>, cs
    csel x<sum_10>, x<diff_4>, x<sum_10>, cs
    csel x<sum_11>, x<diff_5>, x<sum_11>, cs
    stp x<sum_6>, x<sum_7>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<sum_8>, x<sum_9>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<sum_10>, x<sum_11>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone0_end:

    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp, #0]
    add sp, sp, #64
    ret
.size febls12_m0xd201000000010000_montmul, . - febls12_m0xd201000000010000_montmul

.section .rodata
.p2align 4
.Lconstants:
    .quad 0xb9feffffffffaaab
    .quad 0x1eabfffeb153ffff
    .quad 0x6730d2a0f6b0f624
    .quad 0x64774b84f38512bf
    .quad 0x4b1ba7b6434bacd7
    .quad 0x1a0111ea397fe69a
    .quad 0x89f3fffcfffcfffd
.section .note.GNU-stack,"",%progbits
