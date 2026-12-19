// @id: mull_6144bits__17
// @tags: radix57, ternary, karatsuba, mixed-parity, short9, signed-carry
// @parent: mull_6144bits__11
// @note: Form K0 in the remaining 14 SIMD registers, then accumulate five S panels while E/O advances.
// @wide-recipe: balanced-grid m4-first-panel-3097-stride3-890-circuit-0-0-lanes-79-0-0-0-parallel-0-local-288-0-live-3-4097-2-1-edges-braid-8-0-edges-pack-3108-0-0-edges-center-0-duo-3-2-4-cube-3-trn-0-2-1
// @region-live-gprs: x3, x4, x5, x6, x7, x8, x9, x10, x11, x12, x13, x14, x15
// Child archive: mull/8192bits/opt/__49.opt.9934f295bd350ece.s; SHA-256: 9934f295bd350ece7b1bb80e6f356ae70affc6385992099b7328ac53fa17ee05
// Child archive: mull/8192bits/opt/__27.opt.9e9f2de06e846567.s; SHA-256: 9e9f2de06e846567738e94d6c56d28638800c502da18c4b11ca2d369712aaf4b

.text
.p2align 6
.global mul6144
.type mul6144, %function
mul6144:
    stp x19, x20, [sp, #-160]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
    stp x0, x30, [sp, #80]
    stp d8, d9, [sp, #96]
    stp d10, d11, [sp, #112]
    stp d12, d13, [sp, #128]
    stp d14, d15, [sp, #144]
    sub sp, sp, #4, lsl #12
    sub sp, sp, #4064
    add x0, sp, #2, lsl #12
    add x0, x0, #2464
    add x4, x0, #288
    add x5, x4, #864
    add x6, x5, #864
    add x7, x6, #864
    add x8, x7, #864
    add x9, x8, #864
    add x10, x1, #256
    add x11, x2, #256
    add x12, x1, #512
    add x13, x2, #512
    adr x3, .Linterleaved_shifts
    ldp q20, q21, [x3, #0]
    ldp q22, q23, [x3, #32]
    ldp q24, q25, [x3, #64]
    ldp q26, q27, [x3, #96]
    movi v30.2d, #0
    ldr q31, [x3, #128]
    ldr q28, [x3, #144]
    ldur q12, [x1, #0]
    ext v13.16b, v30.16b, v12.16b, #12
    ushl v14.4s, v12.4s, v20.4s
    ushl v15.4s, v13.4s, v21.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v0.4s, v14.4s, v31.4s
    ldur q12, [x2, #0]
    ext v13.16b, v30.16b, v12.16b, #12
    ushl v14.4s, v12.4s, v20.4s
    ushl v15.4s, v13.4s, v21.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v1.4s, v14.4s, v31.4s
    ldur x14, [x1, #128]
    ldur x15, [x1, #136]
    lsl x16, x14, #5
    extr x17, x15, x14, #52
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d2, x16
    mov v2.d[1], x17
    srshl v2.4s, v2.4s, v31.4s
    ldur q12, [x2, #128]
    ext v13.16b, v30.16b, v12.16b, #12
    ushl v14.4s, v12.4s, v22.4s
    ushl v15.4s, v13.4s, v23.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v3.4s, v14.4s, v31.4s
    ldur q12, [x1, #255]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v24.4s
    ushl v15.4s, v13.4s, v25.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v4.4s, v14.4s, v31.4s
    ldur x14, [x2, #255]
    ldur x15, [x11, #7]
    extr x16, x15, x14, #5
    extr x17, x15, x14, #62
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d5, x16
    mov v5.d[1], x17
    srshl v5.4s, v5.4s, v31.4s
    ldur q12, [x10, #127]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v26.4s
    ushl v15.4s, v13.4s, v27.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v6.4s, v14.4s, v31.4s
    ldur q12, [x11, #127]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v26.4s
    ushl v15.4s, v13.4s, v27.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v7.4s, v14.4s, v31.4s
    ldur q12, [x12, #1]
    ldur q13, [x10, #253]
    ushl v14.4s, v12.4s, v20.4s
    ushl v15.4s, v13.4s, v21.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v8.4s, v14.4s, v31.4s
    ldur q12, [x13, #1]
    ldur q13, [x11, #253]
    ushl v14.4s, v12.4s, v20.4s
    ushl v15.4s, v13.4s, v21.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v9.4s, v14.4s, v31.4s
    ldur x14, [x12, #129]
    ldur x15, [x12, #137]
    lsl x16, x14, #5
    extr x17, x15, x14, #52
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d10, x16
    mov v10.d[1], x17
    srshl v10.4s, v10.4s, v31.4s
    ldur x14, [x13, #129]
    ldur x15, [x13, #137]
    lsl x16, x14, #5
    extr x17, x15, x14, #52
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d11, x16
    mov v11.d[1], x17
    srshl v11.4s, v11.4s, v31.4s
    stp q0, q1, [x4, #-288]
    stp q6, q7, [x4, #0]
    sub v16.4s, v6.4s, v0.4s
    sub v17.4s, v7.4s, v1.4s
    stp q16, q17, [x4, #288]
    stp q2, q3, [x5, #-288]
    stp q8, q9, [x5, #0]
    sub v16.4s, v8.4s, v2.4s
    sub v17.4s, v9.4s, v3.4s
    stp q16, q17, [x5, #288]
    stp q4, q5, [x6, #-288]
    stp q10, q11, [x6, #0]
    sub v16.4s, v10.4s, v4.4s
    sub v17.4s, v11.4s, v5.4s
    stp q16, q17, [x6, #288]
    sub v12.4s, v2.4s, v0.4s
    sub v13.4s, v3.4s, v1.4s
    sub v14.4s, v8.4s, v6.4s
    sub v15.4s, v9.4s, v7.4s
    srshr v18.4s, v12.4s, #29
    srshr v19.4s, v13.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v12.4s, v18.4s, v28.4s
    mls v13.4s, v19.4s, v28.4s
    srshr v18.4s, v14.4s, #29
    srshr v19.4s, v15.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v14.4s, v18.4s, v28.4s
    mls v15.4s, v19.4s, v28.4s
    stp q12, q13, [x7, #-288]
    stp q14, q15, [x7, #0]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x7, #288]
    sub v12.4s, v4.4s, v2.4s
    sub v13.4s, v5.4s, v3.4s
    sub v14.4s, v10.4s, v8.4s
    sub v15.4s, v11.4s, v9.4s
    srshr v18.4s, v12.4s, #29
    srshr v19.4s, v13.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v12.4s, v18.4s, v28.4s
    mls v13.4s, v19.4s, v28.4s
    srshr v18.4s, v14.4s, #29
    srshr v19.4s, v15.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v14.4s, v18.4s, v28.4s
    mls v15.4s, v19.4s, v28.4s
    stp q12, q13, [x8, #-288]
    stp q14, q15, [x8, #0]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x8, #288]
    sub v12.4s, v4.4s, v0.4s
    sub v13.4s, v5.4s, v1.4s
    sub v14.4s, v10.4s, v6.4s
    sub v15.4s, v11.4s, v7.4s
    uzp1 v18.4s, v12.4s, v13.4s
    uzp1 v19.4s, v14.4s, v15.4s
    sub v16.4s, v18.4s, v19.4s
    abs v18.4s, v18.4s
    abs v19.4s, v19.4s
    srshr v16.4s, v16.4s, #30
    cmge v18.4s, v18.4s, v19.4s
    and v19.16b, v18.16b, v16.16b
    sub v18.4s, v19.4s, v16.4s
    zip1 v17.4s, v19.4s, v19.4s
    zip2 v29.4s, v19.4s, v19.4s
    mls v12.4s, v17.4s, v28.4s
    mls v13.4s, v29.4s, v28.4s
    zip1 v17.4s, v18.4s, v18.4s
    zip2 v29.4s, v18.4s, v18.4s
    mls v14.4s, v17.4s, v28.4s
    mls v15.4s, v29.4s, v28.4s
    stp q12, q13, [x9, #-288]
    stp q14, q15, [x9, #0]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x9, #288]
    ldur q12, [x1, #14]
    ext v13.16b, v30.16b, v12.16b, #12
    ushl v14.4s, v12.4s, v22.4s
    ushl v15.4s, v13.4s, v23.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v0.4s, v14.4s, v31.4s
    ldur q12, [x2, #14]
    ext v13.16b, v30.16b, v12.16b, #12
    ushl v14.4s, v12.4s, v22.4s
    ushl v15.4s, v13.4s, v23.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v1.4s, v14.4s, v31.4s
    ldur x14, [x1, #141]
    ldur x15, [x1, #149]
    extr x16, x15, x14, #5
    extr x17, x15, x14, #62
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d2, x16
    mov v2.d[1], x17
    srshl v2.4s, v2.4s, v31.4s
    ldur q12, [x2, #141]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v24.4s
    ushl v15.4s, v13.4s, v25.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v3.4s, v14.4s, v31.4s
    ldur q12, [x10, #13]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v26.4s
    ushl v15.4s, v13.4s, v27.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v4.4s, v14.4s, v31.4s
    ldur x14, [x11, #13]
    ldur x15, [x11, #21]
    extr x16, x15, x14, #7
    bfxil x16, x16, #4, #32
    bfxil x15, x15, #4, #32
    fmov d5, x16
    mov v5.d[1], x15
    srshl v5.4s, v5.4s, v31.4s
    ldur q12, [x10, #143]
    ldur q13, [x10, #139]
    ushl v14.4s, v12.4s, v20.4s
    ushl v15.4s, v13.4s, v21.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v6.4s, v14.4s, v31.4s
    ldur q12, [x11, #143]
    ldur q13, [x11, #139]
    ushl v14.4s, v12.4s, v20.4s
    ushl v15.4s, v13.4s, v21.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v7.4s, v14.4s, v31.4s
    ldur q12, [x12, #15]
    ext v13.16b, v30.16b, v12.16b, #12
    ushl v14.4s, v12.4s, v22.4s
    ushl v15.4s, v13.4s, v23.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v8.4s, v14.4s, v31.4s
    ldur q12, [x13, #15]
    ext v13.16b, v30.16b, v12.16b, #12
    ushl v14.4s, v12.4s, v22.4s
    ushl v15.4s, v13.4s, v23.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v9.4s, v14.4s, v31.4s
    ldur x14, [x12, #142]
    ldur x15, [x12, #150]
    extr x16, x15, x14, #5
    extr x17, x15, x14, #62
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d10, x16
    mov v10.d[1], x17
    srshl v10.4s, v10.4s, v31.4s
    ldur x14, [x13, #142]
    ldur x15, [x13, #150]
    extr x16, x15, x14, #5
    extr x17, x15, x14, #62
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d11, x16
    mov v11.d[1], x17
    srshl v11.4s, v11.4s, v31.4s
    stp q0, q1, [x4, #-256]
    stp q6, q7, [x4, #32]
    sub v16.4s, v6.4s, v0.4s
    sub v17.4s, v7.4s, v1.4s
    stp q16, q17, [x4, #320]
    stp q2, q3, [x5, #-256]
    stp q8, q9, [x5, #32]
    sub v16.4s, v8.4s, v2.4s
    sub v17.4s, v9.4s, v3.4s
    stp q16, q17, [x5, #320]
    stp q4, q5, [x6, #-256]
    stp q10, q11, [x6, #32]
    sub v16.4s, v10.4s, v4.4s
    sub v17.4s, v11.4s, v5.4s
    stp q16, q17, [x6, #320]
    sub v12.4s, v2.4s, v0.4s
    sub v13.4s, v3.4s, v1.4s
    sub v14.4s, v8.4s, v6.4s
    sub v15.4s, v9.4s, v7.4s
    srshr v18.4s, v12.4s, #29
    srshr v19.4s, v13.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v12.4s, v18.4s, v28.4s
    mls v13.4s, v19.4s, v28.4s
    srshr v18.4s, v14.4s, #29
    srshr v19.4s, v15.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v14.4s, v18.4s, v28.4s
    mls v15.4s, v19.4s, v28.4s
    stp q12, q13, [x7, #-256]
    stp q14, q15, [x7, #32]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x7, #320]
    sub v12.4s, v4.4s, v2.4s
    sub v13.4s, v5.4s, v3.4s
    sub v14.4s, v10.4s, v8.4s
    sub v15.4s, v11.4s, v9.4s
    srshr v18.4s, v12.4s, #29
    srshr v19.4s, v13.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v12.4s, v18.4s, v28.4s
    mls v13.4s, v19.4s, v28.4s
    srshr v18.4s, v14.4s, #29
    srshr v19.4s, v15.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v14.4s, v18.4s, v28.4s
    mls v15.4s, v19.4s, v28.4s
    stp q12, q13, [x8, #-256]
    stp q14, q15, [x8, #32]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x8, #320]
    sub v12.4s, v4.4s, v0.4s
    sub v13.4s, v5.4s, v1.4s
    sub v14.4s, v10.4s, v6.4s
    sub v15.4s, v11.4s, v7.4s
    uzp1 v18.4s, v12.4s, v13.4s
    uzp1 v19.4s, v14.4s, v15.4s
    sub v16.4s, v18.4s, v19.4s
    abs v18.4s, v18.4s
    abs v19.4s, v19.4s
    srshr v16.4s, v16.4s, #30
    cmge v18.4s, v18.4s, v19.4s
    and v19.16b, v18.16b, v16.16b
    sub v18.4s, v19.4s, v16.4s
    zip1 v17.4s, v19.4s, v19.4s
    zip2 v29.4s, v19.4s, v19.4s
    mls v12.4s, v17.4s, v28.4s
    mls v13.4s, v29.4s, v28.4s
    zip1 v17.4s, v18.4s, v18.4s
    zip2 v29.4s, v18.4s, v18.4s
    mls v14.4s, v17.4s, v28.4s
    mls v15.4s, v29.4s, v28.4s
    stp q12, q13, [x9, #-256]
    stp q14, q15, [x9, #32]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x9, #320]
    ldur q12, [x1, #27]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v24.4s
    ushl v15.4s, v13.4s, v25.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v0.4s, v14.4s, v31.4s
    ldur q12, [x2, #27]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v24.4s
    ushl v15.4s, v13.4s, v25.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v1.4s, v14.4s, v31.4s
    ldur x14, [x1, #155]
    ldur x15, [x1, #163]
    extr x16, x15, x14, #7
    bfxil x16, x16, #4, #32
    bfxil x15, x15, #4, #32
    fmov d2, x16
    mov v2.d[1], x15
    srshl v2.4s, v2.4s, v31.4s
    ldur q12, [x2, #155]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v26.4s
    ushl v15.4s, v13.4s, v27.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v3.4s, v14.4s, v31.4s
    ldur q12, [x10, #29]
    ldur q13, [x10, #25]
    ushl v14.4s, v12.4s, v20.4s
    ushl v15.4s, v13.4s, v21.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v4.4s, v14.4s, v31.4s
    ldur x14, [x11, #28]
    ldur x15, [x11, #36]
    extr x16, x15, x14, #1
    extr x17, x15, x14, #58
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d5, x16
    mov v5.d[1], x17
    srshl v5.4s, v5.4s, v31.4s
    ldur q12, [x10, #157]
    ext v13.16b, v30.16b, v12.16b, #12
    ushl v14.4s, v12.4s, v22.4s
    ushl v15.4s, v13.4s, v23.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v6.4s, v14.4s, v31.4s
    ldur q12, [x11, #157]
    ext v13.16b, v30.16b, v12.16b, #12
    ushl v14.4s, v12.4s, v22.4s
    ushl v15.4s, v13.4s, v23.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v7.4s, v14.4s, v31.4s
    ldur q12, [x12, #28]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v24.4s
    ushl v15.4s, v13.4s, v25.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v8.4s, v14.4s, v31.4s
    ldur q12, [x13, #28]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v24.4s
    ushl v15.4s, v13.4s, v25.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v9.4s, v14.4s, v31.4s
    ldur x14, [x12, #156]
    ldur x15, [x12, #164]
    extr x16, x15, x14, #7
    bfxil x16, x16, #4, #32
    bfxil x15, x15, #4, #32
    fmov d10, x16
    mov v10.d[1], x15
    srshl v10.4s, v10.4s, v31.4s
    ldur x14, [x13, #156]
    ldur x15, [x13, #164]
    extr x16, x15, x14, #7
    bfxil x16, x16, #4, #32
    bfxil x15, x15, #4, #32
    fmov d11, x16
    mov v11.d[1], x15
    srshl v11.4s, v11.4s, v31.4s
    stp q0, q1, [x4, #-224]
    stp q6, q7, [x4, #64]
    sub v16.4s, v6.4s, v0.4s
    sub v17.4s, v7.4s, v1.4s
    stp q16, q17, [x4, #352]
    stp q2, q3, [x5, #-224]
    stp q8, q9, [x5, #64]
    sub v16.4s, v8.4s, v2.4s
    sub v17.4s, v9.4s, v3.4s
    stp q16, q17, [x5, #352]
    stp q4, q5, [x6, #-224]
    stp q10, q11, [x6, #64]
    sub v16.4s, v10.4s, v4.4s
    sub v17.4s, v11.4s, v5.4s
    stp q16, q17, [x6, #352]
    sub v12.4s, v2.4s, v0.4s
    sub v13.4s, v3.4s, v1.4s
    sub v14.4s, v8.4s, v6.4s
    sub v15.4s, v9.4s, v7.4s
    srshr v18.4s, v12.4s, #29
    srshr v19.4s, v13.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v12.4s, v18.4s, v28.4s
    mls v13.4s, v19.4s, v28.4s
    srshr v18.4s, v14.4s, #29
    srshr v19.4s, v15.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v14.4s, v18.4s, v28.4s
    mls v15.4s, v19.4s, v28.4s
    stp q12, q13, [x7, #-224]
    stp q14, q15, [x7, #64]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x7, #352]
    sub v12.4s, v4.4s, v2.4s
    sub v13.4s, v5.4s, v3.4s
    sub v14.4s, v10.4s, v8.4s
    sub v15.4s, v11.4s, v9.4s
    srshr v18.4s, v12.4s, #29
    srshr v19.4s, v13.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v12.4s, v18.4s, v28.4s
    mls v13.4s, v19.4s, v28.4s
    srshr v18.4s, v14.4s, #29
    srshr v19.4s, v15.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v14.4s, v18.4s, v28.4s
    mls v15.4s, v19.4s, v28.4s
    stp q12, q13, [x8, #-224]
    stp q14, q15, [x8, #64]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x8, #352]
    sub v12.4s, v4.4s, v0.4s
    sub v13.4s, v5.4s, v1.4s
    sub v14.4s, v10.4s, v6.4s
    sub v15.4s, v11.4s, v7.4s
    uzp1 v18.4s, v12.4s, v13.4s
    uzp1 v19.4s, v14.4s, v15.4s
    sub v16.4s, v18.4s, v19.4s
    abs v18.4s, v18.4s
    abs v19.4s, v19.4s
    srshr v16.4s, v16.4s, #30
    cmge v18.4s, v18.4s, v19.4s
    and v19.16b, v18.16b, v16.16b
    sub v18.4s, v19.4s, v16.4s
    zip1 v17.4s, v19.4s, v19.4s
    zip2 v29.4s, v19.4s, v19.4s
    mls v12.4s, v17.4s, v28.4s
    mls v13.4s, v29.4s, v28.4s
    zip1 v17.4s, v18.4s, v18.4s
    zip2 v29.4s, v18.4s, v18.4s
    mls v14.4s, v17.4s, v28.4s
    mls v15.4s, v29.4s, v28.4s
    stp q12, q13, [x9, #-224]
    stp q14, q15, [x9, #64]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x9, #352]
    ldur q12, [x1, #41]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v26.4s
    ushl v15.4s, v13.4s, v27.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v0.4s, v14.4s, v31.4s
    ldur q12, [x2, #41]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v26.4s
    ushl v15.4s, v13.4s, v27.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v1.4s, v14.4s, v31.4s
    ldur x14, [x1, #170]
    ldur x15, [x1, #178]
    extr x16, x15, x14, #1
    extr x17, x15, x14, #58
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d2, x16
    mov v2.d[1], x17
    srshl v2.4s, v2.4s, v31.4s
    ldur q12, [x2, #171]
    ldur q13, [x2, #167]
    ushl v14.4s, v12.4s, v20.4s
    ushl v15.4s, v13.4s, v21.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v3.4s, v14.4s, v31.4s
    ldur q12, [x10, #43]
    ext v13.16b, v30.16b, v12.16b, #12
    ushl v14.4s, v12.4s, v22.4s
    ushl v15.4s, v13.4s, v23.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v4.4s, v14.4s, v31.4s
    ldur x14, [x11, #43]
    ldur x15, [x11, #51]
    lsl x16, x14, #5
    extr x17, x15, x14, #52
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d5, x16
    mov v5.d[1], x17
    srshl v5.4s, v5.4s, v31.4s
    ldur q12, [x10, #170]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v24.4s
    ushl v15.4s, v13.4s, v25.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v6.4s, v14.4s, v31.4s
    ldur q12, [x11, #170]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v24.4s
    ushl v15.4s, v13.4s, v25.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v7.4s, v14.4s, v31.4s
    ldur q12, [x12, #42]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v26.4s
    ushl v15.4s, v13.4s, v27.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v8.4s, v14.4s, v31.4s
    ldur q12, [x13, #42]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v26.4s
    ushl v15.4s, v13.4s, v27.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v9.4s, v14.4s, v31.4s
    ldur x14, [x12, #171]
    ldur x15, [x12, #179]
    extr x16, x15, x14, #1
    extr x17, x15, x14, #58
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d10, x16
    mov v10.d[1], x17
    srshl v10.4s, v10.4s, v31.4s
    ldur x14, [x13, #171]
    ldur x15, [x13, #179]
    extr x16, x15, x14, #1
    extr x17, x15, x14, #58
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d11, x16
    mov v11.d[1], x17
    srshl v11.4s, v11.4s, v31.4s
    stp q0, q1, [x4, #-192]
    stp q6, q7, [x4, #96]
    sub v16.4s, v6.4s, v0.4s
    sub v17.4s, v7.4s, v1.4s
    stp q16, q17, [x4, #384]
    stp q2, q3, [x5, #-192]
    stp q8, q9, [x5, #96]
    sub v16.4s, v8.4s, v2.4s
    sub v17.4s, v9.4s, v3.4s
    stp q16, q17, [x5, #384]
    stp q4, q5, [x6, #-192]
    stp q10, q11, [x6, #96]
    sub v16.4s, v10.4s, v4.4s
    sub v17.4s, v11.4s, v5.4s
    stp q16, q17, [x6, #384]
    sub v12.4s, v2.4s, v0.4s
    sub v13.4s, v3.4s, v1.4s
    sub v14.4s, v8.4s, v6.4s
    sub v15.4s, v9.4s, v7.4s
    srshr v18.4s, v12.4s, #29
    srshr v19.4s, v13.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v12.4s, v18.4s, v28.4s
    mls v13.4s, v19.4s, v28.4s
    srshr v18.4s, v14.4s, #29
    srshr v19.4s, v15.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v14.4s, v18.4s, v28.4s
    mls v15.4s, v19.4s, v28.4s
    stp q12, q13, [x7, #-192]
    stp q14, q15, [x7, #96]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x7, #384]
    sub v12.4s, v4.4s, v2.4s
    sub v13.4s, v5.4s, v3.4s
    sub v14.4s, v10.4s, v8.4s
    sub v15.4s, v11.4s, v9.4s
    srshr v18.4s, v12.4s, #29
    srshr v19.4s, v13.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v12.4s, v18.4s, v28.4s
    mls v13.4s, v19.4s, v28.4s
    srshr v18.4s, v14.4s, #29
    srshr v19.4s, v15.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v14.4s, v18.4s, v28.4s
    mls v15.4s, v19.4s, v28.4s
    stp q12, q13, [x8, #-192]
    stp q14, q15, [x8, #96]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x8, #384]
    sub v12.4s, v4.4s, v0.4s
    sub v13.4s, v5.4s, v1.4s
    sub v14.4s, v10.4s, v6.4s
    sub v15.4s, v11.4s, v7.4s
    uzp1 v18.4s, v12.4s, v13.4s
    uzp1 v19.4s, v14.4s, v15.4s
    sub v16.4s, v18.4s, v19.4s
    abs v18.4s, v18.4s
    abs v19.4s, v19.4s
    srshr v16.4s, v16.4s, #30
    cmge v18.4s, v18.4s, v19.4s
    and v19.16b, v18.16b, v16.16b
    sub v18.4s, v19.4s, v16.4s
    zip1 v17.4s, v19.4s, v19.4s
    zip2 v29.4s, v19.4s, v19.4s
    mls v12.4s, v17.4s, v28.4s
    mls v13.4s, v29.4s, v28.4s
    zip1 v17.4s, v18.4s, v18.4s
    zip2 v29.4s, v18.4s, v18.4s
    mls v14.4s, v17.4s, v28.4s
    mls v15.4s, v29.4s, v28.4s
    stp q12, q13, [x9, #-192]
    stp q14, q15, [x9, #96]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x9, #384]
    ldur q12, [x1, #57]
    ldur q13, [x1, #53]
    ushl v14.4s, v12.4s, v20.4s
    ushl v15.4s, v13.4s, v21.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v0.4s, v14.4s, v31.4s
    ldur q12, [x2, #57]
    ldur q13, [x2, #53]
    ushl v14.4s, v12.4s, v20.4s
    ushl v15.4s, v13.4s, v21.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v1.4s, v14.4s, v31.4s
    ldur x14, [x1, #185]
    ldur x15, [x1, #193]
    lsl x16, x14, #5
    extr x17, x15, x14, #52
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d2, x16
    mov v2.d[1], x17
    srshl v2.4s, v2.4s, v31.4s
    ldur q12, [x2, #185]
    ext v13.16b, v30.16b, v12.16b, #12
    ushl v14.4s, v12.4s, v22.4s
    ushl v15.4s, v13.4s, v23.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v3.4s, v14.4s, v31.4s
    ldur q12, [x10, #56]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v24.4s
    ushl v15.4s, v13.4s, v25.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v4.4s, v14.4s, v31.4s
    ldur x14, [x11, #56]
    ldur x15, [x11, #64]
    extr x16, x15, x14, #5
    extr x17, x15, x14, #62
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d5, x16
    mov v5.d[1], x17
    srshl v5.4s, v5.4s, v31.4s
    ldur q12, [x10, #184]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v26.4s
    ushl v15.4s, v13.4s, v27.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v6.4s, v14.4s, v31.4s
    ldur q12, [x11, #184]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v26.4s
    ushl v15.4s, v13.4s, v27.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v7.4s, v14.4s, v31.4s
    ldur q12, [x12, #58]
    ldur q13, [x12, #54]
    ushl v14.4s, v12.4s, v20.4s
    ushl v15.4s, v13.4s, v21.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v8.4s, v14.4s, v31.4s
    ldur q12, [x13, #58]
    ldur q13, [x13, #54]
    ushl v14.4s, v12.4s, v20.4s
    ushl v15.4s, v13.4s, v21.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v9.4s, v14.4s, v31.4s
    ldur x14, [x12, #186]
    ldur x15, [x12, #194]
    lsl x16, x14, #5
    extr x17, x15, x14, #52
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d10, x16
    mov v10.d[1], x17
    srshl v10.4s, v10.4s, v31.4s
    ldur x14, [x13, #186]
    ldur x15, [x13, #194]
    lsl x16, x14, #5
    extr x17, x15, x14, #52
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d11, x16
    mov v11.d[1], x17
    srshl v11.4s, v11.4s, v31.4s
    stp q0, q1, [x4, #-160]
    stp q6, q7, [x4, #128]
    sub v16.4s, v6.4s, v0.4s
    sub v17.4s, v7.4s, v1.4s
    stp q16, q17, [x4, #416]
    stp q2, q3, [x5, #-160]
    stp q8, q9, [x5, #128]
    sub v16.4s, v8.4s, v2.4s
    sub v17.4s, v9.4s, v3.4s
    stp q16, q17, [x5, #416]
    stp q4, q5, [x6, #-160]
    stp q10, q11, [x6, #128]
    sub v16.4s, v10.4s, v4.4s
    sub v17.4s, v11.4s, v5.4s
    stp q16, q17, [x6, #416]
    sub v12.4s, v2.4s, v0.4s
    sub v13.4s, v3.4s, v1.4s
    sub v14.4s, v8.4s, v6.4s
    sub v15.4s, v9.4s, v7.4s
    srshr v18.4s, v12.4s, #29
    srshr v19.4s, v13.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v12.4s, v18.4s, v28.4s
    mls v13.4s, v19.4s, v28.4s
    srshr v18.4s, v14.4s, #29
    srshr v19.4s, v15.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v14.4s, v18.4s, v28.4s
    mls v15.4s, v19.4s, v28.4s
    stp q12, q13, [x7, #-160]
    stp q14, q15, [x7, #128]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x7, #416]
    sub v12.4s, v4.4s, v2.4s
    sub v13.4s, v5.4s, v3.4s
    sub v14.4s, v10.4s, v8.4s
    sub v15.4s, v11.4s, v9.4s
    srshr v18.4s, v12.4s, #29
    srshr v19.4s, v13.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v12.4s, v18.4s, v28.4s
    mls v13.4s, v19.4s, v28.4s
    srshr v18.4s, v14.4s, #29
    srshr v19.4s, v15.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v14.4s, v18.4s, v28.4s
    mls v15.4s, v19.4s, v28.4s
    stp q12, q13, [x8, #-160]
    stp q14, q15, [x8, #128]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x8, #416]
    sub v12.4s, v4.4s, v0.4s
    sub v13.4s, v5.4s, v1.4s
    sub v14.4s, v10.4s, v6.4s
    sub v15.4s, v11.4s, v7.4s
    uzp1 v18.4s, v12.4s, v13.4s
    uzp1 v19.4s, v14.4s, v15.4s
    sub v16.4s, v18.4s, v19.4s
    abs v18.4s, v18.4s
    abs v19.4s, v19.4s
    srshr v16.4s, v16.4s, #30
    cmge v18.4s, v18.4s, v19.4s
    and v19.16b, v18.16b, v16.16b
    sub v18.4s, v19.4s, v16.4s
    zip1 v17.4s, v19.4s, v19.4s
    zip2 v29.4s, v19.4s, v19.4s
    mls v12.4s, v17.4s, v28.4s
    mls v13.4s, v29.4s, v28.4s
    zip1 v17.4s, v18.4s, v18.4s
    zip2 v29.4s, v18.4s, v18.4s
    mls v14.4s, v17.4s, v28.4s
    mls v15.4s, v29.4s, v28.4s
    stp q12, q13, [x9, #-160]
    stp q14, q15, [x9, #128]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x9, #416]
    ldur q12, [x1, #71]
    ext v13.16b, v30.16b, v12.16b, #12
    ushl v14.4s, v12.4s, v22.4s
    ushl v15.4s, v13.4s, v23.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v0.4s, v14.4s, v31.4s
    ldur q12, [x2, #71]
    ext v13.16b, v30.16b, v12.16b, #12
    ushl v14.4s, v12.4s, v22.4s
    ushl v15.4s, v13.4s, v23.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v1.4s, v14.4s, v31.4s
    ldur x14, [x1, #198]
    ldur x15, [x1, #206]
    extr x16, x15, x14, #5
    extr x17, x15, x14, #62
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d2, x16
    mov v2.d[1], x17
    srshl v2.4s, v2.4s, v31.4s
    ldur q12, [x2, #198]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v24.4s
    ushl v15.4s, v13.4s, v25.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v3.4s, v14.4s, v31.4s
    ldur q12, [x10, #70]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v26.4s
    ushl v15.4s, v13.4s, v27.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v4.4s, v14.4s, v31.4s
    ldur x14, [x11, #70]
    ldur x15, [x11, #78]
    extr x16, x15, x14, #7
    bfxil x16, x16, #4, #32
    bfxil x15, x15, #4, #32
    fmov d5, x16
    mov v5.d[1], x15
    srshl v5.4s, v5.4s, v31.4s
    ldur q12, [x10, #200]
    ldur q13, [x10, #196]
    ushl v14.4s, v12.4s, v20.4s
    ushl v15.4s, v13.4s, v21.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v6.4s, v14.4s, v31.4s
    ldur q12, [x11, #200]
    ldur q13, [x11, #196]
    ushl v14.4s, v12.4s, v20.4s
    ushl v15.4s, v13.4s, v21.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v7.4s, v14.4s, v31.4s
    ldur q12, [x12, #72]
    ext v13.16b, v30.16b, v12.16b, #12
    ushl v14.4s, v12.4s, v22.4s
    ushl v15.4s, v13.4s, v23.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v8.4s, v14.4s, v31.4s
    ldur q12, [x13, #72]
    ext v13.16b, v30.16b, v12.16b, #12
    ushl v14.4s, v12.4s, v22.4s
    ushl v15.4s, v13.4s, v23.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v9.4s, v14.4s, v31.4s
    ldur x14, [x12, #199]
    ldur x15, [x12, #207]
    extr x16, x15, x14, #5
    extr x17, x15, x14, #62
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d10, x16
    mov v10.d[1], x17
    srshl v10.4s, v10.4s, v31.4s
    ldur x14, [x13, #199]
    ldur x15, [x13, #207]
    extr x16, x15, x14, #5
    extr x17, x15, x14, #62
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d11, x16
    mov v11.d[1], x17
    srshl v11.4s, v11.4s, v31.4s
    stp q0, q1, [x4, #-128]
    stp q6, q7, [x4, #160]
    sub v16.4s, v6.4s, v0.4s
    sub v17.4s, v7.4s, v1.4s
    stp q16, q17, [x4, #448]
    stp q2, q3, [x5, #-128]
    stp q8, q9, [x5, #160]
    sub v16.4s, v8.4s, v2.4s
    sub v17.4s, v9.4s, v3.4s
    stp q16, q17, [x5, #448]
    stp q4, q5, [x6, #-128]
    stp q10, q11, [x6, #160]
    sub v16.4s, v10.4s, v4.4s
    sub v17.4s, v11.4s, v5.4s
    stp q16, q17, [x6, #448]
    sub v12.4s, v2.4s, v0.4s
    sub v13.4s, v3.4s, v1.4s
    sub v14.4s, v8.4s, v6.4s
    sub v15.4s, v9.4s, v7.4s
    srshr v18.4s, v12.4s, #29
    srshr v19.4s, v13.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v12.4s, v18.4s, v28.4s
    mls v13.4s, v19.4s, v28.4s
    srshr v18.4s, v14.4s, #29
    srshr v19.4s, v15.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v14.4s, v18.4s, v28.4s
    mls v15.4s, v19.4s, v28.4s
    stp q12, q13, [x7, #-128]
    stp q14, q15, [x7, #160]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x7, #448]
    sub v12.4s, v4.4s, v2.4s
    sub v13.4s, v5.4s, v3.4s
    sub v14.4s, v10.4s, v8.4s
    sub v15.4s, v11.4s, v9.4s
    srshr v18.4s, v12.4s, #29
    srshr v19.4s, v13.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v12.4s, v18.4s, v28.4s
    mls v13.4s, v19.4s, v28.4s
    srshr v18.4s, v14.4s, #29
    srshr v19.4s, v15.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v14.4s, v18.4s, v28.4s
    mls v15.4s, v19.4s, v28.4s
    stp q12, q13, [x8, #-128]
    stp q14, q15, [x8, #160]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x8, #448]
    sub v12.4s, v4.4s, v0.4s
    sub v13.4s, v5.4s, v1.4s
    sub v14.4s, v10.4s, v6.4s
    sub v15.4s, v11.4s, v7.4s
    uzp1 v18.4s, v12.4s, v13.4s
    uzp1 v19.4s, v14.4s, v15.4s
    sub v16.4s, v18.4s, v19.4s
    abs v18.4s, v18.4s
    abs v19.4s, v19.4s
    srshr v16.4s, v16.4s, #30
    cmge v18.4s, v18.4s, v19.4s
    and v19.16b, v18.16b, v16.16b
    sub v18.4s, v19.4s, v16.4s
    zip1 v17.4s, v19.4s, v19.4s
    zip2 v29.4s, v19.4s, v19.4s
    mls v12.4s, v17.4s, v28.4s
    mls v13.4s, v29.4s, v28.4s
    zip1 v17.4s, v18.4s, v18.4s
    zip2 v29.4s, v18.4s, v18.4s
    mls v14.4s, v17.4s, v28.4s
    mls v15.4s, v29.4s, v28.4s
    stp q12, q13, [x9, #-128]
    stp q14, q15, [x9, #160]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x9, #448]
    ldur q12, [x1, #84]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v24.4s
    ushl v15.4s, v13.4s, v25.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v0.4s, v14.4s, v31.4s
    ldur q12, [x2, #84]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v24.4s
    ushl v15.4s, v13.4s, v25.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v1.4s, v14.4s, v31.4s
    ldur x14, [x1, #212]
    ldur x15, [x1, #220]
    extr x16, x15, x14, #7
    bfxil x16, x16, #4, #32
    bfxil x15, x15, #4, #32
    fmov d2, x16
    mov v2.d[1], x15
    srshl v2.4s, v2.4s, v31.4s
    ldur q12, [x2, #212]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v26.4s
    ushl v15.4s, v13.4s, v27.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v3.4s, v14.4s, v31.4s
    ldur q12, [x10, #86]
    ldur q13, [x10, #82]
    ushl v14.4s, v12.4s, v20.4s
    ushl v15.4s, v13.4s, v21.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v4.4s, v14.4s, v31.4s
    ldur x14, [x11, #85]
    ldur x15, [x11, #93]
    extr x16, x15, x14, #1
    extr x17, x15, x14, #58
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d5, x16
    mov v5.d[1], x17
    srshl v5.4s, v5.4s, v31.4s
    ldur q12, [x10, #214]
    ext v13.16b, v30.16b, v12.16b, #12
    ushl v14.4s, v12.4s, v22.4s
    ushl v15.4s, v13.4s, v23.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v6.4s, v14.4s, v31.4s
    ldur q12, [x11, #214]
    ext v13.16b, v30.16b, v12.16b, #12
    ushl v14.4s, v12.4s, v22.4s
    ushl v15.4s, v13.4s, v23.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v7.4s, v14.4s, v31.4s
    ldur q12, [x12, #85]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v24.4s
    ushl v15.4s, v13.4s, v25.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v8.4s, v14.4s, v31.4s
    ldur q12, [x13, #85]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v24.4s
    ushl v15.4s, v13.4s, v25.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v9.4s, v14.4s, v31.4s
    ldur x14, [x12, #213]
    ldur x15, [x12, #221]
    extr x16, x15, x14, #7
    bfxil x16, x16, #4, #32
    bfxil x15, x15, #4, #32
    fmov d10, x16
    mov v10.d[1], x15
    srshl v10.4s, v10.4s, v31.4s
    ldur x14, [x13, #213]
    ldur x15, [x13, #221]
    extr x16, x15, x14, #7
    bfxil x16, x16, #4, #32
    bfxil x15, x15, #4, #32
    fmov d11, x16
    mov v11.d[1], x15
    srshl v11.4s, v11.4s, v31.4s
    stp q0, q1, [x4, #-96]
    stp q6, q7, [x4, #192]
    sub v16.4s, v6.4s, v0.4s
    sub v17.4s, v7.4s, v1.4s
    stp q16, q17, [x4, #480]
    stp q2, q3, [x5, #-96]
    stp q8, q9, [x5, #192]
    sub v16.4s, v8.4s, v2.4s
    sub v17.4s, v9.4s, v3.4s
    stp q16, q17, [x5, #480]
    stp q4, q5, [x6, #-96]
    stp q10, q11, [x6, #192]
    sub v16.4s, v10.4s, v4.4s
    sub v17.4s, v11.4s, v5.4s
    stp q16, q17, [x6, #480]
    sub v12.4s, v2.4s, v0.4s
    sub v13.4s, v3.4s, v1.4s
    sub v14.4s, v8.4s, v6.4s
    sub v15.4s, v9.4s, v7.4s
    srshr v18.4s, v12.4s, #29
    srshr v19.4s, v13.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v12.4s, v18.4s, v28.4s
    mls v13.4s, v19.4s, v28.4s
    srshr v18.4s, v14.4s, #29
    srshr v19.4s, v15.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v14.4s, v18.4s, v28.4s
    mls v15.4s, v19.4s, v28.4s
    stp q12, q13, [x7, #-96]
    stp q14, q15, [x7, #192]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x7, #480]
    sub v12.4s, v4.4s, v2.4s
    sub v13.4s, v5.4s, v3.4s
    sub v14.4s, v10.4s, v8.4s
    sub v15.4s, v11.4s, v9.4s
    srshr v18.4s, v12.4s, #29
    srshr v19.4s, v13.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v12.4s, v18.4s, v28.4s
    mls v13.4s, v19.4s, v28.4s
    srshr v18.4s, v14.4s, #29
    srshr v19.4s, v15.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v14.4s, v18.4s, v28.4s
    mls v15.4s, v19.4s, v28.4s
    stp q12, q13, [x8, #-96]
    stp q14, q15, [x8, #192]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x8, #480]
    sub v12.4s, v4.4s, v0.4s
    sub v13.4s, v5.4s, v1.4s
    sub v14.4s, v10.4s, v6.4s
    sub v15.4s, v11.4s, v7.4s
    uzp1 v18.4s, v12.4s, v13.4s
    uzp1 v19.4s, v14.4s, v15.4s
    sub v16.4s, v18.4s, v19.4s
    abs v18.4s, v18.4s
    abs v19.4s, v19.4s
    srshr v16.4s, v16.4s, #30
    cmge v18.4s, v18.4s, v19.4s
    and v19.16b, v18.16b, v16.16b
    sub v18.4s, v19.4s, v16.4s
    zip1 v17.4s, v19.4s, v19.4s
    zip2 v29.4s, v19.4s, v19.4s
    mls v12.4s, v17.4s, v28.4s
    mls v13.4s, v29.4s, v28.4s
    zip1 v17.4s, v18.4s, v18.4s
    zip2 v29.4s, v18.4s, v18.4s
    mls v14.4s, v17.4s, v28.4s
    mls v15.4s, v29.4s, v28.4s
    stp q12, q13, [x9, #-96]
    stp q14, q15, [x9, #192]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x9, #480]
    ldur q12, [x1, #98]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v26.4s
    ushl v15.4s, v13.4s, v27.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v0.4s, v14.4s, v31.4s
    ldur q12, [x2, #98]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v26.4s
    ushl v15.4s, v13.4s, v27.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v1.4s, v14.4s, v31.4s
    ldur x14, [x1, #227]
    ldur x15, [x1, #235]
    extr x16, x15, x14, #1
    extr x17, x15, x14, #58
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d2, x16
    mov v2.d[1], x17
    srshl v2.4s, v2.4s, v31.4s
    ldur q12, [x2, #228]
    ldur q13, [x2, #224]
    ushl v14.4s, v12.4s, v20.4s
    ushl v15.4s, v13.4s, v21.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v3.4s, v14.4s, v31.4s
    ldur q12, [x10, #100]
    ext v13.16b, v30.16b, v12.16b, #12
    ushl v14.4s, v12.4s, v22.4s
    ushl v15.4s, v13.4s, v23.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v4.4s, v14.4s, v31.4s
    ldur x14, [x11, #100]
    ldur x15, [x11, #108]
    lsl x16, x14, #5
    extr x17, x15, x14, #52
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d5, x16
    mov v5.d[1], x17
    srshl v5.4s, v5.4s, v31.4s
    ldur q12, [x10, #227]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v24.4s
    ushl v15.4s, v13.4s, v25.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v6.4s, v14.4s, v31.4s
    ldur q12, [x11, #227]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v24.4s
    ushl v15.4s, v13.4s, v25.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v7.4s, v14.4s, v31.4s
    ldur q12, [x12, #99]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v26.4s
    ushl v15.4s, v13.4s, v27.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v8.4s, v14.4s, v31.4s
    ldur q12, [x13, #99]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v26.4s
    ushl v15.4s, v13.4s, v27.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v9.4s, v14.4s, v31.4s
    ldur x14, [x12, #228]
    ldur x15, [x12, #236]
    extr x16, x15, x14, #1
    extr x17, x15, x14, #58
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d10, x16
    mov v10.d[1], x17
    srshl v10.4s, v10.4s, v31.4s
    ldur x14, [x13, #228]
    ldur x15, [x13, #236]
    extr x16, x15, x14, #1
    extr x17, x15, x14, #58
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d11, x16
    mov v11.d[1], x17
    srshl v11.4s, v11.4s, v31.4s
    stp q0, q1, [x4, #-64]
    stp q6, q7, [x4, #224]
    sub v16.4s, v6.4s, v0.4s
    sub v17.4s, v7.4s, v1.4s
    stp q16, q17, [x4, #512]
    stp q2, q3, [x5, #-64]
    stp q8, q9, [x5, #224]
    sub v16.4s, v8.4s, v2.4s
    sub v17.4s, v9.4s, v3.4s
    stp q16, q17, [x5, #512]
    stp q4, q5, [x6, #-64]
    stp q10, q11, [x6, #224]
    sub v16.4s, v10.4s, v4.4s
    sub v17.4s, v11.4s, v5.4s
    stp q16, q17, [x6, #512]
    sub v12.4s, v2.4s, v0.4s
    sub v13.4s, v3.4s, v1.4s
    sub v14.4s, v8.4s, v6.4s
    sub v15.4s, v9.4s, v7.4s
    srshr v18.4s, v12.4s, #29
    srshr v19.4s, v13.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v12.4s, v18.4s, v28.4s
    mls v13.4s, v19.4s, v28.4s
    srshr v18.4s, v14.4s, #29
    srshr v19.4s, v15.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v14.4s, v18.4s, v28.4s
    mls v15.4s, v19.4s, v28.4s
    stp q12, q13, [x7, #-64]
    stp q14, q15, [x7, #224]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x7, #512]
    sub v12.4s, v4.4s, v2.4s
    sub v13.4s, v5.4s, v3.4s
    sub v14.4s, v10.4s, v8.4s
    sub v15.4s, v11.4s, v9.4s
    srshr v18.4s, v12.4s, #29
    srshr v19.4s, v13.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v12.4s, v18.4s, v28.4s
    mls v13.4s, v19.4s, v28.4s
    srshr v18.4s, v14.4s, #29
    srshr v19.4s, v15.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v14.4s, v18.4s, v28.4s
    mls v15.4s, v19.4s, v28.4s
    stp q12, q13, [x8, #-64]
    stp q14, q15, [x8, #224]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x8, #512]
    sub v12.4s, v4.4s, v0.4s
    sub v13.4s, v5.4s, v1.4s
    sub v14.4s, v10.4s, v6.4s
    sub v15.4s, v11.4s, v7.4s
    uzp1 v18.4s, v12.4s, v13.4s
    uzp1 v19.4s, v14.4s, v15.4s
    sub v16.4s, v18.4s, v19.4s
    abs v18.4s, v18.4s
    abs v19.4s, v19.4s
    srshr v16.4s, v16.4s, #30
    cmge v18.4s, v18.4s, v19.4s
    and v19.16b, v18.16b, v16.16b
    sub v18.4s, v19.4s, v16.4s
    zip1 v17.4s, v19.4s, v19.4s
    zip2 v29.4s, v19.4s, v19.4s
    mls v12.4s, v17.4s, v28.4s
    mls v13.4s, v29.4s, v28.4s
    zip1 v17.4s, v18.4s, v18.4s
    zip2 v29.4s, v18.4s, v18.4s
    mls v14.4s, v17.4s, v28.4s
    mls v15.4s, v29.4s, v28.4s
    stp q12, q13, [x9, #-64]
    stp q14, q15, [x9, #224]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x9, #512]
    ldur q12, [x1, #114]
    ldur q13, [x1, #110]
    ushl v14.4s, v12.4s, v20.4s
    ushl v15.4s, v13.4s, v21.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v0.4s, v14.4s, v31.4s
    ldur q12, [x2, #114]
    ldur q13, [x2, #110]
    ushl v14.4s, v12.4s, v20.4s
    ushl v15.4s, v13.4s, v21.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v1.4s, v14.4s, v31.4s
    ldur x14, [x1, #242]
    ldur x15, [x1, #250]
    lsl x16, x14, #5
    extr x17, x15, x14, #52
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d2, x16
    mov v2.d[1], x17
    srshl v2.4s, v2.4s, v31.4s
    ldur q12, [x2, #242]
    ext v13.16b, v30.16b, v12.16b, #12
    ushl v14.4s, v12.4s, v22.4s
    ushl v15.4s, v13.4s, v23.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v3.4s, v14.4s, v31.4s
    ldur q12, [x10, #113]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v24.4s
    ushl v15.4s, v13.4s, v25.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v4.4s, v14.4s, v31.4s
    ldur x14, [x11, #113]
    ldur x15, [x11, #121]
    extr x16, x15, x14, #5
    extr x17, x15, x14, #62
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d5, x16
    mov v5.d[1], x17
    srshl v5.4s, v5.4s, v31.4s
    ldur q12, [x10, #241]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v26.4s
    ushl v15.4s, v13.4s, v27.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v6.4s, v14.4s, v31.4s
    ldur q12, [x11, #241]
    ext v13.16b, v12.16b, v30.16b, #4
    ushl v14.4s, v12.4s, v26.4s
    ushl v15.4s, v13.4s, v27.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v7.4s, v14.4s, v31.4s
    ldur q12, [x12, #115]
    ldur q13, [x12, #111]
    ushl v14.4s, v12.4s, v20.4s
    ushl v15.4s, v13.4s, v21.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v8.4s, v14.4s, v31.4s
    ldur q12, [x13, #115]
    ldur q13, [x13, #111]
    ushl v14.4s, v12.4s, v20.4s
    ushl v15.4s, v13.4s, v21.4s
    orr v14.16b, v14.16b, v15.16b
    srshl v9.4s, v14.4s, v31.4s
    ldur x14, [x12, #240]
    ldur x15, [x12, #248]
    extr x16, x15, x14, #19
    lsr x17, x15, #12
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d10, x16
    mov v10.d[1], x17
    srshl v10.4s, v10.4s, v31.4s
    ldur x14, [x13, #240]
    ldur x15, [x13, #248]
    extr x16, x15, x14, #19
    lsr x17, x15, #12
    bfxil x16, x16, #4, #32
    bfxil x17, x17, #4, #32
    fmov d11, x16
    mov v11.d[1], x17
    srshl v11.4s, v11.4s, v31.4s
    stp q0, q1, [x4, #-32]
    stp q6, q7, [x4, #256]
    sub v16.4s, v6.4s, v0.4s
    sub v17.4s, v7.4s, v1.4s
    stp q16, q17, [x4, #544]
    stp q2, q3, [x5, #-32]
    stp q8, q9, [x5, #256]
    sub v16.4s, v8.4s, v2.4s
    sub v17.4s, v9.4s, v3.4s
    stp q16, q17, [x5, #544]
    stp q4, q5, [x6, #-32]
    stp q10, q11, [x6, #256]
    sub v16.4s, v10.4s, v4.4s
    sub v17.4s, v11.4s, v5.4s
    stp q16, q17, [x6, #544]
    sub v12.4s, v2.4s, v0.4s
    sub v13.4s, v3.4s, v1.4s
    sub v14.4s, v8.4s, v6.4s
    sub v15.4s, v9.4s, v7.4s
    srshr v18.4s, v12.4s, #29
    srshr v19.4s, v13.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v12.4s, v18.4s, v28.4s
    mls v13.4s, v19.4s, v28.4s
    srshr v18.4s, v14.4s, #29
    srshr v19.4s, v15.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v14.4s, v18.4s, v28.4s
    mls v15.4s, v19.4s, v28.4s
    stp q12, q13, [x7, #-32]
    stp q14, q15, [x7, #256]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x7, #544]
    sub v12.4s, v4.4s, v2.4s
    sub v13.4s, v5.4s, v3.4s
    sub v14.4s, v10.4s, v8.4s
    sub v15.4s, v11.4s, v9.4s
    srshr v18.4s, v12.4s, #29
    srshr v19.4s, v13.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v12.4s, v18.4s, v28.4s
    mls v13.4s, v19.4s, v28.4s
    srshr v18.4s, v14.4s, #29
    srshr v19.4s, v15.4s, #29
    trn1 v18.4s, v18.4s, v18.4s
    trn1 v19.4s, v19.4s, v19.4s
    mls v14.4s, v18.4s, v28.4s
    mls v15.4s, v19.4s, v28.4s
    stp q12, q13, [x8, #-32]
    stp q14, q15, [x8, #256]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x8, #544]
    sub v12.4s, v4.4s, v0.4s
    sub v13.4s, v5.4s, v1.4s
    sub v14.4s, v10.4s, v6.4s
    sub v15.4s, v11.4s, v7.4s
    uzp1 v18.4s, v12.4s, v13.4s
    uzp1 v19.4s, v14.4s, v15.4s
    sub v16.4s, v18.4s, v19.4s
    abs v18.4s, v18.4s
    abs v19.4s, v19.4s
    srshr v16.4s, v16.4s, #30
    cmge v18.4s, v18.4s, v19.4s
    and v19.16b, v18.16b, v16.16b
    sub v18.4s, v19.4s, v16.4s
    zip1 v17.4s, v19.4s, v19.4s
    zip2 v29.4s, v19.4s, v19.4s
    mls v12.4s, v17.4s, v28.4s
    mls v13.4s, v29.4s, v28.4s
    zip1 v17.4s, v18.4s, v18.4s
    zip2 v29.4s, v18.4s, v18.4s
    mls v14.4s, v17.4s, v28.4s
    mls v15.4s, v29.4s, v28.4s
    stp q12, q13, [x9, #-32]
    stp q14, q15, [x9, #256]
    sub v16.4s, v14.4s, v12.4s
    sub v17.4s, v15.4s, v13.4s
    stp q16, q17, [x9, #544]
    add x0, sp, #368
    add x3, sp, #2, lsl #12
    add x3, x3, #2720
.p2align 4
.Lm4_tile_loop:
    ldp q0, q3, [x3, #-256]
    ldp q1, q4, [x3, #-224]
    ldp q2, q11, [x3, #0]
    ldp q5, q7, [x3, #-192]
    ldp q6, q8, [x3, #-160]
    ldp q12, q9, [x3, #-128]
    ldp q13, q10, [x3, #-96]
    ldp q14, q16, [x3, #-64]
    ldp q15, q17, [x3, #-32]
    addp v18.4s, v0.4s, v3.4s
    addp v19.4s, v1.4s, v4.4s
    addp v26.4s, v2.4s, v11.4s
    addp v20.4s, v5.4s, v7.4s
    addp v21.4s, v6.4s, v8.4s
    addp v22.4s, v12.4s, v9.4s
    addp v23.4s, v13.4s, v10.4s
    addp v24.4s, v14.4s, v16.4s
    addp v25.4s, v15.4s, v17.4s
    stp q21, q22, [x3, #-64]
    stp q23, q24, [x3, #-32]
    stp q25, q26, [x3, #0]
    sub v27.4s, v18.4s, v21.4s
    sub v28.4s, v19.4s, v22.4s
    stp q27, q28, [x3, #-256]
    sub v27.4s, v20.4s, v23.4s
    sub v28.4s, v18.4s, v24.4s
    stp q27, q28, [x3, #-224]
    sub v27.4s, v19.4s, v25.4s
    sub v28.4s, v20.4s, v26.4s
    stp q27, q28, [x3, #-192]
    sub v27.4s, v21.4s, v24.4s
    sub v28.4s, v22.4s, v25.4s
    stp q27, q28, [x3, #-160]
    sub v27.4s, v23.4s, v26.4s
    stur q27, [x3, #-128]
    shl v21.2d, v18.2d, #32
    trn2 v22.2d, v18.2d, v19.2d
    trn2 v23.2d, v20.2d, v20.2d
    ext v24.16b, v22.16b, v23.16b, #4
    ushr v25.2d, v20.2d, #32
    smull2 v26.2d, v18.4s, v18.s[0]
    smlal2 v26.2d, v21.4s, v18.s[1]
    smull2 v27.2d, v19.4s, v18.s[0]
    smlal v27.2d, v24.2s, v18.s[1]
    smlal2 v27.2d, v18.4s, v19.s[0]
    smlal2 v27.2d, v21.4s, v19.s[1]
    smull2 v28.2d, v20.4s, v18.s[0]
    smlal2 v28.2d, v24.4s, v18.s[1]
    smlal2 v28.2d, v19.4s, v19.s[0]
    smlal v28.2d, v24.2s, v19.s[1]
    smlal2 v28.2d, v18.4s, v20.s[0]
    smlal2 v28.2d, v21.4s, v20.s[1]
    smull2 v29.2d, v25.4s, v18.s[1]
    smlal2 v29.2d, v20.4s, v19.s[0]
    smlal2 v29.2d, v24.4s, v19.s[1]
    smlal2 v29.2d, v19.4s, v20.s[0]
    smlal v29.2d, v24.2s, v20.s[1]
    smull2 v30.2d, v25.4s, v19.s[1]
    smlal2 v30.2d, v20.4s, v20.s[0]
    smlal2 v30.2d, v24.4s, v20.s[1]
    smull2 v31.2d, v25.4s, v20.s[1]
    stp q26, q27, [x0, #192]
    stp q28, q29, [x0, #224]
    stp q30, q31, [x0, #256]
    ext v18.16b, v0.16b, v0.16b, #8
    ldp x4, x5, [x0, #240]
    smull2 v19.2d, v18.4s, v3.4s
    ldp x6, x7, [x0, #256]
    smull v20.2d, v1.2s, v4.2s
    ldr x8, [x0, #272]
    ext v21.16b, v1.16b, v1.16b, #8
    ldp w9, w10, [x3, #-64]
    smull v22.2d, v0.2s, v3.2s
    ldp w11, w12, [x3, #-56]
    ext v23.16b, v1.16b, v5.16b, #8
    smull2 v24.2d, v1.4s, v7.4s
    ldp w13, w14, [x3, #-48]
    smlal v19.2d, v18.2s, v3.2s
    ldp w15, w16, [x3, #-40]
    smull v18.2d, v18.2s, v4.2s
    ldp w17, w19, [x3, #-32]
    smlal v20.2d, v21.2s, v7.2s
    ldp w20, w21, [x3, #-24]
    smlal2 v20.2d, v23.4s, v4.4s
    smaddl x4, w9, w11, x4
    smull v25.2d, v0.2s, v4.2s
    sub v26.4s, v0.4s, v23.4s
    smaddl x5, w9, w12, x5
    smlal2 v18.2d, v21.4s, v3.4s
    smaddl x5, w10, w11, x5
    smlal2 v18.2d, v1.4s, v4.4s
    smaddl x6, w9, w15, x6
    ext v27.16b, v4.16b, v7.16b, #8
    smaddl x6, w10, w12, x6
    ext v28.16b, v4.16b, v4.16b, #8
    smaddl x6, w13, w11, x6
    smlal v24.2d, v5.2s, v7.2s
    sub v21.4s, v21.4s, v5.4s
    smaddl x7, w9, w16, x7
    sub v28.4s, v28.4s, v7.4s
    smaddl x7, w10, w15, x7
    smlal2 v25.2d, v0.4s, v3.4s
    smaddl x7, w13, w12, x7
    sub v29.4s, v3.4s, v27.4s
    smaddl x7, w14, w11, x7
    add v30.2d, v19.2d, v20.2d
    smaddl x8, w9, w20, x8
    add v31.2d, v22.2d, v18.2d
    smlsl2 v18.2d, v26.4s, v28.4s
    smaddl x8, w10, w16, x8
    smlsl2 v18.2d, v21.4s, v29.4s
    smaddl x8, w13, w15, x8
    smlsl2 v20.2d, v21.4s, v28.4s
    smaddl x8, w14, w12, x8
    smlal2 v24.2d, v5.4s, v4.4s
    smaddl x1, w17, w11, x8
    ext v21.16b, v21.16b, v26.16b, #8
    smull2 v28.2d, v21.4s, v28.4s
    smull x2, w9, w21
    smlsl v31.2d, v26.2s, v29.2s
    smaddl x2, w10, w20, x2
    smlal v25.2d, v1.2s, v3.2s
    smaddl x2, w13, w16, x2
    ext v29.16b, v29.16b, v29.16b, #8
    smaddl x2, w14, w15, x2
    smull2 v23.2d, v23.4s, v7.4s
    smaddl x2, w17, w12, x2
    stp q22, q19, [x0, #-368]
    smlsl v30.2d, v26.2s, v29.2s
    smaddl x2, w19, w11, x2
    smlsl2 v30.2d, v26.4s, v29.4s
    smull x8, w10, w21
    smull2 v19.2d, v12.4s, v10.4s
    smaddl x8, w13, w20, x8
    smull v22.2d, v6.2s, v9.2s
    smaddl x8, w14, w16, x8
    ext v29.16b, v29.16b, v29.16b, #8
    smaddl x8, w17, w15, x8
    sub v28.2d, v24.2d, v28.2d
    add v28.2d, v25.2d, v28.2d
    smaddl x8, w19, w12, x8
    smlsl v28.2d, v21.2s, v29.2s
    smull x9, w13, w21
    smlsl2 v28.2d, v26.4s, v29.4s
    smaddl x9, w14, w20, x9
    smlal2 v23.2d, v5.4s, v27.4s
    smaddl x9, w17, w16, x9
    ext v27.16b, v9.16b, v10.16b, #8
    smaddl x9, w19, w15, x9
    smull2 v29.2d, v5.4s, v7.4s
    ext v26.16b, v12.16b, v13.16b, #8
    smull x10, w14, w21
    stp q25, q31, [x0, #-336]
    smaddl x10, w17, w20, x10
    smlal v19.2d, v13.2s, v10.2s
    smaddl x10, w19, w16, x10
    smlal2 v22.2d, v6.4s, v8.4s
    smull x11, w17, w21
    ext v31.16b, v6.16b, v6.16b, #8
    smaddl x11, w19, w20, x11
    sub v25.4s, v8.4s, v27.4s
    smlal v22.2d, v12.2s, v8.2s
    smull x12, w19, w21
    smlal2 v29.2d, v31.4s, v8.4s
    ldp w13, w14, [x3, #-16]
    sub v21.4s, v6.4s, v26.4s
    ldp w15, w16, [x3, #-8]
    smlal v29.2d, v31.2s, v8.2s
    ldp w17, w19, [x3, #0]
    smull v31.2d, v31.2s, v9.2s
    stp q30, q28, [x0, #-304]
    ldp w20, w21, [x3, #8]
    ext v28.16b, v6.16b, v12.16b, #8
    ldp w22, w23, [x3, #16]
    smlal v23.2d, v6.2s, v8.2s
    ldp w24, w25, [x3, #24]
    add v24.2d, v24.2d, v22.2d
    smaddl x8, w13, w15, x8
    smull v30.2d, v12.2s, v9.2s
    smaddl x9, w13, w16, x9
    smlal2 v19.2d, v13.4s, v9.4s
    smlal2 v31.2d, v28.4s, v8.4s
    smaddl x9, w14, w15, x9
    add v20.2d, v20.2d, v29.2d
    smaddl x10, w13, w20, x10
    add v18.2d, v18.2d, v23.2d
    smaddl x10, w14, w16, x10
    smlal2 v31.2d, v12.4s, v9.4s
    smaddl x10, w17, w15, x10
    smlal v30.2d, v26.2s, v10.2s
    smaddl x11, w13, w21, x11
    sub v28.4s, v28.4s, v13.4s
    smlal2 v30.2d, v26.4s, v9.4s
    smaddl x11, w14, w20, x11
    add v22.2d, v22.2d, v19.2d
    smaddl x11, w17, w16, x11
    add v23.2d, v23.2d, v31.2d
    smaddl x11, w19, w15, x11
    smlsl2 v31.2d, v28.4s, v25.4s
    smaddl x12, w13, w24, x12
    smlsl2 v22.2d, v21.4s, v25.4s
    smaddl x12, w14, w21, x12
    smlsl v23.2d, v21.2s, v25.2s
    add v29.2d, v29.2d, v30.2d
    smaddl x12, w17, w20, x12
    smull2 v26.2d, v26.4s, v10.4s
    smaddl x12, w19, w16, x12
    stp q24, q23, [x0, #-240]
    smaddl x12, w22, w15, x12
    ext v23.16b, v28.16b, v21.16b, #8
    smull x13, w13, w25
    smlsl v22.2d, v23.2s, v25.2s
    smaddl x13, w14, w24, x13
    smlsl2 v29.2d, v23.4s, v25.4s
    smlsl v29.2d, v28.2s, v25.2s
    smaddl x13, w17, w21, x13
    stp q18, q20, [x0, #-272]
    smaddl x13, w19, w20, x13
    smull v20.2d, v14.2s, v17.2s
    smaddl x13, w22, w16, x13
    smlal2 v26.2d, v13.4s, v27.4s
    smaddl x13, w23, w15, x13
    sub v0.4s, v0.4s, v6.4s
    smlal v26.2d, v14.2s, v16.2s
    smull x14, w14, w25
    smull2 v27.2d, v13.4s, v10.4s
    smaddl x14, w17, w24, x14
    ext v18.16b, v9.16b, v9.16b, #8
    smaddl x14, w19, w21, x14
    sub v18.4s, v18.4s, v10.4s
    smaddl x14, w22, w20, x14
    smlsl2 v22.2d, v23.4s, v18.4s
    smaddl x14, w23, w16, x14
    smlsl2 v31.2d, v21.4s, v18.4s
    sub v1.4s, v1.4s, v12.4s
    smull x15, w17, w25
    smlal2 v20.2d, v14.4s, v16.4s
    smaddl x15, w19, w24, x15
    stp q29, q22, [x0, #-208]
    smaddl x15, w22, w21, x15
    smlal v20.2d, v15.2s, v16.2s
    smaddl x15, w23, w20, x15
    smull2 v22.2d, v15.4s, v11.4s
    smull x16, w19, w25
    ext v29.16b, v16.16b, v17.16b, #8
    smlsl2 v30.2d, v28.4s, v18.4s
    smaddl x16, w22, w24, x16
    ext v18.16b, v14.16b, v15.16b, #8
    smaddl x16, w23, w21, x16
    smlal v27.2d, v14.2s, v29.2s
    smull x17, w22, w25
    smlal v27.2d, v18.2s, v16.2s
    smaddl x17, w23, w24, x17
    ext v28.16b, v15.16b, v2.16b, #8
    smull x19, w23, w25
    ext v21.16b, v17.16b, v11.16b, #8
    smull2 v23.2d, v14.4s, v29.4s
    stp x14, x15, [x0, #432]
    smlal2 v22.2d, v28.4s, v21.4s
    stp x16, x17, [x0, #448]
    sub v5.4s, v5.4s, v13.4s
    stp x19, xzr, [x0, #464]
    smlal2 v22.2d, v2.4s, v17.4s
    add x14, x8, x14
    add v31.2d, v31.2d, v26.2d
    add x20, x14, x4
    smlal2 v23.2d, v18.4s, v16.4s
    smull2 v25.2d, v18.4s, v29.4s
    add x15, x9, x15
    sub v3.4s, v3.4s, v8.4s
    add x21, x15, x5
    sub v8.4s, v8.4s, v16.4s
    stp x14, x15, [x0, #384]
    smlal2 v23.2d, v15.4s, v17.4s
    add x14, x10, x16
    sub v7.4s, v7.4s, v10.4s
    add v19.2d, v19.2d, v20.2d
    add x15, x14, x6
    smull2 v24.2d, v28.4s, v11.4s
    add x16, x11, x17
    smlal2 v25.2d, v15.4s, v21.4s
    add x17, x16, x7
    smlal2 v25.2d, v28.4s, v17.4s
    stp x15, x17, [x0, #352]
    add v20.2d, v20.2d, v22.2d
    stp x14, x16, [x0, #400]
    smlal2 v24.2d, v2.4s, v21.4s
    add v26.2d, v26.2d, v23.2d
    add x14, x12, x19
    sub v4.4s, v4.4s, v9.4s
    add x15, x14, x1
    sub v28.4s, v14.4s, v28.4s
    add x16, x13, x2
    sub v21.4s, v16.4s, v21.4s
    stp x15, x16, [x0, #368]
    smull2 v16.2d, v2.4s, v11.4s
    stp x14, x13, [x0, #416]
    add v23.2d, v23.2d, v24.2d
    sub v18.4s, v18.4s, v2.4s
    ldp x14, x15, [x0, #192]
    add v30.2d, v30.2d, v27.2d
    add x4, x14, x4
    smlsl v26.2d, v28.2s, v21.2s
    add x8, x4, x8
    sub v29.4s, v29.4s, v11.4s
    add x5, x15, x5
    smlsl2 v23.2d, v18.4s, v21.4s
    add x9, x5, x9
    add v27.2d, v27.2d, v25.2d
    smlsl2 v20.2d, v28.4s, v21.4s
    ldp x14, x15, [x0, #208]
    ext v21.16b, v29.16b, v21.16b, #8
    add x6, x14, x6
    smlsl2 v20.2d, v18.4s, v21.4s
    add x10, x6, x10
    sub v14.4s, v6.4s, v14.4s
    add x7, x15, x7
    sub v15.4s, v12.4s, v15.4s
    add x11, x7, x11
    smlsl v27.2d, v28.2s, v29.2s
    smlsl2 v27.2d, v28.4s, v21.4s
    ldp x14, x15, [x0, #224]
    stp q22, q24, [x0, #144]
    add x1, x14, x1
    ldp q12, q6, [x0, #-240]
    add x12, x1, x12
    add v22.2d, v19.2d, v22.2d
    add x2, x15, x2
    smlsl2 v23.2d, v28.4s, v29.4s
    sub v11.4s, v10.4s, v11.4s
    add x13, x2, x13
    sub v17.4s, v9.4s, v17.4s
    ldp w14, w15, [x3, #-256]
    ldp q9, q10, [x0, #-208]
    ldp w16, w17, [x3, #-248]
    add v12.2d, v12.2d, v22.2d
    ldp w19, w22, [x3, #-240]
    smlsl v20.2d, v28.2s, v21.2s
    ldp w23, w24, [x3, #-232]
    add v25.2d, v25.2d, v16.2d
    smlsl v12.2d, v14.2s, v17.2s
    ldp w25, w26, [x3, #-224]
    str q16, [x0, #176]
    ldp w27, w28, [x3, #-216]
    smlsl2 v22.2d, v15.4s, v11.4s
    smsubl x4, w14, w16, x4
    sub v2.4s, v13.4s, v2.4s
    smsubl x5, w14, w17, x5
    smlsl2 v12.2d, v14.4s, v8.4s
    smsubl x5, w15, w16, x5
    add v16.2d, v27.2d, v16.2d
    smlsl v12.2d, v15.2s, v8.2s
    smsubl x6, w14, w23, x6
    smlsl v22.2d, v2.2s, v11.2s
    smsubl x6, w15, w17, x6
    add v10.2d, v20.2d, v10.2d
    smsubl x6, w19, w16, x6
    smlsl2 v25.2d, v18.4s, v29.4s
    smsubl x7, w14, w24, x7
    ext v29.16b, v14.16b, v14.16b, #8
    smsubl x7, w15, w23, x7
    ldp q18, q13, [x0, #-272]
    smlsl2 v22.2d, v2.4s, v17.4s
    smsubl x7, w19, w17, x7
    add v9.2d, v9.2d, v16.2d
    smsubl x7, w22, w16, x7
    smlsl2 v16.2d, v2.4s, v11.4s
    smsubl x1, w14, w27, x1
    ext v21.16b, v15.16b, v15.16b, #8
    smsubl x1, w15, w24, x1
    smlsl2 v10.2d, v29.4s, v11.4s
    smsubl x1, w19, w23, x1
    stp q23, q25, [x0, #112]
    smlsl v10.2d, v29.2s, v11.2s
    smsubl x1, w22, w17, x1
    add v25.2d, v30.2d, v25.2d
    smsubl x1, w25, w16, x1
    str q20, [x0, #96]
    smsubl x2, w14, w28, x2
    smlsl2 v10.2d, v21.4s, v17.4s
    smsubl x2, w15, w27, x2
    ext v28.16b, v2.16b, v2.16b, #8
    smlsl v10.2d, v21.2s, v17.2s
    smsubl x2, w19, w24, x2
    add v23.2d, v31.2d, v23.2d
    smsubl x2, w22, w23, x2
    smlsl v9.2d, v14.2s, v11.2s
    smsubl x2, w25, w17, x2
    add v13.2d, v13.2d, v25.2d
    smsubl x2, w26, w16, x2
    smlsl2 v9.2d, v14.4s, v17.4s
    smsubl x8, w15, w28, x8
    add v18.2d, v18.2d, v23.2d
    smlsl2 v23.2d, v14.4s, v11.4s
    smsubl x8, w19, w27, x8
    add v24.2d, v26.2d, v24.2d
    smsubl x8, w22, w24, x8
    smlsl2 v10.2d, v28.4s, v8.4s
    smsubl x8, w25, w23, x8
    smlsl2 v13.2d, v29.4s, v8.4s
    smsubl x8, w26, w17, x8
    add v6.2d, v6.2d, v24.2d
    smsubl x9, w19, w28, x9
    smlsl v23.2d, v15.2s, v11.2s
    smlsl v9.2d, v15.2s, v17.2s
    smsubl x9, w22, w27, x9
    smlsl2 v24.2d, v28.4s, v11.4s
    smsubl x9, w25, w24, x9
    smlsl v24.2d, v28.2s, v11.2s
    smsubl x9, w26, w23, x9
    smlsl2 v9.2d, v15.4s, v8.4s
    smsubl x10, w22, w28, x10
    smlsl2 v25.2d, v21.4s, v11.4s
    smsubl x10, w25, w27, x10
    smlsl v25.2d, v21.2s, v11.2s
    smlsl v13.2d, v29.2s, v8.2s
    smsubl x10, w26, w24, x10
    stp q24, q16, [x0, #64]
    smsubl x11, w25, w28, x11
    add v11.4s, v7.4s, v11.4s
    smsubl x11, w26, w27, x11
    smlsl2 v23.2d, v15.4s, v17.4s
    smsubl x12, w26, w28, x12
    add v15.4s, v1.4s, v15.4s
    stp x4, x5, [x0, #240]
    smlsl v23.2d, v2.2s, v17.2s
    smlsl v18.2d, v14.2s, v8.2s
    stp x6, x7, [x0, #256]
    smlsl v10.2d, v28.2s, v8.2s
    stp x1, x2, [x0, #272]
    add v14.4s, v0.4s, v14.4s
    ldp x1, x2, [x0, #352]
    smlsl2 v23.2d, v2.4s, v8.4s
    ldp x4, x5, [x0, #368]
    ext v16.16b, v15.16b, v15.16b, #8
    smlsl2 v6.2d, v29.4s, v17.4s
    ldp w6, w7, [x3, #-208]
    ext v24.16b, v14.16b, v14.16b, #8
    ldp w14, w15, [x3, #-200]
    smlsl2 v25.2d, v28.4s, v17.4s
    ldp w16, w17, [x3, #-192]
    smlsl v25.2d, v28.2s, v17.2s
    ldp w19, w22, [x3, #-184]
    smlsl v6.2d, v29.2s, v17.2s
    ldp w23, w24, [x3, #-176]
    add v17.4s, v4.4s, v17.4s
    stp q10, q23, [x0, #0]
    ldp w25, w26, [x3, #-168]
    smlsl v27.2d, v14.2s, v11.2s
    smsubl x8, w6, w14, x8
    smlsl v9.2d, v2.2s, v8.2s
    smsubl x9, w6, w15, x9
    stp q25, q22, [x0, #32]
    smsubl x9, w7, w14, x9
    smlsl2 v20.2d, v24.4s, v11.4s
    smsubl x10, w6, w19, x10
    add v2.4s, v5.4s, v2.4s
    smlsl v19.2d, v14.2s, v17.2s
    smsubl x10, w7, w15, x10
    ext v22.16b, v2.16b, v2.16b, #8
    smsubl x10, w16, w14, x10
    smlsl2 v26.2d, v24.4s, v17.4s
    smsubl x11, w6, w22, x11
    smlsl v26.2d, v24.2s, v17.2s
    smsubl x11, w7, w19, x11
    smlsl2 v9.2d, v2.4s, v11.4s
    smsubl x11, w16, w15, x11
    stur q9, [x0, #-16]
    smlsl v20.2d, v24.2s, v11.2s
    smsubl x11, w17, w14, x11
    smlsl2 v18.2d, v14.4s, v11.4s
    smsubl x12, w6, w25, x12
    add v9.4s, v3.4s, v8.4s
    smsubl x12, w7, w22, x12
    smlsl2 v27.2d, v14.4s, v17.4s
    smsubl x12, w16, w19, x12
    smlsl2 v20.2d, v16.4s, v17.4s
    smsubl x12, w17, w15, x12
    smlsl2 v6.2d, v21.4s, v8.4s
    ldp q25, q23, [x0, #-304]
    smsubl x12, w23, w14, x12
    smlsl v20.2d, v16.2s, v17.2s
    smsubl x6, w6, w26, x13
    smlsl v18.2d, v15.2s, v11.2s
    smsubl x6, w7, w25, x6
    smlsl2 v12.2d, v15.4s, v11.4s
    smsubl x6, w16, w22, x6
    smlsl v6.2d, v21.2s, v8.2s
    smlsl v27.2d, v15.2s, v17.2s
    smsubl x6, w17, w19, x6
    smlsl2 v13.2d, v16.4s, v11.4s
    smsubl x6, w23, w15, x6
    smlsl v12.2d, v2.2s, v11.2s
    smsubl x6, w24, w14, x6
    smlsl2 v12.2d, v2.4s, v17.4s
    smsubl x7, w7, w26, x20
    smlsl2 v18.2d, v15.4s, v17.4s
    smsubl x7, w16, w25, x7
    smlsl2 v30.2d, v24.4s, v9.4s
    smlsl2 v6.2d, v22.4s, v11.4s
    smsubl x7, w17, w22, x7
    ldp q8, q21, [x0, #-208]
    smsubl x7, w23, w19, x7
    smlsl v6.2d, v22.2s, v11.2s
    smsubl x7, w24, w15, x7
    stp q12, q6, [x0, #-48]
    smsubl x13, w16, w26, x21
    ldp q6, q12, [x0, #-272]
    smsubl x13, w17, w25, x13
    smlsl2 v20.2d, v22.4s, v9.4s
    smlsl v20.2d, v22.2s, v9.2s
    smsubl x13, w23, w22, x13
    smlsl v18.2d, v2.2s, v17.2s
    smsubl x13, w24, w19, x13
    smlsl2 v19.2d, v14.4s, v9.4s
    smsubl x1, w17, w26, x1
    smlsl2 v26.2d, v16.4s, v9.4s
    smsubl x1, w23, w25, x1
    smlsl2 v18.2d, v2.4s, v9.4s
    smsubl x1, w24, w22, x1
    smlsl2 v27.2d, v15.4s, v9.4s
    ldp q10, q29, [x0, #-240]
    smsubl x2, w23, w26, x2
    smlsl v27.2d, v2.2s, v9.2s
    smsubl x2, w24, w25, x2
    ldp q2, q28, [x0, #-336]
    smsubl x4, w24, w26, x4
    smlsl v26.2d, v16.2s, v9.2s
    stp x8, x9, [x0, #288]
    smlsl v30.2d, v24.2s, v9.2s
    stp x10, x11, [x0, #304]
    smlsl v31.2d, v14.2s, v9.2s
    add v8.2d, v25.2d, v8.2d
    stp x12, x6, [x0, #320]
    smlsl v19.2d, v15.2s, v9.2s
    ldp x6, x8, [x0, #384]
    smlsl v13.2d, v16.2s, v11.2s
    ldp x9, x10, [x0, #400]
    add v21.2d, v23.2d, v21.2d
    ldp x11, x12, [x0, #416]
    add v27.2d, v27.2d, v8.2d
    smlsl2 v13.2d, v22.4s, v17.4s
    ldp w14, w15, [x3, #-160]
    smlsl v13.2d, v22.2s, v17.2s
    ldp w16, w17, [x3, #-152]
    stp q18, q13, [x0, #-80]
    ldp w19, w20, [x3, #-144]
    ldp q13, q18, [x0, #-368]
    ldp w21, w22, [x3, #-136]
    ext v17.16b, v0.16b, v0.16b, #8
    ldp w23, w24, [x3, #-128]
    add v20.2d, v20.2d, v21.2d
    smlsl v8.2d, v0.2s, v7.2s
    ldp w25, w26, [x3, #-120]
    smlsl2 v8.2d, v0.4s, v4.4s
    smsubl x7, w14, w16, x7
    smlsl2 v27.2d, v5.4s, v7.4s
    smsubl x13, w14, w17, x13
    add v29.2d, v28.2d, v29.2d
    smsubl x13, w15, w16, x13
    add v10.2d, v2.2d, v10.2d
    smsubl x1, w14, w21, x1
    smlsl v8.2d, v1.2s, v4.2s
    add v19.2d, v19.2d, v10.2d
    smsubl x1, w15, w17, x1
    smlsl v10.2d, v0.2s, v4.2s
    smsubl x1, w19, w16, x1
    add v26.2d, v26.2d, v29.2d
    smsubl x2, w14, w22, x2
    smlsl2 v29.2d, v17.4s, v4.4s
    smsubl x2, w15, w21, x2
    add v6.2d, v13.2d, v6.2d
    smsubl x2, w19, w17, x2
    ext v13.16b, v1.16b, v1.16b, #8
    smlsl2 v10.2d, v0.4s, v3.4s
    smsubl x2, w20, w16, x2
    smlsl2 v19.2d, v1.4s, v7.4s
    smsubl x4, w14, w25, x4
    add v12.2d, v18.2d, v12.2d
    smsubl x4, w15, w22, x4
    smlsl v10.2d, v1.2s, v3.2s
    smsubl x4, w19, w21, x4
    smlsl2 v21.2d, v17.4s, v7.4s
    smsubl x4, w20, w17, x4
    smlsl v19.2d, v5.2s, v7.2s
    add v30.2d, v30.2d, v12.2d
    smsubl x4, w23, w16, x4
    smlsl v29.2d, v17.2s, v4.2s
    smsubl x5, w14, w26, x5
    add v31.2d, v31.2d, v6.2d
    smsubl x5, w15, w25, x5
    ext v18.16b, v5.16b, v5.16b, #8
    smsubl x5, w19, w22, x5
    smlsl v21.2d, v17.2s, v7.2s
    smlsl2 v31.2d, v0.4s, v7.4s
    smsubl x5, w20, w21, x5
    smlsl2 v29.2d, v13.4s, v3.4s
    smsubl x5, w23, w17, x5
    smlsl2 v21.2d, v13.4s, v4.4s
    smsubl x5, w24, w16, x5
    smlsl2 v30.2d, v13.4s, v7.4s
    smsubl x6, w15, w26, x6
    smlsl2 v8.2d, v1.4s, v3.4s
    smsubl x6, w19, w25, x6
    smlsl v21.2d, v13.2s, v4.2s
    smlsl v30.2d, v13.2s, v7.2s
    smsubl x6, w20, w22, x6
    smlsl2 v12.2d, v17.4s, v3.4s
    smsubl x6, w23, w21, x6
    smlsl v6.2d, v0.2s, v3.2s
    smsubl x6, w24, w17, x6
    smlsl2 v30.2d, v18.4s, v4.4s
    smsubl x8, w19, w26, x8
    smlsl v12.2d, v17.2s, v3.2s
    smsubl x8, w20, w25, x8
    stp q6, q12, [x0, #-272]
    smlsl v30.2d, v18.2s, v4.2s
    smsubl x8, w23, w22, x8
    smlsl v31.2d, v1.2s, v7.2s
    smsubl x8, w24, w21, x8
    smlsl2 v31.2d, v1.4s, v4.4s
    smsubl x9, w20, w26, x9
    smlsl v31.2d, v5.2s, v4.2s
    smsubl x9, w23, w25, x9
    smlsl2 v21.2d, v18.4s, v3.4s
    smsubl x9, w24, w22, x9
    smlsl2 v26.2d, v18.4s, v7.4s
    stp q27, q20, [x0, #-112]
    smsubl x10, w23, w26, x10
    smlsl v21.2d, v18.2s, v3.2s
    smsubl x10, w24, w25, x10
    smlsl2 v31.2d, v5.4s, v3.4s
    smsubl x11, w24, w26, x11
    stp q31, q30, [x0, #-176]
    stp x7, x13, [x0, #336]
    smlsl2 v19.2d, v5.4s, v4.4s
    stp x1, x2, [x0, #352]
    smlsl v26.2d, v18.2s, v7.2s
    stp q19, q26, [x0, #-144]
    stp x4, x5, [x0, #368]
    smlsl v29.2d, v13.2s, v3.2s
    stp x6, x8, [x0, #384]
    stp q10, q29, [x0, #-240]
    stp x9, x10, [x0, #400]
    smlsl v8.2d, v5.2s, v3.2s
    stp x11, x12, [x0, #416]
    stp q8, q21, [x0, #-208]
    add x0, x0, #848
    add x3, x3, #288
    sub x16, x3, x0
    cmp x16, #464
    b.ne .Lm4_tile_loop
    add x0, sp, #3, lsl #12
    add x0, x0, #2976
    mov x1, sp
    mov x3, #17
.Lgrid_project_pair_loop:
    ldr q0, [x1, #0]
    ldr q1, [x1, #288]
    ldr q2, [x1, #2544]
    add v1.2d, v1.2d, v2.2d
    add v0.2d, v0.2d, v1.2d
    ldr q2, [x1, #7632]
    sub v3.2d, v0.2d, v2.2d
    str q3, [x0, #288]
    ldr q3, [x1, #2832]
    ldr q4, [x1, #5088]
    add v3.2d, v3.2d, v4.2d
    add v0.2d, v3.2d, v0.2d
    ldr q4, [x1, #7920]
    ldr q5, [x1, #12720]
    add v4.2d, v4.2d, v5.2d
    sub v5.2d, v0.2d, v4.2d
    str q5, [x0, #576]
    ldr q5, [x1, #848]
    ldr q6, [x1, #5376]
    add v5.2d, v5.2d, v6.2d
    ldr q6, [x1, #10176]
    ldr q7, [x1, #13008]
    add v6.2d, v6.2d, v7.2d
    sub v7.2d, v5.2d, v6.2d
    ldr q8, [x1, #1696]
    sub v0.2d, v8.2d, v0.2d
    sub v7.2d, v7.2d, v0.2d
    str q7, [x0, #864]
    ldr q7, [x1, #9328]
    sub v2.2d, v7.2d, v2.2d
    ldr q7, [x1, #8480]
    ldr q8, [x1, #10464]
    add v7.2d, v7.2d, v8.2d
    sub v2.2d, v2.2d, v7.2d
    ldr q8, [x1, #1136]
    ldr q9, [x1, #3392]
    add v8.2d, v8.2d, v9.2d
    add v5.2d, v8.2d, v5.2d
    ldr q9, [x1, #1984]
    ldr q10, [x1, #4240]
    add v9.2d, v9.2d, v10.2d
    sub v10.2d, v5.2d, v9.2d
    sub v0.2d, v0.2d, v10.2d
    sub v2.2d, v2.2d, v0.2d
    str q2, [x0, #1152]
    ldr q2, [x1, #9616]
    ldr q10, [x1, #14416]
    add v2.2d, v2.2d, v10.2d
    ldr q10, [x1, #8768]
    ldr q11, [x1, #13568]
    add v10.2d, v10.2d, v11.2d
    sub v2.2d, v2.2d, v10.2d
    sub v2.2d, v2.2d, v4.2d
    ldr q4, [x1, #4528]
    ldr q11, [x1, #6784]
    add v4.2d, v4.2d, v11.2d
    ldr q11, [x1, #3680]
    ldr q12, [x1, #5936]
    add v11.2d, v11.2d, v12.2d
    sub v12.2d, v4.2d, v11.2d
    sub v2.2d, v2.2d, v12.2d
    sub v0.2d, v2.2d, v0.2d
    str q0, [x0, #1440]
    ldr q0, [x1, #11024]
    ldr q2, [x1, #13856]
    add v0.2d, v0.2d, v2.2d
    sub v1.2d, v1.2d, v0.2d
    ldr q2, [x1, #11872]
    ldr q12, [x1, #14704]
    add v2.2d, v2.2d, v12.2d
    sub v2.2d, v6.2d, v2.2d
    add v2.2d, v9.2d, v2.2d
    sub v1.2d, v1.2d, v2.2d
    sub v2.2d, v4.2d, v3.2d
    ldr q3, [x1, #6224]
    add v3.2d, v3.2d, v11.2d
    ldr q4, [x1, #7072]
    sub v4.2d, v5.2d, v4.2d
    add v4.2d, v3.2d, v4.2d
    sub v2.2d, v2.2d, v4.2d
    sub v1.2d, v1.2d, v2.2d
    str q1, [x0, #1728]
    ldr q1, [x1, #12160]
    ldr q5, [x1, #11312]
    sub v1.2d, v1.2d, v5.2d
    sub v1.2d, v1.2d, v7.2d
    sub v1.2d, v1.2d, v2.2d
    str q1, [x0, #2016]
    sub v1.2d, v4.2d, v10.2d
    str q1, [x0, #2304]
    sub v0.2d, v8.2d, v0.2d
    add v0.2d, v3.2d, v0.2d
    str q0, [x0, #2592]
    sub v0.2d, v3.2d, v5.2d
    str q0, [x0, #2880]
    add x1, x1, #16
    add x0, x0, #16
    sub x3, x3, #1
    cbnz x3, .Lgrid_project_pair_loop
    ldr q0, [x1, #0]
    ldr q1, [x1, #2544]
    add v0.2d, v0.2d, v1.2d
    ldr q2, [x1, #7632]
    sub v3.2d, v0.2d, v2.2d
    str q3, [x0, #288]
    ldr q3, [x1, #5936]
    str q3, [x0, #2880]
    ldr q4, [x1, #12720]
    ldr q5, [x1, #5088]
    sub v6.2d, v4.2d, v5.2d
    sub v6.2d, v0.2d, v6.2d
    str q6, [x0, #576]
    ldr q6, [x1, #848]
    add v5.2d, v6.2d, v5.2d
    add v0.2d, v0.2d, v5.2d
    ldr q7, [x1, #1696]
    sub v0.2d, v0.2d, v7.2d
    ldr q7, [x1, #10176]
    sub v8.2d, v0.2d, v7.2d
    str q8, [x0, #864]
    ldr q8, [x1, #3392]
    add v3.2d, v8.2d, v3.2d
    ldr q9, [x1, #11024]
    sub v10.2d, v3.2d, v9.2d
    str q10, [x0, #2592]
    ldr q10, [x1, #13568]
    sub v6.2d, v6.2d, v10.2d
    add v6.2d, v3.2d, v6.2d
    str q6, [x0, #2304]
    sub v2.2d, v8.2d, v2.2d
    ldr q6, [x1, #8480]
    ldr q8, [x1, #9328]
    sub v8.2d, v6.2d, v8.2d
    sub v2.2d, v2.2d, v8.2d
    ldr q8, [x1, #4240]
    sub v0.2d, v8.2d, v0.2d
    sub v2.2d, v2.2d, v0.2d
    str q2, [x0, #1152]
    ldr q2, [x1, #14416]
    add v4.2d, v4.2d, v10.2d
    sub v2.2d, v2.2d, v4.2d
    ldr q4, [x1, #6784]
    sub v3.2d, v4.2d, v3.2d
    sub v2.2d, v2.2d, v3.2d
    sub v0.2d, v2.2d, v0.2d
    str q0, [x0, #1440]
    sub v0.2d, v5.2d, v3.2d
    sub v1.2d, v1.2d, v8.2d
    ldr q2, [x1, #11872]
    sub v2.2d, v2.2d, v7.2d
    sub v2.2d, v9.2d, v2.2d
    sub v1.2d, v1.2d, v2.2d
    add v1.2d, v0.2d, v1.2d
    str q1, [x0, #1728]
    sub v0.2d, v0.2d, v6.2d
    str q0, [x0, #2016]
    add x0, sp, #4, lsl #12
    add x0, x0, #2336
    add x1, sp, #560
    mov x3, #9
.Lgrid_project_sum_loop:
    ldr q0, [x1, #0]
    ldr q1, [x1, #144]
    ldr q2, [x1, #2544]
    add v1.2d, v1.2d, v2.2d
    add v0.2d, v0.2d, v1.2d
    ldr q2, [x1, #7632]
    sub v3.2d, v0.2d, v2.2d
    str q3, [x0, #144]
    ldr q3, [x1, #2688]
    ldr q4, [x1, #5088]
    add v3.2d, v3.2d, v4.2d
    add v0.2d, v3.2d, v0.2d
    ldr q4, [x1, #7776]
    ldr q5, [x1, #12720]
    add v4.2d, v4.2d, v5.2d
    sub v5.2d, v0.2d, v4.2d
    str q5, [x0, #288]
    ldr q5, [x1, #848]
    ldr q6, [x1, #5232]
    add v5.2d, v5.2d, v6.2d
    ldr q6, [x1, #10176]
    ldr q7, [x1, #12864]
    add v6.2d, v6.2d, v7.2d
    sub v7.2d, v5.2d, v6.2d
    ldr q8, [x1, #1696]
    sub v0.2d, v8.2d, v0.2d
    sub v7.2d, v7.2d, v0.2d
    str q7, [x0, #432]
    ldr q7, [x1, #9328]
    sub v2.2d, v7.2d, v2.2d
    ldr q7, [x1, #8480]
    ldr q8, [x1, #10320]
    add v7.2d, v7.2d, v8.2d
    sub v2.2d, v2.2d, v7.2d
    ldr q8, [x1, #992]
    ldr q9, [x1, #3392]
    add v8.2d, v8.2d, v9.2d
    add v5.2d, v5.2d, v8.2d
    ldr q9, [x1, #1840]
    ldr q10, [x1, #4240]
    add v9.2d, v9.2d, v10.2d
    sub v10.2d, v5.2d, v9.2d
    sub v0.2d, v0.2d, v10.2d
    sub v2.2d, v2.2d, v0.2d
    str q2, [x0, #576]
    ldr q2, [x1, #9472]
    ldr q10, [x1, #14416]
    add v2.2d, v2.2d, v10.2d
    ldr q10, [x1, #4384]
    ldr q11, [x1, #6784]
    add v10.2d, v10.2d, v11.2d
    sub v2.2d, v2.2d, v10.2d
    sub v2.2d, v2.2d, v4.2d
    ldr q4, [x1, #8624]
    ldr q11, [x1, #13568]
    add v4.2d, v4.2d, v11.2d
    ldr q11, [x1, #3536]
    ldr q12, [x1, #5936]
    add v11.2d, v11.2d, v12.2d
    sub v12.2d, v4.2d, v11.2d
    sub v2.2d, v2.2d, v12.2d
    sub v0.2d, v2.2d, v0.2d
    str q0, [x0, #720]
    ldr q0, [x1, #6080]
    add v0.2d, v0.2d, v11.2d
    ldr q2, [x1, #6928]
    sub v2.2d, v2.2d, v5.2d
    sub v2.2d, v0.2d, v2.2d
    sub v3.2d, v10.2d, v3.2d
    sub v3.2d, v2.2d, v3.2d
    ldr q5, [x1, #11024]
    ldr q10, [x1, #13712]
    add v5.2d, v5.2d, v10.2d
    sub v1.2d, v1.2d, v5.2d
    ldr q10, [x1, #11872]
    sub v9.2d, v10.2d, v9.2d
    ldr q10, [x1, #14560]
    sub v6.2d, v10.2d, v6.2d
    add v6.2d, v9.2d, v6.2d
    add v1.2d, v1.2d, v6.2d
    add v1.2d, v3.2d, v1.2d
    str q1, [x0, #864]
    ldr q1, [x1, #11168]
    ldr q6, [x1, #12016]
    sub v6.2d, v1.2d, v6.2d
    add v6.2d, v7.2d, v6.2d
    sub v3.2d, v3.2d, v6.2d
    str q3, [x0, #1008]
    sub v2.2d, v2.2d, v4.2d
    str q2, [x0, #1152]
    sub v2.2d, v5.2d, v8.2d
    sub v2.2d, v0.2d, v2.2d
    str q2, [x0, #1296]
    sub v0.2d, v0.2d, v1.2d
    str q0, [x0, #1440]
    add x1, x1, #16
    add x0, x0, #16
    sub x3, x3, #1
    cbnz x3, .Lgrid_project_sum_loop
    ldr x0, [sp, #20528]
    add x1, sp, #3, lsl #12
    add x1, x1, #2976
    add x2, x1, #3456
    mov x4, #0
    mov x7, #0
    mov x9, #0
    mov x11, #0
    mov x16, sp
    add x17, sp, #560
    ldp x5, x6, [x16, #0]
    ldp x8, x13, [x17, #0]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x16, #16]
    sub x13, x13, x5
    add x5, x5, x6, lsl #1
    sub x13, x13, x7
    add x9, x13, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x16, #32]
    ldp x8, x15, [x17, #16]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x16, #48]
    sub x15, x15, x5
    add x5, x5, x6, lsl #1
    sub x15, x15, x7
    add x9, x15, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    bfi x4, x11, #0, #57
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #57
    ubfx x3, x11, #7, #50
    add x11, x14, x11, asr #57
    orr x3, x3, x11, lsl #50
    stp x4, x3, [x0, #0]
    ubfx x4, x11, #14, #43
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #43
    ubfx x3, x11, #21, #36
    ldp x5, x6, [x16, #64]
    ldp x8, x13, [x17, #32]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x16, #80]
    sub x13, x13, x5
    add x5, x5, x6, lsl #1
    sub x13, x13, x7
    add x9, x13, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x16, #96]
    ldp x8, x15, [x17, #48]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x16, #112]
    sub x15, x15, x5
    add x5, x5, x6, lsl #1
    sub x15, x15, x7
    add x9, x15, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x3, x3, x11, lsl #36
    stp x4, x3, [x0, #16]
    ubfx x4, x11, #28, #29
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #29
    ubfx x3, x11, #35, #22
    add x11, x14, x11, asr #57
    orr x3, x3, x11, lsl #22
    stp x4, x3, [x0, #32]
    ubfx x4, x11, #42, #15
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #15
    ubfx x3, x11, #49, #8
    ldp x5, x6, [x16, #128]
    ldp x8, x13, [x17, #64]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x16, #144]
    sub x13, x13, x5
    add x5, x5, x6, lsl #1
    sub x13, x13, x7
    add x9, x13, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x16, #160]
    ldp x8, x15, [x17, #80]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x16, #176]
    sub x15, x15, x5
    add x5, x5, x6, lsl #1
    sub x15, x15, x7
    add x9, x15, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x3, x3, x11, lsl #8
    stp x4, x3, [x0, #48]
    ubfx x4, x11, #56, #1
    add x11, x13, x11, asr #57
    bfi x4, x11, #1, #57
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #58
    ubfx x3, x11, #6, #51
    add x11, x15, x11, asr #57
    orr x3, x3, x11, lsl #51
    stp x4, x3, [x0, #64]
    ubfx x4, x11, #13, #44
    ldp x5, x6, [x16, #192]
    ldp x8, x13, [x17, #96]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x16, #208]
    sub x13, x13, x5
    add x5, x5, x6, lsl #1
    sub x13, x13, x7
    add x9, x13, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x16, #224]
    ldp x8, x15, [x17, #112]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x16, #240]
    sub x15, x15, x5
    add x5, x5, x6, lsl #1
    sub x15, x15, x7
    add x9, x15, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #44
    ubfx x3, x11, #20, #37
    add x11, x13, x11, asr #57
    orr x3, x3, x11, lsl #37
    stp x4, x3, [x0, #80]
    ubfx x4, x11, #27, #30
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #30
    ubfx x3, x11, #34, #23
    add x11, x15, x11, asr #57
    orr x3, x3, x11, lsl #23
    stp x4, x3, [x0, #96]
    ubfx x4, x11, #41, #16
    ldp x5, x6, [x16, #256]
    ldp x8, x13, [x17, #128]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x16, #272]
    sub x13, x13, x5
    add x5, x5, x6, lsl #1
    sub x13, x13, x7
    add x9, x13, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #288]
    ldp x8, x15, [x2, #144]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #304]
    sub x15, x15, x5
    add x5, x5, x6, lsl #1
    sub x15, x15, x7
    add x9, x15, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #16
    ubfx x3, x11, #48, #9
    add x11, x13, x11, asr #57
    orr x3, x3, x11, lsl #9
    stp x4, x3, [x0, #112]
    ubfx x4, x11, #55, #2
    add x11, x14, x11, asr #57
    bfi x4, x11, #2, #57
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #59
    ubfx x3, x11, #5, #52
    movi v31.16b, #255
    ushr v31.2d, v31.2d, #7
    dup v14.2d, x7
    dup v15.2d, x9
    ldp q0, q1, [x1, #320]
    ldr q2, [x2, #160]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    umov x12, v3.d[0]
    umov x13, v3.d[1]
    ldp q8, q9, [x1, #352]
    ldr q10, [x2, #176]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    umov x14, v11.d[0]
    umov x15, v11.d[1]
    add x11, x12, x11, asr #57
    orr x3, x3, x11, lsl #52
    stp x4, x3, [x0, #128]
    ubfx x4, x11, #12, #45
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #45
    ubfx x3, x11, #19, #38
    add x11, x14, x11, asr #57
    orr x3, x3, x11, lsl #38
    stp x4, x3, [x0, #144]
    ubfx x4, x11, #26, #31
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #31
    ubfx x3, x11, #33, #24
    ldp q0, q1, [x1, #384]
    ldr q2, [x2, #192]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    umov x12, v3.d[0]
    umov x13, v3.d[1]
    ldp q8, q9, [x1, #416]
    ldr q10, [x2, #208]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    umov x14, v11.d[0]
    umov x15, v11.d[1]
    add x11, x12, x11, asr #57
    orr x3, x3, x11, lsl #24
    stp x4, x3, [x0, #160]
    ubfx x4, x11, #40, #17
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #17
    ubfx x3, x11, #47, #10
    add x11, x14, x11, asr #57
    orr x3, x3, x11, lsl #10
    stp x4, x3, [x0, #176]
    ubfx x4, x11, #54, #3
    add x11, x15, x11, asr #57
    bfi x4, x11, #3, #57
    ldp q0, q1, [x1, #448]
    ldr q2, [x2, #224]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    umov x12, v3.d[0]
    umov x13, v3.d[1]
    ldp q8, q9, [x1, #480]
    ldr q10, [x2, #240]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    umov x14, v11.d[0]
    umov x15, v11.d[1]
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #60
    ubfx x3, x11, #4, #53
    add x11, x13, x11, asr #57
    orr x3, x3, x11, lsl #53
    stp x4, x3, [x0, #192]
    ubfx x4, x11, #11, #46
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #46
    ubfx x3, x11, #18, #39
    add x11, x15, x11, asr #57
    orr x3, x3, x11, lsl #39
    stp x4, x3, [x0, #208]
    ubfx x4, x11, #25, #32
    add x1, x1, #512
    ldp q0, q1, [x1, #0]
    ldr q2, [x2, #256]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    umov x12, v3.d[0]
    umov x13, v3.d[1]
    ldp q8, q9, [x1, #32]
    ldr q10, [x2, #272]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    umov x14, v11.d[0]
    umov x15, v11.d[1]
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #32
    ubfx x3, x11, #32, #25
    add x11, x13, x11, asr #57
    orr x3, x3, x11, lsl #25
    stp x4, x3, [x0, #224]
    ubfx x4, x11, #39, #18
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #18
    ubfx x3, x11, #46, #11
    add x11, x15, x11, asr #57
    orr x3, x3, x11, lsl #11
    stp x4, x3, [x0, #240]
    ubfx x4, x11, #53, #4
    ldp q0, q1, [x1, #64]
    ldr q2, [x2, #288]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    umov x12, v3.d[0]
    umov x13, v3.d[1]
    ldp q8, q9, [x1, #96]
    ldr q10, [x2, #304]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    umov x14, v11.d[0]
    umov x15, v11.d[1]
    add x11, x12, x11, asr #57
    bfi x4, x11, #4, #57
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #61
    ubfx x3, x11, #3, #54
    add x11, x14, x11, asr #57
    orr x3, x3, x11, lsl #54
    stp x4, x3, [x0, #256]
    ubfx x4, x11, #10, #47
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #47
    ubfx x3, x11, #17, #40
    ldp q0, q1, [x1, #128]
    ldr q2, [x2, #320]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    umov x12, v3.d[0]
    umov x13, v3.d[1]
    ldp q8, q9, [x1, #160]
    ldr q10, [x2, #336]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    umov x14, v11.d[0]
    umov x15, v11.d[1]
    add x11, x12, x11, asr #57
    orr x3, x3, x11, lsl #40
    stp x4, x3, [x0, #272]
    ubfx x4, x11, #24, #33
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #33
    ubfx x3, x11, #31, #26
    add x11, x14, x11, asr #57
    orr x3, x3, x11, lsl #26
    stp x4, x3, [x0, #288]
    ubfx x4, x11, #38, #19
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #19
    ubfx x3, x11, #45, #12
    ldp q0, q1, [x1, #192]
    ldr q2, [x2, #352]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    umov x12, v3.d[0]
    umov x13, v3.d[1]
    ldp q8, q9, [x1, #224]
    ldr q10, [x2, #368]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    umov x14, v11.d[0]
    umov x15, v11.d[1]
    add x11, x12, x11, asr #57
    orr x3, x3, x11, lsl #12
    stp x4, x3, [x0, #304]
    ubfx x4, x11, #52, #5
    add x11, x13, x11, asr #57
    bfi x4, x11, #5, #57
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #62
    ubfx x3, x11, #2, #55
    add x11, x15, x11, asr #57
    orr x3, x3, x11, lsl #55
    stp x4, x3, [x0, #320]
    ubfx x4, x11, #9, #48
    ldp q0, q1, [x1, #256]
    ldr q2, [x2, #384]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    umov x12, v3.d[0]
    umov x13, v3.d[1]
    ldp q8, q9, [x1, #288]
    ldr q10, [x2, #400]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    umov x14, v11.d[0]
    umov x15, v11.d[1]
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #48
    ubfx x3, x11, #16, #41
    add x11, x13, x11, asr #57
    orr x3, x3, x11, lsl #41
    stp x4, x3, [x0, #336]
    ubfx x4, x11, #23, #34
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #34
    ubfx x3, x11, #30, #27
    add x11, x15, x11, asr #57
    orr x3, x3, x11, lsl #27
    stp x4, x3, [x0, #352]
    ubfx x4, x11, #37, #20
    ldp q0, q1, [x1, #320]
    ldr q2, [x2, #416]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    umov x12, v3.d[0]
    umov x13, v3.d[1]
    ldp q8, q9, [x1, #352]
    ldr q10, [x2, #432]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    umov x14, v11.d[0]
    umov x15, v11.d[1]
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #20
    ubfx x3, x11, #44, #13
    add x11, x13, x11, asr #57
    orr x3, x3, x11, lsl #13
    stp x4, x3, [x0, #368]
    ubfx x4, x11, #51, #6
    add x11, x14, x11, asr #57
    bfi x4, x11, #6, #57
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #63
    ubfx x3, x11, #1, #56
    ldp q0, q1, [x1, #384]
    ldr q2, [x2, #448]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    umov x12, v3.d[0]
    umov x13, v3.d[1]
    ldp q8, q9, [x1, #416]
    ldr q10, [x2, #464]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    umov x14, v11.d[0]
    umov x15, v11.d[1]
    add x11, x12, x11, asr #57
    orr x3, x3, x11, lsl #56
    stp x4, x3, [x0, #384]
    ubfx x4, x11, #8, #49
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #49
    ubfx x3, x11, #15, #42
    add x11, x14, x11, asr #57
    orr x3, x3, x11, lsl #42
    stp x4, x3, [x0, #400]
    ubfx x4, x11, #22, #35
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #35
    ubfx x3, x11, #29, #28
    ldp q0, q1, [x1, #448]
    ldr q2, [x2, #480]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    umov x12, v3.d[0]
    umov x13, v3.d[1]
    ldp q8, q9, [x1, #480]
    ldr q10, [x2, #496]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    umov x14, v11.d[0]
    umov x15, v11.d[1]
    add x11, x12, x11, asr #57
    orr x3, x3, x11, lsl #28
    stp x4, x3, [x0, #416]
    ubfx x4, x11, #36, #21
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #21
    ubfx x3, x11, #43, #14
    add x11, x14, x11, asr #57
    orr x3, x3, x11, lsl #14
    stp x4, x3, [x0, #432]
    ubfx x4, x11, #50, #7
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #7
    mov x3, #0
    add x1, x1, #512
    add x2, x2, #512
    ldp q0, q1, [x1, #0]
    ldr q2, [x2, #0]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    umov x12, v3.d[0]
    umov x13, v3.d[1]
    ldp q8, q9, [x1, #32]
    ldr q10, [x2, #16]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    umov x14, v11.d[0]
    umov x15, v11.d[1]
    add x11, x12, x11, asr #57
    bfi x3, x11, #0, #57
    add x11, x13, x11, asr #57
    orr x3, x3, x11, lsl #57
    stp x4, x3, [x0, #448]
    ubfx x4, x11, #7, #50
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #50
    ubfx x3, x11, #14, #43
    add x11, x15, x11, asr #57
    orr x3, x3, x11, lsl #43
    stp x4, x3, [x0, #464]
    ubfx x4, x11, #21, #36
    ldp q0, q1, [x1, #64]
    ldr q2, [x2, #32]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    umov x12, v3.d[0]
    umov x13, v3.d[1]
    ldp q8, q9, [x1, #96]
    ldr q10, [x2, #48]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    umov x14, v11.d[0]
    umov x15, v11.d[1]
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #36
    ubfx x3, x11, #28, #29
    add x11, x13, x11, asr #57
    orr x3, x3, x11, lsl #29
    stp x4, x3, [x0, #480]
    ubfx x4, x11, #35, #22
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #22
    ubfx x3, x11, #42, #15
    add x11, x15, x11, asr #57
    orr x3, x3, x11, lsl #15
    stp x4, x3, [x0, #496]
    ubfx x4, x11, #49, #8
    ldp q0, q1, [x1, #128]
    ldr q2, [x2, #64]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    umov x12, v3.d[0]
    umov x13, v3.d[1]
    ldp q8, q9, [x1, #160]
    ldr q10, [x2, #80]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    umov x14, v11.d[0]
    umov x15, v11.d[1]
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #8
    ubfx x3, x11, #56, #1
    add x11, x13, x11, asr #57
    bfi x3, x11, #1, #57
    add x11, x14, x11, asr #57
    orr x3, x3, x11, lsl #58
    add x0, x0, #512
    stp x4, x3, [x0, #0]
    ubfx x4, x11, #6, #51
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #51
    ubfx x3, x11, #13, #44
    ldp q0, q1, [x1, #192]
    ldr q2, [x2, #96]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    umov x12, v3.d[0]
    umov x13, v3.d[1]
    ldp q8, q9, [x1, #224]
    ldr q10, [x2, #112]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v13.2d, v12.2d, #1
    ssra v15.2d, v13.2d, #28
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    umov x14, v11.d[0]
    umov x15, v11.d[1]
    add x11, x12, x11, asr #57
    orr x3, x3, x11, lsl #44
    stp x4, x3, [x0, #16]
    ubfx x4, x11, #20, #37
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #37
    ubfx x3, x11, #27, #30
    add x11, x14, x11, asr #57
    orr x3, x3, x11, lsl #30
    stp x4, x3, [x0, #32]
    ubfx x4, x11, #34, #23
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #23
    ubfx x3, x11, #41, #16
    ldp q0, q1, [x1, #256]
    ldr q2, [x2, #128]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v5.2d, v4.2d, #1
    ssra v7.2d, v5.2d, #28
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    umov x12, v3.d[0]
    umov x13, v3.d[1]
    ldp q8, q9, [x1, #288]
    ldr q10, [x2, #144]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v13.2d, v12.2d, #1
    ssra v15.2d, v13.2d, #28
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    umov x14, v11.d[0]
    umov x15, v11.d[1]
    add x11, x12, x11, asr #57
    orr x3, x3, x11, lsl #16
    stp x4, x3, [x0, #48]
    ubfx x4, x11, #48, #9
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #9
    ubfx x3, x11, #55, #2
    add x11, x14, x11, asr #57
    bfi x3, x11, #2, #57
    add x11, x15, x11, asr #57
    orr x3, x3, x11, lsl #59
    stp x4, x3, [x0, #64]
    ubfx x4, x11, #5, #52
    ldp q0, q1, [x1, #320]
    ldr q2, [x2, #160]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v5.2d, v4.2d, #1
    ssra v7.2d, v5.2d, #28
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    umov x12, v3.d[0]
    umov x13, v3.d[1]
    ldp q8, q9, [x1, #352]
    ldr q10, [x2, #176]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v13.2d, v12.2d, #1
    ssra v15.2d, v13.2d, #28
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    umov x14, v11.d[0]
    umov x15, v11.d[1]
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #52
    ubfx x3, x11, #12, #45
    add x11, x13, x11, asr #57
    orr x3, x3, x11, lsl #45
    stp x4, x3, [x0, #80]
    ubfx x4, x11, #19, #38
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #38
    ubfx x3, x11, #26, #31
    add x11, x15, x11, asr #57
    orr x3, x3, x11, lsl #31
    stp x4, x3, [x0, #96]
    ubfx x4, x11, #33, #24
    ldp q0, q1, [x1, #384]
    ldr q2, [x2, #192]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v5.2d, v4.2d, #1
    ssra v7.2d, v5.2d, #28
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    umov x12, v3.d[0]
    umov x13, v3.d[1]
    ldp q8, q9, [x1, #416]
    ldr q10, [x2, #208]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v13.2d, v12.2d, #1
    ssra v15.2d, v13.2d, #28
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    umov x14, v11.d[0]
    umov x15, v11.d[1]
    umov x7, v14.d[1]
    umov x9, v15.d[1]
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #24
    ubfx x3, x11, #40, #17
    add x11, x13, x11, asr #57
    orr x3, x3, x11, lsl #17
    stp x4, x3, [x0, #112]
    ubfx x4, x11, #47, #10
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #10
    ubfx x3, x11, #54, #3
    add x11, x15, x11, asr #57
    bfi x3, x11, #3, #57
slothy_zone0_begin:
// CFGpreprocessor v1 input=4563451264c1f1f2b80fa6a62b29c484b9a5f1e90d581ba75383cd24c2d50c7b preset=gq1 seed=12 iterations=512 latency=0 contention=0 ooo=0 rob=off
    ldp x5, x6, [x1, #448]
    ldp x8, x13, [x2, #224]
    add x<half_even_dag3>, x7, x5, asr #1
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x<half_even_dag3>, asr #28
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #464]
    ldp x8, x15, [x2, #240]
    sub x13, x13, x5
    add x<half_even_dag12>, x6, x5, asr #1
    add x5, x5, x6, lsl #1
    sub x13, x13, x7
    add x9, x13, x<half_even_dag12>, asr #28
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #480]
    sub x8, x8, x5
    add x<half_even_dag22>, x7, x5, asr #1
    sub x8, x8, x6
    add x5, x5, x7, lsl #1
    add x10, x8, x<half_even_dag22>, asr #28
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #496]
    sub x15, x15, x5
    add x<half_even>, x6, x5, asr #1
    add x5, x5, x6, lsl #1
    sub x15, x15, x7
    add x9, x15, x<half_even>, asr #28
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
slothy_zone0_end:
    add x11, x12, x11, asr #57
    orr x3, x3, x11, lsl #60
    stp x4, x3, [x0, #128]
    ubfx x4, x11, #4, #53
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #53
    ubfx x3, x11, #11, #46
    add x11, x14, x11, asr #57
    orr x3, x3, x11, lsl #46
    stp x4, x3, [x0, #144]
    ubfx x4, x11, #18, #39
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #39
    ubfx x3, x11, #25, #32
    add x1, x1, #512
slothy_zone1_begin:
    ldp x5, x6, [x1, #0]
    ldp x8, x13, [x2, #256]
    add x<half_even_dag3>, x7, x5, asr #1
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x<half_even_dag3>, asr #28
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #16]
    ldp x8, x15, [x2, #272]
    sub x13, x13, x5
    add x<half_even_dag12>, x6, x5, asr #1
    add x5, x5, x6, lsl #1
    sub x13, x13, x7
    add x9, x13, x<half_even_dag12>, asr #28
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x1, #32]
    sub x8, x8, x5
    add x<half_even_dag22>, x7, x5, asr #1
    sub x8, x8, x6
    add x5, x5, x7, lsl #1
    add x10, x8, x<half_even_dag22>, asr #28
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x1, #48]
    sub x15, x15, x5
    add x<half_even>, x6, x5, asr #1
    add x5, x5, x6, lsl #1
    sub x15, x15, x7
    add x9, x15, x<half_even>, asr #28
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
slothy_zone1_end:
    add x11, x12, x11, asr #57
    orr x3, x3, x11, lsl #32
    stp x4, x3, [x0, #160]
    ubfx x4, x11, #32, #25
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #25
    ubfx x3, x11, #39, #18
    add x11, x14, x11, asr #57
    orr x3, x3, x11, lsl #18
    stp x4, x3, [x0, #176]
    ubfx x4, x11, #46, #11
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #11
    ubfx x3, x11, #53, #4
    dup v14.2d, x7
    dup v15.2d, x9
    ldp q0, q1, [x1, #64]
    ldr q2, [x2, #288]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v5.2d, v4.2d, #1
    ssra v7.2d, v5.2d, #28
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    umov x12, v3.d[0]
    umov x13, v3.d[1]
    ldp q8, q9, [x1, #96]
    ldr q10, [x2, #304]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v13.2d, v12.2d, #1
    ssra v15.2d, v13.2d, #28
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    umov x14, v11.d[0]
    umov x15, v11.d[1]
    add x11, x12, x11, asr #57
    bfi x3, x11, #4, #57
    add x11, x13, x11, asr #57
    orr x3, x3, x11, lsl #61
    stp x4, x3, [x0, #192]
    ubfx x4, x11, #3, #54
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #54
    ubfx x3, x11, #10, #47
    add x11, x15, x11, asr #57
    orr x3, x3, x11, lsl #47
    stp x4, x3, [x0, #208]
    ubfx x4, x11, #17, #40
    ldp q0, q1, [x1, #128]
    ldr q2, [x2, #320]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v5.2d, v4.2d, #1
    ssra v7.2d, v5.2d, #28
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    umov x12, v3.d[0]
    umov x13, v3.d[1]
    ldp q8, q9, [x1, #160]
    ldr q10, [x2, #336]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v13.2d, v12.2d, #1
    ssra v15.2d, v13.2d, #28
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    umov x14, v11.d[0]
    umov x15, v11.d[1]
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #40
    ubfx x3, x11, #24, #33
    add x11, x13, x11, asr #57
    orr x3, x3, x11, lsl #33
    stp x4, x3, [x0, #224]
    ubfx x4, x11, #31, #26
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #26
    ubfx x3, x11, #38, #19
    add x11, x15, x11, asr #57
    orr x3, x3, x11, lsl #19
    stp x4, x3, [x0, #240]
    ubfx x4, x11, #45, #12
    ldp q0, q1, [x1, #192]
    ldr q2, [x2, #352]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v5.2d, v4.2d, #1
    ssra v7.2d, v5.2d, #28
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    umov x12, v3.d[0]
    umov x13, v3.d[1]
    ldp q8, q9, [x1, #224]
    ldr q10, [x2, #368]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v13.2d, v12.2d, #1
    ssra v15.2d, v13.2d, #28
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    umov x14, v11.d[0]
    umov x15, v11.d[1]
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #12
    ubfx x3, x11, #52, #5
    add x11, x13, x11, asr #57
    bfi x3, x11, #5, #57
    add x11, x14, x11, asr #57
    orr x3, x3, x11, lsl #62
    stp x4, x3, [x0, #256]
    ubfx x4, x11, #2, #55
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #55
    ubfx x3, x11, #9, #48
    ldp q0, q1, [x1, #256]
    ldr q2, [x2, #384]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v5.2d, v4.2d, #1
    ssra v7.2d, v5.2d, #28
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    umov x12, v3.d[0]
    umov x13, v3.d[1]
    ldp q8, q9, [x1, #288]
    ldr q10, [x2, #400]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v13.2d, v12.2d, #1
    ssra v15.2d, v13.2d, #28
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    umov x14, v11.d[0]
    umov x15, v11.d[1]
    add x11, x12, x11, asr #57
    orr x3, x3, x11, lsl #48
    stp x4, x3, [x0, #272]
    ubfx x4, x11, #16, #41
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #41
    ubfx x3, x11, #23, #34
    add x11, x14, x11, asr #57
    orr x3, x3, x11, lsl #34
    stp x4, x3, [x0, #288]
    ubfx x4, x11, #30, #27
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #27
    ubfx x3, x11, #37, #20
    ldp q0, q1, [x1, #320]
    ldr q2, [x2, #416]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v5.2d, v4.2d, #1
    ssra v7.2d, v5.2d, #28
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    umov x12, v3.d[0]
    umov x13, v3.d[1]
    ldp q8, q9, [x1, #352]
    ldr q10, [x2, #432]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v13.2d, v12.2d, #1
    ssra v15.2d, v13.2d, #28
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    umov x14, v11.d[0]
    umov x15, v11.d[1]
    add x11, x12, x11, asr #57
    orr x3, x3, x11, lsl #20
    stp x4, x3, [x0, #304]
    ubfx x4, x11, #44, #13
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #13
    ubfx x3, x11, #51, #6
    add x11, x14, x11, asr #57
    bfi x3, x11, #6, #57
    add x11, x15, x11, asr #57
    orr x3, x3, x11, lsl #63
    stp x4, x3, [x0, #320]
    ubfx x4, x11, #1, #56
    ldp q0, q1, [x1, #384]
    ldr q2, [x2, #448]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v5.2d, v4.2d, #1
    ssra v7.2d, v5.2d, #28
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    umov x12, v3.d[0]
    umov x13, v3.d[1]
    ldp q8, q9, [x1, #416]
    ldr q10, [x2, #464]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v13.2d, v12.2d, #1
    ssra v15.2d, v13.2d, #28
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    umov x14, v11.d[0]
    umov x15, v11.d[1]
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #56
    ubfx x3, x11, #8, #49
    add x11, x13, x11, asr #57
    orr x3, x3, x11, lsl #49
    stp x4, x3, [x0, #336]
    ubfx x4, x11, #15, #42
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #42
    ubfx x3, x11, #22, #35
    add x11, x15, x11, asr #57
    orr x3, x3, x11, lsl #35
    stp x4, x3, [x0, #352]
    ubfx x4, x11, #29, #28
    ldp q0, q1, [x1, #448]
    ldr q2, [x2, #480]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v5.2d, v4.2d, #1
    ssra v7.2d, v5.2d, #28
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    umov x12, v3.d[0]
    umov x13, v3.d[1]
    ldp q8, q9, [x1, #480]
    ldr q10, [x2, #496]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v13.2d, v12.2d, #1
    ssra v15.2d, v13.2d, #28
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    umov x14, v11.d[0]
    umov x15, v11.d[1]
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #28
    ubfx x3, x11, #36, #21
    add x11, x13, x11, asr #57
    orr x3, x3, x11, lsl #21
    stp x4, x3, [x0, #368]
    ubfx x4, x11, #43, #14
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #14
    ubfx x3, x11, #50, #7
    add x11, x15, x11, asr #57
    orr x3, x3, x11, lsl #7
    stp x4, x3, [x0, #384]
    mov x4, #0
    add x1, x1, #512
    add x2, x2, #512
    ldp q0, q1, [x1, #0]
    ldr q2, [x2, #0]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v5.2d, v4.2d, #1
    ssra v7.2d, v5.2d, #28
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    umov x12, v3.d[0]
    umov x13, v3.d[1]
    ldp q8, q9, [x1, #32]
    ldr q10, [x2, #16]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v13.2d, v12.2d, #1
    ssra v15.2d, v13.2d, #28
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    umov x14, v11.d[0]
    umov x15, v11.d[1]
    add x11, x12, x11, asr #57
    bfi x4, x11, #0, #57
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #57
    ubfx x3, x11, #7, #50
    add x11, x14, x11, asr #57
    orr x3, x3, x11, lsl #50
    stp x4, x3, [x0, #400]
    ubfx x4, x11, #14, #43
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #43
    ubfx x3, x11, #21, #36
    ldp q0, q1, [x1, #64]
    ldr q2, [x2, #32]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v5.2d, v4.2d, #1
    ssra v7.2d, v5.2d, #28
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    umov x12, v3.d[0]
    umov x13, v3.d[1]
    ldp q8, q9, [x1, #96]
    ldr q10, [x2, #48]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v13.2d, v12.2d, #1
    ssra v15.2d, v13.2d, #28
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    umov x14, v11.d[0]
    umov x15, v11.d[1]
    add x11, x12, x11, asr #57
    orr x3, x3, x11, lsl #36
    stp x4, x3, [x0, #416]
    ubfx x4, x11, #28, #29
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #29
    ubfx x3, x11, #35, #22
    add x11, x14, x11, asr #57
    orr x3, x3, x11, lsl #22
    stp x4, x3, [x0, #432]
    ubfx x4, x11, #42, #15
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #15
    ubfx x3, x11, #49, #8
    ldp q0, q1, [x1, #128]
    ldr q2, [x2, #64]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    umov x12, v3.d[0]
    umov x13, v3.d[1]
    ldp q8, q9, [x1, #160]
    ldr q10, [x2, #80]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    umov x14, v11.d[0]
    umov x15, v11.d[1]
    add x11, x12, x11, asr #57
    orr x3, x3, x11, lsl #8
    stp x4, x3, [x0, #448]
    ubfx x4, x11, #56, #1
    add x11, x13, x11, asr #57
    bfi x4, x11, #1, #57
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #58
    ubfx x3, x11, #6, #51
    add x11, x15, x11, asr #57
    orr x3, x3, x11, lsl #51
    stp x4, x3, [x0, #464]
    ubfx x4, x11, #13, #44
    ldp q0, q1, [x1, #192]
    ldr q2, [x2, #96]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    umov x12, v3.d[0]
    umov x13, v3.d[1]
    ldp q8, q9, [x1, #224]
    ldr q10, [x2, #112]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    umov x14, v11.d[0]
    umov x15, v11.d[1]
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #44
    ubfx x3, x11, #20, #37
    add x11, x13, x11, asr #57
    orr x3, x3, x11, lsl #37
    stp x4, x3, [x0, #480]
    ubfx x4, x11, #27, #30
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #30
    ubfx x3, x11, #34, #23
    add x11, x15, x11, asr #57
    orr x3, x3, x11, lsl #23
    stp x4, x3, [x0, #496]
    ubfx x4, x11, #41, #16
    ldp q0, q1, [x1, #256]
    ldr q2, [x2, #128]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    umov x12, v3.d[0]
    umov x13, v3.d[1]
    ldp q8, q9, [x1, #288]
    ldr q10, [x2, #144]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    umov x14, v11.d[0]
    umov x15, v11.d[1]
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #16
    ubfx x3, x11, #48, #9
    add x11, x13, x11, asr #57
    orr x3, x3, x11, lsl #9
    add x0, x0, #512
    stp x4, x3, [x0, #0]
    ubfx x4, x11, #55, #2
    add x11, x14, x11, asr #57
    bfi x4, x11, #2, #57
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #59
    ubfx x3, x11, #5, #52
    ldp q0, q1, [x1, #320]
    ldr q2, [x2, #160]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    umov x12, v3.d[0]
    umov x13, v3.d[1]
    ldp q8, q9, [x1, #352]
    ldr q10, [x2, #176]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    umov x14, v11.d[0]
    umov x15, v11.d[1]
    add x11, x12, x11, asr #57
    orr x3, x3, x11, lsl #52
    stp x4, x3, [x0, #16]
    ubfx x4, x11, #12, #45
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #45
    ubfx x3, x11, #19, #38
    add x11, x14, x11, asr #57
    orr x3, x3, x11, lsl #38
    stp x4, x3, [x0, #32]
    ubfx x4, x11, #26, #31
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #31
    ubfx x3, x11, #33, #24
    ldp q0, q1, [x1, #384]
    ldr q2, [x2, #192]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    umov x12, v3.d[0]
    umov x13, v3.d[1]
    ldp q8, q9, [x1, #416]
    ldr q10, [x2, #208]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    umov x14, v11.d[0]
    umov x15, v11.d[1]
    add x11, x12, x11, asr #57
    orr x3, x3, x11, lsl #24
    stp x4, x3, [x0, #48]
    ubfx x4, x11, #40, #17
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #17
    ubfx x3, x11, #47, #10
    add x11, x14, x11, asr #57
    orr x3, x3, x11, lsl #10
    stp x4, x3, [x0, #64]
    ubfx x4, x11, #54, #3
    add x11, x15, x11, asr #57
    bfi x4, x11, #3, #57
    ldp q0, q1, [x1, #448]
    ldr q2, [x2, #224]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    umov x12, v3.d[0]
    umov x13, v3.d[1]
    ldp q8, q9, [x1, #480]
    ldr q10, [x2, #240]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    umov x14, v11.d[0]
    umov x15, v11.d[1]
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #60
    ubfx x3, x11, #4, #53
    add x11, x13, x11, asr #57
    orr x3, x3, x11, lsl #53
    stp x4, x3, [x0, #80]
    ubfx x4, x11, #11, #46
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #46
    ubfx x3, x11, #18, #39
    add x11, x15, x11, asr #57
    orr x3, x3, x11, lsl #39
    stp x4, x3, [x0, #96]
    ubfx x4, x11, #25, #32
    add x1, x1, #512
    ldp q0, q1, [x1, #0]
    ldr q2, [x2, #256]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    umov x12, v3.d[0]
    umov x13, v3.d[1]
    ldp q8, q9, [x1, #32]
    ldr q10, [x2, #272]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    umov x14, v11.d[0]
    umov x15, v11.d[1]
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #32
    ubfx x3, x11, #32, #25
    add x11, x13, x11, asr #57
    orr x3, x3, x11, lsl #25
    stp x4, x3, [x0, #112]
    ubfx x4, x11, #39, #18
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #18
    ubfx x3, x11, #46, #11
    add x11, x15, x11, asr #57
    orr x3, x3, x11, lsl #11
    stp x4, x3, [x0, #128]
    ubfx x4, x11, #53, #4
    ldp q0, q1, [x1, #64]
    ldr q2, [x2, #288]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    umov x12, v3.d[0]
    umov x13, v3.d[1]
    ldp q8, q9, [x1, #96]
    ldr q10, [x2, #304]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    umov x14, v11.d[0]
    umov x15, v11.d[1]
    add x11, x12, x11, asr #57
    bfi x4, x11, #4, #57
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #61
    ubfx x3, x11, #3, #54
    add x11, x14, x11, asr #57
    orr x3, x3, x11, lsl #54
    stp x4, x3, [x0, #144]
    ubfx x4, x11, #10, #47
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #47
    ubfx x3, x11, #17, #40
    ldp q0, q1, [x1, #128]
    ldr q2, [x2, #320]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    umov x12, v3.d[0]
    umov x13, v3.d[1]
    ldp q8, q9, [x1, #160]
    ldr q10, [x2, #336]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    umov x14, v11.d[0]
    umov x15, v11.d[1]
    add x11, x12, x11, asr #57
    orr x3, x3, x11, lsl #40
    stp x4, x3, [x0, #160]
    ubfx x4, x11, #24, #33
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #33
    ubfx x3, x11, #31, #26
    add x11, x14, x11, asr #57
    orr x3, x3, x11, lsl #26
    stp x4, x3, [x0, #176]
    ubfx x4, x11, #38, #19
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #19
    ubfx x3, x11, #45, #12
    ldp q0, q1, [x1, #192]
    ldr q2, [x2, #352]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    umov x12, v3.d[0]
    umov x13, v3.d[1]
    ldp q8, q9, [x1, #224]
    ldr q10, [x2, #368]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    umov x14, v11.d[0]
    umov x15, v11.d[1]
    add x11, x12, x11, asr #57
    orr x3, x3, x11, lsl #12
    stp x4, x3, [x0, #192]
    ubfx x4, x11, #52, #5
    add x11, x13, x11, asr #57
    bfi x4, x11, #5, #57
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #62
    ubfx x3, x11, #2, #55
    add x11, x15, x11, asr #57
    orr x3, x3, x11, lsl #55
    stp x4, x3, [x0, #208]
    ubfx x4, x11, #9, #48
    ldp q0, q1, [x1, #256]
    ldr q2, [x2, #384]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    umov x12, v3.d[0]
    umov x13, v3.d[1]
    ldp q8, q9, [x1, #288]
    ldr q10, [x2, #400]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    umov x14, v11.d[0]
    umov x15, v11.d[1]
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #48
    ubfx x3, x11, #16, #41
    add x11, x13, x11, asr #57
    orr x3, x3, x11, lsl #41
    stp x4, x3, [x0, #224]
    ubfx x4, x11, #23, #34
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #34
    ubfx x3, x11, #30, #27
    add x11, x15, x11, asr #57
    orr x3, x3, x11, lsl #27
    stp x4, x3, [x0, #240]
    ubfx x4, x11, #37, #20
    ldp q0, q1, [x1, #320]
    ldr q2, [x2, #416]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    umov x12, v3.d[0]
    umov x13, v3.d[1]
    ldp q8, q9, [x1, #352]
    ldr q10, [x2, #432]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    umov x14, v11.d[0]
    umov x15, v11.d[1]
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #20
    ubfx x3, x11, #44, #13
    add x11, x13, x11, asr #57
    orr x3, x3, x11, lsl #13
    stp x4, x3, [x0, #256]
    ubfx x4, x11, #51, #6
    add x11, x14, x11, asr #57
    bfi x4, x11, #6, #57
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #63
    ubfx x3, x11, #1, #56
    ldp q0, q1, [x1, #384]
    ldr q2, [x2, #448]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    umov x12, v3.d[0]
    umov x13, v3.d[1]
    ldp q8, q9, [x1, #416]
    ldr q10, [x2, #464]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    umov x14, v11.d[0]
    umov x15, v11.d[1]
    add x11, x12, x11, asr #57
    orr x3, x3, x11, lsl #56
    stp x4, x3, [x0, #272]
    ubfx x4, x11, #8, #49
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #49
    ubfx x3, x11, #15, #42
    add x11, x14, x11, asr #57
    orr x3, x3, x11, lsl #42
    stp x4, x3, [x0, #288]
    ubfx x4, x11, #22, #35
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #35
    ubfx x3, x11, #29, #28
    ldp q0, q1, [x1, #448]
    ldr q2, [x2, #480]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    umov x12, v3.d[0]
    umov x13, v3.d[1]
    ldp q8, q9, [x1, #480]
    ldr q10, [x2, #496]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    umov x14, v11.d[0]
    umov x15, v11.d[1]
    add x11, x12, x11, asr #57
    orr x3, x3, x11, lsl #28
    stp x4, x3, [x0, #304]
    ubfx x4, x11, #36, #21
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #21
    ubfx x3, x11, #43, #14
    add x11, x14, x11, asr #57
    orr x3, x3, x11, lsl #14
    stp x4, x3, [x0, #320]
    ubfx x4, x11, #50, #7
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #7
    mov x3, #0
    add x1, x1, #512
    add x2, x2, #512
    ldp q0, q1, [x1, #0]
    ldr q2, [x2, #0]
    addp v3.2d, v0.2d, v1.2d
    zip2 v6.2d, v0.2d, v1.2d
    zip1 v4.2d, v0.2d, v1.2d
    ext v5.16b, v14.16b, v6.16b, #8
    sub v7.2d, v2.2d, v3.2d
    shl v3.2d, v5.2d, #1
    add v3.2d, v3.2d, v4.2d
    ssra v7.2d, v3.2d, #29
    sli v3.2d, v7.2d, #29
    ext v5.16b, v15.16b, v7.16b, #8
    and v3.16b, v3.16b, v31.16b
    ssra v3.2d, v5.2d, #28
    umov x12, v3.d[0]
    umov x13, v3.d[1]
    ldp q8, q9, [x1, #32]
    ldr q10, [x2, #16]
    addp v11.2d, v8.2d, v9.2d
    zip2 v14.2d, v8.2d, v9.2d
    zip1 v12.2d, v8.2d, v9.2d
    ext v13.16b, v6.16b, v14.16b, #8
    sub v15.2d, v10.2d, v11.2d
    shl v11.2d, v13.2d, #1
    add v11.2d, v11.2d, v12.2d
    ssra v15.2d, v11.2d, #29
    sli v11.2d, v15.2d, #29
    ext v13.16b, v7.16b, v15.16b, #8
    and v11.16b, v11.16b, v31.16b
    ssra v11.2d, v13.2d, #28
    umov x14, v11.d[0]
    umov x15, v11.d[1]
    umov x7, v14.d[1]
    umov x9, v15.d[1]
    add x11, x12, x11, asr #57
    bfi x3, x11, #0, #57
    add x11, x13, x11, asr #57
    orr x3, x3, x11, lsl #57
    stp x4, x3, [x0, #336]
    ubfx x4, x11, #7, #50
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #50
    ubfx x3, x11, #14, #43
    add x11, x15, x11, asr #57
    orr x3, x3, x11, lsl #43
    stp x4, x3, [x0, #352]
    ubfx x4, x11, #21, #36
    ldp x5, x6, [x1, #64]
    ldp x8, x13, [x2, #32]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x1, #80]
    sub x13, x13, x5
    add x5, x5, x6, lsl #1
    sub x13, x13, x7
    add x9, x13, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    add x16, sp, #1, lsl #12
    add x16, x16, #2128
    add x17, x16, #416
    ldp x5, x6, [x16, #0]
    ldp x8, x15, [x17, #0]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x16, #16]
    sub x15, x15, x5
    add x5, x5, x6, lsl #1
    sub x15, x15, x7
    add x9, x15, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #36
    ubfx x3, x11, #28, #29
    add x11, x13, x11, asr #57
    orr x3, x3, x11, lsl #29
    stp x4, x3, [x0, #368]
    ubfx x4, x11, #35, #22
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #22
    ubfx x3, x11, #42, #15
    add x11, x15, x11, asr #57
    orr x3, x3, x11, lsl #15
    stp x4, x3, [x0, #384]
    ubfx x4, x11, #49, #8
    ldp x5, x6, [x16, #32]
    ldp x8, x13, [x17, #16]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x16, #48]
    sub x13, x13, x5
    add x5, x5, x6, lsl #1
    sub x13, x13, x7
    add x9, x13, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x16, #64]
    ldp x8, x15, [x17, #32]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x16, #80]
    sub x15, x15, x5
    add x5, x5, x6, lsl #1
    sub x15, x15, x7
    add x9, x15, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #8
    ubfx x3, x11, #56, #1
    add x11, x13, x11, asr #57
    bfi x3, x11, #1, #57
    add x11, x14, x11, asr #57
    orr x3, x3, x11, lsl #58
    stp x4, x3, [x0, #400]
    ubfx x4, x11, #6, #51
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #51
    ubfx x3, x11, #13, #44
    ldp x5, x6, [x16, #96]
    ldp x8, x13, [x17, #48]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x16, #112]
    sub x13, x13, x5
    add x5, x5, x6, lsl #1
    sub x13, x13, x7
    add x9, x13, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x16, #128]
    ldp x8, x15, [x17, #64]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x16, #144]
    sub x15, x15, x5
    add x5, x5, x6, lsl #1
    sub x15, x15, x7
    add x9, x15, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x3, x3, x11, lsl #44
    stp x4, x3, [x0, #416]
    ubfx x4, x11, #20, #37
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #37
    ubfx x3, x11, #27, #30
    add x11, x14, x11, asr #57
    orr x3, x3, x11, lsl #30
    stp x4, x3, [x0, #432]
    ubfx x4, x11, #34, #23
    add x11, x15, x11, asr #57
    orr x4, x4, x11, lsl #23
    ubfx x3, x11, #41, #16
    ldp x5, x6, [x16, #160]
    ldp x8, x13, [x17, #80]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x16, #176]
    sub x13, x13, x5
    add x5, x5, x6, lsl #1
    sub x13, x13, x7
    add x9, x13, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x16, #192]
    ldp x8, x15, [x17, #96]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    ldp x5, x7, [x16, #208]
    sub x15, x15, x5
    add x5, x5, x6, lsl #1
    sub x15, x15, x7
    add x9, x15, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x3, x3, x11, lsl #16
    stp x4, x3, [x0, #448]
    ubfx x4, x11, #48, #9
    add x11, x13, x11, asr #57
    orr x4, x4, x11, lsl #9
    ubfx x3, x11, #55, #2
    add x11, x14, x11, asr #57
    bfi x3, x11, #2, #57
    add x11, x15, x11, asr #57
    orr x3, x3, x11, lsl #59
    stp x4, x3, [x0, #464]
    ubfx x4, x11, #5, #52
    ldp x5, x6, [x16, #224]
    ldp x8, x13, [x17, #112]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x12, x5, x9, asr #28
    ldp x5, x7, [x16, #240]
    sub x13, x13, x5
    add x5, x5, x6, lsl #1
    sub x13, x13, x7
    add x9, x13, x5, asr #29
    bfi x5, x9, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x13, x5, x10, asr #28
    ldp x5, x6, [x16, #256]
    ldp x8, x15, [x17, #128]
    sub x8, x8, x5
    add x5, x5, x7, lsl #1
    sub x8, x8, x6
    add x10, x8, x5, asr #29
    bfi x5, x10, #29, #28
    and x5, x5, #0x1ffffffffffffff
    add x14, x5, x9, asr #28
    lsl x5, x6, #1
    add x15, x5, x10, asr #28
    add x11, x12, x11, asr #57
    orr x4, x4, x11, lsl #52
    ubfx x3, x11, #12, #45
    add x11, x13, x11, asr #57
    orr x3, x3, x11, lsl #45
    stp x4, x3, [x0, #480]
    ubfx x4, x11, #19, #38
    add x11, x14, x11, asr #57
    orr x4, x4, x11, lsl #38
    ubfx x3, x11, #26, #31
    add x11, x15, x11, asr #57
    orr x3, x3, x11, lsl #31
    stp x4, x3, [x0, #496]
    add sp, sp, #4064
    add sp, sp, #4, lsl #12
    ldp d14, d15, [sp, #144]
    ldp d12, d13, [sp, #128]
    ldp d10, d11, [sp, #112]
    ldp d8, d9, [sp, #96]
    ldr x30, [sp, #88]
    ldp x27, x28, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #160
    ret
.size mul6144, .-mul6144
.section .rodata
.p2align 4
.p2align 4
.Linterleaved_shifts:
.word 3, 7, 10, 14
.word -29, -25, -22, -18
.word 1, 5, 8, 12
.word -31, -27, -24, -20
.word -9, -5, -2, 2
.word 23, 27, 30, 34
.word -11, -7, -4, 0
.word 21, 25, 28, 32
.Lgrid_round:
    .word -3, -4, -3, -4
    .word 536870912, -1, 536870912, -1
.section .note.GNU-stack,"",%progbits
