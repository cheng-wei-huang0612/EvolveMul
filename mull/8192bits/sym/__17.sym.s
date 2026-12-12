// @id: mull_8192bits__17
// @tags: karatsuba, coefficient-domain, three-streams, paired-byte-pack
// @parent: mull_8192bits__16
// @note: Overlap paired byte-window packing with the preceding signed product carry.
// @wide-recipe: wide-karatsuba paired-signed-stream-pack-carry __16.sym.s 55d5cb59d690992c6f421a75a4b732dc69236684bcf522d9336ad933a82d0f4e
// @region-live-gprs: x3, x4, x5, x6
// @region-live-vectors: v0, v1, v2, v3, v4, v5, v6, v7, v16, v17, v18, v19, v20, v21, v22
// Source parent: mull/8192bits/sym/__16.sym.s; SHA-256: 55d5cb59d690992c6f421a75a4b732dc69236684bcf522d9336ad933a82d0f4e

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
    sub sp, sp, #3, lsl #12
    sub sp, sp, #1392
    mov x23, sp
    mov x0, x23
    add x1, x23, #1152
    add x2, x23, #576
    add x3, x23, #1872
    mov x4, x20
    mov x5, x21
    mov x6, xzr
    mov x7, xzr
    bl .Lwk_pack_pair
    mov x0, x23
    bl .Lwk_compute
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
    bl .Lwk_pack_carry
    mov x0, x23
    bl .Lwk_compute
    add x0, x22, #1024
    mov x1, x20
    mov x2, x21
    mov x3, #512
    bl .Lwide_diff_pair
    sbfx x6, x0, #0, #1
    sbfx x7, x0, #1, #1
    add x0, x19, #1024
    add x1, x23, #2, lsl #12
    add x1, x1, #2032
    add x2, x23, #3, lsl #12
    add x2, x2, #240
    mov x3, x23
    add x4, x22, #1024
    add x5, x22, #1536
    bl .Lwk_pack_carry
    mov x0, x23
    bl .Lwk_compute
    mov x0, x22
    add x1, x23, #2, lsl #12
    add x1, x1, #2032
    add x2, x23, #3, lsl #12
    add x2, x2, #240
    bl .Lwk_carry
    mov x23, x0
    mov x0, x19
    add x1, x19, #1024
    mov x2, x22
    mov x4, xzr
    add x3, x19, #512
    mov x8, #512
    bl .Lwide_recombine
    add sp, sp, #1392
    add sp, sp, #3, lsl #12
    add sp, sp, #2048
    ldp x23, x30, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #48
    ret
.size mul8192, .-mul8192
.p2align 4
.Lwide_diff_pair:
    mov x4, #1
    mov x5, #1
    add x6, x1, x3
    add x7, x2, x3
    add x8, x0, x3
.Lwide_dual_difference:
    ldp x16, x13, [x6, #0]
    ldp x17, x10, [x1, #0]
    ldp x12, x11, [x1, #16]
    ldp x9, x14, [x6, #16]
    cmp x4, #1
    sbcs x17, x16, x17
    sbcs x15, x13, x10
    sbcs x13, x9, x12
    stp x17, x15, [x0, #0]
    sbcs x11, x14, x11
    ldp x16, x14, [x2, #0]
    cset x4, cs
    stp x13, x11, [x0, #16]
    ldp x11, x9, [x2, #16]
    cmp x5, #1
    ldp x10, x13, [x7, #0]
    ldp x17, x12, [x7, #16]
    sbcs x10, x16, x10
    sbcs x14, x14, x13
    sbcs x16, x11, x17
    sbcs x11, x9, x12
    cset x5, cs
    stp x10, x14, [x8, #0]
    stp x16, x11, [x8, #16]
    add x0, x0, #32
    add x1, x1, #32
    add x2, x2, #32
    add x6, x6, #32
    add x7, x7, #32
    add x8, x8, #32
    sub x3, x3, #32
    cbnz x3, .Lwide_dual_difference
    eor x0, x4, #1
    eor x5, x5, #1
    orr x0, x0, x5, lsl #1
    ret
.Lwide_recombine:
    mov x5, #0
    and x6, x4, #1
    mov x7, #0
.Lwide_fused_low:
    ldp x9, x10, [x1, #0]
    cmp x5, #1
    ldp x16, x13, [x0, #0]
    ldp x15, x11, [x1, #16]
    ldp x17, x14, [x0, #16]
    adcs x9, x16, x9
    adcs x13, x13, x10
    ldp x16, x10, [x2, #0]
    adcs x12, x17, x15
    adcs x17, x14, x11
    cset x5, cs
    ldp x15, x14, [x2, #16]
    eor x11, x16, x4
    eor x16, x10, x4
    cmp x6, #1
    adcs x11, x9, x11
    eor x10, x15, x4
    eor x15, x14, x4
    adcs x14, x13, x16
    adcs x16, x12, x10
    adcs x10, x17, x15
    ldp x13, x9, [x3, #0]
    cset x6, cs
    ldp x17, x15, [x3, #16]
    cmp x7, #1
    stp x13, x9, [x2, #0]
    adcs x12, x11, x13
    adcs x9, x14, x9
    stp x17, x15, [x2, #16]
    adcs x14, x16, x17
    adcs x11, x10, x15
    cset x7, cs
    stp x12, x9, [x3, #0]
    stp x14, x11, [x3, #16]
    add x0, x0, #32
    add x1, x1, #32
    add x2, x2, #32
    add x3, x3, #32
    sub x8, x8, #32
    cbnz x8, .Lwide_fused_low
    sub x8, x3, x0
    sub x0, x2, x8
.Lwide_fused_high:
    ldp x16, x13, [x0, #0]
    cmp x5, #1
    ldp x15, x10, [x1, #0]
    ldp x9, x11, [x1, #16]
    ldp x12, x14, [x0, #16]
    adcs x15, x16, x15
    adcs x13, x13, x10
    adcs x10, x12, x9
    adcs x11, x14, x11
    ldp x12, x14, [x2, #0]
    cset x5, cs
    ldp x16, x17, [x2, #16]
    eor x9, x12, x4
    eor x14, x14, x4
    cmp x6, #1
    adcs x15, x15, x9
    adcs x9, x13, x14
    eor x12, x16, x4
    adcs x16, x10, x12
    eor x17, x17, x4
    ldp x13, x12, [x3, #16]
    adcs x17, x11, x17
    ldp x10, x11, [x3, #0]
    cset x6, cs
    cmp x7, #1
    adcs x14, x15, x10
    adcs x11, x9, x11
    adcs x10, x16, x13
    adcs x12, x17, x12
    cset x7, cs
    stp x14, x11, [x3, #0]
    stp x10, x12, [x3, #16]
    add x0, x0, #32
    add x1, x1, #32
    add x2, x2, #32
    add x3, x3, #32
    sub x8, x8, #32
    cbnz x8, .Lwide_fused_high
    add x7, x7, x5
    add x7, x7, x6
    add x7, x7, x4
    sub x7, x7, x23
    sub x8, x1, x3
.Lwide_fused_tail:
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
    cbnz x8, .Lwide_fused_tail
    ret
.text
.p2align 6
.type .Lwide_leaf4096, %function
.p2align 5
.Lwk_compute:
    stp x19, x20, [sp, #-48]!
    stp x21, x22, [sp, #16]
    stp x23, x30, [sp, #32]
    stp d8, d9, [sp, #-64]!
    stp d10, d11, [sp, #16]
    stp d12, d13, [sp, #32]
    stp d14, d15, [sp, #48]
    mov x22, x0
    add x1, x22, #0
    add x2, x22, #576
    add x0, x22, #2592
    str xzr, [x0, #840]
    bl .Lwk_fused_short9
    add x1, x22, #144
    add x2, x22, #720
    add x0, x22, #3440
    str xzr, [x0, #840]
    bl .Lwk_fused_short9
    add x1, x22, #1152
    add x2, x22, #1872
    add x0, x22, #1, lsl #12
    add x0, x0, #192
    str xzr, [x0, #840]
    bl .Lwk_fused_short9
    add x1, x22, #288
    add x2, x22, #864
    add x0, x22, #1, lsl #12
    add x0, x0, #1040
    str xzr, [x0, #840]
    bl .Lwk_fused_short9
    add x1, x22, #432
    add x2, x22, #1008
    add x0, x22, #1, lsl #12
    add x0, x0, #1888
    str xzr, [x0, #840]
    bl .Lwk_fused_short9
    add x1, x22, #1296
    add x2, x22, #2016
    add x0, x22, #1, lsl #12
    add x0, x0, #2736
    str xzr, [x0, #840]
    bl .Lwk_fused_short9
    add x1, x22, #1440
    add x2, x22, #2160
    add x0, x22, #1, lsl #12
    add x0, x0, #3584
    str xzr, [x0, #840]
    bl .Lwk_fused_short9
    add x1, x22, #1584
    add x2, x22, #2304
    add x0, x22, #2, lsl #12
    add x0, x0, #336
    str xzr, [x0, #840]
    bl .Lwk_fused_short9
    add x1, x22, #1728
    add x2, x22, #2448
    add x0, x22, #2, lsl #12
    add x0, x0, #1184
    str xzr, [x0, #840]
    bl .Lwk_raw_streams
    add x0, x22, #2, lsl #12
    add x0, x0, #2032
    add x1, x22, #2592
    bl .Lwk_recombine_even_odd
    add x0, x22, #3, lsl #12
    add x0, x0, #240
    add x1, x22, #3152
    bl .Lwk_recombine_sum
    ldp d14, d15, [sp, #48]
    ldp d12, d13, [sp, #32]
    ldp d10, d11, [sp, #16]
    ldp d8, d9, [sp], #64
    ldp x23, x30, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #48
    ret
.p2align 5
.Lwk_pack_pair:
    mov x9, x1
    mov x8, x2
    mov x1, x4
    mov x2, x5
    add x10, x1, #256
    add x11, x2, #256
    adr x12, .Lwk_round_shifts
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
    ret

.p2align 5
.Lwk_pack_carry:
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
    adr x24, .Lwk_round_shifts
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
    str x4, [x0, #1016]
    ubfx x4, x10, #41, #16
    and x0, x4, #1
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #48
    ret
.Lwk_recombine_even_odd:
    add x2, x1, #288
    mov x3, #17
.Lwk_recombine_even_odd_loop:
    ldr q21, [x1, #4240]
    ldr q20, [x1, #1696]
    ldr q22, [x1, #6784]
    ldr q6, [x1, #848]
    ldr q23, [x2, #1696]
    ldr q18, [x2, #3392]
    ldr q16, [x1, #5936]
    ldr q3, [x2, #0]
    ldr q5, [x2, #5088]
    ldr q7, [x1, #3392]
    ldr q4, [x2, #2544]
    ldr q1, [x1, #2544]
    ldr q17, [x2, #848]
    ldr q0, [x1, #0]
    ldr q2, [x1, #5088]
    ldr q19, [x2, #5936]
    ldr q24, [x2, #4240]
    add v5.2D, v5.2D, v16.2D
    add v3.2D, v3.2D, v6.2D
    ldr q25, [x2, #6784]
    add v4.2D, v4.2D, v7.2D
    add v6.2D, v3.2D, v0.2D
    add v16.2D, v5.2D, v2.2D
    add v7.2D, v4.2D, v1.2D
    add v4.2D, v4.2D, v18.2D
    sub v16.2D, v16.2D, v22.2D
    add v5.2D, v5.2D, v19.2D
    sub v4.2D, v4.2D, v24.2D
    add v3.2D, v3.2D, v17.2D
    sub v6.2D, v6.2D, v20.2D
    sub v7.2D, v7.2D, v21.2D
    str q0, [x0, #0]
    str q4, [x0, #1728]
    sub v5.2D, v5.2D, v25.2D
    sub v3.2D, v3.2D, v23.2D
    str q6, [x0, #288]
    add v1.2D, v3.2D, v1.2D
    add v3.2D, v1.2D, v0.2D
    add v1.2D, v1.2D, v4.2D
    add v0.2D, v17.2D, v7.2D
    sub v1.2D, v1.2D, v5.2D
    sub v2.2D, v3.2D, v2.2D
    str q1, [x0, #1152]
    add v1.2D, v0.2D, v6.2D
    add v0.2D, v0.2D, v18.2D
    str q2, [x0, #576]
    str q18, [x0, #2016]
    sub v0.2D, v0.2D, v19.2D
    sub v1.2D, v1.2D, v16.2D
    str q1, [x0, #864]
    str q0, [x0, #1440]
    add x1, x1, #16
    add x2, x2, #16
    add x0, x0, #16
    subs x3, x3, #1
    b.ne .Lwk_recombine_even_odd_loop
    ldr q0, [x1, #0]
    ldr q1, [x1, #848]
    ldr q2, [x1, #1696]
    ldr q3, [x1, #2544]
    ldr q4, [x1, #3392]
    ldr q5, [x1, #4240]
    ldr q6, [x1, #5088]
    ldr q7, [x1, #5936]
    ldr q8, [x1, #6784]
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
    str q0, [x0, #0]
    str q2, [x0, #288]
    str q6, [x0, #576]
    str q8, [x0, #864]
    str q7, [x0, #1152]
    str q5, [x0, #1440]
    str q4, [x0, #1728]
    movi v31.2d, #0
    str q31, [x0, #2016]
    ret
.Lwk_recombine_sum:
    add x2, x1, #144
    mov x3, #9
.Lwk_recombine_sum_loop:
    ldr q21, [x1, #4240]
    ldr q20, [x1, #1696]
    ldr q22, [x1, #6784]
    ldr q6, [x1, #848]
    ldr q23, [x2, #1696]
    ldr q18, [x2, #3392]
    ldr q16, [x1, #5936]
    ldr q3, [x2, #0]
    ldr q5, [x2, #5088]
    ldr q7, [x1, #3392]
    ldr q4, [x2, #2544]
    ldr q1, [x1, #2544]
    ldr q17, [x2, #848]
    ldr q0, [x1, #0]
    ldr q2, [x1, #5088]
    ldr q19, [x2, #5936]
    ldr q24, [x2, #4240]
    add v5.2D, v5.2D, v16.2D
    add v3.2D, v3.2D, v6.2D
    ldr q25, [x2, #6784]
    add v4.2D, v4.2D, v7.2D
    add v6.2D, v3.2D, v0.2D
    add v16.2D, v5.2D, v2.2D
    add v7.2D, v4.2D, v1.2D
    add v4.2D, v4.2D, v18.2D
    sub v16.2D, v16.2D, v22.2D
    add v5.2D, v5.2D, v19.2D
    sub v4.2D, v4.2D, v24.2D
    add v3.2D, v3.2D, v17.2D
    sub v6.2D, v6.2D, v20.2D
    sub v7.2D, v7.2D, v21.2D
    str q0, [x0, #0]
    str q4, [x0, #864]
    sub v5.2D, v5.2D, v25.2D
    sub v3.2D, v3.2D, v23.2D
    str q6, [x0, #144]
    add v1.2D, v3.2D, v1.2D
    add v3.2D, v1.2D, v0.2D
    add v1.2D, v1.2D, v4.2D
    add v0.2D, v17.2D, v7.2D
    sub v1.2D, v1.2D, v5.2D
    sub v2.2D, v3.2D, v2.2D
    str q1, [x0, #576]
    add v1.2D, v0.2D, v6.2D
    add v0.2D, v0.2D, v18.2D
    str q2, [x0, #288]
    str q18, [x0, #1008]
    sub v0.2D, v0.2D, v19.2D
    sub v1.2D, v1.2D, v16.2D
    str q1, [x0, #432]
    str q0, [x0, #720]
    add x1, x1, #16
    add x2, x2, #16
    add x0, x0, #16
    subs x3, x3, #1
    b.ne .Lwk_recombine_sum_loop
    ret
.Lwk_carry:
    mov x4, #0
    mov x9, #0
    mov x10, #0
    mov x12, #0
    ldp x6, x11, [x1, #0]
    ldr x5, [x2, #0]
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
    ldr x5, [x2, #8]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #57
    str x4, [x0, #0]
    ubfx x4, x10, #7, #50
    ldp x6, x11, [x1, #32]
    ldr x5, [x2, #16]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #50
    str x4, [x0, #8]
    ubfx x4, x10, #14, #43
    ldp x6, x12, [x1, #48]
    ldr x5, [x2, #24]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #43
    str x4, [x0, #16]
    ubfx x4, x10, #21, #36
    ldp x6, x11, [x1, #64]
    ldr x5, [x2, #32]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #36
    str x4, [x0, #24]
    ubfx x4, x10, #28, #29
    ldp x6, x12, [x1, #80]
    ldr x5, [x2, #40]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #29
    str x4, [x0, #32]
    ubfx x4, x10, #35, #22
    ldp x6, x11, [x1, #96]
    ldr x5, [x2, #48]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #22
    str x4, [x0, #40]
    ubfx x4, x10, #42, #15
    ldp x6, x12, [x1, #112]
    ldr x5, [x2, #56]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #15
    str x4, [x0, #48]
    ubfx x4, x10, #49, #8
    ldp x6, x11, [x1, #128]
    ldr x5, [x2, #64]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #8
    str x4, [x0, #56]
    ubfx x4, x10, #56, #1
    ldp x6, x12, [x1, #144]
    ldr x5, [x2, #72]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #1, #57
    ldp x6, x11, [x1, #160]
    ldr x5, [x2, #80]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #58
    str x4, [x0, #64]
    ubfx x4, x10, #6, #51
    ldp x6, x12, [x1, #176]
    ldr x5, [x2, #88]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #51
    str x4, [x0, #72]
    ubfx x4, x10, #13, #44
    ldp x6, x11, [x1, #192]
    ldr x5, [x2, #96]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #44
    str x4, [x0, #80]
    ubfx x4, x10, #20, #37
    ldp x6, x12, [x1, #208]
    ldr x5, [x2, #104]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #37
    str x4, [x0, #88]
    ubfx x4, x10, #27, #30
    ldp x6, x11, [x1, #224]
    ldr x5, [x2, #112]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #30
    str x4, [x0, #96]
    ubfx x4, x10, #34, #23
    ldp x6, x12, [x1, #240]
    ldr x5, [x2, #120]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #23
    str x4, [x0, #104]
    ubfx x4, x10, #41, #16
    ldp x6, x11, [x1, #256]
    ldr x5, [x2, #128]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #16
    str x4, [x0, #112]
    ubfx x4, x10, #48, #9
    ldp x6, x12, [x1, #272]
    ldr x5, [x2, #136]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #9
    str x4, [x0, #120]
    ubfx x4, x10, #55, #2
    ldp x6, x11, [x1, #288]
    ldr x5, [x2, #144]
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
    ldr x5, [x2, #152]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #59
    str x4, [x0, #128]
    ubfx x4, x10, #5, #52
    ldp x6, x11, [x1, #320]
    ldr x5, [x2, #160]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #52
    str x4, [x0, #136]
    ubfx x4, x10, #12, #45
    ldp x6, x12, [x1, #336]
    ldr x5, [x2, #168]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #45
    str x4, [x0, #144]
    ubfx x4, x10, #19, #38
    ldp x6, x11, [x1, #352]
    ldr x5, [x2, #176]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #38
    str x4, [x0, #152]
    ubfx x4, x10, #26, #31
    ldp x6, x12, [x1, #368]
    ldr x5, [x2, #184]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #31
    str x4, [x0, #160]
    ubfx x4, x10, #33, #24
    ldp x6, x11, [x1, #384]
    ldr x5, [x2, #192]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #24
    str x4, [x0, #168]
    ubfx x4, x10, #40, #17
    ldp x6, x12, [x1, #400]
    ldr x5, [x2, #200]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #17
    str x4, [x0, #176]
    ubfx x4, x10, #47, #10
    ldp x6, x11, [x1, #416]
    ldr x5, [x2, #208]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #10
    str x4, [x0, #184]
    ubfx x4, x10, #54, #3
    ldp x6, x12, [x1, #432]
    ldr x5, [x2, #216]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #3, #57
    ldp x6, x11, [x1, #448]
    ldr x5, [x2, #224]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #60
    str x4, [x0, #192]
    ubfx x4, x10, #4, #53
    ldp x6, x12, [x1, #464]
    ldr x5, [x2, #232]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #53
    str x4, [x0, #200]
    ubfx x4, x10, #11, #46
    ldp x6, x11, [x1, #480]
    ldr x5, [x2, #240]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #46
    str x4, [x0, #208]
    ubfx x4, x10, #18, #39
    ldp x6, x12, [x1, #496]
    ldr x5, [x2, #248]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #39
    str x4, [x0, #216]
    ubfx x4, x10, #25, #32
    add x1, x1, #512
    ldp x6, x11, [x1, #0]
    ldr x5, [x2, #256]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #32
    str x4, [x0, #224]
    ubfx x4, x10, #32, #25
    ldp x6, x12, [x1, #16]
    ldr x5, [x2, #264]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #25
    str x4, [x0, #232]
    ubfx x4, x10, #39, #18
    ldp x6, x11, [x1, #32]
    ldr x5, [x2, #272]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #18
    str x4, [x0, #240]
    ubfx x4, x10, #46, #11
    ldp x6, x12, [x1, #48]
    ldr x5, [x2, #280]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #11
    str x4, [x0, #248]
    ubfx x4, x10, #53, #4
    ldp x6, x11, [x1, #64]
    ldr x5, [x2, #288]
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
    ldr x5, [x2, #296]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #61
    str x4, [x0, #256]
    ubfx x4, x10, #3, #54
    ldp x6, x11, [x1, #96]
    ldr x5, [x2, #304]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #54
    str x4, [x0, #264]
    ubfx x4, x10, #10, #47
    ldp x6, x12, [x1, #112]
    ldr x5, [x2, #312]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #47
    str x4, [x0, #272]
    ubfx x4, x10, #17, #40
    ldp x6, x11, [x1, #128]
    ldr x5, [x2, #320]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #40
    str x4, [x0, #280]
    ubfx x4, x10, #24, #33
    ldp x6, x12, [x1, #144]
    ldr x5, [x2, #328]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #33
    str x4, [x0, #288]
    ubfx x4, x10, #31, #26
    ldp x6, x11, [x1, #160]
    ldr x5, [x2, #336]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #26
    str x4, [x0, #296]
    ubfx x4, x10, #38, #19
    ldp x6, x12, [x1, #176]
    ldr x5, [x2, #344]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #19
    str x4, [x0, #304]
    ubfx x4, x10, #45, #12
    ldp x6, x11, [x1, #192]
    ldr x5, [x2, #352]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #12
    str x4, [x0, #312]
    ubfx x4, x10, #52, #5
    ldp x6, x12, [x1, #208]
    ldr x5, [x2, #360]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #5, #57
    ldp x6, x11, [x1, #224]
    ldr x5, [x2, #368]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #62
    str x4, [x0, #320]
    ubfx x4, x10, #2, #55
    ldp x6, x12, [x1, #240]
    ldr x5, [x2, #376]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #55
    str x4, [x0, #328]
    ubfx x4, x10, #9, #48
    ldp x6, x11, [x1, #256]
    ldr x5, [x2, #384]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #48
    str x4, [x0, #336]
    ubfx x4, x10, #16, #41
    ldp x6, x12, [x1, #272]
    ldr x5, [x2, #392]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #41
    str x4, [x0, #344]
    ubfx x4, x10, #23, #34
    ldp x6, x11, [x1, #288]
    ldr x5, [x2, #400]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #34
    str x4, [x0, #352]
    ubfx x4, x10, #30, #27
    ldp x6, x12, [x1, #304]
    ldr x5, [x2, #408]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #27
    str x4, [x0, #360]
    ubfx x4, x10, #37, #20
    ldp x6, x11, [x1, #320]
    ldr x5, [x2, #416]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #20
    str x4, [x0, #368]
    ubfx x4, x10, #44, #13
    ldp x6, x12, [x1, #336]
    ldr x5, [x2, #424]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #13
    str x4, [x0, #376]
    ubfx x4, x10, #51, #6
    ldp x6, x11, [x1, #352]
    ldr x5, [x2, #432]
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
    ldr x5, [x2, #440]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #63
    str x4, [x0, #384]
    ubfx x4, x10, #1, #56
    ldp x6, x11, [x1, #384]
    ldr x5, [x2, #448]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #56
    str x4, [x0, #392]
    ubfx x4, x10, #8, #49
    ldp x6, x12, [x1, #400]
    ldr x5, [x2, #456]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #49
    str x4, [x0, #400]
    ubfx x4, x10, #15, #42
    ldp x6, x11, [x1, #416]
    ldr x5, [x2, #464]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #42
    str x4, [x0, #408]
    ubfx x4, x10, #22, #35
    ldp x6, x12, [x1, #432]
    ldr x5, [x2, #472]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #35
    str x4, [x0, #416]
    ubfx x4, x10, #29, #28
    ldp x6, x11, [x1, #448]
    ldr x5, [x2, #480]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #28
    str x4, [x0, #424]
    ubfx x4, x10, #36, #21
    ldp x6, x12, [x1, #464]
    ldr x5, [x2, #488]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #21
    str x4, [x0, #432]
    ubfx x4, x10, #43, #14
    ldp x6, x11, [x1, #480]
    ldr x5, [x2, #496]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #14
    str x4, [x0, #440]
    ubfx x4, x10, #50, #7
    ldp x6, x12, [x1, #496]
    ldr x5, [x2, #504]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #7
    str x4, [x0, #448]
    mov x4, #0
    add x1, x1, #512
    ldp x6, x11, [x1, #0]
    ldr x5, [x2, #512]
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
    ldr x5, [x2, #520]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #57
    str x4, [x0, #456]
    ubfx x4, x10, #7, #50
    ldp x6, x11, [x1, #32]
    ldr x5, [x2, #528]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #50
    str x4, [x0, #464]
    ubfx x4, x10, #14, #43
    ldp x6, x12, [x1, #48]
    ldr x5, [x2, #536]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #43
    str x4, [x0, #472]
    ubfx x4, x10, #21, #36
    ldp x6, x11, [x1, #64]
    ldr x5, [x2, #544]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #36
    str x4, [x0, #480]
    ubfx x4, x10, #28, #29
    ldp x6, x12, [x1, #80]
    ldr x5, [x2, #552]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #29
    str x4, [x0, #488]
    ubfx x4, x10, #35, #22
    ldp x6, x11, [x1, #96]
    ldr x5, [x2, #560]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #22
    str x4, [x0, #496]
    ubfx x4, x10, #42, #15
    ldp x6, x12, [x1, #112]
    ldr x5, [x2, #568]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #15
    str x4, [x0, #504]
    ubfx x4, x10, #49, #8
    ldp x6, x11, [x1, #128]
    ldr x5, [x2, #576]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #8
    str x4, [x0, #512]
    ubfx x4, x10, #56, #1
    ldp x6, x12, [x1, #144]
    ldr x5, [x2, #584]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #1, #57
    ldp x6, x11, [x1, #160]
    ldr x5, [x2, #592]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #58
    str x4, [x0, #520]
    ubfx x4, x10, #6, #51
    ldp x6, x12, [x1, #176]
    ldr x5, [x2, #600]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #51
    str x4, [x0, #528]
    ubfx x4, x10, #13, #44
    ldp x6, x11, [x1, #192]
    ldr x5, [x2, #608]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #44
    str x4, [x0, #536]
    ubfx x4, x10, #20, #37
    ldp x6, x12, [x1, #208]
    ldr x5, [x2, #616]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #37
    str x4, [x0, #544]
    ubfx x4, x10, #27, #30
    ldp x6, x11, [x1, #224]
    ldr x5, [x2, #624]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #30
    str x4, [x0, #552]
    ubfx x4, x10, #34, #23
    ldp x6, x12, [x1, #240]
    ldr x5, [x2, #632]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #23
    str x4, [x0, #560]
    ubfx x4, x10, #41, #16
    ldp x6, x11, [x1, #256]
    ldr x5, [x2, #640]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #16
    str x4, [x0, #568]
    ubfx x4, x10, #48, #9
    ldp x6, x12, [x1, #272]
    ldr x5, [x2, #648]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #9
    str x4, [x0, #576]
    ubfx x4, x10, #55, #2
    ldp x6, x11, [x1, #288]
    ldr x5, [x2, #656]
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
    ldr x5, [x2, #664]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #59
    str x4, [x0, #584]
    ubfx x4, x10, #5, #52
    ldp x6, x11, [x1, #320]
    ldr x5, [x2, #672]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #52
    str x4, [x0, #592]
    ubfx x4, x10, #12, #45
    ldp x6, x12, [x1, #336]
    ldr x5, [x2, #680]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #45
    str x4, [x0, #600]
    ubfx x4, x10, #19, #38
    ldp x6, x11, [x1, #352]
    ldr x5, [x2, #688]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #38
    str x4, [x0, #608]
    ubfx x4, x10, #26, #31
    ldp x6, x12, [x1, #368]
    ldr x5, [x2, #696]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #31
    str x4, [x0, #616]
    ubfx x4, x10, #33, #24
    ldp x6, x11, [x1, #384]
    ldr x5, [x2, #704]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #24
    str x4, [x0, #624]
    ubfx x4, x10, #40, #17
    ldp x6, x12, [x1, #400]
    ldr x5, [x2, #712]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #17
    str x4, [x0, #632]
    ubfx x4, x10, #47, #10
    ldp x6, x11, [x1, #416]
    ldr x5, [x2, #720]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #10
    str x4, [x0, #640]
    ubfx x4, x10, #54, #3
    ldp x6, x12, [x1, #432]
    ldr x5, [x2, #728]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #3, #57
    ldp x6, x11, [x1, #448]
    ldr x5, [x2, #736]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #60
    str x4, [x0, #648]
    ubfx x4, x10, #4, #53
    ldp x6, x12, [x1, #464]
    ldr x5, [x2, #744]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #53
    str x4, [x0, #656]
    ubfx x4, x10, #11, #46
    ldp x6, x11, [x1, #480]
    ldr x5, [x2, #752]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #46
    str x4, [x0, #664]
    ubfx x4, x10, #18, #39
    ldp x6, x12, [x1, #496]
    ldr x5, [x2, #760]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #39
    str x4, [x0, #672]
    ubfx x4, x10, #25, #32
    add x1, x1, #512
    ldp x6, x11, [x1, #0]
    ldr x5, [x2, #768]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #32
    str x4, [x0, #680]
    ubfx x4, x10, #32, #25
    ldp x6, x12, [x1, #16]
    ldr x5, [x2, #776]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #25
    str x4, [x0, #688]
    ubfx x4, x10, #39, #18
    ldp x6, x11, [x1, #32]
    ldr x5, [x2, #784]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #18
    str x4, [x0, #696]
    ubfx x4, x10, #46, #11
    ldp x6, x12, [x1, #48]
    ldr x5, [x2, #792]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #11
    str x4, [x0, #704]
    ubfx x4, x10, #53, #4
    ldp x6, x11, [x1, #64]
    ldr x5, [x2, #800]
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
    ldr x5, [x2, #808]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #61
    str x4, [x0, #712]
    ubfx x4, x10, #3, #54
    ldp x6, x11, [x1, #96]
    ldr x5, [x2, #816]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #54
    str x4, [x0, #720]
    ubfx x4, x10, #10, #47
    ldp x6, x12, [x1, #112]
    ldr x5, [x2, #824]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #47
    str x4, [x0, #728]
    ubfx x4, x10, #17, #40
    ldp x6, x11, [x1, #128]
    ldr x5, [x2, #832]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #40
    str x4, [x0, #736]
    ubfx x4, x10, #24, #33
    ldp x6, x12, [x1, #144]
    ldr x5, [x2, #840]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #33
    str x4, [x0, #744]
    ubfx x4, x10, #31, #26
    ldp x6, x11, [x1, #160]
    ldr x5, [x2, #848]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #26
    str x4, [x0, #752]
    ubfx x4, x10, #38, #19
    ldp x6, x12, [x1, #176]
    ldr x5, [x2, #856]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #19
    str x4, [x0, #760]
    ubfx x4, x10, #45, #12
    ldp x6, x11, [x1, #192]
    ldr x5, [x2, #864]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #12
    str x4, [x0, #768]
    ubfx x4, x10, #52, #5
    ldp x6, x12, [x1, #208]
    ldr x5, [x2, #872]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #5, #57
    ldp x6, x11, [x1, #224]
    ldr x5, [x2, #880]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #62
    str x4, [x0, #776]
    ubfx x4, x10, #2, #55
    ldp x6, x12, [x1, #240]
    ldr x5, [x2, #888]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #55
    str x4, [x0, #784]
    ubfx x4, x10, #9, #48
    ldp x6, x11, [x1, #256]
    ldr x5, [x2, #896]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #48
    str x4, [x0, #792]
    ubfx x4, x10, #16, #41
    ldp x6, x12, [x1, #272]
    ldr x5, [x2, #904]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #41
    str x4, [x0, #800]
    ubfx x4, x10, #23, #34
    ldp x6, x11, [x1, #288]
    ldr x5, [x2, #912]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #34
    str x4, [x0, #808]
    ubfx x4, x10, #30, #27
    ldp x6, x12, [x1, #304]
    ldr x5, [x2, #920]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #27
    str x4, [x0, #816]
    ubfx x4, x10, #37, #20
    ldp x6, x11, [x1, #320]
    ldr x5, [x2, #928]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #20
    str x4, [x0, #824]
    ubfx x4, x10, #44, #13
    ldp x6, x12, [x1, #336]
    ldr x5, [x2, #936]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #13
    str x4, [x0, #832]
    ubfx x4, x10, #51, #6
    ldp x6, x11, [x1, #352]
    ldr x5, [x2, #944]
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
    ldr x5, [x2, #952]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #63
    str x4, [x0, #840]
    ubfx x4, x10, #1, #56
    ldp x6, x11, [x1, #384]
    ldr x5, [x2, #960]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #56
    str x4, [x0, #848]
    ubfx x4, x10, #8, #49
    ldp x6, x12, [x1, #400]
    ldr x5, [x2, #968]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #49
    str x4, [x0, #856]
    ubfx x4, x10, #15, #42
    ldp x6, x11, [x1, #416]
    ldr x5, [x2, #976]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #42
    str x4, [x0, #864]
    ubfx x4, x10, #22, #35
    ldp x6, x12, [x1, #432]
    ldr x5, [x2, #984]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #35
    str x4, [x0, #872]
    ubfx x4, x10, #29, #28
    ldp x6, x11, [x1, #448]
    ldr x5, [x2, #992]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #28
    str x4, [x0, #880]
    ubfx x4, x10, #36, #21
    ldp x6, x12, [x1, #464]
    ldr x5, [x2, #1000]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #21
    str x4, [x0, #888]
    ubfx x4, x10, #43, #14
    ldp x6, x11, [x1, #480]
    ldr x5, [x2, #1008]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #14
    str x4, [x0, #896]
    ubfx x4, x10, #50, #7
    ldp x6, x12, [x1, #496]
    ldr x5, [x2, #1016]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #7
    str x4, [x0, #904]
    mov x4, #0
    add x1, x1, #512
    ldp x6, x11, [x1, #0]
    ldr x5, [x2, #1024]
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
    ldr x5, [x2, #1032]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #57
    str x4, [x0, #912]
    ubfx x4, x10, #7, #50
    ldp x6, x11, [x1, #32]
    ldr x5, [x2, #1040]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #50
    str x4, [x0, #920]
    ubfx x4, x10, #14, #43
    ldp x6, x12, [x1, #48]
    ldr x5, [x2, #1048]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #43
    str x4, [x0, #928]
    ubfx x4, x10, #21, #36
    ldp x6, x11, [x1, #64]
    ldr x5, [x2, #1056]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #36
    str x4, [x0, #936]
    ubfx x4, x10, #28, #29
    ldp x6, x12, [x1, #80]
    ldr x5, [x2, #1064]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #29
    str x4, [x0, #944]
    ubfx x4, x10, #35, #22
    ldp x6, x11, [x1, #96]
    ldr x5, [x2, #1072]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #22
    str x4, [x0, #952]
    ubfx x4, x10, #42, #15
    ldp x6, x12, [x1, #112]
    ldr x5, [x2, #1080]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #15
    str x4, [x0, #960]
    ubfx x4, x10, #49, #8
    ldp x6, x11, [x1, #128]
    ldr x5, [x2, #1088]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #8
    str x4, [x0, #968]
    ubfx x4, x10, #56, #1
    ldp x6, x12, [x1, #144]
    ldr x5, [x2, #1096]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    bfi x4, x10, #1, #57
    ldp x6, x11, [x1, #160]
    ldr x5, [x2, #1104]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #58
    str x4, [x0, #976]
    ubfx x4, x10, #6, #51
    ldp x6, x12, [x1, #176]
    ldr x5, [x2, #1112]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #51
    str x4, [x0, #984]
    ubfx x4, x10, #13, #44
    ldp x6, x11, [x1, #192]
    ldr x5, [x2, #1120]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #44
    str x4, [x0, #992]
    ubfx x4, x10, #20, #37
    ldp x6, x12, [x1, #208]
    ldr x5, [x2, #1128]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #37
    str x4, [x0, #1000]
    ubfx x4, x10, #27, #30
    ldp x6, x11, [x1, #224]
    ldr x5, [x2, #1136]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x6, x6, x9, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #30
    str x4, [x0, #1008]
    ubfx x4, x10, #34, #23
    ldp x6, x12, [x1, #240]
    ldr x5, [x2, #1144]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x6, x6, x8, asr #28
    add x10, x6, x10, asr #57
    orr x4, x4, x10, lsl #23
    str x4, [x0, #1016]
    ubfx x4, x10, #41, #16
    and x0, x4, #1
    ret
.section .rodata
.p2align 4
.Lwk_round_shifts:
.word -3, -4, -3, -4
.section .note.GNU-stack,"",%progbits
.text
.p2align 6
.type .Lwk_raw_streams, %function
.Lwk_raw_streams:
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
.size .Lwk_raw_streams, .-.Lwk_raw_streams
.section .note.GNU-stack,"",%progbits
.text
.p2align 6
.type .Lwk_fused_short9, %function
.Lwk_fused_short9:
    sub sp, sp, #288
    mov x3, sp
    mov x4, xzr
    mov x6, xzr
    add x5, x0, #560
    movi v17.2d, #0
    movi v18.2d, #0
slothy_zone10_begin:
    ldr q0, [x2, #0]
    ldr q<a>, [x1, #0]
    addp v<sums>.4s, v<a>.4s, v0.4s
    str q<sums>, [x3, #0]
    ext v<rot>.16b, v<a>.16b, v<a>.16b, #8
    sub v<diff_left>.4s, v<rot>.4s, v<a>.4s
    ext v<rot>.16b, v0.16b, v0.16b, #8
    sub v<diff_right>.4s, v<rot>.4s, v0.4s
    stp d<diff_left>, d<diff_right>, [x3, #144]
    ldr q1, [x2, #16]
    ldr q<a>, [x1, #16]
    addp v<sums>.4s, v<a>.4s, v1.4s
    str q<sums>, [x3, #16]
    ext v<rot>.16b, v<a>.16b, v<a>.16b, #8
    sub v<diff_left>.4s, v<rot>.4s, v<a>.4s
    ext v<rot>.16b, v1.16b, v1.16b, #8
    sub v<diff_right>.4s, v<rot>.4s, v1.4s
    stp d<diff_left>, d<diff_right>, [x3, #160]
    ldr q2, [x2, #32]
    ldr q19, [x1, #32]
    addp v<sums>.4s, v19.4s, v2.4s
    str q<sums>, [x3, #32]
    ext v<rot>.16b, v19.16b, v19.16b, #8
    sub v<diff_left>.4s, v<rot>.4s, v19.4s
    ext v<rot>.16b, v2.16b, v2.16b, #8
    sub v<diff_right>.4s, v<rot>.4s, v2.4s
    stp d<diff_left>, d<diff_right>, [x3, #176]
    ldr q3, [x2, #48]
    ldr q20, [x1, #48]
    addp v<sums>.4s, v20.4s, v3.4s
    str q<sums>, [x3, #48]
    ext v<rot>.16b, v20.16b, v20.16b, #8
    sub v<diff_left>.4s, v<rot>.4s, v20.4s
    ext v<rot>.16b, v3.16b, v3.16b, #8
    sub v<diff_right>.4s, v<rot>.4s, v3.4s
    stp d<diff_left>, d<diff_right>, [x3, #192]
    ldr q4, [x2, #64]
    ldr q<a>, [x1, #64]
    addp v<sums>.4s, v<a>.4s, v4.4s
    str q<sums>, [x3, #64]
    ext v<rot>.16b, v<a>.16b, v<a>.16b, #8
    sub v<diff_left>.4s, v<rot>.4s, v<a>.4s
    ext v<rot>.16b, v4.16b, v4.16b, #8
    sub v<diff_right>.4s, v<rot>.4s, v4.4s
    stp d<diff_left>, d<diff_right>, [x3, #208]
    ldr q5, [x2, #80]
    ldr q21, [x1, #80]
    addp v<sums>.4s, v21.4s, v5.4s
    str q<sums>, [x3, #80]
    ext v<rot>.16b, v21.16b, v21.16b, #8
    sub v<diff_left>.4s, v<rot>.4s, v21.4s
    ext v<rot>.16b, v5.16b, v5.16b, #8
    sub v<diff_right>.4s, v<rot>.4s, v5.4s
    stp d<diff_left>, d<diff_right>, [x3, #224]
    ldr q6, [x2, #96]
    ldr q22, [x1, #96]
    addp v<sums>.4s, v22.4s, v6.4s
    str q<sums>, [x3, #96]
    ext v<rot>.16b, v22.16b, v22.16b, #8
    sub v<diff_left>.4s, v<rot>.4s, v22.4s
    ext v<rot>.16b, v6.16b, v6.16b, #8
    sub v<diff_right>.4s, v<rot>.4s, v6.4s
    stp d<diff_left>, d<diff_right>, [x3, #240]
    ldr q7, [x2, #112]
    ldr q<a>, [x1, #112]
    addp v<sums>.4s, v<a>.4s, v7.4s
    str q<sums>, [x3, #112]
    ext v<rot>.16b, v<a>.16b, v<a>.16b, #8
    sub v<diff_left>.4s, v<rot>.4s, v<a>.4s
    ext v<rot>.16b, v7.16b, v7.16b, #8
    sub v<diff_right>.4s, v<rot>.4s, v7.4s
    stp d<diff_left>, d<diff_right>, [x3, #256]
    ldr q16, [x2, #128]
    ldr q<a>, [x1, #128]
    addp v<sums>.4s, v<a>.4s, v16.4s
    str q<sums>, [x3, #128]
    ext v<rot>.16b, v<a>.16b, v<a>.16b, #8
    sub v<diff_left>.4s, v<rot>.4s, v<a>.4s
    ext v<rot>.16b, v16.16b, v16.16b, #8
    sub v<diff_right>.4s, v<rot>.4s, v16.4s
    stp d<diff_left>, d<diff_right>, [x3, #272]
slothy_zone10_end:
slothy_zone11_begin:
    ldr q<a>, [x1, #0]
    ldr d<da>, [x3, #144]
    ldp w<as0>, w<as1>, [x3, #0]
    sub x<das>, x<as1>, x<as0>
    ldr d<db_1>, [x3, #168]
    ldp w<bs0_1>, w<bs1_1>, [x3, #24]
    sub x<dbs_1>, x<bs1_1>, x<bs0_1>
    smull v<u1>.2d, v<a>.2s, v1.2s
    smull2 v18.2d, v<a>.4s, v1.4s
    smull v<delta_1>.2d, v<da>.2s, v<db_1>.2s
    smull x<us1>, w<as0>, w<bs0_1>
    smull x6, w<as1>, w<bs1_1>
    smull x<ds1>, w<das>, w<dbs_1>
    ldr d<db_0>, [x3, #152]
    ldp w<bs0_0>, w<bs1_0>, [x3, #8]
    sub x<dbs_0>, x<bs1_0>, x<bs0_0>
    smull v<u0>.2d, v<a>.2s, v0.2s
    smull2 v<upper_0>.2d, v<a>.4s, v0.4s
    smull v<delta_0>.2d, v<da>.2s, v<db_0>.2s
    smull x<us0>, w<as0>, w<bs0_0>
    smull x<vs0>, w<as1>, w<bs1_0>
    smull x<ds0>, w<das>, w<dbs_0>
    ldr q<a>, [x1, #16]
    ldr d<da>, [x3, #160]
    ldp w<as0>, w<as1>, [x3, #16]
    sub x<das>, x<as1>, x<as0>
    smlal v<u1>.2d, v<a>.2s, v0.2s
    smlal2 v18.2d, v<a>.4s, v0.4s
    smlal v<delta_1>.2d, v<da>.2s, v<db_0>.2s
    smaddl x<us1>, w<as0>, w<bs0_0>, x<us1>
    smaddl x6, w<as1>, w<bs1_0>, x6
    smaddl x<ds1>, w<das>, w<dbs_0>, x<ds1>
    add v<even>.2d, v<u0>.2d, v17.2d
    add v<odd>.2d, v<u0>.2d, v<upper_0>.2d
    sub v<odd>.2d, v<odd>.2d, v<delta_0>.2d
    stp q<even>, q<odd>, [x0, #0]
    add x<even_sum>, x<us0>, x4
    add x<odd_sum>, x<us0>, x<vs0>
    sub x<odd_sum>, x<odd_sum>, x<ds0>
    stp x<even_sum>, x<odd_sum>, [x5, #0]
    add v<even>.2d, v<u1>.2d, v<upper_0>.2d
    add v<odd>.2d, v<u1>.2d, v18.2d
    sub v<odd>.2d, v<odd>.2d, v<delta_1>.2d
    stp q<even>, q<odd>, [x0, #32]
    add x<even_sum>, x<us1>, x<vs0>
    add x<odd_sum>, x<us1>, x6
    sub x<odd_sum>, x<odd_sum>, x<ds1>
    stp x<even_sum>, x<odd_sum>, [x5, #16]
slothy_zone11_end:
slothy_zone12_begin:
    ldr q<a>, [x1, #0]
    ldr d<da>, [x3, #144]
    ldp w<as0>, w<as1>, [x3, #0]
    sub x<das>, x<as1>, x<as0>
    ldr d<db_3>, [x3, #200]
    ldp w<bs0_3>, w<bs1_3>, [x3, #56]
    sub x<dbs_3>, x<bs1_3>, x<bs0_3>
    smull v<u3>.2d, v<a>.2s, v3.2s
    smull2 v17.2d, v<a>.4s, v3.4s
    smull v<delta_3>.2d, v<da>.2s, v<db_3>.2s
    smull x<us3>, w<as0>, w<bs0_3>
    smull x4, w<as1>, w<bs1_3>
    smull x<ds3>, w<das>, w<dbs_3>
    ldr d<db_2>, [x3, #184]
    ldp w<bs0_2>, w<bs1_2>, [x3, #40]
    sub x<dbs_2>, x<bs1_2>, x<bs0_2>
    smull v<u2>.2d, v<a>.2s, v2.2s
    smull2 v<upper_2>.2d, v<a>.4s, v2.4s
    smull v<delta_2>.2d, v<da>.2s, v<db_2>.2s
    smull x<us2>, w<as0>, w<bs0_2>
    smull x<vs2>, w<as1>, w<bs1_2>
    smull x<ds2>, w<das>, w<dbs_2>
    ldr q<a>, [x1, #16]
    ldr d<da>, [x3, #160]
    ldp w<as0>, w<as1>, [x3, #16]
    sub x<das>, x<as1>, x<as0>
    smlal v<u3>.2d, v<a>.2s, v2.2s
    smlal2 v17.2d, v<a>.4s, v2.4s
    smlal v<delta_3>.2d, v<da>.2s, v<db_2>.2s
    smaddl x<us3>, w<as0>, w<bs0_2>, x<us3>
    smaddl x4, w<as1>, w<bs1_2>, x4
    smaddl x<ds3>, w<das>, w<dbs_2>, x<ds3>
    ldr d<db_1>, [x3, #168]
    ldp w<bs0_1>, w<bs1_1>, [x3, #24]
    sub x<dbs_1>, x<bs1_1>, x<bs0_1>
    smlal v<u2>.2d, v<a>.2s, v1.2s
    smlal2 v<upper_2>.2d, v<a>.4s, v1.4s
    smlal v<delta_2>.2d, v<da>.2s, v<db_1>.2s
    smaddl x<us2>, w<as0>, w<bs0_1>, x<us2>
    smaddl x<vs2>, w<as1>, w<bs1_1>, x<vs2>
    smaddl x<ds2>, w<das>, w<dbs_1>, x<ds2>
    ldr d<da>, [x3, #176]
    ldp w<as0>, w<as1>, [x3, #32]
    sub x<das>, x<as1>, x<as0>
    smlal v<u3>.2d, v19.2s, v1.2s
    smlal2 v17.2d, v19.4s, v1.4s
    smlal v<delta_3>.2d, v<da>.2s, v<db_1>.2s
    smaddl x<us3>, w<as0>, w<bs0_1>, x<us3>
    smaddl x4, w<as1>, w<bs1_1>, x4
    smaddl x<ds3>, w<das>, w<dbs_1>, x<ds3>
    ldr d<db_0>, [x3, #152]
    ldp w<bs0_0>, w<bs1_0>, [x3, #8]
    sub x<dbs_0>, x<bs1_0>, x<bs0_0>
    smlal v<u2>.2d, v19.2s, v0.2s
    smlal2 v<upper_2>.2d, v19.4s, v0.4s
    smlal v<delta_2>.2d, v<da>.2s, v<db_0>.2s
    smaddl x<us2>, w<as0>, w<bs0_0>, x<us2>
    smaddl x<vs2>, w<as1>, w<bs1_0>, x<vs2>
    smaddl x<ds2>, w<das>, w<dbs_0>, x<ds2>
    ldr d<da>, [x3, #192]
    ldp w<as0>, w<as1>, [x3, #48]
    sub x<das>, x<as1>, x<as0>
    smlal v<u3>.2d, v20.2s, v0.2s
    smlal2 v17.2d, v20.4s, v0.4s
    smlal v<delta_3>.2d, v<da>.2s, v<db_0>.2s
    smaddl x<us3>, w<as0>, w<bs0_0>, x<us3>
    smaddl x4, w<as1>, w<bs1_0>, x4
    smaddl x<ds3>, w<das>, w<dbs_0>, x<ds3>
    add v<even>.2d, v<u2>.2d, v18.2d
    add v<odd>.2d, v<u2>.2d, v<upper_2>.2d
    sub v<odd>.2d, v<odd>.2d, v<delta_2>.2d
    stp q<even>, q<odd>, [x0, #64]
    add x<even_sum>, x<us2>, x6
    add x<odd_sum>, x<us2>, x<vs2>
    sub x<odd_sum>, x<odd_sum>, x<ds2>
    stp x<even_sum>, x<odd_sum>, [x5, #32]
    add v<even>.2d, v<u3>.2d, v<upper_2>.2d
    add v<odd>.2d, v<u3>.2d, v17.2d
    sub v<odd>.2d, v<odd>.2d, v<delta_3>.2d
    stp q<even>, q<odd>, [x0, #96]
    add x<even_sum>, x<us3>, x<vs2>
    add x<odd_sum>, x<us3>, x4
    sub x<odd_sum>, x<odd_sum>, x<ds3>
    stp x<even_sum>, x<odd_sum>, [x5, #48]
slothy_zone12_end:
slothy_zone13_begin:
    ldr q<a>, [x1, #0]
    ldr d<da>, [x3, #144]
    ldp w<as0>, w<as1>, [x3, #0]
    sub x<das>, x<as1>, x<as0>
    ldr d<db_5>, [x3, #232]
    ldp w<bs0_5>, w<bs1_5>, [x3, #88]
    sub x<dbs_5>, x<bs1_5>, x<bs0_5>
    smull v<u5>.2d, v<a>.2s, v5.2s
    smull2 v18.2d, v<a>.4s, v5.4s
    smull v<delta_5>.2d, v<da>.2s, v<db_5>.2s
    smull x<us5>, w<as0>, w<bs0_5>
    smull x6, w<as1>, w<bs1_5>
    smull x<ds5>, w<das>, w<dbs_5>
    ldr d<db_4>, [x3, #216]
    ldp w<bs0_4>, w<bs1_4>, [x3, #72]
    sub x<dbs_4>, x<bs1_4>, x<bs0_4>
    smull v<u4>.2d, v<a>.2s, v4.2s
    smull2 v<upper_4>.2d, v<a>.4s, v4.4s
    smull v<delta_4>.2d, v<da>.2s, v<db_4>.2s
    smull x<us4>, w<as0>, w<bs0_4>
    smull x<vs4>, w<as1>, w<bs1_4>
    smull x<ds4>, w<das>, w<dbs_4>
    ldr q<a>, [x1, #16]
    ldr d<da>, [x3, #160]
    ldp w<as0>, w<as1>, [x3, #16]
    sub x<das>, x<as1>, x<as0>
    smlal v<u5>.2d, v<a>.2s, v4.2s
    smlal2 v18.2d, v<a>.4s, v4.4s
    smlal v<delta_5>.2d, v<da>.2s, v<db_4>.2s
    smaddl x<us5>, w<as0>, w<bs0_4>, x<us5>
    smaddl x6, w<as1>, w<bs1_4>, x6
    smaddl x<ds5>, w<das>, w<dbs_4>, x<ds5>
    ldr d<db_3>, [x3, #200]
    ldp w<bs0_3>, w<bs1_3>, [x3, #56]
    sub x<dbs_3>, x<bs1_3>, x<bs0_3>
    smlal v<u4>.2d, v<a>.2s, v3.2s
    smlal2 v<upper_4>.2d, v<a>.4s, v3.4s
    smlal v<delta_4>.2d, v<da>.2s, v<db_3>.2s
    smaddl x<us4>, w<as0>, w<bs0_3>, x<us4>
    smaddl x<vs4>, w<as1>, w<bs1_3>, x<vs4>
    smaddl x<ds4>, w<das>, w<dbs_3>, x<ds4>
    ldr d<da>, [x3, #176]
    ldp w<as0>, w<as1>, [x3, #32]
    sub x<das>, x<as1>, x<as0>
    smlal v<u5>.2d, v19.2s, v3.2s
    smlal2 v18.2d, v19.4s, v3.4s
    smlal v<delta_5>.2d, v<da>.2s, v<db_3>.2s
    smaddl x<us5>, w<as0>, w<bs0_3>, x<us5>
    smaddl x6, w<as1>, w<bs1_3>, x6
    smaddl x<ds5>, w<das>, w<dbs_3>, x<ds5>
    ldr d<db_2>, [x3, #184]
    ldp w<bs0_2>, w<bs1_2>, [x3, #40]
    sub x<dbs_2>, x<bs1_2>, x<bs0_2>
    smlal v<u4>.2d, v19.2s, v2.2s
    smlal2 v<upper_4>.2d, v19.4s, v2.4s
    smlal v<delta_4>.2d, v<da>.2s, v<db_2>.2s
    smaddl x<us4>, w<as0>, w<bs0_2>, x<us4>
    smaddl x<vs4>, w<as1>, w<bs1_2>, x<vs4>
    smaddl x<ds4>, w<das>, w<dbs_2>, x<ds4>
    ldr d<da>, [x3, #192]
    ldp w<as0>, w<as1>, [x3, #48]
    sub x<das>, x<as1>, x<as0>
    smlal v<u5>.2d, v20.2s, v2.2s
    smlal2 v18.2d, v20.4s, v2.4s
    smlal v<delta_5>.2d, v<da>.2s, v<db_2>.2s
    smaddl x<us5>, w<as0>, w<bs0_2>, x<us5>
    smaddl x6, w<as1>, w<bs1_2>, x6
    smaddl x<ds5>, w<das>, w<dbs_2>, x<ds5>
    ldr d<db_1>, [x3, #168]
    ldp w<bs0_1>, w<bs1_1>, [x3, #24]
    sub x<dbs_1>, x<bs1_1>, x<bs0_1>
    smlal v<u4>.2d, v20.2s, v1.2s
    smlal2 v<upper_4>.2d, v20.4s, v1.4s
    smlal v<delta_4>.2d, v<da>.2s, v<db_1>.2s
    smaddl x<us4>, w<as0>, w<bs0_1>, x<us4>
    smaddl x<vs4>, w<as1>, w<bs1_1>, x<vs4>
    smaddl x<ds4>, w<das>, w<dbs_1>, x<ds4>
    ldr q<a>, [x1, #64]
    ldr d<da>, [x3, #208]
    ldp w<as0>, w<as1>, [x3, #64]
    sub x<das>, x<as1>, x<as0>
    smlal v<u5>.2d, v<a>.2s, v1.2s
    smlal2 v18.2d, v<a>.4s, v1.4s
    smlal v<delta_5>.2d, v<da>.2s, v<db_1>.2s
    smaddl x<us5>, w<as0>, w<bs0_1>, x<us5>
    smaddl x6, w<as1>, w<bs1_1>, x6
    smaddl x<ds5>, w<das>, w<dbs_1>, x<ds5>
    ldr d<db_0>, [x3, #152]
    ldp w<bs0_0>, w<bs1_0>, [x3, #8]
    sub x<dbs_0>, x<bs1_0>, x<bs0_0>
    smlal v<u4>.2d, v<a>.2s, v0.2s
    smlal2 v<upper_4>.2d, v<a>.4s, v0.4s
    smlal v<delta_4>.2d, v<da>.2s, v<db_0>.2s
    smaddl x<us4>, w<as0>, w<bs0_0>, x<us4>
    smaddl x<vs4>, w<as1>, w<bs1_0>, x<vs4>
    smaddl x<ds4>, w<das>, w<dbs_0>, x<ds4>
    ldr d<da>, [x3, #224]
    ldp w<as0>, w<as1>, [x3, #80]
    sub x<das>, x<as1>, x<as0>
    smlal v<u5>.2d, v21.2s, v0.2s
    smlal2 v18.2d, v21.4s, v0.4s
    smlal v<delta_5>.2d, v<da>.2s, v<db_0>.2s
    smaddl x<us5>, w<as0>, w<bs0_0>, x<us5>
    smaddl x6, w<as1>, w<bs1_0>, x6
    smaddl x<ds5>, w<das>, w<dbs_0>, x<ds5>
    add v<even>.2d, v<u4>.2d, v17.2d
    add v<odd>.2d, v<u4>.2d, v<upper_4>.2d
    sub v<odd>.2d, v<odd>.2d, v<delta_4>.2d
    stp q<even>, q<odd>, [x0, #128]
    add x<even_sum>, x<us4>, x4
    add x<odd_sum>, x<us4>, x<vs4>
    sub x<odd_sum>, x<odd_sum>, x<ds4>
    stp x<even_sum>, x<odd_sum>, [x5, #64]
    add v<even>.2d, v<u5>.2d, v<upper_4>.2d
    add v<odd>.2d, v<u5>.2d, v18.2d
    sub v<odd>.2d, v<odd>.2d, v<delta_5>.2d
    stp q<even>, q<odd>, [x0, #160]
    add x<even_sum>, x<us5>, x<vs4>
    add x<odd_sum>, x<us5>, x6
    sub x<odd_sum>, x<odd_sum>, x<ds5>
    stp x<even_sum>, x<odd_sum>, [x5, #80]
slothy_zone13_end:
slothy_zone14_begin:
    ldr q<a>, [x1, #0]
    ldr d<da>, [x3, #144]
    ldp w<as0>, w<as1>, [x3, #0]
    sub x<das>, x<as1>, x<as0>
    ldr d<db_7>, [x3, #264]
    ldp w<bs0_7>, w<bs1_7>, [x3, #120]
    sub x<dbs_7>, x<bs1_7>, x<bs0_7>
    smull v<u7>.2d, v<a>.2s, v7.2s
    smull2 v17.2d, v<a>.4s, v7.4s
    smull v<delta_7>.2d, v<da>.2s, v<db_7>.2s
    smull x<us7>, w<as0>, w<bs0_7>
    smull x4, w<as1>, w<bs1_7>
    smull x<ds7>, w<das>, w<dbs_7>
    ldr d<db_6>, [x3, #248]
    ldp w<bs0_6>, w<bs1_6>, [x3, #104]
    sub x<dbs_6>, x<bs1_6>, x<bs0_6>
    smull v<u6>.2d, v<a>.2s, v6.2s
    smull2 v<upper_6>.2d, v<a>.4s, v6.4s
    smull v<delta_6>.2d, v<da>.2s, v<db_6>.2s
    smull x<us6>, w<as0>, w<bs0_6>
    smull x<vs6>, w<as1>, w<bs1_6>
    smull x<ds6>, w<das>, w<dbs_6>
    ldr q<a>, [x1, #16]
    ldr d<da>, [x3, #160]
    ldp w<as0>, w<as1>, [x3, #16]
    sub x<das>, x<as1>, x<as0>
    smlal v<u7>.2d, v<a>.2s, v6.2s
    smlal2 v17.2d, v<a>.4s, v6.4s
    smlal v<delta_7>.2d, v<da>.2s, v<db_6>.2s
    smaddl x<us7>, w<as0>, w<bs0_6>, x<us7>
    smaddl x4, w<as1>, w<bs1_6>, x4
    smaddl x<ds7>, w<das>, w<dbs_6>, x<ds7>
    ldr d<db_5>, [x3, #232]
    ldp w<bs0_5>, w<bs1_5>, [x3, #88]
    sub x<dbs_5>, x<bs1_5>, x<bs0_5>
    smlal v<u6>.2d, v<a>.2s, v5.2s
    smlal2 v<upper_6>.2d, v<a>.4s, v5.4s
    smlal v<delta_6>.2d, v<da>.2s, v<db_5>.2s
    smaddl x<us6>, w<as0>, w<bs0_5>, x<us6>
    smaddl x<vs6>, w<as1>, w<bs1_5>, x<vs6>
    smaddl x<ds6>, w<das>, w<dbs_5>, x<ds6>
    ldr d<da>, [x3, #176]
    ldp w<as0>, w<as1>, [x3, #32]
    sub x<das>, x<as1>, x<as0>
    smlal v<u7>.2d, v19.2s, v5.2s
    smlal2 v17.2d, v19.4s, v5.4s
    smlal v<delta_7>.2d, v<da>.2s, v<db_5>.2s
    smaddl x<us7>, w<as0>, w<bs0_5>, x<us7>
    smaddl x4, w<as1>, w<bs1_5>, x4
    smaddl x<ds7>, w<das>, w<dbs_5>, x<ds7>
    ldr d<db_4>, [x3, #216]
    ldp w<bs0_4>, w<bs1_4>, [x3, #72]
    sub x<dbs_4>, x<bs1_4>, x<bs0_4>
    smlal v<u6>.2d, v19.2s, v4.2s
    smlal2 v<upper_6>.2d, v19.4s, v4.4s
    smlal v<delta_6>.2d, v<da>.2s, v<db_4>.2s
    smaddl x<us6>, w<as0>, w<bs0_4>, x<us6>
    smaddl x<vs6>, w<as1>, w<bs1_4>, x<vs6>
    smaddl x<ds6>, w<das>, w<dbs_4>, x<ds6>
    ldr d<da>, [x3, #192]
    ldp w<as0>, w<as1>, [x3, #48]
    sub x<das>, x<as1>, x<as0>
    smlal v<u7>.2d, v20.2s, v4.2s
    smlal2 v17.2d, v20.4s, v4.4s
    smlal v<delta_7>.2d, v<da>.2s, v<db_4>.2s
    smaddl x<us7>, w<as0>, w<bs0_4>, x<us7>
    smaddl x4, w<as1>, w<bs1_4>, x4
    smaddl x<ds7>, w<das>, w<dbs_4>, x<ds7>
    ldr d<db_3>, [x3, #200]
    ldp w<bs0_3>, w<bs1_3>, [x3, #56]
    sub x<dbs_3>, x<bs1_3>, x<bs0_3>
    smlal v<u6>.2d, v20.2s, v3.2s
    smlal2 v<upper_6>.2d, v20.4s, v3.4s
    smlal v<delta_6>.2d, v<da>.2s, v<db_3>.2s
    smaddl x<us6>, w<as0>, w<bs0_3>, x<us6>
    smaddl x<vs6>, w<as1>, w<bs1_3>, x<vs6>
    smaddl x<ds6>, w<das>, w<dbs_3>, x<ds6>
    ldr q<a>, [x1, #64]
    ldr d<da>, [x3, #208]
    ldp w<as0>, w<as1>, [x3, #64]
    sub x<das>, x<as1>, x<as0>
    smlal v<u7>.2d, v<a>.2s, v3.2s
    smlal2 v17.2d, v<a>.4s, v3.4s
    smlal v<delta_7>.2d, v<da>.2s, v<db_3>.2s
    smaddl x<us7>, w<as0>, w<bs0_3>, x<us7>
    smaddl x4, w<as1>, w<bs1_3>, x4
    smaddl x<ds7>, w<das>, w<dbs_3>, x<ds7>
    ldr d<db_2>, [x3, #184]
    ldp w<bs0_2>, w<bs1_2>, [x3, #40]
    sub x<dbs_2>, x<bs1_2>, x<bs0_2>
    smlal v<u6>.2d, v<a>.2s, v2.2s
    smlal2 v<upper_6>.2d, v<a>.4s, v2.4s
    smlal v<delta_6>.2d, v<da>.2s, v<db_2>.2s
    smaddl x<us6>, w<as0>, w<bs0_2>, x<us6>
    smaddl x<vs6>, w<as1>, w<bs1_2>, x<vs6>
    smaddl x<ds6>, w<das>, w<dbs_2>, x<ds6>
    ldr d<da>, [x3, #224]
    ldp w<as0>, w<as1>, [x3, #80]
    sub x<das>, x<as1>, x<as0>
    smlal v<u7>.2d, v21.2s, v2.2s
    smlal2 v17.2d, v21.4s, v2.4s
    smlal v<delta_7>.2d, v<da>.2s, v<db_2>.2s
    smaddl x<us7>, w<as0>, w<bs0_2>, x<us7>
    smaddl x4, w<as1>, w<bs1_2>, x4
    smaddl x<ds7>, w<das>, w<dbs_2>, x<ds7>
    ldr d<db_1>, [x3, #168]
    ldp w<bs0_1>, w<bs1_1>, [x3, #24]
    sub x<dbs_1>, x<bs1_1>, x<bs0_1>
    smlal v<u6>.2d, v21.2s, v1.2s
    smlal2 v<upper_6>.2d, v21.4s, v1.4s
    smlal v<delta_6>.2d, v<da>.2s, v<db_1>.2s
    smaddl x<us6>, w<as0>, w<bs0_1>, x<us6>
    smaddl x<vs6>, w<as1>, w<bs1_1>, x<vs6>
    smaddl x<ds6>, w<das>, w<dbs_1>, x<ds6>
    ldr d<da>, [x3, #240]
    ldp w<as0>, w<as1>, [x3, #96]
    sub x<das>, x<as1>, x<as0>
    smlal v<u7>.2d, v22.2s, v1.2s
    smlal2 v17.2d, v22.4s, v1.4s
    smlal v<delta_7>.2d, v<da>.2s, v<db_1>.2s
    smaddl x<us7>, w<as0>, w<bs0_1>, x<us7>
    smaddl x4, w<as1>, w<bs1_1>, x4
    smaddl x<ds7>, w<das>, w<dbs_1>, x<ds7>
    ldr d<db_0>, [x3, #152]
    ldp w<bs0_0>, w<bs1_0>, [x3, #8]
    sub x<dbs_0>, x<bs1_0>, x<bs0_0>
    smlal v<u6>.2d, v22.2s, v0.2s
    smlal2 v<upper_6>.2d, v22.4s, v0.4s
    smlal v<delta_6>.2d, v<da>.2s, v<db_0>.2s
    smaddl x<us6>, w<as0>, w<bs0_0>, x<us6>
    smaddl x<vs6>, w<as1>, w<bs1_0>, x<vs6>
    smaddl x<ds6>, w<das>, w<dbs_0>, x<ds6>
    ldr q<a>, [x1, #112]
    ldr d<da>, [x3, #256]
    ldp w<as0>, w<as1>, [x3, #112]
    sub x<das>, x<as1>, x<as0>
    smlal v<u7>.2d, v<a>.2s, v0.2s
    smlal2 v17.2d, v<a>.4s, v0.4s
    smlal v<delta_7>.2d, v<da>.2s, v<db_0>.2s
    smaddl x<us7>, w<as0>, w<bs0_0>, x<us7>
    smaddl x4, w<as1>, w<bs1_0>, x4
    smaddl x<ds7>, w<das>, w<dbs_0>, x<ds7>
    add v<even>.2d, v<u6>.2d, v18.2d
    add v<odd>.2d, v<u6>.2d, v<upper_6>.2d
    sub v<odd>.2d, v<odd>.2d, v<delta_6>.2d
    stp q<even>, q<odd>, [x0, #192]
    add x<even_sum>, x<us6>, x6
    add x<odd_sum>, x<us6>, x<vs6>
    sub x<odd_sum>, x<odd_sum>, x<ds6>
    stp x<even_sum>, x<odd_sum>, [x5, #96]
    add v<even>.2d, v<u7>.2d, v<upper_6>.2d
    add v<odd>.2d, v<u7>.2d, v17.2d
    sub v<odd>.2d, v<odd>.2d, v<delta_7>.2d
    stp q<even>, q<odd>, [x0, #224]
    add x<even_sum>, x<us7>, x<vs6>
    add x<odd_sum>, x<us7>, x4
    sub x<odd_sum>, x<odd_sum>, x<ds7>
    stp x<even_sum>, x<odd_sum>, [x5, #112]
slothy_zone14_end:
slothy_zone15_begin:
    ldr q<a>, [x1, #0]
    ldr d<da>, [x3, #144]
    ldp w<as0>, w<as1>, [x3, #0]
    sub x<das>, x<as1>, x<as0>
    ldr d<db_8>, [x3, #280]
    ldp w<bs0_8>, w<bs1_8>, [x3, #136]
    sub x<dbs_8>, x<bs1_8>, x<bs0_8>
    smull v<u8>.2d, v<a>.2s, v16.2s
    smull2 v<upper_8>.2d, v<a>.4s, v16.4s
    smull v<delta_8>.2d, v<da>.2s, v<db_8>.2s
    smull x<us8>, w<as0>, w<bs0_8>
    smull x<vs8>, w<as1>, w<bs1_8>
    smull x<ds8>, w<das>, w<dbs_8>
    ldr q<a>, [x1, #16]
    ldr d<da>, [x3, #160]
    ldp w<as0>, w<as1>, [x3, #16]
    sub x<das>, x<as1>, x<as0>
    smull v<u9>.2d, v<a>.2s, v16.2s
    smull2 v18.2d, v<a>.4s, v16.4s
    smull v<delta_9>.2d, v<da>.2s, v<db_8>.2s
    smull x<us9>, w<as0>, w<bs0_8>
    smull x6, w<as1>, w<bs1_8>
    smull x<ds9>, w<das>, w<dbs_8>
    ldr d<db_7>, [x3, #264]
    ldp w<bs0_7>, w<bs1_7>, [x3, #120]
    sub x<dbs_7>, x<bs1_7>, x<bs0_7>
    smlal v<u8>.2d, v<a>.2s, v7.2s
    smlal2 v<upper_8>.2d, v<a>.4s, v7.4s
    smlal v<delta_8>.2d, v<da>.2s, v<db_7>.2s
    smaddl x<us8>, w<as0>, w<bs0_7>, x<us8>
    smaddl x<vs8>, w<as1>, w<bs1_7>, x<vs8>
    smaddl x<ds8>, w<das>, w<dbs_7>, x<ds8>
    ldr d<da>, [x3, #176]
    ldp w<as0>, w<as1>, [x3, #32]
    sub x<das>, x<as1>, x<as0>
    smlal v<u9>.2d, v19.2s, v7.2s
    smlal2 v18.2d, v19.4s, v7.4s
    smlal v<delta_9>.2d, v<da>.2s, v<db_7>.2s
    smaddl x<us9>, w<as0>, w<bs0_7>, x<us9>
    smaddl x6, w<as1>, w<bs1_7>, x6
    smaddl x<ds9>, w<das>, w<dbs_7>, x<ds9>
    ldr d<db_6>, [x3, #248]
    ldp w<bs0_6>, w<bs1_6>, [x3, #104]
    sub x<dbs_6>, x<bs1_6>, x<bs0_6>
    smlal v<u8>.2d, v19.2s, v6.2s
    smlal2 v<upper_8>.2d, v19.4s, v6.4s
    smlal v<delta_8>.2d, v<da>.2s, v<db_6>.2s
    smaddl x<us8>, w<as0>, w<bs0_6>, x<us8>
    smaddl x<vs8>, w<as1>, w<bs1_6>, x<vs8>
    smaddl x<ds8>, w<das>, w<dbs_6>, x<ds8>
    ldr d<da>, [x3, #192]
    ldp w<as0>, w<as1>, [x3, #48]
    sub x<das>, x<as1>, x<as0>
    smlal v<u9>.2d, v20.2s, v6.2s
    smlal2 v18.2d, v20.4s, v6.4s
    smlal v<delta_9>.2d, v<da>.2s, v<db_6>.2s
    smaddl x<us9>, w<as0>, w<bs0_6>, x<us9>
    smaddl x6, w<as1>, w<bs1_6>, x6
    smaddl x<ds9>, w<das>, w<dbs_6>, x<ds9>
    ldr d<db_5>, [x3, #232]
    ldp w<bs0_5>, w<bs1_5>, [x3, #88]
    sub x<dbs_5>, x<bs1_5>, x<bs0_5>
    smlal v<u8>.2d, v20.2s, v5.2s
    smlal2 v<upper_8>.2d, v20.4s, v5.4s
    smlal v<delta_8>.2d, v<da>.2s, v<db_5>.2s
    smaddl x<us8>, w<as0>, w<bs0_5>, x<us8>
    smaddl x<vs8>, w<as1>, w<bs1_5>, x<vs8>
    smaddl x<ds8>, w<das>, w<dbs_5>, x<ds8>
    ldr q<a>, [x1, #64]
    ldr d<da>, [x3, #208]
    ldp w<as0>, w<as1>, [x3, #64]
    sub x<das>, x<as1>, x<as0>
    smlal v<u9>.2d, v<a>.2s, v5.2s
    smlal2 v18.2d, v<a>.4s, v5.4s
    smlal v<delta_9>.2d, v<da>.2s, v<db_5>.2s
    smaddl x<us9>, w<as0>, w<bs0_5>, x<us9>
    smaddl x6, w<as1>, w<bs1_5>, x6
    smaddl x<ds9>, w<das>, w<dbs_5>, x<ds9>
    ldr d<db_4>, [x3, #216]
    ldp w<bs0_4>, w<bs1_4>, [x3, #72]
    sub x<dbs_4>, x<bs1_4>, x<bs0_4>
    smlal v<u8>.2d, v<a>.2s, v4.2s
    smlal2 v<upper_8>.2d, v<a>.4s, v4.4s
    smlal v<delta_8>.2d, v<da>.2s, v<db_4>.2s
    smaddl x<us8>, w<as0>, w<bs0_4>, x<us8>
    smaddl x<vs8>, w<as1>, w<bs1_4>, x<vs8>
    smaddl x<ds8>, w<das>, w<dbs_4>, x<ds8>
    ldr d<da>, [x3, #224]
    ldp w<as0>, w<as1>, [x3, #80]
    sub x<das>, x<as1>, x<as0>
    smlal v<u9>.2d, v21.2s, v4.2s
    smlal2 v18.2d, v21.4s, v4.4s
    smlal v<delta_9>.2d, v<da>.2s, v<db_4>.2s
    smaddl x<us9>, w<as0>, w<bs0_4>, x<us9>
    smaddl x6, w<as1>, w<bs1_4>, x6
    smaddl x<ds9>, w<das>, w<dbs_4>, x<ds9>
    ldr d<db_3>, [x3, #200]
    ldp w<bs0_3>, w<bs1_3>, [x3, #56]
    sub x<dbs_3>, x<bs1_3>, x<bs0_3>
    smlal v<u8>.2d, v21.2s, v3.2s
    smlal2 v<upper_8>.2d, v21.4s, v3.4s
    smlal v<delta_8>.2d, v<da>.2s, v<db_3>.2s
    smaddl x<us8>, w<as0>, w<bs0_3>, x<us8>
    smaddl x<vs8>, w<as1>, w<bs1_3>, x<vs8>
    smaddl x<ds8>, w<das>, w<dbs_3>, x<ds8>
    ldr d<da>, [x3, #240]
    ldp w<as0>, w<as1>, [x3, #96]
    sub x<das>, x<as1>, x<as0>
    smlal v<u9>.2d, v22.2s, v3.2s
    smlal2 v18.2d, v22.4s, v3.4s
    smlal v<delta_9>.2d, v<da>.2s, v<db_3>.2s
    smaddl x<us9>, w<as0>, w<bs0_3>, x<us9>
    smaddl x6, w<as1>, w<bs1_3>, x6
    smaddl x<ds9>, w<das>, w<dbs_3>, x<ds9>
    ldr d<db_2>, [x3, #184]
    ldp w<bs0_2>, w<bs1_2>, [x3, #40]
    sub x<dbs_2>, x<bs1_2>, x<bs0_2>
    smlal v<u8>.2d, v22.2s, v2.2s
    smlal2 v<upper_8>.2d, v22.4s, v2.4s
    smlal v<delta_8>.2d, v<da>.2s, v<db_2>.2s
    smaddl x<us8>, w<as0>, w<bs0_2>, x<us8>
    smaddl x<vs8>, w<as1>, w<bs1_2>, x<vs8>
    smaddl x<ds8>, w<das>, w<dbs_2>, x<ds8>
    ldr q<a>, [x1, #112]
    ldr d<da>, [x3, #256]
    ldp w<as0>, w<as1>, [x3, #112]
    sub x<das>, x<as1>, x<as0>
    smlal v<u9>.2d, v<a>.2s, v2.2s
    smlal2 v18.2d, v<a>.4s, v2.4s
    smlal v<delta_9>.2d, v<da>.2s, v<db_2>.2s
    smaddl x<us9>, w<as0>, w<bs0_2>, x<us9>
    smaddl x6, w<as1>, w<bs1_2>, x6
    smaddl x<ds9>, w<das>, w<dbs_2>, x<ds9>
    ldr d<db_1>, [x3, #168]
    ldp w<bs0_1>, w<bs1_1>, [x3, #24]
    sub x<dbs_1>, x<bs1_1>, x<bs0_1>
    smlal v<u8>.2d, v<a>.2s, v1.2s
    smlal2 v<upper_8>.2d, v<a>.4s, v1.4s
    smlal v<delta_8>.2d, v<da>.2s, v<db_1>.2s
    smaddl x<us8>, w<as0>, w<bs0_1>, x<us8>
    smaddl x<vs8>, w<as1>, w<bs1_1>, x<vs8>
    smaddl x<ds8>, w<das>, w<dbs_1>, x<ds8>
    ldr q<a>, [x1, #128]
    ldr d<da>, [x3, #272]
    ldp w<as0>, w<as1>, [x3, #128]
    sub x<das>, x<as1>, x<as0>
    smlal v<u9>.2d, v<a>.2s, v1.2s
    smlal2 v18.2d, v<a>.4s, v1.4s
    smlal v<delta_9>.2d, v<da>.2s, v<db_1>.2s
    smaddl x<us9>, w<as0>, w<bs0_1>, x<us9>
    smaddl x6, w<as1>, w<bs1_1>, x6
    smaddl x<ds9>, w<das>, w<dbs_1>, x<ds9>
    ldr d<db_0>, [x3, #152]
    ldp w<bs0_0>, w<bs1_0>, [x3, #8]
    sub x<dbs_0>, x<bs1_0>, x<bs0_0>
    smlal v<u8>.2d, v<a>.2s, v0.2s
    smlal2 v<upper_8>.2d, v<a>.4s, v0.4s
    smlal v<delta_8>.2d, v<da>.2s, v<db_0>.2s
    smaddl x<us8>, w<as0>, w<bs0_0>, x<us8>
    smaddl x<vs8>, w<as1>, w<bs1_0>, x<vs8>
    smaddl x<ds8>, w<das>, w<dbs_0>, x<ds8>
    add v<even>.2d, v<u8>.2d, v17.2d
    add v<odd>.2d, v<u8>.2d, v<upper_8>.2d
    sub v<odd>.2d, v<odd>.2d, v<delta_8>.2d
    stp q<even>, q<odd>, [x0, #256]
    add x<even_sum>, x<us8>, x4
    add x<odd_sum>, x<us8>, x<vs8>
    sub x<odd_sum>, x<odd_sum>, x<ds8>
    stp x<even_sum>, x<odd_sum>, [x5, #128]
    add v<even>.2d, v<u9>.2d, v<upper_8>.2d
    add v<odd>.2d, v<u9>.2d, v18.2d
    sub v<odd>.2d, v<odd>.2d, v<delta_9>.2d
    stp q<even>, q<odd>, [x0, #288]
    add x<even_sum>, x<us9>, x<vs8>
    add x<odd_sum>, x<us9>, x6
    sub x<odd_sum>, x<odd_sum>, x<ds9>
    stp x<even_sum>, x<odd_sum>, [x5, #144]
slothy_zone15_end:
slothy_zone16_begin:
    ldr d<da>, [x3, #176]
    ldp w<as0>, w<as1>, [x3, #32]
    sub x<das>, x<as1>, x<as0>
    ldr d<db_8>, [x3, #280]
    ldp w<bs0_8>, w<bs1_8>, [x3, #136]
    sub x<dbs_8>, x<bs1_8>, x<bs0_8>
    smull v<u10>.2d, v19.2s, v16.2s
    smull2 v<upper_10>.2d, v19.4s, v16.4s
    smull v<delta_10>.2d, v<da>.2s, v<db_8>.2s
    smull x<us10>, w<as0>, w<bs0_8>
    smull x<vs10>, w<as1>, w<bs1_8>
    smull x<ds10>, w<das>, w<dbs_8>
    ldr d<da>, [x3, #192]
    ldp w<as0>, w<as1>, [x3, #48]
    sub x<das>, x<as1>, x<as0>
    smull v<u11>.2d, v20.2s, v16.2s
    smull2 v17.2d, v20.4s, v16.4s
    smull v<delta_11>.2d, v<da>.2s, v<db_8>.2s
    smull x<us11>, w<as0>, w<bs0_8>
    smull x4, w<as1>, w<bs1_8>
    smull x<ds11>, w<das>, w<dbs_8>
    ldr d<db_7>, [x3, #264]
    ldp w<bs0_7>, w<bs1_7>, [x3, #120]
    sub x<dbs_7>, x<bs1_7>, x<bs0_7>
    smlal v<u10>.2d, v20.2s, v7.2s
    smlal2 v<upper_10>.2d, v20.4s, v7.4s
    smlal v<delta_10>.2d, v<da>.2s, v<db_7>.2s
    smaddl x<us10>, w<as0>, w<bs0_7>, x<us10>
    smaddl x<vs10>, w<as1>, w<bs1_7>, x<vs10>
    smaddl x<ds10>, w<das>, w<dbs_7>, x<ds10>
    ldr q<a>, [x1, #64]
    ldr d<da>, [x3, #208]
    ldp w<as0>, w<as1>, [x3, #64]
    sub x<das>, x<as1>, x<as0>
    smlal v<u11>.2d, v<a>.2s, v7.2s
    smlal2 v17.2d, v<a>.4s, v7.4s
    smlal v<delta_11>.2d, v<da>.2s, v<db_7>.2s
    smaddl x<us11>, w<as0>, w<bs0_7>, x<us11>
    smaddl x4, w<as1>, w<bs1_7>, x4
    smaddl x<ds11>, w<das>, w<dbs_7>, x<ds11>
    ldr d<db_6>, [x3, #248]
    ldp w<bs0_6>, w<bs1_6>, [x3, #104]
    sub x<dbs_6>, x<bs1_6>, x<bs0_6>
    smlal v<u10>.2d, v<a>.2s, v6.2s
    smlal2 v<upper_10>.2d, v<a>.4s, v6.4s
    smlal v<delta_10>.2d, v<da>.2s, v<db_6>.2s
    smaddl x<us10>, w<as0>, w<bs0_6>, x<us10>
    smaddl x<vs10>, w<as1>, w<bs1_6>, x<vs10>
    smaddl x<ds10>, w<das>, w<dbs_6>, x<ds10>
    ldr d<da>, [x3, #224]
    ldp w<as0>, w<as1>, [x3, #80]
    sub x<das>, x<as1>, x<as0>
    smlal v<u11>.2d, v21.2s, v6.2s
    smlal2 v17.2d, v21.4s, v6.4s
    smlal v<delta_11>.2d, v<da>.2s, v<db_6>.2s
    smaddl x<us11>, w<as0>, w<bs0_6>, x<us11>
    smaddl x4, w<as1>, w<bs1_6>, x4
    smaddl x<ds11>, w<das>, w<dbs_6>, x<ds11>
    ldr d<db_5>, [x3, #232]
    ldp w<bs0_5>, w<bs1_5>, [x3, #88]
    sub x<dbs_5>, x<bs1_5>, x<bs0_5>
    smlal v<u10>.2d, v21.2s, v5.2s
    smlal2 v<upper_10>.2d, v21.4s, v5.4s
    smlal v<delta_10>.2d, v<da>.2s, v<db_5>.2s
    smaddl x<us10>, w<as0>, w<bs0_5>, x<us10>
    smaddl x<vs10>, w<as1>, w<bs1_5>, x<vs10>
    smaddl x<ds10>, w<das>, w<dbs_5>, x<ds10>
    ldr d<da>, [x3, #240]
    ldp w<as0>, w<as1>, [x3, #96]
    sub x<das>, x<as1>, x<as0>
    smlal v<u11>.2d, v22.2s, v5.2s
    smlal2 v17.2d, v22.4s, v5.4s
    smlal v<delta_11>.2d, v<da>.2s, v<db_5>.2s
    smaddl x<us11>, w<as0>, w<bs0_5>, x<us11>
    smaddl x4, w<as1>, w<bs1_5>, x4
    smaddl x<ds11>, w<das>, w<dbs_5>, x<ds11>
    ldr d<db_4>, [x3, #216]
    ldp w<bs0_4>, w<bs1_4>, [x3, #72]
    sub x<dbs_4>, x<bs1_4>, x<bs0_4>
    smlal v<u10>.2d, v22.2s, v4.2s
    smlal2 v<upper_10>.2d, v22.4s, v4.4s
    smlal v<delta_10>.2d, v<da>.2s, v<db_4>.2s
    smaddl x<us10>, w<as0>, w<bs0_4>, x<us10>
    smaddl x<vs10>, w<as1>, w<bs1_4>, x<vs10>
    smaddl x<ds10>, w<das>, w<dbs_4>, x<ds10>
    ldr q<a>, [x1, #112]
    ldr d<da>, [x3, #256]
    ldp w<as0>, w<as1>, [x3, #112]
    sub x<das>, x<as1>, x<as0>
    smlal v<u11>.2d, v<a>.2s, v4.2s
    smlal2 v17.2d, v<a>.4s, v4.4s
    smlal v<delta_11>.2d, v<da>.2s, v<db_4>.2s
    smaddl x<us11>, w<as0>, w<bs0_4>, x<us11>
    smaddl x4, w<as1>, w<bs1_4>, x4
    smaddl x<ds11>, w<das>, w<dbs_4>, x<ds11>
    ldr d<db_3>, [x3, #200]
    ldp w<bs0_3>, w<bs1_3>, [x3, #56]
    sub x<dbs_3>, x<bs1_3>, x<bs0_3>
    smlal v<u10>.2d, v<a>.2s, v3.2s
    smlal2 v<upper_10>.2d, v<a>.4s, v3.4s
    smlal v<delta_10>.2d, v<da>.2s, v<db_3>.2s
    smaddl x<us10>, w<as0>, w<bs0_3>, x<us10>
    smaddl x<vs10>, w<as1>, w<bs1_3>, x<vs10>
    smaddl x<ds10>, w<das>, w<dbs_3>, x<ds10>
    ldr q<a>, [x1, #128]
    ldr d<da>, [x3, #272]
    ldp w<as0>, w<as1>, [x3, #128]
    sub x<das>, x<as1>, x<as0>
    smlal v<u11>.2d, v<a>.2s, v3.2s
    smlal2 v17.2d, v<a>.4s, v3.4s
    smlal v<delta_11>.2d, v<da>.2s, v<db_3>.2s
    smaddl x<us11>, w<as0>, w<bs0_3>, x<us11>
    smaddl x4, w<as1>, w<bs1_3>, x4
    smaddl x<ds11>, w<das>, w<dbs_3>, x<ds11>
    ldr d<db_2>, [x3, #184]
    ldp w<bs0_2>, w<bs1_2>, [x3, #40]
    sub x<dbs_2>, x<bs1_2>, x<bs0_2>
    smlal v<u10>.2d, v<a>.2s, v2.2s
    smlal2 v<upper_10>.2d, v<a>.4s, v2.4s
    smlal v<delta_10>.2d, v<da>.2s, v<db_2>.2s
    smaddl x<us10>, w<as0>, w<bs0_2>, x<us10>
    smaddl x<vs10>, w<as1>, w<bs1_2>, x<vs10>
    smaddl x<ds10>, w<das>, w<dbs_2>, x<ds10>
    add v<even>.2d, v<u10>.2d, v18.2d
    add v<odd>.2d, v<u10>.2d, v<upper_10>.2d
    sub v<odd>.2d, v<odd>.2d, v<delta_10>.2d
    stp q<even>, q<odd>, [x0, #320]
    add x<even_sum>, x<us10>, x6
    add x<odd_sum>, x<us10>, x<vs10>
    sub x<odd_sum>, x<odd_sum>, x<ds10>
    stp x<even_sum>, x<odd_sum>, [x5, #160]
    add v<even>.2d, v<u11>.2d, v<upper_10>.2d
    add v<odd>.2d, v<u11>.2d, v17.2d
    sub v<odd>.2d, v<odd>.2d, v<delta_11>.2d
    stp q<even>, q<odd>, [x0, #352]
    add x<even_sum>, x<us11>, x<vs10>
    add x<odd_sum>, x<us11>, x4
    sub x<odd_sum>, x<odd_sum>, x<ds11>
    stp x<even_sum>, x<odd_sum>, [x5, #176]
slothy_zone16_end:
slothy_zone17_begin:
    ldr q<a>, [x1, #64]
    ldr d<da>, [x3, #208]
    ldp w<as0>, w<as1>, [x3, #64]
    sub x<das>, x<as1>, x<as0>
    ldr d<db_8>, [x3, #280]
    ldp w<bs0_8>, w<bs1_8>, [x3, #136]
    sub x<dbs_8>, x<bs1_8>, x<bs0_8>
    smull v<u12>.2d, v<a>.2s, v16.2s
    smull2 v<upper_12>.2d, v<a>.4s, v16.4s
    smull v<delta_12>.2d, v<da>.2s, v<db_8>.2s
    smull x<us12>, w<as0>, w<bs0_8>
    smull x<vs12>, w<as1>, w<bs1_8>
    smull x<ds12>, w<das>, w<dbs_8>
    ldr d<da>, [x3, #224]
    ldp w<as0>, w<as1>, [x3, #80]
    sub x<das>, x<as1>, x<as0>
    smull v<u13>.2d, v21.2s, v16.2s
    smull2 v18.2d, v21.4s, v16.4s
    smull v<delta_13>.2d, v<da>.2s, v<db_8>.2s
    smull x<us13>, w<as0>, w<bs0_8>
    smull x6, w<as1>, w<bs1_8>
    smull x<ds13>, w<das>, w<dbs_8>
    ldr d<db_7>, [x3, #264]
    ldp w<bs0_7>, w<bs1_7>, [x3, #120]
    sub x<dbs_7>, x<bs1_7>, x<bs0_7>
    smlal v<u12>.2d, v21.2s, v7.2s
    smlal2 v<upper_12>.2d, v21.4s, v7.4s
    smlal v<delta_12>.2d, v<da>.2s, v<db_7>.2s
    smaddl x<us12>, w<as0>, w<bs0_7>, x<us12>
    smaddl x<vs12>, w<as1>, w<bs1_7>, x<vs12>
    smaddl x<ds12>, w<das>, w<dbs_7>, x<ds12>
    ldr d<da>, [x3, #240]
    ldp w<as0>, w<as1>, [x3, #96]
    sub x<das>, x<as1>, x<as0>
    smlal v<u13>.2d, v22.2s, v7.2s
    smlal2 v18.2d, v22.4s, v7.4s
    smlal v<delta_13>.2d, v<da>.2s, v<db_7>.2s
    smaddl x<us13>, w<as0>, w<bs0_7>, x<us13>
    smaddl x6, w<as1>, w<bs1_7>, x6
    smaddl x<ds13>, w<das>, w<dbs_7>, x<ds13>
    ldr d<db_6>, [x3, #248]
    ldp w<bs0_6>, w<bs1_6>, [x3, #104]
    sub x<dbs_6>, x<bs1_6>, x<bs0_6>
    smlal v<u12>.2d, v22.2s, v6.2s
    smlal2 v<upper_12>.2d, v22.4s, v6.4s
    smlal v<delta_12>.2d, v<da>.2s, v<db_6>.2s
    smaddl x<us12>, w<as0>, w<bs0_6>, x<us12>
    smaddl x<vs12>, w<as1>, w<bs1_6>, x<vs12>
    smaddl x<ds12>, w<das>, w<dbs_6>, x<ds12>
    ldr q<a>, [x1, #112]
    ldr d<da>, [x3, #256]
    ldp w<as0>, w<as1>, [x3, #112]
    sub x<das>, x<as1>, x<as0>
    smlal v<u13>.2d, v<a>.2s, v6.2s
    smlal2 v18.2d, v<a>.4s, v6.4s
    smlal v<delta_13>.2d, v<da>.2s, v<db_6>.2s
    smaddl x<us13>, w<as0>, w<bs0_6>, x<us13>
    smaddl x6, w<as1>, w<bs1_6>, x6
    smaddl x<ds13>, w<das>, w<dbs_6>, x<ds13>
    ldr d<db_5>, [x3, #232]
    ldp w<bs0_5>, w<bs1_5>, [x3, #88]
    sub x<dbs_5>, x<bs1_5>, x<bs0_5>
    smlal v<u12>.2d, v<a>.2s, v5.2s
    smlal2 v<upper_12>.2d, v<a>.4s, v5.4s
    smlal v<delta_12>.2d, v<da>.2s, v<db_5>.2s
    smaddl x<us12>, w<as0>, w<bs0_5>, x<us12>
    smaddl x<vs12>, w<as1>, w<bs1_5>, x<vs12>
    smaddl x<ds12>, w<das>, w<dbs_5>, x<ds12>
    ldr q<a>, [x1, #128]
    ldr d<da>, [x3, #272]
    ldp w<as0>, w<as1>, [x3, #128]
    sub x<das>, x<as1>, x<as0>
    smlal v<u13>.2d, v<a>.2s, v5.2s
    smlal2 v18.2d, v<a>.4s, v5.4s
    smlal v<delta_13>.2d, v<da>.2s, v<db_5>.2s
    smaddl x<us13>, w<as0>, w<bs0_5>, x<us13>
    smaddl x6, w<as1>, w<bs1_5>, x6
    smaddl x<ds13>, w<das>, w<dbs_5>, x<ds13>
    ldr d<db_4>, [x3, #216]
    ldp w<bs0_4>, w<bs1_4>, [x3, #72]
    sub x<dbs_4>, x<bs1_4>, x<bs0_4>
    smlal v<u12>.2d, v<a>.2s, v4.2s
    smlal2 v<upper_12>.2d, v<a>.4s, v4.4s
    smlal v<delta_12>.2d, v<da>.2s, v<db_4>.2s
    smaddl x<us12>, w<as0>, w<bs0_4>, x<us12>
    smaddl x<vs12>, w<as1>, w<bs1_4>, x<vs12>
    smaddl x<ds12>, w<das>, w<dbs_4>, x<ds12>
    add v<even>.2d, v<u12>.2d, v17.2d
    add v<odd>.2d, v<u12>.2d, v<upper_12>.2d
    sub v<odd>.2d, v<odd>.2d, v<delta_12>.2d
    stp q<even>, q<odd>, [x0, #384]
    add x<even_sum>, x<us12>, x4
    add x<odd_sum>, x<us12>, x<vs12>
    sub x<odd_sum>, x<odd_sum>, x<ds12>
    stp x<even_sum>, x<odd_sum>, [x5, #192]
    add v<even>.2d, v<u13>.2d, v<upper_12>.2d
    add v<odd>.2d, v<u13>.2d, v18.2d
    sub v<odd>.2d, v<odd>.2d, v<delta_13>.2d
    stp q<even>, q<odd>, [x0, #416]
    add x<even_sum>, x<us13>, x<vs12>
    add x<odd_sum>, x<us13>, x6
    sub x<odd_sum>, x<odd_sum>, x<ds13>
    stp x<even_sum>, x<odd_sum>, [x5, #208]
slothy_zone17_end:
slothy_zone18_begin:
    ldr d<da>, [x3, #240]
    ldp w<as0>, w<as1>, [x3, #96]
    sub x<das>, x<as1>, x<as0>
    ldr d<db_8>, [x3, #280]
    ldp w<bs0_8>, w<bs1_8>, [x3, #136]
    sub x<dbs_8>, x<bs1_8>, x<bs0_8>
    smull v<u14>.2d, v22.2s, v16.2s
    smull2 v<upper_14>.2d, v22.4s, v16.4s
    smull v<delta_14>.2d, v<da>.2s, v<db_8>.2s
    smull x<us14>, w<as0>, w<bs0_8>
    smull x<vs14>, w<as1>, w<bs1_8>
    smull x<ds14>, w<das>, w<dbs_8>
    ldr q<a>, [x1, #112]
    ldr d<da>, [x3, #256]
    ldp w<as0>, w<as1>, [x3, #112]
    sub x<das>, x<as1>, x<as0>
    smull v<u15>.2d, v<a>.2s, v16.2s
    smull2 v17.2d, v<a>.4s, v16.4s
    smull v<delta_15>.2d, v<da>.2s, v<db_8>.2s
    smull x<us15>, w<as0>, w<bs0_8>
    smull x4, w<as1>, w<bs1_8>
    smull x<ds15>, w<das>, w<dbs_8>
    ldr d<db_7>, [x3, #264]
    ldp w<bs0_7>, w<bs1_7>, [x3, #120]
    sub x<dbs_7>, x<bs1_7>, x<bs0_7>
    smlal v<u14>.2d, v<a>.2s, v7.2s
    smlal2 v<upper_14>.2d, v<a>.4s, v7.4s
    smlal v<delta_14>.2d, v<da>.2s, v<db_7>.2s
    smaddl x<us14>, w<as0>, w<bs0_7>, x<us14>
    smaddl x<vs14>, w<as1>, w<bs1_7>, x<vs14>
    smaddl x<ds14>, w<das>, w<dbs_7>, x<ds14>
    ldr q<a>, [x1, #128]
    ldr d<da>, [x3, #272]
    ldp w<as0>, w<as1>, [x3, #128]
    sub x<das>, x<as1>, x<as0>
    smlal v<u15>.2d, v<a>.2s, v7.2s
    smlal2 v17.2d, v<a>.4s, v7.4s
    smlal v<delta_15>.2d, v<da>.2s, v<db_7>.2s
    smaddl x<us15>, w<as0>, w<bs0_7>, x<us15>
    smaddl x4, w<as1>, w<bs1_7>, x4
    smaddl x<ds15>, w<das>, w<dbs_7>, x<ds15>
    ldr d<db_6>, [x3, #248]
    ldp w<bs0_6>, w<bs1_6>, [x3, #104]
    sub x<dbs_6>, x<bs1_6>, x<bs0_6>
    smlal v<u14>.2d, v<a>.2s, v6.2s
    smlal2 v<upper_14>.2d, v<a>.4s, v6.4s
    smlal v<delta_14>.2d, v<da>.2s, v<db_6>.2s
    smaddl x<us14>, w<as0>, w<bs0_6>, x<us14>
    smaddl x<vs14>, w<as1>, w<bs1_6>, x<vs14>
    smaddl x<ds14>, w<das>, w<dbs_6>, x<ds14>
    add v<even>.2d, v<u14>.2d, v18.2d
    add v<odd>.2d, v<u14>.2d, v<upper_14>.2d
    sub v<odd>.2d, v<odd>.2d, v<delta_14>.2d
    stp q<even>, q<odd>, [x0, #448]
    add x<even_sum>, x<us14>, x6
    add x<odd_sum>, x<us14>, x<vs14>
    sub x<odd_sum>, x<odd_sum>, x<ds14>
    stp x<even_sum>, x<odd_sum>, [x5, #224]
    add v<even>.2d, v<u15>.2d, v<upper_14>.2d
    add v<odd>.2d, v<u15>.2d, v17.2d
    sub v<odd>.2d, v<odd>.2d, v<delta_15>.2d
    stp q<even>, q<odd>, [x0, #480]
    add x<even_sum>, x<us15>, x<vs14>
    add x<odd_sum>, x<us15>, x4
    sub x<odd_sum>, x<odd_sum>, x<ds15>
    stp x<even_sum>, x<odd_sum>, [x5, #240]
slothy_zone18_end:
slothy_zone19_begin:
    ldr q<a>, [x1, #128]
    ldr d<da>, [x3, #272]
    ldp w<as0>, w<as1>, [x3, #128]
    sub x<das>, x<as1>, x<as0>
    ldr d<db_8>, [x3, #280]
    ldp w<bs0_8>, w<bs1_8>, [x3, #136]
    sub x<dbs_8>, x<bs1_8>, x<bs0_8>
    smull v<u16>.2d, v<a>.2s, v16.2s
    smull2 v18.2d, v<a>.4s, v16.4s
    smull v<delta_16>.2d, v<da>.2s, v<db_8>.2s
    smull x<us16>, w<as0>, w<bs0_8>
    smull x6, w<as1>, w<bs1_8>
    smull x<ds16>, w<das>, w<dbs_8>
    add v<even>.2d, v<u16>.2d, v17.2d
    add v<odd>.2d, v<u16>.2d, v18.2d
    sub v<odd>.2d, v<odd>.2d, v<delta_16>.2d
    stp q<even>, q<odd>, [x0, #512]
    add x<even_sum>, x<us16>, x4
    add x<odd_sum>, x<us16>, x6
    sub x<odd_sum>, x<odd_sum>, x<ds16>
    stp x<even_sum>, x<odd_sum>, [x5, #256]
slothy_zone19_end:
    str q18, [x0, #544]
    str x6, [x5, #272]
    add sp, sp, #288
    ret
.size .Lwk_fused_short9, .-.Lwk_fused_short9
