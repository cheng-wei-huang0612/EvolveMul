// @id: mull_4096bits__23
// @tags: karatsuba, short9, signed-digits, radix57, grouped-projection
// @parent: mull_4096bits__22
// @note: Keep the two-lane projection. Move paired digits to scalar registers with UMOV.
// 8192 T011 P C reduced-rotation mixed leaf SHA-256 f5a2deaa41874e126e1e9772cd561a1fcf4a30fe17bef4e95bc9913bbe4a9ac1
// @wide-recipe: short9-leading 0 10 65535 0 18 7 0 0 short9-gather 255 255 0 0 18 0 52 255 0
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
// The low 0 pairs of the left operand and 10 of the right operand are unsigned.
// Every later field uses its signed value plus the preceding raw sign, zero at the cut.
// Successive carries telescope. The high field fits without an outgoing correction.
// Within each short row the signed differences fit 32 bits. E, O and S use 64-bit residues.
// The signed bounds for T and M are at most 123*2^56 before the residual and carry.
// Combine 64 adjacent 16-byte accesses while preserving scratch dependencies.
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
    srshl v7.4s, v2.4s, v31.4s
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
    ushl v19.4s, v23.4s, v31.4s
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
    ushl v6.4s, v2.4s, v31.4s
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
    ushl v12.4s, v17.4s, v31.4s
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
    bic x17, x17, #4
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
    // Complete the mixed scalar and vector product for this row.
    ldp q3, q4, [x2, #0]
    ldr q11, [x2, #128]
    ldp q0, q1, [x1, #0]
    ldp q7, q8, [x2, #32]
    ldp w4, w5, [x3, #16]
    ldp w10, w11, [x3, #24]
    ldp q12, q13, [x1, #64]
    ldp q14, q15, [x1, #96]
    ext v18.16B, v0.16B, v0.16B, #8
    ext v21.16B, v1.16B, v1.16B, #8
    ldp q9, q10, [x2, #64]
    smull2 v19.2D, v18.4S, v3.4S
    ldp w12, w13, [x3, #40]
    ldp w8, w9, [x3, #8]
    ldp w6, w7, [x3, #32]
    smull v20.2D, v1.2S, v4.2S
    smull x24, w4, w10
    ldr q2, [x1, #128]
    ldp q16, q17, [x2, #96]
    smlal v19.2D, v18.2S, v3.2S
    smull v18.2D, v18.2S, v4.2S
    ldp q5, q6, [x1, #32]
    ldp w1, w2, [x3, #0]
    smlal2 v18.2D, v21.4S, v3.4S
    smull x16, w1, w10
    smull x21, w2, w10
    ext v23.16B, v1.16B, v5.16B, #8
    smull v22.2D, v0.2S, v3.2S
    smlal v20.2D, v21.2S, v7.2S
    smull x26, w5, w13
    ext v28.16B, v4.16B, v4.16B, #8
    smull x15, w1, w9
    ext v27.16B, v4.16B, v7.16B, #8
    smlal2 v18.2D, v1.4S, v4.4S
    smull x27, w6, w13
    sub v28.4S, v28.4S, v7.4S
    smaddl x24, w5, w12, x24
    smull x28, w7, w13
    sub v29.4S, v3.4S, v27.4S
    sub w10, w10, w13
    sub v26.4S, v0.4S, v23.4S
    smaddl x26, w6, w12, x26
    sub v21.4S, v21.4S, v5.4S
    smlal2 v20.2D, v23.4S, v4.4S
    smaddl x26, w7, w11, x26
    smaddl x16, w2, w9, x16
    smaddl x21, w4, w9, x21
    sub w9, w9, w12
    add v30.2D, v19.2D, v20.2D
    smull2 v24.2D, v1.4S, v7.4S
    smlsl2 v20.2D, v21.4S, v28.4S
    add v31.2D, v22.2D, v18.2D
    smaddl x24, w6, w11, x24
    smaddl x15, w2, w8, x15
    smaddl x16, w4, w8, x16
    smull x14, w1, w8
    sub w1, w1, w5
    smlsl2 v18.2D, v26.4S, v28.4S
    smaddl x21, w5, w11, x21
    smlsl v31.2D, v26.2S, v29.2S
    smaddl x27, w7, w12, x27
    add x17, x14, x21
    sub w2, w2, w6
    sub w4, w4, w7
    sub w8, w8, w11
    smlal v24.2D, v5.2S, v7.2S
    smlsl2 v18.2D, v21.4S, v29.4S
    ldp w12, w13, [x3, #88]
    add x20, x16, x26
    smull v25.2D, v0.2S, v4.2S
    smsubl x20, w1, w10, x20
    ext v21.16B, v21.16B, v26.16B, #8
    add x19, x15, x24
    stp q22, q19, [x0, #-320]
    smlal2 v24.2D, v5.4S, v4.4S
    smlal2 v25.2D, v0.4S, v3.4S
    smsubl x20, w4, w8, x20
    smull2 v28.2D, v21.4S, v28.4S
    ldp w6, w5, [x3, #80]
    smsubl x17, w1, w8, x17
    ext v29.16B, v29.16B, v29.16B, #8
    smsubl x19, w1, w9, x19
    smsubl x24, w4, w10, x24
    smsubl x21, w2, w10, x21
    smlsl v30.2D, v26.2S, v29.2S
    smlal v25.2D, v1.2S, v3.2S
    sub v28.2D, v24.2D, v28.2D
    smsubl x19, w2, w8, x19
    smsubl x20, w2, w9, x20
    stp x14, x15, [x0, #240]
    ldp w10, w11, [x3, #72]
    ldp w1, w2, [x3, #48]
    smsubl x21, w4, w9, x21
    smlsl2 v30.2D, v26.4S, v29.4S
    add v28.2D, v25.2D, v28.2D
    ext v29.16B, v29.16B, v29.16B, #8
    stp q25, q31, [x0, #-288]
    ext v31.16B, v6.16B, v6.16B, #8
    smlsl v28.2D, v21.2S, v29.2S
    ldp w8, w9, [x3, #56]
    ldp w4, w7, [x3, #64]
    stp x16, x17, [x0, #256]
    smull x22, w6, w13
    stp x19, x20, [x0, #272]
    smull x16, w1, w10
    smull2 v23.2D, v23.4S, v7.4S
    smull x15, w2, w10
    smlsl2 v28.2D, v26.4S, v29.4S
    smaddl x25, w5, w12, x22
    smaddl x19, w2, w9, x16
    smaddl x28, w1, w9, x28
    smlal2 v23.2D, v5.4S, v27.4S
    smull2 v29.2D, v5.4S, v7.4S
    stp q30, q28, [x0, #-256]
    ext v28.16B, v6.16B, v12.16B, #8
    smaddl x27, w1, w8, x27
    smull x22, w4, w10
    smull v22.2D, v6.2S, v9.2S
    smull x14, w7, w13
    smlal2 v29.2D, v31.4S, v8.4S
    smlal v29.2D, v31.2S, v8.2S
    smull v31.2D, v31.2S, v9.2S
    smlal2 v22.2D, v6.4S, v8.4S
    smaddl x28, w2, w8, x28
    smaddl x15, w4, w9, x15
    sub w1, w1, w7
    smaddl x17, w6, w12, x14
    sub w9, w9, w12
    smlal v23.2D, v6.2S, v8.2S
    smaddl x17, w5, w11, x17
    smaddl x20, w4, w8, x19
    ext v27.16B, v9.16B, v10.16B, #8
    add v18.2D, v18.2D, v23.2D
    smlal2 v31.2D, v28.4S, v8.4S
    smlal v22.2D, v12.2S, v8.2S
    sub v25.4S, v8.4S, v27.4S
    add x21, x21, x27
    smaddl x15, w7, w11, x15
    smull x23, w5, w13
    add x16, x20, x17
    smull v30.2D, v12.2S, v9.2S
    smull2 v19.2D, v12.4S, v10.4S
    sub w2, w2, w6
    sub w10, w10, w13
    ext v26.16B, v12.16B, v13.16B, #8
    smlal2 v31.2D, v12.4S, v9.4S
    smsubl x13, w2, w9, x16
    add v24.2D, v24.2D, v22.2D
    smaddl x7, w7, w12, x22
    sub w4, w4, w5
    smlal v19.2D, v13.2S, v10.2S
    add x24, x24, x28
    sub w8, w8, w11
    add x26, x26, x20
    smaddl x6, w6, w11, x7
    sub v21.4S, v6.4S, v26.4S
    smsubl x5, w4, w8, x13
    smlal v30.2D, v26.2S, v10.2S
    add v23.2D, v23.2D, v31.2D
    stp x21, x24, [x0, #288]
    add v20.2D, v20.2D, v29.2D
    ldp w21, w11, [x3, #120]
    smlal2 v19.2D, v13.4S, v9.4S
    ldp w19, w13, [x3, #136]
    ldp w20, w12, [x3, #112]
    ldp w14, w16, [x3, #128]
    sub v28.4S, v28.4S, v13.4S
    smsubl x5, w1, w10, x5
    smlsl v23.2D, v21.2S, v25.2S
    add v22.2D, v22.2D, v19.2D
    smlal2 v30.2D, v26.4S, v9.4S
    stp q18, q20, [x0, #-224]
    ext v18.16B, v9.16B, v9.16B, #8
    add x27, x27, x15
    add x28, x28, x6
    smlsl2 v22.2D, v21.4S, v25.4S
    smsubl x27, w1, w8, x27
    stp q24, q23, [x0, #-192]
    ext v23.16B, v28.16B, v21.16B, #8
    add v29.2D, v29.2D, v30.2D
    sub v18.4S, v18.4S, v10.4S
    smlsl v22.2D, v23.2S, v25.2S
    smlsl2 v29.2D, v23.4S, v25.4S
    smlsl2 v31.2D, v28.4S, v25.4S
    smsubl x15, w4, w9, x15
    smsubl x28, w1, w9, x28
    smsubl x1, w4, w10, x6
    smsubl x15, w2, w10, x15
    smull v20.2D, v14.2S, v17.2S
    stp x26, x27, [x0, #304]
    smlsl2 v30.2D, v28.4S, v18.4S
    smsubl x28, w2, w8, x28
    smlsl2 v22.2D, v23.4S, v18.4S
    smlsl2 v31.2D, v21.4S, v18.4S
    ext v18.16B, v14.16B, v15.16B, #8
    ldp w24, w7, [x3, #96]
    sub w8, w21, w13
    smull x6, w20, w21
    smlsl v29.2D, v28.2S, v25.2S
    smull2 v26.2D, v26.4S, v10.4S
    smlal2 v20.2D, v14.4S, v16.4S
    sub w10, w24, w12
    stp q29, q22, [x0, #-160]
    ext v29.16B, v16.16B, v17.16B, #8
    smlal2 v26.2D, v13.4S, v27.4S
    smull2 v25.2D, v18.4S, v29.4S
    smull2 v27.2D, v13.4S, v10.4S
    ext v28.16B, v15.16B, v2.16B, #8
    smull x27, w12, w13
    ldp w26, w9, [x3, #104]
    smull x22, w24, w21
    stp x28, x5, [x0, #320]
    smull2 v22.2D, v15.4S, v11.4S
    ext v21.16B, v17.16B, v11.16B, #8
    smull2 v23.2D, v14.4S, v29.4S
    smlal v26.2D, v14.2S, v16.2S
    smaddl x4, w24, w26, x25
    smaddl x2, w24, w9, x23
    smull x24, w7, w21
    smlal2 v22.2D, v28.4S, v21.4S
    smlal2 v25.2D, v15.4S, v21.4S
    smlal v27.2D, v14.2S, v29.2S
    smaddl x27, w14, w19, x27
    sub w25, w26, w11
    smlal v20.2D, v15.2S, v16.2S
    add v31.2D, v31.2D, v26.2D
    smaddl x5, w7, w9, x22
    smaddl x24, w20, w9, x24
    smaddl x21, w20, w26, x5
    smaddl x24, w12, w11, x24
    add x15, x15, x4
    smull2 v24.2D, v28.4S, v11.4S
    smlal2 v23.2D, v18.4S, v16.4S
    smlal2 v25.2D, v28.4S, v17.4S
    smlal2 v22.2D, v2.4S, v17.4S
    smaddl x23, w7, w26, x2
    smlal v27.2D, v18.2S, v16.2S
    add v19.2D, v19.2D, v20.2D
    sub v28.4S, v14.4S, v28.4S
    smaddl x27, w16, w11, x27
    add v20.2D, v20.2D, v22.2D
    smlal2 v24.2D, v2.4S, v21.4S
    sub v21.4S, v16.4S, v21.4S
    sub w9, w9, w19
    add x4, x4, x24
    add x17, x17, x21
    smlal2 v23.2D, v15.4S, v17.4S
    smsubl x22, w10, w25, x4
    sub v29.4S, v29.4S, v11.4S
    smull x28, w14, w13
    sub v18.4S, v18.4S, v2.4S
    sub v3.4S, v3.4S, v8.4S
    sub w4, w20, w16
    add v26.2D, v26.2D, v23.2D
    add v30.2D, v30.2D, v27.2D
    add v27.2D, v27.2D, v25.2D
    add x21, x21, x27
    sub w2, w7, w14
    smaddl x28, w16, w19, x28
    add v23.2D, v23.2D, v24.2D
    smaddl x26, w12, w19, x6
    smaddl x26, w14, w11, x26
    smlsl2 v20.2D, v28.4S, v21.4S
    smlsl2 v23.2D, v18.4S, v21.4S
    sub v8.4S, v8.4S, v16.4S
    smull2 v16.2D, v2.4S, v11.4S
    smlsl v27.2D, v28.2S, v29.2S
    smsubl x21, w2, w9, x21
    sub v17.4S, v9.4S, v17.4S
    stp x27, x28, [x0, #496]
    add x24, x24, x28
    smull x6, w16, w13
    smsubl x21, w4, w25, x21
    smlsl v26.2D, v28.2S, v21.2S
    ext v21.16B, v29.16B, v21.16B, #8
    add x20, x22, x28
    sub v14.4S, v6.4S, v14.4S
    sub v15.4S, v12.4S, v15.4S
    smlsl2 v20.2D, v18.4S, v21.4S
    sub v2.4S, v13.4S, v2.4S
    smsubl x21, w10, w8, x21
    add x28, x23, x26
    smsubl x14, w10, w9, x28
    add v25.2D, v25.2D, v16.2D
    sub v5.4S, v5.4S, v13.4S
    addp v13.4S, v14.4S, v8.4S
    smlsl2 v27.2D, v28.4S, v21.4S
    add x26, x26, x6
    smsubl x10, w2, w25, x14
    sub v11.4S, v10.4S, v11.4S
    smlsl v20.2D, v28.2S, v21.2S
    smsubl x24, w4, w9, x24
    add x1, x1, x23
    addp v21.4S, v15.4S, v17.4S
    smsubl x26, w4, w8, x26
    ldp x4, x23, [x0, #320]
    smlsl2 v23.2D, v28.4S, v29.4S
    str x6, [x0, #512]
    smlsl2 v25.2D, v18.4S, v29.4S
    sub v7.4S, v7.4S, v10.4S
    str q16, [x0, #224]
    stp q13, q21, [x0, #-32]
    add x14, x10, x6
    ldp w19, w6, [x0, #-32]
    sub v4.4S, v4.4S, v9.4S
    ldp q9, q10, [x0, #-160]
    sub v0.4S, v0.4S, v6.4S
    sub v1.4S, v1.4S, v12.4S
    addp v13.4S, v2.4S, v11.4S
    add x4, x4, x14
    stp x10, x21, [x0, #368]
    add v16.2D, v27.2D, v16.2D
    str q13, [x0, #0]
    ldp w12, w13, [x0, #8]
    ldp q18, q13, [x0, #-224]
    stp q22, q24, [x0, #192]
    add v22.2D, v19.2D, v22.2D
    add v9.2D, v9.2D, v16.2D
    add v24.2D, v26.2D, v24.2D
    smsubl x24, w2, w8, x24
    stp q23, q25, [x0, #160]
    ldp q12, q6, [x0, #-192]
    add v23.2D, v31.2D, v23.2D
    smsubl x28, w19, w12, x4
    smlsl v9.2D, v14.2S, v11.2S
    str x21, [x0, #472]
    add v18.2D, v18.2D, v23.2D
    add x21, x21, x23
    add v25.2D, v30.2D, v25.2D
    ext v29.16B, v14.16B, v14.16B, #8
    add x5, x17, x27
    add x16, x1, x26
    stp x24, x26, [x0, #480]
    ldp x23, x4, [x0, #304]
    add v10.2D, v20.2D, v10.2D
    add v12.2D, v12.2D, v22.2D
    smlsl2 v23.2D, v14.4S, v11.4S
    ldp x8, x26, [x0, #288]
    stp x15, x1, [x0, #336]
    smlsl2 v9.2D, v14.4S, v17.4S
    ldp w27, w7, [x0, #0]
    add x15, x15, x24
    add x25, x4, x20
    smlsl2 v22.2D, v15.4S, v11.4S
    ldp w1, w2, [x0, #-16]
    smlsl2 v10.2D, v29.4S, v11.4S
    add v13.2D, v13.2D, v25.2D
    add v6.2D, v6.2D, v24.2D
    smlsl v23.2D, v15.2S, v11.2S
    smlsl v9.2D, v15.2S, v17.2S
    ext v21.16B, v15.16B, v15.16B, #8
    ext v28.16B, v2.16B, v2.16B, #8
    add x26, x26, x16
    smsubl x16, w1, w13, x16
    add x24, x8, x15
    smsubl x20, w27, w13, x20
    smlsl v22.2D, v2.2S, v11.2S
    smsubl x8, w7, w13, x14
    smlsl v10.2D, v29.2S, v11.2S
    smlsl2 v24.2D, v28.4S, v11.4S
    smlsl2 v23.2D, v15.4S, v17.4S
    smlsl2 v25.2D, v21.4S, v11.4S
    smlsl2 v10.2D, v21.4S, v17.4S
    smsubl x20, w7, w12, x20
    smsubl x21, w19, w13, x21
    smlsl2 v22.2D, v2.4S, v17.4S
    smsubl x15, w6, w13, x15
    smsubl x13, w2, w13, x5
    smlsl2 v9.2D, v15.4S, v8.4S
    smlsl v24.2D, v28.2S, v11.2S
    smlsl2 v16.2D, v2.4S, v11.4S
    smlsl v23.2D, v2.2S, v17.2S
    smlsl v25.2D, v21.2S, v11.2S
    smlsl v12.2D, v14.2S, v17.2S
    smlsl v10.2D, v21.2S, v17.2S
    ldp w10, w11, [x0, #-8]
    stp x20, x8, [x0, #456]
    ldp w9, w14, [x0, #-24]
    smsubl x15, w1, w12, x15
    smsubl x16, w2, w12, x16
    add v11.4S, v7.4S, v11.4S
    smsubl x21, w6, w12, x21
    smlsl2 v6.2D, v29.4S, v17.4S
    smlsl v9.2D, v2.2S, v8.2S
    smsubl x8, w27, w12, x13
    add x5, x23, x5
    smlsl2 v12.2D, v14.4S, v8.4S
    smlsl2 v10.2D, v28.4S, v8.4S
    smsubl x24, w19, w9, x24
    smlsl2 v23.2D, v2.4S, v8.4S
    add v2.4S, v5.4S, v2.4S
    smsubl x21, w1, w11, x21
    smlsl2 v25.2D, v28.4S, v17.4S
    smlsl v6.2D, v29.2S, v17.2S
    smsubl x26, w19, w14, x26
    smlsl2 v9.2D, v2.4S, v11.4S
    smlsl v25.2D, v28.2S, v17.2S
    smlsl v10.2D, v28.2S, v8.2S
    smlsl v18.2D, v14.2S, v8.2S
    add v17.4S, v4.4S, v17.4S
    smsubl x12, w19, w11, x25
    smsubl x19, w19, w10, x5
    smsubl x21, w2, w10, x21
    str q9, [x0, #32]
    smsubl x15, w2, w11, x15
    add v9.4S, v3.4S, v8.4S
    smlsl v12.2D, v15.2S, v8.2S
    add v14.4S, v0.4S, v14.4S
    smsubl x15, w27, w10, x15
    add v15.4S, v1.4S, v15.4S
    stp q10, q23, [x0, #48]
    addp v10.4S, v14.4S, v9.4S
    smsubl x28, w6, w11, x28
    smsubl x16, w27, w11, x16
    smsubl x16, w7, w10, x16
    smsubl x28, w1, w10, x28
    smsubl x21, w27, w14, x21
    addp v23.4S, v15.4S, v17.4S
    smsubl x12, w6, w10, x12
    smsubl x21, w7, w9, x21
    smsubl x26, w6, w9, x26
    smsubl x15, w7, w14, x15
    stp q10, q23, [x0, #-80]
    addp v10.4S, v2.4S, v11.4S
    smsubl x20, w6, w14, x19
    smsubl x10, w1, w9, x20
    smsubl x19, w2, w14, x28
    smsubl x27, w27, w9, x19
    smsubl x1, w1, w14, x12
    str q10, [x0, #-48]
    ldp w5, w13, [x0, #-40]
    smsubl x1, w2, w9, x1
    ldp w28, w9, [x0, #-64]
    stp q24, q16, [x0, #112]
    stp x21, x15, [x0, #424]
    ldp w15, w20, [x0, #-48]
    smsubl x6, w7, w11, x8
    smsubl x26, w28, w13, x26
    stp x16, x6, [x0, #440]
    smsubl x27, w20, w13, x27
    smsubl x10, w9, w13, x10
    ldp x16, x14, [x0, #368]
    ldp w6, w8, [x0, #-80]
    smsubl x24, w8, w13, x24
    str x27, [x0, #416]
    smsubl x27, w15, w5, x10
    smsubl x10, w6, w5, x16
    smsubl x16, w6, w13, x14
    ext v24.16B, v14.16B, v14.16B, #8
    ldp w11, w12, [x0, #-56]
    str q20, [x0, #144]
    smsubl x14, w15, w13, x1
    smsubl x16, w8, w5, x16
    smsubl x24, w28, w5, x24
    smsubl x26, w9, w5, x26
    smsubl x26, w15, w12, x26
    smsubl x10, w8, w12, x10
    smsubl x27, w20, w12, x27
    smsubl x24, w9, w12, x24
    smlsl2 v18.2D, v14.4S, v11.4S
    smlsl2 v20.2D, v24.4S, v11.4S
    ldp w7, w25, [x0, #-72]
    smlsl v27.2D, v14.2S, v11.2S
    smsubl x24, w15, w11, x24
    smsubl x22, w6, w12, x22
    smsubl x12, w28, w12, x16
    ext v16.16B, v15.16B, v15.16B, #8
    smsubl x26, w20, w11, x26
    smsubl x21, w8, w11, x22
    smsubl x17, w6, w11, x17
    smsubl x24, w20, w25, x24
    stp q25, q22, [x0, #80]
    ldp q25, q23, [x0, #-256]
    smlsl2 v26.2D, v24.4S, v17.4S
    smlsl2 v27.2D, v14.4S, v17.4S
    smlsl v20.2D, v24.2S, v11.2S
    smsubl x16, w20, w5, x14
    smsubl x5, w28, w11, x10
    smlsl v18.2D, v15.2S, v11.2S
    smsubl x5, w9, w25, x5
    smlsl2 v20.2D, v16.4S, v17.4S
    smlsl v27.2D, v15.2S, v17.2S
    ext v22.16B, v2.16B, v2.16B, #8
    stp x24, x26, [x0, #384]
    ldp x2, x19, [x0, #336]
    ldp x13, x1, [x0, #272]
    smsubl x10, w9, w11, x12
    ldp x11, x22, [x0, #320]
    smsubl x5, w15, w7, x5
    smlsl v19.2D, v14.2S, v17.2S
    smsubl x26, w15, w25, x10
    smlsl v26.2D, v24.2S, v17.2S
    smlsl v20.2D, v16.2S, v17.2S
    smlsl2 v19.2D, v14.4S, v9.4S
    stp x27, x16, [x0, #400]
    smsubl x15, w8, w25, x17
    add x1, x1, x22
    smsubl x10, w20, w7, x26
    add x13, x13, x11
    ldp x11, x20, [x0, #288]
    smlsl2 v18.2D, v15.4S, v17.4S
    smlsl v31.2D, v14.2S, v9.2S
    smlsl2 v27.2D, v15.4S, v9.4S
    smlsl2 v26.2D, v16.4S, v9.4S
    smlsl v18.2D, v2.2S, v17.2S
    smlsl2 v20.2D, v22.4S, v9.4S
    ldp x27, x16, [x0, #256]
    smsubl x17, w6, w25, x19
    smsubl x24, w28, w25, x21
    smlsl2 v30.2D, v24.4S, v9.4S
    smlsl v26.2D, v16.2S, v9.2S
    smlsl v19.2D, v15.2S, v9.2S
    smsubl x9, w9, w7, x24
    smlsl v27.2D, v2.2S, v9.2S
    smlsl2 v13.2D, v29.4S, v8.4S
    smlsl2 v6.2D, v21.4S, v8.4S
    smlsl v30.2D, v24.2S, v9.2S
    smlsl v20.2D, v22.2S, v9.2S
    smlsl v6.2D, v21.2S, v8.2S
    add x25, x27, x23
    ldp x19, x22, [x0, #240]
    smsubl x8, w8, w7, x17
    add x27, x16, x4
    smlsl v13.2D, v29.2S, v8.2S
    ldp q8, q21, [x0, #-160]
    ldp q10, q29, [x0, #-192]
    smsubl x2, w6, w7, x2
    smlsl2 v18.2D, v2.4S, v9.4S
    smlsl2 v6.2D, v22.4S, v11.4S
    add v8.2D, v25.2D, v8.2D
    smlsl2 v13.2D, v16.4S, v11.4S
    add x24, x19, x11
    add x6, x22, x20
    addp v9.4S, v0.4S, v3.4S
    add x2, x2, x24
    smlsl2 v12.2D, v15.4S, v11.4S
    add v21.2D, v23.2D, v21.2D
    add v27.2D, v27.2D, v8.2D
    umov w17, v9.s[2]
    umov w11, v9.s[0]
    smlsl v6.2D, v22.2S, v11.2S
    smlsl v12.2D, v2.2S, v11.2S
    smlsl v13.2D, v16.2S, v11.2S
    umov w21, v9.s[3]
    umov w19, v9.s[1]
    add v20.2D, v20.2D, v21.2D
    smsubl x4, w11, w17, x24
    smlsl v8.2D, v0.2S, v7.2S
    smlsl2 v27.2D, v5.4S, v7.4S
    smlsl2 v12.2D, v2.4S, v17.4S
    ldp q2, q28, [x0, #-288]
    smlsl2 v13.2D, v22.4S, v17.4S
    stp q27, q20, [x0, #-64]
    smsubl x24, w11, w21, x6
    stp q12, q6, [x0, #0]
    smlsl v13.2D, v22.2S, v17.2S
    addp v11.4S, v1.4S, v4.4S
    smlsl2 v8.2D, v0.4S, v4.4S
    add v10.2D, v2.2D, v10.2D
    ldp q6, q12, [x0, #-224]
    ext v17.16B, v0.16B, v0.16B, #8
    smsubl x24, w19, w17, x24
    smsubl x7, w28, w7, x15
    add v19.2D, v19.2D, v10.2D
    smlsl v8.2D, v1.2S, v4.2S
    smlsl2 v21.2D, v17.4S, v7.4S
    add v29.2D, v28.2D, v29.2D
    smlsl2 v19.2D, v1.4S, v7.4S
    stp q18, q13, [x0, #-32]
    add x8, x8, x6
    stp x4, x24, [x0, #288]
    ldp q13, q18, [x0, #-320]
    umov w12, v11.s[2]
    smlsl v10.2D, v0.2S, v4.2S
    add v26.2D, v26.2D, v29.2D
    smlsl2 v8.2D, v1.4S, v3.4S
    add v6.2D, v13.2D, v6.2D
    add v12.2D, v18.2D, v12.2D
    smlsl v21.2D, v17.2S, v7.2S
    add x24, x9, x27
    smsubl x6, w11, w12, x25
    smlsl2 v29.2D, v17.4S, v4.4S
    ext v18.16B, v5.16B, v5.16B, #8
    add x4, x7, x25
    ext v13.16B, v1.16B, v1.16B, #8
    add v31.2D, v31.2D, v6.2D
    add v30.2D, v30.2D, v12.2D
    smlsl v8.2D, v5.2S, v3.2S
    smlsl v29.2D, v17.2S, v4.2S
    smlsl2 v10.2D, v0.4S, v3.4S
    addp v14.4S, v5.4S, v7.4S
    umov w14, v11.s[3]
    smsubl x9, w19, w21, x6
    add x10, x10, x1
    smlsl v19.2D, v5.2S, v7.2S
    smlsl2 v31.2D, v0.4S, v7.4S
    smlsl2 v12.2D, v17.4S, v3.4S
    smlsl v6.2D, v0.2S, v3.2S
    smlsl2 v30.2D, v13.4S, v7.4S
    smlsl2 v21.2D, v13.4S, v4.4S
    smlsl2 v29.2D, v13.4S, v3.4S
    smlsl2 v19.2D, v5.4S, v4.4S
    smlsl v10.2D, v1.2S, v3.2S
    umov w20, v14.s[2]
    smsubl x27, w11, w14, x27
    smlsl v31.2D, v1.2S, v7.2S
    smlsl v12.2D, v17.2S, v3.2S
    smlsl v21.2D, v13.2S, v4.2S
    umov w7, v11.s[0]
    smlsl2 v26.2D, v18.4S, v7.4S
    smlsl v30.2D, v13.2S, v7.2S
    smlsl v29.2D, v13.2S, v3.2S
    smlsl v26.2D, v18.2S, v7.2S
    smlsl2 v30.2D, v18.4S, v4.4S
    smsubl x28, w7, w17, x9
    stp q6, q12, [x0, #-224]
    add x5, x5, x13
    smlsl2 v31.2D, v1.4S, v4.4S
    umov w6, v14.s[3]
    stp q10, q29, [x0, #-192]
    smsubl x27, w19, w12, x27
    smlsl2 v21.2D, v18.4S, v3.4S
    stp q19, q26, [x0, #-96]
    smlsl v31.2D, v5.2S, v4.2S
    smsubl x27, w7, w21, x27
    str x10, [x0, #376]
    smsubl x1, w11, w6, x1
    umov w25, v11.s[1]
    smlsl v21.2D, v18.2S, v3.2S
    smlsl v30.2D, v18.2S, v4.2S
    smsubl x23, w19, w20, x1
    smlsl2 v31.2D, v5.4S, v3.4S
    smsubl x15, w7, w6, x8
    smsubl x8, w19, w6, x2
    stp q8, q21, [x0, #-160]
    smsubl x1, w7, w20, x8
    smsubl x27, w25, w17, x27
    smsubl x9, w11, w20, x13
    smsubl x13, w7, w14, x23
    umov w10, v14.s[0]
    stp q31, q30, [x0, #-128]
    umov w26, v14.s[1]
    smsubl x9, w19, w14, x9
    smsubl x16, w7, w12, x9
    smsubl x15, w25, w20, x15
    smsubl x7, w25, w12, x13
    smsubl x11, w25, w21, x16
    stp x28, x27, [x0, #304]
    smsubl x15, w10, w14, x15
    smsubl x9, w25, w14, x1
    smsubl x19, w10, w21, x7
    smsubl x23, w26, w17, x19
    smsubl x19, w26, w6, x5
    smsubl x1, w10, w12, x9
    smsubl x28, w10, w17, x11
    smsubl x15, w26, w12, x15
    smsubl x21, w26, w21, x1
    smsubl x16, w25, w6, x4
    smsubl x2, w10, w6, x24
    smsubl x17, w26, w20, x2
    smsubl x16, w10, w20, x16
    stp x28, x23, [x0, #320]
    stp x21, x15, [x0, #336]
    smsubl x16, w26, w14, x16
    str x19, [x0, #368]
    stp x16, x17, [x0, #352]
    add x3, x3, #144
    add x1, x3, #1152
    add x2, x3, #1728
    add x0, x0, #848
    // Complete the mixed scalar and vector product for this row.
    ldp q3, q4, [x2, #0]
    ldr q11, [x2, #128]
    ldp q0, q1, [x1, #0]
    ldp q7, q8, [x2, #32]
    ldp w4, w5, [x3, #16]
    ldp w10, w11, [x3, #24]
    ldp q12, q13, [x1, #64]
    ldp q14, q15, [x1, #96]
    ext v18.16B, v0.16B, v0.16B, #8
    ext v21.16B, v1.16B, v1.16B, #8
    ldp q9, q10, [x2, #64]
    smull2 v19.2D, v18.4S, v3.4S
    ldp w12, w13, [x3, #40]
    ldp w8, w9, [x3, #8]
    ldp w6, w7, [x3, #32]
    smull v20.2D, v1.2S, v4.2S
    smull x24, w4, w10
    ldr q2, [x1, #128]
    ldp q16, q17, [x2, #96]
    smlal v19.2D, v18.2S, v3.2S
    smull v18.2D, v18.2S, v4.2S
    ldp q5, q6, [x1, #32]
    ldp w1, w2, [x3, #0]
    smlal2 v18.2D, v21.4S, v3.4S
    smull x16, w1, w10
    smull x21, w2, w10
    ext v23.16B, v1.16B, v5.16B, #8
    smull v22.2D, v0.2S, v3.2S
    smlal v20.2D, v21.2S, v7.2S
    smull x26, w5, w13
    ext v28.16B, v4.16B, v4.16B, #8
    smull x15, w1, w9
    ext v27.16B, v4.16B, v7.16B, #8
    smlal2 v18.2D, v1.4S, v4.4S
    smull x27, w6, w13
    sub v28.4S, v28.4S, v7.4S
    smaddl x24, w5, w12, x24
    smull x28, w7, w13
    sub v29.4S, v3.4S, v27.4S
    sub w10, w10, w13
    sub v26.4S, v0.4S, v23.4S
    smaddl x26, w6, w12, x26
    sub v21.4S, v21.4S, v5.4S
    smlal2 v20.2D, v23.4S, v4.4S
    smaddl x26, w7, w11, x26
    smaddl x16, w2, w9, x16
    smaddl x21, w4, w9, x21
    sub w9, w9, w12
    add v30.2D, v19.2D, v20.2D
    smull2 v24.2D, v1.4S, v7.4S
    smlsl2 v20.2D, v21.4S, v28.4S
    add v31.2D, v22.2D, v18.2D
    smaddl x24, w6, w11, x24
    smaddl x15, w2, w8, x15
    smaddl x16, w4, w8, x16
    smull x14, w1, w8
    sub w1, w1, w5
    smlsl2 v18.2D, v26.4S, v28.4S
    smaddl x21, w5, w11, x21
    smlsl v31.2D, v26.2S, v29.2S
    smaddl x27, w7, w12, x27
    add x17, x14, x21
    sub w2, w2, w6
    sub w4, w4, w7
    sub w8, w8, w11
    smlal v24.2D, v5.2S, v7.2S
    smlsl2 v18.2D, v21.4S, v29.4S
    ldp w12, w13, [x3, #88]
    add x20, x16, x26
    smull v25.2D, v0.2S, v4.2S
    smsubl x20, w1, w10, x20
    ext v21.16B, v21.16B, v26.16B, #8
    add x19, x15, x24
    stp q22, q19, [x0, #-320]
    smlal2 v24.2D, v5.4S, v4.4S
    smlal2 v25.2D, v0.4S, v3.4S
    smsubl x20, w4, w8, x20
    smull2 v28.2D, v21.4S, v28.4S
    ldp w6, w5, [x3, #80]
    smsubl x17, w1, w8, x17
    ext v29.16B, v29.16B, v29.16B, #8
    smsubl x19, w1, w9, x19
    smsubl x24, w4, w10, x24
    smsubl x21, w2, w10, x21
    smlsl v30.2D, v26.2S, v29.2S
    smlal v25.2D, v1.2S, v3.2S
    sub v28.2D, v24.2D, v28.2D
    smsubl x19, w2, w8, x19
    smsubl x20, w2, w9, x20
    stp x14, x15, [x0, #240]
    ldp w10, w11, [x3, #72]
    ldp w1, w2, [x3, #48]
    smsubl x21, w4, w9, x21
    smlsl2 v30.2D, v26.4S, v29.4S
    add v28.2D, v25.2D, v28.2D
    ext v29.16B, v29.16B, v29.16B, #8
    stp q25, q31, [x0, #-288]
    ext v31.16B, v6.16B, v6.16B, #8
    smlsl v28.2D, v21.2S, v29.2S
    ldp w8, w9, [x3, #56]
    ldp w4, w7, [x3, #64]
    stp x16, x17, [x0, #256]
    smull x22, w6, w13
    stp x19, x20, [x0, #272]
    smull x16, w1, w10
    smull2 v23.2D, v23.4S, v7.4S
    smull x15, w2, w10
    smlsl2 v28.2D, v26.4S, v29.4S
    smaddl x25, w5, w12, x22
    smaddl x19, w2, w9, x16
    smaddl x28, w1, w9, x28
    smlal2 v23.2D, v5.4S, v27.4S
    smull2 v29.2D, v5.4S, v7.4S
    stp q30, q28, [x0, #-256]
    ext v28.16B, v6.16B, v12.16B, #8
    smaddl x27, w1, w8, x27
    smull x22, w4, w10
    smull v22.2D, v6.2S, v9.2S
    smull x14, w7, w13
    smlal2 v29.2D, v31.4S, v8.4S
    smlal v29.2D, v31.2S, v8.2S
    smull v31.2D, v31.2S, v9.2S
    smlal2 v22.2D, v6.4S, v8.4S
    smaddl x28, w2, w8, x28
    smaddl x15, w4, w9, x15
    sub w1, w1, w7
    smaddl x17, w6, w12, x14
    sub w9, w9, w12
    smlal v23.2D, v6.2S, v8.2S
    smaddl x17, w5, w11, x17
    smaddl x20, w4, w8, x19
    ext v27.16B, v9.16B, v10.16B, #8
    add v18.2D, v18.2D, v23.2D
    smlal2 v31.2D, v28.4S, v8.4S
    smlal v22.2D, v12.2S, v8.2S
    sub v25.4S, v8.4S, v27.4S
    add x21, x21, x27
    smaddl x15, w7, w11, x15
    smull x23, w5, w13
    add x16, x20, x17
    smull v30.2D, v12.2S, v9.2S
    smull2 v19.2D, v12.4S, v10.4S
    sub w2, w2, w6
    sub w10, w10, w13
    ext v26.16B, v12.16B, v13.16B, #8
    smlal2 v31.2D, v12.4S, v9.4S
    smsubl x13, w2, w9, x16
    add v24.2D, v24.2D, v22.2D
    smaddl x7, w7, w12, x22
    sub w4, w4, w5
    smlal v19.2D, v13.2S, v10.2S
    add x24, x24, x28
    sub w8, w8, w11
    add x26, x26, x20
    smaddl x6, w6, w11, x7
    sub v21.4S, v6.4S, v26.4S
    smsubl x5, w4, w8, x13
    smlal v30.2D, v26.2S, v10.2S
    add v23.2D, v23.2D, v31.2D
    stp x21, x24, [x0, #288]
    add v20.2D, v20.2D, v29.2D
    ldp w21, w11, [x3, #120]
    smlal2 v19.2D, v13.4S, v9.4S
    ldp w19, w13, [x3, #136]
    ldp w20, w12, [x3, #112]
    ldp w14, w16, [x3, #128]
    sub v28.4S, v28.4S, v13.4S
    smsubl x5, w1, w10, x5
    smlsl v23.2D, v21.2S, v25.2S
    add v22.2D, v22.2D, v19.2D
    smlal2 v30.2D, v26.4S, v9.4S
    stp q18, q20, [x0, #-224]
    ext v18.16B, v9.16B, v9.16B, #8
    add x27, x27, x15
    add x28, x28, x6
    smlsl2 v22.2D, v21.4S, v25.4S
    smsubl x27, w1, w8, x27
    stp q24, q23, [x0, #-192]
    ext v23.16B, v28.16B, v21.16B, #8
    add v29.2D, v29.2D, v30.2D
    sub v18.4S, v18.4S, v10.4S
    smlsl v22.2D, v23.2S, v25.2S
    smlsl2 v29.2D, v23.4S, v25.4S
    smlsl2 v31.2D, v28.4S, v25.4S
    smsubl x15, w4, w9, x15
    smsubl x28, w1, w9, x28
    smsubl x1, w4, w10, x6
    smsubl x15, w2, w10, x15
    smull v20.2D, v14.2S, v17.2S
    stp x26, x27, [x0, #304]
    smlsl2 v30.2D, v28.4S, v18.4S
    smsubl x28, w2, w8, x28
    smlsl2 v22.2D, v23.4S, v18.4S
    smlsl2 v31.2D, v21.4S, v18.4S
    ext v18.16B, v14.16B, v15.16B, #8
    ldp w24, w7, [x3, #96]
    sub w8, w21, w13
    smull x6, w20, w21
    smlsl v29.2D, v28.2S, v25.2S
    smull2 v26.2D, v26.4S, v10.4S
    smlal2 v20.2D, v14.4S, v16.4S
    sub w10, w24, w12
    stp q29, q22, [x0, #-160]
    ext v29.16B, v16.16B, v17.16B, #8
    smlal2 v26.2D, v13.4S, v27.4S
    smull2 v25.2D, v18.4S, v29.4S
    smull2 v27.2D, v13.4S, v10.4S
    ext v28.16B, v15.16B, v2.16B, #8
    smull x27, w12, w13
    ldp w26, w9, [x3, #104]
    smull x22, w24, w21
    stp x28, x5, [x0, #320]
    smull2 v22.2D, v15.4S, v11.4S
    ext v21.16B, v17.16B, v11.16B, #8
    smull2 v23.2D, v14.4S, v29.4S
    smlal v26.2D, v14.2S, v16.2S
    smaddl x4, w24, w26, x25
    smaddl x2, w24, w9, x23
    smull x24, w7, w21
    smlal2 v22.2D, v28.4S, v21.4S
    smlal2 v25.2D, v15.4S, v21.4S
    smlal v27.2D, v14.2S, v29.2S
    smaddl x27, w14, w19, x27
    sub w25, w26, w11
    smlal v20.2D, v15.2S, v16.2S
    add v31.2D, v31.2D, v26.2D
    smaddl x5, w7, w9, x22
    smaddl x24, w20, w9, x24
    smaddl x21, w20, w26, x5
    smaddl x24, w12, w11, x24
    add x15, x15, x4
    smull2 v24.2D, v28.4S, v11.4S
    smlal2 v23.2D, v18.4S, v16.4S
    smlal2 v25.2D, v28.4S, v17.4S
    smlal2 v22.2D, v2.4S, v17.4S
    smaddl x23, w7, w26, x2
    smlal v27.2D, v18.2S, v16.2S
    add v19.2D, v19.2D, v20.2D
    sub v28.4S, v14.4S, v28.4S
    smaddl x27, w16, w11, x27
    add v20.2D, v20.2D, v22.2D
    smlal2 v24.2D, v2.4S, v21.4S
    sub v21.4S, v16.4S, v21.4S
    sub w9, w9, w19
    add x4, x4, x24
    add x17, x17, x21
    smlal2 v23.2D, v15.4S, v17.4S
    smsubl x22, w10, w25, x4
    sub v29.4S, v29.4S, v11.4S
    smull x28, w14, w13
    sub v18.4S, v18.4S, v2.4S
    sub v3.4S, v3.4S, v8.4S
    sub w4, w20, w16
    add v26.2D, v26.2D, v23.2D
    add v30.2D, v30.2D, v27.2D
    add v27.2D, v27.2D, v25.2D
    add x21, x21, x27
    sub w2, w7, w14
    smaddl x28, w16, w19, x28
    add v23.2D, v23.2D, v24.2D
    smaddl x26, w12, w19, x6
    smaddl x26, w14, w11, x26
    smlsl2 v20.2D, v28.4S, v21.4S
    smlsl2 v23.2D, v18.4S, v21.4S
    sub v8.4S, v8.4S, v16.4S
    smull2 v16.2D, v2.4S, v11.4S
    smlsl v27.2D, v28.2S, v29.2S
    smsubl x21, w2, w9, x21
    sub v17.4S, v9.4S, v17.4S
    stp x27, x28, [x0, #496]
    add x24, x24, x28
    smull x6, w16, w13
    smsubl x21, w4, w25, x21
    smlsl v26.2D, v28.2S, v21.2S
    ext v21.16B, v29.16B, v21.16B, #8
    add x20, x22, x28
    sub v14.4S, v6.4S, v14.4S
    sub v15.4S, v12.4S, v15.4S
    smlsl2 v20.2D, v18.4S, v21.4S
    sub v2.4S, v13.4S, v2.4S
    smsubl x21, w10, w8, x21
    add x28, x23, x26
    smsubl x14, w10, w9, x28
    add v25.2D, v25.2D, v16.2D
    sub v5.4S, v5.4S, v13.4S
    addp v13.4S, v14.4S, v8.4S
    smlsl2 v27.2D, v28.4S, v21.4S
    add x26, x26, x6
    smsubl x10, w2, w25, x14
    sub v11.4S, v10.4S, v11.4S
    smlsl v20.2D, v28.2S, v21.2S
    smsubl x24, w4, w9, x24
    add x1, x1, x23
    addp v21.4S, v15.4S, v17.4S
    smsubl x26, w4, w8, x26
    ldp x4, x23, [x0, #320]
    smlsl2 v23.2D, v28.4S, v29.4S
    str x6, [x0, #512]
    smlsl2 v25.2D, v18.4S, v29.4S
    sub v7.4S, v7.4S, v10.4S
    str q16, [x0, #224]
    stp q13, q21, [x0, #-32]
    add x14, x10, x6
    ldp w19, w6, [x0, #-32]
    sub v4.4S, v4.4S, v9.4S
    ldp q9, q10, [x0, #-160]
    sub v0.4S, v0.4S, v6.4S
    sub v1.4S, v1.4S, v12.4S
    addp v13.4S, v2.4S, v11.4S
    add x4, x4, x14
    stp x10, x21, [x0, #368]
    add v16.2D, v27.2D, v16.2D
    str q13, [x0, #0]
    ldp w12, w13, [x0, #8]
    ldp q18, q13, [x0, #-224]
    stp q22, q24, [x0, #192]
    add v22.2D, v19.2D, v22.2D
    add v9.2D, v9.2D, v16.2D
    add v24.2D, v26.2D, v24.2D
    smsubl x24, w2, w8, x24
    stp q23, q25, [x0, #160]
    ldp q12, q6, [x0, #-192]
    add v23.2D, v31.2D, v23.2D
    smsubl x28, w19, w12, x4
    smlsl v9.2D, v14.2S, v11.2S
    str x21, [x0, #472]
    add v18.2D, v18.2D, v23.2D
    add x21, x21, x23
    add v25.2D, v30.2D, v25.2D
    ext v29.16B, v14.16B, v14.16B, #8
    add x5, x17, x27
    add x16, x1, x26
    stp x24, x26, [x0, #480]
    ldp x23, x4, [x0, #304]
    add v10.2D, v20.2D, v10.2D
    add v12.2D, v12.2D, v22.2D
    smlsl2 v23.2D, v14.4S, v11.4S
    ldp x8, x26, [x0, #288]
    stp x15, x1, [x0, #336]
    smlsl2 v9.2D, v14.4S, v17.4S
    ldp w27, w7, [x0, #0]
    add x15, x15, x24
    add x25, x4, x20
    smlsl2 v22.2D, v15.4S, v11.4S
    ldp w1, w2, [x0, #-16]
    smlsl2 v10.2D, v29.4S, v11.4S
    add v13.2D, v13.2D, v25.2D
    add v6.2D, v6.2D, v24.2D
    smlsl v23.2D, v15.2S, v11.2S
    smlsl v9.2D, v15.2S, v17.2S
    ext v21.16B, v15.16B, v15.16B, #8
    ext v28.16B, v2.16B, v2.16B, #8
    add x26, x26, x16
    smsubl x16, w1, w13, x16
    add x24, x8, x15
    smsubl x20, w27, w13, x20
    smlsl v22.2D, v2.2S, v11.2S
    smsubl x8, w7, w13, x14
    smlsl v10.2D, v29.2S, v11.2S
    smlsl2 v24.2D, v28.4S, v11.4S
    smlsl2 v23.2D, v15.4S, v17.4S
    smlsl2 v25.2D, v21.4S, v11.4S
    smlsl2 v10.2D, v21.4S, v17.4S
    smsubl x20, w7, w12, x20
    smsubl x21, w19, w13, x21
    smlsl2 v22.2D, v2.4S, v17.4S
    smsubl x15, w6, w13, x15
    smsubl x13, w2, w13, x5
    smlsl2 v9.2D, v15.4S, v8.4S
    smlsl v24.2D, v28.2S, v11.2S
    smlsl2 v16.2D, v2.4S, v11.4S
    smlsl v23.2D, v2.2S, v17.2S
    smlsl v25.2D, v21.2S, v11.2S
    smlsl v12.2D, v14.2S, v17.2S
    smlsl v10.2D, v21.2S, v17.2S
    ldp w10, w11, [x0, #-8]
    stp x20, x8, [x0, #456]
    ldp w9, w14, [x0, #-24]
    smsubl x15, w1, w12, x15
    smsubl x16, w2, w12, x16
    add v11.4S, v7.4S, v11.4S
    smsubl x21, w6, w12, x21
    smlsl2 v6.2D, v29.4S, v17.4S
    smlsl v9.2D, v2.2S, v8.2S
    smsubl x8, w27, w12, x13
    add x5, x23, x5
    smlsl2 v12.2D, v14.4S, v8.4S
    smlsl2 v10.2D, v28.4S, v8.4S
    smsubl x24, w19, w9, x24
    smlsl2 v23.2D, v2.4S, v8.4S
    add v2.4S, v5.4S, v2.4S
    smsubl x21, w1, w11, x21
    smlsl2 v25.2D, v28.4S, v17.4S
    smlsl v6.2D, v29.2S, v17.2S
    smsubl x26, w19, w14, x26
    smlsl2 v9.2D, v2.4S, v11.4S
    smlsl v25.2D, v28.2S, v17.2S
    smlsl v10.2D, v28.2S, v8.2S
    smlsl v18.2D, v14.2S, v8.2S
    add v17.4S, v4.4S, v17.4S
    smsubl x12, w19, w11, x25
    smsubl x19, w19, w10, x5
    smsubl x21, w2, w10, x21
    str q9, [x0, #32]
    smsubl x15, w2, w11, x15
    add v9.4S, v3.4S, v8.4S
    smlsl v12.2D, v15.2S, v8.2S
    add v14.4S, v0.4S, v14.4S
    smsubl x15, w27, w10, x15
    add v15.4S, v1.4S, v15.4S
    stp q10, q23, [x0, #48]
    addp v10.4S, v14.4S, v9.4S
    smsubl x28, w6, w11, x28
    smsubl x16, w27, w11, x16
    smsubl x16, w7, w10, x16
    smsubl x28, w1, w10, x28
    smsubl x21, w27, w14, x21
    addp v23.4S, v15.4S, v17.4S
    smsubl x12, w6, w10, x12
    smsubl x21, w7, w9, x21
    smsubl x26, w6, w9, x26
    smsubl x15, w7, w14, x15
    stp q10, q23, [x0, #-80]
    addp v10.4S, v2.4S, v11.4S
    smsubl x20, w6, w14, x19
    smsubl x10, w1, w9, x20
    smsubl x19, w2, w14, x28
    smsubl x27, w27, w9, x19
    smsubl x1, w1, w14, x12
    str q10, [x0, #-48]
    ldp w5, w13, [x0, #-40]
    smsubl x1, w2, w9, x1
    ldp w28, w9, [x0, #-64]
    stp q24, q16, [x0, #112]
    stp x21, x15, [x0, #424]
    ldp w15, w20, [x0, #-48]
    smsubl x6, w7, w11, x8
    smsubl x26, w28, w13, x26
    stp x16, x6, [x0, #440]
    smsubl x27, w20, w13, x27
    smsubl x10, w9, w13, x10
    ldp x16, x14, [x0, #368]
    ldp w6, w8, [x0, #-80]
    smsubl x24, w8, w13, x24
    str x27, [x0, #416]
    smsubl x27, w15, w5, x10
    smsubl x10, w6, w5, x16
    smsubl x16, w6, w13, x14
    ext v24.16B, v14.16B, v14.16B, #8
    ldp w11, w12, [x0, #-56]
    str q20, [x0, #144]
    smsubl x14, w15, w13, x1
    smsubl x16, w8, w5, x16
    smsubl x24, w28, w5, x24
    smsubl x26, w9, w5, x26
    smsubl x26, w15, w12, x26
    smsubl x10, w8, w12, x10
    smsubl x27, w20, w12, x27
    smsubl x24, w9, w12, x24
    smlsl2 v18.2D, v14.4S, v11.4S
    smlsl2 v20.2D, v24.4S, v11.4S
    ldp w7, w25, [x0, #-72]
    smlsl v27.2D, v14.2S, v11.2S
    smsubl x24, w15, w11, x24
    smsubl x22, w6, w12, x22
    smsubl x12, w28, w12, x16
    ext v16.16B, v15.16B, v15.16B, #8
    smsubl x26, w20, w11, x26
    smsubl x21, w8, w11, x22
    smsubl x17, w6, w11, x17
    smsubl x24, w20, w25, x24
    stp q25, q22, [x0, #80]
    ldp q25, q23, [x0, #-256]
    smlsl2 v26.2D, v24.4S, v17.4S
    smlsl2 v27.2D, v14.4S, v17.4S
    smlsl v20.2D, v24.2S, v11.2S
    smsubl x16, w20, w5, x14
    smsubl x5, w28, w11, x10
    smlsl v18.2D, v15.2S, v11.2S
    smsubl x5, w9, w25, x5
    smlsl2 v20.2D, v16.4S, v17.4S
    smlsl v27.2D, v15.2S, v17.2S
    ext v22.16B, v2.16B, v2.16B, #8
    stp x24, x26, [x0, #384]
    ldp x2, x19, [x0, #336]
    ldp x13, x1, [x0, #272]
    smsubl x10, w9, w11, x12
    ldp x11, x22, [x0, #320]
    smsubl x5, w15, w7, x5
    smlsl v19.2D, v14.2S, v17.2S
    smsubl x26, w15, w25, x10
    smlsl v26.2D, v24.2S, v17.2S
    smlsl v20.2D, v16.2S, v17.2S
    smlsl2 v19.2D, v14.4S, v9.4S
    stp x27, x16, [x0, #400]
    smsubl x15, w8, w25, x17
    add x1, x1, x22
    smsubl x10, w20, w7, x26
    add x13, x13, x11
    ldp x11, x20, [x0, #288]
    smlsl2 v18.2D, v15.4S, v17.4S
    smlsl v31.2D, v14.2S, v9.2S
    smlsl2 v27.2D, v15.4S, v9.4S
    smlsl2 v26.2D, v16.4S, v9.4S
    smlsl v18.2D, v2.2S, v17.2S
    smlsl2 v20.2D, v22.4S, v9.4S
    ldp x27, x16, [x0, #256]
    smsubl x17, w6, w25, x19
    smsubl x24, w28, w25, x21
    smlsl2 v30.2D, v24.4S, v9.4S
    smlsl v26.2D, v16.2S, v9.2S
    smlsl v19.2D, v15.2S, v9.2S
    smsubl x9, w9, w7, x24
    smlsl v27.2D, v2.2S, v9.2S
    smlsl2 v13.2D, v29.4S, v8.4S
    smlsl2 v6.2D, v21.4S, v8.4S
    smlsl v30.2D, v24.2S, v9.2S
    smlsl v20.2D, v22.2S, v9.2S
    smlsl v6.2D, v21.2S, v8.2S
    add x25, x27, x23
    ldp x19, x22, [x0, #240]
    smsubl x8, w8, w7, x17
    add x27, x16, x4
    smlsl v13.2D, v29.2S, v8.2S
    ldp q8, q21, [x0, #-160]
    ldp q10, q29, [x0, #-192]
    smsubl x2, w6, w7, x2
    smlsl2 v18.2D, v2.4S, v9.4S
    smlsl2 v6.2D, v22.4S, v11.4S
    add v8.2D, v25.2D, v8.2D
    smlsl2 v13.2D, v16.4S, v11.4S
    add x24, x19, x11
    add x6, x22, x20
    addp v9.4S, v0.4S, v3.4S
    add x2, x2, x24
    smlsl2 v12.2D, v15.4S, v11.4S
    add v21.2D, v23.2D, v21.2D
    add v27.2D, v27.2D, v8.2D
    umov w17, v9.s[2]
    umov w11, v9.s[0]
    smlsl v6.2D, v22.2S, v11.2S
    smlsl v12.2D, v2.2S, v11.2S
    smlsl v13.2D, v16.2S, v11.2S
    umov w21, v9.s[3]
    umov w19, v9.s[1]
    add v20.2D, v20.2D, v21.2D
    smsubl x4, w11, w17, x24
    smlsl v8.2D, v0.2S, v7.2S
    smlsl2 v27.2D, v5.4S, v7.4S
    smlsl2 v12.2D, v2.4S, v17.4S
    ldp q2, q28, [x0, #-288]
    smlsl2 v13.2D, v22.4S, v17.4S
    stp q27, q20, [x0, #-64]
    smsubl x24, w11, w21, x6
    stp q12, q6, [x0, #0]
    smlsl v13.2D, v22.2S, v17.2S
    addp v11.4S, v1.4S, v4.4S
    smlsl2 v8.2D, v0.4S, v4.4S
    add v10.2D, v2.2D, v10.2D
    ldp q6, q12, [x0, #-224]
    ext v17.16B, v0.16B, v0.16B, #8
    smsubl x24, w19, w17, x24
    smsubl x7, w28, w7, x15
    add v19.2D, v19.2D, v10.2D
    smlsl v8.2D, v1.2S, v4.2S
    smlsl2 v21.2D, v17.4S, v7.4S
    add v29.2D, v28.2D, v29.2D
    smlsl2 v19.2D, v1.4S, v7.4S
    stp q18, q13, [x0, #-32]
    add x8, x8, x6
    stp x4, x24, [x0, #288]
    ldp q13, q18, [x0, #-320]
    umov w12, v11.s[2]
    smlsl v10.2D, v0.2S, v4.2S
    add v26.2D, v26.2D, v29.2D
    smlsl2 v8.2D, v1.4S, v3.4S
    add v6.2D, v13.2D, v6.2D
    add v12.2D, v18.2D, v12.2D
    smlsl v21.2D, v17.2S, v7.2S
    add x24, x9, x27
    smsubl x6, w11, w12, x25
    smlsl2 v29.2D, v17.4S, v4.4S
    ext v18.16B, v5.16B, v5.16B, #8
    add x4, x7, x25
    ext v13.16B, v1.16B, v1.16B, #8
    add v31.2D, v31.2D, v6.2D
    add v30.2D, v30.2D, v12.2D
    smlsl v8.2D, v5.2S, v3.2S
    smlsl v29.2D, v17.2S, v4.2S
    smlsl2 v10.2D, v0.4S, v3.4S
    addp v14.4S, v5.4S, v7.4S
    umov w14, v11.s[3]
    smsubl x9, w19, w21, x6
    add x10, x10, x1
    smlsl v19.2D, v5.2S, v7.2S
    smlsl2 v31.2D, v0.4S, v7.4S
    smlsl2 v12.2D, v17.4S, v3.4S
    smlsl v6.2D, v0.2S, v3.2S
    smlsl2 v30.2D, v13.4S, v7.4S
    smlsl2 v21.2D, v13.4S, v4.4S
    smlsl2 v29.2D, v13.4S, v3.4S
    smlsl2 v19.2D, v5.4S, v4.4S
    smlsl v10.2D, v1.2S, v3.2S
    umov w20, v14.s[2]
    smsubl x27, w11, w14, x27
    smlsl v31.2D, v1.2S, v7.2S
    smlsl v12.2D, v17.2S, v3.2S
    smlsl v21.2D, v13.2S, v4.2S
    umov w7, v11.s[0]
    smlsl2 v26.2D, v18.4S, v7.4S
    smlsl v30.2D, v13.2S, v7.2S
    smlsl v29.2D, v13.2S, v3.2S
    smlsl v26.2D, v18.2S, v7.2S
    smlsl2 v30.2D, v18.4S, v4.4S
    smsubl x28, w7, w17, x9
    stp q6, q12, [x0, #-224]
    add x5, x5, x13
    smlsl2 v31.2D, v1.4S, v4.4S
    umov w6, v14.s[3]
    stp q10, q29, [x0, #-192]
    smsubl x27, w19, w12, x27
    smlsl2 v21.2D, v18.4S, v3.4S
    stp q19, q26, [x0, #-96]
    smlsl v31.2D, v5.2S, v4.2S
    smsubl x27, w7, w21, x27
    str x10, [x0, #376]
    smsubl x1, w11, w6, x1
    umov w25, v11.s[1]
    smlsl v21.2D, v18.2S, v3.2S
    smlsl v30.2D, v18.2S, v4.2S
    smsubl x23, w19, w20, x1
    smlsl2 v31.2D, v5.4S, v3.4S
    smsubl x15, w7, w6, x8
    smsubl x8, w19, w6, x2
    stp q8, q21, [x0, #-160]
    smsubl x1, w7, w20, x8
    smsubl x27, w25, w17, x27
    smsubl x9, w11, w20, x13
    smsubl x13, w7, w14, x23
    umov w10, v14.s[0]
    stp q31, q30, [x0, #-128]
    umov w26, v14.s[1]
    smsubl x9, w19, w14, x9
    smsubl x16, w7, w12, x9
    smsubl x15, w25, w20, x15
    smsubl x7, w25, w12, x13
    smsubl x11, w25, w21, x16
    stp x28, x27, [x0, #304]
    smsubl x15, w10, w14, x15
    smsubl x9, w25, w14, x1
    smsubl x19, w10, w21, x7
    smsubl x23, w26, w17, x19
    smsubl x19, w26, w6, x5
    smsubl x1, w10, w12, x9
    smsubl x28, w10, w17, x11
    smsubl x15, w26, w12, x15
    smsubl x21, w26, w21, x1
    smsubl x16, w25, w6, x4
    smsubl x2, w10, w6, x24
    smsubl x17, w26, w20, x2
    smsubl x16, w10, w20, x16
    stp x28, x23, [x0, #320]
    stp x21, x15, [x0, #336]
    smsubl x16, w26, w14, x16
    str x19, [x0, #368]
    stp x16, x17, [x0, #352]
    add x3, x3, #432
    add x1, sp, #1184
    add x2, sp, #1904
    add x0, x0, #848
    // Complete the mixed scalar and vector product for this row.
    ldp q3, q4, [x2, #0]
    ldr q11, [x2, #128]
    ldp q0, q1, [x1, #0]
    ldp q7, q8, [x2, #32]
    ldp w4, w5, [x3, #16]
    ldp w10, w11, [x3, #24]
    ldp q12, q13, [x1, #64]
    ldp q14, q15, [x1, #96]
    ext v18.16B, v0.16B, v0.16B, #8
    ext v21.16B, v1.16B, v1.16B, #8
    ldp q9, q10, [x2, #64]
    smull2 v19.2D, v18.4S, v3.4S
    ldp w12, w13, [x3, #40]
    ldp w8, w9, [x3, #8]
    ldp w6, w7, [x3, #32]
    smull v20.2D, v1.2S, v4.2S
    smull x24, w4, w10
    ldr q2, [x1, #128]
    ldp q16, q17, [x2, #96]
    smlal v19.2D, v18.2S, v3.2S
    smull v18.2D, v18.2S, v4.2S
    ldp q5, q6, [x1, #32]
    ldp w1, w2, [x3, #0]
    smlal2 v18.2D, v21.4S, v3.4S
    smull x16, w1, w10
    smull x21, w2, w10
    ext v23.16B, v1.16B, v5.16B, #8
    smull v22.2D, v0.2S, v3.2S
    smlal v20.2D, v21.2S, v7.2S
    smull x26, w5, w13
    ext v28.16B, v4.16B, v4.16B, #8
    smull x15, w1, w9
    ext v27.16B, v4.16B, v7.16B, #8
    smlal2 v18.2D, v1.4S, v4.4S
    smull x27, w6, w13
    sub v28.4S, v28.4S, v7.4S
    smaddl x24, w5, w12, x24
    smull x28, w7, w13
    sub v29.4S, v3.4S, v27.4S
    sub w10, w10, w13
    sub v26.4S, v0.4S, v23.4S
    smaddl x26, w6, w12, x26
    sub v21.4S, v21.4S, v5.4S
    smlal2 v20.2D, v23.4S, v4.4S
    smaddl x26, w7, w11, x26
    smaddl x16, w2, w9, x16
    smaddl x21, w4, w9, x21
    sub w9, w9, w12
    add v30.2D, v19.2D, v20.2D
    smull2 v24.2D, v1.4S, v7.4S
    smlsl2 v20.2D, v21.4S, v28.4S
    add v31.2D, v22.2D, v18.2D
    smaddl x24, w6, w11, x24
    smaddl x15, w2, w8, x15
    smaddl x16, w4, w8, x16
    smull x14, w1, w8
    sub w1, w1, w5
    smlsl2 v18.2D, v26.4S, v28.4S
    smaddl x21, w5, w11, x21
    smlsl v31.2D, v26.2S, v29.2S
    smaddl x27, w7, w12, x27
    add x17, x14, x21
    sub w2, w2, w6
    sub w4, w4, w7
    sub w8, w8, w11
    smlal v24.2D, v5.2S, v7.2S
    smlsl2 v18.2D, v21.4S, v29.4S
    ldp w12, w13, [x3, #88]
    add x20, x16, x26
    smull v25.2D, v0.2S, v4.2S
    smsubl x20, w1, w10, x20
    ext v21.16B, v21.16B, v26.16B, #8
    add x19, x15, x24
    stp q22, q19, [x0, #-320]
    smlal2 v24.2D, v5.4S, v4.4S
    smlal2 v25.2D, v0.4S, v3.4S
    smsubl x20, w4, w8, x20
    smull2 v28.2D, v21.4S, v28.4S
    ldp w6, w5, [x3, #80]
    smsubl x17, w1, w8, x17
    ext v29.16B, v29.16B, v29.16B, #8
    smsubl x19, w1, w9, x19
    smsubl x24, w4, w10, x24
    smsubl x21, w2, w10, x21
    smlsl v30.2D, v26.2S, v29.2S
    smlal v25.2D, v1.2S, v3.2S
    sub v28.2D, v24.2D, v28.2D
    smsubl x19, w2, w8, x19
    smsubl x20, w2, w9, x20
    stp x14, x15, [x0, #240]
    ldp w10, w11, [x3, #72]
    ldp w1, w2, [x3, #48]
    smsubl x21, w4, w9, x21
    smlsl2 v30.2D, v26.4S, v29.4S
    add v28.2D, v25.2D, v28.2D
    ext v29.16B, v29.16B, v29.16B, #8
    stp q25, q31, [x0, #-288]
    ext v31.16B, v6.16B, v6.16B, #8
    smlsl v28.2D, v21.2S, v29.2S
    ldp w8, w9, [x3, #56]
    ldp w4, w7, [x3, #64]
    stp x16, x17, [x0, #256]
    smull x22, w6, w13
    stp x19, x20, [x0, #272]
    smull x16, w1, w10
    smull2 v23.2D, v23.4S, v7.4S
    smull x15, w2, w10
    smlsl2 v28.2D, v26.4S, v29.4S
    smaddl x25, w5, w12, x22
    smaddl x19, w2, w9, x16
    smaddl x28, w1, w9, x28
    smlal2 v23.2D, v5.4S, v27.4S
    smull2 v29.2D, v5.4S, v7.4S
    stp q30, q28, [x0, #-256]
    ext v28.16B, v6.16B, v12.16B, #8
    smaddl x27, w1, w8, x27
    smull x22, w4, w10
    smull v22.2D, v6.2S, v9.2S
    smull x14, w7, w13
    smlal2 v29.2D, v31.4S, v8.4S
    smlal v29.2D, v31.2S, v8.2S
    smull v31.2D, v31.2S, v9.2S
    smlal2 v22.2D, v6.4S, v8.4S
    smaddl x28, w2, w8, x28
    smaddl x15, w4, w9, x15
    sub w1, w1, w7
    smaddl x17, w6, w12, x14
    sub w9, w9, w12
    smlal v23.2D, v6.2S, v8.2S
    smaddl x17, w5, w11, x17
    smaddl x20, w4, w8, x19
    ext v27.16B, v9.16B, v10.16B, #8
    add v18.2D, v18.2D, v23.2D
    smlal2 v31.2D, v28.4S, v8.4S
    smlal v22.2D, v12.2S, v8.2S
    sub v25.4S, v8.4S, v27.4S
    add x21, x21, x27
    smaddl x15, w7, w11, x15
    smull x23, w5, w13
    add x16, x20, x17
    smull v30.2D, v12.2S, v9.2S
    smull2 v19.2D, v12.4S, v10.4S
    sub w2, w2, w6
    sub w10, w10, w13
    ext v26.16B, v12.16B, v13.16B, #8
    smlal2 v31.2D, v12.4S, v9.4S
    smsubl x13, w2, w9, x16
    add v24.2D, v24.2D, v22.2D
    smaddl x7, w7, w12, x22
    sub w4, w4, w5
    smlal v19.2D, v13.2S, v10.2S
    add x24, x24, x28
    sub w8, w8, w11
    add x26, x26, x20
    smaddl x6, w6, w11, x7
    sub v21.4S, v6.4S, v26.4S
    smsubl x5, w4, w8, x13
    smlal v30.2D, v26.2S, v10.2S
    add v23.2D, v23.2D, v31.2D
    stp x21, x24, [x0, #288]
    add v20.2D, v20.2D, v29.2D
    ldp w21, w11, [x3, #120]
    smlal2 v19.2D, v13.4S, v9.4S
    ldp w19, w13, [x3, #136]
    ldp w20, w12, [x3, #112]
    ldp w14, w16, [x3, #128]
    sub v28.4S, v28.4S, v13.4S
    smsubl x5, w1, w10, x5
    smlsl v23.2D, v21.2S, v25.2S
    add v22.2D, v22.2D, v19.2D
    smlal2 v30.2D, v26.4S, v9.4S
    stp q18, q20, [x0, #-224]
    ext v18.16B, v9.16B, v9.16B, #8
    add x27, x27, x15
    add x28, x28, x6
    smlsl2 v22.2D, v21.4S, v25.4S
    smsubl x27, w1, w8, x27
    stp q24, q23, [x0, #-192]
    ext v23.16B, v28.16B, v21.16B, #8
    add v29.2D, v29.2D, v30.2D
    sub v18.4S, v18.4S, v10.4S
    smlsl v22.2D, v23.2S, v25.2S
    smlsl2 v29.2D, v23.4S, v25.4S
    smlsl2 v31.2D, v28.4S, v25.4S
    smsubl x15, w4, w9, x15
    smsubl x28, w1, w9, x28
    smsubl x1, w4, w10, x6
    smsubl x15, w2, w10, x15
    smull v20.2D, v14.2S, v17.2S
    stp x26, x27, [x0, #304]
    smlsl2 v30.2D, v28.4S, v18.4S
    smsubl x28, w2, w8, x28
    smlsl2 v22.2D, v23.4S, v18.4S
    smlsl2 v31.2D, v21.4S, v18.4S
    ext v18.16B, v14.16B, v15.16B, #8
    ldp w24, w7, [x3, #96]
    sub w8, w21, w13
    smull x6, w20, w21
    smlsl v29.2D, v28.2S, v25.2S
    smull2 v26.2D, v26.4S, v10.4S
    smlal2 v20.2D, v14.4S, v16.4S
    sub w10, w24, w12
    stp q29, q22, [x0, #-160]
    ext v29.16B, v16.16B, v17.16B, #8
    smlal2 v26.2D, v13.4S, v27.4S
    smull2 v25.2D, v18.4S, v29.4S
    smull2 v27.2D, v13.4S, v10.4S
    ext v28.16B, v15.16B, v2.16B, #8
    smull x27, w12, w13
    ldp w26, w9, [x3, #104]
    smull x22, w24, w21
    stp x28, x5, [x0, #320]
    smull2 v22.2D, v15.4S, v11.4S
    ext v21.16B, v17.16B, v11.16B, #8
    smull2 v23.2D, v14.4S, v29.4S
    smlal v26.2D, v14.2S, v16.2S
    smaddl x4, w24, w26, x25
    smaddl x2, w24, w9, x23
    smull x24, w7, w21
    smlal2 v22.2D, v28.4S, v21.4S
    smlal2 v25.2D, v15.4S, v21.4S
    smlal v27.2D, v14.2S, v29.2S
    smaddl x27, w14, w19, x27
    sub w25, w26, w11
    smlal v20.2D, v15.2S, v16.2S
    add v31.2D, v31.2D, v26.2D
    smaddl x5, w7, w9, x22
    smaddl x24, w20, w9, x24
    smaddl x21, w20, w26, x5
    smaddl x24, w12, w11, x24
    add x15, x15, x4
    smull2 v24.2D, v28.4S, v11.4S
    smlal2 v23.2D, v18.4S, v16.4S
    smlal2 v25.2D, v28.4S, v17.4S
    smlal2 v22.2D, v2.4S, v17.4S
    smaddl x23, w7, w26, x2
    smlal v27.2D, v18.2S, v16.2S
    add v19.2D, v19.2D, v20.2D
    sub v28.4S, v14.4S, v28.4S
    smaddl x27, w16, w11, x27
    add v20.2D, v20.2D, v22.2D
    smlal2 v24.2D, v2.4S, v21.4S
    sub v21.4S, v16.4S, v21.4S
    sub w9, w9, w19
    add x4, x4, x24
    add x17, x17, x21
    smlal2 v23.2D, v15.4S, v17.4S
    smsubl x22, w10, w25, x4
    sub v29.4S, v29.4S, v11.4S
    smull x28, w14, w13
    sub v18.4S, v18.4S, v2.4S
    sub v3.4S, v3.4S, v8.4S
    sub w4, w20, w16
    add v26.2D, v26.2D, v23.2D
    add v30.2D, v30.2D, v27.2D
    add v27.2D, v27.2D, v25.2D
    add x21, x21, x27
    sub w2, w7, w14
    smaddl x28, w16, w19, x28
    add v23.2D, v23.2D, v24.2D
    smaddl x26, w12, w19, x6
    smaddl x26, w14, w11, x26
    smlsl2 v20.2D, v28.4S, v21.4S
    smlsl2 v23.2D, v18.4S, v21.4S
    sub v8.4S, v8.4S, v16.4S
    smull2 v16.2D, v2.4S, v11.4S
    smlsl v27.2D, v28.2S, v29.2S
    smsubl x21, w2, w9, x21
    sub v17.4S, v9.4S, v17.4S
    stp x27, x28, [x0, #496]
    add x24, x24, x28
    smull x6, w16, w13
    smsubl x21, w4, w25, x21
    smlsl v26.2D, v28.2S, v21.2S
    ext v21.16B, v29.16B, v21.16B, #8
    add x20, x22, x28
    sub v14.4S, v6.4S, v14.4S
    sub v15.4S, v12.4S, v15.4S
    smlsl2 v20.2D, v18.4S, v21.4S
    sub v2.4S, v13.4S, v2.4S
    smsubl x21, w10, w8, x21
    add x28, x23, x26
    smsubl x14, w10, w9, x28
    add v25.2D, v25.2D, v16.2D
    sub v5.4S, v5.4S, v13.4S
    addp v13.4S, v14.4S, v8.4S
    smlsl2 v27.2D, v28.4S, v21.4S
    add x26, x26, x6
    smsubl x10, w2, w25, x14
    sub v11.4S, v10.4S, v11.4S
    smlsl v20.2D, v28.2S, v21.2S
    smsubl x24, w4, w9, x24
    add x1, x1, x23
    addp v21.4S, v15.4S, v17.4S
    smsubl x26, w4, w8, x26
    ldp x4, x23, [x0, #320]
    smlsl2 v23.2D, v28.4S, v29.4S
    str x6, [x0, #512]
    smlsl2 v25.2D, v18.4S, v29.4S
    sub v7.4S, v7.4S, v10.4S
    str q16, [x0, #224]
    stp q13, q21, [x0, #-32]
    add x14, x10, x6
    ldp w19, w6, [x0, #-32]
    sub v4.4S, v4.4S, v9.4S
    ldp q9, q10, [x0, #-160]
    sub v0.4S, v0.4S, v6.4S
    sub v1.4S, v1.4S, v12.4S
    addp v13.4S, v2.4S, v11.4S
    add x4, x4, x14
    stp x10, x21, [x0, #368]
    add v16.2D, v27.2D, v16.2D
    str q13, [x0, #0]
    ldp w12, w13, [x0, #8]
    ldp q18, q13, [x0, #-224]
    stp q22, q24, [x0, #192]
    add v22.2D, v19.2D, v22.2D
    add v9.2D, v9.2D, v16.2D
    add v24.2D, v26.2D, v24.2D
    smsubl x24, w2, w8, x24
    stp q23, q25, [x0, #160]
    ldp q12, q6, [x0, #-192]
    add v23.2D, v31.2D, v23.2D
    smsubl x28, w19, w12, x4
    smlsl v9.2D, v14.2S, v11.2S
    str x21, [x0, #472]
    add v18.2D, v18.2D, v23.2D
    add x21, x21, x23
    add v25.2D, v30.2D, v25.2D
    ext v29.16B, v14.16B, v14.16B, #8
    add x5, x17, x27
    add x16, x1, x26
    stp x24, x26, [x0, #480]
    ldp x23, x4, [x0, #304]
    add v10.2D, v20.2D, v10.2D
    add v12.2D, v12.2D, v22.2D
    smlsl2 v23.2D, v14.4S, v11.4S
    ldp x8, x26, [x0, #288]
    stp x15, x1, [x0, #336]
    smlsl2 v9.2D, v14.4S, v17.4S
    ldp w27, w7, [x0, #0]
    add x15, x15, x24
    add x25, x4, x20
    smlsl2 v22.2D, v15.4S, v11.4S
    ldp w1, w2, [x0, #-16]
    smlsl2 v10.2D, v29.4S, v11.4S
    add v13.2D, v13.2D, v25.2D
    add v6.2D, v6.2D, v24.2D
    smlsl v23.2D, v15.2S, v11.2S
    smlsl v9.2D, v15.2S, v17.2S
    ext v21.16B, v15.16B, v15.16B, #8
    ext v28.16B, v2.16B, v2.16B, #8
    add x26, x26, x16
    smsubl x16, w1, w13, x16
    add x24, x8, x15
    smsubl x20, w27, w13, x20
    smlsl v22.2D, v2.2S, v11.2S
    smsubl x8, w7, w13, x14
    smlsl v10.2D, v29.2S, v11.2S
    smlsl2 v24.2D, v28.4S, v11.4S
    smlsl2 v23.2D, v15.4S, v17.4S
    smlsl2 v25.2D, v21.4S, v11.4S
    smlsl2 v10.2D, v21.4S, v17.4S
    smsubl x20, w7, w12, x20
    smsubl x21, w19, w13, x21
    smlsl2 v22.2D, v2.4S, v17.4S
    smsubl x15, w6, w13, x15
    smsubl x13, w2, w13, x5
    smlsl2 v9.2D, v15.4S, v8.4S
    smlsl v24.2D, v28.2S, v11.2S
    smlsl2 v16.2D, v2.4S, v11.4S
    smlsl v23.2D, v2.2S, v17.2S
    smlsl v25.2D, v21.2S, v11.2S
    smlsl v12.2D, v14.2S, v17.2S
    smlsl v10.2D, v21.2S, v17.2S
    ldp w10, w11, [x0, #-8]
    stp x20, x8, [x0, #456]
    ldp w9, w14, [x0, #-24]
    smsubl x15, w1, w12, x15
    smsubl x16, w2, w12, x16
    add v11.4S, v7.4S, v11.4S
    smsubl x21, w6, w12, x21
    smlsl2 v6.2D, v29.4S, v17.4S
    smlsl v9.2D, v2.2S, v8.2S
    smsubl x8, w27, w12, x13
    add x5, x23, x5
    smlsl2 v12.2D, v14.4S, v8.4S
    smlsl2 v10.2D, v28.4S, v8.4S
    smsubl x24, w19, w9, x24
    smlsl2 v23.2D, v2.4S, v8.4S
    add v2.4S, v5.4S, v2.4S
    smsubl x21, w1, w11, x21
    smlsl2 v25.2D, v28.4S, v17.4S
    smlsl v6.2D, v29.2S, v17.2S
    smsubl x26, w19, w14, x26
    smlsl2 v9.2D, v2.4S, v11.4S
    smlsl v25.2D, v28.2S, v17.2S
    smlsl v10.2D, v28.2S, v8.2S
    smlsl v18.2D, v14.2S, v8.2S
    add v17.4S, v4.4S, v17.4S
    smsubl x12, w19, w11, x25
    smsubl x19, w19, w10, x5
    smsubl x21, w2, w10, x21
    str q9, [x0, #32]
    smsubl x15, w2, w11, x15
    add v9.4S, v3.4S, v8.4S
    smlsl v12.2D, v15.2S, v8.2S
    add v14.4S, v0.4S, v14.4S
    smsubl x15, w27, w10, x15
    add v15.4S, v1.4S, v15.4S
    stp q10, q23, [x0, #48]
    addp v10.4S, v14.4S, v9.4S
    smsubl x28, w6, w11, x28
    smsubl x16, w27, w11, x16
    smsubl x16, w7, w10, x16
    smsubl x28, w1, w10, x28
    smsubl x21, w27, w14, x21
    addp v23.4S, v15.4S, v17.4S
    smsubl x12, w6, w10, x12
    smsubl x21, w7, w9, x21
    smsubl x26, w6, w9, x26
    smsubl x15, w7, w14, x15
    stp q10, q23, [x0, #-80]
    addp v10.4S, v2.4S, v11.4S
    smsubl x20, w6, w14, x19
    smsubl x10, w1, w9, x20
    smsubl x19, w2, w14, x28
    smsubl x27, w27, w9, x19
    smsubl x1, w1, w14, x12
    str q10, [x0, #-48]
    ldp w5, w13, [x0, #-40]
    smsubl x1, w2, w9, x1
    ldp w28, w9, [x0, #-64]
    stp q24, q16, [x0, #112]
    stp x21, x15, [x0, #424]
    ldp w15, w20, [x0, #-48]
    smsubl x6, w7, w11, x8
    smsubl x26, w28, w13, x26
    stp x16, x6, [x0, #440]
    smsubl x27, w20, w13, x27
    smsubl x10, w9, w13, x10
    ldp x16, x14, [x0, #368]
    ldp w6, w8, [x0, #-80]
    smsubl x24, w8, w13, x24
    str x27, [x0, #416]
    smsubl x27, w15, w5, x10
    smsubl x10, w6, w5, x16
    smsubl x16, w6, w13, x14
    ext v24.16B, v14.16B, v14.16B, #8
    ldp w11, w12, [x0, #-56]
    str q20, [x0, #144]
    smsubl x14, w15, w13, x1
    smsubl x16, w8, w5, x16
    smsubl x24, w28, w5, x24
    smsubl x26, w9, w5, x26
    smsubl x26, w15, w12, x26
    smsubl x10, w8, w12, x10
    smsubl x27, w20, w12, x27
    smsubl x24, w9, w12, x24
    smlsl2 v18.2D, v14.4S, v11.4S
    smlsl2 v20.2D, v24.4S, v11.4S
    ldp w7, w25, [x0, #-72]
    smlsl v27.2D, v14.2S, v11.2S
    smsubl x24, w15, w11, x24
    smsubl x22, w6, w12, x22
    smsubl x12, w28, w12, x16
    ext v16.16B, v15.16B, v15.16B, #8
    smsubl x26, w20, w11, x26
    smsubl x21, w8, w11, x22
    smsubl x17, w6, w11, x17
    smsubl x24, w20, w25, x24
    stp q25, q22, [x0, #80]
    ldp q25, q23, [x0, #-256]
    smlsl2 v26.2D, v24.4S, v17.4S
    smlsl2 v27.2D, v14.4S, v17.4S
    smlsl v20.2D, v24.2S, v11.2S
    smsubl x16, w20, w5, x14
    smsubl x5, w28, w11, x10
    smlsl v18.2D, v15.2S, v11.2S
    smsubl x5, w9, w25, x5
    smlsl2 v20.2D, v16.4S, v17.4S
    smlsl v27.2D, v15.2S, v17.2S
    ext v22.16B, v2.16B, v2.16B, #8
    stp x24, x26, [x0, #384]
    ldp x2, x19, [x0, #336]
    ldp x13, x1, [x0, #272]
    smsubl x10, w9, w11, x12
    ldp x11, x22, [x0, #320]
    smsubl x5, w15, w7, x5
    smlsl v19.2D, v14.2S, v17.2S
    smsubl x26, w15, w25, x10
    smlsl v26.2D, v24.2S, v17.2S
    smlsl v20.2D, v16.2S, v17.2S
    smlsl2 v19.2D, v14.4S, v9.4S
    stp x27, x16, [x0, #400]
    smsubl x15, w8, w25, x17
    add x1, x1, x22
    smsubl x10, w20, w7, x26
    add x13, x13, x11
    ldp x11, x20, [x0, #288]
    smlsl2 v18.2D, v15.4S, v17.4S
    smlsl v31.2D, v14.2S, v9.2S
    smlsl2 v27.2D, v15.4S, v9.4S
    smlsl2 v26.2D, v16.4S, v9.4S
    smlsl v18.2D, v2.2S, v17.2S
    smlsl2 v20.2D, v22.4S, v9.4S
    ldp x27, x16, [x0, #256]
    smsubl x17, w6, w25, x19
    smsubl x24, w28, w25, x21
    smlsl2 v30.2D, v24.4S, v9.4S
    smlsl v26.2D, v16.2S, v9.2S
    smlsl v19.2D, v15.2S, v9.2S
    smsubl x9, w9, w7, x24
    smlsl v27.2D, v2.2S, v9.2S
    smlsl2 v13.2D, v29.4S, v8.4S
    smlsl2 v6.2D, v21.4S, v8.4S
    smlsl v30.2D, v24.2S, v9.2S
    smlsl v20.2D, v22.2S, v9.2S
    smlsl v6.2D, v21.2S, v8.2S
    add x25, x27, x23
    ldp x19, x22, [x0, #240]
    smsubl x8, w8, w7, x17
    add x27, x16, x4
    smlsl v13.2D, v29.2S, v8.2S
    ldp q8, q21, [x0, #-160]
    ldp q10, q29, [x0, #-192]
    smsubl x2, w6, w7, x2
    smlsl2 v18.2D, v2.4S, v9.4S
    smlsl2 v6.2D, v22.4S, v11.4S
    add v8.2D, v25.2D, v8.2D
    smlsl2 v13.2D, v16.4S, v11.4S
    add x24, x19, x11
    add x6, x22, x20
    addp v9.4S, v0.4S, v3.4S
    add x2, x2, x24
    smlsl2 v12.2D, v15.4S, v11.4S
    add v21.2D, v23.2D, v21.2D
    add v27.2D, v27.2D, v8.2D
    umov w17, v9.s[2]
    umov w11, v9.s[0]
    smlsl v6.2D, v22.2S, v11.2S
    smlsl v12.2D, v2.2S, v11.2S
    smlsl v13.2D, v16.2S, v11.2S
    umov w21, v9.s[3]
    umov w19, v9.s[1]
    add v20.2D, v20.2D, v21.2D
    smsubl x4, w11, w17, x24
    smlsl v8.2D, v0.2S, v7.2S
    smlsl2 v27.2D, v5.4S, v7.4S
    smlsl2 v12.2D, v2.4S, v17.4S
    ldp q2, q28, [x0, #-288]
    smlsl2 v13.2D, v22.4S, v17.4S
    stp q27, q20, [x0, #-64]
    smsubl x24, w11, w21, x6
    stp q12, q6, [x0, #0]
    smlsl v13.2D, v22.2S, v17.2S
    addp v11.4S, v1.4S, v4.4S
    smlsl2 v8.2D, v0.4S, v4.4S
    add v10.2D, v2.2D, v10.2D
    ldp q6, q12, [x0, #-224]
    ext v17.16B, v0.16B, v0.16B, #8
    smsubl x24, w19, w17, x24
    smsubl x7, w28, w7, x15
    add v19.2D, v19.2D, v10.2D
    smlsl v8.2D, v1.2S, v4.2S
    smlsl2 v21.2D, v17.4S, v7.4S
    add v29.2D, v28.2D, v29.2D
    smlsl2 v19.2D, v1.4S, v7.4S
    stp q18, q13, [x0, #-32]
    add x8, x8, x6
    stp x4, x24, [x0, #288]
    ldp q13, q18, [x0, #-320]
    umov w12, v11.s[2]
    smlsl v10.2D, v0.2S, v4.2S
    add v26.2D, v26.2D, v29.2D
    smlsl2 v8.2D, v1.4S, v3.4S
    add v6.2D, v13.2D, v6.2D
    add v12.2D, v18.2D, v12.2D
    smlsl v21.2D, v17.2S, v7.2S
    add x24, x9, x27
    smsubl x6, w11, w12, x25
    smlsl2 v29.2D, v17.4S, v4.4S
    ext v18.16B, v5.16B, v5.16B, #8
    add x4, x7, x25
    ext v13.16B, v1.16B, v1.16B, #8
    add v31.2D, v31.2D, v6.2D
    add v30.2D, v30.2D, v12.2D
    smlsl v8.2D, v5.2S, v3.2S
    smlsl v29.2D, v17.2S, v4.2S
    smlsl2 v10.2D, v0.4S, v3.4S
    addp v14.4S, v5.4S, v7.4S
    umov w14, v11.s[3]
    smsubl x9, w19, w21, x6
    add x10, x10, x1
    smlsl v19.2D, v5.2S, v7.2S
    smlsl2 v31.2D, v0.4S, v7.4S
    smlsl2 v12.2D, v17.4S, v3.4S
    smlsl v6.2D, v0.2S, v3.2S
    smlsl2 v30.2D, v13.4S, v7.4S
    smlsl2 v21.2D, v13.4S, v4.4S
    smlsl2 v29.2D, v13.4S, v3.4S
    smlsl2 v19.2D, v5.4S, v4.4S
    smlsl v10.2D, v1.2S, v3.2S
    umov w20, v14.s[2]
    smsubl x27, w11, w14, x27
    smlsl v31.2D, v1.2S, v7.2S
    smlsl v12.2D, v17.2S, v3.2S
    smlsl v21.2D, v13.2S, v4.2S
    umov w7, v11.s[0]
    smlsl2 v26.2D, v18.4S, v7.4S
    smlsl v30.2D, v13.2S, v7.2S
    smlsl v29.2D, v13.2S, v3.2S
    smlsl v26.2D, v18.2S, v7.2S
    smlsl2 v30.2D, v18.4S, v4.4S
    smsubl x28, w7, w17, x9
    stp q6, q12, [x0, #-224]
    add x5, x5, x13
    smlsl2 v31.2D, v1.4S, v4.4S
    umov w6, v14.s[3]
    stp q10, q29, [x0, #-192]
    smsubl x27, w19, w12, x27
    smlsl2 v21.2D, v18.4S, v3.4S
    stp q19, q26, [x0, #-96]
    smlsl v31.2D, v5.2S, v4.2S
    smsubl x27, w7, w21, x27
    str x10, [x0, #376]
    smsubl x1, w11, w6, x1
    umov w25, v11.s[1]
    smlsl v21.2D, v18.2S, v3.2S
    smlsl v30.2D, v18.2S, v4.2S
    smsubl x23, w19, w20, x1
    smlsl2 v31.2D, v5.4S, v3.4S
    smsubl x15, w7, w6, x8
    smsubl x8, w19, w6, x2
    stp q8, q21, [x0, #-160]
    smsubl x1, w7, w20, x8
    smsubl x27, w25, w17, x27
    smsubl x9, w11, w20, x13
    smsubl x13, w7, w14, x23
    umov w10, v14.s[0]
    stp q31, q30, [x0, #-128]
    umov w26, v14.s[1]
    smsubl x9, w19, w14, x9
    smsubl x16, w7, w12, x9
    smsubl x15, w25, w20, x15
    smsubl x7, w25, w12, x13
    smsubl x11, w25, w21, x16
    stp x28, x27, [x0, #304]
    smsubl x15, w10, w14, x15
    smsubl x9, w25, w14, x1
    smsubl x19, w10, w21, x7
    smsubl x23, w26, w17, x19
    smsubl x19, w26, w6, x5
    smsubl x1, w10, w12, x9
    smsubl x28, w10, w17, x11
    smsubl x15, w26, w12, x15
    smsubl x21, w26, w21, x1
    smsubl x16, w25, w6, x4
    smsubl x2, w10, w6, x24
    smsubl x17, w26, w20, x2
    smsubl x16, w10, w20, x16
    stp x28, x23, [x0, #320]
    stp x21, x15, [x0, #336]
    smsubl x16, w26, w14, x16
    str x19, [x0, #368]
    stp x16, x17, [x0, #352]
    sub x3, x3, #288
    add x1, x3, #1152
    add x2, x3, #1728
    add x0, x0, #848
    // Complete the mixed scalar and vector product for this row.
    ldp q3, q4, [x2, #0]
    ldr q11, [x2, #128]
    ldp q0, q1, [x1, #0]
    ldp q7, q8, [x2, #32]
    ldp w4, w5, [x3, #16]
    ldp w10, w11, [x3, #24]
    ldp q12, q13, [x1, #64]
    ldp q14, q15, [x1, #96]
    ext v18.16B, v0.16B, v0.16B, #8
    ext v21.16B, v1.16B, v1.16B, #8
    ldp q9, q10, [x2, #64]
    smull2 v19.2D, v18.4S, v3.4S
    ldp w12, w13, [x3, #40]
    ldp w8, w9, [x3, #8]
    ldp w6, w7, [x3, #32]
    smull v20.2D, v1.2S, v4.2S
    smull x24, w4, w10
    ldr q2, [x1, #128]
    ldp q16, q17, [x2, #96]
    smlal v19.2D, v18.2S, v3.2S
    smull v18.2D, v18.2S, v4.2S
    ldp q5, q6, [x1, #32]
    ldp w1, w2, [x3, #0]
    smlal2 v18.2D, v21.4S, v3.4S
    smull x16, w1, w10
    smull x21, w2, w10
    ext v23.16B, v1.16B, v5.16B, #8
    smull v22.2D, v0.2S, v3.2S
    smlal v20.2D, v21.2S, v7.2S
    smull x26, w5, w13
    ext v28.16B, v4.16B, v4.16B, #8
    smull x15, w1, w9
    ext v27.16B, v4.16B, v7.16B, #8
    smlal2 v18.2D, v1.4S, v4.4S
    smull x27, w6, w13
    sub v28.4S, v28.4S, v7.4S
    smaddl x24, w5, w12, x24
    smull x28, w7, w13
    sub v29.4S, v3.4S, v27.4S
    sub w10, w10, w13
    sub v26.4S, v0.4S, v23.4S
    smaddl x26, w6, w12, x26
    sub v21.4S, v21.4S, v5.4S
    smlal2 v20.2D, v23.4S, v4.4S
    smaddl x26, w7, w11, x26
    smaddl x16, w2, w9, x16
    smaddl x21, w4, w9, x21
    sub w9, w9, w12
    add v30.2D, v19.2D, v20.2D
    smull2 v24.2D, v1.4S, v7.4S
    smlsl2 v20.2D, v21.4S, v28.4S
    add v31.2D, v22.2D, v18.2D
    smaddl x24, w6, w11, x24
    smaddl x15, w2, w8, x15
    smaddl x16, w4, w8, x16
    smull x14, w1, w8
    sub w1, w1, w5
    smlsl2 v18.2D, v26.4S, v28.4S
    smaddl x21, w5, w11, x21
    smlsl v31.2D, v26.2S, v29.2S
    smaddl x27, w7, w12, x27
    add x17, x14, x21
    sub w2, w2, w6
    sub w4, w4, w7
    sub w8, w8, w11
    smlal v24.2D, v5.2S, v7.2S
    smlsl2 v18.2D, v21.4S, v29.4S
    ldp w12, w13, [x3, #88]
    add x20, x16, x26
    smull v25.2D, v0.2S, v4.2S
    smsubl x20, w1, w10, x20
    ext v21.16B, v21.16B, v26.16B, #8
    add x19, x15, x24
    stp q22, q19, [x0, #-320]
    smlal2 v24.2D, v5.4S, v4.4S
    smlal2 v25.2D, v0.4S, v3.4S
    smsubl x20, w4, w8, x20
    smull2 v28.2D, v21.4S, v28.4S
    ldp w6, w5, [x3, #80]
    smsubl x17, w1, w8, x17
    ext v29.16B, v29.16B, v29.16B, #8
    smsubl x19, w1, w9, x19
    smsubl x24, w4, w10, x24
    smsubl x21, w2, w10, x21
    smlsl v30.2D, v26.2S, v29.2S
    smlal v25.2D, v1.2S, v3.2S
    sub v28.2D, v24.2D, v28.2D
    smsubl x19, w2, w8, x19
    smsubl x20, w2, w9, x20
    stp x14, x15, [x0, #240]
    ldp w10, w11, [x3, #72]
    ldp w1, w2, [x3, #48]
    smsubl x21, w4, w9, x21
    smlsl2 v30.2D, v26.4S, v29.4S
    add v28.2D, v25.2D, v28.2D
    ext v29.16B, v29.16B, v29.16B, #8
    stp q25, q31, [x0, #-288]
    ext v31.16B, v6.16B, v6.16B, #8
    smlsl v28.2D, v21.2S, v29.2S
    ldp w8, w9, [x3, #56]
    ldp w4, w7, [x3, #64]
    stp x16, x17, [x0, #256]
    smull x22, w6, w13
    stp x19, x20, [x0, #272]
    smull x16, w1, w10
    smull2 v23.2D, v23.4S, v7.4S
    smull x15, w2, w10
    smlsl2 v28.2D, v26.4S, v29.4S
    smaddl x25, w5, w12, x22
    smaddl x19, w2, w9, x16
    smaddl x28, w1, w9, x28
    smlal2 v23.2D, v5.4S, v27.4S
    smull2 v29.2D, v5.4S, v7.4S
    stp q30, q28, [x0, #-256]
    ext v28.16B, v6.16B, v12.16B, #8
    smaddl x27, w1, w8, x27
    smull x22, w4, w10
    smull v22.2D, v6.2S, v9.2S
    smull x14, w7, w13
    smlal2 v29.2D, v31.4S, v8.4S
    smlal v29.2D, v31.2S, v8.2S
    smull v31.2D, v31.2S, v9.2S
    smlal2 v22.2D, v6.4S, v8.4S
    smaddl x28, w2, w8, x28
    smaddl x15, w4, w9, x15
    sub w1, w1, w7
    smaddl x17, w6, w12, x14
    sub w9, w9, w12
    smlal v23.2D, v6.2S, v8.2S
    smaddl x17, w5, w11, x17
    smaddl x20, w4, w8, x19
    ext v27.16B, v9.16B, v10.16B, #8
    add v18.2D, v18.2D, v23.2D
    smlal2 v31.2D, v28.4S, v8.4S
    smlal v22.2D, v12.2S, v8.2S
    sub v25.4S, v8.4S, v27.4S
    add x21, x21, x27
    smaddl x15, w7, w11, x15
    smull x23, w5, w13
    add x16, x20, x17
    smull v30.2D, v12.2S, v9.2S
    smull2 v19.2D, v12.4S, v10.4S
    sub w2, w2, w6
    sub w10, w10, w13
    ext v26.16B, v12.16B, v13.16B, #8
    smlal2 v31.2D, v12.4S, v9.4S
    smsubl x13, w2, w9, x16
    add v24.2D, v24.2D, v22.2D
    smaddl x7, w7, w12, x22
    sub w4, w4, w5
    smlal v19.2D, v13.2S, v10.2S
    add x24, x24, x28
    sub w8, w8, w11
    add x26, x26, x20
    smaddl x6, w6, w11, x7
    sub v21.4S, v6.4S, v26.4S
    smsubl x5, w4, w8, x13
    smlal v30.2D, v26.2S, v10.2S
    add v23.2D, v23.2D, v31.2D
    stp x21, x24, [x0, #288]
    add v20.2D, v20.2D, v29.2D
    ldp w21, w11, [x3, #120]
    smlal2 v19.2D, v13.4S, v9.4S
    ldp w19, w13, [x3, #136]
    ldp w20, w12, [x3, #112]
    ldp w14, w16, [x3, #128]
    sub v28.4S, v28.4S, v13.4S
    smsubl x5, w1, w10, x5
    smlsl v23.2D, v21.2S, v25.2S
    add v22.2D, v22.2D, v19.2D
    smlal2 v30.2D, v26.4S, v9.4S
    stp q18, q20, [x0, #-224]
    ext v18.16B, v9.16B, v9.16B, #8
    add x27, x27, x15
    add x28, x28, x6
    smlsl2 v22.2D, v21.4S, v25.4S
    smsubl x27, w1, w8, x27
    stp q24, q23, [x0, #-192]
    ext v23.16B, v28.16B, v21.16B, #8
    add v29.2D, v29.2D, v30.2D
    sub v18.4S, v18.4S, v10.4S
    smlsl v22.2D, v23.2S, v25.2S
    smlsl2 v29.2D, v23.4S, v25.4S
    smlsl2 v31.2D, v28.4S, v25.4S
    smsubl x15, w4, w9, x15
    smsubl x28, w1, w9, x28
    smsubl x1, w4, w10, x6
    smsubl x15, w2, w10, x15
    smull v20.2D, v14.2S, v17.2S
    stp x26, x27, [x0, #304]
    smlsl2 v30.2D, v28.4S, v18.4S
    smsubl x28, w2, w8, x28
    smlsl2 v22.2D, v23.4S, v18.4S
    smlsl2 v31.2D, v21.4S, v18.4S
    ext v18.16B, v14.16B, v15.16B, #8
    ldp w24, w7, [x3, #96]
    sub w8, w21, w13
    smull x6, w20, w21
    smlsl v29.2D, v28.2S, v25.2S
    smull2 v26.2D, v26.4S, v10.4S
    smlal2 v20.2D, v14.4S, v16.4S
    sub w10, w24, w12
    stp q29, q22, [x0, #-160]
    ext v29.16B, v16.16B, v17.16B, #8
    smlal2 v26.2D, v13.4S, v27.4S
    smull2 v25.2D, v18.4S, v29.4S
    smull2 v27.2D, v13.4S, v10.4S
    ext v28.16B, v15.16B, v2.16B, #8
    smull x27, w12, w13
    ldp w26, w9, [x3, #104]
    smull x22, w24, w21
    stp x28, x5, [x0, #320]
    smull2 v22.2D, v15.4S, v11.4S
    ext v21.16B, v17.16B, v11.16B, #8
    smull2 v23.2D, v14.4S, v29.4S
    smlal v26.2D, v14.2S, v16.2S
    smaddl x4, w24, w26, x25
    smaddl x2, w24, w9, x23
    smull x24, w7, w21
    smlal2 v22.2D, v28.4S, v21.4S
    smlal2 v25.2D, v15.4S, v21.4S
    smlal v27.2D, v14.2S, v29.2S
    smaddl x27, w14, w19, x27
    sub w25, w26, w11
    smlal v20.2D, v15.2S, v16.2S
    add v31.2D, v31.2D, v26.2D
    smaddl x5, w7, w9, x22
    smaddl x24, w20, w9, x24
    smaddl x21, w20, w26, x5
    smaddl x24, w12, w11, x24
    add x15, x15, x4
    smull2 v24.2D, v28.4S, v11.4S
    smlal2 v23.2D, v18.4S, v16.4S
    smlal2 v25.2D, v28.4S, v17.4S
    smlal2 v22.2D, v2.4S, v17.4S
    smaddl x23, w7, w26, x2
    smlal v27.2D, v18.2S, v16.2S
    add v19.2D, v19.2D, v20.2D
    sub v28.4S, v14.4S, v28.4S
    smaddl x27, w16, w11, x27
    add v20.2D, v20.2D, v22.2D
    smlal2 v24.2D, v2.4S, v21.4S
    sub v21.4S, v16.4S, v21.4S
    sub w9, w9, w19
    add x4, x4, x24
    add x17, x17, x21
    smlal2 v23.2D, v15.4S, v17.4S
    smsubl x22, w10, w25, x4
    sub v29.4S, v29.4S, v11.4S
    smull x28, w14, w13
    sub v18.4S, v18.4S, v2.4S
    sub v3.4S, v3.4S, v8.4S
    sub w4, w20, w16
    add v26.2D, v26.2D, v23.2D
    add v30.2D, v30.2D, v27.2D
    add v27.2D, v27.2D, v25.2D
    add x21, x21, x27
    sub w2, w7, w14
    smaddl x28, w16, w19, x28
    add v23.2D, v23.2D, v24.2D
    smaddl x26, w12, w19, x6
    smaddl x26, w14, w11, x26
    smlsl2 v20.2D, v28.4S, v21.4S
    smlsl2 v23.2D, v18.4S, v21.4S
    sub v8.4S, v8.4S, v16.4S
    smull2 v16.2D, v2.4S, v11.4S
    smlsl v27.2D, v28.2S, v29.2S
    smsubl x21, w2, w9, x21
    sub v17.4S, v9.4S, v17.4S
    stp x27, x28, [x0, #496]
    add x24, x24, x28
    smull x6, w16, w13
    smsubl x21, w4, w25, x21
    smlsl v26.2D, v28.2S, v21.2S
    ext v21.16B, v29.16B, v21.16B, #8
    add x20, x22, x28
    sub v14.4S, v6.4S, v14.4S
    sub v15.4S, v12.4S, v15.4S
    smlsl2 v20.2D, v18.4S, v21.4S
    sub v2.4S, v13.4S, v2.4S
    smsubl x21, w10, w8, x21
    add x28, x23, x26
    smsubl x14, w10, w9, x28
    add v25.2D, v25.2D, v16.2D
    sub v5.4S, v5.4S, v13.4S
    addp v13.4S, v14.4S, v8.4S
    smlsl2 v27.2D, v28.4S, v21.4S
    add x26, x26, x6
    smsubl x10, w2, w25, x14
    sub v11.4S, v10.4S, v11.4S
    smlsl v20.2D, v28.2S, v21.2S
    smsubl x24, w4, w9, x24
    add x1, x1, x23
    addp v21.4S, v15.4S, v17.4S
    smsubl x26, w4, w8, x26
    ldp x4, x23, [x0, #320]
    smlsl2 v23.2D, v28.4S, v29.4S
    str x6, [x0, #512]
    smlsl2 v25.2D, v18.4S, v29.4S
    sub v7.4S, v7.4S, v10.4S
    str q16, [x0, #224]
    stp q13, q21, [x0, #-32]
    add x14, x10, x6
    ldp w19, w6, [x0, #-32]
    sub v4.4S, v4.4S, v9.4S
    ldp q9, q10, [x0, #-160]
    sub v0.4S, v0.4S, v6.4S
    sub v1.4S, v1.4S, v12.4S
    addp v13.4S, v2.4S, v11.4S
    add x4, x4, x14
    stp x10, x21, [x0, #368]
    add v16.2D, v27.2D, v16.2D
    str q13, [x0, #0]
    ldp w12, w13, [x0, #8]
    ldp q18, q13, [x0, #-224]
    stp q22, q24, [x0, #192]
    add v22.2D, v19.2D, v22.2D
    add v9.2D, v9.2D, v16.2D
    add v24.2D, v26.2D, v24.2D
    smsubl x24, w2, w8, x24
    stp q23, q25, [x0, #160]
    ldp q12, q6, [x0, #-192]
    add v23.2D, v31.2D, v23.2D
    smsubl x28, w19, w12, x4
    smlsl v9.2D, v14.2S, v11.2S
    str x21, [x0, #472]
    add v18.2D, v18.2D, v23.2D
    add x21, x21, x23
    add v25.2D, v30.2D, v25.2D
    ext v29.16B, v14.16B, v14.16B, #8
    add x5, x17, x27
    add x16, x1, x26
    stp x24, x26, [x0, #480]
    ldp x23, x4, [x0, #304]
    add v10.2D, v20.2D, v10.2D
    add v12.2D, v12.2D, v22.2D
    smlsl2 v23.2D, v14.4S, v11.4S
    ldp x8, x26, [x0, #288]
    stp x15, x1, [x0, #336]
    smlsl2 v9.2D, v14.4S, v17.4S
    ldp w27, w7, [x0, #0]
    add x15, x15, x24
    add x25, x4, x20
    smlsl2 v22.2D, v15.4S, v11.4S
    ldp w1, w2, [x0, #-16]
    smlsl2 v10.2D, v29.4S, v11.4S
    add v13.2D, v13.2D, v25.2D
    add v6.2D, v6.2D, v24.2D
    smlsl v23.2D, v15.2S, v11.2S
    smlsl v9.2D, v15.2S, v17.2S
    ext v21.16B, v15.16B, v15.16B, #8
    ext v28.16B, v2.16B, v2.16B, #8
    add x26, x26, x16
    smsubl x16, w1, w13, x16
    add x24, x8, x15
    smsubl x20, w27, w13, x20
    smlsl v22.2D, v2.2S, v11.2S
    smsubl x8, w7, w13, x14
    smlsl v10.2D, v29.2S, v11.2S
    smlsl2 v24.2D, v28.4S, v11.4S
    smlsl2 v23.2D, v15.4S, v17.4S
    smlsl2 v25.2D, v21.4S, v11.4S
    smlsl2 v10.2D, v21.4S, v17.4S
    smsubl x20, w7, w12, x20
    smsubl x21, w19, w13, x21
    smlsl2 v22.2D, v2.4S, v17.4S
    smsubl x15, w6, w13, x15
    smsubl x13, w2, w13, x5
    smlsl2 v9.2D, v15.4S, v8.4S
    smlsl v24.2D, v28.2S, v11.2S
    smlsl2 v16.2D, v2.4S, v11.4S
    smlsl v23.2D, v2.2S, v17.2S
    smlsl v25.2D, v21.2S, v11.2S
    smlsl v12.2D, v14.2S, v17.2S
    smlsl v10.2D, v21.2S, v17.2S
    ldp w10, w11, [x0, #-8]
    stp x20, x8, [x0, #456]
    ldp w9, w14, [x0, #-24]
    smsubl x15, w1, w12, x15
    smsubl x16, w2, w12, x16
    add v11.4S, v7.4S, v11.4S
    smsubl x21, w6, w12, x21
    smlsl2 v6.2D, v29.4S, v17.4S
    smlsl v9.2D, v2.2S, v8.2S
    smsubl x8, w27, w12, x13
    add x5, x23, x5
    smlsl2 v12.2D, v14.4S, v8.4S
    smlsl2 v10.2D, v28.4S, v8.4S
    smsubl x24, w19, w9, x24
    smlsl2 v23.2D, v2.4S, v8.4S
    add v2.4S, v5.4S, v2.4S
    smsubl x21, w1, w11, x21
    smlsl2 v25.2D, v28.4S, v17.4S
    smlsl v6.2D, v29.2S, v17.2S
    smsubl x26, w19, w14, x26
    smlsl2 v9.2D, v2.4S, v11.4S
    smlsl v25.2D, v28.2S, v17.2S
    smlsl v10.2D, v28.2S, v8.2S
    smlsl v18.2D, v14.2S, v8.2S
    add v17.4S, v4.4S, v17.4S
    smsubl x12, w19, w11, x25
    smsubl x19, w19, w10, x5
    smsubl x21, w2, w10, x21
    str q9, [x0, #32]
    smsubl x15, w2, w11, x15
    add v9.4S, v3.4S, v8.4S
    smlsl v12.2D, v15.2S, v8.2S
    add v14.4S, v0.4S, v14.4S
    smsubl x15, w27, w10, x15
    add v15.4S, v1.4S, v15.4S
    stp q10, q23, [x0, #48]
    addp v10.4S, v14.4S, v9.4S
    smsubl x28, w6, w11, x28
    smsubl x16, w27, w11, x16
    smsubl x16, w7, w10, x16
    smsubl x28, w1, w10, x28
    smsubl x21, w27, w14, x21
    addp v23.4S, v15.4S, v17.4S
    smsubl x12, w6, w10, x12
    smsubl x21, w7, w9, x21
    smsubl x26, w6, w9, x26
    smsubl x15, w7, w14, x15
    stp q10, q23, [x0, #-80]
    addp v10.4S, v2.4S, v11.4S
    smsubl x20, w6, w14, x19
    smsubl x10, w1, w9, x20
    smsubl x19, w2, w14, x28
    smsubl x27, w27, w9, x19
    smsubl x1, w1, w14, x12
    str q10, [x0, #-48]
    ldp w5, w13, [x0, #-40]
    smsubl x1, w2, w9, x1
    ldp w28, w9, [x0, #-64]
    stp q24, q16, [x0, #112]
    stp x21, x15, [x0, #424]
    ldp w15, w20, [x0, #-48]
    smsubl x6, w7, w11, x8
    smsubl x26, w28, w13, x26
    stp x16, x6, [x0, #440]
    smsubl x27, w20, w13, x27
    smsubl x10, w9, w13, x10
    ldp x16, x14, [x0, #368]
    ldp w6, w8, [x0, #-80]
    smsubl x24, w8, w13, x24
    str x27, [x0, #416]
    smsubl x27, w15, w5, x10
    smsubl x10, w6, w5, x16
    smsubl x16, w6, w13, x14
    ext v24.16B, v14.16B, v14.16B, #8
    ldp w11, w12, [x0, #-56]
    str q20, [x0, #144]
    smsubl x14, w15, w13, x1
    smsubl x16, w8, w5, x16
    smsubl x24, w28, w5, x24
    smsubl x26, w9, w5, x26
    smsubl x26, w15, w12, x26
    smsubl x10, w8, w12, x10
    smsubl x27, w20, w12, x27
    smsubl x24, w9, w12, x24
    smlsl2 v18.2D, v14.4S, v11.4S
    smlsl2 v20.2D, v24.4S, v11.4S
    ldp w7, w25, [x0, #-72]
    smlsl v27.2D, v14.2S, v11.2S
    smsubl x24, w15, w11, x24
    smsubl x22, w6, w12, x22
    smsubl x12, w28, w12, x16
    ext v16.16B, v15.16B, v15.16B, #8
    smsubl x26, w20, w11, x26
    smsubl x21, w8, w11, x22
    smsubl x17, w6, w11, x17
    smsubl x24, w20, w25, x24
    stp q25, q22, [x0, #80]
    ldp q25, q23, [x0, #-256]
    smlsl2 v26.2D, v24.4S, v17.4S
    smlsl2 v27.2D, v14.4S, v17.4S
    smlsl v20.2D, v24.2S, v11.2S
    smsubl x16, w20, w5, x14
    smsubl x5, w28, w11, x10
    smlsl v18.2D, v15.2S, v11.2S
    smsubl x5, w9, w25, x5
    smlsl2 v20.2D, v16.4S, v17.4S
    smlsl v27.2D, v15.2S, v17.2S
    ext v22.16B, v2.16B, v2.16B, #8
    stp x24, x26, [x0, #384]
    ldp x2, x19, [x0, #336]
    ldp x13, x1, [x0, #272]
    smsubl x10, w9, w11, x12
    ldp x11, x22, [x0, #320]
    smsubl x5, w15, w7, x5
    smlsl v19.2D, v14.2S, v17.2S
    smsubl x26, w15, w25, x10
    smlsl v26.2D, v24.2S, v17.2S
    smlsl v20.2D, v16.2S, v17.2S
    smlsl2 v19.2D, v14.4S, v9.4S
    stp x27, x16, [x0, #400]
    smsubl x15, w8, w25, x17
    add x1, x1, x22
    smsubl x10, w20, w7, x26
    add x13, x13, x11
    ldp x11, x20, [x0, #288]
    smlsl2 v18.2D, v15.4S, v17.4S
    smlsl v31.2D, v14.2S, v9.2S
    smlsl2 v27.2D, v15.4S, v9.4S
    smlsl2 v26.2D, v16.4S, v9.4S
    smlsl v18.2D, v2.2S, v17.2S
    smlsl2 v20.2D, v22.4S, v9.4S
    ldp x27, x16, [x0, #256]
    smsubl x17, w6, w25, x19
    smsubl x24, w28, w25, x21
    smlsl2 v30.2D, v24.4S, v9.4S
    smlsl v26.2D, v16.2S, v9.2S
    smlsl v19.2D, v15.2S, v9.2S
    smsubl x9, w9, w7, x24
    smlsl v27.2D, v2.2S, v9.2S
    smlsl2 v13.2D, v29.4S, v8.4S
    smlsl2 v6.2D, v21.4S, v8.4S
    smlsl v30.2D, v24.2S, v9.2S
    smlsl v20.2D, v22.2S, v9.2S
    smlsl v6.2D, v21.2S, v8.2S
    add x25, x27, x23
    ldp x19, x22, [x0, #240]
    smsubl x8, w8, w7, x17
    add x27, x16, x4
    smlsl v13.2D, v29.2S, v8.2S
    ldp q8, q21, [x0, #-160]
    ldp q10, q29, [x0, #-192]
    smsubl x2, w6, w7, x2
    smlsl2 v18.2D, v2.4S, v9.4S
    smlsl2 v6.2D, v22.4S, v11.4S
    add v8.2D, v25.2D, v8.2D
    smlsl2 v13.2D, v16.4S, v11.4S
    add x24, x19, x11
    add x6, x22, x20
    addp v9.4S, v0.4S, v3.4S
    add x2, x2, x24
    smlsl2 v12.2D, v15.4S, v11.4S
    add v21.2D, v23.2D, v21.2D
    add v27.2D, v27.2D, v8.2D
    umov w17, v9.s[2]
    umov w11, v9.s[0]
    smlsl v6.2D, v22.2S, v11.2S
    smlsl v12.2D, v2.2S, v11.2S
    smlsl v13.2D, v16.2S, v11.2S
    umov w21, v9.s[3]
    umov w19, v9.s[1]
    add v20.2D, v20.2D, v21.2D
    smsubl x4, w11, w17, x24
    smlsl v8.2D, v0.2S, v7.2S
    smlsl2 v27.2D, v5.4S, v7.4S
    smlsl2 v12.2D, v2.4S, v17.4S
    ldp q2, q28, [x0, #-288]
    smlsl2 v13.2D, v22.4S, v17.4S
    stp q27, q20, [x0, #-64]
    smsubl x24, w11, w21, x6
    stp q12, q6, [x0, #0]
    smlsl v13.2D, v22.2S, v17.2S
    addp v11.4S, v1.4S, v4.4S
    smlsl2 v8.2D, v0.4S, v4.4S
    add v10.2D, v2.2D, v10.2D
    ldp q6, q12, [x0, #-224]
    ext v17.16B, v0.16B, v0.16B, #8
    smsubl x24, w19, w17, x24
    smsubl x7, w28, w7, x15
    add v19.2D, v19.2D, v10.2D
    smlsl v8.2D, v1.2S, v4.2S
    smlsl2 v21.2D, v17.4S, v7.4S
    add v29.2D, v28.2D, v29.2D
    smlsl2 v19.2D, v1.4S, v7.4S
    stp q18, q13, [x0, #-32]
    add x8, x8, x6
    stp x4, x24, [x0, #288]
    ldp q13, q18, [x0, #-320]
    umov w12, v11.s[2]
    smlsl v10.2D, v0.2S, v4.2S
    add v26.2D, v26.2D, v29.2D
    smlsl2 v8.2D, v1.4S, v3.4S
    add v6.2D, v13.2D, v6.2D
    add v12.2D, v18.2D, v12.2D
    smlsl v21.2D, v17.2S, v7.2S
    add x24, x9, x27
    smsubl x6, w11, w12, x25
    smlsl2 v29.2D, v17.4S, v4.4S
    ext v18.16B, v5.16B, v5.16B, #8
    add x4, x7, x25
    ext v13.16B, v1.16B, v1.16B, #8
    add v31.2D, v31.2D, v6.2D
    add v30.2D, v30.2D, v12.2D
    smlsl v8.2D, v5.2S, v3.2S
    smlsl v29.2D, v17.2S, v4.2S
    smlsl2 v10.2D, v0.4S, v3.4S
    addp v14.4S, v5.4S, v7.4S
    umov w14, v11.s[3]
    smsubl x9, w19, w21, x6
    add x10, x10, x1
    smlsl v19.2D, v5.2S, v7.2S
    smlsl2 v31.2D, v0.4S, v7.4S
    smlsl2 v12.2D, v17.4S, v3.4S
    smlsl v6.2D, v0.2S, v3.2S
    smlsl2 v30.2D, v13.4S, v7.4S
    smlsl2 v21.2D, v13.4S, v4.4S
    smlsl2 v29.2D, v13.4S, v3.4S
    smlsl2 v19.2D, v5.4S, v4.4S
    smlsl v10.2D, v1.2S, v3.2S
    umov w20, v14.s[2]
    smsubl x27, w11, w14, x27
    smlsl v31.2D, v1.2S, v7.2S
    smlsl v12.2D, v17.2S, v3.2S
    smlsl v21.2D, v13.2S, v4.2S
    umov w7, v11.s[0]
    smlsl2 v26.2D, v18.4S, v7.4S
    smlsl v30.2D, v13.2S, v7.2S
    smlsl v29.2D, v13.2S, v3.2S
    smlsl v26.2D, v18.2S, v7.2S
    smlsl2 v30.2D, v18.4S, v4.4S
    smsubl x28, w7, w17, x9
    stp q6, q12, [x0, #-224]
    add x5, x5, x13
    smlsl2 v31.2D, v1.4S, v4.4S
    umov w6, v14.s[3]
    stp q10, q29, [x0, #-192]
    smsubl x27, w19, w12, x27
    smlsl2 v21.2D, v18.4S, v3.4S
    stp q19, q26, [x0, #-96]
    smlsl v31.2D, v5.2S, v4.2S
    smsubl x27, w7, w21, x27
    str x10, [x0, #376]
    smsubl x1, w11, w6, x1
    umov w25, v11.s[1]
    smlsl v21.2D, v18.2S, v3.2S
    smlsl v30.2D, v18.2S, v4.2S
    smsubl x23, w19, w20, x1
    smlsl2 v31.2D, v5.4S, v3.4S
    smsubl x15, w7, w6, x8
    smsubl x8, w19, w6, x2
    stp q8, q21, [x0, #-160]
    smsubl x1, w7, w20, x8
    smsubl x27, w25, w17, x27
    smsubl x9, w11, w20, x13
    smsubl x13, w7, w14, x23
    umov w10, v14.s[0]
    stp q31, q30, [x0, #-128]
    umov w26, v14.s[1]
    smsubl x9, w19, w14, x9
    smsubl x16, w7, w12, x9
    smsubl x15, w25, w20, x15
    smsubl x7, w25, w12, x13
    smsubl x11, w25, w21, x16
    stp x28, x27, [x0, #304]
    smsubl x15, w10, w14, x15
    smsubl x9, w25, w14, x1
    smsubl x19, w10, w21, x7
    smsubl x23, w26, w17, x19
    smsubl x19, w26, w6, x5
    smsubl x1, w10, w12, x9
    smsubl x28, w10, w17, x11
    smsubl x15, w26, w12, x15
    smsubl x21, w26, w21, x1
    smsubl x16, w25, w6, x4
    smsubl x2, w10, w6, x24
    smsubl x17, w26, w20, x2
    smsubl x16, w10, w20, x16
    stp x28, x23, [x0, #320]
    stp x21, x15, [x0, #336]
    smsubl x16, w26, w14, x16
    str x19, [x0, #368]
    stp x16, x17, [x0, #352]
    add x3, x3, #144
    add x1, x3, #1152
    add x2, x3, #1728
    add x0, x0, #848
    // Complete the mixed scalar and vector product for this row.
    ldp q3, q4, [x2, #0]
    ldr q11, [x2, #128]
    ldp q0, q1, [x1, #0]
    ldp q7, q8, [x2, #32]
    ldp w4, w5, [x3, #16]
    ldp w10, w11, [x3, #24]
    ldp q12, q13, [x1, #64]
    ldp q14, q15, [x1, #96]
    ext v18.16B, v0.16B, v0.16B, #8
    ext v21.16B, v1.16B, v1.16B, #8
    ldp q9, q10, [x2, #64]
    smull2 v19.2D, v18.4S, v3.4S
    ldp w12, w13, [x3, #40]
    ldp w8, w9, [x3, #8]
    ldp w6, w7, [x3, #32]
    smull v20.2D, v1.2S, v4.2S
    smull x24, w4, w10
    ldr q2, [x1, #128]
    ldp q16, q17, [x2, #96]
    smlal v19.2D, v18.2S, v3.2S
    smull v18.2D, v18.2S, v4.2S
    ldp q5, q6, [x1, #32]
    ldp w1, w2, [x3, #0]
    smlal2 v18.2D, v21.4S, v3.4S
    smull x16, w1, w10
    smull x21, w2, w10
    ext v23.16B, v1.16B, v5.16B, #8
    smull v22.2D, v0.2S, v3.2S
    smlal v20.2D, v21.2S, v7.2S
    smull x26, w5, w13
    ext v28.16B, v4.16B, v4.16B, #8
    smull x15, w1, w9
    ext v27.16B, v4.16B, v7.16B, #8
    smlal2 v18.2D, v1.4S, v4.4S
    smull x27, w6, w13
    sub v28.4S, v28.4S, v7.4S
    smaddl x24, w5, w12, x24
    smull x28, w7, w13
    sub v29.4S, v3.4S, v27.4S
    sub w10, w10, w13
    sub v26.4S, v0.4S, v23.4S
    smaddl x26, w6, w12, x26
    sub v21.4S, v21.4S, v5.4S
    smlal2 v20.2D, v23.4S, v4.4S
    smaddl x26, w7, w11, x26
    smaddl x16, w2, w9, x16
    smaddl x21, w4, w9, x21
    sub w9, w9, w12
    add v30.2D, v19.2D, v20.2D
    smull2 v24.2D, v1.4S, v7.4S
    smlsl2 v20.2D, v21.4S, v28.4S
    add v31.2D, v22.2D, v18.2D
    smaddl x24, w6, w11, x24
    smaddl x15, w2, w8, x15
    smaddl x16, w4, w8, x16
    smull x14, w1, w8
    sub w1, w1, w5
    smlsl2 v18.2D, v26.4S, v28.4S
    smaddl x21, w5, w11, x21
    smlsl v31.2D, v26.2S, v29.2S
    smaddl x27, w7, w12, x27
    add x17, x14, x21
    sub w2, w2, w6
    sub w4, w4, w7
    sub w8, w8, w11
    smlal v24.2D, v5.2S, v7.2S
    smlsl2 v18.2D, v21.4S, v29.4S
    ldp w12, w13, [x3, #88]
    add x20, x16, x26
    smull v25.2D, v0.2S, v4.2S
    smsubl x20, w1, w10, x20
    ext v21.16B, v21.16B, v26.16B, #8
    add x19, x15, x24
    stp q22, q19, [x0, #-320]
    smlal2 v24.2D, v5.4S, v4.4S
    smlal2 v25.2D, v0.4S, v3.4S
    smsubl x20, w4, w8, x20
    smull2 v28.2D, v21.4S, v28.4S
    ldp w6, w5, [x3, #80]
    smsubl x17, w1, w8, x17
    ext v29.16B, v29.16B, v29.16B, #8
    smsubl x19, w1, w9, x19
    smsubl x24, w4, w10, x24
    smsubl x21, w2, w10, x21
    smlsl v30.2D, v26.2S, v29.2S
    smlal v25.2D, v1.2S, v3.2S
    sub v28.2D, v24.2D, v28.2D
    smsubl x19, w2, w8, x19
    smsubl x20, w2, w9, x20
    stp x14, x15, [x0, #240]
    ldp w10, w11, [x3, #72]
    ldp w1, w2, [x3, #48]
    smsubl x21, w4, w9, x21
    smlsl2 v30.2D, v26.4S, v29.4S
    add v28.2D, v25.2D, v28.2D
    ext v29.16B, v29.16B, v29.16B, #8
    stp q25, q31, [x0, #-288]
    ext v31.16B, v6.16B, v6.16B, #8
    smlsl v28.2D, v21.2S, v29.2S
    ldp w8, w9, [x3, #56]
    ldp w4, w7, [x3, #64]
    stp x16, x17, [x0, #256]
    smull x22, w6, w13
    stp x19, x20, [x0, #272]
    smull x16, w1, w10
    smull2 v23.2D, v23.4S, v7.4S
    smull x15, w2, w10
    smlsl2 v28.2D, v26.4S, v29.4S
    smaddl x25, w5, w12, x22
    smaddl x19, w2, w9, x16
    smaddl x28, w1, w9, x28
    smlal2 v23.2D, v5.4S, v27.4S
    smull2 v29.2D, v5.4S, v7.4S
    stp q30, q28, [x0, #-256]
    ext v28.16B, v6.16B, v12.16B, #8
    smaddl x27, w1, w8, x27
    smull x22, w4, w10
    smull v22.2D, v6.2S, v9.2S
    smull x14, w7, w13
    smlal2 v29.2D, v31.4S, v8.4S
    smlal v29.2D, v31.2S, v8.2S
    smull v31.2D, v31.2S, v9.2S
    smlal2 v22.2D, v6.4S, v8.4S
    smaddl x28, w2, w8, x28
    smaddl x15, w4, w9, x15
    sub w1, w1, w7
    smaddl x17, w6, w12, x14
    sub w9, w9, w12
    smlal v23.2D, v6.2S, v8.2S
    smaddl x17, w5, w11, x17
    smaddl x20, w4, w8, x19
    ext v27.16B, v9.16B, v10.16B, #8
    add v18.2D, v18.2D, v23.2D
    smlal2 v31.2D, v28.4S, v8.4S
    smlal v22.2D, v12.2S, v8.2S
    sub v25.4S, v8.4S, v27.4S
    add x21, x21, x27
    smaddl x15, w7, w11, x15
    smull x23, w5, w13
    add x16, x20, x17
    smull v30.2D, v12.2S, v9.2S
    smull2 v19.2D, v12.4S, v10.4S
    sub w2, w2, w6
    sub w10, w10, w13
    ext v26.16B, v12.16B, v13.16B, #8
    smlal2 v31.2D, v12.4S, v9.4S
    smsubl x13, w2, w9, x16
    add v24.2D, v24.2D, v22.2D
    smaddl x7, w7, w12, x22
    sub w4, w4, w5
    smlal v19.2D, v13.2S, v10.2S
    add x24, x24, x28
    sub w8, w8, w11
    add x26, x26, x20
    smaddl x6, w6, w11, x7
    sub v21.4S, v6.4S, v26.4S
    smsubl x5, w4, w8, x13
    smlal v30.2D, v26.2S, v10.2S
    add v23.2D, v23.2D, v31.2D
    stp x21, x24, [x0, #288]
    add v20.2D, v20.2D, v29.2D
    ldp w21, w11, [x3, #120]
    smlal2 v19.2D, v13.4S, v9.4S
    ldp w19, w13, [x3, #136]
    ldp w20, w12, [x3, #112]
    ldp w14, w16, [x3, #128]
    sub v28.4S, v28.4S, v13.4S
    smsubl x5, w1, w10, x5
    smlsl v23.2D, v21.2S, v25.2S
    add v22.2D, v22.2D, v19.2D
    smlal2 v30.2D, v26.4S, v9.4S
    stp q18, q20, [x0, #-224]
    ext v18.16B, v9.16B, v9.16B, #8
    add x27, x27, x15
    add x28, x28, x6
    smlsl2 v22.2D, v21.4S, v25.4S
    smsubl x27, w1, w8, x27
    stp q24, q23, [x0, #-192]
    ext v23.16B, v28.16B, v21.16B, #8
    add v29.2D, v29.2D, v30.2D
    sub v18.4S, v18.4S, v10.4S
    smlsl v22.2D, v23.2S, v25.2S
    smlsl2 v29.2D, v23.4S, v25.4S
    smlsl2 v31.2D, v28.4S, v25.4S
    smsubl x15, w4, w9, x15
    smsubl x28, w1, w9, x28
    smsubl x1, w4, w10, x6
    smsubl x15, w2, w10, x15
    smull v20.2D, v14.2S, v17.2S
    stp x26, x27, [x0, #304]
    smlsl2 v30.2D, v28.4S, v18.4S
    smsubl x28, w2, w8, x28
    smlsl2 v22.2D, v23.4S, v18.4S
    smlsl2 v31.2D, v21.4S, v18.4S
    ext v18.16B, v14.16B, v15.16B, #8
    ldp w24, w7, [x3, #96]
    sub w8, w21, w13
    smull x6, w20, w21
    smlsl v29.2D, v28.2S, v25.2S
    smull2 v26.2D, v26.4S, v10.4S
    smlal2 v20.2D, v14.4S, v16.4S
    sub w10, w24, w12
    stp q29, q22, [x0, #-160]
    ext v29.16B, v16.16B, v17.16B, #8
    smlal2 v26.2D, v13.4S, v27.4S
    smull2 v25.2D, v18.4S, v29.4S
    smull2 v27.2D, v13.4S, v10.4S
    ext v28.16B, v15.16B, v2.16B, #8
    smull x27, w12, w13
    ldp w26, w9, [x3, #104]
    smull x22, w24, w21
    stp x28, x5, [x0, #320]
    smull2 v22.2D, v15.4S, v11.4S
    ext v21.16B, v17.16B, v11.16B, #8
    smull2 v23.2D, v14.4S, v29.4S
    smlal v26.2D, v14.2S, v16.2S
    smaddl x4, w24, w26, x25
    smaddl x2, w24, w9, x23
    smull x24, w7, w21
    smlal2 v22.2D, v28.4S, v21.4S
    smlal2 v25.2D, v15.4S, v21.4S
    smlal v27.2D, v14.2S, v29.2S
    smaddl x27, w14, w19, x27
    sub w25, w26, w11
    smlal v20.2D, v15.2S, v16.2S
    add v31.2D, v31.2D, v26.2D
    smaddl x5, w7, w9, x22
    smaddl x24, w20, w9, x24
    smaddl x21, w20, w26, x5
    smaddl x24, w12, w11, x24
    add x15, x15, x4
    smull2 v24.2D, v28.4S, v11.4S
    smlal2 v23.2D, v18.4S, v16.4S
    smlal2 v25.2D, v28.4S, v17.4S
    smlal2 v22.2D, v2.4S, v17.4S
    smaddl x23, w7, w26, x2
    smlal v27.2D, v18.2S, v16.2S
    add v19.2D, v19.2D, v20.2D
    sub v28.4S, v14.4S, v28.4S
    smaddl x27, w16, w11, x27
    add v20.2D, v20.2D, v22.2D
    smlal2 v24.2D, v2.4S, v21.4S
    sub v21.4S, v16.4S, v21.4S
    sub w9, w9, w19
    add x4, x4, x24
    add x17, x17, x21
    smlal2 v23.2D, v15.4S, v17.4S
    smsubl x22, w10, w25, x4
    sub v29.4S, v29.4S, v11.4S
    smull x28, w14, w13
    sub v18.4S, v18.4S, v2.4S
    sub v3.4S, v3.4S, v8.4S
    sub w4, w20, w16
    add v26.2D, v26.2D, v23.2D
    add v30.2D, v30.2D, v27.2D
    add v27.2D, v27.2D, v25.2D
    add x21, x21, x27
    sub w2, w7, w14
    smaddl x28, w16, w19, x28
    add v23.2D, v23.2D, v24.2D
    smaddl x26, w12, w19, x6
    smaddl x26, w14, w11, x26
    smlsl2 v20.2D, v28.4S, v21.4S
    smlsl2 v23.2D, v18.4S, v21.4S
    sub v8.4S, v8.4S, v16.4S
    smull2 v16.2D, v2.4S, v11.4S
    smlsl v27.2D, v28.2S, v29.2S
    smsubl x21, w2, w9, x21
    sub v17.4S, v9.4S, v17.4S
    stp x27, x28, [x0, #496]
    add x24, x24, x28
    smull x6, w16, w13
    smsubl x21, w4, w25, x21
    smlsl v26.2D, v28.2S, v21.2S
    ext v21.16B, v29.16B, v21.16B, #8
    add x20, x22, x28
    sub v14.4S, v6.4S, v14.4S
    sub v15.4S, v12.4S, v15.4S
    smlsl2 v20.2D, v18.4S, v21.4S
    sub v2.4S, v13.4S, v2.4S
    smsubl x21, w10, w8, x21
    add x28, x23, x26
    smsubl x14, w10, w9, x28
    add v25.2D, v25.2D, v16.2D
    sub v5.4S, v5.4S, v13.4S
    addp v13.4S, v14.4S, v8.4S
    smlsl2 v27.2D, v28.4S, v21.4S
    add x26, x26, x6
    smsubl x10, w2, w25, x14
    sub v11.4S, v10.4S, v11.4S
    smlsl v20.2D, v28.2S, v21.2S
    smsubl x24, w4, w9, x24
    add x1, x1, x23
    addp v21.4S, v15.4S, v17.4S
    smsubl x26, w4, w8, x26
    ldp x4, x23, [x0, #320]
    smlsl2 v23.2D, v28.4S, v29.4S
    str x6, [x0, #512]
    smlsl2 v25.2D, v18.4S, v29.4S
    sub v7.4S, v7.4S, v10.4S
    str q16, [x0, #224]
    stp q13, q21, [x0, #-32]
    add x14, x10, x6
    ldp w19, w6, [x0, #-32]
    sub v4.4S, v4.4S, v9.4S
    ldp q9, q10, [x0, #-160]
    sub v0.4S, v0.4S, v6.4S
    sub v1.4S, v1.4S, v12.4S
    addp v13.4S, v2.4S, v11.4S
    add x4, x4, x14
    stp x10, x21, [x0, #368]
    add v16.2D, v27.2D, v16.2D
    str q13, [x0, #0]
    ldp w12, w13, [x0, #8]
    ldp q18, q13, [x0, #-224]
    stp q22, q24, [x0, #192]
    add v22.2D, v19.2D, v22.2D
    add v9.2D, v9.2D, v16.2D
    add v24.2D, v26.2D, v24.2D
    smsubl x24, w2, w8, x24
    stp q23, q25, [x0, #160]
    ldp q12, q6, [x0, #-192]
    add v23.2D, v31.2D, v23.2D
    smsubl x28, w19, w12, x4
    smlsl v9.2D, v14.2S, v11.2S
    str x21, [x0, #472]
    add v18.2D, v18.2D, v23.2D
    add x21, x21, x23
    add v25.2D, v30.2D, v25.2D
    ext v29.16B, v14.16B, v14.16B, #8
    add x5, x17, x27
    add x16, x1, x26
    stp x24, x26, [x0, #480]
    ldp x23, x4, [x0, #304]
    add v10.2D, v20.2D, v10.2D
    add v12.2D, v12.2D, v22.2D
    smlsl2 v23.2D, v14.4S, v11.4S
    ldp x8, x26, [x0, #288]
    stp x15, x1, [x0, #336]
    smlsl2 v9.2D, v14.4S, v17.4S
    ldp w27, w7, [x0, #0]
    add x15, x15, x24
    add x25, x4, x20
    smlsl2 v22.2D, v15.4S, v11.4S
    ldp w1, w2, [x0, #-16]
    smlsl2 v10.2D, v29.4S, v11.4S
    add v13.2D, v13.2D, v25.2D
    add v6.2D, v6.2D, v24.2D
    smlsl v23.2D, v15.2S, v11.2S
    smlsl v9.2D, v15.2S, v17.2S
    ext v21.16B, v15.16B, v15.16B, #8
    ext v28.16B, v2.16B, v2.16B, #8
    add x26, x26, x16
    smsubl x16, w1, w13, x16
    add x24, x8, x15
    smsubl x20, w27, w13, x20
    smlsl v22.2D, v2.2S, v11.2S
    smsubl x8, w7, w13, x14
    smlsl v10.2D, v29.2S, v11.2S
    smlsl2 v24.2D, v28.4S, v11.4S
    smlsl2 v23.2D, v15.4S, v17.4S
    smlsl2 v25.2D, v21.4S, v11.4S
    smlsl2 v10.2D, v21.4S, v17.4S
    smsubl x20, w7, w12, x20
    smsubl x21, w19, w13, x21
    smlsl2 v22.2D, v2.4S, v17.4S
    smsubl x15, w6, w13, x15
    smsubl x13, w2, w13, x5
    smlsl2 v9.2D, v15.4S, v8.4S
    smlsl v24.2D, v28.2S, v11.2S
    smlsl2 v16.2D, v2.4S, v11.4S
    smlsl v23.2D, v2.2S, v17.2S
    smlsl v25.2D, v21.2S, v11.2S
    smlsl v12.2D, v14.2S, v17.2S
    smlsl v10.2D, v21.2S, v17.2S
    ldp w10, w11, [x0, #-8]
    stp x20, x8, [x0, #456]
    ldp w9, w14, [x0, #-24]
    smsubl x15, w1, w12, x15
    smsubl x16, w2, w12, x16
    add v11.4S, v7.4S, v11.4S
    smsubl x21, w6, w12, x21
    smlsl2 v6.2D, v29.4S, v17.4S
    smlsl v9.2D, v2.2S, v8.2S
    smsubl x8, w27, w12, x13
    add x5, x23, x5
    smlsl2 v12.2D, v14.4S, v8.4S
    smlsl2 v10.2D, v28.4S, v8.4S
    smsubl x24, w19, w9, x24
    smlsl2 v23.2D, v2.4S, v8.4S
    add v2.4S, v5.4S, v2.4S
    smsubl x21, w1, w11, x21
    smlsl2 v25.2D, v28.4S, v17.4S
    smlsl v6.2D, v29.2S, v17.2S
    smsubl x26, w19, w14, x26
    smlsl2 v9.2D, v2.4S, v11.4S
    smlsl v25.2D, v28.2S, v17.2S
    smlsl v10.2D, v28.2S, v8.2S
    smlsl v18.2D, v14.2S, v8.2S
    add v17.4S, v4.4S, v17.4S
    smsubl x12, w19, w11, x25
    smsubl x19, w19, w10, x5
    smsubl x21, w2, w10, x21
    str q9, [x0, #32]
    smsubl x15, w2, w11, x15
    add v9.4S, v3.4S, v8.4S
    smlsl v12.2D, v15.2S, v8.2S
    add v14.4S, v0.4S, v14.4S
    smsubl x15, w27, w10, x15
    add v15.4S, v1.4S, v15.4S
    stp q10, q23, [x0, #48]
    addp v10.4S, v14.4S, v9.4S
    smsubl x28, w6, w11, x28
    smsubl x16, w27, w11, x16
    smsubl x16, w7, w10, x16
    smsubl x28, w1, w10, x28
    smsubl x21, w27, w14, x21
    addp v23.4S, v15.4S, v17.4S
    smsubl x12, w6, w10, x12
    smsubl x21, w7, w9, x21
    smsubl x26, w6, w9, x26
    smsubl x15, w7, w14, x15
    stp q10, q23, [x0, #-80]
    addp v10.4S, v2.4S, v11.4S
    smsubl x20, w6, w14, x19
    smsubl x10, w1, w9, x20
    smsubl x19, w2, w14, x28
    smsubl x27, w27, w9, x19
    smsubl x1, w1, w14, x12
    str q10, [x0, #-48]
    ldp w5, w13, [x0, #-40]
    smsubl x1, w2, w9, x1
    ldp w28, w9, [x0, #-64]
    stp q24, q16, [x0, #112]
    stp x21, x15, [x0, #424]
    ldp w15, w20, [x0, #-48]
    smsubl x6, w7, w11, x8
    smsubl x26, w28, w13, x26
    stp x16, x6, [x0, #440]
    smsubl x27, w20, w13, x27
    smsubl x10, w9, w13, x10
    ldp x16, x14, [x0, #368]
    ldp w6, w8, [x0, #-80]
    smsubl x24, w8, w13, x24
    str x27, [x0, #416]
    smsubl x27, w15, w5, x10
    smsubl x10, w6, w5, x16
    smsubl x16, w6, w13, x14
    ext v24.16B, v14.16B, v14.16B, #8
    ldp w11, w12, [x0, #-56]
    str q20, [x0, #144]
    smsubl x14, w15, w13, x1
    smsubl x16, w8, w5, x16
    smsubl x24, w28, w5, x24
    smsubl x26, w9, w5, x26
    smsubl x26, w15, w12, x26
    smsubl x10, w8, w12, x10
    smsubl x27, w20, w12, x27
    smsubl x24, w9, w12, x24
    smlsl2 v18.2D, v14.4S, v11.4S
    smlsl2 v20.2D, v24.4S, v11.4S
    ldp w7, w25, [x0, #-72]
    smlsl v27.2D, v14.2S, v11.2S
    smsubl x24, w15, w11, x24
    smsubl x22, w6, w12, x22
    smsubl x12, w28, w12, x16
    ext v16.16B, v15.16B, v15.16B, #8
    smsubl x26, w20, w11, x26
    smsubl x21, w8, w11, x22
    smsubl x17, w6, w11, x17
    smsubl x24, w20, w25, x24
    stp q25, q22, [x0, #80]
    ldp q25, q23, [x0, #-256]
    smlsl2 v26.2D, v24.4S, v17.4S
    smlsl2 v27.2D, v14.4S, v17.4S
    smlsl v20.2D, v24.2S, v11.2S
    smsubl x16, w20, w5, x14
    smsubl x5, w28, w11, x10
    smlsl v18.2D, v15.2S, v11.2S
    smsubl x5, w9, w25, x5
    smlsl2 v20.2D, v16.4S, v17.4S
    smlsl v27.2D, v15.2S, v17.2S
    ext v22.16B, v2.16B, v2.16B, #8
    stp x24, x26, [x0, #384]
    ldp x2, x19, [x0, #336]
    ldp x13, x1, [x0, #272]
    smsubl x10, w9, w11, x12
    ldp x11, x22, [x0, #320]
    smsubl x5, w15, w7, x5
    smlsl v19.2D, v14.2S, v17.2S
    smsubl x26, w15, w25, x10
    smlsl v26.2D, v24.2S, v17.2S
    smlsl v20.2D, v16.2S, v17.2S
    smlsl2 v19.2D, v14.4S, v9.4S
    stp x27, x16, [x0, #400]
    smsubl x15, w8, w25, x17
    add x1, x1, x22
    smsubl x10, w20, w7, x26
    add x13, x13, x11
    ldp x11, x20, [x0, #288]
    smlsl2 v18.2D, v15.4S, v17.4S
    smlsl v31.2D, v14.2S, v9.2S
    smlsl2 v27.2D, v15.4S, v9.4S
    smlsl2 v26.2D, v16.4S, v9.4S
    smlsl v18.2D, v2.2S, v17.2S
    smlsl2 v20.2D, v22.4S, v9.4S
    ldp x27, x16, [x0, #256]
    smsubl x17, w6, w25, x19
    smsubl x24, w28, w25, x21
    smlsl2 v30.2D, v24.4S, v9.4S
    smlsl v26.2D, v16.2S, v9.2S
    smlsl v19.2D, v15.2S, v9.2S
    smsubl x9, w9, w7, x24
    smlsl v27.2D, v2.2S, v9.2S
    smlsl2 v13.2D, v29.4S, v8.4S
    smlsl2 v6.2D, v21.4S, v8.4S
    smlsl v30.2D, v24.2S, v9.2S
    smlsl v20.2D, v22.2S, v9.2S
    smlsl v6.2D, v21.2S, v8.2S
    add x25, x27, x23
    ldp x19, x22, [x0, #240]
    smsubl x8, w8, w7, x17
    add x27, x16, x4
    smlsl v13.2D, v29.2S, v8.2S
    ldp q8, q21, [x0, #-160]
    ldp q10, q29, [x0, #-192]
    smsubl x2, w6, w7, x2
    smlsl2 v18.2D, v2.4S, v9.4S
    smlsl2 v6.2D, v22.4S, v11.4S
    add v8.2D, v25.2D, v8.2D
    smlsl2 v13.2D, v16.4S, v11.4S
    add x24, x19, x11
    add x6, x22, x20
    addp v9.4S, v0.4S, v3.4S
    add x2, x2, x24
    smlsl2 v12.2D, v15.4S, v11.4S
    add v21.2D, v23.2D, v21.2D
    add v27.2D, v27.2D, v8.2D
    umov w17, v9.s[2]
    umov w11, v9.s[0]
    smlsl v6.2D, v22.2S, v11.2S
    smlsl v12.2D, v2.2S, v11.2S
    smlsl v13.2D, v16.2S, v11.2S
    umov w21, v9.s[3]
    umov w19, v9.s[1]
    add v20.2D, v20.2D, v21.2D
    smsubl x4, w11, w17, x24
    smlsl v8.2D, v0.2S, v7.2S
    smlsl2 v27.2D, v5.4S, v7.4S
    smlsl2 v12.2D, v2.4S, v17.4S
    ldp q2, q28, [x0, #-288]
    smlsl2 v13.2D, v22.4S, v17.4S
    stp q27, q20, [x0, #-64]
    smsubl x24, w11, w21, x6
    stp q12, q6, [x0, #0]
    smlsl v13.2D, v22.2S, v17.2S
    addp v11.4S, v1.4S, v4.4S
    smlsl2 v8.2D, v0.4S, v4.4S
    add v10.2D, v2.2D, v10.2D
    ldp q6, q12, [x0, #-224]
    ext v17.16B, v0.16B, v0.16B, #8
    smsubl x24, w19, w17, x24
    smsubl x7, w28, w7, x15
    add v19.2D, v19.2D, v10.2D
    smlsl v8.2D, v1.2S, v4.2S
    smlsl2 v21.2D, v17.4S, v7.4S
    add v29.2D, v28.2D, v29.2D
    smlsl2 v19.2D, v1.4S, v7.4S
    stp q18, q13, [x0, #-32]
    add x8, x8, x6
    stp x4, x24, [x0, #288]
    ldp q13, q18, [x0, #-320]
    umov w12, v11.s[2]
    smlsl v10.2D, v0.2S, v4.2S
    add v26.2D, v26.2D, v29.2D
    smlsl2 v8.2D, v1.4S, v3.4S
    add v6.2D, v13.2D, v6.2D
    add v12.2D, v18.2D, v12.2D
    smlsl v21.2D, v17.2S, v7.2S
    add x24, x9, x27
    smsubl x6, w11, w12, x25
    smlsl2 v29.2D, v17.4S, v4.4S
    ext v18.16B, v5.16B, v5.16B, #8
    add x4, x7, x25
    ext v13.16B, v1.16B, v1.16B, #8
    add v31.2D, v31.2D, v6.2D
    add v30.2D, v30.2D, v12.2D
    smlsl v8.2D, v5.2S, v3.2S
    smlsl v29.2D, v17.2S, v4.2S
    smlsl2 v10.2D, v0.4S, v3.4S
    addp v14.4S, v5.4S, v7.4S
    umov w14, v11.s[3]
    smsubl x9, w19, w21, x6
    add x10, x10, x1
    smlsl v19.2D, v5.2S, v7.2S
    smlsl2 v31.2D, v0.4S, v7.4S
    smlsl2 v12.2D, v17.4S, v3.4S
    smlsl v6.2D, v0.2S, v3.2S
    smlsl2 v30.2D, v13.4S, v7.4S
    smlsl2 v21.2D, v13.4S, v4.4S
    smlsl2 v29.2D, v13.4S, v3.4S
    smlsl2 v19.2D, v5.4S, v4.4S
    smlsl v10.2D, v1.2S, v3.2S
    umov w20, v14.s[2]
    smsubl x27, w11, w14, x27
    smlsl v31.2D, v1.2S, v7.2S
    smlsl v12.2D, v17.2S, v3.2S
    smlsl v21.2D, v13.2S, v4.2S
    umov w7, v11.s[0]
    smlsl2 v26.2D, v18.4S, v7.4S
    smlsl v30.2D, v13.2S, v7.2S
    smlsl v29.2D, v13.2S, v3.2S
    smlsl v26.2D, v18.2S, v7.2S
    smlsl2 v30.2D, v18.4S, v4.4S
    smsubl x28, w7, w17, x9
    stp q6, q12, [x0, #-224]
    add x5, x5, x13
    smlsl2 v31.2D, v1.4S, v4.4S
    umov w6, v14.s[3]
    stp q10, q29, [x0, #-192]
    smsubl x27, w19, w12, x27
    smlsl2 v21.2D, v18.4S, v3.4S
    stp q19, q26, [x0, #-96]
    smlsl v31.2D, v5.2S, v4.2S
    smsubl x27, w7, w21, x27
    str x10, [x0, #376]
    smsubl x1, w11, w6, x1
    umov w25, v11.s[1]
    smlsl v21.2D, v18.2S, v3.2S
    smlsl v30.2D, v18.2S, v4.2S
    smsubl x23, w19, w20, x1
    smlsl2 v31.2D, v5.4S, v3.4S
    smsubl x15, w7, w6, x8
    smsubl x8, w19, w6, x2
    stp q8, q21, [x0, #-160]
    smsubl x1, w7, w20, x8
    smsubl x27, w25, w17, x27
    smsubl x9, w11, w20, x13
    smsubl x13, w7, w14, x23
    umov w10, v14.s[0]
    stp q31, q30, [x0, #-128]
    umov w26, v14.s[1]
    smsubl x9, w19, w14, x9
    smsubl x16, w7, w12, x9
    smsubl x15, w25, w20, x15
    smsubl x7, w25, w12, x13
    smsubl x11, w25, w21, x16
    stp x28, x27, [x0, #304]
    smsubl x15, w10, w14, x15
    smsubl x9, w25, w14, x1
    smsubl x19, w10, w21, x7
    smsubl x23, w26, w17, x19
    smsubl x19, w26, w6, x5
    smsubl x1, w10, w12, x9
    smsubl x28, w10, w17, x11
    smsubl x15, w26, w12, x15
    smsubl x21, w26, w21, x1
    smsubl x16, w25, w6, x4
    smsubl x2, w10, w6, x24
    smsubl x17, w26, w20, x2
    smsubl x16, w10, w20, x16
    stp x28, x23, [x0, #320]
    stp x21, x15, [x0, #336]
    smsubl x16, w26, w14, x16
    str x19, [x0, #368]
    stp x16, x17, [x0, #352]
    add x3, x3, #288
    add x1, sp, #1328
    add x2, sp, #2048
    add x0, x0, #848
    // Complete the mixed scalar and vector product for this row.
    ldp q3, q4, [x2, #0]
    ldr q11, [x2, #128]
    ldp q0, q1, [x1, #0]
    ldp q7, q8, [x2, #32]
    ldp w4, w5, [x3, #16]
    ldp w10, w11, [x3, #24]
    ldp q12, q13, [x1, #64]
    ldp q14, q15, [x1, #96]
    ext v18.16B, v0.16B, v0.16B, #8
    ext v21.16B, v1.16B, v1.16B, #8
    ldp q9, q10, [x2, #64]
    smull2 v19.2D, v18.4S, v3.4S
    ldp w12, w13, [x3, #40]
    ldp w8, w9, [x3, #8]
    ldp w6, w7, [x3, #32]
    smull v20.2D, v1.2S, v4.2S
    smull x24, w4, w10
    ldr q2, [x1, #128]
    ldp q16, q17, [x2, #96]
    smlal v19.2D, v18.2S, v3.2S
    smull v18.2D, v18.2S, v4.2S
    ldp q5, q6, [x1, #32]
    ldp w1, w2, [x3, #0]
    smlal2 v18.2D, v21.4S, v3.4S
    smull x16, w1, w10
    smull x21, w2, w10
    ext v23.16B, v1.16B, v5.16B, #8
    smull v22.2D, v0.2S, v3.2S
    smlal v20.2D, v21.2S, v7.2S
    smull x26, w5, w13
    ext v28.16B, v4.16B, v4.16B, #8
    smull x15, w1, w9
    ext v27.16B, v4.16B, v7.16B, #8
    smlal2 v18.2D, v1.4S, v4.4S
    smull x27, w6, w13
    sub v28.4S, v28.4S, v7.4S
    smaddl x24, w5, w12, x24
    smull x28, w7, w13
    sub v29.4S, v3.4S, v27.4S
    sub w10, w10, w13
    sub v26.4S, v0.4S, v23.4S
    smaddl x26, w6, w12, x26
    sub v21.4S, v21.4S, v5.4S
    smlal2 v20.2D, v23.4S, v4.4S
    smaddl x26, w7, w11, x26
    smaddl x16, w2, w9, x16
    smaddl x21, w4, w9, x21
    sub w9, w9, w12
    add v30.2D, v19.2D, v20.2D
    smull2 v24.2D, v1.4S, v7.4S
    smlsl2 v20.2D, v21.4S, v28.4S
    add v31.2D, v22.2D, v18.2D
    smaddl x24, w6, w11, x24
    smaddl x15, w2, w8, x15
    smaddl x16, w4, w8, x16
    smull x14, w1, w8
    sub w1, w1, w5
    smlsl2 v18.2D, v26.4S, v28.4S
    smaddl x21, w5, w11, x21
    smlsl v31.2D, v26.2S, v29.2S
    smaddl x27, w7, w12, x27
    add x17, x14, x21
    sub w2, w2, w6
    sub w4, w4, w7
    sub w8, w8, w11
    smlal v24.2D, v5.2S, v7.2S
    smlsl2 v18.2D, v21.4S, v29.4S
    ldp w12, w13, [x3, #88]
    add x20, x16, x26
    smull v25.2D, v0.2S, v4.2S
    smsubl x20, w1, w10, x20
    ext v21.16B, v21.16B, v26.16B, #8
    add x19, x15, x24
    stp q22, q19, [x0, #-320]
    smlal2 v24.2D, v5.4S, v4.4S
    smlal2 v25.2D, v0.4S, v3.4S
    smsubl x20, w4, w8, x20
    smull2 v28.2D, v21.4S, v28.4S
    ldp w6, w5, [x3, #80]
    smsubl x17, w1, w8, x17
    ext v29.16B, v29.16B, v29.16B, #8
    smsubl x19, w1, w9, x19
    smsubl x24, w4, w10, x24
    smsubl x21, w2, w10, x21
    smlsl v30.2D, v26.2S, v29.2S
    smlal v25.2D, v1.2S, v3.2S
    sub v28.2D, v24.2D, v28.2D
    smsubl x19, w2, w8, x19
    smsubl x20, w2, w9, x20
    stp x14, x15, [x0, #240]
    ldp w10, w11, [x3, #72]
    ldp w1, w2, [x3, #48]
    smsubl x21, w4, w9, x21
    smlsl2 v30.2D, v26.4S, v29.4S
    add v28.2D, v25.2D, v28.2D
    ext v29.16B, v29.16B, v29.16B, #8
    stp q25, q31, [x0, #-288]
    ext v31.16B, v6.16B, v6.16B, #8
    smlsl v28.2D, v21.2S, v29.2S
    ldp w8, w9, [x3, #56]
    ldp w4, w7, [x3, #64]
    stp x16, x17, [x0, #256]
    smull x22, w6, w13
    stp x19, x20, [x0, #272]
    smull x16, w1, w10
    smull2 v23.2D, v23.4S, v7.4S
    smull x15, w2, w10
    smlsl2 v28.2D, v26.4S, v29.4S
    smaddl x25, w5, w12, x22
    smaddl x19, w2, w9, x16
    smaddl x28, w1, w9, x28
    smlal2 v23.2D, v5.4S, v27.4S
    smull2 v29.2D, v5.4S, v7.4S
    stp q30, q28, [x0, #-256]
    ext v28.16B, v6.16B, v12.16B, #8
    smaddl x27, w1, w8, x27
    smull x22, w4, w10
    smull v22.2D, v6.2S, v9.2S
    smull x14, w7, w13
    smlal2 v29.2D, v31.4S, v8.4S
    smlal v29.2D, v31.2S, v8.2S
    smull v31.2D, v31.2S, v9.2S
    smlal2 v22.2D, v6.4S, v8.4S
    smaddl x28, w2, w8, x28
    smaddl x15, w4, w9, x15
    sub w1, w1, w7
    smaddl x17, w6, w12, x14
    sub w9, w9, w12
    smlal v23.2D, v6.2S, v8.2S
    smaddl x17, w5, w11, x17
    smaddl x20, w4, w8, x19
    ext v27.16B, v9.16B, v10.16B, #8
    add v18.2D, v18.2D, v23.2D
    smlal2 v31.2D, v28.4S, v8.4S
    smlal v22.2D, v12.2S, v8.2S
    sub v25.4S, v8.4S, v27.4S
    add x21, x21, x27
    smaddl x15, w7, w11, x15
    smull x23, w5, w13
    add x16, x20, x17
    smull v30.2D, v12.2S, v9.2S
    smull2 v19.2D, v12.4S, v10.4S
    sub w2, w2, w6
    sub w10, w10, w13
    ext v26.16B, v12.16B, v13.16B, #8
    smlal2 v31.2D, v12.4S, v9.4S
    smsubl x13, w2, w9, x16
    add v24.2D, v24.2D, v22.2D
    smaddl x7, w7, w12, x22
    sub w4, w4, w5
    smlal v19.2D, v13.2S, v10.2S
    add x24, x24, x28
    sub w8, w8, w11
    add x26, x26, x20
    smaddl x6, w6, w11, x7
    sub v21.4S, v6.4S, v26.4S
    smsubl x5, w4, w8, x13
    smlal v30.2D, v26.2S, v10.2S
    add v23.2D, v23.2D, v31.2D
    stp x21, x24, [x0, #288]
    add v20.2D, v20.2D, v29.2D
    ldp w21, w11, [x3, #120]
    smlal2 v19.2D, v13.4S, v9.4S
    ldp w19, w13, [x3, #136]
    ldp w20, w12, [x3, #112]
    ldp w14, w16, [x3, #128]
    sub v28.4S, v28.4S, v13.4S
    smsubl x5, w1, w10, x5
    smlsl v23.2D, v21.2S, v25.2S
    add v22.2D, v22.2D, v19.2D
    smlal2 v30.2D, v26.4S, v9.4S
    stp q18, q20, [x0, #-224]
    ext v18.16B, v9.16B, v9.16B, #8
    add x27, x27, x15
    add x28, x28, x6
    smlsl2 v22.2D, v21.4S, v25.4S
    smsubl x27, w1, w8, x27
    stp q24, q23, [x0, #-192]
    ext v23.16B, v28.16B, v21.16B, #8
    add v29.2D, v29.2D, v30.2D
    sub v18.4S, v18.4S, v10.4S
    smlsl v22.2D, v23.2S, v25.2S
    smlsl2 v29.2D, v23.4S, v25.4S
    smlsl2 v31.2D, v28.4S, v25.4S
    smsubl x15, w4, w9, x15
    smsubl x28, w1, w9, x28
    smsubl x1, w4, w10, x6
    smsubl x15, w2, w10, x15
    smull v20.2D, v14.2S, v17.2S
    stp x26, x27, [x0, #304]
    smlsl2 v30.2D, v28.4S, v18.4S
    smsubl x28, w2, w8, x28
    smlsl2 v22.2D, v23.4S, v18.4S
    smlsl2 v31.2D, v21.4S, v18.4S
    ext v18.16B, v14.16B, v15.16B, #8
    ldp w24, w7, [x3, #96]
    sub w8, w21, w13
    smull x6, w20, w21
    smlsl v29.2D, v28.2S, v25.2S
    smull2 v26.2D, v26.4S, v10.4S
    smlal2 v20.2D, v14.4S, v16.4S
    sub w10, w24, w12
    stp q29, q22, [x0, #-160]
    ext v29.16B, v16.16B, v17.16B, #8
    smlal2 v26.2D, v13.4S, v27.4S
    smull2 v25.2D, v18.4S, v29.4S
    smull2 v27.2D, v13.4S, v10.4S
    ext v28.16B, v15.16B, v2.16B, #8
    smull x27, w12, w13
    ldp w26, w9, [x3, #104]
    smull x22, w24, w21
    stp x28, x5, [x0, #320]
    smull2 v22.2D, v15.4S, v11.4S
    ext v21.16B, v17.16B, v11.16B, #8
    smull2 v23.2D, v14.4S, v29.4S
    smlal v26.2D, v14.2S, v16.2S
    smaddl x4, w24, w26, x25
    smaddl x2, w24, w9, x23
    smull x24, w7, w21
    smlal2 v22.2D, v28.4S, v21.4S
    smlal2 v25.2D, v15.4S, v21.4S
    smlal v27.2D, v14.2S, v29.2S
    smaddl x27, w14, w19, x27
    sub w25, w26, w11
    smlal v20.2D, v15.2S, v16.2S
    add v31.2D, v31.2D, v26.2D
    smaddl x5, w7, w9, x22
    smaddl x24, w20, w9, x24
    smaddl x21, w20, w26, x5
    smaddl x24, w12, w11, x24
    add x15, x15, x4
    smull2 v24.2D, v28.4S, v11.4S
    smlal2 v23.2D, v18.4S, v16.4S
    smlal2 v25.2D, v28.4S, v17.4S
    smlal2 v22.2D, v2.4S, v17.4S
    smaddl x23, w7, w26, x2
    smlal v27.2D, v18.2S, v16.2S
    add v19.2D, v19.2D, v20.2D
    sub v28.4S, v14.4S, v28.4S
    smaddl x27, w16, w11, x27
    add v20.2D, v20.2D, v22.2D
    smlal2 v24.2D, v2.4S, v21.4S
    sub v21.4S, v16.4S, v21.4S
    sub w9, w9, w19
    add x4, x4, x24
    add x17, x17, x21
    smlal2 v23.2D, v15.4S, v17.4S
    smsubl x22, w10, w25, x4
    sub v29.4S, v29.4S, v11.4S
    smull x28, w14, w13
    sub v18.4S, v18.4S, v2.4S
    sub v3.4S, v3.4S, v8.4S
    sub w4, w20, w16
    add v26.2D, v26.2D, v23.2D
    add v30.2D, v30.2D, v27.2D
    add v27.2D, v27.2D, v25.2D
    add x21, x21, x27
    sub w2, w7, w14
    smaddl x28, w16, w19, x28
    add v23.2D, v23.2D, v24.2D
    smaddl x26, w12, w19, x6
    smaddl x26, w14, w11, x26
    smlsl2 v20.2D, v28.4S, v21.4S
    smlsl2 v23.2D, v18.4S, v21.4S
    sub v8.4S, v8.4S, v16.4S
    smull2 v16.2D, v2.4S, v11.4S
    smlsl v27.2D, v28.2S, v29.2S
    smsubl x21, w2, w9, x21
    sub v17.4S, v9.4S, v17.4S
    stp x27, x28, [x0, #496]
    add x24, x24, x28
    smull x6, w16, w13
    smsubl x21, w4, w25, x21
    smlsl v26.2D, v28.2S, v21.2S
    ext v21.16B, v29.16B, v21.16B, #8
    add x20, x22, x28
    sub v14.4S, v6.4S, v14.4S
    sub v15.4S, v12.4S, v15.4S
    smlsl2 v20.2D, v18.4S, v21.4S
    sub v2.4S, v13.4S, v2.4S
    smsubl x21, w10, w8, x21
    add x28, x23, x26
    smsubl x14, w10, w9, x28
    add v25.2D, v25.2D, v16.2D
    sub v5.4S, v5.4S, v13.4S
    addp v13.4S, v14.4S, v8.4S
    smlsl2 v27.2D, v28.4S, v21.4S
    add x26, x26, x6
    smsubl x10, w2, w25, x14
    sub v11.4S, v10.4S, v11.4S
    smlsl v20.2D, v28.2S, v21.2S
    smsubl x24, w4, w9, x24
    add x1, x1, x23
    addp v21.4S, v15.4S, v17.4S
    smsubl x26, w4, w8, x26
    ldp x4, x23, [x0, #320]
    smlsl2 v23.2D, v28.4S, v29.4S
    str x6, [x0, #512]
    smlsl2 v25.2D, v18.4S, v29.4S
    sub v7.4S, v7.4S, v10.4S
    str q16, [x0, #224]
    stp q13, q21, [x0, #-32]
    add x14, x10, x6
    ldp w19, w6, [x0, #-32]
    sub v4.4S, v4.4S, v9.4S
    ldp q9, q10, [x0, #-160]
    sub v0.4S, v0.4S, v6.4S
    sub v1.4S, v1.4S, v12.4S
    addp v13.4S, v2.4S, v11.4S
    add x4, x4, x14
    stp x10, x21, [x0, #368]
    add v16.2D, v27.2D, v16.2D
    str q13, [x0, #0]
    ldp w12, w13, [x0, #8]
    ldp q18, q13, [x0, #-224]
    stp q22, q24, [x0, #192]
    add v22.2D, v19.2D, v22.2D
    add v9.2D, v9.2D, v16.2D
    add v24.2D, v26.2D, v24.2D
    smsubl x24, w2, w8, x24
    stp q23, q25, [x0, #160]
    ldp q12, q6, [x0, #-192]
    add v23.2D, v31.2D, v23.2D
    smsubl x28, w19, w12, x4
    smlsl v9.2D, v14.2S, v11.2S
    str x21, [x0, #472]
    add v18.2D, v18.2D, v23.2D
    add x21, x21, x23
    add v25.2D, v30.2D, v25.2D
    ext v29.16B, v14.16B, v14.16B, #8
    add x5, x17, x27
    add x16, x1, x26
    stp x24, x26, [x0, #480]
    ldp x23, x4, [x0, #304]
    add v10.2D, v20.2D, v10.2D
    add v12.2D, v12.2D, v22.2D
    smlsl2 v23.2D, v14.4S, v11.4S
    ldp x8, x26, [x0, #288]
    stp x15, x1, [x0, #336]
    smlsl2 v9.2D, v14.4S, v17.4S
    ldp w27, w7, [x0, #0]
    add x15, x15, x24
    add x25, x4, x20
    smlsl2 v22.2D, v15.4S, v11.4S
    ldp w1, w2, [x0, #-16]
    smlsl2 v10.2D, v29.4S, v11.4S
    add v13.2D, v13.2D, v25.2D
    add v6.2D, v6.2D, v24.2D
    smlsl v23.2D, v15.2S, v11.2S
    smlsl v9.2D, v15.2S, v17.2S
    ext v21.16B, v15.16B, v15.16B, #8
    ext v28.16B, v2.16B, v2.16B, #8
    add x26, x26, x16
    smsubl x16, w1, w13, x16
    add x24, x8, x15
    smsubl x20, w27, w13, x20
    smlsl v22.2D, v2.2S, v11.2S
    smsubl x8, w7, w13, x14
    smlsl v10.2D, v29.2S, v11.2S
    smlsl2 v24.2D, v28.4S, v11.4S
    smlsl2 v23.2D, v15.4S, v17.4S
    smlsl2 v25.2D, v21.4S, v11.4S
    smlsl2 v10.2D, v21.4S, v17.4S
    smsubl x20, w7, w12, x20
    smsubl x21, w19, w13, x21
    smlsl2 v22.2D, v2.4S, v17.4S
    smsubl x15, w6, w13, x15
    smsubl x13, w2, w13, x5
    smlsl2 v9.2D, v15.4S, v8.4S
    smlsl v24.2D, v28.2S, v11.2S
    smlsl2 v16.2D, v2.4S, v11.4S
    smlsl v23.2D, v2.2S, v17.2S
    smlsl v25.2D, v21.2S, v11.2S
    smlsl v12.2D, v14.2S, v17.2S
    smlsl v10.2D, v21.2S, v17.2S
    ldp w10, w11, [x0, #-8]
    stp x20, x8, [x0, #456]
    ldp w9, w14, [x0, #-24]
    smsubl x15, w1, w12, x15
    smsubl x16, w2, w12, x16
    add v11.4S, v7.4S, v11.4S
    smsubl x21, w6, w12, x21
    smlsl2 v6.2D, v29.4S, v17.4S
    smlsl v9.2D, v2.2S, v8.2S
    smsubl x8, w27, w12, x13
    add x5, x23, x5
    smlsl2 v12.2D, v14.4S, v8.4S
    smlsl2 v10.2D, v28.4S, v8.4S
    smsubl x24, w19, w9, x24
    smlsl2 v23.2D, v2.4S, v8.4S
    add v2.4S, v5.4S, v2.4S
    smsubl x21, w1, w11, x21
    smlsl2 v25.2D, v28.4S, v17.4S
    smlsl v6.2D, v29.2S, v17.2S
    smsubl x26, w19, w14, x26
    smlsl2 v9.2D, v2.4S, v11.4S
    smlsl v25.2D, v28.2S, v17.2S
    smlsl v10.2D, v28.2S, v8.2S
    smlsl v18.2D, v14.2S, v8.2S
    add v17.4S, v4.4S, v17.4S
    smsubl x12, w19, w11, x25
    smsubl x19, w19, w10, x5
    smsubl x21, w2, w10, x21
    str q9, [x0, #32]
    smsubl x15, w2, w11, x15
    add v9.4S, v3.4S, v8.4S
    smlsl v12.2D, v15.2S, v8.2S
    add v14.4S, v0.4S, v14.4S
    smsubl x15, w27, w10, x15
    add v15.4S, v1.4S, v15.4S
    stp q10, q23, [x0, #48]
    addp v10.4S, v14.4S, v9.4S
    smsubl x28, w6, w11, x28
    smsubl x16, w27, w11, x16
    smsubl x16, w7, w10, x16
    smsubl x28, w1, w10, x28
    smsubl x21, w27, w14, x21
    addp v23.4S, v15.4S, v17.4S
    smsubl x12, w6, w10, x12
    smsubl x21, w7, w9, x21
    smsubl x26, w6, w9, x26
    smsubl x15, w7, w14, x15
    stp q10, q23, [x0, #-80]
    addp v10.4S, v2.4S, v11.4S
    smsubl x20, w6, w14, x19
    smsubl x10, w1, w9, x20
    smsubl x19, w2, w14, x28
    smsubl x27, w27, w9, x19
    smsubl x1, w1, w14, x12
    str q10, [x0, #-48]
    ldp w5, w13, [x0, #-40]
    smsubl x1, w2, w9, x1
    ldp w28, w9, [x0, #-64]
    stp q24, q16, [x0, #112]
    stp x21, x15, [x0, #424]
    ldp w15, w20, [x0, #-48]
    smsubl x6, w7, w11, x8
    smsubl x26, w28, w13, x26
    stp x16, x6, [x0, #440]
    smsubl x27, w20, w13, x27
    smsubl x10, w9, w13, x10
    ldp x16, x14, [x0, #368]
    ldp w6, w8, [x0, #-80]
    smsubl x24, w8, w13, x24
    str x27, [x0, #416]
    smsubl x27, w15, w5, x10
    smsubl x10, w6, w5, x16
    smsubl x16, w6, w13, x14
    ext v24.16B, v14.16B, v14.16B, #8
    ldp w11, w12, [x0, #-56]
    str q20, [x0, #144]
    smsubl x14, w15, w13, x1
    smsubl x16, w8, w5, x16
    smsubl x24, w28, w5, x24
    smsubl x26, w9, w5, x26
    smsubl x26, w15, w12, x26
    smsubl x10, w8, w12, x10
    smsubl x27, w20, w12, x27
    smsubl x24, w9, w12, x24
    smlsl2 v18.2D, v14.4S, v11.4S
    smlsl2 v20.2D, v24.4S, v11.4S
    ldp w7, w25, [x0, #-72]
    smlsl v27.2D, v14.2S, v11.2S
    smsubl x24, w15, w11, x24
    smsubl x22, w6, w12, x22
    smsubl x12, w28, w12, x16
    ext v16.16B, v15.16B, v15.16B, #8
    smsubl x26, w20, w11, x26
    smsubl x21, w8, w11, x22
    smsubl x17, w6, w11, x17
    smsubl x24, w20, w25, x24
    stp q25, q22, [x0, #80]
    ldp q25, q23, [x0, #-256]
    smlsl2 v26.2D, v24.4S, v17.4S
    smlsl2 v27.2D, v14.4S, v17.4S
    smlsl v20.2D, v24.2S, v11.2S
    smsubl x16, w20, w5, x14
    smsubl x5, w28, w11, x10
    smlsl v18.2D, v15.2S, v11.2S
    smsubl x5, w9, w25, x5
    smlsl2 v20.2D, v16.4S, v17.4S
    smlsl v27.2D, v15.2S, v17.2S
    ext v22.16B, v2.16B, v2.16B, #8
    stp x24, x26, [x0, #384]
    ldp x2, x19, [x0, #336]
    ldp x13, x1, [x0, #272]
    smsubl x10, w9, w11, x12
    ldp x11, x22, [x0, #320]
    smsubl x5, w15, w7, x5
    smlsl v19.2D, v14.2S, v17.2S
    smsubl x26, w15, w25, x10
    smlsl v26.2D, v24.2S, v17.2S
    smlsl v20.2D, v16.2S, v17.2S
    smlsl2 v19.2D, v14.4S, v9.4S
    stp x27, x16, [x0, #400]
    smsubl x15, w8, w25, x17
    add x1, x1, x22
    smsubl x10, w20, w7, x26
    add x13, x13, x11
    ldp x11, x20, [x0, #288]
    smlsl2 v18.2D, v15.4S, v17.4S
    smlsl v31.2D, v14.2S, v9.2S
    smlsl2 v27.2D, v15.4S, v9.4S
    smlsl2 v26.2D, v16.4S, v9.4S
    smlsl v18.2D, v2.2S, v17.2S
    smlsl2 v20.2D, v22.4S, v9.4S
    ldp x27, x16, [x0, #256]
    smsubl x17, w6, w25, x19
    smsubl x24, w28, w25, x21
    smlsl2 v30.2D, v24.4S, v9.4S
    smlsl v26.2D, v16.2S, v9.2S
    smlsl v19.2D, v15.2S, v9.2S
    smsubl x9, w9, w7, x24
    smlsl v27.2D, v2.2S, v9.2S
    smlsl2 v13.2D, v29.4S, v8.4S
    smlsl2 v6.2D, v21.4S, v8.4S
    smlsl v30.2D, v24.2S, v9.2S
    smlsl v20.2D, v22.2S, v9.2S
    smlsl v6.2D, v21.2S, v8.2S
    add x25, x27, x23
    ldp x19, x22, [x0, #240]
    smsubl x8, w8, w7, x17
    add x27, x16, x4
    smlsl v13.2D, v29.2S, v8.2S
    ldp q8, q21, [x0, #-160]
    ldp q10, q29, [x0, #-192]
    smsubl x2, w6, w7, x2
    smlsl2 v18.2D, v2.4S, v9.4S
    smlsl2 v6.2D, v22.4S, v11.4S
    add v8.2D, v25.2D, v8.2D
    smlsl2 v13.2D, v16.4S, v11.4S
    add x24, x19, x11
    add x6, x22, x20
    addp v9.4S, v0.4S, v3.4S
    add x2, x2, x24
    smlsl2 v12.2D, v15.4S, v11.4S
    add v21.2D, v23.2D, v21.2D
    add v27.2D, v27.2D, v8.2D
    umov w17, v9.s[2]
    umov w11, v9.s[0]
    smlsl v6.2D, v22.2S, v11.2S
    smlsl v12.2D, v2.2S, v11.2S
    smlsl v13.2D, v16.2S, v11.2S
    umov w21, v9.s[3]
    umov w19, v9.s[1]
    add v20.2D, v20.2D, v21.2D
    smsubl x4, w11, w17, x24
    smlsl v8.2D, v0.2S, v7.2S
    smlsl2 v27.2D, v5.4S, v7.4S
    smlsl2 v12.2D, v2.4S, v17.4S
    ldp q2, q28, [x0, #-288]
    smlsl2 v13.2D, v22.4S, v17.4S
    stp q27, q20, [x0, #-64]
    smsubl x24, w11, w21, x6
    stp q12, q6, [x0, #0]
    smlsl v13.2D, v22.2S, v17.2S
    addp v11.4S, v1.4S, v4.4S
    smlsl2 v8.2D, v0.4S, v4.4S
    add v10.2D, v2.2D, v10.2D
    ldp q6, q12, [x0, #-224]
    ext v17.16B, v0.16B, v0.16B, #8
    smsubl x24, w19, w17, x24
    smsubl x7, w28, w7, x15
    add v19.2D, v19.2D, v10.2D
    smlsl v8.2D, v1.2S, v4.2S
    smlsl2 v21.2D, v17.4S, v7.4S
    add v29.2D, v28.2D, v29.2D
    smlsl2 v19.2D, v1.4S, v7.4S
    stp q18, q13, [x0, #-32]
    add x8, x8, x6
    stp x4, x24, [x0, #288]
    ldp q13, q18, [x0, #-320]
    umov w12, v11.s[2]
    smlsl v10.2D, v0.2S, v4.2S
    add v26.2D, v26.2D, v29.2D
    smlsl2 v8.2D, v1.4S, v3.4S
    add v6.2D, v13.2D, v6.2D
    add v12.2D, v18.2D, v12.2D
    smlsl v21.2D, v17.2S, v7.2S
    add x24, x9, x27
    smsubl x6, w11, w12, x25
    smlsl2 v29.2D, v17.4S, v4.4S
    ext v18.16B, v5.16B, v5.16B, #8
    add x4, x7, x25
    ext v13.16B, v1.16B, v1.16B, #8
    add v31.2D, v31.2D, v6.2D
    add v30.2D, v30.2D, v12.2D
    smlsl v8.2D, v5.2S, v3.2S
    smlsl v29.2D, v17.2S, v4.2S
    smlsl2 v10.2D, v0.4S, v3.4S
    addp v14.4S, v5.4S, v7.4S
    umov w14, v11.s[3]
    smsubl x9, w19, w21, x6
    add x10, x10, x1
    smlsl v19.2D, v5.2S, v7.2S
    smlsl2 v31.2D, v0.4S, v7.4S
    smlsl2 v12.2D, v17.4S, v3.4S
    smlsl v6.2D, v0.2S, v3.2S
    smlsl2 v30.2D, v13.4S, v7.4S
    smlsl2 v21.2D, v13.4S, v4.4S
    smlsl2 v29.2D, v13.4S, v3.4S
    smlsl2 v19.2D, v5.4S, v4.4S
    smlsl v10.2D, v1.2S, v3.2S
    umov w20, v14.s[2]
    smsubl x27, w11, w14, x27
    smlsl v31.2D, v1.2S, v7.2S
    smlsl v12.2D, v17.2S, v3.2S
    smlsl v21.2D, v13.2S, v4.2S
    umov w7, v11.s[0]
    smlsl2 v26.2D, v18.4S, v7.4S
    smlsl v30.2D, v13.2S, v7.2S
    smlsl v29.2D, v13.2S, v3.2S
    smlsl v26.2D, v18.2S, v7.2S
    smlsl2 v30.2D, v18.4S, v4.4S
    smsubl x28, w7, w17, x9
    stp q6, q12, [x0, #-224]
    add x5, x5, x13
    smlsl2 v31.2D, v1.4S, v4.4S
    umov w6, v14.s[3]
    stp q10, q29, [x0, #-192]
    smsubl x27, w19, w12, x27
    smlsl2 v21.2D, v18.4S, v3.4S
    stp q19, q26, [x0, #-96]
    smlsl v31.2D, v5.2S, v4.2S
    smsubl x27, w7, w21, x27
    str x10, [x0, #376]
    smsubl x1, w11, w6, x1
    umov w25, v11.s[1]
    smlsl v21.2D, v18.2S, v3.2S
    smlsl v30.2D, v18.2S, v4.2S
    smsubl x23, w19, w20, x1
    smlsl2 v31.2D, v5.4S, v3.4S
    smsubl x15, w7, w6, x8
    smsubl x8, w19, w6, x2
    stp q8, q21, [x0, #-160]
    smsubl x1, w7, w20, x8
    smsubl x27, w25, w17, x27
    smsubl x9, w11, w20, x13
    smsubl x13, w7, w14, x23
    umov w10, v14.s[0]
    stp q31, q30, [x0, #-128]
    umov w26, v14.s[1]
    smsubl x9, w19, w14, x9
    smsubl x16, w7, w12, x9
    smsubl x15, w25, w20, x15
    smsubl x7, w25, w12, x13
    smsubl x11, w25, w21, x16
    stp x28, x27, [x0, #304]
    smsubl x15, w10, w14, x15
    smsubl x9, w25, w14, x1
    smsubl x19, w10, w21, x7
    smsubl x23, w26, w17, x19
    smsubl x19, w26, w6, x5
    smsubl x1, w10, w12, x9
    smsubl x28, w10, w17, x11
    smsubl x15, w26, w12, x15
    smsubl x21, w26, w21, x1
    smsubl x16, w25, w6, x4
    smsubl x2, w10, w6, x24
    smsubl x17, w26, w20, x2
    smsubl x16, w10, w20, x16
    stp x28, x23, [x0, #320]
    stp x21, x15, [x0, #336]
    smsubl x16, w26, w14, x16
    str x19, [x0, #368]
    stp x16, x17, [x0, #352]
    add x3, x3, #144
    add x1, sp, #1472
    add x2, sp, #2192
    add x0, x0, #848
    // Complete the mixed scalar and vector product for this row.
    ldp q3, q4, [x2, #0]
    ldr q11, [x2, #128]
    ldp q0, q1, [x1, #0]
    ldp q7, q8, [x2, #32]
    ldp w4, w5, [x3, #16]
    ldp w10, w11, [x3, #24]
    ldp q12, q13, [x1, #64]
    ldp q14, q15, [x1, #96]
    ext v18.16B, v0.16B, v0.16B, #8
    ext v21.16B, v1.16B, v1.16B, #8
    ldp q9, q10, [x2, #64]
    smull2 v19.2D, v18.4S, v3.4S
    ldp w12, w13, [x3, #40]
    ldp w8, w9, [x3, #8]
    ldp w6, w7, [x3, #32]
    smull v20.2D, v1.2S, v4.2S
    smull x24, w4, w10
    ldr q2, [x1, #128]
    ldp q16, q17, [x2, #96]
    smlal v19.2D, v18.2S, v3.2S
    smull v18.2D, v18.2S, v4.2S
    ldp q5, q6, [x1, #32]
    ldp w1, w2, [x3, #0]
    smlal2 v18.2D, v21.4S, v3.4S
    smull x16, w1, w10
    smull x21, w2, w10
    ext v23.16B, v1.16B, v5.16B, #8
    smull v22.2D, v0.2S, v3.2S
    smlal v20.2D, v21.2S, v7.2S
    smull x26, w5, w13
    ext v28.16B, v4.16B, v4.16B, #8
    smull x15, w1, w9
    ext v27.16B, v4.16B, v7.16B, #8
    smlal2 v18.2D, v1.4S, v4.4S
    smull x27, w6, w13
    sub v28.4S, v28.4S, v7.4S
    smaddl x24, w5, w12, x24
    smull x28, w7, w13
    sub v29.4S, v3.4S, v27.4S
    sub w10, w10, w13
    sub v26.4S, v0.4S, v23.4S
    smaddl x26, w6, w12, x26
    sub v21.4S, v21.4S, v5.4S
    smlal2 v20.2D, v23.4S, v4.4S
    smaddl x26, w7, w11, x26
    smaddl x16, w2, w9, x16
    smaddl x21, w4, w9, x21
    sub w9, w9, w12
    add v30.2D, v19.2D, v20.2D
    smull2 v24.2D, v1.4S, v7.4S
    smlsl2 v20.2D, v21.4S, v28.4S
    add v31.2D, v22.2D, v18.2D
    smaddl x24, w6, w11, x24
    smaddl x15, w2, w8, x15
    smaddl x16, w4, w8, x16
    smull x14, w1, w8
    sub w1, w1, w5
    smlsl2 v18.2D, v26.4S, v28.4S
    smaddl x21, w5, w11, x21
    smlsl v31.2D, v26.2S, v29.2S
    smaddl x27, w7, w12, x27
    add x17, x14, x21
    sub w2, w2, w6
    sub w4, w4, w7
    sub w8, w8, w11
    smlal v24.2D, v5.2S, v7.2S
    smlsl2 v18.2D, v21.4S, v29.4S
    ldp w12, w13, [x3, #88]
    add x20, x16, x26
    smull v25.2D, v0.2S, v4.2S
    smsubl x20, w1, w10, x20
    ext v21.16B, v21.16B, v26.16B, #8
    add x19, x15, x24
    stp q22, q19, [x0, #-320]
    smlal2 v24.2D, v5.4S, v4.4S
    smlal2 v25.2D, v0.4S, v3.4S
    smsubl x20, w4, w8, x20
    smull2 v28.2D, v21.4S, v28.4S
    ldp w6, w5, [x3, #80]
    smsubl x17, w1, w8, x17
    ext v29.16B, v29.16B, v29.16B, #8
    smsubl x19, w1, w9, x19
    smsubl x24, w4, w10, x24
    smsubl x21, w2, w10, x21
    smlsl v30.2D, v26.2S, v29.2S
    smlal v25.2D, v1.2S, v3.2S
    sub v28.2D, v24.2D, v28.2D
    smsubl x19, w2, w8, x19
    smsubl x20, w2, w9, x20
    stp x14, x15, [x0, #240]
    ldp w10, w11, [x3, #72]
    ldp w1, w2, [x3, #48]
    smsubl x21, w4, w9, x21
    smlsl2 v30.2D, v26.4S, v29.4S
    add v28.2D, v25.2D, v28.2D
    ext v29.16B, v29.16B, v29.16B, #8
    stp q25, q31, [x0, #-288]
    ext v31.16B, v6.16B, v6.16B, #8
    smlsl v28.2D, v21.2S, v29.2S
    ldp w8, w9, [x3, #56]
    ldp w4, w7, [x3, #64]
    stp x16, x17, [x0, #256]
    smull x22, w6, w13
    stp x19, x20, [x0, #272]
    smull x16, w1, w10
    smull2 v23.2D, v23.4S, v7.4S
    smull x15, w2, w10
    smlsl2 v28.2D, v26.4S, v29.4S
    smaddl x25, w5, w12, x22
    smaddl x19, w2, w9, x16
    smaddl x28, w1, w9, x28
    smlal2 v23.2D, v5.4S, v27.4S
    smull2 v29.2D, v5.4S, v7.4S
    stp q30, q28, [x0, #-256]
    ext v28.16B, v6.16B, v12.16B, #8
    smaddl x27, w1, w8, x27
    smull x22, w4, w10
    smull v22.2D, v6.2S, v9.2S
    smull x14, w7, w13
    smlal2 v29.2D, v31.4S, v8.4S
    smlal v29.2D, v31.2S, v8.2S
    smull v31.2D, v31.2S, v9.2S
    smlal2 v22.2D, v6.4S, v8.4S
    smaddl x28, w2, w8, x28
    smaddl x15, w4, w9, x15
    sub w1, w1, w7
    smaddl x17, w6, w12, x14
    sub w9, w9, w12
    smlal v23.2D, v6.2S, v8.2S
    smaddl x17, w5, w11, x17
    smaddl x20, w4, w8, x19
    ext v27.16B, v9.16B, v10.16B, #8
    add v18.2D, v18.2D, v23.2D
    smlal2 v31.2D, v28.4S, v8.4S
    smlal v22.2D, v12.2S, v8.2S
    sub v25.4S, v8.4S, v27.4S
    add x21, x21, x27
    smaddl x15, w7, w11, x15
    smull x23, w5, w13
    add x16, x20, x17
    smull v30.2D, v12.2S, v9.2S
    smull2 v19.2D, v12.4S, v10.4S
    sub w2, w2, w6
    sub w10, w10, w13
    ext v26.16B, v12.16B, v13.16B, #8
    smlal2 v31.2D, v12.4S, v9.4S
    smsubl x13, w2, w9, x16
    add v24.2D, v24.2D, v22.2D
    smaddl x7, w7, w12, x22
    sub w4, w4, w5
    smlal v19.2D, v13.2S, v10.2S
    add x24, x24, x28
    sub w8, w8, w11
    add x26, x26, x20
    smaddl x6, w6, w11, x7
    sub v21.4S, v6.4S, v26.4S
    smsubl x5, w4, w8, x13
    smlal v30.2D, v26.2S, v10.2S
    add v23.2D, v23.2D, v31.2D
    stp x21, x24, [x0, #288]
    add v20.2D, v20.2D, v29.2D
    ldp w21, w11, [x3, #120]
    smlal2 v19.2D, v13.4S, v9.4S
    ldp w19, w13, [x3, #136]
    ldp w20, w12, [x3, #112]
    ldp w14, w16, [x3, #128]
    sub v28.4S, v28.4S, v13.4S
    smsubl x5, w1, w10, x5
    smlsl v23.2D, v21.2S, v25.2S
    add v22.2D, v22.2D, v19.2D
    smlal2 v30.2D, v26.4S, v9.4S
    stp q18, q20, [x0, #-224]
    ext v18.16B, v9.16B, v9.16B, #8
    add x27, x27, x15
    add x28, x28, x6
    smlsl2 v22.2D, v21.4S, v25.4S
    smsubl x27, w1, w8, x27
    stp q24, q23, [x0, #-192]
    ext v23.16B, v28.16B, v21.16B, #8
    add v29.2D, v29.2D, v30.2D
    sub v18.4S, v18.4S, v10.4S
    smlsl v22.2D, v23.2S, v25.2S
    smlsl2 v29.2D, v23.4S, v25.4S
    smlsl2 v31.2D, v28.4S, v25.4S
    smsubl x15, w4, w9, x15
    smsubl x28, w1, w9, x28
    smsubl x1, w4, w10, x6
    smsubl x15, w2, w10, x15
    smull v20.2D, v14.2S, v17.2S
    stp x26, x27, [x0, #304]
    smlsl2 v30.2D, v28.4S, v18.4S
    smsubl x28, w2, w8, x28
    smlsl2 v22.2D, v23.4S, v18.4S
    smlsl2 v31.2D, v21.4S, v18.4S
    ext v18.16B, v14.16B, v15.16B, #8
    ldp w24, w7, [x3, #96]
    sub w8, w21, w13
    smull x6, w20, w21
    smlsl v29.2D, v28.2S, v25.2S
    smull2 v26.2D, v26.4S, v10.4S
    smlal2 v20.2D, v14.4S, v16.4S
    sub w10, w24, w12
    stp q29, q22, [x0, #-160]
    ext v29.16B, v16.16B, v17.16B, #8
    smlal2 v26.2D, v13.4S, v27.4S
    smull2 v25.2D, v18.4S, v29.4S
    smull2 v27.2D, v13.4S, v10.4S
    ext v28.16B, v15.16B, v2.16B, #8
    smull x27, w12, w13
    ldp w26, w9, [x3, #104]
    smull x22, w24, w21
    stp x28, x5, [x0, #320]
    smull2 v22.2D, v15.4S, v11.4S
    ext v21.16B, v17.16B, v11.16B, #8
    smull2 v23.2D, v14.4S, v29.4S
    smlal v26.2D, v14.2S, v16.2S
    smaddl x4, w24, w26, x25
    smaddl x2, w24, w9, x23
    smull x24, w7, w21
    smlal2 v22.2D, v28.4S, v21.4S
    smlal2 v25.2D, v15.4S, v21.4S
    smlal v27.2D, v14.2S, v29.2S
    smaddl x27, w14, w19, x27
    sub w25, w26, w11
    smlal v20.2D, v15.2S, v16.2S
    add v31.2D, v31.2D, v26.2D
    smaddl x5, w7, w9, x22
    smaddl x24, w20, w9, x24
    smaddl x21, w20, w26, x5
    smaddl x24, w12, w11, x24
    add x15, x15, x4
    smull2 v24.2D, v28.4S, v11.4S
    smlal2 v23.2D, v18.4S, v16.4S
    smlal2 v25.2D, v28.4S, v17.4S
    smlal2 v22.2D, v2.4S, v17.4S
    smaddl x23, w7, w26, x2
    smlal v27.2D, v18.2S, v16.2S
    add v19.2D, v19.2D, v20.2D
    sub v28.4S, v14.4S, v28.4S
    smaddl x27, w16, w11, x27
    add v20.2D, v20.2D, v22.2D
    smlal2 v24.2D, v2.4S, v21.4S
    sub v21.4S, v16.4S, v21.4S
    sub w9, w9, w19
    add x4, x4, x24
    add x17, x17, x21
    smlal2 v23.2D, v15.4S, v17.4S
    smsubl x22, w10, w25, x4
    sub v29.4S, v29.4S, v11.4S
    smull x28, w14, w13
    sub v18.4S, v18.4S, v2.4S
    sub v3.4S, v3.4S, v8.4S
    sub w4, w20, w16
    add v26.2D, v26.2D, v23.2D
    add v30.2D, v30.2D, v27.2D
    add v27.2D, v27.2D, v25.2D
    add x21, x21, x27
    sub w2, w7, w14
    smaddl x28, w16, w19, x28
    add v23.2D, v23.2D, v24.2D
    smaddl x26, w12, w19, x6
    smaddl x26, w14, w11, x26
    smlsl2 v20.2D, v28.4S, v21.4S
    smlsl2 v23.2D, v18.4S, v21.4S
    sub v8.4S, v8.4S, v16.4S
    smull2 v16.2D, v2.4S, v11.4S
    smlsl v27.2D, v28.2S, v29.2S
    smsubl x21, w2, w9, x21
    sub v17.4S, v9.4S, v17.4S
    stp x27, x28, [x0, #496]
    add x24, x24, x28
    smull x6, w16, w13
    smsubl x21, w4, w25, x21
    smlsl v26.2D, v28.2S, v21.2S
    ext v21.16B, v29.16B, v21.16B, #8
    add x20, x22, x28
    sub v14.4S, v6.4S, v14.4S
    sub v15.4S, v12.4S, v15.4S
    smlsl2 v20.2D, v18.4S, v21.4S
    sub v2.4S, v13.4S, v2.4S
    smsubl x21, w10, w8, x21
    add x28, x23, x26
    smsubl x14, w10, w9, x28
    add v25.2D, v25.2D, v16.2D
    sub v5.4S, v5.4S, v13.4S
    addp v13.4S, v14.4S, v8.4S
    smlsl2 v27.2D, v28.4S, v21.4S
    add x26, x26, x6
    smsubl x10, w2, w25, x14
    sub v11.4S, v10.4S, v11.4S
    smlsl v20.2D, v28.2S, v21.2S
    smsubl x24, w4, w9, x24
    add x1, x1, x23
    addp v21.4S, v15.4S, v17.4S
    smsubl x26, w4, w8, x26
    ldp x4, x23, [x0, #320]
    smlsl2 v23.2D, v28.4S, v29.4S
    str x6, [x0, #512]
    smlsl2 v25.2D, v18.4S, v29.4S
    sub v7.4S, v7.4S, v10.4S
    str q16, [x0, #224]
    stp q13, q21, [x0, #-32]
    add x14, x10, x6
    ldp w19, w6, [x0, #-32]
    sub v4.4S, v4.4S, v9.4S
    ldp q9, q10, [x0, #-160]
    sub v0.4S, v0.4S, v6.4S
    sub v1.4S, v1.4S, v12.4S
    addp v13.4S, v2.4S, v11.4S
    add x4, x4, x14
    stp x10, x21, [x0, #368]
    add v16.2D, v27.2D, v16.2D
    str q13, [x0, #0]
    ldp w12, w13, [x0, #8]
    ldp q18, q13, [x0, #-224]
    stp q22, q24, [x0, #192]
    add v22.2D, v19.2D, v22.2D
    add v9.2D, v9.2D, v16.2D
    add v24.2D, v26.2D, v24.2D
    smsubl x24, w2, w8, x24
    stp q23, q25, [x0, #160]
    ldp q12, q6, [x0, #-192]
    add v23.2D, v31.2D, v23.2D
    smsubl x28, w19, w12, x4
    smlsl v9.2D, v14.2S, v11.2S
    str x21, [x0, #472]
    add v18.2D, v18.2D, v23.2D
    add x21, x21, x23
    add v25.2D, v30.2D, v25.2D
    ext v29.16B, v14.16B, v14.16B, #8
    add x5, x17, x27
    add x16, x1, x26
    stp x24, x26, [x0, #480]
    ldp x23, x4, [x0, #304]
    add v10.2D, v20.2D, v10.2D
    add v12.2D, v12.2D, v22.2D
    smlsl2 v23.2D, v14.4S, v11.4S
    ldp x8, x26, [x0, #288]
    stp x15, x1, [x0, #336]
    smlsl2 v9.2D, v14.4S, v17.4S
    ldp w27, w7, [x0, #0]
    add x15, x15, x24
    add x25, x4, x20
    smlsl2 v22.2D, v15.4S, v11.4S
    ldp w1, w2, [x0, #-16]
    smlsl2 v10.2D, v29.4S, v11.4S
    add v13.2D, v13.2D, v25.2D
    add v6.2D, v6.2D, v24.2D
    smlsl v23.2D, v15.2S, v11.2S
    smlsl v9.2D, v15.2S, v17.2S
    ext v21.16B, v15.16B, v15.16B, #8
    ext v28.16B, v2.16B, v2.16B, #8
    add x26, x26, x16
    smsubl x16, w1, w13, x16
    add x24, x8, x15
    smsubl x20, w27, w13, x20
    smlsl v22.2D, v2.2S, v11.2S
    smsubl x8, w7, w13, x14
    smlsl v10.2D, v29.2S, v11.2S
    smlsl2 v24.2D, v28.4S, v11.4S
    smlsl2 v23.2D, v15.4S, v17.4S
    smlsl2 v25.2D, v21.4S, v11.4S
    smlsl2 v10.2D, v21.4S, v17.4S
    smsubl x20, w7, w12, x20
    smsubl x21, w19, w13, x21
    smlsl2 v22.2D, v2.4S, v17.4S
    smsubl x15, w6, w13, x15
    smsubl x13, w2, w13, x5
    smlsl2 v9.2D, v15.4S, v8.4S
    smlsl v24.2D, v28.2S, v11.2S
    smlsl2 v16.2D, v2.4S, v11.4S
    smlsl v23.2D, v2.2S, v17.2S
    smlsl v25.2D, v21.2S, v11.2S
    smlsl v12.2D, v14.2S, v17.2S
    smlsl v10.2D, v21.2S, v17.2S
    ldp w10, w11, [x0, #-8]
    stp x20, x8, [x0, #456]
    ldp w9, w14, [x0, #-24]
    smsubl x15, w1, w12, x15
    smsubl x16, w2, w12, x16
    add v11.4S, v7.4S, v11.4S
    smsubl x21, w6, w12, x21
    smlsl2 v6.2D, v29.4S, v17.4S
    smlsl v9.2D, v2.2S, v8.2S
    smsubl x8, w27, w12, x13
    add x5, x23, x5
    smlsl2 v12.2D, v14.4S, v8.4S
    smlsl2 v10.2D, v28.4S, v8.4S
    smsubl x24, w19, w9, x24
    smlsl2 v23.2D, v2.4S, v8.4S
    add v2.4S, v5.4S, v2.4S
    smsubl x21, w1, w11, x21
    smlsl2 v25.2D, v28.4S, v17.4S
    smlsl v6.2D, v29.2S, v17.2S
    smsubl x26, w19, w14, x26
    smlsl2 v9.2D, v2.4S, v11.4S
    smlsl v25.2D, v28.2S, v17.2S
    smlsl v10.2D, v28.2S, v8.2S
    smlsl v18.2D, v14.2S, v8.2S
    add v17.4S, v4.4S, v17.4S
    smsubl x12, w19, w11, x25
    smsubl x19, w19, w10, x5
    smsubl x21, w2, w10, x21
    str q9, [x0, #32]
    smsubl x15, w2, w11, x15
    add v9.4S, v3.4S, v8.4S
    smlsl v12.2D, v15.2S, v8.2S
    add v14.4S, v0.4S, v14.4S
    smsubl x15, w27, w10, x15
    add v15.4S, v1.4S, v15.4S
    stp q10, q23, [x0, #48]
    addp v10.4S, v14.4S, v9.4S
    smsubl x28, w6, w11, x28
    smsubl x16, w27, w11, x16
    smsubl x16, w7, w10, x16
    smsubl x28, w1, w10, x28
    smsubl x21, w27, w14, x21
    addp v23.4S, v15.4S, v17.4S
    smsubl x12, w6, w10, x12
    smsubl x21, w7, w9, x21
    smsubl x26, w6, w9, x26
    smsubl x15, w7, w14, x15
    stp q10, q23, [x0, #-80]
    addp v10.4S, v2.4S, v11.4S
    smsubl x20, w6, w14, x19
    smsubl x10, w1, w9, x20
    smsubl x19, w2, w14, x28
    smsubl x27, w27, w9, x19
    smsubl x1, w1, w14, x12
    str q10, [x0, #-48]
    ldp w5, w13, [x0, #-40]
    smsubl x1, w2, w9, x1
    ldp w28, w9, [x0, #-64]
    stp q24, q16, [x0, #112]
    stp x21, x15, [x0, #424]
    ldp w15, w20, [x0, #-48]
    smsubl x6, w7, w11, x8
    smsubl x26, w28, w13, x26
    stp x16, x6, [x0, #440]
    smsubl x27, w20, w13, x27
    smsubl x10, w9, w13, x10
    ldp x16, x14, [x0, #368]
    ldp w6, w8, [x0, #-80]
    smsubl x24, w8, w13, x24
    str x27, [x0, #416]
    smsubl x27, w15, w5, x10
    smsubl x10, w6, w5, x16
    smsubl x16, w6, w13, x14
    ext v24.16B, v14.16B, v14.16B, #8
    ldp w11, w12, [x0, #-56]
    str q20, [x0, #144]
    smsubl x14, w15, w13, x1
    smsubl x16, w8, w5, x16
    smsubl x24, w28, w5, x24
    smsubl x26, w9, w5, x26
    smsubl x26, w15, w12, x26
    smsubl x10, w8, w12, x10
    smsubl x27, w20, w12, x27
    smsubl x24, w9, w12, x24
    smlsl2 v18.2D, v14.4S, v11.4S
    smlsl2 v20.2D, v24.4S, v11.4S
    ldp w7, w25, [x0, #-72]
    smlsl v27.2D, v14.2S, v11.2S
    smsubl x24, w15, w11, x24
    smsubl x22, w6, w12, x22
    smsubl x12, w28, w12, x16
    ext v16.16B, v15.16B, v15.16B, #8
    smsubl x26, w20, w11, x26
    smsubl x21, w8, w11, x22
    smsubl x17, w6, w11, x17
    smsubl x24, w20, w25, x24
    stp q25, q22, [x0, #80]
    ldp q25, q23, [x0, #-256]
    smlsl2 v26.2D, v24.4S, v17.4S
    smlsl2 v27.2D, v14.4S, v17.4S
    smlsl v20.2D, v24.2S, v11.2S
    smsubl x16, w20, w5, x14
    smsubl x5, w28, w11, x10
    smlsl v18.2D, v15.2S, v11.2S
    smsubl x5, w9, w25, x5
    smlsl2 v20.2D, v16.4S, v17.4S
    smlsl v27.2D, v15.2S, v17.2S
    ext v22.16B, v2.16B, v2.16B, #8
    stp x24, x26, [x0, #384]
    ldp x2, x19, [x0, #336]
    ldp x13, x1, [x0, #272]
    smsubl x10, w9, w11, x12
    ldp x11, x22, [x0, #320]
    smsubl x5, w15, w7, x5
    smlsl v19.2D, v14.2S, v17.2S
    smsubl x26, w15, w25, x10
    smlsl v26.2D, v24.2S, v17.2S
    smlsl v20.2D, v16.2S, v17.2S
    smlsl2 v19.2D, v14.4S, v9.4S
    stp x27, x16, [x0, #400]
    smsubl x15, w8, w25, x17
    add x1, x1, x22
    smsubl x10, w20, w7, x26
    add x13, x13, x11
    ldp x11, x20, [x0, #288]
    smlsl2 v18.2D, v15.4S, v17.4S
    smlsl v31.2D, v14.2S, v9.2S
    smlsl2 v27.2D, v15.4S, v9.4S
    smlsl2 v26.2D, v16.4S, v9.4S
    smlsl v18.2D, v2.2S, v17.2S
    smlsl2 v20.2D, v22.4S, v9.4S
    ldp x27, x16, [x0, #256]
    smsubl x17, w6, w25, x19
    smsubl x24, w28, w25, x21
    smlsl2 v30.2D, v24.4S, v9.4S
    smlsl v26.2D, v16.2S, v9.2S
    smlsl v19.2D, v15.2S, v9.2S
    smsubl x9, w9, w7, x24
    smlsl v27.2D, v2.2S, v9.2S
    smlsl2 v13.2D, v29.4S, v8.4S
    smlsl2 v6.2D, v21.4S, v8.4S
    smlsl v30.2D, v24.2S, v9.2S
    smlsl v20.2D, v22.2S, v9.2S
    smlsl v6.2D, v21.2S, v8.2S
    add x25, x27, x23
    ldp x19, x22, [x0, #240]
    smsubl x8, w8, w7, x17
    add x27, x16, x4
    smlsl v13.2D, v29.2S, v8.2S
    ldp q8, q21, [x0, #-160]
    ldp q10, q29, [x0, #-192]
    smsubl x2, w6, w7, x2
    smlsl2 v18.2D, v2.4S, v9.4S
    smlsl2 v6.2D, v22.4S, v11.4S
    add v8.2D, v25.2D, v8.2D
    smlsl2 v13.2D, v16.4S, v11.4S
    add x24, x19, x11
    add x6, x22, x20
    addp v9.4S, v0.4S, v3.4S
    add x2, x2, x24
    smlsl2 v12.2D, v15.4S, v11.4S
    add v21.2D, v23.2D, v21.2D
    add v27.2D, v27.2D, v8.2D
    umov w17, v9.s[2]
    umov w11, v9.s[0]
    smlsl v6.2D, v22.2S, v11.2S
    smlsl v12.2D, v2.2S, v11.2S
    smlsl v13.2D, v16.2S, v11.2S
    umov w21, v9.s[3]
    umov w19, v9.s[1]
    add v20.2D, v20.2D, v21.2D
    smsubl x4, w11, w17, x24
    smlsl v8.2D, v0.2S, v7.2S
    smlsl2 v27.2D, v5.4S, v7.4S
    smlsl2 v12.2D, v2.4S, v17.4S
    ldp q2, q28, [x0, #-288]
    smlsl2 v13.2D, v22.4S, v17.4S
    stp q27, q20, [x0, #-64]
    smsubl x24, w11, w21, x6
    stp q12, q6, [x0, #0]
    smlsl v13.2D, v22.2S, v17.2S
    addp v11.4S, v1.4S, v4.4S
    smlsl2 v8.2D, v0.4S, v4.4S
    add v10.2D, v2.2D, v10.2D
    ldp q6, q12, [x0, #-224]
    ext v17.16B, v0.16B, v0.16B, #8
    smsubl x24, w19, w17, x24
    smsubl x7, w28, w7, x15
    add v19.2D, v19.2D, v10.2D
    smlsl v8.2D, v1.2S, v4.2S
    smlsl2 v21.2D, v17.4S, v7.4S
    add v29.2D, v28.2D, v29.2D
    smlsl2 v19.2D, v1.4S, v7.4S
    stp q18, q13, [x0, #-32]
    add x8, x8, x6
    stp x4, x24, [x0, #288]
    ldp q13, q18, [x0, #-320]
    umov w12, v11.s[2]
    smlsl v10.2D, v0.2S, v4.2S
    add v26.2D, v26.2D, v29.2D
    smlsl2 v8.2D, v1.4S, v3.4S
    add v6.2D, v13.2D, v6.2D
    add v12.2D, v18.2D, v12.2D
    smlsl v21.2D, v17.2S, v7.2S
    add x24, x9, x27
    smsubl x6, w11, w12, x25
    smlsl2 v29.2D, v17.4S, v4.4S
    ext v18.16B, v5.16B, v5.16B, #8
    add x4, x7, x25
    ext v13.16B, v1.16B, v1.16B, #8
    add v31.2D, v31.2D, v6.2D
    add v30.2D, v30.2D, v12.2D
    smlsl v8.2D, v5.2S, v3.2S
    smlsl v29.2D, v17.2S, v4.2S
    smlsl2 v10.2D, v0.4S, v3.4S
    addp v14.4S, v5.4S, v7.4S
    umov w14, v11.s[3]
    smsubl x9, w19, w21, x6
    add x10, x10, x1
    smlsl v19.2D, v5.2S, v7.2S
    smlsl2 v31.2D, v0.4S, v7.4S
    smlsl2 v12.2D, v17.4S, v3.4S
    smlsl v6.2D, v0.2S, v3.2S
    smlsl2 v30.2D, v13.4S, v7.4S
    smlsl2 v21.2D, v13.4S, v4.4S
    smlsl2 v29.2D, v13.4S, v3.4S
    smlsl2 v19.2D, v5.4S, v4.4S
    smlsl v10.2D, v1.2S, v3.2S
    umov w20, v14.s[2]
    smsubl x27, w11, w14, x27
    smlsl v31.2D, v1.2S, v7.2S
    smlsl v12.2D, v17.2S, v3.2S
    smlsl v21.2D, v13.2S, v4.2S
    umov w7, v11.s[0]
    smlsl2 v26.2D, v18.4S, v7.4S
    smlsl v30.2D, v13.2S, v7.2S
    smlsl v29.2D, v13.2S, v3.2S
    smlsl v26.2D, v18.2S, v7.2S
    smlsl2 v30.2D, v18.4S, v4.4S
    smsubl x28, w7, w17, x9
    stp q6, q12, [x0, #-224]
    add x5, x5, x13
    smlsl2 v31.2D, v1.4S, v4.4S
    umov w6, v14.s[3]
    stp q10, q29, [x0, #-192]
    smsubl x27, w19, w12, x27
    smlsl2 v21.2D, v18.4S, v3.4S
    stp q19, q26, [x0, #-96]
    smlsl v31.2D, v5.2S, v4.2S
    smsubl x27, w7, w21, x27
    str x10, [x0, #376]
    smsubl x1, w11, w6, x1
    umov w25, v11.s[1]
    smlsl v21.2D, v18.2S, v3.2S
    smlsl v30.2D, v18.2S, v4.2S
    smsubl x23, w19, w20, x1
    smlsl2 v31.2D, v5.4S, v3.4S
    smsubl x15, w7, w6, x8
    smsubl x8, w19, w6, x2
    stp q8, q21, [x0, #-160]
    smsubl x1, w7, w20, x8
    smsubl x27, w25, w17, x27
    smsubl x9, w11, w20, x13
    smsubl x13, w7, w14, x23
    umov w10, v14.s[0]
    stp q31, q30, [x0, #-128]
    umov w26, v14.s[1]
    smsubl x9, w19, w14, x9
    smsubl x16, w7, w12, x9
    smsubl x15, w25, w20, x15
    smsubl x7, w25, w12, x13
    smsubl x11, w25, w21, x16
    stp x28, x27, [x0, #304]
    smsubl x15, w10, w14, x15
    smsubl x9, w25, w14, x1
    smsubl x19, w10, w21, x7
    smsubl x23, w26, w17, x19
    smsubl x19, w26, w6, x5
    smsubl x1, w10, w12, x9
    smsubl x28, w10, w17, x11
    smsubl x15, w26, w12, x15
    smsubl x21, w26, w21, x1
    smsubl x16, w25, w6, x4
    smsubl x2, w10, w6, x24
    smsubl x17, w26, w20, x2
    smsubl x16, w10, w20, x16
    stp x28, x23, [x0, #320]
    stp x21, x15, [x0, #336]
    smsubl x16, w26, w14, x16
    str x19, [x0, #368]
    stp x16, x17, [x0, #352]
    add x3, x3, #144
    add x1, sp, #1616
    add x2, sp, #2336
    add x0, x0, #848
    // Complete the mixed scalar and vector product for this row.
    ldp q3, q4, [x2, #0]
    ldr q11, [x2, #128]
    ldp q0, q1, [x1, #0]
    ldp q7, q8, [x2, #32]
    ldp w4, w5, [x3, #16]
    ldp w10, w11, [x3, #24]
    ldp q12, q13, [x1, #64]
    ldp q14, q15, [x1, #96]
    ext v18.16B, v0.16B, v0.16B, #8
    ext v21.16B, v1.16B, v1.16B, #8
    ldp q9, q10, [x2, #64]
    smull2 v19.2D, v18.4S, v3.4S
    ldp w12, w13, [x3, #40]
    ldp w8, w9, [x3, #8]
    ldp w6, w7, [x3, #32]
    smull v20.2D, v1.2S, v4.2S
    smull x24, w4, w10
    ldr q2, [x1, #128]
    ldp q16, q17, [x2, #96]
    smlal v19.2D, v18.2S, v3.2S
    smull v18.2D, v18.2S, v4.2S
    ldp q5, q6, [x1, #32]
    ldp w1, w2, [x3, #0]
    smlal2 v18.2D, v21.4S, v3.4S
    smull x16, w1, w10
    smull x21, w2, w10
    ext v23.16B, v1.16B, v5.16B, #8
    smull v22.2D, v0.2S, v3.2S
    smlal v20.2D, v21.2S, v7.2S
    smull x26, w5, w13
    ext v28.16B, v4.16B, v4.16B, #8
    smull x15, w1, w9
    ext v27.16B, v4.16B, v7.16B, #8
    smlal2 v18.2D, v1.4S, v4.4S
    smull x27, w6, w13
    sub v28.4S, v28.4S, v7.4S
    smaddl x24, w5, w12, x24
    smull x28, w7, w13
    sub v29.4S, v3.4S, v27.4S
    sub w10, w10, w13
    sub v26.4S, v0.4S, v23.4S
    smaddl x26, w6, w12, x26
    sub v21.4S, v21.4S, v5.4S
    smlal2 v20.2D, v23.4S, v4.4S
    smaddl x26, w7, w11, x26
    smaddl x16, w2, w9, x16
    smaddl x21, w4, w9, x21
    sub w9, w9, w12
    add v30.2D, v19.2D, v20.2D
    smull2 v24.2D, v1.4S, v7.4S
    smlsl2 v20.2D, v21.4S, v28.4S
    add v31.2D, v22.2D, v18.2D
    smaddl x24, w6, w11, x24
    smaddl x15, w2, w8, x15
    smaddl x16, w4, w8, x16
    smull x14, w1, w8
    sub w1, w1, w5
    smlsl2 v18.2D, v26.4S, v28.4S
    smaddl x21, w5, w11, x21
    smlsl v31.2D, v26.2S, v29.2S
    smaddl x27, w7, w12, x27
    add x17, x14, x21
    sub w2, w2, w6
    sub w4, w4, w7
    sub w8, w8, w11
    smlal v24.2D, v5.2S, v7.2S
    smlsl2 v18.2D, v21.4S, v29.4S
    ldp w12, w13, [x3, #88]
    add x20, x16, x26
    smull v25.2D, v0.2S, v4.2S
    smsubl x20, w1, w10, x20
    ext v21.16B, v21.16B, v26.16B, #8
    add x19, x15, x24
    stp q22, q19, [x0, #-320]
    smlal2 v24.2D, v5.4S, v4.4S
    smlal2 v25.2D, v0.4S, v3.4S
    smsubl x20, w4, w8, x20
    smull2 v28.2D, v21.4S, v28.4S
    ldp w6, w5, [x3, #80]
    smsubl x17, w1, w8, x17
    ext v29.16B, v29.16B, v29.16B, #8
    smsubl x19, w1, w9, x19
    smsubl x24, w4, w10, x24
    smsubl x21, w2, w10, x21
    smlsl v30.2D, v26.2S, v29.2S
    smlal v25.2D, v1.2S, v3.2S
    sub v28.2D, v24.2D, v28.2D
    smsubl x19, w2, w8, x19
    smsubl x20, w2, w9, x20
    stp x14, x15, [x0, #240]
    ldp w10, w11, [x3, #72]
    ldp w1, w2, [x3, #48]
    smsubl x21, w4, w9, x21
    smlsl2 v30.2D, v26.4S, v29.4S
    add v28.2D, v25.2D, v28.2D
    ext v29.16B, v29.16B, v29.16B, #8
    stp q25, q31, [x0, #-288]
    ext v31.16B, v6.16B, v6.16B, #8
    smlsl v28.2D, v21.2S, v29.2S
    ldp w8, w9, [x3, #56]
    ldp w4, w7, [x3, #64]
    stp x16, x17, [x0, #256]
    smull x22, w6, w13
    stp x19, x20, [x0, #272]
    smull x16, w1, w10
    smull2 v23.2D, v23.4S, v7.4S
    smull x15, w2, w10
    smlsl2 v28.2D, v26.4S, v29.4S
    smaddl x25, w5, w12, x22
    smaddl x19, w2, w9, x16
    smaddl x28, w1, w9, x28
    smlal2 v23.2D, v5.4S, v27.4S
    smull2 v29.2D, v5.4S, v7.4S
    stp q30, q28, [x0, #-256]
    ext v28.16B, v6.16B, v12.16B, #8
    smaddl x27, w1, w8, x27
    smull x22, w4, w10
    smull v22.2D, v6.2S, v9.2S
    smull x14, w7, w13
    smlal2 v29.2D, v31.4S, v8.4S
    smlal v29.2D, v31.2S, v8.2S
    smull v31.2D, v31.2S, v9.2S
    smlal2 v22.2D, v6.4S, v8.4S
    smaddl x28, w2, w8, x28
    smaddl x15, w4, w9, x15
    sub w1, w1, w7
    smaddl x17, w6, w12, x14
    sub w9, w9, w12
    smlal v23.2D, v6.2S, v8.2S
    smaddl x17, w5, w11, x17
    smaddl x20, w4, w8, x19
    ext v27.16B, v9.16B, v10.16B, #8
    add v18.2D, v18.2D, v23.2D
    smlal2 v31.2D, v28.4S, v8.4S
    smlal v22.2D, v12.2S, v8.2S
    sub v25.4S, v8.4S, v27.4S
    add x21, x21, x27
    smaddl x15, w7, w11, x15
    smull x23, w5, w13
    add x16, x20, x17
    smull v30.2D, v12.2S, v9.2S
    smull2 v19.2D, v12.4S, v10.4S
    sub w2, w2, w6
    sub w10, w10, w13
    ext v26.16B, v12.16B, v13.16B, #8
    smlal2 v31.2D, v12.4S, v9.4S
    smsubl x13, w2, w9, x16
    add v24.2D, v24.2D, v22.2D
    smaddl x7, w7, w12, x22
    sub w4, w4, w5
    smlal v19.2D, v13.2S, v10.2S
    add x24, x24, x28
    sub w8, w8, w11
    add x26, x26, x20
    smaddl x6, w6, w11, x7
    sub v21.4S, v6.4S, v26.4S
    smsubl x5, w4, w8, x13
    smlal v30.2D, v26.2S, v10.2S
    add v23.2D, v23.2D, v31.2D
    stp x21, x24, [x0, #288]
    add v20.2D, v20.2D, v29.2D
    ldp w21, w11, [x3, #120]
    smlal2 v19.2D, v13.4S, v9.4S
    ldp w19, w13, [x3, #136]
    ldp w20, w12, [x3, #112]
    ldp w14, w16, [x3, #128]
    sub v28.4S, v28.4S, v13.4S
    smsubl x5, w1, w10, x5
    smlsl v23.2D, v21.2S, v25.2S
    add v22.2D, v22.2D, v19.2D
    smlal2 v30.2D, v26.4S, v9.4S
    stp q18, q20, [x0, #-224]
    ext v18.16B, v9.16B, v9.16B, #8
    add x27, x27, x15
    add x28, x28, x6
    smlsl2 v22.2D, v21.4S, v25.4S
    smsubl x27, w1, w8, x27
    stp q24, q23, [x0, #-192]
    ext v23.16B, v28.16B, v21.16B, #8
    add v29.2D, v29.2D, v30.2D
    sub v18.4S, v18.4S, v10.4S
    smlsl v22.2D, v23.2S, v25.2S
    smlsl2 v29.2D, v23.4S, v25.4S
    smlsl2 v31.2D, v28.4S, v25.4S
    smsubl x15, w4, w9, x15
    smsubl x28, w1, w9, x28
    smsubl x1, w4, w10, x6
    smsubl x15, w2, w10, x15
    smull v20.2D, v14.2S, v17.2S
    stp x26, x27, [x0, #304]
    smlsl2 v30.2D, v28.4S, v18.4S
    smsubl x28, w2, w8, x28
    smlsl2 v22.2D, v23.4S, v18.4S
    smlsl2 v31.2D, v21.4S, v18.4S
    ext v18.16B, v14.16B, v15.16B, #8
    ldp w24, w7, [x3, #96]
    sub w8, w21, w13
    smull x6, w20, w21
    smlsl v29.2D, v28.2S, v25.2S
    smull2 v26.2D, v26.4S, v10.4S
    smlal2 v20.2D, v14.4S, v16.4S
    sub w10, w24, w12
    stp q29, q22, [x0, #-160]
    ext v29.16B, v16.16B, v17.16B, #8
    smlal2 v26.2D, v13.4S, v27.4S
    smull2 v25.2D, v18.4S, v29.4S
    smull2 v27.2D, v13.4S, v10.4S
    ext v28.16B, v15.16B, v2.16B, #8
    smull x27, w12, w13
    ldp w26, w9, [x3, #104]
    smull x22, w24, w21
    stp x28, x5, [x0, #320]
    smull2 v22.2D, v15.4S, v11.4S
    ext v21.16B, v17.16B, v11.16B, #8
    smull2 v23.2D, v14.4S, v29.4S
    smlal v26.2D, v14.2S, v16.2S
    smaddl x4, w24, w26, x25
    smaddl x2, w24, w9, x23
    smull x24, w7, w21
    smlal2 v22.2D, v28.4S, v21.4S
    smlal2 v25.2D, v15.4S, v21.4S
    smlal v27.2D, v14.2S, v29.2S
    smaddl x27, w14, w19, x27
    sub w25, w26, w11
    smlal v20.2D, v15.2S, v16.2S
    add v31.2D, v31.2D, v26.2D
    smaddl x5, w7, w9, x22
    smaddl x24, w20, w9, x24
    smaddl x21, w20, w26, x5
    smaddl x24, w12, w11, x24
    add x15, x15, x4
    smull2 v24.2D, v28.4S, v11.4S
    smlal2 v23.2D, v18.4S, v16.4S
    smlal2 v25.2D, v28.4S, v17.4S
    smlal2 v22.2D, v2.4S, v17.4S
    smaddl x23, w7, w26, x2
    smlal v27.2D, v18.2S, v16.2S
    add v19.2D, v19.2D, v20.2D
    sub v28.4S, v14.4S, v28.4S
    smaddl x27, w16, w11, x27
    add v20.2D, v20.2D, v22.2D
    smlal2 v24.2D, v2.4S, v21.4S
    sub v21.4S, v16.4S, v21.4S
    sub w9, w9, w19
    add x4, x4, x24
    add x17, x17, x21
    smlal2 v23.2D, v15.4S, v17.4S
    smsubl x22, w10, w25, x4
    sub v29.4S, v29.4S, v11.4S
    smull x28, w14, w13
    sub v18.4S, v18.4S, v2.4S
    sub v3.4S, v3.4S, v8.4S
    sub w4, w20, w16
    add v26.2D, v26.2D, v23.2D
    add v30.2D, v30.2D, v27.2D
    add v27.2D, v27.2D, v25.2D
    add x21, x21, x27
    sub w2, w7, w14
    smaddl x28, w16, w19, x28
    add v23.2D, v23.2D, v24.2D
    smaddl x26, w12, w19, x6
    smaddl x26, w14, w11, x26
    smlsl2 v20.2D, v28.4S, v21.4S
    smlsl2 v23.2D, v18.4S, v21.4S
    sub v8.4S, v8.4S, v16.4S
    smull2 v16.2D, v2.4S, v11.4S
    smlsl v27.2D, v28.2S, v29.2S
    smsubl x21, w2, w9, x21
    sub v17.4S, v9.4S, v17.4S
    stp x27, x28, [x0, #496]
    add x24, x24, x28
    smull x6, w16, w13
    smsubl x21, w4, w25, x21
    smlsl v26.2D, v28.2S, v21.2S
    ext v21.16B, v29.16B, v21.16B, #8
    add x20, x22, x28
    sub v14.4S, v6.4S, v14.4S
    sub v15.4S, v12.4S, v15.4S
    smlsl2 v20.2D, v18.4S, v21.4S
    sub v2.4S, v13.4S, v2.4S
    smsubl x21, w10, w8, x21
    add x28, x23, x26
    smsubl x14, w10, w9, x28
    add v25.2D, v25.2D, v16.2D
    sub v5.4S, v5.4S, v13.4S
    addp v13.4S, v14.4S, v8.4S
    smlsl2 v27.2D, v28.4S, v21.4S
    add x26, x26, x6
    smsubl x10, w2, w25, x14
    sub v11.4S, v10.4S, v11.4S
    smlsl v20.2D, v28.2S, v21.2S
    smsubl x24, w4, w9, x24
    add x1, x1, x23
    addp v21.4S, v15.4S, v17.4S
    smsubl x26, w4, w8, x26
    ldp x4, x23, [x0, #320]
    smlsl2 v23.2D, v28.4S, v29.4S
    str x6, [x0, #512]
    smlsl2 v25.2D, v18.4S, v29.4S
    sub v7.4S, v7.4S, v10.4S
    str q16, [x0, #224]
    stp q13, q21, [x0, #-32]
    add x14, x10, x6
    ldp w19, w6, [x0, #-32]
    sub v4.4S, v4.4S, v9.4S
    ldp q9, q10, [x0, #-160]
    sub v0.4S, v0.4S, v6.4S
    sub v1.4S, v1.4S, v12.4S
    addp v13.4S, v2.4S, v11.4S
    add x4, x4, x14
    stp x10, x21, [x0, #368]
    add v16.2D, v27.2D, v16.2D
    str q13, [x0, #0]
    ldp w12, w13, [x0, #8]
    ldp q18, q13, [x0, #-224]
    stp q22, q24, [x0, #192]
    add v22.2D, v19.2D, v22.2D
    add v9.2D, v9.2D, v16.2D
    add v24.2D, v26.2D, v24.2D
    smsubl x24, w2, w8, x24
    stp q23, q25, [x0, #160]
    ldp q12, q6, [x0, #-192]
    add v23.2D, v31.2D, v23.2D
    smsubl x28, w19, w12, x4
    smlsl v9.2D, v14.2S, v11.2S
    str x21, [x0, #472]
    add v18.2D, v18.2D, v23.2D
    add x21, x21, x23
    add v25.2D, v30.2D, v25.2D
    ext v29.16B, v14.16B, v14.16B, #8
    add x5, x17, x27
    add x16, x1, x26
    stp x24, x26, [x0, #480]
    ldp x23, x4, [x0, #304]
    add v10.2D, v20.2D, v10.2D
    add v12.2D, v12.2D, v22.2D
    smlsl2 v23.2D, v14.4S, v11.4S
    ldp x8, x26, [x0, #288]
    stp x15, x1, [x0, #336]
    smlsl2 v9.2D, v14.4S, v17.4S
    ldp w27, w7, [x0, #0]
    add x15, x15, x24
    add x25, x4, x20
    smlsl2 v22.2D, v15.4S, v11.4S
    ldp w1, w2, [x0, #-16]
    smlsl2 v10.2D, v29.4S, v11.4S
    add v13.2D, v13.2D, v25.2D
    add v6.2D, v6.2D, v24.2D
    smlsl v23.2D, v15.2S, v11.2S
    smlsl v9.2D, v15.2S, v17.2S
    ext v21.16B, v15.16B, v15.16B, #8
    ext v28.16B, v2.16B, v2.16B, #8
    add x26, x26, x16
    smsubl x16, w1, w13, x16
    add x24, x8, x15
    smsubl x20, w27, w13, x20
    smlsl v22.2D, v2.2S, v11.2S
    smsubl x8, w7, w13, x14
    smlsl v10.2D, v29.2S, v11.2S
    smlsl2 v24.2D, v28.4S, v11.4S
    smlsl2 v23.2D, v15.4S, v17.4S
    smlsl2 v25.2D, v21.4S, v11.4S
    smlsl2 v10.2D, v21.4S, v17.4S
    smsubl x20, w7, w12, x20
    smsubl x21, w19, w13, x21
    smlsl2 v22.2D, v2.4S, v17.4S
    smsubl x15, w6, w13, x15
    smsubl x13, w2, w13, x5
    smlsl2 v9.2D, v15.4S, v8.4S
    smlsl v24.2D, v28.2S, v11.2S
    smlsl2 v16.2D, v2.4S, v11.4S
    smlsl v23.2D, v2.2S, v17.2S
    smlsl v25.2D, v21.2S, v11.2S
    smlsl v12.2D, v14.2S, v17.2S
    smlsl v10.2D, v21.2S, v17.2S
    ldp w10, w11, [x0, #-8]
    stp x20, x8, [x0, #456]
    ldp w9, w14, [x0, #-24]
    smsubl x15, w1, w12, x15
    smsubl x16, w2, w12, x16
    add v11.4S, v7.4S, v11.4S
    smsubl x21, w6, w12, x21
    smlsl2 v6.2D, v29.4S, v17.4S
    smlsl v9.2D, v2.2S, v8.2S
    smsubl x8, w27, w12, x13
    add x5, x23, x5
    smlsl2 v12.2D, v14.4S, v8.4S
    smlsl2 v10.2D, v28.4S, v8.4S
    smsubl x24, w19, w9, x24
    smlsl2 v23.2D, v2.4S, v8.4S
    add v2.4S, v5.4S, v2.4S
    smsubl x21, w1, w11, x21
    smlsl2 v25.2D, v28.4S, v17.4S
    smlsl v6.2D, v29.2S, v17.2S
    smsubl x26, w19, w14, x26
    smlsl2 v9.2D, v2.4S, v11.4S
    smlsl v25.2D, v28.2S, v17.2S
    smlsl v10.2D, v28.2S, v8.2S
    smlsl v18.2D, v14.2S, v8.2S
    add v17.4S, v4.4S, v17.4S
    smsubl x12, w19, w11, x25
    smsubl x19, w19, w10, x5
    smsubl x21, w2, w10, x21
    str q9, [x0, #32]
    smsubl x15, w2, w11, x15
    add v9.4S, v3.4S, v8.4S
    smlsl v12.2D, v15.2S, v8.2S
    add v14.4S, v0.4S, v14.4S
    smsubl x15, w27, w10, x15
    add v15.4S, v1.4S, v15.4S
    stp q10, q23, [x0, #48]
    addp v10.4S, v14.4S, v9.4S
    smsubl x28, w6, w11, x28
    smsubl x16, w27, w11, x16
    smsubl x16, w7, w10, x16
    smsubl x28, w1, w10, x28
    smsubl x21, w27, w14, x21
    addp v23.4S, v15.4S, v17.4S
    smsubl x12, w6, w10, x12
    smsubl x21, w7, w9, x21
    smsubl x26, w6, w9, x26
    smsubl x15, w7, w14, x15
    stp q10, q23, [x0, #-80]
    addp v10.4S, v2.4S, v11.4S
    smsubl x20, w6, w14, x19
    smsubl x10, w1, w9, x20
    smsubl x19, w2, w14, x28
    smsubl x27, w27, w9, x19
    smsubl x1, w1, w14, x12
    str q10, [x0, #-48]
    ldp w5, w13, [x0, #-40]
    smsubl x1, w2, w9, x1
    ldp w28, w9, [x0, #-64]
    stp q24, q16, [x0, #112]
    stp x21, x15, [x0, #424]
    ldp w15, w20, [x0, #-48]
    smsubl x6, w7, w11, x8
    smsubl x26, w28, w13, x26
    stp x16, x6, [x0, #440]
    smsubl x27, w20, w13, x27
    smsubl x10, w9, w13, x10
    ldp x16, x14, [x0, #368]
    ldp w6, w8, [x0, #-80]
    smsubl x24, w8, w13, x24
    str x27, [x0, #416]
    smsubl x27, w15, w5, x10
    smsubl x10, w6, w5, x16
    smsubl x16, w6, w13, x14
    ext v24.16B, v14.16B, v14.16B, #8
    ldp w11, w12, [x0, #-56]
    str q20, [x0, #144]
    smsubl x14, w15, w13, x1
    smsubl x16, w8, w5, x16
    smsubl x24, w28, w5, x24
    smsubl x26, w9, w5, x26
    smsubl x26, w15, w12, x26
    smsubl x10, w8, w12, x10
    smsubl x27, w20, w12, x27
    smsubl x24, w9, w12, x24
    smlsl2 v18.2D, v14.4S, v11.4S
    smlsl2 v20.2D, v24.4S, v11.4S
    ldp w7, w25, [x0, #-72]
    smlsl v27.2D, v14.2S, v11.2S
    smsubl x24, w15, w11, x24
    smsubl x22, w6, w12, x22
    smsubl x12, w28, w12, x16
    ext v16.16B, v15.16B, v15.16B, #8
    smsubl x26, w20, w11, x26
    smsubl x21, w8, w11, x22
    smsubl x17, w6, w11, x17
    smsubl x24, w20, w25, x24
    stp q25, q22, [x0, #80]
    ldp q25, q23, [x0, #-256]
    smlsl2 v26.2D, v24.4S, v17.4S
    smlsl2 v27.2D, v14.4S, v17.4S
    smlsl v20.2D, v24.2S, v11.2S
    smsubl x16, w20, w5, x14
    smsubl x5, w28, w11, x10
    smlsl v18.2D, v15.2S, v11.2S
    smsubl x5, w9, w25, x5
    smlsl2 v20.2D, v16.4S, v17.4S
    smlsl v27.2D, v15.2S, v17.2S
    ext v22.16B, v2.16B, v2.16B, #8
    stp x24, x26, [x0, #384]
    ldp x2, x19, [x0, #336]
    ldp x13, x1, [x0, #272]
    smsubl x10, w9, w11, x12
    ldp x11, x22, [x0, #320]
    smsubl x5, w15, w7, x5
    smlsl v19.2D, v14.2S, v17.2S
    smsubl x26, w15, w25, x10
    smlsl v26.2D, v24.2S, v17.2S
    smlsl v20.2D, v16.2S, v17.2S
    smlsl2 v19.2D, v14.4S, v9.4S
    stp x27, x16, [x0, #400]
    smsubl x15, w8, w25, x17
    add x1, x1, x22
    smsubl x10, w20, w7, x26
    add x13, x13, x11
    ldp x11, x20, [x0, #288]
    smlsl2 v18.2D, v15.4S, v17.4S
    smlsl v31.2D, v14.2S, v9.2S
    smlsl2 v27.2D, v15.4S, v9.4S
    smlsl2 v26.2D, v16.4S, v9.4S
    smlsl v18.2D, v2.2S, v17.2S
    smlsl2 v20.2D, v22.4S, v9.4S
    ldp x27, x16, [x0, #256]
    smsubl x17, w6, w25, x19
    smsubl x24, w28, w25, x21
    smlsl2 v30.2D, v24.4S, v9.4S
    smlsl v26.2D, v16.2S, v9.2S
    smlsl v19.2D, v15.2S, v9.2S
    smsubl x9, w9, w7, x24
    smlsl v27.2D, v2.2S, v9.2S
    smlsl2 v13.2D, v29.4S, v8.4S
    smlsl2 v6.2D, v21.4S, v8.4S
    smlsl v30.2D, v24.2S, v9.2S
    smlsl v20.2D, v22.2S, v9.2S
    smlsl v6.2D, v21.2S, v8.2S
    add x25, x27, x23
    ldp x19, x22, [x0, #240]
    smsubl x8, w8, w7, x17
    add x27, x16, x4
    smlsl v13.2D, v29.2S, v8.2S
    ldp q8, q21, [x0, #-160]
    ldp q10, q29, [x0, #-192]
    smsubl x2, w6, w7, x2
    smlsl2 v18.2D, v2.4S, v9.4S
    smlsl2 v6.2D, v22.4S, v11.4S
    add v8.2D, v25.2D, v8.2D
    smlsl2 v13.2D, v16.4S, v11.4S
    add x24, x19, x11
    add x6, x22, x20
    addp v9.4S, v0.4S, v3.4S
    add x2, x2, x24
    smlsl2 v12.2D, v15.4S, v11.4S
    add v21.2D, v23.2D, v21.2D
    add v27.2D, v27.2D, v8.2D
    umov w17, v9.s[2]
    umov w11, v9.s[0]
    smlsl v6.2D, v22.2S, v11.2S
    smlsl v12.2D, v2.2S, v11.2S
    smlsl v13.2D, v16.2S, v11.2S
    umov w21, v9.s[3]
    umov w19, v9.s[1]
    add v20.2D, v20.2D, v21.2D
    smsubl x4, w11, w17, x24
    smlsl v8.2D, v0.2S, v7.2S
    smlsl2 v27.2D, v5.4S, v7.4S
    smlsl2 v12.2D, v2.4S, v17.4S
    ldp q2, q28, [x0, #-288]
    smlsl2 v13.2D, v22.4S, v17.4S
    stp q27, q20, [x0, #-64]
    smsubl x24, w11, w21, x6
    stp q12, q6, [x0, #0]
    smlsl v13.2D, v22.2S, v17.2S
    addp v11.4S, v1.4S, v4.4S
    smlsl2 v8.2D, v0.4S, v4.4S
    add v10.2D, v2.2D, v10.2D
    ldp q6, q12, [x0, #-224]
    ext v17.16B, v0.16B, v0.16B, #8
    smsubl x24, w19, w17, x24
    smsubl x7, w28, w7, x15
    add v19.2D, v19.2D, v10.2D
    smlsl v8.2D, v1.2S, v4.2S
    smlsl2 v21.2D, v17.4S, v7.4S
    add v29.2D, v28.2D, v29.2D
    smlsl2 v19.2D, v1.4S, v7.4S
    stp q18, q13, [x0, #-32]
    add x8, x8, x6
    stp x4, x24, [x0, #288]
    ldp q13, q18, [x0, #-320]
    umov w12, v11.s[2]
    smlsl v10.2D, v0.2S, v4.2S
    add v26.2D, v26.2D, v29.2D
    smlsl2 v8.2D, v1.4S, v3.4S
    add v6.2D, v13.2D, v6.2D
    add v12.2D, v18.2D, v12.2D
    smlsl v21.2D, v17.2S, v7.2S
    add x24, x9, x27
    smsubl x6, w11, w12, x25
    smlsl2 v29.2D, v17.4S, v4.4S
    ext v18.16B, v5.16B, v5.16B, #8
    add x4, x7, x25
    ext v13.16B, v1.16B, v1.16B, #8
    add v31.2D, v31.2D, v6.2D
    add v30.2D, v30.2D, v12.2D
    smlsl v8.2D, v5.2S, v3.2S
    smlsl v29.2D, v17.2S, v4.2S
    smlsl2 v10.2D, v0.4S, v3.4S
    addp v14.4S, v5.4S, v7.4S
    umov w14, v11.s[3]
    smsubl x9, w19, w21, x6
    add x10, x10, x1
    smlsl v19.2D, v5.2S, v7.2S
    smlsl2 v31.2D, v0.4S, v7.4S
    smlsl2 v12.2D, v17.4S, v3.4S
    smlsl v6.2D, v0.2S, v3.2S
    smlsl2 v30.2D, v13.4S, v7.4S
    smlsl2 v21.2D, v13.4S, v4.4S
    smlsl2 v29.2D, v13.4S, v3.4S
    smlsl2 v19.2D, v5.4S, v4.4S
    smlsl v10.2D, v1.2S, v3.2S
    umov w20, v14.s[2]
    smsubl x27, w11, w14, x27
    smlsl v31.2D, v1.2S, v7.2S
    smlsl v12.2D, v17.2S, v3.2S
    smlsl v21.2D, v13.2S, v4.2S
    umov w7, v11.s[0]
    smlsl2 v26.2D, v18.4S, v7.4S
    smlsl v30.2D, v13.2S, v7.2S
    smlsl v29.2D, v13.2S, v3.2S
    smlsl v26.2D, v18.2S, v7.2S
    smlsl2 v30.2D, v18.4S, v4.4S
    smsubl x28, w7, w17, x9
    stp q6, q12, [x0, #-224]
    add x5, x5, x13
    smlsl2 v31.2D, v1.4S, v4.4S
    umov w6, v14.s[3]
    stp q10, q29, [x0, #-192]
    smsubl x27, w19, w12, x27
    smlsl2 v21.2D, v18.4S, v3.4S
    stp q19, q26, [x0, #-96]
    smlsl v31.2D, v5.2S, v4.2S
    smsubl x27, w7, w21, x27
    str x10, [x0, #376]
    smsubl x1, w11, w6, x1
    umov w25, v11.s[1]
    smlsl v21.2D, v18.2S, v3.2S
    smlsl v30.2D, v18.2S, v4.2S
    smsubl x23, w19, w20, x1
    smlsl2 v31.2D, v5.4S, v3.4S
    smsubl x15, w7, w6, x8
    smsubl x8, w19, w6, x2
    stp q8, q21, [x0, #-160]
    smsubl x1, w7, w20, x8
    smsubl x27, w25, w17, x27
    smsubl x9, w11, w20, x13
    smsubl x13, w7, w14, x23
    umov w10, v14.s[0]
    stp q31, q30, [x0, #-128]
    umov w26, v14.s[1]
    smsubl x9, w19, w14, x9
    smsubl x16, w7, w12, x9
    smsubl x15, w25, w20, x15
    smsubl x7, w25, w12, x13
    smsubl x11, w25, w21, x16
    stp x28, x27, [x0, #304]
    smsubl x15, w10, w14, x15
    smsubl x9, w25, w14, x1
    smsubl x19, w10, w21, x7
    smsubl x23, w26, w17, x19
    smsubl x19, w26, w6, x5
    smsubl x1, w10, w12, x9
    smsubl x28, w10, w17, x11
    smsubl x15, w26, w12, x15
    smsubl x21, w26, w21, x1
    smsubl x16, w25, w6, x4
    smsubl x2, w10, w6, x24
    smsubl x17, w26, w20, x2
    smsubl x16, w10, w20, x16
    stp x28, x23, [x0, #320]
    stp x21, x15, [x0, #336]
    smsubl x16, w26, w14, x16
    str x19, [x0, #368]
    stp x16, x17, [x0, #352]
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
// CFGpreprocessor v1 input=69b5539a60b2b1599f30af0f2971a608f3638655dd4557fff193a34a73ab336d preset=gq1 seed=12 iterations=512 latency=0 contention=0 ooo=0 rob=off
    ldp q<fold_even_0>, q<fold_odd_0>, [x1, #-256]
    addp v<fold_hor_0>.2d, v<fold_even_0>.2d, v<fold_odd_0>.2d
    uzp2 v<fold_prevodd_0>.2d, v30.2d, v<fold_even_0>.2d
    ldp q<fold_sum_0>, q<fold_sum_2>, [x2, #0]
    add v<fold_twice_0>.2d, v<fold_prevodd_0>.2d, v<fold_prevodd_0>.2d
    sub v<fold_mix_0>.2d, v<fold_sum_0>.2d, v<fold_hor_0>.2d
    ldp q<fold_even_2>, q<fold_odd_2>, [x1, #-224]
    uzp1 v<fold_low_0>.2d, v<fold_even_0>.2d, v<fold_odd_0>.2d
    uzp2 v<fold_prevodd_2>.2d, v<fold_odd_0>.2d, v<fold_even_2>.2d
    add v<fold_main_0>.2d, v<fold_low_0>.2d, v<fold_twice_0>.2d
    ext v<fold_previous_0>.16b, v31.16b, v<fold_mix_0>.16b, #8
    ssra v<fold_main_0>.2d, v<fold_previous_0>.2d, #28
    addp v<fold_hor_2>.2d, v<fold_even_2>.2d, v<fold_odd_2>.2d
    uzp1 v<fold_low_2>.2d, v<fold_even_2>.2d, v<fold_odd_2>.2d
    add v<fold_twice_2>.2d, v<fold_prevodd_2>.2d, v<fold_prevodd_2>.2d
    sub v<fold_mix_2>.2d, v<fold_sum_2>.2d, v<fold_hor_2>.2d
    shl v<fold_tail_0>.2d, v<fold_mix_0>.2d, #36
    ext v<fold_previous_2>.16b, v<fold_mix_0>.16b, v<fold_mix_2>.16b, #8
    add v<fold_main_2>.2d, v<fold_low_2>.2d, v<fold_twice_2>.2d
    usra v<fold_main_0>.2d, v<fold_tail_0>.2d, #7
    shl v<fold_tail_2>.2d, v<fold_mix_2>.2d, #36
    ssra v<fold_main_2>.2d, v<fold_previous_2>.2d, #28
    umov x<fold_raw_0>, v<fold_main_0>.d[0]
    umov x<fold_raw_1>, v<fold_main_0>.d[1]
    and x6, x<fold_raw_0>, #0x1ffffffffffffff
    usra v<fold_main_2>.2d, v<fold_tail_2>.2d, #7
    add x<column_carry_136>, x<fold_raw_1>, x<fold_raw_0>, asr #57
    orr x7, x6, x<column_carry_136>, lsl #57
    umov x<fold_raw_2>, v<fold_main_2>.d[0]
    ubfx x6, x<column_carry_136>, #7, #50
    add x<column_carry_153>, x<fold_raw_2>, x<column_carry_136>, asr #57
    orr x6, x6, x<column_carry_153>, lsl #50
    stp x7, x6, [x0, #-512]
    ldp q<fold_even_4>, q<fold_odd_4>, [x1, #-192]
    ldp q<fold_sum_4>, q<fold_sum_6>, [x2, #32]
    uzp2 v<fold_prevodd_4>.2d, v<fold_odd_2>.2d, v<fold_even_4>.2d
    add v<fold_twice_4>.2d, v<fold_prevodd_4>.2d, v<fold_prevodd_4>.2d
    umov x<fold_raw_3>, v<fold_main_2>.d[1]
    addp v<fold_hor_4>.2d, v<fold_even_4>.2d, v<fold_odd_4>.2d
    uzp1 v<fold_low_4>.2d, v<fold_even_4>.2d, v<fold_odd_4>.2d
    sub v<fold_mix_4>.2d, v<fold_sum_4>.2d, v<fold_hor_4>.2d
    add v<fold_main_4>.2d, v<fold_low_4>.2d, v<fold_twice_4>.2d
    ext v<fold_previous_4>.16b, v<fold_mix_2>.16b, v<fold_mix_4>.16b, #8
    ssra v<fold_main_4>.2d, v<fold_previous_4>.2d, #28
    shl v<fold_tail_4>.2d, v<fold_mix_4>.2d, #36
    lsl x6, x<column_carry_153>, #7
    add x<column_carry_157>, x<fold_raw_3>, x<column_carry_153>, asr #57
    ldp q<fold_even_6>, q<fold_odd_6>, [x1, #-160]
    usra v<fold_main_4>.2d, v<fold_tail_4>.2d, #7
    extr x7, x<column_carry_157>, x6, #21
    umov x<fold_raw_4>, v<fold_main_4>.d[0]
    addp v<fold_hor_6>.2d, v<fold_even_6>.2d, v<fold_odd_6>.2d
    uzp2 v<fold_prevodd_6>.2d, v<fold_odd_4>.2d, v<fold_even_6>.2d
    add x<column_carry_174>, x<fold_raw_4>, x<column_carry_157>, asr #57
    uzp1 v<fold_low_6>.2d, v<fold_even_6>.2d, v<fold_odd_6>.2d
    add v<fold_twice_6>.2d, v<fold_prevodd_6>.2d, v<fold_prevodd_6>.2d
    ubfx x6, x<column_carry_157>, #21, #36
    sub v<fold_mix_6>.2d, v<fold_sum_6>.2d, v<fold_hor_6>.2d
    ext v<fold_previous_6>.16b, v<fold_mix_4>.16b, v<fold_mix_6>.16b, #8
    orr x6, x6, x<column_carry_174>, lsl #36
    add v<fold_main_6>.2d, v<fold_low_6>.2d, v<fold_twice_6>.2d
    shl v<fold_tail_6>.2d, v<fold_mix_6>.2d, #36
    stp x7, x6, [x0, #-496]
    ssra v<fold_main_6>.2d, v<fold_previous_6>.2d, #28
    umov x<fold_raw_5>, v<fold_main_4>.d[1]
    lsl x6, x<column_carry_174>, #7
    usra v<fold_main_6>.2d, v<fold_tail_6>.2d, #7
    add x<column_carry_178>, x<fold_raw_5>, x<column_carry_174>, asr #57
    extr x7, x<column_carry_178>, x6, #35
    umov x<fold_raw_6>, v<fold_main_6>.d[0]
    lsl x6, x<column_carry_178>, #7
    add x<column_carry_195>, x<fold_raw_6>, x<column_carry_178>, asr #57
    extr x6, x<column_carry_195>, x6, #42
    stp x7, x6, [x0, #-480]
    ldp q<fold_even_8>, q<fold_odd_8>, [x1, #-128]
    addp v<fold_hor_8>.2d, v<fold_even_8>.2d, v<fold_odd_8>.2d
    uzp2 v<fold_prevodd_8>.2d, v<fold_odd_6>.2d, v<fold_even_8>.2d
    add v<fold_twice_8>.2d, v<fold_prevodd_8>.2d, v<fold_prevodd_8>.2d
    uzp1 v<fold_low_8>.2d, v<fold_even_8>.2d, v<fold_odd_8>.2d
    add v<fold_main_8>.2d, v<fold_low_8>.2d, v<fold_twice_8>.2d
    ldp q<fold_sum_8>, q<fold_sum_10>, [x2, #64]
    sub v<fold_mix_8>.2d, v<fold_sum_8>.2d, v<fold_hor_8>.2d
    ext v<fold_previous_8>.16b, v<fold_mix_6>.16b, v<fold_mix_8>.16b, #8
    ssra v<fold_main_8>.2d, v<fold_previous_8>.2d, #28
    umov x<fold_raw_7>, v<fold_main_6>.d[1]
    ldp q<fold_even_10>, q<fold_odd_10>, [x1, #-96]
    shl v<fold_tail_8>.2d, v<fold_mix_8>.2d, #36
    uzp2 v<fold_prevodd_10>.2d, v<fold_odd_8>.2d, v<fold_even_10>.2d
    usra v<fold_main_8>.2d, v<fold_tail_8>.2d, #7
    addp v<fold_hor_10>.2d, v<fold_even_10>.2d, v<fold_odd_10>.2d
    add x<column_carry_199>, x<fold_raw_7>, x<column_carry_195>, asr #57
    ubfx x6, x<column_carry_195>, #42, #15
    add v<fold_twice_10>.2d, v<fold_prevodd_10>.2d, v<fold_prevodd_10>.2d
    umov x<fold_raw_8>, v<fold_main_8>.d[0]
    uzp1 v<fold_low_10>.2d, v<fold_even_10>.2d, v<fold_odd_10>.2d
    orr x7, x6, x<column_carry_199>, lsl #15
    sub v<fold_mix_10>.2d, v<fold_sum_10>.2d, v<fold_hor_10>.2d
    ubfx x6, x<column_carry_199>, #49, #8
    add v<fold_main_10>.2d, v<fold_low_10>.2d, v<fold_twice_10>.2d
    add x<column_carry_216>, x<fold_raw_8>, x<column_carry_199>, asr #57
    ext v<fold_previous_10>.16b, v<fold_mix_8>.16b, v<fold_mix_10>.16b, #8
    ssra v<fold_main_10>.2d, v<fold_previous_10>.2d, #28
    shl v<fold_tail_10>.2d, v<fold_mix_10>.2d, #36
    orr x6, x6, x<column_carry_216>, lsl #8
    stp x7, x6, [x0, #-464]
    umov x<fold_raw_9>, v<fold_main_8>.d[1]
    usra v<fold_main_10>.2d, v<fold_tail_10>.2d, #7
    umov x<fold_raw_10>, v<fold_main_10>.d[0]
    add x<column_carry_220>, x<fold_raw_9>, x<column_carry_216>, asr #57
    ubfx x6, x<column_carry_216>, #56, #1
    bfi x6, x<column_carry_220>, #1, #57
    add x<column_carry_236>, x<fold_raw_10>, x<column_carry_220>, asr #57
    umov x<fold_raw_11>, v<fold_main_10>.d[1]
    orr x7, x6, x<column_carry_236>, lsl #58
    ubfx x6, x<column_carry_236>, #6, #51
    add x<column_carry_239>, x<fold_raw_11>, x<column_carry_236>, asr #57
    orr x6, x6, x<column_carry_239>, lsl #51
    stp x7, x6, [x0, #-448]
    ldp q<fold_even_12>, q<fold_odd_12>, [x1, #-64]
    addp v<fold_hor_12>.2d, v<fold_even_12>.2d, v<fold_odd_12>.2d
    ldp q<fold_sum_12>, q<fold_sum_14>, [x2, #96]
    uzp2 v<fold_prevodd_12>.2d, v<fold_odd_10>.2d, v<fold_even_12>.2d
    add v<fold_twice_12>.2d, v<fold_prevodd_12>.2d, v<fold_prevodd_12>.2d
    uzp1 v<fold_low_12>.2d, v<fold_even_12>.2d, v<fold_odd_12>.2d
    sub v<fold_mix_12>.2d, v<fold_sum_12>.2d, v<fold_hor_12>.2d
    ext v<fold_previous_12>.16b, v<fold_mix_10>.16b, v<fold_mix_12>.16b, #8
    add v<fold_main_12>.2d, v<fold_low_12>.2d, v<fold_twice_12>.2d
    shl v<fold_tail_12>.2d, v<fold_mix_12>.2d, #36
    ssra v<fold_main_12>.2d, v<fold_previous_12>.2d, #28
    ldp q<fold_even_14>, q<fold_odd_14>, [x1, #-32]
    usra v<fold_main_12>.2d, v<fold_tail_12>.2d, #7
    addp v<fold_hor_14>.2d, v<fold_even_14>.2d, v<fold_odd_14>.2d
    uzp2 v<fold_prevodd_14>.2d, v<fold_odd_12>.2d, v<fold_even_14>.2d
    umov x<fold_raw_12>, v<fold_main_12>.d[0]
    sub v<fold_mix_14>.2d, v<fold_sum_14>.2d, v<fold_hor_14>.2d
    uzp1 v<fold_low_14>.2d, v<fold_even_14>.2d, v<fold_odd_14>.2d
    add x<column_carry_257>, x<fold_raw_12>, x<column_carry_239>, asr #57
    ubfx x6, x<column_carry_239>, #13, #44
    add v<fold_twice_14>.2d, v<fold_prevodd_14>.2d, v<fold_prevodd_14>.2d
    add v<fold_main_14>.2d, v<fold_low_14>.2d, v<fold_twice_14>.2d
    umov x<fold_raw_13>, v<fold_main_12>.d[1]
    ext v<fold_previous_14>.16b, v<fold_mix_12>.16b, v<fold_mix_14>.16b, #8
    orr x7, x6, x<column_carry_257>, lsl #44
    shl v<fold_tail_14>.2d, v<fold_mix_14>.2d, #36
    ssra v<fold_main_14>.2d, v<fold_previous_14>.2d, #28
    lsl x6, x<column_carry_257>, #7
    add x<column_carry_260>, x<fold_raw_13>, x<column_carry_257>, asr #57
    extr x6, x<column_carry_260>, x6, #27
    usra v<fold_main_14>.2d, v<fold_tail_14>.2d, #7
    umov x<fold_raw_14>, v<fold_main_14>.d[0]
    stp x7, x6, [x0, #-432]
    add x<column_carry_278>, x<fold_raw_14>, x<column_carry_260>, asr #57
    ubfx x6, x<column_carry_260>, #27, #30
    umov x<fold_raw_15>, v<fold_main_14>.d[1]
    orr x7, x6, x<column_carry_278>, lsl #30
    lsl x6, x<column_carry_278>, #7
    add x<column_carry_281>, x<fold_raw_15>, x<column_carry_278>, asr #57
    extr x6, x<column_carry_281>, x6, #41
    stp x7, x6, [x0, #-416]
    ldp q<fold_even_16>, q30, [x1, #0]
    addp v<fold_hor_16>.2d, v<fold_even_16>.2d, v30.2d
    ldr q<fold_sum_16>, [x2, #128]
    uzp2 v<fold_prevodd_16>.2d, v<fold_odd_14>.2d, v<fold_even_16>.2d
    add v<fold_twice_16>.2d, v<fold_prevodd_16>.2d, v<fold_prevodd_16>.2d
    sub v31.2d, v<fold_sum_16>.2d, v<fold_hor_16>.2d
    uzp1 v<fold_low_16>.2d, v<fold_even_16>.2d, v30.2d
    ext v<fold_previous_16>.16b, v<fold_mix_14>.16b, v31.16b, #8
    add v<fold_main_16>.2d, v<fold_low_16>.2d, v<fold_twice_16>.2d
    shl v<fold_tail_16>.2d, v31.2d, #36
    ssra v<fold_main_16>.2d, v<fold_previous_16>.2d, #28
    usra v<fold_main_16>.2d, v<fold_tail_16>.2d, #7
    umov x<fold_raw_16>, v<fold_main_16>.d[0]
    lsl x6, x<column_carry_281>, #7
    add x<column_carry_299>, x<fold_raw_16>, x<column_carry_281>, asr #57
    extr x7, x<column_carry_299>, x6, #48
    umov x<fold_raw_17>, v<fold_main_16>.d[1]
    add x5, x<fold_raw_17>, x<column_carry_299>, asr #57
    ubfx x6, x<column_carry_299>, #48, #9
    orr x6, x6, x5, lsl #9
    stp x7, x6, [x0, #-400]
    ubfx x6, x5, #55, #2
slothy_zone0_end:
    add x1, x23, #2, lsl #12
    add x1, x1, #2576
    add x2, x1, #1904
    // Fold columns 18 to 35.
slothy_zone1_begin:
    ldp q<fold_even_18>, q<fold_odd_18>, [x1, #-256]
    addp v<fold_hor_18>.2d, v<fold_even_18>.2d, v<fold_odd_18>.2d
    uzp2 v<fold_prevodd_18>.2d, v30.2d, v<fold_even_18>.2d
    ldp q<fold_sum_18>, q<fold_sum_20>, [x2, #0]
    add v<fold_twice_18>.2d, v<fold_prevodd_18>.2d, v<fold_prevodd_18>.2d
    sub v<fold_mix_18>.2d, v<fold_sum_18>.2d, v<fold_hor_18>.2d
    uzp1 v<fold_low_18>.2d, v<fold_even_18>.2d, v<fold_odd_18>.2d
    ext v<fold_previous_18>.16b, v31.16b, v<fold_mix_18>.16b, #8
    add v<fold_main_18>.2d, v<fold_low_18>.2d, v<fold_twice_18>.2d
    ldp q<fold_even_20>, q<fold_odd_20>, [x1, #-224]
    uzp2 v<fold_prevodd_20>.2d, v<fold_odd_18>.2d, v<fold_even_20>.2d
    ssra v<fold_main_18>.2d, v<fold_previous_18>.2d, #28
    shl v<fold_tail_18>.2d, v<fold_mix_18>.2d, #36
    add v<fold_twice_20>.2d, v<fold_prevodd_20>.2d, v<fold_prevodd_20>.2d
    usra v<fold_main_18>.2d, v<fold_tail_18>.2d, #7
    addp v<fold_hor_20>.2d, v<fold_even_20>.2d, v<fold_odd_20>.2d
    uzp1 v<fold_low_20>.2d, v<fold_even_20>.2d, v<fold_odd_20>.2d
    sub v<fold_mix_20>.2d, v<fold_sum_20>.2d, v<fold_hor_20>.2d
    ext v<fold_previous_20>.16b, v<fold_mix_18>.16b, v<fold_mix_20>.16b, #8
    add v<fold_main_20>.2d, v<fold_low_20>.2d, v<fold_twice_20>.2d
    umov x<fold_raw_18>, v<fold_main_18>.d[0]
    add x<column_carry_326>, x<fold_raw_18>, x5, asr #57
    shl v<fold_tail_20>.2d, v<fold_mix_20>.2d, #36
    ssra v<fold_main_20>.2d, v<fold_previous_20>.2d, #28
    umov x<fold_raw_19>, v<fold_main_18>.d[1]
    add x<column_carry_328>, x<fold_raw_19>, x<column_carry_326>, asr #57
    usra v<fold_main_20>.2d, v<fold_tail_20>.2d, #7
    bfi x6, x<column_carry_326>, #2, #57
    umov x<fold_raw_20>, v<fold_main_20>.d[0]
    orr x7, x6, x<column_carry_328>, lsl #59
    add x<column_carry_345>, x<fold_raw_20>, x<column_carry_328>, asr #57
    ubfx x6, x<column_carry_328>, #5, #52
    orr x6, x6, x<column_carry_345>, lsl #52
    stp x7, x6, [x0, #-384]
    ldp q<fold_even_22>, q<fold_odd_22>, [x1, #-192]
    ldp q<fold_sum_22>, q<fold_sum_24>, [x2, #32]
    uzp2 v<fold_prevodd_22>.2d, v<fold_odd_20>.2d, v<fold_even_22>.2d
    add v<fold_twice_22>.2d, v<fold_prevodd_22>.2d, v<fold_prevodd_22>.2d
    umov x<fold_raw_21>, v<fold_main_20>.d[1]
    addp v<fold_hor_22>.2d, v<fold_even_22>.2d, v<fold_odd_22>.2d
    sub v<fold_mix_22>.2d, v<fold_sum_22>.2d, v<fold_hor_22>.2d
    uzp1 v<fold_low_22>.2d, v<fold_even_22>.2d, v<fold_odd_22>.2d
    ext v<fold_previous_22>.16b, v<fold_mix_20>.16b, v<fold_mix_22>.16b, #8
    add v<fold_main_22>.2d, v<fold_low_22>.2d, v<fold_twice_22>.2d
    shl v<fold_tail_22>.2d, v<fold_mix_22>.2d, #36
    ssra v<fold_main_22>.2d, v<fold_previous_22>.2d, #28
    add x<column_carry_349>, x<fold_raw_21>, x<column_carry_345>, asr #57
    ubfx x6, x<column_carry_345>, #12, #45
    ldp q<fold_even_24>, q<fold_odd_24>, [x1, #-160]
    usra v<fold_main_22>.2d, v<fold_tail_22>.2d, #7
    uzp2 v<fold_prevodd_24>.2d, v<fold_odd_22>.2d, v<fold_even_24>.2d
    orr x7, x6, x<column_carry_349>, lsl #45
    umov x<fold_raw_22>, v<fold_main_22>.d[0]
    addp v<fold_hor_24>.2d, v<fold_even_24>.2d, v<fold_odd_24>.2d
    ubfx x6, x<column_carry_349>, #19, #38
    sub v<fold_mix_24>.2d, v<fold_sum_24>.2d, v<fold_hor_24>.2d
    add x<column_carry_366>, x<fold_raw_22>, x<column_carry_349>, asr #57
    uzp1 v<fold_low_24>.2d, v<fold_even_24>.2d, v<fold_odd_24>.2d
    add v<fold_twice_24>.2d, v<fold_prevodd_24>.2d, v<fold_prevodd_24>.2d
    ext v<fold_previous_24>.16b, v<fold_mix_22>.16b, v<fold_mix_24>.16b, #8
    add v<fold_main_24>.2d, v<fold_low_24>.2d, v<fold_twice_24>.2d
    orr x6, x6, x<column_carry_366>, lsl #38
    umov x<fold_raw_23>, v<fold_main_22>.d[1]
    shl v<fold_tail_24>.2d, v<fold_mix_24>.2d, #36
    stp x7, x6, [x0, #-368]
    ssra v<fold_main_24>.2d, v<fold_previous_24>.2d, #28
    usra v<fold_main_24>.2d, v<fold_tail_24>.2d, #7
    add x<column_carry_370>, x<fold_raw_23>, x<column_carry_366>, asr #57
    lsl x6, x<column_carry_366>, #7
    umov x<fold_raw_24>, v<fold_main_24>.d[0]
    extr x7, x<column_carry_370>, x6, #33
    add x<column_carry_387>, x<fold_raw_24>, x<column_carry_370>, asr #57
    ubfx x6, x<column_carry_370>, #33, #24
    orr x6, x6, x<column_carry_387>, lsl #24
    stp x7, x6, [x0, #-352]
    ldp q<fold_even_26>, q<fold_odd_26>, [x1, #-128]
    ldp q<fold_sum_26>, q<fold_sum_28>, [x2, #64]
    uzp2 v<fold_prevodd_26>.2d, v<fold_odd_24>.2d, v<fold_even_26>.2d
    add v<fold_twice_26>.2d, v<fold_prevodd_26>.2d, v<fold_prevodd_26>.2d
    umov x<fold_raw_25>, v<fold_main_24>.d[1]
    addp v<fold_hor_26>.2d, v<fold_even_26>.2d, v<fold_odd_26>.2d
    sub v<fold_mix_26>.2d, v<fold_sum_26>.2d, v<fold_hor_26>.2d
    uzp1 v<fold_low_26>.2d, v<fold_even_26>.2d, v<fold_odd_26>.2d
    add v<fold_main_26>.2d, v<fold_low_26>.2d, v<fold_twice_26>.2d
    ext v<fold_previous_26>.16b, v<fold_mix_24>.16b, v<fold_mix_26>.16b, #8
    shl v<fold_tail_26>.2d, v<fold_mix_26>.2d, #36
    ssra v<fold_main_26>.2d, v<fold_previous_26>.2d, #28
    ldp q<fold_even_28>, q<fold_odd_28>, [x1, #-96]
    uzp2 v<fold_prevodd_28>.2d, v<fold_odd_26>.2d, v<fold_even_28>.2d
    add x<column_carry_391>, x<fold_raw_25>, x<column_carry_387>, asr #57
    lsl x6, x<column_carry_387>, #7
    usra v<fold_main_26>.2d, v<fold_tail_26>.2d, #7
    addp v<fold_hor_28>.2d, v<fold_even_28>.2d, v<fold_odd_28>.2d
    uzp1 v<fold_low_28>.2d, v<fold_even_28>.2d, v<fold_odd_28>.2d
    extr x7, x<column_carry_391>, x6, #47
    sub v<fold_mix_28>.2d, v<fold_sum_28>.2d, v<fold_hor_28>.2d
    add v<fold_twice_28>.2d, v<fold_prevodd_28>.2d, v<fold_prevodd_28>.2d
    add v<fold_main_28>.2d, v<fold_low_28>.2d, v<fold_twice_28>.2d
    ext v<fold_previous_28>.16b, v<fold_mix_26>.16b, v<fold_mix_28>.16b, #8
    lsl x6, x<column_carry_391>, #7
    umov x<fold_raw_26>, v<fold_main_26>.d[0]
    add x<column_carry_408>, x<fold_raw_26>, x<column_carry_391>, asr #57
    shl v<fold_tail_28>.2d, v<fold_mix_28>.2d, #36
    extr x6, x<column_carry_408>, x6, #54
    ssra v<fold_main_28>.2d, v<fold_previous_28>.2d, #28
    usra v<fold_main_28>.2d, v<fold_tail_28>.2d, #7
    umov x<fold_raw_27>, v<fold_main_26>.d[1]
    stp x7, x6, [x0, #-336]
    umov x<fold_raw_28>, v<fold_main_28>.d[0]
    add x<column_carry_412>, x<fold_raw_27>, x<column_carry_408>, asr #57
    ubfx x6, x<column_carry_408>, #54, #3
    bfi x6, x<column_carry_412>, #3, #57
    add x<column_carry_428>, x<fold_raw_28>, x<column_carry_412>, asr #57
    umov x<fold_raw_29>, v<fold_main_28>.d[1]
    add x<column_carry_431>, x<fold_raw_29>, x<column_carry_428>, asr #57
    orr x7, x6, x<column_carry_428>, lsl #60
    ubfx x6, x<column_carry_428>, #4, #53
    orr x6, x6, x<column_carry_431>, lsl #53
    stp x7, x6, [x0, #-320]
    ldp q<fold_even_30>, q<fold_odd_30>, [x1, #-64]
    uzp2 v<fold_prevodd_30>.2d, v<fold_odd_28>.2d, v<fold_even_30>.2d
    ldp q<fold_sum_30>, q<fold_sum_32>, [x2, #96]
    addp v<fold_hor_30>.2d, v<fold_even_30>.2d, v<fold_odd_30>.2d
    sub v<fold_mix_30>.2d, v<fold_sum_30>.2d, v<fold_hor_30>.2d
    add v<fold_twice_30>.2d, v<fold_prevodd_30>.2d, v<fold_prevodd_30>.2d
    uzp1 v<fold_low_30>.2d, v<fold_even_30>.2d, v<fold_odd_30>.2d
    ext v<fold_previous_30>.16b, v<fold_mix_28>.16b, v<fold_mix_30>.16b, #8
    add v<fold_main_30>.2d, v<fold_low_30>.2d, v<fold_twice_30>.2d
    ssra v<fold_main_30>.2d, v<fold_previous_30>.2d, #28
    shl v<fold_tail_30>.2d, v<fold_mix_30>.2d, #36
    ldp q<fold_even_32>, q<fold_odd_32>, [x1, #-32]
    ubfx x6, x<column_carry_431>, #11, #46
    usra v<fold_main_30>.2d, v<fold_tail_30>.2d, #7
    addp v<fold_hor_32>.2d, v<fold_even_32>.2d, v<fold_odd_32>.2d
    umov x<fold_raw_30>, v<fold_main_30>.d[0]
    uzp2 v<fold_prevodd_32>.2d, v<fold_odd_30>.2d, v<fold_even_32>.2d
    add v<fold_twice_32>.2d, v<fold_prevodd_32>.2d, v<fold_prevodd_32>.2d
    uzp1 v<fold_low_32>.2d, v<fold_even_32>.2d, v<fold_odd_32>.2d
    sub v<fold_mix_32>.2d, v<fold_sum_32>.2d, v<fold_hor_32>.2d
    add x<column_carry_449>, x<fold_raw_30>, x<column_carry_431>, asr #57
    ext v<fold_previous_32>.16b, v<fold_mix_30>.16b, v<fold_mix_32>.16b, #8
    add v<fold_main_32>.2d, v<fold_low_32>.2d, v<fold_twice_32>.2d
    umov x<fold_raw_31>, v<fold_main_30>.d[1]
    orr x7, x6, x<column_carry_449>, lsl #46
    add x<column_carry_452>, x<fold_raw_31>, x<column_carry_449>, asr #57
    ssra v<fold_main_32>.2d, v<fold_previous_32>.2d, #28
    shl v<fold_tail_32>.2d, v<fold_mix_32>.2d, #36
    ubfx x6, x<column_carry_449>, #18, #39
    orr x6, x6, x<column_carry_452>, lsl #39
    usra v<fold_main_32>.2d, v<fold_tail_32>.2d, #7
    umov x<fold_raw_32>, v<fold_main_32>.d[0]
    stp x7, x6, [x0, #-304]
    ubfx x6, x<column_carry_452>, #25, #32
    add x<column_carry_470>, x<fold_raw_32>, x<column_carry_452>, asr #57
    umov x<fold_raw_33>, v<fold_main_32>.d[1]
    orr x7, x6, x<column_carry_470>, lsl #32
    add x<column_carry_473>, x<fold_raw_33>, x<column_carry_470>, asr #57
    lsl x6, x<column_carry_470>, #7
    extr x6, x<column_carry_473>, x6, #39
    stp x7, x6, [x0, #-288]
    ldp q<fold_even_34>, q30, [x1, #0]
    ldr q<fold_sum_34>, [x2, #128]
    uzp2 v<fold_prevodd_34>.2d, v<fold_odd_32>.2d, v<fold_even_34>.2d
    addp v<fold_hor_34>.2d, v<fold_even_34>.2d, v30.2d
    add v<fold_twice_34>.2d, v<fold_prevodd_34>.2d, v<fold_prevodd_34>.2d
    uzp1 v<fold_low_34>.2d, v<fold_even_34>.2d, v30.2d
    sub v31.2d, v<fold_sum_34>.2d, v<fold_hor_34>.2d
    add v<fold_main_34>.2d, v<fold_low_34>.2d, v<fold_twice_34>.2d
    ext v<fold_previous_34>.16b, v<fold_mix_32>.16b, v31.16b, #8
    shl v<fold_tail_34>.2d, v31.2d, #36
    ubfx x6, x<column_carry_473>, #39, #18
    ssra v<fold_main_34>.2d, v<fold_previous_34>.2d, #28
    usra v<fold_main_34>.2d, v<fold_tail_34>.2d, #7
    umov x<fold_raw_34>, v<fold_main_34>.d[0]
    umov x<fold_raw_35>, v<fold_main_34>.d[1]
    add x<column_carry_491>, x<fold_raw_34>, x<column_carry_473>, asr #57
    orr x7, x6, x<column_carry_491>, lsl #18
    lsl x6, x<column_carry_491>, #7
    add x5, x<fold_raw_35>, x<column_carry_491>, asr #57
    extr x6, x5, x6, #53
    stp x7, x6, [x0, #-272]
    ubfx x6, x5, #53, #4
slothy_zone1_end:
    // Fold columns 36 to 53.
slothy_zone2_begin:
    ldp q<fold_even_36>, q<fold_odd_36>, [x1, #32]
    addp v<fold_hor_36>.2d, v<fold_even_36>.2d, v<fold_odd_36>.2d
    uzp2 v<fold_prevodd_36>.2d, v30.2d, v<fold_even_36>.2d
    ldp q<fold_sum_36>, q<fold_sum_38>, [x2, #144]
    add v<fold_twice_36>.2d, v<fold_prevodd_36>.2d, v<fold_prevodd_36>.2d
    sub v<fold_mix_36>.2d, v<fold_sum_36>.2d, v<fold_hor_36>.2d
    uzp1 v<fold_low_36>.2d, v<fold_even_36>.2d, v<fold_odd_36>.2d
    ext v<fold_previous_36>.16b, v31.16b, v<fold_mix_36>.16b, #8
    add v<fold_main_36>.2d, v<fold_low_36>.2d, v<fold_twice_36>.2d
    ldp q<fold_even_38>, q<fold_odd_38>, [x1, #64]
    uzp2 v<fold_prevodd_38>.2d, v<fold_odd_36>.2d, v<fold_even_38>.2d
    ssra v<fold_main_36>.2d, v<fold_previous_36>.2d, #28
    shl v<fold_tail_36>.2d, v<fold_mix_36>.2d, #36
    add v<fold_twice_38>.2d, v<fold_prevodd_38>.2d, v<fold_prevodd_38>.2d
    usra v<fold_main_36>.2d, v<fold_tail_36>.2d, #7
    addp v<fold_hor_38>.2d, v<fold_even_38>.2d, v<fold_odd_38>.2d
    uzp1 v<fold_low_38>.2d, v<fold_even_38>.2d, v<fold_odd_38>.2d
    sub v<fold_mix_38>.2d, v<fold_sum_38>.2d, v<fold_hor_38>.2d
    ext v<fold_previous_38>.16b, v<fold_mix_36>.16b, v<fold_mix_38>.16b, #8
    add v<fold_main_38>.2d, v<fold_low_38>.2d, v<fold_twice_38>.2d
    umov x<fold_raw_36>, v<fold_main_36>.d[0]
    add x<column_carry_515>, x<fold_raw_36>, x5, asr #57
    shl v<fold_tail_38>.2d, v<fold_mix_38>.2d, #36
    ssra v<fold_main_38>.2d, v<fold_previous_38>.2d, #28
    umov x<fold_raw_37>, v<fold_main_36>.d[1]
    add x<column_carry_517>, x<fold_raw_37>, x<column_carry_515>, asr #57
    usra v<fold_main_38>.2d, v<fold_tail_38>.2d, #7
    bfi x6, x<column_carry_515>, #4, #57
    umov x<fold_raw_38>, v<fold_main_38>.d[0]
    orr x7, x6, x<column_carry_517>, lsl #61
    add x<column_carry_534>, x<fold_raw_38>, x<column_carry_517>, asr #57
    lsl x6, x<column_carry_517>, #7
    extr x6, x<column_carry_534>, x6, #10
    stp x7, x6, [x0, #-256]
    ldp q<fold_even_40>, q<fold_odd_40>, [x1, #96]
    ldp q<fold_sum_40>, q<fold_sum_42>, [x2, #176]
    uzp2 v<fold_prevodd_40>.2d, v<fold_odd_38>.2d, v<fold_even_40>.2d
    add v<fold_twice_40>.2d, v<fold_prevodd_40>.2d, v<fold_prevodd_40>.2d
    umov x<fold_raw_39>, v<fold_main_38>.d[1]
    addp v<fold_hor_40>.2d, v<fold_even_40>.2d, v<fold_odd_40>.2d
    sub v<fold_mix_40>.2d, v<fold_sum_40>.2d, v<fold_hor_40>.2d
    uzp1 v<fold_low_40>.2d, v<fold_even_40>.2d, v<fold_odd_40>.2d
    ext v<fold_previous_40>.16b, v<fold_mix_38>.16b, v<fold_mix_40>.16b, #8
    add v<fold_main_40>.2d, v<fold_low_40>.2d, v<fold_twice_40>.2d
    shl v<fold_tail_40>.2d, v<fold_mix_40>.2d, #36
    ssra v<fold_main_40>.2d, v<fold_previous_40>.2d, #28
    add x<column_carry_538>, x<fold_raw_39>, x<column_carry_534>, asr #57
    ubfx x6, x<column_carry_534>, #10, #47
    ldp q<fold_even_42>, q<fold_odd_42>, [x1, #128]
    usra v<fold_main_40>.2d, v<fold_tail_40>.2d, #7
    uzp2 v<fold_prevodd_42>.2d, v<fold_odd_40>.2d, v<fold_even_42>.2d
    orr x7, x6, x<column_carry_538>, lsl #47
    umov x<fold_raw_40>, v<fold_main_40>.d[0]
    addp v<fold_hor_42>.2d, v<fold_even_42>.2d, v<fold_odd_42>.2d
    ubfx x6, x<column_carry_538>, #17, #40
    sub v<fold_mix_42>.2d, v<fold_sum_42>.2d, v<fold_hor_42>.2d
    add x<column_carry_555>, x<fold_raw_40>, x<column_carry_538>, asr #57
    uzp1 v<fold_low_42>.2d, v<fold_even_42>.2d, v<fold_odd_42>.2d
    add v<fold_twice_42>.2d, v<fold_prevodd_42>.2d, v<fold_prevodd_42>.2d
    ext v<fold_previous_42>.16b, v<fold_mix_40>.16b, v<fold_mix_42>.16b, #8
    add v<fold_main_42>.2d, v<fold_low_42>.2d, v<fold_twice_42>.2d
    orr x6, x6, x<column_carry_555>, lsl #40
    umov x<fold_raw_41>, v<fold_main_40>.d[1]
    shl v<fold_tail_42>.2d, v<fold_mix_42>.2d, #36
    stp x7, x6, [x0, #-240]
    ssra v<fold_main_42>.2d, v<fold_previous_42>.2d, #28
    usra v<fold_main_42>.2d, v<fold_tail_42>.2d, #7
    add x<column_carry_559>, x<fold_raw_41>, x<column_carry_555>, asr #57
    ubfx x6, x<column_carry_555>, #24, #33
    umov x<fold_raw_42>, v<fold_main_42>.d[0]
    orr x7, x6, x<column_carry_559>, lsl #33
    add x<column_carry_576>, x<fold_raw_42>, x<column_carry_559>, asr #57
    ubfx x6, x<column_carry_559>, #31, #26
    orr x6, x6, x<column_carry_576>, lsl #26
    stp x7, x6, [x0, #-224]
    ldp q<fold_even_44>, q<fold_odd_44>, [x1, #160]
    ldp q<fold_sum_44>, q<fold_sum_46>, [x2, #208]
    uzp2 v<fold_prevodd_44>.2d, v<fold_odd_42>.2d, v<fold_even_44>.2d
    add v<fold_twice_44>.2d, v<fold_prevodd_44>.2d, v<fold_prevodd_44>.2d
    umov x<fold_raw_43>, v<fold_main_42>.d[1]
    addp v<fold_hor_44>.2d, v<fold_even_44>.2d, v<fold_odd_44>.2d
    sub v<fold_mix_44>.2d, v<fold_sum_44>.2d, v<fold_hor_44>.2d
    uzp1 v<fold_low_44>.2d, v<fold_even_44>.2d, v<fold_odd_44>.2d
    add v<fold_main_44>.2d, v<fold_low_44>.2d, v<fold_twice_44>.2d
    ext v<fold_previous_44>.16b, v<fold_mix_42>.16b, v<fold_mix_44>.16b, #8
    shl v<fold_tail_44>.2d, v<fold_mix_44>.2d, #36
    ssra v<fold_main_44>.2d, v<fold_previous_44>.2d, #28
    ldp q<fold_even_46>, q<fold_odd_46>, [x1, #192]
    uzp2 v<fold_prevodd_46>.2d, v<fold_odd_44>.2d, v<fold_even_46>.2d
    add x<column_carry_580>, x<fold_raw_43>, x<column_carry_576>, asr #57
    lsl x6, x<column_carry_576>, #7
    usra v<fold_main_44>.2d, v<fold_tail_44>.2d, #7
    addp v<fold_hor_46>.2d, v<fold_even_46>.2d, v<fold_odd_46>.2d
    uzp1 v<fold_low_46>.2d, v<fold_even_46>.2d, v<fold_odd_46>.2d
    extr x7, x<column_carry_580>, x6, #45
    sub v<fold_mix_46>.2d, v<fold_sum_46>.2d, v<fold_hor_46>.2d
    add v<fold_twice_46>.2d, v<fold_prevodd_46>.2d, v<fold_prevodd_46>.2d
    add v<fold_main_46>.2d, v<fold_low_46>.2d, v<fold_twice_46>.2d
    ext v<fold_previous_46>.16b, v<fold_mix_44>.16b, v<fold_mix_46>.16b, #8
    ubfx x6, x<column_carry_580>, #45, #12
    umov x<fold_raw_44>, v<fold_main_44>.d[0]
    add x<column_carry_597>, x<fold_raw_44>, x<column_carry_580>, asr #57
    shl v<fold_tail_46>.2d, v<fold_mix_46>.2d, #36
    orr x6, x6, x<column_carry_597>, lsl #12
    ssra v<fold_main_46>.2d, v<fold_previous_46>.2d, #28
    usra v<fold_main_46>.2d, v<fold_tail_46>.2d, #7
    umov x<fold_raw_45>, v<fold_main_44>.d[1]
    stp x7, x6, [x0, #-208]
    umov x<fold_raw_46>, v<fold_main_46>.d[0]
    add x<column_carry_601>, x<fold_raw_45>, x<column_carry_597>, asr #57
    ubfx x6, x<column_carry_597>, #52, #5
    bfi x6, x<column_carry_601>, #5, #57
    add x<column_carry_617>, x<fold_raw_46>, x<column_carry_601>, asr #57
    umov x<fold_raw_47>, v<fold_main_46>.d[1]
    add x<column_carry_620>, x<fold_raw_47>, x<column_carry_617>, asr #57
    orr x7, x6, x<column_carry_617>, lsl #62
    lsl x6, x<column_carry_617>, #7
    extr x6, x<column_carry_620>, x6, #9
    stp x7, x6, [x0, #-192]
    ldp q<fold_even_48>, q<fold_odd_48>, [x1, #224]
    uzp2 v<fold_prevodd_48>.2d, v<fold_odd_46>.2d, v<fold_even_48>.2d
    ldp q<fold_sum_48>, q<fold_sum_50>, [x2, #240]
    addp v<fold_hor_48>.2d, v<fold_even_48>.2d, v<fold_odd_48>.2d
    sub v<fold_mix_48>.2d, v<fold_sum_48>.2d, v<fold_hor_48>.2d
    add v<fold_twice_48>.2d, v<fold_prevodd_48>.2d, v<fold_prevodd_48>.2d
    uzp1 v<fold_low_48>.2d, v<fold_even_48>.2d, v<fold_odd_48>.2d
    ext v<fold_previous_48>.16b, v<fold_mix_46>.16b, v<fold_mix_48>.16b, #8
    add v<fold_main_48>.2d, v<fold_low_48>.2d, v<fold_twice_48>.2d
    ssra v<fold_main_48>.2d, v<fold_previous_48>.2d, #28
    shl v<fold_tail_48>.2d, v<fold_mix_48>.2d, #36
    ldp q<fold_even_50>, q<fold_odd_50>, [x1, #256]
    lsl x6, x<column_carry_620>, #7
    usra v<fold_main_48>.2d, v<fold_tail_48>.2d, #7
    addp v<fold_hor_50>.2d, v<fold_even_50>.2d, v<fold_odd_50>.2d
    umov x<fold_raw_48>, v<fold_main_48>.d[0]
    uzp2 v<fold_prevodd_50>.2d, v<fold_odd_48>.2d, v<fold_even_50>.2d
    add v<fold_twice_50>.2d, v<fold_prevodd_50>.2d, v<fold_prevodd_50>.2d
    uzp1 v<fold_low_50>.2d, v<fold_even_50>.2d, v<fold_odd_50>.2d
    sub v<fold_mix_50>.2d, v<fold_sum_50>.2d, v<fold_hor_50>.2d
    add x<column_carry_638>, x<fold_raw_48>, x<column_carry_620>, asr #57
    ext v<fold_previous_50>.16b, v<fold_mix_48>.16b, v<fold_mix_50>.16b, #8
    add v<fold_main_50>.2d, v<fold_low_50>.2d, v<fold_twice_50>.2d
    umov x<fold_raw_49>, v<fold_main_48>.d[1]
    extr x7, x<column_carry_638>, x6, #16
    add x<column_carry_641>, x<fold_raw_49>, x<column_carry_638>, asr #57
    ssra v<fold_main_50>.2d, v<fold_previous_50>.2d, #28
    shl v<fold_tail_50>.2d, v<fold_mix_50>.2d, #36
    ubfx x6, x<column_carry_638>, #16, #41
    orr x6, x6, x<column_carry_641>, lsl #41
    usra v<fold_main_50>.2d, v<fold_tail_50>.2d, #7
    umov x<fold_raw_50>, v<fold_main_50>.d[0]
    stp x7, x6, [x0, #-176]
    ubfx x6, x<column_carry_641>, #23, #34
    add x<column_carry_659>, x<fold_raw_50>, x<column_carry_641>, asr #57
    umov x<fold_raw_51>, v<fold_main_50>.d[1]
    orr x7, x6, x<column_carry_659>, lsl #34
    add x<column_carry_662>, x<fold_raw_51>, x<column_carry_659>, asr #57
    ubfx x6, x<column_carry_659>, #30, #27
    orr x6, x6, x<column_carry_662>, lsl #27
    stp x7, x6, [x0, #-160]
    ldp q<fold_even_52>, q30, [x1, #288]
    ldr q<fold_sum_52>, [x2, #272]
    uzp2 v<fold_prevodd_52>.2d, v<fold_odd_50>.2d, v<fold_even_52>.2d
    addp v<fold_hor_52>.2d, v<fold_even_52>.2d, v30.2d
    add v<fold_twice_52>.2d, v<fold_prevodd_52>.2d, v<fold_prevodd_52>.2d
    uzp1 v<fold_low_52>.2d, v<fold_even_52>.2d, v30.2d
    sub v31.2d, v<fold_sum_52>.2d, v<fold_hor_52>.2d
    add v<fold_main_52>.2d, v<fold_low_52>.2d, v<fold_twice_52>.2d
    ext v<fold_previous_52>.16b, v<fold_mix_50>.16b, v31.16b, #8
    shl v<fold_tail_52>.2d, v31.2d, #36
    ubfx x6, x<column_carry_662>, #37, #20
    ssra v<fold_main_52>.2d, v<fold_previous_52>.2d, #28
    usra v<fold_main_52>.2d, v<fold_tail_52>.2d, #7
    umov x<fold_raw_52>, v<fold_main_52>.d[0]
    umov x<fold_raw_53>, v<fold_main_52>.d[1]
    add x<column_carry_680>, x<fold_raw_52>, x<column_carry_662>, asr #57
    orr x7, x6, x<column_carry_680>, lsl #20
    lsl x6, x<column_carry_680>, #7
    add x5, x<fold_raw_53>, x<column_carry_680>, asr #57
    extr x6, x5, x6, #51
    stp x7, x6, [x0, #-144]
    ubfx x6, x5, #51, #6
slothy_zone2_end:
    add x1, x23, #2, lsl #12
    add x1, x1, #3152
    add x2, x1, #1616
    // Fold columns 54 to 71.
slothy_zone3_begin:
    ldp q<fold_even_54>, q<fold_odd_54>, [x1, #-256]
    addp v<fold_hor_54>.2d, v<fold_even_54>.2d, v<fold_odd_54>.2d
    uzp2 v<fold_prevodd_54>.2d, v30.2d, v<fold_even_54>.2d
    ldp q<fold_sum_54>, q<fold_sum_56>, [x2, #0]
    add v<fold_twice_54>.2d, v<fold_prevodd_54>.2d, v<fold_prevodd_54>.2d
    sub v<fold_mix_54>.2d, v<fold_sum_54>.2d, v<fold_hor_54>.2d
    uzp1 v<fold_low_54>.2d, v<fold_even_54>.2d, v<fold_odd_54>.2d
    ext v<fold_previous_54>.16b, v31.16b, v<fold_mix_54>.16b, #8
    add v<fold_main_54>.2d, v<fold_low_54>.2d, v<fold_twice_54>.2d
    ldp q<fold_even_56>, q<fold_odd_56>, [x1, #-224]
    uzp2 v<fold_prevodd_56>.2d, v<fold_odd_54>.2d, v<fold_even_56>.2d
    ssra v<fold_main_54>.2d, v<fold_previous_54>.2d, #28
    shl v<fold_tail_54>.2d, v<fold_mix_54>.2d, #36
    add v<fold_twice_56>.2d, v<fold_prevodd_56>.2d, v<fold_prevodd_56>.2d
    usra v<fold_main_54>.2d, v<fold_tail_54>.2d, #7
    addp v<fold_hor_56>.2d, v<fold_even_56>.2d, v<fold_odd_56>.2d
    uzp1 v<fold_low_56>.2d, v<fold_even_56>.2d, v<fold_odd_56>.2d
    sub v<fold_mix_56>.2d, v<fold_sum_56>.2d, v<fold_hor_56>.2d
    ext v<fold_previous_56>.16b, v<fold_mix_54>.16b, v<fold_mix_56>.16b, #8
    add v<fold_main_56>.2d, v<fold_low_56>.2d, v<fold_twice_56>.2d
    umov x<fold_raw_54>, v<fold_main_54>.d[0]
    add x<column_carry_707>, x<fold_raw_54>, x5, asr #57
    shl v<fold_tail_56>.2d, v<fold_mix_56>.2d, #36
    ssra v<fold_main_56>.2d, v<fold_previous_56>.2d, #28
    umov x<fold_raw_55>, v<fold_main_54>.d[1]
    add x<column_carry_709>, x<fold_raw_55>, x<column_carry_707>, asr #57
    usra v<fold_main_56>.2d, v<fold_tail_56>.2d, #7
    bfi x6, x<column_carry_707>, #6, #57
    umov x<fold_raw_56>, v<fold_main_56>.d[0]
    orr x7, x6, x<column_carry_709>, lsl #63
    add x<column_carry_726>, x<fold_raw_56>, x<column_carry_709>, asr #57
    ubfx x6, x<column_carry_709>, #1, #56
    orr x6, x6, x<column_carry_726>, lsl #56
    stp x7, x6, [x0, #-128]
    ldp q<fold_even_58>, q<fold_odd_58>, [x1, #-192]
    ldp q<fold_sum_58>, q<fold_sum_60>, [x2, #32]
    uzp2 v<fold_prevodd_58>.2d, v<fold_odd_56>.2d, v<fold_even_58>.2d
    add v<fold_twice_58>.2d, v<fold_prevodd_58>.2d, v<fold_prevodd_58>.2d
    umov x<fold_raw_57>, v<fold_main_56>.d[1]
    addp v<fold_hor_58>.2d, v<fold_even_58>.2d, v<fold_odd_58>.2d
    sub v<fold_mix_58>.2d, v<fold_sum_58>.2d, v<fold_hor_58>.2d
    uzp1 v<fold_low_58>.2d, v<fold_even_58>.2d, v<fold_odd_58>.2d
    ext v<fold_previous_58>.16b, v<fold_mix_56>.16b, v<fold_mix_58>.16b, #8
    add v<fold_main_58>.2d, v<fold_low_58>.2d, v<fold_twice_58>.2d
    shl v<fold_tail_58>.2d, v<fold_mix_58>.2d, #36
    ssra v<fold_main_58>.2d, v<fold_previous_58>.2d, #28
    add x<column_carry_730>, x<fold_raw_57>, x<column_carry_726>, asr #57
    lsl x6, x<column_carry_726>, #7
    ldp q<fold_even_60>, q<fold_odd_60>, [x1, #-160]
    usra v<fold_main_58>.2d, v<fold_tail_58>.2d, #7
    uzp2 v<fold_prevodd_60>.2d, v<fold_odd_58>.2d, v<fold_even_60>.2d
    extr x7, x<column_carry_730>, x6, #15
    umov x<fold_raw_58>, v<fold_main_58>.d[0]
    addp v<fold_hor_60>.2d, v<fold_even_60>.2d, v<fold_odd_60>.2d
    lsl x6, x<column_carry_730>, #7
    sub v<fold_mix_60>.2d, v<fold_sum_60>.2d, v<fold_hor_60>.2d
    add x<column_carry_747>, x<fold_raw_58>, x<column_carry_730>, asr #57
    uzp1 v<fold_low_60>.2d, v<fold_even_60>.2d, v<fold_odd_60>.2d
    add v<fold_twice_60>.2d, v<fold_prevodd_60>.2d, v<fold_prevodd_60>.2d
    ext v<fold_previous_60>.16b, v<fold_mix_58>.16b, v<fold_mix_60>.16b, #8
    add v<fold_main_60>.2d, v<fold_low_60>.2d, v<fold_twice_60>.2d
    extr x6, x<column_carry_747>, x6, #22
    umov x<fold_raw_59>, v<fold_main_58>.d[1]
    shl v<fold_tail_60>.2d, v<fold_mix_60>.2d, #36
    stp x7, x6, [x0, #-112]
    ssra v<fold_main_60>.2d, v<fold_previous_60>.2d, #28
    usra v<fold_main_60>.2d, v<fold_tail_60>.2d, #7
    add x<column_carry_751>, x<fold_raw_59>, x<column_carry_747>, asr #57
    ubfx x6, x<column_carry_747>, #22, #35
    umov x<fold_raw_60>, v<fold_main_60>.d[0]
    orr x7, x6, x<column_carry_751>, lsl #35
    add x<column_carry_768>, x<fold_raw_60>, x<column_carry_751>, asr #57
    ubfx x6, x<column_carry_751>, #29, #28
    orr x6, x6, x<column_carry_768>, lsl #28
    stp x7, x6, [x0, #-96]
    ldp q<fold_even_62>, q<fold_odd_62>, [x1, #-128]
    ldp q<fold_sum_62>, q<fold_sum_64>, [x2, #64]
    uzp2 v<fold_prevodd_62>.2d, v<fold_odd_60>.2d, v<fold_even_62>.2d
    add v<fold_twice_62>.2d, v<fold_prevodd_62>.2d, v<fold_prevodd_62>.2d
    umov x<fold_raw_61>, v<fold_main_60>.d[1]
    addp v<fold_hor_62>.2d, v<fold_even_62>.2d, v<fold_odd_62>.2d
    sub v<fold_mix_62>.2d, v<fold_sum_62>.2d, v<fold_hor_62>.2d
    uzp1 v<fold_low_62>.2d, v<fold_even_62>.2d, v<fold_odd_62>.2d
    add v<fold_main_62>.2d, v<fold_low_62>.2d, v<fold_twice_62>.2d
    ext v<fold_previous_62>.16b, v<fold_mix_60>.16b, v<fold_mix_62>.16b, #8
    shl v<fold_tail_62>.2d, v<fold_mix_62>.2d, #36
    ssra v<fold_main_62>.2d, v<fold_previous_62>.2d, #28
    ldp q<fold_even_64>, q<fold_odd_64>, [x1, #-96]
    uzp2 v<fold_prevodd_64>.2d, v<fold_odd_62>.2d, v<fold_even_64>.2d
    add x<column_carry_772>, x<fold_raw_61>, x<column_carry_768>, asr #57
    ubfx x6, x<column_carry_768>, #36, #21
    usra v<fold_main_62>.2d, v<fold_tail_62>.2d, #7
    addp v<fold_hor_64>.2d, v<fold_even_64>.2d, v<fold_odd_64>.2d
    uzp1 v<fold_low_64>.2d, v<fold_even_64>.2d, v<fold_odd_64>.2d
    orr x7, x6, x<column_carry_772>, lsl #21
    sub v<fold_mix_64>.2d, v<fold_sum_64>.2d, v<fold_hor_64>.2d
    add v<fold_twice_64>.2d, v<fold_prevodd_64>.2d, v<fold_prevodd_64>.2d
    umov x<fold_raw_62>, v<fold_main_62>.d[0]
    add v<fold_main_64>.2d, v<fold_low_64>.2d, v<fold_twice_64>.2d
    ext v<fold_previous_64>.16b, v<fold_mix_62>.16b, v<fold_mix_64>.16b, #8
    ubfx x6, x<column_carry_772>, #43, #14
    add x<column_carry_789>, x<fold_raw_62>, x<column_carry_772>, asr #57
    shl v<fold_tail_64>.2d, v<fold_mix_64>.2d, #36
    orr x6, x6, x<column_carry_789>, lsl #14
    ssra v<fold_main_64>.2d, v<fold_previous_64>.2d, #28
    usra v<fold_main_64>.2d, v<fold_tail_64>.2d, #7
    umov x<fold_raw_63>, v<fold_main_62>.d[1]
    stp x7, x6, [x0, #-80]
    umov x<fold_raw_64>, v<fold_main_64>.d[0]
    add x<column_carry_793>, x<fold_raw_63>, x<column_carry_789>, asr #57
    lsl x6, x<column_carry_789>, #7
    extr x7, x<column_carry_793>, x6, #57
    umov x<fold_raw_65>, v<fold_main_64>.d[1]
    add x<column_carry_809>, x<fold_raw_64>, x<column_carry_793>, asr #57
    and x6, x<column_carry_809>, #0x1ffffffffffffff
    add x<column_carry_811>, x<fold_raw_65>, x<column_carry_809>, asr #57
    orr x6, x6, x<column_carry_811>, lsl #57
    stp x7, x6, [x0, #-64]
    ldp q<fold_even_66>, q<fold_odd_66>, [x1, #-64]
    addp v<fold_hor_66>.2d, v<fold_even_66>.2d, v<fold_odd_66>.2d
    ldp q<fold_sum_66>, q<fold_sum_68>, [x2, #96]
    uzp2 v<fold_prevodd_66>.2d, v<fold_odd_64>.2d, v<fold_even_66>.2d
    add v<fold_twice_66>.2d, v<fold_prevodd_66>.2d, v<fold_prevodd_66>.2d
    uzp1 v<fold_low_66>.2d, v<fold_even_66>.2d, v<fold_odd_66>.2d
    sub v<fold_mix_66>.2d, v<fold_sum_66>.2d, v<fold_hor_66>.2d
    ext v<fold_previous_66>.16b, v<fold_mix_64>.16b, v<fold_mix_66>.16b, #8
    add v<fold_main_66>.2d, v<fold_low_66>.2d, v<fold_twice_66>.2d
    shl v<fold_tail_66>.2d, v<fold_mix_66>.2d, #36
    ssra v<fold_main_66>.2d, v<fold_previous_66>.2d, #28
    ldp q<fold_even_68>, q<fold_odd_68>, [x1, #-32]
    usra v<fold_main_66>.2d, v<fold_tail_66>.2d, #7
    addp v<fold_hor_68>.2d, v<fold_even_68>.2d, v<fold_odd_68>.2d
    uzp2 v<fold_prevodd_68>.2d, v<fold_odd_66>.2d, v<fold_even_68>.2d
    umov x<fold_raw_66>, v<fold_main_66>.d[0]
    sub v<fold_mix_68>.2d, v<fold_sum_68>.2d, v<fold_hor_68>.2d
    uzp1 v<fold_low_68>.2d, v<fold_even_68>.2d, v<fold_odd_68>.2d
    add x<column_carry_829>, x<fold_raw_66>, x<column_carry_811>, asr #57
    lsl x6, x<column_carry_811>, #7
    add v<fold_twice_68>.2d, v<fold_prevodd_68>.2d, v<fold_prevodd_68>.2d
    add v<fold_main_68>.2d, v<fold_low_68>.2d, v<fold_twice_68>.2d
    umov x<fold_raw_67>, v<fold_main_66>.d[1]
    ext v<fold_previous_68>.16b, v<fold_mix_66>.16b, v<fold_mix_68>.16b, #8
    extr x7, x<column_carry_829>, x6, #14
    shl v<fold_tail_68>.2d, v<fold_mix_68>.2d, #36
    ssra v<fold_main_68>.2d, v<fold_previous_68>.2d, #28
    lsl x6, x<column_carry_829>, #7
    add x<column_carry_832>, x<fold_raw_67>, x<column_carry_829>, asr #57
    extr x6, x<column_carry_832>, x6, #21
    usra v<fold_main_68>.2d, v<fold_tail_68>.2d, #7
    umov x<fold_raw_68>, v<fold_main_68>.d[0]
    stp x7, x6, [x0, #-48]
    add x<column_carry_850>, x<fold_raw_68>, x<column_carry_832>, asr #57
    ubfx x6, x<column_carry_832>, #21, #36
    umov x<fold_raw_69>, v<fold_main_68>.d[1]
    orr x7, x6, x<column_carry_850>, lsl #36
    ubfx x6, x<column_carry_850>, #28, #29
    add x<column_carry_853>, x<fold_raw_69>, x<column_carry_850>, asr #57
    orr x6, x6, x<column_carry_853>, lsl #29
    stp x7, x6, [x0, #-32]
    ldp q<fold_even_70>, q30, [x1, #0]
    addp v<fold_hor_70>.2d, v<fold_even_70>.2d, v30.2d
    ldr q<fold_sum_70>, [x2, #128]
    uzp2 v<fold_prevodd_70>.2d, v<fold_odd_68>.2d, v<fold_even_70>.2d
    add v<fold_twice_70>.2d, v<fold_prevodd_70>.2d, v<fold_prevodd_70>.2d
    sub v31.2d, v<fold_sum_70>.2d, v<fold_hor_70>.2d
    uzp1 v<fold_low_70>.2d, v<fold_even_70>.2d, v30.2d
    ext v<fold_previous_70>.16b, v<fold_mix_68>.16b, v31.16b, #8
    add v<fold_main_70>.2d, v<fold_low_70>.2d, v<fold_twice_70>.2d
    shl v<fold_tail_70>.2d, v31.2d, #36
    ssra v<fold_main_70>.2d, v<fold_previous_70>.2d, #28
    usra v<fold_main_70>.2d, v<fold_tail_70>.2d, #7
    umov x<fold_raw_70>, v<fold_main_70>.d[0]
    ubfx x6, x<column_carry_853>, #35, #22
    add x<column_carry_871>, x<fold_raw_70>, x<column_carry_853>, asr #57
    orr x7, x6, x<column_carry_871>, lsl #22
    umov x<fold_raw_71>, v<fold_main_70>.d[1]
    add x5, x<fold_raw_71>, x<column_carry_871>, asr #57
    ubfx x6, x<column_carry_871>, #42, #15
    orr x6, x6, x5, lsl #15
    stp x7, x6, [x0, #-16]
    lsl x6, x5, #7
slothy_zone3_end:
    add x1, x23, #2, lsl #12
    add x1, x1, #3440
    add x2, x1, #1472
    // Fold columns 72 to 89.
slothy_zone4_begin:
    ldp q<fold_even_72>, q<fold_odd_72>, [x1, #-256]
    addp v<fold_hor_72>.2d, v<fold_even_72>.2d, v<fold_odd_72>.2d
    uzp2 v<fold_prevodd_72>.2d, v30.2d, v<fold_even_72>.2d
    ldp q<fold_sum_72>, q<fold_sum_74>, [x2, #0]
    add v<fold_twice_72>.2d, v<fold_prevodd_72>.2d, v<fold_prevodd_72>.2d
    sub v<fold_mix_72>.2d, v<fold_sum_72>.2d, v<fold_hor_72>.2d
    uzp1 v<fold_low_72>.2d, v<fold_even_72>.2d, v<fold_odd_72>.2d
    ext v<fold_previous_72>.16b, v31.16b, v<fold_mix_72>.16b, #8
    add v<fold_main_72>.2d, v<fold_low_72>.2d, v<fold_twice_72>.2d
    ldp q<fold_even_74>, q<fold_odd_74>, [x1, #-224]
    uzp2 v<fold_prevodd_74>.2d, v<fold_odd_72>.2d, v<fold_even_74>.2d
    ssra v<fold_main_72>.2d, v<fold_previous_72>.2d, #28
    shl v<fold_tail_72>.2d, v<fold_mix_72>.2d, #36
    add v<fold_twice_74>.2d, v<fold_prevodd_74>.2d, v<fold_prevodd_74>.2d
    usra v<fold_main_72>.2d, v<fold_tail_72>.2d, #7
    addp v<fold_hor_74>.2d, v<fold_even_74>.2d, v<fold_odd_74>.2d
    uzp1 v<fold_low_74>.2d, v<fold_even_74>.2d, v<fold_odd_74>.2d
    sub v<fold_mix_74>.2d, v<fold_sum_74>.2d, v<fold_hor_74>.2d
    ext v<fold_previous_74>.16b, v<fold_mix_72>.16b, v<fold_mix_74>.16b, #8
    add v<fold_main_74>.2d, v<fold_low_74>.2d, v<fold_twice_74>.2d
    umov x<fold_raw_72>, v<fold_main_72>.d[0]
    add x<column_carry_898>, x<fold_raw_72>, x5, asr #57
    shl v<fold_tail_74>.2d, v<fold_mix_74>.2d, #36
    ssra v<fold_main_74>.2d, v<fold_previous_74>.2d, #28
    usra v<fold_main_74>.2d, v<fold_tail_74>.2d, #7
    extr x7, x<column_carry_898>, x6, #56
    umov x<fold_raw_73>, v<fold_main_72>.d[1]
    umov x<fold_raw_74>, v<fold_main_74>.d[0]
    ubfx x6, x<column_carry_898>, #56, #1
    add x<column_carry_901>, x<fold_raw_73>, x<column_carry_898>, asr #57
    add x<column_carry_917>, x<fold_raw_74>, x<column_carry_901>, asr #57
    bfi x6, x<column_carry_901>, #1, #57
    orr x6, x6, x<column_carry_917>, lsl #58
    stp x7, x6, [x0, #0]
    ldp q<fold_even_76>, q<fold_odd_76>, [x1, #-192]
    ldp q<fold_sum_76>, q<fold_sum_78>, [x2, #32]
    uzp2 v<fold_prevodd_76>.2d, v<fold_odd_74>.2d, v<fold_even_76>.2d
    add v<fold_twice_76>.2d, v<fold_prevodd_76>.2d, v<fold_prevodd_76>.2d
    umov x<fold_raw_75>, v<fold_main_74>.d[1]
    addp v<fold_hor_76>.2d, v<fold_even_76>.2d, v<fold_odd_76>.2d
    sub v<fold_mix_76>.2d, v<fold_sum_76>.2d, v<fold_hor_76>.2d
    uzp1 v<fold_low_76>.2d, v<fold_even_76>.2d, v<fold_odd_76>.2d
    ext v<fold_previous_76>.16b, v<fold_mix_74>.16b, v<fold_mix_76>.16b, #8
    add v<fold_main_76>.2d, v<fold_low_76>.2d, v<fold_twice_76>.2d
    shl v<fold_tail_76>.2d, v<fold_mix_76>.2d, #36
    ssra v<fold_main_76>.2d, v<fold_previous_76>.2d, #28
    add x<column_carry_921>, x<fold_raw_75>, x<column_carry_917>, asr #57
    ubfx x6, x<column_carry_917>, #6, #51
    ldp q<fold_even_78>, q<fold_odd_78>, [x1, #-160]
    usra v<fold_main_76>.2d, v<fold_tail_76>.2d, #7
    uzp2 v<fold_prevodd_78>.2d, v<fold_odd_76>.2d, v<fold_even_78>.2d
    orr x7, x6, x<column_carry_921>, lsl #51
    umov x<fold_raw_76>, v<fold_main_76>.d[0]
    addp v<fold_hor_78>.2d, v<fold_even_78>.2d, v<fold_odd_78>.2d
    lsl x6, x<column_carry_921>, #7
    sub v<fold_mix_78>.2d, v<fold_sum_78>.2d, v<fold_hor_78>.2d
    add x<column_carry_938>, x<fold_raw_76>, x<column_carry_921>, asr #57
    uzp1 v<fold_low_78>.2d, v<fold_even_78>.2d, v<fold_odd_78>.2d
    add v<fold_twice_78>.2d, v<fold_prevodd_78>.2d, v<fold_prevodd_78>.2d
    ext v<fold_previous_78>.16b, v<fold_mix_76>.16b, v<fold_mix_78>.16b, #8
    add v<fold_main_78>.2d, v<fold_low_78>.2d, v<fold_twice_78>.2d
    extr x6, x<column_carry_938>, x6, #20
    umov x<fold_raw_77>, v<fold_main_76>.d[1]
    shl v<fold_tail_78>.2d, v<fold_mix_78>.2d, #36
    stp x7, x6, [x0, #16]
    ssra v<fold_main_78>.2d, v<fold_previous_78>.2d, #28
    usra v<fold_main_78>.2d, v<fold_tail_78>.2d, #7
    add x<column_carry_942>, x<fold_raw_77>, x<column_carry_938>, asr #57
    lsl x6, x<column_carry_938>, #7
    umov x<fold_raw_78>, v<fold_main_78>.d[0]
    extr x7, x<column_carry_942>, x6, #27
    add x<column_carry_959>, x<fold_raw_78>, x<column_carry_942>, asr #57
    ubfx x6, x<column_carry_942>, #27, #30
    orr x6, x6, x<column_carry_959>, lsl #30
    stp x7, x6, [x0, #32]
    ldp q<fold_even_80>, q<fold_odd_80>, [x1, #-128]
    ldp q<fold_sum_80>, q<fold_sum_82>, [x2, #64]
    uzp2 v<fold_prevodd_80>.2d, v<fold_odd_78>.2d, v<fold_even_80>.2d
    add v<fold_twice_80>.2d, v<fold_prevodd_80>.2d, v<fold_prevodd_80>.2d
    umov x<fold_raw_79>, v<fold_main_78>.d[1]
    addp v<fold_hor_80>.2d, v<fold_even_80>.2d, v<fold_odd_80>.2d
    sub v<fold_mix_80>.2d, v<fold_sum_80>.2d, v<fold_hor_80>.2d
    uzp1 v<fold_low_80>.2d, v<fold_even_80>.2d, v<fold_odd_80>.2d
    add v<fold_main_80>.2d, v<fold_low_80>.2d, v<fold_twice_80>.2d
    ext v<fold_previous_80>.16b, v<fold_mix_78>.16b, v<fold_mix_80>.16b, #8
    shl v<fold_tail_80>.2d, v<fold_mix_80>.2d, #36
    ssra v<fold_main_80>.2d, v<fold_previous_80>.2d, #28
    ldp q<fold_even_82>, q<fold_odd_82>, [x1, #-96]
    add x<column_carry_963>, x<fold_raw_79>, x<column_carry_959>, asr #57
    ubfx x6, x<column_carry_959>, #34, #23
    usra v<fold_main_80>.2d, v<fold_tail_80>.2d, #7
    uzp2 v<fold_prevodd_82>.2d, v<fold_odd_80>.2d, v<fold_even_82>.2d
    orr x7, x6, x<column_carry_963>, lsl #23
    umov x<fold_raw_80>, v<fold_main_80>.d[0]
    addp v<fold_hor_82>.2d, v<fold_even_82>.2d, v<fold_odd_82>.2d
    uzp1 v<fold_low_82>.2d, v<fold_even_82>.2d, v<fold_odd_82>.2d
    sub v<fold_mix_82>.2d, v<fold_sum_82>.2d, v<fold_hor_82>.2d
    ubfx x6, x<column_carry_963>, #41, #16
    add x<column_carry_980>, x<fold_raw_80>, x<column_carry_963>, asr #57
    ext v<fold_previous_82>.16b, v<fold_mix_80>.16b, v<fold_mix_82>.16b, #8
    add v<fold_twice_82>.2d, v<fold_prevodd_82>.2d, v<fold_prevodd_82>.2d
    add v<fold_main_82>.2d, v<fold_low_82>.2d, v<fold_twice_82>.2d
    orr x6, x6, x<column_carry_980>, lsl #16
    shl v<fold_tail_82>.2d, v<fold_mix_82>.2d, #36
    umov x<fold_raw_81>, v<fold_main_80>.d[1]
    stp x7, x6, [x0, #48]
    ssra v<fold_main_82>.2d, v<fold_previous_82>.2d, #28
    usra v<fold_main_82>.2d, v<fold_tail_82>.2d, #7
    add x<column_carry_984>, x<fold_raw_81>, x<column_carry_980>, asr #57
    ubfx x6, x<column_carry_980>, #48, #9
    orr x7, x6, x<column_carry_984>, lsl #9
    umov x<fold_raw_82>, v<fold_main_82>.d[0]
    ubfx x6, x<column_carry_984>, #55, #2
    umov x<fold_raw_83>, v<fold_main_82>.d[1]
    add x<column_carry_1001>, x<fold_raw_82>, x<column_carry_984>, asr #57
    add x<column_carry_1003>, x<fold_raw_83>, x<column_carry_1001>, asr #57
    bfi x6, x<column_carry_1001>, #2, #57
    orr x6, x6, x<column_carry_1003>, lsl #59
    stp x7, x6, [x0, #64]
    ldp q<fold_even_84>, q<fold_odd_84>, [x1, #-64]
    uzp2 v<fold_prevodd_84>.2d, v<fold_odd_82>.2d, v<fold_even_84>.2d
    ldp q<fold_sum_84>, q<fold_sum_86>, [x2, #96]
    addp v<fold_hor_84>.2d, v<fold_even_84>.2d, v<fold_odd_84>.2d
    sub v<fold_mix_84>.2d, v<fold_sum_84>.2d, v<fold_hor_84>.2d
    add v<fold_twice_84>.2d, v<fold_prevodd_84>.2d, v<fold_prevodd_84>.2d
    uzp1 v<fold_low_84>.2d, v<fold_even_84>.2d, v<fold_odd_84>.2d
    ext v<fold_previous_84>.16b, v<fold_mix_82>.16b, v<fold_mix_84>.16b, #8
    add v<fold_main_84>.2d, v<fold_low_84>.2d, v<fold_twice_84>.2d
    ssra v<fold_main_84>.2d, v<fold_previous_84>.2d, #28
    shl v<fold_tail_84>.2d, v<fold_mix_84>.2d, #36
    ldp q<fold_even_86>, q<fold_odd_86>, [x1, #-32]
    lsl x6, x<column_carry_1003>, #7
    usra v<fold_main_84>.2d, v<fold_tail_84>.2d, #7
    addp v<fold_hor_86>.2d, v<fold_even_86>.2d, v<fold_odd_86>.2d
    umov x<fold_raw_84>, v<fold_main_84>.d[0]
    uzp2 v<fold_prevodd_86>.2d, v<fold_odd_84>.2d, v<fold_even_86>.2d
    add v<fold_twice_86>.2d, v<fold_prevodd_86>.2d, v<fold_prevodd_86>.2d
    uzp1 v<fold_low_86>.2d, v<fold_even_86>.2d, v<fold_odd_86>.2d
    sub v<fold_mix_86>.2d, v<fold_sum_86>.2d, v<fold_hor_86>.2d
    add x<column_carry_1021>, x<fold_raw_84>, x<column_carry_1003>, asr #57
    ext v<fold_previous_86>.16b, v<fold_mix_84>.16b, v<fold_mix_86>.16b, #8
    add v<fold_main_86>.2d, v<fold_low_86>.2d, v<fold_twice_86>.2d
    umov x<fold_raw_85>, v<fold_main_84>.d[1]
    extr x7, x<column_carry_1021>, x6, #12
    add x<column_carry_1024>, x<fold_raw_85>, x<column_carry_1021>, asr #57
    ssra v<fold_main_86>.2d, v<fold_previous_86>.2d, #28
    shl v<fold_tail_86>.2d, v<fold_mix_86>.2d, #36
    ubfx x6, x<column_carry_1021>, #12, #45
    orr x6, x6, x<column_carry_1024>, lsl #45
    usra v<fold_main_86>.2d, v<fold_tail_86>.2d, #7
    umov x<fold_raw_86>, v<fold_main_86>.d[0]
    stp x7, x6, [x0, #80]
    lsl x6, x<column_carry_1024>, #7
    add x<column_carry_1042>, x<fold_raw_86>, x<column_carry_1024>, asr #57
    umov x<fold_raw_87>, v<fold_main_86>.d[1]
    extr x7, x<column_carry_1042>, x6, #26
    add x<column_carry_1045>, x<fold_raw_87>, x<column_carry_1042>, asr #57
    lsl x6, x<column_carry_1042>, #7
    extr x6, x<column_carry_1045>, x6, #33
    stp x7, x6, [x0, #96]
    ldp q<fold_even_88>, q30, [x1, #0]
    ldr q<fold_sum_88>, [x2, #128]
    uzp2 v<fold_prevodd_88>.2d, v<fold_odd_86>.2d, v<fold_even_88>.2d
    addp v<fold_hor_88>.2d, v<fold_even_88>.2d, v30.2d
    add v<fold_twice_88>.2d, v<fold_prevodd_88>.2d, v<fold_prevodd_88>.2d
    uzp1 v<fold_low_88>.2d, v<fold_even_88>.2d, v30.2d
    sub v31.2d, v<fold_sum_88>.2d, v<fold_hor_88>.2d
    add v<fold_main_88>.2d, v<fold_low_88>.2d, v<fold_twice_88>.2d
    ext v<fold_previous_88>.16b, v<fold_mix_86>.16b, v31.16b, #8
    shl v<fold_tail_88>.2d, v31.2d, #36
    ubfx x6, x<column_carry_1045>, #33, #24
    ssra v<fold_main_88>.2d, v<fold_previous_88>.2d, #28
    usra v<fold_main_88>.2d, v<fold_tail_88>.2d, #7
    umov x<fold_raw_88>, v<fold_main_88>.d[0]
    add x<column_carry_1063>, x<fold_raw_88>, x<column_carry_1045>, asr #57
    orr x7, x6, x<column_carry_1063>, lsl #24
    umov x<fold_raw_89>, v<fold_main_88>.d[1]
    ubfx x6, x<column_carry_1063>, #40, #17
    add x5, x<fold_raw_89>, x<column_carry_1063>, asr #57
    orr x6, x6, x5, lsl #17
    stp x7, x6, [x0, #112]
    ubfx x6, x5, #47, #10
slothy_zone4_end:
    // Fold columns 90 to 107.
slothy_zone5_begin:
    ldp q<fold_even_90>, q<fold_odd_90>, [x1, #32]
    addp v<fold_hor_90>.2d, v<fold_even_90>.2d, v<fold_odd_90>.2d
    uzp2 v<fold_prevodd_90>.2d, v30.2d, v<fold_even_90>.2d
    ldp q<fold_sum_90>, q<fold_sum_92>, [x2, #144]
    add v<fold_twice_90>.2d, v<fold_prevodd_90>.2d, v<fold_prevodd_90>.2d
    sub v<fold_mix_90>.2d, v<fold_sum_90>.2d, v<fold_hor_90>.2d
    uzp1 v<fold_low_90>.2d, v<fold_even_90>.2d, v<fold_odd_90>.2d
    ext v<fold_previous_90>.16b, v31.16b, v<fold_mix_90>.16b, #8
    add v<fold_main_90>.2d, v<fold_low_90>.2d, v<fold_twice_90>.2d
    ldp q<fold_even_92>, q<fold_odd_92>, [x1, #64]
    uzp2 v<fold_prevodd_92>.2d, v<fold_odd_90>.2d, v<fold_even_92>.2d
    ssra v<fold_main_90>.2d, v<fold_previous_90>.2d, #28
    shl v<fold_tail_90>.2d, v<fold_mix_90>.2d, #36
    add v<fold_twice_92>.2d, v<fold_prevodd_92>.2d, v<fold_prevodd_92>.2d
    usra v<fold_main_90>.2d, v<fold_tail_90>.2d, #7
    addp v<fold_hor_92>.2d, v<fold_even_92>.2d, v<fold_odd_92>.2d
    uzp1 v<fold_low_92>.2d, v<fold_even_92>.2d, v<fold_odd_92>.2d
    sub v<fold_mix_92>.2d, v<fold_sum_92>.2d, v<fold_hor_92>.2d
    ext v<fold_previous_92>.16b, v<fold_mix_90>.16b, v<fold_mix_92>.16b, #8
    add v<fold_main_92>.2d, v<fold_low_92>.2d, v<fold_twice_92>.2d
    umov x<fold_raw_90>, v<fold_main_90>.d[0]
    add x<column_carry_1087>, x<fold_raw_90>, x5, asr #57
    shl v<fold_tail_92>.2d, v<fold_mix_92>.2d, #36
    ssra v<fold_main_92>.2d, v<fold_previous_92>.2d, #28
    usra v<fold_main_92>.2d, v<fold_tail_92>.2d, #7
    orr x7, x6, x<column_carry_1087>, lsl #10
    umov x<fold_raw_91>, v<fold_main_90>.d[1]
    umov x<fold_raw_92>, v<fold_main_92>.d[0]
    ubfx x6, x<column_carry_1087>, #54, #3
    add x<column_carry_1090>, x<fold_raw_91>, x<column_carry_1087>, asr #57
    add x<column_carry_1106>, x<fold_raw_92>, x<column_carry_1090>, asr #57
    bfi x6, x<column_carry_1090>, #3, #57
    orr x6, x6, x<column_carry_1106>, lsl #60
    stp x7, x6, [x0, #128]
    ldp q<fold_even_94>, q<fold_odd_94>, [x1, #96]
    ldp q<fold_sum_94>, q<fold_sum_96>, [x2, #176]
    uzp2 v<fold_prevodd_94>.2d, v<fold_odd_92>.2d, v<fold_even_94>.2d
    add v<fold_twice_94>.2d, v<fold_prevodd_94>.2d, v<fold_prevodd_94>.2d
    umov x<fold_raw_93>, v<fold_main_92>.d[1]
    addp v<fold_hor_94>.2d, v<fold_even_94>.2d, v<fold_odd_94>.2d
    sub v<fold_mix_94>.2d, v<fold_sum_94>.2d, v<fold_hor_94>.2d
    uzp1 v<fold_low_94>.2d, v<fold_even_94>.2d, v<fold_odd_94>.2d
    ext v<fold_previous_94>.16b, v<fold_mix_92>.16b, v<fold_mix_94>.16b, #8
    add v<fold_main_94>.2d, v<fold_low_94>.2d, v<fold_twice_94>.2d
    shl v<fold_tail_94>.2d, v<fold_mix_94>.2d, #36
    ssra v<fold_main_94>.2d, v<fold_previous_94>.2d, #28
    add x<column_carry_1110>, x<fold_raw_93>, x<column_carry_1106>, asr #57
    ubfx x6, x<column_carry_1106>, #4, #53
    ldp q<fold_even_96>, q<fold_odd_96>, [x1, #128]
    usra v<fold_main_94>.2d, v<fold_tail_94>.2d, #7
    uzp2 v<fold_prevodd_96>.2d, v<fold_odd_94>.2d, v<fold_even_96>.2d
    orr x7, x6, x<column_carry_1110>, lsl #53
    umov x<fold_raw_94>, v<fold_main_94>.d[0]
    addp v<fold_hor_96>.2d, v<fold_even_96>.2d, v<fold_odd_96>.2d
    lsl x6, x<column_carry_1110>, #7
    sub v<fold_mix_96>.2d, v<fold_sum_96>.2d, v<fold_hor_96>.2d
    add x<column_carry_1127>, x<fold_raw_94>, x<column_carry_1110>, asr #57
    uzp1 v<fold_low_96>.2d, v<fold_even_96>.2d, v<fold_odd_96>.2d
    add v<fold_twice_96>.2d, v<fold_prevodd_96>.2d, v<fold_prevodd_96>.2d
    ext v<fold_previous_96>.16b, v<fold_mix_94>.16b, v<fold_mix_96>.16b, #8
    add v<fold_main_96>.2d, v<fold_low_96>.2d, v<fold_twice_96>.2d
    extr x6, x<column_carry_1127>, x6, #18
    umov x<fold_raw_95>, v<fold_main_94>.d[1]
    shl v<fold_tail_96>.2d, v<fold_mix_96>.2d, #36
    stp x7, x6, [x0, #144]
    ssra v<fold_main_96>.2d, v<fold_previous_96>.2d, #28
    usra v<fold_main_96>.2d, v<fold_tail_96>.2d, #7
    add x<column_carry_1131>, x<fold_raw_95>, x<column_carry_1127>, asr #57
    ubfx x6, x<column_carry_1127>, #18, #39
    umov x<fold_raw_96>, v<fold_main_96>.d[0]
    orr x7, x6, x<column_carry_1131>, lsl #39
    add x<column_carry_1148>, x<fold_raw_96>, x<column_carry_1131>, asr #57
    lsl x6, x<column_carry_1131>, #7
    extr x6, x<column_carry_1148>, x6, #32
    stp x7, x6, [x0, #160]
    ldp q<fold_even_98>, q<fold_odd_98>, [x1, #160]
    ldp q<fold_sum_98>, q<fold_sum_100>, [x2, #208]
    uzp2 v<fold_prevodd_98>.2d, v<fold_odd_96>.2d, v<fold_even_98>.2d
    add v<fold_twice_98>.2d, v<fold_prevodd_98>.2d, v<fold_prevodd_98>.2d
    umov x<fold_raw_97>, v<fold_main_96>.d[1]
    addp v<fold_hor_98>.2d, v<fold_even_98>.2d, v<fold_odd_98>.2d
    sub v<fold_mix_98>.2d, v<fold_sum_98>.2d, v<fold_hor_98>.2d
    uzp1 v<fold_low_98>.2d, v<fold_even_98>.2d, v<fold_odd_98>.2d
    add v<fold_main_98>.2d, v<fold_low_98>.2d, v<fold_twice_98>.2d
    ext v<fold_previous_98>.16b, v<fold_mix_96>.16b, v<fold_mix_98>.16b, #8
    shl v<fold_tail_98>.2d, v<fold_mix_98>.2d, #36
    ssra v<fold_main_98>.2d, v<fold_previous_98>.2d, #28
    ldp q<fold_even_100>, q<fold_odd_100>, [x1, #192]
    add x<column_carry_1152>, x<fold_raw_97>, x<column_carry_1148>, asr #57
    lsl x6, x<column_carry_1148>, #7
    usra v<fold_main_98>.2d, v<fold_tail_98>.2d, #7
    uzp2 v<fold_prevodd_100>.2d, v<fold_odd_98>.2d, v<fold_even_100>.2d
    extr x7, x<column_carry_1152>, x6, #39
    umov x<fold_raw_98>, v<fold_main_98>.d[0]
    addp v<fold_hor_100>.2d, v<fold_even_100>.2d, v<fold_odd_100>.2d
    uzp1 v<fold_low_100>.2d, v<fold_even_100>.2d, v<fold_odd_100>.2d
    sub v<fold_mix_100>.2d, v<fold_sum_100>.2d, v<fold_hor_100>.2d
    ubfx x6, x<column_carry_1152>, #39, #18
    add x<column_carry_1169>, x<fold_raw_98>, x<column_carry_1152>, asr #57
    ext v<fold_previous_100>.16b, v<fold_mix_98>.16b, v<fold_mix_100>.16b, #8
    add v<fold_twice_100>.2d, v<fold_prevodd_100>.2d, v<fold_prevodd_100>.2d
    add v<fold_main_100>.2d, v<fold_low_100>.2d, v<fold_twice_100>.2d
    orr x6, x6, x<column_carry_1169>, lsl #18
    shl v<fold_tail_100>.2d, v<fold_mix_100>.2d, #36
    umov x<fold_raw_99>, v<fold_main_98>.d[1]
    stp x7, x6, [x0, #176]
    ssra v<fold_main_100>.2d, v<fold_previous_100>.2d, #28
    usra v<fold_main_100>.2d, v<fold_tail_100>.2d, #7
    add x<column_carry_1173>, x<fold_raw_99>, x<column_carry_1169>, asr #57
    ubfx x6, x<column_carry_1169>, #46, #11
    orr x7, x6, x<column_carry_1173>, lsl #11
    umov x<fold_raw_100>, v<fold_main_100>.d[0]
    ubfx x6, x<column_carry_1173>, #53, #4
    umov x<fold_raw_101>, v<fold_main_100>.d[1]
    add x<column_carry_1190>, x<fold_raw_100>, x<column_carry_1173>, asr #57
    add x<column_carry_1192>, x<fold_raw_101>, x<column_carry_1190>, asr #57
    bfi x6, x<column_carry_1190>, #4, #57
    orr x6, x6, x<column_carry_1192>, lsl #61
    stp x7, x6, [x0, #192]
    ldp q<fold_even_102>, q<fold_odd_102>, [x1, #224]
    uzp2 v<fold_prevodd_102>.2d, v<fold_odd_100>.2d, v<fold_even_102>.2d
    ldp q<fold_sum_102>, q<fold_sum_104>, [x2, #240]
    addp v<fold_hor_102>.2d, v<fold_even_102>.2d, v<fold_odd_102>.2d
    sub v<fold_mix_102>.2d, v<fold_sum_102>.2d, v<fold_hor_102>.2d
    add v<fold_twice_102>.2d, v<fold_prevodd_102>.2d, v<fold_prevodd_102>.2d
    uzp1 v<fold_low_102>.2d, v<fold_even_102>.2d, v<fold_odd_102>.2d
    ext v<fold_previous_102>.16b, v<fold_mix_100>.16b, v<fold_mix_102>.16b, #8
    add v<fold_main_102>.2d, v<fold_low_102>.2d, v<fold_twice_102>.2d
    ssra v<fold_main_102>.2d, v<fold_previous_102>.2d, #28
    shl v<fold_tail_102>.2d, v<fold_mix_102>.2d, #36
    ldp q<fold_even_104>, q<fold_odd_104>, [x1, #256]
    ubfx x6, x<column_carry_1192>, #3, #54
    usra v<fold_main_102>.2d, v<fold_tail_102>.2d, #7
    addp v<fold_hor_104>.2d, v<fold_even_104>.2d, v<fold_odd_104>.2d
    umov x<fold_raw_102>, v<fold_main_102>.d[0]
    uzp2 v<fold_prevodd_104>.2d, v<fold_odd_102>.2d, v<fold_even_104>.2d
    add v<fold_twice_104>.2d, v<fold_prevodd_104>.2d, v<fold_prevodd_104>.2d
    uzp1 v<fold_low_104>.2d, v<fold_even_104>.2d, v<fold_odd_104>.2d
    sub v<fold_mix_104>.2d, v<fold_sum_104>.2d, v<fold_hor_104>.2d
    add x<column_carry_1210>, x<fold_raw_102>, x<column_carry_1192>, asr #57
    ext v<fold_previous_104>.16b, v<fold_mix_102>.16b, v<fold_mix_104>.16b, #8
    add v<fold_main_104>.2d, v<fold_low_104>.2d, v<fold_twice_104>.2d
    umov x<fold_raw_103>, v<fold_main_102>.d[1]
    orr x7, x6, x<column_carry_1210>, lsl #54
    add x<column_carry_1213>, x<fold_raw_103>, x<column_carry_1210>, asr #57
    ssra v<fold_main_104>.2d, v<fold_previous_104>.2d, #28
    shl v<fold_tail_104>.2d, v<fold_mix_104>.2d, #36
    ubfx x6, x<column_carry_1210>, #10, #47
    orr x6, x6, x<column_carry_1213>, lsl #47
    usra v<fold_main_104>.2d, v<fold_tail_104>.2d, #7
    umov x<fold_raw_104>, v<fold_main_104>.d[0]
    stp x7, x6, [x0, #208]
    lsl x6, x<column_carry_1213>, #7
    add x<column_carry_1231>, x<fold_raw_104>, x<column_carry_1213>, asr #57
    umov x<fold_raw_105>, v<fold_main_104>.d[1]
    extr x7, x<column_carry_1231>, x6, #24
    add x<column_carry_1234>, x<fold_raw_105>, x<column_carry_1231>, asr #57
    ubfx x6, x<column_carry_1231>, #24, #33
    orr x6, x6, x<column_carry_1234>, lsl #33
    stp x7, x6, [x0, #224]
    ldp q<fold_even_106>, q30, [x1, #288]
    ldr q<fold_sum_106>, [x2, #272]
    uzp2 v<fold_prevodd_106>.2d, v<fold_odd_104>.2d, v<fold_even_106>.2d
    addp v<fold_hor_106>.2d, v<fold_even_106>.2d, v30.2d
    add v<fold_twice_106>.2d, v<fold_prevodd_106>.2d, v<fold_prevodd_106>.2d
    uzp1 v<fold_low_106>.2d, v<fold_even_106>.2d, v30.2d
    sub v31.2d, v<fold_sum_106>.2d, v<fold_hor_106>.2d
    add v<fold_main_106>.2d, v<fold_low_106>.2d, v<fold_twice_106>.2d
    ext v<fold_previous_106>.16b, v<fold_mix_104>.16b, v31.16b, #8
    shl v<fold_tail_106>.2d, v31.2d, #36
    lsl x6, x<column_carry_1234>, #7
    ssra v<fold_main_106>.2d, v<fold_previous_106>.2d, #28
    usra v<fold_main_106>.2d, v<fold_tail_106>.2d, #7
    umov x<fold_raw_106>, v<fold_main_106>.d[0]
    add x<column_carry_1252>, x<fold_raw_106>, x<column_carry_1234>, asr #57
    extr x7, x<column_carry_1252>, x6, #38
    umov x<fold_raw_107>, v<fold_main_106>.d[1]
    lsl x6, x<column_carry_1252>, #7
    add x5, x<fold_raw_107>, x<column_carry_1252>, asr #57
    extr x6, x5, x6, #45
    stp x7, x6, [x0, #240]
    ubfx x6, x5, #45, #12
slothy_zone5_end:
    add x1, x23, #2, lsl #12
    add x1, x1, #4016
    add x2, x1, #1184
    // Fold columns 108 to 125.
slothy_zone6_begin:
    ldp q<fold_even_108>, q<fold_odd_108>, [x1, #-256]
    addp v<fold_hor_108>.2d, v<fold_even_108>.2d, v<fold_odd_108>.2d
    uzp2 v<fold_prevodd_108>.2d, v30.2d, v<fold_even_108>.2d
    ldp q<fold_sum_108>, q<fold_sum_110>, [x2, #0]
    add v<fold_twice_108>.2d, v<fold_prevodd_108>.2d, v<fold_prevodd_108>.2d
    sub v<fold_mix_108>.2d, v<fold_sum_108>.2d, v<fold_hor_108>.2d
    uzp1 v<fold_low_108>.2d, v<fold_even_108>.2d, v<fold_odd_108>.2d
    ext v<fold_previous_108>.16b, v31.16b, v<fold_mix_108>.16b, #8
    add v<fold_main_108>.2d, v<fold_low_108>.2d, v<fold_twice_108>.2d
    ldp q<fold_even_110>, q<fold_odd_110>, [x1, #-224]
    uzp2 v<fold_prevodd_110>.2d, v<fold_odd_108>.2d, v<fold_even_110>.2d
    ssra v<fold_main_108>.2d, v<fold_previous_108>.2d, #28
    shl v<fold_tail_108>.2d, v<fold_mix_108>.2d, #36
    add v<fold_twice_110>.2d, v<fold_prevodd_110>.2d, v<fold_prevodd_110>.2d
    usra v<fold_main_108>.2d, v<fold_tail_108>.2d, #7
    addp v<fold_hor_110>.2d, v<fold_even_110>.2d, v<fold_odd_110>.2d
    uzp1 v<fold_low_110>.2d, v<fold_even_110>.2d, v<fold_odd_110>.2d
    sub v<fold_mix_110>.2d, v<fold_sum_110>.2d, v<fold_hor_110>.2d
    ext v<fold_previous_110>.16b, v<fold_mix_108>.16b, v<fold_mix_110>.16b, #8
    add v<fold_main_110>.2d, v<fold_low_110>.2d, v<fold_twice_110>.2d
    umov x<fold_raw_108>, v<fold_main_108>.d[0]
    add x<column_carry_1279>, x<fold_raw_108>, x5, asr #57
    shl v<fold_tail_110>.2d, v<fold_mix_110>.2d, #36
    ssra v<fold_main_110>.2d, v<fold_previous_110>.2d, #28
    usra v<fold_main_110>.2d, v<fold_tail_110>.2d, #7
    orr x7, x6, x<column_carry_1279>, lsl #12
    umov x<fold_raw_109>, v<fold_main_108>.d[1]
    umov x<fold_raw_110>, v<fold_main_110>.d[0]
    ubfx x6, x<column_carry_1279>, #52, #5
    add x<column_carry_1282>, x<fold_raw_109>, x<column_carry_1279>, asr #57
    add x<column_carry_1298>, x<fold_raw_110>, x<column_carry_1282>, asr #57
    bfi x6, x<column_carry_1282>, #5, #57
    orr x6, x6, x<column_carry_1298>, lsl #62
    stp x7, x6, [x0, #256]
    ldp q<fold_even_112>, q<fold_odd_112>, [x1, #-192]
    ldp q<fold_sum_112>, q<fold_sum_114>, [x2, #32]
    uzp2 v<fold_prevodd_112>.2d, v<fold_odd_110>.2d, v<fold_even_112>.2d
    add v<fold_twice_112>.2d, v<fold_prevodd_112>.2d, v<fold_prevodd_112>.2d
    umov x<fold_raw_111>, v<fold_main_110>.d[1]
    addp v<fold_hor_112>.2d, v<fold_even_112>.2d, v<fold_odd_112>.2d
    sub v<fold_mix_112>.2d, v<fold_sum_112>.2d, v<fold_hor_112>.2d
    uzp1 v<fold_low_112>.2d, v<fold_even_112>.2d, v<fold_odd_112>.2d
    ext v<fold_previous_112>.16b, v<fold_mix_110>.16b, v<fold_mix_112>.16b, #8
    add v<fold_main_112>.2d, v<fold_low_112>.2d, v<fold_twice_112>.2d
    shl v<fold_tail_112>.2d, v<fold_mix_112>.2d, #36
    ssra v<fold_main_112>.2d, v<fold_previous_112>.2d, #28
    add x<column_carry_1302>, x<fold_raw_111>, x<column_carry_1298>, asr #57
    ubfx x6, x<column_carry_1298>, #2, #55
    ldp q<fold_even_114>, q<fold_odd_114>, [x1, #-160]
    usra v<fold_main_112>.2d, v<fold_tail_112>.2d, #7
    uzp2 v<fold_prevodd_114>.2d, v<fold_odd_112>.2d, v<fold_even_114>.2d
    orr x7, x6, x<column_carry_1302>, lsl #55
    umov x<fold_raw_112>, v<fold_main_112>.d[0]
    addp v<fold_hor_114>.2d, v<fold_even_114>.2d, v<fold_odd_114>.2d
    ubfx x6, x<column_carry_1302>, #9, #48
    sub v<fold_mix_114>.2d, v<fold_sum_114>.2d, v<fold_hor_114>.2d
    add x<column_carry_1319>, x<fold_raw_112>, x<column_carry_1302>, asr #57
    uzp1 v<fold_low_114>.2d, v<fold_even_114>.2d, v<fold_odd_114>.2d
    add v<fold_twice_114>.2d, v<fold_prevodd_114>.2d, v<fold_prevodd_114>.2d
    ext v<fold_previous_114>.16b, v<fold_mix_112>.16b, v<fold_mix_114>.16b, #8
    add v<fold_main_114>.2d, v<fold_low_114>.2d, v<fold_twice_114>.2d
    orr x6, x6, x<column_carry_1319>, lsl #48
    umov x<fold_raw_113>, v<fold_main_112>.d[1]
    shl v<fold_tail_114>.2d, v<fold_mix_114>.2d, #36
    stp x7, x6, [x0, #272]
    ssra v<fold_main_114>.2d, v<fold_previous_114>.2d, #28
    usra v<fold_main_114>.2d, v<fold_tail_114>.2d, #7
    add x<column_carry_1323>, x<fold_raw_113>, x<column_carry_1319>, asr #57
    ubfx x6, x<column_carry_1319>, #16, #41
    umov x<fold_raw_114>, v<fold_main_114>.d[0]
    orr x7, x6, x<column_carry_1323>, lsl #41
    add x<column_carry_1340>, x<fold_raw_114>, x<column_carry_1323>, asr #57
    lsl x6, x<column_carry_1323>, #7
    extr x6, x<column_carry_1340>, x6, #30
    stp x7, x6, [x0, #288]
    ldp q<fold_even_116>, q<fold_odd_116>, [x1, #-128]
    ldp q<fold_sum_116>, q<fold_sum_118>, [x2, #64]
    uzp2 v<fold_prevodd_116>.2d, v<fold_odd_114>.2d, v<fold_even_116>.2d
    add v<fold_twice_116>.2d, v<fold_prevodd_116>.2d, v<fold_prevodd_116>.2d
    umov x<fold_raw_115>, v<fold_main_114>.d[1]
    addp v<fold_hor_116>.2d, v<fold_even_116>.2d, v<fold_odd_116>.2d
    sub v<fold_mix_116>.2d, v<fold_sum_116>.2d, v<fold_hor_116>.2d
    uzp1 v<fold_low_116>.2d, v<fold_even_116>.2d, v<fold_odd_116>.2d
    add v<fold_main_116>.2d, v<fold_low_116>.2d, v<fold_twice_116>.2d
    ext v<fold_previous_116>.16b, v<fold_mix_114>.16b, v<fold_mix_116>.16b, #8
    shl v<fold_tail_116>.2d, v<fold_mix_116>.2d, #36
    ssra v<fold_main_116>.2d, v<fold_previous_116>.2d, #28
    ldp q<fold_even_118>, q<fold_odd_118>, [x1, #-96]
    add x<column_carry_1344>, x<fold_raw_115>, x<column_carry_1340>, asr #57
    ubfx x6, x<column_carry_1340>, #30, #27
    usra v<fold_main_116>.2d, v<fold_tail_116>.2d, #7
    uzp2 v<fold_prevodd_118>.2d, v<fold_odd_116>.2d, v<fold_even_118>.2d
    orr x7, x6, x<column_carry_1344>, lsl #27
    umov x<fold_raw_116>, v<fold_main_116>.d[0]
    addp v<fold_hor_118>.2d, v<fold_even_118>.2d, v<fold_odd_118>.2d
    uzp1 v<fold_low_118>.2d, v<fold_even_118>.2d, v<fold_odd_118>.2d
    sub v<fold_mix_118>.2d, v<fold_sum_118>.2d, v<fold_hor_118>.2d
    lsl x6, x<column_carry_1344>, #7
    add x<column_carry_1361>, x<fold_raw_116>, x<column_carry_1344>, asr #57
    ext v<fold_previous_118>.16b, v<fold_mix_116>.16b, v<fold_mix_118>.16b, #8
    add v<fold_twice_118>.2d, v<fold_prevodd_118>.2d, v<fold_prevodd_118>.2d
    add v<fold_main_118>.2d, v<fold_low_118>.2d, v<fold_twice_118>.2d
    extr x6, x<column_carry_1361>, x6, #44
    shl v<fold_tail_118>.2d, v<fold_mix_118>.2d, #36
    umov x<fold_raw_117>, v<fold_main_116>.d[1]
    stp x7, x6, [x0, #304]
    ssra v<fold_main_118>.2d, v<fold_previous_118>.2d, #28
    usra v<fold_main_118>.2d, v<fold_tail_118>.2d, #7
    add x<column_carry_1365>, x<fold_raw_117>, x<column_carry_1361>, asr #57
    lsl x6, x<column_carry_1361>, #7
    extr x7, x<column_carry_1365>, x6, #51
    umov x<fold_raw_118>, v<fold_main_118>.d[0]
    ubfx x6, x<column_carry_1365>, #51, #6
    umov x<fold_raw_119>, v<fold_main_118>.d[1]
    add x<column_carry_1382>, x<fold_raw_118>, x<column_carry_1365>, asr #57
    add x<column_carry_1384>, x<fold_raw_119>, x<column_carry_1382>, asr #57
    bfi x6, x<column_carry_1382>, #6, #57
    orr x6, x6, x<column_carry_1384>, lsl #63
    stp x7, x6, [x0, #320]
    ldp q<fold_even_120>, q<fold_odd_120>, [x1, #-64]
    uzp2 v<fold_prevodd_120>.2d, v<fold_odd_118>.2d, v<fold_even_120>.2d
    ldp q<fold_sum_120>, q<fold_sum_122>, [x2, #96]
    addp v<fold_hor_120>.2d, v<fold_even_120>.2d, v<fold_odd_120>.2d
    sub v<fold_mix_120>.2d, v<fold_sum_120>.2d, v<fold_hor_120>.2d
    add v<fold_twice_120>.2d, v<fold_prevodd_120>.2d, v<fold_prevodd_120>.2d
    uzp1 v<fold_low_120>.2d, v<fold_even_120>.2d, v<fold_odd_120>.2d
    ext v<fold_previous_120>.16b, v<fold_mix_118>.16b, v<fold_mix_120>.16b, #8
    add v<fold_main_120>.2d, v<fold_low_120>.2d, v<fold_twice_120>.2d
    ssra v<fold_main_120>.2d, v<fold_previous_120>.2d, #28
    shl v<fold_tail_120>.2d, v<fold_mix_120>.2d, #36
    ldp q<fold_even_122>, q<fold_odd_122>, [x1, #-32]
    ubfx x6, x<column_carry_1384>, #1, #56
    usra v<fold_main_120>.2d, v<fold_tail_120>.2d, #7
    addp v<fold_hor_122>.2d, v<fold_even_122>.2d, v<fold_odd_122>.2d
    umov x<fold_raw_120>, v<fold_main_120>.d[0]
    uzp2 v<fold_prevodd_122>.2d, v<fold_odd_120>.2d, v<fold_even_122>.2d
    add v<fold_twice_122>.2d, v<fold_prevodd_122>.2d, v<fold_prevodd_122>.2d
    uzp1 v<fold_low_122>.2d, v<fold_even_122>.2d, v<fold_odd_122>.2d
    sub v<fold_mix_122>.2d, v<fold_sum_122>.2d, v<fold_hor_122>.2d
    add x<column_carry_1402>, x<fold_raw_120>, x<column_carry_1384>, asr #57
    ext v<fold_previous_122>.16b, v<fold_mix_120>.16b, v<fold_mix_122>.16b, #8
    add v<fold_main_122>.2d, v<fold_low_122>.2d, v<fold_twice_122>.2d
    umov x<fold_raw_121>, v<fold_main_120>.d[1]
    orr x7, x6, x<column_carry_1402>, lsl #56
    add x<column_carry_1405>, x<fold_raw_121>, x<column_carry_1402>, asr #57
    ssra v<fold_main_122>.2d, v<fold_previous_122>.2d, #28
    shl v<fold_tail_122>.2d, v<fold_mix_122>.2d, #36
    ubfx x6, x<column_carry_1402>, #8, #49
    orr x6, x6, x<column_carry_1405>, lsl #49
    usra v<fold_main_122>.2d, v<fold_tail_122>.2d, #7
    umov x<fold_raw_122>, v<fold_main_122>.d[0]
    stp x7, x6, [x0, #336]
    ubfx x6, x<column_carry_1405>, #15, #42
    add x<column_carry_1423>, x<fold_raw_122>, x<column_carry_1405>, asr #57
    umov x<fold_raw_123>, v<fold_main_122>.d[1]
    orr x7, x6, x<column_carry_1423>, lsl #42
    add x<column_carry_1426>, x<fold_raw_123>, x<column_carry_1423>, asr #57
    ubfx x6, x<column_carry_1423>, #22, #35
    orr x6, x6, x<column_carry_1426>, lsl #35
    stp x7, x6, [x0, #352]
    ldp q<fold_even_124>, q30, [x1, #0]
    ldr q<fold_sum_124>, [x2, #128]
    uzp2 v<fold_prevodd_124>.2d, v<fold_odd_122>.2d, v<fold_even_124>.2d
    addp v<fold_hor_124>.2d, v<fold_even_124>.2d, v30.2d
    add v<fold_twice_124>.2d, v<fold_prevodd_124>.2d, v<fold_prevodd_124>.2d
    uzp1 v<fold_low_124>.2d, v<fold_even_124>.2d, v30.2d
    sub v31.2d, v<fold_sum_124>.2d, v<fold_hor_124>.2d
    add v<fold_main_124>.2d, v<fold_low_124>.2d, v<fold_twice_124>.2d
    ext v<fold_previous_124>.16b, v<fold_mix_122>.16b, v31.16b, #8
    shl v<fold_tail_124>.2d, v31.2d, #36
    lsl x6, x<column_carry_1426>, #7
    ssra v<fold_main_124>.2d, v<fold_previous_124>.2d, #28
    usra v<fold_main_124>.2d, v<fold_tail_124>.2d, #7
    umov x<fold_raw_124>, v<fold_main_124>.d[0]
    add x<column_carry_1444>, x<fold_raw_124>, x<column_carry_1426>, asr #57
    extr x7, x<column_carry_1444>, x6, #36
    umov x<fold_raw_125>, v<fold_main_124>.d[1]
    ubfx x6, x<column_carry_1444>, #36, #21
    add x5, x<fold_raw_125>, x<column_carry_1444>, asr #57
    orr x6, x6, x5, lsl #21
    stp x7, x6, [x0, #368]
    lsl x6, x5, #7
slothy_zone6_end:
    add x1, x23, #1, lsl #12
    add x1, x1, #2432
    add x2, x1, #160
    // Fold columns 126 to 141.
slothy_zone7_begin:
    ldp q<fold_even_126>, q<fold_odd_126>, [x1, #-256]
    addp v<fold_hor_126>.2d, v<fold_even_126>.2d, v<fold_odd_126>.2d
    uzp2 v<fold_prevodd_126>.2d, v30.2d, v<fold_even_126>.2d
    ldp q<fold_sum_126>, q<fold_sum_128>, [x2, #0]
    add v<fold_twice_126>.2d, v<fold_prevodd_126>.2d, v<fold_prevodd_126>.2d
    sub v<fold_mix_126>.2d, v<fold_sum_126>.2d, v<fold_hor_126>.2d
    uzp1 v<fold_low_126>.2d, v<fold_even_126>.2d, v<fold_odd_126>.2d
    ext v<fold_previous_126>.16b, v31.16b, v<fold_mix_126>.16b, #8
    add v<fold_main_126>.2d, v<fold_low_126>.2d, v<fold_twice_126>.2d
    shl v<fold_tail_126>.2d, v<fold_mix_126>.2d, #36
    ssra v<fold_main_126>.2d, v<fold_previous_126>.2d, #28
    usra v<fold_main_126>.2d, v<fold_tail_126>.2d, #7
    umov x<fold_raw_126>, v<fold_main_126>.d[0]
    umov x<fold_raw_127>, v<fold_main_126>.d[1]
    ldp q<fold_even_128>, q<fold_odd_128>, [x1, #-224]
    add x<column_carry_1471>, x<fold_raw_126>, x5, asr #57
    extr x7, x<column_carry_1471>, x6, #50
    lsl x6, x<column_carry_1471>, #7
    add x<column_carry_1474>, x<fold_raw_127>, x<column_carry_1471>, asr #57
    uzp2 v<fold_prevodd_128>.2d, v<fold_odd_126>.2d, v<fold_even_128>.2d
    addp v<fold_hor_128>.2d, v<fold_even_128>.2d, v<fold_odd_128>.2d
    extr x6, x<column_carry_1474>, x6, #57
    stp x7, x6, [x0, #384]
    uzp1 v<fold_low_128>.2d, v<fold_even_128>.2d, v<fold_odd_128>.2d
    add v<fold_twice_128>.2d, v<fold_prevodd_128>.2d, v<fold_prevodd_128>.2d
    sub v<fold_mix_128>.2d, v<fold_sum_128>.2d, v<fold_hor_128>.2d
    ldp q<fold_even_130>, q<fold_odd_130>, [x1, #-192]
    ext v<fold_previous_128>.16b, v<fold_mix_126>.16b, v<fold_mix_128>.16b, #8
    add v<fold_main_128>.2d, v<fold_low_128>.2d, v<fold_twice_128>.2d
    uzp2 v<fold_prevodd_130>.2d, v<fold_odd_128>.2d, v<fold_even_130>.2d
    shl v<fold_tail_128>.2d, v<fold_mix_128>.2d, #36
    ssra v<fold_main_128>.2d, v<fold_previous_128>.2d, #28
    addp v<fold_hor_130>.2d, v<fold_even_130>.2d, v<fold_odd_130>.2d
    uzp1 v<fold_low_130>.2d, v<fold_even_130>.2d, v<fold_odd_130>.2d
    usra v<fold_main_128>.2d, v<fold_tail_128>.2d, #7
    add v<fold_twice_130>.2d, v<fold_prevodd_130>.2d, v<fold_prevodd_130>.2d
    add v<fold_main_130>.2d, v<fold_low_130>.2d, v<fold_twice_130>.2d
    ldp q<fold_sum_130>, q<fold_sum_132>, [x2, #32]
    sub v<fold_mix_130>.2d, v<fold_sum_130>.2d, v<fold_hor_130>.2d
    umov x<fold_raw_128>, v<fold_main_128>.d[0]
    ext v<fold_previous_130>.16b, v<fold_mix_128>.16b, v<fold_mix_130>.16b, #8
    ssra v<fold_main_130>.2d, v<fold_previous_130>.2d, #28
    umov x<fold_raw_129>, v<fold_main_128>.d[1]
    shl v<fold_tail_130>.2d, v<fold_mix_130>.2d, #36
    add x<column_carry_1491>, x<fold_raw_128>, x<column_carry_1474>, asr #57
    and x6, x<column_carry_1491>, #0x1ffffffffffffff
    add x<column_carry_1493>, x<fold_raw_129>, x<column_carry_1491>, asr #57
    ldp q<fold_even_132>, q<fold_odd_132>, [x1, #-160]
    usra v<fold_main_130>.2d, v<fold_tail_130>.2d, #7
    orr x7, x6, x<column_carry_1493>, lsl #57
    umov x<fold_raw_130>, v<fold_main_130>.d[0]
    addp v<fold_hor_132>.2d, v<fold_even_132>.2d, v<fold_odd_132>.2d
    uzp2 v<fold_prevodd_132>.2d, v<fold_odd_130>.2d, v<fold_even_132>.2d
    add x<column_carry_1510>, x<fold_raw_130>, x<column_carry_1493>, asr #57
    uzp1 v<fold_low_132>.2d, v<fold_even_132>.2d, v<fold_odd_132>.2d
    add v<fold_twice_132>.2d, v<fold_prevodd_132>.2d, v<fold_prevodd_132>.2d
    ubfx x6, x<column_carry_1493>, #7, #50
    sub v<fold_mix_132>.2d, v<fold_sum_132>.2d, v<fold_hor_132>.2d
    ext v<fold_previous_132>.16b, v<fold_mix_130>.16b, v<fold_mix_132>.16b, #8
    orr x6, x6, x<column_carry_1510>, lsl #50
    add v<fold_main_132>.2d, v<fold_low_132>.2d, v<fold_twice_132>.2d
    shl v<fold_tail_132>.2d, v<fold_mix_132>.2d, #36
    stp x7, x6, [x0, #400]
    ssra v<fold_main_132>.2d, v<fold_previous_132>.2d, #28
    umov x<fold_raw_131>, v<fold_main_130>.d[1]
    ubfx x6, x<column_carry_1510>, #14, #43
    usra v<fold_main_132>.2d, v<fold_tail_132>.2d, #7
    add x<column_carry_1514>, x<fold_raw_131>, x<column_carry_1510>, asr #57
    orr x7, x6, x<column_carry_1514>, lsl #43
    umov x<fold_raw_132>, v<fold_main_132>.d[0]
    ubfx x6, x<column_carry_1514>, #21, #36
    add x<column_carry_1531>, x<fold_raw_132>, x<column_carry_1514>, asr #57
    orr x6, x6, x<column_carry_1531>, lsl #36
    stp x7, x6, [x0, #416]
    ldp q<fold_even_134>, q<fold_odd_134>, [x1, #-128]
    addp v<fold_hor_134>.2d, v<fold_even_134>.2d, v<fold_odd_134>.2d
    uzp2 v<fold_prevodd_134>.2d, v<fold_odd_132>.2d, v<fold_even_134>.2d
    add v<fold_twice_134>.2d, v<fold_prevodd_134>.2d, v<fold_prevodd_134>.2d
    uzp1 v<fold_low_134>.2d, v<fold_even_134>.2d, v<fold_odd_134>.2d
    add v<fold_main_134>.2d, v<fold_low_134>.2d, v<fold_twice_134>.2d
    ldp q<fold_sum_134>, q<fold_sum_136>, [x2, #64]
    sub v<fold_mix_134>.2d, v<fold_sum_134>.2d, v<fold_hor_134>.2d
    ext v<fold_previous_134>.16b, v<fold_mix_132>.16b, v<fold_mix_134>.16b, #8
    ssra v<fold_main_134>.2d, v<fold_previous_134>.2d, #28
    umov x<fold_raw_133>, v<fold_main_132>.d[1]
    shl v<fold_tail_134>.2d, v<fold_mix_134>.2d, #36
    usra v<fold_main_134>.2d, v<fold_tail_134>.2d, #7
    add x<column_carry_1535>, x<fold_raw_133>, x<column_carry_1531>, asr #57
    ldp q<fold_even_136>, q<fold_odd_136>, [x1, #-96]
    lsl x6, x<column_carry_1531>, #7
    uzp2 v<fold_prevodd_136>.2d, v<fold_odd_134>.2d, v<fold_even_136>.2d
    umov x<fold_raw_134>, v<fold_main_134>.d[0]
    addp v<fold_hor_136>.2d, v<fold_even_136>.2d, v<fold_odd_136>.2d
    extr x7, x<column_carry_1535>, x6, #35
    add v<fold_twice_136>.2d, v<fold_prevodd_136>.2d, v<fold_prevodd_136>.2d
    ubfx x6, x<column_carry_1535>, #35, #22
    uzp1 v<fold_low_136>.2d, v<fold_even_136>.2d, v<fold_odd_136>.2d
    add x<column_carry_1552>, x<fold_raw_134>, x<column_carry_1535>, asr #57
    sub v<fold_mix_136>.2d, v<fold_sum_136>.2d, v<fold_hor_136>.2d
    ext v<fold_previous_136>.16b, v<fold_mix_134>.16b, v<fold_mix_136>.16b, #8
    add v<fold_main_136>.2d, v<fold_low_136>.2d, v<fold_twice_136>.2d
    orr x6, x6, x<column_carry_1552>, lsl #22
    ssra v<fold_main_136>.2d, v<fold_previous_136>.2d, #28
    shl v<fold_tail_136>.2d, v<fold_mix_136>.2d, #36
    stp x7, x6, [x0, #432]
    umov x<fold_raw_135>, v<fold_main_134>.d[1]
    add x<column_carry_1556>, x<fold_raw_135>, x<column_carry_1552>, asr #57
    lsl x6, x<column_carry_1552>, #7
    usra v<fold_main_136>.2d, v<fold_tail_136>.2d, #7
    umov x<fold_raw_136>, v<fold_main_136>.d[0]
    extr x7, x<column_carry_1556>, x6, #49
    lsl x6, x<column_carry_1556>, #7
    add x<column_carry_1573>, x<fold_raw_136>, x<column_carry_1556>, asr #57
    extr x6, x<column_carry_1573>, x6, #56
    stp x7, x6, [x0, #448]
    ldp q<fold_even_138>, q<fold_odd_138>, [x1, #-64]
    addp v<fold_hor_138>.2d, v<fold_even_138>.2d, v<fold_odd_138>.2d
    uzp2 v<fold_prevodd_138>.2d, v<fold_odd_136>.2d, v<fold_even_138>.2d
    add v<fold_twice_138>.2d, v<fold_prevodd_138>.2d, v<fold_prevodd_138>.2d
    uzp1 v<fold_low_138>.2d, v<fold_even_138>.2d, v<fold_odd_138>.2d
    add v<fold_main_138>.2d, v<fold_low_138>.2d, v<fold_twice_138>.2d
    ldp q<fold_sum_138>, q<fold_sum_140>, [x2, #96]
    sub v<fold_mix_138>.2d, v<fold_sum_138>.2d, v<fold_hor_138>.2d
    ext v<fold_previous_138>.16b, v<fold_mix_136>.16b, v<fold_mix_138>.16b, #8
    shl v<fold_tail_138>.2d, v<fold_mix_138>.2d, #36
    ssra v<fold_main_138>.2d, v<fold_previous_138>.2d, #28
    usra v<fold_main_138>.2d, v<fold_tail_138>.2d, #7
    ldp q<fold_even_140>, q<fold_odd_140>, [x1, #-32]
    umov x<fold_raw_137>, v<fold_main_136>.d[1]
    addp v<fold_hor_140>.2d, v<fold_even_140>.2d, v<fold_odd_140>.2d
    ubfx x6, x<column_carry_1573>, #56, #1
    uzp2 v<fold_prevodd_140>.2d, v<fold_odd_138>.2d, v<fold_even_140>.2d
    umov x<fold_raw_138>, v<fold_main_138>.d[0]
    umov x3, v<fold_odd_140>.d[1]
    add x<column_carry_1577>, x<fold_raw_137>, x<column_carry_1573>, asr #57
    sub v<fold_mix_140>.2d, v<fold_sum_140>.2d, v<fold_hor_140>.2d
    uzp1 v<fold_low_140>.2d, v<fold_even_140>.2d, v<fold_odd_140>.2d
    add x<column_carry_1593>, x<fold_raw_138>, x<column_carry_1577>, asr #57
    bfi x6, x<column_carry_1577>, #1, #57
    add v<fold_twice_140>.2d, v<fold_prevodd_140>.2d, v<fold_prevodd_140>.2d
    add v<fold_main_140>.2d, v<fold_low_140>.2d, v<fold_twice_140>.2d
    umov x<fold_raw_139>, v<fold_main_138>.d[1]
    ext v<fold_previous_140>.16b, v<fold_mix_138>.16b, v<fold_mix_140>.16b, #8
    umov x4, v<fold_mix_140>.d[1]
    orr x7, x6, x<column_carry_1593>, lsl #58
    shl v<fold_tail_140>.2d, v<fold_mix_140>.2d, #36
    ssra v<fold_main_140>.2d, v<fold_previous_140>.2d, #28
    ubfx x6, x<column_carry_1593>, #6, #51
    add x<column_carry_1596>, x<fold_raw_139>, x<column_carry_1593>, asr #57
    orr x6, x6, x<column_carry_1596>, lsl #51
    usra v<fold_main_140>.2d, v<fold_tail_140>.2d, #7
    umov x<fold_raw_140>, v<fold_main_140>.d[0]
    stp x7, x6, [x0, #464]
    add x<column_carry_1614>, x<fold_raw_140>, x<column_carry_1596>, asr #57
    ubfx x6, x<column_carry_1596>, #13, #44
    umov x<fold_raw_141>, v<fold_main_140>.d[1]
    orr x7, x6, x<column_carry_1614>, lsl #44
    ubfx x6, x<column_carry_1614>, #20, #37
    add x5, x<fold_raw_141>, x<column_carry_1614>, asr #57
    orr x6, x6, x5, lsl #37
    stp x7, x6, [x0, #480]
    ubfx x6, x5, #27, #30
slothy_zone7_end:
    // Restore the endpoint from the signed remainder.
slothy_zone8_begin:
    ldr x<fold_total142>, [x2, #128]
    ldp x<fold_even142>, x<fold_odd142>, [x1, #0]
    sub x<fold_sumdiff142>, x<fold_total142>, x<fold_even142>
    sub x<fold_mix142>, x<fold_sumdiff142>, x<fold_odd142>
    and x<fold_low142>, x<fold_mix142>, #0xfffffff
    lsl x<fold_last>, x<fold_odd142>, #1
    add x<fold_first142>, x<fold_even142>, x4, asr #28
    add x<fold_second142>, x<fold_first142>, x3, lsl #1
    add x<fold_full142>, x<fold_second142>, x<fold_low142>, lsl #29
    add x5, x<fold_full142>, x5, asr #57
    orr x7, x6, x5, lsl #30
    add x<fold_combined>, x<fold_last>, x<fold_mix142>, asr #28
    ubfx x6, x5, #34, #23
    add x5, x<fold_combined>, x5, asr #57
    orr x6, x6, x5, lsl #23
    stp x7, x6, [x0, #496]
slothy_zone8_end:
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
