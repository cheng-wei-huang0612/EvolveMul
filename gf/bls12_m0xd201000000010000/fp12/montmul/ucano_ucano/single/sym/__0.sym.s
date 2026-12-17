// @id: gf_bls12_m0xd201000000010000_fp12_montmul__0
// @tags: bls12-381, fp12, montmul, ucano-ucano
// @parent:
// @note: Fp12 tower arithmetic using canonical Fp leaves and fixed stack slots.
// @frame-bytes: 2160

// ABI: x0 = out, x1 = a, x2 = b. Each buffer holds 12 canonical 6-limb Montgomery coefficients.
// R = 2^384. Exact aliases are supported. Other buffer pairs must be disjoint.
// x19-x24 hold p, x25 holds -1/p modulo 2^64. x18 is never used.
// u^2 = -1, v^3 = 1+u, w^2 = v. Coefficient index = u_exp + 2*v_exp + 6*w_exp.
// Private leaves take x0 = destination, x1 = left, x2 = right. They clobber x3-x17 and NZCV.
// The first 96 frame bytes save x19-x30. All other slots store complete coefficients.

.text
.p2align 4
.global febls12_m0xd201000000010000_fp12_montmul
.type febls12_m0xd201000000010000_fp12_montmul, %function
febls12_m0xd201000000010000_fp12_montmul:
    sub sp, sp, #2160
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

    // Fp12 product. Karatsuba over Fp6 with w^2 = v.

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

    // Fp6 product. Three diagonals, then three pairwise cross terms.

    // Fp2 product. Compute ac, bd and (a+b)(c+d).
    // t82 = mul(a6, b6)
    add x0, sp, #144
    add x1, x27, #288
    add x2, x28, #288
    bl .Lfp_mul
    // t83 = mul(a7, b7)
    add x0, sp, #432
    add x1, x27, #336
    add x2, x28, #336
    bl .Lfp_mul
    // t84 = add(a6, a7)
    add x0, sp, #96
    add x1, x27, #288
    add x2, x27, #336
    bl .Lfp_add
    // t85 = add(b6, b7)
    add x0, sp, #240
    add x1, x28, #288
    add x2, x28, #336
    bl .Lfp_add
    // t86 = mul(t84, t85)
    add x0, sp, #816
    add x1, sp, #96
    add x2, sp, #240
    bl .Lfp_mul
    // t87 = sub(t82, t83)
    add x0, sp, #240
    add x1, sp, #144
    add x2, sp, #432
    bl .Lfp_sub
    // t88 = sub(t86, t82)
    add x0, sp, #96
    add x1, sp, #816
    add x2, sp, #144
    bl .Lfp_sub
    // t89 = sub(t88, t83)
    add x0, sp, #144
    add x1, sp, #96
    add x2, sp, #432
    bl .Lfp_sub

    // Fp2 product. Compute ac, bd and (a+b)(c+d).
    // t90 = mul(a8, b8)
    add x0, sp, #432
    add x1, x27, #384
    add x2, x28, #384
    bl .Lfp_mul
    // t91 = mul(a9, b9)
    add x0, sp, #96
    add x1, x27, #432
    add x2, x28, #432
    bl .Lfp_mul
    // t92 = add(a8, a9)
    add x0, sp, #816
    add x1, x27, #384
    add x2, x27, #432
    bl .Lfp_add
    // t93 = add(b8, b9)
    add x0, sp, #672
    add x1, x28, #384
    add x2, x28, #432
    bl .Lfp_add
    // t94 = mul(t92, t93)
    add x0, sp, #720
    add x1, sp, #816
    add x2, sp, #672
    bl .Lfp_mul
    // t95 = sub(t90, t91)
    add x0, sp, #672
    add x1, sp, #432
    add x2, sp, #96
    bl .Lfp_sub
    // t96 = sub(t94, t90)
    add x0, sp, #816
    add x1, sp, #720
    add x2, sp, #432
    bl .Lfp_sub
    // t97 = sub(t96, t91)
    add x0, sp, #432
    add x1, sp, #816
    add x2, sp, #96
    bl .Lfp_sub

    // Fp2 product. Compute ac, bd and (a+b)(c+d).
    // t98 = mul(a10, b10)
    add x0, sp, #96
    add x1, x27, #480
    add x2, x28, #480
    bl .Lfp_mul
    // t99 = mul(a11, b11)
    add x0, sp, #816
    add x1, x27, #528
    add x2, x28, #528
    bl .Lfp_mul
    // t100 = add(a10, a11)
    add x0, sp, #720
    add x1, x27, #480
    add x2, x27, #528
    bl .Lfp_add
    // t101 = add(b10, b11)
    add x0, sp, #864
    add x1, x28, #480
    add x2, x28, #528
    bl .Lfp_add
    // t102 = mul(t100, t101)
    add x0, sp, #528
    add x1, sp, #720
    add x2, sp, #864
    bl .Lfp_mul
    // t103 = sub(t98, t99)
    add x0, sp, #864
    add x1, sp, #96
    add x2, sp, #816
    bl .Lfp_sub
    // t104 = sub(t102, t98)
    add x0, sp, #720
    add x1, sp, #528
    add x2, sp, #96
    bl .Lfp_sub
    // t105 = sub(t104, t99)
    add x0, sp, #96
    add x1, sp, #720
    add x2, sp, #816
    bl .Lfp_sub
    // t106 = add(a8, a10)
    add x0, sp, #816
    add x1, x27, #384
    add x2, x27, #480
    bl .Lfp_add
    // t107 = add(a9, a11)
    add x0, sp, #720
    add x1, x27, #432
    add x2, x27, #528
    bl .Lfp_add
    // t108 = add(b8, b10)
    add x0, sp, #528
    add x1, x28, #384
    add x2, x28, #480
    bl .Lfp_add
    // t109 = add(b9, b11)
    add x0, sp, #288
    add x1, x28, #432
    add x2, x28, #528
    bl .Lfp_add

    // Fp2 product. Compute ac, bd and (a+b)(c+d).
    // t110 = mul(t106, t108)
    add x0, sp, #768
    add x1, sp, #816
    add x2, sp, #528
    bl .Lfp_mul
    // t111 = mul(t107, t109)
    add x0, sp, #912
    add x1, sp, #720
    add x2, sp, #288
    bl .Lfp_mul
    // t112 = add(t106, t107)
    add x0, sp, #960
    add x1, sp, #816
    add x2, sp, #720
    bl .Lfp_add
    // t113 = add(t108, t109)
    add x0, sp, #720
    add x1, sp, #528
    add x2, sp, #288
    bl .Lfp_add
    // t114 = mul(t112, t113)
    add x0, sp, #288
    add x1, sp, #960
    add x2, sp, #720
    bl .Lfp_mul
    // t115 = sub(t110, t111)
    add x0, sp, #720
    add x1, sp, #768
    add x2, sp, #912
    bl .Lfp_sub
    // t116 = sub(t114, t110)
    add x0, sp, #960
    add x1, sp, #288
    add x2, sp, #768
    bl .Lfp_sub
    // t117 = sub(t116, t111)
    add x0, sp, #768
    add x1, sp, #960
    add x2, sp, #912
    bl .Lfp_sub
    // t118 = sub(t115, t95)
    add x0, sp, #912
    add x1, sp, #720
    add x2, sp, #672
    bl .Lfp_sub
    // t119 = sub(t117, t97)
    add x0, sp, #720
    add x1, sp, #768
    add x2, sp, #432
    bl .Lfp_sub
    // t120 = sub(t118, t103)
    add x0, sp, #768
    add x1, sp, #912
    add x2, sp, #864
    bl .Lfp_sub
    // t121 = sub(t119, t105)
    add x0, sp, #912
    add x1, sp, #720
    add x2, sp, #96
    bl .Lfp_sub
    // t122 = sub(t120, t121)
    add x0, sp, #720
    add x1, sp, #768
    add x2, sp, #912
    bl .Lfp_sub
    // t123 = add(t120, t121)
    add x0, sp, #960
    add x1, sp, #768
    add x2, sp, #912
    bl .Lfp_add
    // t124 = add(t87, t122)
    add x0, sp, #912
    add x1, sp, #240
    add x2, sp, #720
    bl .Lfp_add
    // t125 = add(t89, t123)
    add x0, sp, #720
    add x1, sp, #144
    add x2, sp, #960
    bl .Lfp_add
    // t126 = add(a6, a8)
    add x0, sp, #960
    add x1, x27, #288
    add x2, x27, #384
    bl .Lfp_add
    // t127 = add(a7, a9)
    add x0, sp, #768
    add x1, x27, #336
    add x2, x27, #432
    bl .Lfp_add
    // t128 = add(b6, b8)
    add x0, sp, #288
    add x1, x28, #288
    add x2, x28, #384
    bl .Lfp_add
    // t129 = add(b7, b9)
    add x0, sp, #528
    add x1, x28, #336
    add x2, x28, #432
    bl .Lfp_add

    // Fp2 product. Compute ac, bd and (a+b)(c+d).
    // t130 = mul(t126, t128)
    add x0, sp, #816
    add x1, sp, #960
    add x2, sp, #288
    bl .Lfp_mul
    // t131 = mul(t127, t129)
    add x0, sp, #1008
    add x1, sp, #768
    add x2, sp, #528
    bl .Lfp_mul
    // t132 = add(t126, t127)
    add x0, sp, #1056
    add x1, sp, #960
    add x2, sp, #768
    bl .Lfp_add
    // t133 = add(t128, t129)
    add x0, sp, #768
    add x1, sp, #288
    add x2, sp, #528
    bl .Lfp_add
    // t134 = mul(t132, t133)
    add x0, sp, #528
    add x1, sp, #1056
    add x2, sp, #768
    bl .Lfp_mul
    // t135 = sub(t130, t131)
    add x0, sp, #768
    add x1, sp, #816
    add x2, sp, #1008
    bl .Lfp_sub
    // t136 = sub(t134, t130)
    add x0, sp, #1056
    add x1, sp, #528
    add x2, sp, #816
    bl .Lfp_sub
    // t137 = sub(t136, t131)
    add x0, sp, #816
    add x1, sp, #1056
    add x2, sp, #1008
    bl .Lfp_sub
    // t138 = sub(t135, t87)
    add x0, sp, #1008
    add x1, sp, #768
    add x2, sp, #240
    bl .Lfp_sub
    // t139 = sub(t137, t89)
    add x0, sp, #768
    add x1, sp, #816
    add x2, sp, #144
    bl .Lfp_sub
    // t140 = sub(t138, t95)
    add x0, sp, #816
    add x1, sp, #1008
    add x2, sp, #672
    bl .Lfp_sub
    // t141 = sub(t139, t97)
    add x0, sp, #1008
    add x1, sp, #768
    add x2, sp, #432
    bl .Lfp_sub
    // t142 = sub(t103, t105)
    add x0, sp, #768
    add x1, sp, #864
    add x2, sp, #96
    bl .Lfp_sub
    // t143 = add(t103, t105)
    add x0, sp, #1056
    add x1, sp, #864
    add x2, sp, #96
    bl .Lfp_add
    // t144 = add(t140, t142)
    add x0, sp, #528
    add x1, sp, #816
    add x2, sp, #768
    bl .Lfp_add
    // t145 = add(t141, t143)
    add x0, sp, #768
    add x1, sp, #1008
    add x2, sp, #1056
    bl .Lfp_add
    // t146 = add(a6, a10)
    add x0, sp, #1056
    add x1, x27, #288
    add x2, x27, #480
    bl .Lfp_add
    // t147 = add(a7, a11)
    add x0, sp, #1008
    add x1, x27, #336
    add x2, x27, #528
    bl .Lfp_add
    // t148 = add(b6, b10)
    add x0, sp, #816
    add x1, x28, #288
    add x2, x28, #480
    bl .Lfp_add
    // t149 = add(b7, b11)
    add x0, sp, #288
    add x1, x28, #336
    add x2, x28, #528
    bl .Lfp_add

    // Fp2 product. Compute ac, bd and (a+b)(c+d).
    // t150 = mul(t146, t148)
    add x0, sp, #960
    add x1, sp, #1056
    add x2, sp, #816
    bl .Lfp_mul
    // t151 = mul(t147, t149)
    add x0, sp, #1104
    add x1, sp, #1008
    add x2, sp, #288
    bl .Lfp_mul
    // t152 = add(t146, t147)
    add x0, sp, #1152
    add x1, sp, #1056
    add x2, sp, #1008
    bl .Lfp_add
    // t153 = add(t148, t149)
    add x0, sp, #1008
    add x1, sp, #816
    add x2, sp, #288
    bl .Lfp_add
    // t154 = mul(t152, t153)
    add x0, sp, #288
    add x1, sp, #1152
    add x2, sp, #1008
    bl .Lfp_mul
    // t155 = sub(t150, t151)
    add x0, sp, #1008
    add x1, sp, #960
    add x2, sp, #1104
    bl .Lfp_sub
    // t156 = sub(t154, t150)
    add x0, sp, #1152
    add x1, sp, #288
    add x2, sp, #960
    bl .Lfp_sub
    // t157 = sub(t156, t151)
    add x0, sp, #960
    add x1, sp, #1152
    add x2, sp, #1104
    bl .Lfp_sub
    // t158 = sub(t155, t87)
    add x0, sp, #1104
    add x1, sp, #1008
    add x2, sp, #240
    bl .Lfp_sub
    // t159 = sub(t157, t89)
    add x0, sp, #240
    add x1, sp, #960
    add x2, sp, #144
    bl .Lfp_sub
    // t160 = sub(t158, t103)
    add x0, sp, #144
    add x1, sp, #1104
    add x2, sp, #864
    bl .Lfp_sub
    // t161 = sub(t159, t105)
    add x0, sp, #864
    add x1, sp, #240
    add x2, sp, #96
    bl .Lfp_sub
    // t162 = add(t160, t95)
    add x0, sp, #96
    add x1, sp, #144
    add x2, sp, #672
    bl .Lfp_add
    // t163 = add(t161, t97)
    add x0, sp, #672
    add x1, sp, #864
    add x2, sp, #432
    bl .Lfp_add
    // t164 = sub(t162, t163)
    add x0, sp, #432
    add x1, sp, #96
    add x2, sp, #672
    bl .Lfp_sub
    // t165 = add(t162, t163)
    add x0, sp, #864
    add x1, sp, #96
    add x2, sp, #672
    bl .Lfp_add
    // t166 = add(t42, t164)
    add x0, sp, #144
    add x1, sp, #624
    add x2, sp, #432
    bl .Lfp_add
    // t167 = add(t43, t165)
    add x0, sp, #432
    add x1, sp, #384
    add x2, sp, #864
    bl .Lfp_add
    // t168 = add(t62, t124)
    add x0, sp, #864
    add x1, sp, #480
    add x2, sp, #912
    bl .Lfp_add
    // t169 = add(t63, t125)
    add x0, sp, #240
    add x1, sp, #576
    add x2, sp, #720
    bl .Lfp_add
    // t170 = add(t80, t144)
    add x0, sp, #1104
    add x1, sp, #192
    add x2, sp, #528
    bl .Lfp_add
    // t171 = add(t81, t145)
    add x0, sp, #960
    add x1, sp, #336
    add x2, sp, #768
    bl .Lfp_add
    // t172 = add(a0, a6)
    add x0, sp, #1008
    add x1, x27, #0
    add x2, x27, #288
    bl .Lfp_add
    // t173 = add(a1, a7)
    add x0, sp, #1152
    add x1, x27, #48
    add x2, x27, #336
    bl .Lfp_add
    // t174 = add(a2, a8)
    add x0, sp, #288
    add x1, x27, #96
    add x2, x27, #384
    bl .Lfp_add
    // t175 = add(a3, a9)
    add x0, sp, #816
    add x1, x27, #144
    add x2, x27, #432
    bl .Lfp_add
    // t176 = add(a4, a10)
    add x0, sp, #1056
    add x1, x27, #192
    add x2, x27, #480
    bl .Lfp_add
    // t177 = add(a5, a11)
    add x0, sp, #1200
    add x1, x27, #240
    add x2, x27, #528
    bl .Lfp_add
    // t178 = add(b0, b6)
    add x0, sp, #1248
    add x1, x28, #0
    add x2, x28, #288
    bl .Lfp_add
    // t179 = add(b1, b7)
    add x0, sp, #1296
    add x1, x28, #48
    add x2, x28, #336
    bl .Lfp_add
    // t180 = add(b2, b8)
    add x0, sp, #1344
    add x1, x28, #96
    add x2, x28, #384
    bl .Lfp_add
    // t181 = add(b3, b9)
    add x0, sp, #1392
    add x1, x28, #144
    add x2, x28, #432
    bl .Lfp_add
    // t182 = add(b4, b10)
    add x0, sp, #1440
    add x1, x28, #192
    add x2, x28, #480
    bl .Lfp_add
    // t183 = add(b5, b11)
    add x0, sp, #1488
    add x1, x28, #240
    add x2, x28, #528
    bl .Lfp_add

    // Fp6 product. Three diagonals, then three pairwise cross terms.

    // Fp2 product. Compute ac, bd and (a+b)(c+d).
    // t184 = mul(t172, t178)
    add x0, sp, #1536
    add x1, sp, #1008
    add x2, sp, #1248
    bl .Lfp_mul
    // t185 = mul(t173, t179)
    add x0, sp, #1584
    add x1, sp, #1152
    add x2, sp, #1296
    bl .Lfp_mul
    // t186 = add(t172, t173)
    add x0, sp, #1632
    add x1, sp, #1008
    add x2, sp, #1152
    bl .Lfp_add
    // t187 = add(t178, t179)
    add x0, sp, #1680
    add x1, sp, #1248
    add x2, sp, #1296
    bl .Lfp_add
    // t188 = mul(t186, t187)
    add x0, sp, #1728
    add x1, sp, #1632
    add x2, sp, #1680
    bl .Lfp_mul
    // t189 = sub(t184, t185)
    add x0, sp, #1680
    add x1, sp, #1536
    add x2, sp, #1584
    bl .Lfp_sub
    // t190 = sub(t188, t184)
    add x0, sp, #1632
    add x1, sp, #1728
    add x2, sp, #1536
    bl .Lfp_sub
    // t191 = sub(t190, t185)
    add x0, sp, #1536
    add x1, sp, #1632
    add x2, sp, #1584
    bl .Lfp_sub

    // Fp2 product. Compute ac, bd and (a+b)(c+d).
    // t192 = mul(t174, t180)
    add x0, sp, #1584
    add x1, sp, #288
    add x2, sp, #1344
    bl .Lfp_mul
    // t193 = mul(t175, t181)
    add x0, sp, #1632
    add x1, sp, #816
    add x2, sp, #1392
    bl .Lfp_mul
    // t194 = add(t174, t175)
    add x0, sp, #1728
    add x1, sp, #288
    add x2, sp, #816
    bl .Lfp_add
    // t195 = add(t180, t181)
    add x0, sp, #1776
    add x1, sp, #1344
    add x2, sp, #1392
    bl .Lfp_add
    // t196 = mul(t194, t195)
    add x0, sp, #1824
    add x1, sp, #1728
    add x2, sp, #1776
    bl .Lfp_mul
    // t197 = sub(t192, t193)
    add x0, sp, #1776
    add x1, sp, #1584
    add x2, sp, #1632
    bl .Lfp_sub
    // t198 = sub(t196, t192)
    add x0, sp, #1728
    add x1, sp, #1824
    add x2, sp, #1584
    bl .Lfp_sub
    // t199 = sub(t198, t193)
    add x0, sp, #1584
    add x1, sp, #1728
    add x2, sp, #1632
    bl .Lfp_sub

    // Fp2 product. Compute ac, bd and (a+b)(c+d).
    // t200 = mul(t176, t182)
    add x0, sp, #1632
    add x1, sp, #1056
    add x2, sp, #1440
    bl .Lfp_mul
    // t201 = mul(t177, t183)
    add x0, sp, #1728
    add x1, sp, #1200
    add x2, sp, #1488
    bl .Lfp_mul
    // t202 = add(t176, t177)
    add x0, sp, #1824
    add x1, sp, #1056
    add x2, sp, #1200
    bl .Lfp_add
    // t203 = add(t182, t183)
    add x0, sp, #1872
    add x1, sp, #1440
    add x2, sp, #1488
    bl .Lfp_add
    // t204 = mul(t202, t203)
    add x0, sp, #1920
    add x1, sp, #1824
    add x2, sp, #1872
    bl .Lfp_mul
    // t205 = sub(t200, t201)
    add x0, sp, #1872
    add x1, sp, #1632
    add x2, sp, #1728
    bl .Lfp_sub
    // t206 = sub(t204, t200)
    add x0, sp, #1824
    add x1, sp, #1920
    add x2, sp, #1632
    bl .Lfp_sub
    // t207 = sub(t206, t201)
    add x0, sp, #1632
    add x1, sp, #1824
    add x2, sp, #1728
    bl .Lfp_sub
    // t208 = add(t174, t176)
    add x0, sp, #1728
    add x1, sp, #288
    add x2, sp, #1056
    bl .Lfp_add
    // t209 = add(t175, t177)
    add x0, sp, #1824
    add x1, sp, #816
    add x2, sp, #1200
    bl .Lfp_add
    // t210 = add(t180, t182)
    add x0, sp, #1920
    add x1, sp, #1344
    add x2, sp, #1440
    bl .Lfp_add
    // t211 = add(t181, t183)
    add x0, sp, #1968
    add x1, sp, #1392
    add x2, sp, #1488
    bl .Lfp_add

    // Fp2 product. Compute ac, bd and (a+b)(c+d).
    // t212 = mul(t208, t210)
    add x0, sp, #2016
    add x1, sp, #1728
    add x2, sp, #1920
    bl .Lfp_mul
    // t213 = mul(t209, t211)
    add x0, sp, #2064
    add x1, sp, #1824
    add x2, sp, #1968
    bl .Lfp_mul
    // t214 = add(t208, t209)
    add x0, sp, #2112
    add x1, sp, #1728
    add x2, sp, #1824
    bl .Lfp_add
    // t215 = add(t210, t211)
    add x0, sp, #1824
    add x1, sp, #1920
    add x2, sp, #1968
    bl .Lfp_add
    // t216 = mul(t214, t215)
    add x0, sp, #1968
    add x1, sp, #2112
    add x2, sp, #1824
    bl .Lfp_mul
    // t217 = sub(t212, t213)
    add x0, sp, #1824
    add x1, sp, #2016
    add x2, sp, #2064
    bl .Lfp_sub
    // t218 = sub(t216, t212)
    add x0, sp, #2112
    add x1, sp, #1968
    add x2, sp, #2016
    bl .Lfp_sub
    // t219 = sub(t218, t213)
    add x0, sp, #2016
    add x1, sp, #2112
    add x2, sp, #2064
    bl .Lfp_sub
    // t220 = sub(t217, t197)
    add x0, sp, #2064
    add x1, sp, #1824
    add x2, sp, #1776
    bl .Lfp_sub
    // t221 = sub(t219, t199)
    add x0, sp, #1824
    add x1, sp, #2016
    add x2, sp, #1584
    bl .Lfp_sub
    // t222 = sub(t220, t205)
    add x0, sp, #2016
    add x1, sp, #2064
    add x2, sp, #1872
    bl .Lfp_sub
    // t223 = sub(t221, t207)
    add x0, sp, #2064
    add x1, sp, #1824
    add x2, sp, #1632
    bl .Lfp_sub
    // t224 = sub(t222, t223)
    add x0, sp, #1824
    add x1, sp, #2016
    add x2, sp, #2064
    bl .Lfp_sub
    // t225 = add(t222, t223)
    add x0, sp, #2112
    add x1, sp, #2016
    add x2, sp, #2064
    bl .Lfp_add
    // t226 = add(t189, t224)
    add x0, sp, #2064
    add x1, sp, #1680
    add x2, sp, #1824
    bl .Lfp_add
    // t227 = add(t191, t225)
    add x0, sp, #1824
    add x1, sp, #1536
    add x2, sp, #2112
    bl .Lfp_add
    // t228 = add(t172, t174)
    add x0, sp, #2112
    add x1, sp, #1008
    add x2, sp, #288
    bl .Lfp_add
    // t229 = add(t173, t175)
    add x0, sp, #288
    add x1, sp, #1152
    add x2, sp, #816
    bl .Lfp_add
    // t230 = add(t178, t180)
    add x0, sp, #816
    add x1, sp, #1248
    add x2, sp, #1344
    bl .Lfp_add
    // t231 = add(t179, t181)
    add x0, sp, #1344
    add x1, sp, #1296
    add x2, sp, #1392
    bl .Lfp_add

    // Fp2 product. Compute ac, bd and (a+b)(c+d).
    // t232 = mul(t228, t230)
    add x0, sp, #1392
    add x1, sp, #2112
    add x2, sp, #816
    bl .Lfp_mul
    // t233 = mul(t229, t231)
    add x0, sp, #2016
    add x1, sp, #288
    add x2, sp, #1344
    bl .Lfp_mul
    // t234 = add(t228, t229)
    add x0, sp, #1968
    add x1, sp, #2112
    add x2, sp, #288
    bl .Lfp_add
    // t235 = add(t230, t231)
    add x0, sp, #288
    add x1, sp, #816
    add x2, sp, #1344
    bl .Lfp_add
    // t236 = mul(t234, t235)
    add x0, sp, #1344
    add x1, sp, #1968
    add x2, sp, #288
    bl .Lfp_mul
    // t237 = sub(t232, t233)
    add x0, sp, #288
    add x1, sp, #1392
    add x2, sp, #2016
    bl .Lfp_sub
    // t238 = sub(t236, t232)
    add x0, sp, #1968
    add x1, sp, #1344
    add x2, sp, #1392
    bl .Lfp_sub
    // t239 = sub(t238, t233)
    add x0, sp, #1392
    add x1, sp, #1968
    add x2, sp, #2016
    bl .Lfp_sub
    // t240 = sub(t237, t189)
    add x0, sp, #2016
    add x1, sp, #288
    add x2, sp, #1680
    bl .Lfp_sub
    // t241 = sub(t239, t191)
    add x0, sp, #288
    add x1, sp, #1392
    add x2, sp, #1536
    bl .Lfp_sub
    // t242 = sub(t240, t197)
    add x0, sp, #1392
    add x1, sp, #2016
    add x2, sp, #1776
    bl .Lfp_sub
    // t243 = sub(t241, t199)
    add x0, sp, #2016
    add x1, sp, #288
    add x2, sp, #1584
    bl .Lfp_sub
    // t244 = sub(t205, t207)
    add x0, sp, #288
    add x1, sp, #1872
    add x2, sp, #1632
    bl .Lfp_sub
    // t245 = add(t205, t207)
    add x0, sp, #1968
    add x1, sp, #1872
    add x2, sp, #1632
    bl .Lfp_add
    // t246 = add(t242, t244)
    add x0, sp, #1344
    add x1, sp, #1392
    add x2, sp, #288
    bl .Lfp_add
    // t247 = add(t243, t245)
    add x0, sp, #288
    add x1, sp, #2016
    add x2, sp, #1968
    bl .Lfp_add
    // t248 = add(t172, t176)
    add x0, sp, #1968
    add x1, sp, #1008
    add x2, sp, #1056
    bl .Lfp_add
    // t249 = add(t173, t177)
    add x0, sp, #1056
    add x1, sp, #1152
    add x2, sp, #1200
    bl .Lfp_add
    // t250 = add(t178, t182)
    add x0, sp, #1200
    add x1, sp, #1248
    add x2, sp, #1440
    bl .Lfp_add
    // t251 = add(t179, t183)
    add x0, sp, #1440
    add x1, sp, #1296
    add x2, sp, #1488
    bl .Lfp_add

    // Fp2 product. Compute ac, bd and (a+b)(c+d).
    // t252 = mul(t248, t250)
    add x0, sp, #1488
    add x1, sp, #1968
    add x2, sp, #1200
    bl .Lfp_mul
    // t253 = mul(t249, t251)
    add x0, sp, #1296
    add x1, sp, #1056
    add x2, sp, #1440
    bl .Lfp_mul
    // t254 = add(t248, t249)
    add x0, sp, #1248
    add x1, sp, #1968
    add x2, sp, #1056
    bl .Lfp_add
    // t255 = add(t250, t251)
    add x0, sp, #1056
    add x1, sp, #1200
    add x2, sp, #1440
    bl .Lfp_add
    // t256 = mul(t254, t255)
    add x0, sp, #1440
    add x1, sp, #1248
    add x2, sp, #1056
    bl .Lfp_mul
    // t257 = sub(t252, t253)
    add x0, sp, #1056
    add x1, sp, #1488
    add x2, sp, #1296
    bl .Lfp_sub
    // t258 = sub(t256, t252)
    add x0, sp, #1248
    add x1, sp, #1440
    add x2, sp, #1488
    bl .Lfp_sub
    // t259 = sub(t258, t253)
    add x0, sp, #1488
    add x1, sp, #1248
    add x2, sp, #1296
    bl .Lfp_sub
    // t260 = sub(t257, t189)
    add x0, sp, #1296
    add x1, sp, #1056
    add x2, sp, #1680
    bl .Lfp_sub
    // t261 = sub(t259, t191)
    add x0, sp, #1680
    add x1, sp, #1488
    add x2, sp, #1536
    bl .Lfp_sub
    // t262 = sub(t260, t205)
    add x0, sp, #1536
    add x1, sp, #1296
    add x2, sp, #1872
    bl .Lfp_sub
    // t263 = sub(t261, t207)
    add x0, sp, #1872
    add x1, sp, #1680
    add x2, sp, #1632
    bl .Lfp_sub
    // t264 = add(t262, t197)
    add x0, sp, #1632
    add x1, sp, #1536
    add x2, sp, #1776
    bl .Lfp_add
    // t265 = add(t263, t199)
    add x0, sp, #1776
    add x1, sp, #1872
    add x2, sp, #1584
    bl .Lfp_add
    // t266 = sub(t226, t42)
    add x0, sp, #1584
    add x1, sp, #2064
    add x2, sp, #624
    bl .Lfp_sub
    // t267 = sub(t227, t43)
    add x0, sp, #624
    add x1, sp, #1824
    add x2, sp, #384
    bl .Lfp_sub
    // t268 = sub(t246, t62)
    add x0, sp, #384
    add x1, sp, #1344
    add x2, sp, #480
    bl .Lfp_sub
    // t269 = sub(t247, t63)
    add x0, sp, #480
    add x1, sp, #288
    add x2, sp, #576
    bl .Lfp_sub
    // t270 = sub(t264, t80)
    add x0, sp, #576
    add x1, sp, #1632
    add x2, sp, #192
    bl .Lfp_sub
    // t271 = sub(t265, t81)
    add x0, sp, #192
    add x1, sp, #1776
    add x2, sp, #336
    bl .Lfp_sub
    // t272 = sub(t266, t124)
    add x0, sp, #336
    add x1, sp, #1584
    add x2, sp, #912
    bl .Lfp_sub
    // t273 = sub(t267, t125)
    add x0, sp, #912
    add x1, sp, #624
    add x2, sp, #720
    bl .Lfp_sub
    // t274 = sub(t268, t144)
    add x0, sp, #720
    add x1, sp, #384
    add x2, sp, #528
    bl .Lfp_sub
    // t275 = sub(t269, t145)
    add x0, sp, #528
    add x1, sp, #480
    add x2, sp, #768
    bl .Lfp_sub
    // t276 = sub(t270, t162)
    add x0, sp, #768
    add x1, sp, #576
    add x2, sp, #96
    bl .Lfp_sub
    // t277 = sub(t271, t163)
    add x0, sp, #96
    add x1, sp, #192
    add x2, sp, #672
    bl .Lfp_sub

    // All operand reads are complete. Commit the result in tower order.
    // out[0] = t166
    ldr x3, [sp, #144]
    str x3, [x26, #0]
    ldr x3, [sp, #152]
    str x3, [x26, #8]
    ldr x3, [sp, #160]
    str x3, [x26, #16]
    ldr x3, [sp, #168]
    str x3, [x26, #24]
    ldr x3, [sp, #176]
    str x3, [x26, #32]
    ldr x3, [sp, #184]
    str x3, [x26, #40]
    // out[1] = t167
    ldr x3, [sp, #432]
    str x3, [x26, #48]
    ldr x3, [sp, #440]
    str x3, [x26, #56]
    ldr x3, [sp, #448]
    str x3, [x26, #64]
    ldr x3, [sp, #456]
    str x3, [x26, #72]
    ldr x3, [sp, #464]
    str x3, [x26, #80]
    ldr x3, [sp, #472]
    str x3, [x26, #88]
    // out[2] = t168
    ldr x3, [sp, #864]
    str x3, [x26, #96]
    ldr x3, [sp, #872]
    str x3, [x26, #104]
    ldr x3, [sp, #880]
    str x3, [x26, #112]
    ldr x3, [sp, #888]
    str x3, [x26, #120]
    ldr x3, [sp, #896]
    str x3, [x26, #128]
    ldr x3, [sp, #904]
    str x3, [x26, #136]
    // out[3] = t169
    ldr x3, [sp, #240]
    str x3, [x26, #144]
    ldr x3, [sp, #248]
    str x3, [x26, #152]
    ldr x3, [sp, #256]
    str x3, [x26, #160]
    ldr x3, [sp, #264]
    str x3, [x26, #168]
    ldr x3, [sp, #272]
    str x3, [x26, #176]
    ldr x3, [sp, #280]
    str x3, [x26, #184]
    // out[4] = t170
    ldr x3, [sp, #1104]
    str x3, [x26, #192]
    ldr x3, [sp, #1112]
    str x3, [x26, #200]
    ldr x3, [sp, #1120]
    str x3, [x26, #208]
    ldr x3, [sp, #1128]
    str x3, [x26, #216]
    ldr x3, [sp, #1136]
    str x3, [x26, #224]
    ldr x3, [sp, #1144]
    str x3, [x26, #232]
    // out[5] = t171
    ldr x3, [sp, #960]
    str x3, [x26, #240]
    ldr x3, [sp, #968]
    str x3, [x26, #248]
    ldr x3, [sp, #976]
    str x3, [x26, #256]
    ldr x3, [sp, #984]
    str x3, [x26, #264]
    ldr x3, [sp, #992]
    str x3, [x26, #272]
    ldr x3, [sp, #1000]
    str x3, [x26, #280]
    // out[6] = t272
    ldr x3, [sp, #336]
    str x3, [x26, #288]
    ldr x3, [sp, #344]
    str x3, [x26, #296]
    ldr x3, [sp, #352]
    str x3, [x26, #304]
    ldr x3, [sp, #360]
    str x3, [x26, #312]
    ldr x3, [sp, #368]
    str x3, [x26, #320]
    ldr x3, [sp, #376]
    str x3, [x26, #328]
    // out[7] = t273
    ldr x3, [sp, #912]
    str x3, [x26, #336]
    ldr x3, [sp, #920]
    str x3, [x26, #344]
    ldr x3, [sp, #928]
    str x3, [x26, #352]
    ldr x3, [sp, #936]
    str x3, [x26, #360]
    ldr x3, [sp, #944]
    str x3, [x26, #368]
    ldr x3, [sp, #952]
    str x3, [x26, #376]
    // out[8] = t274
    ldr x3, [sp, #720]
    str x3, [x26, #384]
    ldr x3, [sp, #728]
    str x3, [x26, #392]
    ldr x3, [sp, #736]
    str x3, [x26, #400]
    ldr x3, [sp, #744]
    str x3, [x26, #408]
    ldr x3, [sp, #752]
    str x3, [x26, #416]
    ldr x3, [sp, #760]
    str x3, [x26, #424]
    // out[9] = t275
    ldr x3, [sp, #528]
    str x3, [x26, #432]
    ldr x3, [sp, #536]
    str x3, [x26, #440]
    ldr x3, [sp, #544]
    str x3, [x26, #448]
    ldr x3, [sp, #552]
    str x3, [x26, #456]
    ldr x3, [sp, #560]
    str x3, [x26, #464]
    ldr x3, [sp, #568]
    str x3, [x26, #472]
    // out[10] = t276
    ldr x3, [sp, #768]
    str x3, [x26, #480]
    ldr x3, [sp, #776]
    str x3, [x26, #488]
    ldr x3, [sp, #784]
    str x3, [x26, #496]
    ldr x3, [sp, #792]
    str x3, [x26, #504]
    ldr x3, [sp, #800]
    str x3, [x26, #512]
    ldr x3, [sp, #808]
    str x3, [x26, #520]
    // out[11] = t277
    ldr x3, [sp, #96]
    str x3, [x26, #528]
    ldr x3, [sp, #104]
    str x3, [x26, #536]
    ldr x3, [sp, #112]
    str x3, [x26, #544]
    ldr x3, [sp, #120]
    str x3, [x26, #552]
    ldr x3, [sp, #128]
    str x3, [x26, #560]
    ldr x3, [sp, #136]
    str x3, [x26, #568]

    ldp x29, x30, [sp, #80]
    ldp x27, x28, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp, #0]
    add sp, sp, #2160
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
.size febls12_m0xd201000000010000_fp12_montmul, . - febls12_m0xd201000000010000_fp12_montmul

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
