// @id: mull_4096bits__25
// @tags: karatsuba, short9, signed-digits, radix57, grouped-projection
// @parent: mull_4096bits__22
// @note: Use a single leaf with X30 available inside each fixed product block.
// @m4-leaf: T030 E C, SHA-256 9d9be82af2939736108e50120b93502d64c4a6eceb2caf6d19a97a805a449dd7.
// @wide-recipe: short9-leading 2 4 65535 0 16 1 0 0 short9-gather 255 255 0 0 16 0 70 255 0
// @region-live-gprs: x3, x4, x5, x6, x7, x8
// @region-live-vectors: v30, v31
// Child archive: mull/8192bits/opt/__49.opt.9934f295bd350ece.s; SHA-256: 9934f295bd350ece7b1bb80e6f356ae70affc6385992099b7328ac53fa17ee05
// x0 receives 1024 bytes. Disjoint x1 and x2 each hold 512 bytes.
// The last two reads end at byte 511. Zero extension replaces the parent guard byte.
// Form 72 pairs of widths 29 and 28 in radix U=2^57.
// E and O denote the diagonal products and S multiplies pair sums.
// T[i]=E[i]+2*O[i-1] and M[i]=S[i]-E[i]-O[i] recover signed coordinates.
// Splitting M instead carries its high part plus the quotient of the packed sum.
// x3 and x4 save O and M or K. x5 holds the last digit and x6,x7 hold word fragments.
// The temporary frame reaches 17072 bytes including callee and caller register saves.
// v30 retains the last even/odd pair and v31 retains the last two mixed coefficients.
// ADDP yields each E+O. Subtraction from S recovers signed M in the 64-bit word ring.
// Shift M left by 64-q to retain only its q low bits. Unsigned accumulation by
// 64-r inserts those bits at position 29. Signed accumulation supplies Mprev>>q.
// Extract each unnormalized total in order and only then propagate the signed carry.
// The low 2 pairs of the left operand and 4 of the right operand are unsigned.
// Every later field uses its signed value plus the preceding raw sign, zero at the cut.
// Successive carries telescope. The high field fits without an outgoing correction.
// Within each short row the signed differences fit 32 bits. E, O and S use 64-bit residues.
// The signed bounds for T and M are at most 123*2^56 before the residual and carry.
// Combine 68 adjacent 16-byte accesses while preserving scratch dependencies.
// Start with the first raw total directly, since its incoming carry is zero.
// For r-bit digits, LSL by 64-r drops all carry bits. EXTR by 64-t inserts
// the t upper bits of the old digit below the next 64-t low bits.
.text
.global mul4096
.p2align 6
.type mul4096, %function
mul4096:
    stp x19, x20, [sp, #-48]!
    stp x21, x22, [sp, #16]
    stp x23, x30, [sp, #32]
    stp x24, x25, [sp, #-48]!
    stp x26, x27, [sp, #16]
    str x28, [sp, #32]
    stp d8, d9, [sp, #-64]!
    stp d10, d11, [sp, #16]
    stp d12, d13, [sp, #32]
    stp d14, d15, [sp, #48]
    sub sp, sp, #2048
    mov x19, x0
    mov x20, x1
    mov x21, x2
    mov x22, sp
    sub sp, sp, #3, lsl #12
    sub sp, sp, #2544
    mov x23, sp
    sub x25, x22, #1152
    mov x0, x22
    add x9, x23, #1152
    add x8, x22, #576
    add x3, x23, #1872
    str xzr, [x23, #5128]
    str xzr, [x23, #6824]
    str xzr, [x23, #8520]
    // Inline .Lsingle_wk_pack_pair and use the saved link register as a temporary.
    add x10, x1, #256
    add x11, x2, #256
    adr x12, .Lsingle_wk_round_shifts
    ldr q31, [x12]
    ldur x6, [x1, #0]
    ldur x7, [x1, #7]
    ldur x13, [x2, #0]
    ldur x14, [x2, #7]
    ldur x15, [x10, #0]
    ldur x16, [x10, #7]
    ldur x17, [x11, #0]
    ldur x24, [x11, #7]
    lsl x26, x6, #7
    lsl x27, x7, #6
    ldur x28, [x1, #128]
    ldur x30, [x1, #135]
    bfxil x26, x26, #4, #32
    bfxil x27, x27, #4, #32
    lsl x6, x13, #7
    fmov d2, x26
    mov v2.d[1], x27
    ldur x7, [x2, #128]
    bfxil x6, x6, #4, #32
    lsl x13, x14, #6
    ldur x26, [x2, #135]
    bfxil x13, x13, #4, #32
    lsl x27, x15, #3
    fmov d3, x6
    lsl x14, x16, #2
    ldur x15, [x10, #128]
    bfxil x27, x27, #4, #32
    bfxil x14, x14, #4, #32
    ldur x6, [x10, #135]
    mov v3.d[1], x13
    lsl x16, x17, #3
    fmov d6, x27
    ldur x13, [x11, #128]
    mov v6.d[1], x14
    bfxil x16, x16, #4, #32
    lsl x17, x24, #2
    ldur x27, [x11, #135]
    bfxil x17, x17, #4, #32
    lsl x14, x28, #5
    ushl v7.4s, v2.4s, v31.4s
    str q7, [x0, #0]
    fmov d8, x16
    lsl x24, x30, #4
    bfxil x14, x14, #4, #32
    bfxil x24, x24, #4, #32
    mov v8.d[1], x17
    ushl v9.4s, v3.4s, v31.4s
    addp v10.4s, v7.4s, v9.4s
    str q10, [x25, #0]
    lsl x28, x7, #5
    fmov d13, x14
    mov v13.d[1], x24
    bfxil x28, x28, #4, #32
    lsl x16, x26, #4
    bfxil x16, x16, #4, #32
    lsl x30, x15, #1
    srshl v14.4s, v6.4s, v31.4s
    str q14, [x0, #288]
    fmov d15, x28
    ldur x17, [x1, #14]
    ldur x7, [x1, #21]
    bfxil x30, x30, #4, #32
    bfxil x6, x6, #4, #32
    mov v15.d[1], x16
    lsl x14, x13, #1
    srshl v16.4s, v8.4s, v31.4s
    addp v17.4s, v14.4s, v16.4s
    str q17, [x25, #288]
    fmov d20, x30
    ldur x24, [x2, #14]
    mov v20.d[1], x6
    bfxil x14, x14, #4, #32
    ldur x26, [x2, #21]
    bfxil x27, x27, #4, #32
    fmov d21, x14
    ldur x15, [x10, #14]
    srshl v22.4s, v13.4s, v31.4s
    str q22, [x0, #144]
    ldur x28, [x10, #21]
    mov v21.d[1], x27
    ldur x16, [x11, #14]
    srshl v23.4s, v15.4s, v31.4s
    addp v24.4s, v22.4s, v23.4s
    str q24, [x25, #144]
    ldur x13, [x11, #21]
    ldur x30, [x1, #142]
    ldur x6, [x1, #149]
    lsl x14, x17, #5
    srshl v25.4s, v20.4s, v31.4s
    str q25, [x0, #432]
    lsl x27, x7, #4
    bfxil x14, x14, #4, #32
    bic x14, x14, #4
    bfxil x27, x27, #4, #32
    ldur x17, [x2, #142]
    srshl v26.4s, v21.4s, v31.4s
    addp v27.4s, v25.4s, v26.4s
    str q27, [x25, #432]
    lsl x7, x24, #5
    sub v28.4s, v22.4s, v7.4s
    sub v29.4s, v25.4s, v14.4s
    str q28, [x9, #0]
    fmov d2, x14
    str q29, [x9, #144]
    mov v2.d[1], x27
    bfxil x7, x7, #4, #32
    ldur x24, [x2, #149]
    sub v1.4s, v14.4s, v7.4s
    str q1, [x9, #288]
    lsl x14, x26, #4
    sub v4.4s, v25.4s, v22.4s
    str q4, [x9, #432]
    sub v5.4s, v29.4s, v28.4s
    str q5, [x9, #576]
    ldur x27, [x10, #142]
    ldur x26, [x10, #150]
    sub v3.4s, v23.4s, v9.4s
    bfxil x14, x14, #4, #32
    lsl x15, x15, #1
    sub v11.4s, v26.4s, v16.4s
    fmov d12, x7
    bfxil x15, x15, #4, #32
    bfxil x28, x28, #4, #32
    sub v6.4s, v16.4s, v9.4s
    sub v8.4s, v26.4s, v23.4s
    sub v18.4s, v11.4s, v3.4s
    mov v12.d[1], x14
    ldur x7, [x11, #142]
    sub v19.4s, v24.4s, v10.4s
    str q19, [x25, #576]
    lsl x14, x16, #1
    ldur x16, [x11, #150]
    sub v13.4s, v27.4s, v17.4s
    str q13, [x25, #720]
    sub v15.4s, v17.4s, v10.4s
    str q15, [x25, #864]
    fmov d7, x15
    sub v21.4s, v27.4s, v24.4s
    str q21, [x25, #1008]
    mov v7.d[1], x28
    bfxil x14, x14, #4, #32
    bfxil x13, x13, #4, #32
    lsl x15, x30, #3
    fmov d1, x14
    lsl x28, x6, #2
    bfxil x15, x15, #4, #32
    srshl v25.4s, v2.4s, v31.4s
    bfxil x28, x28, #4, #32
    mov v1.d[1], x13
    lsl x30, x17, #3
    fmov d5, x15
    mov v5.d[1], x28
    ushl v29.4s, v12.4s, v31.4s
    stp q9, q29, [x8, #0]
    addp v28.4s, v25.4s, v29.4s
    bfxil x30, x30, #4, #32
    lsl x14, x24, #2
    bfxil x14, x14, #4, #32
    extr x6, x26, x27, #1
    fmov d30, x30
    lsl x13, x26, #6
    srshl v0.4s, v7.4s, v31.4s
    bfxil x6, x6, #4, #32
    ldur x17, [x1, #28]
    bfxil x13, x13, #4, #32
    ldur x15, [x1, #35]
    mov v30.d[1], x14
    extr x28, x16, x7, #1
    srshl v19.4s, v1.4s, v31.4s
    stp q16, q19, [x8, #288]
    addp v13.4s, v0.4s, v19.4s
    fmov d15, x6
    mov v15.d[1], x13
    bfxil x28, x28, #4, #32
    ldur x24, [x2, #28]
    lsl x27, x16, #6
    bfxil x27, x27, #4, #32
    fmov d27, x28
    ldur x30, [x2, #35]
    srshl v24.4s, v5.4s, v31.4s
    ldur x26, [x10, #28]
    ldur x14, [x10, #36]
    mov v27.d[1], x27
    srshl v21.4s, v30.4s, v31.4s
    stp q23, q21, [x8, #144]
    addp v20.4s, v24.4s, v21.4s
    ldur x7, [x11, #28]
    ldur x6, [x11, #36]
    srshl v14.4s, v15.4s, v31.4s
    lsl x13, x17, #3
    lsl x16, x15, #2
    ldur x28, [x1, #156]
    bfxil x13, x13, #4, #32
    bfxil x16, x16, #4, #32
    ldur x27, [x1, #163]
    srshl v2.4s, v27.4s, v31.4s
    stp q26, q2, [x8, #432]
    addp v12.4s, v14.4s, v2.4s
    sub v9.4s, v24.4s, v25.4s
    sub v22.4s, v14.4s, v0.4s
    str q9, [x9, #16]
    str q22, [x9, #160]
    lsl x17, x24, #3
    fmov d30, x13
    ldur x15, [x2, #156]
    mov v30.d[1], x16
    sub v1.4s, v0.4s, v25.4s
    str q1, [x9, #304]
    bfxil x17, x17, #4, #32
    bic x17, x17, #4
    sub v16.4s, v14.4s, v24.4s
    str q16, [x9, #448]
    sub v17.4s, v22.4s, v9.4s
    str q17, [x9, #592]
    lsl x24, x30, #2
    sub v10.4s, v21.4s, v29.4s
    sub v5.4s, v2.4s, v19.4s
    stp q3, q10, [x3, #0]
    stp q11, q5, [x3, #144]
    ldur x13, [x2, #163]
    bfxil x24, x24, #4, #32
    extr x16, x14, x26, #1
    ldur x30, [x10, #157]
    fmov d23, x17
    lsl x26, x14, #6
    ldur x17, [x10, #164]
    sub v15.4s, v19.4s, v29.4s
    stp q6, q15, [x3, #288]
    sub v27.4s, v2.4s, v21.4s
    stp q8, q27, [x3, #432]
    bfxil x16, x16, #4, #32
    sub v26.4s, v5.4s, v10.4s
    stp q18, q26, [x3, #576]
    bfxil x26, x26, #4, #32
    mov v23.d[1], x24
    sub v1.4s, v20.4s, v28.4s
    extr x14, x6, x7, #1
    ldur x24, [x11, #157]
    sub v16.4s, v12.4s, v13.4s
    fmov d4, x16
    sub v9.4s, v13.4s, v28.4s
    mov v4.d[1], x26
    sub v3.4s, v12.4s, v20.4s
    str q3, [x25, #1024]
    bfxil x14, x14, #4, #32
    lsl x7, x6, #6
    ldur x16, [x11, #164]
    bfxil x7, x7, #4, #32
    lsl x26, x28, #1
    srshl v7.4s, v30.4s, v31.4s
    stp q25, q7, [x0, #16]
    fmov d11, x14
    bfxil x26, x26, #4, #32
    bfxil x27, x27, #4, #32
    mov v11.d[1], x7
    lsl x6, x15, #1
    srshl v19.4s, v23.4s, v31.4s
    addp v29.4s, v7.4s, v19.4s
    stp q28, q29, [x25, #16]
    fmov d2, x26
    mov v2.d[1], x27
    bfxil x6, x6, #4, #32
    bfxil x13, x13, #4, #32
    lsl x28, x30, #5
    fmov d21, x6
    lsl x14, x17, #4
    srshl v8.4s, v4.4s, v31.4s
    stp q0, q8, [x0, #304]
    ldur x7, [x1, #42]
    bfxil x28, x28, #4, #32
    bfxil x14, x14, #4, #32
    ldur x15, [x1, #49]
    mov v21.d[1], x13
    lsl x26, x24, #5
    fmov d26, x28
    ldur x27, [x2, #42]
    srshl v5.4s, v11.4s, v31.4s
    addp v10.4s, v8.4s, v5.4s
    stp q13, q10, [x25, #304]
    mov v26.d[1], x14
    bfxil x26, x26, #4, #32
    lsl x30, x16, #4
    ldur x6, [x2, #49]
    bfxil x30, x30, #4, #32
    ldur x17, [x10, #43]
    fmov d3, x26
    ldur x13, [x10, #50]
    srshl v22.4s, v2.4s, v31.4s
    stp q24, q22, [x0, #160]
    mov v3.d[1], x30
    ldur x24, [x11, #43]
    srshl v17.4s, v21.4s, v31.4s
    addp v30.4s, v22.4s, v17.4s
    stp q20, q30, [x25, #160]
    ldur x28, [x11, #50]
    ldur x14, [x1, #170]
    ldur x16, [x1, #178]
    srshl v25.4s, v26.4s, v31.4s
    stp q14, q25, [x0, #448]
    lsl x26, x7, #1
    bfxil x26, x26, #4, #32
    bfxil x15, x15, #4, #32
    ldur x30, [x2, #170]
    lsl x7, x27, #1
    ldur x27, [x2, #178]
    srshl v23.4s, v3.4s, v31.4s
    addp v28.4s, v25.4s, v23.4s
    stp q12, q28, [x25, #448]
    sub v6.4s, v22.4s, v7.4s
    fmov d18, x26
    sub v4.4s, v25.4s, v8.4s
    str q6, [x9, #32]
    mov v18.d[1], x15
    bfxil x7, x7, #4, #32
    str q4, [x9, #176]
    sub v11.4s, v8.4s, v7.4s
    str q11, [x9, #320]
    sub v13.4s, v25.4s, v22.4s
    str q13, [x9, #464]
    sub v27.4s, v4.4s, v6.4s
    str q27, [x9, #608]
    bfxil x6, x6, #4, #32
    lsl x26, x17, #5
    ldur x15, [x10, #171]
    fmov d2, x7
    lsl x17, x13, #4
    ldur x7, [x10, #178]
    sub v24.4s, v17.4s, v19.4s
    sub v21.4s, v23.4s, v5.4s
    bfxil x26, x26, #4, #32
    bfxil x17, x17, #4, #32
    sub v20.4s, v5.4s, v19.4s
    mov v2.d[1], x6
    sub v26.4s, v23.4s, v17.4s
    sub v14.4s, v21.4s, v24.4s
    lsl x13, x24, #5
    ldur x6, [x11, #171]
    sub v3.4s, v30.4s, v29.4s
    stp q1, q3, [x25, #592]
    sub v12.4s, v28.4s, v10.4s
    stp q16, q12, [x25, #736]
    fmov d22, x26
    sub v7.4s, v10.4s, v29.4s
    stp q9, q7, [x25, #880]
    mov v22.d[1], x17
    sub v25.4s, v28.4s, v30.4s
    str q25, [x25, #1040]
    bfxil x13, x13, #4, #32
    lsl x24, x28, #4
    ldur x26, [x11, #178]
    bfxil x24, x24, #4, #32
    extr x17, x16, x14, #1
    fmov d13, x13
    lsl x28, x16, #6
    srshl v4.4s, v18.4s, v31.4s
    bfxil x17, x17, #4, #32
    bfxil x28, x28, #4, #32
    mov v13.d[1], x24
    extr x14, x27, x30, #1
    srshl v6.4s, v2.4s, v31.4s
    stp q19, q6, [x8, #32]
    addp v27.4s, v4.4s, v6.4s
    fmov d1, x17
    mov v1.d[1], x28
    bfxil x14, x14, #4, #32
    lsl x13, x27, #6
    bfxil x13, x13, #4, #32
    lsl x16, x15, #3
    fmov d3, x14
    lsl x24, x7, #2
    srshl v16.4s, v22.4s, v31.4s
    bfxil x16, x16, #4, #32
    ldur x30, [x1, #56]
    bfxil x24, x24, #4, #32
    ldur x17, [x1, #64]
    mov v3.d[1], x13
    lsl x28, x6, #3
    srshl v12.4s, v13.4s, v31.4s
    stp q5, q12, [x8, #320]
    addp v10.4s, v16.4s, v12.4s
    fmov d7, x16
    mov v7.d[1], x24
    bfxil x28, x28, #4, #32
    ldur x27, [x2, #56]
    ldur x15, [x2, #64]
    lsl x14, x26, #2
    bfxil x14, x14, #4, #32
    fmov d28, x28
    srshl v30.4s, v1.4s, v31.4s
    ldur x7, [x10, #57]
    ldur x13, [x10, #64]
    mov v28.d[1], x14
    srshl v25.4s, v3.4s, v31.4s
    stp q17, q25, [x8, #176]
    addp v8.4s, v30.4s, v25.4s
    ldur x6, [x11, #57]
    ldur x16, [x11, #64]
    srshl v11.4s, v7.4s, v31.4s
    extr x24, x17, x30, #1
    lsl x26, x17, #6
    ldur x28, [x1, #185]
    ldur x14, [x1, #192]
    bfxil x24, x24, #4, #32
    bfxil x26, x26, #4, #32
    srshl v18.4s, v28.4s, v31.4s
    stp q23, q18, [x8, #464]
    addp v2.4s, v11.4s, v18.4s
    sub v19.4s, v30.4s, v4.4s
    sub v15.4s, v11.4s, v16.4s
    str q19, [x9, #48]
    str q15, [x9, #192]
    extr x30, x15, x27, #1
    fmov d3, x24
    mov v3.d[1], x26
    ldur x17, [x2, #185]
    sub v13.4s, v16.4s, v4.4s
    str q13, [x9, #336]
    bfxil x30, x30, #4, #32
    sub v5.4s, v11.4s, v30.4s
    str q5, [x9, #480]
    sub v29.4s, v15.4s, v19.4s
    str q29, [x9, #624]
    lsl x27, x15, #6
    sub v9.4s, v25.4s, v6.4s
    sub v1.4s, v18.4s, v12.4s
    stp q24, q9, [x3, #32]
    ldur x24, [x2, #192]
    stp q21, q1, [x3, #176]
    bfxil x27, x27, #4, #32
    lsl x26, x7, #3
    fmov d17, x30
    lsl x15, x13, #2
    ldur x7, [x10, #185]
    sub v7.4s, v12.4s, v6.4s
    stp q20, q7, [x3, #320]
    sub v28.4s, v18.4s, v25.4s
    stp q26, q28, [x3, #464]
    bfxil x26, x26, #4, #32
    sub v23.4s, v1.4s, v9.4s
    stp q14, q23, [x3, #608]
    bfxil x15, x15, #4, #32
    ldur x30, [x10, #192]
    mov v17.d[1], x27
    sub v13.4s, v8.4s, v27.4s
    lsl x13, x6, #3
    sub v5.4s, v2.4s, v10.4s
    fmov d0, x26
    ldur x27, [x11, #185]
    sub v19.4s, v10.4s, v27.4s
    mov v0.d[1], x15
    sub v24.4s, v2.4s, v8.4s
    str q24, [x25, #1056]
    bfxil x13, x13, #4, #32
    lsl x6, x16, #2
    ldur x26, [x11, #192]
    bfxil x6, x6, #4, #32
    lsl x15, x28, #5
    srshl v22.4s, v3.4s, v31.4s
    stp q4, q22, [x0, #48]
    fmov d21, x13
    lsl x16, x14, #4
    bfxil x15, x15, #4, #32
    bfxil x16, x16, #4, #32
    mov v21.d[1], x6
    srshl v12.4s, v17.4s, v31.4s
    addp v6.4s, v22.4s, v12.4s
    stp q27, q6, [x25, #48]
    lsl x28, x17, #5
    fmov d18, x15
    mov v18.d[1], x16
    bfxil x28, x28, #4, #32
    lsl x13, x24, #4
    bfxil x13, x13, #4, #32
    lsl x14, x7, #1
    srshl v25.4s, v0.4s, v31.4s
    stp q16, q25, [x0, #336]
    fmov d26, x28
    ldur x6, [x1, #71]
    ldur x17, [x1, #78]
    bfxil x14, x14, #4, #32
    bfxil x30, x30, #4, #32
    mov v26.d[1], x13
    lsl x15, x27, #1
    srshl v28.4s, v21.4s, v31.4s
    addp v1.4s, v25.4s, v28.4s
    stp q10, q1, [x25, #336]
    fmov d23, x14
    ldur x16, [x2, #71]
    mov v23.d[1], x30
    bfxil x15, x15, #4, #32
    ldur x24, [x2, #78]
    bfxil x26, x26, #4, #32
    fmov d24, x15
    ldur x7, [x10, #71]
    srshl v15.4s, v18.4s, v31.4s
    stp q30, q15, [x0, #192]
    ldur x28, [x10, #78]
    mov v24.d[1], x26
    ldur x13, [x11, #71]
    srshl v29.4s, v26.4s, v31.4s
    addp v3.4s, v15.4s, v29.4s
    stp q8, q3, [x25, #192]
    ldur x27, [x11, #78]
    ldur x14, [x1, #199]
    ldur x30, [x1, #206]
    lsl x15, x6, #5
    srshl v4.4s, v23.4s, v31.4s
    stp q11, q4, [x0, #480]
    lsl x26, x17, #4
    bfxil x15, x15, #4, #32
    bfxil x26, x26, #4, #32
    ldur x6, [x2, #199]
    srshl v17.4s, v24.4s, v31.4s
    addp v27.4s, v4.4s, v17.4s
    stp q2, q27, [x25, #480]
    lsl x17, x16, #5
    sub v20.4s, v15.4s, v22.4s
    sub v7.4s, v4.4s, v25.4s
    str q20, [x9, #64]
    fmov d14, x15
    str q7, [x9, #208]
    mov v14.d[1], x26
    bfxil x17, x17, #4, #32
    ldur x16, [x2, #206]
    sub v21.4s, v25.4s, v22.4s
    str q21, [x9, #352]
    lsl x15, x24, #4
    sub v10.4s, v4.4s, v15.4s
    str q10, [x9, #496]
    sub v9.4s, v7.4s, v20.4s
    str q9, [x9, #640]
    ldur x26, [x10, #199]
    ldur x24, [x10, #207]
    sub v18.4s, v29.4s, v12.4s
    bfxil x15, x15, #4, #32
    lsl x7, x7, #1
    sub v30.4s, v17.4s, v28.4s
    fmov d26, x17
    bfxil x7, x7, #4, #32
    bfxil x28, x28, #4, #32
    sub v8.4s, v28.4s, v12.4s
    sub v23.4s, v17.4s, v29.4s
    sub v11.4s, v30.4s, v18.4s
    mov v26.d[1], x15
    ldur x17, [x11, #199]
    sub v24.4s, v3.4s, v6.4s
    stp q13, q24, [x25, #624]
    lsl x15, x13, #1
    ldur x13, [x11, #207]
    sub v2.4s, v27.4s, v1.4s
    stp q5, q2, [x25, #768]
    sub v25.4s, v1.4s, v6.4s
    stp q19, q25, [x25, #912]
    fmov d15, x7
    sub v21.4s, v27.4s, v3.4s
    str q21, [x25, #1072]
    mov v15.d[1], x28
    bfxil x15, x15, #4, #32
    bfxil x27, x27, #4, #32
    lsl x7, x14, #3
    fmov d10, x15
    lsl x28, x30, #2
    bfxil x7, x7, #4, #32
    srshl v7.4s, v14.4s, v31.4s
    bfxil x28, x28, #4, #32
    mov v10.d[1], x27
    lsl x14, x6, #3
    fmov d13, x7
    mov v13.d[1], x28
    srshl v0.4s, v26.4s, v31.4s
    stp q12, q0, [x8, #64]
    addp v16.4s, v7.4s, v0.4s
    bfxil x14, x14, #4, #32
    lsl x15, x16, #2
    bfxil x15, x15, #4, #32
    extr x30, x24, x26, #1
    fmov d24, x14
    lsl x27, x24, #6
    srshl v5.4s, v15.4s, v31.4s
    bfxil x30, x30, #4, #32
    ldur x6, [x1, #85]
    bfxil x27, x27, #4, #32
    ldur x7, [x1, #92]
    mov v24.d[1], x15
    extr x28, x13, x17, #1
    srshl v2.4s, v10.4s, v31.4s
    stp q28, q2, [x8, #352]
    addp v1.4s, v5.4s, v2.4s
    fmov d25, x30
    mov v25.d[1], x27
    bfxil x28, x28, #4, #32
    ldur x16, [x2, #85]
    lsl x26, x13, #6
    bfxil x26, x26, #4, #32
    fmov d27, x28
    ldur x14, [x2, #92]
    srshl v3.4s, v13.4s, v31.4s
    ldur x24, [x10, #85]
    ldur x15, [x10, #93]
    mov v27.d[1], x26
    srshl v21.4s, v24.4s, v31.4s
    stp q29, q21, [x8, #208]
    addp v22.4s, v3.4s, v21.4s
    ldur x17, [x11, #85]
    ldur x30, [x11, #93]
    srshl v4.4s, v25.4s, v31.4s
    lsl x27, x6, #3
    lsl x13, x7, #2
    ldur x28, [x1, #213]
    bfxil x27, x27, #4, #32
    bfxil x13, x13, #4, #32
    ldur x26, [x1, #220]
    srshl v14.4s, v27.4s, v31.4s
    stp q17, q14, [x8, #496]
    addp v26.4s, v4.4s, v14.4s
    sub v12.4s, v3.4s, v7.4s
    sub v20.4s, v4.4s, v5.4s
    str q12, [x9, #80]
    str q20, [x9, #224]
    lsl x6, x16, #3
    fmov d24, x27
    ldur x7, [x2, #213]
    mov v24.d[1], x13
    sub v10.4s, v5.4s, v7.4s
    str q10, [x9, #368]
    bfxil x6, x6, #4, #32
    sub v28.4s, v4.4s, v3.4s
    str q28, [x9, #512]
    sub v6.4s, v20.4s, v12.4s
    str q6, [x9, #656]
    lsl x16, x14, #2
    sub v19.4s, v21.4s, v0.4s
    sub v13.4s, v14.4s, v2.4s
    stp q18, q19, [x3, #64]
    stp q30, q13, [x3, #208]
    ldur x27, [x2, #220]
    bfxil x16, x16, #4, #32
    extr x13, x15, x24, #1
    ldur x14, [x10, #214]
    fmov d29, x6
    lsl x24, x15, #6
    ldur x6, [x10, #221]
    sub v25.4s, v2.4s, v0.4s
    stp q8, q25, [x3, #352]
    sub v27.4s, v14.4s, v21.4s
    stp q23, q27, [x3, #496]
    bfxil x13, x13, #4, #32
    sub v17.4s, v13.4s, v19.4s
    stp q11, q17, [x3, #640]
    bfxil x24, x24, #4, #32
    mov v29.d[1], x16
    sub v10.4s, v22.4s, v16.4s
    extr x15, x30, x17, #1
    ldur x16, [x11, #214]
    sub v28.4s, v26.4s, v1.4s
    fmov d9, x13
    sub v12.4s, v1.4s, v16.4s
    mov v9.d[1], x24
    sub v18.4s, v26.4s, v22.4s
    str q18, [x25, #1088]
    bfxil x15, x15, #4, #32
    lsl x17, x30, #6
    ldur x13, [x11, #221]
    bfxil x17, x17, #4, #32
    lsl x24, x28, #1
    srshl v15.4s, v24.4s, v31.4s
    stp q7, q15, [x0, #80]
    fmov d30, x15
    bfxil x24, x24, #4, #32
    bfxil x26, x26, #4, #32
    mov v30.d[1], x17
    lsl x30, x7, #1
    srshl v2.4s, v29.4s, v31.4s
    addp v0.4s, v15.4s, v2.4s
    stp q16, q0, [x25, #80]
    fmov d14, x24
    mov v14.d[1], x26
    bfxil x30, x30, #4, #32
    bfxil x27, x27, #4, #32
    lsl x28, x14, #5
    fmov d21, x30
    lsl x15, x6, #4
    srshl v23.4s, v9.4s, v31.4s
    stp q5, q23, [x0, #368]
    ldur x17, [x1, #99]
    bfxil x28, x28, #4, #32
    bfxil x15, x15, #4, #32
    ldur x7, [x1, #106]
    mov v21.d[1], x27
    lsl x24, x16, #5
    fmov d17, x28
    ldur x26, [x2, #99]
    srshl v13.4s, v30.4s, v31.4s
    addp v19.4s, v23.4s, v13.4s
    stp q1, q19, [x25, #368]
    mov v17.d[1], x15
    bfxil x24, x24, #4, #32
    lsl x14, x13, #4
    ldur x30, [x2, #106]
    bfxil x14, x14, #4, #32
    ldur x6, [x10, #100]
    fmov d18, x24
    ldur x27, [x10, #107]
    srshl v20.4s, v14.4s, v31.4s
    stp q3, q20, [x0, #224]
    mov v18.d[1], x14
    ldur x16, [x11, #100]
    srshl v6.4s, v21.4s, v31.4s
    addp v24.4s, v20.4s, v6.4s
    stp q22, q24, [x25, #224]
    ldur x28, [x11, #107]
    ldur x15, [x1, #227]
    ldur x13, [x1, #235]
    srshl v7.4s, v17.4s, v31.4s
    stp q4, q7, [x0, #512]
    lsl x24, x17, #1
    bfxil x24, x24, #4, #32
    bfxil x7, x7, #4, #32
    ldur x14, [x2, #227]
    lsl x17, x26, #1
    ldur x26, [x2, #235]
    srshl v29.4s, v18.4s, v31.4s
    addp v16.4s, v7.4s, v29.4s
    stp q26, q16, [x25, #512]
    sub v8.4s, v20.4s, v15.4s
    fmov d11, x24
    sub v9.4s, v7.4s, v23.4s
    str q8, [x9, #96]
    mov v11.d[1], x7
    bfxil x17, x17, #4, #32
    str q9, [x9, #240]
    sub v30.4s, v23.4s, v15.4s
    str q30, [x9, #384]
    sub v1.4s, v7.4s, v20.4s
    str q1, [x9, #528]
    sub v27.4s, v9.4s, v8.4s
    str q27, [x9, #672]
    bfxil x30, x30, #4, #32
    lsl x24, x6, #5
    ldur x7, [x10, #228]
    fmov d14, x17
    lsl x6, x27, #4
    ldur x17, [x10, #235]
    sub v3.4s, v6.4s, v2.4s
    sub v21.4s, v29.4s, v13.4s
    bfxil x24, x24, #4, #32
    bfxil x6, x6, #4, #32
    sub v22.4s, v13.4s, v2.4s
    mov v14.d[1], x30
    sub v17.4s, v29.4s, v6.4s
    sub v4.4s, v21.4s, v3.4s
    lsl x27, x16, #5
    ldur x30, [x11, #228]
    sub v18.4s, v24.4s, v0.4s
    stp q10, q18, [x25, #656]
    sub v26.4s, v16.4s, v19.4s
    stp q28, q26, [x25, #800]
    fmov d20, x24
    sub v15.4s, v19.4s, v0.4s
    stp q12, q15, [x25, #944]
    mov v20.d[1], x6
    sub v7.4s, v16.4s, v24.4s
    str q7, [x25, #1104]
    bfxil x27, x27, #4, #32
    lsl x16, x28, #4
    ldur x24, [x11, #235]
    bfxil x16, x16, #4, #32
    extr x6, x13, x15, #1
    fmov d1, x27
    lsl x28, x13, #6
    srshl v9.4s, v11.4s, v31.4s
    bfxil x6, x6, #4, #32
    bfxil x28, x28, #4, #32
    mov v1.d[1], x16
    extr x15, x26, x14, #1
    srshl v8.4s, v14.4s, v31.4s
    stp q2, q8, [x8, #96]
    addp v27.4s, v9.4s, v8.4s
    fmov d10, x6
    mov v10.d[1], x28
    bfxil x15, x15, #4, #32
    lsl x27, x26, #6
    bfxil x27, x27, #4, #32
    lsl x13, x7, #3
    fmov d18, x15
    lsl x16, x17, #2
    srshl v28.4s, v20.4s, v31.4s
    bfxil x13, x13, #4, #32
    ldur x14, [x1, #113]
    bfxil x16, x16, #4, #32
    ldur x6, [x1, #121]
    mov v18.d[1], x27
    lsl x28, x30, #3
    srshl v26.4s, v1.4s, v31.4s
    stp q13, q26, [x8, #384]
    addp v19.4s, v28.4s, v26.4s
    fmov d15, x13
    mov v15.d[1], x16
    bfxil x28, x28, #4, #32
    ldur x26, [x2, #113]
    ldur x7, [x2, #121]
    lsl x15, x24, #2
    bfxil x15, x15, #4, #32
    fmov d16, x28
    srshl v24.4s, v10.4s, v31.4s
    ldur x17, [x10, #114]
    ldur x27, [x10, #121]
    mov v16.d[1], x15
    srshl v7.4s, v18.4s, v31.4s
    stp q6, q7, [x8, #240]
    addp v23.4s, v24.4s, v7.4s
    ldur x30, [x11, #114]
    srshl v30.4s, v15.4s, v31.4s
    ldur x13, [x11, #121]
    extr x16, x6, x14, #1
    lsl x24, x6, #6
    bfxil x16, x16, #4, #32
    ldur x28, [x1, #242]
    bfxil x24, x24, #4, #32
    ldur x15, [x1, #249]
    srshl v11.4s, v16.4s, v31.4s
    stp q29, q11, [x8, #528]
    addp v14.4s, v30.4s, v11.4s
    sub v2.4s, v24.4s, v9.4s
    sub v25.4s, v30.4s, v28.4s
    str q2, [x9, #112]
    str q25, [x9, #256]
    extr x14, x7, x26, #1
    fmov d18, x16
    mov v18.d[1], x24
    sub v1.4s, v28.4s, v9.4s
    str q1, [x9, #400]
    bfxil x14, x14, #4, #32
    ldur x6, [x2, #242]
    sub v13.4s, v30.4s, v24.4s
    str q13, [x9, #544]
    sub v0.4s, v25.4s, v2.4s
    str q0, [x9, #688]
    lsl x26, x7, #6
    sub v12.4s, v7.4s, v8.4s
    sub v10.4s, v11.4s, v26.4s
    stp q3, q12, [x3, #96]
    stp q21, q10, [x3, #240]
    bfxil x26, x26, #4, #32
    ldur x16, [x2, #249]
    fmov d6, x14
    lsl x24, x17, #3
    lsl x7, x27, #2
    sub v15.4s, v26.4s, v8.4s
    stp q22, q15, [x3, #384]
    sub v16.4s, v11.4s, v7.4s
    stp q17, q16, [x3, #528]
    sub v29.4s, v10.4s, v12.4s
    stp q4, q29, [x3, #672]
    bfxil x24, x24, #4, #32
    ldur x14, [x10, #242]
    bfxil x7, x7, #4, #32
    mov v6.d[1], x26
    ldr x17, [x10, #248]
    lsr x17, x17, #8
    sub v1.4s, v23.4s, v27.4s
    sub v13.4s, v14.4s, v19.4s
    lsl x27, x30, #3
    sub v25.4s, v19.4s, v27.4s
    fmov d5, x24
    sub v0.4s, v14.4s, v23.4s
    str q0, [x25, #1120]
    mov v5.d[1], x7
    ldur x26, [x11, #242]
    bfxil x27, x27, #4, #32
    lsl x30, x13, #2
    srshl v20.4s, v18.4s, v31.4s
    stp q9, q20, [x0, #112]
    bfxil x30, x30, #4, #32
    fmov d21, x27
    lsl x24, x28, #5
    ldr x7, [x11, #248]
    lsr x7, x7, #8
    lsl x13, x15, #4
    bfxil x24, x24, #4, #32
    bfxil x13, x13, #4, #32
    mov v21.d[1], x30
    srshl v26.4s, v6.4s, v31.4s
    str q26, [x8, #128]
    addp v8.4s, v20.4s, v26.4s
    stp q27, q8, [x25, #112]
    lsl x27, x6, #5
    fmov d11, x24
    mov v11.d[1], x13
    bfxil x27, x27, #4, #32
    lsl x28, x16, #4
    srshl v7.4s, v5.4s, v31.4s
    stp q28, q7, [x0, #400]
    bfxil x28, x28, #4, #32
    fmov d17, x27
    lsl x15, x14, #1
    bfxil x15, x15, #4, #32
    bfxil x17, x17, #4, #32
    mov v17.d[1], x28
    srshl v16.4s, v21.4s, v31.4s
    str q16, [x8, #416]
    addp v10.4s, v7.4s, v16.4s
    stp q19, q10, [x25, #400]
    lsl x30, x26, #1
    fmov d29, x15
    mov v29.d[1], x17
    bfxil x30, x30, #4, #32
    bfxil x7, x7, #4, #32
    fmov d0, x30
    srshl v2.4s, v11.4s, v31.4s
    stp q24, q2, [x0, #256]
    mov v0.d[1], x7
    srshl v3.4s, v17.4s, v31.4s
    str q3, [x8, #272]
    addp v18.4s, v2.4s, v3.4s
    stp q23, q18, [x25, #256]
    srshl v9.4s, v29.4s, v31.4s
    stp q30, q9, [x0, #544]
    srshl v6.4s, v0.4s, v31.4s
    str q6, [x8, #560]
    addp v27.4s, v9.4s, v6.4s
    stp q14, q27, [x25, #544]
    sub v22.4s, v2.4s, v20.4s
    sub v15.4s, v9.4s, v7.4s
    str q22, [x9, #128]
    str q15, [x9, #272]
    sub v5.4s, v7.4s, v20.4s
    str q5, [x9, #416]
    sub v28.4s, v9.4s, v2.4s
    str q28, [x9, #560]
    sub v21.4s, v15.4s, v22.4s
    str q21, [x9, #704]
    sub v19.4s, v3.4s, v26.4s
    sub v12.4s, v6.4s, v16.4s
    str q19, [x3, #128]
    str q12, [x3, #272]
    sub v4.4s, v16.4s, v26.4s
    str q4, [x3, #416]
    sub v11.4s, v6.4s, v3.4s
    str q11, [x3, #560]
    sub v24.4s, v12.4s, v19.4s
    str q24, [x3, #704]
    sub v17.4s, v18.4s, v8.4s
    stp q1, q17, [x25, #688]
    sub v23.4s, v27.4s, v10.4s
    stp q13, q23, [x25, #832]
    sub v29.4s, v10.4s, v8.4s
    stp q25, q29, [x25, #976]
    sub v30.4s, v27.4s, v18.4s
    str q30, [x25, #1136]
    stp x19, x20, [sp, #-32]!
    stp x21, x22, [sp, #16]
    add x0, x23, #2912
    add x2, x22, #576
    mov x1, x22
    mov x3, x25
    // Three complete polynomials for row 0.
    ldp q0, q1, [x3, #0]
    ldp q2, q3, [x3, #32]
    ldp q4, q5, [x3, #64]
    ushr v25.2D, v2.2D, #32
    smull2 v11.2D, v2.4S, v0.S[0]
    trn2 v22.2D, v0.2D, v1.2D
    trn2 v23.2D, v2.2D, v2.2D
    smull2 v13.2D, v25.4S, v1.S[1]
    ext v24.16B, v22.16B, v23.16B, #4
    smull2 v14.2D, v25.4S, v2.S[1]
    smull2 v12.2D, v25.4S, v0.S[1]
    ushr v25.2D, v5.2D, #32
    smlal2 v13.2D, v2.4S, v2.S[0]
    trn2 v22.2D, v3.2D, v4.2D
    smlal2 v12.2D, v2.4S, v1.S[0]
    smlal2 v14.2D, v5.4S, v3.S[0]
    trn2 v23.2D, v5.2D, v5.2D
    smull2 v15.2D, v25.4S, v3.S[1]
    smull2 v10.2D, v1.4S, v0.S[0]
    smlal2 v11.2D, v24.4S, v0.S[1]
    smlal2 v13.2D, v24.4S, v2.S[1]
    smlal2 v12.2D, v24.4S, v1.S[1]
    smlal2 v15.2D, v5.4S, v4.S[0]
    smlal v10.2D, v24.2S, v0.S[1]
    smlal2 v11.2D, v1.4S, v1.S[0]
    smlal2 v12.2D, v1.4S, v2.S[0]
    shl v21.2D, v0.2D, #32
    ldp q6, q7, [x3, #96]
    ldr q8, [x3, #128]
    smlal2 v13.2D, v4.4S, v3.S[0]
    smull2 v16.2D, v25.4S, v4.S[1]
    smlal v12.2D, v24.2S, v2.S[1]
    smlal v11.2D, v24.2S, v1.S[1]
    ext v24.16B, v22.16B, v23.16B, #4
    trn2 v23.2D, v8.2D, v8.2D
    smlal2 v10.2D, v0.4S, v1.S[0]
    smlal2 v16.2D, v5.4S, v5.S[0]
    smull2 v9.2D, v0.4S, v0.S[0]
    trn2 v22.2D, v6.2D, v7.2D
    smlal2 v14.2D, v24.4S, v3.S[1]
    smlal2 v15.2D, v24.4S, v4.S[1]
    smlal v13.2D, v24.2S, v3.S[1]
    smlal2 v11.2D, v0.4S, v2.S[0]
    smlal2 v16.2D, v24.4S, v5.S[1]
    smull2 v17.2D, v25.4S, v5.S[1]
    smlal2 v14.2D, v4.4S, v4.S[0]
    smlal2 v15.2D, v4.4S, v5.S[0]
    smlal2 v9.2D, v21.4S, v0.S[1]
    smlal2 v17.2D, v8.4S, v6.S[0]
    smlal2 v10.2D, v21.4S, v1.S[1]
    sub v26.4S, v0.4S, v3.4S
    smlal v14.2D, v24.2S, v4.S[1]
    smlal v15.2D, v24.2S, v5.S[1]
    ext v24.16B, v22.16B, v23.16B, #4
    smlal2 v11.2D, v21.4S, v2.S[1]
    sub v28.4S, v2.4S, v5.4S
    smlal2 v17.2D, v24.4S, v6.S[1]
    shl v21.2D, v3.2D, #32
    smlal2 v13.2D, v3.4S, v4.S[0]
    smlal2 v14.2D, v3.4S, v5.S[0]
    smlal2 v12.2D, v3.4S, v3.S[0]
    smlal2 v16.2D, v7.4S, v6.S[0]
    str q28, [x0, #80]
    ushr v25.2D, v8.2D, #32
    smlal2 v17.2D, v7.4S, v7.S[0]
    sub v27.4S, v1.4S, v4.4S
    smlal2 v14.2D, v21.4S, v5.S[1]
    smlal2 v13.2D, v21.4S, v4.S[1]
    smull2 v18.2D, v25.4S, v6.S[1]
    smlal2 v12.2D, v21.4S, v3.S[1]
    smlal v16.2D, v24.2S, v6.S[1]
    stp q26, q27, [x0, #48]
    smlal v17.2D, v24.2S, v7.S[1]
    sub v26.4S, v0.4S, v6.4S
    smull2 v19.2D, v25.4S, v7.S[1]
    sub v27.4S, v1.4S, v7.4S
    smlal2 v15.2D, v6.4S, v6.S[0]
    shl v21.2D, v6.2D, #32
    smlal2 v16.2D, v6.4S, v7.S[0]
    smlal2 v18.2D, v8.4S, v7.S[0]
    sub v28.4S, v2.4S, v8.4S
    smlal2 v17.2D, v6.4S, v8.S[0]
    smlal2 v19.2D, v8.4S, v8.S[0]
    smlal2 v15.2D, v21.4S, v6.S[1]
    smlal2 v16.2D, v21.4S, v7.S[1]
    smlal2 v17.2D, v21.4S, v8.S[1]
    str q28, [x0, #32]
    sub v28.4S, v5.4S, v8.4S
    add v29.2D, v12.2D, v15.2D
    smlal2 v18.2D, v24.4S, v7.S[1]
    stp q26, q27, [x0, #0]
    sub v26.4S, v3.4S, v6.4S
    smull2 v20.2D, v25.4S, v8.S[1]
    smlal2 v19.2D, v24.4S, v8.S[1]
    sub v27.4S, v4.4S, v7.4S
    add v31.2D, v14.2D, v17.2D
    add v30.2D, v13.2D, v16.2D
    smlal2 v18.2D, v7.4S, v8.S[0]
    ushr v25.2D, v28.2D, #32
    stp q19, q20, [x0, #496]
    add v16.2D, v16.2D, v19.2D
    add v17.2D, v17.2D, v20.2D
    trn2 v23.2D, v28.2D, v28.2D
    add v20.2D, v20.2D, v31.2D
    trn2 v22.2D, v26.2D, v27.2D
    add v19.2D, v19.2D, v30.2D
    smlal v18.2D, v24.2S, v8.S[1]
    smlsl2 v19.2D, v27.4S, v26.S[0]
    ext v24.16B, v22.16B, v23.16B, #4
    smlsl2 v20.2D, v28.4S, v26.S[0]
    add v15.2D, v15.2D, v18.2D
    str q18, [x0, #480]
    add v12.2D, v12.2D, v9.2D
    smlsl2 v16.2D, v25.4S, v27.S[1]
    smlsl2 v15.2D, v25.4S, v26.S[1]
    str q11, [x0, #272]
    add v18.2D, v18.2D, v29.2D
    smlsl2 v20.2D, v24.4S, v26.S[1]
    smlsl v19.2D, v24.2S, v26.S[1]
    smlsl2 v15.2D, v28.4S, v27.S[0]
    add v14.2D, v14.2D, v11.2D
    stp q9, q10, [x0, #240]
    smlsl2 v20.2D, v27.4S, v27.S[0]
    smlsl2 v15.2D, v24.4S, v27.S[1]
    add v9.2D, v9.2D, v29.2D
    smlsl2 v18.2D, v26.4S, v26.S[0]
    add v13.2D, v13.2D, v10.2D
    smlsl2 v16.2D, v28.4S, v28.S[0]
    shl v21.2D, v26.2D, #32
    add v11.2D, v11.2D, v31.2D
    smlsl v20.2D, v24.2S, v27.S[1]
    smlsl2 v15.2D, v27.4S, v28.S[0]
    smlsl2 v18.2D, v21.4S, v26.S[1]
    smlsl2 v19.2D, v26.4S, v27.S[0]
    stp q12, q13, [x0, #288]
    ldp q3, q4, [x2, #0]
    add v10.2D, v10.2D, v30.2D
    smlsl2 v17.2D, v25.4S, v28.S[1]
    smlsl2 v16.2D, v24.4S, v28.S[1]
    smlsl2 v20.2D, v26.4S, v28.S[0]
    stp q14, q9, [x0, #320]
    smlsl2 v19.2D, v21.4S, v27.S[1]
    smlsl v15.2D, v24.2S, v28.S[1]
    stp q16, q17, [x0, #448]
    ldp q5, q6, [x1, #32]
    smlsl2 v20.2D, v21.4S, v28.S[1]
    ldp q0, q1, [x1, #0]
    ldp q7, q8, [x2, #32]
    stp q18, q19, [x0, #384]
    ext v18.16B, v0.16B, v0.16B, #8
    stp q20, q15, [x0, #416]
    smull v22.2D, v0.2S, v3.2S
    smull v20.2D, v1.2S, v4.2S
    ext v21.16B, v1.16B, v1.16B, #8
    smull2 v19.2D, v18.4S, v3.4S
    stp q10, q11, [x0, #352]
    smlal v19.2D, v18.2S, v3.2S
    smull v18.2D, v18.2S, v4.2S
    ext v28.16B, v4.16B, v4.16B, #8
    ext v27.16B, v4.16B, v7.16B, #8
    ext v23.16B, v1.16B, v5.16B, #8
    smlal v20.2D, v21.2S, v7.2S
    smlal2 v18.2D, v21.4S, v3.4S
    sub v21.4S, v21.4S, v5.4S
    sub v29.4S, v3.4S, v27.4S
    sub v28.4S, v28.4S, v7.4S
    smlal2 v20.2D, v23.4S, v4.4S
    smlal2 v18.2D, v1.4S, v4.4S
    sub v26.4S, v0.4S, v23.4S
    add v30.2D, v19.2D, v20.2D
    smull2 v24.2D, v1.4S, v7.4S
    smull v25.2D, v0.2S, v4.2S
    add v31.2D, v22.2D, v18.2D
    smlsl2 v18.2D, v26.4S, v28.4S
    smlsl2 v20.2D, v21.4S, v28.4S
    smlal v24.2D, v5.2S, v7.2S
    smlal2 v25.2D, v0.4S, v3.4S
    smlsl v31.2D, v26.2S, v29.2S
    smlsl2 v18.2D, v21.4S, v29.4S
    ext v21.16B, v21.16B, v26.16B, #8
    ldp q9, q10, [x2, #64]
    ldr q11, [x2, #128]
    ext v29.16B, v29.16B, v29.16B, #8
    smull2 v28.2D, v21.4S, v28.4S
    smlal2 v24.2D, v5.4S, v4.4S
    ldp q14, q15, [x1, #96]
    smlal v25.2D, v1.2S, v3.2S
    ldp q12, q13, [x1, #64]
    smlsl v30.2D, v26.2S, v29.2S
    sub v28.2D, v24.2D, v28.2D
    ldp q16, q17, [x2, #96]
    stp q25, q31, [x0, #-288]
    stp q22, q19, [x0, #-320]
    ldr q2, [x1, #128]
    add v28.2D, v25.2D, v28.2D
    smlsl2 v30.2D, v26.4S, v29.4S
    ext v29.16B, v29.16B, v29.16B, #8
    smull2 v23.2D, v23.4S, v7.4S
    ext v31.16B, v6.16B, v6.16B, #8
    smlsl v28.2D, v21.2S, v29.2S
    smlal2 v23.2D, v5.4S, v27.4S
    smlsl2 v28.2D, v26.4S, v29.4S
    smull2 v29.2D, v5.4S, v7.4S
    smlal v23.2D, v6.2S, v8.2S
    stp q30, q28, [x0, #-256]
    ext v28.16B, v6.16B, v12.16B, #8
    smlal2 v29.2D, v31.4S, v8.4S
    smull v22.2D, v6.2S, v9.2S
    smull2 v19.2D, v12.4S, v10.4S
    ext v26.16B, v12.16B, v13.16B, #8
    add v18.2D, v18.2D, v23.2D
    ext v27.16B, v9.16B, v10.16B, #8
    smull v30.2D, v12.2S, v9.2S
    smlal v29.2D, v31.2S, v8.2S
    smull v31.2D, v31.2S, v9.2S
    smlal2 v22.2D, v6.4S, v8.4S
    sub v21.4S, v6.4S, v26.4S
    smlal2 v31.2D, v28.4S, v8.4S
    smlal v22.2D, v12.2S, v8.2S
    smlal v19.2D, v13.2S, v10.2S
    smlal v30.2D, v26.2S, v10.2S
    add v20.2D, v20.2D, v29.2D
    sub v25.4S, v8.4S, v27.4S
    sub v28.4S, v28.4S, v13.4S
    smlal2 v31.2D, v12.4S, v9.4S
    add v24.2D, v24.2D, v22.2D
    stp q18, q20, [x0, #-224]
    smlal2 v19.2D, v13.4S, v9.4S
    smlal2 v30.2D, v26.4S, v9.4S
    add v23.2D, v23.2D, v31.2D
    ext v18.16B, v9.16B, v9.16B, #8
    smull2 v26.2D, v26.4S, v10.4S
    add v22.2D, v22.2D, v19.2D
    sub v18.4S, v18.4S, v10.4S
    smlsl2 v31.2D, v28.4S, v25.4S
    smlsl v23.2D, v21.2S, v25.2S
    smlsl2 v22.2D, v21.4S, v25.4S
    add v29.2D, v29.2D, v30.2D
    stp q24, q23, [x0, #-192]
    ext v23.16B, v28.16B, v21.16B, #8
    smlsl v22.2D, v23.2S, v25.2S
    ldp w12, w13, [x0, #72]
    smlsl2 v29.2D, v23.4S, v25.4S
    smlsl2 v30.2D, v28.4S, v18.4S
    smlsl2 v31.2D, v21.4S, v18.4S
    smull v20.2D, v14.2S, v17.2S
    smlsl2 v22.2D, v23.4S, v18.4S
    ext v18.16B, v14.16B, v15.16B, #8
    smlsl v29.2D, v28.2S, v25.2S
    ext v28.16B, v15.16B, v2.16B, #8
    smlal2 v26.2D, v13.4S, v27.4S
    smlal2 v20.2D, v14.4S, v16.4S
    stp q29, q22, [x0, #-160]
    smull2 v22.2D, v15.4S, v11.4S
    smull2 v24.2D, v28.4S, v11.4S
    ext v21.16B, v17.16B, v11.16B, #8
    ldp w4, w5, [x0, #48]
    smlal v26.2D, v14.2S, v16.2S
    ext v29.16B, v16.16B, v17.16B, #8
    smull2 v27.2D, v13.4S, v10.4S
    ldp w10, w11, [x0, #56]
    ldp w14, w15, [x0, #88]
    smull2 v23.2D, v14.4S, v29.4S
    smull x19, w4, w12
    smlal v20.2D, v15.2S, v16.2S
    smlal2 v22.2D, v28.4S, v21.4S
    sub v3.4S, v3.4S, v8.4S
    smull x17, w4, w11
    add v31.2D, v31.2D, v26.2D
    smaddl x19, w5, w11, x19
    smull2 v25.2D, v18.4S, v29.4S
    smlal v27.2D, v14.2S, v29.2S
    smlal2 v24.2D, v2.4S, v21.4S
    smull x20, w4, w13
    smlal2 v23.2D, v18.4S, v16.4S
    smaddl x17, w5, w10, x17
    smlal2 v25.2D, v15.4S, v21.4S
    smlal v27.2D, v18.2S, v16.2S
    smull x21, w4, w14
    sub v21.4S, v16.4S, v21.4S
    add v19.2D, v19.2D, v20.2D
    smull x16, w4, w10
    smlal2 v23.2D, v15.4S, v17.4S
    sub v8.4S, v8.4S, v16.4S
    smull2 v16.2D, v2.4S, v11.4S
    smlal2 v22.2D, v2.4S, v17.4S
    smull x22, w4, w15
    add v30.2D, v30.2D, v27.2D
    smaddl x21, w5, w13, x21
    add v26.2D, v26.2D, v23.2D
    smlal2 v25.2D, v28.4S, v17.4S
    smaddl x20, w5, w12, x20
    sub v28.4S, v14.4S, v28.4S
    add v20.2D, v20.2D, v22.2D
    smaddl x22, w5, w14, x22
    sub v18.4S, v18.4S, v2.4S
    add v23.2D, v23.2D, v24.2D
    ldp w6, w7, [x0, #64]
    smull x23, w5, w15
    ldp x4, x5, [x0, #288]
    sub x17, x5, x17
    sub x16, x4, x16
    add v27.2D, v27.2D, v25.2D
    add v25.2D, v25.2D, v16.2D
    sub v29.4S, v29.4S, v11.4S
    stp x16, x17, [x0, #288]
    smlsl2 v23.2D, v18.4S, v21.4S
    ldp x16, x17, [x0, #384]
    smaddl x22, w6, w13, x22
    smlsl2 v20.2D, v28.4S, v21.4S
    smlsl2 v25.2D, v18.4S, v29.4S
    smaddl x20, w6, w11, x20
    sub v5.4S, v5.4S, v13.4S
    sub v7.4S, v7.4S, v10.4S
    smaddl x20, w7, w10, x20
    ldp x4, x5, [x0, #304]
    smlsl v27.2D, v28.2S, v29.2S
    sub v0.4S, v0.4S, v6.4S
    smaddl x19, w6, w10, x19
    stp q22, q24, [x0, #192]
    smlsl v26.2D, v28.2S, v21.2S
    ext v21.16B, v29.16B, v21.16B, #8
    sub v2.4S, v13.4S, v2.4S
    sub v1.4S, v1.4S, v12.4S
    sub v14.4S, v6.4S, v14.4S
    str q16, [x0, #224]
    ldp w8, w9, [x0, #80]
    sub v15.4S, v12.4S, v15.4S
    smlsl2 v23.2D, v28.4S, v29.4S
    ldp q12, q6, [x0, #-192]
    sub x20, x5, x20
    smaddl x22, w7, w12, x22
    sub v11.4S, v10.4S, v11.4S
    sub v17.4S, v9.4S, v17.4S
    sub v4.4S, v4.4S, v9.4S
    ldp q9, q10, [x0, #-160]
    add v22.2D, v19.2D, v22.2D
    smlsl2 v27.2D, v28.4S, v21.4S
    smlsl2 v20.2D, v18.4S, v21.4S
    stp q23, q25, [x0, #160]
    smaddl x21, w6, w12, x21
    sub x19, x4, x19
    ldp q18, q13, [x0, #-224]
    smull x24, w6, w15
    add v24.2D, v26.2D, v24.2D
    stp x19, x20, [x0, #304]
    add v23.2D, v31.2D, v23.2D
    smaddl x23, w6, w14, x23
    add v16.2D, v27.2D, v16.2D
    ldp x19, x20, [x0, #400]
    smaddl x21, w7, w11, x21
    ldp x4, x5, [x0, #320]
    smaddl x23, w7, w13, x23
    add v25.2D, v30.2D, v25.2D
    add v12.2D, v12.2D, v22.2D
    add v9.2D, v9.2D, v16.2D
    ext v29.16B, v14.16B, v14.16B, #8
    smlsl v20.2D, v28.2S, v21.2S
    smaddl x22, w8, w11, x22
    smaddl x24, w7, w14, x24
    smaddl x21, w8, w10, x21
    add v10.2D, v20.2D, v10.2D
    str q20, [x0, #144]
    add v13.2D, v13.2D, v25.2D
    add v18.2D, v18.2D, v23.2D
    smaddl x22, w9, w10, x22
    smlsl v12.2D, v14.2S, v17.2S
    smlsl2 v23.2D, v14.4S, v11.4S
    smaddl x24, w8, w13, x24
    ext v28.16B, v2.16B, v2.16B, #8
    add v6.2D, v6.2D, v24.2D
    ext v21.16B, v15.16B, v15.16B, #8
    sub x21, x4, x21
    smlsl v18.2D, v14.2S, v8.2S
    smaddl x23, w8, w12, x23
    smlsl v9.2D, v14.2S, v11.2S
    sub x22, x5, x22
    stp x21, x22, [x0, #320]
    ldp x21, x22, [x0, #416]
    smlsl2 v24.2D, v28.4S, v11.4S
    smlsl v23.2D, v15.2S, v11.2S
    smlsl2 v25.2D, v21.4S, v11.4S
    ldp x4, x5, [x0, #336]
    smlsl2 v9.2D, v14.4S, v17.4S
    smlsl2 v12.2D, v14.4S, v8.4S
    smlsl2 v22.2D, v15.4S, v11.4S
    smaddl x24, w9, w12, x24
    add v14.4S, v0.4S, v14.4S
    smaddl x23, w9, w11, x23
    smlsl v24.2D, v28.2S, v11.2S
    smlsl2 v10.2D, v29.4S, v11.4S
    smull x25, w7, w15
    smlsl2 v23.2D, v15.4S, v17.4S
    smlsl v9.2D, v15.2S, v17.2S
    smlsl v12.2D, v15.2S, v8.2S
    smlsl v22.2D, v2.2S, v11.2S
    sub x24, x5, x24
    sub x23, x4, x23
    ldp x4, x5, [x0, #352]
    smlsl v10.2D, v29.2S, v11.2S
    smlsl2 v16.2D, v2.4S, v11.4S
    smlsl2 v9.2D, v15.4S, v8.4S
    smlsl2 v22.2D, v2.4S, v17.4S
    smaddl x25, w8, w14, x25
    smull x26, w8, w15
    smlsl v25.2D, v21.2S, v11.2S
    add v11.4S, v7.4S, v11.4S
    smlsl v23.2D, v2.2S, v17.2S
    smlsl2 v25.2D, v28.4S, v17.4S
    smlsl2 v6.2D, v29.4S, v17.4S
    stp q24, q16, [x0, #112]
    smull x27, w9, w15
    ext v24.16B, v14.16B, v14.16B, #8
    smlsl2 v23.2D, v2.4S, v8.4S
    smaddl x25, w9, w13, x25
    smlsl2 v13.2D, v29.4S, v8.4S
    smlsl2 v20.2D, v24.4S, v11.4S
    smlsl2 v10.2D, v21.4S, v17.4S
    smlsl v27.2D, v14.2S, v11.2S
    add v15.4S, v1.4S, v15.4S
    smlsl v10.2D, v21.2S, v17.2S
    smlsl v25.2D, v28.2S, v17.2S
    sub x25, x4, x25
    smaddl x26, w9, w14, x26
    ldp x4, x28, [x0, #368]
    smlsl v6.2D, v29.2S, v17.2S
    add v17.4S, v4.4S, v17.4S
    ldp w14, w15, [x0, #40]
    smlsl2 v18.2D, v14.4S, v11.4S
    smlsl v20.2D, v24.2S, v11.2S
    smlsl v9.2D, v2.2S, v8.2S
    smlsl2 v10.2D, v28.4S, v8.4S
    smlsl2 v12.2D, v15.4S, v11.4S
    smlsl v10.2D, v28.2S, v8.2S
    ldp w8, w9, [x0, #32]
    ext v16.16B, v15.16B, v15.16B, #8
    stp q25, q22, [x0, #80]
    add v2.4S, v5.4S, v2.4S
    smlsl2 v6.2D, v21.4S, v8.4S
    smlsl v18.2D, v15.2S, v11.2S
    smlsl2 v20.2D, v16.4S, v17.4S
    smlsl v19.2D, v14.2S, v17.2S
    smlsl2 v27.2D, v14.4S, v17.4S
    stp q10, q23, [x0, #48]
    smlsl2 v9.2D, v2.4S, v11.4S
    smlsl v6.2D, v21.2S, v8.2S
    ext v22.16B, v2.16B, v2.16B, #8
    ldp q25, q23, [x0, #-256]
    smsubl x20, w8, w15, x20
    smlsl v13.2D, v29.2S, v8.2S
    ldp q10, q29, [x0, #-192]
    smlsl2 v26.2D, v24.4S, v17.4S
    sub x26, x5, x26
    smsubl x21, w9, w15, x21
    smlsl v27.2D, v15.2S, v17.2S
    smlsl2 v18.2D, v15.4S, v17.4S
    smlsl v20.2D, v16.2S, v17.2S
    smlsl2 v6.2D, v22.4S, v11.4S
    str q9, [x0, #32]
    sub x27, x4, x27
    ldp w4, w5, [x0, #0]
    ldp w6, w7, [x0, #16]
    smsubl x20, w9, w14, x20
    smlsl2 v13.2D, v16.4S, v11.4S
    ldp w10, w11, [x0, #8]
    smlsl v18.2D, v2.2S, v17.2S
    stp x21, x22, [x0, #416]
    smlsl v12.2D, v2.2S, v11.2S
    smsubl x27, w4, w14, x27
    smlsl v26.2D, v24.2S, v17.2S
    smlsl v13.2D, v16.2S, v11.2S
    smsubl x24, w4, w11, x24
    smlsl v6.2D, v22.2S, v11.2S
    add v9.4S, v3.4S, v8.4S
    smsubl x28, w4, w15, x28
    ldp w12, w13, [x0, #24]
    smlsl2 v26.2D, v16.4S, v9.4S
    smsubl x23, w4, w10, x23
    smsubl x19, w7, w15, x19
    smlsl2 v19.2D, v14.4S, v9.4S
    smlsl2 v20.2D, v22.4S, v9.4S
    smsubl x16, w5, w15, x16
    smlsl2 v27.2D, v15.4S, v9.4S
    smlsl2 v13.2D, v22.4S, v17.4S
    smsubl x17, w6, w15, x17
    ldp q8, q21, [x0, #-160]
    smlsl2 v12.2D, v2.4S, v17.4S
    smsubl x16, w6, w14, x16
    smlsl v19.2D, v15.2S, v9.2S
    smlsl2 v18.2D, v2.4S, v9.4S
    smsubl x26, w4, w13, x26
    smsubl x25, w4, w12, x25
    stp q12, q6, [x0, #0]
    smsubl x19, w8, w14, x19
    smlsl v27.2D, v2.2S, v9.2S
    add v21.2D, v23.2D, v21.2D
    smlsl v13.2D, v22.2S, v17.2S
    ext v17.16B, v0.16B, v0.16B, #8
    smlsl v26.2D, v16.2S, v9.2S
    smlsl v20.2D, v22.2S, v9.2S
    smsubl x26, w5, w12, x26
    smsubl x28, w5, w14, x28
    add v8.2D, v25.2D, v8.2D
    smsubl x27, w5, w13, x27
    add v20.2D, v20.2D, v21.2D
    smlsl2 v21.2D, v17.4S, v7.4S
    add v27.2D, v27.2D, v8.2D
    smsubl x17, w7, w14, x17
    ldp q2, q28, [x0, #-288]
    smlsl2 v30.2D, v24.4S, v9.4S
    smsubl x17, w8, w13, x17
    ldp q6, q12, [x0, #-224]
    smlsl2 v27.2D, v5.4S, v7.4S
    smsubl x24, w5, w10, x24
    smsubl x16, w7, w13, x16
    add v10.2D, v2.2D, v10.2D
    smsubl x25, w5, w11, x25
    stp x23, x24, [x0, #336]
    add v29.2D, v28.2D, v29.2D
    smlsl v8.2D, v0.2S, v7.2S
    smsubl x16, w8, w12, x16
    smlsl v30.2D, v24.2S, v9.2S
    stp q18, q13, [x0, #-32]
    ldp q13, q18, [x0, #-320]
    smsubl x25, w6, w10, x25
    smlsl2 v8.2D, v0.4S, v4.4S
    smsubl x19, w9, w13, x19
    smsubl x26, w6, w11, x26
    smsubl x27, w6, w12, x27
    stp q27, q20, [x0, #-64]
    smsubl x27, w7, w11, x27
    smlsl v21.2D, v17.2S, v7.2S
    add v19.2D, v19.2D, v10.2D
    smlsl v31.2D, v14.2S, v9.2S
    add v26.2D, v26.2D, v29.2D
    smsubl x27, w8, w10, x27
    add v12.2D, v18.2D, v12.2D
    smsubl x28, w6, w13, x28
    smsubl x26, w7, w10, x26
    smsubl x16, w9, w11, x16
    smlsl2 v29.2D, v17.4S, v4.4S
    stp x25, x26, [x0, #352]
    smsubl x17, w9, w12, x17
    smlsl2 v19.2D, v1.4S, v7.4S
    add v30.2D, v30.2D, v12.2D
    add v6.2D, v13.2D, v6.2D
    ext v13.16B, v1.16B, v1.16B, #8
    stp x19, x20, [x0, #400]
    smsubl x28, w7, w12, x28
    smsubl x28, w8, w11, x28
    smlsl v10.2D, v0.2S, v4.2S
    smlsl v8.2D, v1.2S, v4.2S
    smlsl2 v21.2D, v13.4S, v4.4S
    stp x16, x17, [x0, #384]
    smsubl x28, w9, w10, x28
    smlsl v29.2D, v17.2S, v4.2S
    add v31.2D, v31.2D, v6.2D
    smlsl v6.2D, v0.2S, v3.2S
    smlsl2 v8.2D, v1.4S, v3.4S
    smlsl2 v10.2D, v0.4S, v3.4S
    smlsl2 v12.2D, v17.4S, v3.4S
    stp x27, x28, [x0, #368]
    smlsl2 v29.2D, v13.4S, v3.4S
    smlsl v19.2D, v5.2S, v7.2S
    smlsl v8.2D, v5.2S, v3.2S
    smlsl v21.2D, v13.2S, v4.2S
    ext v18.16B, v5.16B, v5.16B, #8
    smlsl v12.2D, v17.2S, v3.2S
    smlsl v29.2D, v13.2S, v3.2S
    smlsl2 v31.2D, v0.4S, v7.4S
    smlsl v10.2D, v1.2S, v3.2S
    smlsl2 v30.2D, v13.4S, v7.4S
    smlsl2 v21.2D, v18.4S, v3.4S
    stp q6, q12, [x0, #-224]
    smlsl2 v19.2D, v5.4S, v4.4S
    smlsl2 v26.2D, v18.4S, v7.4S
    smlsl v31.2D, v1.2S, v7.2S
    stp q10, q29, [x0, #-192]
    smlsl v30.2D, v13.2S, v7.2S
    smlsl v21.2D, v18.2S, v3.2S
    smlsl v26.2D, v18.2S, v7.2S
    smlsl2 v30.2D, v18.4S, v4.4S
    smlsl2 v31.2D, v1.4S, v4.4S
    stp q8, q21, [x0, #-160]
    smlsl v30.2D, v18.2S, v4.2S
    stp q19, q26, [x0, #-96]
    smlsl v31.2D, v5.2S, v4.2S
    smlsl2 v31.2D, v5.4S, v3.4S
    stp q31, q30, [x0, #-128]
    add x3, x3, #144
    add x1, x3, #1152
    add x2, x3, #1728
    add x0, x0, #848
    // Three complete polynomials for row 1.
    ldp q0, q1, [x3, #0]
    ldp q2, q3, [x3, #32]
    ldp q4, q5, [x3, #64]
    ushr v25.2D, v2.2D, #32
    smull2 v11.2D, v2.4S, v0.S[0]
    trn2 v22.2D, v0.2D, v1.2D
    trn2 v23.2D, v2.2D, v2.2D
    smull2 v13.2D, v25.4S, v1.S[1]
    ext v24.16B, v22.16B, v23.16B, #4
    smull2 v14.2D, v25.4S, v2.S[1]
    smull2 v12.2D, v25.4S, v0.S[1]
    ushr v25.2D, v5.2D, #32
    smlal2 v13.2D, v2.4S, v2.S[0]
    trn2 v22.2D, v3.2D, v4.2D
    smlal2 v12.2D, v2.4S, v1.S[0]
    smlal2 v14.2D, v5.4S, v3.S[0]
    trn2 v23.2D, v5.2D, v5.2D
    smull2 v15.2D, v25.4S, v3.S[1]
    smull2 v10.2D, v1.4S, v0.S[0]
    smlal2 v11.2D, v24.4S, v0.S[1]
    smlal2 v13.2D, v24.4S, v2.S[1]
    smlal2 v12.2D, v24.4S, v1.S[1]
    smlal2 v15.2D, v5.4S, v4.S[0]
    smlal v10.2D, v24.2S, v0.S[1]
    smlal2 v11.2D, v1.4S, v1.S[0]
    smlal2 v12.2D, v1.4S, v2.S[0]
    shl v21.2D, v0.2D, #32
    ldp q6, q7, [x3, #96]
    ldr q8, [x3, #128]
    smlal2 v13.2D, v4.4S, v3.S[0]
    smull2 v16.2D, v25.4S, v4.S[1]
    smlal v12.2D, v24.2S, v2.S[1]
    smlal v11.2D, v24.2S, v1.S[1]
    ext v24.16B, v22.16B, v23.16B, #4
    trn2 v23.2D, v8.2D, v8.2D
    smlal2 v10.2D, v0.4S, v1.S[0]
    smlal2 v16.2D, v5.4S, v5.S[0]
    smull2 v9.2D, v0.4S, v0.S[0]
    trn2 v22.2D, v6.2D, v7.2D
    smlal2 v14.2D, v24.4S, v3.S[1]
    smlal2 v15.2D, v24.4S, v4.S[1]
    smlal v13.2D, v24.2S, v3.S[1]
    smlal2 v11.2D, v0.4S, v2.S[0]
    smlal2 v16.2D, v24.4S, v5.S[1]
    smull2 v17.2D, v25.4S, v5.S[1]
    smlal2 v14.2D, v4.4S, v4.S[0]
    smlal2 v15.2D, v4.4S, v5.S[0]
    smlal2 v9.2D, v21.4S, v0.S[1]
    smlal2 v17.2D, v8.4S, v6.S[0]
    smlal2 v10.2D, v21.4S, v1.S[1]
    sub v26.4S, v0.4S, v3.4S
    smlal v14.2D, v24.2S, v4.S[1]
    smlal v15.2D, v24.2S, v5.S[1]
    ext v24.16B, v22.16B, v23.16B, #4
    smlal2 v11.2D, v21.4S, v2.S[1]
    sub v28.4S, v2.4S, v5.4S
    smlal2 v17.2D, v24.4S, v6.S[1]
    shl v21.2D, v3.2D, #32
    smlal2 v13.2D, v3.4S, v4.S[0]
    smlal2 v14.2D, v3.4S, v5.S[0]
    smlal2 v12.2D, v3.4S, v3.S[0]
    smlal2 v16.2D, v7.4S, v6.S[0]
    str q28, [x0, #80]
    ushr v25.2D, v8.2D, #32
    smlal2 v17.2D, v7.4S, v7.S[0]
    sub v27.4S, v1.4S, v4.4S
    smlal2 v14.2D, v21.4S, v5.S[1]
    smlal2 v13.2D, v21.4S, v4.S[1]
    smull2 v18.2D, v25.4S, v6.S[1]
    smlal2 v12.2D, v21.4S, v3.S[1]
    smlal v16.2D, v24.2S, v6.S[1]
    stp q26, q27, [x0, #48]
    smlal v17.2D, v24.2S, v7.S[1]
    sub v26.4S, v0.4S, v6.4S
    smull2 v19.2D, v25.4S, v7.S[1]
    sub v27.4S, v1.4S, v7.4S
    smlal2 v15.2D, v6.4S, v6.S[0]
    shl v21.2D, v6.2D, #32
    smlal2 v16.2D, v6.4S, v7.S[0]
    smlal2 v18.2D, v8.4S, v7.S[0]
    sub v28.4S, v2.4S, v8.4S
    smlal2 v17.2D, v6.4S, v8.S[0]
    smlal2 v19.2D, v8.4S, v8.S[0]
    smlal2 v15.2D, v21.4S, v6.S[1]
    smlal2 v16.2D, v21.4S, v7.S[1]
    smlal2 v17.2D, v21.4S, v8.S[1]
    str q28, [x0, #32]
    sub v28.4S, v5.4S, v8.4S
    add v29.2D, v12.2D, v15.2D
    smlal2 v18.2D, v24.4S, v7.S[1]
    stp q26, q27, [x0, #0]
    sub v26.4S, v3.4S, v6.4S
    smull2 v20.2D, v25.4S, v8.S[1]
    smlal2 v19.2D, v24.4S, v8.S[1]
    sub v27.4S, v4.4S, v7.4S
    add v31.2D, v14.2D, v17.2D
    add v30.2D, v13.2D, v16.2D
    smlal2 v18.2D, v7.4S, v8.S[0]
    ushr v25.2D, v28.2D, #32
    stp q19, q20, [x0, #496]
    add v16.2D, v16.2D, v19.2D
    add v17.2D, v17.2D, v20.2D
    trn2 v23.2D, v28.2D, v28.2D
    add v20.2D, v20.2D, v31.2D
    trn2 v22.2D, v26.2D, v27.2D
    add v19.2D, v19.2D, v30.2D
    smlal v18.2D, v24.2S, v8.S[1]
    smlsl2 v19.2D, v27.4S, v26.S[0]
    ext v24.16B, v22.16B, v23.16B, #4
    smlsl2 v20.2D, v28.4S, v26.S[0]
    add v15.2D, v15.2D, v18.2D
    str q18, [x0, #480]
    add v12.2D, v12.2D, v9.2D
    smlsl2 v16.2D, v25.4S, v27.S[1]
    smlsl2 v15.2D, v25.4S, v26.S[1]
    str q11, [x0, #272]
    add v18.2D, v18.2D, v29.2D
    smlsl2 v20.2D, v24.4S, v26.S[1]
    smlsl v19.2D, v24.2S, v26.S[1]
    smlsl2 v15.2D, v28.4S, v27.S[0]
    add v14.2D, v14.2D, v11.2D
    stp q9, q10, [x0, #240]
    smlsl2 v20.2D, v27.4S, v27.S[0]
    smlsl2 v15.2D, v24.4S, v27.S[1]
    add v9.2D, v9.2D, v29.2D
    smlsl2 v18.2D, v26.4S, v26.S[0]
    add v13.2D, v13.2D, v10.2D
    smlsl2 v16.2D, v28.4S, v28.S[0]
    shl v21.2D, v26.2D, #32
    add v11.2D, v11.2D, v31.2D
    smlsl v20.2D, v24.2S, v27.S[1]
    smlsl2 v15.2D, v27.4S, v28.S[0]
    smlsl2 v18.2D, v21.4S, v26.S[1]
    smlsl2 v19.2D, v26.4S, v27.S[0]
    stp q12, q13, [x0, #288]
    ldp q3, q4, [x2, #0]
    add v10.2D, v10.2D, v30.2D
    smlsl2 v17.2D, v25.4S, v28.S[1]
    smlsl2 v16.2D, v24.4S, v28.S[1]
    smlsl2 v20.2D, v26.4S, v28.S[0]
    stp q14, q9, [x0, #320]
    smlsl2 v19.2D, v21.4S, v27.S[1]
    smlsl v15.2D, v24.2S, v28.S[1]
    stp q16, q17, [x0, #448]
    ldp q5, q6, [x1, #32]
    smlsl2 v20.2D, v21.4S, v28.S[1]
    ldp q0, q1, [x1, #0]
    ldp q7, q8, [x2, #32]
    stp q18, q19, [x0, #384]
    ext v18.16B, v0.16B, v0.16B, #8
    stp q20, q15, [x0, #416]
    smull v22.2D, v0.2S, v3.2S
    smull v20.2D, v1.2S, v4.2S
    ext v21.16B, v1.16B, v1.16B, #8
    smull2 v19.2D, v18.4S, v3.4S
    stp q10, q11, [x0, #352]
    smlal v19.2D, v18.2S, v3.2S
    smull v18.2D, v18.2S, v4.2S
    ext v28.16B, v4.16B, v4.16B, #8
    ext v27.16B, v4.16B, v7.16B, #8
    ext v23.16B, v1.16B, v5.16B, #8
    smlal v20.2D, v21.2S, v7.2S
    smlal2 v18.2D, v21.4S, v3.4S
    sub v21.4S, v21.4S, v5.4S
    sub v29.4S, v3.4S, v27.4S
    sub v28.4S, v28.4S, v7.4S
    smlal2 v20.2D, v23.4S, v4.4S
    smlal2 v18.2D, v1.4S, v4.4S
    sub v26.4S, v0.4S, v23.4S
    add v30.2D, v19.2D, v20.2D
    smull2 v24.2D, v1.4S, v7.4S
    smull v25.2D, v0.2S, v4.2S
    add v31.2D, v22.2D, v18.2D
    smlsl2 v18.2D, v26.4S, v28.4S
    smlsl2 v20.2D, v21.4S, v28.4S
    smlal v24.2D, v5.2S, v7.2S
    smlal2 v25.2D, v0.4S, v3.4S
    smlsl v31.2D, v26.2S, v29.2S
    smlsl2 v18.2D, v21.4S, v29.4S
    ext v21.16B, v21.16B, v26.16B, #8
    ldp q9, q10, [x2, #64]
    ldr q11, [x2, #128]
    ext v29.16B, v29.16B, v29.16B, #8
    smull2 v28.2D, v21.4S, v28.4S
    smlal2 v24.2D, v5.4S, v4.4S
    ldp q14, q15, [x1, #96]
    smlal v25.2D, v1.2S, v3.2S
    ldp q12, q13, [x1, #64]
    smlsl v30.2D, v26.2S, v29.2S
    sub v28.2D, v24.2D, v28.2D
    ldp q16, q17, [x2, #96]
    stp q25, q31, [x0, #-288]
    stp q22, q19, [x0, #-320]
    ldr q2, [x1, #128]
    add v28.2D, v25.2D, v28.2D
    smlsl2 v30.2D, v26.4S, v29.4S
    ext v29.16B, v29.16B, v29.16B, #8
    smull2 v23.2D, v23.4S, v7.4S
    ext v31.16B, v6.16B, v6.16B, #8
    smlsl v28.2D, v21.2S, v29.2S
    smlal2 v23.2D, v5.4S, v27.4S
    smlsl2 v28.2D, v26.4S, v29.4S
    smull2 v29.2D, v5.4S, v7.4S
    smlal v23.2D, v6.2S, v8.2S
    stp q30, q28, [x0, #-256]
    ext v28.16B, v6.16B, v12.16B, #8
    smlal2 v29.2D, v31.4S, v8.4S
    smull v22.2D, v6.2S, v9.2S
    smull2 v19.2D, v12.4S, v10.4S
    ext v26.16B, v12.16B, v13.16B, #8
    add v18.2D, v18.2D, v23.2D
    ext v27.16B, v9.16B, v10.16B, #8
    smull v30.2D, v12.2S, v9.2S
    smlal v29.2D, v31.2S, v8.2S
    smull v31.2D, v31.2S, v9.2S
    smlal2 v22.2D, v6.4S, v8.4S
    sub v21.4S, v6.4S, v26.4S
    smlal2 v31.2D, v28.4S, v8.4S
    smlal v22.2D, v12.2S, v8.2S
    smlal v19.2D, v13.2S, v10.2S
    smlal v30.2D, v26.2S, v10.2S
    add v20.2D, v20.2D, v29.2D
    sub v25.4S, v8.4S, v27.4S
    sub v28.4S, v28.4S, v13.4S
    smlal2 v31.2D, v12.4S, v9.4S
    add v24.2D, v24.2D, v22.2D
    stp q18, q20, [x0, #-224]
    smlal2 v19.2D, v13.4S, v9.4S
    smlal2 v30.2D, v26.4S, v9.4S
    add v23.2D, v23.2D, v31.2D
    ext v18.16B, v9.16B, v9.16B, #8
    smull2 v26.2D, v26.4S, v10.4S
    add v22.2D, v22.2D, v19.2D
    sub v18.4S, v18.4S, v10.4S
    smlsl2 v31.2D, v28.4S, v25.4S
    smlsl v23.2D, v21.2S, v25.2S
    smlsl2 v22.2D, v21.4S, v25.4S
    add v29.2D, v29.2D, v30.2D
    stp q24, q23, [x0, #-192]
    ext v23.16B, v28.16B, v21.16B, #8
    smlsl v22.2D, v23.2S, v25.2S
    ldp w12, w13, [x0, #72]
    smlsl2 v29.2D, v23.4S, v25.4S
    smlsl2 v30.2D, v28.4S, v18.4S
    smlsl2 v31.2D, v21.4S, v18.4S
    smull v20.2D, v14.2S, v17.2S
    smlsl2 v22.2D, v23.4S, v18.4S
    ext v18.16B, v14.16B, v15.16B, #8
    smlsl v29.2D, v28.2S, v25.2S
    ext v28.16B, v15.16B, v2.16B, #8
    smlal2 v26.2D, v13.4S, v27.4S
    smlal2 v20.2D, v14.4S, v16.4S
    stp q29, q22, [x0, #-160]
    smull2 v22.2D, v15.4S, v11.4S
    smull2 v24.2D, v28.4S, v11.4S
    ext v21.16B, v17.16B, v11.16B, #8
    ldp w4, w5, [x0, #48]
    smlal v26.2D, v14.2S, v16.2S
    ext v29.16B, v16.16B, v17.16B, #8
    smull2 v27.2D, v13.4S, v10.4S
    ldp w10, w11, [x0, #56]
    ldp w14, w15, [x0, #88]
    smull2 v23.2D, v14.4S, v29.4S
    smull x19, w4, w12
    smlal v20.2D, v15.2S, v16.2S
    smlal2 v22.2D, v28.4S, v21.4S
    sub v3.4S, v3.4S, v8.4S
    smull x17, w4, w11
    add v31.2D, v31.2D, v26.2D
    smaddl x19, w5, w11, x19
    smull2 v25.2D, v18.4S, v29.4S
    smlal v27.2D, v14.2S, v29.2S
    smlal2 v24.2D, v2.4S, v21.4S
    smull x20, w4, w13
    smlal2 v23.2D, v18.4S, v16.4S
    smaddl x17, w5, w10, x17
    smlal2 v25.2D, v15.4S, v21.4S
    smlal v27.2D, v18.2S, v16.2S
    smull x21, w4, w14
    sub v21.4S, v16.4S, v21.4S
    add v19.2D, v19.2D, v20.2D
    smull x16, w4, w10
    smlal2 v23.2D, v15.4S, v17.4S
    sub v8.4S, v8.4S, v16.4S
    smull2 v16.2D, v2.4S, v11.4S
    smlal2 v22.2D, v2.4S, v17.4S
    smull x22, w4, w15
    add v30.2D, v30.2D, v27.2D
    smaddl x21, w5, w13, x21
    add v26.2D, v26.2D, v23.2D
    smlal2 v25.2D, v28.4S, v17.4S
    smaddl x20, w5, w12, x20
    sub v28.4S, v14.4S, v28.4S
    add v20.2D, v20.2D, v22.2D
    smaddl x22, w5, w14, x22
    sub v18.4S, v18.4S, v2.4S
    add v23.2D, v23.2D, v24.2D
    ldp w6, w7, [x0, #64]
    smull x23, w5, w15
    ldp x4, x5, [x0, #288]
    sub x17, x5, x17
    sub x16, x4, x16
    add v27.2D, v27.2D, v25.2D
    add v25.2D, v25.2D, v16.2D
    sub v29.4S, v29.4S, v11.4S
    stp x16, x17, [x0, #288]
    smlsl2 v23.2D, v18.4S, v21.4S
    ldp x16, x17, [x0, #384]
    smaddl x22, w6, w13, x22
    smlsl2 v20.2D, v28.4S, v21.4S
    smlsl2 v25.2D, v18.4S, v29.4S
    smaddl x20, w6, w11, x20
    sub v5.4S, v5.4S, v13.4S
    sub v7.4S, v7.4S, v10.4S
    smaddl x20, w7, w10, x20
    ldp x4, x5, [x0, #304]
    smlsl v27.2D, v28.2S, v29.2S
    sub v0.4S, v0.4S, v6.4S
    smaddl x19, w6, w10, x19
    stp q22, q24, [x0, #192]
    smlsl v26.2D, v28.2S, v21.2S
    ext v21.16B, v29.16B, v21.16B, #8
    sub v2.4S, v13.4S, v2.4S
    sub v1.4S, v1.4S, v12.4S
    sub v14.4S, v6.4S, v14.4S
    str q16, [x0, #224]
    ldp w8, w9, [x0, #80]
    sub v15.4S, v12.4S, v15.4S
    smlsl2 v23.2D, v28.4S, v29.4S
    ldp q12, q6, [x0, #-192]
    sub x20, x5, x20
    smaddl x22, w7, w12, x22
    sub v11.4S, v10.4S, v11.4S
    sub v17.4S, v9.4S, v17.4S
    sub v4.4S, v4.4S, v9.4S
    ldp q9, q10, [x0, #-160]
    add v22.2D, v19.2D, v22.2D
    smlsl2 v27.2D, v28.4S, v21.4S
    smlsl2 v20.2D, v18.4S, v21.4S
    stp q23, q25, [x0, #160]
    smaddl x21, w6, w12, x21
    sub x19, x4, x19
    ldp q18, q13, [x0, #-224]
    smull x24, w6, w15
    add v24.2D, v26.2D, v24.2D
    stp x19, x20, [x0, #304]
    add v23.2D, v31.2D, v23.2D
    smaddl x23, w6, w14, x23
    add v16.2D, v27.2D, v16.2D
    ldp x19, x20, [x0, #400]
    smaddl x21, w7, w11, x21
    ldp x4, x5, [x0, #320]
    smaddl x23, w7, w13, x23
    add v25.2D, v30.2D, v25.2D
    add v12.2D, v12.2D, v22.2D
    add v9.2D, v9.2D, v16.2D
    ext v29.16B, v14.16B, v14.16B, #8
    smlsl v20.2D, v28.2S, v21.2S
    smaddl x22, w8, w11, x22
    smaddl x24, w7, w14, x24
    smaddl x21, w8, w10, x21
    add v10.2D, v20.2D, v10.2D
    str q20, [x0, #144]
    add v13.2D, v13.2D, v25.2D
    add v18.2D, v18.2D, v23.2D
    smaddl x22, w9, w10, x22
    smlsl v12.2D, v14.2S, v17.2S
    smlsl2 v23.2D, v14.4S, v11.4S
    smaddl x24, w8, w13, x24
    ext v28.16B, v2.16B, v2.16B, #8
    add v6.2D, v6.2D, v24.2D
    ext v21.16B, v15.16B, v15.16B, #8
    sub x21, x4, x21
    smlsl v18.2D, v14.2S, v8.2S
    smaddl x23, w8, w12, x23
    smlsl v9.2D, v14.2S, v11.2S
    sub x22, x5, x22
    stp x21, x22, [x0, #320]
    ldp x21, x22, [x0, #416]
    smlsl2 v24.2D, v28.4S, v11.4S
    smlsl v23.2D, v15.2S, v11.2S
    smlsl2 v25.2D, v21.4S, v11.4S
    ldp x4, x5, [x0, #336]
    smlsl2 v9.2D, v14.4S, v17.4S
    smlsl2 v12.2D, v14.4S, v8.4S
    smlsl2 v22.2D, v15.4S, v11.4S
    smaddl x24, w9, w12, x24
    add v14.4S, v0.4S, v14.4S
    smaddl x23, w9, w11, x23
    smlsl v24.2D, v28.2S, v11.2S
    smlsl2 v10.2D, v29.4S, v11.4S
    smull x25, w7, w15
    smlsl2 v23.2D, v15.4S, v17.4S
    smlsl v9.2D, v15.2S, v17.2S
    smlsl v12.2D, v15.2S, v8.2S
    smlsl v22.2D, v2.2S, v11.2S
    sub x24, x5, x24
    sub x23, x4, x23
    ldp x4, x5, [x0, #352]
    smlsl v10.2D, v29.2S, v11.2S
    smlsl2 v16.2D, v2.4S, v11.4S
    smlsl2 v9.2D, v15.4S, v8.4S
    smlsl2 v22.2D, v2.4S, v17.4S
    smaddl x25, w8, w14, x25
    smull x26, w8, w15
    smlsl v25.2D, v21.2S, v11.2S
    add v11.4S, v7.4S, v11.4S
    smlsl v23.2D, v2.2S, v17.2S
    smlsl2 v25.2D, v28.4S, v17.4S
    smlsl2 v6.2D, v29.4S, v17.4S
    stp q24, q16, [x0, #112]
    smull x27, w9, w15
    ext v24.16B, v14.16B, v14.16B, #8
    smlsl2 v23.2D, v2.4S, v8.4S
    smaddl x25, w9, w13, x25
    smlsl2 v13.2D, v29.4S, v8.4S
    smlsl2 v20.2D, v24.4S, v11.4S
    smlsl2 v10.2D, v21.4S, v17.4S
    smlsl v27.2D, v14.2S, v11.2S
    add v15.4S, v1.4S, v15.4S
    smlsl v10.2D, v21.2S, v17.2S
    smlsl v25.2D, v28.2S, v17.2S
    sub x25, x4, x25
    smaddl x26, w9, w14, x26
    ldp x4, x28, [x0, #368]
    smlsl v6.2D, v29.2S, v17.2S
    add v17.4S, v4.4S, v17.4S
    ldp w14, w15, [x0, #40]
    smlsl2 v18.2D, v14.4S, v11.4S
    smlsl v20.2D, v24.2S, v11.2S
    smlsl v9.2D, v2.2S, v8.2S
    smlsl2 v10.2D, v28.4S, v8.4S
    smlsl2 v12.2D, v15.4S, v11.4S
    smlsl v10.2D, v28.2S, v8.2S
    ldp w8, w9, [x0, #32]
    ext v16.16B, v15.16B, v15.16B, #8
    stp q25, q22, [x0, #80]
    add v2.4S, v5.4S, v2.4S
    smlsl2 v6.2D, v21.4S, v8.4S
    smlsl v18.2D, v15.2S, v11.2S
    smlsl2 v20.2D, v16.4S, v17.4S
    smlsl v19.2D, v14.2S, v17.2S
    smlsl2 v27.2D, v14.4S, v17.4S
    stp q10, q23, [x0, #48]
    smlsl2 v9.2D, v2.4S, v11.4S
    smlsl v6.2D, v21.2S, v8.2S
    ext v22.16B, v2.16B, v2.16B, #8
    ldp q25, q23, [x0, #-256]
    smsubl x20, w8, w15, x20
    smlsl v13.2D, v29.2S, v8.2S
    ldp q10, q29, [x0, #-192]
    smlsl2 v26.2D, v24.4S, v17.4S
    sub x26, x5, x26
    smsubl x21, w9, w15, x21
    smlsl v27.2D, v15.2S, v17.2S
    smlsl2 v18.2D, v15.4S, v17.4S
    smlsl v20.2D, v16.2S, v17.2S
    smlsl2 v6.2D, v22.4S, v11.4S
    str q9, [x0, #32]
    sub x27, x4, x27
    ldp w4, w5, [x0, #0]
    ldp w6, w7, [x0, #16]
    smsubl x20, w9, w14, x20
    smlsl2 v13.2D, v16.4S, v11.4S
    ldp w10, w11, [x0, #8]
    smlsl v18.2D, v2.2S, v17.2S
    stp x21, x22, [x0, #416]
    smlsl v12.2D, v2.2S, v11.2S
    smsubl x27, w4, w14, x27
    smlsl v26.2D, v24.2S, v17.2S
    smlsl v13.2D, v16.2S, v11.2S
    smsubl x24, w4, w11, x24
    smlsl v6.2D, v22.2S, v11.2S
    add v9.4S, v3.4S, v8.4S
    smsubl x28, w4, w15, x28
    ldp w12, w13, [x0, #24]
    smlsl2 v26.2D, v16.4S, v9.4S
    smsubl x23, w4, w10, x23
    smsubl x19, w7, w15, x19
    smlsl2 v19.2D, v14.4S, v9.4S
    smlsl2 v20.2D, v22.4S, v9.4S
    smsubl x16, w5, w15, x16
    smlsl2 v27.2D, v15.4S, v9.4S
    smlsl2 v13.2D, v22.4S, v17.4S
    smsubl x17, w6, w15, x17
    ldp q8, q21, [x0, #-160]
    smlsl2 v12.2D, v2.4S, v17.4S
    smsubl x16, w6, w14, x16
    smlsl v19.2D, v15.2S, v9.2S
    smlsl2 v18.2D, v2.4S, v9.4S
    smsubl x26, w4, w13, x26
    smsubl x25, w4, w12, x25
    stp q12, q6, [x0, #0]
    smsubl x19, w8, w14, x19
    smlsl v27.2D, v2.2S, v9.2S
    add v21.2D, v23.2D, v21.2D
    smlsl v13.2D, v22.2S, v17.2S
    ext v17.16B, v0.16B, v0.16B, #8
    smlsl v26.2D, v16.2S, v9.2S
    smlsl v20.2D, v22.2S, v9.2S
    smsubl x26, w5, w12, x26
    smsubl x28, w5, w14, x28
    add v8.2D, v25.2D, v8.2D
    smsubl x27, w5, w13, x27
    add v20.2D, v20.2D, v21.2D
    smlsl2 v21.2D, v17.4S, v7.4S
    add v27.2D, v27.2D, v8.2D
    smsubl x17, w7, w14, x17
    ldp q2, q28, [x0, #-288]
    smlsl2 v30.2D, v24.4S, v9.4S
    smsubl x17, w8, w13, x17
    ldp q6, q12, [x0, #-224]
    smlsl2 v27.2D, v5.4S, v7.4S
    smsubl x24, w5, w10, x24
    smsubl x16, w7, w13, x16
    add v10.2D, v2.2D, v10.2D
    smsubl x25, w5, w11, x25
    stp x23, x24, [x0, #336]
    add v29.2D, v28.2D, v29.2D
    smlsl v8.2D, v0.2S, v7.2S
    smsubl x16, w8, w12, x16
    smlsl v30.2D, v24.2S, v9.2S
    stp q18, q13, [x0, #-32]
    ldp q13, q18, [x0, #-320]
    smsubl x25, w6, w10, x25
    smlsl2 v8.2D, v0.4S, v4.4S
    smsubl x19, w9, w13, x19
    smsubl x26, w6, w11, x26
    smsubl x27, w6, w12, x27
    stp q27, q20, [x0, #-64]
    smsubl x27, w7, w11, x27
    smlsl v21.2D, v17.2S, v7.2S
    add v19.2D, v19.2D, v10.2D
    smlsl v31.2D, v14.2S, v9.2S
    add v26.2D, v26.2D, v29.2D
    smsubl x27, w8, w10, x27
    add v12.2D, v18.2D, v12.2D
    smsubl x28, w6, w13, x28
    smsubl x26, w7, w10, x26
    smsubl x16, w9, w11, x16
    smlsl2 v29.2D, v17.4S, v4.4S
    stp x25, x26, [x0, #352]
    smsubl x17, w9, w12, x17
    smlsl2 v19.2D, v1.4S, v7.4S
    add v30.2D, v30.2D, v12.2D
    add v6.2D, v13.2D, v6.2D
    ext v13.16B, v1.16B, v1.16B, #8
    stp x19, x20, [x0, #400]
    smsubl x28, w7, w12, x28
    smsubl x28, w8, w11, x28
    smlsl v10.2D, v0.2S, v4.2S
    smlsl v8.2D, v1.2S, v4.2S
    smlsl2 v21.2D, v13.4S, v4.4S
    stp x16, x17, [x0, #384]
    smsubl x28, w9, w10, x28
    smlsl v29.2D, v17.2S, v4.2S
    add v31.2D, v31.2D, v6.2D
    smlsl v6.2D, v0.2S, v3.2S
    smlsl2 v8.2D, v1.4S, v3.4S
    smlsl2 v10.2D, v0.4S, v3.4S
    smlsl2 v12.2D, v17.4S, v3.4S
    stp x27, x28, [x0, #368]
    smlsl2 v29.2D, v13.4S, v3.4S
    smlsl v19.2D, v5.2S, v7.2S
    smlsl v8.2D, v5.2S, v3.2S
    smlsl v21.2D, v13.2S, v4.2S
    ext v18.16B, v5.16B, v5.16B, #8
    smlsl v12.2D, v17.2S, v3.2S
    smlsl v29.2D, v13.2S, v3.2S
    smlsl2 v31.2D, v0.4S, v7.4S
    smlsl v10.2D, v1.2S, v3.2S
    smlsl2 v30.2D, v13.4S, v7.4S
    smlsl2 v21.2D, v18.4S, v3.4S
    stp q6, q12, [x0, #-224]
    smlsl2 v19.2D, v5.4S, v4.4S
    smlsl2 v26.2D, v18.4S, v7.4S
    smlsl v31.2D, v1.2S, v7.2S
    stp q10, q29, [x0, #-192]
    smlsl v30.2D, v13.2S, v7.2S
    smlsl v21.2D, v18.2S, v3.2S
    smlsl v26.2D, v18.2S, v7.2S
    smlsl2 v30.2D, v18.4S, v4.4S
    smlsl2 v31.2D, v1.4S, v4.4S
    stp q8, q21, [x0, #-160]
    smlsl v30.2D, v18.2S, v4.2S
    stp q19, q26, [x0, #-96]
    smlsl v31.2D, v5.2S, v4.2S
    smlsl2 v31.2D, v5.4S, v3.4S
    stp q31, q30, [x0, #-128]
    add x3, x3, #432
    add x1, sp, #1184
    add x2, sp, #1904
    add x0, x0, #848
    // Three complete polynomials for row 2.
    ldp q0, q1, [x3, #0]
    ldp q2, q3, [x3, #32]
    ldp q4, q5, [x3, #64]
    ushr v25.2D, v2.2D, #32
    smull2 v11.2D, v2.4S, v0.S[0]
    trn2 v22.2D, v0.2D, v1.2D
    trn2 v23.2D, v2.2D, v2.2D
    smull2 v13.2D, v25.4S, v1.S[1]
    ext v24.16B, v22.16B, v23.16B, #4
    smull2 v14.2D, v25.4S, v2.S[1]
    smull2 v12.2D, v25.4S, v0.S[1]
    ushr v25.2D, v5.2D, #32
    smlal2 v13.2D, v2.4S, v2.S[0]
    trn2 v22.2D, v3.2D, v4.2D
    smlal2 v12.2D, v2.4S, v1.S[0]
    smlal2 v14.2D, v5.4S, v3.S[0]
    trn2 v23.2D, v5.2D, v5.2D
    smull2 v15.2D, v25.4S, v3.S[1]
    smull2 v10.2D, v1.4S, v0.S[0]
    smlal2 v11.2D, v24.4S, v0.S[1]
    smlal2 v13.2D, v24.4S, v2.S[1]
    smlal2 v12.2D, v24.4S, v1.S[1]
    smlal2 v15.2D, v5.4S, v4.S[0]
    smlal v10.2D, v24.2S, v0.S[1]
    smlal2 v11.2D, v1.4S, v1.S[0]
    smlal2 v12.2D, v1.4S, v2.S[0]
    shl v21.2D, v0.2D, #32
    ldp q6, q7, [x3, #96]
    ldr q8, [x3, #128]
    smlal2 v13.2D, v4.4S, v3.S[0]
    smull2 v16.2D, v25.4S, v4.S[1]
    smlal v12.2D, v24.2S, v2.S[1]
    smlal v11.2D, v24.2S, v1.S[1]
    ext v24.16B, v22.16B, v23.16B, #4
    trn2 v23.2D, v8.2D, v8.2D
    smlal2 v10.2D, v0.4S, v1.S[0]
    smlal2 v16.2D, v5.4S, v5.S[0]
    smull2 v9.2D, v0.4S, v0.S[0]
    trn2 v22.2D, v6.2D, v7.2D
    smlal2 v14.2D, v24.4S, v3.S[1]
    smlal2 v15.2D, v24.4S, v4.S[1]
    smlal v13.2D, v24.2S, v3.S[1]
    smlal2 v11.2D, v0.4S, v2.S[0]
    smlal2 v16.2D, v24.4S, v5.S[1]
    smull2 v17.2D, v25.4S, v5.S[1]
    smlal2 v14.2D, v4.4S, v4.S[0]
    smlal2 v15.2D, v4.4S, v5.S[0]
    smlal2 v9.2D, v21.4S, v0.S[1]
    smlal2 v17.2D, v8.4S, v6.S[0]
    smlal2 v10.2D, v21.4S, v1.S[1]
    sub v26.4S, v0.4S, v3.4S
    smlal v14.2D, v24.2S, v4.S[1]
    smlal v15.2D, v24.2S, v5.S[1]
    ext v24.16B, v22.16B, v23.16B, #4
    smlal2 v11.2D, v21.4S, v2.S[1]
    sub v28.4S, v2.4S, v5.4S
    smlal2 v17.2D, v24.4S, v6.S[1]
    shl v21.2D, v3.2D, #32
    smlal2 v13.2D, v3.4S, v4.S[0]
    smlal2 v14.2D, v3.4S, v5.S[0]
    smlal2 v12.2D, v3.4S, v3.S[0]
    smlal2 v16.2D, v7.4S, v6.S[0]
    str q28, [x0, #80]
    ushr v25.2D, v8.2D, #32
    smlal2 v17.2D, v7.4S, v7.S[0]
    sub v27.4S, v1.4S, v4.4S
    smlal2 v14.2D, v21.4S, v5.S[1]
    smlal2 v13.2D, v21.4S, v4.S[1]
    smull2 v18.2D, v25.4S, v6.S[1]
    smlal2 v12.2D, v21.4S, v3.S[1]
    smlal v16.2D, v24.2S, v6.S[1]
    stp q26, q27, [x0, #48]
    smlal v17.2D, v24.2S, v7.S[1]
    sub v26.4S, v0.4S, v6.4S
    smull2 v19.2D, v25.4S, v7.S[1]
    sub v27.4S, v1.4S, v7.4S
    smlal2 v15.2D, v6.4S, v6.S[0]
    shl v21.2D, v6.2D, #32
    smlal2 v16.2D, v6.4S, v7.S[0]
    smlal2 v18.2D, v8.4S, v7.S[0]
    sub v28.4S, v2.4S, v8.4S
    smlal2 v17.2D, v6.4S, v8.S[0]
    smlal2 v19.2D, v8.4S, v8.S[0]
    smlal2 v15.2D, v21.4S, v6.S[1]
    smlal2 v16.2D, v21.4S, v7.S[1]
    smlal2 v17.2D, v21.4S, v8.S[1]
    str q28, [x0, #32]
    sub v28.4S, v5.4S, v8.4S
    add v29.2D, v12.2D, v15.2D
    smlal2 v18.2D, v24.4S, v7.S[1]
    stp q26, q27, [x0, #0]
    sub v26.4S, v3.4S, v6.4S
    smull2 v20.2D, v25.4S, v8.S[1]
    smlal2 v19.2D, v24.4S, v8.S[1]
    sub v27.4S, v4.4S, v7.4S
    add v31.2D, v14.2D, v17.2D
    add v30.2D, v13.2D, v16.2D
    smlal2 v18.2D, v7.4S, v8.S[0]
    ushr v25.2D, v28.2D, #32
    stp q19, q20, [x0, #496]
    add v16.2D, v16.2D, v19.2D
    add v17.2D, v17.2D, v20.2D
    trn2 v23.2D, v28.2D, v28.2D
    add v20.2D, v20.2D, v31.2D
    trn2 v22.2D, v26.2D, v27.2D
    add v19.2D, v19.2D, v30.2D
    smlal v18.2D, v24.2S, v8.S[1]
    smlsl2 v19.2D, v27.4S, v26.S[0]
    ext v24.16B, v22.16B, v23.16B, #4
    smlsl2 v20.2D, v28.4S, v26.S[0]
    add v15.2D, v15.2D, v18.2D
    str q18, [x0, #480]
    add v12.2D, v12.2D, v9.2D
    smlsl2 v16.2D, v25.4S, v27.S[1]
    smlsl2 v15.2D, v25.4S, v26.S[1]
    str q11, [x0, #272]
    add v18.2D, v18.2D, v29.2D
    smlsl2 v20.2D, v24.4S, v26.S[1]
    smlsl v19.2D, v24.2S, v26.S[1]
    smlsl2 v15.2D, v28.4S, v27.S[0]
    add v14.2D, v14.2D, v11.2D
    stp q9, q10, [x0, #240]
    smlsl2 v20.2D, v27.4S, v27.S[0]
    smlsl2 v15.2D, v24.4S, v27.S[1]
    add v9.2D, v9.2D, v29.2D
    smlsl2 v18.2D, v26.4S, v26.S[0]
    add v13.2D, v13.2D, v10.2D
    smlsl2 v16.2D, v28.4S, v28.S[0]
    shl v21.2D, v26.2D, #32
    add v11.2D, v11.2D, v31.2D
    smlsl v20.2D, v24.2S, v27.S[1]
    smlsl2 v15.2D, v27.4S, v28.S[0]
    smlsl2 v18.2D, v21.4S, v26.S[1]
    smlsl2 v19.2D, v26.4S, v27.S[0]
    stp q12, q13, [x0, #288]
    ldp q3, q4, [x2, #0]
    add v10.2D, v10.2D, v30.2D
    smlsl2 v17.2D, v25.4S, v28.S[1]
    smlsl2 v16.2D, v24.4S, v28.S[1]
    smlsl2 v20.2D, v26.4S, v28.S[0]
    stp q14, q9, [x0, #320]
    smlsl2 v19.2D, v21.4S, v27.S[1]
    smlsl v15.2D, v24.2S, v28.S[1]
    stp q16, q17, [x0, #448]
    ldp q5, q6, [x1, #32]
    smlsl2 v20.2D, v21.4S, v28.S[1]
    ldp q0, q1, [x1, #0]
    ldp q7, q8, [x2, #32]
    stp q18, q19, [x0, #384]
    ext v18.16B, v0.16B, v0.16B, #8
    stp q20, q15, [x0, #416]
    smull v22.2D, v0.2S, v3.2S
    smull v20.2D, v1.2S, v4.2S
    ext v21.16B, v1.16B, v1.16B, #8
    smull2 v19.2D, v18.4S, v3.4S
    stp q10, q11, [x0, #352]
    smlal v19.2D, v18.2S, v3.2S
    smull v18.2D, v18.2S, v4.2S
    ext v28.16B, v4.16B, v4.16B, #8
    ext v27.16B, v4.16B, v7.16B, #8
    ext v23.16B, v1.16B, v5.16B, #8
    smlal v20.2D, v21.2S, v7.2S
    smlal2 v18.2D, v21.4S, v3.4S
    sub v21.4S, v21.4S, v5.4S
    sub v29.4S, v3.4S, v27.4S
    sub v28.4S, v28.4S, v7.4S
    smlal2 v20.2D, v23.4S, v4.4S
    smlal2 v18.2D, v1.4S, v4.4S
    sub v26.4S, v0.4S, v23.4S
    add v30.2D, v19.2D, v20.2D
    smull2 v24.2D, v1.4S, v7.4S
    smull v25.2D, v0.2S, v4.2S
    add v31.2D, v22.2D, v18.2D
    smlsl2 v18.2D, v26.4S, v28.4S
    smlsl2 v20.2D, v21.4S, v28.4S
    smlal v24.2D, v5.2S, v7.2S
    smlal2 v25.2D, v0.4S, v3.4S
    smlsl v31.2D, v26.2S, v29.2S
    smlsl2 v18.2D, v21.4S, v29.4S
    ext v21.16B, v21.16B, v26.16B, #8
    ldp q9, q10, [x2, #64]
    ldr q11, [x2, #128]
    ext v29.16B, v29.16B, v29.16B, #8
    smull2 v28.2D, v21.4S, v28.4S
    smlal2 v24.2D, v5.4S, v4.4S
    ldp q14, q15, [x1, #96]
    smlal v25.2D, v1.2S, v3.2S
    ldp q12, q13, [x1, #64]
    smlsl v30.2D, v26.2S, v29.2S
    sub v28.2D, v24.2D, v28.2D
    ldp q16, q17, [x2, #96]
    stp q25, q31, [x0, #-288]
    stp q22, q19, [x0, #-320]
    ldr q2, [x1, #128]
    add v28.2D, v25.2D, v28.2D
    smlsl2 v30.2D, v26.4S, v29.4S
    ext v29.16B, v29.16B, v29.16B, #8
    smull2 v23.2D, v23.4S, v7.4S
    ext v31.16B, v6.16B, v6.16B, #8
    smlsl v28.2D, v21.2S, v29.2S
    smlal2 v23.2D, v5.4S, v27.4S
    smlsl2 v28.2D, v26.4S, v29.4S
    smull2 v29.2D, v5.4S, v7.4S
    smlal v23.2D, v6.2S, v8.2S
    stp q30, q28, [x0, #-256]
    ext v28.16B, v6.16B, v12.16B, #8
    smlal2 v29.2D, v31.4S, v8.4S
    smull v22.2D, v6.2S, v9.2S
    smull2 v19.2D, v12.4S, v10.4S
    ext v26.16B, v12.16B, v13.16B, #8
    add v18.2D, v18.2D, v23.2D
    ext v27.16B, v9.16B, v10.16B, #8
    smull v30.2D, v12.2S, v9.2S
    smlal v29.2D, v31.2S, v8.2S
    smull v31.2D, v31.2S, v9.2S
    smlal2 v22.2D, v6.4S, v8.4S
    sub v21.4S, v6.4S, v26.4S
    smlal2 v31.2D, v28.4S, v8.4S
    smlal v22.2D, v12.2S, v8.2S
    smlal v19.2D, v13.2S, v10.2S
    smlal v30.2D, v26.2S, v10.2S
    add v20.2D, v20.2D, v29.2D
    sub v25.4S, v8.4S, v27.4S
    sub v28.4S, v28.4S, v13.4S
    smlal2 v31.2D, v12.4S, v9.4S
    add v24.2D, v24.2D, v22.2D
    stp q18, q20, [x0, #-224]
    smlal2 v19.2D, v13.4S, v9.4S
    smlal2 v30.2D, v26.4S, v9.4S
    add v23.2D, v23.2D, v31.2D
    ext v18.16B, v9.16B, v9.16B, #8
    smull2 v26.2D, v26.4S, v10.4S
    add v22.2D, v22.2D, v19.2D
    sub v18.4S, v18.4S, v10.4S
    smlsl2 v31.2D, v28.4S, v25.4S
    smlsl v23.2D, v21.2S, v25.2S
    smlsl2 v22.2D, v21.4S, v25.4S
    add v29.2D, v29.2D, v30.2D
    stp q24, q23, [x0, #-192]
    ext v23.16B, v28.16B, v21.16B, #8
    smlsl v22.2D, v23.2S, v25.2S
    ldp w12, w13, [x0, #72]
    smlsl2 v29.2D, v23.4S, v25.4S
    smlsl2 v30.2D, v28.4S, v18.4S
    smlsl2 v31.2D, v21.4S, v18.4S
    smull v20.2D, v14.2S, v17.2S
    smlsl2 v22.2D, v23.4S, v18.4S
    ext v18.16B, v14.16B, v15.16B, #8
    smlsl v29.2D, v28.2S, v25.2S
    ext v28.16B, v15.16B, v2.16B, #8
    smlal2 v26.2D, v13.4S, v27.4S
    smlal2 v20.2D, v14.4S, v16.4S
    stp q29, q22, [x0, #-160]
    smull2 v22.2D, v15.4S, v11.4S
    smull2 v24.2D, v28.4S, v11.4S
    ext v21.16B, v17.16B, v11.16B, #8
    ldp w4, w5, [x0, #48]
    smlal v26.2D, v14.2S, v16.2S
    ext v29.16B, v16.16B, v17.16B, #8
    smull2 v27.2D, v13.4S, v10.4S
    ldp w10, w11, [x0, #56]
    ldp w14, w15, [x0, #88]
    smull2 v23.2D, v14.4S, v29.4S
    smull x19, w4, w12
    smlal v20.2D, v15.2S, v16.2S
    smlal2 v22.2D, v28.4S, v21.4S
    sub v3.4S, v3.4S, v8.4S
    smull x17, w4, w11
    add v31.2D, v31.2D, v26.2D
    smaddl x19, w5, w11, x19
    smull2 v25.2D, v18.4S, v29.4S
    smlal v27.2D, v14.2S, v29.2S
    smlal2 v24.2D, v2.4S, v21.4S
    smull x20, w4, w13
    smlal2 v23.2D, v18.4S, v16.4S
    smaddl x17, w5, w10, x17
    smlal2 v25.2D, v15.4S, v21.4S
    smlal v27.2D, v18.2S, v16.2S
    smull x21, w4, w14
    sub v21.4S, v16.4S, v21.4S
    add v19.2D, v19.2D, v20.2D
    smull x16, w4, w10
    smlal2 v23.2D, v15.4S, v17.4S
    sub v8.4S, v8.4S, v16.4S
    smull2 v16.2D, v2.4S, v11.4S
    smlal2 v22.2D, v2.4S, v17.4S
    smull x22, w4, w15
    add v30.2D, v30.2D, v27.2D
    smaddl x21, w5, w13, x21
    add v26.2D, v26.2D, v23.2D
    smlal2 v25.2D, v28.4S, v17.4S
    smaddl x20, w5, w12, x20
    sub v28.4S, v14.4S, v28.4S
    add v20.2D, v20.2D, v22.2D
    smaddl x22, w5, w14, x22
    sub v18.4S, v18.4S, v2.4S
    add v23.2D, v23.2D, v24.2D
    ldp w6, w7, [x0, #64]
    smull x23, w5, w15
    ldp x4, x5, [x0, #288]
    sub x17, x5, x17
    sub x16, x4, x16
    add v27.2D, v27.2D, v25.2D
    add v25.2D, v25.2D, v16.2D
    sub v29.4S, v29.4S, v11.4S
    stp x16, x17, [x0, #288]
    smlsl2 v23.2D, v18.4S, v21.4S
    ldp x16, x17, [x0, #384]
    smaddl x22, w6, w13, x22
    smlsl2 v20.2D, v28.4S, v21.4S
    smlsl2 v25.2D, v18.4S, v29.4S
    smaddl x20, w6, w11, x20
    sub v5.4S, v5.4S, v13.4S
    sub v7.4S, v7.4S, v10.4S
    smaddl x20, w7, w10, x20
    ldp x4, x5, [x0, #304]
    smlsl v27.2D, v28.2S, v29.2S
    sub v0.4S, v0.4S, v6.4S
    smaddl x19, w6, w10, x19
    stp q22, q24, [x0, #192]
    smlsl v26.2D, v28.2S, v21.2S
    ext v21.16B, v29.16B, v21.16B, #8
    sub v2.4S, v13.4S, v2.4S
    sub v1.4S, v1.4S, v12.4S
    sub v14.4S, v6.4S, v14.4S
    str q16, [x0, #224]
    ldp w8, w9, [x0, #80]
    sub v15.4S, v12.4S, v15.4S
    smlsl2 v23.2D, v28.4S, v29.4S
    ldp q12, q6, [x0, #-192]
    sub x20, x5, x20
    smaddl x22, w7, w12, x22
    sub v11.4S, v10.4S, v11.4S
    sub v17.4S, v9.4S, v17.4S
    sub v4.4S, v4.4S, v9.4S
    ldp q9, q10, [x0, #-160]
    add v22.2D, v19.2D, v22.2D
    smlsl2 v27.2D, v28.4S, v21.4S
    smlsl2 v20.2D, v18.4S, v21.4S
    stp q23, q25, [x0, #160]
    smaddl x21, w6, w12, x21
    sub x19, x4, x19
    ldp q18, q13, [x0, #-224]
    smull x24, w6, w15
    add v24.2D, v26.2D, v24.2D
    stp x19, x20, [x0, #304]
    add v23.2D, v31.2D, v23.2D
    smaddl x23, w6, w14, x23
    add v16.2D, v27.2D, v16.2D
    ldp x19, x20, [x0, #400]
    smaddl x21, w7, w11, x21
    ldp x4, x5, [x0, #320]
    smaddl x23, w7, w13, x23
    add v25.2D, v30.2D, v25.2D
    add v12.2D, v12.2D, v22.2D
    add v9.2D, v9.2D, v16.2D
    ext v29.16B, v14.16B, v14.16B, #8
    smlsl v20.2D, v28.2S, v21.2S
    smaddl x22, w8, w11, x22
    smaddl x24, w7, w14, x24
    smaddl x21, w8, w10, x21
    add v10.2D, v20.2D, v10.2D
    str q20, [x0, #144]
    add v13.2D, v13.2D, v25.2D
    add v18.2D, v18.2D, v23.2D
    smaddl x22, w9, w10, x22
    smlsl v12.2D, v14.2S, v17.2S
    smlsl2 v23.2D, v14.4S, v11.4S
    smaddl x24, w8, w13, x24
    ext v28.16B, v2.16B, v2.16B, #8
    add v6.2D, v6.2D, v24.2D
    ext v21.16B, v15.16B, v15.16B, #8
    sub x21, x4, x21
    smlsl v18.2D, v14.2S, v8.2S
    smaddl x23, w8, w12, x23
    smlsl v9.2D, v14.2S, v11.2S
    sub x22, x5, x22
    stp x21, x22, [x0, #320]
    ldp x21, x22, [x0, #416]
    smlsl2 v24.2D, v28.4S, v11.4S
    smlsl v23.2D, v15.2S, v11.2S
    smlsl2 v25.2D, v21.4S, v11.4S
    ldp x4, x5, [x0, #336]
    smlsl2 v9.2D, v14.4S, v17.4S
    smlsl2 v12.2D, v14.4S, v8.4S
    smlsl2 v22.2D, v15.4S, v11.4S
    smaddl x24, w9, w12, x24
    add v14.4S, v0.4S, v14.4S
    smaddl x23, w9, w11, x23
    smlsl v24.2D, v28.2S, v11.2S
    smlsl2 v10.2D, v29.4S, v11.4S
    smull x25, w7, w15
    smlsl2 v23.2D, v15.4S, v17.4S
    smlsl v9.2D, v15.2S, v17.2S
    smlsl v12.2D, v15.2S, v8.2S
    smlsl v22.2D, v2.2S, v11.2S
    sub x24, x5, x24
    sub x23, x4, x23
    ldp x4, x5, [x0, #352]
    smlsl v10.2D, v29.2S, v11.2S
    smlsl2 v16.2D, v2.4S, v11.4S
    smlsl2 v9.2D, v15.4S, v8.4S
    smlsl2 v22.2D, v2.4S, v17.4S
    smaddl x25, w8, w14, x25
    smull x26, w8, w15
    smlsl v25.2D, v21.2S, v11.2S
    add v11.4S, v7.4S, v11.4S
    smlsl v23.2D, v2.2S, v17.2S
    smlsl2 v25.2D, v28.4S, v17.4S
    smlsl2 v6.2D, v29.4S, v17.4S
    stp q24, q16, [x0, #112]
    smull x27, w9, w15
    ext v24.16B, v14.16B, v14.16B, #8
    smlsl2 v23.2D, v2.4S, v8.4S
    smaddl x25, w9, w13, x25
    smlsl2 v13.2D, v29.4S, v8.4S
    smlsl2 v20.2D, v24.4S, v11.4S
    smlsl2 v10.2D, v21.4S, v17.4S
    smlsl v27.2D, v14.2S, v11.2S
    add v15.4S, v1.4S, v15.4S
    smlsl v10.2D, v21.2S, v17.2S
    smlsl v25.2D, v28.2S, v17.2S
    sub x25, x4, x25
    smaddl x26, w9, w14, x26
    ldp x4, x28, [x0, #368]
    smlsl v6.2D, v29.2S, v17.2S
    add v17.4S, v4.4S, v17.4S
    ldp w14, w15, [x0, #40]
    smlsl2 v18.2D, v14.4S, v11.4S
    smlsl v20.2D, v24.2S, v11.2S
    smlsl v9.2D, v2.2S, v8.2S
    smlsl2 v10.2D, v28.4S, v8.4S
    smlsl2 v12.2D, v15.4S, v11.4S
    smlsl v10.2D, v28.2S, v8.2S
    ldp w8, w9, [x0, #32]
    ext v16.16B, v15.16B, v15.16B, #8
    stp q25, q22, [x0, #80]
    add v2.4S, v5.4S, v2.4S
    smlsl2 v6.2D, v21.4S, v8.4S
    smlsl v18.2D, v15.2S, v11.2S
    smlsl2 v20.2D, v16.4S, v17.4S
    smlsl v19.2D, v14.2S, v17.2S
    smlsl2 v27.2D, v14.4S, v17.4S
    stp q10, q23, [x0, #48]
    smlsl2 v9.2D, v2.4S, v11.4S
    smlsl v6.2D, v21.2S, v8.2S
    ext v22.16B, v2.16B, v2.16B, #8
    ldp q25, q23, [x0, #-256]
    smsubl x20, w8, w15, x20
    smlsl v13.2D, v29.2S, v8.2S
    ldp q10, q29, [x0, #-192]
    smlsl2 v26.2D, v24.4S, v17.4S
    sub x26, x5, x26
    smsubl x21, w9, w15, x21
    smlsl v27.2D, v15.2S, v17.2S
    smlsl2 v18.2D, v15.4S, v17.4S
    smlsl v20.2D, v16.2S, v17.2S
    smlsl2 v6.2D, v22.4S, v11.4S
    str q9, [x0, #32]
    sub x27, x4, x27
    ldp w4, w5, [x0, #0]
    ldp w6, w7, [x0, #16]
    smsubl x20, w9, w14, x20
    smlsl2 v13.2D, v16.4S, v11.4S
    ldp w10, w11, [x0, #8]
    smlsl v18.2D, v2.2S, v17.2S
    stp x21, x22, [x0, #416]
    smlsl v12.2D, v2.2S, v11.2S
    smsubl x27, w4, w14, x27
    smlsl v26.2D, v24.2S, v17.2S
    smlsl v13.2D, v16.2S, v11.2S
    smsubl x24, w4, w11, x24
    smlsl v6.2D, v22.2S, v11.2S
    add v9.4S, v3.4S, v8.4S
    smsubl x28, w4, w15, x28
    ldp w12, w13, [x0, #24]
    smlsl2 v26.2D, v16.4S, v9.4S
    smsubl x23, w4, w10, x23
    smsubl x19, w7, w15, x19
    smlsl2 v19.2D, v14.4S, v9.4S
    smlsl2 v20.2D, v22.4S, v9.4S
    smsubl x16, w5, w15, x16
    smlsl2 v27.2D, v15.4S, v9.4S
    smlsl2 v13.2D, v22.4S, v17.4S
    smsubl x17, w6, w15, x17
    ldp q8, q21, [x0, #-160]
    smlsl2 v12.2D, v2.4S, v17.4S
    smsubl x16, w6, w14, x16
    smlsl v19.2D, v15.2S, v9.2S
    smlsl2 v18.2D, v2.4S, v9.4S
    smsubl x26, w4, w13, x26
    smsubl x25, w4, w12, x25
    stp q12, q6, [x0, #0]
    smsubl x19, w8, w14, x19
    smlsl v27.2D, v2.2S, v9.2S
    add v21.2D, v23.2D, v21.2D
    smlsl v13.2D, v22.2S, v17.2S
    ext v17.16B, v0.16B, v0.16B, #8
    smlsl v26.2D, v16.2S, v9.2S
    smlsl v20.2D, v22.2S, v9.2S
    smsubl x26, w5, w12, x26
    smsubl x28, w5, w14, x28
    add v8.2D, v25.2D, v8.2D
    smsubl x27, w5, w13, x27
    add v20.2D, v20.2D, v21.2D
    smlsl2 v21.2D, v17.4S, v7.4S
    add v27.2D, v27.2D, v8.2D
    smsubl x17, w7, w14, x17
    ldp q2, q28, [x0, #-288]
    smlsl2 v30.2D, v24.4S, v9.4S
    smsubl x17, w8, w13, x17
    ldp q6, q12, [x0, #-224]
    smlsl2 v27.2D, v5.4S, v7.4S
    smsubl x24, w5, w10, x24
    smsubl x16, w7, w13, x16
    add v10.2D, v2.2D, v10.2D
    smsubl x25, w5, w11, x25
    stp x23, x24, [x0, #336]
    add v29.2D, v28.2D, v29.2D
    smlsl v8.2D, v0.2S, v7.2S
    smsubl x16, w8, w12, x16
    smlsl v30.2D, v24.2S, v9.2S
    stp q18, q13, [x0, #-32]
    ldp q13, q18, [x0, #-320]
    smsubl x25, w6, w10, x25
    smlsl2 v8.2D, v0.4S, v4.4S
    smsubl x19, w9, w13, x19
    smsubl x26, w6, w11, x26
    smsubl x27, w6, w12, x27
    stp q27, q20, [x0, #-64]
    smsubl x27, w7, w11, x27
    smlsl v21.2D, v17.2S, v7.2S
    add v19.2D, v19.2D, v10.2D
    smlsl v31.2D, v14.2S, v9.2S
    add v26.2D, v26.2D, v29.2D
    smsubl x27, w8, w10, x27
    add v12.2D, v18.2D, v12.2D
    smsubl x28, w6, w13, x28
    smsubl x26, w7, w10, x26
    smsubl x16, w9, w11, x16
    smlsl2 v29.2D, v17.4S, v4.4S
    stp x25, x26, [x0, #352]
    smsubl x17, w9, w12, x17
    smlsl2 v19.2D, v1.4S, v7.4S
    add v30.2D, v30.2D, v12.2D
    add v6.2D, v13.2D, v6.2D
    ext v13.16B, v1.16B, v1.16B, #8
    stp x19, x20, [x0, #400]
    smsubl x28, w7, w12, x28
    smsubl x28, w8, w11, x28
    smlsl v10.2D, v0.2S, v4.2S
    smlsl v8.2D, v1.2S, v4.2S
    smlsl2 v21.2D, v13.4S, v4.4S
    stp x16, x17, [x0, #384]
    smsubl x28, w9, w10, x28
    smlsl v29.2D, v17.2S, v4.2S
    add v31.2D, v31.2D, v6.2D
    smlsl v6.2D, v0.2S, v3.2S
    smlsl2 v8.2D, v1.4S, v3.4S
    smlsl2 v10.2D, v0.4S, v3.4S
    smlsl2 v12.2D, v17.4S, v3.4S
    stp x27, x28, [x0, #368]
    smlsl2 v29.2D, v13.4S, v3.4S
    smlsl v19.2D, v5.2S, v7.2S
    smlsl v8.2D, v5.2S, v3.2S
    smlsl v21.2D, v13.2S, v4.2S
    ext v18.16B, v5.16B, v5.16B, #8
    smlsl v12.2D, v17.2S, v3.2S
    smlsl v29.2D, v13.2S, v3.2S
    smlsl2 v31.2D, v0.4S, v7.4S
    smlsl v10.2D, v1.2S, v3.2S
    smlsl2 v30.2D, v13.4S, v7.4S
    smlsl2 v21.2D, v18.4S, v3.4S
    stp q6, q12, [x0, #-224]
    smlsl2 v19.2D, v5.4S, v4.4S
    smlsl2 v26.2D, v18.4S, v7.4S
    smlsl v31.2D, v1.2S, v7.2S
    stp q10, q29, [x0, #-192]
    smlsl v30.2D, v13.2S, v7.2S
    smlsl v21.2D, v18.2S, v3.2S
    smlsl v26.2D, v18.2S, v7.2S
    smlsl2 v30.2D, v18.4S, v4.4S
    smlsl2 v31.2D, v1.4S, v4.4S
    stp q8, q21, [x0, #-160]
    smlsl v30.2D, v18.2S, v4.2S
    stp q19, q26, [x0, #-96]
    smlsl v31.2D, v5.2S, v4.2S
    smlsl2 v31.2D, v5.4S, v3.4S
    stp q31, q30, [x0, #-128]
    sub x3, x3, #288
    add x1, x3, #1152
    add x2, x3, #1728
    add x0, x0, #848
    // Three complete polynomials for row 3.
    ldp q0, q1, [x3, #0]
    ldp q2, q3, [x3, #32]
    ldp q4, q5, [x3, #64]
    ushr v25.2D, v2.2D, #32
    smull2 v11.2D, v2.4S, v0.S[0]
    trn2 v22.2D, v0.2D, v1.2D
    trn2 v23.2D, v2.2D, v2.2D
    smull2 v13.2D, v25.4S, v1.S[1]
    ext v24.16B, v22.16B, v23.16B, #4
    smull2 v14.2D, v25.4S, v2.S[1]
    smull2 v12.2D, v25.4S, v0.S[1]
    ushr v25.2D, v5.2D, #32
    smlal2 v13.2D, v2.4S, v2.S[0]
    trn2 v22.2D, v3.2D, v4.2D
    smlal2 v12.2D, v2.4S, v1.S[0]
    smlal2 v14.2D, v5.4S, v3.S[0]
    trn2 v23.2D, v5.2D, v5.2D
    smull2 v15.2D, v25.4S, v3.S[1]
    smull2 v10.2D, v1.4S, v0.S[0]
    smlal2 v11.2D, v24.4S, v0.S[1]
    smlal2 v13.2D, v24.4S, v2.S[1]
    smlal2 v12.2D, v24.4S, v1.S[1]
    smlal2 v15.2D, v5.4S, v4.S[0]
    smlal v10.2D, v24.2S, v0.S[1]
    smlal2 v11.2D, v1.4S, v1.S[0]
    smlal2 v12.2D, v1.4S, v2.S[0]
    shl v21.2D, v0.2D, #32
    ldp q6, q7, [x3, #96]
    ldr q8, [x3, #128]
    smlal2 v13.2D, v4.4S, v3.S[0]
    smull2 v16.2D, v25.4S, v4.S[1]
    smlal v12.2D, v24.2S, v2.S[1]
    smlal v11.2D, v24.2S, v1.S[1]
    ext v24.16B, v22.16B, v23.16B, #4
    trn2 v23.2D, v8.2D, v8.2D
    smlal2 v10.2D, v0.4S, v1.S[0]
    smlal2 v16.2D, v5.4S, v5.S[0]
    smull2 v9.2D, v0.4S, v0.S[0]
    trn2 v22.2D, v6.2D, v7.2D
    smlal2 v14.2D, v24.4S, v3.S[1]
    smlal2 v15.2D, v24.4S, v4.S[1]
    smlal v13.2D, v24.2S, v3.S[1]
    smlal2 v11.2D, v0.4S, v2.S[0]
    smlal2 v16.2D, v24.4S, v5.S[1]
    smull2 v17.2D, v25.4S, v5.S[1]
    smlal2 v14.2D, v4.4S, v4.S[0]
    smlal2 v15.2D, v4.4S, v5.S[0]
    smlal2 v9.2D, v21.4S, v0.S[1]
    smlal2 v17.2D, v8.4S, v6.S[0]
    smlal2 v10.2D, v21.4S, v1.S[1]
    sub v26.4S, v0.4S, v3.4S
    smlal v14.2D, v24.2S, v4.S[1]
    smlal v15.2D, v24.2S, v5.S[1]
    ext v24.16B, v22.16B, v23.16B, #4
    smlal2 v11.2D, v21.4S, v2.S[1]
    sub v28.4S, v2.4S, v5.4S
    smlal2 v17.2D, v24.4S, v6.S[1]
    shl v21.2D, v3.2D, #32
    smlal2 v13.2D, v3.4S, v4.S[0]
    smlal2 v14.2D, v3.4S, v5.S[0]
    smlal2 v12.2D, v3.4S, v3.S[0]
    smlal2 v16.2D, v7.4S, v6.S[0]
    str q28, [x0, #80]
    ushr v25.2D, v8.2D, #32
    smlal2 v17.2D, v7.4S, v7.S[0]
    sub v27.4S, v1.4S, v4.4S
    smlal2 v14.2D, v21.4S, v5.S[1]
    smlal2 v13.2D, v21.4S, v4.S[1]
    smull2 v18.2D, v25.4S, v6.S[1]
    smlal2 v12.2D, v21.4S, v3.S[1]
    smlal v16.2D, v24.2S, v6.S[1]
    stp q26, q27, [x0, #48]
    smlal v17.2D, v24.2S, v7.S[1]
    sub v26.4S, v0.4S, v6.4S
    smull2 v19.2D, v25.4S, v7.S[1]
    sub v27.4S, v1.4S, v7.4S
    smlal2 v15.2D, v6.4S, v6.S[0]
    shl v21.2D, v6.2D, #32
    smlal2 v16.2D, v6.4S, v7.S[0]
    smlal2 v18.2D, v8.4S, v7.S[0]
    sub v28.4S, v2.4S, v8.4S
    smlal2 v17.2D, v6.4S, v8.S[0]
    smlal2 v19.2D, v8.4S, v8.S[0]
    smlal2 v15.2D, v21.4S, v6.S[1]
    smlal2 v16.2D, v21.4S, v7.S[1]
    smlal2 v17.2D, v21.4S, v8.S[1]
    str q28, [x0, #32]
    sub v28.4S, v5.4S, v8.4S
    add v29.2D, v12.2D, v15.2D
    smlal2 v18.2D, v24.4S, v7.S[1]
    stp q26, q27, [x0, #0]
    sub v26.4S, v3.4S, v6.4S
    smull2 v20.2D, v25.4S, v8.S[1]
    smlal2 v19.2D, v24.4S, v8.S[1]
    sub v27.4S, v4.4S, v7.4S
    add v31.2D, v14.2D, v17.2D
    add v30.2D, v13.2D, v16.2D
    smlal2 v18.2D, v7.4S, v8.S[0]
    ushr v25.2D, v28.2D, #32
    stp q19, q20, [x0, #496]
    add v16.2D, v16.2D, v19.2D
    add v17.2D, v17.2D, v20.2D
    trn2 v23.2D, v28.2D, v28.2D
    add v20.2D, v20.2D, v31.2D
    trn2 v22.2D, v26.2D, v27.2D
    add v19.2D, v19.2D, v30.2D
    smlal v18.2D, v24.2S, v8.S[1]
    smlsl2 v19.2D, v27.4S, v26.S[0]
    ext v24.16B, v22.16B, v23.16B, #4
    smlsl2 v20.2D, v28.4S, v26.S[0]
    add v15.2D, v15.2D, v18.2D
    str q18, [x0, #480]
    add v12.2D, v12.2D, v9.2D
    smlsl2 v16.2D, v25.4S, v27.S[1]
    smlsl2 v15.2D, v25.4S, v26.S[1]
    str q11, [x0, #272]
    add v18.2D, v18.2D, v29.2D
    smlsl2 v20.2D, v24.4S, v26.S[1]
    smlsl v19.2D, v24.2S, v26.S[1]
    smlsl2 v15.2D, v28.4S, v27.S[0]
    add v14.2D, v14.2D, v11.2D
    stp q9, q10, [x0, #240]
    smlsl2 v20.2D, v27.4S, v27.S[0]
    smlsl2 v15.2D, v24.4S, v27.S[1]
    add v9.2D, v9.2D, v29.2D
    smlsl2 v18.2D, v26.4S, v26.S[0]
    add v13.2D, v13.2D, v10.2D
    smlsl2 v16.2D, v28.4S, v28.S[0]
    shl v21.2D, v26.2D, #32
    add v11.2D, v11.2D, v31.2D
    smlsl v20.2D, v24.2S, v27.S[1]
    smlsl2 v15.2D, v27.4S, v28.S[0]
    smlsl2 v18.2D, v21.4S, v26.S[1]
    smlsl2 v19.2D, v26.4S, v27.S[0]
    stp q12, q13, [x0, #288]
    ldp q3, q4, [x2, #0]
    add v10.2D, v10.2D, v30.2D
    smlsl2 v17.2D, v25.4S, v28.S[1]
    smlsl2 v16.2D, v24.4S, v28.S[1]
    smlsl2 v20.2D, v26.4S, v28.S[0]
    stp q14, q9, [x0, #320]
    smlsl2 v19.2D, v21.4S, v27.S[1]
    smlsl v15.2D, v24.2S, v28.S[1]
    stp q16, q17, [x0, #448]
    ldp q5, q6, [x1, #32]
    smlsl2 v20.2D, v21.4S, v28.S[1]
    ldp q0, q1, [x1, #0]
    ldp q7, q8, [x2, #32]
    stp q18, q19, [x0, #384]
    ext v18.16B, v0.16B, v0.16B, #8
    stp q20, q15, [x0, #416]
    smull v22.2D, v0.2S, v3.2S
    smull v20.2D, v1.2S, v4.2S
    ext v21.16B, v1.16B, v1.16B, #8
    smull2 v19.2D, v18.4S, v3.4S
    stp q10, q11, [x0, #352]
    smlal v19.2D, v18.2S, v3.2S
    smull v18.2D, v18.2S, v4.2S
    ext v28.16B, v4.16B, v4.16B, #8
    ext v27.16B, v4.16B, v7.16B, #8
    ext v23.16B, v1.16B, v5.16B, #8
    smlal v20.2D, v21.2S, v7.2S
    smlal2 v18.2D, v21.4S, v3.4S
    sub v21.4S, v21.4S, v5.4S
    sub v29.4S, v3.4S, v27.4S
    sub v28.4S, v28.4S, v7.4S
    smlal2 v20.2D, v23.4S, v4.4S
    smlal2 v18.2D, v1.4S, v4.4S
    sub v26.4S, v0.4S, v23.4S
    add v30.2D, v19.2D, v20.2D
    smull2 v24.2D, v1.4S, v7.4S
    smull v25.2D, v0.2S, v4.2S
    add v31.2D, v22.2D, v18.2D
    smlsl2 v18.2D, v26.4S, v28.4S
    smlsl2 v20.2D, v21.4S, v28.4S
    smlal v24.2D, v5.2S, v7.2S
    smlal2 v25.2D, v0.4S, v3.4S
    smlsl v31.2D, v26.2S, v29.2S
    smlsl2 v18.2D, v21.4S, v29.4S
    ext v21.16B, v21.16B, v26.16B, #8
    ldp q9, q10, [x2, #64]
    ldr q11, [x2, #128]
    ext v29.16B, v29.16B, v29.16B, #8
    smull2 v28.2D, v21.4S, v28.4S
    smlal2 v24.2D, v5.4S, v4.4S
    ldp q14, q15, [x1, #96]
    smlal v25.2D, v1.2S, v3.2S
    ldp q12, q13, [x1, #64]
    smlsl v30.2D, v26.2S, v29.2S
    sub v28.2D, v24.2D, v28.2D
    ldp q16, q17, [x2, #96]
    stp q25, q31, [x0, #-288]
    stp q22, q19, [x0, #-320]
    ldr q2, [x1, #128]
    add v28.2D, v25.2D, v28.2D
    smlsl2 v30.2D, v26.4S, v29.4S
    ext v29.16B, v29.16B, v29.16B, #8
    smull2 v23.2D, v23.4S, v7.4S
    ext v31.16B, v6.16B, v6.16B, #8
    smlsl v28.2D, v21.2S, v29.2S
    smlal2 v23.2D, v5.4S, v27.4S
    smlsl2 v28.2D, v26.4S, v29.4S
    smull2 v29.2D, v5.4S, v7.4S
    smlal v23.2D, v6.2S, v8.2S
    stp q30, q28, [x0, #-256]
    ext v28.16B, v6.16B, v12.16B, #8
    smlal2 v29.2D, v31.4S, v8.4S
    smull v22.2D, v6.2S, v9.2S
    smull2 v19.2D, v12.4S, v10.4S
    ext v26.16B, v12.16B, v13.16B, #8
    add v18.2D, v18.2D, v23.2D
    ext v27.16B, v9.16B, v10.16B, #8
    smull v30.2D, v12.2S, v9.2S
    smlal v29.2D, v31.2S, v8.2S
    smull v31.2D, v31.2S, v9.2S
    smlal2 v22.2D, v6.4S, v8.4S
    sub v21.4S, v6.4S, v26.4S
    smlal2 v31.2D, v28.4S, v8.4S
    smlal v22.2D, v12.2S, v8.2S
    smlal v19.2D, v13.2S, v10.2S
    smlal v30.2D, v26.2S, v10.2S
    add v20.2D, v20.2D, v29.2D
    sub v25.4S, v8.4S, v27.4S
    sub v28.4S, v28.4S, v13.4S
    smlal2 v31.2D, v12.4S, v9.4S
    add v24.2D, v24.2D, v22.2D
    stp q18, q20, [x0, #-224]
    smlal2 v19.2D, v13.4S, v9.4S
    smlal2 v30.2D, v26.4S, v9.4S
    add v23.2D, v23.2D, v31.2D
    ext v18.16B, v9.16B, v9.16B, #8
    smull2 v26.2D, v26.4S, v10.4S
    add v22.2D, v22.2D, v19.2D
    sub v18.4S, v18.4S, v10.4S
    smlsl2 v31.2D, v28.4S, v25.4S
    smlsl v23.2D, v21.2S, v25.2S
    smlsl2 v22.2D, v21.4S, v25.4S
    add v29.2D, v29.2D, v30.2D
    stp q24, q23, [x0, #-192]
    ext v23.16B, v28.16B, v21.16B, #8
    smlsl v22.2D, v23.2S, v25.2S
    ldp w12, w13, [x0, #72]
    smlsl2 v29.2D, v23.4S, v25.4S
    smlsl2 v30.2D, v28.4S, v18.4S
    smlsl2 v31.2D, v21.4S, v18.4S
    smull v20.2D, v14.2S, v17.2S
    smlsl2 v22.2D, v23.4S, v18.4S
    ext v18.16B, v14.16B, v15.16B, #8
    smlsl v29.2D, v28.2S, v25.2S
    ext v28.16B, v15.16B, v2.16B, #8
    smlal2 v26.2D, v13.4S, v27.4S
    smlal2 v20.2D, v14.4S, v16.4S
    stp q29, q22, [x0, #-160]
    smull2 v22.2D, v15.4S, v11.4S
    smull2 v24.2D, v28.4S, v11.4S
    ext v21.16B, v17.16B, v11.16B, #8
    ldp w4, w5, [x0, #48]
    smlal v26.2D, v14.2S, v16.2S
    ext v29.16B, v16.16B, v17.16B, #8
    smull2 v27.2D, v13.4S, v10.4S
    ldp w10, w11, [x0, #56]
    ldp w14, w15, [x0, #88]
    smull2 v23.2D, v14.4S, v29.4S
    smull x19, w4, w12
    smlal v20.2D, v15.2S, v16.2S
    smlal2 v22.2D, v28.4S, v21.4S
    sub v3.4S, v3.4S, v8.4S
    smull x17, w4, w11
    add v31.2D, v31.2D, v26.2D
    smaddl x19, w5, w11, x19
    smull2 v25.2D, v18.4S, v29.4S
    smlal v27.2D, v14.2S, v29.2S
    smlal2 v24.2D, v2.4S, v21.4S
    smull x20, w4, w13
    smlal2 v23.2D, v18.4S, v16.4S
    smaddl x17, w5, w10, x17
    smlal2 v25.2D, v15.4S, v21.4S
    smlal v27.2D, v18.2S, v16.2S
    smull x21, w4, w14
    sub v21.4S, v16.4S, v21.4S
    add v19.2D, v19.2D, v20.2D
    smull x16, w4, w10
    smlal2 v23.2D, v15.4S, v17.4S
    sub v8.4S, v8.4S, v16.4S
    smull2 v16.2D, v2.4S, v11.4S
    smlal2 v22.2D, v2.4S, v17.4S
    smull x22, w4, w15
    add v30.2D, v30.2D, v27.2D
    smaddl x21, w5, w13, x21
    add v26.2D, v26.2D, v23.2D
    smlal2 v25.2D, v28.4S, v17.4S
    smaddl x20, w5, w12, x20
    sub v28.4S, v14.4S, v28.4S
    add v20.2D, v20.2D, v22.2D
    smaddl x22, w5, w14, x22
    sub v18.4S, v18.4S, v2.4S
    add v23.2D, v23.2D, v24.2D
    ldp w6, w7, [x0, #64]
    smull x23, w5, w15
    ldp x4, x5, [x0, #288]
    sub x17, x5, x17
    sub x16, x4, x16
    add v27.2D, v27.2D, v25.2D
    add v25.2D, v25.2D, v16.2D
    sub v29.4S, v29.4S, v11.4S
    stp x16, x17, [x0, #288]
    smlsl2 v23.2D, v18.4S, v21.4S
    ldp x16, x17, [x0, #384]
    smaddl x22, w6, w13, x22
    smlsl2 v20.2D, v28.4S, v21.4S
    smlsl2 v25.2D, v18.4S, v29.4S
    smaddl x20, w6, w11, x20
    sub v5.4S, v5.4S, v13.4S
    sub v7.4S, v7.4S, v10.4S
    smaddl x20, w7, w10, x20
    ldp x4, x5, [x0, #304]
    smlsl v27.2D, v28.2S, v29.2S
    sub v0.4S, v0.4S, v6.4S
    smaddl x19, w6, w10, x19
    stp q22, q24, [x0, #192]
    smlsl v26.2D, v28.2S, v21.2S
    ext v21.16B, v29.16B, v21.16B, #8
    sub v2.4S, v13.4S, v2.4S
    sub v1.4S, v1.4S, v12.4S
    sub v14.4S, v6.4S, v14.4S
    str q16, [x0, #224]
    ldp w8, w9, [x0, #80]
    sub v15.4S, v12.4S, v15.4S
    smlsl2 v23.2D, v28.4S, v29.4S
    ldp q12, q6, [x0, #-192]
    sub x20, x5, x20
    smaddl x22, w7, w12, x22
    sub v11.4S, v10.4S, v11.4S
    sub v17.4S, v9.4S, v17.4S
    sub v4.4S, v4.4S, v9.4S
    ldp q9, q10, [x0, #-160]
    add v22.2D, v19.2D, v22.2D
    smlsl2 v27.2D, v28.4S, v21.4S
    smlsl2 v20.2D, v18.4S, v21.4S
    stp q23, q25, [x0, #160]
    smaddl x21, w6, w12, x21
    sub x19, x4, x19
    ldp q18, q13, [x0, #-224]
    smull x24, w6, w15
    add v24.2D, v26.2D, v24.2D
    stp x19, x20, [x0, #304]
    add v23.2D, v31.2D, v23.2D
    smaddl x23, w6, w14, x23
    add v16.2D, v27.2D, v16.2D
    ldp x19, x20, [x0, #400]
    smaddl x21, w7, w11, x21
    ldp x4, x5, [x0, #320]
    smaddl x23, w7, w13, x23
    add v25.2D, v30.2D, v25.2D
    add v12.2D, v12.2D, v22.2D
    add v9.2D, v9.2D, v16.2D
    ext v29.16B, v14.16B, v14.16B, #8
    smlsl v20.2D, v28.2S, v21.2S
    smaddl x22, w8, w11, x22
    smaddl x24, w7, w14, x24
    smaddl x21, w8, w10, x21
    add v10.2D, v20.2D, v10.2D
    str q20, [x0, #144]
    add v13.2D, v13.2D, v25.2D
    add v18.2D, v18.2D, v23.2D
    smaddl x22, w9, w10, x22
    smlsl v12.2D, v14.2S, v17.2S
    smlsl2 v23.2D, v14.4S, v11.4S
    smaddl x24, w8, w13, x24
    ext v28.16B, v2.16B, v2.16B, #8
    add v6.2D, v6.2D, v24.2D
    ext v21.16B, v15.16B, v15.16B, #8
    sub x21, x4, x21
    smlsl v18.2D, v14.2S, v8.2S
    smaddl x23, w8, w12, x23
    smlsl v9.2D, v14.2S, v11.2S
    sub x22, x5, x22
    stp x21, x22, [x0, #320]
    ldp x21, x22, [x0, #416]
    smlsl2 v24.2D, v28.4S, v11.4S
    smlsl v23.2D, v15.2S, v11.2S
    smlsl2 v25.2D, v21.4S, v11.4S
    ldp x4, x5, [x0, #336]
    smlsl2 v9.2D, v14.4S, v17.4S
    smlsl2 v12.2D, v14.4S, v8.4S
    smlsl2 v22.2D, v15.4S, v11.4S
    smaddl x24, w9, w12, x24
    add v14.4S, v0.4S, v14.4S
    smaddl x23, w9, w11, x23
    smlsl v24.2D, v28.2S, v11.2S
    smlsl2 v10.2D, v29.4S, v11.4S
    smull x25, w7, w15
    smlsl2 v23.2D, v15.4S, v17.4S
    smlsl v9.2D, v15.2S, v17.2S
    smlsl v12.2D, v15.2S, v8.2S
    smlsl v22.2D, v2.2S, v11.2S
    sub x24, x5, x24
    sub x23, x4, x23
    ldp x4, x5, [x0, #352]
    smlsl v10.2D, v29.2S, v11.2S
    smlsl2 v16.2D, v2.4S, v11.4S
    smlsl2 v9.2D, v15.4S, v8.4S
    smlsl2 v22.2D, v2.4S, v17.4S
    smaddl x25, w8, w14, x25
    smull x26, w8, w15
    smlsl v25.2D, v21.2S, v11.2S
    add v11.4S, v7.4S, v11.4S
    smlsl v23.2D, v2.2S, v17.2S
    smlsl2 v25.2D, v28.4S, v17.4S
    smlsl2 v6.2D, v29.4S, v17.4S
    stp q24, q16, [x0, #112]
    smull x27, w9, w15
    ext v24.16B, v14.16B, v14.16B, #8
    smlsl2 v23.2D, v2.4S, v8.4S
    smaddl x25, w9, w13, x25
    smlsl2 v13.2D, v29.4S, v8.4S
    smlsl2 v20.2D, v24.4S, v11.4S
    smlsl2 v10.2D, v21.4S, v17.4S
    smlsl v27.2D, v14.2S, v11.2S
    add v15.4S, v1.4S, v15.4S
    smlsl v10.2D, v21.2S, v17.2S
    smlsl v25.2D, v28.2S, v17.2S
    sub x25, x4, x25
    smaddl x26, w9, w14, x26
    ldp x4, x28, [x0, #368]
    smlsl v6.2D, v29.2S, v17.2S
    add v17.4S, v4.4S, v17.4S
    ldp w14, w15, [x0, #40]
    smlsl2 v18.2D, v14.4S, v11.4S
    smlsl v20.2D, v24.2S, v11.2S
    smlsl v9.2D, v2.2S, v8.2S
    smlsl2 v10.2D, v28.4S, v8.4S
    smlsl2 v12.2D, v15.4S, v11.4S
    smlsl v10.2D, v28.2S, v8.2S
    ldp w8, w9, [x0, #32]
    ext v16.16B, v15.16B, v15.16B, #8
    stp q25, q22, [x0, #80]
    add v2.4S, v5.4S, v2.4S
    smlsl2 v6.2D, v21.4S, v8.4S
    smlsl v18.2D, v15.2S, v11.2S
    smlsl2 v20.2D, v16.4S, v17.4S
    smlsl v19.2D, v14.2S, v17.2S
    smlsl2 v27.2D, v14.4S, v17.4S
    stp q10, q23, [x0, #48]
    smlsl2 v9.2D, v2.4S, v11.4S
    smlsl v6.2D, v21.2S, v8.2S
    ext v22.16B, v2.16B, v2.16B, #8
    ldp q25, q23, [x0, #-256]
    smsubl x20, w8, w15, x20
    smlsl v13.2D, v29.2S, v8.2S
    ldp q10, q29, [x0, #-192]
    smlsl2 v26.2D, v24.4S, v17.4S
    sub x26, x5, x26
    smsubl x21, w9, w15, x21
    smlsl v27.2D, v15.2S, v17.2S
    smlsl2 v18.2D, v15.4S, v17.4S
    smlsl v20.2D, v16.2S, v17.2S
    smlsl2 v6.2D, v22.4S, v11.4S
    str q9, [x0, #32]
    sub x27, x4, x27
    ldp w4, w5, [x0, #0]
    ldp w6, w7, [x0, #16]
    smsubl x20, w9, w14, x20
    smlsl2 v13.2D, v16.4S, v11.4S
    ldp w10, w11, [x0, #8]
    smlsl v18.2D, v2.2S, v17.2S
    stp x21, x22, [x0, #416]
    smlsl v12.2D, v2.2S, v11.2S
    smsubl x27, w4, w14, x27
    smlsl v26.2D, v24.2S, v17.2S
    smlsl v13.2D, v16.2S, v11.2S
    smsubl x24, w4, w11, x24
    smlsl v6.2D, v22.2S, v11.2S
    add v9.4S, v3.4S, v8.4S
    smsubl x28, w4, w15, x28
    ldp w12, w13, [x0, #24]
    smlsl2 v26.2D, v16.4S, v9.4S
    smsubl x23, w4, w10, x23
    smsubl x19, w7, w15, x19
    smlsl2 v19.2D, v14.4S, v9.4S
    smlsl2 v20.2D, v22.4S, v9.4S
    smsubl x16, w5, w15, x16
    smlsl2 v27.2D, v15.4S, v9.4S
    smlsl2 v13.2D, v22.4S, v17.4S
    smsubl x17, w6, w15, x17
    ldp q8, q21, [x0, #-160]
    smlsl2 v12.2D, v2.4S, v17.4S
    smsubl x16, w6, w14, x16
    smlsl v19.2D, v15.2S, v9.2S
    smlsl2 v18.2D, v2.4S, v9.4S
    smsubl x26, w4, w13, x26
    smsubl x25, w4, w12, x25
    stp q12, q6, [x0, #0]
    smsubl x19, w8, w14, x19
    smlsl v27.2D, v2.2S, v9.2S
    add v21.2D, v23.2D, v21.2D
    smlsl v13.2D, v22.2S, v17.2S
    ext v17.16B, v0.16B, v0.16B, #8
    smlsl v26.2D, v16.2S, v9.2S
    smlsl v20.2D, v22.2S, v9.2S
    smsubl x26, w5, w12, x26
    smsubl x28, w5, w14, x28
    add v8.2D, v25.2D, v8.2D
    smsubl x27, w5, w13, x27
    add v20.2D, v20.2D, v21.2D
    smlsl2 v21.2D, v17.4S, v7.4S
    add v27.2D, v27.2D, v8.2D
    smsubl x17, w7, w14, x17
    ldp q2, q28, [x0, #-288]
    smlsl2 v30.2D, v24.4S, v9.4S
    smsubl x17, w8, w13, x17
    ldp q6, q12, [x0, #-224]
    smlsl2 v27.2D, v5.4S, v7.4S
    smsubl x24, w5, w10, x24
    smsubl x16, w7, w13, x16
    add v10.2D, v2.2D, v10.2D
    smsubl x25, w5, w11, x25
    stp x23, x24, [x0, #336]
    add v29.2D, v28.2D, v29.2D
    smlsl v8.2D, v0.2S, v7.2S
    smsubl x16, w8, w12, x16
    smlsl v30.2D, v24.2S, v9.2S
    stp q18, q13, [x0, #-32]
    ldp q13, q18, [x0, #-320]
    smsubl x25, w6, w10, x25
    smlsl2 v8.2D, v0.4S, v4.4S
    smsubl x19, w9, w13, x19
    smsubl x26, w6, w11, x26
    smsubl x27, w6, w12, x27
    stp q27, q20, [x0, #-64]
    smsubl x27, w7, w11, x27
    smlsl v21.2D, v17.2S, v7.2S
    add v19.2D, v19.2D, v10.2D
    smlsl v31.2D, v14.2S, v9.2S
    add v26.2D, v26.2D, v29.2D
    smsubl x27, w8, w10, x27
    add v12.2D, v18.2D, v12.2D
    smsubl x28, w6, w13, x28
    smsubl x26, w7, w10, x26
    smsubl x16, w9, w11, x16
    smlsl2 v29.2D, v17.4S, v4.4S
    stp x25, x26, [x0, #352]
    smsubl x17, w9, w12, x17
    smlsl2 v19.2D, v1.4S, v7.4S
    add v30.2D, v30.2D, v12.2D
    add v6.2D, v13.2D, v6.2D
    ext v13.16B, v1.16B, v1.16B, #8
    stp x19, x20, [x0, #400]
    smsubl x28, w7, w12, x28
    smsubl x28, w8, w11, x28
    smlsl v10.2D, v0.2S, v4.2S
    smlsl v8.2D, v1.2S, v4.2S
    smlsl2 v21.2D, v13.4S, v4.4S
    stp x16, x17, [x0, #384]
    smsubl x28, w9, w10, x28
    smlsl v29.2D, v17.2S, v4.2S
    add v31.2D, v31.2D, v6.2D
    smlsl v6.2D, v0.2S, v3.2S
    smlsl2 v8.2D, v1.4S, v3.4S
    smlsl2 v10.2D, v0.4S, v3.4S
    smlsl2 v12.2D, v17.4S, v3.4S
    stp x27, x28, [x0, #368]
    smlsl2 v29.2D, v13.4S, v3.4S
    smlsl v19.2D, v5.2S, v7.2S
    smlsl v8.2D, v5.2S, v3.2S
    smlsl v21.2D, v13.2S, v4.2S
    ext v18.16B, v5.16B, v5.16B, #8
    smlsl v12.2D, v17.2S, v3.2S
    smlsl v29.2D, v13.2S, v3.2S
    smlsl2 v31.2D, v0.4S, v7.4S
    smlsl v10.2D, v1.2S, v3.2S
    smlsl2 v30.2D, v13.4S, v7.4S
    smlsl2 v21.2D, v18.4S, v3.4S
    stp q6, q12, [x0, #-224]
    smlsl2 v19.2D, v5.4S, v4.4S
    smlsl2 v26.2D, v18.4S, v7.4S
    smlsl v31.2D, v1.2S, v7.2S
    stp q10, q29, [x0, #-192]
    smlsl v30.2D, v13.2S, v7.2S
    smlsl v21.2D, v18.2S, v3.2S
    smlsl v26.2D, v18.2S, v7.2S
    smlsl2 v30.2D, v18.4S, v4.4S
    smlsl2 v31.2D, v1.4S, v4.4S
    stp q8, q21, [x0, #-160]
    smlsl v30.2D, v18.2S, v4.2S
    stp q19, q26, [x0, #-96]
    smlsl v31.2D, v5.2S, v4.2S
    smlsl2 v31.2D, v5.4S, v3.4S
    stp q31, q30, [x0, #-128]
    add x3, x3, #144
    add x1, x3, #1152
    add x2, x3, #1728
    add x0, x0, #848
    // Three complete polynomials for row 4.
    ldp q0, q1, [x3, #0]
    ldp q2, q3, [x3, #32]
    ldp q4, q5, [x3, #64]
    ushr v25.2D, v2.2D, #32
    smull2 v11.2D, v2.4S, v0.S[0]
    trn2 v22.2D, v0.2D, v1.2D
    trn2 v23.2D, v2.2D, v2.2D
    smull2 v13.2D, v25.4S, v1.S[1]
    ext v24.16B, v22.16B, v23.16B, #4
    smull2 v14.2D, v25.4S, v2.S[1]
    smull2 v12.2D, v25.4S, v0.S[1]
    ushr v25.2D, v5.2D, #32
    smlal2 v13.2D, v2.4S, v2.S[0]
    trn2 v22.2D, v3.2D, v4.2D
    smlal2 v12.2D, v2.4S, v1.S[0]
    smlal2 v14.2D, v5.4S, v3.S[0]
    trn2 v23.2D, v5.2D, v5.2D
    smull2 v15.2D, v25.4S, v3.S[1]
    smull2 v10.2D, v1.4S, v0.S[0]
    smlal2 v11.2D, v24.4S, v0.S[1]
    smlal2 v13.2D, v24.4S, v2.S[1]
    smlal2 v12.2D, v24.4S, v1.S[1]
    smlal2 v15.2D, v5.4S, v4.S[0]
    smlal v10.2D, v24.2S, v0.S[1]
    smlal2 v11.2D, v1.4S, v1.S[0]
    smlal2 v12.2D, v1.4S, v2.S[0]
    shl v21.2D, v0.2D, #32
    ldp q6, q7, [x3, #96]
    ldr q8, [x3, #128]
    smlal2 v13.2D, v4.4S, v3.S[0]
    smull2 v16.2D, v25.4S, v4.S[1]
    smlal v12.2D, v24.2S, v2.S[1]
    smlal v11.2D, v24.2S, v1.S[1]
    ext v24.16B, v22.16B, v23.16B, #4
    trn2 v23.2D, v8.2D, v8.2D
    smlal2 v10.2D, v0.4S, v1.S[0]
    smlal2 v16.2D, v5.4S, v5.S[0]
    smull2 v9.2D, v0.4S, v0.S[0]
    trn2 v22.2D, v6.2D, v7.2D
    smlal2 v14.2D, v24.4S, v3.S[1]
    smlal2 v15.2D, v24.4S, v4.S[1]
    smlal v13.2D, v24.2S, v3.S[1]
    smlal2 v11.2D, v0.4S, v2.S[0]
    smlal2 v16.2D, v24.4S, v5.S[1]
    smull2 v17.2D, v25.4S, v5.S[1]
    smlal2 v14.2D, v4.4S, v4.S[0]
    smlal2 v15.2D, v4.4S, v5.S[0]
    smlal2 v9.2D, v21.4S, v0.S[1]
    smlal2 v17.2D, v8.4S, v6.S[0]
    smlal2 v10.2D, v21.4S, v1.S[1]
    sub v26.4S, v0.4S, v3.4S
    smlal v14.2D, v24.2S, v4.S[1]
    smlal v15.2D, v24.2S, v5.S[1]
    ext v24.16B, v22.16B, v23.16B, #4
    smlal2 v11.2D, v21.4S, v2.S[1]
    sub v28.4S, v2.4S, v5.4S
    smlal2 v17.2D, v24.4S, v6.S[1]
    shl v21.2D, v3.2D, #32
    smlal2 v13.2D, v3.4S, v4.S[0]
    smlal2 v14.2D, v3.4S, v5.S[0]
    smlal2 v12.2D, v3.4S, v3.S[0]
    smlal2 v16.2D, v7.4S, v6.S[0]
    str q28, [x0, #80]
    ushr v25.2D, v8.2D, #32
    smlal2 v17.2D, v7.4S, v7.S[0]
    sub v27.4S, v1.4S, v4.4S
    smlal2 v14.2D, v21.4S, v5.S[1]
    smlal2 v13.2D, v21.4S, v4.S[1]
    smull2 v18.2D, v25.4S, v6.S[1]
    smlal2 v12.2D, v21.4S, v3.S[1]
    smlal v16.2D, v24.2S, v6.S[1]
    stp q26, q27, [x0, #48]
    smlal v17.2D, v24.2S, v7.S[1]
    sub v26.4S, v0.4S, v6.4S
    smull2 v19.2D, v25.4S, v7.S[1]
    sub v27.4S, v1.4S, v7.4S
    smlal2 v15.2D, v6.4S, v6.S[0]
    shl v21.2D, v6.2D, #32
    smlal2 v16.2D, v6.4S, v7.S[0]
    smlal2 v18.2D, v8.4S, v7.S[0]
    sub v28.4S, v2.4S, v8.4S
    smlal2 v17.2D, v6.4S, v8.S[0]
    smlal2 v19.2D, v8.4S, v8.S[0]
    smlal2 v15.2D, v21.4S, v6.S[1]
    smlal2 v16.2D, v21.4S, v7.S[1]
    smlal2 v17.2D, v21.4S, v8.S[1]
    str q28, [x0, #32]
    sub v28.4S, v5.4S, v8.4S
    add v29.2D, v12.2D, v15.2D
    smlal2 v18.2D, v24.4S, v7.S[1]
    stp q26, q27, [x0, #0]
    sub v26.4S, v3.4S, v6.4S
    smull2 v20.2D, v25.4S, v8.S[1]
    smlal2 v19.2D, v24.4S, v8.S[1]
    sub v27.4S, v4.4S, v7.4S
    add v31.2D, v14.2D, v17.2D
    add v30.2D, v13.2D, v16.2D
    smlal2 v18.2D, v7.4S, v8.S[0]
    ushr v25.2D, v28.2D, #32
    stp q19, q20, [x0, #496]
    add v16.2D, v16.2D, v19.2D
    add v17.2D, v17.2D, v20.2D
    trn2 v23.2D, v28.2D, v28.2D
    add v20.2D, v20.2D, v31.2D
    trn2 v22.2D, v26.2D, v27.2D
    add v19.2D, v19.2D, v30.2D
    smlal v18.2D, v24.2S, v8.S[1]
    smlsl2 v19.2D, v27.4S, v26.S[0]
    ext v24.16B, v22.16B, v23.16B, #4
    smlsl2 v20.2D, v28.4S, v26.S[0]
    add v15.2D, v15.2D, v18.2D
    str q18, [x0, #480]
    add v12.2D, v12.2D, v9.2D
    smlsl2 v16.2D, v25.4S, v27.S[1]
    smlsl2 v15.2D, v25.4S, v26.S[1]
    str q11, [x0, #272]
    add v18.2D, v18.2D, v29.2D
    smlsl2 v20.2D, v24.4S, v26.S[1]
    smlsl v19.2D, v24.2S, v26.S[1]
    smlsl2 v15.2D, v28.4S, v27.S[0]
    add v14.2D, v14.2D, v11.2D
    stp q9, q10, [x0, #240]
    smlsl2 v20.2D, v27.4S, v27.S[0]
    smlsl2 v15.2D, v24.4S, v27.S[1]
    add v9.2D, v9.2D, v29.2D
    smlsl2 v18.2D, v26.4S, v26.S[0]
    add v13.2D, v13.2D, v10.2D
    smlsl2 v16.2D, v28.4S, v28.S[0]
    shl v21.2D, v26.2D, #32
    add v11.2D, v11.2D, v31.2D
    smlsl v20.2D, v24.2S, v27.S[1]
    smlsl2 v15.2D, v27.4S, v28.S[0]
    smlsl2 v18.2D, v21.4S, v26.S[1]
    smlsl2 v19.2D, v26.4S, v27.S[0]
    stp q12, q13, [x0, #288]
    ldp q3, q4, [x2, #0]
    add v10.2D, v10.2D, v30.2D
    smlsl2 v17.2D, v25.4S, v28.S[1]
    smlsl2 v16.2D, v24.4S, v28.S[1]
    smlsl2 v20.2D, v26.4S, v28.S[0]
    stp q14, q9, [x0, #320]
    smlsl2 v19.2D, v21.4S, v27.S[1]
    smlsl v15.2D, v24.2S, v28.S[1]
    stp q16, q17, [x0, #448]
    ldp q5, q6, [x1, #32]
    smlsl2 v20.2D, v21.4S, v28.S[1]
    ldp q0, q1, [x1, #0]
    ldp q7, q8, [x2, #32]
    stp q18, q19, [x0, #384]
    ext v18.16B, v0.16B, v0.16B, #8
    stp q20, q15, [x0, #416]
    smull v22.2D, v0.2S, v3.2S
    smull v20.2D, v1.2S, v4.2S
    ext v21.16B, v1.16B, v1.16B, #8
    smull2 v19.2D, v18.4S, v3.4S
    stp q10, q11, [x0, #352]
    smlal v19.2D, v18.2S, v3.2S
    smull v18.2D, v18.2S, v4.2S
    ext v28.16B, v4.16B, v4.16B, #8
    ext v27.16B, v4.16B, v7.16B, #8
    ext v23.16B, v1.16B, v5.16B, #8
    smlal v20.2D, v21.2S, v7.2S
    smlal2 v18.2D, v21.4S, v3.4S
    sub v21.4S, v21.4S, v5.4S
    sub v29.4S, v3.4S, v27.4S
    sub v28.4S, v28.4S, v7.4S
    smlal2 v20.2D, v23.4S, v4.4S
    smlal2 v18.2D, v1.4S, v4.4S
    sub v26.4S, v0.4S, v23.4S
    add v30.2D, v19.2D, v20.2D
    smull2 v24.2D, v1.4S, v7.4S
    smull v25.2D, v0.2S, v4.2S
    add v31.2D, v22.2D, v18.2D
    smlsl2 v18.2D, v26.4S, v28.4S
    smlsl2 v20.2D, v21.4S, v28.4S
    smlal v24.2D, v5.2S, v7.2S
    smlal2 v25.2D, v0.4S, v3.4S
    smlsl v31.2D, v26.2S, v29.2S
    smlsl2 v18.2D, v21.4S, v29.4S
    ext v21.16B, v21.16B, v26.16B, #8
    ldp q9, q10, [x2, #64]
    ldr q11, [x2, #128]
    ext v29.16B, v29.16B, v29.16B, #8
    smull2 v28.2D, v21.4S, v28.4S
    smlal2 v24.2D, v5.4S, v4.4S
    ldp q14, q15, [x1, #96]
    smlal v25.2D, v1.2S, v3.2S
    ldp q12, q13, [x1, #64]
    smlsl v30.2D, v26.2S, v29.2S
    sub v28.2D, v24.2D, v28.2D
    ldp q16, q17, [x2, #96]
    stp q25, q31, [x0, #-288]
    stp q22, q19, [x0, #-320]
    ldr q2, [x1, #128]
    add v28.2D, v25.2D, v28.2D
    smlsl2 v30.2D, v26.4S, v29.4S
    ext v29.16B, v29.16B, v29.16B, #8
    smull2 v23.2D, v23.4S, v7.4S
    ext v31.16B, v6.16B, v6.16B, #8
    smlsl v28.2D, v21.2S, v29.2S
    smlal2 v23.2D, v5.4S, v27.4S
    smlsl2 v28.2D, v26.4S, v29.4S
    smull2 v29.2D, v5.4S, v7.4S
    smlal v23.2D, v6.2S, v8.2S
    stp q30, q28, [x0, #-256]
    ext v28.16B, v6.16B, v12.16B, #8
    smlal2 v29.2D, v31.4S, v8.4S
    smull v22.2D, v6.2S, v9.2S
    smull2 v19.2D, v12.4S, v10.4S
    ext v26.16B, v12.16B, v13.16B, #8
    add v18.2D, v18.2D, v23.2D
    ext v27.16B, v9.16B, v10.16B, #8
    smull v30.2D, v12.2S, v9.2S
    smlal v29.2D, v31.2S, v8.2S
    smull v31.2D, v31.2S, v9.2S
    smlal2 v22.2D, v6.4S, v8.4S
    sub v21.4S, v6.4S, v26.4S
    smlal2 v31.2D, v28.4S, v8.4S
    smlal v22.2D, v12.2S, v8.2S
    smlal v19.2D, v13.2S, v10.2S
    smlal v30.2D, v26.2S, v10.2S
    add v20.2D, v20.2D, v29.2D
    sub v25.4S, v8.4S, v27.4S
    sub v28.4S, v28.4S, v13.4S
    smlal2 v31.2D, v12.4S, v9.4S
    add v24.2D, v24.2D, v22.2D
    stp q18, q20, [x0, #-224]
    smlal2 v19.2D, v13.4S, v9.4S
    smlal2 v30.2D, v26.4S, v9.4S
    add v23.2D, v23.2D, v31.2D
    ext v18.16B, v9.16B, v9.16B, #8
    smull2 v26.2D, v26.4S, v10.4S
    add v22.2D, v22.2D, v19.2D
    sub v18.4S, v18.4S, v10.4S
    smlsl2 v31.2D, v28.4S, v25.4S
    smlsl v23.2D, v21.2S, v25.2S
    smlsl2 v22.2D, v21.4S, v25.4S
    add v29.2D, v29.2D, v30.2D
    stp q24, q23, [x0, #-192]
    ext v23.16B, v28.16B, v21.16B, #8
    smlsl v22.2D, v23.2S, v25.2S
    ldp w12, w13, [x0, #72]
    smlsl2 v29.2D, v23.4S, v25.4S
    smlsl2 v30.2D, v28.4S, v18.4S
    smlsl2 v31.2D, v21.4S, v18.4S
    smull v20.2D, v14.2S, v17.2S
    smlsl2 v22.2D, v23.4S, v18.4S
    ext v18.16B, v14.16B, v15.16B, #8
    smlsl v29.2D, v28.2S, v25.2S
    ext v28.16B, v15.16B, v2.16B, #8
    smlal2 v26.2D, v13.4S, v27.4S
    smlal2 v20.2D, v14.4S, v16.4S
    stp q29, q22, [x0, #-160]
    smull2 v22.2D, v15.4S, v11.4S
    smull2 v24.2D, v28.4S, v11.4S
    ext v21.16B, v17.16B, v11.16B, #8
    ldp w4, w5, [x0, #48]
    smlal v26.2D, v14.2S, v16.2S
    ext v29.16B, v16.16B, v17.16B, #8
    smull2 v27.2D, v13.4S, v10.4S
    ldp w10, w11, [x0, #56]
    ldp w14, w15, [x0, #88]
    smull2 v23.2D, v14.4S, v29.4S
    smull x19, w4, w12
    smlal v20.2D, v15.2S, v16.2S
    smlal2 v22.2D, v28.4S, v21.4S
    sub v3.4S, v3.4S, v8.4S
    smull x17, w4, w11
    add v31.2D, v31.2D, v26.2D
    smaddl x19, w5, w11, x19
    smull2 v25.2D, v18.4S, v29.4S
    smlal v27.2D, v14.2S, v29.2S
    smlal2 v24.2D, v2.4S, v21.4S
    smull x20, w4, w13
    smlal2 v23.2D, v18.4S, v16.4S
    smaddl x17, w5, w10, x17
    smlal2 v25.2D, v15.4S, v21.4S
    smlal v27.2D, v18.2S, v16.2S
    smull x21, w4, w14
    sub v21.4S, v16.4S, v21.4S
    add v19.2D, v19.2D, v20.2D
    smull x16, w4, w10
    smlal2 v23.2D, v15.4S, v17.4S
    sub v8.4S, v8.4S, v16.4S
    smull2 v16.2D, v2.4S, v11.4S
    smlal2 v22.2D, v2.4S, v17.4S
    smull x22, w4, w15
    add v30.2D, v30.2D, v27.2D
    smaddl x21, w5, w13, x21
    add v26.2D, v26.2D, v23.2D
    smlal2 v25.2D, v28.4S, v17.4S
    smaddl x20, w5, w12, x20
    sub v28.4S, v14.4S, v28.4S
    add v20.2D, v20.2D, v22.2D
    smaddl x22, w5, w14, x22
    sub v18.4S, v18.4S, v2.4S
    add v23.2D, v23.2D, v24.2D
    ldp w6, w7, [x0, #64]
    smull x23, w5, w15
    ldp x4, x5, [x0, #288]
    sub x17, x5, x17
    sub x16, x4, x16
    add v27.2D, v27.2D, v25.2D
    add v25.2D, v25.2D, v16.2D
    sub v29.4S, v29.4S, v11.4S
    stp x16, x17, [x0, #288]
    smlsl2 v23.2D, v18.4S, v21.4S
    ldp x16, x17, [x0, #384]
    smaddl x22, w6, w13, x22
    smlsl2 v20.2D, v28.4S, v21.4S
    smlsl2 v25.2D, v18.4S, v29.4S
    smaddl x20, w6, w11, x20
    sub v5.4S, v5.4S, v13.4S
    sub v7.4S, v7.4S, v10.4S
    smaddl x20, w7, w10, x20
    ldp x4, x5, [x0, #304]
    smlsl v27.2D, v28.2S, v29.2S
    sub v0.4S, v0.4S, v6.4S
    smaddl x19, w6, w10, x19
    stp q22, q24, [x0, #192]
    smlsl v26.2D, v28.2S, v21.2S
    ext v21.16B, v29.16B, v21.16B, #8
    sub v2.4S, v13.4S, v2.4S
    sub v1.4S, v1.4S, v12.4S
    sub v14.4S, v6.4S, v14.4S
    str q16, [x0, #224]
    ldp w8, w9, [x0, #80]
    sub v15.4S, v12.4S, v15.4S
    smlsl2 v23.2D, v28.4S, v29.4S
    ldp q12, q6, [x0, #-192]
    sub x20, x5, x20
    smaddl x22, w7, w12, x22
    sub v11.4S, v10.4S, v11.4S
    sub v17.4S, v9.4S, v17.4S
    sub v4.4S, v4.4S, v9.4S
    ldp q9, q10, [x0, #-160]
    add v22.2D, v19.2D, v22.2D
    smlsl2 v27.2D, v28.4S, v21.4S
    smlsl2 v20.2D, v18.4S, v21.4S
    stp q23, q25, [x0, #160]
    smaddl x21, w6, w12, x21
    sub x19, x4, x19
    ldp q18, q13, [x0, #-224]
    smull x24, w6, w15
    add v24.2D, v26.2D, v24.2D
    stp x19, x20, [x0, #304]
    add v23.2D, v31.2D, v23.2D
    smaddl x23, w6, w14, x23
    add v16.2D, v27.2D, v16.2D
    ldp x19, x20, [x0, #400]
    smaddl x21, w7, w11, x21
    ldp x4, x5, [x0, #320]
    smaddl x23, w7, w13, x23
    add v25.2D, v30.2D, v25.2D
    add v12.2D, v12.2D, v22.2D
    add v9.2D, v9.2D, v16.2D
    ext v29.16B, v14.16B, v14.16B, #8
    smlsl v20.2D, v28.2S, v21.2S
    smaddl x22, w8, w11, x22
    smaddl x24, w7, w14, x24
    smaddl x21, w8, w10, x21
    add v10.2D, v20.2D, v10.2D
    str q20, [x0, #144]
    add v13.2D, v13.2D, v25.2D
    add v18.2D, v18.2D, v23.2D
    smaddl x22, w9, w10, x22
    smlsl v12.2D, v14.2S, v17.2S
    smlsl2 v23.2D, v14.4S, v11.4S
    smaddl x24, w8, w13, x24
    ext v28.16B, v2.16B, v2.16B, #8
    add v6.2D, v6.2D, v24.2D
    ext v21.16B, v15.16B, v15.16B, #8
    sub x21, x4, x21
    smlsl v18.2D, v14.2S, v8.2S
    smaddl x23, w8, w12, x23
    smlsl v9.2D, v14.2S, v11.2S
    sub x22, x5, x22
    stp x21, x22, [x0, #320]
    ldp x21, x22, [x0, #416]
    smlsl2 v24.2D, v28.4S, v11.4S
    smlsl v23.2D, v15.2S, v11.2S
    smlsl2 v25.2D, v21.4S, v11.4S
    ldp x4, x5, [x0, #336]
    smlsl2 v9.2D, v14.4S, v17.4S
    smlsl2 v12.2D, v14.4S, v8.4S
    smlsl2 v22.2D, v15.4S, v11.4S
    smaddl x24, w9, w12, x24
    add v14.4S, v0.4S, v14.4S
    smaddl x23, w9, w11, x23
    smlsl v24.2D, v28.2S, v11.2S
    smlsl2 v10.2D, v29.4S, v11.4S
    smull x25, w7, w15
    smlsl2 v23.2D, v15.4S, v17.4S
    smlsl v9.2D, v15.2S, v17.2S
    smlsl v12.2D, v15.2S, v8.2S
    smlsl v22.2D, v2.2S, v11.2S
    sub x24, x5, x24
    sub x23, x4, x23
    ldp x4, x5, [x0, #352]
    smlsl v10.2D, v29.2S, v11.2S
    smlsl2 v16.2D, v2.4S, v11.4S
    smlsl2 v9.2D, v15.4S, v8.4S
    smlsl2 v22.2D, v2.4S, v17.4S
    smaddl x25, w8, w14, x25
    smull x26, w8, w15
    smlsl v25.2D, v21.2S, v11.2S
    add v11.4S, v7.4S, v11.4S
    smlsl v23.2D, v2.2S, v17.2S
    smlsl2 v25.2D, v28.4S, v17.4S
    smlsl2 v6.2D, v29.4S, v17.4S
    stp q24, q16, [x0, #112]
    smull x27, w9, w15
    ext v24.16B, v14.16B, v14.16B, #8
    smlsl2 v23.2D, v2.4S, v8.4S
    smaddl x25, w9, w13, x25
    smlsl2 v13.2D, v29.4S, v8.4S
    smlsl2 v20.2D, v24.4S, v11.4S
    smlsl2 v10.2D, v21.4S, v17.4S
    smlsl v27.2D, v14.2S, v11.2S
    add v15.4S, v1.4S, v15.4S
    smlsl v10.2D, v21.2S, v17.2S
    smlsl v25.2D, v28.2S, v17.2S
    sub x25, x4, x25
    smaddl x26, w9, w14, x26
    ldp x4, x28, [x0, #368]
    smlsl v6.2D, v29.2S, v17.2S
    add v17.4S, v4.4S, v17.4S
    ldp w14, w15, [x0, #40]
    smlsl2 v18.2D, v14.4S, v11.4S
    smlsl v20.2D, v24.2S, v11.2S
    smlsl v9.2D, v2.2S, v8.2S
    smlsl2 v10.2D, v28.4S, v8.4S
    smlsl2 v12.2D, v15.4S, v11.4S
    smlsl v10.2D, v28.2S, v8.2S
    ldp w8, w9, [x0, #32]
    ext v16.16B, v15.16B, v15.16B, #8
    stp q25, q22, [x0, #80]
    add v2.4S, v5.4S, v2.4S
    smlsl2 v6.2D, v21.4S, v8.4S
    smlsl v18.2D, v15.2S, v11.2S
    smlsl2 v20.2D, v16.4S, v17.4S
    smlsl v19.2D, v14.2S, v17.2S
    smlsl2 v27.2D, v14.4S, v17.4S
    stp q10, q23, [x0, #48]
    smlsl2 v9.2D, v2.4S, v11.4S
    smlsl v6.2D, v21.2S, v8.2S
    ext v22.16B, v2.16B, v2.16B, #8
    ldp q25, q23, [x0, #-256]
    smsubl x20, w8, w15, x20
    smlsl v13.2D, v29.2S, v8.2S
    ldp q10, q29, [x0, #-192]
    smlsl2 v26.2D, v24.4S, v17.4S
    sub x26, x5, x26
    smsubl x21, w9, w15, x21
    smlsl v27.2D, v15.2S, v17.2S
    smlsl2 v18.2D, v15.4S, v17.4S
    smlsl v20.2D, v16.2S, v17.2S
    smlsl2 v6.2D, v22.4S, v11.4S
    str q9, [x0, #32]
    sub x27, x4, x27
    ldp w4, w5, [x0, #0]
    ldp w6, w7, [x0, #16]
    smsubl x20, w9, w14, x20
    smlsl2 v13.2D, v16.4S, v11.4S
    ldp w10, w11, [x0, #8]
    smlsl v18.2D, v2.2S, v17.2S
    stp x21, x22, [x0, #416]
    smlsl v12.2D, v2.2S, v11.2S
    smsubl x27, w4, w14, x27
    smlsl v26.2D, v24.2S, v17.2S
    smlsl v13.2D, v16.2S, v11.2S
    smsubl x24, w4, w11, x24
    smlsl v6.2D, v22.2S, v11.2S
    add v9.4S, v3.4S, v8.4S
    smsubl x28, w4, w15, x28
    ldp w12, w13, [x0, #24]
    smlsl2 v26.2D, v16.4S, v9.4S
    smsubl x23, w4, w10, x23
    smsubl x19, w7, w15, x19
    smlsl2 v19.2D, v14.4S, v9.4S
    smlsl2 v20.2D, v22.4S, v9.4S
    smsubl x16, w5, w15, x16
    smlsl2 v27.2D, v15.4S, v9.4S
    smlsl2 v13.2D, v22.4S, v17.4S
    smsubl x17, w6, w15, x17
    ldp q8, q21, [x0, #-160]
    smlsl2 v12.2D, v2.4S, v17.4S
    smsubl x16, w6, w14, x16
    smlsl v19.2D, v15.2S, v9.2S
    smlsl2 v18.2D, v2.4S, v9.4S
    smsubl x26, w4, w13, x26
    smsubl x25, w4, w12, x25
    stp q12, q6, [x0, #0]
    smsubl x19, w8, w14, x19
    smlsl v27.2D, v2.2S, v9.2S
    add v21.2D, v23.2D, v21.2D
    smlsl v13.2D, v22.2S, v17.2S
    ext v17.16B, v0.16B, v0.16B, #8
    smlsl v26.2D, v16.2S, v9.2S
    smlsl v20.2D, v22.2S, v9.2S
    smsubl x26, w5, w12, x26
    smsubl x28, w5, w14, x28
    add v8.2D, v25.2D, v8.2D
    smsubl x27, w5, w13, x27
    add v20.2D, v20.2D, v21.2D
    smlsl2 v21.2D, v17.4S, v7.4S
    add v27.2D, v27.2D, v8.2D
    smsubl x17, w7, w14, x17
    ldp q2, q28, [x0, #-288]
    smlsl2 v30.2D, v24.4S, v9.4S
    smsubl x17, w8, w13, x17
    ldp q6, q12, [x0, #-224]
    smlsl2 v27.2D, v5.4S, v7.4S
    smsubl x24, w5, w10, x24
    smsubl x16, w7, w13, x16
    add v10.2D, v2.2D, v10.2D
    smsubl x25, w5, w11, x25
    stp x23, x24, [x0, #336]
    add v29.2D, v28.2D, v29.2D
    smlsl v8.2D, v0.2S, v7.2S
    smsubl x16, w8, w12, x16
    smlsl v30.2D, v24.2S, v9.2S
    stp q18, q13, [x0, #-32]
    ldp q13, q18, [x0, #-320]
    smsubl x25, w6, w10, x25
    smlsl2 v8.2D, v0.4S, v4.4S
    smsubl x19, w9, w13, x19
    smsubl x26, w6, w11, x26
    smsubl x27, w6, w12, x27
    stp q27, q20, [x0, #-64]
    smsubl x27, w7, w11, x27
    smlsl v21.2D, v17.2S, v7.2S
    add v19.2D, v19.2D, v10.2D
    smlsl v31.2D, v14.2S, v9.2S
    add v26.2D, v26.2D, v29.2D
    smsubl x27, w8, w10, x27
    add v12.2D, v18.2D, v12.2D
    smsubl x28, w6, w13, x28
    smsubl x26, w7, w10, x26
    smsubl x16, w9, w11, x16
    smlsl2 v29.2D, v17.4S, v4.4S
    stp x25, x26, [x0, #352]
    smsubl x17, w9, w12, x17
    smlsl2 v19.2D, v1.4S, v7.4S
    add v30.2D, v30.2D, v12.2D
    add v6.2D, v13.2D, v6.2D
    ext v13.16B, v1.16B, v1.16B, #8
    stp x19, x20, [x0, #400]
    smsubl x28, w7, w12, x28
    smsubl x28, w8, w11, x28
    smlsl v10.2D, v0.2S, v4.2S
    smlsl v8.2D, v1.2S, v4.2S
    smlsl2 v21.2D, v13.4S, v4.4S
    stp x16, x17, [x0, #384]
    smsubl x28, w9, w10, x28
    smlsl v29.2D, v17.2S, v4.2S
    add v31.2D, v31.2D, v6.2D
    smlsl v6.2D, v0.2S, v3.2S
    smlsl2 v8.2D, v1.4S, v3.4S
    smlsl2 v10.2D, v0.4S, v3.4S
    smlsl2 v12.2D, v17.4S, v3.4S
    stp x27, x28, [x0, #368]
    smlsl2 v29.2D, v13.4S, v3.4S
    smlsl v19.2D, v5.2S, v7.2S
    smlsl v8.2D, v5.2S, v3.2S
    smlsl v21.2D, v13.2S, v4.2S
    ext v18.16B, v5.16B, v5.16B, #8
    smlsl v12.2D, v17.2S, v3.2S
    smlsl v29.2D, v13.2S, v3.2S
    smlsl2 v31.2D, v0.4S, v7.4S
    smlsl v10.2D, v1.2S, v3.2S
    smlsl2 v30.2D, v13.4S, v7.4S
    smlsl2 v21.2D, v18.4S, v3.4S
    stp q6, q12, [x0, #-224]
    smlsl2 v19.2D, v5.4S, v4.4S
    smlsl2 v26.2D, v18.4S, v7.4S
    smlsl v31.2D, v1.2S, v7.2S
    stp q10, q29, [x0, #-192]
    smlsl v30.2D, v13.2S, v7.2S
    smlsl v21.2D, v18.2S, v3.2S
    smlsl v26.2D, v18.2S, v7.2S
    smlsl2 v30.2D, v18.4S, v4.4S
    smlsl2 v31.2D, v1.4S, v4.4S
    stp q8, q21, [x0, #-160]
    smlsl v30.2D, v18.2S, v4.2S
    stp q19, q26, [x0, #-96]
    smlsl v31.2D, v5.2S, v4.2S
    smlsl2 v31.2D, v5.4S, v3.4S
    stp q31, q30, [x0, #-128]
    add x3, x3, #288
    add x1, sp, #1328
    add x2, sp, #2048
    add x0, x0, #848
    // Three complete polynomials for row 5.
    ldp q0, q1, [x3, #0]
    ldp q2, q3, [x3, #32]
    ldp q4, q5, [x3, #64]
    ushr v25.2D, v2.2D, #32
    smull2 v11.2D, v2.4S, v0.S[0]
    trn2 v22.2D, v0.2D, v1.2D
    trn2 v23.2D, v2.2D, v2.2D
    smull2 v13.2D, v25.4S, v1.S[1]
    ext v24.16B, v22.16B, v23.16B, #4
    smull2 v14.2D, v25.4S, v2.S[1]
    smull2 v12.2D, v25.4S, v0.S[1]
    ushr v25.2D, v5.2D, #32
    smlal2 v13.2D, v2.4S, v2.S[0]
    trn2 v22.2D, v3.2D, v4.2D
    smlal2 v12.2D, v2.4S, v1.S[0]
    smlal2 v14.2D, v5.4S, v3.S[0]
    trn2 v23.2D, v5.2D, v5.2D
    smull2 v15.2D, v25.4S, v3.S[1]
    smull2 v10.2D, v1.4S, v0.S[0]
    smlal2 v11.2D, v24.4S, v0.S[1]
    smlal2 v13.2D, v24.4S, v2.S[1]
    smlal2 v12.2D, v24.4S, v1.S[1]
    smlal2 v15.2D, v5.4S, v4.S[0]
    smlal v10.2D, v24.2S, v0.S[1]
    smlal2 v11.2D, v1.4S, v1.S[0]
    smlal2 v12.2D, v1.4S, v2.S[0]
    shl v21.2D, v0.2D, #32
    ldp q6, q7, [x3, #96]
    ldr q8, [x3, #128]
    smlal2 v13.2D, v4.4S, v3.S[0]
    smull2 v16.2D, v25.4S, v4.S[1]
    smlal v12.2D, v24.2S, v2.S[1]
    smlal v11.2D, v24.2S, v1.S[1]
    ext v24.16B, v22.16B, v23.16B, #4
    trn2 v23.2D, v8.2D, v8.2D
    smlal2 v10.2D, v0.4S, v1.S[0]
    smlal2 v16.2D, v5.4S, v5.S[0]
    smull2 v9.2D, v0.4S, v0.S[0]
    trn2 v22.2D, v6.2D, v7.2D
    smlal2 v14.2D, v24.4S, v3.S[1]
    smlal2 v15.2D, v24.4S, v4.S[1]
    smlal v13.2D, v24.2S, v3.S[1]
    smlal2 v11.2D, v0.4S, v2.S[0]
    smlal2 v16.2D, v24.4S, v5.S[1]
    smull2 v17.2D, v25.4S, v5.S[1]
    smlal2 v14.2D, v4.4S, v4.S[0]
    smlal2 v15.2D, v4.4S, v5.S[0]
    smlal2 v9.2D, v21.4S, v0.S[1]
    smlal2 v17.2D, v8.4S, v6.S[0]
    smlal2 v10.2D, v21.4S, v1.S[1]
    sub v26.4S, v0.4S, v3.4S
    smlal v14.2D, v24.2S, v4.S[1]
    smlal v15.2D, v24.2S, v5.S[1]
    ext v24.16B, v22.16B, v23.16B, #4
    smlal2 v11.2D, v21.4S, v2.S[1]
    sub v28.4S, v2.4S, v5.4S
    smlal2 v17.2D, v24.4S, v6.S[1]
    shl v21.2D, v3.2D, #32
    smlal2 v13.2D, v3.4S, v4.S[0]
    smlal2 v14.2D, v3.4S, v5.S[0]
    smlal2 v12.2D, v3.4S, v3.S[0]
    smlal2 v16.2D, v7.4S, v6.S[0]
    str q28, [x0, #80]
    ushr v25.2D, v8.2D, #32
    smlal2 v17.2D, v7.4S, v7.S[0]
    sub v27.4S, v1.4S, v4.4S
    smlal2 v14.2D, v21.4S, v5.S[1]
    smlal2 v13.2D, v21.4S, v4.S[1]
    smull2 v18.2D, v25.4S, v6.S[1]
    smlal2 v12.2D, v21.4S, v3.S[1]
    smlal v16.2D, v24.2S, v6.S[1]
    stp q26, q27, [x0, #48]
    smlal v17.2D, v24.2S, v7.S[1]
    sub v26.4S, v0.4S, v6.4S
    smull2 v19.2D, v25.4S, v7.S[1]
    sub v27.4S, v1.4S, v7.4S
    smlal2 v15.2D, v6.4S, v6.S[0]
    shl v21.2D, v6.2D, #32
    smlal2 v16.2D, v6.4S, v7.S[0]
    smlal2 v18.2D, v8.4S, v7.S[0]
    sub v28.4S, v2.4S, v8.4S
    smlal2 v17.2D, v6.4S, v8.S[0]
    smlal2 v19.2D, v8.4S, v8.S[0]
    smlal2 v15.2D, v21.4S, v6.S[1]
    smlal2 v16.2D, v21.4S, v7.S[1]
    smlal2 v17.2D, v21.4S, v8.S[1]
    str q28, [x0, #32]
    sub v28.4S, v5.4S, v8.4S
    add v29.2D, v12.2D, v15.2D
    smlal2 v18.2D, v24.4S, v7.S[1]
    stp q26, q27, [x0, #0]
    sub v26.4S, v3.4S, v6.4S
    smull2 v20.2D, v25.4S, v8.S[1]
    smlal2 v19.2D, v24.4S, v8.S[1]
    sub v27.4S, v4.4S, v7.4S
    add v31.2D, v14.2D, v17.2D
    add v30.2D, v13.2D, v16.2D
    smlal2 v18.2D, v7.4S, v8.S[0]
    ushr v25.2D, v28.2D, #32
    stp q19, q20, [x0, #496]
    add v16.2D, v16.2D, v19.2D
    add v17.2D, v17.2D, v20.2D
    trn2 v23.2D, v28.2D, v28.2D
    add v20.2D, v20.2D, v31.2D
    trn2 v22.2D, v26.2D, v27.2D
    add v19.2D, v19.2D, v30.2D
    smlal v18.2D, v24.2S, v8.S[1]
    smlsl2 v19.2D, v27.4S, v26.S[0]
    ext v24.16B, v22.16B, v23.16B, #4
    smlsl2 v20.2D, v28.4S, v26.S[0]
    add v15.2D, v15.2D, v18.2D
    str q18, [x0, #480]
    add v12.2D, v12.2D, v9.2D
    smlsl2 v16.2D, v25.4S, v27.S[1]
    smlsl2 v15.2D, v25.4S, v26.S[1]
    str q11, [x0, #272]
    add v18.2D, v18.2D, v29.2D
    smlsl2 v20.2D, v24.4S, v26.S[1]
    smlsl v19.2D, v24.2S, v26.S[1]
    smlsl2 v15.2D, v28.4S, v27.S[0]
    add v14.2D, v14.2D, v11.2D
    stp q9, q10, [x0, #240]
    smlsl2 v20.2D, v27.4S, v27.S[0]
    smlsl2 v15.2D, v24.4S, v27.S[1]
    add v9.2D, v9.2D, v29.2D
    smlsl2 v18.2D, v26.4S, v26.S[0]
    add v13.2D, v13.2D, v10.2D
    smlsl2 v16.2D, v28.4S, v28.S[0]
    shl v21.2D, v26.2D, #32
    add v11.2D, v11.2D, v31.2D
    smlsl v20.2D, v24.2S, v27.S[1]
    smlsl2 v15.2D, v27.4S, v28.S[0]
    smlsl2 v18.2D, v21.4S, v26.S[1]
    smlsl2 v19.2D, v26.4S, v27.S[0]
    stp q12, q13, [x0, #288]
    ldp q3, q4, [x2, #0]
    add v10.2D, v10.2D, v30.2D
    smlsl2 v17.2D, v25.4S, v28.S[1]
    smlsl2 v16.2D, v24.4S, v28.S[1]
    smlsl2 v20.2D, v26.4S, v28.S[0]
    stp q14, q9, [x0, #320]
    smlsl2 v19.2D, v21.4S, v27.S[1]
    smlsl v15.2D, v24.2S, v28.S[1]
    stp q16, q17, [x0, #448]
    ldp q5, q6, [x1, #32]
    smlsl2 v20.2D, v21.4S, v28.S[1]
    ldp q0, q1, [x1, #0]
    ldp q7, q8, [x2, #32]
    stp q18, q19, [x0, #384]
    ext v18.16B, v0.16B, v0.16B, #8
    stp q20, q15, [x0, #416]
    smull v22.2D, v0.2S, v3.2S
    smull v20.2D, v1.2S, v4.2S
    ext v21.16B, v1.16B, v1.16B, #8
    smull2 v19.2D, v18.4S, v3.4S
    stp q10, q11, [x0, #352]
    smlal v19.2D, v18.2S, v3.2S
    smull v18.2D, v18.2S, v4.2S
    ext v28.16B, v4.16B, v4.16B, #8
    ext v27.16B, v4.16B, v7.16B, #8
    ext v23.16B, v1.16B, v5.16B, #8
    smlal v20.2D, v21.2S, v7.2S
    smlal2 v18.2D, v21.4S, v3.4S
    sub v21.4S, v21.4S, v5.4S
    sub v29.4S, v3.4S, v27.4S
    sub v28.4S, v28.4S, v7.4S
    smlal2 v20.2D, v23.4S, v4.4S
    smlal2 v18.2D, v1.4S, v4.4S
    sub v26.4S, v0.4S, v23.4S
    add v30.2D, v19.2D, v20.2D
    smull2 v24.2D, v1.4S, v7.4S
    smull v25.2D, v0.2S, v4.2S
    add v31.2D, v22.2D, v18.2D
    smlsl2 v18.2D, v26.4S, v28.4S
    smlsl2 v20.2D, v21.4S, v28.4S
    smlal v24.2D, v5.2S, v7.2S
    smlal2 v25.2D, v0.4S, v3.4S
    smlsl v31.2D, v26.2S, v29.2S
    smlsl2 v18.2D, v21.4S, v29.4S
    ext v21.16B, v21.16B, v26.16B, #8
    ldp q9, q10, [x2, #64]
    ldr q11, [x2, #128]
    ext v29.16B, v29.16B, v29.16B, #8
    smull2 v28.2D, v21.4S, v28.4S
    smlal2 v24.2D, v5.4S, v4.4S
    ldp q14, q15, [x1, #96]
    smlal v25.2D, v1.2S, v3.2S
    ldp q12, q13, [x1, #64]
    smlsl v30.2D, v26.2S, v29.2S
    sub v28.2D, v24.2D, v28.2D
    ldp q16, q17, [x2, #96]
    stp q25, q31, [x0, #-288]
    stp q22, q19, [x0, #-320]
    ldr q2, [x1, #128]
    add v28.2D, v25.2D, v28.2D
    smlsl2 v30.2D, v26.4S, v29.4S
    ext v29.16B, v29.16B, v29.16B, #8
    smull2 v23.2D, v23.4S, v7.4S
    ext v31.16B, v6.16B, v6.16B, #8
    smlsl v28.2D, v21.2S, v29.2S
    smlal2 v23.2D, v5.4S, v27.4S
    smlsl2 v28.2D, v26.4S, v29.4S
    smull2 v29.2D, v5.4S, v7.4S
    smlal v23.2D, v6.2S, v8.2S
    stp q30, q28, [x0, #-256]
    ext v28.16B, v6.16B, v12.16B, #8
    smlal2 v29.2D, v31.4S, v8.4S
    smull v22.2D, v6.2S, v9.2S
    smull2 v19.2D, v12.4S, v10.4S
    ext v26.16B, v12.16B, v13.16B, #8
    add v18.2D, v18.2D, v23.2D
    ext v27.16B, v9.16B, v10.16B, #8
    smull v30.2D, v12.2S, v9.2S
    smlal v29.2D, v31.2S, v8.2S
    smull v31.2D, v31.2S, v9.2S
    smlal2 v22.2D, v6.4S, v8.4S
    sub v21.4S, v6.4S, v26.4S
    smlal2 v31.2D, v28.4S, v8.4S
    smlal v22.2D, v12.2S, v8.2S
    smlal v19.2D, v13.2S, v10.2S
    smlal v30.2D, v26.2S, v10.2S
    add v20.2D, v20.2D, v29.2D
    sub v25.4S, v8.4S, v27.4S
    sub v28.4S, v28.4S, v13.4S
    smlal2 v31.2D, v12.4S, v9.4S
    add v24.2D, v24.2D, v22.2D
    stp q18, q20, [x0, #-224]
    smlal2 v19.2D, v13.4S, v9.4S
    smlal2 v30.2D, v26.4S, v9.4S
    add v23.2D, v23.2D, v31.2D
    ext v18.16B, v9.16B, v9.16B, #8
    smull2 v26.2D, v26.4S, v10.4S
    add v22.2D, v22.2D, v19.2D
    sub v18.4S, v18.4S, v10.4S
    smlsl2 v31.2D, v28.4S, v25.4S
    smlsl v23.2D, v21.2S, v25.2S
    smlsl2 v22.2D, v21.4S, v25.4S
    add v29.2D, v29.2D, v30.2D
    stp q24, q23, [x0, #-192]
    ext v23.16B, v28.16B, v21.16B, #8
    smlsl v22.2D, v23.2S, v25.2S
    ldp w12, w13, [x0, #72]
    smlsl2 v29.2D, v23.4S, v25.4S
    smlsl2 v30.2D, v28.4S, v18.4S
    smlsl2 v31.2D, v21.4S, v18.4S
    smull v20.2D, v14.2S, v17.2S
    smlsl2 v22.2D, v23.4S, v18.4S
    ext v18.16B, v14.16B, v15.16B, #8
    smlsl v29.2D, v28.2S, v25.2S
    ext v28.16B, v15.16B, v2.16B, #8
    smlal2 v26.2D, v13.4S, v27.4S
    smlal2 v20.2D, v14.4S, v16.4S
    stp q29, q22, [x0, #-160]
    smull2 v22.2D, v15.4S, v11.4S
    smull2 v24.2D, v28.4S, v11.4S
    ext v21.16B, v17.16B, v11.16B, #8
    ldp w4, w5, [x0, #48]
    smlal v26.2D, v14.2S, v16.2S
    ext v29.16B, v16.16B, v17.16B, #8
    smull2 v27.2D, v13.4S, v10.4S
    ldp w10, w11, [x0, #56]
    ldp w14, w15, [x0, #88]
    smull2 v23.2D, v14.4S, v29.4S
    smull x19, w4, w12
    smlal v20.2D, v15.2S, v16.2S
    smlal2 v22.2D, v28.4S, v21.4S
    sub v3.4S, v3.4S, v8.4S
    smull x17, w4, w11
    add v31.2D, v31.2D, v26.2D
    smaddl x19, w5, w11, x19
    smull2 v25.2D, v18.4S, v29.4S
    smlal v27.2D, v14.2S, v29.2S
    smlal2 v24.2D, v2.4S, v21.4S
    smull x20, w4, w13
    smlal2 v23.2D, v18.4S, v16.4S
    smaddl x17, w5, w10, x17
    smlal2 v25.2D, v15.4S, v21.4S
    smlal v27.2D, v18.2S, v16.2S
    smull x21, w4, w14
    sub v21.4S, v16.4S, v21.4S
    add v19.2D, v19.2D, v20.2D
    smull x16, w4, w10
    smlal2 v23.2D, v15.4S, v17.4S
    sub v8.4S, v8.4S, v16.4S
    smull2 v16.2D, v2.4S, v11.4S
    smlal2 v22.2D, v2.4S, v17.4S
    smull x22, w4, w15
    add v30.2D, v30.2D, v27.2D
    smaddl x21, w5, w13, x21
    add v26.2D, v26.2D, v23.2D
    smlal2 v25.2D, v28.4S, v17.4S
    smaddl x20, w5, w12, x20
    sub v28.4S, v14.4S, v28.4S
    add v20.2D, v20.2D, v22.2D
    smaddl x22, w5, w14, x22
    sub v18.4S, v18.4S, v2.4S
    add v23.2D, v23.2D, v24.2D
    ldp w6, w7, [x0, #64]
    smull x23, w5, w15
    ldp x4, x5, [x0, #288]
    sub x17, x5, x17
    sub x16, x4, x16
    add v27.2D, v27.2D, v25.2D
    add v25.2D, v25.2D, v16.2D
    sub v29.4S, v29.4S, v11.4S
    stp x16, x17, [x0, #288]
    smlsl2 v23.2D, v18.4S, v21.4S
    ldp x16, x17, [x0, #384]
    smaddl x22, w6, w13, x22
    smlsl2 v20.2D, v28.4S, v21.4S
    smlsl2 v25.2D, v18.4S, v29.4S
    smaddl x20, w6, w11, x20
    sub v5.4S, v5.4S, v13.4S
    sub v7.4S, v7.4S, v10.4S
    smaddl x20, w7, w10, x20
    ldp x4, x5, [x0, #304]
    smlsl v27.2D, v28.2S, v29.2S
    sub v0.4S, v0.4S, v6.4S
    smaddl x19, w6, w10, x19
    stp q22, q24, [x0, #192]
    smlsl v26.2D, v28.2S, v21.2S
    ext v21.16B, v29.16B, v21.16B, #8
    sub v2.4S, v13.4S, v2.4S
    sub v1.4S, v1.4S, v12.4S
    sub v14.4S, v6.4S, v14.4S
    str q16, [x0, #224]
    ldp w8, w9, [x0, #80]
    sub v15.4S, v12.4S, v15.4S
    smlsl2 v23.2D, v28.4S, v29.4S
    ldp q12, q6, [x0, #-192]
    sub x20, x5, x20
    smaddl x22, w7, w12, x22
    sub v11.4S, v10.4S, v11.4S
    sub v17.4S, v9.4S, v17.4S
    sub v4.4S, v4.4S, v9.4S
    ldp q9, q10, [x0, #-160]
    add v22.2D, v19.2D, v22.2D
    smlsl2 v27.2D, v28.4S, v21.4S
    smlsl2 v20.2D, v18.4S, v21.4S
    stp q23, q25, [x0, #160]
    smaddl x21, w6, w12, x21
    sub x19, x4, x19
    ldp q18, q13, [x0, #-224]
    smull x24, w6, w15
    add v24.2D, v26.2D, v24.2D
    stp x19, x20, [x0, #304]
    add v23.2D, v31.2D, v23.2D
    smaddl x23, w6, w14, x23
    add v16.2D, v27.2D, v16.2D
    ldp x19, x20, [x0, #400]
    smaddl x21, w7, w11, x21
    ldp x4, x5, [x0, #320]
    smaddl x23, w7, w13, x23
    add v25.2D, v30.2D, v25.2D
    add v12.2D, v12.2D, v22.2D
    add v9.2D, v9.2D, v16.2D
    ext v29.16B, v14.16B, v14.16B, #8
    smlsl v20.2D, v28.2S, v21.2S
    smaddl x22, w8, w11, x22
    smaddl x24, w7, w14, x24
    smaddl x21, w8, w10, x21
    add v10.2D, v20.2D, v10.2D
    str q20, [x0, #144]
    add v13.2D, v13.2D, v25.2D
    add v18.2D, v18.2D, v23.2D
    smaddl x22, w9, w10, x22
    smlsl v12.2D, v14.2S, v17.2S
    smlsl2 v23.2D, v14.4S, v11.4S
    smaddl x24, w8, w13, x24
    ext v28.16B, v2.16B, v2.16B, #8
    add v6.2D, v6.2D, v24.2D
    ext v21.16B, v15.16B, v15.16B, #8
    sub x21, x4, x21
    smlsl v18.2D, v14.2S, v8.2S
    smaddl x23, w8, w12, x23
    smlsl v9.2D, v14.2S, v11.2S
    sub x22, x5, x22
    stp x21, x22, [x0, #320]
    ldp x21, x22, [x0, #416]
    smlsl2 v24.2D, v28.4S, v11.4S
    smlsl v23.2D, v15.2S, v11.2S
    smlsl2 v25.2D, v21.4S, v11.4S
    ldp x4, x5, [x0, #336]
    smlsl2 v9.2D, v14.4S, v17.4S
    smlsl2 v12.2D, v14.4S, v8.4S
    smlsl2 v22.2D, v15.4S, v11.4S
    smaddl x24, w9, w12, x24
    add v14.4S, v0.4S, v14.4S
    smaddl x23, w9, w11, x23
    smlsl v24.2D, v28.2S, v11.2S
    smlsl2 v10.2D, v29.4S, v11.4S
    smull x25, w7, w15
    smlsl2 v23.2D, v15.4S, v17.4S
    smlsl v9.2D, v15.2S, v17.2S
    smlsl v12.2D, v15.2S, v8.2S
    smlsl v22.2D, v2.2S, v11.2S
    sub x24, x5, x24
    sub x23, x4, x23
    ldp x4, x5, [x0, #352]
    smlsl v10.2D, v29.2S, v11.2S
    smlsl2 v16.2D, v2.4S, v11.4S
    smlsl2 v9.2D, v15.4S, v8.4S
    smlsl2 v22.2D, v2.4S, v17.4S
    smaddl x25, w8, w14, x25
    smull x26, w8, w15
    smlsl v25.2D, v21.2S, v11.2S
    add v11.4S, v7.4S, v11.4S
    smlsl v23.2D, v2.2S, v17.2S
    smlsl2 v25.2D, v28.4S, v17.4S
    smlsl2 v6.2D, v29.4S, v17.4S
    stp q24, q16, [x0, #112]
    smull x27, w9, w15
    ext v24.16B, v14.16B, v14.16B, #8
    smlsl2 v23.2D, v2.4S, v8.4S
    smaddl x25, w9, w13, x25
    smlsl2 v13.2D, v29.4S, v8.4S
    smlsl2 v20.2D, v24.4S, v11.4S
    smlsl2 v10.2D, v21.4S, v17.4S
    smlsl v27.2D, v14.2S, v11.2S
    add v15.4S, v1.4S, v15.4S
    smlsl v10.2D, v21.2S, v17.2S
    smlsl v25.2D, v28.2S, v17.2S
    sub x25, x4, x25
    smaddl x26, w9, w14, x26
    ldp x4, x28, [x0, #368]
    smlsl v6.2D, v29.2S, v17.2S
    add v17.4S, v4.4S, v17.4S
    ldp w14, w15, [x0, #40]
    smlsl2 v18.2D, v14.4S, v11.4S
    smlsl v20.2D, v24.2S, v11.2S
    smlsl v9.2D, v2.2S, v8.2S
    smlsl2 v10.2D, v28.4S, v8.4S
    smlsl2 v12.2D, v15.4S, v11.4S
    smlsl v10.2D, v28.2S, v8.2S
    ldp w8, w9, [x0, #32]
    ext v16.16B, v15.16B, v15.16B, #8
    stp q25, q22, [x0, #80]
    add v2.4S, v5.4S, v2.4S
    smlsl2 v6.2D, v21.4S, v8.4S
    smlsl v18.2D, v15.2S, v11.2S
    smlsl2 v20.2D, v16.4S, v17.4S
    smlsl v19.2D, v14.2S, v17.2S
    smlsl2 v27.2D, v14.4S, v17.4S
    stp q10, q23, [x0, #48]
    smlsl2 v9.2D, v2.4S, v11.4S
    smlsl v6.2D, v21.2S, v8.2S
    ext v22.16B, v2.16B, v2.16B, #8
    ldp q25, q23, [x0, #-256]
    smsubl x20, w8, w15, x20
    smlsl v13.2D, v29.2S, v8.2S
    ldp q10, q29, [x0, #-192]
    smlsl2 v26.2D, v24.4S, v17.4S
    sub x26, x5, x26
    smsubl x21, w9, w15, x21
    smlsl v27.2D, v15.2S, v17.2S
    smlsl2 v18.2D, v15.4S, v17.4S
    smlsl v20.2D, v16.2S, v17.2S
    smlsl2 v6.2D, v22.4S, v11.4S
    str q9, [x0, #32]
    sub x27, x4, x27
    ldp w4, w5, [x0, #0]
    ldp w6, w7, [x0, #16]
    smsubl x20, w9, w14, x20
    smlsl2 v13.2D, v16.4S, v11.4S
    ldp w10, w11, [x0, #8]
    smlsl v18.2D, v2.2S, v17.2S
    stp x21, x22, [x0, #416]
    smlsl v12.2D, v2.2S, v11.2S
    smsubl x27, w4, w14, x27
    smlsl v26.2D, v24.2S, v17.2S
    smlsl v13.2D, v16.2S, v11.2S
    smsubl x24, w4, w11, x24
    smlsl v6.2D, v22.2S, v11.2S
    add v9.4S, v3.4S, v8.4S
    smsubl x28, w4, w15, x28
    ldp w12, w13, [x0, #24]
    smlsl2 v26.2D, v16.4S, v9.4S
    smsubl x23, w4, w10, x23
    smsubl x19, w7, w15, x19
    smlsl2 v19.2D, v14.4S, v9.4S
    smlsl2 v20.2D, v22.4S, v9.4S
    smsubl x16, w5, w15, x16
    smlsl2 v27.2D, v15.4S, v9.4S
    smlsl2 v13.2D, v22.4S, v17.4S
    smsubl x17, w6, w15, x17
    ldp q8, q21, [x0, #-160]
    smlsl2 v12.2D, v2.4S, v17.4S
    smsubl x16, w6, w14, x16
    smlsl v19.2D, v15.2S, v9.2S
    smlsl2 v18.2D, v2.4S, v9.4S
    smsubl x26, w4, w13, x26
    smsubl x25, w4, w12, x25
    stp q12, q6, [x0, #0]
    smsubl x19, w8, w14, x19
    smlsl v27.2D, v2.2S, v9.2S
    add v21.2D, v23.2D, v21.2D
    smlsl v13.2D, v22.2S, v17.2S
    ext v17.16B, v0.16B, v0.16B, #8
    smlsl v26.2D, v16.2S, v9.2S
    smlsl v20.2D, v22.2S, v9.2S
    smsubl x26, w5, w12, x26
    smsubl x28, w5, w14, x28
    add v8.2D, v25.2D, v8.2D
    smsubl x27, w5, w13, x27
    add v20.2D, v20.2D, v21.2D
    smlsl2 v21.2D, v17.4S, v7.4S
    add v27.2D, v27.2D, v8.2D
    smsubl x17, w7, w14, x17
    ldp q2, q28, [x0, #-288]
    smlsl2 v30.2D, v24.4S, v9.4S
    smsubl x17, w8, w13, x17
    ldp q6, q12, [x0, #-224]
    smlsl2 v27.2D, v5.4S, v7.4S
    smsubl x24, w5, w10, x24
    smsubl x16, w7, w13, x16
    add v10.2D, v2.2D, v10.2D
    smsubl x25, w5, w11, x25
    stp x23, x24, [x0, #336]
    add v29.2D, v28.2D, v29.2D
    smlsl v8.2D, v0.2S, v7.2S
    smsubl x16, w8, w12, x16
    smlsl v30.2D, v24.2S, v9.2S
    stp q18, q13, [x0, #-32]
    ldp q13, q18, [x0, #-320]
    smsubl x25, w6, w10, x25
    smlsl2 v8.2D, v0.4S, v4.4S
    smsubl x19, w9, w13, x19
    smsubl x26, w6, w11, x26
    smsubl x27, w6, w12, x27
    stp q27, q20, [x0, #-64]
    smsubl x27, w7, w11, x27
    smlsl v21.2D, v17.2S, v7.2S
    add v19.2D, v19.2D, v10.2D
    smlsl v31.2D, v14.2S, v9.2S
    add v26.2D, v26.2D, v29.2D
    smsubl x27, w8, w10, x27
    add v12.2D, v18.2D, v12.2D
    smsubl x28, w6, w13, x28
    smsubl x26, w7, w10, x26
    smsubl x16, w9, w11, x16
    smlsl2 v29.2D, v17.4S, v4.4S
    stp x25, x26, [x0, #352]
    smsubl x17, w9, w12, x17
    smlsl2 v19.2D, v1.4S, v7.4S
    add v30.2D, v30.2D, v12.2D
    add v6.2D, v13.2D, v6.2D
    ext v13.16B, v1.16B, v1.16B, #8
    stp x19, x20, [x0, #400]
    smsubl x28, w7, w12, x28
    smsubl x28, w8, w11, x28
    smlsl v10.2D, v0.2S, v4.2S
    smlsl v8.2D, v1.2S, v4.2S
    smlsl2 v21.2D, v13.4S, v4.4S
    stp x16, x17, [x0, #384]
    smsubl x28, w9, w10, x28
    smlsl v29.2D, v17.2S, v4.2S
    add v31.2D, v31.2D, v6.2D
    smlsl v6.2D, v0.2S, v3.2S
    smlsl2 v8.2D, v1.4S, v3.4S
    smlsl2 v10.2D, v0.4S, v3.4S
    smlsl2 v12.2D, v17.4S, v3.4S
    stp x27, x28, [x0, #368]
    smlsl2 v29.2D, v13.4S, v3.4S
    smlsl v19.2D, v5.2S, v7.2S
    smlsl v8.2D, v5.2S, v3.2S
    smlsl v21.2D, v13.2S, v4.2S
    ext v18.16B, v5.16B, v5.16B, #8
    smlsl v12.2D, v17.2S, v3.2S
    smlsl v29.2D, v13.2S, v3.2S
    smlsl2 v31.2D, v0.4S, v7.4S
    smlsl v10.2D, v1.2S, v3.2S
    smlsl2 v30.2D, v13.4S, v7.4S
    smlsl2 v21.2D, v18.4S, v3.4S
    stp q6, q12, [x0, #-224]
    smlsl2 v19.2D, v5.4S, v4.4S
    smlsl2 v26.2D, v18.4S, v7.4S
    smlsl v31.2D, v1.2S, v7.2S
    stp q10, q29, [x0, #-192]
    smlsl v30.2D, v13.2S, v7.2S
    smlsl v21.2D, v18.2S, v3.2S
    smlsl v26.2D, v18.2S, v7.2S
    smlsl2 v30.2D, v18.4S, v4.4S
    smlsl2 v31.2D, v1.4S, v4.4S
    stp q8, q21, [x0, #-160]
    smlsl v30.2D, v18.2S, v4.2S
    stp q19, q26, [x0, #-96]
    smlsl v31.2D, v5.2S, v4.2S
    smlsl2 v31.2D, v5.4S, v3.4S
    stp q31, q30, [x0, #-128]
    add x3, x3, #144
    add x1, sp, #1472
    add x2, sp, #2192
    add x0, x0, #848
    // Three complete polynomials for row 6.
    ldp q0, q1, [x3, #0]
    ldp q2, q3, [x3, #32]
    ldp q4, q5, [x3, #64]
    ushr v25.2D, v2.2D, #32
    smull2 v11.2D, v2.4S, v0.S[0]
    trn2 v22.2D, v0.2D, v1.2D
    trn2 v23.2D, v2.2D, v2.2D
    smull2 v13.2D, v25.4S, v1.S[1]
    ext v24.16B, v22.16B, v23.16B, #4
    smull2 v14.2D, v25.4S, v2.S[1]
    smull2 v12.2D, v25.4S, v0.S[1]
    ushr v25.2D, v5.2D, #32
    smlal2 v13.2D, v2.4S, v2.S[0]
    trn2 v22.2D, v3.2D, v4.2D
    smlal2 v12.2D, v2.4S, v1.S[0]
    smlal2 v14.2D, v5.4S, v3.S[0]
    trn2 v23.2D, v5.2D, v5.2D
    smull2 v15.2D, v25.4S, v3.S[1]
    smull2 v10.2D, v1.4S, v0.S[0]
    smlal2 v11.2D, v24.4S, v0.S[1]
    smlal2 v13.2D, v24.4S, v2.S[1]
    smlal2 v12.2D, v24.4S, v1.S[1]
    smlal2 v15.2D, v5.4S, v4.S[0]
    smlal v10.2D, v24.2S, v0.S[1]
    smlal2 v11.2D, v1.4S, v1.S[0]
    smlal2 v12.2D, v1.4S, v2.S[0]
    shl v21.2D, v0.2D, #32
    ldp q6, q7, [x3, #96]
    ldr q8, [x3, #128]
    smlal2 v13.2D, v4.4S, v3.S[0]
    smull2 v16.2D, v25.4S, v4.S[1]
    smlal v12.2D, v24.2S, v2.S[1]
    smlal v11.2D, v24.2S, v1.S[1]
    ext v24.16B, v22.16B, v23.16B, #4
    trn2 v23.2D, v8.2D, v8.2D
    smlal2 v10.2D, v0.4S, v1.S[0]
    smlal2 v16.2D, v5.4S, v5.S[0]
    smull2 v9.2D, v0.4S, v0.S[0]
    trn2 v22.2D, v6.2D, v7.2D
    smlal2 v14.2D, v24.4S, v3.S[1]
    smlal2 v15.2D, v24.4S, v4.S[1]
    smlal v13.2D, v24.2S, v3.S[1]
    smlal2 v11.2D, v0.4S, v2.S[0]
    smlal2 v16.2D, v24.4S, v5.S[1]
    smull2 v17.2D, v25.4S, v5.S[1]
    smlal2 v14.2D, v4.4S, v4.S[0]
    smlal2 v15.2D, v4.4S, v5.S[0]
    smlal2 v9.2D, v21.4S, v0.S[1]
    smlal2 v17.2D, v8.4S, v6.S[0]
    smlal2 v10.2D, v21.4S, v1.S[1]
    sub v26.4S, v0.4S, v3.4S
    smlal v14.2D, v24.2S, v4.S[1]
    smlal v15.2D, v24.2S, v5.S[1]
    ext v24.16B, v22.16B, v23.16B, #4
    smlal2 v11.2D, v21.4S, v2.S[1]
    sub v28.4S, v2.4S, v5.4S
    smlal2 v17.2D, v24.4S, v6.S[1]
    shl v21.2D, v3.2D, #32
    smlal2 v13.2D, v3.4S, v4.S[0]
    smlal2 v14.2D, v3.4S, v5.S[0]
    smlal2 v12.2D, v3.4S, v3.S[0]
    smlal2 v16.2D, v7.4S, v6.S[0]
    str q28, [x0, #80]
    ushr v25.2D, v8.2D, #32
    smlal2 v17.2D, v7.4S, v7.S[0]
    sub v27.4S, v1.4S, v4.4S
    smlal2 v14.2D, v21.4S, v5.S[1]
    smlal2 v13.2D, v21.4S, v4.S[1]
    smull2 v18.2D, v25.4S, v6.S[1]
    smlal2 v12.2D, v21.4S, v3.S[1]
    smlal v16.2D, v24.2S, v6.S[1]
    stp q26, q27, [x0, #48]
    smlal v17.2D, v24.2S, v7.S[1]
    sub v26.4S, v0.4S, v6.4S
    smull2 v19.2D, v25.4S, v7.S[1]
    sub v27.4S, v1.4S, v7.4S
    smlal2 v15.2D, v6.4S, v6.S[0]
    shl v21.2D, v6.2D, #32
    smlal2 v16.2D, v6.4S, v7.S[0]
    smlal2 v18.2D, v8.4S, v7.S[0]
    sub v28.4S, v2.4S, v8.4S
    smlal2 v17.2D, v6.4S, v8.S[0]
    smlal2 v19.2D, v8.4S, v8.S[0]
    smlal2 v15.2D, v21.4S, v6.S[1]
    smlal2 v16.2D, v21.4S, v7.S[1]
    smlal2 v17.2D, v21.4S, v8.S[1]
    str q28, [x0, #32]
    sub v28.4S, v5.4S, v8.4S
    add v29.2D, v12.2D, v15.2D
    smlal2 v18.2D, v24.4S, v7.S[1]
    stp q26, q27, [x0, #0]
    sub v26.4S, v3.4S, v6.4S
    smull2 v20.2D, v25.4S, v8.S[1]
    smlal2 v19.2D, v24.4S, v8.S[1]
    sub v27.4S, v4.4S, v7.4S
    add v31.2D, v14.2D, v17.2D
    add v30.2D, v13.2D, v16.2D
    smlal2 v18.2D, v7.4S, v8.S[0]
    ushr v25.2D, v28.2D, #32
    stp q19, q20, [x0, #496]
    add v16.2D, v16.2D, v19.2D
    add v17.2D, v17.2D, v20.2D
    trn2 v23.2D, v28.2D, v28.2D
    add v20.2D, v20.2D, v31.2D
    trn2 v22.2D, v26.2D, v27.2D
    add v19.2D, v19.2D, v30.2D
    smlal v18.2D, v24.2S, v8.S[1]
    smlsl2 v19.2D, v27.4S, v26.S[0]
    ext v24.16B, v22.16B, v23.16B, #4
    smlsl2 v20.2D, v28.4S, v26.S[0]
    add v15.2D, v15.2D, v18.2D
    str q18, [x0, #480]
    add v12.2D, v12.2D, v9.2D
    smlsl2 v16.2D, v25.4S, v27.S[1]
    smlsl2 v15.2D, v25.4S, v26.S[1]
    str q11, [x0, #272]
    add v18.2D, v18.2D, v29.2D
    smlsl2 v20.2D, v24.4S, v26.S[1]
    smlsl v19.2D, v24.2S, v26.S[1]
    smlsl2 v15.2D, v28.4S, v27.S[0]
    add v14.2D, v14.2D, v11.2D
    stp q9, q10, [x0, #240]
    smlsl2 v20.2D, v27.4S, v27.S[0]
    smlsl2 v15.2D, v24.4S, v27.S[1]
    add v9.2D, v9.2D, v29.2D
    smlsl2 v18.2D, v26.4S, v26.S[0]
    add v13.2D, v13.2D, v10.2D
    smlsl2 v16.2D, v28.4S, v28.S[0]
    shl v21.2D, v26.2D, #32
    add v11.2D, v11.2D, v31.2D
    smlsl v20.2D, v24.2S, v27.S[1]
    smlsl2 v15.2D, v27.4S, v28.S[0]
    smlsl2 v18.2D, v21.4S, v26.S[1]
    smlsl2 v19.2D, v26.4S, v27.S[0]
    stp q12, q13, [x0, #288]
    ldp q3, q4, [x2, #0]
    add v10.2D, v10.2D, v30.2D
    smlsl2 v17.2D, v25.4S, v28.S[1]
    smlsl2 v16.2D, v24.4S, v28.S[1]
    smlsl2 v20.2D, v26.4S, v28.S[0]
    stp q14, q9, [x0, #320]
    smlsl2 v19.2D, v21.4S, v27.S[1]
    smlsl v15.2D, v24.2S, v28.S[1]
    stp q16, q17, [x0, #448]
    ldp q5, q6, [x1, #32]
    smlsl2 v20.2D, v21.4S, v28.S[1]
    ldp q0, q1, [x1, #0]
    ldp q7, q8, [x2, #32]
    stp q18, q19, [x0, #384]
    ext v18.16B, v0.16B, v0.16B, #8
    stp q20, q15, [x0, #416]
    smull v22.2D, v0.2S, v3.2S
    smull v20.2D, v1.2S, v4.2S
    ext v21.16B, v1.16B, v1.16B, #8
    smull2 v19.2D, v18.4S, v3.4S
    stp q10, q11, [x0, #352]
    smlal v19.2D, v18.2S, v3.2S
    smull v18.2D, v18.2S, v4.2S
    ext v28.16B, v4.16B, v4.16B, #8
    ext v27.16B, v4.16B, v7.16B, #8
    ext v23.16B, v1.16B, v5.16B, #8
    smlal v20.2D, v21.2S, v7.2S
    smlal2 v18.2D, v21.4S, v3.4S
    sub v21.4S, v21.4S, v5.4S
    sub v29.4S, v3.4S, v27.4S
    sub v28.4S, v28.4S, v7.4S
    smlal2 v20.2D, v23.4S, v4.4S
    smlal2 v18.2D, v1.4S, v4.4S
    sub v26.4S, v0.4S, v23.4S
    add v30.2D, v19.2D, v20.2D
    smull2 v24.2D, v1.4S, v7.4S
    smull v25.2D, v0.2S, v4.2S
    add v31.2D, v22.2D, v18.2D
    smlsl2 v18.2D, v26.4S, v28.4S
    smlsl2 v20.2D, v21.4S, v28.4S
    smlal v24.2D, v5.2S, v7.2S
    smlal2 v25.2D, v0.4S, v3.4S
    smlsl v31.2D, v26.2S, v29.2S
    smlsl2 v18.2D, v21.4S, v29.4S
    ext v21.16B, v21.16B, v26.16B, #8
    ldp q9, q10, [x2, #64]
    ldr q11, [x2, #128]
    ext v29.16B, v29.16B, v29.16B, #8
    smull2 v28.2D, v21.4S, v28.4S
    smlal2 v24.2D, v5.4S, v4.4S
    ldp q14, q15, [x1, #96]
    smlal v25.2D, v1.2S, v3.2S
    ldp q12, q13, [x1, #64]
    smlsl v30.2D, v26.2S, v29.2S
    sub v28.2D, v24.2D, v28.2D
    ldp q16, q17, [x2, #96]
    stp q25, q31, [x0, #-288]
    stp q22, q19, [x0, #-320]
    ldr q2, [x1, #128]
    add v28.2D, v25.2D, v28.2D
    smlsl2 v30.2D, v26.4S, v29.4S
    ext v29.16B, v29.16B, v29.16B, #8
    smull2 v23.2D, v23.4S, v7.4S
    ext v31.16B, v6.16B, v6.16B, #8
    smlsl v28.2D, v21.2S, v29.2S
    smlal2 v23.2D, v5.4S, v27.4S
    smlsl2 v28.2D, v26.4S, v29.4S
    smull2 v29.2D, v5.4S, v7.4S
    smlal v23.2D, v6.2S, v8.2S
    stp q30, q28, [x0, #-256]
    ext v28.16B, v6.16B, v12.16B, #8
    smlal2 v29.2D, v31.4S, v8.4S
    smull v22.2D, v6.2S, v9.2S
    smull2 v19.2D, v12.4S, v10.4S
    ext v26.16B, v12.16B, v13.16B, #8
    add v18.2D, v18.2D, v23.2D
    ext v27.16B, v9.16B, v10.16B, #8
    smull v30.2D, v12.2S, v9.2S
    smlal v29.2D, v31.2S, v8.2S
    smull v31.2D, v31.2S, v9.2S
    smlal2 v22.2D, v6.4S, v8.4S
    sub v21.4S, v6.4S, v26.4S
    smlal2 v31.2D, v28.4S, v8.4S
    smlal v22.2D, v12.2S, v8.2S
    smlal v19.2D, v13.2S, v10.2S
    smlal v30.2D, v26.2S, v10.2S
    add v20.2D, v20.2D, v29.2D
    sub v25.4S, v8.4S, v27.4S
    sub v28.4S, v28.4S, v13.4S
    smlal2 v31.2D, v12.4S, v9.4S
    add v24.2D, v24.2D, v22.2D
    stp q18, q20, [x0, #-224]
    smlal2 v19.2D, v13.4S, v9.4S
    smlal2 v30.2D, v26.4S, v9.4S
    add v23.2D, v23.2D, v31.2D
    ext v18.16B, v9.16B, v9.16B, #8
    smull2 v26.2D, v26.4S, v10.4S
    add v22.2D, v22.2D, v19.2D
    sub v18.4S, v18.4S, v10.4S
    smlsl2 v31.2D, v28.4S, v25.4S
    smlsl v23.2D, v21.2S, v25.2S
    smlsl2 v22.2D, v21.4S, v25.4S
    add v29.2D, v29.2D, v30.2D
    stp q24, q23, [x0, #-192]
    ext v23.16B, v28.16B, v21.16B, #8
    smlsl v22.2D, v23.2S, v25.2S
    ldp w12, w13, [x0, #72]
    smlsl2 v29.2D, v23.4S, v25.4S
    smlsl2 v30.2D, v28.4S, v18.4S
    smlsl2 v31.2D, v21.4S, v18.4S
    smull v20.2D, v14.2S, v17.2S
    smlsl2 v22.2D, v23.4S, v18.4S
    ext v18.16B, v14.16B, v15.16B, #8
    smlsl v29.2D, v28.2S, v25.2S
    ext v28.16B, v15.16B, v2.16B, #8
    smlal2 v26.2D, v13.4S, v27.4S
    smlal2 v20.2D, v14.4S, v16.4S
    stp q29, q22, [x0, #-160]
    smull2 v22.2D, v15.4S, v11.4S
    smull2 v24.2D, v28.4S, v11.4S
    ext v21.16B, v17.16B, v11.16B, #8
    ldp w4, w5, [x0, #48]
    smlal v26.2D, v14.2S, v16.2S
    ext v29.16B, v16.16B, v17.16B, #8
    smull2 v27.2D, v13.4S, v10.4S
    ldp w10, w11, [x0, #56]
    ldp w14, w15, [x0, #88]
    smull2 v23.2D, v14.4S, v29.4S
    smull x19, w4, w12
    smlal v20.2D, v15.2S, v16.2S
    smlal2 v22.2D, v28.4S, v21.4S
    sub v3.4S, v3.4S, v8.4S
    smull x17, w4, w11
    add v31.2D, v31.2D, v26.2D
    smaddl x19, w5, w11, x19
    smull2 v25.2D, v18.4S, v29.4S
    smlal v27.2D, v14.2S, v29.2S
    smlal2 v24.2D, v2.4S, v21.4S
    smull x20, w4, w13
    smlal2 v23.2D, v18.4S, v16.4S
    smaddl x17, w5, w10, x17
    smlal2 v25.2D, v15.4S, v21.4S
    smlal v27.2D, v18.2S, v16.2S
    smull x21, w4, w14
    sub v21.4S, v16.4S, v21.4S
    add v19.2D, v19.2D, v20.2D
    smull x16, w4, w10
    smlal2 v23.2D, v15.4S, v17.4S
    sub v8.4S, v8.4S, v16.4S
    smull2 v16.2D, v2.4S, v11.4S
    smlal2 v22.2D, v2.4S, v17.4S
    smull x22, w4, w15
    add v30.2D, v30.2D, v27.2D
    smaddl x21, w5, w13, x21
    add v26.2D, v26.2D, v23.2D
    smlal2 v25.2D, v28.4S, v17.4S
    smaddl x20, w5, w12, x20
    sub v28.4S, v14.4S, v28.4S
    add v20.2D, v20.2D, v22.2D
    smaddl x22, w5, w14, x22
    sub v18.4S, v18.4S, v2.4S
    add v23.2D, v23.2D, v24.2D
    ldp w6, w7, [x0, #64]
    smull x23, w5, w15
    ldp x4, x5, [x0, #288]
    sub x17, x5, x17
    sub x16, x4, x16
    add v27.2D, v27.2D, v25.2D
    add v25.2D, v25.2D, v16.2D
    sub v29.4S, v29.4S, v11.4S
    stp x16, x17, [x0, #288]
    smlsl2 v23.2D, v18.4S, v21.4S
    ldp x16, x17, [x0, #384]
    smaddl x22, w6, w13, x22
    smlsl2 v20.2D, v28.4S, v21.4S
    smlsl2 v25.2D, v18.4S, v29.4S
    smaddl x20, w6, w11, x20
    sub v5.4S, v5.4S, v13.4S
    sub v7.4S, v7.4S, v10.4S
    smaddl x20, w7, w10, x20
    ldp x4, x5, [x0, #304]
    smlsl v27.2D, v28.2S, v29.2S
    sub v0.4S, v0.4S, v6.4S
    smaddl x19, w6, w10, x19
    stp q22, q24, [x0, #192]
    smlsl v26.2D, v28.2S, v21.2S
    ext v21.16B, v29.16B, v21.16B, #8
    sub v2.4S, v13.4S, v2.4S
    sub v1.4S, v1.4S, v12.4S
    sub v14.4S, v6.4S, v14.4S
    str q16, [x0, #224]
    ldp w8, w9, [x0, #80]
    sub v15.4S, v12.4S, v15.4S
    smlsl2 v23.2D, v28.4S, v29.4S
    ldp q12, q6, [x0, #-192]
    sub x20, x5, x20
    smaddl x22, w7, w12, x22
    sub v11.4S, v10.4S, v11.4S
    sub v17.4S, v9.4S, v17.4S
    sub v4.4S, v4.4S, v9.4S
    ldp q9, q10, [x0, #-160]
    add v22.2D, v19.2D, v22.2D
    smlsl2 v27.2D, v28.4S, v21.4S
    smlsl2 v20.2D, v18.4S, v21.4S
    stp q23, q25, [x0, #160]
    smaddl x21, w6, w12, x21
    sub x19, x4, x19
    ldp q18, q13, [x0, #-224]
    smull x24, w6, w15
    add v24.2D, v26.2D, v24.2D
    stp x19, x20, [x0, #304]
    add v23.2D, v31.2D, v23.2D
    smaddl x23, w6, w14, x23
    add v16.2D, v27.2D, v16.2D
    ldp x19, x20, [x0, #400]
    smaddl x21, w7, w11, x21
    ldp x4, x5, [x0, #320]
    smaddl x23, w7, w13, x23
    add v25.2D, v30.2D, v25.2D
    add v12.2D, v12.2D, v22.2D
    add v9.2D, v9.2D, v16.2D
    ext v29.16B, v14.16B, v14.16B, #8
    smlsl v20.2D, v28.2S, v21.2S
    smaddl x22, w8, w11, x22
    smaddl x24, w7, w14, x24
    smaddl x21, w8, w10, x21
    add v10.2D, v20.2D, v10.2D
    str q20, [x0, #144]
    add v13.2D, v13.2D, v25.2D
    add v18.2D, v18.2D, v23.2D
    smaddl x22, w9, w10, x22
    smlsl v12.2D, v14.2S, v17.2S
    smlsl2 v23.2D, v14.4S, v11.4S
    smaddl x24, w8, w13, x24
    ext v28.16B, v2.16B, v2.16B, #8
    add v6.2D, v6.2D, v24.2D
    ext v21.16B, v15.16B, v15.16B, #8
    sub x21, x4, x21
    smlsl v18.2D, v14.2S, v8.2S
    smaddl x23, w8, w12, x23
    smlsl v9.2D, v14.2S, v11.2S
    sub x22, x5, x22
    stp x21, x22, [x0, #320]
    ldp x21, x22, [x0, #416]
    smlsl2 v24.2D, v28.4S, v11.4S
    smlsl v23.2D, v15.2S, v11.2S
    smlsl2 v25.2D, v21.4S, v11.4S
    ldp x4, x5, [x0, #336]
    smlsl2 v9.2D, v14.4S, v17.4S
    smlsl2 v12.2D, v14.4S, v8.4S
    smlsl2 v22.2D, v15.4S, v11.4S
    smaddl x24, w9, w12, x24
    add v14.4S, v0.4S, v14.4S
    smaddl x23, w9, w11, x23
    smlsl v24.2D, v28.2S, v11.2S
    smlsl2 v10.2D, v29.4S, v11.4S
    smull x25, w7, w15
    smlsl2 v23.2D, v15.4S, v17.4S
    smlsl v9.2D, v15.2S, v17.2S
    smlsl v12.2D, v15.2S, v8.2S
    smlsl v22.2D, v2.2S, v11.2S
    sub x24, x5, x24
    sub x23, x4, x23
    ldp x4, x5, [x0, #352]
    smlsl v10.2D, v29.2S, v11.2S
    smlsl2 v16.2D, v2.4S, v11.4S
    smlsl2 v9.2D, v15.4S, v8.4S
    smlsl2 v22.2D, v2.4S, v17.4S
    smaddl x25, w8, w14, x25
    smull x26, w8, w15
    smlsl v25.2D, v21.2S, v11.2S
    add v11.4S, v7.4S, v11.4S
    smlsl v23.2D, v2.2S, v17.2S
    smlsl2 v25.2D, v28.4S, v17.4S
    smlsl2 v6.2D, v29.4S, v17.4S
    stp q24, q16, [x0, #112]
    smull x27, w9, w15
    ext v24.16B, v14.16B, v14.16B, #8
    smlsl2 v23.2D, v2.4S, v8.4S
    smaddl x25, w9, w13, x25
    smlsl2 v13.2D, v29.4S, v8.4S
    smlsl2 v20.2D, v24.4S, v11.4S
    smlsl2 v10.2D, v21.4S, v17.4S
    smlsl v27.2D, v14.2S, v11.2S
    add v15.4S, v1.4S, v15.4S
    smlsl v10.2D, v21.2S, v17.2S
    smlsl v25.2D, v28.2S, v17.2S
    sub x25, x4, x25
    smaddl x26, w9, w14, x26
    ldp x4, x28, [x0, #368]
    smlsl v6.2D, v29.2S, v17.2S
    add v17.4S, v4.4S, v17.4S
    ldp w14, w15, [x0, #40]
    smlsl2 v18.2D, v14.4S, v11.4S
    smlsl v20.2D, v24.2S, v11.2S
    smlsl v9.2D, v2.2S, v8.2S
    smlsl2 v10.2D, v28.4S, v8.4S
    smlsl2 v12.2D, v15.4S, v11.4S
    smlsl v10.2D, v28.2S, v8.2S
    ldp w8, w9, [x0, #32]
    ext v16.16B, v15.16B, v15.16B, #8
    stp q25, q22, [x0, #80]
    add v2.4S, v5.4S, v2.4S
    smlsl2 v6.2D, v21.4S, v8.4S
    smlsl v18.2D, v15.2S, v11.2S
    smlsl2 v20.2D, v16.4S, v17.4S
    smlsl v19.2D, v14.2S, v17.2S
    smlsl2 v27.2D, v14.4S, v17.4S
    stp q10, q23, [x0, #48]
    smlsl2 v9.2D, v2.4S, v11.4S
    smlsl v6.2D, v21.2S, v8.2S
    ext v22.16B, v2.16B, v2.16B, #8
    ldp q25, q23, [x0, #-256]
    smsubl x20, w8, w15, x20
    smlsl v13.2D, v29.2S, v8.2S
    ldp q10, q29, [x0, #-192]
    smlsl2 v26.2D, v24.4S, v17.4S
    sub x26, x5, x26
    smsubl x21, w9, w15, x21
    smlsl v27.2D, v15.2S, v17.2S
    smlsl2 v18.2D, v15.4S, v17.4S
    smlsl v20.2D, v16.2S, v17.2S
    smlsl2 v6.2D, v22.4S, v11.4S
    str q9, [x0, #32]
    sub x27, x4, x27
    ldp w4, w5, [x0, #0]
    ldp w6, w7, [x0, #16]
    smsubl x20, w9, w14, x20
    smlsl2 v13.2D, v16.4S, v11.4S
    ldp w10, w11, [x0, #8]
    smlsl v18.2D, v2.2S, v17.2S
    stp x21, x22, [x0, #416]
    smlsl v12.2D, v2.2S, v11.2S
    smsubl x27, w4, w14, x27
    smlsl v26.2D, v24.2S, v17.2S
    smlsl v13.2D, v16.2S, v11.2S
    smsubl x24, w4, w11, x24
    smlsl v6.2D, v22.2S, v11.2S
    add v9.4S, v3.4S, v8.4S
    smsubl x28, w4, w15, x28
    ldp w12, w13, [x0, #24]
    smlsl2 v26.2D, v16.4S, v9.4S
    smsubl x23, w4, w10, x23
    smsubl x19, w7, w15, x19
    smlsl2 v19.2D, v14.4S, v9.4S
    smlsl2 v20.2D, v22.4S, v9.4S
    smsubl x16, w5, w15, x16
    smlsl2 v27.2D, v15.4S, v9.4S
    smlsl2 v13.2D, v22.4S, v17.4S
    smsubl x17, w6, w15, x17
    ldp q8, q21, [x0, #-160]
    smlsl2 v12.2D, v2.4S, v17.4S
    smsubl x16, w6, w14, x16
    smlsl v19.2D, v15.2S, v9.2S
    smlsl2 v18.2D, v2.4S, v9.4S
    smsubl x26, w4, w13, x26
    smsubl x25, w4, w12, x25
    stp q12, q6, [x0, #0]
    smsubl x19, w8, w14, x19
    smlsl v27.2D, v2.2S, v9.2S
    add v21.2D, v23.2D, v21.2D
    smlsl v13.2D, v22.2S, v17.2S
    ext v17.16B, v0.16B, v0.16B, #8
    smlsl v26.2D, v16.2S, v9.2S
    smlsl v20.2D, v22.2S, v9.2S
    smsubl x26, w5, w12, x26
    smsubl x28, w5, w14, x28
    add v8.2D, v25.2D, v8.2D
    smsubl x27, w5, w13, x27
    add v20.2D, v20.2D, v21.2D
    smlsl2 v21.2D, v17.4S, v7.4S
    add v27.2D, v27.2D, v8.2D
    smsubl x17, w7, w14, x17
    ldp q2, q28, [x0, #-288]
    smlsl2 v30.2D, v24.4S, v9.4S
    smsubl x17, w8, w13, x17
    ldp q6, q12, [x0, #-224]
    smlsl2 v27.2D, v5.4S, v7.4S
    smsubl x24, w5, w10, x24
    smsubl x16, w7, w13, x16
    add v10.2D, v2.2D, v10.2D
    smsubl x25, w5, w11, x25
    stp x23, x24, [x0, #336]
    add v29.2D, v28.2D, v29.2D
    smlsl v8.2D, v0.2S, v7.2S
    smsubl x16, w8, w12, x16
    smlsl v30.2D, v24.2S, v9.2S
    stp q18, q13, [x0, #-32]
    ldp q13, q18, [x0, #-320]
    smsubl x25, w6, w10, x25
    smlsl2 v8.2D, v0.4S, v4.4S
    smsubl x19, w9, w13, x19
    smsubl x26, w6, w11, x26
    smsubl x27, w6, w12, x27
    stp q27, q20, [x0, #-64]
    smsubl x27, w7, w11, x27
    smlsl v21.2D, v17.2S, v7.2S
    add v19.2D, v19.2D, v10.2D
    smlsl v31.2D, v14.2S, v9.2S
    add v26.2D, v26.2D, v29.2D
    smsubl x27, w8, w10, x27
    add v12.2D, v18.2D, v12.2D
    smsubl x28, w6, w13, x28
    smsubl x26, w7, w10, x26
    smsubl x16, w9, w11, x16
    smlsl2 v29.2D, v17.4S, v4.4S
    stp x25, x26, [x0, #352]
    smsubl x17, w9, w12, x17
    smlsl2 v19.2D, v1.4S, v7.4S
    add v30.2D, v30.2D, v12.2D
    add v6.2D, v13.2D, v6.2D
    ext v13.16B, v1.16B, v1.16B, #8
    stp x19, x20, [x0, #400]
    smsubl x28, w7, w12, x28
    smsubl x28, w8, w11, x28
    smlsl v10.2D, v0.2S, v4.2S
    smlsl v8.2D, v1.2S, v4.2S
    smlsl2 v21.2D, v13.4S, v4.4S
    stp x16, x17, [x0, #384]
    smsubl x28, w9, w10, x28
    smlsl v29.2D, v17.2S, v4.2S
    add v31.2D, v31.2D, v6.2D
    smlsl v6.2D, v0.2S, v3.2S
    smlsl2 v8.2D, v1.4S, v3.4S
    smlsl2 v10.2D, v0.4S, v3.4S
    smlsl2 v12.2D, v17.4S, v3.4S
    stp x27, x28, [x0, #368]
    smlsl2 v29.2D, v13.4S, v3.4S
    smlsl v19.2D, v5.2S, v7.2S
    smlsl v8.2D, v5.2S, v3.2S
    smlsl v21.2D, v13.2S, v4.2S
    ext v18.16B, v5.16B, v5.16B, #8
    smlsl v12.2D, v17.2S, v3.2S
    smlsl v29.2D, v13.2S, v3.2S
    smlsl2 v31.2D, v0.4S, v7.4S
    smlsl v10.2D, v1.2S, v3.2S
    smlsl2 v30.2D, v13.4S, v7.4S
    smlsl2 v21.2D, v18.4S, v3.4S
    stp q6, q12, [x0, #-224]
    smlsl2 v19.2D, v5.4S, v4.4S
    smlsl2 v26.2D, v18.4S, v7.4S
    smlsl v31.2D, v1.2S, v7.2S
    stp q10, q29, [x0, #-192]
    smlsl v30.2D, v13.2S, v7.2S
    smlsl v21.2D, v18.2S, v3.2S
    smlsl v26.2D, v18.2S, v7.2S
    smlsl2 v30.2D, v18.4S, v4.4S
    smlsl2 v31.2D, v1.4S, v4.4S
    stp q8, q21, [x0, #-160]
    smlsl v30.2D, v18.2S, v4.2S
    stp q19, q26, [x0, #-96]
    smlsl v31.2D, v5.2S, v4.2S
    smlsl2 v31.2D, v5.4S, v3.4S
    stp q31, q30, [x0, #-128]
    add x3, x3, #144
    add x1, sp, #1616
    add x2, sp, #2336
    add x0, x0, #848
    // Three complete polynomials for row 7.
    ldp q0, q1, [x3, #0]
    ldp q2, q3, [x3, #32]
    ldp q4, q5, [x3, #64]
    ushr v25.2D, v2.2D, #32
    smull2 v11.2D, v2.4S, v0.S[0]
    trn2 v22.2D, v0.2D, v1.2D
    trn2 v23.2D, v2.2D, v2.2D
    smull2 v13.2D, v25.4S, v1.S[1]
    ext v24.16B, v22.16B, v23.16B, #4
    smull2 v14.2D, v25.4S, v2.S[1]
    smull2 v12.2D, v25.4S, v0.S[1]
    ushr v25.2D, v5.2D, #32
    smlal2 v13.2D, v2.4S, v2.S[0]
    trn2 v22.2D, v3.2D, v4.2D
    smlal2 v12.2D, v2.4S, v1.S[0]
    smlal2 v14.2D, v5.4S, v3.S[0]
    trn2 v23.2D, v5.2D, v5.2D
    smull2 v15.2D, v25.4S, v3.S[1]
    smull2 v10.2D, v1.4S, v0.S[0]
    smlal2 v11.2D, v24.4S, v0.S[1]
    smlal2 v13.2D, v24.4S, v2.S[1]
    smlal2 v12.2D, v24.4S, v1.S[1]
    smlal2 v15.2D, v5.4S, v4.S[0]
    smlal v10.2D, v24.2S, v0.S[1]
    smlal2 v11.2D, v1.4S, v1.S[0]
    smlal2 v12.2D, v1.4S, v2.S[0]
    shl v21.2D, v0.2D, #32
    ldp q6, q7, [x3, #96]
    ldr q8, [x3, #128]
    smlal2 v13.2D, v4.4S, v3.S[0]
    smull2 v16.2D, v25.4S, v4.S[1]
    smlal v12.2D, v24.2S, v2.S[1]
    smlal v11.2D, v24.2S, v1.S[1]
    ext v24.16B, v22.16B, v23.16B, #4
    trn2 v23.2D, v8.2D, v8.2D
    smlal2 v10.2D, v0.4S, v1.S[0]
    smlal2 v16.2D, v5.4S, v5.S[0]
    smull2 v9.2D, v0.4S, v0.S[0]
    trn2 v22.2D, v6.2D, v7.2D
    smlal2 v14.2D, v24.4S, v3.S[1]
    smlal2 v15.2D, v24.4S, v4.S[1]
    smlal v13.2D, v24.2S, v3.S[1]
    smlal2 v11.2D, v0.4S, v2.S[0]
    smlal2 v16.2D, v24.4S, v5.S[1]
    smull2 v17.2D, v25.4S, v5.S[1]
    smlal2 v14.2D, v4.4S, v4.S[0]
    smlal2 v15.2D, v4.4S, v5.S[0]
    smlal2 v9.2D, v21.4S, v0.S[1]
    smlal2 v17.2D, v8.4S, v6.S[0]
    smlal2 v10.2D, v21.4S, v1.S[1]
    sub v26.4S, v0.4S, v3.4S
    smlal v14.2D, v24.2S, v4.S[1]
    smlal v15.2D, v24.2S, v5.S[1]
    ext v24.16B, v22.16B, v23.16B, #4
    smlal2 v11.2D, v21.4S, v2.S[1]
    sub v28.4S, v2.4S, v5.4S
    smlal2 v17.2D, v24.4S, v6.S[1]
    shl v21.2D, v3.2D, #32
    smlal2 v13.2D, v3.4S, v4.S[0]
    smlal2 v14.2D, v3.4S, v5.S[0]
    smlal2 v12.2D, v3.4S, v3.S[0]
    smlal2 v16.2D, v7.4S, v6.S[0]
    str q28, [x0, #80]
    ushr v25.2D, v8.2D, #32
    smlal2 v17.2D, v7.4S, v7.S[0]
    sub v27.4S, v1.4S, v4.4S
    smlal2 v14.2D, v21.4S, v5.S[1]
    smlal2 v13.2D, v21.4S, v4.S[1]
    smull2 v18.2D, v25.4S, v6.S[1]
    smlal2 v12.2D, v21.4S, v3.S[1]
    smlal v16.2D, v24.2S, v6.S[1]
    stp q26, q27, [x0, #48]
    smlal v17.2D, v24.2S, v7.S[1]
    sub v26.4S, v0.4S, v6.4S
    smull2 v19.2D, v25.4S, v7.S[1]
    sub v27.4S, v1.4S, v7.4S
    smlal2 v15.2D, v6.4S, v6.S[0]
    shl v21.2D, v6.2D, #32
    smlal2 v16.2D, v6.4S, v7.S[0]
    smlal2 v18.2D, v8.4S, v7.S[0]
    sub v28.4S, v2.4S, v8.4S
    smlal2 v17.2D, v6.4S, v8.S[0]
    smlal2 v19.2D, v8.4S, v8.S[0]
    smlal2 v15.2D, v21.4S, v6.S[1]
    smlal2 v16.2D, v21.4S, v7.S[1]
    smlal2 v17.2D, v21.4S, v8.S[1]
    str q28, [x0, #32]
    sub v28.4S, v5.4S, v8.4S
    add v29.2D, v12.2D, v15.2D
    smlal2 v18.2D, v24.4S, v7.S[1]
    stp q26, q27, [x0, #0]
    sub v26.4S, v3.4S, v6.4S
    smull2 v20.2D, v25.4S, v8.S[1]
    smlal2 v19.2D, v24.4S, v8.S[1]
    sub v27.4S, v4.4S, v7.4S
    add v31.2D, v14.2D, v17.2D
    add v30.2D, v13.2D, v16.2D
    smlal2 v18.2D, v7.4S, v8.S[0]
    ushr v25.2D, v28.2D, #32
    stp q19, q20, [x0, #496]
    add v16.2D, v16.2D, v19.2D
    add v17.2D, v17.2D, v20.2D
    trn2 v23.2D, v28.2D, v28.2D
    add v20.2D, v20.2D, v31.2D
    trn2 v22.2D, v26.2D, v27.2D
    add v19.2D, v19.2D, v30.2D
    smlal v18.2D, v24.2S, v8.S[1]
    smlsl2 v19.2D, v27.4S, v26.S[0]
    ext v24.16B, v22.16B, v23.16B, #4
    smlsl2 v20.2D, v28.4S, v26.S[0]
    add v15.2D, v15.2D, v18.2D
    str q18, [x0, #480]
    add v12.2D, v12.2D, v9.2D
    smlsl2 v16.2D, v25.4S, v27.S[1]
    smlsl2 v15.2D, v25.4S, v26.S[1]
    str q11, [x0, #272]
    add v18.2D, v18.2D, v29.2D
    smlsl2 v20.2D, v24.4S, v26.S[1]
    smlsl v19.2D, v24.2S, v26.S[1]
    smlsl2 v15.2D, v28.4S, v27.S[0]
    add v14.2D, v14.2D, v11.2D
    stp q9, q10, [x0, #240]
    smlsl2 v20.2D, v27.4S, v27.S[0]
    smlsl2 v15.2D, v24.4S, v27.S[1]
    add v9.2D, v9.2D, v29.2D
    smlsl2 v18.2D, v26.4S, v26.S[0]
    add v13.2D, v13.2D, v10.2D
    smlsl2 v16.2D, v28.4S, v28.S[0]
    shl v21.2D, v26.2D, #32
    add v11.2D, v11.2D, v31.2D
    smlsl v20.2D, v24.2S, v27.S[1]
    smlsl2 v15.2D, v27.4S, v28.S[0]
    smlsl2 v18.2D, v21.4S, v26.S[1]
    smlsl2 v19.2D, v26.4S, v27.S[0]
    stp q12, q13, [x0, #288]
    ldp q3, q4, [x2, #0]
    add v10.2D, v10.2D, v30.2D
    smlsl2 v17.2D, v25.4S, v28.S[1]
    smlsl2 v16.2D, v24.4S, v28.S[1]
    smlsl2 v20.2D, v26.4S, v28.S[0]
    stp q14, q9, [x0, #320]
    smlsl2 v19.2D, v21.4S, v27.S[1]
    smlsl v15.2D, v24.2S, v28.S[1]
    stp q16, q17, [x0, #448]
    ldp q5, q6, [x1, #32]
    smlsl2 v20.2D, v21.4S, v28.S[1]
    ldp q0, q1, [x1, #0]
    ldp q7, q8, [x2, #32]
    stp q18, q19, [x0, #384]
    ext v18.16B, v0.16B, v0.16B, #8
    stp q20, q15, [x0, #416]
    smull v22.2D, v0.2S, v3.2S
    smull v20.2D, v1.2S, v4.2S
    ext v21.16B, v1.16B, v1.16B, #8
    smull2 v19.2D, v18.4S, v3.4S
    stp q10, q11, [x0, #352]
    smlal v19.2D, v18.2S, v3.2S
    smull v18.2D, v18.2S, v4.2S
    ext v28.16B, v4.16B, v4.16B, #8
    ext v27.16B, v4.16B, v7.16B, #8
    ext v23.16B, v1.16B, v5.16B, #8
    smlal v20.2D, v21.2S, v7.2S
    smlal2 v18.2D, v21.4S, v3.4S
    sub v21.4S, v21.4S, v5.4S
    sub v29.4S, v3.4S, v27.4S
    sub v28.4S, v28.4S, v7.4S
    smlal2 v20.2D, v23.4S, v4.4S
    smlal2 v18.2D, v1.4S, v4.4S
    sub v26.4S, v0.4S, v23.4S
    add v30.2D, v19.2D, v20.2D
    smull2 v24.2D, v1.4S, v7.4S
    smull v25.2D, v0.2S, v4.2S
    add v31.2D, v22.2D, v18.2D
    smlsl2 v18.2D, v26.4S, v28.4S
    smlsl2 v20.2D, v21.4S, v28.4S
    smlal v24.2D, v5.2S, v7.2S
    smlal2 v25.2D, v0.4S, v3.4S
    smlsl v31.2D, v26.2S, v29.2S
    smlsl2 v18.2D, v21.4S, v29.4S
    ext v21.16B, v21.16B, v26.16B, #8
    ldp q9, q10, [x2, #64]
    ldr q11, [x2, #128]
    ext v29.16B, v29.16B, v29.16B, #8
    smull2 v28.2D, v21.4S, v28.4S
    smlal2 v24.2D, v5.4S, v4.4S
    ldp q14, q15, [x1, #96]
    smlal v25.2D, v1.2S, v3.2S
    ldp q12, q13, [x1, #64]
    smlsl v30.2D, v26.2S, v29.2S
    sub v28.2D, v24.2D, v28.2D
    ldp q16, q17, [x2, #96]
    stp q25, q31, [x0, #-288]
    stp q22, q19, [x0, #-320]
    ldr q2, [x1, #128]
    add v28.2D, v25.2D, v28.2D
    smlsl2 v30.2D, v26.4S, v29.4S
    ext v29.16B, v29.16B, v29.16B, #8
    smull2 v23.2D, v23.4S, v7.4S
    ext v31.16B, v6.16B, v6.16B, #8
    smlsl v28.2D, v21.2S, v29.2S
    smlal2 v23.2D, v5.4S, v27.4S
    smlsl2 v28.2D, v26.4S, v29.4S
    smull2 v29.2D, v5.4S, v7.4S
    smlal v23.2D, v6.2S, v8.2S
    stp q30, q28, [x0, #-256]
    ext v28.16B, v6.16B, v12.16B, #8
    smlal2 v29.2D, v31.4S, v8.4S
    smull v22.2D, v6.2S, v9.2S
    smull2 v19.2D, v12.4S, v10.4S
    ext v26.16B, v12.16B, v13.16B, #8
    add v18.2D, v18.2D, v23.2D
    ext v27.16B, v9.16B, v10.16B, #8
    smull v30.2D, v12.2S, v9.2S
    smlal v29.2D, v31.2S, v8.2S
    smull v31.2D, v31.2S, v9.2S
    smlal2 v22.2D, v6.4S, v8.4S
    sub v21.4S, v6.4S, v26.4S
    smlal2 v31.2D, v28.4S, v8.4S
    smlal v22.2D, v12.2S, v8.2S
    smlal v19.2D, v13.2S, v10.2S
    smlal v30.2D, v26.2S, v10.2S
    add v20.2D, v20.2D, v29.2D
    sub v25.4S, v8.4S, v27.4S
    sub v28.4S, v28.4S, v13.4S
    smlal2 v31.2D, v12.4S, v9.4S
    add v24.2D, v24.2D, v22.2D
    stp q18, q20, [x0, #-224]
    smlal2 v19.2D, v13.4S, v9.4S
    smlal2 v30.2D, v26.4S, v9.4S
    add v23.2D, v23.2D, v31.2D
    ext v18.16B, v9.16B, v9.16B, #8
    smull2 v26.2D, v26.4S, v10.4S
    add v22.2D, v22.2D, v19.2D
    sub v18.4S, v18.4S, v10.4S
    smlsl2 v31.2D, v28.4S, v25.4S
    smlsl v23.2D, v21.2S, v25.2S
    smlsl2 v22.2D, v21.4S, v25.4S
    add v29.2D, v29.2D, v30.2D
    stp q24, q23, [x0, #-192]
    ext v23.16B, v28.16B, v21.16B, #8
    smlsl v22.2D, v23.2S, v25.2S
    ldp w12, w13, [x0, #72]
    smlsl2 v29.2D, v23.4S, v25.4S
    smlsl2 v30.2D, v28.4S, v18.4S
    smlsl2 v31.2D, v21.4S, v18.4S
    smull v20.2D, v14.2S, v17.2S
    smlsl2 v22.2D, v23.4S, v18.4S
    ext v18.16B, v14.16B, v15.16B, #8
    smlsl v29.2D, v28.2S, v25.2S
    ext v28.16B, v15.16B, v2.16B, #8
    smlal2 v26.2D, v13.4S, v27.4S
    smlal2 v20.2D, v14.4S, v16.4S
    stp q29, q22, [x0, #-160]
    smull2 v22.2D, v15.4S, v11.4S
    smull2 v24.2D, v28.4S, v11.4S
    ext v21.16B, v17.16B, v11.16B, #8
    ldp w4, w5, [x0, #48]
    smlal v26.2D, v14.2S, v16.2S
    ext v29.16B, v16.16B, v17.16B, #8
    smull2 v27.2D, v13.4S, v10.4S
    ldp w10, w11, [x0, #56]
    ldp w14, w15, [x0, #88]
    smull2 v23.2D, v14.4S, v29.4S
    smull x19, w4, w12
    smlal v20.2D, v15.2S, v16.2S
    smlal2 v22.2D, v28.4S, v21.4S
    sub v3.4S, v3.4S, v8.4S
    smull x17, w4, w11
    add v31.2D, v31.2D, v26.2D
    smaddl x19, w5, w11, x19
    smull2 v25.2D, v18.4S, v29.4S
    smlal v27.2D, v14.2S, v29.2S
    smlal2 v24.2D, v2.4S, v21.4S
    smull x20, w4, w13
    smlal2 v23.2D, v18.4S, v16.4S
    smaddl x17, w5, w10, x17
    smlal2 v25.2D, v15.4S, v21.4S
    smlal v27.2D, v18.2S, v16.2S
    smull x21, w4, w14
    sub v21.4S, v16.4S, v21.4S
    add v19.2D, v19.2D, v20.2D
    smull x16, w4, w10
    smlal2 v23.2D, v15.4S, v17.4S
    sub v8.4S, v8.4S, v16.4S
    smull2 v16.2D, v2.4S, v11.4S
    smlal2 v22.2D, v2.4S, v17.4S
    smull x22, w4, w15
    add v30.2D, v30.2D, v27.2D
    smaddl x21, w5, w13, x21
    add v26.2D, v26.2D, v23.2D
    smlal2 v25.2D, v28.4S, v17.4S
    smaddl x20, w5, w12, x20
    sub v28.4S, v14.4S, v28.4S
    add v20.2D, v20.2D, v22.2D
    smaddl x22, w5, w14, x22
    sub v18.4S, v18.4S, v2.4S
    add v23.2D, v23.2D, v24.2D
    ldp w6, w7, [x0, #64]
    smull x23, w5, w15
    ldp x4, x5, [x0, #288]
    sub x17, x5, x17
    sub x16, x4, x16
    add v27.2D, v27.2D, v25.2D
    add v25.2D, v25.2D, v16.2D
    sub v29.4S, v29.4S, v11.4S
    stp x16, x17, [x0, #288]
    smlsl2 v23.2D, v18.4S, v21.4S
    ldp x16, x17, [x0, #384]
    smaddl x22, w6, w13, x22
    smlsl2 v20.2D, v28.4S, v21.4S
    smlsl2 v25.2D, v18.4S, v29.4S
    smaddl x20, w6, w11, x20
    sub v5.4S, v5.4S, v13.4S
    sub v7.4S, v7.4S, v10.4S
    smaddl x20, w7, w10, x20
    ldp x4, x5, [x0, #304]
    smlsl v27.2D, v28.2S, v29.2S
    sub v0.4S, v0.4S, v6.4S
    smaddl x19, w6, w10, x19
    stp q22, q24, [x0, #192]
    smlsl v26.2D, v28.2S, v21.2S
    ext v21.16B, v29.16B, v21.16B, #8
    sub v2.4S, v13.4S, v2.4S
    sub v1.4S, v1.4S, v12.4S
    sub v14.4S, v6.4S, v14.4S
    str q16, [x0, #224]
    ldp w8, w9, [x0, #80]
    sub v15.4S, v12.4S, v15.4S
    smlsl2 v23.2D, v28.4S, v29.4S
    ldp q12, q6, [x0, #-192]
    sub x20, x5, x20
    smaddl x22, w7, w12, x22
    sub v11.4S, v10.4S, v11.4S
    sub v17.4S, v9.4S, v17.4S
    sub v4.4S, v4.4S, v9.4S
    ldp q9, q10, [x0, #-160]
    add v22.2D, v19.2D, v22.2D
    smlsl2 v27.2D, v28.4S, v21.4S
    smlsl2 v20.2D, v18.4S, v21.4S
    stp q23, q25, [x0, #160]
    smaddl x21, w6, w12, x21
    sub x19, x4, x19
    ldp q18, q13, [x0, #-224]
    smull x24, w6, w15
    add v24.2D, v26.2D, v24.2D
    stp x19, x20, [x0, #304]
    add v23.2D, v31.2D, v23.2D
    smaddl x23, w6, w14, x23
    add v16.2D, v27.2D, v16.2D
    ldp x19, x20, [x0, #400]
    smaddl x21, w7, w11, x21
    ldp x4, x5, [x0, #320]
    smaddl x23, w7, w13, x23
    add v25.2D, v30.2D, v25.2D
    add v12.2D, v12.2D, v22.2D
    add v9.2D, v9.2D, v16.2D
    ext v29.16B, v14.16B, v14.16B, #8
    smlsl v20.2D, v28.2S, v21.2S
    smaddl x22, w8, w11, x22
    smaddl x24, w7, w14, x24
    smaddl x21, w8, w10, x21
    add v10.2D, v20.2D, v10.2D
    str q20, [x0, #144]
    add v13.2D, v13.2D, v25.2D
    add v18.2D, v18.2D, v23.2D
    smaddl x22, w9, w10, x22
    smlsl v12.2D, v14.2S, v17.2S
    smlsl2 v23.2D, v14.4S, v11.4S
    smaddl x24, w8, w13, x24
    ext v28.16B, v2.16B, v2.16B, #8
    add v6.2D, v6.2D, v24.2D
    ext v21.16B, v15.16B, v15.16B, #8
    sub x21, x4, x21
    smlsl v18.2D, v14.2S, v8.2S
    smaddl x23, w8, w12, x23
    smlsl v9.2D, v14.2S, v11.2S
    sub x22, x5, x22
    stp x21, x22, [x0, #320]
    ldp x21, x22, [x0, #416]
    smlsl2 v24.2D, v28.4S, v11.4S
    smlsl v23.2D, v15.2S, v11.2S
    smlsl2 v25.2D, v21.4S, v11.4S
    ldp x4, x5, [x0, #336]
    smlsl2 v9.2D, v14.4S, v17.4S
    smlsl2 v12.2D, v14.4S, v8.4S
    smlsl2 v22.2D, v15.4S, v11.4S
    smaddl x24, w9, w12, x24
    add v14.4S, v0.4S, v14.4S
    smaddl x23, w9, w11, x23
    smlsl v24.2D, v28.2S, v11.2S
    smlsl2 v10.2D, v29.4S, v11.4S
    smull x25, w7, w15
    smlsl2 v23.2D, v15.4S, v17.4S
    smlsl v9.2D, v15.2S, v17.2S
    smlsl v12.2D, v15.2S, v8.2S
    smlsl v22.2D, v2.2S, v11.2S
    sub x24, x5, x24
    sub x23, x4, x23
    ldp x4, x5, [x0, #352]
    smlsl v10.2D, v29.2S, v11.2S
    smlsl2 v16.2D, v2.4S, v11.4S
    smlsl2 v9.2D, v15.4S, v8.4S
    smlsl2 v22.2D, v2.4S, v17.4S
    smaddl x25, w8, w14, x25
    smull x26, w8, w15
    smlsl v25.2D, v21.2S, v11.2S
    add v11.4S, v7.4S, v11.4S
    smlsl v23.2D, v2.2S, v17.2S
    smlsl2 v25.2D, v28.4S, v17.4S
    smlsl2 v6.2D, v29.4S, v17.4S
    stp q24, q16, [x0, #112]
    smull x27, w9, w15
    ext v24.16B, v14.16B, v14.16B, #8
    smlsl2 v23.2D, v2.4S, v8.4S
    smaddl x25, w9, w13, x25
    smlsl2 v13.2D, v29.4S, v8.4S
    smlsl2 v20.2D, v24.4S, v11.4S
    smlsl2 v10.2D, v21.4S, v17.4S
    smlsl v27.2D, v14.2S, v11.2S
    add v15.4S, v1.4S, v15.4S
    smlsl v10.2D, v21.2S, v17.2S
    smlsl v25.2D, v28.2S, v17.2S
    sub x25, x4, x25
    smaddl x26, w9, w14, x26
    ldp x4, x28, [x0, #368]
    smlsl v6.2D, v29.2S, v17.2S
    add v17.4S, v4.4S, v17.4S
    ldp w14, w15, [x0, #40]
    smlsl2 v18.2D, v14.4S, v11.4S
    smlsl v20.2D, v24.2S, v11.2S
    smlsl v9.2D, v2.2S, v8.2S
    smlsl2 v10.2D, v28.4S, v8.4S
    smlsl2 v12.2D, v15.4S, v11.4S
    smlsl v10.2D, v28.2S, v8.2S
    ldp w8, w9, [x0, #32]
    ext v16.16B, v15.16B, v15.16B, #8
    stp q25, q22, [x0, #80]
    add v2.4S, v5.4S, v2.4S
    smlsl2 v6.2D, v21.4S, v8.4S
    smlsl v18.2D, v15.2S, v11.2S
    smlsl2 v20.2D, v16.4S, v17.4S
    smlsl v19.2D, v14.2S, v17.2S
    smlsl2 v27.2D, v14.4S, v17.4S
    stp q10, q23, [x0, #48]
    smlsl2 v9.2D, v2.4S, v11.4S
    smlsl v6.2D, v21.2S, v8.2S
    ext v22.16B, v2.16B, v2.16B, #8
    ldp q25, q23, [x0, #-256]
    smsubl x20, w8, w15, x20
    smlsl v13.2D, v29.2S, v8.2S
    ldp q10, q29, [x0, #-192]
    smlsl2 v26.2D, v24.4S, v17.4S
    sub x26, x5, x26
    smsubl x21, w9, w15, x21
    smlsl v27.2D, v15.2S, v17.2S
    smlsl2 v18.2D, v15.4S, v17.4S
    smlsl v20.2D, v16.2S, v17.2S
    smlsl2 v6.2D, v22.4S, v11.4S
    str q9, [x0, #32]
    sub x27, x4, x27
    ldp w4, w5, [x0, #0]
    ldp w6, w7, [x0, #16]
    smsubl x20, w9, w14, x20
    smlsl2 v13.2D, v16.4S, v11.4S
    ldp w10, w11, [x0, #8]
    smlsl v18.2D, v2.2S, v17.2S
    stp x21, x22, [x0, #416]
    smlsl v12.2D, v2.2S, v11.2S
    smsubl x27, w4, w14, x27
    smlsl v26.2D, v24.2S, v17.2S
    smlsl v13.2D, v16.2S, v11.2S
    smsubl x24, w4, w11, x24
    smlsl v6.2D, v22.2S, v11.2S
    add v9.4S, v3.4S, v8.4S
    smsubl x28, w4, w15, x28
    ldp w12, w13, [x0, #24]
    smlsl2 v26.2D, v16.4S, v9.4S
    smsubl x23, w4, w10, x23
    smsubl x19, w7, w15, x19
    smlsl2 v19.2D, v14.4S, v9.4S
    smlsl2 v20.2D, v22.4S, v9.4S
    smsubl x16, w5, w15, x16
    smlsl2 v27.2D, v15.4S, v9.4S
    smlsl2 v13.2D, v22.4S, v17.4S
    smsubl x17, w6, w15, x17
    ldp q8, q21, [x0, #-160]
    smlsl2 v12.2D, v2.4S, v17.4S
    smsubl x16, w6, w14, x16
    smlsl v19.2D, v15.2S, v9.2S
    smlsl2 v18.2D, v2.4S, v9.4S
    smsubl x26, w4, w13, x26
    smsubl x25, w4, w12, x25
    stp q12, q6, [x0, #0]
    smsubl x19, w8, w14, x19
    smlsl v27.2D, v2.2S, v9.2S
    add v21.2D, v23.2D, v21.2D
    smlsl v13.2D, v22.2S, v17.2S
    ext v17.16B, v0.16B, v0.16B, #8
    smlsl v26.2D, v16.2S, v9.2S
    smlsl v20.2D, v22.2S, v9.2S
    smsubl x26, w5, w12, x26
    smsubl x28, w5, w14, x28
    add v8.2D, v25.2D, v8.2D
    smsubl x27, w5, w13, x27
    add v20.2D, v20.2D, v21.2D
    smlsl2 v21.2D, v17.4S, v7.4S
    add v27.2D, v27.2D, v8.2D
    smsubl x17, w7, w14, x17
    ldp q2, q28, [x0, #-288]
    smlsl2 v30.2D, v24.4S, v9.4S
    smsubl x17, w8, w13, x17
    ldp q6, q12, [x0, #-224]
    smlsl2 v27.2D, v5.4S, v7.4S
    smsubl x24, w5, w10, x24
    smsubl x16, w7, w13, x16
    add v10.2D, v2.2D, v10.2D
    smsubl x25, w5, w11, x25
    stp x23, x24, [x0, #336]
    add v29.2D, v28.2D, v29.2D
    smlsl v8.2D, v0.2S, v7.2S
    smsubl x16, w8, w12, x16
    smlsl v30.2D, v24.2S, v9.2S
    stp q18, q13, [x0, #-32]
    ldp q13, q18, [x0, #-320]
    smsubl x25, w6, w10, x25
    smlsl2 v8.2D, v0.4S, v4.4S
    smsubl x19, w9, w13, x19
    smsubl x26, w6, w11, x26
    smsubl x27, w6, w12, x27
    stp q27, q20, [x0, #-64]
    smsubl x27, w7, w11, x27
    smlsl v21.2D, v17.2S, v7.2S
    add v19.2D, v19.2D, v10.2D
    smlsl v31.2D, v14.2S, v9.2S
    add v26.2D, v26.2D, v29.2D
    smsubl x27, w8, w10, x27
    add v12.2D, v18.2D, v12.2D
    smsubl x28, w6, w13, x28
    smsubl x26, w7, w10, x26
    smsubl x16, w9, w11, x16
    smlsl2 v29.2D, v17.4S, v4.4S
    stp x25, x26, [x0, #352]
    smsubl x17, w9, w12, x17
    smlsl2 v19.2D, v1.4S, v7.4S
    add v30.2D, v30.2D, v12.2D
    add v6.2D, v13.2D, v6.2D
    ext v13.16B, v1.16B, v1.16B, #8
    stp x19, x20, [x0, #400]
    smsubl x28, w7, w12, x28
    smsubl x28, w8, w11, x28
    smlsl v10.2D, v0.2S, v4.2S
    smlsl v8.2D, v1.2S, v4.2S
    smlsl2 v21.2D, v13.4S, v4.4S
    stp x16, x17, [x0, #384]
    smsubl x28, w9, w10, x28
    smlsl v29.2D, v17.2S, v4.2S
    add v31.2D, v31.2D, v6.2D
    smlsl v6.2D, v0.2S, v3.2S
    smlsl2 v8.2D, v1.4S, v3.4S
    smlsl2 v10.2D, v0.4S, v3.4S
    smlsl2 v12.2D, v17.4S, v3.4S
    stp x27, x28, [x0, #368]
    smlsl2 v29.2D, v13.4S, v3.4S
    smlsl v19.2D, v5.2S, v7.2S
    smlsl v8.2D, v5.2S, v3.2S
    smlsl v21.2D, v13.2S, v4.2S
    ext v18.16B, v5.16B, v5.16B, #8
    smlsl v12.2D, v17.2S, v3.2S
    smlsl v29.2D, v13.2S, v3.2S
    smlsl2 v31.2D, v0.4S, v7.4S
    smlsl v10.2D, v1.2S, v3.2S
    smlsl2 v30.2D, v13.4S, v7.4S
    smlsl2 v21.2D, v18.4S, v3.4S
    stp q6, q12, [x0, #-224]
    smlsl2 v19.2D, v5.4S, v4.4S
    smlsl2 v26.2D, v18.4S, v7.4S
    smlsl v31.2D, v1.2S, v7.2S
    stp q10, q29, [x0, #-192]
    smlsl v30.2D, v13.2S, v7.2S
    smlsl v21.2D, v18.2S, v3.2S
    smlsl v26.2D, v18.2S, v7.2S
    smlsl2 v30.2D, v18.4S, v4.4S
    smlsl2 v31.2D, v1.4S, v4.4S
    stp q8, q21, [x0, #-160]
    smlsl v30.2D, v18.2S, v4.2S
    stp q19, q26, [x0, #-96]
    smlsl v31.2D, v5.2S, v4.2S
    smlsl2 v31.2D, v5.4S, v3.4S
    stp q31, q30, [x0, #-128]
    add x25, sp, #3, lsl #12
    add x25, x25, #1424
    add x0, x0, #1376
    add x1, sp, #2624
    sub x2, x25, #1152
    // Inline .Lsingle_wk_project_joint and use the saved link register as a temporary.
    sub x3, x1, #864
    ldp q0, q1, [x1, #-864]
    ldp q9, q10, [x1, #-144]
    ldp q2, q3, [x1, #-832]
    ldp q11, q12, [x1, #-112]
    ldp q4, q5, [x1, #-800]
    ldp q13, q14, [x1, #-80]
    ldp q6, q7, [x1, #-768]
    ldp q15, q16, [x1, #-48]
    ldr q8, [x3, #128]
    ldur q17, [x1, #-16]
    addp v18.4s, v0.4s, v9.4s
    addp v19.4s, v1.4s, v10.4s
    sub x2, x1, #544
    stp q18, q19, [x2, #0]
    addp v20.4s, v2.4s, v11.4s
    addp v21.4s, v3.4s, v12.4s
    stp q20, q21, [x2, #32]
    addp v22.4s, v4.4s, v13.4s
    addp v23.4s, v5.4s, v14.4s
    stp q22, q23, [x2, #64]
    addp v24.4s, v6.4s, v15.4s
    addp v25.4s, v7.4s, v16.4s
    stp q24, q25, [x2, #96]
    addp v26.4s, v8.4s, v17.4s
    str q26, [x2, #128]
    sub x3, x0, #1488
    sub x1, x1, #400
    ldr q18, [x1, #400]
    ldr q19, [x1, #688]
    ldr q20, [x1, #1248]
    ldr q21, [x1, #1536]
    ldr q23, [x1, #2096]
    ldr q24, [x1, #2384]
    ldr q28, [x1, #2944]
    ldr q29, [x1, #3232]
    ldr q22, [x1, #3792]
    ldr q25, [x1, #4080]
    ldr q26, [x1, #4640]
    ldr q27, [x1, #4928]
    ldr q30, [x1, #5488]
    ldr q31, [x1, #5776]
    add v19.2d, v19.2d, v20.2d
    sub v20.2d, v19.2d, v23.2d
    ldr q23, [x1, #6336]
    sub v19.2d, v19.2d, v24.2d
    ldr q24, [x1, #6624]
    add v21.2d, v21.2d, v28.2d
    add v28.2d, v20.2d, v18.2d
    add v18.2d, v18.2d, v21.2d
    ldp w4, w5, [x1, #-144]
    add v29.2d, v29.2d, v22.2d
    add v22.2d, v25.2d, v21.2d
    sub v21.2d, v29.2d, v26.2d
    ldp w6, w7, [x1, #-128]
    sub v26.2d, v29.2d, v27.2d
    ldp x26, x27, [x3, #352]
    add v29.2d, v26.2d, v25.2d
    ldr q25, [x1, #720]
    ldr q27, [x1, #1280]
    ldp w8, w9, [x1, #-112]
    ldp x28, x30, [x3, #-352]
    sub v30.2d, v18.2d, v30.2d
    add x26, x26, x28
    ldr q18, [x1, #1568]
    ldp w10, w11, [x1, #-96]
    add x27, x27, x30
    add v31.2d, v31.2d, v23.2d
    add v23.2d, v19.2d, v30.2d
    str q28, [x0, #288]
    ldr q28, [x1, #2128]
    ldp w23, w24, [x1, #-136]
    sub v22.2d, v22.2d, v24.2d
    ldr q24, [x1, #2416]
    ldp w12, w13, [x1, #-80]
    add v20.2d, v20.2d, v30.2d
    add v30.2d, v21.2d, v22.2d
    smsubl x28, w4, w23, x26
    ldp w14, w15, [x1, #-64]
    add v26.2d, v26.2d, v22.2d
    ldr q22, [x1, #432]
    add v20.2d, v20.2d, v21.2d
    ldr q21, [x1, #2976]
    ldp w16, w17, [x1, #-48]
    add v26.2d, v26.2d, v19.2d
    ldr q19, [x1, #3264]
    sub v20.2d, v20.2d, v31.2d
    str q29, [x0, #1728]
    ldr q29, [x1, #3824]
    smsubl x30, w5, w23, x27
    ldp w19, w20, [x1, #-32]
    sub v26.2d, v26.2d, v31.2d
    ldr q31, [x1, #4112]
    add v25.2d, v25.2d, v27.2d
    ldr q27, [x1, #4672]
    ldp w21, w22, [x1, #-16]
    str q23, [x0, #576]
    smsubl x26, w22, w24, x26
    ldr q23, [x1, #4960]
    smsubl x30, w4, w24, x30
    sub v28.2d, v25.2d, v28.2d
    ldp w23, w24, [x1, #-120]
    sub v25.2d, v25.2d, v24.2d
    smsubl x26, w21, w23, x26
    smlal v20.2d, v0.2s, v9.2s
    add v24.2d, v28.2d, v22.2d
    smsubl x27, w22, w23, x27
    add v18.2d, v18.2d, v21.2d
    ldr q21, [x1, #5520]
    str q30, [x0, #1440]
    ldr q30, [x1, #5808]
    smsubl x26, w20, w24, x26
    smlal2 v26.2d, v0.4s, v17.4s
    add v22.2d, v22.2d, v18.2d
    smsubl x27, w21, w24, x27
    smlal v26.2d, v1.2s, v17.2s
    add v19.2d, v19.2d, v29.2d
    ldr q29, [x1, #6368]
    smlal2 v26.2d, v1.4s, v16.4s
    ldp w23, w24, [x1, #-104]
    add v18.2d, v31.2d, v18.2d
    smlal v26.2d, v2.2s, v16.2s
    smsubl x26, w19, w23, x26
    sub v27.2d, v19.2d, v27.2d
    smlal2 v26.2d, v2.4s, v15.4s
    smsubl x27, w20, w23, x27
    sub v19.2d, v19.2d, v23.2d
    ldr q23, [x1, #6656]
    add v31.2d, v19.2d, v31.2d
    smlal v26.2d, v3.2s, v15.2s
    smsubl x26, w17, w24, x26
    smlal2 v26.2d, v3.4s, v14.4s
    sub v22.2d, v22.2d, v21.2d
    str q24, [x0, #320]
    smsubl x27, w19, w24, x27
    ldr q24, [x1, #960]
    ldp w23, w24, [x1, #-88]
    add v21.2d, v25.2d, v22.2d
    smlal v26.2d, v4.2s, v14.2s
    smsubl x26, w16, w23, x26
    add v30.2d, v30.2d, v29.2d
    ldr q29, [x1, #1104]
    smlal2 v26.2d, v4.4s, v13.4s
    smsubl x27, w17, w23, x27
    smlal v26.2d, v5.2s, v13.2s
    sub v18.2d, v18.2d, v23.2d
    ldr q23, [x1, #1808]
    smlal2 v26.2d, v5.4s, v12.4s
    smsubl x26, w15, w24, x26
    smlal v26.2d, v6.2s, v12.2s
    add v28.2d, v28.2d, v22.2d
    ldr q22, [x1, #1952]
    smsubl x27, w16, w24, x27
    smlal2 v26.2d, v6.4s, v11.4s
    add v19.2d, v19.2d, v18.2d
    add v18.2d, v27.2d, v18.2d
    str q31, [x0, #1760]
    ldr q31, [x1, #2656]
    ldp w23, w24, [x1, #-72]
    add v28.2d, v28.2d, v27.2d
    ldr q27, [x1, #2800]
    smlal v26.2d, v7.2s, v11.2s
    add v19.2d, v19.2d, v25.2d
    ldr q25, [x1, #3504]
    smlal2 v26.2d, v7.4s, v10.4s
    smsubl x26, w14, w23, x26
    sub v28.2d, v28.2d, v30.2d
    str q21, [x0, #608]
    ldr q21, [x1, #3648]
    sub v19.2d, v19.2d, v30.2d
    ldr q30, [x1, #4352]
    smsubl x27, w15, w23, x27
    smlal v26.2d, v8.2s, v10.2s
    add v29.2d, v29.2d, v23.2d
    ldr q23, [x1, #4496]
    smsubl x26, w13, w24, x26
    smsubl x27, w14, w24, x27
    smlal2 v26.2d, v8.4s, v9.4s
    sub v31.2d, v29.2d, v31.2d
    ldp w23, w24, [x1, #-56]
    sub v29.2d, v29.2d, v27.2d
    ldr q27, [x1, #5200]
    str q18, [x0, #1472]
    ldr q18, [x1, #5344]
    smsubl x26, w12, w23, x26
    smlal v28.2d, v0.2s, v10.2s
    smsubl x27, w13, w23, x27
    add v22.2d, v22.2d, v25.2d
    add v25.2d, v31.2d, v24.2d
    str q20, [x0, #864]
    ldr q20, [x1, #6048]
    smsubl x26, w11, w24, x26
    smlal2 v28.2d, v0.4s, v9.4s
    add v24.2d, v24.2d, v22.2d
    str q26, [x0, #1152]
    ldr q26, [x1, #7040]
    smlal v28.2d, v1.2s, v9.2s
    add v21.2d, v21.2d, v30.2d
    smsubl x27, w12, w24, x27
    smlal2 v19.2d, v1.4s, v17.4s
    ldp w23, w24, [x1, #-40]
    add v22.2d, v23.2d, v22.2d
    smlal v19.2d, v2.2s, v17.2s
    smsubl x26, w10, w23, x26
    sub v30.2d, v21.2d, v27.2d
    sub v27.2d, v21.2d, v18.2d
    smsubl x27, w11, w23, x27
    smlal2 v19.2d, v2.4s, v16.4s
    add v21.2d, v27.2d, v23.2d
    smsubl x26, w9, w24, x26
    smlal v19.2d, v3.2s, v16.2s
    sub v18.2d, v24.2d, v20.2d
    str q25, [x0, #2448]
    smlal2 v19.2d, v3.4s, v15.4s
    add v23.2d, v29.2d, v18.2d
    smsubl x27, w10, w24, x27
    ldr q20, [x1, #1600]
    ldp w23, w24, [x1, #-24]
    smlal v19.2d, v4.2s, v15.2s
    sub v25.2d, v22.2d, v26.2d
    ldr q24, [x1, #1312]
    smlal2 v19.2d, v4.4s, v14.4s
    smsubl x26, w8, w23, x26
    add v22.2d, v30.2d, v25.2d
    smlal v19.2d, v5.2s, v14.2s
    smsubl x27, w9, w23, x27
    add v26.2d, v31.2d, v18.2d
    smlal2 v19.2d, v5.4s, v13.4s
    smsubl x26, w7, w24, x26
    add v31.2d, v27.2d, v25.2d
    add v18.2d, v26.2d, v30.2d
    smlal v19.2d, v6.2s, v13.2s
    ldr q27, [x1, #2160]
    smsubl x27, w8, w24, x27
    add v25.2d, v31.2d, v29.2d
    ldr q26, [x1, #2448]
    smlal2 v19.2d, v6.4s, v12.4s
    str q21, [x0, #3168]
    ldp w23, w24, [x1, #-8]
    smlal v19.2d, v7.2s, v12.2s
    ldr q30, [x1, #752]
    ldr q31, [x1, #3296]
    ldr q29, [x1, #3856]
    ldr q21, [x1, #4144]
    str q23, [x0, #2592]
    smsubl x26, w6, w23, x26
    ldr q23, [x1, #464]
    smlal2 v19.2d, v7.4s, v11.4s
    smsubl x27, w7, w23, x27
    smsubl x26, w5, w24, x26
    smlal v19.2d, v8.2s, v11.2s
    smlal2 v19.2d, v8.4s, v10.4s
    add v30.2d, v30.2d, v24.2d
    ldr q24, [x1, #3008]
    smsubl x27, w6, w24, x27
    sub v27.2d, v30.2d, v27.2d
    sub v30.2d, v30.2d, v26.2d
    ldr q26, [x1, #4704]
    str q22, [x0, #3024]
    ldr q22, [x1, #4992]
    add v20.2d, v20.2d, v24.2d
    fmov d24, x28
    mov v24.d[1], x30
    sub v18.2d, v18.2d, v24.2d
    ldr q24, [x1, #5552]
    str q28, [x0, #896]
    ldr q28, [x1, #5840]
    add v31.2d, v31.2d, v29.2d
    ldr q29, [x1, #6400]
    str q19, [x0, #1184]
    ldr q19, [x1, #6688]
    sub v26.2d, v31.2d, v26.2d
    sub v31.2d, v31.2d, v22.2d
    fmov d22, x26
    mov v22.d[1], x27
    sub v25.2d, v25.2d, v22.2d
    add v22.2d, v27.2d, v23.2d
    add v23.2d, v23.2d, v20.2d
    add v20.2d, v21.2d, v20.2d
    str q18, [x0, #2736]
    ldr q18, [x1, #784]
    ldp x28, x30, [x3, #-336]
    add v21.2d, v31.2d, v21.2d
    sub v23.2d, v23.2d, v24.2d
    ldr q24, [x1, #1344]
    ldp x26, x27, [x3, #368]
    add x26, x26, x28
    add v28.2d, v28.2d, v29.2d
    ldr q29, [x1, #1632]
    str q25, [x0, #2880]
    add v25.2d, v30.2d, v23.2d
    add x27, x27, x30
    sub v20.2d, v20.2d, v19.2d
    ldr q19, [x1, #2192]
    str q22, [x0, #352]
    ldr q22, [x1, #2480]
    smsubl x28, w8, w23, x26
    add v27.2d, v27.2d, v23.2d
    add v23.2d, v26.2d, v20.2d
    add v31.2d, v31.2d, v20.2d
    ldr q20, [x1, #496]
    smsubl x30, w9, w23, x27
    add v27.2d, v27.2d, v26.2d
    ldr q26, [x1, #3040]
    add v31.2d, v31.2d, v30.2d
    ldr q30, [x1, #3328]
    sub v27.2d, v27.2d, v28.2d
    smsubl x28, w7, w24, x28
    str q21, [x0, #1792]
    ldr q21, [x1, #3888]
    sub v31.2d, v31.2d, v28.2d
    ldr q28, [x1, #4176]
    add v24.2d, v18.2d, v24.2d
    ldr q18, [x1, #4736]
    str q25, [x0, #640]
    ldr q25, [x1, #5024]
    smsubl x30, w8, w24, x30
    ldp w23, w24, [x1, #-24]
    sub v19.2d, v24.2d, v19.2d
    smsubl x28, w10, w23, x28
    sub v22.2d, v24.2d, v22.2d
    smlal v27.2d, v0.2s, v11.2s
    smsubl x30, w11, w23, x30
    add v24.2d, v19.2d, v20.2d
    add v29.2d, v29.2d, v26.2d
    ldr q26, [x1, #5584]
    str q23, [x0, #1504]
    smsubl x28, w9, w24, x28
    ldr q23, [x1, #5872]
    smsubl x30, w10, w24, x30
    smlal2 v27.2d, v0.4s, v10.4s
    add v20.2d, v20.2d, v29.2d
    smlal v27.2d, v1.2s, v10.2s
    add v30.2d, v30.2d, v21.2d
    ldr q21, [x1, #6432]
    ldp w23, w24, [x1, #-40]
    smlal2 v27.2d, v1.4s, v9.4s
    smsubl x28, w12, w23, x28
    add v29.2d, v28.2d, v29.2d
    smlal v27.2d, v2.2s, v9.2s
    smsubl x30, w13, w23, x30
    sub v18.2d, v30.2d, v18.2d
    smlal2 v31.2d, v2.4s, v17.4s
    smsubl x28, w11, w24, x28
    sub v30.2d, v30.2d, v25.2d
    ldr q25, [x1, #6720]
    add v28.2d, v30.2d, v28.2d
    smsubl x30, w12, w24, x30
    smlal v31.2d, v3.2s, v17.2s
    str q24, [x0, #384]
    smlal2 v31.2d, v3.4s, v16.4s
    sub v24.2d, v20.2d, v26.2d
    ldp w23, w24, [x1, #-56]
    smsubl x28, w14, w23, x28
    add v20.2d, v22.2d, v24.2d
    ldr q26, [x1, #976]
    smlal v31.2d, v4.2s, v16.2s
    smsubl x30, w15, w23, x30
    add v23.2d, v23.2d, v21.2d
    ldr q21, [x1, #1120]
    smlal2 v31.2d, v4.4s, v15.4s
    smlal v31.2d, v5.2s, v15.2s
    smsubl x28, w13, w24, x28
    smlal2 v31.2d, v5.4s, v14.4s
    sub v29.2d, v29.2d, v25.2d
    ldr q25, [x1, #1824]
    smsubl x30, w14, w24, x30
    smlal v31.2d, v6.2s, v14.2s
    add v19.2d, v19.2d, v24.2d
    ldr q24, [x1, #1968]
    smlal2 v31.2d, v6.4s, v13.4s
    ldp w23, w24, [x1, #-72]
    add v30.2d, v30.2d, v29.2d
    add v29.2d, v18.2d, v29.2d
    str q28, [x0, #1824]
    ldr q28, [x1, #2672]
    add v19.2d, v19.2d, v18.2d
    ldr q18, [x1, #2816]
    smlal v31.2d, v7.2s, v13.2s
    smsubl x28, w16, w23, x28
    smlal2 v31.2d, v7.4s, v12.4s
    add v30.2d, v30.2d, v22.2d
    ldr q22, [x1, #3520]
    sub v19.2d, v19.2d, v23.2d
    str q20, [x0, #672]
    ldr q20, [x1, #3664]
    sub v30.2d, v30.2d, v23.2d
    ldr q23, [x1, #4368]
    smsubl x30, w17, w23, x30
    smlal v31.2d, v8.2s, v12.2s
    smsubl x28, w15, w24, x28
    add v21.2d, v21.2d, v25.2d
    ldr q25, [x1, #4512]
    smsubl x30, w16, w24, x30
    smlal2 v31.2d, v8.4s, v11.4s
    sub v28.2d, v21.2d, v28.2d
    ldp w23, w24, [x1, #-88]
    smsubl x28, w19, w23, x28
    sub v21.2d, v21.2d, v18.2d
    ldr q18, [x1, #5216]
    str q29, [x0, #1536]
    ldr q29, [x1, #5360]
    smsubl x30, w20, w23, x30
    smlal v19.2d, v0.2s, v12.2s
    add v24.2d, v24.2d, v22.2d
    add v22.2d, v28.2d, v26.2d
    smsubl x28, w17, w24, x28
    str q27, [x0, #928]
    ldr q27, [x1, #6064]
    add v26.2d, v26.2d, v24.2d
    smlal2 v19.2d, v0.4s, v11.4s
    smsubl x30, w19, w24, x30
    str q31, [x0, #1216]
    ldr q31, [x1, #7056]
    smlal v19.2d, v1.2s, v11.2s
    add v20.2d, v20.2d, v23.2d
    smlal2 v19.2d, v1.4s, v10.4s
    ldp w23, w24, [x1, #-104]
    add v23.2d, v25.2d, v24.2d
    smsubl x28, w21, w23, x28
    smlal v19.2d, v2.2s, v10.2s
    sub v24.2d, v20.2d, v18.2d
    smlal2 v19.2d, v2.4s, v9.4s
    smsubl x30, w22, w23, x30
    sub v18.2d, v20.2d, v29.2d
    smsubl x28, w20, w24, x28
    add v20.2d, v18.2d, v25.2d
    smlal v19.2d, v3.2s, v9.2s
    sub v29.2d, v26.2d, v27.2d
    smlal2 v30.2d, v3.4s, v17.4s
    smsubl x30, w21, w24, x30
    add v25.2d, v21.2d, v29.2d
    ldr q26, [x1, #1664]
    str q22, [x0, #2464]
    smlal v30.2d, v4.2s, v17.2s
    ldp w23, w24, [x1, #-120]
    sub v27.2d, v23.2d, v31.2d
    ldr q22, [x1, #1376]
    smlal2 v30.2d, v4.4s, v16.4s
    smsubl x26, w4, w23, x26
    add v23.2d, v24.2d, v27.2d
    smlal v30.2d, v5.2s, v16.2s
    smsubl x27, w5, w23, x27
    add v29.2d, v28.2d, v29.2d
    smlal2 v30.2d, v5.4s, v15.4s
    ldr q31, [x1, #816]
    smsubl x28, w22, w24, x28
    add v28.2d, v18.2d, v27.2d
    smlal v30.2d, v6.2s, v15.2s
    add v18.2d, v29.2d, v24.2d
    ldr q29, [x1, #3360]
    smsubl x27, w4, w24, x27
    add v27.2d, v28.2d, v21.2d
    smlal2 v30.2d, v6.4s, v14.4s
    ldr q24, [x1, #2224]
    ldr q28, [x1, #2512]
    str q20, [x0, #3184]
    smlal v30.2d, v7.2s, v14.2s
    ldp w23, w24, [x1, #-136]
    ldr q21, [x1, #3920]
    ldr q20, [x1, #4208]
    smsubl x26, w6, w23, x26
    str q25, [x0, #2608]
    ldr q25, [x1, #528]
    smlal2 v30.2d, v7.4s, v13.4s
    smlal v30.2d, v8.2s, v13.2s
    add v31.2d, v31.2d, v22.2d
    ldr q22, [x1, #3072]
    smsubl x27, w7, w23, x27
    smlal2 v30.2d, v8.4s, v12.4s
    smsubl x26, w5, w24, x26
    sub v24.2d, v31.2d, v24.2d
    smsubl x27, w6, w24, x27
    sub v31.2d, v31.2d, v28.2d
    ldr q28, [x1, #4768]
    str q23, [x0, #3040]
    ldr q23, [x1, #5056]
    add v26.2d, v26.2d, v22.2d
    fmov d22, x28
    mov v22.d[1], x30
    sub v27.2d, v27.2d, v22.2d
    ldr q22, [x1, #5616]
    str q19, [x0, #960]
    ldr q19, [x1, #5904]
    add v29.2d, v29.2d, v21.2d
    ldr q21, [x1, #6464]
    str q30, [x0, #1248]
    ldr q30, [x1, #6752]
    sub v28.2d, v29.2d, v28.2d
    sub v29.2d, v29.2d, v23.2d
    fmov d23, x26
    mov v23.d[1], x27
    str q27, [x0, #2896]
    add v27.2d, v24.2d, v25.2d
    add v25.2d, v25.2d, v26.2d
    add v26.2d, v20.2d, v26.2d
    add v20.2d, v29.2d, v20.2d
    sub v18.2d, v18.2d, v23.2d
    ldr q23, [x1, #848]
    ldp x28, x30, [x3, #-320]
    sub v22.2d, v25.2d, v22.2d
    ldr q25, [x1, #1408]
    str q27, [x0, #416]
    ldr q27, [x1, #1696]
    ldp x26, x27, [x3, #384]
    add v19.2d, v19.2d, v21.2d
    add v21.2d, v31.2d, v22.2d
    add x26, x26, x28
    add x27, x27, x30
    sub v26.2d, v26.2d, v30.2d
    ldr q30, [x1, #2256]
    str q18, [x0, #2752]
    ldr q18, [x1, #2544]
    smsubl x28, w8, w23, x26
    add v24.2d, v24.2d, v22.2d
    add v22.2d, v28.2d, v26.2d
    add v29.2d, v29.2d, v26.2d
    ldr q26, [x1, #560]
    smsubl x30, w9, w23, x27
    add v24.2d, v24.2d, v28.2d
    ldr q28, [x1, #3104]
    add v29.2d, v29.2d, v31.2d
    ldr q31, [x1, #3392]
    sub v24.2d, v24.2d, v19.2d
    smsubl x28, w7, w24, x28
    str q20, [x0, #1856]
    ldr q20, [x1, #3952]
    sub v29.2d, v29.2d, v19.2d
    ldr q19, [x1, #4240]
    add v23.2d, v23.2d, v25.2d
    ldr q25, [x1, #4800]
    str q21, [x0, #704]
    ldr q21, [x1, #5088]
    smsubl x30, w8, w24, x30
    ldp w23, w24, [x1, #-120]
    sub v30.2d, v23.2d, v30.2d
    smsubl x28, w6, w23, x28
    sub v23.2d, v23.2d, v18.2d
    smlal v24.2d, v0.2s, v13.2s
    smsubl x30, w7, w23, x30
    add v18.2d, v30.2d, v26.2d
    add v27.2d, v27.2d, v28.2d
    ldr q28, [x1, #5648]
    str q22, [x0, #1568]
    smsubl x28, w5, w24, x28
    ldr q22, [x1, #5936]
    smsubl x30, w6, w24, x30
    smlal2 v24.2d, v0.4s, v12.4s
    add v26.2d, v26.2d, v27.2d
    smlal v24.2d, v1.2s, v12.2s
    add v20.2d, v31.2d, v20.2d
    ldr q31, [x1, #6496]
    ldp w23, w24, [x1, #-104]
    smlal2 v24.2d, v1.4s, v11.4s
    smsubl x28, w4, w23, x28
    add v27.2d, v19.2d, v27.2d
    smlal v24.2d, v2.2s, v11.2s
    smsubl x30, w5, w23, x30
    sub v25.2d, v20.2d, v25.2d
    smlal2 v24.2d, v2.4s, v10.4s
    smsubl x26, w22, w24, x26
    sub v20.2d, v20.2d, v21.2d
    ldr q21, [x1, #6784]
    add v19.2d, v20.2d, v19.2d
    smsubl x30, w4, w24, x30
    smlal v24.2d, v3.2s, v10.2s
    str q18, [x0, #448]
    smlal2 v24.2d, v3.4s, v9.4s
    sub v18.2d, v26.2d, v28.2d
    ldp w23, w24, [x1, #-88]
    smsubl x26, w21, w23, x26
    add v26.2d, v23.2d, v18.2d
    ldr q28, [x1, #992]
    smlal v24.2d, v4.2s, v9.2s
    smsubl x27, w22, w23, x27
    add v22.2d, v22.2d, v31.2d
    ldr q31, [x1, #1136]
    smlal2 v29.2d, v4.4s, v17.4s
    smlal v29.2d, v5.2s, v17.2s
    smsubl x26, w20, w24, x26
    smlal2 v29.2d, v5.4s, v16.4s
    sub v27.2d, v27.2d, v21.2d
    ldr q21, [x1, #1840]
    smsubl x27, w21, w24, x27
    smlal v29.2d, v6.2s, v16.2s
    add v30.2d, v30.2d, v18.2d
    ldr q18, [x1, #1984]
    smlal2 v29.2d, v6.4s, v15.4s
    ldp w23, w24, [x1, #-72]
    add v20.2d, v20.2d, v27.2d
    add v27.2d, v25.2d, v27.2d
    str q19, [x0, #1888]
    ldr q19, [x1, #2688]
    add v30.2d, v30.2d, v25.2d
    ldr q25, [x1, #2832]
    smlal v29.2d, v7.2s, v15.2s
    smsubl x26, w19, w23, x26
    smlal2 v29.2d, v7.4s, v14.4s
    add v20.2d, v20.2d, v23.2d
    ldr q23, [x1, #3536]
    sub v30.2d, v30.2d, v22.2d
    str q26, [x0, #736]
    ldr q26, [x1, #3680]
    sub v20.2d, v20.2d, v22.2d
    ldr q22, [x1, #4384]
    smsubl x27, w20, w23, x27
    smlal v29.2d, v8.2s, v14.2s
    smsubl x26, w17, w24, x26
    add v31.2d, v31.2d, v21.2d
    ldr q21, [x1, #4528]
    smsubl x27, w19, w24, x27
    smlal2 v29.2d, v8.4s, v13.4s
    sub v19.2d, v31.2d, v19.2d
    ldp w23, w24, [x1, #-56]
    smsubl x26, w16, w23, x26
    sub v31.2d, v31.2d, v25.2d
    ldr q25, [x1, #5232]
    str q27, [x0, #1600]
    ldr q27, [x1, #5376]
    smsubl x27, w17, w23, x27
    smlal v30.2d, v0.2s, v14.2s
    add v18.2d, v18.2d, v23.2d
    add v23.2d, v19.2d, v28.2d
    smsubl x26, w15, w24, x26
    str q24, [x0, #992]
    ldr q24, [x1, #6080]
    add v28.2d, v28.2d, v18.2d
    smlal2 v30.2d, v0.4s, v13.4s
    smsubl x27, w16, w24, x27
    str q29, [x0, #1280]
    ldr q29, [x1, #7072]
    smlal v30.2d, v1.2s, v13.2s
    add v26.2d, v26.2d, v22.2d
    smlal2 v30.2d, v1.4s, v12.4s
    ldp w23, w24, [x1, #-40]
    add v22.2d, v21.2d, v18.2d
    smsubl x26, w14, w23, x26
    smlal v30.2d, v2.2s, v12.2s
    sub v18.2d, v26.2d, v25.2d
    smlal2 v30.2d, v2.4s, v11.4s
    smsubl x27, w15, w23, x27
    sub v25.2d, v26.2d, v27.2d
    smsubl x26, w13, w24, x26
    add v26.2d, v25.2d, v21.2d
    smlal v30.2d, v3.2s, v11.2s
    sub v27.2d, v28.2d, v24.2d
    smlal2 v30.2d, v3.4s, v10.4s
    smsubl x27, w14, w24, x27
    add v21.2d, v31.2d, v27.2d
    ldr q28, [x1, #1728]
    str q23, [x0, #2480]
    smlal v30.2d, v4.2s, v10.2s
    ldp w23, w24, [x1, #-24]
    sub v24.2d, v22.2d, v29.2d
    ldr q23, [x1, #1440]
    smlal2 v30.2d, v4.4s, v9.4s
    smsubl x26, w12, w23, x26
    add v22.2d, v18.2d, v24.2d
    smlal v30.2d, v5.2s, v9.2s
    smsubl x27, w13, w23, x27
    add v29.2d, v19.2d, v27.2d
    smlal2 v20.2d, v5.4s, v17.4s
    smsubl x26, w11, w24, x26
    add v19.2d, v25.2d, v24.2d
    add v27.2d, v29.2d, v18.2d
    smlal v20.2d, v6.2s, v17.2s
    ldr q25, [x1, #2288]
    smsubl x27, w12, w24, x27
    add v29.2d, v19.2d, v31.2d
    ldr q24, [x1, #2576]
    smlal2 v20.2d, v6.4s, v16.4s
    str q26, [x0, #3200]
    ldp w23, w24, [x1, #-8]
    smlal v20.2d, v7.2s, v16.2s
    ldr q19, [x1, #880]
    ldr q31, [x1, #3424]
    ldr q18, [x1, #3984]
    ldr q26, [x1, #4272]
    str q21, [x0, #2624]
    smsubl x26, w10, w23, x26
    ldr q21, [x1, #592]
    smlal2 v20.2d, v7.4s, v15.4s
    smsubl x27, w11, w23, x27
    smsubl x26, w9, w24, x26
    smlal v20.2d, v8.2s, v15.2s
    smlal2 v20.2d, v8.4s, v14.4s
    add v19.2d, v19.2d, v23.2d
    ldr q23, [x1, #3136]
    smsubl x27, w10, w24, x27
    sub v25.2d, v19.2d, v25.2d
    sub v19.2d, v19.2d, v24.2d
    ldr q24, [x1, #4832]
    str q22, [x0, #3056]
    ldr q22, [x1, #5120]
    add v28.2d, v28.2d, v23.2d
    fmov d23, x28
    mov v23.d[1], x30
    sub v27.2d, v27.2d, v23.2d
    ldr q23, [x1, #5680]
    str q30, [x0, #1024]
    ldr q30, [x1, #5968]
    add v31.2d, v31.2d, v18.2d
    ldr q18, [x1, #6528]
    str q20, [x0, #1312]
    ldr q20, [x1, #6816]
    sub v24.2d, v31.2d, v24.2d
    sub v31.2d, v31.2d, v22.2d
    fmov d22, x26
    mov v22.d[1], x27
    sub v29.2d, v29.2d, v22.2d
    add v22.2d, v25.2d, v21.2d
    add v21.2d, v21.2d, v28.2d
    add v28.2d, v26.2d, v28.2d
    str q27, [x0, #2768]
    ldr q27, [x1, #912]
    ldp x28, x30, [x3, #-304]
    add v26.2d, v31.2d, v26.2d
    sub v21.2d, v21.2d, v23.2d
    ldr q23, [x1, #1472]
    ldp x26, x27, [x3, #400]
    add x26, x26, x28
    add v30.2d, v30.2d, v18.2d
    ldr q18, [x1, #1760]
    str q29, [x0, #2912]
    add v29.2d, v19.2d, v21.2d
    add x27, x27, x30
    sub v28.2d, v28.2d, v20.2d
    ldr q20, [x1, #2320]
    str q22, [x0, #480]
    ldr q22, [x1, #2608]
    smsubl x28, w12, w23, x26
    add v25.2d, v25.2d, v21.2d
    add v21.2d, v24.2d, v28.2d
    add v31.2d, v31.2d, v28.2d
    ldr q28, [x1, #624]
    smsubl x30, w13, w23, x27
    add v25.2d, v25.2d, v24.2d
    ldr q24, [x1, #3168]
    add v31.2d, v31.2d, v19.2d
    ldr q19, [x1, #3456]
    sub v25.2d, v25.2d, v30.2d
    smsubl x28, w11, w24, x28
    str q26, [x0, #1920]
    ldr q26, [x1, #4016]
    sub v31.2d, v31.2d, v30.2d
    ldr q30, [x1, #4304]
    add v27.2d, v27.2d, v23.2d
    ldr q23, [x1, #4864]
    str q29, [x0, #768]
    ldr q29, [x1, #5152]
    smsubl x30, w12, w24, x30
    ldp w23, w24, [x1, #-24]
    sub v20.2d, v27.2d, v20.2d
    smsubl x28, w14, w23, x28
    sub v27.2d, v27.2d, v22.2d
    smlal v25.2d, v0.2s, v15.2s
    smsubl x30, w15, w23, x30
    add v22.2d, v20.2d, v28.2d
    add v18.2d, v18.2d, v24.2d
    ldr q24, [x1, #5712]
    str q21, [x0, #1632]
    smsubl x28, w13, w24, x28
    ldr q21, [x1, #6000]
    smsubl x30, w14, w24, x30
    smlal2 v25.2d, v0.4s, v14.4s
    add v28.2d, v28.2d, v18.2d
    smlal v25.2d, v1.2s, v14.2s
    add v19.2d, v19.2d, v26.2d
    ldr q26, [x1, #6560]
    ldp w23, w24, [x1, #-40]
    smlal2 v25.2d, v1.4s, v13.4s
    smsubl x28, w16, w23, x28
    add v18.2d, v30.2d, v18.2d
    smlal v25.2d, v2.2s, v13.2s
    smsubl x30, w17, w23, x30
    sub v23.2d, v19.2d, v23.2d
    smlal2 v25.2d, v2.4s, v12.4s
    smsubl x28, w15, w24, x28
    sub v19.2d, v19.2d, v29.2d
    ldr q29, [x1, #6848]
    add v30.2d, v19.2d, v30.2d
    smsubl x30, w16, w24, x30
    smlal v25.2d, v3.2s, v12.2s
    str q22, [x0, #512]
    smlal2 v25.2d, v3.4s, v11.4s
    sub v22.2d, v28.2d, v24.2d
    ldp w23, w24, [x1, #-56]
    smsubl x28, w19, w23, x28
    add v28.2d, v27.2d, v22.2d
    ldr q24, [x1, #1008]
    smlal v25.2d, v4.2s, v11.2s
    smsubl x30, w20, w23, x30
    add v21.2d, v21.2d, v26.2d
    ldr q26, [x1, #1152]
    smlal2 v25.2d, v4.4s, v10.4s
    smlal v25.2d, v5.2s, v10.2s
    smsubl x28, w17, w24, x28
    smlal2 v25.2d, v5.4s, v9.4s
    sub v18.2d, v18.2d, v29.2d
    ldr q29, [x1, #1856]
    smsubl x30, w19, w24, x30
    smlal v25.2d, v6.2s, v9.2s
    add v20.2d, v20.2d, v22.2d
    ldr q22, [x1, #2000]
    smlal2 v31.2d, v6.4s, v17.4s
    ldp w23, w24, [x1, #-72]
    add v19.2d, v19.2d, v18.2d
    add v18.2d, v23.2d, v18.2d
    str q30, [x0, #1952]
    ldr q30, [x1, #2704]
    add v20.2d, v20.2d, v23.2d
    ldr q23, [x1, #2848]
    smlal v31.2d, v7.2s, v17.2s
    smsubl x28, w21, w23, x28
    smlal2 v31.2d, v7.4s, v16.4s
    add v19.2d, v19.2d, v27.2d
    ldr q27, [x1, #3552]
    sub v20.2d, v20.2d, v21.2d
    str q28, [x0, #800]
    ldr q28, [x1, #3696]
    sub v19.2d, v19.2d, v21.2d
    ldr q21, [x1, #4400]
    smsubl x30, w22, w23, x30
    smlal v31.2d, v8.2s, v16.2s
    smsubl x28, w20, w24, x28
    add v26.2d, v26.2d, v29.2d
    ldr q29, [x1, #4544]
    smsubl x30, w21, w24, x30
    smlal2 v31.2d, v8.4s, v15.4s
    sub v30.2d, v26.2d, v30.2d
    ldp w23, w24, [x1, #-88]
    smsubl x26, w4, w23, x26
    sub v26.2d, v26.2d, v23.2d
    ldr q23, [x1, #5248]
    str q18, [x0, #1664]
    ldr q18, [x1, #5392]
    smsubl x27, w5, w23, x27
    smlal v20.2d, v0.2s, v16.2s
    add v22.2d, v22.2d, v27.2d
    add v27.2d, v30.2d, v24.2d
    smsubl x28, w22, w24, x28
    str q25, [x0, #1056]
    ldr q25, [x1, #6096]
    add v24.2d, v24.2d, v22.2d
    smlal2 v20.2d, v0.4s, v15.4s
    smsubl x27, w4, w24, x27
    str q31, [x0, #1344]
    ldr q31, [x1, #7088]
    smlal v20.2d, v1.2s, v15.2s
    add v28.2d, v28.2d, v21.2d
    smlal2 v20.2d, v1.4s, v14.4s
    ldp w23, w24, [x1, #-104]
    add v21.2d, v29.2d, v22.2d
    smsubl x26, w6, w23, x26
    smlal v20.2d, v2.2s, v14.2s
    sub v22.2d, v28.2d, v23.2d
    smlal2 v20.2d, v2.4s, v13.4s
    smsubl x27, w7, w23, x27
    sub v28.2d, v28.2d, v18.2d
    smsubl x26, w5, w24, x26
    add v29.2d, v28.2d, v29.2d
    smlal v20.2d, v3.2s, v13.2s
    sub v23.2d, v24.2d, v25.2d
    smlal2 v20.2d, v3.4s, v12.4s
    smsubl x27, w6, w24, x27
    add v18.2d, v26.2d, v23.2d
    ldr q24, [x1, #1792]
    str q27, [x0, #2496]
    smlal v20.2d, v4.2s, v12.2s
    ldp w23, w24, [x1, #-120]
    sub v25.2d, v21.2d, v31.2d
    ldr q27, [x1, #1504]
    smlal2 v20.2d, v4.4s, v11.4s
    smsubl x26, w8, w23, x26
    add v21.2d, v22.2d, v25.2d
    smlal v20.2d, v5.2s, v11.2s
    smsubl x27, w9, w23, x27
    add v31.2d, v30.2d, v23.2d
    smlal2 v20.2d, v5.4s, v10.4s
    ldr q30, [x1, #944]
    smsubl x26, w7, w24, x26
    add v23.2d, v28.2d, v25.2d
    smlal v20.2d, v6.2s, v10.2s
    add v28.2d, v31.2d, v22.2d
    ldr q25, [x1, #3488]
    smsubl x27, w8, w24, x27
    add v31.2d, v23.2d, v26.2d
    smlal2 v20.2d, v6.4s, v9.4s
    ldr q22, [x1, #2352]
    ldr q23, [x1, #2640]
    str q29, [x0, #3216]
    smlal v20.2d, v7.2s, v9.2s
    ldp w23, w24, [x1, #-136]
    ldr q26, [x1, #4048]
    ldr q29, [x1, #4336]
    smsubl x26, w10, w23, x26
    str q18, [x0, #2640]
    ldr q18, [x1, #656]
    smlal2 v19.2d, v7.4s, v17.4s
    smlal v19.2d, v8.2s, v17.2s
    add v30.2d, v30.2d, v27.2d
    ldr q27, [x1, #3200]
    smsubl x27, w11, w23, x27
    smlal2 v19.2d, v8.4s, v16.4s
    smsubl x26, w9, w24, x26
    sub v22.2d, v30.2d, v22.2d
    smsubl x27, w10, w24, x27
    sub v30.2d, v30.2d, v23.2d
    ldr q23, [x1, #4896]
    str q21, [x0, #3072]
    ldr q21, [x1, #5184]
    add v24.2d, v24.2d, v27.2d
    fmov d27, x28
    mov v27.d[1], x30
    sub v31.2d, v31.2d, v27.2d
    ldr q27, [x1, #5744]
    str q20, [x0, #1088]
    ldr q20, [x1, #6032]
    add v25.2d, v25.2d, v26.2d
    ldr q26, [x1, #6592]
    str q19, [x0, #1376]
    ldr q19, [x1, #6880]
    sub v23.2d, v25.2d, v23.2d
    sub v25.2d, v25.2d, v21.2d
    fmov d21, x26
    mov v21.d[1], x27
    str q31, [x0, #2928]
    add v31.2d, v22.2d, v18.2d
    add v18.2d, v18.2d, v24.2d
    add v24.2d, v29.2d, v24.2d
    add v29.2d, v25.2d, v29.2d
    sub v28.2d, v28.2d, v21.2d
    ldr q21, [x1, #704]
    ldp x28, x30, [x3, #-288]
    sub v18.2d, v18.2d, v27.2d
    ldr q27, [x1, #1264]
    str q31, [x0, #544]
    ldr q31, [x1, #1552]
    ldp x26, x27, [x3, #416]
    add v20.2d, v20.2d, v26.2d
    add v26.2d, v30.2d, v18.2d
    add x26, x26, x28
    sub v24.2d, v24.2d, v19.2d
    ldr q19, [x1, #2112]
    add x27, x27, x30
    str q28, [x0, #2784]
    ldr q28, [x1, #2400]
    add v22.2d, v22.2d, v18.2d
    add v18.2d, v23.2d, v24.2d
    smsubl x28, w12, w23, x26
    add v25.2d, v25.2d, v24.2d
    ldr q24, [x1, #416]
    add v22.2d, v22.2d, v23.2d
    ldr q23, [x1, #2960]
    smsubl x30, w13, w23, x27
    add v25.2d, v25.2d, v30.2d
    ldr q30, [x1, #3248]
    sub v22.2d, v22.2d, v20.2d
    str q29, [x0, #1984]
    ldr q29, [x1, #3808]
    sub v25.2d, v25.2d, v20.2d
    ldr q20, [x1, #4096]
    smsubl x28, w11, w24, x28
    add v21.2d, v21.2d, v27.2d
    ldr q27, [x1, #4656]
    str q26, [x0, #832]
    smsubl x30, w12, w24, x30
    sub v19.2d, v21.2d, v19.2d
    ldp w23, w24, [x1, #-120]
    sub v26.2d, v21.2d, v28.2d
    ldr q21, [x1, #4944]
    smsubl x28, w10, w23, x28
    smsubl x30, w11, w23, x30
    smlal v22.2d, v0.2s, v17.2s
    add v28.2d, v19.2d, v24.2d
    str q18, [x0, #1696]
    ldr q18, [x1, #5504]
    smsubl x28, w9, w24, x28
    smsubl x30, w10, w24, x30
    add v31.2d, v31.2d, v23.2d
    smlal2 v22.2d, v0.4s, v16.4s
    ext v0.16b, v0.16b, v0.16b, #8
    add v23.2d, v24.2d, v31.2d
    ldr q24, [x1, #5792]
    smlal v22.2d, v1.2s, v16.2s
    ldp w23, w24, [x1, #-104]
    smlal2 v22.2d, v1.4s, v15.4s
    ext v1.16b, v1.16b, v1.16b, #8
    smsubl x28, w8, w23, x28
    add v30.2d, v30.2d, v29.2d
    ldr q29, [x1, #6352]
    add v31.2d, v20.2d, v31.2d
    smlal v22.2d, v2.2s, v15.2s
    smsubl x30, w9, w23, x30
    smlal2 v22.2d, v2.4s, v14.4s
    ext v2.16b, v2.16b, v2.16b, #8
    smsubl x28, w7, w24, x28
    sub v27.2d, v30.2d, v27.2d
    str q28, [x0, #304]
    ldr q28, [x1, #6640]
    sub v30.2d, v30.2d, v21.2d
    add v21.2d, v30.2d, v20.2d
    smsubl x30, w8, w24, x30
    smlal v22.2d, v3.2s, v14.2s
    smlal2 v22.2d, v3.4s, v13.4s
    ext v3.16b, v3.16b, v3.16b, #8
    sub v20.2d, v23.2d, v18.2d
    ldp w23, w24, [x1, #-88]
    smlal v22.2d, v4.2s, v13.2s
    add v23.2d, v26.2d, v20.2d
    smsubl x28, w6, w23, x28
    ldr q18, [x1, #1024]
    smlal2 v22.2d, v4.4s, v12.4s
    ext v4.16b, v4.16b, v4.16b, #8
    smsubl x30, w7, w23, x30
    smlal v22.2d, v5.2s, v12.2s
    smsubl x28, w5, w24, x28
    add v24.2d, v24.2d, v29.2d
    ldr q29, [x1, #1168]
    smsubl x30, w6, w24, x30
    smlal2 v22.2d, v5.4s, v11.4s
    ext v5.16b, v5.16b, v5.16b, #8
    sub v28.2d, v31.2d, v28.2d
    ldr q31, [x1, #1872]
    smlal v22.2d, v6.2s, v11.2s
    ldp w23, w24, [x1, #-72]
    smlal2 v22.2d, v6.4s, v10.4s
    ext v6.16b, v6.16b, v6.16b, #8
    add v19.2d, v19.2d, v20.2d
    ldr q20, [x1, #2016]
    str q21, [x0, #1744]
    add v21.2d, v27.2d, v28.2d
    smsubl x28, w4, w23, x28
    add v30.2d, v30.2d, v28.2d
    ldr q28, [x1, #2720]
    smlal v22.2d, v7.2s, v10.2s
    add v19.2d, v19.2d, v27.2d
    ldr q27, [x1, #2864]
    smsubl x30, w5, w23, x30
    smlal2 v22.2d, v7.4s, v9.4s
    ext v7.16b, v7.16b, v7.16b, #8
    add v30.2d, v30.2d, v26.2d
    ldr q26, [x1, #3568]
    str q23, [x0, #592]
    ldr q23, [x1, #3712]
    smsubl x26, w22, w24, x26
    sub v19.2d, v19.2d, v24.2d
    sub v24.2d, v30.2d, v24.2d
    ldr q30, [x1, #4416]
    smlal v22.2d, v8.2s, v9.2s
    smsubl x30, w4, w24, x30
    ldp w23, w24, [x1, #-56]
    add v29.2d, v29.2d, v31.2d
    ldr q31, [x1, #4560]
    smlal2 v25.2d, v8.4s, v17.4s
    ext v8.16b, v8.16b, v8.16b, #8
    sub v28.2d, v29.2d, v28.2d
    smsubl x26, w21, w23, x26
    str q21, [x0, #1456]
    ldr q21, [x1, #5264]
    smsubl x27, w22, w23, x27
    sub v29.2d, v29.2d, v27.2d
    ldr q27, [x1, #5408]
    smsubl x26, w20, w24, x26
    smlal2 v19.2d, v0.4s, v9.4s
    add v20.2d, v20.2d, v26.2d
    add v26.2d, v28.2d, v18.2d
    smsubl x27, w21, w24, x27
    str q22, [x0, #1120]
    ldr q22, [x1, #6112]
    smlal v19.2d, v0.2s, v9.2s
    add v18.2d, v18.2d, v20.2d
    ldp w23, w24, [x1, #-40]
    str q25, [x0, #1408]
    ldr q25, [x1, #7104]
    smlal2 v24.2d, v1.4s, v17.4s
    add v23.2d, v23.2d, v30.2d
    smlal v24.2d, v1.2s, v17.2s
    smsubl x26, w19, w23, x26
    add v30.2d, v31.2d, v20.2d
    smlal2 v24.2d, v2.4s, v16.4s
    smsubl x27, w20, w23, x27
    sub v21.2d, v23.2d, v21.2d
    sub v20.2d, v23.2d, v27.2d
    smsubl x26, w17, w24, x26
    smlal v24.2d, v2.2s, v16.2s
    add v23.2d, v20.2d, v31.2d
    smlal2 v24.2d, v3.4s, v15.4s
    smsubl x27, w19, w24, x27
    sub v27.2d, v18.2d, v22.2d
    smlal v24.2d, v3.2s, v15.2s
    add v31.2d, v29.2d, v27.2d
    str q26, [x0, #2512]
    ldp w23, w24, [x1, #-24]
    ldr q18, [x1, #1584]
    smsubl x26, w16, w23, x26
    ldr q22, [x1, #1296]
    smlal2 v24.2d, v4.4s, v14.4s
    smlal v24.2d, v4.2s, v14.2s
    sub v26.2d, v30.2d, v25.2d
    smsubl x27, w17, w23, x27
    smlal2 v24.2d, v5.4s, v13.4s
    add v25.2d, v21.2d, v26.2d
    smsubl x26, w15, w24, x26
    add v30.2d, v28.2d, v27.2d
    add v28.2d, v20.2d, v26.2d
    smlal v24.2d, v5.2s, v13.2s
    add v27.2d, v30.2d, v21.2d
    smlal2 v24.2d, v6.4s, v12.4s
    smsubl x27, w16, w24, x27
    add v28.2d, v28.2d, v29.2d
    ldr q20, [x1, #2144]
    smlal v24.2d, v6.2s, v12.2s
    ldr q26, [x1, #736]
    ldr q30, [x1, #3280]
    str q23, [x0, #3232]
    ldp w23, w24, [x1, #-8]
    smlal2 v24.2d, v7.4s, v11.4s
    ldr q21, [x1, #2432]
    ldr q29, [x1, #3840]
    smsubl x26, w14, w23, x26
    ldr q23, [x1, #4128]
    str q31, [x0, #2656]
    ldr q31, [x1, #448]
    smlal v24.2d, v7.2s, v11.2s
    smsubl x27, w15, w23, x27
    smlal2 v24.2d, v8.4s, v10.4s
    smsubl x26, w13, w24, x26
    add v22.2d, v26.2d, v22.2d
    ldr q26, [x1, #2992]
    smlal v24.2d, v8.2s, v10.2s
    smsubl x27, w14, w24, x27
    sub v20.2d, v22.2d, v20.2d
    sub v22.2d, v22.2d, v21.2d
    ldr q21, [x1, #4688]
    add v18.2d, v18.2d, v26.2d
    ldr q26, [x1, #4976]
    str q25, [x0, #3088]
    fmov d25, x28
    mov v25.d[1], x30
    sub v27.2d, v27.2d, v25.2d
    ldr q25, [x1, #5536]
    str q19, [x0, #880]
    ldr q19, [x1, #5824]
    add v30.2d, v30.2d, v29.2d
    ldr q29, [x1, #6384]
    str q24, [x0, #1168]
    ldr q24, [x1, #6672]
    sub v21.2d, v30.2d, v21.2d
    sub v30.2d, v30.2d, v26.2d
    fmov d26, x26
    mov v26.d[1], x27
    sub v28.2d, v28.2d, v26.2d
    add v26.2d, v20.2d, v31.2d
    add v31.2d, v31.2d, v18.2d
    add v18.2d, v23.2d, v18.2d
    str q27, [x0, #2800]
    ldr q27, [x1, #768]
    ldp x28, x30, [x3, #-272]
    add v23.2d, v30.2d, v23.2d
    sub v31.2d, v31.2d, v25.2d
    ldr q25, [x1, #1328]
    ldp x26, x27, [x3, #432]
    add x26, x26, x28
    add v19.2d, v19.2d, v29.2d
    ldr q29, [x1, #1616]
    str q28, [x0, #2944]
    add v28.2d, v22.2d, v31.2d
    add x27, x27, x30
    sub v18.2d, v18.2d, v24.2d
    ldr q24, [x1, #2176]
    str q26, [x0, #336]
    ldr q26, [x1, #2464]
    smsubl x28, w16, w23, x26
    add v31.2d, v20.2d, v31.2d
    add v20.2d, v21.2d, v18.2d
    add v30.2d, v30.2d, v18.2d
    ldr q18, [x1, #480]
    smsubl x30, w17, w23, x27
    add v31.2d, v31.2d, v21.2d
    ldr q21, [x1, #3024]
    add v30.2d, v30.2d, v22.2d
    ldr q22, [x1, #3312]
    sub v31.2d, v31.2d, v19.2d
    smsubl x28, w15, w24, x28
    str q23, [x0, #1776]
    ldr q23, [x1, #3872]
    sub v30.2d, v30.2d, v19.2d
    ldr q19, [x1, #4160]
    add v27.2d, v27.2d, v25.2d
    ldr q25, [x1, #4720]
    str q28, [x0, #624]
    ldr q28, [x1, #5008]
    smsubl x30, w16, w24, x30
    ldp w23, w24, [x1, #-24]
    sub v24.2d, v27.2d, v24.2d
    smsubl x28, w19, w23, x28
    sub v27.2d, v27.2d, v26.2d
    smlal2 v31.2d, v0.4s, v10.4s
    smsubl x30, w20, w23, x30
    add v26.2d, v24.2d, v18.2d
    add v29.2d, v29.2d, v21.2d
    ldr q21, [x1, #5568]
    str q20, [x0, #1488]
    smsubl x28, w17, w24, x28
    ldr q20, [x1, #5856]
    smsubl x30, w19, w24, x30
    smlal v31.2d, v0.2s, v10.2s
    add v18.2d, v18.2d, v29.2d
    smlal2 v31.2d, v1.4s, v9.4s
    add v22.2d, v22.2d, v23.2d
    ldr q23, [x1, #6416]
    ldp w23, w24, [x1, #-40]
    smlal v31.2d, v1.2s, v9.2s
    smsubl x28, w21, w23, x28
    add v29.2d, v19.2d, v29.2d
    smlal2 v30.2d, v2.4s, v17.4s
    smsubl x30, w22, w23, x30
    sub v25.2d, v22.2d, v25.2d
    smlal v30.2d, v2.2s, v17.2s
    smsubl x28, w20, w24, x28
    sub v22.2d, v22.2d, v28.2d
    ldr q28, [x1, #6704]
    add v19.2d, v22.2d, v19.2d
    smsubl x30, w21, w24, x30
    smlal2 v30.2d, v3.4s, v16.4s
    str q26, [x0, #368]
    smlal v30.2d, v3.2s, v16.2s
    sub v26.2d, v18.2d, v21.2d
    ldp w23, w24, [x1, #-56]
    smsubl x26, w4, w23, x26
    add v18.2d, v27.2d, v26.2d
    ldr q21, [x1, #1040]
    smlal2 v30.2d, v4.4s, v15.4s
    smsubl x27, w5, w23, x27
    add v20.2d, v20.2d, v23.2d
    ldr q23, [x1, #1184]
    smlal v30.2d, v4.2s, v15.2s
    smlal2 v30.2d, v5.4s, v14.4s
    smsubl x28, w22, w24, x28
    smlal v30.2d, v5.2s, v14.2s
    sub v29.2d, v29.2d, v28.2d
    ldr q28, [x1, #1888]
    smsubl x27, w4, w24, x27
    smlal2 v30.2d, v6.4s, v13.4s
    add v24.2d, v24.2d, v26.2d
    ldr q26, [x1, #2032]
    smlal v30.2d, v6.2s, v13.2s
    ldp w23, w24, [x1, #-72]
    add v22.2d, v22.2d, v29.2d
    add v29.2d, v25.2d, v29.2d
    str q19, [x0, #1808]
    ldr q19, [x1, #2736]
    add v24.2d, v24.2d, v25.2d
    ldr q25, [x1, #2880]
    smlal2 v30.2d, v7.4s, v12.4s
    smsubl x26, w6, w23, x26
    smlal v30.2d, v7.2s, v12.2s
    add v22.2d, v22.2d, v27.2d
    ldr q27, [x1, #3584]
    sub v24.2d, v24.2d, v20.2d
    str q18, [x0, #656]
    ldr q18, [x1, #3728]
    sub v22.2d, v22.2d, v20.2d
    ldr q20, [x1, #4432]
    smsubl x27, w7, w23, x27
    smlal2 v30.2d, v8.4s, v11.4s
    smsubl x26, w5, w24, x26
    add v23.2d, v23.2d, v28.2d
    ldr q28, [x1, #4576]
    smsubl x27, w6, w24, x27
    smlal v30.2d, v8.2s, v11.2s
    sub v19.2d, v23.2d, v19.2d
    ldp w23, w24, [x1, #-88]
    smsubl x26, w8, w23, x26
    sub v23.2d, v23.2d, v25.2d
    ldr q25, [x1, #5280]
    str q29, [x0, #1520]
    ldr q29, [x1, #5424]
    smsubl x27, w9, w23, x27
    smlal2 v24.2d, v0.4s, v11.4s
    add v26.2d, v26.2d, v27.2d
    add v27.2d, v19.2d, v21.2d
    smsubl x26, w7, w24, x26
    str q31, [x0, #912]
    ldr q31, [x1, #6128]
    add v21.2d, v21.2d, v26.2d
    smlal v24.2d, v0.2s, v11.2s
    smsubl x27, w8, w24, x27
    str q30, [x0, #1200]
    ldr q30, [x1, #7120]
    smlal2 v24.2d, v1.4s, v10.4s
    add v18.2d, v18.2d, v20.2d
    smlal v24.2d, v1.2s, v10.2s
    ldp w23, w24, [x1, #-104]
    add v20.2d, v28.2d, v26.2d
    smsubl x26, w10, w23, x26
    smlal2 v24.2d, v2.4s, v9.4s
    sub v26.2d, v18.2d, v25.2d
    smlal v24.2d, v2.2s, v9.2s
    smsubl x27, w11, w23, x27
    sub v25.2d, v18.2d, v29.2d
    smsubl x26, w9, w24, x26
    add v29.2d, v25.2d, v28.2d
    smlal2 v22.2d, v3.4s, v17.4s
    sub v28.2d, v21.2d, v31.2d
    smlal v22.2d, v3.2s, v17.2s
    smsubl x27, w10, w24, x27
    add v18.2d, v23.2d, v28.2d
    ldr q21, [x1, #1648]
    str q27, [x0, #2528]
    smlal2 v22.2d, v4.4s, v16.4s
    ldp w23, w24, [x1, #-120]
    sub v31.2d, v20.2d, v30.2d
    ldr q27, [x1, #1360]
    smlal v22.2d, v4.2s, v16.2s
    smsubl x26, w12, w23, x26
    add v20.2d, v26.2d, v31.2d
    smlal2 v22.2d, v5.4s, v15.4s
    smsubl x27, w13, w23, x27
    add v30.2d, v19.2d, v28.2d
    smlal v22.2d, v5.2s, v15.2s
    ldr q19, [x1, #800]
    smsubl x26, w11, w24, x26
    add v28.2d, v25.2d, v31.2d
    smlal2 v22.2d, v6.4s, v14.4s
    add v26.2d, v30.2d, v26.2d
    ldr q25, [x1, #3344]
    smsubl x27, w12, w24, x27
    add v31.2d, v28.2d, v23.2d
    smlal v22.2d, v6.2s, v14.2s
    ldr q28, [x1, #2208]
    ldr q30, [x1, #2496]
    str q29, [x0, #3248]
    smlal2 v22.2d, v7.4s, v13.4s
    ldp w23, w24, [x1, #-136]
    ldr q23, [x1, #3904]
    ldr q29, [x1, #4192]
    smsubl x26, w14, w23, x26
    str q18, [x0, #2672]
    ldr q18, [x1, #512]
    smlal v22.2d, v7.2s, v13.2s
    smlal2 v22.2d, v8.4s, v12.4s
    add v19.2d, v19.2d, v27.2d
    ldr q27, [x1, #3056]
    smsubl x27, w15, w23, x27
    smlal v22.2d, v8.2s, v12.2s
    smsubl x26, w13, w24, x26
    sub v28.2d, v19.2d, v28.2d
    smsubl x27, w14, w24, x27
    sub v19.2d, v19.2d, v30.2d
    ldr q30, [x1, #4752]
    str q20, [x0, #3104]
    ldr q20, [x1, #5040]
    add v21.2d, v21.2d, v27.2d
    fmov d27, x28
    mov v27.d[1], x30
    sub v31.2d, v31.2d, v27.2d
    ldr q27, [x1, #5600]
    str q24, [x0, #944]
    ldr q24, [x1, #5888]
    add v23.2d, v25.2d, v23.2d
    ldr q25, [x1, #6448]
    str q22, [x0, #1232]
    ldr q22, [x1, #6736]
    sub v30.2d, v23.2d, v30.2d
    sub v23.2d, v23.2d, v20.2d
    fmov d20, x26
    mov v20.d[1], x27
    str q31, [x0, #2960]
    add v31.2d, v28.2d, v18.2d
    add v18.2d, v18.2d, v21.2d
    add v21.2d, v29.2d, v21.2d
    add v29.2d, v23.2d, v29.2d
    sub v26.2d, v26.2d, v20.2d
    ldr q20, [x1, #832]
    ldp x28, x30, [x3, #-256]
    sub v18.2d, v18.2d, v27.2d
    ldr q27, [x1, #1392]
    str q31, [x0, #400]
    ldr q31, [x1, #1680]
    ldp x26, x27, [x3, #448]
    add v24.2d, v24.2d, v25.2d
    add v25.2d, v19.2d, v18.2d
    add x26, x26, x28
    add x27, x27, x30
    sub v22.2d, v21.2d, v22.2d
    ldr q21, [x1, #2240]
    str q26, [x0, #2816]
    ldr q26, [x1, #2528]
    smsubl x28, w16, w23, x26
    add v28.2d, v28.2d, v18.2d
    add v18.2d, v30.2d, v22.2d
    add v23.2d, v23.2d, v22.2d
    ldr q22, [x1, #544]
    smsubl x30, w17, w23, x27
    add v28.2d, v28.2d, v30.2d
    ldr q30, [x1, #3088]
    add v23.2d, v23.2d, v19.2d
    ldr q19, [x1, #3376]
    sub v28.2d, v28.2d, v24.2d
    smsubl x28, w15, w24, x28
    str q29, [x0, #1840]
    ldr q29, [x1, #3936]
    sub v23.2d, v23.2d, v24.2d
    ldr q24, [x1, #4224]
    add v20.2d, v20.2d, v27.2d
    ldr q27, [x1, #4784]
    str q25, [x0, #688]
    ldr q25, [x1, #5072]
    smsubl x30, w16, w24, x30
    ldp w23, w24, [x1, #-120]
    sub v21.2d, v20.2d, v21.2d
    smsubl x28, w14, w23, x28
    sub v20.2d, v20.2d, v26.2d
    smlal2 v28.2d, v0.4s, v12.4s
    smsubl x30, w15, w23, x30
    add v26.2d, v21.2d, v22.2d
    add v31.2d, v31.2d, v30.2d
    ldr q30, [x1, #5632]
    str q18, [x0, #1552]
    smsubl x28, w13, w24, x28
    ldr q18, [x1, #5920]
    smsubl x30, w14, w24, x30
    smlal v28.2d, v0.2s, v12.2s
    add v22.2d, v22.2d, v31.2d
    smlal2 v28.2d, v1.4s, v11.4s
    add v19.2d, v19.2d, v29.2d
    ldr q29, [x1, #6480]
    ldp w23, w24, [x1, #-104]
    smlal v28.2d, v1.2s, v11.2s
    smsubl x28, w12, w23, x28
    add v31.2d, v24.2d, v31.2d
    smlal2 v28.2d, v2.4s, v10.4s
    smsubl x30, w13, w23, x30
    sub v27.2d, v19.2d, v27.2d
    smlal v28.2d, v2.2s, v10.2s
    smsubl x28, w11, w24, x28
    sub v19.2d, v19.2d, v25.2d
    ldr q25, [x1, #6768]
    add v24.2d, v19.2d, v24.2d
    smsubl x30, w12, w24, x30
    smlal2 v28.2d, v3.4s, v9.4s
    str q26, [x0, #432]
    smlal v28.2d, v3.2s, v9.2s
    sub v26.2d, v22.2d, v30.2d
    ldp w23, w24, [x1, #-88]
    smsubl x28, w10, w23, x28
    add v22.2d, v20.2d, v26.2d
    ldr q30, [x1, #1056]
    smlal2 v23.2d, v4.4s, v17.4s
    smsubl x30, w11, w23, x30
    add v18.2d, v18.2d, v29.2d
    ldr q29, [x1, #1200]
    smlal v23.2d, v4.2s, v17.2s
    smlal2 v23.2d, v5.4s, v16.4s
    smsubl x28, w9, w24, x28
    smlal v23.2d, v5.2s, v16.2s
    sub v31.2d, v31.2d, v25.2d
    ldr q25, [x1, #1904]
    smsubl x30, w10, w24, x30
    smlal2 v23.2d, v6.4s, v15.4s
    add v21.2d, v21.2d, v26.2d
    ldr q26, [x1, #2048]
    smlal v23.2d, v6.2s, v15.2s
    ldp w23, w24, [x1, #-72]
    add v19.2d, v19.2d, v31.2d
    add v31.2d, v27.2d, v31.2d
    str q24, [x0, #1872]
    ldr q24, [x1, #2752]
    add v21.2d, v21.2d, v27.2d
    ldr q27, [x1, #2896]
    smlal2 v23.2d, v7.4s, v14.4s
    smsubl x28, w8, w23, x28
    smlal v23.2d, v7.2s, v14.2s
    add v19.2d, v19.2d, v20.2d
    ldr q20, [x1, #3600]
    sub v21.2d, v21.2d, v18.2d
    str q22, [x0, #720]
    ldr q22, [x1, #3744]
    sub v18.2d, v19.2d, v18.2d
    ldr q19, [x1, #4448]
    smsubl x30, w9, w23, x30
    smlal2 v23.2d, v8.4s, v13.4s
    smsubl x28, w7, w24, x28
    add v29.2d, v29.2d, v25.2d
    ldr q25, [x1, #4592]
    smsubl x30, w8, w24, x30
    smlal v23.2d, v8.2s, v13.2s
    sub v24.2d, v29.2d, v24.2d
    ldp w23, w24, [x1, #-56]
    smsubl x28, w6, w23, x28
    sub v29.2d, v29.2d, v27.2d
    ldr q27, [x1, #5296]
    str q31, [x0, #1584]
    ldr q31, [x1, #5440]
    smsubl x30, w7, w23, x30
    smlal2 v21.2d, v0.4s, v13.4s
    add v26.2d, v26.2d, v20.2d
    add v20.2d, v24.2d, v30.2d
    smsubl x28, w5, w24, x28
    str q28, [x0, #976]
    ldr q28, [x1, #6144]
    add v30.2d, v30.2d, v26.2d
    smlal v21.2d, v0.2s, v13.2s
    smsubl x30, w6, w24, x30
    str q23, [x0, #1264]
    ldr q23, [x1, #7136]
    smlal2 v21.2d, v1.4s, v12.4s
    add v22.2d, v22.2d, v19.2d
    smlal v21.2d, v1.2s, v12.2s
    ldp w23, w24, [x1, #-40]
    add v19.2d, v25.2d, v26.2d
    smsubl x28, w4, w23, x28
    smlal2 v21.2d, v2.4s, v11.4s
    sub v26.2d, v22.2d, v27.2d
    smlal v21.2d, v2.2s, v11.2s
    smsubl x30, w5, w23, x30
    sub v27.2d, v22.2d, v31.2d
    smsubl x26, w22, w24, x26
    add v22.2d, v27.2d, v25.2d
    smlal2 v21.2d, v3.4s, v10.4s
    sub v31.2d, v30.2d, v28.2d
    smlal v21.2d, v3.2s, v10.2s
    smsubl x30, w4, w24, x30
    add v25.2d, v29.2d, v31.2d
    ldr q30, [x1, #1712]
    str q20, [x0, #2544]
    smlal2 v21.2d, v4.4s, v9.4s
    ldp w23, w24, [x1, #-24]
    sub v19.2d, v19.2d, v23.2d
    ldr q23, [x1, #1424]
    smlal v21.2d, v4.2s, v9.2s
    smsubl x26, w21, w23, x26
    add v28.2d, v26.2d, v19.2d
    smlal2 v18.2d, v5.4s, v17.4s
    smsubl x27, w22, w23, x27
    add v20.2d, v24.2d, v31.2d
    smlal v18.2d, v5.2s, v17.2s
    smsubl x26, w20, w24, x26
    add v24.2d, v27.2d, v19.2d
    add v31.2d, v20.2d, v26.2d
    smlal2 v18.2d, v6.4s, v16.4s
    ldr q27, [x1, #2272]
    smsubl x27, w21, w24, x27
    add v24.2d, v24.2d, v29.2d
    ldr q19, [x1, #2560]
    smlal v18.2d, v6.2s, v16.2s
    str q22, [x0, #3264]
    ldp w23, w24, [x1, #-8]
    smlal2 v18.2d, v7.4s, v15.4s
    ldr q20, [x1, #864]
    ldr q26, [x1, #3408]
    ldr q29, [x1, #3968]
    ldr q22, [x1, #4256]
    str q25, [x0, #2688]
    smsubl x26, w19, w23, x26
    ldr q25, [x1, #576]
    smlal v18.2d, v7.2s, v15.2s
    smsubl x27, w20, w23, x27
    smsubl x26, w17, w24, x26
    smlal2 v18.2d, v8.4s, v14.4s
    smlal v18.2d, v8.2s, v14.2s
    add v20.2d, v20.2d, v23.2d
    ldr q23, [x1, #3120]
    smsubl x27, w19, w24, x27
    sub v27.2d, v20.2d, v27.2d
    sub v20.2d, v20.2d, v19.2d
    ldr q19, [x1, #4816]
    str q28, [x0, #3120]
    ldr q28, [x1, #5104]
    add v30.2d, v30.2d, v23.2d
    fmov d23, x28
    mov v23.d[1], x30
    sub v31.2d, v31.2d, v23.2d
    ldr q23, [x1, #5664]
    str q21, [x0, #1008]
    ldr q21, [x1, #5952]
    add v26.2d, v26.2d, v29.2d
    ldr q29, [x1, #6512]
    str q18, [x0, #1296]
    ldr q18, [x1, #6800]
    sub v19.2d, v26.2d, v19.2d
    sub v26.2d, v26.2d, v28.2d
    fmov d28, x26
    mov v28.d[1], x27
    sub v24.2d, v24.2d, v28.2d
    add v28.2d, v27.2d, v25.2d
    add v25.2d, v25.2d, v30.2d
    add v30.2d, v22.2d, v30.2d
    str q31, [x0, #2832]
    ldr q31, [x1, #896]
    ldp x28, x30, [x3, #-240]
    add v22.2d, v26.2d, v22.2d
    sub v25.2d, v25.2d, v23.2d
    ldr q23, [x1, #1456]
    ldp x26, x27, [x3, #464]
    add x26, x26, x28
    add v21.2d, v21.2d, v29.2d
    ldr q29, [x1, #1744]
    str q24, [x0, #2976]
    add v24.2d, v20.2d, v25.2d
    add x27, x27, x30
    sub v30.2d, v30.2d, v18.2d
    ldr q18, [x1, #2304]
    str q28, [x0, #464]
    ldr q28, [x1, #2592]
    smsubl x28, w21, w23, x26
    add v27.2d, v27.2d, v25.2d
    add v25.2d, v19.2d, v30.2d
    add v30.2d, v26.2d, v30.2d
    ldr q26, [x1, #608]
    smsubl x30, w22, w23, x27
    add v27.2d, v27.2d, v19.2d
    ldr q19, [x1, #3152]
    add v30.2d, v30.2d, v20.2d
    ldr q20, [x1, #3440]
    sub v27.2d, v27.2d, v21.2d
    smsubl x28, w20, w24, x28
    str q22, [x0, #1904]
    ldr q22, [x1, #4000]
    sub v30.2d, v30.2d, v21.2d
    ldr q21, [x1, #4288]
    add v31.2d, v31.2d, v23.2d
    ldr q23, [x1, #4848]
    str q24, [x0, #752]
    ldr q24, [x1, #5136]
    smsubl x30, w21, w24, x30
    ldp w23, w24, [x1, #-24]
    sub v18.2d, v31.2d, v18.2d
    smsubl x26, w4, w23, x26
    sub v31.2d, v31.2d, v28.2d
    smlal2 v27.2d, v0.4s, v14.4s
    smsubl x27, w5, w23, x27
    add v28.2d, v18.2d, v26.2d
    add v29.2d, v29.2d, v19.2d
    ldr q19, [x1, #5696]
    str q25, [x0, #1616]
    smsubl x28, w22, w24, x28
    ldr q25, [x1, #5984]
    smsubl x27, w4, w24, x27
    smlal v27.2d, v0.2s, v14.2s
    add v26.2d, v26.2d, v29.2d
    smlal2 v27.2d, v1.4s, v13.4s
    add v20.2d, v20.2d, v22.2d
    ldr q22, [x1, #6544]
    ldp w23, w24, [x1, #-40]
    smlal v27.2d, v1.2s, v13.2s
    smsubl x26, w6, w23, x26
    add v29.2d, v21.2d, v29.2d
    smlal2 v27.2d, v2.4s, v12.4s
    smsubl x27, w7, w23, x27
    sub v23.2d, v20.2d, v23.2d
    smlal v27.2d, v2.2s, v12.2s
    smsubl x26, w5, w24, x26
    sub v20.2d, v20.2d, v24.2d
    ldr q24, [x1, #6832]
    add v21.2d, v20.2d, v21.2d
    smsubl x27, w6, w24, x27
    smlal2 v27.2d, v3.4s, v11.4s
    str q28, [x0, #496]
    smlal v27.2d, v3.2s, v11.2s
    sub v28.2d, v26.2d, v19.2d
    ldp w23, w24, [x1, #-56]
    smsubl x26, w8, w23, x26
    add v26.2d, v31.2d, v28.2d
    ldr q19, [x1, #1072]
    smlal2 v27.2d, v4.4s, v10.4s
    smsubl x27, w9, w23, x27
    add v25.2d, v25.2d, v22.2d
    ldr q22, [x1, #1216]
    smlal v27.2d, v4.2s, v10.2s
    smlal2 v27.2d, v5.4s, v9.4s
    smsubl x26, w7, w24, x26
    smlal v27.2d, v5.2s, v9.2s
    sub v29.2d, v29.2d, v24.2d
    ldr q24, [x1, #1920]
    smsubl x27, w8, w24, x27
    smlal2 v30.2d, v6.4s, v17.4s
    add v18.2d, v18.2d, v28.2d
    ldr q28, [x1, #2064]
    smlal v30.2d, v6.2s, v17.2s
    ldp w23, w24, [x1, #-72]
    add v20.2d, v20.2d, v29.2d
    add v29.2d, v23.2d, v29.2d
    str q21, [x0, #1936]
    ldr q21, [x1, #2768]
    add v18.2d, v18.2d, v23.2d
    ldr q23, [x1, #2912]
    smlal2 v30.2d, v7.4s, v16.4s
    smsubl x26, w10, w23, x26
    smlal v30.2d, v7.2s, v16.2s
    add v20.2d, v20.2d, v31.2d
    ldr q31, [x1, #3616]
    sub v18.2d, v18.2d, v25.2d
    str q26, [x0, #784]
    ldr q26, [x1, #3760]
    sub v20.2d, v20.2d, v25.2d
    ldr q25, [x1, #4464]
    smsubl x27, w11, w23, x27
    smlal2 v30.2d, v8.4s, v15.4s
    smsubl x26, w9, w24, x26
    add v22.2d, v22.2d, v24.2d
    ldr q24, [x1, #4608]
    smsubl x27, w10, w24, x27
    smlal v30.2d, v8.2s, v15.2s
    sub v21.2d, v22.2d, v21.2d
    ldp w23, w24, [x1, #-88]
    smsubl x26, w12, w23, x26
    sub v22.2d, v22.2d, v23.2d
    ldr q23, [x1, #5312]
    str q29, [x0, #1648]
    ldr q29, [x1, #5456]
    smsubl x27, w13, w23, x27
    smlal2 v18.2d, v0.4s, v15.4s
    add v28.2d, v28.2d, v31.2d
    add v31.2d, v21.2d, v19.2d
    smsubl x26, w11, w24, x26
    str q27, [x0, #1040]
    ldr q27, [x1, #6160]
    add v19.2d, v19.2d, v28.2d
    smlal v18.2d, v0.2s, v15.2s
    smsubl x27, w12, w24, x27
    str q30, [x0, #1328]
    ldr q30, [x1, #7152]
    smlal2 v18.2d, v1.4s, v14.4s
    add v26.2d, v26.2d, v25.2d
    smlal v18.2d, v1.2s, v14.2s
    ldp w23, w24, [x1, #-104]
    add v25.2d, v24.2d, v28.2d
    smsubl x26, w14, w23, x26
    smlal2 v18.2d, v2.4s, v13.4s
    sub v28.2d, v26.2d, v23.2d
    smlal v18.2d, v2.2s, v13.2s
    smsubl x27, w15, w23, x27
    sub v23.2d, v26.2d, v29.2d
    smsubl x26, w13, w24, x26
    add v26.2d, v23.2d, v24.2d
    smlal2 v18.2d, v3.4s, v12.4s
    sub v29.2d, v19.2d, v27.2d
    smlal v18.2d, v3.2s, v12.2s
    smsubl x27, w14, w24, x27
    add v24.2d, v22.2d, v29.2d
    ldr q27, [x1, #1776]
    str q31, [x0, #2560]
    smlal2 v18.2d, v4.4s, v11.4s
    ldp w23, w24, [x1, #-120]
    sub v19.2d, v25.2d, v30.2d
    ldr q31, [x1, #1488]
    smlal v18.2d, v4.2s, v11.2s
    smsubl x26, w16, w23, x26
    add v30.2d, v28.2d, v19.2d
    smlal2 v18.2d, v5.4s, v10.4s
    smsubl x27, w17, w23, x27
    add v29.2d, v21.2d, v29.2d
    smlal v18.2d, v5.2s, v10.2s
    ldr q25, [x1, #928]
    smsubl x26, w15, w24, x26
    add v21.2d, v23.2d, v19.2d
    smlal2 v18.2d, v6.4s, v9.4s
    add v23.2d, v29.2d, v28.2d
    ldr q29, [x1, #3472]
    smsubl x27, w16, w24, x27
    add v19.2d, v21.2d, v22.2d
    smlal v18.2d, v6.2s, v9.2s
    ldr q28, [x1, #2336]
    ldr q21, [x1, #2624]
    str q26, [x0, #3280]
    smlal2 v20.2d, v7.4s, v17.4s
    ldp w23, w24, [x1, #-136]
    ldr q22, [x1, #4032]
    ldr q26, [x1, #4320]
    smsubl x26, w19, w23, x26
    str q24, [x0, #2704]
    ldr q24, [x1, #640]
    smlal v20.2d, v7.2s, v17.2s
    smlal2 v20.2d, v8.4s, v16.4s
    add v25.2d, v25.2d, v31.2d
    ldr q31, [x1, #3184]
    smsubl x27, w20, w23, x27
    smlal v20.2d, v8.2s, v16.2s
    smsubl x26, w17, w24, x26
    sub v28.2d, v25.2d, v28.2d
    smsubl x27, w19, w24, x27
    sub v25.2d, v25.2d, v21.2d
    ldr q21, [x1, #4880]
    str q30, [x0, #3136]
    ldr q30, [x1, #5168]
    add v27.2d, v27.2d, v31.2d
    fmov d31, x28
    mov v31.d[1], x30
    sub v31.2d, v19.2d, v31.2d
    ldr q19, [x1, #5728]
    str q18, [x0, #1072]
    ldr q18, [x1, #6016]
    str q20, [x0, #1360]
    ldr q20, [x1, #6576]
    add v29.2d, v29.2d, v22.2d
    add v22.2d, v28.2d, v24.2d
    add v24.2d, v24.2d, v27.2d
    add v27.2d, v26.2d, v27.2d
    sub v21.2d, v29.2d, v21.2d
    sub v29.2d, v29.2d, v30.2d
    fmov d30, x26
    mov v30.d[1], x27
    sub v23.2d, v23.2d, v30.2d
    ldr q30, [x1, #6864]
    str q31, [x0, #2992]
    ldp x28, x30, [x3, #-224]
    ldr q31, [x1, #1520]
    add v26.2d, v29.2d, v26.2d
    str q22, [x0, #528]
    ldr q22, [x1, #2368]
    sub v24.2d, v24.2d, v19.2d
    ldp x26, x27, [x3, #480]
    ldr q19, [x1, #3216]
    add x26, x26, x28
    add x27, x27, x30
    add v18.2d, v18.2d, v20.2d
    add v20.2d, v25.2d, v24.2d
    str q23, [x0, #2848]
    ldr q23, [x1, #4064]
    smsubl x28, w21, w23, x26
    sub v30.2d, v27.2d, v30.2d
    ldr q27, [x1, #4912]
    smsubl x30, w22, w23, x27
    add v28.2d, v28.2d, v24.2d
    add v24.2d, v21.2d, v30.2d
    smsubl x28, w20, w24, x28
    add v29.2d, v29.2d, v30.2d
    ldr q30, [x1, #672]
    add v28.2d, v28.2d, v21.2d
    ldr q21, [x1, #5760]
    add v29.2d, v29.2d, v25.2d
    sub v25.2d, v28.2d, v18.2d
    ldr q28, [x1, #6608]
    smsubl x30, w21, w24, x30
    sub v29.2d, v29.2d, v18.2d
    str q26, [x0, #1968]
    sub v18.2d, v31.2d, v22.2d
    add v26.2d, v18.2d, v30.2d
    ldp w23, w24, [x1, #-120]
    smsubl x28, w19, w23, x28
    str q20, [x0, #816]
    add v22.2d, v30.2d, v19.2d
    smsubl x30, w20, w23, x30
    smsubl x28, w17, w24, x28
    sub v20.2d, v23.2d, v27.2d
    smsubl x30, w19, w24, x30
    sub v30.2d, v22.2d, v21.2d
    ldr q22, [x1, #1088]
    smlal2 v25.2d, v0.4s, v16.4s
    ldp w23, w24, [x1, #-104]
    smsubl x28, w16, w23, x28
    str q24, [x0, #1680]
    add v27.2d, v31.2d, v30.2d
    ldr d21, [x1, #1232]
    smlal v25.2d, v0.2s, v16.2s
    smsubl x30, w17, w23, x30
    ldr q24, [x1, #1936]
    smlal2 v25.2d, v1.4s, v15.4s
    smsubl x28, w15, w24, x28
    smlal v25.2d, v1.2s, v15.2s
    add v18.2d, v18.2d, v30.2d
    add v30.2d, v20.2d, v19.2d
    str q26, [x0, #560]
    ldr d26, [x1, #2080]
    smsubl x30, w16, w24, x30
    add v19.2d, v23.2d, v19.2d
    smlal2 v25.2d, v2.4s, v14.4s
    smlal v25.2d, v2.2s, v14.2s
    ldp w23, w24, [x1, #-88]
    add v18.2d, v18.2d, v20.2d
    ldr q20, [x1, #2784]
    smlal2 v25.2d, v3.4s, v13.4s
    add v19.2d, v19.2d, v31.2d
    ldr q31, [x1, #2928]
    sub v18.2d, v18.2d, v28.2d
    smsubl x28, w14, w23, x28
    str q23, [x0, #2000]
    sub v23.2d, v19.2d, v28.2d
    smlal v25.2d, v3.2s, v13.2s
    smsubl x30, w15, w23, x30
    ldr q19, [x1, #3632]
    str q27, [x0, #848]
    smlal2 v25.2d, v4.4s, v12.4s
    smsubl x28, w13, w24, x28
    ldr d28, [x1, #3776]
    smsubl x30, w14, w24, x30
    smlal v25.2d, v4.2s, v12.2s
    smlal2 v25.2d, v5.4s, v11.4s
    ldr q27, [x1, #4480]
    ldp w23, w24, [x1, #-72]
    str q30, [x0, #1712]
    ldr q30, [x1, #4624]
    smlal v25.2d, v5.2s, v11.2s
    smlal2 v25.2d, v6.4s, v10.4s
    add v21.2d, v21.2d, v24.2d
    smlal v25.2d, v6.2s, v10.2s
    smsubl x28, w12, w23, x28
    ldr q24, [x1, #5328]
    smlal2 v25.2d, v7.4s, v9.4s
    smsubl x30, w13, w23, x30
    smlal v25.2d, v7.2s, v9.2s
    sub v20.2d, v21.2d, v20.2d
    smlal2 v29.2d, v8.4s, v17.4s
    smsubl x28, w11, w24, x28
    smlal v29.2d, v8.2s, v17.2s
    smsubl x30, w12, w24, x30
    sub v21.2d, v21.2d, v31.2d
    ldr d31, [x1, #5472]
    ldp w23, w24, [x1, #-56]
    smlal2 v18.2d, v0.4s, v17.4s
    add v26.2d, v26.2d, v19.2d
    add v19.2d, v20.2d, v22.2d
    smsubl x28, w10, w23, x28
    str q25, [x0, #1104]
    ldr q25, [x1, #6176]
    smlal v18.2d, v0.2s, v17.2s
    smsubl x30, w11, w23, x30
    add v22.2d, v22.2d, v26.2d
    str q29, [x0, #1392]
    ldr d29, [x1, #7168]
    smlal2 v18.2d, v1.4s, v16.4s
    add v28.2d, v28.2d, v27.2d
    smsubl x28, w9, w24, x28
    smlal v18.2d, v1.2s, v16.2s
    smsubl x30, w10, w24, x30
    add v27.2d, v30.2d, v26.2d
    smlal2 v18.2d, v2.4s, v15.4s
    ldp w23, w24, [x1, #-40]
    sub v26.2d, v28.2d, v24.2d
    smlal v18.2d, v2.2s, v15.2s
    smsubl x28, w8, w23, x28
    sub v24.2d, v28.2d, v31.2d
    add v28.2d, v24.2d, v30.2d
    smsubl x30, w9, w23, x30
    smlal2 v18.2d, v3.4s, v14.4s
    sub v31.2d, v22.2d, v25.2d
    str q19, [x0, #2576]
    smlal v18.2d, v3.2s, v14.2s
    smsubl x28, w7, w24, x28
    add v25.2d, v21.2d, v31.2d
    smsubl x30, w8, w24, x30
    smlal2 v18.2d, v4.4s, v13.4s
    sub v30.2d, v27.2d, v29.2d
    ldp w23, w24, [x1, #-24]
    smlal v18.2d, v4.2s, v13.2s
    add v22.2d, v26.2d, v30.2d
    smsubl x28, w6, w23, x28
    smlal2 v18.2d, v5.4s, v12.4s
    smsubl x30, w7, w23, x30
    add v29.2d, v20.2d, v31.2d
    add v24.2d, v24.2d, v30.2d
    smlal v18.2d, v5.2s, v12.2s
    smsubl x28, w5, w24, x28
    add v19.2d, v29.2d, v26.2d
    smlal2 v18.2d, v6.4s, v11.4s
    add v21.2d, v24.2d, v21.2d
    smsubl x30, w6, w24, x30
    smlal v18.2d, v6.2s, v11.2s
    str q28, [x0, #3296]
    smlal2 v18.2d, v7.4s, v10.4s
    ldp w23, w24, [x1, #-8]
    smsubl x28, w4, w23, x28
    fmov d28, x28
    smlal v18.2d, v7.2s, v10.2s
    smsubl x30, w5, w23, x30
    smsubl x26, w22, w24, x26
    fmov d27, x26
    mov v27.d[1], x27
    sub v26.2d, v21.2d, v27.2d
    str q25, [x0, #2720]
    smlal2 v18.2d, v8.4s, v9.4s
    smsubl x30, w4, w24, x30
    mov v28.d[1], x30
    smlal v18.2d, v8.2s, v9.2s
    sub v21.2d, v19.2d, v28.2d
    str q22, [x0, #3152]
    str q18, [x0, #1136]
    str q23, [x0, #1424]
    str q26, [x0, #3008]
    str q21, [x0, #2864]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #32
    mov x23, sp
    add x0, x19, #512
    movi v30.2d, #0
    movi v31.2d, #0
    // Reuse the dead prepared rows. Every pair has a writer and reader tag.
    add x8, sp, #16
    add x1, x23, #2848
    add x2, x1, #304
    // Fold columns 0 to 17.
slothy_zone0_begin:
// CFGpreprocessor v1 input=1b0c1fe31768c822e28a1a6b789177f93843b110b0b3a9d519e9f8a2f1cc7d62 preset=gq3 seed=23 iterations=1024 latency=0 contention=0 ooo=0 rob=off
    ldp q<fold_even_0>, q<fold_odd_0>, [x1, #-256]
    addp v<fold_hor_0>.2d, v<fold_even_0>.2d, v<fold_odd_0>.2d
    ldp q<fold_sum_0>, q<fold_sum_2>, [x2, #0]
    sub v<fold_mix_0>.2d, v<fold_sum_0>.2d, v<fold_hor_0>.2d
    uzp2 v<fold_prevodd_0>.2d, v30.2d, v<fold_even_0>.2d
    add v<fold_twice_0>.2d, v<fold_prevodd_0>.2d, v<fold_prevodd_0>.2d
    uzp1 v<fold_low_0>.2d, v<fold_even_0>.2d, v<fold_odd_0>.2d
    add v<fold_main_0>.2d, v<fold_low_0>.2d, v<fold_twice_0>.2d
    ldp q<fold_even_2>, q<fold_odd_2>, [x1, #-224]
    uzp1 v<fold_low_2>.2d, v<fold_even_2>.2d, v<fold_odd_2>.2d
    uzp2 v<fold_prevodd_2>.2d, v<fold_odd_0>.2d, v<fold_even_2>.2d
    addp v<fold_hor_2>.2d, v<fold_even_2>.2d, v<fold_odd_2>.2d
    add v<fold_twice_2>.2d, v<fold_prevodd_2>.2d, v<fold_prevodd_2>.2d
    add v<fold_main_2>.2d, v<fold_low_2>.2d, v<fold_twice_2>.2d
    sub v<fold_mix_2>.2d, v<fold_sum_2>.2d, v<fold_hor_2>.2d
    ext v<fold_previous_2>.16b, v<fold_mix_0>.16b, v<fold_mix_2>.16b, #8
    ext v<fold_previous_0>.16b, v31.16b, v<fold_mix_0>.16b, #8
    ssra v<fold_main_0>.2d, v<fold_previous_0>.2d, #28
    ssra v<fold_main_2>.2d, v<fold_previous_2>.2d, #28
    shl v<fold_tail_2>.2d, v<fold_mix_2>.2d, #36
    shl v<fold_tail_0>.2d, v<fold_mix_0>.2d, #36
    usra v<fold_main_0>.2d, v<fold_tail_0>.2d, #7
    usra v<fold_main_2>.2d, v<fold_tail_2>.2d, #7
    stp q<fold_main_0>, q<fold_main_2>, [x8, #0] // @slothy:writes=[pair_0,pair_2]
    ldp x<fold_raw_0>, x<fold_raw_1>, [x8, #0] // @slothy:reads=[pair_0]
    add x<column_carry_136>, x<fold_raw_1>, x<fold_raw_0>, asr #57
    and x6, x<fold_raw_0>, #0x1ffffffffffffff
    ldp x<fold_raw_2>, x<fold_raw_3>, [x8, #16] // @slothy:reads=[pair_2]
    orr x7, x6, x<column_carry_136>, lsl #57
    lsl x6, x<column_carry_136>, #7
    add x<column_carry_153>, x<fold_raw_2>, x<column_carry_136>, asr #57
    extr x6, x<column_carry_153>, x6, #14
    stp x7, x6, [x0, #-512]
    ldp q<fold_even_4>, q<fold_odd_4>, [x1, #-192]
    ldp q<fold_sum_4>, q<fold_sum_6>, [x2, #32]
    uzp1 v<fold_low_4>.2d, v<fold_even_4>.2d, v<fold_odd_4>.2d
    uzp2 v<fold_prevodd_4>.2d, v<fold_odd_2>.2d, v<fold_even_4>.2d
    addp v<fold_hor_4>.2d, v<fold_even_4>.2d, v<fold_odd_4>.2d
    sub v<fold_mix_4>.2d, v<fold_sum_4>.2d, v<fold_hor_4>.2d
    add v<fold_twice_4>.2d, v<fold_prevodd_4>.2d, v<fold_prevodd_4>.2d
    ext v<fold_previous_4>.16b, v<fold_mix_2>.16b, v<fold_mix_4>.16b, #8
    add v<fold_main_4>.2d, v<fold_low_4>.2d, v<fold_twice_4>.2d
    lsl x6, x<column_carry_153>, #7
    shl v<fold_tail_4>.2d, v<fold_mix_4>.2d, #36
    ssra v<fold_main_4>.2d, v<fold_previous_4>.2d, #28
    usra v<fold_main_4>.2d, v<fold_tail_4>.2d, #7
    ldp q<fold_even_6>, q<fold_odd_6>, [x1, #-160]
    addp v<fold_hor_6>.2d, v<fold_even_6>.2d, v<fold_odd_6>.2d
    sub v<fold_mix_6>.2d, v<fold_sum_6>.2d, v<fold_hor_6>.2d
    uzp1 v<fold_low_6>.2d, v<fold_even_6>.2d, v<fold_odd_6>.2d
    uzp2 v<fold_prevodd_6>.2d, v<fold_odd_4>.2d, v<fold_even_6>.2d
    ext v<fold_previous_6>.16b, v<fold_mix_4>.16b, v<fold_mix_6>.16b, #8
    add v<fold_twice_6>.2d, v<fold_prevodd_6>.2d, v<fold_prevodd_6>.2d
    add v<fold_main_6>.2d, v<fold_low_6>.2d, v<fold_twice_6>.2d
    shl v<fold_tail_6>.2d, v<fold_mix_6>.2d, #36
    ssra v<fold_main_6>.2d, v<fold_previous_6>.2d, #28
    add x<column_carry_157>, x<fold_raw_3>, x<column_carry_153>, asr #57
    usra v<fold_main_6>.2d, v<fold_tail_6>.2d, #7
    stp q<fold_main_4>, q<fold_main_6>, [x8, #32] // @slothy:writes=[pair_4,pair_6]
    extr x7, x<column_carry_157>, x6, #21
    ldp x<fold_raw_4>, x<fold_raw_5>, [x8, #32] // @slothy:reads=[pair_4]
    ubfx x6, x<column_carry_157>, #21, #36
    add x<column_carry_174>, x<fold_raw_4>, x<column_carry_157>, asr #57
    orr x6, x6, x<column_carry_174>, lsl #36
    stp x7, x6, [x0, #-496]
    ubfx x6, x<column_carry_174>, #28, #29
    add x<column_carry_178>, x<fold_raw_5>, x<column_carry_174>, asr #57
    orr x7, x6, x<column_carry_178>, lsl #29
    ldp x<fold_raw_6>, x<fold_raw_7>, [x8, #48] // @slothy:reads=[pair_6]
    ubfx x6, x<column_carry_178>, #35, #22
    add x<column_carry_195>, x<fold_raw_6>, x<column_carry_178>, asr #57
    orr x6, x6, x<column_carry_195>, lsl #22
    stp x7, x6, [x0, #-480]
    lsl x6, x<column_carry_195>, #7
    ldp q<fold_even_8>, q<fold_odd_8>, [x1, #-128]
    ldp q<fold_sum_8>, q<fold_sum_10>, [x2, #64]
    addp v<fold_hor_8>.2d, v<fold_even_8>.2d, v<fold_odd_8>.2d
    uzp2 v<fold_prevodd_8>.2d, v<fold_odd_6>.2d, v<fold_even_8>.2d
    sub v<fold_mix_8>.2d, v<fold_sum_8>.2d, v<fold_hor_8>.2d
    uzp1 v<fold_low_8>.2d, v<fold_even_8>.2d, v<fold_odd_8>.2d
    ext v<fold_previous_8>.16b, v<fold_mix_6>.16b, v<fold_mix_8>.16b, #8
    shl v<fold_tail_8>.2d, v<fold_mix_8>.2d, #36
    add v<fold_twice_8>.2d, v<fold_prevodd_8>.2d, v<fold_prevodd_8>.2d
    add v<fold_main_8>.2d, v<fold_low_8>.2d, v<fold_twice_8>.2d
    ssra v<fold_main_8>.2d, v<fold_previous_8>.2d, #28
    usra v<fold_main_8>.2d, v<fold_tail_8>.2d, #7
    ldp q<fold_even_10>, q<fold_odd_10>, [x1, #-96]
    addp v<fold_hor_10>.2d, v<fold_even_10>.2d, v<fold_odd_10>.2d
    uzp2 v<fold_prevodd_10>.2d, v<fold_odd_8>.2d, v<fold_even_10>.2d
    sub v<fold_mix_10>.2d, v<fold_sum_10>.2d, v<fold_hor_10>.2d
    uzp1 v<fold_low_10>.2d, v<fold_even_10>.2d, v<fold_odd_10>.2d
    add v<fold_twice_10>.2d, v<fold_prevodd_10>.2d, v<fold_prevodd_10>.2d
    ext v<fold_previous_10>.16b, v<fold_mix_8>.16b, v<fold_mix_10>.16b, #8
    add v<fold_main_10>.2d, v<fold_low_10>.2d, v<fold_twice_10>.2d
    shl v<fold_tail_10>.2d, v<fold_mix_10>.2d, #36
    ssra v<fold_main_10>.2d, v<fold_previous_10>.2d, #28
    add x<column_carry_199>, x<fold_raw_7>, x<column_carry_195>, asr #57
    usra v<fold_main_10>.2d, v<fold_tail_10>.2d, #7
    stp q<fold_main_8>, q<fold_main_10>, [x8, #64] // @slothy:writes=[pair_8,pair_10]
    extr x7, x<column_carry_199>, x6, #49
    ldp x<fold_raw_8>, x<fold_raw_9>, [x8, #64] // @slothy:reads=[pair_8]
    ubfx x6, x<column_carry_199>, #49, #8
    add x<column_carry_216>, x<fold_raw_8>, x<column_carry_199>, asr #57
    orr x6, x6, x<column_carry_216>, lsl #8
    stp x7, x6, [x0, #-464]
    ubfx x6, x<column_carry_216>, #56, #1
    add x<column_carry_220>, x<fold_raw_9>, x<column_carry_216>, asr #57
    ldp x<fold_raw_10>, x<fold_raw_11>, [x8, #80] // @slothy:reads=[pair_10]
    add x<column_carry_236>, x<fold_raw_10>, x<column_carry_220>, asr #57
    bfi x6, x<column_carry_220>, #1, #57
    orr x7, x6, x<column_carry_236>, lsl #58
    ubfx x6, x<column_carry_236>, #6, #51
    add x<column_carry_239>, x<fold_raw_11>, x<column_carry_236>, asr #57
    orr x6, x6, x<column_carry_239>, lsl #51
    stp x7, x6, [x0, #-448]
    ldp q<fold_even_12>, q<fold_odd_12>, [x1, #-64]
    addp v<fold_hor_12>.2d, v<fold_even_12>.2d, v<fold_odd_12>.2d
    ldp q<fold_sum_12>, q<fold_sum_14>, [x2, #96]
    sub v<fold_mix_12>.2d, v<fold_sum_12>.2d, v<fold_hor_12>.2d
    uzp1 v<fold_low_12>.2d, v<fold_even_12>.2d, v<fold_odd_12>.2d
    uzp2 v<fold_prevodd_12>.2d, v<fold_odd_10>.2d, v<fold_even_12>.2d
    ext v<fold_previous_12>.16b, v<fold_mix_10>.16b, v<fold_mix_12>.16b, #8
    add v<fold_twice_12>.2d, v<fold_prevodd_12>.2d, v<fold_prevodd_12>.2d
    add v<fold_main_12>.2d, v<fold_low_12>.2d, v<fold_twice_12>.2d
    shl v<fold_tail_12>.2d, v<fold_mix_12>.2d, #36
    ssra v<fold_main_12>.2d, v<fold_previous_12>.2d, #28
    lsl x6, x<column_carry_239>, #7
    usra v<fold_main_12>.2d, v<fold_tail_12>.2d, #7
    ldp q<fold_even_14>, q<fold_odd_14>, [x1, #-32]
    addp v<fold_hor_14>.2d, v<fold_even_14>.2d, v<fold_odd_14>.2d
    sub v<fold_mix_14>.2d, v<fold_sum_14>.2d, v<fold_hor_14>.2d
    uzp1 v<fold_low_14>.2d, v<fold_even_14>.2d, v<fold_odd_14>.2d
    uzp2 v<fold_prevodd_14>.2d, v<fold_odd_12>.2d, v<fold_even_14>.2d
    add v<fold_twice_14>.2d, v<fold_prevodd_14>.2d, v<fold_prevodd_14>.2d
    add v<fold_main_14>.2d, v<fold_low_14>.2d, v<fold_twice_14>.2d
    ext v<fold_previous_14>.16b, v<fold_mix_12>.16b, v<fold_mix_14>.16b, #8
    shl v<fold_tail_14>.2d, v<fold_mix_14>.2d, #36
    ssra v<fold_main_14>.2d, v<fold_previous_14>.2d, #28
    usra v<fold_main_14>.2d, v<fold_tail_14>.2d, #7
    stp q<fold_main_12>, q<fold_main_14>, [x8, #96] // @slothy:writes=[pair_12,pair_14]
    ldp x<fold_raw_12>, x<fold_raw_13>, [x8, #96] // @slothy:reads=[pair_12]
    add x<column_carry_257>, x<fold_raw_12>, x<column_carry_239>, asr #57
    extr x7, x<column_carry_257>, x6, #20
    add x<column_carry_260>, x<fold_raw_13>, x<column_carry_257>, asr #57
    lsl x6, x<column_carry_257>, #7
    extr x6, x<column_carry_260>, x6, #27
    stp x7, x6, [x0, #-432]
    ubfx x6, x<column_carry_260>, #27, #30
    ldp x<fold_raw_14>, x<fold_raw_15>, [x8, #112] // @slothy:reads=[pair_14]
    add x<column_carry_278>, x<fold_raw_14>, x<column_carry_260>, asr #57
    orr x7, x6, x<column_carry_278>, lsl #30
    ubfx x6, x<column_carry_278>, #34, #23
    add x<column_carry_281>, x<fold_raw_15>, x<column_carry_278>, asr #57
    orr x6, x6, x<column_carry_281>, lsl #23
    stp x7, x6, [x0, #-416]
    ldr q<fold_sum_16>, [x2, #128]
    ldp q<fold_even_16>, q30, [x1, #0]
    addp v<fold_hor_16>.2d, v<fold_even_16>.2d, v30.2d
    sub v31.2d, v<fold_sum_16>.2d, v<fold_hor_16>.2d
    uzp1 v<fold_low_16>.2d, v<fold_even_16>.2d, v30.2d
    uzp2 v<fold_prevodd_16>.2d, v<fold_odd_14>.2d, v<fold_even_16>.2d
    add v<fold_twice_16>.2d, v<fold_prevodd_16>.2d, v<fold_prevodd_16>.2d
    add v<fold_main_16>.2d, v<fold_low_16>.2d, v<fold_twice_16>.2d
    shl v<fold_tail_16>.2d, v31.2d, #36
    ubfx x6, x<column_carry_281>, #41, #16
    ext v<fold_previous_16>.16b, v<fold_mix_14>.16b, v31.16b, #8
    ssra v<fold_main_16>.2d, v<fold_previous_16>.2d, #28
    usra v<fold_main_16>.2d, v<fold_tail_16>.2d, #7
    str q<fold_main_16>, [x8, #128] // @slothy:writes=[pair_16]
    ldp x<fold_raw_16>, x<fold_raw_17>, [x8, #128] // @slothy:reads=[pair_16]
    add x<column_carry_299>, x<fold_raw_16>, x<column_carry_281>, asr #57
    add x5, x<fold_raw_17>, x<column_carry_299>, asr #57
    orr x7, x6, x<column_carry_299>, lsl #16
    lsl x6, x<column_carry_299>, #7
    extr x6, x5, x6, #55
    stp x7, x6, [x0, #-400]
    ubfx x6, x5, #55, #2
slothy_zone0_end:
    add x1, x23, #2, lsl #12
    add x1, x1, #2576
    add x2, x1, #1904
    // Fold columns 18 to 33.
slothy_zone1_begin:
    ldp q<fold_sum_18>, q<fold_sum_20>, [x2, #0]
    ldp q<fold_even_18>, q<fold_odd_18>, [x1, #-256]
    addp v<fold_hor_18>.2d, v<fold_even_18>.2d, v<fold_odd_18>.2d
    uzp1 v<fold_low_18>.2d, v<fold_even_18>.2d, v<fold_odd_18>.2d
    sub v<fold_mix_18>.2d, v<fold_sum_18>.2d, v<fold_hor_18>.2d
    ext v<fold_previous_18>.16b, v31.16b, v<fold_mix_18>.16b, #8
    uzp2 v<fold_prevodd_18>.2d, v30.2d, v<fold_even_18>.2d
    add v<fold_twice_18>.2d, v<fold_prevodd_18>.2d, v<fold_prevodd_18>.2d
    add v<fold_main_18>.2d, v<fold_low_18>.2d, v<fold_twice_18>.2d
    shl v<fold_tail_18>.2d, v<fold_mix_18>.2d, #36
    ssra v<fold_main_18>.2d, v<fold_previous_18>.2d, #28
    usra v<fold_main_18>.2d, v<fold_tail_18>.2d, #7
    ldp q<fold_even_20>, q<fold_odd_20>, [x1, #-224]
    addp v<fold_hor_20>.2d, v<fold_even_20>.2d, v<fold_odd_20>.2d
    sub v<fold_mix_20>.2d, v<fold_sum_20>.2d, v<fold_hor_20>.2d
    uzp2 v<fold_prevodd_20>.2d, v<fold_odd_18>.2d, v<fold_even_20>.2d
    uzp1 v<fold_low_20>.2d, v<fold_even_20>.2d, v<fold_odd_20>.2d
    ext v<fold_previous_20>.16b, v<fold_mix_18>.16b, v<fold_mix_20>.16b, #8
    add v<fold_twice_20>.2d, v<fold_prevodd_20>.2d, v<fold_prevodd_20>.2d
    add v<fold_main_20>.2d, v<fold_low_20>.2d, v<fold_twice_20>.2d
    ssra v<fold_main_20>.2d, v<fold_previous_20>.2d, #28
    shl v<fold_tail_20>.2d, v<fold_mix_20>.2d, #36
    usra v<fold_main_20>.2d, v<fold_tail_20>.2d, #7
    stp q<fold_main_18>, q<fold_main_20>, [x8, #0] // @slothy:writes=[pair_18,pair_20]
    ldp x<fold_raw_18>, x<fold_raw_19>, [x8, #0] // @slothy:reads=[pair_18]
    add x<column_carry_326>, x<fold_raw_18>, x5, asr #57
    bfi x6, x<column_carry_326>, #2, #57
    add x<column_carry_328>, x<fold_raw_19>, x<column_carry_326>, asr #57
    orr x7, x6, x<column_carry_328>, lsl #59
    ldp x<fold_raw_20>, x<fold_raw_21>, [x8, #16] // @slothy:reads=[pair_20]
    add x<column_carry_345>, x<fold_raw_20>, x<column_carry_328>, asr #57
    ubfx x6, x<column_carry_328>, #5, #52
    orr x6, x6, x<column_carry_345>, lsl #52
    add x<column_carry_349>, x<fold_raw_21>, x<column_carry_345>, asr #57
    stp x7, x6, [x0, #-384]
    ldp q<fold_even_22>, q<fold_odd_22>, [x1, #-192]
    ldp q<fold_sum_22>, q<fold_sum_24>, [x2, #32]
    addp v<fold_hor_22>.2d, v<fold_even_22>.2d, v<fold_odd_22>.2d
    sub v<fold_mix_22>.2d, v<fold_sum_22>.2d, v<fold_hor_22>.2d
    uzp1 v<fold_low_22>.2d, v<fold_even_22>.2d, v<fold_odd_22>.2d
    uzp2 v<fold_prevodd_22>.2d, v<fold_odd_20>.2d, v<fold_even_22>.2d
    ext v<fold_previous_22>.16b, v<fold_mix_20>.16b, v<fold_mix_22>.16b, #8
    add v<fold_twice_22>.2d, v<fold_prevodd_22>.2d, v<fold_prevodd_22>.2d
    add v<fold_main_22>.2d, v<fold_low_22>.2d, v<fold_twice_22>.2d
    ssra v<fold_main_22>.2d, v<fold_previous_22>.2d, #28
    shl v<fold_tail_22>.2d, v<fold_mix_22>.2d, #36
    usra v<fold_main_22>.2d, v<fold_tail_22>.2d, #7
    ldp q<fold_even_24>, q<fold_odd_24>, [x1, #-160]
    addp v<fold_hor_24>.2d, v<fold_even_24>.2d, v<fold_odd_24>.2d
    sub v<fold_mix_24>.2d, v<fold_sum_24>.2d, v<fold_hor_24>.2d
    uzp1 v<fold_low_24>.2d, v<fold_even_24>.2d, v<fold_odd_24>.2d
    uzp2 v<fold_prevodd_24>.2d, v<fold_odd_22>.2d, v<fold_even_24>.2d
    ext v<fold_previous_24>.16b, v<fold_mix_22>.16b, v<fold_mix_24>.16b, #8
    add v<fold_twice_24>.2d, v<fold_prevodd_24>.2d, v<fold_prevodd_24>.2d
    add v<fold_main_24>.2d, v<fold_low_24>.2d, v<fold_twice_24>.2d
    ubfx x6, x<column_carry_345>, #12, #45
    shl v<fold_tail_24>.2d, v<fold_mix_24>.2d, #36
    ssra v<fold_main_24>.2d, v<fold_previous_24>.2d, #28
    usra v<fold_main_24>.2d, v<fold_tail_24>.2d, #7
    stp q<fold_main_22>, q<fold_main_24>, [x8, #32] // @slothy:writes=[pair_22,pair_24]
    orr x7, x6, x<column_carry_349>, lsl #45
    ldp x<fold_raw_22>, x<fold_raw_23>, [x8, #32] // @slothy:reads=[pair_22]
    lsl x6, x<column_carry_349>, #7
    add x<column_carry_366>, x<fold_raw_22>, x<column_carry_349>, asr #57
    extr x6, x<column_carry_366>, x6, #26
    stp x7, x6, [x0, #-368]
    add x<column_carry_370>, x<fold_raw_23>, x<column_carry_366>, asr #57
    lsl x6, x<column_carry_366>, #7
    extr x7, x<column_carry_370>, x6, #33
    ldp x<fold_raw_24>, x<fold_raw_25>, [x8, #48] // @slothy:reads=[pair_24]
    ubfx x6, x<column_carry_370>, #33, #24
    add x<column_carry_387>, x<fold_raw_24>, x<column_carry_370>, asr #57
    orr x6, x6, x<column_carry_387>, lsl #24
    stp x7, x6, [x0, #-352]
    ldp q<fold_even_26>, q<fold_odd_26>, [x1, #-128]
    ldp q<fold_sum_26>, q<fold_sum_28>, [x2, #64]
    addp v<fold_hor_26>.2d, v<fold_even_26>.2d, v<fold_odd_26>.2d
    sub v<fold_mix_26>.2d, v<fold_sum_26>.2d, v<fold_hor_26>.2d
    uzp1 v<fold_low_26>.2d, v<fold_even_26>.2d, v<fold_odd_26>.2d
    uzp2 v<fold_prevodd_26>.2d, v<fold_odd_24>.2d, v<fold_even_26>.2d
    add v<fold_twice_26>.2d, v<fold_prevodd_26>.2d, v<fold_prevodd_26>.2d
    ext v<fold_previous_26>.16b, v<fold_mix_24>.16b, v<fold_mix_26>.16b, #8
    add v<fold_main_26>.2d, v<fold_low_26>.2d, v<fold_twice_26>.2d
    shl v<fold_tail_26>.2d, v<fold_mix_26>.2d, #36
    ssra v<fold_main_26>.2d, v<fold_previous_26>.2d, #28
    usra v<fold_main_26>.2d, v<fold_tail_26>.2d, #7
    ldp q<fold_even_28>, q<fold_odd_28>, [x1, #-96]
    addp v<fold_hor_28>.2d, v<fold_even_28>.2d, v<fold_odd_28>.2d
    sub v<fold_mix_28>.2d, v<fold_sum_28>.2d, v<fold_hor_28>.2d
    uzp1 v<fold_low_28>.2d, v<fold_even_28>.2d, v<fold_odd_28>.2d
    uzp2 v<fold_prevodd_28>.2d, v<fold_odd_26>.2d, v<fold_even_28>.2d
    add v<fold_twice_28>.2d, v<fold_prevodd_28>.2d, v<fold_prevodd_28>.2d
    ext v<fold_previous_28>.16b, v<fold_mix_26>.16b, v<fold_mix_28>.16b, #8
    add v<fold_main_28>.2d, v<fold_low_28>.2d, v<fold_twice_28>.2d
    shl v<fold_tail_28>.2d, v<fold_mix_28>.2d, #36
    ubfx x6, x<column_carry_387>, #40, #17
    ssra v<fold_main_28>.2d, v<fold_previous_28>.2d, #28
    usra v<fold_main_28>.2d, v<fold_tail_28>.2d, #7
    add x<column_carry_391>, x<fold_raw_25>, x<column_carry_387>, asr #57
    stp q<fold_main_26>, q<fold_main_28>, [x8, #64] // @slothy:writes=[pair_26,pair_28]
    ldp x<fold_raw_26>, x<fold_raw_27>, [x8, #64] // @slothy:reads=[pair_26]
    orr x7, x6, x<column_carry_391>, lsl #17
    add x<column_carry_408>, x<fold_raw_26>, x<column_carry_391>, asr #57
    ubfx x6, x<column_carry_391>, #47, #10
    orr x6, x6, x<column_carry_408>, lsl #10
    stp x7, x6, [x0, #-336]
    ubfx x6, x<column_carry_408>, #54, #3
    add x<column_carry_412>, x<fold_raw_27>, x<column_carry_408>, asr #57
    ldp x<fold_raw_28>, x<fold_raw_29>, [x8, #80] // @slothy:reads=[pair_28]
    bfi x6, x<column_carry_412>, #3, #57
    add x<column_carry_428>, x<fold_raw_28>, x<column_carry_412>, asr #57
    add x<column_carry_431>, x<fold_raw_29>, x<column_carry_428>, asr #57
    orr x7, x6, x<column_carry_428>, lsl #60
    lsl x6, x<column_carry_428>, #7
    extr x6, x<column_carry_431>, x6, #11
    stp x7, x6, [x0, #-320]
    ldp q<fold_even_30>, q<fold_odd_30>, [x1, #-64]
    ldp q<fold_sum_30>, q<fold_sum_32>, [x2, #96]
    addp v<fold_hor_30>.2d, v<fold_even_30>.2d, v<fold_odd_30>.2d
    sub v<fold_mix_30>.2d, v<fold_sum_30>.2d, v<fold_hor_30>.2d
    uzp1 v<fold_low_30>.2d, v<fold_even_30>.2d, v<fold_odd_30>.2d
    uzp2 v<fold_prevodd_30>.2d, v<fold_odd_28>.2d, v<fold_even_30>.2d
    add v<fold_twice_30>.2d, v<fold_prevodd_30>.2d, v<fold_prevodd_30>.2d
    ext v<fold_previous_30>.16b, v<fold_mix_28>.16b, v<fold_mix_30>.16b, #8
    add v<fold_main_30>.2d, v<fold_low_30>.2d, v<fold_twice_30>.2d
    shl v<fold_tail_30>.2d, v<fold_mix_30>.2d, #36
    ssra v<fold_main_30>.2d, v<fold_previous_30>.2d, #28
    ldp q<fold_even_32>, q30, [x1, #-32]
    addp v<fold_hor_32>.2d, v<fold_even_32>.2d, v30.2d
    sub v31.2d, v<fold_sum_32>.2d, v<fold_hor_32>.2d
    usra v<fold_main_30>.2d, v<fold_tail_30>.2d, #7
    uzp1 v<fold_low_32>.2d, v<fold_even_32>.2d, v30.2d
    uzp2 v<fold_prevodd_32>.2d, v<fold_odd_30>.2d, v<fold_even_32>.2d
    add v<fold_twice_32>.2d, v<fold_prevodd_32>.2d, v<fold_prevodd_32>.2d
    ext v<fold_previous_32>.16b, v<fold_mix_30>.16b, v31.16b, #8
    add v<fold_main_32>.2d, v<fold_low_32>.2d, v<fold_twice_32>.2d
    shl v<fold_tail_32>.2d, v31.2d, #36
    ssra v<fold_main_32>.2d, v<fold_previous_32>.2d, #28
    usra v<fold_main_32>.2d, v<fold_tail_32>.2d, #7
    stp q<fold_main_30>, q<fold_main_32>, [x8, #96] // @slothy:writes=[pair_30,pair_32]
    ldp x<fold_raw_30>, x<fold_raw_31>, [x8, #96] // @slothy:reads=[pair_30]
    ubfx x6, x<column_carry_431>, #11, #46
    add x<column_carry_449>, x<fold_raw_30>, x<column_carry_431>, asr #57
    add x<column_carry_452>, x<fold_raw_31>, x<column_carry_449>, asr #57
    orr x7, x6, x<column_carry_449>, lsl #46
    ubfx x6, x<column_carry_449>, #18, #39
    orr x6, x6, x<column_carry_452>, lsl #39
    stp x7, x6, [x0, #-304]
    ldp x<fold_raw_32>, x<fold_raw_33>, [x8, #112] // @slothy:reads=[pair_32]
    lsl x6, x<column_carry_452>, #7
    add x<column_carry_470>, x<fold_raw_32>, x<column_carry_452>, asr #57
    extr x7, x<column_carry_470>, x6, #32
    lsl x6, x<column_carry_470>, #7
    add x5, x<fold_raw_33>, x<column_carry_470>, asr #57
    extr x6, x5, x6, #39
    stp x7, x6, [x0, #-288]
    ubfx x6, x5, #39, #18
slothy_zone1_end:
    // Fold columns 34 to 49.
slothy_zone2_begin:
    ldp q<fold_even_34>, q<fold_odd_34>, [x1, #0]
    ldp q<fold_sum_34>, q<fold_sum_36>, [x2, #128]
    addp v<fold_hor_34>.2d, v<fold_even_34>.2d, v<fold_odd_34>.2d
    sub v<fold_mix_34>.2d, v<fold_sum_34>.2d, v<fold_hor_34>.2d
    ext v<fold_previous_34>.16b, v31.16b, v<fold_mix_34>.16b, #8
    uzp1 v<fold_low_34>.2d, v<fold_even_34>.2d, v<fold_odd_34>.2d
    uzp2 v<fold_prevodd_34>.2d, v30.2d, v<fold_even_34>.2d
    add v<fold_twice_34>.2d, v<fold_prevodd_34>.2d, v<fold_prevodd_34>.2d
    add v<fold_main_34>.2d, v<fold_low_34>.2d, v<fold_twice_34>.2d
    shl v<fold_tail_34>.2d, v<fold_mix_34>.2d, #36
    ssra v<fold_main_34>.2d, v<fold_previous_34>.2d, #28
    usra v<fold_main_34>.2d, v<fold_tail_34>.2d, #7
    ldp q<fold_even_36>, q<fold_odd_36>, [x1, #32]
    addp v<fold_hor_36>.2d, v<fold_even_36>.2d, v<fold_odd_36>.2d
    sub v<fold_mix_36>.2d, v<fold_sum_36>.2d, v<fold_hor_36>.2d
    uzp1 v<fold_low_36>.2d, v<fold_even_36>.2d, v<fold_odd_36>.2d
    uzp2 v<fold_prevodd_36>.2d, v<fold_odd_34>.2d, v<fold_even_36>.2d
    ext v<fold_previous_36>.16b, v<fold_mix_34>.16b, v<fold_mix_36>.16b, #8
    add v<fold_twice_36>.2d, v<fold_prevodd_36>.2d, v<fold_prevodd_36>.2d
    add v<fold_main_36>.2d, v<fold_low_36>.2d, v<fold_twice_36>.2d
    shl v<fold_tail_36>.2d, v<fold_mix_36>.2d, #36
    ssra v<fold_main_36>.2d, v<fold_previous_36>.2d, #28
    usra v<fold_main_36>.2d, v<fold_tail_36>.2d, #7
    stp q<fold_main_34>, q<fold_main_36>, [x8, #0] // @slothy:writes=[pair_34,pair_36]
    ldp x<fold_raw_34>, x<fold_raw_35>, [x8, #0] // @slothy:reads=[pair_34]
    add x<column_carry_494>, x<fold_raw_34>, x5, asr #57
    orr x7, x6, x<column_carry_494>, lsl #18
    ubfx x6, x<column_carry_494>, #46, #11
    add x<column_carry_497>, x<fold_raw_35>, x<column_carry_494>, asr #57
    orr x6, x6, x<column_carry_497>, lsl #11
    stp x7, x6, [x0, #-272]
    ldp q<fold_even_38>, q<fold_odd_38>, [x1, #64]
    ldp q<fold_sum_38>, q<fold_sum_40>, [x2, #160]
    addp v<fold_hor_38>.2d, v<fold_even_38>.2d, v<fold_odd_38>.2d
    sub v<fold_mix_38>.2d, v<fold_sum_38>.2d, v<fold_hor_38>.2d
    uzp1 v<fold_low_38>.2d, v<fold_even_38>.2d, v<fold_odd_38>.2d
    uzp2 v<fold_prevodd_38>.2d, v<fold_odd_36>.2d, v<fold_even_38>.2d
    ext v<fold_previous_38>.16b, v<fold_mix_36>.16b, v<fold_mix_38>.16b, #8
    add v<fold_twice_38>.2d, v<fold_prevodd_38>.2d, v<fold_prevodd_38>.2d
    add v<fold_main_38>.2d, v<fold_low_38>.2d, v<fold_twice_38>.2d
    ssra v<fold_main_38>.2d, v<fold_previous_38>.2d, #28
    shl v<fold_tail_38>.2d, v<fold_mix_38>.2d, #36
    usra v<fold_main_38>.2d, v<fold_tail_38>.2d, #7
    ldp q<fold_even_40>, q<fold_odd_40>, [x1, #96]
    addp v<fold_hor_40>.2d, v<fold_even_40>.2d, v<fold_odd_40>.2d
    sub v<fold_mix_40>.2d, v<fold_sum_40>.2d, v<fold_hor_40>.2d
    uzp1 v<fold_low_40>.2d, v<fold_even_40>.2d, v<fold_odd_40>.2d
    uzp2 v<fold_prevodd_40>.2d, v<fold_odd_38>.2d, v<fold_even_40>.2d
    ldp x<fold_raw_36>, x<fold_raw_37>, [x8, #16] // @slothy:reads=[pair_36]
    ext v<fold_previous_40>.16b, v<fold_mix_38>.16b, v<fold_mix_40>.16b, #8
    add v<fold_twice_40>.2d, v<fold_prevodd_40>.2d, v<fold_prevodd_40>.2d
    add x<column_carry_515>, x<fold_raw_36>, x<column_carry_497>, asr #57
    add v<fold_main_40>.2d, v<fold_low_40>.2d, v<fold_twice_40>.2d
    ubfx x6, x<column_carry_497>, #53, #4
    bfi x6, x<column_carry_515>, #4, #57
    shl v<fold_tail_40>.2d, v<fold_mix_40>.2d, #36
    ssra v<fold_main_40>.2d, v<fold_previous_40>.2d, #28
    usra v<fold_main_40>.2d, v<fold_tail_40>.2d, #7
    add x<column_carry_517>, x<fold_raw_37>, x<column_carry_515>, asr #57
    stp q<fold_main_38>, q<fold_main_40>, [x8, #32] // @slothy:writes=[pair_38,pair_40]
    orr x7, x6, x<column_carry_517>, lsl #61
    ldp x<fold_raw_38>, x<fold_raw_39>, [x8, #32] // @slothy:reads=[pair_38]
    ubfx x6, x<column_carry_517>, #3, #54
    add x<column_carry_534>, x<fold_raw_38>, x<column_carry_517>, asr #57
    orr x6, x6, x<column_carry_534>, lsl #54
    stp x7, x6, [x0, #-256]
    lsl x6, x<column_carry_534>, #7
    add x<column_carry_538>, x<fold_raw_39>, x<column_carry_534>, asr #57
    extr x7, x<column_carry_538>, x6, #17
    ldp x<fold_raw_40>, x<fold_raw_41>, [x8, #48] // @slothy:reads=[pair_40]
    add x<column_carry_555>, x<fold_raw_40>, x<column_carry_538>, asr #57
    ubfx x6, x<column_carry_538>, #17, #40
    orr x6, x6, x<column_carry_555>, lsl #40
    stp x7, x6, [x0, #-240]
    ldp q<fold_even_42>, q<fold_odd_42>, [x1, #128]
    ldp q<fold_sum_42>, q<fold_sum_44>, [x2, #192]
    addp v<fold_hor_42>.2d, v<fold_even_42>.2d, v<fold_odd_42>.2d
    sub v<fold_mix_42>.2d, v<fold_sum_42>.2d, v<fold_hor_42>.2d
    uzp1 v<fold_low_42>.2d, v<fold_even_42>.2d, v<fold_odd_42>.2d
    uzp2 v<fold_prevodd_42>.2d, v<fold_odd_40>.2d, v<fold_even_42>.2d
    add v<fold_twice_42>.2d, v<fold_prevodd_42>.2d, v<fold_prevodd_42>.2d
    ext v<fold_previous_42>.16b, v<fold_mix_40>.16b, v<fold_mix_42>.16b, #8
    add v<fold_main_42>.2d, v<fold_low_42>.2d, v<fold_twice_42>.2d
    shl v<fold_tail_42>.2d, v<fold_mix_42>.2d, #36
    ssra v<fold_main_42>.2d, v<fold_previous_42>.2d, #28
    usra v<fold_main_42>.2d, v<fold_tail_42>.2d, #7
    ldp q<fold_even_44>, q<fold_odd_44>, [x1, #160]
    addp v<fold_hor_44>.2d, v<fold_even_44>.2d, v<fold_odd_44>.2d
    sub v<fold_mix_44>.2d, v<fold_sum_44>.2d, v<fold_hor_44>.2d
    uzp1 v<fold_low_44>.2d, v<fold_even_44>.2d, v<fold_odd_44>.2d
    uzp2 v<fold_prevodd_44>.2d, v<fold_odd_42>.2d, v<fold_even_44>.2d
    ubfx x6, x<column_carry_555>, #24, #33
    add v<fold_twice_44>.2d, v<fold_prevodd_44>.2d, v<fold_prevodd_44>.2d
    ext v<fold_previous_44>.16b, v<fold_mix_42>.16b, v<fold_mix_44>.16b, #8
    add v<fold_main_44>.2d, v<fold_low_44>.2d, v<fold_twice_44>.2d
    shl v<fold_tail_44>.2d, v<fold_mix_44>.2d, #36
    ssra v<fold_main_44>.2d, v<fold_previous_44>.2d, #28
    usra v<fold_main_44>.2d, v<fold_tail_44>.2d, #7
    add x<column_carry_559>, x<fold_raw_41>, x<column_carry_555>, asr #57
    stp q<fold_main_42>, q<fold_main_44>, [x8, #64] // @slothy:writes=[pair_42,pair_44]
    orr x7, x6, x<column_carry_559>, lsl #33
    lsl x6, x<column_carry_559>, #7
    ldp x<fold_raw_42>, x<fold_raw_43>, [x8, #64] // @slothy:reads=[pair_42]
    add x<column_carry_576>, x<fold_raw_42>, x<column_carry_559>, asr #57
    extr x6, x<column_carry_576>, x6, #38
    stp x7, x6, [x0, #-224]
    lsl x6, x<column_carry_576>, #7
    add x<column_carry_580>, x<fold_raw_43>, x<column_carry_576>, asr #57
    extr x7, x<column_carry_580>, x6, #45
    ldp x<fold_raw_44>, x<fold_raw_45>, [x8, #80] // @slothy:reads=[pair_44]
    add x<column_carry_597>, x<fold_raw_44>, x<column_carry_580>, asr #57
    ubfx x6, x<column_carry_580>, #45, #12
    orr x6, x6, x<column_carry_597>, lsl #12
    stp x7, x6, [x0, #-208]
    ldp q<fold_even_46>, q<fold_odd_46>, [x1, #192]
    ldp q<fold_sum_46>, q<fold_sum_48>, [x2, #224]
    addp v<fold_hor_46>.2d, v<fold_even_46>.2d, v<fold_odd_46>.2d
    sub v<fold_mix_46>.2d, v<fold_sum_46>.2d, v<fold_hor_46>.2d
    uzp1 v<fold_low_46>.2d, v<fold_even_46>.2d, v<fold_odd_46>.2d
    uzp2 v<fold_prevodd_46>.2d, v<fold_odd_44>.2d, v<fold_even_46>.2d
    add v<fold_twice_46>.2d, v<fold_prevodd_46>.2d, v<fold_prevodd_46>.2d
    ext v<fold_previous_46>.16b, v<fold_mix_44>.16b, v<fold_mix_46>.16b, #8
    add v<fold_main_46>.2d, v<fold_low_46>.2d, v<fold_twice_46>.2d
    shl v<fold_tail_46>.2d, v<fold_mix_46>.2d, #36
    ssra v<fold_main_46>.2d, v<fold_previous_46>.2d, #28
    usra v<fold_main_46>.2d, v<fold_tail_46>.2d, #7
    ldp q<fold_even_48>, q30, [x1, #224]
    addp v<fold_hor_48>.2d, v<fold_even_48>.2d, v30.2d
    sub v31.2d, v<fold_sum_48>.2d, v<fold_hor_48>.2d
    uzp1 v<fold_low_48>.2d, v<fold_even_48>.2d, v30.2d
    uzp2 v<fold_prevodd_48>.2d, v<fold_odd_46>.2d, v<fold_even_48>.2d
    add v<fold_twice_48>.2d, v<fold_prevodd_48>.2d, v<fold_prevodd_48>.2d
    ext v<fold_previous_48>.16b, v<fold_mix_46>.16b, v31.16b, #8
    add v<fold_main_48>.2d, v<fold_low_48>.2d, v<fold_twice_48>.2d
    shl v<fold_tail_48>.2d, v31.2d, #36
    ssra v<fold_main_48>.2d, v<fold_previous_48>.2d, #28
    ubfx x6, x<column_carry_597>, #52, #5
    add x<column_carry_601>, x<fold_raw_45>, x<column_carry_597>, asr #57
    usra v<fold_main_48>.2d, v<fold_tail_48>.2d, #7
    stp q<fold_main_46>, q<fold_main_48>, [x8, #96] // @slothy:writes=[pair_46,pair_48]
    ldp x<fold_raw_46>, x<fold_raw_47>, [x8, #96] // @slothy:reads=[pair_46]
    bfi x6, x<column_carry_601>, #5, #57
    add x<column_carry_617>, x<fold_raw_46>, x<column_carry_601>, asr #57
    orr x7, x6, x<column_carry_617>, lsl #62
    ubfx x6, x<column_carry_617>, #2, #55
    add x<column_carry_620>, x<fold_raw_47>, x<column_carry_617>, asr #57
    orr x6, x6, x<column_carry_620>, lsl #55
    stp x7, x6, [x0, #-192]
    ldp x<fold_raw_48>, x<fold_raw_49>, [x8, #112] // @slothy:reads=[pair_48]
    ubfx x6, x<column_carry_620>, #9, #48
    add x<column_carry_638>, x<fold_raw_48>, x<column_carry_620>, asr #57
    add x5, x<fold_raw_49>, x<column_carry_638>, asr #57
    orr x7, x6, x<column_carry_638>, lsl #48
    lsl x6, x<column_carry_638>, #7
    extr x6, x5, x6, #23
    stp x7, x6, [x0, #-176]
    ubfx x6, x5, #23, #34
slothy_zone2_end:
    // Fold columns 50 to 53.
slothy_zone3_begin:
    ldp q<fold_sum_50>, q<fold_sum_52>, [x2, #256]
    ldp q<fold_even_50>, q<fold_odd_50>, [x1, #256]
    uzp2 v<fold_prevodd_50>.2d, v30.2d, v<fold_even_50>.2d
    addp v<fold_hor_50>.2d, v<fold_even_50>.2d, v<fold_odd_50>.2d
    sub v<fold_mix_50>.2d, v<fold_sum_50>.2d, v<fold_hor_50>.2d
    add v<fold_twice_50>.2d, v<fold_prevodd_50>.2d, v<fold_prevodd_50>.2d
    ldp q<fold_even_52>, q30, [x1, #288]
    uzp1 v<fold_low_50>.2d, v<fold_even_50>.2d, v<fold_odd_50>.2d
    uzp2 v<fold_prevodd_52>.2d, v<fold_odd_50>.2d, v<fold_even_52>.2d
    add v<fold_twice_52>.2d, v<fold_prevodd_52>.2d, v<fold_prevodd_52>.2d
    add v<fold_main_50>.2d, v<fold_low_50>.2d, v<fold_twice_50>.2d
    uzp1 v<fold_low_52>.2d, v<fold_even_52>.2d, v30.2d
    addp v<fold_hor_52>.2d, v<fold_even_52>.2d, v30.2d
    add v<fold_main_52>.2d, v<fold_low_52>.2d, v<fold_twice_52>.2d
    ext v<fold_previous_50>.16b, v31.16b, v<fold_mix_50>.16b, #8
    sub v31.2d, v<fold_sum_52>.2d, v<fold_hor_52>.2d
    ext v<fold_previous_52>.16b, v<fold_mix_50>.16b, v31.16b, #8
    shl v<fold_tail_50>.2d, v<fold_mix_50>.2d, #36
    ssra v<fold_main_50>.2d, v<fold_previous_50>.2d, #28
    shl v<fold_tail_52>.2d, v31.2d, #36
    ssra v<fold_main_52>.2d, v<fold_previous_52>.2d, #28
    usra v<fold_main_50>.2d, v<fold_tail_50>.2d, #7
    usra v<fold_main_52>.2d, v<fold_tail_52>.2d, #7
    stp q<fold_main_50>, q<fold_main_52>, [x8, #0] // @slothy:writes=[pair_50,pair_52]
    ldp x<fold_raw_50>, x<fold_raw_51>, [x8, #0] // @slothy:reads=[pair_50]
    add x<column_carry_662>, x<fold_raw_50>, x5, asr #57
    orr x7, x6, x<column_carry_662>, lsl #34
    add x<column_carry_665>, x<fold_raw_51>, x<column_carry_662>, asr #57
    ubfx x6, x<column_carry_662>, #30, #27
    orr x6, x6, x<column_carry_665>, lsl #27
    stp x7, x6, [x0, #-160]
    ldp x<fold_raw_52>, x<fold_raw_53>, [x8, #16] // @slothy:reads=[pair_52]
    lsl x6, x<column_carry_665>, #7
    add x<column_carry_683>, x<fold_raw_52>, x<column_carry_665>, asr #57
    extr x7, x<column_carry_683>, x6, #44
    add x5, x<fold_raw_53>, x<column_carry_683>, asr #57
    lsl x6, x<column_carry_683>, #7
    extr x6, x5, x6, #51
    stp x7, x6, [x0, #-144]
    ubfx x6, x5, #51, #6
slothy_zone3_end:
    add x1, x23, #2, lsl #12
    add x1, x1, #3152
    add x2, x1, #1616
    // Fold columns 54 to 71.
slothy_zone4_begin:
    ldp q<fold_sum_54>, q<fold_sum_56>, [x2, #0]
    ldp q<fold_even_54>, q<fold_odd_54>, [x1, #-256]
    addp v<fold_hor_54>.2d, v<fold_even_54>.2d, v<fold_odd_54>.2d
    sub v<fold_mix_54>.2d, v<fold_sum_54>.2d, v<fold_hor_54>.2d
    uzp1 v<fold_low_54>.2d, v<fold_even_54>.2d, v<fold_odd_54>.2d
    uzp2 v<fold_prevodd_54>.2d, v30.2d, v<fold_even_54>.2d
    add v<fold_twice_54>.2d, v<fold_prevodd_54>.2d, v<fold_prevodd_54>.2d
    add v<fold_main_54>.2d, v<fold_low_54>.2d, v<fold_twice_54>.2d
    shl v<fold_tail_54>.2d, v<fold_mix_54>.2d, #36
    ext v<fold_previous_54>.16b, v31.16b, v<fold_mix_54>.16b, #8
    ssra v<fold_main_54>.2d, v<fold_previous_54>.2d, #28
    usra v<fold_main_54>.2d, v<fold_tail_54>.2d, #7
    ldp q<fold_even_56>, q<fold_odd_56>, [x1, #-224]
    addp v<fold_hor_56>.2d, v<fold_even_56>.2d, v<fold_odd_56>.2d
    sub v<fold_mix_56>.2d, v<fold_sum_56>.2d, v<fold_hor_56>.2d
    uzp1 v<fold_low_56>.2d, v<fold_even_56>.2d, v<fold_odd_56>.2d
    uzp2 v<fold_prevodd_56>.2d, v<fold_odd_54>.2d, v<fold_even_56>.2d
    ext v<fold_previous_56>.16b, v<fold_mix_54>.16b, v<fold_mix_56>.16b, #8
    add v<fold_twice_56>.2d, v<fold_prevodd_56>.2d, v<fold_prevodd_56>.2d
    add v<fold_main_56>.2d, v<fold_low_56>.2d, v<fold_twice_56>.2d
    shl v<fold_tail_56>.2d, v<fold_mix_56>.2d, #36
    ssra v<fold_main_56>.2d, v<fold_previous_56>.2d, #28
    usra v<fold_main_56>.2d, v<fold_tail_56>.2d, #7
    stp q<fold_main_54>, q<fold_main_56>, [x8, #0] // @slothy:writes=[pair_54,pair_56]
    ldp x<fold_raw_54>, x<fold_raw_55>, [x8, #0] // @slothy:reads=[pair_54]
    add x<column_carry_710>, x<fold_raw_54>, x5, asr #57
    bfi x6, x<column_carry_710>, #6, #57
    add x<column_carry_712>, x<fold_raw_55>, x<column_carry_710>, asr #57
    ldp x<fold_raw_56>, x<fold_raw_57>, [x8, #16] // @slothy:reads=[pair_56]
    orr x7, x6, x<column_carry_712>, lsl #63
    add x<column_carry_729>, x<fold_raw_56>, x<column_carry_712>, asr #57
    ubfx x6, x<column_carry_712>, #1, #56
    orr x6, x6, x<column_carry_729>, lsl #56
    stp x7, x6, [x0, #-128]
    ldp q<fold_even_58>, q<fold_odd_58>, [x1, #-192]
    ldp q<fold_sum_58>, q<fold_sum_60>, [x2, #32]
    addp v<fold_hor_58>.2d, v<fold_even_58>.2d, v<fold_odd_58>.2d
    sub v<fold_mix_58>.2d, v<fold_sum_58>.2d, v<fold_hor_58>.2d
    uzp1 v<fold_low_58>.2d, v<fold_even_58>.2d, v<fold_odd_58>.2d
    uzp2 v<fold_prevodd_58>.2d, v<fold_odd_56>.2d, v<fold_even_58>.2d
    ext v<fold_previous_58>.16b, v<fold_mix_56>.16b, v<fold_mix_58>.16b, #8
    add v<fold_twice_58>.2d, v<fold_prevodd_58>.2d, v<fold_prevodd_58>.2d
    add v<fold_main_58>.2d, v<fold_low_58>.2d, v<fold_twice_58>.2d
    ssra v<fold_main_58>.2d, v<fold_previous_58>.2d, #28
    shl v<fold_tail_58>.2d, v<fold_mix_58>.2d, #36
    usra v<fold_main_58>.2d, v<fold_tail_58>.2d, #7
    ldp q<fold_even_60>, q<fold_odd_60>, [x1, #-160]
    addp v<fold_hor_60>.2d, v<fold_even_60>.2d, v<fold_odd_60>.2d
    sub v<fold_mix_60>.2d, v<fold_sum_60>.2d, v<fold_hor_60>.2d
    uzp1 v<fold_low_60>.2d, v<fold_even_60>.2d, v<fold_odd_60>.2d
    uzp2 v<fold_prevodd_60>.2d, v<fold_odd_58>.2d, v<fold_even_60>.2d
    ext v<fold_previous_60>.16b, v<fold_mix_58>.16b, v<fold_mix_60>.16b, #8
    add v<fold_twice_60>.2d, v<fold_prevodd_60>.2d, v<fold_prevodd_60>.2d
    add v<fold_main_60>.2d, v<fold_low_60>.2d, v<fold_twice_60>.2d
    ubfx x6, x<column_carry_729>, #8, #49
    shl v<fold_tail_60>.2d, v<fold_mix_60>.2d, #36
    ssra v<fold_main_60>.2d, v<fold_previous_60>.2d, #28
    usra v<fold_main_60>.2d, v<fold_tail_60>.2d, #7
    add x<column_carry_733>, x<fold_raw_57>, x<column_carry_729>, asr #57
    stp q<fold_main_58>, q<fold_main_60>, [x8, #32] // @slothy:writes=[pair_58,pair_60]
    orr x7, x6, x<column_carry_733>, lsl #49
    ldp x<fold_raw_58>, x<fold_raw_59>, [x8, #32] // @slothy:reads=[pair_58]
    ubfx x6, x<column_carry_733>, #15, #42
    add x<column_carry_750>, x<fold_raw_58>, x<column_carry_733>, asr #57
    orr x6, x6, x<column_carry_750>, lsl #42
    stp x7, x6, [x0, #-112]
    lsl x6, x<column_carry_750>, #7
    add x<column_carry_754>, x<fold_raw_59>, x<column_carry_750>, asr #57
    ldp x<fold_raw_60>, x<fold_raw_61>, [x8, #48] // @slothy:reads=[pair_60]
    add x<column_carry_771>, x<fold_raw_60>, x<column_carry_754>, asr #57
    extr x7, x<column_carry_754>, x6, #29
    ubfx x6, x<column_carry_754>, #29, #28
    orr x6, x6, x<column_carry_771>, lsl #28
    stp x7, x6, [x0, #-96]
    ldp q<fold_even_62>, q<fold_odd_62>, [x1, #-128]
    ldp q<fold_sum_62>, q<fold_sum_64>, [x2, #64]
    addp v<fold_hor_62>.2d, v<fold_even_62>.2d, v<fold_odd_62>.2d
    sub v<fold_mix_62>.2d, v<fold_sum_62>.2d, v<fold_hor_62>.2d
    uzp1 v<fold_low_62>.2d, v<fold_even_62>.2d, v<fold_odd_62>.2d
    uzp2 v<fold_prevodd_62>.2d, v<fold_odd_60>.2d, v<fold_even_62>.2d
    add v<fold_twice_62>.2d, v<fold_prevodd_62>.2d, v<fold_prevodd_62>.2d
    ext v<fold_previous_62>.16b, v<fold_mix_60>.16b, v<fold_mix_62>.16b, #8
    add v<fold_main_62>.2d, v<fold_low_62>.2d, v<fold_twice_62>.2d
    shl v<fold_tail_62>.2d, v<fold_mix_62>.2d, #36
    ssra v<fold_main_62>.2d, v<fold_previous_62>.2d, #28
    usra v<fold_main_62>.2d, v<fold_tail_62>.2d, #7
    add x<column_carry_775>, x<fold_raw_61>, x<column_carry_771>, asr #57
    ldp q<fold_even_64>, q<fold_odd_64>, [x1, #-96]
    addp v<fold_hor_64>.2d, v<fold_even_64>.2d, v<fold_odd_64>.2d
    sub v<fold_mix_64>.2d, v<fold_sum_64>.2d, v<fold_hor_64>.2d
    uzp1 v<fold_low_64>.2d, v<fold_even_64>.2d, v<fold_odd_64>.2d
    uzp2 v<fold_prevodd_64>.2d, v<fold_odd_62>.2d, v<fold_even_64>.2d
    add v<fold_twice_64>.2d, v<fold_prevodd_64>.2d, v<fold_prevodd_64>.2d
    ext v<fold_previous_64>.16b, v<fold_mix_62>.16b, v<fold_mix_64>.16b, #8
    add v<fold_main_64>.2d, v<fold_low_64>.2d, v<fold_twice_64>.2d
    shl v<fold_tail_64>.2d, v<fold_mix_64>.2d, #36
    ubfx x6, x<column_carry_771>, #36, #21
    ssra v<fold_main_64>.2d, v<fold_previous_64>.2d, #28
    usra v<fold_main_64>.2d, v<fold_tail_64>.2d, #7
    stp q<fold_main_62>, q<fold_main_64>, [x8, #64] // @slothy:writes=[pair_62,pair_64]
    orr x7, x6, x<column_carry_775>, lsl #21
    lsl x6, x<column_carry_775>, #7
    ldp x<fold_raw_62>, x<fold_raw_63>, [x8, #64] // @slothy:reads=[pair_62]
    add x<column_carry_792>, x<fold_raw_62>, x<column_carry_775>, asr #57
    extr x6, x<column_carry_792>, x6, #50
    stp x7, x6, [x0, #-80]
    lsl x6, x<column_carry_792>, #7
    add x<column_carry_796>, x<fold_raw_63>, x<column_carry_792>, asr #57
    extr x7, x<column_carry_796>, x6, #57
    ldp x<fold_raw_64>, x<fold_raw_65>, [x8, #80] // @slothy:reads=[pair_64]
    add x<column_carry_812>, x<fold_raw_64>, x<column_carry_796>, asr #57
    and x6, x<column_carry_812>, #0x1ffffffffffffff
    add x<column_carry_814>, x<fold_raw_65>, x<column_carry_812>, asr #57
    orr x6, x6, x<column_carry_814>, lsl #57
    stp x7, x6, [x0, #-64]
    ldp q<fold_even_66>, q<fold_odd_66>, [x1, #-64]
    ldp q<fold_sum_66>, q<fold_sum_68>, [x2, #96]
    addp v<fold_hor_66>.2d, v<fold_even_66>.2d, v<fold_odd_66>.2d
    sub v<fold_mix_66>.2d, v<fold_sum_66>.2d, v<fold_hor_66>.2d
    uzp1 v<fold_low_66>.2d, v<fold_even_66>.2d, v<fold_odd_66>.2d
    uzp2 v<fold_prevodd_66>.2d, v<fold_odd_64>.2d, v<fold_even_66>.2d
    ext v<fold_previous_66>.16b, v<fold_mix_64>.16b, v<fold_mix_66>.16b, #8
    add v<fold_twice_66>.2d, v<fold_prevodd_66>.2d, v<fold_prevodd_66>.2d
    add v<fold_main_66>.2d, v<fold_low_66>.2d, v<fold_twice_66>.2d
    shl v<fold_tail_66>.2d, v<fold_mix_66>.2d, #36
    ssra v<fold_main_66>.2d, v<fold_previous_66>.2d, #28
    usra v<fold_main_66>.2d, v<fold_tail_66>.2d, #7
    ldp q<fold_even_68>, q<fold_odd_68>, [x1, #-32]
    addp v<fold_hor_68>.2d, v<fold_even_68>.2d, v<fold_odd_68>.2d
    sub v<fold_mix_68>.2d, v<fold_sum_68>.2d, v<fold_hor_68>.2d
    uzp1 v<fold_low_68>.2d, v<fold_even_68>.2d, v<fold_odd_68>.2d
    uzp2 v<fold_prevodd_68>.2d, v<fold_odd_66>.2d, v<fold_even_68>.2d
    add v<fold_twice_68>.2d, v<fold_prevodd_68>.2d, v<fold_prevodd_68>.2d
    add v<fold_main_68>.2d, v<fold_low_68>.2d, v<fold_twice_68>.2d
    ext v<fold_previous_68>.16b, v<fold_mix_66>.16b, v<fold_mix_68>.16b, #8
    ssra v<fold_main_68>.2d, v<fold_previous_68>.2d, #28
    shl v<fold_tail_68>.2d, v<fold_mix_68>.2d, #36
    usra v<fold_main_68>.2d, v<fold_tail_68>.2d, #7
    stp q<fold_main_66>, q<fold_main_68>, [x8, #96] // @slothy:writes=[pair_66,pair_68]
    ubfx x6, x<column_carry_814>, #7, #50
    ldp x<fold_raw_66>, x<fold_raw_67>, [x8, #96] // @slothy:reads=[pair_66]
    add x<column_carry_832>, x<fold_raw_66>, x<column_carry_814>, asr #57
    orr x7, x6, x<column_carry_832>, lsl #50
    ubfx x6, x<column_carry_832>, #14, #43
    add x<column_carry_835>, x<fold_raw_67>, x<column_carry_832>, asr #57
    orr x6, x6, x<column_carry_835>, lsl #43
    stp x7, x6, [x0, #-48]
    lsl x6, x<column_carry_835>, #7
    ldp x<fold_raw_68>, x<fold_raw_69>, [x8, #112] // @slothy:reads=[pair_68]
    add x<column_carry_853>, x<fold_raw_68>, x<column_carry_835>, asr #57
    extr x7, x<column_carry_853>, x6, #28
    ubfx x6, x<column_carry_853>, #28, #29
    add x<column_carry_856>, x<fold_raw_69>, x<column_carry_853>, asr #57
    orr x6, x6, x<column_carry_856>, lsl #29
    stp x7, x6, [x0, #-32]
    ldr q<fold_sum_70>, [x2, #128]
    ldp q<fold_even_70>, q30, [x1, #0]
    addp v<fold_hor_70>.2d, v<fold_even_70>.2d, v30.2d
    sub v31.2d, v<fold_sum_70>.2d, v<fold_hor_70>.2d
    uzp1 v<fold_low_70>.2d, v<fold_even_70>.2d, v30.2d
    uzp2 v<fold_prevodd_70>.2d, v<fold_odd_68>.2d, v<fold_even_70>.2d
    add v<fold_twice_70>.2d, v<fold_prevodd_70>.2d, v<fold_prevodd_70>.2d
    ext v<fold_previous_70>.16b, v<fold_mix_68>.16b, v31.16b, #8
    add v<fold_main_70>.2d, v<fold_low_70>.2d, v<fold_twice_70>.2d
    ssra v<fold_main_70>.2d, v<fold_previous_70>.2d, #28
    shl v<fold_tail_70>.2d, v31.2d, #36
    usra v<fold_main_70>.2d, v<fold_tail_70>.2d, #7
    str q<fold_main_70>, [x8, #128] // @slothy:writes=[pair_70]
    ldp x<fold_raw_70>, x<fold_raw_71>, [x8, #128] // @slothy:reads=[pair_70]
    ubfx x6, x<column_carry_856>, #35, #22
    add x<column_carry_874>, x<fold_raw_70>, x<column_carry_856>, asr #57
    add x5, x<fold_raw_71>, x<column_carry_874>, asr #57
    orr x7, x6, x<column_carry_874>, lsl #22
    lsl x6, x<column_carry_874>, #7
    extr x6, x5, x6, #49
    stp x7, x6, [x0, #-16]
    lsl x6, x5, #7
slothy_zone4_end:
    add x1, x23, #2, lsl #12
    add x1, x1, #3440
    add x2, x1, #1472
    // Fold columns 72 to 87.
slothy_zone5_begin:
    ldp q<fold_even_72>, q<fold_odd_72>, [x1, #-256]
    ldp q<fold_sum_72>, q<fold_sum_74>, [x2, #0]
    addp v<fold_hor_72>.2d, v<fold_even_72>.2d, v<fold_odd_72>.2d
    sub v<fold_mix_72>.2d, v<fold_sum_72>.2d, v<fold_hor_72>.2d
    ext v<fold_previous_72>.16b, v31.16b, v<fold_mix_72>.16b, #8
    uzp1 v<fold_low_72>.2d, v<fold_even_72>.2d, v<fold_odd_72>.2d
    uzp2 v<fold_prevodd_72>.2d, v30.2d, v<fold_even_72>.2d
    add v<fold_twice_72>.2d, v<fold_prevodd_72>.2d, v<fold_prevodd_72>.2d
    add v<fold_main_72>.2d, v<fold_low_72>.2d, v<fold_twice_72>.2d
    ssra v<fold_main_72>.2d, v<fold_previous_72>.2d, #28
    ldp q<fold_even_74>, q<fold_odd_74>, [x1, #-224]
    addp v<fold_hor_74>.2d, v<fold_even_74>.2d, v<fold_odd_74>.2d
    sub v<fold_mix_74>.2d, v<fold_sum_74>.2d, v<fold_hor_74>.2d
    uzp1 v<fold_low_74>.2d, v<fold_even_74>.2d, v<fold_odd_74>.2d
    uzp2 v<fold_prevodd_74>.2d, v<fold_odd_72>.2d, v<fold_even_74>.2d
    add v<fold_twice_74>.2d, v<fold_prevodd_74>.2d, v<fold_prevodd_74>.2d
    ext v<fold_previous_74>.16b, v<fold_mix_72>.16b, v<fold_mix_74>.16b, #8
    add v<fold_main_74>.2d, v<fold_low_74>.2d, v<fold_twice_74>.2d
    ssra v<fold_main_74>.2d, v<fold_previous_74>.2d, #28
    shl v<fold_tail_74>.2d, v<fold_mix_74>.2d, #36
    shl v<fold_tail_72>.2d, v<fold_mix_72>.2d, #36
    usra v<fold_main_72>.2d, v<fold_tail_72>.2d, #7
    usra v<fold_main_74>.2d, v<fold_tail_74>.2d, #7
    stp q<fold_main_72>, q<fold_main_74>, [x8, #0] // @slothy:writes=[pair_72,pair_74]
    ldp x<fold_raw_72>, x<fold_raw_73>, [x8, #0] // @slothy:reads=[pair_72]
    add x<column_carry_901>, x<fold_raw_72>, x5, asr #57
    extr x7, x<column_carry_901>, x6, #56
    ubfx x6, x<column_carry_901>, #56, #1
    add x<column_carry_904>, x<fold_raw_73>, x<column_carry_901>, asr #57
    bfi x6, x<column_carry_904>, #1, #57
    ldp x<fold_raw_74>, x<fold_raw_75>, [x8, #16] // @slothy:reads=[pair_74]
    add x<column_carry_920>, x<fold_raw_74>, x<column_carry_904>, asr #57
    orr x6, x6, x<column_carry_920>, lsl #58
    stp x7, x6, [x0, #0]
    ldp q<fold_even_76>, q<fold_odd_76>, [x1, #-192]
    ldp q<fold_sum_76>, q<fold_sum_78>, [x2, #32]
    addp v<fold_hor_76>.2d, v<fold_even_76>.2d, v<fold_odd_76>.2d
    sub v<fold_mix_76>.2d, v<fold_sum_76>.2d, v<fold_hor_76>.2d
    uzp1 v<fold_low_76>.2d, v<fold_even_76>.2d, v<fold_odd_76>.2d
    uzp2 v<fold_prevodd_76>.2d, v<fold_odd_74>.2d, v<fold_even_76>.2d
    add x<column_carry_924>, x<fold_raw_75>, x<column_carry_920>, asr #57
    ext v<fold_previous_76>.16b, v<fold_mix_74>.16b, v<fold_mix_76>.16b, #8
    add v<fold_twice_76>.2d, v<fold_prevodd_76>.2d, v<fold_prevodd_76>.2d
    add v<fold_main_76>.2d, v<fold_low_76>.2d, v<fold_twice_76>.2d
    ssra v<fold_main_76>.2d, v<fold_previous_76>.2d, #28
    shl v<fold_tail_76>.2d, v<fold_mix_76>.2d, #36
    usra v<fold_main_76>.2d, v<fold_tail_76>.2d, #7
    ldp q<fold_even_78>, q<fold_odd_78>, [x1, #-160]
    addp v<fold_hor_78>.2d, v<fold_even_78>.2d, v<fold_odd_78>.2d
    sub v<fold_mix_78>.2d, v<fold_sum_78>.2d, v<fold_hor_78>.2d
    uzp1 v<fold_low_78>.2d, v<fold_even_78>.2d, v<fold_odd_78>.2d
    uzp2 v<fold_prevodd_78>.2d, v<fold_odd_76>.2d, v<fold_even_78>.2d
    ext v<fold_previous_78>.16b, v<fold_mix_76>.16b, v<fold_mix_78>.16b, #8
    add v<fold_twice_78>.2d, v<fold_prevodd_78>.2d, v<fold_prevodd_78>.2d
    add v<fold_main_78>.2d, v<fold_low_78>.2d, v<fold_twice_78>.2d
    ubfx x6, x<column_carry_920>, #6, #51
    shl v<fold_tail_78>.2d, v<fold_mix_78>.2d, #36
    ssra v<fold_main_78>.2d, v<fold_previous_78>.2d, #28
    usra v<fold_main_78>.2d, v<fold_tail_78>.2d, #7
    stp q<fold_main_76>, q<fold_main_78>, [x8, #32] // @slothy:writes=[pair_76,pair_78]
    orr x7, x6, x<column_carry_924>, lsl #51
    ldp x<fold_raw_76>, x<fold_raw_77>, [x8, #32] // @slothy:reads=[pair_76]
    ubfx x6, x<column_carry_924>, #13, #44
    add x<column_carry_941>, x<fold_raw_76>, x<column_carry_924>, asr #57
    orr x6, x6, x<column_carry_941>, lsl #44
    stp x7, x6, [x0, #16]
    ubfx x6, x<column_carry_941>, #20, #37
    add x<column_carry_945>, x<fold_raw_77>, x<column_carry_941>, asr #57
    orr x7, x6, x<column_carry_945>, lsl #37
    ldp x<fold_raw_78>, x<fold_raw_79>, [x8, #48] // @slothy:reads=[pair_78]
    add x<column_carry_962>, x<fold_raw_78>, x<column_carry_945>, asr #57
    lsl x6, x<column_carry_945>, #7
    extr x6, x<column_carry_962>, x6, #34
    stp x7, x6, [x0, #32]
    ldp q<fold_even_80>, q<fold_odd_80>, [x1, #-128]
    ldp q<fold_sum_80>, q<fold_sum_82>, [x2, #64]
    addp v<fold_hor_80>.2d, v<fold_even_80>.2d, v<fold_odd_80>.2d
    sub v<fold_mix_80>.2d, v<fold_sum_80>.2d, v<fold_hor_80>.2d
    uzp1 v<fold_low_80>.2d, v<fold_even_80>.2d, v<fold_odd_80>.2d
    uzp2 v<fold_prevodd_80>.2d, v<fold_odd_78>.2d, v<fold_even_80>.2d
    add v<fold_twice_80>.2d, v<fold_prevodd_80>.2d, v<fold_prevodd_80>.2d
    ext v<fold_previous_80>.16b, v<fold_mix_78>.16b, v<fold_mix_80>.16b, #8
    add v<fold_main_80>.2d, v<fold_low_80>.2d, v<fold_twice_80>.2d
    shl v<fold_tail_80>.2d, v<fold_mix_80>.2d, #36
    ssra v<fold_main_80>.2d, v<fold_previous_80>.2d, #28
    usra v<fold_main_80>.2d, v<fold_tail_80>.2d, #7
    ldp q<fold_even_82>, q<fold_odd_82>, [x1, #-96]
    addp v<fold_hor_82>.2d, v<fold_even_82>.2d, v<fold_odd_82>.2d
    sub v<fold_mix_82>.2d, v<fold_sum_82>.2d, v<fold_hor_82>.2d
    uzp1 v<fold_low_82>.2d, v<fold_even_82>.2d, v<fold_odd_82>.2d
    uzp2 v<fold_prevodd_82>.2d, v<fold_odd_80>.2d, v<fold_even_82>.2d
    add v<fold_twice_82>.2d, v<fold_prevodd_82>.2d, v<fold_prevodd_82>.2d
    ext v<fold_previous_82>.16b, v<fold_mix_80>.16b, v<fold_mix_82>.16b, #8
    add v<fold_main_82>.2d, v<fold_low_82>.2d, v<fold_twice_82>.2d
    ubfx x6, x<column_carry_962>, #34, #23
    shl v<fold_tail_82>.2d, v<fold_mix_82>.2d, #36
    ssra v<fold_main_82>.2d, v<fold_previous_82>.2d, #28
    usra v<fold_main_82>.2d, v<fold_tail_82>.2d, #7
    add x<column_carry_966>, x<fold_raw_79>, x<column_carry_962>, asr #57
    stp q<fold_main_80>, q<fold_main_82>, [x8, #64] // @slothy:writes=[pair_80,pair_82]
    orr x7, x6, x<column_carry_966>, lsl #23
    ubfx x6, x<column_carry_966>, #41, #16
    ldp x<fold_raw_80>, x<fold_raw_81>, [x8, #64] // @slothy:reads=[pair_80]
    add x<column_carry_983>, x<fold_raw_80>, x<column_carry_966>, asr #57
    orr x6, x6, x<column_carry_983>, lsl #16
    stp x7, x6, [x0, #48]
    add x<column_carry_987>, x<fold_raw_81>, x<column_carry_983>, asr #57
    lsl x6, x<column_carry_983>, #7
    ldp x<fold_raw_82>, x<fold_raw_83>, [x8, #80] // @slothy:reads=[pair_82]
    add x<column_carry_1004>, x<fold_raw_82>, x<column_carry_987>, asr #57
    extr x7, x<column_carry_987>, x6, #55
    ubfx x6, x<column_carry_987>, #55, #2
    bfi x6, x<column_carry_1004>, #2, #57
    add x<column_carry_1006>, x<fold_raw_83>, x<column_carry_1004>, asr #57
    orr x6, x6, x<column_carry_1006>, lsl #59
    stp x7, x6, [x0, #64]
    ldp q<fold_even_84>, q<fold_odd_84>, [x1, #-64]
    ldp q<fold_sum_84>, q<fold_sum_86>, [x2, #96]
    addp v<fold_hor_84>.2d, v<fold_even_84>.2d, v<fold_odd_84>.2d
    sub v<fold_mix_84>.2d, v<fold_sum_84>.2d, v<fold_hor_84>.2d
    uzp1 v<fold_low_84>.2d, v<fold_even_84>.2d, v<fold_odd_84>.2d
    uzp2 v<fold_prevodd_84>.2d, v<fold_odd_82>.2d, v<fold_even_84>.2d
    ext v<fold_previous_84>.16b, v<fold_mix_82>.16b, v<fold_mix_84>.16b, #8
    lsl x6, x<column_carry_1006>, #7
    ldp q<fold_even_86>, q30, [x1, #-32]
    add v<fold_twice_84>.2d, v<fold_prevodd_84>.2d, v<fold_prevodd_84>.2d
    add v<fold_main_84>.2d, v<fold_low_84>.2d, v<fold_twice_84>.2d
    ssra v<fold_main_84>.2d, v<fold_previous_84>.2d, #28
    shl v<fold_tail_84>.2d, v<fold_mix_84>.2d, #36
    usra v<fold_main_84>.2d, v<fold_tail_84>.2d, #7
    addp v<fold_hor_86>.2d, v<fold_even_86>.2d, v30.2d
    sub v31.2d, v<fold_sum_86>.2d, v<fold_hor_86>.2d
    uzp1 v<fold_low_86>.2d, v<fold_even_86>.2d, v30.2d
    uzp2 v<fold_prevodd_86>.2d, v<fold_odd_84>.2d, v<fold_even_86>.2d
    add v<fold_twice_86>.2d, v<fold_prevodd_86>.2d, v<fold_prevodd_86>.2d
    ext v<fold_previous_86>.16b, v<fold_mix_84>.16b, v31.16b, #8
    add v<fold_main_86>.2d, v<fold_low_86>.2d, v<fold_twice_86>.2d
    shl v<fold_tail_86>.2d, v31.2d, #36
    ssra v<fold_main_86>.2d, v<fold_previous_86>.2d, #28
    usra v<fold_main_86>.2d, v<fold_tail_86>.2d, #7
    stp q<fold_main_84>, q<fold_main_86>, [x8, #96] // @slothy:writes=[pair_84,pair_86]
    ldp x<fold_raw_84>, x<fold_raw_85>, [x8, #96] // @slothy:reads=[pair_84]
    add x<column_carry_1024>, x<fold_raw_84>, x<column_carry_1006>, asr #57
    extr x7, x<column_carry_1024>, x6, #12
    ubfx x6, x<column_carry_1024>, #12, #45
    add x<column_carry_1027>, x<fold_raw_85>, x<column_carry_1024>, asr #57
    orr x6, x6, x<column_carry_1027>, lsl #45
    stp x7, x6, [x0, #80]
    ldp x<fold_raw_86>, x<fold_raw_87>, [x8, #112] // @slothy:reads=[pair_86]
    ubfx x6, x<column_carry_1027>, #19, #38
    add x<column_carry_1045>, x<fold_raw_86>, x<column_carry_1027>, asr #57
    orr x7, x6, x<column_carry_1045>, lsl #38
    ubfx x6, x<column_carry_1045>, #26, #31
    add x5, x<fold_raw_87>, x<column_carry_1045>, asr #57
    orr x6, x6, x5, lsl #31
    stp x7, x6, [x0, #96]
    lsl x6, x5, #7
slothy_zone5_end:
    // Fold columns 88 to 103.
slothy_zone6_begin:
    ldp q<fold_even_88>, q<fold_odd_88>, [x1, #0]
    addp v<fold_hor_88>.2d, v<fold_even_88>.2d, v<fold_odd_88>.2d
    ldp q<fold_sum_88>, q<fold_sum_90>, [x2, #128]
    uzp1 v<fold_low_88>.2d, v<fold_even_88>.2d, v<fold_odd_88>.2d
    sub v<fold_mix_88>.2d, v<fold_sum_88>.2d, v<fold_hor_88>.2d
    ext v<fold_previous_88>.16b, v31.16b, v<fold_mix_88>.16b, #8
    uzp2 v<fold_prevodd_88>.2d, v30.2d, v<fold_even_88>.2d
    add v<fold_twice_88>.2d, v<fold_prevodd_88>.2d, v<fold_prevodd_88>.2d
    add v<fold_main_88>.2d, v<fold_low_88>.2d, v<fold_twice_88>.2d
    ssra v<fold_main_88>.2d, v<fold_previous_88>.2d, #28
    ldp q<fold_even_90>, q<fold_odd_90>, [x1, #32]
    addp v<fold_hor_90>.2d, v<fold_even_90>.2d, v<fold_odd_90>.2d
    sub v<fold_mix_90>.2d, v<fold_sum_90>.2d, v<fold_hor_90>.2d
    uzp1 v<fold_low_90>.2d, v<fold_even_90>.2d, v<fold_odd_90>.2d
    uzp2 v<fold_prevodd_90>.2d, v<fold_odd_88>.2d, v<fold_even_90>.2d
    ext v<fold_previous_90>.16b, v<fold_mix_88>.16b, v<fold_mix_90>.16b, #8
    add v<fold_twice_90>.2d, v<fold_prevodd_90>.2d, v<fold_prevodd_90>.2d
    add v<fold_main_90>.2d, v<fold_low_90>.2d, v<fold_twice_90>.2d
    ssra v<fold_main_90>.2d, v<fold_previous_90>.2d, #28
    shl v<fold_tail_90>.2d, v<fold_mix_90>.2d, #36
    usra v<fold_main_90>.2d, v<fold_tail_90>.2d, #7
    shl v<fold_tail_88>.2d, v<fold_mix_88>.2d, #36
    usra v<fold_main_88>.2d, v<fold_tail_88>.2d, #7
    stp q<fold_main_88>, q<fold_main_90>, [x8, #0] // @slothy:writes=[pair_88,pair_90]
    ldp x<fold_raw_88>, x<fold_raw_89>, [x8, #0] // @slothy:reads=[pair_88]
    add x<column_carry_1069>, x<fold_raw_88>, x5, asr #57
    extr x7, x<column_carry_1069>, x6, #40
    ubfx x6, x<column_carry_1069>, #40, #17
    add x<column_carry_1072>, x<fold_raw_89>, x<column_carry_1069>, asr #57
    orr x6, x6, x<column_carry_1072>, lsl #17
    stp x7, x6, [x0, #112]
    ldp q<fold_even_92>, q<fold_odd_92>, [x1, #64]
    ldp q<fold_sum_92>, q<fold_sum_94>, [x2, #160]
    addp v<fold_hor_92>.2d, v<fold_even_92>.2d, v<fold_odd_92>.2d
    sub v<fold_mix_92>.2d, v<fold_sum_92>.2d, v<fold_hor_92>.2d
    uzp2 v<fold_prevodd_92>.2d, v<fold_odd_90>.2d, v<fold_even_92>.2d
    ext v<fold_previous_92>.16b, v<fold_mix_90>.16b, v<fold_mix_92>.16b, #8
    add v<fold_twice_92>.2d, v<fold_prevodd_92>.2d, v<fold_prevodd_92>.2d
    uzp1 v<fold_low_92>.2d, v<fold_even_92>.2d, v<fold_odd_92>.2d
    add v<fold_main_92>.2d, v<fold_low_92>.2d, v<fold_twice_92>.2d
    ssra v<fold_main_92>.2d, v<fold_previous_92>.2d, #28
    ldp q<fold_even_94>, q<fold_odd_94>, [x1, #96]
    addp v<fold_hor_94>.2d, v<fold_even_94>.2d, v<fold_odd_94>.2d
    sub v<fold_mix_94>.2d, v<fold_sum_94>.2d, v<fold_hor_94>.2d
    shl v<fold_tail_92>.2d, v<fold_mix_92>.2d, #36
    usra v<fold_main_92>.2d, v<fold_tail_92>.2d, #7
    ldp x<fold_raw_90>, x<fold_raw_91>, [x8, #16] // @slothy:reads=[pair_90]
    uzp1 v<fold_low_94>.2d, v<fold_even_94>.2d, v<fold_odd_94>.2d
    uzp2 v<fold_prevodd_94>.2d, v<fold_odd_92>.2d, v<fold_even_94>.2d
    add x<column_carry_1090>, x<fold_raw_90>, x<column_carry_1072>, asr #57
    ext v<fold_previous_94>.16b, v<fold_mix_92>.16b, v<fold_mix_94>.16b, #8
    add v<fold_twice_94>.2d, v<fold_prevodd_94>.2d, v<fold_prevodd_94>.2d
    ubfx x6, x<column_carry_1072>, #47, #10
    orr x7, x6, x<column_carry_1090>, lsl #10
    add v<fold_main_94>.2d, v<fold_low_94>.2d, v<fold_twice_94>.2d
    ubfx x6, x<column_carry_1090>, #54, #3
    ssra v<fold_main_94>.2d, v<fold_previous_94>.2d, #28
    shl v<fold_tail_94>.2d, v<fold_mix_94>.2d, #36
    usra v<fold_main_94>.2d, v<fold_tail_94>.2d, #7
    add x<column_carry_1093>, x<fold_raw_91>, x<column_carry_1090>, asr #57
    stp q<fold_main_92>, q<fold_main_94>, [x8, #32] // @slothy:writes=[pair_92,pair_94]
    bfi x6, x<column_carry_1093>, #3, #57
    ldp x<fold_raw_92>, x<fold_raw_93>, [x8, #32] // @slothy:reads=[pair_92]
    add x<column_carry_1109>, x<fold_raw_92>, x<column_carry_1093>, asr #57
    orr x6, x6, x<column_carry_1109>, lsl #60
    stp x7, x6, [x0, #128]
    lsl x6, x<column_carry_1109>, #7
    add x<column_carry_1113>, x<fold_raw_93>, x<column_carry_1109>, asr #57
    extr x7, x<column_carry_1113>, x6, #11
    ldp x<fold_raw_94>, x<fold_raw_95>, [x8, #48] // @slothy:reads=[pair_94]
    add x<column_carry_1130>, x<fold_raw_94>, x<column_carry_1113>, asr #57
    lsl x6, x<column_carry_1113>, #7
    extr x6, x<column_carry_1130>, x6, #18
    stp x7, x6, [x0, #144]
    ldp q<fold_even_96>, q<fold_odd_96>, [x1, #128]
    uzp2 v<fold_prevodd_96>.2d, v<fold_odd_94>.2d, v<fold_even_96>.2d
    ldp q<fold_sum_96>, q<fold_sum_98>, [x2, #192]
    addp v<fold_hor_96>.2d, v<fold_even_96>.2d, v<fold_odd_96>.2d
    sub v<fold_mix_96>.2d, v<fold_sum_96>.2d, v<fold_hor_96>.2d
    uzp1 v<fold_low_96>.2d, v<fold_even_96>.2d, v<fold_odd_96>.2d
    add v<fold_twice_96>.2d, v<fold_prevodd_96>.2d, v<fold_prevodd_96>.2d
    ext v<fold_previous_96>.16b, v<fold_mix_94>.16b, v<fold_mix_96>.16b, #8
    add v<fold_main_96>.2d, v<fold_low_96>.2d, v<fold_twice_96>.2d
    shl v<fold_tail_96>.2d, v<fold_mix_96>.2d, #36
    ubfx x6, x<column_carry_1130>, #18, #39
    ssra v<fold_main_96>.2d, v<fold_previous_96>.2d, #28
    usra v<fold_main_96>.2d, v<fold_tail_96>.2d, #7
    ldp q<fold_even_98>, q<fold_odd_98>, [x1, #160]
    addp v<fold_hor_98>.2d, v<fold_even_98>.2d, v<fold_odd_98>.2d
    sub v<fold_mix_98>.2d, v<fold_sum_98>.2d, v<fold_hor_98>.2d
    uzp1 v<fold_low_98>.2d, v<fold_even_98>.2d, v<fold_odd_98>.2d
    uzp2 v<fold_prevodd_98>.2d, v<fold_odd_96>.2d, v<fold_even_98>.2d
    add v<fold_twice_98>.2d, v<fold_prevodd_98>.2d, v<fold_prevodd_98>.2d
    ext v<fold_previous_98>.16b, v<fold_mix_96>.16b, v<fold_mix_98>.16b, #8
    add v<fold_main_98>.2d, v<fold_low_98>.2d, v<fold_twice_98>.2d
    ssra v<fold_main_98>.2d, v<fold_previous_98>.2d, #28
    shl v<fold_tail_98>.2d, v<fold_mix_98>.2d, #36
    usra v<fold_main_98>.2d, v<fold_tail_98>.2d, #7
    add x<column_carry_1134>, x<fold_raw_95>, x<column_carry_1130>, asr #57
    stp q<fold_main_96>, q<fold_main_98>, [x8, #64] // @slothy:writes=[pair_96,pair_98]
    orr x7, x6, x<column_carry_1134>, lsl #39
    ubfx x6, x<column_carry_1134>, #25, #32
    ldp x<fold_raw_96>, x<fold_raw_97>, [x8, #64] // @slothy:reads=[pair_96]
    add x<column_carry_1151>, x<fold_raw_96>, x<column_carry_1134>, asr #57
    orr x6, x6, x<column_carry_1151>, lsl #32
    stp x7, x6, [x0, #160]
    add x<column_carry_1155>, x<fold_raw_97>, x<column_carry_1151>, asr #57
    ubfx x6, x<column_carry_1151>, #32, #25
    ldp x<fold_raw_98>, x<fold_raw_99>, [x8, #80] // @slothy:reads=[pair_98]
    add x<column_carry_1172>, x<fold_raw_98>, x<column_carry_1155>, asr #57
    add x<column_carry_1176>, x<fold_raw_99>, x<column_carry_1172>, asr #57
    orr x7, x6, x<column_carry_1155>, lsl #25
    lsl x6, x<column_carry_1155>, #7
    extr x6, x<column_carry_1172>, x6, #46
    stp x7, x6, [x0, #176]
    ldp q<fold_sum_100>, q<fold_sum_102>, [x2, #224]
    ldp q<fold_even_100>, q<fold_odd_100>, [x1, #192]
    addp v<fold_hor_100>.2d, v<fold_even_100>.2d, v<fold_odd_100>.2d
    sub v<fold_mix_100>.2d, v<fold_sum_100>.2d, v<fold_hor_100>.2d
    uzp1 v<fold_low_100>.2d, v<fold_even_100>.2d, v<fold_odd_100>.2d
    uzp2 v<fold_prevodd_100>.2d, v<fold_odd_98>.2d, v<fold_even_100>.2d
    add v<fold_twice_100>.2d, v<fold_prevodd_100>.2d, v<fold_prevodd_100>.2d
    add v<fold_main_100>.2d, v<fold_low_100>.2d, v<fold_twice_100>.2d
    shl v<fold_tail_100>.2d, v<fold_mix_100>.2d, #36
    ldp q<fold_even_102>, q30, [x1, #224]
    ext v<fold_previous_100>.16b, v<fold_mix_98>.16b, v<fold_mix_100>.16b, #8
    ssra v<fold_main_100>.2d, v<fold_previous_100>.2d, #28
    usra v<fold_main_100>.2d, v<fold_tail_100>.2d, #7
    addp v<fold_hor_102>.2d, v<fold_even_102>.2d, v30.2d
    ubfx x6, x<column_carry_1172>, #46, #11
    sub v31.2d, v<fold_sum_102>.2d, v<fold_hor_102>.2d
    uzp1 v<fold_low_102>.2d, v<fold_even_102>.2d, v30.2d
    uzp2 v<fold_prevodd_102>.2d, v<fold_odd_100>.2d, v<fold_even_102>.2d
    ext v<fold_previous_102>.16b, v<fold_mix_100>.16b, v31.16b, #8
    add v<fold_twice_102>.2d, v<fold_prevodd_102>.2d, v<fold_prevodd_102>.2d
    shl v<fold_tail_102>.2d, v31.2d, #36
    orr x7, x6, x<column_carry_1176>, lsl #11
    ubfx x6, x<column_carry_1176>, #53, #4
    add v<fold_main_102>.2d, v<fold_low_102>.2d, v<fold_twice_102>.2d
    ssra v<fold_main_102>.2d, v<fold_previous_102>.2d, #28
    usra v<fold_main_102>.2d, v<fold_tail_102>.2d, #7
    stp q<fold_main_100>, q<fold_main_102>, [x8, #96] // @slothy:writes=[pair_100,pair_102]
    ldp x<fold_raw_100>, x<fold_raw_101>, [x8, #96] // @slothy:reads=[pair_100]
    add x<column_carry_1193>, x<fold_raw_100>, x<column_carry_1176>, asr #57
    bfi x6, x<column_carry_1193>, #4, #57
    add x<column_carry_1195>, x<fold_raw_101>, x<column_carry_1193>, asr #57
    orr x6, x6, x<column_carry_1195>, lsl #61
    stp x7, x6, [x0, #192]
    ldp x<fold_raw_102>, x<fold_raw_103>, [x8, #112] // @slothy:reads=[pair_102]
    ubfx x6, x<column_carry_1195>, #3, #54
    add x<column_carry_1213>, x<fold_raw_102>, x<column_carry_1195>, asr #57
    add x5, x<fold_raw_103>, x<column_carry_1213>, asr #57
    orr x7, x6, x<column_carry_1213>, lsl #54
    lsl x6, x<column_carry_1213>, #7
    extr x6, x5, x6, #17
    stp x7, x6, [x0, #208]
    lsl x6, x5, #7
slothy_zone6_end:
    // Fold columns 104 to 107.
slothy_zone7_begin:
    ldp q<fold_sum_104>, q<fold_sum_106>, [x2, #256]
    ldp q<fold_even_104>, q<fold_odd_104>, [x1, #256]
    uzp2 v<fold_prevodd_104>.2d, v30.2d, v<fold_even_104>.2d
    addp v<fold_hor_104>.2d, v<fold_even_104>.2d, v<fold_odd_104>.2d
    sub v<fold_mix_104>.2d, v<fold_sum_104>.2d, v<fold_hor_104>.2d
    add v<fold_twice_104>.2d, v<fold_prevodd_104>.2d, v<fold_prevodd_104>.2d
    ldp q<fold_even_106>, q30, [x1, #288]
    uzp1 v<fold_low_104>.2d, v<fold_even_104>.2d, v<fold_odd_104>.2d
    uzp2 v<fold_prevodd_106>.2d, v<fold_odd_104>.2d, v<fold_even_106>.2d
    add v<fold_twice_106>.2d, v<fold_prevodd_106>.2d, v<fold_prevodd_106>.2d
    add v<fold_main_104>.2d, v<fold_low_104>.2d, v<fold_twice_104>.2d
    uzp1 v<fold_low_106>.2d, v<fold_even_106>.2d, v30.2d
    addp v<fold_hor_106>.2d, v<fold_even_106>.2d, v30.2d
    add v<fold_main_106>.2d, v<fold_low_106>.2d, v<fold_twice_106>.2d
    ext v<fold_previous_104>.16b, v31.16b, v<fold_mix_104>.16b, #8
    sub v31.2d, v<fold_sum_106>.2d, v<fold_hor_106>.2d
    ext v<fold_previous_106>.16b, v<fold_mix_104>.16b, v31.16b, #8
    shl v<fold_tail_104>.2d, v<fold_mix_104>.2d, #36
    ssra v<fold_main_104>.2d, v<fold_previous_104>.2d, #28
    shl v<fold_tail_106>.2d, v31.2d, #36
    ssra v<fold_main_106>.2d, v<fold_previous_106>.2d, #28
    usra v<fold_main_104>.2d, v<fold_tail_104>.2d, #7
    usra v<fold_main_106>.2d, v<fold_tail_106>.2d, #7
    stp q<fold_main_104>, q<fold_main_106>, [x8, #0] // @slothy:writes=[pair_104,pair_106]
    ldp x<fold_raw_104>, x<fold_raw_105>, [x8, #0] // @slothy:reads=[pair_104]
    add x<column_carry_1237>, x<fold_raw_104>, x5, asr #57
    extr x7, x<column_carry_1237>, x6, #24
    add x<column_carry_1240>, x<fold_raw_105>, x<column_carry_1237>, asr #57
    ubfx x6, x<column_carry_1237>, #24, #33
    orr x6, x6, x<column_carry_1240>, lsl #33
    stp x7, x6, [x0, #224]
    ldp x<fold_raw_106>, x<fold_raw_107>, [x8, #16] // @slothy:reads=[pair_106]
    ubfx x6, x<column_carry_1240>, #31, #26
    add x<column_carry_1258>, x<fold_raw_106>, x<column_carry_1240>, asr #57
    orr x7, x6, x<column_carry_1258>, lsl #26
    add x5, x<fold_raw_107>, x<column_carry_1258>, asr #57
    ubfx x6, x<column_carry_1258>, #38, #19
    orr x6, x6, x5, lsl #19
    stp x7, x6, [x0, #240]
    lsl x6, x5, #7
slothy_zone7_end:
    add x1, x23, #2, lsl #12
    add x1, x1, #4016
    add x2, x1, #1184
    // Fold columns 108 to 125.
slothy_zone8_begin:
    ldp q<fold_sum_108>, q<fold_sum_110>, [x2, #0]
    ldp q<fold_even_108>, q<fold_odd_108>, [x1, #-256]
    addp v<fold_hor_108>.2d, v<fold_even_108>.2d, v<fold_odd_108>.2d
    sub v<fold_mix_108>.2d, v<fold_sum_108>.2d, v<fold_hor_108>.2d
    uzp1 v<fold_low_108>.2d, v<fold_even_108>.2d, v<fold_odd_108>.2d
    uzp2 v<fold_prevodd_108>.2d, v30.2d, v<fold_even_108>.2d
    add v<fold_twice_108>.2d, v<fold_prevodd_108>.2d, v<fold_prevodd_108>.2d
    add v<fold_main_108>.2d, v<fold_low_108>.2d, v<fold_twice_108>.2d
    shl v<fold_tail_108>.2d, v<fold_mix_108>.2d, #36
    ext v<fold_previous_108>.16b, v31.16b, v<fold_mix_108>.16b, #8
    ssra v<fold_main_108>.2d, v<fold_previous_108>.2d, #28
    usra v<fold_main_108>.2d, v<fold_tail_108>.2d, #7
    ldp q<fold_even_110>, q<fold_odd_110>, [x1, #-224]
    addp v<fold_hor_110>.2d, v<fold_even_110>.2d, v<fold_odd_110>.2d
    sub v<fold_mix_110>.2d, v<fold_sum_110>.2d, v<fold_hor_110>.2d
    uzp1 v<fold_low_110>.2d, v<fold_even_110>.2d, v<fold_odd_110>.2d
    uzp2 v<fold_prevodd_110>.2d, v<fold_odd_108>.2d, v<fold_even_110>.2d
    ext v<fold_previous_110>.16b, v<fold_mix_108>.16b, v<fold_mix_110>.16b, #8
    add v<fold_twice_110>.2d, v<fold_prevodd_110>.2d, v<fold_prevodd_110>.2d
    add v<fold_main_110>.2d, v<fold_low_110>.2d, v<fold_twice_110>.2d
    ssra v<fold_main_110>.2d, v<fold_previous_110>.2d, #28
    shl v<fold_tail_110>.2d, v<fold_mix_110>.2d, #36
    usra v<fold_main_110>.2d, v<fold_tail_110>.2d, #7
    stp q<fold_main_108>, q<fold_main_110>, [x8, #0] // @slothy:writes=[pair_108,pair_110]
    ldp x<fold_raw_108>, x<fold_raw_109>, [x8, #0] // @slothy:reads=[pair_108]
    add x<column_carry_1285>, x<fold_raw_108>, x5, asr #57
    extr x7, x<column_carry_1285>, x6, #52
    ubfx x6, x<column_carry_1285>, #52, #5
    add x<column_carry_1288>, x<fold_raw_109>, x<column_carry_1285>, asr #57
    ldp x<fold_raw_110>, x<fold_raw_111>, [x8, #16] // @slothy:reads=[pair_110]
    bfi x6, x<column_carry_1288>, #5, #57
    add x<column_carry_1304>, x<fold_raw_110>, x<column_carry_1288>, asr #57
    orr x6, x6, x<column_carry_1304>, lsl #62
    stp x7, x6, [x0, #256]
    ldp q<fold_even_112>, q<fold_odd_112>, [x1, #-192]
    ldp q<fold_sum_112>, q<fold_sum_114>, [x2, #32]
    addp v<fold_hor_112>.2d, v<fold_even_112>.2d, v<fold_odd_112>.2d
    sub v<fold_mix_112>.2d, v<fold_sum_112>.2d, v<fold_hor_112>.2d
    uzp1 v<fold_low_112>.2d, v<fold_even_112>.2d, v<fold_odd_112>.2d
    uzp2 v<fold_prevodd_112>.2d, v<fold_odd_110>.2d, v<fold_even_112>.2d
    ext v<fold_previous_112>.16b, v<fold_mix_110>.16b, v<fold_mix_112>.16b, #8
    add v<fold_twice_112>.2d, v<fold_prevodd_112>.2d, v<fold_prevodd_112>.2d
    add v<fold_main_112>.2d, v<fold_low_112>.2d, v<fold_twice_112>.2d
    shl v<fold_tail_112>.2d, v<fold_mix_112>.2d, #36
    ssra v<fold_main_112>.2d, v<fold_previous_112>.2d, #28
    usra v<fold_main_112>.2d, v<fold_tail_112>.2d, #7
    ldp q<fold_even_114>, q<fold_odd_114>, [x1, #-160]
    addp v<fold_hor_114>.2d, v<fold_even_114>.2d, v<fold_odd_114>.2d
    sub v<fold_mix_114>.2d, v<fold_sum_114>.2d, v<fold_hor_114>.2d
    uzp1 v<fold_low_114>.2d, v<fold_even_114>.2d, v<fold_odd_114>.2d
    uzp2 v<fold_prevodd_114>.2d, v<fold_odd_112>.2d, v<fold_even_114>.2d
    ext v<fold_previous_114>.16b, v<fold_mix_112>.16b, v<fold_mix_114>.16b, #8
    add v<fold_twice_114>.2d, v<fold_prevodd_114>.2d, v<fold_prevodd_114>.2d
    add v<fold_main_114>.2d, v<fold_low_114>.2d, v<fold_twice_114>.2d
    ubfx x6, x<column_carry_1304>, #2, #55
    shl v<fold_tail_114>.2d, v<fold_mix_114>.2d, #36
    ssra v<fold_main_114>.2d, v<fold_previous_114>.2d, #28
    usra v<fold_main_114>.2d, v<fold_tail_114>.2d, #7
    add x<column_carry_1308>, x<fold_raw_111>, x<column_carry_1304>, asr #57
    stp q<fold_main_112>, q<fold_main_114>, [x8, #32] // @slothy:writes=[pair_112,pair_114]
    orr x7, x6, x<column_carry_1308>, lsl #55
    ldp x<fold_raw_112>, x<fold_raw_113>, [x8, #32] // @slothy:reads=[pair_112]
    ubfx x6, x<column_carry_1308>, #9, #48
    add x<column_carry_1325>, x<fold_raw_112>, x<column_carry_1308>, asr #57
    orr x6, x6, x<column_carry_1325>, lsl #48
    stp x7, x6, [x0, #272]
    lsl x6, x<column_carry_1325>, #7
    add x<column_carry_1329>, x<fold_raw_113>, x<column_carry_1325>, asr #57
    ldp x<fold_raw_114>, x<fold_raw_115>, [x8, #48] // @slothy:reads=[pair_114]
    add x<column_carry_1346>, x<fold_raw_114>, x<column_carry_1329>, asr #57
    add x<column_carry_1350>, x<fold_raw_115>, x<column_carry_1346>, asr #57
    extr x7, x<column_carry_1329>, x6, #23
    lsl x6, x<column_carry_1329>, #7
    extr x6, x<column_carry_1346>, x6, #30
    stp x7, x6, [x0, #288]
    ldp q<fold_even_116>, q<fold_odd_116>, [x1, #-128]
    ldp q<fold_sum_116>, q<fold_sum_118>, [x2, #64]
    addp v<fold_hor_116>.2d, v<fold_even_116>.2d, v<fold_odd_116>.2d
    sub v<fold_mix_116>.2d, v<fold_sum_116>.2d, v<fold_hor_116>.2d
    uzp1 v<fold_low_116>.2d, v<fold_even_116>.2d, v<fold_odd_116>.2d
    uzp2 v<fold_prevodd_116>.2d, v<fold_odd_114>.2d, v<fold_even_116>.2d
    add v<fold_twice_116>.2d, v<fold_prevodd_116>.2d, v<fold_prevodd_116>.2d
    ext v<fold_previous_116>.16b, v<fold_mix_114>.16b, v<fold_mix_116>.16b, #8
    add v<fold_main_116>.2d, v<fold_low_116>.2d, v<fold_twice_116>.2d
    shl v<fold_tail_116>.2d, v<fold_mix_116>.2d, #36
    ssra v<fold_main_116>.2d, v<fold_previous_116>.2d, #28
    usra v<fold_main_116>.2d, v<fold_tail_116>.2d, #7
    ldp q<fold_even_118>, q<fold_odd_118>, [x1, #-96]
    addp v<fold_hor_118>.2d, v<fold_even_118>.2d, v<fold_odd_118>.2d
    sub v<fold_mix_118>.2d, v<fold_sum_118>.2d, v<fold_hor_118>.2d
    uzp1 v<fold_low_118>.2d, v<fold_even_118>.2d, v<fold_odd_118>.2d
    uzp2 v<fold_prevodd_118>.2d, v<fold_odd_116>.2d, v<fold_even_118>.2d
    ubfx x6, x<column_carry_1346>, #30, #27
    add v<fold_twice_118>.2d, v<fold_prevodd_118>.2d, v<fold_prevodd_118>.2d
    ext v<fold_previous_118>.16b, v<fold_mix_116>.16b, v<fold_mix_118>.16b, #8
    add v<fold_main_118>.2d, v<fold_low_118>.2d, v<fold_twice_118>.2d
    shl v<fold_tail_118>.2d, v<fold_mix_118>.2d, #36
    ssra v<fold_main_118>.2d, v<fold_previous_118>.2d, #28
    usra v<fold_main_118>.2d, v<fold_tail_118>.2d, #7
    stp q<fold_main_116>, q<fold_main_118>, [x8, #64] // @slothy:writes=[pair_116,pair_118]
    orr x7, x6, x<column_carry_1350>, lsl #27
    ubfx x6, x<column_carry_1350>, #37, #20
    ldp x<fold_raw_116>, x<fold_raw_117>, [x8, #64] // @slothy:reads=[pair_116]
    add x<column_carry_1367>, x<fold_raw_116>, x<column_carry_1350>, asr #57
    orr x6, x6, x<column_carry_1367>, lsl #20
    add x<column_carry_1371>, x<fold_raw_117>, x<column_carry_1367>, asr #57
    stp x7, x6, [x0, #304]
    ubfx x6, x<column_carry_1367>, #44, #13
    ldp x<fold_raw_118>, x<fold_raw_119>, [x8, #80] // @slothy:reads=[pair_118]
    add x<column_carry_1388>, x<fold_raw_118>, x<column_carry_1371>, asr #57
    add x<column_carry_1390>, x<fold_raw_119>, x<column_carry_1388>, asr #57
    orr x7, x6, x<column_carry_1371>, lsl #13
    ubfx x6, x<column_carry_1371>, #51, #6
    bfi x6, x<column_carry_1388>, #6, #57
    orr x6, x6, x<column_carry_1390>, lsl #63
    stp x7, x6, [x0, #320]
    ldp q<fold_even_120>, q<fold_odd_120>, [x1, #-64]
    ldp q<fold_sum_120>, q<fold_sum_122>, [x2, #96]
    addp v<fold_hor_120>.2d, v<fold_even_120>.2d, v<fold_odd_120>.2d
    sub v<fold_mix_120>.2d, v<fold_sum_120>.2d, v<fold_hor_120>.2d
    uzp1 v<fold_low_120>.2d, v<fold_even_120>.2d, v<fold_odd_120>.2d
    uzp2 v<fold_prevodd_120>.2d, v<fold_odd_118>.2d, v<fold_even_120>.2d
    add v<fold_twice_120>.2d, v<fold_prevodd_120>.2d, v<fold_prevodd_120>.2d
    ext v<fold_previous_120>.16b, v<fold_mix_118>.16b, v<fold_mix_120>.16b, #8
    add v<fold_main_120>.2d, v<fold_low_120>.2d, v<fold_twice_120>.2d
    shl v<fold_tail_120>.2d, v<fold_mix_120>.2d, #36
    ssra v<fold_main_120>.2d, v<fold_previous_120>.2d, #28
    usra v<fold_main_120>.2d, v<fold_tail_120>.2d, #7
    ldp q<fold_even_122>, q<fold_odd_122>, [x1, #-32]
    addp v<fold_hor_122>.2d, v<fold_even_122>.2d, v<fold_odd_122>.2d
    sub v<fold_mix_122>.2d, v<fold_sum_122>.2d, v<fold_hor_122>.2d
    uzp1 v<fold_low_122>.2d, v<fold_even_122>.2d, v<fold_odd_122>.2d
    uzp2 v<fold_prevodd_122>.2d, v<fold_odd_120>.2d, v<fold_even_122>.2d
    add v<fold_twice_122>.2d, v<fold_prevodd_122>.2d, v<fold_prevodd_122>.2d
    ext v<fold_previous_122>.16b, v<fold_mix_120>.16b, v<fold_mix_122>.16b, #8
    add v<fold_main_122>.2d, v<fold_low_122>.2d, v<fold_twice_122>.2d
    shl v<fold_tail_122>.2d, v<fold_mix_122>.2d, #36
    ssra v<fold_main_122>.2d, v<fold_previous_122>.2d, #28
    usra v<fold_main_122>.2d, v<fold_tail_122>.2d, #7
    lsl x6, x<column_carry_1390>, #7
    stp q<fold_main_120>, q<fold_main_122>, [x8, #96] // @slothy:writes=[pair_120,pair_122]
    ldp x<fold_raw_120>, x<fold_raw_121>, [x8, #96] // @slothy:reads=[pair_120]
    add x<column_carry_1408>, x<fold_raw_120>, x<column_carry_1390>, asr #57
    extr x7, x<column_carry_1408>, x6, #8
    add x<column_carry_1411>, x<fold_raw_121>, x<column_carry_1408>, asr #57
    ubfx x6, x<column_carry_1408>, #8, #49
    orr x6, x6, x<column_carry_1411>, lsl #49
    stp x7, x6, [x0, #336]
    ubfx x6, x<column_carry_1411>, #15, #42
    ldp x<fold_raw_122>, x<fold_raw_123>, [x8, #112] // @slothy:reads=[pair_122]
    add x<column_carry_1429>, x<fold_raw_122>, x<column_carry_1411>, asr #57
    orr x7, x6, x<column_carry_1429>, lsl #42
    lsl x6, x<column_carry_1429>, #7
    add x<column_carry_1432>, x<fold_raw_123>, x<column_carry_1429>, asr #57
    extr x6, x<column_carry_1432>, x6, #29
    stp x7, x6, [x0, #352]
    ldp q<fold_even_124>, q30, [x1, #0]
    ldr q<fold_sum_124>, [x2, #128]
    addp v<fold_hor_124>.2d, v<fold_even_124>.2d, v30.2d
    sub v31.2d, v<fold_sum_124>.2d, v<fold_hor_124>.2d
    uzp1 v<fold_low_124>.2d, v<fold_even_124>.2d, v30.2d
    uzp2 v<fold_prevodd_124>.2d, v<fold_odd_122>.2d, v<fold_even_124>.2d
    add v<fold_twice_124>.2d, v<fold_prevodd_124>.2d, v<fold_prevodd_124>.2d
    ext v<fold_previous_124>.16b, v<fold_mix_122>.16b, v31.16b, #8
    add v<fold_main_124>.2d, v<fold_low_124>.2d, v<fold_twice_124>.2d
    shl v<fold_tail_124>.2d, v31.2d, #36
    ssra v<fold_main_124>.2d, v<fold_previous_124>.2d, #28
    lsl x6, x<column_carry_1432>, #7
    usra v<fold_main_124>.2d, v<fold_tail_124>.2d, #7
    str q<fold_main_124>, [x8, #128] // @slothy:writes=[pair_124]
    ldp x<fold_raw_124>, x<fold_raw_125>, [x8, #128] // @slothy:reads=[pair_124]
    add x<column_carry_1450>, x<fold_raw_124>, x<column_carry_1432>, asr #57
    extr x7, x<column_carry_1450>, x6, #36
    add x5, x<fold_raw_125>, x<column_carry_1450>, asr #57
    ubfx x6, x<column_carry_1450>, #36, #21
    orr x6, x6, x5, lsl #21
    stp x7, x6, [x0, #368]
    ubfx x6, x5, #43, #14
slothy_zone8_end:
    add x1, x23, #1, lsl #12
    add x1, x1, #2432
    add x2, x1, #160
    // Fold columns 126 to 141.
slothy_zone9_begin:
    ldp q<fold_sum_126>, q<fold_sum_128>, [x2, #0]
    ldp q<fold_even_126>, q<fold_odd_126>, [x1, #-256]
    addp v<fold_hor_126>.2d, v<fold_even_126>.2d, v<fold_odd_126>.2d
    uzp1 v<fold_low_126>.2d, v<fold_even_126>.2d, v<fold_odd_126>.2d
    sub v<fold_mix_126>.2d, v<fold_sum_126>.2d, v<fold_hor_126>.2d
    ext v<fold_previous_126>.16b, v31.16b, v<fold_mix_126>.16b, #8
    uzp2 v<fold_prevodd_126>.2d, v30.2d, v<fold_even_126>.2d
    add v<fold_twice_126>.2d, v<fold_prevodd_126>.2d, v<fold_prevodd_126>.2d
    add v<fold_main_126>.2d, v<fold_low_126>.2d, v<fold_twice_126>.2d
    shl v<fold_tail_126>.2d, v<fold_mix_126>.2d, #36
    ssra v<fold_main_126>.2d, v<fold_previous_126>.2d, #28
    ldp q<fold_even_128>, q<fold_odd_128>, [x1, #-224]
    uzp2 v<fold_prevodd_128>.2d, v<fold_odd_126>.2d, v<fold_even_128>.2d
    add v<fold_twice_128>.2d, v<fold_prevodd_128>.2d, v<fold_prevodd_128>.2d
    usra v<fold_main_126>.2d, v<fold_tail_126>.2d, #7
    addp v<fold_hor_128>.2d, v<fold_even_128>.2d, v<fold_odd_128>.2d
    sub v<fold_mix_128>.2d, v<fold_sum_128>.2d, v<fold_hor_128>.2d
    uzp1 v<fold_low_128>.2d, v<fold_even_128>.2d, v<fold_odd_128>.2d
    ext v<fold_previous_128>.16b, v<fold_mix_126>.16b, v<fold_mix_128>.16b, #8
    shl v<fold_tail_128>.2d, v<fold_mix_128>.2d, #36
    add v<fold_main_128>.2d, v<fold_low_128>.2d, v<fold_twice_128>.2d
    ssra v<fold_main_128>.2d, v<fold_previous_128>.2d, #28
    usra v<fold_main_128>.2d, v<fold_tail_128>.2d, #7
    stp q<fold_main_126>, q<fold_main_128>, [x8, #0] // @slothy:writes=[pair_126,pair_128]
    ldp x<fold_raw_126>, x<fold_raw_127>, [x8, #0] // @slothy:reads=[pair_126]
    add x<column_carry_1477>, x<fold_raw_126>, x5, asr #57
    orr x7, x6, x<column_carry_1477>, lsl #14
    ubfx x6, x<column_carry_1477>, #50, #7
    add x<column_carry_1480>, x<fold_raw_127>, x<column_carry_1477>, asr #57
    orr x6, x6, x<column_carry_1480>, lsl #7
    stp x7, x6, [x0, #384]
    ldp q<fold_even_130>, q<fold_odd_130>, [x1, #-192]
    ldp q<fold_sum_130>, q<fold_sum_132>, [x2, #32]
    addp v<fold_hor_130>.2d, v<fold_even_130>.2d, v<fold_odd_130>.2d
    sub v<fold_mix_130>.2d, v<fold_sum_130>.2d, v<fold_hor_130>.2d
    uzp1 v<fold_low_130>.2d, v<fold_even_130>.2d, v<fold_odd_130>.2d
    uzp2 v<fold_prevodd_130>.2d, v<fold_odd_128>.2d, v<fold_even_130>.2d
    add v<fold_twice_130>.2d, v<fold_prevodd_130>.2d, v<fold_prevodd_130>.2d
    ext v<fold_previous_130>.16b, v<fold_mix_128>.16b, v<fold_mix_130>.16b, #8
    add v<fold_main_130>.2d, v<fold_low_130>.2d, v<fold_twice_130>.2d
    shl v<fold_tail_130>.2d, v<fold_mix_130>.2d, #36
    ssra v<fold_main_130>.2d, v<fold_previous_130>.2d, #28
    usra v<fold_main_130>.2d, v<fold_tail_130>.2d, #7
    ldp q<fold_even_132>, q<fold_odd_132>, [x1, #-160]
    addp v<fold_hor_132>.2d, v<fold_even_132>.2d, v<fold_odd_132>.2d
    sub v<fold_mix_132>.2d, v<fold_sum_132>.2d, v<fold_hor_132>.2d
    uzp1 v<fold_low_132>.2d, v<fold_even_132>.2d, v<fold_odd_132>.2d
    uzp2 v<fold_prevodd_132>.2d, v<fold_odd_130>.2d, v<fold_even_132>.2d
    ext v<fold_previous_132>.16b, v<fold_mix_130>.16b, v<fold_mix_132>.16b, #8
    ldp x<fold_raw_128>, x<fold_raw_129>, [x8, #16] // @slothy:reads=[pair_128]
    add v<fold_twice_132>.2d, v<fold_prevodd_132>.2d, v<fold_prevodd_132>.2d
    add x<column_carry_1497>, x<fold_raw_128>, x<column_carry_1480>, asr #57
    add v<fold_main_132>.2d, v<fold_low_132>.2d, v<fold_twice_132>.2d
    lsl x6, x<column_carry_1497>, #7
    shl v<fold_tail_132>.2d, v<fold_mix_132>.2d, #36
    ssra v<fold_main_132>.2d, v<fold_previous_132>.2d, #28
    add x<column_carry_1499>, x<fold_raw_129>, x<column_carry_1497>, asr #57
    usra v<fold_main_132>.2d, v<fold_tail_132>.2d, #7
    stp q<fold_main_130>, q<fold_main_132>, [x8, #32] // @slothy:writes=[pair_130,pair_132]
    extr x7, x<column_carry_1499>, x6, #7
    ldp x<fold_raw_130>, x<fold_raw_131>, [x8, #32] // @slothy:reads=[pair_130]
    add x<column_carry_1516>, x<fold_raw_130>, x<column_carry_1499>, asr #57
    ubfx x6, x<column_carry_1499>, #7, #50
    orr x6, x6, x<column_carry_1516>, lsl #50
    stp x7, x6, [x0, #400]
    add x<column_carry_1520>, x<fold_raw_131>, x<column_carry_1516>, asr #57
    ubfx x6, x<column_carry_1516>, #14, #43
    orr x7, x6, x<column_carry_1520>, lsl #43
    ldp x<fold_raw_132>, x<fold_raw_133>, [x8, #48] // @slothy:reads=[pair_132]
    lsl x6, x<column_carry_1520>, #7
    add x<column_carry_1537>, x<fold_raw_132>, x<column_carry_1520>, asr #57
    extr x6, x<column_carry_1537>, x6, #28
    stp x7, x6, [x0, #416]
    ldp q<fold_even_134>, q<fold_odd_134>, [x1, #-128]
    ldp q<fold_sum_134>, q<fold_sum_136>, [x2, #64]
    addp v<fold_hor_134>.2d, v<fold_even_134>.2d, v<fold_odd_134>.2d
    uzp2 v<fold_prevodd_134>.2d, v<fold_odd_132>.2d, v<fold_even_134>.2d
    sub v<fold_mix_134>.2d, v<fold_sum_134>.2d, v<fold_hor_134>.2d
    uzp1 v<fold_low_134>.2d, v<fold_even_134>.2d, v<fold_odd_134>.2d
    add v<fold_twice_134>.2d, v<fold_prevodd_134>.2d, v<fold_prevodd_134>.2d
    ext v<fold_previous_134>.16b, v<fold_mix_132>.16b, v<fold_mix_134>.16b, #8
    add v<fold_main_134>.2d, v<fold_low_134>.2d, v<fold_twice_134>.2d
    shl v<fold_tail_134>.2d, v<fold_mix_134>.2d, #36
    ssra v<fold_main_134>.2d, v<fold_previous_134>.2d, #28
    usra v<fold_main_134>.2d, v<fold_tail_134>.2d, #7
    ldp q<fold_even_136>, q<fold_odd_136>, [x1, #-96]
    add x<column_carry_1541>, x<fold_raw_133>, x<column_carry_1537>, asr #57
    addp v<fold_hor_136>.2d, v<fold_even_136>.2d, v<fold_odd_136>.2d
    sub v<fold_mix_136>.2d, v<fold_sum_136>.2d, v<fold_hor_136>.2d
    uzp2 v<fold_prevodd_136>.2d, v<fold_odd_134>.2d, v<fold_even_136>.2d
    uzp1 v<fold_low_136>.2d, v<fold_even_136>.2d, v<fold_odd_136>.2d
    add v<fold_twice_136>.2d, v<fold_prevodd_136>.2d, v<fold_prevodd_136>.2d
    ext v<fold_previous_136>.16b, v<fold_mix_134>.16b, v<fold_mix_136>.16b, #8
    add v<fold_main_136>.2d, v<fold_low_136>.2d, v<fold_twice_136>.2d
    ssra v<fold_main_136>.2d, v<fold_previous_136>.2d, #28
    lsl x6, x<column_carry_1537>, #7
    shl v<fold_tail_136>.2d, v<fold_mix_136>.2d, #36
    usra v<fold_main_136>.2d, v<fold_tail_136>.2d, #7
    stp q<fold_main_134>, q<fold_main_136>, [x8, #64] // @slothy:writes=[pair_134,pair_136]
    extr x7, x<column_carry_1541>, x6, #35
    ldp x<fold_raw_134>, x<fold_raw_135>, [x8, #64] // @slothy:reads=[pair_134]
    ubfx x6, x<column_carry_1541>, #35, #22
    add x<column_carry_1558>, x<fold_raw_134>, x<column_carry_1541>, asr #57
    orr x6, x6, x<column_carry_1558>, lsl #22
    add x<column_carry_1562>, x<fold_raw_135>, x<column_carry_1558>, asr #57
    stp x7, x6, [x0, #432]
    ubfx x6, x<column_carry_1558>, #42, #15
    ldp x<fold_raw_136>, x<fold_raw_137>, [x8, #80] // @slothy:reads=[pair_136]
    add x<column_carry_1579>, x<fold_raw_136>, x<column_carry_1562>, asr #57
    orr x7, x6, x<column_carry_1562>, lsl #15
    ubfx x6, x<column_carry_1562>, #49, #8
    orr x6, x6, x<column_carry_1579>, lsl #8
    stp x7, x6, [x0, #448]
    ldp q<fold_sum_138>, q<fold_sum_140>, [x2, #96]
    ubfx x6, x<column_carry_1579>, #56, #1
    ldp q<fold_even_138>, q<fold_odd_138>, [x1, #-64]
    addp v<fold_hor_138>.2d, v<fold_even_138>.2d, v<fold_odd_138>.2d
    sub v<fold_mix_138>.2d, v<fold_sum_138>.2d, v<fold_hor_138>.2d
    uzp1 v<fold_low_138>.2d, v<fold_even_138>.2d, v<fold_odd_138>.2d
    uzp2 v<fold_prevodd_138>.2d, v<fold_odd_136>.2d, v<fold_even_138>.2d
    add v<fold_twice_138>.2d, v<fold_prevodd_138>.2d, v<fold_prevodd_138>.2d
    add v<fold_main_138>.2d, v<fold_low_138>.2d, v<fold_twice_138>.2d
    shl v<fold_tail_138>.2d, v<fold_mix_138>.2d, #36
    ext v<fold_previous_138>.16b, v<fold_mix_136>.16b, v<fold_mix_138>.16b, #8
    ssra v<fold_main_138>.2d, v<fold_previous_138>.2d, #28
    usra v<fold_main_138>.2d, v<fold_tail_138>.2d, #7
    ldp q<fold_even_140>, q<fold_odd_140>, [x1, #-32]
    uzp1 v<fold_low_140>.2d, v<fold_even_140>.2d, v<fold_odd_140>.2d
    uzp2 v<fold_prevodd_140>.2d, v<fold_odd_138>.2d, v<fold_even_140>.2d
    addp v<fold_hor_140>.2d, v<fold_even_140>.2d, v<fold_odd_140>.2d
    sub v<fold_mix_140>.2d, v<fold_sum_140>.2d, v<fold_hor_140>.2d
    add v<fold_twice_140>.2d, v<fold_prevodd_140>.2d, v<fold_prevodd_140>.2d
    ext v<fold_previous_140>.16b, v<fold_mix_138>.16b, v<fold_mix_140>.16b, #8
    add v<fold_main_140>.2d, v<fold_low_140>.2d, v<fold_twice_140>.2d
    ssra v<fold_main_140>.2d, v<fold_previous_140>.2d, #28
    umov x3, v<fold_odd_140>.d[1]
    add x<column_carry_1583>, x<fold_raw_137>, x<column_carry_1579>, asr #57
    umov x4, v<fold_mix_140>.d[1]
    shl v<fold_tail_140>.2d, v<fold_mix_140>.2d, #36
    bfi x6, x<column_carry_1583>, #1, #57
    usra v<fold_main_140>.2d, v<fold_tail_140>.2d, #7
    stp q<fold_main_138>, q<fold_main_140>, [x8, #96] // @slothy:writes=[pair_138,pair_140]
    ldp x<fold_raw_138>, x<fold_raw_139>, [x8, #96] // @slothy:reads=[pair_138]
    add x<column_carry_1599>, x<fold_raw_138>, x<column_carry_1583>, asr #57
    orr x7, x6, x<column_carry_1599>, lsl #58
    lsl x6, x<column_carry_1599>, #7
    add x<column_carry_1602>, x<fold_raw_139>, x<column_carry_1599>, asr #57
    extr x6, x<column_carry_1602>, x6, #13
    stp x7, x6, [x0, #464]
    ubfx x6, x<column_carry_1602>, #13, #44
    ldp x<fold_raw_140>, x<fold_raw_141>, [x8, #112] // @slothy:reads=[pair_140]
    add x<column_carry_1620>, x<fold_raw_140>, x<column_carry_1602>, asr #57
    add x5, x<fold_raw_141>, x<column_carry_1620>, asr #57
    orr x7, x6, x<column_carry_1620>, lsl #44
    ubfx x6, x<column_carry_1620>, #20, #37
    orr x6, x6, x5, lsl #37
    stp x7, x6, [x0, #480]
    lsl x6, x5, #7
slothy_zone9_end:
    // Restore the endpoint from the signed remainder.
slothy_zone10_begin:
    ldp x<fold_even142>, x<fold_odd142>, [x1, #0]
    ldr x<fold_total142>, [x2, #128]
    add x<fold_first142>, x<fold_even142>, x3, lsl #1
    sub x<fold_sumdiff142>, x<fold_total142>, x<fold_even142>
    add x<fold_second142>, x<fold_first142>, x4, asr #28
    sub x<fold_mix142>, x<fold_sumdiff142>, x<fold_odd142>
    lsl x<fold_last>, x<fold_odd142>, #1
    and x<fold_low142>, x<fold_mix142>, #0xfffffff
    add x<fold_full142>, x<fold_second142>, x<fold_low142>, lsl #29
    add x<fold_combined>, x<fold_last>, x<fold_mix142>, asr #28
    add x5, x<fold_full142>, x5, asr #57
    extr x7, x5, x6, #34
    ubfx x6, x5, #34, #23
    add x5, x<fold_combined>, x5, asr #57
    orr x6, x6, x5, lsl #23
    stp x7, x6, [x0, #496]
slothy_zone10_end:
    add sp, sp, #4, lsl #12
    add sp, sp, #496
    ldp d14, d15, [sp, #48]
    ldp d12, d13, [sp, #32]
    ldp d10, d11, [sp, #16]
    ldp d8, d9, [sp], #64
    ldr x28, [sp, #32]
    ldp x26, x27, [sp, #16]
    ldp x24, x25, [sp], #48
    ldp x23, x30, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #48
    ret
.size mul4096, .-mul4096
.section .rodata
.p2align 4
.Lsingle_wk_round_shifts:
.word -3, -4, -3, -4
.quad -5, 2
.quad -25, -18
.quad -7, 0
.quad -27, -20
.quad -9, -2
.quad -29, -22
.quad -11, -4
.quad -31, -24
.section .note.GNU-stack,"",%progbits
