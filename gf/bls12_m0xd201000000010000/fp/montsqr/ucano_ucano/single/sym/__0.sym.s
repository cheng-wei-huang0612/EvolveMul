// @id: gf_bls12_m0xd201000000010000_fp_montsqr__0
// @tags: bls12-381, fp, montsqr, ucano-ucano
// @parent:
// @note: Symmetric wide square followed by six Montgomery cancellation steps.
// @frame-bytes: 64

// ABI: x0 = out, x1 = a. Each buffer holds 1 canonical 6-limb Montgomery coefficient.
// R = 2^384. Exact aliases are supported. Other buffer pairs must be disjoint.
// x19-x24 hold p, x25 holds -1/p modulo 2^64. x18 is never used.

.text
.p2align 4
.global febls12_m0xd201000000010000_montsqr
.type febls12_m0xd201000000010000_montsqr, %function
febls12_m0xd201000000010000_montsqr:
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

slothy_zone1_begin:
    // Accumulate the upper triangle once, without its diagonal.
    ldr x<row>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr x<column>, [x1, #8] // @slothy:reads=[field_buffers]
    mul x<sum_1>, x<row>, x<column>
    ldr x<column>, [x1, #16] // @slothy:reads=[field_buffers]
    mul x<sum_2>, x<row>, x<column>
    ldr x<column>, [x1, #24] // @slothy:reads=[field_buffers]
    mul x<sum_3>, x<row>, x<column>
    ldr x<column>, [x1, #32] // @slothy:reads=[field_buffers]
    mul x<sum_4>, x<row>, x<column>
    ldr x<column>, [x1, #40] // @slothy:reads=[field_buffers]
    mul x<sum_5>, x<row>, x<column>
    ldr x<column>, [x1, #8] // @slothy:reads=[field_buffers]
    umulh x<partial>, x<row>, x<column>
    adds x<sum_2>, x<sum_2>, x<partial>
    ldr x<column>, [x1, #16] // @slothy:reads=[field_buffers]
    umulh x<partial>, x<row>, x<column>
    adcs x<sum_3>, x<sum_3>, x<partial>
    ldr x<column>, [x1, #24] // @slothy:reads=[field_buffers]
    umulh x<partial>, x<row>, x<column>
    adcs x<sum_4>, x<sum_4>, x<partial>
    ldr x<column>, [x1, #32] // @slothy:reads=[field_buffers]
    umulh x<partial>, x<row>, x<column>
    adcs x<sum_5>, x<sum_5>, x<partial>
    ldr x<column>, [x1, #40] // @slothy:reads=[field_buffers]
    umulh x<partial>, x<row>, x<column>
    adc x<sum_6>, xzr, x<partial>
    ldr x<row>, [x1, #8] // @slothy:reads=[field_buffers]
    ldr x<column>, [x1, #16] // @slothy:reads=[field_buffers]
    mul x<partial>, x<row>, x<column>
    adds x<sum_3>, x<sum_3>, x<partial>
    ldr x<column>, [x1, #24] // @slothy:reads=[field_buffers]
    mul x<partial>, x<row>, x<column>
    adcs x<sum_4>, x<sum_4>, x<partial>
    ldr x<column>, [x1, #32] // @slothy:reads=[field_buffers]
    mul x<partial>, x<row>, x<column>
    adcs x<sum_5>, x<sum_5>, x<partial>
    ldr x<column>, [x1, #40] // @slothy:reads=[field_buffers]
    mul x<partial>, x<row>, x<column>
    adcs x<sum_6>, x<sum_6>, x<partial>
    adc x<sum_7>, xzr, xzr
    ldr x<column>, [x1, #16] // @slothy:reads=[field_buffers]
    umulh x<partial>, x<row>, x<column>
    adds x<sum_4>, x<sum_4>, x<partial>
    ldr x<column>, [x1, #24] // @slothy:reads=[field_buffers]
    umulh x<partial>, x<row>, x<column>
    adcs x<sum_5>, x<sum_5>, x<partial>
    ldr x<column>, [x1, #32] // @slothy:reads=[field_buffers]
    umulh x<partial>, x<row>, x<column>
    adcs x<sum_6>, x<sum_6>, x<partial>
    ldr x<column>, [x1, #40] // @slothy:reads=[field_buffers]
    umulh x<partial>, x<row>, x<column>
    adc x<sum_7>, x<sum_7>, x<partial>
    ldr x<row>, [x1, #16] // @slothy:reads=[field_buffers]
    ldr x<column>, [x1, #24] // @slothy:reads=[field_buffers]
    mul x<partial>, x<row>, x<column>
    adds x<sum_5>, x<sum_5>, x<partial>
    ldr x<column>, [x1, #32] // @slothy:reads=[field_buffers]
    mul x<partial>, x<row>, x<column>
    adcs x<sum_6>, x<sum_6>, x<partial>
    ldr x<column>, [x1, #40] // @slothy:reads=[field_buffers]
    mul x<partial>, x<row>, x<column>
    adcs x<sum_7>, x<sum_7>, x<partial>
    adc x<sum_8>, xzr, xzr
    ldr x<column>, [x1, #24] // @slothy:reads=[field_buffers]
    umulh x<partial>, x<row>, x<column>
    adds x<sum_6>, x<sum_6>, x<partial>
    ldr x<column>, [x1, #32] // @slothy:reads=[field_buffers]
    umulh x<partial>, x<row>, x<column>
    adcs x<sum_7>, x<sum_7>, x<partial>
    ldr x<column>, [x1, #40] // @slothy:reads=[field_buffers]
    umulh x<partial>, x<row>, x<column>
    adc x<sum_8>, x<sum_8>, x<partial>
    ldr x<row>, [x1, #24] // @slothy:reads=[field_buffers]
    ldr x<column>, [x1, #32] // @slothy:reads=[field_buffers]
    mul x<partial>, x<row>, x<column>
    adds x<sum_7>, x<sum_7>, x<partial>
    ldr x<column>, [x1, #40] // @slothy:reads=[field_buffers]
    mul x<partial>, x<row>, x<column>
    adcs x<sum_8>, x<sum_8>, x<partial>
    adc x<sum_9>, xzr, xzr
    ldr x<column>, [x1, #32] // @slothy:reads=[field_buffers]
    umulh x<partial>, x<row>, x<column>
    adds x<sum_8>, x<sum_8>, x<partial>
    ldr x<column>, [x1, #40] // @slothy:reads=[field_buffers]
    umulh x<partial>, x<row>, x<column>
    adc x<sum_9>, x<sum_9>, x<partial>
    ldr x<row>, [x1, #32] // @slothy:reads=[field_buffers]
    ldr x<column>, [x1, #40] // @slothy:reads=[field_buffers]
    mul x<partial>, x<row>, x<column>
    adds x<sum_9>, x<sum_9>, x<partial>
    adc x<sum_10>, xzr, xzr
    ldr x<column>, [x1, #40] // @slothy:reads=[field_buffers]
    umulh x<partial>, x<row>, x<column>
    adds x<sum_10>, x<sum_10>, x<partial>
    // Double cross terms, then merge the six diagonal squares.
    adds x<sum_1>, x<sum_1>, x<sum_1>
    adcs x<sum_2>, x<sum_2>, x<sum_2>
    adcs x<sum_3>, x<sum_3>, x<sum_3>
    adcs x<sum_4>, x<sum_4>, x<sum_4>
    adcs x<sum_5>, x<sum_5>, x<sum_5>
    adcs x<sum_6>, x<sum_6>, x<sum_6>
    adcs x<sum_7>, x<sum_7>, x<sum_7>
    adcs x<sum_8>, x<sum_8>, x<sum_8>
    adcs x<sum_9>, x<sum_9>, x<sum_9>
    adcs x<sum_10>, x<sum_10>, x<sum_10>
    adc x<sum_11>, xzr, xzr
    ldr x<row>, [x1, #0] // @slothy:reads=[field_buffers]
    mul x<sum_0>, x<row>, x<row>
    umulh x<partial>, x<row>, x<row>
    adds x<sum_1>, x<sum_1>, x<partial>
    ldr x<row>, [x1, #8] // @slothy:reads=[field_buffers]
    mul x<partial>, x<row>, x<row>
    adcs x<sum_2>, x<sum_2>, x<partial>
    umulh x<partial>, x<row>, x<row>
    adcs x<sum_3>, x<sum_3>, x<partial>
    ldr x<row>, [x1, #16] // @slothy:reads=[field_buffers]
    mul x<partial>, x<row>, x<row>
    adcs x<sum_4>, x<sum_4>, x<partial>
    umulh x<partial>, x<row>, x<row>
    adcs x<sum_5>, x<sum_5>, x<partial>
    ldr x<row>, [x1, #24] // @slothy:reads=[field_buffers]
    mul x<partial>, x<row>, x<row>
    adcs x<sum_6>, x<sum_6>, x<partial>
    umulh x<partial>, x<row>, x<row>
    adcs x<sum_7>, x<sum_7>, x<partial>
    ldr x<row>, [x1, #32] // @slothy:reads=[field_buffers]
    mul x<partial>, x<row>, x<row>
    adcs x<sum_8>, x<sum_8>, x<partial>
    umulh x<partial>, x<row>, x<row>
    adcs x<sum_9>, x<sum_9>, x<partial>
    ldr x<row>, [x1, #40] // @slothy:reads=[field_buffers]
    mul x<partial>, x<row>, x<row>
    adcs x<sum_10>, x<sum_10>, x<partial>
    umulh x<partial>, x<row>, x<row>
    adc x<sum_11>, x<sum_11>, x<partial>
    // REDC step 0. Propagate both carries through the wide square.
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
    adcs x<sum_6>, x<sum_6>, xzr
    adcs x<sum_7>, x<sum_7>, xzr
    adcs x<sum_8>, x<sum_8>, xzr
    adcs x<sum_9>, x<sum_9>, xzr
    adcs x<sum_10>, x<sum_10>, xzr
    adc x<sum_11>, x<sum_11>, xzr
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
    adcs x<sum_6>, x<sum_6>, x<partial>
    adcs x<sum_7>, x<sum_7>, xzr
    adcs x<sum_8>, x<sum_8>, xzr
    adcs x<sum_9>, x<sum_9>, xzr
    adcs x<sum_10>, x<sum_10>, xzr
    adc x<sum_11>, x<sum_11>, xzr
    // REDC step 1. Propagate both carries through the wide square.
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
    adcs x<sum_7>, x<sum_7>, xzr
    adcs x<sum_8>, x<sum_8>, xzr
    adcs x<sum_9>, x<sum_9>, xzr
    adcs x<sum_10>, x<sum_10>, xzr
    adc x<sum_11>, x<sum_11>, xzr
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
    adcs x<sum_7>, x<sum_7>, x<partial>
    adcs x<sum_8>, x<sum_8>, xzr
    adcs x<sum_9>, x<sum_9>, xzr
    adcs x<sum_10>, x<sum_10>, xzr
    adc x<sum_11>, x<sum_11>, xzr
    // REDC step 2. Propagate both carries through the wide square.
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
    adcs x<sum_8>, x<sum_8>, xzr
    adcs x<sum_9>, x<sum_9>, xzr
    adcs x<sum_10>, x<sum_10>, xzr
    adc x<sum_11>, x<sum_11>, xzr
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
    adcs x<sum_8>, x<sum_8>, x<partial>
    adcs x<sum_9>, x<sum_9>, xzr
    adcs x<sum_10>, x<sum_10>, xzr
    adc x<sum_11>, x<sum_11>, xzr
    // REDC step 3. Propagate both carries through the wide square.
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
    adcs x<sum_9>, x<sum_9>, xzr
    adcs x<sum_10>, x<sum_10>, xzr
    adc x<sum_11>, x<sum_11>, xzr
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
    adcs x<sum_9>, x<sum_9>, x<partial>
    adcs x<sum_10>, x<sum_10>, xzr
    adc x<sum_11>, x<sum_11>, xzr
    // REDC step 4. Propagate both carries through the wide square.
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
    adcs x<sum_10>, x<sum_10>, xzr
    adc x<sum_11>, x<sum_11>, xzr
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
    adcs x<sum_10>, x<sum_10>, x<partial>
    adc x<sum_11>, x<sum_11>, xzr
    // REDC step 5. Propagate both carries through the wide square.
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
slothy_zone1_end:

    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp, #0]
    add sp, sp, #64
    ret
.size febls12_m0xd201000000010000_montsqr, . - febls12_m0xd201000000010000_montsqr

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
