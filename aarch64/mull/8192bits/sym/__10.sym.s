// @id: mull_8192bits__10
// @tags: karatsuba, fixed-width, pinned-child
// @parent: mull_8192bits__2
// @note: Pair subtraction and magnitude traversals while keeping the fused reconstruction.
// @wide-recipe: wide-karatsuba paired-fused-4 __11.opt.7a1e87d3505bfcd4.s 7a1e87d3505bfcd4801ecc7d0290f9e5a79a7fbff63f051fd2c5891ff0de83a4
// @region-live-gprs: x3, x4, x5, x6, x7, x8
// Child archive: mull/4096bits/opt/__11.opt.7a1e87d3505bfcd4.s; SHA-256: 7a1e87d3505bfcd4801ecc7d0290f9e5a79a7fbff63f051fd2c5891ff0de83a4

.text
.p2align 6
.global mul8192
.type mul8192, %function
mul8192:
    stp x19, x20, [sp, #-48]!
    stp x21, x22, [sp, #16]
    stp x23, x30, [sp, #32]
    sub sp, sp, #2048
    mov x19, x0
    mov x20, x1
    mov x21, x2
    mov x22, sp

    bl .Lwide_leaf4096
    add x0, x19, #1024
    add x1, x20, #512
    add x2, x21, #512
    bl .Lwide_leaf4096

    add x0, x22, #1024
    mov x1, x20
    mov x2, x21
    mov x3, #512
    bl .Lwide_diff_pair
    mov x23, x0

    mov x0, x22
    add x1, x22, #1024
    add x2, x22, #1536
    bl .Lwide_leaf4096

    mov x0, x19
    add x1, x19, #1024
    mov x2, x22
    mov x4, x23
    add x3, x19, #512
    mov x8, #512
    bl .Lwide_recombine
    add sp, sp, #2048
    ldp x23, x30, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #48
    ret
.size mul8192, .-mul8192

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

.p2align 4
.Lwide_recombine:
    // x0 P0, x1 Q0, x2 difference, x3 current output, x8 half bytes.
    // Keep the diagonal, signed product, and output carries separate.
    mov x5, #0
    and x6, x4, #1
    mov x7, #0
.Lwide_fused_low:
    // Preserve original P1 in the consumed low difference slots.
slothy_zone2_begin:
    ldp x<left0>, x<left1>, [x0, #0]
    ldp x<left2>, x<left3>, [x0, #16]
    ldp x<right0>, x<right1>, [x1, #0]
    ldp x<right2>, x<right3>, [x1, #16]
    cmp x5, #1
    adcs x<sum0>, x<left0>, x<right0>
    adcs x<sum1>, x<left1>, x<right1>
    adcs x<sum2>, x<left2>, x<right2>
    adcs x<sum3>, x<left3>, x<right3>
    cset x5, cs
    ldp x<delta0>, x<delta1>, [x2, #0] // @slothy:reads=[wide8192_difference_0]
    ldp x<delta2>, x<delta3>, [x2, #16] // @slothy:reads=[wide8192_difference_16]
    eor x<delta0>, x<delta0>, x4
    eor x<delta1>, x<delta1>, x4
    eor x<delta2>, x<delta2>, x4
    eor x<delta3>, x<delta3>, x4
    cmp x6, #1
    adcs x<sum0>, x<sum0>, x<delta0>
    adcs x<sum1>, x<sum1>, x<delta1>
    adcs x<sum2>, x<sum2>, x<delta2>
    adcs x<sum3>, x<sum3>, x<delta3>
    cset x6, cs
    ldp x<old0>, x<old1>, [x3, #0]
    ldp x<old2>, x<old3>, [x3, #16]
    stp x<old0>, x<old1>, [x2, #0] // @slothy:writes=[wide8192_difference_0]
    stp x<old2>, x<old3>, [x2, #16] // @slothy:writes=[wide8192_difference_16]
    cmp x7, #1
    adcs x<sum0>, x<sum0>, x<old0>
    adcs x<sum1>, x<sum1>, x<old1>
    adcs x<sum2>, x<sum2>, x<old2>
    adcs x<sum3>, x<sum3>, x<old3>
    cset x7, cs
    stp x<sum0>, x<sum1>, [x3, #0]
    stp x<sum2>, x<sum3>, [x3, #16]
slothy_zone2_end:
    add x0, x0, #32
    add x1, x1, #32
    add x2, x2, #32
    add x3, x3, #32
    sub x8, x8, #32
    cbnz x8, .Lwide_fused_low
    // x3 and x0 now differ by one half. x2 points one half beyond the saved P1.
    sub x8, x3, x0
    sub x0, x2, x8
.Lwide_fused_high:
slothy_zone3_begin:
    ldp x<left0>, x<left1>, [x0, #0]
    ldp x<left2>, x<left3>, [x0, #16]
    ldp x<right0>, x<right1>, [x1, #0]
    ldp x<right2>, x<right3>, [x1, #16]
    cmp x5, #1
    adcs x<sum0>, x<left0>, x<right0>
    adcs x<sum1>, x<left1>, x<right1>
    adcs x<sum2>, x<left2>, x<right2>
    adcs x<sum3>, x<left3>, x<right3>
    cset x5, cs
    ldp x<delta0>, x<delta1>, [x2, #0]
    ldp x<delta2>, x<delta3>, [x2, #16]
    eor x<delta0>, x<delta0>, x4
    eor x<delta1>, x<delta1>, x4
    eor x<delta2>, x<delta2>, x4
    eor x<delta3>, x<delta3>, x4
    cmp x6, #1
    adcs x<sum0>, x<sum0>, x<delta0>
    adcs x<sum1>, x<sum1>, x<delta1>
    adcs x<sum2>, x<sum2>, x<delta2>
    adcs x<sum3>, x<sum3>, x<delta3>
    cset x6, cs
    ldp x<old0>, x<old1>, [x3, #0]
    ldp x<old2>, x<old3>, [x3, #16]
    cmp x7, #1
    adcs x<sum0>, x<sum0>, x<old0>
    adcs x<sum1>, x<sum1>, x<old1>
    adcs x<sum2>, x<sum2>, x<old2>
    adcs x<sum3>, x<sum3>, x<old3>
    cset x7, cs
    stp x<sum0>, x<sum1>, [x3, #0]
    stp x<sum2>, x<sum3>, [x3, #16]
slothy_zone3_end:
    add x0, x0, #32
    add x1, x1, #32
    add x2, x2, #32
    add x3, x3, #32
    sub x8, x8, #32
    cbnz x8, .Lwide_fused_high
    // Add both high carry contributions to Q1.
    add x7, x7, x5
    add x7, x7, x6
    add x7, x7, x4
    sub x8, x1, x3
.Lwide_fused_tail:
slothy_zone4_begin:
    ldp x<word0>, x<word1>, [x3, #0]
    ldp x<word2>, x<word3>, [x3, #16]
    adds x<word0>, x<word0>, x7
    adcs x<word1>, x<word1>, xzr
    adcs x<word2>, x<word2>, xzr
    adcs x<word3>, x<word3>, xzr
    cset x7, cs
    stp x<word0>, x<word1>, [x3, #0]
    stp x<word2>, x<word3>, [x3, #16]
slothy_zone4_end:
    add x3, x3, #32
    sub x8, x8, #32
    cbnz x8, .Lwide_fused_tail
    ret

.p2align 6
.type .Lwide_leaf4096, %function
.Lwide_leaf4096:
    stp x19, x20, [sp, #-48]!
    stp x21, x22, [sp, #16]
    stp x23, x30, [sp, #32]
    stp d8, d9, [sp, #-64]!
    stp d10, d11, [sp, #16]
    stp d12, d13, [sp, #32]
    stp d14, d15, [sp, #48]
    mov x19, x0
    mov x20, x1
    mov x21, x2
    sub sp, sp, #2, lsl #12
    sub sp, sp, #2048
    mov x22, sp
    add x23, x22, #2, lsl #12
    add x23, x23, #1888
    add x0, x22, #0
    add x2, x22, #1152
    mov x1, x20
    bl .Lwide_leaf4096_wk_pack
    add x0, x22, #576
    add x2, x22, #1872
    mov x1, x21
    bl .Lwide_leaf4096_wk_pack
    add x1, x22, #0
    add x2, x22, #576
    add x0, x22, #2592
    bl .Lwide_leaf4096_wk_rawleaf
    add x1, x22, #144
    add x2, x22, #720
    add x0, x22, #3168
    bl .Lwide_leaf4096_wk_rawleaf
    add x1, x22, #1152
    add x2, x22, #1872
    add x0, x22, #3744
    bl .Lwide_leaf4096_wk_rawleaf
    add x1, x22, #288
    add x2, x22, #864
    add x0, x22, #1, lsl #12
    add x0, x0, #224
    bl .Lwide_leaf4096_wk_rawleaf
    add x1, x22, #432
    add x2, x22, #1008
    add x0, x22, #1, lsl #12
    add x0, x0, #800
    bl .Lwide_leaf4096_wk_rawleaf
    add x1, x22, #1296
    add x2, x22, #2016
    add x0, x22, #1, lsl #12
    add x0, x0, #1376
    bl .Lwide_leaf4096_wk_rawleaf
    add x1, x22, #1440
    add x2, x22, #2160
    add x0, x22, #1, lsl #12
    add x0, x0, #1952
    bl .Lwide_leaf4096_wk_rawleaf
    add x1, x22, #1584
    add x2, x22, #2304
    add x0, x22, #1, lsl #12
    add x0, x0, #2528
    bl .Lwide_leaf4096_wk_rawleaf
    add x1, x22, #1728
    add x2, x22, #2448
    add x0, x22, #1, lsl #12
    add x0, x0, #3104
    bl .Lwide_leaf4096_wk_rawleaf
    add x0, x22, #1, lsl #12
    add x0, x0, #3680
    add x1, x22, #2592
    bl .Lwide_leaf4096_wk_recombine
    mov x0, x19
    add x1, x22, #1, lsl #12
    add x1, x1, #3680
    bl .Lwide_leaf4096_wk_carry
    b .Lwide_leaf4096_wk_return
.size .Lwide_leaf4096, .-.Lwide_leaf4096
.Lwide_leaf4096_wk_pack:
    adr x17, .Lwide_leaf4096_wk_round_shifts
    ldr q31, [x17]
    mov x8, x2
    ldr x2, [x1]
    lsl x2, x2, #1
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #0]
    ldr x3, [x1, #8]
    extr x2, x3, x2, #56
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d0, x5
    ins v0.d[1], x7
    srshl v0.4s, v0.4s, v31.4s
    str q0, [x0, #0]
    ldr x2, [x1, #128]
    lsr x2, x2, #1
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #128]
    ldr x3, [x1, #136]
    extr x2, x3, x2, #58
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d1, x5
    ins v1.d[1], x7
    srshl v1.4s, v1.4s, v31.4s
    str q1, [x0, #144]
    ldr x2, [x1, #256]
    lsr x2, x2, #3
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #256]
    ldr x3, [x1, #264]
    extr x2, x3, x2, #60
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d2, x5
    ins v2.d[1], x7
    srshl v2.4s, v2.4s, v31.4s
    str q2, [x0, #288]
    ldr x2, [x1, #384]
    lsr x2, x2, #5
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #384]
    ldr x3, [x1, #392]
    extr x2, x3, x2, #62
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d3, x5
    ins v3.d[1], x7
    srshl v3.4s, v3.4s, v31.4s
    str q3, [x0, #432]
    sub v4.4s, v1.4s, v0.4s
    sub v5.4s, v3.4s, v2.4s
    sub v6.4s, v2.4s, v0.4s
    sub v7.4s, v3.4s, v1.4s
    sub v16.4s, v5.4s, v4.4s
    str q4, [x8, #0]
    str q5, [x8, #144]
    str q6, [x8, #288]
    str q7, [x8, #432]
    str q16, [x8, #576]
    ldr x2, [x1, #8]
    ldr x3, [x1, #16]
    extr x2, x3, x2, #49
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #16]
    ldr x3, [x1, #24]
    extr x2, x3, x2, #42
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d0, x5
    ins v0.d[1], x7
    srshl v0.4s, v0.4s, v31.4s
    str q0, [x0, #16]
    ldr x2, [x1, #136]
    ldr x3, [x1, #144]
    extr x2, x3, x2, #51
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #144]
    ldr x3, [x1, #152]
    extr x2, x3, x2, #44
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d1, x5
    ins v1.d[1], x7
    srshl v1.4s, v1.4s, v31.4s
    str q1, [x0, #160]
    ldr x2, [x1, #264]
    ldr x3, [x1, #272]
    extr x2, x3, x2, #53
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #272]
    ldr x3, [x1, #280]
    extr x2, x3, x2, #46
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d2, x5
    ins v2.d[1], x7
    srshl v2.4s, v2.4s, v31.4s
    str q2, [x0, #304]
    ldr x2, [x1, #392]
    ldr x3, [x1, #400]
    extr x2, x3, x2, #55
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #400]
    ldr x3, [x1, #408]
    extr x2, x3, x2, #48
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d3, x5
    ins v3.d[1], x7
    srshl v3.4s, v3.4s, v31.4s
    str q3, [x0, #448]
    sub v4.4s, v1.4s, v0.4s
    sub v5.4s, v3.4s, v2.4s
    sub v6.4s, v2.4s, v0.4s
    sub v7.4s, v3.4s, v1.4s
    sub v16.4s, v5.4s, v4.4s
    str q4, [x8, #16]
    str q5, [x8, #160]
    str q6, [x8, #304]
    str q7, [x8, #448]
    str q16, [x8, #592]
    ldr x2, [x1, #24]
    ldr x3, [x1, #32]
    extr x2, x3, x2, #35
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #32]
    ldr x3, [x1, #40]
    extr x2, x3, x2, #28
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d0, x5
    ins v0.d[1], x7
    srshl v0.4s, v0.4s, v31.4s
    str q0, [x0, #32]
    ldr x2, [x1, #152]
    ldr x3, [x1, #160]
    extr x2, x3, x2, #37
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #160]
    ldr x3, [x1, #168]
    extr x2, x3, x2, #30
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d1, x5
    ins v1.d[1], x7
    srshl v1.4s, v1.4s, v31.4s
    str q1, [x0, #176]
    ldr x2, [x1, #280]
    ldr x3, [x1, #288]
    extr x2, x3, x2, #39
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #288]
    ldr x3, [x1, #296]
    extr x2, x3, x2, #32
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d2, x5
    ins v2.d[1], x7
    srshl v2.4s, v2.4s, v31.4s
    str q2, [x0, #320]
    ldr x2, [x1, #408]
    ldr x3, [x1, #416]
    extr x2, x3, x2, #41
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #416]
    ldr x3, [x1, #424]
    extr x2, x3, x2, #34
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d3, x5
    ins v3.d[1], x7
    srshl v3.4s, v3.4s, v31.4s
    str q3, [x0, #464]
    sub v4.4s, v1.4s, v0.4s
    sub v5.4s, v3.4s, v2.4s
    sub v6.4s, v2.4s, v0.4s
    sub v7.4s, v3.4s, v1.4s
    sub v16.4s, v5.4s, v4.4s
    str q4, [x8, #32]
    str q5, [x8, #176]
    str q6, [x8, #320]
    str q7, [x8, #464]
    str q16, [x8, #608]
    ldr x2, [x1, #40]
    ldr x3, [x1, #48]
    extr x2, x3, x2, #21
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #48]
    ldr x3, [x1, #56]
    extr x2, x3, x2, #14
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d0, x5
    ins v0.d[1], x7
    srshl v0.4s, v0.4s, v31.4s
    str q0, [x0, #48]
    ldr x2, [x1, #168]
    ldr x3, [x1, #176]
    extr x2, x3, x2, #23
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #176]
    ldr x3, [x1, #184]
    extr x2, x3, x2, #16
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d1, x5
    ins v1.d[1], x7
    srshl v1.4s, v1.4s, v31.4s
    str q1, [x0, #192]
    ldr x2, [x1, #296]
    ldr x3, [x1, #304]
    extr x2, x3, x2, #25
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #304]
    ldr x3, [x1, #312]
    extr x2, x3, x2, #18
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d2, x5
    ins v2.d[1], x7
    srshl v2.4s, v2.4s, v31.4s
    str q2, [x0, #336]
    ldr x2, [x1, #424]
    ldr x3, [x1, #432]
    extr x2, x3, x2, #27
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #432]
    ldr x3, [x1, #440]
    extr x2, x3, x2, #20
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d3, x5
    ins v3.d[1], x7
    srshl v3.4s, v3.4s, v31.4s
    str q3, [x0, #480]
    sub v4.4s, v1.4s, v0.4s
    sub v5.4s, v3.4s, v2.4s
    sub v6.4s, v2.4s, v0.4s
    sub v7.4s, v3.4s, v1.4s
    sub v16.4s, v5.4s, v4.4s
    str q4, [x8, #48]
    str q5, [x8, #192]
    str q6, [x8, #336]
    str q7, [x8, #480]
    str q16, [x8, #624]
    ldr x2, [x1, #56]
    ldr x3, [x1, #64]
    extr x2, x3, x2, #7
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #64]
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d0, x5
    ins v0.d[1], x7
    srshl v0.4s, v0.4s, v31.4s
    str q0, [x0, #64]
    ldr x2, [x1, #184]
    ldr x3, [x1, #192]
    extr x2, x3, x2, #9
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #192]
    lsr x2, x2, #2
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d1, x5
    ins v1.d[1], x7
    srshl v1.4s, v1.4s, v31.4s
    str q1, [x0, #208]
    ldr x2, [x1, #312]
    ldr x3, [x1, #320]
    extr x2, x3, x2, #11
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #320]
    lsr x2, x2, #4
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d2, x5
    ins v2.d[1], x7
    srshl v2.4s, v2.4s, v31.4s
    str q2, [x0, #352]
    ldr x2, [x1, #440]
    ldr x3, [x1, #448]
    extr x2, x3, x2, #13
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #448]
    lsr x2, x2, #6
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d3, x5
    ins v3.d[1], x7
    srshl v3.4s, v3.4s, v31.4s
    str q3, [x0, #496]
    sub v4.4s, v1.4s, v0.4s
    sub v5.4s, v3.4s, v2.4s
    sub v6.4s, v2.4s, v0.4s
    sub v7.4s, v3.4s, v1.4s
    sub v16.4s, v5.4s, v4.4s
    str q4, [x8, #64]
    str q5, [x8, #208]
    str q6, [x8, #352]
    str q7, [x8, #496]
    str q16, [x8, #640]
    ldr x2, [x1, #64]
    ldr x3, [x1, #72]
    extr x2, x3, x2, #57
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #72]
    ldr x3, [x1, #80]
    extr x2, x3, x2, #50
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d0, x5
    ins v0.d[1], x7
    srshl v0.4s, v0.4s, v31.4s
    str q0, [x0, #80]
    ldr x2, [x1, #192]
    ldr x3, [x1, #200]
    extr x2, x3, x2, #59
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #200]
    ldr x3, [x1, #208]
    extr x2, x3, x2, #52
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d1, x5
    ins v1.d[1], x7
    srshl v1.4s, v1.4s, v31.4s
    str q1, [x0, #224]
    ldr x2, [x1, #320]
    ldr x3, [x1, #328]
    extr x2, x3, x2, #61
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #328]
    ldr x3, [x1, #336]
    extr x2, x3, x2, #54
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d2, x5
    ins v2.d[1], x7
    srshl v2.4s, v2.4s, v31.4s
    str q2, [x0, #368]
    ldr x2, [x1, #448]
    ldr x3, [x1, #456]
    extr x2, x3, x2, #63
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #456]
    ldr x3, [x1, #464]
    extr x2, x3, x2, #56
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d3, x5
    ins v3.d[1], x7
    srshl v3.4s, v3.4s, v31.4s
    str q3, [x0, #512]
    sub v4.4s, v1.4s, v0.4s
    sub v5.4s, v3.4s, v2.4s
    sub v6.4s, v2.4s, v0.4s
    sub v7.4s, v3.4s, v1.4s
    sub v16.4s, v5.4s, v4.4s
    str q4, [x8, #80]
    str q5, [x8, #224]
    str q6, [x8, #368]
    str q7, [x8, #512]
    str q16, [x8, #656]
    ldr x2, [x1, #80]
    ldr x3, [x1, #88]
    extr x2, x3, x2, #43
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #88]
    ldr x3, [x1, #96]
    extr x2, x3, x2, #36
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d0, x5
    ins v0.d[1], x7
    srshl v0.4s, v0.4s, v31.4s
    str q0, [x0, #96]
    ldr x2, [x1, #208]
    ldr x3, [x1, #216]
    extr x2, x3, x2, #45
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #216]
    ldr x3, [x1, #224]
    extr x2, x3, x2, #38
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d1, x5
    ins v1.d[1], x7
    srshl v1.4s, v1.4s, v31.4s
    str q1, [x0, #240]
    ldr x2, [x1, #336]
    ldr x3, [x1, #344]
    extr x2, x3, x2, #47
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #344]
    ldr x3, [x1, #352]
    extr x2, x3, x2, #40
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d2, x5
    ins v2.d[1], x7
    srshl v2.4s, v2.4s, v31.4s
    str q2, [x0, #384]
    ldr x2, [x1, #464]
    ldr x3, [x1, #472]
    extr x2, x3, x2, #49
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #472]
    ldr x3, [x1, #480]
    extr x2, x3, x2, #42
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d3, x5
    ins v3.d[1], x7
    srshl v3.4s, v3.4s, v31.4s
    str q3, [x0, #528]
    sub v4.4s, v1.4s, v0.4s
    sub v5.4s, v3.4s, v2.4s
    sub v6.4s, v2.4s, v0.4s
    sub v7.4s, v3.4s, v1.4s
    sub v16.4s, v5.4s, v4.4s
    str q4, [x8, #96]
    str q5, [x8, #240]
    str q6, [x8, #384]
    str q7, [x8, #528]
    str q16, [x8, #672]
    ldr x2, [x1, #96]
    ldr x3, [x1, #104]
    extr x2, x3, x2, #29
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #104]
    ldr x3, [x1, #112]
    extr x2, x3, x2, #22
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d0, x5
    ins v0.d[1], x7
    srshl v0.4s, v0.4s, v31.4s
    str q0, [x0, #112]
    ldr x2, [x1, #224]
    ldr x3, [x1, #232]
    extr x2, x3, x2, #31
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #232]
    ldr x3, [x1, #240]
    extr x2, x3, x2, #24
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d1, x5
    ins v1.d[1], x7
    srshl v1.4s, v1.4s, v31.4s
    str q1, [x0, #256]
    ldr x2, [x1, #352]
    ldr x3, [x1, #360]
    extr x2, x3, x2, #33
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #360]
    ldr x3, [x1, #368]
    extr x2, x3, x2, #26
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d2, x5
    ins v2.d[1], x7
    srshl v2.4s, v2.4s, v31.4s
    str q2, [x0, #400]
    ldr x2, [x1, #480]
    ldr x3, [x1, #488]
    extr x2, x3, x2, #35
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #488]
    ldr x3, [x1, #496]
    extr x2, x3, x2, #28
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d3, x5
    ins v3.d[1], x7
    srshl v3.4s, v3.4s, v31.4s
    str q3, [x0, #544]
    sub v4.4s, v1.4s, v0.4s
    sub v5.4s, v3.4s, v2.4s
    sub v6.4s, v2.4s, v0.4s
    sub v7.4s, v3.4s, v1.4s
    sub v16.4s, v5.4s, v4.4s
    str q4, [x8, #112]
    str q5, [x8, #256]
    str q6, [x8, #400]
    str q7, [x8, #544]
    str q16, [x8, #688]
    ldr x2, [x1, #112]
    ldr x3, [x1, #120]
    extr x2, x3, x2, #15
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #120]
    ldr x3, [x1, #128]
    extr x2, x3, x2, #8
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d0, x5
    ins v0.d[1], x7
    srshl v0.4s, v0.4s, v31.4s
    str q0, [x0, #128]
    ldr x2, [x1, #240]
    ldr x3, [x1, #248]
    extr x2, x3, x2, #17
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #248]
    ldr x3, [x1, #256]
    extr x2, x3, x2, #10
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d1, x5
    ins v1.d[1], x7
    srshl v1.4s, v1.4s, v31.4s
    str q1, [x0, #272]
    ldr x2, [x1, #368]
    ldr x3, [x1, #376]
    extr x2, x3, x2, #19
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #376]
    ldr x3, [x1, #384]
    extr x2, x3, x2, #12
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d2, x5
    ins v2.d[1], x7
    srshl v2.4s, v2.4s, v31.4s
    str q2, [x0, #416]
    ldr x2, [x1, #496]
    ldr x3, [x1, #504]
    extr x2, x3, x2, #21
    lsl x5, x2, #2
    lsr x6, x2, #26
    bfi x5, x6, #32, #32
    ldr x2, [x1, #504]
    lsr x2, x2, #14
    lsl x7, x2, #2
    lsr x6, x2, #26
    bfi x7, x6, #32, #32
    fmov d3, x5
    ins v3.d[1], x7
    srshl v3.4s, v3.4s, v31.4s
    str q3, [x0, #560]
    sub v4.4s, v1.4s, v0.4s
    sub v5.4s, v3.4s, v2.4s
    sub v6.4s, v2.4s, v0.4s
    sub v7.4s, v3.4s, v1.4s
    sub v16.4s, v5.4s, v4.4s
    str q4, [x8, #128]
    str q5, [x8, #272]
    str q6, [x8, #416]
    str q7, [x8, #560]
    str q16, [x8, #704]
    ret
.Lwide_leaf4096_wk_recombine:
    add x2, x1, #288
    mov x3, #18
.Lwide_leaf4096_wk_projection_loop:
    ldr q0, [x1, #0]
    ldr q1, [x1, #576]
    ldr q2, [x1, #1152]
    ldr q3, [x1, #1728]
    ldr q4, [x1, #2304]
    ldr q5, [x1, #2880]
    ldr q6, [x1, #3456]
    ldr q7, [x1, #4032]
    ldr q8, [x1, #4608]
    add v18.2d, v0.2d, v1.2d
    add v20.2d, v3.2d, v4.2d
    add v21.2d, v6.2d, v7.2d
    sub v2.2d, v18.2d, v2.2d
    sub v5.2d, v20.2d, v5.2d
    add v18.2d, v18.2d, v3.2d
    sub v6.2d, v18.2d, v6.2d
    add v20.2d, v20.2d, v1.2d
    sub v7.2d, v20.2d, v7.2d
    add v18.2d, v2.2d, v5.2d
    sub v18.2d, v18.2d, v21.2d
    add v8.2d, v18.2d, v8.2d
    ldr q9, [x2, #0]
    ldr q10, [x2, #576]
    ldr q11, [x2, #1152]
    ldr q12, [x2, #1728]
    ldr q13, [x2, #2304]
    ldr q14, [x2, #2880]
    ldr q15, [x2, #3456]
    ldr q16, [x2, #4032]
    ldr q17, [x2, #4608]
    add v18.2d, v9.2d, v10.2d
    add v20.2d, v12.2d, v13.2d
    add v21.2d, v15.2d, v16.2d
    sub v11.2d, v18.2d, v11.2d
    sub v14.2d, v20.2d, v14.2d
    add v18.2d, v18.2d, v12.2d
    sub v15.2d, v18.2d, v15.2d
    add v20.2d, v20.2d, v10.2d
    sub v16.2d, v20.2d, v16.2d
    add v18.2d, v11.2d, v14.2d
    sub v18.2d, v18.2d, v21.2d
    add v17.2d, v18.2d, v17.2d
    str q0, [x0]
    add v19.2d, v2.2d, v9.2d
    str q19, [x0, #288]
    add v19.2d, v6.2d, v11.2d
    str q19, [x0, #576]
    add v19.2d, v8.2d, v15.2d
    str q19, [x0, #864]
    add v19.2d, v7.2d, v17.2d
    str q19, [x0, #1152]
    add v19.2d, v5.2d, v16.2d
    str q19, [x0, #1440]
    add v19.2d, v4.2d, v14.2d
    str q19, [x0, #1728]
    str q13, [x0, #2016]
    add x1, x1, #16
    add x2, x2, #16
    add x0, x0, #16
    subs x3, x3, #1
    b.ne .Lwide_leaf4096_wk_projection_loop
    ret
.Lwide_leaf4096_wk_carry:
    mov x4, #0
    mov x9, #0
    mov x10, #0
    ldp x6, x8, [x1, #0]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #0, #57
    ldp x6, x9, [x1, #16]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #57
    str x4, [x0, #0]
    ubfx x4, x10, #7, #50
    ldp x6, x8, [x1, #32]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #50
    str x4, [x0, #8]
    ubfx x4, x10, #14, #43
    ldp x6, x9, [x1, #48]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #43
    str x4, [x0, #16]
    ubfx x4, x10, #21, #36
    ldp x6, x8, [x1, #64]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #36
    str x4, [x0, #24]
    ubfx x4, x10, #28, #29
    ldp x6, x9, [x1, #80]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #29
    str x4, [x0, #32]
    ubfx x4, x10, #35, #22
    ldp x6, x8, [x1, #96]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #22
    str x4, [x0, #40]
    ubfx x4, x10, #42, #15
    ldp x6, x9, [x1, #112]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #15
    str x4, [x0, #48]
    ubfx x4, x10, #49, #8
    ldp x6, x8, [x1, #128]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #8
    str x4, [x0, #56]
    ubfx x4, x10, #56, #1
    ldp x6, x9, [x1, #144]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #1, #57
    ldp x6, x8, [x1, #160]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #58
    str x4, [x0, #64]
    ubfx x4, x10, #6, #51
    ldp x6, x9, [x1, #176]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #51
    str x4, [x0, #72]
    ubfx x4, x10, #13, #44
    ldp x6, x8, [x1, #192]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #44
    str x4, [x0, #80]
    ubfx x4, x10, #20, #37
    ldp x6, x9, [x1, #208]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #37
    str x4, [x0, #88]
    ubfx x4, x10, #27, #30
    ldp x6, x8, [x1, #224]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #30
    str x4, [x0, #96]
    ubfx x4, x10, #34, #23
    ldp x6, x9, [x1, #240]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #23
    str x4, [x0, #104]
    ubfx x4, x10, #41, #16
    ldp x6, x8, [x1, #256]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #16
    str x4, [x0, #112]
    ubfx x4, x10, #48, #9
    ldp x6, x9, [x1, #272]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #9
    str x4, [x0, #120]
    ubfx x4, x10, #55, #2
    ldp x6, x8, [x1, #288]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #2, #57
    ldp x6, x9, [x1, #304]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #59
    str x4, [x0, #128]
    ubfx x4, x10, #5, #52
    ldp x6, x8, [x1, #320]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #52
    str x4, [x0, #136]
    ubfx x4, x10, #12, #45
    ldp x6, x9, [x1, #336]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #45
    str x4, [x0, #144]
    ubfx x4, x10, #19, #38
    ldp x6, x8, [x1, #352]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #38
    str x4, [x0, #152]
    ubfx x4, x10, #26, #31
    ldp x6, x9, [x1, #368]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #31
    str x4, [x0, #160]
    ubfx x4, x10, #33, #24
    ldp x6, x8, [x1, #384]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #24
    str x4, [x0, #168]
    ubfx x4, x10, #40, #17
    ldp x6, x9, [x1, #400]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #17
    str x4, [x0, #176]
    ubfx x4, x10, #47, #10
    ldp x6, x8, [x1, #416]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #10
    str x4, [x0, #184]
    ubfx x4, x10, #54, #3
    ldp x6, x9, [x1, #432]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #3, #57
    ldp x6, x8, [x1, #448]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #60
    str x4, [x0, #192]
    ubfx x4, x10, #4, #53
    ldp x6, x9, [x1, #464]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #53
    str x4, [x0, #200]
    ubfx x4, x10, #11, #46
    ldp x6, x8, [x1, #480]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #46
    str x4, [x0, #208]
    ubfx x4, x10, #18, #39
    ldp x6, x9, [x1, #496]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #39
    str x4, [x0, #216]
    ubfx x4, x10, #25, #32
    add x1, x1, #512
    ldp x6, x8, [x1, #0]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #32
    str x4, [x0, #224]
    ubfx x4, x10, #32, #25
    ldp x6, x9, [x1, #16]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #25
    str x4, [x0, #232]
    ubfx x4, x10, #39, #18
    ldp x6, x8, [x1, #32]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #18
    str x4, [x0, #240]
    ubfx x4, x10, #46, #11
    ldp x6, x9, [x1, #48]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #11
    str x4, [x0, #248]
    ubfx x4, x10, #53, #4
    ldp x6, x8, [x1, #64]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #4, #57
    ldp x6, x9, [x1, #80]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #61
    str x4, [x0, #256]
    ubfx x4, x10, #3, #54
    ldp x6, x8, [x1, #96]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #54
    str x4, [x0, #264]
    ubfx x4, x10, #10, #47
    ldp x6, x9, [x1, #112]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #47
    str x4, [x0, #272]
    ubfx x4, x10, #17, #40
    ldp x6, x8, [x1, #128]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #40
    str x4, [x0, #280]
    ubfx x4, x10, #24, #33
    ldp x6, x9, [x1, #144]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #33
    str x4, [x0, #288]
    ubfx x4, x10, #31, #26
    ldp x6, x8, [x1, #160]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #26
    str x4, [x0, #296]
    ubfx x4, x10, #38, #19
    ldp x6, x9, [x1, #176]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #19
    str x4, [x0, #304]
    ubfx x4, x10, #45, #12
    ldp x6, x8, [x1, #192]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #12
    str x4, [x0, #312]
    ubfx x4, x10, #52, #5
    ldp x6, x9, [x1, #208]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #5, #57
    ldp x6, x8, [x1, #224]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #62
    str x4, [x0, #320]
    ubfx x4, x10, #2, #55
    ldp x6, x9, [x1, #240]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #55
    str x4, [x0, #328]
    ubfx x4, x10, #9, #48
    ldp x6, x8, [x1, #256]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #48
    str x4, [x0, #336]
    ubfx x4, x10, #16, #41
    ldp x6, x9, [x1, #272]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #41
    str x4, [x0, #344]
    ubfx x4, x10, #23, #34
    ldp x6, x8, [x1, #288]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #34
    str x4, [x0, #352]
    ubfx x4, x10, #30, #27
    ldp x6, x9, [x1, #304]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #27
    str x4, [x0, #360]
    ubfx x4, x10, #37, #20
    ldp x6, x8, [x1, #320]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #20
    str x4, [x0, #368]
    ubfx x4, x10, #44, #13
    ldp x6, x9, [x1, #336]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #13
    str x4, [x0, #376]
    ubfx x4, x10, #51, #6
    ldp x6, x8, [x1, #352]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #6, #57
    ldp x6, x9, [x1, #368]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #63
    str x4, [x0, #384]
    ubfx x4, x10, #1, #56
    ldp x6, x8, [x1, #384]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #56
    str x4, [x0, #392]
    ubfx x4, x10, #8, #49
    ldp x6, x9, [x1, #400]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #49
    str x4, [x0, #400]
    ubfx x4, x10, #15, #42
    ldp x6, x8, [x1, #416]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #42
    str x4, [x0, #408]
    ubfx x4, x10, #22, #35
    ldp x6, x9, [x1, #432]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #35
    str x4, [x0, #416]
    ubfx x4, x10, #29, #28
    ldp x6, x8, [x1, #448]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #28
    str x4, [x0, #424]
    ubfx x4, x10, #36, #21
    ldp x6, x9, [x1, #464]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #21
    str x4, [x0, #432]
    ubfx x4, x10, #43, #14
    ldp x6, x8, [x1, #480]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #14
    str x4, [x0, #440]
    ubfx x4, x10, #50, #7
    ldp x6, x9, [x1, #496]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #7
    str x4, [x0, #448]
    mov x4, #0
    add x1, x1, #512
    ldp x6, x8, [x1, #0]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #0, #57
    ldp x6, x9, [x1, #16]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #57
    str x4, [x0, #456]
    ubfx x4, x10, #7, #50
    ldp x6, x8, [x1, #32]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #50
    str x4, [x0, #464]
    ubfx x4, x10, #14, #43
    ldp x6, x9, [x1, #48]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #43
    str x4, [x0, #472]
    ubfx x4, x10, #21, #36
    ldp x6, x8, [x1, #64]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #36
    str x4, [x0, #480]
    ubfx x4, x10, #28, #29
    ldp x6, x9, [x1, #80]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #29
    str x4, [x0, #488]
    ubfx x4, x10, #35, #22
    ldp x6, x8, [x1, #96]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #22
    str x4, [x0, #496]
    ubfx x4, x10, #42, #15
    ldp x6, x9, [x1, #112]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #15
    str x4, [x0, #504]
    ubfx x4, x10, #49, #8
    ldp x6, x8, [x1, #128]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #8
    str x4, [x0, #512]
    ubfx x4, x10, #56, #1
    ldp x6, x9, [x1, #144]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #1, #57
    ldp x6, x8, [x1, #160]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #58
    str x4, [x0, #520]
    ubfx x4, x10, #6, #51
    ldp x6, x9, [x1, #176]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #51
    str x4, [x0, #528]
    ubfx x4, x10, #13, #44
    ldp x6, x8, [x1, #192]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #44
    str x4, [x0, #536]
    ubfx x4, x10, #20, #37
    ldp x6, x9, [x1, #208]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #37
    str x4, [x0, #544]
    ubfx x4, x10, #27, #30
    ldp x6, x8, [x1, #224]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #30
    str x4, [x0, #552]
    ubfx x4, x10, #34, #23
    ldp x6, x9, [x1, #240]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #23
    str x4, [x0, #560]
    ubfx x4, x10, #41, #16
    ldp x6, x8, [x1, #256]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #16
    str x4, [x0, #568]
    ubfx x4, x10, #48, #9
    ldp x6, x9, [x1, #272]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #9
    str x4, [x0, #576]
    ubfx x4, x10, #55, #2
    ldp x6, x8, [x1, #288]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #2, #57
    ldp x6, x9, [x1, #304]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #59
    str x4, [x0, #584]
    ubfx x4, x10, #5, #52
    ldp x6, x8, [x1, #320]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #52
    str x4, [x0, #592]
    ubfx x4, x10, #12, #45
    ldp x6, x9, [x1, #336]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #45
    str x4, [x0, #600]
    ubfx x4, x10, #19, #38
    ldp x6, x8, [x1, #352]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #38
    str x4, [x0, #608]
    ubfx x4, x10, #26, #31
    ldp x6, x9, [x1, #368]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #31
    str x4, [x0, #616]
    ubfx x4, x10, #33, #24
    ldp x6, x8, [x1, #384]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #24
    str x4, [x0, #624]
    ubfx x4, x10, #40, #17
    ldp x6, x9, [x1, #400]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #17
    str x4, [x0, #632]
    ubfx x4, x10, #47, #10
    ldp x6, x8, [x1, #416]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #10
    str x4, [x0, #640]
    ubfx x4, x10, #54, #3
    ldp x6, x9, [x1, #432]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #3, #57
    ldp x6, x8, [x1, #448]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #60
    str x4, [x0, #648]
    ubfx x4, x10, #4, #53
    ldp x6, x9, [x1, #464]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #53
    str x4, [x0, #656]
    ubfx x4, x10, #11, #46
    ldp x6, x8, [x1, #480]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #46
    str x4, [x0, #664]
    ubfx x4, x10, #18, #39
    ldp x6, x9, [x1, #496]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #39
    str x4, [x0, #672]
    ubfx x4, x10, #25, #32
    add x1, x1, #512
    ldp x6, x8, [x1, #0]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #32
    str x4, [x0, #680]
    ubfx x4, x10, #32, #25
    ldp x6, x9, [x1, #16]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #25
    str x4, [x0, #688]
    ubfx x4, x10, #39, #18
    ldp x6, x8, [x1, #32]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #18
    str x4, [x0, #696]
    ubfx x4, x10, #46, #11
    ldp x6, x9, [x1, #48]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #11
    str x4, [x0, #704]
    ubfx x4, x10, #53, #4
    ldp x6, x8, [x1, #64]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #4, #57
    ldp x6, x9, [x1, #80]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #61
    str x4, [x0, #712]
    ubfx x4, x10, #3, #54
    ldp x6, x8, [x1, #96]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #54
    str x4, [x0, #720]
    ubfx x4, x10, #10, #47
    ldp x6, x9, [x1, #112]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #47
    str x4, [x0, #728]
    ubfx x4, x10, #17, #40
    ldp x6, x8, [x1, #128]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #40
    str x4, [x0, #736]
    ubfx x4, x10, #24, #33
    ldp x6, x9, [x1, #144]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #33
    str x4, [x0, #744]
    ubfx x4, x10, #31, #26
    ldp x6, x8, [x1, #160]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #26
    str x4, [x0, #752]
    ubfx x4, x10, #38, #19
    ldp x6, x9, [x1, #176]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #19
    str x4, [x0, #760]
    ubfx x4, x10, #45, #12
    ldp x6, x8, [x1, #192]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #12
    str x4, [x0, #768]
    ubfx x4, x10, #52, #5
    ldp x6, x9, [x1, #208]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #5, #57
    ldp x6, x8, [x1, #224]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #62
    str x4, [x0, #776]
    ubfx x4, x10, #2, #55
    ldp x6, x9, [x1, #240]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #55
    str x4, [x0, #784]
    ubfx x4, x10, #9, #48
    ldp x6, x8, [x1, #256]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #48
    str x4, [x0, #792]
    ubfx x4, x10, #16, #41
    ldp x6, x9, [x1, #272]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #41
    str x4, [x0, #800]
    ubfx x4, x10, #23, #34
    ldp x6, x8, [x1, #288]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #34
    str x4, [x0, #808]
    ubfx x4, x10, #30, #27
    ldp x6, x9, [x1, #304]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #27
    str x4, [x0, #816]
    ubfx x4, x10, #37, #20
    ldp x6, x8, [x1, #320]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #20
    str x4, [x0, #824]
    ubfx x4, x10, #44, #13
    ldp x6, x9, [x1, #336]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #13
    str x4, [x0, #832]
    ubfx x4, x10, #51, #6
    ldp x6, x8, [x1, #352]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #6, #57
    ldp x6, x9, [x1, #368]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #63
    str x4, [x0, #840]
    ubfx x4, x10, #1, #56
    ldp x6, x8, [x1, #384]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #56
    str x4, [x0, #848]
    ubfx x4, x10, #8, #49
    ldp x6, x9, [x1, #400]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #49
    str x4, [x0, #856]
    ubfx x4, x10, #15, #42
    ldp x6, x8, [x1, #416]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #42
    str x4, [x0, #864]
    ubfx x4, x10, #22, #35
    ldp x6, x9, [x1, #432]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #35
    str x4, [x0, #872]
    ubfx x4, x10, #29, #28
    ldp x6, x8, [x1, #448]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #28
    str x4, [x0, #880]
    ubfx x4, x10, #36, #21
    ldp x6, x9, [x1, #464]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #21
    str x4, [x0, #888]
    ubfx x4, x10, #43, #14
    ldp x6, x8, [x1, #480]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #14
    str x4, [x0, #896]
    ubfx x4, x10, #50, #7
    ldp x6, x9, [x1, #496]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #7
    str x4, [x0, #904]
    mov x4, #0
    add x1, x1, #512
    ldp x6, x8, [x1, #0]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #0, #57
    ldp x6, x9, [x1, #16]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #57
    str x4, [x0, #912]
    ubfx x4, x10, #7, #50
    ldp x6, x8, [x1, #32]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #50
    str x4, [x0, #920]
    ubfx x4, x10, #14, #43
    ldp x6, x9, [x1, #48]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #43
    str x4, [x0, #928]
    ubfx x4, x10, #21, #36
    ldp x6, x8, [x1, #64]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #36
    str x4, [x0, #936]
    ubfx x4, x10, #28, #29
    ldp x6, x9, [x1, #80]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #29
    str x4, [x0, #944]
    ubfx x4, x10, #35, #22
    ldp x6, x8, [x1, #96]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #22
    str x4, [x0, #952]
    ubfx x4, x10, #42, #15
    ldp x6, x9, [x1, #112]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #15
    str x4, [x0, #960]
    ubfx x4, x10, #49, #8
    ldp x6, x8, [x1, #128]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #8
    str x4, [x0, #968]
    ubfx x4, x10, #56, #1
    ldp x6, x9, [x1, #144]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #1, #57
    ldp x6, x8, [x1, #160]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #58
    str x4, [x0, #976]
    ubfx x4, x10, #6, #51
    ldp x6, x9, [x1, #176]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #51
    str x4, [x0, #984]
    ubfx x4, x10, #13, #44
    ldp x6, x8, [x1, #192]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #44
    str x4, [x0, #992]
    ubfx x4, x10, #20, #37
    ldp x6, x9, [x1, #208]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #37
    str x4, [x0, #1000]
    ubfx x4, x10, #27, #30
    ldp x6, x8, [x1, #224]
    add x8, x8, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #30
    str x4, [x0, #1008]
    ubfx x4, x10, #34, #23
    ldp x6, x9, [x1, #240]
    add x9, x9, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #23
    str x4, [x0, #1016]
    ubfx x4, x10, #41, #16
    ret
.p2align 6
.type .Lwide_leaf4096_wk_rawleaf, %function
.Lwide_leaf4096_wk_rawleaf:
    mov x3, x23
    add x0, x0, #288
    ldr q0, [x2, #0]
    ldr q1, [x2, #16]
    ldr q2, [x2, #32]
    ldr q3, [x2, #48]
    ldr q4, [x2, #64]
    ldr q5, [x2, #80]
    ldr q6, [x2, #96]
    ldr q7, [x2, #112]
    ldr q8, [x2, #128]
    ldr q9, [x1, #0]
    ldr q12, [x1, #48]
    ldr q11, [x1, #32]
    ldr q10, [x1, #16]
    addp v29.4s, v9.4s, v0.4s
    addp v24.4s, v12.4s, v3.4s
    addp v31.4s, v11.4s, v2.4s
    umov x11, v29.d[0]
    umov x14, v31.d[1]
    str x11, [x3, #0]
    umov x11, v29.d[1]
    addp v29.4s, v10.4s, v1.4s
    umov x6, v31.d[0]
    str x11, [x3, #80]
    umov x9, v29.d[0]
    umov x13, v29.d[1]
    str x6, [x3, #16]
    ldr q14, [x1, #80]
    umov x15, v24.d[1]
    ldr q13, [x1, #64]
    ldr q15, [x1, #96]
    str x9, [x3, #8]
    umov x9, v24.d[0]
    str x9, [x3, #24]
    addp v27.4s, v14.4s, v5.4s
    addp v31.4s, v13.4s, v4.4s
    addp v24.4s, v15.4s, v6.4s
    umov x11, v31.d[1]
    umov x6, v31.d[0]
    str x11, [x3, #112]
    umov x5, v27.d[0]
    umov x16, v27.d[1]
    str x6, [x3, #32]
    str x5, [x3, #40]
    umov x5, v24.d[0]
    ldr q17, [x1, #128]
    ldr q16, [x1, #112]
    umov x10, v24.d[1]
    str x5, [x3, #48]
    str x10, [x3, #128]
    addp v31.4s, v17.4s, v8.4s
    addp v22.4s, v16.4s, v7.4s
    umov x10, v31.d[0]
    umov x11, v31.d[1]
    str x10, [x3, #64]
    umov x10, v22.d[0]
    umov x17, v22.d[1]
    str x11, [x3, #144]
    str x10, [x3, #56]
    ext v18.16B, v9.16B, v9.16B, #8
    ext v19.16B, v10.16B, v10.16B, #8
    mov x7, #0
    ext v20.16B, v11.16B, v11.16B, #8
    ldr x11, [x3, #0]
    smull v24.2D, v9.2S, v0.2S
    ldr x8, [x3, #80]
    smull2 v29.2D, v18.4S, v0.4S
    smull x5, w11, w8
    lsr x6, x8, #32
    smull x9, w11, w6
    smlal v29.2D, v18.2S, v0.2S
    lsr x4, x11, #32
    smaddl x6, w4, w8, x9
    umov x4, v24.d[0]
    add x11, x4, x7, lsl       #1
    umov x7, v24.d[1]
    sub x9, x5, x4
    sub x4, x9, x7
    umov x9, v29.d[0]
    stp x11, x4, [x0, #-288]
    add x12, x9, x7, lsl       #1
    umov x7, v29.d[1]
    sub x6, x6, x9
    sub x11, x6, x7
    stp x12, x11, [x0, #-272]
    lsr x5, x13, #32
    smull v24.2D, v9.2S, v1.2S
    ldr x11, [x3, #0]
    smull2 v29.2D, v18.4S, v1.4S
    ldr x6, [x3, #80]
    smlal2 v24.2D, v9.4S, v0.4S
    smull x9, w11, w13
    smull x8, w11, w5
    lsr x5, x11, #32
    lsr x12, x6, #32
    smaddl x11, w5, w12, x9
    smlal v29.2D, v18.2S, v1.2S
    ldr x4, [x3, #8]
    smlal v24.2D, v10.2S, v0.2S
    smaddl x9, w5, w13, x8
    smlal2 v29.2D, v19.4S, v0.4S
    smlal v29.2D, v19.2S, v0.2S
    smaddl x10, w4, w6, x11
    smaddl x5, w4, w12, x9
    lsr x12, x4, #32
    smaddl x11, w12, w6, x5
    umov x6, v24.d[0]
    add x4, x6, x7, lsl       #1
    sub x5, x10, x6
    umov x7, v24.d[1]
    sub x12, x5, x7
    stp x4, x12, [x0, #-256]
    umov x12, v29.d[0]
    add x5, x12, x7, lsl       #1
    umov x7, v29.d[1]
    sub x4, x11, x12
    sub x11, x4, x7
    stp x5, x11, [x0, #-240]
    ldr x11, [x3, #0]
    smull v24.2D, v9.2S, v2.2S
    lsr x9, x14, #32
    smull2 v29.2D, v18.4S, v2.4S
    lsr x5, x13, #32
    ldr x4, [x3, #8]
    smull x8, w11, w14
    smlal2 v24.2D, v9.4S, v1.4S
    smlal v24.2D, v10.2S, v1.2S
    smull x9, w11, w9
    lsr x11, x11, #32
    smaddl x8, w11, w5, x8
    smlal v29.2D, v18.2S, v2.2S
    smaddl x10, w11, w14, x9
    ldr x11, [x3, #80]
    smlal2 v24.2D, v10.4S, v0.4S
    smaddl x9, w4, w13, x8
    smlal2 v29.2D, v19.4S, v1.4S
    smaddl x10, w4, w5, x10
    smlal v29.2D, v19.2S, v1.2S
    smlal2 v29.2D, v20.4S, v0.4S
    lsr x5, x4, #32
    lsr x8, x11, #32
    smlal v24.2D, v11.2S, v0.2S
    smaddl x6, w5, w8, x9
    ldr x9, [x3, #16]
    smaddl x5, w5, w13, x10
    smlal v29.2D, v20.2S, v0.2S
    smaddl x8, w9, w8, x5
    lsr x5, x9, #32
    smaddl x6, w9, w11, x6
    umov x9, v24.d[0]
    smaddl x5, w5, w11, x8
    add x10, x9, x7, lsl       #1
    sub x9, x6, x9
    umov x7, v24.d[1]
    sub x8, x9, x7
    stp x10, x8, [x0, #-224]
    umov x8, v29.d[0]
    add x11, x8, x7, lsl       #1
    umov x7, v29.d[1]
    sub x5, x5, x8
    sub x9, x5, x7
    stp x11, x9, [x0, #-208]
    ldr x11, [x3, #0]
    smull v24.2D, v9.2S, v3.2S
    lsr x5, x15, #32
    smull2 v29.2D, v18.4S, v3.4S
    lsr x8, x14, #32
    smull x9, w11, w15
    smlal2 v24.2D, v9.4S, v2.4S
    smlal v24.2D, v10.2S, v2.2S
    smull x6, w11, w5
    lsr x5, x11, #32
    smaddl x11, w5, w8, x9
    smlal v29.2D, v18.2S, v3.2S
    ldr x9, [x3, #8]
    smaddl x6, w5, w15, x6
    smlal2 v29.2D, v19.4S, v2.4S
    smlal2 v24.2D, v10.4S, v1.4S
    smaddl x12, w9, w14, x11
    smaddl x10, w9, w8, x6
    lsr x11, x13, #32
    ldr x8, [x3, #16]
    lsr x6, x9, #32
    smaddl x5, w6, w11, x12
    ldr x4, [x3, #24]
    smlal v29.2D, v19.2S, v2.2S
    smaddl x12, w6, w14, x10
    smlal2 v29.2D, v20.4S, v1.4S
    smlal v29.2D, v20.2S, v1.2S
    smaddl x12, w8, w11, x12
    lsr x10, x8, #32
    smlal v24.2D, v11.2S, v1.2S
    smaddl x6, w8, w13, x5
    smlal2 v24.2D, v11.4S, v0.4S
    ldr x8, [x3, #80]
    smaddl x12, w10, w13, x12
    lsr x5, x8, #32
    ext v31.16B, v12.16B, v12.16B, #8
    smlal v24.2D, v12.2S, v0.2S
    smaddl x6, w10, w5, x6
    ext v27.16B, v12.16B, v12.16B, #8
    smaddl x11, w4, w8, x6
    smlal2 v29.2D, v31.4S, v0.4S
    smlal v29.2D, v27.2S, v0.2S
    smaddl x10, w4, w5, x12
    lsr x5, x4, #32
    umov x12, v24.d[0]
    smaddl x5, w5, w8, x10
    add x6, x12, x7, lsl       #1
    umov x7, v24.d[1]
    umov x9, v29.d[0]
    sub x8, x11, x12
    sub x10, x8, x7
    stp x6, x10, [x0, #-192]
    add x8, x9, x7, lsl         #1
    umov x7, v29.d[1]
    sub x10, x5, x9
    sub x11, x10, x7
    stp x8, x11, [x0, #-176]
    ldr x11, [x3, #0]
    smull v24.2D, v9.2S, v4.2S
    ldr x8, [x3, #112]
    smull2 v29.2D, v18.4S, v4.4S
    ldr x10, [x3, #8]
    smull x9, w11, w8
    lsr x5, x8, #32
    lsr x4, x11, #32
    smlal2 v24.2D, v9.4S, v3.4S
    smull x6, w11, w5
    lsr x5, x15, #32
    smlal v29.2D, v18.2S, v4.2S
    smaddl x11, w4, w5, x9
    smlal v24.2D, v10.2S, v3.2S
    smaddl x12, w4, w8, x6
    smlal2 v29.2D, v19.4S, v3.4S
    smaddl x8, w10, w5, x12
    smlal2 v24.2D, v10.4S, v2.4S
    smaddl x4, w10, w15, x11
    lsr x10, x10, #32
    smlal v29.2D, v19.2S, v3.2S
    lsr x11, x14, #32
    smaddl x6, w10, w15, x8
    smlal v24.2D, v11.2S, v2.2S
    ldr x8, [x3, #16]
    smaddl x4, w10, w11, x4
    smlal2 v29.2D, v20.4S, v2.4S
    smlal2 v24.2D, v11.4S, v1.4S
    smlal v29.2D, v20.2S, v2.2S
    ext v31.16B, v12.16B, v12.16B, #8
    smaddl x12, w8, w14, x4
    lsr x10, x8, #32
    smlal v24.2D, v12.2S, v1.2S
    smlal2 v29.2D, v31.4S, v1.4S
    ext v31.16B, v12.16B, v12.16B, #8
    smaddl x5, w8, w11, x6
    lsr x11, x13, #32
    smaddl x4, w10, w11, x12
    ldr x12, [x3, #24]
    smlal2 v24.2D, v12.4S, v0.4S
    smaddl x10, w10, w14, x5
    smaddl x6, w12, w13, x4
    lsr x9, x12, #32
    smaddl x4, w12, w11, x10
    smlal v24.2D, v13.2S, v0.2S
    ldr x12, [x3, #80]
    ldr x11, [x3, #32]
    smaddl x10, w9, w13, x4
    ext v27.16B, v13.16B, v13.16B, #8
    smlal v29.2D, v31.2S, v1.2S
    ext v31.16B, v13.16B, v13.16B, #8
    smlal2 v29.2D, v27.4S, v0.4S
    lsr x4, x11, #32
    smlal v29.2D, v31.2S, v0.2S
    lsr x8, x12, #32
    smaddl x6, w9, w8, x6
    smaddl x9, w11, w8, x10
    smaddl x10, w4, w12, x9
    umov x4, v24.d[0]
    smaddl x5, w11, w12, x6
    add x12, x4, x7, lsl       #1
    umov x7, v24.d[1]
    sub x8, x5, x4
    sub x11, x8, x7
    stp x12, x11, [x0, #-160]
    umov x12, v29.d[0]
    add x4, x12, x7, lsl       #1
    umov x7, v29.d[1]
    sub x12, x10, x12
    sub x8, x12, x7
    stp x4, x8, [x0, #-144]
    ldr x12, [x3, #8]
    smull v24.2D, v9.2S, v5.2S
    ldr x11, [x3, #0]
    smull2 v29.2D, v18.4S, v5.4S
    ldr x5, [x3, #112]
    smull x8, w11, w16
    smlal2 v24.2D, v9.4S, v4.4S
    lsr x9, x16, #32
    smlal v24.2D, v10.2S, v4.2S
    smull x9, w11, w9
    lsr x11, x11, #32
    lsr x6, x5, #32
    smlal2 v24.2D, v10.4S, v3.4S
    smaddl x4, w11, w6, x8
    smaddl x10, w11, w16, x9
    smlal v29.2D, v18.2S, v5.2S
    smaddl x10, w12, w6, x10
    smlal2 v29.2D, v19.4S, v4.4S
    lsr x6, x15, #32
    smaddl x4, w12, w5, x4
    lsr x12, x12, #32
    smlal v29.2D, v19.2S, v4.2S
    smaddl x4, w12, w6, x4
    smlal2 v29.2D, v20.4S, v3.4S
    smaddl x10, w12, w5, x10
    ext v31.16B, v12.16B, v12.16B, #8
    smlal v24.2D, v11.2S, v3.2S
    ldr x12, [x3, #16]
    smlal v29.2D, v20.2S, v3.2S
    ext v26.16B, v13.16B, v13.16B, #8
    smlal2 v29.2D, v31.4S, v2.4S
    ext v31.16B, v12.16B, v12.16B, #8
    smlal2 v24.2D, v11.4S, v2.4S
    smaddl x4, w12, w15, x4
    smlal v24.2D, v12.2S, v2.2S
    smaddl x10, w12, w6, x10
    smlal v29.2D, v31.2S, v2.2S
    lsr x12, x12, #32
    smlal2 v29.2D, v26.4S, v1.4S
    smaddl x10, w12, w15, x10
    lsr x6, x14, #32
    smaddl x4, w12, w6, x4
    ldr x12, [x3, #24]
    smlal2 v24.2D, v12.4S, v1.4S
    smlal v24.2D, v13.2S, v1.2S
    smaddl x10, w12, w6, x10
    lsr x6, x13, #32
    smaddl x4, w12, w14, x4
    lsr x12, x12, #32
    smaddl x10, w12, w14, x10
    smaddl x4, w12, w6, x4
    ldr x12, [x3, #32]
    ldr x9, [x3, #80]
    ext v25.16B, v13.16B, v13.16B, #8
    smlal2 v24.2D, v13.4S, v0.4S
    ext v30.16B, v14.16B, v14.16B, #8
    smlal v24.2D, v14.2S, v0.2S
    smaddl x4, w12, w13, x4
    smlal v29.2D, v25.2S, v1.2S
    lsr x5, x9, #32
    ext v22.16B, v14.16B, v14.16B, #8
    smaddl x10, w12, w6, x10
    lsr x12, x12, #32
    smlal2 v29.2D, v30.4S, v0.4S
    smaddl x4, w12, w5, x4
    smlal v29.2D, v22.2S, v0.2S
    smaddl x10, w12, w13, x10
    ldr x12, [x3, #40]
    smaddl x6, w12, w9, x4
    smaddl x10, w12, w5, x10
    lsr x12, x12, #32
    smaddl x4, w12, w9, x10
    umov x12, v24.d[0]
    add x10, x12, x7, lsl       #1
    umov x7, v24.d[1]
    sub x12, x6, x12
    sub x12, x12, x7
    stp x10, x12, [x0, #-128]
    umov x12, v29.d[0]
    add x10, x12, x7, lsl       #1
    umov x7, v29.d[1]
    sub x12, x4, x12
    sub x12, x12, x7
    stp x10, x12, [x0, #-112]
    ldr x8, [x3, #128]
    lsr x10, x16, #32
    ldr x11, [x3, #0]
    smull2 v29.2D, v18.4S, v6.4S
    smull v24.2D, v9.2S, v6.2S
    smull x5, w11, w8
    lsr x6, x11, #32
    smlal v29.2D, v18.2S, v6.2S
    lsr x9, x8, #32
    smull x4, w11, w9
    smlal2 v29.2D, v19.4S, v5.4S
    smaddl x11, w6, w10, x5
    smlal v29.2D, v19.2S, v5.2S
    smaddl x12, w6, w8, x4
    ldr x8, [x3, #8]
    smlal2 v29.2D, v20.4S, v4.4S
    smlal2 v24.2D, v9.4S, v5.4S
    smlal v24.2D, v10.2S, v5.2S
    smlal2 v24.2D, v10.4S, v4.4S
    smaddl x12, w8, w10, x12
    lsr x5, x8, #32
    ldr x10, [x3, #112]
    smlal v24.2D, v11.2S, v4.2S
    smaddl x4, w8, w16, x11
    smlal2 v24.2D, v11.4S, v3.4S
    smaddl x8, w5, w16, x12
    ldr x12, [x3, #16]
    lsr x6, x10, #32
    smaddl x11, w5, w6, x4
    lsr x4, x15, #32
    smaddl x5, w12, w6, x8
    ext v27.16B, v13.16B, v13.16B, #8
    ext v31.16B, v12.16B, v12.16B, #8
    smaddl x9, w12, w10, x11
    lsr x11, x12, #32
    smlal v29.2D, v20.2S, v4.2S
    smaddl x12, w11, w10, x5
    smlal2 v29.2D, v31.4S, v3.4S
    ext v31.16B, v12.16B, v12.16B, #8
    ldr x5, [x3, #24]
    smaddl x6, w11, w4, x9
    lsr x9, x14, #32
    smlal v24.2D, v12.2S, v3.2S
    smlal v29.2D, v31.2S, v3.2S
    ext v31.16B, v13.16B, v13.16B, #8
    smlal2 v24.2D, v12.4S, v2.4S
    smlal2 v29.2D, v31.4S, v2.4S
    lsr x10, x5, #32
    smaddl x8, w5, w15, x6
    smlal v29.2D, v27.2S, v2.2S
    smaddl x6, w5, w4, x12
    ldr x4, [x3, #32]
    lsr x12, x13, #32
    smlal v24.2D, v13.2S, v2.2S
    smaddl x11, w10, w9, x8
    smlal2 v24.2D, v13.4S, v1.4S
    smaddl x10, w10, w15, x6
    smaddl x8, w4, w14, x11
    smaddl x9, w4, w9, x10
    lsr x4, x4, #32
    ext v27.16B, v14.16B, v14.16B, #8
    ldr x10, [x3, #40]
    smaddl x11, w4, w12, x8
    smlal v24.2D, v14.2S, v1.2S
    smlal2 v29.2D, v27.4S, v1.4S
    smaddl x5, w4, w14, x9
    ext v25.16B, v14.16B, v14.16B, #8
    ldr x8, [x3, #80]
    smlal2 v24.2D, v14.4S, v0.4S
    smaddl x11, w10, w13, x11
    lsr x6, x10, #32
    ext v27.16B, v15.16B, v15.16B, #8
    smlal v24.2D, v15.2S, v0.2S
    smaddl x4, w10, w12, x5
    smlal v29.2D, v25.2S, v1.2S
    ldr x10, [x3, #48]
    ext v31.16B, v15.16B, v15.16B, #8
    smaddl x4, w6, w13, x4
    smlal2 v29.2D, v27.4S, v0.4S
    lsr x12, x8, #32
    smaddl x9, w6, w12, x11
    smlal v29.2D, v31.2S, v0.2S
    smaddl x11, w10, w8, x9
    lsr x5, x10, #32
    umov x9, v24.d[0]
    smaddl x6, w10, w12, x4
    smaddl x4, w5, w8, x6
    add x8, x9, x7, lsl       #1
    umov x7, v24.d[1]
    sub x6, x11, x9
    umov x10, v29.d[0]
    sub x12, x6, x7
    stp x8, x12, [x0, #-96]
    add x5, x10, x7, lsl       #1
    umov x7, v29.d[1]
    sub x11, x4, x10
    sub x11, x11, x7
    stp x5, x11, [x0, #-80]
    ldr x12, [x3, #8]
    smull v24.2D, v9.2S, v7.2S
    lsr x9, x17, #32
    ldr x11, [x3, #0]
    smull2 v29.2D, v18.4S, v7.4S
    ldr x5, [x3, #128]
    smull x8, w11, w17
    smlal2 v24.2D, v9.4S, v6.4S
    smull x9, w11, w9
    lsr x11, x11, #32
    lsr x6, x5, #32
    smlal v29.2D, v18.2S, v7.2S
    smaddl x4, w11, w6, x8
    smlal2 v29.2D, v19.4S, v6.4S
    smaddl x10, w11, w17, x9
    smlal v29.2D, v19.2S, v6.2S
    smaddl x10, w12, w6, x10
    lsr x6, x16, #32
    smlal2 v29.2D, v20.4S, v5.4S
    smaddl x4, w12, w5, x4
    smlal v29.2D, v20.2S, v5.2S
    lsr x12, x12, #32
    smaddl x10, w12, w5, x10
    smlal v24.2D, v10.2S, v6.2S
    ldr x5, [x3, #112]
    smlal2 v24.2D, v10.4S, v5.4S
    smaddl x4, w12, w6, x4
    ldr x12, [x3, #16]
    smlal v24.2D, v11.2S, v5.2S
    smlal2 v24.2D, v11.4S, v4.4S
    smaddl x4, w12, w16, x4
    smaddl x10, w12, w6, x10
    lsr x12, x12, #32
    smaddl x10, w12, w16, x10
    lsr x6, x5, #32
    ext v31.16B, v12.16B, v12.16B, #8
    smaddl x4, w12, w6, x4
    smlal v24.2D, v12.2S, v4.2S
    ldr x12, [x3, #24]
    smlal2 v29.2D, v31.4S, v4.4S
    ext v27.16B, v12.16B, v12.16B, #8
    smlal2 v24.2D, v12.4S, v3.4S
    ext v26.16B, v13.16B, v13.16B, #8
    smlal v24.2D, v13.2S, v3.2S
    smaddl x4, w12, w5, x4
    smlal v29.2D, v27.2S, v4.2S
    ext v25.16B, v13.16B, v13.16B, #8
    smlal2 v24.2D, v13.4S, v2.4S
    smaddl x10, w12, w6, x10
    lsr x12, x12, #32
    lsr x6, x15, #32
    smaddl x10, w12, w5, x10
    ext v30.16B, v14.16B, v14.16B, #8
    smlal v24.2D, v14.2S, v2.2S
    smaddl x4, w12, w6, x4
    ldr x12, [x3, #32]
    smlal2 v29.2D, v26.4S, v3.4S
    ext v22.16B, v14.16B, v14.16B, #8
    smlal v29.2D, v25.2S, v3.2S
    smlal2 v29.2D, v30.4S, v2.4S
    smaddl x4, w12, w15, x4
    smaddl x10, w12, w6, x10
    lsr x12, x12, #32
    lsr x6, x14, #32
    smaddl x10, w12, w15, x10
    smaddl x4, w12, w6, x4
    ldr x12, [x3, #40]
    smaddl x4, w12, w14, x4
    smlal2 v24.2D, v14.4S, v1.4S
    ext v23.16B, v15.16B, v15.16B, #8
    ldr x9, [x3, #80]
    smaddl x10, w12, w6, x10
    smlal v24.2D, v15.2S, v1.2S
    lsr x12, x12, #32
    ext v21.16B, v15.16B, v15.16B, #8
    lsr x6, x13, #32
    smlal v29.2D, v22.2S, v2.2S
    smaddl x10, w12, w14, x10
    ext v28.16B, v16.16B, v16.16B, #8
    smaddl x4, w12, w6, x4
    ldr x12, [x3, #48]
    smlal2 v29.2D, v21.4S, v1.4S
    lsr x5, x9, #32
    smlal v29.2D, v23.2S, v1.2S
    smlal2 v29.2D, v28.4S, v0.4S
    ext v28.16B, v16.16B, v16.16B, #8
    smlal2 v24.2D, v15.4S, v0.4S
    smaddl x10, w12, w6, x10
    smlal v29.2D, v28.2S, v0.2S
    smaddl x4, w12, w13, x4
    lsr x12, x12, #32
    smlal v24.2D, v16.2S, v0.2S
    smaddl x10, w12, w13, x10
    smaddl x4, w12, w5, x4
    ldr x12, [x3, #56]
    smaddl x10, w12, w5, x10
    smaddl x6, w12, w9, x4
    lsr x12, x12, #32
    smaddl x4, w12, w9, x10
    umov x12, v24.d[0]
    add x10, x12, x7, lsl         #1
    umov x7, v24.d[1]
    sub x12, x6, x12
    sub x12, x12, x7
    stp x10, x12, [x0, #-64]
    umov x12, v29.d[0]
    add x10, x12, x7, lsl       #1
    umov x7, v29.d[1]
    sub x12, x4, x12
    sub x12, x12, x7
    stp x10, x12, [x0, #-48]
    ldr x8, [x3, #144]
    smull2 v29.2D, v18.4S, v8.4S
    ext v31.16B, v12.16B, v12.16B, #8
    ldr x11, [x3, #0]
    ldr x12, [x3, #8]
    smull v24.2D, v9.2S, v8.2S
    smlal v29.2D, v18.2S, v8.2S
    smull x5, w11, w8
    lsr x10, x11, #32
    lsr x9, x8, #32
    smull x6, w11, w9
    lsr x9, x17, #32
    smlal2 v29.2D, v19.4S, v7.4S
    smlal v29.2D, v19.2S, v7.2S
    smaddl x4, w10, w9, x5
    smaddl x10, w10, w8, x6
    ldr x8, [x3, #128]
    smlal2 v29.2D, v20.4S, v6.4S
    smaddl x6, w12, w9, x10
    lsr x9, x12, #32
    smlal v29.2D, v20.2S, v6.2S
    smaddl x4, w12, w17, x4
    smlal2 v29.2D, v31.4S, v5.4S
    smlal2 v24.2D, v9.4S, v7.4S
    smlal v24.2D, v10.2S, v7.2S
    lsr x5, x8, #32
    smaddl x11, w9, w5, x4
    smlal2 v24.2D, v10.4S, v6.4S
    smaddl x4, w9, w17, x6
    smlal v24.2D, v11.2S, v6.2S
    ldr x6, [x3, #16]
    smlal2 v24.2D, v11.4S, v5.4S
    smlal v24.2D, v12.2S, v5.2S
    smaddl x10, w6, w5, x4
    lsr x4, x6, #32
    smaddl x12, w6, w8, x11
    lsr x5, x16, #32
    smaddl x12, w4, w5, x12
    ext v30.16B, v14.16B, v14.16B, #8
    smlal2 v24.2D, v12.4S, v4.4S
    smaddl x4, w4, w8, x10
    ldr x10, [x3, #24]
    ext v31.16B, v12.16B, v12.16B, #8
    smlal v24.2D, v13.2S, v4.2S
    smlal2 v24.2D, v13.4S, v3.4S
    ext v25.16B, v13.16B, v13.16B, #8
    smlal v24.2D, v14.2S, v3.2S
    smaddl x11, w10, w16, x12
    ldr x12, [x3, #112]
    smlal2 v24.2D, v14.4S, v2.4S
    smlal v24.2D, v15.2S, v2.2S
    smaddl x9, w10, w5, x4
    lsr x5, x15, #32
    lsr x4, x10, #32
    smaddl x8, w4, w16, x9
    smlal v29.2D, v31.2S, v5.2S
    ext v31.16B, v13.16B, v13.16B, #8
    smlal2 v29.2D, v31.4S, v4.4S
    ext v31.16B, v15.16B, v15.16B, #8
    lsr x6, x12, #32
    smaddl x11, w4, w6, x11
    smlal v29.2D, v25.2S, v4.2S
    ldr x4, [x3, #32]
    smlal2 v29.2D, v30.4S, v3.4S
    ext v30.16B, v14.16B, v14.16B, #8
    smlal v29.2D, v30.2S, v3.2S
    smaddl x9, w4, w12, x11
    lsr x11, x4, #32
    smaddl x10, w11, w5, x9
    smaddl x8, w4, w6, x8
    smaddl x4, w11, w12, x8
    ldr x11, [x3, #40]
    smaddl x10, w11, w15, x10
    smaddl x5, w11, w5, x4
    lsr x6, x11, #32
    lsr x11, x14, #32
    smaddl x8, w6, w15, x5
    smaddl x10, w6, w11, x10
    smlal2 v29.2D, v31.4S, v2.4S
    ldr x6, [x3, #48]
    ext v26.16B, v15.16B, v15.16B, #8
    smlal2 v24.2D, v15.4S, v1.4S
    ext v27.16B, v16.16B, v16.16B, #8
    smlal v24.2D, v16.2S, v1.2S
    smaddl x4, w6, w14, x10
    ext v21.16B, v16.16B, v16.16B, #8
    smlal2 v24.2D, v16.4S, v0.4S
    lsr x12, x6, #32
    smaddl x8, w6, w11, x8
    lsr x11, x13, #32
    smlal v29.2D, v26.2S, v2.2S
    ldr x6, [x3, #56]
    smaddl x5, w12, w11, x4
    ext v31.16B, v17.16B, v17.16B, #8
    smlal v24.2D, v17.2S, v0.2S
    smaddl x12, w12, w14, x8
    smlal2 v29.2D, v27.4S, v1.4S
    ext v27.16B, v17.16B, v17.16B, #8
    smlal v29.2D, v21.2S, v1.2S
    smaddl x12, w6, w11, x12
    ldr x11, [x3, #80]
    smlal2 v29.2D, v31.4S, v0.4S
    smaddl x10, w6, w13, x5
    lsr x5, x6, #32
    smlal v29.2D, v27.2S, v0.2S
    lsr x4, x11, #32
    smaddl x8, w5, w4, x10
    ldr x10, [x3, #64]
    smaddl x5, w5, w13, x12
    smaddl x6, w10, w11, x8
    lsr x12, x10, #32
    smaddl x4, w10, w4, x5
    umov x10, v24.d[0]
    smaddl x5, w12, w11, x4
    add x12, x10, x7, lsl         #1
    umov x7, v24.d[1]
    sub x8, x6, x10
    umov x10, v29.d[0]
    sub x4, x8, x7
    stp x12, x4, [x0, #-32]
    add x4, x10, x7, lsl       #1
    umov x7, v29.d[1]
    sub x10, x5, x10
    sub x11, x10, x7
    stp x4, x11, [x0, #-16]
    smull2 v29.2D, v9.4S, v8.4S
    ext v31.16B, v12.16B, v12.16B, #8
    ldr x9, [x3, #144]
    ldr x11, [x3, #0]
    ldr x6, [x3, #8]
    smull2 v24.2D, v19.4S, v8.4S
    smlal v29.2D, v10.2S, v8.2S
    lsr x8, x11, #32
    lsr x5, x9, #32
    lsr x12, x6, #32
    smlal2 v29.2D, v10.4S, v7.4S
    smull x4, w8, w5
    smlal v29.2D, v11.2S, v7.2S
    smull x10, w6, w5
    ldr x5, [x3, #128]
    smaddl x4, w6, w9, x4
    lsr x6, x17, #32
    smlal2 v29.2D, v11.4S, v6.4S
    smaddl x4, w12, w6, x4
    smlal v29.2D, v12.2S, v6.2S
    smlal2 v29.2D, v12.4S, v5.4S
    smaddl x10, w12, w9, x10
    ldr x12, [x3, #16]
    smlal v24.2D, v19.2S, v8.2S
    smlal2 v24.2D, v20.4S, v7.4S
    smlal v24.2D, v20.2S, v7.2S
    smaddl x10, w12, w6, x10
    lsr x6, x5, #32
    smlal2 v24.2D, v31.4S, v6.4S
    smaddl x4, w12, w17, x4
    lsr x12, x12, #32
    smaddl x4, w12, w6, x4
    smaddl x10, w12, w17, x10
    ldr x12, [x3, #24]
    smaddl x10, w12, w6, x10
    lsr x6, x16, #32
    smaddl x4, w12, w5, x4
    lsr x12, x12, #32
    smlal v29.2D, v13.2S, v5.2S
    ext v31.16B, v12.16B, v12.16B, #8
    smaddl x4, w12, w6, x4
    smlal2 v29.2D, v13.4S, v4.4S
    ext v26.16B, v13.16B, v13.16B, #8
    smlal v24.2D, v31.2S, v6.2S
    smaddl x10, w12, w5, x10
    ldr x12, [x3, #32]
    smlal2 v24.2D, v26.4S, v5.4S
    ext v25.16B, v13.16B, v13.16B, #8
    ldr x5, [x3, #112]
    ext v30.16B, v14.16B, v14.16B, #8
    smlal v29.2D, v14.2S, v4.2S
    smaddl x4, w12, w16, x4
    smlal v24.2D, v25.2S, v5.2S
    ext v22.16B, v14.16B, v14.16B, #8
    smlal2 v29.2D, v14.4S, v3.4S
    smaddl x10, w12, w6, x10
    lsr x12, x12, #32
    lsr x6, x5, #32
    smaddl x10, w12, w16, x10
    ext v21.16B, v15.16B, v15.16B, #8
    smlal v29.2D, v15.2S, v3.2S
    smaddl x4, w12, w6, x4
    ldr x12, [x3, #40]
    smlal2 v24.2D, v30.4S, v4.4S
    ext v23.16B, v15.16B, v15.16B, #8
    smlal v24.2D, v22.2S, v4.2S
    smlal2 v24.2D, v21.4S, v3.4S
    smaddl x4, w12, w5, x4
    smaddl x10, w12, w6, x10
    lsr x12, x12, #32
    lsr x6, x15, #32
    smaddl x10, w12, w5, x10
    smaddl x4, w12, w6, x4
    ext v28.16B, v16.16B, v16.16B, #8
    smlal2 v29.2D, v15.4S, v2.4S
    lsr x5, x13, #32
    ldr x12, [x3, #48]
    smlal v24.2D, v23.2S, v3.2S
    smlal2 v24.2D, v28.4S, v2.4S
    ext v28.16B, v16.16B, v16.16B, #8
    smlal v29.2D, v16.2S, v2.2S
    smlal v24.2D, v28.2S, v2.2S
    smaddl x10, w12, w6, x10
    lsr x6, x14, #32
    ext v28.16B, v17.16B, v17.16B, #8
    smaddl x4, w12, w15, x4
    smlal2 v29.2D, v16.4S, v1.4S
    lsr x12, x12, #32
    smlal2 v24.2D, v28.4S, v1.4S
    ext v28.16B, v17.16B, v17.16B, #8
    smaddl x10, w12, w15, x10
    smlal v29.2D, v17.2S, v1.2S
    smaddl x4, w12, w6, x4
    ldr x12, [x3, #56]
    smlal v24.2D, v28.2S, v1.2S
    smlal2 v29.2D, v17.4S, v0.4S
    smaddl x10, w12, w6, x10
    smaddl x4, w12, w14, x4
    lsr x12, x12, #32
    smaddl x4, w12, w5, x4
    smaddl x10, w12, w14, x10
    ldr x12, [x3, #64]
    smaddl x6, w12, w13, x4
    smaddl x4, w12, w5, x10
    lsr x10, x12, #32
    ldr x12, [x3, #80]
    smaddl x4, w10, w13, x4
    lsr x12, x12, #32
    smaddl x6, w10, w12, x6
    umov x12, v29.d[0]
    add x10, x12, x7, lsl         #1
    umov x7, v29.d[1]
    sub x12, x6, x12
    sub x12, x12, x7
    stp x10, x12, [x0, #0]
    umov x12, v24.d[0]
    add x10, x12, x7, lsl       #1
    umov x7, v24.d[1]
    sub x12, x4, x12
    sub x11, x12, x7
    stp x10, x11, [x0, #16]
    ldr x11, [x3, #8]
    smull2 v29.2D, v10.4S, v8.4S
    ldr x5, [x3, #144]
    ldr x6, [x3, #16]
    smull2 v24.2D, v20.4S, v8.4S
    lsr x8, x11, #32
    lsr x11, x5, #32
    ext v31.16B, v12.16B, v12.16B, #8
    smlal v29.2D, v11.2S, v8.2S
    smull x8, w8, w11
    smlal2 v29.2D, v11.4S, v7.4S
    smlal v29.2D, v12.2S, v7.2S
    smull x11, w6, w11
    smaddl x10, w6, w5, x8
    lsr x8, x6, #32
    lsr x6, x17, #32
    smlal2 v29.2D, v12.4S, v6.4S
    smaddl x4, w8, w6, x10
    smlal v29.2D, v13.2S, v6.2S
    smlal v24.2D, v20.2S, v8.2S
    smaddl x5, w8, w5, x11
    ldr x8, [x3, #24]
    smlal2 v24.2D, v31.4S, v7.4S
    ext v31.16B, v12.16B, v12.16B, #8
    smlal v24.2D, v31.2S, v7.2S
    ext v31.16B, v13.16B, v13.16B, #8
    smaddl x10, w8, w17, x4
    lsr x9, x8, #32
    ldr x4, [x3, #128]
    smaddl x12, w8, w6, x5
    ldr x6, [x3, #32]
    smlal2 v24.2D, v31.4S, v6.4S
    smaddl x12, w9, w17, x12
    ldr x11, [x3, #112]
    ext v27.16B, v14.16B, v14.16B, #8
    lsr x5, x4, #32
    smlal2 v29.2D, v13.4S, v5.4S
    smaddl x8, w9, w5, x10
    ext v30.16B, v14.16B, v14.16B, #8
    smlal v29.2D, v14.2S, v5.2S
    smaddl x9, w6, w4, x8
    ext v26.16B, v13.16B, v13.16B, #8
    smlal2 v29.2D, v14.4S, v4.4S
    smaddl x10, w6, w5, x12
    lsr x12, x6, #32
    smlal v29.2D, v15.2S, v4.2S
    lsr x6, x16, #32
    smlal v24.2D, v26.2S, v6.2S
    smaddl x5, w12, w6, x9
    ldr x9, [x3, #40]
    ext v25.16B, v15.16B, v15.16B, #8
    smaddl x8, w12, w4, x10
    smlal2 v24.2D, v27.4S, v5.4S
    smlal v24.2D, v30.2S, v5.2S
    smlal2 v24.2D, v25.4S, v4.4S
    ext v25.16B, v15.16B, v15.16B, #8
    smaddl x12, w9, w16, x5
    lsr x5, x15, #32
    smlal2 v29.2D, v15.4S, v3.4S
    smaddl x10, w9, w6, x8
    lsr x8, x9, #32
    lsr x9, x11, #32
    smaddl x4, w8, w9, x12
    smaddl x10, w8, w16, x10
    ldr x8, [x3, #48]
    ldr x6, [x3, #56]
    ext v23.16B, v17.16B, v17.16B, #8
    smaddl x10, w8, w9, x10
    smlal v29.2D, v16.2S, v3.2S
    ext v31.16B, v16.16B, v16.16B, #8
    smaddl x4, w8, w11, x4
    lsr x9, x8, #32
    smlal2 v29.2D, v16.4S, v2.4S
    smaddl x12, w9, w11, x10
    ext v28.16B, v16.16B, v16.16B, #8
    smlal v29.2D, v17.2S, v2.2S
    smlal2 v29.2D, v17.4S, v1.4S
    smaddl x8, w9, w5, x4
    smlal v24.2D, v25.2S, v4.2S
    ext v25.16B, v17.16B, v17.16B, #8
    smaddl x11, w6, w15, x8
    smaddl x8, w6, w5, x12
    lsr x6, x6, #32
    lsr x12, x14, #32
    smlal2 v24.2D, v31.4S, v3.4S
    smaddl x10, w6, w12, x11
    smlal v24.2D, v28.2S, v3.2S
    smaddl x8, w6, w15, x8
    ldr x6, [x3, #64]
    smlal2 v24.2D, v25.4S, v2.4S
    smlal v24.2D, v23.2S, v2.2S
    smaddl x11, w6, w14, x10
    lsr x9, x6, #32
    smaddl x10, w6, w12, x8
    lsr x6, x13, #32
    smaddl x4, w9, w6, x11
    umov x11, v29.d[0]
    smaddl x5, w9, w14, x10
    sub x8, x4, x11
    add x12, x11, x7, lsl         #1
    umov x7, v29.d[1]
    sub x11, x8, x7
    stp x12, x11, [x0, #32]
    umov x11, v24.d[0]
    add x8, x11, x7, lsl       #1
    umov x7, v24.d[1]
    sub x6, x5, x11
    sub x11, x6, x7
    stp x8, x11, [x0, #48]
    ldr x11, [x3, #16]
    smull2 v29.2D, v11.4S, v8.4S
    ldr x9, [x3, #144]
    ldr x4, [x3, #24]
    ext v24.16B, v12.16B, v12.16B, #8
    smull2 v24.2D, v24.4S, v8.4S
    ext v31.16B, v12.16B, v12.16B, #8
    lsr x11, x11, #32
    lsr x8, x9, #32
    smlal v29.2D, v12.2S, v8.2S
    smull x5, w11, w8
    lsr x11, x4, #32
    smlal2 v29.2D, v12.4S, v7.4S
    smlal v29.2D, v13.2S, v7.2S
    smull x6, w4, w8
    ldr x8, [x3, #32]
    smaddl x12, w4, w9, x5
    lsr x5, x17, #32
    smlal v24.2D, v31.2S, v8.2S
    ext v31.16B, v13.16B, v13.16B, #8
    smaddl x10, w11, w5, x12
    smlal2 v29.2D, v13.4S, v6.4S
    smaddl x4, w11, w9, x6
    smlal2 v24.2D, v31.4S, v7.4S
    ext v31.16B, v13.16B, v13.16B, #8
    ldr x11, [x3, #128]
    smaddl x10, w8, w17, x10
    lsr x9, x8, #32
    smaddl x5, w8, w5, x4
    smaddl x6, w9, w17, x5
    ext v23.16B, v15.16B, v15.16B, #8
    lsr x8, x11, #32
    smlal v29.2D, v14.2S, v6.2S
    ext v27.16B, v15.16B, v15.16B, #8
    smaddl x4, w9, w8, x10
    smlal2 v29.2D, v14.4S, v5.4S
    ldr x9, [x3, #40]
    smlal v29.2D, v15.2S, v5.2S
    ext v25.16B, v14.16B, v14.16B, #8
    smlal2 v29.2D, v15.4S, v4.4S
    smlal v24.2D, v31.2S, v7.2S
    ext v31.16B, v14.16B, v14.16B, #8
    smaddl x8, w9, w8, x6
    ldr x6, [x3, #48]
    smlal2 v24.2D, v31.4S, v6.4S
    smaddl x5, w9, w11, x4
    lsr x9, x9, #32
    lsr x4, x16, #32
    smlal v24.2D, v25.2S, v6.2S
    smaddl x10, w9, w4, x5
    smlal2 v24.2D, v27.4S, v5.4S
    smaddl x9, w9, w11, x8
    lsr x12, x6, #32
    smaddl x8, w6, w4, x9
    ldr x9, [x3, #112]
    smlal v24.2D, v23.2S, v5.2S
    smaddl x5, w6, w16, x10
    lsr x11, x9, #32
    smaddl x10, w12, w11, x5
    smaddl x5, w12, w16, x8
    lsr x12, x15, #32
    ldr x4, [x3, #56]
    ext v23.16B, v16.16B, v16.16B, #8
    ext v28.16B, v17.16B, v17.16B, #8
    smlal v29.2D, v16.2S, v4.2S
    ext v26.16B, v16.16B, v16.16B, #8
    smlal2 v24.2D, v23.4S, v4.4S
    smlal2 v29.2D, v16.4S, v3.4S
    ext v23.16B, v17.16B, v17.16B, #8
    smaddl x8, w4, w9, x10
    smlal v24.2D, v26.2S, v4.2S
    lsr x10, x4, #32
    smaddl x6, w4, w11, x5
    lsr x11, x14, #32
    smlal2 v24.2D, v23.4S, v3.4S
    smlal v29.2D, v17.2S, v3.2S
    smaddl x6, w10, w9, x6
    smlal v24.2D, v28.2S, v3.2S
    smaddl x5, w10, w12, x8
    ldr x10, [x3, #64]
    smlal2 v29.2D, v17.4S, v2.4S
    lsr x9, x10, #32
    smaddl x5, w10, w15, x5
    smaddl x4, w10, w12, x6
    umov x6, v29.d[0]
    smaddl x12, w9, w11, x5
    smaddl x5, w9, w15, x4
    add x10, x6, x7, lsl       #1
    umov x7, v29.d[1]
    sub x12, x12, x6
    umov x8, v24.d[0]
    sub x11, x12, x7
    stp x10, x11, [x0, #64]
    add x10, x8, x7, lsl       #1
    umov x7, v24.d[1]
    sub x12, x5, x8
    sub x11, x12, x7
    stp x10, x11, [x0, #80]
    ldr x11, [x3, #24]
    ext v27.16B, v14.16B, v14.16B, #8
    smull2 v29.2D, v12.4S, v8.4S
    ldr x5, [x3, #144]
    ldr x4, [x3, #32]
    ext v24.16B, v13.16B, v13.16B, #8
    smull2 v24.2D, v24.4S, v8.4S
    ext v31.16B, v13.16B, v13.16B, #8
    lsr x11, x11, #32
    lsr x6, x5, #32
    smlal v29.2D, v13.2S, v8.2S
    ldr x10, [x3, #40]
    smull x8, w11, w6
    smlal2 v29.2D, v13.4S, v7.4S
    lsr x11, x17, #32
    smlal v29.2D, v14.2S, v7.2S
    smull x9, w4, w6
    smaddl x12, w4, w5, x8
    lsr x8, x4, #32
    smlal v24.2D, v31.2S, v8.2S
    ext v31.16B, v14.16B, v14.16B, #8
    smaddl x4, w8, w11, x12
    smlal2 v24.2D, v27.4S, v7.4S
    smaddl x12, w10, w17, x4
    lsr x4, x10, #32
    smlal2 v29.2D, v14.4S, v6.4S
    smlal v24.2D, v31.2S, v7.2S
    ext v31.16B, v15.16B, v15.16B, #8
    smaddl x6, w8, w5, x9
    smaddl x6, w10, w11, x6
    ldr x10, [x3, #128]
    ext v25.16B, v16.16B, v16.16B, #8
    ext v30.16B, v15.16B, v15.16B, #8
    smlal2 v24.2D, v31.4S, v6.4S
    smaddl x5, w4, w17, x6
    ext v26.16B, v16.16B, v16.16B, #8
    smlal v24.2D, v30.2S, v6.2S
    smlal2 v24.2D, v26.4S, v5.4S
    lsr x8, x10, #32
    smlal v29.2D, v15.2S, v6.2S
    smlal2 v29.2D, v15.4S, v5.4S
    smaddl x12, w4, w8, x12
    ldr x4, [x3, #48]
    smlal v29.2D, v16.2S, v5.2S
    smaddl x6, w4, w10, x12
    lsr x12, x4, #32
    smaddl x5, w4, w8, x5
    lsr x8, x16, #32
    smaddl x11, w12, w10, x5
    ldr x10, [x3, #56]
    smaddl x9, w12, w8, x6
    ext v26.16B, v17.16B, v17.16B, #8
    lsr x12, x10, #32
    smaddl x8, w10, w8, x11
    smlal2 v29.2D, v16.4S, v4.4S
    smaddl x4, w10, w16, x9
    ldr x11, [x3, #64]
    smlal v24.2D, v25.2S, v5.2S
    ldr x10, [x3, #112]
    smlal2 v24.2D, v26.4S, v4.4S
    ext v26.16B, v17.16B, v17.16B, #8
    smaddl x5, w12, w16, x8
    smlal v29.2D, v17.2S, v4.2S
    smlal2 v29.2D, v17.4S, v3.4S
    smlal v24.2D, v26.2S, v4.2S
    lsr x8, x11, #32
    lsr x6, x10, #32
    smaddl x4, w12, w6, x4
    smaddl x9, w11, w10, x4
    smaddl x12, w11, w6, x5
    lsr x11, x15, #32
    smaddl x6, w8, w10, x12
    umov x12, v29.d[0]
    smaddl x4, w8, w11, x9
    add x9, x12, x7, lsl       #1
    umov x7, v29.d[1]
    sub x10, x4, x12
    umov x5, v24.d[0]
    sub x10, x10, x7
    add x4, x5, x7, lsl       #1
    stp x9, x10, [x0, #96]
    sub x12, x6, x5
    umov x7, v24.d[1]
    sub x11, x12, x7
    stp x4, x11, [x0, #112]
    ldr x11, [x3, #32]
    ext v26.16B, v15.16B, v15.16B, #8
    smull2 v29.2D, v13.4S, v8.4S
    ldr x8, [x3, #144]
    ldr x6, [x3, #40]
    ext v24.16B, v14.16B, v14.16B, #8
    smull2 v24.2D, v24.4S, v8.4S
    ext v31.16B, v14.16B, v14.16B, #8
    lsr x11, x11, #32
    lsr x9, x8, #32
    smlal v29.2D, v14.2S, v8.2S
    smull x5, w11, w9
    lsr x12, x6, #32
    smlal2 v29.2D, v14.4S, v7.4S
    smlal v29.2D, v15.2S, v7.2S
    smull x10, w6, w9
    smaddl x4, w6, w8, x5
    lsr x6, x17, #32
    smlal v24.2D, v31.2S, v8.2S
    smaddl x4, w12, w6, x4
    smlal2 v24.2D, v26.4S, v7.4S
    smaddl x10, w12, w8, x10
    ext v30.16B, v16.16B, v16.16B, #8
    ext v22.16B, v16.16B, v16.16B, #8
    ldr x9, [x3, #128]
    ldr x12, [x3, #48]
    smlal2 v29.2D, v15.4S, v6.4S
    lsr x5, x16, #32
    ext v25.16B, v15.16B, v15.16B, #8
    smlal v29.2D, v16.2S, v6.2S
    smlal v24.2D, v25.2S, v7.2S
    smaddl x4, w12, w17, x4
    smlal2 v24.2D, v30.4S, v6.4S
    smaddl x10, w12, w6, x10
    smlal v24.2D, v22.2S, v6.2S
    lsr x12, x12, #32
    smaddl x10, w12, w17, x10
    lsr x6, x9, #32
    smlal2 v29.2D, v16.4S, v5.4S
    smaddl x4, w12, w6, x4
    ldr x12, [x3, #56]
    smaddl x4, w12, w9, x4
    smaddl x10, w12, w6, x10
    lsr x12, x12, #32
    ext v23.16B, v17.16B, v17.16B, #8
    ext v21.16B, v17.16B, v17.16B, #8
    smaddl x10, w12, w9, x10
    smlal v29.2D, v17.2S, v5.2S
    smaddl x4, w12, w5, x4
    ldr x12, [x3, #64]
    smlal2 v24.2D, v21.4S, v5.4S
    smlal v24.2D, v23.2S, v5.2S
    smlal2 v29.2D, v17.4S, v4.4S
    smaddl x6, w12, w16, x4
    smaddl x4, w12, w5, x10
    lsr x10, x12, #32
    ldr x12, [x3, #112]
    smaddl x4, w10, w16, x4
    lsr x12, x12, #32
    smaddl x6, w10, w12, x6
    umov x12, v29.d[0]
    add x10, x12, x7, lsl       #1
    umov x7, v29.d[1]
    sub x12, x6, x12
    sub x12, x12, x7
    stp x10, x12, [x0, #128]
    umov x12, v24.d[0]
    add x10, x12, x7, lsl       #1
    umov x7, v24.d[1]
    sub x12, x4, x12
    sub x12, x12, x7
    stp x10, x12, [x0, #144]
    ldr x11, [x3, #40]
    smull2 v29.2D, v14.4S, v8.4S
    ldr x8, [x3, #144]
    ldr x4, [x3, #48]
    ext v24.16B, v15.16B, v15.16B, #8
    smull2 v24.2D, v24.4S, v8.4S
    ext v31.16B, v15.16B, v15.16B, #8
    lsr x9, x11, #32
    lsr x11, x8, #32
    smlal v29.2D, v15.2S, v8.2S
    smull x5, w9, w11
    lsr x6, x4, #32
    smlal2 v29.2D, v15.4S, v7.4S
    smaddl x9, w4, w8, x5
    smlal v24.2D, v31.2S, v8.2S
    smull x5, w4, w11
    lsr x11, x17, #32
    smaddl x10, w6, w8, x5
    ldr x8, [x3, #56]
    ext v30.16B, v17.16B, v17.16B, #8
    smlal v29.2D, v16.2S, v7.2S
    ext v25.16B, v16.16B, v16.16B, #8
    smaddl x9, w6, w11, x9
    smlal2 v29.2D, v16.4S, v6.4S
    smlal v29.2D, v17.2S, v6.2S
    ext v26.16B, v16.16B, v16.16B, #8
    smaddl x6, w8, w17, x9
    smlal2 v24.2D, v26.4S, v7.4S
    smaddl x12, w8, w11, x10
    ldr x11, [x3, #64]
    lsr x10, x8, #32
    ldr x8, [x3, #128]
    smlal v24.2D, v25.2S, v7.2S
    lsr x4, x8, #32
    smaddl x9, w10, w4, x6
    smaddl x6, w10, w17, x12
    ext v22.16B, v17.16B, v17.16B, #8
    smlal2 v29.2D, v17.4S, v5.4S
    smaddl x6, w11, w4, x6
    smlal2 v24.2D, v30.4S, v6.4S
    lsr x4, x11, #32
    smaddl x10, w11, w8, x9
    smlal v24.2D, v22.2S, v6.2S
    lsr x9, x16, #32
    smaddl x9, w4, w9, x10
    smaddl x8, w4, w8, x6
    umov x12, v29.d[0]
    add x5, x12, x7, lsl       #1
    umov x7, v29.d[1]
    sub x9, x9, x12
    umov x12, v24.d[0]
    sub x10, x9, x7
    stp x5, x10, [x0, #160]
    add x11, x12, x7, lsl         #1
    umov x7, v24.d[1]
    sub x8, x8, x12
    sub x8, x8, x7
    stp x11, x8, [x0, #176]
    ldr x11, [x3, #48]
    smull2 v29.2D, v15.4S, v8.4S
    ldr x9, [x3, #56]
    ext v24.16B, v16.16B, v16.16B, #8
    ext v31.16B, v16.16B, v16.16B, #8
    smull2 v24.2D, v24.4S, v8.4S
    lsr x8, x11, #32
    smlal v29.2D, v16.2S, v8.2S
    ldr x11, [x3, #144]
    smlal2 v29.2D, v16.4S, v7.4S
    lsr x6, x11, #32
    smull x5, w8, w6
    smull x6, w9, w6
    smaddl x12, w9, w11, x5
    lsr x5, x9, #32
    lsr x10, x17, #32
    ext v26.16B, v17.16B, v17.16B, #8
    ext v27.16B, v17.16B, v17.16B, #8
    smaddl x9, w5, w11, x6
    ldr x6, [x3, #64]
    smlal v24.2D, v31.2S, v8.2S
    smlal2 v24.2D, v27.4S, v7.4S
    smaddl x12, w5, w10, x12
    smlal v29.2D, v17.2S, v7.2S
    smlal2 v29.2D, v17.4S, v6.4S
    smaddl x5, w6, w10, x9
    smaddl x8, w6, w17, x12
    lsr x6, x6, #32
    ldr x11, [x3, #128]
    smlal v24.2D, v26.2S, v7.2S
    umov x4, v29.d[0]
    lsr x9, x11, #32
    smaddl x11, w6, w17, x5
    smaddl x12, w6, w9, x8
    add x5, x4, x7, lsl       #1
    umov x7, v29.d[1]
    sub x6, x12, x4
    sub x12, x6, x7
    umov x6, v24.d[0]
    stp x5, x12, [x0, #192]
    add x12, x6, x7, lsl         #1
    umov x7, v24.d[1]
    sub x8, x11, x6
    sub x11, x8, x7
    stp x12, x11, [x0, #208]
    ldr x11, [x3, #56]
    ext v31.16B, v17.16B, v17.16B, #8
    smull2 v29.2D, v16.4S, v8.4S
    ldr x9, [x3, #144]
    ldr x5, [x3, #64]
    lsr x8, x11, #32
    lsr x11, x9, #32
    smull x8, w8, w11
    smaddl x8, w5, w9, x8
    smlal v29.2D, v17.2S, v8.2S
    smull x6, w5, w11
    lsr x12, x5, #32
    ext v27.16B, v17.16B, v17.16B, #8
    smlal2 v29.2D, v17.4S, v7.4S
    lsr x4, x17, #32
    smull2 v24.2D, v31.4S, v8.4S
    smaddl x10, w12, w9, x6
    smaddl x4, w12, w4, x8
    umov x12, v29.d[0]
    smlal v24.2D, v27.2S, v8.2S
    add x8, x12, x7, lsl       #1
    umov x7, v29.d[1]
    sub x5, x4, x12
    sub x12, x5, x7
    stp x8, x12, [x0, #224]
    umov x8, v24.d[0]
    add x4, x8, x7, lsl       #1
    umov x7, v24.d[1]
    sub x12, x10, x8
    sub x12, x12, x7
    stp x4, x12, [x0, #240]
    ldr x11, [x3, #64]
    smull2 v29.2D, v17.4S, v8.4S
    lsr x8, x11, #32
    ldr x11, [x3, #144]
    lsr x11, x11, #32
    umov x6, v29.d[0]
    smull x8, w8, w11
    add x11, x6, x7, lsl         #1
    umov x7, v29.d[1]
    sub x5, x8, x6
    sub x5, x5, x7
    stp x11, x5, [x0, #256]
    lsl x7, x7, #1
    stp x7, xzr, [x0, #272]
    ret
.size .Lwide_leaf4096_wk_rawleaf, .-.Lwide_leaf4096_wk_rawleaf
.Lwide_leaf4096_wk_return:
    add sp, sp, #2048
    add sp, sp, #2, lsl #12
    ldp d14, d15, [sp, #48]
    ldp d12, d13, [sp, #32]
    ldp d10, d11, [sp, #16]
    ldp d8, d9, [sp], #64
    ldp x23, x30, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #48
    ret
.section .rodata
.p2align 4
.Lwide_leaf4096_wk_round_shifts:
.word -3, -4, -3, -4
.section .note.GNU-stack,"",%progbits
