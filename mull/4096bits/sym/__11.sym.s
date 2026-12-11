// @id: mull_4096bits__11
// @tags: karatsuba, coefficient-domain, neon, mixed-grid
// @parent: mull_4096bits__2
// @note: Keep the wider Karatsuba levels in radix-(29,28) coefficients and carry once.
// @wide-recipe: coefficient-karatsuba grid29-28 fuse-pack fold-carry hoist-frame shared-projection normalized-pair-carry pair-leaf-output resident-sums sum_1_1 sum_1_2 sum_1_3 sum_1_5 sum_1_7
// @wide-coeff-neon-pool: d8-d15
// @region-live-gprs: x3, x7, x13, x14, x15, x16, x17
// @region-live-vectors: v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20
// Raw leaf source SHA-256: b3491430662f8db8b2b04c12bda94d4803a6864d9573068879b501384532398a
.text
.p2align 6
.global mul4096
.type mul4096, %function
mul4096:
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
    bl .Lwk_pack
    add x0, x22, #576
    add x2, x22, #1872
    mov x1, x21
    bl .Lwk_pack
    add x1, x22, #0
    add x2, x22, #576
    add x0, x22, #2592
    bl .Lwk_rawleaf
    add x1, x22, #144
    add x2, x22, #720
    add x0, x22, #3168
    bl .Lwk_rawleaf
    add x1, x22, #1152
    add x2, x22, #1872
    add x0, x22, #3744
    bl .Lwk_rawleaf
    add x1, x22, #288
    add x2, x22, #864
    add x0, x22, #1, lsl #12
    add x0, x0, #224
    bl .Lwk_rawleaf
    add x1, x22, #432
    add x2, x22, #1008
    add x0, x22, #1, lsl #12
    add x0, x0, #800
    bl .Lwk_rawleaf
    add x1, x22, #1296
    add x2, x22, #2016
    add x0, x22, #1, lsl #12
    add x0, x0, #1376
    bl .Lwk_rawleaf
    add x1, x22, #1440
    add x2, x22, #2160
    add x0, x22, #1, lsl #12
    add x0, x0, #1952
    bl .Lwk_rawleaf
    add x1, x22, #1584
    add x2, x22, #2304
    add x0, x22, #1, lsl #12
    add x0, x0, #2528
    bl .Lwk_rawleaf
    add x1, x22, #1728
    add x2, x22, #2448
    add x0, x22, #1, lsl #12
    add x0, x0, #3104
    bl .Lwk_rawleaf
    add x0, x22, #1, lsl #12
    add x0, x0, #3680
    add x1, x22, #2592
    bl .Lwk_recombine
    mov x0, x19
    add x1, x22, #1, lsl #12
    add x1, x1, #3680
    bl .Lwk_carry
    b .Lwk_return
.size mul4096, .-mul4096

.Lwk_pack:
    adr x17, .Lwk_round_shifts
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
.Lwk_recombine:
    add x2, x1, #288
    mov x3, #18
.Lwk_projection_loop:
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
    b.ne .Lwk_projection_loop
    ret
.Lwk_carry:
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
.type .Lwk_rawleaf, %function
.Lwk_rawleaf:
    mov x3, x23
    add x0, x0, #288
slothy_zone10_begin:
    ldr q0, [x2, #0]
    ldr q1, [x2, #16]
    ldr q2, [x2, #32]
    ldr q3, [x2, #48]
    ldr q4, [x2, #64]
    ldr q5, [x2, #80]
    ldr q6, [x2, #96]
    ldr q7, [x2, #112]
    ldr q8, [x2, #128]
slothy_zone10_end:
slothy_zone12_begin:
    ldr q9, [x1, #0]
    addp v<sums>.4s, v9.4s, v0.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #0]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #80]
    ldr q10, [x1, #16]
    addp v<sums>.4s, v10.4s, v1.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #8]
    umov x13, v<sums>.d[1]
    ldr q11, [x1, #32]
    addp v<sums>.4s, v11.4s, v2.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #16]
    umov x14, v<sums>.d[1]
    ldr q12, [x1, #48]
    addp v<sums>.4s, v12.4s, v3.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #24]
    umov x15, v<sums>.d[1]
    ldr q13, [x1, #64]
    addp v<sums>.4s, v13.4s, v4.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #32]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #112]
    ldr q14, [x1, #80]
    addp v<sums>.4s, v14.4s, v5.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #40]
    umov x16, v<sums>.d[1]
    ldr q15, [x1, #96]
    addp v<sums>.4s, v15.4s, v6.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #48]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #128]
    ldr q16, [x1, #112]
    addp v<sums>.4s, v16.4s, v7.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #56]
    umov x17, v<sums>.d[1]
    ldr q17, [x1, #128]
    addp v<sums>.4s, v17.4s, v8.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #64]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #144]
    ext v18.16b, v9.16b, v9.16b, #8
    ext v19.16b, v10.16b, v10.16b, #8
    ext v20.16b, v11.16b, v11.16b, #8
    mov x7, #0
slothy_zone12_end:
slothy_zone13_begin:
    ldr x<sum_0_0>, [x3, #0]
    smull v<diag0>.2d, v9.2s, v0.2s
    ldr x<sum_1_0>, [x3, #80]
    smull x<scalar0>, w<sum_0_0>, w<sum_1_0>
    smull2 v<diag1>.2d, v18.4s, v0.4s
    lsr x<odd_sum_1_1>, x<sum_1_0>, #32
    smull x<scalar1>, w<sum_0_0>, w<odd_sum_1_1>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal v<diag1>.2d, v18.2s, v0.2s
    smaddl x<scalar1>, w<odd_sum_0_1>, w<sum_1_0>, x<scalar1>
    umov x<low>, v<diag0>.d[0]
    add x<even>, x<low>, x7, lsl #1
    umov x7, v<diag0>.d[1]
    sub x<odd>, x<scalar0>, x<low>
    sub x<odd>, x<odd>, x7
    stp x<even>, x<odd>, [x0, #-288]
    umov x<low>, v<diag1>.d[0]
    add x<even>, x<low>, x7, lsl #1
    umov x7, v<diag1>.d[1]
    sub x<odd>, x<scalar1>, x<low>
    sub x<odd>, x<odd>, x7
    stp x<even>, x<odd>, [x0, #-272]
slothy_zone13_end:
slothy_zone14_begin:
    ldr x<sum_0_0>, [x3, #0]
    smull v<diag2>.2d, v9.2s, v1.2s
    smull x<scalar2>, w<sum_0_0>, w13
    smull2 v<diag3>.2d, v18.4s, v1.4s
    lsr x<odd_sum_1_3>, x13, #32
    smull x<scalar3>, w<sum_0_0>, w<odd_sum_1_3>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag2>.2d, v9.4s, v0.4s
    ldr x<sum_1_0>, [x3, #80]
    lsr x<odd_sum_1_1>, x<sum_1_0>, #32
    smaddl x<scalar2>, w<odd_sum_0_1>, w<odd_sum_1_1>, x<scalar2>
    smlal v<diag3>.2d, v18.2s, v1.2s
    smaddl x<scalar3>, w<odd_sum_0_1>, w13, x<scalar3>
    ldr x<sum_0_1>, [x3, #8]
    smlal v<diag2>.2d, v10.2s, v0.2s
    smaddl x<scalar2>, w<sum_0_1>, w<sum_1_0>, x<scalar2>
    smlal2 v<diag3>.2d, v19.4s, v0.4s
    smaddl x<scalar3>, w<sum_0_1>, w<odd_sum_1_1>, x<scalar3>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal v<diag3>.2d, v19.2s, v0.2s
    smaddl x<scalar3>, w<odd_sum_0_3>, w<sum_1_0>, x<scalar3>
    umov x<low>, v<diag2>.d[0]
    add x<even>, x<low>, x7, lsl #1
    umov x7, v<diag2>.d[1]
    sub x<odd>, x<scalar2>, x<low>
    sub x<odd>, x<odd>, x7
    stp x<even>, x<odd>, [x0, #-256]
    umov x<low>, v<diag3>.d[0]
    add x<even>, x<low>, x7, lsl #1
    umov x7, v<diag3>.d[1]
    sub x<odd>, x<scalar3>, x<low>
    sub x<odd>, x<odd>, x7
    stp x<even>, x<odd>, [x0, #-240]
slothy_zone14_end:
slothy_zone15_begin:
    ldr x<sum_0_0>, [x3, #0]
    smull v<diag4>.2d, v9.2s, v2.2s
    smull x<scalar4>, w<sum_0_0>, w14
    smull2 v<diag5>.2d, v18.4s, v2.4s
    lsr x<odd_sum_1_5>, x14, #32
    smull x<scalar5>, w<sum_0_0>, w<odd_sum_1_5>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag4>.2d, v9.4s, v1.4s
    lsr x<odd_sum_1_3>, x13, #32
    smaddl x<scalar4>, w<odd_sum_0_1>, w<odd_sum_1_3>, x<scalar4>
    smlal v<diag5>.2d, v18.2s, v2.2s
    smaddl x<scalar5>, w<odd_sum_0_1>, w14, x<scalar5>
    ldr x<sum_0_1>, [x3, #8]
    smlal v<diag4>.2d, v10.2s, v1.2s
    smaddl x<scalar4>, w<sum_0_1>, w13, x<scalar4>
    smlal2 v<diag5>.2d, v19.4s, v1.4s
    smaddl x<scalar5>, w<sum_0_1>, w<odd_sum_1_3>, x<scalar5>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag4>.2d, v10.4s, v0.4s
    ldr x<sum_1_0>, [x3, #80]
    lsr x<odd_sum_1_1>, x<sum_1_0>, #32
    smaddl x<scalar4>, w<odd_sum_0_3>, w<odd_sum_1_1>, x<scalar4>
    smlal v<diag5>.2d, v19.2s, v1.2s
    smaddl x<scalar5>, w<odd_sum_0_3>, w13, x<scalar5>
    ldr x<sum_0_2>, [x3, #16]
    smlal v<diag4>.2d, v11.2s, v0.2s
    smaddl x<scalar4>, w<sum_0_2>, w<sum_1_0>, x<scalar4>
    smlal2 v<diag5>.2d, v20.4s, v0.4s
    smaddl x<scalar5>, w<sum_0_2>, w<odd_sum_1_1>, x<scalar5>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal v<diag5>.2d, v20.2s, v0.2s
    smaddl x<scalar5>, w<odd_sum_0_5>, w<sum_1_0>, x<scalar5>
    umov x<low>, v<diag4>.d[0]
    add x<even>, x<low>, x7, lsl #1
    umov x7, v<diag4>.d[1]
    sub x<odd>, x<scalar4>, x<low>
    sub x<odd>, x<odd>, x7
    stp x<even>, x<odd>, [x0, #-224]
    umov x<low>, v<diag5>.d[0]
    add x<even>, x<low>, x7, lsl #1
    umov x7, v<diag5>.d[1]
    sub x<odd>, x<scalar5>, x<low>
    sub x<odd>, x<odd>, x7
    stp x<even>, x<odd>, [x0, #-208]
slothy_zone15_end:
slothy_zone16_begin:
    ldr x<sum_0_0>, [x3, #0]
    smull v<diag6>.2d, v9.2s, v3.2s
    smull x<scalar6>, w<sum_0_0>, w15
    smull2 v<diag7>.2d, v18.4s, v3.4s
    lsr x<odd_sum_1_7>, x15, #32
    smull x<scalar7>, w<sum_0_0>, w<odd_sum_1_7>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag6>.2d, v9.4s, v2.4s
    lsr x<odd_sum_1_5>, x14, #32
    smaddl x<scalar6>, w<odd_sum_0_1>, w<odd_sum_1_5>, x<scalar6>
    smlal v<diag7>.2d, v18.2s, v3.2s
    smaddl x<scalar7>, w<odd_sum_0_1>, w15, x<scalar7>
    ldr x<sum_0_1>, [x3, #8]
    smlal v<diag6>.2d, v10.2s, v2.2s
    smaddl x<scalar6>, w<sum_0_1>, w14, x<scalar6>
    smlal2 v<diag7>.2d, v19.4s, v2.4s
    smaddl x<scalar7>, w<sum_0_1>, w<odd_sum_1_5>, x<scalar7>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag6>.2d, v10.4s, v1.4s
    lsr x<odd_sum_1_3>, x13, #32
    smaddl x<scalar6>, w<odd_sum_0_3>, w<odd_sum_1_3>, x<scalar6>
    smlal v<diag7>.2d, v19.2s, v2.2s
    smaddl x<scalar7>, w<odd_sum_0_3>, w14, x<scalar7>
    ldr x<sum_0_2>, [x3, #16]
    smlal v<diag6>.2d, v11.2s, v1.2s
    smaddl x<scalar6>, w<sum_0_2>, w13, x<scalar6>
    smlal2 v<diag7>.2d, v20.4s, v1.4s
    smaddl x<scalar7>, w<sum_0_2>, w<odd_sum_1_3>, x<scalar7>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag6>.2d, v11.4s, v0.4s
    ldr x<sum_1_0>, [x3, #80]
    lsr x<odd_sum_1_1>, x<sum_1_0>, #32
    smaddl x<scalar6>, w<odd_sum_0_5>, w<odd_sum_1_1>, x<scalar6>
    smlal v<diag7>.2d, v20.2s, v1.2s
    smaddl x<scalar7>, w<odd_sum_0_5>, w13, x<scalar7>
    ldr x<sum_0_3>, [x3, #24]
    ext v<rotated>.16b, v12.16b, v12.16b, #8
    smlal v<diag6>.2d, v12.2s, v0.2s
    smaddl x<scalar6>, w<sum_0_3>, w<sum_1_0>, x<scalar6>
    smlal2 v<diag7>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar7>, w<sum_0_3>, w<odd_sum_1_1>, x<scalar7>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    ext v<rotated>.16b, v12.16b, v12.16b, #8
    smlal v<diag7>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar7>, w<odd_sum_0_7>, w<sum_1_0>, x<scalar7>
    umov x<low>, v<diag6>.d[0]
    add x<even>, x<low>, x7, lsl #1
    umov x7, v<diag6>.d[1]
    sub x<odd>, x<scalar6>, x<low>
    sub x<odd>, x<odd>, x7
    stp x<even>, x<odd>, [x0, #-192]
    umov x<low>, v<diag7>.d[0]
    add x<even>, x<low>, x7, lsl #1
    umov x7, v<diag7>.d[1]
    sub x<odd>, x<scalar7>, x<low>
    sub x<odd>, x<odd>, x7
    stp x<even>, x<odd>, [x0, #-176]
slothy_zone16_end:
slothy_zone17_begin:
    ldr x<sum_0_0>, [x3, #0]
    smull v<diag8>.2d, v9.2s, v4.2s
    ldr x<sum_1_4>, [x3, #112]
    smull x<scalar8>, w<sum_0_0>, w<sum_1_4>
    smull2 v<diag9>.2d, v18.4s, v4.4s
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smull x<scalar9>, w<sum_0_0>, w<odd_sum_1_9>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag8>.2d, v9.4s, v3.4s
    lsr x<odd_sum_1_7>, x15, #32
    smaddl x<scalar8>, w<odd_sum_0_1>, w<odd_sum_1_7>, x<scalar8>
    smlal v<diag9>.2d, v18.2s, v4.2s
    smaddl x<scalar9>, w<odd_sum_0_1>, w<sum_1_4>, x<scalar9>
    ldr x<sum_0_1>, [x3, #8]
    smlal v<diag8>.2d, v10.2s, v3.2s
    smaddl x<scalar8>, w<sum_0_1>, w15, x<scalar8>
    smlal2 v<diag9>.2d, v19.4s, v3.4s
    smaddl x<scalar9>, w<sum_0_1>, w<odd_sum_1_7>, x<scalar9>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag8>.2d, v10.4s, v2.4s
    lsr x<odd_sum_1_5>, x14, #32
    smaddl x<scalar8>, w<odd_sum_0_3>, w<odd_sum_1_5>, x<scalar8>
    smlal v<diag9>.2d, v19.2s, v3.2s
    smaddl x<scalar9>, w<odd_sum_0_3>, w15, x<scalar9>
    ldr x<sum_0_2>, [x3, #16]
    smlal v<diag8>.2d, v11.2s, v2.2s
    smaddl x<scalar8>, w<sum_0_2>, w14, x<scalar8>
    smlal2 v<diag9>.2d, v20.4s, v2.4s
    smaddl x<scalar9>, w<sum_0_2>, w<odd_sum_1_5>, x<scalar9>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag8>.2d, v11.4s, v1.4s
    lsr x<odd_sum_1_3>, x13, #32
    smaddl x<scalar8>, w<odd_sum_0_5>, w<odd_sum_1_3>, x<scalar8>
    smlal v<diag9>.2d, v20.2s, v2.2s
    smaddl x<scalar9>, w<odd_sum_0_5>, w14, x<scalar9>
    ldr x<sum_0_3>, [x3, #24]
    ext v<rotated>.16b, v12.16b, v12.16b, #8
    smlal v<diag8>.2d, v12.2s, v1.2s
    smaddl x<scalar8>, w<sum_0_3>, w13, x<scalar8>
    smlal2 v<diag9>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar9>, w<sum_0_3>, w<odd_sum_1_3>, x<scalar9>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    ext v<rotated>.16b, v12.16b, v12.16b, #8
    smlal2 v<diag8>.2d, v12.4s, v0.4s
    ldr x<sum_1_0>, [x3, #80]
    lsr x<odd_sum_1_1>, x<sum_1_0>, #32
    smaddl x<scalar8>, w<odd_sum_0_7>, w<odd_sum_1_1>, x<scalar8>
    smlal v<diag9>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar9>, w<odd_sum_0_7>, w13, x<scalar9>
    ldr x<sum_0_4>, [x3, #32]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag8>.2d, v13.2s, v0.2s
    smaddl x<scalar8>, w<sum_0_4>, w<sum_1_0>, x<scalar8>
    smlal2 v<diag9>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar9>, w<sum_0_4>, w<odd_sum_1_1>, x<scalar9>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag9>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar9>, w<odd_sum_0_9>, w<sum_1_0>, x<scalar9>
    umov x<low>, v<diag8>.d[0]
    add x<even>, x<low>, x7, lsl #1
    umov x7, v<diag8>.d[1]
    sub x<odd>, x<scalar8>, x<low>
    sub x<odd>, x<odd>, x7
    stp x<even>, x<odd>, [x0, #-160]
    umov x<low>, v<diag9>.d[0]
    add x<even>, x<low>, x7, lsl #1
    umov x7, v<diag9>.d[1]
    sub x<odd>, x<scalar9>, x<low>
    sub x<odd>, x<odd>, x7
    stp x<even>, x<odd>, [x0, #-144]
slothy_zone17_end:
slothy_zone18_begin:
    ldr x<sum_0_0>, [x3, #0]
    smull v<diag10>.2d, v9.2s, v5.2s
    smull x<scalar10>, w<sum_0_0>, w16
    smull2 v<diag11>.2d, v18.4s, v5.4s
    lsr x<odd_sum_1_11>, x16, #32
    smull x<scalar11>, w<sum_0_0>, w<odd_sum_1_11>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag10>.2d, v9.4s, v4.4s
    ldr x<sum_1_4>, [x3, #112]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar10>, w<odd_sum_0_1>, w<odd_sum_1_9>, x<scalar10>
    smlal v<diag11>.2d, v18.2s, v5.2s
    smaddl x<scalar11>, w<odd_sum_0_1>, w16, x<scalar11>
    ldr x<sum_0_1>, [x3, #8]
    smlal v<diag10>.2d, v10.2s, v4.2s
    smaddl x<scalar10>, w<sum_0_1>, w<sum_1_4>, x<scalar10>
    smlal2 v<diag11>.2d, v19.4s, v4.4s
    smaddl x<scalar11>, w<sum_0_1>, w<odd_sum_1_9>, x<scalar11>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag10>.2d, v10.4s, v3.4s
    lsr x<odd_sum_1_7>, x15, #32
    smaddl x<scalar10>, w<odd_sum_0_3>, w<odd_sum_1_7>, x<scalar10>
    smlal v<diag11>.2d, v19.2s, v4.2s
    smaddl x<scalar11>, w<odd_sum_0_3>, w<sum_1_4>, x<scalar11>
    ldr x<sum_0_2>, [x3, #16]
    smlal v<diag10>.2d, v11.2s, v3.2s
    smaddl x<scalar10>, w<sum_0_2>, w15, x<scalar10>
    smlal2 v<diag11>.2d, v20.4s, v3.4s
    smaddl x<scalar11>, w<sum_0_2>, w<odd_sum_1_7>, x<scalar11>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag10>.2d, v11.4s, v2.4s
    lsr x<odd_sum_1_5>, x14, #32
    smaddl x<scalar10>, w<odd_sum_0_5>, w<odd_sum_1_5>, x<scalar10>
    smlal v<diag11>.2d, v20.2s, v3.2s
    smaddl x<scalar11>, w<odd_sum_0_5>, w15, x<scalar11>
    ldr x<sum_0_3>, [x3, #24]
    ext v<rotated>.16b, v12.16b, v12.16b, #8
    smlal v<diag10>.2d, v12.2s, v2.2s
    smaddl x<scalar10>, w<sum_0_3>, w14, x<scalar10>
    smlal2 v<diag11>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar11>, w<sum_0_3>, w<odd_sum_1_5>, x<scalar11>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    ext v<rotated>.16b, v12.16b, v12.16b, #8
    smlal2 v<diag10>.2d, v12.4s, v1.4s
    lsr x<odd_sum_1_3>, x13, #32
    smaddl x<scalar10>, w<odd_sum_0_7>, w<odd_sum_1_3>, x<scalar10>
    smlal v<diag11>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar11>, w<odd_sum_0_7>, w14, x<scalar11>
    ldr x<sum_0_4>, [x3, #32]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag10>.2d, v13.2s, v1.2s
    smaddl x<scalar10>, w<sum_0_4>, w13, x<scalar10>
    smlal2 v<diag11>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar11>, w<sum_0_4>, w<odd_sum_1_3>, x<scalar11>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag10>.2d, v13.4s, v0.4s
    ldr x<sum_1_0>, [x3, #80]
    lsr x<odd_sum_1_1>, x<sum_1_0>, #32
    smaddl x<scalar10>, w<odd_sum_0_9>, w<odd_sum_1_1>, x<scalar10>
    smlal v<diag11>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar11>, w<odd_sum_0_9>, w13, x<scalar11>
    ldr x<sum_0_5>, [x3, #40]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag10>.2d, v14.2s, v0.2s
    smaddl x<scalar10>, w<sum_0_5>, w<sum_1_0>, x<scalar10>
    smlal2 v<diag11>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar11>, w<sum_0_5>, w<odd_sum_1_1>, x<scalar11>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag11>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar11>, w<odd_sum_0_11>, w<sum_1_0>, x<scalar11>
    umov x<low>, v<diag10>.d[0]
    add x<even>, x<low>, x7, lsl #1
    umov x7, v<diag10>.d[1]
    sub x<odd>, x<scalar10>, x<low>
    sub x<odd>, x<odd>, x7
    stp x<even>, x<odd>, [x0, #-128]
    umov x<low>, v<diag11>.d[0]
    add x<even>, x<low>, x7, lsl #1
    umov x7, v<diag11>.d[1]
    sub x<odd>, x<scalar11>, x<low>
    sub x<odd>, x<odd>, x7
    stp x<even>, x<odd>, [x0, #-112]
slothy_zone18_end:
slothy_zone19_begin:
    ldr x<sum_0_0>, [x3, #0]
    smull v<diag12>.2d, v9.2s, v6.2s
    ldr x<sum_1_6>, [x3, #128]
    smull x<scalar12>, w<sum_0_0>, w<sum_1_6>
    smull2 v<diag13>.2d, v18.4s, v6.4s
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smull x<scalar13>, w<sum_0_0>, w<odd_sum_1_13>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag12>.2d, v9.4s, v5.4s
    lsr x<odd_sum_1_11>, x16, #32
    smaddl x<scalar12>, w<odd_sum_0_1>, w<odd_sum_1_11>, x<scalar12>
    smlal v<diag13>.2d, v18.2s, v6.2s
    smaddl x<scalar13>, w<odd_sum_0_1>, w<sum_1_6>, x<scalar13>
    ldr x<sum_0_1>, [x3, #8]
    smlal v<diag12>.2d, v10.2s, v5.2s
    smaddl x<scalar12>, w<sum_0_1>, w16, x<scalar12>
    smlal2 v<diag13>.2d, v19.4s, v5.4s
    smaddl x<scalar13>, w<sum_0_1>, w<odd_sum_1_11>, x<scalar13>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag12>.2d, v10.4s, v4.4s
    ldr x<sum_1_4>, [x3, #112]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar12>, w<odd_sum_0_3>, w<odd_sum_1_9>, x<scalar12>
    smlal v<diag13>.2d, v19.2s, v5.2s
    smaddl x<scalar13>, w<odd_sum_0_3>, w16, x<scalar13>
    ldr x<sum_0_2>, [x3, #16]
    smlal v<diag12>.2d, v11.2s, v4.2s
    smaddl x<scalar12>, w<sum_0_2>, w<sum_1_4>, x<scalar12>
    smlal2 v<diag13>.2d, v20.4s, v4.4s
    smaddl x<scalar13>, w<sum_0_2>, w<odd_sum_1_9>, x<scalar13>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag12>.2d, v11.4s, v3.4s
    lsr x<odd_sum_1_7>, x15, #32
    smaddl x<scalar12>, w<odd_sum_0_5>, w<odd_sum_1_7>, x<scalar12>
    smlal v<diag13>.2d, v20.2s, v4.2s
    smaddl x<scalar13>, w<odd_sum_0_5>, w<sum_1_4>, x<scalar13>
    ldr x<sum_0_3>, [x3, #24]
    ext v<rotated>.16b, v12.16b, v12.16b, #8
    smlal v<diag12>.2d, v12.2s, v3.2s
    smaddl x<scalar12>, w<sum_0_3>, w15, x<scalar12>
    smlal2 v<diag13>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar13>, w<sum_0_3>, w<odd_sum_1_7>, x<scalar13>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    ext v<rotated>.16b, v12.16b, v12.16b, #8
    smlal2 v<diag12>.2d, v12.4s, v2.4s
    lsr x<odd_sum_1_5>, x14, #32
    smaddl x<scalar12>, w<odd_sum_0_7>, w<odd_sum_1_5>, x<scalar12>
    smlal v<diag13>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar13>, w<odd_sum_0_7>, w15, x<scalar13>
    ldr x<sum_0_4>, [x3, #32]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag12>.2d, v13.2s, v2.2s
    smaddl x<scalar12>, w<sum_0_4>, w14, x<scalar12>
    smlal2 v<diag13>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar13>, w<sum_0_4>, w<odd_sum_1_5>, x<scalar13>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag12>.2d, v13.4s, v1.4s
    lsr x<odd_sum_1_3>, x13, #32
    smaddl x<scalar12>, w<odd_sum_0_9>, w<odd_sum_1_3>, x<scalar12>
    smlal v<diag13>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar13>, w<odd_sum_0_9>, w14, x<scalar13>
    ldr x<sum_0_5>, [x3, #40]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag12>.2d, v14.2s, v1.2s
    smaddl x<scalar12>, w<sum_0_5>, w13, x<scalar12>
    smlal2 v<diag13>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar13>, w<sum_0_5>, w<odd_sum_1_3>, x<scalar13>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag12>.2d, v14.4s, v0.4s
    ldr x<sum_1_0>, [x3, #80]
    lsr x<odd_sum_1_1>, x<sum_1_0>, #32
    smaddl x<scalar12>, w<odd_sum_0_11>, w<odd_sum_1_1>, x<scalar12>
    smlal v<diag13>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar13>, w<odd_sum_0_11>, w13, x<scalar13>
    ldr x<sum_0_6>, [x3, #48]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag12>.2d, v15.2s, v0.2s
    smaddl x<scalar12>, w<sum_0_6>, w<sum_1_0>, x<scalar12>
    smlal2 v<diag13>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar13>, w<sum_0_6>, w<odd_sum_1_1>, x<scalar13>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag13>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar13>, w<odd_sum_0_13>, w<sum_1_0>, x<scalar13>
    umov x<low>, v<diag12>.d[0]
    add x<even>, x<low>, x7, lsl #1
    umov x7, v<diag12>.d[1]
    sub x<odd>, x<scalar12>, x<low>
    sub x<odd>, x<odd>, x7
    stp x<even>, x<odd>, [x0, #-96]
    umov x<low>, v<diag13>.d[0]
    add x<even>, x<low>, x7, lsl #1
    umov x7, v<diag13>.d[1]
    sub x<odd>, x<scalar13>, x<low>
    sub x<odd>, x<odd>, x7
    stp x<even>, x<odd>, [x0, #-80]
slothy_zone19_end:
slothy_zone20_begin:
    ldr x<sum_0_0>, [x3, #0]
    smull v<diag14>.2d, v9.2s, v7.2s
    smull x<scalar14>, w<sum_0_0>, w17
    smull2 v<diag15>.2d, v18.4s, v7.4s
    lsr x<odd_sum_1_15>, x17, #32
    smull x<scalar15>, w<sum_0_0>, w<odd_sum_1_15>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag14>.2d, v9.4s, v6.4s
    ldr x<sum_1_6>, [x3, #128]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar14>, w<odd_sum_0_1>, w<odd_sum_1_13>, x<scalar14>
    smlal v<diag15>.2d, v18.2s, v7.2s
    smaddl x<scalar15>, w<odd_sum_0_1>, w17, x<scalar15>
    ldr x<sum_0_1>, [x3, #8]
    smlal v<diag14>.2d, v10.2s, v6.2s
    smaddl x<scalar14>, w<sum_0_1>, w<sum_1_6>, x<scalar14>
    smlal2 v<diag15>.2d, v19.4s, v6.4s
    smaddl x<scalar15>, w<sum_0_1>, w<odd_sum_1_13>, x<scalar15>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag14>.2d, v10.4s, v5.4s
    lsr x<odd_sum_1_11>, x16, #32
    smaddl x<scalar14>, w<odd_sum_0_3>, w<odd_sum_1_11>, x<scalar14>
    smlal v<diag15>.2d, v19.2s, v6.2s
    smaddl x<scalar15>, w<odd_sum_0_3>, w<sum_1_6>, x<scalar15>
    ldr x<sum_0_2>, [x3, #16]
    smlal v<diag14>.2d, v11.2s, v5.2s
    smaddl x<scalar14>, w<sum_0_2>, w16, x<scalar14>
    smlal2 v<diag15>.2d, v20.4s, v5.4s
    smaddl x<scalar15>, w<sum_0_2>, w<odd_sum_1_11>, x<scalar15>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag14>.2d, v11.4s, v4.4s
    ldr x<sum_1_4>, [x3, #112]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar14>, w<odd_sum_0_5>, w<odd_sum_1_9>, x<scalar14>
    smlal v<diag15>.2d, v20.2s, v5.2s
    smaddl x<scalar15>, w<odd_sum_0_5>, w16, x<scalar15>
    ldr x<sum_0_3>, [x3, #24]
    ext v<rotated>.16b, v12.16b, v12.16b, #8
    smlal v<diag14>.2d, v12.2s, v4.2s
    smaddl x<scalar14>, w<sum_0_3>, w<sum_1_4>, x<scalar14>
    smlal2 v<diag15>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar15>, w<sum_0_3>, w<odd_sum_1_9>, x<scalar15>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    ext v<rotated>.16b, v12.16b, v12.16b, #8
    smlal2 v<diag14>.2d, v12.4s, v3.4s
    lsr x<odd_sum_1_7>, x15, #32
    smaddl x<scalar14>, w<odd_sum_0_7>, w<odd_sum_1_7>, x<scalar14>
    smlal v<diag15>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar15>, w<odd_sum_0_7>, w<sum_1_4>, x<scalar15>
    ldr x<sum_0_4>, [x3, #32]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag14>.2d, v13.2s, v3.2s
    smaddl x<scalar14>, w<sum_0_4>, w15, x<scalar14>
    smlal2 v<diag15>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar15>, w<sum_0_4>, w<odd_sum_1_7>, x<scalar15>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag14>.2d, v13.4s, v2.4s
    lsr x<odd_sum_1_5>, x14, #32
    smaddl x<scalar14>, w<odd_sum_0_9>, w<odd_sum_1_5>, x<scalar14>
    smlal v<diag15>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar15>, w<odd_sum_0_9>, w15, x<scalar15>
    ldr x<sum_0_5>, [x3, #40]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag14>.2d, v14.2s, v2.2s
    smaddl x<scalar14>, w<sum_0_5>, w14, x<scalar14>
    smlal2 v<diag15>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar15>, w<sum_0_5>, w<odd_sum_1_5>, x<scalar15>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag14>.2d, v14.4s, v1.4s
    lsr x<odd_sum_1_3>, x13, #32
    smaddl x<scalar14>, w<odd_sum_0_11>, w<odd_sum_1_3>, x<scalar14>
    smlal v<diag15>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar15>, w<odd_sum_0_11>, w14, x<scalar15>
    ldr x<sum_0_6>, [x3, #48]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag14>.2d, v15.2s, v1.2s
    smaddl x<scalar14>, w<sum_0_6>, w13, x<scalar14>
    smlal2 v<diag15>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar15>, w<sum_0_6>, w<odd_sum_1_3>, x<scalar15>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag14>.2d, v15.4s, v0.4s
    ldr x<sum_1_0>, [x3, #80]
    lsr x<odd_sum_1_1>, x<sum_1_0>, #32
    smaddl x<scalar14>, w<odd_sum_0_13>, w<odd_sum_1_1>, x<scalar14>
    smlal v<diag15>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar15>, w<odd_sum_0_13>, w13, x<scalar15>
    ldr x<sum_0_7>, [x3, #56]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag14>.2d, v16.2s, v0.2s
    smaddl x<scalar14>, w<sum_0_7>, w<sum_1_0>, x<scalar14>
    smlal2 v<diag15>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar15>, w<sum_0_7>, w<odd_sum_1_1>, x<scalar15>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag15>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar15>, w<odd_sum_0_15>, w<sum_1_0>, x<scalar15>
    umov x<low>, v<diag14>.d[0]
    add x<even>, x<low>, x7, lsl #1
    umov x7, v<diag14>.d[1]
    sub x<odd>, x<scalar14>, x<low>
    sub x<odd>, x<odd>, x7
    stp x<even>, x<odd>, [x0, #-64]
    umov x<low>, v<diag15>.d[0]
    add x<even>, x<low>, x7, lsl #1
    umov x7, v<diag15>.d[1]
    sub x<odd>, x<scalar15>, x<low>
    sub x<odd>, x<odd>, x7
    stp x<even>, x<odd>, [x0, #-48]
slothy_zone20_end:
slothy_zone21_begin:
    ldr x<sum_0_0>, [x3, #0]
    smull v<diag16>.2d, v9.2s, v8.2s
    ldr x<sum_1_8>, [x3, #144]
    smull x<scalar16>, w<sum_0_0>, w<sum_1_8>
    smull2 v<diag17>.2d, v18.4s, v8.4s
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smull x<scalar17>, w<sum_0_0>, w<odd_sum_1_17>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag16>.2d, v9.4s, v7.4s
    lsr x<odd_sum_1_15>, x17, #32
    smaddl x<scalar16>, w<odd_sum_0_1>, w<odd_sum_1_15>, x<scalar16>
    smlal v<diag17>.2d, v18.2s, v8.2s
    smaddl x<scalar17>, w<odd_sum_0_1>, w<sum_1_8>, x<scalar17>
    ldr x<sum_0_1>, [x3, #8]
    smlal v<diag16>.2d, v10.2s, v7.2s
    smaddl x<scalar16>, w<sum_0_1>, w17, x<scalar16>
    smlal2 v<diag17>.2d, v19.4s, v7.4s
    smaddl x<scalar17>, w<sum_0_1>, w<odd_sum_1_15>, x<scalar17>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag16>.2d, v10.4s, v6.4s
    ldr x<sum_1_6>, [x3, #128]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar16>, w<odd_sum_0_3>, w<odd_sum_1_13>, x<scalar16>
    smlal v<diag17>.2d, v19.2s, v7.2s
    smaddl x<scalar17>, w<odd_sum_0_3>, w17, x<scalar17>
    ldr x<sum_0_2>, [x3, #16]
    smlal v<diag16>.2d, v11.2s, v6.2s
    smaddl x<scalar16>, w<sum_0_2>, w<sum_1_6>, x<scalar16>
    smlal2 v<diag17>.2d, v20.4s, v6.4s
    smaddl x<scalar17>, w<sum_0_2>, w<odd_sum_1_13>, x<scalar17>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag16>.2d, v11.4s, v5.4s
    lsr x<odd_sum_1_11>, x16, #32
    smaddl x<scalar16>, w<odd_sum_0_5>, w<odd_sum_1_11>, x<scalar16>
    smlal v<diag17>.2d, v20.2s, v6.2s
    smaddl x<scalar17>, w<odd_sum_0_5>, w<sum_1_6>, x<scalar17>
    ldr x<sum_0_3>, [x3, #24]
    ext v<rotated>.16b, v12.16b, v12.16b, #8
    smlal v<diag16>.2d, v12.2s, v5.2s
    smaddl x<scalar16>, w<sum_0_3>, w16, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar17>, w<sum_0_3>, w<odd_sum_1_11>, x<scalar17>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    ext v<rotated>.16b, v12.16b, v12.16b, #8
    smlal2 v<diag16>.2d, v12.4s, v4.4s
    ldr x<sum_1_4>, [x3, #112]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar16>, w<odd_sum_0_7>, w<odd_sum_1_9>, x<scalar16>
    smlal v<diag17>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar17>, w<odd_sum_0_7>, w16, x<scalar17>
    ldr x<sum_0_4>, [x3, #32]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag16>.2d, v13.2s, v4.2s
    smaddl x<scalar16>, w<sum_0_4>, w<sum_1_4>, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar17>, w<sum_0_4>, w<odd_sum_1_9>, x<scalar17>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag16>.2d, v13.4s, v3.4s
    lsr x<odd_sum_1_7>, x15, #32
    smaddl x<scalar16>, w<odd_sum_0_9>, w<odd_sum_1_7>, x<scalar16>
    smlal v<diag17>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar17>, w<odd_sum_0_9>, w<sum_1_4>, x<scalar17>
    ldr x<sum_0_5>, [x3, #40]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag16>.2d, v14.2s, v3.2s
    smaddl x<scalar16>, w<sum_0_5>, w15, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar17>, w<sum_0_5>, w<odd_sum_1_7>, x<scalar17>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag16>.2d, v14.4s, v2.4s
    lsr x<odd_sum_1_5>, x14, #32
    smaddl x<scalar16>, w<odd_sum_0_11>, w<odd_sum_1_5>, x<scalar16>
    smlal v<diag17>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar17>, w<odd_sum_0_11>, w15, x<scalar17>
    ldr x<sum_0_6>, [x3, #48]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag16>.2d, v15.2s, v2.2s
    smaddl x<scalar16>, w<sum_0_6>, w14, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar17>, w<sum_0_6>, w<odd_sum_1_5>, x<scalar17>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag16>.2d, v15.4s, v1.4s
    lsr x<odd_sum_1_3>, x13, #32
    smaddl x<scalar16>, w<odd_sum_0_13>, w<odd_sum_1_3>, x<scalar16>
    smlal v<diag17>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar17>, w<odd_sum_0_13>, w14, x<scalar17>
    ldr x<sum_0_7>, [x3, #56]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag16>.2d, v16.2s, v1.2s
    smaddl x<scalar16>, w<sum_0_7>, w13, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar17>, w<sum_0_7>, w<odd_sum_1_3>, x<scalar17>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag16>.2d, v16.4s, v0.4s
    ldr x<sum_1_0>, [x3, #80]
    lsr x<odd_sum_1_1>, x<sum_1_0>, #32
    smaddl x<scalar16>, w<odd_sum_0_15>, w<odd_sum_1_1>, x<scalar16>
    smlal v<diag17>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar17>, w<odd_sum_0_15>, w13, x<scalar17>
    ldr x<sum_0_8>, [x3, #64]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag16>.2d, v17.2s, v0.2s
    smaddl x<scalar16>, w<sum_0_8>, w<sum_1_0>, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar17>, w<sum_0_8>, w<odd_sum_1_1>, x<scalar17>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag17>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar17>, w<odd_sum_0_17>, w<sum_1_0>, x<scalar17>
    umov x<low>, v<diag16>.d[0]
    add x<even>, x<low>, x7, lsl #1
    umov x7, v<diag16>.d[1]
    sub x<odd>, x<scalar16>, x<low>
    sub x<odd>, x<odd>, x7
    stp x<even>, x<odd>, [x0, #-32]
    umov x<low>, v<diag17>.d[0]
    add x<even>, x<low>, x7, lsl #1
    umov x7, v<diag17>.d[1]
    sub x<odd>, x<scalar17>, x<low>
    sub x<odd>, x<odd>, x7
    stp x<even>, x<odd>, [x0, #-16]
slothy_zone21_end:
slothy_zone22_begin:
    ldr x<sum_0_0>, [x3, #0]
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smull2 v<diag18>.2d, v9.4s, v8.4s
    ldr x<sum_1_8>, [x3, #144]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smull x<scalar18>, w<odd_sum_0_1>, w<odd_sum_1_17>
    ldr x<sum_0_1>, [x3, #8]
    smlal v<diag18>.2d, v10.2s, v8.2s
    smaddl x<scalar18>, w<sum_0_1>, w<sum_1_8>, x<scalar18>
    smull2 v<diag19>.2d, v19.4s, v8.4s
    smull x<scalar19>, w<sum_0_1>, w<odd_sum_1_17>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag18>.2d, v10.4s, v7.4s
    lsr x<odd_sum_1_15>, x17, #32
    smaddl x<scalar18>, w<odd_sum_0_3>, w<odd_sum_1_15>, x<scalar18>
    smlal v<diag19>.2d, v19.2s, v8.2s
    smaddl x<scalar19>, w<odd_sum_0_3>, w<sum_1_8>, x<scalar19>
    ldr x<sum_0_2>, [x3, #16]
    smlal v<diag18>.2d, v11.2s, v7.2s
    smaddl x<scalar18>, w<sum_0_2>, w17, x<scalar18>
    smlal2 v<diag19>.2d, v20.4s, v7.4s
    smaddl x<scalar19>, w<sum_0_2>, w<odd_sum_1_15>, x<scalar19>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag18>.2d, v11.4s, v6.4s
    ldr x<sum_1_6>, [x3, #128]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar18>, w<odd_sum_0_5>, w<odd_sum_1_13>, x<scalar18>
    smlal v<diag19>.2d, v20.2s, v7.2s
    smaddl x<scalar19>, w<odd_sum_0_5>, w17, x<scalar19>
    ldr x<sum_0_3>, [x3, #24]
    ext v<rotated>.16b, v12.16b, v12.16b, #8
    smlal v<diag18>.2d, v12.2s, v6.2s
    smaddl x<scalar18>, w<sum_0_3>, w<sum_1_6>, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar19>, w<sum_0_3>, w<odd_sum_1_13>, x<scalar19>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    ext v<rotated>.16b, v12.16b, v12.16b, #8
    smlal2 v<diag18>.2d, v12.4s, v5.4s
    lsr x<odd_sum_1_11>, x16, #32
    smaddl x<scalar18>, w<odd_sum_0_7>, w<odd_sum_1_11>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar19>, w<odd_sum_0_7>, w<sum_1_6>, x<scalar19>
    ldr x<sum_0_4>, [x3, #32]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag18>.2d, v13.2s, v5.2s
    smaddl x<scalar18>, w<sum_0_4>, w16, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar19>, w<sum_0_4>, w<odd_sum_1_11>, x<scalar19>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag18>.2d, v13.4s, v4.4s
    ldr x<sum_1_4>, [x3, #112]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar18>, w<odd_sum_0_9>, w<odd_sum_1_9>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar19>, w<odd_sum_0_9>, w16, x<scalar19>
    ldr x<sum_0_5>, [x3, #40]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag18>.2d, v14.2s, v4.2s
    smaddl x<scalar18>, w<sum_0_5>, w<sum_1_4>, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar19>, w<sum_0_5>, w<odd_sum_1_9>, x<scalar19>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag18>.2d, v14.4s, v3.4s
    lsr x<odd_sum_1_7>, x15, #32
    smaddl x<scalar18>, w<odd_sum_0_11>, w<odd_sum_1_7>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar19>, w<odd_sum_0_11>, w<sum_1_4>, x<scalar19>
    ldr x<sum_0_6>, [x3, #48]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag18>.2d, v15.2s, v3.2s
    smaddl x<scalar18>, w<sum_0_6>, w15, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar19>, w<sum_0_6>, w<odd_sum_1_7>, x<scalar19>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag18>.2d, v15.4s, v2.4s
    lsr x<odd_sum_1_5>, x14, #32
    smaddl x<scalar18>, w<odd_sum_0_13>, w<odd_sum_1_5>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar19>, w<odd_sum_0_13>, w15, x<scalar19>
    ldr x<sum_0_7>, [x3, #56]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag18>.2d, v16.2s, v2.2s
    smaddl x<scalar18>, w<sum_0_7>, w14, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar19>, w<sum_0_7>, w<odd_sum_1_5>, x<scalar19>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag18>.2d, v16.4s, v1.4s
    lsr x<odd_sum_1_3>, x13, #32
    smaddl x<scalar18>, w<odd_sum_0_15>, w<odd_sum_1_3>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar19>, w<odd_sum_0_15>, w14, x<scalar19>
    ldr x<sum_0_8>, [x3, #64]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag18>.2d, v17.2s, v1.2s
    smaddl x<scalar18>, w<sum_0_8>, w13, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar19>, w<sum_0_8>, w<odd_sum_1_3>, x<scalar19>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag18>.2d, v17.4s, v0.4s
    ldr x<sum_1_0>, [x3, #80]
    lsr x<odd_sum_1_1>, x<sum_1_0>, #32
    smaddl x<scalar18>, w<odd_sum_0_17>, w<odd_sum_1_1>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar19>, w<odd_sum_0_17>, w13, x<scalar19>
    umov x<low>, v<diag18>.d[0]
    add x<even>, x<low>, x7, lsl #1
    umov x7, v<diag18>.d[1]
    sub x<odd>, x<scalar18>, x<low>
    sub x<odd>, x<odd>, x7
    stp x<even>, x<odd>, [x0, #0]
    umov x<low>, v<diag19>.d[0]
    add x<even>, x<low>, x7, lsl #1
    umov x7, v<diag19>.d[1]
    sub x<odd>, x<scalar19>, x<low>
    sub x<odd>, x<odd>, x7
    stp x<even>, x<odd>, [x0, #16]
slothy_zone22_end:
slothy_zone23_begin:
    ldr x<sum_0_1>, [x3, #8]
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smull2 v<diag20>.2d, v10.4s, v8.4s
    ldr x<sum_1_8>, [x3, #144]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smull x<scalar20>, w<odd_sum_0_3>, w<odd_sum_1_17>
    ldr x<sum_0_2>, [x3, #16]
    smlal v<diag20>.2d, v11.2s, v8.2s
    smaddl x<scalar20>, w<sum_0_2>, w<sum_1_8>, x<scalar20>
    smull2 v<diag21>.2d, v20.4s, v8.4s
    smull x<scalar21>, w<sum_0_2>, w<odd_sum_1_17>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag20>.2d, v11.4s, v7.4s
    lsr x<odd_sum_1_15>, x17, #32
    smaddl x<scalar20>, w<odd_sum_0_5>, w<odd_sum_1_15>, x<scalar20>
    smlal v<diag21>.2d, v20.2s, v8.2s
    smaddl x<scalar21>, w<odd_sum_0_5>, w<sum_1_8>, x<scalar21>
    ldr x<sum_0_3>, [x3, #24]
    ext v<rotated>.16b, v12.16b, v12.16b, #8
    smlal v<diag20>.2d, v12.2s, v7.2s
    smaddl x<scalar20>, w<sum_0_3>, w17, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar21>, w<sum_0_3>, w<odd_sum_1_15>, x<scalar21>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    ext v<rotated>.16b, v12.16b, v12.16b, #8
    smlal2 v<diag20>.2d, v12.4s, v6.4s
    ldr x<sum_1_6>, [x3, #128]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar20>, w<odd_sum_0_7>, w<odd_sum_1_13>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar21>, w<odd_sum_0_7>, w17, x<scalar21>
    ldr x<sum_0_4>, [x3, #32]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag20>.2d, v13.2s, v6.2s
    smaddl x<scalar20>, w<sum_0_4>, w<sum_1_6>, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar21>, w<sum_0_4>, w<odd_sum_1_13>, x<scalar21>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag20>.2d, v13.4s, v5.4s
    lsr x<odd_sum_1_11>, x16, #32
    smaddl x<scalar20>, w<odd_sum_0_9>, w<odd_sum_1_11>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar21>, w<odd_sum_0_9>, w<sum_1_6>, x<scalar21>
    ldr x<sum_0_5>, [x3, #40]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag20>.2d, v14.2s, v5.2s
    smaddl x<scalar20>, w<sum_0_5>, w16, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar21>, w<sum_0_5>, w<odd_sum_1_11>, x<scalar21>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag20>.2d, v14.4s, v4.4s
    ldr x<sum_1_4>, [x3, #112]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar20>, w<odd_sum_0_11>, w<odd_sum_1_9>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar21>, w<odd_sum_0_11>, w16, x<scalar21>
    ldr x<sum_0_6>, [x3, #48]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag20>.2d, v15.2s, v4.2s
    smaddl x<scalar20>, w<sum_0_6>, w<sum_1_4>, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar21>, w<sum_0_6>, w<odd_sum_1_9>, x<scalar21>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag20>.2d, v15.4s, v3.4s
    lsr x<odd_sum_1_7>, x15, #32
    smaddl x<scalar20>, w<odd_sum_0_13>, w<odd_sum_1_7>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar21>, w<odd_sum_0_13>, w<sum_1_4>, x<scalar21>
    ldr x<sum_0_7>, [x3, #56]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag20>.2d, v16.2s, v3.2s
    smaddl x<scalar20>, w<sum_0_7>, w15, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar21>, w<sum_0_7>, w<odd_sum_1_7>, x<scalar21>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag20>.2d, v16.4s, v2.4s
    lsr x<odd_sum_1_5>, x14, #32
    smaddl x<scalar20>, w<odd_sum_0_15>, w<odd_sum_1_5>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar21>, w<odd_sum_0_15>, w15, x<scalar21>
    ldr x<sum_0_8>, [x3, #64]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag20>.2d, v17.2s, v2.2s
    smaddl x<scalar20>, w<sum_0_8>, w14, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar21>, w<sum_0_8>, w<odd_sum_1_5>, x<scalar21>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag20>.2d, v17.4s, v1.4s
    lsr x<odd_sum_1_3>, x13, #32
    smaddl x<scalar20>, w<odd_sum_0_17>, w<odd_sum_1_3>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar21>, w<odd_sum_0_17>, w14, x<scalar21>
    umov x<low>, v<diag20>.d[0]
    add x<even>, x<low>, x7, lsl #1
    umov x7, v<diag20>.d[1]
    sub x<odd>, x<scalar20>, x<low>
    sub x<odd>, x<odd>, x7
    stp x<even>, x<odd>, [x0, #32]
    umov x<low>, v<diag21>.d[0]
    add x<even>, x<low>, x7, lsl #1
    umov x7, v<diag21>.d[1]
    sub x<odd>, x<scalar21>, x<low>
    sub x<odd>, x<odd>, x7
    stp x<even>, x<odd>, [x0, #48]
slothy_zone23_end:
slothy_zone24_begin:
    ldr x<sum_0_2>, [x3, #16]
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smull2 v<diag22>.2d, v11.4s, v8.4s
    ldr x<sum_1_8>, [x3, #144]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smull x<scalar22>, w<odd_sum_0_5>, w<odd_sum_1_17>
    ldr x<sum_0_3>, [x3, #24]
    ext v<rotated>.16b, v12.16b, v12.16b, #8
    smlal v<diag22>.2d, v12.2s, v8.2s
    smaddl x<scalar22>, w<sum_0_3>, w<sum_1_8>, x<scalar22>
    smull2 v<diag23>.2d, v<rotated>.4s, v8.4s
    smull x<scalar23>, w<sum_0_3>, w<odd_sum_1_17>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    ext v<rotated>.16b, v12.16b, v12.16b, #8
    smlal2 v<diag22>.2d, v12.4s, v7.4s
    lsr x<odd_sum_1_15>, x17, #32
    smaddl x<scalar22>, w<odd_sum_0_7>, w<odd_sum_1_15>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar23>, w<odd_sum_0_7>, w<sum_1_8>, x<scalar23>
    ldr x<sum_0_4>, [x3, #32]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag22>.2d, v13.2s, v7.2s
    smaddl x<scalar22>, w<sum_0_4>, w17, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar23>, w<sum_0_4>, w<odd_sum_1_15>, x<scalar23>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag22>.2d, v13.4s, v6.4s
    ldr x<sum_1_6>, [x3, #128]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar22>, w<odd_sum_0_9>, w<odd_sum_1_13>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar23>, w<odd_sum_0_9>, w17, x<scalar23>
    ldr x<sum_0_5>, [x3, #40]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag22>.2d, v14.2s, v6.2s
    smaddl x<scalar22>, w<sum_0_5>, w<sum_1_6>, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar23>, w<sum_0_5>, w<odd_sum_1_13>, x<scalar23>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag22>.2d, v14.4s, v5.4s
    lsr x<odd_sum_1_11>, x16, #32
    smaddl x<scalar22>, w<odd_sum_0_11>, w<odd_sum_1_11>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar23>, w<odd_sum_0_11>, w<sum_1_6>, x<scalar23>
    ldr x<sum_0_6>, [x3, #48]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag22>.2d, v15.2s, v5.2s
    smaddl x<scalar22>, w<sum_0_6>, w16, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar23>, w<sum_0_6>, w<odd_sum_1_11>, x<scalar23>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag22>.2d, v15.4s, v4.4s
    ldr x<sum_1_4>, [x3, #112]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar22>, w<odd_sum_0_13>, w<odd_sum_1_9>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar23>, w<odd_sum_0_13>, w16, x<scalar23>
    ldr x<sum_0_7>, [x3, #56]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag22>.2d, v16.2s, v4.2s
    smaddl x<scalar22>, w<sum_0_7>, w<sum_1_4>, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar23>, w<sum_0_7>, w<odd_sum_1_9>, x<scalar23>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag22>.2d, v16.4s, v3.4s
    lsr x<odd_sum_1_7>, x15, #32
    smaddl x<scalar22>, w<odd_sum_0_15>, w<odd_sum_1_7>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar23>, w<odd_sum_0_15>, w<sum_1_4>, x<scalar23>
    ldr x<sum_0_8>, [x3, #64]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag22>.2d, v17.2s, v3.2s
    smaddl x<scalar22>, w<sum_0_8>, w15, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar23>, w<sum_0_8>, w<odd_sum_1_7>, x<scalar23>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag22>.2d, v17.4s, v2.4s
    lsr x<odd_sum_1_5>, x14, #32
    smaddl x<scalar22>, w<odd_sum_0_17>, w<odd_sum_1_5>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar23>, w<odd_sum_0_17>, w15, x<scalar23>
    umov x<low>, v<diag22>.d[0]
    add x<even>, x<low>, x7, lsl #1
    umov x7, v<diag22>.d[1]
    sub x<odd>, x<scalar22>, x<low>
    sub x<odd>, x<odd>, x7
    stp x<even>, x<odd>, [x0, #64]
    umov x<low>, v<diag23>.d[0]
    add x<even>, x<low>, x7, lsl #1
    umov x7, v<diag23>.d[1]
    sub x<odd>, x<scalar23>, x<low>
    sub x<odd>, x<odd>, x7
    stp x<even>, x<odd>, [x0, #80]
slothy_zone24_end:
slothy_zone25_begin:
    ldr x<sum_0_3>, [x3, #24]
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smull2 v<diag24>.2d, v12.4s, v8.4s
    ldr x<sum_1_8>, [x3, #144]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smull x<scalar24>, w<odd_sum_0_7>, w<odd_sum_1_17>
    ldr x<sum_0_4>, [x3, #32]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag24>.2d, v13.2s, v8.2s
    smaddl x<scalar24>, w<sum_0_4>, w<sum_1_8>, x<scalar24>
    smull2 v<diag25>.2d, v<rotated>.4s, v8.4s
    smull x<scalar25>, w<sum_0_4>, w<odd_sum_1_17>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag24>.2d, v13.4s, v7.4s
    lsr x<odd_sum_1_15>, x17, #32
    smaddl x<scalar24>, w<odd_sum_0_9>, w<odd_sum_1_15>, x<scalar24>
    smlal v<diag25>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar25>, w<odd_sum_0_9>, w<sum_1_8>, x<scalar25>
    ldr x<sum_0_5>, [x3, #40]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag24>.2d, v14.2s, v7.2s
    smaddl x<scalar24>, w<sum_0_5>, w17, x<scalar24>
    smlal2 v<diag25>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar25>, w<sum_0_5>, w<odd_sum_1_15>, x<scalar25>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag24>.2d, v14.4s, v6.4s
    ldr x<sum_1_6>, [x3, #128]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar24>, w<odd_sum_0_11>, w<odd_sum_1_13>, x<scalar24>
    smlal v<diag25>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar25>, w<odd_sum_0_11>, w17, x<scalar25>
    ldr x<sum_0_6>, [x3, #48]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag24>.2d, v15.2s, v6.2s
    smaddl x<scalar24>, w<sum_0_6>, w<sum_1_6>, x<scalar24>
    smlal2 v<diag25>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar25>, w<sum_0_6>, w<odd_sum_1_13>, x<scalar25>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag24>.2d, v15.4s, v5.4s
    lsr x<odd_sum_1_11>, x16, #32
    smaddl x<scalar24>, w<odd_sum_0_13>, w<odd_sum_1_11>, x<scalar24>
    smlal v<diag25>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar25>, w<odd_sum_0_13>, w<sum_1_6>, x<scalar25>
    ldr x<sum_0_7>, [x3, #56]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag24>.2d, v16.2s, v5.2s
    smaddl x<scalar24>, w<sum_0_7>, w16, x<scalar24>
    smlal2 v<diag25>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar25>, w<sum_0_7>, w<odd_sum_1_11>, x<scalar25>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag24>.2d, v16.4s, v4.4s
    ldr x<sum_1_4>, [x3, #112]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar24>, w<odd_sum_0_15>, w<odd_sum_1_9>, x<scalar24>
    smlal v<diag25>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar25>, w<odd_sum_0_15>, w16, x<scalar25>
    ldr x<sum_0_8>, [x3, #64]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag24>.2d, v17.2s, v4.2s
    smaddl x<scalar24>, w<sum_0_8>, w<sum_1_4>, x<scalar24>
    smlal2 v<diag25>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar25>, w<sum_0_8>, w<odd_sum_1_9>, x<scalar25>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag24>.2d, v17.4s, v3.4s
    lsr x<odd_sum_1_7>, x15, #32
    smaddl x<scalar24>, w<odd_sum_0_17>, w<odd_sum_1_7>, x<scalar24>
    smlal v<diag25>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar25>, w<odd_sum_0_17>, w<sum_1_4>, x<scalar25>
    umov x<low>, v<diag24>.d[0]
    add x<even>, x<low>, x7, lsl #1
    umov x7, v<diag24>.d[1]
    sub x<odd>, x<scalar24>, x<low>
    sub x<odd>, x<odd>, x7
    stp x<even>, x<odd>, [x0, #96]
    umov x<low>, v<diag25>.d[0]
    add x<even>, x<low>, x7, lsl #1
    umov x7, v<diag25>.d[1]
    sub x<odd>, x<scalar25>, x<low>
    sub x<odd>, x<odd>, x7
    stp x<even>, x<odd>, [x0, #112]
slothy_zone25_end:
slothy_zone26_begin:
    ldr x<sum_0_4>, [x3, #32]
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    smull2 v<diag26>.2d, v13.4s, v8.4s
    ldr x<sum_1_8>, [x3, #144]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smull x<scalar26>, w<odd_sum_0_9>, w<odd_sum_1_17>
    ldr x<sum_0_5>, [x3, #40]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag26>.2d, v14.2s, v8.2s
    smaddl x<scalar26>, w<sum_0_5>, w<sum_1_8>, x<scalar26>
    smull2 v<diag27>.2d, v<rotated>.4s, v8.4s
    smull x<scalar27>, w<sum_0_5>, w<odd_sum_1_17>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag26>.2d, v14.4s, v7.4s
    lsr x<odd_sum_1_15>, x17, #32
    smaddl x<scalar26>, w<odd_sum_0_11>, w<odd_sum_1_15>, x<scalar26>
    smlal v<diag27>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar27>, w<odd_sum_0_11>, w<sum_1_8>, x<scalar27>
    ldr x<sum_0_6>, [x3, #48]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag26>.2d, v15.2s, v7.2s
    smaddl x<scalar26>, w<sum_0_6>, w17, x<scalar26>
    smlal2 v<diag27>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar27>, w<sum_0_6>, w<odd_sum_1_15>, x<scalar27>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag26>.2d, v15.4s, v6.4s
    ldr x<sum_1_6>, [x3, #128]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar26>, w<odd_sum_0_13>, w<odd_sum_1_13>, x<scalar26>
    smlal v<diag27>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar27>, w<odd_sum_0_13>, w17, x<scalar27>
    ldr x<sum_0_7>, [x3, #56]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag26>.2d, v16.2s, v6.2s
    smaddl x<scalar26>, w<sum_0_7>, w<sum_1_6>, x<scalar26>
    smlal2 v<diag27>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar27>, w<sum_0_7>, w<odd_sum_1_13>, x<scalar27>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag26>.2d, v16.4s, v5.4s
    lsr x<odd_sum_1_11>, x16, #32
    smaddl x<scalar26>, w<odd_sum_0_15>, w<odd_sum_1_11>, x<scalar26>
    smlal v<diag27>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar27>, w<odd_sum_0_15>, w<sum_1_6>, x<scalar27>
    ldr x<sum_0_8>, [x3, #64]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag26>.2d, v17.2s, v5.2s
    smaddl x<scalar26>, w<sum_0_8>, w16, x<scalar26>
    smlal2 v<diag27>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar27>, w<sum_0_8>, w<odd_sum_1_11>, x<scalar27>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag26>.2d, v17.4s, v4.4s
    ldr x<sum_1_4>, [x3, #112]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar26>, w<odd_sum_0_17>, w<odd_sum_1_9>, x<scalar26>
    smlal v<diag27>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar27>, w<odd_sum_0_17>, w16, x<scalar27>
    umov x<low>, v<diag26>.d[0]
    add x<even>, x<low>, x7, lsl #1
    umov x7, v<diag26>.d[1]
    sub x<odd>, x<scalar26>, x<low>
    sub x<odd>, x<odd>, x7
    stp x<even>, x<odd>, [x0, #128]
    umov x<low>, v<diag27>.d[0]
    add x<even>, x<low>, x7, lsl #1
    umov x7, v<diag27>.d[1]
    sub x<odd>, x<scalar27>, x<low>
    sub x<odd>, x<odd>, x7
    stp x<even>, x<odd>, [x0, #144]
slothy_zone26_end:
slothy_zone27_begin:
    ldr x<sum_0_5>, [x3, #40]
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    smull2 v<diag28>.2d, v14.4s, v8.4s
    ldr x<sum_1_8>, [x3, #144]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smull x<scalar28>, w<odd_sum_0_11>, w<odd_sum_1_17>
    ldr x<sum_0_6>, [x3, #48]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag28>.2d, v15.2s, v8.2s
    smaddl x<scalar28>, w<sum_0_6>, w<sum_1_8>, x<scalar28>
    smull2 v<diag29>.2d, v<rotated>.4s, v8.4s
    smull x<scalar29>, w<sum_0_6>, w<odd_sum_1_17>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag28>.2d, v15.4s, v7.4s
    lsr x<odd_sum_1_15>, x17, #32
    smaddl x<scalar28>, w<odd_sum_0_13>, w<odd_sum_1_15>, x<scalar28>
    smlal v<diag29>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar29>, w<odd_sum_0_13>, w<sum_1_8>, x<scalar29>
    ldr x<sum_0_7>, [x3, #56]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag28>.2d, v16.2s, v7.2s
    smaddl x<scalar28>, w<sum_0_7>, w17, x<scalar28>
    smlal2 v<diag29>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar29>, w<sum_0_7>, w<odd_sum_1_15>, x<scalar29>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag28>.2d, v16.4s, v6.4s
    ldr x<sum_1_6>, [x3, #128]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar28>, w<odd_sum_0_15>, w<odd_sum_1_13>, x<scalar28>
    smlal v<diag29>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar29>, w<odd_sum_0_15>, w17, x<scalar29>
    ldr x<sum_0_8>, [x3, #64]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag28>.2d, v17.2s, v6.2s
    smaddl x<scalar28>, w<sum_0_8>, w<sum_1_6>, x<scalar28>
    smlal2 v<diag29>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar29>, w<sum_0_8>, w<odd_sum_1_13>, x<scalar29>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag28>.2d, v17.4s, v5.4s
    lsr x<odd_sum_1_11>, x16, #32
    smaddl x<scalar28>, w<odd_sum_0_17>, w<odd_sum_1_11>, x<scalar28>
    smlal v<diag29>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar29>, w<odd_sum_0_17>, w<sum_1_6>, x<scalar29>
    umov x<low>, v<diag28>.d[0]
    add x<even>, x<low>, x7, lsl #1
    umov x7, v<diag28>.d[1]
    sub x<odd>, x<scalar28>, x<low>
    sub x<odd>, x<odd>, x7
    stp x<even>, x<odd>, [x0, #160]
    umov x<low>, v<diag29>.d[0]
    add x<even>, x<low>, x7, lsl #1
    umov x7, v<diag29>.d[1]
    sub x<odd>, x<scalar29>, x<low>
    sub x<odd>, x<odd>, x7
    stp x<even>, x<odd>, [x0, #176]
slothy_zone27_end:
slothy_zone28_begin:
    ldr x<sum_0_6>, [x3, #48]
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    smull2 v<diag30>.2d, v15.4s, v8.4s
    ldr x<sum_1_8>, [x3, #144]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smull x<scalar30>, w<odd_sum_0_13>, w<odd_sum_1_17>
    ldr x<sum_0_7>, [x3, #56]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag30>.2d, v16.2s, v8.2s
    smaddl x<scalar30>, w<sum_0_7>, w<sum_1_8>, x<scalar30>
    smull2 v<diag31>.2d, v<rotated>.4s, v8.4s
    smull x<scalar31>, w<sum_0_7>, w<odd_sum_1_17>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag30>.2d, v16.4s, v7.4s
    lsr x<odd_sum_1_15>, x17, #32
    smaddl x<scalar30>, w<odd_sum_0_15>, w<odd_sum_1_15>, x<scalar30>
    smlal v<diag31>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar31>, w<odd_sum_0_15>, w<sum_1_8>, x<scalar31>
    ldr x<sum_0_8>, [x3, #64]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag30>.2d, v17.2s, v7.2s
    smaddl x<scalar30>, w<sum_0_8>, w17, x<scalar30>
    smlal2 v<diag31>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar31>, w<sum_0_8>, w<odd_sum_1_15>, x<scalar31>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag30>.2d, v17.4s, v6.4s
    ldr x<sum_1_6>, [x3, #128]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar30>, w<odd_sum_0_17>, w<odd_sum_1_13>, x<scalar30>
    smlal v<diag31>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar31>, w<odd_sum_0_17>, w17, x<scalar31>
    umov x<low>, v<diag30>.d[0]
    add x<even>, x<low>, x7, lsl #1
    umov x7, v<diag30>.d[1]
    sub x<odd>, x<scalar30>, x<low>
    sub x<odd>, x<odd>, x7
    stp x<even>, x<odd>, [x0, #192]
    umov x<low>, v<diag31>.d[0]
    add x<even>, x<low>, x7, lsl #1
    umov x7, v<diag31>.d[1]
    sub x<odd>, x<scalar31>, x<low>
    sub x<odd>, x<odd>, x7
    stp x<even>, x<odd>, [x0, #208]
slothy_zone28_end:
slothy_zone29_begin:
    ldr x<sum_0_7>, [x3, #56]
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    smull2 v<diag32>.2d, v16.4s, v8.4s
    ldr x<sum_1_8>, [x3, #144]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smull x<scalar32>, w<odd_sum_0_15>, w<odd_sum_1_17>
    ldr x<sum_0_8>, [x3, #64]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag32>.2d, v17.2s, v8.2s
    smaddl x<scalar32>, w<sum_0_8>, w<sum_1_8>, x<scalar32>
    smull2 v<diag33>.2d, v<rotated>.4s, v8.4s
    smull x<scalar33>, w<sum_0_8>, w<odd_sum_1_17>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag32>.2d, v17.4s, v7.4s
    lsr x<odd_sum_1_15>, x17, #32
    smaddl x<scalar32>, w<odd_sum_0_17>, w<odd_sum_1_15>, x<scalar32>
    smlal v<diag33>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar33>, w<odd_sum_0_17>, w<sum_1_8>, x<scalar33>
    umov x<low>, v<diag32>.d[0]
    add x<even>, x<low>, x7, lsl #1
    umov x7, v<diag32>.d[1]
    sub x<odd>, x<scalar32>, x<low>
    sub x<odd>, x<odd>, x7
    stp x<even>, x<odd>, [x0, #224]
    umov x<low>, v<diag33>.d[0]
    add x<even>, x<low>, x7, lsl #1
    umov x7, v<diag33>.d[1]
    sub x<odd>, x<scalar33>, x<low>
    sub x<odd>, x<odd>, x7
    stp x<even>, x<odd>, [x0, #240]
slothy_zone29_end:
slothy_zone30_begin:
    ldr x<sum_0_8>, [x3, #64]
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    smull2 v<diag34>.2d, v17.4s, v8.4s
    ldr x<sum_1_8>, [x3, #144]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smull x<scalar34>, w<odd_sum_0_17>, w<odd_sum_1_17>
    umov x<low>, v<diag34>.d[0]
    add x<even>, x<low>, x7, lsl #1
    umov x7, v<diag34>.d[1]
    sub x<odd>, x<scalar34>, x<low>
    sub x<odd>, x<odd>, x7
    stp x<even>, x<odd>, [x0, #256]
slothy_zone30_end:
    lsl x7, x7, #1
    stp x7, xzr, [x0, #272]
    ret
.size .Lwk_rawleaf, .-.Lwk_rawleaf
.Lwk_return:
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
.Lwk_round_shifts:
    .word -3, -4, -3, -4
.section .note.GNU-stack,"",%progbits
