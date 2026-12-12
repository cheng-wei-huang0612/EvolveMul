// @id: mull_16384bits__25
// @tags: karatsuba, coefficient-domain, short9, grouped-projection, raw-edges, paired-stores, resident-cache, fixed-leaf-schedule, batched-carry, compact-diagonal-pack, compact-carry-pack, centered-s-projection, positive-outer-grids, overlap-eight, continuous-carry, short9-three-degree-tiles, child-tail-cursors, child-frame-reuse, biased-overlap
// @parent: mull_16384bits__24
// @note: Seed two overlap borrows using a compensated low-word adjustment.
// @wide-recipe: positive-outer-grids __24.sym.s 8b33676913e2eadc9a428f2eb4e98b503c27857d8039d0b7d3f9f2be3ff82302 preserved-head overlap-eight continuous-carry short9-three-degree-tiles child-tail-cursors child-frame-reuse biased-overlap
// @region-live-gprs: x3, x4, x5, x6, x7, x8, x9, x10, x11, x12
// Source parent: mull/16384bits/sym/__24.sym.s; SHA-256: 8b33676913e2eadc9a428f2eb4e98b503c27857d8039d0b7d3f9f2be3ff82302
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
    stp x28, x29, [sp, #-16]!
    stp d8, d9, [sp, #-64]!
    stp d10, d11, [sp, #16]
    stp d12, d13, [sp, #32]
    stp d14, d15, [sp, #48]
    mov x19, x0
    mov x20, x1
    mov x21, x2
    sub sp, sp, #4096
    sub sp, sp, #2048
    mov x24, sp
    sub sp, sp, #3, lsl #12
    sub sp, sp, #1392
    sub sp, sp, #2304
    mov x25, sp
    add x28, x25, #3, lsl #12
    add x28, x28, #2416
    mov x0, x24
    add x1, x25, #1152
    add x2, x24, #576
    add x3, x25, #1872
    mov x4, x20
    mov x5, x21
    mov x6, xzr
    mov x7, xzr
    bl .Lwide16384_pinned8192_wk_pack_pair
    add x26, x24, #2304
    mov x0, x19
    mov x1, x20
    mov x2, x21
    mov x3, x24
    mov x4, x25
    bl .Lwide16384_pinned8192_begin
    add x0, x19, #0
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
    add x6, x24, #1152
    bl .Lwide16384_pinned8192_finish_carry_and_pack
    add x7, x27, x0
    add x7, x7, x1
    add x3, x19, #1536
    mov x8, #512
    bl .Lwide16384_pinned8192_finish_wide_fused_tail
    add x26, x24, #3456
    add x0, x19, #2048
    add x1, x20, #1024
    add x2, x21, #1024
    add x3, x24, #1152
    mov x4, x25
    bl .Lwide16384_pinned8192_begin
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
    mov x4, x24
    add x5, x24, #1152
    mov x6, x24
    bl .Lpositive_outer
    add x7, x27, x0
    add x7, x7, x1
    add x3, x19, #3584
    mov x8, #512
    bl .Lwide16384_pinned8192_finish_wide_fused_tail
    add x22, x24, #1152
    mov x0, x22
    add x1, x24, #2304
    add x2, x24, #3456
    mov x3, x24
    mov x4, x25
    bl .Lpositive_begin
    mov x20, x0
    mov x26, x1
    mov x0, x22
    bl .Lwide16384_pinned8192_finish_difference_prepare
    add x14, x0, x20
    add x27, x1, x20
    add x27, x27, x26
    add x0, x22, #512
    add x1, x25, #2, lsl #12
    add x1, x1, #2032
    add x2, x25, #3, lsl #12
    add x2, x2, #240
    mov x3, x25
    bl .Lwide16384_pinned8192_finish_difference_stream_carry
    add x7, x27, x0
    add x7, x7, x1
    add x3, x22, #1536
    mov x8, #512
    bl .Lwide16384_pinned8192_finish_wide_fused_tail
    add x4, x26, x7
    mov x0, x19
    add x1, x19, #2048
    mov x2, x22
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
    ldp x28, x29, [sp], #16
    ldp x27, x30, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #80
    ret
.size mul16384, .-mul16384
.p2align 4

.Lwide_recombine:
    mov x6, x4
    mov x4, x2
    mov x2, x1
    mov x1, x3
    mov x3, x8
    mov x12, x8
    ldr x5, [x2, #1024]
    cmn x5, #1
    cset x7, cs
    cset x9, cc
    mov x8, #1
.Lwide_bias_low:
slothy_zone2_begin:
    ldp x13, x14, [x1, #0]
    ldp x15, x16, [x1, #16]
    ldp x17, x19, [x1, #32]
    ldp x20, x21, [x1, #48]
    ldp x22, x23, [x2, #0]
    ldp x24, x25, [x2, #16]
    ldp x26, x27, [x2, #32]
    ldp x28, x29, [x2, #48]
    cmp x7, #1
    sbcs x13, x13, x22
    sbcs x14, x14, x23
    sbcs x15, x15, x24
    sbcs x16, x16, x25
    sbcs x17, x17, x26
    sbcs x19, x19, x27
    sbcs x20, x20, x28
    sbcs x21, x21, x29
    cset x7, cs
    ldp x22, x23, [x0, #0]
    ldp x24, x25, [x0, #16]
    ldp x26, x27, [x0, #32]
    ldp x28, x29, [x0, #48]
    cmp x8, #1
    sbcs x22, x13, x22
    sbcs x23, x14, x23
    sbcs x24, x15, x24
    sbcs x25, x16, x25
    sbcs x26, x17, x26
    sbcs x27, x19, x27
    sbcs x28, x20, x28
    sbcs x29, x21, x29
    cset x8, cs
    stp x13, x14, [x2, #0]
    stp x15, x16, [x2, #16]
    stp x17, x19, [x2, #32]
    stp x20, x21, [x2, #48]
    cmp x9, #1
    ldp x10, x11, [x4, #0]
    adcs x22, x22, x10
    adcs x23, x23, x11
    ldp x10, x11, [x4, #16]
    adcs x24, x24, x10
    adcs x25, x25, x11
    ldp x10, x11, [x4, #32]
    adcs x26, x26, x10
    adcs x27, x27, x11
    ldp x10, x11, [x4, #48]
    adcs x28, x28, x10
    adcs x29, x29, x11
    cset x9, cs
    stp x22, x23, [x1, #0]
    stp x24, x25, [x1, #16]
    stp x26, x27, [x1, #32]
    stp x28, x29, [x1, #48]
slothy_zone2_end:
    add x0, x0, #64
    add x1, x1, #64
    add x2, x2, #64
    add x4, x4, #64
    sub x12, x12, #64
    cbnz x12, .Lwide_bias_low
    sub x6, x6, x7
    add x6, x6, #1
    add x8, x8, x7
    add x8, x8, x9
    sub x8, x8, #2
    cmn x5, #1
    cset x10, cc
    sub x8, x8, x10
    cmn x8, #2
    cset x10, lt
    cmp x8, #0
    cset x11, gt
    sub x10, x10, x11
    add x8, x8, x10
    sub x6, x6, x10
    add x10, x5, x10
    sub x2, x2, x3
    mov x5, x4
    mov x12, x3
    add x3, x2, x3
    str x10, [x3, #0]
    cmn x8, #1
    cset x9, ge
    cset x8, gt
.Lwide_bias_high:
slothy_zone41_begin:
    cmp x9, #1
    ldp x13, x14, [x5, #0]
    ldp x10, x11, [x2, #0]
    sbcs x13, x13, x10
    sbcs x14, x14, x11
    ldp x15, x16, [x5, #16]
    ldp x10, x11, [x2, #16]
    sbcs x15, x15, x10
    sbcs x16, x16, x11
    ldp x17, x19, [x5, #32]
    ldp x10, x11, [x2, #32]
    sbcs x17, x17, x10
    sbcs x19, x19, x11
    ldp x20, x21, [x5, #48]
    ldp x10, x11, [x2, #48]
    sbcs x20, x20, x10
    sbcs x21, x21, x11
    ldp x22, x23, [x5, #64]
    ldp x10, x11, [x2, #64]
    sbcs x22, x22, x10
    sbcs x23, x23, x11
    ldp x24, x25, [x5, #80]
    ldp x10, x11, [x2, #80]
    sbcs x24, x24, x10
    sbcs x25, x25, x11
    ldp x26, x27, [x5, #96]
    ldp x10, x11, [x2, #96]
    sbcs x26, x26, x10
    sbcs x27, x27, x11
    ldp x28, x29, [x5, #112]
    ldp x10, x11, [x2, #112]
    sbcs x28, x28, x10
    sbcs x29, x29, x11
    cset x9, cs
    cmp x8, #1
    ldp x10, x11, [x3, #0]
    sbcs x13, x13, x10
    sbcs x14, x14, x11
    stp x13, x14, [x2, #0]
    ldp x10, x11, [x3, #16]
    sbcs x15, x15, x10
    sbcs x16, x16, x11
    stp x15, x16, [x2, #16]
    ldp x10, x11, [x3, #32]
    sbcs x17, x17, x10
    sbcs x19, x19, x11
    stp x17, x19, [x2, #32]
    ldp x10, x11, [x3, #48]
    sbcs x20, x20, x10
    sbcs x21, x21, x11
    stp x20, x21, [x2, #48]
    ldp x10, x11, [x3, #64]
    sbcs x22, x22, x10
    sbcs x23, x23, x11
    stp x22, x23, [x2, #64]
    ldp x10, x11, [x3, #80]
    sbcs x24, x24, x10
    sbcs x25, x25, x11
    stp x24, x25, [x2, #80]
    ldp x10, x11, [x3, #96]
    sbcs x26, x26, x10
    sbcs x27, x27, x11
    stp x26, x27, [x2, #96]
    ldp x10, x11, [x3, #112]
    sbcs x28, x28, x10
    sbcs x29, x29, x11
    stp x28, x29, [x2, #112]
    cset x8, cs
slothy_zone41_end:
    add x2, x2, #128
    add x3, x3, #128
    add x5, x5, #128
    sub x12, x12, #128
    cbnz x12, .Lwide_bias_high
    add x8, x8, x9
    add x8, x8, x6
    sub x8, x8, #2
    mov x0, x2
    sub x3, x3, x2
    asr x7, x8, #63
slothy_zone3_begin:
    ldp x<word0>, x<word1>, [x0, #0]
    ldp x<word2>, x<word3>, [x0, #16]
    adds x<word0>, x<word0>, x8
    adcs x<word1>, x<word1>, x7
    adcs x<word2>, x<word2>, x7
    adcs x<word3>, x<word3>, x7
    stp x<word0>, x<word1>, [x0, #0]
    stp x<word2>, x<word3>, [x0, #16]
    ldp x<word0>, x<word1>, [x0, #32]
    ldp x<word2>, x<word3>, [x0, #48]
    adcs x<word0>, x<word0>, x7
    adcs x<word1>, x<word1>, x7
    adcs x<word2>, x<word2>, x7
    adcs x<word3>, x<word3>, x7
    stp x<word0>, x<word1>, [x0, #32]
    stp x<word2>, x<word3>, [x0, #48]
slothy_zone3_end:
    add x0, x0, #64
    sub x3, x3, #64
.Lwide_bias_normal:
slothy_zone4_begin:
    ldp x<word0>, x<word1>, [x0, #0]
    ldp x<word2>, x<word3>, [x0, #16]
    adcs x<word0>, x<word0>, x7
    adcs x<word1>, x<word1>, x7
    adcs x<word2>, x<word2>, x7
    adcs x<word3>, x<word3>, x7
    stp x<word0>, x<word1>, [x0, #0]
    stp x<word2>, x<word3>, [x0, #16]
    ldp x<word0>, x<word1>, [x0, #32]
    ldp x<word2>, x<word3>, [x0, #48]
    adcs x<word0>, x<word0>, x7
    adcs x<word1>, x<word1>, x7
    adcs x<word2>, x<word2>, x7
    adcs x<word3>, x<word3>, x7
    stp x<word0>, x<word1>, [x0, #32]
    stp x<word2>, x<word3>, [x0, #48]
slothy_zone4_end:
    add x0, x0, #64
    sub x3, x3, #64
    cbnz x3, .Lwide_bias_normal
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
    mov x1, x26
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
    stp x19, x20, [sp, #-96]!
    stp x21, x22, [sp, #16]
    stp x23, x30, [sp, #32]
    stp x24, x26, [sp, #48]
    stp x27, x25, [sp, #64]
    str x28, [sp, #80]
    mov x22, x0
    mov x23, x1
    add x1, x23, #0
    add x2, x23, #576
    add x0, x22, #2592
    str xzr, [x0, #840]
    sub x3, x28, #1008
    bl .Lwide16384_pinned8192_wk_fused_short9
    add x1, x23, #144
    add x2, x23, #720
    add x0, x22, #3440
    str xzr, [x0, #840]
    sub x3, x28, #720
    bl .Lwide16384_pinned8192_wk_fused_short9
    add x1, x22, #1152
    add x2, x22, #1872
    add x0, x22, #1, lsl #12
    add x0, x0, #192
    str xzr, [x0, #840]
    add x3, x28, #144
    bl .Lwide16384_pinned8192_wk_fused_short9
    add x1, x23, #288
    add x2, x23, #864
    add x0, x22, #1, lsl #12
    add x0, x0, #1040
    str xzr, [x0, #840]
    sub x3, x28, #432
    bl .Lwide16384_pinned8192_wk_fused_short9
    add x1, x23, #432
    add x2, x23, #1008
    add x0, x22, #1, lsl #12
    add x0, x0, #1888
    str xzr, [x0, #840]
    sub x3, x28, #144
    bl .Lwide16384_pinned8192_wk_fused_short9
    add x1, x22, #1296
    add x2, x22, #2016
    add x0, x22, #1, lsl #12
    add x0, x0, #2736
    str xzr, [x0, #840]
    add x3, x28, #432
    bl .Lwide16384_pinned8192_wk_fused_short9
    add x1, x22, #1440
    add x2, x22, #2160
    add x0, x22, #1, lsl #12
    add x0, x0, #3584
    str xzr, [x0, #840]
    add x3, x28, #720
    bl .Lwide16384_pinned8192_wk_fused_short9
    add x1, x22, #1584
    add x2, x22, #2304
    add x0, x22, #2, lsl #12
    add x0, x0, #336
    str xzr, [x0, #840]
    add x3, x28, #1008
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
    ldr x28, [sp, #80]
    ldp x27, x25, [sp, #64]
    ldp x24, x26, [sp, #48]
    ldp x23, x30, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #96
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
    mov x13, x28
    mov w15, #2
    ldur d16, [x1, #0]
    ldur d30, [x2, #0]
    zip1 v16.2d, v16.2d, v30.2d
    shl v29.2d, v16.2d, #3
.Lwide16384_pinned8192_wk_pack_pair_columns:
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
    stp q8, q12, [x13, #-1024]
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
    stp q9, q13, [x13, #-736]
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
    stp q10, q14, [x13, #-448]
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
    stp q11, q15, [x13, #-160]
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
    stp q21, q22, [x13, #128]
    sub v21.4s, v11.4s, v10.4s
    sub v22.4s, v15.4s, v14.4s
    stp q21, q22, [x13, #416]
    sub v21.4s, v10.4s, v8.4s
    sub v22.4s, v14.4s, v12.4s
    stp q21, q22, [x13, #704]
    sub v21.4s, v11.4s, v9.4s
    sub v22.4s, v15.4s, v13.4s
    str q21, [x13, #992]
    str q22, [x13, #1008]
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
    stp q8, q12, [x13, #-992]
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
    stp q9, q13, [x13, #-704]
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
    stp q10, q14, [x13, #-416]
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
    stp q11, q15, [x13, #-128]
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
    stp q21, q22, [x13, #160]
    sub v21.4s, v11.4s, v10.4s
    sub v22.4s, v15.4s, v14.4s
    stp q21, q22, [x13, #448]
    sub v21.4s, v10.4s, v8.4s
    sub v22.4s, v14.4s, v12.4s
    stp q21, q22, [x13, #736]
    sub v21.4s, v11.4s, v9.4s
    sub v22.4s, v15.4s, v13.4s
    str q21, [x13, #1024]
    str q22, [x13, #1040]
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
    stp q8, q12, [x13, #-960]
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
    stp q9, q13, [x13, #-672]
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
    stp q10, q14, [x13, #-384]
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
    stp q11, q15, [x13, #-96]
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
    stp q21, q22, [x13, #192]
    sub v21.4s, v11.4s, v10.4s
    sub v22.4s, v15.4s, v14.4s
    stp q21, q22, [x13, #480]
    sub v21.4s, v10.4s, v8.4s
    sub v22.4s, v14.4s, v12.4s
    stp q21, q22, [x13, #768]
    sub v21.4s, v11.4s, v9.4s
    sub v22.4s, v15.4s, v13.4s
    str q21, [x13, #1056]
    str q22, [x13, #1072]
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
    stp q8, q12, [x13, #-928]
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
    stp q9, q13, [x13, #-640]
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
    stp q10, q14, [x13, #-352]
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
    stp q11, q15, [x13, #-64]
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
    stp q21, q22, [x13, #224]
    sub v21.4s, v11.4s, v10.4s
    sub v22.4s, v15.4s, v14.4s
    stp q21, q22, [x13, #512]
    sub v21.4s, v10.4s, v8.4s
    sub v22.4s, v14.4s, v12.4s
    stp q21, q22, [x13, #800]
    sub v21.4s, v11.4s, v9.4s
    sub v22.4s, v15.4s, v13.4s
    str q21, [x13, #1088]
    str q22, [x13, #1104]
    sub w15, w15, #1
    cbz w15, .Lwide16384_pinned8192_wk_pack_pair_tail
    add x1, x1, #57
    add x2, x2, #57
    add x10, x10, #57
    add x11, x11, #57
    add x0, x0, #64
    add x3, x3, #64
    add x8, x8, #64
    add x9, x9, #64
    add x13, x13, #128
    ldur d16, [x1, #-1]
    ldur d30, [x2, #-1]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #5
    ldur d16, [x1, #0]
    ldur d30, [x2, #0]
    zip1 v16.2d, v16.2d, v30.2d
    b .Lwide16384_pinned8192_wk_pack_pair_columns
.Lwide16384_pinned8192_wk_pack_pair_tail:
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
    stp q8, q12, [x13, #-896]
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
    stp q9, q13, [x13, #-608]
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
    stp q10, q14, [x13, #-320]
    ldur d16, [x10, #185]
    ldur d30, [x11, #185]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #3
    ushr v30.2d, v16.2d, #31
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    ldur d17, [x10, #191]
    ldur d30, [x11, #191]
    zip1 v17.2d, v17.2d, v30.2d
    ushr v29.2d, v17.2d, #12
    ushr v30.2d, v17.2d, #40
    orr v30.16b, v30.16b, v28.16b
    trn1 v17.4s, v29.4s, v30.4s
    srshl v17.4s, v17.4s, v31.4s
    zip1 v3.2d, v16.2d, v17.2d
    zip2 v7.2d, v16.2d, v17.2d
    str q3, [x0, #496]
    str q7, [x8, #496]
    sub v15.4s, v17.4s, v16.4s
    addp v11.4s, v3.4s, v7.4s
    stp q11, q15, [x13, #-32]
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
    stp q21, q22, [x13, #256]
    sub v21.4s, v11.4s, v10.4s
    sub v22.4s, v15.4s, v14.4s
    stp q21, q22, [x13, #544]
    sub v21.4s, v10.4s, v8.4s
    sub v22.4s, v14.4s, v12.4s
    stp q21, q22, [x13, #832]
    sub v21.4s, v11.4s, v9.4s
    sub v22.4s, v15.4s, v13.4s
    str q21, [x13, #1120]
    str q22, [x13, #1136]
    ret
.p2align 5
.Lwide16384_pinned8192_wk_pack_carry:
    stp x19, x20, [sp, #-48]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    add x21, x3, #1152
    add x15, x3, #1872
    mov x13, x4
    mov x14, x5
    add x22, x13, #256
    add x23, x14, #256
    adr x29, .Lwide16384_pinned8192_wk_round_shifts
    ldr q31, [x29]
    fmov d28, x6
    ins v28.d[1], x7
    shl v28.2d, v28.2d, #24
    mov x19, x3
    mov x3, x26
    add x20, x3, #576
    mov x9, xzr
    mov x10, xzr
    mov x12, xzr
    adr x29, .Lcompact_outer_offsets
    ldur d16, [x13, #0]
    ldur d30, [x14, #0]
    zip1 v16.2d, v16.2d, v30.2d
    shl v29.2d, v16.2d, #3
    ushr v30.2d, v16.2d, #25
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
.Lcompact_inner_high_tile:
    ldur d17, [x13, #7]
    ldr w1, [x29], #4
    ldur d30, [x14, #7]
    add x2, x19, x1, lsr #16
    add x1, x19, w1, uxth
    zip1 v17.2d, v17.2d, v30.2d
    ldp x6, x11, [x1, #-144]
    ldr x5, [x2, #0]
    shl v29.2d, v17.2d, #2
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ushr v30.2d, v17.2d, #26
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    trn1 v17.4s, v29.4s, v30.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    srshl v17.4s, v17.4s, v31.4s
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #-128]
    zip1 v0.2d, v16.2d, v17.2d
    ldr x5, [x2, #8]
    sub x5, x5, x6
    zip2 v4.2d, v16.2d, v17.2d
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    str q0, [x3, #0]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q4, [x20, #0]
    bfi x6, x9, #29, #28
    add x16, x6, x8, asr #28
    sub v12.4s, v17.4s, v16.4s
    ldp x6, x11, [x1, #-112]
    ldr x5, [x2, #16]
    addp v8.4s, v0.4s, v4.4s
    sub x5, x5, x6
    stp q8, q12, [x28, #-1024]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ldur d16, [x13, #128]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d30, [x14, #128]
    bfi x6, x8, #29, #28
    add x17, x6, x9, asr #28
    zip1 v16.2d, v16.2d, v30.2d
    ldp x6, x12, [x1, #-96]
    ldr x5, [x2, #24]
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
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    ldur d17, [x13, #135]
    and x4, x10, #0x1ffffffffffffff
    add x10, x16, x10, asr #57
    ldur d30, [x14, #135]
    orr x4, x4, x10, lsl #57
    str x4, [x0, #0]
    zip1 v17.2d, v17.2d, v30.2d
    ubfx x4, x10, #7, #50
    add x10, x17, x10, asr #57
    ushr v30.2d, v17.2d, #28
    orr x4, x4, x10, lsl #50
    trn1 v17.4s, v17.4s, v30.4s
    str x4, [x0, #8]
    ubfx x4, x10, #14, #43
    srshl v17.4s, v17.4s, v31.4s
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #43
    zip1 v1.2d, v16.2d, v17.2d
    str x4, [x0, #16]
    ubfx x4, x10, #21, #36
    zip2 v5.2d, v16.2d, v17.2d
    ldp x6, x11, [x1, #-80]
    ldr x5, [x2, #32]
    str q1, [x3, #144]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q5, [x20, #144]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    sub v13.4s, v17.4s, v16.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    addp v9.4s, v1.4s, v5.4s
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #-64]
    stp q9, q13, [x28, #-736]
    ldr x5, [x2, #40]
    sub x5, x5, x6
    ldur d16, [x22, #0]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ldur d30, [x23, #0]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    zip1 v16.2d, v16.2d, v30.2d
    bfi x6, x9, #29, #28
    ushr v29.2d, v16.2d, #1
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #-48]
    ushr v30.2d, v16.2d, #29
    ldr x5, [x2, #48]
    sub x5, x5, x6
    trn1 v16.4s, v29.4s, v30.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    srshl v16.4s, v16.4s, v31.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d17, [x22, #7]
    bfi x6, x8, #29, #28
    add x17, x6, x9, asr #28
    ldur d30, [x23, #7]
    ldp x6, x12, [x1, #-32]
    ldr x5, [x2, #56]
    zip1 v17.2d, v17.2d, v30.2d
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    ushr v29.2d, v17.2d, #2
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ushr v30.2d, v17.2d, #30
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    trn1 v17.4s, v29.4s, v30.4s
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    srshl v17.4s, v17.4s, v31.4s
    orr x4, x4, x10, lsl #36
    str x4, [x0, #24]
    zip1 v2.2d, v16.2d, v17.2d
    ubfx x4, x10, #28, #29
    zip2 v6.2d, v16.2d, v17.2d
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #29
    str q2, [x3, #288]
    str x4, [x0, #32]
    ubfx x4, x10, #35, #22
    str q6, [x20, #288]
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #22
    sub v14.4s, v17.4s, v16.4s
    str x4, [x0, #40]
    ubfx x4, x10, #42, #15
    addp v10.4s, v2.4s, v6.4s
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #15
    stp q10, q14, [x28, #-448]
    str x4, [x0, #48]
    ubfx x4, x10, #49, #8
    ldur d16, [x22, #128]
    ldp x6, x11, [x1, #-16]
    ldr x5, [x2, #64]
    ldur d30, [x23, #128]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    zip1 v16.2d, v16.2d, v30.2d
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ushr v29.2d, v16.2d, #3
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ushr v30.2d, v16.2d, #31
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #0]
    trn1 v16.4s, v29.4s, v30.4s
    ldr x5, [x2, #72]
    srshl v16.4s, v16.4s, v31.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    ldur d17, [x22, #135]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ldur d30, [x23, #135]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    zip1 v17.2d, v17.2d, v30.2d
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #16]
    ushr v29.2d, v17.2d, #4
    ldr x5, [x2, #80]
    sub x5, x5, x6
    ushr v30.2d, v17.2d, #32
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    trn1 v17.4s, v29.4s, v30.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    srshl v17.4s, v17.4s, v31.4s
    bfi x6, x8, #29, #28
    add x17, x6, x9, asr #28
    zip1 v3.2d, v16.2d, v17.2d
    ldp x6, x12, [x1, #32]
    ldr x5, [x2, #88]
    zip2 v7.2d, v16.2d, v17.2d
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    str q3, [x3, #432]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    str q7, [x20, #432]
    and x6, x6, #0x1fffffff
    sub v15.4s, v17.4s, v16.4s
    bfi x6, x9, #29, #28
    add x24, x6, x8, asr #28
    addp v11.4s, v3.4s, v7.4s
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #8
    stp q11, q15, [x28, #-160]
    str x4, [x0, #56]
    ubfx x4, x10, #56, #1
    sub v16.4s, v1.4s, v0.4s
    add x10, x16, x10, asr #57
    bfi x4, x10, #1, #57
    sub v17.4s, v3.4s, v2.4s
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #58
    sub v18.4s, v2.4s, v0.4s
    str x4, [x0, #64]
    ubfx x4, x10, #6, #51
    sub v19.4s, v3.4s, v1.4s
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #51
    sub v20.4s, v17.4s, v16.4s
    str x4, [x0, #72]
    ubfx x4, x10, #13, #44
    str q16, [x21, #0]
    ldp x6, x11, [x1, #48]
    ldr x5, [x2, #96]
    str q17, [x21, #144]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q18, [x21, #288]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    str q19, [x21, #432]
    and x6, x6, #0x1fffffff
    str q20, [x21, #576]
    bfi x6, x8, #29, #28
    add x7, x6, x9, asr #28
    sub v16.4s, v5.4s, v4.4s
    ldp x6, x12, [x1, #64]
    ldr x5, [x2, #104]
    sub v17.4s, v7.4s, v6.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub v18.4s, v6.4s, v4.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    sub v19.4s, v7.4s, v5.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    sub v20.4s, v17.4s, v16.4s
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #80]
    str q16, [x15, #0]
    ldr x5, [x2, #112]
    sub x5, x5, x6
    str q17, [x15, #144]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q18, [x15, #288]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q19, [x15, #432]
    bfi x6, x8, #29, #28
    add x17, x6, x9, asr #28
    str q20, [x15, #576]
    ldp x6, x12, [x1, #96]
    ldr x5, [x2, #120]
    sub v21.4s, v9.4s, v8.4s
    sub x5, x5, x6
    sub v22.4s, v13.4s, v12.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    stp q21, q22, [x28, #128]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v21.4s, v11.4s, v10.4s
    bfi x6, x9, #29, #28
    add x24, x6, x8, asr #28
    sub v22.4s, v15.4s, v14.4s
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #44
    stp q21, q22, [x28, #416]
    str x4, [x0, #80]
    ubfx x4, x10, #20, #37
    sub v21.4s, v10.4s, v8.4s
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #37
    sub v22.4s, v14.4s, v12.4s
    str x4, [x0, #88]
    ubfx x4, x10, #27, #30
    stp q21, q22, [x28, #704]
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #30
    sub v21.4s, v11.4s, v9.4s
    str x4, [x0, #96]
    ubfx x4, x10, #34, #23
    sub v22.4s, v15.4s, v13.4s
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #23
    stp q21, q22, [x28, #992]
    str x4, [x0, #104]
    ubfx x4, x10, #41, #16
    ldur d16, [x13, #14]
    ldp x6, x11, [x1, #112]
    ldur d30, [x14, #14]
    ldr x5, [x2, #128]
    sub x5, x5, x6
    zip1 v16.2d, v16.2d, v30.2d
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    shl v29.2d, v16.2d, #1
    add x8, x5, x6, asr #29
    ushr v30.2d, v16.2d, #27
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    trn1 v16.4s, v29.4s, v30.4s
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #128]
    srshl v16.4s, v16.4s, v31.4s
    ldr x5, [x2, #136]
    sub x5, x5, x6
    ldur d17, [x13, #21]
    add x6, x6, x11, lsl #1
    ldur d30, [x14, #21]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    zip1 v17.2d, v17.2d, v30.2d
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ushr v30.2d, v17.2d, #28
    add x16, x6, x8, asr #28
    ldr w1, [x29], #4
    trn1 v17.4s, v17.4s, v30.4s
    add x2, x19, x1, lsr #16
    srshl v17.4s, v17.4s, v31.4s
    add x1, x19, w1, uxth
    ldp x6, x11, [x1, #-352]
    zip1 v0.2d, v16.2d, v17.2d
    ldr x5, [x2, #0]
    sub x5, x5, x6
    zip2 v4.2d, v16.2d, v17.2d
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q0, [x3, #16]
    add x8, x5, x6, asr #29
    str q4, [x20, #16]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    sub v12.4s, v17.4s, v16.4s
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #-336]
    addp v8.4s, v0.4s, v4.4s
    ldr x5, [x2, #8]
    sub x5, x5, x6
    stp q8, q12, [x28, #-992]
    add x6, x6, x11, lsl #1
    ldur d16, [x13, #142]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ldur d30, [x14, #142]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    zip1 v16.2d, v16.2d, v30.2d
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    ushr v29.2d, v16.2d, #1
    orr x4, x4, x10, lsl #16
    ushr v30.2d, v16.2d, #29
    str x4, [x0, #112]
    ubfx x4, x10, #48, #9
    trn1 v16.4s, v29.4s, v30.4s
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #9
    srshl v16.4s, v16.4s, v31.4s
    str x4, [x0, #120]
    ldur d17, [x13, #149]
    ubfx x4, x10, #55, #2
    add x10, x17, x10, asr #57
    ldur d30, [x14, #149]
    bfi x4, x10, #2, #57
    add x10, x24, x10, asr #57
    zip1 v17.2d, v17.2d, v30.2d
    orr x4, x4, x10, lsl #59
    str x4, [x0, #128]
    ushr v29.2d, v17.2d, #2
    ubfx x4, x10, #5, #52
    ushr v30.2d, v17.2d, #30
    ldp x6, x11, [x1, #-320]
    ldr x5, [x2, #16]
    trn1 v17.4s, v29.4s, v30.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    srshl v17.4s, v17.4s, v31.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    zip1 v1.2d, v16.2d, v17.2d
    and x6, x6, #0x1fffffff
    zip2 v5.2d, v16.2d, v17.2d
    bfi x6, x8, #29, #28
    add x7, x6, x9, asr #28
    str q1, [x3, #160]
    ldp x6, x12, [x1, #-304]
    ldr x5, [x2, #24]
    str q5, [x20, #160]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub v13.4s, v17.4s, v16.4s
    sub x5, x5, x12
    addp v9.4s, v1.4s, v5.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    stp q9, q13, [x28, #-704]
    bfi x6, x9, #29, #28
    add x16, x6, x8, asr #28
    ldur d16, [x22, #14]
    ldp x6, x11, [x1, #-288]
    ldr x5, [x2, #32]
    ldur d30, [x23, #14]
    sub x5, x5, x6
    zip1 v16.2d, v16.2d, v30.2d
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ushr v29.2d, v16.2d, #3
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ushr v30.2d, v16.2d, #31
    bfi x6, x8, #29, #28
    add x17, x6, x9, asr #28
    trn1 v16.4s, v29.4s, v30.4s
    ldp x6, x12, [x1, #-272]
    srshl v16.4s, v16.4s, v31.4s
    ldr x5, [x2, #40]
    sub x5, x5, x6
    ldur d17, [x22, #21]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ldur d30, [x23, #21]
    add x9, x5, x6, asr #29
    zip1 v17.2d, v17.2d, v30.2d
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ushr v29.2d, v17.2d, #4
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    ushr v30.2d, v17.2d, #32
    orr x4, x4, x10, lsl #52
    str x4, [x0, #136]
    trn1 v17.4s, v29.4s, v30.4s
    ubfx x4, x10, #12, #45
    srshl v17.4s, v17.4s, v31.4s
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #45
    zip1 v2.2d, v16.2d, v17.2d
    str x4, [x0, #144]
    ubfx x4, x10, #19, #38
    zip2 v6.2d, v16.2d, v17.2d
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #38
    str q2, [x3, #304]
    str x4, [x0, #152]
    str q6, [x20, #304]
    ubfx x4, x10, #26, #31
    add x10, x24, x10, asr #57
    sub v14.4s, v17.4s, v16.4s
    orr x4, x4, x10, lsl #31
    str x4, [x0, #160]
    addp v10.4s, v2.4s, v6.4s
    ubfx x4, x10, #33, #24
    ldp x6, x11, [x1, #-256]
    stp q10, q14, [x28, #-416]
    ldr x5, [x2, #48]
    ldur d16, [x22, #142]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ldur d30, [x23, #142]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    zip1 v16.2d, v16.2d, v30.2d
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ushr v29.2d, v16.2d, #5
    add x7, x6, x9, asr #28
    ldur d16, [x22, #143]
    ldp x6, x12, [x1, #-240]
    ldr x5, [x2, #56]
    ldur d30, [x23, #143]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    zip1 v16.2d, v16.2d, v30.2d
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ushr v30.2d, v16.2d, #25
    and x6, x6, #0x1fffffff
    trn1 v16.4s, v29.4s, v30.4s
    bfi x6, x9, #29, #28
    add x16, x6, x8, asr #28
    srshl v16.4s, v16.4s, v31.4s
    ldp x6, x11, [x1, #-224]
    ldr x5, [x2, #64]
    ldur d17, [x22, #150]
    sub x5, x5, x6
    ldur d30, [x23, #150]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    zip1 v17.2d, v17.2d, v30.2d
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    shl v29.2d, v17.2d, #2
    bfi x6, x8, #29, #28
    add x17, x6, x9, asr #28
    ushr v30.2d, v17.2d, #26
    ldp x6, x12, [x1, #-208]
    trn1 v17.4s, v29.4s, v30.4s
    ldr x5, [x2, #72]
    sub x5, x5, x6
    srshl v17.4s, v17.4s, v31.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    zip1 v3.2d, v16.2d, v17.2d
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    zip2 v7.2d, v16.2d, v17.2d
    bfi x6, x9, #29, #28
    str q3, [x3, #448]
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    str q7, [x20, #448]
    orr x4, x4, x10, lsl #24
    str x4, [x0, #168]
    sub v15.4s, v17.4s, v16.4s
    ubfx x4, x10, #40, #17
    add x10, x16, x10, asr #57
    addp v11.4s, v3.4s, v7.4s
    orr x4, x4, x10, lsl #17
    stp q11, q15, [x28, #-128]
    str x4, [x0, #176]
    ubfx x4, x10, #47, #10
    sub v16.4s, v1.4s, v0.4s
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #10
    sub v17.4s, v3.4s, v2.4s
    str x4, [x0, #184]
    ubfx x4, x10, #54, #3
    sub v18.4s, v2.4s, v0.4s
    add x10, x24, x10, asr #57
    sub v19.4s, v3.4s, v1.4s
    bfi x4, x10, #3, #57
    ldp x6, x11, [x1, #-192]
    sub v20.4s, v17.4s, v16.4s
    ldr x5, [x2, #80]
    sub x5, x5, x6
    str q16, [x21, #16]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q17, [x21, #160]
    add x8, x5, x6, asr #29
    str q18, [x21, #304]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    str q19, [x21, #448]
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #-176]
    str q20, [x21, #592]
    ldr x5, [x2, #88]
    sub v16.4s, v5.4s, v4.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub v17.4s, v7.4s, v6.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    sub v18.4s, v6.4s, v4.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    sub v19.4s, v7.4s, v5.4s
    add x16, x6, x8, asr #28
    sub v20.4s, v17.4s, v16.4s
    ldp x6, x11, [x1, #-160]
    ldr x5, [x2, #96]
    str q16, [x15, #16]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q17, [x15, #160]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    str q18, [x15, #304]
    and x6, x6, #0x1fffffff
    str q19, [x15, #448]
    bfi x6, x8, #29, #28
    add x17, x6, x9, asr #28
    str q20, [x15, #592]
    ldp x6, x12, [x1, #-144]
    ldr x5, [x2, #104]
    sub v21.4s, v9.4s, v8.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub v22.4s, v13.4s, v12.4s
    sub x5, x5, x12
    stp q21, q22, [x28, #160]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v21.4s, v11.4s, v10.4s
    bfi x6, x9, #29, #28
    add x24, x6, x8, asr #28
    sub v22.4s, v15.4s, v14.4s
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #60
    stp q21, q22, [x28, #448]
    str x4, [x0, #192]
    sub v21.4s, v10.4s, v8.4s
    ubfx x4, x10, #4, #53
    add x10, x16, x10, asr #57
    sub v22.4s, v14.4s, v12.4s
    orr x4, x4, x10, lsl #53
    str x4, [x0, #200]
    stp q21, q22, [x28, #736]
    ubfx x4, x10, #11, #46
    add x10, x17, x10, asr #57
    sub v21.4s, v11.4s, v9.4s
    orr x4, x4, x10, lsl #46
    sub v22.4s, v15.4s, v13.4s
    str x4, [x0, #208]
    ubfx x4, x10, #18, #39
    str q21, [x28, #1024]
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #39
    str q22, [x28, #1040]
    str x4, [x0, #216]
    ubfx x4, x10, #25, #32
    ldur d16, [x13, #28]
    ldp x6, x11, [x1, #-128]
    ldur d30, [x14, #28]
    ldr x5, [x2, #112]
    sub x5, x5, x6
    zip1 v16.2d, v16.2d, v30.2d
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ushr v29.2d, v16.2d, #1
    add x8, x5, x6, asr #29
    ushr v30.2d, v16.2d, #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    trn1 v16.4s, v29.4s, v30.4s
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #-112]
    srshl v16.4s, v16.4s, v31.4s
    ldr x5, [x2, #120]
    sub x5, x5, x6
    ldur d17, [x13, #35]
    add x6, x6, x11, lsl #1
    ldur d30, [x14, #35]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    zip1 v17.2d, v17.2d, v30.2d
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ushr v29.2d, v17.2d, #2
    add x16, x6, x8, asr #28
    ushr v30.2d, v17.2d, #30
    ldp x6, x11, [x1, #-96]
    ldr x5, [x2, #128]
    trn1 v17.4s, v29.4s, v30.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    srshl v17.4s, v17.4s, v31.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    zip1 v0.2d, v16.2d, v17.2d
    and x6, x6, #0x1fffffff
    zip2 v4.2d, v16.2d, v17.2d
    bfi x6, x8, #29, #28
    add x17, x6, x9, asr #28
    str q0, [x3, #32]
    ldp x6, x12, [x1, #-80]
    ldr x5, [x2, #136]
    str q4, [x20, #32]
    sub x5, x5, x6
    sub v12.4s, v17.4s, v16.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    addp v8.4s, v0.4s, v4.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    stp q8, q12, [x28, #-960]
    bfi x6, x9, #29, #28
    add x24, x6, x8, asr #28
    ldur d16, [x13, #156]
    add x10, x7, x10, asr #57
    ldur d30, [x14, #156]
    orr x4, x4, x10, lsl #32
    str x4, [x0, #224]
    zip1 v16.2d, v16.2d, v30.2d
    ubfx x4, x10, #32, #25
    add x10, x16, x10, asr #57
    ushr v29.2d, v16.2d, #3
    orr x4, x4, x10, lsl #25
    ushr v30.2d, v16.2d, #31
    str x4, [x0, #232]
    ubfx x4, x10, #39, #18
    trn1 v16.4s, v29.4s, v30.4s
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #18
    srshl v16.4s, v16.4s, v31.4s
    str x4, [x0, #240]
    ubfx x4, x10, #46, #11
    ldur d17, [x13, #163]
    add x10, x24, x10, asr #57
    ldur d30, [x14, #163]
    orr x4, x4, x10, lsl #11
    str x4, [x0, #248]
    zip1 v17.2d, v17.2d, v30.2d
    ubfx x4, x10, #53, #4
    ldp x6, x11, [x1, #-64]
    ushr v29.2d, v17.2d, #4
    ldr x5, [x2, #144]
    ushr v30.2d, v17.2d, #32
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    trn1 v17.4s, v29.4s, v30.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    srshl v17.4s, v17.4s, v31.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    zip1 v1.2d, v16.2d, v17.2d
    add x7, x6, x9, asr #28
    zip2 v5.2d, v16.2d, v17.2d
    ldp x6, x12, [x1, #-48]
    ldr x5, [x2, #152]
    str q1, [x3, #176]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    str q5, [x20, #176]
    sub x5, x5, x12
    sub v13.4s, v17.4s, v16.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    addp v9.4s, v1.4s, v5.4s
    bfi x6, x9, #29, #28
    add x16, x6, x8, asr #28
    stp q9, q13, [x28, #-672]
    ldp x6, x11, [x1, #-32]
    ldr x5, [x2, #160]
    ldur d16, [x22, #28]
    sub x5, x5, x6
    ldur d30, [x23, #28]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    zip1 v16.2d, v16.2d, v30.2d
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ushr v29.2d, v16.2d, #5
    bfi x6, x8, #29, #28
    ldur d16, [x22, #29]
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #-16]
    ldur d30, [x23, #29]
    ldr x5, [x2, #168]
    sub x5, x5, x6
    zip1 v16.2d, v16.2d, v30.2d
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ushr v30.2d, v16.2d, #25
    add x9, x5, x6, asr #29
    trn1 v16.4s, v29.4s, v30.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    srshl v16.4s, v16.4s, v31.4s
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    ldur d17, [x22, #36]
    bfi x4, x10, #4, #57
    ldur d30, [x23, #36]
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #61
    zip1 v17.2d, v17.2d, v30.2d
    str x4, [x0, #256]
    ubfx x4, x10, #3, #54
    shl v29.2d, v17.2d, #2
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #54
    ushr v30.2d, v17.2d, #26
    str x4, [x0, #264]
    trn1 v17.4s, v29.4s, v30.4s
    ubfx x4, x10, #10, #47
    add x10, x24, x10, asr #57
    srshl v17.4s, v17.4s, v31.4s
    orr x4, x4, x10, lsl #47
    str x4, [x0, #272]
    zip1 v2.2d, v16.2d, v17.2d
    ubfx x4, x10, #17, #40
    zip2 v6.2d, v16.2d, v17.2d
    ldp x6, x11, [x1, #0]
    ldr x5, [x2, #176]
    str q2, [x3, #320]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q6, [x20, #320]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    sub v14.4s, v17.4s, v16.4s
    and x6, x6, #0x1fffffff
    addp v10.4s, v2.4s, v6.4s
    bfi x6, x8, #29, #28
    add x7, x6, x9, asr #28
    stp q10, q14, [x28, #-384]
    ldp x6, x12, [x1, #16]
    ldr x5, [x2, #184]
    ldur d16, [x22, #157]
    sub x5, x5, x6
    ldur d30, [x23, #157]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    zip1 v16.2d, v16.2d, v30.2d
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    shl v29.2d, v16.2d, #1
    bfi x6, x9, #29, #28
    add x16, x6, x8, asr #28
    ushr v30.2d, v16.2d, #27
    ldp x6, x11, [x1, #32]
    trn1 v16.4s, v29.4s, v30.4s
    ldr x5, [x2, #192]
    sub x5, x5, x6
    srshl v16.4s, v16.4s, v31.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ldur d17, [x22, #164]
    add x8, x5, x6, asr #29
    ldur d30, [x23, #164]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    zip1 v17.2d, v17.2d, v30.2d
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #48]
    ushr v30.2d, v17.2d, #28
    ldr x5, [x2, #200]
    sub x5, x5, x6
    trn1 v17.4s, v17.4s, v30.4s
    add x6, x6, x11, lsl #1
    srshl v17.4s, v17.4s, v31.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    zip1 v3.2d, v16.2d, v17.2d
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    zip2 v7.2d, v16.2d, v17.2d
    add x24, x6, x8, asr #28
    str q3, [x3, #464]
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #40
    str q7, [x20, #464]
    str x4, [x0, #280]
    ubfx x4, x10, #24, #33
    sub v15.4s, v17.4s, v16.4s
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #33
    addp v11.4s, v3.4s, v7.4s
    str x4, [x0, #288]
    stp q11, q15, [x28, #-96]
    ubfx x4, x10, #31, #26
    add x10, x17, x10, asr #57
    sub v16.4s, v1.4s, v0.4s
    orr x4, x4, x10, lsl #26
    str x4, [x0, #296]
    sub v17.4s, v3.4s, v2.4s
    ubfx x4, x10, #38, #19
    sub v18.4s, v2.4s, v0.4s
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #19
    sub v19.4s, v3.4s, v1.4s
    str x4, [x0, #304]
    ubfx x4, x10, #45, #12
    sub v20.4s, v17.4s, v16.4s
    ldp x6, x11, [x1, #64]
    ldr x5, [x2, #208]
    str q16, [x21, #32]
    sub x5, x5, x6
    str q17, [x21, #176]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q18, [x21, #320]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q19, [x21, #464]
    bfi x6, x8, #29, #28
    str q20, [x21, #608]
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #80]
    sub v16.4s, v5.4s, v4.4s
    ldr x5, [x2, #216]
    sub x5, x5, x6
    sub v17.4s, v7.4s, v6.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v18.4s, v6.4s, v4.4s
    add x9, x5, x6, asr #29
    sub v19.4s, v7.4s, v5.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    sub v20.4s, v17.4s, v16.4s
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #96]
    str q16, [x15, #32]
    ldr x5, [x2, #224]
    str q17, [x15, #176]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q18, [x15, #320]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    str q19, [x15, #464]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    str q20, [x15, #608]
    add x17, x6, x9, asr #28
    sub v21.4s, v9.4s, v8.4s
    ldp x6, x12, [x1, #112]
    ldr x5, [x2, #232]
    sub v22.4s, v13.4s, v12.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    stp q21, q22, [x28, #192]
    sub x5, x5, x12
    sub v21.4s, v11.4s, v10.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v22.4s, v15.4s, v14.4s
    bfi x6, x9, #29, #28
    add x24, x6, x8, asr #28
    stp q21, q22, [x28, #480]
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #12
    sub v21.4s, v10.4s, v8.4s
    str x4, [x0, #312]
    sub v22.4s, v14.4s, v12.4s
    ubfx x4, x10, #52, #5
    add x10, x16, x10, asr #57
    stp q21, q22, [x28, #768]
    bfi x4, x10, #5, #57
    add x10, x17, x10, asr #57
    sub v21.4s, v11.4s, v9.4s
    orr x4, x4, x10, lsl #62
    sub v22.4s, v15.4s, v13.4s
    str x4, [x0, #320]
    ubfx x4, x10, #2, #55
    str q21, [x28, #1056]
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #55
    str q22, [x28, #1072]
    str x4, [x0, #328]
    ubfx x4, x10, #9, #48
    ldur d16, [x13, #42]
    ldp x6, x11, [x1, #128]
    ldur d30, [x14, #42]
    ldr x5, [x2, #240]
    sub x5, x5, x6
    zip1 v16.2d, v16.2d, v30.2d
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ushr v29.2d, v16.2d, #3
    add x8, x5, x6, asr #29
    ushr v30.2d, v16.2d, #31
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    trn1 v16.4s, v29.4s, v30.4s
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #144]
    srshl v16.4s, v16.4s, v31.4s
    ldr x5, [x2, #248]
    sub x5, x5, x6
    ldur d17, [x13, #49]
    add x6, x6, x11, lsl #1
    ldur d30, [x14, #49]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    zip1 v17.2d, v17.2d, v30.2d
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ushr v29.2d, v17.2d, #4
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #160]
    ushr v30.2d, v17.2d, #32
    ldr x5, [x2, #256]
    trn1 v17.4s, v29.4s, v30.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    srshl v17.4s, v17.4s, v31.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    zip1 v0.2d, v16.2d, v17.2d
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    zip2 v4.2d, v16.2d, v17.2d
    add x17, x6, x9, asr #28
    str q0, [x3, #48]
    ldp x6, x12, [x1, #176]
    ldr x5, [x2, #264]
    str q4, [x20, #48]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub v12.4s, v17.4s, v16.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    addp v8.4s, v0.4s, v4.4s
    and x6, x6, #0x1fffffff
    stp q8, q12, [x28, #-928]
    bfi x6, x9, #29, #28
    add x24, x6, x8, asr #28
    ldur d16, [x13, #170]
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #48
    ldur d30, [x14, #170]
    str x4, [x0, #336]
    ubfx x4, x10, #16, #41
    zip1 v16.2d, v16.2d, v30.2d
    add x10, x16, x10, asr #57
    ushr v29.2d, v16.2d, #5
    orr x4, x4, x10, lsl #41
    str x4, [x0, #344]
    ldur d16, [x13, #171]
    ubfx x4, x10, #23, #34
    add x10, x17, x10, asr #57
    ldur d30, [x14, #171]
    orr x4, x4, x10, lsl #34
    str x4, [x0, #352]
    zip1 v16.2d, v16.2d, v30.2d
    ubfx x4, x10, #30, #27
    ushr v30.2d, v16.2d, #25
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #27
    trn1 v16.4s, v29.4s, v30.4s
    str x4, [x0, #360]
    ubfx x4, x10, #37, #20
    srshl v16.4s, v16.4s, v31.4s
    ldp x6, x11, [x1, #192]
    ldr x5, [x2, #272]
    ldur d17, [x13, #178]
    sub x5, x5, x6
    ldur d30, [x14, #178]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    zip1 v17.2d, v17.2d, v30.2d
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    shl v29.2d, v17.2d, #2
    bfi x6, x8, #29, #28
    add x7, x6, x9, asr #28
    ushr v30.2d, v17.2d, #26
    ldp x6, x12, [x1, #208]
    trn1 v17.4s, v29.4s, v30.4s
    ldr x5, [x2, #280]
    sub x5, x5, x6
    srshl v17.4s, v17.4s, v31.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    zip1 v1.2d, v16.2d, v17.2d
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    zip2 v5.2d, v16.2d, v17.2d
    bfi x6, x9, #29, #28
    str q1, [x3, #192]
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #224]
    str q5, [x20, #192]
    ldr x5, [x2, #288]
    sub x5, x5, x6
    sub v13.4s, v17.4s, v16.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    addp v9.4s, v1.4s, v5.4s
    add x8, x5, x6, asr #29
    stp q9, q13, [x28, #-640]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ldur d16, [x22, #43]
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #240]
    ldur d30, [x23, #43]
    ldr x5, [x2, #296]
    sub x5, x5, x6
    zip1 v16.2d, v16.2d, v30.2d
    add x6, x6, x11, lsl #1
    shl v29.2d, v16.2d, #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ushr v30.2d, v16.2d, #27
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    trn1 v16.4s, v29.4s, v30.4s
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    srshl v16.4s, v16.4s, v31.4s
    orr x4, x4, x10, lsl #20
    ldur d17, [x22, #50]
    str x4, [x0, #368]
    ubfx x4, x10, #44, #13
    ldur d30, [x23, #50]
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #13
    zip1 v17.2d, v17.2d, v30.2d
    str x4, [x0, #376]
    ubfx x4, x10, #51, #6
    ushr v30.2d, v17.2d, #28
    add x10, x17, x10, asr #57
    trn1 v17.4s, v17.4s, v30.4s
    bfi x4, x10, #6, #57
    add x10, x24, x10, asr #57
    srshl v17.4s, v17.4s, v31.4s
    orr x4, x4, x10, lsl #63
    str x4, [x0, #384]
    zip1 v2.2d, v16.2d, v17.2d
    ubfx x4, x10, #1, #56
    ldp x6, x11, [x1, #256]
    zip2 v6.2d, v16.2d, v17.2d
    ldr x5, [x2, #304]
    str q2, [x3, #336]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q6, [x20, #336]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    sub v14.4s, v17.4s, v16.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    addp v10.4s, v2.4s, v6.4s
    add x7, x6, x9, asr #28
    stp q10, q14, [x28, #-352]
    ldp x6, x12, [x1, #272]
    ldr x5, [x2, #312]
    ldur d16, [x22, #171]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    ldur d30, [x23, #171]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    zip1 v16.2d, v16.2d, v30.2d
    and x6, x6, #0x1fffffff
    ushr v29.2d, v16.2d, #1
    bfi x6, x9, #29, #28
    add x16, x6, x8, asr #28
    ushr v30.2d, v16.2d, #29
    ldp x6, x11, [x1, #288]
    ldr x5, [x2, #320]
    trn1 v16.4s, v29.4s, v30.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    srshl v16.4s, v16.4s, v31.4s
    sub x5, x5, x11
    ldur d17, [x22, #178]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d30, [x23, #178]
    bfi x6, x8, #29, #28
    add x17, x6, x9, asr #28
    zip1 v17.2d, v17.2d, v30.2d
    ldp x6, x12, [x1, #304]
    ldr x5, [x2, #328]
    ushr v29.2d, v17.2d, #2
    sub x5, x5, x6
    ushr v30.2d, v17.2d, #30
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    trn1 v17.4s, v29.4s, v30.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    srshl v17.4s, v17.4s, v31.4s
    bfi x6, x9, #29, #28
    add x24, x6, x8, asr #28
    zip1 v3.2d, v16.2d, v17.2d
    add x10, x7, x10, asr #57
    zip2 v7.2d, v16.2d, v17.2d
    orr x4, x4, x10, lsl #56
    str x4, [x0, #392]
    str q3, [x3, #480]
    ubfx x4, x10, #8, #49
    add x10, x16, x10, asr #57
    str q7, [x20, #480]
    orr x4, x4, x10, lsl #49
    str x4, [x0, #400]
    sub v15.4s, v17.4s, v16.4s
    ubfx x4, x10, #15, #42
    addp v11.4s, v3.4s, v7.4s
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #42
    stp q11, q15, [x28, #-64]
    str x4, [x0, #408]
    ubfx x4, x10, #22, #35
    sub v16.4s, v1.4s, v0.4s
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #35
    sub v17.4s, v3.4s, v2.4s
    str x4, [x0, #416]
    sub v18.4s, v2.4s, v0.4s
    ubfx x4, x10, #29, #28
    ldp x6, x11, [x1, #320]
    sub v19.4s, v3.4s, v1.4s
    ldr x5, [x2, #336]
    sub x5, x5, x6
    sub v20.4s, v17.4s, v16.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q16, [x21, #48]
    add x8, x5, x6, asr #29
    str q17, [x21, #192]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    str q18, [x21, #336]
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #336]
    str q19, [x21, #480]
    ldr x5, [x2, #344]
    sub x5, x5, x6
    str q20, [x21, #624]
    add x6, x6, x11, lsl #1
    sub v16.4s, v5.4s, v4.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    sub v17.4s, v7.4s, v6.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    sub v18.4s, v6.4s, v4.4s
    add x16, x6, x8, asr #28
    ldr w1, [x29], #4
    sub v19.4s, v7.4s, v5.4s
    add x2, x19, x1, lsr #16
    sub v20.4s, v17.4s, v16.4s
    add x1, x19, w1, uxth
    ldp x6, x11, [x1, #-16]
    str q16, [x15, #48]
    ldr x5, [x2, #0]
    sub x5, x5, x6
    str q17, [x15, #192]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q18, [x15, #336]
    add x8, x5, x6, asr #29
    str q19, [x15, #480]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    str q20, [x15, #624]
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #0]
    sub v21.4s, v9.4s, v8.4s
    ldr x5, [x2, #8]
    sub x5, x5, x6
    sub v22.4s, v13.4s, v12.4s
    add x6, x6, x11, lsl #1
    stp q21, q22, [x28, #224]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    sub v21.4s, v11.4s, v10.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    sub v22.4s, v15.4s, v14.4s
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    stp q21, q22, [x28, #512]
    orr x4, x4, x10, lsl #28
    sub v21.4s, v10.4s, v8.4s
    str x4, [x0, #424]
    ubfx x4, x10, #36, #21
    sub v22.4s, v14.4s, v12.4s
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #21
    stp q21, q22, [x28, #800]
    str x4, [x0, #432]
    ubfx x4, x10, #43, #14
    sub v21.4s, v11.4s, v9.4s
    add x10, x17, x10, asr #57
    sub v22.4s, v15.4s, v13.4s
    orr x4, x4, x10, lsl #14
    str x4, [x0, #440]
    str q21, [x28, #1088]
    ubfx x4, x10, #50, #7
    add x10, x24, x10, asr #57
    str q22, [x28, #1104]
    orr x4, x4, x10, lsl #7
    str x4, [x0, #448]
    add x0, x0, #456
    adr x5, .Lcompact_outer_offsets+12
    sub x5, x29, x5
    cbnz x5, .Lcompact_inner_high_tail
    add x13, x13, #57
    add x14, x14, #57
    add x22, x22, #57
    add x23, x23, #57
    add x3, x3, #64
    add x15, x15, #64
    add x20, x20, #64
    add x21, x21, #64
    add x28, x28, #128
    ldur d16, [x13, #-1]
    ldur d30, [x14, #-1]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #5
    ldur d16, [x13, #0]
    ldur d30, [x14, #0]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v30.2d, v16.2d, #25
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    b .Lcompact_inner_high_tile
.Lcompact_inner_high_tail:
    ldur d16, [x13, #56]
    ldr w1, [x29], #4
    ldur d30, [x14, #56]
    add x2, x19, x1, lsr #16
    add x1, x19, w1, uxth
    zip1 v16.2d, v16.2d, v30.2d
    ldp x6, x11, [x1, #-128]
    ldr x5, [x2, #0]
    ushr v29.2d, v16.2d, #5
    sub x5, x5, x6
    ldur d16, [x13, #57]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ldur d30, [x14, #57]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    zip1 v16.2d, v16.2d, v30.2d
    bfi x6, x8, #29, #28
    add x7, x6, x9, asr #28
    ushr v30.2d, v16.2d, #25
    ldp x6, x12, [x1, #-112]
    trn1 v16.4s, v29.4s, v30.4s
    ldr x5, [x2, #8]
    sub x5, x5, x6
    srshl v16.4s, v16.4s, v31.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ldur d17, [x13, #64]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d30, [x14, #64]
    bfi x6, x9, #29, #28
    zip1 v17.2d, v17.2d, v30.2d
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #-96]
    shl v29.2d, v17.2d, #2
    ldr x5, [x2, #16]
    sub x5, x5, x6
    ushr v30.2d, v17.2d, #26
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    trn1 v17.4s, v29.4s, v30.4s
    add x8, x5, x6, asr #29
    srshl v17.4s, v17.4s, v31.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    zip1 v0.2d, v16.2d, v17.2d
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #-80]
    zip2 v4.2d, v16.2d, v17.2d
    ldr x5, [x2, #24]
    str q0, [x3, #64]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    str q4, [x20, #64]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    sub v12.4s, v17.4s, v16.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    addp v8.4s, v0.4s, v4.4s
    add x24, x6, x8, asr #28
    stp q8, q12, [x28, #-896]
    add x10, x7, x10, asr #57
    and x4, x10, #0x1ffffffffffffff
    ldur d16, [x13, #185]
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #57
    ldur d30, [x14, #185]
    str x4, [x0, #0]
    ubfx x4, x10, #7, #50
    zip1 v16.2d, v16.2d, v30.2d
    add x10, x17, x10, asr #57
    shl v29.2d, v16.2d, #1
    orr x4, x4, x10, lsl #50
    str x4, [x0, #8]
    ushr v30.2d, v16.2d, #27
    ubfx x4, x10, #14, #43
    add x10, x24, x10, asr #57
    trn1 v16.4s, v29.4s, v30.4s
    orr x4, x4, x10, lsl #43
    str x4, [x0, #16]
    srshl v16.4s, v16.4s, v31.4s
    ubfx x4, x10, #21, #36
    ldur d17, [x13, #192]
    ldp x6, x11, [x1, #-64]
    ldr x5, [x2, #32]
    ldur d30, [x14, #192]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    zip1 v17.2d, v17.2d, v30.2d
    sub x5, x5, x11
    ushr v30.2d, v17.2d, #28
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    trn1 v17.4s, v17.4s, v30.4s
    bfi x6, x8, #29, #28
    add x7, x6, x9, asr #28
    srshl v17.4s, v17.4s, v31.4s
    ldp x6, x12, [x1, #-48]
    ldr x5, [x2, #40]
    zip1 v1.2d, v16.2d, v17.2d
    sub x5, x5, x6
    zip2 v5.2d, v16.2d, v17.2d
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    str q1, [x3, #208]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q5, [x20, #208]
    bfi x6, x9, #29, #28
    add x16, x6, x8, asr #28
    sub v13.4s, v17.4s, v16.4s
    ldp x6, x11, [x1, #-32]
    addp v9.4s, v1.4s, v5.4s
    ldr x5, [x2, #48]
    sub x5, x5, x6
    stp q9, q13, [x28, #-608]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ldur d16, [x22, #57]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d30, [x23, #57]
    bfi x6, x8, #29, #28
    zip1 v16.2d, v16.2d, v30.2d
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #-16]
    ushr v29.2d, v16.2d, #1
    ldr x5, [x2, #56]
    sub x5, x5, x6
    ushr v30.2d, v16.2d, #29
    add x6, x6, x11, lsl #1
    trn1 v16.4s, v29.4s, v30.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    srshl v16.4s, v16.4s, v31.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ldur d17, [x22, #64]
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    ldur d30, [x23, #64]
    orr x4, x4, x10, lsl #36
    zip1 v17.2d, v17.2d, v30.2d
    str x4, [x0, #24]
    ubfx x4, x10, #28, #29
    ushr v29.2d, v17.2d, #2
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #29
    ushr v30.2d, v17.2d, #30
    str x4, [x0, #32]
    ubfx x4, x10, #35, #22
    trn1 v17.4s, v29.4s, v30.4s
    add x10, x17, x10, asr #57
    srshl v17.4s, v17.4s, v31.4s
    orr x4, x4, x10, lsl #22
    str x4, [x0, #40]
    zip1 v2.2d, v16.2d, v17.2d
    ubfx x4, x10, #42, #15
    add x10, x24, x10, asr #57
    zip2 v6.2d, v16.2d, v17.2d
    orr x4, x4, x10, lsl #15
    str x4, [x0, #48]
    str q2, [x3, #352]
    ubfx x4, x10, #49, #8
    str q6, [x20, #352]
    ldp x6, x11, [x1, #0]
    ldr x5, [x2, #64]
    sub v14.4s, v17.4s, v16.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    addp v10.4s, v2.4s, v6.4s
    sub x5, x5, x11
    stp q10, q14, [x28, #-320]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d16, [x22, #185]
    bfi x6, x8, #29, #28
    add x7, x6, x9, asr #28
    ldur d30, [x23, #185]
    ldp x6, x12, [x1, #16]
    ldr x5, [x2, #72]
    zip1 v16.2d, v16.2d, v30.2d
    sub x5, x5, x6
    ushr v29.2d, v16.2d, #3
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ushr v30.2d, v16.2d, #31
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    trn1 v16.4s, v29.4s, v30.4s
    bfi x6, x9, #29, #28
    add x16, x6, x8, asr #28
    srshl v16.4s, v16.4s, v31.4s
    ldp x6, x11, [x1, #32]
    ldur d17, [x22, #191]
    ldr x5, [x2, #80]
    sub x5, x5, x6
    ldur d30, [x23, #191]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    zip1 v17.2d, v17.2d, v30.2d
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ushr v29.2d, v17.2d, #12
    bfi x6, x8, #29, #28
    ushr v30.2d, v17.2d, #40
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #48]
    orr v30.16b, v30.16b, v28.16b
    ldr x5, [x2, #88]
    sub x5, x5, x6
    trn1 v17.4s, v29.4s, v30.4s
    add x6, x6, x11, lsl #1
    srshl v17.4s, v17.4s, v31.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    zip1 v3.2d, v16.2d, v17.2d
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    zip2 v7.2d, v16.2d, v17.2d
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    str q3, [x3, #496]
    orr x4, x4, x10, lsl #8
    str q7, [x20, #496]
    str x4, [x0, #56]
    ubfx x4, x10, #56, #1
    sub v15.4s, v17.4s, v16.4s
    add x10, x16, x10, asr #57
    bfi x4, x10, #1, #57
    addp v11.4s, v3.4s, v7.4s
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #58
    stp q11, q15, [x28, #-32]
    str x4, [x0, #64]
    sub v16.4s, v1.4s, v0.4s
    ubfx x4, x10, #6, #51
    add x10, x24, x10, asr #57
    sub v17.4s, v3.4s, v2.4s
    orr x4, x4, x10, lsl #51
    str x4, [x0, #72]
    sub v18.4s, v2.4s, v0.4s
    ubfx x4, x10, #13, #44
    ldp x6, x11, [x1, #64]
    sub v19.4s, v3.4s, v1.4s
    ldr x5, [x2, #96]
    sub v20.4s, v17.4s, v16.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q16, [x21, #64]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    str q17, [x21, #208]
    and x6, x6, #0x1fffffff
    str q18, [x21, #352]
    bfi x6, x8, #29, #28
    add x7, x6, x9, asr #28
    str q19, [x21, #496]
    ldp x6, x12, [x1, #80]
    ldr x5, [x2, #104]
    str q20, [x21, #640]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub v16.4s, v5.4s, v4.4s
    sub x5, x5, x12
    sub v17.4s, v7.4s, v6.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v18.4s, v6.4s, v4.4s
    bfi x6, x9, #29, #28
    add x16, x6, x8, asr #28
    sub v19.4s, v7.4s, v5.4s
    ldp x6, x11, [x1, #96]
    ldr x5, [x2, #112]
    sub v20.4s, v17.4s, v16.4s
    sub x5, x5, x6
    str q16, [x15, #64]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q17, [x15, #208]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q18, [x15, #352]
    bfi x6, x8, #29, #28
    add x17, x6, x9, asr #28
    str q19, [x15, #496]
    mov x6, xzr
    str q20, [x15, #640]
    mov x12, xzr
    ldr x5, [x2, #120]
    sub v21.4s, v9.4s, v8.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub v22.4s, v13.4s, v12.4s
    sub x5, x5, x12
    stp q21, q22, [x28, #256]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v21.4s, v11.4s, v10.4s
    bfi x6, x9, #29, #28
    add x24, x6, x8, asr #28
    sub v22.4s, v15.4s, v14.4s
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #44
    stp q21, q22, [x28, #544]
    str x4, [x0, #80]
    sub v21.4s, v10.4s, v8.4s
    ubfx x4, x10, #20, #37
    add x10, x16, x10, asr #57
    sub v22.4s, v14.4s, v12.4s
    orr x4, x4, x10, lsl #37
    str x4, [x0, #88]
    stp q21, q22, [x28, #832]
    ubfx x4, x10, #27, #30
    add x10, x17, x10, asr #57
    sub v21.4s, v11.4s, v9.4s
    orr x4, x4, x10, lsl #30
    sub v22.4s, v15.4s, v13.4s
    str x4, [x0, #96]
    ubfx x4, x10, #34, #23
    str q21, [x28, #1120]
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #23
    str q22, [x28, #1136]
    str x4, [x0, #104]
    ubfx x4, x10, #41, #16
    and x0, x4, #1
    sub x28, x28, #128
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
.p2align 2
.Lcompact_outer_offsets:
.word 206572208
.word 830483056
.word 853552096
.word 854600832
.word 864038512
.word 438311056
.word 439359776
.text
.p2align 6
.type .Lwide16384_pinned8192_wk_raw_streams, %function
.Lwide16384_pinned8192_wk_raw_streams:
    stp x19, x20, [sp, #-160]!
    add x3, sp, #16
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
    ldp x19, x20, [sp], #160
    ret
.size .Lwide16384_pinned8192_wk_raw_streams, .-.Lwide16384_pinned8192_wk_raw_streams
.p2align 6
.type .Lwide16384_pinned8192_wk_fused_short9, %function
.Lwide16384_pinned8192_wk_fused_short9:
    add x5, x0, #560
slothy_zone40_begin:
    ldp q0, q1, [x1, #0]
    ldp q9, q10, [x2, #0]
    ldp q2, q3, [x1, #32]
    ldp q11, q12, [x2, #32]
    ldp q4, q5, [x1, #64]
    ldp q13, q14, [x2, #64]
    ldp q6, q7, [x1, #96]
    ldp q15, q16, [x2, #96]
    ldr q8, [x1, #128]
    ldr q17, [x2, #128]
    add x5, x0, #560
    ldp w13, w14, [x3, #-16]
    sub w15, w14, w13
    ldp w16, w17, [x3, #-8]
    sub w19, w17, w16
    smull v19.2d, v0.2s, v9.2s
    smull x1, w13, w16
    smull2 v20.2d, v0.4s, v9.4s
    smull x2, w14, w17
    ldr d28, [x3, #0]
    ldr d29, [x3, #8]
    smull v21.2d, v28.2s, v29.2s
    smull x6, w15, w19
    ldp w20, w21, [x3, #24]
    sub w24, w21, w20
    smull v22.2d, v0.2s, v10.2s
    smull x7, w13, w20
    smull2 v23.2d, v0.4s, v10.4s
    smull x8, w14, w21
    ldr d30, [x3, #40]
    smull v24.2d, v28.2s, v30.2s
    smull x9, w15, w24
    ldp w26, w27, [x3, #56]
    sub w25, w27, w26
    smull v25.2d, v0.2s, v11.2s
    smull x10, w13, w26
    smull2 v26.2d, v0.4s, v11.4s
    smull x11, w14, w27
    ldr d31, [x3, #72]
    smull v27.2d, v28.2s, v31.2s
    smull x12, w15, w25
    ldp w13, w14, [x3, #16]
    sub w15, w14, w13
    smlal v22.2d, v1.2s, v9.2s
    smaddl x7, w13, w16, x7
    smlal2 v23.2d, v1.4s, v9.4s
    smaddl x8, w14, w17, x8
    ldr d28, [x3, #32]
    smlal v24.2d, v28.2s, v29.2s
    smaddl x9, w15, w19, x9
    smlal v25.2d, v1.2s, v10.2s
    smaddl x10, w13, w20, x10
    smlal2 v26.2d, v1.4s, v10.4s
    smaddl x11, w14, w21, x11
    smlal v27.2d, v28.2s, v30.2s
    smaddl x12, w15, w24, x12
    ldp w13, w14, [x3, #48]
    sub w15, w14, w13
    smlal v25.2d, v2.2s, v9.2s
    smaddl x10, w13, w16, x10
    smlal2 v26.2d, v2.4s, v9.4s
    smaddl x11, w14, w17, x11
    ldr d28, [x3, #64]
    smlal v27.2d, v28.2s, v29.2s
    smaddl x12, w15, w19, x12
    sub v21.2d, v19.2d, v21.2d
    sub x6, x1, x6
    add v21.2d, v21.2d, v20.2d
    add x6, x6, x2
    stp q19, q21, [x0, #0]
    stp x1, x6, [x5, #0]
    sub v24.2d, v22.2d, v24.2d
    sub x9, x7, x9
    add v24.2d, v24.2d, v23.2d
    add x9, x9, x8
    add v22.2d, v22.2d, v20.2d
    add x7, x7, x2
    stp q22, q24, [x0, #32]
    stp x7, x9, [x5, #16]
    sub v27.2d, v25.2d, v27.2d
    sub x12, x10, x12
    add v27.2d, v27.2d, v26.2d
    add x12, x12, x11
    add v25.2d, v25.2d, v23.2d
    add x10, x10, x8
    stp q25, q27, [x0, #64]
    stp x10, x12, [x5, #32]
    ldp w13, w14, [x3, #144]
    sub w15, w14, w13
    smull v24.2d, v5.2s, v9.2s
    smull x9, w13, w16
    smull2 v25.2d, v5.4s, v9.4s
    smull x10, w14, w17
    ldr d28, [x3, #160]
    smull v27.2d, v28.2s, v29.2s
    smull x12, w15, w19
    ldp w13, w14, [x3, #112]
    sub w15, w14, w13
    smull v21.2d, v4.2s, v9.2s
    smull x6, w13, w16
    smull2 v22.2d, v4.4s, v9.4s
    smull x7, w14, w17
    ldr d28, [x3, #128]
    smull v23.2d, v28.2s, v29.2s
    smull x8, w15, w19
    smlal v24.2d, v4.2s, v10.2s
    smaddl x9, w13, w20, x9
    smlal2 v25.2d, v4.4s, v10.4s
    smaddl x10, w14, w21, x10
    smlal v27.2d, v28.2s, v30.2s
    smaddl x12, w15, w24, x12
    ldp w13, w14, [x3, #80]
    sub w15, w14, w13
    smull v18.2d, v3.2s, v9.2s
    smull x4, w13, w16
    smull2 v19.2d, v3.4s, v9.4s
    smull x1, w14, w17
    ldr d28, [x3, #96]
    smull v20.2d, v28.2s, v29.2s
    smull x2, w15, w19
    smlal v21.2d, v3.2s, v10.2s
    smaddl x6, w13, w20, x6
    smlal2 v22.2d, v3.4s, v10.4s
    smaddl x7, w14, w21, x7
    smlal v23.2d, v28.2s, v30.2s
    smaddl x8, w15, w24, x8
    smlal v24.2d, v3.2s, v11.2s
    smaddl x9, w13, w26, x9
    smlal2 v25.2d, v3.4s, v11.4s
    smaddl x10, w14, w27, x10
    smlal v27.2d, v28.2s, v31.2s
    smaddl x12, w15, w25, x12
    ldp w16, w17, [x3, #48]
    sub w19, w17, w16
    smlal v18.2d, v2.2s, v10.2s
    smaddl x4, w16, w20, x4
    smlal2 v19.2d, v2.4s, v10.4s
    smaddl x1, w17, w21, x1
    ldr d29, [x3, #64]
    smlal v20.2d, v29.2s, v30.2s
    smaddl x2, w19, w24, x2
    smlal v21.2d, v2.2s, v11.2s
    smaddl x6, w16, w26, x6
    smlal2 v22.2d, v2.4s, v11.4s
    smaddl x7, w17, w27, x7
    smlal v23.2d, v29.2s, v31.2s
    smaddl x8, w19, w25, x8
    ldp w20, w21, [x3, #88]
    sub w24, w21, w20
    smlal v24.2d, v2.2s, v12.2s
    smaddl x9, w16, w20, x9
    smlal2 v25.2d, v2.4s, v12.4s
    smaddl x10, w17, w21, x10
    ldr d30, [x3, #104]
    smlal v27.2d, v29.2s, v30.2s
    smaddl x12, w19, w24, x12
    ldp w13, w14, [x3, #16]
    sub w15, w14, w13
    smlal v18.2d, v1.2s, v11.2s
    smaddl x4, w13, w26, x4
    smlal2 v19.2d, v1.4s, v11.4s
    smaddl x1, w14, w27, x1
    ldr d28, [x3, #32]
    smlal v20.2d, v28.2s, v31.2s
    smaddl x2, w15, w25, x2
    smlal v21.2d, v1.2s, v12.2s
    smaddl x6, w13, w20, x6
    smlal2 v22.2d, v1.4s, v12.4s
    smaddl x7, w14, w21, x7
    smlal v23.2d, v28.2s, v30.2s
    smaddl x8, w15, w24, x8
    ldp w26, w27, [x3, #120]
    sub w25, w27, w26
    smlal v24.2d, v1.2s, v13.2s
    smaddl x9, w13, w26, x9
    smlal2 v25.2d, v1.4s, v13.4s
    smaddl x10, w14, w27, x10
    ldr d31, [x3, #136]
    smlal v27.2d, v28.2s, v31.2s
    smaddl x12, w15, w25, x12
    ldp w16, w17, [x3, #-16]
    sub w19, w17, w16
    smlal v18.2d, v0.2s, v12.2s
    smaddl x4, w16, w20, x4
    smlal2 v19.2d, v0.4s, v12.4s
    smaddl x1, w17, w21, x1
    ldr d29, [x3, #0]
    smlal v20.2d, v29.2s, v30.2s
    smaddl x2, w19, w24, x2
    smlal v21.2d, v0.2s, v13.2s
    smaddl x6, w16, w26, x6
    smlal2 v22.2d, v0.4s, v13.4s
    smaddl x7, w17, w27, x7
    smlal v23.2d, v29.2s, v31.2s
    smaddl x8, w19, w25, x8
    ldp w20, w21, [x3, #152]
    sub w24, w21, w20
    smlal v24.2d, v0.2s, v14.2s
    smaddl x9, w16, w20, x9
    smlal2 v25.2d, v0.4s, v14.4s
    smaddl x10, w17, w21, x10
    ldr d30, [x3, #168]
    smlal v27.2d, v29.2s, v30.2s
    smaddl x12, w19, w24, x12
    sub v20.2d, v18.2d, v20.2d
    sub x2, x4, x2
    add v20.2d, v20.2d, v19.2d
    add x2, x2, x1
    add v18.2d, v18.2d, v26.2d
    add x4, x4, x11
    stp q18, q20, [x0, #96]
    stp x4, x2, [x5, #48]
    sub v23.2d, v21.2d, v23.2d
    sub x8, x6, x8
    add v23.2d, v23.2d, v22.2d
    add x8, x8, x7
    add v21.2d, v21.2d, v19.2d
    add x6, x6, x1
    stp q21, q23, [x0, #128]
    stp x6, x8, [x5, #64]
    sub v27.2d, v24.2d, v27.2d
    sub x12, x9, x12
    add v27.2d, v27.2d, v25.2d
    add x12, x12, x10
    add v24.2d, v24.2d, v22.2d
    add x9, x9, x7
    stp q24, q27, [x0, #160]
    stp x9, x12, [x5, #80]
    ldp w26, w27, [x3, #184]
    sub w25, w27, w26
    smull v18.2d, v0.2s, v15.2s
    smull x4, w16, w26
    smull2 v19.2d, v0.4s, v15.4s
    smull x1, w17, w27
    ldr d31, [x3, #200]
    smull v20.2d, v29.2s, v31.2s
    smull x2, w19, w25
    ldp w26, w27, [x3, #216]
    sub w25, w27, w26
    smull v21.2d, v0.2s, v16.2s
    smull x6, w16, w26
    smull2 v22.2d, v0.4s, v16.4s
    smull x7, w17, w27
    ldr d31, [x3, #232]
    smull v23.2d, v29.2s, v31.2s
    smull x8, w19, w25
    ldp w26, w27, [x3, #248]
    sub w25, w27, w26
    smull v24.2d, v0.2s, v17.2s
    smull x9, w16, w26
    smull2 v26.2d, v0.4s, v17.4s
    smull x11, w17, w27
    ldr d31, [x3, #264]
    smull v27.2d, v29.2s, v31.2s
    smull x12, w19, w25
    smlal v18.2d, v1.2s, v14.2s
    smaddl x4, w13, w20, x4
    smlal2 v19.2d, v1.4s, v14.4s
    smaddl x1, w14, w21, x1
    smlal v20.2d, v28.2s, v30.2s
    smaddl x2, w15, w24, x2
    ldp w16, w17, [x3, #184]
    sub w19, w17, w16
    smlal v21.2d, v1.2s, v15.2s
    smaddl x6, w13, w16, x6
    smlal2 v22.2d, v1.4s, v15.4s
    smaddl x7, w14, w17, x7
    ldr d29, [x3, #200]
    smlal v23.2d, v28.2s, v29.2s
    smaddl x8, w15, w19, x8
    ldp w26, w27, [x3, #216]
    sub w25, w27, w26
    smlal v24.2d, v1.2s, v16.2s
    smaddl x9, w13, w26, x9
    smlal2 v26.2d, v1.4s, v16.4s
    smaddl x11, w14, w27, x11
    ldr d31, [x3, #232]
    smlal v27.2d, v28.2s, v31.2s
    smaddl x12, w15, w25, x12
    ldp w13, w14, [x3, #48]
    sub w15, w14, w13
    ldp w26, w27, [x3, #120]
    sub w25, w27, w26
    smlal v18.2d, v2.2s, v13.2s
    smaddl x4, w13, w26, x4
    smlal2 v19.2d, v2.4s, v13.4s
    smaddl x1, w14, w27, x1
    ldr d28, [x3, #64]
    ldr d31, [x3, #136]
    smlal v20.2d, v28.2s, v31.2s
    smaddl x2, w15, w25, x2
    smlal v21.2d, v2.2s, v14.2s
    smaddl x6, w13, w20, x6
    smlal2 v22.2d, v2.4s, v14.4s
    smaddl x7, w14, w21, x7
    smlal v23.2d, v28.2s, v30.2s
    smaddl x8, w15, w24, x8
    smlal v24.2d, v2.2s, v15.2s
    smaddl x9, w13, w16, x9
    smlal2 v26.2d, v2.4s, v15.4s
    smaddl x11, w14, w17, x11
    smlal v27.2d, v28.2s, v29.2s
    smaddl x12, w15, w19, x12
    ldp w13, w14, [x3, #80]
    sub w15, w14, w13
    ldp w16, w17, [x3, #88]
    sub w19, w17, w16
    smlal v18.2d, v3.2s, v12.2s
    smaddl x4, w13, w16, x4
    smlal2 v19.2d, v3.4s, v12.4s
    smaddl x1, w14, w17, x1
    ldr d28, [x3, #96]
    ldr d29, [x3, #104]
    smlal v20.2d, v28.2s, v29.2s
    smaddl x2, w15, w19, x2
    smlal v21.2d, v3.2s, v13.2s
    smaddl x6, w13, w26, x6
    smlal2 v22.2d, v3.4s, v13.4s
    smaddl x7, w14, w27, x7
    smlal v23.2d, v28.2s, v31.2s
    smaddl x8, w15, w25, x8
    smlal v24.2d, v3.2s, v14.2s
    smaddl x9, w13, w20, x9
    smlal2 v26.2d, v3.4s, v14.4s
    smaddl x11, w14, w21, x11
    smlal v27.2d, v28.2s, v30.2s
    smaddl x12, w15, w24, x12
    ldp w13, w14, [x3, #112]
    sub w15, w14, w13
    ldp w20, w21, [x3, #56]
    sub w24, w21, w20
    smlal v18.2d, v4.2s, v11.2s
    smaddl x4, w13, w20, x4
    smlal2 v19.2d, v4.4s, v11.4s
    smaddl x1, w14, w21, x1
    ldr d28, [x3, #128]
    ldr d30, [x3, #72]
    smlal v20.2d, v28.2s, v30.2s
    smaddl x2, w15, w24, x2
    smlal v21.2d, v4.2s, v12.2s
    smaddl x6, w13, w16, x6
    smlal2 v22.2d, v4.4s, v12.4s
    smaddl x7, w14, w17, x7
    smlal v23.2d, v28.2s, v29.2s
    smaddl x8, w15, w19, x8
    smlal v24.2d, v4.2s, v13.2s
    smaddl x9, w13, w26, x9
    smlal2 v26.2d, v4.4s, v13.4s
    smaddl x11, w14, w27, x11
    smlal v27.2d, v28.2s, v31.2s
    smaddl x12, w15, w25, x12
    ldp w13, w14, [x3, #144]
    sub w15, w14, w13
    ldp w26, w27, [x3, #24]
    sub w25, w27, w26
    smlal v18.2d, v5.2s, v10.2s
    smaddl x4, w13, w26, x4
    smlal2 v19.2d, v5.4s, v10.4s
    smaddl x1, w14, w27, x1
    ldr d28, [x3, #160]
    ldr d31, [x3, #40]
    smlal v20.2d, v28.2s, v31.2s
    smaddl x2, w15, w25, x2
    smlal v21.2d, v5.2s, v11.2s
    smaddl x6, w13, w20, x6
    smlal2 v22.2d, v5.4s, v11.4s
    smaddl x7, w14, w21, x7
    smlal v23.2d, v28.2s, v30.2s
    smaddl x8, w15, w24, x8
    smlal v24.2d, v5.2s, v12.2s
    smaddl x9, w13, w16, x9
    smlal2 v26.2d, v5.4s, v12.4s
    smaddl x11, w14, w17, x11
    smlal v27.2d, v28.2s, v29.2s
    smaddl x12, w15, w19, x12
    ldp w13, w14, [x3, #176]
    sub w15, w14, w13
    ldp w16, w17, [x3, #-8]
    sub w19, w17, w16
    smlal v18.2d, v6.2s, v9.2s
    smaddl x4, w13, w16, x4
    smlal2 v19.2d, v6.4s, v9.4s
    smaddl x1, w14, w17, x1
    ldr d28, [x3, #192]
    ldr d29, [x3, #8]
    smlal v20.2d, v28.2s, v29.2s
    smaddl x2, w15, w19, x2
    smlal v21.2d, v6.2s, v10.2s
    smaddl x6, w13, w26, x6
    smlal2 v22.2d, v6.4s, v10.4s
    smaddl x7, w14, w27, x7
    smlal v23.2d, v28.2s, v31.2s
    smaddl x8, w15, w25, x8
    smlal v24.2d, v6.2s, v11.2s
    smaddl x9, w13, w20, x9
    smlal2 v26.2d, v6.4s, v11.4s
    smaddl x11, w14, w21, x11
    smlal v27.2d, v28.2s, v30.2s
    smaddl x12, w15, w24, x12
    ldp w13, w14, [x3, #208]
    sub w15, w14, w13
    smlal v21.2d, v7.2s, v9.2s
    smaddl x6, w13, w16, x6
    smlal2 v22.2d, v7.4s, v9.4s
    smaddl x7, w14, w17, x7
    ldr d28, [x3, #224]
    smlal v23.2d, v28.2s, v29.2s
    smaddl x8, w15, w19, x8
    smlal v24.2d, v7.2s, v10.2s
    smaddl x9, w13, w26, x9
    smlal2 v26.2d, v7.4s, v10.4s
    smaddl x11, w14, w27, x11
    smlal v27.2d, v28.2s, v31.2s
    smaddl x12, w15, w25, x12
    ldp w13, w14, [x3, #240]
    sub w15, w14, w13
    smlal v24.2d, v8.2s, v9.2s
    smaddl x9, w13, w16, x9
    smlal2 v26.2d, v8.4s, v9.4s
    smaddl x11, w14, w17, x11
    ldr d28, [x3, #256]
    smlal v27.2d, v28.2s, v29.2s
    smaddl x12, w15, w19, x12
    sub v20.2d, v18.2d, v20.2d
    sub x2, x4, x2
    add v20.2d, v20.2d, v19.2d
    add x2, x2, x1
    add v18.2d, v18.2d, v25.2d
    add x4, x4, x10
    stp q18, q20, [x0, #192]
    stp x4, x2, [x5, #96]
    sub v23.2d, v21.2d, v23.2d
    sub x8, x6, x8
    add v23.2d, v23.2d, v22.2d
    add x8, x8, x7
    add v21.2d, v21.2d, v19.2d
    add x6, x6, x1
    stp q21, q23, [x0, #224]
    stp x6, x8, [x5, #112]
    sub v27.2d, v24.2d, v27.2d
    sub x12, x9, x12
    add v27.2d, v27.2d, v26.2d
    add x12, x12, x11
    add v24.2d, v24.2d, v22.2d
    add x9, x9, x7
    stp q24, q27, [x0, #256]
    stp x9, x12, [x5, #128]
    smull v18.2d, v8.2s, v10.2s
    smull x4, w13, w26
    smull2 v19.2d, v8.4s, v10.4s
    smull x1, w14, w27
    smull v20.2d, v28.2s, v31.2s
    smull x2, w15, w25
    smull v21.2d, v8.2s, v11.2s
    smull x6, w13, w20
    smull2 v22.2d, v8.4s, v11.4s
    smull x7, w14, w21
    smull v23.2d, v28.2s, v30.2s
    smull x8, w15, w24
    ldp w26, w27, [x3, #88]
    sub w25, w27, w26
    smull v24.2d, v8.2s, v12.2s
    smull x9, w13, w26
    smull2 v25.2d, v8.4s, v12.4s
    smull x10, w14, w27
    ldr d31, [x3, #104]
    smull v27.2d, v28.2s, v31.2s
    smull x12, w15, w25
    ldp w16, w17, [x3, #208]
    sub w19, w17, w16
    smlal v18.2d, v7.2s, v11.2s
    smaddl x4, w16, w20, x4
    smlal2 v19.2d, v7.4s, v11.4s
    smaddl x1, w17, w21, x1
    ldr d29, [x3, #224]
    smlal v20.2d, v29.2s, v30.2s
    smaddl x2, w19, w24, x2
    smlal v21.2d, v7.2s, v12.2s
    smaddl x6, w16, w26, x6
    smlal2 v22.2d, v7.4s, v12.4s
    smaddl x7, w17, w27, x7
    smlal v23.2d, v29.2s, v31.2s
    smaddl x8, w19, w25, x8
    ldp w20, w21, [x3, #120]
    sub w24, w21, w20
    smlal v24.2d, v7.2s, v13.2s
    smaddl x9, w16, w20, x9
    smlal2 v25.2d, v7.4s, v13.4s
    smaddl x10, w17, w21, x10
    ldr d30, [x3, #136]
    smlal v27.2d, v29.2s, v30.2s
    smaddl x12, w19, w24, x12
    ldp w13, w14, [x3, #176]
    sub w15, w14, w13
    smlal v18.2d, v6.2s, v12.2s
    smaddl x4, w13, w26, x4
    smlal2 v19.2d, v6.4s, v12.4s
    smaddl x1, w14, w27, x1
    ldr d28, [x3, #192]
    smlal v20.2d, v28.2s, v31.2s
    smaddl x2, w15, w25, x2
    smlal v21.2d, v6.2s, v13.2s
    smaddl x6, w13, w20, x6
    smlal2 v22.2d, v6.4s, v13.4s
    smaddl x7, w14, w21, x7
    smlal v23.2d, v28.2s, v30.2s
    smaddl x8, w15, w24, x8
    ldp w26, w27, [x3, #152]
    sub w25, w27, w26
    smlal v24.2d, v6.2s, v14.2s
    smaddl x9, w13, w26, x9
    smlal2 v25.2d, v6.4s, v14.4s
    smaddl x10, w14, w27, x10
    ldr d31, [x3, #168]
    smlal v27.2d, v28.2s, v31.2s
    smaddl x12, w15, w25, x12
    ldp w16, w17, [x3, #144]
    sub w19, w17, w16
    smlal v18.2d, v5.2s, v13.2s
    smaddl x4, w16, w20, x4
    smlal2 v19.2d, v5.4s, v13.4s
    smaddl x1, w17, w21, x1
    ldr d29, [x3, #160]
    smlal v20.2d, v29.2s, v30.2s
    smaddl x2, w19, w24, x2
    smlal v21.2d, v5.2s, v14.2s
    smaddl x6, w16, w26, x6
    smlal2 v22.2d, v5.4s, v14.4s
    smaddl x7, w17, w27, x7
    smlal v23.2d, v29.2s, v31.2s
    smaddl x8, w19, w25, x8
    ldp w20, w21, [x3, #184]
    sub w24, w21, w20
    smlal v24.2d, v5.2s, v15.2s
    smaddl x9, w16, w20, x9
    smlal2 v25.2d, v5.4s, v15.4s
    smaddl x10, w17, w21, x10
    ldr d30, [x3, #200]
    smlal v27.2d, v29.2s, v30.2s
    smaddl x12, w19, w24, x12
    ldp w13, w14, [x3, #112]
    sub w15, w14, w13
    smlal v18.2d, v4.2s, v14.2s
    smaddl x4, w13, w26, x4
    smlal2 v19.2d, v4.4s, v14.4s
    smaddl x1, w14, w27, x1
    ldr d28, [x3, #128]
    smlal v20.2d, v28.2s, v31.2s
    smaddl x2, w15, w25, x2
    smlal v21.2d, v4.2s, v15.2s
    smaddl x6, w13, w20, x6
    smlal2 v22.2d, v4.4s, v15.4s
    smaddl x7, w14, w21, x7
    smlal v23.2d, v28.2s, v30.2s
    smaddl x8, w15, w24, x8
    ldp w26, w27, [x3, #216]
    sub w25, w27, w26
    smlal v24.2d, v4.2s, v16.2s
    smaddl x9, w13, w26, x9
    smlal2 v25.2d, v4.4s, v16.4s
    smaddl x10, w14, w27, x10
    ldr d31, [x3, #232]
    smlal v27.2d, v28.2s, v31.2s
    smaddl x12, w15, w25, x12
    ldp w16, w17, [x3, #80]
    sub w19, w17, w16
    smlal v18.2d, v3.2s, v15.2s
    smaddl x4, w16, w20, x4
    smlal2 v19.2d, v3.4s, v15.4s
    smaddl x1, w17, w21, x1
    ldr d29, [x3, #96]
    smlal v20.2d, v29.2s, v30.2s
    smaddl x2, w19, w24, x2
    smlal v21.2d, v3.2s, v16.2s
    smaddl x6, w16, w26, x6
    smlal2 v22.2d, v3.4s, v16.4s
    smaddl x7, w17, w27, x7
    smlal v23.2d, v29.2s, v31.2s
    smaddl x8, w19, w25, x8
    ldp w20, w21, [x3, #248]
    sub w24, w21, w20
    smlal v24.2d, v3.2s, v17.2s
    smaddl x9, w16, w20, x9
    smlal2 v25.2d, v3.4s, v17.4s
    smaddl x10, w17, w21, x10
    ldr d30, [x3, #264]
    smlal v27.2d, v29.2s, v30.2s
    smaddl x12, w19, w24, x12
    ldp w16, w17, [x3, #48]
    sub w19, w17, w16
    smlal v18.2d, v2.2s, v16.2s
    smaddl x4, w16, w26, x4
    smlal2 v19.2d, v2.4s, v16.4s
    smaddl x1, w17, w27, x1
    ldr d29, [x3, #64]
    smlal v20.2d, v29.2s, v31.2s
    smaddl x2, w19, w25, x2
    smlal v21.2d, v2.2s, v17.2s
    smaddl x6, w16, w20, x6
    smlal2 v22.2d, v2.4s, v17.4s
    smaddl x7, w17, w21, x7
    smlal v23.2d, v29.2s, v30.2s
    smaddl x8, w19, w24, x8
    ldp w16, w17, [x3, #16]
    sub w19, w17, w16
    smlal v18.2d, v1.2s, v17.2s
    smaddl x4, w16, w20, x4
    smlal2 v19.2d, v1.4s, v17.4s
    smaddl x1, w17, w21, x1
    ldr d29, [x3, #32]
    smlal v20.2d, v29.2s, v30.2s
    smaddl x2, w19, w24, x2
    sub v20.2d, v18.2d, v20.2d
    sub x2, x4, x2
    add v20.2d, v20.2d, v19.2d
    add x2, x2, x1
    add v18.2d, v18.2d, v26.2d
    add x4, x4, x11
    stp q18, q20, [x0, #288]
    stp x4, x2, [x5, #144]
    sub v23.2d, v21.2d, v23.2d
    sub x8, x6, x8
    add v23.2d, v23.2d, v22.2d
    add x8, x8, x7
    add v21.2d, v21.2d, v19.2d
    add x6, x6, x1
    stp q21, q23, [x0, #320]
    stp x6, x8, [x5, #160]
    sub v27.2d, v24.2d, v27.2d
    sub x12, x9, x12
    add v27.2d, v27.2d, v25.2d
    add x12, x12, x10
    add v24.2d, v24.2d, v22.2d
    add x9, x9, x7
    stp q24, q27, [x0, #352]
    stp x9, x12, [x5, #176]
    smull v18.2d, v4.2s, v17.2s
    smull x4, w13, w20
    smull2 v19.2d, v4.4s, v17.4s
    smull x1, w14, w21
    smull v20.2d, v28.2s, v30.2s
    smull x2, w15, w24
    ldp w13, w14, [x3, #144]
    sub w15, w14, w13
    smlal v18.2d, v5.2s, v16.2s
    smaddl x4, w13, w26, x4
    smlal2 v19.2d, v5.4s, v16.4s
    smaddl x1, w14, w27, x1
    ldr d28, [x3, #160]
    smlal v20.2d, v28.2s, v31.2s
    smaddl x2, w15, w25, x2
    smull v21.2d, v5.2s, v17.2s
    smull x6, w13, w20
    smull2 v22.2d, v5.4s, v17.4s
    smull x7, w14, w21
    smull v23.2d, v28.2s, v30.2s
    smull x8, w15, w24
    ldp w16, w17, [x3, #176]
    sub w19, w17, w16
    ldp w13, w14, [x3, #184]
    sub w15, w14, w13
    smlal v18.2d, v6.2s, v15.2s
    smaddl x4, w16, w13, x4
    smlal2 v19.2d, v6.4s, v15.4s
    smaddl x1, w17, w14, x1
    ldr d29, [x3, #192]
    ldr d28, [x3, #200]
    smlal v20.2d, v29.2s, v28.2s
    smaddl x2, w19, w15, x2
    smlal v21.2d, v6.2s, v16.2s
    smaddl x6, w16, w26, x6
    smlal2 v22.2d, v6.4s, v16.4s
    smaddl x7, w17, w27, x7
    smlal v23.2d, v29.2s, v31.2s
    smaddl x8, w19, w25, x8
    smull v24.2d, v6.2s, v17.2s
    smull x9, w16, w20
    smull2 v26.2d, v6.4s, v17.4s
    smull x11, w17, w21
    smull v27.2d, v29.2s, v30.2s
    smull x12, w19, w24
    ldp w16, w17, [x3, #208]
    sub w19, w17, w16
    ldp w20, w21, [x3, #152]
    sub w24, w21, w20
    smlal v18.2d, v7.2s, v14.2s
    smaddl x4, w16, w20, x4
    smlal2 v19.2d, v7.4s, v14.4s
    smaddl x1, w17, w21, x1
    ldr d29, [x3, #224]
    ldr d30, [x3, #168]
    smlal v20.2d, v29.2s, v30.2s
    smaddl x2, w19, w24, x2
    smlal v21.2d, v7.2s, v15.2s
    smaddl x6, w16, w13, x6
    smlal2 v22.2d, v7.4s, v15.4s
    smaddl x7, w17, w14, x7
    smlal v23.2d, v29.2s, v28.2s
    smaddl x8, w19, w15, x8
    smlal v24.2d, v7.2s, v16.2s
    smaddl x9, w16, w26, x9
    smlal2 v26.2d, v7.4s, v16.4s
    smaddl x11, w17, w27, x11
    smlal v27.2d, v29.2s, v31.2s
    smaddl x12, w19, w25, x12
    ldp w16, w17, [x3, #240]
    sub w19, w17, w16
    ldp w26, w27, [x3, #120]
    sub w25, w27, w26
    smlal v18.2d, v8.2s, v13.2s
    smaddl x4, w16, w26, x4
    smlal2 v19.2d, v8.4s, v13.4s
    smaddl x1, w17, w27, x1
    ldr d29, [x3, #256]
    ldr d31, [x3, #136]
    smlal v20.2d, v29.2s, v31.2s
    smaddl x2, w19, w25, x2
    smlal v21.2d, v8.2s, v14.2s
    smaddl x6, w16, w20, x6
    smlal2 v22.2d, v8.4s, v14.4s
    smaddl x7, w17, w21, x7
    smlal v23.2d, v29.2s, v30.2s
    smaddl x8, w19, w24, x8
    smlal v24.2d, v8.2s, v15.2s
    smaddl x9, w16, w13, x9
    smlal2 v26.2d, v8.4s, v15.4s
    smaddl x11, w17, w14, x11
    smlal v27.2d, v29.2s, v28.2s
    smaddl x12, w19, w15, x12
    sub v20.2d, v18.2d, v20.2d
    sub x2, x4, x2
    add v20.2d, v20.2d, v19.2d
    add x2, x2, x1
    add v18.2d, v18.2d, v25.2d
    add x4, x4, x10
    stp q18, q20, [x0, #384]
    stp x4, x2, [x5, #192]
    sub v23.2d, v21.2d, v23.2d
    sub x8, x6, x8
    add v23.2d, v23.2d, v22.2d
    add x8, x8, x7
    add v21.2d, v21.2d, v19.2d
    add x6, x6, x1
    stp q21, q23, [x0, #416]
    stp x6, x8, [x5, #208]
    sub v27.2d, v24.2d, v27.2d
    sub x12, x9, x12
    add v27.2d, v27.2d, v26.2d
    add x12, x12, x11
    add v24.2d, v24.2d, v22.2d
    add x9, x9, x7
    stp q24, q27, [x0, #448]
    stp x9, x12, [x5, #224]
    ldp w13, w14, [x3, #216]
    sub w15, w14, w13
    smull v18.2d, v8.2s, v16.2s
    smull x4, w16, w13
    smull2 v19.2d, v8.4s, v16.4s
    smull x1, w17, w14
    ldr d28, [x3, #232]
    smull v20.2d, v29.2s, v28.2s
    smull x2, w19, w15
    ldp w20, w21, [x3, #248]
    sub w24, w21, w20
    smull v21.2d, v8.2s, v17.2s
    smull x6, w16, w20
    smull2 v22.2d, v8.4s, v17.4s
    smull x7, w17, w21
    ldr d30, [x3, #264]
    smull v23.2d, v29.2s, v30.2s
    smull x8, w19, w24
    ldp w16, w17, [x3, #208]
    sub w19, w17, w16
    smlal v18.2d, v7.2s, v17.2s
    smaddl x4, w16, w20, x4
    smlal2 v19.2d, v7.4s, v17.4s
    smaddl x1, w17, w21, x1
    ldr d29, [x3, #224]
    smlal v20.2d, v29.2s, v30.2s
    smaddl x2, w19, w24, x2
    sub v20.2d, v18.2d, v20.2d
    sub x2, x4, x2
    add v20.2d, v20.2d, v19.2d
    add x2, x2, x1
    add v18.2d, v18.2d, v26.2d
    add x4, x4, x11
    stp q18, q20, [x0, #480]
    stp x4, x2, [x5, #240]
    sub v23.2d, v21.2d, v23.2d
    sub x8, x6, x8
    add v23.2d, v23.2d, v22.2d
    add x8, x8, x7
    add v21.2d, v21.2d, v19.2d
    add x6, x6, x1
    stp q21, q23, [x0, #512]
    stp x6, x8, [x5, #256]
    str q22, [x0, #544]
    str x7, [x5, #272]
slothy_zone40_end:
    ret
.size .Lwide16384_pinned8192_wk_fused_short9, .-.Lwide16384_pinned8192_wk_fused_short9
.text
.p2align 5
.Lwide16384_pinned8192_wk_project_joint:
    mov x4, #8
    add x3, x3, #496
    add x6, x2, #432
.Lwide16384_pinned8192_joint_loop:
    add x29, x0, #1024
    ldr q0, [x1, #0]
    ldr q1, [x1, #288]
    ldr q2, [x1, #848]
    ldr q3, [x1, #1136]
    ldr q4, [x1, #1696]
    ldp x8, x9, [x3, #-496]
    ldr q5, [x1, #1984]
    ldp x10, x11, [x3, #-352]
    add v1.2d, v1.2d, v2.2d
    ldp x12, x13, [x3, #352]
    add v2.2d, v1.2d, v0.2d
    ldp x14, x15, [x3, #496]
    add v1.2d, v1.2d, v3.2d
    sub v2.2d, v2.2d, v4.2d
    add x5, x3, #1696
    ldp x16, x17, [x5, #-496]
    sub v1.2d, v1.2d, v5.2d
    ldp x19, x20, [x5, #-352]
    add x10, x10, x12
    add x11, x11, x13
    ldr q4, [x1, #2544]
    add x12, x10, x8
    ldr q5, [x1, #2832]
    add x13, x11, x9
    ldr q6, [x1, #3392]
    add x10, x10, x14
    ldr q7, [x1, #3680]
    add x11, x11, x15
    ldr q16, [x1, #4240]
    ldr q17, [x1, #4528]
    sub x16, x12, x16
    add v5.2d, v5.2d, v6.2d
    sub x17, x13, x17
    add v6.2d, v5.2d, v4.2d
    sub x19, x10, x19
    add v5.2d, v5.2d, v7.2d
    sub x20, x11, x20
    sub v6.2d, v6.2d, v16.2d
    sub v5.2d, v5.2d, v17.2d
    stp x16, x17, [x6, #-288]
    add v1.2d, v1.2d, v4.2d
    add v4.2d, v1.2d, v0.2d
    add v1.2d, v1.2d, v5.2d
    ldp x10, x11, [x5, #352]
    add v3.2d, v3.2d, v6.2d
    ldp x12, x13, [x5, #496]
    add v6.2d, v3.2d, v2.2d
    add x5, x5, #1696
    ldp x21, x22, [x5, #-496]
    add v3.2d, v3.2d, v7.2d
    ldp x23, x24, [x5, #-352]
    ldr q16, [x1, #5088]
    ldp x25, x26, [x5, #352]
    ldr q17, [x1, #5376]
    ldp x27, x28, [x5, #496]
    ldr q18, [x1, #5936]
    ldr q19, [x1, #6224]
    add x12, x12, x21
    ldr q20, [x1, #6784]
    add x13, x13, x22
    ldr q21, [x1, #7072]
    add x21, x12, x10
    add v17.2d, v17.2d, v18.2d
    add x22, x13, x11
    add v18.2d, v17.2d, v16.2d
    add x12, x12, x23
    add v17.2d, v17.2d, v19.2d
    add x13, x13, x24
    sub v18.2d, v18.2d, v20.2d
    sub x25, x21, x25
    sub v17.2d, v17.2d, v21.2d
    sub v4.2d, v4.2d, v16.2d
    sub x26, x22, x26
    sub x27, x12, x27
    sub v6.2d, v6.2d, v18.2d
    sub x28, x13, x28
    sub v1.2d, v1.2d, v17.2d
    stp x27, x28, [x6, #432]
    add x19, x19, x10
    sub v3.2d, v3.2d, v19.2d
    add x20, x20, x11
    add x8, x19, x8
    ldr q16, [x1, #16]
    ldr q17, [x1, #304]
    add x9, x20, x9
    ldr q18, [x1, #864]
    add x19, x19, x27
    ldr q19, [x1, #1152]
    add x20, x20, x28
    ldr q20, [x1, #1712]
    ldr q21, [x1, #2000]
    add v17.2d, v17.2d, v18.2d
    add x14, x14, x25
    add v18.2d, v17.2d, v16.2d
    add x15, x15, x26
    add v17.2d, v17.2d, v19.2d
    sub v18.2d, v18.2d, v20.2d
    add x16, x14, x16
    sub v17.2d, v17.2d, v21.2d
    add x17, x15, x17
    add x14, x14, x23
    stp q2, q18, [x29, #-736]
    add x15, x15, x24
    ldr q0, [x1, #2560]
    ldr q2, [x1, #2848]
    ldr q20, [x1, #3408]
    ldr q21, [x1, #3696]
    ldr q22, [x1, #4256]
    ldr q23, [x1, #4544]
    add x5, x5, #1696
    ldp x10, x11, [x5, #-496]
    add v2.2d, v2.2d, v20.2d
    ldp x12, x13, [x5, #-352]
    add v20.2d, v2.2d, v0.2d
    ldp x21, x22, [x5, #352]
    add v2.2d, v2.2d, v21.2d
    ldp x23, x24, [x5, #496]
    sub v20.2d, v20.2d, v22.2d
    add x5, x5, #1696
    ldp x25, x26, [x5, #-496]
    sub v2.2d, v2.2d, v23.2d
    ldp x27, x28, [x5, #-352]
    stp q5, q2, [x29, #704]
    add x12, x12, x21
    add v0.2d, v17.2d, v0.2d
    add v5.2d, v0.2d, v16.2d
    add x13, x13, x22
    add v0.2d, v0.2d, v2.2d
    add x21, x12, x10
    add x22, x13, x11
    add v2.2d, v19.2d, v20.2d
    add x12, x12, x23
    add v7.2d, v2.2d, v18.2d
    add x13, x13, x24
    add v2.2d, v2.2d, v21.2d
    sub x25, x21, x25
    ldr q16, [x1, #5104]
    sub x26, x22, x26
    ldr q17, [x1, #5392]
    sub x27, x12, x27
    ldr q18, [x1, #5952]
    ldr q19, [x1, #6240]
    sub x28, x13, x28
    ldr q20, [x1, #6800]
    sub x8, x8, x10
    ldr q21, [x1, #7088]
    sub x9, x9, x11
    add v17.2d, v17.2d, v18.2d
    stp x8, x9, [x6, #-144]
    add v18.2d, v17.2d, v16.2d
    sub x16, x16, x25
    add v17.2d, v17.2d, v19.2d
    sub x17, x17, x26
    sub v18.2d, v18.2d, v20.2d
    stp x16, x17, [x6, #0]
    sub v17.2d, v17.2d, v21.2d
    sub v5.2d, v5.2d, v16.2d
    sub x19, x19, x27
    stp q4, q5, [x29, #-448]
    sub x20, x20, x28
    sub v4.2d, v7.2d, v18.2d
    stp q6, q4, [x29, #-160]
    stp x19, x20, [x6, #144]
    sub v0.2d, v0.2d, v17.2d
    sub x14, x14, x23
    stp q1, q0, [x29, #128]
    sub x15, x15, x24
    sub v0.2d, v2.2d, v19.2d
    stp q3, q0, [x29, #416]
    stp x14, x15, [x6, #288]
    add x0, x0, #32
    add x1, x1, #32
    add x6, x6, #16
    add x3, x3, #16
    subs x4, x4, #1
    b.ne .Lwide16384_pinned8192_joint_loop
    ldr q21, [x1, #4240]
    ldr q20, [x1, #1696]
    ldr q22, [x1, #6784]
    ldr q6, [x1, #848]
    ldp x8, x9, [x3, #-496]
    ldr q23, [x1, #1984]
    ldp x10, x11, [x3, #-352]
    ldr q18, [x1, #3680]
    ldp x12, x13, [x3, #352]
    ldr q16, [x1, #5936]
    ldp x14, x15, [x3, #496]
    ldr q3, [x1, #288]
    add x5, x3, #1696
    ldp x16, x17, [x5, #-496]
    ldr q5, [x1, #5376]
    ldp x19, x20, [x5, #-352]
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
    ldr q25, [x1, #7072]
    stp x16, x17, [x6, #-288]
    add v4.2D, v4.2D, v7.2D
    add v6.2D, v3.2D, v0.2D
    add v16.2D, v5.2D, v2.2D
    add v7.2D, v4.2D, v1.2D
    ldp x10, x11, [x5, #352]
    ldp x12, x13, [x5, #496]
    add v4.2D, v4.2D, v18.2D
    add x5, x5, #1696
    ldp x21, x22, [x5, #-496]
    sub v16.2D, v16.2D, v22.2D
    ldp x23, x24, [x5, #-352]
    add v5.2D, v5.2D, v19.2D
    ldp x25, x26, [x5, #352]
    sub v4.2D, v4.2D, v24.2D
    ldp x27, x28, [x5, #496]
    add v3.2D, v3.2D, v17.2D
    add x12, x12, x21
    sub v6.2D, v6.2D, v20.2D
    add x13, x13, x22
    sub v7.2D, v7.2D, v21.2D
    add x21, x12, x10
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
    add v1.2D, v1.2D, v4.2D
    stp x27, x28, [x6, #432]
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
    ldr q0, [x1, #0]
    ldr q1, [x1, #848]
    ldr q2, [x1, #1696]
    ldr q3, [x1, #2544]
    add x5, x5, #1696
    ldp x10, x11, [x5, #-496]
    ldr q4, [x1, #3392]
    ldp x12, x13, [x5, #-352]
    ldr q5, [x1, #4240]
    ldp x21, x22, [x5, #352]
    ldr q6, [x1, #5088]
    ldp x23, x24, [x5, #496]
    add x5, x5, #1696
    ldp x25, x26, [x5, #-496]
    ldr q7, [x1, #5936]
    ldp x27, x28, [x5, #-352]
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
    stp x8, x9, [x6, #-144]
    add v8.2d, v18.2d, v8.2d
    sub x16, x16, x25
    sub x17, x17, x26
    str q2, [x0, #288]
    stp x16, x17, [x6, #0]
    str q6, [x0, #576]
    sub x19, x19, x27
    str q8, [x0, #864]
    sub x20, x20, x28
    str q7, [x0, #1152]
    str q5, [x0, #1440]
    stp x19, x20, [x6, #144]
    str q4, [x0, #1728]
    sub x14, x14, x23
    movi v31.2d, #0
    sub x15, x15, x24
    stp x14, x15, [x6, #288]
    ret
.p2align 5
.Lwide16384_pinned8192_finish_difference_prepare:
    add x1, x0, #512
    add x3, x0, #1536
    mov x4, xzr
    mov x5, xzr
    mov x6, xzr
    mov x17, #512
.Lwide16384_pinned8192_finish_difference_prepare_loop:
    cmp x4, #1
    ldp x7, x8, [x1, #0]
    ldp x15, x16, [x3, #-512]
    ldp x11, x12, [x1, #32]
    ldp x13, x14, [x1, #48]
    ldp x9, x10, [x1, #16]
    adcs x7, x7, x15
    adcs x8, x8, x16
    ldp x15, x16, [x3, #-496]
    adcs x9, x9, x15
    adcs x10, x10, x16
    ldp x15, x16, [x3, #-480]
    adcs x11, x11, x15
    adcs x12, x12, x16
    ldp x15, x16, [x3, #-464]
    adcs x13, x13, x15
    adcs x14, x14, x16
    cset x4, cs
    cmp x5, #1
    ldp x15, x16, [x1, #-512]
    adcs x15, x15, x7
    adcs x16, x16, x8
    stp x15, x16, [x1, #0]
    ldp x15, x16, [x1, #-496]
    adcs x15, x15, x9
    adcs x16, x16, x10
    stp x15, x16, [x1, #16]
    ldp x15, x16, [x1, #-480]
    adcs x15, x15, x11
    adcs x16, x16, x12
    stp x15, x16, [x1, #32]
    ldp x15, x16, [x1, #-464]
    adcs x15, x15, x13
    adcs x16, x16, x14
    stp x15, x16, [x1, #48]
    cset x5, cs
    cmp x6, #1
    ldp x15, x16, [x3, #0]
    adcs x15, x15, x7
    adcs x16, x16, x8
    stp x15, x16, [x3, #-512]
    ldp x15, x16, [x3, #16]
    adcs x15, x15, x9
    adcs x16, x16, x10
    stp x15, x16, [x3, #-496]
    ldp x15, x16, [x3, #32]
    adcs x15, x15, x11
    adcs x16, x16, x12
    stp x15, x16, [x3, #-480]
    ldp x15, x16, [x3, #48]
    adcs x15, x15, x13
    adcs x16, x16, x14
    stp x15, x16, [x3, #-464]
    cset x6, cs
    add x1, x1, #64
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
    sub x3, x1, #1, lsl #12
    sub x3, x3, #3536
    add x7, x3, #560
    ldp x6, x11, [x3, #0]
    ldp x5, x17, [x7, #0]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x21, x6, x9, asr #28
    ldp x6, x12, [x3, #16]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x23, x6, x8, asr #28
    ldp x6, x11, [x3, #32]
    ldp x5, x17, [x7, #16]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x24, x6, x9, asr #28
    ldp x6, x12, [x3, #48]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    bfi x4, x10, #0, #57
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #57
    adcs x13, x13, x4
    ubfx x4, x10, #7, #50
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #50
    adcs x15, x15, x4
    stp x13, x15, [x0, #0]
    ldp x13, x15, [x0, #16]
    ubfx x4, x10, #14, #43
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #43
    adcs x13, x13, x4
    ubfx x4, x10, #21, #36
    ldp x6, x11, [x3, #64]
    ldp x5, x17, [x7, #32]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x21, x6, x9, asr #28
    ldp x6, x12, [x3, #80]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x23, x6, x8, asr #28
    ldp x6, x11, [x3, #96]
    ldp x5, x17, [x7, #48]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x24, x6, x9, asr #28
    ldp x6, x12, [x3, #112]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #36
    adcs x15, x15, x4
    stp x13, x15, [x0, #16]
    ldp x13, x15, [x0, #32]
    ubfx x4, x10, #28, #29
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #29
    adcs x13, x13, x4
    ubfx x4, x10, #35, #22
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #22
    adcs x15, x15, x4
    stp x13, x15, [x0, #32]
    ldp x13, x15, [x0, #48]
    ubfx x4, x10, #42, #15
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #15
    adcs x13, x13, x4
    ubfx x4, x10, #49, #8
    ldp x6, x11, [x3, #128]
    ldp x5, x17, [x7, #64]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x21, x6, x9, asr #28
    ldp x6, x12, [x3, #144]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x23, x6, x8, asr #28
    ldp x6, x11, [x3, #160]
    ldp x5, x17, [x7, #80]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x24, x6, x9, asr #28
    ldp x6, x12, [x3, #176]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #8
    adcs x15, x15, x4
    stp x13, x15, [x0, #48]
    ldp x13, x15, [x0, #64]
    ubfx x4, x10, #56, #1
    add x10, x23, x10, asr #57
    bfi x4, x10, #1, #57
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #58
    adcs x13, x13, x4
    ubfx x4, x10, #6, #51
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #51
    adcs x15, x15, x4
    stp x13, x15, [x0, #64]
    ldp x13, x15, [x0, #80]
    ubfx x4, x10, #13, #44
    ldp x6, x11, [x3, #192]
    ldp x5, x17, [x7, #96]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x21, x6, x9, asr #28
    ldp x6, x12, [x3, #208]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x23, x6, x8, asr #28
    ldp x6, x11, [x3, #224]
    ldp x5, x17, [x7, #112]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x24, x6, x9, asr #28
    ldp x6, x12, [x3, #240]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #44
    adcs x13, x13, x4
    ubfx x4, x10, #20, #37
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #37
    adcs x15, x15, x4
    stp x13, x15, [x0, #80]
    ldp x13, x15, [x0, #96]
    ubfx x4, x10, #27, #30
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #30
    adcs x13, x13, x4
    ubfx x4, x10, #34, #23
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #23
    adcs x15, x15, x4
    stp x13, x15, [x0, #96]
    ldp x13, x15, [x0, #112]
    ubfx x4, x10, #41, #16
    ldp x6, x11, [x3, #256]
    ldp x5, x17, [x7, #128]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x21, x6, x9, asr #28
    ldp x6, x12, [x3, #272]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x23, x6, x8, asr #28
    ldp x6, x11, [x1, #288]
    ldp x5, x17, [x2, #144]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x24, x6, x9, asr #28
    ldp x6, x12, [x1, #304]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #16
    adcs x13, x13, x4
    ubfx x4, x10, #48, #9
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #9
    adcs x15, x15, x4
    stp x13, x15, [x0, #112]
    ldp x13, x15, [x0, #128]
    ubfx x4, x10, #55, #2
    add x10, x24, x10, asr #57
    bfi x4, x10, #2, #57
    add x10, x29, x10, asr #57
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
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #336]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x23, x6, x8, asr #28
    ldp x6, x11, [x1, #352]
    ldp x5, x17, [x2, #176]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x24, x6, x9, asr #28
    ldp x6, x12, [x1, #368]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #52
    adcs x15, x15, x4
    stp x13, x15, [x0, #128]
    ldp x13, x15, [x0, #144]
    ubfx x4, x10, #12, #45
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #45
    adcs x13, x13, x4
    ubfx x4, x10, #19, #38
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #38
    adcs x15, x15, x4
    stp x13, x15, [x0, #144]
    ldp x13, x15, [x0, #160]
    ubfx x4, x10, #26, #31
    add x10, x29, x10, asr #57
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
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #400]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x23, x6, x8, asr #28
    ldp x6, x11, [x1, #416]
    ldp x5, x17, [x2, #208]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x24, x6, x9, asr #28
    ldp x6, x12, [x1, #432]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #24
    adcs x15, x15, x4
    stp x13, x15, [x0, #160]
    ldp x13, x15, [x0, #176]
    ubfx x4, x10, #40, #17
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #17
    adcs x13, x13, x4
    ubfx x4, x10, #47, #10
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #10
    adcs x15, x15, x4
    stp x13, x15, [x0, #176]
    ldp x13, x15, [x0, #192]
    ubfx x4, x10, #54, #3
    add x10, x29, x10, asr #57
    bfi x4, x10, #3, #57
    ldp x6, x11, [x1, #448]
    ldp x5, x17, [x2, #224]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #464]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x23, x6, x8, asr #28
    ldp x6, x11, [x1, #480]
    ldp x5, x17, [x2, #240]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x24, x6, x9, asr #28
    ldp x6, x12, [x1, #496]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #60
    adcs x13, x13, x4
    ubfx x4, x10, #4, #53
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #53
    adcs x15, x15, x4
    stp x13, x15, [x0, #192]
    ldp x13, x15, [x0, #208]
    ubfx x4, x10, #11, #46
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #46
    adcs x13, x13, x4
    ubfx x4, x10, #18, #39
    add x10, x29, x10, asr #57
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
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #16]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x23, x6, x8, asr #28
    ldp x6, x11, [x1, #32]
    ldp x5, x17, [x2, #272]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x24, x6, x9, asr #28
    ldp x6, x12, [x1, #48]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #32
    adcs x13, x13, x4
    ubfx x4, x10, #32, #25
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #25
    adcs x15, x15, x4
    stp x13, x15, [x0, #224]
    ldp x13, x15, [x0, #240]
    ubfx x4, x10, #39, #18
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #18
    adcs x13, x13, x4
    ubfx x4, x10, #46, #11
    add x10, x29, x10, asr #57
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
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #80]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x23, x6, x8, asr #28
    ldp x6, x11, [x1, #96]
    ldp x5, x17, [x2, #304]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x24, x6, x9, asr #28
    ldp x6, x12, [x1, #112]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    bfi x4, x10, #4, #57
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #61
    adcs x13, x13, x4
    ubfx x4, x10, #3, #54
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #54
    adcs x15, x15, x4
    stp x13, x15, [x0, #256]
    ldp x13, x15, [x0, #272]
    ubfx x4, x10, #10, #47
    add x10, x29, x10, asr #57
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
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #144]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x23, x6, x8, asr #28
    ldp x6, x11, [x1, #160]
    ldp x5, x17, [x2, #336]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x24, x6, x9, asr #28
    ldp x6, x12, [x1, #176]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #40
    adcs x15, x15, x4
    stp x13, x15, [x0, #272]
    ldp x13, x15, [x0, #288]
    ubfx x4, x10, #24, #33
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #33
    adcs x13, x13, x4
    ubfx x4, x10, #31, #26
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #26
    adcs x15, x15, x4
    stp x13, x15, [x0, #288]
    ldp x13, x15, [x0, #304]
    ubfx x4, x10, #38, #19
    add x10, x29, x10, asr #57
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
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #208]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x23, x6, x8, asr #28
    ldp x6, x11, [x1, #224]
    ldp x5, x17, [x2, #368]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x24, x6, x9, asr #28
    ldp x6, x12, [x1, #240]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #12
    adcs x15, x15, x4
    stp x13, x15, [x0, #304]
    ldp x13, x15, [x0, #320]
    ubfx x4, x10, #52, #5
    add x10, x23, x10, asr #57
    bfi x4, x10, #5, #57
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #62
    adcs x13, x13, x4
    ubfx x4, x10, #2, #55
    add x10, x29, x10, asr #57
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
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #272]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x23, x6, x8, asr #28
    ldp x6, x11, [x1, #288]
    ldp x5, x17, [x2, #400]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x24, x6, x9, asr #28
    ldp x6, x12, [x1, #304]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #48
    adcs x13, x13, x4
    ubfx x4, x10, #16, #41
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #41
    adcs x15, x15, x4
    stp x13, x15, [x0, #336]
    ldp x13, x15, [x0, #352]
    ubfx x4, x10, #23, #34
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #34
    adcs x13, x13, x4
    ubfx x4, x10, #30, #27
    add x10, x29, x10, asr #57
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
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #336]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x23, x6, x8, asr #28
    ldp x6, x11, [x1, #352]
    ldp x5, x17, [x2, #432]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x24, x6, x9, asr #28
    ldp x6, x12, [x1, #368]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #20
    adcs x13, x13, x4
    ubfx x4, x10, #44, #13
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #13
    adcs x15, x15, x4
    stp x13, x15, [x0, #368]
    ldp x13, x15, [x0, #384]
    ubfx x4, x10, #51, #6
    add x10, x24, x10, asr #57
    bfi x4, x10, #6, #57
    add x10, x29, x10, asr #57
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
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #400]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x23, x6, x8, asr #28
    ldp x6, x11, [x1, #416]
    ldp x5, x17, [x2, #464]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x24, x6, x9, asr #28
    ldp x6, x12, [x1, #432]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #56
    adcs x15, x15, x4
    stp x13, x15, [x0, #384]
    ldp x13, x15, [x0, #400]
    ubfx x4, x10, #8, #49
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #49
    adcs x13, x13, x4
    ubfx x4, x10, #15, #42
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #42
    adcs x15, x15, x4
    stp x13, x15, [x0, #400]
    ldp x13, x15, [x0, #416]
    ubfx x4, x10, #22, #35
    add x10, x29, x10, asr #57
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
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #464]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x23, x6, x8, asr #28
    ldp x6, x11, [x1, #480]
    ldp x5, x17, [x2, #496]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x24, x6, x9, asr #28
    ldp x6, x12, [x1, #496]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #28
    adcs x15, x15, x4
    stp x13, x15, [x0, #416]
    ldp x13, x15, [x0, #432]
    ubfx x4, x10, #36, #21
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #21
    adcs x13, x13, x4
    ubfx x4, x10, #43, #14
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #14
    adcs x15, x15, x4
    stp x13, x15, [x0, #432]
    ldp x13, x15, [x0, #448]
    ubfx x4, x10, #50, #7
    add x10, x29, x10, asr #57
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
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #16]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x23, x6, x8, asr #28
    ldp x6, x11, [x1, #32]
    ldp x5, x17, [x2, #16]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x24, x6, x9, asr #28
    ldp x6, x12, [x1, #48]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    bfi x4, x10, #0, #57
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #57
    adcs x15, x15, x4
    stp x13, x15, [x0, #448]
    ldp x13, x15, [x0, #464]
    ubfx x4, x10, #7, #50
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #50
    adcs x13, x13, x4
    ubfx x4, x10, #14, #43
    add x10, x29, x10, asr #57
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
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #80]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x23, x6, x8, asr #28
    ldp x6, x11, [x1, #96]
    ldp x5, x17, [x2, #48]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x24, x6, x9, asr #28
    ldp x6, x12, [x1, #112]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #36
    adcs x13, x13, x4
    ubfx x4, x10, #28, #29
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #29
    adcs x15, x15, x4
    stp x13, x15, [x0, #480]
    ldp x13, x15, [x0, #496]
    ubfx x4, x10, #35, #22
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #22
    adcs x13, x13, x4
    ubfx x4, x10, #42, #15
    add x10, x29, x10, asr #57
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
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #144]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x23, x6, x8, asr #28
    ldp x6, x11, [x1, #160]
    ldp x5, x17, [x2, #80]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x24, x6, x9, asr #28
    ldp x6, x12, [x1, #176]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #8
    adcs x13, x13, x4
    ubfx x4, x10, #56, #1
    add x10, x23, x10, asr #57
    bfi x4, x10, #1, #57
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #58
    adcs x15, x15, x4
    stp x13, x15, [x16, #0]
    ldp x13, x15, [x16, #16]
    ubfx x4, x10, #6, #51
    add x10, x29, x10, asr #57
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
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #208]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x23, x6, x8, asr #28
    ldp x6, x11, [x1, #224]
    ldp x5, x17, [x2, #112]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x24, x6, x9, asr #28
    ldp x6, x12, [x1, #240]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #44
    adcs x15, x15, x4
    stp x13, x15, [x16, #16]
    ldp x13, x15, [x16, #32]
    ubfx x4, x10, #20, #37
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #37
    adcs x13, x13, x4
    ubfx x4, x10, #27, #30
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #30
    adcs x15, x15, x4
    stp x13, x15, [x16, #32]
    ldp x13, x15, [x16, #48]
    ubfx x4, x10, #34, #23
    add x10, x29, x10, asr #57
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
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #272]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x23, x6, x8, asr #28
    ldp x6, x11, [x1, #288]
    ldp x5, x17, [x2, #144]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x24, x6, x9, asr #28
    ldp x6, x12, [x1, #304]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #16
    adcs x15, x15, x4
    stp x13, x15, [x16, #48]
    ldp x13, x15, [x16, #64]
    ubfx x4, x10, #48, #9
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #9
    adcs x13, x13, x4
    ubfx x4, x10, #55, #2
    add x10, x24, x10, asr #57
    bfi x4, x10, #2, #57
    add x10, x29, x10, asr #57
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
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #336]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x23, x6, x8, asr #28
    ldp x6, x11, [x1, #352]
    ldp x5, x17, [x2, #176]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x24, x6, x9, asr #28
    ldp x6, x12, [x1, #368]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #52
    adcs x13, x13, x4
    ubfx x4, x10, #12, #45
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #45
    adcs x15, x15, x4
    stp x13, x15, [x16, #80]
    ldp x13, x15, [x16, #96]
    ubfx x4, x10, #19, #38
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #38
    adcs x13, x13, x4
    ubfx x4, x10, #26, #31
    add x10, x29, x10, asr #57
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
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #400]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x23, x6, x8, asr #28
    ldp x6, x11, [x1, #416]
    ldp x5, x17, [x2, #208]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x24, x6, x9, asr #28
    ldp x6, x12, [x1, #432]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #24
    adcs x13, x13, x4
    ubfx x4, x10, #40, #17
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #17
    adcs x15, x15, x4
    stp x13, x15, [x16, #112]
    ldp x13, x15, [x16, #128]
    ubfx x4, x10, #47, #10
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #10
    adcs x13, x13, x4
    ubfx x4, x10, #54, #3
    add x10, x29, x10, asr #57
    bfi x4, x10, #3, #57
    ldp x6, x11, [x1, #448]
    ldp x5, x17, [x2, #224]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #464]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x23, x6, x8, asr #28
    ldp x6, x11, [x1, #480]
    ldp x5, x17, [x2, #240]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x24, x6, x9, asr #28
    ldp x6, x12, [x1, #496]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #60
    adcs x15, x15, x4
    stp x13, x15, [x16, #128]
    ldp x13, x15, [x16, #144]
    ubfx x4, x10, #4, #53
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #53
    adcs x13, x13, x4
    ubfx x4, x10, #11, #46
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #46
    adcs x15, x15, x4
    stp x13, x15, [x16, #144]
    ldp x13, x15, [x16, #160]
    ubfx x4, x10, #18, #39
    add x10, x29, x10, asr #57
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
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #16]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x23, x6, x8, asr #28
    ldp x6, x11, [x1, #32]
    ldp x5, x17, [x2, #272]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x24, x6, x9, asr #28
    ldp x6, x12, [x1, #48]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #32
    adcs x15, x15, x4
    stp x13, x15, [x16, #160]
    ldp x13, x15, [x16, #176]
    ubfx x4, x10, #32, #25
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #25
    adcs x13, x13, x4
    ubfx x4, x10, #39, #18
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #18
    adcs x15, x15, x4
    stp x13, x15, [x16, #176]
    ldp x13, x15, [x16, #192]
    ubfx x4, x10, #46, #11
    add x10, x29, x10, asr #57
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
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #80]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x23, x6, x8, asr #28
    ldp x6, x11, [x1, #96]
    ldp x5, x17, [x2, #304]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x24, x6, x9, asr #28
    ldp x6, x12, [x1, #112]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    bfi x4, x10, #4, #57
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #61
    adcs x15, x15, x4
    stp x13, x15, [x16, #192]
    ldp x13, x15, [x16, #208]
    ubfx x4, x10, #3, #54
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #54
    adcs x13, x13, x4
    ubfx x4, x10, #10, #47
    add x10, x29, x10, asr #57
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
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #144]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x23, x6, x8, asr #28
    ldp x6, x11, [x1, #160]
    ldp x5, x17, [x2, #336]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x24, x6, x9, asr #28
    ldp x6, x12, [x1, #176]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #40
    adcs x13, x13, x4
    ubfx x4, x10, #24, #33
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #33
    adcs x15, x15, x4
    stp x13, x15, [x16, #224]
    ldp x13, x15, [x16, #240]
    ubfx x4, x10, #31, #26
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #26
    adcs x13, x13, x4
    ubfx x4, x10, #38, #19
    add x10, x29, x10, asr #57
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
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #208]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x23, x6, x8, asr #28
    ldp x6, x11, [x1, #224]
    ldp x5, x17, [x2, #368]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x24, x6, x9, asr #28
    ldp x6, x12, [x1, #240]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #12
    adcs x13, x13, x4
    ubfx x4, x10, #52, #5
    add x10, x23, x10, asr #57
    bfi x4, x10, #5, #57
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #62
    adcs x15, x15, x4
    stp x13, x15, [x16, #256]
    ldp x13, x15, [x16, #272]
    ubfx x4, x10, #2, #55
    add x10, x29, x10, asr #57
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
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #272]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x23, x6, x8, asr #28
    ldp x6, x11, [x1, #288]
    ldp x5, x17, [x2, #400]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x24, x6, x9, asr #28
    ldp x6, x12, [x1, #304]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #48
    adcs x15, x15, x4
    stp x13, x15, [x16, #272]
    ldp x13, x15, [x16, #288]
    ubfx x4, x10, #16, #41
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #41
    adcs x13, x13, x4
    ubfx x4, x10, #23, #34
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #34
    adcs x15, x15, x4
    stp x13, x15, [x16, #288]
    ldp x13, x15, [x16, #304]
    ubfx x4, x10, #30, #27
    add x10, x29, x10, asr #57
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
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #336]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x23, x6, x8, asr #28
    ldp x6, x11, [x1, #352]
    ldp x5, x17, [x2, #432]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x24, x6, x9, asr #28
    ldp x6, x12, [x1, #368]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #20
    adcs x15, x15, x4
    stp x13, x15, [x16, #304]
    ldp x13, x15, [x16, #320]
    ubfx x4, x10, #44, #13
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #13
    adcs x13, x13, x4
    ubfx x4, x10, #51, #6
    add x10, x24, x10, asr #57
    bfi x4, x10, #6, #57
    add x10, x29, x10, asr #57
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
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #400]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x23, x6, x8, asr #28
    ldp x6, x11, [x1, #416]
    ldp x5, x17, [x2, #464]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x24, x6, x9, asr #28
    ldp x6, x12, [x1, #432]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #56
    adcs x13, x13, x4
    ubfx x4, x10, #8, #49
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #49
    adcs x15, x15, x4
    stp x13, x15, [x16, #336]
    ldp x13, x15, [x16, #352]
    ubfx x4, x10, #15, #42
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #42
    adcs x13, x13, x4
    ubfx x4, x10, #22, #35
    add x10, x29, x10, asr #57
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
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #464]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x23, x6, x8, asr #28
    add x3, x3, #3680
    add x7, x3, #416
    ldp x6, x11, [x3, #0]
    ldp x5, x17, [x7, #0]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x24, x6, x9, asr #28
    ldp x6, x12, [x3, #16]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #28
    adcs x13, x13, x4
    ubfx x4, x10, #36, #21
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #21
    adcs x15, x15, x4
    stp x13, x15, [x16, #368]
    ldp x13, x15, [x16, #384]
    ubfx x4, x10, #43, #14
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #14
    adcs x13, x13, x4
    ubfx x4, x10, #50, #7
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #7
    adcs x15, x15, x4
    stp x13, x15, [x16, #384]
    ldp x13, x15, [x16, #400]
    mov x4, #0
    add x1, x1, #512
    ldp x6, x11, [x3, #32]
    add x2, x2, #512
    ldp x5, x17, [x7, #16]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x21, x6, x9, asr #28
    ldp x6, x12, [x3, #48]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x23, x6, x8, asr #28
    ldp x6, x11, [x3, #64]
    ldp x5, x17, [x7, #32]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x24, x6, x9, asr #28
    ldp x6, x12, [x3, #80]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    bfi x4, x10, #0, #57
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #57
    adcs x13, x13, x4
    ubfx x4, x10, #7, #50
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #50
    adcs x15, x15, x4
    stp x13, x15, [x16, #400]
    ldp x13, x15, [x16, #416]
    ubfx x4, x10, #14, #43
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #43
    adcs x13, x13, x4
    ubfx x4, x10, #21, #36
    ldp x6, x11, [x3, #96]
    ldp x5, x17, [x7, #48]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x21, x6, x9, asr #28
    ldp x6, x12, [x3, #112]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x23, x6, x8, asr #28
    ldp x6, x11, [x3, #128]
    ldp x5, x17, [x7, #64]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x24, x6, x9, asr #28
    ldp x6, x12, [x3, #144]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #36
    adcs x15, x15, x4
    stp x13, x15, [x16, #416]
    ldp x13, x15, [x16, #432]
    ubfx x4, x10, #28, #29
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #29
    adcs x13, x13, x4
    ubfx x4, x10, #35, #22
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #22
    adcs x15, x15, x4
    stp x13, x15, [x16, #432]
    ldp x13, x15, [x16, #448]
    ubfx x4, x10, #42, #15
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #15
    adcs x13, x13, x4
    ubfx x4, x10, #49, #8
    ldp x6, x11, [x3, #160]
    ldp x5, x17, [x7, #80]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x21, x6, x9, asr #28
    ldp x6, x12, [x3, #176]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x23, x6, x8, asr #28
    ldp x6, x11, [x3, #192]
    ldp x5, x17, [x7, #96]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x24, x6, x9, asr #28
    ldp x6, x12, [x3, #208]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #8
    adcs x15, x15, x4
    stp x13, x15, [x16, #448]
    ldp x13, x15, [x16, #464]
    ubfx x4, x10, #56, #1
    add x10, x23, x10, asr #57
    bfi x4, x10, #1, #57
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #58
    adcs x13, x13, x4
    ubfx x4, x10, #6, #51
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #51
    adcs x15, x15, x4
    stp x13, x15, [x16, #464]
    ldp x13, x15, [x16, #480]
    ubfx x4, x10, #13, #44
    ldp x6, x11, [x3, #224]
    ldp x5, x17, [x7, #112]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x21, x6, x9, asr #28
    ldp x6, x12, [x3, #240]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x23, x6, x8, asr #28
    ldp x6, x11, [x3, #256]
    ldp x5, x17, [x7, #128]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add x24, x6, x9, asr #28
    mov x6, xzr
    mov x12, xzr
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add x29, x6, x8, asr #28
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #44
    adcs x13, x13, x4
    ubfx x4, x10, #20, #37
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #37
    adcs x15, x15, x4
    stp x13, x15, [x16, #480]
    ldp x13, x15, [x16, #496]
    ubfx x4, x10, #27, #30
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #30
    adcs x13, x13, x4
    ubfx x4, x10, #34, #23
    add x10, x29, x10, asr #57
    orr x4, x4, x10, lsl #23
    adcs x15, x15, x4
    stp x13, x15, [x16, #496]
    ubfx x4, x10, #41, #16
    adc x1, xzr, xzr
    sbfx x0, x4, #0, #3
    ret
.Lwide16384_pinned8192_finish_wide_fused_tail:
    ldp x13, x14, [x3, #0]
    adds x13, x13, x7
    b .Lwide16384_pinned8192_finish_wide_fused_tail_nzcv_more
.Lwide16384_pinned8192_finish_wide_fused_tail_nzcv_loop:
    ldp x13, x14, [x3, #0]
    adcs x13, x13, xzr
.Lwide16384_pinned8192_finish_wide_fused_tail_nzcv_more:
    ldp x12, x16, [x3, #16]
    adcs x14, x14, xzr
    adcs x12, x12, xzr
    adcs x16, x16, xzr
    stp x13, x14, [x3, #0]
    stp x12, x16, [x3, #16]
    ldp x13, x14, [x3, #32]
    ldp x12, x16, [x3, #48]
    adcs x13, x13, xzr
    adcs x14, x14, xzr
    adcs x12, x12, xzr
    adcs x16, x16, xzr
    stp x13, x14, [x3, #32]
    stp x12, x16, [x3, #48]
    add x3, x3, #64
    sub x8, x8, #64
    cbnz x8, .Lwide16384_pinned8192_finish_wide_fused_tail_nzcv_loop
    cset x7, cs
    ret
.p2align 5
.Lwide16384_pinned8192_finish_carry_and_pack:
    stp x19, x20, [sp, #-96]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
    stp x29, x30, [sp, #80]
    mov x16, x3
    mov x30, x28
    add x26, x3, #1152
    add x20, x3, #1872
    mov x3, x6
    add x25, x3, #576
    mov x7, x4
    mov x19, x5
    add x27, x7, #256
    add x28, x19, #256
    adr x29, .Lwide16384_pinned8192_wk_round_shifts
    ldr q31, [x29]
    movi v28.2d, #0
    fmov d26, x14
    mov x14, xzr
    mov x9, xzr
    mov x10, xzr
    mov x12, xzr
    adds xzr, xzr, xzr
    adr x29, .Lcompact_outer_offsets
    ldur d16, [x7, #0]
    ldur d30, [x19, #0]
    zip1 v16.2d, v16.2d, v30.2d
    shl v29.2d, v16.2d, #3
    ushr v30.2d, v16.2d, #25
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
.Lcompact_outer_tile:
    ldur d17, [x7, #7]
    ldp x13, x15, [x0, #0]
    ldur d30, [x19, #7]
    ldr w1, [x29], #4
    add x2, x16, x1, lsr #16
    zip1 v17.2d, v17.2d, v30.2d
    add x1, x16, w1, uxth
    ldp x6, x11, [x1, #-144]
    shl v29.2d, v17.2d, #2
    ldp x5, x17, [x2, #0]
    sub x5, x5, x6
    ushr v30.2d, v17.2d, #26
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    trn1 v17.4s, v29.4s, v30.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    srshl v17.4s, v17.4s, v31.4s
    bfi x6, x8, #29, #28
    add x21, x6, x9, asr #28
    zip1 v0.2d, v16.2d, v17.2d
    ldp x6, x12, [x1, #-128]
    sub x5, x17, x6
    zip2 v4.2d, v16.2d, v17.2d
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    str q0, [x3, #0]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q4, [x25, #0]
    bfi x6, x9, #29, #28
    add x22, x6, x8, asr #28
    sub v12.4s, v17.4s, v16.4s
    ldp x6, x11, [x1, #-112]
    ldp x5, x17, [x2, #16]
    addp v8.4s, v0.4s, v4.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    stp q8, q12, [x30, #-1024]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ldur d16, [x7, #128]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ldur d30, [x19, #128]
    add x23, x6, x9, asr #28
    ldp x6, x12, [x1, #-96]
    zip1 v16.2d, v16.2d, v30.2d
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    shl v29.2d, v16.2d, #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ushr v30.2d, v16.2d, #27
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    trn1 v16.4s, v29.4s, v30.4s
    add x24, x6, x8, asr #28
    add x10, x21, x10, asr #57
    srshl v16.4s, v16.4s, v31.4s
    and x4, x10, #0x1ffffffffffffff
    add x10, x22, x10, asr #57
    ldur d17, [x7, #135]
    orr x4, x4, x10, lsl #57
    adcs x13, x13, x4
    ldur d30, [x19, #135]
    ubfx x4, x10, #7, #50
    add x10, x23, x10, asr #57
    zip1 v17.2d, v17.2d, v30.2d
    orr x4, x4, x10, lsl #50
    adcs x15, x15, x4
    ushr v30.2d, v17.2d, #28
    stp x13, x15, [x0, #0]
    ldp x13, x15, [x0, #16]
    trn1 v17.4s, v17.4s, v30.4s
    ubfx x4, x10, #14, #43
    add x10, x24, x10, asr #57
    srshl v17.4s, v17.4s, v31.4s
    orr x4, x4, x10, lsl #43
    adcs x13, x13, x4
    zip1 v1.2d, v16.2d, v17.2d
    ubfx x4, x10, #21, #36
    ldp x6, x11, [x1, #-80]
    zip2 v5.2d, v16.2d, v17.2d
    ldp x5, x17, [x2, #32]
    sub x5, x5, x6
    str q1, [x3, #144]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q5, [x25, #144]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v13.4s, v17.4s, v16.4s
    bfi x6, x8, #29, #28
    add x21, x6, x9, asr #28
    addp v9.4s, v1.4s, v5.4s
    ldp x6, x12, [x1, #-64]
    sub x5, x17, x6
    stp q9, q13, [x30, #-736]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ldur d16, [x27, #0]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d30, [x28, #0]
    bfi x6, x9, #29, #28
    add x22, x6, x8, asr #28
    zip1 v16.2d, v16.2d, v30.2d
    ldp x6, x11, [x1, #-48]
    ldp x5, x17, [x2, #48]
    ushr v29.2d, v16.2d, #1
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ushr v30.2d, v16.2d, #29
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    trn1 v16.4s, v29.4s, v30.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    srshl v16.4s, v16.4s, v31.4s
    add x23, x6, x9, asr #28
    ldp x6, x12, [x1, #-32]
    ldur d17, [x27, #7]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    ldur d30, [x28, #7]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    zip1 v17.2d, v17.2d, v30.2d
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ushr v29.2d, v17.2d, #2
    add x24, x6, x8, asr #28
    add x10, x21, x10, asr #57
    ushr v30.2d, v17.2d, #30
    orr x4, x4, x10, lsl #36
    adcs x15, x15, x4
    trn1 v17.4s, v29.4s, v30.4s
    stp x13, x15, [x0, #16]
    ldp x13, x15, [x0, #32]
    srshl v17.4s, v17.4s, v31.4s
    ubfx x4, x10, #28, #29
    add x10, x22, x10, asr #57
    zip1 v2.2d, v16.2d, v17.2d
    orr x4, x4, x10, lsl #29
    adcs x13, x13, x4
    zip2 v6.2d, v16.2d, v17.2d
    ubfx x4, x10, #35, #22
    add x10, x23, x10, asr #57
    str q2, [x3, #288]
    orr x4, x4, x10, lsl #22
    adcs x15, x15, x4
    str q6, [x25, #288]
    stp x13, x15, [x0, #32]
    ldp x13, x15, [x0, #48]
    sub v14.4s, v17.4s, v16.4s
    ubfx x4, x10, #42, #15
    add x10, x24, x10, asr #57
    addp v10.4s, v2.4s, v6.4s
    add x10, x10, x14, lsl #49
    orr x4, x4, x10, lsl #15
    stp q10, q14, [x30, #-448]
    adcs x13, x13, x4
    ubfx x4, x10, #49, #8
    ldur d16, [x27, #128]
    ldp x6, x11, [x1, #-16]
    ldp x5, x17, [x2, #64]
    ldur d30, [x28, #128]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    zip1 v16.2d, v16.2d, v30.2d
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ushr v29.2d, v16.2d, #3
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ushr v30.2d, v16.2d, #31
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #0]
    trn1 v16.4s, v29.4s, v30.4s
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    srshl v16.4s, v16.4s, v31.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ldur d17, [x27, #135]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ldur d30, [x28, #135]
    add x22, x6, x8, asr #28
    ldp x6, x11, [x1, #16]
    zip1 v17.2d, v17.2d, v30.2d
    ldp x5, x17, [x2, #80]
    sub x5, x5, x6
    ushr v29.2d, v17.2d, #4
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ushr v30.2d, v17.2d, #32
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    trn1 v17.4s, v29.4s, v30.4s
    bfi x6, x8, #29, #28
    add x23, x6, x9, asr #28
    srshl v17.4s, v17.4s, v31.4s
    ldp x6, x12, [x1, #32]
    sub x5, x17, x6
    zip1 v3.2d, v16.2d, v17.2d
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    zip2 v7.2d, v16.2d, v17.2d
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q3, [x3, #432]
    bfi x6, x9, #29, #28
    add x24, x6, x8, asr #28
    str q7, [x25, #432]
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #8
    sub v15.4s, v17.4s, v16.4s
    adcs x15, x15, x4
    stp x13, x15, [x0, #48]
    addp v11.4s, v3.4s, v7.4s
    ldp x13, x15, [x0, #64]
    ubfx x4, x10, #56, #1
    stp q11, q15, [x30, #-160]
    add x10, x22, x10, asr #57
    bfi x4, x10, #1, #57
    sub v16.4s, v1.4s, v0.4s
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #58
    sub v17.4s, v3.4s, v2.4s
    adcs x13, x13, x4
    ubfx x4, x10, #6, #51
    sub v18.4s, v2.4s, v0.4s
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #51
    sub v19.4s, v3.4s, v1.4s
    adcs x15, x15, x4
    stp x13, x15, [x0, #64]
    sub v20.4s, v17.4s, v16.4s
    ldp x13, x15, [x0, #80]
    ubfx x4, x10, #13, #44
    str q16, [x26, #0]
    ldp x6, x11, [x1, #48]
    ldp x5, x17, [x2, #96]
    str q17, [x26, #144]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q18, [x26, #288]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    str q19, [x26, #432]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    str q20, [x26, #576]
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #64]
    sub v16.4s, v5.4s, v4.4s
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub v17.4s, v7.4s, v6.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    sub v18.4s, v6.4s, v4.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    sub v19.4s, v7.4s, v5.4s
    add x22, x6, x8, asr #28
    ldp x6, x11, [x1, #80]
    sub v20.4s, v17.4s, v16.4s
    ldp x5, x17, [x2, #112]
    sub x5, x5, x6
    str q16, [x20, #0]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q17, [x20, #144]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q18, [x20, #288]
    bfi x6, x8, #29, #28
    add x23, x6, x9, asr #28
    str q19, [x20, #432]
    ldp x6, x12, [x1, #96]
    sub x5, x17, x6
    str q20, [x20, #576]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v21.4s, v9.4s, v8.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v22.4s, v13.4s, v12.4s
    bfi x6, x9, #29, #28
    add x24, x6, x8, asr #28
    stp q21, q22, [x30, #128]
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #44
    sub v21.4s, v11.4s, v10.4s
    adcs x13, x13, x4
    ubfx x4, x10, #20, #37
    sub v22.4s, v15.4s, v14.4s
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #37
    stp q21, q22, [x30, #416]
    adcs x15, x15, x4
    stp x13, x15, [x0, #80]
    sub v21.4s, v10.4s, v8.4s
    ldp x13, x15, [x0, #96]
    ubfx x4, x10, #27, #30
    sub v22.4s, v14.4s, v12.4s
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #30
    stp q21, q22, [x30, #704]
    adcs x13, x13, x4
    ubfx x4, x10, #34, #23
    sub v21.4s, v11.4s, v9.4s
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #23
    sub v22.4s, v15.4s, v13.4s
    adcs x15, x15, x4
    stp x13, x15, [x0, #96]
    stp q21, q22, [x30, #992]
    ldp x13, x15, [x0, #112]
    ubfx x4, x10, #41, #16
    ldur d16, [x7, #14]
    ldp x6, x11, [x1, #112]
    ldur d30, [x19, #14]
    ldp x5, x17, [x2, #128]
    sub x5, x5, x6
    zip1 v16.2d, v16.2d, v30.2d
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    shl v29.2d, v16.2d, #1
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ushr v30.2d, v16.2d, #27
    bfi x6, x8, #29, #28
    trn1 v16.4s, v29.4s, v30.4s
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #128]
    srshl v16.4s, v16.4s, v31.4s
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    ldur d17, [x7, #21]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ldur d30, [x19, #21]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    zip1 v17.2d, v17.2d, v30.2d
    add x22, x6, x8, asr #28
    ushr v30.2d, v17.2d, #28
    ldr w1, [x29], #4
    add x2, x16, x1, lsr #16
    trn1 v17.4s, v17.4s, v30.4s
    add x1, x16, w1, uxth
    ldp x6, x11, [x1, #-352]
    srshl v17.4s, v17.4s, v31.4s
    ldp x5, x17, [x2, #0]
    sub x5, x5, x6
    zip1 v0.2d, v16.2d, v17.2d
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    zip2 v4.2d, v16.2d, v17.2d
    add x8, x5, x6, asr #29
    str q0, [x3, #16]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    str q4, [x25, #16]
    add x23, x6, x9, asr #28
    ldp x6, x12, [x1, #-336]
    sub v12.4s, v17.4s, v16.4s
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    addp v8.4s, v0.4s, v4.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    stp q8, q12, [x30, #-992]
    and x6, x6, #0x1fffffff
    ldur d16, [x7, #142]
    bfi x6, x9, #29, #28
    add x24, x6, x8, asr #28
    ldur d30, [x19, #142]
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #16
    zip1 v16.2d, v16.2d, v30.2d
    adcs x13, x13, x4
    ubfx x4, x10, #48, #9
    ushr v29.2d, v16.2d, #1
    add x10, x22, x10, asr #57
    ushr v30.2d, v16.2d, #29
    orr x4, x4, x10, lsl #9
    adcs x15, x15, x4
    trn1 v16.4s, v29.4s, v30.4s
    stp x13, x15, [x0, #112]
    ldp x13, x15, [x0, #128]
    srshl v16.4s, v16.4s, v31.4s
    ubfx x4, x10, #55, #2
    add x10, x23, x10, asr #57
    ldur d17, [x7, #149]
    bfi x4, x10, #2, #57
    add x10, x24, x10, asr #57
    ldur d30, [x19, #149]
    orr x4, x4, x10, lsl #59
    zip1 v17.2d, v17.2d, v30.2d
    adcs x13, x13, x4
    ubfx x4, x10, #5, #52
    ushr v29.2d, v17.2d, #2
    ldp x6, x11, [x1, #-320]
    ldp x5, x17, [x2, #16]
    ushr v30.2d, v17.2d, #30
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    trn1 v17.4s, v29.4s, v30.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    srshl v17.4s, v17.4s, v31.4s
    and x6, x6, #0x1fffffff
    zip1 v1.2d, v16.2d, v17.2d
    bfi x6, x8, #29, #28
    add x21, x6, x9, asr #28
    zip2 v5.2d, v16.2d, v17.2d
    ldp x6, x12, [x1, #-304]
    sub x5, x17, x6
    str q1, [x3, #160]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    str q5, [x25, #160]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v13.4s, v17.4s, v16.4s
    bfi x6, x9, #29, #28
    addp v9.4s, v1.4s, v5.4s
    add x22, x6, x8, asr #28
    ldp x6, x11, [x1, #-288]
    stp q9, q13, [x30, #-704]
    ldp x5, x17, [x2, #32]
    sub x5, x5, x6
    ldur d16, [x27, #14]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ldur d30, [x28, #14]
    add x8, x5, x6, asr #29
    zip1 v16.2d, v16.2d, v30.2d
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ushr v29.2d, v16.2d, #3
    add x23, x6, x9, asr #28
    ldp x6, x12, [x1, #-272]
    ushr v30.2d, v16.2d, #31
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    trn1 v16.4s, v29.4s, v30.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    srshl v16.4s, v16.4s, v31.4s
    and x6, x6, #0x1fffffff
    ldur d17, [x27, #21]
    bfi x6, x9, #29, #28
    add x24, x6, x8, asr #28
    ldur d30, [x28, #21]
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #52
    zip1 v17.2d, v17.2d, v30.2d
    adcs x15, x15, x4
    stp x13, x15, [x0, #128]
    ushr v29.2d, v17.2d, #4
    ldp x13, x15, [x0, #144]
    ubfx x4, x10, #12, #45
    ushr v30.2d, v17.2d, #32
    add x10, x22, x10, asr #57
    trn1 v17.4s, v29.4s, v30.4s
    orr x4, x4, x10, lsl #45
    adcs x13, x13, x4
    srshl v17.4s, v17.4s, v31.4s
    ubfx x4, x10, #19, #38
    add x10, x23, x10, asr #57
    zip1 v2.2d, v16.2d, v17.2d
    orr x4, x4, x10, lsl #38
    adcs x15, x15, x4
    zip2 v6.2d, v16.2d, v17.2d
    stp x13, x15, [x0, #144]
    ldp x13, x15, [x0, #160]
    str q2, [x3, #304]
    ubfx x4, x10, #26, #31
    str q6, [x25, #304]
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #31
    sub v14.4s, v17.4s, v16.4s
    adcs x13, x13, x4
    ubfx x4, x10, #33, #24
    addp v10.4s, v2.4s, v6.4s
    ldp x6, x11, [x1, #-256]
    ldp x5, x17, [x2, #48]
    stp q10, q14, [x30, #-416]
    sub x5, x5, x6
    ldur d16, [x27, #142]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ldur d30, [x28, #142]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    zip1 v16.2d, v16.2d, v30.2d
    bfi x6, x8, #29, #28
    add x21, x6, x9, asr #28
    ushr v29.2d, v16.2d, #5
    ldp x6, x12, [x1, #-240]
    sub x5, x17, x6
    ldur d16, [x27, #143]
    add x6, x6, x11, lsl #1
    ldur d30, [x28, #143]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    zip1 v16.2d, v16.2d, v30.2d
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ushr v30.2d, v16.2d, #25
    add x22, x6, x8, asr #28
    ldp x6, x11, [x1, #-224]
    trn1 v16.4s, v29.4s, v30.4s
    ldp x5, x17, [x2, #64]
    sub x5, x5, x6
    srshl v16.4s, v16.4s, v31.4s
    add x6, x6, x12, lsl #1
    ldur d17, [x27, #150]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ldur d30, [x28, #150]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    zip1 v17.2d, v17.2d, v30.2d
    add x23, x6, x9, asr #28
    ldp x6, x12, [x1, #-208]
    shl v29.2d, v17.2d, #2
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    ushr v30.2d, v17.2d, #26
    sub x5, x5, x12
    trn1 v17.4s, v29.4s, v30.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    srshl v17.4s, v17.4s, v31.4s
    bfi x6, x9, #29, #28
    add x24, x6, x8, asr #28
    zip1 v3.2d, v16.2d, v17.2d
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #24
    zip2 v7.2d, v16.2d, v17.2d
    adcs x15, x15, x4
    str q3, [x3, #448]
    stp x13, x15, [x0, #160]
    ldp x13, x15, [x0, #176]
    str q7, [x25, #448]
    ubfx x4, x10, #40, #17
    add x10, x22, x10, asr #57
    sub v15.4s, v17.4s, v16.4s
    orr x4, x4, x10, lsl #17
    adcs x13, x13, x4
    addp v11.4s, v3.4s, v7.4s
    ubfx x4, x10, #47, #10
    add x10, x23, x10, asr #57
    stp q11, q15, [x30, #-128]
    orr x4, x4, x10, lsl #10
    sub v16.4s, v1.4s, v0.4s
    adcs x15, x15, x4
    stp x13, x15, [x0, #176]
    sub v17.4s, v3.4s, v2.4s
    ldp x13, x15, [x0, #192]
    ubfx x4, x10, #54, #3
    sub v18.4s, v2.4s, v0.4s
    add x10, x24, x10, asr #57
    bfi x4, x10, #3, #57
    sub v19.4s, v3.4s, v1.4s
    ldp x6, x11, [x1, #-192]
    ldp x5, x17, [x2, #80]
    sub v20.4s, v17.4s, v16.4s
    sub x5, x5, x6
    str q16, [x26, #16]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q17, [x26, #160]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q18, [x26, #304]
    bfi x6, x8, #29, #28
    add x21, x6, x9, asr #28
    str q19, [x26, #448]
    ldp x6, x12, [x1, #-176]
    sub x5, x17, x6
    str q20, [x26, #592]
    add x6, x6, x11, lsl #1
    sub v16.4s, v5.4s, v4.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    sub v17.4s, v7.4s, v6.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    sub v18.4s, v6.4s, v4.4s
    add x22, x6, x8, asr #28
    ldp x6, x11, [x1, #-160]
    sub v19.4s, v7.4s, v5.4s
    ldp x5, x17, [x2, #96]
    sub v20.4s, v17.4s, v16.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q16, [x20, #16]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    str q17, [x20, #160]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    str q18, [x20, #304]
    add x23, x6, x9, asr #28
    ldp x6, x12, [x1, #-144]
    str q19, [x20, #448]
    sub x5, x17, x6
    str q20, [x20, #592]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v21.4s, v9.4s, v8.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v22.4s, v13.4s, v12.4s
    bfi x6, x9, #29, #28
    add x24, x6, x8, asr #28
    stp q21, q22, [x30, #160]
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #60
    sub v21.4s, v11.4s, v10.4s
    adcs x13, x13, x4
    sub v22.4s, v15.4s, v14.4s
    ubfx x4, x10, #4, #53
    add x10, x22, x10, asr #57
    stp q21, q22, [x30, #448]
    orr x4, x4, x10, lsl #53
    adcs x15, x15, x4
    sub v21.4s, v10.4s, v8.4s
    stp x13, x15, [x0, #192]
    ldp x13, x15, [x0, #208]
    sub v22.4s, v14.4s, v12.4s
    ubfx x4, x10, #11, #46
    add x10, x23, x10, asr #57
    stp q21, q22, [x30, #736]
    orr x4, x4, x10, lsl #46
    sub v21.4s, v11.4s, v9.4s
    adcs x13, x13, x4
    ubfx x4, x10, #18, #39
    sub v22.4s, v15.4s, v13.4s
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #39
    str q21, [x30, #1024]
    adcs x15, x15, x4
    stp x13, x15, [x0, #208]
    str q22, [x30, #1040]
    ldp x13, x15, [x0, #224]
    ubfx x4, x10, #25, #32
    ldur d16, [x7, #28]
    ldp x6, x11, [x1, #-128]
    ldur d30, [x19, #28]
    ldp x5, x17, [x2, #112]
    sub x5, x5, x6
    zip1 v16.2d, v16.2d, v30.2d
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ushr v29.2d, v16.2d, #1
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ushr v30.2d, v16.2d, #29
    bfi x6, x8, #29, #28
    trn1 v16.4s, v29.4s, v30.4s
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #-112]
    srshl v16.4s, v16.4s, v31.4s
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    ldur d17, [x7, #35]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ldur d30, [x19, #35]
    and x6, x6, #0x1fffffff
    zip1 v17.2d, v17.2d, v30.2d
    bfi x6, x9, #29, #28
    add x22, x6, x8, asr #28
    ushr v29.2d, v17.2d, #2
    ldp x6, x11, [x1, #-96]
    ldp x5, x17, [x2, #128]
    ushr v30.2d, v17.2d, #30
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    trn1 v17.4s, v29.4s, v30.4s
    sub x5, x5, x11
    srshl v17.4s, v17.4s, v31.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    zip1 v0.2d, v16.2d, v17.2d
    bfi x6, x8, #29, #28
    add x23, x6, x9, asr #28
    zip2 v4.2d, v16.2d, v17.2d
    ldp x6, x12, [x1, #-80]
    sub x5, x17, x6
    str q0, [x3, #32]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    str q4, [x25, #32]
    add x9, x5, x6, asr #29
    sub v12.4s, v17.4s, v16.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    addp v8.4s, v0.4s, v4.4s
    add x24, x6, x8, asr #28
    add x10, x21, x10, asr #57
    stp q8, q12, [x30, #-960]
    orr x4, x4, x10, lsl #32
    adcs x13, x13, x4
    ldur d16, [x7, #156]
    ubfx x4, x10, #32, #25
    ldur d30, [x19, #156]
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #25
    zip1 v16.2d, v16.2d, v30.2d
    adcs x15, x15, x4
    stp x13, x15, [x0, #224]
    ushr v29.2d, v16.2d, #3
    ldp x13, x15, [x0, #240]
    ubfx x4, x10, #39, #18
    ushr v30.2d, v16.2d, #31
    add x10, x23, x10, asr #57
    trn1 v16.4s, v29.4s, v30.4s
    orr x4, x4, x10, lsl #18
    adcs x13, x13, x4
    srshl v16.4s, v16.4s, v31.4s
    ubfx x4, x10, #46, #11
    add x10, x24, x10, asr #57
    ldur d17, [x7, #163]
    orr x4, x4, x10, lsl #11
    adcs x15, x15, x4
    ldur d30, [x19, #163]
    stp x13, x15, [x0, #240]
    zip1 v17.2d, v17.2d, v30.2d
    ldp x13, x15, [x0, #256]
    ubfx x4, x10, #53, #4
    ushr v29.2d, v17.2d, #4
    ldp x6, x11, [x1, #-64]
    ldp x5, x17, [x2, #144]
    ushr v30.2d, v17.2d, #32
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    trn1 v17.4s, v29.4s, v30.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    srshl v17.4s, v17.4s, v31.4s
    and x6, x6, #0x1fffffff
    zip1 v1.2d, v16.2d, v17.2d
    bfi x6, x8, #29, #28
    add x21, x6, x9, asr #28
    zip2 v5.2d, v16.2d, v17.2d
    ldp x6, x12, [x1, #-48]
    sub x5, x17, x6
    str q1, [x3, #176]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    str q5, [x25, #176]
    add x9, x5, x6, asr #29
    sub v13.4s, v17.4s, v16.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    addp v9.4s, v1.4s, v5.4s
    add x22, x6, x8, asr #28
    ldp x6, x11, [x1, #-32]
    stp q9, q13, [x30, #-672]
    ldp x5, x17, [x2, #160]
    sub x5, x5, x6
    ldur d16, [x27, #28]
    add x6, x6, x12, lsl #1
    ldur d30, [x28, #28]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    zip1 v16.2d, v16.2d, v30.2d
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ushr v29.2d, v16.2d, #5
    add x23, x6, x9, asr #28
    ldp x6, x12, [x1, #-16]
    ldur d16, [x27, #29]
    sub x5, x17, x6
    ldur d30, [x28, #29]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    zip1 v16.2d, v16.2d, v30.2d
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ushr v30.2d, v16.2d, #25
    bfi x6, x9, #29, #28
    add x24, x6, x8, asr #28
    trn1 v16.4s, v29.4s, v30.4s
    add x10, x21, x10, asr #57
    bfi x4, x10, #4, #57
    srshl v16.4s, v16.4s, v31.4s
    add x10, x22, x10, asr #57
    ldur d17, [x27, #36]
    orr x4, x4, x10, lsl #61
    adcs x13, x13, x4
    ldur d30, [x28, #36]
    ubfx x4, x10, #3, #54
    add x10, x23, x10, asr #57
    zip1 v17.2d, v17.2d, v30.2d
    orr x4, x4, x10, lsl #54
    adcs x15, x15, x4
    shl v29.2d, v17.2d, #2
    stp x13, x15, [x0, #256]
    ushr v30.2d, v17.2d, #26
    ldp x13, x15, [x0, #272]
    ubfx x4, x10, #10, #47
    trn1 v17.4s, v29.4s, v30.4s
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #47
    srshl v17.4s, v17.4s, v31.4s
    adcs x13, x13, x4
    ubfx x4, x10, #17, #40
    zip1 v2.2d, v16.2d, v17.2d
    ldp x6, x11, [x1, #0]
    zip2 v6.2d, v16.2d, v17.2d
    ldp x5, x17, [x2, #176]
    sub x5, x5, x6
    str q2, [x3, #320]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q6, [x25, #320]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v14.4s, v17.4s, v16.4s
    bfi x6, x8, #29, #28
    addp v10.4s, v2.4s, v6.4s
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #16]
    stp q10, q14, [x30, #-384]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    ldur d16, [x27, #157]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ldur d30, [x28, #157]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    zip1 v16.2d, v16.2d, v30.2d
    add x22, x6, x8, asr #28
    shl v29.2d, v16.2d, #1
    ldp x6, x11, [x1, #32]
    ldp x5, x17, [x2, #192]
    ushr v30.2d, v16.2d, #27
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    trn1 v16.4s, v29.4s, v30.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    srshl v16.4s, v16.4s, v31.4s
    and x6, x6, #0x1fffffff
    ldur d17, [x27, #164]
    bfi x6, x8, #29, #28
    add x23, x6, x9, asr #28
    ldur d30, [x28, #164]
    ldp x6, x12, [x1, #48]
    sub x5, x17, x6
    zip1 v17.2d, v17.2d, v30.2d
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ushr v30.2d, v17.2d, #28
    add x9, x5, x6, asr #29
    trn1 v17.4s, v17.4s, v30.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    srshl v17.4s, v17.4s, v31.4s
    add x24, x6, x8, asr #28
    add x10, x21, x10, asr #57
    zip1 v3.2d, v16.2d, v17.2d
    orr x4, x4, x10, lsl #40
    adcs x15, x15, x4
    zip2 v7.2d, v16.2d, v17.2d
    stp x13, x15, [x0, #272]
    str q3, [x3, #464]
    ldp x13, x15, [x0, #288]
    ubfx x4, x10, #24, #33
    str q7, [x25, #464]
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #33
    sub v15.4s, v17.4s, v16.4s
    adcs x13, x13, x4
    ubfx x4, x10, #31, #26
    addp v11.4s, v3.4s, v7.4s
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #26
    stp q11, q15, [x30, #-96]
    adcs x15, x15, x4
    sub v16.4s, v1.4s, v0.4s
    stp x13, x15, [x0, #288]
    ldp x13, x15, [x0, #304]
    sub v17.4s, v3.4s, v2.4s
    ubfx x4, x10, #38, #19
    add x10, x24, x10, asr #57
    sub v18.4s, v2.4s, v0.4s
    orr x4, x4, x10, lsl #19
    adcs x13, x13, x4
    sub v19.4s, v3.4s, v1.4s
    ubfx x4, x10, #45, #12
    sub v20.4s, v17.4s, v16.4s
    ldp x6, x11, [x1, #64]
    ldp x5, x17, [x2, #208]
    str q16, [x26, #32]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q17, [x26, #176]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    str q18, [x26, #320]
    and x6, x6, #0x1fffffff
    str q19, [x26, #464]
    bfi x6, x8, #29, #28
    add x21, x6, x9, asr #28
    str q20, [x26, #608]
    ldp x6, x12, [x1, #80]
    sub x5, x17, x6
    sub v16.4s, v5.4s, v4.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v17.4s, v7.4s, v6.4s
    add x9, x5, x6, asr #29
    sub v18.4s, v6.4s, v4.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    sub v19.4s, v7.4s, v5.4s
    add x22, x6, x8, asr #28
    ldp x6, x11, [x1, #96]
    sub v20.4s, v17.4s, v16.4s
    ldp x5, x17, [x2, #224]
    sub x5, x5, x6
    str q16, [x20, #32]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q17, [x20, #176]
    add x8, x5, x6, asr #29
    str q18, [x20, #320]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    str q19, [x20, #464]
    add x23, x6, x9, asr #28
    ldp x6, x12, [x1, #112]
    str q20, [x20, #608]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub v21.4s, v9.4s, v8.4s
    sub x5, x5, x12
    sub v22.4s, v13.4s, v12.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    stp q21, q22, [x30, #192]
    bfi x6, x9, #29, #28
    add x24, x6, x8, asr #28
    sub v21.4s, v11.4s, v10.4s
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #12
    sub v22.4s, v15.4s, v14.4s
    adcs x15, x15, x4
    stp q21, q22, [x30, #480]
    stp x13, x15, [x0, #304]
    ldp x13, x15, [x0, #320]
    sub v21.4s, v10.4s, v8.4s
    ubfx x4, x10, #52, #5
    add x10, x22, x10, asr #57
    sub v22.4s, v14.4s, v12.4s
    bfi x4, x10, #5, #57
    add x10, x23, x10, asr #57
    stp q21, q22, [x30, #768]
    orr x4, x4, x10, lsl #62
    sub v21.4s, v11.4s, v9.4s
    adcs x13, x13, x4
    ubfx x4, x10, #2, #55
    sub v22.4s, v15.4s, v13.4s
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #55
    str q21, [x30, #1056]
    adcs x15, x15, x4
    stp x13, x15, [x0, #320]
    str q22, [x30, #1072]
    ldp x13, x15, [x0, #336]
    ubfx x4, x10, #9, #48
    ldur d16, [x7, #42]
    ldp x6, x11, [x1, #128]
    ldur d30, [x19, #42]
    ldp x5, x17, [x2, #240]
    sub x5, x5, x6
    zip1 v16.2d, v16.2d, v30.2d
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ushr v29.2d, v16.2d, #3
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ushr v30.2d, v16.2d, #31
    bfi x6, x8, #29, #28
    add x21, x6, x9, asr #28
    trn1 v16.4s, v29.4s, v30.4s
    ldp x6, x12, [x1, #144]
    srshl v16.4s, v16.4s, v31.4s
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    ldur d17, [x7, #49]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ldur d30, [x19, #49]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    zip1 v17.2d, v17.2d, v30.2d
    add x22, x6, x8, asr #28
    ldp x6, x11, [x1, #160]
    ushr v29.2d, v17.2d, #4
    ldp x5, x17, [x2, #256]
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
    add x23, x6, x9, asr #28
    ldp x6, x12, [x1, #176]
    zip2 v4.2d, v16.2d, v17.2d
    sub x5, x17, x6
    str q0, [x3, #48]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    str q4, [x25, #48]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v12.4s, v17.4s, v16.4s
    bfi x6, x9, #29, #28
    add x24, x6, x8, asr #28
    addp v8.4s, v0.4s, v4.4s
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #48
    stp q8, q12, [x30, #-928]
    adcs x13, x13, x4
    ldur d16, [x7, #170]
    ubfx x4, x10, #16, #41
    add x10, x22, x10, asr #57
    ldur d30, [x19, #170]
    orr x4, x4, x10, lsl #41
    adcs x15, x15, x4
    zip1 v16.2d, v16.2d, v30.2d
    stp x13, x15, [x0, #336]
    ldp x13, x15, [x0, #352]
    ushr v29.2d, v16.2d, #5
    ubfx x4, x10, #23, #34
    add x10, x23, x10, asr #57
    ldur d16, [x7, #171]
    orr x4, x4, x10, lsl #34
    ldur d30, [x19, #171]
    adcs x13, x13, x4
    ubfx x4, x10, #30, #27
    zip1 v16.2d, v16.2d, v30.2d
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #27
    ushr v30.2d, v16.2d, #25
    adcs x15, x15, x4
    stp x13, x15, [x0, #352]
    trn1 v16.4s, v29.4s, v30.4s
    ldp x13, x15, [x0, #368]
    ubfx x4, x10, #37, #20
    srshl v16.4s, v16.4s, v31.4s
    ldp x6, x11, [x1, #192]
    ldp x5, x17, [x2, #272]
    ldur d17, [x7, #178]
    sub x5, x5, x6
    ldur d30, [x19, #178]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    zip1 v17.2d, v17.2d, v30.2d
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    shl v29.2d, v17.2d, #2
    bfi x6, x8, #29, #28
    add x21, x6, x9, asr #28
    ushr v30.2d, v17.2d, #26
    ldp x6, x12, [x1, #208]
    sub x5, x17, x6
    trn1 v17.4s, v29.4s, v30.4s
    add x6, x6, x11, lsl #1
    srshl v17.4s, v17.4s, v31.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    zip1 v1.2d, v16.2d, v17.2d
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    zip2 v5.2d, v16.2d, v17.2d
    add x22, x6, x8, asr #28
    ldp x6, x11, [x1, #224]
    str q1, [x3, #192]
    ldp x5, x17, [x2, #288]
    sub x5, x5, x6
    str q5, [x25, #192]
    add x6, x6, x12, lsl #1
    sub v13.4s, v17.4s, v16.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    addp v9.4s, v1.4s, v5.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    stp q9, q13, [x30, #-640]
    add x23, x6, x9, asr #28
    ldp x6, x12, [x1, #240]
    ldur d16, [x27, #43]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    ldur d30, [x28, #43]
    sub x5, x5, x12
    zip1 v16.2d, v16.2d, v30.2d
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    shl v29.2d, v16.2d, #1
    bfi x6, x9, #29, #28
    add x24, x6, x8, asr #28
    ushr v30.2d, v16.2d, #27
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #20
    trn1 v16.4s, v29.4s, v30.4s
    adcs x13, x13, x4
    ubfx x4, x10, #44, #13
    srshl v16.4s, v16.4s, v31.4s
    add x10, x22, x10, asr #57
    ldur d17, [x27, #50]
    orr x4, x4, x10, lsl #13
    adcs x15, x15, x4
    ldur d30, [x28, #50]
    stp x13, x15, [x0, #368]
    ldp x13, x15, [x0, #384]
    zip1 v17.2d, v17.2d, v30.2d
    ubfx x4, x10, #51, #6
    add x10, x23, x10, asr #57
    ushr v30.2d, v17.2d, #28
    bfi x4, x10, #6, #57
    add x10, x24, x10, asr #57
    trn1 v17.4s, v17.4s, v30.4s
    orr x4, x4, x10, lsl #63
    srshl v17.4s, v17.4s, v31.4s
    adcs x13, x13, x4
    ubfx x4, x10, #1, #56
    zip1 v2.2d, v16.2d, v17.2d
    ldp x6, x11, [x1, #256]
    ldp x5, x17, [x2, #304]
    zip2 v6.2d, v16.2d, v17.2d
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q2, [x3, #336]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    str q6, [x25, #336]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    sub v14.4s, v17.4s, v16.4s
    add x21, x6, x9, asr #28
    addp v10.4s, v2.4s, v6.4s
    ldp x6, x12, [x1, #272]
    sub x5, x17, x6
    stp q10, q14, [x30, #-352]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ldur d16, [x27, #171]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d30, [x28, #171]
    bfi x6, x9, #29, #28
    add x22, x6, x8, asr #28
    zip1 v16.2d, v16.2d, v30.2d
    ldp x6, x11, [x1, #288]
    ushr v29.2d, v16.2d, #1
    ldp x5, x17, [x2, #320]
    sub x5, x5, x6
    ushr v30.2d, v16.2d, #29
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    trn1 v16.4s, v29.4s, v30.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    srshl v16.4s, v16.4s, v31.4s
    bfi x6, x8, #29, #28
    add x23, x6, x9, asr #28
    ldur d17, [x27, #178]
    ldp x6, x12, [x1, #304]
    ldur d30, [x28, #178]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    zip1 v17.2d, v17.2d, v30.2d
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ushr v29.2d, v17.2d, #2
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ushr v30.2d, v17.2d, #30
    add x24, x6, x8, asr #28
    add x10, x21, x10, asr #57
    trn1 v17.4s, v29.4s, v30.4s
    orr x4, x4, x10, lsl #56
    srshl v17.4s, v17.4s, v31.4s
    adcs x15, x15, x4
    stp x13, x15, [x0, #384]
    zip1 v3.2d, v16.2d, v17.2d
    ldp x13, x15, [x0, #400]
    ubfx x4, x10, #8, #49
    zip2 v7.2d, v16.2d, v17.2d
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #49
    str q3, [x3, #480]
    adcs x13, x13, x4
    ubfx x4, x10, #15, #42
    str q7, [x25, #480]
    add x10, x23, x10, asr #57
    sub v15.4s, v17.4s, v16.4s
    orr x4, x4, x10, lsl #42
    adcs x15, x15, x4
    addp v11.4s, v3.4s, v7.4s
    stp x13, x15, [x0, #400]
    ldp x13, x15, [x0, #416]
    stp q11, q15, [x30, #-64]
    ubfx x4, x10, #22, #35
    add x10, x24, x10, asr #57
    sub v16.4s, v1.4s, v0.4s
    orr x4, x4, x10, lsl #35
    adcs x13, x13, x4
    sub v17.4s, v3.4s, v2.4s
    ubfx x4, x10, #29, #28
    sub v18.4s, v2.4s, v0.4s
    ldp x6, x11, [x1, #320]
    ldp x5, x17, [x2, #336]
    sub v19.4s, v3.4s, v1.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub v20.4s, v17.4s, v16.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    str q16, [x26, #48]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    str q17, [x26, #192]
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #336]
    str q18, [x26, #336]
    sub x5, x17, x6
    str q19, [x26, #480]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    str q20, [x26, #624]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v16.4s, v5.4s, v4.4s
    bfi x6, x9, #29, #28
    add x22, x6, x8, asr #28
    sub v17.4s, v7.4s, v6.4s
    ldr w1, [x29], #4
    add x2, x16, x1, lsr #16
    sub v18.4s, v6.4s, v4.4s
    add x1, x16, w1, uxth
    sub v19.4s, v7.4s, v5.4s
    ldp x6, x11, [x1, #-16]
    ldp x5, x17, [x2, #0]
    sub v20.4s, v17.4s, v16.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q16, [x20, #48]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    str q17, [x20, #192]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    str q18, [x20, #336]
    add x23, x6, x9, asr #28
    str q19, [x20, #480]
    ldp x6, x12, [x1, #0]
    sub x5, x17, x6
    str q20, [x20, #624]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v21.4s, v9.4s, v8.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v22.4s, v13.4s, v12.4s
    bfi x6, x9, #29, #28
    add x24, x6, x8, asr #28
    stp q21, q22, [x30, #224]
    add x10, x21, x10, asr #57
    sub v21.4s, v11.4s, v10.4s
    orr x4, x4, x10, lsl #28
    adcs x15, x15, x4
    sub v22.4s, v15.4s, v14.4s
    stp x13, x15, [x0, #416]
    ldp x13, x15, [x0, #432]
    stp q21, q22, [x30, #512]
    ubfx x4, x10, #36, #21
    add x10, x22, x10, asr #57
    sub v21.4s, v10.4s, v8.4s
    orr x4, x4, x10, lsl #21
    adcs x13, x13, x4
    sub v22.4s, v14.4s, v12.4s
    ubfx x4, x10, #43, #14
    stp q21, q22, [x30, #800]
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #14
    sub v21.4s, v11.4s, v9.4s
    adcs x15, x15, x4
    stp x13, x15, [x0, #432]
    sub v22.4s, v15.4s, v13.4s
    ldr x13, [x0, #448]
    ubfx x4, x10, #50, #7
    str q21, [x30, #1088]
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #7
    str q22, [x30, #1104]
    adcs x13, x13, x4
    str x13, [x0, #448]
    add x0, x0, #456
    adr x5, .Lcompact_outer_offsets+12
    sub x5, x29, x5
    cbnz x5, .Lcompact_outer_tail
    add x7, x7, #57
    add x19, x19, #57
    add x27, x27, #57
    add x28, x28, #57
    add x3, x3, #64
    add x20, x20, #64
    add x25, x25, #64
    add x26, x26, #64
    add x30, x30, #128
    fmov x14, d26
    ldur d16, [x7, #-1]
    ldur d30, [x19, #-1]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v29.2d, v16.2d, #5
    ldur d16, [x7, #0]
    ldur d30, [x19, #0]
    zip1 v16.2d, v16.2d, v30.2d
    ushr v30.2d, v16.2d, #25
    trn1 v16.4s, v29.4s, v30.4s
    srshl v16.4s, v16.4s, v31.4s
    b .Lcompact_outer_tile
.Lcompact_outer_tail:
    ldur d16, [x7, #56]
    ldp x13, x15, [x0, #0]
    ldur d30, [x19, #56]
    ldr w1, [x29], #4
    add x2, x16, x1, lsr #16
    zip1 v16.2d, v16.2d, v30.2d
    add x1, x16, w1, uxth
    ldp x6, x11, [x1, #-128]
    ushr v29.2d, v16.2d, #5
    ldp x5, x17, [x2, #0]
    sub x5, x5, x6
    ldur d16, [x7, #57]
    add x6, x6, x12, lsl #1
    ldur d30, [x19, #57]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    zip1 v16.2d, v16.2d, v30.2d
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ushr v30.2d, v16.2d, #25
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #-112]
    trn1 v16.4s, v29.4s, v30.4s
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    srshl v16.4s, v16.4s, v31.4s
    sub x5, x5, x12
    ldur d17, [x7, #64]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d30, [x19, #64]
    bfi x6, x9, #29, #28
    add x22, x6, x8, asr #28
    zip1 v17.2d, v17.2d, v30.2d
    ldp x6, x11, [x1, #-96]
    ldp x5, x17, [x2, #16]
    shl v29.2d, v17.2d, #2
    sub x5, x5, x6
    ushr v30.2d, v17.2d, #26
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    trn1 v17.4s, v29.4s, v30.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    srshl v17.4s, v17.4s, v31.4s
    bfi x6, x8, #29, #28
    add x23, x6, x9, asr #28
    zip1 v0.2d, v16.2d, v17.2d
    ldp x6, x12, [x1, #-80]
    sub x5, x17, x6
    zip2 v4.2d, v16.2d, v17.2d
    add x6, x6, x11, lsl #1
    str q0, [x3, #64]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    str q4, [x25, #64]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    sub v12.4s, v17.4s, v16.4s
    add x24, x6, x8, asr #28
    add x10, x21, x10, asr #57
    addp v8.4s, v0.4s, v4.4s
    and x4, x10, #0x1ffffffffffffff
    add x10, x22, x10, asr #57
    stp q8, q12, [x30, #-896]
    orr x4, x4, x10, lsl #57
    ldur d16, [x7, #185]
    adcs x13, x13, x4
    ubfx x4, x10, #7, #50
    ldur d30, [x19, #185]
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #50
    zip1 v16.2d, v16.2d, v30.2d
    adcs x15, x15, x4
    stp x13, x15, [x0, #0]
    shl v29.2d, v16.2d, #1
    ldp x13, x15, [x0, #16]
    ushr v30.2d, v16.2d, #27
    ubfx x4, x10, #14, #43
    add x10, x24, x10, asr #57
    trn1 v16.4s, v29.4s, v30.4s
    orr x4, x4, x10, lsl #43
    adcs x13, x13, x4
    srshl v16.4s, v16.4s, v31.4s
    ubfx x4, x10, #21, #36
    ldp x6, x11, [x1, #-64]
    ldur d17, [x7, #192]
    ldp x5, x17, [x2, #32]
    sub x5, x5, x6
    ldur d30, [x19, #192]
    add x6, x6, x12, lsl #1
    zip1 v17.2d, v17.2d, v30.2d
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ushr v30.2d, v17.2d, #28
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    trn1 v17.4s, v17.4s, v30.4s
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #-48]
    srshl v17.4s, v17.4s, v31.4s
    sub x5, x17, x6
    zip1 v1.2d, v16.2d, v17.2d
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    zip2 v5.2d, v16.2d, v17.2d
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q1, [x3, #208]
    bfi x6, x9, #29, #28
    add x22, x6, x8, asr #28
    str q5, [x25, #208]
    ldp x6, x11, [x1, #-32]
    ldp x5, x17, [x2, #48]
    sub v13.4s, v17.4s, v16.4s
    sub x5, x5, x6
    addp v9.4s, v1.4s, v5.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    stp q9, q13, [x30, #-608]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldur d16, [x27, #57]
    bfi x6, x8, #29, #28
    add x23, x6, x9, asr #28
    ldur d30, [x28, #57]
    ldp x6, x12, [x1, #-16]
    sub x5, x17, x6
    zip1 v16.2d, v16.2d, v30.2d
    add x6, x6, x11, lsl #1
    ushr v29.2d, v16.2d, #1
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ushr v30.2d, v16.2d, #29
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    trn1 v16.4s, v29.4s, v30.4s
    add x24, x6, x8, asr #28
    add x10, x21, x10, asr #57
    srshl v16.4s, v16.4s, v31.4s
    orr x4, x4, x10, lsl #36
    ldur d17, [x27, #64]
    adcs x15, x15, x4
    stp x13, x15, [x0, #16]
    ldur d30, [x28, #64]
    ldp x13, x15, [x0, #32]
    ubfx x4, x10, #28, #29
    zip1 v17.2d, v17.2d, v30.2d
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #29
    ushr v29.2d, v17.2d, #2
    adcs x13, x13, x4
    ubfx x4, x10, #35, #22
    ushr v30.2d, v17.2d, #30
    add x10, x23, x10, asr #57
    trn1 v17.4s, v29.4s, v30.4s
    orr x4, x4, x10, lsl #22
    adcs x15, x15, x4
    srshl v17.4s, v17.4s, v31.4s
    stp x13, x15, [x0, #32]
    ldp x13, x15, [x0, #48]
    zip1 v2.2d, v16.2d, v17.2d
    ubfx x4, x10, #42, #15
    add x10, x24, x10, asr #57
    zip2 v6.2d, v16.2d, v17.2d
    orr x4, x4, x10, lsl #15
    adcs x13, x13, x4
    str q2, [x3, #352]
    ubfx x4, x10, #49, #8
    str q6, [x25, #352]
    ldp x6, x11, [x1, #0]
    ldp x5, x17, [x2, #64]
    sub v14.4s, v17.4s, v16.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    addp v10.4s, v2.4s, v6.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    stp q10, q14, [x30, #-320]
    and x6, x6, #0x1fffffff
    ldur d16, [x27, #185]
    bfi x6, x8, #29, #28
    add x21, x6, x9, asr #28
    ldur d30, [x28, #185]
    ldp x6, x12, [x1, #16]
    sub x5, x17, x6
    zip1 v16.2d, v16.2d, v30.2d
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ushr v29.2d, v16.2d, #3
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ushr v30.2d, v16.2d, #31
    bfi x6, x9, #29, #28
    trn1 v16.4s, v29.4s, v30.4s
    add x22, x6, x8, asr #28
    ldp x6, x11, [x1, #32]
    srshl v16.4s, v16.4s, v31.4s
    ldp x5, x17, [x2, #80]
    sub x5, x5, x6
    ldur d17, [x27, #191]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ldur d30, [x28, #191]
    add x8, x5, x6, asr #29
    zip1 v17.2d, v17.2d, v30.2d
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ushr v29.2d, v17.2d, #12
    add x23, x6, x9, asr #28
    ldp x6, x12, [x1, #48]
    ushr v30.2d, v17.2d, #40
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    orr v30.16b, v30.16b, v28.16b
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    trn1 v17.4s, v29.4s, v30.4s
    and x6, x6, #0x1fffffff
    srshl v17.4s, v17.4s, v31.4s
    bfi x6, x9, #29, #28
    add x24, x6, x8, asr #28
    zip1 v3.2d, v16.2d, v17.2d
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #8
    zip2 v7.2d, v16.2d, v17.2d
    adcs x15, x15, x4
    stp x13, x15, [x0, #48]
    str q3, [x3, #496]
    ldp x13, x15, [x0, #64]
    ubfx x4, x10, #56, #1
    str q7, [x25, #496]
    add x10, x22, x10, asr #57
    sub v15.4s, v17.4s, v16.4s
    bfi x4, x10, #1, #57
    add x10, x23, x10, asr #57
    addp v11.4s, v3.4s, v7.4s
    orr x4, x4, x10, lsl #58
    adcs x13, x13, x4
    stp q11, q15, [x30, #-32]
    ubfx x4, x10, #6, #51
    add x10, x24, x10, asr #57
    sub v16.4s, v1.4s, v0.4s
    orr x4, x4, x10, lsl #51
    sub v17.4s, v3.4s, v2.4s
    adcs x15, x15, x4
    stp x13, x15, [x0, #64]
    sub v18.4s, v2.4s, v0.4s
    ldp x13, x15, [x0, #80]
    ubfx x4, x10, #13, #44
    sub v19.4s, v3.4s, v1.4s
    ldp x6, x11, [x1, #64]
    ldp x5, x17, [x2, #96]
    sub v20.4s, v17.4s, v16.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q16, [x26, #64]
    sub x5, x5, x11
    str q17, [x26, #208]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q18, [x26, #352]
    bfi x6, x8, #29, #28
    add x21, x6, x9, asr #28
    str q19, [x26, #496]
    ldp x6, x12, [x1, #80]
    sub x5, x17, x6
    str q20, [x26, #640]
    add x6, x6, x11, lsl #1
    sub v16.4s, v5.4s, v4.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    sub v17.4s, v7.4s, v6.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    sub v18.4s, v6.4s, v4.4s
    add x22, x6, x8, asr #28
    ldp x6, x11, [x1, #96]
    sub v19.4s, v7.4s, v5.4s
    ldp x5, x17, [x2, #112]
    sub x5, x5, x6
    sub v20.4s, v17.4s, v16.4s
    add x6, x6, x12, lsl #1
    str q16, [x20, #64]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    str q17, [x20, #208]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    str q18, [x20, #352]
    add x23, x6, x9, asr #28
    mov x6, xzr
    str q19, [x20, #496]
    mov x12, xzr
    sub x5, x17, x6
    str q20, [x20, #640]
    add x6, x6, x11, lsl #1
    sub v21.4s, v9.4s, v8.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    sub v22.4s, v13.4s, v12.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    stp q21, q22, [x30, #256]
    add x24, x6, x8, asr #28
    add x10, x21, x10, asr #57
    sub v21.4s, v11.4s, v10.4s
    orr x4, x4, x10, lsl #44
    sub v22.4s, v15.4s, v14.4s
    adcs x13, x13, x4
    ubfx x4, x10, #20, #37
    stp q21, q22, [x30, #544]
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #37
    sub v21.4s, v10.4s, v8.4s
    adcs x15, x15, x4
    stp x13, x15, [x0, #80]
    sub v22.4s, v14.4s, v12.4s
    ldp x13, x15, [x0, #96]
    ubfx x4, x10, #27, #30
    stp q21, q22, [x30, #832]
    add x10, x23, x10, asr #57
    sub v21.4s, v11.4s, v9.4s
    orr x4, x4, x10, lsl #30
    adcs x13, x13, x4
    sub v22.4s, v15.4s, v13.4s
    ubfx x4, x10, #34, #23
    add x10, x24, x10, asr #57
    str q21, [x30, #1120]
    orr x4, x4, x10, lsl #23
    adcs x15, x15, x4
    str q22, [x30, #1136]
    stp x13, x15, [x0, #96]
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
    mov x19, x4
    mov x20, x26
    adr x21, .Lwide16384_pinned8192_wk_difference_radix
    ldp q30, q31, [x21]
    mov x21, x3
    movi v0.4s, #0
    ldr q16, [x20, #128]
    ldr q17, [x19, #128]
    sub v16.4s, v16.4s, v17.4s
    srshl v1.4s, v16.4s, v30.4s
    ldr q16, [x20, #272]
    ldr q17, [x19, #272]
    sub v16.4s, v16.4s, v17.4s
    srshl v2.4s, v16.4s, v30.4s
    ldr q16, [x20, #416]
    ldr q17, [x19, #416]
    sub v16.4s, v16.4s, v17.4s
    srshl v3.4s, v16.4s, v30.4s
    movi v4.4s, #0
    ldr q16, [x19, #704]
    ldr q17, [x20, #704]
    sub v16.4s, v16.4s, v17.4s
    srshl v5.4s, v16.4s, v30.4s
    ldr q16, [x19, #848]
    ldr q17, [x20, #848]
    sub v16.4s, v16.4s, v17.4s
    srshl v6.4s, v16.4s, v30.4s
    ldr q16, [x19, #992]
    ldr q17, [x20, #992]
    sub v16.4s, v16.4s, v17.4s
    srshl v7.4s, v16.4s, v30.4s
    mov x9, xzr
    mov x10, xzr
    mov x12, xzr
    adr x7, .Lcompact_outer_offsets
.Lcompact_inner_local_tile:
    ldr q16, [x20, #0]
    ldr w1, [x7], #4
    ldr q24, [x19, #0]
    add x2, x3, x1, lsr #16
    add x1, x3, w1, uxth
    sub v16.4s, v16.4s, v24.4s
    ldp x6, x11, [x1, #-144]
    ldr x5, [x2, #0]
    srshl v8.4s, v16.4s, v30.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ext v25.16b, v0.16b, v8.16b, #12
    sub x5, x5, x11
    add v0.4s, v16.4s, v25.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    mls v0.4s, v8.4s, v31.4s
    bfi x6, x8, #29, #28
    add x13, x6, x9, asr #28
    str q0, [x21, #0]
    ldp x6, x12, [x1, #-128]
    ldr x5, [x2, #8]
    ldr q17, [x20, #144]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    ldr q24, [x19, #144]
    sub x5, x5, x12
    sub v17.4s, v17.4s, v24.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    srshl v9.4s, v17.4s, v30.4s
    bfi x6, x9, #29, #28
    add x14, x6, x8, asr #28
    ext v25.16b, v1.16b, v9.16b, #12
    ldp x6, x11, [x1, #-112]
    ldr x5, [x2, #16]
    add v1.4s, v17.4s, v25.4s
    sub x5, x5, x6
    mls v1.4s, v9.4s, v31.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q1, [x21, #144]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldr q18, [x20, #288]
    bfi x6, x8, #29, #28
    add x15, x6, x9, asr #28
    ldr q24, [x19, #288]
    ldp x6, x12, [x1, #-96]
    ldr x5, [x2, #24]
    sub v18.4s, v18.4s, v24.4s
    sub x5, x5, x6
    srshl v10.4s, v18.4s, v30.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ext v25.16b, v2.16b, v10.16b, #12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    add v2.4s, v18.4s, v25.4s
    bfi x6, x9, #29, #28
    add x16, x6, x8, asr #28
    mls v2.4s, v10.4s, v31.4s
    add x10, x13, x10, asr #57
    and x4, x10, #0x1ffffffffffffff
    str q2, [x21, #288]
    add x10, x14, x10, asr #57
    ldr q19, [x20, #432]
    orr x4, x4, x10, lsl #57
    str x4, [x0, #0]
    ldr q24, [x19, #432]
    ubfx x4, x10, #7, #50
    add x10, x15, x10, asr #57
    sub v19.4s, v19.4s, v24.4s
    orr x4, x4, x10, lsl #50
    str x4, [x0, #8]
    srshl v11.4s, v19.4s, v30.4s
    ubfx x4, x10, #14, #43
    ext v25.16b, v3.16b, v11.16b, #12
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #43
    add v3.4s, v19.4s, v25.4s
    str x4, [x0, #16]
    ubfx x4, x10, #21, #36
    mls v3.4s, v11.4s, v31.4s
    ldp x6, x11, [x1, #-80]
    ldr x5, [x2, #32]
    str q3, [x21, #432]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub v21.4s, v1.4s, v0.4s
    sub x5, x5, x11
    sub v22.4s, v3.4s, v2.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v23.4s, v2.4s, v0.4s
    bfi x6, x8, #29, #28
    add x13, x6, x9, asr #28
    sub v24.4s, v3.4s, v1.4s
    ldp x6, x12, [x1, #-64]
    ldr x5, [x2, #40]
    sub v25.4s, v22.4s, v21.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    str q21, [x21, #1152]
    sub x5, x5, x12
    str q22, [x21, #1296]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q23, [x21, #1440]
    bfi x6, x9, #29, #28
    add x14, x6, x8, asr #28
    str q24, [x21, #1584]
    ldp x6, x11, [x1, #-48]
    ldr x5, [x2, #48]
    str q25, [x21, #1728]
    sub x5, x5, x6
    ldr q16, [x19, #576]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ldr q24, [x20, #576]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v16.4s, v16.4s, v24.4s
    bfi x6, x8, #29, #28
    add x15, x6, x9, asr #28
    srshl v12.4s, v16.4s, v30.4s
    ldp x6, x12, [x1, #-32]
    ldr x5, [x2, #56]
    ext v25.16b, v4.16b, v12.16b, #12
    sub x5, x5, x6
    add v16.4s, v16.4s, v25.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    mls v16.4s, v12.4s, v31.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q16, [x21, #576]
    bfi x6, x9, #29, #28
    add x16, x6, x8, asr #28
    trn1 v21.2d, v0.2d, v16.2d
    add x10, x13, x10, asr #57
    orr x4, x4, x10, lsl #36
    trn2 v22.2d, v0.2d, v16.2d
    str x4, [x0, #24]
    addp v0.4s, v0.4s, v16.4s
    ubfx x4, x10, #28, #29
    add x10, x14, x10, asr #57
    sub v4.4s, v22.4s, v21.4s
    orr x4, x4, x10, lsl #29
    str x4, [x0, #32]
    stp q0, q4, [x28, #-1024]
    ubfx x4, x10, #35, #22
    add x10, x15, x10, asr #57
    ldr q17, [x19, #720]
    orr x4, x4, x10, lsl #22
    ldr q24, [x20, #720]
    str x4, [x0, #40]
    ubfx x4, x10, #42, #15
    sub v17.4s, v17.4s, v24.4s
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #15
    srshl v13.4s, v17.4s, v30.4s
    str x4, [x0, #48]
    ubfx x4, x10, #49, #8
    ext v25.16b, v5.16b, v13.16b, #12
    ldp x6, x11, [x1, #-16]
    ldr x5, [x2, #64]
    add v17.4s, v17.4s, v25.4s
    sub x5, x5, x6
    mls v17.4s, v13.4s, v31.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q17, [x21, #720]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    trn1 v21.2d, v1.2d, v17.2d
    bfi x6, x8, #29, #28
    add x13, x6, x9, asr #28
    trn2 v22.2d, v1.2d, v17.2d
    ldp x6, x12, [x1, #0]
    addp v1.4s, v1.4s, v17.4s
    ldr x5, [x2, #72]
    sub x5, x5, x6
    sub v5.4s, v22.4s, v21.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    stp q1, q5, [x28, #-736]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldr q18, [x19, #864]
    bfi x6, x9, #29, #28
    add x14, x6, x8, asr #28
    ldr q24, [x20, #864]
    ldp x6, x11, [x1, #16]
    sub v18.4s, v18.4s, v24.4s
    ldr x5, [x2, #80]
    sub x5, x5, x6
    srshl v14.4s, v18.4s, v30.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ext v25.16b, v6.16b, v14.16b, #12
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    add v18.4s, v18.4s, v25.4s
    bfi x6, x8, #29, #28
    add x15, x6, x9, asr #28
    mls v18.4s, v14.4s, v31.4s
    ldp x6, x12, [x1, #32]
    str q18, [x21, #864]
    ldr x5, [x2, #88]
    sub x5, x5, x6
    trn1 v21.2d, v2.2d, v18.2d
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    trn2 v22.2d, v2.2d, v18.2d
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    addp v2.4s, v2.4s, v18.4s
    bfi x6, x9, #29, #28
    sub v6.4s, v22.4s, v21.4s
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    stp q2, q6, [x28, #-448]
    orr x4, x4, x10, lsl #8
    str x4, [x0, #56]
    ldr q19, [x19, #1008]
    ubfx x4, x10, #56, #1
    add x10, x14, x10, asr #57
    ldr q24, [x20, #1008]
    bfi x4, x10, #1, #57
    add x10, x15, x10, asr #57
    sub v19.4s, v19.4s, v24.4s
    orr x4, x4, x10, lsl #58
    srshl v15.4s, v19.4s, v30.4s
    str x4, [x0, #64]
    ubfx x4, x10, #6, #51
    ext v25.16b, v7.16b, v15.16b, #12
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #51
    add v19.4s, v19.4s, v25.4s
    str x4, [x0, #72]
    ubfx x4, x10, #13, #44
    mls v19.4s, v15.4s, v31.4s
    ldp x6, x11, [x1, #48]
    ldr x5, [x2, #96]
    str q19, [x21, #1008]
    sub x5, x5, x6
    trn1 v21.2d, v3.2d, v19.2d
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    trn2 v22.2d, v3.2d, v19.2d
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    addp v3.4s, v3.4s, v19.4s
    bfi x6, x8, #29, #28
    add x13, x6, x9, asr #28
    sub v7.4s, v22.4s, v21.4s
    ldp x6, x12, [x1, #64]
    stp q3, q7, [x28, #-160]
    ldr x5, [x2, #104]
    sub x5, x5, x6
    sub v21.4s, v17.4s, v16.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v22.4s, v19.4s, v18.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v23.4s, v18.4s, v16.4s
    bfi x6, x9, #29, #28
    add x14, x6, x8, asr #28
    sub v24.4s, v19.4s, v17.4s
    ldp x6, x11, [x1, #80]
    sub v25.4s, v22.4s, v21.4s
    ldr x5, [x2, #112]
    sub x5, x5, x6
    str q21, [x21, #1872]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q22, [x21, #2016]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q23, [x21, #2160]
    bfi x6, x8, #29, #28
    add x15, x6, x9, asr #28
    str q24, [x21, #2304]
    ldp x6, x12, [x1, #96]
    str q25, [x21, #2448]
    ldr x5, [x2, #120]
    sub x5, x5, x6
    sub v21.4s, v1.4s, v0.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v22.4s, v5.4s, v4.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    stp q21, q22, [x28, #128]
    bfi x6, x9, #29, #28
    sub v21.4s, v3.4s, v2.4s
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    sub v22.4s, v7.4s, v6.4s
    orr x4, x4, x10, lsl #44
    str x4, [x0, #80]
    stp q21, q22, [x28, #416]
    ubfx x4, x10, #20, #37
    add x10, x14, x10, asr #57
    sub v21.4s, v2.4s, v0.4s
    orr x4, x4, x10, lsl #37
    str x4, [x0, #88]
    sub v22.4s, v6.4s, v4.4s
    ubfx x4, x10, #27, #30
    stp q21, q22, [x28, #704]
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #30
    sub v21.4s, v3.4s, v1.4s
    str x4, [x0, #96]
    ubfx x4, x10, #34, #23
    sub v22.4s, v7.4s, v5.4s
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #23
    stp q21, q22, [x28, #992]
    str x4, [x0, #104]
    ubfx x4, x10, #41, #16
    ldr q16, [x20, #16]
    ldp x6, x11, [x1, #112]
    ldr q24, [x19, #16]
    ldr x5, [x2, #128]
    sub x5, x5, x6
    sub v16.4s, v16.4s, v24.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    srshl v0.4s, v16.4s, v30.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ext v25.16b, v8.16b, v0.16b, #12
    bfi x6, x8, #29, #28
    add v8.4s, v16.4s, v25.4s
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #128]
    mls v8.4s, v0.4s, v31.4s
    ldr x5, [x2, #136]
    sub x5, x5, x6
    str q8, [x21, #16]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ldr q17, [x20, #160]
    add x9, x5, x6, asr #29
    ldr q24, [x19, #160]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    sub v17.4s, v17.4s, v24.4s
    add x14, x6, x8, asr #28
    ldr w1, [x7], #4
    srshl v1.4s, v17.4s, v30.4s
    add x2, x3, x1, lsr #16
    add x1, x3, w1, uxth
    ext v25.16b, v9.16b, v1.16b, #12
    ldp x6, x11, [x1, #-352]
    ldr x5, [x2, #0]
    add v9.4s, v17.4s, v25.4s
    sub x5, x5, x6
    mls v9.4s, v1.4s, v31.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q9, [x21, #160]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldr q18, [x20, #304]
    bfi x6, x8, #29, #28
    add x15, x6, x9, asr #28
    ldr q24, [x19, #304]
    ldp x6, x12, [x1, #-336]
    sub v18.4s, v18.4s, v24.4s
    ldr x5, [x2, #8]
    sub x5, x5, x6
    srshl v2.4s, v18.4s, v30.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ext v25.16b, v10.16b, v2.16b, #12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    add v10.4s, v18.4s, v25.4s
    bfi x6, x9, #29, #28
    mls v10.4s, v2.4s, v31.4s
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    str q10, [x21, #304]
    orr x4, x4, x10, lsl #16
    str x4, [x0, #112]
    ldr q19, [x20, #448]
    ubfx x4, x10, #48, #9
    add x10, x14, x10, asr #57
    ldr q24, [x19, #448]
    orr x4, x4, x10, lsl #9
    str x4, [x0, #120]
    sub v19.4s, v19.4s, v24.4s
    ubfx x4, x10, #55, #2
    srshl v3.4s, v19.4s, v30.4s
    add x10, x15, x10, asr #57
    bfi x4, x10, #2, #57
    ext v25.16b, v11.16b, v3.16b, #12
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #59
    add v11.4s, v19.4s, v25.4s
    str x4, [x0, #128]
    ubfx x4, x10, #5, #52
    mls v11.4s, v3.4s, v31.4s
    ldp x6, x11, [x1, #-320]
    str q11, [x21, #448]
    ldr x5, [x2, #16]
    sub x5, x5, x6
    sub v21.4s, v9.4s, v8.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    sub v22.4s, v11.4s, v10.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v23.4s, v10.4s, v8.4s
    bfi x6, x8, #29, #28
    sub v24.4s, v11.4s, v9.4s
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #-304]
    sub v25.4s, v22.4s, v21.4s
    ldr x5, [x2, #24]
    sub x5, x5, x6
    str q21, [x21, #1168]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    str q22, [x21, #1312]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q23, [x21, #1456]
    bfi x6, x9, #29, #28
    str q24, [x21, #1600]
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #-288]
    str q25, [x21, #1744]
    ldr x5, [x2, #32]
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
    add x15, x6, x9, asr #28
    ldp x6, x12, [x1, #-272]
    ext v25.16b, v12.16b, v4.16b, #12
    ldr x5, [x2, #40]
    sub x5, x5, x6
    add v16.4s, v16.4s, v25.4s
    add x6, x6, x11, lsl #1
    mls v16.4s, v4.4s, v31.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    str q16, [x21, #592]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    trn1 v21.2d, v8.2d, v16.2d
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    trn2 v22.2d, v8.2d, v16.2d
    orr x4, x4, x10, lsl #52
    str x4, [x0, #136]
    addp v8.4s, v8.4s, v16.4s
    ubfx x4, x10, #12, #45
    sub v12.4s, v22.4s, v21.4s
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #45
    stp q8, q12, [x28, #-992]
    str x4, [x0, #144]
    ubfx x4, x10, #19, #38
    ldr q17, [x19, #736]
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #38
    ldr q24, [x20, #736]
    str x4, [x0, #152]
    sub v17.4s, v17.4s, v24.4s
    ubfx x4, x10, #26, #31
    add x10, x16, x10, asr #57
    srshl v5.4s, v17.4s, v30.4s
    orr x4, x4, x10, lsl #31
    str x4, [x0, #160]
    ext v25.16b, v13.16b, v5.16b, #12
    ubfx x4, x10, #33, #24
    ldp x6, x11, [x1, #-256]
    add v17.4s, v17.4s, v25.4s
    ldr x5, [x2, #48]
    mls v17.4s, v5.4s, v31.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q17, [x21, #736]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    trn1 v21.2d, v9.2d, v17.2d
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    trn2 v22.2d, v9.2d, v17.2d
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #-240]
    addp v9.4s, v9.4s, v17.4s
    ldr x5, [x2, #56]
    sub v13.4s, v22.4s, v21.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    stp q9, q13, [x28, #-704]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ldr q18, [x19, #880]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ldr q24, [x20, #880]
    add x14, x6, x8, asr #28
    sub v18.4s, v18.4s, v24.4s
    ldp x6, x11, [x1, #-224]
    ldr x5, [x2, #64]
    srshl v6.4s, v18.4s, v30.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ext v25.16b, v14.16b, v6.16b, #12
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    add v18.4s, v18.4s, v25.4s
    and x6, x6, #0x1fffffff
    mls v18.4s, v6.4s, v31.4s
    bfi x6, x8, #29, #28
    add x15, x6, x9, asr #28
    str q18, [x21, #880]
    ldp x6, x12, [x1, #-208]
    ldr x5, [x2, #72]
    trn1 v21.2d, v10.2d, v18.2d
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    trn2 v22.2d, v10.2d, v18.2d
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    addp v10.4s, v10.4s, v18.4s
    and x6, x6, #0x1fffffff
    sub v14.4s, v22.4s, v21.4s
    bfi x6, x9, #29, #28
    add x16, x6, x8, asr #28
    stp q10, q14, [x28, #-416]
    add x10, x13, x10, asr #57
    orr x4, x4, x10, lsl #24
    ldr q19, [x19, #1024]
    str x4, [x0, #168]
    ubfx x4, x10, #40, #17
    ldr q24, [x20, #1024]
    add x10, x14, x10, asr #57
    sub v19.4s, v19.4s, v24.4s
    orr x4, x4, x10, lsl #17
    str x4, [x0, #176]
    srshl v7.4s, v19.4s, v30.4s
    ubfx x4, x10, #47, #10
    add x10, x15, x10, asr #57
    ext v25.16b, v15.16b, v7.16b, #12
    orr x4, x4, x10, lsl #10
    str x4, [x0, #184]
    add v19.4s, v19.4s, v25.4s
    ubfx x4, x10, #54, #3
    mls v19.4s, v7.4s, v31.4s
    add x10, x16, x10, asr #57
    bfi x4, x10, #3, #57
    str q19, [x21, #1024]
    ldp x6, x11, [x1, #-192]
    ldr x5, [x2, #80]
    trn1 v21.2d, v11.2d, v19.2d
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    trn2 v22.2d, v11.2d, v19.2d
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    addp v11.4s, v11.4s, v19.4s
    and x6, x6, #0x1fffffff
    sub v15.4s, v22.4s, v21.4s
    bfi x6, x8, #29, #28
    add x13, x6, x9, asr #28
    stp q11, q15, [x28, #-128]
    ldp x6, x12, [x1, #-176]
    ldr x5, [x2, #88]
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
    add x14, x6, x8, asr #28
    sub v25.4s, v22.4s, v21.4s
    ldp x6, x11, [x1, #-160]
    ldr x5, [x2, #96]
    str q21, [x21, #1888]
    sub x5, x5, x6
    str q22, [x21, #2032]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q23, [x21, #2176]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q24, [x21, #2320]
    bfi x6, x8, #29, #28
    add x15, x6, x9, asr #28
    str q25, [x21, #2464]
    ldp x6, x12, [x1, #-144]
    ldr x5, [x2, #104]
    sub v21.4s, v9.4s, v8.4s
    sub x5, x5, x6
    sub v22.4s, v13.4s, v12.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    stp q21, q22, [x28, #160]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v21.4s, v11.4s, v10.4s
    bfi x6, x9, #29, #28
    add x16, x6, x8, asr #28
    sub v22.4s, v15.4s, v14.4s
    add x10, x13, x10, asr #57
    stp q21, q22, [x28, #448]
    orr x4, x4, x10, lsl #60
    str x4, [x0, #192]
    sub v21.4s, v10.4s, v8.4s
    ubfx x4, x10, #4, #53
    add x10, x14, x10, asr #57
    sub v22.4s, v14.4s, v12.4s
    orr x4, x4, x10, lsl #53
    str x4, [x0, #200]
    stp q21, q22, [x28, #736]
    ubfx x4, x10, #11, #46
    sub v21.4s, v11.4s, v9.4s
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #46
    sub v22.4s, v15.4s, v13.4s
    str x4, [x0, #208]
    ubfx x4, x10, #18, #39
    str q21, [x28, #1024]
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #39
    str q22, [x28, #1040]
    str x4, [x0, #216]
    ubfx x4, x10, #25, #32
    ldr q16, [x20, #32]
    ldp x6, x11, [x1, #-128]
    ldr q24, [x19, #32]
    ldr x5, [x2, #112]
    sub x5, x5, x6
    sub v16.4s, v16.4s, v24.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    srshl v8.4s, v16.4s, v30.4s
    add x8, x5, x6, asr #29
    ext v25.16b, v0.16b, v8.16b, #12
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add v0.4s, v16.4s, v25.4s
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #-112]
    mls v0.4s, v8.4s, v31.4s
    ldr x5, [x2, #120]
    sub x5, x5, x6
    str q0, [x21, #32]
    add x6, x6, x11, lsl #1
    ldr q17, [x20, #176]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ldr q24, [x19, #176]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    sub v17.4s, v17.4s, v24.4s
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #-96]
    srshl v9.4s, v17.4s, v30.4s
    ldr x5, [x2, #128]
    ext v25.16b, v1.16b, v9.16b, #12
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    add v1.4s, v17.4s, v25.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    mls v1.4s, v9.4s, v31.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    str q1, [x21, #176]
    add x15, x6, x9, asr #28
    ldr q18, [x20, #320]
    ldp x6, x12, [x1, #-80]
    ldr x5, [x2, #136]
    ldr q24, [x19, #320]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub v18.4s, v18.4s, v24.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    srshl v10.4s, v18.4s, v30.4s
    and x6, x6, #0x1fffffff
    ext v25.16b, v2.16b, v10.16b, #12
    bfi x6, x9, #29, #28
    add x16, x6, x8, asr #28
    add v2.4s, v18.4s, v25.4s
    add x10, x13, x10, asr #57
    orr x4, x4, x10, lsl #32
    mls v2.4s, v10.4s, v31.4s
    str x4, [x0, #224]
    ubfx x4, x10, #32, #25
    str q2, [x21, #320]
    add x10, x14, x10, asr #57
    ldr q19, [x20, #464]
    orr x4, x4, x10, lsl #25
    str x4, [x0, #232]
    ldr q24, [x19, #464]
    ubfx x4, x10, #39, #18
    add x10, x15, x10, asr #57
    sub v19.4s, v19.4s, v24.4s
    orr x4, x4, x10, lsl #18
    str x4, [x0, #240]
    srshl v11.4s, v19.4s, v30.4s
    ubfx x4, x10, #46, #11
    ext v25.16b, v3.16b, v11.16b, #12
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #11
    add v3.4s, v19.4s, v25.4s
    str x4, [x0, #248]
    ubfx x4, x10, #53, #4
    mls v3.4s, v11.4s, v31.4s
    ldp x6, x11, [x1, #-64]
    ldr x5, [x2, #144]
    str q3, [x21, #464]
    sub x5, x5, x6
    sub v21.4s, v1.4s, v0.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    sub v22.4s, v3.4s, v2.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v23.4s, v2.4s, v0.4s
    bfi x6, x8, #29, #28
    add x13, x6, x9, asr #28
    sub v24.4s, v3.4s, v1.4s
    ldp x6, x12, [x1, #-48]
    sub v25.4s, v22.4s, v21.4s
    ldr x5, [x2, #152]
    sub x5, x5, x6
    str q21, [x21, #1184]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    str q22, [x21, #1328]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q23, [x21, #1472]
    bfi x6, x9, #29, #28
    str q24, [x21, #1616]
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #-32]
    str q25, [x21, #1760]
    ldr x5, [x2, #160]
    sub x5, x5, x6
    ldr q16, [x19, #608]
    add x6, x6, x12, lsl #1
    ldr q24, [x20, #608]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    sub v16.4s, v16.4s, v24.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    srshl v12.4s, v16.4s, v30.4s
    add x15, x6, x9, asr #28
    ldp x6, x12, [x1, #-16]
    ext v25.16b, v4.16b, v12.16b, #12
    ldr x5, [x2, #168]
    add v16.4s, v16.4s, v25.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    mls v16.4s, v12.4s, v31.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    str q16, [x21, #608]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    trn1 v21.2d, v0.2d, v16.2d
    add x16, x6, x8, asr #28
    trn2 v22.2d, v0.2d, v16.2d
    add x10, x13, x10, asr #57
    bfi x4, x10, #4, #57
    addp v0.4s, v0.4s, v16.4s
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #61
    sub v4.4s, v22.4s, v21.4s
    str x4, [x0, #256]
    ubfx x4, x10, #3, #54
    stp q0, q4, [x28, #-960]
    add x10, x15, x10, asr #57
    ldr q17, [x19, #752]
    orr x4, x4, x10, lsl #54
    str x4, [x0, #264]
    ldr q24, [x20, #752]
    ubfx x4, x10, #10, #47
    add x10, x16, x10, asr #57
    sub v17.4s, v17.4s, v24.4s
    orr x4, x4, x10, lsl #47
    str x4, [x0, #272]
    srshl v13.4s, v17.4s, v30.4s
    ubfx x4, x10, #17, #40
    ext v25.16b, v5.16b, v13.16b, #12
    ldp x6, x11, [x1, #0]
    ldr x5, [x2, #176]
    add v17.4s, v17.4s, v25.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    mls v17.4s, v13.4s, v31.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    str q17, [x21, #752]
    and x6, x6, #0x1fffffff
    trn1 v21.2d, v1.2d, v17.2d
    bfi x6, x8, #29, #28
    add x13, x6, x9, asr #28
    trn2 v22.2d, v1.2d, v17.2d
    ldp x6, x12, [x1, #16]
    ldr x5, [x2, #184]
    addp v1.4s, v1.4s, v17.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub v5.4s, v22.4s, v21.4s
    sub x5, x5, x12
    stp q1, q5, [x28, #-672]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldr q18, [x19, #896]
    bfi x6, x9, #29, #28
    add x14, x6, x8, asr #28
    ldr q24, [x20, #896]
    ldp x6, x11, [x1, #32]
    ldr x5, [x2, #192]
    sub v18.4s, v18.4s, v24.4s
    sub x5, x5, x6
    srshl v14.4s, v18.4s, v30.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ext v25.16b, v6.16b, v14.16b, #12
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    add v18.4s, v18.4s, v25.4s
    bfi x6, x8, #29, #28
    add x15, x6, x9, asr #28
    mls v18.4s, v14.4s, v31.4s
    ldp x6, x12, [x1, #48]
    str q18, [x21, #896]
    ldr x5, [x2, #200]
    sub x5, x5, x6
    trn1 v21.2d, v2.2d, v18.2d
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    trn2 v22.2d, v2.2d, v18.2d
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    addp v2.4s, v2.4s, v18.4s
    bfi x6, x9, #29, #28
    sub v6.4s, v22.4s, v21.4s
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    stp q2, q6, [x28, #-384]
    orr x4, x4, x10, lsl #40
    str x4, [x0, #280]
    ldr q19, [x19, #1040]
    ubfx x4, x10, #24, #33
    ldr q24, [x20, #1040]
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #33
    sub v19.4s, v19.4s, v24.4s
    str x4, [x0, #288]
    ubfx x4, x10, #31, #26
    srshl v15.4s, v19.4s, v30.4s
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #26
    ext v25.16b, v7.16b, v15.16b, #12
    str x4, [x0, #296]
    add v19.4s, v19.4s, v25.4s
    ubfx x4, x10, #38, #19
    add x10, x16, x10, asr #57
    mls v19.4s, v15.4s, v31.4s
    orr x4, x4, x10, lsl #19
    str x4, [x0, #304]
    str q19, [x21, #1040]
    ubfx x4, x10, #45, #12
    ldp x6, x11, [x1, #64]
    trn1 v21.2d, v3.2d, v19.2d
    ldr x5, [x2, #208]
    trn2 v22.2d, v3.2d, v19.2d
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    addp v3.4s, v3.4s, v19.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    sub v7.4s, v22.4s, v21.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    stp q3, q7, [x28, #-96]
    add x13, x6, x9, asr #28
    sub v21.4s, v17.4s, v16.4s
    ldp x6, x12, [x1, #80]
    ldr x5, [x2, #216]
    sub v22.4s, v19.4s, v18.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub v23.4s, v18.4s, v16.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    sub v24.4s, v19.4s, v17.4s
    and x6, x6, #0x1fffffff
    sub v25.4s, v22.4s, v21.4s
    bfi x6, x9, #29, #28
    add x14, x6, x8, asr #28
    str q21, [x21, #1904]
    ldp x6, x11, [x1, #96]
    ldr x5, [x2, #224]
    str q22, [x21, #2048]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q23, [x21, #2192]
    sub x5, x5, x11
    str q24, [x21, #2336]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q25, [x21, #2480]
    bfi x6, x8, #29, #28
    add x15, x6, x9, asr #28
    sub v21.4s, v1.4s, v0.4s
    ldp x6, x12, [x1, #112]
    ldr x5, [x2, #232]
    sub v22.4s, v5.4s, v4.4s
    sub x5, x5, x6
    stp q21, q22, [x28, #192]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v21.4s, v3.4s, v2.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v22.4s, v7.4s, v6.4s
    bfi x6, x9, #29, #28
    add x16, x6, x8, asr #28
    stp q21, q22, [x28, #480]
    add x10, x13, x10, asr #57
    sub v21.4s, v2.4s, v0.4s
    orr x4, x4, x10, lsl #12
    str x4, [x0, #312]
    sub v22.4s, v6.4s, v4.4s
    ubfx x4, x10, #52, #5
    add x10, x14, x10, asr #57
    stp q21, q22, [x28, #768]
    bfi x4, x10, #5, #57
    add x10, x15, x10, asr #57
    sub v21.4s, v3.4s, v1.4s
    orr x4, x4, x10, lsl #62
    sub v22.4s, v7.4s, v5.4s
    str x4, [x0, #320]
    ubfx x4, x10, #2, #55
    str q21, [x28, #1056]
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #55
    str q22, [x28, #1072]
    str x4, [x0, #328]
    ubfx x4, x10, #9, #48
    ldr q16, [x20, #48]
    ldp x6, x11, [x1, #128]
    ldr q24, [x19, #48]
    ldr x5, [x2, #240]
    sub x5, x5, x6
    sub v16.4s, v16.4s, v24.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    srshl v0.4s, v16.4s, v30.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ext v25.16b, v8.16b, v0.16b, #12
    bfi x6, x8, #29, #28
    add v8.4s, v16.4s, v25.4s
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #144]
    mls v8.4s, v0.4s, v31.4s
    ldr x5, [x2, #248]
    sub x5, x5, x6
    str q8, [x21, #48]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ldr q17, [x20, #192]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldr q24, [x19, #192]
    bfi x6, x9, #29, #28
    sub v17.4s, v17.4s, v24.4s
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #160]
    srshl v1.4s, v17.4s, v30.4s
    ldr x5, [x2, #256]
    sub x5, x5, x6
    ext v25.16b, v9.16b, v1.16b, #12
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add v9.4s, v17.4s, v25.4s
    add x8, x5, x6, asr #29
    mls v9.4s, v1.4s, v31.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    str q9, [x21, #192]
    add x15, x6, x9, asr #28
    ldp x6, x12, [x1, #176]
    ldr q18, [x20, #336]
    ldr x5, [x2, #264]
    sub x5, x5, x6
    ldr q24, [x19, #336]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v18.4s, v18.4s, v24.4s
    add x9, x5, x6, asr #29
    srshl v2.4s, v18.4s, v30.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ext v25.16b, v10.16b, v2.16b, #12
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    add v10.4s, v18.4s, v25.4s
    orr x4, x4, x10, lsl #48
    str x4, [x0, #336]
    mls v10.4s, v2.4s, v31.4s
    ubfx x4, x10, #16, #41
    str q10, [x21, #336]
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #41
    ldr q19, [x20, #480]
    str x4, [x0, #344]
    ubfx x4, x10, #23, #34
    ldr q24, [x19, #480]
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #34
    sub v19.4s, v19.4s, v24.4s
    str x4, [x0, #352]
    ubfx x4, x10, #30, #27
    srshl v3.4s, v19.4s, v30.4s
    add x10, x16, x10, asr #57
    ext v25.16b, v11.16b, v3.16b, #12
    orr x4, x4, x10, lsl #27
    str x4, [x0, #360]
    add v11.4s, v19.4s, v25.4s
    ubfx x4, x10, #37, #20
    ldp x6, x11, [x1, #192]
    mls v11.4s, v3.4s, v31.4s
    ldr x5, [x2, #272]
    sub x5, x5, x6
    str q11, [x21, #480]
    add x6, x6, x12, lsl #1
    sub v21.4s, v9.4s, v8.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    sub v22.4s, v11.4s, v10.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    sub v23.4s, v10.4s, v8.4s
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #208]
    sub v24.4s, v11.4s, v9.4s
    ldr x5, [x2, #280]
    sub x5, x5, x6
    sub v25.4s, v22.4s, v21.4s
    add x6, x6, x11, lsl #1
    str q21, [x21, #1200]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    str q22, [x21, #1344]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    str q23, [x21, #1488]
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #224]
    str q24, [x21, #1632]
    ldr x5, [x2, #288]
    str q25, [x21, #1776]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ldr q16, [x19, #624]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ldr q24, [x20, #624]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    sub v16.4s, v16.4s, v24.4s
    add x15, x6, x9, asr #28
    ldp x6, x12, [x1, #240]
    srshl v4.4s, v16.4s, v30.4s
    ldr x5, [x2, #296]
    ext v25.16b, v12.16b, v4.16b, #12
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    add v16.4s, v16.4s, v25.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    mls v16.4s, v4.4s, v31.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    str q16, [x21, #624]
    add x16, x6, x8, asr #28
    trn1 v21.2d, v8.2d, v16.2d
    add x10, x13, x10, asr #57
    orr x4, x4, x10, lsl #20
    trn2 v22.2d, v8.2d, v16.2d
    str x4, [x0, #368]
    ubfx x4, x10, #44, #13
    addp v8.4s, v8.4s, v16.4s
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #13
    sub v12.4s, v22.4s, v21.4s
    str x4, [x0, #376]
    ubfx x4, x10, #51, #6
    stp q8, q12, [x28, #-928]
    add x10, x15, x10, asr #57
    ldr q17, [x19, #768]
    bfi x4, x10, #6, #57
    add x10, x16, x10, asr #57
    ldr q24, [x20, #768]
    orr x4, x4, x10, lsl #63
    str x4, [x0, #384]
    sub v17.4s, v17.4s, v24.4s
    ubfx x4, x10, #1, #56
    ldp x6, x11, [x1, #256]
    srshl v5.4s, v17.4s, v30.4s
    ldr x5, [x2, #304]
    ext v25.16b, v13.16b, v5.16b, #12
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    add v17.4s, v17.4s, v25.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    mls v17.4s, v5.4s, v31.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    str q17, [x21, #768]
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #272]
    trn1 v21.2d, v9.2d, v17.2d
    ldr x5, [x2, #312]
    trn2 v22.2d, v9.2d, v17.2d
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    addp v9.4s, v9.4s, v17.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    sub v13.4s, v22.4s, v21.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    stp q9, q13, [x28, #-640]
    add x14, x6, x8, asr #28
    ldr q18, [x19, #912]
    ldp x6, x11, [x1, #288]
    ldr x5, [x2, #320]
    ldr q24, [x20, #912]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub v18.4s, v18.4s, v24.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    srshl v6.4s, v18.4s, v30.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ext v25.16b, v14.16b, v6.16b, #12
    add x15, x6, x9, asr #28
    add v18.4s, v18.4s, v25.4s
    ldp x6, x12, [x1, #304]
    ldr x5, [x2, #328]
    mls v18.4s, v6.4s, v31.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    str q18, [x21, #912]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    trn1 v21.2d, v10.2d, v18.2d
    and x6, x6, #0x1fffffff
    trn2 v22.2d, v10.2d, v18.2d
    bfi x6, x9, #29, #28
    add x16, x6, x8, asr #28
    addp v10.4s, v10.4s, v18.4s
    add x10, x13, x10, asr #57
    orr x4, x4, x10, lsl #56
    sub v14.4s, v22.4s, v21.4s
    str x4, [x0, #392]
    ubfx x4, x10, #8, #49
    stp q10, q14, [x28, #-352]
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #49
    ldr q19, [x19, #1056]
    str x4, [x0, #400]
    ldr q24, [x20, #1056]
    ubfx x4, x10, #15, #42
    add x10, x15, x10, asr #57
    sub v19.4s, v19.4s, v24.4s
    orr x4, x4, x10, lsl #42
    str x4, [x0, #408]
    srshl v7.4s, v19.4s, v30.4s
    ubfx x4, x10, #22, #35
    add x10, x16, x10, asr #57
    ext v25.16b, v15.16b, v7.16b, #12
    orr x4, x4, x10, lsl #35
    add v19.4s, v19.4s, v25.4s
    str x4, [x0, #416]
    ubfx x4, x10, #29, #28
    mls v19.4s, v7.4s, v31.4s
    ldp x6, x11, [x1, #320]
    ldr x5, [x2, #336]
    str q19, [x21, #1056]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    trn1 v21.2d, v11.2d, v19.2d
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    trn2 v22.2d, v11.2d, v19.2d
    and x6, x6, #0x1fffffff
    addp v11.4s, v11.4s, v19.4s
    bfi x6, x8, #29, #28
    add x13, x6, x9, asr #28
    sub v15.4s, v22.4s, v21.4s
    ldp x6, x12, [x1, #336]
    ldr x5, [x2, #344]
    stp q11, q15, [x28, #-64]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub v21.4s, v17.4s, v16.4s
    sub x5, x5, x12
    sub v22.4s, v19.4s, v18.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v23.4s, v18.4s, v16.4s
    bfi x6, x9, #29, #28
    add x14, x6, x8, asr #28
    sub v24.4s, v19.4s, v17.4s
    ldr w1, [x7], #4
    add x2, x3, x1, lsr #16
    sub v25.4s, v22.4s, v21.4s
    add x1, x3, w1, uxth
    ldp x6, x11, [x1, #-16]
    str q21, [x21, #1920]
    ldr x5, [x2, #0]
    str q22, [x21, #2064]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q23, [x21, #2208]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    str q24, [x21, #2352]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    str q25, [x21, #2496]
    add x15, x6, x9, asr #28
    sub v21.4s, v9.4s, v8.4s
    ldp x6, x12, [x1, #0]
    ldr x5, [x2, #8]
    sub v22.4s, v13.4s, v12.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    stp q21, q22, [x28, #224]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    sub v21.4s, v11.4s, v10.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    sub v22.4s, v15.4s, v14.4s
    add x16, x6, x8, asr #28
    stp q21, q22, [x28, #512]
    add x10, x13, x10, asr #57
    orr x4, x4, x10, lsl #28
    sub v21.4s, v10.4s, v8.4s
    str x4, [x0, #424]
    ubfx x4, x10, #36, #21
    sub v22.4s, v14.4s, v12.4s
    add x10, x14, x10, asr #57
    orr x4, x4, x10, lsl #21
    stp q21, q22, [x28, #800]
    str x4, [x0, #432]
    sub v21.4s, v11.4s, v9.4s
    ubfx x4, x10, #43, #14
    add x10, x15, x10, asr #57
    sub v22.4s, v15.4s, v13.4s
    orr x4, x4, x10, lsl #14
    str x4, [x0, #440]
    str q21, [x28, #1088]
    ubfx x4, x10, #50, #7
    add x10, x16, x10, asr #57
    str q22, [x28, #1104]
    orr x4, x4, x10, lsl #7
    str x4, [x0, #448]
    add x0, x0, #456
    adr x5, .Lcompact_outer_offsets+12
    sub x5, x7, x5
    cbnz x5, .Lcompact_inner_local_tail
    add x19, x19, #64
    add x20, x20, #64
    add x21, x21, #64
    add x28, x28, #128
    b .Lcompact_inner_local_tile
.Lcompact_inner_local_tail:
    ldr q16, [x20, #64]
    ldr w1, [x7], #4
    ldr q24, [x19, #64]
    add x2, x3, x1, lsr #16
    add x1, x3, w1, uxth
    sub v16.4s, v16.4s, v24.4s
    ldp x6, x11, [x1, #-128]
    ldr x5, [x2, #0]
    srshl v8.4s, v16.4s, v30.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ext v25.16b, v0.16b, v8.16b, #12
    sub x5, x5, x11
    add v0.4s, v16.4s, v25.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    mls v0.4s, v8.4s, v31.4s
    bfi x6, x8, #29, #28
    add x13, x6, x9, asr #28
    str q0, [x21, #64]
    ldp x6, x12, [x1, #-112]
    ldr x5, [x2, #8]
    ldr q17, [x20, #208]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    ldr q24, [x19, #208]
    sub x5, x5, x12
    sub v17.4s, v17.4s, v24.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    srshl v9.4s, v17.4s, v30.4s
    bfi x6, x9, #29, #28
    add x14, x6, x8, asr #28
    ext v25.16b, v1.16b, v9.16b, #12
    ldp x6, x11, [x1, #-96]
    ldr x5, [x2, #16]
    add v1.4s, v17.4s, v25.4s
    sub x5, x5, x6
    mls v1.4s, v9.4s, v31.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q1, [x21, #208]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldr q18, [x20, #352]
    bfi x6, x8, #29, #28
    add x15, x6, x9, asr #28
    ldr q24, [x19, #352]
    ldp x6, x12, [x1, #-80]
    ldr x5, [x2, #24]
    sub v18.4s, v18.4s, v24.4s
    sub x5, x5, x6
    srshl v10.4s, v18.4s, v30.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ext v25.16b, v2.16b, v10.16b, #12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    add v2.4s, v18.4s, v25.4s
    bfi x6, x9, #29, #28
    add x16, x6, x8, asr #28
    mls v2.4s, v10.4s, v31.4s
    add x10, x13, x10, asr #57
    str q2, [x21, #352]
    and x4, x10, #0x1ffffffffffffff
    add x10, x14, x10, asr #57
    ldr q19, [x20, #496]
    orr x4, x4, x10, lsl #57
    str x4, [x0, #0]
    ldr q24, [x19, #496]
    ubfx x4, x10, #7, #50
    add x10, x15, x10, asr #57
    sub v19.4s, v19.4s, v24.4s
    orr x4, x4, x10, lsl #50
    str x4, [x0, #8]
    srshl v11.4s, v19.4s, v30.4s
    ubfx x4, x10, #14, #43
    ext v25.16b, v3.16b, v11.16b, #12
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #43
    add v3.4s, v19.4s, v25.4s
    str x4, [x0, #16]
    ubfx x4, x10, #21, #36
    mls v3.4s, v11.4s, v31.4s
    ldp x6, x11, [x1, #-64]
    ldr x5, [x2, #32]
    str q3, [x21, #496]
    sub x5, x5, x6
    sub v21.4s, v1.4s, v0.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    sub v22.4s, v3.4s, v2.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v23.4s, v2.4s, v0.4s
    bfi x6, x8, #29, #28
    add x13, x6, x9, asr #28
    sub v24.4s, v3.4s, v1.4s
    ldp x6, x12, [x1, #-48]
    ldr x5, [x2, #40]
    sub v25.4s, v22.4s, v21.4s
    sub x5, x5, x6
    str q21, [x21, #1216]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    str q22, [x21, #1360]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q23, [x21, #1504]
    bfi x6, x9, #29, #28
    add x14, x6, x8, asr #28
    str q24, [x21, #1648]
    ldp x6, x11, [x1, #-32]
    str q25, [x21, #1792]
    ldr x5, [x2, #48]
    sub x5, x5, x6
    ldr q16, [x19, #640]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ldr q24, [x20, #640]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v16.4s, v16.4s, v24.4s
    bfi x6, x8, #29, #28
    add x15, x6, x9, asr #28
    srshl v12.4s, v16.4s, v30.4s
    ldp x6, x12, [x1, #-16]
    ext v25.16b, v4.16b, v12.16b, #12
    ldr x5, [x2, #56]
    sub x5, x5, x6
    add v16.4s, v16.4s, v25.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    mls v16.4s, v12.4s, v31.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q16, [x21, #640]
    bfi x6, x9, #29, #28
    trn1 v21.2d, v0.2d, v16.2d
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    trn2 v22.2d, v0.2d, v16.2d
    orr x4, x4, x10, lsl #36
    str x4, [x0, #24]
    addp v0.4s, v0.4s, v16.4s
    ubfx x4, x10, #28, #29
    add x10, x14, x10, asr #57
    sub v4.4s, v22.4s, v21.4s
    orr x4, x4, x10, lsl #29
    str x4, [x0, #32]
    stp q0, q4, [x28, #-896]
    ubfx x4, x10, #35, #22
    ldr q17, [x19, #784]
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #22
    ldr q24, [x20, #784]
    str x4, [x0, #40]
    ubfx x4, x10, #42, #15
    sub v17.4s, v17.4s, v24.4s
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #15
    srshl v13.4s, v17.4s, v30.4s
    str x4, [x0, #48]
    ext v25.16b, v5.16b, v13.16b, #12
    ubfx x4, x10, #49, #8
    ldp x6, x11, [x1, #0]
    add v17.4s, v17.4s, v25.4s
    ldr x5, [x2, #64]
    sub x5, x5, x6
    mls v17.4s, v13.4s, v31.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q17, [x21, #784]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    trn1 v21.2d, v1.2d, v17.2d
    bfi x6, x8, #29, #28
    trn2 v22.2d, v1.2d, v17.2d
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #16]
    addp v1.4s, v1.4s, v17.4s
    ldr x5, [x2, #72]
    sub x5, x5, x6
    sub v5.4s, v22.4s, v21.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    stp q1, q5, [x28, #-608]
    add x9, x5, x6, asr #29
    ldr q18, [x19, #928]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ldr q24, [x20, #928]
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #32]
    sub v18.4s, v18.4s, v24.4s
    ldr x5, [x2, #80]
    sub x5, x5, x6
    srshl v14.4s, v18.4s, v30.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ext v25.16b, v6.16b, v14.16b, #12
    add x8, x5, x6, asr #29
    add v18.4s, v18.4s, v25.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    mls v18.4s, v14.4s, v31.4s
    add x15, x6, x9, asr #28
    ldp x6, x12, [x1, #48]
    str q18, [x21, #928]
    ldr x5, [x2, #88]
    sub x5, x5, x6
    trn1 v21.2d, v2.2d, v18.2d
    add x6, x6, x11, lsl #1
    trn2 v22.2d, v2.2d, v18.2d
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    addp v2.4s, v2.4s, v18.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    sub v6.4s, v22.4s, v21.4s
    add x16, x6, x8, asr #28
    add x10, x13, x10, asr #57
    stp q2, q6, [x28, #-320]
    orr x4, x4, x10, lsl #8
    str x4, [x0, #56]
    ldr q19, [x19, #1072]
    ubfx x4, x10, #56, #1
    ldr q24, [x20, #1072]
    add x10, x14, x10, asr #57
    bfi x4, x10, #1, #57
    sub v19.4s, v19.4s, v24.4s
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #58
    srshl v15.4s, v19.4s, v30.4s
    str x4, [x0, #64]
    ubfx x4, x10, #6, #51
    ext v25.16b, v7.16b, v15.16b, #12
    add x10, x16, x10, asr #57
    add v19.4s, v19.4s, v25.4s
    orr x4, x4, x10, lsl #51
    str x4, [x0, #72]
    mls v19.4s, v15.4s, v31.4s
    ubfx x4, x10, #13, #44
    ldp x6, x11, [x1, #64]
    str q19, [x21, #1072]
    ldr x5, [x2, #96]
    sub x5, x5, x6
    trn1 v21.2d, v3.2d, v19.2d
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    trn2 v22.2d, v3.2d, v19.2d
    add x8, x5, x6, asr #29
    addp v3.4s, v3.4s, v19.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    sub v7.4s, v22.4s, v21.4s
    add x13, x6, x9, asr #28
    ldp x6, x12, [x1, #80]
    stp q3, q7, [x28, #-32]
    ldr x5, [x2, #104]
    sub x5, x5, x6
    sub v21.4s, v17.4s, v16.4s
    add x6, x6, x11, lsl #1
    sub v22.4s, v19.4s, v18.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    sub v23.4s, v18.4s, v16.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    sub v24.4s, v19.4s, v17.4s
    add x14, x6, x8, asr #28
    ldp x6, x11, [x1, #96]
    sub v25.4s, v22.4s, v21.4s
    ldr x5, [x2, #112]
    sub x5, x5, x6
    str q21, [x21, #1936]
    add x6, x6, x12, lsl #1
    str q22, [x21, #2080]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    str q23, [x21, #2224]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    str q24, [x21, #2368]
    add x15, x6, x9, asr #28
    mov x6, xzr
    str q25, [x21, #2512]
    mov x12, xzr
    sub v21.4s, v1.4s, v0.4s
    ldr x5, [x2, #120]
    sub x5, x5, x6
    sub v22.4s, v5.4s, v4.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    stp q21, q22, [x28, #256]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v21.4s, v3.4s, v2.4s
    bfi x6, x9, #29, #28
    add x16, x6, x8, asr #28
    sub v22.4s, v7.4s, v6.4s
    add x10, x13, x10, asr #57
    stp q21, q22, [x28, #544]
    orr x4, x4, x10, lsl #44
    str x4, [x0, #80]
    sub v21.4s, v2.4s, v0.4s
    ubfx x4, x10, #20, #37
    add x10, x14, x10, asr #57
    sub v22.4s, v6.4s, v4.4s
    orr x4, x4, x10, lsl #37
    str x4, [x0, #88]
    stp q21, q22, [x28, #832]
    ubfx x4, x10, #27, #30
    sub v21.4s, v3.4s, v1.4s
    add x10, x15, x10, asr #57
    orr x4, x4, x10, lsl #30
    sub v22.4s, v7.4s, v5.4s
    str x4, [x0, #96]
    ubfx x4, x10, #34, #23
    str q21, [x28, #1120]
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #23
    str q22, [x28, #1136]
    str x4, [x0, #104]
    ubfx x4, x10, #41, #16
    and x0, x4, #3
    sub x28, x28, #128
    ldr x21, [sp, #16]
    ldp x19, x20, [sp], #32
    ret
.p2align 5
.Lpositive_begin:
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
    mov x4, x20
    mov x5, x21
    bl .Lpositive_inner_high
    mov x20, x0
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
    mov x26, x23
    bl .Lwide16384_pinned8192_wk_local_difference_pack
    mov x21, x0
    mov x0, x23
    mov x1, x23
    bl .Lwide16384_pinned8192_wk_compute
    mov x0, x20
    mov x1, x21
    ldp x23, x30, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #48
    ret

.p2align 5
.Lpositive_inner_high:
    stp x19, x20, [sp, #-48]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    add x20, x3, #1152
    mov x13, x4
    mov x14, x5
    mov x19, x3
    adr x29, .Lwide16384_pinned8192_wk_difference_radix
    ldp q30, q31, [x29]
    movi v0.4s, #0
    ldr q16, [x13, #128]
    ldr q24, [x14, #128]
    add v16.4s, v16.4s, v24.4s
    srshl v1.4s, v16.4s, v30.4s
    ldr q16, [x13, #272]
    ldr q24, [x14, #272]
    add v16.4s, v16.4s, v24.4s
    srshl v2.4s, v16.4s, v30.4s
    ldr q16, [x13, #416]
    ldr q24, [x14, #416]
    add v16.4s, v16.4s, v24.4s
    srshl v3.4s, v16.4s, v30.4s
    movi v4.4s, #0
    ldr q16, [x13, #704]
    ldr q24, [x14, #704]
    add v16.4s, v16.4s, v24.4s
    srshl v5.4s, v16.4s, v30.4s
    ldr q16, [x13, #848]
    ldr q24, [x14, #848]
    add v16.4s, v16.4s, v24.4s
    srshl v6.4s, v16.4s, v30.4s
    ldr q16, [x13, #992]
    ldr q24, [x14, #992]
    add v16.4s, v16.4s, v24.4s
    srshl v7.4s, v16.4s, v30.4s
    mov x9, xzr
    mov x10, xzr
    mov x12, xzr
    adr x29, .Lcompact_outer_offsets
.Lpositive_inner_high_tile:
    ldr q16, [x13, #0]
    ldr w1, [x29], #4
    ldr q24, [x14, #0]
    add x2, x19, x1, lsr #16
    add x1, x19, w1, uxth
    add v16.4s, v16.4s, v24.4s
    ldp x6, x11, [x1, #-144]
    ldr x5, [x2, #0]
    srshl v8.4s, v16.4s, v30.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ext v25.16b, v0.16b, v8.16b, #12
    sub x5, x5, x11
    add v16.4s, v16.4s, v25.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    mls v16.4s, v8.4s, v31.4s
    bfi x6, x8, #29, #28
    add x7, x6, x9, asr #28
    str q16, [x3, #0]
    ldp x6, x12, [x1, #-128]
    ldr x5, [x2, #8]
    ldr q17, [x13, #144]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    ldr q24, [x14, #144]
    sub x5, x5, x12
    add v17.4s, v17.4s, v24.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    srshl v9.4s, v17.4s, v30.4s
    bfi x6, x9, #29, #28
    add x16, x6, x8, asr #28
    ext v25.16b, v1.16b, v9.16b, #12
    ldp x6, x11, [x1, #-112]
    ldr x5, [x2, #16]
    add v17.4s, v17.4s, v25.4s
    sub x5, x5, x6
    mls v17.4s, v9.4s, v31.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q17, [x3, #144]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldr q18, [x13, #288]
    bfi x6, x8, #29, #28
    add x17, x6, x9, asr #28
    ldr q24, [x14, #288]
    ldp x6, x12, [x1, #-96]
    ldr x5, [x2, #24]
    add v18.4s, v18.4s, v24.4s
    sub x5, x5, x6
    srshl v10.4s, v18.4s, v30.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ext v25.16b, v2.16b, v10.16b, #12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    add v18.4s, v18.4s, v25.4s
    bfi x6, x9, #29, #28
    add x24, x6, x8, asr #28
    mls v18.4s, v10.4s, v31.4s
    add x10, x7, x10, asr #57
    and x4, x10, #0x1ffffffffffffff
    str q18, [x3, #288]
    add x10, x16, x10, asr #57
    ldr q19, [x13, #432]
    orr x4, x4, x10, lsl #57
    str x4, [x0, #0]
    ldr q24, [x14, #432]
    ubfx x4, x10, #7, #50
    add x10, x17, x10, asr #57
    add v19.4s, v19.4s, v24.4s
    orr x4, x4, x10, lsl #50
    str x4, [x0, #8]
    srshl v11.4s, v19.4s, v30.4s
    ubfx x4, x10, #14, #43
    ext v25.16b, v3.16b, v11.16b, #12
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #43
    add v19.4s, v19.4s, v25.4s
    str x4, [x0, #16]
    ubfx x4, x10, #21, #36
    mls v19.4s, v11.4s, v31.4s
    ldp x6, x11, [x1, #-80]
    ldr x5, [x2, #32]
    str q19, [x3, #432]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ldr q20, [x13, #576]
    sub x5, x5, x11
    ldr q24, [x14, #576]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    add v20.4s, v20.4s, v24.4s
    bfi x6, x8, #29, #28
    add x7, x6, x9, asr #28
    srshl v12.4s, v20.4s, v30.4s
    ldp x6, x12, [x1, #-64]
    ldr x5, [x2, #40]
    ext v25.16b, v4.16b, v12.16b, #12
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    add v20.4s, v20.4s, v25.4s
    sub x5, x5, x12
    mls v20.4s, v12.4s, v31.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q20, [x3, #576]
    bfi x6, x9, #29, #28
    add x16, x6, x8, asr #28
    ldr q21, [x13, #720]
    ldp x6, x11, [x1, #-48]
    ldr x5, [x2, #48]
    ldr q24, [x14, #720]
    sub x5, x5, x6
    add v21.4s, v21.4s, v24.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    srshl v13.4s, v21.4s, v30.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ext v25.16b, v5.16b, v13.16b, #12
    bfi x6, x8, #29, #28
    add x17, x6, x9, asr #28
    add v21.4s, v21.4s, v25.4s
    ldp x6, x12, [x1, #-32]
    ldr x5, [x2, #56]
    mls v21.4s, v13.4s, v31.4s
    sub x5, x5, x6
    str q21, [x3, #720]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ldr q22, [x13, #864]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldr q24, [x14, #864]
    bfi x6, x9, #29, #28
    add x24, x6, x8, asr #28
    add v22.4s, v22.4s, v24.4s
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #36
    srshl v14.4s, v22.4s, v30.4s
    str x4, [x0, #24]
    ext v25.16b, v6.16b, v14.16b, #12
    ubfx x4, x10, #28, #29
    add x10, x16, x10, asr #57
    add v22.4s, v22.4s, v25.4s
    orr x4, x4, x10, lsl #29
    str x4, [x0, #32]
    mls v22.4s, v14.4s, v31.4s
    ubfx x4, x10, #35, #22
    add x10, x17, x10, asr #57
    str q22, [x3, #864]
    orr x4, x4, x10, lsl #22
    ldr q23, [x13, #1008]
    str x4, [x0, #40]
    ubfx x4, x10, #42, #15
    ldr q24, [x14, #1008]
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #15
    add v23.4s, v23.4s, v24.4s
    str x4, [x0, #48]
    ubfx x4, x10, #49, #8
    srshl v15.4s, v23.4s, v30.4s
    ldp x6, x11, [x1, #-16]
    ldr x5, [x2, #64]
    ext v25.16b, v7.16b, v15.16b, #12
    sub x5, x5, x6
    add v23.4s, v23.4s, v25.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    mls v23.4s, v15.4s, v31.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q23, [x3, #1008]
    bfi x6, x8, #29, #28
    add x7, x6, x9, asr #28
    trn1 v24.2d, v16.2d, v20.2d
    ldp x6, x12, [x1, #0]
    trn2 v25.2d, v16.2d, v20.2d
    ldr x5, [x2, #72]
    sub x5, x5, x6
    sub v4.4s, v25.4s, v24.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    addp v0.4s, v16.4s, v20.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    stp q0, q4, [x28, #-1024]
    bfi x6, x9, #29, #28
    add x16, x6, x8, asr #28
    trn1 v24.2d, v17.2d, v21.2d
    ldp x6, x11, [x1, #16]
    trn2 v25.2d, v17.2d, v21.2d
    ldr x5, [x2, #80]
    sub x5, x5, x6
    sub v5.4s, v25.4s, v24.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    addp v1.4s, v17.4s, v21.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    stp q1, q5, [x28, #-736]
    bfi x6, x8, #29, #28
    add x17, x6, x9, asr #28
    trn1 v24.2d, v18.2d, v22.2d
    ldp x6, x12, [x1, #32]
    trn2 v25.2d, v18.2d, v22.2d
    ldr x5, [x2, #88]
    sub x5, x5, x6
    sub v6.4s, v25.4s, v24.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    addp v2.4s, v18.4s, v22.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    stp q2, q6, [x28, #-448]
    bfi x6, x9, #29, #28
    trn1 v24.2d, v19.2d, v23.2d
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    trn2 v25.2d, v19.2d, v23.2d
    orr x4, x4, x10, lsl #8
    str x4, [x0, #56]
    sub v7.4s, v25.4s, v24.4s
    ubfx x4, x10, #56, #1
    add x10, x16, x10, asr #57
    addp v3.4s, v19.4s, v23.4s
    bfi x4, x10, #1, #57
    add x10, x17, x10, asr #57
    stp q3, q7, [x28, #-160]
    orr x4, x4, x10, lsl #58
    sub v24.4s, v1.4s, v0.4s
    str x4, [x0, #64]
    ubfx x4, x10, #6, #51
    sub v25.4s, v5.4s, v4.4s
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #51
    stp q24, q25, [x28, #128]
    str x4, [x0, #72]
    ubfx x4, x10, #13, #44
    sub v24.4s, v3.4s, v2.4s
    ldp x6, x11, [x1, #48]
    ldr x5, [x2, #96]
    sub v25.4s, v7.4s, v6.4s
    sub x5, x5, x6
    stp q24, q25, [x28, #416]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    sub v24.4s, v2.4s, v0.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v25.4s, v6.4s, v4.4s
    bfi x6, x8, #29, #28
    add x7, x6, x9, asr #28
    stp q24, q25, [x28, #704]
    ldp x6, x12, [x1, #64]
    sub v24.4s, v3.4s, v1.4s
    ldr x5, [x2, #104]
    sub x5, x5, x6
    sub v25.4s, v7.4s, v5.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    stp q24, q25, [x28, #992]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v0.4s, v17.4s, v16.4s
    bfi x6, x9, #29, #28
    add x16, x6, x8, asr #28
    str q0, [x20, #0]
    ldp x6, x11, [x1, #80]
    sub v1.4s, v19.4s, v18.4s
    ldr x5, [x2, #112]
    sub x5, x5, x6
    str q1, [x20, #144]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    sub v2.4s, v18.4s, v16.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q2, [x20, #288]
    bfi x6, x8, #29, #28
    add x17, x6, x9, asr #28
    sub v3.4s, v19.4s, v17.4s
    ldp x6, x12, [x1, #96]
    str q3, [x20, #432]
    ldr x5, [x2, #120]
    sub x5, x5, x6
    sub v24.4s, v1.4s, v0.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    str q24, [x20, #576]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v0.4s, v21.4s, v20.4s
    bfi x6, x9, #29, #28
    str q0, [x20, #720]
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    sub v1.4s, v23.4s, v22.4s
    orr x4, x4, x10, lsl #44
    str x4, [x0, #80]
    str q1, [x20, #864]
    ubfx x4, x10, #20, #37
    add x10, x16, x10, asr #57
    sub v2.4s, v22.4s, v20.4s
    orr x4, x4, x10, lsl #37
    str x4, [x0, #88]
    str q2, [x20, #1008]
    ubfx x4, x10, #27, #30
    sub v3.4s, v23.4s, v21.4s
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #30
    str q3, [x20, #1152]
    str x4, [x0, #96]
    ubfx x4, x10, #34, #23
    sub v24.4s, v1.4s, v0.4s
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #23
    str q24, [x20, #1296]
    str x4, [x0, #104]
    ubfx x4, x10, #41, #16
    ldr q16, [x13, #16]
    ldp x6, x11, [x1, #112]
    ldr q24, [x14, #16]
    ldr x5, [x2, #128]
    sub x5, x5, x6
    add v16.4s, v16.4s, v24.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    srshl v0.4s, v16.4s, v30.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ext v25.16b, v8.16b, v0.16b, #12
    bfi x6, x8, #29, #28
    add v16.4s, v16.4s, v25.4s
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #128]
    mls v16.4s, v0.4s, v31.4s
    ldr x5, [x2, #136]
    sub x5, x5, x6
    str q16, [x3, #16]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ldr q17, [x13, #160]
    add x9, x5, x6, asr #29
    ldr q24, [x14, #160]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add v17.4s, v17.4s, v24.4s
    add x16, x6, x8, asr #28
    ldr w1, [x29], #4
    srshl v1.4s, v17.4s, v30.4s
    add x2, x19, x1, lsr #16
    add x1, x19, w1, uxth
    ext v25.16b, v9.16b, v1.16b, #12
    ldp x6, x11, [x1, #-352]
    ldr x5, [x2, #0]
    add v17.4s, v17.4s, v25.4s
    sub x5, x5, x6
    mls v17.4s, v1.4s, v31.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q17, [x3, #160]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldr q18, [x13, #304]
    bfi x6, x8, #29, #28
    add x17, x6, x9, asr #28
    ldr q24, [x14, #304]
    ldp x6, x12, [x1, #-336]
    add v18.4s, v18.4s, v24.4s
    ldr x5, [x2, #8]
    sub x5, x5, x6
    srshl v2.4s, v18.4s, v30.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ext v25.16b, v10.16b, v2.16b, #12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    add v18.4s, v18.4s, v25.4s
    bfi x6, x9, #29, #28
    mls v18.4s, v2.4s, v31.4s
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    str q18, [x3, #304]
    orr x4, x4, x10, lsl #16
    str x4, [x0, #112]
    ldr q19, [x13, #448]
    ubfx x4, x10, #48, #9
    add x10, x16, x10, asr #57
    ldr q24, [x14, #448]
    orr x4, x4, x10, lsl #9
    str x4, [x0, #120]
    add v19.4s, v19.4s, v24.4s
    ubfx x4, x10, #55, #2
    srshl v3.4s, v19.4s, v30.4s
    add x10, x17, x10, asr #57
    bfi x4, x10, #2, #57
    ext v25.16b, v11.16b, v3.16b, #12
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #59
    add v19.4s, v19.4s, v25.4s
    str x4, [x0, #128]
    ubfx x4, x10, #5, #52
    mls v19.4s, v3.4s, v31.4s
    ldp x6, x11, [x1, #-320]
    str q19, [x3, #448]
    ldr x5, [x2, #16]
    sub x5, x5, x6
    ldr q20, [x13, #592]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ldr q24, [x14, #592]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    add v20.4s, v20.4s, v24.4s
    bfi x6, x8, #29, #28
    srshl v4.4s, v20.4s, v30.4s
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #-304]
    ext v25.16b, v12.16b, v4.16b, #12
    ldr x5, [x2, #24]
    sub x5, x5, x6
    add v20.4s, v20.4s, v25.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    mls v20.4s, v4.4s, v31.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q20, [x3, #592]
    bfi x6, x9, #29, #28
    ldr q21, [x13, #736]
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #-288]
    ldr q24, [x14, #736]
    ldr x5, [x2, #32]
    sub x5, x5, x6
    add v21.4s, v21.4s, v24.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    srshl v5.4s, v21.4s, v30.4s
    add x8, x5, x6, asr #29
    ext v25.16b, v13.16b, v5.16b, #12
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add v21.4s, v21.4s, v25.4s
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #-272]
    mls v21.4s, v5.4s, v31.4s
    ldr x5, [x2, #40]
    sub x5, x5, x6
    str q21, [x3, #736]
    add x6, x6, x11, lsl #1
    ldr q22, [x13, #880]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ldr q24, [x14, #880]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add v22.4s, v22.4s, v24.4s
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    srshl v6.4s, v22.4s, v30.4s
    orr x4, x4, x10, lsl #52
    str x4, [x0, #136]
    ext v25.16b, v14.16b, v6.16b, #12
    ubfx x4, x10, #12, #45
    add v22.4s, v22.4s, v25.4s
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #45
    mls v22.4s, v6.4s, v31.4s
    str x4, [x0, #144]
    ubfx x4, x10, #19, #38
    str q22, [x3, #880]
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #38
    ldr q23, [x13, #1024]
    str x4, [x0, #152]
    ldr q24, [x14, #1024]
    ubfx x4, x10, #26, #31
    add x10, x24, x10, asr #57
    add v23.4s, v23.4s, v24.4s
    orr x4, x4, x10, lsl #31
    str x4, [x0, #160]
    srshl v7.4s, v23.4s, v30.4s
    ubfx x4, x10, #33, #24
    ldp x6, x11, [x1, #-256]
    ext v25.16b, v15.16b, v7.16b, #12
    ldr x5, [x2, #48]
    add v23.4s, v23.4s, v25.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    mls v23.4s, v7.4s, v31.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    str q23, [x3, #1024]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    trn1 v24.2d, v16.2d, v20.2d
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #-240]
    trn2 v25.2d, v16.2d, v20.2d
    ldr x5, [x2, #56]
    sub v12.4s, v25.4s, v24.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    addp v8.4s, v16.4s, v20.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    stp q8, q12, [x28, #-992]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    trn1 v24.2d, v17.2d, v21.2d
    add x16, x6, x8, asr #28
    trn2 v25.2d, v17.2d, v21.2d
    ldp x6, x11, [x1, #-224]
    ldr x5, [x2, #64]
    sub v13.4s, v25.4s, v24.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    addp v9.4s, v17.4s, v21.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    stp q9, q13, [x28, #-704]
    and x6, x6, #0x1fffffff
    trn1 v24.2d, v18.2d, v22.2d
    bfi x6, x8, #29, #28
    add x17, x6, x9, asr #28
    trn2 v25.2d, v18.2d, v22.2d
    ldp x6, x12, [x1, #-208]
    ldr x5, [x2, #72]
    sub v14.4s, v25.4s, v24.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    addp v10.4s, v18.4s, v22.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    stp q10, q14, [x28, #-416]
    and x6, x6, #0x1fffffff
    trn1 v24.2d, v19.2d, v23.2d
    bfi x6, x9, #29, #28
    add x24, x6, x8, asr #28
    trn2 v25.2d, v19.2d, v23.2d
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #24
    sub v15.4s, v25.4s, v24.4s
    str x4, [x0, #168]
    ubfx x4, x10, #40, #17
    addp v11.4s, v19.4s, v23.4s
    add x10, x16, x10, asr #57
    stp q11, q15, [x28, #-128]
    orr x4, x4, x10, lsl #17
    str x4, [x0, #176]
    sub v24.4s, v9.4s, v8.4s
    ubfx x4, x10, #47, #10
    add x10, x17, x10, asr #57
    sub v25.4s, v13.4s, v12.4s
    orr x4, x4, x10, lsl #10
    str x4, [x0, #184]
    stp q24, q25, [x28, #160]
    ubfx x4, x10, #54, #3
    sub v24.4s, v11.4s, v10.4s
    add x10, x24, x10, asr #57
    bfi x4, x10, #3, #57
    sub v25.4s, v15.4s, v14.4s
    ldp x6, x11, [x1, #-192]
    ldr x5, [x2, #80]
    stp q24, q25, [x28, #448]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub v24.4s, v10.4s, v8.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    sub v25.4s, v14.4s, v12.4s
    and x6, x6, #0x1fffffff
    stp q24, q25, [x28, #736]
    bfi x6, x8, #29, #28
    add x7, x6, x9, asr #28
    sub v24.4s, v11.4s, v9.4s
    ldp x6, x12, [x1, #-176]
    ldr x5, [x2, #88]
    sub v25.4s, v15.4s, v13.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    str q24, [x28, #1024]
    sub x5, x5, x12
    str q25, [x28, #1040]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v8.4s, v17.4s, v16.4s
    bfi x6, x9, #29, #28
    add x16, x6, x8, asr #28
    str q8, [x20, #16]
    ldp x6, x11, [x1, #-160]
    ldr x5, [x2, #96]
    sub v9.4s, v19.4s, v18.4s
    sub x5, x5, x6
    str q9, [x20, #160]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    sub v10.4s, v18.4s, v16.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q10, [x20, #304]
    bfi x6, x8, #29, #28
    add x17, x6, x9, asr #28
    sub v11.4s, v19.4s, v17.4s
    ldp x6, x12, [x1, #-144]
    ldr x5, [x2, #104]
    str q11, [x20, #448]
    sub x5, x5, x6
    sub v24.4s, v9.4s, v8.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    str q24, [x20, #592]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v8.4s, v21.4s, v20.4s
    bfi x6, x9, #29, #28
    add x24, x6, x8, asr #28
    str q8, [x20, #736]
    add x10, x7, x10, asr #57
    sub v9.4s, v23.4s, v22.4s
    orr x4, x4, x10, lsl #60
    str x4, [x0, #192]
    str q9, [x20, #880]
    ubfx x4, x10, #4, #53
    add x10, x16, x10, asr #57
    sub v10.4s, v22.4s, v20.4s
    orr x4, x4, x10, lsl #53
    str x4, [x0, #200]
    str q10, [x20, #1024]
    ubfx x4, x10, #11, #46
    sub v11.4s, v23.4s, v21.4s
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #46
    str q11, [x20, #1168]
    str x4, [x0, #208]
    ubfx x4, x10, #18, #39
    sub v24.4s, v9.4s, v8.4s
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #39
    str q24, [x20, #1312]
    str x4, [x0, #216]
    ubfx x4, x10, #25, #32
    ldr q16, [x13, #32]
    ldp x6, x11, [x1, #-128]
    ldr q24, [x14, #32]
    ldr x5, [x2, #112]
    sub x5, x5, x6
    add v16.4s, v16.4s, v24.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    srshl v8.4s, v16.4s, v30.4s
    add x8, x5, x6, asr #29
    ext v25.16b, v0.16b, v8.16b, #12
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add v16.4s, v16.4s, v25.4s
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #-112]
    mls v16.4s, v8.4s, v31.4s
    ldr x5, [x2, #120]
    sub x5, x5, x6
    str q16, [x3, #32]
    add x6, x6, x11, lsl #1
    ldr q17, [x13, #176]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ldr q24, [x14, #176]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add v17.4s, v17.4s, v24.4s
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #-96]
    srshl v9.4s, v17.4s, v30.4s
    ldr x5, [x2, #128]
    ext v25.16b, v1.16b, v9.16b, #12
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    add v17.4s, v17.4s, v25.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    mls v17.4s, v9.4s, v31.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    str q17, [x3, #176]
    add x17, x6, x9, asr #28
    ldr q18, [x13, #320]
    ldp x6, x12, [x1, #-80]
    ldr x5, [x2, #136]
    ldr q24, [x14, #320]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    add v18.4s, v18.4s, v24.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    srshl v10.4s, v18.4s, v30.4s
    and x6, x6, #0x1fffffff
    ext v25.16b, v2.16b, v10.16b, #12
    bfi x6, x9, #29, #28
    add x24, x6, x8, asr #28
    add v18.4s, v18.4s, v25.4s
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #32
    mls v18.4s, v10.4s, v31.4s
    str x4, [x0, #224]
    ubfx x4, x10, #32, #25
    str q18, [x3, #320]
    add x10, x16, x10, asr #57
    ldr q19, [x13, #464]
    orr x4, x4, x10, lsl #25
    str x4, [x0, #232]
    ldr q24, [x14, #464]
    ubfx x4, x10, #39, #18
    add x10, x17, x10, asr #57
    add v19.4s, v19.4s, v24.4s
    orr x4, x4, x10, lsl #18
    str x4, [x0, #240]
    srshl v11.4s, v19.4s, v30.4s
    ubfx x4, x10, #46, #11
    ext v25.16b, v3.16b, v11.16b, #12
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #11
    add v19.4s, v19.4s, v25.4s
    str x4, [x0, #248]
    ubfx x4, x10, #53, #4
    mls v19.4s, v11.4s, v31.4s
    ldp x6, x11, [x1, #-64]
    ldr x5, [x2, #144]
    str q19, [x3, #464]
    sub x5, x5, x6
    ldr q20, [x13, #608]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ldr q24, [x14, #608]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    add v20.4s, v20.4s, v24.4s
    bfi x6, x8, #29, #28
    add x7, x6, x9, asr #28
    srshl v12.4s, v20.4s, v30.4s
    ldp x6, x12, [x1, #-48]
    ext v25.16b, v4.16b, v12.16b, #12
    ldr x5, [x2, #152]
    sub x5, x5, x6
    add v20.4s, v20.4s, v25.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    mls v20.4s, v12.4s, v31.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q20, [x3, #608]
    bfi x6, x9, #29, #28
    ldr q21, [x13, #752]
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #-32]
    ldr q24, [x14, #752]
    ldr x5, [x2, #160]
    sub x5, x5, x6
    add v21.4s, v21.4s, v24.4s
    add x6, x6, x12, lsl #1
    srshl v13.4s, v21.4s, v30.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ext v25.16b, v5.16b, v13.16b, #12
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add v21.4s, v21.4s, v25.4s
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #-16]
    mls v21.4s, v13.4s, v31.4s
    ldr x5, [x2, #168]
    str q21, [x3, #752]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    ldr q22, [x13, #896]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ldr q24, [x14, #896]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add v22.4s, v22.4s, v24.4s
    add x24, x6, x8, asr #28
    srshl v14.4s, v22.4s, v30.4s
    add x10, x7, x10, asr #57
    bfi x4, x10, #4, #57
    ext v25.16b, v6.16b, v14.16b, #12
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #61
    add v22.4s, v22.4s, v25.4s
    str x4, [x0, #256]
    ubfx x4, x10, #3, #54
    mls v22.4s, v14.4s, v31.4s
    add x10, x17, x10, asr #57
    str q22, [x3, #896]
    orr x4, x4, x10, lsl #54
    str x4, [x0, #264]
    ldr q23, [x13, #1040]
    ubfx x4, x10, #10, #47
    add x10, x24, x10, asr #57
    ldr q24, [x14, #1040]
    orr x4, x4, x10, lsl #47
    str x4, [x0, #272]
    add v23.4s, v23.4s, v24.4s
    ubfx x4, x10, #17, #40
    srshl v15.4s, v23.4s, v30.4s
    ldp x6, x11, [x1, #0]
    ldr x5, [x2, #176]
    ext v25.16b, v7.16b, v15.16b, #12
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    add v23.4s, v23.4s, v25.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    mls v23.4s, v15.4s, v31.4s
    and x6, x6, #0x1fffffff
    str q23, [x3, #1040]
    bfi x6, x8, #29, #28
    add x7, x6, x9, asr #28
    trn1 v24.2d, v16.2d, v20.2d
    ldp x6, x12, [x1, #16]
    ldr x5, [x2, #184]
    trn2 v25.2d, v16.2d, v20.2d
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub v4.4s, v25.4s, v24.4s
    sub x5, x5, x12
    addp v0.4s, v16.4s, v20.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    stp q0, q4, [x28, #-960]
    bfi x6, x9, #29, #28
    add x16, x6, x8, asr #28
    trn1 v24.2d, v17.2d, v21.2d
    ldp x6, x11, [x1, #32]
    ldr x5, [x2, #192]
    trn2 v25.2d, v17.2d, v21.2d
    sub x5, x5, x6
    sub v5.4s, v25.4s, v24.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    addp v1.4s, v17.4s, v21.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    stp q1, q5, [x28, #-672]
    bfi x6, x8, #29, #28
    add x17, x6, x9, asr #28
    trn1 v24.2d, v18.2d, v22.2d
    ldp x6, x12, [x1, #48]
    trn2 v25.2d, v18.2d, v22.2d
    ldr x5, [x2, #200]
    sub x5, x5, x6
    sub v6.4s, v25.4s, v24.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    addp v2.4s, v18.4s, v22.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    stp q2, q6, [x28, #-384]
    bfi x6, x9, #29, #28
    trn1 v24.2d, v19.2d, v23.2d
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    trn2 v25.2d, v19.2d, v23.2d
    orr x4, x4, x10, lsl #40
    str x4, [x0, #280]
    sub v7.4s, v25.4s, v24.4s
    ubfx x4, x10, #24, #33
    addp v3.4s, v19.4s, v23.4s
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #33
    stp q3, q7, [x28, #-96]
    str x4, [x0, #288]
    ubfx x4, x10, #31, #26
    sub v24.4s, v1.4s, v0.4s
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #26
    sub v25.4s, v5.4s, v4.4s
    str x4, [x0, #296]
    stp q24, q25, [x28, #192]
    ubfx x4, x10, #38, #19
    add x10, x24, x10, asr #57
    sub v24.4s, v3.4s, v2.4s
    orr x4, x4, x10, lsl #19
    str x4, [x0, #304]
    sub v25.4s, v7.4s, v6.4s
    ubfx x4, x10, #45, #12
    ldp x6, x11, [x1, #64]
    stp q24, q25, [x28, #480]
    ldr x5, [x2, #208]
    sub v24.4s, v2.4s, v0.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub v25.4s, v6.4s, v4.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    stp q24, q25, [x28, #768]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    sub v24.4s, v3.4s, v1.4s
    add x7, x6, x9, asr #28
    sub v25.4s, v7.4s, v5.4s
    ldp x6, x12, [x1, #80]
    ldr x5, [x2, #216]
    str q24, [x28, #1056]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    str q25, [x28, #1072]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    sub v0.4s, v17.4s, v16.4s
    and x6, x6, #0x1fffffff
    str q0, [x20, #32]
    bfi x6, x9, #29, #28
    add x16, x6, x8, asr #28
    sub v1.4s, v19.4s, v18.4s
    ldp x6, x11, [x1, #96]
    ldr x5, [x2, #224]
    str q1, [x20, #176]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub v2.4s, v18.4s, v16.4s
    sub x5, x5, x11
    str q2, [x20, #320]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v3.4s, v19.4s, v17.4s
    bfi x6, x8, #29, #28
    add x17, x6, x9, asr #28
    str q3, [x20, #464]
    ldp x6, x12, [x1, #112]
    ldr x5, [x2, #232]
    sub v24.4s, v1.4s, v0.4s
    sub x5, x5, x6
    str q24, [x20, #608]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v0.4s, v21.4s, v20.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q0, [x20, #752]
    bfi x6, x9, #29, #28
    add x24, x6, x8, asr #28
    sub v1.4s, v23.4s, v22.4s
    add x10, x7, x10, asr #57
    str q1, [x20, #896]
    orr x4, x4, x10, lsl #12
    str x4, [x0, #312]
    sub v2.4s, v22.4s, v20.4s
    ubfx x4, x10, #52, #5
    add x10, x16, x10, asr #57
    str q2, [x20, #1040]
    bfi x4, x10, #5, #57
    add x10, x17, x10, asr #57
    sub v3.4s, v23.4s, v21.4s
    orr x4, x4, x10, lsl #62
    str q3, [x20, #1184]
    str x4, [x0, #320]
    ubfx x4, x10, #2, #55
    sub v24.4s, v1.4s, v0.4s
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #55
    str q24, [x20, #1328]
    str x4, [x0, #328]
    ubfx x4, x10, #9, #48
    ldr q16, [x13, #48]
    ldp x6, x11, [x1, #128]
    ldr q24, [x14, #48]
    ldr x5, [x2, #240]
    sub x5, x5, x6
    add v16.4s, v16.4s, v24.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    srshl v0.4s, v16.4s, v30.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ext v25.16b, v8.16b, v0.16b, #12
    bfi x6, x8, #29, #28
    add v16.4s, v16.4s, v25.4s
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #144]
    mls v16.4s, v0.4s, v31.4s
    ldr x5, [x2, #248]
    sub x5, x5, x6
    str q16, [x3, #48]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ldr q17, [x13, #192]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldr q24, [x14, #192]
    bfi x6, x9, #29, #28
    add v17.4s, v17.4s, v24.4s
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #160]
    srshl v1.4s, v17.4s, v30.4s
    ldr x5, [x2, #256]
    sub x5, x5, x6
    ext v25.16b, v9.16b, v1.16b, #12
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add v17.4s, v17.4s, v25.4s
    add x8, x5, x6, asr #29
    mls v17.4s, v1.4s, v31.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    str q17, [x3, #192]
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #176]
    ldr q18, [x13, #336]
    ldr x5, [x2, #264]
    sub x5, x5, x6
    ldr q24, [x14, #336]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add v18.4s, v18.4s, v24.4s
    add x9, x5, x6, asr #29
    srshl v2.4s, v18.4s, v30.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ext v25.16b, v10.16b, v2.16b, #12
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    add v18.4s, v18.4s, v25.4s
    orr x4, x4, x10, lsl #48
    str x4, [x0, #336]
    mls v18.4s, v2.4s, v31.4s
    ubfx x4, x10, #16, #41
    str q18, [x3, #336]
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #41
    ldr q19, [x13, #480]
    str x4, [x0, #344]
    ubfx x4, x10, #23, #34
    ldr q24, [x14, #480]
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #34
    add v19.4s, v19.4s, v24.4s
    str x4, [x0, #352]
    ubfx x4, x10, #30, #27
    srshl v3.4s, v19.4s, v30.4s
    add x10, x24, x10, asr #57
    ext v25.16b, v11.16b, v3.16b, #12
    orr x4, x4, x10, lsl #27
    str x4, [x0, #360]
    add v19.4s, v19.4s, v25.4s
    ubfx x4, x10, #37, #20
    ldp x6, x11, [x1, #192]
    mls v19.4s, v3.4s, v31.4s
    ldr x5, [x2, #272]
    sub x5, x5, x6
    str q19, [x3, #480]
    add x6, x6, x12, lsl #1
    ldr q20, [x13, #624]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ldr q24, [x14, #624]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add v20.4s, v20.4s, v24.4s
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #208]
    srshl v4.4s, v20.4s, v30.4s
    ldr x5, [x2, #280]
    sub x5, x5, x6
    ext v25.16b, v12.16b, v4.16b, #12
    add x6, x6, x11, lsl #1
    add v20.4s, v20.4s, v25.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    mls v20.4s, v4.4s, v31.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    str q20, [x3, #624]
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #224]
    ldr q21, [x13, #768]
    ldr x5, [x2, #288]
    ldr q24, [x14, #768]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    add v21.4s, v21.4s, v24.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    srshl v5.4s, v21.4s, v30.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ext v25.16b, v13.16b, v5.16b, #12
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #240]
    add v21.4s, v21.4s, v25.4s
    ldr x5, [x2, #296]
    mls v21.4s, v5.4s, v31.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    str q21, [x3, #768]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ldr q22, [x13, #912]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ldr q24, [x14, #912]
    add x24, x6, x8, asr #28
    add v22.4s, v22.4s, v24.4s
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #20
    srshl v6.4s, v22.4s, v30.4s
    str x4, [x0, #368]
    ubfx x4, x10, #44, #13
    ext v25.16b, v14.16b, v6.16b, #12
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #13
    add v22.4s, v22.4s, v25.4s
    str x4, [x0, #376]
    ubfx x4, x10, #51, #6
    mls v22.4s, v6.4s, v31.4s
    add x10, x17, x10, asr #57
    str q22, [x3, #912]
    bfi x4, x10, #6, #57
    add x10, x24, x10, asr #57
    ldr q23, [x13, #1056]
    orr x4, x4, x10, lsl #63
    str x4, [x0, #384]
    ldr q24, [x14, #1056]
    ubfx x4, x10, #1, #56
    ldp x6, x11, [x1, #256]
    add v23.4s, v23.4s, v24.4s
    ldr x5, [x2, #304]
    srshl v7.4s, v23.4s, v30.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ext v25.16b, v15.16b, v7.16b, #12
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    add v23.4s, v23.4s, v25.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    mls v23.4s, v7.4s, v31.4s
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #272]
    str q23, [x3, #1056]
    ldr x5, [x2, #312]
    trn1 v24.2d, v16.2d, v20.2d
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    trn2 v25.2d, v16.2d, v20.2d
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    sub v12.4s, v25.4s, v24.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    addp v8.4s, v16.4s, v20.4s
    add x16, x6, x8, asr #28
    stp q8, q12, [x28, #-928]
    ldp x6, x11, [x1, #288]
    ldr x5, [x2, #320]
    trn1 v24.2d, v17.2d, v21.2d
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    trn2 v25.2d, v17.2d, v21.2d
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    sub v13.4s, v25.4s, v24.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    addp v9.4s, v17.4s, v21.4s
    add x17, x6, x9, asr #28
    stp q9, q13, [x28, #-640]
    ldp x6, x12, [x1, #304]
    ldr x5, [x2, #328]
    trn1 v24.2d, v18.2d, v22.2d
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    trn2 v25.2d, v18.2d, v22.2d
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    sub v14.4s, v25.4s, v24.4s
    and x6, x6, #0x1fffffff
    addp v10.4s, v18.4s, v22.4s
    bfi x6, x9, #29, #28
    add x24, x6, x8, asr #28
    stp q10, q14, [x28, #-352]
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #56
    trn1 v24.2d, v19.2d, v23.2d
    str x4, [x0, #392]
    ubfx x4, x10, #8, #49
    trn2 v25.2d, v19.2d, v23.2d
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #49
    sub v15.4s, v25.4s, v24.4s
    str x4, [x0, #400]
    addp v11.4s, v19.4s, v23.4s
    ubfx x4, x10, #15, #42
    add x10, x17, x10, asr #57
    stp q11, q15, [x28, #-64]
    orr x4, x4, x10, lsl #42
    str x4, [x0, #408]
    sub v24.4s, v9.4s, v8.4s
    ubfx x4, x10, #22, #35
    add x10, x24, x10, asr #57
    sub v25.4s, v13.4s, v12.4s
    orr x4, x4, x10, lsl #35
    stp q24, q25, [x28, #224]
    str x4, [x0, #416]
    ubfx x4, x10, #29, #28
    sub v24.4s, v11.4s, v10.4s
    ldp x6, x11, [x1, #320]
    ldr x5, [x2, #336]
    sub v25.4s, v15.4s, v14.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    stp q24, q25, [x28, #512]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    sub v24.4s, v10.4s, v8.4s
    and x6, x6, #0x1fffffff
    sub v25.4s, v14.4s, v12.4s
    bfi x6, x8, #29, #28
    add x7, x6, x9, asr #28
    stp q24, q25, [x28, #800]
    ldp x6, x12, [x1, #336]
    ldr x5, [x2, #344]
    sub v24.4s, v11.4s, v9.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    sub v25.4s, v15.4s, v13.4s
    sub x5, x5, x12
    str q24, [x28, #1088]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q25, [x28, #1104]
    bfi x6, x9, #29, #28
    add x16, x6, x8, asr #28
    sub v8.4s, v17.4s, v16.4s
    ldr w1, [x29], #4
    add x2, x19, x1, lsr #16
    str q8, [x20, #48]
    add x1, x19, w1, uxth
    ldp x6, x11, [x1, #-16]
    sub v9.4s, v19.4s, v18.4s
    ldr x5, [x2, #0]
    str q9, [x20, #192]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub v10.4s, v18.4s, v16.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    str q10, [x20, #336]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    sub v11.4s, v19.4s, v17.4s
    add x17, x6, x9, asr #28
    str q11, [x20, #480]
    ldp x6, x12, [x1, #0]
    ldr x5, [x2, #8]
    sub v24.4s, v9.4s, v8.4s
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    str q24, [x20, #624]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    sub v8.4s, v21.4s, v20.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    str q8, [x20, #768]
    add x24, x6, x8, asr #28
    sub v9.4s, v23.4s, v22.4s
    add x10, x7, x10, asr #57
    orr x4, x4, x10, lsl #28
    str q9, [x20, #912]
    str x4, [x0, #424]
    ubfx x4, x10, #36, #21
    sub v10.4s, v22.4s, v20.4s
    add x10, x16, x10, asr #57
    orr x4, x4, x10, lsl #21
    str q10, [x20, #1056]
    str x4, [x0, #432]
    sub v11.4s, v23.4s, v21.4s
    ubfx x4, x10, #43, #14
    add x10, x17, x10, asr #57
    str q11, [x20, #1200]
    orr x4, x4, x10, lsl #14
    str x4, [x0, #440]
    sub v24.4s, v9.4s, v8.4s
    ubfx x4, x10, #50, #7
    add x10, x24, x10, asr #57
    str q24, [x20, #1344]
    orr x4, x4, x10, lsl #7
    str x4, [x0, #448]
    add x0, x0, #456
    adr x5, .Lcompact_outer_offsets+12
    sub x5, x29, x5
    cbnz x5, .Lpositive_inner_high_tail
    add x3, x3, #64
    add x20, x20, #64
    add x13, x13, #64
    add x14, x14, #64
    add x28, x28, #128
    b .Lpositive_inner_high_tile
.Lpositive_inner_high_tail:
    ldr q16, [x13, #64]
    ldr w1, [x29], #4
    ldr q24, [x14, #64]
    add x2, x19, x1, lsr #16
    add x1, x19, w1, uxth
    add v16.4s, v16.4s, v24.4s
    ldp x6, x11, [x1, #-128]
    ldr x5, [x2, #0]
    srshl v8.4s, v16.4s, v30.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ext v25.16b, v0.16b, v8.16b, #12
    sub x5, x5, x11
    add v16.4s, v16.4s, v25.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    mls v16.4s, v8.4s, v31.4s
    bfi x6, x8, #29, #28
    add x7, x6, x9, asr #28
    str q16, [x3, #64]
    ldp x6, x12, [x1, #-112]
    ldr x5, [x2, #8]
    ldr q17, [x13, #208]
    sub x5, x5, x6
    add x6, x6, x11, lsl #1
    ldr q24, [x14, #208]
    sub x5, x5, x12
    add v17.4s, v17.4s, v24.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    srshl v9.4s, v17.4s, v30.4s
    bfi x6, x9, #29, #28
    add x16, x6, x8, asr #28
    ext v25.16b, v1.16b, v9.16b, #12
    ldp x6, x11, [x1, #-96]
    ldr x5, [x2, #16]
    add v17.4s, v17.4s, v25.4s
    sub x5, x5, x6
    mls v17.4s, v9.4s, v31.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q17, [x3, #208]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldr q18, [x13, #352]
    bfi x6, x8, #29, #28
    add x17, x6, x9, asr #28
    ldr q24, [x14, #352]
    ldp x6, x12, [x1, #-80]
    ldr x5, [x2, #24]
    add v18.4s, v18.4s, v24.4s
    sub x5, x5, x6
    srshl v10.4s, v18.4s, v30.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ext v25.16b, v2.16b, v10.16b, #12
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    add v18.4s, v18.4s, v25.4s
    bfi x6, x9, #29, #28
    add x24, x6, x8, asr #28
    mls v18.4s, v10.4s, v31.4s
    add x10, x7, x10, asr #57
    str q18, [x3, #352]
    and x4, x10, #0x1ffffffffffffff
    add x10, x16, x10, asr #57
    ldr q19, [x13, #496]
    orr x4, x4, x10, lsl #57
    str x4, [x0, #0]
    ldr q24, [x14, #496]
    ubfx x4, x10, #7, #50
    add x10, x17, x10, asr #57
    add v19.4s, v19.4s, v24.4s
    orr x4, x4, x10, lsl #50
    str x4, [x0, #8]
    srshl v11.4s, v19.4s, v30.4s
    ubfx x4, x10, #14, #43
    ext v25.16b, v3.16b, v11.16b, #12
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #43
    add v19.4s, v19.4s, v25.4s
    str x4, [x0, #16]
    ubfx x4, x10, #21, #36
    mls v19.4s, v11.4s, v31.4s
    ldp x6, x11, [x1, #-64]
    ldr x5, [x2, #32]
    str q19, [x3, #496]
    sub x5, x5, x6
    ldr q20, [x13, #640]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ldr q24, [x14, #640]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    add v20.4s, v20.4s, v24.4s
    bfi x6, x8, #29, #28
    add x7, x6, x9, asr #28
    srshl v12.4s, v20.4s, v30.4s
    ldp x6, x12, [x1, #-48]
    ldr x5, [x2, #40]
    ext v25.16b, v4.16b, v12.16b, #12
    sub x5, x5, x6
    add v20.4s, v20.4s, v25.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    mls v20.4s, v12.4s, v31.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q20, [x3, #640]
    bfi x6, x9, #29, #28
    add x16, x6, x8, asr #28
    ldr q21, [x13, #784]
    ldp x6, x11, [x1, #-32]
    ldr q24, [x14, #784]
    ldr x5, [x2, #48]
    sub x5, x5, x6
    add v21.4s, v21.4s, v24.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    srshl v13.4s, v21.4s, v30.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ext v25.16b, v5.16b, v13.16b, #12
    bfi x6, x8, #29, #28
    add x17, x6, x9, asr #28
    add v21.4s, v21.4s, v25.4s
    ldp x6, x12, [x1, #-16]
    mls v21.4s, v13.4s, v31.4s
    ldr x5, [x2, #56]
    sub x5, x5, x6
    str q21, [x3, #784]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ldr q22, [x13, #928]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldr q24, [x14, #928]
    bfi x6, x9, #29, #28
    add v22.4s, v22.4s, v24.4s
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    srshl v14.4s, v22.4s, v30.4s
    orr x4, x4, x10, lsl #36
    str x4, [x0, #24]
    ext v25.16b, v6.16b, v14.16b, #12
    ubfx x4, x10, #28, #29
    add x10, x16, x10, asr #57
    add v22.4s, v22.4s, v25.4s
    orr x4, x4, x10, lsl #29
    str x4, [x0, #32]
    mls v22.4s, v14.4s, v31.4s
    ubfx x4, x10, #35, #22
    str q22, [x3, #928]
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #22
    ldr q23, [x13, #1072]
    str x4, [x0, #40]
    ubfx x4, x10, #42, #15
    ldr q24, [x14, #1072]
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #15
    add v23.4s, v23.4s, v24.4s
    str x4, [x0, #48]
    srshl v15.4s, v23.4s, v30.4s
    ubfx x4, x10, #49, #8
    ldp x6, x11, [x1, #0]
    ext v25.16b, v7.16b, v15.16b, #12
    ldr x5, [x2, #64]
    sub x5, x5, x6
    add v23.4s, v23.4s, v25.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    mls v23.4s, v15.4s, v31.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q23, [x3, #1072]
    bfi x6, x8, #29, #28
    trn1 v24.2d, v16.2d, v20.2d
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #16]
    trn2 v25.2d, v16.2d, v20.2d
    ldr x5, [x2, #72]
    sub x5, x5, x6
    sub v4.4s, v25.4s, v24.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    addp v0.4s, v16.4s, v20.4s
    add x9, x5, x6, asr #29
    stp q0, q4, [x28, #-896]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    trn1 v24.2d, v17.2d, v21.2d
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #32]
    trn2 v25.2d, v17.2d, v21.2d
    ldr x5, [x2, #80]
    sub x5, x5, x6
    sub v5.4s, v25.4s, v24.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    addp v1.4s, v17.4s, v21.4s
    add x8, x5, x6, asr #29
    stp q1, q5, [x28, #-608]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    trn1 v24.2d, v18.2d, v22.2d
    add x17, x6, x9, asr #28
    ldp x6, x12, [x1, #48]
    trn2 v25.2d, v18.2d, v22.2d
    ldr x5, [x2, #88]
    sub x5, x5, x6
    sub v6.4s, v25.4s, v24.4s
    add x6, x6, x11, lsl #1
    addp v2.4s, v18.4s, v22.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    stp q2, q6, [x28, #-320]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    trn1 v24.2d, v19.2d, v23.2d
    add x24, x6, x8, asr #28
    add x10, x7, x10, asr #57
    trn2 v25.2d, v19.2d, v23.2d
    orr x4, x4, x10, lsl #8
    str x4, [x0, #56]
    sub v7.4s, v25.4s, v24.4s
    ubfx x4, x10, #56, #1
    addp v3.4s, v19.4s, v23.4s
    add x10, x16, x10, asr #57
    bfi x4, x10, #1, #57
    stp q3, q7, [x28, #-32]
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #58
    sub v24.4s, v1.4s, v0.4s
    str x4, [x0, #64]
    ubfx x4, x10, #6, #51
    sub v25.4s, v5.4s, v4.4s
    add x10, x24, x10, asr #57
    stp q24, q25, [x28, #256]
    orr x4, x4, x10, lsl #51
    str x4, [x0, #72]
    sub v24.4s, v3.4s, v2.4s
    ubfx x4, x10, #13, #44
    ldp x6, x11, [x1, #64]
    sub v25.4s, v7.4s, v6.4s
    ldr x5, [x2, #96]
    sub x5, x5, x6
    stp q24, q25, [x28, #544]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    sub v24.4s, v2.4s, v0.4s
    add x8, x5, x6, asr #29
    sub v25.4s, v6.4s, v4.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    stp q24, q25, [x28, #832]
    add x7, x6, x9, asr #28
    ldp x6, x12, [x1, #80]
    sub v24.4s, v3.4s, v1.4s
    ldr x5, [x2, #104]
    sub x5, x5, x6
    sub v25.4s, v7.4s, v5.4s
    add x6, x6, x11, lsl #1
    str q24, [x28, #1120]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    str q25, [x28, #1136]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    sub v0.4s, v17.4s, v16.4s
    add x16, x6, x8, asr #28
    ldp x6, x11, [x1, #96]
    str q0, [x20, #64]
    ldr x5, [x2, #112]
    sub x5, x5, x6
    sub v1.4s, v19.4s, v18.4s
    add x6, x6, x12, lsl #1
    str q1, [x20, #208]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    sub v2.4s, v18.4s, v16.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    str q2, [x20, #352]
    add x17, x6, x9, asr #28
    mov x6, xzr
    sub v3.4s, v19.4s, v17.4s
    mov x12, xzr
    str q3, [x20, #496]
    ldr x5, [x2, #120]
    sub x5, x5, x6
    sub v24.4s, v1.4s, v0.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    str q24, [x20, #640]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v0.4s, v21.4s, v20.4s
    bfi x6, x9, #29, #28
    add x24, x6, x8, asr #28
    str q0, [x20, #784]
    add x10, x7, x10, asr #57
    sub v1.4s, v23.4s, v22.4s
    orr x4, x4, x10, lsl #44
    str x4, [x0, #80]
    str q1, [x20, #928]
    ubfx x4, x10, #20, #37
    add x10, x16, x10, asr #57
    sub v2.4s, v22.4s, v20.4s
    orr x4, x4, x10, lsl #37
    str x4, [x0, #88]
    str q2, [x20, #1072]
    ubfx x4, x10, #27, #30
    sub v3.4s, v23.4s, v21.4s
    add x10, x17, x10, asr #57
    orr x4, x4, x10, lsl #30
    str q3, [x20, #1216]
    str x4, [x0, #96]
    ubfx x4, x10, #34, #23
    sub v24.4s, v1.4s, v0.4s
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #23
    str q24, [x20, #1360]
    str x4, [x0, #104]
    ubfx x4, x10, #41, #16
    and x0, x4, #3
    sub x28, x28, #128
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #48
    ret

.p2align 5
.Lpositive_outer:
    stp x19, x20, [sp, #-96]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
    stp x29, x30, [sp, #80]
    mov x16, x3
    mov x30, x28
    add x26, x3, #1152
    mov x3, x6
    mov x7, x4
    mov x19, x5
    fmov d26, x14
    mov x14, xzr
    adr x29, .Lwide16384_pinned8192_wk_difference_radix
    ldp q30, q31, [x29]
    movi v0.4s, #0
    ldr q16, [x7, #128]
    ldr q24, [x19, #128]
    add v16.4s, v16.4s, v24.4s
    srshl v1.4s, v16.4s, v30.4s
    ldr q16, [x7, #272]
    ldr q24, [x19, #272]
    add v16.4s, v16.4s, v24.4s
    srshl v2.4s, v16.4s, v30.4s
    ldr q16, [x7, #416]
    ldr q24, [x19, #416]
    add v16.4s, v16.4s, v24.4s
    srshl v3.4s, v16.4s, v30.4s
    movi v4.4s, #0
    ldr q16, [x7, #704]
    ldr q24, [x19, #704]
    add v16.4s, v16.4s, v24.4s
    srshl v5.4s, v16.4s, v30.4s
    ldr q16, [x7, #848]
    ldr q24, [x19, #848]
    add v16.4s, v16.4s, v24.4s
    srshl v6.4s, v16.4s, v30.4s
    ldr q16, [x7, #992]
    ldr q24, [x19, #992]
    add v16.4s, v16.4s, v24.4s
    srshl v7.4s, v16.4s, v30.4s
    mov x9, xzr
    mov x10, xzr
    mov x12, xzr
    adds xzr, xzr, xzr
    adr x29, .Lcompact_outer_offsets
.Lpositive_outer_tile:
    ldr q16, [x7, #0]
    ldp x13, x15, [x0, #0]
    ldr q24, [x19, #0]
    ldr w1, [x29], #4
    add x2, x16, x1, lsr #16
    add v16.4s, v16.4s, v24.4s
    add x1, x16, w1, uxth
    ldp x6, x11, [x1, #-144]
    srshl v8.4s, v16.4s, v30.4s
    ldp x5, x17, [x2, #0]
    sub x5, x5, x6
    ext v25.16b, v0.16b, v8.16b, #12
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add v16.4s, v16.4s, v25.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    mls v16.4s, v8.4s, v31.4s
    bfi x6, x8, #29, #28
    str q16, [x3, #0]
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #-128]
    ldr q17, [x7, #144]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    ldr q24, [x19, #144]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    add v17.4s, v17.4s, v24.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    srshl v9.4s, v17.4s, v30.4s
    add x22, x6, x8, asr #28
    ldp x6, x11, [x1, #-112]
    ext v25.16b, v1.16b, v9.16b, #12
    ldp x5, x17, [x2, #16]
    sub x5, x5, x6
    add v17.4s, v17.4s, v25.4s
    add x6, x6, x12, lsl #1
    mls v17.4s, v9.4s, v31.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    str q17, [x3, #144]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ldr q18, [x7, #288]
    add x23, x6, x9, asr #28
    ldp x6, x12, [x1, #-96]
    ldr q24, [x19, #288]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    add v18.4s, v18.4s, v24.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    srshl v10.4s, v18.4s, v30.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ext v25.16b, v2.16b, v10.16b, #12
    add x24, x6, x8, asr #28
    add v18.4s, v18.4s, v25.4s
    add x10, x21, x10, asr #57
    and x4, x10, #0x1ffffffffffffff
    mls v18.4s, v10.4s, v31.4s
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #57
    str q18, [x3, #288]
    adcs x13, x13, x4
    ubfx x4, x10, #7, #50
    ldr q19, [x7, #432]
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #50
    ldr q24, [x19, #432]
    adcs x15, x15, x4
    stp x13, x15, [x0, #0]
    add v19.4s, v19.4s, v24.4s
    ldp x13, x15, [x0, #16]
    ubfx x4, x10, #14, #43
    srshl v11.4s, v19.4s, v30.4s
    add x10, x24, x10, asr #57
    ext v25.16b, v3.16b, v11.16b, #12
    orr x4, x4, x10, lsl #43
    adcs x13, x13, x4
    add v19.4s, v19.4s, v25.4s
    ubfx x4, x10, #21, #36
    ldp x6, x11, [x1, #-80]
    mls v19.4s, v11.4s, v31.4s
    ldp x5, x17, [x2, #32]
    sub x5, x5, x6
    str q19, [x3, #432]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ldr q20, [x7, #576]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldr q24, [x19, #576]
    bfi x6, x8, #29, #28
    add x21, x6, x9, asr #28
    add v20.4s, v20.4s, v24.4s
    ldp x6, x12, [x1, #-64]
    srshl v12.4s, v20.4s, v30.4s
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    ext v25.16b, v4.16b, v12.16b, #12
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    add v20.4s, v20.4s, v25.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    mls v20.4s, v12.4s, v31.4s
    add x22, x6, x8, asr #28
    ldp x6, x11, [x1, #-48]
    str q20, [x3, #576]
    ldp x5, x17, [x2, #48]
    sub x5, x5, x6
    ldr q21, [x7, #720]
    add x6, x6, x12, lsl #1
    ldr q24, [x19, #720]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    add v21.4s, v21.4s, v24.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    srshl v13.4s, v21.4s, v30.4s
    add x23, x6, x9, asr #28
    ldp x6, x12, [x1, #-32]
    ext v25.16b, v5.16b, v13.16b, #12
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    add v21.4s, v21.4s, v25.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    mls v21.4s, v13.4s, v31.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    str q21, [x3, #720]
    add x24, x6, x8, asr #28
    ldr q22, [x7, #864]
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #36
    ldr q24, [x19, #864]
    adcs x15, x15, x4
    stp x13, x15, [x0, #16]
    add v22.4s, v22.4s, v24.4s
    ldp x13, x15, [x0, #32]
    ubfx x4, x10, #28, #29
    srshl v14.4s, v22.4s, v30.4s
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #29
    ext v25.16b, v6.16b, v14.16b, #12
    adcs x13, x13, x4
    ubfx x4, x10, #35, #22
    add v22.4s, v22.4s, v25.4s
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #22
    mls v22.4s, v14.4s, v31.4s
    adcs x15, x15, x4
    str q22, [x3, #864]
    stp x13, x15, [x0, #32]
    ldp x13, x15, [x0, #48]
    ldr q23, [x7, #1008]
    ubfx x4, x10, #42, #15
    add x10, x24, x10, asr #57
    ldr q24, [x19, #1008]
    add x10, x10, x14, lsl #49
    orr x4, x4, x10, lsl #15
    add v23.4s, v23.4s, v24.4s
    adcs x13, x13, x4
    ubfx x4, x10, #49, #8
    srshl v15.4s, v23.4s, v30.4s
    ldp x6, x11, [x1, #-16]
    ldp x5, x17, [x2, #64]
    ext v25.16b, v7.16b, v15.16b, #12
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    add v23.4s, v23.4s, v25.4s
    sub x5, x5, x11
    mls v23.4s, v15.4s, v31.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q23, [x3, #1008]
    bfi x6, x8, #29, #28
    add x21, x6, x9, asr #28
    trn1 v24.2d, v16.2d, v20.2d
    ldp x6, x12, [x1, #0]
    sub x5, x17, x6
    trn2 v25.2d, v16.2d, v20.2d
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v4.4s, v25.4s, v24.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    addp v0.4s, v16.4s, v20.4s
    bfi x6, x9, #29, #28
    add x22, x6, x8, asr #28
    stp q0, q4, [x30, #-1024]
    ldp x6, x11, [x1, #16]
    trn1 v24.2d, v17.2d, v21.2d
    ldp x5, x17, [x2, #80]
    sub x5, x5, x6
    trn2 v25.2d, v17.2d, v21.2d
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    sub v5.4s, v25.4s, v24.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    addp v1.4s, v17.4s, v21.4s
    bfi x6, x8, #29, #28
    add x23, x6, x9, asr #28
    stp q1, q5, [x30, #-736]
    ldp x6, x12, [x1, #32]
    sub x5, x17, x6
    trn1 v24.2d, v18.2d, v22.2d
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    trn2 v25.2d, v18.2d, v22.2d
    add x9, x5, x6, asr #29
    sub v6.4s, v25.4s, v24.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    addp v2.4s, v18.4s, v22.4s
    add x24, x6, x8, asr #28
    add x10, x21, x10, asr #57
    stp q2, q6, [x30, #-448]
    orr x4, x4, x10, lsl #8
    adcs x15, x15, x4
    trn1 v24.2d, v19.2d, v23.2d
    stp x13, x15, [x0, #48]
    ldp x13, x15, [x0, #64]
    trn2 v25.2d, v19.2d, v23.2d
    ubfx x4, x10, #56, #1
    add x10, x22, x10, asr #57
    sub v7.4s, v25.4s, v24.4s
    bfi x4, x10, #1, #57
    addp v3.4s, v19.4s, v23.4s
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #58
    stp q3, q7, [x30, #-160]
    adcs x13, x13, x4
    ubfx x4, x10, #6, #51
    sub v24.4s, v1.4s, v0.4s
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #51
    sub v25.4s, v5.4s, v4.4s
    adcs x15, x15, x4
    stp x13, x15, [x0, #64]
    stp q24, q25, [x30, #128]
    ldp x13, x15, [x0, #80]
    ubfx x4, x10, #13, #44
    sub v24.4s, v3.4s, v2.4s
    ldp x6, x11, [x1, #48]
    ldp x5, x17, [x2, #96]
    sub v25.4s, v7.4s, v6.4s
    sub x5, x5, x6
    stp q24, q25, [x30, #416]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    sub v24.4s, v2.4s, v0.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v25.4s, v6.4s, v4.4s
    bfi x6, x8, #29, #28
    add x21, x6, x9, asr #28
    stp q24, q25, [x30, #704]
    ldp x6, x12, [x1, #64]
    sub x5, x17, x6
    sub v24.4s, v3.4s, v1.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v25.4s, v7.4s, v5.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    stp q24, q25, [x30, #992]
    bfi x6, x9, #29, #28
    sub v0.4s, v17.4s, v16.4s
    add x22, x6, x8, asr #28
    ldp x6, x11, [x1, #80]
    str q0, [x26, #0]
    ldp x5, x17, [x2, #112]
    sub x5, x5, x6
    sub v1.4s, v19.4s, v18.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q1, [x26, #144]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v2.4s, v18.4s, v16.4s
    bfi x6, x8, #29, #28
    add x23, x6, x9, asr #28
    str q2, [x26, #288]
    ldp x6, x12, [x1, #96]
    sub x5, x17, x6
    sub v3.4s, v19.4s, v17.4s
    add x6, x6, x11, lsl #1
    str q3, [x26, #432]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    sub v24.4s, v1.4s, v0.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    str q24, [x26, #576]
    add x24, x6, x8, asr #28
    add x10, x21, x10, asr #57
    sub v0.4s, v21.4s, v20.4s
    orr x4, x4, x10, lsl #44
    adcs x13, x13, x4
    str q0, [x26, #720]
    ubfx x4, x10, #20, #37
    add x10, x22, x10, asr #57
    sub v1.4s, v23.4s, v22.4s
    orr x4, x4, x10, lsl #37
    adcs x15, x15, x4
    str q1, [x26, #864]
    stp x13, x15, [x0, #80]
    sub v2.4s, v22.4s, v20.4s
    ldp x13, x15, [x0, #96]
    ubfx x4, x10, #27, #30
    str q2, [x26, #1008]
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #30
    sub v3.4s, v23.4s, v21.4s
    adcs x13, x13, x4
    ubfx x4, x10, #34, #23
    str q3, [x26, #1152]
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #23
    sub v24.4s, v1.4s, v0.4s
    adcs x15, x15, x4
    stp x13, x15, [x0, #96]
    str q24, [x26, #1296]
    ldp x13, x15, [x0, #112]
    ubfx x4, x10, #41, #16
    ldr q16, [x7, #16]
    ldp x6, x11, [x1, #112]
    ldr q24, [x19, #16]
    ldp x5, x17, [x2, #128]
    sub x5, x5, x6
    add v16.4s, v16.4s, v24.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    srshl v0.4s, v16.4s, v30.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ext v25.16b, v8.16b, v0.16b, #12
    bfi x6, x8, #29, #28
    add x21, x6, x9, asr #28
    add v16.4s, v16.4s, v25.4s
    ldp x6, x12, [x1, #128]
    mls v16.4s, v0.4s, v31.4s
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    str q16, [x3, #16]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ldr q17, [x7, #160]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ldr q24, [x19, #160]
    add x22, x6, x8, asr #28
    ldr w1, [x29], #4
    add v17.4s, v17.4s, v24.4s
    add x2, x16, x1, lsr #16
    add x1, x16, w1, uxth
    srshl v1.4s, v17.4s, v30.4s
    ldp x6, x11, [x1, #-352]
    ext v25.16b, v9.16b, v1.16b, #12
    ldp x5, x17, [x2, #0]
    sub x5, x5, x6
    add v17.4s, v17.4s, v25.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    mls v17.4s, v1.4s, v31.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q17, [x3, #160]
    bfi x6, x8, #29, #28
    add x23, x6, x9, asr #28
    ldr q18, [x7, #304]
    ldp x6, x12, [x1, #-336]
    ldr q24, [x19, #304]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    add v18.4s, v18.4s, v24.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    srshl v2.4s, v18.4s, v30.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ext v25.16b, v10.16b, v2.16b, #12
    add x24, x6, x8, asr #28
    add x10, x21, x10, asr #57
    add v18.4s, v18.4s, v25.4s
    orr x4, x4, x10, lsl #16
    adcs x13, x13, x4
    mls v18.4s, v2.4s, v31.4s
    ubfx x4, x10, #48, #9
    str q18, [x3, #304]
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #9
    ldr q19, [x7, #448]
    adcs x15, x15, x4
    stp x13, x15, [x0, #112]
    ldr q24, [x19, #448]
    ldp x13, x15, [x0, #128]
    ubfx x4, x10, #55, #2
    add v19.4s, v19.4s, v24.4s
    add x10, x23, x10, asr #57
    bfi x4, x10, #2, #57
    srshl v3.4s, v19.4s, v30.4s
    add x10, x24, x10, asr #57
    ext v25.16b, v11.16b, v3.16b, #12
    orr x4, x4, x10, lsl #59
    adcs x13, x13, x4
    add v19.4s, v19.4s, v25.4s
    ubfx x4, x10, #5, #52
    ldp x6, x11, [x1, #-320]
    mls v19.4s, v3.4s, v31.4s
    ldp x5, x17, [x2, #16]
    sub x5, x5, x6
    str q19, [x3, #448]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ldr q20, [x7, #592]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldr q24, [x19, #592]
    bfi x6, x8, #29, #28
    add v20.4s, v20.4s, v24.4s
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #-304]
    srshl v4.4s, v20.4s, v30.4s
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    ext v25.16b, v12.16b, v4.16b, #12
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    add v20.4s, v20.4s, v25.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    mls v20.4s, v4.4s, v31.4s
    add x22, x6, x8, asr #28
    ldp x6, x11, [x1, #-288]
    str q20, [x3, #592]
    ldp x5, x17, [x2, #32]
    ldr q21, [x7, #736]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ldr q24, [x19, #736]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    add v21.4s, v21.4s, v24.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    srshl v5.4s, v21.4s, v30.4s
    add x23, x6, x9, asr #28
    ldp x6, x12, [x1, #-272]
    ext v25.16b, v13.16b, v5.16b, #12
    sub x5, x17, x6
    add v21.4s, v21.4s, v25.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    mls v21.4s, v5.4s, v31.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q21, [x3, #736]
    bfi x6, x9, #29, #28
    add x24, x6, x8, asr #28
    ldr q22, [x7, #880]
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #52
    ldr q24, [x19, #880]
    adcs x15, x15, x4
    stp x13, x15, [x0, #128]
    add v22.4s, v22.4s, v24.4s
    ldp x13, x15, [x0, #144]
    srshl v6.4s, v22.4s, v30.4s
    ubfx x4, x10, #12, #45
    add x10, x22, x10, asr #57
    ext v25.16b, v14.16b, v6.16b, #12
    orr x4, x4, x10, lsl #45
    adcs x13, x13, x4
    add v22.4s, v22.4s, v25.4s
    ubfx x4, x10, #19, #38
    add x10, x23, x10, asr #57
    mls v22.4s, v6.4s, v31.4s
    orr x4, x4, x10, lsl #38
    adcs x15, x15, x4
    str q22, [x3, #880]
    stp x13, x15, [x0, #144]
    ldr q23, [x7, #1024]
    ldp x13, x15, [x0, #160]
    ubfx x4, x10, #26, #31
    ldr q24, [x19, #1024]
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #31
    add v23.4s, v23.4s, v24.4s
    adcs x13, x13, x4
    ubfx x4, x10, #33, #24
    srshl v7.4s, v23.4s, v30.4s
    ldp x6, x11, [x1, #-256]
    ldp x5, x17, [x2, #48]
    ext v25.16b, v15.16b, v7.16b, #12
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    add v23.4s, v23.4s, v25.4s
    sub x5, x5, x11
    mls v23.4s, v7.4s, v31.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q23, [x3, #1024]
    bfi x6, x8, #29, #28
    add x21, x6, x9, asr #28
    trn1 v24.2d, v16.2d, v20.2d
    ldp x6, x12, [x1, #-240]
    sub x5, x17, x6
    trn2 v25.2d, v16.2d, v20.2d
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v12.4s, v25.4s, v24.4s
    add x9, x5, x6, asr #29
    addp v8.4s, v16.4s, v20.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    stp q8, q12, [x30, #-992]
    add x22, x6, x8, asr #28
    ldp x6, x11, [x1, #-224]
    trn1 v24.2d, v17.2d, v21.2d
    ldp x5, x17, [x2, #64]
    sub x5, x5, x6
    trn2 v25.2d, v17.2d, v21.2d
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    sub v13.4s, v25.4s, v24.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    addp v9.4s, v17.4s, v21.4s
    bfi x6, x8, #29, #28
    stp q9, q13, [x30, #-704]
    add x23, x6, x9, asr #28
    ldp x6, x12, [x1, #-208]
    trn1 v24.2d, v18.2d, v22.2d
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    trn2 v25.2d, v18.2d, v22.2d
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    sub v14.4s, v25.4s, v24.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    addp v10.4s, v18.4s, v22.4s
    add x24, x6, x8, asr #28
    add x10, x21, x10, asr #57
    stp q10, q14, [x30, #-416]
    orr x4, x4, x10, lsl #24
    trn1 v24.2d, v19.2d, v23.2d
    adcs x15, x15, x4
    stp x13, x15, [x0, #160]
    trn2 v25.2d, v19.2d, v23.2d
    ldp x13, x15, [x0, #176]
    ubfx x4, x10, #40, #17
    sub v15.4s, v25.4s, v24.4s
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #17
    addp v11.4s, v19.4s, v23.4s
    adcs x13, x13, x4
    ubfx x4, x10, #47, #10
    stp q11, q15, [x30, #-128]
    add x10, x23, x10, asr #57
    sub v24.4s, v9.4s, v8.4s
    orr x4, x4, x10, lsl #10
    adcs x15, x15, x4
    sub v25.4s, v13.4s, v12.4s
    stp x13, x15, [x0, #176]
    ldp x13, x15, [x0, #192]
    stp q24, q25, [x30, #160]
    ubfx x4, x10, #54, #3
    add x10, x24, x10, asr #57
    sub v24.4s, v11.4s, v10.4s
    bfi x4, x10, #3, #57
    ldp x6, x11, [x1, #-192]
    sub v25.4s, v15.4s, v14.4s
    ldp x5, x17, [x2, #80]
    sub x5, x5, x6
    stp q24, q25, [x30, #448]
    add x6, x6, x12, lsl #1
    sub v24.4s, v10.4s, v8.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    sub v25.4s, v14.4s, v12.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    stp q24, q25, [x30, #736]
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #-176]
    sub v24.4s, v11.4s, v9.4s
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub v25.4s, v15.4s, v13.4s
    sub x5, x5, x12
    str q24, [x30, #1024]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q25, [x30, #1040]
    bfi x6, x9, #29, #28
    add x22, x6, x8, asr #28
    sub v8.4s, v17.4s, v16.4s
    ldp x6, x11, [x1, #-160]
    ldp x5, x17, [x2, #96]
    str q8, [x26, #16]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub v9.4s, v19.4s, v18.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    str q9, [x26, #160]
    and x6, x6, #0x1fffffff
    sub v10.4s, v18.4s, v16.4s
    bfi x6, x8, #29, #28
    add x23, x6, x9, asr #28
    str q10, [x26, #304]
    ldp x6, x12, [x1, #-144]
    sub x5, x17, x6
    sub v11.4s, v19.4s, v17.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    str q11, [x26, #448]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v24.4s, v9.4s, v8.4s
    bfi x6, x9, #29, #28
    str q24, [x26, #592]
    add x24, x6, x8, asr #28
    add x10, x21, x10, asr #57
    sub v8.4s, v21.4s, v20.4s
    orr x4, x4, x10, lsl #60
    adcs x13, x13, x4
    str q8, [x26, #736]
    ubfx x4, x10, #4, #53
    add x10, x22, x10, asr #57
    sub v9.4s, v23.4s, v22.4s
    orr x4, x4, x10, lsl #53
    adcs x15, x15, x4
    str q9, [x26, #880]
    stp x13, x15, [x0, #192]
    ldp x13, x15, [x0, #208]
    sub v10.4s, v22.4s, v20.4s
    ubfx x4, x10, #11, #46
    str q10, [x26, #1024]
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #46
    sub v11.4s, v23.4s, v21.4s
    adcs x13, x13, x4
    ubfx x4, x10, #18, #39
    str q11, [x26, #1168]
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #39
    sub v24.4s, v9.4s, v8.4s
    adcs x15, x15, x4
    stp x13, x15, [x0, #208]
    str q24, [x26, #1312]
    ldp x13, x15, [x0, #224]
    ubfx x4, x10, #25, #32
    ldr q16, [x7, #32]
    ldp x6, x11, [x1, #-128]
    ldr q24, [x19, #32]
    ldp x5, x17, [x2, #112]
    sub x5, x5, x6
    add v16.4s, v16.4s, v24.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    srshl v8.4s, v16.4s, v30.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ext v25.16b, v0.16b, v8.16b, #12
    bfi x6, x8, #29, #28
    add v16.4s, v16.4s, v25.4s
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #-112]
    mls v16.4s, v8.4s, v31.4s
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    str q16, [x3, #32]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ldr q17, [x7, #176]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ldr q24, [x19, #176]
    add x22, x6, x8, asr #28
    add v17.4s, v17.4s, v24.4s
    ldp x6, x11, [x1, #-96]
    ldp x5, x17, [x2, #128]
    srshl v9.4s, v17.4s, v30.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ext v25.16b, v1.16b, v9.16b, #12
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    add v17.4s, v17.4s, v25.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    mls v17.4s, v9.4s, v31.4s
    add x23, x6, x9, asr #28
    str q17, [x3, #176]
    ldp x6, x12, [x1, #-80]
    sub x5, x17, x6
    ldr q18, [x7, #320]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    ldr q24, [x19, #320]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    add v18.4s, v18.4s, v24.4s
    bfi x6, x9, #29, #28
    add x24, x6, x8, asr #28
    srshl v10.4s, v18.4s, v30.4s
    add x10, x21, x10, asr #57
    ext v25.16b, v2.16b, v10.16b, #12
    orr x4, x4, x10, lsl #32
    adcs x13, x13, x4
    add v18.4s, v18.4s, v25.4s
    ubfx x4, x10, #32, #25
    add x10, x22, x10, asr #57
    mls v18.4s, v10.4s, v31.4s
    orr x4, x4, x10, lsl #25
    adcs x15, x15, x4
    str q18, [x3, #320]
    stp x13, x15, [x0, #224]
    ldp x13, x15, [x0, #240]
    ldr q19, [x7, #464]
    ubfx x4, x10, #39, #18
    ldr q24, [x19, #464]
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #18
    add v19.4s, v19.4s, v24.4s
    adcs x13, x13, x4
    ubfx x4, x10, #46, #11
    srshl v11.4s, v19.4s, v30.4s
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #11
    ext v25.16b, v3.16b, v11.16b, #12
    adcs x15, x15, x4
    stp x13, x15, [x0, #240]
    add v19.4s, v19.4s, v25.4s
    ldp x13, x15, [x0, #256]
    mls v19.4s, v11.4s, v31.4s
    ubfx x4, x10, #53, #4
    ldp x6, x11, [x1, #-64]
    str q19, [x3, #464]
    ldp x5, x17, [x2, #144]
    sub x5, x5, x6
    ldr q20, [x7, #608]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ldr q24, [x19, #608]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    add v20.4s, v20.4s, v24.4s
    bfi x6, x8, #29, #28
    srshl v12.4s, v20.4s, v30.4s
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #-48]
    ext v25.16b, v4.16b, v12.16b, #12
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    add v20.4s, v20.4s, v25.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    mls v20.4s, v12.4s, v31.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    str q20, [x3, #608]
    add x22, x6, x8, asr #28
    ldr q21, [x7, #752]
    ldp x6, x11, [x1, #-32]
    ldp x5, x17, [x2, #160]
    ldr q24, [x19, #752]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    add v21.4s, v21.4s, v24.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    srshl v13.4s, v21.4s, v30.4s
    and x6, x6, #0x1fffffff
    ext v25.16b, v5.16b, v13.16b, #12
    bfi x6, x8, #29, #28
    add x23, x6, x9, asr #28
    add v21.4s, v21.4s, v25.4s
    ldp x6, x12, [x1, #-16]
    sub x5, x17, x6
    mls v21.4s, v13.4s, v31.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    str q21, [x3, #752]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ldr q22, [x7, #896]
    bfi x6, x9, #29, #28
    ldr q24, [x19, #896]
    add x24, x6, x8, asr #28
    add x10, x21, x10, asr #57
    add v22.4s, v22.4s, v24.4s
    bfi x4, x10, #4, #57
    add x10, x22, x10, asr #57
    srshl v14.4s, v22.4s, v30.4s
    orr x4, x4, x10, lsl #61
    adcs x13, x13, x4
    ext v25.16b, v6.16b, v14.16b, #12
    ubfx x4, x10, #3, #54
    add x10, x23, x10, asr #57
    add v22.4s, v22.4s, v25.4s
    orr x4, x4, x10, lsl #54
    mls v22.4s, v14.4s, v31.4s
    adcs x15, x15, x4
    stp x13, x15, [x0, #256]
    str q22, [x3, #896]
    ldp x13, x15, [x0, #272]
    ubfx x4, x10, #10, #47
    ldr q23, [x7, #1040]
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #47
    ldr q24, [x19, #1040]
    adcs x13, x13, x4
    ubfx x4, x10, #17, #40
    add v23.4s, v23.4s, v24.4s
    ldp x6, x11, [x1, #0]
    srshl v15.4s, v23.4s, v30.4s
    ldp x5, x17, [x2, #176]
    sub x5, x5, x6
    ext v25.16b, v7.16b, v15.16b, #12
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add v23.4s, v23.4s, v25.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    mls v23.4s, v15.4s, v31.4s
    bfi x6, x8, #29, #28
    add x21, x6, x9, asr #28
    str q23, [x3, #1040]
    ldp x6, x12, [x1, #16]
    trn1 v24.2d, v16.2d, v20.2d
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    trn2 v25.2d, v16.2d, v20.2d
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    sub v4.4s, v25.4s, v24.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    addp v0.4s, v16.4s, v20.4s
    add x22, x6, x8, asr #28
    ldp x6, x11, [x1, #32]
    stp q0, q4, [x30, #-960]
    ldp x5, x17, [x2, #192]
    trn1 v24.2d, v17.2d, v21.2d
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    trn2 v25.2d, v17.2d, v21.2d
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    sub v5.4s, v25.4s, v24.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    addp v1.4s, v17.4s, v21.4s
    add x23, x6, x9, asr #28
    ldp x6, x12, [x1, #48]
    stp q1, q5, [x30, #-672]
    sub x5, x17, x6
    trn1 v24.2d, v18.2d, v22.2d
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    trn2 v25.2d, v18.2d, v22.2d
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v6.4s, v25.4s, v24.4s
    bfi x6, x9, #29, #28
    add x24, x6, x8, asr #28
    addp v2.4s, v18.4s, v22.4s
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #40
    stp q2, q6, [x30, #-384]
    adcs x15, x15, x4
    trn1 v24.2d, v19.2d, v23.2d
    stp x13, x15, [x0, #272]
    ldp x13, x15, [x0, #288]
    trn2 v25.2d, v19.2d, v23.2d
    ubfx x4, x10, #24, #33
    add x10, x22, x10, asr #57
    sub v7.4s, v25.4s, v24.4s
    orr x4, x4, x10, lsl #33
    adcs x13, x13, x4
    addp v3.4s, v19.4s, v23.4s
    ubfx x4, x10, #31, #26
    stp q3, q7, [x30, #-96]
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #26
    sub v24.4s, v1.4s, v0.4s
    adcs x15, x15, x4
    stp x13, x15, [x0, #288]
    sub v25.4s, v5.4s, v4.4s
    ldp x13, x15, [x0, #304]
    ubfx x4, x10, #38, #19
    stp q24, q25, [x30, #192]
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #19
    sub v24.4s, v3.4s, v2.4s
    adcs x13, x13, x4
    sub v25.4s, v7.4s, v6.4s
    ubfx x4, x10, #45, #12
    ldp x6, x11, [x1, #64]
    stp q24, q25, [x30, #480]
    ldp x5, x17, [x2, #208]
    sub x5, x5, x6
    sub v24.4s, v2.4s, v0.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    sub v25.4s, v6.4s, v4.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    stp q24, q25, [x30, #768]
    bfi x6, x8, #29, #28
    sub v24.4s, v3.4s, v1.4s
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #80]
    sub v25.4s, v7.4s, v5.4s
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    str q24, [x30, #1056]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    str q25, [x30, #1072]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    sub v0.4s, v17.4s, v16.4s
    add x22, x6, x8, asr #28
    str q0, [x26, #32]
    ldp x6, x11, [x1, #96]
    ldp x5, x17, [x2, #224]
    sub v1.4s, v19.4s, v18.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    str q1, [x26, #176]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    sub v2.4s, v18.4s, v16.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    str q2, [x26, #320]
    add x23, x6, x9, asr #28
    sub v3.4s, v19.4s, v17.4s
    ldp x6, x12, [x1, #112]
    sub x5, x17, x6
    str q3, [x26, #464]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    sub v24.4s, v1.4s, v0.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q24, [x26, #608]
    bfi x6, x9, #29, #28
    add x24, x6, x8, asr #28
    sub v0.4s, v21.4s, v20.4s
    add x10, x21, x10, asr #57
    str q0, [x26, #752]
    orr x4, x4, x10, lsl #12
    adcs x15, x15, x4
    sub v1.4s, v23.4s, v22.4s
    stp x13, x15, [x0, #304]
    ldp x13, x15, [x0, #320]
    str q1, [x26, #896]
    ubfx x4, x10, #52, #5
    add x10, x22, x10, asr #57
    sub v2.4s, v22.4s, v20.4s
    bfi x4, x10, #5, #57
    add x10, x23, x10, asr #57
    str q2, [x26, #1040]
    orr x4, x4, x10, lsl #62
    sub v3.4s, v23.4s, v21.4s
    adcs x13, x13, x4
    ubfx x4, x10, #2, #55
    str q3, [x26, #1184]
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #55
    sub v24.4s, v1.4s, v0.4s
    adcs x15, x15, x4
    stp x13, x15, [x0, #320]
    str q24, [x26, #1328]
    ldp x13, x15, [x0, #336]
    ubfx x4, x10, #9, #48
    ldr q16, [x7, #48]
    ldp x6, x11, [x1, #128]
    ldr q24, [x19, #48]
    ldp x5, x17, [x2, #240]
    sub x5, x5, x6
    add v16.4s, v16.4s, v24.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    srshl v0.4s, v16.4s, v30.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ext v25.16b, v8.16b, v0.16b, #12
    bfi x6, x8, #29, #28
    add x21, x6, x9, asr #28
    add v16.4s, v16.4s, v25.4s
    ldp x6, x12, [x1, #144]
    sub x5, x17, x6
    mls v16.4s, v0.4s, v31.4s
    add x6, x6, x11, lsl #1
    str q16, [x3, #48]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ldr q17, [x7, #192]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ldr q24, [x19, #192]
    add x22, x6, x8, asr #28
    ldp x6, x11, [x1, #160]
    add v17.4s, v17.4s, v24.4s
    ldp x5, x17, [x2, #256]
    sub x5, x5, x6
    srshl v1.4s, v17.4s, v30.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    ext v25.16b, v9.16b, v1.16b, #12
    add x8, x5, x6, asr #29
    add v17.4s, v17.4s, v25.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    mls v17.4s, v1.4s, v31.4s
    add x23, x6, x9, asr #28
    ldp x6, x12, [x1, #176]
    str q17, [x3, #192]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    ldr q18, [x7, #336]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    ldr q24, [x19, #336]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    add v18.4s, v18.4s, v24.4s
    add x24, x6, x8, asr #28
    srshl v2.4s, v18.4s, v30.4s
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #48
    ext v25.16b, v10.16b, v2.16b, #12
    adcs x13, x13, x4
    ubfx x4, x10, #16, #41
    add v18.4s, v18.4s, v25.4s
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #41
    mls v18.4s, v2.4s, v31.4s
    adcs x15, x15, x4
    stp x13, x15, [x0, #336]
    str q18, [x3, #336]
    ldp x13, x15, [x0, #352]
    ubfx x4, x10, #23, #34
    ldr q19, [x7, #480]
    add x10, x23, x10, asr #57
    ldr q24, [x19, #480]
    orr x4, x4, x10, lsl #34
    adcs x13, x13, x4
    add v19.4s, v19.4s, v24.4s
    ubfx x4, x10, #30, #27
    add x10, x24, x10, asr #57
    srshl v3.4s, v19.4s, v30.4s
    orr x4, x4, x10, lsl #27
    adcs x15, x15, x4
    ext v25.16b, v11.16b, v3.16b, #12
    stp x13, x15, [x0, #352]
    ldp x13, x15, [x0, #368]
    add v19.4s, v19.4s, v25.4s
    ubfx x4, x10, #37, #20
    ldp x6, x11, [x1, #192]
    mls v19.4s, v3.4s, v31.4s
    ldp x5, x17, [x2, #272]
    str q19, [x3, #480]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ldr q20, [x7, #624]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ldr q24, [x19, #624]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add v20.4s, v20.4s, v24.4s
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #208]
    srshl v4.4s, v20.4s, v30.4s
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    ext v25.16b, v12.16b, v4.16b, #12
    sub x5, x5, x12
    add v20.4s, v20.4s, v25.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    mls v20.4s, v4.4s, v31.4s
    bfi x6, x9, #29, #28
    add x22, x6, x8, asr #28
    str q20, [x3, #624]
    ldp x6, x11, [x1, #224]
    ldp x5, x17, [x2, #288]
    ldr q21, [x7, #768]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ldr q24, [x19, #768]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    add v21.4s, v21.4s, v24.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    srshl v5.4s, v21.4s, v30.4s
    add x23, x6, x9, asr #28
    ext v25.16b, v13.16b, v5.16b, #12
    ldp x6, x12, [x1, #240]
    sub x5, x17, x6
    add v21.4s, v21.4s, v25.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    mls v21.4s, v5.4s, v31.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q21, [x3, #768]
    bfi x6, x9, #29, #28
    add x24, x6, x8, asr #28
    ldr q22, [x7, #912]
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #20
    ldr q24, [x19, #912]
    adcs x13, x13, x4
    add v22.4s, v22.4s, v24.4s
    ubfx x4, x10, #44, #13
    add x10, x22, x10, asr #57
    srshl v6.4s, v22.4s, v30.4s
    orr x4, x4, x10, lsl #13
    adcs x15, x15, x4
    ext v25.16b, v14.16b, v6.16b, #12
    stp x13, x15, [x0, #368]
    ldp x13, x15, [x0, #384]
    add v22.4s, v22.4s, v25.4s
    ubfx x4, x10, #51, #6
    add x10, x23, x10, asr #57
    mls v22.4s, v6.4s, v31.4s
    bfi x4, x10, #6, #57
    add x10, x24, x10, asr #57
    str q22, [x3, #912]
    orr x4, x4, x10, lsl #63
    ldr q23, [x7, #1056]
    adcs x13, x13, x4
    ubfx x4, x10, #1, #56
    ldr q24, [x19, #1056]
    ldp x6, x11, [x1, #256]
    ldp x5, x17, [x2, #304]
    add v23.4s, v23.4s, v24.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    srshl v7.4s, v23.4s, v30.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ext v25.16b, v15.16b, v7.16b, #12
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add v23.4s, v23.4s, v25.4s
    add x21, x6, x9, asr #28
    mls v23.4s, v7.4s, v31.4s
    ldp x6, x12, [x1, #272]
    sub x5, x17, x6
    str q23, [x3, #1056]
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    trn1 v24.2d, v16.2d, v20.2d
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    trn2 v25.2d, v16.2d, v20.2d
    bfi x6, x9, #29, #28
    add x22, x6, x8, asr #28
    sub v12.4s, v25.4s, v24.4s
    ldp x6, x11, [x1, #288]
    ldp x5, x17, [x2, #320]
    addp v8.4s, v16.4s, v20.4s
    sub x5, x5, x6
    stp q8, q12, [x30, #-928]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    trn1 v24.2d, v17.2d, v21.2d
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    trn2 v25.2d, v17.2d, v21.2d
    bfi x6, x8, #29, #28
    add x23, x6, x9, asr #28
    sub v13.4s, v25.4s, v24.4s
    ldp x6, x12, [x1, #304]
    sub x5, x17, x6
    addp v9.4s, v17.4s, v21.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    stp q9, q13, [x30, #-640]
    add x9, x5, x6, asr #29
    trn1 v24.2d, v18.2d, v22.2d
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    trn2 v25.2d, v18.2d, v22.2d
    add x24, x6, x8, asr #28
    add x10, x21, x10, asr #57
    sub v14.4s, v25.4s, v24.4s
    orr x4, x4, x10, lsl #56
    adcs x15, x15, x4
    addp v10.4s, v18.4s, v22.4s
    stp x13, x15, [x0, #384]
    ldp x13, x15, [x0, #400]
    stp q10, q14, [x30, #-352]
    ubfx x4, x10, #8, #49
    add x10, x22, x10, asr #57
    trn1 v24.2d, v19.2d, v23.2d
    orr x4, x4, x10, lsl #49
    adcs x13, x13, x4
    trn2 v25.2d, v19.2d, v23.2d
    ubfx x4, x10, #15, #42
    sub v15.4s, v25.4s, v24.4s
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #42
    addp v11.4s, v19.4s, v23.4s
    adcs x15, x15, x4
    stp x13, x15, [x0, #400]
    stp q11, q15, [x30, #-64]
    ldp x13, x15, [x0, #416]
    ubfx x4, x10, #22, #35
    sub v24.4s, v9.4s, v8.4s
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #35
    sub v25.4s, v13.4s, v12.4s
    adcs x13, x13, x4
    ubfx x4, x10, #29, #28
    stp q24, q25, [x30, #224]
    ldp x6, x11, [x1, #320]
    sub v24.4s, v11.4s, v10.4s
    ldp x5, x17, [x2, #336]
    sub x5, x5, x6
    sub v25.4s, v15.4s, v14.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    stp q24, q25, [x30, #512]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v24.4s, v10.4s, v8.4s
    bfi x6, x8, #29, #28
    add x21, x6, x9, asr #28
    sub v25.4s, v14.4s, v12.4s
    ldp x6, x12, [x1, #336]
    sub x5, x17, x6
    stp q24, q25, [x30, #800]
    add x6, x6, x11, lsl #1
    sub v24.4s, v11.4s, v9.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    sub v25.4s, v15.4s, v13.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    str q24, [x30, #1088]
    add x22, x6, x8, asr #28
    ldr w1, [x29], #4
    str q25, [x30, #1104]
    add x2, x16, x1, lsr #16
    add x1, x16, w1, uxth
    sub v8.4s, v17.4s, v16.4s
    ldp x6, x11, [x1, #-16]
    ldp x5, x17, [x2, #0]
    str q8, [x26, #48]
    sub x5, x5, x6
    sub v9.4s, v19.4s, v18.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    str q9, [x26, #192]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v10.4s, v18.4s, v16.4s
    bfi x6, x8, #29, #28
    add x23, x6, x9, asr #28
    str q10, [x26, #336]
    ldp x6, x12, [x1, #0]
    sub x5, x17, x6
    sub v11.4s, v19.4s, v17.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    str q11, [x26, #480]
    add x9, x5, x6, asr #29
    sub v24.4s, v9.4s, v8.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    str q24, [x26, #624]
    add x24, x6, x8, asr #28
    add x10, x21, x10, asr #57
    sub v8.4s, v21.4s, v20.4s
    orr x4, x4, x10, lsl #28
    adcs x15, x15, x4
    str q8, [x26, #768]
    stp x13, x15, [x0, #416]
    ldp x13, x15, [x0, #432]
    sub v9.4s, v23.4s, v22.4s
    ubfx x4, x10, #36, #21
    add x10, x22, x10, asr #57
    str q9, [x26, #912]
    orr x4, x4, x10, lsl #21
    sub v10.4s, v22.4s, v20.4s
    adcs x13, x13, x4
    ubfx x4, x10, #43, #14
    str q10, [x26, #1056]
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #14
    sub v11.4s, v23.4s, v21.4s
    adcs x15, x15, x4
    stp x13, x15, [x0, #432]
    str q11, [x26, #1200]
    ldr x13, [x0, #448]
    ubfx x4, x10, #50, #7
    sub v24.4s, v9.4s, v8.4s
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #7
    str q24, [x26, #1344]
    adcs x13, x13, x4
    str x13, [x0, #448]
    add x0, x0, #456
    adr x5, .Lcompact_outer_offsets+12
    sub x5, x29, x5
    cbnz x5, .Lpositive_outer_tail
    add x3, x3, #64
    add x26, x26, #64
    add x7, x7, #64
    add x19, x19, #64
    add x30, x30, #128
    fmov x14, d26
    b .Lpositive_outer_tile
.Lpositive_outer_tail:
    ldr q16, [x7, #64]
    ldp x13, x15, [x0, #0]
    ldr q24, [x19, #64]
    ldr w1, [x29], #4
    add x2, x16, x1, lsr #16
    add v16.4s, v16.4s, v24.4s
    add x1, x16, w1, uxth
    ldp x6, x11, [x1, #-128]
    srshl v8.4s, v16.4s, v30.4s
    ldp x5, x17, [x2, #0]
    sub x5, x5, x6
    ext v25.16b, v0.16b, v8.16b, #12
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add v16.4s, v16.4s, v25.4s
    add x8, x5, x6, asr #29
    mls v16.4s, v8.4s, v31.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    str q16, [x3, #64]
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #-112]
    ldr q17, [x7, #208]
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    ldr q24, [x19, #208]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    add v17.4s, v17.4s, v24.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    srshl v9.4s, v17.4s, v30.4s
    add x22, x6, x8, asr #28
    ext v25.16b, v1.16b, v9.16b, #12
    ldp x6, x11, [x1, #-96]
    ldp x5, x17, [x2, #16]
    add v17.4s, v17.4s, v25.4s
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    mls v17.4s, v9.4s, v31.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    str q17, [x3, #208]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    ldr q18, [x7, #352]
    add x23, x6, x9, asr #28
    ldp x6, x12, [x1, #-80]
    ldr q24, [x19, #352]
    sub x5, x17, x6
    add v18.4s, v18.4s, v24.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    srshl v10.4s, v18.4s, v30.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    ext v25.16b, v2.16b, v10.16b, #12
    bfi x6, x9, #29, #28
    add x24, x6, x8, asr #28
    add v18.4s, v18.4s, v25.4s
    add x10, x21, x10, asr #57
    and x4, x10, #0x1ffffffffffffff
    mls v18.4s, v10.4s, v31.4s
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #57
    str q18, [x3, #352]
    adcs x13, x13, x4
    ldr q19, [x7, #496]
    ubfx x4, x10, #7, #50
    add x10, x23, x10, asr #57
    ldr q24, [x19, #496]
    orr x4, x4, x10, lsl #50
    adcs x15, x15, x4
    add v19.4s, v19.4s, v24.4s
    stp x13, x15, [x0, #0]
    ldp x13, x15, [x0, #16]
    srshl v11.4s, v19.4s, v30.4s
    ubfx x4, x10, #14, #43
    add x10, x24, x10, asr #57
    ext v25.16b, v3.16b, v11.16b, #12
    orr x4, x4, x10, lsl #43
    adcs x13, x13, x4
    add v19.4s, v19.4s, v25.4s
    ubfx x4, x10, #21, #36
    mls v19.4s, v11.4s, v31.4s
    ldp x6, x11, [x1, #-64]
    ldp x5, x17, [x2, #32]
    str q19, [x3, #496]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    ldr q20, [x7, #640]
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    ldr q24, [x19, #640]
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    add v20.4s, v20.4s, v24.4s
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #-48]
    srshl v12.4s, v20.4s, v30.4s
    sub x5, x17, x6
    ext v25.16b, v4.16b, v12.16b, #12
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    add v20.4s, v20.4s, v25.4s
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    mls v20.4s, v12.4s, v31.4s
    bfi x6, x9, #29, #28
    add x22, x6, x8, asr #28
    str q20, [x3, #640]
    ldp x6, x11, [x1, #-32]
    ldp x5, x17, [x2, #48]
    ldr q21, [x7, #784]
    sub x5, x5, x6
    ldr q24, [x19, #784]
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    add v21.4s, v21.4s, v24.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    srshl v13.4s, v21.4s, v30.4s
    bfi x6, x8, #29, #28
    add x23, x6, x9, asr #28
    ext v25.16b, v5.16b, v13.16b, #12
    ldp x6, x12, [x1, #-16]
    sub x5, x17, x6
    add v21.4s, v21.4s, v25.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    mls v21.4s, v13.4s, v31.4s
    add x9, x5, x6, asr #29
    str q21, [x3, #784]
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    ldr q22, [x7, #928]
    add x24, x6, x8, asr #28
    add x10, x21, x10, asr #57
    ldr q24, [x19, #928]
    orr x4, x4, x10, lsl #36
    adcs x15, x15, x4
    add v22.4s, v22.4s, v24.4s
    stp x13, x15, [x0, #16]
    ldp x13, x15, [x0, #32]
    srshl v14.4s, v22.4s, v30.4s
    ubfx x4, x10, #28, #29
    add x10, x22, x10, asr #57
    ext v25.16b, v6.16b, v14.16b, #12
    orr x4, x4, x10, lsl #29
    add v22.4s, v22.4s, v25.4s
    adcs x13, x13, x4
    ubfx x4, x10, #35, #22
    mls v22.4s, v14.4s, v31.4s
    add x10, x23, x10, asr #57
    orr x4, x4, x10, lsl #22
    str q22, [x3, #928]
    adcs x15, x15, x4
    stp x13, x15, [x0, #32]
    ldr q23, [x7, #1072]
    ldp x13, x15, [x0, #48]
    ubfx x4, x10, #42, #15
    ldr q24, [x19, #1072]
    add x10, x24, x10, asr #57
    orr x4, x4, x10, lsl #15
    add v23.4s, v23.4s, v24.4s
    adcs x13, x13, x4
    srshl v15.4s, v23.4s, v30.4s
    ubfx x4, x10, #49, #8
    ldp x6, x11, [x1, #0]
    ext v25.16b, v7.16b, v15.16b, #12
    ldp x5, x17, [x2, #64]
    sub x5, x5, x6
    add v23.4s, v23.4s, v25.4s
    add x6, x6, x12, lsl #1
    sub x5, x5, x11
    mls v23.4s, v15.4s, v31.4s
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q23, [x3, #1072]
    bfi x6, x8, #29, #28
    add x21, x6, x9, asr #28
    trn1 v24.2d, v16.2d, v20.2d
    ldp x6, x12, [x1, #16]
    trn2 v25.2d, v16.2d, v20.2d
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    sub v4.4s, v25.4s, v24.4s
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    addp v0.4s, v16.4s, v20.4s
    and x6, x6, #0x1fffffff
    bfi x6, x9, #29, #28
    stp q0, q4, [x30, #-896]
    add x22, x6, x8, asr #28
    ldp x6, x11, [x1, #32]
    trn1 v24.2d, v17.2d, v21.2d
    ldp x5, x17, [x2, #80]
    sub x5, x5, x6
    trn2 v25.2d, v17.2d, v21.2d
    add x6, x6, x12, lsl #1
    sub v5.4s, v25.4s, v24.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    addp v1.4s, v17.4s, v21.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    stp q1, q5, [x30, #-608]
    add x23, x6, x9, asr #28
    ldp x6, x12, [x1, #48]
    trn1 v24.2d, v18.2d, v22.2d
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    trn2 v25.2d, v18.2d, v22.2d
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    sub v6.4s, v25.4s, v24.4s
    and x6, x6, #0x1fffffff
    addp v2.4s, v18.4s, v22.4s
    bfi x6, x9, #29, #28
    add x24, x6, x8, asr #28
    stp q2, q6, [x30, #-320]
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #8
    trn1 v24.2d, v19.2d, v23.2d
    adcs x15, x15, x4
    stp x13, x15, [x0, #48]
    trn2 v25.2d, v19.2d, v23.2d
    ldp x13, x15, [x0, #64]
    ubfx x4, x10, #56, #1
    sub v7.4s, v25.4s, v24.4s
    add x10, x22, x10, asr #57
    addp v3.4s, v19.4s, v23.4s
    bfi x4, x10, #1, #57
    add x10, x23, x10, asr #57
    stp q3, q7, [x30, #-32]
    orr x4, x4, x10, lsl #58
    adcs x13, x13, x4
    sub v24.4s, v1.4s, v0.4s
    ubfx x4, x10, #6, #51
    add x10, x24, x10, asr #57
    sub v25.4s, v5.4s, v4.4s
    orr x4, x4, x10, lsl #51
    adcs x15, x15, x4
    stp q24, q25, [x30, #256]
    stp x13, x15, [x0, #64]
    ldp x13, x15, [x0, #80]
    sub v24.4s, v3.4s, v2.4s
    ubfx x4, x10, #13, #44
    sub v25.4s, v7.4s, v6.4s
    ldp x6, x11, [x1, #64]
    ldp x5, x17, [x2, #96]
    stp q24, q25, [x30, #544]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub v24.4s, v2.4s, v0.4s
    sub x5, x5, x11
    add x8, x5, x6, asr #29
    sub v25.4s, v6.4s, v4.4s
    and x6, x6, #0x1fffffff
    bfi x6, x8, #29, #28
    stp q24, q25, [x30, #832]
    add x21, x6, x9, asr #28
    ldp x6, x12, [x1, #80]
    sub v24.4s, v3.4s, v1.4s
    sub x5, x17, x6
    sub v25.4s, v7.4s, v5.4s
    add x6, x6, x11, lsl #1
    sub x5, x5, x12
    str q24, [x30, #1120]
    add x9, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    str q25, [x30, #1136]
    bfi x6, x9, #29, #28
    add x22, x6, x8, asr #28
    sub v0.4s, v17.4s, v16.4s
    ldp x6, x11, [x1, #96]
    ldp x5, x17, [x2, #112]
    str q0, [x26, #64]
    sub x5, x5, x6
    add x6, x6, x12, lsl #1
    sub v1.4s, v19.4s, v18.4s
    sub x5, x5, x11
    str q1, [x26, #208]
    add x8, x5, x6, asr #29
    and x6, x6, #0x1fffffff
    sub v2.4s, v18.4s, v16.4s
    bfi x6, x8, #29, #28
    add x23, x6, x9, asr #28
    str q2, [x26, #352]
    mov x6, xzr
    mov x12, xzr
    sub v3.4s, v19.4s, v17.4s
    sub x5, x17, x6
    add x6, x6, x11, lsl #1
    str q3, [x26, #496]
    sub x5, x5, x12
    add x9, x5, x6, asr #29
    sub v24.4s, v1.4s, v0.4s
    and x6, x6, #0x1fffffff
    str q24, [x26, #640]
    bfi x6, x9, #29, #28
    add x24, x6, x8, asr #28
    sub v0.4s, v21.4s, v20.4s
    add x10, x21, x10, asr #57
    orr x4, x4, x10, lsl #44
    str q0, [x26, #784]
    adcs x13, x13, x4
    ubfx x4, x10, #20, #37
    sub v1.4s, v23.4s, v22.4s
    add x10, x22, x10, asr #57
    orr x4, x4, x10, lsl #37
    str q1, [x26, #928]
    adcs x15, x15, x4
    stp x13, x15, [x0, #80]
    sub v2.4s, v22.4s, v20.4s
    ldp x13, x15, [x0, #96]
    str q2, [x26, #1072]
    ubfx x4, x10, #27, #30
    add x10, x23, x10, asr #57
    sub v3.4s, v23.4s, v21.4s
    orr x4, x4, x10, lsl #30
    adcs x13, x13, x4
    str q3, [x26, #1216]
    ubfx x4, x10, #34, #23
    add x10, x24, x10, asr #57
    sub v24.4s, v1.4s, v0.4s
    orr x4, x4, x10, lsl #23
    adcs x15, x15, x4
    str q24, [x26, #1360]
    stp x13, x15, [x0, #96]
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

.section .note.GNU-stack,"",%progbits
