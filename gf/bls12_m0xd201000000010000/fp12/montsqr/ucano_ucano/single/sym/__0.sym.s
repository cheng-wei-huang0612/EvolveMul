// @id: gf_bls12_m0xd201000000010000_fp12_montsqr__0
// @tags: bls12-381, fp12, montsqr, ucano-ucano
// @parent:
// @note: Fp12 tower arithmetic using canonical Fp leaves and fixed stack slots.
// @frame-bytes: 1584

// ABI: x0 = out, x1 = a. Each buffer holds 12 canonical 6-limb Montgomery coefficients.
// R = 2^384. Exact aliases are supported. Other buffer pairs must be disjoint.
// x19-x24 hold p, x25 holds -1/p modulo 2^64. x18 is never used.
// u^2 = -1, v^3 = 1+u, w^2 = v. Coefficient index = u_exp + 2*v_exp + 6*w_exp.
// Private leaves take x0 = destination, x1 = left, x2 = right. They clobber x3-x17 and NZCV.
// The first 96 frame bytes save x19-x30. All other slots store complete coefficients.

.text
.p2align 4
.global febls12_m0xd201000000010000_fp12_montsqr
.type febls12_m0xd201000000010000_fp12_montsqr, %function
febls12_m0xd201000000010000_fp12_montsqr:
    sub sp, sp, #1584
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

    // Fp12 square. (A+B)(A+vB) - AB - vAB, followed by 2AB.

    // Fp6 product. Three diagonals, then three pairwise cross terms.

    // Fp2 product. Compute ac, bd and (a+b)(c+d).
    // t0 = mul(a0, a6)
    add x0, sp, #96
    add x1, x27, #0
    add x2, x27, #288
    bl .Lfp_mul
    // t1 = mul(a1, a7)
    add x0, sp, #144
    add x1, x27, #48
    add x2, x27, #336
    bl .Lfp_mul
    // t2 = add(a0, a1)
    add x0, sp, #192
    add x1, x27, #0
    add x2, x27, #48
    bl .Lfp_add
    // t3 = add(a6, a7)
    add x0, sp, #240
    add x1, x27, #288
    add x2, x27, #336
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
    // t8 = mul(a2, a8)
    add x0, sp, #144
    add x1, x27, #96
    add x2, x27, #384
    bl .Lfp_mul
    // t9 = mul(a3, a9)
    add x0, sp, #192
    add x1, x27, #144
    add x2, x27, #432
    bl .Lfp_mul
    // t10 = add(a2, a3)
    add x0, sp, #288
    add x1, x27, #96
    add x2, x27, #144
    bl .Lfp_add
    // t11 = add(a8, a9)
    add x0, sp, #336
    add x1, x27, #384
    add x2, x27, #432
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
    // t16 = mul(a4, a10)
    add x0, sp, #192
    add x1, x27, #192
    add x2, x27, #480
    bl .Lfp_mul
    // t17 = mul(a5, a11)
    add x0, sp, #288
    add x1, x27, #240
    add x2, x27, #528
    bl .Lfp_mul
    // t18 = add(a4, a5)
    add x0, sp, #384
    add x1, x27, #192
    add x2, x27, #240
    bl .Lfp_add
    // t19 = add(a10, a11)
    add x0, sp, #432
    add x1, x27, #480
    add x2, x27, #528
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
    // t26 = add(a8, a10)
    add x0, sp, #480
    add x1, x27, #384
    add x2, x27, #480
    bl .Lfp_add
    // t27 = add(a9, a11)
    add x0, sp, #528
    add x1, x27, #432
    add x2, x27, #528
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
    // t46 = add(a6, a8)
    add x0, sp, #528
    add x1, x27, #288
    add x2, x27, #384
    bl .Lfp_add
    // t47 = add(a7, a9)
    add x0, sp, #480
    add x1, x27, #336
    add x2, x27, #432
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
    // t66 = add(a6, a10)
    add x0, sp, #288
    add x1, x27, #288
    add x2, x27, #480
    bl .Lfp_add
    // t67 = add(a7, a11)
    add x0, sp, #528
    add x1, x27, #336
    add x2, x27, #528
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
    // t82 = add(a0, a6)
    add x0, sp, #144
    add x1, x27, #0
    add x2, x27, #288
    bl .Lfp_add
    // t83 = add(a1, a7)
    add x0, sp, #432
    add x1, x27, #48
    add x2, x27, #336
    bl .Lfp_add
    // t84 = add(a2, a8)
    add x0, sp, #96
    add x1, x27, #96
    add x2, x27, #384
    bl .Lfp_add
    // t85 = add(a3, a9)
    add x0, sp, #240
    add x1, x27, #144
    add x2, x27, #432
    bl .Lfp_add
    // t86 = add(a4, a10)
    add x0, sp, #816
    add x1, x27, #192
    add x2, x27, #480
    bl .Lfp_add
    // t87 = add(a5, a11)
    add x0, sp, #672
    add x1, x27, #240
    add x2, x27, #528
    bl .Lfp_add
    // t88 = sub(a10, a11)
    add x0, sp, #720
    add x1, x27, #480
    add x2, x27, #528
    bl .Lfp_sub
    // t89 = add(a10, a11)
    add x0, sp, #864
    add x1, x27, #480
    add x2, x27, #528
    bl .Lfp_add
    // t90 = add(a0, t88)
    add x0, sp, #528
    add x1, x27, #0
    add x2, sp, #720
    bl .Lfp_add
    // t91 = add(a1, t89)
    add x0, sp, #720
    add x1, x27, #48
    add x2, sp, #864
    bl .Lfp_add
    // t92 = add(a2, a6)
    add x0, sp, #864
    add x1, x27, #96
    add x2, x27, #288
    bl .Lfp_add
    // t93 = add(a3, a7)
    add x0, sp, #288
    add x1, x27, #144
    add x2, x27, #336
    bl .Lfp_add
    // t94 = add(a4, a8)
    add x0, sp, #768
    add x1, x27, #192
    add x2, x27, #384
    bl .Lfp_add
    // t95 = add(a5, a9)
    add x0, sp, #912
    add x1, x27, #240
    add x2, x27, #432
    bl .Lfp_add

    // Fp6 product. Three diagonals, then three pairwise cross terms.

    // Fp2 product. Compute ac, bd and (a+b)(c+d).
    // t96 = mul(t82, t90)
    add x0, sp, #960
    add x1, sp, #144
    add x2, sp, #528
    bl .Lfp_mul
    // t97 = mul(t83, t91)
    add x0, sp, #1008
    add x1, sp, #432
    add x2, sp, #720
    bl .Lfp_mul
    // t98 = add(t82, t83)
    add x0, sp, #1056
    add x1, sp, #144
    add x2, sp, #432
    bl .Lfp_add
    // t99 = add(t90, t91)
    add x0, sp, #1104
    add x1, sp, #528
    add x2, sp, #720
    bl .Lfp_add
    // t100 = mul(t98, t99)
    add x0, sp, #1152
    add x1, sp, #1056
    add x2, sp, #1104
    bl .Lfp_mul
    // t101 = sub(t96, t97)
    add x0, sp, #1104
    add x1, sp, #960
    add x2, sp, #1008
    bl .Lfp_sub
    // t102 = sub(t100, t96)
    add x0, sp, #1056
    add x1, sp, #1152
    add x2, sp, #960
    bl .Lfp_sub
    // t103 = sub(t102, t97)
    add x0, sp, #960
    add x1, sp, #1056
    add x2, sp, #1008
    bl .Lfp_sub

    // Fp2 product. Compute ac, bd and (a+b)(c+d).
    // t104 = mul(t84, t92)
    add x0, sp, #1008
    add x1, sp, #96
    add x2, sp, #864
    bl .Lfp_mul
    // t105 = mul(t85, t93)
    add x0, sp, #1056
    add x1, sp, #240
    add x2, sp, #288
    bl .Lfp_mul
    // t106 = add(t84, t85)
    add x0, sp, #1152
    add x1, sp, #96
    add x2, sp, #240
    bl .Lfp_add
    // t107 = add(t92, t93)
    add x0, sp, #1200
    add x1, sp, #864
    add x2, sp, #288
    bl .Lfp_add
    // t108 = mul(t106, t107)
    add x0, sp, #1248
    add x1, sp, #1152
    add x2, sp, #1200
    bl .Lfp_mul
    // t109 = sub(t104, t105)
    add x0, sp, #1200
    add x1, sp, #1008
    add x2, sp, #1056
    bl .Lfp_sub
    // t110 = sub(t108, t104)
    add x0, sp, #1152
    add x1, sp, #1248
    add x2, sp, #1008
    bl .Lfp_sub
    // t111 = sub(t110, t105)
    add x0, sp, #1008
    add x1, sp, #1152
    add x2, sp, #1056
    bl .Lfp_sub

    // Fp2 product. Compute ac, bd and (a+b)(c+d).
    // t112 = mul(t86, t94)
    add x0, sp, #1056
    add x1, sp, #816
    add x2, sp, #768
    bl .Lfp_mul
    // t113 = mul(t87, t95)
    add x0, sp, #1152
    add x1, sp, #672
    add x2, sp, #912
    bl .Lfp_mul
    // t114 = add(t86, t87)
    add x0, sp, #1248
    add x1, sp, #816
    add x2, sp, #672
    bl .Lfp_add
    // t115 = add(t94, t95)
    add x0, sp, #1296
    add x1, sp, #768
    add x2, sp, #912
    bl .Lfp_add
    // t116 = mul(t114, t115)
    add x0, sp, #1344
    add x1, sp, #1248
    add x2, sp, #1296
    bl .Lfp_mul
    // t117 = sub(t112, t113)
    add x0, sp, #1296
    add x1, sp, #1056
    add x2, sp, #1152
    bl .Lfp_sub
    // t118 = sub(t116, t112)
    add x0, sp, #1248
    add x1, sp, #1344
    add x2, sp, #1056
    bl .Lfp_sub
    // t119 = sub(t118, t113)
    add x0, sp, #1056
    add x1, sp, #1248
    add x2, sp, #1152
    bl .Lfp_sub
    // t120 = add(t84, t86)
    add x0, sp, #1152
    add x1, sp, #96
    add x2, sp, #816
    bl .Lfp_add
    // t121 = add(t85, t87)
    add x0, sp, #1248
    add x1, sp, #240
    add x2, sp, #672
    bl .Lfp_add
    // t122 = add(t92, t94)
    add x0, sp, #1344
    add x1, sp, #864
    add x2, sp, #768
    bl .Lfp_add
    // t123 = add(t93, t95)
    add x0, sp, #1392
    add x1, sp, #288
    add x2, sp, #912
    bl .Lfp_add

    // Fp2 product. Compute ac, bd and (a+b)(c+d).
    // t124 = mul(t120, t122)
    add x0, sp, #1440
    add x1, sp, #1152
    add x2, sp, #1344
    bl .Lfp_mul
    // t125 = mul(t121, t123)
    add x0, sp, #1488
    add x1, sp, #1248
    add x2, sp, #1392
    bl .Lfp_mul
    // t126 = add(t120, t121)
    add x0, sp, #1536
    add x1, sp, #1152
    add x2, sp, #1248
    bl .Lfp_add
    // t127 = add(t122, t123)
    add x0, sp, #1248
    add x1, sp, #1344
    add x2, sp, #1392
    bl .Lfp_add
    // t128 = mul(t126, t127)
    add x0, sp, #1392
    add x1, sp, #1536
    add x2, sp, #1248
    bl .Lfp_mul
    // t129 = sub(t124, t125)
    add x0, sp, #1248
    add x1, sp, #1440
    add x2, sp, #1488
    bl .Lfp_sub
    // t130 = sub(t128, t124)
    add x0, sp, #1536
    add x1, sp, #1392
    add x2, sp, #1440
    bl .Lfp_sub
    // t131 = sub(t130, t125)
    add x0, sp, #1440
    add x1, sp, #1536
    add x2, sp, #1488
    bl .Lfp_sub
    // t132 = sub(t129, t109)
    add x0, sp, #1488
    add x1, sp, #1248
    add x2, sp, #1200
    bl .Lfp_sub
    // t133 = sub(t131, t111)
    add x0, sp, #1248
    add x1, sp, #1440
    add x2, sp, #1008
    bl .Lfp_sub
    // t134 = sub(t132, t117)
    add x0, sp, #1440
    add x1, sp, #1488
    add x2, sp, #1296
    bl .Lfp_sub
    // t135 = sub(t133, t119)
    add x0, sp, #1488
    add x1, sp, #1248
    add x2, sp, #1056
    bl .Lfp_sub
    // t136 = sub(t134, t135)
    add x0, sp, #1248
    add x1, sp, #1440
    add x2, sp, #1488
    bl .Lfp_sub
    // t137 = add(t134, t135)
    add x0, sp, #1536
    add x1, sp, #1440
    add x2, sp, #1488
    bl .Lfp_add
    // t138 = add(t101, t136)
    add x0, sp, #1488
    add x1, sp, #1104
    add x2, sp, #1248
    bl .Lfp_add
    // t139 = add(t103, t137)
    add x0, sp, #1248
    add x1, sp, #960
    add x2, sp, #1536
    bl .Lfp_add
    // t140 = add(t82, t84)
    add x0, sp, #1536
    add x1, sp, #144
    add x2, sp, #96
    bl .Lfp_add
    // t141 = add(t83, t85)
    add x0, sp, #96
    add x1, sp, #432
    add x2, sp, #240
    bl .Lfp_add
    // t142 = add(t90, t92)
    add x0, sp, #240
    add x1, sp, #528
    add x2, sp, #864
    bl .Lfp_add
    // t143 = add(t91, t93)
    add x0, sp, #864
    add x1, sp, #720
    add x2, sp, #288
    bl .Lfp_add

    // Fp2 product. Compute ac, bd and (a+b)(c+d).
    // t144 = mul(t140, t142)
    add x0, sp, #288
    add x1, sp, #1536
    add x2, sp, #240
    bl .Lfp_mul
    // t145 = mul(t141, t143)
    add x0, sp, #1440
    add x1, sp, #96
    add x2, sp, #864
    bl .Lfp_mul
    // t146 = add(t140, t141)
    add x0, sp, #1392
    add x1, sp, #1536
    add x2, sp, #96
    bl .Lfp_add
    // t147 = add(t142, t143)
    add x0, sp, #96
    add x1, sp, #240
    add x2, sp, #864
    bl .Lfp_add
    // t148 = mul(t146, t147)
    add x0, sp, #864
    add x1, sp, #1392
    add x2, sp, #96
    bl .Lfp_mul
    // t149 = sub(t144, t145)
    add x0, sp, #96
    add x1, sp, #288
    add x2, sp, #1440
    bl .Lfp_sub
    // t150 = sub(t148, t144)
    add x0, sp, #1392
    add x1, sp, #864
    add x2, sp, #288
    bl .Lfp_sub
    // t151 = sub(t150, t145)
    add x0, sp, #288
    add x1, sp, #1392
    add x2, sp, #1440
    bl .Lfp_sub
    // t152 = sub(t149, t101)
    add x0, sp, #1440
    add x1, sp, #96
    add x2, sp, #1104
    bl .Lfp_sub
    // t153 = sub(t151, t103)
    add x0, sp, #96
    add x1, sp, #288
    add x2, sp, #960
    bl .Lfp_sub
    // t154 = sub(t152, t109)
    add x0, sp, #288
    add x1, sp, #1440
    add x2, sp, #1200
    bl .Lfp_sub
    // t155 = sub(t153, t111)
    add x0, sp, #1440
    add x1, sp, #96
    add x2, sp, #1008
    bl .Lfp_sub
    // t156 = sub(t117, t119)
    add x0, sp, #96
    add x1, sp, #1296
    add x2, sp, #1056
    bl .Lfp_sub
    // t157 = add(t117, t119)
    add x0, sp, #1392
    add x1, sp, #1296
    add x2, sp, #1056
    bl .Lfp_add
    // t158 = add(t154, t156)
    add x0, sp, #864
    add x1, sp, #288
    add x2, sp, #96
    bl .Lfp_add
    // t159 = add(t155, t157)
    add x0, sp, #96
    add x1, sp, #1440
    add x2, sp, #1392
    bl .Lfp_add
    // t160 = add(t82, t86)
    add x0, sp, #1392
    add x1, sp, #144
    add x2, sp, #816
    bl .Lfp_add
    // t161 = add(t83, t87)
    add x0, sp, #816
    add x1, sp, #432
    add x2, sp, #672
    bl .Lfp_add
    // t162 = add(t90, t94)
    add x0, sp, #672
    add x1, sp, #528
    add x2, sp, #768
    bl .Lfp_add
    // t163 = add(t91, t95)
    add x0, sp, #768
    add x1, sp, #720
    add x2, sp, #912
    bl .Lfp_add

    // Fp2 product. Compute ac, bd and (a+b)(c+d).
    // t164 = mul(t160, t162)
    add x0, sp, #912
    add x1, sp, #1392
    add x2, sp, #672
    bl .Lfp_mul
    // t165 = mul(t161, t163)
    add x0, sp, #720
    add x1, sp, #816
    add x2, sp, #768
    bl .Lfp_mul
    // t166 = add(t160, t161)
    add x0, sp, #528
    add x1, sp, #1392
    add x2, sp, #816
    bl .Lfp_add
    // t167 = add(t162, t163)
    add x0, sp, #816
    add x1, sp, #672
    add x2, sp, #768
    bl .Lfp_add
    // t168 = mul(t166, t167)
    add x0, sp, #768
    add x1, sp, #528
    add x2, sp, #816
    bl .Lfp_mul
    // t169 = sub(t164, t165)
    add x0, sp, #816
    add x1, sp, #912
    add x2, sp, #720
    bl .Lfp_sub
    // t170 = sub(t168, t164)
    add x0, sp, #528
    add x1, sp, #768
    add x2, sp, #912
    bl .Lfp_sub
    // t171 = sub(t170, t165)
    add x0, sp, #912
    add x1, sp, #528
    add x2, sp, #720
    bl .Lfp_sub
    // t172 = sub(t169, t101)
    add x0, sp, #720
    add x1, sp, #816
    add x2, sp, #1104
    bl .Lfp_sub
    // t173 = sub(t171, t103)
    add x0, sp, #1104
    add x1, sp, #912
    add x2, sp, #960
    bl .Lfp_sub
    // t174 = sub(t172, t117)
    add x0, sp, #960
    add x1, sp, #720
    add x2, sp, #1296
    bl .Lfp_sub
    // t175 = sub(t173, t119)
    add x0, sp, #1296
    add x1, sp, #1104
    add x2, sp, #1056
    bl .Lfp_sub
    // t176 = add(t174, t109)
    add x0, sp, #1056
    add x1, sp, #960
    add x2, sp, #1200
    bl .Lfp_add
    // t177 = add(t175, t111)
    add x0, sp, #1200
    add x1, sp, #1296
    add x2, sp, #1008
    bl .Lfp_add
    // t178 = sub(t138, t42)
    add x0, sp, #1008
    add x1, sp, #1488
    add x2, sp, #624
    bl .Lfp_sub
    // t179 = sub(t139, t43)
    add x0, sp, #1488
    add x1, sp, #1248
    add x2, sp, #384
    bl .Lfp_sub
    // t180 = sub(t158, t62)
    add x0, sp, #1248
    add x1, sp, #864
    add x2, sp, #480
    bl .Lfp_sub
    // t181 = sub(t159, t63)
    add x0, sp, #864
    add x1, sp, #96
    add x2, sp, #576
    bl .Lfp_sub
    // t182 = sub(t176, t80)
    add x0, sp, #96
    add x1, sp, #1056
    add x2, sp, #192
    bl .Lfp_sub
    // t183 = sub(t177, t81)
    add x0, sp, #1056
    add x1, sp, #1200
    add x2, sp, #336
    bl .Lfp_sub
    // t184 = sub(t80, t81)
    add x0, sp, #1200
    add x1, sp, #192
    add x2, sp, #336
    bl .Lfp_sub
    // t185 = add(t80, t81)
    add x0, sp, #1296
    add x1, sp, #192
    add x2, sp, #336
    bl .Lfp_add
    // t186 = sub(t178, t184)
    add x0, sp, #960
    add x1, sp, #1008
    add x2, sp, #1200
    bl .Lfp_sub
    // t187 = sub(t179, t185)
    add x0, sp, #1200
    add x1, sp, #1488
    add x2, sp, #1296
    bl .Lfp_sub
    // t188 = sub(t180, t42)
    add x0, sp, #1296
    add x1, sp, #1248
    add x2, sp, #624
    bl .Lfp_sub
    // t189 = sub(t181, t43)
    add x0, sp, #1248
    add x1, sp, #864
    add x2, sp, #384
    bl .Lfp_sub
    // t190 = sub(t182, t62)
    add x0, sp, #864
    add x1, sp, #96
    add x2, sp, #480
    bl .Lfp_sub
    // t191 = sub(t183, t63)
    add x0, sp, #96
    add x1, sp, #1056
    add x2, sp, #576
    bl .Lfp_sub
    // t192 = add(t42, t42)
    add x0, sp, #1056
    add x1, sp, #624
    add x2, sp, #624
    bl .Lfp_add
    // t193 = add(t43, t43)
    add x0, sp, #624
    add x1, sp, #384
    add x2, sp, #384
    bl .Lfp_add
    // t194 = add(t62, t62)
    add x0, sp, #384
    add x1, sp, #480
    add x2, sp, #480
    bl .Lfp_add
    // t195 = add(t63, t63)
    add x0, sp, #480
    add x1, sp, #576
    add x2, sp, #576
    bl .Lfp_add
    // t196 = add(t80, t80)
    add x0, sp, #576
    add x1, sp, #192
    add x2, sp, #192
    bl .Lfp_add
    // t197 = add(t81, t81)
    add x0, sp, #192
    add x1, sp, #336
    add x2, sp, #336
    bl .Lfp_add

    // All operand reads are complete. Commit the result in tower order.
    // out[0] = t186
    ldr x3, [sp, #960]
    str x3, [x26, #0]
    ldr x3, [sp, #968]
    str x3, [x26, #8]
    ldr x3, [sp, #976]
    str x3, [x26, #16]
    ldr x3, [sp, #984]
    str x3, [x26, #24]
    ldr x3, [sp, #992]
    str x3, [x26, #32]
    ldr x3, [sp, #1000]
    str x3, [x26, #40]
    // out[1] = t187
    ldr x3, [sp, #1200]
    str x3, [x26, #48]
    ldr x3, [sp, #1208]
    str x3, [x26, #56]
    ldr x3, [sp, #1216]
    str x3, [x26, #64]
    ldr x3, [sp, #1224]
    str x3, [x26, #72]
    ldr x3, [sp, #1232]
    str x3, [x26, #80]
    ldr x3, [sp, #1240]
    str x3, [x26, #88]
    // out[2] = t188
    ldr x3, [sp, #1296]
    str x3, [x26, #96]
    ldr x3, [sp, #1304]
    str x3, [x26, #104]
    ldr x3, [sp, #1312]
    str x3, [x26, #112]
    ldr x3, [sp, #1320]
    str x3, [x26, #120]
    ldr x3, [sp, #1328]
    str x3, [x26, #128]
    ldr x3, [sp, #1336]
    str x3, [x26, #136]
    // out[3] = t189
    ldr x3, [sp, #1248]
    str x3, [x26, #144]
    ldr x3, [sp, #1256]
    str x3, [x26, #152]
    ldr x3, [sp, #1264]
    str x3, [x26, #160]
    ldr x3, [sp, #1272]
    str x3, [x26, #168]
    ldr x3, [sp, #1280]
    str x3, [x26, #176]
    ldr x3, [sp, #1288]
    str x3, [x26, #184]
    // out[4] = t190
    ldr x3, [sp, #864]
    str x3, [x26, #192]
    ldr x3, [sp, #872]
    str x3, [x26, #200]
    ldr x3, [sp, #880]
    str x3, [x26, #208]
    ldr x3, [sp, #888]
    str x3, [x26, #216]
    ldr x3, [sp, #896]
    str x3, [x26, #224]
    ldr x3, [sp, #904]
    str x3, [x26, #232]
    // out[5] = t191
    ldr x3, [sp, #96]
    str x3, [x26, #240]
    ldr x3, [sp, #104]
    str x3, [x26, #248]
    ldr x3, [sp, #112]
    str x3, [x26, #256]
    ldr x3, [sp, #120]
    str x3, [x26, #264]
    ldr x3, [sp, #128]
    str x3, [x26, #272]
    ldr x3, [sp, #136]
    str x3, [x26, #280]
    // out[6] = t192
    ldr x3, [sp, #1056]
    str x3, [x26, #288]
    ldr x3, [sp, #1064]
    str x3, [x26, #296]
    ldr x3, [sp, #1072]
    str x3, [x26, #304]
    ldr x3, [sp, #1080]
    str x3, [x26, #312]
    ldr x3, [sp, #1088]
    str x3, [x26, #320]
    ldr x3, [sp, #1096]
    str x3, [x26, #328]
    // out[7] = t193
    ldr x3, [sp, #624]
    str x3, [x26, #336]
    ldr x3, [sp, #632]
    str x3, [x26, #344]
    ldr x3, [sp, #640]
    str x3, [x26, #352]
    ldr x3, [sp, #648]
    str x3, [x26, #360]
    ldr x3, [sp, #656]
    str x3, [x26, #368]
    ldr x3, [sp, #664]
    str x3, [x26, #376]
    // out[8] = t194
    ldr x3, [sp, #384]
    str x3, [x26, #384]
    ldr x3, [sp, #392]
    str x3, [x26, #392]
    ldr x3, [sp, #400]
    str x3, [x26, #400]
    ldr x3, [sp, #408]
    str x3, [x26, #408]
    ldr x3, [sp, #416]
    str x3, [x26, #416]
    ldr x3, [sp, #424]
    str x3, [x26, #424]
    // out[9] = t195
    ldr x3, [sp, #480]
    str x3, [x26, #432]
    ldr x3, [sp, #488]
    str x3, [x26, #440]
    ldr x3, [sp, #496]
    str x3, [x26, #448]
    ldr x3, [sp, #504]
    str x3, [x26, #456]
    ldr x3, [sp, #512]
    str x3, [x26, #464]
    ldr x3, [sp, #520]
    str x3, [x26, #472]
    // out[10] = t196
    ldr x3, [sp, #576]
    str x3, [x26, #480]
    ldr x3, [sp, #584]
    str x3, [x26, #488]
    ldr x3, [sp, #592]
    str x3, [x26, #496]
    ldr x3, [sp, #600]
    str x3, [x26, #504]
    ldr x3, [sp, #608]
    str x3, [x26, #512]
    ldr x3, [sp, #616]
    str x3, [x26, #520]
    // out[11] = t197
    ldr x3, [sp, #192]
    str x3, [x26, #528]
    ldr x3, [sp, #200]
    str x3, [x26, #536]
    ldr x3, [sp, #208]
    str x3, [x26, #544]
    ldr x3, [sp, #216]
    str x3, [x26, #552]
    ldr x3, [sp, #224]
    str x3, [x26, #560]
    ldr x3, [sp, #232]
    str x3, [x26, #568]

    ldp x29, x30, [sp, #80]
    ldp x27, x28, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp, #0]
    add sp, sp, #1584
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
.size febls12_m0xd201000000010000_fp12_montsqr, . - febls12_m0xd201000000010000_fp12_montsqr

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
