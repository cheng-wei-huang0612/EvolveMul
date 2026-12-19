// @id: gf_bls12_m0xd201000000010000_fp6_montmul__0
// @tags: bls12-381, fp6, montmul, ucano-ucano
// @parent:
// @note: Fp6 tower arithmetic using canonical Fp leaves and fixed stack slots.
// @frame-bytes: 912

// ABI: x0 = out, x1 = a, x2 = b. Each buffer holds 6 canonical 6-limb Montgomery coefficients.
// R = 2^384. Exact aliases are supported. Other buffer pairs must be disjoint.
// x19-x24 hold p, x25 holds -1/p modulo 2^64. x18 is never used.
// u^2 = -1, v^3 = 1+u, w^2 = v. Coefficient index = u_exp + 2*v_exp + 6*w_exp.
// Private leaves take x0 = destination, x1 = left, x2 = right. They clobber x3-x17 and NZCV.
// The first 96 frame bytes save x19-x30. All other slots store complete coefficients.

.text
.p2align 4
.global febls12_m0xd201000000010000_fp6_montmul
.type febls12_m0xd201000000010000_fp6_montmul, %function
febls12_m0xd201000000010000_fp6_montmul:
    sub sp, sp, #912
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

    // Fp6 product. Three diagonals, then three pairwise cross terms.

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

    // Fp2 product. Compute ac, bd and (a+b)(c+d).
    // t8 = mul(a2, b2)
    add x0, sp, #144
    add x1, x27, #96
    add x2, x28, #96
    bl .Lfp_mul
    // t9 = mul(a3, b3)
    add x0, sp, #192
    add x1, x27, #144
    add x2, x28, #144
    bl .Lfp_mul
    // t10 = add(a2, a3)
    add x0, sp, #288
    add x1, x27, #96
    add x2, x27, #144
    bl .Lfp_add
    // t11 = add(b2, b3)
    add x0, sp, #336
    add x1, x28, #96
    add x2, x28, #144
    bl .Lfp_add
    // t12 = mul(t10, t11)
    add x0, sp, #384
    add x1, sp, #288
    add x2, sp, #336
    bl .Lfp_mul
    // t13 = sub(t8, t9)
    add x0, sp, #336
    add x1, sp, #144
    add x2, sp, #192
    bl .Lfp_sub
    // t14 = sub(t12, t8)
    add x0, sp, #288
    add x1, sp, #384
    add x2, sp, #144
    bl .Lfp_sub
    // t15 = sub(t14, t9)
    add x0, sp, #144
    add x1, sp, #288
    add x2, sp, #192
    bl .Lfp_sub

    // Fp2 product. Compute ac, bd and (a+b)(c+d).
    // t16 = mul(a4, b4)
    add x0, sp, #192
    add x1, x27, #192
    add x2, x28, #192
    bl .Lfp_mul
    // t17 = mul(a5, b5)
    add x0, sp, #288
    add x1, x27, #240
    add x2, x28, #240
    bl .Lfp_mul
    // t18 = add(a4, a5)
    add x0, sp, #384
    add x1, x27, #192
    add x2, x27, #240
    bl .Lfp_add
    // t19 = add(b4, b5)
    add x0, sp, #432
    add x1, x28, #192
    add x2, x28, #240
    bl .Lfp_add
    // t20 = mul(t18, t19)
    add x0, sp, #480
    add x1, sp, #384
    add x2, sp, #432
    bl .Lfp_mul
    // t21 = sub(t16, t17)
    add x0, sp, #432
    add x1, sp, #192
    add x2, sp, #288
    bl .Lfp_sub
    // t22 = sub(t20, t16)
    add x0, sp, #384
    add x1, sp, #480
    add x2, sp, #192
    bl .Lfp_sub
    // t23 = sub(t22, t17)
    add x0, sp, #192
    add x1, sp, #384
    add x2, sp, #288
    bl .Lfp_sub
    // t24 = add(a2, a4)
    add x0, sp, #288
    add x1, x27, #96
    add x2, x27, #192
    bl .Lfp_add
    // t25 = add(a3, a5)
    add x0, sp, #384
    add x1, x27, #144
    add x2, x27, #240
    bl .Lfp_add
    // t26 = add(b2, b4)
    add x0, sp, #480
    add x1, x28, #96
    add x2, x28, #192
    bl .Lfp_add
    // t27 = add(b3, b5)
    add x0, sp, #528
    add x1, x28, #144
    add x2, x28, #240
    bl .Lfp_add

    // Fp2 product. Compute ac, bd and (a+b)(c+d).
    // t28 = mul(t24, t26)
    add x0, sp, #576
    add x1, sp, #288
    add x2, sp, #480
    bl .Lfp_mul
    // t29 = mul(t25, t27)
    add x0, sp, #624
    add x1, sp, #384
    add x2, sp, #528
    bl .Lfp_mul
    // t30 = add(t24, t25)
    add x0, sp, #672
    add x1, sp, #288
    add x2, sp, #384
    bl .Lfp_add
    // t31 = add(t26, t27)
    add x0, sp, #384
    add x1, sp, #480
    add x2, sp, #528
    bl .Lfp_add
    // t32 = mul(t30, t31)
    add x0, sp, #528
    add x1, sp, #672
    add x2, sp, #384
    bl .Lfp_mul
    // t33 = sub(t28, t29)
    add x0, sp, #384
    add x1, sp, #576
    add x2, sp, #624
    bl .Lfp_sub
    // t34 = sub(t32, t28)
    add x0, sp, #672
    add x1, sp, #528
    add x2, sp, #576
    bl .Lfp_sub
    // t35 = sub(t34, t29)
    add x0, sp, #576
    add x1, sp, #672
    add x2, sp, #624
    bl .Lfp_sub
    // t36 = sub(t33, t13)
    add x0, sp, #624
    add x1, sp, #384
    add x2, sp, #336
    bl .Lfp_sub
    // t37 = sub(t35, t15)
    add x0, sp, #384
    add x1, sp, #576
    add x2, sp, #144
    bl .Lfp_sub
    // t38 = sub(t36, t21)
    add x0, sp, #576
    add x1, sp, #624
    add x2, sp, #432
    bl .Lfp_sub
    // t39 = sub(t37, t23)
    add x0, sp, #624
    add x1, sp, #384
    add x2, sp, #192
    bl .Lfp_sub
    // t40 = sub(t38, t39)
    add x0, sp, #384
    add x1, sp, #576
    add x2, sp, #624
    bl .Lfp_sub
    // t41 = add(t38, t39)
    add x0, sp, #672
    add x1, sp, #576
    add x2, sp, #624
    bl .Lfp_add
    // t42 = add(t5, t40)
    add x0, sp, #624
    add x1, sp, #240
    add x2, sp, #384
    bl .Lfp_add
    // t43 = add(t7, t41)
    add x0, sp, #384
    add x1, sp, #96
    add x2, sp, #672
    bl .Lfp_add
    // t44 = add(a0, a2)
    add x0, sp, #672
    add x1, x27, #0
    add x2, x27, #96
    bl .Lfp_add
    // t45 = add(a1, a3)
    add x0, sp, #576
    add x1, x27, #48
    add x2, x27, #144
    bl .Lfp_add
    // t46 = add(b0, b2)
    add x0, sp, #528
    add x1, x28, #0
    add x2, x28, #96
    bl .Lfp_add
    // t47 = add(b1, b3)
    add x0, sp, #480
    add x1, x28, #48
    add x2, x28, #144
    bl .Lfp_add

    // Fp2 product. Compute ac, bd and (a+b)(c+d).
    // t48 = mul(t44, t46)
    add x0, sp, #288
    add x1, sp, #672
    add x2, sp, #528
    bl .Lfp_mul
    // t49 = mul(t45, t47)
    add x0, sp, #720
    add x1, sp, #576
    add x2, sp, #480
    bl .Lfp_mul
    // t50 = add(t44, t45)
    add x0, sp, #768
    add x1, sp, #672
    add x2, sp, #576
    bl .Lfp_add
    // t51 = add(t46, t47)
    add x0, sp, #576
    add x1, sp, #528
    add x2, sp, #480
    bl .Lfp_add
    // t52 = mul(t50, t51)
    add x0, sp, #480
    add x1, sp, #768
    add x2, sp, #576
    bl .Lfp_mul
    // t53 = sub(t48, t49)
    add x0, sp, #576
    add x1, sp, #288
    add x2, sp, #720
    bl .Lfp_sub
    // t54 = sub(t52, t48)
    add x0, sp, #768
    add x1, sp, #480
    add x2, sp, #288
    bl .Lfp_sub
    // t55 = sub(t54, t49)
    add x0, sp, #288
    add x1, sp, #768
    add x2, sp, #720
    bl .Lfp_sub
    // t56 = sub(t53, t5)
    add x0, sp, #720
    add x1, sp, #576
    add x2, sp, #240
    bl .Lfp_sub
    // t57 = sub(t55, t7)
    add x0, sp, #576
    add x1, sp, #288
    add x2, sp, #96
    bl .Lfp_sub
    // t58 = sub(t56, t13)
    add x0, sp, #288
    add x1, sp, #720
    add x2, sp, #336
    bl .Lfp_sub
    // t59 = sub(t57, t15)
    add x0, sp, #720
    add x1, sp, #576
    add x2, sp, #144
    bl .Lfp_sub
    // t60 = sub(t21, t23)
    add x0, sp, #576
    add x1, sp, #432
    add x2, sp, #192
    bl .Lfp_sub
    // t61 = add(t21, t23)
    add x0, sp, #768
    add x1, sp, #432
    add x2, sp, #192
    bl .Lfp_add
    // t62 = add(t58, t60)
    add x0, sp, #480
    add x1, sp, #288
    add x2, sp, #576
    bl .Lfp_add
    // t63 = add(t59, t61)
    add x0, sp, #576
    add x1, sp, #720
    add x2, sp, #768
    bl .Lfp_add
    // t64 = add(a0, a4)
    add x0, sp, #768
    add x1, x27, #0
    add x2, x27, #192
    bl .Lfp_add
    // t65 = add(a1, a5)
    add x0, sp, #720
    add x1, x27, #48
    add x2, x27, #240
    bl .Lfp_add
    // t66 = add(b0, b4)
    add x0, sp, #288
    add x1, x28, #0
    add x2, x28, #192
    bl .Lfp_add
    // t67 = add(b1, b5)
    add x0, sp, #528
    add x1, x28, #48
    add x2, x28, #240
    bl .Lfp_add

    // Fp2 product. Compute ac, bd and (a+b)(c+d).
    // t68 = mul(t64, t66)
    add x0, sp, #672
    add x1, sp, #768
    add x2, sp, #288
    bl .Lfp_mul
    // t69 = mul(t65, t67)
    add x0, sp, #816
    add x1, sp, #720
    add x2, sp, #528
    bl .Lfp_mul
    // t70 = add(t64, t65)
    add x0, sp, #864
    add x1, sp, #768
    add x2, sp, #720
    bl .Lfp_add
    // t71 = add(t66, t67)
    add x0, sp, #720
    add x1, sp, #288
    add x2, sp, #528
    bl .Lfp_add
    // t72 = mul(t70, t71)
    add x0, sp, #528
    add x1, sp, #864
    add x2, sp, #720
    bl .Lfp_mul
    // t73 = sub(t68, t69)
    add x0, sp, #720
    add x1, sp, #672
    add x2, sp, #816
    bl .Lfp_sub
    // t74 = sub(t72, t68)
    add x0, sp, #864
    add x1, sp, #528
    add x2, sp, #672
    bl .Lfp_sub
    // t75 = sub(t74, t69)
    add x0, sp, #672
    add x1, sp, #864
    add x2, sp, #816
    bl .Lfp_sub
    // t76 = sub(t73, t5)
    add x0, sp, #816
    add x1, sp, #720
    add x2, sp, #240
    bl .Lfp_sub
    // t77 = sub(t75, t7)
    add x0, sp, #240
    add x1, sp, #672
    add x2, sp, #96
    bl .Lfp_sub
    // t78 = sub(t76, t21)
    add x0, sp, #96
    add x1, sp, #816
    add x2, sp, #432
    bl .Lfp_sub
    // t79 = sub(t77, t23)
    add x0, sp, #432
    add x1, sp, #240
    add x2, sp, #192
    bl .Lfp_sub
    // t80 = add(t78, t13)
    add x0, sp, #192
    add x1, sp, #96
    add x2, sp, #336
    bl .Lfp_add
    // t81 = add(t79, t15)
    add x0, sp, #336
    add x1, sp, #432
    add x2, sp, #144
    bl .Lfp_add

    // All operand reads are complete. Commit the result in tower order.
    // out[0] = t42
    ldr x3, [sp, #624]
    str x3, [x26, #0]
    ldr x3, [sp, #632]
    str x3, [x26, #8]
    ldr x3, [sp, #640]
    str x3, [x26, #16]
    ldr x3, [sp, #648]
    str x3, [x26, #24]
    ldr x3, [sp, #656]
    str x3, [x26, #32]
    ldr x3, [sp, #664]
    str x3, [x26, #40]
    // out[1] = t43
    ldr x3, [sp, #384]
    str x3, [x26, #48]
    ldr x3, [sp, #392]
    str x3, [x26, #56]
    ldr x3, [sp, #400]
    str x3, [x26, #64]
    ldr x3, [sp, #408]
    str x3, [x26, #72]
    ldr x3, [sp, #416]
    str x3, [x26, #80]
    ldr x3, [sp, #424]
    str x3, [x26, #88]
    // out[2] = t62
    ldr x3, [sp, #480]
    str x3, [x26, #96]
    ldr x3, [sp, #488]
    str x3, [x26, #104]
    ldr x3, [sp, #496]
    str x3, [x26, #112]
    ldr x3, [sp, #504]
    str x3, [x26, #120]
    ldr x3, [sp, #512]
    str x3, [x26, #128]
    ldr x3, [sp, #520]
    str x3, [x26, #136]
    // out[3] = t63
    ldr x3, [sp, #576]
    str x3, [x26, #144]
    ldr x3, [sp, #584]
    str x3, [x26, #152]
    ldr x3, [sp, #592]
    str x3, [x26, #160]
    ldr x3, [sp, #600]
    str x3, [x26, #168]
    ldr x3, [sp, #608]
    str x3, [x26, #176]
    ldr x3, [sp, #616]
    str x3, [x26, #184]
    // out[4] = t80
    ldr x3, [sp, #192]
    str x3, [x26, #192]
    ldr x3, [sp, #200]
    str x3, [x26, #200]
    ldr x3, [sp, #208]
    str x3, [x26, #208]
    ldr x3, [sp, #216]
    str x3, [x26, #216]
    ldr x3, [sp, #224]
    str x3, [x26, #224]
    ldr x3, [sp, #232]
    str x3, [x26, #232]
    // out[5] = t81
    ldr x3, [sp, #336]
    str x3, [x26, #240]
    ldr x3, [sp, #344]
    str x3, [x26, #248]
    ldr x3, [sp, #352]
    str x3, [x26, #256]
    ldr x3, [sp, #360]
    str x3, [x26, #264]
    ldr x3, [sp, #368]
    str x3, [x26, #272]
    ldr x3, [sp, #376]
    str x3, [x26, #280]

    ldp x29, x30, [sp, #80]
    ldp x27, x28, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp, #0]
    add sp, sp, #912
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
.size febls12_m0xd201000000010000_fp6_montmul, . - febls12_m0xd201000000010000_fp6_montmul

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
