// @id: mull_16384bits__22
// @tags: karatsuba, fixed-width, streamed-finish, pinned-child, prepared-parity
// @parent: mull_16384bits__21
// @note: Prepare the short9 rows across the streamed outer and inner pack phases.
// @wide-recipe: pinned-prepared-short9 __21.sym.s 38753c59e9f669aa800b0f29880706ec8b4e04719a48c17e845dd76600a7b1bf __21.opt.b6b59f24e79726d8.s b6b59f24e79726d82d130d505ef83ea313b8f59377a3640f29b4aa463b888395
// @region-live-gprs: x3, x4, x5, x6, x7, x8, x9, x10, x11, x12
// Source parent: mull/16384bits/sym/__21.sym.s; SHA-256: 38753c59e9f669aa800b0f29880706ec8b4e04719a48c17e845dd76600a7b1bf
// Child archive: mull/8192bits/opt/__21.opt.b6b59f24e79726d8.s; SHA-256: b6b59f24e79726d82d130d505ef83ea313b8f59377a3640f29b4aa463b888395

.text
.p2align 6
.global mul16384
.type mul16384, %function
mul16384:
    stp x19, x20, [sp, #-80]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x30, [sp, #64]
    str x28, [sp, #-16]!
    stp d8, d9, [sp, #-64]!
    stp d10, d11, [sp, #16]
    stp d12, d13, [sp, #32]
    stp d14, d15, [sp, #48]
    mov x19, x0
    mov x20, x1
    mov x21, x2
    sub sp, sp, #4096
    mov x22, sp
    sub sp, sp, #2048
    mov x24, sp
    sub sp, sp, #3, lsl #12
    sub sp, sp, #1392
    sub sp, sp, #2304
    mov x25, sp
    add x28, x25, #3, lsl #12
    add x28, x28, #1392
    mov x0, x24
    add x1, x25, #1152
    add x2, x24, #576
    add x3, x25, #1872
    mov x4, x20
    mov x5, x21
    mov x6, xzr
    mov x7, xzr
    bl .Lwide16384_pinned8192_wk_pack_pair
    mov x0, x19
    mov x1, x20
    mov x2, x21
    mov x3, x24
    mov x4, x25
    bl .Lwide16384_pinned8192_begin
    mov x0, x19
    bl .Lwide16384_pinned8192_finish_difference_prepare
    mov x14, x0
    mov x27, x1
    add x0, x19, #512
    add x1, x25, #2, lsl #12
    add x1, x1, #2032
    add x2, x25, #3, lsl #12
    add x2, x2, #240
    mov x3, x25
    add x4, x20, #1024
    add x5, x21, #1024
    mov x6, x24
    bl .Lwide16384_pinned8192_finish_carry_and_pack
    add x7, x27, x0
    add x7, x7, x1
    add x3, x19, #1536
    mov x8, #512
    bl .Lwide16384_pinned8192_finish_wide_fused_tail
    add x0, x19, #2048
    add x1, x20, #1024
    add x2, x21, #1024
    mov x3, x24
    mov x4, x25
    bl .Lwide16384_pinned8192_begin
    add x0, x22, #2048
    mov x1, x20
    mov x2, x21
    mov x3, #1024
    bl .Lwide_diff_pair
    mov x26, x0
    add x0, x19, #2048
    bl .Lwide16384_pinned8192_finish_difference_prepare
    mov x14, x0
    mov x27, x1
    add x0, x19, #2560
    add x1, x25, #2, lsl #12
    add x1, x1, #2032
    add x2, x25, #3, lsl #12
    add x2, x2, #240
    mov x3, x25
    add x4, x22, #2048
    add x5, x22, #3072
    mov x6, x24
    bl .Lwide16384_pinned8192_finish_carry_and_pack
    add x7, x27, x0
    add x7, x7, x1
    add x3, x19, #3584
    mov x8, #512
    bl .Lwide16384_pinned8192_finish_wide_fused_tail
    mov x0, x22
    add x1, x22, #2048
    add x2, x22, #3072
    mov x3, x24
    mov x4, x25
    bl .Lwide16384_pinned8192_begin
    mov x0, x22
    bl .Lwide16384_pinned8192_finish_difference_prepare
    mov x14, x0
    mov x27, x1
    add x0, x22, #512
    add x1, x25, #2, lsl #12
    add x1, x1, #2032
    add x2, x25, #3, lsl #12
    add x2, x2, #240
    bl .Lwide16384_pinned8192_finish_difference_stream_carry
    add x7, x27, x0
    add x7, x7, x1
    add x3, x22, #1536
    mov x8, #512
    bl .Lwide16384_pinned8192_finish_wide_fused_tail
    mov x0, x19
    add x1, x19, #2048
    mov x2, x22
    mov x4, x26
    add x3, x19, #1024
    mov x8, #1024
    bl .Lwide_recombine
    add sp, sp, #2304
    add sp, sp, #1392
    add sp, sp, #3, lsl #12
    add sp, sp, #2048
    add sp, sp, #4096
    ldp d14, d15, [sp, #48]
    ldp d12, d13, [sp, #32]
    ldp d10, d11, [sp, #16]
    ldp d8, d9, [sp], #64
    ldr x28, [sp], #16
    ldp x27, x30, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #80
    ret
.size mul16384, .-mul16384
.p2align 4
.Lwide_diff_pair:
    // x0 = contiguous difference buffers, x1/x2 = input pair, x3 = half bytes.
    mov x4, #1
    mov x5, #1
    add x6, x1, x3
    add x7, x2, x3
    add x8, x0, x3
.Lwide_dual_difference:
slothy_zone0_begin:
    ldp x<left0>, x<left1>, [x6, #0]
    ldp x<left2>, x<left3>, [x6, #16]
    ldp x<right0>, x<right1>, [x1, #0]
    ldp x<right2>, x<right3>, [x1, #16]
    cmp x4, #1
    sbcs x<word0>, x<left0>, x<right0>
    sbcs x<word1>, x<left1>, x<right1>
    sbcs x<word2>, x<left2>, x<right2>
    sbcs x<word3>, x<left3>, x<right3>
    cset x4, cs
    stp x<word0>, x<word1>, [x0, #0]
    stp x<word2>, x<word3>, [x0, #16]
    ldp x<left0>, x<left1>, [x2, #0]
    ldp x<left2>, x<left3>, [x2, #16]
    ldp x<right0>, x<right1>, [x7, #0]
    ldp x<right2>, x<right3>, [x7, #16]
    cmp x5, #1
    sbcs x<word0>, x<left0>, x<right0>
    sbcs x<word1>, x<left1>, x<right1>
    sbcs x<word2>, x<left2>, x<right2>
    sbcs x<word3>, x<left3>, x<right3>
    cset x5, cs
    stp x<word0>, x<word1>, [x8, #0]
    stp x<word2>, x<word3>, [x8, #16]
slothy_zone0_end:
    add x0, x0, #32
    add x1, x1, #32
    add x2, x2, #32
    add x6, x6, #32
    add x7, x7, #32
    add x8, x8, #32
    sub x3, x3, #32
    cbnz x3, .Lwide_dual_difference
    sub x4, x4, #1
    sub x5, x5, #1
    sub x3, x8, x0
    sub x8, x8, x3
    sub x0, x0, x3
    and x6, x4, #1
    and x7, x5, #1
.Lwide_dual_absolute:
slothy_zone1_begin:
    ldp x<word0>, x<word1>, [x0, #0]
    ldp x<word2>, x<word3>, [x0, #16]
    eor x<word0>, x<word0>, x4
    eor x<word1>, x<word1>, x4
    eor x<word2>, x<word2>, x4
    eor x<word3>, x<word3>, x4
    cmp x6, #1
    adcs x<word0>, x<word0>, xzr
    adcs x<word1>, x<word1>, xzr
    adcs x<word2>, x<word2>, xzr
    adcs x<word3>, x<word3>, xzr
    cset x6, cs
    stp x<word0>, x<word1>, [x0, #0]
    stp x<word2>, x<word3>, [x0, #16]
    ldp x<word0>, x<word1>, [x8, #0]
    ldp x<word2>, x<word3>, [x8, #16]
    eor x<word0>, x<word0>, x5
    eor x<word1>, x<word1>, x5
    eor x<word2>, x<word2>, x5
    eor x<word3>, x<word3>, x5
    cmp x7, #1
    adcs x<word0>, x<word0>, xzr
    adcs x<word1>, x<word1>, xzr
    adcs x<word2>, x<word2>, xzr
    adcs x<word3>, x<word3>, xzr
    cset x7, cs
    stp x<word0>, x<word1>, [x8, #0]
    stp x<word2>, x<word3>, [x8, #16]
slothy_zone1_end:
    add x0, x0, #32
    add x8, x8, #32
    sub x3, x3, #32
    cbnz x3, .Lwide_dual_absolute
    eor x0, x4, x5
    ret

.Lwide_recombine:
    // Six fixed cursors for P0, P1, Q0, Q1, and the two halves of |D|.
    mov x12, x8
    mov x6, x4
    mov x4, x2
    add x5, x4, x8
    mov x2, x1
    mov x1, x3
    add x3, x2, x8
    mov x7, #0
    mov x8, #0
    and x9, x6, #1
    mov x10, #0
    mov x11, #0
.Lwide_shared_overlap:
slothy_zone2_begin:
    ldp x<pl0>, x<pl1>, [x1, #0]
    ldp x<qh0>, x<qh1>, [x2, #0]
    cmp x7, #1
    adcs x<overlap0>, x<pl0>, x<qh0>
    adcs x<overlap1>, x<pl1>, x<qh1>
    cset x7, cs
    ldp x<term0>, x<term1>, [x0, #0]
    cmp x8, #1
    adcs x<sum0>, x<term0>, x<overlap0>
    adcs x<sum1>, x<term1>, x<overlap1>
    cset x8, cs
    cmp x9, #1
    ldr x<delta>, [x4, #0]
    eor x<delta>, x<delta>, x6
    adcs x<sum0>, x<sum0>, x<delta>
    ldr x<delta>, [x4, #8]
    eor x<delta>, x<delta>, x6
    adcs x<sum1>, x<sum1>, x<delta>
    cset x9, cs
    stp x<sum0>, x<sum1>, [x1, #0]
    ldp x<term0>, x<term1>, [x3, #0]
    cmp x10, #1
    adcs x<sum0>, x<term0>, x<overlap0>
    adcs x<sum1>, x<term1>, x<overlap1>
    cset x10, cs
    cmp x11, #1
    ldr x<delta>, [x5, #0]
    eor x<delta>, x<delta>, x6
    adcs x<sum0>, x<sum0>, x<delta>
    ldr x<delta>, [x5, #8]
    eor x<delta>, x<delta>, x6
    adcs x<sum1>, x<sum1>, x<delta>
    cset x11, cs
    stp x<sum0>, x<sum1>, [x2, #0]
    ldp x<pl0>, x<pl1>, [x1, #16]
    ldp x<qh0>, x<qh1>, [x2, #16]
    cmp x7, #1
    adcs x<overlap0>, x<pl0>, x<qh0>
    adcs x<overlap1>, x<pl1>, x<qh1>
    cset x7, cs
    ldp x<term0>, x<term1>, [x0, #16]
    cmp x8, #1
    adcs x<sum0>, x<term0>, x<overlap0>
    adcs x<sum1>, x<term1>, x<overlap1>
    cset x8, cs
    cmp x9, #1
    ldr x<delta>, [x4, #16]
    eor x<delta>, x<delta>, x6
    adcs x<sum0>, x<sum0>, x<delta>
    ldr x<delta>, [x4, #24]
    eor x<delta>, x<delta>, x6
    adcs x<sum1>, x<sum1>, x<delta>
    cset x9, cs
    stp x<sum0>, x<sum1>, [x1, #16]
    ldp x<term0>, x<term1>, [x3, #16]
    cmp x10, #1
    adcs x<sum0>, x<term0>, x<overlap0>
    adcs x<sum1>, x<term1>, x<overlap1>
    cset x10, cs
    cmp x11, #1
    ldr x<delta>, [x5, #16]
    eor x<delta>, x<delta>, x6
    adcs x<sum0>, x<sum0>, x<delta>
    ldr x<delta>, [x5, #24]
    eor x<delta>, x<delta>, x6
    adcs x<sum1>, x<sum1>, x<delta>
    cset x11, cs
    stp x<sum0>, x<sum1>, [x2, #16]
slothy_zone2_end:
    add x0, x0, #32
    add x1, x1, #32
    add x2, x2, #32
    add x3, x3, #32
    add x4, x4, #32
    add x5, x5, #32
    sub x12, x12, #32
    cbnz x12, .Lwide_shared_overlap
    // Both partial sums include the carry out of P1 + Q0.
    // x6 adds the signed extension of the difference only to the upper block.
    sub x12, x2, x1
    add x8, x8, x9
    add x8, x8, x7
    add x10, x10, x11
    add x10, x10, x7
    add x10, x10, x6
    mov x0, x1
    mov x3, x12
.Lwide_normalize_w2:
slothy_zone3_begin:
    ldp x<word0>, x<word1>, [x0, #0]
    ldp x<word2>, x<word3>, [x0, #16]
    adds x<word0>, x<word0>, x8
    adcs x<word1>, x<word1>, xzr
    adcs x<word2>, x<word2>, xzr
    adcs x<word3>, x<word3>, xzr
    cset x8, cs
    stp x<word0>, x<word1>, [x0, #0]
    stp x<word2>, x<word3>, [x0, #16]
slothy_zone3_end:
    add x0, x0, #32
    sub x3, x3, #32
    cbnz x3, .Lwide_normalize_w2
    add x8, x8, x10
    mov x3, x12
.Lwide_normalize_w3:
slothy_zone4_begin:
    ldp x<word0>, x<word1>, [x0, #0]
    ldp x<word2>, x<word3>, [x0, #16]
    adds x<word0>, x<word0>, x8
    adcs x<word1>, x<word1>, xzr
    adcs x<word2>, x<word2>, xzr
    adcs x<word3>, x<word3>, xzr
    cset x8, cs
    stp x<word0>, x<word1>, [x0, #0]
    stp x<word2>, x<word3>, [x0, #16]
slothy_zone4_end:
    add x0, x0, #32
    sub x3, x3, #32
    cbnz x3, .Lwide_normalize_w3
    ret

.p2align 5
.Lwide16384_pinned8192_begin:
    stp x19, x20, [sp, #-48]!
    stp x21, x22, [sp, #16]
    stp x23, x30, [sp, #32]
    mov x19, x0
    mov x20, x1
    mov x21, x2
    mov x22, x3
    mov x23, x4
    mov x0, x23
    mov x1, x22
    bl .Lwide16384_pinned8192_wk_compute
    mov x0, x19
    add x1, x23, #2, lsl #12
    add x1, x1, #2032
    add x2, x23, #3, lsl #12
    add x2, x2, #240
    mov x3, x23
    add x4, x20, #512
    add x5, x21, #512
    mov x6, xzr
    mov x7, xzr
    bl .Lwide16384_pinned8192_wk_pack_carry
    mov x0, x23
    mov x1, x23
    bl .Lwide16384_pinned8192_wk_compute
    add x0, x19, #1024
    add x1, x23, #2, lsl #12
    add x1, x1, #2032
    add x2, x23, #3, lsl #12
    add x2, x2, #240
    mov x3, x23
    mov x4, x22
    bl .Lwide16384_pinned8192_wk_local_difference_pack
    mov x0, x23
    mov x1, x23
    bl .Lwide16384_pinned8192_wk_compute
    ldp x23, x30, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #48
    ret
.p2align 4
.p2align 6
.type .Lwide_leaf4096, %function
.p2align 5
.Lwide16384_pinned8192_wk_compute:
    stp x19, x20, [sp, #-48]!
    stp x21, x22, [sp, #16]
    stp x23, x30, [sp, #32]
    stp d8, d9, [sp, #-64]!
    stp d10, d11, [sp, #16]
    stp d12, d13, [sp, #32]
    stp d14, d15, [sp, #48]
    mov x22, x0
    mov x23, x1
    add x1, x23, #0
    add x2, x23, #576
    add x0, x22, #2592
    str xzr, [x0, #840]
    add x3, x28, #0
    bl .Lwide16384_pinned8192_wk_fused_short9
    add x1, x23, #144
    add x2, x23, #720
    add x0, x22, #3440
    str xzr, [x0, #840]
    add x3, x28, #288
    bl .Lwide16384_pinned8192_wk_fused_short9
    add x1, x22, #1152
    add x2, x22, #1872
    add x0, x22, #1, lsl #12
    add x0, x0, #192
    str xzr, [x0, #840]
    add x3, x28, #1152
    bl .Lwide16384_pinned8192_wk_fused_short9
    add x1, x23, #288
    add x2, x23, #864
    add x0, x22, #1, lsl #12
    add x0, x0, #1040
    str xzr, [x0, #840]
    add x3, x28, #576
    bl .Lwide16384_pinned8192_wk_fused_short9
    add x1, x23, #432
    add x2, x23, #1008
    add x0, x22, #1, lsl #12
    add x0, x0, #1888
    str xzr, [x0, #840]
    add x3, x28, #864
    bl .Lwide16384_pinned8192_wk_fused_short9
    add x1, x22, #1296
    add x2, x22, #2016
    add x0, x22, #1, lsl #12
    add x0, x0, #2736
    str xzr, [x0, #840]
    add x3, x28, #1440
    bl .Lwide16384_pinned8192_wk_fused_short9
    add x1, x22, #1440
    add x2, x22, #2160
    add x0, x22, #1, lsl #12
    add x0, x0, #3584
    str xzr, [x0, #840]
    add x3, x28, #1728
    bl .Lwide16384_pinned8192_wk_fused_short9
    add x1, x22, #1584
    add x2, x22, #2304
    add x0, x22, #2, lsl #12
    add x0, x0, #336
    str xzr, [x0, #840]
    add x3, x28, #2016
    bl .Lwide16384_pinned8192_wk_fused_short9
    add x1, x22, #1728
    add x2, x22, #2448
    add x0, x22, #2, lsl #12
    add x0, x0, #1184
    str xzr, [x0, #840]
    bl .Lwide16384_pinned8192_wk_raw_streams
    add x0, x22, #2, lsl #12
    add x0, x0, #2032
    add x1, x22, #2592
    add x2, x22, #3, lsl #12
    add x2, x2, #240
    add x3, x22, #3152
    bl .Lwide16384_pinned8192_wk_project_joint
    ldp d14, d15, [sp, #48]
    ldp d12, d13, [sp, #32]
    ldp d10, d11, [sp, #16]
    ldp d8, d9, [sp], #64
    ldp x23, x30, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #48
    ret
.p2align 5
.Lwide16384_pinned8192_wk_pack_pair:
    mov x9, x1
    mov x8, x2
    mov x1, x4
    mov x2, x5
    add x10, x1, #256
    add x11, x2, #256
    adr x12, .Lwide16384_pinned8192_wk_round_shifts
    ldr q31, [x12]
    fmov d28, x6
    ins v28.d[1], x7
    shl v28.2d, v28.2d, #24
    ldur d16, [x1, #0]
    ldur d30, [x2, #0]
    zip1 v16.2d, v16.2d, v30.2d
    shl v29.2d, v16.2d, #3
    ushr v30.2d, v16.2d, #25
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x1, #7]
    ldur d30, [x2, #7]
    zip1 v17.2d, v17.2d, v30.2d
    shl v29.2d, v17.2d, #2
    ushr v30.2d, v17.2d, #26
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v0.2d, v16.2d, v17.2d
    zip2 v4.2d, v16.2d, v17.2d
    str q0, [x0, #0]
    str q4, [x8, #0]
    sub v12.4s, v17.4s, v16.4s
    addp v8.4s, v0.4s, v4.4s
    str q8, [x28, #0]
    str q12, [x28, #144]
    ldur d16, [x1, #128]
    ldur d30, [x2, #128]
    zip1 v16.2d, v16.2d, v30.2d
    shl v29.2d, v16.2d, #1
    ushr v30.2d, v16.2d, #27
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x1, #135]
    ldur d30, [x2, #135]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v30.2d, v17.2d, #28
    trn1 v17.4s, v17.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v1.2d, v16.2d, v17.2d
    zip2 v5.2d, v16.2d, v17.2d
    str q1, [x0, #144]
    str q5, [x8, #144]
    sub v13.4s, v17.4s, v16.4s
    addp v9.4s, v1.4s, v5.4s
    str q9, [x28, #288]
    str q13, [x28, #432]
    ldur d16, [x10, #0]
    ldur d30, [x11, #0]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #1
    ushr v30.2d, v16.2d, #29
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x10, #7]
    ldur d30, [x11, #7]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v29.2d, v17.2d, #2
    ushr v30.2d, v17.2d, #30
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v2.2d, v16.2d, v17.2d
    zip2 v6.2d, v16.2d, v17.2d
    str q2, [x0, #288]
    str q6, [x8, #288]
    sub v14.4s, v17.4s, v16.4s
    addp v10.4s, v2.4s, v6.4s
    str q10, [x28, #576]
    str q14, [x28, #720]
    ldur d16, [x10, #128]
    ldur d30, [x11, #128]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #3
    ushr v30.2d, v16.2d, #31
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x10, #135]
    ldur d30, [x11, #135]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v29.2d, v17.2d, #4
    ushr v30.2d, v17.2d, #32
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v3.2d, v16.2d, v17.2d
    zip2 v7.2d, v16.2d, v17.2d
    str q3, [x0, #432]
    str q7, [x8, #432]
    sub v15.4s, v17.4s, v16.4s
    addp v11.4s, v3.4s, v7.4s
    str q11, [x28, #864]
    str q15, [x28, #1008]
    sub v16.4s, v1.4s, v0.4s
    sub v17.4s, v3.4s, v2.4s
    sub v18.4s, v2.4s, v0.4s
    sub v19.4s, v3.4s, v1.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x9, #0]
    str q17, [x9, #144]
    str q18, [x9, #288]
    str q19, [x9, #432]
    str q20, [x9, #576]
    sub v16.4s, v5.4s, v4.4s
    sub v17.4s, v7.4s, v6.4s
    sub v18.4s, v6.4s, v4.4s
    sub v19.4s, v7.4s, v5.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x3, #0]
    str q17, [x3, #144]
    str q18, [x3, #288]
    str q19, [x3, #432]
    str q20, [x3, #576]
    sub v21.4s, v9.4s, v8.4s
    sub v22.4s, v13.4s, v12.4s
    str q21, [x28, #1152]
    str q22, [x28, #1296]
    sub v21.4s, v11.4s, v10.4s
    sub v22.4s, v15.4s, v14.4s
    str q21, [x28, #1440]
    str q22, [x28, #1584]
    sub v21.4s, v10.4s, v8.4s
    sub v22.4s, v14.4s, v12.4s
    str q21, [x28, #1728]
    str q22, [x28, #1872]
    sub v21.4s, v11.4s, v9.4s
    sub v22.4s, v15.4s, v13.4s
    str q21, [x28, #2016]
    str q22, [x28, #2160]
    ldur d16, [x1, #14]
    ldur d30, [x2, #14]
    zip1 v16.2d, v16.2d, v30.2d
    shl v29.2d, v16.2d, #1
    ushr v30.2d, v16.2d, #27
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x1, #21]
    ldur d30, [x2, #21]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v30.2d, v17.2d, #28
    trn1 v17.4s, v17.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v0.2d, v16.2d, v17.2d
    zip2 v4.2d, v16.2d, v17.2d
    str q0, [x0, #16]
    str q4, [x8, #16]
    sub v12.4s, v17.4s, v16.4s
    addp v8.4s, v0.4s, v4.4s
    str q8, [x28, #16]
    str q12, [x28, #160]
    ldur d16, [x1, #142]
    ldur d30, [x2, #142]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #1
    ushr v30.2d, v16.2d, #29
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x1, #149]
    ldur d30, [x2, #149]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v29.2d, v17.2d, #2
    ushr v30.2d, v17.2d, #30
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v1.2d, v16.2d, v17.2d
    zip2 v5.2d, v16.2d, v17.2d
    str q1, [x0, #160]
    str q5, [x8, #160]
    sub v13.4s, v17.4s, v16.4s
    addp v9.4s, v1.4s, v5.4s
    str q9, [x28, #304]
    str q13, [x28, #448]
    ldur d16, [x10, #14]
    ldur d30, [x11, #14]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #3
    ushr v30.2d, v16.2d, #31
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x10, #21]
    ldur d30, [x11, #21]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v29.2d, v17.2d, #4
    ushr v30.2d, v17.2d, #32
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v2.2d, v16.2d, v17.2d
    zip2 v6.2d, v16.2d, v17.2d
    str q2, [x0, #304]
    str q6, [x8, #304]
    sub v14.4s, v17.4s, v16.4s
    addp v10.4s, v2.4s, v6.4s
    str q10, [x28, #592]
    str q14, [x28, #736]
    ldur d16, [x10, #142]
    ldur d30, [x11, #142]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #5
    ldur d16, [x10, #143]
    ldur d30, [x11, #143]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v30.2d, v16.2d, #25
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x10, #150]
    ldur d30, [x11, #150]
    zip1 v17.2d, v17.2d, v30.2d
    shl v29.2d, v17.2d, #2
    ushr v30.2d, v17.2d, #26
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v3.2d, v16.2d, v17.2d
    zip2 v7.2d, v16.2d, v17.2d
    str q3, [x0, #448]
    str q7, [x8, #448]
    sub v15.4s, v17.4s, v16.4s
    addp v11.4s, v3.4s, v7.4s
    str q11, [x28, #880]
    str q15, [x28, #1024]
    sub v16.4s, v1.4s, v0.4s
    sub v17.4s, v3.4s, v2.4s
    sub v18.4s, v2.4s, v0.4s
    sub v19.4s, v3.4s, v1.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x9, #16]
    str q17, [x9, #160]
    str q18, [x9, #304]
    str q19, [x9, #448]
    str q20, [x9, #592]
    sub v16.4s, v5.4s, v4.4s
    sub v17.4s, v7.4s, v6.4s
    sub v18.4s, v6.4s, v4.4s
    sub v19.4s, v7.4s, v5.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x3, #16]
    str q17, [x3, #160]
    str q18, [x3, #304]
    str q19, [x3, #448]
    str q20, [x3, #592]
    sub v21.4s, v9.4s, v8.4s
    sub v22.4s, v13.4s, v12.4s
    str q21, [x28, #1168]
    str q22, [x28, #1312]
    sub v21.4s, v11.4s, v10.4s
    sub v22.4s, v15.4s, v14.4s
    str q21, [x28, #1456]
    str q22, [x28, #1600]
    sub v21.4s, v10.4s, v8.4s
    sub v22.4s, v14.4s, v12.4s
    str q21, [x28, #1744]
    str q22, [x28, #1888]
    sub v21.4s, v11.4s, v9.4s
    sub v22.4s, v15.4s, v13.4s
    str q21, [x28, #2032]
    str q22, [x28, #2176]
    ldur d16, [x1, #28]
    ldur d30, [x2, #28]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #1
    ushr v30.2d, v16.2d, #29
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x1, #35]
    ldur d30, [x2, #35]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v29.2d, v17.2d, #2
    ushr v30.2d, v17.2d, #30
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v0.2d, v16.2d, v17.2d
    zip2 v4.2d, v16.2d, v17.2d
    str q0, [x0, #32]
    str q4, [x8, #32]
    sub v12.4s, v17.4s, v16.4s
    addp v8.4s, v0.4s, v4.4s
    str q8, [x28, #32]
    str q12, [x28, #176]
    ldur d16, [x1, #156]
    ldur d30, [x2, #156]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #3
    ushr v30.2d, v16.2d, #31
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x1, #163]
    ldur d30, [x2, #163]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v29.2d, v17.2d, #4
    ushr v30.2d, v17.2d, #32
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v1.2d, v16.2d, v17.2d
    zip2 v5.2d, v16.2d, v17.2d
    str q1, [x0, #176]
    str q5, [x8, #176]
    sub v13.4s, v17.4s, v16.4s
    addp v9.4s, v1.4s, v5.4s
    str q9, [x28, #320]
    str q13, [x28, #464]
    ldur d16, [x10, #28]
    ldur d30, [x11, #28]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #5
    ldur d16, [x10, #29]
    ldur d30, [x11, #29]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v30.2d, v16.2d, #25
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x10, #36]
    ldur d30, [x11, #36]
    zip1 v17.2d, v17.2d, v30.2d
    shl v29.2d, v17.2d, #2
    ushr v30.2d, v17.2d, #26
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v2.2d, v16.2d, v17.2d
    zip2 v6.2d, v16.2d, v17.2d
    str q2, [x0, #320]
    str q6, [x8, #320]
    sub v14.4s, v17.4s, v16.4s
    addp v10.4s, v2.4s, v6.4s
    str q10, [x28, #608]
    str q14, [x28, #752]
    ldur d16, [x10, #157]
    ldur d30, [x11, #157]
    zip1 v16.2d, v16.2d, v30.2d
    shl v29.2d, v16.2d, #1
    ushr v30.2d, v16.2d, #27
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x10, #164]
    ldur d30, [x11, #164]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v30.2d, v17.2d, #28
    trn1 v17.4s, v17.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v3.2d, v16.2d, v17.2d
    zip2 v7.2d, v16.2d, v17.2d
    str q3, [x0, #464]
    str q7, [x8, #464]
    sub v15.4s, v17.4s, v16.4s
    addp v11.4s, v3.4s, v7.4s
    str q11, [x28, #896]
    str q15, [x28, #1040]
    sub v16.4s, v1.4s, v0.4s
    sub v17.4s, v3.4s, v2.4s
    sub v18.4s, v2.4s, v0.4s
    sub v19.4s, v3.4s, v1.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x9, #32]
    str q17, [x9, #176]
    str q18, [x9, #320]
    str q19, [x9, #464]
    str q20, [x9, #608]
    sub v16.4s, v5.4s, v4.4s
    sub v17.4s, v7.4s, v6.4s
    sub v18.4s, v6.4s, v4.4s
    sub v19.4s, v7.4s, v5.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x3, #32]
    str q17, [x3, #176]
    str q18, [x3, #320]
    str q19, [x3, #464]
    str q20, [x3, #608]
    sub v21.4s, v9.4s, v8.4s
    sub v22.4s, v13.4s, v12.4s
    str q21, [x28, #1184]
    str q22, [x28, #1328]
    sub v21.4s, v11.4s, v10.4s
    sub v22.4s, v15.4s, v14.4s
    str q21, [x28, #1472]
    str q22, [x28, #1616]
    sub v21.4s, v10.4s, v8.4s
    sub v22.4s, v14.4s, v12.4s
    str q21, [x28, #1760]
    str q22, [x28, #1904]
    sub v21.4s, v11.4s, v9.4s
    sub v22.4s, v15.4s, v13.4s
    str q21, [x28, #2048]
    str q22, [x28, #2192]
    ldur d16, [x1, #42]
    ldur d30, [x2, #42]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #3
    ushr v30.2d, v16.2d, #31
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x1, #49]
    ldur d30, [x2, #49]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v29.2d, v17.2d, #4
    ushr v30.2d, v17.2d, #32
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v0.2d, v16.2d, v17.2d
    zip2 v4.2d, v16.2d, v17.2d
    str q0, [x0, #48]
    str q4, [x8, #48]
    sub v12.4s, v17.4s, v16.4s
    addp v8.4s, v0.4s, v4.4s
    str q8, [x28, #48]
    str q12, [x28, #192]
    ldur d16, [x1, #170]
    ldur d30, [x2, #170]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #5
    ldur d16, [x1, #171]
    ldur d30, [x2, #171]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v30.2d, v16.2d, #25
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x1, #178]
    ldur d30, [x2, #178]
    zip1 v17.2d, v17.2d, v30.2d
    shl v29.2d, v17.2d, #2
    ushr v30.2d, v17.2d, #26
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v1.2d, v16.2d, v17.2d
    zip2 v5.2d, v16.2d, v17.2d
    str q1, [x0, #192]
    str q5, [x8, #192]
    sub v13.4s, v17.4s, v16.4s
    addp v9.4s, v1.4s, v5.4s
    str q9, [x28, #336]
    str q13, [x28, #480]
    ldur d16, [x10, #43]
    ldur d30, [x11, #43]
    zip1 v16.2d, v16.2d, v30.2d
    shl v29.2d, v16.2d, #1
    ushr v30.2d, v16.2d, #27
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x10, #50]
    ldur d30, [x11, #50]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v30.2d, v17.2d, #28
    trn1 v17.4s, v17.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v2.2d, v16.2d, v17.2d
    zip2 v6.2d, v16.2d, v17.2d
    str q2, [x0, #336]
    str q6, [x8, #336]
    sub v14.4s, v17.4s, v16.4s
    addp v10.4s, v2.4s, v6.4s
    str q10, [x28, #624]
    str q14, [x28, #768]
    ldur d16, [x10, #171]
    ldur d30, [x11, #171]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #1
    ushr v30.2d, v16.2d, #29
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x10, #178]
    ldur d30, [x11, #178]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v29.2d, v17.2d, #2
    ushr v30.2d, v17.2d, #30
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v3.2d, v16.2d, v17.2d
    zip2 v7.2d, v16.2d, v17.2d
    str q3, [x0, #480]
    str q7, [x8, #480]
    sub v15.4s, v17.4s, v16.4s
    addp v11.4s, v3.4s, v7.4s
    str q11, [x28, #912]
    str q15, [x28, #1056]
    sub v16.4s, v1.4s, v0.4s
    sub v17.4s, v3.4s, v2.4s
    sub v18.4s, v2.4s, v0.4s
    sub v19.4s, v3.4s, v1.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x9, #48]
    str q17, [x9, #192]
    str q18, [x9, #336]
    str q19, [x9, #480]
    str q20, [x9, #624]
    sub v16.4s, v5.4s, v4.4s
    sub v17.4s, v7.4s, v6.4s
    sub v18.4s, v6.4s, v4.4s
    sub v19.4s, v7.4s, v5.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x3, #48]
    str q17, [x3, #192]
    str q18, [x3, #336]
    str q19, [x3, #480]
    str q20, [x3, #624]
    sub v21.4s, v9.4s, v8.4s
    sub v22.4s, v13.4s, v12.4s
    str q21, [x28, #1200]
    str q22, [x28, #1344]
    sub v21.4s, v11.4s, v10.4s
    sub v22.4s, v15.4s, v14.4s
    str q21, [x28, #1488]
    str q22, [x28, #1632]
    sub v21.4s, v10.4s, v8.4s
    sub v22.4s, v14.4s, v12.4s
    str q21, [x28, #1776]
    str q22, [x28, #1920]
    sub v21.4s, v11.4s, v9.4s
    sub v22.4s, v15.4s, v13.4s
    str q21, [x28, #2064]
    str q22, [x28, #2208]
    ldur d16, [x1, #56]
    ldur d30, [x2, #56]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #5
    ldur d16, [x1, #57]
    ldur d30, [x2, #57]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v30.2d, v16.2d, #25
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x1, #64]
    ldur d30, [x2, #64]
    zip1 v17.2d, v17.2d, v30.2d
    shl v29.2d, v17.2d, #2
    ushr v30.2d, v17.2d, #26
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v0.2d, v16.2d, v17.2d
    zip2 v4.2d, v16.2d, v17.2d
    str q0, [x0, #64]
    str q4, [x8, #64]
    sub v12.4s, v17.4s, v16.4s
    addp v8.4s, v0.4s, v4.4s
    str q8, [x28, #64]
    str q12, [x28, #208]
    ldur d16, [x1, #185]
    ldur d30, [x2, #185]
    zip1 v16.2d, v16.2d, v30.2d
    shl v29.2d, v16.2d, #1
    ushr v30.2d, v16.2d, #27
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x1, #192]
    ldur d30, [x2, #192]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v30.2d, v17.2d, #28
    trn1 v17.4s, v17.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v1.2d, v16.2d, v17.2d
    zip2 v5.2d, v16.2d, v17.2d
    str q1, [x0, #208]
    str q5, [x8, #208]
    sub v13.4s, v17.4s, v16.4s
    addp v9.4s, v1.4s, v5.4s
    str q9, [x28, #352]
    str q13, [x28, #496]
    ldur d16, [x10, #57]
    ldur d30, [x11, #57]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #1
    ushr v30.2d, v16.2d, #29
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x10, #64]
    ldur d30, [x11, #64]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v29.2d, v17.2d, #2
    ushr v30.2d, v17.2d, #30
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v2.2d, v16.2d, v17.2d
    zip2 v6.2d, v16.2d, v17.2d
    str q2, [x0, #352]
    str q6, [x8, #352]
    sub v14.4s, v17.4s, v16.4s
    addp v10.4s, v2.4s, v6.4s
    str q10, [x28, #640]
    str q14, [x28, #784]
    ldur d16, [x10, #185]
    ldur d30, [x11, #185]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #3
    ushr v30.2d, v16.2d, #31
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x10, #192]
    ldur d30, [x11, #192]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v29.2d, v17.2d, #4
    ushr v30.2d, v17.2d, #32
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v3.2d, v16.2d, v17.2d
    zip2 v7.2d, v16.2d, v17.2d
    str q3, [x0, #496]
    str q7, [x8, #496]
    sub v15.4s, v17.4s, v16.4s
    addp v11.4s, v3.4s, v7.4s
    str q11, [x28, #928]
    str q15, [x28, #1072]
    sub v16.4s, v1.4s, v0.4s
    sub v17.4s, v3.4s, v2.4s
    sub v18.4s, v2.4s, v0.4s
    sub v19.4s, v3.4s, v1.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x9, #64]
    str q17, [x9, #208]
    str q18, [x9, #352]
    str q19, [x9, #496]
    str q20, [x9, #640]
    sub v16.4s, v5.4s, v4.4s
    sub v17.4s, v7.4s, v6.4s
    sub v18.4s, v6.4s, v4.4s
    sub v19.4s, v7.4s, v5.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x3, #64]
    str q17, [x3, #208]
    str q18, [x3, #352]
    str q19, [x3, #496]
    str q20, [x3, #640]
    sub v21.4s, v9.4s, v8.4s
    sub v22.4s, v13.4s, v12.4s
    str q21, [x28, #1216]
    str q22, [x28, #1360]
    sub v21.4s, v11.4s, v10.4s
    sub v22.4s, v15.4s, v14.4s
    str q21, [x28, #1504]
    str q22, [x28, #1648]
    sub v21.4s, v10.4s, v8.4s
    sub v22.4s, v14.4s, v12.4s
    str q21, [x28, #1792]
    str q22, [x28, #1936]
    sub v21.4s, v11.4s, v9.4s
    sub v22.4s, v15.4s, v13.4s
    str q21, [x28, #2080]
    str q22, [x28, #2224]
    ldur d16, [x1, #71]
    ldur d30, [x2, #71]
    zip1 v16.2d, v16.2d, v30.2d
    shl v29.2d, v16.2d, #1
    ushr v30.2d, v16.2d, #27
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x1, #78]
    ldur d30, [x2, #78]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v30.2d, v17.2d, #28
    trn1 v17.4s, v17.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v0.2d, v16.2d, v17.2d
    zip2 v4.2d, v16.2d, v17.2d
    str q0, [x0, #80]
    str q4, [x8, #80]
    sub v12.4s, v17.4s, v16.4s
    addp v8.4s, v0.4s, v4.4s
    str q8, [x28, #80]
    str q12, [x28, #224]
    ldur d16, [x1, #199]
    ldur d30, [x2, #199]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #1
    ushr v30.2d, v16.2d, #29
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x1, #206]
    ldur d30, [x2, #206]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v29.2d, v17.2d, #2
    ushr v30.2d, v17.2d, #30
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v1.2d, v16.2d, v17.2d
    zip2 v5.2d, v16.2d, v17.2d
    str q1, [x0, #224]
    str q5, [x8, #224]
    sub v13.4s, v17.4s, v16.4s
    addp v9.4s, v1.4s, v5.4s
    str q9, [x28, #368]
    str q13, [x28, #512]
    ldur d16, [x10, #71]
    ldur d30, [x11, #71]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #3
    ushr v30.2d, v16.2d, #31
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x10, #78]
    ldur d30, [x11, #78]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v29.2d, v17.2d, #4
    ushr v30.2d, v17.2d, #32
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v2.2d, v16.2d, v17.2d
    zip2 v6.2d, v16.2d, v17.2d
    str q2, [x0, #368]
    str q6, [x8, #368]
    sub v14.4s, v17.4s, v16.4s
    addp v10.4s, v2.4s, v6.4s
    str q10, [x28, #656]
    str q14, [x28, #800]
    ldur d16, [x10, #199]
    ldur d30, [x11, #199]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #5
    ldur d16, [x10, #200]
    ldur d30, [x11, #200]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v30.2d, v16.2d, #25
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x10, #207]
    ldur d30, [x11, #207]
    zip1 v17.2d, v17.2d, v30.2d
    shl v29.2d, v17.2d, #2
    ushr v30.2d, v17.2d, #26
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v3.2d, v16.2d, v17.2d
    zip2 v7.2d, v16.2d, v17.2d
    str q3, [x0, #512]
    str q7, [x8, #512]
    sub v15.4s, v17.4s, v16.4s
    addp v11.4s, v3.4s, v7.4s
    str q11, [x28, #944]
    str q15, [x28, #1088]
    sub v16.4s, v1.4s, v0.4s
    sub v17.4s, v3.4s, v2.4s
    sub v18.4s, v2.4s, v0.4s
    sub v19.4s, v3.4s, v1.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x9, #80]
    str q17, [x9, #224]
    str q18, [x9, #368]
    str q19, [x9, #512]
    str q20, [x9, #656]
    sub v16.4s, v5.4s, v4.4s
    sub v17.4s, v7.4s, v6.4s
    sub v18.4s, v6.4s, v4.4s
    sub v19.4s, v7.4s, v5.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x3, #80]
    str q17, [x3, #224]
    str q18, [x3, #368]
    str q19, [x3, #512]
    str q20, [x3, #656]
    sub v21.4s, v9.4s, v8.4s
    sub v22.4s, v13.4s, v12.4s
    str q21, [x28, #1232]
    str q22, [x28, #1376]
    sub v21.4s, v11.4s, v10.4s
    sub v22.4s, v15.4s, v14.4s
    str q21, [x28, #1520]
    str q22, [x28, #1664]
    sub v21.4s, v10.4s, v8.4s
    sub v22.4s, v14.4s, v12.4s
    str q21, [x28, #1808]
    str q22, [x28, #1952]
    sub v21.4s, v11.4s, v9.4s
    sub v22.4s, v15.4s, v13.4s
    str q21, [x28, #2096]
    str q22, [x28, #2240]
    ldur d16, [x1, #85]
    ldur d30, [x2, #85]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #1
    ushr v30.2d, v16.2d, #29
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x1, #92]
    ldur d30, [x2, #92]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v29.2d, v17.2d, #2
    ushr v30.2d, v17.2d, #30
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v0.2d, v16.2d, v17.2d
    zip2 v4.2d, v16.2d, v17.2d
    str q0, [x0, #96]
    str q4, [x8, #96]
    sub v12.4s, v17.4s, v16.4s
    addp v8.4s, v0.4s, v4.4s
    str q8, [x28, #96]
    str q12, [x28, #240]
    ldur d16, [x1, #213]
    ldur d30, [x2, #213]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #3
    ushr v30.2d, v16.2d, #31
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x1, #220]
    ldur d30, [x2, #220]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v29.2d, v17.2d, #4
    ushr v30.2d, v17.2d, #32
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v1.2d, v16.2d, v17.2d
    zip2 v5.2d, v16.2d, v17.2d
    str q1, [x0, #240]
    str q5, [x8, #240]
    sub v13.4s, v17.4s, v16.4s
    addp v9.4s, v1.4s, v5.4s
    str q9, [x28, #384]
    str q13, [x28, #528]
    ldur d16, [x10, #85]
    ldur d30, [x11, #85]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #5
    ldur d16, [x10, #86]
    ldur d30, [x11, #86]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v30.2d, v16.2d, #25
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x10, #93]
    ldur d30, [x11, #93]
    zip1 v17.2d, v17.2d, v30.2d
    shl v29.2d, v17.2d, #2
    ushr v30.2d, v17.2d, #26
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v2.2d, v16.2d, v17.2d
    zip2 v6.2d, v16.2d, v17.2d
    str q2, [x0, #384]
    str q6, [x8, #384]
    sub v14.4s, v17.4s, v16.4s
    addp v10.4s, v2.4s, v6.4s
    str q10, [x28, #672]
    str q14, [x28, #816]
    ldur d16, [x10, #214]
    ldur d30, [x11, #214]
    zip1 v16.2d, v16.2d, v30.2d
    shl v29.2d, v16.2d, #1
    ushr v30.2d, v16.2d, #27
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x10, #221]
    ldur d30, [x11, #221]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v30.2d, v17.2d, #28
    trn1 v17.4s, v17.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v3.2d, v16.2d, v17.2d
    zip2 v7.2d, v16.2d, v17.2d
    str q3, [x0, #528]
    str q7, [x8, #528]
    sub v15.4s, v17.4s, v16.4s
    addp v11.4s, v3.4s, v7.4s
    str q11, [x28, #960]
    str q15, [x28, #1104]
    sub v16.4s, v1.4s, v0.4s
    sub v17.4s, v3.4s, v2.4s
    sub v18.4s, v2.4s, v0.4s
    sub v19.4s, v3.4s, v1.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x9, #96]
    str q17, [x9, #240]
    str q18, [x9, #384]
    str q19, [x9, #528]
    str q20, [x9, #672]
    sub v16.4s, v5.4s, v4.4s
    sub v17.4s, v7.4s, v6.4s
    sub v18.4s, v6.4s, v4.4s
    sub v19.4s, v7.4s, v5.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x3, #96]
    str q17, [x3, #240]
    str q18, [x3, #384]
    str q19, [x3, #528]
    str q20, [x3, #672]
    sub v21.4s, v9.4s, v8.4s
    sub v22.4s, v13.4s, v12.4s
    str q21, [x28, #1248]
    str q22, [x28, #1392]
    sub v21.4s, v11.4s, v10.4s
    sub v22.4s, v15.4s, v14.4s
    str q21, [x28, #1536]
    str q22, [x28, #1680]
    sub v21.4s, v10.4s, v8.4s
    sub v22.4s, v14.4s, v12.4s
    str q21, [x28, #1824]
    str q22, [x28, #1968]
    sub v21.4s, v11.4s, v9.4s
    sub v22.4s, v15.4s, v13.4s
    str q21, [x28, #2112]
    str q22, [x28, #2256]
    ldur d16, [x1, #99]
    ldur d30, [x2, #99]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #3
    ushr v30.2d, v16.2d, #31
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x1, #106]
    ldur d30, [x2, #106]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v29.2d, v17.2d, #4
    ushr v30.2d, v17.2d, #32
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v0.2d, v16.2d, v17.2d
    zip2 v4.2d, v16.2d, v17.2d
    str q0, [x0, #112]
    str q4, [x8, #112]
    sub v12.4s, v17.4s, v16.4s
    addp v8.4s, v0.4s, v4.4s
    str q8, [x28, #112]
    str q12, [x28, #256]
    ldur d16, [x1, #227]
    ldur d30, [x2, #227]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #5
    ldur d16, [x1, #228]
    ldur d30, [x2, #228]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v30.2d, v16.2d, #25
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x1, #235]
    ldur d30, [x2, #235]
    zip1 v17.2d, v17.2d, v30.2d
    shl v29.2d, v17.2d, #2
    ushr v30.2d, v17.2d, #26
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v1.2d, v16.2d, v17.2d
    zip2 v5.2d, v16.2d, v17.2d
    str q1, [x0, #256]
    str q5, [x8, #256]
    sub v13.4s, v17.4s, v16.4s
    addp v9.4s, v1.4s, v5.4s
    str q9, [x28, #400]
    str q13, [x28, #544]
    ldur d16, [x10, #100]
    ldur d30, [x11, #100]
    zip1 v16.2d, v16.2d, v30.2d
    shl v29.2d, v16.2d, #1
    ushr v30.2d, v16.2d, #27
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x10, #107]
    ldur d30, [x11, #107]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v30.2d, v17.2d, #28
    trn1 v17.4s, v17.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v2.2d, v16.2d, v17.2d
    zip2 v6.2d, v16.2d, v17.2d
    str q2, [x0, #400]
    str q6, [x8, #400]
    sub v14.4s, v17.4s, v16.4s
    addp v10.4s, v2.4s, v6.4s
    str q10, [x28, #688]
    str q14, [x28, #832]
    ldur d16, [x10, #228]
    ldur d30, [x11, #228]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #1
    ushr v30.2d, v16.2d, #29
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x10, #235]
    ldur d30, [x11, #235]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v29.2d, v17.2d, #2
    ushr v30.2d, v17.2d, #30
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v3.2d, v16.2d, v17.2d
    zip2 v7.2d, v16.2d, v17.2d
    str q3, [x0, #544]
    str q7, [x8, #544]
    sub v15.4s, v17.4s, v16.4s
    addp v11.4s, v3.4s, v7.4s
    str q11, [x28, #976]
    str q15, [x28, #1120]
    sub v16.4s, v1.4s, v0.4s
    sub v17.4s, v3.4s, v2.4s
    sub v18.4s, v2.4s, v0.4s
    sub v19.4s, v3.4s, v1.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x9, #112]
    str q17, [x9, #256]
    str q18, [x9, #400]
    str q19, [x9, #544]
    str q20, [x9, #688]
    sub v16.4s, v5.4s, v4.4s
    sub v17.4s, v7.4s, v6.4s
    sub v18.4s, v6.4s, v4.4s
    sub v19.4s, v7.4s, v5.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x3, #112]
    str q17, [x3, #256]
    str q18, [x3, #400]
    str q19, [x3, #544]
    str q20, [x3, #688]
    sub v21.4s, v9.4s, v8.4s
    sub v22.4s, v13.4s, v12.4s
    str q21, [x28, #1264]
    str q22, [x28, #1408]
    sub v21.4s, v11.4s, v10.4s
    sub v22.4s, v15.4s, v14.4s
    str q21, [x28, #1552]
    str q22, [x28, #1696]
    sub v21.4s, v10.4s, v8.4s
    sub v22.4s, v14.4s, v12.4s
    str q21, [x28, #1840]
    str q22, [x28, #1984]
    sub v21.4s, v11.4s, v9.4s
    sub v22.4s, v15.4s, v13.4s
    str q21, [x28, #2128]
    str q22, [x28, #2272]
    ldur d16, [x1, #113]
    ldur d30, [x2, #113]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #5
    ldur d16, [x1, #114]
    ldur d30, [x2, #114]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v30.2d, v16.2d, #25
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x1, #121]
    ldur d30, [x2, #121]
    zip1 v17.2d, v17.2d, v30.2d
    shl v29.2d, v17.2d, #2
    ushr v30.2d, v17.2d, #26
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v0.2d, v16.2d, v17.2d
    zip2 v4.2d, v16.2d, v17.2d
    str q0, [x0, #128]
    str q4, [x8, #128]
    sub v12.4s, v17.4s, v16.4s
    addp v8.4s, v0.4s, v4.4s
    str q8, [x28, #128]
    str q12, [x28, #272]
    ldur d16, [x1, #242]
    ldur d30, [x2, #242]
    zip1 v16.2d, v16.2d, v30.2d
    shl v29.2d, v16.2d, #1
    ushr v30.2d, v16.2d, #27
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x1, #249]
    ldur d30, [x2, #249]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v30.2d, v17.2d, #28
    trn1 v17.4s, v17.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v1.2d, v16.2d, v17.2d
    zip2 v5.2d, v16.2d, v17.2d
    str q1, [x0, #272]
    str q5, [x8, #272]
    sub v13.4s, v17.4s, v16.4s
    addp v9.4s, v1.4s, v5.4s
    str q9, [x28, #416]
    str q13, [x28, #560]
    ldur d16, [x10, #114]
    ldur d30, [x11, #114]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #1
    ushr v30.2d, v16.2d, #29
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x10, #121]
    ldur d30, [x11, #121]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v29.2d, v17.2d, #2
    ushr v30.2d, v17.2d, #30
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v2.2d, v16.2d, v17.2d
    zip2 v6.2d, v16.2d, v17.2d
    str q2, [x0, #416]
    str q6, [x8, #416]
    sub v14.4s, v17.4s, v16.4s
    addp v10.4s, v2.4s, v6.4s
    str q10, [x28, #704]
    str q14, [x28, #848]
    ldur d16, [x10, #242]
    ldur d30, [x11, #242]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #3
    ushr v30.2d, v16.2d, #31
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x10, #248]
    ldur d30, [x11, #248]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v29.2d, v17.2d, #12
    ushr v30.2d, v17.2d, #40
    orr v30.16b, v30.16b, v28.16b
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v3.2d, v16.2d, v17.2d
    zip2 v7.2d, v16.2d, v17.2d
    str q3, [x0, #560]
    str q7, [x8, #560]
    sub v15.4s, v17.4s, v16.4s
    addp v11.4s, v3.4s, v7.4s
    str q11, [x28, #992]
    str q15, [x28, #1136]
    sub v16.4s, v1.4s, v0.4s
    sub v17.4s, v3.4s, v2.4s
    sub v18.4s, v2.4s, v0.4s
    sub v19.4s, v3.4s, v1.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x9, #128]
    str q17, [x9, #272]
    str q18, [x9, #416]
    str q19, [x9, #560]
    str q20, [x9, #704]
    sub v16.4s, v5.4s, v4.4s
    sub v17.4s, v7.4s, v6.4s
    sub v18.4s, v6.4s, v4.4s
    sub v19.4s, v7.4s, v5.4s
    sub v20.4s, v17.4s, v16.4s
    str q16, [x3, #128]
    str q17, [x3, #272]
    str q18, [x3, #416]
    str q19, [x3, #560]
    str q20, [x3, #704]
    sub v21.4s, v9.4s, v8.4s
    sub v22.4s, v13.4s, v12.4s
    str q21, [x28, #1280]
    str q22, [x28, #1424]
    sub v21.4s, v11.4s, v10.4s
    sub v22.4s, v15.4s, v14.4s
    str q21, [x28, #1568]
    str q22, [x28, #1712]
    sub v21.4s, v10.4s, v8.4s
    sub v22.4s, v14.4s, v12.4s
    str q21, [x28, #1856]
    str q22, [x28, #2000]
    sub v21.4s, v11.4s, v9.4s
    sub v22.4s, v15.4s, v13.4s
    str q21, [x28, #2144]
    str q22, [x28, #2288]
    ret
.p2align 5
.Lwide16384_pinned8192_wk_pack_carry:
    stp x19, x20, [sp, #-48]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    add x13, x3, #1152
    add x14, x3, #576
    add x15, x3, #1872
    mov x19, x7
    mov x17, x6
    mov x7, x4
    mov x16, x5
    mov x21, x13
    mov x4, #0
    mov x9, #0
    mov x20, x14
    mov x10, #0
    mov x12, #0
    mov x13, x7
    ldp x6, x11, [x1, #0]
    ldr x5, [x2, #0]
    mov x14, x16
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    add x22, x13, #256
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    add x23, x14, #256
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    adr x24, .Lwide16384_pinned8192_wk_round_shifts
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #0, #57
    ldr q31, [x24]
    ldp x6, x12, [x1, #16]
    ldr x5, [x2, #8]
    fmov d28, x17
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    ins v28.d[1], x19
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    shl v28.2d, v28.2d, #24
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ldur d16, [x13, #0]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ldur d30, [x14, #0]
    orr x4, x4, x10, lsl #57
    str x4, [x0, #0]
    ubfx x4, x10, #7, #50
    zip1 v16.2d, v16.2d, v30.2d
    ldp x6, x11, [x1, #32]
    ldr x5, [x2, #16]
    shl v29.2d, v16.2d, #3
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ushr v30.2d, v16.2d, #25
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    trn1 v16.4s, v29.4s, v30.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    srshl v16.4s, v16.4s, v31.4s
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    ldur d17, [x13, #7]
    orr x4, x4, x10, lsl #50
    str x4, [x0, #8]
    ubfx x4, x10, #14, #43
    ldur d30, [x14, #7]
    ldp x6, x12, [x1, #48]
    ldr x5, [x2, #24]
    zip1 v17.2d, v17.2d, v30.2d
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    shl v29.2d, v17.2d, #2
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ushr v30.2d, v17.2d, #26
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    trn1 v17.4s, v29.4s, v30.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    srshl v17.4s, v17.4s, v31.4s
    orr x4, x4, x10, lsl #43
    str x4, [x0, #16]
    ubfx x4, x10, #21, #36
    zip1 v0.2d, v16.2d, v17.2d
    ldp x6, x11, [x1, #64]
    ldr x5, [x2, #32]
    zip2 v4.2d, v16.2d, v17.2d
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q0, [x3, #0]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    str q4, [x20, #0]
    sub v12.4s, v17.4s, v16.4s
    addp v8.4s, v0.4s, v4.4s
    str q8, [x28, #0]
    str q12, [x28, #144]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ldur d16, [x13, #128]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    ldur d30, [x14, #128]
    orr x4, x4, x10, lsl #36
    str x4, [x0, #24]
    ubfx x4, x10, #28, #29
    zip1 v16.2d, v16.2d, v30.2d
    ldp x6, x12, [x1, #80]
    ldr x5, [x2, #40]
    shl v29.2d, v16.2d, #1
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    ushr v30.2d, v16.2d, #27
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    trn1 v16.4s, v29.4s, v30.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    srshl v16.4s, v16.4s, v31.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ldur d17, [x13, #135]
    orr x4, x4, x10, lsl #29
    str x4, [x0, #32]
    ubfx x4, x10, #35, #22
    ldur d30, [x14, #135]
    ldp x6, x11, [x1, #96]
    ldr x5, [x2, #48]
    zip1 v17.2d, v17.2d, v30.2d
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ushr v30.2d, v17.2d, #28
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    trn1 v17.4s, v17.4s, v30.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    srshl v17.4s, v17.4s, v31.4s
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    zip1 v1.2d, v16.2d, v17.2d
    orr x4, x4, x10, lsl #22
    str x4, [x0, #40]
    zip2 v5.2d, v16.2d, v17.2d
    ubfx x4, x10, #42, #15
    ldp x6, x12, [x1, #112]
    ldr x5, [x2, #56]
    str q1, [x3, #144]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    str q5, [x20, #144]
    sub v13.4s, v17.4s, v16.4s
    addp v9.4s, v1.4s, v5.4s
    str q9, [x28, #288]
    str q13, [x28, #432]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ldur d16, [x22, #0]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ldur d30, [x23, #0]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    zip1 v16.2d, v16.2d, v30.2d
    orr x4, x4, x10, lsl #15
    str x4, [x0, #48]
    ushr v29.2d, v16.2d, #1
    ubfx x4, x10, #49, #8
    ldp x6, x11, [x1, #128]
    ldr x5, [x2, #64]
    ushr v30.2d, v16.2d, #29
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    trn1 v16.4s, v29.4s, v30.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    srshl v16.4s, v16.4s, v31.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ldur d17, [x22, #7]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    ldur d30, [x23, #7]
    orr x4, x4, x10, lsl #8
    str x4, [x0, #56]
    zip1 v17.2d, v17.2d, v30.2d
    ubfx x4, x10, #56, #1
    ldp x6, x12, [x1, #144]
    ldr x5, [x2, #72]
    ushr v29.2d, v17.2d, #2
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    ushr v30.2d, v17.2d, #30
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    trn1 v17.4s, v29.4s, v30.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    srshl v17.4s, v17.4s, v31.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    zip1 v2.2d, v16.2d, v17.2d
    bfi x4, x10, #1, #57
    ldp x6, x11, [x1, #160]
    zip2 v6.2d, v16.2d, v17.2d
    ldr x5, [x2, #80]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q2, [x3, #288]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    str q6, [x20, #288]
    sub v14.4s, v17.4s, v16.4s
    addp v10.4s, v2.4s, v6.4s
    str q10, [x28, #576]
    str q14, [x28, #720]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ldur d16, [x22, #128]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    ldur d30, [x23, #128]
    orr x4, x4, x10, lsl #58
    str x4, [x0, #64]
    zip1 v16.2d, v16.2d, v30.2d
    ubfx x4, x10, #6, #51
    ldp x6, x12, [x1, #176]
    ushr v29.2d, v16.2d, #3
    ldr x5, [x2, #88]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    ushr v30.2d, v16.2d, #31
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    trn1 v16.4s, v29.4s, v30.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    srshl v16.4s, v16.4s, v31.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ldur d17, [x22, #135]
    orr x4, x4, x10, lsl #51
    str x4, [x0, #72]
    ldur d30, [x23, #135]
    ubfx x4, x10, #13, #44
    ldp x6, x11, [x1, #192]
    zip1 v17.2d, v17.2d, v30.2d
    ldr x5, [x2, #96]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ushr v29.2d, v17.2d, #4
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ushr v30.2d, v17.2d, #32
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    trn1 v17.4s, v29.4s, v30.4s
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    srshl v17.4s, v17.4s, v31.4s
    orr x4, x4, x10, lsl #44
    str x4, [x0, #80]
    zip1 v3.2d, v16.2d, v17.2d
    ubfx x4, x10, #20, #37
    ldp x6, x12, [x1, #208]
    zip2 v7.2d, v16.2d, v17.2d
    ldr x5, [x2, #104]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    str q3, [x3, #432]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    str q7, [x20, #432]
    sub v15.4s, v17.4s, v16.4s
    addp v11.4s, v3.4s, v7.4s
    str q11, [x28, #864]
    str q15, [x28, #1008]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    sub v16.4s, v1.4s, v0.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    sub v17.4s, v3.4s, v2.4s
    orr x4, x4, x10, lsl #37
    str x4, [x0, #88]
    sub v18.4s, v2.4s, v0.4s
    ubfx x4, x10, #27, #30
    ldp x6, x11, [x1, #224]
    sub v19.4s, v3.4s, v1.4s
    ldr x5, [x2, #112]
    sub x5, x5, x6
    sub v20.4s, v17.4s, v16.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    str q16, [x21, #0]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    str q17, [x21, #144]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    str q18, [x21, #288]
    orr x4, x4, x10, lsl #30
    str x4, [x0, #96]
    str q19, [x21, #432]
    ubfx x4, x10, #34, #23
    ldp x6, x12, [x1, #240]
    str q20, [x21, #576]
    ldr x5, [x2, #120]
    sub x5, x5, x6
    sub v16.4s, v5.4s, v4.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    sub v17.4s, v7.4s, v6.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    sub v18.4s, v6.4s, v4.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    sub v19.4s, v7.4s, v5.4s
    orr x4, x4, x10, lsl #23
    str x4, [x0, #104]
    sub v20.4s, v17.4s, v16.4s
    ubfx x4, x10, #41, #16
    ldp x6, x11, [x1, #256]
    str q16, [x15, #0]
    ldr x5, [x2, #128]
    sub x5, x5, x6
    str q17, [x15, #144]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    str q18, [x15, #288]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    str q19, [x15, #432]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    str q20, [x15, #576]
    sub v21.4s, v9.4s, v8.4s
    sub v22.4s, v13.4s, v12.4s
    str q21, [x28, #1152]
    str q22, [x28, #1296]
    sub v21.4s, v11.4s, v10.4s
    sub v22.4s, v15.4s, v14.4s
    str q21, [x28, #1440]
    str q22, [x28, #1584]
    sub v21.4s, v10.4s, v8.4s
    sub v22.4s, v14.4s, v12.4s
    str q21, [x28, #1728]
    str q22, [x28, #1872]
    sub v21.4s, v11.4s, v9.4s
    sub v22.4s, v15.4s, v13.4s
    str q21, [x28, #2016]
    str q22, [x28, #2160]
    orr x4, x4, x10, lsl #16
    str x4, [x0, #112]
    ldur d16, [x13, #14]
    ubfx x4, x10, #48, #9
    ldp x6, x12, [x1, #272]
    ldur d30, [x14, #14]
    ldr x5, [x2, #136]
    sub x5, x5, x6
    zip1 v16.2d, v16.2d, v30.2d
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    shl v29.2d, v16.2d, #1
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ushr v30.2d, v16.2d, #27
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    trn1 v16.4s, v29.4s, v30.4s
    orr x4, x4, x10, lsl #9
    str x4, [x0, #120]
    srshl v16.4s, v16.4s, v31.4s
    ubfx x4, x10, #55, #2
    ldp x6, x11, [x1, #288]
    ldur d17, [x13, #21]
    ldr x5, [x2, #144]
    sub x5, x5, x6
    ldur d30, [x14, #21]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    zip1 v17.2d, v17.2d, v30.2d
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ushr v30.2d, v17.2d, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    trn1 v17.4s, v17.4s, v30.4s
    bfi x4, x10, #2, #57
    ldp x6, x12, [x1, #304]
    srshl v17.4s, v17.4s, v31.4s
    ldr x5, [x2, #152]
    sub x5, x5, x6
    zip1 v0.2d, v16.2d, v17.2d
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    zip2 v4.2d, v16.2d, v17.2d
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    str q0, [x3, #16]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    str q4, [x20, #16]
    sub v12.4s, v17.4s, v16.4s
    addp v8.4s, v0.4s, v4.4s
    str q8, [x28, #16]
    str q12, [x28, #160]
    orr x4, x4, x10, lsl #59
    str x4, [x0, #128]
    ldur d16, [x13, #142]
    ubfx x4, x10, #5, #52
    ldp x6, x11, [x1, #320]
    ldur d30, [x14, #142]
    ldr x5, [x2, #160]
    sub x5, x5, x6
    zip1 v16.2d, v16.2d, v30.2d
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ushr v29.2d, v16.2d, #1
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ushr v30.2d, v16.2d, #29
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    trn1 v16.4s, v29.4s, v30.4s
    orr x4, x4, x10, lsl #52
    str x4, [x0, #136]
    srshl v16.4s, v16.4s, v31.4s
    ubfx x4, x10, #12, #45
    ldp x6, x12, [x1, #336]
    ldur d17, [x13, #149]
    ldr x5, [x2, #168]
    sub x5, x5, x6
    ldur d30, [x14, #149]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    zip1 v17.2d, v17.2d, v30.2d
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ushr v29.2d, v17.2d, #2
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ushr v30.2d, v17.2d, #30
    orr x4, x4, x10, lsl #45
    str x4, [x0, #144]
    trn1 v17.4s, v29.4s, v30.4s
    ubfx x4, x10, #19, #38
    ldp x6, x11, [x1, #352]
    srshl v17.4s, v17.4s, v31.4s
    ldr x5, [x2, #176]
    sub x5, x5, x6
    zip1 v1.2d, v16.2d, v17.2d
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    zip2 v5.2d, v16.2d, v17.2d
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q1, [x3, #160]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    str q5, [x20, #160]
    sub v13.4s, v17.4s, v16.4s
    addp v9.4s, v1.4s, v5.4s
    str q9, [x28, #304]
    str q13, [x28, #448]
    orr x4, x4, x10, lsl #38
    str x4, [x0, #152]
    ldur d16, [x22, #14]
    ubfx x4, x10, #26, #31
    ldp x6, x12, [x1, #368]
    ldur d30, [x23, #14]
    ldr x5, [x2, #184]
    sub x5, x5, x6
    zip1 v16.2d, v16.2d, v30.2d
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ushr v29.2d, v16.2d, #3
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ushr v30.2d, v16.2d, #31
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    trn1 v16.4s, v29.4s, v30.4s
    orr x4, x4, x10, lsl #31
    str x4, [x0, #160]
    srshl v16.4s, v16.4s, v31.4s
    ubfx x4, x10, #33, #24
    ldp x6, x11, [x1, #384]
    ldur d17, [x22, #21]
    ldr x5, [x2, #192]
    sub x5, x5, x6
    ldur d30, [x23, #21]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    zip1 v17.2d, v17.2d, v30.2d
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ushr v29.2d, v17.2d, #4
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    ushr v30.2d, v17.2d, #32
    orr x4, x4, x10, lsl #24
    str x4, [x0, #168]
    trn1 v17.4s, v29.4s, v30.4s
    ubfx x4, x10, #40, #17
    ldp x6, x12, [x1, #400]
    srshl v17.4s, v17.4s, v31.4s
    ldr x5, [x2, #200]
    sub x5, x5, x6
    zip1 v2.2d, v16.2d, v17.2d
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    zip2 v6.2d, v16.2d, v17.2d
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q2, [x3, #304]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    str q6, [x20, #304]
    sub v14.4s, v17.4s, v16.4s
    addp v10.4s, v2.4s, v6.4s
    str q10, [x28, #592]
    str q14, [x28, #736]
    orr x4, x4, x10, lsl #17
    str x4, [x0, #176]
    ldur d16, [x22, #142]
    ubfx x4, x10, #47, #10
    ldp x6, x11, [x1, #416]
    ldur d30, [x23, #142]
    ldr x5, [x2, #208]
    sub x5, x5, x6
    zip1 v16.2d, v16.2d, v30.2d
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ushr v29.2d, v16.2d, #5
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d16, [x22, #143]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    ldur d30, [x23, #143]
    orr x4, x4, x10, lsl #10
    str x4, [x0, #184]
    zip1 v16.2d, v16.2d, v30.2d
    ubfx x4, x10, #54, #3
    ldp x6, x12, [x1, #432]
    ushr v30.2d, v16.2d, #25
    ldr x5, [x2, #216]
    sub x5, x5, x6
    trn1 v16.4s, v29.4s, v30.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    srshl v16.4s, v16.4s, v31.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d17, [x22, #150]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    ldur d30, [x23, #150]
    add x10, x6, x10, asr #57
    bfi x4, x10, #3, #57
    ldp x6, x11, [x1, #448]
    zip1 v17.2d, v17.2d, v30.2d
    ldr x5, [x2, #224]
    sub x5, x5, x6
    shl v29.2d, v17.2d, #2
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ushr v30.2d, v17.2d, #26
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    trn1 v17.4s, v29.4s, v30.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    srshl v17.4s, v17.4s, v31.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #60
    zip1 v3.2d, v16.2d, v17.2d
    str x4, [x0, #192]
    ubfx x4, x10, #4, #53
    ldp x6, x12, [x1, #464]
    zip2 v7.2d, v16.2d, v17.2d
    ldr x5, [x2, #232]
    sub x5, x5, x6
    str q3, [x3, #448]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    str q7, [x20, #448]
    sub v15.4s, v17.4s, v16.4s
    addp v11.4s, v3.4s, v7.4s
    str q11, [x28, #880]
    str q15, [x28, #1024]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v16.4s, v1.4s, v0.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    sub v17.4s, v3.4s, v2.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #53
    sub v18.4s, v2.4s, v0.4s
    str x4, [x0, #200]
    ubfx x4, x10, #11, #46
    ldp x6, x11, [x1, #480]
    sub v19.4s, v3.4s, v1.4s
    ldr x5, [x2, #240]
    sub x5, x5, x6
    sub v20.4s, v17.4s, v16.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q16, [x21, #16]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q17, [x21, #160]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    str q18, [x21, #304]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #46
    str q19, [x21, #448]
    str x4, [x0, #208]
    ubfx x4, x10, #18, #39
    ldp x6, x12, [x1, #496]
    str q20, [x21, #592]
    ldr x5, [x2, #248]
    sub x5, x5, x6
    sub v16.4s, v5.4s, v4.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v17.4s, v7.4s, v6.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v18.4s, v6.4s, v4.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    sub v19.4s, v7.4s, v5.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #39
    sub v20.4s, v17.4s, v16.4s
    str x4, [x0, #216]
    ubfx x4, x10, #25, #32
    add x1, x1, #512
    str q16, [x15, #16]
    ldp x6, x11, [x1, #0]
    ldr x5, [x2, #256]
    str q17, [x15, #160]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q18, [x15, #304]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    str q19, [x15, #448]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    str q20, [x15, #592]
    sub v21.4s, v9.4s, v8.4s
    sub v22.4s, v13.4s, v12.4s
    str q21, [x28, #1168]
    str q22, [x28, #1312]
    sub v21.4s, v11.4s, v10.4s
    sub v22.4s, v15.4s, v14.4s
    str q21, [x28, #1456]
    str q22, [x28, #1600]
    sub v21.4s, v10.4s, v8.4s
    sub v22.4s, v14.4s, v12.4s
    str q21, [x28, #1744]
    str q22, [x28, #1888]
    sub v21.4s, v11.4s, v9.4s
    sub v22.4s, v15.4s, v13.4s
    str q21, [x28, #2032]
    str q22, [x28, #2176]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    ldur d16, [x13, #28]
    orr x4, x4, x10, lsl #32
    str x4, [x0, #224]
    ubfx x4, x10, #32, #25
    ldur d30, [x14, #28]
    ldp x6, x12, [x1, #16]
    ldr x5, [x2, #264]
    zip1 v16.2d, v16.2d, v30.2d
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    ushr v29.2d, v16.2d, #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ushr v30.2d, v16.2d, #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    trn1 v16.4s, v29.4s, v30.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    srshl v16.4s, v16.4s, v31.4s
    orr x4, x4, x10, lsl #25
    str x4, [x0, #232]
    ubfx x4, x10, #39, #18
    ldur d17, [x13, #35]
    ldp x6, x11, [x1, #32]
    ldr x5, [x2, #272]
    ldur d30, [x14, #35]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    zip1 v17.2d, v17.2d, v30.2d
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ushr v29.2d, v17.2d, #2
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ushr v30.2d, v17.2d, #30
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    trn1 v17.4s, v29.4s, v30.4s
    orr x4, x4, x10, lsl #18
    str x4, [x0, #240]
    srshl v17.4s, v17.4s, v31.4s
    ubfx x4, x10, #46, #11
    ldp x6, x12, [x1, #48]
    ldr x5, [x2, #280]
    zip1 v0.2d, v16.2d, v17.2d
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    zip2 v4.2d, v16.2d, v17.2d
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    str q0, [x3, #32]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    str q4, [x20, #32]
    sub v12.4s, v17.4s, v16.4s
    addp v8.4s, v0.4s, v4.4s
    str q8, [x28, #32]
    str q12, [x28, #176]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ldur d16, [x13, #156]
    orr x4, x4, x10, lsl #11
    str x4, [x0, #248]
    ldur d30, [x14, #156]
    ubfx x4, x10, #53, #4
    ldp x6, x11, [x1, #64]
    ldr x5, [x2, #288]
    zip1 v16.2d, v16.2d, v30.2d
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ushr v29.2d, v16.2d, #3
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ushr v30.2d, v16.2d, #31
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    trn1 v16.4s, v29.4s, v30.4s
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    srshl v16.4s, v16.4s, v31.4s
    bfi x4, x10, #4, #57
    ldp x6, x12, [x1, #80]
    ldur d17, [x13, #163]
    ldr x5, [x2, #296]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    ldur d30, [x14, #163]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    zip1 v17.2d, v17.2d, v30.2d
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ushr v29.2d, v17.2d, #4
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ushr v30.2d, v17.2d, #32
    orr x4, x4, x10, lsl #61
    str x4, [x0, #256]
    trn1 v17.4s, v29.4s, v30.4s
    ubfx x4, x10, #3, #54
    ldp x6, x11, [x1, #96]
    srshl v17.4s, v17.4s, v31.4s
    ldr x5, [x2, #304]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    zip1 v1.2d, v16.2d, v17.2d
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    zip2 v5.2d, v16.2d, v17.2d
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    str q1, [x3, #176]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    str q5, [x20, #176]
    sub v13.4s, v17.4s, v16.4s
    addp v9.4s, v1.4s, v5.4s
    str q9, [x28, #320]
    str q13, [x28, #464]
    orr x4, x4, x10, lsl #54
    str x4, [x0, #264]
    ldur d16, [x22, #28]
    ubfx x4, x10, #10, #47
    ldp x6, x12, [x1, #112]
    ldur d30, [x23, #28]
    ldr x5, [x2, #312]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    zip1 v16.2d, v16.2d, v30.2d
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ushr v29.2d, v16.2d, #5
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ldur d16, [x22, #29]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ldur d30, [x23, #29]
    orr x4, x4, x10, lsl #47
    str x4, [x0, #272]
    zip1 v16.2d, v16.2d, v30.2d
    ubfx x4, x10, #17, #40
    ldp x6, x11, [x1, #128]
    ushr v30.2d, v16.2d, #25
    ldr x5, [x2, #320]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    trn1 v16.4s, v29.4s, v30.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    srshl v16.4s, v16.4s, v31.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ldur d17, [x22, #36]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    ldur d30, [x23, #36]
    orr x4, x4, x10, lsl #40
    str x4, [x0, #280]
    zip1 v17.2d, v17.2d, v30.2d
    ubfx x4, x10, #24, #33
    ldp x6, x12, [x1, #144]
    shl v29.2d, v17.2d, #2
    ldr x5, [x2, #328]
    sub x5, x5, x6
    ushr v30.2d, v17.2d, #26
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    trn1 v17.4s, v29.4s, v30.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    srshl v17.4s, v17.4s, v31.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    zip1 v2.2d, v16.2d, v17.2d
    orr x4, x4, x10, lsl #33
    str x4, [x0, #288]
    zip2 v6.2d, v16.2d, v17.2d
    ubfx x4, x10, #31, #26
    ldp x6, x11, [x1, #160]
    str q2, [x3, #320]
    ldr x5, [x2, #336]
    sub x5, x5, x6
    str q6, [x20, #320]
    sub v14.4s, v17.4s, v16.4s
    addp v10.4s, v2.4s, v6.4s
    str q10, [x28, #608]
    str q14, [x28, #752]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ldur d16, [x22, #157]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ldur d30, [x23, #157]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    zip1 v16.2d, v16.2d, v30.2d
    orr x4, x4, x10, lsl #26
    str x4, [x0, #296]
    shl v29.2d, v16.2d, #1
    ubfx x4, x10, #38, #19
    ldp x6, x12, [x1, #176]
    ushr v30.2d, v16.2d, #27
    ldr x5, [x2, #344]
    sub x5, x5, x6
    trn1 v16.4s, v29.4s, v30.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    srshl v16.4s, v16.4s, v31.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ldur d17, [x22, #164]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ldur d30, [x23, #164]
    orr x4, x4, x10, lsl #19
    str x4, [x0, #304]
    zip1 v17.2d, v17.2d, v30.2d
    ubfx x4, x10, #45, #12
    ldp x6, x11, [x1, #192]
    ushr v30.2d, v17.2d, #28
    ldr x5, [x2, #352]
    sub x5, x5, x6
    trn1 v17.4s, v17.4s, v30.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    srshl v17.4s, v17.4s, v31.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    zip1 v3.2d, v16.2d, v17.2d
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    zip2 v7.2d, v16.2d, v17.2d
    orr x4, x4, x10, lsl #12
    str x4, [x0, #312]
    str q3, [x3, #464]
    ubfx x4, x10, #52, #5
    ldp x6, x12, [x1, #208]
    str q7, [x20, #464]
    sub v15.4s, v17.4s, v16.4s
    addp v11.4s, v3.4s, v7.4s
    str q11, [x28, #896]
    str q15, [x28, #1040]
    ldr x5, [x2, #360]
    sub x5, x5, x6
    sub v16.4s, v1.4s, v0.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    sub v17.4s, v3.4s, v2.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    sub v18.4s, v2.4s, v0.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    sub v19.4s, v3.4s, v1.4s
    bfi x4, x10, #5, #57
    ldp x6, x11, [x1, #224]
    sub v20.4s, v17.4s, v16.4s
    ldr x5, [x2, #368]
    sub x5, x5, x6
    str q16, [x21, #32]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q17, [x21, #176]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    str q18, [x21, #320]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    str q19, [x21, #464]
    orr x4, x4, x10, lsl #62
    str x4, [x0, #320]
    str q20, [x21, #608]
    ubfx x4, x10, #2, #55
    ldp x6, x12, [x1, #240]
    sub v16.4s, v5.4s, v4.4s
    ldr x5, [x2, #376]
    sub x5, x5, x6
    sub v17.4s, v7.4s, v6.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v18.4s, v6.4s, v4.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    sub v19.4s, v7.4s, v5.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    sub v20.4s, v17.4s, v16.4s
    orr x4, x4, x10, lsl #55
    str x4, [x0, #328]
    str q16, [x15, #32]
    ubfx x4, x10, #9, #48
    ldp x6, x11, [x1, #256]
    str q17, [x15, #176]
    ldr x5, [x2, #384]
    sub x5, x5, x6
    str q18, [x15, #320]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q19, [x15, #464]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q20, [x15, #608]
    sub v21.4s, v9.4s, v8.4s
    sub v22.4s, v13.4s, v12.4s
    str q21, [x28, #1184]
    str q22, [x28, #1328]
    sub v21.4s, v11.4s, v10.4s
    sub v22.4s, v15.4s, v14.4s
    str q21, [x28, #1472]
    str q22, [x28, #1616]
    sub v21.4s, v10.4s, v8.4s
    sub v22.4s, v14.4s, v12.4s
    str q21, [x28, #1760]
    str q22, [x28, #1904]
    sub v21.4s, v11.4s, v9.4s
    sub v22.4s, v15.4s, v13.4s
    str q21, [x28, #2048]
    str q22, [x28, #2192]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    ldur d16, [x13, #42]
    orr x4, x4, x10, lsl #48
    str x4, [x0, #336]
    ldur d30, [x14, #42]
    ubfx x4, x10, #16, #41
    ldp x6, x12, [x1, #272]
    zip1 v16.2d, v16.2d, v30.2d
    ldr x5, [x2, #392]
    sub x5, x5, x6
    ushr v29.2d, v16.2d, #3
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ushr v30.2d, v16.2d, #31
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    trn1 v16.4s, v29.4s, v30.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    srshl v16.4s, v16.4s, v31.4s
    orr x4, x4, x10, lsl #41
    str x4, [x0, #344]
    ldur d17, [x13, #49]
    ubfx x4, x10, #23, #34
    ldp x6, x11, [x1, #288]
    ldur d30, [x14, #49]
    ldr x5, [x2, #400]
    sub x5, x5, x6
    zip1 v17.2d, v17.2d, v30.2d
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ushr v29.2d, v17.2d, #4
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ushr v30.2d, v17.2d, #32
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    trn1 v17.4s, v29.4s, v30.4s
    orr x4, x4, x10, lsl #34
    str x4, [x0, #352]
    srshl v17.4s, v17.4s, v31.4s
    ubfx x4, x10, #30, #27
    ldp x6, x12, [x1, #304]
    zip1 v0.2d, v16.2d, v17.2d
    ldr x5, [x2, #408]
    sub x5, x5, x6
    zip2 v4.2d, v16.2d, v17.2d
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    str q0, [x3, #48]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q4, [x20, #48]
    sub v12.4s, v17.4s, v16.4s
    addp v8.4s, v0.4s, v4.4s
    str q8, [x28, #48]
    str q12, [x28, #192]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ldur d16, [x13, #170]
    orr x4, x4, x10, lsl #27
    str x4, [x0, #360]
    ldur d30, [x14, #170]
    ubfx x4, x10, #37, #20
    ldp x6, x11, [x1, #320]
    zip1 v16.2d, v16.2d, v30.2d
    ldr x5, [x2, #416]
    sub x5, x5, x6
    ushr v29.2d, v16.2d, #5
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ldur d16, [x13, #171]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d30, [x14, #171]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    zip1 v16.2d, v16.2d, v30.2d
    orr x4, x4, x10, lsl #20
    str x4, [x0, #368]
    ushr v30.2d, v16.2d, #25
    ubfx x4, x10, #44, #13
    ldp x6, x12, [x1, #336]
    trn1 v16.4s, v29.4s, v30.4s
    ldr x5, [x2, #424]
    sub x5, x5, x6
    srshl v16.4s, v16.4s, v31.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ldur d17, [x13, #178]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d30, [x14, #178]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    zip1 v17.2d, v17.2d, v30.2d
    orr x4, x4, x10, lsl #13
    str x4, [x0, #376]
    shl v29.2d, v17.2d, #2
    ubfx x4, x10, #51, #6
    ldp x6, x11, [x1, #352]
    ushr v30.2d, v17.2d, #26
    ldr x5, [x2, #432]
    sub x5, x5, x6
    trn1 v17.4s, v29.4s, v30.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    srshl v17.4s, v17.4s, v31.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    zip1 v1.2d, v16.2d, v17.2d
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    zip2 v5.2d, v16.2d, v17.2d
    add x10, x6, x10, asr #57
    bfi x4, x10, #6, #57
    ldp x6, x12, [x1, #368]
    str q1, [x3, #192]
    ldr x5, [x2, #440]
    sub x5, x5, x6
    str q5, [x20, #192]
    sub v13.4s, v17.4s, v16.4s
    addp v9.4s, v1.4s, v5.4s
    str q9, [x28, #336]
    str q13, [x28, #480]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ldur d16, [x22, #43]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d30, [x23, #43]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    zip1 v16.2d, v16.2d, v30.2d
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #63
    shl v29.2d, v16.2d, #1
    str x4, [x0, #384]
    ubfx x4, x10, #1, #56
    ldp x6, x11, [x1, #384]
    ushr v30.2d, v16.2d, #27
    ldr x5, [x2, #448]
    sub x5, x5, x6
    trn1 v16.4s, v29.4s, v30.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    srshl v16.4s, v16.4s, v31.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d17, [x22, #50]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    ldur d30, [x23, #50]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #56
    zip1 v17.2d, v17.2d, v30.2d
    str x4, [x0, #392]
    ubfx x4, x10, #8, #49
    ldp x6, x12, [x1, #400]
    ushr v30.2d, v17.2d, #28
    ldr x5, [x2, #456]
    sub x5, x5, x6
    trn1 v17.4s, v17.4s, v30.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    srshl v17.4s, v17.4s, v31.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    zip1 v2.2d, v16.2d, v17.2d
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    zip2 v6.2d, v16.2d, v17.2d
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #49
    str q2, [x3, #336]
    str x4, [x0, #400]
    ubfx x4, x10, #15, #42
    ldp x6, x11, [x1, #416]
    str q6, [x20, #336]
    sub v14.4s, v17.4s, v16.4s
    addp v10.4s, v2.4s, v6.4s
    str q10, [x28, #624]
    str q14, [x28, #768]
    ldr x5, [x2, #464]
    sub x5, x5, x6
    ldur d16, [x22, #171]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ldur d30, [x23, #171]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    zip1 v16.2d, v16.2d, v30.2d
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    ushr v29.2d, v16.2d, #1
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #42
    ushr v30.2d, v16.2d, #29
    str x4, [x0, #408]
    ubfx x4, x10, #22, #35
    ldp x6, x12, [x1, #432]
    trn1 v16.4s, v29.4s, v30.4s
    ldr x5, [x2, #472]
    sub x5, x5, x6
    srshl v16.4s, v16.4s, v31.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ldur d17, [x22, #178]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d30, [x23, #178]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    zip1 v17.2d, v17.2d, v30.2d
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #35
    ushr v29.2d, v17.2d, #2
    str x4, [x0, #416]
    ubfx x4, x10, #29, #28
    ldp x6, x11, [x1, #448]
    ushr v30.2d, v17.2d, #30
    ldr x5, [x2, #480]
    sub x5, x5, x6
    trn1 v17.4s, v29.4s, v30.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    srshl v17.4s, v17.4s, v31.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    zip1 v3.2d, v16.2d, v17.2d
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    zip2 v7.2d, v16.2d, v17.2d
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #28
    str q3, [x3, #480]
    str x4, [x0, #424]
    ubfx x4, x10, #36, #21
    ldp x6, x12, [x1, #464]
    str q7, [x20, #480]
    sub v15.4s, v17.4s, v16.4s
    addp v11.4s, v3.4s, v7.4s
    str q11, [x28, #912]
    str q15, [x28, #1056]
    ldr x5, [x2, #488]
    sub x5, x5, x6
    sub v16.4s, v1.4s, v0.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v17.4s, v3.4s, v2.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v18.4s, v2.4s, v0.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    sub v19.4s, v3.4s, v1.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #21
    sub v20.4s, v17.4s, v16.4s
    str x4, [x0, #432]
    ubfx x4, x10, #43, #14
    str q16, [x21, #48]
    ldp x6, x11, [x1, #480]
    ldr x5, [x2, #496]
    sub x5, x5, x6
    str q17, [x21, #192]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q18, [x21, #336]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q19, [x21, #480]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    str q20, [x21, #624]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #14
    sub v16.4s, v5.4s, v4.4s
    str x4, [x0, #440]
    ubfx x4, x10, #50, #7
    sub v17.4s, v7.4s, v6.4s
    ldp x6, x12, [x1, #496]
    ldr x5, [x2, #504]
    sub x5, x5, x6
    sub v18.4s, v6.4s, v4.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v19.4s, v7.4s, v5.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v20.4s, v17.4s, v16.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    str q16, [x15, #48]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #7
    str q17, [x15, #192]
    str x4, [x0, #448]
    mov x4, #0
    str q18, [x15, #336]
    add x1, x1, #512
    ldp x6, x11, [x1, #0]
    ldr x5, [x2, #512]
    str q19, [x15, #480]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q20, [x15, #624]
    sub v21.4s, v9.4s, v8.4s
    sub v22.4s, v13.4s, v12.4s
    str q21, [x28, #1200]
    str q22, [x28, #1344]
    sub v21.4s, v11.4s, v10.4s
    sub v22.4s, v15.4s, v14.4s
    str q21, [x28, #1488]
    str q22, [x28, #1632]
    sub v21.4s, v10.4s, v8.4s
    sub v22.4s, v14.4s, v12.4s
    str q21, [x28, #1776]
    str q22, [x28, #1920]
    sub v21.4s, v11.4s, v9.4s
    sub v22.4s, v15.4s, v13.4s
    str q21, [x28, #2064]
    str q22, [x28, #2208]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ldur d16, [x13, #56]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ldur d30, [x14, #56]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    zip1 v16.2d, v16.2d, v30.2d
    bfi x4, x10, #0, #57
    ldp x6, x12, [x1, #16]
    ushr v29.2d, v16.2d, #5
    ldr x5, [x2, #520]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    ldur d16, [x13, #57]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ldur d30, [x14, #57]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    zip1 v16.2d, v16.2d, v30.2d
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ushr v30.2d, v16.2d, #25
    orr x4, x4, x10, lsl #57
    str x4, [x0, #456]
    trn1 v16.4s, v29.4s, v30.4s
    ubfx x4, x10, #7, #50
    ldp x6, x11, [x1, #32]
    srshl v16.4s, v16.4s, v31.4s
    ldr x5, [x2, #528]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ldur d17, [x13, #64]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ldur d30, [x14, #64]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    zip1 v17.2d, v17.2d, v30.2d
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    shl v29.2d, v17.2d, #2
    orr x4, x4, x10, lsl #50
    str x4, [x0, #464]
    ushr v30.2d, v17.2d, #26
    ubfx x4, x10, #14, #43
    ldp x6, x12, [x1, #48]
    trn1 v17.4s, v29.4s, v30.4s
    ldr x5, [x2, #536]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    srshl v17.4s, v17.4s, v31.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    zip1 v0.2d, v16.2d, v17.2d
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    zip2 v4.2d, v16.2d, v17.2d
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    str q0, [x3, #64]
    orr x4, x4, x10, lsl #43
    str x4, [x0, #472]
    str q4, [x20, #64]
    sub v12.4s, v17.4s, v16.4s
    addp v8.4s, v0.4s, v4.4s
    str q8, [x28, #64]
    str q12, [x28, #208]
    ubfx x4, x10, #21, #36
    ldp x6, x11, [x1, #64]
    ldur d16, [x13, #185]
    ldr x5, [x2, #544]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ldur d30, [x14, #185]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    zip1 v16.2d, v16.2d, v30.2d
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    shl v29.2d, v16.2d, #1
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    ushr v30.2d, v16.2d, #27
    orr x4, x4, x10, lsl #36
    str x4, [x0, #480]
    trn1 v16.4s, v29.4s, v30.4s
    ubfx x4, x10, #28, #29
    ldp x6, x12, [x1, #80]
    srshl v16.4s, v16.4s, v31.4s
    ldr x5, [x2, #552]
    sub x5, x5, x6
    ldur d17, [x13, #192]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ldur d30, [x14, #192]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    zip1 v17.2d, v17.2d, v30.2d
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ushr v30.2d, v17.2d, #28
    orr x4, x4, x10, lsl #29
    str x4, [x0, #488]
    trn1 v17.4s, v17.4s, v30.4s
    ubfx x4, x10, #35, #22
    ldp x6, x11, [x1, #96]
    srshl v17.4s, v17.4s, v31.4s
    ldr x5, [x2, #560]
    sub x5, x5, x6
    zip1 v1.2d, v16.2d, v17.2d
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    zip2 v5.2d, v16.2d, v17.2d
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    str q1, [x3, #208]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    str q5, [x20, #208]
    sub v13.4s, v17.4s, v16.4s
    addp v9.4s, v1.4s, v5.4s
    str q9, [x28, #352]
    str q13, [x28, #496]
    orr x4, x4, x10, lsl #22
    str x4, [x0, #496]
    ldur d16, [x22, #57]
    ubfx x4, x10, #42, #15
    ldp x6, x12, [x1, #112]
    ldur d30, [x23, #57]
    ldr x5, [x2, #568]
    sub x5, x5, x6
    zip1 v16.2d, v16.2d, v30.2d
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ushr v29.2d, v16.2d, #1
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ushr v30.2d, v16.2d, #29
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    trn1 v16.4s, v29.4s, v30.4s
    orr x4, x4, x10, lsl #15
    str x4, [x0, #504]
    srshl v16.4s, v16.4s, v31.4s
    ubfx x4, x10, #49, #8
    ldp x6, x11, [x1, #128]
    ldur d17, [x22, #64]
    ldr x5, [x2, #576]
    sub x5, x5, x6
    ldur d30, [x23, #64]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    zip1 v17.2d, v17.2d, v30.2d
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ushr v29.2d, v17.2d, #2
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    ushr v30.2d, v17.2d, #30
    orr x4, x4, x10, lsl #8
    str x4, [x0, #512]
    trn1 v17.4s, v29.4s, v30.4s
    ubfx x4, x10, #56, #1
    ldp x6, x12, [x1, #144]
    srshl v17.4s, v17.4s, v31.4s
    ldr x5, [x2, #584]
    sub x5, x5, x6
    zip1 v2.2d, v16.2d, v17.2d
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    zip2 v6.2d, v16.2d, v17.2d
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    str q2, [x3, #352]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    str q6, [x20, #352]
    sub v14.4s, v17.4s, v16.4s
    addp v10.4s, v2.4s, v6.4s
    str q10, [x28, #640]
    str q14, [x28, #784]
    bfi x4, x10, #1, #57
    ldp x6, x11, [x1, #160]
    ldur d16, [x22, #185]
    ldr x5, [x2, #592]
    sub x5, x5, x6
    ldur d30, [x23, #185]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    zip1 v16.2d, v16.2d, v30.2d
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ushr v29.2d, v16.2d, #3
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    ushr v30.2d, v16.2d, #31
    orr x4, x4, x10, lsl #58
    str x4, [x0, #520]
    trn1 v16.4s, v29.4s, v30.4s
    ubfx x4, x10, #6, #51
    ldp x6, x12, [x1, #176]
    srshl v16.4s, v16.4s, v31.4s
    ldr x5, [x2, #600]
    sub x5, x5, x6
    ldur d17, [x22, #192]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ldur d30, [x23, #192]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    zip1 v17.2d, v17.2d, v30.2d
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ushr v29.2d, v17.2d, #4
    orr x4, x4, x10, lsl #51
    str x4, [x0, #528]
    ushr v30.2d, v17.2d, #32
    ubfx x4, x10, #13, #44
    ldp x6, x11, [x1, #192]
    trn1 v17.4s, v29.4s, v30.4s
    ldr x5, [x2, #608]
    sub x5, x5, x6
    srshl v17.4s, v17.4s, v31.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    zip1 v3.2d, v16.2d, v17.2d
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    zip2 v7.2d, v16.2d, v17.2d
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    str q3, [x3, #496]
    orr x4, x4, x10, lsl #44
    str x4, [x0, #536]
    str q7, [x20, #496]
    sub v15.4s, v17.4s, v16.4s
    addp v11.4s, v3.4s, v7.4s
    str q11, [x28, #928]
    str q15, [x28, #1072]
    ubfx x4, x10, #20, #37
    ldp x6, x12, [x1, #208]
    sub v16.4s, v1.4s, v0.4s
    ldr x5, [x2, #616]
    sub x5, x5, x6
    sub v17.4s, v3.4s, v2.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v18.4s, v2.4s, v0.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v19.4s, v3.4s, v1.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    sub v20.4s, v17.4s, v16.4s
    orr x4, x4, x10, lsl #37
    str x4, [x0, #544]
    str q16, [x21, #64]
    ubfx x4, x10, #27, #30
    ldp x6, x11, [x1, #224]
    str q17, [x21, #208]
    ldr x5, [x2, #624]
    sub x5, x5, x6
    str q18, [x21, #352]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q19, [x21, #496]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q20, [x21, #640]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    sub v16.4s, v5.4s, v4.4s
    orr x4, x4, x10, lsl #30
    str x4, [x0, #552]
    sub v17.4s, v7.4s, v6.4s
    ubfx x4, x10, #34, #23
    ldp x6, x12, [x1, #240]
    sub v18.4s, v6.4s, v4.4s
    ldr x5, [x2, #632]
    sub x5, x5, x6
    sub v19.4s, v7.4s, v5.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v20.4s, v17.4s, v16.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q16, [x15, #64]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    str q17, [x15, #208]
    orr x4, x4, x10, lsl #23
    str x4, [x0, #560]
    str q18, [x15, #352]
    ubfx x4, x10, #41, #16
    ldp x6, x11, [x1, #256]
    str q19, [x15, #496]
    ldr x5, [x2, #640]
    sub x5, x5, x6
    str q20, [x15, #640]
    sub v21.4s, v9.4s, v8.4s
    sub v22.4s, v13.4s, v12.4s
    str q21, [x28, #1216]
    str q22, [x28, #1360]
    sub v21.4s, v11.4s, v10.4s
    sub v22.4s, v15.4s, v14.4s
    str q21, [x28, #1504]
    str q22, [x28, #1648]
    sub v21.4s, v10.4s, v8.4s
    sub v22.4s, v14.4s, v12.4s
    str q21, [x28, #1792]
    str q22, [x28, #1936]
    sub v21.4s, v11.4s, v9.4s
    sub v22.4s, v15.4s, v13.4s
    str q21, [x28, #2080]
    str q22, [x28, #2224]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ldur d16, [x13, #71]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d30, [x14, #71]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    zip1 v16.2d, v16.2d, v30.2d
    orr x4, x4, x10, lsl #16
    str x4, [x0, #568]
    shl v29.2d, v16.2d, #1
    ubfx x4, x10, #48, #9
    ldp x6, x12, [x1, #272]
    ushr v30.2d, v16.2d, #27
    ldr x5, [x2, #648]
    sub x5, x5, x6
    trn1 v16.4s, v29.4s, v30.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    srshl v16.4s, v16.4s, v31.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d17, [x13, #78]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ldur d30, [x14, #78]
    orr x4, x4, x10, lsl #9
    str x4, [x0, #576]
    zip1 v17.2d, v17.2d, v30.2d
    ubfx x4, x10, #55, #2
    ldp x6, x11, [x1, #288]
    ushr v30.2d, v17.2d, #28
    ldr x5, [x2, #656]
    sub x5, x5, x6
    trn1 v17.4s, v17.4s, v30.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    srshl v17.4s, v17.4s, v31.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    zip1 v0.2d, v16.2d, v17.2d
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    zip2 v4.2d, v16.2d, v17.2d
    add x10, x6, x10, asr #57
    bfi x4, x10, #2, #57
    ldp x6, x12, [x1, #304]
    str q0, [x3, #80]
    ldr x5, [x2, #664]
    sub x5, x5, x6
    str q4, [x20, #80]
    sub v12.4s, v17.4s, v16.4s
    addp v8.4s, v0.4s, v4.4s
    str q8, [x28, #80]
    str q12, [x28, #224]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ldur d16, [x13, #199]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d30, [x14, #199]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    zip1 v16.2d, v16.2d, v30.2d
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #59
    ushr v29.2d, v16.2d, #1
    str x4, [x0, #584]
    ubfx x4, x10, #5, #52
    ldp x6, x11, [x1, #320]
    ushr v30.2d, v16.2d, #29
    ldr x5, [x2, #672]
    sub x5, x5, x6
    trn1 v16.4s, v29.4s, v30.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    srshl v16.4s, v16.4s, v31.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d17, [x13, #206]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    ldur d30, [x14, #206]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #52
    zip1 v17.2d, v17.2d, v30.2d
    str x4, [x0, #592]
    ubfx x4, x10, #12, #45
    ldp x6, x12, [x1, #336]
    ushr v29.2d, v17.2d, #2
    ldr x5, [x2, #680]
    sub x5, x5, x6
    ushr v30.2d, v17.2d, #30
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    trn1 v17.4s, v29.4s, v30.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    srshl v17.4s, v17.4s, v31.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    zip1 v1.2d, v16.2d, v17.2d
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #45
    zip2 v5.2d, v16.2d, v17.2d
    str x4, [x0, #600]
    ubfx x4, x10, #19, #38
    ldp x6, x11, [x1, #352]
    str q1, [x3, #224]
    ldr x5, [x2, #688]
    sub x5, x5, x6
    str q5, [x20, #224]
    sub v13.4s, v17.4s, v16.4s
    addp v9.4s, v1.4s, v5.4s
    str q9, [x28, #368]
    str q13, [x28, #512]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ldur d16, [x22, #71]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d30, [x23, #71]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    zip1 v16.2d, v16.2d, v30.2d
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #38
    ushr v29.2d, v16.2d, #3
    str x4, [x0, #608]
    ubfx x4, x10, #26, #31
    ldp x6, x12, [x1, #368]
    ushr v30.2d, v16.2d, #31
    ldr x5, [x2, #696]
    sub x5, x5, x6
    trn1 v16.4s, v29.4s, v30.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    srshl v16.4s, v16.4s, v31.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d17, [x22, #78]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    ldur d30, [x23, #78]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #31
    zip1 v17.2d, v17.2d, v30.2d
    str x4, [x0, #616]
    ubfx x4, x10, #33, #24
    ldp x6, x11, [x1, #384]
    ushr v29.2d, v17.2d, #4
    ldr x5, [x2, #704]
    sub x5, x5, x6
    ushr v30.2d, v17.2d, #32
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    trn1 v17.4s, v29.4s, v30.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    srshl v17.4s, v17.4s, v31.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    zip1 v2.2d, v16.2d, v17.2d
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #24
    zip2 v6.2d, v16.2d, v17.2d
    str x4, [x0, #624]
    ubfx x4, x10, #40, #17
    ldp x6, x12, [x1, #400]
    str q2, [x3, #368]
    ldr x5, [x2, #712]
    sub x5, x5, x6
    str q6, [x20, #368]
    sub v14.4s, v17.4s, v16.4s
    addp v10.4s, v2.4s, v6.4s
    str q10, [x28, #656]
    str q14, [x28, #800]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ldur d16, [x22, #199]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d30, [x23, #199]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    zip1 v16.2d, v16.2d, v30.2d
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #17
    ushr v29.2d, v16.2d, #5
    str x4, [x0, #632]
    ubfx x4, x10, #47, #10
    ldur d16, [x22, #200]
    ldp x6, x11, [x1, #416]
    ldr x5, [x2, #720]
    sub x5, x5, x6
    ldur d30, [x23, #200]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    zip1 v16.2d, v16.2d, v30.2d
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ushr v30.2d, v16.2d, #25
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    trn1 v16.4s, v29.4s, v30.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #10
    srshl v16.4s, v16.4s, v31.4s
    str x4, [x0, #640]
    ubfx x4, x10, #54, #3
    ldur d17, [x22, #207]
    ldp x6, x12, [x1, #432]
    ldr x5, [x2, #728]
    sub x5, x5, x6
    ldur d30, [x23, #207]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    zip1 v17.2d, v17.2d, v30.2d
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    shl v29.2d, v17.2d, #2
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    ushr v30.2d, v17.2d, #26
    add x10, x6, x10, asr #57
    bfi x4, x10, #3, #57
    trn1 v17.4s, v29.4s, v30.4s
    ldp x6, x11, [x1, #448]
    ldr x5, [x2, #736]
    srshl v17.4s, v17.4s, v31.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    zip1 v3.2d, v16.2d, v17.2d
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    zip2 v7.2d, v16.2d, v17.2d
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    str q3, [x3, #512]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #60
    str q7, [x20, #512]
    sub v15.4s, v17.4s, v16.4s
    addp v11.4s, v3.4s, v7.4s
    str q11, [x28, #944]
    str q15, [x28, #1088]
    str x4, [x0, #648]
    ubfx x4, x10, #4, #53
    sub v16.4s, v1.4s, v0.4s
    ldp x6, x12, [x1, #464]
    ldr x5, [x2, #744]
    sub v17.4s, v3.4s, v2.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v18.4s, v2.4s, v0.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v19.4s, v3.4s, v1.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    sub v20.4s, v17.4s, v16.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #53
    str q16, [x21, #80]
    str x4, [x0, #656]
    ubfx x4, x10, #11, #46
    str q17, [x21, #224]
    ldp x6, x11, [x1, #480]
    ldr x5, [x2, #752]
    str q18, [x21, #368]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q19, [x21, #512]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q20, [x21, #656]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    sub v16.4s, v5.4s, v4.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #46
    sub v17.4s, v7.4s, v6.4s
    str x4, [x0, #664]
    ubfx x4, x10, #18, #39
    sub v18.4s, v6.4s, v4.4s
    ldp x6, x12, [x1, #496]
    ldr x5, [x2, #760]
    sub v19.4s, v7.4s, v5.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v20.4s, v17.4s, v16.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q16, [x15, #80]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    str q17, [x15, #224]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #39
    str q18, [x15, #368]
    str x4, [x0, #672]
    ubfx x4, x10, #25, #32
    str q19, [x15, #512]
    add x1, x1, #512
    ldp x6, x11, [x1, #0]
    str q20, [x15, #656]
    sub v21.4s, v9.4s, v8.4s
    sub v22.4s, v13.4s, v12.4s
    str q21, [x28, #1232]
    str q22, [x28, #1376]
    sub v21.4s, v11.4s, v10.4s
    sub v22.4s, v15.4s, v14.4s
    str q21, [x28, #1520]
    str q22, [x28, #1664]
    sub v21.4s, v10.4s, v8.4s
    sub v22.4s, v14.4s, v12.4s
    str q21, [x28, #1808]
    str q22, [x28, #1952]
    sub v21.4s, v11.4s, v9.4s
    sub v22.4s, v15.4s, v13.4s
    str q21, [x28, #2096]
    str q22, [x28, #2240]
    ldr x5, [x2, #768]
    sub x5, x5, x6
    ldur d16, [x13, #85]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ldur d30, [x14, #85]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    zip1 v16.2d, v16.2d, v30.2d
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    ushr v29.2d, v16.2d, #1
    orr x4, x4, x10, lsl #32
    str x4, [x0, #680]
    ushr v30.2d, v16.2d, #29
    ubfx x4, x10, #32, #25
    ldp x6, x12, [x1, #16]
    trn1 v16.4s, v29.4s, v30.4s
    ldr x5, [x2, #776]
    sub x5, x5, x6
    srshl v16.4s, v16.4s, v31.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ldur d17, [x13, #92]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ldur d30, [x14, #92]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    zip1 v17.2d, v17.2d, v30.2d
    orr x4, x4, x10, lsl #25
    str x4, [x0, #688]
    ushr v29.2d, v17.2d, #2
    ubfx x4, x10, #39, #18
    ldp x6, x11, [x1, #32]
    ushr v30.2d, v17.2d, #30
    ldr x5, [x2, #784]
    sub x5, x5, x6
    trn1 v17.4s, v29.4s, v30.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    srshl v17.4s, v17.4s, v31.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    zip1 v0.2d, v16.2d, v17.2d
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    zip2 v4.2d, v16.2d, v17.2d
    orr x4, x4, x10, lsl #18
    str x4, [x0, #696]
    str q0, [x3, #96]
    ubfx x4, x10, #46, #11
    ldp x6, x12, [x1, #48]
    str q4, [x20, #96]
    sub v12.4s, v17.4s, v16.4s
    addp v8.4s, v0.4s, v4.4s
    str q8, [x28, #96]
    str q12, [x28, #240]
    ldr x5, [x2, #792]
    sub x5, x5, x6
    ldur d16, [x13, #213]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ldur d30, [x14, #213]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    zip1 v16.2d, v16.2d, v30.2d
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ushr v29.2d, v16.2d, #3
    orr x4, x4, x10, lsl #11
    str x4, [x0, #704]
    ushr v30.2d, v16.2d, #31
    ubfx x4, x10, #53, #4
    ldp x6, x11, [x1, #64]
    trn1 v16.4s, v29.4s, v30.4s
    ldr x5, [x2, #800]
    sub x5, x5, x6
    srshl v16.4s, v16.4s, v31.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ldur d17, [x13, #220]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ldur d30, [x14, #220]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    zip1 v17.2d, v17.2d, v30.2d
    bfi x4, x10, #4, #57
    ldp x6, x12, [x1, #80]
    ushr v29.2d, v17.2d, #4
    ldr x5, [x2, #808]
    sub x5, x5, x6
    ushr v30.2d, v17.2d, #32
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    trn1 v17.4s, v29.4s, v30.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    srshl v17.4s, v17.4s, v31.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    zip1 v1.2d, v16.2d, v17.2d
    orr x4, x4, x10, lsl #61
    str x4, [x0, #712]
    zip2 v5.2d, v16.2d, v17.2d
    ubfx x4, x10, #3, #54
    ldp x6, x11, [x1, #96]
    str q1, [x3, #240]
    ldr x5, [x2, #816]
    sub x5, x5, x6
    str q5, [x20, #240]
    sub v13.4s, v17.4s, v16.4s
    addp v9.4s, v1.4s, v5.4s
    str q9, [x28, #384]
    str q13, [x28, #528]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ldur d16, [x22, #85]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ldur d30, [x23, #85]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    zip1 v16.2d, v16.2d, v30.2d
    orr x4, x4, x10, lsl #54
    str x4, [x0, #720]
    ushr v29.2d, v16.2d, #5
    ubfx x4, x10, #10, #47
    ldp x6, x12, [x1, #112]
    ldur d16, [x22, #86]
    ldr x5, [x2, #824]
    sub x5, x5, x6
    ldur d30, [x23, #86]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    zip1 v16.2d, v16.2d, v30.2d
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ushr v30.2d, v16.2d, #25
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    trn1 v16.4s, v29.4s, v30.4s
    orr x4, x4, x10, lsl #47
    str x4, [x0, #728]
    srshl v16.4s, v16.4s, v31.4s
    ubfx x4, x10, #17, #40
    ldp x6, x11, [x1, #128]
    ldur d17, [x22, #93]
    ldr x5, [x2, #832]
    sub x5, x5, x6
    ldur d30, [x23, #93]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    zip1 v17.2d, v17.2d, v30.2d
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    shl v29.2d, v17.2d, #2
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    ushr v30.2d, v17.2d, #26
    orr x4, x4, x10, lsl #40
    str x4, [x0, #736]
    trn1 v17.4s, v29.4s, v30.4s
    ubfx x4, x10, #24, #33
    ldp x6, x12, [x1, #144]
    srshl v17.4s, v17.4s, v31.4s
    ldr x5, [x2, #840]
    sub x5, x5, x6
    zip1 v2.2d, v16.2d, v17.2d
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    zip2 v6.2d, v16.2d, v17.2d
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q2, [x3, #384]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    str q6, [x20, #384]
    sub v14.4s, v17.4s, v16.4s
    addp v10.4s, v2.4s, v6.4s
    str q10, [x28, #672]
    str q14, [x28, #816]
    orr x4, x4, x10, lsl #33
    str x4, [x0, #744]
    ldur d16, [x22, #214]
    ubfx x4, x10, #31, #26
    ldp x6, x11, [x1, #160]
    ldur d30, [x23, #214]
    ldr x5, [x2, #848]
    sub x5, x5, x6
    zip1 v16.2d, v16.2d, v30.2d
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    shl v29.2d, v16.2d, #1
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ushr v30.2d, v16.2d, #27
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    trn1 v16.4s, v29.4s, v30.4s
    orr x4, x4, x10, lsl #26
    str x4, [x0, #752]
    srshl v16.4s, v16.4s, v31.4s
    ubfx x4, x10, #38, #19
    ldp x6, x12, [x1, #176]
    ldur d17, [x22, #221]
    ldr x5, [x2, #856]
    sub x5, x5, x6
    ldur d30, [x23, #221]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    zip1 v17.2d, v17.2d, v30.2d
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ushr v30.2d, v17.2d, #28
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    trn1 v17.4s, v17.4s, v30.4s
    orr x4, x4, x10, lsl #19
    str x4, [x0, #760]
    srshl v17.4s, v17.4s, v31.4s
    ubfx x4, x10, #45, #12
    ldp x6, x11, [x1, #192]
    zip1 v3.2d, v16.2d, v17.2d
    ldr x5, [x2, #864]
    sub x5, x5, x6
    zip2 v7.2d, v16.2d, v17.2d
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q3, [x3, #528]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q7, [x20, #528]
    sub v15.4s, v17.4s, v16.4s
    addp v11.4s, v3.4s, v7.4s
    str q11, [x28, #960]
    str q15, [x28, #1104]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    sub v16.4s, v1.4s, v0.4s
    orr x4, x4, x10, lsl #12
    str x4, [x0, #768]
    sub v17.4s, v3.4s, v2.4s
    ubfx x4, x10, #52, #5
    ldp x6, x12, [x1, #208]
    sub v18.4s, v2.4s, v0.4s
    ldr x5, [x2, #872]
    sub x5, x5, x6
    sub v19.4s, v3.4s, v1.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v20.4s, v17.4s, v16.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q16, [x21, #96]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    str q17, [x21, #240]
    add x10, x6, x10, asr #57
    bfi x4, x10, #5, #57
    ldp x6, x11, [x1, #224]
    str q18, [x21, #384]
    ldr x5, [x2, #880]
    sub x5, x5, x6
    str q19, [x21, #528]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q20, [x21, #672]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v16.4s, v5.4s, v4.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    sub v17.4s, v7.4s, v6.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #62
    sub v18.4s, v6.4s, v4.4s
    str x4, [x0, #776]
    ubfx x4, x10, #2, #55
    ldp x6, x12, [x1, #240]
    sub v19.4s, v7.4s, v5.4s
    ldr x5, [x2, #888]
    sub x5, x5, x6
    sub v20.4s, v17.4s, v16.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    str q16, [x15, #96]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q17, [x15, #240]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    str q18, [x15, #384]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #55
    str q19, [x15, #528]
    str x4, [x0, #784]
    ubfx x4, x10, #9, #48
    ldp x6, x11, [x1, #256]
    str q20, [x15, #672]
    sub v21.4s, v9.4s, v8.4s
    sub v22.4s, v13.4s, v12.4s
    str q21, [x28, #1248]
    str q22, [x28, #1392]
    sub v21.4s, v11.4s, v10.4s
    sub v22.4s, v15.4s, v14.4s
    str q21, [x28, #1536]
    str q22, [x28, #1680]
    sub v21.4s, v10.4s, v8.4s
    sub v22.4s, v14.4s, v12.4s
    str q21, [x28, #1824]
    str q22, [x28, #1968]
    sub v21.4s, v11.4s, v9.4s
    sub v22.4s, v15.4s, v13.4s
    str q21, [x28, #2112]
    str q22, [x28, #2256]
    ldr x5, [x2, #896]
    sub x5, x5, x6
    ldur d16, [x13, #99]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ldur d30, [x14, #99]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    zip1 v16.2d, v16.2d, v30.2d
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    ushr v29.2d, v16.2d, #3
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #48
    ushr v30.2d, v16.2d, #31
    str x4, [x0, #792]
    ubfx x4, x10, #16, #41
    ldp x6, x12, [x1, #272]
    trn1 v16.4s, v29.4s, v30.4s
    ldr x5, [x2, #904]
    sub x5, x5, x6
    srshl v16.4s, v16.4s, v31.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ldur d17, [x13, #106]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d30, [x14, #106]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    zip1 v17.2d, v17.2d, v30.2d
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #41
    ushr v29.2d, v17.2d, #4
    str x4, [x0, #800]
    ubfx x4, x10, #23, #34
    ldp x6, x11, [x1, #288]
    ushr v30.2d, v17.2d, #32
    ldr x5, [x2, #912]
    sub x5, x5, x6
    trn1 v17.4s, v29.4s, v30.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    srshl v17.4s, v17.4s, v31.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    zip1 v0.2d, v16.2d, v17.2d
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    zip2 v4.2d, v16.2d, v17.2d
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #34
    str q0, [x3, #112]
    str x4, [x0, #808]
    ubfx x4, x10, #30, #27
    ldp x6, x12, [x1, #304]
    str q4, [x20, #112]
    sub v12.4s, v17.4s, v16.4s
    addp v8.4s, v0.4s, v4.4s
    str q8, [x28, #112]
    str q12, [x28, #256]
    ldr x5, [x2, #920]
    sub x5, x5, x6
    ldur d16, [x13, #227]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ldur d30, [x14, #227]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    zip1 v16.2d, v16.2d, v30.2d
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    ushr v29.2d, v16.2d, #5
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #27
    ldur d16, [x13, #228]
    str x4, [x0, #816]
    ubfx x4, x10, #37, #20
    ldp x6, x11, [x1, #320]
    ldur d30, [x14, #228]
    ldr x5, [x2, #928]
    sub x5, x5, x6
    zip1 v16.2d, v16.2d, v30.2d
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ushr v30.2d, v16.2d, #25
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    trn1 v16.4s, v29.4s, v30.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    srshl v16.4s, v16.4s, v31.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #20
    ldur d17, [x13, #235]
    str x4, [x0, #824]
    ubfx x4, x10, #44, #13
    ldur d30, [x14, #235]
    ldp x6, x12, [x1, #336]
    ldr x5, [x2, #936]
    sub x5, x5, x6
    zip1 v17.2d, v17.2d, v30.2d
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    shl v29.2d, v17.2d, #2
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ushr v30.2d, v17.2d, #26
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    trn1 v17.4s, v29.4s, v30.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #13
    srshl v17.4s, v17.4s, v31.4s
    str x4, [x0, #832]
    ubfx x4, x10, #51, #6
    zip1 v1.2d, v16.2d, v17.2d
    ldp x6, x11, [x1, #352]
    ldr x5, [x2, #944]
    sub x5, x5, x6
    zip2 v5.2d, v16.2d, v17.2d
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q1, [x3, #256]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q5, [x20, #256]
    sub v13.4s, v17.4s, v16.4s
    addp v9.4s, v1.4s, v5.4s
    str q9, [x28, #400]
    str q13, [x28, #544]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    ldur d16, [x22, #100]
    add x10, x6, x10, asr #57
    bfi x4, x10, #6, #57
    ldur d30, [x23, #100]
    ldp x6, x12, [x1, #368]
    ldr x5, [x2, #952]
    zip1 v16.2d, v16.2d, v30.2d
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    shl v29.2d, v16.2d, #1
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ushr v30.2d, v16.2d, #27
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    trn1 v16.4s, v29.4s, v30.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #63
    srshl v16.4s, v16.4s, v31.4s
    str x4, [x0, #840]
    ubfx x4, x10, #1, #56
    ldur d17, [x22, #107]
    ldp x6, x11, [x1, #384]
    ldr x5, [x2, #960]
    ldur d30, [x23, #107]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    zip1 v17.2d, v17.2d, v30.2d
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ushr v30.2d, v17.2d, #28
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    trn1 v17.4s, v17.4s, v30.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #56
    srshl v17.4s, v17.4s, v31.4s
    str x4, [x0, #848]
    ubfx x4, x10, #8, #49
    zip1 v2.2d, v16.2d, v17.2d
    ldp x6, x12, [x1, #400]
    ldr x5, [x2, #968]
    zip2 v6.2d, v16.2d, v17.2d
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    str q2, [x3, #400]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q6, [x20, #400]
    sub v14.4s, v17.4s, v16.4s
    addp v10.4s, v2.4s, v6.4s
    str q10, [x28, #688]
    str q14, [x28, #832]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    ldur d16, [x22, #228]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #49
    ldur d30, [x23, #228]
    str x4, [x0, #856]
    ubfx x4, x10, #15, #42
    zip1 v16.2d, v16.2d, v30.2d
    ldp x6, x11, [x1, #416]
    ldr x5, [x2, #976]
    ushr v29.2d, v16.2d, #1
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ushr v30.2d, v16.2d, #29
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    trn1 v16.4s, v29.4s, v30.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    srshl v16.4s, v16.4s, v31.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #42
    ldur d17, [x22, #235]
    str x4, [x0, #864]
    ubfx x4, x10, #22, #35
    ldur d30, [x23, #235]
    ldp x6, x12, [x1, #432]
    ldr x5, [x2, #984]
    zip1 v17.2d, v17.2d, v30.2d
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ushr v29.2d, v17.2d, #2
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ushr v30.2d, v17.2d, #30
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    trn1 v17.4s, v29.4s, v30.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #35
    srshl v17.4s, v17.4s, v31.4s
    str x4, [x0, #872]
    ubfx x4, x10, #29, #28
    zip1 v3.2d, v16.2d, v17.2d
    ldp x6, x11, [x1, #448]
    ldr x5, [x2, #992]
    zip2 v7.2d, v16.2d, v17.2d
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q3, [x3, #544]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q7, [x20, #544]
    sub v15.4s, v17.4s, v16.4s
    addp v11.4s, v3.4s, v7.4s
    str q11, [x28, #976]
    str q15, [x28, #1120]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    sub v16.4s, v1.4s, v0.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #28
    sub v17.4s, v3.4s, v2.4s
    str x4, [x0, #880]
    ubfx x4, x10, #36, #21
    sub v18.4s, v2.4s, v0.4s
    ldp x6, x12, [x1, #464]
    ldr x5, [x2, #1000]
    sub v19.4s, v3.4s, v1.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub v20.4s, v17.4s, v16.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q16, [x21, #112]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    str q17, [x21, #256]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #21
    str q18, [x21, #400]
    str x4, [x0, #888]
    ubfx x4, x10, #43, #14
    str q19, [x21, #544]
    ldp x6, x11, [x1, #480]
    ldr x5, [x2, #1008]
    str q20, [x21, #688]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub v16.4s, v5.4s, v4.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v17.4s, v7.4s, v6.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    sub v18.4s, v6.4s, v4.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #14
    sub v19.4s, v7.4s, v5.4s
    str x4, [x0, #896]
    ubfx x4, x10, #50, #7
    sub v20.4s, v17.4s, v16.4s
    ldp x6, x12, [x1, #496]
    ldr x5, [x2, #1016]
    str q16, [x15, #112]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    str q17, [x15, #256]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q18, [x15, #400]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    str q19, [x15, #544]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #7
    str q20, [x15, #688]
    sub v21.4s, v9.4s, v8.4s
    sub v22.4s, v13.4s, v12.4s
    str q21, [x28, #1264]
    str q22, [x28, #1408]
    sub v21.4s, v11.4s, v10.4s
    sub v22.4s, v15.4s, v14.4s
    str q21, [x28, #1552]
    str q22, [x28, #1696]
    sub v21.4s, v10.4s, v8.4s
    sub v22.4s, v14.4s, v12.4s
    str q21, [x28, #1840]
    str q22, [x28, #1984]
    sub v21.4s, v11.4s, v9.4s
    sub v22.4s, v15.4s, v13.4s
    str q21, [x28, #2128]
    str q22, [x28, #2272]
    str x4, [x0, #904]
    mov x4, #0
    ldur d16, [x13, #113]
    add x1, x1, #512
    ldp x6, x11, [x1, #0]
    ldur d30, [x14, #113]
    ldr x5, [x2, #1024]
    sub x5, x5, x6
    zip1 v16.2d, v16.2d, v30.2d
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ushr v29.2d, v16.2d, #5
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ldur d16, [x13, #114]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    ldur d30, [x14, #114]
    bfi x4, x10, #0, #57
    ldp x6, x12, [x1, #16]
    zip1 v16.2d, v16.2d, v30.2d
    ldr x5, [x2, #1032]
    sub x5, x5, x6
    ushr v30.2d, v16.2d, #25
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    trn1 v16.4s, v29.4s, v30.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    srshl v16.4s, v16.4s, v31.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ldur d17, [x13, #121]
    orr x4, x4, x10, lsl #57
    str x4, [x0, #912]
    ldur d30, [x14, #121]
    ubfx x4, x10, #7, #50
    ldp x6, x11, [x1, #32]
    zip1 v17.2d, v17.2d, v30.2d
    ldr x5, [x2, #1040]
    sub x5, x5, x6
    shl v29.2d, v17.2d, #2
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ushr v30.2d, v17.2d, #26
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    trn1 v17.4s, v29.4s, v30.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    srshl v17.4s, v17.4s, v31.4s
    orr x4, x4, x10, lsl #50
    str x4, [x0, #920]
    zip1 v0.2d, v16.2d, v17.2d
    ubfx x4, x10, #14, #43
    ldp x6, x12, [x1, #48]
    zip2 v4.2d, v16.2d, v17.2d
    ldr x5, [x2, #1048]
    sub x5, x5, x6
    str q0, [x3, #128]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    str q4, [x20, #128]
    sub v12.4s, v17.4s, v16.4s
    addp v8.4s, v0.4s, v4.4s
    str q8, [x28, #128]
    str q12, [x28, #272]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d16, [x13, #242]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ldur d30, [x14, #242]
    orr x4, x4, x10, lsl #43
    str x4, [x0, #928]
    zip1 v16.2d, v16.2d, v30.2d
    ubfx x4, x10, #21, #36
    ldp x6, x11, [x1, #64]
    shl v29.2d, v16.2d, #1
    ldr x5, [x2, #1056]
    sub x5, x5, x6
    ushr v30.2d, v16.2d, #27
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    trn1 v16.4s, v29.4s, v30.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    srshl v16.4s, v16.4s, v31.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    ldur d17, [x13, #249]
    orr x4, x4, x10, lsl #36
    str x4, [x0, #936]
    ldur d30, [x14, #249]
    ubfx x4, x10, #28, #29
    ldp x6, x12, [x1, #80]
    zip1 v17.2d, v17.2d, v30.2d
    ldr x5, [x2, #1064]
    sub x5, x5, x6
    ushr v30.2d, v17.2d, #28
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    trn1 v17.4s, v17.4s, v30.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    srshl v17.4s, v17.4s, v31.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    zip1 v1.2d, v16.2d, v17.2d
    orr x4, x4, x10, lsl #29
    str x4, [x0, #944]
    zip2 v5.2d, v16.2d, v17.2d
    ubfx x4, x10, #35, #22
    ldp x6, x11, [x1, #96]
    str q1, [x3, #272]
    ldr x5, [x2, #1072]
    sub x5, x5, x6
    str q5, [x20, #272]
    sub v13.4s, v17.4s, v16.4s
    addp v9.4s, v1.4s, v5.4s
    str q9, [x28, #416]
    str q13, [x28, #560]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ldur d16, [x22, #114]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d30, [x23, #114]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    zip1 v16.2d, v16.2d, v30.2d
    orr x4, x4, x10, lsl #22
    str x4, [x0, #952]
    ushr v29.2d, v16.2d, #1
    ubfx x4, x10, #42, #15
    ldp x6, x12, [x1, #112]
    ushr v30.2d, v16.2d, #29
    ldr x5, [x2, #1080]
    sub x5, x5, x6
    trn1 v16.4s, v29.4s, v30.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    srshl v16.4s, v16.4s, v31.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d17, [x22, #121]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ldur d30, [x23, #121]
    orr x4, x4, x10, lsl #15
    str x4, [x0, #960]
    zip1 v17.2d, v17.2d, v30.2d
    ubfx x4, x10, #49, #8
    ldp x6, x11, [x1, #128]
    ushr v29.2d, v17.2d, #2
    ldr x5, [x2, #1088]
    sub x5, x5, x6
    ushr v30.2d, v17.2d, #30
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    trn1 v17.4s, v29.4s, v30.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    srshl v17.4s, v17.4s, v31.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    zip1 v2.2d, v16.2d, v17.2d
    orr x4, x4, x10, lsl #8
    str x4, [x0, #968]
    zip2 v6.2d, v16.2d, v17.2d
    ubfx x4, x10, #56, #1
    ldp x6, x12, [x1, #144]
    str q2, [x3, #416]
    ldr x5, [x2, #1096]
    sub x5, x5, x6
    str q6, [x20, #416]
    sub v14.4s, v17.4s, v16.4s
    addp v10.4s, v2.4s, v6.4s
    str q10, [x28, #704]
    str q14, [x28, #848]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ldur d16, [x22, #242]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d30, [x23, #242]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    zip1 v16.2d, v16.2d, v30.2d
    add x10, x6, x10, asr #57
    bfi x4, x10, #1, #57
    ldp x6, x11, [x1, #160]
    ushr v29.2d, v16.2d, #3
    ldr x5, [x2, #1104]
    sub x5, x5, x6
    ushr v30.2d, v16.2d, #31
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    trn1 v16.4s, v29.4s, v30.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    srshl v16.4s, v16.4s, v31.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    ldur d17, [x22, #248]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #58
    ldur d30, [x23, #248]
    str x4, [x0, #976]
    ubfx x4, x10, #6, #51
    ldp x6, x12, [x1, #176]
    zip1 v17.2d, v17.2d, v30.2d
    ldr x5, [x2, #1112]
    sub x5, x5, x6
    ushr v29.2d, v17.2d, #12
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ushr v30.2d, v17.2d, #40
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    orr v30.16b, v30.16b, v28.16b
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    trn1 v17.4s, v29.4s, v30.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #51
    srshl v17.4s, v17.4s, v31.4s
    str x4, [x0, #984]
    ubfx x4, x10, #13, #44
    ldp x6, x11, [x1, #192]
    zip1 v3.2d, v16.2d, v17.2d
    ldr x5, [x2, #1120]
    sub x5, x5, x6
    zip2 v7.2d, v16.2d, v17.2d
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q3, [x3, #560]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q7, [x20, #560]
    sub v15.4s, v17.4s, v16.4s
    addp v11.4s, v3.4s, v7.4s
    str q11, [x28, #992]
    str q15, [x28, #1136]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    sub v16.4s, v1.4s, v0.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #44
    sub v17.4s, v3.4s, v2.4s
    str x4, [x0, #992]
    ubfx x4, x10, #20, #37
    ldp x6, x12, [x1, #208]
    sub v18.4s, v2.4s, v0.4s
    ldr x5, [x2, #1128]
    sub x5, x5, x6
    sub v19.4s, v3.4s, v1.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v20.4s, v17.4s, v16.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q16, [x21, #128]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    str q17, [x21, #272]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #37
    str q18, [x21, #416]
    str x4, [x0, #1000]
    ubfx x4, x10, #27, #30
    ldp x6, x11, [x1, #224]
    str q19, [x21, #560]
    ldr x5, [x2, #1136]
    sub x5, x5, x6
    str q20, [x21, #704]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    sub v16.4s, v5.4s, v4.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v17.4s, v7.4s, v6.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    sub v18.4s, v6.4s, v4.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #30
    sub v19.4s, v7.4s, v5.4s
    str x4, [x0, #1008]
    ubfx x4, x10, #34, #23
    ldp x6, x12, [x1, #240]
    sub v20.4s, v17.4s, v16.4s
    ldr x5, [x2, #1144]
    sub x5, x5, x6
    str q16, [x15, #128]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    str q17, [x15, #272]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q18, [x15, #416]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    str q19, [x15, #560]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #23
    str q20, [x15, #704]
    sub v21.4s, v9.4s, v8.4s
    sub v22.4s, v13.4s, v12.4s
    str q21, [x28, #1280]
    str q22, [x28, #1424]
    sub v21.4s, v11.4s, v10.4s
    sub v22.4s, v15.4s, v14.4s
    str q21, [x28, #1568]
    str q22, [x28, #1712]
    sub v21.4s, v10.4s, v8.4s
    sub v22.4s, v14.4s, v12.4s
    str q21, [x28, #1856]
    str q22, [x28, #2000]
    sub v21.4s, v11.4s, v9.4s
    sub v22.4s, v15.4s, v13.4s
    str q21, [x28, #2144]
    str q22, [x28, #2288]
    str x4, [x0, #1016]
    ubfx x4, x10, #41, #16
    and x0, x4, #1
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #48
    ret
.section .rodata
.p2align 4
.Lwide16384_pinned8192_wk_round_shifts:
.word -3, -4, -3, -4
.Lwide16384_pinned8192_wk_difference_radix:
.word -29, -28, -29, -28
.word 536870912, 268435456, 536870912, 268435456
.text
.p2align 6
.type .Lwide16384_pinned8192_wk_raw_streams, %function
.Lwide16384_pinned8192_wk_raw_streams:
    stp x19, x20, [sp, #-224]!
    stp d8, d9, [sp, #16]
    stp d10, d11, [sp, #32]
    stp d12, d13, [sp, #48]
    stp d14, d15, [sp, #64]
    add x3, sp, #80
    ldp q9, q10, [x1, #0]
    ldr q17, [x1, #128]
    ldr q8, [x2, #128]
    ldp q6, q7, [x2, #96]
    ldp q11, q12, [x1, #32]
    ldp q13, q14, [x1, #64]
    ldp q15, q16, [x1, #96]
    ldp q0, q1, [x2, #0]
    ldp q2, q3, [x2, #32]
    ldp q4, q5, [x2, #64]
    addp v22.4s, v9.4s, v0.4s
    addp v21.4s, v11.4s, v2.4s
    addp v27.4s, v12.4s, v3.4s
    str q22, [x3, #0]
    addp v22.4s, v10.4s, v1.4s
    str q21, [x3, #32]
    addp v31.4s, v13.4s, v4.4s
    str q22, [x3, #16]
    str q27, [x3, #48]
    str q31, [x3, #64]
    addp v23.4s, v16.4s, v7.4s
    addp v29.4s, v17.4s, v8.4s
    addp v28.4s, v14.4s, v5.4s
    addp v26.4s, v15.4s, v6.4s
    str q29, [x3, #128]
    str q23, [x3, #112]
    ext v18.16B, v9.16B, v9.16B, #8
    str q26, [x3, #96]
    str q28, [x3, #80]
    ext v19.16B, v10.16B, v10.16B, #8
    ext v20.16B, v11.16B, v11.16B, #8
    ldp w8, w16, [x3, #0]
    ldp w5, w13, [x3, #8]
    smull v27.2D, v9.2S, v0.2S
    smull2 v21.2D, v18.4S, v0.4S
    ldp w19, w4, [x3, #24]
    smull2 v22.2D, v18.4S, v1.4S
    smull v24.2D, v9.2S, v1.2S
    smull x12, w8, w5
    smull x20, w8, w13
    smull x6, w8, w19
    smull x15, w8, w4
    ldp w4, w10, [x3, #16]
    smlal2 v24.2D, v9.4S, v0.4S
    smlal v24.2D, v10.2S, v0.2S
    smaddl x17, w16, w5, x20
    smaddl x11, w16, w19, x15
    smlal v21.2D, v18.2S, v0.2S
    smaddl x14, w16, w13, x6
    smlal v22.2D, v18.2S, v1.2S
    str q24, [x0, #32]
    str x17, [x0, #568]
    smaddl x9, w4, w5, x14
    smlal2 v22.2D, v19.4S, v0.4S
    str q27, [x0, #0]
    str x12, [x0, #560]
    smaddl x7, w4, w13, x11
    smlal v22.2D, v19.2S, v0.2S
    str x9, [x0, #576]
    smaddl x5, w10, w5, x7
    str q21, [x0, #16]
    str q22, [x0, #48]
    str x5, [x0, #584]
    ldp w8, w13, [x3, #0]
    ldp w11, w12, [x3, #40]
    smull v27.2D, v9.2S, v2.2S
    smull2 v21.2D, v18.4S, v2.4S
    ldp w20, w4, [x3, #56]
    smull2 v22.2D, v18.4S, v3.4S
    smull v24.2D, v9.2S, v3.2S
    smull x16, w8, w11
    smlal2 v27.2D, v9.4S, v1.4S
    smull x19, w8, w12
    smlal v27.2D, v10.2S, v1.2S
    smull x6, w8, w20
    smlal v21.2D, v18.2S, v2.2S
    smull x17, w8, w4
    ldp w8, w15, [x3, #24]
    smlal2 v24.2D, v9.4S, v2.4S
    smaddl x19, w13, w11, x19
    smlal v22.2D, v18.2S, v3.2S
    ldp w4, w10, [x3, #16]
    smaddl x6, w13, w12, x6
    smaddl x14, w13, w20, x17
    smaddl x16, w13, w15, x16
    smlal2 v21.2D, v19.4S, v1.4S
    smaddl x9, w4, w8, x16
    smlal2 v22.2D, v19.4S, v2.4S
    ldp w16, w17, [x3, #8]
    smlal2 v27.2D, v10.4S, v0.4S
    smaddl x7, w4, w15, x19
    smaddl x7, w10, w8, x7
    smlal v22.2D, v19.2S, v2.2S
    smaddl x5, w4, w11, x6
    smlal v27.2D, v11.2S, v0.2S
    smlal v24.2D, v10.2S, v2.2S
    smaddl x4, w4, w12, x14
    smaddl x14, w10, w17, x9
    smlal v21.2D, v19.2S, v1.2S
    smlal2 v24.2D, v10.4S, v1.4S
    smaddl x5, w10, w15, x5
    smaddl x10, w10, w11, x4
    ldp w4, w9, [x3, #32]
    smlal2 v21.2D, v20.4S, v0.4S
    smlal v24.2D, v11.2S, v1.2S
    smaddl x11, w4, w16, x14
    smlal2 v22.2D, v20.4S, v1.4S
    smaddl x5, w4, w8, x5
    smlal2 v24.2D, v11.4S, v0.4S
    smaddl x5, w9, w17, x5
    smaddl x7, w4, w17, x7
    smlal v24.2D, v12.2S, v0.2S
    ext v31.16B, v12.16B, v12.16B, #8
    smaddl x4, w4, w15, x10
    smlal v21.2D, v20.2S, v0.2S
    str q27, [x0, #64]
    str x11, [x0, #592]
    smaddl x10, w9, w16, x7
    smlal v22.2D, v20.2S, v1.2S
    smaddl x9, w9, w8, x4
    ldp w4, w7, [x3, #48]
    smlal2 v22.2D, v31.4S, v0.4S
    smlal v22.2D, v31.2S, v0.2S
    str q21, [x0, #80]
    smaddl x5, w4, w16, x5
    smaddl x4, w4, w17, x9
    str x10, [x0, #600]
    str q24, [x0, #96]
    smaddl x8, w7, w16, x4
    str q22, [x0, #112]
    str x5, [x0, #608]
    str x8, [x0, #616]
    ldp w8, w16, [x3, #0]
    ldp w11, w13, [x3, #72]
    smull v27.2D, v9.2S, v4.2S
    smull2 v21.2D, v18.4S, v4.4S
    ldp w19, w5, [x3, #88]
    smull2 v22.2D, v18.4S, v5.4S
    smull v24.2D, v9.2S, v5.2S
    smull x12, w8, w11
    smlal2 v27.2D, v9.4S, v3.4S
    ldp w4, w10, [x3, #16]
    smlal v27.2D, v10.2S, v3.2S
    smull x20, w8, w13
    smull x6, w8, w19
    smlal v21.2D, v18.2S, v4.2S
    smull x15, w8, w5
    ldp w8, w17, [x3, #56]
    smlal2 v27.2D, v10.4S, v2.4S
    smaddl x20, w16, w11, x20
    smlal2 v24.2D, v9.4S, v4.4S
    smaddl x6, w16, w13, x6
    smlal v22.2D, v18.2S, v5.2S
    smaddl x14, w16, w19, x15
    smlal2 v21.2D, v19.4S, v3.4S
    smaddl x12, w16, w17, x12
    smlal v24.2D, v10.2S, v4.2S
    smaddl x9, w4, w8, x12
    smlal2 v22.2D, v19.4S, v4.4S
    smaddl x7, w4, w17, x20
    smlal v21.2D, v19.2S, v3.2S
    smaddl x5, w4, w11, x6
    smlal2 v24.2D, v10.4S, v3.4S
    smaddl x4, w4, w13, x14
    ldp w19, w14, [x3, #40]
    smaddl x7, w10, w8, x7
    smlal v27.2D, v11.2S, v2.2S
    smlal v22.2D, v19.2S, v4.2S
    smaddl x11, w10, w11, x4
    smaddl x5, w10, w17, x5
    smlal2 v21.2D, v20.4S, v2.4S
    smlal2 v22.2D, v20.4S, v3.4S
    ldp w6, w15, [x3, #24]
    smaddl x9, w10, w14, x9
    ldp w4, w10, [x3, #32]
    smlal v21.2D, v20.2S, v2.2S
    smlal v22.2D, v20.2S, v3.2S
    smlal2 v27.2D, v11.4S, v1.4S
    ext v31.16B, v12.16B, v12.16B, #8
    smlal v27.2D, v12.2S, v1.2S
    smaddl x9, w4, w19, x9
    smlal2 v27.2D, v12.4S, v0.4S
    smaddl x9, w10, w15, x9
    smlal v24.2D, v11.2S, v3.2S
    smaddl x7, w4, w14, x7
    smlal2 v24.2D, v11.4S, v2.4S
    smaddl x5, w4, w8, x5
    smlal2 v21.2D, v31.4S, v1.4S
    smaddl x4, w4, w17, x11
    smlal v24.2D, v12.2S, v2.2S
    smaddl x7, w10, w19, x7
    smlal2 v22.2D, v31.4S, v2.4S
    smaddl x5, w10, w14, x5
    smaddl x11, w10, w8, x4
    ldp w4, w10, [x3, #48]
    smaddl x9, w4, w6, x9
    smaddl x7, w4, w15, x7
    smlal v22.2D, v31.2S, v2.2S
    ext v28.16B, v13.16B, v13.16B, #8
    smaddl x5, w4, w19, x5
    ext v26.16B, v14.16B, v14.16B, #8
    smlal v21.2D, v31.2S, v1.2S
    smaddl x4, w4, w14, x11
    ldp w17, w14, [x3, #8]
    smlal2 v22.2D, v28.4S, v1.4S
    smaddl x5, w10, w15, x5
    smlal v22.2D, v28.2S, v1.2S
    smaddl x7, w10, w6, x7
    smlal2 v22.2D, v26.4S, v0.4S
    smlal v22.2D, v26.2S, v0.2S
    smaddl x11, w10, w14, x9
    smlal2 v21.2D, v28.4S, v0.4S
    smlal v21.2D, v28.2S, v0.2S
    smaddl x10, w10, w19, x4
    ldp w4, w9, [x3, #64]
    smlal2 v24.2D, v12.4S, v1.4S
    smlal v27.2D, v13.2S, v0.2S
    smlal v24.2D, v13.2S, v1.2S
    smlal2 v24.2D, v13.4S, v0.4S
    smaddl x5, w4, w6, x5
    smaddl x5, w9, w14, x5
    smlal v24.2D, v14.2S, v0.2S
    smaddl x7, w4, w14, x7
    str q27, [x0, #128]
    smaddl x11, w4, w17, x11
    smaddl x4, w4, w15, x10
    smaddl x10, w9, w17, x7
    smaddl x9, w9, w6, x4
    ldp w4, w7, [x3, #80]
    str x10, [x0, #632]
    str q24, [x0, #160]
    str x11, [x0, #624]
    str q21, [x0, #144]
    str q22, [x0, #176]
    smaddl x5, w4, w17, x5
    smaddl x4, w4, w14, x9
    str x5, [x0, #640]
    smaddl x4, w7, w17, x4
    str x4, [x0, #648]
    ldp w8, w16, [x3, #0]
    ldp w11, w13, [x3, #104]
    smull v27.2D, v9.2S, v6.2S
    smull2 v21.2D, v18.4S, v6.4S
    ldp w6, w4, [x3, #120]
    smull2 v22.2D, v18.4S, v7.4S
    smull v24.2D, v9.2S, v7.2S
    smull x20, w8, w11
    smlal2 v27.2D, v9.4S, v5.4S
    smull x19, w8, w13
    smlal v27.2D, v10.2S, v5.2S
    smull x12, w8, w6
    smlal v22.2D, v18.2S, v7.2S
    smull x15, w8, w4
    ldp w8, w17, [x3, #88]
    smlal2 v27.2D, v10.4S, v4.4S
    smaddl x19, w16, w11, x19
    ldp w4, w10, [x3, #16]
    smlal2 v22.2D, v19.4S, v6.4S
    smlal v22.2D, v19.2S, v6.2S
    smaddl x12, w16, w13, x12
    smlal v21.2D, v18.2S, v6.2S
    smaddl x14, w16, w6, x15
    smaddl x20, w16, w17, x20
    smlal2 v22.2D, v20.4S, v5.4S
    smlal2 v24.2D, v9.4S, v6.4S
    smaddl x9, w4, w8, x20
    smlal2 v21.2D, v19.4S, v5.4S
    smaddl x7, w4, w17, x19
    smlal v24.2D, v10.2S, v6.2S
    smaddl x5, w4, w11, x12
    smaddl x4, w4, w13, x14
    ldp w15, w14, [x3, #72]
    smlal v21.2D, v19.2S, v5.2S
    smaddl x7, w10, w8, x7
    smlal2 v24.2D, v10.4S, v5.4S
    smaddl x5, w10, w17, x5
    smlal v27.2D, v11.2S, v4.2S
    smaddl x11, w10, w11, x4
    smlal2 v21.2D, v20.4S, v4.4S
    smaddl x9, w10, w14, x9
    ldp w4, w10, [x3, #32]
    smlal v24.2D, v11.2S, v5.2S
    smaddl x9, w4, w15, x9
    smaddl x7, w4, w14, x7
    smlal2 v24.2D, v11.4S, v4.4S
    ext v31.16B, v12.16B, v12.16B, #8
    smlal v24.2D, v12.2S, v4.2S
    smaddl x5, w4, w8, x5
    smaddl x4, w4, w17, x11
    ldp w20, w17, [x3, #56]
    smlal2 v24.2D, v12.4S, v3.4S
    smaddl x11, w10, w8, x4
    smlal v24.2D, v13.2S, v3.2S
    smlal2 v24.2D, v13.4S, v2.4S
    smaddl x7, w10, w15, x7
    smlal2 v27.2D, v11.4S, v3.4S
    smaddl x5, w10, w14, x5
    smaddl x9, w10, w17, x9
    ldp w4, w10, [x3, #48]
    smlal v27.2D, v12.2S, v3.2S
    smlal2 v27.2D, v12.4S, v2.4S
    smlal v27.2D, v13.2S, v2.2S
    smlal2 v27.2D, v13.4S, v1.4S
    smaddl x7, w4, w17, x7
    smlal v22.2D, v20.2S, v5.2S
    smaddl x9, w4, w20, x9
    smlal2 v22.2D, v31.4S, v4.4S
    smlal v22.2D, v31.2S, v4.2S
    smaddl x5, w4, w15, x5
    smaddl x4, w4, w14, x11
    smlal v21.2D, v20.2S, v4.2S
    ldp w19, w14, [x3, #40]
    smaddl x11, w10, w15, x4
    ldp w6, w15, [x3, #24]
    smlal2 v21.2D, v31.4S, v3.4S
    smaddl x5, w10, w17, x5
    smlal v21.2D, v31.2S, v3.2S
    ext v31.16B, v13.16B, v13.16B, #8
    smaddl x7, w10, w20, x7
    smlal2 v21.2D, v31.4S, v2.4S
    smaddl x9, w10, w14, x9
    ldp w4, w10, [x3, #64]
    smlal v21.2D, v31.2S, v2.2S
    smlal2 v22.2D, v31.4S, v3.4S
    smaddl x9, w4, w19, x9
    smaddl x9, w10, w15, x9
    smaddl x7, w4, w14, x7
    smaddl x7, w10, w19, x7
    smlal v22.2D, v31.2S, v3.2S
    smlal v27.2D, v14.2S, v1.2S
    smaddl x5, w4, w20, x5
    ext v26.16B, v14.16B, v14.16B, #8
    smaddl x4, w4, w17, x11
    smlal v24.2D, v14.2S, v2.2S
    smaddl x5, w10, w14, x5
    smlal2 v27.2D, v14.4S, v0.4S
    smaddl x11, w10, w20, x4
    ldp w4, w10, [x3, #80]
    smlal2 v24.2D, v14.4S, v1.4S
    smlal v27.2D, v15.2S, v0.2S
    smlal2 v21.2D, v26.4S, v1.4S
    ext v23.16B, v15.16B, v15.16B, #8
    smlal v24.2D, v15.2S, v1.2S
    smaddl x9, w4, w6, x9
    smlal2 v24.2D, v15.4S, v0.4S
    smaddl x7, w4, w15, x7
    smlal v24.2D, v16.2S, v0.2S
    smaddl x5, w4, w19, x5
    ext v29.16B, v16.16B, v16.16B, #8
    smlal2 v22.2D, v26.4S, v2.4S
    smaddl x4, w4, w14, x11
    ldp w17, w14, [x3, #8]
    smlal v21.2D, v26.2S, v1.2S
    smaddl x7, w10, w6, x7
    smlal v22.2D, v26.2S, v2.2S
    smaddl x5, w10, w15, x5
    smlal2 v21.2D, v23.4S, v0.4S
    smlal2 v22.2D, v23.4S, v1.4S
    smaddl x11, w10, w14, x9
    smlal v21.2D, v23.2S, v0.2S
    smaddl x10, w10, w19, x4
    ldp w4, w9, [x3, #96]
    smlal v22.2D, v23.2S, v1.2S
    smlal2 v22.2D, v29.4S, v0.4S
    smaddl x11, w4, w17, x11
    smaddl x7, w4, w14, x7
    smaddl x5, w4, w6, x5
    smaddl x4, w4, w15, x10
    smaddl x10, w9, w17, x7
    smaddl x5, w9, w14, x5
    str x10, [x0, #664]
    str q24, [x0, #224]
    smaddl x9, w9, w6, x4
    smlal v22.2D, v29.2S, v0.2S
    ldp w4, w7, [x3, #112]
    str q27, [x0, #192]
    str x11, [x0, #656]
    str q21, [x0, #208]
    smaddl x5, w4, w17, x5
    str q22, [x0, #240]
    smaddl x4, w4, w14, x9
    smaddl x8, w7, w17, x4
    str x5, [x0, #672]
    str x8, [x0, #680]
    ldp w4, w13, [x3, #136]
    smull v24.2D, v9.2S, v8.2S
    ext v31.16B, v12.16B, v12.16B, #8
    ldp w8, w16, [x3, #0]
    smull2 v22.2D, v18.4S, v8.4S
    smull2 v21.2D, v9.4S, v8.4S
    smull2 v27.2D, v19.4S, v8.4S
    smull x12, w8, w4
    smlal2 v24.2D, v9.4S, v7.4S
    smlal v24.2D, v10.2S, v7.2S
    smull x20, w8, w13
    ldp w15, w8, [x3, #120]
    smlal2 v24.2D, v10.4S, v6.4S
    smull x19, w16, w13
    smlal v24.2D, v11.2S, v6.2S
    smlal v27.2D, v19.2S, v8.2S
    smaddl x6, w16, w8, x12
    smlal2 v27.2D, v20.4S, v7.4S
    smaddl x12, w16, w4, x20
    ldp w5, w20, [x3, #16]
    smlal v27.2D, v20.2S, v7.2S
    smlal v21.2D, v10.2S, v8.2S
    smlal2 v21.2D, v10.4S, v7.4S
    smlal v21.2D, v11.2S, v7.2S
    smull x10, w5, w13
    smlal2 v21.2D, v11.4S, v6.4S
    smaddl x11, w5, w4, x19
    smlal v21.2D, v12.2S, v6.2S
    ldp w19, w14, [x3, #104]
    smlal v22.2D, v18.2S, v8.2S
    smaddl x6, w5, w15, x6
    smaddl x17, w5, w8, x12
    smlal2 v22.2D, v19.4S, v7.4S
    smaddl x5, w20, w8, x11
    smlal v22.2D, v19.2S, v7.2S
    smaddl x11, w20, w4, x10
    ldp w4, w10, [x3, #32]
    smlal2 v22.2D, v20.4S, v6.4S
    smaddl x9, w20, w14, x6
    smlal v22.2D, v20.2S, v6.2S
    smaddl x7, w20, w15, x17
    smlal2 v22.2D, v31.4S, v5.4S
    ldp w6, w17, [x3, #88]
    smlal2 v24.2D, v11.4S, v5.4S
    smaddl x5, w4, w15, x5
    smlal v24.2D, v12.2S, v5.2S
    smaddl x5, w10, w14, x5
    smaddl x9, w4, w19, x9
    smaddl x9, w10, w17, x9
    smaddl x7, w4, w14, x7
    smaddl x7, w10, w19, x7
    smlal2 v21.2D, v12.4S, v5.4S
    smaddl x4, w4, w8, x11
    smlal2 v27.2D, v31.4S, v6.4S
    smaddl x11, w10, w15, x4
    ldp w4, w10, [x3, #48]
    smlal2 v24.2D, v12.4S, v4.4S
    smlal v22.2D, v31.2S, v5.2S
    smlal v27.2D, v31.2S, v6.2S
    smlal v24.2D, v13.2S, v4.2S
    ext v31.16B, v13.16B, v13.16B, #8
    smlal v21.2D, v13.2S, v5.2S
    smaddl x9, w4, w6, x9
    smaddl x7, w4, w17, x7
    smlal2 v24.2D, v13.4S, v3.4S
    smaddl x5, w4, w19, x5
    smlal2 v21.2D, v13.4S, v4.4S
    smaddl x4, w4, w14, x11
    ldp w15, w14, [x3, #72]
    smlal v24.2D, v14.2S, v3.2S
    ext v26.16B, v14.16B, v14.16B, #8
    smaddl x7, w10, w6, x7
    smlal v21.2D, v14.2S, v4.2S
    smaddl x5, w10, w17, x5
    smlal2 v22.2D, v31.4S, v4.4S
    smlal2 v24.2D, v14.4S, v2.4S
    smaddl x11, w10, w19, x4
    smlal2 v21.2D, v14.4S, v3.4S
    smaddl x9, w10, w14, x9
    ldp w4, w10, [x3, #64]
    smlal2 v27.2D, v31.4S, v5.4S
    smlal v22.2D, v31.2S, v4.2S
    smlal v27.2D, v31.2S, v5.2S
    smaddl x9, w4, w15, x9
    smlal2 v22.2D, v26.4S, v3.4S
    smaddl x7, w4, w14, x7
    smlal2 v27.2D, v26.4S, v4.4S
    smaddl x5, w4, w6, x5
    smlal v22.2D, v26.2S, v3.2S
    smaddl x4, w4, w17, x11
    ldp w20, w17, [x3, #56]
    smlal v27.2D, v26.2S, v4.2S
    smaddl x7, w10, w15, x7
    smaddl x5, w10, w14, x5
    smaddl x11, w10, w6, x4
    smaddl x9, w10, w17, x9
    ldp w4, w10, [x3, #80]
    smaddl x9, w4, w20, x9
    smaddl x7, w4, w17, x7
    smaddl x5, w4, w15, x5
    smaddl x4, w4, w14, x11
    ldp w19, w14, [x3, #40]
    smaddl x7, w10, w20, x7
    smaddl x5, w10, w17, x5
    smlal v24.2D, v15.2S, v2.2S
    ext v23.16B, v15.16B, v15.16B, #8
    smaddl x11, w10, w15, x4
    smlal v21.2D, v15.2S, v3.2S
    smlal2 v24.2D, v15.4S, v1.4S
    ldp w6, w15, [x3, #24]
    smaddl x9, w10, w14, x9
    ldp w4, w10, [x3, #96]
    smlal2 v22.2D, v23.4S, v2.4S
    smlal2 v21.2D, v15.4S, v2.4S
    ext v29.16B, v16.16B, v16.16B, #8
    smlal v24.2D, v16.2S, v1.2S
    smlal v21.2D, v16.2S, v2.2S
    smaddl x9, w4, w19, x9
    smlal2 v24.2D, v16.4S, v0.4S
    smaddl x9, w10, w15, x9
    smlal2 v21.2D, v16.4S, v1.4S
    smaddl x7, w4, w14, x7
    smlal2 v27.2D, v23.4S, v3.4S
    smlal v24.2D, v17.2S, v0.2S
    smaddl x5, w4, w20, x5
    ext v25.16B, v17.16B, v17.16B, #8
    smaddl x4, w4, w17, x11
    smlal v21.2D, v17.2S, v1.2S
    smaddl x7, w10, w19, x7
    smlal2 v21.2D, v17.4S, v0.4S
    smlal v22.2D, v23.2S, v2.2S
    smaddl x5, w10, w14, x5
    smlal v27.2D, v23.2S, v3.2S
    smaddl x11, w10, w20, x4
    ldp w4, w10, [x3, #112]
    smlal2 v22.2D, v29.4S, v1.4S
    smlal2 v27.2D, v29.4S, v2.4S
    smlal v22.2D, v29.2S, v1.2S
    smaddl x9, w4, w6, x9
    smlal v27.2D, v29.2S, v2.2S
    smaddl x7, w4, w15, x7
    smlal2 v22.2D, v25.4S, v0.4S
    smaddl x5, w4, w19, x5
    smlal2 v27.2D, v25.4S, v1.4S
    smaddl x4, w4, w14, x11
    ldp w17, w14, [x3, #8]
    smlal v22.2D, v25.2S, v0.2S
    smaddl x7, w10, w6, x7
    smaddl x5, w10, w15, x5
    smaddl x11, w10, w19, x4
    smaddl x9, w10, w14, x9
    ldp w4, w10, [x3, #128]
    smlal v27.2D, v25.2S, v1.2S
    str q24, [x0, #256]
    str q22, [x0, #272]
    str q21, [x0, #288]
    smaddl x9, w4, w17, x9
    smaddl x7, w4, w14, x7
    str q27, [x0, #304]
    str x9, [x0, #688]
    smaddl x5, w4, w6, x5
    smaddl x4, w4, w15, x11
    smaddl x7, w10, w17, x7
    smaddl x5, w10, w14, x5
    smaddl x4, w10, w6, x4
    str x7, [x0, #696]
    str x5, [x0, #704]
    str x4, [x0, #712]
    ldp w8, w16, [x3, #16]
    ldp w8, w13, [x3, #136]
    smull2 v22.2D, v10.4S, v8.4S
    ldp w4, w12, [x3, #32]
    smull2 v24.2D, v20.4S, v8.4S
    ldp w19, w15, [x3, #120]
    smull2 v21.2D, v11.4S, v8.4S
    smull x20, w16, w13
    smlal v22.2D, v11.2S, v8.2S
    ext v31.16B, v12.16B, v12.16B, #8
    smlal2 v22.2D, v11.4S, v7.4S
    smull x6, w4, w13
    smaddl x20, w4, w8, x20
    smlal v24.2D, v20.2S, v8.2S
    ldp w4, w10, [x3, #48]
    smaddl x17, w12, w15, x20
    smlal v22.2D, v12.2S, v7.2S
    smaddl x14, w12, w8, x6
    smlal2 v22.2D, v12.4S, v6.4S
    smlal v22.2D, v13.2S, v6.2S
    smull x11, w12, w13
    smaddl x7, w4, w19, x17
    smlal2 v24.2D, v31.4S, v7.4S
    smaddl x9, w4, w15, x14
    smlal v21.2D, v12.2S, v8.2S
    ldp w6, w14, [x3, #104]
    smaddl x5, w4, w8, x11
    smull2 v27.2D, v31.4S, v8.4S
    smull x4, w4, w13
    smlal v24.2D, v31.2S, v7.2S
    smaddl x9, w10, w19, x9
    smlal2 v21.2D, v12.4S, v7.4S
    smaddl x7, w10, w14, x7
    smlal v21.2D, v13.2S, v7.2S
    smaddl x5, w10, w15, x5
    smlal v27.2D, v31.2S, v8.2S
    ext v31.16B, v13.16B, v13.16B, #8
    smaddl x11, w10, w8, x4
    ldp w4, w10, [x3, #64]
    smlal2 v24.2D, v31.4S, v6.4S
    smlal2 v27.2D, v31.4S, v7.4S
    smaddl x9, w4, w14, x9
    ext v23.16B, v15.16B, v15.16B, #8
    smlal2 v21.2D, v13.4S, v6.4S
    ext v26.16B, v14.16B, v14.16B, #8
    smaddl x7, w4, w6, x7
    smlal v21.2D, v14.2S, v6.2S
    smlal2 v21.2D, v14.4S, v5.4S
    smaddl x5, w4, w19, x5
    smlal v21.2D, v15.2S, v5.2S
    smaddl x4, w4, w15, x11
    ldp w15, w17, [x3, #88]
    smaddl x11, w10, w19, x4
    smlal v24.2D, v31.2S, v6.2S
    smaddl x5, w10, w14, x5
    smlal2 v24.2D, v26.4S, v5.4S
    smlal v24.2D, v26.2S, v5.2S
    smaddl x9, w10, w6, x9
    smaddl x7, w10, w17, x7
    smlal v27.2D, v31.2S, v7.2S
    ldp w4, w10, [x3, #80]
    smlal2 v27.2D, v26.4S, v6.4S
    smlal v27.2D, v26.2S, v6.2S
    smlal2 v24.2D, v23.4S, v4.4S
    smaddl x9, w4, w17, x9
    smlal2 v27.2D, v23.4S, v5.4S
    smaddl x7, w4, w15, x7
    smlal v24.2D, v23.2S, v4.2S
    smlal2 v22.2D, v13.4S, v5.4S
    smaddl x5, w4, w6, x5
    smaddl x4, w4, w14, x11
    ldp w20, w14, [x3, #72]
    smlal v22.2D, v14.2S, v5.2S
    smaddl x11, w10, w6, x4
    ldp w19, w6, [x3, #56]
    smlal2 v22.2D, v14.4S, v4.4S
    smaddl x9, w10, w15, x9
    smlal v22.2D, v15.2S, v4.2S
    smaddl x5, w10, w17, x5
    smlal2 v22.2D, v15.4S, v3.4S
    smaddl x7, w10, w14, x7
    ldp w4, w10, [x3, #96]
    smaddl x9, w4, w14, x9
    smaddl x5, w4, w15, x5
    ext v29.16B, v16.16B, v16.16B, #8
    smlal v27.2D, v23.2S, v5.2S
    smaddl x5, w10, w14, x5
    smlal v22.2D, v16.2S, v3.2S
    smaddl x7, w4, w20, x7
    smlal2 v22.2D, v16.4S, v2.4S
    smaddl x7, w10, w6, x7
    smlal2 v24.2D, v29.4S, v3.4S
    smaddl x4, w4, w17, x11
    smlal2 v21.2D, v15.4S, v4.4S
    smaddl x9, w10, w20, x9
    smlal v21.2D, v16.2S, v4.2S
    smlal2 v21.2D, v16.4S, v3.4S
    smaddl x10, w10, w15, x4
    ldp w4, w11, [x3, #112]
    ldp w15, w17, [x3, #40]
    smlal v22.2D, v17.2S, v2.2S
    ext v25.16B, v17.16B, v17.16B, #8
    smlal v21.2D, v17.2S, v3.2S
    smlal2 v22.2D, v17.4S, v1.4S
    smaddl x7, w4, w19, x7
    smlal2 v21.2D, v17.4S, v2.4S
    smaddl x5, w4, w20, x5
    smlal2 v27.2D, v29.4S, v4.4S
    smaddl x9, w4, w6, x9
    smlal v24.2D, v29.2S, v3.2S
    smaddl x4, w4, w14, x10
    smlal v27.2D, v29.2S, v4.2S
    smaddl x10, w11, w19, x9
    smlal2 v24.2D, v25.4S, v2.4S
    smaddl x9, w11, w6, x5
    smlal2 v27.2D, v25.4S, v3.4S
    smaddl x5, w11, w20, x4
    ldp w4, w14, [x3, #128]
    smlal v24.2D, v25.2S, v2.2S
    smaddl x7, w11, w17, x7
    smlal v27.2D, v25.2S, v3.2S
    smaddl x7, w4, w15, x7
    smaddl x11, w4, w17, x10
    smaddl x10, w4, w19, x9
    smaddl x9, w4, w6, x5
    ldp w5, w4, [x3, #24]
    smaddl x8, w14, w19, x9
    str q22, [x0, #320]
    str q24, [x0, #336]
    smaddl x5, w14, w15, x11
    str q21, [x0, #352]
    str q27, [x0, #368]
    str x8, [x0, #744]
    smaddl x7, w14, w4, x7
    str x5, [x0, #728]
    smaddl x4, w14, w17, x10
    str x7, [x0, #720]
    str x4, [x0, #736]
    ldp w8, w16, [x3, #48]
    ldp w8, w13, [x3, #136]
    smull2 v22.2D, v12.4S, v8.4S
    ext v28.16B, v14.16B, v14.16B, #8
    ldp w4, w20, [x3, #64]
    ext v31.16B, v13.16B, v13.16B, #8
    smull2 v21.2D, v13.4S, v8.4S
    smull x12, w16, w13
    smlal v22.2D, v13.2S, v8.2S
    smlal2 v22.2D, v13.4S, v7.4S
    smull x6, w4, w13
    smaddl x19, w4, w8, x12
    smull2 v27.2D, v28.4S, v8.4S
    ldp w12, w15, [x3, #120]
    smaddl x14, w20, w8, x6
    ldp w4, w10, [x3, #80]
    smlal v21.2D, v14.2S, v8.2S
    smlal2 v21.2D, v14.4S, v7.4S
    smull x11, w20, w13
    smull2 v24.2D, v31.4S, v8.4S
    smaddl x17, w20, w15, x19
    smlal v22.2D, v14.2S, v7.2S
    smaddl x7, w4, w12, x17
    smlal2 v22.2D, v14.4S, v6.4S
    smaddl x9, w4, w15, x14
    ldp w20, w14, [x3, #104]
    smlal v24.2D, v31.2S, v8.2S
    smaddl x5, w4, w8, x11
    smlal2 v24.2D, v28.4S, v7.4S
    smull x4, w4, w13
    smlal v24.2D, v28.2S, v7.2S
    smaddl x9, w10, w12, x9
    smlal v27.2D, v28.2S, v8.2S
    smaddl x11, w10, w8, x4
    smaddl x7, w10, w14, x7
    ext v26.16B, v15.16B, v15.16B, #8
    smlal v22.2D, v15.2S, v6.2S
    smlal v21.2D, v15.2S, v7.2S
    smaddl x5, w10, w15, x5
    ldp w4, w10, [x3, #96]
    ldp w19, w6, [x3, #88]
    smlal2 v22.2D, v15.4S, v5.4S
    smlal2 v21.2D, v15.4S, v6.4S
    smlal v22.2D, v16.2S, v5.2S
    ext v23.16B, v16.16B, v16.16B, #8
    smaddl x7, w4, w20, x7
    smlal v21.2D, v16.2S, v6.2S
    smlal2 v24.2D, v26.4S, v6.4S
    smaddl x9, w4, w14, x9
    smaddl x5, w4, w12, x5
    smlal2 v27.2D, v26.4S, v7.4S
    smaddl x4, w4, w15, x11
    smlal v24.2D, v26.2S, v6.2S
    smaddl x7, w10, w6, x7
    smlal v27.2D, v26.2S, v7.2S
    smaddl x9, w10, w20, x9
    smlal2 v24.2D, v23.4S, v5.4S
    smaddl x5, w10, w14, x5
    smlal2 v27.2D, v23.4S, v6.4S
    smaddl x10, w10, w12, x4
    ldp w4, w11, [x3, #112]
    smaddl x5, w4, w20, x5
    ext v29.16B, v17.16B, v17.16B, #8
    ldp w15, w17, [x3, #72]
    smlal2 v22.2D, v16.4S, v4.4S
    smlal v22.2D, v17.2S, v4.2S
    smaddl x9, w4, w6, x9
    smlal2 v21.2D, v16.4S, v5.4S
    smaddl x7, w4, w19, x7
    smaddl x4, w4, w14, x10
    smlal2 v22.2D, v17.4S, v3.4S
    smaddl x10, w11, w19, x9
    smlal v27.2D, v23.2S, v6.2S
    smlal2 v27.2D, v29.4S, v5.4S
    smaddl x9, w11, w6, x5
    smaddl x5, w11, w20, x4
    ldp w4, w14, [x3, #128]
    smlal v24.2D, v23.2S, v5.2S
    str q22, [x0, #384]
    smaddl x7, w11, w17, x7
    smlal2 v24.2D, v29.4S, v4.4S
    smlal v24.2D, v29.2S, v4.2S
    smlal v27.2D, v29.2S, v5.2S
    smaddl x7, w4, w15, x7
    smlal v21.2D, v17.2S, v5.2S
    smaddl x11, w4, w17, x10
    smlal2 v21.2D, v17.4S, v4.4S
    smaddl x10, w4, w19, x9
    smaddl x9, w4, w6, x5
    ldp w5, w4, [x3, #56]
    smaddl x8, w14, w19, x9
    smaddl x5, w14, w15, x11
    str q27, [x0, #432]
    str q24, [x0, #400]
    smaddl x7, w14, w4, x7
    str q21, [x0, #416]
    str x5, [x0, #760]
    str x8, [x0, #776]
    smaddl x4, w14, w17, x10
    str x7, [x0, #752]
    str x4, [x0, #768]
    ldp w8, w16, [x3, #80]
    ldp w10, w8, [x3, #136]
    smull2 v22.2D, v14.4S, v8.4S
    ext v31.16B, v16.16B, v16.16B, #8
    ldp w15, w13, [x3, #96]
    ext v21.16B, v15.16B, v15.16B, #8
    smull2 v24.2D, v21.4S, v8.4S
    smull x12, w16, w8
    smlal v22.2D, v15.2S, v8.2S
    smlal2 v22.2D, v15.4S, v7.4S
    smull x11, w13, w8
    smaddl x16, w15, w10, x12
    smlal v22.2D, v16.2S, v7.2S
    smull x12, w15, w8
    ldp w20, w15, [x3, #120]
    smlal v24.2D, v21.2S, v8.2S
    smull2 v21.2D, v15.4S, v8.4S
    smaddl x17, w13, w10, x12
    ldp w12, w6, [x3, #112]
    smaddl x16, w13, w15, x16
    smlal2 v22.2D, v16.4S, v6.4S
    ext v28.16B, v17.16B, v17.16B, #8
    smaddl x14, w12, w20, x16
    smlal v22.2D, v17.2S, v6.2S
    smull x16, w12, w8
    smlal v21.2D, v16.2S, v8.2S
    smlal2 v21.2D, v16.4S, v7.4S
    smaddl x13, w12, w15, x17
    smaddl x17, w12, w10, x11
    ldp w5, w11, [x3, #104]
    smlal2 v24.2D, v31.4S, v7.4S
    smaddl x8, w6, w10, x16
    smull2 v27.2D, v31.4S, v8.4S
    ldp w12, w10, [x3, #128]
    smlal v24.2D, v31.2S, v7.2S
    smaddl x19, w6, w20, x13
    smaddl x13, w6, w15, x17
    smaddl x14, w6, w11, x14
    smaddl x4, w12, w15, x8
    smlal2 v22.2D, v17.4S, v5.4S
    smaddl x9, w12, w20, x13
    ldp w13, w7, [x3, #88]
    smlal v27.2D, v31.2S, v8.2S
    smaddl x17, w12, w5, x14
    smlal2 v24.2D, v28.4S, v6.4S
    smaddl x14, w12, w11, x19
    smlal v24.2D, v28.2S, v6.2S
    str q22, [x0, #448]
    smaddl x5, w10, w5, x14
    smlal v21.2D, v17.2S, v7.2S
    smaddl x13, w10, w7, x17
    smlal2 v21.2D, v17.4S, v6.4S
    str x5, [x0, #792]
    smaddl x16, w10, w20, x4
    smlal2 v27.2D, v28.4S, v7.4S
    smlal v27.2D, v28.2S, v7.2S
    smaddl x15, w10, w11, x9
    str x13, [x0, #784]
    str q24, [x0, #464]
    str q27, [x0, #496]
    str x16, [x0, #808]
    str q21, [x0, #480]
    str x15, [x0, #800]
    ldp w8, w16, [x3, #112]
    ldp w6, w8, [x3, #136]
    smull2 v22.2D, v16.4S, v8.4S
    ldp w12, w15, [x3, #128]
    ext v21.16B, v17.16B, v17.16B, #8
    smull x16, w16, w8
    smlal v22.2D, v17.2S, v8.2S
    smaddl x20, w12, w6, x16
    smull2 v24.2D, v21.4S, v8.4S
    ldp w17, w13, [x3, #120]
    smlal2 v22.2D, v17.4S, v7.4S
    smull x19, w12, w8
    smaddl x12, w15, w13, x20
    smlal v24.2D, v21.2S, v8.2S
    smaddl x20, w15, w6, x19
    smull2 v27.2D, v17.4S, v8.4S
    str q22, [x0, #512]
    str x12, [x0, #816]
    str q24, [x0, #528]
    smull x19, w15, w8
    str x20, [x0, #824]
    str q27, [x0, #544]
    str x19, [x0, #832]
    ldp d14, d15, [sp, #64]
    ldp d12, d13, [sp, #48]
    ldp d10, d11, [sp, #32]
    ldp d8, d9, [sp, #16]
    ldp x19, x20, [sp], #224
    ret
.size .Lwide16384_pinned8192_wk_raw_streams, .-.Lwide16384_pinned8192_wk_raw_streams
.p2align 6
.type .Lwide16384_pinned8192_wk_fused_short9, %function
.Lwide16384_pinned8192_wk_fused_short9:
    mov x4, xzr
    mov x6, xzr
    add x5, x0, #560
    movi v17.2d, #0
    movi v18.2d, #0
    ldr q0, [x2, #0]
    ldr q1, [x2, #16]
    ldr q2, [x2, #32]
    ldr q19, [x1, #32]
    ldr q20, [x1, #48]
    ldr q3, [x2, #48]
    ldr q4, [x2, #64]
    ldr q5, [x2, #80]
    ldr q21, [x1, #80]
    ldr q22, [x1, #96]
    ldr q6, [x2, #96]
    ldr q16, [x2, #128]
    ldr q7, [x2, #112]
    ldr q23, [x1, #0]
    ldr d24, [x3, #144]
    ldr d25, [x3, #168]
    ldp w10, w11, [x3, #24]
    ldp w7, w8, [x3, #0]
    smull v26.2d, v23.2s, v1.2s
    sub x12, x11, x10
    smull2 v18.2d, v23.4s, v1.4s
    sub x9, x8, x7
    smull v25.2d, v24.2s, v25.2s
    smull x10, w7, w10
    smull x6, w8, w11
    smull x11, w9, w12
    ldr d27, [x3, #152]
    ldp w12, w13, [x3, #8]
    smull v28.2d, v23.2s, v0.2s
    smull2 v23.2d, v23.4s, v0.4s
    sub x14, x13, x12
    smull v24.2d, v24.2s, v27.2s
    smull x7, w7, w12
    smull x9, w9, w14
    smull x8, w8, w13
    ldr q29, [x1, #16]
    ldr d30, [x3, #160]
    ldp w17, w15, [x3, #16]
    smlal v26.2d, v29.2s, v0.2s
    smlal v25.2d, v30.2s, v27.2s
    add v27.2d, v28.2d, v17.2d
    add v28.2d, v28.2d, v23.2d
    smlal2 v18.2d, v29.4s, v0.4s
    sub x16, x15, x17
    smaddl x10, w17, w12, x10
    smaddl x11, w16, w14, x11
    smaddl x6, w15, w13, x6
    sub v24.2d, v28.2d, v24.2d
    stp q27, q24, [x0, #0]
    add x13, x7, x8
    add v23.2d, v26.2d, v23.2d
    add x14, x7, x4
    add v26.2d, v26.2d, v18.2d
    sub x9, x13, x9
    add x7, x10, x8
    add x8, x10, x6
    sub v25.2d, v26.2d, v25.2d
    stp x14, x9, [x5, #0]
    stp q23, q25, [x0, #32]
    sub x8, x8, x11
    stp x7, x8, [x5, #16]
    ldr d24, [x3, #144]
    ldr q23, [x1, #0]
    ldp w7, w8, [x3, #0]
    ldp w10, w11, [x3, #56]
    ldr d27, [x3, #184]
    ldp w12, w13, [x3, #40]
    ldr d25, [x3, #200]
    smull v26.2d, v23.2s, v3.2s
    smull2 v17.2d, v23.4s, v3.4s
    sub x9, x8, x7
    smull x4, w8, w11
    smull v28.2d, v23.2s, v2.2s
    sub x17, x11, x10
    smull x10, w7, w10
    sub x14, x13, x12
    smull v25.2d, v24.2s, v25.2s
    smull x11, w9, w17
    smull2 v23.2d, v23.4s, v2.4s
    smull v24.2d, v24.2s, v27.2s
    smull x7, w7, w12
    smull x8, w8, w13
    ldp w15, w16, [x3, #16]
    ldr d31, [x3, #160]
    smull x9, w9, w14
    ldr q30, [x1, #16]
    smlal v25.2d, v31.2s, v27.2s
    smaddl x4, w16, w13, x4
    sub x17, x16, x15
    ldr d27, [x3, #168]
    smlal2 v23.2d, v30.4s, v1.4s
    smaddl x10, w15, w12, x10
    ldp w12, w13, [x3, #24]
    smlal v28.2d, v30.2s, v1.2s
    smaddl x11, w17, w14, x11
    smlal v26.2d, v30.2s, v2.2s
    smlal v24.2d, v31.2s, v27.2s
    smlal2 v17.2d, v30.4s, v2.4s
    sub x14, x13, x12
    smaddl x7, w15, w12, x7
    smaddl x8, w16, w13, x8
    smaddl x9, w17, w14, x9
    ldr d29, [x3, #176]
    smlal v25.2d, v29.2s, v27.2s
    ldp w16, w15, [x3, #32]
    smlal2 v17.2d, v19.4s, v1.4s
    ldr d27, [x3, #152]
    smlal2 v23.2d, v19.4s, v0.4s
    smlal v26.2d, v19.2s, v1.2s
    smaddl x10, w16, w12, x10
    sub x17, x15, x16
    smlal v28.2d, v19.2s, v0.2s
    smlal v24.2d, v29.2s, v27.2s
    smaddl x4, w15, w13, x4
    ldp w12, w13, [x3, #8]
    smaddl x11, w17, w14, x11
    smaddl x8, w15, w13, x8
    sub x14, x13, x12
    smaddl x7, w16, w12, x7
    smaddl x9, w17, w14, x9
    ldr d29, [x3, #192]
    ldp w15, w16, [x3, #48]
    sub x17, x16, x15
    smlal v26.2d, v20.2s, v0.2s
    smlal2 v17.2d, v20.4s, v0.4s
    smaddl x10, w15, w12, x10
    smaddl x11, w17, w14, x11
    add v31.2d, v28.2d, v18.2d
    add v28.2d, v28.2d, v23.2d
    smlal v25.2d, v29.2s, v27.2s
    add x12, x7, x6
    add x7, x7, x8
    smaddl x4, w16, w13, x4
    sub v24.2d, v28.2d, v24.2d
    add v23.2d, v26.2d, v23.2d
    sub x7, x7, x9
    add v28.2d, v26.2d, v17.2d
    stp x12, x7, [x5, #32]
    stp q31, q24, [x0, #64]
    sub v24.2d, v28.2d, v25.2d
    stp q23, q24, [x0, #96]
    add x7, x10, x8
    add x8, x10, x4
    sub x8, x8, x11
    stp x7, x8, [x5, #48]
    ldr d24, [x3, #144]
    ldr q28, [x1, #0]
    ldp w12, w13, [x3, #72]
    ldp w7, w17, [x3, #0]
    ldr q29, [x1, #16]
    ldr d30, [x3, #160]
    ldr d25, [x3, #232]
    ldp w10, w11, [x3, #88]
    smull2 v23.2d, v28.4s, v4.4s
    ldr d27, [x3, #216]
    sub x14, x13, x12
    smull2 v18.2d, v28.4s, v5.4s
    sub x15, x17, x7
    smull x8, w17, w13
    smull x9, w15, w14
    smull v26.2d, v28.2s, v5.2s
    smull v28.2d, v28.2s, v4.2s
    smull x6, w17, w11
    sub x16, x11, x10
    smull x11, w15, w16
    smull v25.2d, v24.2s, v25.2s
    smull v24.2d, v24.2s, v27.2s
    smull x10, w7, w10
    smull x7, w7, w12
    ldp w15, w16, [x3, #16]
    sub x17, x16, x15
    smlal v26.2d, v29.2s, v4.2s
    smlal2 v18.2d, v29.4s, v4.4s
    smlal v25.2d, v30.2s, v27.2s
    smaddl x10, w15, w12, x10
    smaddl x6, w16, w13, x6
    ldp w12, w13, [x3, #56]
    smlal2 v23.2d, v29.4s, v3.4s
    ldr d31, [x3, #200]
    smaddl x11, w17, w14, x11
    smlal v28.2d, v29.2s, v3.2s
    ldr d29, [x3, #176]
    smlal2 v18.2d, v19.4s, v3.4s
    ldr d27, [x3, #184]
    smlal v28.2d, v19.2s, v2.2s
    sub x14, x13, x12
    smlal v24.2d, v30.2s, v31.2s
    smaddl x8, w16, w13, x8
    smlal v25.2d, v29.2s, v31.2s
    smaddl x7, w15, w12, x7
    ldp w15, w16, [x3, #32]
    smaddl x9, w17, w14, x9
    smlal v26.2d, v19.2s, v3.2s
    smaddl x10, w15, w12, x10
    sub x17, x16, x15
    smaddl x6, w16, w13, x6
    ldp w12, w13, [x3, #40]
    smaddl x11, w17, w14, x11
    sub x14, x13, x12
    smlal2 v23.2d, v19.4s, v2.4s
    smlal v24.2d, v29.2s, v27.2s
    smaddl x7, w15, w12, x7
    smaddl x8, w16, w13, x8
    smaddl x9, w17, w14, x9
    ldr d29, [x3, #192]
    ldp w16, w15, [x3, #48]
    ldr d31, [x3, #168]
    smlal2 v23.2d, v20.4s, v1.4s
    ldr d30, [x3, #208]
    smlal v25.2d, v29.2s, v27.2s
    smlal v28.2d, v20.2s, v1.2s
    smlal v26.2d, v20.2s, v2.2s
    smlal v24.2d, v29.2s, v31.2s
    ldr q29, [x1, #64]
    smaddl x6, w15, w13, x6
    ldp w17, w13, [x3, #24]
    smaddl x12, w16, w12, x10
    sub x10, x15, x16
    smlal2 v18.2d, v20.4s, v2.4s
    smaddl x11, w10, w14, x11
    smlal v25.2d, v30.2s, v31.2s
    smaddl x7, w16, w17, x7
    smlal v26.2d, v29.2s, v1.2s
    sub x14, x13, x17
    smaddl x8, w15, w13, x8
    smlal2 v18.2d, v29.4s, v1.4s
    ldp w15, w16, [x3, #64]
    smaddl x9, w10, w14, x9
    smaddl x10, w15, w17, x12
    sub x17, x16, x15
    smaddl x6, w16, w13, x6
    smaddl x11, w17, w14, x11
    ldr d27, [x3, #152]
    ldp w12, w13, [x3, #8]
    sub x14, x13, x12
    smlal v28.2d, v29.2s, v0.2s
    smaddl x15, w15, w12, x7
    add v31.2d, v28.2d, v17.2d
    smlal2 v23.2d, v29.4s, v0.4s
    ldr d29, [x3, #224]
    smaddl x9, w17, w14, x9
    ldp w17, w7, [x3, #80]
    smlal v26.2d, v21.2s, v0.2s
    smaddl x8, w16, w13, x8
    smlal v24.2d, v30.2s, v27.2s
    add x16, x15, x4
    smlal2 v18.2d, v21.4s, v0.4s
    smlal v25.2d, v29.2s, v27.2s
    add x15, x15, x8
    add v28.2d, v28.2d, v23.2d
    sub x15, x15, x9
    add v23.2d, v26.2d, v23.2d
    smaddl x10, w17, w12, x10
    stp x16, x15, [x5, #64]
    sub v24.2d, v28.2d, v24.2d
    sub x17, x7, x17
    smaddl x6, w7, w13, x6
    smaddl x11, w17, w14, x11
    stp q31, q24, [x0, #128]
    add v24.2d, v26.2d, v18.2d
    sub v24.2d, v24.2d, v25.2d
    stp q23, q24, [x0, #160]
    add x7, x10, x8
    add x8, x10, x6
    sub x8, x8, x11
    stp x7, x8, [x5, #80]
    ldr q31, [x1, #0]
    ldr d28, [x3, #144]
    ldp w14, w9, [x3, #120]
    ldp w7, w8, [x3, #0]
    ldp w15, w16, [x3, #16]
    ldp w17, w11, [x3, #104]
    ldr q29, [x1, #16]
    ldr d25, [x3, #264]
    ldr d30, [x3, #160]
    ldr d27, [x3, #248]
    smull2 v17.2d, v31.4s, v7.4s
    smull2 v23.2d, v31.4s, v6.4s
    sub x10, x8, x7
    smull x4, w8, w9
    sub x12, x9, x14
    smull x13, w10, w12
    smull v26.2d, v31.2s, v7.2s
    sub x12, x11, x17
    smull x9, w10, w12
    smull v25.2d, v28.2s, v25.2s
    smlal2 v17.2d, v29.4s, v6.4s
    smull x8, w8, w11
    smaddl x4, w16, w11, x4
    smull v24.2d, v28.2s, v27.2s
    smlal v25.2d, v30.2s, v27.2s
    smull x11, w7, w14
    smull v28.2d, v31.2s, v6.2s
    smull x7, w7, w17
    smaddl x10, w15, w17, x11
    sub x17, x16, x15
    smlal v26.2d, v29.2s, v6.2s
    smaddl x11, w17, w12, x13
    ldr d27, [x3, #232]
    ldp w12, w13, [x3, #88]
    sub x14, x13, x12
    smlal v28.2d, v29.2s, v5.2s
    smlal2 v23.2d, v29.4s, v5.4s
    smlal v24.2d, v30.2s, v27.2s
    smaddl x7, w15, w12, x7
    smaddl x8, w16, w13, x8
    ldp w16, w15, [x3, #32]
    smaddl x9, w17, w14, x9
    smlal v26.2d, v19.2s, v5.2s
    ldr d31, [x3, #176]
    smlal2 v17.2d, v19.4s, v5.4s
    ldr d29, [x3, #192]
    ldr d30, [x3, #216]
    smlal v26.2d, v20.2s, v4.2s
    smlal2 v17.2d, v20.4s, v4.4s
    smaddl x12, w16, w12, x10
    ldp w10, w17, [x3, #72]
    smlal v25.2d, v31.2s, v27.2s
    ldr d27, [x3, #200]
    smlal v25.2d, v29.2s, v30.2s
    smaddl x4, w15, w13, x4
    sub x13, x15, x16
    smlal v24.2d, v31.2s, v30.2s
    smaddl x11, w13, w14, x11
    smlal v28.2d, v19.2s, v4.2s
    smlal2 v23.2d, v19.4s, v4.4s
    sub x14, x17, x10
    smaddl x8, w15, w17, x8
    smaddl x7, w16, w10, x7
    ldp w15, w16, [x3, #48]
    smaddl x9, w13, w14, x9
    smaddl x10, w15, w10, x12
    ldp w12, w13, [x3, #56]
    smaddl x4, w16, w17, x4
    sub x17, x16, x15
    smaddl x11, w17, w14, x11
    sub x14, x13, x12
    smlal v28.2d, v20.2s, v3.2s
    smlal2 v23.2d, v20.4s, v3.4s
    smlal v24.2d, v29.2s, v27.2s
    smaddl x7, w15, w12, x7
    smaddl x8, w16, w13, x8
    smaddl x9, w17, w14, x9
    ldr q29, [x1, #64]
    ldr d30, [x3, #208]
    ldp w16, w15, [x3, #64]
    ldr d31, [x3, #184]
    smlal2 v23.2d, v29.4s, v2.4s
    smlal2 v23.2d, v21.4s, v1.4s
    smlal v25.2d, v30.2s, v27.2s
    ldr d27, [x3, #168]
    smlal2 v17.2d, v29.4s, v3.4s
    smaddl x4, w15, w13, x4
    ldp w13, w17, [x3, #40]
    smlal v28.2d, v29.2s, v2.2s
    smlal v26.2d, v29.2s, v3.2s
    smaddl x12, w16, w12, x10
    sub x10, x15, x16
    smlal v26.2d, v21.2s, v2.2s
    smaddl x11, w10, w14, x11
    smlal2 v17.2d, v21.4s, v2.4s
    sub x14, x17, x13
    smlal v24.2d, v30.2s, v31.2s
    smaddl x7, w16, w13, x7
    ldr d30, [x3, #224]
    smaddl x8, w15, w17, x8
    ldp w15, w16, [x3, #80]
    smaddl x9, w10, w14, x9
    smlal v24.2d, v30.2s, v27.2s
    smaddl x10, w15, w13, x12
    ldp w12, w13, [x3, #24]
    smlal v25.2d, v30.2s, v31.2s
    smaddl x4, w16, w17, x4
    sub x17, x16, x15
    smaddl x11, w17, w14, x11
    sub x14, x13, x12
    smlal v28.2d, v21.2s, v1.2s
    smaddl x7, w15, w12, x7
    smaddl x8, w16, w13, x8
    smaddl x9, w17, w14, x9
    ldr d29, [x3, #240]
    ldp w15, w16, [x3, #96]
    sub x17, x16, x15
    smlal v26.2d, v22.2s, v1.2s
    smaddl x10, w15, w12, x10
    ldr d31, [x3, #152]
    smlal v25.2d, v29.2s, v27.2s
    ldr d27, [x3, #256]
    smaddl x4, w16, w13, x4
    ldr q30, [x1, #112]
    smlal v28.2d, v22.2s, v0.2s
    ldp w13, w12, [x3, #8]
    smlal2 v23.2d, v22.4s, v0.4s
    smaddl x11, w17, w14, x11
    smlal2 v17.2d, v22.4s, v1.4s
    smlal v25.2d, v27.2s, v31.2s
    smaddl x14, w15, w13, x7
    ldp w15, w7, [x3, #112]
    add v27.2d, v28.2d, v18.2d
    smlal v24.2d, v29.2s, v31.2s
    smaddl x8, w16, w12, x8
    smlal v26.2d, v30.2s, v0.2s
    add v28.2d, v28.2d, v23.2d
    smlal2 v17.2d, v30.4s, v0.4s
    sub x16, x12, x13
    smaddl x9, w17, w16, x9
    add x17, x14, x6
    smaddl x4, w7, w12, x4
    sub x12, x7, x15
    sub v24.2d, v28.2d, v24.2d
    add x14, x14, x8
    sub x7, x14, x9
    smaddl x11, w12, w16, x11
    stp q27, q24, [x0, #192]
    smaddl x10, w15, w13, x10
    stp x17, x7, [x5, #96]
    add v23.2d, v26.2d, v23.2d
    add v24.2d, v26.2d, v17.2d
    sub v24.2d, v24.2d, v25.2d
    stp q23, q24, [x0, #224]
    add x7, x10, x8
    add x8, x10, x4
    sub x8, x8, x11
    stp x7, x8, [x5, #112]
    ldr q31, [x1, #16]
    ldr q23, [x1, #0]
    ldp w10, w14, [x3, #136]
    ldp w8, w7, [x3, #0]
    ldr d24, [x3, #144]
    ldr d25, [x3, #280]
    ldp w12, w16, [x3, #120]
    ldp w17, w11, [x3, #16]
    smull v26.2d, v23.2s, v16.2s
    ldr d28, [x3, #160]
    smull2 v23.2d, v23.4s, v16.4s
    smull x13, w8, w10
    sub x9, x7, x8
    ldr d30, [x3, #264]
    smull v24.2d, v24.2s, v25.2s
    smull x8, w7, w14
    smlal v26.2d, v31.2s, v7.2s
    smaddl x7, w17, w12, x13
    smull v29.2d, v31.2s, v16.2s
    ldr d27, [x3, #176]
    smaddl x8, w11, w16, x8
    smull v25.2d, v28.2s, v25.2s
    sub x15, x14, x10
    smull x6, w11, w14
    ldp w13, w14, [x3, #32]
    smull x9, w9, w15
    sub x11, x11, x17
    smlal v24.2d, v28.2s, v30.2s
    smull x10, w17, w10
    smull2 v18.2d, v31.4s, v16.4s
    sub x17, x16, x12
    smaddl x9, w11, w17, x9
    smlal2 v23.2d, v31.4s, v7.4s
    smull x11, w11, w15
    sub x15, x14, x13
    smlal v29.2d, v19.2s, v7.2s
    smlal2 v18.2d, v19.4s, v7.4s
    smlal v25.2d, v27.2s, v30.2s
    smaddl x10, w13, w12, x10
    smaddl x6, w14, w16, x6
    smaddl x11, w15, w17, x11
    ldr d28, [x3, #248]
    ldp w12, w16, [x3, #104]
    sub x17, x16, x12
    smaddl x14, w14, w16, x8
    smlal v24.2d, v27.2s, v28.2s
    ldr q27, [x1, #64]
    ldr d30, [x3, #192]
    smaddl x7, w13, w12, x7
    ldp w8, w13, [x3, #48]
    smlal v29.2d, v20.2s, v6.2s
    ldr d31, [x3, #232]
    smaddl x9, w15, w17, x9
    smlal2 v18.2d, v20.4s, v6.4s
    smlal2 v23.2d, v19.4s, v6.4s
    smlal v29.2d, v27.2s, v5.2s
    smlal v25.2d, v30.2s, v28.2s
    ldr d28, [x3, #216]
    smaddl x6, w13, w16, x6
    ldp w15, w16, [x3, #88]
    smaddl x10, w8, w12, x10
    smlal2 v18.2d, v27.4s, v5.4s
    smlal v26.2d, v19.2s, v6.2s
    smlal v26.2d, v20.2s, v5.2s
    smlal v24.2d, v30.2s, v31.2s
    smaddl x7, w8, w15, x7
    ldr d30, [x3, #208]
    smlal2 v23.2d, v20.4s, v5.4s
    sub x12, x13, x8
    smaddl x8, w13, w16, x14
    ldp w13, w14, [x3, #64]
    smaddl x11, w12, w17, x11
    sub x17, x16, x15
    smaddl x9, w12, w17, x9
    smlal v25.2d, v30.2s, v31.2s
    smaddl x10, w13, w15, x10
    sub x15, x14, x13
    smaddl x6, w14, w16, x6
    smaddl x11, w15, w17, x11
    ldp w12, w16, [x3, #72]
    sub x17, x16, x12
    smlal v26.2d, v27.2s, v4.2s
    smlal2 v23.2d, v27.4s, v4.4s
    smlal v24.2d, v30.2s, v28.2s
    smaddl x7, w13, w12, x7
    smaddl x8, w14, w16, x8
    smaddl x9, w15, w17, x9
    ldr d27, [x3, #224]
    ldp w14, w15, [x3, #80]
    ldr d31, [x3, #200]
    smlal v26.2d, v21.2s, v3.2s
    smlal v25.2d, v27.2s, v28.2s
    ldr d28, [x3, #184]
    ldr d30, [x3, #240]
    smlal2 v18.2d, v21.4s, v4.4s
    smlal2 v18.2d, v22.4s, v3.4s
    smaddl x12, w14, w12, x10
    ldp w10, w13, [x3, #56]
    smlal v24.2d, v27.2s, v31.2s
    ldr q27, [x1, #112]
    smaddl x6, w15, w16, x6
    smlal v24.2d, v30.2s, v28.2s
    sub x16, x15, x14
    smaddl x11, w16, w17, x11
    smlal2 v23.2d, v21.4s, v3.4s
    smlal2 v23.2d, v22.4s, v2.4s
    smaddl x8, w15, w13, x8
    smlal v26.2d, v22.2s, v2.2s
    ldp w17, w15, [x3, #96]
    smaddl x14, w14, w10, x7
    sub x7, x13, x10
    smlal v29.2d, v21.2s, v4.2s
    smlal v29.2d, v22.2s, v3.2s
    smaddl x9, w16, w7, x9
    smlal v25.2d, v30.2s, v31.2s
    smaddl x10, w17, w10, x12
    ldp w12, w16, [x3, #40]
    smaddl x6, w15, w13, x6
    sub x13, x15, x17
    smaddl x11, w13, w7, x11
    smaddl x7, w17, w12, x14
    sub x17, x16, x12
    smaddl x8, w15, w16, x8
    smaddl x9, w13, w17, x9
    ldr d30, [x3, #256]
    ldp w13, w14, [x3, #112]
    sub x15, x14, x13
    smlal v29.2d, v27.2s, v2.2s
    smlal2 v18.2d, v27.4s, v2.4s
    smlal v25.2d, v30.2s, v28.2s
    smaddl x10, w13, w12, x10
    smaddl x6, w14, w16, x6
    smaddl x11, w15, w17, x11
    ldp w16, w12, [x3, #24]
    smlal v26.2d, v27.2s, v1.2s
    ldr q31, [x1, #128]
    smlal2 v23.2d, v27.4s, v1.4s
    ldr d27, [x3, #272]
    ldr d28, [x3, #168]
    smaddl x14, w14, w12, x8
    ldp w8, w17, [x3, #128]
    smlal v26.2d, v31.2s, v0.2s
    smlal2 v23.2d, v31.4s, v0.4s
    smaddl x7, w13, w16, x7
    sub x13, x12, x16
    smaddl x9, w15, w13, x9
    smlal v24.2d, v30.2s, v28.2s
    ldr d30, [x3, #152]
    smlal v25.2d, v27.2s, v28.2s
    add v28.2d, v26.2d, v17.2d
    smaddl x6, w17, w12, x6
    ldp w12, w15, [x3, #8]
    smaddl x10, w8, w16, x10
    smlal2 v18.2d, v31.4s, v1.4s
    sub x16, x17, x8
    smaddl x11, w16, w13, x11
    smlal v24.2d, v27.2s, v30.2s
    add v30.2d, v26.2d, v23.2d
    smlal v29.2d, v31.2s, v1.2s
    smaddl x7, w8, w12, x7
    sub x13, x15, x12
    smaddl x8, w17, w15, x14
    smaddl x13, w16, w13, x9
    sub v24.2d, v30.2d, v24.2d
    add x12, x7, x4
    add x14, x7, x8
    sub x7, x14, x13
    stp q28, q24, [x0, #256]
    stp x12, x7, [x5, #128]
    add v23.2d, v29.2d, v23.2d
    add v24.2d, v29.2d, v18.2d
    sub v24.2d, v24.2d, v25.2d
    stp q23, q24, [x0, #288]
    add x7, x10, x8
    add x8, x10, x6
    sub x8, x8, x11
    stp x7, x8, [x5, #144]
    ldp w17, w7, [x3, #32]
    smull v25.2d, v19.2s, v16.2s
    ldp w10, w12, [x3, #136]
    ldp w13, w14, [x3, #48]
    ldr d27, [x3, #192]
    smull2 v17.2d, v20.4s, v16.4s
    ldr d29, [x3, #264]
    smull2 v26.2d, v19.4s, v16.4s
    ldr d23, [x3, #176]
    smlal v25.2d, v20.2s, v7.2s
    ldr d30, [x3, #280]
    smull x8, w7, w12
    sub x9, x7, x17
    sub x11, x12, x10
    smull v28.2d, v20.2s, v16.2s
    sub x15, x14, x13
    smull x7, w17, w10
    smlal2 v26.2d, v20.4s, v7.4s
    smull x4, w14, w12
    ldp w12, w16, [x3, #120]
    smull v23.2d, v23.2s, v30.2s
    smull x10, w13, w10
    smull v24.2d, v27.2s, v30.2s
    smull x9, w9, w11
    smull x11, w15, w11
    smlal v23.2d, v27.2s, v29.2s
    sub x17, x16, x12
    smaddl x7, w13, w12, x7
    smaddl x8, w14, w16, x8
    smaddl x9, w15, w17, x9
    ldr q27, [x1, #64]
    ldr d30, [x3, #208]
    ldp w13, w14, [x3, #64]
    sub x15, x14, x13
    smlal v28.2d, v27.2s, v7.2s
    smaddl x10, w13, w12, x10
    smlal v24.2d, v30.2s, v29.2s
    ldr d29, [x3, #232]
    ldr d31, [x3, #248]
    smaddl x11, w15, w17, x11
    ldp w12, w17, [x3, #104]
    smlal2 v17.2d, v27.4s, v7.4s
    smlal2 v17.2d, v21.4s, v6.4s
    smaddl x4, w14, w16, x4
    smlal v25.2d, v27.2s, v6.2s
    smlal v25.2d, v21.2s, v5.2s
    smaddl x8, w14, w17, x8
    smlal2 v26.2d, v27.4s, v6.4s
    ldr d27, [x3, #224]
    smaddl x7, w13, w12, x7
    ldp w13, w14, [x3, #80]
    smlal2 v26.2d, v21.4s, v5.4s
    smlal v23.2d, v30.2s, v31.2s
    smlal v28.2d, v21.2s, v6.2s
    smlal v24.2d, v27.2s, v31.2s
    smaddl x10, w13, w12, x10
    smaddl x4, w14, w17, x4
    sub x17, x17, x12
    ldp w12, w16, [x3, #88]
    smaddl x9, w15, w17, x9
    sub x15, x14, x13
    smaddl x11, w15, w17, x11
    sub x17, x16, x12
    smlal v23.2d, v27.2s, v29.2s
    smaddl x7, w13, w12, x7
    smaddl x8, w14, w16, x8
    smaddl x9, w15, w17, x9
    ldr d27, [x3, #240]
    ldp w13, w14, [x3, #96]
    sub x15, x14, x13
    smaddl x10, w13, w12, x10
    smlal v25.2d, v22.2s, v4.2s
    ldr d31, [x3, #216]
    ldr d30, [x3, #256]
    smaddl x4, w14, w16, x4
    ldp w12, w16, [x3, #72]
    smlal2 v26.2d, v22.4s, v4.4s
    smaddl x11, w15, w17, x11
    smlal v24.2d, v27.2s, v29.2s
    smlal v28.2d, v22.2s, v5.2s
    smlal v24.2d, v30.2s, v31.2s
    smlal v23.2d, v27.2s, v31.2s
    ldr q27, [x1, #112]
    smaddl x7, w13, w12, x7
    sub x17, x16, x12
    smlal2 v17.2d, v22.4s, v5.4s
    smaddl x8, w14, w16, x8
    ldp w13, w14, [x3, #112]
    smaddl x9, w15, w17, x9
    smlal2 v17.2d, v27.4s, v4.4s
    smaddl x10, w13, w12, x10
    sub x15, x14, x13
    smlal v28.2d, v27.2s, v4.2s
    smaddl x11, w15, w17, x11
    ldr d29, [x3, #200]
    smaddl x4, w14, w16, x4
    ldp w12, w16, [x3, #56]
    sub x17, x16, x12
    smlal v25.2d, v27.2s, v3.2s
    smlal2 v26.2d, v27.4s, v3.4s
    smlal v23.2d, v30.2s, v29.2s
    smaddl x7, w13, w12, x7
    smaddl x8, w14, w16, x8
    smaddl x9, w15, w17, x9
    ldr q27, [x1, #128]
    ldp w14, w15, [x3, #128]
    ldr d30, [x3, #184]
    ldr d31, [x3, #272]
    smaddl x4, w15, w16, x4
    ldp w16, w13, [x3, #40]
    smlal2 v26.2d, v27.4s, v2.4s
    smaddl x10, w14, w12, x10
    smlal v25.2d, v27.2s, v2.2s
    smlal v28.2d, v27.2s, v3.2s
    smlal v23.2d, v31.2s, v30.2s
    smaddl x12, w14, w16, x7
    sub x16, x13, x16
    smlal2 v17.2d, v27.4s, v3.4s
    add v27.2d, v25.2d, v18.2d
    add v25.2d, v25.2d, v26.2d
    smaddl x8, w15, w13, x8
    sub x15, x15, x14
    smaddl x9, w15, w16, x9
    smlal v24.2d, v31.2s, v29.2s
    sub v25.2d, v25.2d, v23.2d
    add v23.2d, v28.2d, v26.2d
    add x7, x12, x8
    sub x7, x7, x9
    add x12, x12, x6
    stp q27, q25, [x0, #320]
    smaddl x11, w15, w17, x11
    stp x12, x7, [x5, #160]
    add v25.2d, v28.2d, v17.2d
    sub v24.2d, v25.2d, v24.2d
    stp q23, q24, [x0, #352]
    add x7, x10, x8
    add x8, x10, x4
    sub x8, x8, x11
    stp x7, x8, [x5, #176]
    smull v28.2d, v21.2s, v16.2s
    ldp w12, w11, [x3, #136]
    ldp w13, w14, [x3, #80]
    ldp w16, w8, [x3, #64]
    smull2 v18.2d, v21.4s, v16.4s
    ldr q30, [x1, #64]
    ldr d25, [x3, #280]
    ldr d24, [x3, #208]
    smull x10, w13, w12
    sub x15, x14, x13
    ldr d27, [x3, #224]
    smull x7, w16, w12
    smull2 v23.2d, v30.4s, v16.4s
    sub x9, x8, x16
    sub x12, x11, x12
    smull x9, w9, w12
    smull v26.2d, v30.2s, v16.2s
    smull x8, w8, w11
    smull v24.2d, v24.2s, v25.2s
    smull x6, w14, w11
    smull v25.2d, v27.2s, v25.2s
    smull x11, w15, w12
    ldr d29, [x3, #264]
    ldp w12, w16, [x3, #120]
    sub x17, x16, x12
    smlal v26.2d, v21.2s, v7.2s
    smaddl x7, w13, w12, x7
    smlal2 v18.2d, v22.4s, v7.4s
    ldr d30, [x3, #240]
    smlal v28.2d, v22.2s, v7.2s
    smaddl x8, w14, w16, x8
    ldp w13, w14, [x3, #96]
    smlal2 v23.2d, v21.4s, v7.4s
    smaddl x9, w15, w17, x9
    smlal v24.2d, v27.2s, v29.2s
    smlal v25.2d, v30.2s, v29.2s
    ldr d29, [x3, #248]
    smaddl x6, w14, w16, x6
    sub x15, x14, x13
    smlal2 v23.2d, v22.4s, v6.4s
    smaddl x10, w13, w12, x10
    ldp w12, w16, [x3, #104]
    smlal v26.2d, v22.2s, v6.2s
    smaddl x11, w15, w17, x11
    smlal v24.2d, v30.2s, v29.2s
    sub x17, x16, x12
    smaddl x7, w13, w12, x7
    smaddl x8, w14, w16, x8
    smaddl x9, w15, w17, x9
    ldr q27, [x1, #112]
    ldr d30, [x3, #256]
    ldp w13, w14, [x3, #112]
    smaddl x10, w13, w12, x10
    smlal v25.2d, v30.2s, v29.2s
    ldr d29, [x3, #232]
    sub x15, x14, x13
    smlal2 v23.2d, v27.4s, v5.4s
    smaddl x6, w14, w16, x6
    ldp w12, w16, [x3, #88]
    smlal v26.2d, v27.2s, v5.2s
    smaddl x11, w15, w17, x11
    smlal2 v18.2d, v27.4s, v6.4s
    smlal v28.2d, v27.2s, v6.2s
    ldr q27, [x1, #128]
    smaddl x8, w14, w16, x8
    sub x17, x16, x12
    smlal v24.2d, v30.2s, v29.2s
    ldr d30, [x3, #272]
    smaddl x7, w13, w12, x7
    ldp w13, w14, [x3, #128]
    smaddl x9, w15, w17, x9
    sub x15, x14, x13
    smlal v28.2d, v27.2s, v5.2s
    smlal2 v18.2d, v27.4s, v5.4s
    smlal v25.2d, v30.2s, v29.2s
    smaddl x10, w13, w12, x10
    smaddl x6, w14, w16, x6
    smaddl x11, w15, w17, x11
    ldp w12, w16, [x3, #72]
    ldr d29, [x3, #216]
    smlal v26.2d, v27.2s, v4.2s
    add v31.2d, v28.2d, v18.2d
    smlal2 v23.2d, v27.4s, v4.4s
    sub x17, x16, x12
    smaddl x7, w13, w12, x7
    add v27.2d, v26.2d, v17.2d
    smlal v24.2d, v30.2s, v29.2s
    smaddl x9, w15, w17, x9
    add v26.2d, v26.2d, v23.2d
    add v23.2d, v28.2d, v23.2d
    smaddl x8, w14, w16, x8
    add x12, x7, x4
    sub v29.2d, v26.2d, v24.2d
    sub v24.2d, v31.2d, v25.2d
    add x7, x7, x8
    sub x7, x7, x9
    stp q27, q29, [x0, #384]
    stp x12, x7, [x5, #192]
    stp q23, q24, [x0, #416]
    add x7, x10, x8
    add x8, x10, x6
    sub x8, x8, x11
    stp x7, x8, [x5, #208]
    ldp w14, w8, [x3, #96]
    smull2 v26.2d, v22.4s, v16.4s
    ldp w10, w11, [x3, #136]
    ldr d24, [x3, #280]
    smull v25.2d, v22.2s, v16.2s
    ldr d23, [x3, #240]
    ldr q27, [x1, #112]
    sub x12, x11, x10
    smull x7, w14, w10
    sub x9, x8, x14
    smull v23.2d, v23.2s, v24.2s
    smull x8, w8, w11
    smull x9, w9, w12
    ldr d28, [x3, #256]
    ldp w13, w14, [x3, #112]
    sub x15, x14, x13
    smull x4, w14, w11
    smlal v25.2d, v27.2s, v7.2s
    ldr d30, [x3, #264]
    smull v24.2d, v28.2s, v24.2s
    smull x11, w15, w12
    ldp w12, w16, [x3, #120]
    smull2 v17.2d, v27.4s, v16.4s
    smull x10, w13, w10
    smull v29.2d, v27.2s, v16.2s
    smlal v23.2d, v28.2s, v30.2s
    smaddl x7, w13, w12, x7
    sub x17, x16, x12
    smlal2 v26.2d, v27.4s, v7.4s
    smaddl x8, w14, w16, x8
    smaddl x9, w15, w17, x9
    ldr q27, [x1, #128]
    ldr d28, [x3, #272]
    smlal v24.2d, v28.2s, v30.2s
    ldr d30, [x3, #248]
    ldp w13, w14, [x3, #128]
    smlal2 v17.2d, v27.4s, v7.4s
    smlal2 v26.2d, v27.4s, v6.4s
    smlal v29.2d, v27.2s, v7.2s
    smaddl x10, w13, w12, x10
    sub x15, x14, x13
    smlal v25.2d, v27.2s, v6.2s
    smaddl x4, w14, w16, x4
    ldp w12, w16, [x3, #104]
    smaddl x11, w15, w17, x11
    sub x17, x16, x12
    smlal v23.2d, v28.2s, v30.2s
    smaddl x7, w13, w12, x7
    smaddl x8, w14, w16, x8
    smaddl x9, w15, w17, x9
    add x14, x7, x6
    add v30.2d, v25.2d, v26.2d
    add x7, x7, x8
    add v28.2d, v29.2d, v17.2d
    sub x9, x7, x9
    add v29.2d, v29.2d, v26.2d
    add x7, x10, x8
    add v27.2d, v25.2d, v18.2d
    stp x14, x9, [x5, #224]
    sub v24.2d, v28.2d, v24.2d
    sub v23.2d, v30.2d, v23.2d
    stp q29, q24, [x0, #480]
    stp q27, q23, [x0, #448]
    add x8, x10, x4
    sub x8, x8, x11
    stp x7, x8, [x5, #240]
    ldr d24, [x3, #272]
    ldp w7, w8, [x3, #128]
    ldr q23, [x1, #128]
    sub x9, x8, x7
    ldr d25, [x3, #280]
    ldp w10, w11, [x3, #136]
    smull v26.2d, v23.2s, v16.2s
    smull2 v18.2d, v23.4s, v16.4s
    sub x12, x11, x10
    smull v23.2d, v24.2s, v25.2s
    smull x7, w7, w10
    add v24.2d, v26.2d, v17.2d
    add v25.2d, v26.2d, v18.2d
    smull x6, w8, w11
    smull x8, w9, w12
    sub v23.2d, v25.2d, v23.2d
    stp q24, q23, [x0, #512]
    add x9, x7, x4
    add x7, x7, x6
    sub x7, x7, x8
    stp x9, x7, [x5, #256]
    str q18, [x0, #544]
    str x6, [x5, #272]
    ret
.size .Lwide16384_pinned8192_wk_fused_short9, .-.Lwide16384_pinned8192_wk_fused_short9
.text
.p2align 5
.Lwide16384_pinned8192_wk_project_joint:
    stp x19, x20, [sp, #-80]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
    mov x4, #8
.Lwide16384_pinned8192_joint_loop:
    ldr q21, [x1, #4240]
    ldr q20, [x1, #1696]
    add x5, x3, #0
    ldr q22, [x1, #6784]
    add x6, x5, #848
    ldr q6, [x1, #848]
    add x7, x6, #848
    ldr q23, [x1, #1984]
    ldp x8, x9, [x5, #0]
    ldr q18, [x1, #3680]
    ldp x10, x11, [x5, #144]
    ldr q16, [x1, #5936]
    ldr q3, [x1, #288]
    ldp x12, x13, [x6, #0]
    ldr q5, [x1, #5376]
    ldp x14, x15, [x6, #144]
    ldr q7, [x1, #3392]
    ldp x16, x17, [x7, #0]
    ldr q4, [x1, #2832]
    ldp x19, x20, [x7, #144]
    ldr q1, [x1, #2544]
    add x10, x10, x12
    ldr q17, [x1, #1136]
    add x11, x11, x13
    ldr q0, [x1, #0]
    ldr q2, [x1, #5088]
    add x12, x10, x8
    ldr q19, [x1, #6224]
    add x13, x11, x9
    ldr q24, [x1, #4528]
    add x10, x10, x14
    add v5.2D, v5.2D, v16.2D
    add x11, x11, x15
    add v3.2D, v3.2D, v6.2D
    sub x16, x12, x16
    ldr q25, [x1, #7072]
    add v4.2D, v4.2D, v7.2D
    sub x17, x13, x17
    add v6.2D, v3.2D, v0.2D
    sub x19, x10, x19
    add v16.2D, v5.2D, v2.2D
    sub x20, x11, x20
    add v7.2D, v4.2D, v1.2D
    stp x8, x9, [x2, #0]
    add v4.2D, v4.2D, v18.2D
    stp x16, x17, [x2, #144]
    sub v16.2D, v16.2D, v22.2D
    add x5, x3, #2544
    add v5.2D, v5.2D, v19.2D
    sub v4.2D, v4.2D, v24.2D
    add x6, x5, #848
    add v3.2D, v3.2D, v17.2D
    add x7, x6, #848
    sub v6.2D, v6.2D, v20.2D
    ldp x10, x11, [x5, #0]
    sub v7.2D, v7.2D, v21.2D
    ldp x12, x13, [x5, #144]
    str q0, [x0, #0]
    ldp x21, x22, [x6, #0]
    str q4, [x0, #1728]
    ldp x23, x24, [x6, #144]
    sub v5.2D, v5.2D, v25.2D
    sub v3.2D, v3.2D, v23.2D
    ldp x25, x26, [x7, #0]
    str q6, [x0, #288]
    ldp x27, x28, [x7, #144]
    add v1.2D, v3.2D, v1.2D
    add x12, x12, x21
    add v3.2D, v1.2D, v0.2D
    add x13, x13, x22
    add v1.2D, v1.2D, v4.2D
    add x21, x12, x10
    add v0.2D, v17.2D, v7.2D
    sub v1.2D, v1.2D, v5.2D
    add x22, x13, x11
    sub v2.2D, v3.2D, v2.2D
    add x12, x12, x23
    str q1, [x0, #1152]
    add x13, x13, x24
    add v1.2D, v0.2D, v6.2D
    sub x25, x21, x25
    add v0.2D, v0.2D, v18.2D
    sub x26, x22, x26
    str q2, [x0, #576]
    sub x27, x12, x27
    str q18, [x0, #2016]
    sub v0.2D, v0.2D, v19.2D
    sub x28, x13, x28
    sub v1.2D, v1.2D, v16.2D
    add x5, x2, #864
    str q1, [x0, #864]
    stp x27, x28, [x5]
    str q0, [x0, #1440]
    add x19, x19, x10
    add x0, x0, #16
    add x20, x20, x11
    add x1, x1, #16
    add x8, x19, x8
    ldr q21, [x1, #4240]
    ldr q20, [x1, #1696]
    add x9, x20, x9
    ldr q22, [x1, #6784]
    add x19, x19, x27
    ldr q6, [x1, #848]
    add x20, x20, x28
    ldr q23, [x1, #1984]
    add x5, x2, #1008
    ldr q18, [x1, #3680]
    stp x23, x24, [x5]
    ldr q16, [x1, #5936]
    ldr q3, [x1, #288]
    add x14, x14, x25
    ldr q5, [x1, #5376]
    add x15, x15, x26
    ldr q7, [x1, #3392]
    add x16, x14, x16
    ldr q4, [x1, #2832]
    add x17, x15, x17
    ldr q1, [x1, #2544]
    add x14, x14, x23
    ldr q17, [x1, #1136]
    add x15, x15, x24
    ldr q0, [x1, #0]
    ldr q2, [x1, #5088]
    add x5, x3, #1, lsl #12
    ldr q19, [x1, #6224]
    add x5, x5, #992
    ldr q24, [x1, #4528]
    add x6, x5, #848
    add v5.2D, v5.2D, v16.2D
    add x7, x6, #848
    add v3.2D, v3.2D, v6.2D
    ldp x10, x11, [x5, #0]
    ldr q25, [x1, #7072]
    add v4.2D, v4.2D, v7.2D
    ldp x12, x13, [x5, #144]
    add v6.2D, v3.2D, v0.2D
    ldp x21, x22, [x6, #0]
    add v16.2D, v5.2D, v2.2D
    ldp x23, x24, [x6, #144]
    add v7.2D, v4.2D, v1.2D
    ldp x25, x26, [x7, #0]
    add v4.2D, v4.2D, v18.2D
    ldp x27, x28, [x7, #144]
    sub v16.2D, v16.2D, v22.2D
    add x12, x12, x21
    add v5.2D, v5.2D, v19.2D
    sub v4.2D, v4.2D, v24.2D
    add x13, x13, x22
    add v3.2D, v3.2D, v17.2D
    add x21, x12, x10
    sub v6.2D, v6.2D, v20.2D
    add x22, x13, x11
    sub v7.2D, v7.2D, v21.2D
    add x12, x12, x23
    str q0, [x0, #0]
    add x13, x13, x24
    str q4, [x0, #1728]
    sub x25, x21, x25
    sub v5.2D, v5.2D, v25.2D
    sub v3.2D, v3.2D, v23.2D
    sub x26, x22, x26
    str q6, [x0, #288]
    sub x27, x12, x27
    add v1.2D, v3.2D, v1.2D
    sub x28, x13, x28
    add v3.2D, v1.2D, v0.2D
    sub x8, x8, x10
    add v1.2D, v1.2D, v4.2D
    sub x9, x9, x11
    add v0.2D, v17.2D, v7.2D
    sub v1.2D, v1.2D, v5.2D
    stp x8, x9, [x2, #288]
    sub v2.2D, v3.2D, v2.2D
    sub x16, x16, x25
    str q1, [x0, #1152]
    sub x17, x17, x26
    add v1.2D, v0.2D, v6.2D
    stp x16, x17, [x2, #432]
    add v0.2D, v0.2D, v18.2D
    sub x19, x19, x27
    str q2, [x0, #576]
    sub x20, x20, x28
    str q18, [x0, #2016]
    sub v0.2D, v0.2D, v19.2D
    add x5, x2, #576
    sub v1.2D, v1.2D, v16.2D
    stp x19, x20, [x5]
    str q1, [x0, #864]
    sub x14, x14, x23
    str q0, [x0, #1440]
    sub x15, x15, x24
    add x0, x0, #16
    add x5, x2, #720
    add x1, x1, #16
    stp x14, x15, [x5]
    add x2, x2, #16
    add x3, x3, #16
    subs x4, x4, #1
    b.ne .Lwide16384_pinned8192_joint_loop
    ldr q21, [x1, #4240]
    add x5, x3, #0
    ldr q20, [x1, #1696]
    add x6, x5, #848
    ldr q22, [x1, #6784]
    add x7, x6, #848
    ldr q6, [x1, #848]
    ldp x8, x9, [x5, #0]
    ldr q23, [x1, #1984]
    ldp x10, x11, [x5, #144]
    ldr q18, [x1, #3680]
    ldp x12, x13, [x6, #0]
    ldr q16, [x1, #5936]
    ldp x14, x15, [x6, #144]
    ldr q3, [x1, #288]
    ldp x16, x17, [x7, #0]
    ldr q5, [x1, #5376]
    ldp x19, x20, [x7, #144]
    ldr q7, [x1, #3392]
    add x10, x10, x12
    ldr q4, [x1, #2832]
    add x11, x11, x13
    ldr q1, [x1, #2544]
    add x12, x10, x8
    add x13, x11, x9
    ldr q17, [x1, #1136]
    add x10, x10, x14
    ldr q0, [x1, #0]
    add x11, x11, x15
    ldr q2, [x1, #5088]
    sub x16, x12, x16
    ldr q19, [x1, #6224]
    sub x17, x13, x17
    ldr q24, [x1, #4528]
    sub x19, x10, x19
    add v5.2D, v5.2D, v16.2D
    sub x20, x11, x20
    add v3.2D, v3.2D, v6.2D
    stp x8, x9, [x2, #0]
    ldr q25, [x1, #7072]
    stp x16, x17, [x2, #144]
    add v4.2D, v4.2D, v7.2D
    add x5, x3, #2544
    add v6.2D, v3.2D, v0.2D
    add x6, x5, #848
    add v16.2D, v5.2D, v2.2D
    add x7, x6, #848
    add v7.2D, v4.2D, v1.2D
    ldp x10, x11, [x5, #0]
    ldp x12, x13, [x5, #144]
    add v4.2D, v4.2D, v18.2D
    ldp x21, x22, [x6, #0]
    sub v16.2D, v16.2D, v22.2D
    ldp x23, x24, [x6, #144]
    add v5.2D, v5.2D, v19.2D
    ldp x25, x26, [x7, #0]
    sub v4.2D, v4.2D, v24.2D
    ldp x27, x28, [x7, #144]
    add v3.2D, v3.2D, v17.2D
    add x12, x12, x21
    sub v6.2D, v6.2D, v20.2D
    add x13, x13, x22
    sub v7.2D, v7.2D, v21.2D
    add x21, x12, x10
    str q0, [x0, #0]
    add x22, x13, x11
    str q4, [x0, #1728]
    add x12, x12, x23
    sub v5.2D, v5.2D, v25.2D
    add x13, x13, x24
    sub v3.2D, v3.2D, v23.2D
    sub x25, x21, x25
    str q6, [x0, #288]
    sub x26, x22, x26
    sub x27, x12, x27
    add v1.2D, v3.2D, v1.2D
    sub x28, x13, x28
    add v3.2D, v1.2D, v0.2D
    add x5, x2, #864
    add v1.2D, v1.2D, v4.2D
    stp x27, x28, [x5]
    add v0.2D, v17.2D, v7.2D
    add x19, x19, x10
    sub v1.2D, v1.2D, v5.2D
    add x20, x20, x11
    sub v2.2D, v3.2D, v2.2D
    add x8, x19, x8
    str q1, [x0, #1152]
    add x9, x20, x9
    add v1.2D, v0.2D, v6.2D
    add x19, x19, x27
    add v0.2D, v0.2D, v18.2D
    add x20, x20, x28
    str q2, [x0, #576]
    add x5, x2, #1008
    str q18, [x0, #2016]
    stp x23, x24, [x5]
    sub v0.2D, v0.2D, v19.2D
    add x14, x14, x25
    add x15, x15, x26
    sub v1.2D, v1.2D, v16.2D
    add x16, x14, x16
    str q1, [x0, #864]
    add x17, x15, x17
    str q0, [x0, #1440]
    add x14, x14, x23
    add x0, x0, #16
    add x15, x15, x24
    add x1, x1, #16
    add x5, x3, #1, lsl #12
    ldr q0, [x1, #0]
    add x5, x5, #992
    ldr q1, [x1, #848]
    add x6, x5, #848
    ldr q2, [x1, #1696]
    add x7, x6, #848
    ldr q3, [x1, #2544]
    ldp x10, x11, [x5, #0]
    ldr q4, [x1, #3392]
    ldp x12, x13, [x5, #144]
    ldr q5, [x1, #4240]
    ldp x21, x22, [x6, #0]
    ldr q6, [x1, #5088]
    ldp x23, x24, [x6, #144]
    ldp x25, x26, [x7, #0]
    ldr q7, [x1, #5936]
    ldp x27, x28, [x7, #144]
    ldr q8, [x1, #6784]
    add x12, x12, x21
    add v18.2d, v0.2d, v1.2d
    add x13, x13, x22
    add v20.2d, v3.2d, v4.2d
    add x21, x12, x10
    add v21.2d, v6.2d, v7.2d
    add x22, x13, x11
    sub v2.2d, v18.2d, v2.2d
    add x12, x12, x23
    sub v5.2d, v20.2d, v5.2d
    add x13, x13, x24
    add v18.2d, v18.2d, v3.2d
    sub x25, x21, x25
    sub v6.2d, v18.2d, v6.2d
    sub x26, x22, x26
    add v20.2d, v20.2d, v1.2d
    sub x27, x12, x27
    sub v7.2d, v20.2d, v7.2d
    sub x28, x13, x28
    add v18.2d, v2.2d, v5.2d
    sub x8, x8, x10
    sub x9, x9, x11
    sub v18.2d, v18.2d, v21.2d
    stp x8, x9, [x2, #288]
    add v8.2d, v18.2d, v8.2d
    sub x16, x16, x25
    str q0, [x0, #0]
    sub x17, x17, x26
    str q2, [x0, #288]
    stp x16, x17, [x2, #432]
    str q6, [x0, #576]
    sub x19, x19, x27
    str q8, [x0, #864]
    sub x20, x20, x28
    str q7, [x0, #1152]
    add x5, x2, #576
    str q5, [x0, #1440]
    stp x19, x20, [x5]
    str q4, [x0, #1728]
    sub x14, x14, x23
    movi v31.2d, #0
    sub x15, x15, x24
    str q31, [x0, #2016]
    add x5, x2, #720
    stp x14, x15, [x5]
    ldp x27, x28, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #80
    ret
.p2align 5
.Lwide16384_pinned8192_finish_difference_prepare:
    add x1, x0, #512
    add x2, x0, #1024
    add x3, x0, #1536
    mov x4, xzr
    mov x5, xzr
    mov x6, xzr
    mov x17, #512
.Lwide16384_pinned8192_finish_difference_prepare_loop:
    cmp x4, #1
    ldp x7, x8, [x1, #0]
    ldp x15, x16, [x2, #0]
    ldp x11, x12, [x1, #32]
    ldp x13, x14, [x1, #48]
    ldp x9, x10, [x1, #16]
    adcs x7, x7, x15
    adcs x8, x8, x16
    ldp x15, x16, [x2, #16]
    adcs x9, x9, x15
    adcs x10, x10, x16
    ldp x15, x16, [x2, #32]
    adcs x11, x11, x15
    adcs x12, x12, x16
    ldp x15, x16, [x2, #48]
    adcs x13, x13, x15
    adcs x14, x14, x16
    cset x4, cs
    cmp x5, #1
    ldp x15, x16, [x0, #0]
    adcs x15, x15, x7
    adcs x16, x16, x8
    stp x15, x16, [x1, #0]
    ldp x15, x16, [x0, #16]
    adcs x15, x15, x9
    adcs x16, x16, x10
    stp x15, x16, [x1, #16]
    ldp x15, x16, [x0, #32]
    adcs x15, x15, x11
    adcs x16, x16, x12
    stp x15, x16, [x1, #32]
    ldp x15, x16, [x0, #48]
    adcs x15, x15, x13
    adcs x16, x16, x14
    stp x15, x16, [x1, #48]
    cset x5, cs
    cmp x6, #1
    ldp x15, x16, [x3, #0]
    adcs x15, x15, x7
    adcs x16, x16, x8
    stp x15, x16, [x2, #0]
    ldp x15, x16, [x3, #16]
    adcs x15, x15, x9
    adcs x16, x16, x10
    stp x15, x16, [x2, #16]
    ldp x15, x16, [x3, #32]
    adcs x15, x15, x11
    adcs x16, x16, x12
    stp x15, x16, [x2, #32]
    ldp x15, x16, [x3, #48]
    adcs x15, x15, x13
    adcs x16, x16, x14
    stp x15, x16, [x2, #48]
    cset x6, cs
    add x0, x0, #64
    add x1, x1, #64
    add x2, x2, #64
    add x3, x3, #64
    sub x17, x17, #64
    cbnz x17, .Lwide16384_pinned8192_finish_difference_prepare_loop
    add x0, x4, x5
    add x1, x4, x6
    ret
.p2align 5
.Lwide16384_pinned8192_finish_difference_stream_carry:
    adds xzr, xzr, xzr
    add x16, x0, #512
    ldp x13, x15, [x0, #0]
    mov x4, #0
    mov x9, #0
    mov x10, #0
    mov x12, #0
    ldp x6, x11, [x1, #0]
    ldp x5, x17, [x2, #0]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #0, #57
    ldp x6, x12, [x1, #16]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #57
    adcs x13, x13, x4
    ubfx x4, x10, #7, #50
    ldp x6, x11, [x1, #32]
    ldp x5, x17, [x2, #16]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #50
    adcs x15, x15, x4
    stp x13, x15, [x0, #0]
    ldp x13, x15, [x0, #16]
    ubfx x4, x10, #14, #43
    ldp x6, x12, [x1, #48]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #43
    adcs x13, x13, x4
    ubfx x4, x10, #21, #36
    ldp x6, x11, [x1, #64]
    ldp x5, x17, [x2, #32]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #36
    adcs x15, x15, x4
    stp x13, x15, [x0, #16]
    ldp x13, x15, [x0, #32]
    ubfx x4, x10, #28, #29
    ldp x6, x12, [x1, #80]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #29
    adcs x13, x13, x4
    ubfx x4, x10, #35, #22
    ldp x6, x11, [x1, #96]
    ldp x5, x17, [x2, #48]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #22
    adcs x15, x15, x4
    stp x13, x15, [x0, #32]
    ldp x13, x15, [x0, #48]
    ubfx x4, x10, #42, #15
    ldp x6, x12, [x1, #112]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #15
    adcs x13, x13, x4
    ubfx x4, x10, #49, #8
    ldp x6, x11, [x1, #128]
    ldp x5, x17, [x2, #64]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #8
    adcs x15, x15, x4
    stp x13, x15, [x0, #48]
    ldp x13, x15, [x0, #64]
    ubfx x4, x10, #56, #1
    ldp x6, x12, [x1, #144]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #1, #57
    ldp x6, x11, [x1, #160]
    ldp x5, x17, [x2, #80]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #58
    adcs x13, x13, x4
    ubfx x4, x10, #6, #51
    ldp x6, x12, [x1, #176]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #51
    adcs x15, x15, x4
    stp x13, x15, [x0, #64]
    ldp x13, x15, [x0, #80]
    ubfx x4, x10, #13, #44
    ldp x6, x11, [x1, #192]
    ldp x5, x17, [x2, #96]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #44
    adcs x13, x13, x4
    ubfx x4, x10, #20, #37
    ldp x6, x12, [x1, #208]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #37
    adcs x15, x15, x4
    stp x13, x15, [x0, #80]
    ldp x13, x15, [x0, #96]
    ubfx x4, x10, #27, #30
    ldp x6, x11, [x1, #224]
    ldp x5, x17, [x2, #112]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #30
    adcs x13, x13, x4
    ubfx x4, x10, #34, #23
    ldp x6, x12, [x1, #240]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #23
    adcs x15, x15, x4
    stp x13, x15, [x0, #96]
    ldp x13, x15, [x0, #112]
    ubfx x4, x10, #41, #16
    ldp x6, x11, [x1, #256]
    ldp x5, x17, [x2, #128]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #16
    adcs x13, x13, x4
    ubfx x4, x10, #48, #9
    ldp x6, x12, [x1, #272]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #9
    adcs x15, x15, x4
    stp x13, x15, [x0, #112]
    ldp x13, x15, [x0, #128]
    ubfx x4, x10, #55, #2
    ldp x6, x11, [x1, #288]
    ldp x5, x17, [x2, #144]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #2, #57
    ldp x6, x12, [x1, #304]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #59
    adcs x13, x13, x4
    ubfx x4, x10, #5, #52
    ldp x6, x11, [x1, #320]
    ldp x5, x17, [x2, #160]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #52
    adcs x15, x15, x4
    stp x13, x15, [x0, #128]
    ldp x13, x15, [x0, #144]
    ubfx x4, x10, #12, #45
    ldp x6, x12, [x1, #336]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #45
    adcs x13, x13, x4
    ubfx x4, x10, #19, #38
    ldp x6, x11, [x1, #352]
    ldp x5, x17, [x2, #176]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #38
    adcs x15, x15, x4
    stp x13, x15, [x0, #144]
    ldp x13, x15, [x0, #160]
    ubfx x4, x10, #26, #31
    ldp x6, x12, [x1, #368]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #31
    adcs x13, x13, x4
    ubfx x4, x10, #33, #24
    ldp x6, x11, [x1, #384]
    ldp x5, x17, [x2, #192]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #24
    adcs x15, x15, x4
    stp x13, x15, [x0, #160]
    ldp x13, x15, [x0, #176]
    ubfx x4, x10, #40, #17
    ldp x6, x12, [x1, #400]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #17
    adcs x13, x13, x4
    ubfx x4, x10, #47, #10
    ldp x6, x11, [x1, #416]
    ldp x5, x17, [x2, #208]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #10
    adcs x15, x15, x4
    stp x13, x15, [x0, #176]
    ldp x13, x15, [x0, #192]
    ubfx x4, x10, #54, #3
    ldp x6, x12, [x1, #432]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #3, #57
    ldp x6, x11, [x1, #448]
    ldp x5, x17, [x2, #224]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #60
    adcs x13, x13, x4
    ubfx x4, x10, #4, #53
    ldp x6, x12, [x1, #464]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #53
    adcs x15, x15, x4
    stp x13, x15, [x0, #192]
    ldp x13, x15, [x0, #208]
    ubfx x4, x10, #11, #46
    ldp x6, x11, [x1, #480]
    ldp x5, x17, [x2, #240]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #46
    adcs x13, x13, x4
    ubfx x4, x10, #18, #39
    ldp x6, x12, [x1, #496]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #39
    adcs x15, x15, x4
    stp x13, x15, [x0, #208]
    ldp x13, x15, [x0, #224]
    ubfx x4, x10, #25, #32
    add x1, x1, #512
    ldp x6, x11, [x1, #0]
    ldp x5, x17, [x2, #256]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #32
    adcs x13, x13, x4
    ubfx x4, x10, #32, #25
    ldp x6, x12, [x1, #16]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #25
    adcs x15, x15, x4
    stp x13, x15, [x0, #224]
    ldp x13, x15, [x0, #240]
    ubfx x4, x10, #39, #18
    ldp x6, x11, [x1, #32]
    ldp x5, x17, [x2, #272]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #18
    adcs x13, x13, x4
    ubfx x4, x10, #46, #11
    ldp x6, x12, [x1, #48]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #11
    adcs x15, x15, x4
    stp x13, x15, [x0, #240]
    ldp x13, x15, [x0, #256]
    ubfx x4, x10, #53, #4
    ldp x6, x11, [x1, #64]
    ldp x5, x17, [x2, #288]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #4, #57
    ldp x6, x12, [x1, #80]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #61
    adcs x13, x13, x4
    ubfx x4, x10, #3, #54
    ldp x6, x11, [x1, #96]
    ldp x5, x17, [x2, #304]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #54
    adcs x15, x15, x4
    stp x13, x15, [x0, #256]
    ldp x13, x15, [x0, #272]
    ubfx x4, x10, #10, #47
    ldp x6, x12, [x1, #112]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #47
    adcs x13, x13, x4
    ubfx x4, x10, #17, #40
    ldp x6, x11, [x1, #128]
    ldp x5, x17, [x2, #320]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #40
    adcs x15, x15, x4
    stp x13, x15, [x0, #272]
    ldp x13, x15, [x0, #288]
    ubfx x4, x10, #24, #33
    ldp x6, x12, [x1, #144]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #33
    adcs x13, x13, x4
    ubfx x4, x10, #31, #26
    ldp x6, x11, [x1, #160]
    ldp x5, x17, [x2, #336]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #26
    adcs x15, x15, x4
    stp x13, x15, [x0, #288]
    ldp x13, x15, [x0, #304]
    ubfx x4, x10, #38, #19
    ldp x6, x12, [x1, #176]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #19
    adcs x13, x13, x4
    ubfx x4, x10, #45, #12
    ldp x6, x11, [x1, #192]
    ldp x5, x17, [x2, #352]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #12
    adcs x15, x15, x4
    stp x13, x15, [x0, #304]
    ldp x13, x15, [x0, #320]
    ubfx x4, x10, #52, #5
    ldp x6, x12, [x1, #208]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #5, #57
    ldp x6, x11, [x1, #224]
    ldp x5, x17, [x2, #368]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #62
    adcs x13, x13, x4
    ubfx x4, x10, #2, #55
    ldp x6, x12, [x1, #240]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #55
    adcs x15, x15, x4
    stp x13, x15, [x0, #320]
    ldp x13, x15, [x0, #336]
    ubfx x4, x10, #9, #48
    ldp x6, x11, [x1, #256]
    ldp x5, x17, [x2, #384]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #48
    adcs x13, x13, x4
    ubfx x4, x10, #16, #41
    ldp x6, x12, [x1, #272]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #41
    adcs x15, x15, x4
    stp x13, x15, [x0, #336]
    ldp x13, x15, [x0, #352]
    ubfx x4, x10, #23, #34
    ldp x6, x11, [x1, #288]
    ldp x5, x17, [x2, #400]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #34
    adcs x13, x13, x4
    ubfx x4, x10, #30, #27
    ldp x6, x12, [x1, #304]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #27
    adcs x15, x15, x4
    stp x13, x15, [x0, #352]
    ldp x13, x15, [x0, #368]
    ubfx x4, x10, #37, #20
    ldp x6, x11, [x1, #320]
    ldp x5, x17, [x2, #416]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #20
    adcs x13, x13, x4
    ubfx x4, x10, #44, #13
    ldp x6, x12, [x1, #336]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #13
    adcs x15, x15, x4
    stp x13, x15, [x0, #368]
    ldp x13, x15, [x0, #384]
    ubfx x4, x10, #51, #6
    ldp x6, x11, [x1, #352]
    ldp x5, x17, [x2, #432]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #6, #57
    ldp x6, x12, [x1, #368]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #63
    adcs x13, x13, x4
    ubfx x4, x10, #1, #56
    ldp x6, x11, [x1, #384]
    ldp x5, x17, [x2, #448]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #56
    adcs x15, x15, x4
    stp x13, x15, [x0, #384]
    ldp x13, x15, [x0, #400]
    ubfx x4, x10, #8, #49
    ldp x6, x12, [x1, #400]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #49
    adcs x13, x13, x4
    ubfx x4, x10, #15, #42
    ldp x6, x11, [x1, #416]
    ldp x5, x17, [x2, #464]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #42
    adcs x15, x15, x4
    stp x13, x15, [x0, #400]
    ldp x13, x15, [x0, #416]
    ubfx x4, x10, #22, #35
    ldp x6, x12, [x1, #432]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #35
    adcs x13, x13, x4
    ubfx x4, x10, #29, #28
    ldp x6, x11, [x1, #448]
    ldp x5, x17, [x2, #480]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #28
    adcs x15, x15, x4
    stp x13, x15, [x0, #416]
    ldp x13, x15, [x0, #432]
    ubfx x4, x10, #36, #21
    ldp x6, x12, [x1, #464]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #21
    adcs x13, x13, x4
    ubfx x4, x10, #43, #14
    ldp x6, x11, [x1, #480]
    ldp x5, x17, [x2, #496]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #14
    adcs x15, x15, x4
    stp x13, x15, [x0, #432]
    ldp x13, x15, [x0, #448]
    ubfx x4, x10, #50, #7
    ldp x6, x12, [x1, #496]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #7
    adcs x13, x13, x4
    mov x4, #0
    add x1, x1, #512
    ldp x6, x11, [x1, #0]
    add x2, x2, #512
    ldp x5, x17, [x2, #0]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #0, #57
    ldp x6, x12, [x1, #16]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #57
    adcs x15, x15, x4
    stp x13, x15, [x0, #448]
    ldp x13, x15, [x0, #464]
    ubfx x4, x10, #7, #50
    ldp x6, x11, [x1, #32]
    ldp x5, x17, [x2, #16]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #50
    adcs x13, x13, x4
    ubfx x4, x10, #14, #43
    ldp x6, x12, [x1, #48]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #43
    adcs x15, x15, x4
    stp x13, x15, [x0, #464]
    ldp x13, x15, [x0, #480]
    ubfx x4, x10, #21, #36
    ldp x6, x11, [x1, #64]
    ldp x5, x17, [x2, #32]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #36
    adcs x13, x13, x4
    ubfx x4, x10, #28, #29
    ldp x6, x12, [x1, #80]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #29
    adcs x15, x15, x4
    stp x13, x15, [x0, #480]
    ldp x13, x15, [x0, #496]
    ubfx x4, x10, #35, #22
    ldp x6, x11, [x1, #96]
    ldp x5, x17, [x2, #48]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #22
    adcs x13, x13, x4
    ubfx x4, x10, #42, #15
    ldp x6, x12, [x1, #112]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    add x10, x10, x14, lsl #49
    orr x4, x4, x10, lsl #15
    adcs x15, x15, x4
    stp x13, x15, [x0, #496]
    ldp x13, x15, [x16, #0]
    ubfx x4, x10, #49, #8
    ldp x6, x11, [x1, #128]
    ldp x5, x17, [x2, #64]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #8
    adcs x13, x13, x4
    ubfx x4, x10, #56, #1
    ldp x6, x12, [x1, #144]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #1, #57
    ldp x6, x11, [x1, #160]
    ldp x5, x17, [x2, #80]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #58
    adcs x15, x15, x4
    stp x13, x15, [x16, #0]
    ldp x13, x15, [x16, #16]
    ubfx x4, x10, #6, #51
    ldp x6, x12, [x1, #176]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #51
    adcs x13, x13, x4
    ubfx x4, x10, #13, #44
    ldp x6, x11, [x1, #192]
    ldp x5, x17, [x2, #96]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #44
    adcs x15, x15, x4
    stp x13, x15, [x16, #16]
    ldp x13, x15, [x16, #32]
    ubfx x4, x10, #20, #37
    ldp x6, x12, [x1, #208]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #37
    adcs x13, x13, x4
    ubfx x4, x10, #27, #30
    ldp x6, x11, [x1, #224]
    ldp x5, x17, [x2, #112]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #30
    adcs x15, x15, x4
    stp x13, x15, [x16, #32]
    ldp x13, x15, [x16, #48]
    ubfx x4, x10, #34, #23
    ldp x6, x12, [x1, #240]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #23
    adcs x13, x13, x4
    ubfx x4, x10, #41, #16
    ldp x6, x11, [x1, #256]
    ldp x5, x17, [x2, #128]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #16
    adcs x15, x15, x4
    stp x13, x15, [x16, #48]
    ldp x13, x15, [x16, #64]
    ubfx x4, x10, #48, #9
    ldp x6, x12, [x1, #272]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #9
    adcs x13, x13, x4
    ubfx x4, x10, #55, #2
    ldp x6, x11, [x1, #288]
    ldp x5, x17, [x2, #144]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #2, #57
    ldp x6, x12, [x1, #304]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #59
    adcs x15, x15, x4
    stp x13, x15, [x16, #64]
    ldp x13, x15, [x16, #80]
    ubfx x4, x10, #5, #52
    ldp x6, x11, [x1, #320]
    ldp x5, x17, [x2, #160]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #52
    adcs x13, x13, x4
    ubfx x4, x10, #12, #45
    ldp x6, x12, [x1, #336]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #45
    adcs x15, x15, x4
    stp x13, x15, [x16, #80]
    ldp x13, x15, [x16, #96]
    ubfx x4, x10, #19, #38
    ldp x6, x11, [x1, #352]
    ldp x5, x17, [x2, #176]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #38
    adcs x13, x13, x4
    ubfx x4, x10, #26, #31
    ldp x6, x12, [x1, #368]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #31
    adcs x15, x15, x4
    stp x13, x15, [x16, #96]
    ldp x13, x15, [x16, #112]
    ubfx x4, x10, #33, #24
    ldp x6, x11, [x1, #384]
    ldp x5, x17, [x2, #192]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #24
    adcs x13, x13, x4
    ubfx x4, x10, #40, #17
    ldp x6, x12, [x1, #400]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #17
    adcs x15, x15, x4
    stp x13, x15, [x16, #112]
    ldp x13, x15, [x16, #128]
    ubfx x4, x10, #47, #10
    ldp x6, x11, [x1, #416]
    ldp x5, x17, [x2, #208]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #10
    adcs x13, x13, x4
    ubfx x4, x10, #54, #3
    ldp x6, x12, [x1, #432]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #3, #57
    ldp x6, x11, [x1, #448]
    ldp x5, x17, [x2, #224]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #60
    adcs x15, x15, x4
    stp x13, x15, [x16, #128]
    ldp x13, x15, [x16, #144]
    ubfx x4, x10, #4, #53
    ldp x6, x12, [x1, #464]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #53
    adcs x13, x13, x4
    ubfx x4, x10, #11, #46
    ldp x6, x11, [x1, #480]
    ldp x5, x17, [x2, #240]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #46
    adcs x15, x15, x4
    stp x13, x15, [x16, #144]
    ldp x13, x15, [x16, #160]
    ubfx x4, x10, #18, #39
    ldp x6, x12, [x1, #496]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #39
    adcs x13, x13, x4
    ubfx x4, x10, #25, #32
    add x1, x1, #512
    ldp x6, x11, [x1, #0]
    ldp x5, x17, [x2, #256]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #32
    adcs x15, x15, x4
    stp x13, x15, [x16, #160]
    ldp x13, x15, [x16, #176]
    ubfx x4, x10, #32, #25
    ldp x6, x12, [x1, #16]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #25
    adcs x13, x13, x4
    ubfx x4, x10, #39, #18
    ldp x6, x11, [x1, #32]
    ldp x5, x17, [x2, #272]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #18
    adcs x15, x15, x4
    stp x13, x15, [x16, #176]
    ldp x13, x15, [x16, #192]
    ubfx x4, x10, #46, #11
    ldp x6, x12, [x1, #48]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #11
    adcs x13, x13, x4
    ubfx x4, x10, #53, #4
    ldp x6, x11, [x1, #64]
    ldp x5, x17, [x2, #288]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #4, #57
    ldp x6, x12, [x1, #80]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #61
    adcs x15, x15, x4
    stp x13, x15, [x16, #192]
    ldp x13, x15, [x16, #208]
    ubfx x4, x10, #3, #54
    ldp x6, x11, [x1, #96]
    ldp x5, x17, [x2, #304]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #54
    adcs x13, x13, x4
    ubfx x4, x10, #10, #47
    ldp x6, x12, [x1, #112]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #47
    adcs x15, x15, x4
    stp x13, x15, [x16, #208]
    ldp x13, x15, [x16, #224]
    ubfx x4, x10, #17, #40
    ldp x6, x11, [x1, #128]
    ldp x5, x17, [x2, #320]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #40
    adcs x13, x13, x4
    ubfx x4, x10, #24, #33
    ldp x6, x12, [x1, #144]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #33
    adcs x15, x15, x4
    stp x13, x15, [x16, #224]
    ldp x13, x15, [x16, #240]
    ubfx x4, x10, #31, #26
    ldp x6, x11, [x1, #160]
    ldp x5, x17, [x2, #336]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #26
    adcs x13, x13, x4
    ubfx x4, x10, #38, #19
    ldp x6, x12, [x1, #176]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #19
    adcs x15, x15, x4
    stp x13, x15, [x16, #240]
    ldp x13, x15, [x16, #256]
    ubfx x4, x10, #45, #12
    ldp x6, x11, [x1, #192]
    ldp x5, x17, [x2, #352]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #12
    adcs x13, x13, x4
    ubfx x4, x10, #52, #5
    ldp x6, x12, [x1, #208]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #5, #57
    ldp x6, x11, [x1, #224]
    ldp x5, x17, [x2, #368]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #62
    adcs x15, x15, x4
    stp x13, x15, [x16, #256]
    ldp x13, x15, [x16, #272]
    ubfx x4, x10, #2, #55
    ldp x6, x12, [x1, #240]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #55
    adcs x13, x13, x4
    ubfx x4, x10, #9, #48
    ldp x6, x11, [x1, #256]
    ldp x5, x17, [x2, #384]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #48
    adcs x15, x15, x4
    stp x13, x15, [x16, #272]
    ldp x13, x15, [x16, #288]
    ubfx x4, x10, #16, #41
    ldp x6, x12, [x1, #272]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #41
    adcs x13, x13, x4
    ubfx x4, x10, #23, #34
    ldp x6, x11, [x1, #288]
    ldp x5, x17, [x2, #400]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #34
    adcs x15, x15, x4
    stp x13, x15, [x16, #288]
    ldp x13, x15, [x16, #304]
    ubfx x4, x10, #30, #27
    ldp x6, x12, [x1, #304]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #27
    adcs x13, x13, x4
    ubfx x4, x10, #37, #20
    ldp x6, x11, [x1, #320]
    ldp x5, x17, [x2, #416]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #20
    adcs x15, x15, x4
    stp x13, x15, [x16, #304]
    ldp x13, x15, [x16, #320]
    ubfx x4, x10, #44, #13
    ldp x6, x12, [x1, #336]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #13
    adcs x13, x13, x4
    ubfx x4, x10, #51, #6
    ldp x6, x11, [x1, #352]
    ldp x5, x17, [x2, #432]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #6, #57
    ldp x6, x12, [x1, #368]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #63
    adcs x15, x15, x4
    stp x13, x15, [x16, #320]
    ldp x13, x15, [x16, #336]
    ubfx x4, x10, #1, #56
    ldp x6, x11, [x1, #384]
    ldp x5, x17, [x2, #448]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #56
    adcs x13, x13, x4
    ubfx x4, x10, #8, #49
    ldp x6, x12, [x1, #400]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #49
    adcs x15, x15, x4
    stp x13, x15, [x16, #336]
    ldp x13, x15, [x16, #352]
    ubfx x4, x10, #15, #42
    ldp x6, x11, [x1, #416]
    ldp x5, x17, [x2, #464]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #42
    adcs x13, x13, x4
    ubfx x4, x10, #22, #35
    ldp x6, x12, [x1, #432]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #35
    adcs x15, x15, x4
    stp x13, x15, [x16, #352]
    ldp x13, x15, [x16, #368]
    ubfx x4, x10, #29, #28
    ldp x6, x11, [x1, #448]
    ldp x5, x17, [x2, #480]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #28
    adcs x13, x13, x4
    ubfx x4, x10, #36, #21
    ldp x6, x12, [x1, #464]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #21
    adcs x15, x15, x4
    stp x13, x15, [x16, #368]
    ldp x13, x15, [x16, #384]
    ubfx x4, x10, #43, #14
    ldp x6, x11, [x1, #480]
    ldp x5, x17, [x2, #496]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #14
    adcs x13, x13, x4
    ubfx x4, x10, #50, #7
    ldp x6, x12, [x1, #496]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #7
    adcs x15, x15, x4
    stp x13, x15, [x16, #384]
    ldp x13, x15, [x16, #400]
    mov x4, #0
    add x1, x1, #512
    ldp x6, x11, [x1, #0]
    add x2, x2, #512
    ldp x5, x17, [x2, #0]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #0, #57
    ldp x6, x12, [x1, #16]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #57
    adcs x13, x13, x4
    ubfx x4, x10, #7, #50
    ldp x6, x11, [x1, #32]
    ldp x5, x17, [x2, #16]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #50
    adcs x15, x15, x4
    stp x13, x15, [x16, #400]
    ldp x13, x15, [x16, #416]
    ubfx x4, x10, #14, #43
    ldp x6, x12, [x1, #48]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #43
    adcs x13, x13, x4
    ubfx x4, x10, #21, #36
    ldp x6, x11, [x1, #64]
    ldp x5, x17, [x2, #32]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #36
    adcs x15, x15, x4
    stp x13, x15, [x16, #416]
    ldp x13, x15, [x16, #432]
    ubfx x4, x10, #28, #29
    ldp x6, x12, [x1, #80]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #29
    adcs x13, x13, x4
    ubfx x4, x10, #35, #22
    ldp x6, x11, [x1, #96]
    ldp x5, x17, [x2, #48]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #22
    adcs x15, x15, x4
    stp x13, x15, [x16, #432]
    ldp x13, x15, [x16, #448]
    ubfx x4, x10, #42, #15
    ldp x6, x12, [x1, #112]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #15
    adcs x13, x13, x4
    ubfx x4, x10, #49, #8
    ldp x6, x11, [x1, #128]
    ldp x5, x17, [x2, #64]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #8
    adcs x15, x15, x4
    stp x13, x15, [x16, #448]
    ldp x13, x15, [x16, #464]
    ubfx x4, x10, #56, #1
    ldp x6, x12, [x1, #144]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #1, #57
    ldp x6, x11, [x1, #160]
    ldp x5, x17, [x2, #80]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #58
    adcs x13, x13, x4
    ubfx x4, x10, #6, #51
    ldp x6, x12, [x1, #176]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #51
    adcs x15, x15, x4
    stp x13, x15, [x16, #464]
    ldp x13, x15, [x16, #480]
    ubfx x4, x10, #13, #44
    ldp x6, x11, [x1, #192]
    ldp x5, x17, [x2, #96]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #44
    adcs x13, x13, x4
    ubfx x4, x10, #20, #37
    ldp x6, x12, [x1, #208]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #37
    adcs x15, x15, x4
    stp x13, x15, [x16, #480]
    ldp x13, x15, [x16, #496]
    ubfx x4, x10, #27, #30
    ldp x6, x11, [x1, #224]
    ldp x5, x17, [x2, #112]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #30
    adcs x13, x13, x4
    ubfx x4, x10, #34, #23
    ldp x6, x12, [x1, #240]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #23
    adcs x15, x15, x4
    stp x13, x15, [x16, #496]
    ubfx x4, x10, #41, #16
    adc x1, xzr, xzr
    sbfx x0, x4, #0, #2
    ret
.Lwide16384_pinned8192_finish_wide_fused_tail:
    ldp x16, x13, [x3, #0]
    ldp x12, x14, [x3, #16]
    adds x11, x16, x7
    adcs x17, x13, xzr
    adcs x10, x12, xzr
    adcs x16, x14, xzr
    stp x11, x17, [x3, #0]
    cset x7, cs
    stp x10, x16, [x3, #16]
    add x3, x3, #32
    sub x8, x8, #32
    cbnz x8, .Lwide16384_pinned8192_finish_wide_fused_tail
    ret
.p2align 5
.Lwide16384_pinned8192_finish_carry_and_pack:
    stp x19, x20, [sp, #-96]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
    stp x29, x30, [sp, #80]
    mov x30, x28
    add x7, x3, #1152
    add x20, x3, #1872
    mov x3, x6
    add x19, x3, #576
    mov x21, x4
    mov x22, x5
    mov x23, xzr
    mov x24, xzr
    mov x26, x7
    adds xzr, xzr, xzr
    add x16, x0, #512
    mov x25, x19
    ldp x13, x15, [x0, #0]
    mov x4, #0
    mov x7, x21
    mov x9, #0
    mov x10, #0
    mov x19, x22
    mov x12, #0
    ldp x6, x11, [x1, #0]
    add x27, x7, #256
    ldp x5, x17, [x2, #0]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    add x28, x19, #256
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    adr x29, .Lwide16384_pinned8192_wk_round_shifts
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ldr q31, [x29]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    fmov d28, x23
    bfi x4, x10, #0, #57
    ldp x6, x12, [x1, #16]
    sub x5, x17, x6
    ins v28.d[1], x24
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    shl v28.2d, v28.2d, #24
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d16, [x7, #0]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    ldur d30, [x19, #0]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #57
    adcs x13, x13, x4
    zip1 v16.2d, v16.2d, v30.2d
    ubfx x4, x10, #7, #50
    ldp x6, x11, [x1, #32]
    shl v29.2d, v16.2d, #3
    ldp x5, x17, [x2, #16]
    sub x5, x5, x6
    ushr v30.2d, v16.2d, #25
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    trn1 v16.4s, v29.4s, v30.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    srshl v16.4s, v16.4s, v31.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    ldur d17, [x7, #7]
    orr x4, x4, x10, lsl #50
    adcs x15, x15, x4
    ldur d30, [x19, #7]
    stp x13, x15, [x0, #0]
    ldp x13, x15, [x0, #16]
    zip1 v17.2d, v17.2d, v30.2d
    ubfx x4, x10, #14, #43
    ldp x6, x12, [x1, #48]
    shl v29.2d, v17.2d, #2
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ushr v30.2d, v17.2d, #26
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    trn1 v17.4s, v29.4s, v30.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    srshl v17.4s, v17.4s, v31.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #43
    zip1 v0.2d, v16.2d, v17.2d
    adcs x13, x13, x4
    ubfx x4, x10, #21, #36
    ldp x6, x11, [x1, #64]
    zip2 v4.2d, v16.2d, v17.2d
    ldp x5, x17, [x2, #32]
    sub x5, x5, x6
    str q0, [x3, #0]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q4, [x25, #0]
    sub v12.4s, v17.4s, v16.4s
    addp v8.4s, v0.4s, v4.4s
    str q8, [x30, #0]
    str q12, [x30, #144]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d16, [x7, #128]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    ldur d30, [x19, #128]
    orr x4, x4, x10, lsl #36
    adcs x15, x15, x4
    zip1 v16.2d, v16.2d, v30.2d
    stp x13, x15, [x0, #16]
    ldp x13, x15, [x0, #32]
    shl v29.2d, v16.2d, #1
    ubfx x4, x10, #28, #29
    ldp x6, x12, [x1, #80]
    ushr v30.2d, v16.2d, #27
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    trn1 v16.4s, v29.4s, v30.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    srshl v16.4s, v16.4s, v31.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    ldur d17, [x7, #135]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #29
    ldur d30, [x19, #135]
    adcs x13, x13, x4
    ubfx x4, x10, #35, #22
    zip1 v17.2d, v17.2d, v30.2d
    ldp x6, x11, [x1, #96]
    ldp x5, x17, [x2, #48]
    sub x5, x5, x6
    ushr v30.2d, v17.2d, #28
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    trn1 v17.4s, v17.4s, v30.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    srshl v17.4s, v17.4s, v31.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    zip1 v1.2d, v16.2d, v17.2d
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #22
    adcs x15, x15, x4
    zip2 v5.2d, v16.2d, v17.2d
    stp x13, x15, [x0, #32]
    ldp x13, x15, [x0, #48]
    str q1, [x3, #144]
    ubfx x4, x10, #42, #15
    ldp x6, x12, [x1, #112]
    str q5, [x25, #144]
    sub v13.4s, v17.4s, v16.4s
    addp v9.4s, v1.4s, v5.4s
    str q9, [x30, #288]
    str q13, [x30, #432]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    ldur d16, [x27, #0]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d30, [x28, #0]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    zip1 v16.2d, v16.2d, v30.2d
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #15
    ushr v29.2d, v16.2d, #1
    adcs x13, x13, x4
    ubfx x4, x10, #49, #8
    ushr v30.2d, v16.2d, #29
    ldp x6, x11, [x1, #128]
    ldp x5, x17, [x2, #64]
    trn1 v16.4s, v29.4s, v30.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    srshl v16.4s, v16.4s, v31.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d17, [x27, #7]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    ldur d30, [x28, #7]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #8
    zip1 v17.2d, v17.2d, v30.2d
    adcs x15, x15, x4
    stp x13, x15, [x0, #48]
    ldp x13, x15, [x0, #64]
    ushr v29.2d, v17.2d, #2
    ubfx x4, x10, #56, #1
    ldp x6, x12, [x1, #144]
    ushr v30.2d, v17.2d, #30
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    trn1 v17.4s, v29.4s, v30.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    srshl v17.4s, v17.4s, v31.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    zip1 v2.2d, v16.2d, v17.2d
    add x10, x6, x10, asr #57
    bfi x4, x10, #1, #57
    zip2 v6.2d, v16.2d, v17.2d
    ldp x6, x11, [x1, #160]
    ldp x5, x17, [x2, #80]
    str q2, [x3, #288]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q6, [x25, #288]
    sub v14.4s, v17.4s, v16.4s
    addp v10.4s, v2.4s, v6.4s
    str q10, [x30, #576]
    str q14, [x30, #720]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d16, [x27, #128]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    ldur d30, [x28, #128]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #58
    zip1 v16.2d, v16.2d, v30.2d
    adcs x13, x13, x4
    ubfx x4, x10, #6, #51
    ushr v29.2d, v16.2d, #3
    ldp x6, x12, [x1, #176]
    sub x5, x17, x6
    ushr v30.2d, v16.2d, #31
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    trn1 v16.4s, v29.4s, v30.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    srshl v16.4s, v16.4s, v31.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ldur d17, [x27, #135]
    orr x4, x4, x10, lsl #51
    adcs x15, x15, x4
    ldur d30, [x28, #135]
    stp x13, x15, [x0, #64]
    ldp x13, x15, [x0, #80]
    ubfx x4, x10, #13, #44
    zip1 v17.2d, v17.2d, v30.2d
    ldp x6, x11, [x1, #192]
    ldp x5, x17, [x2, #96]
    ushr v29.2d, v17.2d, #4
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ushr v30.2d, v17.2d, #32
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    trn1 v17.4s, v29.4s, v30.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    srshl v17.4s, v17.4s, v31.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #44
    zip1 v3.2d, v16.2d, v17.2d
    adcs x13, x13, x4
    ubfx x4, x10, #20, #37
    zip2 v7.2d, v16.2d, v17.2d
    ldp x6, x12, [x1, #208]
    sub x5, x17, x6
    str q3, [x3, #432]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    str q7, [x25, #432]
    sub v15.4s, v17.4s, v16.4s
    addp v11.4s, v3.4s, v7.4s
    str q11, [x30, #864]
    str q15, [x30, #1008]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    sub v16.4s, v1.4s, v0.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    sub v17.4s, v3.4s, v2.4s
    orr x4, x4, x10, lsl #37
    adcs x15, x15, x4
    sub v18.4s, v2.4s, v0.4s
    stp x13, x15, [x0, #80]
    ldp x13, x15, [x0, #96]
    sub v19.4s, v3.4s, v1.4s
    ubfx x4, x10, #27, #30
    ldp x6, x11, [x1, #224]
    ldp x5, x17, [x2, #112]
    sub v20.4s, v17.4s, v16.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q16, [x26, #0]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    str q17, [x26, #144]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    str q18, [x26, #288]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #30
    str q19, [x26, #432]
    adcs x13, x13, x4
    ubfx x4, x10, #34, #23
    str q20, [x26, #576]
    ldp x6, x12, [x1, #240]
    sub x5, x17, x6
    sub v16.4s, v5.4s, v4.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v17.4s, v7.4s, v6.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    sub v18.4s, v6.4s, v4.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    sub v19.4s, v7.4s, v5.4s
    orr x4, x4, x10, lsl #23
    adcs x15, x15, x4
    sub v20.4s, v17.4s, v16.4s
    stp x13, x15, [x0, #96]
    ldp x13, x15, [x0, #112]
    str q16, [x20, #0]
    ubfx x4, x10, #41, #16
    ldp x6, x11, [x1, #256]
    ldp x5, x17, [x2, #128]
    str q17, [x20, #144]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q18, [x20, #288]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    str q19, [x20, #432]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    str q20, [x20, #576]
    sub v21.4s, v9.4s, v8.4s
    sub v22.4s, v13.4s, v12.4s
    str q21, [x30, #1152]
    str q22, [x30, #1296]
    sub v21.4s, v11.4s, v10.4s
    sub v22.4s, v15.4s, v14.4s
    str q21, [x30, #1440]
    str q22, [x30, #1584]
    sub v21.4s, v10.4s, v8.4s
    sub v22.4s, v14.4s, v12.4s
    str q21, [x30, #1728]
    str q22, [x30, #1872]
    sub v21.4s, v11.4s, v9.4s
    sub v22.4s, v15.4s, v13.4s
    str q21, [x30, #2016]
    str q22, [x30, #2160]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    ldur d16, [x7, #14]
    orr x4, x4, x10, lsl #16
    adcs x13, x13, x4
    ubfx x4, x10, #48, #9
    ldur d30, [x19, #14]
    ldp x6, x12, [x1, #272]
    sub x5, x17, x6
    zip1 v16.2d, v16.2d, v30.2d
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    shl v29.2d, v16.2d, #1
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ushr v30.2d, v16.2d, #27
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    trn1 v16.4s, v29.4s, v30.4s
    orr x4, x4, x10, lsl #9
    adcs x15, x15, x4
    srshl v16.4s, v16.4s, v31.4s
    stp x13, x15, [x0, #112]
    ldp x13, x15, [x0, #128]
    ldur d17, [x7, #21]
    ubfx x4, x10, #55, #2
    ldp x6, x11, [x1, #288]
    ldur d30, [x19, #21]
    ldp x5, x17, [x2, #144]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    zip1 v17.2d, v17.2d, v30.2d
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ushr v30.2d, v17.2d, #28
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    trn1 v17.4s, v17.4s, v30.4s
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    srshl v17.4s, v17.4s, v31.4s
    bfi x4, x10, #2, #57
    ldp x6, x12, [x1, #304]
    sub x5, x17, x6
    zip1 v0.2d, v16.2d, v17.2d
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    zip2 v4.2d, v16.2d, v17.2d
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q0, [x3, #16]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    str q4, [x25, #16]
    sub v12.4s, v17.4s, v16.4s
    addp v8.4s, v0.4s, v4.4s
    str q8, [x30, #16]
    str q12, [x30, #160]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #59
    ldur d16, [x7, #142]
    adcs x13, x13, x4
    ubfx x4, x10, #5, #52
    ldp x6, x11, [x1, #320]
    ldur d30, [x19, #142]
    ldp x5, x17, [x2, #160]
    sub x5, x5, x6
    zip1 v16.2d, v16.2d, v30.2d
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ushr v29.2d, v16.2d, #1
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ushr v30.2d, v16.2d, #29
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    trn1 v16.4s, v29.4s, v30.4s
    orr x4, x4, x10, lsl #52
    adcs x15, x15, x4
    srshl v16.4s, v16.4s, v31.4s
    stp x13, x15, [x0, #128]
    ldp x13, x15, [x0, #144]
    ldur d17, [x7, #149]
    ubfx x4, x10, #12, #45
    ldp x6, x12, [x1, #336]
    ldur d30, [x19, #149]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    zip1 v17.2d, v17.2d, v30.2d
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ushr v29.2d, v17.2d, #2
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    ushr v30.2d, v17.2d, #30
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #45
    trn1 v17.4s, v29.4s, v30.4s
    adcs x13, x13, x4
    ubfx x4, x10, #19, #38
    ldp x6, x11, [x1, #352]
    srshl v17.4s, v17.4s, v31.4s
    ldp x5, x17, [x2, #176]
    sub x5, x5, x6
    zip1 v1.2d, v16.2d, v17.2d
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    zip2 v5.2d, v16.2d, v17.2d
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q1, [x3, #160]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    str q5, [x25, #160]
    sub v13.4s, v17.4s, v16.4s
    addp v9.4s, v1.4s, v5.4s
    str q9, [x30, #304]
    str q13, [x30, #448]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #38
    adcs x15, x15, x4
    ldur d16, [x27, #14]
    stp x13, x15, [x0, #144]
    ldp x13, x15, [x0, #160]
    ldur d30, [x28, #14]
    ubfx x4, x10, #26, #31
    ldp x6, x12, [x1, #368]
    zip1 v16.2d, v16.2d, v30.2d
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    ushr v29.2d, v16.2d, #3
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ushr v30.2d, v16.2d, #31
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    trn1 v16.4s, v29.4s, v30.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #31
    srshl v16.4s, v16.4s, v31.4s
    adcs x13, x13, x4
    ubfx x4, x10, #33, #24
    ldur d17, [x27, #21]
    ldp x6, x11, [x1, #384]
    ldp x5, x17, [x2, #192]
    sub x5, x5, x6
    ldur d30, [x28, #21]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    zip1 v17.2d, v17.2d, v30.2d
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ushr v29.2d, v17.2d, #4
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    ushr v30.2d, v17.2d, #32
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #24
    adcs x15, x15, x4
    trn1 v17.4s, v29.4s, v30.4s
    stp x13, x15, [x0, #160]
    ldp x13, x15, [x0, #176]
    srshl v17.4s, v17.4s, v31.4s
    ubfx x4, x10, #40, #17
    ldp x6, x12, [x1, #400]
    zip1 v2.2d, v16.2d, v17.2d
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    zip2 v6.2d, v16.2d, v17.2d
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    str q2, [x3, #304]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    str q6, [x25, #304]
    sub v14.4s, v17.4s, v16.4s
    addp v10.4s, v2.4s, v6.4s
    str q10, [x30, #592]
    str q14, [x30, #736]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #17
    ldur d16, [x27, #142]
    adcs x13, x13, x4
    ubfx x4, x10, #47, #10
    ldur d30, [x28, #142]
    ldp x6, x11, [x1, #416]
    ldp x5, x17, [x2, #208]
    zip1 v16.2d, v16.2d, v30.2d
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ushr v29.2d, v16.2d, #5
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d16, [x27, #143]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    ldur d30, [x28, #143]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #10
    zip1 v16.2d, v16.2d, v30.2d
    adcs x15, x15, x4
    stp x13, x15, [x0, #176]
    ldp x13, x15, [x0, #192]
    ushr v30.2d, v16.2d, #25
    ubfx x4, x10, #54, #3
    ldp x6, x12, [x1, #432]
    trn1 v16.4s, v29.4s, v30.4s
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    srshl v16.4s, v16.4s, v31.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ldur d17, [x27, #150]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    ldur d30, [x28, #150]
    add x10, x6, x10, asr #57
    bfi x4, x10, #3, #57
    zip1 v17.2d, v17.2d, v30.2d
    ldp x6, x11, [x1, #448]
    ldp x5, x17, [x2, #224]
    shl v29.2d, v17.2d, #2
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ushr v30.2d, v17.2d, #26
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    trn1 v17.4s, v29.4s, v30.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    srshl v17.4s, v17.4s, v31.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #60
    zip1 v3.2d, v16.2d, v17.2d
    adcs x13, x13, x4
    ubfx x4, x10, #4, #53
    zip2 v7.2d, v16.2d, v17.2d
    ldp x6, x12, [x1, #464]
    sub x5, x17, x6
    str q3, [x3, #448]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    str q7, [x25, #448]
    sub v15.4s, v17.4s, v16.4s
    addp v11.4s, v3.4s, v7.4s
    str q11, [x30, #880]
    str q15, [x30, #1024]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    sub v16.4s, v1.4s, v0.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    sub v17.4s, v3.4s, v2.4s
    orr x4, x4, x10, lsl #53
    adcs x15, x15, x4
    sub v18.4s, v2.4s, v0.4s
    stp x13, x15, [x0, #192]
    ldp x13, x15, [x0, #208]
    ubfx x4, x10, #11, #46
    sub v19.4s, v3.4s, v1.4s
    ldp x6, x11, [x1, #480]
    ldp x5, x17, [x2, #240]
    sub v20.4s, v17.4s, v16.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q16, [x26, #16]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    str q17, [x26, #160]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    str q18, [x26, #304]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #46
    str q19, [x26, #448]
    adcs x13, x13, x4
    ubfx x4, x10, #18, #39
    str q20, [x26, #592]
    ldp x6, x12, [x1, #496]
    sub x5, x17, x6
    sub v16.4s, v5.4s, v4.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v17.4s, v7.4s, v6.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    sub v18.4s, v6.4s, v4.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    sub v19.4s, v7.4s, v5.4s
    orr x4, x4, x10, lsl #39
    adcs x15, x15, x4
    sub v20.4s, v17.4s, v16.4s
    stp x13, x15, [x0, #208]
    ldp x13, x15, [x0, #224]
    str q16, [x20, #16]
    ubfx x4, x10, #25, #32
    add x1, x1, #512
    ldp x6, x11, [x1, #0]
    str q17, [x20, #160]
    ldp x5, x17, [x2, #256]
    sub x5, x5, x6
    str q18, [x20, #304]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q19, [x20, #448]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q20, [x20, #592]
    sub v21.4s, v9.4s, v8.4s
    sub v22.4s, v13.4s, v12.4s
    str q21, [x30, #1168]
    str q22, [x30, #1312]
    sub v21.4s, v11.4s, v10.4s
    sub v22.4s, v15.4s, v14.4s
    str q21, [x30, #1456]
    str q22, [x30, #1600]
    sub v21.4s, v10.4s, v8.4s
    sub v22.4s, v14.4s, v12.4s
    str q21, [x30, #1744]
    str q22, [x30, #1888]
    sub v21.4s, v11.4s, v9.4s
    sub v22.4s, v15.4s, v13.4s
    str q21, [x30, #2032]
    str q22, [x30, #2176]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    ldur d16, [x7, #28]
    orr x4, x4, x10, lsl #32
    adcs x13, x13, x4
    ldur d30, [x19, #28]
    ubfx x4, x10, #32, #25
    ldp x6, x12, [x1, #16]
    zip1 v16.2d, v16.2d, v30.2d
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    ushr v29.2d, v16.2d, #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ushr v30.2d, v16.2d, #29
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    trn1 v16.4s, v29.4s, v30.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #25
    srshl v16.4s, v16.4s, v31.4s
    adcs x15, x15, x4
    stp x13, x15, [x0, #224]
    ldur d17, [x7, #35]
    ldp x13, x15, [x0, #240]
    ubfx x4, x10, #39, #18
    ldur d30, [x19, #35]
    ldp x6, x11, [x1, #32]
    ldp x5, x17, [x2, #272]
    sub x5, x5, x6
    zip1 v17.2d, v17.2d, v30.2d
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ushr v29.2d, v17.2d, #2
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ushr v30.2d, v17.2d, #30
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    trn1 v17.4s, v29.4s, v30.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #18
    adcs x13, x13, x4
    srshl v17.4s, v17.4s, v31.4s
    ubfx x4, x10, #46, #11
    ldp x6, x12, [x1, #48]
    zip1 v0.2d, v16.2d, v17.2d
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    zip2 v4.2d, v16.2d, v17.2d
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    str q0, [x3, #32]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    str q4, [x25, #32]
    sub v12.4s, v17.4s, v16.4s
    addp v8.4s, v0.4s, v4.4s
    str q8, [x30, #32]
    str q12, [x30, #176]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #11
    ldur d16, [x7, #156]
    adcs x15, x15, x4
    stp x13, x15, [x0, #240]
    ldur d30, [x19, #156]
    ldp x13, x15, [x0, #256]
    ubfx x4, x10, #53, #4
    zip1 v16.2d, v16.2d, v30.2d
    ldp x6, x11, [x1, #64]
    ldp x5, x17, [x2, #288]
    sub x5, x5, x6
    ushr v29.2d, v16.2d, #3
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ushr v30.2d, v16.2d, #31
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    trn1 v16.4s, v29.4s, v30.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    srshl v16.4s, v16.4s, v31.4s
    add x10, x6, x10, asr #57
    bfi x4, x10, #4, #57
    ldur d17, [x7, #163]
    ldp x6, x12, [x1, #80]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    ldur d30, [x19, #163]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    zip1 v17.2d, v17.2d, v30.2d
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ushr v29.2d, v17.2d, #4
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ushr v30.2d, v17.2d, #32
    orr x4, x4, x10, lsl #61
    adcs x13, x13, x4
    ubfx x4, x10, #3, #54
    trn1 v17.4s, v29.4s, v30.4s
    ldp x6, x11, [x1, #96]
    ldp x5, x17, [x2, #304]
    srshl v17.4s, v17.4s, v31.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    zip1 v1.2d, v16.2d, v17.2d
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    zip2 v5.2d, v16.2d, v17.2d
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    str q1, [x3, #176]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #54
    str q5, [x25, #176]
    sub v13.4s, v17.4s, v16.4s
    addp v9.4s, v1.4s, v5.4s
    str q9, [x30, #320]
    str q13, [x30, #464]
    adcs x15, x15, x4
    stp x13, x15, [x0, #256]
    ldur d16, [x27, #28]
    ldp x13, x15, [x0, #272]
    ubfx x4, x10, #10, #47
    ldur d30, [x28, #28]
    ldp x6, x12, [x1, #112]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    zip1 v16.2d, v16.2d, v30.2d
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ushr v29.2d, v16.2d, #5
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ldur d16, [x27, #29]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ldur d30, [x28, #29]
    orr x4, x4, x10, lsl #47
    adcs x13, x13, x4
    zip1 v16.2d, v16.2d, v30.2d
    ubfx x4, x10, #17, #40
    ldp x6, x11, [x1, #128]
    ldp x5, x17, [x2, #320]
    ushr v30.2d, v16.2d, #25
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    trn1 v16.4s, v29.4s, v30.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    srshl v16.4s, v16.4s, v31.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ldur d17, [x27, #36]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #40
    ldur d30, [x28, #36]
    adcs x15, x15, x4
    stp x13, x15, [x0, #272]
    zip1 v17.2d, v17.2d, v30.2d
    ldp x13, x15, [x0, #288]
    ubfx x4, x10, #24, #33
    shl v29.2d, v17.2d, #2
    ldp x6, x12, [x1, #144]
    sub x5, x17, x6
    ushr v30.2d, v17.2d, #26
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    trn1 v17.4s, v29.4s, v30.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    srshl v17.4s, v17.4s, v31.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    zip1 v2.2d, v16.2d, v17.2d
    orr x4, x4, x10, lsl #33
    adcs x13, x13, x4
    zip2 v6.2d, v16.2d, v17.2d
    ubfx x4, x10, #31, #26
    ldp x6, x11, [x1, #160]
    ldp x5, x17, [x2, #336]
    str q2, [x3, #320]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q6, [x25, #320]
    sub v14.4s, v17.4s, v16.4s
    addp v10.4s, v2.4s, v6.4s
    str q10, [x30, #608]
    str q14, [x30, #752]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ldur d16, [x27, #157]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ldur d30, [x28, #157]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    zip1 v16.2d, v16.2d, v30.2d
    orr x4, x4, x10, lsl #26
    adcs x15, x15, x4
    stp x13, x15, [x0, #288]
    shl v29.2d, v16.2d, #1
    ldp x13, x15, [x0, #304]
    ubfx x4, x10, #38, #19
    ushr v30.2d, v16.2d, #27
    ldp x6, x12, [x1, #176]
    sub x5, x17, x6
    trn1 v16.4s, v29.4s, v30.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    srshl v16.4s, v16.4s, v31.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ldur d17, [x27, #164]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ldur d30, [x28, #164]
    orr x4, x4, x10, lsl #19
    adcs x13, x13, x4
    zip1 v17.2d, v17.2d, v30.2d
    ubfx x4, x10, #45, #12
    ldp x6, x11, [x1, #192]
    ushr v30.2d, v17.2d, #28
    ldp x5, x17, [x2, #352]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    trn1 v17.4s, v17.4s, v30.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    srshl v17.4s, v17.4s, v31.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    zip1 v3.2d, v16.2d, v17.2d
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    zip2 v7.2d, v16.2d, v17.2d
    orr x4, x4, x10, lsl #12
    adcs x15, x15, x4
    stp x13, x15, [x0, #304]
    str q3, [x3, #464]
    ldp x13, x15, [x0, #320]
    ubfx x4, x10, #52, #5
    str q7, [x25, #464]
    sub v15.4s, v17.4s, v16.4s
    addp v11.4s, v3.4s, v7.4s
    str q11, [x30, #896]
    str q15, [x30, #1040]
    ldp x6, x12, [x1, #208]
    sub x5, x17, x6
    sub v16.4s, v1.4s, v0.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v17.4s, v3.4s, v2.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v18.4s, v2.4s, v0.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    sub v19.4s, v3.4s, v1.4s
    bfi x4, x10, #5, #57
    ldp x6, x11, [x1, #224]
    sub v20.4s, v17.4s, v16.4s
    ldp x5, x17, [x2, #368]
    sub x5, x5, x6
    str q16, [x26, #32]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q17, [x26, #176]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    str q18, [x26, #320]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    str q19, [x26, #464]
    orr x4, x4, x10, lsl #62
    adcs x13, x13, x4
    str q20, [x26, #608]
    ubfx x4, x10, #2, #55
    ldp x6, x12, [x1, #240]
    sub v16.4s, v5.4s, v4.4s
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v17.4s, v7.4s, v6.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v18.4s, v6.4s, v4.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    sub v19.4s, v7.4s, v5.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #55
    sub v20.4s, v17.4s, v16.4s
    adcs x15, x15, x4
    stp x13, x15, [x0, #320]
    ldp x13, x15, [x0, #336]
    str q16, [x20, #32]
    ubfx x4, x10, #9, #48
    ldp x6, x11, [x1, #256]
    str q17, [x20, #176]
    ldp x5, x17, [x2, #384]
    sub x5, x5, x6
    str q18, [x20, #320]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q19, [x20, #464]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q20, [x20, #608]
    sub v21.4s, v9.4s, v8.4s
    sub v22.4s, v13.4s, v12.4s
    str q21, [x30, #1184]
    str q22, [x30, #1328]
    sub v21.4s, v11.4s, v10.4s
    sub v22.4s, v15.4s, v14.4s
    str q21, [x30, #1472]
    str q22, [x30, #1616]
    sub v21.4s, v10.4s, v8.4s
    sub v22.4s, v14.4s, v12.4s
    str q21, [x30, #1760]
    str q22, [x30, #1904]
    sub v21.4s, v11.4s, v9.4s
    sub v22.4s, v15.4s, v13.4s
    str q21, [x30, #2048]
    str q22, [x30, #2192]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    ldur d16, [x7, #42]
    orr x4, x4, x10, lsl #48
    adcs x13, x13, x4
    ldur d30, [x19, #42]
    ubfx x4, x10, #16, #41
    ldp x6, x12, [x1, #272]
    zip1 v16.2d, v16.2d, v30.2d
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    ushr v29.2d, v16.2d, #3
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ushr v30.2d, v16.2d, #31
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    trn1 v16.4s, v29.4s, v30.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #41
    srshl v16.4s, v16.4s, v31.4s
    adcs x15, x15, x4
    stp x13, x15, [x0, #336]
    ldur d17, [x7, #49]
    ldp x13, x15, [x0, #352]
    ubfx x4, x10, #23, #34
    ldp x6, x11, [x1, #288]
    ldur d30, [x19, #49]
    ldp x5, x17, [x2, #400]
    sub x5, x5, x6
    zip1 v17.2d, v17.2d, v30.2d
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ushr v29.2d, v17.2d, #4
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ushr v30.2d, v17.2d, #32
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    trn1 v17.4s, v29.4s, v30.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #34
    adcs x13, x13, x4
    srshl v17.4s, v17.4s, v31.4s
    ubfx x4, x10, #30, #27
    ldp x6, x12, [x1, #304]
    zip1 v0.2d, v16.2d, v17.2d
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    zip2 v4.2d, v16.2d, v17.2d
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    str q0, [x3, #48]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    str q4, [x25, #48]
    sub v12.4s, v17.4s, v16.4s
    addp v8.4s, v0.4s, v4.4s
    str q8, [x30, #48]
    str q12, [x30, #192]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #27
    ldur d16, [x7, #170]
    adcs x15, x15, x4
    stp x13, x15, [x0, #352]
    ldur d30, [x19, #170]
    ldp x13, x15, [x0, #368]
    ubfx x4, x10, #37, #20
    zip1 v16.2d, v16.2d, v30.2d
    ldp x6, x11, [x1, #320]
    ldp x5, x17, [x2, #416]
    sub x5, x5, x6
    ushr v29.2d, v16.2d, #5
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ldur d16, [x7, #171]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d30, [x19, #171]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    zip1 v16.2d, v16.2d, v30.2d
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #20
    adcs x13, x13, x4
    ushr v30.2d, v16.2d, #25
    ubfx x4, x10, #44, #13
    ldp x6, x12, [x1, #336]
    trn1 v16.4s, v29.4s, v30.4s
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    srshl v16.4s, v16.4s, v31.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ldur d17, [x7, #178]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ldur d30, [x19, #178]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #13
    zip1 v17.2d, v17.2d, v30.2d
    adcs x15, x15, x4
    stp x13, x15, [x0, #368]
    shl v29.2d, v17.2d, #2
    ldp x13, x15, [x0, #384]
    ubfx x4, x10, #51, #6
    ushr v30.2d, v17.2d, #26
    ldp x6, x11, [x1, #352]
    ldp x5, x17, [x2, #432]
    trn1 v17.4s, v29.4s, v30.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    srshl v17.4s, v17.4s, v31.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    zip1 v1.2d, v16.2d, v17.2d
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    zip2 v5.2d, v16.2d, v17.2d
    add x10, x6, x10, asr #57
    bfi x4, x10, #6, #57
    str q1, [x3, #192]
    ldp x6, x12, [x1, #368]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    str q5, [x25, #192]
    sub v13.4s, v17.4s, v16.4s
    addp v9.4s, v1.4s, v5.4s
    str q9, [x30, #336]
    str q13, [x30, #480]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ldur d16, [x27, #43]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ldur d30, [x28, #43]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    zip1 v16.2d, v16.2d, v30.2d
    orr x4, x4, x10, lsl #63
    adcs x13, x13, x4
    ubfx x4, x10, #1, #56
    shl v29.2d, v16.2d, #1
    ldp x6, x11, [x1, #384]
    ldp x5, x17, [x2, #448]
    ushr v30.2d, v16.2d, #27
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    trn1 v16.4s, v29.4s, v30.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    srshl v16.4s, v16.4s, v31.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ldur d17, [x27, #50]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #56
    ldur d30, [x28, #50]
    adcs x15, x15, x4
    stp x13, x15, [x0, #384]
    zip1 v17.2d, v17.2d, v30.2d
    ldp x13, x15, [x0, #400]
    ubfx x4, x10, #8, #49
    ushr v30.2d, v17.2d, #28
    ldp x6, x12, [x1, #400]
    sub x5, x17, x6
    trn1 v17.4s, v17.4s, v30.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    srshl v17.4s, v17.4s, v31.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    zip1 v2.2d, v16.2d, v17.2d
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    zip2 v6.2d, v16.2d, v17.2d
    orr x4, x4, x10, lsl #49
    adcs x13, x13, x4
    str q2, [x3, #336]
    ubfx x4, x10, #15, #42
    ldp x6, x11, [x1, #416]
    ldp x5, x17, [x2, #464]
    str q6, [x25, #336]
    sub v14.4s, v17.4s, v16.4s
    addp v10.4s, v2.4s, v6.4s
    str q10, [x30, #624]
    str q14, [x30, #768]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ldur d16, [x27, #171]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ldur d30, [x28, #171]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    zip1 v16.2d, v16.2d, v30.2d
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #42
    ushr v29.2d, v16.2d, #1
    adcs x15, x15, x4
    stp x13, x15, [x0, #400]
    ushr v30.2d, v16.2d, #29
    ldp x13, x15, [x0, #416]
    ubfx x4, x10, #22, #35
    trn1 v16.4s, v29.4s, v30.4s
    ldp x6, x12, [x1, #432]
    sub x5, x17, x6
    srshl v16.4s, v16.4s, v31.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ldur d17, [x27, #178]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ldur d30, [x28, #178]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    zip1 v17.2d, v17.2d, v30.2d
    orr x4, x4, x10, lsl #35
    adcs x13, x13, x4
    ushr v29.2d, v17.2d, #2
    ubfx x4, x10, #29, #28
    ldp x6, x11, [x1, #448]
    ushr v30.2d, v17.2d, #30
    ldp x5, x17, [x2, #480]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    trn1 v17.4s, v29.4s, v30.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    srshl v17.4s, v17.4s, v31.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    zip1 v3.2d, v16.2d, v17.2d
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    zip2 v7.2d, v16.2d, v17.2d
    orr x4, x4, x10, lsl #28
    adcs x15, x15, x4
    stp x13, x15, [x0, #416]
    str q3, [x3, #480]
    ldp x13, x15, [x0, #432]
    ubfx x4, x10, #36, #21
    str q7, [x25, #480]
    sub v15.4s, v17.4s, v16.4s
    addp v11.4s, v3.4s, v7.4s
    str q11, [x30, #912]
    str q15, [x30, #1056]
    ldp x6, x12, [x1, #464]
    sub x5, x17, x6
    sub v16.4s, v1.4s, v0.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v17.4s, v3.4s, v2.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    sub v18.4s, v2.4s, v0.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    sub v19.4s, v3.4s, v1.4s
    orr x4, x4, x10, lsl #21
    adcs x13, x13, x4
    sub v20.4s, v17.4s, v16.4s
    ubfx x4, x10, #43, #14
    ldp x6, x11, [x1, #480]
    str q16, [x26, #48]
    ldp x5, x17, [x2, #496]
    sub x5, x5, x6
    str q17, [x26, #192]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    str q18, [x26, #336]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    str q19, [x26, #480]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    str q20, [x26, #624]
    orr x4, x4, x10, lsl #14
    adcs x15, x15, x4
    sub v16.4s, v5.4s, v4.4s
    stp x13, x15, [x0, #432]
    ldp x13, x15, [x0, #448]
    ubfx x4, x10, #50, #7
    sub v17.4s, v7.4s, v6.4s
    ldp x6, x12, [x1, #496]
    sub x5, x17, x6
    sub v18.4s, v6.4s, v4.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v19.4s, v7.4s, v5.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v20.4s, v17.4s, v16.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    str q16, [x20, #48]
    orr x4, x4, x10, lsl #7
    adcs x13, x13, x4
    str q17, [x20, #192]
    mov x4, #0
    add x1, x1, #512
    str q18, [x20, #336]
    ldp x6, x11, [x1, #0]
    add x2, x2, #512
    str q19, [x20, #480]
    ldp x5, x17, [x2, #0]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q20, [x20, #624]
    sub v21.4s, v9.4s, v8.4s
    sub v22.4s, v13.4s, v12.4s
    str q21, [x30, #1200]
    str q22, [x30, #1344]
    sub v21.4s, v11.4s, v10.4s
    sub v22.4s, v15.4s, v14.4s
    str q21, [x30, #1488]
    str q22, [x30, #1632]
    sub v21.4s, v10.4s, v8.4s
    sub v22.4s, v14.4s, v12.4s
    str q21, [x30, #1776]
    str q22, [x30, #1920]
    sub v21.4s, v11.4s, v9.4s
    sub v22.4s, v15.4s, v13.4s
    str q21, [x30, #2064]
    str q22, [x30, #2208]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ldur d16, [x7, #56]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ldur d30, [x19, #56]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    zip1 v16.2d, v16.2d, v30.2d
    bfi x4, x10, #0, #57
    ldp x6, x12, [x1, #16]
    ushr v29.2d, v16.2d, #5
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ldur d16, [x7, #57]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d30, [x19, #57]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    zip1 v16.2d, v16.2d, v30.2d
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #57
    ushr v30.2d, v16.2d, #25
    adcs x15, x15, x4
    stp x13, x15, [x0, #448]
    ldp x13, x15, [x0, #464]
    trn1 v16.4s, v29.4s, v30.4s
    ubfx x4, x10, #7, #50
    ldp x6, x11, [x1, #32]
    srshl v16.4s, v16.4s, v31.4s
    ldp x5, x17, [x2, #16]
    sub x5, x5, x6
    ldur d17, [x7, #64]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ldur d30, [x19, #64]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    zip1 v17.2d, v17.2d, v30.2d
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    shl v29.2d, v17.2d, #2
    orr x4, x4, x10, lsl #50
    adcs x13, x13, x4
    ushr v30.2d, v17.2d, #26
    ubfx x4, x10, #14, #43
    ldp x6, x12, [x1, #48]
    trn1 v17.4s, v29.4s, v30.4s
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    srshl v17.4s, v17.4s, v31.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    zip1 v0.2d, v16.2d, v17.2d
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    zip2 v4.2d, v16.2d, v17.2d
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #43
    str q0, [x3, #64]
    adcs x15, x15, x4
    stp x13, x15, [x0, #464]
    str q4, [x25, #64]
    sub v12.4s, v17.4s, v16.4s
    addp v8.4s, v0.4s, v4.4s
    str q8, [x30, #64]
    str q12, [x30, #208]
    ldp x13, x15, [x0, #480]
    ubfx x4, x10, #21, #36
    ldp x6, x11, [x1, #64]
    ldur d16, [x7, #185]
    ldp x5, x17, [x2, #32]
    sub x5, x5, x6
    ldur d30, [x19, #185]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    zip1 v16.2d, v16.2d, v30.2d
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    shl v29.2d, v16.2d, #1
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    ushr v30.2d, v16.2d, #27
    orr x4, x4, x10, lsl #36
    adcs x13, x13, x4
    trn1 v16.4s, v29.4s, v30.4s
    ubfx x4, x10, #28, #29
    ldp x6, x12, [x1, #80]
    srshl v16.4s, v16.4s, v31.4s
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    ldur d17, [x7, #192]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d30, [x19, #192]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    zip1 v17.2d, v17.2d, v30.2d
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #29
    ushr v30.2d, v17.2d, #28
    adcs x15, x15, x4
    stp x13, x15, [x0, #480]
    trn1 v17.4s, v17.4s, v30.4s
    ldp x13, x15, [x0, #496]
    ubfx x4, x10, #35, #22
    ldp x6, x11, [x1, #96]
    srshl v17.4s, v17.4s, v31.4s
    ldp x5, x17, [x2, #48]
    sub x5, x5, x6
    zip1 v1.2d, v16.2d, v17.2d
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    zip2 v5.2d, v16.2d, v17.2d
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q1, [x3, #208]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    str q5, [x25, #208]
    sub v13.4s, v17.4s, v16.4s
    addp v9.4s, v1.4s, v5.4s
    str q9, [x30, #352]
    str q13, [x30, #496]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #22
    adcs x13, x13, x4
    ldur d16, [x27, #57]
    ubfx x4, x10, #42, #15
    ldp x6, x12, [x1, #112]
    ldur d30, [x28, #57]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    zip1 v16.2d, v16.2d, v30.2d
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ushr v29.2d, v16.2d, #1
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    ushr v30.2d, v16.2d, #29
    add x10, x6, x10, asr #57
    add x10, x10, x14, lsl #49
    trn1 v16.4s, v29.4s, v30.4s
    orr x4, x4, x10, lsl #15
    adcs x15, x15, x4
    srshl v16.4s, v16.4s, v31.4s
    stp x13, x15, [x0, #496]
    ldp x13, x15, [x16, #0]
    ldur d17, [x27, #64]
    ubfx x4, x10, #49, #8
    ldp x6, x11, [x1, #128]
    ldp x5, x17, [x2, #64]
    ldur d30, [x28, #64]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    zip1 v17.2d, v17.2d, v30.2d
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ushr v29.2d, v17.2d, #2
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ushr v30.2d, v17.2d, #30
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #8
    trn1 v17.4s, v29.4s, v30.4s
    adcs x13, x13, x4
    ubfx x4, x10, #56, #1
    srshl v17.4s, v17.4s, v31.4s
    ldp x6, x12, [x1, #144]
    sub x5, x17, x6
    zip1 v2.2d, v16.2d, v17.2d
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    zip2 v6.2d, v16.2d, v17.2d
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q2, [x3, #352]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    str q6, [x25, #352]
    sub v14.4s, v17.4s, v16.4s
    addp v10.4s, v2.4s, v6.4s
    str q10, [x30, #640]
    str q14, [x30, #784]
    bfi x4, x10, #1, #57
    ldp x6, x11, [x1, #160]
    ldur d16, [x27, #185]
    ldp x5, x17, [x2, #80]
    sub x5, x5, x6
    ldur d30, [x28, #185]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    zip1 v16.2d, v16.2d, v30.2d
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ushr v29.2d, v16.2d, #3
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    ushr v30.2d, v16.2d, #31
    orr x4, x4, x10, lsl #58
    adcs x15, x15, x4
    trn1 v16.4s, v29.4s, v30.4s
    stp x13, x15, [x16, #0]
    ldp x13, x15, [x16, #16]
    srshl v16.4s, v16.4s, v31.4s
    ubfx x4, x10, #6, #51
    ldp x6, x12, [x1, #176]
    sub x5, x17, x6
    ldur d17, [x27, #192]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ldur d30, [x28, #192]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    zip1 v17.2d, v17.2d, v30.2d
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    ushr v29.2d, v17.2d, #4
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #51
    adcs x13, x13, x4
    ushr v30.2d, v17.2d, #32
    ubfx x4, x10, #13, #44
    ldp x6, x11, [x1, #192]
    trn1 v17.4s, v29.4s, v30.4s
    ldp x5, x17, [x2, #96]
    sub x5, x5, x6
    srshl v17.4s, v17.4s, v31.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    zip1 v3.2d, v16.2d, v17.2d
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    zip2 v7.2d, v16.2d, v17.2d
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    str q3, [x3, #496]
    orr x4, x4, x10, lsl #44
    adcs x15, x15, x4
    str q7, [x25, #496]
    sub v15.4s, v17.4s, v16.4s
    addp v11.4s, v3.4s, v7.4s
    str q11, [x30, #928]
    str q15, [x30, #1072]
    stp x13, x15, [x16, #16]
    ldp x13, x15, [x16, #32]
    sub v16.4s, v1.4s, v0.4s
    ubfx x4, x10, #20, #37
    ldp x6, x12, [x1, #208]
    sub v17.4s, v3.4s, v2.4s
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v18.4s, v2.4s, v0.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v19.4s, v3.4s, v1.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    sub v20.4s, v17.4s, v16.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #37
    str q16, [x26, #64]
    adcs x13, x13, x4
    ubfx x4, x10, #27, #30
    ldp x6, x11, [x1, #224]
    str q17, [x26, #208]
    ldp x5, x17, [x2, #112]
    sub x5, x5, x6
    str q18, [x26, #352]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q19, [x26, #496]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q20, [x26, #640]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    sub v16.4s, v5.4s, v4.4s
    orr x4, x4, x10, lsl #30
    adcs x15, x15, x4
    sub v17.4s, v7.4s, v6.4s
    stp x13, x15, [x16, #32]
    ldp x13, x15, [x16, #48]
    sub v18.4s, v6.4s, v4.4s
    ubfx x4, x10, #34, #23
    ldp x6, x12, [x1, #240]
    sub v19.4s, v7.4s, v5.4s
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub v20.4s, v17.4s, v16.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q16, [x20, #64]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    str q17, [x20, #208]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #23
    str q18, [x20, #352]
    adcs x13, x13, x4
    ubfx x4, x10, #41, #16
    str q19, [x20, #496]
    ldp x6, x11, [x1, #256]
    ldp x5, x17, [x2, #128]
    sub x5, x5, x6
    str q20, [x20, #640]
    sub v21.4s, v9.4s, v8.4s
    sub v22.4s, v13.4s, v12.4s
    str q21, [x30, #1216]
    str q22, [x30, #1360]
    sub v21.4s, v11.4s, v10.4s
    sub v22.4s, v15.4s, v14.4s
    str q21, [x30, #1504]
    str q22, [x30, #1648]
    sub v21.4s, v10.4s, v8.4s
    sub v22.4s, v14.4s, v12.4s
    str q21, [x30, #1792]
    str q22, [x30, #1936]
    sub v21.4s, v11.4s, v9.4s
    sub v22.4s, v15.4s, v13.4s
    str q21, [x30, #2080]
    str q22, [x30, #2224]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ldur d16, [x7, #71]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d30, [x19, #71]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    zip1 v16.2d, v16.2d, v30.2d
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #16
    adcs x15, x15, x4
    shl v29.2d, v16.2d, #1
    stp x13, x15, [x16, #48]
    ldp x13, x15, [x16, #64]
    ushr v30.2d, v16.2d, #27
    ubfx x4, x10, #48, #9
    ldp x6, x12, [x1, #272]
    trn1 v16.4s, v29.4s, v30.4s
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    srshl v16.4s, v16.4s, v31.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d17, [x7, #78]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    ldur d30, [x19, #78]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #9
    zip1 v17.2d, v17.2d, v30.2d
    adcs x13, x13, x4
    ubfx x4, x10, #55, #2
    ushr v30.2d, v17.2d, #28
    ldp x6, x11, [x1, #288]
    ldp x5, x17, [x2, #144]
    trn1 v17.4s, v17.4s, v30.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    srshl v17.4s, v17.4s, v31.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    zip1 v0.2d, v16.2d, v17.2d
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    zip2 v4.2d, v16.2d, v17.2d
    add x10, x6, x10, asr #57
    bfi x4, x10, #2, #57
    str q0, [x3, #80]
    ldp x6, x12, [x1, #304]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    str q4, [x25, #80]
    sub v12.4s, v17.4s, v16.4s
    addp v8.4s, v0.4s, v4.4s
    str q8, [x30, #80]
    str q12, [x30, #224]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ldur d16, [x7, #199]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ldur d30, [x19, #199]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    zip1 v16.2d, v16.2d, v30.2d
    orr x4, x4, x10, lsl #59
    adcs x15, x15, x4
    stp x13, x15, [x16, #64]
    ushr v29.2d, v16.2d, #1
    ldp x13, x15, [x16, #80]
    ubfx x4, x10, #5, #52
    ushr v30.2d, v16.2d, #29
    ldp x6, x11, [x1, #320]
    ldp x5, x17, [x2, #160]
    trn1 v16.4s, v29.4s, v30.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    srshl v16.4s, v16.4s, v31.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d17, [x7, #206]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    ldur d30, [x19, #206]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #52
    zip1 v17.2d, v17.2d, v30.2d
    adcs x13, x13, x4
    ubfx x4, x10, #12, #45
    ushr v29.2d, v17.2d, #2
    ldp x6, x12, [x1, #336]
    sub x5, x17, x6
    ushr v30.2d, v17.2d, #30
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    trn1 v17.4s, v29.4s, v30.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    srshl v17.4s, v17.4s, v31.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    zip1 v1.2d, v16.2d, v17.2d
    orr x4, x4, x10, lsl #45
    adcs x15, x15, x4
    zip2 v5.2d, v16.2d, v17.2d
    stp x13, x15, [x16, #80]
    ldp x13, x15, [x16, #96]
    ubfx x4, x10, #19, #38
    str q1, [x3, #224]
    ldp x6, x11, [x1, #352]
    ldp x5, x17, [x2, #176]
    str q5, [x25, #224]
    sub v13.4s, v17.4s, v16.4s
    addp v9.4s, v1.4s, v5.4s
    str q9, [x30, #368]
    str q13, [x30, #512]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ldur d16, [x27, #71]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ldur d30, [x28, #71]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    zip1 v16.2d, v16.2d, v30.2d
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #38
    ushr v29.2d, v16.2d, #3
    adcs x13, x13, x4
    ubfx x4, x10, #26, #31
    ushr v30.2d, v16.2d, #31
    ldp x6, x12, [x1, #368]
    sub x5, x17, x6
    trn1 v16.4s, v29.4s, v30.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    srshl v16.4s, v16.4s, v31.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ldur d17, [x27, #78]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ldur d30, [x28, #78]
    orr x4, x4, x10, lsl #31
    adcs x15, x15, x4
    zip1 v17.2d, v17.2d, v30.2d
    stp x13, x15, [x16, #96]
    ldp x13, x15, [x16, #112]
    ushr v29.2d, v17.2d, #4
    ubfx x4, x10, #33, #24
    ldp x6, x11, [x1, #384]
    ldp x5, x17, [x2, #192]
    ushr v30.2d, v17.2d, #32
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    trn1 v17.4s, v29.4s, v30.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    srshl v17.4s, v17.4s, v31.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    zip1 v2.2d, v16.2d, v17.2d
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #24
    zip2 v6.2d, v16.2d, v17.2d
    adcs x13, x13, x4
    ubfx x4, x10, #40, #17
    str q2, [x3, #368]
    ldp x6, x12, [x1, #400]
    sub x5, x17, x6
    str q6, [x25, #368]
    sub v14.4s, v17.4s, v16.4s
    addp v10.4s, v2.4s, v6.4s
    str q10, [x30, #656]
    str q14, [x30, #800]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ldur d16, [x27, #199]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ldur d30, [x28, #199]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    zip1 v16.2d, v16.2d, v30.2d
    orr x4, x4, x10, lsl #17
    adcs x15, x15, x4
    ushr v29.2d, v16.2d, #5
    stp x13, x15, [x16, #112]
    ldp x13, x15, [x16, #128]
    ldur d16, [x27, #200]
    ubfx x4, x10, #47, #10
    ldp x6, x11, [x1, #416]
    ldp x5, x17, [x2, #208]
    ldur d30, [x28, #200]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    zip1 v16.2d, v16.2d, v30.2d
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ushr v30.2d, v16.2d, #25
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    trn1 v16.4s, v29.4s, v30.4s
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    srshl v16.4s, v16.4s, v31.4s
    orr x4, x4, x10, lsl #10
    adcs x13, x13, x4
    ubfx x4, x10, #54, #3
    ldur d17, [x27, #207]
    ldp x6, x12, [x1, #432]
    sub x5, x17, x6
    ldur d30, [x28, #207]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    zip1 v17.2d, v17.2d, v30.2d
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    shl v29.2d, v17.2d, #2
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ushr v30.2d, v17.2d, #26
    bfi x4, x10, #3, #57
    ldp x6, x11, [x1, #448]
    trn1 v17.4s, v29.4s, v30.4s
    ldp x5, x17, [x2, #224]
    sub x5, x5, x6
    srshl v17.4s, v17.4s, v31.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    zip1 v3.2d, v16.2d, v17.2d
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    zip2 v7.2d, v16.2d, v17.2d
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    str q3, [x3, #512]
    orr x4, x4, x10, lsl #60
    adcs x15, x15, x4
    str q7, [x25, #512]
    sub v15.4s, v17.4s, v16.4s
    addp v11.4s, v3.4s, v7.4s
    str q11, [x30, #944]
    str q15, [x30, #1088]
    stp x13, x15, [x16, #128]
    ldp x13, x15, [x16, #144]
    sub v16.4s, v1.4s, v0.4s
    ubfx x4, x10, #4, #53
    ldp x6, x12, [x1, #464]
    sub x5, x17, x6
    sub v17.4s, v3.4s, v2.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v18.4s, v2.4s, v0.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v19.4s, v3.4s, v1.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    sub v20.4s, v17.4s, v16.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #53
    str q16, [x26, #80]
    adcs x13, x13, x4
    ubfx x4, x10, #11, #46
    ldp x6, x11, [x1, #480]
    str q17, [x26, #224]
    ldp x5, x17, [x2, #240]
    sub x5, x5, x6
    str q18, [x26, #368]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q19, [x26, #512]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q20, [x26, #656]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    sub v16.4s, v5.4s, v4.4s
    orr x4, x4, x10, lsl #46
    adcs x15, x15, x4
    sub v17.4s, v7.4s, v6.4s
    stp x13, x15, [x16, #144]
    ldp x13, x15, [x16, #160]
    sub v18.4s, v6.4s, v4.4s
    ubfx x4, x10, #18, #39
    ldp x6, x12, [x1, #496]
    sub v19.4s, v7.4s, v5.4s
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v20.4s, v17.4s, v16.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q16, [x20, #80]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    str q17, [x20, #224]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #39
    str q18, [x20, #368]
    adcs x13, x13, x4
    ubfx x4, x10, #25, #32
    add x1, x1, #512
    str q19, [x20, #512]
    ldp x6, x11, [x1, #0]
    ldp x5, x17, [x2, #256]
    str q20, [x20, #656]
    sub v21.4s, v9.4s, v8.4s
    sub v22.4s, v13.4s, v12.4s
    str q21, [x30, #1232]
    str q22, [x30, #1376]
    sub v21.4s, v11.4s, v10.4s
    sub v22.4s, v15.4s, v14.4s
    str q21, [x30, #1520]
    str q22, [x30, #1664]
    sub v21.4s, v10.4s, v8.4s
    sub v22.4s, v14.4s, v12.4s
    str q21, [x30, #1808]
    str q22, [x30, #1952]
    sub v21.4s, v11.4s, v9.4s
    sub v22.4s, v15.4s, v13.4s
    str q21, [x30, #2096]
    str q22, [x30, #2240]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ldur d16, [x7, #85]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ldur d30, [x19, #85]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    zip1 v16.2d, v16.2d, v30.2d
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #32
    ushr v29.2d, v16.2d, #1
    adcs x15, x15, x4
    stp x13, x15, [x16, #160]
    ushr v30.2d, v16.2d, #29
    ldp x13, x15, [x16, #176]
    ubfx x4, x10, #32, #25
    trn1 v16.4s, v29.4s, v30.4s
    ldp x6, x12, [x1, #16]
    sub x5, x17, x6
    srshl v16.4s, v16.4s, v31.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ldur d17, [x7, #92]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ldur d30, [x19, #92]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    zip1 v17.2d, v17.2d, v30.2d
    orr x4, x4, x10, lsl #25
    adcs x13, x13, x4
    ushr v29.2d, v17.2d, #2
    ubfx x4, x10, #39, #18
    ldp x6, x11, [x1, #32]
    ldp x5, x17, [x2, #272]
    ushr v30.2d, v17.2d, #30
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    trn1 v17.4s, v29.4s, v30.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    srshl v17.4s, v17.4s, v31.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    zip1 v0.2d, v16.2d, v17.2d
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    zip2 v4.2d, v16.2d, v17.2d
    orr x4, x4, x10, lsl #18
    adcs x15, x15, x4
    stp x13, x15, [x16, #176]
    str q0, [x3, #96]
    ldp x13, x15, [x16, #192]
    ubfx x4, x10, #46, #11
    str q4, [x25, #96]
    sub v12.4s, v17.4s, v16.4s
    addp v8.4s, v0.4s, v4.4s
    str q8, [x30, #96]
    str q12, [x30, #240]
    ldp x6, x12, [x1, #48]
    sub x5, x17, x6
    ldur d16, [x7, #213]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ldur d30, [x19, #213]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    zip1 v16.2d, v16.2d, v30.2d
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ushr v29.2d, v16.2d, #3
    orr x4, x4, x10, lsl #11
    adcs x13, x13, x4
    ushr v30.2d, v16.2d, #31
    ubfx x4, x10, #53, #4
    ldp x6, x11, [x1, #64]
    trn1 v16.4s, v29.4s, v30.4s
    ldp x5, x17, [x2, #288]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    srshl v16.4s, v16.4s, v31.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ldur d17, [x7, #220]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ldur d30, [x19, #220]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    zip1 v17.2d, v17.2d, v30.2d
    bfi x4, x10, #4, #57
    ldp x6, x12, [x1, #80]
    sub x5, x17, x6
    ushr v29.2d, v17.2d, #4
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ushr v30.2d, v17.2d, #32
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    trn1 v17.4s, v29.4s, v30.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    srshl v17.4s, v17.4s, v31.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #61
    zip1 v1.2d, v16.2d, v17.2d
    adcs x15, x15, x4
    stp x13, x15, [x16, #192]
    ldp x13, x15, [x16, #208]
    zip2 v5.2d, v16.2d, v17.2d
    ubfx x4, x10, #3, #54
    ldp x6, x11, [x1, #96]
    str q1, [x3, #240]
    ldp x5, x17, [x2, #304]
    sub x5, x5, x6
    str q5, [x25, #240]
    sub v13.4s, v17.4s, v16.4s
    addp v9.4s, v1.4s, v5.4s
    str q9, [x30, #384]
    str q13, [x30, #528]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ldur d16, [x27, #85]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ldur d30, [x28, #85]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    zip1 v16.2d, v16.2d, v30.2d
    orr x4, x4, x10, lsl #54
    adcs x13, x13, x4
    ushr v29.2d, v16.2d, #5
    ubfx x4, x10, #10, #47
    ldp x6, x12, [x1, #112]
    ldur d16, [x27, #86]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ldur d30, [x28, #86]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    zip1 v16.2d, v16.2d, v30.2d
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    ushr v30.2d, v16.2d, #25
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #47
    trn1 v16.4s, v29.4s, v30.4s
    adcs x15, x15, x4
    stp x13, x15, [x16, #208]
    ldp x13, x15, [x16, #224]
    srshl v16.4s, v16.4s, v31.4s
    ubfx x4, x10, #17, #40
    ldp x6, x11, [x1, #128]
    ldur d17, [x27, #93]
    ldp x5, x17, [x2, #320]
    sub x5, x5, x6
    ldur d30, [x28, #93]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    zip1 v17.2d, v17.2d, v30.2d
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    shl v29.2d, v17.2d, #2
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    ushr v30.2d, v17.2d, #26
    orr x4, x4, x10, lsl #40
    adcs x13, x13, x4
    trn1 v17.4s, v29.4s, v30.4s
    ubfx x4, x10, #24, #33
    ldp x6, x12, [x1, #144]
    srshl v17.4s, v17.4s, v31.4s
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    zip1 v2.2d, v16.2d, v17.2d
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    zip2 v6.2d, v16.2d, v17.2d
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    str q2, [x3, #384]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #33
    str q6, [x25, #384]
    sub v14.4s, v17.4s, v16.4s
    addp v10.4s, v2.4s, v6.4s
    str q10, [x30, #672]
    str q14, [x30, #816]
    adcs x15, x15, x4
    stp x13, x15, [x16, #224]
    ldur d16, [x27, #214]
    ldp x13, x15, [x16, #240]
    ubfx x4, x10, #31, #26
    ldp x6, x11, [x1, #160]
    ldur d30, [x28, #214]
    ldp x5, x17, [x2, #336]
    sub x5, x5, x6
    zip1 v16.2d, v16.2d, v30.2d
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    shl v29.2d, v16.2d, #1
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ushr v30.2d, v16.2d, #27
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    trn1 v16.4s, v29.4s, v30.4s
    orr x4, x4, x10, lsl #26
    adcs x13, x13, x4
    srshl v16.4s, v16.4s, v31.4s
    ubfx x4, x10, #38, #19
    ldp x6, x12, [x1, #176]
    ldur d17, [x27, #221]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    ldur d30, [x28, #221]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    zip1 v17.2d, v17.2d, v30.2d
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    ushr v30.2d, v17.2d, #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #19
    trn1 v17.4s, v17.4s, v30.4s
    adcs x15, x15, x4
    stp x13, x15, [x16, #240]
    srshl v17.4s, v17.4s, v31.4s
    ldp x13, x15, [x16, #256]
    ubfx x4, x10, #45, #12
    zip1 v3.2d, v16.2d, v17.2d
    ldp x6, x11, [x1, #192]
    ldp x5, x17, [x2, #352]
    sub x5, x5, x6
    zip2 v7.2d, v16.2d, v17.2d
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q3, [x3, #528]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q7, [x25, #528]
    sub v15.4s, v17.4s, v16.4s
    addp v11.4s, v3.4s, v7.4s
    str q11, [x30, #960]
    str q15, [x30, #1104]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    sub v16.4s, v1.4s, v0.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #12
    adcs x13, x13, x4
    sub v17.4s, v3.4s, v2.4s
    ubfx x4, x10, #52, #5
    ldp x6, x12, [x1, #208]
    sub v18.4s, v2.4s, v0.4s
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub v19.4s, v3.4s, v1.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    sub v20.4s, v17.4s, v16.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    str q16, [x26, #96]
    add x10, x6, x10, asr #57
    bfi x4, x10, #5, #57
    str q17, [x26, #240]
    ldp x6, x11, [x1, #224]
    ldp x5, x17, [x2, #368]
    str q18, [x26, #384]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q19, [x26, #528]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    str q20, [x26, #672]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    sub v16.4s, v5.4s, v4.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #62
    sub v17.4s, v7.4s, v6.4s
    adcs x15, x15, x4
    stp x13, x15, [x16, #256]
    sub v18.4s, v6.4s, v4.4s
    ldp x13, x15, [x16, #272]
    ubfx x4, x10, #2, #55
    sub v19.4s, v7.4s, v5.4s
    ldp x6, x12, [x1, #240]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub v20.4s, v17.4s, v16.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    str q16, [x20, #96]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    str q17, [x20, #240]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    str q18, [x20, #384]
    orr x4, x4, x10, lsl #55
    adcs x13, x13, x4
    ubfx x4, x10, #9, #48
    str q19, [x20, #528]
    ldp x6, x11, [x1, #256]
    ldp x5, x17, [x2, #384]
    str q20, [x20, #672]
    sub v21.4s, v9.4s, v8.4s
    sub v22.4s, v13.4s, v12.4s
    str q21, [x30, #1248]
    str q22, [x30, #1392]
    sub v21.4s, v11.4s, v10.4s
    sub v22.4s, v15.4s, v14.4s
    str q21, [x30, #1536]
    str q22, [x30, #1680]
    sub v21.4s, v10.4s, v8.4s
    sub v22.4s, v14.4s, v12.4s
    str q21, [x30, #1824]
    str q22, [x30, #1968]
    sub v21.4s, v11.4s, v9.4s
    sub v22.4s, v15.4s, v13.4s
    str q21, [x30, #2112]
    str q22, [x30, #2256]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ldur d16, [x7, #99]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ldur d30, [x19, #99]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    zip1 v16.2d, v16.2d, v30.2d
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #48
    ushr v29.2d, v16.2d, #3
    adcs x15, x15, x4
    stp x13, x15, [x16, #272]
    ushr v30.2d, v16.2d, #31
    ldp x13, x15, [x16, #288]
    ubfx x4, x10, #16, #41
    trn1 v16.4s, v29.4s, v30.4s
    ldp x6, x12, [x1, #272]
    sub x5, x17, x6
    srshl v16.4s, v16.4s, v31.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ldur d17, [x7, #106]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ldur d30, [x19, #106]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    zip1 v17.2d, v17.2d, v30.2d
    orr x4, x4, x10, lsl #41
    adcs x13, x13, x4
    ushr v29.2d, v17.2d, #4
    ubfx x4, x10, #23, #34
    ldp x6, x11, [x1, #288]
    ldp x5, x17, [x2, #400]
    ushr v30.2d, v17.2d, #32
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    trn1 v17.4s, v29.4s, v30.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    srshl v17.4s, v17.4s, v31.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    zip1 v0.2d, v16.2d, v17.2d
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #34
    zip2 v4.2d, v16.2d, v17.2d
    adcs x15, x15, x4
    stp x13, x15, [x16, #288]
    str q0, [x3, #112]
    ldp x13, x15, [x16, #304]
    ubfx x4, x10, #30, #27
    str q4, [x25, #112]
    sub v12.4s, v17.4s, v16.4s
    addp v8.4s, v0.4s, v4.4s
    str q8, [x30, #112]
    str q12, [x30, #256]
    ldp x6, x12, [x1, #304]
    sub x5, x17, x6
    ldur d16, [x7, #227]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ldur d30, [x19, #227]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    zip1 v16.2d, v16.2d, v30.2d
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ushr v29.2d, v16.2d, #5
    orr x4, x4, x10, lsl #27
    adcs x13, x13, x4
    ldur d16, [x7, #228]
    ubfx x4, x10, #37, #20
    ldp x6, x11, [x1, #320]
    ldur d30, [x19, #228]
    ldp x5, x17, [x2, #416]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    zip1 v16.2d, v16.2d, v30.2d
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ushr v30.2d, v16.2d, #25
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    trn1 v16.4s, v29.4s, v30.4s
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    srshl v16.4s, v16.4s, v31.4s
    orr x4, x4, x10, lsl #20
    adcs x15, x15, x4
    stp x13, x15, [x16, #304]
    ldur d17, [x7, #235]
    ldp x13, x15, [x16, #320]
    ubfx x4, x10, #44, #13
    ldur d30, [x19, #235]
    ldp x6, x12, [x1, #336]
    sub x5, x17, x6
    zip1 v17.2d, v17.2d, v30.2d
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    shl v29.2d, v17.2d, #2
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ushr v30.2d, v17.2d, #26
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    trn1 v17.4s, v29.4s, v30.4s
    orr x4, x4, x10, lsl #13
    adcs x13, x13, x4
    srshl v17.4s, v17.4s, v31.4s
    ubfx x4, x10, #51, #6
    ldp x6, x11, [x1, #352]
    zip1 v1.2d, v16.2d, v17.2d
    ldp x5, x17, [x2, #432]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    zip2 v5.2d, v16.2d, v17.2d
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    str q1, [x3, #256]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    str q5, [x25, #256]
    sub v13.4s, v17.4s, v16.4s
    addp v9.4s, v1.4s, v5.4s
    str q9, [x30, #400]
    str q13, [x30, #544]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    ldur d16, [x27, #100]
    bfi x4, x10, #6, #57
    ldp x6, x12, [x1, #368]
    ldur d30, [x28, #100]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    zip1 v16.2d, v16.2d, v30.2d
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    shl v29.2d, v16.2d, #1
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    ushr v30.2d, v16.2d, #27
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #63
    trn1 v16.4s, v29.4s, v30.4s
    adcs x15, x15, x4
    stp x13, x15, [x16, #320]
    ldp x13, x15, [x16, #336]
    srshl v16.4s, v16.4s, v31.4s
    ubfx x4, x10, #1, #56
    ldp x6, x11, [x1, #384]
    ldur d17, [x27, #107]
    ldp x5, x17, [x2, #448]
    sub x5, x5, x6
    ldur d30, [x28, #107]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    zip1 v17.2d, v17.2d, v30.2d
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ushr v30.2d, v17.2d, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    trn1 v17.4s, v17.4s, v30.4s
    orr x4, x4, x10, lsl #56
    adcs x13, x13, x4
    srshl v17.4s, v17.4s, v31.4s
    ubfx x4, x10, #8, #49
    ldp x6, x12, [x1, #400]
    zip1 v2.2d, v16.2d, v17.2d
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    zip2 v6.2d, v16.2d, v17.2d
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q2, [x3, #400]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    str q6, [x25, #400]
    sub v14.4s, v17.4s, v16.4s
    addp v10.4s, v2.4s, v6.4s
    str q10, [x30, #688]
    str q14, [x30, #832]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #49
    ldur d16, [x27, #228]
    adcs x15, x15, x4
    stp x13, x15, [x16, #336]
    ldur d30, [x28, #228]
    ldp x13, x15, [x16, #352]
    ubfx x4, x10, #15, #42
    ldp x6, x11, [x1, #416]
    zip1 v16.2d, v16.2d, v30.2d
    ldp x5, x17, [x2, #464]
    sub x5, x5, x6
    ushr v29.2d, v16.2d, #1
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ushr v30.2d, v16.2d, #29
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    trn1 v16.4s, v29.4s, v30.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    srshl v16.4s, v16.4s, v31.4s
    orr x4, x4, x10, lsl #42
    adcs x13, x13, x4
    ldur d17, [x27, #235]
    ubfx x4, x10, #22, #35
    ldp x6, x12, [x1, #432]
    ldur d30, [x28, #235]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    zip1 v17.2d, v17.2d, v30.2d
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ushr v29.2d, v17.2d, #2
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    ushr v30.2d, v17.2d, #30
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #35
    trn1 v17.4s, v29.4s, v30.4s
    adcs x15, x15, x4
    stp x13, x15, [x16, #352]
    srshl v17.4s, v17.4s, v31.4s
    ldp x13, x15, [x16, #368]
    ubfx x4, x10, #29, #28
    ldp x6, x11, [x1, #448]
    zip1 v3.2d, v16.2d, v17.2d
    ldp x5, x17, [x2, #480]
    sub x5, x5, x6
    zip2 v7.2d, v16.2d, v17.2d
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q3, [x3, #544]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q7, [x25, #544]
    sub v15.4s, v17.4s, v16.4s
    addp v11.4s, v3.4s, v7.4s
    str q11, [x30, #976]
    str q15, [x30, #1120]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    sub v16.4s, v1.4s, v0.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #28
    adcs x13, x13, x4
    sub v17.4s, v3.4s, v2.4s
    ubfx x4, x10, #36, #21
    ldp x6, x12, [x1, #464]
    sub v18.4s, v2.4s, v0.4s
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub v19.4s, v3.4s, v1.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    sub v20.4s, v17.4s, v16.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    str q16, [x26, #112]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #21
    str q17, [x26, #256]
    adcs x15, x15, x4
    stp x13, x15, [x16, #368]
    str q18, [x26, #400]
    ldp x13, x15, [x16, #384]
    ubfx x4, x10, #43, #14
    str q19, [x26, #544]
    ldp x6, x11, [x1, #480]
    ldp x5, x17, [x2, #496]
    sub x5, x5, x6
    str q20, [x26, #688]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    sub v16.4s, v5.4s, v4.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v17.4s, v7.4s, v6.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    sub v18.4s, v6.4s, v4.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #14
    adcs x13, x13, x4
    sub v19.4s, v7.4s, v5.4s
    ubfx x4, x10, #50, #7
    ldp x6, x12, [x1, #496]
    sub v20.4s, v17.4s, v16.4s
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    str q16, [x20, #112]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    str q17, [x20, #256]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    str q18, [x20, #400]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #7
    str q19, [x20, #544]
    adcs x15, x15, x4
    stp x13, x15, [x16, #384]
    str q20, [x20, #688]
    sub v21.4s, v9.4s, v8.4s
    sub v22.4s, v13.4s, v12.4s
    str q21, [x30, #1264]
    str q22, [x30, #1408]
    sub v21.4s, v11.4s, v10.4s
    sub v22.4s, v15.4s, v14.4s
    str q21, [x30, #1552]
    str q22, [x30, #1696]
    sub v21.4s, v10.4s, v8.4s
    sub v22.4s, v14.4s, v12.4s
    str q21, [x30, #1840]
    str q22, [x30, #1984]
    sub v21.4s, v11.4s, v9.4s
    sub v22.4s, v15.4s, v13.4s
    str q21, [x30, #2128]
    str q22, [x30, #2272]
    ldp x13, x15, [x16, #400]
    mov x4, #0
    ldur d16, [x7, #113]
    add x1, x1, #512
    ldp x6, x11, [x1, #0]
    ldur d30, [x19, #113]
    add x2, x2, #512
    ldp x5, x17, [x2, #0]
    sub x5, x5, x6
    zip1 v16.2d, v16.2d, v30.2d
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ushr v29.2d, v16.2d, #5
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d16, [x7, #114]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    ldur d30, [x19, #114]
    add x10, x6, x10, asr #57
    bfi x4, x10, #0, #57
    ldp x6, x12, [x1, #16]
    zip1 v16.2d, v16.2d, v30.2d
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    ushr v30.2d, v16.2d, #25
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    trn1 v16.4s, v29.4s, v30.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    srshl v16.4s, v16.4s, v31.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #57
    ldur d17, [x7, #121]
    adcs x13, x13, x4
    ubfx x4, x10, #7, #50
    ldur d30, [x19, #121]
    ldp x6, x11, [x1, #32]
    ldp x5, x17, [x2, #16]
    zip1 v17.2d, v17.2d, v30.2d
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    shl v29.2d, v17.2d, #2
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ushr v30.2d, v17.2d, #26
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    trn1 v17.4s, v29.4s, v30.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #50
    srshl v17.4s, v17.4s, v31.4s
    adcs x15, x15, x4
    stp x13, x15, [x16, #400]
    zip1 v0.2d, v16.2d, v17.2d
    ldp x13, x15, [x16, #416]
    ubfx x4, x10, #14, #43
    zip2 v4.2d, v16.2d, v17.2d
    ldp x6, x12, [x1, #48]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    str q0, [x3, #128]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    str q4, [x25, #128]
    sub v12.4s, v17.4s, v16.4s
    addp v8.4s, v0.4s, v4.4s
    str q8, [x30, #128]
    str q12, [x30, #272]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ldur d16, [x7, #242]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ldur d30, [x19, #242]
    orr x4, x4, x10, lsl #43
    adcs x13, x13, x4
    ubfx x4, x10, #21, #36
    zip1 v16.2d, v16.2d, v30.2d
    ldp x6, x11, [x1, #64]
    ldp x5, x17, [x2, #32]
    shl v29.2d, v16.2d, #1
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ushr v30.2d, v16.2d, #27
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    trn1 v16.4s, v29.4s, v30.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    srshl v16.4s, v16.4s, v31.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #36
    ldur d17, [x7, #249]
    adcs x15, x15, x4
    stp x13, x15, [x16, #416]
    ldur d30, [x19, #249]
    ldp x13, x15, [x16, #432]
    ubfx x4, x10, #28, #29
    zip1 v17.2d, v17.2d, v30.2d
    ldp x6, x12, [x1, #80]
    sub x5, x17, x6
    ushr v30.2d, v17.2d, #28
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    trn1 v17.4s, v17.4s, v30.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    srshl v17.4s, v17.4s, v31.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    zip1 v1.2d, v16.2d, v17.2d
    orr x4, x4, x10, lsl #29
    adcs x13, x13, x4
    zip2 v5.2d, v16.2d, v17.2d
    ubfx x4, x10, #35, #22
    ldp x6, x11, [x1, #96]
    ldp x5, x17, [x2, #48]
    str q1, [x3, #272]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q5, [x25, #272]
    sub v13.4s, v17.4s, v16.4s
    addp v9.4s, v1.4s, v5.4s
    str q9, [x30, #416]
    str q13, [x30, #560]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ldur d16, [x27, #114]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ldur d30, [x28, #114]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #22
    zip1 v16.2d, v16.2d, v30.2d
    adcs x15, x15, x4
    stp x13, x15, [x16, #432]
    ushr v29.2d, v16.2d, #1
    ldp x13, x15, [x16, #448]
    ubfx x4, x10, #42, #15
    ushr v30.2d, v16.2d, #29
    ldp x6, x12, [x1, #112]
    sub x5, x17, x6
    trn1 v16.4s, v29.4s, v30.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    srshl v16.4s, v16.4s, v31.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ldur d17, [x27, #121]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ldur d30, [x28, #121]
    orr x4, x4, x10, lsl #15
    adcs x13, x13, x4
    zip1 v17.2d, v17.2d, v30.2d
    ubfx x4, x10, #49, #8
    ldp x6, x11, [x1, #128]
    ushr v29.2d, v17.2d, #2
    ldp x5, x17, [x2, #64]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ushr v30.2d, v17.2d, #30
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    trn1 v17.4s, v29.4s, v30.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    srshl v17.4s, v17.4s, v31.4s
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    zip1 v2.2d, v16.2d, v17.2d
    orr x4, x4, x10, lsl #8
    adcs x15, x15, x4
    stp x13, x15, [x16, #448]
    zip2 v6.2d, v16.2d, v17.2d
    ldp x13, x15, [x16, #464]
    ubfx x4, x10, #56, #1
    str q2, [x3, #416]
    ldp x6, x12, [x1, #144]
    sub x5, x17, x6
    str q6, [x25, #416]
    sub v14.4s, v17.4s, v16.4s
    addp v10.4s, v2.4s, v6.4s
    str q10, [x30, #704]
    str q14, [x30, #848]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ldur d16, [x27, #242]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ldur d30, [x28, #242]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    zip1 v16.2d, v16.2d, v30.2d
    bfi x4, x10, #1, #57
    ldp x6, x11, [x1, #160]
    ushr v29.2d, v16.2d, #3
    ldp x5, x17, [x2, #80]
    sub x5, x5, x6
    ushr v30.2d, v16.2d, #31
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    trn1 v16.4s, v29.4s, v30.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    srshl v16.4s, v16.4s, v31.4s
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    ldur d17, [x27, #248]
    orr x4, x4, x10, lsl #58
    adcs x13, x13, x4
    ldur d30, [x28, #248]
    ubfx x4, x10, #6, #51
    ldp x6, x12, [x1, #176]
    zip1 v17.2d, v17.2d, v30.2d
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ushr v29.2d, v17.2d, #12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ushr v30.2d, v17.2d, #40
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    orr v30.16b, v30.16b, v28.16b
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #51
    trn1 v17.4s, v29.4s, v30.4s
    adcs x15, x15, x4
    stp x13, x15, [x16, #464]
    ldp x13, x15, [x16, #480]
    srshl v17.4s, v17.4s, v31.4s
    ubfx x4, x10, #13, #44
    ldp x6, x11, [x1, #192]
    zip1 v3.2d, v16.2d, v17.2d
    ldp x5, x17, [x2, #96]
    sub x5, x5, x6
    zip2 v7.2d, v16.2d, v17.2d
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q3, [x3, #560]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    str q7, [x25, #560]
    sub v15.4s, v17.4s, v16.4s
    addp v11.4s, v3.4s, v7.4s
    str q11, [x30, #992]
    str q15, [x30, #1136]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    sub v16.4s, v1.4s, v0.4s
    orr x4, x4, x10, lsl #44
    adcs x13, x13, x4
    sub v17.4s, v3.4s, v2.4s
    ubfx x4, x10, #20, #37
    ldp x6, x12, [x1, #208]
    sub v18.4s, v2.4s, v0.4s
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v19.4s, v3.4s, v1.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v20.4s, v17.4s, v16.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    str q16, [x26, #128]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #37
    str q17, [x26, #272]
    adcs x15, x15, x4
    stp x13, x15, [x16, #480]
    str q18, [x26, #416]
    ldp x13, x15, [x16, #496]
    ubfx x4, x10, #27, #30
    ldp x6, x11, [x1, #224]
    str q19, [x26, #560]
    ldp x5, x17, [x2, #112]
    sub x5, x5, x6
    str q20, [x26, #704]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    sub v16.4s, v5.4s, v4.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v17.4s, v7.4s, v6.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    sub v18.4s, v6.4s, v4.4s
    orr x4, x4, x10, lsl #30
    adcs x13, x13, x4
    sub v19.4s, v7.4s, v5.4s
    ubfx x4, x10, #34, #23
    ldp x6, x12, [x1, #240]
    sub v20.4s, v17.4s, v16.4s
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    str q16, [x20, #128]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q17, [x20, #272]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    str q18, [x20, #416]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #23
    str q19, [x20, #560]
    adcs x15, x15, x4
    stp x13, x15, [x16, #496]
    str q20, [x20, #704]
    sub v21.4s, v9.4s, v8.4s
    sub v22.4s, v13.4s, v12.4s
    str q21, [x30, #1280]
    str q22, [x30, #1424]
    sub v21.4s, v11.4s, v10.4s
    sub v22.4s, v15.4s, v14.4s
    str q21, [x30, #1568]
    str q22, [x30, #1712]
    sub v21.4s, v10.4s, v8.4s
    sub v22.4s, v14.4s, v12.4s
    str q21, [x30, #1856]
    str q22, [x30, #2000]
    sub v21.4s, v11.4s, v9.4s
    sub v22.4s, v15.4s, v13.4s
    str q21, [x30, #2144]
    str q22, [x30, #2288]
    ubfx x4, x10, #41, #16
    adc x1, xzr, xzr
    sbfx x0, x4, #0, #2
    ldp x29, x30, [sp, #80]
    ldp x27, x28, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #96
    ret
.text
.p2align 5
.Lwide16384_pinned8192_wk_local_difference_pack:
    stp x19, x20, [sp, #-32]!
    str x21, [sp, #16]
    stp d8, d9, [sp, #-64]!
    stp d10, d11, [sp, #16]
    stp d12, d13, [sp, #32]
    stp d14, d15, [sp, #48]
    mov x19, x4
    mov x20, x3
    adr x21, .Lwide16384_pinned8192_wk_difference_radix
    mov x4, #0
    ldp q30, q31, [x21]
    mov x9, #0
    mov x10, #0
    movi v0.4s, #0
    mov x12, #0
    ldr q16, [x20, #128]
    ldp x6, x11, [x1, #0]
    ldr x5, [x2, #0]
    ldr q17, [x19, #128]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub v16.4s, v16.4s, v17.4s
    sub x5, x5, x11
    srshl v1.4s, v16.4s, v30.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldr q16, [x20, #272]
    bfi x6, x8, #29, #28
    ldr q17, [x19, #272]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    sub v16.4s, v16.4s, v17.4s
    bfi x4, x10, #0, #57
    ldp x6, x12, [x1, #16]
    srshl v2.4s, v16.4s, v30.4s
    ldr x5, [x2, #8]
    ldr q16, [x20, #416]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    ldr q17, [x19, #416]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    sub v16.4s, v16.4s, v17.4s
    and x6, x6, #0x1fffffff
    srshl v3.4s, v16.4s, v30.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    movi v4.4s, #0
    add x10, x6, x10, asr #57
    ldr q16, [x19, #704]
    orr x4, x4, x10, lsl #57
    str x4, [x0, #0]
    ldr q17, [x20, #704]
    ubfx x4, x10, #7, #50
    ldp x6, x11, [x1, #32]
    sub v16.4s, v16.4s, v17.4s
    ldr x5, [x2, #16]
    srshl v5.4s, v16.4s, v30.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ldr q16, [x19, #848]
    sub x5, x5, x11
    ldr q17, [x20, #848]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v16.4s, v16.4s, v17.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    srshl v6.4s, v16.4s, v30.4s
    add x10, x6, x10, asr #57
    ldr q16, [x19, #992]
    orr x4, x4, x10, lsl #50
    str x4, [x0, #8]
    ldr q17, [x20, #992]
    ubfx x4, x10, #14, #43
    ldp x6, x12, [x1, #48]
    sub v16.4s, v16.4s, v17.4s
    ldr x5, [x2, #24]
    srshl v7.4s, v16.4s, v30.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    ldr q16, [x20, #0]
    sub x5, x5, x12
    ldr q24, [x19, #0]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v16.4s, v16.4s, v24.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    srshl v8.4s, v16.4s, v30.4s
    add x10, x6, x10, asr #57
    ext v25.16b, v0.16b, v8.16b, #12
    orr x4, x4, x10, lsl #43
    str x4, [x0, #16]
    add v0.4s, v16.4s, v25.4s
    ubfx x4, x10, #21, #36
    mls v0.4s, v8.4s, v31.4s
    ldp x6, x11, [x1, #64]
    ldr x5, [x2, #32]
    str q0, [x20, #0]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ldr q17, [x20, #144]
    sub x5, x5, x11
    ldr q24, [x19, #144]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v17.4s, v17.4s, v24.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    srshl v9.4s, v17.4s, v30.4s
    add x10, x6, x10, asr #57
    ext v25.16b, v1.16b, v9.16b, #12
    orr x4, x4, x10, lsl #36
    str x4, [x0, #24]
    add v1.4s, v17.4s, v25.4s
    ubfx x4, x10, #28, #29
    mls v1.4s, v9.4s, v31.4s
    ldp x6, x12, [x1, #80]
    ldr x5, [x2, #40]
    str q1, [x20, #144]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    ldr q18, [x20, #288]
    sub x5, x5, x12
    ldr q24, [x19, #288]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v18.4s, v18.4s, v24.4s
    bfi x6, x9, #29, #28
    srshl v10.4s, v18.4s, v30.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ext v25.16b, v2.16b, v10.16b, #12
    orr x4, x4, x10, lsl #29
    str x4, [x0, #32]
    add v2.4s, v18.4s, v25.4s
    ubfx x4, x10, #35, #22
    mls v2.4s, v10.4s, v31.4s
    ldp x6, x11, [x1, #96]
    ldr x5, [x2, #48]
    str q2, [x20, #288]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ldr q19, [x20, #432]
    sub x5, x5, x11
    ldr q24, [x19, #432]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v19.4s, v19.4s, v24.4s
    bfi x6, x8, #29, #28
    srshl v11.4s, v19.4s, v30.4s
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    ext v25.16b, v3.16b, v11.16b, #12
    orr x4, x4, x10, lsl #22
    str x4, [x0, #40]
    add v3.4s, v19.4s, v25.4s
    ubfx x4, x10, #42, #15
    mls v3.4s, v11.4s, v31.4s
    ldp x6, x12, [x1, #112]
    ldr x5, [x2, #56]
    str q3, [x20, #432]
    sub x5, x5, x6
    sub v21.4s, v1.4s, v0.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v22.4s, v3.4s, v2.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v23.4s, v2.4s, v0.4s
    bfi x6, x9, #29, #28
    sub v24.4s, v3.4s, v1.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    sub v25.4s, v22.4s, v21.4s
    orr x4, x4, x10, lsl #15
    str x4, [x0, #48]
    str q21, [x20, #1152]
    ubfx x4, x10, #49, #8
    str q22, [x20, #1296]
    ldp x6, x11, [x1, #128]
    ldr x5, [x2, #64]
    str q23, [x20, #1440]
    sub x5, x5, x6
    str q24, [x20, #1584]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q25, [x20, #1728]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldr q16, [x19, #576]
    bfi x6, x8, #29, #28
    ldr q24, [x20, #576]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    sub v16.4s, v16.4s, v24.4s
    orr x4, x4, x10, lsl #8
    srshl v12.4s, v16.4s, v30.4s
    str x4, [x0, #56]
    ubfx x4, x10, #56, #1
    ext v25.16b, v4.16b, v12.16b, #12
    ldp x6, x12, [x1, #144]
    ldr x5, [x2, #72]
    add v16.4s, v16.4s, v25.4s
    sub x5, x5, x6
    mls v16.4s, v12.4s, v31.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    str q16, [x20, #576]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    trn1 v21.2d, v0.2d, v16.2d
    bfi x6, x9, #29, #28
    trn2 v22.2d, v0.2d, v16.2d
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    addp v0.4s, v0.4s, v16.4s
    bfi x4, x10, #1, #57
    sub v4.4s, v22.4s, v21.4s
    ldp x6, x11, [x1, #160]
    ldr x5, [x2, #80]
    str q0, [x28, #0]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q4, [x28, #144]
    sub x5, x5, x11
    ldr q17, [x19, #720]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldr q24, [x20, #720]
    bfi x6, x8, #29, #28
    sub v17.4s, v17.4s, v24.4s
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    srshl v13.4s, v17.4s, v30.4s
    orr x4, x4, x10, lsl #58
    str x4, [x0, #64]
    ext v25.16b, v5.16b, v13.16b, #12
    ubfx x4, x10, #6, #51
    add v17.4s, v17.4s, v25.4s
    ldp x6, x12, [x1, #176]
    ldr x5, [x2, #88]
    mls v17.4s, v13.4s, v31.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    str q17, [x20, #720]
    sub x5, x5, x12
    trn1 v21.2d, v1.2d, v17.2d
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    trn2 v22.2d, v1.2d, v17.2d
    bfi x6, x9, #29, #28
    addp v1.4s, v1.4s, v17.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    sub v5.4s, v22.4s, v21.4s
    orr x4, x4, x10, lsl #51
    str x4, [x0, #72]
    str q1, [x28, #288]
    ubfx x4, x10, #13, #44
    str q5, [x28, #432]
    ldp x6, x11, [x1, #192]
    ldr x5, [x2, #96]
    ldr q18, [x19, #864]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ldr q24, [x20, #864]
    sub x5, x5, x11
    sub v18.4s, v18.4s, v24.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    srshl v14.4s, v18.4s, v30.4s
    bfi x6, x8, #29, #28
    ext v25.16b, v6.16b, v14.16b, #12
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    add v18.4s, v18.4s, v25.4s
    orr x4, x4, x10, lsl #44
    str x4, [x0, #80]
    mls v18.4s, v14.4s, v31.4s
    ubfx x4, x10, #20, #37
    str q18, [x20, #864]
    ldp x6, x12, [x1, #208]
    ldr x5, [x2, #104]
    trn1 v21.2d, v2.2d, v18.2d
    sub x5, x5, x6
    trn2 v22.2d, v2.2d, v18.2d
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    addp v2.4s, v2.4s, v18.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v6.4s, v22.4s, v21.4s
    bfi x6, x9, #29, #28
    str q2, [x28, #576]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    str q6, [x28, #720]
    orr x4, x4, x10, lsl #37
    str x4, [x0, #88]
    ldr q19, [x19, #1008]
    ubfx x4, x10, #27, #30
    ldr q24, [x20, #1008]
    ldp x6, x11, [x1, #224]
    ldr x5, [x2, #112]
    sub v19.4s, v19.4s, v24.4s
    sub x5, x5, x6
    srshl v15.4s, v19.4s, v30.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ext v25.16b, v7.16b, v15.16b, #12
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    add v19.4s, v19.4s, v25.4s
    bfi x6, x8, #29, #28
    mls v19.4s, v15.4s, v31.4s
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    str q19, [x20, #1008]
    orr x4, x4, x10, lsl #30
    trn1 v21.2d, v3.2d, v19.2d
    str x4, [x0, #96]
    ubfx x4, x10, #34, #23
    trn2 v22.2d, v3.2d, v19.2d
    ldp x6, x12, [x1, #240]
    ldr x5, [x2, #120]
    addp v3.4s, v3.4s, v19.4s
    sub x5, x5, x6
    sub v7.4s, v22.4s, v21.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    str q3, [x28, #864]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q7, [x28, #1008]
    bfi x6, x9, #29, #28
    sub v21.4s, v17.4s, v16.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    sub v22.4s, v19.4s, v18.4s
    orr x4, x4, x10, lsl #23
    sub v23.4s, v18.4s, v16.4s
    str x4, [x0, #104]
    ubfx x4, x10, #41, #16
    sub v24.4s, v19.4s, v17.4s
    ldp x6, x11, [x1, #256]
    ldr x5, [x2, #128]
    sub v25.4s, v22.4s, v21.4s
    sub x5, x5, x6
    str q21, [x20, #1872]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q22, [x20, #2016]
    add x8, x5, x6, asr #29
    str q23, [x20, #2160]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    str q24, [x20, #2304]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    str q25, [x20, #2448]
    orr x4, x4, x10, lsl #16
    sub v21.4s, v1.4s, v0.4s
    str x4, [x0, #112]
    ubfx x4, x10, #48, #9
    sub v22.4s, v5.4s, v4.4s
    ldp x6, x12, [x1, #272]
    ldr x5, [x2, #136]
    str q21, [x28, #1152]
    sub x5, x5, x6
    str q22, [x28, #1296]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v21.4s, v3.4s, v2.4s
    add x9, x5, x6, asr #29
    sub v22.4s, v7.4s, v6.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    str q21, [x28, #1440]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    str q22, [x28, #1584]
    orr x4, x4, x10, lsl #9
    sub v21.4s, v2.4s, v0.4s
    str x4, [x0, #120]
    ubfx x4, x10, #55, #2
    sub v22.4s, v6.4s, v4.4s
    ldp x6, x11, [x1, #288]
    str q21, [x28, #1728]
    ldr x5, [x2, #144]
    sub x5, x5, x6
    str q22, [x28, #1872]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    sub v21.4s, v3.4s, v1.4s
    add x8, x5, x6, asr #29
    sub v22.4s, v7.4s, v5.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    str q21, [x28, #2016]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    str q22, [x28, #2160]
    bfi x4, x10, #2, #57
    ldr q16, [x20, #16]
    ldp x6, x12, [x1, #304]
    ldr x5, [x2, #152]
    ldr q24, [x19, #16]
    sub x5, x5, x6
    sub v16.4s, v16.4s, v24.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    srshl v0.4s, v16.4s, v30.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ext v25.16b, v8.16b, v0.16b, #12
    bfi x6, x9, #29, #28
    add v8.4s, v16.4s, v25.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    mls v8.4s, v0.4s, v31.4s
    orr x4, x4, x10, lsl #59
    str q8, [x20, #16]
    str x4, [x0, #128]
    ubfx x4, x10, #5, #52
    ldr q17, [x20, #160]
    ldp x6, x11, [x1, #320]
    ldr x5, [x2, #160]
    ldr q24, [x19, #160]
    sub x5, x5, x6
    sub v17.4s, v17.4s, v24.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    srshl v1.4s, v17.4s, v30.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ext v25.16b, v9.16b, v1.16b, #12
    bfi x6, x8, #29, #28
    add v9.4s, v17.4s, v25.4s
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    mls v9.4s, v1.4s, v31.4s
    orr x4, x4, x10, lsl #52
    str q9, [x20, #160]
    str x4, [x0, #136]
    ubfx x4, x10, #12, #45
    ldr q18, [x20, #304]
    ldp x6, x12, [x1, #336]
    ldr x5, [x2, #168]
    ldr q24, [x19, #304]
    sub x5, x5, x6
    sub v18.4s, v18.4s, v24.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    srshl v2.4s, v18.4s, v30.4s
    add x9, x5, x6, asr #29
    ext v25.16b, v10.16b, v2.16b, #12
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add v10.4s, v18.4s, v25.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    mls v10.4s, v2.4s, v31.4s
    orr x4, x4, x10, lsl #45
    str q10, [x20, #304]
    str x4, [x0, #144]
    ubfx x4, x10, #19, #38
    ldr q19, [x20, #448]
    ldp x6, x11, [x1, #352]
    ldr x5, [x2, #176]
    ldr q24, [x19, #448]
    sub x5, x5, x6
    sub v19.4s, v19.4s, v24.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    srshl v3.4s, v19.4s, v30.4s
    add x8, x5, x6, asr #29
    ext v25.16b, v11.16b, v3.16b, #12
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add v11.4s, v19.4s, v25.4s
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    mls v11.4s, v3.4s, v31.4s
    orr x4, x4, x10, lsl #38
    str q11, [x20, #448]
    str x4, [x0, #152]
    ubfx x4, x10, #26, #31
    sub v21.4s, v9.4s, v8.4s
    ldp x6, x12, [x1, #368]
    ldr x5, [x2, #184]
    sub v22.4s, v11.4s, v10.4s
    sub x5, x5, x6
    sub v23.4s, v10.4s, v8.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v24.4s, v11.4s, v9.4s
    add x9, x5, x6, asr #29
    sub v25.4s, v22.4s, v21.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    str q21, [x20, #1168]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    str q22, [x20, #1312]
    orr x4, x4, x10, lsl #31
    str q23, [x20, #1456]
    str x4, [x0, #160]
    ubfx x4, x10, #33, #24
    str q24, [x20, #1600]
    ldp x6, x11, [x1, #384]
    str q25, [x20, #1744]
    ldr x5, [x2, #192]
    sub x5, x5, x6
    ldr q16, [x19, #592]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ldr q24, [x20, #592]
    add x8, x5, x6, asr #29
    sub v16.4s, v16.4s, v24.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    srshl v4.4s, v16.4s, v30.4s
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    ext v25.16b, v12.16b, v4.16b, #12
    orr x4, x4, x10, lsl #24
    add v16.4s, v16.4s, v25.4s
    str x4, [x0, #168]
    ubfx x4, x10, #40, #17
    mls v16.4s, v4.4s, v31.4s
    ldp x6, x12, [x1, #400]
    str q16, [x20, #592]
    ldr x5, [x2, #200]
    sub x5, x5, x6
    trn1 v21.2d, v8.2d, v16.2d
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    trn2 v22.2d, v8.2d, v16.2d
    add x9, x5, x6, asr #29
    addp v8.4s, v8.4s, v16.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    sub v12.4s, v22.4s, v21.4s
    add x6, x6, x8, asr #28
    str q8, [x28, #16]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #17
    str q12, [x28, #160]
    str x4, [x0, #176]
    ubfx x4, x10, #47, #10
    ldr q17, [x19, #736]
    ldp x6, x11, [x1, #416]
    ldr q24, [x20, #736]
    ldr x5, [x2, #208]
    sub x5, x5, x6
    sub v17.4s, v17.4s, v24.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    srshl v5.4s, v17.4s, v30.4s
    add x8, x5, x6, asr #29
    ext v25.16b, v13.16b, v5.16b, #12
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add v17.4s, v17.4s, v25.4s
    add x6, x6, x9, asr #28
    mls v17.4s, v5.4s, v31.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #10
    str q17, [x20, #736]
    str x4, [x0, #184]
    ubfx x4, x10, #54, #3
    trn1 v21.2d, v9.2d, v17.2d
    ldp x6, x12, [x1, #432]
    trn2 v22.2d, v9.2d, v17.2d
    ldr x5, [x2, #216]
    sub x5, x5, x6
    addp v9.4s, v9.4s, v17.4s
    add x6, x6, x11, lsl #1
    sub v13.4s, v22.4s, v21.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    str q9, [x28, #304]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    str q13, [x28, #448]
    add x6, x6, x8, asr #28
    ldr q18, [x19, #880]
    add x10, x6, x10, asr #57
    bfi x4, x10, #3, #57
    ldr q24, [x20, #880]
    ldp x6, x11, [x1, #448]
    ldr x5, [x2, #224]
    sub v18.4s, v18.4s, v24.4s
    sub x5, x5, x6
    srshl v6.4s, v18.4s, v30.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ext v25.16b, v14.16b, v6.16b, #12
    add x8, x5, x6, asr #29
    add v18.4s, v18.4s, v25.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    mls v18.4s, v6.4s, v31.4s
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    str q18, [x20, #880]
    orr x4, x4, x10, lsl #60
    trn1 v21.2d, v10.2d, v18.2d
    str x4, [x0, #192]
    ubfx x4, x10, #4, #53
    trn2 v22.2d, v10.2d, v18.2d
    ldp x6, x12, [x1, #464]
    addp v10.4s, v10.4s, v18.4s
    ldr x5, [x2, #232]
    sub x5, x5, x6
    sub v14.4s, v22.4s, v21.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    str q10, [x28, #592]
    add x9, x5, x6, asr #29
    str q14, [x28, #736]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ldr q19, [x19, #1024]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ldr q24, [x20, #1024]
    orr x4, x4, x10, lsl #53
    sub v19.4s, v19.4s, v24.4s
    str x4, [x0, #200]
    ubfx x4, x10, #11, #46
    srshl v7.4s, v19.4s, v30.4s
    ldp x6, x11, [x1, #480]
    ext v25.16b, v15.16b, v7.16b, #12
    ldr x5, [x2, #240]
    sub x5, x5, x6
    add v19.4s, v19.4s, v25.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    mls v19.4s, v7.4s, v31.4s
    add x8, x5, x6, asr #29
    str q19, [x20, #1024]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    trn1 v21.2d, v11.2d, v19.2d
    add x6, x6, x9, asr #28
    trn2 v22.2d, v11.2d, v19.2d
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #46
    addp v11.4s, v11.4s, v19.4s
    str x4, [x0, #208]
    ubfx x4, x10, #18, #39
    sub v15.4s, v22.4s, v21.4s
    ldp x6, x12, [x1, #496]
    str q11, [x28, #880]
    ldr x5, [x2, #248]
    sub x5, x5, x6
    str q15, [x28, #1024]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v21.4s, v17.4s, v16.4s
    add x9, x5, x6, asr #29
    sub v22.4s, v19.4s, v18.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    sub v23.4s, v18.4s, v16.4s
    add x6, x6, x8, asr #28
    sub v24.4s, v19.4s, v17.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #39
    sub v25.4s, v22.4s, v21.4s
    str x4, [x0, #216]
    ubfx x4, x10, #25, #32
    str q21, [x20, #1888]
    add x1, x1, #512
    str q22, [x20, #2032]
    ldp x6, x11, [x1, #0]
    ldr x5, [x2, #256]
    str q23, [x20, #2176]
    sub x5, x5, x6
    str q24, [x20, #2320]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q25, [x20, #2464]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v21.4s, v9.4s, v8.4s
    bfi x6, x8, #29, #28
    sub v22.4s, v13.4s, v12.4s
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    str q21, [x28, #1168]
    orr x4, x4, x10, lsl #32
    str x4, [x0, #224]
    str q22, [x28, #1312]
    ubfx x4, x10, #32, #25
    sub v21.4s, v11.4s, v10.4s
    ldp x6, x12, [x1, #16]
    ldr x5, [x2, #264]
    sub v22.4s, v15.4s, v14.4s
    sub x5, x5, x6
    str q21, [x28, #1456]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    str q22, [x28, #1600]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v21.4s, v10.4s, v8.4s
    bfi x6, x9, #29, #28
    sub v22.4s, v14.4s, v12.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    str q21, [x28, #1744]
    orr x4, x4, x10, lsl #25
    str x4, [x0, #232]
    str q22, [x28, #1888]
    ubfx x4, x10, #39, #18
    sub v21.4s, v11.4s, v9.4s
    ldp x6, x11, [x1, #32]
    ldr x5, [x2, #272]
    sub v22.4s, v15.4s, v13.4s
    sub x5, x5, x6
    str q21, [x28, #2032]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q22, [x28, #2176]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldr q16, [x20, #32]
    bfi x6, x8, #29, #28
    ldr q24, [x19, #32]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    sub v16.4s, v16.4s, v24.4s
    orr x4, x4, x10, lsl #18
    srshl v8.4s, v16.4s, v30.4s
    str x4, [x0, #240]
    ubfx x4, x10, #46, #11
    ext v25.16b, v0.16b, v8.16b, #12
    ldp x6, x12, [x1, #48]
    ldr x5, [x2, #280]
    add v0.4s, v16.4s, v25.4s
    sub x5, x5, x6
    mls v0.4s, v8.4s, v31.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    str q0, [x20, #32]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldr q17, [x20, #176]
    bfi x6, x9, #29, #28
    ldr q24, [x19, #176]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    sub v17.4s, v17.4s, v24.4s
    orr x4, x4, x10, lsl #11
    srshl v9.4s, v17.4s, v30.4s
    str x4, [x0, #248]
    ubfx x4, x10, #53, #4
    ext v25.16b, v1.16b, v9.16b, #12
    ldp x6, x11, [x1, #64]
    ldr x5, [x2, #288]
    add v1.4s, v17.4s, v25.4s
    sub x5, x5, x6
    mls v1.4s, v9.4s, v31.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q1, [x20, #176]
    add x8, x5, x6, asr #29
    ldr q18, [x20, #320]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ldr q24, [x19, #320]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    sub v18.4s, v18.4s, v24.4s
    bfi x4, x10, #4, #57
    srshl v10.4s, v18.4s, v30.4s
    ldp x6, x12, [x1, #80]
    ldr x5, [x2, #296]
    ext v25.16b, v2.16b, v10.16b, #12
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    add v2.4s, v18.4s, v25.4s
    sub x5, x5, x12
    mls v2.4s, v10.4s, v31.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q2, [x20, #320]
    bfi x6, x9, #29, #28
    ldr q19, [x20, #464]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ldr q24, [x19, #464]
    orr x4, x4, x10, lsl #61
    str x4, [x0, #256]
    sub v19.4s, v19.4s, v24.4s
    ubfx x4, x10, #3, #54
    srshl v11.4s, v19.4s, v30.4s
    ldp x6, x11, [x1, #96]
    ldr x5, [x2, #304]
    ext v25.16b, v3.16b, v11.16b, #12
    sub x5, x5, x6
    add v3.4s, v19.4s, v25.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    mls v3.4s, v11.4s, v31.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q3, [x20, #464]
    bfi x6, x8, #29, #28
    sub v21.4s, v1.4s, v0.4s
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    sub v22.4s, v3.4s, v2.4s
    orr x4, x4, x10, lsl #54
    str x4, [x0, #264]
    sub v23.4s, v2.4s, v0.4s
    ubfx x4, x10, #10, #47
    sub v24.4s, v3.4s, v1.4s
    ldp x6, x12, [x1, #112]
    ldr x5, [x2, #312]
    sub v25.4s, v22.4s, v21.4s
    sub x5, x5, x6
    str q21, [x20, #1184]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    str q22, [x20, #1328]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q23, [x20, #1472]
    bfi x6, x9, #29, #28
    str q24, [x20, #1616]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    str q25, [x20, #1760]
    orr x4, x4, x10, lsl #47
    ldr q16, [x19, #608]
    str x4, [x0, #272]
    ubfx x4, x10, #17, #40
    ldr q24, [x20, #608]
    ldp x6, x11, [x1, #128]
    ldr x5, [x2, #320]
    sub v16.4s, v16.4s, v24.4s
    sub x5, x5, x6
    srshl v12.4s, v16.4s, v30.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ext v25.16b, v4.16b, v12.16b, #12
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    add v16.4s, v16.4s, v25.4s
    bfi x6, x8, #29, #28
    mls v16.4s, v12.4s, v31.4s
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    str q16, [x20, #608]
    orr x4, x4, x10, lsl #40
    trn1 v21.2d, v0.2d, v16.2d
    str x4, [x0, #280]
    ubfx x4, x10, #24, #33
    trn2 v22.2d, v0.2d, v16.2d
    ldp x6, x12, [x1, #144]
    ldr x5, [x2, #328]
    addp v0.4s, v0.4s, v16.4s
    sub x5, x5, x6
    sub v4.4s, v22.4s, v21.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    str q0, [x28, #32]
    add x9, x5, x6, asr #29
    str q4, [x28, #176]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ldr q17, [x19, #752]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ldr q24, [x20, #752]
    orr x4, x4, x10, lsl #33
    sub v17.4s, v17.4s, v24.4s
    str x4, [x0, #288]
    ubfx x4, x10, #31, #26
    srshl v13.4s, v17.4s, v30.4s
    ldp x6, x11, [x1, #160]
    ldr x5, [x2, #336]
    ext v25.16b, v5.16b, v13.16b, #12
    sub x5, x5, x6
    add v17.4s, v17.4s, v25.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    mls v17.4s, v13.4s, v31.4s
    add x8, x5, x6, asr #29
    str q17, [x20, #752]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    trn1 v21.2d, v1.2d, v17.2d
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    trn2 v22.2d, v1.2d, v17.2d
    orr x4, x4, x10, lsl #26
    addp v1.4s, v1.4s, v17.4s
    str x4, [x0, #296]
    ubfx x4, x10, #38, #19
    sub v5.4s, v22.4s, v21.4s
    ldp x6, x12, [x1, #176]
    str q1, [x28, #320]
    ldr x5, [x2, #344]
    sub x5, x5, x6
    str q5, [x28, #464]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ldr q18, [x19, #896]
    add x9, x5, x6, asr #29
    ldr q24, [x20, #896]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    sub v18.4s, v18.4s, v24.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    srshl v14.4s, v18.4s, v30.4s
    orr x4, x4, x10, lsl #19
    ext v25.16b, v6.16b, v14.16b, #12
    str x4, [x0, #304]
    ubfx x4, x10, #45, #12
    add v18.4s, v18.4s, v25.4s
    ldp x6, x11, [x1, #192]
    mls v18.4s, v14.4s, v31.4s
    ldr x5, [x2, #352]
    sub x5, x5, x6
    str q18, [x20, #896]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    trn1 v21.2d, v2.2d, v18.2d
    add x8, x5, x6, asr #29
    trn2 v22.2d, v2.2d, v18.2d
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    addp v2.4s, v2.4s, v18.4s
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    sub v6.4s, v22.4s, v21.4s
    orr x4, x4, x10, lsl #12
    str q2, [x28, #608]
    str x4, [x0, #312]
    ubfx x4, x10, #52, #5
    str q6, [x28, #752]
    ldp x6, x12, [x1, #208]
    ldr q19, [x19, #1040]
    ldr x5, [x2, #360]
    sub x5, x5, x6
    ldr q24, [x20, #1040]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v19.4s, v19.4s, v24.4s
    add x9, x5, x6, asr #29
    srshl v15.4s, v19.4s, v30.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ext v25.16b, v7.16b, v15.16b, #12
    add x6, x6, x8, asr #28
    add v19.4s, v19.4s, v25.4s
    add x10, x6, x10, asr #57
    bfi x4, x10, #5, #57
    mls v19.4s, v15.4s, v31.4s
    ldp x6, x11, [x1, #224]
    ldr x5, [x2, #368]
    str q19, [x20, #1040]
    sub x5, x5, x6
    trn1 v21.2d, v3.2d, v19.2d
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    trn2 v22.2d, v3.2d, v19.2d
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    addp v3.4s, v3.4s, v19.4s
    bfi x6, x8, #29, #28
    sub v7.4s, v22.4s, v21.4s
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    str q3, [x28, #896]
    orr x4, x4, x10, lsl #62
    str q7, [x28, #1040]
    str x4, [x0, #320]
    ubfx x4, x10, #2, #55
    sub v21.4s, v17.4s, v16.4s
    ldp x6, x12, [x1, #240]
    ldr x5, [x2, #376]
    sub v22.4s, v19.4s, v18.4s
    sub x5, x5, x6
    sub v23.4s, v18.4s, v16.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v24.4s, v19.4s, v17.4s
    add x9, x5, x6, asr #29
    sub v25.4s, v22.4s, v21.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    str q21, [x20, #1904]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    str q22, [x20, #2048]
    orr x4, x4, x10, lsl #55
    str q23, [x20, #2192]
    str x4, [x0, #328]
    ubfx x4, x10, #9, #48
    str q24, [x20, #2336]
    ldp x6, x11, [x1, #256]
    ldr x5, [x2, #384]
    str q25, [x20, #2480]
    sub x5, x5, x6
    sub v21.4s, v1.4s, v0.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    sub v22.4s, v5.4s, v4.4s
    add x8, x5, x6, asr #29
    str q21, [x28, #1184]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    str q22, [x28, #1328]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    sub v21.4s, v3.4s, v2.4s
    orr x4, x4, x10, lsl #48
    sub v22.4s, v7.4s, v6.4s
    str x4, [x0, #336]
    ubfx x4, x10, #16, #41
    str q21, [x28, #1472]
    ldp x6, x12, [x1, #272]
    str q22, [x28, #1616]
    ldr x5, [x2, #392]
    sub x5, x5, x6
    sub v21.4s, v2.4s, v0.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v22.4s, v6.4s, v4.4s
    add x9, x5, x6, asr #29
    str q21, [x28, #1760]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    str q22, [x28, #1904]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    sub v21.4s, v3.4s, v1.4s
    orr x4, x4, x10, lsl #41
    sub v22.4s, v7.4s, v5.4s
    str x4, [x0, #344]
    ubfx x4, x10, #23, #34
    str q21, [x28, #2048]
    ldp x6, x11, [x1, #288]
    str q22, [x28, #2192]
    ldr x5, [x2, #400]
    sub x5, x5, x6
    ldr q16, [x20, #48]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ldr q24, [x19, #48]
    add x8, x5, x6, asr #29
    sub v16.4s, v16.4s, v24.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    srshl v0.4s, v16.4s, v30.4s
    add x6, x6, x9, asr #28
    ext v25.16b, v8.16b, v0.16b, #12
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #34
    add v8.4s, v16.4s, v25.4s
    str x4, [x0, #352]
    ubfx x4, x10, #30, #27
    mls v8.4s, v0.4s, v31.4s
    ldp x6, x12, [x1, #304]
    str q8, [x20, #48]
    ldr x5, [x2, #408]
    sub x5, x5, x6
    ldr q17, [x20, #192]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ldr q24, [x19, #192]
    add x9, x5, x6, asr #29
    sub v17.4s, v17.4s, v24.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    srshl v1.4s, v17.4s, v30.4s
    add x6, x6, x8, asr #28
    ext v25.16b, v9.16b, v1.16b, #12
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #27
    add v9.4s, v17.4s, v25.4s
    str x4, [x0, #360]
    ubfx x4, x10, #37, #20
    mls v9.4s, v1.4s, v31.4s
    ldp x6, x11, [x1, #320]
    str q9, [x20, #192]
    ldr x5, [x2, #416]
    sub x5, x5, x6
    ldr q18, [x20, #336]
    add x6, x6, x12, lsl #1
    ldr q24, [x19, #336]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    sub v18.4s, v18.4s, v24.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    srshl v2.4s, v18.4s, v30.4s
    add x6, x6, x9, asr #28
    ext v25.16b, v10.16b, v2.16b, #12
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #20
    add v10.4s, v18.4s, v25.4s
    str x4, [x0, #368]
    ubfx x4, x10, #44, #13
    mls v10.4s, v2.4s, v31.4s
    ldp x6, x12, [x1, #336]
    str q10, [x20, #336]
    ldr x5, [x2, #424]
    sub x5, x5, x6
    ldr q19, [x20, #480]
    add x6, x6, x11, lsl #1
    ldr q24, [x19, #480]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    sub v19.4s, v19.4s, v24.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    srshl v3.4s, v19.4s, v30.4s
    add x6, x6, x8, asr #28
    ext v25.16b, v11.16b, v3.16b, #12
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #13
    add v11.4s, v19.4s, v25.4s
    str x4, [x0, #376]
    mls v11.4s, v3.4s, v31.4s
    ubfx x4, x10, #51, #6
    ldp x6, x11, [x1, #352]
    str q11, [x20, #480]
    ldr x5, [x2, #432]
    sub x5, x5, x6
    sub v21.4s, v9.4s, v8.4s
    add x6, x6, x12, lsl #1
    sub v22.4s, v11.4s, v10.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    sub v23.4s, v10.4s, v8.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    sub v24.4s, v11.4s, v9.4s
    add x6, x6, x9, asr #28
    sub v25.4s, v22.4s, v21.4s
    add x10, x6, x10, asr #57
    bfi x4, x10, #6, #57
    str q21, [x20, #1200]
    ldp x6, x12, [x1, #368]
    str q22, [x20, #1344]
    ldr x5, [x2, #440]
    sub x5, x5, x6
    str q23, [x20, #1488]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    str q24, [x20, #1632]
    add x9, x5, x6, asr #29
    str q25, [x20, #1776]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ldr q16, [x19, #624]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    ldr q24, [x20, #624]
    orr x4, x4, x10, lsl #63
    sub v16.4s, v16.4s, v24.4s
    str x4, [x0, #384]
    ubfx x4, x10, #1, #56
    srshl v4.4s, v16.4s, v30.4s
    ldp x6, x11, [x1, #384]
    ext v25.16b, v12.16b, v4.16b, #12
    ldr x5, [x2, #448]
    sub x5, x5, x6
    add v16.4s, v16.4s, v25.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    mls v16.4s, v4.4s, v31.4s
    add x8, x5, x6, asr #29
    str q16, [x20, #624]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    trn1 v21.2d, v8.2d, v16.2d
    add x6, x6, x9, asr #28
    trn2 v22.2d, v8.2d, v16.2d
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #56
    addp v8.4s, v8.4s, v16.4s
    str x4, [x0, #392]
    ubfx x4, x10, #8, #49
    sub v12.4s, v22.4s, v21.4s
    ldp x6, x12, [x1, #400]
    str q8, [x28, #48]
    ldr x5, [x2, #456]
    sub x5, x5, x6
    str q12, [x28, #192]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ldr q17, [x19, #768]
    add x9, x5, x6, asr #29
    ldr q24, [x20, #768]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    sub v17.4s, v17.4s, v24.4s
    add x6, x6, x8, asr #28
    srshl v5.4s, v17.4s, v30.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #49
    ext v25.16b, v13.16b, v5.16b, #12
    str x4, [x0, #400]
    ubfx x4, x10, #15, #42
    add v17.4s, v17.4s, v25.4s
    ldp x6, x11, [x1, #416]
    mls v17.4s, v5.4s, v31.4s
    ldr x5, [x2, #464]
    sub x5, x5, x6
    str q17, [x20, #768]
    add x6, x6, x12, lsl #1
    trn1 v21.2d, v9.2d, v17.2d
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    trn2 v22.2d, v9.2d, v17.2d
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    addp v9.4s, v9.4s, v17.4s
    add x6, x6, x9, asr #28
    sub v13.4s, v22.4s, v21.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #42
    str q9, [x28, #336]
    str x4, [x0, #408]
    ubfx x4, x10, #22, #35
    str q13, [x28, #480]
    ldp x6, x12, [x1, #432]
    ldr q18, [x19, #912]
    ldr x5, [x2, #472]
    sub x5, x5, x6
    ldr q24, [x20, #912]
    add x6, x6, x11, lsl #1
    sub v18.4s, v18.4s, v24.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    srshl v6.4s, v18.4s, v30.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ext v25.16b, v14.16b, v6.16b, #12
    add x6, x6, x8, asr #28
    add v18.4s, v18.4s, v25.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #35
    mls v18.4s, v6.4s, v31.4s
    str x4, [x0, #416]
    str q18, [x20, #912]
    ubfx x4, x10, #29, #28
    ldp x6, x11, [x1, #448]
    trn1 v21.2d, v10.2d, v18.2d
    ldr x5, [x2, #480]
    sub x5, x5, x6
    trn2 v22.2d, v10.2d, v18.2d
    add x6, x6, x12, lsl #1
    addp v10.4s, v10.4s, v18.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    sub v14.4s, v22.4s, v21.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    str q10, [x28, #624]
    add x6, x6, x9, asr #28
    str q14, [x28, #768]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #28
    ldr q19, [x19, #1056]
    str x4, [x0, #424]
    ldr q24, [x20, #1056]
    ubfx x4, x10, #36, #21
    ldp x6, x12, [x1, #464]
    sub v19.4s, v19.4s, v24.4s
    ldr x5, [x2, #488]
    sub x5, x5, x6
    srshl v7.4s, v19.4s, v30.4s
    add x6, x6, x11, lsl #1
    ext v25.16b, v15.16b, v7.16b, #12
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    add v19.4s, v19.4s, v25.4s
    and x6, x6, #0x1fffffff
    mls v19.4s, v7.4s, v31.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    str q19, [x20, #1056]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #21
    trn1 v21.2d, v11.2d, v19.2d
    str x4, [x0, #432]
    trn2 v22.2d, v11.2d, v19.2d
    ubfx x4, x10, #43, #14
    ldp x6, x11, [x1, #480]
    addp v11.4s, v11.4s, v19.4s
    ldr x5, [x2, #496]
    sub x5, x5, x6
    sub v15.4s, v22.4s, v21.4s
    add x6, x6, x12, lsl #1
    str q11, [x28, #912]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    str q15, [x28, #1056]
    and x6, x6, #0x1fffffff
    sub v21.4s, v17.4s, v16.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    sub v22.4s, v19.4s, v18.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #14
    sub v23.4s, v18.4s, v16.4s
    str x4, [x0, #440]
    sub v24.4s, v19.4s, v17.4s
    ubfx x4, x10, #50, #7
    ldp x6, x12, [x1, #496]
    sub v25.4s, v22.4s, v21.4s
    ldr x5, [x2, #504]
    str q21, [x20, #1920]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    str q22, [x20, #2064]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    str q23, [x20, #2208]
    and x6, x6, #0x1fffffff
    str q24, [x20, #2352]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    str q25, [x20, #2496]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #7
    sub v21.4s, v9.4s, v8.4s
    str x4, [x0, #448]
    sub v22.4s, v13.4s, v12.4s
    mov x4, #0
    add x1, x1, #512
    str q21, [x28, #1200]
    ldp x6, x11, [x1, #0]
    str q22, [x28, #1344]
    ldr x5, [x2, #512]
    sub x5, x5, x6
    sub v21.4s, v11.4s, v10.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    sub v22.4s, v15.4s, v14.4s
    add x8, x5, x6, asr #29
    str q21, [x28, #1488]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    str q22, [x28, #1632]
    add x6, x6, x9, asr #28
    sub v21.4s, v10.4s, v8.4s
    add x10, x6, x10, asr #57
    bfi x4, x10, #0, #57
    sub v22.4s, v14.4s, v12.4s
    ldp x6, x12, [x1, #16]
    ldr x5, [x2, #520]
    str q21, [x28, #1776]
    sub x5, x5, x6
    str q22, [x28, #1920]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v21.4s, v11.4s, v9.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v22.4s, v15.4s, v13.4s
    bfi x6, x9, #29, #28
    str q21, [x28, #2064]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    str q22, [x28, #2208]
    orr x4, x4, x10, lsl #57
    ldr q16, [x20, #64]
    str x4, [x0, #456]
    ubfx x4, x10, #7, #50
    ldr q24, [x19, #64]
    ldp x6, x11, [x1, #32]
    ldr x5, [x2, #528]
    sub v16.4s, v16.4s, v24.4s
    sub x5, x5, x6
    srshl v8.4s, v16.4s, v30.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ext v25.16b, v0.16b, v8.16b, #12
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    add v0.4s, v16.4s, v25.4s
    bfi x6, x8, #29, #28
    mls v0.4s, v8.4s, v31.4s
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    str q0, [x20, #64]
    orr x4, x4, x10, lsl #50
    ldr q17, [x20, #208]
    str x4, [x0, #464]
    ubfx x4, x10, #14, #43
    ldr q24, [x19, #208]
    ldp x6, x12, [x1, #48]
    ldr x5, [x2, #536]
    sub v17.4s, v17.4s, v24.4s
    sub x5, x5, x6
    srshl v9.4s, v17.4s, v30.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ext v25.16b, v1.16b, v9.16b, #12
    add x9, x5, x6, asr #29
    add v1.4s, v17.4s, v25.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    mls v1.4s, v9.4s, v31.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    str q1, [x20, #208]
    orr x4, x4, x10, lsl #43
    ldr q18, [x20, #352]
    str x4, [x0, #472]
    ubfx x4, x10, #21, #36
    ldr q24, [x19, #352]
    ldp x6, x11, [x1, #64]
    ldr x5, [x2, #544]
    sub v18.4s, v18.4s, v24.4s
    sub x5, x5, x6
    srshl v10.4s, v18.4s, v30.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ext v25.16b, v2.16b, v10.16b, #12
    add x8, x5, x6, asr #29
    add v2.4s, v18.4s, v25.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    mls v2.4s, v10.4s, v31.4s
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    str q2, [x20, #352]
    orr x4, x4, x10, lsl #36
    ldr q19, [x20, #496]
    str x4, [x0, #480]
    ubfx x4, x10, #28, #29
    ldr q24, [x19, #496]
    ldp x6, x12, [x1, #80]
    sub v19.4s, v19.4s, v24.4s
    ldr x5, [x2, #552]
    sub x5, x5, x6
    srshl v11.4s, v19.4s, v30.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ext v25.16b, v3.16b, v11.16b, #12
    add x9, x5, x6, asr #29
    add v3.4s, v19.4s, v25.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    mls v3.4s, v11.4s, v31.4s
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    str q3, [x20, #496]
    orr x4, x4, x10, lsl #29
    sub v21.4s, v1.4s, v0.4s
    str x4, [x0, #488]
    ubfx x4, x10, #35, #22
    sub v22.4s, v3.4s, v2.4s
    ldp x6, x11, [x1, #96]
    sub v23.4s, v2.4s, v0.4s
    ldr x5, [x2, #560]
    sub x5, x5, x6
    sub v24.4s, v3.4s, v1.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    sub v25.4s, v22.4s, v21.4s
    add x8, x5, x6, asr #29
    str q21, [x20, #1216]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    str q22, [x20, #1360]
    add x6, x6, x9, asr #28
    str q23, [x20, #1504]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #22
    str q24, [x20, #1648]
    str x4, [x0, #496]
    ubfx x4, x10, #42, #15
    str q25, [x20, #1792]
    ldp x6, x12, [x1, #112]
    ldr q16, [x19, #640]
    ldr x5, [x2, #568]
    sub x5, x5, x6
    ldr q24, [x20, #640]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v16.4s, v16.4s, v24.4s
    add x9, x5, x6, asr #29
    srshl v12.4s, v16.4s, v30.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ext v25.16b, v4.16b, v12.16b, #12
    add x6, x6, x8, asr #28
    add v16.4s, v16.4s, v25.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #15
    mls v16.4s, v12.4s, v31.4s
    str x4, [x0, #504]
    ubfx x4, x10, #49, #8
    str q16, [x20, #640]
    ldp x6, x11, [x1, #128]
    trn1 v21.2d, v0.2d, v16.2d
    ldr x5, [x2, #576]
    sub x5, x5, x6
    trn2 v22.2d, v0.2d, v16.2d
    add x6, x6, x12, lsl #1
    addp v0.4s, v0.4s, v16.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    sub v4.4s, v22.4s, v21.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    str q0, [x28, #64]
    add x6, x6, x9, asr #28
    str q4, [x28, #208]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #8
    ldr q17, [x19, #784]
    str x4, [x0, #512]
    ubfx x4, x10, #56, #1
    ldr q24, [x20, #784]
    ldp x6, x12, [x1, #144]
    sub v17.4s, v17.4s, v24.4s
    ldr x5, [x2, #584]
    sub x5, x5, x6
    srshl v13.4s, v17.4s, v30.4s
    add x6, x6, x11, lsl #1
    ext v25.16b, v5.16b, v13.16b, #12
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    add v17.4s, v17.4s, v25.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    mls v17.4s, v13.4s, v31.4s
    add x6, x6, x8, asr #28
    str q17, [x20, #784]
    add x10, x6, x10, asr #57
    bfi x4, x10, #1, #57
    trn1 v21.2d, v1.2d, v17.2d
    ldp x6, x11, [x1, #160]
    trn2 v22.2d, v1.2d, v17.2d
    ldr x5, [x2, #592]
    sub x5, x5, x6
    addp v1.4s, v1.4s, v17.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    sub v5.4s, v22.4s, v21.4s
    add x8, x5, x6, asr #29
    str q1, [x28, #352]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    str q5, [x28, #496]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    ldr q18, [x19, #928]
    orr x4, x4, x10, lsl #58
    ldr q24, [x20, #928]
    str x4, [x0, #520]
    ubfx x4, x10, #6, #51
    sub v18.4s, v18.4s, v24.4s
    ldp x6, x12, [x1, #176]
    srshl v14.4s, v18.4s, v30.4s
    ldr x5, [x2, #600]
    sub x5, x5, x6
    ext v25.16b, v6.16b, v14.16b, #12
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add v18.4s, v18.4s, v25.4s
    add x9, x5, x6, asr #29
    mls v18.4s, v14.4s, v31.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    str q18, [x20, #928]
    add x6, x6, x8, asr #28
    trn1 v21.2d, v2.2d, v18.2d
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #51
    trn2 v22.2d, v2.2d, v18.2d
    str x4, [x0, #528]
    ubfx x4, x10, #13, #44
    addp v2.4s, v2.4s, v18.4s
    ldp x6, x11, [x1, #192]
    sub v6.4s, v22.4s, v21.4s
    ldr x5, [x2, #608]
    sub x5, x5, x6
    str q2, [x28, #640]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q6, [x28, #784]
    add x8, x5, x6, asr #29
    ldr q19, [x19, #1072]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ldr q24, [x20, #1072]
    add x6, x6, x9, asr #28
    sub v19.4s, v19.4s, v24.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #44
    srshl v15.4s, v19.4s, v30.4s
    str x4, [x0, #536]
    ubfx x4, x10, #20, #37
    ext v25.16b, v7.16b, v15.16b, #12
    ldp x6, x12, [x1, #208]
    add v19.4s, v19.4s, v25.4s
    ldr x5, [x2, #616]
    sub x5, x5, x6
    mls v19.4s, v15.4s, v31.4s
    add x6, x6, x11, lsl #1
    str q19, [x20, #1072]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    trn1 v21.2d, v3.2d, v19.2d
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    trn2 v22.2d, v3.2d, v19.2d
    add x6, x6, x8, asr #28
    addp v3.4s, v3.4s, v19.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #37
    sub v7.4s, v22.4s, v21.4s
    str x4, [x0, #544]
    ubfx x4, x10, #27, #30
    str q3, [x28, #928]
    ldp x6, x11, [x1, #224]
    str q7, [x28, #1072]
    ldr x5, [x2, #624]
    sub x5, x5, x6
    sub v21.4s, v17.4s, v16.4s
    add x6, x6, x12, lsl #1
    sub v22.4s, v19.4s, v18.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    sub v23.4s, v18.4s, v16.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    sub v24.4s, v19.4s, v17.4s
    add x6, x6, x9, asr #28
    sub v25.4s, v22.4s, v21.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #30
    str q21, [x20, #1936]
    str x4, [x0, #552]
    ubfx x4, x10, #34, #23
    str q22, [x20, #2080]
    ldp x6, x12, [x1, #240]
    str q23, [x20, #2224]
    ldr x5, [x2, #632]
    sub x5, x5, x6
    str q24, [x20, #2368]
    add x6, x6, x11, lsl #1
    str q25, [x20, #2512]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    sub v21.4s, v1.4s, v0.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    sub v22.4s, v5.4s, v4.4s
    add x6, x6, x8, asr #28
    str q21, [x28, #1216]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #23
    str q22, [x28, #1360]
    str x4, [x0, #560]
    sub v21.4s, v3.4s, v2.4s
    ubfx x4, x10, #41, #16
    ldp x6, x11, [x1, #256]
    sub v22.4s, v7.4s, v6.4s
    ldr x5, [x2, #640]
    sub x5, x5, x6
    str q21, [x28, #1504]
    add x6, x6, x12, lsl #1
    str q22, [x28, #1648]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    sub v21.4s, v2.4s, v0.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    sub v22.4s, v6.4s, v4.4s
    add x6, x6, x9, asr #28
    str q21, [x28, #1792]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #16
    str q22, [x28, #1936]
    str x4, [x0, #568]
    sub v21.4s, v3.4s, v1.4s
    ubfx x4, x10, #48, #9
    ldp x6, x12, [x1, #272]
    sub v22.4s, v7.4s, v5.4s
    ldr x5, [x2, #648]
    sub x5, x5, x6
    str q21, [x28, #2080]
    add x6, x6, x11, lsl #1
    str q22, [x28, #2224]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ldr q16, [x20, #80]
    and x6, x6, #0x1fffffff
    ldr q24, [x19, #80]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    sub v16.4s, v16.4s, v24.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #9
    srshl v0.4s, v16.4s, v30.4s
    str x4, [x0, #576]
    ext v25.16b, v8.16b, v0.16b, #12
    ubfx x4, x10, #55, #2
    ldp x6, x11, [x1, #288]
    add v8.4s, v16.4s, v25.4s
    ldr x5, [x2, #656]
    sub x5, x5, x6
    mls v8.4s, v0.4s, v31.4s
    add x6, x6, x12, lsl #1
    str q8, [x20, #80]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ldr q17, [x20, #224]
    and x6, x6, #0x1fffffff
    ldr q24, [x19, #224]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    sub v17.4s, v17.4s, v24.4s
    add x10, x6, x10, asr #57
    bfi x4, x10, #2, #57
    srshl v1.4s, v17.4s, v30.4s
    ldp x6, x12, [x1, #304]
    ext v25.16b, v9.16b, v1.16b, #12
    ldr x5, [x2, #664]
    sub x5, x5, x6
    add v9.4s, v17.4s, v25.4s
    add x6, x6, x11, lsl #1
    mls v9.4s, v1.4s, v31.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    str q9, [x20, #224]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ldr q18, [x20, #368]
    add x6, x6, x8, asr #28
    ldr q24, [x19, #368]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #59
    sub v18.4s, v18.4s, v24.4s
    str x4, [x0, #584]
    ubfx x4, x10, #5, #52
    srshl v2.4s, v18.4s, v30.4s
    ldp x6, x11, [x1, #320]
    ext v25.16b, v10.16b, v2.16b, #12
    ldr x5, [x2, #672]
    sub x5, x5, x6
    add v10.4s, v18.4s, v25.4s
    add x6, x6, x12, lsl #1
    mls v10.4s, v2.4s, v31.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    str q10, [x20, #368]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ldr q19, [x20, #512]
    add x6, x6, x9, asr #28
    ldr q24, [x19, #512]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #52
    sub v19.4s, v19.4s, v24.4s
    str x4, [x0, #592]
    srshl v3.4s, v19.4s, v30.4s
    ubfx x4, x10, #12, #45
    ldp x6, x12, [x1, #336]
    ext v25.16b, v11.16b, v3.16b, #12
    ldr x5, [x2, #680]
    sub x5, x5, x6
    add v11.4s, v19.4s, v25.4s
    add x6, x6, x11, lsl #1
    mls v11.4s, v3.4s, v31.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    str q11, [x20, #512]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    sub v21.4s, v9.4s, v8.4s
    add x6, x6, x8, asr #28
    sub v22.4s, v11.4s, v10.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #45
    sub v23.4s, v10.4s, v8.4s
    str x4, [x0, #600]
    sub v24.4s, v11.4s, v9.4s
    ubfx x4, x10, #19, #38
    ldp x6, x11, [x1, #352]
    sub v25.4s, v22.4s, v21.4s
    ldr x5, [x2, #688]
    sub x5, x5, x6
    str q21, [x20, #1232]
    add x6, x6, x12, lsl #1
    str q22, [x20, #1376]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    str q23, [x20, #1520]
    and x6, x6, #0x1fffffff
    str q24, [x20, #1664]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    str q25, [x20, #1808]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #38
    ldr q16, [x19, #656]
    str x4, [x0, #608]
    ldr q24, [x20, #656]
    ubfx x4, x10, #26, #31
    ldp x6, x12, [x1, #368]
    sub v16.4s, v16.4s, v24.4s
    ldr x5, [x2, #696]
    sub x5, x5, x6
    srshl v4.4s, v16.4s, v30.4s
    add x6, x6, x11, lsl #1
    ext v25.16b, v12.16b, v4.16b, #12
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    add v16.4s, v16.4s, v25.4s
    and x6, x6, #0x1fffffff
    mls v16.4s, v4.4s, v31.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    str q16, [x20, #656]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #31
    trn1 v21.2d, v8.2d, v16.2d
    str x4, [x0, #616]
    trn2 v22.2d, v8.2d, v16.2d
    ubfx x4, x10, #33, #24
    ldp x6, x11, [x1, #384]
    addp v8.4s, v8.4s, v16.4s
    ldr x5, [x2, #704]
    sub v12.4s, v22.4s, v21.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q8, [x28, #80]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    str q12, [x28, #224]
    and x6, x6, #0x1fffffff
    ldr q17, [x19, #800]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    ldr q24, [x20, #800]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #24
    sub v17.4s, v17.4s, v24.4s
    str x4, [x0, #624]
    srshl v5.4s, v17.4s, v30.4s
    ubfx x4, x10, #40, #17
    ldp x6, x12, [x1, #400]
    ext v25.16b, v13.16b, v5.16b, #12
    ldr x5, [x2, #712]
    add v17.4s, v17.4s, v25.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    mls v17.4s, v5.4s, v31.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    str q17, [x20, #800]
    and x6, x6, #0x1fffffff
    trn1 v21.2d, v9.2d, v17.2d
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    trn2 v22.2d, v9.2d, v17.2d
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #17
    addp v9.4s, v9.4s, v17.4s
    str x4, [x0, #632]
    sub v13.4s, v22.4s, v21.4s
    ubfx x4, x10, #47, #10
    ldp x6, x11, [x1, #416]
    str q9, [x28, #368]
    ldr x5, [x2, #720]
    str q13, [x28, #512]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ldr q18, [x19, #944]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ldr q24, [x20, #944]
    and x6, x6, #0x1fffffff
    sub v18.4s, v18.4s, v24.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    srshl v6.4s, v18.4s, v30.4s
    add x10, x6, x10, asr #57
    ext v25.16b, v14.16b, v6.16b, #12
    orr x4, x4, x10, lsl #10
    str x4, [x0, #640]
    add v18.4s, v18.4s, v25.4s
    ubfx x4, x10, #54, #3
    ldp x6, x12, [x1, #432]
    mls v18.4s, v6.4s, v31.4s
    ldr x5, [x2, #728]
    str q18, [x20, #944]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    trn1 v21.2d, v10.2d, v18.2d
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    trn2 v22.2d, v10.2d, v18.2d
    and x6, x6, #0x1fffffff
    addp v10.4s, v10.4s, v18.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    sub v14.4s, v22.4s, v21.4s
    add x10, x6, x10, asr #57
    str q10, [x28, #656]
    bfi x4, x10, #3, #57
    ldp x6, x11, [x1, #448]
    str q14, [x28, #800]
    ldr x5, [x2, #736]
    sub x5, x5, x6
    ldr q19, [x19, #1088]
    add x6, x6, x12, lsl #1
    ldr q24, [x20, #1088]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    sub v19.4s, v19.4s, v24.4s
    and x6, x6, #0x1fffffff
    srshl v7.4s, v19.4s, v30.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    ext v25.16b, v15.16b, v7.16b, #12
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #60
    add v19.4s, v19.4s, v25.4s
    str x4, [x0, #648]
    mls v19.4s, v7.4s, v31.4s
    ubfx x4, x10, #4, #53
    ldp x6, x12, [x1, #464]
    str q19, [x20, #1088]
    ldr x5, [x2, #744]
    sub x5, x5, x6
    trn1 v21.2d, v11.2d, v19.2d
    add x6, x6, x11, lsl #1
    trn2 v22.2d, v11.2d, v19.2d
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    addp v11.4s, v11.4s, v19.4s
    and x6, x6, #0x1fffffff
    sub v15.4s, v22.4s, v21.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    str q11, [x28, #944]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #53
    str q15, [x28, #1088]
    str x4, [x0, #656]
    sub v21.4s, v17.4s, v16.4s
    ubfx x4, x10, #11, #46
    ldp x6, x11, [x1, #480]
    sub v22.4s, v19.4s, v18.4s
    ldr x5, [x2, #752]
    sub v23.4s, v18.4s, v16.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub v24.4s, v19.4s, v17.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    sub v25.4s, v22.4s, v21.4s
    and x6, x6, #0x1fffffff
    str q21, [x20, #1952]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    str q22, [x20, #2096]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #46
    str q23, [x20, #2240]
    str x4, [x0, #664]
    str q24, [x20, #2384]
    ubfx x4, x10, #18, #39
    ldp x6, x12, [x1, #496]
    str q25, [x20, #2528]
    ldr x5, [x2, #760]
    sub v21.4s, v9.4s, v8.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub v22.4s, v13.4s, v12.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    str q21, [x28, #1232]
    and x6, x6, #0x1fffffff
    str q22, [x28, #1376]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    sub v21.4s, v11.4s, v10.4s
    add x10, x6, x10, asr #57
    sub v22.4s, v15.4s, v14.4s
    orr x4, x4, x10, lsl #39
    str x4, [x0, #672]
    str q21, [x28, #1520]
    ubfx x4, x10, #25, #32
    add x1, x1, #512
    str q22, [x28, #1664]
    ldp x6, x11, [x1, #0]
    sub v21.4s, v10.4s, v8.4s
    ldr x5, [x2, #768]
    sub x5, x5, x6
    sub v22.4s, v14.4s, v12.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q21, [x28, #1808]
    add x8, x5, x6, asr #29
    str q22, [x28, #1952]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    sub v21.4s, v11.4s, v9.4s
    add x6, x6, x9, asr #28
    sub v22.4s, v15.4s, v13.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #32
    str q21, [x28, #2096]
    str x4, [x0, #680]
    ubfx x4, x10, #32, #25
    str q22, [x28, #2240]
    ldp x6, x12, [x1, #16]
    ldr q16, [x20, #96]
    ldr x5, [x2, #776]
    sub x5, x5, x6
    ldr q24, [x19, #96]
    add x6, x6, x11, lsl #1
    sub v16.4s, v16.4s, v24.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    srshl v8.4s, v16.4s, v30.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ext v25.16b, v0.16b, v8.16b, #12
    add x6, x6, x8, asr #28
    add v0.4s, v16.4s, v25.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #25
    mls v0.4s, v8.4s, v31.4s
    str x4, [x0, #688]
    ubfx x4, x10, #39, #18
    str q0, [x20, #96]
    ldp x6, x11, [x1, #32]
    ldr q17, [x20, #240]
    ldr x5, [x2, #784]
    sub x5, x5, x6
    ldr q24, [x19, #240]
    add x6, x6, x12, lsl #1
    sub v17.4s, v17.4s, v24.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    srshl v9.4s, v17.4s, v30.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ext v25.16b, v1.16b, v9.16b, #12
    add x6, x6, x9, asr #28
    add v1.4s, v17.4s, v25.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #18
    mls v1.4s, v9.4s, v31.4s
    str x4, [x0, #696]
    str q1, [x20, #240]
    ubfx x4, x10, #46, #11
    ldp x6, x12, [x1, #48]
    ldr q18, [x20, #384]
    ldr x5, [x2, #792]
    sub x5, x5, x6
    ldr q24, [x19, #384]
    add x6, x6, x11, lsl #1
    sub v18.4s, v18.4s, v24.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    srshl v10.4s, v18.4s, v30.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ext v25.16b, v2.16b, v10.16b, #12
    add x6, x6, x8, asr #28
    add v2.4s, v18.4s, v25.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #11
    mls v2.4s, v10.4s, v31.4s
    str x4, [x0, #704]
    str q2, [x20, #384]
    ubfx x4, x10, #53, #4
    ldp x6, x11, [x1, #64]
    ldr q19, [x20, #528]
    ldr x5, [x2, #800]
    sub x5, x5, x6
    ldr q24, [x19, #528]
    add x6, x6, x12, lsl #1
    sub v19.4s, v19.4s, v24.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    srshl v11.4s, v19.4s, v30.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ext v25.16b, v3.16b, v11.16b, #12
    add x6, x6, x9, asr #28
    add v3.4s, v19.4s, v25.4s
    add x10, x6, x10, asr #57
    bfi x4, x10, #4, #57
    mls v3.4s, v11.4s, v31.4s
    ldp x6, x12, [x1, #80]
    str q3, [x20, #528]
    ldr x5, [x2, #808]
    sub x5, x5, x6
    sub v21.4s, v1.4s, v0.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v22.4s, v3.4s, v2.4s
    add x9, x5, x6, asr #29
    sub v23.4s, v2.4s, v0.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    sub v24.4s, v3.4s, v1.4s
    add x6, x6, x8, asr #28
    sub v25.4s, v22.4s, v21.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #61
    str q21, [x20, #1248]
    str x4, [x0, #712]
    ubfx x4, x10, #3, #54
    str q22, [x20, #1392]
    ldp x6, x11, [x1, #96]
    str q23, [x20, #1536]
    ldr x5, [x2, #816]
    sub x5, x5, x6
    str q24, [x20, #1680]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q25, [x20, #1824]
    add x8, x5, x6, asr #29
    ldr q16, [x19, #672]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ldr q24, [x20, #672]
    add x6, x6, x9, asr #28
    sub v16.4s, v16.4s, v24.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #54
    srshl v12.4s, v16.4s, v30.4s
    str x4, [x0, #720]
    ubfx x4, x10, #10, #47
    ext v25.16b, v4.16b, v12.16b, #12
    ldp x6, x12, [x1, #112]
    add v16.4s, v16.4s, v25.4s
    ldr x5, [x2, #824]
    sub x5, x5, x6
    mls v16.4s, v12.4s, v31.4s
    add x6, x6, x11, lsl #1
    str q16, [x20, #672]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    trn1 v21.2d, v0.2d, v16.2d
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    trn2 v22.2d, v0.2d, v16.2d
    add x6, x6, x8, asr #28
    addp v0.4s, v0.4s, v16.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #47
    sub v4.4s, v22.4s, v21.4s
    str x4, [x0, #728]
    ubfx x4, x10, #17, #40
    str q0, [x28, #96]
    ldp x6, x11, [x1, #128]
    str q4, [x28, #240]
    ldr x5, [x2, #832]
    sub x5, x5, x6
    ldr q17, [x19, #816]
    add x6, x6, x12, lsl #1
    ldr q24, [x20, #816]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    sub v17.4s, v17.4s, v24.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    srshl v13.4s, v17.4s, v30.4s
    add x6, x6, x9, asr #28
    ext v25.16b, v5.16b, v13.16b, #12
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #40
    add v17.4s, v17.4s, v25.4s
    str x4, [x0, #736]
    mls v17.4s, v13.4s, v31.4s
    ubfx x4, x10, #24, #33
    ldp x6, x12, [x1, #144]
    str q17, [x20, #816]
    ldr x5, [x2, #840]
    sub x5, x5, x6
    trn1 v21.2d, v1.2d, v17.2d
    add x6, x6, x11, lsl #1
    trn2 v22.2d, v1.2d, v17.2d
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    addp v1.4s, v1.4s, v17.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    sub v5.4s, v22.4s, v21.4s
    add x6, x6, x8, asr #28
    str q1, [x28, #384]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #33
    str q5, [x28, #528]
    str x4, [x0, #744]
    ldr q18, [x19, #960]
    ubfx x4, x10, #31, #26
    ldp x6, x11, [x1, #160]
    ldr q24, [x20, #960]
    ldr x5, [x2, #848]
    sub x5, x5, x6
    sub v18.4s, v18.4s, v24.4s
    add x6, x6, x12, lsl #1
    srshl v14.4s, v18.4s, v30.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ext v25.16b, v6.16b, v14.16b, #12
    and x6, x6, #0x1fffffff
    add v18.4s, v18.4s, v25.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    mls v18.4s, v14.4s, v31.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #26
    str q18, [x20, #960]
    str x4, [x0, #752]
    trn1 v21.2d, v2.2d, v18.2d
    ubfx x4, x10, #38, #19
    ldp x6, x12, [x1, #176]
    trn2 v22.2d, v2.2d, v18.2d
    ldr x5, [x2, #856]
    sub x5, x5, x6
    addp v2.4s, v2.4s, v18.4s
    add x6, x6, x11, lsl #1
    sub v6.4s, v22.4s, v21.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    str q2, [x28, #672]
    and x6, x6, #0x1fffffff
    str q6, [x28, #816]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    ldr q19, [x19, #1104]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #19
    ldr q24, [x20, #1104]
    str x4, [x0, #760]
    sub v19.4s, v19.4s, v24.4s
    ubfx x4, x10, #45, #12
    ldp x6, x11, [x1, #192]
    srshl v15.4s, v19.4s, v30.4s
    ldr x5, [x2, #864]
    ext v25.16b, v7.16b, v15.16b, #12
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    add v19.4s, v19.4s, v25.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    mls v19.4s, v15.4s, v31.4s
    and x6, x6, #0x1fffffff
    str q19, [x20, #1104]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    trn1 v21.2d, v3.2d, v19.2d
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #12
    trn2 v22.2d, v3.2d, v19.2d
    str x4, [x0, #768]
    addp v3.4s, v3.4s, v19.4s
    ubfx x4, x10, #52, #5
    ldp x6, x12, [x1, #208]
    sub v7.4s, v22.4s, v21.4s
    ldr x5, [x2, #872]
    str q3, [x28, #960]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    str q7, [x28, #1104]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    sub v21.4s, v17.4s, v16.4s
    and x6, x6, #0x1fffffff
    sub v22.4s, v19.4s, v18.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    sub v23.4s, v18.4s, v16.4s
    add x10, x6, x10, asr #57
    sub v24.4s, v19.4s, v17.4s
    bfi x4, x10, #5, #57
    ldp x6, x11, [x1, #224]
    sub v25.4s, v22.4s, v21.4s
    ldr x5, [x2, #880]
    sub x5, x5, x6
    str q21, [x20, #1968]
    add x6, x6, x12, lsl #1
    str q22, [x20, #2112]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    str q23, [x20, #2256]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    str q24, [x20, #2400]
    add x6, x6, x9, asr #28
    str q25, [x20, #2544]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #62
    sub v21.4s, v1.4s, v0.4s
    str x4, [x0, #776]
    sub v22.4s, v5.4s, v4.4s
    ubfx x4, x10, #2, #55
    ldp x6, x12, [x1, #240]
    str q21, [x28, #1248]
    ldr x5, [x2, #888]
    sub x5, x5, x6
    str q22, [x28, #1392]
    add x6, x6, x11, lsl #1
    sub v21.4s, v3.4s, v2.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    sub v22.4s, v7.4s, v6.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    str q21, [x28, #1536]
    add x6, x6, x8, asr #28
    str q22, [x28, #1680]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #55
    sub v21.4s, v2.4s, v0.4s
    str x4, [x0, #784]
    sub v22.4s, v6.4s, v4.4s
    ubfx x4, x10, #9, #48
    ldp x6, x11, [x1, #256]
    str q21, [x28, #1824]
    ldr x5, [x2, #896]
    sub x5, x5, x6
    str q22, [x28, #1968]
    add x6, x6, x12, lsl #1
    sub v21.4s, v3.4s, v1.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    sub v22.4s, v7.4s, v5.4s
    and x6, x6, #0x1fffffff
    str q21, [x28, #2112]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    str q22, [x28, #2256]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #48
    ldr q16, [x20, #112]
    str x4, [x0, #792]
    ldr q24, [x19, #112]
    ubfx x4, x10, #16, #41
    ldp x6, x12, [x1, #272]
    sub v16.4s, v16.4s, v24.4s
    ldr x5, [x2, #904]
    sub x5, x5, x6
    srshl v0.4s, v16.4s, v30.4s
    add x6, x6, x11, lsl #1
    ext v25.16b, v8.16b, v0.16b, #12
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    add v8.4s, v16.4s, v25.4s
    and x6, x6, #0x1fffffff
    mls v8.4s, v0.4s, v31.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    str q8, [x20, #112]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #41
    ldr q17, [x20, #256]
    str x4, [x0, #800]
    ldr q24, [x19, #256]
    ubfx x4, x10, #23, #34
    ldp x6, x11, [x1, #288]
    sub v17.4s, v17.4s, v24.4s
    ldr x5, [x2, #912]
    srshl v1.4s, v17.4s, v30.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ext v25.16b, v9.16b, v1.16b, #12
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    add v9.4s, v17.4s, v25.4s
    and x6, x6, #0x1fffffff
    mls v9.4s, v1.4s, v31.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    str q9, [x20, #256]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #34
    ldr q18, [x20, #400]
    str x4, [x0, #808]
    ldr q24, [x19, #400]
    ubfx x4, x10, #30, #27
    ldp x6, x12, [x1, #304]
    sub v18.4s, v18.4s, v24.4s
    ldr x5, [x2, #920]
    srshl v2.4s, v18.4s, v30.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    ext v25.16b, v10.16b, v2.16b, #12
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    add v10.4s, v18.4s, v25.4s
    and x6, x6, #0x1fffffff
    mls v10.4s, v2.4s, v31.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    str q10, [x20, #400]
    add x10, x6, x10, asr #57
    ldr q19, [x20, #544]
    orr x4, x4, x10, lsl #27
    str x4, [x0, #816]
    ldr q24, [x19, #544]
    ubfx x4, x10, #37, #20
    ldp x6, x11, [x1, #320]
    sub v19.4s, v19.4s, v24.4s
    ldr x5, [x2, #928]
    srshl v3.4s, v19.4s, v30.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ext v25.16b, v11.16b, v3.16b, #12
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    add v11.4s, v19.4s, v25.4s
    and x6, x6, #0x1fffffff
    mls v11.4s, v3.4s, v31.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    str q11, [x20, #544]
    add x10, x6, x10, asr #57
    sub v21.4s, v9.4s, v8.4s
    orr x4, x4, x10, lsl #20
    str x4, [x0, #824]
    sub v22.4s, v11.4s, v10.4s
    ubfx x4, x10, #44, #13
    ldp x6, x12, [x1, #336]
    sub v23.4s, v10.4s, v8.4s
    ldr x5, [x2, #936]
    sub v24.4s, v11.4s, v9.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub v25.4s, v22.4s, v21.4s
    sub x5, x5, x12
    str q21, [x20, #1264]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q22, [x20, #1408]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    str q23, [x20, #1552]
    add x10, x6, x10, asr #57
    str q24, [x20, #1696]
    orr x4, x4, x10, lsl #13
    str x4, [x0, #832]
    str q25, [x20, #1840]
    ubfx x4, x10, #51, #6
    ldp x6, x11, [x1, #352]
    ldr q16, [x19, #688]
    ldr x5, [x2, #944]
    ldr q24, [x20, #688]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub v16.4s, v16.4s, v24.4s
    sub x5, x5, x11
    srshl v4.4s, v16.4s, v30.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ext v25.16b, v12.16b, v4.16b, #12
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add v16.4s, v16.4s, v25.4s
    add x10, x6, x10, asr #57
    mls v16.4s, v4.4s, v31.4s
    bfi x4, x10, #6, #57
    ldp x6, x12, [x1, #368]
    str q16, [x20, #688]
    ldr x5, [x2, #952]
    trn1 v21.2d, v8.2d, v16.2d
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    trn2 v22.2d, v8.2d, v16.2d
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    addp v8.4s, v8.4s, v16.4s
    and x6, x6, #0x1fffffff
    sub v12.4s, v22.4s, v21.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    str q8, [x28, #112]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #63
    str q12, [x28, #256]
    str x4, [x0, #840]
    ldr q17, [x19, #832]
    ubfx x4, x10, #1, #56
    ldp x6, x11, [x1, #384]
    ldr q24, [x20, #832]
    ldr x5, [x2, #960]
    sub v17.4s, v17.4s, v24.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    srshl v5.4s, v17.4s, v30.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ext v25.16b, v13.16b, v5.16b, #12
    and x6, x6, #0x1fffffff
    add v17.4s, v17.4s, v25.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    mls v17.4s, v5.4s, v31.4s
    add x10, x6, x10, asr #57
    str q17, [x20, #832]
    orr x4, x4, x10, lsl #56
    str x4, [x0, #848]
    trn1 v21.2d, v9.2d, v17.2d
    ubfx x4, x10, #8, #49
    ldp x6, x12, [x1, #400]
    trn2 v22.2d, v9.2d, v17.2d
    ldr x5, [x2, #968]
    addp v9.4s, v9.4s, v17.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub v13.4s, v22.4s, v21.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    str q9, [x28, #400]
    and x6, x6, #0x1fffffff
    str q13, [x28, #544]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    ldr q18, [x19, #976]
    add x10, x6, x10, asr #57
    ldr q24, [x20, #976]
    orr x4, x4, x10, lsl #49
    str x4, [x0, #856]
    sub v18.4s, v18.4s, v24.4s
    ubfx x4, x10, #15, #42
    ldp x6, x11, [x1, #416]
    srshl v6.4s, v18.4s, v30.4s
    ldr x5, [x2, #976]
    ext v25.16b, v14.16b, v6.16b, #12
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    add v18.4s, v18.4s, v25.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    mls v18.4s, v6.4s, v31.4s
    and x6, x6, #0x1fffffff
    str q18, [x20, #976]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    trn1 v21.2d, v10.2d, v18.2d
    add x10, x6, x10, asr #57
    trn2 v22.2d, v10.2d, v18.2d
    orr x4, x4, x10, lsl #42
    str x4, [x0, #864]
    addp v10.4s, v10.4s, v18.4s
    ubfx x4, x10, #22, #35
    ldp x6, x12, [x1, #432]
    sub v14.4s, v22.4s, v21.4s
    ldr x5, [x2, #984]
    str q10, [x28, #688]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    str q14, [x28, #832]
    sub x5, x5, x12
    ldr q19, [x19, #1120]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldr q24, [x20, #1120]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    sub v19.4s, v19.4s, v24.4s
    add x10, x6, x10, asr #57
    srshl v7.4s, v19.4s, v30.4s
    orr x4, x4, x10, lsl #35
    str x4, [x0, #872]
    ext v25.16b, v15.16b, v7.16b, #12
    ubfx x4, x10, #29, #28
    ldp x6, x11, [x1, #448]
    add v19.4s, v19.4s, v25.4s
    ldr x5, [x2, #992]
    mls v19.4s, v7.4s, v31.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q19, [x20, #1120]
    sub x5, x5, x11
    trn1 v21.2d, v11.2d, v19.2d
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    trn2 v22.2d, v11.2d, v19.2d
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    addp v11.4s, v11.4s, v19.4s
    add x10, x6, x10, asr #57
    sub v15.4s, v22.4s, v21.4s
    orr x4, x4, x10, lsl #28
    str x4, [x0, #880]
    str q11, [x28, #976]
    ubfx x4, x10, #36, #21
    str q15, [x28, #1120]
    ldp x6, x12, [x1, #464]
    ldr x5, [x2, #1000]
    sub v21.4s, v17.4s, v16.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub v22.4s, v19.4s, v18.4s
    sub x5, x5, x12
    sub v23.4s, v18.4s, v16.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v24.4s, v19.4s, v17.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    sub v25.4s, v22.4s, v21.4s
    add x10, x6, x10, asr #57
    str q21, [x20, #1984]
    orr x4, x4, x10, lsl #21
    str x4, [x0, #888]
    str q22, [x20, #2128]
    ubfx x4, x10, #43, #14
    str q23, [x20, #2272]
    ldp x6, x11, [x1, #480]
    ldr x5, [x2, #1008]
    str q24, [x20, #2416]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q25, [x20, #2560]
    sub x5, x5, x11
    sub v21.4s, v9.4s, v8.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v22.4s, v13.4s, v12.4s
    bfi x6, x8, #29, #28
    str q21, [x28, #1264]
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    str q22, [x28, #1408]
    orr x4, x4, x10, lsl #14
    str x4, [x0, #896]
    sub v21.4s, v11.4s, v10.4s
    ubfx x4, x10, #50, #7
    sub v22.4s, v15.4s, v14.4s
    ldp x6, x12, [x1, #496]
    ldr x5, [x2, #1016]
    str q21, [x28, #1552]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    str q22, [x28, #1696]
    sub x5, x5, x12
    sub v21.4s, v10.4s, v8.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v22.4s, v14.4s, v12.4s
    bfi x6, x9, #29, #28
    str q21, [x28, #1840]
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    str q22, [x28, #1984]
    orr x4, x4, x10, lsl #7
    str x4, [x0, #904]
    sub v21.4s, v11.4s, v9.4s
    mov x4, #0
    sub v22.4s, v15.4s, v13.4s
    add x1, x1, #512
    ldp x6, x11, [x1, #0]
    str q21, [x28, #2128]
    ldr x5, [x2, #1024]
    str q22, [x28, #2272]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ldr q16, [x20, #128]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ldr q24, [x19, #128]
    and x6, x6, #0x1fffffff
    sub v16.4s, v16.4s, v24.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    srshl v8.4s, v16.4s, v30.4s
    add x10, x6, x10, asr #57
    bfi x4, x10, #0, #57
    ext v25.16b, v0.16b, v8.16b, #12
    ldp x6, x12, [x1, #16]
    add v0.4s, v16.4s, v25.4s
    ldr x5, [x2, #1032]
    sub x5, x5, x6
    mls v0.4s, v8.4s, v31.4s
    add x6, x6, x11, lsl #1
    str q0, [x20, #128]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ldr q17, [x20, #272]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ldr q24, [x19, #272]
    add x6, x6, x8, asr #28
    sub v17.4s, v17.4s, v24.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #57
    srshl v9.4s, v17.4s, v30.4s
    str x4, [x0, #912]
    ext v25.16b, v1.16b, v9.16b, #12
    ubfx x4, x10, #7, #50
    ldp x6, x11, [x1, #32]
    add v1.4s, v17.4s, v25.4s
    ldr x5, [x2, #1040]
    sub x5, x5, x6
    mls v1.4s, v9.4s, v31.4s
    add x6, x6, x12, lsl #1
    str q1, [x20, #272]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ldr q18, [x20, #416]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ldr q24, [x19, #416]
    add x6, x6, x9, asr #28
    sub v18.4s, v18.4s, v24.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #50
    srshl v10.4s, v18.4s, v30.4s
    str x4, [x0, #920]
    ext v25.16b, v2.16b, v10.16b, #12
    ubfx x4, x10, #14, #43
    ldp x6, x12, [x1, #48]
    add v2.4s, v18.4s, v25.4s
    ldr x5, [x2, #1048]
    sub x5, x5, x6
    mls v2.4s, v10.4s, v31.4s
    add x6, x6, x11, lsl #1
    str q2, [x20, #416]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ldr q19, [x20, #560]
    and x6, x6, #0x1fffffff
    ldr q24, [x19, #560]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    sub v19.4s, v19.4s, v24.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #43
    srshl v11.4s, v19.4s, v30.4s
    str x4, [x0, #928]
    ext v25.16b, v3.16b, v11.16b, #12
    ubfx x4, x10, #21, #36
    ldp x6, x11, [x1, #64]
    add v3.4s, v19.4s, v25.4s
    ldr x5, [x2, #1056]
    sub x5, x5, x6
    mls v3.4s, v11.4s, v31.4s
    add x6, x6, x12, lsl #1
    str q3, [x20, #560]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    sub v21.4s, v1.4s, v0.4s
    and x6, x6, #0x1fffffff
    sub v22.4s, v3.4s, v2.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    sub v23.4s, v2.4s, v0.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #36
    sub v24.4s, v3.4s, v1.4s
    str x4, [x0, #936]
    sub v25.4s, v22.4s, v21.4s
    ubfx x4, x10, #28, #29
    ldp x6, x12, [x1, #80]
    str q21, [x20, #1280]
    ldr x5, [x2, #1064]
    sub x5, x5, x6
    str q22, [x20, #1424]
    add x6, x6, x11, lsl #1
    str q23, [x20, #1568]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    str q24, [x20, #1712]
    and x6, x6, #0x1fffffff
    str q25, [x20, #1856]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    ldr q16, [x19, #704]
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #29
    ldr q24, [x20, #704]
    str x4, [x0, #944]
    sub v16.4s, v16.4s, v24.4s
    ubfx x4, x10, #35, #22
    ldp x6, x11, [x1, #96]
    srshl v12.4s, v16.4s, v30.4s
    ldr x5, [x2, #1072]
    ext v25.16b, v4.16b, v12.16b, #12
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    add v16.4s, v16.4s, v25.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    mls v16.4s, v12.4s, v31.4s
    and x6, x6, #0x1fffffff
    str q16, [x20, #704]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    trn1 v21.2d, v0.2d, v16.2d
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #22
    trn2 v22.2d, v0.2d, v16.2d
    str x4, [x0, #952]
    addp v0.4s, v0.4s, v16.4s
    ubfx x4, x10, #42, #15
    ldp x6, x12, [x1, #112]
    sub v4.4s, v22.4s, v21.4s
    ldr x5, [x2, #1080]
    str q0, [x28, #128]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    str q4, [x28, #272]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ldr q17, [x19, #848]
    and x6, x6, #0x1fffffff
    ldr q24, [x20, #848]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    sub v17.4s, v17.4s, v24.4s
    add x10, x6, x10, asr #57
    srshl v13.4s, v17.4s, v30.4s
    orr x4, x4, x10, lsl #15
    str x4, [x0, #960]
    ext v25.16b, v5.16b, v13.16b, #12
    ubfx x4, x10, #49, #8
    ldp x6, x11, [x1, #128]
    add v17.4s, v17.4s, v25.4s
    ldr x5, [x2, #1088]
    mls v17.4s, v13.4s, v31.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q17, [x20, #848]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    trn1 v21.2d, v1.2d, v17.2d
    and x6, x6, #0x1fffffff
    trn2 v22.2d, v1.2d, v17.2d
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    addp v1.4s, v1.4s, v17.4s
    add x10, x6, x10, asr #57
    sub v5.4s, v22.4s, v21.4s
    orr x4, x4, x10, lsl #8
    str x4, [x0, #968]
    str q1, [x28, #416]
    ubfx x4, x10, #56, #1
    ldp x6, x12, [x1, #144]
    str q5, [x28, #560]
    ldr x5, [x2, #1096]
    ldr q18, [x19, #992]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    ldr q24, [x20, #992]
    sub x5, x5, x12
    sub v18.4s, v18.4s, v24.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    srshl v14.4s, v18.4s, v30.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    ext v25.16b, v6.16b, v14.16b, #12
    add x10, x6, x10, asr #57
    add v18.4s, v18.4s, v25.4s
    bfi x4, x10, #1, #57
    ldp x6, x11, [x1, #160]
    mls v18.4s, v14.4s, v31.4s
    ldr x5, [x2, #1104]
    sub x5, x5, x6
    str q18, [x20, #992]
    add x6, x6, x12, lsl #1
    trn1 v21.2d, v2.2d, v18.2d
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    trn2 v22.2d, v2.2d, v18.2d
    and x6, x6, #0x1fffffff
    addp v2.4s, v2.4s, v18.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    sub v6.4s, v22.4s, v21.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #58
    str q2, [x28, #704]
    str x4, [x0, #976]
    str q6, [x28, #848]
    ubfx x4, x10, #6, #51
    ldp x6, x12, [x1, #176]
    ldr q19, [x19, #1136]
    ldr x5, [x2, #1112]
    ldr q24, [x20, #1136]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub v19.4s, v19.4s, v24.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    srshl v15.4s, v19.4s, v30.4s
    and x6, x6, #0x1fffffff
    ext v25.16b, v7.16b, v15.16b, #12
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add v19.4s, v19.4s, v25.4s
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #51
    mls v19.4s, v15.4s, v31.4s
    str x4, [x0, #984]
    str q19, [x20, #1136]
    ubfx x4, x10, #13, #44
    ldp x6, x11, [x1, #192]
    trn1 v21.2d, v3.2d, v19.2d
    ldr x5, [x2, #1120]
    trn2 v22.2d, v3.2d, v19.2d
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    addp v3.4s, v3.4s, v19.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    sub v7.4s, v22.4s, v21.4s
    and x6, x6, #0x1fffffff
    str q3, [x28, #992]
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    str q7, [x28, #1136]
    add x10, x6, x10, asr #57
    sub v21.4s, v17.4s, v16.4s
    orr x4, x4, x10, lsl #44
    str x4, [x0, #992]
    sub v22.4s, v19.4s, v18.4s
    ubfx x4, x10, #20, #37
    ldp x6, x12, [x1, #208]
    sub v23.4s, v18.4s, v16.4s
    ldr x5, [x2, #1128]
    sub v24.4s, v19.4s, v17.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub v25.4s, v22.4s, v21.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    str q21, [x20, #2000]
    and x6, x6, #0x1fffffff
    str q22, [x20, #2144]
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    str q23, [x20, #2288]
    add x10, x6, x10, asr #57
    str q24, [x20, #2432]
    orr x4, x4, x10, lsl #37
    str x4, [x0, #1000]
    str q25, [x20, #2576]
    ubfx x4, x10, #27, #30
    ldp x6, x11, [x1, #224]
    sub v21.4s, v1.4s, v0.4s
    ldr x5, [x2, #1136]
    sub v22.4s, v5.4s, v4.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q21, [x28, #1280]
    sub x5, x5, x11
    str q22, [x28, #1424]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v21.4s, v3.4s, v2.4s
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    sub v22.4s, v7.4s, v6.4s
    add x10, x6, x10, asr #57
    str q21, [x28, #1568]
    orr x4, x4, x10, lsl #30
    str x4, [x0, #1008]
    str q22, [x28, #1712]
    ubfx x4, x10, #34, #23
    ldp x6, x12, [x1, #240]
    sub v21.4s, v2.4s, v0.4s
    ldr x5, [x2, #1144]
    sub v22.4s, v6.4s, v4.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    str q21, [x28, #1856]
    sub x5, x5, x12
    str q22, [x28, #2000]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v21.4s, v3.4s, v1.4s
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    sub v22.4s, v7.4s, v5.4s
    add x10, x6, x10, asr #57
    str q21, [x28, #2144]
    orr x4, x4, x10, lsl #23
    str x4, [x0, #1016]
    str q22, [x28, #2288]
    ubfx x4, x10, #41, #16
    and x0, x4, #1
    ldp d14, d15, [sp, #48]
    ldp d12, d13, [sp, #32]
    ldp d10, d11, [sp, #16]
    ldp d8, d9, [sp], #64
    ldr x21, [sp, #16]
    ldp x19, x20, [sp], #32
    ret
.section .note.GNU-stack,"",%progbits
