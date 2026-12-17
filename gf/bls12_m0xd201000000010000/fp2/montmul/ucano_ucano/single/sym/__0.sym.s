// @id: gf_bls12_m0xd201000000010000_fp2_montmul__0
// @tags: bls12-381, fp2, montmul, ucano-ucano
// @parent:
// @note: Fp2 tower arithmetic using canonical Fp leaves and fixed stack slots.
// @frame-bytes: 336

// ABI: x0 = out, x1 = a, x2 = b. Each buffer holds 2 canonical 6-limb Montgomery coefficients.
// R = 2^384. Exact aliases are supported. Other buffer pairs must be disjoint.
// x19-x24 hold p, x25 holds -1/p modulo 2^64. x18 is never used.
// u^2 = -1, v^3 = 1+u, w^2 = v. Coefficient index = u_exp + 2*v_exp + 6*w_exp.
// Private leaves take x0 = destination, x1 = left, x2 = right. They clobber x3-x17 and NZCV.
// The first 96 frame bytes save x19-x30. All other slots store complete coefficients.

.text
.p2align 4
.global febls12_m0xd201000000010000_fp2_montmul
.type febls12_m0xd201000000010000_fp2_montmul, %function
febls12_m0xd201000000010000_fp2_montmul:
    sub sp, sp, #336
    stp x19, x20, [sp, #0]
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
    stp x29, x30, [sp, #80]
    adrp x16, .Lconstants
    add x16, x16, :lo12:.Lconstants
    ldp x19, x20, [x16, #0]
    ldp x21, x22, [x16, #16]
    ldp x23, x24, [x16, #32]
    ldr x25, [x16, #48]
    mov x26, x0
    mov x27, x1
    mov x28, x2

    // Fp2 product. Compute ac, bd and (a+b)(c+d).
    // t0 = mul(a0, b0)
    add x0, sp, #96
    add x1, x27, #0
    add x2, x28, #0
    bl .Lfp_mul
    // t1 = mul(a1, b1)
    add x0, sp, #144
    add x1, x27, #48
    add x2, x28, #48
    bl .Lfp_mul
    // t2 = add(a0, a1)
    add x0, sp, #192
    add x1, x27, #0
    add x2, x27, #48
    bl .Lfp_add
    // t3 = add(b0, b1)
    add x0, sp, #240
    add x1, x28, #0
    add x2, x28, #48
    bl .Lfp_add
    // t4 = mul(t2, t3)
    add x0, sp, #288
    add x1, sp, #192
    add x2, sp, #240
    bl .Lfp_mul
    // t5 = sub(t0, t1)
    add x0, sp, #240
    add x1, sp, #96
    add x2, sp, #144
    bl .Lfp_sub
    // t6 = sub(t4, t0)
    add x0, sp, #192
    add x1, sp, #288
    add x2, sp, #96
    bl .Lfp_sub
    // t7 = sub(t6, t1)
    add x0, sp, #96
    add x1, sp, #192
    add x2, sp, #144
    bl .Lfp_sub

    // All operand reads are complete. Commit the result in tower order.
    // out[0] = t5
    ldr x3, [sp, #240]
    str x3, [x26, #0]
    ldr x3, [sp, #248]
    str x3, [x26, #8]
    ldr x3, [sp, #256]
    str x3, [x26, #16]
    ldr x3, [sp, #264]
    str x3, [x26, #24]
    ldr x3, [sp, #272]
    str x3, [x26, #32]
    ldr x3, [sp, #280]
    str x3, [x26, #40]
    // out[1] = t7
    ldr x3, [sp, #96]
    str x3, [x26, #48]
    ldr x3, [sp, #104]
    str x3, [x26, #56]
    ldr x3, [sp, #112]
    str x3, [x26, #64]
    ldr x3, [sp, #120]
    str x3, [x26, #72]
    ldr x3, [sp, #128]
    str x3, [x26, #80]
    ldr x3, [sp, #136]
    str x3, [x26, #88]

    ldp x29, x30, [sp, #80]
    ldp x27, x28, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp, #0]
    add sp, sp, #336
    ret

// Six CIOS rows. Each row adds a digit product and cancels its low limb.
.p2align 4
.Lfp_mul:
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
    ret

// Canonical addition. The sum is below 2p.
.p2align 4
.Lfp_add:
slothy_zone2_begin:
    ldp x<left_0>, x<left_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<left_2>, x<left_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<left_4>, x<left_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<right_0>, x<right_1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<right_2>, x<right_3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<right_4>, x<right_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adds x<sum_0>, x<left_0>, x<right_0>
    adcs x<sum_1>, x<left_1>, x<right_1>
    adcs x<sum_2>, x<left_2>, x<right_2>
    adcs x<sum_3>, x<left_3>, x<right_3>
    adcs x<sum_4>, x<left_4>, x<right_4>
    adc x<sum_5>, x<left_5>, x<right_5>
    subs x<diff_0>, x<sum_0>, x19
    sbcs x<diff_1>, x<sum_1>, x20
    sbcs x<diff_2>, x<sum_2>, x21
    sbcs x<diff_3>, x<sum_3>, x22
    sbcs x<diff_4>, x<sum_4>, x23
    sbcs x<diff_5>, x<sum_5>, x24
    csel x<sum_0>, x<diff_0>, x<sum_0>, cs
    csel x<sum_1>, x<diff_1>, x<sum_1>, cs
    csel x<sum_2>, x<diff_2>, x<sum_2>, cs
    csel x<sum_3>, x<diff_3>, x<sum_3>, cs
    csel x<sum_4>, x<diff_4>, x<sum_4>, cs
    csel x<sum_5>, x<diff_5>, x<sum_5>, cs
    stp x<sum_0>, x<sum_1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<sum_2>, x<sum_3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<sum_4>, x<sum_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone2_end:
    ret

// Canonical subtraction. Restore p under the borrow mask.
.p2align 4
.Lfp_sub:
slothy_zone3_begin:
    ldp x<left_0>, x<left_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<left_2>, x<left_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<left_4>, x<left_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<right_0>, x<right_1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<right_2>, x<right_3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<right_4>, x<right_5>, [x2, #32] // @slothy:reads=[field_buffers]
    subs x<sum_0>, x<left_0>, x<right_0>
    sbcs x<sum_1>, x<left_1>, x<right_1>
    sbcs x<sum_2>, x<left_2>, x<right_2>
    sbcs x<sum_3>, x<left_3>, x<right_3>
    sbcs x<sum_4>, x<left_4>, x<right_4>
    sbcs x<sum_5>, x<left_5>, x<right_5>
    csetm x<borrow>, cc
    and x<correction>, x<borrow>, x19
    adds x<sum_0>, x<sum_0>, x<correction>
    and x<correction>, x<borrow>, x20
    adcs x<sum_1>, x<sum_1>, x<correction>
    and x<correction>, x<borrow>, x21
    adcs x<sum_2>, x<sum_2>, x<correction>
    and x<correction>, x<borrow>, x22
    adcs x<sum_3>, x<sum_3>, x<correction>
    and x<correction>, x<borrow>, x23
    adcs x<sum_4>, x<sum_4>, x<correction>
    and x<correction>, x<borrow>, x24
    adc x<sum_5>, x<sum_5>, x<correction>
    stp x<sum_0>, x<sum_1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<sum_2>, x<sum_3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<sum_4>, x<sum_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone3_end:
    ret
.size febls12_m0xd201000000010000_fp2_montmul, . - febls12_m0xd201000000010000_fp2_montmul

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
