// @id: mull_4096bits__10
// @tags: ntt, fft, nussbaumer, exact-lift, neon
// @parent: mull_4096bits__2
// @note: Recover exact weighted FFT coefficients with a power-of-two NTT residue.
// @wide-recipe: wide-ntt power2-lift leaf16 pack-first three-product-pairs paired-io paired-merge paired-leaf radix-four direct-rotated-loads fuse-spectrum radix8-fp fuse-twist direct-fp-products share-fp reuse-fp-registers fuse-fp-tail cache-fp-tail packed-inverse-weights fast-carry scale-untwist pair-output reuse-workspace block-fold vec-save
// @region-live-gprs: x3, x4, x5, x6, x7, x8, x9, x10, x11, x12, x13, x14, x15, x16, x17
// @region-live-vectors: v31
// @wide-ntt-neon-pool: d8-d15
// 32 unnormalized points, ring (Z/2^32)[Y]/(Y^16+1).
// Correction modulus 134217728; lift quotient error < 43946/1000000.

.text
.p2align 6
.global mul4096
.type mul4096, %function
mul4096:
    str x30, [sp, #-16]!
    stp x19, x20, [sp, #-16]!
    stp d8, d9, [sp, #-64]!
    stp d10, d11, [sp, #16]
    stp d12, d13, [sp, #32]
    stp d14, d15, [sp, #48]
    mrs x19, fpcr
    mrs x20, fpsr
    msr fpcr, xzr
    isb
    sub sp, sp, #1, lsl #12
    sub sp, sp, #3840
    add x3, sp, #0
    add x4, x3, #512
    add x13, x3, #1024
    add x14, x3, #3072
    mov x5, x1
    mov x6, x3
    bl .Lwntt_recenter
    neg x15, x8
    mov x5, x2
    mov x6, x4
    bl .Lwntt_recenter
    neg x16, x8
    mov x8, x3
    bl .Lwntt_fp_forward_128
    add x13, x13, #1024
    add x14, x14, #1024
    mov x8, x4
    bl .Lwntt_fp_forward_128
    sub x13, x13, #1024
    sub x14, x14, #1024
    bl .Lwntt_fp_spectral
    bl .Lwntt_fp_inverse_128
    movi v31.4s, #0
    mov x5, x3
    add x3, sp, #3072
    mov x6, x3
    mov x9, #2
    bl .Lwntt_ring_pack
    mov x12, x3
    bl .Lwntt_ring_forward
    mov x5, x4
    add x4, sp, #1, lsl #12
    add x4, x4, #1024
    mov x6, x4
    mov x9, #2
    bl .Lwntt_ring_pack
    mov x12, x4
    bl .Lwntt_ring_forward
    add x10, sp, #1, lsl #12
    add x10, x10, #3072
    bl .Lwntt_ring_products
    mov x12, x3
    bl .Lwntt_ring_inverse
    mov x5, x3
    add x6, x3, #1024
    add x14, sp, #0
    mov x7, x14
    mov x9, #4
    bl .Lwntt_ring_fold
    mov x3, x14
    bl .Lwntt_lift
    b .Lwntt_return
.Lwntt_recenter:
    mov x7, #0x8000000080000000
    mov x9, #16
    cmn xzr, xzr
.Lwntt_recenter_loop:
    ldp x8, x10, [x5], #16
    ldp x11, x12, [x5], #16
    adcs x8, x8, x7
    eor x8, x8, x7
    adcs x10, x10, x7
    eor x10, x10, x7
    adcs x11, x11, x7
    eor x11, x11, x7
    adcs x12, x12, x7
    eor x12, x12, x7
    stp x8, x10, [x6], #16
    stp x11, x12, [x6], #16
    sub x9, x9, #1
    cbnz x9, .Lwntt_recenter_loop
    cset x8, cs
    ret
.Lwntt_fp_forward_128:
    mov x5, x13
    mov x6, x14
    mov x10, #128
    adr x7, .Lwntt_fp_input_eight
    ldp q22, q23, [x7]
    ldp q24, q25, [x7, #32]
    ldp q29, q30, [x7, #64]
    ldr q31, [x7, #96]
    adr x7, .Lwntt_fp_weighted_eight
    adr x11, .Lwntt_sqrt_half
    ldr q28, [x11]
.Lwntt_fp_forward_128_loop:
    ldr d0, [x8]
    sxtl v0.2d, v0.2s
    scvtf v0.2d, v0.2d
    movi v1.2d, #0
    ldr d2, [x8, #64]
    sxtl v2.2d, v2.2s
    scvtf v2.2d, v2.2d
    fmul v3.2d, v2.2d, v22.d[1]
    fmul v2.2d, v2.2d, v22.d[0]
    ldr d4, [x8, #128]
    sxtl v4.2d, v4.2s
    scvtf v4.2d, v4.2d
    fmul v5.2d, v4.2d, v23.d[1]
    fmul v4.2d, v4.2d, v23.d[0]
    ldr d6, [x8, #192]
    sxtl v6.2d, v6.2s
    scvtf v6.2d, v6.2d
    fmul v7.2d, v6.2d, v24.d[1]
    fmul v6.2d, v6.2d, v24.d[0]
    ldr d8, [x8, #256]
    sxtl v8.2d, v8.2s
    scvtf v8.2d, v8.2d
    fmul v9.2d, v8.2d, v25.d[1]
    fmul v8.2d, v8.2d, v25.d[0]
    ldr d10, [x8, #320]
    sxtl v10.2d, v10.2s
    scvtf v10.2d, v10.2d
    fmul v11.2d, v10.2d, v29.d[1]
    fmul v10.2d, v10.2d, v29.d[0]
    ldr d12, [x8, #384]
    sxtl v12.2d, v12.2s
    scvtf v12.2d, v12.2d
    fmul v13.2d, v12.2d, v30.d[1]
    fmul v12.2d, v12.2d, v30.d[0]
    ldr d14, [x8, #448]
    sxtl v14.2d, v14.2s
    scvtf v14.2d, v14.2d
    fmul v15.2d, v14.2d, v31.d[1]
    fmul v14.2d, v14.2d, v31.d[0]
    fsub v26.2d, v0.2d, v8.2d
    fsub v27.2d, v1.2d, v9.2d
    fadd v0.2d, v0.2d, v8.2d
    fadd v1.2d, v1.2d, v9.2d
    fsub v8.2d, v2.2d, v10.2d
    fsub v9.2d, v3.2d, v11.2d
    fadd v2.2d, v2.2d, v10.2d
    fadd v3.2d, v3.2d, v11.2d
    fsub v10.2d, v4.2d, v12.2d
    fsub v11.2d, v5.2d, v13.2d
    fadd v4.2d, v4.2d, v12.2d
    fadd v5.2d, v5.2d, v13.2d
    fsub v12.2d, v6.2d, v14.2d
    fsub v13.2d, v7.2d, v15.2d
    fadd v6.2d, v6.2d, v14.2d
    fadd v7.2d, v7.2d, v15.2d
    fadd v16.2d, v8.2d, v9.2d
    fsub v17.2d, v9.2d, v8.2d
    fmul v8.2d, v16.2d, v28.2d
    fmul v9.2d, v17.2d, v28.2d
    fneg v16.2d, v10.2d
    mov v10.16b, v11.16b
    mov v11.16b, v16.16b
    fsub v16.2d, v13.2d, v12.2d
    fadd v17.2d, v12.2d, v13.2d
    fmul v12.2d, v16.2d, v28.2d
    fmul v13.2d, v17.2d, v28.2d
    fneg v13.2d, v13.2d
    fadd v16.2d, v0.2d, v4.2d
    fadd v17.2d, v1.2d, v5.2d
    fsub v4.2d, v0.2d, v4.2d
    fsub v5.2d, v1.2d, v5.2d
    fadd v18.2d, v2.2d, v6.2d
    fadd v19.2d, v3.2d, v7.2d
    fsub v6.2d, v2.2d, v6.2d
    fsub v7.2d, v3.2d, v7.2d
    fadd v0.2d, v16.2d, v18.2d
    fadd v1.2d, v17.2d, v19.2d
    fsub v2.2d, v16.2d, v18.2d
    fsub v3.2d, v17.2d, v19.2d
    fsub v16.2d, v4.2d, v7.2d
    fadd v17.2d, v5.2d, v6.2d
    fadd v4.2d, v4.2d, v7.2d
    fsub v5.2d, v5.2d, v6.2d
    mov v6.16b, v16.16b
    mov v7.16b, v17.16b
    fadd v16.2d, v26.2d, v10.2d
    fadd v17.2d, v27.2d, v11.2d
    fsub v10.2d, v26.2d, v10.2d
    fsub v11.2d, v27.2d, v11.2d
    fadd v18.2d, v8.2d, v12.2d
    fadd v19.2d, v9.2d, v13.2d
    fsub v12.2d, v8.2d, v12.2d
    fsub v13.2d, v9.2d, v13.2d
    fadd v26.2d, v16.2d, v18.2d
    fadd v27.2d, v17.2d, v19.2d
    fsub v8.2d, v16.2d, v18.2d
    fsub v9.2d, v17.2d, v19.2d
    fsub v16.2d, v10.2d, v13.2d
    fadd v17.2d, v11.2d, v12.2d
    fadd v10.2d, v10.2d, v13.2d
    fsub v11.2d, v11.2d, v12.2d
    mov v12.16b, v16.16b
    mov v13.16b, v17.16b
    ldp q16, q17, [x7]
    fmul v20.2d, v0.2d, v16.2d
    fmul v21.2d, v1.2d, v16.2d
    ldp q18, q19, [x7, #32]
    fmul v14.2d, v2.2d, v18.2d
    fmul v15.2d, v3.2d, v18.2d
    fmla v20.2d, v1.2d, v17.2d
    fmls v21.2d, v0.2d, v17.2d
    str q20, [x5]
    str q21, [x6]
    fmla v14.2d, v3.2d, v19.2d
    fmls v15.2d, v2.2d, v19.2d
    str q14, [x5, #128]
    str q15, [x6, #128]
    ldp q16, q17, [x7, #64]
    fmul v20.2d, v4.2d, v16.2d
    fmul v21.2d, v5.2d, v16.2d
    ldp q18, q19, [x7, #96]
    fmul v14.2d, v6.2d, v18.2d
    fmul v15.2d, v7.2d, v18.2d
    fmla v20.2d, v5.2d, v17.2d
    fmls v21.2d, v4.2d, v17.2d
    str q20, [x5, #256]
    str q21, [x6, #256]
    fmla v14.2d, v7.2d, v19.2d
    fmls v15.2d, v6.2d, v19.2d
    str q14, [x5, #384]
    str q15, [x6, #384]
    ldp q16, q17, [x7, #128]
    fmul v20.2d, v26.2d, v16.2d
    fmul v21.2d, v27.2d, v16.2d
    ldp q18, q19, [x7, #160]
    fmul v14.2d, v8.2d, v18.2d
    fmul v15.2d, v9.2d, v18.2d
    fmla v20.2d, v27.2d, v17.2d
    fmls v21.2d, v26.2d, v17.2d
    str q20, [x5, #512]
    str q21, [x6, #512]
    fmla v14.2d, v9.2d, v19.2d
    fmls v15.2d, v8.2d, v19.2d
    str q14, [x5, #640]
    str q15, [x6, #640]
    ldp q16, q17, [x7, #192]
    fmul v20.2d, v10.2d, v16.2d
    fmul v21.2d, v11.2d, v16.2d
    ldp q18, q19, [x7, #224]
    fmul v14.2d, v12.2d, v18.2d
    fmul v15.2d, v13.2d, v18.2d
    fmla v20.2d, v11.2d, v17.2d
    fmls v21.2d, v10.2d, v17.2d
    str q20, [x5, #768]
    str q21, [x6, #768]
    fmla v14.2d, v13.2d, v19.2d
    fmls v15.2d, v12.2d, v19.2d
    str q14, [x5, #896]
    str q15, [x6, #896]
    add x8, x8, #8
    add x5, x5, #16
    add x6, x6, #16
    add x7, x7, #256
    subs x10, x10, #16
    b.ne .Lwntt_fp_forward_128_loop
    ret
.Lwntt_fp_forward_sixteen_tile:
    ldp q0, q8, [x8]
    ldp q1, q9, [x10]
    ldp q2, q10, [x8, #32]
    ldp q3, q11, [x10, #32]
    ldp q4, q12, [x8, #64]
    ldp q5, q13, [x10, #64]
    ldp q6, q14, [x8, #96]
    ldp q7, q15, [x10, #96]
    fadd v16.2d, v0.2d, v4.2d
    fadd v17.2d, v1.2d, v5.2d
    fsub v4.2d, v0.2d, v4.2d
    fsub v5.2d, v1.2d, v5.2d
    fadd v18.2d, v2.2d, v6.2d
    fadd v19.2d, v3.2d, v7.2d
    fsub v6.2d, v2.2d, v6.2d
    fsub v7.2d, v3.2d, v7.2d
    fadd v0.2d, v16.2d, v18.2d
    fadd v1.2d, v17.2d, v19.2d
    fsub v2.2d, v16.2d, v18.2d
    fsub v3.2d, v17.2d, v19.2d
    fsub v26.2d, v4.2d, v7.2d
    fadd v27.2d, v5.2d, v6.2d
    fadd v4.2d, v4.2d, v7.2d
    fsub v5.2d, v5.2d, v6.2d
    fmul v6.2d, v2.2d, v22.2d
    fmul v7.2d, v3.2d, v22.2d
    fmla v6.2d, v3.2d, v23.2d
    fmls v7.2d, v2.2d, v23.2d
    fmul v2.2d, v4.2d, v20.2d
    fmul v3.2d, v5.2d, v20.2d
    fmla v2.2d, v5.2d, v21.2d
    fmls v3.2d, v4.2d, v21.2d
    ldp q24, q25, [x7, #64]
    fmul v4.2d, v26.2d, v24.2d
    fmul v5.2d, v27.2d, v24.2d
    fmla v4.2d, v27.2d, v25.2d
    fmls v5.2d, v26.2d, v25.2d
    fadd v16.2d, v8.2d, v12.2d
    fadd v17.2d, v9.2d, v13.2d
    fsub v12.2d, v8.2d, v12.2d
    fsub v13.2d, v9.2d, v13.2d
    fadd v18.2d, v10.2d, v14.2d
    fadd v19.2d, v11.2d, v15.2d
    fsub v14.2d, v10.2d, v14.2d
    fsub v15.2d, v11.2d, v15.2d
    fadd v8.2d, v16.2d, v18.2d
    fadd v9.2d, v17.2d, v19.2d
    fsub v10.2d, v16.2d, v18.2d
    fsub v11.2d, v17.2d, v19.2d
    fsub v26.2d, v12.2d, v15.2d
    fadd v27.2d, v13.2d, v14.2d
    fadd v12.2d, v12.2d, v15.2d
    fsub v13.2d, v13.2d, v14.2d
    fmul v14.2d, v10.2d, v30.2d
    fmul v15.2d, v11.2d, v30.2d
    fmla v14.2d, v11.2d, v31.2d
    fmls v15.2d, v10.2d, v31.2d
    fmul v10.2d, v12.2d, v28.2d
    fmul v11.2d, v13.2d, v28.2d
    fmla v10.2d, v13.2d, v29.2d
    fmls v11.2d, v12.2d, v29.2d
    ldp q24, q25, [x7, #160]
    fmul v12.2d, v26.2d, v24.2d
    fmul v13.2d, v27.2d, v24.2d
    fmla v12.2d, v27.2d, v25.2d
    fmls v13.2d, v26.2d, v25.2d
    trn1 v26.2d, v0.2d, v6.2d
    trn2 v6.2d, v0.2d, v6.2d
    trn1 v27.2d, v1.2d, v7.2d
    trn2 v7.2d, v1.2d, v7.2d
    trn1 v0.2d, v8.2d, v14.2d
    trn2 v14.2d, v8.2d, v14.2d
    trn1 v1.2d, v9.2d, v15.2d
    trn2 v15.2d, v9.2d, v15.2d
    trn1 v8.2d, v2.2d, v4.2d
    trn2 v4.2d, v2.2d, v4.2d
    trn1 v9.2d, v3.2d, v5.2d
    trn2 v5.2d, v3.2d, v5.2d
    trn1 v2.2d, v10.2d, v12.2d
    trn2 v12.2d, v10.2d, v12.2d
    trn1 v3.2d, v11.2d, v13.2d
    trn2 v13.2d, v11.2d, v13.2d
    fadd v16.2d, v26.2d, v0.2d
    fadd v17.2d, v27.2d, v1.2d
    fsub v0.2d, v26.2d, v0.2d
    fsub v1.2d, v27.2d, v1.2d
    fadd v18.2d, v6.2d, v14.2d
    fadd v19.2d, v7.2d, v15.2d
    fsub v14.2d, v6.2d, v14.2d
    fsub v15.2d, v7.2d, v15.2d
    fadd v26.2d, v16.2d, v18.2d
    fadd v27.2d, v17.2d, v19.2d
    fsub v6.2d, v16.2d, v18.2d
    fsub v7.2d, v17.2d, v19.2d
    fsub v10.2d, v0.2d, v15.2d
    fadd v11.2d, v1.2d, v14.2d
    fadd v0.2d, v0.2d, v15.2d
    fsub v1.2d, v1.2d, v14.2d
    fadd v16.2d, v8.2d, v2.2d
    fadd v17.2d, v9.2d, v3.2d
    fsub v2.2d, v8.2d, v2.2d
    fsub v3.2d, v9.2d, v3.2d
    fadd v18.2d, v4.2d, v12.2d
    fadd v19.2d, v5.2d, v13.2d
    fsub v12.2d, v4.2d, v12.2d
    fsub v13.2d, v5.2d, v13.2d
    fadd v8.2d, v16.2d, v18.2d
    fadd v9.2d, v17.2d, v19.2d
    fsub v4.2d, v16.2d, v18.2d
    fsub v5.2d, v17.2d, v19.2d
    fsub v14.2d, v2.2d, v13.2d
    fadd v15.2d, v3.2d, v12.2d
    fadd v2.2d, v2.2d, v13.2d
    fsub v3.2d, v3.2d, v12.2d
    ret
.Lwntt_fp_spectral:
    mov x17, x30
    mov x5, x13
    mov x6, x14
    add x11, x13, #1024
    add x12, x14, #1024
    mov x9, #8
    adr x7, .Lwntt_fp_weights_16
    ldp q20, q21, [x7]
    ldp q22, q23, [x7, #32]
    ldp q28, q29, [x7, #96]
    ldp q30, q31, [x7, #128]
.Lwntt_fp_spectral_loop:
    mov x8, x5
    mov x10, x6
    bl .Lwntt_fp_forward_sixteen_tile
    stp q26, q6, [x5]
    stp q27, q7, [x6]
    stp q0, q10, [x5, #32]
    stp q1, q11, [x6, #32]
    stp q8, q4, [x5, #64]
    stp q9, q5, [x6, #64]
    stp q2, q14, [x5, #96]
    stp q3, q15, [x6, #96]
    mov x8, x11
    mov x10, x12
    bl .Lwntt_fp_forward_sixteen_tile
    ldp q24, q25, [x5]
    ldp q16, q17, [x6]
    fmul v12.2d, v26.2d, v24.2d
    fmul v13.2d, v26.2d, v16.2d
    fmls v12.2d, v27.2d, v16.2d
    fmla v13.2d, v27.2d, v24.2d
    fmul v26.2d, v6.2d, v25.2d
    fmul v27.2d, v6.2d, v17.2d
    fmls v26.2d, v7.2d, v17.2d
    fmla v27.2d, v7.2d, v25.2d
    ldp q24, q25, [x5, #32]
    ldp q16, q17, [x6, #32]
    fmul v6.2d, v0.2d, v24.2d
    fmul v7.2d, v0.2d, v16.2d
    fmls v6.2d, v1.2d, v16.2d
    fmla v7.2d, v1.2d, v24.2d
    fmul v0.2d, v10.2d, v25.2d
    fmul v1.2d, v10.2d, v17.2d
    fmls v0.2d, v11.2d, v17.2d
    fmla v1.2d, v11.2d, v25.2d
    fadd v16.2d, v12.2d, v26.2d
    fadd v17.2d, v13.2d, v27.2d
    fsub v26.2d, v12.2d, v26.2d
    fsub v27.2d, v13.2d, v27.2d
    fadd v18.2d, v6.2d, v0.2d
    fadd v19.2d, v7.2d, v1.2d
    fsub v0.2d, v6.2d, v0.2d
    fsub v1.2d, v7.2d, v1.2d
    fadd v12.2d, v16.2d, v18.2d
    fadd v13.2d, v17.2d, v19.2d
    fsub v6.2d, v16.2d, v18.2d
    fsub v7.2d, v17.2d, v19.2d
    fsub v10.2d, v26.2d, v1.2d
    fadd v11.2d, v27.2d, v0.2d
    fadd v26.2d, v26.2d, v1.2d
    fsub v27.2d, v27.2d, v0.2d
    ldp q24, q25, [x5, #64]
    ldp q16, q17, [x6, #64]
    fmul v0.2d, v8.2d, v24.2d
    fmul v1.2d, v8.2d, v16.2d
    fmls v0.2d, v9.2d, v16.2d
    fmla v1.2d, v9.2d, v24.2d
    fmul v8.2d, v4.2d, v25.2d
    fmul v9.2d, v4.2d, v17.2d
    fmls v8.2d, v5.2d, v17.2d
    fmla v9.2d, v5.2d, v25.2d
    ldp q24, q25, [x5, #96]
    ldp q16, q17, [x6, #96]
    fmul v4.2d, v2.2d, v24.2d
    fmul v5.2d, v2.2d, v16.2d
    fmls v4.2d, v3.2d, v16.2d
    fmla v5.2d, v3.2d, v24.2d
    fmul v2.2d, v14.2d, v25.2d
    fmul v3.2d, v14.2d, v17.2d
    fmls v2.2d, v15.2d, v17.2d
    fmla v3.2d, v15.2d, v25.2d
    fadd v16.2d, v0.2d, v8.2d
    fadd v17.2d, v1.2d, v9.2d
    fsub v8.2d, v0.2d, v8.2d
    fsub v9.2d, v1.2d, v9.2d
    fadd v18.2d, v4.2d, v2.2d
    fadd v19.2d, v5.2d, v3.2d
    fsub v2.2d, v4.2d, v2.2d
    fsub v3.2d, v5.2d, v3.2d
    fadd v0.2d, v16.2d, v18.2d
    fadd v1.2d, v17.2d, v19.2d
    fsub v4.2d, v16.2d, v18.2d
    fsub v5.2d, v17.2d, v19.2d
    fsub v14.2d, v8.2d, v3.2d
    fadd v15.2d, v9.2d, v2.2d
    fadd v8.2d, v8.2d, v3.2d
    fsub v9.2d, v9.2d, v2.2d
    trn1 v2.2d, v12.2d, v10.2d
    trn2 v10.2d, v12.2d, v10.2d
    trn1 v3.2d, v13.2d, v11.2d
    trn2 v11.2d, v13.2d, v11.2d
    trn1 v12.2d, v0.2d, v14.2d
    trn2 v14.2d, v0.2d, v14.2d
    trn1 v13.2d, v1.2d, v15.2d
    trn2 v15.2d, v1.2d, v15.2d
    trn1 v0.2d, v6.2d, v26.2d
    trn2 v26.2d, v6.2d, v26.2d
    trn1 v1.2d, v7.2d, v27.2d
    trn2 v27.2d, v7.2d, v27.2d
    trn1 v6.2d, v4.2d, v8.2d
    trn2 v8.2d, v4.2d, v8.2d
    trn1 v7.2d, v5.2d, v9.2d
    trn2 v9.2d, v5.2d, v9.2d
    fmul v4.2d, v10.2d, v22.2d
    fmul v5.2d, v11.2d, v22.2d
    fmls v4.2d, v11.2d, v23.2d
    fmla v5.2d, v10.2d, v23.2d
    fmul v10.2d, v12.2d, v20.2d
    fmul v11.2d, v13.2d, v20.2d
    fmls v10.2d, v13.2d, v21.2d
    fmla v11.2d, v12.2d, v21.2d
    ldp q24, q25, [x7, #64]
    fmul v12.2d, v14.2d, v24.2d
    fmul v13.2d, v15.2d, v24.2d
    fmls v12.2d, v15.2d, v25.2d
    fmla v13.2d, v14.2d, v25.2d
    fadd v16.2d, v2.2d, v4.2d
    fadd v17.2d, v3.2d, v5.2d
    fsub v4.2d, v2.2d, v4.2d
    fsub v5.2d, v3.2d, v5.2d
    fadd v18.2d, v10.2d, v12.2d
    fadd v19.2d, v11.2d, v13.2d
    fsub v12.2d, v10.2d, v12.2d
    fsub v13.2d, v11.2d, v13.2d
    fadd v2.2d, v16.2d, v18.2d
    fadd v3.2d, v17.2d, v19.2d
    fsub v10.2d, v16.2d, v18.2d
    fsub v11.2d, v17.2d, v19.2d
    fsub v14.2d, v4.2d, v13.2d
    fadd v15.2d, v5.2d, v12.2d
    fadd v4.2d, v4.2d, v13.2d
    fsub v5.2d, v5.2d, v12.2d
    fmul v12.2d, v26.2d, v30.2d
    fmul v13.2d, v27.2d, v30.2d
    fmls v12.2d, v27.2d, v31.2d
    fmla v13.2d, v26.2d, v31.2d
    fmul v26.2d, v6.2d, v28.2d
    fmul v27.2d, v7.2d, v28.2d
    fmls v26.2d, v7.2d, v29.2d
    fmla v27.2d, v6.2d, v29.2d
    ldp q24, q25, [x7, #160]
    fmul v6.2d, v8.2d, v24.2d
    fmul v7.2d, v9.2d, v24.2d
    fmls v6.2d, v9.2d, v25.2d
    fmla v7.2d, v8.2d, v25.2d
    fadd v16.2d, v0.2d, v12.2d
    fadd v17.2d, v1.2d, v13.2d
    fsub v12.2d, v0.2d, v12.2d
    fsub v13.2d, v1.2d, v13.2d
    fadd v18.2d, v26.2d, v6.2d
    fadd v19.2d, v27.2d, v7.2d
    fsub v6.2d, v26.2d, v6.2d
    fsub v7.2d, v27.2d, v7.2d
    fadd v0.2d, v16.2d, v18.2d
    fadd v1.2d, v17.2d, v19.2d
    fsub v26.2d, v16.2d, v18.2d
    fsub v27.2d, v17.2d, v19.2d
    fsub v8.2d, v12.2d, v7.2d
    fadd v9.2d, v13.2d, v6.2d
    fadd v12.2d, v12.2d, v7.2d
    fsub v13.2d, v13.2d, v6.2d
    stp q2, q0, [x5]
    stp q3, q1, [x6]
    stp q14, q8, [x5, #32]
    stp q15, q9, [x6, #32]
    stp q10, q26, [x5, #64]
    stp q11, q27, [x6, #64]
    stp q4, q12, [x5, #96]
    stp q5, q13, [x6, #96]
    add x5, x5, #128
    add x6, x6, #128
    add x11, x11, #128
    add x12, x12, #128
    subs x9, x9, #1
    b.ne .Lwntt_fp_spectral_loop
    ret x17
.Lwntt_fp_inverse_128:
    mov x5, x13
    mov x6, x14
    mov x10, #128
    adr x7, .Lwntt_fp_weights_128
    adr x11, .Lwntt_sqrt_half
    ldr q28, [x11]
    adr x11, .Lwntt_scaled_untwist_weights
.Lwntt_fp_inverse_128_loop:
    ldr q0, [x5]
    ldr q1, [x6]
    ldr q2, [x5, #128]
    ldr q3, [x6, #128]
    ldr q4, [x5, #256]
    ldr q5, [x6, #256]
    ldr q6, [x5, #384]
    ldr q7, [x6, #384]
    ldr q8, [x5, #512]
    ldr q9, [x6, #512]
    ldr q10, [x5, #640]
    ldr q11, [x6, #640]
    ldr q12, [x5, #768]
    ldr q13, [x6, #768]
    ldr q14, [x5, #896]
    ldr q15, [x6, #896]
    ldp q24, q25, [x7]
    fmul v26.2d, v2.2d, v24.2d
    fmul v27.2d, v3.2d, v24.2d
    fmls v26.2d, v3.2d, v25.2d
    fmla v27.2d, v2.2d, v25.2d
    ldp q24, q25, [x7, #32]
    fmul v2.2d, v4.2d, v24.2d
    fmul v3.2d, v5.2d, v24.2d
    fmls v2.2d, v5.2d, v25.2d
    fmla v3.2d, v4.2d, v25.2d
    ldp q24, q25, [x7, #64]
    fmul v4.2d, v6.2d, v24.2d
    fmul v5.2d, v7.2d, v24.2d
    fmls v4.2d, v7.2d, v25.2d
    fmla v5.2d, v6.2d, v25.2d
    ldp q24, q25, [x7, #96]
    fmul v6.2d, v8.2d, v24.2d
    fmul v7.2d, v9.2d, v24.2d
    fmls v6.2d, v9.2d, v25.2d
    fmla v7.2d, v8.2d, v25.2d
    ldp q24, q25, [x7, #128]
    fmul v8.2d, v10.2d, v24.2d
    fmul v9.2d, v11.2d, v24.2d
    fmls v8.2d, v11.2d, v25.2d
    fmla v9.2d, v10.2d, v25.2d
    ldp q24, q25, [x7, #160]
    fmul v10.2d, v12.2d, v24.2d
    fmul v11.2d, v13.2d, v24.2d
    fmls v10.2d, v13.2d, v25.2d
    fmla v11.2d, v12.2d, v25.2d
    ldp q24, q25, [x7, #192]
    fmul v12.2d, v14.2d, v24.2d
    fmul v13.2d, v15.2d, v24.2d
    fmls v12.2d, v15.2d, v25.2d
    fmla v13.2d, v14.2d, v25.2d
    fadd v16.2d, v0.2d, v26.2d
    fadd v17.2d, v1.2d, v27.2d
    fsub v18.2d, v0.2d, v26.2d
    fsub v19.2d, v1.2d, v27.2d
    fadd v20.2d, v2.2d, v4.2d
    fadd v21.2d, v3.2d, v5.2d
    fsub v22.2d, v2.2d, v4.2d
    fsub v23.2d, v3.2d, v5.2d
    fadd v0.2d, v16.2d, v20.2d
    fadd v1.2d, v17.2d, v21.2d
    fsub v26.2d, v18.2d, v23.2d
    fadd v27.2d, v19.2d, v22.2d
    fsub v2.2d, v16.2d, v20.2d
    fsub v3.2d, v17.2d, v21.2d
    fadd v4.2d, v18.2d, v23.2d
    fsub v5.2d, v19.2d, v22.2d
    fadd v16.2d, v6.2d, v8.2d
    fadd v17.2d, v7.2d, v9.2d
    fsub v18.2d, v6.2d, v8.2d
    fsub v19.2d, v7.2d, v9.2d
    fadd v20.2d, v10.2d, v12.2d
    fadd v21.2d, v11.2d, v13.2d
    fsub v22.2d, v10.2d, v12.2d
    fsub v23.2d, v11.2d, v13.2d
    fadd v6.2d, v16.2d, v20.2d
    fadd v7.2d, v17.2d, v21.2d
    fsub v8.2d, v18.2d, v23.2d
    fadd v9.2d, v19.2d, v22.2d
    fsub v10.2d, v16.2d, v20.2d
    fsub v11.2d, v17.2d, v21.2d
    fadd v12.2d, v18.2d, v23.2d
    fsub v13.2d, v19.2d, v22.2d
    fsub v16.2d, v8.2d, v9.2d
    fadd v17.2d, v9.2d, v8.2d
    fmul v8.2d, v16.2d, v28.2d
    fmul v9.2d, v17.2d, v28.2d
    fneg v16.2d, v11.2d
    mov v11.16b, v10.16b
    mov v10.16b, v16.16b
    fadd v16.2d, v13.2d, v12.2d
    fsub v17.2d, v12.2d, v13.2d
    fmul v12.2d, v16.2d, v28.2d
    fmul v13.2d, v17.2d, v28.2d
    fneg v12.2d, v12.2d
    fsub v14.2d, v0.2d, v6.2d
    fsub v15.2d, v1.2d, v7.2d
    fadd v0.2d, v0.2d, v6.2d
    fadd v1.2d, v1.2d, v7.2d
    fsub v6.2d, v26.2d, v8.2d
    fsub v7.2d, v27.2d, v9.2d
    fadd v26.2d, v26.2d, v8.2d
    fadd v27.2d, v27.2d, v9.2d
    fsub v8.2d, v2.2d, v10.2d
    fsub v9.2d, v3.2d, v11.2d
    fadd v2.2d, v2.2d, v10.2d
    fadd v3.2d, v3.2d, v11.2d
    fsub v10.2d, v4.2d, v12.2d
    fsub v11.2d, v5.2d, v13.2d
    fadd v4.2d, v4.2d, v12.2d
    fadd v5.2d, v5.2d, v13.2d
    ldp q16, q17, [x11]
    fmul v20.2d, v0.2d, v16.2d
    fmul v21.2d, v1.2d, v16.2d
    fmla v20.2d, v1.2d, v17.2d
    fmls v21.2d, v0.2d, v17.2d
    str q20, [x5]
    str q21, [x5, #1024]
    ldp q16, q17, [x11, #32]
    fmul v20.2d, v26.2d, v16.2d
    fmul v21.2d, v27.2d, v16.2d
    fmla v20.2d, v27.2d, v17.2d
    fmls v21.2d, v26.2d, v17.2d
    str q20, [x5, #128]
    str q21, [x5, #1152]
    ldp q16, q17, [x11, #64]
    fmul v20.2d, v2.2d, v16.2d
    fmul v21.2d, v3.2d, v16.2d
    fmla v20.2d, v3.2d, v17.2d
    fmls v21.2d, v2.2d, v17.2d
    str q20, [x5, #256]
    str q21, [x5, #1280]
    ldp q16, q17, [x11, #96]
    fmul v20.2d, v4.2d, v16.2d
    fmul v21.2d, v5.2d, v16.2d
    fmla v20.2d, v5.2d, v17.2d
    fmls v21.2d, v4.2d, v17.2d
    str q20, [x5, #384]
    str q21, [x5, #1408]
    ldp q16, q17, [x11, #128]
    fmul v20.2d, v14.2d, v16.2d
    fmul v21.2d, v15.2d, v16.2d
    fmla v20.2d, v15.2d, v17.2d
    fmls v21.2d, v14.2d, v17.2d
    str q20, [x5, #512]
    str q21, [x5, #1536]
    ldp q16, q17, [x11, #160]
    fmul v20.2d, v6.2d, v16.2d
    fmul v21.2d, v7.2d, v16.2d
    fmla v20.2d, v7.2d, v17.2d
    fmls v21.2d, v6.2d, v17.2d
    str q20, [x5, #640]
    str q21, [x5, #1664]
    ldp q16, q17, [x11, #192]
    fmul v20.2d, v8.2d, v16.2d
    fmul v21.2d, v9.2d, v16.2d
    fmla v20.2d, v9.2d, v17.2d
    fmls v21.2d, v8.2d, v17.2d
    str q20, [x5, #768]
    str q21, [x5, #1792]
    ldp q16, q17, [x11, #224]
    fmul v20.2d, v10.2d, v16.2d
    fmul v21.2d, v11.2d, v16.2d
    fmla v20.2d, v11.2d, v17.2d
    fmls v21.2d, v10.2d, v17.2d
    str q20, [x5, #896]
    str q21, [x5, #1920]
    add x11, x11, #256
    add x5, x5, #16
    add x6, x6, #16
    add x7, x7, #224
    subs x10, x10, #16
    b.ne .Lwntt_fp_inverse_128_loop
    ret
.Lwntt_ring_pack:

    // Use the lower-half support to absorb the second forward layer.
slothy_zone0_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_3>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    ldr q<input_4>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    zip1 v<zip1_5>.4s, v<input_1>.4s, v<input_2>.4s
    zip2 v<zip2_6>.4s, v<input_1>.4s, v<input_2>.4s
    zip1 v<zip1_7>.4s, v<input_3>.4s, v<input_4>.4s
    zip2 v<zip2_8>.4s, v<input_3>.4s, v<input_4>.4s
    zip1 v<zip1_9>.2d, v<zip1_5>.2d, v<zip1_7>.2d
    zip2 v<zip2_10>.2d, v<zip1_5>.2d, v<zip1_7>.2d
    zip1 v<zip1_11>.2d, v<zip2_6>.2d, v<zip2_8>.2d
    zip2 v<zip2_12>.2d, v<zip2_6>.2d, v<zip2_8>.2d
    ldr q<input_13>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_14>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_15>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    ldr q<input_16>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    zip1 v<zip1_17>.4s, v<input_13>.4s, v<input_14>.4s
    zip2 v<zip2_18>.4s, v<input_13>.4s, v<input_14>.4s
    zip1 v<zip1_19>.4s, v<input_15>.4s, v<input_16>.4s
    zip2 v<zip2_20>.4s, v<input_15>.4s, v<input_16>.4s
    zip1 v<zip1_21>.2d, v<zip1_17>.2d, v<zip1_19>.2d
    zip2 v<zip2_22>.2d, v<zip1_17>.2d, v<zip1_19>.2d
    zip1 v<zip1_23>.2d, v<zip2_18>.2d, v<zip2_20>.2d
    zip2 v<zip2_24>.2d, v<zip2_18>.2d, v<zip2_20>.2d
    add v<add_25>.4s, v<zip1_9>.4s, v<zip1_21>.4s
    str q<add_25>, [x6] // @slothy:writes=[ntt_x6_0]
    sub v<sub_26>.4s, v<zip1_9>.4s, v<zip1_21>.4s
    str q<sub_26>, [x6, #512] // @slothy:writes=[ntt_x6_512]
    str q<zip1_9>, [x6, #1024] // @slothy:writes=[ntt_x6_1024]
    str q<zip1_9>, [x6, #1536] // @slothy:writes=[ntt_x6_1536]
    str q31, [x6, #32] // @slothy:writes=[ntt_x6_32]
    str q31, [x6, #544] // @slothy:writes=[ntt_x6_544]
    str q<zip1_21>, [x6, #1056] // @slothy:writes=[ntt_x6_1056]
    sub v<sub_27>.4s, v31.4s, v<zip1_21>.4s
    str q<sub_27>, [x6, #1568] // @slothy:writes=[ntt_x6_1568]
    add v<add_28>.4s, v<zip2_10>.4s, v<zip2_22>.4s
    str q<add_28>, [x6, #64] // @slothy:writes=[ntt_x6_64]
    sub v<sub_29>.4s, v<zip2_10>.4s, v<zip2_22>.4s
    str q<sub_29>, [x6, #576] // @slothy:writes=[ntt_x6_576]
    str q<zip2_10>, [x6, #1088] // @slothy:writes=[ntt_x6_1088]
    str q<zip2_10>, [x6, #1600] // @slothy:writes=[ntt_x6_1600]
    str q31, [x6, #96] // @slothy:writes=[ntt_x6_96]
    str q31, [x6, #608] // @slothy:writes=[ntt_x6_608]
    str q<zip2_22>, [x6, #1120] // @slothy:writes=[ntt_x6_1120]
    sub v<sub_30>.4s, v31.4s, v<zip2_22>.4s
    str q<sub_30>, [x6, #1632] // @slothy:writes=[ntt_x6_1632]
    add v<add_31>.4s, v<zip1_11>.4s, v<zip1_23>.4s
    str q<add_31>, [x6, #128] // @slothy:writes=[ntt_x6_128]
    sub v<sub_32>.4s, v<zip1_11>.4s, v<zip1_23>.4s
    str q<sub_32>, [x6, #640] // @slothy:writes=[ntt_x6_640]
    str q<zip1_11>, [x6, #1152] // @slothy:writes=[ntt_x6_1152]
    str q<zip1_11>, [x6, #1664] // @slothy:writes=[ntt_x6_1664]
    str q31, [x6, #160] // @slothy:writes=[ntt_x6_160]
    str q31, [x6, #672] // @slothy:writes=[ntt_x6_672]
    str q<zip1_23>, [x6, #1184] // @slothy:writes=[ntt_x6_1184]
    sub v<sub_33>.4s, v31.4s, v<zip1_23>.4s
    str q<sub_33>, [x6, #1696] // @slothy:writes=[ntt_x6_1696]
    add v<add_34>.4s, v<zip2_12>.4s, v<zip2_24>.4s
    str q<add_34>, [x6, #192] // @slothy:writes=[ntt_x6_192]
    sub v<sub_35>.4s, v<zip2_12>.4s, v<zip2_24>.4s
    str q<sub_35>, [x6, #704] // @slothy:writes=[ntt_x6_704]
    str q<zip2_12>, [x6, #1216] // @slothy:writes=[ntt_x6_1216]
    str q<zip2_12>, [x6, #1728] // @slothy:writes=[ntt_x6_1728]
    str q31, [x6, #224] // @slothy:writes=[ntt_x6_224]
    str q31, [x6, #736] // @slothy:writes=[ntt_x6_736]
    str q<zip2_24>, [x6, #1248] // @slothy:writes=[ntt_x6_1248]
    sub v<sub_36>.4s, v31.4s, v<zip2_24>.4s
    str q<sub_36>, [x6, #1760] // @slothy:writes=[ntt_x6_1760]
slothy_zone0_end:

    // Use the lower-half support to absorb the second forward layer.
slothy_zone1_begin:
    ldr q<input_1>, [x5, #256] // @slothy:reads=[ntt_x5_256]
    ldr q<input_2>, [x5, #320] // @slothy:reads=[ntt_x5_320]
    ldr q<input_3>, [x5, #384] // @slothy:reads=[ntt_x5_384]
    ldr q<input_4>, [x5, #448] // @slothy:reads=[ntt_x5_448]
    zip1 v<zip1_5>.4s, v<input_1>.4s, v<input_2>.4s
    zip2 v<zip2_6>.4s, v<input_1>.4s, v<input_2>.4s
    zip1 v<zip1_7>.4s, v<input_3>.4s, v<input_4>.4s
    zip2 v<zip2_8>.4s, v<input_3>.4s, v<input_4>.4s
    zip1 v<zip1_9>.2d, v<zip1_5>.2d, v<zip1_7>.2d
    zip2 v<zip2_10>.2d, v<zip1_5>.2d, v<zip1_7>.2d
    zip1 v<zip1_11>.2d, v<zip2_6>.2d, v<zip2_8>.2d
    zip2 v<zip2_12>.2d, v<zip2_6>.2d, v<zip2_8>.2d
    ldr q<input_13>, [x5, #288] // @slothy:reads=[ntt_x5_288]
    ldr q<input_14>, [x5, #352] // @slothy:reads=[ntt_x5_352]
    ldr q<input_15>, [x5, #416] // @slothy:reads=[ntt_x5_416]
    ldr q<input_16>, [x5, #480] // @slothy:reads=[ntt_x5_480]
    zip1 v<zip1_17>.4s, v<input_13>.4s, v<input_14>.4s
    zip2 v<zip2_18>.4s, v<input_13>.4s, v<input_14>.4s
    zip1 v<zip1_19>.4s, v<input_15>.4s, v<input_16>.4s
    zip2 v<zip2_20>.4s, v<input_15>.4s, v<input_16>.4s
    zip1 v<zip1_21>.2d, v<zip1_17>.2d, v<zip1_19>.2d
    zip2 v<zip2_22>.2d, v<zip1_17>.2d, v<zip1_19>.2d
    zip1 v<zip1_23>.2d, v<zip2_18>.2d, v<zip2_20>.2d
    zip2 v<zip2_24>.2d, v<zip2_18>.2d, v<zip2_20>.2d
    add v<add_25>.4s, v<zip1_9>.4s, v<zip1_21>.4s
    str q<add_25>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    sub v<sub_26>.4s, v<zip1_9>.4s, v<zip1_21>.4s
    str q<sub_26>, [x6, #528] // @slothy:writes=[ntt_x6_528]
    str q<zip1_9>, [x6, #1040] // @slothy:writes=[ntt_x6_1040]
    str q<zip1_9>, [x6, #1552] // @slothy:writes=[ntt_x6_1552]
    str q31, [x6, #48] // @slothy:writes=[ntt_x6_48]
    str q31, [x6, #560] // @slothy:writes=[ntt_x6_560]
    str q<zip1_21>, [x6, #1072] // @slothy:writes=[ntt_x6_1072]
    sub v<sub_27>.4s, v31.4s, v<zip1_21>.4s
    str q<sub_27>, [x6, #1584] // @slothy:writes=[ntt_x6_1584]
    add v<add_28>.4s, v<zip2_10>.4s, v<zip2_22>.4s
    str q<add_28>, [x6, #80] // @slothy:writes=[ntt_x6_80]
    sub v<sub_29>.4s, v<zip2_10>.4s, v<zip2_22>.4s
    str q<sub_29>, [x6, #592] // @slothy:writes=[ntt_x6_592]
    str q<zip2_10>, [x6, #1104] // @slothy:writes=[ntt_x6_1104]
    str q<zip2_10>, [x6, #1616] // @slothy:writes=[ntt_x6_1616]
    str q31, [x6, #112] // @slothy:writes=[ntt_x6_112]
    str q31, [x6, #624] // @slothy:writes=[ntt_x6_624]
    str q<zip2_22>, [x6, #1136] // @slothy:writes=[ntt_x6_1136]
    sub v<sub_30>.4s, v31.4s, v<zip2_22>.4s
    str q<sub_30>, [x6, #1648] // @slothy:writes=[ntt_x6_1648]
    add v<add_31>.4s, v<zip1_11>.4s, v<zip1_23>.4s
    str q<add_31>, [x6, #144] // @slothy:writes=[ntt_x6_144]
    sub v<sub_32>.4s, v<zip1_11>.4s, v<zip1_23>.4s
    str q<sub_32>, [x6, #656] // @slothy:writes=[ntt_x6_656]
    str q<zip1_11>, [x6, #1168] // @slothy:writes=[ntt_x6_1168]
    str q<zip1_11>, [x6, #1680] // @slothy:writes=[ntt_x6_1680]
    str q31, [x6, #176] // @slothy:writes=[ntt_x6_176]
    str q31, [x6, #688] // @slothy:writes=[ntt_x6_688]
    str q<zip1_23>, [x6, #1200] // @slothy:writes=[ntt_x6_1200]
    sub v<sub_33>.4s, v31.4s, v<zip1_23>.4s
    str q<sub_33>, [x6, #1712] // @slothy:writes=[ntt_x6_1712]
    add v<add_34>.4s, v<zip2_12>.4s, v<zip2_24>.4s
    str q<add_34>, [x6, #208] // @slothy:writes=[ntt_x6_208]
    sub v<sub_35>.4s, v<zip2_12>.4s, v<zip2_24>.4s
    str q<sub_35>, [x6, #720] // @slothy:writes=[ntt_x6_720]
    str q<zip2_12>, [x6, #1232] // @slothy:writes=[ntt_x6_1232]
    str q<zip2_12>, [x6, #1744] // @slothy:writes=[ntt_x6_1744]
    str q31, [x6, #240] // @slothy:writes=[ntt_x6_240]
    str q31, [x6, #752] // @slothy:writes=[ntt_x6_752]
    str q<zip2_24>, [x6, #1264] // @slothy:writes=[ntt_x6_1264]
    sub v<sub_36>.4s, v31.4s, v<zip2_24>.4s
    str q<sub_36>, [x6, #1776] // @slothy:writes=[ntt_x6_1776]
slothy_zone1_end:
    add x5, x5, #16
    add x6, x6, #256
    subs x9, x9, #1
    b.ne .Lwntt_ring_pack
    ret
.Lwntt_ring_forward:
    mov x17, x30
    add x5, x12, #0
    add x6, x12, #128
    add x7, x12, #256
    add x8, x12, #384
    mov x9, #2
    bl .Lwntt_ring_forward_four_0
    add x5, x12, #512
    add x6, x12, #640
    add x7, x12, #768
    add x8, x12, #896
    mov x9, #2
    bl .Lwntt_ring_forward_four_8
    add x5, x12, #1024
    add x6, x12, #1280
    mov x9, #4
    bl .Lwntt_ring_forward_4
    add x5, x12, #1024
    add x6, x12, #1152
    mov x9, #2
    bl .Lwntt_ring_forward_2
    add x5, x12, #1280
    add x6, x12, #1408
    mov x9, #2
    bl .Lwntt_ring_forward_10
    add x5, x12, #1536
    add x6, x12, #1792
    mov x9, #4
    bl .Lwntt_ring_forward_12
    add x5, x12, #1536
    add x6, x12, #1664
    mov x9, #2
    bl .Lwntt_ring_forward_6
    add x5, x12, #1792
    add x6, x12, #1920
    mov x9, #2
    bl .Lwntt_ring_forward_14
    ret x17
.Lwntt_ring_forward_2:

    // Combine two ring rows with a signed coefficient rotation.
slothy_zone2_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_3>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_4>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_5>, [x6, #48] // @slothy:reads=[ntt_x6_48]
    ldr q<input_6>, [x6] // @slothy:reads=[ntt_x6_0]
    sub v<sub_7>.4s, v31.4s, v<input_5>.4s
    ext v<rotated_8>.16b, v<sub_7>.16b, v<input_6>.16b, #8
    ldr q<rotated_input_9>, [x6, #8] // @slothy:reads=[ntt_x6_0,ntt_x6_16]
    ldr q<rotated_input_10>, [x6, #24] // @slothy:reads=[ntt_x6_16,ntt_x6_32]
    ldr q<rotated_input_11>, [x6, #40] // @slothy:reads=[ntt_x6_32,ntt_x6_48]
    add v<add_12>.4s, v<input_1>.4s, v<rotated_8>.4s
    sub v<sub_13>.4s, v<input_1>.4s, v<rotated_8>.4s
    add v<add_14>.4s, v<input_2>.4s, v<rotated_input_9>.4s
    sub v<sub_15>.4s, v<input_2>.4s, v<rotated_input_9>.4s
    add v<add_16>.4s, v<input_3>.4s, v<rotated_input_10>.4s
    sub v<sub_17>.4s, v<input_3>.4s, v<rotated_input_10>.4s
    add v<add_18>.4s, v<input_4>.4s, v<rotated_input_11>.4s
    sub v<sub_19>.4s, v<input_4>.4s, v<rotated_input_11>.4s
    str q<add_12>, [x5] // @slothy:writes=[ntt_x5_0]
    str q<sub_13>, [x6] // @slothy:writes=[ntt_x6_0]
    str q<add_14>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    str q<sub_15>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    str q<add_16>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    str q<sub_17>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    str q<add_18>, [x5, #48] // @slothy:writes=[ntt_x5_48]
    str q<sub_19>, [x6, #48] // @slothy:writes=[ntt_x6_48]
slothy_zone2_end:
    add x5, x5, #64
    add x6, x6, #64
    subs x9, x9, #1
    b.ne .Lwntt_ring_forward_2
    ret
.Lwntt_ring_forward_4:

    // Combine two ring rows with a signed coefficient rotation.
slothy_zone3_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_3>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_4>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_5>, [x6, #48] // @slothy:reads=[ntt_x6_48]
    ldr q<input_6>, [x6] // @slothy:reads=[ntt_x6_0]
    ldr q<input_7>, [x6, #16] // @slothy:reads=[ntt_x6_16]
    ldr q<input_8>, [x6, #32] // @slothy:reads=[ntt_x6_32]
    sub v<sub_9>.4s, v<input_1>.4s, v<input_5>.4s
    add v<add_10>.4s, v<input_1>.4s, v<input_5>.4s
    add v<add_11>.4s, v<input_2>.4s, v<input_6>.4s
    sub v<sub_12>.4s, v<input_2>.4s, v<input_6>.4s
    add v<add_13>.4s, v<input_3>.4s, v<input_7>.4s
    sub v<sub_14>.4s, v<input_3>.4s, v<input_7>.4s
    add v<add_15>.4s, v<input_4>.4s, v<input_8>.4s
    sub v<sub_16>.4s, v<input_4>.4s, v<input_8>.4s
    str q<sub_9>, [x5] // @slothy:writes=[ntt_x5_0]
    str q<add_10>, [x6] // @slothy:writes=[ntt_x6_0]
    str q<add_11>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    str q<sub_12>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    str q<add_13>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    str q<sub_14>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    str q<add_15>, [x5, #48] // @slothy:writes=[ntt_x5_48]
    str q<sub_16>, [x6, #48] // @slothy:writes=[ntt_x6_48]
slothy_zone3_end:
    add x5, x5, #64
    add x6, x6, #64
    subs x9, x9, #1
    b.ne .Lwntt_ring_forward_4
    ret
.Lwntt_ring_forward_6:

    // Combine two ring rows with a signed coefficient rotation.
slothy_zone4_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_3>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_4>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<rotated_input_5>, [x6, #40] // @slothy:reads=[ntt_x6_32,ntt_x6_48]
    ldr q<input_6>, [x6, #48] // @slothy:reads=[ntt_x6_48]
    ldr q<input_7>, [x6] // @slothy:reads=[ntt_x6_0]
    sub v<sub_8>.4s, v31.4s, v<input_6>.4s
    ext v<rotated_9>.16b, v<sub_8>.16b, v<input_7>.16b, #8
    ldr q<rotated_input_10>, [x6, #8] // @slothy:reads=[ntt_x6_0,ntt_x6_16]
    ldr q<rotated_input_11>, [x6, #24] // @slothy:reads=[ntt_x6_16,ntt_x6_32]
    sub v<sub_12>.4s, v<input_1>.4s, v<rotated_input_5>.4s
    add v<add_13>.4s, v<input_1>.4s, v<rotated_input_5>.4s
    add v<add_14>.4s, v<input_2>.4s, v<rotated_9>.4s
    sub v<sub_15>.4s, v<input_2>.4s, v<rotated_9>.4s
    add v<add_16>.4s, v<input_3>.4s, v<rotated_input_10>.4s
    sub v<sub_17>.4s, v<input_3>.4s, v<rotated_input_10>.4s
    add v<add_18>.4s, v<input_4>.4s, v<rotated_input_11>.4s
    sub v<sub_19>.4s, v<input_4>.4s, v<rotated_input_11>.4s
    str q<sub_12>, [x5] // @slothy:writes=[ntt_x5_0]
    str q<add_13>, [x6] // @slothy:writes=[ntt_x6_0]
    str q<add_14>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    str q<sub_15>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    str q<add_16>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    str q<sub_17>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    str q<add_18>, [x5, #48] // @slothy:writes=[ntt_x5_48]
    str q<sub_19>, [x6, #48] // @slothy:writes=[ntt_x6_48]
slothy_zone4_end:
    add x5, x5, #64
    add x6, x6, #64
    subs x9, x9, #1
    b.ne .Lwntt_ring_forward_6
    ret
.Lwntt_ring_forward_10:

    // Combine two ring rows with a signed coefficient rotation.
slothy_zone5_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_3>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_4>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<rotated_input_5>, [x6, #24] // @slothy:reads=[ntt_x6_16,ntt_x6_32]
    ldr q<rotated_input_6>, [x6, #40] // @slothy:reads=[ntt_x6_32,ntt_x6_48]
    ldr q<input_7>, [x6, #48] // @slothy:reads=[ntt_x6_48]
    ldr q<input_8>, [x6] // @slothy:reads=[ntt_x6_0]
    sub v<sub_9>.4s, v31.4s, v<input_7>.4s
    ext v<rotated_10>.16b, v<sub_9>.16b, v<input_8>.16b, #8
    ldr q<rotated_input_11>, [x6, #8] // @slothy:reads=[ntt_x6_0,ntt_x6_16]
    sub v<sub_12>.4s, v<input_1>.4s, v<rotated_input_5>.4s
    add v<add_13>.4s, v<input_1>.4s, v<rotated_input_5>.4s
    sub v<sub_14>.4s, v<input_2>.4s, v<rotated_input_6>.4s
    add v<add_15>.4s, v<input_2>.4s, v<rotated_input_6>.4s
    add v<add_16>.4s, v<input_3>.4s, v<rotated_10>.4s
    sub v<sub_17>.4s, v<input_3>.4s, v<rotated_10>.4s
    add v<add_18>.4s, v<input_4>.4s, v<rotated_input_11>.4s
    sub v<sub_19>.4s, v<input_4>.4s, v<rotated_input_11>.4s
    str q<sub_12>, [x5] // @slothy:writes=[ntt_x5_0]
    str q<add_13>, [x6] // @slothy:writes=[ntt_x6_0]
    str q<sub_14>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    str q<add_15>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    str q<add_16>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    str q<sub_17>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    str q<add_18>, [x5, #48] // @slothy:writes=[ntt_x5_48]
    str q<sub_19>, [x6, #48] // @slothy:writes=[ntt_x6_48]
slothy_zone5_end:
    add x5, x5, #64
    add x6, x6, #64
    subs x9, x9, #1
    b.ne .Lwntt_ring_forward_10
    ret
.Lwntt_ring_forward_12:

    // Combine two ring rows with a signed coefficient rotation.
slothy_zone6_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_3>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_4>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_5>, [x6, #16] // @slothy:reads=[ntt_x6_16]
    ldr q<input_6>, [x6, #32] // @slothy:reads=[ntt_x6_32]
    ldr q<input_7>, [x6, #48] // @slothy:reads=[ntt_x6_48]
    ldr q<input_8>, [x6] // @slothy:reads=[ntt_x6_0]
    sub v<sub_9>.4s, v<input_1>.4s, v<input_5>.4s
    add v<add_10>.4s, v<input_1>.4s, v<input_5>.4s
    sub v<sub_11>.4s, v<input_2>.4s, v<input_6>.4s
    add v<add_12>.4s, v<input_2>.4s, v<input_6>.4s
    sub v<sub_13>.4s, v<input_3>.4s, v<input_7>.4s
    add v<add_14>.4s, v<input_3>.4s, v<input_7>.4s
    add v<add_15>.4s, v<input_4>.4s, v<input_8>.4s
    sub v<sub_16>.4s, v<input_4>.4s, v<input_8>.4s
    str q<sub_9>, [x5] // @slothy:writes=[ntt_x5_0]
    str q<add_10>, [x6] // @slothy:writes=[ntt_x6_0]
    str q<sub_11>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    str q<add_12>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    str q<sub_13>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    str q<add_14>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    str q<add_15>, [x5, #48] // @slothy:writes=[ntt_x5_48]
    str q<sub_16>, [x6, #48] // @slothy:writes=[ntt_x6_48]
slothy_zone6_end:
    add x5, x5, #64
    add x6, x6, #64
    subs x9, x9, #1
    b.ne .Lwntt_ring_forward_12
    ret
.Lwntt_ring_forward_14:

    // Combine two ring rows with a signed coefficient rotation.
slothy_zone7_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_3>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_4>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<rotated_input_5>, [x6, #8] // @slothy:reads=[ntt_x6_0,ntt_x6_16]
    ldr q<rotated_input_6>, [x6, #24] // @slothy:reads=[ntt_x6_16,ntt_x6_32]
    ldr q<rotated_input_7>, [x6, #40] // @slothy:reads=[ntt_x6_32,ntt_x6_48]
    ldr q<input_8>, [x6, #48] // @slothy:reads=[ntt_x6_48]
    ldr q<input_9>, [x6] // @slothy:reads=[ntt_x6_0]
    sub v<sub_10>.4s, v31.4s, v<input_8>.4s
    ext v<rotated_11>.16b, v<sub_10>.16b, v<input_9>.16b, #8
    sub v<sub_12>.4s, v<input_1>.4s, v<rotated_input_5>.4s
    add v<add_13>.4s, v<input_1>.4s, v<rotated_input_5>.4s
    sub v<sub_14>.4s, v<input_2>.4s, v<rotated_input_6>.4s
    add v<add_15>.4s, v<input_2>.4s, v<rotated_input_6>.4s
    sub v<sub_16>.4s, v<input_3>.4s, v<rotated_input_7>.4s
    add v<add_17>.4s, v<input_3>.4s, v<rotated_input_7>.4s
    add v<add_18>.4s, v<input_4>.4s, v<rotated_11>.4s
    sub v<sub_19>.4s, v<input_4>.4s, v<rotated_11>.4s
    str q<sub_12>, [x5] // @slothy:writes=[ntt_x5_0]
    str q<add_13>, [x6] // @slothy:writes=[ntt_x6_0]
    str q<sub_14>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    str q<add_15>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    str q<sub_16>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    str q<add_17>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    str q<add_18>, [x5, #48] // @slothy:writes=[ntt_x5_48]
    str q<sub_19>, [x6, #48] // @slothy:writes=[ntt_x6_48]
slothy_zone7_end:
    add x5, x5, #64
    add x6, x6, #64
    subs x9, x9, #1
    b.ne .Lwntt_ring_forward_14
    ret
.Lwntt_ring_forward_four_0:

    // Keep two outer layers in registers over a closed orbit of ring coordinates.
slothy_zone8_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_3>, [x6] // @slothy:reads=[ntt_x6_0]
    ldr q<input_4>, [x6, #32] // @slothy:reads=[ntt_x6_32]
    ldr q<input_5>, [x7] // @slothy:reads=[ntt_x7_0]
    ldr q<input_6>, [x7, #32] // @slothy:reads=[ntt_x7_32]
    ldr q<input_7>, [x8] // @slothy:reads=[ntt_x8_0]
    ldr q<input_8>, [x8, #32] // @slothy:reads=[ntt_x8_32]
    add v<add_9>.4s, v<input_1>.4s, v<input_5>.4s
    sub v<sub_10>.4s, v<input_1>.4s, v<input_5>.4s
    add v<add_11>.4s, v<input_3>.4s, v<input_7>.4s
    sub v<sub_12>.4s, v<input_3>.4s, v<input_7>.4s
    add v<add_13>.4s, v<input_2>.4s, v<input_6>.4s
    sub v<sub_14>.4s, v<input_2>.4s, v<input_6>.4s
    add v<add_15>.4s, v<input_4>.4s, v<input_8>.4s
    sub v<sub_16>.4s, v<input_4>.4s, v<input_8>.4s
    add v<add_17>.4s, v<add_9>.4s, v<add_11>.4s
    sub v<sub_18>.4s, v<add_9>.4s, v<add_11>.4s
    sub v<sub_19>.4s, v31.4s, v<sub_16>.4s
    add v<add_20>.4s, v<sub_10>.4s, v<sub_19>.4s
    sub v<sub_21>.4s, v<sub_10>.4s, v<sub_19>.4s
    add v<add_22>.4s, v<add_13>.4s, v<add_15>.4s
    sub v<sub_23>.4s, v<add_13>.4s, v<add_15>.4s
    add v<add_24>.4s, v<sub_14>.4s, v<sub_12>.4s
    sub v<sub_25>.4s, v<sub_14>.4s, v<sub_12>.4s
    str q<add_17>, [x5] // @slothy:writes=[ntt_x5_0]
    str q<add_22>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    str q<sub_18>, [x6] // @slothy:writes=[ntt_x6_0]
    str q<sub_23>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    str q<add_20>, [x7] // @slothy:writes=[ntt_x7_0]
    str q<add_24>, [x7, #32] // @slothy:writes=[ntt_x7_32]
    str q<sub_21>, [x8] // @slothy:writes=[ntt_x8_0]
    str q<sub_25>, [x8, #32] // @slothy:writes=[ntt_x8_32]
slothy_zone8_end:

    // Keep two outer layers in registers over a closed orbit of ring coordinates.
slothy_zone9_begin:
    ldr q<input_1>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_2>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_3>, [x6, #16] // @slothy:reads=[ntt_x6_16]
    ldr q<input_4>, [x6, #48] // @slothy:reads=[ntt_x6_48]
    ldr q<input_5>, [x7, #16] // @slothy:reads=[ntt_x7_16]
    ldr q<input_6>, [x7, #48] // @slothy:reads=[ntt_x7_48]
    ldr q<input_7>, [x8, #16] // @slothy:reads=[ntt_x8_16]
    ldr q<input_8>, [x8, #48] // @slothy:reads=[ntt_x8_48]
    add v<add_9>.4s, v<input_1>.4s, v<input_5>.4s
    sub v<sub_10>.4s, v<input_1>.4s, v<input_5>.4s
    add v<add_11>.4s, v<input_3>.4s, v<input_7>.4s
    sub v<sub_12>.4s, v<input_3>.4s, v<input_7>.4s
    add v<add_13>.4s, v<input_2>.4s, v<input_6>.4s
    sub v<sub_14>.4s, v<input_2>.4s, v<input_6>.4s
    add v<add_15>.4s, v<input_4>.4s, v<input_8>.4s
    sub v<sub_16>.4s, v<input_4>.4s, v<input_8>.4s
    add v<add_17>.4s, v<add_9>.4s, v<add_11>.4s
    sub v<sub_18>.4s, v<add_9>.4s, v<add_11>.4s
    sub v<sub_19>.4s, v31.4s, v<sub_16>.4s
    add v<add_20>.4s, v<sub_10>.4s, v<sub_19>.4s
    sub v<sub_21>.4s, v<sub_10>.4s, v<sub_19>.4s
    add v<add_22>.4s, v<add_13>.4s, v<add_15>.4s
    sub v<sub_23>.4s, v<add_13>.4s, v<add_15>.4s
    add v<add_24>.4s, v<sub_14>.4s, v<sub_12>.4s
    sub v<sub_25>.4s, v<sub_14>.4s, v<sub_12>.4s
    str q<add_17>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    str q<add_22>, [x5, #48] // @slothy:writes=[ntt_x5_48]
    str q<sub_18>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    str q<sub_23>, [x6, #48] // @slothy:writes=[ntt_x6_48]
    str q<add_20>, [x7, #16] // @slothy:writes=[ntt_x7_16]
    str q<add_24>, [x7, #48] // @slothy:writes=[ntt_x7_48]
    str q<sub_21>, [x8, #16] // @slothy:writes=[ntt_x8_16]
    str q<sub_25>, [x8, #48] // @slothy:writes=[ntt_x8_48]
slothy_zone9_end:
    add x5, x5, #64
    add x6, x6, #64
    add x7, x7, #64
    add x8, x8, #64
    subs x9, x9, #1
    b.ne .Lwntt_ring_forward_four_0
    ret
.Lwntt_ring_forward_four_8:

    // Keep two outer layers in registers over a closed orbit of ring coordinates.
slothy_zone10_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_3>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_4>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_5>, [x6] // @slothy:reads=[ntt_x6_0]
    ldr q<input_6>, [x6, #16] // @slothy:reads=[ntt_x6_16]
    ldr q<input_7>, [x6, #32] // @slothy:reads=[ntt_x6_32]
    ldr q<input_8>, [x6, #48] // @slothy:reads=[ntt_x6_48]
    ldr q<input_9>, [x7] // @slothy:reads=[ntt_x7_0]
    ldr q<input_10>, [x7, #16] // @slothy:reads=[ntt_x7_16]
    ldr q<input_11>, [x7, #32] // @slothy:reads=[ntt_x7_32]
    ldr q<input_12>, [x7, #48] // @slothy:reads=[ntt_x7_48]
    ldr q<input_13>, [x8] // @slothy:reads=[ntt_x8_0]
    ldr q<input_14>, [x8, #16] // @slothy:reads=[ntt_x8_16]
    ldr q<input_15>, [x8, #32] // @slothy:reads=[ntt_x8_32]
    ldr q<input_16>, [x8, #48] // @slothy:reads=[ntt_x8_48]
    sub v<sub_17>.4s, v31.4s, v<input_11>.4s
    add v<add_18>.4s, v<input_1>.4s, v<sub_17>.4s
    sub v<sub_19>.4s, v<input_1>.4s, v<sub_17>.4s
    sub v<sub_20>.4s, v31.4s, v<input_8>.4s
    sub v<sub_21>.4s, v31.4s, v<input_14>.4s
    add v<add_22>.4s, v<sub_20>.4s, v<sub_21>.4s
    sub v<sub_23>.4s, v<sub_20>.4s, v<sub_21>.4s
    sub v<sub_24>.4s, v31.4s, v<input_12>.4s
    add v<add_25>.4s, v<input_2>.4s, v<sub_24>.4s
    sub v<sub_26>.4s, v<input_2>.4s, v<sub_24>.4s
    sub v<sub_27>.4s, v31.4s, v<input_15>.4s
    add v<add_28>.4s, v<input_5>.4s, v<sub_27>.4s
    sub v<sub_29>.4s, v<input_5>.4s, v<sub_27>.4s
    add v<add_30>.4s, v<input_3>.4s, v<input_9>.4s
    sub v<sub_31>.4s, v<input_3>.4s, v<input_9>.4s
    sub v<sub_32>.4s, v31.4s, v<input_16>.4s
    add v<add_33>.4s, v<input_6>.4s, v<sub_32>.4s
    sub v<sub_34>.4s, v<input_6>.4s, v<sub_32>.4s
    add v<add_35>.4s, v<input_4>.4s, v<input_10>.4s
    sub v<sub_36>.4s, v<input_4>.4s, v<input_10>.4s
    add v<add_37>.4s, v<input_7>.4s, v<input_13>.4s
    sub v<sub_38>.4s, v<input_7>.4s, v<input_13>.4s
    add v<add_39>.4s, v<add_18>.4s, v<add_22>.4s
    sub v<sub_40>.4s, v<add_18>.4s, v<add_22>.4s
    sub v<sub_41>.4s, v31.4s, v<sub_34>.4s
    add v<add_42>.4s, v<sub_19>.4s, v<sub_41>.4s
    sub v<sub_43>.4s, v<sub_19>.4s, v<sub_41>.4s
    add v<add_44>.4s, v<add_25>.4s, v<add_28>.4s
    sub v<sub_45>.4s, v<add_25>.4s, v<add_28>.4s
    sub v<sub_46>.4s, v31.4s, v<sub_38>.4s
    add v<add_47>.4s, v<sub_26>.4s, v<sub_46>.4s
    sub v<sub_48>.4s, v<sub_26>.4s, v<sub_46>.4s
    add v<add_49>.4s, v<add_30>.4s, v<add_33>.4s
    sub v<sub_50>.4s, v<add_30>.4s, v<add_33>.4s
    add v<add_51>.4s, v<sub_31>.4s, v<sub_23>.4s
    sub v<sub_52>.4s, v<sub_31>.4s, v<sub_23>.4s
    add v<add_53>.4s, v<add_35>.4s, v<add_37>.4s
    sub v<sub_54>.4s, v<add_35>.4s, v<add_37>.4s
    add v<add_55>.4s, v<sub_36>.4s, v<sub_29>.4s
    sub v<sub_56>.4s, v<sub_36>.4s, v<sub_29>.4s
    str q<add_39>, [x5] // @slothy:writes=[ntt_x5_0]
    str q<add_44>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    str q<add_49>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    str q<add_53>, [x5, #48] // @slothy:writes=[ntt_x5_48]
    str q<sub_40>, [x6] // @slothy:writes=[ntt_x6_0]
    str q<sub_45>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    str q<sub_50>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    str q<sub_54>, [x6, #48] // @slothy:writes=[ntt_x6_48]
    str q<add_42>, [x7] // @slothy:writes=[ntt_x7_0]
    str q<add_47>, [x7, #16] // @slothy:writes=[ntt_x7_16]
    str q<add_51>, [x7, #32] // @slothy:writes=[ntt_x7_32]
    str q<add_55>, [x7, #48] // @slothy:writes=[ntt_x7_48]
    str q<sub_43>, [x8] // @slothy:writes=[ntt_x8_0]
    str q<sub_48>, [x8, #16] // @slothy:writes=[ntt_x8_16]
    str q<sub_52>, [x8, #32] // @slothy:writes=[ntt_x8_32]
    str q<sub_56>, [x8, #48] // @slothy:writes=[ntt_x8_48]
slothy_zone10_end:
    add x5, x5, #64
    add x6, x6, #64
    add x7, x7, #64
    add x8, x8, #64
    subs x9, x9, #1
    b.ne .Lwntt_ring_forward_four_8
    ret
.Lwntt_ring_inverse:
    mov x17, x30
    add x5, x12, #0
    add x6, x12, #128
    mov x9, #2
    bl .Lwntt_ring_inverse_0
    add x5, x12, #256
    add x6, x12, #384
    mov x9, #2
    bl .Lwntt_ring_inverse_8
    add x5, x12, #512
    add x6, x12, #640
    mov x9, #2
    bl .Lwntt_ring_inverse_4
    add x5, x12, #768
    add x6, x12, #896
    mov x9, #2
    bl .Lwntt_ring_inverse_12
    add x5, x12, #1024
    add x6, x12, #1152
    mov x9, #2
    bl .Lwntt_ring_inverse_2
    add x5, x12, #1280
    add x6, x12, #1408
    mov x9, #2
    bl .Lwntt_ring_inverse_10
    add x5, x12, #1536
    add x6, x12, #1664
    mov x9, #2
    bl .Lwntt_ring_inverse_6
    add x5, x12, #1792
    add x6, x12, #1920
    mov x9, #2
    bl .Lwntt_ring_inverse_14
    add x5, x12, #0
    add x6, x12, #256
    add x7, x12, #512
    add x8, x12, #768
    mov x9, #4
    bl .Lwntt_ring_inverse_four_0
    add x5, x12, #1024
    add x6, x12, #1280
    add x7, x12, #1536
    add x8, x12, #1792
    mov x9, #4
    bl .Lwntt_ring_inverse_four_8
    ret x17
.Lwntt_ring_inverse_0:

    // Combine two ring rows with a signed coefficient rotation.
slothy_zone11_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_3>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_4>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_5>, [x6] // @slothy:reads=[ntt_x6_0]
    ldr q<input_6>, [x6, #16] // @slothy:reads=[ntt_x6_16]
    ldr q<input_7>, [x6, #32] // @slothy:reads=[ntt_x6_32]
    ldr q<input_8>, [x6, #48] // @slothy:reads=[ntt_x6_48]
    add v<add_9>.4s, v<input_1>.4s, v<input_5>.4s
    add v<add_10>.4s, v<input_2>.4s, v<input_6>.4s
    add v<add_11>.4s, v<input_3>.4s, v<input_7>.4s
    add v<add_12>.4s, v<input_4>.4s, v<input_8>.4s
    sub v<sub_13>.4s, v<input_1>.4s, v<input_5>.4s
    sub v<sub_14>.4s, v<input_2>.4s, v<input_6>.4s
    sub v<sub_15>.4s, v<input_3>.4s, v<input_7>.4s
    sub v<sub_16>.4s, v<input_4>.4s, v<input_8>.4s
    str q<add_9>, [x5] // @slothy:writes=[ntt_x5_0]
    str q<sub_13>, [x6] // @slothy:writes=[ntt_x6_0]
    str q<add_10>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    str q<sub_14>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    str q<add_11>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    str q<sub_15>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    str q<add_12>, [x5, #48] // @slothy:writes=[ntt_x5_48]
    str q<sub_16>, [x6, #48] // @slothy:writes=[ntt_x6_48]
slothy_zone11_end:
    add x5, x5, #64
    add x6, x6, #64
    subs x9, x9, #1
    b.ne .Lwntt_ring_inverse_0
    ret
.Lwntt_ring_inverse_2:

    // Combine two ring rows with a signed coefficient rotation.
slothy_zone12_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_3>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_4>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_5>, [x6] // @slothy:reads=[ntt_x6_0]
    ldr q<input_6>, [x6, #16] // @slothy:reads=[ntt_x6_16]
    ldr q<input_7>, [x6, #32] // @slothy:reads=[ntt_x6_32]
    ldr q<input_8>, [x6, #48] // @slothy:reads=[ntt_x6_48]
    add v<add_9>.4s, v<input_1>.4s, v<input_5>.4s
    add v<add_10>.4s, v<input_2>.4s, v<input_6>.4s
    add v<add_11>.4s, v<input_3>.4s, v<input_7>.4s
    add v<add_12>.4s, v<input_4>.4s, v<input_8>.4s
    sub v<sub_13>.4s, v<input_1>.4s, v<input_5>.4s
    sub v<sub_14>.4s, v<input_2>.4s, v<input_6>.4s
    sub v<sub_15>.4s, v<input_3>.4s, v<input_7>.4s
    sub v<sub_16>.4s, v<input_4>.4s, v<input_8>.4s
    ext v<rotated_17>.16b, v<sub_13>.16b, v<sub_14>.16b, #8
    ext v<rotated_18>.16b, v<sub_14>.16b, v<sub_15>.16b, #8
    ext v<rotated_19>.16b, v<sub_15>.16b, v<sub_16>.16b, #8
    sub v<sub_20>.4s, v31.4s, v<sub_13>.4s
    ext v<rotated_21>.16b, v<sub_16>.16b, v<sub_20>.16b, #8
    str q<add_9>, [x5] // @slothy:writes=[ntt_x5_0]
    str q<rotated_17>, [x6] // @slothy:writes=[ntt_x6_0]
    str q<add_10>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    str q<rotated_18>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    str q<add_11>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    str q<rotated_19>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    str q<add_12>, [x5, #48] // @slothy:writes=[ntt_x5_48]
    str q<rotated_21>, [x6, #48] // @slothy:writes=[ntt_x6_48]
slothy_zone12_end:
    add x5, x5, #64
    add x6, x6, #64
    subs x9, x9, #1
    b.ne .Lwntt_ring_inverse_2
    ret
.Lwntt_ring_inverse_4:

    // Combine two ring rows with a signed coefficient rotation.
slothy_zone13_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_3>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_4>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_5>, [x6] // @slothy:reads=[ntt_x6_0]
    ldr q<input_6>, [x6, #16] // @slothy:reads=[ntt_x6_16]
    ldr q<input_7>, [x6, #32] // @slothy:reads=[ntt_x6_32]
    ldr q<input_8>, [x6, #48] // @slothy:reads=[ntt_x6_48]
    add v<add_9>.4s, v<input_1>.4s, v<input_5>.4s
    add v<add_10>.4s, v<input_2>.4s, v<input_6>.4s
    add v<add_11>.4s, v<input_3>.4s, v<input_7>.4s
    add v<add_12>.4s, v<input_4>.4s, v<input_8>.4s
    sub v<sub_13>.4s, v<input_1>.4s, v<input_5>.4s
    sub v<sub_14>.4s, v<input_2>.4s, v<input_6>.4s
    sub v<sub_15>.4s, v<input_3>.4s, v<input_7>.4s
    sub v<sub_16>.4s, v<input_4>.4s, v<input_8>.4s
    sub v<sub_17>.4s, v31.4s, v<sub_13>.4s
    str q<add_9>, [x5] // @slothy:writes=[ntt_x5_0]
    str q<sub_14>, [x6] // @slothy:writes=[ntt_x6_0]
    str q<add_10>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    str q<sub_15>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    str q<add_11>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    str q<sub_16>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    str q<add_12>, [x5, #48] // @slothy:writes=[ntt_x5_48]
    str q<sub_17>, [x6, #48] // @slothy:writes=[ntt_x6_48]
slothy_zone13_end:
    add x5, x5, #64
    add x6, x6, #64
    subs x9, x9, #1
    b.ne .Lwntt_ring_inverse_4
    ret
.Lwntt_ring_inverse_6:

    // Combine two ring rows with a signed coefficient rotation.
slothy_zone14_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_3>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_4>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_5>, [x6] // @slothy:reads=[ntt_x6_0]
    ldr q<input_6>, [x6, #16] // @slothy:reads=[ntt_x6_16]
    ldr q<input_7>, [x6, #32] // @slothy:reads=[ntt_x6_32]
    ldr q<input_8>, [x6, #48] // @slothy:reads=[ntt_x6_48]
    add v<add_9>.4s, v<input_1>.4s, v<input_5>.4s
    add v<add_10>.4s, v<input_2>.4s, v<input_6>.4s
    add v<add_11>.4s, v<input_3>.4s, v<input_7>.4s
    add v<add_12>.4s, v<input_4>.4s, v<input_8>.4s
    sub v<sub_13>.4s, v<input_1>.4s, v<input_5>.4s
    sub v<sub_14>.4s, v<input_2>.4s, v<input_6>.4s
    sub v<sub_15>.4s, v<input_3>.4s, v<input_7>.4s
    sub v<sub_16>.4s, v<input_4>.4s, v<input_8>.4s
    ext v<rotated_17>.16b, v<sub_14>.16b, v<sub_15>.16b, #8
    ext v<rotated_18>.16b, v<sub_15>.16b, v<sub_16>.16b, #8
    sub v<sub_19>.4s, v31.4s, v<sub_13>.4s
    ext v<rotated_20>.16b, v<sub_16>.16b, v<sub_19>.16b, #8
    ext v<rotated_21>.16b, v<sub_13>.16b, v<sub_14>.16b, #8
    sub v<sub_22>.4s, v31.4s, v<rotated_21>.4s
    str q<add_9>, [x5] // @slothy:writes=[ntt_x5_0]
    str q<rotated_17>, [x6] // @slothy:writes=[ntt_x6_0]
    str q<add_10>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    str q<rotated_18>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    str q<add_11>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    str q<rotated_20>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    str q<add_12>, [x5, #48] // @slothy:writes=[ntt_x5_48]
    str q<sub_22>, [x6, #48] // @slothy:writes=[ntt_x6_48]
slothy_zone14_end:
    add x5, x5, #64
    add x6, x6, #64
    subs x9, x9, #1
    b.ne .Lwntt_ring_inverse_6
    ret
.Lwntt_ring_inverse_8:

    // Combine two ring rows with a signed coefficient rotation.
slothy_zone15_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_3>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_4>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_5>, [x6] // @slothy:reads=[ntt_x6_0]
    ldr q<input_6>, [x6, #16] // @slothy:reads=[ntt_x6_16]
    ldr q<input_7>, [x6, #32] // @slothy:reads=[ntt_x6_32]
    ldr q<input_8>, [x6, #48] // @slothy:reads=[ntt_x6_48]
    add v<add_9>.4s, v<input_1>.4s, v<input_5>.4s
    add v<add_10>.4s, v<input_2>.4s, v<input_6>.4s
    add v<add_11>.4s, v<input_3>.4s, v<input_7>.4s
    add v<add_12>.4s, v<input_4>.4s, v<input_8>.4s
    sub v<sub_13>.4s, v<input_1>.4s, v<input_5>.4s
    sub v<sub_14>.4s, v<input_2>.4s, v<input_6>.4s
    sub v<sub_15>.4s, v<input_3>.4s, v<input_7>.4s
    sub v<sub_16>.4s, v<input_4>.4s, v<input_8>.4s
    sub v<sub_17>.4s, v31.4s, v<sub_13>.4s
    sub v<sub_18>.4s, v31.4s, v<sub_14>.4s
    str q<add_9>, [x5] // @slothy:writes=[ntt_x5_0]
    str q<sub_15>, [x6] // @slothy:writes=[ntt_x6_0]
    str q<add_10>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    str q<sub_16>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    str q<add_11>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    str q<sub_17>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    str q<add_12>, [x5, #48] // @slothy:writes=[ntt_x5_48]
    str q<sub_18>, [x6, #48] // @slothy:writes=[ntt_x6_48]
slothy_zone15_end:
    add x5, x5, #64
    add x6, x6, #64
    subs x9, x9, #1
    b.ne .Lwntt_ring_inverse_8
    ret
.Lwntt_ring_inverse_10:

    // Combine two ring rows with a signed coefficient rotation.
slothy_zone16_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_3>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_4>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_5>, [x6] // @slothy:reads=[ntt_x6_0]
    ldr q<input_6>, [x6, #16] // @slothy:reads=[ntt_x6_16]
    ldr q<input_7>, [x6, #32] // @slothy:reads=[ntt_x6_32]
    ldr q<input_8>, [x6, #48] // @slothy:reads=[ntt_x6_48]
    add v<add_9>.4s, v<input_1>.4s, v<input_5>.4s
    add v<add_10>.4s, v<input_2>.4s, v<input_6>.4s
    add v<add_11>.4s, v<input_3>.4s, v<input_7>.4s
    add v<add_12>.4s, v<input_4>.4s, v<input_8>.4s
    sub v<sub_13>.4s, v<input_1>.4s, v<input_5>.4s
    sub v<sub_14>.4s, v<input_2>.4s, v<input_6>.4s
    sub v<sub_15>.4s, v<input_3>.4s, v<input_7>.4s
    sub v<sub_16>.4s, v<input_4>.4s, v<input_8>.4s
    ext v<rotated_17>.16b, v<sub_15>.16b, v<sub_16>.16b, #8
    sub v<sub_18>.4s, v31.4s, v<sub_13>.4s
    ext v<rotated_19>.16b, v<sub_16>.16b, v<sub_18>.16b, #8
    ext v<rotated_20>.16b, v<sub_13>.16b, v<sub_14>.16b, #8
    ext v<rotated_21>.16b, v<sub_14>.16b, v<sub_15>.16b, #8
    sub v<sub_22>.4s, v31.4s, v<rotated_20>.4s
    sub v<sub_23>.4s, v31.4s, v<rotated_21>.4s
    str q<add_9>, [x5] // @slothy:writes=[ntt_x5_0]
    str q<rotated_17>, [x6] // @slothy:writes=[ntt_x6_0]
    str q<add_10>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    str q<rotated_19>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    str q<add_11>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    str q<sub_22>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    str q<add_12>, [x5, #48] // @slothy:writes=[ntt_x5_48]
    str q<sub_23>, [x6, #48] // @slothy:writes=[ntt_x6_48]
slothy_zone16_end:
    add x5, x5, #64
    add x6, x6, #64
    subs x9, x9, #1
    b.ne .Lwntt_ring_inverse_10
    ret
.Lwntt_ring_inverse_12:

    // Combine two ring rows with a signed coefficient rotation.
slothy_zone17_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_3>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_4>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_5>, [x6] // @slothy:reads=[ntt_x6_0]
    ldr q<input_6>, [x6, #16] // @slothy:reads=[ntt_x6_16]
    ldr q<input_7>, [x6, #32] // @slothy:reads=[ntt_x6_32]
    ldr q<input_8>, [x6, #48] // @slothy:reads=[ntt_x6_48]
    add v<add_9>.4s, v<input_1>.4s, v<input_5>.4s
    add v<add_10>.4s, v<input_2>.4s, v<input_6>.4s
    add v<add_11>.4s, v<input_3>.4s, v<input_7>.4s
    add v<add_12>.4s, v<input_4>.4s, v<input_8>.4s
    sub v<sub_13>.4s, v<input_1>.4s, v<input_5>.4s
    sub v<sub_14>.4s, v<input_2>.4s, v<input_6>.4s
    sub v<sub_15>.4s, v<input_3>.4s, v<input_7>.4s
    sub v<sub_16>.4s, v<input_4>.4s, v<input_8>.4s
    sub v<sub_17>.4s, v31.4s, v<sub_13>.4s
    sub v<sub_18>.4s, v31.4s, v<sub_14>.4s
    sub v<sub_19>.4s, v31.4s, v<sub_15>.4s
    str q<add_9>, [x5] // @slothy:writes=[ntt_x5_0]
    str q<sub_16>, [x6] // @slothy:writes=[ntt_x6_0]
    str q<add_10>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    str q<sub_17>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    str q<add_11>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    str q<sub_18>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    str q<add_12>, [x5, #48] // @slothy:writes=[ntt_x5_48]
    str q<sub_19>, [x6, #48] // @slothy:writes=[ntt_x6_48]
slothy_zone17_end:
    add x5, x5, #64
    add x6, x6, #64
    subs x9, x9, #1
    b.ne .Lwntt_ring_inverse_12
    ret
.Lwntt_ring_inverse_14:

    // Combine two ring rows with a signed coefficient rotation.
slothy_zone18_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_3>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_4>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_5>, [x6] // @slothy:reads=[ntt_x6_0]
    ldr q<input_6>, [x6, #16] // @slothy:reads=[ntt_x6_16]
    ldr q<input_7>, [x6, #32] // @slothy:reads=[ntt_x6_32]
    ldr q<input_8>, [x6, #48] // @slothy:reads=[ntt_x6_48]
    add v<add_9>.4s, v<input_1>.4s, v<input_5>.4s
    add v<add_10>.4s, v<input_2>.4s, v<input_6>.4s
    add v<add_11>.4s, v<input_3>.4s, v<input_7>.4s
    add v<add_12>.4s, v<input_4>.4s, v<input_8>.4s
    sub v<sub_13>.4s, v<input_1>.4s, v<input_5>.4s
    sub v<sub_14>.4s, v<input_2>.4s, v<input_6>.4s
    sub v<sub_15>.4s, v<input_3>.4s, v<input_7>.4s
    sub v<sub_16>.4s, v<input_4>.4s, v<input_8>.4s
    sub v<sub_17>.4s, v31.4s, v<sub_13>.4s
    ext v<rotated_18>.16b, v<sub_16>.16b, v<sub_17>.16b, #8
    ext v<rotated_19>.16b, v<sub_13>.16b, v<sub_14>.16b, #8
    ext v<rotated_20>.16b, v<sub_14>.16b, v<sub_15>.16b, #8
    ext v<rotated_21>.16b, v<sub_15>.16b, v<sub_16>.16b, #8
    sub v<sub_22>.4s, v31.4s, v<rotated_19>.4s
    sub v<sub_23>.4s, v31.4s, v<rotated_20>.4s
    sub v<sub_24>.4s, v31.4s, v<rotated_21>.4s
    str q<add_9>, [x5] // @slothy:writes=[ntt_x5_0]
    str q<rotated_18>, [x6] // @slothy:writes=[ntt_x6_0]
    str q<add_10>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    str q<sub_22>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    str q<add_11>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    str q<sub_23>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    str q<add_12>, [x5, #48] // @slothy:writes=[ntt_x5_48]
    str q<sub_24>, [x6, #48] // @slothy:writes=[ntt_x6_48]
slothy_zone18_end:
    add x5, x5, #64
    add x6, x6, #64
    subs x9, x9, #1
    b.ne .Lwntt_ring_inverse_14
    ret
.Lwntt_ring_inverse_four_0:

    // Keep two outer layers in registers over a closed orbit of ring coordinates.
slothy_zone19_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_3>, [x6] // @slothy:reads=[ntt_x6_0]
    ldr q<input_4>, [x6, #32] // @slothy:reads=[ntt_x6_32]
    ldr q<input_5>, [x7] // @slothy:reads=[ntt_x7_0]
    ldr q<input_6>, [x7, #32] // @slothy:reads=[ntt_x7_32]
    ldr q<input_7>, [x8] // @slothy:reads=[ntt_x8_0]
    ldr q<input_8>, [x8, #32] // @slothy:reads=[ntt_x8_32]
    add v<add_9>.4s, v<input_1>.4s, v<input_3>.4s
    sub v<sub_10>.4s, v<input_1>.4s, v<input_3>.4s
    add v<add_11>.4s, v<input_5>.4s, v<input_7>.4s
    sub v<sub_12>.4s, v<input_5>.4s, v<input_7>.4s
    add v<add_13>.4s, v<input_2>.4s, v<input_4>.4s
    sub v<sub_14>.4s, v<input_2>.4s, v<input_4>.4s
    add v<add_15>.4s, v<input_6>.4s, v<input_8>.4s
    sub v<sub_16>.4s, v<input_6>.4s, v<input_8>.4s
    add v<add_17>.4s, v<add_9>.4s, v<add_11>.4s
    sub v<sub_18>.4s, v<add_9>.4s, v<add_11>.4s
    add v<add_19>.4s, v<sub_10>.4s, v<sub_16>.4s
    sub v<sub_20>.4s, v<sub_10>.4s, v<sub_16>.4s
    add v<add_21>.4s, v<add_13>.4s, v<add_15>.4s
    sub v<sub_22>.4s, v<add_13>.4s, v<add_15>.4s
    sub v<sub_23>.4s, v31.4s, v<sub_12>.4s
    add v<add_24>.4s, v<sub_14>.4s, v<sub_23>.4s
    sub v<sub_25>.4s, v<sub_14>.4s, v<sub_23>.4s
    str q<add_17>, [x5] // @slothy:writes=[ntt_x5_0]
    str q<add_21>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    str q<add_19>, [x6] // @slothy:writes=[ntt_x6_0]
    str q<add_24>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    str q<sub_18>, [x7] // @slothy:writes=[ntt_x7_0]
    str q<sub_22>, [x7, #32] // @slothy:writes=[ntt_x7_32]
    str q<sub_20>, [x8] // @slothy:writes=[ntt_x8_0]
    str q<sub_25>, [x8, #32] // @slothy:writes=[ntt_x8_32]
slothy_zone19_end:

    // Keep two outer layers in registers over a closed orbit of ring coordinates.
slothy_zone20_begin:
    ldr q<input_1>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_2>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_3>, [x6, #16] // @slothy:reads=[ntt_x6_16]
    ldr q<input_4>, [x6, #48] // @slothy:reads=[ntt_x6_48]
    ldr q<input_5>, [x7, #16] // @slothy:reads=[ntt_x7_16]
    ldr q<input_6>, [x7, #48] // @slothy:reads=[ntt_x7_48]
    ldr q<input_7>, [x8, #16] // @slothy:reads=[ntt_x8_16]
    ldr q<input_8>, [x8, #48] // @slothy:reads=[ntt_x8_48]
    add v<add_9>.4s, v<input_1>.4s, v<input_3>.4s
    sub v<sub_10>.4s, v<input_1>.4s, v<input_3>.4s
    add v<add_11>.4s, v<input_5>.4s, v<input_7>.4s
    sub v<sub_12>.4s, v<input_5>.4s, v<input_7>.4s
    add v<add_13>.4s, v<input_2>.4s, v<input_4>.4s
    sub v<sub_14>.4s, v<input_2>.4s, v<input_4>.4s
    add v<add_15>.4s, v<input_6>.4s, v<input_8>.4s
    sub v<sub_16>.4s, v<input_6>.4s, v<input_8>.4s
    add v<add_17>.4s, v<add_9>.4s, v<add_11>.4s
    sub v<sub_18>.4s, v<add_9>.4s, v<add_11>.4s
    add v<add_19>.4s, v<sub_10>.4s, v<sub_16>.4s
    sub v<sub_20>.4s, v<sub_10>.4s, v<sub_16>.4s
    add v<add_21>.4s, v<add_13>.4s, v<add_15>.4s
    sub v<sub_22>.4s, v<add_13>.4s, v<add_15>.4s
    sub v<sub_23>.4s, v31.4s, v<sub_12>.4s
    add v<add_24>.4s, v<sub_14>.4s, v<sub_23>.4s
    sub v<sub_25>.4s, v<sub_14>.4s, v<sub_23>.4s
    str q<add_17>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    str q<add_21>, [x5, #48] // @slothy:writes=[ntt_x5_48]
    str q<add_19>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    str q<add_24>, [x6, #48] // @slothy:writes=[ntt_x6_48]
    str q<sub_18>, [x7, #16] // @slothy:writes=[ntt_x7_16]
    str q<sub_22>, [x7, #48] // @slothy:writes=[ntt_x7_48]
    str q<sub_20>, [x8, #16] // @slothy:writes=[ntt_x8_16]
    str q<sub_25>, [x8, #48] // @slothy:writes=[ntt_x8_48]
slothy_zone20_end:
    add x5, x5, #64
    add x6, x6, #64
    add x7, x7, #64
    add x8, x8, #64
    subs x9, x9, #1
    b.ne .Lwntt_ring_inverse_four_0
    ret
.Lwntt_ring_inverse_four_8:

    // Keep two outer layers in registers over a closed orbit of ring coordinates.
slothy_zone21_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_3>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_4>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_5>, [x6] // @slothy:reads=[ntt_x6_0]
    ldr q<input_6>, [x6, #16] // @slothy:reads=[ntt_x6_16]
    ldr q<input_7>, [x6, #32] // @slothy:reads=[ntt_x6_32]
    ldr q<input_8>, [x6, #48] // @slothy:reads=[ntt_x6_48]
    ldr q<input_9>, [x7] // @slothy:reads=[ntt_x7_0]
    ldr q<input_10>, [x7, #16] // @slothy:reads=[ntt_x7_16]
    ldr q<input_11>, [x7, #32] // @slothy:reads=[ntt_x7_32]
    ldr q<input_12>, [x7, #48] // @slothy:reads=[ntt_x7_48]
    ldr q<input_13>, [x8] // @slothy:reads=[ntt_x8_0]
    ldr q<input_14>, [x8, #16] // @slothy:reads=[ntt_x8_16]
    ldr q<input_15>, [x8, #32] // @slothy:reads=[ntt_x8_32]
    ldr q<input_16>, [x8, #48] // @slothy:reads=[ntt_x8_48]
    add v<add_17>.4s, v<input_1>.4s, v<input_5>.4s
    sub v<sub_18>.4s, v<input_1>.4s, v<input_5>.4s
    add v<add_19>.4s, v<input_9>.4s, v<input_13>.4s
    sub v<sub_20>.4s, v<input_9>.4s, v<input_13>.4s
    add v<add_21>.4s, v<input_2>.4s, v<input_6>.4s
    sub v<sub_22>.4s, v<input_2>.4s, v<input_6>.4s
    add v<add_23>.4s, v<input_10>.4s, v<input_14>.4s
    sub v<sub_24>.4s, v<input_10>.4s, v<input_14>.4s
    add v<add_25>.4s, v<input_3>.4s, v<input_7>.4s
    sub v<sub_26>.4s, v<input_3>.4s, v<input_7>.4s
    add v<add_27>.4s, v<input_11>.4s, v<input_15>.4s
    sub v<sub_28>.4s, v<input_11>.4s, v<input_15>.4s
    add v<add_29>.4s, v<input_4>.4s, v<input_8>.4s
    sub v<sub_30>.4s, v<input_4>.4s, v<input_8>.4s
    add v<add_31>.4s, v<input_12>.4s, v<input_16>.4s
    sub v<sub_32>.4s, v<input_12>.4s, v<input_16>.4s
    add v<add_33>.4s, v<add_17>.4s, v<add_19>.4s
    sub v<sub_34>.4s, v<add_17>.4s, v<add_19>.4s
    add v<add_35>.4s, v<sub_18>.4s, v<sub_28>.4s
    sub v<sub_36>.4s, v<sub_18>.4s, v<sub_28>.4s
    add v<add_37>.4s, v<add_21>.4s, v<add_23>.4s
    sub v<sub_38>.4s, v<add_21>.4s, v<add_23>.4s
    add v<add_39>.4s, v<sub_22>.4s, v<sub_32>.4s
    sub v<sub_40>.4s, v<sub_22>.4s, v<sub_32>.4s
    add v<add_41>.4s, v<add_25>.4s, v<add_27>.4s
    sub v<sub_42>.4s, v<add_25>.4s, v<add_27>.4s
    sub v<sub_43>.4s, v31.4s, v<sub_20>.4s
    add v<add_44>.4s, v<sub_26>.4s, v<sub_43>.4s
    sub v<sub_45>.4s, v<sub_26>.4s, v<sub_43>.4s
    add v<add_46>.4s, v<add_29>.4s, v<add_31>.4s
    sub v<sub_47>.4s, v<add_29>.4s, v<add_31>.4s
    sub v<sub_48>.4s, v31.4s, v<sub_24>.4s
    add v<add_49>.4s, v<sub_30>.4s, v<sub_48>.4s
    sub v<sub_50>.4s, v<sub_30>.4s, v<sub_48>.4s
    sub v<sub_51>.4s, v31.4s, v<add_35>.4s
    sub v<sub_52>.4s, v31.4s, v<sub_34>.4s
    sub v<sub_53>.4s, v31.4s, v<sub_38>.4s
    sub v<sub_54>.4s, v31.4s, v<sub_36>.4s
    sub v<sub_55>.4s, v31.4s, v<sub_40>.4s
    sub v<sub_56>.4s, v31.4s, v<sub_45>.4s
    str q<add_33>, [x5] // @slothy:writes=[ntt_x5_0]
    str q<add_37>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    str q<add_41>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    str q<add_46>, [x5, #48] // @slothy:writes=[ntt_x5_48]
    str q<add_39>, [x6] // @slothy:writes=[ntt_x6_0]
    str q<add_44>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    str q<add_49>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    str q<sub_51>, [x6, #48] // @slothy:writes=[ntt_x6_48]
    str q<sub_42>, [x7] // @slothy:writes=[ntt_x7_0]
    str q<sub_47>, [x7, #16] // @slothy:writes=[ntt_x7_16]
    str q<sub_52>, [x7, #32] // @slothy:writes=[ntt_x7_32]
    str q<sub_53>, [x7, #48] // @slothy:writes=[ntt_x7_48]
    str q<sub_50>, [x8] // @slothy:writes=[ntt_x8_0]
    str q<sub_54>, [x8, #16] // @slothy:writes=[ntt_x8_16]
    str q<sub_55>, [x8, #32] // @slothy:writes=[ntt_x8_32]
    str q<sub_56>, [x8, #48] // @slothy:writes=[ntt_x8_48]
slothy_zone21_end:
    add x5, x5, #64
    add x6, x6, #64
    add x7, x7, #64
    add x8, x8, #64
    subs x9, x9, #1
    b.ne .Lwntt_ring_inverse_four_8
    ret
.Lwntt_ring_products:
    mov x17, x30
    mov x12, x3
    mov x11, x4
    mov x5, x12
    mov x6, x10
    bl .Lwntt_ring_gather_0
    mov x5, x11
    add x6, x10, #256
    bl .Lwntt_ring_gather_0
    bl .Lwntt_ring_point_block
    add x5, x10, #512
    mov x6, x12
    bl .Lwntt_ring_scatter_0
    add x12, x12, #256
    add x11, x11, #256
    mov x5, x12
    mov x6, x10
    bl .Lwntt_ring_gather_4
    mov x5, x11
    add x6, x10, #256
    bl .Lwntt_ring_gather_4
    bl .Lwntt_ring_point_block
    add x5, x10, #512
    mov x6, x12
    bl .Lwntt_ring_scatter_4
    add x12, x12, #256
    add x11, x11, #256
    mov x5, x12
    mov x6, x10
    bl .Lwntt_ring_gather_2
    mov x5, x11
    add x6, x10, #256
    bl .Lwntt_ring_gather_2
    bl .Lwntt_ring_point_block
    add x5, x10, #512
    mov x6, x12
    bl .Lwntt_ring_scatter_2
    add x12, x12, #256
    add x11, x11, #256
    mov x5, x12
    mov x6, x10
    bl .Lwntt_ring_gather_6
    mov x5, x11
    add x6, x10, #256
    bl .Lwntt_ring_gather_6
    bl .Lwntt_ring_point_block
    add x5, x10, #512
    mov x6, x12
    bl .Lwntt_ring_scatter_6
    add x12, x12, #256
    add x11, x11, #256
    mov x5, x12
    mov x6, x10
    bl .Lwntt_ring_gather_1
    mov x5, x11
    add x6, x10, #256
    bl .Lwntt_ring_gather_1
    bl .Lwntt_ring_point_block
    add x5, x10, #512
    mov x6, x12
    bl .Lwntt_ring_scatter_1
    add x12, x12, #256
    add x11, x11, #256
    mov x5, x12
    mov x6, x10
    bl .Lwntt_ring_gather_5
    mov x5, x11
    add x6, x10, #256
    bl .Lwntt_ring_gather_5
    bl .Lwntt_ring_point_block
    add x5, x10, #512
    mov x6, x12
    bl .Lwntt_ring_scatter_5
    add x12, x12, #256
    add x11, x11, #256
    mov x5, x12
    mov x6, x10
    bl .Lwntt_ring_gather_3
    mov x5, x11
    add x6, x10, #256
    bl .Lwntt_ring_gather_3
    bl .Lwntt_ring_point_block
    add x5, x10, #512
    mov x6, x12
    bl .Lwntt_ring_scatter_3
    add x12, x12, #256
    add x11, x11, #256
    mov x5, x12
    mov x6, x10
    bl .Lwntt_ring_gather_7
    mov x5, x11
    add x6, x10, #256
    bl .Lwntt_ring_gather_7
    bl .Lwntt_ring_point_block
    add x5, x10, #512
    mov x6, x12
    bl .Lwntt_ring_scatter_7
    add x12, x12, #256
    add x11, x11, #256
    ret x17
.Lwntt_ring_point_block:
    mov x9, x30
    add x5, x10, #0
    add x6, x10, #256
    add x7, x10, #512
    bl .Lwntt_ring_leaf
    ret x9
.Lwntt_ring_gather_0:
    add x7, x5, #64
    add x8, x5, #192

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone22_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x7] // @slothy:reads=[ntt_x7_0]
    add v<add_3>.4s, v<input_1>.4s, v<input_2>.4s
    sub v<sub_4>.4s, v<input_1>.4s, v<input_2>.4s
    ldr q<input_5>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    ldr q<input_6>, [x8, #32] // @slothy:reads=[ntt_x8_32]
    sub v<sub_7>.4s, v<input_5>.4s, v<input_6>.4s
    add v<add_8>.4s, v<input_5>.4s, v<input_6>.4s
    zip1 v<zip1_9>.4s, v<add_3>.4s, v<sub_4>.4s
    zip2 v<zip2_10>.4s, v<add_3>.4s, v<sub_4>.4s
    zip1 v<zip1_11>.4s, v<sub_7>.4s, v<add_8>.4s
    zip2 v<zip2_12>.4s, v<sub_7>.4s, v<add_8>.4s
    zip1 v<zip1_13>.2d, v<zip1_9>.2d, v<zip1_11>.2d
    zip2 v<zip2_14>.2d, v<zip1_9>.2d, v<zip1_11>.2d
    zip1 v<zip1_15>.2d, v<zip2_10>.2d, v<zip2_12>.2d
    zip2 v<zip2_16>.2d, v<zip2_10>.2d, v<zip2_12>.2d
    str q<zip1_13>, [x6] // @slothy:writes=[ntt_x6_0]
    str q<zip2_14>, [x6, #128] // @slothy:writes=[ntt_x6_128]
    str q<zip1_15>, [x6, #64] // @slothy:writes=[ntt_x6_64]
    str q<zip2_16>, [x6, #192] // @slothy:writes=[ntt_x6_192]
slothy_zone22_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone23_begin:
    ldr q<input_1>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_2>, [x7, #16] // @slothy:reads=[ntt_x7_16]
    add v<add_3>.4s, v<input_1>.4s, v<input_2>.4s
    sub v<sub_4>.4s, v<input_1>.4s, v<input_2>.4s
    ldr q<input_5>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    ldr q<input_6>, [x8, #48] // @slothy:reads=[ntt_x8_48]
    sub v<sub_7>.4s, v<input_5>.4s, v<input_6>.4s
    add v<add_8>.4s, v<input_5>.4s, v<input_6>.4s
    zip1 v<zip1_9>.4s, v<add_3>.4s, v<sub_4>.4s
    zip2 v<zip2_10>.4s, v<add_3>.4s, v<sub_4>.4s
    zip1 v<zip1_11>.4s, v<sub_7>.4s, v<add_8>.4s
    zip2 v<zip2_12>.4s, v<sub_7>.4s, v<add_8>.4s
    zip1 v<zip1_13>.2d, v<zip1_9>.2d, v<zip1_11>.2d
    zip2 v<zip2_14>.2d, v<zip1_9>.2d, v<zip1_11>.2d
    zip1 v<zip1_15>.2d, v<zip2_10>.2d, v<zip2_12>.2d
    zip2 v<zip2_16>.2d, v<zip2_10>.2d, v<zip2_12>.2d
    str q<zip1_13>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    str q<zip2_14>, [x6, #160] // @slothy:writes=[ntt_x6_160]
    str q<zip1_15>, [x6, #96] // @slothy:writes=[ntt_x6_96]
    str q<zip2_16>, [x6, #224] // @slothy:writes=[ntt_x6_224]
slothy_zone23_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone24_begin:
    ldr q<input_1>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_2>, [x7, #32] // @slothy:reads=[ntt_x7_32]
    add v<add_3>.4s, v<input_1>.4s, v<input_2>.4s
    sub v<sub_4>.4s, v<input_1>.4s, v<input_2>.4s
    ldr q<input_5>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    ldr q<input_6>, [x8] // @slothy:reads=[ntt_x8_0]
    add v<add_7>.4s, v<input_5>.4s, v<input_6>.4s
    sub v<sub_8>.4s, v<input_5>.4s, v<input_6>.4s
    zip1 v<zip1_9>.4s, v<add_3>.4s, v<sub_4>.4s
    zip2 v<zip2_10>.4s, v<add_3>.4s, v<sub_4>.4s
    zip1 v<zip1_11>.4s, v<add_7>.4s, v<sub_8>.4s
    zip2 v<zip2_12>.4s, v<add_7>.4s, v<sub_8>.4s
    zip1 v<zip1_13>.2d, v<zip1_9>.2d, v<zip1_11>.2d
    zip2 v<zip2_14>.2d, v<zip1_9>.2d, v<zip1_11>.2d
    zip1 v<zip1_15>.2d, v<zip2_10>.2d, v<zip2_12>.2d
    zip2 v<zip2_16>.2d, v<zip2_10>.2d, v<zip2_12>.2d
    str q<zip1_13>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    str q<zip2_14>, [x6, #144] // @slothy:writes=[ntt_x6_144]
    str q<zip1_15>, [x6, #80] // @slothy:writes=[ntt_x6_80]
    str q<zip2_16>, [x6, #208] // @slothy:writes=[ntt_x6_208]
slothy_zone24_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone25_begin:
    ldr q<input_1>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_2>, [x7, #48] // @slothy:reads=[ntt_x7_48]
    add v<add_3>.4s, v<input_1>.4s, v<input_2>.4s
    sub v<sub_4>.4s, v<input_1>.4s, v<input_2>.4s
    ldr q<input_5>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<input_6>, [x8, #16] // @slothy:reads=[ntt_x8_16]
    add v<add_7>.4s, v<input_5>.4s, v<input_6>.4s
    sub v<sub_8>.4s, v<input_5>.4s, v<input_6>.4s
    zip1 v<zip1_9>.4s, v<add_3>.4s, v<sub_4>.4s
    zip2 v<zip2_10>.4s, v<add_3>.4s, v<sub_4>.4s
    zip1 v<zip1_11>.4s, v<add_7>.4s, v<sub_8>.4s
    zip2 v<zip2_12>.4s, v<add_7>.4s, v<sub_8>.4s
    zip1 v<zip1_13>.2d, v<zip1_9>.2d, v<zip1_11>.2d
    zip2 v<zip2_14>.2d, v<zip1_9>.2d, v<zip1_11>.2d
    zip1 v<zip1_15>.2d, v<zip2_10>.2d, v<zip2_12>.2d
    zip2 v<zip2_16>.2d, v<zip2_10>.2d, v<zip2_12>.2d
    str q<zip1_13>, [x6, #48] // @slothy:writes=[ntt_x6_48]
    str q<zip2_14>, [x6, #176] // @slothy:writes=[ntt_x6_176]
    str q<zip1_15>, [x6, #112] // @slothy:writes=[ntt_x6_112]
    str q<zip2_16>, [x6, #240] // @slothy:writes=[ntt_x6_240]
slothy_zone25_end:
    ret
.Lwntt_ring_scatter_0:

    // Start the inverse transform directly from the transposed point products.
slothy_zone26_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    ldr q<input_3>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_4>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6] // @slothy:writes=[ntt_x6_0]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #128] // @slothy:writes=[ntt_x6_128]
    zip1 v<zip1_9>.4s, v<input_1>.4s, v<input_2>.4s
    zip1 v<zip1_10>.4s, v<input_3>.4s, v<input_4>.4s
    zip1 v<zip1_11>.2d, v<zip1_9>.2d, v<zip1_10>.2d
    zip2 v<zip2_12>.2d, v<zip1_9>.2d, v<zip1_10>.2d
    sub v<sub_13>.4s, v<zip1_11>.4s, v<zip2_12>.4s
    str q<sub_13>, [x6, #64] // @slothy:writes=[ntt_x6_64]
    ldr q<input_14>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_15>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    ldr q<input_16>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_17>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    zip2 v<zip2_18>.4s, v<input_14>.4s, v<input_15>.4s
    zip2 v<zip2_19>.4s, v<input_16>.4s, v<input_17>.4s
    zip1 v<zip1_20>.2d, v<zip2_18>.2d, v<zip2_19>.2d
    zip2 v<zip2_21>.2d, v<zip2_18>.2d, v<zip2_19>.2d
    sub v<sub_22>.4s, v<zip1_20>.4s, v<zip2_21>.4s
    str q<sub_22>, [x6, #192] // @slothy:writes=[ntt_x6_192]
slothy_zone26_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone27_begin:
    ldr q<input_1>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_2>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    ldr q<input_3>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_4>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #144] // @slothy:writes=[ntt_x6_144]
    zip1 v<zip1_9>.4s, v<input_1>.4s, v<input_2>.4s
    zip1 v<zip1_10>.4s, v<input_3>.4s, v<input_4>.4s
    zip1 v<zip1_11>.2d, v<zip1_9>.2d, v<zip1_10>.2d
    zip2 v<zip2_12>.2d, v<zip1_9>.2d, v<zip1_10>.2d
    sub v<sub_13>.4s, v<zip1_11>.4s, v<zip2_12>.4s
    str q<sub_13>, [x6, #80] // @slothy:writes=[ntt_x6_80]
    ldr q<input_14>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_15>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<input_16>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_17>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    zip2 v<zip2_18>.4s, v<input_14>.4s, v<input_15>.4s
    zip2 v<zip2_19>.4s, v<input_16>.4s, v<input_17>.4s
    zip1 v<zip1_20>.2d, v<zip2_18>.2d, v<zip2_19>.2d
    zip2 v<zip2_21>.2d, v<zip2_18>.2d, v<zip2_19>.2d
    sub v<sub_22>.4s, v<zip1_20>.4s, v<zip2_21>.4s
    str q<sub_22>, [x6, #208] // @slothy:writes=[ntt_x6_208]
slothy_zone27_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone28_begin:
    ldr q<input_1>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_2>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    ldr q<input_3>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_4>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #160] // @slothy:writes=[ntt_x6_160]
    zip1 v<zip1_9>.4s, v<input_1>.4s, v<input_2>.4s
    zip1 v<zip1_10>.4s, v<input_3>.4s, v<input_4>.4s
    zip1 v<zip1_11>.2d, v<zip1_9>.2d, v<zip1_10>.2d
    zip2 v<zip2_12>.2d, v<zip1_9>.2d, v<zip1_10>.2d
    sub v<sub_13>.4s, v<zip1_11>.4s, v<zip2_12>.4s
    str q<sub_13>, [x6, #96] // @slothy:writes=[ntt_x6_96]
    ldr q<input_14>, [x5] // @slothy:reads=[ntt_x5_0]
    sub v<sub_15>.4s, v31.4s, v<input_14>.4s
    ldr q<input_16>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    sub v<sub_17>.4s, v31.4s, v<input_16>.4s
    ldr q<input_18>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    sub v<sub_19>.4s, v31.4s, v<input_18>.4s
    ldr q<input_20>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    sub v<sub_21>.4s, v31.4s, v<input_20>.4s
    zip2 v<zip2_22>.4s, v<sub_15>.4s, v<sub_17>.4s
    zip2 v<zip2_23>.4s, v<sub_19>.4s, v<sub_21>.4s
    zip1 v<zip1_24>.2d, v<zip2_22>.2d, v<zip2_23>.2d
    zip2 v<zip2_25>.2d, v<zip2_22>.2d, v<zip2_23>.2d
    sub v<sub_26>.4s, v<zip1_24>.4s, v<zip2_25>.4s
    str q<sub_26>, [x6, #224] // @slothy:writes=[ntt_x6_224]
slothy_zone28_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone29_begin:
    ldr q<input_1>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_2>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<input_3>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_4>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #48] // @slothy:writes=[ntt_x6_48]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #176] // @slothy:writes=[ntt_x6_176]
    zip1 v<zip1_9>.4s, v<input_1>.4s, v<input_2>.4s
    zip1 v<zip1_10>.4s, v<input_3>.4s, v<input_4>.4s
    zip1 v<zip1_11>.2d, v<zip1_9>.2d, v<zip1_10>.2d
    zip2 v<zip2_12>.2d, v<zip1_9>.2d, v<zip1_10>.2d
    sub v<sub_13>.4s, v<zip1_11>.4s, v<zip2_12>.4s
    str q<sub_13>, [x6, #112] // @slothy:writes=[ntt_x6_112]
    ldr q<input_14>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    sub v<sub_15>.4s, v31.4s, v<input_14>.4s
    ldr q<input_16>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    sub v<sub_17>.4s, v31.4s, v<input_16>.4s
    ldr q<input_18>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    sub v<sub_19>.4s, v31.4s, v<input_18>.4s
    ldr q<input_20>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    sub v<sub_21>.4s, v31.4s, v<input_20>.4s
    zip2 v<zip2_22>.4s, v<sub_15>.4s, v<sub_17>.4s
    zip2 v<zip2_23>.4s, v<sub_19>.4s, v<sub_21>.4s
    zip1 v<zip1_24>.2d, v<zip2_22>.2d, v<zip2_23>.2d
    zip2 v<zip2_25>.2d, v<zip2_22>.2d, v<zip2_23>.2d
    sub v<sub_26>.4s, v<zip1_24>.4s, v<zip2_25>.4s
    str q<sub_26>, [x6, #240] // @slothy:writes=[ntt_x6_240]
slothy_zone29_end:
    ret
.Lwntt_ring_gather_1:
    add x7, x5, #64
    add x8, x5, #192

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone30_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x7, #48] // @slothy:reads=[ntt_x7_48]
    ldr q<input_3>, [x7] // @slothy:reads=[ntt_x7_0]
    sub v<sub_4>.4s, v31.4s, v<input_2>.4s
    ext v<rotated_5>.16b, v<sub_4>.16b, v<input_3>.16b, #12
    add v<add_6>.4s, v<input_1>.4s, v<rotated_5>.4s
    sub v<sub_7>.4s, v<input_1>.4s, v<rotated_5>.4s
    ldr q<input_8>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    ldr q<rotated_input_9>, [x8, #28] // @slothy:reads=[ntt_x8_16,ntt_x8_32]
    sub v<sub_10>.4s, v<input_8>.4s, v<rotated_input_9>.4s
    add v<add_11>.4s, v<input_8>.4s, v<rotated_input_9>.4s
    zip1 v<zip1_12>.4s, v<add_6>.4s, v<sub_7>.4s
    zip2 v<zip2_13>.4s, v<add_6>.4s, v<sub_7>.4s
    zip1 v<zip1_14>.4s, v<sub_10>.4s, v<add_11>.4s
    zip2 v<zip2_15>.4s, v<sub_10>.4s, v<add_11>.4s
    zip1 v<zip1_16>.2d, v<zip1_12>.2d, v<zip1_14>.2d
    zip2 v<zip2_17>.2d, v<zip1_12>.2d, v<zip1_14>.2d
    zip1 v<zip1_18>.2d, v<zip2_13>.2d, v<zip2_15>.2d
    zip2 v<zip2_19>.2d, v<zip2_13>.2d, v<zip2_15>.2d
    str q<zip1_16>, [x6] // @slothy:writes=[ntt_x6_0]
    str q<zip2_17>, [x6, #128] // @slothy:writes=[ntt_x6_128]
    str q<zip1_18>, [x6, #64] // @slothy:writes=[ntt_x6_64]
    str q<zip2_19>, [x6, #192] // @slothy:writes=[ntt_x6_192]
slothy_zone30_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone31_begin:
    ldr q<input_1>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<rotated_input_2>, [x7, #12] // @slothy:reads=[ntt_x7_0,ntt_x7_16]
    add v<add_3>.4s, v<input_1>.4s, v<rotated_input_2>.4s
    sub v<sub_4>.4s, v<input_1>.4s, v<rotated_input_2>.4s
    ldr q<input_5>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    ldr q<rotated_input_6>, [x8, #44] // @slothy:reads=[ntt_x8_32,ntt_x8_48]
    sub v<sub_7>.4s, v<input_5>.4s, v<rotated_input_6>.4s
    add v<add_8>.4s, v<input_5>.4s, v<rotated_input_6>.4s
    zip1 v<zip1_9>.4s, v<add_3>.4s, v<sub_4>.4s
    zip2 v<zip2_10>.4s, v<add_3>.4s, v<sub_4>.4s
    zip1 v<zip1_11>.4s, v<sub_7>.4s, v<add_8>.4s
    zip2 v<zip2_12>.4s, v<sub_7>.4s, v<add_8>.4s
    zip1 v<zip1_13>.2d, v<zip1_9>.2d, v<zip1_11>.2d
    zip2 v<zip2_14>.2d, v<zip1_9>.2d, v<zip1_11>.2d
    zip1 v<zip1_15>.2d, v<zip2_10>.2d, v<zip2_12>.2d
    zip2 v<zip2_16>.2d, v<zip2_10>.2d, v<zip2_12>.2d
    str q<zip1_13>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    str q<zip2_14>, [x6, #160] // @slothy:writes=[ntt_x6_160]
    str q<zip1_15>, [x6, #96] // @slothy:writes=[ntt_x6_96]
    str q<zip2_16>, [x6, #224] // @slothy:writes=[ntt_x6_224]
slothy_zone31_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone32_begin:
    ldr q<input_1>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<rotated_input_2>, [x7, #28] // @slothy:reads=[ntt_x7_16,ntt_x7_32]
    add v<add_3>.4s, v<input_1>.4s, v<rotated_input_2>.4s
    sub v<sub_4>.4s, v<input_1>.4s, v<rotated_input_2>.4s
    ldr q<input_5>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    ldr q<input_6>, [x8, #48] // @slothy:reads=[ntt_x8_48]
    ldr q<input_7>, [x8] // @slothy:reads=[ntt_x8_0]
    sub v<sub_8>.4s, v31.4s, v<input_6>.4s
    ext v<rotated_9>.16b, v<sub_8>.16b, v<input_7>.16b, #12
    add v<add_10>.4s, v<input_5>.4s, v<rotated_9>.4s
    sub v<sub_11>.4s, v<input_5>.4s, v<rotated_9>.4s
    zip1 v<zip1_12>.4s, v<add_3>.4s, v<sub_4>.4s
    zip2 v<zip2_13>.4s, v<add_3>.4s, v<sub_4>.4s
    zip1 v<zip1_14>.4s, v<add_10>.4s, v<sub_11>.4s
    zip2 v<zip2_15>.4s, v<add_10>.4s, v<sub_11>.4s
    zip1 v<zip1_16>.2d, v<zip1_12>.2d, v<zip1_14>.2d
    zip2 v<zip2_17>.2d, v<zip1_12>.2d, v<zip1_14>.2d
    zip1 v<zip1_18>.2d, v<zip2_13>.2d, v<zip2_15>.2d
    zip2 v<zip2_19>.2d, v<zip2_13>.2d, v<zip2_15>.2d
    str q<zip1_16>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    str q<zip2_17>, [x6, #144] // @slothy:writes=[ntt_x6_144]
    str q<zip1_18>, [x6, #80] // @slothy:writes=[ntt_x6_80]
    str q<zip2_19>, [x6, #208] // @slothy:writes=[ntt_x6_208]
slothy_zone32_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone33_begin:
    ldr q<input_1>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<rotated_input_2>, [x7, #44] // @slothy:reads=[ntt_x7_32,ntt_x7_48]
    add v<add_3>.4s, v<input_1>.4s, v<rotated_input_2>.4s
    sub v<sub_4>.4s, v<input_1>.4s, v<rotated_input_2>.4s
    ldr q<input_5>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<rotated_input_6>, [x8, #12] // @slothy:reads=[ntt_x8_0,ntt_x8_16]
    add v<add_7>.4s, v<input_5>.4s, v<rotated_input_6>.4s
    sub v<sub_8>.4s, v<input_5>.4s, v<rotated_input_6>.4s
    zip1 v<zip1_9>.4s, v<add_3>.4s, v<sub_4>.4s
    zip2 v<zip2_10>.4s, v<add_3>.4s, v<sub_4>.4s
    zip1 v<zip1_11>.4s, v<add_7>.4s, v<sub_8>.4s
    zip2 v<zip2_12>.4s, v<add_7>.4s, v<sub_8>.4s
    zip1 v<zip1_13>.2d, v<zip1_9>.2d, v<zip1_11>.2d
    zip2 v<zip2_14>.2d, v<zip1_9>.2d, v<zip1_11>.2d
    zip1 v<zip1_15>.2d, v<zip2_10>.2d, v<zip2_12>.2d
    zip2 v<zip2_16>.2d, v<zip2_10>.2d, v<zip2_12>.2d
    str q<zip1_13>, [x6, #48] // @slothy:writes=[ntt_x6_48]
    str q<zip2_14>, [x6, #176] // @slothy:writes=[ntt_x6_176]
    str q<zip1_15>, [x6, #112] // @slothy:writes=[ntt_x6_112]
    str q<zip2_16>, [x6, #240] // @slothy:writes=[ntt_x6_240]
slothy_zone33_end:
    ret
.Lwntt_ring_scatter_1:

    // Start the inverse transform directly from the transposed point products.
slothy_zone34_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    ldr q<input_3>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_4>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6] // @slothy:writes=[ntt_x6_0]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #128] // @slothy:writes=[ntt_x6_128]
    ldr q<input_9>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    zip1 v<zip1_10>.4s, v<input_2>.4s, v<input_3>.4s
    zip1 v<zip1_11>.4s, v<input_4>.4s, v<input_9>.4s
    zip1 v<zip1_12>.2d, v<zip1_10>.2d, v<zip1_11>.2d
    zip2 v<zip2_13>.2d, v<zip1_10>.2d, v<zip1_11>.2d
    sub v<sub_14>.4s, v<zip1_12>.4s, v<zip2_13>.4s
    str q<sub_14>, [x6, #64] // @slothy:writes=[ntt_x6_64]
    ldr q<input_15>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    ldr q<input_16>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_17>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    ldr q<input_18>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    zip2 v<zip2_19>.4s, v<input_15>.4s, v<input_16>.4s
    zip2 v<zip2_20>.4s, v<input_17>.4s, v<input_18>.4s
    zip1 v<zip1_21>.2d, v<zip2_19>.2d, v<zip2_20>.2d
    zip2 v<zip2_22>.2d, v<zip2_19>.2d, v<zip2_20>.2d
    sub v<sub_23>.4s, v<zip1_21>.4s, v<zip2_22>.4s
    str q<sub_23>, [x6, #192] // @slothy:writes=[ntt_x6_192]
slothy_zone34_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone35_begin:
    ldr q<input_1>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_2>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    ldr q<input_3>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_4>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #144] // @slothy:writes=[ntt_x6_144]
    ldr q<input_9>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    zip1 v<zip1_10>.4s, v<input_2>.4s, v<input_3>.4s
    zip1 v<zip1_11>.4s, v<input_4>.4s, v<input_9>.4s
    zip1 v<zip1_12>.2d, v<zip1_10>.2d, v<zip1_11>.2d
    zip2 v<zip2_13>.2d, v<zip1_10>.2d, v<zip1_11>.2d
    sub v<sub_14>.4s, v<zip1_12>.4s, v<zip2_13>.4s
    str q<sub_14>, [x6, #80] // @slothy:writes=[ntt_x6_80]
    ldr q<input_15>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<input_16>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_17>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    ldr q<input_18>, [x5] // @slothy:reads=[ntt_x5_0]
    sub v<sub_19>.4s, v31.4s, v<input_18>.4s
    zip2 v<zip2_20>.4s, v<input_15>.4s, v<input_16>.4s
    zip2 v<zip2_21>.4s, v<input_17>.4s, v<sub_19>.4s
    zip1 v<zip1_22>.2d, v<zip2_20>.2d, v<zip2_21>.2d
    zip2 v<zip2_23>.2d, v<zip2_20>.2d, v<zip2_21>.2d
    sub v<sub_24>.4s, v<zip1_22>.4s, v<zip2_23>.4s
    str q<sub_24>, [x6, #208] // @slothy:writes=[ntt_x6_208]
slothy_zone35_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone36_begin:
    ldr q<input_1>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_2>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    ldr q<input_3>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_4>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #160] // @slothy:writes=[ntt_x6_160]
    ldr q<input_9>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    zip1 v<zip1_10>.4s, v<input_2>.4s, v<input_3>.4s
    zip1 v<zip1_11>.4s, v<input_4>.4s, v<input_9>.4s
    zip1 v<zip1_12>.2d, v<zip1_10>.2d, v<zip1_11>.2d
    zip2 v<zip2_13>.2d, v<zip1_10>.2d, v<zip1_11>.2d
    sub v<sub_14>.4s, v<zip1_12>.4s, v<zip2_13>.4s
    str q<sub_14>, [x6, #96] // @slothy:writes=[ntt_x6_96]
    ldr q<input_15>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    sub v<sub_16>.4s, v31.4s, v<input_15>.4s
    ldr q<input_17>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    sub v<sub_18>.4s, v31.4s, v<input_17>.4s
    ldr q<input_19>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    sub v<sub_20>.4s, v31.4s, v<input_19>.4s
    ldr q<input_21>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    sub v<sub_22>.4s, v31.4s, v<input_21>.4s
    zip2 v<zip2_23>.4s, v<sub_16>.4s, v<sub_18>.4s
    zip2 v<zip2_24>.4s, v<sub_20>.4s, v<sub_22>.4s
    zip1 v<zip1_25>.2d, v<zip2_23>.2d, v<zip2_24>.2d
    zip2 v<zip2_26>.2d, v<zip2_23>.2d, v<zip2_24>.2d
    sub v<sub_27>.4s, v<zip1_25>.4s, v<zip2_26>.4s
    str q<sub_27>, [x6, #224] // @slothy:writes=[ntt_x6_224]
slothy_zone36_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone37_begin:
    ldr q<input_1>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_2>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<input_3>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_4>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #48] // @slothy:writes=[ntt_x6_48]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #176] // @slothy:writes=[ntt_x6_176]
    ldr q<input_9>, [x5] // @slothy:reads=[ntt_x5_0]
    sub v<sub_10>.4s, v31.4s, v<input_9>.4s
    zip1 v<zip1_11>.4s, v<input_2>.4s, v<input_3>.4s
    zip1 v<zip1_12>.4s, v<input_4>.4s, v<sub_10>.4s
    zip1 v<zip1_13>.2d, v<zip1_11>.2d, v<zip1_12>.2d
    zip2 v<zip2_14>.2d, v<zip1_11>.2d, v<zip1_12>.2d
    sub v<sub_15>.4s, v<zip1_13>.4s, v<zip2_14>.4s
    str q<sub_15>, [x6, #112] // @slothy:writes=[ntt_x6_112]
    ldr q<input_16>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    sub v<sub_17>.4s, v31.4s, v<input_16>.4s
    ldr q<input_18>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    sub v<sub_19>.4s, v31.4s, v<input_18>.4s
    ldr q<input_20>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    sub v<sub_21>.4s, v31.4s, v<input_20>.4s
    ldr q<input_22>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    sub v<sub_23>.4s, v31.4s, v<input_22>.4s
    zip2 v<zip2_24>.4s, v<sub_17>.4s, v<sub_19>.4s
    zip2 v<zip2_25>.4s, v<sub_21>.4s, v<sub_23>.4s
    zip1 v<zip1_26>.2d, v<zip2_24>.2d, v<zip2_25>.2d
    zip2 v<zip2_27>.2d, v<zip2_24>.2d, v<zip2_25>.2d
    sub v<sub_28>.4s, v<zip1_26>.4s, v<zip2_27>.4s
    str q<sub_28>, [x6, #240] // @slothy:writes=[ntt_x6_240]
slothy_zone37_end:
    ret
.Lwntt_ring_gather_2:
    add x7, x5, #64
    add x8, x5, #192

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone38_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x7, #48] // @slothy:reads=[ntt_x7_48]
    ldr q<input_3>, [x7] // @slothy:reads=[ntt_x7_0]
    sub v<sub_4>.4s, v31.4s, v<input_2>.4s
    ext v<rotated_5>.16b, v<sub_4>.16b, v<input_3>.16b, #8
    add v<add_6>.4s, v<input_1>.4s, v<rotated_5>.4s
    sub v<sub_7>.4s, v<input_1>.4s, v<rotated_5>.4s
    ldr q<input_8>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    ldr q<rotated_input_9>, [x8, #24] // @slothy:reads=[ntt_x8_16,ntt_x8_32]
    sub v<sub_10>.4s, v<input_8>.4s, v<rotated_input_9>.4s
    add v<add_11>.4s, v<input_8>.4s, v<rotated_input_9>.4s
    zip1 v<zip1_12>.4s, v<add_6>.4s, v<sub_7>.4s
    zip2 v<zip2_13>.4s, v<add_6>.4s, v<sub_7>.4s
    zip1 v<zip1_14>.4s, v<sub_10>.4s, v<add_11>.4s
    zip2 v<zip2_15>.4s, v<sub_10>.4s, v<add_11>.4s
    zip1 v<zip1_16>.2d, v<zip1_12>.2d, v<zip1_14>.2d
    zip2 v<zip2_17>.2d, v<zip1_12>.2d, v<zip1_14>.2d
    zip1 v<zip1_18>.2d, v<zip2_13>.2d, v<zip2_15>.2d
    zip2 v<zip2_19>.2d, v<zip2_13>.2d, v<zip2_15>.2d
    str q<zip1_16>, [x6] // @slothy:writes=[ntt_x6_0]
    str q<zip2_17>, [x6, #128] // @slothy:writes=[ntt_x6_128]
    str q<zip1_18>, [x6, #64] // @slothy:writes=[ntt_x6_64]
    str q<zip2_19>, [x6, #192] // @slothy:writes=[ntt_x6_192]
slothy_zone38_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone39_begin:
    ldr q<input_1>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<rotated_input_2>, [x7, #8] // @slothy:reads=[ntt_x7_0,ntt_x7_16]
    add v<add_3>.4s, v<input_1>.4s, v<rotated_input_2>.4s
    sub v<sub_4>.4s, v<input_1>.4s, v<rotated_input_2>.4s
    ldr q<input_5>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    ldr q<rotated_input_6>, [x8, #40] // @slothy:reads=[ntt_x8_32,ntt_x8_48]
    sub v<sub_7>.4s, v<input_5>.4s, v<rotated_input_6>.4s
    add v<add_8>.4s, v<input_5>.4s, v<rotated_input_6>.4s
    zip1 v<zip1_9>.4s, v<add_3>.4s, v<sub_4>.4s
    zip2 v<zip2_10>.4s, v<add_3>.4s, v<sub_4>.4s
    zip1 v<zip1_11>.4s, v<sub_7>.4s, v<add_8>.4s
    zip2 v<zip2_12>.4s, v<sub_7>.4s, v<add_8>.4s
    zip1 v<zip1_13>.2d, v<zip1_9>.2d, v<zip1_11>.2d
    zip2 v<zip2_14>.2d, v<zip1_9>.2d, v<zip1_11>.2d
    zip1 v<zip1_15>.2d, v<zip2_10>.2d, v<zip2_12>.2d
    zip2 v<zip2_16>.2d, v<zip2_10>.2d, v<zip2_12>.2d
    str q<zip1_13>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    str q<zip2_14>, [x6, #160] // @slothy:writes=[ntt_x6_160]
    str q<zip1_15>, [x6, #96] // @slothy:writes=[ntt_x6_96]
    str q<zip2_16>, [x6, #224] // @slothy:writes=[ntt_x6_224]
slothy_zone39_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone40_begin:
    ldr q<input_1>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<rotated_input_2>, [x7, #24] // @slothy:reads=[ntt_x7_16,ntt_x7_32]
    add v<add_3>.4s, v<input_1>.4s, v<rotated_input_2>.4s
    sub v<sub_4>.4s, v<input_1>.4s, v<rotated_input_2>.4s
    ldr q<input_5>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    ldr q<input_6>, [x8, #48] // @slothy:reads=[ntt_x8_48]
    ldr q<input_7>, [x8] // @slothy:reads=[ntt_x8_0]
    sub v<sub_8>.4s, v31.4s, v<input_6>.4s
    ext v<rotated_9>.16b, v<sub_8>.16b, v<input_7>.16b, #8
    add v<add_10>.4s, v<input_5>.4s, v<rotated_9>.4s
    sub v<sub_11>.4s, v<input_5>.4s, v<rotated_9>.4s
    zip1 v<zip1_12>.4s, v<add_3>.4s, v<sub_4>.4s
    zip2 v<zip2_13>.4s, v<add_3>.4s, v<sub_4>.4s
    zip1 v<zip1_14>.4s, v<add_10>.4s, v<sub_11>.4s
    zip2 v<zip2_15>.4s, v<add_10>.4s, v<sub_11>.4s
    zip1 v<zip1_16>.2d, v<zip1_12>.2d, v<zip1_14>.2d
    zip2 v<zip2_17>.2d, v<zip1_12>.2d, v<zip1_14>.2d
    zip1 v<zip1_18>.2d, v<zip2_13>.2d, v<zip2_15>.2d
    zip2 v<zip2_19>.2d, v<zip2_13>.2d, v<zip2_15>.2d
    str q<zip1_16>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    str q<zip2_17>, [x6, #144] // @slothy:writes=[ntt_x6_144]
    str q<zip1_18>, [x6, #80] // @slothy:writes=[ntt_x6_80]
    str q<zip2_19>, [x6, #208] // @slothy:writes=[ntt_x6_208]
slothy_zone40_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone41_begin:
    ldr q<input_1>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<rotated_input_2>, [x7, #40] // @slothy:reads=[ntt_x7_32,ntt_x7_48]
    add v<add_3>.4s, v<input_1>.4s, v<rotated_input_2>.4s
    sub v<sub_4>.4s, v<input_1>.4s, v<rotated_input_2>.4s
    ldr q<input_5>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<rotated_input_6>, [x8, #8] // @slothy:reads=[ntt_x8_0,ntt_x8_16]
    add v<add_7>.4s, v<input_5>.4s, v<rotated_input_6>.4s
    sub v<sub_8>.4s, v<input_5>.4s, v<rotated_input_6>.4s
    zip1 v<zip1_9>.4s, v<add_3>.4s, v<sub_4>.4s
    zip2 v<zip2_10>.4s, v<add_3>.4s, v<sub_4>.4s
    zip1 v<zip1_11>.4s, v<add_7>.4s, v<sub_8>.4s
    zip2 v<zip2_12>.4s, v<add_7>.4s, v<sub_8>.4s
    zip1 v<zip1_13>.2d, v<zip1_9>.2d, v<zip1_11>.2d
    zip2 v<zip2_14>.2d, v<zip1_9>.2d, v<zip1_11>.2d
    zip1 v<zip1_15>.2d, v<zip2_10>.2d, v<zip2_12>.2d
    zip2 v<zip2_16>.2d, v<zip2_10>.2d, v<zip2_12>.2d
    str q<zip1_13>, [x6, #48] // @slothy:writes=[ntt_x6_48]
    str q<zip2_14>, [x6, #176] // @slothy:writes=[ntt_x6_176]
    str q<zip1_15>, [x6, #112] // @slothy:writes=[ntt_x6_112]
    str q<zip2_16>, [x6, #240] // @slothy:writes=[ntt_x6_240]
slothy_zone41_end:
    ret
.Lwntt_ring_scatter_2:

    // Start the inverse transform directly from the transposed point products.
slothy_zone42_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    ldr q<input_3>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_4>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6] // @slothy:writes=[ntt_x6_0]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #128] // @slothy:writes=[ntt_x6_128]
    ldr q<input_9>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_10>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    zip1 v<zip1_11>.4s, v<input_3>.4s, v<input_4>.4s
    zip1 v<zip1_12>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_13>.2d, v<zip1_11>.2d, v<zip1_12>.2d
    zip2 v<zip2_14>.2d, v<zip1_11>.2d, v<zip1_12>.2d
    sub v<sub_15>.4s, v<zip1_13>.4s, v<zip2_14>.4s
    str q<sub_15>, [x6, #64] // @slothy:writes=[ntt_x6_64]
    ldr q<input_16>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_17>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    ldr q<input_18>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_19>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    zip2 v<zip2_20>.4s, v<input_16>.4s, v<input_17>.4s
    zip2 v<zip2_21>.4s, v<input_18>.4s, v<input_19>.4s
    zip1 v<zip1_22>.2d, v<zip2_20>.2d, v<zip2_21>.2d
    zip2 v<zip2_23>.2d, v<zip2_20>.2d, v<zip2_21>.2d
    sub v<sub_24>.4s, v<zip1_22>.4s, v<zip2_23>.4s
    str q<sub_24>, [x6, #192] // @slothy:writes=[ntt_x6_192]
slothy_zone42_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone43_begin:
    ldr q<input_1>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_2>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    ldr q<input_3>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_4>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #144] // @slothy:writes=[ntt_x6_144]
    ldr q<input_9>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_10>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    zip1 v<zip1_11>.4s, v<input_3>.4s, v<input_4>.4s
    zip1 v<zip1_12>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_13>.2d, v<zip1_11>.2d, v<zip1_12>.2d
    zip2 v<zip2_14>.2d, v<zip1_11>.2d, v<zip1_12>.2d
    sub v<sub_15>.4s, v<zip1_13>.4s, v<zip2_14>.4s
    str q<sub_15>, [x6, #80] // @slothy:writes=[ntt_x6_80]
    ldr q<input_16>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_17>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    ldr q<input_18>, [x5] // @slothy:reads=[ntt_x5_0]
    sub v<sub_19>.4s, v31.4s, v<input_18>.4s
    ldr q<input_20>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    sub v<sub_21>.4s, v31.4s, v<input_20>.4s
    zip2 v<zip2_22>.4s, v<input_16>.4s, v<input_17>.4s
    zip2 v<zip2_23>.4s, v<sub_19>.4s, v<sub_21>.4s
    zip1 v<zip1_24>.2d, v<zip2_22>.2d, v<zip2_23>.2d
    zip2 v<zip2_25>.2d, v<zip2_22>.2d, v<zip2_23>.2d
    sub v<sub_26>.4s, v<zip1_24>.4s, v<zip2_25>.4s
    str q<sub_26>, [x6, #208] // @slothy:writes=[ntt_x6_208]
slothy_zone43_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone44_begin:
    ldr q<input_1>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_2>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    ldr q<input_3>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_4>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #160] // @slothy:writes=[ntt_x6_160]
    ldr q<input_9>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_10>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    zip1 v<zip1_11>.4s, v<input_3>.4s, v<input_4>.4s
    zip1 v<zip1_12>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_13>.2d, v<zip1_11>.2d, v<zip1_12>.2d
    zip2 v<zip2_14>.2d, v<zip1_11>.2d, v<zip1_12>.2d
    sub v<sub_15>.4s, v<zip1_13>.4s, v<zip2_14>.4s
    str q<sub_15>, [x6, #96] // @slothy:writes=[ntt_x6_96]
    ldr q<input_16>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    sub v<sub_17>.4s, v31.4s, v<input_16>.4s
    ldr q<input_18>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    sub v<sub_19>.4s, v31.4s, v<input_18>.4s
    ldr q<input_20>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    sub v<sub_21>.4s, v31.4s, v<input_20>.4s
    ldr q<input_22>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    sub v<sub_23>.4s, v31.4s, v<input_22>.4s
    zip2 v<zip2_24>.4s, v<sub_17>.4s, v<sub_19>.4s
    zip2 v<zip2_25>.4s, v<sub_21>.4s, v<sub_23>.4s
    zip1 v<zip1_26>.2d, v<zip2_24>.2d, v<zip2_25>.2d
    zip2 v<zip2_27>.2d, v<zip2_24>.2d, v<zip2_25>.2d
    sub v<sub_28>.4s, v<zip1_26>.4s, v<zip2_27>.4s
    str q<sub_28>, [x6, #224] // @slothy:writes=[ntt_x6_224]
slothy_zone44_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone45_begin:
    ldr q<input_1>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_2>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<input_3>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_4>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #48] // @slothy:writes=[ntt_x6_48]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #176] // @slothy:writes=[ntt_x6_176]
    ldr q<input_9>, [x5] // @slothy:reads=[ntt_x5_0]
    sub v<sub_10>.4s, v31.4s, v<input_9>.4s
    ldr q<input_11>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    sub v<sub_12>.4s, v31.4s, v<input_11>.4s
    zip1 v<zip1_13>.4s, v<input_3>.4s, v<input_4>.4s
    zip1 v<zip1_14>.4s, v<sub_10>.4s, v<sub_12>.4s
    zip1 v<zip1_15>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    zip2 v<zip2_16>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    sub v<sub_17>.4s, v<zip1_15>.4s, v<zip2_16>.4s
    str q<sub_17>, [x6, #112] // @slothy:writes=[ntt_x6_112]
    ldr q<input_18>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    sub v<sub_19>.4s, v31.4s, v<input_18>.4s
    ldr q<input_20>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    sub v<sub_21>.4s, v31.4s, v<input_20>.4s
    ldr q<input_22>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    sub v<sub_23>.4s, v31.4s, v<input_22>.4s
    ldr q<input_24>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    sub v<sub_25>.4s, v31.4s, v<input_24>.4s
    zip2 v<zip2_26>.4s, v<sub_19>.4s, v<sub_21>.4s
    zip2 v<zip2_27>.4s, v<sub_23>.4s, v<sub_25>.4s
    zip1 v<zip1_28>.2d, v<zip2_26>.2d, v<zip2_27>.2d
    zip2 v<zip2_29>.2d, v<zip2_26>.2d, v<zip2_27>.2d
    sub v<sub_30>.4s, v<zip1_28>.4s, v<zip2_29>.4s
    str q<sub_30>, [x6, #240] // @slothy:writes=[ntt_x6_240]
slothy_zone45_end:
    ret
.Lwntt_ring_gather_3:
    add x7, x5, #64
    add x8, x5, #192

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone46_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x7, #48] // @slothy:reads=[ntt_x7_48]
    ldr q<input_3>, [x7] // @slothy:reads=[ntt_x7_0]
    sub v<sub_4>.4s, v31.4s, v<input_2>.4s
    ext v<rotated_5>.16b, v<sub_4>.16b, v<input_3>.16b, #4
    add v<add_6>.4s, v<input_1>.4s, v<rotated_5>.4s
    sub v<sub_7>.4s, v<input_1>.4s, v<rotated_5>.4s
    ldr q<input_8>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    ldr q<rotated_input_9>, [x8, #20] // @slothy:reads=[ntt_x8_16,ntt_x8_32]
    sub v<sub_10>.4s, v<input_8>.4s, v<rotated_input_9>.4s
    add v<add_11>.4s, v<input_8>.4s, v<rotated_input_9>.4s
    zip1 v<zip1_12>.4s, v<add_6>.4s, v<sub_7>.4s
    zip2 v<zip2_13>.4s, v<add_6>.4s, v<sub_7>.4s
    zip1 v<zip1_14>.4s, v<sub_10>.4s, v<add_11>.4s
    zip2 v<zip2_15>.4s, v<sub_10>.4s, v<add_11>.4s
    zip1 v<zip1_16>.2d, v<zip1_12>.2d, v<zip1_14>.2d
    zip2 v<zip2_17>.2d, v<zip1_12>.2d, v<zip1_14>.2d
    zip1 v<zip1_18>.2d, v<zip2_13>.2d, v<zip2_15>.2d
    zip2 v<zip2_19>.2d, v<zip2_13>.2d, v<zip2_15>.2d
    str q<zip1_16>, [x6] // @slothy:writes=[ntt_x6_0]
    str q<zip2_17>, [x6, #128] // @slothy:writes=[ntt_x6_128]
    str q<zip1_18>, [x6, #64] // @slothy:writes=[ntt_x6_64]
    str q<zip2_19>, [x6, #192] // @slothy:writes=[ntt_x6_192]
slothy_zone46_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone47_begin:
    ldr q<input_1>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<rotated_input_2>, [x7, #4] // @slothy:reads=[ntt_x7_0,ntt_x7_16]
    add v<add_3>.4s, v<input_1>.4s, v<rotated_input_2>.4s
    sub v<sub_4>.4s, v<input_1>.4s, v<rotated_input_2>.4s
    ldr q<input_5>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    ldr q<rotated_input_6>, [x8, #36] // @slothy:reads=[ntt_x8_32,ntt_x8_48]
    sub v<sub_7>.4s, v<input_5>.4s, v<rotated_input_6>.4s
    add v<add_8>.4s, v<input_5>.4s, v<rotated_input_6>.4s
    zip1 v<zip1_9>.4s, v<add_3>.4s, v<sub_4>.4s
    zip2 v<zip2_10>.4s, v<add_3>.4s, v<sub_4>.4s
    zip1 v<zip1_11>.4s, v<sub_7>.4s, v<add_8>.4s
    zip2 v<zip2_12>.4s, v<sub_7>.4s, v<add_8>.4s
    zip1 v<zip1_13>.2d, v<zip1_9>.2d, v<zip1_11>.2d
    zip2 v<zip2_14>.2d, v<zip1_9>.2d, v<zip1_11>.2d
    zip1 v<zip1_15>.2d, v<zip2_10>.2d, v<zip2_12>.2d
    zip2 v<zip2_16>.2d, v<zip2_10>.2d, v<zip2_12>.2d
    str q<zip1_13>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    str q<zip2_14>, [x6, #160] // @slothy:writes=[ntt_x6_160]
    str q<zip1_15>, [x6, #96] // @slothy:writes=[ntt_x6_96]
    str q<zip2_16>, [x6, #224] // @slothy:writes=[ntt_x6_224]
slothy_zone47_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone48_begin:
    ldr q<input_1>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<rotated_input_2>, [x7, #20] // @slothy:reads=[ntt_x7_16,ntt_x7_32]
    add v<add_3>.4s, v<input_1>.4s, v<rotated_input_2>.4s
    sub v<sub_4>.4s, v<input_1>.4s, v<rotated_input_2>.4s
    ldr q<input_5>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    ldr q<input_6>, [x8, #48] // @slothy:reads=[ntt_x8_48]
    ldr q<input_7>, [x8] // @slothy:reads=[ntt_x8_0]
    sub v<sub_8>.4s, v31.4s, v<input_6>.4s
    ext v<rotated_9>.16b, v<sub_8>.16b, v<input_7>.16b, #4
    add v<add_10>.4s, v<input_5>.4s, v<rotated_9>.4s
    sub v<sub_11>.4s, v<input_5>.4s, v<rotated_9>.4s
    zip1 v<zip1_12>.4s, v<add_3>.4s, v<sub_4>.4s
    zip2 v<zip2_13>.4s, v<add_3>.4s, v<sub_4>.4s
    zip1 v<zip1_14>.4s, v<add_10>.4s, v<sub_11>.4s
    zip2 v<zip2_15>.4s, v<add_10>.4s, v<sub_11>.4s
    zip1 v<zip1_16>.2d, v<zip1_12>.2d, v<zip1_14>.2d
    zip2 v<zip2_17>.2d, v<zip1_12>.2d, v<zip1_14>.2d
    zip1 v<zip1_18>.2d, v<zip2_13>.2d, v<zip2_15>.2d
    zip2 v<zip2_19>.2d, v<zip2_13>.2d, v<zip2_15>.2d
    str q<zip1_16>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    str q<zip2_17>, [x6, #144] // @slothy:writes=[ntt_x6_144]
    str q<zip1_18>, [x6, #80] // @slothy:writes=[ntt_x6_80]
    str q<zip2_19>, [x6, #208] // @slothy:writes=[ntt_x6_208]
slothy_zone48_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone49_begin:
    ldr q<input_1>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<rotated_input_2>, [x7, #36] // @slothy:reads=[ntt_x7_32,ntt_x7_48]
    add v<add_3>.4s, v<input_1>.4s, v<rotated_input_2>.4s
    sub v<sub_4>.4s, v<input_1>.4s, v<rotated_input_2>.4s
    ldr q<input_5>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<rotated_input_6>, [x8, #4] // @slothy:reads=[ntt_x8_0,ntt_x8_16]
    add v<add_7>.4s, v<input_5>.4s, v<rotated_input_6>.4s
    sub v<sub_8>.4s, v<input_5>.4s, v<rotated_input_6>.4s
    zip1 v<zip1_9>.4s, v<add_3>.4s, v<sub_4>.4s
    zip2 v<zip2_10>.4s, v<add_3>.4s, v<sub_4>.4s
    zip1 v<zip1_11>.4s, v<add_7>.4s, v<sub_8>.4s
    zip2 v<zip2_12>.4s, v<add_7>.4s, v<sub_8>.4s
    zip1 v<zip1_13>.2d, v<zip1_9>.2d, v<zip1_11>.2d
    zip2 v<zip2_14>.2d, v<zip1_9>.2d, v<zip1_11>.2d
    zip1 v<zip1_15>.2d, v<zip2_10>.2d, v<zip2_12>.2d
    zip2 v<zip2_16>.2d, v<zip2_10>.2d, v<zip2_12>.2d
    str q<zip1_13>, [x6, #48] // @slothy:writes=[ntt_x6_48]
    str q<zip2_14>, [x6, #176] // @slothy:writes=[ntt_x6_176]
    str q<zip1_15>, [x6, #112] // @slothy:writes=[ntt_x6_112]
    str q<zip2_16>, [x6, #240] // @slothy:writes=[ntt_x6_240]
slothy_zone49_end:
    ret
.Lwntt_ring_scatter_3:

    // Start the inverse transform directly from the transposed point products.
slothy_zone50_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    ldr q<input_3>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_4>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6] // @slothy:writes=[ntt_x6_0]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #128] // @slothy:writes=[ntt_x6_128]
    ldr q<input_9>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_10>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    ldr q<input_11>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    zip1 v<zip1_12>.4s, v<input_4>.4s, v<input_9>.4s
    zip1 v<zip1_13>.4s, v<input_10>.4s, v<input_11>.4s
    zip1 v<zip1_14>.2d, v<zip1_12>.2d, v<zip1_13>.2d
    zip2 v<zip2_15>.2d, v<zip1_12>.2d, v<zip1_13>.2d
    sub v<sub_16>.4s, v<zip1_14>.4s, v<zip2_15>.4s
    str q<sub_16>, [x6, #64] // @slothy:writes=[ntt_x6_64]
    ldr q<input_17>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    ldr q<input_18>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_19>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<input_20>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    zip2 v<zip2_21>.4s, v<input_17>.4s, v<input_18>.4s
    zip2 v<zip2_22>.4s, v<input_19>.4s, v<input_20>.4s
    zip1 v<zip1_23>.2d, v<zip2_21>.2d, v<zip2_22>.2d
    zip2 v<zip2_24>.2d, v<zip2_21>.2d, v<zip2_22>.2d
    sub v<sub_25>.4s, v<zip1_23>.4s, v<zip2_24>.4s
    str q<sub_25>, [x6, #192] // @slothy:writes=[ntt_x6_192]
slothy_zone50_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone51_begin:
    ldr q<input_1>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_2>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    ldr q<input_3>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_4>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #144] // @slothy:writes=[ntt_x6_144]
    ldr q<input_9>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_10>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    ldr q<input_11>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    zip1 v<zip1_12>.4s, v<input_4>.4s, v<input_9>.4s
    zip1 v<zip1_13>.4s, v<input_10>.4s, v<input_11>.4s
    zip1 v<zip1_14>.2d, v<zip1_12>.2d, v<zip1_13>.2d
    zip2 v<zip2_15>.2d, v<zip1_12>.2d, v<zip1_13>.2d
    sub v<sub_16>.4s, v<zip1_14>.4s, v<zip2_15>.4s
    str q<sub_16>, [x6, #80] // @slothy:writes=[ntt_x6_80]
    ldr q<input_17>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    ldr q<input_18>, [x5] // @slothy:reads=[ntt_x5_0]
    sub v<sub_19>.4s, v31.4s, v<input_18>.4s
    ldr q<input_20>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    sub v<sub_21>.4s, v31.4s, v<input_20>.4s
    ldr q<input_22>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    sub v<sub_23>.4s, v31.4s, v<input_22>.4s
    zip2 v<zip2_24>.4s, v<input_17>.4s, v<sub_19>.4s
    zip2 v<zip2_25>.4s, v<sub_21>.4s, v<sub_23>.4s
    zip1 v<zip1_26>.2d, v<zip2_24>.2d, v<zip2_25>.2d
    zip2 v<zip2_27>.2d, v<zip2_24>.2d, v<zip2_25>.2d
    sub v<sub_28>.4s, v<zip1_26>.4s, v<zip2_27>.4s
    str q<sub_28>, [x6, #208] // @slothy:writes=[ntt_x6_208]
slothy_zone51_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone52_begin:
    ldr q<input_1>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_2>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    ldr q<input_3>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_4>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #160] // @slothy:writes=[ntt_x6_160]
    ldr q<input_9>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_10>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<input_11>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    zip1 v<zip1_12>.4s, v<input_4>.4s, v<input_9>.4s
    zip1 v<zip1_13>.4s, v<input_10>.4s, v<input_11>.4s
    zip1 v<zip1_14>.2d, v<zip1_12>.2d, v<zip1_13>.2d
    zip2 v<zip2_15>.2d, v<zip1_12>.2d, v<zip1_13>.2d
    sub v<sub_16>.4s, v<zip1_14>.4s, v<zip2_15>.4s
    str q<sub_16>, [x6, #96] // @slothy:writes=[ntt_x6_96]
    ldr q<input_17>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    sub v<sub_18>.4s, v31.4s, v<input_17>.4s
    ldr q<input_19>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    sub v<sub_20>.4s, v31.4s, v<input_19>.4s
    ldr q<input_21>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    sub v<sub_22>.4s, v31.4s, v<input_21>.4s
    ldr q<input_23>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    sub v<sub_24>.4s, v31.4s, v<input_23>.4s
    zip2 v<zip2_25>.4s, v<sub_18>.4s, v<sub_20>.4s
    zip2 v<zip2_26>.4s, v<sub_22>.4s, v<sub_24>.4s
    zip1 v<zip1_27>.2d, v<zip2_25>.2d, v<zip2_26>.2d
    zip2 v<zip2_28>.2d, v<zip2_25>.2d, v<zip2_26>.2d
    sub v<sub_29>.4s, v<zip1_27>.4s, v<zip2_28>.4s
    str q<sub_29>, [x6, #224] // @slothy:writes=[ntt_x6_224]
slothy_zone52_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone53_begin:
    ldr q<input_1>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_2>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<input_3>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_4>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #48] // @slothy:writes=[ntt_x6_48]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #176] // @slothy:writes=[ntt_x6_176]
    ldr q<input_9>, [x5] // @slothy:reads=[ntt_x5_0]
    sub v<sub_10>.4s, v31.4s, v<input_9>.4s
    ldr q<input_11>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    sub v<sub_12>.4s, v31.4s, v<input_11>.4s
    ldr q<input_13>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    sub v<sub_14>.4s, v31.4s, v<input_13>.4s
    zip1 v<zip1_15>.4s, v<input_4>.4s, v<sub_10>.4s
    zip1 v<zip1_16>.4s, v<sub_12>.4s, v<sub_14>.4s
    zip1 v<zip1_17>.2d, v<zip1_15>.2d, v<zip1_16>.2d
    zip2 v<zip2_18>.2d, v<zip1_15>.2d, v<zip1_16>.2d
    sub v<sub_19>.4s, v<zip1_17>.4s, v<zip2_18>.4s
    str q<sub_19>, [x6, #112] // @slothy:writes=[ntt_x6_112]
    ldr q<input_20>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    sub v<sub_21>.4s, v31.4s, v<input_20>.4s
    ldr q<input_22>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    sub v<sub_23>.4s, v31.4s, v<input_22>.4s
    ldr q<input_24>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    sub v<sub_25>.4s, v31.4s, v<input_24>.4s
    ldr q<input_26>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    sub v<sub_27>.4s, v31.4s, v<input_26>.4s
    zip2 v<zip2_28>.4s, v<sub_21>.4s, v<sub_23>.4s
    zip2 v<zip2_29>.4s, v<sub_25>.4s, v<sub_27>.4s
    zip1 v<zip1_30>.2d, v<zip2_28>.2d, v<zip2_29>.2d
    zip2 v<zip2_31>.2d, v<zip2_28>.2d, v<zip2_29>.2d
    sub v<sub_32>.4s, v<zip1_30>.4s, v<zip2_31>.4s
    str q<sub_32>, [x6, #240] // @slothy:writes=[ntt_x6_240]
slothy_zone53_end:
    ret
.Lwntt_ring_gather_4:
    add x7, x5, #64
    add x8, x5, #192

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone54_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x7, #48] // @slothy:reads=[ntt_x7_48]
    sub v<sub_3>.4s, v<input_1>.4s, v<input_2>.4s
    add v<add_4>.4s, v<input_1>.4s, v<input_2>.4s
    ldr q<input_5>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    ldr q<input_6>, [x8, #16] // @slothy:reads=[ntt_x8_16]
    sub v<sub_7>.4s, v<input_5>.4s, v<input_6>.4s
    add v<add_8>.4s, v<input_5>.4s, v<input_6>.4s
    zip1 v<zip1_9>.4s, v<sub_3>.4s, v<add_4>.4s
    zip2 v<zip2_10>.4s, v<sub_3>.4s, v<add_4>.4s
    zip1 v<zip1_11>.4s, v<sub_7>.4s, v<add_8>.4s
    zip2 v<zip2_12>.4s, v<sub_7>.4s, v<add_8>.4s
    zip1 v<zip1_13>.2d, v<zip1_9>.2d, v<zip1_11>.2d
    zip2 v<zip2_14>.2d, v<zip1_9>.2d, v<zip1_11>.2d
    zip1 v<zip1_15>.2d, v<zip2_10>.2d, v<zip2_12>.2d
    zip2 v<zip2_16>.2d, v<zip2_10>.2d, v<zip2_12>.2d
    str q<zip1_13>, [x6] // @slothy:writes=[ntt_x6_0]
    str q<zip2_14>, [x6, #128] // @slothy:writes=[ntt_x6_128]
    str q<zip1_15>, [x6, #64] // @slothy:writes=[ntt_x6_64]
    str q<zip2_16>, [x6, #192] // @slothy:writes=[ntt_x6_192]
slothy_zone54_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone55_begin:
    ldr q<input_1>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_2>, [x7] // @slothy:reads=[ntt_x7_0]
    add v<add_3>.4s, v<input_1>.4s, v<input_2>.4s
    sub v<sub_4>.4s, v<input_1>.4s, v<input_2>.4s
    ldr q<input_5>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    ldr q<input_6>, [x8, #32] // @slothy:reads=[ntt_x8_32]
    sub v<sub_7>.4s, v<input_5>.4s, v<input_6>.4s
    add v<add_8>.4s, v<input_5>.4s, v<input_6>.4s
    zip1 v<zip1_9>.4s, v<add_3>.4s, v<sub_4>.4s
    zip2 v<zip2_10>.4s, v<add_3>.4s, v<sub_4>.4s
    zip1 v<zip1_11>.4s, v<sub_7>.4s, v<add_8>.4s
    zip2 v<zip2_12>.4s, v<sub_7>.4s, v<add_8>.4s
    zip1 v<zip1_13>.2d, v<zip1_9>.2d, v<zip1_11>.2d
    zip2 v<zip2_14>.2d, v<zip1_9>.2d, v<zip1_11>.2d
    zip1 v<zip1_15>.2d, v<zip2_10>.2d, v<zip2_12>.2d
    zip2 v<zip2_16>.2d, v<zip2_10>.2d, v<zip2_12>.2d
    str q<zip1_13>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    str q<zip2_14>, [x6, #160] // @slothy:writes=[ntt_x6_160]
    str q<zip1_15>, [x6, #96] // @slothy:writes=[ntt_x6_96]
    str q<zip2_16>, [x6, #224] // @slothy:writes=[ntt_x6_224]
slothy_zone55_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone56_begin:
    ldr q<input_1>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_2>, [x7, #16] // @slothy:reads=[ntt_x7_16]
    add v<add_3>.4s, v<input_1>.4s, v<input_2>.4s
    sub v<sub_4>.4s, v<input_1>.4s, v<input_2>.4s
    ldr q<input_5>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    ldr q<input_6>, [x8, #48] // @slothy:reads=[ntt_x8_48]
    sub v<sub_7>.4s, v<input_5>.4s, v<input_6>.4s
    add v<add_8>.4s, v<input_5>.4s, v<input_6>.4s
    zip1 v<zip1_9>.4s, v<add_3>.4s, v<sub_4>.4s
    zip2 v<zip2_10>.4s, v<add_3>.4s, v<sub_4>.4s
    zip1 v<zip1_11>.4s, v<sub_7>.4s, v<add_8>.4s
    zip2 v<zip2_12>.4s, v<sub_7>.4s, v<add_8>.4s
    zip1 v<zip1_13>.2d, v<zip1_9>.2d, v<zip1_11>.2d
    zip2 v<zip2_14>.2d, v<zip1_9>.2d, v<zip1_11>.2d
    zip1 v<zip1_15>.2d, v<zip2_10>.2d, v<zip2_12>.2d
    zip2 v<zip2_16>.2d, v<zip2_10>.2d, v<zip2_12>.2d
    str q<zip1_13>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    str q<zip2_14>, [x6, #144] // @slothy:writes=[ntt_x6_144]
    str q<zip1_15>, [x6, #80] // @slothy:writes=[ntt_x6_80]
    str q<zip2_16>, [x6, #208] // @slothy:writes=[ntt_x6_208]
slothy_zone56_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone57_begin:
    ldr q<input_1>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_2>, [x7, #32] // @slothy:reads=[ntt_x7_32]
    add v<add_3>.4s, v<input_1>.4s, v<input_2>.4s
    sub v<sub_4>.4s, v<input_1>.4s, v<input_2>.4s
    ldr q<input_5>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<input_6>, [x8] // @slothy:reads=[ntt_x8_0]
    add v<add_7>.4s, v<input_5>.4s, v<input_6>.4s
    sub v<sub_8>.4s, v<input_5>.4s, v<input_6>.4s
    zip1 v<zip1_9>.4s, v<add_3>.4s, v<sub_4>.4s
    zip2 v<zip2_10>.4s, v<add_3>.4s, v<sub_4>.4s
    zip1 v<zip1_11>.4s, v<add_7>.4s, v<sub_8>.4s
    zip2 v<zip2_12>.4s, v<add_7>.4s, v<sub_8>.4s
    zip1 v<zip1_13>.2d, v<zip1_9>.2d, v<zip1_11>.2d
    zip2 v<zip2_14>.2d, v<zip1_9>.2d, v<zip1_11>.2d
    zip1 v<zip1_15>.2d, v<zip2_10>.2d, v<zip2_12>.2d
    zip2 v<zip2_16>.2d, v<zip2_10>.2d, v<zip2_12>.2d
    str q<zip1_13>, [x6, #48] // @slothy:writes=[ntt_x6_48]
    str q<zip2_14>, [x6, #176] // @slothy:writes=[ntt_x6_176]
    str q<zip1_15>, [x6, #112] // @slothy:writes=[ntt_x6_112]
    str q<zip2_16>, [x6, #240] // @slothy:writes=[ntt_x6_240]
slothy_zone57_end:
    ret
.Lwntt_ring_scatter_4:

    // Start the inverse transform directly from the transposed point products.
slothy_zone58_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    ldr q<input_3>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_4>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6] // @slothy:writes=[ntt_x6_0]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #128] // @slothy:writes=[ntt_x6_128]
    ldr q<input_9>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_10>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    ldr q<input_11>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_12>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    zip1 v<zip1_13>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_14>.4s, v<input_11>.4s, v<input_12>.4s
    zip1 v<zip1_15>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    zip2 v<zip2_16>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    sub v<sub_17>.4s, v<zip1_15>.4s, v<zip2_16>.4s
    str q<sub_17>, [x6, #64] // @slothy:writes=[ntt_x6_64]
    ldr q<input_18>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_19>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<input_20>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_21>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    zip2 v<zip2_22>.4s, v<input_18>.4s, v<input_19>.4s
    zip2 v<zip2_23>.4s, v<input_20>.4s, v<input_21>.4s
    zip1 v<zip1_24>.2d, v<zip2_22>.2d, v<zip2_23>.2d
    zip2 v<zip2_25>.2d, v<zip2_22>.2d, v<zip2_23>.2d
    sub v<sub_26>.4s, v<zip1_24>.4s, v<zip2_25>.4s
    str q<sub_26>, [x6, #192] // @slothy:writes=[ntt_x6_192]
slothy_zone58_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone59_begin:
    ldr q<input_1>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_2>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    ldr q<input_3>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_4>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #144] // @slothy:writes=[ntt_x6_144]
    ldr q<input_9>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_10>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    ldr q<input_11>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_12>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    zip1 v<zip1_13>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_14>.4s, v<input_11>.4s, v<input_12>.4s
    zip1 v<zip1_15>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    zip2 v<zip2_16>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    sub v<sub_17>.4s, v<zip1_15>.4s, v<zip2_16>.4s
    str q<sub_17>, [x6, #80] // @slothy:writes=[ntt_x6_80]
    ldr q<input_18>, [x5] // @slothy:reads=[ntt_x5_0]
    sub v<sub_19>.4s, v31.4s, v<input_18>.4s
    ldr q<input_20>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    sub v<sub_21>.4s, v31.4s, v<input_20>.4s
    ldr q<input_22>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    sub v<sub_23>.4s, v31.4s, v<input_22>.4s
    ldr q<input_24>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    sub v<sub_25>.4s, v31.4s, v<input_24>.4s
    zip2 v<zip2_26>.4s, v<sub_19>.4s, v<sub_21>.4s
    zip2 v<zip2_27>.4s, v<sub_23>.4s, v<sub_25>.4s
    zip1 v<zip1_28>.2d, v<zip2_26>.2d, v<zip2_27>.2d
    zip2 v<zip2_29>.2d, v<zip2_26>.2d, v<zip2_27>.2d
    sub v<sub_30>.4s, v<zip1_28>.4s, v<zip2_29>.4s
    str q<sub_30>, [x6, #208] // @slothy:writes=[ntt_x6_208]
slothy_zone59_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone60_begin:
    ldr q<input_1>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_2>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    ldr q<input_3>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_4>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #160] // @slothy:writes=[ntt_x6_160]
    ldr q<input_9>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_10>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<input_11>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_12>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    zip1 v<zip1_13>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_14>.4s, v<input_11>.4s, v<input_12>.4s
    zip1 v<zip1_15>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    zip2 v<zip2_16>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    sub v<sub_17>.4s, v<zip1_15>.4s, v<zip2_16>.4s
    str q<sub_17>, [x6, #96] // @slothy:writes=[ntt_x6_96]
    ldr q<input_18>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    sub v<sub_19>.4s, v31.4s, v<input_18>.4s
    ldr q<input_20>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    sub v<sub_21>.4s, v31.4s, v<input_20>.4s
    ldr q<input_22>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    sub v<sub_23>.4s, v31.4s, v<input_22>.4s
    ldr q<input_24>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    sub v<sub_25>.4s, v31.4s, v<input_24>.4s
    zip2 v<zip2_26>.4s, v<sub_19>.4s, v<sub_21>.4s
    zip2 v<zip2_27>.4s, v<sub_23>.4s, v<sub_25>.4s
    zip1 v<zip1_28>.2d, v<zip2_26>.2d, v<zip2_27>.2d
    zip2 v<zip2_29>.2d, v<zip2_26>.2d, v<zip2_27>.2d
    sub v<sub_30>.4s, v<zip1_28>.4s, v<zip2_29>.4s
    str q<sub_30>, [x6, #224] // @slothy:writes=[ntt_x6_224]
slothy_zone60_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone61_begin:
    ldr q<input_1>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_2>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<input_3>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_4>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #48] // @slothy:writes=[ntt_x6_48]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #176] // @slothy:writes=[ntt_x6_176]
    ldr q<input_9>, [x5] // @slothy:reads=[ntt_x5_0]
    sub v<sub_10>.4s, v31.4s, v<input_9>.4s
    ldr q<input_11>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    sub v<sub_12>.4s, v31.4s, v<input_11>.4s
    ldr q<input_13>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    sub v<sub_14>.4s, v31.4s, v<input_13>.4s
    ldr q<input_15>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    sub v<sub_16>.4s, v31.4s, v<input_15>.4s
    zip1 v<zip1_17>.4s, v<sub_10>.4s, v<sub_12>.4s
    zip1 v<zip1_18>.4s, v<sub_14>.4s, v<sub_16>.4s
    zip1 v<zip1_19>.2d, v<zip1_17>.2d, v<zip1_18>.2d
    zip2 v<zip2_20>.2d, v<zip1_17>.2d, v<zip1_18>.2d
    sub v<sub_21>.4s, v<zip1_19>.4s, v<zip2_20>.4s
    str q<sub_21>, [x6, #112] // @slothy:writes=[ntt_x6_112]
    ldr q<input_22>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    sub v<sub_23>.4s, v31.4s, v<input_22>.4s
    ldr q<input_24>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    sub v<sub_25>.4s, v31.4s, v<input_24>.4s
    ldr q<input_26>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    sub v<sub_27>.4s, v31.4s, v<input_26>.4s
    ldr q<input_28>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    sub v<sub_29>.4s, v31.4s, v<input_28>.4s
    zip2 v<zip2_30>.4s, v<sub_23>.4s, v<sub_25>.4s
    zip2 v<zip2_31>.4s, v<sub_27>.4s, v<sub_29>.4s
    zip1 v<zip1_32>.2d, v<zip2_30>.2d, v<zip2_31>.2d
    zip2 v<zip2_33>.2d, v<zip2_30>.2d, v<zip2_31>.2d
    sub v<sub_34>.4s, v<zip1_32>.4s, v<zip2_33>.4s
    str q<sub_34>, [x6, #240] // @slothy:writes=[ntt_x6_240]
slothy_zone61_end:
    ret
.Lwntt_ring_gather_5:
    add x7, x5, #64
    add x8, x5, #192

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone62_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<rotated_input_2>, [x7, #44] // @slothy:reads=[ntt_x7_32,ntt_x7_48]
    sub v<sub_3>.4s, v<input_1>.4s, v<rotated_input_2>.4s
    add v<add_4>.4s, v<input_1>.4s, v<rotated_input_2>.4s
    ldr q<input_5>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    ldr q<rotated_input_6>, [x8, #12] // @slothy:reads=[ntt_x8_0,ntt_x8_16]
    sub v<sub_7>.4s, v<input_5>.4s, v<rotated_input_6>.4s
    add v<add_8>.4s, v<input_5>.4s, v<rotated_input_6>.4s
    zip1 v<zip1_9>.4s, v<sub_3>.4s, v<add_4>.4s
    zip2 v<zip2_10>.4s, v<sub_3>.4s, v<add_4>.4s
    zip1 v<zip1_11>.4s, v<sub_7>.4s, v<add_8>.4s
    zip2 v<zip2_12>.4s, v<sub_7>.4s, v<add_8>.4s
    zip1 v<zip1_13>.2d, v<zip1_9>.2d, v<zip1_11>.2d
    zip2 v<zip2_14>.2d, v<zip1_9>.2d, v<zip1_11>.2d
    zip1 v<zip1_15>.2d, v<zip2_10>.2d, v<zip2_12>.2d
    zip2 v<zip2_16>.2d, v<zip2_10>.2d, v<zip2_12>.2d
    str q<zip1_13>, [x6] // @slothy:writes=[ntt_x6_0]
    str q<zip2_14>, [x6, #128] // @slothy:writes=[ntt_x6_128]
    str q<zip1_15>, [x6, #64] // @slothy:writes=[ntt_x6_64]
    str q<zip2_16>, [x6, #192] // @slothy:writes=[ntt_x6_192]
slothy_zone62_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone63_begin:
    ldr q<input_1>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_2>, [x7, #48] // @slothy:reads=[ntt_x7_48]
    ldr q<input_3>, [x7] // @slothy:reads=[ntt_x7_0]
    sub v<sub_4>.4s, v31.4s, v<input_2>.4s
    ext v<rotated_5>.16b, v<sub_4>.16b, v<input_3>.16b, #12
    add v<add_6>.4s, v<input_1>.4s, v<rotated_5>.4s
    sub v<sub_7>.4s, v<input_1>.4s, v<rotated_5>.4s
    ldr q<input_8>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    ldr q<rotated_input_9>, [x8, #28] // @slothy:reads=[ntt_x8_16,ntt_x8_32]
    sub v<sub_10>.4s, v<input_8>.4s, v<rotated_input_9>.4s
    add v<add_11>.4s, v<input_8>.4s, v<rotated_input_9>.4s
    zip1 v<zip1_12>.4s, v<add_6>.4s, v<sub_7>.4s
    zip2 v<zip2_13>.4s, v<add_6>.4s, v<sub_7>.4s
    zip1 v<zip1_14>.4s, v<sub_10>.4s, v<add_11>.4s
    zip2 v<zip2_15>.4s, v<sub_10>.4s, v<add_11>.4s
    zip1 v<zip1_16>.2d, v<zip1_12>.2d, v<zip1_14>.2d
    zip2 v<zip2_17>.2d, v<zip1_12>.2d, v<zip1_14>.2d
    zip1 v<zip1_18>.2d, v<zip2_13>.2d, v<zip2_15>.2d
    zip2 v<zip2_19>.2d, v<zip2_13>.2d, v<zip2_15>.2d
    str q<zip1_16>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    str q<zip2_17>, [x6, #160] // @slothy:writes=[ntt_x6_160]
    str q<zip1_18>, [x6, #96] // @slothy:writes=[ntt_x6_96]
    str q<zip2_19>, [x6, #224] // @slothy:writes=[ntt_x6_224]
slothy_zone63_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone64_begin:
    ldr q<input_1>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<rotated_input_2>, [x7, #12] // @slothy:reads=[ntt_x7_0,ntt_x7_16]
    add v<add_3>.4s, v<input_1>.4s, v<rotated_input_2>.4s
    sub v<sub_4>.4s, v<input_1>.4s, v<rotated_input_2>.4s
    ldr q<input_5>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    ldr q<rotated_input_6>, [x8, #44] // @slothy:reads=[ntt_x8_32,ntt_x8_48]
    sub v<sub_7>.4s, v<input_5>.4s, v<rotated_input_6>.4s
    add v<add_8>.4s, v<input_5>.4s, v<rotated_input_6>.4s
    zip1 v<zip1_9>.4s, v<add_3>.4s, v<sub_4>.4s
    zip2 v<zip2_10>.4s, v<add_3>.4s, v<sub_4>.4s
    zip1 v<zip1_11>.4s, v<sub_7>.4s, v<add_8>.4s
    zip2 v<zip2_12>.4s, v<sub_7>.4s, v<add_8>.4s
    zip1 v<zip1_13>.2d, v<zip1_9>.2d, v<zip1_11>.2d
    zip2 v<zip2_14>.2d, v<zip1_9>.2d, v<zip1_11>.2d
    zip1 v<zip1_15>.2d, v<zip2_10>.2d, v<zip2_12>.2d
    zip2 v<zip2_16>.2d, v<zip2_10>.2d, v<zip2_12>.2d
    str q<zip1_13>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    str q<zip2_14>, [x6, #144] // @slothy:writes=[ntt_x6_144]
    str q<zip1_15>, [x6, #80] // @slothy:writes=[ntt_x6_80]
    str q<zip2_16>, [x6, #208] // @slothy:writes=[ntt_x6_208]
slothy_zone64_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone65_begin:
    ldr q<input_1>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<rotated_input_2>, [x7, #28] // @slothy:reads=[ntt_x7_16,ntt_x7_32]
    add v<add_3>.4s, v<input_1>.4s, v<rotated_input_2>.4s
    sub v<sub_4>.4s, v<input_1>.4s, v<rotated_input_2>.4s
    ldr q<input_5>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<input_6>, [x8, #48] // @slothy:reads=[ntt_x8_48]
    ldr q<input_7>, [x8] // @slothy:reads=[ntt_x8_0]
    sub v<sub_8>.4s, v31.4s, v<input_6>.4s
    ext v<rotated_9>.16b, v<sub_8>.16b, v<input_7>.16b, #12
    add v<add_10>.4s, v<input_5>.4s, v<rotated_9>.4s
    sub v<sub_11>.4s, v<input_5>.4s, v<rotated_9>.4s
    zip1 v<zip1_12>.4s, v<add_3>.4s, v<sub_4>.4s
    zip2 v<zip2_13>.4s, v<add_3>.4s, v<sub_4>.4s
    zip1 v<zip1_14>.4s, v<add_10>.4s, v<sub_11>.4s
    zip2 v<zip2_15>.4s, v<add_10>.4s, v<sub_11>.4s
    zip1 v<zip1_16>.2d, v<zip1_12>.2d, v<zip1_14>.2d
    zip2 v<zip2_17>.2d, v<zip1_12>.2d, v<zip1_14>.2d
    zip1 v<zip1_18>.2d, v<zip2_13>.2d, v<zip2_15>.2d
    zip2 v<zip2_19>.2d, v<zip2_13>.2d, v<zip2_15>.2d
    str q<zip1_16>, [x6, #48] // @slothy:writes=[ntt_x6_48]
    str q<zip2_17>, [x6, #176] // @slothy:writes=[ntt_x6_176]
    str q<zip1_18>, [x6, #112] // @slothy:writes=[ntt_x6_112]
    str q<zip2_19>, [x6, #240] // @slothy:writes=[ntt_x6_240]
slothy_zone65_end:
    ret
.Lwntt_ring_scatter_5:

    // Start the inverse transform directly from the transposed point products.
slothy_zone66_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    ldr q<input_3>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_4>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6] // @slothy:writes=[ntt_x6_0]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #128] // @slothy:writes=[ntt_x6_128]
    ldr q<input_9>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    ldr q<input_10>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_11>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    ldr q<input_12>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    zip1 v<zip1_13>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_14>.4s, v<input_11>.4s, v<input_12>.4s
    zip1 v<zip1_15>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    zip2 v<zip2_16>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    sub v<sub_17>.4s, v<zip1_15>.4s, v<zip2_16>.4s
    str q<sub_17>, [x6, #64] // @slothy:writes=[ntt_x6_64]
    ldr q<input_18>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<input_19>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_20>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    sub v<sub_21>.4s, v31.4s, v<input_1>.4s
    zip2 v<zip2_22>.4s, v<input_18>.4s, v<input_19>.4s
    zip2 v<zip2_23>.4s, v<input_20>.4s, v<sub_21>.4s
    zip1 v<zip1_24>.2d, v<zip2_22>.2d, v<zip2_23>.2d
    zip2 v<zip2_25>.2d, v<zip2_22>.2d, v<zip2_23>.2d
    sub v<sub_26>.4s, v<zip1_24>.4s, v<zip2_25>.4s
    str q<sub_26>, [x6, #192] // @slothy:writes=[ntt_x6_192]
slothy_zone66_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone67_begin:
    ldr q<input_1>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_2>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    ldr q<input_3>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_4>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #144] // @slothy:writes=[ntt_x6_144]
    ldr q<input_9>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    ldr q<input_10>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_11>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    ldr q<input_12>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    zip1 v<zip1_13>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_14>.4s, v<input_11>.4s, v<input_12>.4s
    zip1 v<zip1_15>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    zip2 v<zip2_16>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    sub v<sub_17>.4s, v<zip1_15>.4s, v<zip2_16>.4s
    str q<sub_17>, [x6, #80] // @slothy:writes=[ntt_x6_80]
    ldr q<input_18>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    sub v<sub_19>.4s, v31.4s, v<input_18>.4s
    ldr q<input_20>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    sub v<sub_21>.4s, v31.4s, v<input_20>.4s
    ldr q<input_22>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    sub v<sub_23>.4s, v31.4s, v<input_22>.4s
    sub v<sub_24>.4s, v31.4s, v<input_1>.4s
    zip2 v<zip2_25>.4s, v<sub_19>.4s, v<sub_21>.4s
    zip2 v<zip2_26>.4s, v<sub_23>.4s, v<sub_24>.4s
    zip1 v<zip1_27>.2d, v<zip2_25>.2d, v<zip2_26>.2d
    zip2 v<zip2_28>.2d, v<zip2_25>.2d, v<zip2_26>.2d
    sub v<sub_29>.4s, v<zip1_27>.4s, v<zip2_28>.4s
    str q<sub_29>, [x6, #208] // @slothy:writes=[ntt_x6_208]
slothy_zone67_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone68_begin:
    ldr q<input_1>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_2>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    ldr q<input_3>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_4>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #160] // @slothy:writes=[ntt_x6_160]
    ldr q<input_9>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<input_10>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_11>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    ldr q<input_12>, [x5] // @slothy:reads=[ntt_x5_0]
    sub v<sub_13>.4s, v31.4s, v<input_12>.4s
    zip1 v<zip1_14>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_15>.4s, v<input_11>.4s, v<sub_13>.4s
    zip1 v<zip1_16>.2d, v<zip1_14>.2d, v<zip1_15>.2d
    zip2 v<zip2_17>.2d, v<zip1_14>.2d, v<zip1_15>.2d
    sub v<sub_18>.4s, v<zip1_16>.4s, v<zip2_17>.4s
    str q<sub_18>, [x6, #96] // @slothy:writes=[ntt_x6_96]
    ldr q<input_19>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    sub v<sub_20>.4s, v31.4s, v<input_19>.4s
    ldr q<input_21>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    sub v<sub_22>.4s, v31.4s, v<input_21>.4s
    ldr q<input_23>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    sub v<sub_24>.4s, v31.4s, v<input_23>.4s
    sub v<sub_25>.4s, v31.4s, v<input_1>.4s
    zip2 v<zip2_26>.4s, v<sub_20>.4s, v<sub_22>.4s
    zip2 v<zip2_27>.4s, v<sub_24>.4s, v<sub_25>.4s
    zip1 v<zip1_28>.2d, v<zip2_26>.2d, v<zip2_27>.2d
    zip2 v<zip2_29>.2d, v<zip2_26>.2d, v<zip2_27>.2d
    sub v<sub_30>.4s, v<zip1_28>.4s, v<zip2_29>.4s
    str q<sub_30>, [x6, #224] // @slothy:writes=[ntt_x6_224]
slothy_zone68_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone69_begin:
    ldr q<input_1>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_2>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<input_3>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_4>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #48] // @slothy:writes=[ntt_x6_48]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #176] // @slothy:writes=[ntt_x6_176]
    ldr q<input_9>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    sub v<sub_10>.4s, v31.4s, v<input_9>.4s
    ldr q<input_11>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    sub v<sub_12>.4s, v31.4s, v<input_11>.4s
    ldr q<input_13>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    sub v<sub_14>.4s, v31.4s, v<input_13>.4s
    ldr q<input_15>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    sub v<sub_16>.4s, v31.4s, v<input_15>.4s
    zip1 v<zip1_17>.4s, v<sub_10>.4s, v<sub_12>.4s
    zip1 v<zip1_18>.4s, v<sub_14>.4s, v<sub_16>.4s
    zip1 v<zip1_19>.2d, v<zip1_17>.2d, v<zip1_18>.2d
    zip2 v<zip2_20>.2d, v<zip1_17>.2d, v<zip1_18>.2d
    sub v<sub_21>.4s, v<zip1_19>.4s, v<zip2_20>.4s
    str q<sub_21>, [x6, #112] // @slothy:writes=[ntt_x6_112]
    ldr q<input_22>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    sub v<sub_23>.4s, v31.4s, v<input_22>.4s
    ldr q<input_24>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    sub v<sub_25>.4s, v31.4s, v<input_24>.4s
    ldr q<input_26>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    sub v<sub_27>.4s, v31.4s, v<input_26>.4s
    sub v<sub_28>.4s, v31.4s, v<input_1>.4s
    zip2 v<zip2_29>.4s, v<sub_23>.4s, v<sub_25>.4s
    zip2 v<zip2_30>.4s, v<sub_27>.4s, v<sub_28>.4s
    zip1 v<zip1_31>.2d, v<zip2_29>.2d, v<zip2_30>.2d
    zip2 v<zip2_32>.2d, v<zip2_29>.2d, v<zip2_30>.2d
    sub v<sub_33>.4s, v<zip1_31>.4s, v<zip2_32>.4s
    str q<sub_33>, [x6, #240] // @slothy:writes=[ntt_x6_240]
slothy_zone69_end:
    ret
.Lwntt_ring_gather_6:
    add x7, x5, #64
    add x8, x5, #192

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone70_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<rotated_input_2>, [x7, #40] // @slothy:reads=[ntt_x7_32,ntt_x7_48]
    sub v<sub_3>.4s, v<input_1>.4s, v<rotated_input_2>.4s
    add v<add_4>.4s, v<input_1>.4s, v<rotated_input_2>.4s
    ldr q<input_5>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    ldr q<rotated_input_6>, [x8, #8] // @slothy:reads=[ntt_x8_0,ntt_x8_16]
    sub v<sub_7>.4s, v<input_5>.4s, v<rotated_input_6>.4s
    add v<add_8>.4s, v<input_5>.4s, v<rotated_input_6>.4s
    zip1 v<zip1_9>.4s, v<sub_3>.4s, v<add_4>.4s
    zip2 v<zip2_10>.4s, v<sub_3>.4s, v<add_4>.4s
    zip1 v<zip1_11>.4s, v<sub_7>.4s, v<add_8>.4s
    zip2 v<zip2_12>.4s, v<sub_7>.4s, v<add_8>.4s
    zip1 v<zip1_13>.2d, v<zip1_9>.2d, v<zip1_11>.2d
    zip2 v<zip2_14>.2d, v<zip1_9>.2d, v<zip1_11>.2d
    zip1 v<zip1_15>.2d, v<zip2_10>.2d, v<zip2_12>.2d
    zip2 v<zip2_16>.2d, v<zip2_10>.2d, v<zip2_12>.2d
    str q<zip1_13>, [x6] // @slothy:writes=[ntt_x6_0]
    str q<zip2_14>, [x6, #128] // @slothy:writes=[ntt_x6_128]
    str q<zip1_15>, [x6, #64] // @slothy:writes=[ntt_x6_64]
    str q<zip2_16>, [x6, #192] // @slothy:writes=[ntt_x6_192]
slothy_zone70_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone71_begin:
    ldr q<input_1>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_2>, [x7, #48] // @slothy:reads=[ntt_x7_48]
    ldr q<input_3>, [x7] // @slothy:reads=[ntt_x7_0]
    sub v<sub_4>.4s, v31.4s, v<input_2>.4s
    ext v<rotated_5>.16b, v<sub_4>.16b, v<input_3>.16b, #8
    add v<add_6>.4s, v<input_1>.4s, v<rotated_5>.4s
    sub v<sub_7>.4s, v<input_1>.4s, v<rotated_5>.4s
    ldr q<input_8>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    ldr q<rotated_input_9>, [x8, #24] // @slothy:reads=[ntt_x8_16,ntt_x8_32]
    sub v<sub_10>.4s, v<input_8>.4s, v<rotated_input_9>.4s
    add v<add_11>.4s, v<input_8>.4s, v<rotated_input_9>.4s
    zip1 v<zip1_12>.4s, v<add_6>.4s, v<sub_7>.4s
    zip2 v<zip2_13>.4s, v<add_6>.4s, v<sub_7>.4s
    zip1 v<zip1_14>.4s, v<sub_10>.4s, v<add_11>.4s
    zip2 v<zip2_15>.4s, v<sub_10>.4s, v<add_11>.4s
    zip1 v<zip1_16>.2d, v<zip1_12>.2d, v<zip1_14>.2d
    zip2 v<zip2_17>.2d, v<zip1_12>.2d, v<zip1_14>.2d
    zip1 v<zip1_18>.2d, v<zip2_13>.2d, v<zip2_15>.2d
    zip2 v<zip2_19>.2d, v<zip2_13>.2d, v<zip2_15>.2d
    str q<zip1_16>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    str q<zip2_17>, [x6, #160] // @slothy:writes=[ntt_x6_160]
    str q<zip1_18>, [x6, #96] // @slothy:writes=[ntt_x6_96]
    str q<zip2_19>, [x6, #224] // @slothy:writes=[ntt_x6_224]
slothy_zone71_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone72_begin:
    ldr q<input_1>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<rotated_input_2>, [x7, #8] // @slothy:reads=[ntt_x7_0,ntt_x7_16]
    add v<add_3>.4s, v<input_1>.4s, v<rotated_input_2>.4s
    sub v<sub_4>.4s, v<input_1>.4s, v<rotated_input_2>.4s
    ldr q<input_5>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    ldr q<rotated_input_6>, [x8, #40] // @slothy:reads=[ntt_x8_32,ntt_x8_48]
    sub v<sub_7>.4s, v<input_5>.4s, v<rotated_input_6>.4s
    add v<add_8>.4s, v<input_5>.4s, v<rotated_input_6>.4s
    zip1 v<zip1_9>.4s, v<add_3>.4s, v<sub_4>.4s
    zip2 v<zip2_10>.4s, v<add_3>.4s, v<sub_4>.4s
    zip1 v<zip1_11>.4s, v<sub_7>.4s, v<add_8>.4s
    zip2 v<zip2_12>.4s, v<sub_7>.4s, v<add_8>.4s
    zip1 v<zip1_13>.2d, v<zip1_9>.2d, v<zip1_11>.2d
    zip2 v<zip2_14>.2d, v<zip1_9>.2d, v<zip1_11>.2d
    zip1 v<zip1_15>.2d, v<zip2_10>.2d, v<zip2_12>.2d
    zip2 v<zip2_16>.2d, v<zip2_10>.2d, v<zip2_12>.2d
    str q<zip1_13>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    str q<zip2_14>, [x6, #144] // @slothy:writes=[ntt_x6_144]
    str q<zip1_15>, [x6, #80] // @slothy:writes=[ntt_x6_80]
    str q<zip2_16>, [x6, #208] // @slothy:writes=[ntt_x6_208]
slothy_zone72_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone73_begin:
    ldr q<input_1>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<rotated_input_2>, [x7, #24] // @slothy:reads=[ntt_x7_16,ntt_x7_32]
    add v<add_3>.4s, v<input_1>.4s, v<rotated_input_2>.4s
    sub v<sub_4>.4s, v<input_1>.4s, v<rotated_input_2>.4s
    ldr q<input_5>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<input_6>, [x8, #48] // @slothy:reads=[ntt_x8_48]
    ldr q<input_7>, [x8] // @slothy:reads=[ntt_x8_0]
    sub v<sub_8>.4s, v31.4s, v<input_6>.4s
    ext v<rotated_9>.16b, v<sub_8>.16b, v<input_7>.16b, #8
    add v<add_10>.4s, v<input_5>.4s, v<rotated_9>.4s
    sub v<sub_11>.4s, v<input_5>.4s, v<rotated_9>.4s
    zip1 v<zip1_12>.4s, v<add_3>.4s, v<sub_4>.4s
    zip2 v<zip2_13>.4s, v<add_3>.4s, v<sub_4>.4s
    zip1 v<zip1_14>.4s, v<add_10>.4s, v<sub_11>.4s
    zip2 v<zip2_15>.4s, v<add_10>.4s, v<sub_11>.4s
    zip1 v<zip1_16>.2d, v<zip1_12>.2d, v<zip1_14>.2d
    zip2 v<zip2_17>.2d, v<zip1_12>.2d, v<zip1_14>.2d
    zip1 v<zip1_18>.2d, v<zip2_13>.2d, v<zip2_15>.2d
    zip2 v<zip2_19>.2d, v<zip2_13>.2d, v<zip2_15>.2d
    str q<zip1_16>, [x6, #48] // @slothy:writes=[ntt_x6_48]
    str q<zip2_17>, [x6, #176] // @slothy:writes=[ntt_x6_176]
    str q<zip1_18>, [x6, #112] // @slothy:writes=[ntt_x6_112]
    str q<zip2_19>, [x6, #240] // @slothy:writes=[ntt_x6_240]
slothy_zone73_end:
    ret
.Lwntt_ring_scatter_6:

    // Start the inverse transform directly from the transposed point products.
slothy_zone74_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    ldr q<input_3>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_4>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6] // @slothy:writes=[ntt_x6_0]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #128] // @slothy:writes=[ntt_x6_128]
    ldr q<input_9>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_10>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    ldr q<input_11>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_12>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    zip1 v<zip1_13>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_14>.4s, v<input_11>.4s, v<input_12>.4s
    zip1 v<zip1_15>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    zip2 v<zip2_16>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    sub v<sub_17>.4s, v<zip1_15>.4s, v<zip2_16>.4s
    str q<sub_17>, [x6, #64] // @slothy:writes=[ntt_x6_64]
    ldr q<input_18>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_19>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    sub v<sub_20>.4s, v31.4s, v<input_1>.4s
    sub v<sub_21>.4s, v31.4s, v<input_2>.4s
    zip2 v<zip2_22>.4s, v<input_18>.4s, v<input_19>.4s
    zip2 v<zip2_23>.4s, v<sub_20>.4s, v<sub_21>.4s
    zip1 v<zip1_24>.2d, v<zip2_22>.2d, v<zip2_23>.2d
    zip2 v<zip2_25>.2d, v<zip2_22>.2d, v<zip2_23>.2d
    sub v<sub_26>.4s, v<zip1_24>.4s, v<zip2_25>.4s
    str q<sub_26>, [x6, #192] // @slothy:writes=[ntt_x6_192]
slothy_zone74_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone75_begin:
    ldr q<input_1>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_2>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    ldr q<input_3>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_4>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #144] // @slothy:writes=[ntt_x6_144]
    ldr q<input_9>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_10>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    ldr q<input_11>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_12>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    zip1 v<zip1_13>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_14>.4s, v<input_11>.4s, v<input_12>.4s
    zip1 v<zip1_15>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    zip2 v<zip2_16>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    sub v<sub_17>.4s, v<zip1_15>.4s, v<zip2_16>.4s
    str q<sub_17>, [x6, #80] // @slothy:writes=[ntt_x6_80]
    ldr q<input_18>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    sub v<sub_19>.4s, v31.4s, v<input_18>.4s
    ldr q<input_20>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    sub v<sub_21>.4s, v31.4s, v<input_20>.4s
    sub v<sub_22>.4s, v31.4s, v<input_1>.4s
    sub v<sub_23>.4s, v31.4s, v<input_2>.4s
    zip2 v<zip2_24>.4s, v<sub_19>.4s, v<sub_21>.4s
    zip2 v<zip2_25>.4s, v<sub_22>.4s, v<sub_23>.4s
    zip1 v<zip1_26>.2d, v<zip2_24>.2d, v<zip2_25>.2d
    zip2 v<zip2_27>.2d, v<zip2_24>.2d, v<zip2_25>.2d
    sub v<sub_28>.4s, v<zip1_26>.4s, v<zip2_27>.4s
    str q<sub_28>, [x6, #208] // @slothy:writes=[ntt_x6_208]
slothy_zone75_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone76_begin:
    ldr q<input_1>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_2>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    ldr q<input_3>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_4>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #160] // @slothy:writes=[ntt_x6_160]
    ldr q<input_9>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_10>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    ldr q<input_11>, [x5] // @slothy:reads=[ntt_x5_0]
    sub v<sub_12>.4s, v31.4s, v<input_11>.4s
    ldr q<input_13>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    sub v<sub_14>.4s, v31.4s, v<input_13>.4s
    zip1 v<zip1_15>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_16>.4s, v<sub_12>.4s, v<sub_14>.4s
    zip1 v<zip1_17>.2d, v<zip1_15>.2d, v<zip1_16>.2d
    zip2 v<zip2_18>.2d, v<zip1_15>.2d, v<zip1_16>.2d
    sub v<sub_19>.4s, v<zip1_17>.4s, v<zip2_18>.4s
    str q<sub_19>, [x6, #96] // @slothy:writes=[ntt_x6_96]
    ldr q<input_20>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    sub v<sub_21>.4s, v31.4s, v<input_20>.4s
    ldr q<input_22>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    sub v<sub_23>.4s, v31.4s, v<input_22>.4s
    sub v<sub_24>.4s, v31.4s, v<input_1>.4s
    sub v<sub_25>.4s, v31.4s, v<input_2>.4s
    zip2 v<zip2_26>.4s, v<sub_21>.4s, v<sub_23>.4s
    zip2 v<zip2_27>.4s, v<sub_24>.4s, v<sub_25>.4s
    zip1 v<zip1_28>.2d, v<zip2_26>.2d, v<zip2_27>.2d
    zip2 v<zip2_29>.2d, v<zip2_26>.2d, v<zip2_27>.2d
    sub v<sub_30>.4s, v<zip1_28>.4s, v<zip2_29>.4s
    str q<sub_30>, [x6, #224] // @slothy:writes=[ntt_x6_224]
slothy_zone76_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone77_begin:
    ldr q<input_1>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_2>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<input_3>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_4>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #48] // @slothy:writes=[ntt_x6_48]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #176] // @slothy:writes=[ntt_x6_176]
    ldr q<input_9>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    sub v<sub_10>.4s, v31.4s, v<input_9>.4s
    ldr q<input_11>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    sub v<sub_12>.4s, v31.4s, v<input_11>.4s
    ldr q<input_13>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    sub v<sub_14>.4s, v31.4s, v<input_13>.4s
    ldr q<input_15>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    sub v<sub_16>.4s, v31.4s, v<input_15>.4s
    zip1 v<zip1_17>.4s, v<sub_10>.4s, v<sub_12>.4s
    zip1 v<zip1_18>.4s, v<sub_14>.4s, v<sub_16>.4s
    zip1 v<zip1_19>.2d, v<zip1_17>.2d, v<zip1_18>.2d
    zip2 v<zip2_20>.2d, v<zip1_17>.2d, v<zip1_18>.2d
    sub v<sub_21>.4s, v<zip1_19>.4s, v<zip2_20>.4s
    str q<sub_21>, [x6, #112] // @slothy:writes=[ntt_x6_112]
    ldr q<input_22>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    sub v<sub_23>.4s, v31.4s, v<input_22>.4s
    ldr q<input_24>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    sub v<sub_25>.4s, v31.4s, v<input_24>.4s
    sub v<sub_26>.4s, v31.4s, v<input_1>.4s
    sub v<sub_27>.4s, v31.4s, v<input_2>.4s
    zip2 v<zip2_28>.4s, v<sub_23>.4s, v<sub_25>.4s
    zip2 v<zip2_29>.4s, v<sub_26>.4s, v<sub_27>.4s
    zip1 v<zip1_30>.2d, v<zip2_28>.2d, v<zip2_29>.2d
    zip2 v<zip2_31>.2d, v<zip2_28>.2d, v<zip2_29>.2d
    sub v<sub_32>.4s, v<zip1_30>.4s, v<zip2_31>.4s
    str q<sub_32>, [x6, #240] // @slothy:writes=[ntt_x6_240]
slothy_zone77_end:
    ret
.Lwntt_ring_gather_7:
    add x7, x5, #64
    add x8, x5, #192

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone78_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<rotated_input_2>, [x7, #36] // @slothy:reads=[ntt_x7_32,ntt_x7_48]
    sub v<sub_3>.4s, v<input_1>.4s, v<rotated_input_2>.4s
    add v<add_4>.4s, v<input_1>.4s, v<rotated_input_2>.4s
    ldr q<input_5>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    ldr q<rotated_input_6>, [x8, #4] // @slothy:reads=[ntt_x8_0,ntt_x8_16]
    sub v<sub_7>.4s, v<input_5>.4s, v<rotated_input_6>.4s
    add v<add_8>.4s, v<input_5>.4s, v<rotated_input_6>.4s
    zip1 v<zip1_9>.4s, v<sub_3>.4s, v<add_4>.4s
    zip2 v<zip2_10>.4s, v<sub_3>.4s, v<add_4>.4s
    zip1 v<zip1_11>.4s, v<sub_7>.4s, v<add_8>.4s
    zip2 v<zip2_12>.4s, v<sub_7>.4s, v<add_8>.4s
    zip1 v<zip1_13>.2d, v<zip1_9>.2d, v<zip1_11>.2d
    zip2 v<zip2_14>.2d, v<zip1_9>.2d, v<zip1_11>.2d
    zip1 v<zip1_15>.2d, v<zip2_10>.2d, v<zip2_12>.2d
    zip2 v<zip2_16>.2d, v<zip2_10>.2d, v<zip2_12>.2d
    str q<zip1_13>, [x6] // @slothy:writes=[ntt_x6_0]
    str q<zip2_14>, [x6, #128] // @slothy:writes=[ntt_x6_128]
    str q<zip1_15>, [x6, #64] // @slothy:writes=[ntt_x6_64]
    str q<zip2_16>, [x6, #192] // @slothy:writes=[ntt_x6_192]
slothy_zone78_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone79_begin:
    ldr q<input_1>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_2>, [x7, #48] // @slothy:reads=[ntt_x7_48]
    ldr q<input_3>, [x7] // @slothy:reads=[ntt_x7_0]
    sub v<sub_4>.4s, v31.4s, v<input_2>.4s
    ext v<rotated_5>.16b, v<sub_4>.16b, v<input_3>.16b, #4
    add v<add_6>.4s, v<input_1>.4s, v<rotated_5>.4s
    sub v<sub_7>.4s, v<input_1>.4s, v<rotated_5>.4s
    ldr q<input_8>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    ldr q<rotated_input_9>, [x8, #20] // @slothy:reads=[ntt_x8_16,ntt_x8_32]
    sub v<sub_10>.4s, v<input_8>.4s, v<rotated_input_9>.4s
    add v<add_11>.4s, v<input_8>.4s, v<rotated_input_9>.4s
    zip1 v<zip1_12>.4s, v<add_6>.4s, v<sub_7>.4s
    zip2 v<zip2_13>.4s, v<add_6>.4s, v<sub_7>.4s
    zip1 v<zip1_14>.4s, v<sub_10>.4s, v<add_11>.4s
    zip2 v<zip2_15>.4s, v<sub_10>.4s, v<add_11>.4s
    zip1 v<zip1_16>.2d, v<zip1_12>.2d, v<zip1_14>.2d
    zip2 v<zip2_17>.2d, v<zip1_12>.2d, v<zip1_14>.2d
    zip1 v<zip1_18>.2d, v<zip2_13>.2d, v<zip2_15>.2d
    zip2 v<zip2_19>.2d, v<zip2_13>.2d, v<zip2_15>.2d
    str q<zip1_16>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    str q<zip2_17>, [x6, #160] // @slothy:writes=[ntt_x6_160]
    str q<zip1_18>, [x6, #96] // @slothy:writes=[ntt_x6_96]
    str q<zip2_19>, [x6, #224] // @slothy:writes=[ntt_x6_224]
slothy_zone79_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone80_begin:
    ldr q<input_1>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<rotated_input_2>, [x7, #4] // @slothy:reads=[ntt_x7_0,ntt_x7_16]
    add v<add_3>.4s, v<input_1>.4s, v<rotated_input_2>.4s
    sub v<sub_4>.4s, v<input_1>.4s, v<rotated_input_2>.4s
    ldr q<input_5>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    ldr q<rotated_input_6>, [x8, #36] // @slothy:reads=[ntt_x8_32,ntt_x8_48]
    sub v<sub_7>.4s, v<input_5>.4s, v<rotated_input_6>.4s
    add v<add_8>.4s, v<input_5>.4s, v<rotated_input_6>.4s
    zip1 v<zip1_9>.4s, v<add_3>.4s, v<sub_4>.4s
    zip2 v<zip2_10>.4s, v<add_3>.4s, v<sub_4>.4s
    zip1 v<zip1_11>.4s, v<sub_7>.4s, v<add_8>.4s
    zip2 v<zip2_12>.4s, v<sub_7>.4s, v<add_8>.4s
    zip1 v<zip1_13>.2d, v<zip1_9>.2d, v<zip1_11>.2d
    zip2 v<zip2_14>.2d, v<zip1_9>.2d, v<zip1_11>.2d
    zip1 v<zip1_15>.2d, v<zip2_10>.2d, v<zip2_12>.2d
    zip2 v<zip2_16>.2d, v<zip2_10>.2d, v<zip2_12>.2d
    str q<zip1_13>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    str q<zip2_14>, [x6, #144] // @slothy:writes=[ntt_x6_144]
    str q<zip1_15>, [x6, #80] // @slothy:writes=[ntt_x6_80]
    str q<zip2_16>, [x6, #208] // @slothy:writes=[ntt_x6_208]
slothy_zone80_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone81_begin:
    ldr q<input_1>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<rotated_input_2>, [x7, #20] // @slothy:reads=[ntt_x7_16,ntt_x7_32]
    add v<add_3>.4s, v<input_1>.4s, v<rotated_input_2>.4s
    sub v<sub_4>.4s, v<input_1>.4s, v<rotated_input_2>.4s
    ldr q<input_5>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<input_6>, [x8, #48] // @slothy:reads=[ntt_x8_48]
    ldr q<input_7>, [x8] // @slothy:reads=[ntt_x8_0]
    sub v<sub_8>.4s, v31.4s, v<input_6>.4s
    ext v<rotated_9>.16b, v<sub_8>.16b, v<input_7>.16b, #4
    add v<add_10>.4s, v<input_5>.4s, v<rotated_9>.4s
    sub v<sub_11>.4s, v<input_5>.4s, v<rotated_9>.4s
    zip1 v<zip1_12>.4s, v<add_3>.4s, v<sub_4>.4s
    zip2 v<zip2_13>.4s, v<add_3>.4s, v<sub_4>.4s
    zip1 v<zip1_14>.4s, v<add_10>.4s, v<sub_11>.4s
    zip2 v<zip2_15>.4s, v<add_10>.4s, v<sub_11>.4s
    zip1 v<zip1_16>.2d, v<zip1_12>.2d, v<zip1_14>.2d
    zip2 v<zip2_17>.2d, v<zip1_12>.2d, v<zip1_14>.2d
    zip1 v<zip1_18>.2d, v<zip2_13>.2d, v<zip2_15>.2d
    zip2 v<zip2_19>.2d, v<zip2_13>.2d, v<zip2_15>.2d
    str q<zip1_16>, [x6, #48] // @slothy:writes=[ntt_x6_48]
    str q<zip2_17>, [x6, #176] // @slothy:writes=[ntt_x6_176]
    str q<zip1_18>, [x6, #112] // @slothy:writes=[ntt_x6_112]
    str q<zip2_19>, [x6, #240] // @slothy:writes=[ntt_x6_240]
slothy_zone81_end:
    ret
.Lwntt_ring_scatter_7:

    // Start the inverse transform directly from the transposed point products.
slothy_zone82_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    ldr q<input_3>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_4>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6] // @slothy:writes=[ntt_x6_0]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #128] // @slothy:writes=[ntt_x6_128]
    ldr q<input_9>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    ldr q<input_10>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_11>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    ldr q<input_12>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    zip1 v<zip1_13>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_14>.4s, v<input_11>.4s, v<input_12>.4s
    zip1 v<zip1_15>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    zip2 v<zip2_16>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    sub v<sub_17>.4s, v<zip1_15>.4s, v<zip2_16>.4s
    str q<sub_17>, [x6, #64] // @slothy:writes=[ntt_x6_64]
    ldr q<input_18>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    sub v<sub_19>.4s, v31.4s, v<input_1>.4s
    sub v<sub_20>.4s, v31.4s, v<input_2>.4s
    sub v<sub_21>.4s, v31.4s, v<input_3>.4s
    zip2 v<zip2_22>.4s, v<input_18>.4s, v<sub_19>.4s
    zip2 v<zip2_23>.4s, v<sub_20>.4s, v<sub_21>.4s
    zip1 v<zip1_24>.2d, v<zip2_22>.2d, v<zip2_23>.2d
    zip2 v<zip2_25>.2d, v<zip2_22>.2d, v<zip2_23>.2d
    sub v<sub_26>.4s, v<zip1_24>.4s, v<zip2_25>.4s
    str q<sub_26>, [x6, #192] // @slothy:writes=[ntt_x6_192]
slothy_zone82_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone83_begin:
    ldr q<input_1>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_2>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    ldr q<input_3>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_4>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #144] // @slothy:writes=[ntt_x6_144]
    ldr q<input_9>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    ldr q<input_10>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_11>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<input_12>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    zip1 v<zip1_13>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_14>.4s, v<input_11>.4s, v<input_12>.4s
    zip1 v<zip1_15>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    zip2 v<zip2_16>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    sub v<sub_17>.4s, v<zip1_15>.4s, v<zip2_16>.4s
    str q<sub_17>, [x6, #80] // @slothy:writes=[ntt_x6_80]
    ldr q<input_18>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    sub v<sub_19>.4s, v31.4s, v<input_18>.4s
    sub v<sub_20>.4s, v31.4s, v<input_1>.4s
    sub v<sub_21>.4s, v31.4s, v<input_2>.4s
    sub v<sub_22>.4s, v31.4s, v<input_3>.4s
    zip2 v<zip2_23>.4s, v<sub_19>.4s, v<sub_20>.4s
    zip2 v<zip2_24>.4s, v<sub_21>.4s, v<sub_22>.4s
    zip1 v<zip1_25>.2d, v<zip2_23>.2d, v<zip2_24>.2d
    zip2 v<zip2_26>.2d, v<zip2_23>.2d, v<zip2_24>.2d
    sub v<sub_27>.4s, v<zip1_25>.4s, v<zip2_26>.4s
    str q<sub_27>, [x6, #208] // @slothy:writes=[ntt_x6_208]
slothy_zone83_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone84_begin:
    ldr q<input_1>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_2>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    ldr q<input_3>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_4>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #160] // @slothy:writes=[ntt_x6_160]
    ldr q<input_9>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    ldr q<input_10>, [x5] // @slothy:reads=[ntt_x5_0]
    sub v<sub_11>.4s, v31.4s, v<input_10>.4s
    ldr q<input_12>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    sub v<sub_13>.4s, v31.4s, v<input_12>.4s
    ldr q<input_14>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    sub v<sub_15>.4s, v31.4s, v<input_14>.4s
    zip1 v<zip1_16>.4s, v<input_9>.4s, v<sub_11>.4s
    zip1 v<zip1_17>.4s, v<sub_13>.4s, v<sub_15>.4s
    zip1 v<zip1_18>.2d, v<zip1_16>.2d, v<zip1_17>.2d
    zip2 v<zip2_19>.2d, v<zip1_16>.2d, v<zip1_17>.2d
    sub v<sub_20>.4s, v<zip1_18>.4s, v<zip2_19>.4s
    str q<sub_20>, [x6, #96] // @slothy:writes=[ntt_x6_96]
    ldr q<input_21>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    sub v<sub_22>.4s, v31.4s, v<input_21>.4s
    sub v<sub_23>.4s, v31.4s, v<input_1>.4s
    sub v<sub_24>.4s, v31.4s, v<input_2>.4s
    sub v<sub_25>.4s, v31.4s, v<input_3>.4s
    zip2 v<zip2_26>.4s, v<sub_22>.4s, v<sub_23>.4s
    zip2 v<zip2_27>.4s, v<sub_24>.4s, v<sub_25>.4s
    zip1 v<zip1_28>.2d, v<zip2_26>.2d, v<zip2_27>.2d
    zip2 v<zip2_29>.2d, v<zip2_26>.2d, v<zip2_27>.2d
    sub v<sub_30>.4s, v<zip1_28>.4s, v<zip2_29>.4s
    str q<sub_30>, [x6, #224] // @slothy:writes=[ntt_x6_224]
slothy_zone84_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone85_begin:
    ldr q<input_1>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_2>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<input_3>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_4>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #48] // @slothy:writes=[ntt_x6_48]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #176] // @slothy:writes=[ntt_x6_176]
    ldr q<input_9>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    sub v<sub_10>.4s, v31.4s, v<input_9>.4s
    ldr q<input_11>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    sub v<sub_12>.4s, v31.4s, v<input_11>.4s
    ldr q<input_13>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    sub v<sub_14>.4s, v31.4s, v<input_13>.4s
    ldr q<input_15>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    sub v<sub_16>.4s, v31.4s, v<input_15>.4s
    zip1 v<zip1_17>.4s, v<sub_10>.4s, v<sub_12>.4s
    zip1 v<zip1_18>.4s, v<sub_14>.4s, v<sub_16>.4s
    zip1 v<zip1_19>.2d, v<zip1_17>.2d, v<zip1_18>.2d
    zip2 v<zip2_20>.2d, v<zip1_17>.2d, v<zip1_18>.2d
    sub v<sub_21>.4s, v<zip1_19>.4s, v<zip2_20>.4s
    str q<sub_21>, [x6, #112] // @slothy:writes=[ntt_x6_112]
    ldr q<input_22>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    sub v<sub_23>.4s, v31.4s, v<input_22>.4s
    sub v<sub_24>.4s, v31.4s, v<input_1>.4s
    sub v<sub_25>.4s, v31.4s, v<input_2>.4s
    sub v<sub_26>.4s, v31.4s, v<input_3>.4s
    zip2 v<zip2_27>.4s, v<sub_23>.4s, v<sub_24>.4s
    zip2 v<zip2_28>.4s, v<sub_25>.4s, v<sub_26>.4s
    zip1 v<zip1_29>.2d, v<zip2_27>.2d, v<zip2_28>.2d
    zip2 v<zip2_30>.2d, v<zip2_27>.2d, v<zip2_28>.2d
    sub v<sub_31>.4s, v<zip1_29>.4s, v<zip2_30>.4s
    str q<sub_31>, [x6, #240] // @slothy:writes=[ntt_x6_240]
slothy_zone85_end:
    ret
.Lwntt_ring_leaf:

    // Store the diagonal product in its own half of the result buffer.
slothy_zone86_begin:
    ldp q<load_lo_1>, q<load_hi_2>, [x5, #0] // @slothy:reads=[ntt_x5_0,ntt_x5_16]
    ldp q<load_lo_3>, q<load_hi_4>, [x5, #32] // @slothy:reads=[ntt_x5_32,ntt_x5_48]
    ldp q<load_lo_5>, q<load_hi_6>, [x5, #64] // @slothy:reads=[ntt_x5_64,ntt_x5_80]
    ldp q<load_lo_7>, q<load_hi_8>, [x5, #96] // @slothy:reads=[ntt_x5_96,ntt_x5_112]
    ldp q<load_lo_9>, q<load_hi_10>, [x6, #0] // @slothy:reads=[ntt_x6_0,ntt_x6_16]
    ldp q<load_lo_11>, q<load_hi_12>, [x6, #32] // @slothy:reads=[ntt_x6_32,ntt_x6_48]
    ldp q<load_lo_13>, q<load_hi_14>, [x6, #64] // @slothy:reads=[ntt_x6_64,ntt_x6_80]
    ldp q<load_lo_15>, q<load_hi_16>, [x6, #96] // @slothy:reads=[ntt_x6_96,ntt_x6_112]
    mul v<mul_17>.4s, v<load_lo_1>.4s, v<load_lo_9>.4s
    mul v<mul_18>.4s, v<load_hi_2>.4s, v<load_hi_10>.4s
    sub v<sub_19>.4s, v<mul_17>.4s, v<mul_18>.4s
    add v<add_20>.4s, v<mul_17>.4s, v<mul_18>.4s
    sub v<sub_21>.4s, v<load_lo_1>.4s, v<load_hi_2>.4s
    sub v<sub_22>.4s, v<load_lo_9>.4s, v<load_hi_10>.4s
    mls v<add_20>.4s, v<sub_21>.4s, v<sub_22>.4s
    mul v<mul_23>.4s, v<load_lo_3>.4s, v<load_lo_11>.4s
    mul v<mul_24>.4s, v<load_hi_4>.4s, v<load_hi_12>.4s
    sub v<sub_25>.4s, v<mul_23>.4s, v<mul_24>.4s
    add v<add_26>.4s, v<mul_23>.4s, v<mul_24>.4s
    sub v<sub_27>.4s, v<load_lo_3>.4s, v<load_hi_4>.4s
    sub v<sub_28>.4s, v<load_lo_11>.4s, v<load_hi_12>.4s
    mls v<add_26>.4s, v<sub_27>.4s, v<sub_28>.4s
    add v<add_29>.4s, v<load_lo_1>.4s, v<load_lo_3>.4s
    add v<add_30>.4s, v<load_hi_2>.4s, v<load_hi_4>.4s
    add v<add_31>.4s, v<load_lo_9>.4s, v<load_lo_11>.4s
    add v<add_32>.4s, v<load_hi_10>.4s, v<load_hi_12>.4s
    mul v<mul_33>.4s, v<add_29>.4s, v<add_31>.4s
    mul v<mul_34>.4s, v<add_30>.4s, v<add_32>.4s
    sub v<sub_35>.4s, v<mul_33>.4s, v<mul_34>.4s
    add v<add_36>.4s, v<mul_33>.4s, v<mul_34>.4s
    sub v<sub_37>.4s, v<add_29>.4s, v<add_30>.4s
    sub v<sub_38>.4s, v<add_31>.4s, v<add_32>.4s
    mls v<add_36>.4s, v<sub_37>.4s, v<sub_38>.4s
    sub v<sub_39>.4s, v<sub_19>.4s, v<add_26>.4s
    sub v<sub_40>.4s, v<sub_35>.4s, v<sub_19>.4s
    sub v<sub_41>.4s, v<sub_40>.4s, v<sub_25>.4s
    add v<add_42>.4s, v<add_20>.4s, v<sub_25>.4s
    sub v<sub_43>.4s, v<add_36>.4s, v<add_20>.4s
    sub v<sub_44>.4s, v<sub_43>.4s, v<add_26>.4s
    mul v<mul_45>.4s, v<load_lo_5>.4s, v<load_lo_13>.4s
    mul v<mul_46>.4s, v<load_hi_6>.4s, v<load_hi_14>.4s
    sub v<sub_47>.4s, v<mul_45>.4s, v<mul_46>.4s
    add v<add_48>.4s, v<mul_45>.4s, v<mul_46>.4s
    sub v<sub_49>.4s, v<load_lo_5>.4s, v<load_hi_6>.4s
    sub v<sub_50>.4s, v<load_lo_13>.4s, v<load_hi_14>.4s
    mls v<add_48>.4s, v<sub_49>.4s, v<sub_50>.4s
    mul v<mul_51>.4s, v<load_lo_7>.4s, v<load_lo_15>.4s
    mul v<mul_52>.4s, v<load_hi_8>.4s, v<load_hi_16>.4s
    sub v<sub_53>.4s, v<mul_51>.4s, v<mul_52>.4s
    add v<add_54>.4s, v<mul_51>.4s, v<mul_52>.4s
    sub v<sub_55>.4s, v<load_lo_7>.4s, v<load_hi_8>.4s
    sub v<sub_56>.4s, v<load_lo_15>.4s, v<load_hi_16>.4s
    mls v<add_54>.4s, v<sub_55>.4s, v<sub_56>.4s
    add v<add_57>.4s, v<load_lo_5>.4s, v<load_lo_7>.4s
    add v<add_58>.4s, v<load_hi_6>.4s, v<load_hi_8>.4s
    add v<add_59>.4s, v<load_lo_13>.4s, v<load_lo_15>.4s
    add v<add_60>.4s, v<load_hi_14>.4s, v<load_hi_16>.4s
    mul v<mul_61>.4s, v<add_57>.4s, v<add_59>.4s
    mul v<mul_62>.4s, v<add_58>.4s, v<add_60>.4s
    sub v<sub_63>.4s, v<mul_61>.4s, v<mul_62>.4s
    add v<add_64>.4s, v<mul_61>.4s, v<mul_62>.4s
    sub v<sub_65>.4s, v<add_57>.4s, v<add_58>.4s
    sub v<sub_66>.4s, v<add_59>.4s, v<add_60>.4s
    mls v<add_64>.4s, v<sub_65>.4s, v<sub_66>.4s
    sub v<sub_67>.4s, v<sub_47>.4s, v<add_54>.4s
    sub v<sub_68>.4s, v<sub_63>.4s, v<sub_47>.4s
    sub v<sub_69>.4s, v<sub_68>.4s, v<sub_53>.4s
    add v<add_70>.4s, v<add_48>.4s, v<sub_53>.4s
    sub v<sub_71>.4s, v<add_64>.4s, v<add_48>.4s
    sub v<sub_72>.4s, v<sub_71>.4s, v<add_54>.4s
    add v<add_73>.4s, v<load_lo_1>.4s, v<load_lo_5>.4s
    add v<add_74>.4s, v<load_hi_2>.4s, v<load_hi_6>.4s
    add v<add_75>.4s, v<load_lo_3>.4s, v<load_lo_7>.4s
    add v<add_76>.4s, v<load_hi_4>.4s, v<load_hi_8>.4s
    add v<add_77>.4s, v<load_lo_9>.4s, v<load_lo_13>.4s
    add v<add_78>.4s, v<load_hi_10>.4s, v<load_hi_14>.4s
    add v<add_79>.4s, v<load_lo_11>.4s, v<load_lo_15>.4s
    add v<add_80>.4s, v<load_hi_12>.4s, v<load_hi_16>.4s
    mul v<mul_81>.4s, v<add_73>.4s, v<add_77>.4s
    mul v<mul_82>.4s, v<add_74>.4s, v<add_78>.4s
    sub v<sub_83>.4s, v<mul_81>.4s, v<mul_82>.4s
    add v<add_84>.4s, v<mul_81>.4s, v<mul_82>.4s
    sub v<sub_85>.4s, v<add_73>.4s, v<add_74>.4s
    sub v<sub_86>.4s, v<add_77>.4s, v<add_78>.4s
    mls v<add_84>.4s, v<sub_85>.4s, v<sub_86>.4s
    mul v<mul_87>.4s, v<add_75>.4s, v<add_79>.4s
    mul v<mul_88>.4s, v<add_76>.4s, v<add_80>.4s
    sub v<sub_89>.4s, v<mul_87>.4s, v<mul_88>.4s
    add v<add_90>.4s, v<mul_87>.4s, v<mul_88>.4s
    sub v<sub_91>.4s, v<add_75>.4s, v<add_76>.4s
    sub v<sub_92>.4s, v<add_79>.4s, v<add_80>.4s
    mls v<add_90>.4s, v<sub_91>.4s, v<sub_92>.4s
    add v<add_93>.4s, v<add_73>.4s, v<add_75>.4s
    add v<add_94>.4s, v<add_74>.4s, v<add_76>.4s
    add v<add_95>.4s, v<add_77>.4s, v<add_79>.4s
    add v<add_96>.4s, v<add_78>.4s, v<add_80>.4s
    mul v<mul_97>.4s, v<add_93>.4s, v<add_95>.4s
    mul v<mul_98>.4s, v<add_94>.4s, v<add_96>.4s
    sub v<sub_99>.4s, v<mul_97>.4s, v<mul_98>.4s
    add v<add_100>.4s, v<mul_97>.4s, v<mul_98>.4s
    sub v<sub_101>.4s, v<add_93>.4s, v<add_94>.4s
    sub v<sub_102>.4s, v<add_95>.4s, v<add_96>.4s
    mls v<add_100>.4s, v<sub_101>.4s, v<sub_102>.4s
    sub v<sub_103>.4s, v<sub_83>.4s, v<add_90>.4s
    sub v<sub_104>.4s, v<sub_99>.4s, v<sub_83>.4s
    sub v<sub_105>.4s, v<sub_104>.4s, v<sub_89>.4s
    add v<add_106>.4s, v<add_84>.4s, v<sub_89>.4s
    sub v<sub_107>.4s, v<add_100>.4s, v<add_84>.4s
    sub v<sub_108>.4s, v<sub_107>.4s, v<add_90>.4s
    sub v<sub_109>.4s, v<sub_39>.4s, v<sub_72>.4s
    sub v<sub_110>.4s, v<sub_103>.4s, v<sub_39>.4s
    sub v<sub_111>.4s, v<sub_110>.4s, v<sub_67>.4s
    add v<add_112>.4s, v<add_42>.4s, v<sub_69>.4s
    sub v<sub_113>.4s, v<add_106>.4s, v<add_42>.4s
    sub v<sub_114>.4s, v<sub_113>.4s, v<add_70>.4s
    add v<add_115>.4s, v<sub_41>.4s, v<sub_67>.4s
    sub v<sub_116>.4s, v<sub_105>.4s, v<sub_41>.4s
    sub v<sub_117>.4s, v<sub_116>.4s, v<sub_69>.4s
    add v<add_118>.4s, v<sub_44>.4s, v<add_70>.4s
    sub v<sub_119>.4s, v<sub_108>.4s, v<sub_44>.4s
    sub v<sub_120>.4s, v<sub_119>.4s, v<sub_72>.4s
    stp q<sub_109>, q<add_112>, [x7, #0] // @slothy:writes=[ntt_x7_0,ntt_x7_16]
    stp q<add_115>, q<add_118>, [x7, #32] // @slothy:writes=[ntt_x7_32,ntt_x7_48]
    stp q<sub_111>, q<sub_114>, [x7, #64] // @slothy:writes=[ntt_x7_64,ntt_x7_80]
    stp q<sub_117>, q<sub_120>, [x7, #96] // @slothy:writes=[ntt_x7_96,ntt_x7_112]
slothy_zone86_end:

    // Store the diagonal product in its own half of the result buffer.
slothy_zone87_begin:
    ldp q<load_lo_1>, q<load_hi_2>, [x5, #128] // @slothy:reads=[ntt_x5_128,ntt_x5_144]
    ldp q<load_lo_3>, q<load_hi_4>, [x5, #160] // @slothy:reads=[ntt_x5_160,ntt_x5_176]
    ldp q<load_lo_5>, q<load_hi_6>, [x5, #192] // @slothy:reads=[ntt_x5_192,ntt_x5_208]
    ldp q<load_lo_7>, q<load_hi_8>, [x5, #224] // @slothy:reads=[ntt_x5_224,ntt_x5_240]
    ldp q<load_lo_9>, q<load_hi_10>, [x6, #128] // @slothy:reads=[ntt_x6_128,ntt_x6_144]
    ldp q<load_lo_11>, q<load_hi_12>, [x6, #160] // @slothy:reads=[ntt_x6_160,ntt_x6_176]
    ldp q<load_lo_13>, q<load_hi_14>, [x6, #192] // @slothy:reads=[ntt_x6_192,ntt_x6_208]
    ldp q<load_lo_15>, q<load_hi_16>, [x6, #224] // @slothy:reads=[ntt_x6_224,ntt_x6_240]
    mul v<mul_17>.4s, v<load_lo_1>.4s, v<load_lo_9>.4s
    mul v<mul_18>.4s, v<load_hi_2>.4s, v<load_hi_10>.4s
    sub v<sub_19>.4s, v<mul_17>.4s, v<mul_18>.4s
    add v<add_20>.4s, v<mul_17>.4s, v<mul_18>.4s
    sub v<sub_21>.4s, v<load_lo_1>.4s, v<load_hi_2>.4s
    sub v<sub_22>.4s, v<load_lo_9>.4s, v<load_hi_10>.4s
    mls v<add_20>.4s, v<sub_21>.4s, v<sub_22>.4s
    mul v<mul_23>.4s, v<load_lo_3>.4s, v<load_lo_11>.4s
    mul v<mul_24>.4s, v<load_hi_4>.4s, v<load_hi_12>.4s
    sub v<sub_25>.4s, v<mul_23>.4s, v<mul_24>.4s
    add v<add_26>.4s, v<mul_23>.4s, v<mul_24>.4s
    sub v<sub_27>.4s, v<load_lo_3>.4s, v<load_hi_4>.4s
    sub v<sub_28>.4s, v<load_lo_11>.4s, v<load_hi_12>.4s
    mls v<add_26>.4s, v<sub_27>.4s, v<sub_28>.4s
    add v<add_29>.4s, v<load_lo_1>.4s, v<load_lo_3>.4s
    add v<add_30>.4s, v<load_hi_2>.4s, v<load_hi_4>.4s
    add v<add_31>.4s, v<load_lo_9>.4s, v<load_lo_11>.4s
    add v<add_32>.4s, v<load_hi_10>.4s, v<load_hi_12>.4s
    mul v<mul_33>.4s, v<add_29>.4s, v<add_31>.4s
    mul v<mul_34>.4s, v<add_30>.4s, v<add_32>.4s
    sub v<sub_35>.4s, v<mul_33>.4s, v<mul_34>.4s
    add v<add_36>.4s, v<mul_33>.4s, v<mul_34>.4s
    sub v<sub_37>.4s, v<add_29>.4s, v<add_30>.4s
    sub v<sub_38>.4s, v<add_31>.4s, v<add_32>.4s
    mls v<add_36>.4s, v<sub_37>.4s, v<sub_38>.4s
    sub v<sub_39>.4s, v<sub_19>.4s, v<add_26>.4s
    sub v<sub_40>.4s, v<sub_35>.4s, v<sub_19>.4s
    sub v<sub_41>.4s, v<sub_40>.4s, v<sub_25>.4s
    add v<add_42>.4s, v<add_20>.4s, v<sub_25>.4s
    sub v<sub_43>.4s, v<add_36>.4s, v<add_20>.4s
    sub v<sub_44>.4s, v<sub_43>.4s, v<add_26>.4s
    mul v<mul_45>.4s, v<load_lo_5>.4s, v<load_lo_13>.4s
    mul v<mul_46>.4s, v<load_hi_6>.4s, v<load_hi_14>.4s
    sub v<sub_47>.4s, v<mul_45>.4s, v<mul_46>.4s
    add v<add_48>.4s, v<mul_45>.4s, v<mul_46>.4s
    sub v<sub_49>.4s, v<load_lo_5>.4s, v<load_hi_6>.4s
    sub v<sub_50>.4s, v<load_lo_13>.4s, v<load_hi_14>.4s
    mls v<add_48>.4s, v<sub_49>.4s, v<sub_50>.4s
    mul v<mul_51>.4s, v<load_lo_7>.4s, v<load_lo_15>.4s
    mul v<mul_52>.4s, v<load_hi_8>.4s, v<load_hi_16>.4s
    sub v<sub_53>.4s, v<mul_51>.4s, v<mul_52>.4s
    add v<add_54>.4s, v<mul_51>.4s, v<mul_52>.4s
    sub v<sub_55>.4s, v<load_lo_7>.4s, v<load_hi_8>.4s
    sub v<sub_56>.4s, v<load_lo_15>.4s, v<load_hi_16>.4s
    mls v<add_54>.4s, v<sub_55>.4s, v<sub_56>.4s
    add v<add_57>.4s, v<load_lo_5>.4s, v<load_lo_7>.4s
    add v<add_58>.4s, v<load_hi_6>.4s, v<load_hi_8>.4s
    add v<add_59>.4s, v<load_lo_13>.4s, v<load_lo_15>.4s
    add v<add_60>.4s, v<load_hi_14>.4s, v<load_hi_16>.4s
    mul v<mul_61>.4s, v<add_57>.4s, v<add_59>.4s
    mul v<mul_62>.4s, v<add_58>.4s, v<add_60>.4s
    sub v<sub_63>.4s, v<mul_61>.4s, v<mul_62>.4s
    add v<add_64>.4s, v<mul_61>.4s, v<mul_62>.4s
    sub v<sub_65>.4s, v<add_57>.4s, v<add_58>.4s
    sub v<sub_66>.4s, v<add_59>.4s, v<add_60>.4s
    mls v<add_64>.4s, v<sub_65>.4s, v<sub_66>.4s
    sub v<sub_67>.4s, v<sub_47>.4s, v<add_54>.4s
    sub v<sub_68>.4s, v<sub_63>.4s, v<sub_47>.4s
    sub v<sub_69>.4s, v<sub_68>.4s, v<sub_53>.4s
    add v<add_70>.4s, v<add_48>.4s, v<sub_53>.4s
    sub v<sub_71>.4s, v<add_64>.4s, v<add_48>.4s
    sub v<sub_72>.4s, v<sub_71>.4s, v<add_54>.4s
    add v<add_73>.4s, v<load_lo_1>.4s, v<load_lo_5>.4s
    add v<add_74>.4s, v<load_hi_2>.4s, v<load_hi_6>.4s
    add v<add_75>.4s, v<load_lo_3>.4s, v<load_lo_7>.4s
    add v<add_76>.4s, v<load_hi_4>.4s, v<load_hi_8>.4s
    add v<add_77>.4s, v<load_lo_9>.4s, v<load_lo_13>.4s
    add v<add_78>.4s, v<load_hi_10>.4s, v<load_hi_14>.4s
    add v<add_79>.4s, v<load_lo_11>.4s, v<load_lo_15>.4s
    add v<add_80>.4s, v<load_hi_12>.4s, v<load_hi_16>.4s
    mul v<mul_81>.4s, v<add_73>.4s, v<add_77>.4s
    mul v<mul_82>.4s, v<add_74>.4s, v<add_78>.4s
    sub v<sub_83>.4s, v<mul_81>.4s, v<mul_82>.4s
    add v<add_84>.4s, v<mul_81>.4s, v<mul_82>.4s
    sub v<sub_85>.4s, v<add_73>.4s, v<add_74>.4s
    sub v<sub_86>.4s, v<add_77>.4s, v<add_78>.4s
    mls v<add_84>.4s, v<sub_85>.4s, v<sub_86>.4s
    mul v<mul_87>.4s, v<add_75>.4s, v<add_79>.4s
    mul v<mul_88>.4s, v<add_76>.4s, v<add_80>.4s
    sub v<sub_89>.4s, v<mul_87>.4s, v<mul_88>.4s
    add v<add_90>.4s, v<mul_87>.4s, v<mul_88>.4s
    sub v<sub_91>.4s, v<add_75>.4s, v<add_76>.4s
    sub v<sub_92>.4s, v<add_79>.4s, v<add_80>.4s
    mls v<add_90>.4s, v<sub_91>.4s, v<sub_92>.4s
    add v<add_93>.4s, v<add_73>.4s, v<add_75>.4s
    add v<add_94>.4s, v<add_74>.4s, v<add_76>.4s
    add v<add_95>.4s, v<add_77>.4s, v<add_79>.4s
    add v<add_96>.4s, v<add_78>.4s, v<add_80>.4s
    mul v<mul_97>.4s, v<add_93>.4s, v<add_95>.4s
    mul v<mul_98>.4s, v<add_94>.4s, v<add_96>.4s
    sub v<sub_99>.4s, v<mul_97>.4s, v<mul_98>.4s
    add v<add_100>.4s, v<mul_97>.4s, v<mul_98>.4s
    sub v<sub_101>.4s, v<add_93>.4s, v<add_94>.4s
    sub v<sub_102>.4s, v<add_95>.4s, v<add_96>.4s
    mls v<add_100>.4s, v<sub_101>.4s, v<sub_102>.4s
    sub v<sub_103>.4s, v<sub_83>.4s, v<add_90>.4s
    sub v<sub_104>.4s, v<sub_99>.4s, v<sub_83>.4s
    sub v<sub_105>.4s, v<sub_104>.4s, v<sub_89>.4s
    add v<add_106>.4s, v<add_84>.4s, v<sub_89>.4s
    sub v<sub_107>.4s, v<add_100>.4s, v<add_84>.4s
    sub v<sub_108>.4s, v<sub_107>.4s, v<add_90>.4s
    sub v<sub_109>.4s, v<sub_39>.4s, v<sub_72>.4s
    sub v<sub_110>.4s, v<sub_103>.4s, v<sub_39>.4s
    sub v<sub_111>.4s, v<sub_110>.4s, v<sub_67>.4s
    add v<add_112>.4s, v<add_42>.4s, v<sub_69>.4s
    sub v<sub_113>.4s, v<add_106>.4s, v<add_42>.4s
    sub v<sub_114>.4s, v<sub_113>.4s, v<add_70>.4s
    add v<add_115>.4s, v<sub_41>.4s, v<sub_67>.4s
    sub v<sub_116>.4s, v<sub_105>.4s, v<sub_41>.4s
    sub v<sub_117>.4s, v<sub_116>.4s, v<sub_69>.4s
    add v<add_118>.4s, v<sub_44>.4s, v<add_70>.4s
    sub v<sub_119>.4s, v<sub_108>.4s, v<sub_44>.4s
    sub v<sub_120>.4s, v<sub_119>.4s, v<sub_72>.4s
    stp q<sub_109>, q<add_112>, [x7, #128] // @slothy:writes=[ntt_x7_128,ntt_x7_144]
    stp q<add_115>, q<add_118>, [x7, #160] // @slothy:writes=[ntt_x7_160,ntt_x7_176]
    stp q<sub_111>, q<sub_114>, [x7, #192] // @slothy:writes=[ntt_x7_192,ntt_x7_208]
    stp q<sub_117>, q<sub_120>, [x7, #224] // @slothy:writes=[ntt_x7_224,ntt_x7_240]
slothy_zone87_end:

    // Interpolate both coefficient parities using paired diagonal loads.
slothy_zone88_begin:
    ldp q<load_lo_1>, q<load_hi_2>, [x5, #0] // @slothy:reads=[ntt_x5_0,ntt_x5_16]
    ldp q<load_lo_3>, q<load_hi_4>, [x5, #128] // @slothy:reads=[ntt_x5_128,ntt_x5_144]
    add v<add_5>.4s, v<load_lo_1>.4s, v<load_lo_3>.4s
    add v<add_6>.4s, v<load_hi_2>.4s, v<load_hi_4>.4s
    ldp q<load_lo_7>, q<load_hi_8>, [x5, #32] // @slothy:reads=[ntt_x5_32,ntt_x5_48]
    ldp q<load_lo_9>, q<load_hi_10>, [x5, #160] // @slothy:reads=[ntt_x5_160,ntt_x5_176]
    add v<add_11>.4s, v<load_lo_7>.4s, v<load_lo_9>.4s
    add v<add_12>.4s, v<load_hi_8>.4s, v<load_hi_10>.4s
    ldp q<load_lo_13>, q<load_hi_14>, [x5, #64] // @slothy:reads=[ntt_x5_64,ntt_x5_80]
    ldp q<load_lo_15>, q<load_hi_16>, [x5, #192] // @slothy:reads=[ntt_x5_192,ntt_x5_208]
    add v<add_17>.4s, v<load_lo_13>.4s, v<load_lo_15>.4s
    add v<add_18>.4s, v<load_hi_14>.4s, v<load_hi_16>.4s
    ldp q<load_lo_19>, q<load_hi_20>, [x5, #96] // @slothy:reads=[ntt_x5_96,ntt_x5_112]
    ldp q<load_lo_21>, q<load_hi_22>, [x5, #224] // @slothy:reads=[ntt_x5_224,ntt_x5_240]
    add v<add_23>.4s, v<load_lo_19>.4s, v<load_lo_21>.4s
    add v<add_24>.4s, v<load_hi_20>.4s, v<load_hi_22>.4s
    ldp q<load_lo_25>, q<load_hi_26>, [x6, #0] // @slothy:reads=[ntt_x6_0,ntt_x6_16]
    ldp q<load_lo_27>, q<load_hi_28>, [x6, #128] // @slothy:reads=[ntt_x6_128,ntt_x6_144]
    add v<add_29>.4s, v<load_lo_25>.4s, v<load_lo_27>.4s
    add v<add_30>.4s, v<load_hi_26>.4s, v<load_hi_28>.4s
    ldp q<load_lo_31>, q<load_hi_32>, [x6, #32] // @slothy:reads=[ntt_x6_32,ntt_x6_48]
    ldp q<load_lo_33>, q<load_hi_34>, [x6, #160] // @slothy:reads=[ntt_x6_160,ntt_x6_176]
    add v<add_35>.4s, v<load_lo_31>.4s, v<load_lo_33>.4s
    add v<add_36>.4s, v<load_hi_32>.4s, v<load_hi_34>.4s
    ldp q<load_lo_37>, q<load_hi_38>, [x6, #64] // @slothy:reads=[ntt_x6_64,ntt_x6_80]
    ldp q<load_lo_39>, q<load_hi_40>, [x6, #192] // @slothy:reads=[ntt_x6_192,ntt_x6_208]
    add v<add_41>.4s, v<load_lo_37>.4s, v<load_lo_39>.4s
    add v<add_42>.4s, v<load_hi_38>.4s, v<load_hi_40>.4s
    ldp q<load_lo_43>, q<load_hi_44>, [x6, #96] // @slothy:reads=[ntt_x6_96,ntt_x6_112]
    ldp q<load_lo_45>, q<load_hi_46>, [x6, #224] // @slothy:reads=[ntt_x6_224,ntt_x6_240]
    add v<add_47>.4s, v<load_lo_43>.4s, v<load_lo_45>.4s
    add v<add_48>.4s, v<load_hi_44>.4s, v<load_hi_46>.4s
    mul v<mul_49>.4s, v<add_5>.4s, v<add_29>.4s
    mul v<mul_50>.4s, v<add_6>.4s, v<add_30>.4s
    sub v<sub_51>.4s, v<mul_49>.4s, v<mul_50>.4s
    add v<add_52>.4s, v<mul_49>.4s, v<mul_50>.4s
    sub v<sub_53>.4s, v<add_5>.4s, v<add_6>.4s
    sub v<sub_54>.4s, v<add_29>.4s, v<add_30>.4s
    mls v<add_52>.4s, v<sub_53>.4s, v<sub_54>.4s
    mul v<mul_55>.4s, v<add_11>.4s, v<add_35>.4s
    mul v<mul_56>.4s, v<add_12>.4s, v<add_36>.4s
    sub v<sub_57>.4s, v<mul_55>.4s, v<mul_56>.4s
    add v<add_58>.4s, v<mul_55>.4s, v<mul_56>.4s
    sub v<sub_59>.4s, v<add_11>.4s, v<add_12>.4s
    sub v<sub_60>.4s, v<add_35>.4s, v<add_36>.4s
    mls v<add_58>.4s, v<sub_59>.4s, v<sub_60>.4s
    add v<add_61>.4s, v<add_5>.4s, v<add_11>.4s
    add v<add_62>.4s, v<add_6>.4s, v<add_12>.4s
    add v<add_63>.4s, v<add_29>.4s, v<add_35>.4s
    add v<add_64>.4s, v<add_30>.4s, v<add_36>.4s
    mul v<mul_65>.4s, v<add_61>.4s, v<add_63>.4s
    mul v<mul_66>.4s, v<add_62>.4s, v<add_64>.4s
    sub v<sub_67>.4s, v<mul_65>.4s, v<mul_66>.4s
    add v<add_68>.4s, v<mul_65>.4s, v<mul_66>.4s
    sub v<sub_69>.4s, v<add_61>.4s, v<add_62>.4s
    sub v<sub_70>.4s, v<add_63>.4s, v<add_64>.4s
    mls v<add_68>.4s, v<sub_69>.4s, v<sub_70>.4s
    sub v<sub_71>.4s, v<sub_51>.4s, v<add_58>.4s
    sub v<sub_72>.4s, v<sub_67>.4s, v<sub_51>.4s
    sub v<sub_73>.4s, v<sub_72>.4s, v<sub_57>.4s
    add v<add_74>.4s, v<add_52>.4s, v<sub_57>.4s
    sub v<sub_75>.4s, v<add_68>.4s, v<add_52>.4s
    sub v<sub_76>.4s, v<sub_75>.4s, v<add_58>.4s
    mul v<mul_77>.4s, v<add_17>.4s, v<add_41>.4s
    mul v<mul_78>.4s, v<add_18>.4s, v<add_42>.4s
    sub v<sub_79>.4s, v<mul_77>.4s, v<mul_78>.4s
    add v<add_80>.4s, v<mul_77>.4s, v<mul_78>.4s
    sub v<sub_81>.4s, v<add_17>.4s, v<add_18>.4s
    sub v<sub_82>.4s, v<add_41>.4s, v<add_42>.4s
    mls v<add_80>.4s, v<sub_81>.4s, v<sub_82>.4s
    mul v<mul_83>.4s, v<add_23>.4s, v<add_47>.4s
    mul v<mul_84>.4s, v<add_24>.4s, v<add_48>.4s
    sub v<sub_85>.4s, v<mul_83>.4s, v<mul_84>.4s
    add v<add_86>.4s, v<mul_83>.4s, v<mul_84>.4s
    sub v<sub_87>.4s, v<add_23>.4s, v<add_24>.4s
    sub v<sub_88>.4s, v<add_47>.4s, v<add_48>.4s
    mls v<add_86>.4s, v<sub_87>.4s, v<sub_88>.4s
    add v<add_89>.4s, v<add_17>.4s, v<add_23>.4s
    add v<add_90>.4s, v<add_18>.4s, v<add_24>.4s
    add v<add_91>.4s, v<add_41>.4s, v<add_47>.4s
    add v<add_92>.4s, v<add_42>.4s, v<add_48>.4s
    mul v<mul_93>.4s, v<add_89>.4s, v<add_91>.4s
    mul v<mul_94>.4s, v<add_90>.4s, v<add_92>.4s
    sub v<sub_95>.4s, v<mul_93>.4s, v<mul_94>.4s
    add v<add_96>.4s, v<mul_93>.4s, v<mul_94>.4s
    sub v<sub_97>.4s, v<add_89>.4s, v<add_90>.4s
    sub v<sub_98>.4s, v<add_91>.4s, v<add_92>.4s
    mls v<add_96>.4s, v<sub_97>.4s, v<sub_98>.4s
    sub v<sub_99>.4s, v<sub_79>.4s, v<add_86>.4s
    sub v<sub_100>.4s, v<sub_95>.4s, v<sub_79>.4s
    sub v<sub_101>.4s, v<sub_100>.4s, v<sub_85>.4s
    add v<add_102>.4s, v<add_80>.4s, v<sub_85>.4s
    sub v<sub_103>.4s, v<add_96>.4s, v<add_80>.4s
    sub v<sub_104>.4s, v<sub_103>.4s, v<add_86>.4s
    add v<add_105>.4s, v<add_5>.4s, v<add_17>.4s
    add v<add_106>.4s, v<add_6>.4s, v<add_18>.4s
    add v<add_107>.4s, v<add_11>.4s, v<add_23>.4s
    add v<add_108>.4s, v<add_12>.4s, v<add_24>.4s
    add v<add_109>.4s, v<add_29>.4s, v<add_41>.4s
    add v<add_110>.4s, v<add_30>.4s, v<add_42>.4s
    add v<add_111>.4s, v<add_35>.4s, v<add_47>.4s
    add v<add_112>.4s, v<add_36>.4s, v<add_48>.4s
    mul v<mul_113>.4s, v<add_105>.4s, v<add_109>.4s
    mul v<mul_114>.4s, v<add_106>.4s, v<add_110>.4s
    sub v<sub_115>.4s, v<mul_113>.4s, v<mul_114>.4s
    add v<add_116>.4s, v<mul_113>.4s, v<mul_114>.4s
    sub v<sub_117>.4s, v<add_105>.4s, v<add_106>.4s
    sub v<sub_118>.4s, v<add_109>.4s, v<add_110>.4s
    mls v<add_116>.4s, v<sub_117>.4s, v<sub_118>.4s
    mul v<mul_119>.4s, v<add_107>.4s, v<add_111>.4s
    mul v<mul_120>.4s, v<add_108>.4s, v<add_112>.4s
    sub v<sub_121>.4s, v<mul_119>.4s, v<mul_120>.4s
    add v<add_122>.4s, v<mul_119>.4s, v<mul_120>.4s
    sub v<sub_123>.4s, v<add_107>.4s, v<add_108>.4s
    sub v<sub_124>.4s, v<add_111>.4s, v<add_112>.4s
    mls v<add_122>.4s, v<sub_123>.4s, v<sub_124>.4s
    add v<add_125>.4s, v<add_105>.4s, v<add_107>.4s
    add v<add_126>.4s, v<add_106>.4s, v<add_108>.4s
    add v<add_127>.4s, v<add_109>.4s, v<add_111>.4s
    add v<add_128>.4s, v<add_110>.4s, v<add_112>.4s
    mul v<mul_129>.4s, v<add_125>.4s, v<add_127>.4s
    mul v<mul_130>.4s, v<add_126>.4s, v<add_128>.4s
    sub v<sub_131>.4s, v<mul_129>.4s, v<mul_130>.4s
    add v<add_132>.4s, v<mul_129>.4s, v<mul_130>.4s
    sub v<sub_133>.4s, v<add_125>.4s, v<add_126>.4s
    sub v<sub_134>.4s, v<add_127>.4s, v<add_128>.4s
    mls v<add_132>.4s, v<sub_133>.4s, v<sub_134>.4s
    sub v<sub_135>.4s, v<sub_115>.4s, v<add_122>.4s
    sub v<sub_136>.4s, v<sub_131>.4s, v<sub_115>.4s
    sub v<sub_137>.4s, v<sub_136>.4s, v<sub_121>.4s
    add v<add_138>.4s, v<add_116>.4s, v<sub_121>.4s
    sub v<sub_139>.4s, v<add_132>.4s, v<add_116>.4s
    sub v<sub_140>.4s, v<sub_139>.4s, v<add_122>.4s
    sub v<sub_141>.4s, v<sub_71>.4s, v<sub_104>.4s
    sub v<sub_142>.4s, v<sub_135>.4s, v<sub_71>.4s
    sub v<sub_143>.4s, v<sub_142>.4s, v<sub_99>.4s
    add v<add_144>.4s, v<add_74>.4s, v<sub_101>.4s
    sub v<sub_145>.4s, v<add_138>.4s, v<add_74>.4s
    sub v<sub_146>.4s, v<sub_145>.4s, v<add_102>.4s
    add v<add_147>.4s, v<sub_73>.4s, v<sub_99>.4s
    sub v<sub_148>.4s, v<sub_137>.4s, v<sub_73>.4s
    sub v<sub_149>.4s, v<sub_148>.4s, v<sub_101>.4s
    add v<add_150>.4s, v<sub_76>.4s, v<add_102>.4s
    sub v<sub_151>.4s, v<sub_140>.4s, v<sub_76>.4s
    sub v<sub_152>.4s, v<sub_151>.4s, v<sub_104>.4s
    ldp q<load_lo_153>, q<load_hi_154>, [x7, #128] // @slothy:reads=[ntt_x7_128,ntt_x7_144]
    ldp q<load_lo_155>, q<load_hi_156>, [x7, #160] // @slothy:reads=[ntt_x7_160,ntt_x7_176]
    ldp q<load_lo_157>, q<load_hi_158>, [x7, #192] // @slothy:reads=[ntt_x7_192,ntt_x7_208]
    ldp q<load_lo_159>, q<load_hi_160>, [x7, #224] // @slothy:reads=[ntt_x7_224,ntt_x7_240]
    ldp q<load_lo_161>, q<load_hi_162>, [x7, #0] // @slothy:reads=[ntt_x7_0,ntt_x7_16]
    sub v<sub_163>.4s, v<load_lo_161>.4s, v<load_hi_160>.4s
    sub v<sub_164>.4s, v<sub_141>.4s, v<load_lo_161>.4s
    sub v<sub_165>.4s, v<sub_164>.4s, v<load_lo_153>.4s
    add v<add_166>.4s, v<load_hi_162>.4s, v<load_lo_159>.4s
    sub v<sub_167>.4s, v<add_144>.4s, v<load_hi_162>.4s
    sub v<sub_168>.4s, v<sub_167>.4s, v<load_hi_154>.4s
    stp q<sub_163>, q<add_166>, [x7, #0] // @slothy:writes=[ntt_x7_0,ntt_x7_16]
    stp q<sub_165>, q<sub_168>, [x7, #128] // @slothy:writes=[ntt_x7_128,ntt_x7_144]
    ldp q<load_lo_169>, q<load_hi_170>, [x7, #32] // @slothy:reads=[ntt_x7_32,ntt_x7_48]
    add v<add_171>.4s, v<load_lo_169>.4s, v<load_lo_157>.4s
    sub v<sub_172>.4s, v<add_147>.4s, v<load_lo_169>.4s
    sub v<sub_173>.4s, v<sub_172>.4s, v<load_lo_155>.4s
    add v<add_174>.4s, v<load_hi_170>.4s, v<load_hi_158>.4s
    sub v<sub_175>.4s, v<add_150>.4s, v<load_hi_170>.4s
    sub v<sub_176>.4s, v<sub_175>.4s, v<load_hi_156>.4s
    stp q<add_171>, q<add_174>, [x7, #32] // @slothy:writes=[ntt_x7_32,ntt_x7_48]
    stp q<sub_173>, q<sub_176>, [x7, #160] // @slothy:writes=[ntt_x7_160,ntt_x7_176]
    ldp q<load_lo_177>, q<load_hi_178>, [x7, #64] // @slothy:reads=[ntt_x7_64,ntt_x7_80]
    add v<add_179>.4s, v<load_lo_177>.4s, v<load_lo_153>.4s
    sub v<sub_180>.4s, v<sub_143>.4s, v<load_lo_177>.4s
    sub v<sub_181>.4s, v<sub_180>.4s, v<load_lo_157>.4s
    add v<add_182>.4s, v<load_hi_178>.4s, v<load_hi_154>.4s
    sub v<sub_183>.4s, v<sub_146>.4s, v<load_hi_178>.4s
    sub v<sub_184>.4s, v<sub_183>.4s, v<load_hi_158>.4s
    stp q<add_179>, q<add_182>, [x7, #64] // @slothy:writes=[ntt_x7_64,ntt_x7_80]
    stp q<sub_181>, q<sub_184>, [x7, #192] // @slothy:writes=[ntt_x7_192,ntt_x7_208]
    ldp q<load_lo_185>, q<load_hi_186>, [x7, #96] // @slothy:reads=[ntt_x7_96,ntt_x7_112]
    add v<add_187>.4s, v<load_lo_185>.4s, v<load_lo_155>.4s
    sub v<sub_188>.4s, v<sub_149>.4s, v<load_lo_185>.4s
    sub v<sub_189>.4s, v<sub_188>.4s, v<load_lo_159>.4s
    add v<add_190>.4s, v<load_hi_186>.4s, v<load_hi_156>.4s
    sub v<sub_191>.4s, v<sub_152>.4s, v<load_hi_186>.4s
    sub v<sub_192>.4s, v<sub_191>.4s, v<load_hi_160>.4s
    stp q<add_187>, q<add_190>, [x7, #96] // @slothy:writes=[ntt_x7_96,ntt_x7_112]
    stp q<sub_189>, q<sub_192>, [x7, #224] // @slothy:writes=[ntt_x7_224,ntt_x7_240]
slothy_zone88_end:
    ret
.Lwntt_ring_fold:

    // Keep the previous difference across four consecutive vector columns.
slothy_zone89_begin:
    ldr q<input_1>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_2>, [x6, #48] // @slothy:reads=[ntt_x6_48]
    sub v<sub_3>.4s, v<input_2>.4s, v<input_1>.4s
    ldp q<load_lo_4>, q<load_hi_5>, [x5, #0] // @slothy:reads=[ntt_x5_0,ntt_x5_16]
    ldp q<load_lo_6>, q<load_hi_7>, [x6, #0] // @slothy:reads=[ntt_x6_0,ntt_x6_16]
    add v<add_8>.4s, v<load_lo_4>.4s, v<load_lo_6>.4s
    sub v<sub_9>.4s, v<load_lo_4>.4s, v<load_lo_6>.4s
    ext v<rotated_10>.16b, v<sub_3>.16b, v<sub_9>.16b, #12
    add v<add_11>.4s, v<add_8>.4s, v<rotated_10>.4s
    ushr v<power_of_two_residue_12>.4s, v<add_11>.4s, #5
    add v<add_13>.4s, v<load_hi_5>.4s, v<load_hi_7>.4s
    sub v<sub_14>.4s, v<load_hi_5>.4s, v<load_hi_7>.4s
    ext v<rotated_15>.16b, v<sub_9>.16b, v<sub_14>.16b, #12
    add v<add_16>.4s, v<add_13>.4s, v<rotated_15>.4s
    ushr v<power_of_two_residue_17>.4s, v<add_16>.4s, #5
    ldp q<load_lo_18>, q<load_hi_19>, [x5, #32] // @slothy:reads=[ntt_x5_32,ntt_x5_48]
    ldp q<load_lo_20>, q<load_hi_21>, [x6, #32] // @slothy:reads=[ntt_x6_32,ntt_x6_48]
    add v<add_22>.4s, v<load_lo_18>.4s, v<load_lo_20>.4s
    sub v<sub_23>.4s, v<load_lo_18>.4s, v<load_lo_20>.4s
    ext v<rotated_24>.16b, v<sub_14>.16b, v<sub_23>.16b, #12
    add v<add_25>.4s, v<add_22>.4s, v<rotated_24>.4s
    ushr v<power_of_two_residue_26>.4s, v<add_25>.4s, #5
    add v<add_27>.4s, v<load_hi_19>.4s, v<load_hi_21>.4s
    sub v<sub_28>.4s, v<load_hi_19>.4s, v<load_hi_21>.4s
    ext v<rotated_29>.16b, v<sub_23>.16b, v<sub_28>.16b, #12
    add v<add_30>.4s, v<add_27>.4s, v<rotated_29>.4s
    ushr v<power_of_two_residue_31>.4s, v<add_30>.4s, #5
    ldr q<input_32>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_33>, [x6, #112] // @slothy:reads=[ntt_x6_112]
    sub v<sub_34>.4s, v<input_33>.4s, v<input_32>.4s
    ldp q<load_lo_35>, q<load_hi_36>, [x5, #64] // @slothy:reads=[ntt_x5_64,ntt_x5_80]
    ldp q<load_lo_37>, q<load_hi_38>, [x6, #64] // @slothy:reads=[ntt_x6_64,ntt_x6_80]
    add v<add_39>.4s, v<load_lo_35>.4s, v<load_lo_37>.4s
    sub v<sub_40>.4s, v<load_lo_35>.4s, v<load_lo_37>.4s
    ext v<rotated_41>.16b, v<sub_34>.16b, v<sub_40>.16b, #12
    add v<add_42>.4s, v<add_39>.4s, v<rotated_41>.4s
    ushr v<power_of_two_residue_43>.4s, v<add_42>.4s, #5
    add v<add_44>.4s, v<load_hi_36>.4s, v<load_hi_38>.4s
    sub v<sub_45>.4s, v<load_hi_36>.4s, v<load_hi_38>.4s
    ext v<rotated_46>.16b, v<sub_40>.16b, v<sub_45>.16b, #12
    add v<add_47>.4s, v<add_44>.4s, v<rotated_46>.4s
    ushr v<power_of_two_residue_48>.4s, v<add_47>.4s, #5
    ldp q<load_lo_49>, q<load_hi_50>, [x5, #96] // @slothy:reads=[ntt_x5_96,ntt_x5_112]
    ldp q<load_lo_51>, q<load_hi_52>, [x6, #96] // @slothy:reads=[ntt_x6_96,ntt_x6_112]
    add v<add_53>.4s, v<load_lo_49>.4s, v<load_lo_51>.4s
    sub v<sub_54>.4s, v<load_lo_49>.4s, v<load_lo_51>.4s
    ext v<rotated_55>.16b, v<sub_45>.16b, v<sub_54>.16b, #12
    add v<add_56>.4s, v<add_53>.4s, v<rotated_55>.4s
    ushr v<power_of_two_residue_57>.4s, v<add_56>.4s, #5
    add v<add_58>.4s, v<load_hi_50>.4s, v<load_hi_52>.4s
    sub v<sub_59>.4s, v<load_hi_50>.4s, v<load_hi_52>.4s
    ext v<rotated_60>.16b, v<sub_54>.16b, v<sub_59>.16b, #12
    add v<add_61>.4s, v<add_58>.4s, v<rotated_60>.4s
    ushr v<power_of_two_residue_62>.4s, v<add_61>.4s, #5
    ldr q<input_63>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<input_64>, [x6, #176] // @slothy:reads=[ntt_x6_176]
    sub v<sub_65>.4s, v<input_64>.4s, v<input_63>.4s
    ldp q<load_lo_66>, q<load_hi_67>, [x5, #128] // @slothy:reads=[ntt_x5_128,ntt_x5_144]
    ldp q<load_lo_68>, q<load_hi_69>, [x6, #128] // @slothy:reads=[ntt_x6_128,ntt_x6_144]
    add v<add_70>.4s, v<load_lo_66>.4s, v<load_lo_68>.4s
    sub v<sub_71>.4s, v<load_lo_66>.4s, v<load_lo_68>.4s
    ext v<rotated_72>.16b, v<sub_65>.16b, v<sub_71>.16b, #12
    add v<add_73>.4s, v<add_70>.4s, v<rotated_72>.4s
    ushr v<power_of_two_residue_74>.4s, v<add_73>.4s, #5
    add v<add_75>.4s, v<load_hi_67>.4s, v<load_hi_69>.4s
    sub v<sub_76>.4s, v<load_hi_67>.4s, v<load_hi_69>.4s
    ext v<rotated_77>.16b, v<sub_71>.16b, v<sub_76>.16b, #12
    add v<add_78>.4s, v<add_75>.4s, v<rotated_77>.4s
    ushr v<power_of_two_residue_79>.4s, v<add_78>.4s, #5
    ldp q<load_lo_80>, q<load_hi_81>, [x5, #160] // @slothy:reads=[ntt_x5_160,ntt_x5_176]
    ldp q<load_lo_82>, q<load_hi_83>, [x6, #160] // @slothy:reads=[ntt_x6_160,ntt_x6_176]
    add v<add_84>.4s, v<load_lo_80>.4s, v<load_lo_82>.4s
    sub v<sub_85>.4s, v<load_lo_80>.4s, v<load_lo_82>.4s
    ext v<rotated_86>.16b, v<sub_76>.16b, v<sub_85>.16b, #12
    add v<add_87>.4s, v<add_84>.4s, v<rotated_86>.4s
    ushr v<power_of_two_residue_88>.4s, v<add_87>.4s, #5
    add v<add_89>.4s, v<load_hi_81>.4s, v<load_hi_83>.4s
    sub v<sub_90>.4s, v<load_hi_81>.4s, v<load_hi_83>.4s
    ext v<rotated_91>.16b, v<sub_85>.16b, v<sub_90>.16b, #12
    add v<add_92>.4s, v<add_89>.4s, v<rotated_91>.4s
    ushr v<power_of_two_residue_93>.4s, v<add_92>.4s, #5
    ldr q<input_94>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    ldr q<input_95>, [x6, #240] // @slothy:reads=[ntt_x6_240]
    sub v<sub_96>.4s, v<input_95>.4s, v<input_94>.4s
    ldp q<load_lo_97>, q<load_hi_98>, [x5, #192] // @slothy:reads=[ntt_x5_192,ntt_x5_208]
    ldp q<load_lo_99>, q<load_hi_100>, [x6, #192] // @slothy:reads=[ntt_x6_192,ntt_x6_208]
    add v<add_101>.4s, v<load_lo_97>.4s, v<load_lo_99>.4s
    sub v<sub_102>.4s, v<load_lo_97>.4s, v<load_lo_99>.4s
    ext v<rotated_103>.16b, v<sub_96>.16b, v<sub_102>.16b, #12
    add v<add_104>.4s, v<add_101>.4s, v<rotated_103>.4s
    ushr v<power_of_two_residue_105>.4s, v<add_104>.4s, #5
    add v<add_106>.4s, v<load_hi_98>.4s, v<load_hi_100>.4s
    sub v<sub_107>.4s, v<load_hi_98>.4s, v<load_hi_100>.4s
    ext v<rotated_108>.16b, v<sub_102>.16b, v<sub_107>.16b, #12
    add v<add_109>.4s, v<add_106>.4s, v<rotated_108>.4s
    ushr v<power_of_two_residue_110>.4s, v<add_109>.4s, #5
    ldp q<load_lo_111>, q<load_hi_112>, [x5, #224] // @slothy:reads=[ntt_x5_224,ntt_x5_240]
    ldp q<load_lo_113>, q<load_hi_114>, [x6, #224] // @slothy:reads=[ntt_x6_224,ntt_x6_240]
    add v<add_115>.4s, v<load_lo_111>.4s, v<load_lo_113>.4s
    sub v<sub_116>.4s, v<load_lo_111>.4s, v<load_lo_113>.4s
    ext v<rotated_117>.16b, v<sub_107>.16b, v<sub_116>.16b, #12
    add v<add_118>.4s, v<add_115>.4s, v<rotated_117>.4s
    ushr v<power_of_two_residue_119>.4s, v<add_118>.4s, #5
    add v<add_120>.4s, v<load_hi_112>.4s, v<load_hi_114>.4s
    sub v<sub_121>.4s, v<load_hi_112>.4s, v<load_hi_114>.4s
    ext v<rotated_122>.16b, v<sub_116>.16b, v<sub_121>.16b, #12
    add v<add_123>.4s, v<add_120>.4s, v<rotated_122>.4s
    ushr v<power_of_two_residue_124>.4s, v<add_123>.4s, #5
    zip1 v<zip1_125>.4s, v<power_of_two_residue_12>.4s, v<power_of_two_residue_43>.4s
    zip2 v<zip2_126>.4s, v<power_of_two_residue_12>.4s, v<power_of_two_residue_43>.4s
    zip1 v<zip1_127>.4s, v<power_of_two_residue_74>.4s, v<power_of_two_residue_105>.4s
    zip2 v<zip2_128>.4s, v<power_of_two_residue_74>.4s, v<power_of_two_residue_105>.4s
    zip1 v<zip1_129>.2d, v<zip1_125>.2d, v<zip1_127>.2d
    zip2 v<zip2_130>.2d, v<zip1_125>.2d, v<zip1_127>.2d
    zip1 v<zip1_131>.2d, v<zip2_126>.2d, v<zip2_128>.2d
    zip2 v<zip2_132>.2d, v<zip2_126>.2d, v<zip2_128>.2d
    str q<zip1_129>, [x7] // @slothy:writes=[ntt_x7_0]
    str q<zip2_130>, [x7, #64] // @slothy:writes=[ntt_x7_64]
    str q<zip1_131>, [x7, #128] // @slothy:writes=[ntt_x7_128]
    str q<zip2_132>, [x7, #192] // @slothy:writes=[ntt_x7_192]
    zip1 v<zip1_133>.4s, v<power_of_two_residue_17>.4s, v<power_of_two_residue_48>.4s
    zip2 v<zip2_134>.4s, v<power_of_two_residue_17>.4s, v<power_of_two_residue_48>.4s
    zip1 v<zip1_135>.4s, v<power_of_two_residue_79>.4s, v<power_of_two_residue_110>.4s
    zip2 v<zip2_136>.4s, v<power_of_two_residue_79>.4s, v<power_of_two_residue_110>.4s
    zip1 v<zip1_137>.2d, v<zip1_133>.2d, v<zip1_135>.2d
    zip2 v<zip2_138>.2d, v<zip1_133>.2d, v<zip1_135>.2d
    zip1 v<zip1_139>.2d, v<zip2_134>.2d, v<zip2_136>.2d
    zip2 v<zip2_140>.2d, v<zip2_134>.2d, v<zip2_136>.2d
    str q<zip1_137>, [x7, #256] // @slothy:writes=[ntt_x7_256]
    str q<zip2_138>, [x7, #320] // @slothy:writes=[ntt_x7_320]
    str q<zip1_139>, [x7, #384] // @slothy:writes=[ntt_x7_384]
    str q<zip2_140>, [x7, #448] // @slothy:writes=[ntt_x7_448]
    zip1 v<zip1_141>.4s, v<power_of_two_residue_26>.4s, v<power_of_two_residue_57>.4s
    zip2 v<zip2_142>.4s, v<power_of_two_residue_26>.4s, v<power_of_two_residue_57>.4s
    zip1 v<zip1_143>.4s, v<power_of_two_residue_88>.4s, v<power_of_two_residue_119>.4s
    zip2 v<zip2_144>.4s, v<power_of_two_residue_88>.4s, v<power_of_two_residue_119>.4s
    zip1 v<zip1_145>.2d, v<zip1_141>.2d, v<zip1_143>.2d
    zip2 v<zip2_146>.2d, v<zip1_141>.2d, v<zip1_143>.2d
    zip1 v<zip1_147>.2d, v<zip2_142>.2d, v<zip2_144>.2d
    zip2 v<zip2_148>.2d, v<zip2_142>.2d, v<zip2_144>.2d
    str q<zip1_145>, [x7, #512] // @slothy:writes=[ntt_x7_512]
    str q<zip2_146>, [x7, #576] // @slothy:writes=[ntt_x7_576]
    str q<zip1_147>, [x7, #640] // @slothy:writes=[ntt_x7_640]
    str q<zip2_148>, [x7, #704] // @slothy:writes=[ntt_x7_704]
    zip1 v<zip1_149>.4s, v<power_of_two_residue_31>.4s, v<power_of_two_residue_62>.4s
    zip2 v<zip2_150>.4s, v<power_of_two_residue_31>.4s, v<power_of_two_residue_62>.4s
    zip1 v<zip1_151>.4s, v<power_of_two_residue_93>.4s, v<power_of_two_residue_124>.4s
    zip2 v<zip2_152>.4s, v<power_of_two_residue_93>.4s, v<power_of_two_residue_124>.4s
    zip1 v<zip1_153>.2d, v<zip1_149>.2d, v<zip1_151>.2d
    zip2 v<zip2_154>.2d, v<zip1_149>.2d, v<zip1_151>.2d
    zip1 v<zip1_155>.2d, v<zip2_150>.2d, v<zip2_152>.2d
    zip2 v<zip2_156>.2d, v<zip2_150>.2d, v<zip2_152>.2d
    str q<zip1_153>, [x7, #768] // @slothy:writes=[ntt_x7_768]
    str q<zip2_154>, [x7, #832] // @slothy:writes=[ntt_x7_832]
    str q<zip1_155>, [x7, #896] // @slothy:writes=[ntt_x7_896]
    str q<zip2_156>, [x7, #960] // @slothy:writes=[ntt_x7_960]
slothy_zone89_end:
    add x5, x5, #256
    add x6, x6, #256
    add x7, x7, #16
    subs x9, x9, #1
    b.ne .Lwntt_ring_fold
    ret
.Lwntt_lift:
    mov x5, x3
    mov x6, x13
    mov x7, x0
    mov x9, #32
    mov x10, #0
.Lwntt_lift_loop:
    ldr q0, [x5], #16
    ldp q3, q4, [x6], #32
    uxtl v1.2d, v0.2s
    uxtl2 v2.2d, v0.4s
    ucvtf v1.2d, v1.2d, #27
    ucvtf v2.2d, v2.2d, #27
    fsub v3.2d, v3.2d, v1.2d
    fsub v4.2d, v4.2d, v2.2d
    fcvtns v3.2d, v3.2d
    fcvtns v4.2d, v4.2d
    xtn v5.2s, v3.2d
    xtn2 v5.4s, v4.2d
    sli v0.4s, v5.4s, #27
    sshr v17.2d, v3.2d, #5
    sshr v18.2d, v4.2d, #5
    ushr v20.2d, v0.2d, #32
    uzp1 v21.2d, v17.2d, v18.2d
    uzp2 v22.2d, v17.2d, v18.2d
    add v20.2d, v20.2d, v21.2d
    ssra v22.2d, v20.2d, #32
    sli v0.2d, v20.2d, #32
    mov x11, v0.d[0]
    mov x12, v22.d[0]
    add x12, x12, x10, asr #63
    adds x11, x11, x10
    adc x10, x12, xzr
    mov x8, v0.d[1]
    mov x12, v22.d[1]
    add x12, x12, x10, asr #63
    adds x8, x8, x10
    adc x10, x12, xzr
    stp x11, x8, [x7], #16
    subs x9, x9, #1
    b.ne .Lwntt_lift_loop
    mov x13, x1
    mov x14, x2
    dup v30.4s, w16
    dup v31.4s, w15
    mov x9, #32
.Lwntt_lift_high_loop:
    ldr q0, [x5], #16
    ldp q3, q4, [x6], #32
    uxtl v1.2d, v0.2s
    uxtl2 v2.2d, v0.4s
    ucvtf v1.2d, v1.2d, #27
    ucvtf v2.2d, v2.2d, #27
    fsub v3.2d, v3.2d, v1.2d
    fsub v4.2d, v4.2d, v2.2d
    fcvtns v3.2d, v3.2d
    fcvtns v4.2d, v4.2d
    xtn v5.2s, v3.2d
    xtn2 v5.4s, v4.2d
    sli v0.4s, v5.4s, #27
    sshr v17.2d, v3.2d, #5
    sshr v18.2d, v4.2d, #5
    ushr v20.2d, v0.2d, #32
    uzp1 v21.2d, v17.2d, v18.2d
    uzp2 v22.2d, v17.2d, v18.2d
    add v20.2d, v20.2d, v21.2d
    ssra v22.2d, v20.2d, #32
    sli v0.2d, v20.2d, #32
    ldr q19, [x13], #16
    ldr q20, [x14], #16
    and v19.16b, v19.16b, v30.16b
    and v20.16b, v20.16b, v31.16b
    add v21.2d, v0.2d, v19.2d
    cmhi v19.2d, v0.2d, v21.2d
    add v0.2d, v21.2d, v20.2d
    cmhi v20.2d, v21.2d, v0.2d
    sub v22.2d, v22.2d, v19.2d
    sub v22.2d, v22.2d, v20.2d
    mov x11, v0.d[0]
    mov x12, v22.d[0]
    add x12, x12, x10, asr #63
    adds x11, x11, x10
    adc x10, x12, xzr
    mov x8, v0.d[1]
    mov x12, v22.d[1]
    add x12, x12, x10, asr #63
    adds x8, x8, x10
    adc x10, x12, xzr
    stp x11, x8, [x7], #16
    subs x9, x9, #1
    b.ne .Lwntt_lift_high_loop
    ret
.Lwntt_return:
    add sp, sp, #1, lsl #12
    add sp, sp, #3840
    msr fpsr, x20
    msr fpcr, x19
    isb
    ldp d14, d15, [sp, #48]
    ldp d12, d13, [sp, #32]
    ldp d10, d11, [sp, #16]
    ldp d8, d9, [sp], #64
    ldp x19, x20, [sp], #16
    ldr x30, [sp], #16
    ret
.size mul4096, .-mul4096

.section .rodata
.p2align 4
.Lwntt_sqrt_half:
    .quad 0x3fe6a09e667f3bcd, 0x3fe6a09e667f3bcd
.Lwntt_scaled_untwist_weights:
    .quad 0x3dd0000000000000, 0x3dcfff62169b92db, 0x0000000000000000, 0x3d6921d1fcdec784
    .quad 0x3dcf6297cff75cb0, 0x3dcf4e603b0b2f2d, 0x3da8f8b83c69a60b, 0x3daa82a025b00451
    .quad 0x3dcd906bcf328d46, 0x3dcd696173c9e68b, 0x3db87de2a6aea963, 0x3db9372a63bc93d7
    .quad 0x3dca9b66290ea1a3, 0x3dca63091b02fae2, 0x3dc1c73b39ae68c8, 0x3dc21a799933eb59
    .quad 0x3dc6a09e667f3bcd, 0x3dc6591925f0783d, 0x3dc6a09e667f3bcd, 0x3dc6e74454eaa8af
    .quad 0x3dc1c73b39ae68c8, 0x3dc1734d63dedb49, 0x3dca9b66290ea1a3, 0x3dcad2bc9e21d511
    .quad 0x3db87de2a6aea963, 0x3db7c3a9311dcce7, 0x3dcd906bcf328d46, 0x3dcdb6526238a09b
    .quad 0x3da8f8b83c69a60b, 0x3da76dd9de50bf31, 0x3dcf6297cff75cb0, 0x3dcf7599a3a12077
    .quad 0x3dcffd886084cd0d, 0x3dcffa72effef75d, 0x3d792155f7a3667e, 0x3d82d865759455cd
    .quad 0x3dcf38f3ac64e589, 0x3dcf2252f7763ada, 0x3dac0b826a7e4f63, 0x3dad934fe5454311
    .quad 0x3dcd4134d14dc93a, 0x3dcd17e7743e35dc, 0x3db9ef7943a8ed8a, 0x3dbaa6c82b6d3fca
    .quad 0x3dca29a7a0462782, 0x3dc9ef43ef29af94, 0x3dc26d054cdd12df, 0x3dc2bedb25faf3ea
    .quad 0x3dc610b7551d2cdf, 0x3dc5c77bbe65018c, 0x3dc72d0837efff96, 0x3dc771e75f037261
    .quad 0x3dc11eb3541b4b23, 0x3dc0c9704d5d898f, 0x3dcb090a58150200, 0x3dcb3e4d3ef55712
    .quad 0x3db7088530fa459f, 0x3db64c7ddd3f27c6, 0x3dcddb13b6ccc23c, 0x3dcdfeae622dbe2b
    .quad 0x3da5e214448b3fc6, 0x3da45576b1293e5a, 0x3dcf8764fa714ba9, 0x3dcf97f924c9099b
    .quad 0x3dcff621e3796d7e, 0x3dcff095658e71ad, 0x3d891f65f10dd814, 0x3d8f656e79f820e0
    .quad 0x3dcf0a7efb9230d7, 0x3dcef178a3e473c2, 0x3daf19f97b215f1b, 0x3db04fb80e37fdae
    .quad 0x3dcced7af43cc773, 0x3dccc1f0f3fcfc5c, 0x3dbb5d1009e15cc0, 0x3dbc1249d8011ee7
    .quad 0x3dc9b3e047f38741, 0x3dc9777ef4c7d742, 0x3dc30ff7fce17035, 0x3dc36058b10659f3
    .quad 0x3dc57d69348ceca0, 0x3dc5328292a35596, 0x3dc7b5df226aafaf, 0x3dc7f8ece3571771
    .quad 0x3dc073879922ffee, 0x3dc01cfc874c3eb7, 0x3dcb728345196e3e, 0x3dcba5aa673590d2
    .quad 0x3db58f9a75ab1fdd, 0x3db4d1e24278e76a, 0x3dce212104f686e5, 0x3dce426a4b2bc17e
    .quad 0x3da2c8106e8e613a, 0x3da139f0cedaf577, 0x3dcfa7557f08a517, 0x3dcfb5797195d741
    .quad 0x3dcfe9cdad01883a, 0x3dcfe1cafcbd5b09, 0x3d92d52092ce19f6, 0x3d95f6d00a9aa419
    .quad 0x3dced740e7684963, 0x3dcebbd8c8df0b74, 0x3db111d262b1f677, 0x3db1d3443f4cdb3e
    .quad 0x3dcc954b213411f5, 0x3dcc678b3488739b, 0x3dbcc66e9931c45e, 0x3dbd79775b86e389
    .quad 0x3dc93a22499263fb, 0x3dc8fbcca3ef940d, 0x3dc3affa292050b9, 0x3dc3fed9534556d4
    .quad 0x3dc4e6cabbe3e5e9, 0x3dc49a449b9b0939, 0x3dc83b0e0bff976e, 0x3dc87c400fba2ebf
    .quad 0x3dbf8ba4dbf89aba, 0x3dbedc1952ef78d6, 0x3dcbd7c0ac6f952a, 0x3dcc08c426725549
    .quad 0x3db4135c94176601, 0x3db35410c2e18152, 0x3dce6288ec48e112, 0x3dce817bab4cd10d
    .quad 0x3d9f564e56a9730e, 0x3d9c3785c79ec2d5, 0x3dcfc26470e19fd3, 0x3dcfce15fd6da67b
    .quad 0x3dcfd88da3d12526, 0x3dcfce15fd6da67b, 0x3d9917a6bc29b42c, 0x3d9c3785c79ec2d5
    .quad 0x3dce9f4156c62dda, 0x3dce817bab4cd10d, 0x3db294062ed59f06, 0x3db35410c2e18152
    .quad 0x3dcc38b2f180bdb1, 0x3dcc08c426725549, 0x3dbe2b5d3806f63b, 0x3dbedc1952ef78d6
    .quad 0x3dc8bc806b151741, 0x3dc87c400fba2ebf, 0x3dc44cf325091dd6, 0x3dc49a449b9b0939
    .quad 0x3dc44cf325091dd6, 0x3dc3fed9534556d4, 0x3dc8bc806b151741, 0x3dc8fbcca3ef940d
    .quad 0x3dbe2b5d3806f63b, 0x3dbd79775b86e389, 0x3dcc38b2f180bdb1, 0x3dcc678b3488739b
    .quad 0x3db294062ed59f06, 0x3db1d3443f4cdb3e, 0x3dce9f4156c62dda, 0x3dcebbd8c8df0b74
    .quad 0x3d9917a6bc29b42c, 0x3d95f6d00a9aa419, 0x3dcfd88da3d12526, 0x3dcfe1cafcbd5b09
    .quad 0x3dcfc26470e19fd3, 0x3dcfb5797195d741, 0x3d9f564e56a9730e, 0x3da139f0cedaf577
    .quad 0x3dce6288ec48e112, 0x3dce426a4b2bc17e, 0x3db4135c94176601, 0x3db4d1e24278e76a
    .quad 0x3dcbd7c0ac6f952a, 0x3dcba5aa673590d2, 0x3dbf8ba4dbf89aba, 0x3dc01cfc874c3eb7
    .quad 0x3dc83b0e0bff976e, 0x3dc7f8ece3571771, 0x3dc4e6cabbe3e5e9, 0x3dc5328292a35596
    .quad 0x3dc3affa292050b9, 0x3dc36058b10659f3, 0x3dc93a22499263fb, 0x3dc9777ef4c7d742
    .quad 0x3dbcc66e9931c45e, 0x3dbc1249d8011ee7, 0x3dcc954b213411f5, 0x3dccc1f0f3fcfc5c
    .quad 0x3db111d262b1f677, 0x3db04fb80e37fdae, 0x3dced740e7684963, 0x3dcef178a3e473c2
    .quad 0x3d92d52092ce19f6, 0x3d8f656e79f820e0, 0x3dcfe9cdad01883a, 0x3dcff095658e71ad
    .quad 0x3dcfa7557f08a517, 0x3dcf97f924c9099b, 0x3da2c8106e8e613a, 0x3da45576b1293e5a
    .quad 0x3dce212104f686e5, 0x3dcdfeae622dbe2b, 0x3db58f9a75ab1fdd, 0x3db64c7ddd3f27c6
    .quad 0x3dcb728345196e3e, 0x3dcb3e4d3ef55712, 0x3dc073879922ffee, 0x3dc0c9704d5d898f
    .quad 0x3dc7b5df226aafaf, 0x3dc771e75f037261, 0x3dc57d69348ceca0, 0x3dc5c77bbe65018c
    .quad 0x3dc30ff7fce17035, 0x3dc2bedb25faf3ea, 0x3dc9b3e047f38741, 0x3dc9ef43ef29af94
    .quad 0x3dbb5d1009e15cc0, 0x3dbaa6c82b6d3fca, 0x3dcced7af43cc773, 0x3dcd17e7743e35dc
    .quad 0x3daf19f97b215f1b, 0x3dad934fe5454311, 0x3dcf0a7efb9230d7, 0x3dcf2252f7763ada
    .quad 0x3d891f65f10dd814, 0x3d82d865759455cd, 0x3dcff621e3796d7e, 0x3dcffa72effef75d
    .quad 0x3dcf8764fa714ba9, 0x3dcf7599a3a12077, 0x3da5e214448b3fc6, 0x3da76dd9de50bf31
    .quad 0x3dcddb13b6ccc23c, 0x3dcdb6526238a09b, 0x3db7088530fa459f, 0x3db7c3a9311dcce7
    .quad 0x3dcb090a58150200, 0x3dcad2bc9e21d511, 0x3dc11eb3541b4b23, 0x3dc1734d63dedb49
    .quad 0x3dc72d0837efff96, 0x3dc6e74454eaa8af, 0x3dc610b7551d2cdf, 0x3dc6591925f0783d
    .quad 0x3dc26d054cdd12df, 0x3dc21a799933eb59, 0x3dca29a7a0462782, 0x3dca63091b02fae2
    .quad 0x3db9ef7943a8ed8a, 0x3db9372a63bc93d7, 0x3dcd4134d14dc93a, 0x3dcd696173c9e68b
    .quad 0x3dac0b826a7e4f63, 0x3daa82a025b00451, 0x3dcf38f3ac64e589, 0x3dcf4e603b0b2f2d
    .quad 0x3d792155f7a3667e, 0x3d6921d1fcdec784, 0x3dcffd886084cd0d, 0x3dcfff62169b92db
.Lwntt_fp_input_eight:
    .quad 0x3fef6297cff75cb0, 0x3fc8f8b83c69a60b
    .quad 0x3fed906bcf328d46, 0x3fd87de2a6aea963
    .quad 0x3fea9b66290ea1a3, 0x3fe1c73b39ae68c8
    .quad 0x3fe6a09e667f3bcd, 0x3fe6a09e667f3bcd
    .quad 0x3fe1c73b39ae68c8, 0x3fea9b66290ea1a3
    .quad 0x3fd87de2a6aea963, 0x3fed906bcf328d46
    .quad 0x3fc8f8b83c69a60b, 0x3fef6297cff75cb0
.Lwntt_fp_weighted_eight:
    .quad 0x3ff0000000000000, 0x3fefff62169b92db, 0x0000000000000000, 0xbf8921d1fcdec784
    .quad 0x3ff0000000000000, 0x3fef7599a3a12077, 0x0000000000000000, 0x3fc76dd9de50bf31
    .quad 0x3ff0000000000000, 0x3fefe1cafcbd5b09, 0x0000000000000000, 0x3fb5f6d00a9aa419
    .quad 0x3ff0000000000000, 0x3feebbd8c8df0b74, 0x0000000000000000, 0x3fd1d3443f4cdb3e
    .quad 0x3ff0000000000000, 0x3feffa72effef75d, 0x0000000000000000, 0x3fa2d865759455cd
    .quad 0x3ff0000000000000, 0x3fef2252f7763ada, 0x0000000000000000, 0x3fcd934fe5454311
    .quad 0x3ff0000000000000, 0x3fefb5797195d741, 0x0000000000000000, 0x3fc139f0cedaf577
    .quad 0x3ff0000000000000, 0x3fee426a4b2bc17e, 0x0000000000000000, 0x3fd4d1e24278e76a
    .quad 0x3feffd886084cd0d, 0x3feffa72effef75d, 0xbf992155f7a3667e, 0xbfa2d865759455cd
    .quad 0x3feddb13b6ccc23c, 0x3feb3e4d3ef55712, 0x3fd7088530fa459f, 0x3fe0c9704d5d898f
    .quad 0x3fef8764fa714ba9, 0x3feef178a3e473c2, 0x3fc5e214448b3fc6, 0x3fd04fb80e37fdae
    .quad 0x3feb090a58150200, 0x3fe5328292a35596, 0x3fe11eb3541b4b23, 0x3fe7f8ece3571771
    .quad 0x3fefe9cdad01883a, 0x3fefce15fd6da67b, 0x3fb2d52092ce19f6, 0x3fbc3785c79ec2d5
    .quad 0x3fec954b213411f5, 0x3fe87c400fba2ebf, 0x3fdcc66e9931c45e, 0x3fe49a449b9b0939
    .quad 0x3feed740e7684963, 0x3fed696173c9e68b, 0x3fd111d262b1f677, 0x3fd9372a63bc93d7
    .quad 0x3fe93a22499263fb, 0x3fe1734d63dedb49, 0x3fe3affa292050b9, 0x3fead2bc9e21d511
    .quad 0x3feff621e3796d7e, 0x3feff095658e71ad, 0xbfa91f65f10dd814, 0xbfaf656e79f820e0
    .quad 0x3fe7b5df226aafaf, 0x3fe36058b10659f3, 0x3fe57d69348ceca0, 0x3fe9777ef4c7d742
    .quad 0x3fee212104f686e5, 0x3fed17e7743e35dc, 0x3fd58f9a75ab1fdd, 0x3fdaa6c82b6d3fca
    .quad 0x3fdb5d1009e15cc0, 0x3fc45576b1293e5a, 0x3feced7af43cc773, 0x3fef97f924c9099b
    .quad 0x3fefa7557f08a517, 0x3fef7599a3a12077, 0x3fc2c8106e8e613a, 0x3fc76dd9de50bf31
    .quad 0x3fe30ff7fce17035, 0x3fd9372a63bc93d7, 0x3fe9b3e047f38741, 0x3fed696173c9e68b
    .quad 0x3feb728345196e3e, 0x3fe8fbcca3ef940d, 0x3fe073879922ffee, 0x3fe3fed9534556d4
    .quad 0x3fcf19f97b215f1b, 0xbfb5f6d00a9aa419, 0x3fef0a7efb9230d7, 0x3fefe1cafcbd5b09
    .quad 0x3fefe9cdad01883a, 0x3fefe1cafcbd5b09, 0xbfb2d52092ce19f6, 0xbfb5f6d00a9aa419
    .quad 0x3fdcc66e9931c45e, 0x3fd1d3443f4cdb3e, 0x3fec954b213411f5, 0x3feebbd8c8df0b74
    .quad 0x3febd7c0ac6f952a, 0x3fea63091b02fae2, 0x3fdf8ba4dbf89aba, 0x3fe21a799933eb59
    .quad 0xbfbf564e56a9730e, 0xbfd9372a63bc93d7, 0x3fefc26470e19fd3, 0x3fed696173c9e68b
    .quad 0x3fef38f3ac64e589, 0x3feef178a3e473c2, 0x3fcc0b826a7e4f63, 0x3fd04fb80e37fdae
    .quad 0x3fc5e214448b3fc6, 0xbfaf656e79f820e0, 0x3fef8764fa714ba9, 0x3feff095658e71ad
    .quad 0x3fe610b7551d2cdf, 0x3fe2bedb25faf3ea, 0x3fe72d0837efff96, 0x3fe9ef43ef29af94
    .quad 0xbfd9ef7943a8ed8a, 0xbfe5c77bbe65018c, 0x3fed4134d14dc93a, 0x3fe771e75f037261
    .quad 0x3fefd88da3d12526, 0x3fefce15fd6da67b, 0xbfb917a6bc29b42c, 0xbfbc3785c79ec2d5
    .quad 0x3fb917a6bc29b42c, 0xbfb5f6d00a9aa419, 0x3fefd88da3d12526, 0x3fefe1cafcbd5b09
    .quad 0x3fe8bc806b151741, 0x3fe6e74454eaa8af, 0x3fe44cf325091dd6, 0x3fe6591925f0783d
    .quad 0xbfe44cf325091dd6, 0xbfea63091b02fae2, 0x3fe8bc806b151741, 0x3fe21a799933eb59
    .quad 0x3fee9f4156c62dda, 0x3fee426a4b2bc17e, 0x3fd294062ed59f06, 0x3fd4d1e24278e76a
    .quad 0xbfd294062ed59f06, 0xbfe01cfc874c3eb7, 0x3fee9f4156c62dda, 0x3feba5aa673590d2
    .quad 0x3fde2b5d3806f63b, 0x3fd64c7ddd3f27c6, 0x3fec38b2f180bdb1, 0x3fedfeae622dbe2b
    .quad 0xbfec38b2f180bdb1, 0xbfef97f924c9099b, 0x3fde2b5d3806f63b, 0x3fc45576b1293e5a
    .quad 0x3fefc26470e19fd3, 0x3fefb5797195d741, 0xbfbf564e56a9730e, 0xbfc139f0cedaf577
    .quad 0xbfd111d262b1f677, 0xbfdc1249d8011ee7, 0x3feed740e7684963, 0x3fecc1f0f3fcfc5c
    .quad 0x3fe4e6cabbe3e5e9, 0x3fe2bedb25faf3ea, 0x3fe83b0e0bff976e, 0x3fe9ef43ef29af94
    .quad 0xbfee6288ec48e112, 0xbfeffa72effef75d, 0x3fd4135c94176601, 0x3fa2d865759455cd
    .quad 0x3feddb13b6ccc23c, 0x3fed696173c9e68b, 0x3fd7088530fa459f, 0x3fd9372a63bc93d7
    .quad 0xbfe610b7551d2cdf, 0xbfead2bc9e21d511, 0x3fe72d0837efff96, 0x3fe1734d63dedb49
    .quad 0x3fcc0b826a7e4f63, 0x3fb5f6d00a9aa419, 0x3fef38f3ac64e589, 0x3fefe1cafcbd5b09
    .quad 0xbfef8764fa714ba9, 0xbfec08c426725549, 0xbfc5e214448b3fc6, 0xbfdedc1952ef78d6
    .quad 0x3fefa7557f08a517, 0x3fef97f924c9099b, 0xbfc2c8106e8e613a, 0xbfc45576b1293e5a
    .quad 0xbfe30ff7fce17035, 0xbfe771e75f037261, 0x3fe9b3e047f38741, 0x3fe5c77bbe65018c
    .quad 0x3fe073879922ffee, 0x3fdc1249d8011ee7, 0x3feb728345196e3e, 0x3fecc1f0f3fcfc5c
    .quad 0xbfef0a7efb9230d7, 0xbfeba5aa673590d2, 0xbfcf19f97b215f1b, 0xbfe01cfc874c3eb7
    .quad 0x3feced7af43cc773, 0x3fec678b3488739b, 0x3fdb5d1009e15cc0, 0x3fdd79775b86e389
    .quad 0xbfee212104f686e5, 0xbfefce15fd6da67b, 0x3fd58f9a75ab1fdd, 0x3fbc3785c79ec2d5
    .quad 0xbfa91f65f10dd814, 0xbfc76dd9de50bf31, 0x3feff621e3796d7e, 0x3fef7599a3a12077
    .quad 0xbfe57d69348ceca0, 0xbfd9372a63bc93d7, 0xbfe7b5df226aafaf, 0xbfed696173c9e68b
    .quad 0x3fef8764fa714ba9, 0x3fef7599a3a12077, 0xbfc5e214448b3fc6, 0xbfc76dd9de50bf31
    .quad 0xbfeb090a58150200, 0xbfedb6526238a09b, 0x3fe11eb3541b4b23, 0x3fd7c3a9311dcce7
    .quad 0x3fd7088530fa459f, 0x3fd1d3443f4cdb3e, 0x3feddb13b6ccc23c, 0x3feebbd8c8df0b74
    .quad 0xbfe610b7551d2cdf, 0xbfdd79775b86e389, 0xbfe72d0837efff96, 0xbfec678b3488739b
    .quad 0x3febd7c0ac6f952a, 0x3feb3e4d3ef55712, 0x3fdf8ba4dbf89aba, 0x3fe0c9704d5d898f
    .quad 0xbfefc26470e19fd3, 0xbfedfeae622dbe2b, 0xbfbf564e56a9730e, 0xbfd64c7ddd3f27c6
    .quad 0xbfd4135c94176601, 0xbfdc1249d8011ee7, 0x3fee6288ec48e112, 0x3fecc1f0f3fcfc5c
    .quad 0xbfb2d52092ce19f6, 0x3fd04fb80e37fdae, 0xbfefe9cdad01883a, 0xbfeef178a3e473c2
.Lwntt_fp_weights_128:
    .quad 0x3ff0000000000000, 0x3fef6297cff75cb0, 0x0000000000000000, 0x3fc8f8b83c69a60b
    .quad 0x3ff0000000000000, 0x3fefd88da3d12526, 0x0000000000000000, 0x3fb917a6bc29b42c
    .quad 0x3ff0000000000000, 0x3fee9f4156c62dda, 0x0000000000000000, 0x3fd294062ed59f06
    .quad 0x3ff0000000000000, 0x3feff621e3796d7e, 0x0000000000000000, 0x3fa91f65f10dd814
    .quad 0x3ff0000000000000, 0x3fef0a7efb9230d7, 0x0000000000000000, 0x3fcf19f97b215f1b
    .quad 0x3ff0000000000000, 0x3fefa7557f08a517, 0x0000000000000000, 0x3fc2c8106e8e613a
    .quad 0x3ff0000000000000, 0x3fee212104f686e5, 0x0000000000000000, 0x3fd58f9a75ab1fdd
    .quad 0x3fed906bcf328d46, 0x3fea9b66290ea1a3, 0x3fd87de2a6aea963, 0x3fe1c73b39ae68c8
    .quad 0x3fef6297cff75cb0, 0x3fee9f4156c62dda, 0x3fc8f8b83c69a60b, 0x3fd294062ed59f06
    .quad 0x3fea9b66290ea1a3, 0x3fe44cf325091dd6, 0x3fe1c73b39ae68c8, 0x3fe8bc806b151741
    .quad 0x3fefd88da3d12526, 0x3fefa7557f08a517, 0x3fb917a6bc29b42c, 0x3fc2c8106e8e613a
    .quad 0x3fec38b2f180bdb1, 0x3fe7b5df226aafaf, 0x3fde2b5d3806f63b, 0x3fe57d69348ceca0
    .quad 0x3fee9f4156c62dda, 0x3feced7af43cc773, 0x3fd294062ed59f06, 0x3fdb5d1009e15cc0
    .quad 0x3fe8bc806b151741, 0x3fe073879922ffee, 0x3fe44cf325091dd6, 0x3feb728345196e3e
    .quad 0x3fe6a09e667f3bcd, 0x3fe1c73b39ae68c8, 0x3fe6a09e667f3bcd, 0x3fea9b66290ea1a3
    .quad 0x3fed906bcf328d46, 0x3fec38b2f180bdb1, 0x3fd87de2a6aea963, 0x3fde2b5d3806f63b
    .quad 0x3fd87de2a6aea963, 0x3fb917a6bc29b42c, 0x3fed906bcf328d46, 0x3fefd88da3d12526
    .quad 0x3fef6297cff75cb0, 0x3fef0a7efb9230d7, 0x3fc8f8b83c69a60b, 0x3fcf19f97b215f1b
    .quad 0x3fe1c73b39ae68c8, 0x3fd58f9a75ab1fdd, 0x3fea9b66290ea1a3, 0x3fee212104f686e5
    .quad 0x3fea9b66290ea1a3, 0x3fe7b5df226aafaf, 0x3fe1c73b39ae68c8, 0x3fe57d69348ceca0
    .quad 0x3fc8f8b83c69a60b, 0xbfc2c8106e8e613a, 0x3fef6297cff75cb0, 0x3fefa7557f08a517
    .quad 0x3fd87de2a6aea963, 0x3fc8f8b83c69a60b, 0x3fed906bcf328d46, 0x3fef6297cff75cb0
    .quad 0x3fea9b66290ea1a3, 0x3fe8bc806b151741, 0x3fe1c73b39ae68c8, 0x3fe44cf325091dd6
    .quad 0xbfc8f8b83c69a60b, 0xbfde2b5d3806f63b, 0x3fef6297cff75cb0, 0x3fec38b2f180bdb1
    .quad 0x3fee9f4156c62dda, 0x3fee212104f686e5, 0x3fd294062ed59f06, 0x3fd58f9a75ab1fdd
    .quad 0x3fb917a6bc29b42c, 0xbfc2c8106e8e613a, 0x3fefd88da3d12526, 0x3fefa7557f08a517
    .quad 0x3fe44cf325091dd6, 0x3fe073879922ffee, 0x3fe8bc806b151741, 0x3feb728345196e3e
    .quad 0xbfde2b5d3806f63b, 0xbfe7b5df226aafaf, 0x3fec38b2f180bdb1, 0x3fe57d69348ceca0
    .quad 0x8000000000000000, 0xbfc8f8b83c69a60b, 0x3ff0000000000000, 0x3fef6297cff75cb0
    .quad 0x3fe6a09e667f3bcd, 0x3fe44cf325091dd6, 0x3fe6a09e667f3bcd, 0x3fe8bc806b151741
    .quad 0xbfe6a09e667f3bcd, 0xbfec38b2f180bdb1, 0x3fe6a09e667f3bcd, 0x3fde2b5d3806f63b
    .quad 0x3fed906bcf328d46, 0x3feced7af43cc773, 0x3fd87de2a6aea963, 0x3fdb5d1009e15cc0
    .quad 0xbfd87de2a6aea963, 0xbfe30ff7fce17035, 0x3fed906bcf328d46, 0x3fe9b3e047f38741
    .quad 0x3fd87de2a6aea963, 0x3fcf19f97b215f1b, 0x3fed906bcf328d46, 0x3fef0a7efb9230d7
    .quad 0xbfed906bcf328d46, 0xbfeff621e3796d7e, 0x3fd87de2a6aea963, 0x3fa91f65f10dd814
    .quad 0xbfd87de2a6aea963, 0xbfe1c73b39ae68c8, 0x3fed906bcf328d46, 0x3fea9b66290ea1a3
    .quad 0x3fe1c73b39ae68c8, 0x3fde2b5d3806f63b, 0x3fea9b66290ea1a3, 0x3fec38b2f180bdb1
    .quad 0xbfef6297cff75cb0, 0xbfefd88da3d12526, 0x3fc8f8b83c69a60b, 0xbfb917a6bc29b42c
    .quad 0x3fec38b2f180bdb1, 0x3feb728345196e3e, 0x3fde2b5d3806f63b, 0x3fe073879922ffee
    .quad 0xbfe8bc806b151741, 0xbfeced7af43cc773, 0x3fe44cf325091dd6, 0x3fdb5d1009e15cc0
    .quad 0x3fb917a6bc29b42c, 0xbfa91f65f10dd814, 0x3fefd88da3d12526, 0x3feff621e3796d7e
    .quad 0xbfee9f4156c62dda, 0xbfe9b3e047f38741, 0xbfd294062ed59f06, 0xbfe30ff7fce17035
    .quad 0xbfe6a09e667f3bcd, 0xbfea9b66290ea1a3, 0x3fe6a09e667f3bcd, 0x3fe1c73b39ae68c8
    .quad 0x3fd87de2a6aea963, 0x3fd294062ed59f06, 0x3fed906bcf328d46, 0x3fee9f4156c62dda
    .quad 0xbfed906bcf328d46, 0xbfe8bc806b151741, 0xbfd87de2a6aea963, 0xbfe44cf325091dd6
    .quad 0x3fea9b66290ea1a3, 0x3fe9b3e047f38741, 0x3fe1c73b39ae68c8, 0x3fe30ff7fce17035
    .quad 0xbfef6297cff75cb0, 0xbfeff621e3796d7e, 0x3fc8f8b83c69a60b, 0xbfa91f65f10dd814
    .quad 0xbfc8f8b83c69a60b, 0xbfd58f9a75ab1fdd, 0x3fef6297cff75cb0, 0x3fee212104f686e5
    .quad 0xbfe1c73b39ae68c8, 0xbfcf19f97b215f1b, 0xbfea9b66290ea1a3, 0xbfef0a7efb9230d7
    .quad 0xbfed906bcf328d46, 0xbfef6297cff75cb0, 0x3fd87de2a6aea963, 0x3fc8f8b83c69a60b
    .quad 0x3fc8f8b83c69a60b, 0x3fb917a6bc29b42c, 0x3fef6297cff75cb0, 0x3fefd88da3d12526
    .quad 0xbfe1c73b39ae68c8, 0xbfd294062ed59f06, 0xbfea9b66290ea1a3, 0xbfee9f4156c62dda
    .quad 0x3fe8bc806b151741, 0x3fe7b5df226aafaf, 0x3fe44cf325091dd6, 0x3fe57d69348ceca0
    .quad 0xbfee9f4156c62dda, 0xbfeb728345196e3e, 0xbfd294062ed59f06, 0xbfe073879922ffee
    .quad 0xbfde2b5d3806f63b, 0xbfe30ff7fce17035, 0x3fec38b2f180bdb1, 0x3fe9b3e047f38741
    .quad 0x3fb917a6bc29b42c, 0x3fdb5d1009e15cc0, 0xbfefd88da3d12526, 0xbfeced7af43cc773
.Lwntt_fp_weights_16:
    .quad 0x3ff0000000000000, 0x3fed906bcf328d46, 0x0000000000000000, 0x3fd87de2a6aea963
    .quad 0x3ff0000000000000, 0x3fe6a09e667f3bcd, 0x0000000000000000, 0x3fe6a09e667f3bcd
    .quad 0x3ff0000000000000, 0x3fd87de2a6aea963, 0x0000000000000000, 0x3fed906bcf328d46
    .quad 0x3fe6a09e667f3bcd, 0x3fd87de2a6aea963, 0x3fe6a09e667f3bcd, 0x3fed906bcf328d46
    .quad 0x8000000000000000, 0xbfe6a09e667f3bcd, 0x3ff0000000000000, 0x3fe6a09e667f3bcd
    .quad 0xbfe6a09e667f3bcd, 0xbfed906bcf328d46, 0x3fe6a09e667f3bcd, 0xbfd87de2a6aea963
.section .note.GNU-stack,"",%progbits
